# Lab Topic 4_2

**Author:** Miriam Ramos Arevalo  
**Date:** December 2026

This lab uses PSO to find the GLRT of a quadratic chirp in colored Gaussian noise (`Lab Topic 4_2.pdf`).
Scripts are in MATLAB.

The `/helpers` folder has the functions the scripts need to work. They were taken from `SDMBIGDAT19/CODES/MatlabCodes`, `DATASCIENCE_COURSE` and my Lab 3_1.


## Fitness function (Slides 6 to 8)

*Modified from `SDMBIGDAT19/CODES/MatlabCodes/crcbqcfitfunc.m`.*

**Scripts:**
- `glrtqcsig4pso.m`: fitness function for PSO. It is the same as `crcbqcfitfunc.m`, but the normalization and the inner product use the noise PSD (`normsig4psd` and `innerprodpsd`), so the fitness is -GLRT for colored noise. 
- `test_ssrqc.m`: checks that `ssrqc` (inside `glrtqcsig4pso.m`) gives the same result as my `glrtqcsig.m` from Lab 3_1, with the sign flipped.

**Run:** `test_ssrqc.m`

## Test of the fitness function (Slide 9)

**Scripts:**
- `test_glrtqcsig4pso.m`: makes one data realization, changes a1 from 1 to 20 (a2 and a3 fixed at the true values), computes the fitness with `glrtqcsig4pso` and plots it against a1. The minimum is at a1 = 9.95, next to the true value 10.

**Run:** `test_glrtqcsig4pso.m`

## Calling PSO (Slides 11 to 17)

*Modified from `SDMBIGDAT19/CODES/MatlabCodes/crcbqcpso.m`.*

**Scripts:**
- `glrtpso.m`: runs PSO on `glrtqcsig4pso` several times (best-of-M runs with `parfor`) and keeps the best run. The input has the new fields `psd` and `sampFreq`, and the estimated signal is normalized with the noise PSD. 

`glrtpso.m` is a function later called by `main_glrtpso.m`.

## GLRT with PSO (Slides 19 to 22)

*Modified from `SDMBIGDAT19/CODES/MatlabCodes/test_crcbqcpso.m`.*

**Scripts:**
- `main_glrtpso.m`: makes the data realization, runs `glrtpso` with 8 runs, 1000 iterations and the search ranges a1 in [1, 180], a2 and a3 in [1, 10], and plots the data, the true signal, the estimated signal of each run and the best estimated signal. The best estimated signal lies on top of the true signal (a1 = 10.19, a2 = 2.01, a3 = 3.84).

**Run:** `main_glrtpso.m`
