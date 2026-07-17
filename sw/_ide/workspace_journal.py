# 2026-07-16T22:32:35.374045600
import vitis

client = vitis.create_client()
client.set_workspace(path="sw")

platform = client.create_platform_component(name = "platform",hw_design = "$COMPONENT_LOCATION/../../../../../AppData/Roaming/Xilinx/Vivado/hw/design_1_wrapper.xsa",os = "standalone",cpu = "psu_cortexa53_0",domain_name = "standalone_psu_cortexa53_0",architecture = "64-bit",compiler = "gcc")

platform = client.get_component(name="platform")
status = platform.build()

comp = client.create_app_component(name="app_component",platform = "$COMPONENT_LOCATION/../platform/export/platform/platform.xpfm",domain = "standalone_psu_cortexa53_0")

comp = client.get_component(name="app_component")
status = comp.import_files(from_loc="", files=["C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\LMK_display.c", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\LMK_display.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\LMX_display.c", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\LMX_display.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\main.c", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\main.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\platform.c", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\platform.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\platform_config.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\xrfclk.c", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\xrfclk.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\xrfclk_LMK_conf.h", "C:\Users\nicol\Documents\GitHub\rfsoc4x2_loopback\sw\src_code\xrfclk_LMX_conf.h"], is_skip_copy_sources = False)

status = platform.build()

comp = client.get_component(name="app_component")
comp.build()

status = platform.build()

comp.build()

vitis.dispose()

