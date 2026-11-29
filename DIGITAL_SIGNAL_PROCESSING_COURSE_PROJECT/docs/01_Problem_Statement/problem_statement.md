# 1. Problem Statement

## 1.1 Context

Digital Signal Processing (DSP) is the mathematical manipulation of
discrete-time signals — sequences of samples representing real-world
phenomena such as audio, speech, biomedical measurements, and
communications signals. DSP underpins virtually every modern technology:
audio processing, telecommunications, medical imaging, radar, and
machine learning.

A solid DSP course requires not only theoretical understanding but the
**ability to implement and validate** the core algorithms. Theory alone —
the definitions of sampling, the Fourier Transform, convolution, and
filters — remains abstract until applied computationally.

## 1.2 The Problem

This course project addresses a practical gap: **implementing and
integrating the core DSP operations in MATLAB** and verifying that they
behave as theory predicts. Specifically:

1. **Signal characterisation** — How do standard discrete-time signals
   differ in their time-domain metrics (peak, RMS, energy, power)?
2. **Sampling & quantisation** — How does the sampling rate affect signal
   reconstruction, and how does bit-depth affect quantisation noise?
3. **Spectral analysis** — How accurately does the FFT recover the
   frequency content of a signal?
4. **Filtering** — How do FIR and IIR filters differ in design and in
   their ability to remove unwanted components?
5. **Integration** — How do all these operations combine into a single,
   working signal-processing pipeline that recovers a clean signal from
   noise?

## 1.3 Scope

The project covers the foundational DSP topics taught in the course:
signal generation and analysis, sampling and quantisation, FFT/spectral
analysis, filter design (FIR and IIR), convolution and correlation,
digital filtering application, and an integrated final pipeline. Each topic
is implemented in MATLAB with reproducible code and documented results.

## 1.4 Objectives

- Implement canonical signal generation and compute fundamental
  time-domain metrics.
- Demonstrate the Nyquist-Shannon sampling theorem and quantisation effects.
- Apply the FFT for frequency-domain analysis.
- Design FIR and IIR filters (low-pass, high-pass, band-pass) and compare
  their responses.
- Compute convolution and correlation and interpret their meaning.
- Apply digital filtering to recover a clean signal from noise.
- Integrate all modules into a complete, validated DSP pipeline.

## 1.5 Success Criteria

Each module is validated against its theoretical expectations:
- Sampling reconstruction improves as `F_s` increases above `2·F_max`.
- Quantisation SNR increases by ≈ 6 dB per additional bit.
- FFT peaks align with the input signal's known frequency components.
- FIR filters show linear phase; IIR filters show sharper cutoffs.
- Filtered signals show measurable SNR improvement over the noisy input.
