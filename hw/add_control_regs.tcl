# Connect the modem cores' AXI-Lite control registers (research control panel).
#   cd hw ; vivado -mode batch -source add_control_regs.tcl
# then:   vivado -mode batch -source rebuild_bitstream.tcl
#
# Run after the HLS cores were re-packaged with the s_axi_ctrl interface.
# Safe to run twice: it skips connections that already exist.
#
#   ps8_0_axi_periph M04 -> manchester_mod_0_0/s_axi_ctrl     0xA003_0000 (64K)
#   ps8_0_axi_periph M05 -> manchester_demod_0_0/s_axi_ctrl   0xA008_0000 (64K)
#
# The cores run on clk_dac0 (153.6 MHz); the PS side is pl_clk0 (99 MHz). The
# M04/M05 master ports are clocked by clk_dac0, so the interconnect inserts
# its own clock converters for the register path.

set proj_dir [file dirname [file normalize [info script]]]
open_project $proj_dir/hw.xpr

update_ip_catalog -rebuild
set mips [get_ips -quiet -filter {IPDEF =~ "*manchester*"}]
upgrade_ip $mips

open_bd_design [get_files design_1.bd]

# The re-packaged cores keep version 1.0, so upgrade_ip does nothing and the
# block design still holds the old cells (no s_axi_ctrl). Refresh them: try an
# in-place upgrade, else re-create each cell and reconnect its wires by name.
proc refresh_cell {name} {
    set c [get_bd_cells $name]
    if {[llength [get_bd_intf_pins -quiet $c/s_axi_ctrl]] > 0} { return $c }
    catch {upgrade_bd_cells $c}
    set c [get_bd_cells $name]
    if {[llength [get_bd_intf_pins -quiet $c/s_axi_ctrl]] > 0} { puts "upgraded $name"; return $c }
    set vlnv [get_property VLNV $c]
    # record, per pin, the far end (interface pins) or the net name (plain pins)
    set inets {}
    foreach p [get_bd_intf_pins -of_objects $c] {
        set n [get_bd_intf_nets -quiet -of_objects $p]
        if {[llength $n] == 0} { continue }
        foreach q [get_bd_intf_pins -quiet -of_objects $n] {
            if {[get_property PATH $q] ne [get_property PATH $p]} {
                lappend inets [get_property NAME $p] [get_property PATH $q]
            }
        }
    }
    set nets {}
    foreach p [get_bd_pins -of_objects $c] {
        set n [get_bd_nets -quiet -of_objects $p]
        if {[llength $n] > 0} { lappend nets [get_property NAME $p] [get_property NAME $n] }
    }
    puts "re-creating $name: interfaces $inets  nets $nets"
    delete_bd_objs $c
    set c [create_bd_cell -type ip -vlnv $vlnv $name]
    foreach {pin far} $inets {
        connect_bd_intf_net [get_bd_intf_pins $far] [get_bd_intf_pins $c/$pin]
    }
    foreach {pin netname} $nets {
        set n [get_bd_nets -quiet $netname]
        if {[llength $n] == 0} { error "net $netname of $name/$pin disappeared" }
        connect_bd_net -net $n [get_bd_pins $c/$pin]
    }
    puts "re-created $name ($vlnv)"
    return $c
}

set ic   [get_bd_cells ps8_0_axi_periph]
set mod  [refresh_cell manchester_mod_0_0]
set dem  [refresh_cell manchester_demod_0_0]
set clk  [get_bd_nets usp_rf_data_converter_0_clk_dac0]
set rstn [get_bd_nets rst_usp_rf_data_converter_0_153M_peripheral_aresetn]

foreach c [list $mod $dem] {
    if {[llength [get_bd_intf_pins -quiet $c/s_axi_ctrl]] == 0} {
        error "[get_property NAME $c] has no s_axi_ctrl port: re-package the HLS core first"
    }
}

if {[get_property CONFIG.NUM_MI $ic] < 6} {
    set_property CONFIG.NUM_MI 6 $ic
}

proc connect_once {ic m core} {
    set mp [get_bd_intf_pins $ic/${m}_AXI]
    if {[llength [get_bd_intf_nets -quiet -of_objects $mp]] == 0} {
        connect_bd_intf_net $mp [get_bd_intf_pins $core/s_axi_ctrl]
        puts "connected $m -> [get_property NAME $core]/s_axi_ctrl"
    }
}
connect_once $ic M04 $mod
connect_once $ic M05 $dem

foreach m {M04 M05} {
    set cp [get_bd_pins $ic/${m}_ACLK]
    set rp [get_bd_pins $ic/${m}_ARESETN]
    if {[llength [get_bd_nets -quiet -of_objects $cp]] == 0} { connect_bd_net -net $clk $cp }
    if {[llength [get_bd_nets -quiet -of_objects $rp]] == 0} { connect_bd_net -net $rstn $rp }
}

# Addresses (fixed so the firmware's modem_regmap.h stays valid)
set ps_data [get_bd_addr_spaces zynq_ultra_ps_e_0/Data]
foreach {core base} [list $mod 0xA0030000 $dem 0xA0080000] {
    set blk [get_bd_addr_segs -quiet $core/s_axi_ctrl/Reg]
    set seg [get_bd_addr_segs -quiet -of_objects $blk -filter {PATH =~ "/zynq_ultra_ps_e_0/*"}]
    if {[llength $seg] == 0} {
        assign_bd_address -offset $base -range 64K -target_address_space $ps_data $blk
    } else {
        set_property offset $base $seg
        set_property range 64K $seg
    }
}

validate_bd_design
save_bd_design
puts "CONTROL_REGS: OK"
foreach s [get_bd_addr_segs -of_objects $ps_data] {
    puts "  [get_property OFFSET $s]  [get_property RANGE $s]  [get_property NAME $s]"
}
close_project
