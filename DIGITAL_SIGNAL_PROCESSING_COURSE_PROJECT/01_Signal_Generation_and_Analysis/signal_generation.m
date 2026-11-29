%% signal_generation.m
% ============================================================
% PROJECT 01 - SIGNAL GENERATION AND ANALYSIS
% Course       : Digital Signal Processing (DSP)
% Objective    : Generate and characterise canonical discrete-time
%                signals (sine, cosine, square, sawtooth, triangular,
%                chirp, noise) and compute their time-domain metrics.
%
% METHODOLOGY
%   1. Define signals analytically from their mathematical forms.
%   2. Parameterise by sampling frequency Fs, duration and amplitude.
%   3. Compute peak, RMS, energy and power.
%   4. Export figures to Figures/ for the report.
% ============================================================

clear; clc; close all;

rng(42);                    % reproducible

%% --- Parameters -------------------------------------------------
Fs     = 1000;      % Sampling frequency [Hz]
T_dur  = 1;         % Duration [s]
t      = (0:1/Fs:T_dur-1/Fs)';
amp    = 1.0;
omega  = 2*pi*50;   % 50 Hz

%% --- Signal definitions ----------------------------------------
x_sine   = amp*sin(omega*t);
x_cosine = amp*cos(omega*t);
x_square = amp*square(omega*t);
x_saw    = amp*sawtooth(omega*t);
x_tri    = amp*(2*abs(2*((omega*t)/(2*pi) - floor((omega*t)/(2*pi)+0.5))) - 1);
x_chirp  = amp*chirp(t, 50, T_dur, 200);
x_noise  = 0.2*randn(size(t));

signals = struct('name', {'sine','cosine','square','sawtooth','triangular','chirp','white_noise'}, ...
                 'data',  {x_sine, x_cosine, x_square, x_saw, x_tri, x_chirp, x_noise});

%% --- Time-domain analysis ---------------------------------------
fprintf('\n=== Project 01: Time-Domain Analysis ===\n');
fprintf('%-14s %12s %12s %12s %12s\n', 'Signal','Peak','RMS','Energy','Power');
fprintf('%-14s %12s %12s %12s %12s\n', '----','----','----','------','-----');

for k = 1:numel(signals)
    x = signals(k).data;
    peak = max(abs(x));
    rms  = sqrt(mean(x.^2));
    e    = sum(x.^2);
    p    = rms^2;
    fprintf('%-14s %12.4f %12.4f %12.4f %12.4f\n', signals(k).name, peak, rms, e, p);
end

%% --- Visualisation ----------------------------------------------
fig = figure('Color','w','Position',[80 80 800 700]);
title('Project 01 — Discrete-Time Signal Generation');
for k = 1:numel(signals)
    subplot(numel(signals),1,k);
    plot(t*1000, signals(k).data, 'LineWidth', 1.2);
    ylabel(signals(k).name);
    grid on;
    if k == numel(signals), xlabel('Time [ms]'); end
end

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'signal_generation.png'),'Resolution',300);
fprintf('\n[signal_generation] figure exported to Figures/\n');
