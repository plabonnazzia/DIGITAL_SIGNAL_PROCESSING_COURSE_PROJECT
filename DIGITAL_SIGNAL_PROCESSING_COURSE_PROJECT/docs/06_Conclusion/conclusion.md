# 6. Conclusion

## 6.1 Summary

This **Digital Signal Processing course project** successfully implemented
and validated the complete set of foundational DSP operations in MATLAB.
Spanning seven projects — signal generation and analysis, sampling and
quantisation, FFT/spectral analysis, filter design (FIR and IIR),
convolution and correlation, digital filtering application, and an
integrated final pipeline — the project demonstrates both the individual
concepts and their practical integration.

## 6.2 Key Achievements

- **Signal generation** — canonical signals characterised by peak, RMS,
  energy and power, with results matching theoretical expectations.
- **Sampling & quantisation** — the Nyquist-Shannon theorem confirmed
  (reconstruction improves above `2·F_max`), and the 6 dB-per-bit
  quantisation relationship verified.
- **Spectral analysis** — the FFT accurately recovers frequency content
  and amplitudes, with resolution `Δf = Fs/N`.
- **Filter design** — FIR and IIR low-pass, high-pass and band-pass filters
  designed and compared, illustrating the phase-fidelity vs selectivity
  trade-off.
- **Convolution & correlation** — linear and circular convolution and
  auto/cross-correlation computed and interpreted.
- **Digital filtering** — noisy signals recovered via FIR and IIR filtering
  with measurable SNR improvement.
- **Integration** — a complete end-to-end pipeline recovers a clean signal
  from noise, validating that the modules combine into a functional system.

## 6.3 Learning Outcomes

Through this project, the core principles of DSP were consolidated:
- The importance of the **sampling rate** as the foundation of digital
  signal fidelity.
- The **frequency domain** as a powerful complement to the time domain.
- The **FIR/IIR trade-off** and how to choose between them.
- The **modular nature** of DSP — how individual operations chain into a
  complete processing system.
- The value of **quantitative evaluation** (SNR, MSE) for objective
  assessment.

## 6.4 Final Statement

The project fulfills its objective: it implements and validates the
fundamental DSP operations in MATLAB and integrates them into a working
pipeline. The results confirm that the theoretical foundations of Digital
Signal Processing translate correctly into practice, and the modular,
documented structure provides a solid, reusable foundation for further
study and application in real-world signal-processing problems.

## 6.5 Future Work

Potential extensions include:
- **Adaptive filtering** (LMS/RLS) for non-stationary signals.
- **Time-frequency analysis** (short-time FFT, wavelets) for
  non-stationary signals.
- **Real-world data** — applying the pipeline to recorded audio or ECG
  data.
- **Real-time implementation** on DSP hardware or embedded platforms.
- **Machine-learning-based signal enhancement** as a modern extension of
  classical DSP.
