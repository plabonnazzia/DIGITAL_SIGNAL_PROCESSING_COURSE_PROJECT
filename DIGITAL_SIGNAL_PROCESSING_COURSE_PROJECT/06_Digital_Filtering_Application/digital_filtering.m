%% digital_filtering.m
% ============================================================
% PROJECT 06 - DIGITAL FILTERING APPLICATION
% Course       : Digital Signal Processing (DSP)
% Objective    : Apply FIR and IIR filters to a noisy signal to
%                remove noise, and compare their performance
%                using time-domain and frequency-domain metrics.
%
% NOTE: Requires MATLAB Signal Processing Toolbox
%       (fir1, butter, filter, filtfilt).
%
% METHODOLOGY
%   1. Generate a clean 50 Hz tone.
%   2. Add white Gaussian noise to corrupt it.
%   3. Design FIR (order 50) and IIR (order 4) low-pass filters.
%   4. Filter with ZERO-PHASE filtfilt for BOTH, so the comparison
%      is like-for-like (no causal delay penalising the FIR).
%   5. Compare clean vs noisy vs filtered.
%   6. Compute SNR improvement for each filter.
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible

%% --- Parameters -------------------------------------------------
Fs = 1000;
t  = (0:1/Fs:1-1/Fs)';
f_clean = 50;
x_clean = sin(2*pi*f_clean*t);
x_noisy = x_clean + 0.5*randn(size(t));

fprintf('\n=== Project 06: Digital Filtering Application ===\n');

%% --- Filter designs --------------------------------------------
N_fir = 50;
b_fir = fir1(N_fir, 100/(Fs/2), 'low');

[a_iir, b_iir] = butter(4, 100/(Fs/2), 'low');

% Zero-phase filtering for BOTH (fair, delay-free comparison)
tic;  y_fir = filtfilt(b_fir, 1, x_noisy); t_fir = toc;
tic;  y_iir = filtfilt(b_iir, a_iir, x_noisy); t_iir = toc;

%% --- Metrics: SNR improvement ----------------------------------
snr_noisy = 10*log10(mean(x_clean.^2)/mean((x_noisy-x_clean).^2));
snr_fir   = 10*log10(mean(x_clean.^2)/mean((y_fir-x_clean).^2));
snr_iir   = 10*log10(mean(x_clean.^2)/mean((y_iir-x_clean).^2));

fprintf('SNR  noisy       : %.2f dB\n', snr_noisy);
fprintf('SNR  FIR filtered: %.2f dB\n', snr_fir);
fprintf('SNR  IIR filtered: %.2f dB\n', snr_iir);
fprintf('FIR SNR gain     : %.2f dB\n', snr_fir - snr_noisy);
fprintf('IIR SNR gain     : %.2f dB\n', snr_iir - snr_noisy);

%% --- Visualisation ----------------------------------------------
fig = figure('Color','w','Position',[80 80 900 900]);
title('Project 06 — Digital Filtering: Noise Removal (zero-phase)');

subplot(4,1,1);
plot(t, x_clean, 'k','LineWidth',1.2);
title('Clean Signal (50 Hz)'); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(4,1,2);
plot(t, x_noisy, 'b','LineWidth',1);
title(sprintf('Noisy Signal (SNR = %.1f dB)', snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(4,1,3);
plot(t, y_fir, 'r','LineWidth',1);
title(sprintf('FIR Filtered (SNR = %.1f dB, gain %.1f dB)', snr_fir, snr_fir-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(4,1,4);
plot(t, y_iir, 'g','LineWidth',1);
title(sprintf('IIR Filtered (SNR = %.1f dB, gain %.1f dB)', snr_iir, snr_iir-snr_noisy)); grid on; xlabel('Time [s]'); ylabel('Amplitude');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'digital_filtering.png'),'Resolution',300);

%% --- Validation assertions -------------------------------------
assert(snr_fir > snr_noisy && snr_iir > snr_noisy, 'Both filters must improve SNR');
fprintf('\n[digital_filtering] figure exported to Figures/\n');
fprintf('Validation assertions passed.\n');
