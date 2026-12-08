# Two-board Manchester link test (RFSoC 4x2)

## What runs on air
- Manchester, 4.8 Mbit/s (Fs 153.6 MSPS, OSR 16), **on/off keyed on a 38.4 MHz
  carrier** (Fs/4). The 4x2 SMAs are AC-coupled through baluns (10 MHz and up),
  so plain baseband Manchester does not pass board to board.
- Frame: 8 B preamble, 2 B sync `0x8FD3`, 2 B length, payload (XOR 0xCA), max 1460 B.
- DAC: tile 0 / channel 0 (`vout00`). ADC: tile 2 / channel 0 (`vin2_01`).

## Setup
1. Cables (SMA, short, no attenuator needed at -6 dBFS):
   - Board A `DAC vout00` -> Board B `ADC vin2_01`
   - Board B `DAC vout00` -> Board A `ADC vin2_01`
2. DIP switches (read once at boot):
   - Board A: SW0=0, SW1=0 -> id 0 -> **192.168.1.10**, MAC ..:01:02
   - Board B: SW0=1, SW1=0 -> id 1 -> **192.168.1.11**, MAC ..:01:03
3. PC, both boards on one switch. PC static IP **192.168.1.125/24**;
   allow inbound UDP 9001 in the firewall.
4. Program both boards with the same bitstream + ELF, UART at 115200.
   - Bitstream/XSA: `hw/design_1_wrapper.xsa` (bitstream included)
   - ELF: `sw/app_component/build/app_component.elf`

## Rebuilding (Vivado/Vitis 2026.1)
1. HLS IPs: `vitis-run --mode hls --package --config hls_config.cfg` in
   `sw/modulator` and `sw/demodulator`.
2. Bitstream + XSA: `vivado -mode batch -source hw/rebuild_bitstream.tcl`.
3. Platform + app: move `sw/platform` out of the way, then from `sw/`:
   `vitis -s regen_platform.py`. It works around two Vitis 2026.1 lwip220
   packaging bugs (UTF-8 BOM breaks loading on a Spanish-locale Windows;
   dependency list wrongly needs axiethernet + emaclite) by building a
   patched copy in `sw/esw_repo` (git-ignored), then restores the BSP
   settings and builds the platform and `app_component`.

## Boot log to check on each UART
- `[board] DIP switches = 0x.. -> board id N`
- `[mdio] PHY @X: ID1=2000 ...  (TI DP83867)`  <- if missing, Ethernet is still
  the blocker (see main.c PHY_MDIO_SCAN)
- `Board IP: 192.168.1.1N`, `Bridge Initialized! ... sending RX frames to 192.168.1.125:9001`

LEDs: LED0 heartbeat, LED1 Ethernet link, LED2 toggles per frame sent,
LED3 toggles per frame received.

## Tests, in order
```bash
ping 192.168.1.10
ping 192.168.1.11
# 1. each board alone (its own DAC -> its own ADC, cable swapped) if possible
python link_test.py --tx 192.168.1.10 --rx 192.168.1.10
# 2. A -> B
python link_test.py --tx 192.168.1.10 --rx 192.168.1.11
# 3. B -> A
python link_test.py --tx 192.168.1.11 --rx 192.168.1.10
# 4. both directions at once
python link_test.py --tx 192.168.1.10 --rx 192.168.1.11 --both --count 2000
# 5. size sweep
python link_test.py --tx 192.168.1.10 --rx 192.168.1.11 --sizes 12,64,256,1024,1460
```
Pass = 0 lost, 0 byte errors. Every ~10 s each UART prints
`[bridge] tx=.. (dropped ..) rx=.. (dropped ..)`.

## If it fails
| Symptom | Likely cause |
|---|---|
| TX board's `tx` counts up, RX board's `rx` stays 0 | analog path: cable on the wrong SMA, or the RX level is below the demod squelch (200 counts) |
| `tx dropped` counts up | PC sending faster than 4.8 Mbit/s: raise `--margin` |
| frames arrive with byte errors | noise/level: check with a scope on the DAC output (38.4 MHz bursts) |
| nothing arrives at the PC at all | PC IP is not 192.168.1.125, or the firewall blocks UDP 9001 |

## Simulation evidence (sw/hls_common/tb_link.cpp)
Two-board channel model: two AC-coupling high-pass stages, ppm clock offset,
fractional delay, gain, polarity, noise, 16-bit ADC.
- OOK: all scenarios error-free, including 25 MHz baluns + -200 ppm + inverted +
  -26 dB signal, and 15 dB SNR. Error-free down to 16 dB SNR.
- Baseband (old): works only on an ideal DC wire; loses 16-19 of 19 frames with
  10 MHz baluns.
