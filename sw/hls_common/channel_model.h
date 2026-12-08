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
    long n_in = 0;
};

#endif // CHANNEL_MODEL_H
