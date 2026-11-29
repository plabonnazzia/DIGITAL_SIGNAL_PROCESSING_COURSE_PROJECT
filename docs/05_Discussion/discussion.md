# 5. Discussion

## 5.1 Interpretation of Results

The results across all seven projects consistently validate the core DSP
theory. Each module's measured behaviour aligns with its analytical
prediction, reinforcing that the mathematical foundations of DSP translate
directly into correct computational implementations.

### 5.1.1 Sampling and Aliasing
The sampling experiment vividly illustrates the **Nyquist-Shannon
theorem**. At `F_s = 60 Hz` (below `2·F_max = 100 Hz`), the reconstructed
signal is corrupted by aliasing, and the reconstruction MSE is high. As the
sampling rate rises to 100 Hz and beyond, the MSE drops sharply. This
confirms that **sampling rate is the gateway condition** for faithful
digital representation — no amount of downstream processing can recover
information lost to aliasing.

### 5.1.2 Quantisation Trade-offs
The quantisation results confirm the **6 dB-per-bit** relationship. This
has direct practical implications: audio systems use 16-bit quantisation
(~96 dB theoretical SNR) to be inaudible, while telecommunications may use
8-bit or lower. The project demonstrates the cost-quality trade-off that
every digitised system must balance against memory and bandwidth.

### 5.1.3 Spectral Analysis
The FFT experiment confirms that the frequency domain is a powerful
complement to the time domain. Where the time-domain plot shows only a
waveform, the magnitude spectrum cleanly reveals the constituent
frequencies and their amplitudes. The frequency resolution `Δf = Fs/N`
shows the trade-off: higher `N` (or lower `Fs`) gives finer resolution at
the cost of computation or duration.

### 5.1.4 FIR vs IIR — A Fundamental Trade-off
The filter-design project surfaces the central design decision in DSP:

- **FIR** filters are **stable** and offer **linear phase**, meaning all
  frequencies are delayed equally — preserving signal shape. Their cost is a
  **gentler transition band** requiring higher order.
- **IIR** filters achieve **sharper cutoffs** at **lower order** (more
  efficient) but introduce **phase distortion**.

The choice depends on the application: FIR for phase-sensitive tasks
(audio, biomedical), IIR for efficient frequency selection (communications,
noise removal). The filtering projects demonstrate that both can
successfully recover signals, with different compromises.

### 5.1.5 Convolution and Correlation
The convolution and correlation project clarifies the distinction between
two often-confused operations. **Convolution** models system response
(input passed through an impulse response); **correlation** measures
similarity (self-similarity or time delay). The linear vs circular
comparison highlights how the periodic assumption of circular convolution
underlies FFT-based processing.

## 5.2 Limitations

- **Toolbox dependence:** Projects 04, 06 and 07 require the Signal
  Processing Toolbox. Projects 01–03 and 05 use only base MATLAB, so they
  remain accessible without the toolbox.
- **Idealised signals:** The experiments use synthetic signals. Real-world
  signals are more complex, with non-stationary behaviour and coloured
  noise, which would require more sophisticated methods (adaptive
  filtering, wavelets, time-frequency analysis).
- **Finite resolution:** Quantisation and finite sampling inherently limit
  fidelity; the results represent idealised, well-conditioned scenarios.

## 5.3 Practical Implications

The integrated final project demonstrates that DSP operations are not
isolated exercises but **chainable stages** of a real processing system.
The pipeline — generate → sample → analyse → filter → evaluate — mirrors
the structure of actual DSP applications such as audio denoising, ECG
analysis, and communication receivers. The SNR-based evaluation provides a
quantitative, objective measure of processing quality.

## 5.4 Connections Across Modules

The modules are deeply interconnected:
- **Sampling** (02) determines what the **FFT** (03) can resolve.
- **Filter design** (04) relies on understanding the **spectrum** (03).
- **Convolution** (05) is the mathematical basis of **filtering** (06).
- The **final pipeline** (07) ties all of these together, showing that each
  module is a building block of a complete system.
