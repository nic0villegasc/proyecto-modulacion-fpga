# Rebuild the RFSoC 4x2 design after repackaging the Manchester HLS IPs.
#   cd hw ; vivado -mode batch -source rebuild_bitstream.tcl
# Produces hw/design_1_wrapper.xsa (with bitstream) and timing/utilization
# reports in hw/reports/.

set proj_dir [file dirname [file normalize [info script]]]
open_project $proj_dir/hw.xpr

# Pick up the freshly packaged IPs (same VLNV, new contents/revision).
update_ip_catalog -rebuild
set mips [get_ips -quiet -filter {IPDEF =~ "*manchester*"}]
puts "Manchester IPs: $mips"
report_ip_status -name ip_status
upgrade_ip $mips
report_ip_status
# Force a regenerate even if Vivado thinks the IP revision did not change.
# (IPs inside a block design can only be reset through the .bd itself.)
set bd [get_files design_1.bd]
reset_target all $bd
generate_target all $bd

foreach r [get_runs -quiet -filter {NAME =~ "*manchester*"}] { reset_run $r }
reset_run synth_1
launch_runs impl_1 -to_step write_bitstream -jobs 8
wait_on_run impl_1

set st [get_property STATUS [get_runs impl_1]]
puts "impl_1 status: $st"
file mkdir $proj_dir/reports
open_run impl_1
report_timing_summary -max_paths 10 -file $proj_dir/reports/timing_summary.rpt
report_utilization -file $proj_dir/reports/utilization.rpt
set wns [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -setup]]
set whs [get_property SLACK [get_timing_paths -max_paths 1 -nworst 1 -hold]]
puts "TIMING: WNS=$wns WHS=$whs"

write_hw_platform -fixed -include_bit -force -file $proj_dir/design_1_wrapper.xsa
puts "XSA written: $proj_dir/design_1_wrapper.xsa"
close_project
