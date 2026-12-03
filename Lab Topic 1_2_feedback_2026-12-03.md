# Feedback: Lab Topic 1_2

- Lab specification: `LABS/Lab Topic 1_2.pdf`
- Submission folder: `PHYS5394-Miriam`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The Python project covers all three parts: it compares all eight signals at three sampling rates, filters the requested three-tone mixture, and creates spectrograms. The README is detailed and explains the parameter choices and frequency calculations. The main assignment question is whether the Python SciPy equivalents are accepted, because the PDF explicitly asks for MATLAB `fir1` and `spectrogram`.

## Submission identification and files reviewed

The matching submission is in `Lab2/`: `sampling.py`, `filtering.py`, `spectrograms.py`, `signals.py`, `run.py`, and `README.md`. The project maps each script to a part of the assignment. The output folder contains plots, which are treated as submitted artifacts and were not independently verified.

## Instructor reference material

- `DATASCIENCE_COURSE/DSP/LowPassFilterDemo.m`: reference FIR design and application example.
- `DATASCIENCE_COURSE/DSP/SpecgrmQCDemo.m`: reference MATLAB spectrogram example.
- `DATASCIENCE_COURSE/SIGNALS/testcrcbgenqcsig.m`: reference signal generation and Fourier-domain conventions.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Estimate each signal's highest instantaneous frequency and plot the signals in time and Fourier domains at Nyquist, 2x Nyquist, and 10x Nyquist (Part 1: “Application of Nyquist theorem”) | Partially addressed | `sampling.py` includes all eight signals, calculates the three rates, and plots both domains. It constructs `nSamples = samplingFrequency + 1`, including both 0 and 1 second. For a one-second record sampled at `Fs`, use `Fs` samples on a half-open grid; the extra endpoint makes the record length and DFT spacing differ from the stated one-second interval. |
| Generate the 2048-sample, 1024-Hz three-tone signal, identify the maximum discrete-time frequency, use three filters to retain one tone each, and plot the input/output periodograms (Part 2: “Filtering”) | Partially addressed | `filtering.py` uses the specified amplitudes, frequencies, phases, and sample count; it reports the 512-Hz Nyquist limit and plots input and filtered spectra. It uses SciPy `firwin` rather than the MATLAB `fir1` function explicitly requested in the handout. The filter designs are the corresponding low-, band-, and high-pass types; confirm whether the Python implementation is accepted for this assignment. |
| Use the spectrogram function to produce time-frequency plots for the signals (Part 3: “Time frequency analysis”) | Partially addressed | `spectrograms.py` creates a time-frequency plot for each of the eight signals at 1024 Hz and documents its 256-sample window and overlap. It uses SciPy `spectrogram`, not MATLAB `spectrogram`; confirm whether this substitution is acceptable. |

## Code correctness and suggested improvements

- **Location:** `sampling.py` and `spectrograms.py`, `nSamples` and `timeSamples`. **Observation:** Both construct `Fs + 1` samples from 0 through 1 second while using `dt = 1/Fs`. **Likely consequence:** The sampled record spans `1 + dt` seconds, not one second, and the FFT's actual bin spacing reflects `N = Fs + 1`. **Suggested improvement:** For a one-second record, use exactly `Fs` samples on `[0, 1)` (for example, `np.arange(Fs) / Fs`) and keep frequency axes based on that sample count. This is clear from inspection; the numerical impact was not independently checked.

No other obvious formula or indexing defect was identified in the reviewed Python code. This does not establish runtime or numerical correctness. Use of SciPy in place of the explicitly named MATLAB functions should be confirmed with the instructor.

## Documentation feedback

### What works well

The README clearly organizes the work by lab part and explains signal parameters, sample-rate choices, filter cutoffs, the 512-Hz Nyquist limit, and spectrogram settings. It also distinguishes filter order from coefficient count.

### Suggested improvements

Update the sample-count tables and frequency-spacing explanation after choosing a half-open one-second time grid. Add a short note stating whether the Python/SciPy implementation was approved in place of the MATLAB functions named in the handout. The README has one small typo in the spectrogram color description (“d brighter colors”).

## Recommended next steps

1. Confirm whether SciPy `firwin` and `spectrogram` are acceptable substitutes for the named MATLAB functions.
2. Use exactly `Fs` samples for each one-second record and update the README's sample counts and spacing discussion.

## Review limitations

Student and instructor code were not executed. Runtime behavior, filter performance, numerical values, and generated plots were not independently verified. Assessment is based on static inspection of the listed files and the canonical lab PDF.