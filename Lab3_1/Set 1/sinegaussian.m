function sigVec = sinegaussian(dataX,amp,sgParams)
% Generate a sine-Gaussian signal
% S = SINEGAUSSIAN(X,A,P)
% X is the vector of time stamps at which the signal is calculated, A is
% the amplitude and P = [t0, sigma, f0, phi0] are the signal parameters:
% t0 is the center of the Gaussian envelope (sec), sigma is its width
% (sec), f0 is the frequency of the sinusoid (Hz) and phi0 is the initial
% phase (rad).


% MATLAB version of sine_gaussian() from my Lab 1 (signals.py), written in
% the same format as SIGNALS/crcbgenqcsig.m.
t0 = sgParams(1);
sigma = sgParams(2);
f0 = sgParams(3);
phi0 = sgParams(4);

% Gaussian envelope centered at t0
envelope = exp(-(dataX - t0).^2/(2*sigma^2));
sigVec = amp*envelope.*sin(2*pi*f0*dataX + phi0);
