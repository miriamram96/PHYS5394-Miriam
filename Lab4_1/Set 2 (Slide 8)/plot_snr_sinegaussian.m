% Name: Miriam Ramos Arevalo
% Date: December 2026
% Lab Topic 4_1

% Uses:
% Lab4_1/Set 1 (Slide 6)/sinegaussian_new.m

%% Function handle:
% sinegaussian_new is in the Set 1 folder
addpath('../Set 1 (Slide 6)');

%% Assign values to dataX and the parameter struct P
dataX = (0:1023)/1024;
P = struct('envelopeCenter_s',0.5, ...
           'envelopeWidth_s',0.1, ...
           'carrierFreq_Hz',15, ...
           'initialPhase_rad',0);

%% Function handle to sinegaussian_new
H = @(x) sinegaussian_new(dataX, x, P);

%% Use the function handle to plot the time series for SNR = 10, 12, 15
figure;
hold on;
plot(dataX,H(10));
plot(dataX,H(12));
plot(dataX,H(15));
hold off;
xlabel('Time (s)');
ylabel('Signal');
legend('SNR = 10','SNR = 12','SNR = 15');
title('Sine-Gaussian signal');
saveas(gcf,'sinegaussian_snr_10_12_15.png');
