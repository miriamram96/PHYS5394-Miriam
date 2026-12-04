% Miriam Ramos Arevalo
% November 2026

% Lab Topic 3_1 - Set 2 (slide 6)
% Copy of DETEST/SNRcalc.m that uses my Sine-Gaussian signal from Lab 1
% and the initial LIGO design sensitivity PSD.

% Uses sinegaussian.m (my signal from Lab 1) and the files
% innerprodpsd.m, statgaussnoisegen.m and iLIGOSensitivity.txt, which are
% copied in this folder.

%% How to normalize a signal for a given SNR
% We will normalize a signal such that the Likelihood ratio (LR) test for it has
% a given signal-to-noise ratio (SNR) in noise with a given Power Spectral
% Density (PSD). [We often shorten this statement to say: "Normalize the
% signal to have a given SNR." ]

%%
% This is the target SNR for the LR
snr = 10;

%%
% Data generation parameters
nSamples = 2048;
sampFreq = 1024;
timeVec = (0:(nSamples-1))/sampFreq;


%%
% Generate the signal that is to be normalized
% Using sine-Gaussian with the same parameters as in my Lab 1...
t0 = 0.5;
sigma = 0.1;
f0 = 15;
phi0 = 0;
A = 1;
sigVec = sinegaussian(timeVec,A,[t0,sigma,f0,phi0]);

%%
% Instead of the noisePSD function, we use the iLIGO design
% sensitivity.
% First column is frequency, second column is the ASD = sqrt(one-sided PSD)
y = load('iLIGOSensitivity.txt','-ascii');
freqLIGO = y(:,1);
psdLIGO = y(:,2).^2;

%%
% Generate the PSD vector to be used in the normalization. Should be
% generated for all positive DFT frequencies.
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);

% The file has the PSD at irregularly spaced frequencies, so
% interp1 is used to get its values at the DFT frequencies posFreq.
psdPosFreq = interp1(freqLIGO,psdLIGO,posFreq);
% Keep the PSD constant below 50 Hz.
psd50 = interp1(freqLIGO,psdLIGO,50);
psdPosFreq(posFreq < 50) = psd50;
% The file gives a one-sided PSD, and innerprodpsd and
% statgaussnoisegen need a two-sided PSD, so divide by 2...
psdPosFreq = psdPosFreq/2;
figure;
plot(posFreq,psdPosFreq);
axis([0,posFreq(end),0,max(psdPosFreq)]);
xlabel('Frequency (Hz)');
ylabel('PSD ((data unit)^2/Hz)');

%% Calculation of the norm
% Norm of signal squared is inner product of signal with itself
normSigSqrd = innerprodpsd(sigVec,sigVec,sampFreq,psdPosFreq);
% Normalize signal to specified SNR
sigVec = snr*sigVec/sqrt(normSigSqrd);

%% Test
% Obtain LLR values for multiple noise realizations
nH0Data = 1000;
llrH0 = zeros(1,nH0Data);
for lp = 1:nH0Data
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    llrH0(lp) = innerprodpsd(noiseVec,sigVec,sampFreq,psdPosFreq);
end
% Obtain LLR for multiple data (=signal+noise) realizations
nH1Data = 1000;
llrH1 = zeros(1,nH1Data);
for lp = 1:nH0Data
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    % Add normalized signal
    dataVec = noiseVec + sigVec;
    llrH1(lp) = innerprodpsd(dataVec,sigVec,sampFreq,psdPosFreq);
end
%%
% Signal to noise ratio estimate
% (This should come out close to the snr = 10 used to normalize the signal)
estSNR = (mean(llrH1)-mean(llrH0))/std(llrH0);

% In the test run I did, the estimated SNR of the LR test was 10.3932,
% close to the SNR = 10 used to normalize the signal!

figure;
histogram(llrH0);
hold on;
histogram(llrH1);
xlabel('LLR');
ylabel('Counts');
legend('H_0','H_1');
title(['Estimated SNR = ',num2str(estSNR)]);

%%
% A noise realization
figure;
plot(timeVec,noiseVec);
xlabel('Time (sec)');
ylabel('Noise');
%%
% A data realization
figure;
plot(timeVec,dataVec);
hold on;
plot(timeVec,sigVec);
xlabel('Time (sec)');
ylabel('Data');
