# Project 07 — Final Project (Integrated DSP Pipeline)

## Problem Statement
Throughout the course, individual DSP concepts — signal generation, sampling,
FFT analysis, filter design, convolution, and digital filtering — are
studied in isolation. The final project integrates all of these into a
single, coherent **signal-processing pipeline** that takes a signal from
generation through to noise-recovered filtering, mirroring how DSP is
applied in practice. It demonstrates that the modules are not independent
exercises but stages of a complete processing chain.

## Objective
Build and validate a complete DSP pipeline:

```
Signal Generation → Sampling → Spectrum Analysis (FFT) → Filtering → Result Analysis
```

that recovers a clean composite signal from a noise-corrupted version and
quantifies the recovery quality.

## Methodology
1. **Signal Generation** — Create a composite signal containing two tones
   (50 Hz and 150 Hz), sampled at `Fs = 2000 Hz`.
2. **Sampling** — Verify the Nyquist criterion (`Fs ≥ 2·Fmax`).
3. **Spectrum Analysis** — Compute the FFT of the clean and noisy signals to
   observe the noise spread across the spectrum.
4. **Filtering** — Design an FIR (order 64) and an IIR Butterworth
   (order 6) low-pass filter with cutoff `Fc = 200 Hz`, preserving both
   tones while attenuating noise. Filter the noisy signal (IIR via
   zero-phase `filtfilt`).
5. **Result Analysis** — Compute SNR for noisy, FIR-filtered, and IIR-
   filtered signals; compare against the clean reference.
6. **Visualisation** — Plot clean, noisy, spectrum, and filtered results in
   a single figure.

## Expected Results
| Stage             | SNR (dB) | SNR Gain (dB) |
|-------------------|----------|---------------|
| Noisy signal      | low      | —             |
| FIR filtered      | high     | significant   |
| IIR filtered      | high     | significant   |

- The FFT reveals the two tones at **50 Hz** and **150 Hz** plus a noise
  floor.
- After filtering, both tones are recovered and noise is strongly attenuated.
- The **IIR** filter achieves a comparable or higher SNR gain at a lower
  order; the **FIR** filter preserves linear phase.

## Conclusion
The pipeline successfully demonstrates that the core DSP modules combine into
a functional, practical signal-processing system. The integration validates
the theoretical foundations of the course and shows how DSP techniques are
chained to solve real signal-recovery problems.

## How to Run
```matlab
cd 07_Final_Project
main_final_project
```
Figure saved to `../Figures/final_project.png`.

> **Note:** Requires the **Signal Processing Toolbox**.

## Files
- `main_final_project.m` — final integrated project script
