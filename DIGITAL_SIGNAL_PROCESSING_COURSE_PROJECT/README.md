# DIGITAL SIGNAL PROCESSING COURSE PROJECT

### A Comprehensive MATLAB-Based DSP Pipeline

**Course:** Digital Signal Processing (DSP)  
**Tool:** MATLAB  
**Author:** Nazia Sultana Plabon  
**Department:** Electrical & Electronic Engineering  

---

## 📖 Abstract

This repository presents a complete **Digital Signal Processing (DSP)**
course project implemented in **MATLAB**. It covers the full life-cycle of
digital signal processing — from generating and characterising
discrete-time signals, through sampling, quantisation and spectral analysis,
to filter design and application — culminating in an integrated
**signal-processing pipeline** that recovers a clean signal from noise. Each
topic is a self-contained project with its own **code and documentation**,
following a consistent **problem → method → results → discussion**
structure.

## 🎯 Objective

To implement and validate the fundamental DSP operations in MATLAB —
signal generation, sampling, quantisation, FFT analysis, convolution,
correlation, filter design (FIR/IIR), and digital filtering — and to
integrate them into a single, practical signal-processing pipeline that
demonstrates how these concepts combine to solve a real signal-recovery
problem.

## 📁 Project Structure

Each topic is a **separate project folder** containing **code +
documentation**:

```
DIGITAL_SIGNAL_PROCESSING_COURSE_PROJECT/
├── 01_Signal_Generation_and_Analysis/      % code + README
├── 02_Sampling_and_Quantization/           % code + README
├── 03_FFT_and_Spectrum_Analysis/          % code + README
├── 04_Filter_Design_FIR_IIR/              % code + README
├── 05_Convolution_and_Correlation/        % code + README
├── 06_Digital_Filtering_Application/      % code + README
├── 07_Final_Project/                       % integrated pipeline (code + README)
├── 08_Adaptive_Filtering_Biomedical_ECG/  % RESEARCH: code + report
├── Figures/                                % all output figures
├── Data/                                   % input/sample data
├── docs/                                   % full project report
│   ├── 01_Problem_Statement/
│   ├── 02_Literature_Review/
│   ├── 03_Methodology/
│   ├── 04_Results/
│   ├── 05_Discussion/
│   ├── 06_Conclusion/
│   ├── 07_Impact_and_Contribution/
│   └── REPORT.md
├── README.md
└── .gitignore
```

## 📦 Projects Overview

| # | Project | Focus |
|---|---------|-------|
| 01 | Signal Generation and Analysis | Generate canonical signals; compute peak/RMS/energy/power |
| 02 | Sampling and Quantization | Nyquist theorem; quantisation bit-depth & SNR |
| 03 | FFT and Spectrum Analysis | DFT/FFT; magnitude & phase spectra |
| 04 | Filter Design (FIR & IIR) | LPF/HPF/BPF via FIR and IIR; response comparison |
| 05 | Convolution and Correlation | Linear/circular convolution; auto/cross-correlation |
| 06 | Digital Filtering Application | Noise removal with FIR & IIR; SNR improvement |
| 07 | Final Project | Integrated end-to-end DSP pipeline |
| 08 | **Adaptive Filtering (Research)** | **LMS/NLMS/RLS for ECG noise removal; SNR & convergence comparison** |

## 🚀 How to Run

1. Open MATLAB.
2. Set the Current Folder to the repository root.
3. Navigate to any project folder, e.g.:
   ```matlab
   cd 01_Signal_Generation_and_Analysis
   signal_generation
   ```
4. Or run the **final integrated project**:
   ```matlab
   cd 07_Final_Project
   main_final_project
   ```
5. Or run the **research project (adaptive filtering)**:
   ```matlab
   cd 08_Adaptive_Filtering_Biomedical_ECG
   adaptive_filtering_ecg
   ```
6. All output figures are saved to the `Figures/` directory.

> **Toolbox requirements:**
> - **Signal Processing Toolbox** is required for Projects **01, 04, 05, 06,
>   07, 08** — they use `square`, `sawtooth`, `chirp` (01); `fir1`,
>   `butter`, `filter`, `filtfilt`, `freqz` (04, 06, 07, 08); `xcorr` (05).
> - Projects **02** and **03** use only **base MATLAB** (`fft`, `interp1`,
>   `round`).
> - **Minimum MATLAB release:** R2020a or later (scripts use
>   `exportgraphics`); local functions in scripts require R2016b+.

## 📊 Key Results

- **Sampling** — confirms `F_s ≥ 2·F_max` prevents aliasing; reconstruction
  MSE drops sharply above Nyquist.
- **Quantisation** — each extra bit adds ≈ **6 dB** SNR.
- **FFT** — recovers frequency components with resolution `Δf = Fs/N`.
- **Filtering** — FIR preserves **linear phase**; IIR delivers **sharper
  cutoffs** and higher **SNR gain** at lower order.
- **Final pipeline** — integrates all modules to recover a clean signal from
  noise, quantifying the recovery via SNR.
- **Adaptive filtering (Research 08)** — **RLS** gives the highest SNR and
  lowest MSE (fastest convergence) at the highest cost; **NLMS** offers the
  best performance-to-cost balance; **LMS** is fastest but step-sensitive.
  All adaptive filters preserve ECG morphology far better than the fixed FIR
  notch filter.

## 👤 Author

**Nazia Sultana Plabon** — Electrical & Electronic Graduate | AI, Research &
Machine Learning | Biomedical & Energy Applications  
GitHub: [@plabonnazzia](https://github.com/plabonnazzia)

## 📄 License

This project is released under the **MIT License**. See `LICENSE` for details.

---
*Work is my first priority.*
