# Feedback: Lab Topic 3_1

- Lab specification: `LABS/Lab Topic 3_1.pdf`
- Submission folder: `PHYS5394-Miriam`
- Review date: 2026-12-07
- Review method: Static inspection only; student and instructor code were not executed.

## Overview

The submission is clearly organized and appears to cover all required parts of Lab Topic 3_1:

- ROC curves in WUN (including an LR derivation PDF and saved ROC plots).
- Set 1 and Set 2 SNR-normalization scripts based on `DETEST/SNRcalc.m`.
- A `glrtqcsig.m` function based on the GLRT template.
- A Set 4 script that computes GLRT values for `data1.txt`–`data3.txt` and estimates significance using many H0 trials, including notes about runtime optimization.

The main opportunities to improve reviewability are small: reduce duplication of copied helper files (optional), and add a bit more explicit handling/justification for PSD interpolation behavior outside the sensitivity curve’s frequency range.

## Submission identification and files reviewed

Lab Topic 3_1 work was located under `Lab3_1/`:

- `Lab3_1/README.md`
- `Lab3_1/ROC curve/roc_demo_wun.mlx`
- `Lab3_1/ROC curve/ROC_uniform_noise.pdf`
- `Lab3_1/Set 1/SNRcalcMod1.m`
- `Lab3_1/Set 2/SNRcalcMod2.m`
- `Lab3_1/Set 3/glrtqcsig.m`
- `Lab3_1/Set 4/significanceGLRT.m`
- `Lab3_1/Set 4/data1.txt`, `Lab3_1/Set 4/data2.txt`, `Lab3_1/Set 4/data3.txt`

The submission includes copies of required helper functions (e.g., `innerprodpsd.m`, `statgaussnoisegen.m`, `normsig4psd.m`) within the set folders.

## Instructor reference material

The following instructor files were consulted to interpret expectations and typical structure:

- `DATASCIENCE_COURSE/DETEST/roc_demo.mlx`
- `DATASCIENCE_COURSE/DETEST/SNRcalc.m`
- `DATASCIENCE_COURSE/DETEST/GLRTcalc.m`
- `DATASCIENCE_COURSE/DETEST/innerprodpsd.m`
- `DATASCIENCE_COURSE/DETEST/normsig4psd.m`

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| ROC curve: implement DC-signal LR test in WUN, plot ROC curves for two signal values, and submit analytic LR derivation in a PDF note (PDF “ROC curve”, page 2) | Located | `Lab3_1/ROC curve/roc_demo_wun.mlx` implements WUN noise via `rand(...)-0.5` and uses `mu = 0.1` and `mu = 0.01` (as described in `Lab3_1/README.md`). `Lab3_1/ROC curve/ROC_uniform_noise.pdf` is present as the derivation/report artifact. |
| Set 1: `SNRcalcMod1.m` using an assigned earlier-lab signal, keeping original noise generation, plus time series / periodogram / spectrogram plots (PDF “Tasks: Set 1”, page 5) | Located | `Lab3_1/Set 1/SNRcalcMod1.m` replaces the signal with a sine-Gaussian (via `sinegaussian.m`), keeps the original PSD and noise generation approach, and includes time-domain, periodogram, and spectrogram plots. |
| Set 2: `SNRcalcMod2.m` using assigned signal and initial-LIGO sensitivity PSD with `interp1` (PDF “Tasks: Set 2”, page 6) | Located (with cautions) | `Lab3_1/Set 2/SNRcalcMod2.m` loads `iLIGOSensitivity.txt`, interpolates PSD values with `interp1`, flattens below 50 Hz, converts to a two-sided PSD, and estimates SNR. A small robustness improvement: explicitly clamp/handle frequencies outside the tabulated range (to avoid potential `NaN` outputs from `interp1` depending on frequency support). |
| Set 3: write `glrtqcsig.m` (quadratic chirp GLRT with unknown amplitude) following `DETEST/GLRTcalc.m` (PDF “Tasks: Set 3”, page 7) | Located | `Lab3_1/Set 3/glrtqcsig.m` matches the template steps: generate chirp → normalize to a unit-norm template using `normsig4psd` → compute `innerprodpsd` → square to obtain GLRT. |
| Set 4: compute GLRT for `data1.txt`, `data2.txt`, `data3.txt`, then estimate significance via many H0 trials and increase M until stabilization (PDF “Tasks: Set 4”, page 8) | Located | `Lab3_1/Set 4/significanceGLRT.m` loads the three data files, computes GLRT via `glrtqcsig`, generates many H0 realizations with `statgaussnoisegen`, and estimates significance for increasing values of M. The script includes a helpful note about how to speed up the simulation by caching the FIR filter/template computation. |

## Code correctness and suggested improvements

No obvious syntax or semantic errors were identified in the reviewed code through static inspection. This does not establish runtime or numerical correctness.

Suggested improvements (from inspection):

- `Lab3_1/Set 2/SNRcalcMod2.m`: add explicit interpolation-range handling (e.g., clamp to the available frequency support and/or flatten outside the band) to prevent accidental `NaN` PSD values if the DFT grid extends beyond the file’s frequency range.
- `Lab3_1/Set 4/significanceGLRT.m`: the in-file note about caching the template and avoiding repeated `fir2` redesign is excellent; if runtime is an issue, implementing that optimization would likely reduce runtime substantially.

## Documentation feedback

### What works well

- `Lab3_1/README.md` cleanly maps each PDF section to an entry-point script and expected outputs.

### Suggested improvements

- Consider adding a brief note in `Lab3_1/Set 2/SNRcalcMod2.m` describing how frequencies outside the sensitivity-curve file’s range are treated (even if they never occur for the selected `nSamples`/`sampFreq`).

## Recommended next steps

1. Make PSD interpolation behavior explicit/robust in Set 2.
2. (Optional) Implement the Set 4 speed-up suggestion by caching the template and any reusable filter quantities.
3. (Optional) Reduce duplicated helper files by centralizing them in one folder and using `addpath` (only if that fits your workflow).

## Review limitations

Student and instructor code were not executed, and runtime behavior / numerical outputs were not verified.

The review is based on static inspection of the MATLAB scripts, README, and the presence of the reported output artifacts.

