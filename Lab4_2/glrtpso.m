% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_2

% Modified from:
% SDMBIGDAT19/CODES/MatlabCodes/crcbqcpso.m

% Uses (in helpers/):
% SDMBIGDAT19/CODES/MatlabCodes/crcbpso.m
% SDMBIGDAT19/CODES/MatlabCodes/crcbgenqcsig.m
% DATASCIENCE_COURSE/DETEST/normsig4psd.m
% DATASCIENCE_COURSE/DETEST/innerprodpsd.m


function outResults = glrtpso(inParams,psoParams,nRuns)
% GLRT for a quadratic chirp in colored noise using PSO
% O = GLRTPSO(I,P,N)
% I is the input struct with the fields given below. 
% P is the PSO parameter struct. Setting P to [] will invoke default parameters (see CRCBPSO). N is
% the number of independent PSO runs. The output is returned in the struct O. 
% 
% The fields of I are:
% 'dataY': The data vector (a uniformly sampled time series).
% 'dataX': The time stamps of the data samples.
% 'dataXSq': dataX.^2
% 'dataXCb': dataX.^3
% 'psd': PSD values at positive DFT frequencies (new field for colored noise)
% 'sampFreq': Sampling frequency (new field for colored noise)
% 'rmin', 'rmax': The minimum and maximum values of the three parameters
%                 a1, a2, a3 in the candidate signal:
%                 a1*dataX+a2*dataXSq+a3*dataXCb
%
% The fields of O are:
% 'allRunsOutput': An N element struct array containing results from each PSO
%                  run. The fields of this struct are:
%                  'fitVal': The fitness value.
%                  'qcCoefs': The coefficients [a1, a2, a3].
%                  'estSig': The estimated signal.
%                  'totalFuncEvals': The total number of fitness evaluations.
% 'bestRun': The best run.
% 'bestFitness': best fitness from the best run.
% 'bestSig' : The signal estimated in the best run.
% 'bestQcCoefs' : [a1, a2, a3] found in the best run.

%Soumya D. Mohanty, May 2018


nSamples = length(inParams.dataX);

% Now it calls glrtqcsig4pso:
fHandle = @(x) glrtqcsig4pso(x,inParams);

nDim = 3;
outStruct = struct('bestLocation',[],...
                   'bestFitness', [],...
                   'totalFuncEvals',[]);
                    
outResults = struct('allRunsOutput',struct('fitVal', [],...
                                           'qcCoefs',zeros(1,3),...
                                           'estSig',zeros(1,nSamples),...
                                           'totalFuncEvals',[]),...
                    'bestRun',[],...
                    'bestFitness',[],...
                    'bestSig', zeros(1,nSamples),...
                    'bestQcCoefs',zeros(1,3));

%Allocate storage for outputs: results from all runs are stored
for lpruns = 1:nRuns
    outStruct(lpruns) = outStruct(1);
    outResults.allRunsOutput(lpruns) = outResults.allRunsOutput(1);
end
%Independent runs of PSO in parallel. 
parfor lpruns = 1:nRuns
    %Reset random number generator for each worker
    rng(lpruns);
    outStruct(lpruns)=crcbpso(fHandle,nDim,psoParams);
end

%Prepare output
fitVal = zeros(1,nRuns);
for lpruns = 1:nRuns   
    fitVal(lpruns) = outStruct(lpruns).bestFitness;
    outResults.allRunsOutput(lpruns).fitVal = fitVal(lpruns);
    [~,qcCoefs] = fHandle(outStruct(lpruns).bestLocation);
    outResults.allRunsOutput(lpruns).qcCoefs = qcCoefs;
    estSig = crcbgenqcsig(inParams.dataX,1,qcCoefs);
    % Normalize estSig again to have norm 1 according to the inner product for colored noise
    estSig = normsig4psd(estSig,inParams.sampFreq,inParams.psd,1);
    % Estimated amplitude A = <y, q(Theta)> with the colored noise inner product
    estAmp = innerprodpsd(inParams.dataY,estSig,inParams.sampFreq,inParams.psd);
    estSig = estAmp*estSig;
    outResults.allRunsOutput(lpruns).estSig = estSig;
    outResults.allRunsOutput(lpruns).totalFuncEvals = outStruct(lpruns).totalFuncEvals;
end
%Find the best run
[~,bestRun] = min(fitVal(:));
outResults.bestRun = bestRun;
outResults.bestFitness = outResults.allRunsOutput(bestRun).fitVal;
outResults.bestSig = outResults.allRunsOutput(bestRun).estSig;
outResults.bestQcCoefs = outResults.allRunsOutput(bestRun).qcCoefs;

