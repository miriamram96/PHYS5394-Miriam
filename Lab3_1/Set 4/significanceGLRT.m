% Miriam Ramos Arevalo
% November 2026

% Lab Topic 3_1 - Set 4 (slide 9)
% Calculates the GLRT of the 3 given data realizations (data1.txt,
% data2.txt, data3.txt) with function glrtqcsig.m from Set 3, and
% estimates the significance of each GLRT value using M noise only
% realizations (H0).

% The data files and statgaussnoisegen.m are copied to this folder.
% The parts for the PSD and noise generation are taken from DETEST/GLRTcalc.m.

% glrtqcsig.m and the files it needs are in the Set 3 folder:
addpath('../Set 3');

%% Parameters given in the lab
% Sampling frequency 1024 Hz, quadratic chirp a1 = 10, a2 = 3, a3 = 3
sampFreq = 1024;
a1 = 10;
a2 = 3;
a3 = 3;

%% Noise PSD (the one in DETEST/SNRcalc.m)
noisePSD = @(f) (f>=100 & f<=300).*(f-100).*(300-f)/10000 + 1;

%% GLRT for each of the 3 data realizations
nFiles = 3;
glrtData = zeros(1,nFiles);
for lf = 1:nFiles
    % load gives a column, so transpose it to a row vector
    dataVec = load(['data',num2str(lf),'.txt'])';
    % Time samples and PSD at the positive DFT frequencies
    % (all 3 files have the same length, so these are the same for all)
    nSamples = length(dataVec);
    timeVec = (0:(nSamples-1))/sampFreq;
    dataLen = nSamples/sampFreq;
    kNyq = floor(nSamples/2)+1;
    posFreq = (0:(kNyq-1))*(1/dataLen);
    psdPosFreq = noisePSD(posFreq);
    glrtData(lf) = glrtqcsig(dataVec,timeVec,psdPosFreq,[a1,a2,a3]);
    fprintf('data%d.txt: GLRT = %.4f\n',lf,glrtData(lf));
end

%% GLRT for M data realizations under H0 (only noise)
M = 20000;
glrtH0 = zeros(1,M);

%Always a good idea to reset the random number generator for
%reproducibility..
rng('default');

% To see which parts of the code take the most time, uncomment the
% profile lines here and after the loop
% Speed-up: in each iteration, statgaussnoisegen redesigns the same FIR
% filter (fir2) and glrtqcsig regenerates and normalizes the same chirp
% template. These do not change between iterations, so they could be
% computed once before the loop to make the code faster.
% profile on
for lpr = 1:M
    noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
    glrtH0(lpr) = glrtqcsig(noiseVec,timeVec,psdPosFreq,[a1,a2,a3]);
end
% profile viewer

%% Significance
% Significance = fraction of the H0 GLRT values that are >= the GLRT of
% the data. To see if it stabilizes, it is calculated using the first
% 1000, 5000, 10000 and all 20000 H0 values.
mVals = [1000, 5000, 10000, 20000];
for lf = 1:nFiles
    fprintf('\ndata%d.txt (GLRT = %.4f)\n',lf,glrtData(lf));
    for lm = 1:length(mVals)
        m = mVals(lm);
        signif = sum(glrtH0(1:m) >= glrtData(lf))/m;
        fprintf('   M = %5d: significance = %.4f\n',m,signif);
    end
end

