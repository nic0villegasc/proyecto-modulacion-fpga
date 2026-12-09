# Modem guide: changing the modulation, raising the bit rate, controlling the boards

Status: December 2026, branch `two-board-link`.
Measured = on the boards. Simulated = same C++ on a PC. Estimated = not yet tried.

---

## 0. The goal: a laser "highway" between two networks

Jaime's target is a link that plugs into an existing network the way a new HVDC line plugs
into the power grid. It is a high-capacity, point-to-point connection between two places, and
everything at each end keeps working as before. In telecom this is a **point-to-point
backhaul link** or **bridge**. Industry already builds this with radio
(the dish antennas on cell towers) and with light (commercial free-space optical terminals).

How such a link looks from the network:

```
 network A ──Ethernet──► [terminal A] ~~~~ laser ~~~~ [terminal B] ──Ethernet──► network B
                         (data: transparent bridge)   (data: transparent bridge)
 admin PC ──► management: web page, SSH, SNMP  (status, settings, alarms)
```

- **Transparent (layer 2):** every Ethernet frame that enters one end leaves the other end
  unchanged, including ARP and IP of any kind. The two sides behave as if joined by one
  long Ethernet cable. Nobody installs special software or sends to a special port.
- **Data plane in hardware, management in software.** Commercial radios and optical
  terminals forward traffic in dedicated hardware at line rate. The processor only runs the
  management side: settings, monitoring, alarms and firmware updates.
- **The link adapts to the weather.** Microwave backhaul uses adaptive coding and modulation (ACM): it
  steps down to a robust modulation in heavy rain and back up when clear, so the link
  degrades instead of dropping. For a laser link, turbulence plays the role of rain (our slide 9).

Where we are against that target:

| | Today (milestone 2) | Target |
|---|---|---|
| Interface to the network | UDP to port 9000 / from 9001 (apps must know about the board) | Transparent Ethernet bridge (plug and play) |
| Data path | ARM processor + lwIP + DMA | FPGA fabric (Ethernet MAC + modem), processor out of the data path |
| Rate | 4.8 Mbit/s (a dirt road) | hundreds of Mbit/s → Gbit/s (a highway) |
| Fades | packets lost in bursts | FEC + interleaving, adaptive modulation |
| Management | UART log, test scripts | web page + CLI + SNMP; settings stored on the board |

**With the hardware we have,** the processor's RJ45 Gigabit Ethernet carries both data and
management (in-band). That is enough well beyond today's 4.8 Mbit/s.

**Future option, not planned yet: QSFP28.** The 4x2 also has a QSFP28 cage on the FPGA fabric
(to confirm on our board revision). It could carry the data path at 10 Gbit/s or more, with the
RJ45 kept for management. Using it needs equipment we do not have at the other end of the cable:
- a PC network card with an SFP+ / QSFP28 port, or a switch with those ports;
- a direct-attach cable or optical modules;
- an Ethernet MAC core in the FPGA.

It makes sense once the radio link itself runs well above ~100 Mbit/s.

One honest note for the discussion: a pure "highway" product would normally use
off-the-shelf optical transceivers at Gbit/s NRZ. The RFSoC's value is the flexible signal
processing: trying modulations, FEC and adaptive schemes against turbulence. That is the
research contribution. So the plan (section 7) first makes the boards a **research platform**
that Jaime can reconfigure and measure from a browser. The "product" features come later.

---

## 1. Where the modulation lives

Everything that defines the waveform is in two C++ files plus one shared header:

| File | What it decides |
|---|---|
| `sw/hls_common/manchester_hls.h` | Line code (`LINE_MODE`), samples per half-bit (`OSR`), amplitude, frame format (preamble, sync word, length, max payload, whitening mask) |
| `sw/modulator/modulator.cpp` | Bytes in → DAC samples out, one sample per clock |
| `sw/demodulator/demodulator.cpp` | ADC samples in → bytes out: envelope detector, timing recovery, sync search, deframer |

The rest of the system does not care about the modulation:

- **Firmware** (`sw/app_component/src`): UDP ↔ DMA bridge plus CRC-32. It only sees bytes.
- **PC side:** plain UDP (ports 9000 / 9001 / 9002).
- **RF data converters (RFDC):** a fixed 153.6 MSPS sample stream. The modem cores receive one 16-bit sample per clock.

So a new modulation is a new pair of modulator/demodulator functions with the same two
streaming ports. Nothing else changes as long as the new modem keeps those ports:

```
DMA bytes ──► modulator ──► 16-bit samples @153.6 MSPS ──► DAC
ADC ──► 16-bit samples ──► demodulator ──► bytes + TLAST ──► DMA
```

Today all of these values are **compile-time constants**. The cores have no control
registers (`ap_ctrl_none`), so any change means rebuilding the hardware (section 2).
Section 5 is the plan to make the common parameters settable over Ethernet.

---

## 2. Flow to try a new modulation (today)

```
 1 edit C++          manchester_hls.h / modulator.cpp / demodulator.cpp
        │
 2 test on the PC    tb_link (sample-level, channel model)        minutes
        │            virtual_link + two_site.py --sim (UDP, video)
        │
 3 package the cores Vitis HLS: csim → synth → export IP          ~5 min each (estimated)
        │
 4 rebuild hardware  vivado -mode batch -source hw/rebuild_bitstream.tcl
        │            → design_1_wrapper.xsa, timing report          ~10–20 min (estimated)
        │
 5 rebuild firmware  Vitis: platform from new .xsa, app, BOOT.BIN   ~5 min (estimated)
        │
 6 load both boards  two_site.py sdcard / program (JTAG)            ~2 min
        │
 7 measure           two_site.py link, then video                   ~5 min
```

Steps 1–2 run on any PC, with no boards needed. Most of the exploration happens there:

- `tb_link` reports byte errors per scenario and an SNR sweep (`tb_link sweep`).
- `virtual_link` runs the exact same C++ inside the full UDP and video test, with cable, noise and turbulence channels.

**Rules that keep a new modem a drop-in replacement:**

1. Keep the two stream ports: 8-bit bytes with TLAST in, 16-bit samples out, one sample per clock.
2. The demodulator must always close a frame with TLAST, even a corrupted one.
   Otherwise the DMA glues two frames together.
3. Keep `MAX_PAYLOAD` = 1460 unless the firmware DMA buffer size changes too.
4. Initiation interval 1 at 153.6 MHz: check the HLS timing report, not only the C simulation.
5. Keep the frame (preamble / sync / length) unless the new scheme needs a different one.
   The receiver's frame-sync code can be reused.

---

## 3. Modulation options for an intensity-modulated laser (IM/DD)

A laser link with a photodiode can only send light intensity, which is always ≥ 0. So the options are
the intensity-modulation family:

| Scheme | Bits per symbol | Bandwidth for R bit/s | Power efficiency | Clock in signal | Comment |
|---|---|---|---|---|---|
| **Manchester OOK** (now) | 1 per 2 slots | ≈ 2R | baseline | yes, every bit | Robust and simple. Half the bandwidth goes on the clock. |
| BPPM (2-PPM) | 1 per 2 slots | ≈ 2R | same | yes | Same waveform as Manchester: "pulse in slot 1 or 2". |
| NRZ-OOK + scrambler or 8b/10b | 1 (1.25 with 8b/10b) | ≈ R | baseline | needs transitions | **2× (or 1.6×) the bit rate of Manchester in the same bandwidth.** Needs a slightly better timing loop. |
| L-PPM (4, 8, 16) | log2(L) per L slots | ≈ L·R / log2(L) | better (fewer photons per bit) | yes | Good for weak or long links. Uses *more* bandwidth. |
| PAM-4 | 2 | ≈ R/2 | worse (≈ 4.8 dB optical) | needs care | Doubles the rate again, but needs a linear laser/detector and more SNR. Turbulence fades hit it harder. |
| DCO-OFDM | many | ≈ R / (bits per carrier) | worse (DC bias) | pilots | Most flexible. Much bigger FPGA design (FFT). A later project. |

Our case (RFSoC, short bench link, video at ~3 Mbit/s):

- **Same rate, more robustness to fades:** keep Manchester. Add interleaving plus
  forward error correction (FEC) across packets. Turbulence removes whole packets in bursts, and FEC can
  rebuild them.
- **Simplest step up in rate:** NRZ-OOK with a scrambler (2× in the same bandwidth).
  The frame format, envelope detector and slicer stay the same. The timing loop must cope with
  runs without transitions; the scrambler keeps those short.
- **Power-limited (weak laser, longer distance):** 4-PPM or 8-PPM.
- **Most bits per hertz:** PAM-4, after checking that the laser/detector chain is linear.

---

## 4. How to raise the bit rate

Today: bit rate = Fs / (2 · OSR) = 153.6 MHz / 32 = **4.8 Mbit/s** (design value).
A full 1460-byte packet takes 2.5 ms on the air.

| Step | Change | Bit rate | Effort | Limits |
|---|---|---|---|---|
| A | `OSR` 16 → 8 | 9.6 Mbit/s | one constant + rebuild | OOK needs OSR to be a multiple of 4 (whole carrier cycles per half-bit). Fewer samples per half-bit means a less precise timing loop. Simulate first. |
| B | `OSR` 8 → 4 | 19.2 Mbit/s | same | Only one carrier cycle per half-bit: the envelope detector gets marginal. |
| C | Manchester → NRZ + scrambler | ×2 at any OSR | new mod/demod | See section 3. |
| D | Several samples per clock (e.g. 4 or 8 per beat), with the RFDC at 614.4 or 1228.8 MSPS | ×4 to ×8 | parallel modem core + RFDC settings | Needs a parallel demodulator (8 samples per clock). |
| E | PAM-4 | ×2 | new mod/demod | SNR, linearity, fades. |

Where the bottlenecks move as the rate goes up (estimated, not measured):

- **Optics:** PDAPC5 detector DC–150 MHz; the LDM9T bias-T is fine up to 1 GHz. So the
  optics allow on the order of 100+ Mbit/s with NRZ-OOK.
- **Board inputs:** the 4x2 balun is rated 10 MHz – 10 GHz, so the signal must stay above 10 MHz.
  That's why the carrier sits at 38.4 MHz. At higher rates, move the carrier up
  (for example to Fs/4 at a higher Fs).
- **Firmware:** lwIP on bare metal and a software CRC-32 per frame. Fine at tens of
  Mbit/s. To be measured before going above ~50 Mbit/s; the CRC could move into the FPGA.
- **Video:** the stream needs ~3 Mbit/s, so 4.8 Mbit/s leaves little headroom. Doubling the
  rate also halves each packet's air time, so a fade hits fewer packets.

A reasonable path: **A** (9.6 Mbit/s, one constant) → **C** (19.2 Mbit/s) → **D** when the optics justify it.

---

## 5. Management: the "router page" and what the industry uses

The intuition is right: a link like this is configured the way a home router is, through a
page in the browser. The industry standard for backhaul radios and optical terminals is a
set of interfaces over one shared settings model:

| Interface | What it is for | Who uses it |
|---|---|---|
| **Web page** (HTTPS) | see link status, change settings, upgrade firmware | a person, during setup and alignment |
| **CLI** over SSH, and the same CLI on the **serial console** (USB) | the same settings as text commands; the serial console is the recovery path when the network settings are wrong | engineers, scripts |
| **SNMP** (and, in newer gear, NETCONF/YANG or a REST API) | the operator's network monitoring polls status and counters, and receives alarms (link down, low signal) | the network operations centre |

What such a page usually shows and sets:

- **Status:** link up/down, received signal level (for us: optical power at the detector),
  SNR, bit-error and frame-error counters, current modulation and rate, uptime, temperature.
- **Settings:** modulation and rate (or "adaptive"), TX power / laser current, FEC on/off,
  IP address of the management port, VLANs.
- **Alignment aid:** a live received-power reading (often also a beep or LED) used while pointing
  the two ends at each other. This is very relevant for a laser.
- **Maintenance:** firmware upgrade with a backup image to fall back to, configuration
  save/restore, logs.

**Management in-band or out-of-band.** In-band: the management traffic rides the link itself
(usually on its own VLAN), so you can manage the far end through the link. Out-of-band: a separate
management port. Most products support both. On the 4x2 that could be the RJ45 port (management)
plus the QSFP (data).

### Plan for our boards

The common core is **one settings model** (a list of named parameters and counters) inside the
firmware, which drives the modem's registers. Every interface is a thin layer over it:

```
             ┌─ web page (lwIP HTTP server, on the processor)
 settings ◄──┼─ CLI on the USB serial console (fallback, always works)
 + counters  ├─ JSON over UDP/HTTP (what two_site.py uses for automated tests)
     │       └─ SNMP agent (later, only if the link joins a managed network)
     ▼
 AXI-Lite registers in the modem cores (bit rate, squelch, threshold, mode, counters)
```

1. **Registers in the modem cores.** Turn today's constants into AXI-Lite registers
   (`#pragma HLS INTERFACE s_axilite`):
   - bit rate (OSR)
   - squelch
   - threshold
   - timing-loop gains
   - TX amplitude
   - mode select
   - counters

   This needs one hardware rebuild; after that the settings change at runtime.
2. **Several modulations in one bitstream** behind a `mode` selector. Choosing one becomes
   a setting on the page, not a rebuild (we use 2.8 % of the LUTs). This is also the base for adaptive modulation.
3. **Serial-console CLI and JSON control** first: small, and they make every test record its
   settings. `two_site.py` gets a `config` step.
4. **Web page** on the same settings, with an alignment view (live received power).
   *(Items 1–4 are the "now" plan in section 7; items 5–6 are future steps.)*
5. **Firmware and bitstream updates over the network**, with a fallback image on the SD card.
   The processor can load a new bitstream into the FPGA by itself (XFpga / PCAP).
6. **SNMP**, if and when the link joins a network that is monitored.

### What changes for the data path (to become a "highway")

1. **Transparent bridge at today's speed (firmware only):** forward raw Ethernet frames (any
   type) instead of UDP to port 9000. Raise the frame limit from 1460 to at least 1522 bytes
   (a full Ethernet frame with VLAN tag). PCs then need no special app, only a cable.
2. **Speed:** section 4 (OSR, NRZ, several samples per clock).
3. **Fade resilience:** FEC with interleaving across packets, then adaptive modulation.
4. **Data path into the fabric:** Ethernet MAC on the QSFP and modem in the FPGA, with the processor out of
   the data path. This is what makes Gbit/s possible; lwIP on the processor tops out well below that (estimated).

---

## 6. Fix made while writing this: receiver timing "hang-up"

**Symptom (simulated):**
- With almost no noise (≥ 35 dB SNR), about 1 % of A→B frames were corrupted from their first few bytes to the end.
- B→A, and all lower-SNR cases, were clean.

**Cause:**
- The demodulator's timing loop (bang-bang DPLL) has a second balance point, with the
  edges in the middle of a half-bit.
- Rising and falling edges one sample apart (counter values 7 and 8) vote in opposite
  directions and cancel, so the loop stays half a half-bit off.
- Noise breaks the tie, which is why it only showed up on clean signals. Which frames hit it depends
  on the clock phase at frame start, so it showed up with one clock-offset sign (+50 ppm) and not the other.

**Fix:**
- In `demodulator.cpp`, while hunting for a frame, 4 edges in a row in the middle zone snap the counter to the edge.
- Noise gives scattered mid-zone edges, so it does not trigger the snap.
- Inside a frame the original loop runs unchanged.

**Verified (simulated):**
- `tb_link` passes all scenarios.
- The SNR sweep matches the old receiver exactly (first errors at 12 dB).
- 400 full-size frames each way at 25, 35, 45 dB and noiseless: 0 errors.

**Still to do:** rebuild the bitstream (section 2, steps 3–6). The boards currently run the old receiver.

---

## 7. Roadmap

The near-term goal is a **research platform**. Jaime and his students should be able to try
any laser setup, modulation setting or experiment from a browser, and get clean measurements
out, without rebuilding the FPGA for every change. Product-grade features come later.

### Now

**Phase 0: finish milestone 2** (blocked until the Windows PC is back online)
- Rebuild the boards with the receiver fix (section 6). A script is staged.
- Run the cable test and fill in the deck's placeholders.
- *Done when:* video runs both ways over the real cable, with measured packet loss.

**Phase 1: research control panel** (~3–5 weeks, estimated)

*Settings, changed at runtime:*
- modulation mode
- bit rate (samples per half-bit)
- TX amplitude (sets the laser modulation depth)
- detector threshold and squelch
- timing-loop gains
- whitening on/off

*Measurements:*
- frames sent and received
- CRC errors
- sync hits
- Manchester violations
- received signal level

*Built-in bit-error test:*
- each board sends a known pseudo-random pattern and the other end counts bit errors;
- it needs no PC traffic, which is the standard way to characterise a link.

*Signal capture:*
- a burst of raw ADC samples (a fraction of a second at full rate), saved to a file;
- a long log of the received envelope (for example at 10 kHz for minutes).

This lets Jaime measure real turbulence on the bench (mean, nvar, correlation time) and
compare it with his lognormal model, using the same statistics as `fso_turbulence.m`.

*Experiment log:*
- every setting change and measurement is time-stamped and exportable as CSV / JSON.

*Room for new modulations:*
- the mode selector has free slots;
- a new modem is added with the flow in section 2 and then chosen from the page.

*Interfaces, all over one shared set of settings:*
- web page (status, settings, live signal level, capture download);
- text commands on the USB serial console (fallback);
- JSON for scripts (`two_site.py config`, Python/MATLAB).

*Cost:* one hardware rebuild, for the registers and the capture path. After that, most
experiments need no rebuild.

*Done when:* from a browser, change the bit rate and the TX amplitude on both boards, run a
bit-error test, download a capture, and get the same numbers from a script.

### Future steps (product-grade)
- **Plug-in Ethernet link:** forward any Ethernet frame, so any PC or switch connects with no special software.
- **Higher speed:** shorter half-bits, NRZ with a scrambler, several samples per clock (section 4).
- **Fade protection:** error correction across packets, then adaptive modulation.
- **Network management:** SNMP and firmware updates over the network.
- **QSFP28 data path:** 10 Gbit/s+ through the FPGA, once there is equipment for the other end.


## 8. Using the research control panel (Phase 1)

Every board serves the same settings and numbers three ways. All three go
through one control core (`sw/app_component/src/control.c`), so they always
agree:

| Way in | How | Good for |
|---|---|---|
| Web page | `http://<board IP>/` | looking, changing a setting by hand |
| Text commands | UDP port 9003, one command per packet (`echo status \| nc -u -w1 <ip> 9003`) | scripts, sweeps |
| Serial console | USB-UART, 115200 baud, prompt `modem>` | when the network is down |
| JSON | `/api/status`, `/api/meta`, `/api/set?osr=8`, `/api/cmd?c=test+start`, `/api/log.csv` | Python / MATLAB |

Commands: `help`, `status`, `get [name]`, `set <name> <value>`, `defaults`,
`reset`, `test start|stop`, `ber`, `log start|stop|clear`, `json`.

### Settings (take effect at once, on that board only)

| Name | Default | Range | What it does |
|---|---|---|---|
| osr | 16 | 8–32, step 4 | samples per half-bit; bit rate = 153.6 MHz / (2·osr): 16 → 4.8 Mbit/s, 8 → 9.6 Mbit/s. **Same on both boards.** |
| tx_amp | 16384 | 0–32000 | transmit amplitude, DAC counts (laser modulation depth) |
| whiten | 0xCA | 0–255 | payload XOR mask (0 = off). **Same on both boards.** |
| test_tx / test_rx | 0 | 0/1 | send / check PRBS-15 test frames instead of network data |
| test_len | 1024 | 8–1460 | test frame length, bytes |
| test_gap | 2000 | clocks | idle time between test frames (153.6 clocks per µs) |
| squelch | 200 | 0–65535 | minimum detection threshold, ADC counts |
| peak_shift | 10 | 1–15 | how fast the threshold follows the signal (larger = slower) |
| lf_hunt / lf_frame | 2 / 4 | 1–7 | timing loop speed while searching / inside a frame |
| mid_run | 4 | 0–7 | hang-up guard of section 6 (0 = off) |
| sync_tol | 2 | 0–7 | wrong half-bits accepted in the sync word |
| env_shift | 14 | 6–15 | power telemetry window 2^n samples (14 = 107 µs) |
| log_hz | 1000 | 1–10000 | received-power log rate |

### Bit-error test

`test start` on **both** boards (or the button on both pages). Each board then
sends numbered PRBS-15 frames and checks the ones it receives: bits compared,
bit errors, frames lost (from gaps in the numbering). Network data is not
forwarded while the test runs. With zero errors the page shows the 95 % upper
bound 3/bits (e.g. 3·10⁻⁸ after 10⁸ bits, about 21 s at 4.8 Mbit/s).

### Received-power log

`log start` samples the mean "carrier on" envelope at `log_hz` into a 2 MB
buffer on the board (about 4 min at 1 kHz, then the oldest samples are
overwritten). Download `http://<board IP>/api/log.csv` (`t_ms,rx_power,rx_peak`).
At 1 kHz this resolves the ~10 ms turbulence fades.

### Trying it without the boards

`build/virtual_link` (sw/sim) runs the same control core: board A at
`http://127.0.0.1:8080` and UDP 9003, board B at `http://127.0.0.1:8081` and
UDP 9013.

### Register map (for people writing their own software)

Generated by `sw/app_component/gen_regmap.py` into `src/modem_regmap.h`.
Modulator at 0xA003_0000, demodulator at 0xA008_0000 (AXI-Lite, 32-bit).
Settings are write-only (the firmware keeps a copy); counters are read-only
and wrap at 2³² (the firmware extends them to 64 bits).

| Modulator | Offset | | Demodulator | Offset |
|---|---|---|---|---|
| osr | 0x10 | | osr / squelch / peak_shift | 0x10 / 0x18 / 0x20 |
| tx_amp | 0x18 | | lf_hunt / lf_frame / mid_run | 0x28 / 0x30 / 0x38 |
| whiten | 0x20 | | sync_tol / whiten / test_mode | 0x40 / 0x48 / 0x50 |
| test_mode | 0x28 | | env_shift | 0x58 |
| test_len | 0x30 | | sync_hits / frames_out | 0x60 / 0x70 |
| test_gap | 0x38 | | hdr_rejects / viol_count | 0x80 / 0x90 |
| tx_frames (R) | 0x40 | | test_frames / test_lost | 0xA0 / 0xB0 |
| | | | test_bits / test_errs | 0xC0 / 0xD0 |
| | | | env_on_sum / env_on_cnt / env_peak | 0xE0 / 0xF0 / 0x100 |
