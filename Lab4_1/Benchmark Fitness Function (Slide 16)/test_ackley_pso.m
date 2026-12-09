% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_1

% Modified from:
% SDMBIGDAT19/CODES/MatlabCodes/test_crcbpso_par.m

% Uses (in Lab4_1/helpers/):
% SDMBIGDAT19/CODES/MatlabCodes/crcbpso.m

%% Test harness for CRCBPSO 
% The fitness function called is ACKLEYFUNC. 

% The helpers directory contains the auxiliary functions needed in this script
addpath('../helpers');
% Feasible bounds of the Ackley function, (-32,32)
ffparams = struct('rmin',-32,...
                     'rmax',32 ...
                  );
% Fitness function handle.
% Ackley fitness function
fitFuncHandle = @(x) ackleyfunc(x,ffparams);
%%
% Dimensionality of the search space
% D = 30 for the Ackley function:
nDim = 30;

% Call PSO and use best-of-M-runs
% M for best-of-M-runs
nRuns = 8; %Number of PSO runs

% Number of iterations (PSO parameter 'maxSteps').
psoParams = struct('maxSteps',5000);
psoOut = struct('totalFuncEvals',[],...
                    'bestLocation',zeros(1,nDim),...
                    'bestFitness',[]);
%We need to have one psoOut struct for each run: make a struct array with
%each element initialized to be the same as the first
for lpruns = 2:nRuns
    psoOut(lpruns) = psoOut(1);
end
parfor lpruns = 1:nRuns
        %Reset random number generator for each worker such that the
        %pseudo-random sequence is different for them but they repeat
        %everytime this code is run
        rng(lpruns);
        %PSO run:
        psoOut(lpruns) = crcbpso(fitFuncHandle,nDim,psoParams);
end
%Find best run
bestRun = 1;
for lpruns = 2:nRuns
    if psoOut(lpruns).bestFitness < psoOut(bestRun).bestFitness
        bestRun = lpruns;
    end
end
%% Estimated parameters
% Best standardized and real coordinates found.
stdCoord = psoOut(bestRun).bestLocation;
[~,realCoord] = fitFuncHandle(stdCoord);
disp(['Best run:',num2str(bestRun)]);
disp(['Best location:',num2str(realCoord)]);
disp(['Best fitness:', num2str(psoOut(bestRun).bestFitness)]);
disp('Info for all runs:');
for lpruns = 1:nRuns
    stdCoord = psoOut(lpruns).bestLocation;
    [~,realCoord] = fitFuncHandle(stdCoord);
    disp(['Best location for run ',num2str(lpruns),': ',num2str(realCoord)]);
    disp(['Best fitness for run ',num2str(lpruns),': ', num2str(psoOut(lpruns).bestFitness)]);
    disp('*****************');
end