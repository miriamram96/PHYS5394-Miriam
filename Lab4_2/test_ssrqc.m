% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_2

% Test the ssrqc function independently (as per slide 8)

% Parts taken from:
% DATASCIENCE_COURSE/DETEST/GLRTcalc.m

%% Test of ssrqc (inside glrtqcsig4pso.m)
% For the same inputs, ssrqc should give the same output as glrtqcsig.m from Lab 3_1. 
% glrtqcsig gives the GLRT and ssrqc gives -GLRT (PSO minimizes), so fitness = -glrtqcsig.

% The helpers directory contains the auxiliary functions needed in this script
addpath('helpers');

%% Data realization (same settings as in slide 19)
nSamples = 512;
sampFreq = 512;
dataX = (0:(nSamples-1))/sampFreq;
noisePSD = @(f) (f>=50 & f<=100).*(f-50).*(100-f)/625 + 1;
dataLen = nSamples/sampFreq;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
psdPosFreq = noisePSD(posFreq);
rng('default');
sig = crcbgenqcsig(dataX,1,[10,3,3]);
[sig,~] = normsig4psd(sig,sampFreq,psdPosFreq,10);
noiseVec = statgaussnoisegen(nSamples,[posFreq(:),psdPosFreq(:)],100,sampFreq);
dataY = noiseVec + sig;

%% Same inputs to both functions:
rmin = [1, 1, 1];
rmax = [180, 10, 10];
params = struct('dataX', dataX,...
                'dataY', dataY,...
                'dataXSq', dataX.^2,...
                'dataXCb', dataX.^3,...
                'psd', psdPosFreq,...
                'sampFreq', sampFreq,...
                'rmin', rmin,...
                'rmax', rmax);
% A few parameter values [a1, a2, a3]
qcCoefs = [10, 3, 3;
           50, 5, 2;
           120, 8, 9];
for k = 1:size(qcCoefs,1)
    % standardized coordinates for glrtqcsig4pso
    x = (qcCoefs(k,:) - rmin)./(rmax - rmin);
    fitVal = glrtqcsig4pso(x,params);
    glrtVal = glrtqcsig(dataY,dataX,psdPosFreq,qcCoefs(k,:));
    disp(['[a1,a2,a3] = [',num2str(qcCoefs(k,:)),']: ssrqc = ',num2str(fitVal),...
          ', -glrtqcsig = ',num2str(-glrtVal),...
          ', difference = ',num2str(fitVal + glrtVal)]);
end
