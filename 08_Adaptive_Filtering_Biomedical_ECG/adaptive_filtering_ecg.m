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
% GOAL
% ----
% Compare LMS, NLMS and RLS adaptive filters for ECG noise
% removal, and benchmark them against a conventional FIR notch
% filter using MSE, SNR improvement and execution time.
%
% METHODOLOGY
%   1. Synthesise a realistic ECG signal (PQRST morphology).
%   2. Corrupt it with PLI (50 Hz), baseline wander and noise.
%   3. Apply adaptive filters (LMS, NLMS, RLS) using a noise
%      reference channel.
%   4. Apply a conventional FIR notch filter as baseline.
%   5. Compare: MSE, SNR, execution time, convergence.
%   6. Export figures and a summary table.
%
% NOTE: Requires MATLAB Signal Processing Toolbox (for FIR
%       notch and SNR helper). Base LMS/NLMS/RLS implemented
%       here for transparency.
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible random numbers

fprintf('============================================================\n');
fprintf('  RESEARCH PROJECT 08 — ADAPTIVE FILTERING FOR ECG\n');
fprintf('============================================================\n\n');

%% ============================================================
% 1. SYNTHETIC ECG SIGNAL GENERATION
% ============================================================
Fs = 250;                    % ECG sampling frequency [Hz] (standard)
T  = 10;                     % duration [s]
t  = (0:1/Fs:T-1/Fs)';

% Heart rate ~ 75 bpm -> beat period
bpm = 75;
beat_period = 60/bpm;        % seconds per beat
n_beats = floor(T / beat_period);

ecg_clean = zeros(size(t));

% PQRST model: each component modelled as a Gaussian-shaped pulse.
% Relative amplitudes: P=0.15, Q=-0.1, R=1.0, S=-0.25, T=0.3
for b = 1:n_beats
    beat_start = (b-1)*beat_period*Fs;
    if beat_start > numel(t), break; end

    % Component offsets (seconds), amplitudes, widths
    comp_off = [-0.16 -0.10 0.00 0.03 0.28];
    comp_amp = [ 0.15 -0.10 1.00 -0.25 0.30];
    comp_w   = [ 0.025 0.015 0.012 0.020 0.050 ];
    for c = 1:5
        tc = beat_start/Fs + comp_off(c);
        idx = round(tc*Fs) + (1:round(comp_w(c)*Fs*4));
        idx = idx(idx>=1 & idx<=numel(t));
        if isempty(idx), continue; end
        tt = (idx - round(tc*Fs))/Fs;
        gauss = comp_amp(c) * exp(-(tt.^2)/(2*(comp_w(c)/2)^2));
        ecg_clean(idx) = ecg_clean(idx) + gauss;
    end
end

% Normalise
ecg_clean = ecg_clean / max(abs(ecg_clean));

fprintf('Step 1 — ECG generated: Fs=%d Hz, %d beats, %d samples\n', ...
        Fs, n_beats, numel(t));

%% ============================================================
% 2. NOISE MODEL (corrupt the clean ECG)
% ============================================================
% (a) Power-line interference: 50 Hz sinusoid
pli = 0.2 * sin(2*pi*50*t + 0.5);

% (b) Baseline wander: slow low-frequency drift (< 1 Hz)
wander = 0.15 * sin(2*pi*0.3*t) + 0.05*sin(2*pi*0.7*t);

% (c) Muscle artifact / broadband noise
emg = 0.08 * randn(size(t));

% Noise reference channel: a clean 50 Hz reference (for adaptive
% cancellation). In practice this comes from a lead that does not
% contain the ECG but picks up the same interference.
noise_ref = sin(2*pi*50*t + 0.5);

% Corrupted (observed) signal
ecg_noisy = ecg_clean + pli + wander + emg;

fprintf('Step 2 — Noise added: 50Hz PLI, baseline wander, EMG noise\n');

%% ============================================================
% 3. ADAPTIVE FILTER PARAMETERS
% ============================================================
M = 32;                 % filter order
mu_lms   = 0.01;        % LMS step size
mu_nlms  = 0.05;        % NLMS step size
lam_rls  = 0.98;        % RLS forgetting factor
n_iter  = 500;          % iterations for convergence analysis

fprintf('Step 3 — Adaptive filter params: order=%d, iters=%d\n', M, n_iter);

%% ============================================================
% 4. RUN ADAPTIVE FILTERS
% ============================================================
tic; [y_lms, w_lms, e_lms]   = adaptive_lms (ecg_noisy, noise_ref, M, mu_lms,  n_iter); t_lms  = toc;
tic; [y_nlms, w_nlms, e_nlms] = adaptive_nlms(ecg_noisy, noise_ref, M, mu_nlms, n_iter); t_nlms = toc;
tic; [y_rls, w_rls, e_rls]   = adaptive_rls (ecg_noisy, noise_ref, M, lam_rls, n_iter); t_rls  = toc;

fprintf('Step 4 — Adaptive filtering complete\n');
fprintf('  Execution time: LMS=%.4fs, NLMS=%.4fs, RLS=%.4fs\n', t_lms, t_nlms, t_rls);

%% ============================================================
% 5. CONVENTIONAL FIR NOTCH FILTER (BASELINE)
% ============================================================
% Notch at 50 Hz to remove PLI, for comparison
b_notch = fir1(63, [49 51]/(Fs/2), 'bandstop');
y_fir = filter(b_notch, 1, ecg_noisy);
t_fir = 0;   % FIR is a single pass (not iterative)

fprintf('Step 5 — Conventional FIR notch filter applied\n');

%% ============================================================
% 6. METRICS
% ============================================================
snr_noisy = compute_snr(ecg_noisy, ecg_clean);
snr_lms   = compute_snr(y_lms,   ecg_clean);
snr_nlms  = compute_snr(y_nlms,  ecg_clean);
snr_rls   = compute_snr(y_rls,   ecg_clean);
snr_fir   = compute_snr(y_fir,   ecg_clean);

mse_lms  = mean((y_lms  - ecg_clean).^2);
mse_nlms = mean((y_nlms - ecg_clean).^2);
mse_rls  = mean((y_rls  - ecg_clean).^2);
mse_fir  = mean((y_fir  - ecg_clean).^2);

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
plot(t, y_lms, 'r','LineWidth',0.7);
title(sprintf('LMS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_lms, snr_lms-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,4);
plot(t, y_nlms, 'g','LineWidth',0.7);
title(sprintf('NLMS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_nlms, snr_nlms-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,5);
plot(t, y_rls, 'c','LineWidth',0.7);
title(sprintf('RLS Filtered (SNR = %.1f dB, gain %.1f dB)', snr_rls, snr_rls-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(6,1,6);
plot(t, y_fir, 'm','LineWidth',0.7);
title(sprintf('FIR Notch Filtered (SNR = %.1f dB, gain %.1f dB)', snr_fir, snr_fir-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'adaptive_filtering_ecg.png'),'Resolution',300);

% Convergence plot
fig2 = figure('Color','w','Position',[80 80 800 450]);
title('Adaptive Filter Convergence (Mean |Error|, first 500 samples)');
semilogy(1:n_iter, abs(e_lms(1:n_iter)+1e-10), 'r','LineWidth',1.2); hold on;
semilogy(1:n_iter, abs(e_nlms(1:n_iter)+1e-10), 'g','LineWidth',1.2);
semilogy(1:n_iter, abs(e_rls(1:n_iter)+1e-10), 'c','LineWidth',1.2);
legend('LMS','NLMS','RLS','Location','best'); grid on;
xlabel('Iteration'); ylabel('|Error| (log scale)');
exportgraphics(fig2, fullfile(out_dir,'adaptive_filtering_convergence.png'),'Resolution',300);

fprintf('\n[adaptive_filtering_ecg] figures exported to Figures/\n');
fprintf('======================== Research Project 08 Complete ======================\n');

%% ============================================================
% LOCAL FUNCTIONS  (must be at the end of the script)
% ============================================================
function [y, w_hist, e_hist] = adaptive_lms(d, x, M, mu, n_iter)
%   LMS (Least Mean Squares) adaptive filter
%   d = desired signal (noisy ECG), x = noise reference
    w = zeros(M,1);
    y = zeros(size(d));
    e = zeros(size(d));
    w_hist = zeros(n_iter, M);
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        y(n) = w' * x_vec;
        e(n) = d(n) - y(n);
        w = w + mu * e(n) * x_vec;
        if n <= n_iter
            w_hist(n,:) = w';
            e_hist(n)  = e(n);
        end
    end
end

function [y, w_hist, e_hist] = adaptive_nlms(d, x, M, mu, n_iter)
%   NLMS (Normalized LMS) adaptive filter
    w = zeros(M,1);
    y = zeros(size(d));
    e = zeros(size(d));
    w_hist = zeros(n_iter, M);
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        y(n) = w' * x_vec;
        e(n) = d(n) - y(n);
        norm_x = x_vec' * x_vec + 1e-8;
        w = w + (mu / norm_x) * e(n) * x_vec;
        if n <= n_iter
            w_hist(n,:) = w';
            e_hist(n)  = e(n);
        end
    end
end

function [y, w_hist, e_hist] = adaptive_rls(d, x, M, lam, n_iter)
%   RLS (Recursive Least Squares) adaptive filter
    w  = zeros(M,1);
    P  = eye(M) / 1e-3;
    y  = zeros(size(d));
    e  = zeros(size(d));
    w_hist = zeros(n_iter, M);
    e_hist = zeros(n_iter, 1);
    for n = M:numel(d)
        x_vec = x(n:-1:n-M+1);
        y(n) = w' * x_vec;
        e(n) = d(n) - y(n);
        k = (P * x_vec) / (lam + x_vec' * P * x_vec);
        w = w + k * e(n);
        P = (1/lam) * (P - k * x_vec' * P);
        if n <= n_iter
            w_hist(n,:) = w';
            e_hist(n)  = e(n);
        end
    end
end

function snr = compute_snr(signal, clean)
%   Compute SNR: signal power vs error power
    noise = signal - clean;
    snr = 10*log10(mean(clean.^2) / mean(noise.^2));
end
