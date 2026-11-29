# Project 01 — Signal Generation and Analysis

## Problem Statement
All digital signal processing begins with a discrete-time signal. Before a
signal can be sampled, transformed, or filtered, it must be defined
analytically and characterised by its fundamental time-domain properties —
amplitude, RMS value, energy and power. A clear, reproducible set of
canonical signals provides the measurement baseline for every subsequent
project in this course.

## Methodology
1. **Signal definition** — Each signal is constructed directly from its
   mathematical definition over a uniform time grid.
2. **Parameterisation** — Sampling frequency `Fs = 1000 Hz`, duration
   `T = 1 s`, amplitude `A = 1`, base frequency `50 Hz`.
3. **Metric computation** —
   - Peak amplitude: `max(|x|)`
   - RMS value: `sqrt(mean(x.^2))`
   - Energy: `sum(x.^2)`
   - Power: `mean(x.^2)`
4. **Visualisation** — All signals plotted and exported as a single figure.

## Expected Results
| Signal         | Peak | RMS   | Energy | Power |
|----------------|------|-------|--------|-------|
| sine          | 1.00 | 0.71  | 0.50   | 0.50  |
| cosine        | 1.00 | 0.71  | 0.50   | 0.50  |
| square        | 1.00 | 1.00  | 1.00   | 1.00  |
| sawtooth      | 1.00 | 0.58  | 0.33   | 0.33  |
| triangular    | 1.00 | 0.58  | 0.33   | 0.33  |
| chirp         | 1.00 | 0.71  | 0.50   | 0.50  |
| white_noise   | ~0.6 | 0.20  | 0.20   | 0.20  |

## How to Run
```matlab
cd 01_Signal_Generation_and_Analysis
signal_generation
```
Output figure is saved to `../Figures/signal_generation.png`.

> **Note:** Requires the **Signal Processing Toolbox** (`square`,
> `sawtooth`, `chirp`).

## Files
- `signal_generation.m` — main project script
