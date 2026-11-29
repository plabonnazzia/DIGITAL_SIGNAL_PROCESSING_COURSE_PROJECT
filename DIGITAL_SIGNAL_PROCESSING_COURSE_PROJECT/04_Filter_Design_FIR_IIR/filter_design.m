%% filter_design.m
% ============================================================
% PROJECT 04 - FILTER DESIGN (FIR AND IIR)
% Course       : Digital Signal Processing (DSP)
% Objective    : Design Low Pass, High Pass and Band Pass filters
%                using both FIR (Windowed-impulse) and IIR
%                (Butterworth) methods, and compare their
%                frequency responses.
%
% NOTE: Requires MATLAB Signal Processing Toolbox
%       (butter, fir1, freqz, filter).
%
% THEORY
%   FIR filters use a finite impulse response and are always stable,
%   with linear phase achievable via symmetric coefficients.
%   IIR filters use feedback and offer sharper transition bands for
%   a given order, but can introduce phase distortion and stability
%   issues. Butterworth filters provide a maximally flat passband.
%
% METHODOLOGY
%   1. Define cutoff frequencies and filter order.
%   2. Design LPF/HPF/BPF using both FIR (fir1) and IIR (butter).
%   3. Plot frequency responses (magnitude and phase) via freqz.
%   4. Compare FIR vs IIR response characteristics.
% ============================================================

clear; clc; close all;

%% --- Parameters -------------------------------------------------
Fs   = 1000;            % Sampling frequency [Hz]
Fc_lp = 100;            % Low-pass cutoff [Hz]
Fc_hp = 300;            % High-pass cutoff [Hz]
F1    = 150;  F2 = 400; % Band-pass edges [Hz]
N_fir = 50;             % FIR filter order
N_iir = 4;              % IIR filter order

fprintf('\n=== Project 04: Filter Design (FIR & IIR) ===\n');

%% --- FIR designs (windowed-sinc) ------------------------------
b_lp_fir = fir1(N_fir, Fc_lp/(Fs/2), 'low');
b_hp_fir = fir1(N_fir, Fc_hp/(Fs/2), 'high');
b_bp_fir = fir1(N_fir, [F1 F2]/(Fs/2), 'band');

%% --- IIR designs (Butterworth) --------------------------------
[a_lp_iir, b_lp_iir] = butter(N_iir, Fc_lp/(Fs/2), 'low');
[a_hp_iir, b_hp_iir] = butter(N_iir, Fc_hp/(Fs/2), 'high');
[a_bp_iir, b_bp_iir] = butter(N_iir, [F1 F2]/(Fs/2), 'band');

%% --- Plot frequency responses ---------------------------------
fig = figure('Color','w','Position',[80 80 900 950]);

title('Project 04 — Filter Design: FIR vs IIR Frequency Responses');

pairs = struct('title', {'Low Pass','High Pass','Band Pass'}, ...
               'fir',    {b_lp_fir,  b_hp_fir,  b_bp_fir}, ...
               'fir_a',  {1, 1, 1}, ...
               'iir_b',  {b_lp_iir, b_hp_iir, b_bp_iir}, ...
               'iir_a',  {a_lp_iir, a_hp_iir, a_bp_iir});

for k = 1:3
    subplot(3,2,2*k-1);
    [h_fir, f_fir] = freqz(pairs(k).fir, pairs(k).fir_a, 1024, Fs);
    plot(f_fir, abs(h_fir), 'b','LineWidth',1.2); hold on;
    [h_iir, f_iir] = freqz(pairs(k).iir_b, pairs(k).iir_a, 1024, Fs);
    plot(f_iir, abs(h_iir), 'r','LineWidth',1.2);
    title(pairs(k).title); legend('FIR','IIR','Location','best');
    grid on; xlabel('Frequency [Hz]'); ylabel('|H(f)|');
    xlim([0 Fs/2]);

    subplot(3,2,2*k);
    [h_fir, f_fir] = freqz(pairs(k).fir, pairs(k).fir_a, 1024, Fs);
    plot(f_fir, angle(h_fir), 'b','LineWidth',1.2); hold on;
    [h_iir, f_iir] = freqz(pairs(k).iir_b, pairs(k).iir_a, 1024, Fs);
    plot(f_iir, angle(h_iir), 'r','LineWidth',1.2);
    title([pairs(k).title,' — Phase']); legend('FIR','IIR','Location','best');
    grid on; xlabel('Frequency [Hz]'); ylabel('Phase [rad]');
    xlim([0 Fs/2]);
end

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'filter_design.png'),'Resolution',300);

fprintf('Filters designed:\n');
fprintf('  FIR (order %d): LPF(%d Hz), HPF(%d Hz), BPF(%d-%d Hz)\n', N_fir, Fc_lp, Fc_hp, F1, F2);
fprintf('  IIR Butterworth (order %d): same cutoffs\n', N_iir);
fprintf('[filter_design] figure exported to Figures/\n');
