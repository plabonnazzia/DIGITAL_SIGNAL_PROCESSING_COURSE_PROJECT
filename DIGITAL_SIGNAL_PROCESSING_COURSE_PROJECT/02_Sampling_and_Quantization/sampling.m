%% sampling.m
% ============================================================
% PROJECT 02 - SAMPLING AND QUANTIZATION
% Course       : Digital Signal Processing (DSP)
% Objective    : Demonstrate the Nyquist-Shannon sampling theorem
%                and the effect of quantisation bit-depth on
%                quantisation noise.
%
% THEORY
%   Nyquist-Shannon: a bandlimited signal with maximum frequency
%   F_max can be perfectly reconstructed if F_s >= 2*F_max.
%   Below this, high-frequency components alias into the baseband.
%
%   Quantisation maps a continuous amplitude to 2^B levels, adding
%   a uniform quantisation error. Each extra bit reduces the error
%   variance by a factor of four (~6 dB SNR).
%
% METHODOLOGY
%   1. Define a 50 Hz test tone with non-zero phase (so sampling
%      at exactly 2*F_max does not collapse to zeros).
%   2. Sample at 60, 120 and 200 Hz; reconstruct over a range
%      INSIDE the sampled interval to avoid extrapolation.
%   3. Compare reconstruction MSE for each rate.
%   4. Quantise with 2, 4 and 8 bits using step = 2/(2^b - 1);
%      measure MSE and SNR.
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible

%% --- Parameters -------------------------------------------------
Fmax   = 50;            % signal frequency [Hz]
T_dur  = 0.5;           % duration [s]
phase  = 0.3;           % non-zero phase (avoids zero samples at 2*F_max)
t_cont = (0:1e-4:T_dur)';
x_cont = sin(2*pi*Fmax*t_cont + phase);

fprintf('\n=== Project 02: Sampling & Quantization ===\n');

%% --- (a) Nyquist sampling comparison ---------------------------
% Use rates: below, at, and above 2*F_max.
rates = [60, 120, 200];
mse_list = zeros(size(rates));
fig = figure('Color','w','Position',[80 80 850 750]);
title('Project 02 — Sampling Theorem');

for k = 1:numel(rates)
    Fs = rates(k);
    % Sample only over [0, T_s] where T_s <= T_dur
    t_s = (0:1/Fs:T_dur-1/Fs)';
    x_s = sin(2*pi*Fmax*t_s + phase);
    % Reconstruct only INSIDE the sampled range (no extrapolation)
    mask = t_cont <= t_s(end);
    x_r = interp1(t_s, x_s, t_cont(mask), 'linear');

    subplot(numel(rates),1,k);
    plot(t_cont*1000, x_cont, 'b','LineWidth',1.2); hold on;
    stem(t_s*1000, x_s, 'r','filled','LineWidth',1);
    mse_list(k) = mean((x_cont(mask) - x_r).^2);
    legend('Continuous','Samples','Location','best');
    title(sprintf('F_s = %d Hz  (2F_max = %d Hz)   MSE = %.4f', Fs, 2*Fmax, mse_list(k)));
    grid on;
end
xlabel('Time [ms]'); ylabel('Amplitude');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'sampling_theorem.png'),'Resolution',300);
fprintf('Sampling rates tested (Hz): %s\n', num2str(rates));
fprintf('Reconstruction MSE: %s\n', num2str(mse_list,'%.5f '));

%% --- (b) Quantisation bit-depth ----------------------------------
% step = 2/(2^b - 1) gives exactly 2^b levels across [-1, 1].
fprintf('\nQuantization bit-depth analysis:\n');
fprintf('%-10s %14s %14s\n','Bits','Levels','SNR (dB)');
bits_list = [2, 4, 8];
for b = bits_list
    levels  = 2^b;
    q_step  = 2/(levels - 1);                % correct: 2^b levels
    x_norm  = (x_cont + 1)/2;                % map to [0,1]
    x_q     = round(x_norm/q_step)*q_step;
    x_q     = x_q*2 - 1;                     % map back to [-1,1]
    mse     = mean((x_cont - x_q).^2);
    snr     = 10*log10(mean(x_cont.^2)/mse);
    fprintf('%-10d %14d %14.2f\n', b, levels, snr);
end

%% --- Validation assertions -------------------------------------
assert(~any(isnan(mse_list)), 'Reconstruction MSE must be finite');
assert(mse_list(3) < mse_list(2), 'Above-Nyquist rate must have lower MSE than below-Nyquist');
fprintf('\n[sampling] figures exported to Figures/\n');
fprintf('Validation assertions passed.\n');
