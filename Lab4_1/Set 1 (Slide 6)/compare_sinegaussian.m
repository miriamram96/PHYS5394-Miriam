% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_1

% Uses (in Lab4_1/helpers/): PHYS5394-Miriam/Lab3_1/Set 2/sinegaussian.m
%% Test script for sinegaussian_new:

% Compares sinegaussian_new with sinegaussian for the same input values, then plots:
% (a) the signal time series with time in seconds 
% (b) the signal periodogram for positive frequencies with frequency in Hz.

% The helpers directory contains the auxiliary functions needed in this script
addpath('../helpers');

%% Input values (same signal as Lab 3_1)
sampFreq = 1024;
nSamples = 1024;
dataX = (0:(nSamples-1))/sampFreq;
snr = 10;
P = struct('envelopeCenter_s',0.5, ...
           'envelopeWidth_s',0.1, ...
           'carrierFreq_Hz',15, ...
           'initialPhase_rad',0);

%% Compare outputs of sinegaussian_new and sinegaussian
% sinegaussian takes an amplitude, so its output is normalized to the same SNR
sigOld = sinegaussian(dataX,1,[0.5,0.1,15,0]);
sigOld = snr*sigOld/norm(sigOld);
sigNew = sinegaussian_new(dataX,snr,P);
disp(['Identical outputs: ',num2str(isequal(sigOld,sigNew))]);

%% (a) Time series
figure;
plot(dataX,sigNew);
xlabel('Time (s)');
ylabel('Signal');
title('Sine-Gaussian signal');
saveas(gcf,'sinegaussian_timeseries.png');

%% (b) Periodogram for positive frequencies
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
fftSig = fft(sigNew);
fftSig = fftSig(1:kNyq);
figure;
plot(posFreq,abs(fftSig));
xlabel('Frequency (Hz)');
ylabel('Periodogram');
title('Periodogram of the sine-Gaussian signal');
saveas(gcf,'sinegaussian_periodogram.png');
