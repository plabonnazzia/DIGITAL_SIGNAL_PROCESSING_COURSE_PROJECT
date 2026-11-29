%% sampling.m
% ============================================================
% PROJECT 02 - SAMPLING AND QUANTIZATION
% Course       : Digital Signal Processing (DSP)
% Objective    : Demonstrate the Nyquist-Shannon sampling theorem
%                and the effect of quantisation bit-depth on
%                quantisation noise.
%
% THEORY
%   Nyquist-Shannon: a bandlimited signal with max frequency F_max
%   can be perfectly reconstructed if F_s >= 2*F_max. Below this,
%   high-frequency components alias into the baseband.
%
%   Quantisation maps a continuous amplitude to 2^B levels, adding
%   a uniform quantisation error. Each extra bit reduces the error
%   variance by a factor of four.
%
% METHODOLOGY
%   1. Define a 50 Hz test tone.
%   2. Sample at 60, 100 and 200 Hz to show aliasing vs correct sampling.
%   3. Compare reconstruction quality via MSE for each rate.
%   4. Quantise with 2, 4 and 8 bits; measure MSE and SNR.
% ============================================================

clear; clc; close all;

%% --- Parameters -------------------------------------------------
Fmax   = 50;            % signal frequency [Hz]
T_dur  = 0.5;           % duration [s]
t_cont = (0:1e-4:T_dur)';
x_cont = sin(2*pi*Fmax*t_cont);

fprintf('\n=== Project 02: Sampling & Quantization ===\n');

%% --- (a) Nyquist sampling comparison ---------------------------
rates = [60, 100, 200];
mse_list = zeros(size(rates));
fig = figure('Color','w','Position',[80 80 850 750]);
title('Project 02 — Sampling Theorem');

for k = 1:numel(rates)
    Fs = rates(k);
    t_s  = (0:1/Fs:T_dur-1/Fs)';
    x_s  = sin(2*pi*Fmax*t_s);
    x_r  = interp1(t_s, x_s, t_cont, 'linear');

    subplot(numel(rates),1,k);
    plot(t_cont*1000, x_cont, 'b','LineWidth',1.2); hold on;
    stem(t_s*1000, x_s, 'r','filled','LineWidth',1);
    mse_list(k) = mean((x_cont - x_r).^2);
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
fprintf('\nQuantization bit-depth analysis:\n');
fprintf('%-10s %14s %14s\n','Bits','MSE','SNR (dB)');
bits_list = [2, 4, 8];
for b = bits_list
    levels  = 2^b;
    q_step  = 2/levels;
    x_norm  = (x_cont + 1)/2;
    x_q     = round(x_norm/q_step)*q_step;
    x_q     = x_q*2 - 1;
    mse     = mean((x_cont - x_q).^2);
    snr     = 10*log10(mean(x_cont.^2)/mse);
    fprintf('%-10d %14.6f %14.2f\n', b, mse, snr);
end
fprintf('[sampling] figures exported to Figures/\n');
