vlib modelsim_lib/work
vlib modelsim_lib/msim

vlib modelsim_lib/msim/xilinx_vip
vlib modelsim_lib/msim/xpm
vlib modelsim_lib/msim/axi_infrastructure_v1_1_0
vlib modelsim_lib/msim/axi_vip_v1_1_23
vlib modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_23
vlib modelsim_lib/msim/xil_defaultlib
vlib modelsim_lib/msim/axi_lite_ipif_v3_1_0
vlib modelsim_lib/msim/interrupt_control_v3_2_0
vlib modelsim_lib/msim/axi_gpio_v2_0_38
vlib modelsim_lib/msim/generic_baseblocks_v2_1_2
vlib modelsim_lib/msim/axi_register_slice_v2_1_37
vlib modelsim_lib/msim/fifo_generator_v13_2_15
vlib modelsim_lib/msim/axi_data_fifo_v2_1_37
vlib modelsim_lib/msim/axi_crossbar_v2_1_39
vlib modelsim_lib/msim/proc_sys_reset_v5_0_17
vlib modelsim_lib/msim/axi_datamover_v5_1_38
vlib modelsim_lib/msim/axi_sg_v4_1_21
vlib modelsim_lib/msim/axi_dma_v7_1_38
vlib modelsim_lib/msim/smartconnect_v1_0
vlib modelsim_lib/msim/axis_infrastructure_v1_1_1
vlib modelsim_lib/msim/axis_clock_converter_v1_1_36
vlib modelsim_lib/msim/axi_protocol_converter_v2_1_38
vlib modelsim_lib/msim/axi_clock_converter_v2_1_36
vlib modelsim_lib/msim/blk_mem_gen_v8_4_13
vlib modelsim_lib/msim/axi_dwidth_converter_v2_1_38

vmap xilinx_vip modelsim_lib/msim/xilinx_vip
vmap xpm modelsim_lib/msim/xpm
vmap axi_infrastructure_v1_1_0 modelsim_lib/msim/axi_infrastructure_v1_1_0
vmap axi_vip_v1_1_23 modelsim_lib/msim/axi_vip_v1_1_23
vmap zynq_ultra_ps_e_vip_v1_0_23 modelsim_lib/msim/zynq_ultra_ps_e_vip_v1_0_23
vmap xil_defaultlib modelsim_lib/msim/xil_defaultlib
vmap axi_lite_ipif_v3_1_0 modelsim_lib/msim/axi_lite_ipif_v3_1_0
vmap interrupt_control_v3_2_0 modelsim_lib/msim/interrupt_control_v3_2_0
vmap axi_gpio_v2_0_38 modelsim_lib/msim/axi_gpio_v2_0_38
vmap generic_baseblocks_v2_1_2 modelsim_lib/msim/generic_baseblocks_v2_1_2
vmap axi_register_slice_v2_1_37 modelsim_lib/msim/axi_register_slice_v2_1_37
vmap fifo_generator_v13_2_15 modelsim_lib/msim/fifo_generator_v13_2_15
vmap axi_data_fifo_v2_1_37 modelsim_lib/msim/axi_data_fifo_v2_1_37
vmap axi_crossbar_v2_1_39 modelsim_lib/msim/axi_crossbar_v2_1_39
vmap proc_sys_reset_v5_0_17 modelsim_lib/msim/proc_sys_reset_v5_0_17
vmap axi_datamover_v5_1_38 modelsim_lib/msim/axi_datamover_v5_1_38
vmap axi_sg_v4_1_21 modelsim_lib/msim/axi_sg_v4_1_21
vmap axi_dma_v7_1_38 modelsim_lib/msim/axi_dma_v7_1_38
vmap smartconnect_v1_0 modelsim_lib/msim/smartconnect_v1_0
vmap axis_infrastructure_v1_1_1 modelsim_lib/msim/axis_infrastructure_v1_1_1
vmap axis_clock_converter_v1_1_36 modelsim_lib/msim/axis_clock_converter_v1_1_36
vmap axi_protocol_converter_v2_1_38 modelsim_lib/msim/axi_protocol_converter_v2_1_38
vmap axi_clock_converter_v2_1_36 modelsim_lib/msim/axi_clock_converter_v2_1_36
vmap blk_mem_gen_v8_4_13 modelsim_lib/msim/blk_mem_gen_v8_4_13
vmap axi_dwidth_converter_v2_1_38 modelsim_lib/msim/axi_dwidth_converter_v2_1_38

vlog -work xilinx_vip  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_axi4streampc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_axi4pc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/xil_common_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_pkg.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi4stream_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/axi_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/clk_vip_if.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/hdl/rst_vip_if.sv" \

vlog -work xpm  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_cdc/hdl/xpm_cdc.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_fifo/hdl/xpm_fifo.sv" \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_memory/hdl/xpm_memory.sv" \

vcom -work xpm  -93  \
"C:/AMDDesignTools/2026.1/Vivado/data/ip/xpm/xpm_VCOMP.vhd" \

vlog -work axi_infrastructure_v1_1_0  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl/axi_infrastructure_v1_1_vl_rfs.v" \

vlog -work axi_vip_v1_1_23  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/4d28/hdl/axi_vip_v1_1_vl_rfs.sv" \

vlog -work zynq_ultra_ps_e_vip_v1_0_23  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl/zynq_ultra_ps_e_vip_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_zynq_ultra_ps_e_0_0/sim/design_1_zynq_ultra_ps_e_0_0_vip_wrapper.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_block.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_por_fsm_top.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_bgt_fsm.v" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_device_rom.sv" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_por_fsm.sv" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_por_fsm_disabled.sv" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_tile_config.sv" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_constants_config.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_drp_arbiter.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_drp_arbiter_adc.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_register_decode.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_address_decoder.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_axi_lite_ipif.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_counter_f.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_pselect_f.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_slave_attachment.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_rf_wrapper.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_drp_control_top.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_drp_control.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_drp_access_ctrl.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_irq_req_ack.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_irq_sync.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0bufg_gt_ctrl.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_overvol_irq.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_powerup_state_irq.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_rst_cnt.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0_clk_detection.v" \
"../../../bd/design_1/ip/design_1_usp_rf_data_converter_0_0/synth/design_1_usp_rf_data_converter_0_0.v" \

vcom -work axi_lite_ipif_v3_1_0  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/de33/hdl/axi_lite_ipif_v3_1_rfs.vhd" \

vcom -work interrupt_control_v3_2_0  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/e2ca/hdl/interrupt_control_v3_2_rfs.vhd" \

vcom -work axi_gpio_v2_0_38  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6ccd/hdl/axi_gpio_v2_0_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_axi_gpio_0_0/sim/design_1_axi_gpio_0_0.vhd" \
"../../../bd/design_1/ip/design_1_axi_gpio_1_0/sim/design_1_axi_gpio_1_0.vhd" \

vlog -work generic_baseblocks_v2_1_2  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/0c28/hdl/generic_baseblocks_v2_1_rfs.v" \

vlog -work axi_register_slice_v2_1_37  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/8c55/hdl/axi_register_slice_v2_1_rfs.v" \

vlog -work fifo_generator_v13_2_15  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/084a/simulation/fifo_generator_vlog_beh.v" \

vcom -work fifo_generator_v13_2_15  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/084a/hdl/fifo_generator_v13_2_vh_sim_rfs.vhd" \

vlog -work fifo_generator_v13_2_15  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/084a/hdl/fifo_generator_v13_2_vl_sim_rfs.v" \

vlog -work axi_data_fifo_v2_1_37  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/a62a/hdl/axi_data_fifo_v2_1_vl_rfs.v" \

vlog -work axi_crossbar_v2_1_39  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/eea9/hdl/axi_crossbar_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_ps8_0_axi_periph_imp_xbar_0/sim/design_1_ps8_0_axi_periph_imp_xbar_0.v" \

vcom -work proc_sys_reset_v5_0_17  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/9438/hdl/proc_sys_reset_v5_0_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_rst_ps8_0_99M_0/sim/design_1_rst_ps8_0_99M_0.vhd" \
"../../../bd/design_1/ip/design_1_rst_usp_rf_data_converter_0_153M_0/sim/design_1_rst_usp_rf_data_converter_0_153M_0.vhd" \

vcom -work axi_datamover_v5_1_38  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/0f0c/hdl/axi_datamover_v5_1_rfs.vhd" \

vcom -work axi_sg_v4_1_21  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/b193/hdl/axi_sg_v4_1_rfs.vhd" \

vcom -work axi_dma_v7_1_38  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/5b02/hdl/axi_dma_v7_1_rfs.vhd" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/ip/design_1_axi_dma_0_0/sim/design_1_axi_dma_0_0.vhd" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_1/sim/bd_48ac_psr_aclk_0.vhd" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/sc_util_v1_0_vl_rfs.sv" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/0848/hdl/sc_switchboard_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_2/sim/bd_48ac_arsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_3/sim/bd_48ac_rsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_4/sim/bd_48ac_awsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_5/sim/bd_48ac_wsw_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_6/sim/bd_48ac_bsw_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/3d9a/hdl/sc_mmu_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_7/sim/bd_48ac_s00mmu_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/7785/hdl/sc_transaction_regulator_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_8/sim/bd_48ac_s00tr_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/3051/hdl/sc_si_converter_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_9/sim/bd_48ac_s00sic_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/852f/hdl/sc_axi2sc_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_10/sim/bd_48ac_s00a2s_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/sc_node_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_11/sim/bd_48ac_sarn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_12/sim/bd_48ac_srn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_13/sim/bd_48ac_sawn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_14/sim/bd_48ac_swn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_15/sim/bd_48ac_sbn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_16/sim/bd_48ac_s01mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_17/sim/bd_48ac_s01tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_18/sim/bd_48ac_s01sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_19/sim/bd_48ac_s01a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_20/sim/bd_48ac_sarn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_21/sim/bd_48ac_srn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_22/sim/bd_48ac_s02mmu_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_23/sim/bd_48ac_s02tr_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_24/sim/bd_48ac_s02sic_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_25/sim/bd_48ac_s02a2s_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_26/sim/bd_48ac_sawn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_27/sim/bd_48ac_swn_1.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_28/sim/bd_48ac_sbn_1.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/fca9/hdl/sc_sc2axi_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_29/sim/bd_48ac_m00s2a_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_30/sim/bd_48ac_m00arn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_31/sim/bd_48ac_m00rn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_32/sim/bd_48ac_m00awn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_33/sim/bd_48ac_m00wn_0.sv" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_34/sim/bd_48ac_m00bn_0.sv" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/c7d2/hdl/sc_exit_v1_0_vl_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/ip/ip_35/sim/bd_48ac_m00e_0.sv" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/bd_0/sim/bd_48ac.v" \

vcom -work smartconnect_v1_0  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.vhd" \

vlog -work smartconnect_v1_0  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/21d5/hdl/sc_ultralite_v1_0_rfs.sv" \

vlog -work xil_defaultlib  -incr -mfcu  -sv -L smartconnect_v1_0 -L axi_vip_v1_1_23 -L zynq_ultra_ps_e_vip_v1_0_23 -L xilinx_vip "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_smartconnect_0_0/sim/design_1_smartconnect_0_0.sv" \

vcom -work xil_defaultlib  -93  \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6bbd/hdl/vhdl/manchester_mod_0_bitselect_1ns_8ns_3ns_1_1_1.vhd" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6bbd/hdl/vhdl/manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W.vhd" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6bbd/hdl/vhdl/manchester_mod_0_regslice_both.vhd" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6bbd/hdl/vhdl/manchester_mod_0.vhd" \
"../../../bd/design_1/ip/design_1_manchester_mod_0_0_0/sim/design_1_manchester_mod_0_0_0.vhd" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6806/hdl/vhdl/manchester_demod_0_regslice_both.vhd" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/6806/hdl/vhdl/manchester_demod_0.vhd" \
"../../../bd/design_1/ip/design_1_manchester_demod_0_0_0/sim/design_1_manchester_demod_0_0_0.vhd" \

vlog -work axis_infrastructure_v1_1_1  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl/axis_infrastructure_v1_1_vl_rfs.v" \

vlog -work axis_clock_converter_v1_1_36  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/c5c7/hdl/axis_clock_converter_v1_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_axis_clock_converter_0_0/sim/design_1_axis_clock_converter_0_0.v" \
"../../../bd/design_1/ip/design_1_axis_clock_converter_1_0/sim/design_1_axis_clock_converter_1_0.v" \

vlog -work axi_protocol_converter_v2_1_38  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/b706/hdl/axi_protocol_converter_v2_1_vl_rfs.v" \

vlog -work axi_clock_converter_v2_1_36  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/efa9/hdl/axi_clock_converter_v2_1_vl_rfs.v" \

vlog -work blk_mem_gen_v8_4_13  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/59f9/simulation/blk_mem_gen_v8_4.v" \

vlog -work axi_dwidth_converter_v2_1_38  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../../hw.gen/sources_1/bd/design_1/ipshared/8ebb/hdl/axi_dwidth_converter_v2_1_vl_rfs.v" \

vlog -work xil_defaultlib  -incr -mfcu  "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/ec67/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/cec9/hdl" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/f0b6/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/00fe/hdl/verilog" "+incdir+../../../../hw.gen/sources_1/bd/design_1/ipshared/434f/hdl" "+incdir+../../../../../../../../../../AMDDesignTools/2026.1/Vivado/data/rsb/busdef" "+incdir+C:/AMDDesignTools/2026.1/Vivado/data/xilinx_vip/include" \
"../../../bd/design_1/ip/design_1_ps8_0_axi_periph_imp_auto_ds_0/sim/design_1_ps8_0_axi_periph_imp_auto_ds_0.v" \
"../../../bd/design_1/ip/design_1_ps8_0_axi_periph_imp_auto_pc_0/sim/design_1_ps8_0_axi_periph_imp_auto_pc_0.v" \

vcom -work xil_defaultlib  -93  \
"../../../bd/design_1/sim/design_1.vhd" \

vlog -work xil_defaultlib \
"glbl.v"

