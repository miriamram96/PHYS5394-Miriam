% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_1

% Modified from:
% PHYS5394-Miriam/Lab3_1/Set 2/sinegaussian.m

% Parts taken from:
% SDMBIGDAT19/CODES/MatlabCodes/s2rv.m (reading the struct)
% DATASCIENCE_COURSE/SIGNALS/crcbgenqcsig.m (normalization to the SNR)

% The parameter vector sgParams is replaced by the struct P, and the
% amplitude is replaced by the SNR, as in foo_new(dataX, SNR, P) (slide 6)
function sigVec = sinegaussian_new(dataX,snr,P)
% Generate a sine-Gaussian signal
% S = SINEGAUSSIAN_NEW(X,SNR,P)
% X is the vector of time stamps at which the signal is calculated, SNR is
% the matched filtering signal-to-noise ratio of S and P is a struct with
% the signal parameters:
% envelopeCenter_s (t0) is the center of the Gaussian envelope (sec),
% envelopeWidth_s (sigma) is its width (sec), carrierFreq_Hz (f0) is the
% frequency of the sinusoid (Hz) and initialPhase_rad (phi0) is the
% initial phase (rad).


% MATLAB version of sine_gaussian() from my Lab 1 (signals.py), written in
% the same format as SIGNALS/crcbgenqcsig.m.
% Parameters are read from the fields of the struct P.
t0 = P.envelopeCenter_s;
sigma = P.envelopeWidth_s;
f0 = P.carrierFreq_Hz;
phi0 = P.initialPhase_rad;

% Gaussian envelope centered at t0
envelope = exp(-(dataX - t0).^2/(2*sigma^2));
sigVec = envelope.*sin(2*pi*f0*dataX + phi0);

% Normalize the signal to the given SNR, as in SIGNALS/crcbgenqcsig.m
sigVec = snr*sigVec/norm(sigVec);
