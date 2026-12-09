#ifndef CONTROL_H
#define CONTROL_H
/* ---------------------------------------------------------------------------
 * Research control panel: settings, counters, bit-error test, power log.
 *
 * Platform-independent C (no lwIP, no Xilinx headers). The same code runs
 *   - in the board firmware: registers = AXI-Lite of the modem cores
 *     (control_hw.c), transports = serial console, UDP 9003, HTTP 80;
 *   - in the PC link simulator (sw/sim/virtual_link.cpp): registers = the
 *     HLS C++ cores' arguments, transports = UDP and HTTP on local ports.
 *
 * Every interface goes through ctl_exec() (text commands) or ctl_http()
 * (web page + JSON API), so the serial console, scripts and the browser
 * always see the same settings and numbers.
 *
 * Integer-only (no printf of floats): the page and scripts compute ratios.
 * ------------------------------------------------------------------------- */
#include <stdint.h>
#include <stddef.h>

#ifdef __cplusplus
extern "C" {
#endif

/* ---- register identifiers (one per AXI-Lite register of the cores) ---- */
enum {
    /* modulator */
    R_MOD_OSR, R_MOD_TX_AMP, R_MOD_WHITEN, R_MOD_TEST_MODE, R_MOD_TEST_LEN,
    R_MOD_TEST_GAP, R_MOD_TX_FRAMES,
    /* demodulator settings */
    R_DEM_OSR, R_DEM_SQUELCH, R_DEM_PEAK_SHIFT, R_DEM_LF_HUNT, R_DEM_LF_FRAME,
    R_DEM_MID_RUN, R_DEM_SYNC_TOL, R_DEM_WHITEN, R_DEM_TEST_MODE, R_DEM_ENV_SHIFT,
    /* demodulator counters / telemetry */
    R_DEM_SYNC_HITS, R_DEM_FRAMES_OUT, R_DEM_HDR_REJECTS, R_DEM_VIOL_COUNT,
    R_DEM_TEST_FRAMES, R_DEM_TEST_LOST, R_DEM_TEST_BITS, R_DEM_TEST_ERRS,
    R_DEM_ENV_ON_SUM, R_DEM_ENV_ON_CNT, R_DEM_ENV_PEAK,
    R_COUNT
};

/* ---- what the platform provides ---- */
typedef struct {
    void     (*reg_write)(void *user, int reg, uint32_t value);
    uint32_t (*reg_read)(void *user, int reg);
    uint64_t (*now_us)(void *user);
    /* UDP bridge counters: tx, tx_dropped, rx, rx_dropped, rx_crc_errors */
    void     (*bridge_counters)(void *user, uint32_t out[5]);
    /* optional: read a hardware register (NULL = not available); returns 0 if refused */
    int      (*peek)(void *user, uint32_t addr, uint32_t *value);
    int      (*poke)(void *user, uint32_t addr, uint32_t value);
    void     *user;
    int      board_id;
    const char *platform;          /* "board" or "simulator" */
} ctl_backend_t;

/* ---- power log (received-power telemetry sampled at log_hz) ---- */
typedef struct {
    uint32_t t_ms;                 /* since the log was started */
    uint16_t power;                /* mean "carrier on" envelope, ADC counts */
    uint16_t peak;                 /* receiver peak-hold, ADC counts */
} ctl_log_entry_t;

#ifndef CTL_LOG_LEN
#define CTL_LOG_LEN 262144         /* 2 MB: 4.4 min at 1 kHz */
#endif

typedef struct {
    ctl_backend_t be;
    int32_t  val[32];              /* current value of each setting (index = setting) */
    uint32_t base[R_COUNT];        /* counter values at the last "reset" */
    uint32_t base_bridge[5];
    /* log */
    ctl_log_entry_t *log;          /* CTL_LOG_LEN entries, provided by the platform */
    uint32_t log_n, log_head;      /* entries stored, next write position */
    int      log_running;
    uint64_t log_t0_us, log_next_us;
    uint32_t last_sum, last_cnt;   /* last telemetry window seen */
} ctl_t;

/* Output buffer that the command/HTTP functions append to. */
typedef struct { char *buf; size_t len, cap; } ctl_out_t;

void ctl_init(ctl_t *c, const ctl_backend_t *be, ctl_log_entry_t *log_storage);
/* Apply all settings to the registers (call after init and after "defaults"). */
void ctl_apply_all(ctl_t *c);
/* Call often from the main loop: samples the power log. */
void ctl_poll(ctl_t *c);
/* One text command, e.g. "set osr 8", "status", "help". Output appended to o. */
void ctl_exec(ctl_t *c, const char *line, ctl_out_t *o);
/* Status as one JSON object. */
void ctl_json_status(ctl_t *c, ctl_out_t *o);

/* HTTP: handle "GET <path>". Returns the HTTP status (200/404/400) and sets
 * *ctype. For /api/log.csv the body is produced in pieces with
 * ctl_log_csv_chunk() instead (ctl_http returns 200 and sets *stream = 1). */
int  ctl_http(ctl_t *c, const char *path, ctl_out_t *o, const char **ctype, int *stream);
/* Next piece of the CSV log; *pos starts at 0. Returns bytes written, 0 at end. */
size_t ctl_log_csv_chunk(ctl_t *c, uint32_t *pos, char *buf, size_t max);

/* Helpers for transports */
void ctl_printf(ctl_out_t *o, const char *fmt, ...);

#ifdef __cplusplus
}
#endif
#endif /* CONTROL_H */
