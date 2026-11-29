%% adaptive_filtering_ecg.m
% ============================================================
% RESEARCH PROJECT 08 - ADAPTIVE FILTERING FOR BIOMEDICAL (ECG)
%                SIGNAL NOISE REMOVAL
% Course/Area  : Digital Signal Processing — Research Project
% Topic        : Adaptive Noise Cancellation using LMS, NLMS
%               and RLS algorithms to remove 50 Hz power-line
%               interference, baseline wander and muscle
%               artifacts from an ECG signal, and comparison
%               with a conventional FIR notch filter.
%
% ============================================================
% RESEARCH PROBLEM
% ----------------
% ECG signals acquired in clinical/ambulatory settings are
% corrupted by:
%   (1) Power-line interference (PLI) at 50 Hz (or 60 Hz),
%   (2) Baseline wander (low-frequency drift, < 1 Hz),
%   (3) Muscle artifacts (EMG noise, broadband).
% Conventional fixed filters (FIR notch, IIR) remove these
% but also distort the diagnostically important ECG waveform
% (P, QRS, T components). Adaptive filters adjust their
% coefficients in real time to track and cancel the noise while
% preserving the underlying signal.
%
% ADAPTIVE NOISE CANCELLATION MODEL
%   d[n] = s[n] + v[n]   desired input (ECG + noise)
%   x[n] = reference      (correlated with v, not with s)
%   y[n] = w' x[n]        estimated noise
%   e[n] = d[n] - y[n]    cleaned signal  <-- METRICS USE THIS
%
% GOAL
% ----
% Compare LMS, NLMS and RLS adaptive filters for ECG noise
% removal, and benchmark them against a conventional FIR notch
% filter using MSE, SNR improvement and execution time.
%
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible random numbers

fprintf('============================================================\n');
fprintf('  RESEARCH PROJECT 08 — ADAPTIVE FILTERING FOR ECG\n');
fprintf('============================================================\n\n');

%% ============================================================
% 1. SYNTHETIC ECG SIGNAL GENERATION (two-sided Gaussians)
% ============================================================
Fs = 250;                    % ECG sampling frequency [Hz] (standard)
T  = 10;                     % duration [s]
t  = (0:1/Fs:T-1/Fs)';

bpm = 75;
beat_period = 60/bpm;        % seconds per beat
n_beats = floor(T / beat_period);

ecg_clean = zeros(size(t));

% PQRST model: each component is a TWO-SIDED Gaussian centred
% at its offset so the waveform rises/falls smoothly.
% Offsets (s), amplitudes, widths (s): P, Q, R, S, T
comp_off = [-0.16 -0.10  0.00  0.03  0.28];
comp_amp = [ 0.15 -0.10  1.00 -0.25  0.30];
comp_w   = [ 0.025  0.015 0.012 0.020 0.050 ];

n_half = round(0.08*Fs);     % half-width window for the Gaussians
for b = 1:n_beats
    beat_start = (b-1)*beat_period*Fs;
    if beat_start > numel(t), break; end
    for c = 1:5
        tc = beat_start/Fs + comp_off(c);
        idx = (round(tc*Fs) - n_half:round(tc*Fs) + n_half);
        idx = idx(idx>=1 & idx<=numel(t));
        if isempty(idx), continue; end
        tt = (idx - round(tc*Fs))/Fs;
        % two-sided Gaussian centred at tc
        gauss = comp_amp(c) * exp(-(tt.^2)/(2*(comp_w(c)/2)^2));
        ecg_clean(idx) = ecg_clean(idx) + gauss;
    end
end
ecg_clean = ecg_clean / max(abs(ecg_clean));

fprintf('Step 1 — ECG generated: Fs=%d Hz, %d beats, %d samples\n', ...
        Fs, n_beats, numel(t));

%% ============================================================
% 2. NOISE MODEL
% ============================================================
% (a) Power-line interference: 50 Hz + a second 80 Hz interference
pli = 0.20 * sin(2*pi*50*t + 0.5) + 0.12*sin(2*pi*80*t + 1.0);

% (b) Baseline wander: slow low-frequency drift (< 1 Hz)
wander = 0.05 * sin(2*pi*0.3*t);

% (c) Muscle artifact / broadband noise
emg = 0.03 * randn(size(t));

% Noise reference: a channel containing both interference tones
% (correlated with the noise, not with the ECG). Added a small
% amount of independent noise so cancellation is not trivial.
noise_ref = sin(2*pi*50*t + 0.5) + 0.6*sin(2*pi*80*t + 1.0) + 0.02*randn(size(t));

ecg_noisy = ecg_clean + pli + wander + emg;

fprintf('Step 2 — Noise added: 50Hz PLI, baseline wander, EMG noise\n');

%% ============================================================
% 3. ADAPTIVE FILTER PARAMETERS
% ============================================================
M = 32;                 % filter order
mu_lms   = 0.01;        % LMS step size
mu_nlms  = 0.05;        % NLMS step size
lam_rls  = 0.999;       % RLS forgetting factor (near 1 for stable steady state)
delta    = 1;           % RLS initialisation P = delta*eye(M)
n_iter  = 500;          % iterations for convergence analysis

fprintf('Step 3 — Adaptive filter params: order=%d, iters=%d\n', M, n_iter);

%% ============================================================
% 4. RUN ADAPTIVE FILTERS
%    Functions return [e, e_hist]: e = cleaned signal,
%    e_hist = first n_iter samples for convergence.
% ============================================================
tic; [e_lms, e_hist_lms]   = adaptive_lms (ecg_noisy, noise_ref, M, mu_lms,  n_iter); t_lms  = toc;
tic; [e_nlms, e_hist_nlms] = adaptive_nlms(ecg_noisy, noise_ref, M, mu_nlms, n_iter); t_nlms = toc;
tic; [e_rls, e_hist_rls]   = adaptive_rls (ecg_noisy, noise_ref, M, lam_rls, delta, n_iter); t_rls  = toc;

fprintf('Step 4 — Adaptive filtering complete\n');
fprintf('  Execution time: LMS=%.4fs, NLMS=%.4fs, RLS=%.4fs\n', t_lms, t_nlms, t_rls);

%% ============================================================
% 5. CONVENTIONAL FIR NOTCH FILTER (BASELINE)
%    Use zero-phase filtering (filtfilt) so the comparison with
%    the adaptive (non-causal, full-record) filters is fair.
% ============================================================
b_notch = fir1(64, [49 51]/(Fs/2), 'bandstop');   % even tap count
e_fir   = filtfilt(b_notch, 1, ecg_noisy);
tic; e_fir = filtfilt(b_notch, 1, ecg_noisy); t_fir = toc;   % measure time too

fprintf('Step 5 — Conventional FIR notch filter applied\n');

%% ============================================================
% 6. METRICS  (use e = cleaned signal, NOT the noise estimate y)
% ============================================================
snr_noisy = compute_snr(ecg_noisy, ecg_clean);
snr_lms   = compute_snr(e_lms,   ecg_clean);
snr_nlms  = compute_snr(e_nlms,  ecg_clean);
snr_rls   = compute_snr(e_rls,   ecg_clean);
snr_fir   = compute_snr(e_fir,   ecg_clean);

mse_lms  = mean((e_lms  - ecg_clean).^2);
mse_nlms = mean((e_nlms - ecg_clean).^2);
mse_rls  = mean((e_rls  - ecg_clean).^2);
mse_fir  = mean((e_fir  - ecg_clean).^2);

fprintf('\n=== Step 6 — Performance Comparison ===\n');
fprintf('%-12s %10s %12s %12s %10s\n', 'Method','SNR(dB)','SNR Gain','MSE','Time(s)');
fprintf('%-12s %10.2f %11.2f %12.5f %10.4f\n', 'Noisy', snr_noisy, 0, mean((ecg_noisy-ecg_clean).^2), 0);
fprintf('%-12s %10.2f %11.2f %12.5f %10.4f\n', 'LMS',   snr_lms,  snr_lms-snr_noisy, mse_lms,  t_lms);
fprintf('%-12s %10.2f %11.2f %12.5f %10.4f\n', 'NLMS',  snr_nlms, snr_nlms-snr_noisy, mse_nlms, t_nlms);
fprintf('%-12s %10.2f %11.2f %12.5f %10.4f\n', 'RLS',   snr_rls,  snr_rls-snr_noisy, mse_rls,  t_rls);
fprintf('%-12s %10.2f %11.2f %12.5f %10.4f\n', 'FIR-notch', snr_fir, snr_fir-snr_noisy, mse_fir, t_fir);

%% ============================================================
% 7. VISUALIZATION
% ============================================================
fig = figure('Color','w','Position',[80 80 1000 1100]);
title('Research Project 08 — Adaptive Filtering for ECG Noise Removal');

subplot(6,1,1);
plot(t, ecg_clean, 'k','LineWidth',1.3);
title('Clean ECG (Reference)'); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,2);
plot(t, ecg_noisy, 'b','LineWidth',0.7);
title(sprintf('Noisy ECG (SNR = %.1f dB)', snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,3);
plot(t, e_lms, 'r','LineWidth',0.7);
title(sprintf('LMS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_lms, snr_lms-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,4);
plot(t, e_nlms, 'g','LineWidth',0.7);
title(sprintf('NLMS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_nlms, snr_nlms-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,5);
plot(t, e_rls, 'c','LineWidth',0.7);
title(sprintf('RLS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_rls, snr_rls-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,6);
plot(t, e_fir, 'm','LineWidth',0.7);
title(sprintf('FIR Notch Filtered (SNR = %.1f dB, gain %.1f dB)', snr_fir, snr_fir-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'adaptive_filtering_ecg.png'),'Resolution',300);

% Convergence plot (log scale, correct guard)
fig2 = figure('Color','w','Position',[80 80 800 450]);
title('Adaptive Filter Convergence (|Error|, first 500 samples)');
semilogy(1:n_iter, max(abs(e_hist_lms), eps), 'r','LineWidth',1.2); hold on;
semilogy(1:n_iter, max(abs(e_hist_nlms), eps), 'g','LineWidth',1.2);
semilogy(1:n_iter, max(abs(e_hist_rls), eps), 'c','LineWidth',1.2);
legend('LMS','NLMS','RLS','Location','best'); grid on;
xlabel('Sample index'); ylabel('|Error| (log scale)');
exportgraphics(fig2, fullfile(out_dir,'adaptive_filtering_convergence.png'),'Resolution',300);

%% ============================================================
% 8. VALIDATION ASSERTIONS
% ============================================================
assert(snr_rls >= snr_nlms, 'RLS should achieve >= NLMS SNR');
assert(snr_lms > snr_noisy && snr_nlms > snr_noisy && snr_rls > snr_noisy, ...
    'All adaptive filters must improve SNR over the noisy input');
assert(~any(isnan(e_rls)), 'RLS output must be finite');
fprintf('\n[adaptive_filtering_ecg] figures exported to Figures/\n');
fprintf('Validation assertions passed.\n');
fprintf('======================== Research Project 08 Complete ======================\n');

%% ============================================================
% LOCAL FUNCTIONS
%   Return: e = cleaned signal (d - w'x), e_hist = first n_iter
% ============================================================
function [e, e_hist] = adaptive_lms(d, x, M, mu, n_iter)
%   LMS (Least Mean Squares) adaptive filter
    w = zeros(M,1);
    e = zeros(size(d));
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        e(n) = d(n) - w' * x_vec;
        w = w + mu * e(n) * x_vec;
        if n <= n_iter, e_hist(n) = e(n); end
    end
end

function [e, e_hist] = adaptive_nlms(d, x, M, mu, n_iter)
%   NLMS (Normalized LMS) adaptive filter
    w = zeros(M,1);
    e = zeros(size(d));
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        e(n) = d(n) - w' * x_vec;
        norm_x = x_vec' * x_vec + 1e-8;
        w = w + (mu / norm_x) * e(n) * x_vec;
        if n <= n_iter, e_hist(n) = e(n); end
    end
end

function [e, e_hist] = adaptive_rls(d, x, M, lam, delta, n_iter)
%   RLS (Recursive Least Squares) adaptive filter
    w  = zeros(M,1);
    P  = delta * eye(M);
    e  = zeros(size(d));
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        e(n) = d(n) - w' * x_vec;
        Px = P * x_vec;
        k = Px / (lam + x_vec' * Px);
        w = w + k * e(n);
        P = (1/lam) * (P - k * Px');
        if n <= n_iter, e_hist(n) = e(n); end
    end
end

function snr = compute_snr(signal, clean)
%   Compute SNR: signal power vs error power
    noise = signal - clean;
    snr = 10*log10(mean(clean.^2) / mean(noise.^2));
end
