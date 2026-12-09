# Regenerate the Vitis platform from hw/design_1_wrapper.xsa with this Vitis
# version, re-applying the BSP settings of the original platform, then build
# the platform and app_component.
#   vitis -s sw/regen_platform.py
# The old platform folder must be moved out of sw/ first (it holds BSP sources
# from an older Vitis whose CMake files no longer configure).
import os
import re
import shutil
import vitis

SW = os.path.dirname(os.path.abspath(__file__))
XSA = os.path.join(SW, "..", "hw", "design_1_wrapper.xsa")
DOMAIN = "standalone_psu_cortexa53_0"

# Settings that differed from the defaults in the original bsp.yaml.
LIB_CONFIG = {
    "xiltimer": {"XILTIMER_en_interval_timer": "true"},
    "lwip220": {
        "lwip220_mem_size": "524288",
        "lwip220_memp_n_pbuf": "1024",
        "lwip220_n_rx_descriptors": "512",
        "lwip220_n_tx_descriptors": "512",
        "lwip220_pbuf_pool_size": "3072",
    },
}

# Vitis 2026.1 workaround (two bugs in lwip220_v1_4/data/lwip220.yaml):
#  1. It starts with a UTF-8 BOM. pyesw opens yaml with the locale codec
#     (cp1252 on this Spanish Windows), the BOM becomes text before
#     "%YAML 1.2", the load fails silently and lwip220 is never indexed.
#  2. Its "depends" map lists emacps, axiethernet and emaclite; the 2026.1
#     validator reads a flat map as "all required", so a PS-GEM-only design
#     is rejected ("lwip220 Library is not valid for the given processor").
#     The anyOf form passes validation but bmcmake_metadata_xlnx.py then
#     treats "anyOf" as a driver name and generates no MAC config.
# Ship a copy without the BOM whose depends lists only emacps (this design's
# MAC), versioned v1_5 so it outranks the installed v1_4.
VITIS_ROOT = os.environ.get("XILINX_VITIS", r"C:\AMDDesignTools\2026.1\Vitis")
LWIP_SRC = os.path.join(VITIS_ROOT, "data", "embeddedsw", "ThirdParty",
                        "sw_services", "lwip220_v1_4")
ESW_REPO = os.path.join(SW, "esw_repo")
LWIP_DST = os.path.join(ESW_REPO, "ThirdParty", "sw_services", "lwip220_v1_5")


def _force_remove(func, path, _exc):
    os.chmod(path, 0o666)  # install files are read-only
    func(path)


def make_patched_lwip_repo():
    if os.path.isdir(LWIP_DST):
        shutil.rmtree(LWIP_DST, onerror=_force_remove)
    # copyfile: contents only, so the copy is writable
    shutil.copytree(LWIP_SRC, LWIP_DST, copy_function=shutil.copyfile)
    yml = os.path.join(LWIP_DST, "data", "lwip220.yaml")
    with open(yml, encoding="utf-8-sig", newline="") as f:  # drop BOM
        text = f.read()
    m = re.search(r"^depends:\r?\n((?:[ \t]+.*\r?\n)+)", text, re.M)
    if not m or "emacps:" not in m.group(1):
        raise SystemExit("lwip220.yaml depends block not as expected")
    out = "depends:\n    emacps:\n        - reg\n        - interrupts\n"
    text = text[:m.start()] + out + text[m.end():]
    with open(yml, "w", encoding="ascii", newline="\n") as f:
        f.write(text)
    print("patched", yml)


make_patched_lwip_repo()

try:
    client = vitis.create_client()
    client.set_workspace(path=SW)
    client.set_embedded_sw_repo(level="LOCAL", path=[ESW_REPO])

    plat = client.create_platform_component(
        name="platform", hw_design=os.path.normpath(XSA), os="standalone",
        cpu="psu_cortexa53_0", domain_name=DOMAIN, generate_dtb=False,
        is_pmufw_req=True)   # also build PMU firmware (for BOOT.BIN, sw/make_boot.py)
    dom = plat.get_domain(name=DOMAIN)
    BSP_YAML = os.path.join(SW, "platform", "psu_cortexa53_0", DOMAIN, "bsp",
                            "bsp.yaml")
    for lib in ("lwip220", "libmetal"):
        # libmetal arrives as an lwip220 dependency; adding it again errors out
        with open(BSP_YAML) as f:
            if re.search(r"^\s+%s:" % lib, f.read(), re.M):
                print("already in BSP:", lib)
                continue
        dom.set_lib(lib_name=lib)
    for lib, params in LIB_CONFIG.items():
        for p, v in params.items():
            dom.set_config(option="lib", param=p, value=v, lib_name=lib)
    plat.build()
    print("PLATFORM_BUILD_DONE")

    app = client.get_component(name="app_component")
    app.build()
    print("APP_BUILD_DONE")
finally:
    vitis.dispose()  # else the Vitis server outlives an error and locks the workspace
