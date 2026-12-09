# Two-board Manchester link test (RFSoC 4x2)

## What runs on air
- Manchester, 4.8 Mbit/s (Fs 153.6 MSPS, OSR 16), **on/off keyed on a 38.4 MHz
  carrier** (Fs/4). The 4x2 SMAs are AC-coupled through baluns (10 MHz and up),
  so plain baseband Manchester does not pass board to board.
- Frame: 8 B preamble, 2 B sync `0x8FD3`, 2 B length, payload (XOR 0xCA), max 1460 B.
  The firmware appends a CRC-32 to every UDP payload and drops frames that fail
  it, so the largest UDP payload a board accepts is **1456 B**.
- Capacity: about 4.7 Mbit/s of UDP payload per direction, both directions at
  once (separate cables).
- DAC: tile 0 / channel 0 (`vout00`). ADC: tile 2 / channel 0 (`vin2_01`).

## Setup
1. Cables (SMA, short, no attenuator needed at -6 dBFS):
   - Board A `DAC vout00` -> Board B `ADC vin2_01`
   - Board B `DAC vout00` -> Board A `ADC vin2_01`
2. DIP switches (read once at boot):
   - Board A: SW0=0, SW1=0 -> id 0 -> **192.168.1.10**, MAC ..:01:02
   - Board B: SW0=1, SW1=0 -> id 1 -> **192.168.1.11**, MAC ..:01:03
3. PCs and both boards on one switch (one PC is enough for `link_test.py`).
   Each board sends what it receives to **the PC that last sent to it** (UDP
   9000, or a "register" datagram to UDP 9002), always to port **9001**. With
   no PC heard yet: board 0 -> 192.168.1.125, board 1 -> 192.168.1.126.
   Allow inbound UDP 9001 in each PC's firewall.
4. Program both boards with the same bitstream + ELF, UART at 115200, either way:
   - **microSD** (any PC, also a Mac): copy `sw/boot/BOOT.BIN` to the root of a
     FAT32 card, BOOT switch on SD, power on. Same card image for both boards.
   - **JTAG** (PC with Vitis): BOOT switch on JTAG, then
     `xsdb sw/test/program_jtag.tcl` (bitstream `sw/boot/design_1_wrapper.bit`,
     ELF `sw/app_component/build/app_component.elf`). It only touches ZynqMP
     targets, so other boards on that PC are safe.
   `python sw/make_boot.py` makes both files from the current XSA, FSBL and ELF.

## Mac + Windows lab PC, driven from the Mac (sw/test/two_site.py)
```
Mac 192.168.1.125 --USB eth-- board A .10 ~~ cables ~~ board B .11 --eth-- Windows 192.168.1.126
```
The Mac has no AMD tools: board A boots from the microSD, board B is
programmed over JTAG by the Windows PC through ssh. One-time setup:
- Mac: USB Ethernet adapter, `networksetup -setmanual "USB 10/100/1000 LAN" 192.168.1.125 255.255.255.0`;
  allow Python when macOS asks about incoming connections.
- Windows (admin PowerShell), on the adapter cabled to board B:
  `New-NetIPAddress -InterfaceAlias Ethernet -IPAddress 192.168.1.126 -PrefixLength 24` and
  `New-NetFirewallRule -DisplayName rfsoc-udp-9001 -Direction Inbound -Protocol UDP -LocalPort 9001 -Action Allow`
  (programs started over ssh cannot show the firewall prompt).
Then from the Mac:
```bash
python sw/test/two_site.py check --jtag-probe         # everything ready? lists fixes
python sw/test/two_site.py sdcard --volume /Volumes/<SD>  # BOOT.BIN -> card for board A
python sw/test/two_site.py program                    # board B over JTAG + boot-log check
python sw/test/two_site.py uart --seconds 30          # both consoles, saved in sw/test/logs
python sw/test/two_site.py link                       # A->B, B->A, both at once
```
Rehearse without boards: `./virtual_link &` then `python sw/test/two_site.py --sim link --count 60`.

## Rebuilding (Vivado/Vitis 2026.1)
1. HLS IPs: `vitis-run --mode hls --package --config hls_config.cfg` in
   `sw/modulator` and `sw/demodulator`.
2. Bitstream + XSA: `vivado -mode batch -source hw/rebuild_bitstream.tcl`.
   (`hw/apply_board_sd_config.tcl` set the PS SD0 to the board's 4-bit microSD,
   needed for SD boot; already applied in design_1.bd.)
3. Platform + app: move `sw/platform` out of the way, then from `sw/`:
   `vitis -s regen_platform.py`. It works around two Vitis 2026.1 lwip220
   packaging bugs (UTF-8 BOM breaks loading on a Spanish-locale Windows;
   dependency list wrongly needs axiethernet + emaclite) by building a
   patched copy in `sw/esw_repo` (git-ignored), then restores the BSP
   settings and builds the platform and `app_component`.
4. Boot files: `python sw/make_boot.py` -> `sw/boot/BOOT.BIN` + `.bit`.

## Boot log to check on each UART
- `[board] DIP switches = 0x.. -> board id N`
- `[mdio] PHY @X: ID1=2000 ...  (TI DP83867)`  <- if missing, Ethernet is still
  the blocker (see main.c PHY_MDIO_SCAN)
- `Board IP: 192.168.1.1N`, `Bridge Initialized! ... RX frames to 192.168.1.12x:9001`
- `[bridge] RX frames now go to <PC IP>:9001` when a PC first talks to the board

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
python link_test.py --tx 192.168.1.10 --rx 192.168.1.11 --sizes 13,64,256,1024,1456
```
Pass = 0 lost, 0 byte errors. Every ~10 s each UART prints
`[bridge] tx=.. (dropped ..) rx=.. (dropped .., crc errors ..) -> <PC>:9001`.

## Final test: video, two PCs, full duplex (streaming-laser)
```
PC A 192.168.1.125 <-> board A 192.168.1.10 ~~ cables ~~ board B 192.168.1.11 <-> PC B 192.168.1.126
```
On each PC run both apps of https://github.com/mrecabarren/streaming-laser:
- `receiver_main.py`: transport **UDP/IP**, listen on `0.0.0.0` port **9001**.
- `main.py`: transport **UDP/IP** (TCP does not work through the boards), host
  = **its own board** (PC A -> 192.168.1.10, PC B -> 192.168.1.11), port
  **9000**. Bitrate **3 Mbps or less** (the app default is 3): above about
  4 Mbps the link saturates and frames back up, then drop.
PC A's video appears in PC B's receiver and vice versa. A PC that only
receives still gets video (the board's default destination), or point it
explicitly with any datagram to its board's port 9002.

Rehearsed in simulation: `sw/sim/streaming_e2e.py` (below).

## If it fails
| Symptom | Likely cause |
|---|---|
| TX board's `tx` counts up, RX board's `rx` stays 0 | analog path: cable on the wrong SMA, or the RX level is below the demod squelch (200 counts) |
| `tx dropped` counts up | PC sending faster than 4.8 Mbit/s: raise `--margin` |
| frames arrive with byte errors | noise/level: check with a scope on the DAC output (38.4 MHz bursts) |
| nothing arrives at the PC at all | firewall blocks UDP 9001, or the board sends to another PC (see its `-> <PC>:9001` in the UART stats; send any datagram to its port 9002 to claim it) |
| `crc errors` count up on the RX board | frames corrupted on air: level/noise, as for byte errors |
| video freezes for about 1 s now and then | a lost fragment drops a frame; the picture recovers at the next keyframe (GOP) |

## Simulation evidence (sw/hls_common/tb_link.cpp)
Two-board channel model: two AC-coupling high-pass stages, ppm clock offset,
fractional delay, gain, polarity, noise, 16-bit ADC.
- OOK: all scenarios error-free, including 25 MHz baluns + -200 ppm + inverted +
  -26 dB signal, and 15 dB SNR. Error-free down to 16 dB SNR.
- Baseband (old): works only on an ideal DC wire; loses 16-19 of 19 frames with
  10 MHz baluns.

## Whole-chain simulation on a PC (sw/sim)
`virtual_link` emulates both boards and both cables on one machine: the real
HLS modem C++ (bit-exact with the IPs), the channel model above, and the
bridge firmware's behaviour (1456 B limit, CRC-32, 256-frame TX queue,
destination learning). Board A listens on 127.0.0.1:9000 and delivers to
:9001; board B listens on :9010 and delivers to :9011.
```bash
# build (macOS/Linux; on Windows add -lws2_32; <inc> = Vitis include dir)
g++ -O2 -std=c++17 -pthread -I sw/hls_common -I <inc> sw/sim/virtual_link.cpp -o virtual_link
./virtual_link --channel cable        # ideal | cable | weak | noisy, --snr N
# streaming-laser, both directions, through it (needs: pip install av numpy)
python sw/sim/streaming_e2e.py --app <streaming-laser> --link ./virtual_link --channel cable --seconds 4 --dilation 40
```
The sim runs at about 2.5% of real time; `--dilation` slows the senders by
the same factor so the link sees the real load (the script warns if the sim
was too slow for the chosen dilation).
