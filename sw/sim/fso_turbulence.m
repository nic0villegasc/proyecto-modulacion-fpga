function [y, p] = fso_turbulence(N, fs, lognmean, lognnvar, tcorr, seed)
% FSO_TURBULENCE  Photodetector signal through atmospheric turbulence.
%   Reconstruction of the model described by Jaime (the original function
%   was lost): lognormal intensity, mean normalized to lognmean, normalized
%   variance lognnvar = var(y)/mean(y)^2, exponential time correlation tcorr.
%   The same model is used by the C++ link simulator
%   (sw/hls_common/channel_model.h, class LognormalFading).
%
%   [y, p] = fso_turbulence(N, fs, lognmean, lognnvar, tcorr, seed)
%     N        number of samples
%     fs       sample rate (Hz)
%     lognmean mean of y (typically 1.0)
%     lognnvar var(y)/mean(y)^2 (scintillation index; 0.5 = intermediate)
%     tcorr    correlation time (s) of the log-intensity, ~0.01 typical
%     seed     optional RNG seed
%   y          N x 1 intensity factor (multiplies the received optical power)
%   p          struct: requested and measured mean / nvar, sigma and mu of
%              ln(y), measured correlation at tcorr, fade probabilities
%
%   Example (intermediate turbulence, 10 ms):
%     [y, p] = fso_turbulence(2e5, 10e3, 1.0, 0.5, 0.01);
%     plot((0:numel(y)-1)/10e3, y); xlabel('s'); ylabel('h(t)')
if nargin >= 6, rng(seed); end
s2 = log(1 + lognnvar);              % variance of ln(y)
s  = sqrt(s2);
mu = log(lognmean) - s2/2;           % so that mean(y) = lognmean
r  = exp(-1/(fs*tcorr));             % AR(1) step for corr exp(-t/tcorr)
w  = randn(N, 1) * sqrt(1 - r^2);
w(1) = randn;                        % stationary start
x  = filter(1, [1 -r], w);           % unit-variance Gaussian, exp. correlated
y  = exp(mu + s*x);

p.lognmean_req  = lognmean;   p.lognnvar_req = lognnvar;
p.sigma_ln = s;               p.mu_ln = mu;
p.mean = mean(y);             p.nvar = var(y)/mean(y)^2;
k = max(1, round(tcorr*fs));
if N > k
    c = corrcoef(y(1:end-k), y(1+k:end));  p.corr_at_tcorr = c(1,2);
end
p.P_below_0p5 = mean(y < 0.5*lognmean);   % 3 dB optical fade
p.P_below_0p3 = mean(y < 0.3*lognmean);
p.P_below_0p1 = mean(y < 0.1*lognmean);   % 10 dB optical fade
end
