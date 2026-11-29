%% convolution_correlation.m
% ============================================================
% PROJECT 05 - CONVOLUTION AND CORRELATION
% Course       : Digital Signal Processing (DSP)
% Objective    : Compute linear and circular convolution of two
%                sequences, and auto-/cross-correlation, and
%                interpret their physical meaning.
%
% THEORY
%   Linear convolution  y[n] = sum_k x[k] * h[n-k]
%       Models the output of an LTI system with impulse
%       response h[n] driven by input x[n].
%
%   Circular convolution is the periodic equivalent. For N-point
%   circular convolution, both sequences must be zero-padded to
%   the SAME length N, then FFT-multiplied and inverse-FFT'd.
%
%   Correlation measures similarity:
%       Auto-correlation  -> self-similarity / periodicity
%       Cross-correlation -> time delay between two signals.
%
% METHODOLOGY
%   1. Define two short sequences x[n] and h[n].
%   2. Compute linear convolution (conv).
%   3. Compute circular convolution via FFT (equal lengths).
%   4. Compute auto- and cross-correlation.
%   5. Visualise all results with validation assertions.
% ============================================================

clear; clc; close all;

%% --- Sequences --------------------------------------------------
x = [1 2 3 4];
h = [1 1 1];

fprintf('\n=== Project 05: Convolution & Correlation ===\n');
fprintf('x[n] = %s\n', num2str(x));
fprintf('h[n] = %s\n', num2str(h));

%% --- Convolution ------------------------------------------------
y_lin = conv(x, h);                         % linear convolution

% Circular convolution: zero-pad BOTH to the same length N = Lx+Lh-1
% so the FFTs have matching dimensions.
N_circ = length(x) + length(h) - 1;
x_pad = [x zeros(1, N_circ - length(x))];
h_pad = [h zeros(1, N_circ - length(h))];
y_circ = ifft(fft(x_pad) .* fft(h_pad));
y_circ = real(y_circ);

fprintf('\nLinear convolution  y[n] = %s\n', num2str(y_lin));
fprintf('Circular convolution y[n] = %s\n', num2str(round(y_circ)));

%% --- Correlation -----------------------------------------------
ac = xcorr(x);                              % auto-correlation of x
cc = xcorr(x, h);                          % cross-correlation

fprintf('Auto-correlation of x = %s\n', num2str(ac));
fprintf('Cross-correlation x vs h = %s\n', num2str(cc));

%% --- Visualisation ----------------------------------------------
fig = figure('Color','w','Position',[80 80 900 750]);
title('Project 05 — Convolution & Correlation');

subplot(5,1,1); stem(x, 'filled','LineWidth',1.2); title('x[n]'); grid on;
subplot(5,1,2); stem(h, 'filled','LineWidth',1.2); title('h[n]'); grid on;
subplot(5,1,3); stem(y_lin, 'filled','LineWidth',1.2); title('Linear Convolution'); grid on;
subplot(5,1,4); stem(ac, 'filled','LineWidth',1.2); title('Auto-Correlation of x[n]'); grid on;
subplot(5,1,5); stem(cc, 'filled','LineWidth',1.2); title('Cross-Correlation (x vs h)'); grid on;
xlabel('n'); ylabel('Amplitude');

fig_dir = fileparts(mfilename('fullpath'));
out_dir  = fullfile(fig_dir, '..', 'Figures');
if ~exist(out_dir,'dir'), mkdir(out_dir); end
exportgraphics(fig, fullfile(out_dir,'convolution_correlation.png'),'Resolution',300);

%% --- Validation assertions -------------------------------------
assert(isequal(y_lin, [1 3 6 9 7 4]), 'Linear convolution mismatch');
assert(abs(sum(y_circ) - sum(y_lin)) < 1e-6, 'Circular convolution must equal linear over the padded length');
assert(isequal(ac, flip(ac)), 'Auto-correlation should be symmetric');
fprintf('\n[convolution_correlation] figure exported to Figures/\n');
fprintf('Validation assertions passed.\n');
