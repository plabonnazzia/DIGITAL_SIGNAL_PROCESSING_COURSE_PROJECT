# Project 03 — FFT and Spectrum Analysis

## Problem Statement
Time-domain analysis alone does not reveal the frequency content of a signal.
To understand which frequencies are present — and with what amplitude and
phase — the signal must be transformed into the frequency domain. The
Discrete Fourier Transform (DFT) provides this mapping, and the Fast Fourier
Transform (FFT) computes it efficiently. This project applies the FFT to a
composite signal with known frequency components and verifies the recovered
spectrum.

## Theory
The DFT of an N-point sequence `x[n]` is defined as:

```
X[k] = Σ x[n] · exp(−j·2π·k·n/N)
```

The FFT is an `O(N log N)` algorithm to compute the DFT. The frequency
resolution is `Δf = Fs/N`. The one-sided magnitude spectrum is obtained by
normalising `|X[k]|` by `N` and retaining the first `N/2+1` bins.

## Methodology
1. Construct a composite signal with **50 Hz** and **120 Hz** components
   (amplitudes 1.0 and 0.5), sampled at `Fs = 1000 Hz`, `N = 1000`.
2. Compute the FFT and normalise the magnitude spectrum.
3. Plot the **time-domain signal**, **magnitude spectrum**, and **phase spectrum**.
4. Verify that the peaks occur at the expected frequencies (50 Hz, 120 Hz).

## Expected Results
- Frequency resolution: `Δf = Fs/N = 1 Hz`.
- Magnitude spectrum (one-sided, bins 2..N/2 doubled) shows two distinct
  peaks at **50 Hz** (amplitude **1.000**) and **120 Hz** (amplitude
  **0.500**), exactly matching the input components.
- Assertions verify the peak frequencies and amplitudes.
- Phase spectrum shows the phase offset of each component.

## How to Run
```matlab
cd 03_FFT_and_Spectrum_Analysis
fft_analysis
```
Figure saved to `../Figures/fft_spectrum.png`.

## Files
- `fft_analysis.m` — main project script
