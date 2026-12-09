#!/usr/bin/env python3
"""
Build the SD-card boot image and the bitstream for JTAG, from the current
hw/design_1_wrapper.xsa, platform FSBL and app ELF. Run on the build PC after
regen_platform.py:

    python sw/make_boot.py            (needs bootgen: Vitis settings or PATH)

Outputs in sw/boot/:
    BOOT.BIN                 copy to the root of a FAT32 microSD, BOOT switch
                             on SD: FSBL -> PMU firmware -> bitstream -> app
    design_1_wrapper.bit     for sw/test/program_jtag.tcl
"""
import glob
import os
import shutil
import subprocess
import sys
import zipfile

SW = os.path.dirname(os.path.abspath(__file__))
REPO = os.path.dirname(SW)
OUT = os.path.join(SW, "boot")
XSA = os.path.join(REPO, "hw", "design_1_wrapper.xsa")
FSBL = os.path.join(SW, "platform", "export", "platform", "sw", "boot", "fsbl.elf")
APP = os.path.join(SW, "app_component", "build", "app_component.elf")


def find_pmufw():
    # A PMU firmware built for this platform, if any; else the prebuilt one
    # Vitis ships with the platform (generic ZynqMP PMUFW of this release).
    plat = os.path.join(SW, "platform")
    built = [p for p in glob.glob(os.path.join(plat, "**", "pmufw.elf"), recursive=True)
             if os.sep + "qemu" + os.sep not in p]
    if built:
        return built[0], "built for this platform"
    pre = glob.glob(os.path.join(plat, "export", "platform", "sw", "**", "qemu", "pmufw.elf"), recursive=True)
    if pre:
        return pre[0], "prebuilt (Vitis platform resources)"
    return None, None


def find_bootgen():
    for name in ("bootgen", "bootgen.bat"):
        p = shutil.which(name)
        if p:
            return p
    for root in (r"C:\AMDDesignTools", r"C:\Xilinx", "/tools/Xilinx", "/opt/Xilinx"):
        hits = sorted(glob.glob(os.path.join(root, "*", "Vitis", "bin", "bootgen*")))
        if hits:
            return hits[-1]
    return None


def main():
    os.makedirs(OUT, exist_ok=True)
    missing = [p for p in (XSA, FSBL, APP) if not os.path.exists(p)]
    if missing:
        sys.exit("missing: " + ", ".join(missing))
    with zipfile.ZipFile(XSA) as z:
        bits = [n for n in z.namelist() if n.endswith(".bit")]
        if not bits:
            sys.exit("no bitstream inside the XSA (write_hw_platform -include_bit)")
        bit = os.path.join(OUT, "design_1_wrapper.bit")
        with z.open(bits[0]) as src, open(bit, "wb") as dst:
            shutil.copyfileobj(src, dst)
    pmufw, how = find_pmufw()
    lines = ["the_ROM_image:", "{",
             "  [bootloader, destination_cpu=a53-0] " + FSBL.replace("\\", "/")]
    if pmufw:
        lines.append("  [pmufw_image] " + pmufw.replace("\\", "/"))
    lines += ["  [destination_device=pl] " + bit.replace("\\", "/"),
              "  [destination_cpu=a53-0, exception_level=el-3] " + APP.replace("\\", "/"),
              "}"]
    bif = os.path.join(OUT, "boot.bif")
    with open(bif, "w") as f:
        f.write("\n".join(lines) + "\n")
    bootgen = find_bootgen()
    if not bootgen:
        sys.exit("bootgen not found (source the Vitis settings script)")
    out = os.path.join(OUT, "BOOT.BIN")
    cmd = [bootgen, "-arch", "zynqmp", "-image", bif, "-o", out, "-w", "on"]
    print(" ".join(cmd))
    r = subprocess.run(cmd, shell=(os.name == "nt"))
    if r.returncode or not os.path.exists(out):
        sys.exit("bootgen failed")
    print(f"PMU firmware: {how or 'none (FSBL runs without it)'}")
    for p in (out, bit):
        print(f"BOOT_OK {p} ({os.path.getsize(p)} bytes)")


if __name__ == "__main__":
    main()
