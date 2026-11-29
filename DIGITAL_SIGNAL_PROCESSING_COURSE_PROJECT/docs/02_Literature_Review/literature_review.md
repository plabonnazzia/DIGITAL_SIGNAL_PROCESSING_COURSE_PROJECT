# 2. Literature Review

## 2.1 Introduction

Digital Signal Processing is a mature field with a well-established
theoretical foundation. This review summarises the key concepts and
references that underpin the course project.

## 2.2 Foundational Texts

The project is grounded in the standard DSP literature:

- **Oppenheim & Schafer, *Discrete-Time Signal Processing*** — the
  canonical reference for discrete-time signal analysis, the Fourier
  Transform, convolution, and filter design. This text defines the
  Nyquist-Shannon sampling theorem and the theory of FIR/IIR filters.
- **Proakis & Manolakis, *Digital Signal Processing*** — comprehensive
  treatment of DFT/FFT algorithms, windowing, and digital filter design.
- **Mitra, *Digital Signal Processing: A Computer-Based Approach*** —
  practical, computer-oriented perspective on DSP algorithms.

## 2.3 Key Concepts

### 2.3.1 Sampling and the Nyquist-Shannon Theorem
The **Nyquist-Shannon sampling theorem** states that a bandlimited signal
with maximum frequency `F_max` can be perfectly reconstructed from its
samples if the sampling rate satisfies `F_s ≥ 2·F_max`. Sampling below this
rate causes **aliasing** — high-frequency components fold into lower
frequencies, corrupting the signal. This principle is the foundation of all
digital signal acquisition.

### 2.3.2 Quantisation
**Quantisation** maps each continuous sample amplitude to one of a finite
set of levels (`2^B` for `B` bits). The resulting quantisation error is
uniformly distributed, and each additional bit reduces the error variance
by a factor of four, improving SNR by ≈ 6 dB. This trade-off between bit
depth and fidelity is central to digital representation.

### 2.3.3 The Discrete Fourier Transform and the FFT
The **Discrete Fourier Transform (DFT)** converts a finite-length
sequence into its frequency-domain representation. The **Fast Fourier
Transform (FFT)** is an `O(N log N)` algorithm for computing the DFT,
making real-time spectral analysis practical. The FFT is the workhorse
of modern spectral analysis.

### 2.3.4 Convolution and Correlation
**Convolution** models the output of a linear time-invariant (LTI) system
with impulse response `h[n]` driven by input `x[n]`. **Correlation**
measures the similarity between signals; **auto-correlation** reveals
periodicity, and **cross-correlation** reveals time delays.

### 2.3.5 Filter Design
Two filter families dominate DSP practice:

- **FIR (Finite Impulse Response)** filters — stable, with linear phase
  achievable via symmetric coefficients. Designed via the windowed-sinc
  method (`fir1` in MATLAB). Ideal where phase preservation matters.
- **IIR (Infinite Impulse Response)** filters — use feedback, achieving
  sharper transition bands for a given order. The **Butterworth** design
  gives a maximally flat passband (`butter` in MATLAB). Less phase-linear
  than FIR but more efficient.

## 2.4 Computational Tools

**MATLAB** and its **Signal Processing Toolbox** provide the computational
environment for this project:
- `fft` / `ifft` — Fast Fourier Transform.
- `conv` / `xcorr` — convolution and correlation.
- `butter`, `fir1`, `freqz`, `filter`, `filtfilt` — filter design and
  application.

## 2.5 Gap Addressed by This Project

While the theory is well documented, a structured, **implementation-
focused, integrated** treatment that moves from individual operations to a
complete pipeline is valuable for consolidating understanding. This project
fills that gap by implementing and validating every core DSP operation in
MATLAB and integrating them into a single pipeline.
