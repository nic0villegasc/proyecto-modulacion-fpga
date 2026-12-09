#!/usr/bin/env python3
"""Send control-panel commands to one board (UDP 9003) and print the replies.

    python panel.py 192.168.1.10 status
    python panel.py 192.168.1.10 set:osr:8 test:start      # ':' = space (ssh-safe)
    python panel.py 192.168.1.10 --port 9013 json          # simulator board B

Each reply is printed between "BEGIN <command>" and "END" lines so a script
can parse several replies from one run. Standard library only.
"""
import argparse
import socket
import sys


def send(ip, port, command, timeout=2.0, retries=2):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    s.settimeout(timeout)
    try:
        for _ in range(retries + 1):
            s.sendto(command.encode(), (ip, port))
            try:
                data, _ = s.recvfrom(65535)
                return data.decode(errors="replace")
            except socket.timeout:
                continue
        return None
    finally:
        s.close()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("ip")
    ap.add_argument("commands", nargs="+", help="commands; ':' inside one stands for a space")
    ap.add_argument("--port", type=int, default=9003)
    ap.add_argument("--timeout", type=float, default=2.0)
    a = ap.parse_args()
    ok = True
    for c in a.commands:
        c = c.replace(":", " ")
        r = send(a.ip, a.port, c, a.timeout)
        print(f"BEGIN {c}")
        if r is None:
            print(f"NO REPLY from {a.ip}:{a.port} (board off, wrong IP, or firmware without the control panel)")
            ok = False
        else:
            print(r.rstrip("\r\n").replace("\r\n", "\n"))
        print("END", flush=True)
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
