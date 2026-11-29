%% main_final_project.m
% ============================================================
% FINAL PROJECT - DIGITAL SIGNAL PROCESSING COURSE PROJECT
% Course       : Digital Signal Processing (DSP)
% Title        : Comprehensive Signal Processing Pipeline —
%                From Signal Generation to Noise-Recovered
%                Filtering with Spectral Analysis
%
% OBJECTIVE
%   Demonstrate a complete, professional DSP pipeline that
%   integrates every module of the course:
%       Generation -> Sampling -> Spectrum (FFT) ->
%       Filtering -> Result Analysis
%
% NOTE: Requires MATLAB Signal Processing Toolbox
%       (butter, fir1, filter, filtfilt, fft).
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible

fprintf('============================================================\n');
fprintf('  FINAL PROJECT — DIGITAL SIGNAL PROCESSING PIPELINE\n');
fprintf('============================================================\n\n');

%% --- 1. Signal Generation ---------------------------------------
Fs = 2000;                       % sampling frequency [Hz]
t  = (0:1/Fs:1-1/Fs)';
f1 = 50;  f2 = 150;              % desired tones
x_clean = sin(2*pi*f1*t) + 0.5*sin(2*pi*f2*t);

noise = 0.3*randn(size(t));
x_noisy = x_clean + noise;

fprintf('Step 1 — Signal Generation\n');
fprintf('  Fs = %d Hz, tones at %d Hz and %d Hz\n', Fs, f1, f2);

%% --- 2. Sampling Check (derive fmax from the signal) ----------
fprintf('Step 2 — Sampling\n');
% True maximum frequency of the composite signal
fmax = max(f1, f2);
if Fs >= 2*fmax
    fprintf('  Fs = %d Hz >= 2*Fmax = %d Hz  -> Nyquist satisfied\n', Fs, 2*fmax);
else
    fprintf('  WARNING: Fs = %d Hz < 2*Fmax = %d Hz -> ALIASING\n', Fs, 2*fmax);
end

%% --- 3. Spectrum Analysis (FFT) -------------------------------
fprintf('Step 3 — Spectrum Analysis\n');
N = length(x_noisy);
X_clean = fft(x_clean);
X_noisy = fft(x_noisy);
f_axis  = Fs*(0:N/2)/N;
X_clean_mag = abs(X_clean(1:N/2+1))/N;
X_clean_mag(2:N/2) = 2 * X_clean_mag(2:N/2);
X_noisy_mag = abs(X_noisy(1:N/2+1))/N;
X_noisy_mag(2:N/2) = 2 * X_noisy_mag(2:N/2);

%% --- 4. Filter Design & Filtering (zero-phase for both) -------
fprintf('Step 4 — Filtering (FIR & IIR, zero-phase)\n');
Fc = 200;                        % cutoff (pass both tones, block noise)

b_fir = fir1(64, Fc/(Fs/2), 'low');
[a_iir, b_iir] = butter(6, Fc/(Fs/2), 'low');

tic; y_fir = filtfilt(b_fir, 1, x_noisy); t_fir = toc;
tic; y_iir = filtfilt(b_iir, a_iir, x_noisy); t_iir = toc;

%% --- 5. Metrics (SNR) -----------------------------------------
snr_noisy = 10*log10(mean(x_clean.^2)/mean((x_noisy-x_clean).^2));
snr_fir   = 10*log10(mean(x_clean.^2)/mean((y_fir-x_clean).^2));
snr_iir   = 10*log10(mean(x_clean.^2)/mean((y_iir-x_clean).^2));

fprintf('Step 5 — Results\n');
fprintf('  SNR  Noisy       : %.2f dB\n', snr_noisy);
fprintf('  SNR  FIR filtered: %.2f dB  (gain %.2f dB)\n', snr_fir, snr_fir-snr_noisy);
fprintf('  SNR  IIR filtered: %.2f dB  (gain %.2f dB)\n', snr_iir, snr_iir-snr_noisy);

%% --- 6. Visualisation -------------------------------------------
fig = figure('Color','w','Position',[80 80 950 1000]);
title('Final Project — DSP Pipeline: Signal Recovery');

subplot(4,1,1);
plot(t*1000, x_clean, 'k','LineWidth',1.3);
title('Clean Signal (50 Hz + 150 Hz)'); grid on; xlabel('Time [ms]'); ylabel('Amplitude');

subplot(4,1,2);
plot(t*1000, x_noisy, 'b','LineWidth',0.8);
title(sprintf('Noisy Signal (SNR = %.1f dB)', snr_noisy)); grid on; xlabel('Time [ms]'); ylabel('Amplitude');

subplot(4,1,3);
plot(f_axis, X_clean_mag, 'k','LineWidth',1.2); hold on;
plot(f_axis, X_noisy_mag, 'b','LineWidth',0.7);
title('Magnitude Spectrum: Clean vs Noisy'); grid on; xlabel('Frequency [Hz]'); ylabel('|X(f)|');
xlim([0 500]);

subplot(4,1,4);
plot(t*1000, y_fir, 'r','LineWidth',1); hold on;
plot(t*1000, y_iir, 'g','LineWidth',1);
plot(t*1000, x_clean, 'k--','LineWidth',1.3);
title('Filtered Signals vs Clean Reference'); grid on; xlabel('Time [ms]'); ylabel('Amplitude');
legend('FIR','IIR','Clean','Location','best');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'final_project.png'),'Resolution',300);

%% --- Validation assertions -------------------------------------
assert(snr_fir > snr_noisy && snr_iir > snr_noisy, 'Filters must improve SNR');
fprintf('\n[final_project] figure exported to Figures/\n');
fprintf('========================== Final Project Complete ==========================\n');
