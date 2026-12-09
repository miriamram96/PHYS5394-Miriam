function glrtVal = glrtqcsig(dataVec,timeVec,psdPosFreq,qcCoefs)
% GLRT (Generalized Likelihood Ratio Test) for a quadratic chirp
% when only the amplitude is unknown.

% Where in G = glrtqcsig(Y, X, Sn, C)
% Y: data vector.
% X: sample times.
% Sn: two-sided noise PSD at the positive DFT frequencies.
% C: chirp coefficients [a1, a2, a3].
% G: GLRT value for the given data.

% Miriam Ramos Arevalo
% Lab Topic 3_1 - Set 3 (slide 7)
% This was written following the "Compute GLRT" part of DETEST/GLRTcalc.m.
% Uses files crcbgenqcsig.m, normsig4psd.m and innerprodpsd.m, which are copied in this folder.

% Sampling frequency from the spacing of the time samples
sampFreq = 1/(timeVec(2)-timeVec(1));

% Generate the quadratic chirp. The amplitude does not matter because
% the signal is normalized in the next step.
sigVec = crcbgenqcsig(timeVec,1,qcCoefs);

% Normalize it to have unit norm
[templateVec,~] = normsig4psd(sigVec,sampFreq,psdPosFreq,1);

% Inner product of the data with the template
llr = innerprodpsd(dataVec,templateVec,sampFreq,psdPosFreq);

% GLRT is its square
glrtVal = llr^2;
