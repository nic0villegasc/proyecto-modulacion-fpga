# Video call over the RFSoC link

One-window, Meet-style video call between two PCs, each talking to its own
RFSoC 4x2 board. It wraps [streaming-laser](https://github.com/mrecabarren/streaming-laser)
(M. Recabarren, private repo): `CallWindow` subclasses its `MainWindow`, so
encoder, transport and receiver are unchanged. Only the window is new.

- The large view shows the remote camera, received from the local board on UDP 9001.
- The small corner view shows your own camera, sent to the local board on UDP 9000.
- The bottom bar has the status, the board's live counters (from `json` on UDP 9003, every 1 s), the camera selector, Llamar/Colgar and Ajustes.
- Ajustes opens the original send/receive settings in tabs.

## Run

Use the Python of the streaming-laser checkout (PySide6, av, opencv-python, pyusb).

```
python call_main.py --sl <streaming-laser> --peer 192.168.1.10 --board 192.168.1.10 --name Mac
python call_main.py --sl <streaming-laser> --peer 192.168.1.11 --board 192.168.1.11 --name Windows
```

`--peer` is your own board, which forwards the video over the link. Both PCs
listen on 9001. `--sl` defaults to `$STREAMING_LASER` or `~/Documents/GitHub/streaming-laser`.
To test without boards, run `--peer 127.0.0.1 --peer-port 9001` (loopback).

- **macOS:** start it from Terminal (`llamada_mac.command`). When launched by
  another app, macOS asks that app for camera permission and no prompt appears.
- **Windows:** start it in the desktop session (`llamada_windows.bat`, or a
  scheduled task). A process started over ssh can't open the camera. Close any
  other program that holds the camera.

## Measured 2026-12-09 (cable, both ways at once)

Measured with H.264 at a 2 Mbps target, 640x480 (Windows camera) and 1280x720 (Mac):
- About 255 and 195 frames/s on the link, one in each direction.
- 0 CRC errors, 0 corrupt headers and 0 dropped packets in about 120k link frames.
- The Mac received 21.7 fps at 1.46 Mbit/s.

The streaming-laser checkout used `UDPTransport(chunk_size=1400)`.
