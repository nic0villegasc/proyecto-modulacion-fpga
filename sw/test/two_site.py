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

Standard library only on the Mac (no pyserial needed); the Windows PC needs
Python with pyserial for the UART (`py -m pip install pyserial`).

Rehearse without boards against the simulator (both "PCs" are this machine):
    ./virtual_link --channel cable &
    python two_site.py --sim link --count 60
"""
import argparse
import datetime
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
                ("Bridge Initialized", "UDP <-> DMA bridge running")]


# ------------------------------------------------------------------ sites
class Site:
    """One PC and the board cabled to it."""

    def __init__(self, name, board_ip, pc_ip, tx_port=9000, pc_port=9001, reg_port=9002):
        self.name, self.board_ip, self.pc_ip = name, board_ip, pc_ip
        self.tx_port, self.pc_port, self.reg_port = tx_port, pc_port, reg_port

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
        a = LocalSite("A", "127.0.0.1", "127.0.0.1", 9000, 9001, 9002)
        b = LocalSite("B", "127.0.0.1", "127.0.0.1", 9010, 9011, 9012)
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


# ------------------------------------------------------------------ main
def main():
    ap = argparse.ArgumentParser(description=__doc__, formatter_class=argparse.RawDescriptionHelpFormatter)
    ap.add_argument("command", choices=["check", "sdcard", "program", "uart", "link"])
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
    args = ap.parse_args()
    if args.margin is None:
        args.margin = 60.0 if args.sim else 1.5
    a, b = make_sites(args)
    print(f"site A: {a.describe()}, board {a.board_ip}:{a.tx_port}   "
          f"site B: {b.describe()}, board {b.board_ip}:{b.tx_port}")
    sys.exit({"check": cmd_check, "sdcard": cmd_sdcard, "program": cmd_program,
              "uart": cmd_uart, "link": cmd_link}[args.command](args, a, b))


if __name__ == "__main__":
    main()
