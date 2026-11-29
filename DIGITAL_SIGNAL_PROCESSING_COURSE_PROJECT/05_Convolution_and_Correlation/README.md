# Project 05 — Convolution and Correlation

## Problem Statement
Two operations underpin almost all linear signal processing: **convolution**
and **correlation**. Convolution models how a linear time-invariant (LTI)
system transforms an input signal into an output signal. Correlation
measures the similarity between signals — revealing self-similarity
(auto-correlation) or time delays between them (cross-correlation).
Understanding both operations, including their linear and circular forms, is
essential for system analysis and signal matching.

## Theory
- **Linear Convolution** — `y[n] = Σ x[k]·h[n−k]`. Models the output of an LTI
  system with impulse response `h[n]` driven by input `x[n]`. The output
  length is `N_x + N_h − 1`.
- **Circular Convolution** — the periodic equivalent of convolution. Computed
  efficiently via the FFT: multiply in the frequency domain and inverse-FFT.
  Used in block-based processing and spectral analysis.
- **Auto-Correlation** — correlation of a signal with itself; reveals
  periodicity and self-similarity.
- **Cross-Correlation** — similarity between two signals; reveals the
  relative time delay between them.

## Methodology
1. Define test sequences `x[n] = [1 2 3 4]` and `h[n] = [1 1 1]`.
2. Compute **linear convolution** (`conv`) and **circular convolution**
   (via FFT product, then inverse FFT).
3. Compute **auto-correlation** of `x` and **cross-correlation** of `x`
   with `h`.
4. Visualise all results in a single figure.

## Expected Results
- **Linear convolution**: `y[n] = [1 3 6 9 7 4]` (length 6).
- **Circular convolution** (for `N = 6` after padding): produces a
  periodic/folded result, demonstrating the difference from linear form.
- **Auto-correlation** of `x` is symmetric and peaks at lag 0 (maximum
  self-similarity).
- **Cross-correlation** shows the peak at the lag corresponding to the
  alignment of the two sequences.

## How to Run
```matlab
cd 05_Convolution_and_Correlation
convolution_correlation
```
Figure saved to `../Figures/convolution_correlation.png`.

> **Note:** Requires the **Signal Processing Toolbox** (`xcorr`).

## Files
- `convolution_correlation.m` — main project script
