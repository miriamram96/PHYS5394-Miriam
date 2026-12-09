% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_2

% Modified from:
% SDMBIGDAT19/CODES/MatlabCodes/crcbqcfitfunc.m

% Parts taken from:
% PHYS5394-Miriam/Lab3_1/Set 3/glrtqcsig.m

% Uses (in helpers/):
% DATASCIENCE_COURSE/DETEST/normsig4psd.m
% DATASCIENCE_COURSE/DETEST/innerprodpsd.m


function [fitVal,varargout] = glrtqcsig4pso(xVec,params)
%Fitness function for the quadratic chirp in colored Gaussian noise
%F = GLRTQCSIG4PSO(X,P)

% Compute the fitness function (log-likelihood ratio for colored noise maximized over the
% amplitude parameter) for data containing the quadratic chirp signal 
% at the parameter values in X.

%rows: points
%columns: coordinates of a point
[nVecs,~]=size(xVec);

%storage for fitness values
fitVal = zeros(nVecs,1);

%Check for out of bound coordinates and flag them
validPts = crcbchkstdsrchrng(xVec);
%Set fitness for invalid points to infty
fitVal(~validPts)=inf;
xVec(validPts,:) = s2rv(xVec(validPts,:),params);

for lpc = 1:nVecs
    if validPts(lpc)
    % Only the body of this block should be replaced for different fitness
    % functions
        x = xVec(lpc,:);
        fitVal(lpc) = ssrqc(x, params);
    end
end

%Return real coordinates if requested
if nargout > 1
    varargout{1}=xVec;
end

%Minus the log-likelihood ratio (GLRT) for colored noise, maximized over the amplitude parameter
function ssrVal = ssrqc(x,params)

%Generate normalized quadratic chirp
phaseVec = x(1)*params.dataX + x(2)*params.dataXSq + x(3)*params.dataXCb;
qc = sin(2*pi*phaseVec);

% Normalization for the given PSD instead of the WGN one
qc = normsig4psd(qc,params.sampFreq,params.psd,1);

% Compute fitness
% Inner product for the given PSD instead of the WGN one (as in glrtqcsig.m)
ssrVal = -innerprodpsd(params.dataY,qc,params.sampFreq,params.psd)^2;
