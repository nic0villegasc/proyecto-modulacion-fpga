# Program one RFSoC 4x2 over JTAG (BOOT switch on JTAG) and start the firmware.
#   xsdb program_jtag.tcl [bitstream] [psu_init.tcl] [app.elf]
# Defaults are the repo's build outputs. Only ZynqMP targets are touched
# (PSU / PL / Cortex-A53), so other boards on the same PC (e.g. a Nexys) are
# left alone. If two RFSoC boards are on this PC, set RFSOC_JTAG_SERIAL to the
# wanted cable's serial (see "jtag targets").
set here [file dirname [file normalize [info script]]]
set repo [file normalize $here/../..]
set bit  [expr {[llength $argv] > 0 ? [lindex $argv 0] : "$repo/sw/boot/design_1_wrapper.bit"}]
set init [expr {[llength $argv] > 1 ? [lindex $argv 1] : "$repo/sw/platform/hw/sdt/psu_init.tcl"}]
set elf  [expr {[llength $argv] > 2 ? [lindex $argv 2] : "$repo/sw/app_component/build/app_component.elf"}]
foreach f [list $bit $init $elf] {
    if {![file exists $f]} { puts "PROGRAM_FAIL missing $f"; exit 1 }
}

connect
set cable_filter ""
if {[info exists ::env(RFSOC_JTAG_SERIAL)]} {
    set cable_filter " && jtag_cable_serial =~ \"*$::env(RFSOC_JTAG_SERIAL)*\""
}
proc pick {pattern} {
    global cable_filter
    set f "name =~ \"$pattern\"$cable_filter"
    set ids [targets -filter $f -target-properties]
    if {[llength $ids] == 0} {
        puts "PROGRAM_FAIL no '$pattern' target: is the RFSoC 4x2 powered and its USB-JTAG cable plugged in?"
        puts [targets]
        exit 1
    }
    if {[llength $ids] > 1} {
        puts "PROGRAM_FAIL more than one '$pattern' target: set RFSOC_JTAG_SERIAL"
        puts [targets]
        exit 1
    }
    targets -set -filter $f
}
puts "JTAG targets:"
puts [targets]

pick "APU*"
set mode [expr {[mrd -value 0xFF5E0200] & 0xf}]
if {$mode != 0} {
    puts "WARNING boot mode pins = $mode (0 = JTAG, 3 = SD0/microSD): set the BOOT switch to JTAG"
    puts "        and power-cycle, or an SD image may start instead of this download."
}
rst -system
after 2000
pick "PL"
puts "programming $bit"
fpga -file $bit
pick "APU*"
source $init
psu_init
after 500
psu_ps_pl_isolation_removal
after 500
psu_ps_pl_reset_config
catch {psu_protection}
pick "*A53*#0"
rst -processor
puts "downloading $elf"
dow $elf
con
puts "PROGRAM_OK [file tail $bit] + [file tail $elf] running on Cortex-A53 #0"
disconnect
exit 0
