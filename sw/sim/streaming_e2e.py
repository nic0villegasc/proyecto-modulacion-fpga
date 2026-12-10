#!/usr/bin/env python3
"""
End-to-end test: two streaming-laser PCs, full duplex, through the simulated
boards and cables (virtual_link).

    PC A  --H.264/UDP-->  board A ~~ Manchester ~~> board B  --UDP-->  PC B
    PC B  --H.264/UDP-->  board B ~~ Manchester ~~> board A  --UDP-->  PC A

It uses streaming-laser's own code for everything on the PCs: VideoEncoder
(PyAV, libx264, same options as gui/main_window.py), FrameFragmenter,
UDPTransport.send_fragment() and NetworkReceiverWorker (reassembly + decode).
Only the webcam and the GUI are replaced: frames are a synthetic moving test
pattern with the frame number drawn as a barcode, so each decoded frame can be
matched to the frame that was sent (loss, PSNR, latency).

The simulated link runs slower than real time, so the senders are slowed by
the same factor (--dilation): with --dilation 25 a 30 fps stream sends one
frame every 25/30 s of wall time, and the link sees exactly the load it would
see at 30 fps. Latencies are reported in link time (wall / dilation).

Needs: numpy and av (pip install av numpy); PySide6 is optional (a stub is
used when it is missing). Example:

    python streaming_e2e.py --app ~/streaming-laser --link ./virtual_link \\
        --channel cable --bitrate 3 --seconds 6 --dilation 25
"""
import argparse
import importlib
import os
import re
import subprocess
import sys
import threading
import time
import types

import numpy as np

# ------------------------------------------------------------ app imports
def install_qt_stub():
    """Minimal PySide6.QtCore (QObject, Signal) so the receiver worker runs
    without Qt installed."""
    # The receiver worker emits Qt signals; without a Qt event loop they never
    # arrive, so the stub is the default. E2E_REAL_QT=1 uses real PySide6.
    if os.environ.get("E2E_REAL_QT") == "1":
        try:
            import PySide6.QtCore  # noqa: F401
            return False
        except ImportError:
            pass

    class _Bound:
        def __init__(self):
            self._slots = []

        def connect(self, fn):
            self._slots.append(fn)

        def emit(self, *a):
            for fn in list(self._slots):
                fn(*a)

    class Signal:
        def __init__(self, *types_):
            self._name = None

        def __set_name__(self, owner, name):
            self._name = "_sig_" + name

        def __get__(self, obj, owner=None):
            if obj is None:
                return self
            b = obj.__dict__.get(self._name)
            if b is None:
                b = obj.__dict__[self._name] = _Bound()
            return b

    class QObject:
        def __init__(self, *a, **k):
            pass

    qtcore = types.ModuleType("PySide6.QtCore")
    qtcore.QObject, qtcore.Signal = QObject, Signal
    qtcore.Slot = lambda *a, **k: (lambda f: f)
    pyside = types.ModuleType("PySide6")
    pyside.QtCore = qtcore
    sys.modules["PySide6"], sys.modules["PySide6.QtCore"] = pyside, qtcore
    return True


def import_app(app_dir):
    """Load the four app modules without running the packages' __init__
    (which pull in OpenCV, pyusb and the GUI)."""
    sys.path.insert(0, app_dir)
    for pkg in ("video", "transport"):
        m = types.ModuleType(pkg)
        m.__path__ = [os.path.join(app_dir, pkg)]
        sys.modules[pkg] = m
    enc = importlib.import_module("video.encoder")
    frag = importlib.import_module("video.fragmenter")
    udp = importlib.import_module("transport.udp_transport")
    rx = importlib.import_module("video.network_receiver_worker")
    return enc.VideoEncoder, frag.FrameFragmenter, udp.UDPTransport, rx.NetworkReceiverWorker


# ------------------------------------------------------- test video frames
BAR_BITS, BAR_W, BAR_H, BAR_Y = 16, 24, 24, 8

def make_frame(i, w, h, seed):
    """Moving gradient + moving box + fixed texture, frame number as barcode."""
    yy, xx = np.mgrid[0:h, 0:w]
    f = np.empty((h, w, 3), np.uint8)
    f[..., 0] = (xx + 3 * i) % 256
    f[..., 1] = (yy + 2 * i) % 256
    f[..., 2] = ((xx + yy) // 2 + 5 * i * (1 + seed)) % 256
    rng = np.random.default_rng(seed)
    tex = rng.integers(0, 40, (h, w, 1), dtype=np.uint8)
    f = np.clip(f.astype(np.int16) + tex - 20, 0, 255).astype(np.uint8)
    bx = int((w - 120) * (0.5 + 0.5 * np.sin(i / 15.0)))
    f[h // 2 - 60:h // 2 + 60, bx:bx + 120] = (255 * (seed & 1), 255, 0)
    f[0:BAR_Y * 2 + BAR_H, 0:BAR_BITS * BAR_W + 16] = 128
    for b in range(BAR_BITS):
        v = 255 if (i >> b) & 1 else 0
        f[BAR_Y:BAR_Y + BAR_H, 8 + b * BAR_W:8 + (b + 1) * BAR_W] = v
    return f


def read_barcode(f):
    i = 0
    for b in range(BAR_BITS):
        blk = f[BAR_Y + 4:BAR_Y + BAR_H - 4, 8 + b * BAR_W + 4:8 + (b + 1) * BAR_W - 4]
        if blk.mean() > 128:
            i |= 1 << b
    return i


def psnr(a, b):
    mse = np.mean((a.astype(np.float32) - b.astype(np.float32)) ** 2)
    return 99.0 if mse == 0 else 10 * np.log10(255.0 ** 2 / mse)


# ------------------------------------------------------------- one direction
class Direction:
    def __init__(self, name, board_port, pc_port, seed):
        self.name, self.board_port, self.pc_port, self.seed = name, board_port, pc_port, seed
        self.sent_t = {}          # frame number -> wall time sent
        self.sent_bytes = 0
        self.reference = {}       # frame number -> frame decoded from the sent packets
        self.decoded = {}         # frame number -> (wall time, PSNR vs reference, PSNR vs source)
        self.errors = []


def sender(d, args, VideoEncoder, FrameFragmenter, UDPTransport, w, h, n_frames):
    opts = {"profile": "main", "tune": "zerolatency",
            "b": str(args.bitrate * 1_000_000), "g": str(args.gop)}
    enc = VideoEncoder(width=w, height=h, fps=args.fps, codec="libx264", options=opts)
    tr = UDPTransport(host=args.host, port=d.board_port, chunk_size=1024, timeout=3.0)
    if not tr.connect():
        d.errors.append("sender could not connect")
        return
    frag = FrameFragmenter(tr.chunk_size)
    import av
    ref_dec = av.CodecContext.create("h264", "r")   # what a perfect network delivers
    frame_id = 0
    t0 = time.time()
    period = args.dilation / args.fps
    # one extra frame: the receiver's H.264 parser emits a frame only when the
    # next one starts, so the last frame sent is never displayed
    for i in range(n_frames + 1):
        for pkt in enc.encode_frame(make_frame(i, w, h, d.seed)):
            if not pkt:
                continue
            for p in ref_dec.parse(pkt):
                for fr in ref_dec.decode(p):
                    img = fr.to_ndarray(format="bgr24")
                    d.reference[read_barcode(img)] = img
            # MainWindow._send_packet()
            for data, idx, total in frag.fragment(pkt):
                tr.send_fragment(frame_id, data, idx, total)
                d.sent_bytes += len(data) + 6
            frame_id = (frame_id + 1) % 65536
        d.sent_t[i] = time.time()
        delay = t0 + (i + 1) * period - time.time()
        if delay > 0:
            time.sleep(delay)
    tr.disconnect()


def start_receiver(d, args, NetworkReceiverWorker, w, h):
    wk = NetworkReceiverWorker(args.host, d.pc_port, transport="udp", codec="h264")
    refs = {}

    def on_frame(img):
        t = time.time()
        i = read_barcode(img)
        if i not in refs:
            refs[i] = make_frame(i, w, h, d.seed)
        if i not in d.decoded:
            ref = d.reference.get(i)
            d.decoded[i] = (t, psnr(img, ref) if ref is not None else -1.0, psnr(img, refs[i]))

    wk.frame_decoded.connect(on_frame)
    wk.error.connect(lambda m: d.errors.append(m))
    th = threading.Thread(target=wk.start, daemon=True)
    th.start()
    return wk, th


# --------------------------------------------------------------------- main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("--app", required=True, help="streaming-laser checkout")
    ap.add_argument("--link", help="virtual_link binary to start (omit if already running)")
    ap.add_argument("--channel", default="cable", help="ideal | cable | weak | noisy | laser")
    ap.add_argument("--link-args", default="", help="extra virtual_link options, e.g. \"--nvar 0.5 --tau 0.01\"")
    ap.add_argument("--snr", type=float, help="override channel SNR (dB)")
    ap.add_argument("--host", default="127.0.0.1")
    ap.add_argument("--res", default="480p", choices=["480p", "720p", "1080p"])
    ap.add_argument("--fps", type=int, default=30)
    ap.add_argument("--bitrate", type=int, default=3, help="Mbps (app default 3)")
    ap.add_argument("--gop", type=int, default=30)
    ap.add_argument("--seconds", type=float, default=6, help="video length (link time)")
    ap.add_argument("--dilation", type=float, default=25, help="wall seconds per link second")
    ap.add_argument("--one-way", action="store_true", help="only PC A -> PC B")
    ap.add_argument("--min-frames", type=float, default=0.95, help="pass threshold (fraction decoded)")
    ap.add_argument("--min-psnr", type=float, default=60.0,
                    help="vs a perfect-network decode of the same packets (99 = identical)")
    args = ap.parse_args()

    stub = install_qt_stub()
    VideoEncoder, FrameFragmenter, UDPTransport, NetworkReceiverWorker = import_app(os.path.abspath(args.app))
    w, h = {"480p": (640, 480), "720p": (1280, 720), "1080p": (1920, 1080)}[args.res]
    n_frames = int(args.seconds * args.fps)

    link = None
    link_log = []
    if args.link:
        cmd = [args.link, "--channel", args.channel, "--bind", args.host]
        if args.snr is not None:
            cmd += ["--snr", str(args.snr)]
        cmd += ["--dilation", str(args.dilation)] + args.link_args.split()
        link = subprocess.Popen(cmd, stdout=subprocess.PIPE, stderr=subprocess.STDOUT, text=True)
        threading.Thread(target=lambda: [link_log.append(l.rstrip()) for l in link.stdout],
                         daemon=True).start()
        time.sleep(1.0)

    dirs = [Direction("PC A -> PC B", 9000, 9011, 1)]
    if not args.one_way:
        dirs.append(Direction("PC B -> PC A", 9010, 9001, 2))

    print(f"streaming-laser e2e: {args.res} {args.fps} fps, {args.bitrate} Mbps, GOP {args.gop}, "
          f"{n_frames} frames per direction, channel '{args.channel}', dilation x{args.dilation:g}"
          f"{' (Qt stub)' if stub else ''}")
    rx = [start_receiver(d, args, NetworkReceiverWorker, w, h) for d in dirs]
    time.sleep(0.3)
    t0 = time.time()
    tx = [threading.Thread(target=sender, args=(d, args, VideoEncoder, FrameFragmenter, UDPTransport, w, h, n_frames))
          for d in dirs]
    for t in tx:
        t.start()
    for t in tx:
        t.join()
    # let the link drain (queued frames + air time), in link time
    deadline = time.time() + args.dilation * 1.0 + 5
    while time.time() < deadline:
        if all(len(d.decoded) >= n_frames for d in dirs):
            break
        time.sleep(0.5)
    wall = time.time() - t0
    for wk, th in rx:
        wk.stop()
    if link:
        time.sleep(5.5)          # one more stats line from the link
        link.terminate()

    ok = True
    sim_speed = None
    for l in link_log:
        m = re.search(r"sim speed x([0-9.]+)", l)
        if m and float(m.group(1)) > 0:
            sim_speed = float(m.group(1))
    for d in dirs:
        got = sum(1 for i in d.decoded if i < n_frames)
        lat = sorted((d.decoded[i][0] - d.sent_t[i]) / args.dilation * 1e3
                     for i in d.decoded if i in d.sent_t)
        ps = [d.decoded[i][1] for i in d.decoded if i < n_frames]
        q = [d.decoded[i][2] for i in d.decoded if i < n_frames]
        rate = d.sent_bytes * 8 / args.seconds / 1e6
        frac = got / n_frames
        good = frac >= args.min_frames and ps and min(ps) >= args.min_psnr
        ok &= bool(good)
        print(f"\n[{'PASS' if good else 'FAIL'}] {d.name}: decoded {got}/{n_frames} frames ({100 * frac:.1f}%), "
              f"offered {rate:.2f} Mbit/s")
        if ps:
            same = sum(1 for p in ps if p >= 99)
            print(f"   {same}/{len(ps)} decoded frames identical to a perfect-network decode "
                  f"(PSNR vs that: min {min(ps):.1f} dB)")
            print(f"   picture quality vs the source (encoder only): mean {sum(q) / len(q):.1f} dB")
        if lat:
            print(f"   latency (link time) median {lat[len(lat) // 2]:.1f} ms, "
                  f"95% {lat[int(len(lat) * 0.95) - 1]:.1f} ms, max {lat[-1]:.1f} ms")
        missing = [i for i in range(n_frames) if i not in d.decoded]
        if missing:
            print(f"   missing frames: {missing[:20]}{' ...' if len(missing) > 20 else ''}")
        for e in d.errors[:5]:
            print("   receiver:", e)
    if sim_speed is not None:
        load = max(d.sent_bytes for d in dirs) * 8 / args.seconds / 4.8e6 * 1.02
        need = load / args.dilation
        print(f"\nlink load {100 * load:.0f}% of air time; sim ran at x{sim_speed:.3f}, "
              f"x{need:.3f} needed for real-time behaviour at this dilation"
              + ("" if sim_speed >= need * 1.2 else "  ** too slow: latency includes simulator backlog, raise --dilation **"))
    if link_log:
        print("\nvirtual_link (last report):")
        stats = [l for l in link_log if l.startswith("[board") and "tx=" in l]
        sims = [l for l in link_log if l.startswith("[sim]")]
        for l in stats[-2:] + sims[-1:]:
            print("  ", l)
    print(f"\nwall time {wall:.0f} s")
    print("RESULT:", "PASS" if ok else "FAIL")
    sys.exit(0 if ok else 1)


if __name__ == "__main__":
    main()
