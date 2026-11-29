# Project 06 — Digital Filtering Application

## Problem Statement
Real-world signals are corrupted by noise — measurement noise, interference,
or transmission artifacts. Digital filtering is the primary technique for
recovering the underlying clean signal. This project applies both FIR and
IIR low-pass filters to a noisy tone, compares their noise-reduction
performance, and quantifies the improvement using the Signal-to-Noise Ratio
(SNR).

## Theory
- **FIR filtering** applies a finite impulse response via convolution. It is
  stable and can be designed for linear phase, preserving the shape of the
  desired signal.
- **IIR filtering** uses feedback, achieving sharper cutoffs for a smaller
  order. Using `filtfilt` (forward-backward filtering) removes phase
  distortion, yielding a **zero-phase** filtered output — ideal for
  comparison.
- **SNR** quantifies signal quality: `SNR = 10·log10(P_signal / P_noise)`.
  SNR **gain** = filtered SNR − noisy SNR.

## Methodology
1. Generate a clean **50 Hz** tone (`Fs = 1000 Hz`).
2. Add white Gaussian noise (σ = 0.5) to corrupt the signal.
3. Design a **FIR** low-pass filter (order 50, cutoff 100 Hz) and an **IIR**
   Butterworth low-pass filter (order 4, cutoff 100 Hz).
4. Filter the noisy signal with each (IIR via zero-phase `filtfilt`).
5. Compute SNR for noisy, FIR-filtered, and IIR-filtered signals.
6. Plot clean, noisy, and both filtered signals.

## Expected Results
| Signal           | SNR (dB) | SNR Gain (dB) |
|------------------|----------|---------------|
| Noisy            | low      | —             |
| FIR filtered     | higher   | positive gain |
| IIR filtered     | higher   | positive gain |

Both filters substantially recover the 50 Hz tone. The **IIR** filter
typically achieves a higher SNR gain for a much lower order, thanks to its
sharper cutoff; the **FIR** filter preserves phase (linear) and is
numerically stable. This demonstrates the practical trade-off between
filtering performance, order, and phase fidelity.

## How to Run
```matlab
cd 06_Digital_Filtering_Application
digital_filtering
```
Figure saved to `../Figures/digital_filtering.png`.

> **Note:** Requires the **Signal Processing Toolbox**.

## Files
- `digital_filtering.m` — main project script
