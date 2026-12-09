# Toy laser link (after the cable test)

Same bitstream, firmware and PC tools as the cable test: only the analog path
changes. One cable at a time is replaced by a laser and a photodiode.

```
board A DAC --(bias-T)--> laser diode ~~~ air ~~~> photodiode --(LNA)--> board B ADC
```

## Why the current design already fits a laser
The modem sends OOK of a 38.4 MHz subcarrier (Manchester, 4.8 Mbit/s). On a
laser this is *subcarrier intensity modulation*: the laser sits at a DC bias
and the DAC signal adds +/- a few mA on top, so the light intensity carries the
38.4 MHz bursts. The photodiode current follows the intensity; the RFSoC ADC
input is AC-coupled (baluns, 10 MHz and up), so DC from the bias and from room
light is removed and the demodulator sees the same bursts as over a cable.

Bandwidth needed end to end: about **20 to 60 MHz** (carrier 38.4 MHz plus
the Manchester sidebands). That decides which parts work.

## Parts
| Part | Works? | Notes |
|---|---|---|
| Arduino laser emitter module (KY-008, 650 nm, 5 mW, diode + resistor) | probably, with a bias-T | the bare laser diode is fast; keep leads short. Feed DC through the module's own resistor and the DAC signal through a capacitor (bias-T). Check the 38.4 MHz response before relying on it |
| Arduino "laser receiver/sensor" modules (photodiode/phototransistor + LM393 comparator, digital out) | **no** | kHz bandwidth and a digital comparator: the 38.4 MHz bursts never get through |
| BPW34 / phototransistors | no | too much capacitance, a few MHz at best |
| Fast PIN photodiode, reverse biased (e.g. Vishay BPV10, ~250 MHz) into 50 ohm + RF LNA (e.g. SPF5189Z module, ~20 dB) | yes, cheap | 1 mm active area: focus the beam with a small lens or keep it short |
| Amplified photodetector with 50 ohm output (e.g. Thorlabs PDA10A2, 150 MHz) | yes, easiest | plugs straight into the ADC SMA |
| Bias-T (Mini-Circuits ZFBT-series, or DIY: ~1 uH choke + 100 nF cap) | needed | keeps the laser bias DC away from the DAC |

Levels: the demodulator needs the received burst above its squelch
(~200 ADC counts, about -44 dBFS) and works fine 26 dB below a strong cable
signal. A bare photodiode on 50 ohm gives roughly 10-20 mV of subcarrier for
1 mW of light, which is near that floor, hence the LNA. Thermal noise over
60 MHz is ~0.1 uA, so on a table the SNR is high (well above 30 dB);
turbulence only matters outdoors or over long paths.

## Cheap kit (Chile, prices checked 2026-12-09)
For full duplex (two laser paths) plus spares:

| Part | Where | Price (CLP) |
|---|---|---|
| 3 x laser module KY-008 (650 nm, 5 mW) | Afel | 3 x 1.500 |
| Kit of 300 ceramic capacitors (for the 100 nF) | Afel | 3.500 |
| 10 x SMA female PCB connector (vertical) | MCI Electronics | 5.990 |
| 20 x photodiode Vishay **BPV10** (RS 815-1241; *not* BPV10NF, its IR filter blocks red) | RS Components Chile | 12.980 + IVA |
| optional backup: 5 x BPW34 (RS 247-240, large area, slower) | RS Components Chile | 5.875 + IVA |
| 9 V batteries + clips, 1 k resistors, perfboard | any | ~3.000 |

About CLP 35.000 in parts plus RS delivery (9-11 days, or pick up at their
warehouse; RS gives delivery charges on request). Neither MCI nor Afel sells
a photodiode fast enough: their photo sensors (phototransistors, LDRs, the
Arduino laser receiver) are far too slow for 38.4 MHz.

## Circuits (keep every lead under ~1 cm, ground plane if possible)
Transmitter: the KY-008 keeps its own 5 V supply and resistor (DC bias); the
DAC signal goes in through a capacitor, because the board's output balun is a
DC short and would otherwise kill the bias.
```
board DAC SMA center --||-- laser anode (the diode pin after the module resistor)
                    100 nF
board DAC SMA shield ------ module GND          module + / S pin: 5 V
```
Receiver: reverse-biased photodiode, DC returned through 1 k, signal through
a capacitor into the ADC (50 ohm).
```
+9 V --[1 k]--+-- BPV10 cathode               BPV10 anode --+--||-- board ADC SMA center
              |                                             |  100 nF
            100 nF                                        [1 k]
              |                                             |
             GND                                           GND --- ADC SMA shield
```
Expected level: ~1 mW of red light on the BPV10 gives a subcarrier of a few
hundred to ~1000 ADC counts, above the demodulator's 200-count squelch. If
the UART shows `rx` stuck at 0, first improve alignment and focus (a small
lens in front of the photodiode), then raise the DAC level; an RF amplifier
module (e.g. SPF5189Z) is the last resort.

## Steps
1. Pass the cable test first (TWO_BOARD_TEST.md).
2. Laser A->B, cable B->A: `two_site.py link --only "A->B"`, then the rest.
3. Second laser pair for B->A, then `two_site.py link` (full duplex).
4. Disturb the beam: hot air (heat gun under the path), a fan, ND filters or a
   polarizer pair for slow fades, a hand for blockages. Watch the bridge's
   `crc errors` and `rx` counters on the UART.
5. streaming-laser over it: UDP, 2-3 Mbps, GOP 10.

Safety: 5 mW red lasers are class 3R. Never look into the beam or a
reflection; keep the path at table height and end it on the detector.

## What turbulence does (simulation)
`sw/sim/fso_turbulence.m` reproduces the photodetector turbulence model
(lognormal intensity, mean 1, normalized variance nvar = var/mean^2,
correlation time tau; nvar 0.5 and tau 10 ms typical). The same model is in
the link simulator: `./virtual_link --channel laser --nvar 0.5 --tau 0.01`.

Packet loss, 1500 random-size packets (13-1456 B) each way, both directions
at once, tau 10 ms (`two_site.py --sim link` against `virtual_link --channel laser`):

| nvar | SNR at mean power | lost A->B | lost B->A |
|---|---|---|---|
| 0.1 (weak) | 25 dB | 0.13% | 0% |
| 0.5 (typical) | 25 dB | 4.4% | 5.6% |
| 1.0 (strong) | 25 dB | 16% | 16% |
| 0.5 (typical) | 35 dB | 0.47% | 0.07% |

Losses come from fades: at 25 dB a fade to 30% of the mean power (5.6% of
the time at nvar 0.5) leaves ~14 dB, where long frames start failing their
CRC. Every 10 dB of extra SNR cuts the loss about tenfold; on a table-top
link the SNR is far above 35 dB, so turbulence should not show there. For
real outdoor paths the options are more received power, shorter frames
(fewer bits exposed to one fade), or forward error correction / packet
retransmission, which the current design does not have.

Video (streaming-laser, 3 Mbps, GOP 10, full duplex) at nvar 0.5 / 25 dB:
4.2% and 7.5% of packets lost, and only 28% / 17% of frames decoded. Each
video frame is ~12 UDP fragments and the app drops the whole frame if one is
missing, and a 10 ms fade takes out several fragments in a row. So video
over turbulence needs either a much higher SNR margin or FEC/interleaving
across packets; the clean table-top case should behave like the cable
(120/120 frames).
