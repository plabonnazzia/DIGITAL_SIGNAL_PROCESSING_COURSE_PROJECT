# Research Project 08 — Adaptive Filtering for Biomedical (ECG) Signal Noise Removal

## Research Problem
ECG signals acquired in clinical and ambulatory settings are corrupted by
three dominant noise sources:

1. **Power-line interference (PLI)** — a 50 Hz (or 60 Hz) sinusoidal
   pickup from mains electricity.
2. **Baseline wander** — low-frequency drift (< 1 Hz) caused by patient
   movement and respiration.
3. **Muscle artifacts (EMG noise)** — broadband interference from muscle
   contraction.

**Conventional fixed filters** (FIR notch, IIR) remove these noise
components but also **distort the diagnostically important ECG waveform**
(P, QRS, T components). **Adaptive filters** adjust their coefficients in
real time to track and cancel the noise while **preserving the underlying
signal** — the key advantage for biomedical applications.

## Goal
Compare **LMS, NLMS and RLS** adaptive filters for ECG noise removal, and
benchmark them against a **conventional FIR notch filter** using **MSE,
SNR improvement, convergence and execution time**.

## Theory
- **Adaptive filtering** — the filter coefficients are updated iteratively
  to minimise the error between the desired signal and the filter output.
  A **noise reference** channel (correlated with the noise but not the
  signal) drives the adaptation.
- **LMS (Least Mean Squares)** — gradient-descent update with a fixed step
  size `μ`. Simple and robust, but sensitive to step-size choice and input
  scaling.
- **NLMS (Normalized LMS)** — normalises the update by the input power,
  improving convergence stability across varying input levels.
- **RLS (Recursive Least Squares)** — minimises a weighted least-squares
  cost; converges much faster and is independent of input scaling, but at
  higher computational cost (`O(M²)` per sample).

## Methodology
1. **Synthetic ECG** — generate a realistic PQRST-morphology ECG at
   `Fs = 250 Hz`, 75 bpm, 10 s.
2. **Noise corruption** — add 50 Hz PLI, baseline wander, and EMG noise;
   provide a clean 50 Hz **noise reference** channel.
3. **Adaptive filtering** — apply LMS (`μ=0.01`), NLMS (`μ=0.05`), RLS
   (`λ=0.98`), order `M=32`, using the noise reference.
4. **Baseline** — conventional FIR notch filter at 50 Hz.
5. **Metrics** — SNR, SNR gain, MSE, execution time, convergence curve.

## Expected Results
| Method       | SNR (dB) | SNR Gain | MSE     | Time (s) |
|--------------|----------|----------|---------|----------|
| Noisy        | low      | —        | high    | 0        |
| LMS          | medium   | moderate | medium  | lowest   |
| NLMS         | medium-high | better | lower | low      |
| RLS          | highest  | best     | lowest  | highest  |
| FIR notch    | medium   | moderate | medium  | 0        |

**Expected findings:**
- **RLS** achieves the **best SNR and lowest MSE** (fastest convergence)
  but at the **highest computational cost**.
- **NLMS** offers a strong balance — near-RLS performance with LMS-like
  speed and better stability than LMS.
- **LMS** is the **fastest** but most sensitive to step-size tuning.
- The **FIR notch** is a solid fixed baseline but cannot track changing
  noise and distorts the ECG waveform more than the adaptive filters.

## How to Run
```matlab
cd 08_Adaptive_Filtering_Biomedical_ECG
adaptive_filtering_ecg
```
Figures saved to `../Figures/`:
- `adaptive_filtering_ecg.png` — time-domain comparison
- `adaptive_filtering_convergence.png` — convergence curves

> **Note:** Requires the **Signal Processing Toolbox** (`fir1`, `filter`).
> The LMS/NLMS/RLS algorithms are implemented transparently in the script.

## Files
- `adaptive_filtering_ecg.m` — main research script (synthesis + adaptive
  filters + comparison + metrics + figures)

## Real-Data Extension
For a full thesis/paper, replace the synthetic ECG with real data from
**PhysioNet** (e.g., the MIT-BIH Arrhythmia Database), and the noise
reference with a dedicated lead. The filtering and metric framework
remains identical.
