# Feedback: Lab Topic 4_2

- Lab specification — `LABS/Lab Topic 4_2.pdf`
- Submission folder — `PHYS5394-Miriam`
- Review date — 2026-12-13
- Review method — Static inspection only. Student and instructor code were not executed.

## Overview

The submission implements the PSD-weighted objective, a sign-adjusted comparison at three trial points, the one-coefficient sweep, and the prescribed best-of-eight search. The README explains how to run each part. The fitness function still needs the third output described in the handout. The December 13 instructor edits also identify two useful improvements to the simulation setup.

## Submission identification and files reviewed

In `Lab4_2` I reviewed `README.md`, `glrtqcsig4pso.m`, `test_ssrqc.m`, `test_glrtqcsig4pso.m`, `glrtpso.m`, `main_glrtpso.m`, their helper functions, and the two saved figures. I compared `main_glrtpso.m` with its version preceding instructor commit `e223794` on December 13. That commit adds the two `SDM` comments, defines `fltrOrdr` with the settings, changes noise generation and trimming, and updates the overlay. It also adds the MATLAB autosave `main_glrtpso.asv`. The runnable `.m` file is the entry point reviewed here.

## Instructor reference material

- `DATASCIENCE_COURSE/DETEST/GLRTcalc.m`, `DATASCIENCE_COURSE/DETEST/normsig4psd.m`, and `DATASCIENCE_COURSE/DETEST/innerprodpsd.m` establish the fixed-parameter statistic and PSD-weighted normalization.
- `DATASCIENCE_COURSE/NOISE/statgaussnoisegen.m` shows the causal FIR noise generation. The wrapper and reconstruction example is in PDF pp. 3 and 10–17.

## Lab objectives and requirements

| Requirement | Status | Code evidence and feedback |
|---|---|---|
| PSD-weighted objective with physical coefficients and chirp waveforms (PDF pp. 5–8) | Partially addressed | `Lab4_2/glrtqcsig4pso.m:31–63` converts standardized coordinates and computes the negative squared response. It returns coefficients but does not assign a third waveform output. |
| Independent comparison with the earlier GLRT (PDF p. 8) | Addressed in code | `Lab4_2/test_ssrqc.m:43–55` compares the same three trial points on common data and prints the sign-adjusted differences. |
| SNR-10 colored-noise fitness sweep (PDF p. 9) | Addressed in code | `Lab4_2/test_glrtqcsig4pso.m` fixes the two higher-order coefficients, marks the injected first coefficient, and reports the grid minimum. |
| Seeded best-of-M PSO and signal reconstruction (PDF pp. 3, 10–17) | Addressed in code | `Lab4_2/glrtpso.m:73–100` runs reproducibly seeded searches, uses the signed PSD-weighted projection to reconstruct each signal, and selects the minimum fitness. |
| Prescribed realization, eight 1,000-iteration runs, and waveform overlay (PDF pp. 19–22) | Addressed in code | `Lab4_2/main_glrtpso.m` sets the required parameters and plots data, injection, best estimate, and the optional set of per-run estimates. |

## Code correctness and suggested improvements

- `Lab4_2/glrtqcsig4pso.m:46–49` populates only `varargout{1}`. Add the waveform output for a caller requesting `[F,R,S]` as described on PDF p. 7. The PSO wrapper already reconstructs the waveforms itself, so its existing call path can use the first two outputs.
- The first `SDM` edit at `Lab4_2/main_glrtpso.m:33–35` moves the filter order out of the noise call. Apply the same pattern to the optimizer iteration limit at line 79. A single settings block makes it easier to see what changes between runs.
- The second `SDM` edit at `Lab4_2/main_glrtpso.m:56–59` generates extra noise and discards the first 50 outputs of the order-100 filter. This reduces the zero-state startup effect and keeps 512 samples. To give every retained sample the full history of a causal 101-tap FIR, generate 100 extra samples and discard the first 100. Half the order describes the group delay of a symmetric FIR. The group delay and the full startup length differ. Use the same noise setup in the test scripts if they are meant to use precisely the same realization.
- As a small test improvement, assert a tolerance on `fitVal + glrtVal` in `Lab4_2/test_ssrqc.m:50–54` so a future mismatch is flagged automatically.

## Documentation feedback

### What works well

The README names the entry points and explains the sign change for minimization. The PSO wrapper documents the input and output fields and explains the colored-noise amplitude estimate.

### Suggested improvements

Label which driver version produced the README's coefficient values and update them if recording a result from the revised simulation. At `Lab4_2/main_glrtpso.m:90–91`, the comment says the optional estimates have different colors, while all use the same green. The three required traces are present. If the goal of the optional traces is to show the spread, use distinct hues or lighter traces so the best curve is easier to see.

## Recommended next steps

1. Implement the third fitness output and add a tolerance to the independent comparison.
2. Finish grouping the settings and account for the full FIR startup length before regenerating the overlay.
3. Record the simulation version with the corresponding figure and reported coefficients.

## Review limitations

The December 13 overlay is an instructor-updated artifact. I inspected the code and stored figures without executing the student or instructor code. Runtime behavior and numerical results were not verified.
