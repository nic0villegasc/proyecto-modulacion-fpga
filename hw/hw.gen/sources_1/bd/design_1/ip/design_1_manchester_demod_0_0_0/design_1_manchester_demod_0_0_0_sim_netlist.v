// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Fri Jul 17 23:31:03 2026
// Host        : NicoLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim
//               c:/Users/nicol/Documents/GitHub/proyecto-modulacion-fpga/hw/hw.gen/sources_1/bd/design_1/ip/design_1_manchester_demod_0_0_0/design_1_manchester_demod_0_0_0_sim_netlist.v
// Design      : design_1_manchester_demod_0_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu48dr-ffvg1517-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "design_1_manchester_demod_0_0_0,manchester_demod_0,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "HLS" *) 
(* x_core_info = "manchester_demod_0,Vivado 2026.1" *) 
(* NotValidForBitStream *)
module design_1_manchester_demod_0_0_0
   (ap_clk,
    ap_rst_n,
    S_AXIS_TDATA,
    S_AXIS_TKEEP,
    S_AXIS_TLAST,
    S_AXIS_TREADY,
    S_AXIS_TSTRB,
    S_AXIS_TVALID,
    M_AXIS_TDATA,
    M_AXIS_TKEEP,
    M_AXIS_TLAST,
    M_AXIS_TREADY,
    M_AXIS_TSTRB,
    M_AXIS_TVALID);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 ap_clk CLK" *) (* x_interface_mode = "slave ap_clk" *) (* x_interface_parameter = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 153600000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, INSERT_VIP 0" *) input ap_clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *) (* x_interface_mode = "slave ap_rst_n" *) (* x_interface_parameter = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ap_rst_n;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) (* x_interface_mode = "slave S_AXIS" *) (* x_interface_parameter = "XIL_INTERFACENAME S_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [15:0]S_AXIS_TDATA;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TKEEP" *) input [1:0]S_AXIS_TKEEP;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input [0:0]S_AXIS_TLAST;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output S_AXIS_TREADY;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TSTRB" *) input [1:0]S_AXIS_TSTRB;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input S_AXIS_TVALID;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) (* x_interface_mode = "master M_AXIS" *) (* x_interface_parameter = "XIL_INTERFACENAME M_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [7:0]M_AXIS_TDATA;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TKEEP" *) output [0:0]M_AXIS_TKEEP;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output [0:0]M_AXIS_TLAST;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input M_AXIS_TREADY;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TSTRB" *) output [0:0]M_AXIS_TSTRB;
  (* x_interface_info = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output M_AXIS_TVALID;

  wire [7:0]M_AXIS_TDATA;
  wire [0:0]M_AXIS_TKEEP;
  wire [0:0]M_AXIS_TLAST;
  wire M_AXIS_TREADY;
  wire [0:0]M_AXIS_TSTRB;
  wire M_AXIS_TVALID;
  wire [15:0]S_AXIS_TDATA;
  wire S_AXIS_TREADY;
  wire S_AXIS_TVALID;
  wire ap_clk;
  wire ap_rst_n;

  (* downgradeipidentifiedwarnings = "yes" *) 
  (* sdx_kernel = "true" *) 
  (* sdx_kernel_synth_inst = "U0" *) 
  (* sdx_kernel_type = "hls" *) 
  design_1_manchester_demod_0_0_0_manchester_demod_0 U0
       (.M_AXIS_TDATA(M_AXIS_TDATA),
        .M_AXIS_TKEEP(M_AXIS_TKEEP),
        .M_AXIS_TLAST(M_AXIS_TLAST),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .M_AXIS_TSTRB(M_AXIS_TSTRB),
        .M_AXIS_TVALID(M_AXIS_TVALID),
        .S_AXIS_TDATA(S_AXIS_TDATA),
        .S_AXIS_TKEEP({1'b0,1'b0}),
        .S_AXIS_TLAST(1'b0),
        .S_AXIS_TREADY(S_AXIS_TREADY),
        .S_AXIS_TSTRB({1'b0,1'b0}),
        .S_AXIS_TVALID(S_AXIS_TVALID),
        .ap_clk(ap_clk),
        .ap_rst_n(ap_rst_n));
endmodule

(* ORIG_REF_NAME = "manchester_demod_0" *) (* downgradeipidentifiedwarnings = "yes" *) 
module design_1_manchester_demod_0_0_0_manchester_demod_0
   (ap_clk,
    ap_rst_n,
    S_AXIS_TDATA,
    S_AXIS_TVALID,
    S_AXIS_TREADY,
    S_AXIS_TKEEP,
    S_AXIS_TSTRB,
    S_AXIS_TLAST,
    M_AXIS_TDATA,
    M_AXIS_TVALID,
    M_AXIS_TREADY,
    M_AXIS_TKEEP,
    M_AXIS_TSTRB,
    M_AXIS_TLAST);
  input ap_clk;
  input ap_rst_n;
  input [15:0]S_AXIS_TDATA;
  input S_AXIS_TVALID;
  output S_AXIS_TREADY;
  input [1:0]S_AXIS_TKEEP;
  input [1:0]S_AXIS_TSTRB;
  input [0:0]S_AXIS_TLAST;
  output [7:0]M_AXIS_TDATA;
  output M_AXIS_TVALID;
  input M_AXIS_TREADY;
  output [0:0]M_AXIS_TKEEP;
  output [0:0]M_AXIS_TSTRB;
  output [0:0]M_AXIS_TLAST;

  wire [7:0]M_AXIS_TDATA;
  wire [0:0]M_AXIS_TKEEP;
  wire [0:0]M_AXIS_TLAST;
  wire M_AXIS_TREADY;
  wire M_AXIS_TVALID;
  wire [15:0]S_AXIS_TDATA;
  wire S_AXIS_TREADY;
  wire S_AXIS_TVALID;
  wire [5:0]acc_fu_188_reg;
  wire ack_in;
  wire ap_CS_fsm_pp0_stage0;
  wire ap_CS_fsm_state1;
  wire ap_block_pp0_stage0_11001_grp134_in;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter0_i_1_n_0;
  wire ap_enable_reg_pp0_iter1_reg_n_0;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3_reg_n_0;
  wire ap_rst;
  wire ap_rst_n;
  wire \armed_fu_200_reg_n_0_[0] ;
  wire [0:0]boundary_reg_1932;
  wire [0:0]boundary_reg_1932_pp0_iter1_reg;
  wire [0:0]boundary_reg_1932_pp0_iter2_reg;
  wire \cnt_fu_244_reg_n_0_[0] ;
  wire \cnt_fu_244_reg_n_0_[1] ;
  wire \cnt_fu_244_reg_n_0_[2] ;
  wire \cnt_fu_244_reg_n_0_[3] ;
  wire \cnt_fu_244_reg_n_0_[4] ;
  wire \cnt_fu_244_reg_n_0_[5] ;
  wire [15:1]dc_3_fu_431_p2;
  wire [15:0]dc_fu_192_reg;
  wire [0:0]first_half_fu_196;
  wire [15:8]frame_len_1_fu_781_p3__0;
  wire \frame_len_fu_220_reg_n_0_[0] ;
  wire \frame_len_fu_220_reg_n_0_[1] ;
  wire \frame_len_fu_220_reg_n_0_[2] ;
  wire \frame_len_fu_220_reg_n_0_[3] ;
  wire \frame_len_fu_220_reg_n_0_[4] ;
  wire \frame_len_fu_220_reg_n_0_[5] ;
  wire \frame_len_fu_220_reg_n_0_[6] ;
  wire \frame_len_fu_220_reg_n_0_[7] ;
  wire [15:0]frame_len_load_2_reg_1980;
  wire \hb_parity_fu_240_reg_n_0_[0] ;
  wire [0:0]hb_parity_load_1_reg_1950;
  wire [0:0]hb_parity_load_1_reg_1950_pp0_iter2_reg;
  wire [0:0]hb_shift_1_fu_877_p3;
  wire [31:1]hb_shift_1_fu_877_p3__0;
  wire [0:0]hb_val_2_fu_567_p2;
  wire [0:0]icmp_ln107_fu_594_p2;
  wire [0:0]icmp_ln107_reg_1946;
  wire [0:0]icmp_ln107_reg_1946_pp0_iter2_reg;
  wire [0:0]icmp_ln153_fu_649_p2;
  wire [0:0]icmp_ln153_reg_1967;
  wire [0:0]icmp_ln153_reg_1967_pp0_iter2_reg;
  wire [0:0]icmp_ln157_fu_670_p2;
  wire [0:0]icmp_ln157_reg_1971;
  wire [0:0]icmp_ln157_reg_1971_pp0_iter2_reg;
  wire \len_idx_fu_224_reg_n_0_[0] ;
  wire [0:0]level_reg_1921;
  wire load_p2;
  wire [0:0]or_ln144_reg_1954;
  wire \or_ln144_reg_1954[0]_i_1_n_0 ;
  wire [0:0]or_ln144_reg_1954_pp0_iter2_reg;
  wire [0:0]or_ln145_reg_1958;
  wire [0:0]or_ln145_reg_1958_pp0_iter2_reg;
  wire p_0_in5_in;
  wire [8:8]p_1_in;
  wire [7:0]p_2_in__0;
  wire p_35_in;
  wire p_42_in;
  wire [0:0]payload_cnt_fu_204;
  wire \payload_cnt_fu_204[0]_i_1_n_0 ;
  wire \payload_cnt_fu_204[11]_i_1_n_0 ;
  wire \payload_cnt_fu_204[12]_i_1_n_0 ;
  wire \payload_cnt_fu_204[13]_i_1_n_0 ;
  wire \payload_cnt_fu_204[14]_i_1_n_0 ;
  wire \payload_cnt_fu_204[1]_i_1_n_0 ;
  wire \payload_cnt_fu_204[2]_i_1_n_0 ;
  wire \payload_cnt_fu_204[3]_i_1_n_0 ;
  wire \payload_cnt_fu_204[4]_i_1_n_0 ;
  wire \payload_cnt_fu_204[5]_i_1_n_0 ;
  wire \payload_cnt_fu_204[6]_i_1_n_0 ;
  wire \payload_cnt_fu_204[7]_i_1_n_0 ;
  wire [15:0]payload_cnt_fu_204_reg;
  wire [15:0]payload_cnt_load_reg_1975;
  wire [7:0]pre_run_fu_208__0;
  wire \prev_level_reg_278_reg_n_0_[0] ;
  wire regslice_both_M_AXIS_V_data_V_U_n_3;
  wire regslice_both_M_AXIS_V_data_V_U_n_4;
  wire regslice_both_M_AXIS_V_data_V_U_n_5;
  wire regslice_both_M_AXIS_V_data_V_U_n_6;
  wire regslice_both_S_AXIS_V_data_V_U_n_1;
  wire regslice_both_S_AXIS_V_data_V_U_n_11;
  wire regslice_both_S_AXIS_V_data_V_U_n_13;
  wire regslice_both_S_AXIS_V_data_V_U_n_14;
  wire regslice_both_S_AXIS_V_data_V_U_n_15;
  wire regslice_both_S_AXIS_V_data_V_U_n_16;
  wire regslice_both_S_AXIS_V_data_V_U_n_17;
  wire regslice_both_S_AXIS_V_data_V_U_n_18;
  wire regslice_both_S_AXIS_V_data_V_U_n_19;
  wire regslice_both_S_AXIS_V_data_V_U_n_2;
  wire regslice_both_S_AXIS_V_data_V_U_n_20;
  wire regslice_both_S_AXIS_V_data_V_U_n_21;
  wire regslice_both_S_AXIS_V_data_V_U_n_22;
  wire regslice_both_S_AXIS_V_data_V_U_n_23;
  wire regslice_both_S_AXIS_V_data_V_U_n_25;
  wire regslice_both_S_AXIS_V_data_V_U_n_26;
  wire regslice_both_S_AXIS_V_data_V_U_n_27;
  wire regslice_both_S_AXIS_V_data_V_U_n_28;
  wire regslice_both_S_AXIS_V_data_V_U_n_29;
  wire regslice_both_S_AXIS_V_data_V_U_n_3;
  wire regslice_both_S_AXIS_V_data_V_U_n_30;
  wire regslice_both_S_AXIS_V_data_V_U_n_31;
  wire regslice_both_S_AXIS_V_data_V_U_n_32;
  wire regslice_both_S_AXIS_V_data_V_U_n_4;
  wire regslice_both_S_AXIS_V_data_V_U_n_42;
  wire regslice_both_S_AXIS_V_data_V_U_n_44;
  wire regslice_both_S_AXIS_V_data_V_U_n_45;
  wire regslice_both_S_AXIS_V_data_V_U_n_46;
  wire regslice_both_S_AXIS_V_data_V_U_n_47;
  wire regslice_both_S_AXIS_V_data_V_U_n_50;
  wire regslice_both_S_AXIS_V_data_V_U_n_52;
  wire regslice_both_S_AXIS_V_data_V_U_n_53;
  wire regslice_both_S_AXIS_V_data_V_U_n_54;
  wire regslice_both_S_AXIS_V_data_V_U_n_55;
  wire regslice_both_S_AXIS_V_data_V_U_n_56;
  wire regslice_both_S_AXIS_V_data_V_U_n_57;
  wire regslice_both_S_AXIS_V_data_V_U_n_58;
  wire regslice_both_S_AXIS_V_data_V_U_n_59;
  wire regslice_both_S_AXIS_V_data_V_U_n_6;
  wire regslice_both_S_AXIS_V_data_V_U_n_7;
  wire regslice_both_S_AXIS_V_data_V_U_n_75;
  wire regslice_both_S_AXIS_V_data_V_U_n_76;
  wire regslice_both_S_AXIS_V_data_V_U_n_77;
  wire regslice_both_S_AXIS_V_data_V_U_n_78;
  wire regslice_both_S_AXIS_V_data_V_U_n_79;
  wire regslice_both_S_AXIS_V_data_V_U_n_8;
  wire regslice_both_S_AXIS_V_data_V_U_n_9;
  wire [3:0]rx_bit_cnt_1_fu_643_p2;
  wire [3:0]rx_bit_cnt_fu_228_reg;
  wire [7:1]rx_bits_2_fu_635_p3;
  wire [7:1]rx_bits_2_reg_1962;
  wire [0:0]rx_bits_fu_232;
  wire \rx_bits_fu_232[0]_i_1_n_0 ;
  wire \state_fu_236_reg_n_0_[0] ;
  wire \state_fu_236_reg_n_0_[1] ;

  assign M_AXIS_TSTRB[0] = M_AXIS_TKEEP;
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_57),
        .Q(acc_fu_188_reg[0]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_56),
        .Q(acc_fu_188_reg[1]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_55),
        .Q(acc_fu_188_reg[2]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_54),
        .Q(acc_fu_188_reg[3]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_53),
        .Q(acc_fu_188_reg[4]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  FDRE #(
    .INIT(1'b0)) 
    \acc_fu_188_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_52),
        .Q(acc_fu_188_reg[5]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_11));
  (* FSM_ENCODING = "none" *) 
  FDSE #(
    .INIT(1'b1)) 
    \ap_CS_fsm_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(1'b0),
        .Q(ap_CS_fsm_state1),
        .S(ap_rst));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(ap_CS_fsm_pp0_stage0),
        .R(ap_rst));
  LUT2 #(
    .INIT(4'hE)) 
    ap_enable_reg_pp0_iter0_i_1
       (.I0(ap_CS_fsm_state1),
        .I1(ap_enable_reg_pp0_iter0),
        .O(ap_enable_reg_pp0_iter0_i_1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter0_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ap_enable_reg_pp0_iter0_i_1_n_0),
        .Q(ap_enable_reg_pp0_iter0),
        .R(ap_rst));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter1_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(ap_enable_reg_pp0_iter0),
        .Q(ap_enable_reg_pp0_iter1_reg_n_0),
        .R(regslice_both_S_AXIS_V_data_V_U_n_78));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter2_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(ap_enable_reg_pp0_iter1_reg_n_0),
        .Q(ap_enable_reg_pp0_iter2),
        .R(regslice_both_S_AXIS_V_data_V_U_n_78));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter3_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(ap_enable_reg_pp0_iter2),
        .Q(ap_enable_reg_pp0_iter3_reg_n_0),
        .R(regslice_both_S_AXIS_V_data_V_U_n_78));
  FDRE #(
    .INIT(1'b0)) 
    \armed_fu_200_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_7),
        .Q(\armed_fu_200_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \boundary_reg_1932_pp0_iter1_reg_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(boundary_reg_1932),
        .Q(boundary_reg_1932_pp0_iter1_reg),
        .R(1'b0));
  FDRE \boundary_reg_1932_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(boundary_reg_1932_pp0_iter1_reg),
        .Q(boundary_reg_1932_pp0_iter2_reg),
        .R(1'b0));
  FDRE \boundary_reg_1932_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(p_0_in5_in),
        .Q(boundary_reg_1932),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_18),
        .Q(\cnt_fu_244_reg_n_0_[0] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_17),
        .Q(\cnt_fu_244_reg_n_0_[1] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_16),
        .Q(\cnt_fu_244_reg_n_0_[2] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_15),
        .Q(\cnt_fu_244_reg_n_0_[3] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_14),
        .Q(\cnt_fu_244_reg_n_0_[4] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \cnt_fu_244_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_13),
        .Q(\cnt_fu_244_reg_n_0_[5] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(regslice_both_S_AXIS_V_data_V_U_n_75),
        .Q(dc_fu_192_reg[0]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[10] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[10]),
        .Q(dc_fu_192_reg[10]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[11] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[11]),
        .Q(dc_fu_192_reg[11]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[12] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[12]),
        .Q(dc_fu_192_reg[12]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[13] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[13]),
        .Q(dc_fu_192_reg[13]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[14] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[14]),
        .Q(dc_fu_192_reg[14]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[15] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[15]),
        .Q(dc_fu_192_reg[15]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[1]),
        .Q(dc_fu_192_reg[1]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[2]),
        .Q(dc_fu_192_reg[2]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[3]),
        .Q(dc_fu_192_reg[3]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[4]),
        .Q(dc_fu_192_reg[4]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[5]),
        .Q(dc_fu_192_reg[5]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[6]),
        .Q(dc_fu_192_reg[6]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[7]),
        .Q(dc_fu_192_reg[7]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[8] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[8]),
        .Q(dc_fu_192_reg[8]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \dc_fu_192_reg[9] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_9),
        .D(dc_3_fu_431_p2[9]),
        .Q(dc_fu_192_reg[9]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \first_half_fu_196_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_76),
        .Q(first_half_fu_196),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[0]),
        .Q(\frame_len_fu_220_reg_n_0_[0] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[10] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[2]),
        .Q(frame_len_1_fu_781_p3__0[10]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[11] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[3]),
        .Q(frame_len_1_fu_781_p3__0[11]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[12] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[4]),
        .Q(frame_len_1_fu_781_p3__0[12]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[13] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[5]),
        .Q(frame_len_1_fu_781_p3__0[13]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[14] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[6]),
        .Q(frame_len_1_fu_781_p3__0[14]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[15] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[7]),
        .Q(frame_len_1_fu_781_p3__0[15]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[1]),
        .Q(\frame_len_fu_220_reg_n_0_[1] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[2]),
        .Q(\frame_len_fu_220_reg_n_0_[2] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[3]),
        .Q(\frame_len_fu_220_reg_n_0_[3] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[4]),
        .Q(\frame_len_fu_220_reg_n_0_[4] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[5]),
        .Q(\frame_len_fu_220_reg_n_0_[5] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[6]),
        .Q(\frame_len_fu_220_reg_n_0_[6] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_2),
        .D(p_2_in__0[7]),
        .Q(\frame_len_fu_220_reg_n_0_[7] ),
        .R(regslice_both_S_AXIS_V_data_V_U_n_22));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[8] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(\rx_bits_fu_232[0]_i_1_n_0 ),
        .Q(frame_len_1_fu_781_p3__0[8]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_220_reg[9] 
       (.C(ap_clk),
        .CE(p_1_in),
        .D(rx_bits_2_fu_635_p3[1]),
        .Q(frame_len_1_fu_781_p3__0[9]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE \frame_len_load_2_reg_1980_reg[0] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[0] ),
        .Q(frame_len_load_2_reg_1980[0]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[10] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[10]),
        .Q(frame_len_load_2_reg_1980[10]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[11] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[11]),
        .Q(frame_len_load_2_reg_1980[11]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[12] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[12]),
        .Q(frame_len_load_2_reg_1980[12]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[13] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[13]),
        .Q(frame_len_load_2_reg_1980[13]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[14] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[14]),
        .Q(frame_len_load_2_reg_1980[14]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[15] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[15]),
        .Q(frame_len_load_2_reg_1980[15]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[1] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[1] ),
        .Q(frame_len_load_2_reg_1980[1]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[2] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[2] ),
        .Q(frame_len_load_2_reg_1980[2]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[3] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[3] ),
        .Q(frame_len_load_2_reg_1980[3]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[4] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[4] ),
        .Q(frame_len_load_2_reg_1980[4]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[5] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[5] ),
        .Q(frame_len_load_2_reg_1980[5]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[6] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[6] ),
        .Q(frame_len_load_2_reg_1980[6]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[7] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\frame_len_fu_220_reg_n_0_[7] ),
        .Q(frame_len_load_2_reg_1980[7]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[8] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[8]),
        .Q(frame_len_load_2_reg_1980[8]),
        .R(1'b0));
  FDRE \frame_len_load_2_reg_1980_reg[9] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(frame_len_1_fu_781_p3__0[9]),
        .Q(frame_len_load_2_reg_1980[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hb_parity_fu_240_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_6),
        .Q(\hb_parity_fu_240_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \hb_parity_load_1_reg_1950_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(hb_parity_load_1_reg_1950),
        .Q(hb_parity_load_1_reg_1950_pp0_iter2_reg),
        .R(1'b0));
  FDRE \hb_parity_load_1_reg_1950_reg[0] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(\hb_parity_fu_240_reg_n_0_[0] ),
        .Q(hb_parity_load_1_reg_1950),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3),
        .Q(hb_shift_1_fu_877_p3__0[1]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[10] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[10]),
        .Q(hb_shift_1_fu_877_p3__0[11]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[11] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[11]),
        .Q(hb_shift_1_fu_877_p3__0[12]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[12] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[12]),
        .Q(hb_shift_1_fu_877_p3__0[13]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[13] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[13]),
        .Q(hb_shift_1_fu_877_p3__0[14]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[14] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[14]),
        .Q(hb_shift_1_fu_877_p3__0[15]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[15] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[15]),
        .Q(hb_shift_1_fu_877_p3__0[16]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[16] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[16]),
        .Q(hb_shift_1_fu_877_p3__0[17]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[17] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[17]),
        .Q(hb_shift_1_fu_877_p3__0[18]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[18] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[18]),
        .Q(hb_shift_1_fu_877_p3__0[19]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[19] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[19]),
        .Q(hb_shift_1_fu_877_p3__0[20]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[1]),
        .Q(hb_shift_1_fu_877_p3__0[2]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[20] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[20]),
        .Q(hb_shift_1_fu_877_p3__0[21]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[21] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[21]),
        .Q(hb_shift_1_fu_877_p3__0[22]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[22] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[22]),
        .Q(hb_shift_1_fu_877_p3__0[23]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[23] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[23]),
        .Q(hb_shift_1_fu_877_p3__0[24]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[24] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[24]),
        .Q(hb_shift_1_fu_877_p3__0[25]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[25] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[25]),
        .Q(hb_shift_1_fu_877_p3__0[26]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[26] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[26]),
        .Q(hb_shift_1_fu_877_p3__0[27]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[27] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[27]),
        .Q(hb_shift_1_fu_877_p3__0[28]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[28] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[28]),
        .Q(hb_shift_1_fu_877_p3__0[29]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[29] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[29]),
        .Q(hb_shift_1_fu_877_p3__0[30]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[2]),
        .Q(hb_shift_1_fu_877_p3__0[3]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[30] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[30]),
        .Q(hb_shift_1_fu_877_p3__0[31]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[3]),
        .Q(hb_shift_1_fu_877_p3__0[4]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[4]),
        .Q(hb_shift_1_fu_877_p3__0[5]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[5]),
        .Q(hb_shift_1_fu_877_p3__0[6]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[6]),
        .Q(hb_shift_1_fu_877_p3__0[7]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[7]),
        .Q(hb_shift_1_fu_877_p3__0[8]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[8] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[8]),
        .Q(hb_shift_1_fu_877_p3__0[9]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \hb_shift_fu_216_reg[9] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_8),
        .D(hb_shift_1_fu_877_p3__0[9]),
        .Q(hb_shift_1_fu_877_p3__0[10]),
        .R(ap_CS_fsm_state1));
  FDRE \hb_val_2_reg_1936_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(hb_val_2_fu_567_p2),
        .Q(hb_shift_1_fu_877_p3),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h1)) 
    \icmp_ln107_reg_1946[0]_i_1 
       (.I0(\state_fu_236_reg_n_0_[1] ),
        .I1(\state_fu_236_reg_n_0_[0] ),
        .O(icmp_ln107_fu_594_p2));
  FDRE \icmp_ln107_reg_1946_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(icmp_ln107_reg_1946),
        .Q(icmp_ln107_reg_1946_pp0_iter2_reg),
        .R(1'b0));
  FDRE \icmp_ln107_reg_1946_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(icmp_ln107_fu_594_p2),
        .Q(icmp_ln107_reg_1946),
        .R(1'b0));
  LUT4 #(
    .INIT(16'h0080)) 
    \icmp_ln153_reg_1967[0]_i_1 
       (.I0(rx_bit_cnt_fu_228_reg[0]),
        .I1(rx_bit_cnt_fu_228_reg[1]),
        .I2(rx_bit_cnt_fu_228_reg[2]),
        .I3(rx_bit_cnt_fu_228_reg[3]),
        .O(icmp_ln153_fu_649_p2));
  FDRE \icmp_ln153_reg_1967_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(icmp_ln153_reg_1967),
        .Q(icmp_ln153_reg_1967_pp0_iter2_reg),
        .R(1'b0));
  FDRE \icmp_ln153_reg_1967_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(icmp_ln153_fu_649_p2),
        .Q(icmp_ln153_reg_1967),
        .R(1'b0));
  FDRE \icmp_ln157_reg_1971_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(icmp_ln157_reg_1971),
        .Q(icmp_ln157_reg_1971_pp0_iter2_reg),
        .R(1'b0));
  FDRE \icmp_ln157_reg_1971_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(icmp_ln157_fu_670_p2),
        .Q(icmp_ln157_reg_1971),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \len_idx_fu_224_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_1),
        .Q(\len_idx_fu_224_reg_n_0_[0] ),
        .R(ap_CS_fsm_state1));
  FDRE \level_reg_1921_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_77),
        .Q(level_reg_1921),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \or_ln144_reg_1954[0]_i_1 
       (.I0(first_half_fu_196),
        .I1(hb_shift_1_fu_877_p3),
        .O(\or_ln144_reg_1954[0]_i_1_n_0 ));
  FDRE \or_ln144_reg_1954_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(or_ln144_reg_1954),
        .Q(or_ln144_reg_1954_pp0_iter2_reg),
        .R(1'b0));
  FDRE \or_ln144_reg_1954_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(\or_ln144_reg_1954[0]_i_1_n_0 ),
        .Q(or_ln144_reg_1954),
        .R(1'b0));
  FDRE \or_ln145_reg_1958_pp0_iter2_reg_reg[0] 
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp134_in),
        .D(or_ln145_reg_1958),
        .Q(or_ln145_reg_1958_pp0_iter2_reg),
        .R(1'b0));
  FDRE \or_ln145_reg_1958_reg[0] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(\rx_bits_fu_232[0]_i_1_n_0 ),
        .Q(or_ln145_reg_1958),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \payload_cnt_fu_204[0]_i_1 
       (.I0(payload_cnt_fu_204_reg[0]),
        .O(\payload_cnt_fu_204[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \payload_cnt_fu_204[11]_i_1 
       (.I0(payload_cnt_fu_204_reg[11]),
        .I1(regslice_both_S_AXIS_V_data_V_U_n_59),
        .O(\payload_cnt_fu_204[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair56" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \payload_cnt_fu_204[12]_i_1 
       (.I0(payload_cnt_fu_204_reg[12]),
        .I1(regslice_both_S_AXIS_V_data_V_U_n_59),
        .I2(payload_cnt_fu_204_reg[11]),
        .O(\payload_cnt_fu_204[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \payload_cnt_fu_204[13]_i_1 
       (.I0(payload_cnt_fu_204_reg[13]),
        .I1(payload_cnt_fu_204_reg[11]),
        .I2(regslice_both_S_AXIS_V_data_V_U_n_59),
        .I3(payload_cnt_fu_204_reg[12]),
        .O(\payload_cnt_fu_204[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair53" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \payload_cnt_fu_204[14]_i_1 
       (.I0(payload_cnt_fu_204_reg[14]),
        .I1(payload_cnt_fu_204_reg[12]),
        .I2(regslice_both_S_AXIS_V_data_V_U_n_59),
        .I3(payload_cnt_fu_204_reg[11]),
        .I4(payload_cnt_fu_204_reg[13]),
        .O(\payload_cnt_fu_204[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \payload_cnt_fu_204[1]_i_1 
       (.I0(payload_cnt_fu_204_reg[1]),
        .I1(payload_cnt_fu_204_reg[0]),
        .O(\payload_cnt_fu_204[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair58" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \payload_cnt_fu_204[2]_i_1 
       (.I0(payload_cnt_fu_204_reg[2]),
        .I1(payload_cnt_fu_204_reg[0]),
        .I2(payload_cnt_fu_204_reg[1]),
        .O(\payload_cnt_fu_204[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \payload_cnt_fu_204[3]_i_1 
       (.I0(payload_cnt_fu_204_reg[3]),
        .I1(payload_cnt_fu_204_reg[1]),
        .I2(payload_cnt_fu_204_reg[0]),
        .I3(payload_cnt_fu_204_reg[2]),
        .O(\payload_cnt_fu_204[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair54" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \payload_cnt_fu_204[4]_i_1 
       (.I0(payload_cnt_fu_204_reg[4]),
        .I1(payload_cnt_fu_204_reg[2]),
        .I2(payload_cnt_fu_204_reg[0]),
        .I3(payload_cnt_fu_204_reg[1]),
        .I4(payload_cnt_fu_204_reg[3]),
        .O(\payload_cnt_fu_204[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \payload_cnt_fu_204[5]_i_1 
       (.I0(payload_cnt_fu_204_reg[5]),
        .I1(payload_cnt_fu_204_reg[3]),
        .I2(payload_cnt_fu_204_reg[1]),
        .I3(payload_cnt_fu_204_reg[0]),
        .I4(payload_cnt_fu_204_reg[2]),
        .I5(payload_cnt_fu_204_reg[4]),
        .O(\payload_cnt_fu_204[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \payload_cnt_fu_204[6]_i_1 
       (.I0(payload_cnt_fu_204_reg[6]),
        .I1(regslice_both_S_AXIS_V_data_V_U_n_58),
        .O(\payload_cnt_fu_204[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair57" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \payload_cnt_fu_204[7]_i_1 
       (.I0(payload_cnt_fu_204_reg[7]),
        .I1(regslice_both_S_AXIS_V_data_V_U_n_58),
        .I2(payload_cnt_fu_204_reg[6]),
        .O(\payload_cnt_fu_204[7]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[0] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[0]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[0]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[10] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(regslice_both_S_AXIS_V_data_V_U_n_45),
        .Q(payload_cnt_fu_204_reg[10]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[11] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[11]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[11]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[12] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[12]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[12]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[13] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[13]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[13]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[14] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[14]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[14]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[15] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(regslice_both_S_AXIS_V_data_V_U_n_44),
        .Q(payload_cnt_fu_204_reg[15]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[1] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[1]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[1]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[2] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[2]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[2]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[3] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[3]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[3]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[4] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[4]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[4]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[5] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[5]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[5]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[6] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[6]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[6]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[7] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(\payload_cnt_fu_204[7]_i_1_n_0 ),
        .Q(payload_cnt_fu_204_reg[7]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[8] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(regslice_both_S_AXIS_V_data_V_U_n_47),
        .Q(payload_cnt_fu_204_reg[8]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE #(
    .INIT(1'b0)) 
    \payload_cnt_fu_204_reg[9] 
       (.C(ap_clk),
        .CE(payload_cnt_fu_204),
        .D(regslice_both_S_AXIS_V_data_V_U_n_46),
        .Q(payload_cnt_fu_204_reg[9]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_42));
  FDRE \payload_cnt_load_reg_1975_reg[0] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[0]),
        .Q(payload_cnt_load_reg_1975[0]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[10] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[10]),
        .Q(payload_cnt_load_reg_1975[10]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[11] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[11]),
        .Q(payload_cnt_load_reg_1975[11]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[12] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[12]),
        .Q(payload_cnt_load_reg_1975[12]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[13] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[13]),
        .Q(payload_cnt_load_reg_1975[13]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[14] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[14]),
        .Q(payload_cnt_load_reg_1975[14]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[15] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[15]),
        .Q(payload_cnt_load_reg_1975[15]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[1] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[1]),
        .Q(payload_cnt_load_reg_1975[1]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[2] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[2]),
        .Q(payload_cnt_load_reg_1975[2]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[3] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[3]),
        .Q(payload_cnt_load_reg_1975[3]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[4] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[4]),
        .Q(payload_cnt_load_reg_1975[4]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[5] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[5]),
        .Q(payload_cnt_load_reg_1975[5]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[6] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[6]),
        .Q(payload_cnt_load_reg_1975[6]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[7] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[7]),
        .Q(payload_cnt_load_reg_1975[7]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[8] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[8]),
        .Q(payload_cnt_load_reg_1975[8]),
        .R(1'b0));
  FDRE \payload_cnt_load_reg_1975_reg[9] 
       (.C(ap_clk),
        .CE(p_42_in),
        .D(payload_cnt_fu_204_reg[9]),
        .Q(payload_cnt_load_reg_1975[9]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_32),
        .Q(pre_run_fu_208__0[0]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_31),
        .Q(pre_run_fu_208__0[1]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_30),
        .Q(pre_run_fu_208__0[2]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_29),
        .Q(pre_run_fu_208__0[3]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_28),
        .Q(pre_run_fu_208__0[4]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_27),
        .Q(pre_run_fu_208__0[5]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_26),
        .Q(pre_run_fu_208__0[6]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE #(
    .INIT(1'b0)) 
    \pre_run_fu_208_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_20),
        .D(regslice_both_S_AXIS_V_data_V_U_n_25),
        .Q(pre_run_fu_208__0[7]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_19));
  FDRE \prev_level_reg_278_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_79),
        .Q(\prev_level_reg_278_reg_n_0_[0] ),
        .R(1'b0));
  design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5 regslice_both_M_AXIS_V_data_V_U
       (.D({rx_bits_2_reg_1962[5:4],rx_bits_2_reg_1962[2],or_ln145_reg_1958}),
        .M_AXIS_TDATA(M_AXIS_TDATA),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .M_AXIS_TVALID(M_AXIS_TVALID),
        .Q({rx_bits_2_reg_1962[7:6],rx_bits_2_reg_1962[3],rx_bits_2_reg_1962[1]}),
        .SR(ap_rst),
        .ack_in(ack_in),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter2(ap_enable_reg_pp0_iter2),
        .ap_enable_reg_pp0_iter3_reg(regslice_both_M_AXIS_V_data_V_U_n_6),
        .ap_enable_reg_pp0_iter3_reg_0(ap_enable_reg_pp0_iter3_reg_n_0),
        .ap_rst_n(ap_rst_n),
        .boundary_reg_1932_pp0_iter1_reg(boundary_reg_1932_pp0_iter1_reg),
        .boundary_reg_1932_pp0_iter2_reg(boundary_reg_1932_pp0_iter2_reg),
        .hb_parity_load_1_reg_1950(hb_parity_load_1_reg_1950),
        .hb_parity_load_1_reg_1950_pp0_iter2_reg(hb_parity_load_1_reg_1950_pp0_iter2_reg),
        .\hb_parity_load_1_reg_1950_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_4),
        .icmp_ln107_reg_1946(icmp_ln107_reg_1946),
        .icmp_ln107_reg_1946_pp0_iter2_reg(icmp_ln107_reg_1946_pp0_iter2_reg),
        .icmp_ln153_reg_1967(icmp_ln153_reg_1967),
        .icmp_ln153_reg_1967_pp0_iter2_reg(icmp_ln153_reg_1967_pp0_iter2_reg),
        .icmp_ln157_reg_1971(icmp_ln157_reg_1971),
        .icmp_ln157_reg_1971_pp0_iter2_reg(icmp_ln157_reg_1971_pp0_iter2_reg),
        .load_p2(load_p2),
        .or_ln144_reg_1954(or_ln144_reg_1954),
        .or_ln144_reg_1954_pp0_iter2_reg(or_ln144_reg_1954_pp0_iter2_reg),
        .\or_ln144_reg_1954_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_3),
        .or_ln145_reg_1958_pp0_iter2_reg(or_ln145_reg_1958_pp0_iter2_reg),
        .\or_ln145_reg_1958_pp0_iter2_reg_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_5));
  design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3 regslice_both_M_AXIS_V_keep_V_U
       (.M_AXIS_TKEEP(M_AXIS_TKEEP),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .SR(ap_rst),
        .ap_clk(ap_clk),
        .load_p2(load_p2));
  design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0 regslice_both_M_AXIS_V_last_V_U
       (.M_AXIS_TLAST(M_AXIS_TLAST),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .Q(payload_cnt_load_reg_1975),
        .SR(ap_rst),
        .ap_clk(ap_clk),
        .\data_p2_reg[0]_i_2_0 (frame_len_load_2_reg_1980),
        .load_p2(load_p2));
  design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both regslice_both_S_AXIS_V_data_V_U
       (.D({regslice_both_S_AXIS_V_data_V_U_n_13,regslice_both_S_AXIS_V_data_V_U_n_14,regslice_both_S_AXIS_V_data_V_U_n_15,regslice_both_S_AXIS_V_data_V_U_n_16,regslice_both_S_AXIS_V_data_V_U_n_17,regslice_both_S_AXIS_V_data_V_U_n_18}),
        .E(p_1_in),
        .Q({ap_CS_fsm_pp0_stage0,ap_CS_fsm_state1}),
        .SR(ap_rst),
        .S_AXIS_TDATA(S_AXIS_TDATA),
        .S_AXIS_TVALID(S_AXIS_TVALID),
        .\acc_fu_188_reg[5] ({regslice_both_S_AXIS_V_data_V_U_n_52,regslice_both_S_AXIS_V_data_V_U_n_53,regslice_both_S_AXIS_V_data_V_U_n_54,regslice_both_S_AXIS_V_data_V_U_n_55,regslice_both_S_AXIS_V_data_V_U_n_56,regslice_both_S_AXIS_V_data_V_U_n_57}),
        .ack_in(ack_in),
        .ack_in_t_reg_0(S_AXIS_TREADY),
        .\ap_CS_fsm_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_6),
        .\ap_CS_fsm_reg[0]_0 (regslice_both_S_AXIS_V_data_V_U_n_11),
        .\ap_CS_fsm_reg[0]_1 (regslice_both_S_AXIS_V_data_V_U_n_19),
        .\ap_CS_fsm_reg[0]_2 ({regslice_both_S_AXIS_V_data_V_U_n_21,regslice_both_S_AXIS_V_data_V_U_n_22}),
        .\ap_CS_fsm_reg[0]_3 (regslice_both_S_AXIS_V_data_V_U_n_23),
        .\ap_CS_fsm_reg[0]_4 (regslice_both_S_AXIS_V_data_V_U_n_42),
        .\ap_CS_fsm_reg[0]_5 (regslice_both_S_AXIS_V_data_V_U_n_78),
        .ap_block_pp0_stage0_11001_grp134_in(ap_block_pp0_stage0_11001_grp134_in),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .ap_enable_reg_pp0_iter0_reg(regslice_both_S_AXIS_V_data_V_U_n_9),
        .ap_enable_reg_pp0_iter1_reg(p_42_in),
        .ap_enable_reg_pp0_iter1_reg_0(regslice_both_S_AXIS_V_data_V_U_n_79),
        .ap_enable_reg_pp0_iter2(ap_enable_reg_pp0_iter2),
        .ap_enable_reg_pp0_iter3_reg(regslice_both_M_AXIS_V_data_V_U_n_5),
        .ap_enable_reg_pp0_iter3_reg_0(regslice_both_M_AXIS_V_data_V_U_n_6),
        .ap_enable_reg_pp0_iter3_reg_1(regslice_both_M_AXIS_V_data_V_U_n_3),
        .ap_enable_reg_pp0_iter3_reg_2(regslice_both_M_AXIS_V_data_V_U_n_4),
        .ap_rst_n(ap_rst_n),
        .\armed_fu_200_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_7),
        .\armed_fu_200_reg[0]_0 (\armed_fu_200_reg_n_0_[0] ),
        .boundary_reg_1932(boundary_reg_1932),
        .boundary_reg_1932_pp0_iter1_reg(boundary_reg_1932_pp0_iter1_reg),
        .\boundary_reg_1932_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_2),
        .\boundary_reg_1932_reg[0]_0 (regslice_both_S_AXIS_V_data_V_U_n_8),
        .\cnt_fu_244_reg[1] ({\cnt_fu_244_reg_n_0_[5] ,\cnt_fu_244_reg_n_0_[4] ,\cnt_fu_244_reg_n_0_[3] ,\cnt_fu_244_reg_n_0_[2] ,\cnt_fu_244_reg_n_0_[1] ,\cnt_fu_244_reg_n_0_[0] }),
        .\dc_fu_192_reg[13] ({dc_3_fu_431_p2,regslice_both_S_AXIS_V_data_V_U_n_75}),
        .\dc_fu_192_reg[15] (dc_fu_192_reg),
        .first_half_fu_196(first_half_fu_196),
        .\frame_len_fu_220_reg[7] (rx_bits_2_fu_635_p3),
        .\hb_parity_fu_240_reg[0] (\hb_parity_fu_240_reg_n_0_[0] ),
        .hb_parity_load_1_reg_1950(hb_parity_load_1_reg_1950),
        .hb_shift_1_fu_877_p3(hb_shift_1_fu_877_p3),
        .hb_shift_1_fu_877_p3__0(hb_shift_1_fu_877_p3__0),
        .\hb_shift_fu_216_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_20),
        .\hb_shift_fu_216_reg[30] (ap_enable_reg_pp0_iter1_reg_n_0),
        .hb_val_2_fu_567_p2(hb_val_2_fu_567_p2),
        .\hb_val_2_reg_1936_reg[0] (rx_bits_fu_232),
        .\hb_val_2_reg_1936_reg[0]_0 (regslice_both_S_AXIS_V_data_V_U_n_76),
        .\hb_val_2_reg_1936_reg[0]_1 (acc_fu_188_reg),
        .icmp_ln107_reg_1946(icmp_ln107_reg_1946),
        .icmp_ln157_fu_670_p2(icmp_ln157_fu_670_p2),
        .\len_idx_fu_224_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_1),
        .\len_idx_fu_224_reg[0]_0 (\len_idx_fu_224_reg_n_0_[0] ),
        .level_reg_1921(level_reg_1921),
        .\level_reg_1921_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_77),
        .load_p2(load_p2),
        .p_0_in5_in(p_0_in5_in),
        .p_35_in(p_35_in),
        .\payload_cnt_fu_204_reg[10] (regslice_both_S_AXIS_V_data_V_U_n_59),
        .\payload_cnt_fu_204_reg[15] ({regslice_both_S_AXIS_V_data_V_U_n_44,regslice_both_S_AXIS_V_data_V_U_n_45,regslice_both_S_AXIS_V_data_V_U_n_46,regslice_both_S_AXIS_V_data_V_U_n_47}),
        .\payload_cnt_fu_204_reg[15]_0 ({frame_len_1_fu_781_p3__0,\frame_len_fu_220_reg_n_0_[7] ,\frame_len_fu_220_reg_n_0_[6] ,\frame_len_fu_220_reg_n_0_[5] ,\frame_len_fu_220_reg_n_0_[4] ,\frame_len_fu_220_reg_n_0_[3] ,\frame_len_fu_220_reg_n_0_[2] ,\frame_len_fu_220_reg_n_0_[1] ,\frame_len_fu_220_reg_n_0_[0] }),
        .\payload_cnt_fu_204_reg[15]_1 (payload_cnt_fu_204_reg),
        .\payload_cnt_fu_204_reg[5] (regslice_both_S_AXIS_V_data_V_U_n_58),
        .\pre_run_fu_208_reg[6] ({regslice_both_S_AXIS_V_data_V_U_n_25,regslice_both_S_AXIS_V_data_V_U_n_26,regslice_both_S_AXIS_V_data_V_U_n_27,regslice_both_S_AXIS_V_data_V_U_n_28,regslice_both_S_AXIS_V_data_V_U_n_29,regslice_both_S_AXIS_V_data_V_U_n_30,regslice_both_S_AXIS_V_data_V_U_n_31,regslice_both_S_AXIS_V_data_V_U_n_32}),
        .\pre_run_fu_208_reg[7] (pre_run_fu_208__0),
        .\prev_level_reg_278_reg[0] (\prev_level_reg_278_reg_n_0_[0] ),
        .\rx_bit_cnt_fu_228_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_50),
        .\rx_bit_cnt_fu_228_reg[0]_0 (rx_bit_cnt_fu_228_reg),
        .\rx_bits_fu_232_reg[6] (p_2_in__0),
        .\state_fu_236_reg[0] (regslice_both_S_AXIS_V_data_V_U_n_4),
        .\state_fu_236_reg[0]_0 (payload_cnt_fu_204),
        .\state_fu_236_reg[0]_1 (\state_fu_236_reg_n_0_[0] ),
        .\state_fu_236_reg[1] (regslice_both_S_AXIS_V_data_V_U_n_3),
        .\state_fu_236_reg[1]_0 (\state_fu_236_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \rx_bit_cnt_fu_228[0]_i_1 
       (.I0(rx_bit_cnt_fu_228_reg[0]),
        .O(rx_bit_cnt_1_fu_643_p2[0]));
  (* SOFT_HLUTNM = "soft_lutpair60" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rx_bit_cnt_fu_228[1]_i_1 
       (.I0(rx_bit_cnt_fu_228_reg[1]),
        .I1(rx_bit_cnt_fu_228_reg[0]),
        .O(rx_bit_cnt_1_fu_643_p2[1]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \rx_bit_cnt_fu_228[2]_i_1 
       (.I0(rx_bit_cnt_fu_228_reg[2]),
        .I1(rx_bit_cnt_fu_228_reg[1]),
        .I2(rx_bit_cnt_fu_228_reg[0]),
        .O(rx_bit_cnt_1_fu_643_p2[2]));
  (* SOFT_HLUTNM = "soft_lutpair55" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \rx_bit_cnt_fu_228[3]_i_3 
       (.I0(rx_bit_cnt_fu_228_reg[0]),
        .I1(rx_bit_cnt_fu_228_reg[1]),
        .I2(rx_bit_cnt_fu_228_reg[2]),
        .I3(rx_bit_cnt_fu_228_reg[3]),
        .O(rx_bit_cnt_1_fu_643_p2[3]));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_fu_228_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_50),
        .D(rx_bit_cnt_1_fu_643_p2[0]),
        .Q(rx_bit_cnt_fu_228_reg[0]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_23));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_fu_228_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_50),
        .D(rx_bit_cnt_1_fu_643_p2[1]),
        .Q(rx_bit_cnt_fu_228_reg[1]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_23));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_fu_228_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_50),
        .D(rx_bit_cnt_1_fu_643_p2[2]),
        .Q(rx_bit_cnt_fu_228_reg[2]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_23));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bit_cnt_fu_228_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_S_AXIS_V_data_V_U_n_50),
        .D(rx_bit_cnt_1_fu_643_p2[3]),
        .Q(rx_bit_cnt_fu_228_reg[3]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_23));
  FDRE \rx_bits_2_reg_1962_reg[1] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[1]),
        .Q(rx_bits_2_reg_1962[1]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[2] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[2]),
        .Q(rx_bits_2_reg_1962[2]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[3] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[3]),
        .Q(rx_bits_2_reg_1962[3]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[4] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[4]),
        .Q(rx_bits_2_reg_1962[4]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[5] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[5]),
        .Q(rx_bits_2_reg_1962[5]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[6] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[6]),
        .Q(rx_bits_2_reg_1962[6]),
        .R(1'b0));
  FDRE \rx_bits_2_reg_1962_reg[7] 
       (.C(ap_clk),
        .CE(p_35_in),
        .D(rx_bits_2_fu_635_p3[7]),
        .Q(rx_bits_2_reg_1962[7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair59" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \rx_bits_fu_232[0]_i_1 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(first_half_fu_196),
        .O(\rx_bits_fu_232[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[0] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(\rx_bits_fu_232[0]_i_1_n_0 ),
        .Q(rx_bits_2_fu_635_p3[1]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[1] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[1]),
        .Q(rx_bits_2_fu_635_p3[2]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[2] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[2]),
        .Q(rx_bits_2_fu_635_p3[3]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[3] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[3]),
        .Q(rx_bits_2_fu_635_p3[4]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[4] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[4]),
        .Q(rx_bits_2_fu_635_p3[5]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[5] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[5]),
        .Q(rx_bits_2_fu_635_p3[6]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \rx_bits_fu_232_reg[6] 
       (.C(ap_clk),
        .CE(rx_bits_fu_232),
        .D(rx_bits_2_fu_635_p3[6]),
        .Q(rx_bits_2_fu_635_p3[7]),
        .R(regslice_both_S_AXIS_V_data_V_U_n_21));
  FDRE #(
    .INIT(1'b0)) 
    \state_fu_236_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_4),
        .Q(\state_fu_236_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \state_fu_236_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_S_AXIS_V_data_V_U_n_3),
        .Q(\state_fu_236_reg_n_0_[1] ),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "manchester_demod_0_regslice_both" *) 
module design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both
   (ack_in_t_reg_0,
    \len_idx_fu_224_reg[0] ,
    \boundary_reg_1932_reg[0] ,
    \state_fu_236_reg[1] ,
    \state_fu_236_reg[0] ,
    E,
    \ap_CS_fsm_reg[0] ,
    \armed_fu_200_reg[0] ,
    \boundary_reg_1932_reg[0]_0 ,
    ap_enable_reg_pp0_iter0_reg,
    hb_val_2_fu_567_p2,
    \ap_CS_fsm_reg[0]_0 ,
    p_0_in5_in,
    D,
    \ap_CS_fsm_reg[0]_1 ,
    \hb_shift_fu_216_reg[0] ,
    \ap_CS_fsm_reg[0]_2 ,
    \ap_CS_fsm_reg[0]_3 ,
    ap_block_pp0_stage0_11001_grp134_in,
    \pre_run_fu_208_reg[6] ,
    p_35_in,
    \rx_bits_fu_232_reg[6] ,
    \ap_CS_fsm_reg[0]_4 ,
    \state_fu_236_reg[0]_0 ,
    \payload_cnt_fu_204_reg[15] ,
    ap_enable_reg_pp0_iter1_reg,
    \hb_val_2_reg_1936_reg[0] ,
    \rx_bit_cnt_fu_228_reg[0] ,
    icmp_ln157_fu_670_p2,
    \acc_fu_188_reg[5] ,
    \payload_cnt_fu_204_reg[5] ,
    \payload_cnt_fu_204_reg[10] ,
    \dc_fu_192_reg[13] ,
    \hb_val_2_reg_1936_reg[0]_0 ,
    \level_reg_1921_reg[0] ,
    \ap_CS_fsm_reg[0]_5 ,
    ap_enable_reg_pp0_iter1_reg_0,
    load_p2,
    SR,
    ap_clk,
    \len_idx_fu_224_reg[0]_0 ,
    \state_fu_236_reg[1]_0 ,
    \state_fu_236_reg[0]_1 ,
    Q,
    \hb_parity_fu_240_reg[0] ,
    \armed_fu_200_reg[0]_0 ,
    S_AXIS_TVALID,
    \hb_val_2_reg_1936_reg[0]_1 ,
    \cnt_fu_244_reg[1] ,
    ap_enable_reg_pp0_iter0,
    level_reg_1921,
    \hb_shift_fu_216_reg[30] ,
    \prev_level_reg_278_reg[0] ,
    hb_shift_1_fu_877_p3,
    first_half_fu_196,
    hb_shift_1_fu_877_p3__0,
    \pre_run_fu_208_reg[7] ,
    \frame_len_fu_220_reg[7] ,
    \payload_cnt_fu_204_reg[15]_0 ,
    boundary_reg_1932,
    \rx_bit_cnt_fu_228_reg[0]_0 ,
    ack_in,
    ap_enable_reg_pp0_iter3_reg,
    ap_enable_reg_pp0_iter3_reg_0,
    ap_enable_reg_pp0_iter3_reg_1,
    ap_enable_reg_pp0_iter3_reg_2,
    \payload_cnt_fu_204_reg[15]_1 ,
    S_AXIS_TDATA,
    \dc_fu_192_reg[15] ,
    ap_rst_n,
    icmp_ln107_reg_1946,
    ap_enable_reg_pp0_iter2,
    boundary_reg_1932_pp0_iter1_reg,
    hb_parity_load_1_reg_1950);
  output ack_in_t_reg_0;
  output \len_idx_fu_224_reg[0] ;
  output \boundary_reg_1932_reg[0] ;
  output \state_fu_236_reg[1] ;
  output \state_fu_236_reg[0] ;
  output [0:0]E;
  output \ap_CS_fsm_reg[0] ;
  output \armed_fu_200_reg[0] ;
  output \boundary_reg_1932_reg[0]_0 ;
  output ap_enable_reg_pp0_iter0_reg;
  output [0:0]hb_val_2_fu_567_p2;
  output [0:0]\ap_CS_fsm_reg[0]_0 ;
  output p_0_in5_in;
  output [5:0]D;
  output [0:0]\ap_CS_fsm_reg[0]_1 ;
  output [0:0]\hb_shift_fu_216_reg[0] ;
  output [1:0]\ap_CS_fsm_reg[0]_2 ;
  output [0:0]\ap_CS_fsm_reg[0]_3 ;
  output ap_block_pp0_stage0_11001_grp134_in;
  output [7:0]\pre_run_fu_208_reg[6] ;
  output p_35_in;
  output [7:0]\rx_bits_fu_232_reg[6] ;
  output [0:0]\ap_CS_fsm_reg[0]_4 ;
  output [0:0]\state_fu_236_reg[0]_0 ;
  output [3:0]\payload_cnt_fu_204_reg[15] ;
  output [0:0]ap_enable_reg_pp0_iter1_reg;
  output [0:0]\hb_val_2_reg_1936_reg[0] ;
  output [0:0]\rx_bit_cnt_fu_228_reg[0] ;
  output [0:0]icmp_ln157_fu_670_p2;
  output [5:0]\acc_fu_188_reg[5] ;
  output \payload_cnt_fu_204_reg[5] ;
  output \payload_cnt_fu_204_reg[10] ;
  output [15:0]\dc_fu_192_reg[13] ;
  output \hb_val_2_reg_1936_reg[0]_0 ;
  output \level_reg_1921_reg[0] ;
  output \ap_CS_fsm_reg[0]_5 ;
  output ap_enable_reg_pp0_iter1_reg_0;
  output load_p2;
  input [0:0]SR;
  input ap_clk;
  input \len_idx_fu_224_reg[0]_0 ;
  input \state_fu_236_reg[1]_0 ;
  input \state_fu_236_reg[0]_1 ;
  input [1:0]Q;
  input \hb_parity_fu_240_reg[0] ;
  input \armed_fu_200_reg[0]_0 ;
  input S_AXIS_TVALID;
  input [5:0]\hb_val_2_reg_1936_reg[0]_1 ;
  input [5:0]\cnt_fu_244_reg[1] ;
  input ap_enable_reg_pp0_iter0;
  input [0:0]level_reg_1921;
  input \hb_shift_fu_216_reg[30] ;
  input \prev_level_reg_278_reg[0] ;
  input [0:0]hb_shift_1_fu_877_p3;
  input [0:0]first_half_fu_196;
  input [30:0]hb_shift_1_fu_877_p3__0;
  input [7:0]\pre_run_fu_208_reg[7] ;
  input [6:0]\frame_len_fu_220_reg[7] ;
  input [15:0]\payload_cnt_fu_204_reg[15]_0 ;
  input [0:0]boundary_reg_1932;
  input [3:0]\rx_bit_cnt_fu_228_reg[0]_0 ;
  input ack_in;
  input ap_enable_reg_pp0_iter3_reg;
  input ap_enable_reg_pp0_iter3_reg_0;
  input ap_enable_reg_pp0_iter3_reg_1;
  input ap_enable_reg_pp0_iter3_reg_2;
  input [15:0]\payload_cnt_fu_204_reg[15]_1 ;
  input [15:0]S_AXIS_TDATA;
  input [15:0]\dc_fu_192_reg[15] ;
  input ap_rst_n;
  input [0:0]icmp_ln107_reg_1946;
  input ap_enable_reg_pp0_iter2;
  input [0:0]boundary_reg_1932_pp0_iter1_reg;
  input [0:0]hb_parity_load_1_reg_1950;

  wire [5:0]D;
  wire [0:0]E;
  wire [1:0]Q;
  wire [9:0]RESIZE;
  wire [0:0]SR;
  wire [15:0]S_AXIS_TDATA;
  wire S_AXIS_TVALID;
  wire \acc_fu_188[4]_i_10_n_0 ;
  wire \acc_fu_188[4]_i_11_n_0 ;
  wire \acc_fu_188[4]_i_12_n_0 ;
  wire \acc_fu_188[4]_i_13_n_0 ;
  wire \acc_fu_188[4]_i_14_n_0 ;
  wire \acc_fu_188[4]_i_15_n_0 ;
  wire \acc_fu_188[4]_i_16_n_0 ;
  wire \acc_fu_188[4]_i_17_n_0 ;
  wire \acc_fu_188[4]_i_18_n_0 ;
  wire \acc_fu_188[4]_i_21_n_0 ;
  wire \acc_fu_188[4]_i_22_n_0 ;
  wire \acc_fu_188[4]_i_23_n_0 ;
  wire \acc_fu_188[4]_i_24_n_0 ;
  wire \acc_fu_188[4]_i_25_n_0 ;
  wire \acc_fu_188[4]_i_26_n_0 ;
  wire \acc_fu_188[4]_i_27_n_0 ;
  wire \acc_fu_188[4]_i_28_n_0 ;
  wire \acc_fu_188[4]_i_29_n_0 ;
  wire \acc_fu_188[4]_i_30_n_0 ;
  wire \acc_fu_188[4]_i_31_n_0 ;
  wire \acc_fu_188[4]_i_32_n_0 ;
  wire \acc_fu_188[4]_i_33_n_0 ;
  wire \acc_fu_188[4]_i_34_n_0 ;
  wire \acc_fu_188[4]_i_35_n_0 ;
  wire \acc_fu_188[4]_i_36_n_0 ;
  wire \acc_fu_188[4]_i_3_n_0 ;
  wire \acc_fu_188[4]_i_4_n_0 ;
  wire \acc_fu_188[4]_i_5_n_0 ;
  wire \acc_fu_188[4]_i_6_n_0 ;
  wire \acc_fu_188[4]_i_7_n_0 ;
  wire \acc_fu_188[4]_i_8_n_0 ;
  wire \acc_fu_188[4]_i_9_n_0 ;
  wire \acc_fu_188_reg[4]_i_19_n_1 ;
  wire \acc_fu_188_reg[4]_i_19_n_2 ;
  wire \acc_fu_188_reg[4]_i_19_n_3 ;
  wire \acc_fu_188_reg[4]_i_19_n_4 ;
  wire \acc_fu_188_reg[4]_i_19_n_5 ;
  wire \acc_fu_188_reg[4]_i_19_n_6 ;
  wire \acc_fu_188_reg[4]_i_19_n_7 ;
  wire \acc_fu_188_reg[4]_i_20_n_0 ;
  wire \acc_fu_188_reg[4]_i_20_n_1 ;
  wire \acc_fu_188_reg[4]_i_20_n_2 ;
  wire \acc_fu_188_reg[4]_i_20_n_3 ;
  wire \acc_fu_188_reg[4]_i_20_n_4 ;
  wire \acc_fu_188_reg[4]_i_20_n_5 ;
  wire \acc_fu_188_reg[4]_i_20_n_6 ;
  wire \acc_fu_188_reg[4]_i_20_n_7 ;
  wire \acc_fu_188_reg[4]_i_2_n_1 ;
  wire \acc_fu_188_reg[4]_i_2_n_2 ;
  wire \acc_fu_188_reg[4]_i_2_n_3 ;
  wire \acc_fu_188_reg[4]_i_2_n_4 ;
  wire \acc_fu_188_reg[4]_i_2_n_5 ;
  wire \acc_fu_188_reg[4]_i_2_n_6 ;
  wire \acc_fu_188_reg[4]_i_2_n_7 ;
  wire [5:0]\acc_fu_188_reg[5] ;
  wire ack_in;
  wire ack_in_t_i_2_n_0;
  wire ack_in_t_reg_0;
  wire \ap_CS_fsm_reg[0] ;
  wire [0:0]\ap_CS_fsm_reg[0]_0 ;
  wire [0:0]\ap_CS_fsm_reg[0]_1 ;
  wire [1:0]\ap_CS_fsm_reg[0]_2 ;
  wire [0:0]\ap_CS_fsm_reg[0]_3 ;
  wire [0:0]\ap_CS_fsm_reg[0]_4 ;
  wire \ap_CS_fsm_reg[0]_5 ;
  wire ap_block_pp0_stage0_11001_grp134_in;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter0_reg;
  wire ap_enable_reg_pp0_iter1_i_3_n_0;
  wire [0:0]ap_enable_reg_pp0_iter1_reg;
  wire ap_enable_reg_pp0_iter1_reg_0;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3_reg;
  wire ap_enable_reg_pp0_iter3_reg_0;
  wire ap_enable_reg_pp0_iter3_reg_1;
  wire ap_enable_reg_pp0_iter3_reg_2;
  wire ap_rst_n;
  wire armed_fu_200050_out;
  wire \armed_fu_200_reg[0] ;
  wire \armed_fu_200_reg[0]_0 ;
  wire [0:0]boundary_reg_1932;
  wire [0:0]boundary_reg_1932_pp0_iter1_reg;
  wire \boundary_reg_1932_reg[0] ;
  wire \boundary_reg_1932_reg[0]_0 ;
  wire \cnt_fu_244[1]_i_2_n_0 ;
  wire \cnt_fu_244[2]_i_2_n_0 ;
  wire \cnt_fu_244[2]_i_3_n_0 ;
  wire \cnt_fu_244[3]_i_2_n_0 ;
  wire \cnt_fu_244[3]_i_3_n_0 ;
  wire \cnt_fu_244[3]_i_4_n_0 ;
  wire \cnt_fu_244[4]_i_2_n_0 ;
  wire \cnt_fu_244[5]_i_3_n_0 ;
  wire \cnt_fu_244[5]_i_4_n_0 ;
  wire \cnt_fu_244[5]_i_5_n_0 ;
  wire \cnt_fu_244[5]_i_6_n_0 ;
  wire \cnt_fu_244[5]_i_7_n_0 ;
  wire \cnt_fu_244[5]_i_8_n_0 ;
  wire [5:0]\cnt_fu_244_reg[1] ;
  wire \data_p1[0]_i_1_n_0 ;
  wire \data_p1[10]_i_1_n_0 ;
  wire \data_p1[11]_i_1_n_0 ;
  wire \data_p1[12]_i_1_n_0 ;
  wire \data_p1[13]_i_1_n_0 ;
  wire \data_p1[14]_i_1_n_0 ;
  wire \data_p1[15]_i_2_n_0 ;
  wire \data_p1[1]_i_1_n_0 ;
  wire \data_p1[2]_i_1_n_0 ;
  wire \data_p1[3]_i_1_n_0 ;
  wire \data_p1[4]_i_1_n_0 ;
  wire \data_p1[5]_i_1_n_0 ;
  wire \data_p1[6]_i_1_n_0 ;
  wire \data_p1[7]_i_1__0_n_0 ;
  wire \data_p1[8]_i_1_n_0 ;
  wire \data_p1[9]_i_1_n_0 ;
  wire \data_p1_reg_n_0_[0] ;
  wire \data_p1_reg_n_0_[10] ;
  wire \data_p1_reg_n_0_[11] ;
  wire \data_p1_reg_n_0_[12] ;
  wire \data_p1_reg_n_0_[13] ;
  wire \data_p1_reg_n_0_[14] ;
  wire \data_p1_reg_n_0_[15] ;
  wire \data_p1_reg_n_0_[1] ;
  wire \data_p1_reg_n_0_[2] ;
  wire \data_p1_reg_n_0_[3] ;
  wire \data_p1_reg_n_0_[4] ;
  wire \data_p1_reg_n_0_[5] ;
  wire \data_p1_reg_n_0_[6] ;
  wire \data_p1_reg_n_0_[7] ;
  wire \data_p1_reg_n_0_[8] ;
  wire \data_p1_reg_n_0_[9] ;
  wire \data_p2_reg_n_0_[0] ;
  wire \data_p2_reg_n_0_[10] ;
  wire \data_p2_reg_n_0_[11] ;
  wire \data_p2_reg_n_0_[12] ;
  wire \data_p2_reg_n_0_[13] ;
  wire \data_p2_reg_n_0_[14] ;
  wire \data_p2_reg_n_0_[15] ;
  wire \data_p2_reg_n_0_[1] ;
  wire \data_p2_reg_n_0_[2] ;
  wire \data_p2_reg_n_0_[3] ;
  wire \data_p2_reg_n_0_[4] ;
  wire \data_p2_reg_n_0_[5] ;
  wire \data_p2_reg_n_0_[6] ;
  wire \data_p2_reg_n_0_[7] ;
  wire \data_p2_reg_n_0_[8] ;
  wire \data_p2_reg_n_0_[9] ;
  wire [15:0]dc_3_fu_431_p2;
  wire \dc_fu_192[15]_i_10_n_0 ;
  wire \dc_fu_192[15]_i_11_n_0 ;
  wire \dc_fu_192[15]_i_12_n_0 ;
  wire \dc_fu_192[15]_i_13_n_0 ;
  wire \dc_fu_192[15]_i_14_n_0 ;
  wire \dc_fu_192[15]_i_15_n_0 ;
  wire \dc_fu_192[15]_i_16_n_0 ;
  wire \dc_fu_192[15]_i_17_n_0 ;
  wire \dc_fu_192[15]_i_18_n_0 ;
  wire \dc_fu_192[15]_i_3_n_0 ;
  wire \dc_fu_192[15]_i_4_n_0 ;
  wire \dc_fu_192[15]_i_5_n_0 ;
  wire \dc_fu_192[15]_i_6_n_0 ;
  wire \dc_fu_192[15]_i_7_n_0 ;
  wire \dc_fu_192[15]_i_8_n_0 ;
  wire \dc_fu_192[15]_i_9_n_0 ;
  wire \dc_fu_192[7]_i_10_n_0 ;
  wire \dc_fu_192[7]_i_11_n_0 ;
  wire \dc_fu_192[7]_i_12_n_0 ;
  wire \dc_fu_192[7]_i_13_n_0 ;
  wire \dc_fu_192[7]_i_14_n_0 ;
  wire \dc_fu_192[7]_i_15_n_0 ;
  wire \dc_fu_192[7]_i_16_n_0 ;
  wire \dc_fu_192[7]_i_17_n_0 ;
  wire \dc_fu_192[7]_i_18_n_0 ;
  wire \dc_fu_192[7]_i_3_n_0 ;
  wire \dc_fu_192[7]_i_4_n_0 ;
  wire \dc_fu_192[7]_i_5_n_0 ;
  wire \dc_fu_192[7]_i_6_n_0 ;
  wire \dc_fu_192[7]_i_7_n_0 ;
  wire \dc_fu_192[7]_i_8_n_0 ;
  wire \dc_fu_192[7]_i_9_n_0 ;
  wire [15:0]\dc_fu_192_reg[13] ;
  wire [15:0]\dc_fu_192_reg[15] ;
  wire \dc_fu_192_reg[15]_i_1_n_1 ;
  wire \dc_fu_192_reg[15]_i_1_n_2 ;
  wire \dc_fu_192_reg[15]_i_1_n_3 ;
  wire \dc_fu_192_reg[15]_i_1_n_4 ;
  wire \dc_fu_192_reg[15]_i_1_n_5 ;
  wire \dc_fu_192_reg[15]_i_1_n_6 ;
  wire \dc_fu_192_reg[15]_i_1_n_7 ;
  wire \dc_fu_192_reg[15]_i_2_n_0 ;
  wire \dc_fu_192_reg[15]_i_2_n_1 ;
  wire \dc_fu_192_reg[15]_i_2_n_2 ;
  wire \dc_fu_192_reg[15]_i_2_n_3 ;
  wire \dc_fu_192_reg[15]_i_2_n_4 ;
  wire \dc_fu_192_reg[15]_i_2_n_5 ;
  wire \dc_fu_192_reg[15]_i_2_n_6 ;
  wire \dc_fu_192_reg[15]_i_2_n_7 ;
  wire \dc_fu_192_reg[7]_i_1_n_0 ;
  wire \dc_fu_192_reg[7]_i_1_n_1 ;
  wire \dc_fu_192_reg[7]_i_1_n_2 ;
  wire \dc_fu_192_reg[7]_i_1_n_3 ;
  wire \dc_fu_192_reg[7]_i_1_n_4 ;
  wire \dc_fu_192_reg[7]_i_1_n_5 ;
  wire \dc_fu_192_reg[7]_i_1_n_6 ;
  wire \dc_fu_192_reg[7]_i_1_n_7 ;
  wire \dc_fu_192_reg[7]_i_2_n_0 ;
  wire \dc_fu_192_reg[7]_i_2_n_1 ;
  wire \dc_fu_192_reg[7]_i_2_n_2 ;
  wire \dc_fu_192_reg[7]_i_2_n_3 ;
  wire \dc_fu_192_reg[7]_i_2_n_4 ;
  wire \dc_fu_192_reg[7]_i_2_n_5 ;
  wire \dc_fu_192_reg[7]_i_2_n_6 ;
  wire \dc_fu_192_reg[7]_i_2_n_7 ;
  wire [0:0]first_half_fu_196;
  wire \first_half_fu_196[0]_i_2_n_0 ;
  wire \frame_len_fu_220[7]_i_4_n_0 ;
  wire \frame_len_fu_220[7]_i_5_n_0 ;
  wire \frame_len_fu_220[7]_i_6_n_0 ;
  wire [6:0]\frame_len_fu_220_reg[7] ;
  wire \hb_parity_fu_240[0]_i_2_n_0 ;
  wire \hb_parity_fu_240_reg[0] ;
  wire [0:0]hb_parity_load_1_reg_1950;
  wire [0:0]hb_shift_1_fu_877_p3;
  wire [30:0]hb_shift_1_fu_877_p3__0;
  wire [0:0]\hb_shift_fu_216_reg[0] ;
  wire \hb_shift_fu_216_reg[30] ;
  wire [0:0]hb_val_2_fu_567_p2;
  wire \hb_val_2_reg_1936[0]_i_2_n_0 ;
  wire \hb_val_2_reg_1936[0]_i_3_n_0 ;
  wire \hb_val_2_reg_1936[0]_i_4_n_0 ;
  wire [0:0]\hb_val_2_reg_1936_reg[0] ;
  wire \hb_val_2_reg_1936_reg[0]_0 ;
  wire [5:0]\hb_val_2_reg_1936_reg[0]_1 ;
  wire [0:0]icmp_ln107_reg_1946;
  wire [0:0]icmp_ln157_fu_670_p2;
  wire \len_idx_fu_224_reg[0] ;
  wire \len_idx_fu_224_reg[0]_0 ;
  wire level_fu_437_p2;
  wire [0:0]level_reg_1921;
  wire \level_reg_1921_reg[0] ;
  wire load_p1;
  wire load_p2;
  wire load_p2_0;
  wire [1:0]next_st__0;
  wire p_0_in5_in;
  wire p_35_in;
  wire \payload_cnt_fu_204[15]_i_10_n_0 ;
  wire \payload_cnt_fu_204[15]_i_11_n_0 ;
  wire \payload_cnt_fu_204[15]_i_4_n_0 ;
  wire \payload_cnt_fu_204[15]_i_5_n_0 ;
  wire \payload_cnt_fu_204[15]_i_7_n_0 ;
  wire \payload_cnt_fu_204[15]_i_8_n_0 ;
  wire \payload_cnt_fu_204[15]_i_9_n_0 ;
  wire \payload_cnt_fu_204_reg[10] ;
  wire [3:0]\payload_cnt_fu_204_reg[15] ;
  wire [15:0]\payload_cnt_fu_204_reg[15]_0 ;
  wire [15:0]\payload_cnt_fu_204_reg[15]_1 ;
  wire \payload_cnt_fu_204_reg[5] ;
  wire \pre_run_fu_208[3]_i_2_n_0 ;
  wire \pre_run_fu_208[4]_i_2_n_0 ;
  wire \pre_run_fu_208[4]_i_3_n_0 ;
  wire \pre_run_fu_208[5]_i_2_n_0 ;
  wire \pre_run_fu_208[5]_i_3_n_0 ;
  wire \pre_run_fu_208[6]_i_2_n_0 ;
  wire \pre_run_fu_208[7]_i_4_n_0 ;
  wire \pre_run_fu_208[7]_i_5_n_0 ;
  wire \pre_run_fu_208[7]_i_6_n_0 ;
  wire [7:0]\pre_run_fu_208_reg[6] ;
  wire [7:0]\pre_run_fu_208_reg[7] ;
  wire \prev_level_reg_278_reg[0] ;
  wire \rx_bit_cnt_fu_228[3]_i_4_n_0 ;
  wire [0:0]\rx_bit_cnt_fu_228_reg[0] ;
  wire [3:0]\rx_bit_cnt_fu_228_reg[0]_0 ;
  wire \rx_bits_fu_232[6]_i_10_n_0 ;
  wire \rx_bits_fu_232[6]_i_11_n_0 ;
  wire \rx_bits_fu_232[6]_i_12_n_0 ;
  wire \rx_bits_fu_232[6]_i_13_n_0 ;
  wire \rx_bits_fu_232[6]_i_14_n_0 ;
  wire \rx_bits_fu_232[6]_i_15_n_0 ;
  wire \rx_bits_fu_232[6]_i_16_n_0 ;
  wire \rx_bits_fu_232[6]_i_17_n_0 ;
  wire \rx_bits_fu_232[6]_i_18_n_0 ;
  wire \rx_bits_fu_232[6]_i_19_n_0 ;
  wire \rx_bits_fu_232[6]_i_20_n_0 ;
  wire \rx_bits_fu_232[6]_i_21_n_0 ;
  wire \rx_bits_fu_232[6]_i_22_n_0 ;
  wire \rx_bits_fu_232[6]_i_23_n_0 ;
  wire \rx_bits_fu_232[6]_i_24_n_0 ;
  wire \rx_bits_fu_232[6]_i_25_n_0 ;
  wire \rx_bits_fu_232[6]_i_26_n_0 ;
  wire \rx_bits_fu_232[6]_i_27_n_0 ;
  wire \rx_bits_fu_232[6]_i_28_n_0 ;
  wire \rx_bits_fu_232[6]_i_29_n_0 ;
  wire \rx_bits_fu_232[6]_i_30_n_0 ;
  wire \rx_bits_fu_232[6]_i_31_n_0 ;
  wire \rx_bits_fu_232[6]_i_32_n_0 ;
  wire \rx_bits_fu_232[6]_i_33_n_0 ;
  wire \rx_bits_fu_232[6]_i_34_n_0 ;
  wire \rx_bits_fu_232[6]_i_35_n_0 ;
  wire \rx_bits_fu_232[6]_i_36_n_0 ;
  wire \rx_bits_fu_232[6]_i_37_n_0 ;
  wire \rx_bits_fu_232[6]_i_38_n_0 ;
  wire \rx_bits_fu_232[6]_i_39_n_0 ;
  wire \rx_bits_fu_232[6]_i_40_n_0 ;
  wire \rx_bits_fu_232[6]_i_41_n_0 ;
  wire \rx_bits_fu_232[6]_i_42_n_0 ;
  wire \rx_bits_fu_232[6]_i_43_n_0 ;
  wire \rx_bits_fu_232[6]_i_44_n_0 ;
  wire \rx_bits_fu_232[6]_i_45_n_0 ;
  wire \rx_bits_fu_232[6]_i_46_n_0 ;
  wire \rx_bits_fu_232[6]_i_47_n_0 ;
  wire \rx_bits_fu_232[6]_i_4_n_0 ;
  wire \rx_bits_fu_232[6]_i_5_n_0 ;
  wire \rx_bits_fu_232[6]_i_6_n_0 ;
  wire \rx_bits_fu_232[6]_i_7_n_0 ;
  wire \rx_bits_fu_232[6]_i_8_n_0 ;
  wire \rx_bits_fu_232[6]_i_9_n_0 ;
  wire [7:0]\rx_bits_fu_232_reg[6] ;
  wire [1:1]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire [1:0]state__0;
  wire [1:1]state_fu_236;
  wire \state_fu_236[0]_i_2_n_0 ;
  wire \state_fu_236[1]_i_10_n_0 ;
  wire \state_fu_236[1]_i_11_n_0 ;
  wire \state_fu_236[1]_i_12_n_0 ;
  wire \state_fu_236[1]_i_13_n_0 ;
  wire \state_fu_236[1]_i_14_n_0 ;
  wire \state_fu_236[1]_i_15_n_0 ;
  wire \state_fu_236[1]_i_16_n_0 ;
  wire \state_fu_236[1]_i_17_n_0 ;
  wire \state_fu_236[1]_i_18_n_0 ;
  wire \state_fu_236[1]_i_19_n_0 ;
  wire \state_fu_236[1]_i_2_n_0 ;
  wire \state_fu_236[1]_i_3_n_0 ;
  wire \state_fu_236[1]_i_4_n_0 ;
  wire \state_fu_236[1]_i_5_n_0 ;
  wire \state_fu_236[1]_i_6_n_0 ;
  wire \state_fu_236[1]_i_7_n_0 ;
  wire \state_fu_236[1]_i_8_n_0 ;
  wire \state_fu_236[1]_i_9_n_0 ;
  wire \state_fu_236_reg[0] ;
  wire [0:0]\state_fu_236_reg[0]_0 ;
  wire \state_fu_236_reg[0]_1 ;
  wire \state_fu_236_reg[1] ;
  wire \state_fu_236_reg[1]_0 ;
  wire vld_out;
  wire [7:7]\NLW_acc_fu_188_reg[4]_i_19_CO_UNCONNECTED ;
  wire [7:0]\NLW_acc_fu_188_reg[4]_i_2_O_UNCONNECTED ;
  wire [0:0]\NLW_acc_fu_188_reg[4]_i_20_O_UNCONNECTED ;
  wire [7:7]\NLW_dc_fu_192_reg[15]_i_1_CO_UNCONNECTED ;
  wire [5:0]\NLW_dc_fu_192_reg[7]_i_2_O_UNCONNECTED ;

  LUT4 #(
    .INIT(16'hBFAF)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(ap_enable_reg_pp0_iter0_reg),
        .I1(S_AXIS_TVALID),
        .I2(state__0[1]),
        .I3(state__0[0]),
        .O(next_st__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT5 #(
    .INIT(32'hF5C0FF00)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(ap_enable_reg_pp0_iter0_reg),
        .I1(ack_in_t_reg_0),
        .I2(S_AXIS_TVALID),
        .I3(state__0[1]),
        .I4(state__0[0]),
        .O(next_st__0[1]));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0[1]),
        .Q(state__0[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[0]_i_1 
       (.I0(level_fu_437_p2),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .O(\acc_fu_188_reg[5] [0]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \acc_fu_188[1]_i_1 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I2(level_fu_437_p2),
        .O(\acc_fu_188_reg[5] [1]));
  (* SOFT_HLUTNM = "soft_lutpair35" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \acc_fu_188[2]_i_1 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [2]),
        .I1(level_fu_437_p2),
        .I2(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I3(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .O(\acc_fu_188_reg[5] [2]));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \acc_fu_188[3]_i_1 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [3]),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .I2(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I3(level_fu_437_p2),
        .I4(\hb_val_2_reg_1936_reg[0]_1 [2]),
        .O(\acc_fu_188_reg[5] [3]));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \acc_fu_188[4]_i_1 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [4]),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [2]),
        .I2(level_fu_437_p2),
        .I3(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I4(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .I5(\hb_val_2_reg_1936_reg[0]_1 [3]),
        .O(\acc_fu_188_reg[5] [4]));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_10 
       (.I0(dc_3_fu_431_p2[1]),
        .I1(\data_p1_reg_n_0_[1] ),
        .I2(\data_p1_reg_n_0_[0] ),
        .I3(dc_3_fu_431_p2[0]),
        .O(\acc_fu_188[4]_i_10_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_11 
       (.I0(dc_3_fu_431_p2[15]),
        .I1(\data_p1_reg_n_0_[15] ),
        .I2(\data_p1_reg_n_0_[14] ),
        .I3(dc_3_fu_431_p2[14]),
        .O(\acc_fu_188[4]_i_11_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_12 
       (.I0(\data_p1_reg_n_0_[13] ),
        .I1(dc_3_fu_431_p2[13]),
        .I2(\data_p1_reg_n_0_[12] ),
        .I3(dc_3_fu_431_p2[12]),
        .O(\acc_fu_188[4]_i_12_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_13 
       (.I0(\data_p1_reg_n_0_[11] ),
        .I1(dc_3_fu_431_p2[11]),
        .I2(\data_p1_reg_n_0_[10] ),
        .I3(dc_3_fu_431_p2[10]),
        .O(\acc_fu_188[4]_i_13_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_14 
       (.I0(\data_p1_reg_n_0_[9] ),
        .I1(dc_3_fu_431_p2[9]),
        .I2(\data_p1_reg_n_0_[8] ),
        .I3(dc_3_fu_431_p2[8]),
        .O(\acc_fu_188[4]_i_14_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_15 
       (.I0(\data_p1_reg_n_0_[7] ),
        .I1(dc_3_fu_431_p2[7]),
        .I2(\data_p1_reg_n_0_[6] ),
        .I3(dc_3_fu_431_p2[6]),
        .O(\acc_fu_188[4]_i_15_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_16 
       (.I0(\data_p1_reg_n_0_[5] ),
        .I1(dc_3_fu_431_p2[5]),
        .I2(\data_p1_reg_n_0_[4] ),
        .I3(dc_3_fu_431_p2[4]),
        .O(\acc_fu_188[4]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_17 
       (.I0(\data_p1_reg_n_0_[3] ),
        .I1(dc_3_fu_431_p2[3]),
        .I2(\data_p1_reg_n_0_[2] ),
        .I3(dc_3_fu_431_p2[2]),
        .O(\acc_fu_188[4]_i_17_n_0 ));
  LUT4 #(
    .INIT(16'h9009)) 
    \acc_fu_188[4]_i_18 
       (.I0(\data_p1_reg_n_0_[1] ),
        .I1(dc_3_fu_431_p2[1]),
        .I2(\data_p1_reg_n_0_[0] ),
        .I3(dc_3_fu_431_p2[0]),
        .O(\acc_fu_188[4]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_21 
       (.I0(\dc_fu_192_reg[15] [14]),
        .I1(\dc_fu_192_reg[15] [15]),
        .O(\acc_fu_188[4]_i_21_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_22 
       (.I0(\dc_fu_192_reg[15] [13]),
        .I1(\dc_fu_192_reg[15] [14]),
        .O(\acc_fu_188[4]_i_22_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_23 
       (.I0(\dc_fu_192_reg[15] [12]),
        .I1(\dc_fu_192_reg[15] [13]),
        .O(\acc_fu_188[4]_i_23_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_24 
       (.I0(\dc_fu_192_reg[15] [11]),
        .I1(\dc_fu_192_reg[15] [12]),
        .O(\acc_fu_188[4]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_25 
       (.I0(\dc_fu_192_reg[15] [10]),
        .I1(\dc_fu_192_reg[15] [11]),
        .O(\acc_fu_188[4]_i_25_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \acc_fu_188[4]_i_26 
       (.I0(\dc_fu_192_reg[15] [10]),
        .I1(\dc_fu_192_reg[15]_i_2_n_0 ),
        .O(\acc_fu_188[4]_i_26_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_27 
       (.I0(RESIZE[9]),
        .I1(\dc_fu_192_reg[15] [9]),
        .O(\acc_fu_188[4]_i_27_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_28 
       (.I0(RESIZE[8]),
        .I1(\dc_fu_192_reg[15] [8]),
        .O(\acc_fu_188[4]_i_28_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_29 
       (.I0(RESIZE[7]),
        .I1(\dc_fu_192_reg[15] [7]),
        .O(\acc_fu_188[4]_i_29_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_3 
       (.I0(\data_p1_reg_n_0_[15] ),
        .I1(dc_3_fu_431_p2[15]),
        .I2(\data_p1_reg_n_0_[14] ),
        .I3(dc_3_fu_431_p2[14]),
        .O(\acc_fu_188[4]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_30 
       (.I0(RESIZE[6]),
        .I1(\dc_fu_192_reg[15] [6]),
        .O(\acc_fu_188[4]_i_30_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_31 
       (.I0(RESIZE[5]),
        .I1(\dc_fu_192_reg[15] [5]),
        .O(\acc_fu_188[4]_i_31_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_32 
       (.I0(RESIZE[4]),
        .I1(\dc_fu_192_reg[15] [4]),
        .O(\acc_fu_188[4]_i_32_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_33 
       (.I0(RESIZE[3]),
        .I1(\dc_fu_192_reg[15] [3]),
        .O(\acc_fu_188[4]_i_33_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_34 
       (.I0(RESIZE[2]),
        .I1(\dc_fu_192_reg[15] [2]),
        .O(\acc_fu_188[4]_i_34_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_35 
       (.I0(RESIZE[1]),
        .I1(\dc_fu_192_reg[15] [1]),
        .O(\acc_fu_188[4]_i_35_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \acc_fu_188[4]_i_36 
       (.I0(RESIZE[0]),
        .I1(\dc_fu_192_reg[15] [0]),
        .O(\acc_fu_188[4]_i_36_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_4 
       (.I0(dc_3_fu_431_p2[13]),
        .I1(\data_p1_reg_n_0_[13] ),
        .I2(\data_p1_reg_n_0_[12] ),
        .I3(dc_3_fu_431_p2[12]),
        .O(\acc_fu_188[4]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_5 
       (.I0(dc_3_fu_431_p2[11]),
        .I1(\data_p1_reg_n_0_[11] ),
        .I2(\data_p1_reg_n_0_[10] ),
        .I3(dc_3_fu_431_p2[10]),
        .O(\acc_fu_188[4]_i_5_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_6 
       (.I0(dc_3_fu_431_p2[9]),
        .I1(\data_p1_reg_n_0_[9] ),
        .I2(\data_p1_reg_n_0_[8] ),
        .I3(dc_3_fu_431_p2[8]),
        .O(\acc_fu_188[4]_i_6_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_7 
       (.I0(dc_3_fu_431_p2[7]),
        .I1(\data_p1_reg_n_0_[7] ),
        .I2(\data_p1_reg_n_0_[6] ),
        .I3(dc_3_fu_431_p2[6]),
        .O(\acc_fu_188[4]_i_7_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_8 
       (.I0(dc_3_fu_431_p2[5]),
        .I1(\data_p1_reg_n_0_[5] ),
        .I2(\data_p1_reg_n_0_[4] ),
        .I3(dc_3_fu_431_p2[4]),
        .O(\acc_fu_188[4]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'h44D4)) 
    \acc_fu_188[4]_i_9 
       (.I0(dc_3_fu_431_p2[3]),
        .I1(\data_p1_reg_n_0_[3] ),
        .I2(\data_p1_reg_n_0_[2] ),
        .I3(dc_3_fu_431_p2[2]),
        .O(\acc_fu_188[4]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \acc_fu_188[5]_i_1 
       (.I0(Q[0]),
        .I1(\hb_val_2_reg_1936[0]_i_4_n_0 ),
        .I2(ap_enable_reg_pp0_iter0_reg),
        .O(\ap_CS_fsm_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \acc_fu_188[5]_i_2 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [5]),
        .I1(\hb_val_2_reg_1936[0]_i_3_n_0 ),
        .I2(\hb_val_2_reg_1936_reg[0]_1 [4]),
        .O(\acc_fu_188_reg[5] [5]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \acc_fu_188_reg[4]_i_19 
       (.CI(\acc_fu_188_reg[4]_i_20_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_acc_fu_188_reg[4]_i_19_CO_UNCONNECTED [7],\acc_fu_188_reg[4]_i_19_n_1 ,\acc_fu_188_reg[4]_i_19_n_2 ,\acc_fu_188_reg[4]_i_19_n_3 ,\acc_fu_188_reg[4]_i_19_n_4 ,\acc_fu_188_reg[4]_i_19_n_5 ,\acc_fu_188_reg[4]_i_19_n_6 ,\acc_fu_188_reg[4]_i_19_n_7 }),
        .DI({1'b0,\dc_fu_192_reg[15] [13:10],\dc_fu_192_reg[15]_i_2_n_0 ,RESIZE[9:8]}),
        .O(dc_3_fu_431_p2[15:8]),
        .S({\acc_fu_188[4]_i_21_n_0 ,\acc_fu_188[4]_i_22_n_0 ,\acc_fu_188[4]_i_23_n_0 ,\acc_fu_188[4]_i_24_n_0 ,\acc_fu_188[4]_i_25_n_0 ,\acc_fu_188[4]_i_26_n_0 ,\acc_fu_188[4]_i_27_n_0 ,\acc_fu_188[4]_i_28_n_0 }));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \acc_fu_188_reg[4]_i_2 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({level_fu_437_p2,\acc_fu_188_reg[4]_i_2_n_1 ,\acc_fu_188_reg[4]_i_2_n_2 ,\acc_fu_188_reg[4]_i_2_n_3 ,\acc_fu_188_reg[4]_i_2_n_4 ,\acc_fu_188_reg[4]_i_2_n_5 ,\acc_fu_188_reg[4]_i_2_n_6 ,\acc_fu_188_reg[4]_i_2_n_7 }),
        .DI({\acc_fu_188[4]_i_3_n_0 ,\acc_fu_188[4]_i_4_n_0 ,\acc_fu_188[4]_i_5_n_0 ,\acc_fu_188[4]_i_6_n_0 ,\acc_fu_188[4]_i_7_n_0 ,\acc_fu_188[4]_i_8_n_0 ,\acc_fu_188[4]_i_9_n_0 ,\acc_fu_188[4]_i_10_n_0 }),
        .O(\NLW_acc_fu_188_reg[4]_i_2_O_UNCONNECTED [7:0]),
        .S({\acc_fu_188[4]_i_11_n_0 ,\acc_fu_188[4]_i_12_n_0 ,\acc_fu_188[4]_i_13_n_0 ,\acc_fu_188[4]_i_14_n_0 ,\acc_fu_188[4]_i_15_n_0 ,\acc_fu_188[4]_i_16_n_0 ,\acc_fu_188[4]_i_17_n_0 ,\acc_fu_188[4]_i_18_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \acc_fu_188_reg[4]_i_20 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\acc_fu_188_reg[4]_i_20_n_0 ,\acc_fu_188_reg[4]_i_20_n_1 ,\acc_fu_188_reg[4]_i_20_n_2 ,\acc_fu_188_reg[4]_i_20_n_3 ,\acc_fu_188_reg[4]_i_20_n_4 ,\acc_fu_188_reg[4]_i_20_n_5 ,\acc_fu_188_reg[4]_i_20_n_6 ,\acc_fu_188_reg[4]_i_20_n_7 }),
        .DI(RESIZE[7:0]),
        .O({dc_3_fu_431_p2[7:1],\NLW_acc_fu_188_reg[4]_i_20_O_UNCONNECTED [0]}),
        .S({\acc_fu_188[4]_i_29_n_0 ,\acc_fu_188[4]_i_30_n_0 ,\acc_fu_188[4]_i_31_n_0 ,\acc_fu_188[4]_i_32_n_0 ,\acc_fu_188[4]_i_33_n_0 ,\acc_fu_188[4]_i_34_n_0 ,\acc_fu_188[4]_i_35_n_0 ,\acc_fu_188[4]_i_36_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair30" *) 
  LUT5 #(
    .INIT(32'hFF7F3C0C)) 
    ack_in_t_i_2
       (.I0(S_AXIS_TVALID),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(ap_enable_reg_pp0_iter0_reg),
        .I4(ack_in_t_reg_0),
        .O(ack_in_t_i_2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_2_n_0),
        .Q(ack_in_t_reg_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT3 #(
    .INIT(8'h4F)) 
    ap_enable_reg_pp0_iter1_i_1
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(Q[0]),
        .I2(ap_rst_n),
        .O(\ap_CS_fsm_reg[0]_5 ));
  LUT6 #(
    .INIT(64'h5455545554554444)) 
    ap_enable_reg_pp0_iter1_i_2
       (.I0(ap_enable_reg_pp0_iter1_i_3_n_0),
        .I1(ack_in),
        .I2(ap_enable_reg_pp0_iter3_reg),
        .I3(ap_enable_reg_pp0_iter3_reg_0),
        .I4(ap_enable_reg_pp0_iter3_reg_1),
        .I5(ap_enable_reg_pp0_iter3_reg_2),
        .O(ap_block_pp0_stage0_11001_grp134_in));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT2 #(
    .INIT(4'h2)) 
    ap_enable_reg_pp0_iter1_i_3
       (.I0(ap_enable_reg_pp0_iter0),
        .I1(vld_out),
        .O(ap_enable_reg_pp0_iter1_i_3_n_0));
  LUT5 #(
    .INIT(32'h3333000A)) 
    \armed_fu_200[0]_i_1 
       (.I0(\armed_fu_200_reg[0]_0 ),
        .I1(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I2(Q[0]),
        .I3(\boundary_reg_1932_reg[0]_0 ),
        .I4(armed_fu_200050_out),
        .O(\armed_fu_200_reg[0] ));
  LUT1 #(
    .INIT(2'h1)) 
    \boundary_reg_1932[0]_i_1 
       (.I0(\hb_val_2_reg_1936[0]_i_4_n_0 ),
        .O(p_0_in5_in));
  LUT5 #(
    .INIT(32'h0F0FF0F2)) 
    \cnt_fu_244[0]_i_1 
       (.I0(\cnt_fu_244[2]_i_3_n_0 ),
        .I1(\cnt_fu_244_reg[1] [1]),
        .I2(\cnt_fu_244_reg[1] [0]),
        .I3(\cnt_fu_244_reg[1] [2]),
        .I4(\cnt_fu_244[2]_i_2_n_0 ),
        .O(D[0]));
  LUT6 #(
    .INIT(64'h0100FEFF01FFFE00)) 
    \cnt_fu_244[1]_i_1 
       (.I0(\cnt_fu_244_reg[1] [4]),
        .I1(\cnt_fu_244_reg[1] [3]),
        .I2(\cnt_fu_244_reg[1] [5]),
        .I3(\cnt_fu_244[1]_i_2_n_0 ),
        .I4(\cnt_fu_244_reg[1] [1]),
        .I5(\cnt_fu_244_reg[1] [0]),
        .O(D[1]));
  LUT6 #(
    .INIT(64'h20002AAA8AAA8000)) 
    \cnt_fu_244[1]_i_2 
       (.I0(ap_enable_reg_pp0_iter0_reg),
        .I1(level_reg_1921),
        .I2(Q[1]),
        .I3(\hb_shift_fu_216_reg[30] ),
        .I4(\prev_level_reg_278_reg[0] ),
        .I5(level_fu_437_p2),
        .O(\cnt_fu_244[1]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h4BE1F0F0)) 
    \cnt_fu_244[2]_i_1 
       (.I0(\cnt_fu_244[2]_i_2_n_0 ),
        .I1(\cnt_fu_244[2]_i_3_n_0 ),
        .I2(\cnt_fu_244_reg[1] [2]),
        .I3(\cnt_fu_244_reg[1] [0]),
        .I4(\cnt_fu_244_reg[1] [1]),
        .O(D[2]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hA9995999)) 
    \cnt_fu_244[2]_i_2 
       (.I0(level_fu_437_p2),
        .I1(\prev_level_reg_278_reg[0] ),
        .I2(\hb_shift_fu_216_reg[30] ),
        .I3(Q[1]),
        .I4(level_reg_1921),
        .O(\cnt_fu_244[2]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT3 #(
    .INIT(8'h01)) 
    \cnt_fu_244[2]_i_3 
       (.I0(\cnt_fu_244_reg[1] [5]),
        .I1(\cnt_fu_244_reg[1] [3]),
        .I2(\cnt_fu_244_reg[1] [4]),
        .O(\cnt_fu_244[2]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'hEEAEAAEA)) 
    \cnt_fu_244[3]_i_1 
       (.I0(\cnt_fu_244[3]_i_2_n_0 ),
        .I1(\cnt_fu_244[3]_i_3_n_0 ),
        .I2(\cnt_fu_244_reg[1] [2]),
        .I3(\cnt_fu_244[3]_i_4_n_0 ),
        .I4(\cnt_fu_244_reg[1] [3]),
        .O(D[3]));
  LUT6 #(
    .INIT(64'h7F8000007F807F80)) 
    \cnt_fu_244[3]_i_2 
       (.I0(\cnt_fu_244_reg[1] [0]),
        .I1(\cnt_fu_244_reg[1] [1]),
        .I2(\cnt_fu_244_reg[1] [2]),
        .I3(\cnt_fu_244_reg[1] [3]),
        .I4(\cnt_fu_244[2]_i_2_n_0 ),
        .I5(ap_enable_reg_pp0_iter0_reg),
        .O(\cnt_fu_244[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT5 #(
    .INIT(32'h00015555)) 
    \cnt_fu_244[3]_i_3 
       (.I0(\cnt_fu_244[2]_i_2_n_0 ),
        .I1(\cnt_fu_244_reg[1] [2]),
        .I2(\cnt_fu_244_reg[1] [0]),
        .I3(\cnt_fu_244_reg[1] [1]),
        .I4(\cnt_fu_244[2]_i_3_n_0 ),
        .O(\cnt_fu_244[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair31" *) 
  LUT5 #(
    .INIT(32'h0001FFFF)) 
    \cnt_fu_244[3]_i_4 
       (.I0(\cnt_fu_244_reg[1] [5]),
        .I1(\cnt_fu_244_reg[1] [3]),
        .I2(\cnt_fu_244_reg[1] [4]),
        .I3(\cnt_fu_244_reg[1] [0]),
        .I4(\cnt_fu_244_reg[1] [1]),
        .O(\cnt_fu_244[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \cnt_fu_244[4]_i_1 
       (.I0(\cnt_fu_244[5]_i_3_n_0 ),
        .I1(ap_enable_reg_pp0_iter0_reg),
        .I2(\cnt_fu_244[4]_i_2_n_0 ),
        .O(D[4]));
  LUT6 #(
    .INIT(64'h7A5AAAAA6A00AAAA)) 
    \cnt_fu_244[4]_i_2 
       (.I0(\cnt_fu_244_reg[1] [4]),
        .I1(\cnt_fu_244_reg[1] [0]),
        .I2(\cnt_fu_244[5]_i_8_n_0 ),
        .I3(\cnt_fu_244[2]_i_2_n_0 ),
        .I4(\cnt_fu_244[5]_i_5_n_0 ),
        .I5(\cnt_fu_244[3]_i_3_n_0 ),
        .O(\cnt_fu_244[4]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \cnt_fu_244[5]_i_1 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(ap_enable_reg_pp0_iter0),
        .I2(Q[1]),
        .O(ap_enable_reg_pp0_iter0_reg));
  (* SOFT_HLUTNM = "soft_lutpair44" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \cnt_fu_244[5]_i_2 
       (.I0(\cnt_fu_244[5]_i_3_n_0 ),
        .I1(ap_enable_reg_pp0_iter0_reg),
        .I2(\cnt_fu_244[5]_i_4_n_0 ),
        .O(D[5]));
  LUT6 #(
    .INIT(64'h88CC00C044C0CCCC)) 
    \cnt_fu_244[5]_i_3 
       (.I0(\cnt_fu_244_reg[1] [0]),
        .I1(\cnt_fu_244[5]_i_5_n_0 ),
        .I2(\cnt_fu_244[5]_i_6_n_0 ),
        .I3(\cnt_fu_244[2]_i_2_n_0 ),
        .I4(\cnt_fu_244[5]_i_7_n_0 ),
        .I5(\cnt_fu_244_reg[1] [5]),
        .O(\cnt_fu_244[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hCC080C0808CCC8CC)) 
    \cnt_fu_244[5]_i_4 
       (.I0(\cnt_fu_244[5]_i_6_n_0 ),
        .I1(\cnt_fu_244[5]_i_5_n_0 ),
        .I2(\cnt_fu_244[2]_i_2_n_0 ),
        .I3(\cnt_fu_244[5]_i_8_n_0 ),
        .I4(\cnt_fu_244_reg[1] [0]),
        .I5(\cnt_fu_244_reg[1] [4]),
        .O(\cnt_fu_244[5]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair47" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \cnt_fu_244[5]_i_5 
       (.I0(Q[1]),
        .I1(ap_enable_reg_pp0_iter0),
        .O(\cnt_fu_244[5]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0101010101010100)) 
    \cnt_fu_244[5]_i_6 
       (.I0(\cnt_fu_244_reg[1] [4]),
        .I1(\cnt_fu_244_reg[1] [3]),
        .I2(\cnt_fu_244_reg[1] [5]),
        .I3(\cnt_fu_244_reg[1] [1]),
        .I4(\cnt_fu_244_reg[1] [0]),
        .I5(\cnt_fu_244_reg[1] [2]),
        .O(\cnt_fu_244[5]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \cnt_fu_244[5]_i_7 
       (.I0(\cnt_fu_244_reg[1] [2]),
        .I1(\cnt_fu_244_reg[1] [1]),
        .I2(\cnt_fu_244_reg[1] [3]),
        .I3(\cnt_fu_244_reg[1] [4]),
        .O(\cnt_fu_244[5]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair39" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \cnt_fu_244[5]_i_8 
       (.I0(\cnt_fu_244_reg[1] [3]),
        .I1(\cnt_fu_244_reg[1] [1]),
        .I2(\cnt_fu_244_reg[1] [2]),
        .O(\cnt_fu_244[5]_i_8_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[0]_i_1 
       (.I0(\data_p2_reg_n_0_[0] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[0]),
        .O(\data_p1[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[10]_i_1 
       (.I0(\data_p2_reg_n_0_[10] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[10]),
        .O(\data_p1[10]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[11]_i_1 
       (.I0(\data_p2_reg_n_0_[11] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[11]),
        .O(\data_p1[11]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[12]_i_1 
       (.I0(\data_p2_reg_n_0_[12] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[12]),
        .O(\data_p1[12]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[13]_i_1 
       (.I0(\data_p2_reg_n_0_[13] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[13]),
        .O(\data_p1[13]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[14]_i_1 
       (.I0(\data_p2_reg_n_0_[14] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[14]),
        .O(\data_p1[14]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hB088)) 
    \data_p1[15]_i_1 
       (.I0(S_AXIS_TVALID),
        .I1(state__0[0]),
        .I2(ap_enable_reg_pp0_iter0_reg),
        .I3(state__0[1]),
        .O(load_p1));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[15]_i_2 
       (.I0(\data_p2_reg_n_0_[15] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[15]),
        .O(\data_p1[15]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[1]_i_1 
       (.I0(\data_p2_reg_n_0_[1] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[1]),
        .O(\data_p1[1]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[2]_i_1 
       (.I0(\data_p2_reg_n_0_[2] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[2]),
        .O(\data_p1[2]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[3]_i_1 
       (.I0(\data_p2_reg_n_0_[3] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[3]),
        .O(\data_p1[3]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[4]_i_1 
       (.I0(\data_p2_reg_n_0_[4] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[4]),
        .O(\data_p1[4]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[5]_i_1 
       (.I0(\data_p2_reg_n_0_[5] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[5]),
        .O(\data_p1[5]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[6]_i_1 
       (.I0(\data_p2_reg_n_0_[6] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[6]),
        .O(\data_p1[6]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[7]_i_1__0 
       (.I0(\data_p2_reg_n_0_[7] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[7]),
        .O(\data_p1[7]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[8]_i_1 
       (.I0(\data_p2_reg_n_0_[8] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[8]),
        .O(\data_p1[8]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[9]_i_1 
       (.I0(\data_p2_reg_n_0_[9] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[9]),
        .O(\data_p1[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[0]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[10] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[10]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[11] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[11]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[12] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[12]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[13] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[13]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[14] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[14]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[15] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[15]_i_2_n_0 ),
        .Q(\data_p1_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[1]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[2] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[2]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[3]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[4] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[4]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[5] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[5]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[6] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[6]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[7] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[7]_i_1__0_n_0 ),
        .Q(\data_p1_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[8] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[8]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[9] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[9]_i_1_n_0 ),
        .Q(\data_p1_reg_n_0_[9] ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \data_p2[15]_i_1 
       (.I0(S_AXIS_TVALID),
        .I1(ack_in_t_reg_0),
        .O(load_p2_0));
  LUT6 #(
    .INIT(64'h0000400000000000)) 
    \data_p2[7]_i_1 
       (.I0(icmp_ln107_reg_1946),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(boundary_reg_1932_pp0_iter1_reg),
        .I3(hb_parity_load_1_reg_1950),
        .I4(ap_enable_reg_pp0_iter3_reg_1),
        .I5(ap_block_pp0_stage0_11001_grp134_in),
        .O(load_p2));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[0]),
        .Q(\data_p2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[10] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[10]),
        .Q(\data_p2_reg_n_0_[10] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[11] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[11]),
        .Q(\data_p2_reg_n_0_[11] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[12] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[12]),
        .Q(\data_p2_reg_n_0_[12] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[13] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[13]),
        .Q(\data_p2_reg_n_0_[13] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[14] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[14]),
        .Q(\data_p2_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[15] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[15]),
        .Q(\data_p2_reg_n_0_[15] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[1]),
        .Q(\data_p2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[2] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[2]),
        .Q(\data_p2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[3]),
        .Q(\data_p2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[4] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[4]),
        .Q(\data_p2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[5] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[5]),
        .Q(\data_p2_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[6] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[6]),
        .Q(\data_p2_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[7] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[7]),
        .Q(\data_p2_reg_n_0_[7] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[8] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[8]),
        .Q(\data_p2_reg_n_0_[8] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[9] 
       (.C(ap_clk),
        .CE(load_p2_0),
        .D(S_AXIS_TDATA[9]),
        .Q(\data_p2_reg_n_0_[9] ),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[0]_i_1 
       (.I0(RESIZE[0]),
        .I1(\dc_fu_192_reg[15] [0]),
        .O(\dc_fu_192_reg[13] [0]));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[15]_i_10 
       (.I0(RESIZE[8]),
        .I1(\dc_fu_192_reg[15] [8]),
        .O(\dc_fu_192[15]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_11 
       (.I0(\data_p1_reg_n_0_[15] ),
        .I1(\dc_fu_192_reg[15] [15]),
        .O(\dc_fu_192[15]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_12 
       (.I0(\data_p1_reg_n_0_[14] ),
        .I1(\dc_fu_192_reg[15] [14]),
        .O(\dc_fu_192[15]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_13 
       (.I0(\data_p1_reg_n_0_[13] ),
        .I1(\dc_fu_192_reg[15] [13]),
        .O(\dc_fu_192[15]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_14 
       (.I0(\data_p1_reg_n_0_[12] ),
        .I1(\dc_fu_192_reg[15] [12]),
        .O(\dc_fu_192[15]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_15 
       (.I0(\data_p1_reg_n_0_[11] ),
        .I1(\dc_fu_192_reg[15] [11]),
        .O(\dc_fu_192[15]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_16 
       (.I0(\data_p1_reg_n_0_[10] ),
        .I1(\dc_fu_192_reg[15] [10]),
        .O(\dc_fu_192[15]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_17 
       (.I0(\data_p1_reg_n_0_[9] ),
        .I1(\dc_fu_192_reg[15] [9]),
        .O(\dc_fu_192[15]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_18 
       (.I0(\data_p1_reg_n_0_[8] ),
        .I1(\dc_fu_192_reg[15] [8]),
        .O(\dc_fu_192[15]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_3 
       (.I0(\dc_fu_192_reg[15] [14]),
        .I1(\dc_fu_192_reg[15] [15]),
        .O(\dc_fu_192[15]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_4 
       (.I0(\dc_fu_192_reg[15] [13]),
        .I1(\dc_fu_192_reg[15] [14]),
        .O(\dc_fu_192[15]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_5 
       (.I0(\dc_fu_192_reg[15] [12]),
        .I1(\dc_fu_192_reg[15] [13]),
        .O(\dc_fu_192[15]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_6 
       (.I0(\dc_fu_192_reg[15] [11]),
        .I1(\dc_fu_192_reg[15] [12]),
        .O(\dc_fu_192[15]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_7 
       (.I0(\dc_fu_192_reg[15] [10]),
        .I1(\dc_fu_192_reg[15] [11]),
        .O(\dc_fu_192[15]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[15]_i_8 
       (.I0(\dc_fu_192_reg[15] [10]),
        .I1(\dc_fu_192_reg[15]_i_2_n_0 ),
        .O(\dc_fu_192[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[15]_i_9 
       (.I0(RESIZE[9]),
        .I1(\dc_fu_192_reg[15] [9]),
        .O(\dc_fu_192[15]_i_9_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_10 
       (.I0(RESIZE[0]),
        .I1(\dc_fu_192_reg[15] [0]),
        .O(\dc_fu_192[7]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_11 
       (.I0(\data_p1_reg_n_0_[7] ),
        .I1(\dc_fu_192_reg[15] [7]),
        .O(\dc_fu_192[7]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_12 
       (.I0(\data_p1_reg_n_0_[6] ),
        .I1(\dc_fu_192_reg[15] [6]),
        .O(\dc_fu_192[7]_i_12_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_13 
       (.I0(\data_p1_reg_n_0_[5] ),
        .I1(\dc_fu_192_reg[15] [5]),
        .O(\dc_fu_192[7]_i_13_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_14 
       (.I0(\data_p1_reg_n_0_[4] ),
        .I1(\dc_fu_192_reg[15] [4]),
        .O(\dc_fu_192[7]_i_14_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_15 
       (.I0(\data_p1_reg_n_0_[3] ),
        .I1(\dc_fu_192_reg[15] [3]),
        .O(\dc_fu_192[7]_i_15_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_16 
       (.I0(\data_p1_reg_n_0_[2] ),
        .I1(\dc_fu_192_reg[15] [2]),
        .O(\dc_fu_192[7]_i_16_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_17 
       (.I0(\data_p1_reg_n_0_[1] ),
        .I1(\dc_fu_192_reg[15] [1]),
        .O(\dc_fu_192[7]_i_17_n_0 ));
  LUT2 #(
    .INIT(4'h9)) 
    \dc_fu_192[7]_i_18 
       (.I0(\data_p1_reg_n_0_[0] ),
        .I1(\dc_fu_192_reg[15] [0]),
        .O(\dc_fu_192[7]_i_18_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_3 
       (.I0(RESIZE[7]),
        .I1(\dc_fu_192_reg[15] [7]),
        .O(\dc_fu_192[7]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_4 
       (.I0(RESIZE[6]),
        .I1(\dc_fu_192_reg[15] [6]),
        .O(\dc_fu_192[7]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_5 
       (.I0(RESIZE[5]),
        .I1(\dc_fu_192_reg[15] [5]),
        .O(\dc_fu_192[7]_i_5_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_6 
       (.I0(RESIZE[4]),
        .I1(\dc_fu_192_reg[15] [4]),
        .O(\dc_fu_192[7]_i_6_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_7 
       (.I0(RESIZE[3]),
        .I1(\dc_fu_192_reg[15] [3]),
        .O(\dc_fu_192[7]_i_7_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_8 
       (.I0(RESIZE[2]),
        .I1(\dc_fu_192_reg[15] [2]),
        .O(\dc_fu_192[7]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \dc_fu_192[7]_i_9 
       (.I0(RESIZE[1]),
        .I1(\dc_fu_192_reg[15] [1]),
        .O(\dc_fu_192[7]_i_9_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \dc_fu_192_reg[15]_i_1 
       (.CI(\dc_fu_192_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_dc_fu_192_reg[15]_i_1_CO_UNCONNECTED [7],\dc_fu_192_reg[15]_i_1_n_1 ,\dc_fu_192_reg[15]_i_1_n_2 ,\dc_fu_192_reg[15]_i_1_n_3 ,\dc_fu_192_reg[15]_i_1_n_4 ,\dc_fu_192_reg[15]_i_1_n_5 ,\dc_fu_192_reg[15]_i_1_n_6 ,\dc_fu_192_reg[15]_i_1_n_7 }),
        .DI({1'b0,\dc_fu_192_reg[15] [13:10],\dc_fu_192_reg[15]_i_2_n_0 ,RESIZE[9:8]}),
        .O(\dc_fu_192_reg[13] [15:8]),
        .S({\dc_fu_192[15]_i_3_n_0 ,\dc_fu_192[15]_i_4_n_0 ,\dc_fu_192[15]_i_5_n_0 ,\dc_fu_192[15]_i_6_n_0 ,\dc_fu_192[15]_i_7_n_0 ,\dc_fu_192[15]_i_8_n_0 ,\dc_fu_192[15]_i_9_n_0 ,\dc_fu_192[15]_i_10_n_0 }));
  CARRY8 \dc_fu_192_reg[15]_i_2 
       (.CI(\dc_fu_192_reg[7]_i_2_n_0 ),
        .CI_TOP(1'b0),
        .CO({\dc_fu_192_reg[15]_i_2_n_0 ,\dc_fu_192_reg[15]_i_2_n_1 ,\dc_fu_192_reg[15]_i_2_n_2 ,\dc_fu_192_reg[15]_i_2_n_3 ,\dc_fu_192_reg[15]_i_2_n_4 ,\dc_fu_192_reg[15]_i_2_n_5 ,\dc_fu_192_reg[15]_i_2_n_6 ,\dc_fu_192_reg[15]_i_2_n_7 }),
        .DI({\dc_fu_192_reg[15] [15],\data_p1_reg_n_0_[14] ,\data_p1_reg_n_0_[13] ,\data_p1_reg_n_0_[12] ,\data_p1_reg_n_0_[11] ,\data_p1_reg_n_0_[10] ,\data_p1_reg_n_0_[9] ,\data_p1_reg_n_0_[8] }),
        .O(RESIZE[9:2]),
        .S({\dc_fu_192[15]_i_11_n_0 ,\dc_fu_192[15]_i_12_n_0 ,\dc_fu_192[15]_i_13_n_0 ,\dc_fu_192[15]_i_14_n_0 ,\dc_fu_192[15]_i_15_n_0 ,\dc_fu_192[15]_i_16_n_0 ,\dc_fu_192[15]_i_17_n_0 ,\dc_fu_192[15]_i_18_n_0 }));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \dc_fu_192_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\dc_fu_192_reg[7]_i_1_n_0 ,\dc_fu_192_reg[7]_i_1_n_1 ,\dc_fu_192_reg[7]_i_1_n_2 ,\dc_fu_192_reg[7]_i_1_n_3 ,\dc_fu_192_reg[7]_i_1_n_4 ,\dc_fu_192_reg[7]_i_1_n_5 ,\dc_fu_192_reg[7]_i_1_n_6 ,\dc_fu_192_reg[7]_i_1_n_7 }),
        .DI(RESIZE[7:0]),
        .O({\dc_fu_192_reg[13] [7:1],dc_3_fu_431_p2[0]}),
        .S({\dc_fu_192[7]_i_3_n_0 ,\dc_fu_192[7]_i_4_n_0 ,\dc_fu_192[7]_i_5_n_0 ,\dc_fu_192[7]_i_6_n_0 ,\dc_fu_192[7]_i_7_n_0 ,\dc_fu_192[7]_i_8_n_0 ,\dc_fu_192[7]_i_9_n_0 ,\dc_fu_192[7]_i_10_n_0 }));
  CARRY8 \dc_fu_192_reg[7]_i_2 
       (.CI(1'b1),
        .CI_TOP(1'b0),
        .CO({\dc_fu_192_reg[7]_i_2_n_0 ,\dc_fu_192_reg[7]_i_2_n_1 ,\dc_fu_192_reg[7]_i_2_n_2 ,\dc_fu_192_reg[7]_i_2_n_3 ,\dc_fu_192_reg[7]_i_2_n_4 ,\dc_fu_192_reg[7]_i_2_n_5 ,\dc_fu_192_reg[7]_i_2_n_6 ,\dc_fu_192_reg[7]_i_2_n_7 }),
        .DI({\data_p1_reg_n_0_[7] ,\data_p1_reg_n_0_[6] ,\data_p1_reg_n_0_[5] ,\data_p1_reg_n_0_[4] ,\data_p1_reg_n_0_[3] ,\data_p1_reg_n_0_[2] ,\data_p1_reg_n_0_[1] ,\data_p1_reg_n_0_[0] }),
        .O({RESIZE[1:0],\NLW_dc_fu_192_reg[7]_i_2_O_UNCONNECTED [5:0]}),
        .S({\dc_fu_192[7]_i_11_n_0 ,\dc_fu_192[7]_i_12_n_0 ,\dc_fu_192[7]_i_13_n_0 ,\dc_fu_192[7]_i_14_n_0 ,\dc_fu_192[7]_i_15_n_0 ,\dc_fu_192[7]_i_16_n_0 ,\dc_fu_192[7]_i_17_n_0 ,\dc_fu_192[7]_i_18_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \first_half_fu_196[0]_i_1 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(\first_half_fu_196[0]_i_2_n_0 ),
        .I2(first_half_fu_196),
        .O(\hb_val_2_reg_1936_reg[0]_0 ));
  LUT6 #(
    .INIT(64'h4000400040000000)) 
    \first_half_fu_196[0]_i_2 
       (.I0(\hb_parity_fu_240_reg[0] ),
        .I1(ap_block_pp0_stage0_11001_grp134_in),
        .I2(\frame_len_fu_220[7]_i_6_n_0 ),
        .I3(boundary_reg_1932),
        .I4(\state_fu_236_reg[1]_0 ),
        .I5(\state_fu_236_reg[0]_1 ),
        .O(\first_half_fu_196[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair38" *) 
  LUT4 #(
    .INIT(16'hAA8A)) 
    \frame_len_fu_220[0]_i_1 
       (.I0(state_fu_236),
        .I1(hb_shift_1_fu_877_p3),
        .I2(first_half_fu_196),
        .I3(\payload_cnt_fu_204_reg[15]_0 [0]),
        .O(\rx_bits_fu_232_reg[6] [0]));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \frame_len_fu_220[15]_i_1 
       (.I0(\boundary_reg_1932_reg[0] ),
        .I1(\len_idx_fu_224_reg[0]_0 ),
        .O(E));
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[1]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [0]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [1]),
        .O(\rx_bits_fu_232_reg[6] [1]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[2]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [1]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [2]),
        .O(\rx_bits_fu_232_reg[6] [2]));
  (* SOFT_HLUTNM = "soft_lutpair50" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[3]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [2]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [3]),
        .O(\rx_bits_fu_232_reg[6] [3]));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[4]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [3]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [4]),
        .O(\rx_bits_fu_232_reg[6] [4]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[5]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [4]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [5]),
        .O(\rx_bits_fu_232_reg[6] [5]));
  (* SOFT_HLUTNM = "soft_lutpair49" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[6]_i_1 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [5]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [6]),
        .O(\rx_bits_fu_232_reg[6] [6]));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hFFF8)) 
    \frame_len_fu_220[7]_i_1 
       (.I0(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I1(armed_fu_200050_out),
        .I2(Q[0]),
        .I3(E),
        .O(\ap_CS_fsm_reg[0]_2 [0]));
  LUT6 #(
    .INIT(64'h0400000000000000)) 
    \frame_len_fu_220[7]_i_2 
       (.I0(\frame_len_fu_220[7]_i_4_n_0 ),
        .I1(boundary_reg_1932),
        .I2(\frame_len_fu_220[7]_i_5_n_0 ),
        .I3(ap_block_pp0_stage0_11001_grp134_in),
        .I4(\frame_len_fu_220[7]_i_6_n_0 ),
        .I5(icmp_ln157_fu_670_p2),
        .O(\boundary_reg_1932_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT3 #(
    .INIT(8'hA8)) 
    \frame_len_fu_220[7]_i_3 
       (.I0(state_fu_236),
        .I1(\frame_len_fu_220_reg[7] [6]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [7]),
        .O(\rx_bits_fu_232_reg[6] [7]));
  LUT5 #(
    .INIT(32'h9F9F9FFF)) 
    \frame_len_fu_220[7]_i_4 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(first_half_fu_196),
        .I2(\hb_parity_fu_240_reg[0] ),
        .I3(\state_fu_236_reg[1]_0 ),
        .I4(\state_fu_236_reg[0]_1 ),
        .O(\frame_len_fu_220[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT4 #(
    .INIT(16'hBFFF)) 
    \frame_len_fu_220[7]_i_5 
       (.I0(\rx_bit_cnt_fu_228_reg[0]_0 [3]),
        .I1(\rx_bit_cnt_fu_228_reg[0]_0 [2]),
        .I2(\rx_bit_cnt_fu_228_reg[0]_0 [1]),
        .I3(\rx_bit_cnt_fu_228_reg[0]_0 [0]),
        .O(\frame_len_fu_220[7]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \frame_len_fu_220[7]_i_6 
       (.I0(Q[1]),
        .I1(\hb_shift_fu_216_reg[30] ),
        .O(\frame_len_fu_220[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair52" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \frame_len_fu_220[7]_i_7 
       (.I0(\len_idx_fu_224_reg[0]_0 ),
        .I1(\boundary_reg_1932_reg[0] ),
        .O(state_fu_236));
  LUT5 #(
    .INIT(32'h474400CF)) 
    \hb_parity_fu_240[0]_i_1 
       (.I0(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I1(armed_fu_200050_out),
        .I2(Q[0]),
        .I3(\hb_parity_fu_240[0]_i_2_n_0 ),
        .I4(\hb_parity_fu_240_reg[0] ),
        .O(\ap_CS_fsm_reg[0] ));
  LUT6 #(
    .INIT(64'h1FFFFFFFFFFFFFFF)) 
    \hb_parity_fu_240[0]_i_2 
       (.I0(\state_fu_236_reg[0]_1 ),
        .I1(\state_fu_236_reg[1]_0 ),
        .I2(boundary_reg_1932),
        .I3(\hb_shift_fu_216_reg[30] ),
        .I4(Q[1]),
        .I5(ap_block_pp0_stage0_11001_grp134_in),
        .O(\hb_parity_fu_240[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000008000)) 
    \hb_shift_fu_216[30]_i_1 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(boundary_reg_1932),
        .I2(\hb_shift_fu_216_reg[30] ),
        .I3(Q[1]),
        .I4(\state_fu_236_reg[1]_0 ),
        .I5(\state_fu_236_reg[0]_1 ),
        .O(\boundary_reg_1932_reg[0]_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT5 #(
    .INIT(32'h0000BEEE)) 
    \hb_val_2_reg_1936[0]_i_1 
       (.I0(\hb_val_2_reg_1936[0]_i_2_n_0 ),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [5]),
        .I2(\hb_val_2_reg_1936[0]_i_3_n_0 ),
        .I3(\hb_val_2_reg_1936_reg[0]_1 [4]),
        .I4(\hb_val_2_reg_1936[0]_i_4_n_0 ),
        .O(hb_val_2_fu_567_p2));
  LUT6 #(
    .INIT(64'h7FFFFFFEAAAAAAAA)) 
    \hb_val_2_reg_1936[0]_i_2 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [4]),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .I2(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I3(level_fu_437_p2),
        .I4(\hb_val_2_reg_1936_reg[0]_1 [2]),
        .I5(\hb_val_2_reg_1936_reg[0]_1 [3]),
        .O(\hb_val_2_reg_1936[0]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \hb_val_2_reg_1936[0]_i_3 
       (.I0(\hb_val_2_reg_1936_reg[0]_1 [3]),
        .I1(\hb_val_2_reg_1936_reg[0]_1 [1]),
        .I2(\hb_val_2_reg_1936_reg[0]_1 [0]),
        .I3(level_fu_437_p2),
        .I4(\hb_val_2_reg_1936_reg[0]_1 [2]),
        .O(\hb_val_2_reg_1936[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hA0A0B0BBB0BBB0BB)) 
    \hb_val_2_reg_1936[0]_i_4 
       (.I0(\cnt_fu_244[5]_i_4_n_0 ),
        .I1(\cnt_fu_244_reg[1] [4]),
        .I2(\cnt_fu_244[5]_i_3_n_0 ),
        .I3(\cnt_fu_244_reg[1] [5]),
        .I4(ap_enable_reg_pp0_iter0),
        .I5(Q[1]),
        .O(\hb_val_2_reg_1936[0]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \icmp_ln157_reg_1971[0]_i_1 
       (.I0(\state_fu_236_reg[0]_1 ),
        .I1(\state_fu_236_reg[1]_0 ),
        .O(icmp_ln157_fu_670_p2));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT4 #(
    .INIT(16'hF7F0)) 
    \len_idx_fu_224[0]_i_1 
       (.I0(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I1(armed_fu_200050_out),
        .I2(\boundary_reg_1932_reg[0] ),
        .I3(\len_idx_fu_224_reg[0]_0 ),
        .O(\len_idx_fu_224_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair46" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \level_reg_1921[0]_i_1 
       (.I0(level_fu_437_p2),
        .I1(ap_enable_reg_pp0_iter0_reg),
        .I2(level_reg_1921),
        .O(\level_reg_1921_reg[0] ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \payload_cnt_fu_204[10]_i_1 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [10]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [8]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [6]),
        .I3(\payload_cnt_fu_204_reg[5] ),
        .I4(\payload_cnt_fu_204_reg[15]_1 [7]),
        .I5(\payload_cnt_fu_204_reg[15]_1 [9]),
        .O(\payload_cnt_fu_204_reg[15] [2]));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \payload_cnt_fu_204[10]_i_2 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [5]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [3]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [1]),
        .I3(\payload_cnt_fu_204_reg[15]_1 [0]),
        .I4(\payload_cnt_fu_204_reg[15]_1 [2]),
        .I5(\payload_cnt_fu_204_reg[15]_1 [4]),
        .O(\payload_cnt_fu_204_reg[5] ));
  (* SOFT_HLUTNM = "soft_lutpair43" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \payload_cnt_fu_204[15]_i_1 
       (.I0(Q[0]),
        .I1(\payload_cnt_fu_204[15]_i_4_n_0 ),
        .I2(state_fu_236),
        .O(\ap_CS_fsm_reg[0]_4 ));
  (* SOFT_HLUTNM = "soft_lutpair40" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \payload_cnt_fu_204[15]_i_10 
       (.I0(\frame_len_fu_220_reg[7] [3]),
        .I1(\payload_cnt_fu_204_reg[15]_0 [4]),
        .I2(\frame_len_fu_220_reg[7] [0]),
        .I3(\payload_cnt_fu_204_reg[15]_0 [1]),
        .O(\payload_cnt_fu_204[15]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFB)) 
    \payload_cnt_fu_204[15]_i_11 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(first_half_fu_196),
        .I2(\payload_cnt_fu_204_reg[15]_0 [0]),
        .I3(\payload_cnt_fu_204_reg[15]_0 [10]),
        .I4(\payload_cnt_fu_204_reg[15]_0 [9]),
        .I5(\payload_cnt_fu_204_reg[15]_0 [8]),
        .O(\payload_cnt_fu_204[15]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'hA2)) 
    \payload_cnt_fu_204[15]_i_2 
       (.I0(\payload_cnt_fu_204[15]_i_5_n_0 ),
        .I1(\state_fu_236_reg[0]_1 ),
        .I2(\state_fu_236_reg[1]_0 ),
        .O(\state_fu_236_reg[0]_0 ));
  LUT6 #(
    .INIT(64'h6AAAAAAAAAAAAAAA)) 
    \payload_cnt_fu_204[15]_i_3 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [15]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [13]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [11]),
        .I3(\payload_cnt_fu_204_reg[10] ),
        .I4(\payload_cnt_fu_204_reg[15]_1 [12]),
        .I5(\payload_cnt_fu_204_reg[15]_1 [14]),
        .O(\payload_cnt_fu_204_reg[15] [3]));
  LUT6 #(
    .INIT(64'h0001000000000001)) 
    \payload_cnt_fu_204[15]_i_4 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [14]),
        .I1(\payload_cnt_fu_204_reg[15]_0 [12]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [13]),
        .I3(\payload_cnt_fu_204_reg[15]_0 [15]),
        .I4(\payload_cnt_fu_204_reg[15]_0 [11]),
        .I5(\payload_cnt_fu_204[15]_i_7_n_0 ),
        .O(\payload_cnt_fu_204[15]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000800000)) 
    \payload_cnt_fu_204[15]_i_5 
       (.I0(Q[1]),
        .I1(\hb_shift_fu_216_reg[30] ),
        .I2(ap_block_pp0_stage0_11001_grp134_in),
        .I3(\frame_len_fu_220[7]_i_5_n_0 ),
        .I4(boundary_reg_1932),
        .I5(\frame_len_fu_220[7]_i_4_n_0 ),
        .O(\payload_cnt_fu_204[15]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \payload_cnt_fu_204[15]_i_6 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [10]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [8]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [6]),
        .I3(\payload_cnt_fu_204_reg[5] ),
        .I4(\payload_cnt_fu_204_reg[15]_1 [7]),
        .I5(\payload_cnt_fu_204_reg[15]_1 [9]),
        .O(\payload_cnt_fu_204_reg[10] ));
  LUT6 #(
    .INIT(64'h0000000000000008)) 
    \payload_cnt_fu_204[15]_i_7 
       (.I0(\payload_cnt_fu_204[15]_i_8_n_0 ),
        .I1(\payload_cnt_fu_204[15]_i_9_n_0 ),
        .I2(\payload_cnt_fu_204_reg[15]_0 [6]),
        .I3(\frame_len_fu_220_reg[7] [5]),
        .I4(\payload_cnt_fu_204[15]_i_10_n_0 ),
        .I5(\payload_cnt_fu_204[15]_i_11_n_0 ),
        .O(\payload_cnt_fu_204[15]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \payload_cnt_fu_204[15]_i_8 
       (.I0(\frame_len_fu_220_reg[7] [2]),
        .I1(\payload_cnt_fu_204_reg[15]_0 [3]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [2]),
        .I3(\frame_len_fu_220_reg[7] [1]),
        .I4(\payload_cnt_fu_204_reg[15]_0 [7]),
        .I5(\frame_len_fu_220_reg[7] [6]),
        .O(\payload_cnt_fu_204[15]_i_8_n_0 ));
  LUT2 #(
    .INIT(4'h1)) 
    \payload_cnt_fu_204[15]_i_9 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [5]),
        .I1(\frame_len_fu_220_reg[7] [4]),
        .O(\payload_cnt_fu_204[15]_i_9_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \payload_cnt_fu_204[8]_i_1 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [8]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [6]),
        .I2(\payload_cnt_fu_204_reg[5] ),
        .I3(\payload_cnt_fu_204_reg[15]_1 [7]),
        .O(\payload_cnt_fu_204_reg[15] [0]));
  (* SOFT_HLUTNM = "soft_lutpair29" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \payload_cnt_fu_204[9]_i_1 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [9]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [7]),
        .I2(\payload_cnt_fu_204_reg[5] ),
        .I3(\payload_cnt_fu_204_reg[15]_1 [6]),
        .I4(\payload_cnt_fu_204_reg[15]_1 [8]),
        .O(\payload_cnt_fu_204_reg[15] [1]));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \payload_cnt_load_reg_1975[15]_i_1 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(\hb_shift_fu_216_reg[30] ),
        .I2(Q[1]),
        .O(ap_enable_reg_pp0_iter1_reg));
  LUT3 #(
    .INIT(8'h2A)) 
    \pre_run_fu_208[0]_i_1 
       (.I0(\pre_run_fu_208[7]_i_5_n_0 ),
        .I1(\pre_run_fu_208[3]_i_2_n_0 ),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .O(\pre_run_fu_208_reg[6] [0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT4 #(
    .INIT(16'h28AA)) 
    \pre_run_fu_208[1]_i_1 
       (.I0(\pre_run_fu_208[7]_i_5_n_0 ),
        .I1(\pre_run_fu_208_reg[7] [1]),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .I3(\pre_run_fu_208[3]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [1]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT5 #(
    .INIT(32'h2888AAAA)) 
    \pre_run_fu_208[2]_i_1 
       (.I0(\pre_run_fu_208[7]_i_5_n_0 ),
        .I1(\pre_run_fu_208_reg[7] [2]),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .I3(\pre_run_fu_208_reg[7] [1]),
        .I4(\pre_run_fu_208[3]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [2]));
  LUT6 #(
    .INIT(64'h28888888AAAAAAAA)) 
    \pre_run_fu_208[3]_i_1 
       (.I0(\pre_run_fu_208[7]_i_5_n_0 ),
        .I1(\pre_run_fu_208_reg[7] [3]),
        .I2(\pre_run_fu_208_reg[7] [2]),
        .I3(\pre_run_fu_208_reg[7] [1]),
        .I4(\pre_run_fu_208_reg[7] [0]),
        .I5(\pre_run_fu_208[3]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [3]));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \pre_run_fu_208[3]_i_2 
       (.I0(\pre_run_fu_208_reg[7] [7]),
        .I1(\pre_run_fu_208[7]_i_6_n_0 ),
        .I2(\pre_run_fu_208_reg[7] [6]),
        .O(\pre_run_fu_208[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0F0000006F60FFFF)) 
    \pre_run_fu_208[4]_i_1 
       (.I0(hb_shift_1_fu_877_p3__0[0]),
        .I1(hb_shift_1_fu_877_p3),
        .I2(\pre_run_fu_208[7]_i_4_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [4]),
        .I4(armed_fu_200050_out),
        .I5(\pre_run_fu_208[4]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [4]));
  LUT5 #(
    .INIT(32'h007FFF00)) 
    \pre_run_fu_208[4]_i_2 
       (.I0(\pre_run_fu_208_reg[7] [6]),
        .I1(\pre_run_fu_208_reg[7] [5]),
        .I2(\pre_run_fu_208_reg[7] [7]),
        .I3(\pre_run_fu_208[4]_i_3_n_0 ),
        .I4(\pre_run_fu_208_reg[7] [4]),
        .O(\pre_run_fu_208[4]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \pre_run_fu_208[4]_i_3 
       (.I0(\pre_run_fu_208_reg[7] [2]),
        .I1(\pre_run_fu_208_reg[7] [1]),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .I3(\pre_run_fu_208_reg[7] [3]),
        .O(\pre_run_fu_208[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0F0000006F60FFFF)) 
    \pre_run_fu_208[5]_i_1 
       (.I0(hb_shift_1_fu_877_p3__0[0]),
        .I1(hb_shift_1_fu_877_p3),
        .I2(\pre_run_fu_208[7]_i_4_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [5]),
        .I4(armed_fu_200050_out),
        .I5(\pre_run_fu_208[5]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [5]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT4 #(
    .INIT(16'h700F)) 
    \pre_run_fu_208[5]_i_2 
       (.I0(\pre_run_fu_208_reg[7] [6]),
        .I1(\pre_run_fu_208_reg[7] [7]),
        .I2(\pre_run_fu_208[5]_i_3_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [5]),
        .O(\pre_run_fu_208[5]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \pre_run_fu_208[5]_i_3 
       (.I0(\pre_run_fu_208_reg[7] [4]),
        .I1(\pre_run_fu_208_reg[7] [3]),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .I3(\pre_run_fu_208_reg[7] [1]),
        .I4(\pre_run_fu_208_reg[7] [2]),
        .O(\pre_run_fu_208[5]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h0F0000006F60FFFF)) 
    \pre_run_fu_208[6]_i_1 
       (.I0(hb_shift_1_fu_877_p3__0[0]),
        .I1(hb_shift_1_fu_877_p3),
        .I2(\pre_run_fu_208[7]_i_4_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [6]),
        .I4(armed_fu_200050_out),
        .I5(\pre_run_fu_208[6]_i_2_n_0 ),
        .O(\pre_run_fu_208_reg[6] [6]));
  (* SOFT_HLUTNM = "soft_lutpair42" *) 
  LUT3 #(
    .INIT(8'h43)) 
    \pre_run_fu_208[6]_i_2 
       (.I0(\pre_run_fu_208_reg[7] [7]),
        .I1(\pre_run_fu_208[7]_i_6_n_0 ),
        .I2(\pre_run_fu_208_reg[7] [6]),
        .O(\pre_run_fu_208[6]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'h8888FFF8)) 
    \pre_run_fu_208[7]_i_1 
       (.I0(armed_fu_200050_out),
        .I1(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I2(Q[0]),
        .I3(\boundary_reg_1932_reg[0]_0 ),
        .I4(\hb_shift_fu_216_reg[0] ),
        .O(\ap_CS_fsm_reg[0]_1 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT5 #(
    .INIT(32'hAEEAAAAA)) 
    \pre_run_fu_208[7]_i_2 
       (.I0(armed_fu_200050_out),
        .I1(\pre_run_fu_208[7]_i_4_n_0 ),
        .I2(hb_shift_1_fu_877_p3__0[0]),
        .I3(hb_shift_1_fu_877_p3),
        .I4(ap_block_pp0_stage0_11001_grp134_in),
        .O(\hb_shift_fu_216_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair37" *) 
  LUT4 #(
    .INIT(16'hAA80)) 
    \pre_run_fu_208[7]_i_3 
       (.I0(\pre_run_fu_208[7]_i_5_n_0 ),
        .I1(\pre_run_fu_208_reg[7] [6]),
        .I2(\pre_run_fu_208[7]_i_6_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [7]),
        .O(\pre_run_fu_208_reg[6] [7]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h10000000)) 
    \pre_run_fu_208[7]_i_4 
       (.I0(\state_fu_236_reg[0]_1 ),
        .I1(\state_fu_236_reg[1]_0 ),
        .I2(Q[1]),
        .I3(\hb_shift_fu_216_reg[30] ),
        .I4(boundary_reg_1932),
        .O(\pre_run_fu_208[7]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT5 #(
    .INIT(32'h2EE2FFFF)) 
    \pre_run_fu_208[7]_i_5 
       (.I0(\pre_run_fu_208_reg[7] [7]),
        .I1(\pre_run_fu_208[7]_i_4_n_0 ),
        .I2(hb_shift_1_fu_877_p3),
        .I3(hb_shift_1_fu_877_p3__0[0]),
        .I4(armed_fu_200050_out),
        .O(\pre_run_fu_208[7]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \pre_run_fu_208[7]_i_6 
       (.I0(\pre_run_fu_208_reg[7] [5]),
        .I1(\pre_run_fu_208_reg[7] [2]),
        .I2(\pre_run_fu_208_reg[7] [1]),
        .I3(\pre_run_fu_208_reg[7] [0]),
        .I4(\pre_run_fu_208_reg[7] [3]),
        .I5(\pre_run_fu_208_reg[7] [4]),
        .O(\pre_run_fu_208[7]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h80800000FF807F00)) 
    \prev_level_reg_278[0]_i_1 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(\hb_shift_fu_216_reg[30] ),
        .I2(Q[1]),
        .I3(\prev_level_reg_278_reg[0] ),
        .I4(level_reg_1921),
        .I5(Q[0]),
        .O(ap_enable_reg_pp0_iter1_reg_0));
  (* SOFT_HLUTNM = "soft_lutpair32" *) 
  LUT4 #(
    .INIT(16'hF3E2)) 
    \rx_bit_cnt_fu_228[3]_i_1 
       (.I0(Q[0]),
        .I1(armed_fu_200050_out),
        .I2(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I3(\payload_cnt_fu_204[15]_i_5_n_0 ),
        .O(\ap_CS_fsm_reg[0]_3 ));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT5 #(
    .INIT(32'h0000FF7F)) 
    \rx_bit_cnt_fu_228[3]_i_2 
       (.I0(\rx_bit_cnt_fu_228_reg[0]_0 [0]),
        .I1(\rx_bit_cnt_fu_228_reg[0]_0 [1]),
        .I2(\rx_bit_cnt_fu_228_reg[0]_0 [2]),
        .I3(\rx_bit_cnt_fu_228_reg[0]_0 [3]),
        .I4(\rx_bit_cnt_fu_228[3]_i_4_n_0 ),
        .O(\rx_bit_cnt_fu_228_reg[0] ));
  LUT6 #(
    .INIT(64'hFF1F1FFFFFFFFFFF)) 
    \rx_bit_cnt_fu_228[3]_i_4 
       (.I0(\state_fu_236_reg[0]_1 ),
        .I1(\state_fu_236_reg[1]_0 ),
        .I2(\hb_parity_fu_240_reg[0] ),
        .I3(first_half_fu_196),
        .I4(hb_shift_1_fu_877_p3),
        .I5(\rx_bits_fu_232[6]_i_5_n_0 ),
        .O(\rx_bit_cnt_fu_228[3]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair51" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \rx_bits_2_reg_1962[7]_i_1 
       (.I0(Q[1]),
        .I1(ap_block_pp0_stage0_11001_grp134_in),
        .O(p_35_in));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hEA)) 
    \rx_bits_fu_232[6]_i_1 
       (.I0(Q[0]),
        .I1(armed_fu_200050_out),
        .I2(\rx_bits_fu_232[6]_i_4_n_0 ),
        .O(\ap_CS_fsm_reg[0]_2 [1]));
  LUT6 #(
    .INIT(64'hFFFFFFFFEFEEFFEF)) 
    \rx_bits_fu_232[6]_i_10 
       (.I0(\rx_bits_fu_232[6]_i_22_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_23_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_24_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_25_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_26_n_0 ),
        .I5(\rx_bits_fu_232[6]_i_27_n_0 ),
        .O(\rx_bits_fu_232[6]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'hB2FFFFB2)) 
    \rx_bits_fu_232[6]_i_11 
       (.I0(\rx_bits_fu_232[6]_i_17_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_18_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_19_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_20_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_21_n_0 ),
        .O(\rx_bits_fu_232[6]_i_11_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \rx_bits_fu_232[6]_i_12 
       (.I0(\rx_bits_fu_232[6]_i_24_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_25_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_26_n_0 ),
        .O(\rx_bits_fu_232[6]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hB24D4DB2)) 
    \rx_bits_fu_232[6]_i_13 
       (.I0(hb_shift_1_fu_877_p3__0[0]),
        .I1(hb_shift_1_fu_877_p3),
        .I2(hb_shift_1_fu_877_p3__0[2]),
        .I3(\rx_bits_fu_232[6]_i_28_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_29_n_0 ),
        .O(\rx_bits_fu_232[6]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h9600009600969600)) 
    \rx_bits_fu_232[6]_i_14 
       (.I0(\rx_bits_fu_232[6]_i_30_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_31_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_32_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_18_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_19_n_0 ),
        .I5(\rx_bits_fu_232[6]_i_17_n_0 ),
        .O(\rx_bits_fu_232[6]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \rx_bits_fu_232[6]_i_15 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(hb_shift_1_fu_877_p3__0[0]),
        .O(\rx_bits_fu_232[6]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT5 #(
    .INIT(32'h95555555)) 
    \rx_bits_fu_232[6]_i_16 
       (.I0(\pre_run_fu_208_reg[7] [4]),
        .I1(\pre_run_fu_208_reg[7] [3]),
        .I2(\pre_run_fu_208_reg[7] [0]),
        .I3(\pre_run_fu_208_reg[7] [1]),
        .I4(\pre_run_fu_208_reg[7] [2]),
        .O(\rx_bits_fu_232[6]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h6996)) 
    \rx_bits_fu_232[6]_i_17 
       (.I0(hb_shift_1_fu_877_p3__0[18]),
        .I1(hb_shift_1_fu_877_p3__0[15]),
        .I2(hb_shift_1_fu_877_p3__0[16]),
        .I3(\rx_bits_fu_232[6]_i_33_n_0 ),
        .O(\rx_bits_fu_232[6]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'h96696996)) 
    \rx_bits_fu_232[6]_i_18 
       (.I0(hb_shift_1_fu_877_p3__0[25]),
        .I1(hb_shift_1_fu_877_p3__0[21]),
        .I2(hb_shift_1_fu_877_p3__0[27]),
        .I3(hb_shift_1_fu_877_p3__0[13]),
        .I4(hb_shift_1_fu_877_p3__0[29]),
        .O(\rx_bits_fu_232[6]_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'h96696996)) 
    \rx_bits_fu_232[6]_i_19 
       (.I0(\rx_bits_fu_232[6]_i_34_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_35_n_0 ),
        .I2(hb_shift_1_fu_877_p3__0[8]),
        .I3(hb_shift_1_fu_877_p3__0[10]),
        .I4(hb_shift_1_fu_877_p3__0[1]),
        .O(\rx_bits_fu_232[6]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h2800280028000000)) 
    \rx_bits_fu_232[6]_i_2 
       (.I0(\rx_bits_fu_232[6]_i_5_n_0 ),
        .I1(hb_shift_1_fu_877_p3),
        .I2(first_half_fu_196),
        .I3(\hb_parity_fu_240_reg[0] ),
        .I4(\state_fu_236_reg[1]_0 ),
        .I5(\state_fu_236_reg[0]_1 ),
        .O(\hb_val_2_reg_1936_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT5 #(
    .INIT(32'h17717117)) 
    \rx_bits_fu_232[6]_i_20 
       (.I0(hb_shift_1_fu_877_p3__0[29]),
        .I1(hb_shift_1_fu_877_p3__0[13]),
        .I2(hb_shift_1_fu_877_p3__0[27]),
        .I3(hb_shift_1_fu_877_p3__0[21]),
        .I4(hb_shift_1_fu_877_p3__0[25]),
        .O(\rx_bits_fu_232[6]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT5 #(
    .INIT(32'h006969FF)) 
    \rx_bits_fu_232[6]_i_21 
       (.I0(hb_shift_1_fu_877_p3__0[30]),
        .I1(hb_shift_1_fu_877_p3__0[23]),
        .I2(hb_shift_1_fu_877_p3__0[28]),
        .I3(\rx_bits_fu_232[6]_i_30_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_31_n_0 ),
        .O(\rx_bits_fu_232[6]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h8A08)) 
    \rx_bits_fu_232[6]_i_22 
       (.I0(\rx_bits_fu_232[6]_i_36_n_0 ),
        .I1(hb_shift_1_fu_877_p3__0[25]),
        .I2(hb_shift_1_fu_877_p3__0[21]),
        .I3(hb_shift_1_fu_877_p3__0[27]),
        .O(\rx_bits_fu_232[6]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEFCEFFEF)) 
    \rx_bits_fu_232[6]_i_23 
       (.I0(\rx_bits_fu_232[6]_i_28_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_37_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_38_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_39_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_40_n_0 ),
        .I5(\rx_bits_fu_232[6]_i_41_n_0 ),
        .O(\rx_bits_fu_232[6]_i_23_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT5 #(
    .INIT(32'hFF696900)) 
    \rx_bits_fu_232[6]_i_24 
       (.I0(hb_shift_1_fu_877_p3__0[1]),
        .I1(hb_shift_1_fu_877_p3__0[10]),
        .I2(hb_shift_1_fu_877_p3__0[8]),
        .I3(\rx_bits_fu_232[6]_i_35_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_34_n_0 ),
        .O(\rx_bits_fu_232[6]_i_24_n_0 ));
  LUT5 #(
    .INIT(32'h8AA8A88A)) 
    \rx_bits_fu_232[6]_i_25 
       (.I0(\rx_bits_fu_232[6]_i_42_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_43_n_0 ),
        .I2(hb_shift_1_fu_877_p3__0[16]),
        .I3(hb_shift_1_fu_877_p3__0[15]),
        .I4(hb_shift_1_fu_877_p3__0[18]),
        .O(\rx_bits_fu_232[6]_i_25_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair33" *) 
  LUT4 #(
    .INIT(16'h9A59)) 
    \rx_bits_fu_232[6]_i_26 
       (.I0(\rx_bits_fu_232[6]_i_44_n_0 ),
        .I1(hb_shift_1_fu_877_p3__0[25]),
        .I2(hb_shift_1_fu_877_p3__0[21]),
        .I3(hb_shift_1_fu_877_p3__0[27]),
        .O(\rx_bits_fu_232[6]_i_26_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hB2B2B200)) 
    \rx_bits_fu_232[6]_i_27 
       (.I0(hb_shift_1_fu_877_p3__0[0]),
        .I1(hb_shift_1_fu_877_p3),
        .I2(hb_shift_1_fu_877_p3__0[2]),
        .I3(\rx_bits_fu_232[6]_i_28_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_29_n_0 ),
        .O(\rx_bits_fu_232[6]_i_27_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hB24D4DB2)) 
    \rx_bits_fu_232[6]_i_28 
       (.I0(hb_shift_1_fu_877_p3__0[22]),
        .I1(hb_shift_1_fu_877_p3__0[19]),
        .I2(hb_shift_1_fu_877_p3__0[20]),
        .I3(\rx_bits_fu_232[6]_i_45_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_46_n_0 ),
        .O(\rx_bits_fu_232[6]_i_28_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'h66969699)) 
    \rx_bits_fu_232[6]_i_29 
       (.I0(\rx_bits_fu_232[6]_i_40_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_39_n_0 ),
        .I2(hb_shift_1_fu_877_p3__0[7]),
        .I3(hb_shift_1_fu_877_p3__0[14]),
        .I4(hb_shift_1_fu_877_p3__0[12]),
        .O(\rx_bits_fu_232[6]_i_29_n_0 ));
  LUT5 #(
    .INIT(32'hA0A0A080)) 
    \rx_bits_fu_232[6]_i_3 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(\rx_bits_fu_232[6]_i_6_n_0 ),
        .I2(\pre_run_fu_208[7]_i_4_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_7_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_8_n_0 ),
        .O(armed_fu_200050_out));
  LUT3 #(
    .INIT(8'h96)) 
    \rx_bits_fu_232[6]_i_30 
       (.I0(hb_shift_1_fu_877_p3__0[20]),
        .I1(hb_shift_1_fu_877_p3__0[19]),
        .I2(hb_shift_1_fu_877_p3__0[22]),
        .O(\rx_bits_fu_232[6]_i_30_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \rx_bits_fu_232[6]_i_31 
       (.I0(hb_shift_1_fu_877_p3__0[24]),
        .I1(hb_shift_1_fu_877_p3__0[17]),
        .I2(hb_shift_1_fu_877_p3__0[26]),
        .O(\rx_bits_fu_232[6]_i_31_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \rx_bits_fu_232[6]_i_32 
       (.I0(hb_shift_1_fu_877_p3__0[30]),
        .I1(hb_shift_1_fu_877_p3__0[23]),
        .I2(hb_shift_1_fu_877_p3__0[28]),
        .O(\rx_bits_fu_232[6]_i_32_n_0 ));
  LUT6 #(
    .INIT(64'h9669699669969669)) 
    \rx_bits_fu_232[6]_i_33 
       (.I0(hb_shift_1_fu_877_p3__0[7]),
        .I1(hb_shift_1_fu_877_p3__0[12]),
        .I2(hb_shift_1_fu_877_p3__0[14]),
        .I3(hb_shift_1_fu_877_p3__0[11]),
        .I4(hb_shift_1_fu_877_p3__0[9]),
        .I5(hb_shift_1_fu_877_p3__0[5]),
        .O(\rx_bits_fu_232[6]_i_33_n_0 ));
  LUT3 #(
    .INIT(8'h96)) 
    \rx_bits_fu_232[6]_i_34 
       (.I0(hb_shift_1_fu_877_p3__0[2]),
        .I1(hb_shift_1_fu_877_p3__0[0]),
        .I2(hb_shift_1_fu_877_p3),
        .O(\rx_bits_fu_232[6]_i_34_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'h69)) 
    \rx_bits_fu_232[6]_i_35 
       (.I0(hb_shift_1_fu_877_p3__0[4]),
        .I1(hb_shift_1_fu_877_p3__0[6]),
        .I2(hb_shift_1_fu_877_p3__0[3]),
        .O(\rx_bits_fu_232[6]_i_35_n_0 ));
  LUT6 #(
    .INIT(64'hFF171717FFFFFF17)) 
    \rx_bits_fu_232[6]_i_36 
       (.I0(hb_shift_1_fu_877_p3__0[17]),
        .I1(hb_shift_1_fu_877_p3__0[26]),
        .I2(hb_shift_1_fu_877_p3__0[24]),
        .I3(hb_shift_1_fu_877_p3__0[30]),
        .I4(hb_shift_1_fu_877_p3__0[23]),
        .I5(hb_shift_1_fu_877_p3__0[28]),
        .O(\rx_bits_fu_232[6]_i_36_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT5 #(
    .INIT(32'hB2B2B200)) 
    \rx_bits_fu_232[6]_i_37 
       (.I0(hb_shift_1_fu_877_p3__0[22]),
        .I1(hb_shift_1_fu_877_p3__0[19]),
        .I2(hb_shift_1_fu_877_p3__0[20]),
        .I3(\rx_bits_fu_232[6]_i_45_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_46_n_0 ),
        .O(\rx_bits_fu_232[6]_i_37_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT3 #(
    .INIT(8'h71)) 
    \rx_bits_fu_232[6]_i_38 
       (.I0(hb_shift_1_fu_877_p3__0[12]),
        .I1(hb_shift_1_fu_877_p3__0[14]),
        .I2(hb_shift_1_fu_877_p3__0[7]),
        .O(\rx_bits_fu_232[6]_i_38_n_0 ));
  LUT3 #(
    .INIT(8'h4D)) 
    \rx_bits_fu_232[6]_i_39 
       (.I0(hb_shift_1_fu_877_p3__0[1]),
        .I1(hb_shift_1_fu_877_p3__0[8]),
        .I2(hb_shift_1_fu_877_p3__0[10]),
        .O(\rx_bits_fu_232[6]_i_39_n_0 ));
  LUT6 #(
    .INIT(64'h0001011100000001)) 
    \rx_bits_fu_232[6]_i_4 
       (.I0(\rx_bits_fu_232[6]_i_9_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_10_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_11_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_12_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_13_n_0 ),
        .I5(\rx_bits_fu_232[6]_i_14_n_0 ),
        .O(\rx_bits_fu_232[6]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair45" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \rx_bits_fu_232[6]_i_40 
       (.I0(hb_shift_1_fu_877_p3__0[6]),
        .I1(hb_shift_1_fu_877_p3__0[3]),
        .I2(hb_shift_1_fu_877_p3__0[4]),
        .O(\rx_bits_fu_232[6]_i_40_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hEAEEAAEA)) 
    \rx_bits_fu_232[6]_i_41 
       (.I0(\rx_bits_fu_232[6]_i_47_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_45_n_0 ),
        .I2(hb_shift_1_fu_877_p3__0[16]),
        .I3(hb_shift_1_fu_877_p3__0[15]),
        .I4(hb_shift_1_fu_877_p3__0[18]),
        .O(\rx_bits_fu_232[6]_i_41_n_0 ));
  LUT6 #(
    .INIT(64'h69FFFF69FF6969FF)) 
    \rx_bits_fu_232[6]_i_42 
       (.I0(hb_shift_1_fu_877_p3__0[5]),
        .I1(hb_shift_1_fu_877_p3__0[9]),
        .I2(hb_shift_1_fu_877_p3__0[11]),
        .I3(hb_shift_1_fu_877_p3__0[14]),
        .I4(hb_shift_1_fu_877_p3__0[12]),
        .I5(hb_shift_1_fu_877_p3__0[7]),
        .O(\rx_bits_fu_232[6]_i_42_n_0 ));
  LUT6 #(
    .INIT(64'h0069690069000069)) 
    \rx_bits_fu_232[6]_i_43 
       (.I0(hb_shift_1_fu_877_p3__0[5]),
        .I1(hb_shift_1_fu_877_p3__0[9]),
        .I2(hb_shift_1_fu_877_p3__0[11]),
        .I3(hb_shift_1_fu_877_p3__0[14]),
        .I4(hb_shift_1_fu_877_p3__0[12]),
        .I5(hb_shift_1_fu_877_p3__0[7]),
        .O(\rx_bits_fu_232[6]_i_43_n_0 ));
  LUT6 #(
    .INIT(64'hD4D4D42BD42B2B2B)) 
    \rx_bits_fu_232[6]_i_44 
       (.I0(hb_shift_1_fu_877_p3__0[28]),
        .I1(hb_shift_1_fu_877_p3__0[23]),
        .I2(hb_shift_1_fu_877_p3__0[30]),
        .I3(hb_shift_1_fu_877_p3__0[24]),
        .I4(hb_shift_1_fu_877_p3__0[26]),
        .I5(hb_shift_1_fu_877_p3__0[17]),
        .O(\rx_bits_fu_232[6]_i_44_n_0 ));
  LUT3 #(
    .INIT(8'h8E)) 
    \rx_bits_fu_232[6]_i_45 
       (.I0(hb_shift_1_fu_877_p3__0[9]),
        .I1(hb_shift_1_fu_877_p3__0[5]),
        .I2(hb_shift_1_fu_877_p3__0[11]),
        .O(\rx_bits_fu_232[6]_i_45_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT3 #(
    .INIT(8'hB2)) 
    \rx_bits_fu_232[6]_i_46 
       (.I0(hb_shift_1_fu_877_p3__0[16]),
        .I1(hb_shift_1_fu_877_p3__0[15]),
        .I2(hb_shift_1_fu_877_p3__0[18]),
        .O(\rx_bits_fu_232[6]_i_46_n_0 ));
  LUT6 #(
    .INIT(64'h1700000017171700)) 
    \rx_bits_fu_232[6]_i_47 
       (.I0(hb_shift_1_fu_877_p3__0[17]),
        .I1(hb_shift_1_fu_877_p3__0[26]),
        .I2(hb_shift_1_fu_877_p3__0[24]),
        .I3(hb_shift_1_fu_877_p3__0[30]),
        .I4(hb_shift_1_fu_877_p3__0[23]),
        .I5(hb_shift_1_fu_877_p3__0[28]),
        .O(\rx_bits_fu_232[6]_i_47_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair36" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \rx_bits_fu_232[6]_i_5 
       (.I0(ap_block_pp0_stage0_11001_grp134_in),
        .I1(Q[1]),
        .I2(\hb_shift_fu_216_reg[30] ),
        .I3(boundary_reg_1932),
        .O(\rx_bits_fu_232[6]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hF3F3E2A273F3E2A2)) 
    \rx_bits_fu_232[6]_i_6 
       (.I0(\pre_run_fu_208_reg[7] [6]),
        .I1(\pre_run_fu_208[7]_i_4_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_15_n_0 ),
        .I3(\pre_run_fu_208[5]_i_3_n_0 ),
        .I4(\pre_run_fu_208_reg[7] [5]),
        .I5(\pre_run_fu_208_reg[7] [7]),
        .O(\rx_bits_fu_232[6]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h8808080808080808)) 
    \rx_bits_fu_232[6]_i_7 
       (.I0(\rx_bits_fu_232[6]_i_15_n_0 ),
        .I1(\pre_run_fu_208[7]_i_4_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_16_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [7]),
        .I4(\pre_run_fu_208[7]_i_6_n_0 ),
        .I5(\pre_run_fu_208_reg[7] [6]),
        .O(\rx_bits_fu_232[6]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFEEEAAAAEEEEEEEE)) 
    \rx_bits_fu_232[6]_i_8 
       (.I0(\armed_fu_200_reg[0]_0 ),
        .I1(\pre_run_fu_208_reg[7] [7]),
        .I2(\pre_run_fu_208[7]_i_6_n_0 ),
        .I3(\pre_run_fu_208_reg[7] [6]),
        .I4(\rx_bits_fu_232[6]_i_15_n_0 ),
        .I5(\pre_run_fu_208[7]_i_4_n_0 ),
        .O(\rx_bits_fu_232[6]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT5 #(
    .INIT(32'hFFB2B200)) 
    \rx_bits_fu_232[6]_i_9 
       (.I0(\rx_bits_fu_232[6]_i_17_n_0 ),
        .I1(\rx_bits_fu_232[6]_i_18_n_0 ),
        .I2(\rx_bits_fu_232[6]_i_19_n_0 ),
        .I3(\rx_bits_fu_232[6]_i_20_n_0 ),
        .I4(\rx_bits_fu_232[6]_i_21_n_0 ),
        .O(\rx_bits_fu_232[6]_i_9_n_0 ));
  LUT5 #(
    .INIT(32'hFF77C000)) 
    \state[0]_i_1 
       (.I0(ap_enable_reg_pp0_iter0_reg),
        .I1(state),
        .I2(ack_in_t_reg_0),
        .I3(S_AXIS_TVALID),
        .I4(vld_out),
        .O(\state[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair41" *) 
  LUT4 #(
    .INIT(16'hAEFF)) 
    \state[1]_i_1 
       (.I0(ap_enable_reg_pp0_iter0_reg),
        .I1(state),
        .I2(S_AXIS_TVALID),
        .I3(vld_out),
        .O(\state[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hEEE2EEE2E2E20000)) 
    \state_fu_236[0]_i_1 
       (.I0(\state_fu_236_reg[0]_1 ),
        .I1(\state_fu_236[1]_i_2_n_0 ),
        .I2(E),
        .I3(\rx_bits_fu_232[6]_i_4_n_0 ),
        .I4(\state_fu_236[0]_i_2_n_0 ),
        .I5(armed_fu_200050_out),
        .O(\state_fu_236_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair48" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \state_fu_236[0]_i_2 
       (.I0(state_fu_236),
        .I1(\state_fu_236[1]_i_3_n_0 ),
        .O(\state_fu_236[0]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000054040004)) 
    \state_fu_236[1]_i_1 
       (.I0(armed_fu_200050_out),
        .I1(\state_fu_236_reg[1]_0 ),
        .I2(\state_fu_236[1]_i_2_n_0 ),
        .I3(state_fu_236),
        .I4(\payload_cnt_fu_204[15]_i_4_n_0 ),
        .I5(\state_fu_236[1]_i_3_n_0 ),
        .O(\state_fu_236_reg[1] ));
  LUT6 #(
    .INIT(64'h8000800080000000)) 
    \state_fu_236[1]_i_10 
       (.I0(\hb_parity_fu_240_reg[0] ),
        .I1(ap_block_pp0_stage0_11001_grp134_in),
        .I2(\frame_len_fu_220[7]_i_6_n_0 ),
        .I3(boundary_reg_1932),
        .I4(\state_fu_236_reg[1]_0 ),
        .I5(\state_fu_236_reg[0]_1 ),
        .O(\state_fu_236[1]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h0000000045004545)) 
    \state_fu_236[1]_i_11 
       (.I0(\rx_bits_fu_232[6]_i_8_n_0 ),
        .I1(\pre_run_fu_208[4]_i_2_n_0 ),
        .I2(\state_fu_236[1]_i_16_n_0 ),
        .I3(\pre_run_fu_208[7]_i_4_n_0 ),
        .I4(\pre_run_fu_208_reg[7] [4]),
        .I5(\rx_bits_fu_232[6]_i_6_n_0 ),
        .O(\state_fu_236[1]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'hFFEFFFFFFFFFFFFF)) 
    \state_fu_236[1]_i_12 
       (.I0(icmp_ln157_fu_670_p2),
        .I1(\frame_len_fu_220[7]_i_4_n_0 ),
        .I2(boundary_reg_1932),
        .I3(\frame_len_fu_220[7]_i_5_n_0 ),
        .I4(ap_block_pp0_stage0_11001_grp134_in),
        .I5(\frame_len_fu_220[7]_i_6_n_0 ),
        .O(\state_fu_236[1]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFF96F6FF6)) 
    \state_fu_236[1]_i_13 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [5]),
        .I1(\payload_cnt_fu_204_reg[15]_0 [5]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [4]),
        .I3(\state_fu_236[1]_i_17_n_0 ),
        .I4(\payload_cnt_fu_204_reg[15]_1 [4]),
        .I5(\state_fu_236[1]_i_18_n_0 ),
        .O(\state_fu_236[1]_i_13_n_0 ));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    \state_fu_236[1]_i_14 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [6]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [7]),
        .I2(\payload_cnt_fu_204_reg[5] ),
        .I3(\payload_cnt_fu_204_reg[15]_1 [6]),
        .I4(\payload_cnt_fu_204_reg[15]_0 [7]),
        .O(\state_fu_236[1]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \state_fu_236[1]_i_15 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [12]),
        .I1(\payload_cnt_fu_204_reg[10] ),
        .I2(\payload_cnt_fu_204_reg[15]_1 [11]),
        .O(\state_fu_236[1]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h28)) 
    \state_fu_236[1]_i_16 
       (.I0(\pre_run_fu_208[7]_i_4_n_0 ),
        .I1(hb_shift_1_fu_877_p3__0[0]),
        .I2(hb_shift_1_fu_877_p3),
        .O(\state_fu_236[1]_i_16_n_0 ));
  LUT4 #(
    .INIT(16'h8000)) 
    \state_fu_236[1]_i_17 
       (.I0(\payload_cnt_fu_204_reg[15]_1 [3]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [1]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [0]),
        .I3(\payload_cnt_fu_204_reg[15]_1 [2]),
        .O(\state_fu_236[1]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hEBBBBBBBBEEEEEEE)) 
    \state_fu_236[1]_i_18 
       (.I0(\state_fu_236[1]_i_19_n_0 ),
        .I1(\payload_cnt_fu_204_reg[15]_1 [3]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [1]),
        .I3(\payload_cnt_fu_204_reg[15]_1 [0]),
        .I4(\payload_cnt_fu_204_reg[15]_1 [2]),
        .I5(\payload_cnt_fu_204_reg[15]_0 [3]),
        .O(\state_fu_236[1]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'hFE7FDFBFEFF7FDFB)) 
    \state_fu_236[1]_i_19 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [1]),
        .I1(\payload_cnt_fu_204_reg[15]_0 [0]),
        .I2(\payload_cnt_fu_204_reg[15]_1 [2]),
        .I3(\payload_cnt_fu_204_reg[15]_1 [0]),
        .I4(\payload_cnt_fu_204_reg[15]_1 [1]),
        .I5(\payload_cnt_fu_204_reg[15]_0 [2]),
        .O(\state_fu_236[1]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAAAAB)) 
    \state_fu_236[1]_i_2 
       (.I0(\state_fu_236[1]_i_4_n_0 ),
        .I1(\state_fu_236[1]_i_5_n_0 ),
        .I2(\state_fu_236[1]_i_6_n_0 ),
        .I3(\state_fu_236[1]_i_7_n_0 ),
        .I4(\state_fu_236[1]_i_8_n_0 ),
        .I5(\state_fu_236[1]_i_9_n_0 ),
        .O(\state_fu_236[1]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFF90FF90FF90)) 
    \state_fu_236[1]_i_3 
       (.I0(hb_shift_1_fu_877_p3),
        .I1(first_half_fu_196),
        .I2(\state_fu_236[1]_i_10_n_0 ),
        .I3(Q[0]),
        .I4(\state_fu_236[1]_i_11_n_0 ),
        .I5(\boundary_reg_1932_reg[0]_0 ),
        .O(\state_fu_236[1]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair34" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \state_fu_236[1]_i_4 
       (.I0(\boundary_reg_1932_reg[0] ),
        .I1(armed_fu_200050_out),
        .O(\state_fu_236[1]_i_4_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \state_fu_236[1]_i_5 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [15]),
        .I1(\payload_cnt_fu_204_reg[15] [3]),
        .O(\state_fu_236[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hEFFEFFFFFFFFEFFE)) 
    \state_fu_236[1]_i_6 
       (.I0(\state_fu_236[1]_i_12_n_0 ),
        .I1(\state_fu_236[1]_i_13_n_0 ),
        .I2(\payload_cnt_fu_204_reg[15]_0 [8]),
        .I3(\payload_cnt_fu_204_reg[15] [0]),
        .I4(\payload_cnt_fu_204_reg[15] [2]),
        .I5(\payload_cnt_fu_204_reg[15]_0 [10]),
        .O(\state_fu_236[1]_i_6_n_0 ));
  LUT3 #(
    .INIT(8'hBE)) 
    \state_fu_236[1]_i_7 
       (.I0(\state_fu_236[1]_i_14_n_0 ),
        .I1(\payload_cnt_fu_204_reg[15] [1]),
        .I2(\payload_cnt_fu_204_reg[15]_0 [9]),
        .O(\state_fu_236[1]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT5 #(
    .INIT(32'hD6BFBFD6)) 
    \state_fu_236[1]_i_8 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [11]),
        .I1(\payload_cnt_fu_204_reg[10] ),
        .I2(\payload_cnt_fu_204_reg[15]_1 [11]),
        .I3(\payload_cnt_fu_204_reg[15]_0 [12]),
        .I4(\payload_cnt_fu_204_reg[15]_1 [12]),
        .O(\state_fu_236[1]_i_8_n_0 ));
  LUT5 #(
    .INIT(32'hE77BBDDE)) 
    \state_fu_236[1]_i_9 
       (.I0(\payload_cnt_fu_204_reg[15]_0 [13]),
        .I1(\payload_cnt_fu_204_reg[15]_1 [14]),
        .I2(\state_fu_236[1]_i_15_n_0 ),
        .I3(\payload_cnt_fu_204_reg[15]_1 [13]),
        .I4(\payload_cnt_fu_204_reg[15]_0 [14]),
        .O(\state_fu_236[1]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[0]_i_1_n_0 ),
        .Q(vld_out),
        .R(SR));
  FDSE #(
    .INIT(1'b0)) 
    \state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[1]_i_1_n_0 ),
        .Q(state),
        .S(SR));
endmodule

(* ORIG_REF_NAME = "manchester_demod_0_regslice_both" *) 
module design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3
   (M_AXIS_TKEEP,
    SR,
    ap_clk,
    M_AXIS_TREADY,
    load_p2);
  output [0:0]M_AXIS_TKEEP;
  input [0:0]SR;
  input ap_clk;
  input M_AXIS_TREADY;
  input load_p2;

  wire [0:0]M_AXIS_TKEEP;
  wire M_AXIS_TREADY;
  wire [0:0]SR;
  wire ack_in_t_i_1__1_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire \data_p1[0]_i_1__1_n_0 ;
  wire [0:0]data_p2;
  wire \data_p2[0]_i_1__0_n_0 ;
  wire load_p2;
  wire [1:0]next_st__0;
  wire [1:0]state__0;

  LUT4 #(
    .INIT(16'hDFDD)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(state__0[1]),
        .I1(M_AXIS_TREADY),
        .I2(load_p2),
        .I3(state__0[0]),
        .O(next_st__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hF3FF8080)) 
    \FSM_sequential_state[1]_i_1__1 
       (.I0(ack_in_t_reg_n_0),
        .I1(state__0[0]),
        .I2(load_p2),
        .I3(M_AXIS_TREADY),
        .I4(state__0[1]),
        .O(next_st__0[1]));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0[1]),
        .Q(state__0[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hDFFF5588)) 
    ack_in_t_i_1__1
       (.I0(state__0[1]),
        .I1(M_AXIS_TREADY),
        .I2(load_p2),
        .I3(state__0[0]),
        .I4(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__1_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFFBFBFF3008080)) 
    \data_p1[0]_i_1__1 
       (.I0(data_p2),
        .I1(state__0[1]),
        .I2(M_AXIS_TREADY),
        .I3(load_p2),
        .I4(state__0[0]),
        .I5(M_AXIS_TKEEP),
        .O(\data_p1[0]_i_1__1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[0]_i_1__1_n_0 ),
        .Q(M_AXIS_TKEEP),
        .R(1'b0));
  LUT3 #(
    .INIT(8'hF8)) 
    \data_p2[0]_i_1__0 
       (.I0(load_p2),
        .I1(ack_in_t_reg_n_0),
        .I2(data_p2),
        .O(\data_p2[0]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[0]_i_1__0_n_0 ),
        .Q(data_p2),
        .R(1'b0));
endmodule

(* ORIG_REF_NAME = "manchester_demod_0_regslice_both" *) 
module design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0
   (M_AXIS_TLAST,
    SR,
    ap_clk,
    load_p2,
    M_AXIS_TREADY,
    Q,
    \data_p2_reg[0]_i_2_0 );
  output [0:0]M_AXIS_TLAST;
  input [0:0]SR;
  input ap_clk;
  input load_p2;
  input M_AXIS_TREADY;
  input [15:0]Q;
  input [15:0]\data_p2_reg[0]_i_2_0 ;

  wire \FSM_sequential_state[0]_i_1__2_n_0 ;
  wire [0:0]M_AXIS_TLAST;
  wire M_AXIS_TREADY;
  wire [15:0]Q;
  wire [0:0]SR;
  wire ack_in_t_i_1__2_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire \data_p1[0]_i_1__2_n_0 ;
  wire \data_p1[0]_i_2_n_0 ;
  wire [0:0]data_p2;
  wire \data_p2[0]_i_10_n_0 ;
  wire \data_p2[0]_i_11_n_0 ;
  wire \data_p2[0]_i_12_n_0 ;
  wire \data_p2[0]_i_13_n_0 ;
  wire \data_p2[0]_i_14_n_0 ;
  wire \data_p2[0]_i_15_n_0 ;
  wire \data_p2[0]_i_16_n_0 ;
  wire \data_p2[0]_i_17_n_0 ;
  wire \data_p2[0]_i_18_n_0 ;
  wire \data_p2[0]_i_1_n_0 ;
  wire \data_p2[0]_i_3_n_0 ;
  wire \data_p2[0]_i_4_n_0 ;
  wire \data_p2[0]_i_5_n_0 ;
  wire \data_p2[0]_i_6_n_0 ;
  wire \data_p2[0]_i_7_n_0 ;
  wire \data_p2[0]_i_8_n_0 ;
  wire \data_p2[0]_i_9_n_0 ;
  wire [15:0]\data_p2_reg[0]_i_2_0 ;
  wire \data_p2_reg[0]_i_2_n_2 ;
  wire \data_p2_reg[0]_i_2_n_3 ;
  wire \data_p2_reg[0]_i_2_n_4 ;
  wire \data_p2_reg[0]_i_2_n_5 ;
  wire \data_p2_reg[0]_i_2_n_6 ;
  wire \data_p2_reg[0]_i_2_n_7 ;
  wire load_p2;
  wire [1:1]next_st__0;
  wire [1:0]state__0;
  wire [7:6]\NLW_data_p2_reg[0]_i_2_CO_UNCONNECTED ;
  wire [7:0]\NLW_data_p2_reg[0]_i_2_O_UNCONNECTED ;

  LUT4 #(
    .INIT(16'hF4FF)) 
    \FSM_sequential_state[0]_i_1__2 
       (.I0(load_p2),
        .I1(state__0[0]),
        .I2(M_AXIS_TREADY),
        .I3(state__0[1]),
        .O(\FSM_sequential_state[0]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hBAB0F0F0)) 
    \FSM_sequential_state[1]_i_1__2 
       (.I0(load_p2),
        .I1(M_AXIS_TREADY),
        .I2(state__0[1]),
        .I3(ack_in_t_reg_n_0),
        .I4(state__0[0]),
        .O(next_st__0));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1__2_n_0 ),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0),
        .Q(state__0[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hF7FF30CC)) 
    ack_in_t_i_1__2
       (.I0(load_p2),
        .I1(state__0[0]),
        .I2(M_AXIS_TREADY),
        .I3(state__0[1]),
        .I4(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__2_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__2_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hAEFFBFBFA2008080)) 
    \data_p1[0]_i_1__2 
       (.I0(\data_p1[0]_i_2_n_0 ),
        .I1(state__0[1]),
        .I2(M_AXIS_TREADY),
        .I3(load_p2),
        .I4(state__0[0]),
        .I5(M_AXIS_TLAST),
        .O(\data_p1[0]_i_1__2_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[0]_i_2 
       (.I0(data_p2),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(\data_p2_reg[0]_i_2_n_2 ),
        .O(\data_p1[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[0]_i_1__2_n_0 ),
        .Q(M_AXIS_TLAST),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hBF80)) 
    \data_p2[0]_i_1 
       (.I0(\data_p2_reg[0]_i_2_n_2 ),
        .I1(ack_in_t_reg_n_0),
        .I2(load_p2),
        .I3(data_p2),
        .O(\data_p2[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \data_p2[0]_i_10 
       (.I0(\data_p2_reg[0]_i_2_0 [13]),
        .I1(\data_p2_reg[0]_i_2_0 [11]),
        .I2(\data_p2[0]_i_18_n_0 ),
        .I3(\data_p2_reg[0]_i_2_0 [12]),
        .O(\data_p2[0]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h777BBBBDDDDEEEE7)) 
    \data_p2[0]_i_11 
       (.I0(Q[12]),
        .I1(\data_p2_reg[0]_i_2_0 [13]),
        .I2(\data_p2_reg[0]_i_2_0 [11]),
        .I3(\data_p2[0]_i_18_n_0 ),
        .I4(\data_p2_reg[0]_i_2_0 [12]),
        .I5(Q[13]),
        .O(\data_p2[0]_i_11_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \data_p2[0]_i_12 
       (.I0(\data_p2_reg[0]_i_2_0 [9]),
        .I1(\data_p2_reg[0]_i_2_0 [7]),
        .I2(\data_p2[0]_i_14_n_0 ),
        .I3(\data_p2_reg[0]_i_2_0 [6]),
        .I4(\data_p2_reg[0]_i_2_0 [8]),
        .O(\data_p2[0]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAA955555556)) 
    \data_p2[0]_i_13 
       (.I0(Q[9]),
        .I1(\data_p2_reg[0]_i_2_0 [8]),
        .I2(\data_p2_reg[0]_i_2_0 [6]),
        .I3(\data_p2[0]_i_14_n_0 ),
        .I4(\data_p2_reg[0]_i_2_0 [7]),
        .I5(\data_p2_reg[0]_i_2_0 [9]),
        .O(\data_p2[0]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \data_p2[0]_i_14 
       (.I0(\data_p2_reg[0]_i_2_0 [5]),
        .I1(\data_p2_reg[0]_i_2_0 [3]),
        .I2(\data_p2_reg[0]_i_2_0 [1]),
        .I3(\data_p2_reg[0]_i_2_0 [0]),
        .I4(\data_p2_reg[0]_i_2_0 [2]),
        .I5(\data_p2_reg[0]_i_2_0 [4]),
        .O(\data_p2[0]_i_14_n_0 ));
  LUT5 #(
    .INIT(32'h7BBDDEE7)) 
    \data_p2[0]_i_15 
       (.I0(Q[6]),
        .I1(\data_p2_reg[0]_i_2_0 [7]),
        .I2(\data_p2[0]_i_14_n_0 ),
        .I3(\data_p2_reg[0]_i_2_0 [6]),
        .I4(Q[7]),
        .O(\data_p2[0]_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \data_p2[0]_i_16 
       (.I0(\data_p2_reg[0]_i_2_0 [3]),
        .I1(\data_p2_reg[0]_i_2_0 [1]),
        .I2(\data_p2_reg[0]_i_2_0 [0]),
        .I3(\data_p2_reg[0]_i_2_0 [2]),
        .O(\data_p2[0]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'hAAA95556)) 
    \data_p2[0]_i_17 
       (.I0(Q[3]),
        .I1(\data_p2_reg[0]_i_2_0 [2]),
        .I2(\data_p2_reg[0]_i_2_0 [0]),
        .I3(\data_p2_reg[0]_i_2_0 [1]),
        .I4(\data_p2_reg[0]_i_2_0 [3]),
        .O(\data_p2[0]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \data_p2[0]_i_18 
       (.I0(\data_p2_reg[0]_i_2_0 [10]),
        .I1(\data_p2_reg[0]_i_2_0 [8]),
        .I2(\data_p2_reg[0]_i_2_0 [6]),
        .I3(\data_p2[0]_i_14_n_0 ),
        .I4(\data_p2_reg[0]_i_2_0 [7]),
        .I5(\data_p2_reg[0]_i_2_0 [9]),
        .O(\data_p2[0]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'h29)) 
    \data_p2[0]_i_3 
       (.I0(\data_p2_reg[0]_i_2_0 [15]),
        .I1(\data_p2[0]_i_9_n_0 ),
        .I2(Q[15]),
        .O(\data_p2[0]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0096)) 
    \data_p2[0]_i_4 
       (.I0(\data_p2_reg[0]_i_2_0 [14]),
        .I1(\data_p2[0]_i_10_n_0 ),
        .I2(Q[14]),
        .I3(\data_p2[0]_i_11_n_0 ),
        .O(\data_p2[0]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h9009096000000000)) 
    \data_p2[0]_i_5 
       (.I0(\data_p2_reg[0]_i_2_0 [11]),
        .I1(Q[11]),
        .I2(Q[10]),
        .I3(\data_p2[0]_i_12_n_0 ),
        .I4(\data_p2_reg[0]_i_2_0 [10]),
        .I5(\data_p2[0]_i_13_n_0 ),
        .O(\data_p2[0]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h00000000AAA95556)) 
    \data_p2[0]_i_6 
       (.I0(\data_p2_reg[0]_i_2_0 [8]),
        .I1(\data_p2_reg[0]_i_2_0 [6]),
        .I2(\data_p2[0]_i_14_n_0 ),
        .I3(\data_p2_reg[0]_i_2_0 [7]),
        .I4(Q[8]),
        .I5(\data_p2[0]_i_15_n_0 ),
        .O(\data_p2[0]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h9009096000000000)) 
    \data_p2[0]_i_7 
       (.I0(\data_p2_reg[0]_i_2_0 [5]),
        .I1(Q[5]),
        .I2(Q[4]),
        .I3(\data_p2[0]_i_16_n_0 ),
        .I4(\data_p2_reg[0]_i_2_0 [4]),
        .I5(\data_p2[0]_i_17_n_0 ),
        .O(\data_p2[0]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h4210000800084210)) 
    \data_p2[0]_i_8 
       (.I0(Q[0]),
        .I1(Q[1]),
        .I2(\data_p2_reg[0]_i_2_0 [0]),
        .I3(\data_p2_reg[0]_i_2_0 [1]),
        .I4(Q[2]),
        .I5(\data_p2_reg[0]_i_2_0 [2]),
        .O(\data_p2[0]_i_8_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h00000001)) 
    \data_p2[0]_i_9 
       (.I0(\data_p2_reg[0]_i_2_0 [14]),
        .I1(\data_p2_reg[0]_i_2_0 [12]),
        .I2(\data_p2[0]_i_18_n_0 ),
        .I3(\data_p2_reg[0]_i_2_0 [11]),
        .I4(\data_p2_reg[0]_i_2_0 [13]),
        .O(\data_p2[0]_i_9_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[0]_i_1_n_0 ),
        .Q(data_p2),
        .R(1'b0));
  CARRY8 \data_p2_reg[0]_i_2 
       (.CI(1'b1),
        .CI_TOP(1'b0),
        .CO({\NLW_data_p2_reg[0]_i_2_CO_UNCONNECTED [7:6],\data_p2_reg[0]_i_2_n_2 ,\data_p2_reg[0]_i_2_n_3 ,\data_p2_reg[0]_i_2_n_4 ,\data_p2_reg[0]_i_2_n_5 ,\data_p2_reg[0]_i_2_n_6 ,\data_p2_reg[0]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(\NLW_data_p2_reg[0]_i_2_O_UNCONNECTED [7:0]),
        .S({1'b0,1'b0,\data_p2[0]_i_3_n_0 ,\data_p2[0]_i_4_n_0 ,\data_p2[0]_i_5_n_0 ,\data_p2[0]_i_6_n_0 ,\data_p2[0]_i_7_n_0 ,\data_p2[0]_i_8_n_0 }));
endmodule

(* ORIG_REF_NAME = "manchester_demod_0_regslice_both" *) 
module design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5
   (ack_in,
    SR,
    M_AXIS_TVALID,
    \or_ln144_reg_1954_reg[0] ,
    \hb_parity_load_1_reg_1950_reg[0] ,
    \or_ln145_reg_1958_pp0_iter2_reg_reg[0] ,
    ap_enable_reg_pp0_iter3_reg,
    M_AXIS_TDATA,
    ap_clk,
    load_p2,
    M_AXIS_TREADY,
    or_ln144_reg_1954,
    D,
    icmp_ln153_reg_1967,
    icmp_ln157_reg_1971,
    hb_parity_load_1_reg_1950,
    boundary_reg_1932_pp0_iter1_reg,
    ap_enable_reg_pp0_iter2,
    icmp_ln107_reg_1946,
    or_ln145_reg_1958_pp0_iter2_reg,
    or_ln144_reg_1954_pp0_iter2_reg,
    hb_parity_load_1_reg_1950_pp0_iter2_reg,
    icmp_ln107_reg_1946_pp0_iter2_reg,
    ap_enable_reg_pp0_iter3_reg_0,
    icmp_ln153_reg_1967_pp0_iter2_reg,
    boundary_reg_1932_pp0_iter2_reg,
    icmp_ln157_reg_1971_pp0_iter2_reg,
    ap_rst_n,
    Q);
  output ack_in;
  output [0:0]SR;
  output M_AXIS_TVALID;
  output \or_ln144_reg_1954_reg[0] ;
  output \hb_parity_load_1_reg_1950_reg[0] ;
  output \or_ln145_reg_1958_pp0_iter2_reg_reg[0] ;
  output ap_enable_reg_pp0_iter3_reg;
  output [7:0]M_AXIS_TDATA;
  input ap_clk;
  input load_p2;
  input M_AXIS_TREADY;
  input [0:0]or_ln144_reg_1954;
  input [3:0]D;
  input [0:0]icmp_ln153_reg_1967;
  input [0:0]icmp_ln157_reg_1971;
  input [0:0]hb_parity_load_1_reg_1950;
  input [0:0]boundary_reg_1932_pp0_iter1_reg;
  input ap_enable_reg_pp0_iter2;
  input [0:0]icmp_ln107_reg_1946;
  input [0:0]or_ln145_reg_1958_pp0_iter2_reg;
  input [0:0]or_ln144_reg_1954_pp0_iter2_reg;
  input [0:0]hb_parity_load_1_reg_1950_pp0_iter2_reg;
  input [0:0]icmp_ln107_reg_1946_pp0_iter2_reg;
  input ap_enable_reg_pp0_iter3_reg_0;
  input [0:0]icmp_ln153_reg_1967_pp0_iter2_reg;
  input [0:0]boundary_reg_1932_pp0_iter2_reg;
  input [0:0]icmp_ln157_reg_1971_pp0_iter2_reg;
  input ap_rst_n;
  input [3:0]Q;

  wire [3:0]D;
  wire \FSM_sequential_state[0]_i_1__1_n_0 ;
  wire [7:0]M_AXIS_TDATA;
  wire M_AXIS_TREADY;
  wire M_AXIS_TVALID;
  wire [3:0]Q;
  wire [0:0]SR;
  wire ack_in;
  wire ack_in_t_i_1__0_n_0;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3_reg;
  wire ap_enable_reg_pp0_iter3_reg_0;
  wire ap_rst_n;
  wire [0:0]boundary_reg_1932_pp0_iter1_reg;
  wire [0:0]boundary_reg_1932_pp0_iter2_reg;
  wire [7:1]data_in;
  wire \data_p1[0]_i_1__0_n_0 ;
  wire \data_p1[1]_i_1__0_n_0 ;
  wire \data_p1[2]_i_1__0_n_0 ;
  wire \data_p1[3]_i_1__0_n_0 ;
  wire \data_p1[4]_i_1__0_n_0 ;
  wire \data_p1[5]_i_1__0_n_0 ;
  wire \data_p1[6]_i_1__0_n_0 ;
  wire \data_p1[7]_i_2_n_0 ;
  wire \data_p2_reg_n_0_[0] ;
  wire \data_p2_reg_n_0_[1] ;
  wire \data_p2_reg_n_0_[2] ;
  wire \data_p2_reg_n_0_[3] ;
  wire \data_p2_reg_n_0_[4] ;
  wire \data_p2_reg_n_0_[5] ;
  wire \data_p2_reg_n_0_[6] ;
  wire \data_p2_reg_n_0_[7] ;
  wire [0:0]hb_parity_load_1_reg_1950;
  wire [0:0]hb_parity_load_1_reg_1950_pp0_iter2_reg;
  wire \hb_parity_load_1_reg_1950_reg[0] ;
  wire [0:0]icmp_ln107_reg_1946;
  wire [0:0]icmp_ln107_reg_1946_pp0_iter2_reg;
  wire [0:0]icmp_ln153_reg_1967;
  wire [0:0]icmp_ln153_reg_1967_pp0_iter2_reg;
  wire [0:0]icmp_ln157_reg_1971;
  wire [0:0]icmp_ln157_reg_1971_pp0_iter2_reg;
  wire load_p1;
  wire load_p2;
  wire [1:1]next_st__0;
  wire [0:0]or_ln144_reg_1954;
  wire [0:0]or_ln144_reg_1954_pp0_iter2_reg;
  wire \or_ln144_reg_1954_reg[0] ;
  wire [0:0]or_ln145_reg_1958_pp0_iter2_reg;
  wire \or_ln145_reg_1958_pp0_iter2_reg_reg[0] ;
  wire [1:1]state;
  wire \state[0]_i_1__0_n_0 ;
  wire \state[1]_i_1__0_n_0 ;
  wire [1:0]state__0;

  LUT4 #(
    .INIT(16'hF4FF)) 
    \FSM_sequential_state[0]_i_1__1 
       (.I0(load_p2),
        .I1(state__0[0]),
        .I2(M_AXIS_TREADY),
        .I3(state__0[1]),
        .O(\FSM_sequential_state[0]_i_1__1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hBAB0F0F0)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(load_p2),
        .I1(M_AXIS_TREADY),
        .I2(state__0[1]),
        .I3(ack_in),
        .I4(state__0[0]),
        .O(next_st__0));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1__1_n_0 ),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "zero:01,two:10,one:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next_st__0),
        .Q(state__0[1]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    ack_in_t_i_1
       (.I0(ap_rst_n),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hF7FF30CC)) 
    ack_in_t_i_1__0
       (.I0(load_p2),
        .I1(state__0[0]),
        .I2(M_AXIS_TREADY),
        .I3(state__0[1]),
        .I4(ack_in),
        .O(ack_in_t_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__0_n_0),
        .Q(ack_in),
        .R(SR));
  LUT4 #(
    .INIT(16'hFF8F)) 
    ap_enable_reg_pp0_iter1_i_4
       (.I0(or_ln145_reg_1958_pp0_iter2_reg),
        .I1(or_ln144_reg_1954_pp0_iter2_reg),
        .I2(hb_parity_load_1_reg_1950_pp0_iter2_reg),
        .I3(icmp_ln107_reg_1946_pp0_iter2_reg),
        .O(\or_ln145_reg_1958_pp0_iter2_reg_reg[0] ));
  LUT4 #(
    .INIT(16'h0080)) 
    ap_enable_reg_pp0_iter1_i_5
       (.I0(ap_enable_reg_pp0_iter3_reg_0),
        .I1(icmp_ln153_reg_1967_pp0_iter2_reg),
        .I2(boundary_reg_1932_pp0_iter2_reg),
        .I3(icmp_ln157_reg_1971_pp0_iter2_reg),
        .O(ap_enable_reg_pp0_iter3_reg));
  LUT4 #(
    .INIT(16'hFF7F)) 
    ap_enable_reg_pp0_iter1_i_6
       (.I0(hb_parity_load_1_reg_1950),
        .I1(boundary_reg_1932_pp0_iter1_reg),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(icmp_ln107_reg_1946),
        .O(\hb_parity_load_1_reg_1950_reg[0] ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[0]_i_1__0 
       (.I0(\data_p2_reg_n_0_[0] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(D[0]),
        .O(\data_p1[0]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h08FB)) 
    \data_p1[1]_i_1__0 
       (.I0(\data_p2_reg_n_0_[1] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(Q[0]),
        .O(\data_p1[1]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[2]_i_1__0 
       (.I0(\data_p2_reg_n_0_[2] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(D[1]),
        .O(\data_p1[2]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h08FB)) 
    \data_p1[3]_i_1__0 
       (.I0(\data_p2_reg_n_0_[3] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(Q[1]),
        .O(\data_p1[3]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[4]_i_1__0 
       (.I0(\data_p2_reg_n_0_[4] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(D[2]),
        .O(\data_p1[4]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[5]_i_1__0 
       (.I0(\data_p2_reg_n_0_[5] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(D[3]),
        .O(\data_p1[5]_i_1__0_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h08FB)) 
    \data_p1[6]_i_1__0 
       (.I0(\data_p2_reg_n_0_[6] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(Q[2]),
        .O(\data_p1[6]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hD088)) 
    \data_p1[7]_i_1 
       (.I0(state__0[1]),
        .I1(M_AXIS_TREADY),
        .I2(load_p2),
        .I3(state__0[0]),
        .O(load_p1));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'h08FB)) 
    \data_p1[7]_i_2 
       (.I0(\data_p2_reg_n_0_[7] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(Q[3]),
        .O(\data_p1[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[0]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[1]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[2] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[2]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[3]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[4] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[4]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[5] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[5]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[6] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[6]_i_1__0_n_0 ),
        .Q(M_AXIS_TDATA[6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[7] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[7]_i_2_n_0 ),
        .Q(M_AXIS_TDATA[7]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[1]_i_1 
       (.I0(Q[0]),
        .O(data_in[1]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[3]_i_1 
       (.I0(Q[1]),
        .O(data_in[3]));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[6]_i_1 
       (.I0(Q[2]),
        .O(data_in[6]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[7]_i_2 
       (.I0(Q[3]),
        .O(data_in[7]));
  LUT4 #(
    .INIT(16'hFF8F)) 
    \data_p2[7]_i_3 
       (.I0(or_ln144_reg_1954),
        .I1(D[0]),
        .I2(icmp_ln153_reg_1967),
        .I3(icmp_ln157_reg_1971),
        .O(\or_ln144_reg_1954_reg[0] ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(D[0]),
        .Q(\data_p2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(data_in[1]),
        .Q(\data_p2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[2] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(D[1]),
        .Q(\data_p2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(data_in[3]),
        .Q(\data_p2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[4] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(D[2]),
        .Q(\data_p2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[5] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(D[3]),
        .Q(\data_p2_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[6] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(data_in[6]),
        .Q(\data_p2_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[7] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(data_in[7]),
        .Q(\data_p2_reg_n_0_[7] ),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFC4C)) 
    \state[0]_i_1__0 
       (.I0(M_AXIS_TREADY),
        .I1(M_AXIS_TVALID),
        .I2(state),
        .I3(load_p2),
        .O(\state[0]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hF2FF)) 
    \state[1]_i_1__0 
       (.I0(state),
        .I1(load_p2),
        .I2(M_AXIS_TREADY),
        .I3(M_AXIS_TVALID),
        .O(\state[1]_i_1__0_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[0]_i_1__0_n_0 ),
        .Q(M_AXIS_TVALID),
        .R(SR));
  FDSE #(
    .INIT(1'b0)) 
    \state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[1]_i_1__0_n_0 ),
        .Q(state),
        .S(SR));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
