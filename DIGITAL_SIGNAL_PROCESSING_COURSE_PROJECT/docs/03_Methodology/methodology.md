# 3. Methodology

## 3.1 Overview

The project follows a **modular, top-down methodology**. Each DSP topic is
implemented as a self-contained project with its own code and
documentation. A consistent structure is used across all modules:
**problem → theory → implementation → validation → results**. The final
project integrates the modules into one end-to-end pipeline.

## 3.2 Computational Environment

- **Tool:** MATLAB
- **Toolboxes:** Base MATLAB; Signal Processing Toolbox (for filter
  design/application in Projects 04, 06, 07)
- **Output:** Figures saved to the `Figures/` directory; metrics printed to
  the console and recorded in each module's documentation.

## 3.3 Module-by-Module Methodology

### 3.3.1 Project 01 — Signal Generation and Analysis
- Generate seven canonical signals (sine, cosine, square, sawtooth,
  triangular, chirp, white noise) analytically over a uniform time grid.
- Parameters: `Fs = 1000 Hz`, `T = 1 s`, amplitude `A = 1`, base
  frequency `50 Hz`.
- Compute time-domain metrics: peak `max(|x|)`, RMS `sqrt(mean(x.²))`,
  energy `sum(x.²)`, power `mean(x.²)`.

### 3.3.2 Project 02 — Sampling and Quantization
- **Sampling:** Generate a 50 Hz tone; sample at `F_s = 60, 100, 200 Hz`;
  reconstruct via linear interpolation; compute reconstruction MSE for each
  rate to show aliasing vs correct sampling.
- **Quantisation:** Normalise the signal to `[0, 1]`; round to `2, 4, 8`
  bits; compute MSE and SNR for each bit-depth.

### 3.3.3 Project 03 — FFT and Spectrum Analysis
- Build a composite signal with known components (`50 Hz` and `120 Hz`) at
  `Fs = 1000 Hz`, `N = 1000`.
- Compute the FFT; normalise the one-sided magnitude spectrum by `N`.
- Plot time-domain signal, magnitude spectrum, and phase spectrum; verify
  recovered peaks.

### 3.3.4 Project 04 — Filter Design (FIR & IIR)
- Parameters: `Fs = 1000 Hz`; FIR order `N = 50`; IIR (Butterworth) order
  `N = 4`.
- Design **LPF** (100 Hz), **HPF** (300 Hz), **BPF** (150–400 Hz) using:
  - FIR: windowed-sinc via `fir1`
  - IIR: Butterworth via `butter`
- Plot magnitude and phase responses via `freqz`; compare FIR vs IIR.

### 3.3.5 Project 05 — Convolution and Correlation
- Define sequences `x[n] = [1 2 3 4]`, `h[n] = [1 1 1]`.
- Compute **linear convolution** (`conv`) and **circular convolution**
  (via FFT product and inverse FFT).
- Compute **auto-correlation** (`xcorr(x)`) and **cross-correlation**
  (`xcorr(x, h)`); visualise all results.

### 3.3.6 Project 06 — Digital Filtering Application
- Generate a clean 50 Hz tone; add white Gaussian noise (σ = 0.5).
- Design FIR (order 50) and IIR Butterworth (order 4) low-pass filters,
  cutoff 100 Hz.
- Filter the noisy signal (IIR via zero-phase `filtfilt`).
- Compute SNR for noisy, FIR-filtered, and IIR-filtered signals.

### 3.3.7 Project 07 — Final Project (Integrated Pipeline)
- **Generate** a composite signal (50 Hz + 150 Hz) at `Fs = 2000 Hz`; add
  noise.
- **Sample** — verify Nyquist (`Fs ≥ 2·Fmax`).
- **Spectrum** — compute FFT of clean and noisy signals.
- **Filter** — design FIR (order 64) and IIR (order 6) low-pass filters,
  cutoff 200 Hz; filter the noisy signal.
- **Evaluate** — compute SNR for noisy, FIR-filtered, IIR-filtered signals.
- **Visualise** — clean, noisy, spectrum, and filtered results.

## 3.4 Validation Approach

Each module is validated against theoretical predictions:
- Sampling: reconstruction MSE decreases as `F_s` increases above `2·F_max`.
- Quantisation: SNR improves ≈ 6 dB per extra bit.
- FFT: peaks align with known input frequencies.
- Filters: FIR shows linear phase; IIR shows sharper cutoffs.
- Filtering: filtered SNR exceeds noisy SNR (positive SNR gain).

## 3.5 Reproducibility

All code is self-contained, parameterised at the top of each script, and
deterministic where applicable (seeded where randomness is used). Figures
are exported consistently at 300 DPI to `Figures/`.
