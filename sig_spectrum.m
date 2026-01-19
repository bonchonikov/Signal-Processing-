function [f,S] = sig_spectrum(TimeSeries, fs, window, unit)

%{
TimeSeries - time series to be transformed
Inputs:
fs - sampling frequency
window - windowing function to be applied
unit - spectrum in dB10, dB20 or magnitude
Outputs:
f - frequency vector
S - Spectrum of the time series

[1] https://web.mit.edu/xiphmont/Public/windows.pdf

%}

SingleSidedSpectrumGain = 2;
N = length(TimeSeries);
beta = 6;

switch(window)
    case 'Rectengular'
        w = ones(size(TimeSeries));
    case 'Hann'
        w = hann(N);
    case 'Hamming'
        w = hamming(N);  
    case 'Blackman'
        w = blackman(N);
    case 'Flattop'
        w = flattopwin(N);      
    case 'Kaiser'
        w = kaiser(N,beta); 
end

indatasize = size(TimeSeries);
windowsize = size(w);
if indatasize(1) ~= windowsize(1)
    w = w';
end

CoherentGain = mean(w);
Power = sum(w.^2);
CoherentSum = sum(w);
ENBW = N*Power/CoherentSum^2;     

df = ENBW*fs/N;
f = linspace(0,fs-fs/N,N);

spectrum = SingleSidedSpectrumGain*(1/CoherentGain)*abs(fft(w.*TimeSeries)/length(TimeSeries));

switch(unit)
    case 'magnitude'
        S = spectrum;
    case 'dB10'
        S = 10*log10(spectrum);
    case 'dB20'
        S = 20*log10(spectrum);
end

disp('-----------------------')
disp(['Window Function: ', window])
disp(['unit: ', unit])
disp(['Coherent Gain: ', num2str(CoherentGain)])
disp(['Equivalent Noise Bandwidth: ', num2str(ENBW)])
disp(['Frequency resolution: ', num2str(f(2)-f(1)), ' Hz'])
disp(['Bin effective bandwidth: ', num2str(df), ' Hz'])
disp('-----------------------')
end