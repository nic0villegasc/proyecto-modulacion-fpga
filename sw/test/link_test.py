#!/usr/bin/env python3
"""
PC-side test for the RFSoC 4x2 Manchester link (standard library only).

Each test packet goes:  PC --UDP:9000--> TX board --DAC--cable--ADC--> RX board
                        --UDP:9001--> PC
Each board sends what it receives to the PC that last sent to it on UDP 9000
or 9002, so before testing this script registers itself with every receiving
board on UDP 9002 (nothing is transmitted for those). Allow inbound UDP 9001
through the PC firewall. Frames carry a CRC-32, so the largest test payload is
1456 bytes (1460 on air).

Board IPs come from the DIP switches (SW0..SW1 = id): 192.168.1.(10 + id).

Examples
  # one board, its own DAC cabled to its own ADC
  python link_test.py --tx 192.168.1.10 --rx 192.168.1.10

  # two boards: A (id 0) -> B (id 1), then B -> A
  python link_test.py --tx 192.168.1.10 --rx 192.168.1.11
  python link_test.py --tx 192.168.1.11 --rx 192.168.1.10

  # both directions at once
  python link_test.py --tx 192.168.1.10 --rx 192.168.1.11 --both

  # size sweep
  python link_test.py --tx 192.168.1.10 --rx 192.168.1.11 --sizes 13,16,64,256,1024,1456

  # sender and receiver on different PCs (board A on PC A, board B on PC B):
  #   on PC B first:  python link_test.py --recv-only --rx 192.168.1.11 --count 500
  #   then on PC A:   python link_test.py --send-only --tx 192.168.1.10 --count 500
  # (use the same --count/--sizes/--direction on both; sw/test/two_site.py
  #  drives this from one machine)
"""
import argparse
import random
import socket
import struct
import sys
import threading
import time

MAGIC = b"MLNK"
HDR = struct.Struct(">4sBII")          # magic, direction id, seq, payload length
MAX_PAYLOAD = 1456                     # BRIDGE_MAX_UDP_PAYLOAD (1460 on air - CRC)
BOARD_PORT = 9000
PC_PORT = 9001
REGISTER_PORT = 9002
BIT_RATE = 4.8e6                       # Fs / (2*OSR) = 153.6 MHz / 32
FRAME_OVERHEAD = 16                    # preamble 8 + sync 2 + length 2 + CRC 4 bytes


def payload_for(direction, seq, size):
    """Deterministic content, so the receiver can check every byte."""
    rng = random.Random((direction << 32) ^ seq ^ 0x5EED)
    body = bytes(rng.getrandbits(8) for _ in range(size - HDR.size))
    return HDR.pack(MAGIC, direction, seq, size) + body


def airtime(size):
    return (size + FRAME_OVERHEAD) * 8 / BIT_RATE


class Result:
    def __init__(self, name):
        self.name = name
        self.sent = {}            # seq -> (size, t_sent)
        self.got = {}             # seq -> (t_recv, byte_errors)
        self.bad = 0              # frames that do not even parse
        self.dup = 0

    def report(self, elapsed):
        n_sent = len(self.sent)
        n_got = len(self.got)
        lost = n_sent - n_got
        err_frames = sum(1 for _, e in self.got.values() if e)
        err_bytes = sum(e for _, e in self.got.values())
        bytes_ok = sum(self.sent[s][0] for s in self.got)
        lat = sorted((t - self.sent[s][1]) * 1e3 for s, (t, _) in self.got.items())
        print(f"\n== {self.name}")
        print(f"   sent {n_sent}  received {n_got}  lost {lost} "
              f"({100.0 * lost / max(n_sent, 1):.2f}%)  unparseable {self.bad}  dup {self.dup}")
        print(f"   frames with byte errors {err_frames}, byte errors {err_bytes}/{bytes_ok}")
        if lat and lat[-1] > 0:
            print(f"   latency ms: min {lat[0]:.2f}  median {lat[len(lat)//2]:.2f}  max {lat[-1]:.2f}")
        if elapsed > 0:
            print(f"   goodput {bytes_ok * 8 / elapsed / 1e6:.3f} Mbit/s over {elapsed:.1f} s "
                  f"(line rate {BIT_RATE/1e6:.1f} Mbit/s)")
        return lost == 0 and err_frames == 0 and self.bad == 0


def udp_socket():
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    if hasattr(socket, "SIO_UDP_CONNRESET"):       # Windows: no WinError 10054 on recvfrom
        s.ioctl(socket.SIO_UDP_CONNRESET, False)
    return s


def receiver(sock, results_by_src, stop):
    sock.settimeout(0.2)
    while not stop.is_set():
        try:
            data, (src, _) = sock.recvfrom(4096)
        except socket.timeout:
            continue
        except ConnectionResetError:
            # Windows: an ICMP "port unreachable" for an earlier sendto (e.g. the
            # register datagram before the board is up) surfaces here; ignore.
            continue
        t = time.time()
        res = results_by_src.get(src)
        if res is None:
            print(f"   [warn] {len(data)} bytes from unexpected {src}")
            continue
        if len(data) < HDR.size:
            res.bad += 1
            continue
        magic, direction, seq, size = HDR.unpack_from(data)
        if magic != MAGIC or seq not in res.sent or size != len(data):
            res.bad += 1
            continue
        if seq in res.got:
            res.dup += 1
            continue
        ref = payload_for(direction, seq, size)
        errs = sum(1 for a, b in zip(ref, data) if a != b)
        res.got[seq] = (t, errs)


def sender(tx_ip, direction, sizes, count, margin, res, gap_extra, port=BOARD_PORT):
    s = socket.socket(socket.AF_INET, socket.SOCK_DGRAM)
    seq = 0
    for i in range(count):
        size = sizes[i % len(sizes)]
        pkt = payload_for(direction, seq, size)
        res.sent[seq] = (size, time.time())
        s.sendto(pkt, (tx_ip, port))
        seq += 1
        # Pace to the radio link: the modulator holds one frame at a time and
        # the DMA backs up (and the bridge drops) if we send faster.
        time.sleep(airtime(size) * margin + gap_extra)
    s.close()


def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--tx", help="IP of the board whose DAC transmits")
    ap.add_argument("--rx", help="IP of the board whose ADC receives")
    ap.add_argument("--both", action="store_true", help="also run rx->tx at the same time")
    ap.add_argument("--count", type=int, default=500, help="packets per direction")
    ap.add_argument("--sizes", default="random", help="comma list, or 'random' (13..1456)")
    ap.add_argument("--margin", type=float, default=1.5, help="pacing = airtime * margin")
    ap.add_argument("--gap-ms", type=float, default=0.2, help="extra gap per packet (ms)")
    ap.add_argument("--bind", default="0.0.0.0", help="local address to listen on")
    ap.add_argument("--send-only", action="store_true", help="only send to --tx (receiver runs elsewhere)")
    ap.add_argument("--recv-only", action="store_true", help="only receive from --rx (sender runs elsewhere)")
    ap.add_argument("--direction", type=int, default=0, help="stream id, must match on both ends")
    ap.add_argument("--timeout", type=float, default=0, help="--recv-only: give up after this many s (0: auto)")
    ap.add_argument("--tx-port", type=int, default=BOARD_PORT, help=argparse.SUPPRESS)
    ap.add_argument("--pc-port", type=int, default=PC_PORT, help=argparse.SUPPRESS)
    ap.add_argument("--register-port", type=int, default=REGISTER_PORT, help=argparse.SUPPRESS)
    args = ap.parse_args()
    if args.send_only and not args.tx or args.recv_only and not args.rx \
            or not (args.send_only or args.recv_only) and not (args.tx and args.rx):
        ap.error("need --tx and --rx (or --tx with --send-only, --rx with --recv-only)")

    if args.sizes == "random":
        rng = random.Random(1)
        sizes = [rng.randint(HDR.size, MAX_PAYLOAD) for _ in range(997)]
    else:
        sizes = [max(HDR.size, min(MAX_PAYLOAD, int(x))) for x in args.sizes.split(",")]

    if args.send_only:
        res = Result(f"sent to {args.tx} (stream {args.direction})")
        t0 = time.time()
        sender(args.tx, args.direction, sizes, args.count, args.margin, res,
               args.gap_ms / 1e3, args.tx_port)
        n_bytes = sum(v[0] for v in res.sent.values())
        print(f"SENT {len(res.sent)} packets, {n_bytes} bytes in {time.time() - t0:.1f} s")
        return

    rs = udp_socket()
    rs.setsockopt(socket.SOL_SOCKET, socket.SO_RCVBUF, 4 << 20)
    rs.bind((args.bind, args.pc_port))

    if args.recv_only:
        # The sender's timestamps are on the other PC: latency is not measured.
        res = Result(f"{args.rx} ADC -> this PC (stream {args.direction})")
        for seq in range(args.count):
            res.sent[seq] = (sizes[seq % len(sizes)], 0.0)
        for _ in range(3):
            rs.sendto(b"register", (args.rx, args.register_port))
        stop = threading.Event()
        rt = threading.Thread(target=receiver, args=(rs, {args.rx: res}, stop), daemon=True)
        rt.start()
        expected = sum(airtime(sizes[i % len(sizes)]) * args.margin for i in range(args.count))
        limit = args.timeout or expected * 3 + 30
        print(f"LISTENING on {args.bind}:{args.pc_port} for {args.count} packets from {args.rx} "
              f"(up to {limit:.0f} s)", flush=True)
        t0 = time.time()
        first = last_n = None
        last_change = t0
        while time.time() - t0 < limit:
            time.sleep(0.2)
            n = len(res.got)
            if n and first is None:
                first = time.time()
            if n != last_n:
                last_n, last_change = n, time.time()
            if n >= args.count or (first and time.time() - last_change > 5):
                break
        stop.set()
        rt.join()
        elapsed = (last_change - first) if first else 0
        for s in res.got:
            res.got[s] = (res.sent[s][1], res.got[s][1])   # no cross-PC latency
        ok = res.report(elapsed)
        print("\nRESULT:", "PASS" if ok else "FAIL")
        sys.exit(0 if ok else 1)

    runs = [(args.tx, args.rx, 0)]
    if args.both and args.tx != args.rx:
        runs.append((args.rx, args.tx, 1))
    results_by_src = {}
    for tx, rx, d in runs:
        results_by_src[rx] = Result(f"{tx} DAC -> {rx} ADC")

    # Tell each receiving board to deliver to this PC (its 9001 port).
    for _tx, rx, _d in runs:
        for _ in range(3):
            rs.sendto(b"register", (rx, args.register_port))
    time.sleep(0.1)

    stop = threading.Event()
    rt = threading.Thread(target=receiver, args=(rs, results_by_src, stop), daemon=True)
    rt.start()

    t0 = time.time()
    threads = [threading.Thread(target=sender,
                                args=(tx, d, sizes, args.count, args.margin,
                                      results_by_src[rx], args.gap_ms / 1e3, args.tx_port))
               for tx, rx, d in runs]
    for t in threads:
        t.start()
    for t in threads:
        t.join()
    time.sleep(0.5)                      # let the last frames arrive
    stop.set()
    rt.join()
    elapsed = time.time() - t0

    ok = all(r.report(elapsed) for r in results_by_src.values())
    print("\nRESULT:", "PASS" if ok else "FAIL")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
