# Lab Topic 4_1

**Author:** Miriam Ramos Arevalo  
**Date:** December 2026

There is one folder for each task in `Lab Topic 4_1.pdf`.
Scripts are in MATLAB.

The `/helpers` folder has the functions the scripts need to work. They were mainly taken from `SDMBIGDAT19/CODES/MatlabCodes`.

The signal I use is my sine-Gaussian from Lab 1 / Lab 3_1 with: `t0 = 0.5 s`, `sigma = 0.1 s`, `f0 = 15 Hz` and `phi0 = 0`, sampled at 1024 Hz for 1 s.

## Set 1 (Slide 6)

*Modified from my `Lab3_1/Set 2/sinegaussian.m`.*

**Scripts:**
- `sinegaussian_new.m`: same sine-Gaussian signal, but the parameters are passed in a struct `P` and the second input is the SNR. `P` has the fields `envelopeCenter_s` (t0), `envelopeWidth_s` (sigma), `carrierFreq_Hz` (f0) and `initialPhase_rad` (phi0).
- `compare_sinegaussian.m`: checks that `sinegaussian_new` gives the same output as `sinegaussian`, then plots the time series and the periodogram of the signal.

**Run:** `Set 1 (Slide 6)/compare_sinegaussian.m`

## Set 2 (Slide 8)

*Uses `sinegaussian_new.m` from Set 1.*

**Scripts:**
- `plot_snr_sinegaussian.m`: creates the function handle `H = @(x) sinegaussian_new(dataX, x, P);` and plots the signal for SNR = 10, 12 and 15.

**Run:** `Set 2 (Slide 8)/plot_snr_sinegaussian.m`

## Exercise 2 (Slide 15)

*Modified from `SDMBIGDAT19/CODES/MatlabCodes/test_crcbpso.m`.*

**Scripts:**
- `test_crcbpso.m`: uses PSO to find the minimum of the Rastrigin function. I changed it to 2 dimensions and a search range of [-5, 5]. With 2 dimensions, the script also draws the 3D `surf` plot of the function.

**Run:** `Exercise 2 (Slide 15)/test_crcbpso.m`

## Benchmark Fitness Function (Slide 16)

*`ackleyfunc.m` is modified from `SDMBIGDAT19/CODES/MatlabCodes/crcbpsotestfunc.m`.
`test_ackley_pso.m` is modified from `SDMBIGDAT19/CODES/MatlabCodes/test_crcbpso_par.m`.*

From the benchmark functions in Bratton and Kennedy (2007), I picked the Ackley function.

**Scripts:**
- `ackleyfunc.m`: the Ackley fitness function.
- `test_ackley_pso.m`: runs PSO on the Ackley function in 30 dimensions, 8 runs in parallel with `parfor`, and prints the best fitness and best location. With 5000 iterations it finds the minimum (fitness about 6e-07, at x ≈ 0).

Here I tried different numbers of iterations (`maxSteps`) and runs (M). Best fitness of the best run:

| Iterations | M = 1 | M = 4 | M = 8 |
|---|---|---|---|
| 500 | 5.43 | 3.36 | 3.36 |
| 1000 | 2.79 | 1.96 | 1.96 |
| 2000 | 0.0582 | 0.0582 | 0.0145 |
| 3000 | 4.5e-04 | 3.3e-04 | 3.3e-04 |
| 5000 | 3.2e-06 | 6.2e-07 | 6.2e-07 |
| 10000 | 2.2e-14 | 2.2e-14 | 2.2e-14 |

**Run:** `Benchmark Fitness Function (Slide 16)/test_ackley_pso.m`
