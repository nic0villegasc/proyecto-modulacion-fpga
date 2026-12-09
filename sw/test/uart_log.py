#!/usr/bin/env python3
"""
Print (and save) an RFSoC 4x2's UART console: 115200 8N1 on the second
channel of the board's FTDI USB chip. Works on macOS/Linux without extra
packages (termios); on Windows it needs pyserial (pip install pyserial).

    python uart_log.py                 # pick the board's port automatically
    python uart_log.py --list          # show candidate ports
    python uart_log.py --port COM5 --log boardB.log --seconds 60

Lines are flushed as they arrive, so it can run over ssh.
"""
import argparse
import glob
import os
import sys
import time

BAUD = 115200


def list_ports():
    """Candidate FTDI ports as (device, description)."""
    try:
        from serial.tools import list_ports as lp
        out = []
        for p in lp.comports():
            if p.vid == 0x0403:
                out.append((p.device, f"{p.description} serial={p.serial_number}"))
        if out or os.name == "nt":
            return out
    except ImportError:
        if os.name == "nt":
            sys.exit("pyserial is needed on Windows: py -m pip install pyserial")
    return [(d, "") for d in sorted(glob.glob("/dev/cu.usbserial-*") + glob.glob("/dev/ttyUSB*"))]


def pick_port(skip):
    ports = [(d, desc) for d, desc in list_ports()
             if not any(s and (s in desc or s in d) for s in skip)]
    if not ports:
        sys.exit("UART_FAIL no FTDI serial port found: is the board's USB (JTAG/UART) cable plugged in and the board on?")
    # The FT2232H shows up as two ports, channel A (JTAG) and B (UART); the
    # UART is the second one (Windows: higher COM number, macOS: name ends in B / 1).
    def key(p):
        d = p[0]
        num = "".join(c for c in d if c.isdigit())
        return (d.rstrip("0123456789"), int(num) if num else 0, d)
    ports.sort(key=key)
    return ports[-1][0], ports


class PosixSerial:
    def __init__(self, dev):
        import termios
        import tty
        self.fd = os.open(dev, os.O_RDWR | os.O_NOCTTY | os.O_NONBLOCK)
        tty.setraw(self.fd)
        a = termios.tcgetattr(self.fd)
        a[4] = a[5] = termios.B115200
        a[2] |= termios.CLOCAL | termios.CREAD
        a[2] &= ~(termios.PARENB | termios.CSTOPB | getattr(termios, "CRTSCTS", 0))
        termios.tcsetattr(self.fd, termios.TCSANOW, a)

    def read(self, n):
        import select
        r, _, _ = select.select([self.fd], [], [], 0.2)
        if not r:
            return b""
        try:
            return os.read(self.fd, n)
        except BlockingIOError:
            return b""


def open_port(dev):
    try:
        import serial
        return serial.Serial(dev, BAUD, timeout=0.2)
    except ImportError:
        if os.name == "nt":
            sys.exit("pyserial is needed on Windows: py -m pip install pyserial")
        return PosixSerial(dev)


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--port", help="serial device (default: auto)")
    ap.add_argument("--skip", default="210292A8B6EA", help="comma list of serials/ports to ignore "
                    "(default: the Nexys4 DDR on the lab PC)")
    ap.add_argument("--log", help="also append to this file")
    ap.add_argument("--seconds", type=float, default=0, help="stop after this long (0: run until Ctrl-C)")
    ap.add_argument("--list", action="store_true")
    ap.add_argument("--tag", default="", help="prefix for every line")
    args = ap.parse_args()

    skip = [s.strip() for s in args.skip.split(",") if s.strip()]
    if args.list:
        for d, desc in list_ports():
            print(f"{d}  {desc}{'   (skipped)' if any(s in desc or s in d for s in skip) else ''}")
        return
    dev = args.port or pick_port(skip)[0]
    port = open_port(dev)
    print(f"UART_OPEN {dev} {BAUD} 8N1", flush=True)
    log = open(args.log, "a", buffering=1) if args.log else None
    t0 = time.time()
    buf = b""
    try:
        while not args.seconds or time.time() - t0 < args.seconds:
            buf += port.read(4096)
            while b"\n" in buf:
                line, buf = buf.split(b"\n", 1)
                text = args.tag + line.decode("utf-8", "replace").rstrip("\r")
                print(text, flush=True)
                if log:
                    log.write(time.strftime("%H:%M:%S ") + text + "\n")
    except KeyboardInterrupt:
        pass


if __name__ == "__main__":
    main()
