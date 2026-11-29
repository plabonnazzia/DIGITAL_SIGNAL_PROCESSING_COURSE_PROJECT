# Project 04 — Filter Design (FIR & IIR)

## Problem Statement
Real signals are rarely clean — they contain unwanted components that must be
removed or isolated. Digital filters selectively attenuate or pass frequency
components. Two families dominate DSP practice: **FIR** (Finite Impulse
Response) filters and **IIR** (Infinite Impulse Response) filters. Choosing
between them — and designing the correct filter type (low-pass, high-pass,
band-pass) — is a core DSP task. This project designs and compares both
families across all three canonical filter types.

## Theory
- **FIR filters** have a finite impulse response, are inherently stable, and
  can achieve **linear phase** (constant group delay) with symmetric
  coefficients — critical for applications where phase preservation matters.
- **IIR filters** use feedback, achieving sharper transition bands for a
  given order, but introduce non-linear phase and require careful stability
  design. **Butterworth** IIR filters offer a maximally flat passband.
- Normalised cutoff is specified as `Fc / (Fs/2)` (fraction of the Nyquist
  frequency).

## Methodology
1. Set `Fs = 1000 Hz`; FIR order `N = 50`; IIR order `N = 4`.
2. Design **LPF** (100 Hz), **HPF** (300 Hz), and **BPF** (150–400 Hz)
   using:
   - FIR: windowed-sinc via `fir1`
   - IIR: Butterworth via `butter`
3. Plot **magnitude** and **phase** responses via `freqz` for each type.
4. Compare FIR vs IIR response characteristics (passband flatness,
   transition sharpness, phase linearity).

## Expected Results
- **FIR** filters show a gentler transition band but **linear phase** across
  the passband (constant group delay).
- **IIR** Butterworth filters show a **sharper cutoff** (steeper transition)
  for a much smaller order, but with **non-linear phase** near and beyond the
  cutoff.
- This illustrates the fundamental trade-off: FIR = phase fidelity; IIR =
  efficiency and selectivity.

## How to Run
```matlab
cd 04_Filter_Design_FIR_IIR
filter_design
```
Figure saved to `../Figures/filter_design.png`.

> **Note:** Requires the **Signal Processing Toolbox**. If unavailable, the
> script will error on `butter`/`fir1`/`freqz`.

## Files
- `filter_design.m` — main project script
