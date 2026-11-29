%% fft_analysis.m
% ============================================================
% PROJECT 03 - FFT AND SPECTRUM ANALYSIS
% Course       : Digital Signal Processing (DSP)
% Objective    : Determine the frequency-domain representation of
%                a signal using the Discrete Fourier Transform (DFT)
%                and the Fast Fourier Transform (FFT), and visualise
%                magnitude and phase spectra.
%
% THEORY
%   The DFT converts a finite-length sequence x[n] into its
%   frequency-domain representation X[k]:
%       X[k] = sum_{n=0}^{N-1} x[n] * exp(-j*2*pi*k*n/N)
%   The FFT is an efficient O(N log N) algorithm to compute the DFT.
%
% METHODOLOGY
%   1. Build a composite signal with known frequency components.
%   2. Compute the FFT and normalise the magnitude spectrum.
%   3. Plot magnitude and phase spectra.
%   4. Verify recovered frequencies match the known components.
% ============================================================

clear; clc; close all;

%% --- Parameters -------------------------------------------------
Fs = 1000;              % Sampling frequency [Hz]
T  = 1;                 % Duration [s]
t  = (0:1/Fs:T-1/Fs)';
f1 = 50;  f2 = 120;     % two frequency components

x = sin(2*pi*f1*t) + 0.5*sin(2*pi*f2*t);
N = length(x);

X = fft(x);
X_mag = abs(X)/N;
f = Fs*(0:(N/2))/N;

%% --- Results ----------------------------------------------------
fprintf('\n=== Project 03: FFT & Spectrum Analysis ===\n');
fprintf('Sampling freq Fs   = %d Hz\n', Fs);
fprintf('Number of samples N = %d\n', N);
fprintf('Frequency resolution = %.2f Hz\n', Fs/N);
fprintf('Expected components  = %d Hz, %d Hz\n', f1, f2);

%% --- Visualisation ----------------------------------------------
fig = figure('Color','w','Position',[80 80 900 750]);

subplot(3,1,1);
plot(t, x, 'LineWidth', 1.2);
title('Time-Domain Signal (50 Hz + 120 Hz)');
grid on; xlabel('Time [s]'); ylabel('Amplitude');

subplot(3,1,2);
plot(f, X_mag(1:N/2+1), 'LineWidth', 1.2);
title('Magnitude Spectrum');
grid on; xlabel('Frequency [Hz]'); ylabel('|X(f)|');
xlim([0 250]);

phase = angle(X(1:N/2+1));
subplot(3,1,3);
plot(f, phase, 'LineWidth', 1.2);
title('Phase Spectrum');
grid on; xlabel('Frequency [Hz]'); ylabel('Phase [rad]');
xlim([0 250]);

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'fft_spectrum.png'),'Resolution',300);
fprintf('\n[fft_analysis] figure exported to Figures/\n');
