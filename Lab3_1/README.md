# Lab Topic 3_1

**Author:** Miriam Ramos Arevalo  
**Date:** November 2026

Each folder contains one part of `Lab Topic 3_1.pdf`. The MATLAB code is based on the examples in `DATASCIENCE_COURSE`. The required functions and data files are included in the corresponding folders.

## ROC curve (PDF page 2)

Based on `DETEST/roc_demo.mlx`. Compares the sample mean, sample median, center of range and likelihood ratio (LR) for a DC signal in White Uniform Noise (WUN), `U(-0.5,0.5)`.

**Run:** `Lab3_1/ROC curve/roc_demo_wun.mlx`

Run once with `mu = 0.1` and once with `mu = 0.01`.

**Output:** `roc_wun_mu_0.1.png`, `roc_wun_mu_0.01.png`.

`ROC_uniform_noise.pdf` contains the LR derivation, both ROC plots and the comparison between WUN and White Gaussian Noise (WGN). 

## Set 1 (PDF page 5)

Based on `DETEST/SNRcalc.m`. 
Uses the Sine-Gaussian signal from Lab 1 with:
- `t0 = 0.5 s`
- `sigma = 0.1 s`
- `f0 = 15 Hz`
- `phi0 = 0`

I used the original noise generation. The signal is normalized to SNR = 10, and the SNR is estimated from simulated data.

**Run:** `Lab3_1/Set 1/SNRcalcMod1.m`

**Output:** noise PSD plot, H0/H1 histograms with the estimated SNR, noise time series, signal and data time series, signal and data periodograms, and data spectrogram. 

## Set 2 (PDF page 6)

Based on `DETEST/SNRcalc.m`. 
Uses the same Sine-Gaussian signal with the initial LIGO design sensitivity in `iLIGOSensitivity.txt`.

The script squares the ASD values, interpolates the PSD at the DFT frequencies with `interp1`, keeps it constant below 50 Hz and converts it to a two-sided PSD.

**Run:** `Lab3_1/Set 2/SNRcalcMod2.m`

**Output:** LIGO noise PSD plot, H0/H1 histograms with the estimated SNR, noise time series, and signal and data time series. 
The estimated SNR should be close to 10 and varies between runs because new noise is generated.

## Set 3 (PDF page 7)

`glrtqcsig.m` calculates the GLRT for a quadratic chirp when only the amplitude is unknown. 
It follows the "Compute GLRT" section of `DETEST/GLRTcalc.m` and uses `crcbgenqcsig.m`, `normsig4psd.m` and `innerprodpsd.m`.

This function is used in Set 4... it does not run on its own.

**Output:** the GLRT value for the given data.

## Set 4 (PDF pages 8-9)

`significanceGLRT.m` calculates the GLRT for `data1.txt`, `data2.txt` and `data3.txt` using a sampling frequency of 1024 Hz, coefficients `[10, 3, 3]` and the noise PSD from `DETEST/SNRcalc.m`. It then generates 20,000 noise-only realizations and estimates significance by counting how often their GLRT values are at least as large as the observed value.

**Run:** `Lab3_1/Set 4/significanceGLRT.m`

**Output:** GLRT values and significance estimates for all three datasets in the MATLAB Command Window. 

| Dataset | GLRT | Significance estimate at M = 20,000 |
|---|---|---|
| `data1.txt` | 10.6069 | 0.0011 |
| `data2.txt` | 71.4192 | 0 (0 out of 20,000) |
| `data3.txt` | 2.7812 | 0.0898 |

_Note:_ In `data2.txt`, 0 out of 20,000 noise simulations reached the observed GLRT value.