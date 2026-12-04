# Feedback: Lab Topic 2_2

- Lab specification: `LABS/Lab Topic 2_2.pdf`
- Submission folder: `PHYS5394-Miriam`
- Review date: 2026-12-03
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The submission has separate work for all three parts: MATLAB colored-noise and initial-LIGO scripts, plus a Python whitening script for the supplied data. The README explains where the parts are, what their plots show, and how the Python whitening approach relates to the MATLAB reference. A useful improvement is to handle filter-edge effects explicitly in the whitening comparison and use a common color scale when comparing the before/after spectrograms.

## Submission identification and files reviewed

Reviewed `Lab2_2/README.md`, `Lab2_2/Slide6/colGaussNoiseDemo.m`, `Lab2_2/Slide6/statgaussnoisegen.m`, `Lab2_2/Slide7/whitenData.py`, `Lab2_2/Slide7/testData.txt`, `Lab2_2/Slide13/simulateLIGONoise.m`, `Lab2_2/Slide13/statgaussnoisegen.m`, and `Lab2_2/Slide13/iLIGOSensitivity.txt`. The README maps Slide 6, Slide 7, and Slide 13 to the three tasks.

## Instructor reference material

- `DATASCIENCE_COURSE/NOISE/colGaussNoiseDemo.m`: colored Gaussian noise generation and Welch PSD example.
- `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m`: reference FIR noise generator and two-sided PSD convention.
- `DATASCIENCE_COURSE/NOISE/testData.txt` and `iLIGOSensitivity.txt`: lab datasets used to identify the intended inputs.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| Generate colored Gaussian noise, estimate/compare PSDs at 1x/2x/4x record lengths, inspect the time series, and check its histogram (PDF section “Colored Gaussian Noise”) | Addressed in code | `Slide6/colGaussNoiseDemo.m` uses the prescribed target PSD and `statgaussnoisegen`, compares three sample counts with Welch estimates, shows a full and zoomed time series, and plots a normalized histogram. `README.md` explains why more Welch averaging segments reduce estimate fluctuations and why colored Gaussian noise remains Gaussian. |
| Estimate noise PSD from the signal-free part of `testData.txt`, whiten the data, and compare before/after time series and spectrograms (PDF section “Tasks”) | Addressed in code | `Slide7/whitenData.py` estimates Welch PSD using `time < 5.0`, designs a filter from the inverse square root of that PSD, applies it to the full input, and saves time-series and spectrogram comparisons. The README describes the observed chirp-like structure and notes that it is clearer in the spectrogram than the time series. |
| Simulate initial-LIGO noise from the sensitivity curve and compare estimated and target PSDs (PDF section “Simulating LIGO noise”) | Addressed in code | `Slide13/simulateLIGONoise.m` squares the ASD, holds the target constant outside 50–700 Hz, adds the DC and Nyquist endpoints, converts the one-sided PSD for the reference generator, estimates with `pwelch`, and plots target and estimate. The README summarizes these steps. |

## Code correctness and suggested improvements

- **Location:** `Slide7/whitenData.py`, whitening convolution and comparison plots. **Observation:** `fftconvolve(..., mode="same")` returns a same-length output, but the code does not exclude the filter-affected record edges. The before/after spectrogram panels also choose percentile color limits independently. **Likely consequence:** Boundary transients can affect edge samples, and independent color scales can make visual brightness comparisons misleading. **Suggested improvement:** Exclude or mark the filter edge region in the time-series and PSD comparisons; use shared color limits for before/after spectrograms, or clearly state that each panel is independently scaled. The edge handling and independent scaling are visible in the code; the size of their effect would require inspecting actual outputs.

No other obvious formula or structural defect was identified in the reviewed scripts through static inspection. This does not establish runtime or numerical correctness.

## Documentation feedback

### What works well

The README maps each slide task to its files and describes how to run the Python part. The MATLAB and Python scripts use comments to explain PSD conversions, sample counts, and plot intent. The code labels axes and produces figures for the required comparisons.

### Suggested improvements

Clarify in `README.md` that the spectrogram color scales are independently normalized if that remains intentional. Add a note explaining any excluded filter-edge interval after updating the whitening plots. The Part 3 PSD plot labels can also specify strain-squared per hertz rather than just `1/Hz` for dimensional clarity.

## Recommended next steps

1. Address or mark filter-edge samples in the whitening output.
2. Use shared spectrogram color limits or explicitly note the independent scaling.
3. Clarify PSD units in the simulated LIGO plot labels.

## Review limitations

Student and instructor code were not executed. The output figures are submitted artifacts and were not independently reproduced. Runtime behavior and numerical PSD agreement were not verified.