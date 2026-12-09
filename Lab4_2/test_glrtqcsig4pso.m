% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_2

% As per instructed in slide 9:

% Parts taken from:
% DATASCIENCE_COURSE/DETEST/GLRTcalc.m

%% Test of the fitness function GLRTQCSIG4PSO
% Scans the parameter a1 with a2 and a3 fixed at their true values, and
% plots the fitness values. The global minimum should be near the true a1.

% The helpers directory contains the auxiliary functions needed in this script
addpath('helpers');

%% 1. Data realization: colored Gaussian noise + SNR=10 quadratic chirp
% (same data settings as in slide 19)
nSamples = 512;
sampFreq = 512;
snr = 10;
% True parameters a1^(0), a2^(0), a3^(0)
a1True = 10;
a2True = 3;
a3True = 3;
dataX = (0:(nSamples-1))/sampFreq;
% Noise PSD at the positive DFT frequencies
noisePSD = @(f) (f>=50 & f<=100).*(f-50).*(100-f)/625 + 1;
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
psdPosFreq = noisePSD(posFreq);
% Signal normalized to SNR = 10 for this PSD
rng('default');
sig = crcbgenqcsig(dataX,1,[a1True,a2True,a3True]);
[sig,~] = normsig4psd(sig,sampFreq,psdPosFreq,snr);
noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
dataY = noiseVec + sig;

%% 2. Array A of values for a1 (a1True is inside [a1min, a1max])
% Makes an array A of a1 values: 
% 1 to 20 in steps of 0.05 (this contains the true a1 = 10)
a1min = 1;
a1max = 20;
deltaA1 = 0.05;
A = a1min:deltaA1:a1max;

%% 3. Ranges for a2 and a3 (contain a2True and a3True)
% Sets ranges for a2 and a3...
a2min = 1; a2max = 10;
a3min = 1; a3max = 10;

%% 4. Matrix X of standardized coordinates, row i = [x1, x2, x3]
%  Builds the matrix X of standardized coordinates...
nA = length(A);
X = zeros(nA,3);
X(:,1) = (A - a1min)/(a1max - a1min);
X(:,2) = (a2True - a2min)/(a2max - a2min);
X(:,3) = (a3True - a3min)/(a3max - a3min);

%% 5. Fitness values for X using glrtqcsig4pso
% Computes the fitness of X...
params = struct('dataX', dataX,...
                'dataY', dataY,...
                'dataXSq', dataX.^2,...
                'dataXCb', dataX.^3,...
                'psd', psdPosFreq,...
                'sampFreq', sampFreq,...
                'rmin', [a1min, a2min, a3min],...
                'rmax', [a1max, a2max, a3max]);
fitVal = glrtqcsig4pso(X,params);

%% 6. Plot the fitness values against the values in A..
% The minimum should be near the true a1.
[minFit,minIdx] = min(fitVal);
disp(['Minimum fitness = ',num2str(minFit),' at a1 = ',num2str(A(minIdx)),...
      ' (true a1 = ',num2str(a1True),')']);
figure;
plot(A,fitVal);
hold on;
xline(a1True,'r--');
hold off;
xlabel('a_1');
ylabel('Fitness');
legend('Fitness','True a_1');
title('glrtqcsig4pso with a_2 and a_3 at their true values');
saveas(gcf,'fitness_vs_a1.png');
