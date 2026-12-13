% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_2

% Modified from:
% SDMBIGDAT19/CODES/MatlabCodes/test_crcbqcpso.m

% Parts taken from:
% DATASCIENCE_COURSE/DETEST/GLRTcalc.m

%% Minimize the fitness function GLRTQCSIG4PSO using PSO
% The helpers directory contains the auxiliary functions needed in this script
addpath('helpers');

% Data length
nSamples = 512;
% Sampling frequency
Fs = 512;
% Signal to noise ratio of the true signal
snr = 10;
% Phase coefficients parameters of the true signal
a1 = 10;
a2 = 3;
a3 = 3;

% Search range of phase coefficients
% Search ranges a1 in [1,180], 
%               a2 in [1,10], 
%               a3 in [1,10] 
rmin = [1, 1, 1];
rmax = [180, 10, 10];

%SDM: Avoid hardcoded numbers inside code segments. Put all parameter
%initializations in one block.
fltrOrdr = 100;

% Number of independent PSO runs
nRuns = 8;
%% Do not change below
% Generate data realization
dataX = (0:(nSamples-1))/Fs;
% Reset random number generator to generate the same noise realization,
% otherwise comment this line out
rng('default');
% Generate data realization
% Noise from the toy PSD, computed at the positive DFT frequencies:
noisePSD = @(f) (f>=50 & f<=100).*(f-50).*(100-f)/625 + 1;
dataLen = nSamples/Fs;
kNyq = floor(nSamples/2)+1;
posFreq = (0:(kNyq-1))*(1/dataLen);
psdPosFreq = noisePSD(posFreq);
sig = crcbgenqcsig(dataX,1,[a1,a2,a3]);
[sig,~] = normsig4psd(sig,Fs,psdPosFreq,snr);

% Data = noise + signal
%SDM: Avoid startup transient by generating a longer sequence and
%discarding samples affected by filter order.
noiseVec = statgaussnoisegen(nSamples+floor(fltrOrdr/2),[posFreq(:),psdPosFreq(:)],fltrOrdr,Fs);
noiseVec = noiseVec((floor(fltrOrdr/2)+1):end);
dataY = noiseVec + sig;


% Input parameters for GLRTPSO
% New fields 'psd' and 'sampFreq' for colored Gaussian noise
inParams = struct('dataX', dataX,...
                  'dataY', dataY,...
                  'dataXSq',dataX.^2,...
                  'dataXCb',dataX.^3,...
                  'psd',psdPosFreq,...
                  'sampFreq',Fs,...
                  'rmin',rmin,...
                  'rmax',rmax);

% GLRTPSO runs PSO on the GLRTQCSIG4PSO fitness function. As an
% illustration of usage, we change one of the PSO parameters from its
% default value.

% Do 1000 iterations.
outStruct = glrtpso(inParams,struct('maxSteps',1000),nRuns);

%%
% Plots the data realization
figure;
hold on;
plot(dataX,dataY,'.');

% Plots the true signal on top:
plot(dataX,sig);
for lpruns = 1:nRuns
    % Plots the best signal of each PSO run in a different color
    plot(dataX,outStruct.allRunsOutput(lpruns).estSig,'Color',[51,255,153]/255,'LineWidth',4.0);
end
%  Plots the best estimated signal on top
plot(dataX,outStruct.bestSig,'Color',[76,153,0]/255,'LineWidth',2.0);
xlabel('Time (s)');
ylabel('Data');

% Adjusted legend labels so 'Best run' labels the best run curve
plotHandles = flipud(get(gca,'Children'));
legend(plotHandles([1,2,3,end]),'Data','Signal',...
       ['Estimated signal: ',num2str(nRuns),' runs'],...
       'Estimated signal: Best run');

saveas(gcf,'glrt_pso_estimated_signal.png');
disp(['Estimated parameters: a1=',num2str(outStruct.bestQcCoefs(1)),...
                             '; a2=',num2str(outStruct.bestQcCoefs(2)),...
                             '; a3=',num2str(outStruct.bestQcCoefs(3))]);

