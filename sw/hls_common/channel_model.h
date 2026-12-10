#ifndef CHANNEL_MODEL_H
#define CHANNEL_MODEL_H
// ============================================================================
//  Board-to-board analog channel model (testbench only, plain C++).
//
//  Board A DAC (Fs_tx) -> balun/AC-coupling -> cable -> balun/AC-coupling ->
//  Board B ADC (Fs_rx = Fs_tx * (1 + ppm)), with gain, polarity, delay, noise
//  and 16-bit quantization.
//
//  The two boards have independent reference clocks, so the RX samples the
//  waveform at slightly different instants and rate than the TX produced it.
//  That is modelled with a windowed-sinc fractional resampler.
// ============================================================================
#include <cmath>
#include <cstdint>
#include <cstdio>
#include <cstdlib>
#include <memory>
#include <random>
#include <vector>

// M_PI is not standard C++ (MinGW in strict mode lacks it).
static const double CH_PI = 3.14159265358979323846;

struct ChannelCfg {
    const char *name;
    double hpf_hz;     // AC-coupling corner per balun (0 = DC-coupled)
    int    hpf_stages; // number of first-order high-pass stages (TX + RX side)
    double ppm;        // RX clock offset vs TX clock (+ = RX faster)
    double gain;       // linear amplitude gain through the path
    double snr_db;     // signal peak / noise RMS in dB (>= 200 = no noise)
    bool   invert;     // cable/balun swaps polarity
    double delay;      // extra delay in TX samples (fractional)
    bool   expect_ok;  // scenario must decode with zero errors
    // Free-space optical link: atmospheric turbulence scales the received
    // optical power by h(t), lognormal with mean fade_mean and normalized
    // variance fade_nvar = var(h)/mean(h)^2 (scintillation index), time
    // correlation fade_tau seconds (~10 ms typical, set by the cross wind).
    // The photocurrent, and so the subcarrier amplitude, follows h; the
    // receiver noise does not, so the electrical SNR goes with h^2.
    double fade_nvar = 0.0;    // 0 = no turbulence; 0.5 = intermediate
    double fade_tau  = 0.01;
    double fade_mean = 1.0;
    // Optional: play back a precomputed h(t) instead (float32, one sample
    // every fade_dt seconds), e.g. from Jaime's logn_corr_samples.  Starts at
    // fraction fade_offset of the file so the two directions differ; wraps.
    const char *fade_file = nullptr;
    double fade_dt = 10e-6;
    double fade_offset = 0.0;
};

// Lognormal fading with exponential time correlation:
//   h = exp(mu + s*X),  s^2 = ln(1 + nvar),  mu = ln(mean) - s^2/2,
//   X = unit Gaussian AR(1), corr(X(t), X(t+d)) = exp(-d/tau).
// Gives E[h] = mean and var(h)/E[h]^2 = nvar exactly.
class LognormalFading {
public:
    LognormalFading(double mean, double nvar, double tau, double fs, uint32_t seed)
        : rng(seed), gauss(0.0, 1.0), tau_s(tau * fs) {
        s = std::sqrt(std::log(1.0 + nvar));
        mu = std::log(mean) - 0.5 * s * s;
        x = gauss(rng);                       // start in the stationary state
        h = std::exp(mu + s * x);
    }
    // Advance by n samples (any n: exact AR(1) step).
    double advance(double n) {
        double r = std::exp(-n / tau_s);
        x = r * x + std::sqrt(1.0 - r * r) * gauss(rng);
        h = std::exp(mu + s * x);
        return h;
    }
    double value() const { return h; }
private:
    std::mt19937 rng;
    std::normal_distribution<double> gauss;
    double tau_s, s, mu, x, h;
};

// h(t) read from a file of float32 samples spaced dt, linearly interpolated.
class FileFading {
public:
    FileFading(const char *path, double dt, double offset, double fs) : step(1.0 / (fs * dt)) {
        FILE *f = fopen(path, "rb");
        if (!f) { fprintf(stderr, "cannot open fade file %s\n", path); exit(2); }
        fseek(f, 0, SEEK_END); long n = ftell(f) / 4; fseek(f, 0, SEEK_SET);
        h.resize(n); if (fread(h.data(), 4, n, f) != (size_t)n) { fprintf(stderr, "short read %s\n", path); exit(2); }
        fclose(f);
        pos = offset * n;
    }
    double advance(double n) {            // n = RX samples elapsed
        pos += n * step;
        while (pos >= h.size() - 1) pos -= h.size() - 1;
        size_t i = (size_t)pos; double fr = pos - i;
        cur = h[i] + fr * (h[i + 1] - h[i]);
        return cur;
    }
private:
    std::vector<float> h; double step, pos = 0, cur = 1;
};

class Channel {
public:
    static constexpr double FS = 153.6e6;
    static constexpr int    TAPS = 32;     // sinc interpolator length (even)
    static constexpr long   RING = 1024;   // TX history kept (power of two)
    static constexpr int    PHASES = 2048; // interpolator table resolution
                                           // (timing error < 1/4096 sample)

    // RX samples produced by one push(): 0, 1 or 2 (range-for friendly).
    struct Out {
        int16_t v[4];
        int n = 0;
        const int16_t *begin() const { return v; }
        const int16_t *end() const { return v + n; }
    };

    explicit Channel(const ChannelCfg &c, uint32_t seed = 1)
        : cfg(c), rng(seed), gauss(0.0, 1.0) {
        double rc = (cfg.hpf_hz > 0) ? 1.0 / (2.0 * CH_PI * cfg.hpf_hz) : 0.0;
        double dt = 1.0 / FS;
        a_hpf = (cfg.hpf_hz > 0) ? rc / (rc + dt) : 1.0;
        hx.assign(cfg.hpf_stages > 0 ? cfg.hpf_stages : 1, 0.0);
        hy.assign(hx.size(), 0.0);
        step = 1.0 / (1.0 + cfg.ppm * 1e-6);   // TX samples per RX sample
        t_next = TAPS + cfg.delay;             // TX-time of the next RX sample
        double amp = 16384.0 * cfg.gain;
        sigma = (cfg.snr_db >= 200) ? 0.0 : amp / std::pow(10.0, cfg.snr_db / 20.0);
        ring.assign(RING, 0.0);
        if (cfg.fade_file)
            ffading.reset(new FileFading(cfg.fade_file, cfg.fade_dt, cfg.fade_offset, FS));
        else if (cfg.fade_nvar > 0)
            fading.reset(new LognormalFading(cfg.fade_mean, cfg.fade_nvar, cfg.fade_tau, FS, seed * 7919u + 17u));
        // Blackman-windowed sinc, tabulated per fractional phase
        wtab.resize((size_t)(PHASES + 1) * TAPS);
        for (int ph = 0; ph <= PHASES; ph++) {
            double frac = (double)ph / PHASES;
            for (int j = 0; j < TAPS; j++) {
                double d = (double)(j - TAPS / 2 + 1) - frac;   // distance from t
                double sinc = (std::fabs(d) < 1e-12) ? 1.0 : std::sin(CH_PI * d) / (CH_PI * d);
                double w = 0.42 + 0.5 * std::cos(CH_PI * d / (TAPS / 2)) +
                           0.08 * std::cos(2 * CH_PI * d / (TAPS / 2));
                wtab[(size_t)ph * TAPS + j] = sinc * w;
            }
        }
    }

    // Push one TX sample; returns the RX samples (0, 1 or 2) now available.
    Out push(int16_t tx) {
        double x = (double)tx * cfg.gain * (cfg.invert ? -1.0 : 1.0);
        if (ffading) {
            if ((n_in & 63) == 0) fade_now = ffading->advance(64);
            x *= fade_now;
        } else if (fading) {              // turbulence: update every 64 samples (0.4 us)
            if ((n_in & 63) == 0) fade_now = fading->advance(64);
            x *= fade_now;
        }
        if (cfg.hpf_hz > 0) {
            for (size_t s = 0; s < hx.size(); s++) {   // y = a*(y' + x - x')
                double y = a_hpf * (hy[s] + x - hx[s]);
                hx[s] = x; hy[s] = y; x = y;
            }
        }
        ring[n_in & (RING - 1)] = x;
        n_in++;
        Out out;
        // An RX sample at TX-time t needs TX samples up to t + TAPS/2.
        while (t_next + TAPS / 2 < (double)n_in && out.n < 4) {
            double v = interp(t_next);
            if (sigma > 0.0) v += sigma * gauss(rng);
            long q = lround(v);
            if (q > 32767) q = 32767;
            if (q < -32768) q = -32768;
            out.v[out.n++] = (int16_t)q;
            t_next += step;
        }
        return out;
    }

    // The link was idle (no samples simulated) for n TX samples: let the
    // turbulence move on anyway.
    void idle(double n) { if (fading && n > 0) fade_now = fading->advance(n); }
    double fade() const { return fading ? fade_now : 1.0; }

private:
    double interp(double t) {
        long base = (n_in > RING) ? n_in - RING : 0;   // oldest TX index kept
        long i0 = (long)std::floor(t);
        double frac = t - (double)i0;
        const double *w = &wtab[(size_t)std::lround(frac * PHASES) * TAPS];
        double acc = 0.0;
        for (int j = 0; j < TAPS; j++) {
            long idx = i0 + j - TAPS / 2 + 1;
            if (idx < base || idx >= n_in) continue;
            acc += ring[idx & (RING - 1)] * w[j];
        }
        return acc;
    }

    ChannelCfg cfg;
    std::mt19937 rng;
    std::normal_distribution<double> gauss;
    double a_hpf, step, t_next, sigma;
    std::vector<double> hx, hy, wtab, ring;
    std::unique_ptr<LognormalFading> fading;
    std::unique_ptr<FileFading> ffading;
    double fade_now = 1.0;
    long n_in = 0;
};

#endif // CHANNEL_MODEL_H
