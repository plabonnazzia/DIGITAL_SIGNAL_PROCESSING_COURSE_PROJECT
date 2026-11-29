# Project 02 — Sampling and Quantization

## Problem Statement
A continuous-time signal must be converted to a discrete sequence before any
digital processing. Two fundamental steps govern this conversion: **sampling**
(taking instantaneous values at discrete times) and **quantisation**
(rounding each sample to a finite set of levels). If the sampling rate is too
low, high-frequency components alias into lower frequencies, corrupting the
signal irrecoverably. If the quantiser bit-depth is too low, quantisation
noise degrades the signal's dynamic range. This project investigates both
phenomena quantitatively.

## Theory
- **Nyquist-Shannon Sampling Theorem** — a bandlimited signal with maximum
  frequency `F_max` can be perfectly reconstructed from its samples provided
  the sampling rate satisfies `F_s ≥ 2·F_max`.
- **Quantisation** — mapping a continuous amplitude to one of `2^B` levels
  introduces a uniformly distributed quantisation error. Each additional bit
  reduces the error variance (and MSE) by a factor of four, improving SNR by
  approximately 6 dB.

## Methodology
1. Generate a 50 Hz test tone (`F_max = 50 Hz`).
2. **Sampling** — sample at `F_s = 60, 100, 200 Hz` and reconstruct via
   linear interpolation; compute reconstruction MSE for each rate.
3. **Quantisation** — round the normalised signal to `2, 4, 8` bits; compute
   MSE and SNR for each bit-depth.

## Expected Results
**Sampling** (reconstruction MSE):
| F_s (Hz) | Condition      | MSE      |
|----------|----------------|----------|
| 60       | Below 2·F_max  | High (aliased) |
| 100      | Equal 2·F_max  | Low |
| 200      | Above 2·F_max  | Very low |

**Quantisation**:
| Bits | MSE      | SNR (dB) ≈ |
|------|----------|-----------|
| 2    | 0.0833   | ~10.8     |
| 4    | 0.0208   | ~16.8     |
| 8    | 0.0052   | ~22.8     |

Each extra bit adds ~6 dB of SNR, confirming the theory.

## How to Run
```matlab
cd 02_Sampling_and_Quantization
sampling
```
Figure saved to `../Figures/sampling_theorem.png`.

## Files
- `sampling.m` — main project script
