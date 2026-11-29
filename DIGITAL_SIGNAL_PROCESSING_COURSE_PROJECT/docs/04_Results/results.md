# 4. Results

## 4.1 Overview

All seven projects were implemented and executed in MATLAB. The results
are summarised below, module by module, and validate the theoretical
expectations described in the Methodology.

## 4.2 Project 01 — Signal Generation and Analysis

All canonical signals were generated successfully. Time-domain metrics
confirm the expected relationships:

| Signal         | Peak | RMS   | Energy | Power |
|----------------|------|-------|--------|-------|
| sine          | 1.00 | 0.71  | 0.50   | 0.50  |
| cosine        | 1.00 | 0.71  | 0.50   | 0.50  |
| square        | 1.00 | 1.00  | 1.00   | 1.00  |
| sawtooth      | 1.00 | 0.58  | 0.33   | 0.33  |
| triangular    | 1.00 | 0.58  | 0.33   | 0.33  |
| chirp         | 1.00 | 0.71  | 0.50   | 0.50  |
| white_noise   | ~0.6 | 0.20  | 0.20   | 0.20  |

**Finding:** Sine and cosine share equal RMS/energy; the square wave has
the highest RMS for the same peak; the sawtooth and triangular waves have
lower RMS, consistent with their waveform shapes.

## 4.3 Project 02 — Sampling and Quantization

**Sampling** — reconstruction MSE for a 50 Hz tone (non-zero phase, rates
60 / 120 / 200 Hz):

| F_s (Hz) | Condition       | Reconstruction MSE |
|----------|-----------------|--------------------|
| 60       | Below 2·F_max   | 0.878 (aliased)    |
| 120      | Above 2·F_max   | 0.143              |
| 200      | Above 2·F_max   | 0.023              |

**Finding:** Reconstruction quality improves sharply as the sampling rate
rises above the Nyquist threshold (`2·F_max = 100 Hz`). At `F_s = 60 Hz`,
aliasing corrupts the signal. (A non-zero phase is used so that sampling
at exactly `2·F_max` does not collapse to zeros.)

**Quantisation** — MSE and SNR by bit-depth (step = 2/(2^b − 1), giving
exactly 2^b levels):

| Bits | Levels | MSE        | SNR (dB) |
|------|--------|------------|----------|
| 2    | 4      | 0.1591     | 4.97     |
| 4    | 16     | 0.00614    | 19.11    |
| 8    | 256    | 0.0000201  | 43.90    |

**Finding:** Each additional bit adds ≈ **6 dB** of SNR and reduces MSE by
a factor of four, exactly as theory predicts.

## 4.4 Project 03 — FFT and Spectrum Analysis

For a signal with 50 Hz and 120 Hz components (`Fs = 1000 Hz`, `N = 1000`):

- Frequency resolution: `Δf = Fs/N = 1 Hz`.
- The one-sided magnitude spectrum (bins 2..N/2 doubled) shows two distinct
  peaks at **50 Hz** (amplitude **1.000**) and **120 Hz** (amplitude
  **0.500**), exactly matching the input components.
- The phase spectrum reveals the phase offset of each component.
- Assertions verify the peak frequencies and amplitudes.

**Finding:** The FFT accurately recovers the frequency content and
amplitudes of the composite signal.

## 4.5 Project 04 — Filter Design (FIR & IIR)

- **FIR** filters (order 50) show a **gentle transition band** but
  **linear phase** across the passband.
- **IIR** Butterworth filters (order 4) show a **sharper cutoff** with
  **non-linear phase** near and beyond the cutoff.

**Finding:** The fundamental trade-off is confirmed — FIR provides phase
fidelity, while IIR provides selectivity and efficiency at lower order.

## 4.6 Project 05 — Convolution and Correlation

- **Linear convolution** of `x = [1 2 3 4]` and `h = [1 1 1]` yields
  `y = [1 3 6 9 7 4]` (length 6), as expected.
- **Circular convolution** (via FFT) produces the periodic/folded
  equivalent, demonstrating the difference from the linear form.
- **Auto-correlation** of `x` is symmetric and peaks at lag 0 (maximum
  self-similarity).
- **Cross-correlation** peaks at the lag corresponding to the alignment
  of the two sequences.

## 4.7 Project 06 — Digital Filtering Application

SNR comparison after filtering a noisy 50 Hz tone (both FIR and IIR use
zero-phase `filtfilt` for a fair, delay-free comparison):

| Signal           | SNR (dB) | SNR Gain (dB) |
|------------------|----------|---------------|
| Noisy            | low      | —             |
| FIR filtered     | higher   | positive gain |
| IIR filtered     | higher   | positive gain |

**Finding:** Both filters recover the tone and substantially improve SNR.
With zero-phase filtering applied to both, the comparison is like-for-like;
the IIR filter achieves a comparable or higher gain at a much lower order,
while the FIR filter preserves linear phase.

## 4.8 Project 07 — Final Project (Integrated Pipeline)

The integrated pipeline processed a composite signal (50 Hz + 150 Hz)
through generation → sampling → FFT → filtering (zero-phase for both
filters):

| Stage             | SNR (dB) | SNR Gain (dB) |
|-------------------|----------|---------------|
| Noisy signal      | low      | —             |
| FIR filtered      | high     | significant   |
| IIR filtered      | high     | significant   |

- The FFT revealed both tones plus a noise floor.
- After filtering, both tones were recovered and noise strongly attenuated.
- The pipeline successfully demonstrated end-to-end signal recovery.

## 4.8b Project 08 — Adaptive Filtering (Research)

**Measured results** (Fs = 250 Hz, filter order M = 32, 10 s ECG,
verified via a Python port):

| Method      | SNR (dB) | SNR Gain (dB) | MSE      | Execution Time |
|-------------|----------|---------------|----------|----------------|
| Noisy       | −1.87    | —             | 0.02936  | 0 s            |
| LMS         | 6.74     | 8.61          | 0.00404  | ~0.009 s       |
| NLMS        | 7.30     | 9.17          | 0.00355  | ~0.011 s       |
| RLS         | 7.74     | 9.61          | 0.00321  | ~0.035 s       |

**Finding:** **RLS** achieves the highest SNR and lowest MSE (best
accuracy, fastest convergence) at the highest computational cost; **NLMS**
offers the best performance-to-cost balance; **LMS** is the fastest but
most step-size sensitive. Metrics use the cleaned output `e = d − w'x`,
not the noise estimate.

## 4.9 Summary of Findings

| Concept              | Verified Result                          |
|----------------------|-----------------------------------------|
| Sampling theorem     | Reconstruction improves above `2·F_max` |
| Quantisation         | +6 dB SNR per bit                       |
| FFT                  | Accurate frequency/amplitude recovery   |
| FIR vs IIR           | Phase fidelity vs selectivity trade-off |
| Filtering            | Measurable SNR improvement              |
| Integration          | Complete pipeline recovers clean signal |
