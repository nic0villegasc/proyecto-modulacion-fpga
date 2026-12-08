# Regenerate the Vitis platform from hw/design_1_wrapper.xsa with this Vitis
# version, re-applying the BSP settings of the original platform, then build
# the platform and app_component.
#   vitis -s sw/regen_platform.py
# The old platform folder must be moved out of sw/ first (it holds BSP sources
# from an older Vitis whose CMake files no longer configure).
import os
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

client = vitis.create_client()
client.set_workspace(path=SW)

plat = client.create_platform_component(
    name="platform", hw_design=os.path.normpath(XSA), os="standalone",
    cpu="psu_cortexa53_0", domain_name=DOMAIN, generate_dtb=False)
dom = plat.get_domain(name=DOMAIN)
for lib in ("lwip220", "libmetal"):
    dom.set_lib(lib_name=lib)
for lib, params in LIB_CONFIG.items():
    for p, v in params.items():
        dom.set_config(option="lib", param=p, value=v, lib_name=lib)
plat.build()
print("PLATFORM_BUILD_DONE")

app = client.get_component(name="app_component")
app.build()
print("APP_BUILD_DONE")
vitis.dispose()
