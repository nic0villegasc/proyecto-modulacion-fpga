"""Line-for-line numpy port of Jaime Anguita's logn_corr_samples.m (JA 2011,
mod. 2019/10, 2025/05, 2025/08): correlated lognormal deviates by filtering
Gaussian noise in the frequency domain with a Lorentzian prescribed
autocorrelation.  Kept exactly as written, including its formulas.

    python logn_corr_samples.py --nvar 0.5 --tau 0.005 --T 60 --out fade.f32

Writes float32 h(t) at --eps (default 10 us), for virtual_link --fade-file.
Differences from MATLAB: interp() (FIR upsampling) is done linearly, and
ifft(...,'symmetric') as irfft of the first half (same definition).
"""
import argparse, json, sys
import numpy as np


def logn_corr_samples(lognmean, lognnvar, corr_time, T, eps, rng):
    nvar = lognnvar / lognmean**2
    mu = np.log(lognmean**2 / np.sqrt(nvar + lognmean**2))
    sigma = np.sqrt(np.log(nvar + 1))
    p = sigma**2
    tau = np.arange(-0.5, 0.5 - eps / 2, eps)          # [-0.5:eps:0.5-eps]
    lam = corr_time
    s = lam**2 / (lam**2 + tau**2)                      # Lorentzian, no cusp
    M = len(s)
    r = np.log(s * (p**2 - 1) + 1) / (2 * np.log(p))    # as in the .m file
    H = np.abs(np.fft.fft(np.fft.fftshift(r)))          # sqrt(Szz) = |fft|
    Tn = int(T)
    H = np.interp(np.arange(M * Tn) / Tn, np.arange(M), H)   # interp(H,T)
    N = len(H)
    gn = rng.standard_normal(N)
    Wt = (tau.max() - tau.min()) * Tn
    FT = np.fft.fft(gn) * (2 / Wt) * H
    z = np.fft.irfft(FT[: N // 2 + 1], n=N)             # ifft(.., 'symmetric')
    zn = sigma * z / np.std(z, ddof=1)
    zn = zn - zn.mean() + mu
    y = np.exp(zn)
    return y, mu, sigma, s, tau


def autocorr(y, lags):
    x = y - y.mean(); v = np.dot(x, x)
    return [float(np.dot(x[: len(x) - k], x[k:]) / v) for k in lags]


if __name__ == "__main__":
    ap = argparse.ArgumentParser()
    ap.add_argument("--mean", type=float, default=1.0)
    ap.add_argument("--nvar", type=float, default=0.5)
    ap.add_argument("--tau", type=float, default=0.005)
    ap.add_argument("--T", type=int, default=60)
    ap.add_argument("--eps", type=float, default=10e-6)
    ap.add_argument("--seed", type=int, default=1)
    ap.add_argument("--out")
    a = ap.parse_args()
    y, mu, sigma, s, tau = logn_corr_samples(a.mean, a.nvar, a.tau, a.T, a.eps, np.random.default_rng(a.seed))
    lags_ms = [1, 2, 5, 10, 20, 30, 50]
    c = autocorr(y, [int(round(l * 1e-3 / a.eps)) for l in lags_ms])
    half = next((k * a.eps for k in range(1, int(0.2 / a.eps)) if autocorr(y, [k])[0] < 0.5), None) if False else None
    # 50 % correlation time, coarse search
    ks = np.unique(np.round(np.geomspace(1, 0.2 / a.eps, 400)).astype(int))
    cc = autocorr(y[: min(len(y), 2_000_000)], ks)
    t50 = next((k * a.eps for k, v in zip(ks, cc) if v < 0.5), None)
    st = {"mean": float(y.mean()), "nvar": float(y.var() / y.mean() ** 2), "mu": float(mu), "sigma": float(sigma),
          "corr": dict(zip([f"{l}ms" for l in lags_ms], [round(v, 3) for v in c])),
          "prescribed": {f"{l}ms": round(a.tau**2 / (a.tau**2 + (l * 1e-3) ** 2), 3) for l in lags_ms},
          "t50_ms": None if t50 is None else round(t50 * 1e3, 2), "frac_below_0.5": float((y < 0.5).mean()),
          "N": int(len(y)), "eps": a.eps, "tau": a.tau}
    print(json.dumps(st, indent=1))
    if a.out:
        y.astype(np.float32).tofile(a.out)
