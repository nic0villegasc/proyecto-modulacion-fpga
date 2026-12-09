#!/usr/bin/env python3
"""
Drive the two-board test from one Mac: board A on this Mac, board B on the
lab Windows PC, which is reached over ssh (OpenSSH server, PowerShell).

    Mac 192.168.1.125 --eth-- board A 192.168.1.10 ~~cables~~ board B 192.168.1.11 --eth-- Windows 192.168.1.126

Commands (run in this order the first time):
    check     what is ready on both PCs: IPs, firewall, USB-UART, JTAG, files, ping
    sdcard    fetch BOOT.BIN from the Windows build and copy it to a microSD
              mounted on this Mac (--volume /Volumes/NAME); board A boots from it
    program   JTAG-program board B from the Windows PC (BOOT switch on JTAG);
              its UART is captured meanwhile and the boot lines are checked
    uart      show both UART consoles, tagged [A]/[B], saved to sw/test/logs/
    link      link_test across the PCs: A->B, B->A, then both directions at once
    panel     send control-panel commands to both boards, e.g.
              panel status     panel set:osr:8     panel defaults   (':' = space)
    lab       the whole cable session in one go: check, control panel, packet
              test (1500 each way, both at once), bit-error sweep, received
              power. Everything lands in sw/test/logs/lab_<time>/ (summary.json
              is what the deck reads: deck/lab_results.py)
    ber       bit-error sweep with the boards' built-in PRBS test: for each bit
              rate (--osr-list) and amplitude (--amp-list) run --seconds, both
              directions at once; table + CSV in sw/test/logs/

Standard library only on the Mac (no pyserial needed); the Windows PC needs
Python with pyserial for the UART (`py -m pip install pyserial`).

Rehearse without boards against the simulator (both "PCs" are this machine):
    ./virtual_link --channel cable &
    python two_site.py --sim link --count 60
"""
import argparse
import csv
import datetime
import json
import os
import plistlib
import re
import shlex
import shutil
import subprocess
import sys
import threading
import time

HERE = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(os.path.dirname(HERE))

WIN_HOST = "microelectronica-win"
WIN_REPO = r"C:\Users\navillegas\Documents\GitHub\proyecto-modulacion-fpga"
WIN_PY = "py"
WIN_XSDB = r"C:\AMDDesignTools\2026.1\Vitis\bin\xsdb.bat"
BOOT_MARKERS = [("[board] DIP", "board id read from the DIP switches"),
                ("[mdio] PHY", "Ethernet PHY answers on MDIO"),
                ("Board IP", "lwIP up with its static IP"),
                ("Bridge Initialized", "UDP <-> DMA bridge running"),
                ("[control] web page", "control panel up (web page, UDP 9003, console)")]


# ------------------------------------------------------------------ sites
class Site:
    """One PC and the board cabled to it."""

    def __init__(self, name, board_ip, pc_ip, tx_port=9000, pc_port=9001, reg_port=9002, ctl_port=9003):
        self.name, self.board_ip, self.pc_ip = name, board_ip, pc_ip
        self.tx_port, self.pc_port, self.reg_port, self.ctl_port = tx_port, pc_port, reg_port, ctl_port

    def python(self, script, args):
        raise NotImplementedError


class LocalSite(Site):
    def popen(self, argv):
        return subprocess.Popen(argv, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, bufsize=1, cwd=REPO)

    def python(self, script, args):
        return self.popen([sys.executable, "-u", os.path.join(REPO, script)] + args)

    def describe(self):
        return f"{self.name} (this machine)"


class WinSite(Site):
    def __init__(self, *a, host=WIN_HOST, repo=WIN_REPO, py=WIN_PY, **k):
        super().__init__(*a, **k)
        self.host, self.repo, self.py = host, repo, py

    def ps(self, command, capture=True, timeout=None):
        """Run a PowerShell command on the Windows PC, in the repo folder."""
        full = f"Set-Location '{self.repo}'; {command}"
        argv = ["ssh", "-o", "BatchMode=yes", "-o", "ConnectTimeout=10", self.host, full]
        if capture:
            r = subprocess.run(argv, capture_output=True, text=True, timeout=timeout,
                               encoding="utf-8", errors="replace")
            return r.returncode, r.stdout + r.stderr
        return subprocess.Popen(argv, stdout=subprocess.PIPE, stderr=subprocess.STDOUT,
                                text=True, bufsize=1, encoding="utf-8", errors="replace")

    def python(self, script, args):
        return self.ps(f"& {self.py} -u {script.replace('/', chr(92))} {' '.join(args)}", capture=False)

    def describe(self):
        return f"{self.name} ({self.host})"


def make_sites(args):
    if args.sim:
        a = LocalSite("A", "127.0.0.1", "127.0.0.1", 9000, 9001, 9002, 9003)
        b = LocalSite("B", "127.0.0.1", "127.0.0.1", 9010, 9011, 9012, 9013)
    else:
        a = LocalSite("A", args.board_a, args.mac_ip)
        b = WinSite("B", args.board_b, args.win_ip, host=args.win, repo=args.win_repo, py=args.win_py)
    return a, b


# ------------------------------------------------------------------ helpers
class Checks:
    def __init__(self):
        self.rows = []

    def add(self, where, what, status, detail=""):
        self.rows.append((where, what, status, detail))
        mark = {"OK": "  ok ", "WARN": " warn", "FAIL": " FAIL", "INFO": "     "}[status]
        print(f"[{mark}] {where:3} {what}: {detail}", flush=True)

    def failed(self):
        return [r for r in self.rows if r[2] == "FAIL"]


def run(argv, timeout=20):
    try:
        r = subprocess.run(argv, capture_output=True, text=True, timeout=timeout)
        return r.returncode, r.stdout + r.stderr
    except (OSError, subprocess.TimeoutExpired) as e:
        return 1, str(e)


def pump(proc, tag, sink=None, log=None):
    """Copy a process's output, tagged, to stdout (and a list / file)."""
    for line in proc.stdout:
        line = line.rstrip("\r\n")
        print(f"{tag} {line}", flush=True)
        if sink is not None:
            sink.append(line)
        if log:
            log.write(line + "\n")
            log.flush()


def mac_interface_with(ip):
    rc, out = run(["ifconfig"])
    iface = None
    for line in out.splitlines():
        if line and not line[0].isspace():
            iface = line.split(":")[0]
        elif f"inet {ip} " in line:
            return iface
    return None


# ------------------------------------------------------------------ check
WIN_CHECK = r"""
function C($what, $status, $detail) { Write-Output "CHECK|$what|$status|$detail" }
C 'ssh' 'OK' $env:COMPUTERNAME
$ip = Get-NetIPAddress -AddressFamily IPv4 -IPAddress '{pc_ip}' -ErrorAction SilentlyContinue
if ($ip) { C 'PC address {pc_ip}' 'OK' $ip.InterfaceAlias }
else {
  $eth = (Get-NetAdapter -Physical | ? { $_.Status -eq 'Up' -and $_.InterfaceDescription -notmatch 'Wi-?Fi|Wireless' } | % Name) -join ', '
  C 'PC address {pc_ip}' 'FAIL' "not set; wired adapters up: $eth. Fix (admin PowerShell): New-NetIPAddress -InterfaceAlias '<adapter>' -IPAddress {pc_ip} -PrefixLength 24"
}
$py = (& {py} -c "import sys,serial;print(sys.executable, serial.__version__)" 2>&1) -join ' '
if ($LASTEXITCODE -eq 0) { C 'python + pyserial' 'OK' $py } else { C 'python + pyserial' 'FAIL' "$py  -> py -m pip install pyserial" }
$exe = (& {py} -c "import sys;print(sys.executable)" 2>$null)
$rule = Get-NetFirewallApplicationFilter -ErrorAction SilentlyContinue | ? { $_.Program -eq $exe } | Get-NetFirewallRule | ? { $_.Direction -eq 'Inbound' -and $_.Enabled -eq 'True' -and $_.Action -eq 'Allow' }
$prule = Get-NetFirewallPortFilter -Protocol UDP -ErrorAction SilentlyContinue | ? { $_.LocalPort -contains '9001' } | Get-NetFirewallRule | ? { $_.Direction -eq 'Inbound' -and $_.Enabled -eq 'True' -and $_.Action -eq 'Allow' }
if ($prule) { C 'firewall: inbound UDP 9001' 'OK' (($prule | % DisplayName | Select -Unique) -join ', ') }
elseif ($rule) { C 'firewall: inbound UDP 9001' 'OK' ("python allowed: " + (($rule | % DisplayName | Select -Unique) -join ', ')) }
else { C 'firewall: inbound UDP 9001' 'FAIL' "no allow rule; programs started over ssh cannot show the firewall prompt, so the board's packets would be dropped. Fix (admin PowerShell): New-NetFirewallRule -DisplayName rfsoc-udp-9001 -Direction Inbound -Protocol UDP -LocalPort 9001 -Action Allow" }
foreach ($f in 'sw\boot\design_1_wrapper.bit','sw\boot\BOOT.BIN','sw\app_component\build\app_component.elf','sw\platform\hw\sdt\psu_init.tcl') {
  if (Test-Path $f) { C "file $f" 'OK' ((Get-Item $f).LastWriteTime.ToString('yyyy-MM-dd HH:mm')) } else { C "file $f" 'FAIL' 'missing: build it (sw/make_boot.py)' }
}
if (Test-Path '{xsdb}') { C 'xsdb' 'OK' '{xsdb}' } else { C 'xsdb' 'FAIL' 'not found' }
$ports = (& {py} sw\test\uart_log.py --list 2>&1) -join '; '
C 'USB-UART ports' 'INFO' $ports
"""

WIN_JTAG_PROBE = r"""
$t = Join-Path $env:TEMP 'rfsoc_probe.tcl'
Set-Content $t -Encoding ascii -Value "connect`nputs PROBE[targets -filter {name =~ `"APU*`"} -target-properties]`nputs [targets]`ndisconnect`nexit"
$o = (& '{xsdb}' $t 2>&1) -join "`n"
if ($o -match 'PROBE\{') { Write-Output 'CHECK|JTAG: RFSoC (APU target)|OK|found' }
else { Write-Output "CHECK|JTAG: RFSoC (APU target)|FAIL|not on the JTAG chain (board off / USB cable / driver)" }
($o -split "`n") | ? { $_ -match '^\s+\d+\s' } | % { Write-Output "CHECK|JTAG chain|INFO|$($_.Trim())" }
"""


def cmd_check(args, a, b):
    ck = Checks()
    if args.sim:
        print("--sim: nothing to check on real hardware")
        return 0
    # ---- Mac
    iface = mac_interface_with(a.pc_ip)
    if iface:
        ck.add("A", f"PC address {a.pc_ip}", "OK", iface)
    else:
        rc, out = run(["networksetup", "-listallnetworkservices"])
        svcs = [s for s in out.splitlines()[1:] if re.search(r"ethernet|lan|usb|thunderbolt", s, re.I)]
        ck.add("A", f"PC address {a.pc_ip}", "FAIL",
               f"not set on any interface. Plug the USB/Thunderbolt Ethernet adapter, then: "
               f"networksetup -setmanual \"<service>\" {a.pc_ip} 255.255.255.0  (services: {', '.join(svcs) or 'none found'})")
    rc, out = run(["/usr/libexec/ApplicationFirewall/socketfilterfw", "--getglobalstate"])
    if "enabled" in out.lower():
        ck.add("A", "macOS firewall", "WARN",
               f"on: the first link/video test makes macOS ask to allow incoming connections for "
               f"{os.path.realpath(sys.executable)}; click Allow (or turn the firewall off for the test)")
    else:
        ck.add("A", "macOS firewall", "OK", "off")
    rc, out = run([sys.executable, os.path.join(HERE, "uart_log.py"), "--list"])
    ports = [l for l in out.splitlines() if l.strip()]
    ck.add("A", "USB-UART", "OK" if ports else "WARN",
           "; ".join(ports) if ports else "no FTDI port yet (board A off or USB cable not plugged)")
    local_boot = os.path.join(REPO, "sw", "boot", "BOOT.BIN")
    ck.add("A", "BOOT.BIN on this Mac", "OK" if os.path.exists(local_boot) else "INFO",
           local_boot if os.path.exists(local_boot) else "not fetched yet (two_site.py sdcard does it)")
    rc, _ = run(["ping", "-c", "1", "-t", "2", a.board_ip])
    ck.add("A", f"ping board A {a.board_ip}", "OK" if rc == 0 else "WARN",
           "answers" if rc == 0 else "no answer (fine until the board is booted and cabled)")
    # ---- Windows
    script = WIN_CHECK.replace("{pc_ip}", b.pc_ip).replace("{py}", b.py).replace("{xsdb}", args.win_xsdb)
    if args.jtag_probe:
        script += WIN_JTAG_PROBE.replace("{xsdb}", args.win_xsdb)
    script += f"\n$p = Test-Connection -Count 1 -Quiet {b.board_ip}\n" \
              f"if ($p) {{ C 'ping board B {b.board_ip}' 'OK' 'answers' }} else {{ C 'ping board B {b.board_ip}' 'WARN' 'no answer (fine until the board is booted and cabled)' }}\n"
    try:
        rc, out = b.ps(script, timeout=180)
    except subprocess.TimeoutExpired:
        rc, out = 1, "timeout"
    seen = False
    for line in out.splitlines():
        if line.startswith("CHECK|"):
            _, what, status, detail = (line.split("|", 3) + [""])[:4]
            ck.add("B", what, status, detail)
            seen = True
    if not seen:
        ck.add("B", f"ssh {b.host}", "FAIL", out.strip()[-300:])
    bad = ck.failed()
    print(f"\n{len(bad)} blocking item(s)" + (":" if bad else " - ready."))
    for where, what, _, detail in bad:
        print(f"  - {where} {what}: {detail}")
    return 1 if bad else 0


# ------------------------------------------------------------------ sdcard
def cmd_sdcard(args, a, b):
    dst_dir = os.path.join(REPO, "sw", "boot")
    os.makedirs(dst_dir, exist_ok=True)
    local = os.path.join(dst_dir, "BOOT.BIN")
    if not args.sim and not args.no_fetch:
        remote = f"{b.host}:{b.repo.replace(chr(92), '/')}/sw/boot/BOOT.BIN"
        print(f"fetching {remote}")
        rc, out = run(["scp", "-q", "-o", "BatchMode=yes", remote, local], timeout=120)
        if rc:
            print("FAIL could not fetch BOOT.BIN:", out.strip())
            return 1
    if not os.path.exists(local):
        print("FAIL no BOOT.BIN at", local)
        return 1
    print(f"BOOT.BIN {os.path.getsize(local)} bytes, "
          f"{datetime.datetime.fromtimestamp(os.path.getmtime(local)):%Y-%m-%d %H:%M}")
    if not args.volume:
        vols = [v for v in os.listdir("/Volumes") if v != "Macintosh HD"] if os.path.isdir("/Volumes") else []
        print("No --volume given. Mounted volumes:", ", ".join(vols) or "none")
        print("Insert the microSD (FAT32) and rerun with --volume /Volumes/<NAME>")
        return 0
    rc, out = run(["diskutil", "info", "-plist", args.volume])
    try:
        info = plistlib.loads(out.encode())
    except Exception:
        print("FAIL", args.volume, "is not a mounted volume")
        return 1
    fs = info.get("FilesystemType", "")
    internal = info.get("Internal", True) and not info.get("RemovableMedia", False)
    size_gb = info.get("TotalSize", 0) / 1e9
    print(f"{args.volume}: {fs}, {size_gb:.1f} GB, {'internal' if internal else 'removable'}")
    if fs != "msdos":
        print("FAIL the card must be FAT32 (MS-DOS). Format it with Disk Utility "
              "(MS-DOS (FAT), Master Boot Record) and rerun.")
        return 1
    if internal:
        print("FAIL refusing to write to an internal disk")
        return 1
    shutil.copyfile(local, os.path.join(args.volume, "BOOT.BIN"))
    os.sync()
    print(f"copied BOOT.BIN to {args.volume}. Eject it (diskutil eject {shlex.quote(args.volume)}), "
          f"put it in board A, BOOT switch on SD, power on.")
    return 0


# ------------------------------------------------------------------ uart
def uart_proc(site, seconds, args):
    extra = ["--seconds", str(seconds)] if seconds else []
    if isinstance(site, WinSite):
        return site.python("sw/test/uart_log.py", extra)
    port = ["--port", args.mac_uart] if args.mac_uart else []
    return site.python("sw/test/uart_log.py", extra + port)


def cmd_uart(args, a, b):
    if args.sim:
        print("--sim: no UARTs")
        return 0
    logdir = os.path.join(HERE, "logs")
    os.makedirs(logdir, exist_ok=True)
    stamp = time.strftime("%Y%m%d_%H%M%S")
    threads = []
    procs = []
    for site in ((a, b) if args.site == "both" else (a,) if args.site == "A" else (b,)):
        p = uart_proc(site, args.seconds, args)
        procs.append(p)
        log = open(os.path.join(logdir, f"uart_{site.name}_{stamp}.log"), "w")
        t = threading.Thread(target=pump, args=(p, f"[{site.name}]", None, log), daemon=True)
        t.start()
        threads.append(t)
    print(f"logging to {logdir}/uart_*_{stamp}.log (Ctrl-C to stop)")
    try:
        for p in procs:
            p.wait()
    except KeyboardInterrupt:
        for p in procs:
            p.terminate()
    return 0


# ------------------------------------------------------------------ program
def cmd_program(args, a, b):
    if args.sim:
        print("--sim: nothing to program")
        return 0
    print("Board B: BOOT switch must be on JTAG. Starting its UART capture, then xsdb.")
    lines = []
    up = uart_proc(b, args.boot_wait + 40, args)
    ut = threading.Thread(target=pump, args=(up, "[B uart]", lines), daemon=True)
    ut.start()
    time.sleep(3)
    xp = b.ps(f"& '{args.win_xsdb}' sw/test/program_jtag.tcl", capture=False)
    xout = []
    pump(xp, "[B xsdb]", xout)
    xp.wait()
    if not any("PROGRAM_OK" in l for l in xout):
        print("\nFAIL programming board B (see [B xsdb] lines above)")
        up.terminate()
        return 1
    t0 = time.time()
    while time.time() - t0 < args.boot_wait and not all(any(m in l for l in lines) for m, _ in BOOT_MARKERS):
        time.sleep(0.5)
    up.terminate()
    print()
    ok = True
    for m, what in BOOT_MARKERS:
        hit = next((l for l in lines if m in l), None)
        ok &= hit is not None
        print(f"  [{'ok' if hit else 'MISSING'}] {what}: {hit or ''}")
    if not lines:
        print("  no UART output at all: wrong COM port? run: two_site.py uart --site B")
    print("\nRESULT:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


# ------------------------------------------------------------------ link
def lt_args(args, d):
    out = ["--count", str(args.count), "--direction", str(d), "--margin", str(args.margin)]
    if args.sizes:
        out += ["--sizes", args.sizes]
    return out


def start_receiver(rx_site, d, args):
    p = rx_site.python("sw/test/link_test.py",
                       ["--recv-only", "--rx", rx_site.board_ip,
                        "--pc-port", str(rx_site.pc_port), "--register-port", str(rx_site.reg_port)]
                       + lt_args(args, d))
    lines = []
    while True:
        line = p.stdout.readline()
        if not line:
            break
        line = line.rstrip()
        lines.append(line)
        print(f"[{rx_site.name} rx] {line}", flush=True)
        if line.startswith("LISTENING"):
            break
    t = threading.Thread(target=pump, args=(p, f"[{rx_site.name} rx]", lines), daemon=True)
    t.start()
    return p, t, lines


def start_sender(tx_site, d, args):
    p = tx_site.python("sw/test/link_test.py",
                       ["--send-only", "--tx", tx_site.board_ip, "--tx-port", str(tx_site.tx_port)]
                       + lt_args(args, d))
    t = threading.Thread(target=pump, args=(p, f"[{tx_site.name} tx]"), daemon=True)
    t.start()
    return p, t


def run_link(pairs, args):
    """pairs: list of (tx_site, rx_site, direction id); all run at once."""
    rx = [start_receiver(r, d, args) for _t, r, d in pairs]
    time.sleep(1.0)
    tx = [start_sender(t, d, args) for t, _r, d in pairs]
    for p, t in tx:
        p.wait()
        t.join()
    results = []
    for (p, t, lines), (ts, rs, d) in zip(rx, pairs):
        p.wait()
        t.join()
        ok = any(l.strip() == "RESULT: PASS" for l in lines)
        summary = next((l.strip() for l in lines if l.strip().startswith("sent ")), "no result")
        results.append((f"{ts.name} -> {rs.name}", ok, summary))
    return results


def cmd_link(args, a, b):
    tests = [("A -> B", [(a, b, 0)]), ("B -> A", [(b, a, 1)]), ("both at once", [(a, b, 0), (b, a, 1)])]
    if args.only:
        tests = [t for t in tests if t[0].replace(" ", "").lower() == args.only.replace(" ", "").lower()]
    table = []
    for name, pairs in tests:
        print(f"\n===== {name}: {args.count} packets per direction")
        for direction, ok, summary in run_link(pairs, args):
            table.append((name, direction, ok, summary))
    print("\n===== summary")
    for name, direction, ok, summary in table:
        print(f"  [{'PASS' if ok else 'FAIL'}] {name:13} {direction}: {summary}")
    ok = all(r[2] for r in table)
    print("RESULT:", "PASS" if ok else "FAIL")
    return 0 if ok else 1


# ------------------------------------------------------------------ control panel
def panel(site, commands):
    """Run sw/test/panel.py at the site; returns {command: reply or None}."""
    p = site.python("sw/test/panel.py", [site.board_ip, "--port", str(site.ctl_port)]
                    + [c.replace(" ", ":") for c in commands])
    out, cur, buf = {}, None, []
    for line in p.stdout:
        line = line.rstrip("\r\n")
        if line.startswith("BEGIN "):
            cur, buf = line[6:], []
        elif line == "END" and cur is not None:
            text = "\n".join(buf)
            out[cur] = None if text.startswith("NO REPLY") else text
            cur = None
        elif cur is not None:
            buf.append(line)
    p.wait()
    return out


def both(a, b, commands):
    """Same commands on both boards at once (board B is a few seconds away over ssh)."""
    res = {}
    ts = [threading.Thread(target=lambda s=s: res.__setitem__(s.name, panel(s, commands))) for s in (a, b)]
    for t in ts:
        t.start()
    for t in ts:
        t.join()
    return res[a.name], res[b.name]


def cmd_panel(args, a, b):
    cmds = args.cmd or ["status"]
    ra, rb = both(a, b, [c.replace(":", " ") for c in cmds])
    ok = True
    for site, r in ((a, ra), (b, rb)):
        for c in cmds:
            c = c.replace(":", " ")
            text = r.get(c)
            print(f"===== board {site.name} ({site.board_ip}): {c}")
            print(text if text is not None else "  NO REPLY (board off / wrong IP / firmware without the control panel)")
            ok = ok and text is not None
    return 0 if ok else 1


def ber_one(a, b, osr, amp, seconds):
    """One sweep point; returns rows for A->B (read at B) and B->A (read at A)."""
    # receivers stay in test mode the whole sweep: a data frame reaching a receiver
    # with test_rx off goes to the DMA, which blocks the demodulator if that path stalls
    # two phases: both receivers in test mode (and confirmed) before any transmitter starts
    pre = ["set test_rx 1"]
    ra0, rb0 = both(a, b, pre)
    for site, r in ((a, ra0), (b, rb0)):
        if r.get(pre[0]) is None:
            raise RuntimeError(f"board {site.name} does not answer")
    setup = [f"set osr {osr}", f"set tx_amp {amp}", "set test_tx 1", "reset"]
    ra, rb = both(a, b, setup)
    for site, r in ((a, ra), (b, rb)):
        bad = [c for c in setup if r.get(c) is None or r[c].startswith("error")]
        if bad:
            raise RuntimeError(f"board {site.name}: {bad[0]!r} -> {r.get(bad[0])!r}")
    time.sleep(seconds)
    for _ in range(3):                      # a lost UDP reply must not end the session
        ja, jb = both(a, b, ["json"])
        if ja.get("json") and jb.get("json"):
            break
    rows = []
    for tx, rx, j_tx, j_rx in ((a, b, ja, jb), (b, a, jb, ja)):
        st_rx = json.loads(j_rx["json"])
        st_tx = json.loads(j_tx["json"])
        c = st_rx["counters"]
        bits, errs = c["test_bits"], c["test_errors"]
        rows.append({"direction": f"{tx.name}->{rx.name}", "osr": osr, "bit_rate_mbps": 153.6 / (2 * osr),
                     "tx_amp": amp, "seconds": seconds, "frames_sent": st_tx["counters"]["tx_frames"],
                     "frames_checked": c["test_frames"],
                     # sent - checked: robust; the core's gap count (test_lost) is inflated when
                     # bit errors hit a frame's sequence number, so it is kept only for reference
                     "frames_lost": max(0, st_tx["counters"]["tx_frames"] - c["test_frames"]),
                     "frames_lost_seq": c["test_lost"],
                     "bits": bits, "bit_errors": errs,
                     "ber": (errs / bits) if bits else None,
                     "ber_upper95": (3.0 / bits) if bits and errs == 0 else None,
                     "rx_power": st_rx["rx_power"], "hdr_rejects": c["hdr_rejects"]})
    return rows


def run_sweep(args, a, b):
    osrs = [int(x) for x in args.osr_list.split(",")]
    amps = [int(x) for x in args.amp_list.split(",")]
    rows = []
    try:
        for osr in osrs:
            for amp in amps:
                print(f"\n===== {153.6 / (2 * osr):.2f} Mbit/s (osr {osr}), tx_amp {amp}: {args.seconds:.0f} s", flush=True)
                for r in ber_one(a, b, osr, amp, args.seconds):
                    rows.append(r)
                    ber = ("%.1e" % r["ber"]) if r["ber"] else ("0 (< %.0e)" % r["ber_upper95"] if r["bits"] else "no data")
                    print(f"  {r['direction']}: sent {r['frames_sent']}, checked {r['frames_checked']}, "
                          f"lost {r['frames_lost']}, bits {r['bits']}, errors {r['bit_errors']}, BER {ber}, "
                          f"rx power {r['rx_power']}", flush=True)
    finally:
        print("\nstopping test transmitters, then defaults on both boards")
        both(a, b, ["set test_tx 0"])
        time.sleep(1.0)
        both(a, b, ["defaults"])
    return rows


def write_csv(path, rows):
    if rows:
        with open(path, "w", newline="") as f:
            w = csv.DictWriter(f, fieldnames=list(rows[0].keys()))
            w.writeheader()
            w.writerows(rows)
        print("saved", path)


class Tee:
    """Copy stdout to a file as well."""
    def __init__(self, path):
        self.f, self.out = open(path, "w"), sys.stdout

    def write(self, t):
        self.out.write(t)
        self.f.write(t)

    def flush(self):
        self.out.flush()
        self.f.flush()


def cmd_lab(args, a, b):
    stamp = datetime.datetime.now().strftime("%Y%m%d_%H%M%S")
    out = os.path.join(HERE, "logs", f"lab_{stamp}{'_sim' if args.sim else ''}")
    os.makedirs(out, exist_ok=True)
    sys.stdout = Tee(os.path.join(out, "session.log"))
    summary = {"time": stamp, "sim": args.sim, "board_a": a.board_ip, "board_b": b.board_ip, "steps": {}}

    def save():
        with open(os.path.join(out, "summary.json"), "w") as f:
            json.dump(summary, f, indent=2)

    print(f"===== lab session {stamp}: results in {out}")
    # 1. both boards answer, with the control-panel firmware
    print("\n===== 1. control panel on both boards")
    ra, rb = both(a, b, ["defaults", "json"])
    alive = {}
    for site, r in ((a, ra), (b, rb)):
        j = r.get("json")
        alive[site.name] = j is not None
        print(f"  board {site.name} {site.board_ip}: " + ("answers" if j else "NO REPLY on UDP 9003"))
        if j:
            summary.setdefault("boards", {})[site.name] = json.loads(j)
    summary["steps"]["panel"] = all(alive.values())
    save()
    if not all(alive.values()):
        print("STOP: a board does not answer on UDP 9003. Is it powered, booted with the new image, "
              "cabled to its PC, and is the PC on 192.168.1.x? Try: two_site.py check")
        return 1

    # 2. network packets through the bridge (the real data path), board counters
    time.sleep(0.5)                       # test frames still in the air must not count as data
    print(f"\n===== 2. packets: {args.count} each way, both directions at once")
    both(a, b, ["reset"])
    results = run_link([(a, b, 0), (b, a, 1)], args)
    time.sleep(1.0)
    ja, jb = both(a, b, ["json"])
    ca, cb = json.loads(ja["json"])["counters"], json.loads(jb["json"])["counters"]
    link = {}
    for name, tx, rx in (("A->B", ca, cb), ("B->A", cb, ca)):
        sent = tx["udp_in"] - tx["udp_in_drop"]
        got = rx["udp_out"]
        link[name] = {"sent": sent, "received": got, "tx_dropped": tx["udp_in_drop"],
                      "crc_errors": rx["crc_errors"], "hdr_rejects": rx["hdr_rejects"],
                      "lost_pct": 100.0 * (1 - got / sent) if sent else None}
        print(f"  {name}: sent {sent} (dropped at PC side {tx['udp_in_drop']}), received {got}, "
              f"lost {link[name]['lost_pct']:.2f} %, crc errors {rx['crc_errors']}" if sent else f"  {name}: nothing sent")
    for direction, ok, text in results:
        print(f"  link_test {direction}: {'PASS' if ok else 'FAIL'}  {text}")
    summary["link"] = link
    summary["steps"]["link"] = all(ok for _d, ok, _t in results)
    save()

    # 3. bit-error sweep: bit rate x amplitude
    print("\n===== 3. bit-error sweep")
    rows = run_sweep(args, a, b)
    write_csv(os.path.join(out, "ber.csv"), rows)
    summary["ber"] = rows
    summary["steps"]["ber"] = bool(rows) and all(r["bits"] > 0 for r in rows)
    save()

    # 4. received power at the default setting, plus final status of both boards
    print("\n===== 4. received power at the default settings (5 s of test frames) and final status")
    both(a, b, ["defaults", "test start"])
    time.sleep(5)
    ra, rb = both(a, b, ["status", "json"])
    both(a, b, ["test stop", "defaults"])
    summary["power_default"] = {s.name: json.loads(r["json"])["rx_power"] for s, r in ((a, ra), (b, rb)) if r.get("json")}
    print("  received power (ADC counts, mean 'carrier on' envelope):", summary["power_default"])
    for site, r in ((a, ra), (b, rb)):
        with open(os.path.join(out, f"status_{site.name}.txt"), "w") as f:
            f.write(r.get("status") or "no reply")
        print(f"--- board {site.name}\n{r.get('status')}")
    ok = all(summary["steps"].values())
    summary["result"] = "PASS" if ok else "FAIL"
    save()
    print(f"\nRESULT: {summary['result']}   steps: {summary['steps']}")
    print(f"results: {out}")
    return 0 if ok else 1


def cmd_ber(args, a, b):
    os.makedirs(os.path.join(HERE, "logs"), exist_ok=True)
    rows = run_sweep(args, a, b)
    write_csv(os.path.join(HERE, "logs", datetime.datetime.now().strftime("ber_%Y%m%d_%H%M%S.csv")), rows)
    ok = bool(rows) and all(r["bits"] > 0 for r in rows)
    print("RESULT:", "PASS (every point carried test data)" if ok else "FAIL (some point carried no test data)")
    return 0 if ok else 1


# ------------------------------------------------------------------ main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["check", "sdcard", "program", "uart", "link", "panel", "ber", "lab"])
    ap.add_argument("cmd", nargs="*", help="panel: commands for both boards (':' = space)")
    ap.add_argument("--sim", action="store_true", help="both sites on this machine, boards = virtual_link")
    ap.add_argument("--win", default=WIN_HOST, help="ssh host of the Windows PC")
    ap.add_argument("--win-repo", default=WIN_REPO)
    ap.add_argument("--win-py", default=WIN_PY)
    ap.add_argument("--win-xsdb", default=WIN_XSDB)
    ap.add_argument("--board-a", default="192.168.1.10")
    ap.add_argument("--board-b", default="192.168.1.11")
    ap.add_argument("--mac-ip", default="192.168.1.125")
    ap.add_argument("--win-ip", default="192.168.1.126")
    ap.add_argument("--mac-uart", help="UART device of board A (default: auto)")
    ap.add_argument("--jtag-probe", action="store_true", help="check: also look for the RFSoC on the Windows JTAG chain")
    ap.add_argument("--volume", help="sdcard: mounted microSD, e.g. /Volumes/BOOT")
    ap.add_argument("--no-fetch", action="store_true", help="sdcard: use the BOOT.BIN already in sw/boot")
    ap.add_argument("--site", default="both", choices=["A", "B", "both"], help="uart: which board")
    ap.add_argument("--seconds", type=float, default=0, help="uart: stop after this long")
    ap.add_argument("--boot-wait", type=float, default=20, help="program: seconds to wait for boot lines")
    ap.add_argument("--count", type=int, default=500, help="link: packets per direction")
    ap.add_argument("--sizes", help="link: comma list (default: random 13..1456)")
    ap.add_argument("--margin", type=float, help="link: pacing = airtime * margin (default 1.5; 60 with --sim)")
    ap.add_argument("--only", help="link: 'A->B', 'B->A' or 'both at once'")
    ap.add_argument("--osr-list", default="16,12,8", help="ber: osr values (16 = 4.8, 12 = 6.4, 8 = 9.6 Mbit/s)")
    ap.add_argument("--amp-list", default="16384", help="ber: tx_amp values, e.g. 16384,8192,4096,2048")
    ap.add_argument("--ber-seconds", dest="ber_seconds", type=float, default=30, help="ber: seconds per point")
    args = ap.parse_args()
    if args.command == "lab":
        if args.count == 500:
            args.count = 1500
        if args.amp_list == "16384":
            args.amp_list = "16384,8192,4096,2048"
    if args.command in ("ber", "lab"):
        args.seconds = args.ber_seconds
    if args.margin is None:
        args.margin = 60.0 if args.sim else 1.5
    a, b = make_sites(args)
    print(f"site A: {a.describe()}, board {a.board_ip}:{a.tx_port}   "
          f"site B: {b.describe()}, board {b.board_ip}:{b.tx_port}")
    sys.exit({"check": cmd_check, "sdcard": cmd_sdcard, "program": cmd_program,
              "uart": cmd_uart, "link": cmd_link, "panel": cmd_panel, "ber": cmd_ber, "lab": cmd_lab}[args.command](args, a, b))


if __name__ == "__main__":
    main()
