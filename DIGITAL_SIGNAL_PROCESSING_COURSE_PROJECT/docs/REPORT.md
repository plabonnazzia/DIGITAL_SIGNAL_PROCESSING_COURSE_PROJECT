# DIGITAL SIGNAL PROCESSING COURSE PROJECT — Final Report

**Course:** Digital Signal Processing (DSP)  
**Tool:** MATLAB  
**Author:** Nazia Sultana Plabon  
**Department:** Electrical & Electronic Engineering  

---

## Table of Contents
1. [Problem Statement](01_Problem_Statement/problem_statement.md)
2. [Literature Review](02_Literature_Review/literature_review.md)
3. [Methodology](03_Methodology/methodology.md)
4. [Results](04_Results/results.md)
5. [Discussion](05_Discussion/discussion.md)
6. [Conclusion](06_Conclusion/conclusion.md)
7. [Impact and Contribution](07_Impact_and_Contribution/impact_and_contribution.md)

---

## 1. Problem Statement

A continuous-time signal must be converted to a discrete sequence before any
digital processing. This project addresses the implementation and
integration of the core DSP operations in MATLAB: signal generation and
analysis, sampling and quantisation, FFT/spectral analysis, filter design
(FIR/IIR), convolution and correlation, digital filtering, and an
integrated pipeline. Each topic is implemented and validated against
theory. The project covers the full life-cycle of digital signal
processing — from generating and characterising discrete-time signals to
recovering a clean signal from noise — and demonstrates how the modules
combine into a complete signal-processing system.

## 2. Literature Review

The project is grounded in the standard DSP literature (Oppenheim &
Schafer, *Discrete-Time Signal Processing*; Proakis & Manolakis; Mitra),
covering the Nyquist-Shannon sampling theorem, quantisation, the DFT/FFT,
convolution and correlation, and FIR/IIR filter design. MATLAB and its
Signal Processing Toolbox provide the computational environment
(`fft`, `conv`, `xcorr`, `butter`, `fir1`, `filter`, `filtfilt`). The
project fills the gap of a structured, implementation-focused, integrated
treatment of the core DSP operations.

## 3. Methodology

A **modular, top-down** approach is used. Each DSP topic is implemented as
a self-contained project (code + documentation) with a consistent
**problem → theory → implementation → validation → results** structure.
The final project integrates the modules into one end-to-end pipeline:
`Signal Generation → Sampling → Spectrum Analysis (FFT) → Filtering →
Result Analysis`. Each module is validated against theoretical
predictions (MSE, SNR, frequency resolution), and figures are exported to
`Figures/`.

## 4. Results

- **Sampling** — reconstruction MSE drops sharply as `F_s` rises above
  `2·F_max`; aliasing corrupts the signal below Nyquist.
- **Quantisation** — each additional bit adds ≈ **6 dB** SNR and reduces
  MSE by a factor of four.
- **FFT** — accurately recovers frequency components and amplitudes with
  resolution `Δf = Fs/N`.
- **Filter design** — FIR filters show **linear phase**; IIR filters show
  **sharper cutoffs** at lower order.
- **Convolution/correlation** — linear convolution, circular convolution,
  auto- and cross-correlation computed and verified.
- **Filtering** — both FIR and IIR recover a noisy tone with measurable
  **SNR improvement**.
- **Final pipeline** — integrates all modules to recover a clean signal
  from noise.
- **Adaptive filtering (Research 08)** — **RLS** gives the highest SNR
  (7.74 dB) and lowest MSE (best accuracy) at the highest cost; **NLMS**
  (7.30 dB) offers the best performance-to-cost balance; **LMS** (6.74 dB)
  is the fastest but most step-sensitive. All adaptive filters preserve
  the ECG morphology far better than the fixed FIR notch filter.

## 5. Discussion

The results consistently validate DSP theory. The sampling experiment
confirms the Nyquist criterion as the gateway to faithful digital
representation. The quantisation experiment confirms the 6 dB-per-bit
trade-off. The FFT reveals the power of the frequency domain. The
FIR/IIR comparison surfaces the fundamental design trade-off: FIR for
phase fidelity, IIR for selectivity and efficiency. The integrated
pipeline demonstrates that DSP operations are chainable stages of a real
processing system. Limitations include toolbox dependence for some
projects and the use of idealised synthetic signals.

## 6. Conclusion

The project successfully implemented and validated the complete set of
foundational DSP operations in MATLAB across seven projects. Key
achievements include confirmation of the Nyquist-Shannon theorem, the
6 dB-per-bit quantisation relationship, accurate FFT spectral recovery,
FIR/IIR filter comparison, and a working integrated pipeline that recovers
a clean signal from noise. The project consolidated understanding of DSP
theory and its practical translation, and provides a solid, reusable
foundation for further study and real-world application.

## 7. Impact and Contribution

The project was designed, implemented, documented and validated
end-to-end by the author. Contributions include a **modular, reusable
codebase**, an **integrated DSP pipeline**, **quantitative validation**
using SNR/MSE metrics, and **comprehensive documentation**. Academically,
it consolidated the fundamental DSP concepts and built the ability to
translate theory into working code. Practically, the modular structure and
reproducible code serve as a reference implementation for applications
such as audio denoising, biomedical signal processing, and communications.
The project developed skills in algorithmic thinking, MATLAB programming,
systematic documentation, and quantitative validation — directly
applicable to signal-processing, research, and engineering work.

---

*For detailed sections, see the linked documents in the `docs/` directory.*
