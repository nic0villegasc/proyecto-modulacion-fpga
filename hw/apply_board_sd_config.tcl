# Make the PS SD0 settings match the RFSoC 4x2 board (RealDigital reference
# design): 4-bit microSD on MIO 13..16, 21, 22, card detect MIO 24, write
# protect MIO 25, no power-control pin, SD 2.0 (no 1.8 V level shifter).
# The old setting (8-bit on MIO 13..22, power on MIO 23, SD 3.0) drove the
# board's current-monitor I2C pins (MIO 18/19) and would make SD boot try the
# 1.8 V switch. Only SD boot needs this; JTAG boot works either way.
#   cd hw ; vivado -mode batch -source apply_board_sd_config.tcl
#   then: vivado -mode batch -source rebuild_bitstream.tcl
set proj_dir [file dirname [file normalize [info script]]]
open_project $proj_dir/hw.xpr
open_bd_design [get_files design_1.bd]
set ps [get_bd_cells -hierarchical -filter {VLNV =~ "*zynq_ultra_ps_e*"}]
puts "PS cell: $ps"
set_property -dict [list \
    CONFIG.PSU__SD0__PERIPHERAL__ENABLE {1} \
    CONFIG.PSU__SD0__DATA_TRANSFER_MODE {4Bit} \
    CONFIG.PSU__SD0__PERIPHERAL__IO {MIO 13 .. 16 21 22} \
    CONFIG.PSU__SD0__GRP_POW__ENABLE {0} \
    CONFIG.PSU__SD0__GRP_CD__ENABLE {1} \
    CONFIG.PSU__SD0__GRP_CD__IO {MIO 24} \
    CONFIG.PSU__SD0__GRP_WP__ENABLE {1} \
    CONFIG.PSU__SD0__GRP_WP__IO {MIO 25} \
    CONFIG.PSU__SD0__SLOT_TYPE {SD 2.0} \
] $ps
foreach p {DATA_TRANSFER_MODE PERIPHERAL__IO GRP_POW__ENABLE GRP_CD__IO GRP_WP__IO SLOT_TYPE} {
    puts "SD0 $p = [get_property CONFIG.PSU__SD0__$p $ps]"
}
validate_bd_design
save_bd_design
close_project
