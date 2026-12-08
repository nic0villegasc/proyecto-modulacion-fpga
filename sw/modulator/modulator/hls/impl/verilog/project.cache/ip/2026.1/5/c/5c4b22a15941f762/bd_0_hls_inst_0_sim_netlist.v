// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
// Date        : Fri Jul 17 19:20:14 2026
// Host        : NicoLaptop running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_0_hls_inst_0_sim_netlist.v
// Design      : bd_0_hls_inst_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xczu48dr-ffvg1517-2-e
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "bd_0_hls_inst_0,manchester_mod_0,{}" *) (* DowngradeIPIdentifiedWarnings = "yes" *) (* IP_DEFINITION_SOURCE = "HLS" *) 
(* X_CORE_INFO = "manchester_mod_0,Vivado 2026.1" *) (* hls_module = "yes" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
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
  (* X_INTERFACE_INFO = "xilinx.com:signal:clock:1.0 ap_clk CLK" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 100000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, INSERT_VIP 0" *) input ap_clk;
  (* X_INTERFACE_INFO = "xilinx.com:signal:reset:1.0 ap_rst_n RST" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input ap_rst_n;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TDATA" *) (* X_INTERFACE_MODE = "slave" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME S_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000.0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, LAYERED_METADATA undef, INSERT_VIP 0" *) input [7:0]S_AXIS_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TKEEP" *) input [0:0]S_AXIS_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TLAST" *) input [0:0]S_AXIS_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TREADY" *) output S_AXIS_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TSTRB" *) input [0:0]S_AXIS_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 S_AXIS TVALID" *) input S_AXIS_TVALID;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TDATA" *) (* X_INTERFACE_MODE = "master" *) (* X_INTERFACE_PARAMETER = "XIL_INTERFACENAME M_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000.0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, LAYERED_METADATA undef, INSERT_VIP 0" *) output [15:0]M_AXIS_TDATA;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TKEEP" *) output [1:0]M_AXIS_TKEEP;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TLAST" *) output [0:0]M_AXIS_TLAST;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TREADY" *) input M_AXIS_TREADY;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TSTRB" *) output [1:0]M_AXIS_TSTRB;
  (* X_INTERFACE_INFO = "xilinx.com:interface:axis:1.0 M_AXIS TVALID" *) output M_AXIS_TVALID;

  wire \<const0> ;
  wire [15:14]\^M_AXIS_TDATA ;
  wire [1:0]M_AXIS_TKEEP;
  wire M_AXIS_TREADY;
  wire [1:0]M_AXIS_TSTRB;
  wire M_AXIS_TVALID;
  wire [7:0]S_AXIS_TDATA;
  wire [0:0]S_AXIS_TLAST;
  wire S_AXIS_TREADY;
  wire S_AXIS_TVALID;
  wire ap_clk;
  wire ap_rst_n;
  wire [13:0]NLW_inst_M_AXIS_TDATA_UNCONNECTED;
  wire [0:0]NLW_inst_M_AXIS_TLAST_UNCONNECTED;

  assign M_AXIS_TDATA[15:14] = \^M_AXIS_TDATA [15:14];
  assign M_AXIS_TDATA[13] = \<const0> ;
  assign M_AXIS_TDATA[12] = \<const0> ;
  assign M_AXIS_TDATA[11] = \<const0> ;
  assign M_AXIS_TDATA[10] = \<const0> ;
  assign M_AXIS_TDATA[9] = \<const0> ;
  assign M_AXIS_TDATA[8] = \<const0> ;
  assign M_AXIS_TDATA[7] = \<const0> ;
  assign M_AXIS_TDATA[6] = \<const0> ;
  assign M_AXIS_TDATA[5] = \<const0> ;
  assign M_AXIS_TDATA[4] = \<const0> ;
  assign M_AXIS_TDATA[3] = \<const0> ;
  assign M_AXIS_TDATA[2] = \<const0> ;
  assign M_AXIS_TDATA[1] = \<const0> ;
  assign M_AXIS_TDATA[0] = \<const0> ;
  assign M_AXIS_TLAST[0] = \<const0> ;
  GND GND
       (.G(\<const0> ));
  (* DowngradeIPIdentifiedWarnings = "yes" *) 
  (* SDX_KERNEL = "true" *) 
  (* SDX_KERNEL_SYNTH_INST = "inst" *) 
  (* SDX_KERNEL_TYPE = "hls" *) 
  (* ap_ST_fsm_pp0_stage0 = "2'b10" *) 
  (* ap_ST_fsm_state1 = "2'b01" *) 
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0 inst
       (.M_AXIS_TDATA({\^M_AXIS_TDATA ,NLW_inst_M_AXIS_TDATA_UNCONNECTED[13:0]}),
        .M_AXIS_TKEEP(M_AXIS_TKEEP),
        .M_AXIS_TLAST(NLW_inst_M_AXIS_TLAST_UNCONNECTED[0]),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .M_AXIS_TSTRB(M_AXIS_TSTRB),
        .M_AXIS_TVALID(M_AXIS_TVALID),
        .S_AXIS_TDATA(S_AXIS_TDATA),
        .S_AXIS_TKEEP(1'b0),
        .S_AXIS_TLAST(S_AXIS_TLAST),
        .S_AXIS_TREADY(S_AXIS_TREADY),
        .S_AXIS_TSTRB(1'b0),
        .S_AXIS_TVALID(S_AXIS_TVALID),
        .ap_clk(ap_clk),
        .ap_rst_n(ap_rst_n));
endmodule

(* DowngradeIPIdentifiedWarnings = "yes" *) (* ap_ST_fsm_pp0_stage0 = "2'b10" *) (* ap_ST_fsm_state1 = "2'b01" *) 
(* hls_module = "yes" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0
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
  input [7:0]S_AXIS_TDATA;
  input S_AXIS_TVALID;
  output S_AXIS_TREADY;
  input [0:0]S_AXIS_TKEEP;
  input [0:0]S_AXIS_TSTRB;
  input [0:0]S_AXIS_TLAST;
  output [15:0]M_AXIS_TDATA;
  output M_AXIS_TVALID;
  input M_AXIS_TREADY;
  output [1:0]M_AXIS_TKEEP;
  output [1:0]M_AXIS_TSTRB;
  output [0:0]M_AXIS_TLAST;

  wire \<const0> ;
  wire [15:14]\^M_AXIS_TDATA ;
  wire M_AXIS_TREADY;
  wire [0:0]\^M_AXIS_TSTRB ;
  wire M_AXIS_TVALID;
  wire [7:0]S_AXIS_TDATA;
  wire [7:0]S_AXIS_TDATA_int_regslice;
  wire [0:0]S_AXIS_TLAST;
  wire [0:0]S_AXIS_TLAST_int_regslice;
  wire S_AXIS_TREADY;
  wire S_AXIS_TVALID;
  wire ap_CS_fsm_pp0_stage0;
  wire ap_CS_fsm_state1;
  wire ap_block_pp0_stage0_11001_grp14_in;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter0_i_1_n_0;
  wire ap_enable_reg_pp0_iter1_reg_n_0;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3;
  wire ap_enable_reg_pp0_iter3_reg_n_0;
  wire ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  wire ap_rst_n;
  wire ap_rst_n_inv;
  wire [15:0]ap_sig_allocacmp_fill_idx_3;
  wire [2:0]bit_idx_3_reg_976;
  wire [2:0]bit_idx_3_reg_976_pp0_iter1_reg;
  wire [2:0]bit_idx_5_fu_445_p2;
  wire [0:0]bit_idx_fu_144;
  wire \bit_idx_fu_144_reg_n_0_[0] ;
  wire \bit_idx_fu_144_reg_n_0_[1] ;
  wire \bit_idx_fu_144_reg_n_0_[2] ;
  wire \byte_start_fu_156_reg_n_0_[0] ;
  wire [0:0]byte_start_load_1_reg_985;
  wire [7:0]cur_byte_3_fu_389_p3;
  wire [7:0]cur_byte_3_reg_989;
  wire \cur_byte_3_reg_989[7]_i_3_n_0 ;
  wire \cur_byte_3_reg_989[7]_i_4_n_0 ;
  wire \cur_byte_3_reg_989[7]_i_5_n_0 ;
  wire \cur_byte_3_reg_989[7]_i_6_n_0 ;
  wire \cur_byte_fu_148_reg_n_0_[0] ;
  wire data1;
  wire data2;
  wire data3;
  wire data4;
  wire data5;
  wire data6;
  wire data7;
  wire [15:0]fill_idx_2_fu_687_p2;
  wire [10:0]fill_idx_fu_132_reg;
  wire \fill_idx_fu_132_reg[15]_i_1_n_2 ;
  wire \fill_idx_fu_132_reg[15]_i_1_n_3 ;
  wire \fill_idx_fu_132_reg[15]_i_1_n_4 ;
  wire \fill_idx_fu_132_reg[15]_i_1_n_5 ;
  wire \fill_idx_fu_132_reg[15]_i_1_n_6 ;
  wire \fill_idx_fu_132_reg[15]_i_1_n_7 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_0 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_1 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_2 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_3 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_4 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_5 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_6 ;
  wire \fill_idx_fu_132_reg[8]_i_1_n_7 ;
  wire [15:11]fill_idx_fu_132_reg__0;
  wire [0:0]frame_len_fu_128;
  wire \frame_len_fu_128_reg_n_0_[0] ;
  wire \frame_len_fu_128_reg_n_0_[10] ;
  wire \frame_len_fu_128_reg_n_0_[11] ;
  wire \frame_len_fu_128_reg_n_0_[12] ;
  wire \frame_len_fu_128_reg_n_0_[13] ;
  wire \frame_len_fu_128_reg_n_0_[14] ;
  wire \frame_len_fu_128_reg_n_0_[15] ;
  wire \frame_len_fu_128_reg_n_0_[1] ;
  wire \frame_len_fu_128_reg_n_0_[2] ;
  wire \frame_len_fu_128_reg_n_0_[3] ;
  wire \frame_len_fu_128_reg_n_0_[4] ;
  wire \frame_len_fu_128_reg_n_0_[5] ;
  wire \frame_len_fu_128_reg_n_0_[6] ;
  wire \frame_len_fu_128_reg_n_0_[7] ;
  wire \frame_len_fu_128_reg_n_0_[8] ;
  wire \frame_len_fu_128_reg_n_0_[9] ;
  wire \half_fu_152_reg_n_0_[0] ;
  wire [0:0]half_load_reg_1004;
  wire [0:0]half_load_reg_1004_pp0_iter1_reg;
  wire [0:0]icmp_ln49_fu_353_p2;
  wire \icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0] ;
  wire \icmp_ln49_reg_981_reg_n_0_[0] ;
  wire [5:0]osr_idx_5_fu_408_p2;
  wire [0:0]osr_idx_fu_160;
  wire [5:0]osr_idx_fu_160_reg;
  wire [7:0]p_1_in;
  wire p_6_in;
  wire [2:0]phase_1_reg_972__0;
  wire [2:0]phase_fu_136;
  wire pkt_buf_ce0_local;
  wire [7:0]pkt_buf_q0;
  wire pkt_buf_we1_local;
  wire regslice_both_M_AXIS_V_data_V_U_n_0;
  wire regslice_both_M_AXIS_V_data_V_U_n_14;
  wire regslice_both_M_AXIS_V_data_V_U_n_15;
  wire regslice_both_M_AXIS_V_data_V_U_n_16;
  wire regslice_both_M_AXIS_V_data_V_U_n_17;
  wire regslice_both_M_AXIS_V_data_V_U_n_2;
  wire regslice_both_M_AXIS_V_data_V_U_n_20;
  wire regslice_both_M_AXIS_V_data_V_U_n_3;
  wire regslice_both_M_AXIS_V_data_V_U_n_30;
  wire regslice_both_M_AXIS_V_data_V_U_n_34;
  wire regslice_both_M_AXIS_V_data_V_U_n_35;
  wire regslice_both_M_AXIS_V_data_V_U_n_36;
  wire regslice_both_M_AXIS_V_data_V_U_n_37;
  wire regslice_both_M_AXIS_V_data_V_U_n_4;
  wire regslice_both_M_AXIS_V_data_V_U_n_5;
  wire regslice_both_M_AXIS_V_data_V_U_n_6;
  wire regslice_both_M_AXIS_V_data_V_U_n_7;
  wire regslice_both_M_AXIS_V_data_V_U_n_9;
  wire regslice_both_S_AXIS_V_data_V_U_n_19;
  wire regslice_both_S_AXIS_V_last_V_U_n_1;
  wire regslice_both_S_AXIS_V_last_V_U_n_3;
  wire \sect_idx_fu_140[0]_i_1_n_0 ;
  wire \sect_idx_fu_140[10]_i_1_n_0 ;
  wire \sect_idx_fu_140[11]_i_1_n_0 ;
  wire \sect_idx_fu_140[12]_i_1_n_0 ;
  wire \sect_idx_fu_140[13]_i_1_n_0 ;
  wire \sect_idx_fu_140[14]_i_1_n_0 ;
  wire \sect_idx_fu_140[15]_i_3_n_0 ;
  wire \sect_idx_fu_140[1]_i_1_n_0 ;
  wire \sect_idx_fu_140[2]_i_1_n_0 ;
  wire \sect_idx_fu_140[3]_i_1_n_0 ;
  wire \sect_idx_fu_140[4]_i_1_n_0 ;
  wire \sect_idx_fu_140[5]_i_1_n_0 ;
  wire \sect_idx_fu_140[6]_i_1_n_0 ;
  wire \sect_idx_fu_140[7]_i_1_n_0 ;
  wire \sect_idx_fu_140[8]_i_1_n_0 ;
  wire \sect_idx_fu_140[9]_i_1_n_0 ;
  wire [10:0]sect_idx_fu_140_reg;
  wire [15:11]sect_idx_fu_140_reg__0;
  wire [15:0]sect_idx_load_2_reg_994;
  wire [2:0]sel0;
  wire [0:0]tmp_nbreadreq_fu_168_p6;
  wire [7:6]\NLW_fill_idx_fu_132_reg[15]_i_1_CO_UNCONNECTED ;
  wire [7:7]\NLW_fill_idx_fu_132_reg[15]_i_1_O_UNCONNECTED ;

  assign M_AXIS_TDATA[15:14] = \^M_AXIS_TDATA [15:14];
  assign M_AXIS_TDATA[13] = \<const0> ;
  assign M_AXIS_TDATA[12] = \<const0> ;
  assign M_AXIS_TDATA[11] = \<const0> ;
  assign M_AXIS_TDATA[10] = \<const0> ;
  assign M_AXIS_TDATA[9] = \<const0> ;
  assign M_AXIS_TDATA[8] = \<const0> ;
  assign M_AXIS_TDATA[7] = \<const0> ;
  assign M_AXIS_TDATA[6] = \<const0> ;
  assign M_AXIS_TDATA[5] = \<const0> ;
  assign M_AXIS_TDATA[4] = \<const0> ;
  assign M_AXIS_TDATA[3] = \<const0> ;
  assign M_AXIS_TDATA[2] = \<const0> ;
  assign M_AXIS_TDATA[1] = \<const0> ;
  assign M_AXIS_TDATA[0] = \<const0> ;
  assign M_AXIS_TKEEP[1] = \^M_AXIS_TSTRB [0];
  assign M_AXIS_TKEEP[0] = \^M_AXIS_TSTRB [0];
  assign M_AXIS_TLAST[0] = \<const0> ;
  assign M_AXIS_TSTRB[1] = \^M_AXIS_TSTRB [0];
  assign M_AXIS_TSTRB[0] = \^M_AXIS_TSTRB [0];
  GND GND
       (.G(\<const0> ));
  (* FSM_ENCODING = "none" *) 
  FDSE #(
    .INIT(1'b1)) 
    \ap_CS_fsm_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(1'b0),
        .Q(ap_CS_fsm_state1),
        .S(ap_rst_n_inv));
  (* FSM_ENCODING = "none" *) 
  FDRE #(
    .INIT(1'b0)) 
    \ap_CS_fsm_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(1'b1),
        .Q(ap_CS_fsm_pp0_stage0),
        .R(ap_rst_n_inv));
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
        .R(ap_rst_n_inv));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter1_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp14_in),
        .D(ap_enable_reg_pp0_iter0),
        .Q(ap_enable_reg_pp0_iter1_reg_n_0),
        .R(ap_enable_reg_pp0_iter3));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter2_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp14_in),
        .D(ap_enable_reg_pp0_iter1_reg_n_0),
        .Q(ap_enable_reg_pp0_iter2),
        .R(ap_enable_reg_pp0_iter3));
  FDRE #(
    .INIT(1'b0)) 
    ap_enable_reg_pp0_iter3_reg
       (.C(ap_clk),
        .CE(ap_block_pp0_stage0_11001_grp14_in),
        .D(ap_enable_reg_pp0_iter2),
        .Q(ap_enable_reg_pp0_iter3_reg_n_0),
        .R(ap_enable_reg_pp0_iter3));
  FDRE \bit_idx_3_reg_976_pp0_iter1_reg_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(bit_idx_3_reg_976[0]),
        .Q(bit_idx_3_reg_976_pp0_iter1_reg[0]),
        .R(1'b0));
  FDRE \bit_idx_3_reg_976_pp0_iter1_reg_reg[1] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(bit_idx_3_reg_976[1]),
        .Q(bit_idx_3_reg_976_pp0_iter1_reg[1]),
        .R(1'b0));
  FDRE \bit_idx_3_reg_976_pp0_iter1_reg_reg[2] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(bit_idx_3_reg_976[2]),
        .Q(bit_idx_3_reg_976_pp0_iter1_reg[2]),
        .R(1'b0));
  FDRE \bit_idx_3_reg_976_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(\bit_idx_fu_144_reg_n_0_[0] ),
        .Q(bit_idx_3_reg_976[0]),
        .R(1'b0));
  FDRE \bit_idx_3_reg_976_reg[1] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(\bit_idx_fu_144_reg_n_0_[1] ),
        .Q(bit_idx_3_reg_976[1]),
        .R(1'b0));
  FDRE \bit_idx_3_reg_976_reg[2] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(\bit_idx_fu_144_reg_n_0_[2] ),
        .Q(bit_idx_3_reg_976[2]),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \bit_idx_fu_144[0]_i_1 
       (.I0(\bit_idx_fu_144_reg_n_0_[0] ),
        .O(bit_idx_5_fu_445_p2[0]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \bit_idx_fu_144[1]_i_1 
       (.I0(\bit_idx_fu_144_reg_n_0_[0] ),
        .I1(\bit_idx_fu_144_reg_n_0_[1] ),
        .O(bit_idx_5_fu_445_p2[1]));
  (* SOFT_HLUTNM = "soft_lutpair26" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \bit_idx_fu_144[2]_i_3 
       (.I0(\bit_idx_fu_144_reg_n_0_[1] ),
        .I1(\bit_idx_fu_144_reg_n_0_[0] ),
        .I2(\bit_idx_fu_144_reg_n_0_[2] ),
        .O(bit_idx_5_fu_445_p2[2]));
  FDRE #(
    .INIT(1'b0)) 
    \bit_idx_fu_144_reg[0] 
       (.C(ap_clk),
        .CE(bit_idx_fu_144),
        .D(bit_idx_5_fu_445_p2[0]),
        .Q(\bit_idx_fu_144_reg_n_0_[0] ),
        .R(regslice_both_M_AXIS_V_data_V_U_n_5));
  FDRE #(
    .INIT(1'b0)) 
    \bit_idx_fu_144_reg[1] 
       (.C(ap_clk),
        .CE(bit_idx_fu_144),
        .D(bit_idx_5_fu_445_p2[1]),
        .Q(\bit_idx_fu_144_reg_n_0_[1] ),
        .R(regslice_both_M_AXIS_V_data_V_U_n_5));
  FDRE #(
    .INIT(1'b0)) 
    \bit_idx_fu_144_reg[2] 
       (.C(ap_clk),
        .CE(bit_idx_fu_144),
        .D(bit_idx_5_fu_445_p2[2]),
        .Q(\bit_idx_fu_144_reg_n_0_[2] ),
        .R(regslice_both_M_AXIS_V_data_V_U_n_5));
  FDRE #(
    .INIT(1'b0)) 
    \byte_start_fu_156_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_M_AXIS_V_data_V_U_n_4),
        .Q(\byte_start_fu_156_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \byte_start_load_1_reg_985_reg[0] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(\byte_start_fu_156_reg_n_0_[0] ),
        .Q(byte_start_load_1_reg_985),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[0]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[0] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[8] ),
        .O(cur_byte_3_fu_389_p3[0]));
  (* SOFT_HLUTNM = "soft_lutpair22" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[1]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[1] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[9] ),
        .O(cur_byte_3_fu_389_p3[1]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[2]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[2] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[10] ),
        .O(cur_byte_3_fu_389_p3[2]));
  (* SOFT_HLUTNM = "soft_lutpair23" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[3]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[3] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[11] ),
        .O(cur_byte_3_fu_389_p3[3]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[4]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[4] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[12] ),
        .O(cur_byte_3_fu_389_p3[4]));
  (* SOFT_HLUTNM = "soft_lutpair24" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[5]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[5] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[13] ),
        .O(cur_byte_3_fu_389_p3[5]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[6]_i_1 
       (.I0(\frame_len_fu_128_reg_n_0_[6] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[14] ),
        .O(cur_byte_3_fu_389_p3[6]));
  (* SOFT_HLUTNM = "soft_lutpair25" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \cur_byte_3_reg_989[7]_i_2 
       (.I0(\frame_len_fu_128_reg_n_0_[7] ),
        .I1(\cur_byte_3_reg_989[7]_i_3_n_0 ),
        .I2(\frame_len_fu_128_reg_n_0_[15] ),
        .O(cur_byte_3_fu_389_p3[7]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFFFFE)) 
    \cur_byte_3_reg_989[7]_i_3 
       (.I0(\cur_byte_3_reg_989[7]_i_4_n_0 ),
        .I1(sect_idx_fu_140_reg[7]),
        .I2(sect_idx_fu_140_reg[5]),
        .I3(sect_idx_fu_140_reg__0[11]),
        .I4(sect_idx_fu_140_reg[8]),
        .I5(\cur_byte_3_reg_989[7]_i_5_n_0 ),
        .O(\cur_byte_3_reg_989[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \cur_byte_3_reg_989[7]_i_4 
       (.I0(sect_idx_fu_140_reg[6]),
        .I1(sect_idx_fu_140_reg[2]),
        .I2(sect_idx_fu_140_reg[4]),
        .I3(sect_idx_fu_140_reg[3]),
        .O(\cur_byte_3_reg_989[7]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'hFFFFFFFE)) 
    \cur_byte_3_reg_989[7]_i_5 
       (.I0(sect_idx_fu_140_reg[10]),
        .I1(sect_idx_fu_140_reg__0[12]),
        .I2(sect_idx_fu_140_reg[9]),
        .I3(sect_idx_fu_140_reg__0[13]),
        .I4(\cur_byte_3_reg_989[7]_i_6_n_0 ),
        .O(\cur_byte_3_reg_989[7]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT4 #(
    .INIT(16'hFFFE)) 
    \cur_byte_3_reg_989[7]_i_6 
       (.I0(sect_idx_fu_140_reg__0[15]),
        .I1(sect_idx_fu_140_reg__0[14]),
        .I2(sect_idx_fu_140_reg[1]),
        .I3(sect_idx_fu_140_reg[0]),
        .O(\cur_byte_3_reg_989[7]_i_6_n_0 ));
  FDRE \cur_byte_3_reg_989_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[0]),
        .Q(cur_byte_3_reg_989[0]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[1] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[1]),
        .Q(cur_byte_3_reg_989[1]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[2] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[2]),
        .Q(cur_byte_3_reg_989[2]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[3] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[3]),
        .Q(cur_byte_3_reg_989[3]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[4] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[4]),
        .Q(cur_byte_3_reg_989[4]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[5] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[5]),
        .Q(cur_byte_3_reg_989[5]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[6] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[6]),
        .Q(cur_byte_3_reg_989[6]),
        .R(1'b0));
  FDRE \cur_byte_3_reg_989_reg[7] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(cur_byte_3_fu_389_p3[7]),
        .Q(cur_byte_3_reg_989[7]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[0]),
        .Q(\cur_byte_fu_148_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[1]),
        .Q(data1),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[2]),
        .Q(data2),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[3]),
        .Q(data3),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[4]),
        .Q(data4),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[5]),
        .Q(data5),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[6]),
        .Q(data6),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \cur_byte_fu_148_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_30),
        .D(p_1_in[7]),
        .Q(data7),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \fill_idx_fu_132[0]_i_1 
       (.I0(fill_idx_fu_132_reg[0]),
        .O(fill_idx_2_fu_687_p2[0]));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[0] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[0]),
        .Q(fill_idx_fu_132_reg[0]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[10] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[10]),
        .Q(fill_idx_fu_132_reg[10]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[11] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[11]),
        .Q(fill_idx_fu_132_reg__0[11]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[12] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[12]),
        .Q(fill_idx_fu_132_reg__0[12]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[13] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[13]),
        .Q(fill_idx_fu_132_reg__0[13]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[14] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[14]),
        .Q(fill_idx_fu_132_reg__0[14]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[15] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[15]),
        .Q(fill_idx_fu_132_reg__0[15]),
        .R(ap_CS_fsm_state1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \fill_idx_fu_132_reg[15]_i_1 
       (.CI(\fill_idx_fu_132_reg[8]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_fill_idx_fu_132_reg[15]_i_1_CO_UNCONNECTED [7:6],\fill_idx_fu_132_reg[15]_i_1_n_2 ,\fill_idx_fu_132_reg[15]_i_1_n_3 ,\fill_idx_fu_132_reg[15]_i_1_n_4 ,\fill_idx_fu_132_reg[15]_i_1_n_5 ,\fill_idx_fu_132_reg[15]_i_1_n_6 ,\fill_idx_fu_132_reg[15]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O({\NLW_fill_idx_fu_132_reg[15]_i_1_O_UNCONNECTED [7],fill_idx_2_fu_687_p2[15:9]}),
        .S({1'b0,fill_idx_fu_132_reg__0,fill_idx_fu_132_reg[10:9]}));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[1] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[1]),
        .Q(fill_idx_fu_132_reg[1]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[2] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[2]),
        .Q(fill_idx_fu_132_reg[2]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[3] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[3]),
        .Q(fill_idx_fu_132_reg[3]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[4] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[4]),
        .Q(fill_idx_fu_132_reg[4]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[5] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[5]),
        .Q(fill_idx_fu_132_reg[5]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[6] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[6]),
        .Q(fill_idx_fu_132_reg[6]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[7] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[7]),
        .Q(fill_idx_fu_132_reg[7]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[8] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[8]),
        .Q(fill_idx_fu_132_reg[8]),
        .R(ap_CS_fsm_state1));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \fill_idx_fu_132_reg[8]_i_1 
       (.CI(fill_idx_fu_132_reg[0]),
        .CI_TOP(1'b0),
        .CO({\fill_idx_fu_132_reg[8]_i_1_n_0 ,\fill_idx_fu_132_reg[8]_i_1_n_1 ,\fill_idx_fu_132_reg[8]_i_1_n_2 ,\fill_idx_fu_132_reg[8]_i_1_n_3 ,\fill_idx_fu_132_reg[8]_i_1_n_4 ,\fill_idx_fu_132_reg[8]_i_1_n_5 ,\fill_idx_fu_132_reg[8]_i_1_n_6 ,\fill_idx_fu_132_reg[8]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(fill_idx_2_fu_687_p2[8:1]),
        .S(fill_idx_fu_132_reg[8:1]));
  FDRE #(
    .INIT(1'b0)) 
    \fill_idx_fu_132_reg[9] 
       (.C(ap_clk),
        .CE(pkt_buf_we1_local),
        .D(fill_idx_2_fu_687_p2[9]),
        .Q(fill_idx_fu_132_reg[9]),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[0] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[0]),
        .Q(\frame_len_fu_128_reg_n_0_[0] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[10] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[10]),
        .Q(\frame_len_fu_128_reg_n_0_[10] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[11] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[11]),
        .Q(\frame_len_fu_128_reg_n_0_[11] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[12] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[12]),
        .Q(\frame_len_fu_128_reg_n_0_[12] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[13] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[13]),
        .Q(\frame_len_fu_128_reg_n_0_[13] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[14] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[14]),
        .Q(\frame_len_fu_128_reg_n_0_[14] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[15] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[15]),
        .Q(\frame_len_fu_128_reg_n_0_[15] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[1] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[1]),
        .Q(\frame_len_fu_128_reg_n_0_[1] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[2] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[2]),
        .Q(\frame_len_fu_128_reg_n_0_[2] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[3] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[3]),
        .Q(\frame_len_fu_128_reg_n_0_[3] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[4] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[4]),
        .Q(\frame_len_fu_128_reg_n_0_[4] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[5] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[5]),
        .Q(\frame_len_fu_128_reg_n_0_[5] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[6] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[6]),
        .Q(\frame_len_fu_128_reg_n_0_[6] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[7] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[7]),
        .Q(\frame_len_fu_128_reg_n_0_[7] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[8] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[8]),
        .Q(\frame_len_fu_128_reg_n_0_[8] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \frame_len_fu_128_reg[9] 
       (.C(ap_clk),
        .CE(frame_len_fu_128),
        .D(ap_sig_allocacmp_fill_idx_3[9]),
        .Q(\frame_len_fu_128_reg_n_0_[9] ),
        .R(ap_CS_fsm_state1));
  FDRE #(
    .INIT(1'b0)) 
    \half_fu_152_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(regslice_both_M_AXIS_V_data_V_U_n_2),
        .Q(\half_fu_152_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \half_load_reg_1004_pp0_iter1_reg_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(half_load_reg_1004),
        .Q(half_load_reg_1004_pp0_iter1_reg),
        .R(1'b0));
  FDRE \half_load_reg_1004_reg[0] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(\half_fu_152_reg_n_0_[0] ),
        .Q(half_load_reg_1004),
        .R(1'b0));
  FDRE \icmp_ln49_reg_981_pp0_iter1_reg_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(\icmp_ln49_reg_981_reg_n_0_[0] ),
        .Q(\icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0] ),
        .R(1'b0));
  FDRE \icmp_ln49_reg_981_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(icmp_ln49_fu_353_p2),
        .Q(\icmp_ln49_reg_981_reg_n_0_[0] ),
        .R(1'b0));
  LUT1 #(
    .INIT(2'h1)) 
    \osr_idx_fu_160[0]_i_1 
       (.I0(osr_idx_fu_160_reg[0]),
        .O(osr_idx_5_fu_408_p2[0]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \osr_idx_fu_160[1]_i_1 
       (.I0(osr_idx_fu_160_reg[0]),
        .I1(osr_idx_fu_160_reg[1]),
        .O(osr_idx_5_fu_408_p2[1]));
  (* SOFT_HLUTNM = "soft_lutpair27" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \osr_idx_fu_160[2]_i_1 
       (.I0(osr_idx_fu_160_reg[2]),
        .I1(osr_idx_fu_160_reg[1]),
        .I2(osr_idx_fu_160_reg[0]),
        .O(osr_idx_5_fu_408_p2[2]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \osr_idx_fu_160[3]_i_1 
       (.I0(osr_idx_fu_160_reg[2]),
        .I1(osr_idx_fu_160_reg[0]),
        .I2(osr_idx_fu_160_reg[1]),
        .I3(osr_idx_fu_160_reg[3]),
        .O(osr_idx_5_fu_408_p2[3]));
  (* SOFT_HLUTNM = "soft_lutpair18" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \osr_idx_fu_160[4]_i_1 
       (.I0(osr_idx_fu_160_reg[4]),
        .I1(osr_idx_fu_160_reg[2]),
        .I2(osr_idx_fu_160_reg[0]),
        .I3(osr_idx_fu_160_reg[1]),
        .I4(osr_idx_fu_160_reg[3]),
        .O(osr_idx_5_fu_408_p2[4]));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \osr_idx_fu_160[5]_i_3 
       (.I0(osr_idx_fu_160_reg[4]),
        .I1(osr_idx_fu_160_reg[2]),
        .I2(osr_idx_fu_160_reg[0]),
        .I3(osr_idx_fu_160_reg[1]),
        .I4(osr_idx_fu_160_reg[3]),
        .I5(osr_idx_fu_160_reg[5]),
        .O(osr_idx_5_fu_408_p2[5]));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[0] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[0]),
        .Q(osr_idx_fu_160_reg[0]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[1] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[1]),
        .Q(osr_idx_fu_160_reg[1]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[2] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[2]),
        .Q(osr_idx_fu_160_reg[2]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[3] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[3]),
        .Q(osr_idx_fu_160_reg[3]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[4] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[4]),
        .Q(osr_idx_fu_160_reg[4]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE #(
    .INIT(1'b0)) 
    \osr_idx_fu_160_reg[5] 
       (.C(ap_clk),
        .CE(osr_idx_fu_160),
        .D(osr_idx_5_fu_408_p2[5]),
        .Q(osr_idx_fu_160_reg[5]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_7));
  FDRE \phase_1_reg_972_reg[0] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(sel0[0]),
        .Q(phase_1_reg_972__0[0]),
        .R(1'b0));
  FDRE \phase_1_reg_972_reg[1] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(sel0[1]),
        .Q(phase_1_reg_972__0[1]),
        .R(1'b0));
  FDRE \phase_1_reg_972_reg[2] 
       (.C(ap_clk),
        .CE(p_6_in),
        .D(sel0[2]),
        .Q(phase_1_reg_972__0[2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_fu_136_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_16),
        .D(phase_fu_136[0]),
        .Q(sel0[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_fu_136_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_16),
        .D(phase_fu_136[1]),
        .Q(sel0[1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \phase_fu_136_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_16),
        .D(phase_fu_136[2]),
        .Q(sel0[2]),
        .R(1'b0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W pkt_buf_U
       (.DOUTBDOUT(pkt_buf_q0),
        .E(pkt_buf_we1_local),
        .Q(fill_idx_fu_132_reg),
        .ap_clk(ap_clk),
        .icmp_ln49_fu_353_p2(icmp_ln49_fu_353_p2),
        .\icmp_ln49_reg_981_reg[0] (sel0),
        .pkt_buf_ce0_local(pkt_buf_ce0_local),
        .ram_reg_bram_0_0(sect_idx_fu_140_reg),
        .ram_reg_bram_0_1(S_AXIS_TDATA_int_regslice));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized1 regslice_both_M_AXIS_V_data_V_U
       (.D(phase_fu_136),
        .DOUTBDOUT(pkt_buf_q0),
        .E(bit_idx_fu_144),
        .M_AXIS_TDATA(\^M_AXIS_TDATA ),
        .M_AXIS_TREADY(M_AXIS_TREADY),
        .M_AXIS_TVALID(M_AXIS_TVALID),
        .Q({ap_CS_fsm_pp0_stage0,ap_CS_fsm_state1}),
        .SR(ap_rst_n_inv),
        .S_AXIS_TLAST_int_regslice(S_AXIS_TLAST_int_regslice),
        .ack_in_t_reg_0(regslice_both_M_AXIS_V_data_V_U_n_0),
        .ack_in_t_reg_1(regslice_both_M_AXIS_V_data_V_U_n_34),
        .\ap_CS_fsm_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_2),
        .\ap_CS_fsm_reg[0]_0 (regslice_both_M_AXIS_V_data_V_U_n_4),
        .\ap_CS_fsm_reg[0]_1 (regslice_both_M_AXIS_V_data_V_U_n_5),
        .\ap_CS_fsm_reg[0]_2 (regslice_both_M_AXIS_V_data_V_U_n_6),
        .\ap_CS_fsm_reg[0]_3 (regslice_both_M_AXIS_V_data_V_U_n_16),
        .\ap_CS_fsm_reg[0]_4 (regslice_both_M_AXIS_V_data_V_U_n_30),
        .\ap_CS_fsm_reg[1] (p_6_in),
        .ap_block_pp0_stage0_11001_grp14_in(ap_block_pp0_stage0_11001_grp14_in),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .ap_enable_reg_pp0_iter2(ap_enable_reg_pp0_iter2),
        .ap_enable_reg_pp0_iter3(ap_enable_reg_pp0_iter3),
        .ap_enable_reg_pp0_iter3_reg(regslice_both_M_AXIS_V_data_V_U_n_20),
        .ap_enable_reg_pp0_iter3_reg_0(ap_enable_reg_pp0_iter3_reg_n_0),
        .ap_phi_reg_pp0_iter1_sample_1_reg_252142_out(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .ap_rst_n(ap_rst_n),
        .\bit_idx_fu_144_reg[0] (\half_fu_152_reg_n_0_[0] ),
        .\bit_idx_fu_144_reg[0]_0 (osr_idx_fu_160_reg),
        .\bit_idx_fu_144_reg[1] (regslice_both_M_AXIS_V_data_V_U_n_14),
        .\bit_idx_fu_144_reg[1]_0 (regslice_both_M_AXIS_V_data_V_U_n_15),
        .\byte_start_fu_156_reg[0] (regslice_both_S_AXIS_V_last_V_U_n_3),
        .byte_start_load_1_reg_985(byte_start_load_1_reg_985),
        .\cur_byte_fu_148[6]_i_2_0 (sect_idx_load_2_reg_994),
        .\cur_byte_fu_148_reg[0] (\icmp_ln49_reg_981_reg_n_0_[0] ),
        .\cur_byte_fu_148_reg[0]_0 (ap_enable_reg_pp0_iter1_reg_n_0),
        .\cur_byte_fu_148_reg[7] (cur_byte_3_reg_989),
        .\cur_byte_fu_148_reg[7]_0 (phase_1_reg_972__0),
        .\data_p1[15]_i_3_0 (bit_idx_3_reg_976_pp0_iter1_reg),
        .\data_p1[15]_i_3_1 ({data7,data6,data5,data4,data3,data2,data1,\cur_byte_fu_148_reg_n_0_[0] }),
        .\data_p1_reg[15]_0 (\icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0] ),
        .\fill_idx_fu_132_reg[13] (pkt_buf_we1_local),
        .\half_fu_152_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_7),
        .\half_fu_152_reg[0]_0 (regslice_both_S_AXIS_V_last_V_U_n_1),
        .half_load_reg_1004_pp0_iter1_reg(half_load_reg_1004_pp0_iter1_reg),
        .icmp_ln49_fu_353_p2(icmp_ln49_fu_353_p2),
        .\osr_idx_fu_160_reg[4] (regslice_both_M_AXIS_V_data_V_U_n_9),
        .\phase_fu_136_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_3),
        .\phase_fu_136_reg[0]_0 (regslice_both_M_AXIS_V_data_V_U_n_17),
        .\phase_fu_136_reg[0]_1 (frame_len_fu_128),
        .\phase_fu_136_reg[2] (osr_idx_fu_160),
        .\phase_fu_136_reg[2]_0 ({\bit_idx_fu_144_reg_n_0_[2] ,\bit_idx_fu_144_reg_n_0_[1] ,\bit_idx_fu_144_reg_n_0_[0] }),
        .\phase_fu_136_reg[2]_i_3_0 ({sect_idx_fu_140_reg__0,sect_idx_fu_140_reg}),
        .\phase_fu_136_reg[2]_i_3_1 ({\frame_len_fu_128_reg_n_0_[15] ,\frame_len_fu_128_reg_n_0_[14] ,\frame_len_fu_128_reg_n_0_[13] ,\frame_len_fu_128_reg_n_0_[12] ,\frame_len_fu_128_reg_n_0_[11] ,\frame_len_fu_128_reg_n_0_[10] ,\frame_len_fu_128_reg_n_0_[9] ,\frame_len_fu_128_reg_n_0_[8] ,\frame_len_fu_128_reg_n_0_[7] ,\frame_len_fu_128_reg_n_0_[6] ,\frame_len_fu_128_reg_n_0_[5] ,\frame_len_fu_128_reg_n_0_[4] ,\frame_len_fu_128_reg_n_0_[3] ,\frame_len_fu_128_reg_n_0_[2] ,\frame_len_fu_128_reg_n_0_[1] ,\frame_len_fu_128_reg_n_0_[0] }),
        .pkt_buf_ce0_local(pkt_buf_ce0_local),
        .ram_reg_bram_0(p_1_in),
        .ram_reg_bram_0_0(fill_idx_fu_132_reg__0[13:11]),
        .ram_reg_bram_0_1(regslice_both_S_AXIS_V_data_V_U_n_19),
        .\sect_idx_fu_140_reg[10] (regslice_both_M_AXIS_V_data_V_U_n_35),
        .\sect_idx_fu_140_reg[15] (sel0),
        .\sect_idx_fu_140_reg[4] (regslice_both_M_AXIS_V_data_V_U_n_37),
        .\sect_idx_fu_140_reg[6] (regslice_both_M_AXIS_V_data_V_U_n_36));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized2 regslice_both_M_AXIS_V_keep_V_U
       (.M_AXIS_TREADY(M_AXIS_TREADY),
        .M_AXIS_TSTRB(\^M_AXIS_TSTRB ),
        .SR(ap_rst_n_inv),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter2(ap_enable_reg_pp0_iter2),
        .\data_p1_reg[1]_0 (regslice_both_M_AXIS_V_data_V_U_n_34),
        .\data_p2_reg[1]_0 (regslice_both_M_AXIS_V_data_V_U_n_0));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both regslice_both_S_AXIS_V_data_V_U
       (.D(ap_sig_allocacmp_fill_idx_3),
        .Q({fill_idx_fu_132_reg__0,fill_idx_fu_132_reg}),
        .SR(ap_rst_n_inv),
        .S_AXIS_TDATA(S_AXIS_TDATA),
        .S_AXIS_TVALID(S_AXIS_TVALID),
        .ack_in_t_reg_0(S_AXIS_TREADY),
        .ack_in_t_reg_1(regslice_both_M_AXIS_V_data_V_U_n_20),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .ap_enable_reg_pp0_iter0_reg(regslice_both_S_AXIS_V_data_V_U_n_19),
        .ap_phi_reg_pp0_iter1_sample_1_reg_252142_out(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .\data_p1_reg[7]_0 (S_AXIS_TDATA_int_regslice),
        .\frame_len_fu_128[7]_i_2_0 (ap_CS_fsm_pp0_stage0),
        .\frame_len_fu_128_reg[7] (sel0),
        .\state_reg[0]_0 (tmp_nbreadreq_fu_168_p6));
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized0 regslice_both_S_AXIS_V_last_V_U
       (.E(frame_len_fu_128),
        .SR(ap_rst_n_inv),
        .S_AXIS_TLAST(S_AXIS_TLAST),
        .S_AXIS_TLAST_int_regslice(S_AXIS_TLAST_int_regslice),
        .S_AXIS_TVALID(S_AXIS_TVALID),
        .ap_clk(ap_clk),
        .ap_enable_reg_pp0_iter0(ap_enable_reg_pp0_iter0),
        .ap_phi_reg_pp0_iter1_sample_1_reg_252142_out(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .\byte_start_fu_156_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_15),
        .\byte_start_fu_156_reg[0]_0 (\byte_start_fu_156_reg_n_0_[0] ),
        .\data_p1_reg[0]_0 (regslice_both_S_AXIS_V_last_V_U_n_1),
        .\data_p1_reg[0]_1 (regslice_both_S_AXIS_V_last_V_U_n_3),
        .\frame_len_fu_128_reg[0] (regslice_both_M_AXIS_V_data_V_U_n_20),
        .\frame_len_fu_128_reg[0]_0 (tmp_nbreadreq_fu_168_p6),
        .\half_fu_152_reg[0] (\half_fu_152_reg_n_0_[0] ),
        .\half_fu_152_reg[0]_0 (regslice_both_M_AXIS_V_data_V_U_n_14),
        .\half_fu_152_reg[0]_1 (regslice_both_M_AXIS_V_data_V_U_n_9),
        .\half_fu_152_reg[0]_2 (regslice_both_M_AXIS_V_data_V_U_n_17),
        .icmp_ln49_fu_353_p2(icmp_ln49_fu_353_p2),
        .pkt_buf_ce0_local(pkt_buf_ce0_local));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \sect_idx_fu_140[0]_i_1 
       (.I0(sect_idx_fu_140_reg[0]),
        .O(\sect_idx_fu_140[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFF08000000)) 
    \sect_idx_fu_140[10]_i_1 
       (.I0(sect_idx_fu_140_reg[9]),
        .I1(sect_idx_fu_140_reg[7]),
        .I2(regslice_both_M_AXIS_V_data_V_U_n_37),
        .I3(sect_idx_fu_140_reg[6]),
        .I4(sect_idx_fu_140_reg[8]),
        .I5(sect_idx_fu_140_reg[10]),
        .O(\sect_idx_fu_140[10]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hAA6AAAAA)) 
    \sect_idx_fu_140[11]_i_1 
       (.I0(sect_idx_fu_140_reg__0[11]),
        .I1(sect_idx_fu_140_reg[10]),
        .I2(sect_idx_fu_140_reg[8]),
        .I3(regslice_both_M_AXIS_V_data_V_U_n_36),
        .I4(sect_idx_fu_140_reg[9]),
        .O(\sect_idx_fu_140[11]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \sect_idx_fu_140[12]_i_1 
       (.I0(regslice_both_M_AXIS_V_data_V_U_n_35),
        .I1(sect_idx_fu_140_reg__0[12]),
        .O(\sect_idx_fu_140[12]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair21" *) 
  LUT3 #(
    .INIT(8'hA6)) 
    \sect_idx_fu_140[13]_i_1 
       (.I0(sect_idx_fu_140_reg__0[13]),
        .I1(sect_idx_fu_140_reg__0[12]),
        .I2(regslice_both_M_AXIS_V_data_V_U_n_35),
        .O(\sect_idx_fu_140[13]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT4 #(
    .INIT(16'h9AAA)) 
    \sect_idx_fu_140[14]_i_1 
       (.I0(sect_idx_fu_140_reg__0[14]),
        .I1(regslice_both_M_AXIS_V_data_V_U_n_35),
        .I2(sect_idx_fu_140_reg__0[12]),
        .I3(sect_idx_fu_140_reg__0[13]),
        .O(\sect_idx_fu_140[14]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair15" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \sect_idx_fu_140[15]_i_3 
       (.I0(sect_idx_fu_140_reg__0[13]),
        .I1(sect_idx_fu_140_reg__0[12]),
        .I2(regslice_both_M_AXIS_V_data_V_U_n_35),
        .I3(sect_idx_fu_140_reg__0[14]),
        .I4(sect_idx_fu_140_reg__0[15]),
        .O(\sect_idx_fu_140[15]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair28" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \sect_idx_fu_140[1]_i_1 
       (.I0(sect_idx_fu_140_reg[0]),
        .I1(sect_idx_fu_140_reg[1]),
        .O(\sect_idx_fu_140[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair19" *) 
  LUT3 #(
    .INIT(8'h78)) 
    \sect_idx_fu_140[2]_i_1 
       (.I0(sect_idx_fu_140_reg[1]),
        .I1(sect_idx_fu_140_reg[0]),
        .I2(sect_idx_fu_140_reg[2]),
        .O(\sect_idx_fu_140[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \sect_idx_fu_140[3]_i_1 
       (.I0(sect_idx_fu_140_reg[2]),
        .I1(sect_idx_fu_140_reg[0]),
        .I2(sect_idx_fu_140_reg[1]),
        .I3(sect_idx_fu_140_reg[3]),
        .O(\sect_idx_fu_140[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair17" *) 
  LUT5 #(
    .INIT(32'h7FFF8000)) 
    \sect_idx_fu_140[4]_i_1 
       (.I0(sect_idx_fu_140_reg[3]),
        .I1(sect_idx_fu_140_reg[1]),
        .I2(sect_idx_fu_140_reg[0]),
        .I3(sect_idx_fu_140_reg[2]),
        .I4(sect_idx_fu_140_reg[4]),
        .O(\sect_idx_fu_140[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \sect_idx_fu_140[5]_i_1 
       (.I0(sect_idx_fu_140_reg[4]),
        .I1(sect_idx_fu_140_reg[2]),
        .I2(sect_idx_fu_140_reg[0]),
        .I3(sect_idx_fu_140_reg[1]),
        .I4(sect_idx_fu_140_reg[3]),
        .I5(sect_idx_fu_140_reg[5]),
        .O(\sect_idx_fu_140[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair20" *) 
  LUT2 #(
    .INIT(4'h9)) 
    \sect_idx_fu_140[6]_i_1 
       (.I0(regslice_both_M_AXIS_V_data_V_U_n_37),
        .I1(sect_idx_fu_140_reg[6]),
        .O(\sect_idx_fu_140[6]_i_1_n_0 ));
  LUT3 #(
    .INIT(8'hD2)) 
    \sect_idx_fu_140[7]_i_1 
       (.I0(sect_idx_fu_140_reg[6]),
        .I1(regslice_both_M_AXIS_V_data_V_U_n_37),
        .I2(sect_idx_fu_140_reg[7]),
        .O(\sect_idx_fu_140[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT4 #(
    .INIT(16'hDF20)) 
    \sect_idx_fu_140[8]_i_1 
       (.I0(sect_idx_fu_140_reg[7]),
        .I1(regslice_both_M_AXIS_V_data_V_U_n_37),
        .I2(sect_idx_fu_140_reg[6]),
        .I3(sect_idx_fu_140_reg[8]),
        .O(\sect_idx_fu_140[8]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair16" *) 
  LUT5 #(
    .INIT(32'hF7FF0800)) 
    \sect_idx_fu_140[9]_i_1 
       (.I0(sect_idx_fu_140_reg[8]),
        .I1(sect_idx_fu_140_reg[6]),
        .I2(regslice_both_M_AXIS_V_data_V_U_n_37),
        .I3(sect_idx_fu_140_reg[7]),
        .I4(sect_idx_fu_140_reg[9]),
        .O(\sect_idx_fu_140[9]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[0] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[0]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[0]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[10] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[10]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[10]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[11] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[11]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg__0[11]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[12] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[12]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg__0[12]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[13] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[13]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg__0[13]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[14] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[14]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg__0[14]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[15] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[15]_i_3_n_0 ),
        .Q(sect_idx_fu_140_reg__0[15]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[1] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[1]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[1]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[2] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[2]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[2]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[3] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[3]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[3]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[4] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[4]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[4]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[5] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[5]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[5]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[6] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[6]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[6]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[7] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[7]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[7]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[8] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[8]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[8]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE #(
    .INIT(1'b0)) 
    \sect_idx_fu_140_reg[9] 
       (.C(ap_clk),
        .CE(regslice_both_M_AXIS_V_data_V_U_n_3),
        .D(\sect_idx_fu_140[9]_i_1_n_0 ),
        .Q(sect_idx_fu_140_reg[9]),
        .R(regslice_both_M_AXIS_V_data_V_U_n_6));
  FDRE \sect_idx_load_2_reg_994_reg[0] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[0]),
        .Q(sect_idx_load_2_reg_994[0]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[10] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[10]),
        .Q(sect_idx_load_2_reg_994[10]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[11] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg__0[11]),
        .Q(sect_idx_load_2_reg_994[11]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[12] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg__0[12]),
        .Q(sect_idx_load_2_reg_994[12]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[13] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg__0[13]),
        .Q(sect_idx_load_2_reg_994[13]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[14] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg__0[14]),
        .Q(sect_idx_load_2_reg_994[14]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[15] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg__0[15]),
        .Q(sect_idx_load_2_reg_994[15]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[1] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[1]),
        .Q(sect_idx_load_2_reg_994[1]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[2] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[2]),
        .Q(sect_idx_load_2_reg_994[2]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[3] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[3]),
        .Q(sect_idx_load_2_reg_994[3]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[4] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[4]),
        .Q(sect_idx_load_2_reg_994[4]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[5] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[5]),
        .Q(sect_idx_load_2_reg_994[5]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[6] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[6]),
        .Q(sect_idx_load_2_reg_994[6]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[7] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[7]),
        .Q(sect_idx_load_2_reg_994[7]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[8] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[8]),
        .Q(sect_idx_load_2_reg_994[8]),
        .R(1'b0));
  FDRE \sect_idx_load_2_reg_994_reg[9] 
       (.C(ap_clk),
        .CE(pkt_buf_ce0_local),
        .D(sect_idx_fu_140_reg[9]),
        .Q(sect_idx_load_2_reg_994[9]),
        .R(1'b0));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W
   (DOUTBDOUT,
    icmp_ln49_fu_353_p2,
    ap_clk,
    E,
    pkt_buf_ce0_local,
    Q,
    ram_reg_bram_0_0,
    ram_reg_bram_0_1,
    \icmp_ln49_reg_981_reg[0] );
  output [7:0]DOUTBDOUT;
  output [0:0]icmp_ln49_fu_353_p2;
  input ap_clk;
  input [0:0]E;
  input pkt_buf_ce0_local;
  input [10:0]Q;
  input [10:0]ram_reg_bram_0_0;
  input [7:0]ram_reg_bram_0_1;
  input [2:0]\icmp_ln49_reg_981_reg[0] ;

  wire [7:0]DOUTBDOUT;
  wire [0:0]E;
  wire [10:0]Q;
  wire ap_clk;
  wire [0:0]icmp_ln49_fu_353_p2;
  wire [2:0]\icmp_ln49_reg_981_reg[0] ;
  wire pkt_buf_ce0_local;
  wire [10:0]ram_reg_bram_0_0;
  wire [7:0]ram_reg_bram_0_1;
  wire [15:0]NLW_ram_reg_bram_0_CASDOUTA_UNCONNECTED;
  wire [15:0]NLW_ram_reg_bram_0_CASDOUTB_UNCONNECTED;
  wire [1:0]NLW_ram_reg_bram_0_CASDOUTPA_UNCONNECTED;
  wire [1:0]NLW_ram_reg_bram_0_CASDOUTPB_UNCONNECTED;
  wire [15:0]NLW_ram_reg_bram_0_DOUTADOUT_UNCONNECTED;
  wire [15:8]NLW_ram_reg_bram_0_DOUTBDOUT_UNCONNECTED;
  wire [1:0]NLW_ram_reg_bram_0_DOUTPADOUTP_UNCONNECTED;
  wire [1:0]NLW_ram_reg_bram_0_DOUTPBDOUTP_UNCONNECTED;

  LUT3 #(
    .INIT(8'h01)) 
    \icmp_ln49_reg_981[0]_i_1 
       (.I0(\icmp_ln49_reg_981_reg[0] [2]),
        .I1(\icmp_ln49_reg_981_reg[0] [1]),
        .I2(\icmp_ln49_reg_981_reg[0] [0]),
        .O(icmp_ln49_fu_353_p2));
  (* \MEM.PORTA.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* \MEM.PORTB.DATA_BIT_LAYOUT  = "p0_d8" *) 
  (* METHODOLOGY_DRC_VIOS = "{SYNTH-6 {cell *THIS*}}" *) 
  (* RTL_RAM_BITS = "16384" *) 
  (* RTL_RAM_NAME = "manchester_mod_0/pkt_buf_U/ram_reg" *) 
  (* RTL_RAM_STYLE = "block" *) 
  (* RTL_RAM_TYPE = "RAM_SDP" *) 
  (* ram_addr_begin = "0" *) 
  (* ram_addr_end = "2047" *) 
  (* ram_offset = "0" *) 
  (* ram_slice_begin = "0" *) 
  (* ram_slice_end = "7" *) 
  RAMB18E2 #(
    .CASCADE_ORDER_A("NONE"),
    .CASCADE_ORDER_B("NONE"),
    .CLOCK_DOMAINS("COMMON"),
    .DOA_REG(0),
    .DOB_REG(0),
    .ENADDRENA("FALSE"),
    .ENADDRENB("FALSE"),
    .INIT_A(18'h00000),
    .INIT_B(18'h00000),
    .INIT_FILE("NONE"),
    .RDADDRCHANGEA("FALSE"),
    .RDADDRCHANGEB("FALSE"),
    .READ_WIDTH_A(9),
    .READ_WIDTH_B(9),
    .RSTREG_PRIORITY_A("RSTREG"),
    .RSTREG_PRIORITY_B("RSTREG"),
    .SIM_COLLISION_CHECK("ALL"),
    .SLEEP_ASYNC("FALSE"),
    .SRVAL_A(18'h00000),
    .SRVAL_B(18'h00000),
    .WRITE_MODE_A("READ_FIRST"),
    .WRITE_MODE_B("WRITE_FIRST"),
    .WRITE_WIDTH_A(9),
    .WRITE_WIDTH_B(9)) 
    ram_reg_bram_0
       (.ADDRARDADDR({Q,1'b1,1'b1,1'b1}),
        .ADDRBWRADDR({ram_reg_bram_0_0,1'b1,1'b1,1'b1}),
        .ADDRENA(1'b1),
        .ADDRENB(1'b1),
        .CASDIMUXA(1'b0),
        .CASDIMUXB(1'b0),
        .CASDINA({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINB({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .CASDINPA({1'b0,1'b0}),
        .CASDINPB({1'b0,1'b0}),
        .CASDOMUXA(1'b0),
        .CASDOMUXB(1'b0),
        .CASDOMUXEN_A(1'b1),
        .CASDOMUXEN_B(1'b1),
        .CASDOUTA(NLW_ram_reg_bram_0_CASDOUTA_UNCONNECTED[15:0]),
        .CASDOUTB(NLW_ram_reg_bram_0_CASDOUTB_UNCONNECTED[15:0]),
        .CASDOUTPA(NLW_ram_reg_bram_0_CASDOUTPA_UNCONNECTED[1:0]),
        .CASDOUTPB(NLW_ram_reg_bram_0_CASDOUTPB_UNCONNECTED[1:0]),
        .CASOREGIMUXA(1'b0),
        .CASOREGIMUXB(1'b0),
        .CASOREGIMUXEN_A(1'b1),
        .CASOREGIMUXEN_B(1'b1),
        .CLKARDCLK(ap_clk),
        .CLKBWRCLK(ap_clk),
        .DINADIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,ram_reg_bram_0_1}),
        .DINBDIN({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1,1'b1}),
        .DINPADINP({1'b0,1'b0}),
        .DINPBDINP({1'b0,1'b0}),
        .DOUTADOUT(NLW_ram_reg_bram_0_DOUTADOUT_UNCONNECTED[15:0]),
        .DOUTBDOUT({NLW_ram_reg_bram_0_DOUTBDOUT_UNCONNECTED[15:8],DOUTBDOUT}),
        .DOUTPADOUTP(NLW_ram_reg_bram_0_DOUTPADOUTP_UNCONNECTED[1:0]),
        .DOUTPBDOUTP(NLW_ram_reg_bram_0_DOUTPBDOUTP_UNCONNECTED[1:0]),
        .ENARDEN(E),
        .ENBWREN(pkt_buf_ce0_local),
        .REGCEAREGCE(1'b1),
        .REGCEB(1'b1),
        .RSTRAMARSTRAM(1'b0),
        .RSTRAMB(1'b0),
        .RSTREGARSTREG(1'b0),
        .RSTREGB(1'b0),
        .SLEEP(1'b0),
        .WEA({pkt_buf_ce0_local,pkt_buf_ce0_local}),
        .WEBWE({1'b0,1'b0,1'b0,1'b0}));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both
   (ack_in_t_reg_0,
    D,
    \state_reg[0]_0 ,
    ap_phi_reg_pp0_iter1_sample_1_reg_252142_out,
    ap_enable_reg_pp0_iter0_reg,
    \data_p1_reg[7]_0 ,
    SR,
    ap_clk,
    Q,
    S_AXIS_TVALID,
    \frame_len_fu_128_reg[7] ,
    ap_enable_reg_pp0_iter0,
    ack_in_t_reg_1,
    S_AXIS_TDATA,
    \frame_len_fu_128[7]_i_2_0 );
  output ack_in_t_reg_0;
  output [15:0]D;
  output [0:0]\state_reg[0]_0 ;
  output ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  output ap_enable_reg_pp0_iter0_reg;
  output [7:0]\data_p1_reg[7]_0 ;
  input [0:0]SR;
  input ap_clk;
  input [15:0]Q;
  input S_AXIS_TVALID;
  input [2:0]\frame_len_fu_128_reg[7] ;
  input ap_enable_reg_pp0_iter0;
  input ack_in_t_reg_1;
  input [7:0]S_AXIS_TDATA;
  input [0:0]\frame_len_fu_128[7]_i_2_0 ;

  wire [15:0]D;
  wire [15:0]Q;
  wire [0:0]SR;
  wire [7:0]S_AXIS_TDATA;
  wire S_AXIS_TVALID;
  wire ack_in_t_i_2_n_0;
  wire ack_in_t_reg_0;
  wire ack_in_t_reg_1;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter0_reg;
  wire ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  wire \data_p1[0]_i_1_n_0 ;
  wire \data_p1[1]_i_1_n_0 ;
  wire \data_p1[2]_i_1_n_0 ;
  wire \data_p1[3]_i_1_n_0 ;
  wire \data_p1[4]_i_1_n_0 ;
  wire \data_p1[5]_i_1_n_0 ;
  wire \data_p1[6]_i_1_n_0 ;
  wire \data_p1[7]_i_2_n_0 ;
  wire [7:0]\data_p1_reg[7]_0 ;
  wire \data_p2_reg_n_0_[0] ;
  wire \data_p2_reg_n_0_[1] ;
  wire \data_p2_reg_n_0_[2] ;
  wire \data_p2_reg_n_0_[3] ;
  wire \data_p2_reg_n_0_[4] ;
  wire \data_p2_reg_n_0_[5] ;
  wire \data_p2_reg_n_0_[6] ;
  wire \data_p2_reg_n_0_[7] ;
  wire [0:0]\frame_len_fu_128[7]_i_2_0 ;
  wire \frame_len_fu_128[7]_i_2_n_0 ;
  wire \frame_len_fu_128[7]_i_3_n_0 ;
  wire \frame_len_fu_128[7]_i_4_n_0 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_1 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_2 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_3 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_4 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_5 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_6 ;
  wire \frame_len_fu_128_reg[15]_i_2_n_7 ;
  wire [2:0]\frame_len_fu_128_reg[7] ;
  wire \frame_len_fu_128_reg[7]_i_1_n_0 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_1 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_2 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_3 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_4 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_5 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_6 ;
  wire \frame_len_fu_128_reg[7]_i_1_n_7 ;
  wire load_p1;
  wire load_p2;
  wire [1:0]next__0;
  wire [1:1]state;
  wire \state[0]_i_1_n_0 ;
  wire \state[1]_i_1_n_0 ;
  wire [1:0]state__0;
  wire [0:0]\state_reg[0]_0 ;
  wire [7:7]\NLW_frame_len_fu_128_reg[15]_i_2_CO_UNCONNECTED ;

  LUT4 #(
    .INIT(16'hBFBB)) 
    \FSM_sequential_state[0]_i_1 
       (.I0(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I1(state__0[1]),
        .I2(S_AXIS_TVALID),
        .I3(state__0[0]),
        .O(next__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hF850F8F0)) 
    \FSM_sequential_state[1]_i_1__0 
       (.I0(state__0[0]),
        .I1(ack_in_t_reg_0),
        .I2(state__0[1]),
        .I3(S_AXIS_TVALID),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT5 #(
    .INIT(32'hFF7F3C0C)) 
    ack_in_t_i_2
       (.I0(S_AXIS_TVALID),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I4(ack_in_t_reg_0),
        .O(ack_in_t_i_2_n_0));
  LUT6 #(
    .INIT(64'h0000000001000000)) 
    ack_in_t_i_3
       (.I0(\frame_len_fu_128_reg[7] [2]),
        .I1(\frame_len_fu_128_reg[7] [1]),
        .I2(\frame_len_fu_128_reg[7] [0]),
        .I3(\state_reg[0]_0 ),
        .I4(ap_enable_reg_pp0_iter0),
        .I5(ack_in_t_reg_1),
        .O(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_2_n_0),
        .Q(ack_in_t_reg_0),
        .R(SR));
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
    .INIT(16'hA2C0)) 
    \data_p1[7]_i_1 
       (.I0(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I1(state__0[0]),
        .I2(S_AXIS_TVALID),
        .I3(state__0[1]),
        .O(load_p1));
  LUT4 #(
    .INIT(16'hFB08)) 
    \data_p1[7]_i_2 
       (.I0(\data_p2_reg_n_0_[7] ),
        .I1(state__0[1]),
        .I2(state__0[0]),
        .I3(S_AXIS_TDATA[7]),
        .O(\data_p1[7]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[0]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[1]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [1]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[2] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[2]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [2]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[3] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[3]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [3]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[4] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[4]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [4]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[5] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[5]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [5]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[6] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[6]_i_1_n_0 ),
        .Q(\data_p1_reg[7]_0 [6]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[7] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[7]_i_2_n_0 ),
        .Q(\data_p1_reg[7]_0 [7]),
        .R(1'b0));
  LUT2 #(
    .INIT(4'h8)) 
    \data_p2[7]_i_1 
       (.I0(ack_in_t_reg_0),
        .I1(S_AXIS_TVALID),
        .O(load_p2));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[0]),
        .Q(\data_p2_reg_n_0_[0] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[1]),
        .Q(\data_p2_reg_n_0_[1] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[2] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[2]),
        .Q(\data_p2_reg_n_0_[2] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[3] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[3]),
        .Q(\data_p2_reg_n_0_[3] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[4] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[4]),
        .Q(\data_p2_reg_n_0_[4] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[5] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[5]),
        .Q(\data_p2_reg_n_0_[5] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[6] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[6]),
        .Q(\data_p2_reg_n_0_[6] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[7] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(S_AXIS_TDATA[7]),
        .Q(\data_p2_reg_n_0_[7] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'hAAA9AAAAAAAAAAAA)) 
    \frame_len_fu_128[7]_i_2 
       (.I0(Q[0]),
        .I1(\frame_len_fu_128_reg[7] [2]),
        .I2(\frame_len_fu_128_reg[7] [1]),
        .I3(\frame_len_fu_128_reg[7] [0]),
        .I4(\frame_len_fu_128[7]_i_3_n_0 ),
        .I5(\frame_len_fu_128[7]_i_4_n_0 ),
        .O(\frame_len_fu_128[7]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0800)) 
    \frame_len_fu_128[7]_i_3 
       (.I0(ap_enable_reg_pp0_iter0),
        .I1(\frame_len_fu_128[7]_i_2_0 ),
        .I2(Q[15]),
        .I3(\state_reg[0]_0 ),
        .O(\frame_len_fu_128[7]_i_3_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \frame_len_fu_128[7]_i_4 
       (.I0(Q[12]),
        .I1(Q[11]),
        .I2(Q[14]),
        .I3(Q[13]),
        .O(\frame_len_fu_128[7]_i_4_n_0 ));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \frame_len_fu_128_reg[15]_i_2 
       (.CI(\frame_len_fu_128_reg[7]_i_1_n_0 ),
        .CI_TOP(1'b0),
        .CO({\NLW_frame_len_fu_128_reg[15]_i_2_CO_UNCONNECTED [7],\frame_len_fu_128_reg[15]_i_2_n_1 ,\frame_len_fu_128_reg[15]_i_2_n_2 ,\frame_len_fu_128_reg[15]_i_2_n_3 ,\frame_len_fu_128_reg[15]_i_2_n_4 ,\frame_len_fu_128_reg[15]_i_2_n_5 ,\frame_len_fu_128_reg[15]_i_2_n_6 ,\frame_len_fu_128_reg[15]_i_2_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0}),
        .O(D[15:8]),
        .S(Q[15:8]));
  (* ADDER_THRESHOLD = "35" *) 
  CARRY8 \frame_len_fu_128_reg[7]_i_1 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\frame_len_fu_128_reg[7]_i_1_n_0 ,\frame_len_fu_128_reg[7]_i_1_n_1 ,\frame_len_fu_128_reg[7]_i_1_n_2 ,\frame_len_fu_128_reg[7]_i_1_n_3 ,\frame_len_fu_128_reg[7]_i_1_n_4 ,\frame_len_fu_128_reg[7]_i_1_n_5 ,\frame_len_fu_128_reg[7]_i_1_n_6 ,\frame_len_fu_128_reg[7]_i_1_n_7 }),
        .DI({1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,1'b0,Q[0]}),
        .O(D[7:0]),
        .S({Q[7:1],\frame_len_fu_128[7]_i_2_n_0 }));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT4 #(
    .INIT(16'h0008)) 
    ram_reg_bram_0_i_4
       (.I0(ap_enable_reg_pp0_iter0),
        .I1(\state_reg[0]_0 ),
        .I2(Q[15]),
        .I3(Q[14]),
        .O(ap_enable_reg_pp0_iter0_reg));
  LUT5 #(
    .INIT(32'hF830F8F0)) 
    \state[0]_i_1 
       (.I0(ack_in_t_reg_0),
        .I1(state),
        .I2(\state_reg[0]_0 ),
        .I3(S_AXIS_TVALID),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .O(\state[0]_i_1_n_0 ));
  LUT4 #(
    .INIT(16'hFF5D)) 
    \state[1]_i_1 
       (.I0(\state_reg[0]_0 ),
        .I1(state),
        .I2(S_AXIS_TVALID),
        .I3(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .O(\state[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\state[0]_i_1_n_0 ),
        .Q(\state_reg[0]_0 ),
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

(* ORIG_REF_NAME = "manchester_mod_0_regslice_both" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized0
   (S_AXIS_TLAST_int_regslice,
    \data_p1_reg[0]_0 ,
    E,
    \data_p1_reg[0]_1 ,
    SR,
    ap_clk,
    \half_fu_152_reg[0] ,
    \half_fu_152_reg[0]_0 ,
    ap_phi_reg_pp0_iter1_sample_1_reg_252142_out,
    \half_fu_152_reg[0]_1 ,
    \half_fu_152_reg[0]_2 ,
    \frame_len_fu_128_reg[0] ,
    ap_enable_reg_pp0_iter0,
    \frame_len_fu_128_reg[0]_0 ,
    icmp_ln49_fu_353_p2,
    S_AXIS_TVALID,
    S_AXIS_TLAST,
    pkt_buf_ce0_local,
    \byte_start_fu_156_reg[0] ,
    \byte_start_fu_156_reg[0]_0 );
  output [0:0]S_AXIS_TLAST_int_regslice;
  output \data_p1_reg[0]_0 ;
  output [0:0]E;
  output \data_p1_reg[0]_1 ;
  input [0:0]SR;
  input ap_clk;
  input \half_fu_152_reg[0] ;
  input \half_fu_152_reg[0]_0 ;
  input ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  input \half_fu_152_reg[0]_1 ;
  input \half_fu_152_reg[0]_2 ;
  input \frame_len_fu_128_reg[0] ;
  input ap_enable_reg_pp0_iter0;
  input [0:0]\frame_len_fu_128_reg[0]_0 ;
  input [0:0]icmp_ln49_fu_353_p2;
  input S_AXIS_TVALID;
  input [0:0]S_AXIS_TLAST;
  input pkt_buf_ce0_local;
  input \byte_start_fu_156_reg[0] ;
  input \byte_start_fu_156_reg[0]_0 ;

  wire [0:0]E;
  wire [0:0]SR;
  wire [0:0]S_AXIS_TLAST;
  wire [0:0]S_AXIS_TLAST_int_regslice;
  wire S_AXIS_TVALID;
  wire ack_in_t_i_1__0_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  wire \byte_start_fu_156_reg[0] ;
  wire \byte_start_fu_156_reg[0]_0 ;
  wire \data_p1[0]_i_1__0_n_0 ;
  wire \data_p1[0]_i_2_n_0 ;
  wire \data_p1_reg[0]_0 ;
  wire \data_p1_reg[0]_1 ;
  wire [0:0]data_p2;
  wire \data_p2[0]_i_1_n_0 ;
  wire \frame_len_fu_128_reg[0] ;
  wire [0:0]\frame_len_fu_128_reg[0]_0 ;
  wire \half_fu_152_reg[0] ;
  wire \half_fu_152_reg[0]_0 ;
  wire \half_fu_152_reg[0]_1 ;
  wire \half_fu_152_reg[0]_2 ;
  wire [0:0]icmp_ln49_fu_353_p2;
  wire [1:0]next__0;
  wire pkt_buf_ce0_local;
  wire [1:0]state__0;

  LUT4 #(
    .INIT(16'hFF5D)) 
    \FSM_sequential_state[0]_i_1__0 
       (.I0(state__0[1]),
        .I1(state__0[0]),
        .I2(S_AXIS_TVALID),
        .I3(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .O(next__0[0]));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hF850F8F0)) 
    \FSM_sequential_state[1]_i_1 
       (.I0(state__0[0]),
        .I1(ack_in_t_reg_n_0),
        .I2(state__0[1]),
        .I3(S_AXIS_TVALID),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair14" *) 
  LUT5 #(
    .INIT(32'hDFFF0FC0)) 
    ack_in_t_i_1__0
       (.I0(S_AXIS_TVALID),
        .I1(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I2(state__0[1]),
        .I3(state__0[0]),
        .I4(ack_in_t_reg_n_0),
        .O(ack_in_t_i_1__0_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__0_n_0),
        .Q(ack_in_t_reg_n_0),
        .R(SR));
  LUT6 #(
    .INIT(64'hF0FFFFFF80888888)) 
    \byte_start_fu_156[0]_i_2 
       (.I0(S_AXIS_TLAST_int_regslice),
        .I1(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I2(icmp_ln49_fu_353_p2),
        .I3(pkt_buf_ce0_local),
        .I4(\byte_start_fu_156_reg[0] ),
        .I5(\byte_start_fu_156_reg[0]_0 ),
        .O(\data_p1_reg[0]_1 ));
  LUT6 #(
    .INIT(64'hAFBBEFFFA0882000)) 
    \data_p1[0]_i_1__0 
       (.I0(\data_p1[0]_i_2_n_0 ),
        .I1(state__0[0]),
        .I2(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I3(state__0[1]),
        .I4(S_AXIS_TVALID),
        .I5(S_AXIS_TLAST_int_regslice),
        .O(\data_p1[0]_i_1__0_n_0 ));
  LUT4 #(
    .INIT(16'hBA8A)) 
    \data_p1[0]_i_2 
       (.I0(S_AXIS_TLAST),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(data_p2),
        .O(\data_p1[0]_i_2_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[0]_i_1__0_n_0 ),
        .Q(S_AXIS_TLAST_int_regslice),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hBF80)) 
    \data_p2[0]_i_1 
       (.I0(S_AXIS_TLAST),
        .I1(S_AXIS_TVALID),
        .I2(ack_in_t_reg_n_0),
        .I3(data_p2),
        .O(\data_p2[0]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[0]_i_1_n_0 ),
        .Q(data_p2),
        .R(1'b0));
  LUT5 #(
    .INIT(32'h20000000)) 
    \frame_len_fu_128[15]_i_1 
       (.I0(S_AXIS_TLAST_int_regslice),
        .I1(\frame_len_fu_128_reg[0] ),
        .I2(ap_enable_reg_pp0_iter0),
        .I3(\frame_len_fu_128_reg[0]_0 ),
        .I4(icmp_ln49_fu_353_p2),
        .O(E));
  LUT6 #(
    .INIT(64'h44CC44CC44CC773F)) 
    \half_fu_152[0]_i_2 
       (.I0(S_AXIS_TLAST_int_regslice),
        .I1(\half_fu_152_reg[0] ),
        .I2(\half_fu_152_reg[0]_0 ),
        .I3(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I4(\half_fu_152_reg[0]_1 ),
        .I5(\half_fu_152_reg[0]_2 ),
        .O(\data_p1_reg[0]_0 ));
endmodule

(* ORIG_REF_NAME = "manchester_mod_0_regslice_both" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized1
   (ack_in_t_reg_0,
    SR,
    \ap_CS_fsm_reg[0] ,
    \phase_fu_136_reg[0] ,
    \ap_CS_fsm_reg[0]_0 ,
    \ap_CS_fsm_reg[0]_1 ,
    \ap_CS_fsm_reg[0]_2 ,
    \half_fu_152_reg[0] ,
    E,
    \osr_idx_fu_160_reg[4] ,
    pkt_buf_ce0_local,
    D,
    \bit_idx_fu_144_reg[1] ,
    \bit_idx_fu_144_reg[1]_0 ,
    \ap_CS_fsm_reg[0]_3 ,
    \phase_fu_136_reg[0]_0 ,
    \phase_fu_136_reg[2] ,
    \fill_idx_fu_132_reg[13] ,
    ap_enable_reg_pp0_iter3_reg,
    ap_enable_reg_pp0_iter3,
    ram_reg_bram_0,
    \ap_CS_fsm_reg[0]_4 ,
    \ap_CS_fsm_reg[1] ,
    ap_block_pp0_stage0_11001_grp14_in,
    M_AXIS_TVALID,
    ack_in_t_reg_1,
    \sect_idx_fu_140_reg[10] ,
    \sect_idx_fu_140_reg[6] ,
    \sect_idx_fu_140_reg[4] ,
    M_AXIS_TDATA,
    ap_clk,
    \half_fu_152_reg[0]_0 ,
    ap_phi_reg_pp0_iter1_sample_1_reg_252142_out,
    Q,
    \byte_start_fu_156_reg[0] ,
    S_AXIS_TLAST_int_regslice,
    icmp_ln49_fu_353_p2,
    \bit_idx_fu_144_reg[0] ,
    \phase_fu_136_reg[0]_1 ,
    \sect_idx_fu_140_reg[15] ,
    \phase_fu_136_reg[2]_i_3_0 ,
    ram_reg_bram_0_0,
    ram_reg_bram_0_1,
    ap_enable_reg_pp0_iter2,
    ap_enable_reg_pp0_iter3_reg_0,
    ap_rst_n,
    DOUTBDOUT,
    \cur_byte_fu_148_reg[7] ,
    \cur_byte_fu_148_reg[7]_0 ,
    \cur_byte_fu_148_reg[0] ,
    byte_start_load_1_reg_985,
    \cur_byte_fu_148_reg[0]_0 ,
    ap_enable_reg_pp0_iter0,
    M_AXIS_TREADY,
    \phase_fu_136_reg[2]_i_3_1 ,
    \phase_fu_136_reg[2]_0 ,
    \bit_idx_fu_144_reg[0]_0 ,
    \data_p1_reg[15]_0 ,
    half_load_reg_1004_pp0_iter1_reg,
    \data_p1[15]_i_3_0 ,
    \data_p1[15]_i_3_1 ,
    \cur_byte_fu_148[6]_i_2_0 );
  output ack_in_t_reg_0;
  output [0:0]SR;
  output \ap_CS_fsm_reg[0] ;
  output \phase_fu_136_reg[0] ;
  output \ap_CS_fsm_reg[0]_0 ;
  output [0:0]\ap_CS_fsm_reg[0]_1 ;
  output [0:0]\ap_CS_fsm_reg[0]_2 ;
  output [0:0]\half_fu_152_reg[0] ;
  output [0:0]E;
  output \osr_idx_fu_160_reg[4] ;
  output pkt_buf_ce0_local;
  output [2:0]D;
  output \bit_idx_fu_144_reg[1] ;
  output \bit_idx_fu_144_reg[1]_0 ;
  output [0:0]\ap_CS_fsm_reg[0]_3 ;
  output \phase_fu_136_reg[0]_0 ;
  output [0:0]\phase_fu_136_reg[2] ;
  output [0:0]\fill_idx_fu_132_reg[13] ;
  output ap_enable_reg_pp0_iter3_reg;
  output ap_enable_reg_pp0_iter3;
  output [7:0]ram_reg_bram_0;
  output [0:0]\ap_CS_fsm_reg[0]_4 ;
  output [0:0]\ap_CS_fsm_reg[1] ;
  output ap_block_pp0_stage0_11001_grp14_in;
  output M_AXIS_TVALID;
  output ack_in_t_reg_1;
  output \sect_idx_fu_140_reg[10] ;
  output \sect_idx_fu_140_reg[6] ;
  output \sect_idx_fu_140_reg[4] ;
  output [1:0]M_AXIS_TDATA;
  input ap_clk;
  input \half_fu_152_reg[0]_0 ;
  input ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  input [1:0]Q;
  input \byte_start_fu_156_reg[0] ;
  input [0:0]S_AXIS_TLAST_int_regslice;
  input [0:0]icmp_ln49_fu_353_p2;
  input \bit_idx_fu_144_reg[0] ;
  input [0:0]\phase_fu_136_reg[0]_1 ;
  input [2:0]\sect_idx_fu_140_reg[15] ;
  input [15:0]\phase_fu_136_reg[2]_i_3_0 ;
  input [2:0]ram_reg_bram_0_0;
  input ram_reg_bram_0_1;
  input ap_enable_reg_pp0_iter2;
  input ap_enable_reg_pp0_iter3_reg_0;
  input ap_rst_n;
  input [7:0]DOUTBDOUT;
  input [7:0]\cur_byte_fu_148_reg[7] ;
  input [2:0]\cur_byte_fu_148_reg[7]_0 ;
  input \cur_byte_fu_148_reg[0] ;
  input [0:0]byte_start_load_1_reg_985;
  input \cur_byte_fu_148_reg[0]_0 ;
  input ap_enable_reg_pp0_iter0;
  input M_AXIS_TREADY;
  input [15:0]\phase_fu_136_reg[2]_i_3_1 ;
  input [2:0]\phase_fu_136_reg[2]_0 ;
  input [5:0]\bit_idx_fu_144_reg[0]_0 ;
  input \data_p1_reg[15]_0 ;
  input [0:0]half_load_reg_1004_pp0_iter1_reg;
  input [2:0]\data_p1[15]_i_3_0 ;
  input [7:0]\data_p1[15]_i_3_1 ;
  input [15:0]\cur_byte_fu_148[6]_i_2_0 ;

  wire [2:0]D;
  wire [7:0]DOUTBDOUT;
  wire [0:0]E;
  wire \FSM_sequential_state[0]_i_1__2_n_0 ;
  wire [1:0]M_AXIS_TDATA;
  wire M_AXIS_TREADY;
  wire M_AXIS_TVALID;
  wire [1:0]Q;
  wire [0:0]SR;
  wire [0:0]S_AXIS_TLAST_int_regslice;
  wire ack_in_t_i_1__1_n_0;
  wire ack_in_t_reg_0;
  wire ack_in_t_reg_1;
  wire \ap_CS_fsm_reg[0] ;
  wire \ap_CS_fsm_reg[0]_0 ;
  wire [0:0]\ap_CS_fsm_reg[0]_1 ;
  wire [0:0]\ap_CS_fsm_reg[0]_2 ;
  wire [0:0]\ap_CS_fsm_reg[0]_3 ;
  wire [0:0]\ap_CS_fsm_reg[0]_4 ;
  wire [0:0]\ap_CS_fsm_reg[1] ;
  wire ap_block_pp0_stage0_11001_grp14_in;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter0;
  wire ap_enable_reg_pp0_iter2;
  wire ap_enable_reg_pp0_iter3;
  wire ap_enable_reg_pp0_iter3_reg;
  wire ap_enable_reg_pp0_iter3_reg_0;
  wire [15:15]ap_phi_mux_sample_1_phi_fu_257_p20;
  wire ap_phi_mux_sample_1_phi_fu_257_p201;
  wire ap_phi_reg_pp0_iter1_sample_1_reg_252142_out;
  wire ap_rst_n;
  wire \bit_idx_fu_144[2]_i_4_n_0 ;
  wire \bit_idx_fu_144[2]_i_5_n_0 ;
  wire \bit_idx_fu_144_reg[0] ;
  wire [5:0]\bit_idx_fu_144_reg[0]_0 ;
  wire \bit_idx_fu_144_reg[1] ;
  wire \bit_idx_fu_144_reg[1]_0 ;
  wire \byte_start_fu_156_reg[0] ;
  wire [0:0]byte_start_load_1_reg_985;
  wire [15:0]\cur_byte_fu_148[6]_i_2_0 ;
  wire \cur_byte_fu_148[6]_i_2_n_0 ;
  wire \cur_byte_fu_148[6]_i_3_n_0 ;
  wire \cur_byte_fu_148[6]_i_4_n_0 ;
  wire \cur_byte_fu_148[6]_i_5_n_0 ;
  wire \cur_byte_fu_148[7]_i_3_n_0 ;
  wire \cur_byte_fu_148[7]_i_4_n_0 ;
  wire \cur_byte_fu_148[7]_i_5_n_0 ;
  wire \cur_byte_fu_148[7]_i_6_n_0 ;
  wire \cur_byte_fu_148_reg[0] ;
  wire \cur_byte_fu_148_reg[0]_0 ;
  wire [7:0]\cur_byte_fu_148_reg[7] ;
  wire [2:0]\cur_byte_fu_148_reg[7]_0 ;
  wire \data_p1[14]_i_1_n_0 ;
  wire \data_p1[15]_i_2_n_0 ;
  wire [2:0]\data_p1[15]_i_3_0 ;
  wire [7:0]\data_p1[15]_i_3_1 ;
  wire \data_p1[15]_i_3_n_0 ;
  wire \data_p1[15]_i_4_n_0 ;
  wire \data_p1[15]_i_5_n_0 ;
  wire \data_p1[15]_i_6_n_0 ;
  wire \data_p1[15]_i_7_n_0 ;
  wire \data_p1_reg[15]_0 ;
  wire \data_p2_reg_n_0_[14] ;
  wire \data_p2_reg_n_0_[15] ;
  wire [0:0]\fill_idx_fu_132_reg[13] ;
  wire [0:0]\half_fu_152_reg[0] ;
  wire \half_fu_152_reg[0]_0 ;
  wire [0:0]half_load_reg_1004_pp0_iter1_reg;
  wire [0:0]icmp_ln49_fu_353_p2;
  wire load_p1;
  wire load_p2;
  wire [1:1]next__0;
  wire \osr_idx_fu_160[5]_i_4_n_0 ;
  wire \osr_idx_fu_160[5]_i_5_n_0 ;
  wire \osr_idx_fu_160[5]_i_7_n_0 ;
  wire \osr_idx_fu_160_reg[4] ;
  wire \phase_fu_136[0]_i_2_n_0 ;
  wire \phase_fu_136[0]_i_3_n_0 ;
  wire \phase_fu_136[2]_i_10_n_0 ;
  wire \phase_fu_136[2]_i_11_n_0 ;
  wire \phase_fu_136[2]_i_12_n_0 ;
  wire \phase_fu_136[2]_i_13_n_0 ;
  wire \phase_fu_136[2]_i_14_n_0 ;
  wire \phase_fu_136[2]_i_15_n_0 ;
  wire \phase_fu_136[2]_i_16_n_0 ;
  wire \phase_fu_136[2]_i_17_n_0 ;
  wire \phase_fu_136[2]_i_18_n_0 ;
  wire \phase_fu_136[2]_i_19_n_0 ;
  wire \phase_fu_136[2]_i_20_n_0 ;
  wire \phase_fu_136[2]_i_21_n_0 ;
  wire \phase_fu_136[2]_i_22_n_0 ;
  wire \phase_fu_136[2]_i_23_n_0 ;
  wire \phase_fu_136[2]_i_24_n_0 ;
  wire \phase_fu_136[2]_i_25_n_0 ;
  wire \phase_fu_136[2]_i_26_n_0 ;
  wire \phase_fu_136[2]_i_27_n_0 ;
  wire \phase_fu_136[2]_i_4_n_0 ;
  wire \phase_fu_136[2]_i_5_n_0 ;
  wire \phase_fu_136[2]_i_6_n_0 ;
  wire \phase_fu_136[2]_i_7_n_0 ;
  wire \phase_fu_136[2]_i_8_n_0 ;
  wire \phase_fu_136[2]_i_9_n_0 ;
  wire \phase_fu_136_reg[0] ;
  wire \phase_fu_136_reg[0]_0 ;
  wire [0:0]\phase_fu_136_reg[0]_1 ;
  wire [0:0]\phase_fu_136_reg[2] ;
  wire [2:0]\phase_fu_136_reg[2]_0 ;
  wire [15:0]\phase_fu_136_reg[2]_i_3_0 ;
  wire [15:0]\phase_fu_136_reg[2]_i_3_1 ;
  wire \phase_fu_136_reg[2]_i_3_n_0 ;
  wire \phase_fu_136_reg[2]_i_3_n_1 ;
  wire \phase_fu_136_reg[2]_i_3_n_2 ;
  wire \phase_fu_136_reg[2]_i_3_n_3 ;
  wire \phase_fu_136_reg[2]_i_3_n_4 ;
  wire \phase_fu_136_reg[2]_i_3_n_5 ;
  wire \phase_fu_136_reg[2]_i_3_n_6 ;
  wire \phase_fu_136_reg[2]_i_3_n_7 ;
  wire pkt_buf_ce0_local;
  wire [7:0]ram_reg_bram_0;
  wire [2:0]ram_reg_bram_0_0;
  wire ram_reg_bram_0_1;
  wire \sect_idx_fu_140_reg[10] ;
  wire [2:0]\sect_idx_fu_140_reg[15] ;
  wire \sect_idx_fu_140_reg[4] ;
  wire \sect_idx_fu_140_reg[6] ;
  wire [1:1]state;
  wire \state[0]_i_1__0_n_0 ;
  wire \state[1]_i_1__0_n_0 ;
  wire [1:0]state__0;
  wire [7:0]\NLW_phase_fu_136_reg[2]_i_3_O_UNCONNECTED ;

  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hFF2AFFFF)) 
    \FSM_sequential_state[0]_i_1__2 
       (.I0(state__0[0]),
        .I1(ack_in_t_reg_0),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(M_AXIS_TREADY),
        .I4(state__0[1]),
        .O(\FSM_sequential_state[0]_i_1__2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hF222AAAA)) 
    \FSM_sequential_state[1]_i_1__2 
       (.I0(state__0[1]),
        .I1(M_AXIS_TREADY),
        .I2(ack_in_t_reg_0),
        .I3(ap_enable_reg_pp0_iter2),
        .I4(state__0[0]),
        .O(next__0));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\FSM_sequential_state[0]_i_1__2_n_0 ),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0),
        .Q(state__0[1]),
        .R(SR));
  LUT1 #(
    .INIT(2'h1)) 
    ack_in_t_i_1
       (.I0(ap_rst_n),
        .O(SR));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hAFFA2AFA)) 
    ack_in_t_i_1__1
       (.I0(ack_in_t_reg_0),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(M_AXIS_TREADY),
        .O(ack_in_t_i_1__1_n_0));
  FDRE #(
    .INIT(1'b0)) 
    ack_in_t_reg
       (.C(ap_clk),
        .CE(1'b1),
        .D(ack_in_t_i_1__1_n_0),
        .Q(ack_in_t_reg_0),
        .R(SR));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h0A08FFFF)) 
    ap_enable_reg_pp0_iter1_i_1
       (.I0(Q[0]),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(ack_in_t_reg_0),
        .I3(ap_enable_reg_pp0_iter3_reg_0),
        .I4(ap_rst_n),
        .O(ap_enable_reg_pp0_iter3));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hCD)) 
    ap_enable_reg_pp0_iter1_i_2
       (.I0(ap_enable_reg_pp0_iter3_reg_0),
        .I1(ack_in_t_reg_0),
        .I2(ap_enable_reg_pp0_iter2),
        .O(ap_block_pp0_stage0_11001_grp14_in));
  LUT6 #(
    .INIT(64'hFFFFFFFBFF00FFFB)) 
    \bit_idx_fu_144[2]_i_1 
       (.I0(Q[0]),
        .I1(\bit_idx_fu_144[2]_i_4_n_0 ),
        .I2(\bit_idx_fu_144[2]_i_5_n_0 ),
        .I3(\phase_fu_136_reg[0] ),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I5(S_AXIS_TLAST_int_regslice),
        .O(\ap_CS_fsm_reg[0]_1 ));
  LUT6 #(
    .INIT(64'h0004000000000000)) 
    \bit_idx_fu_144[2]_i_2 
       (.I0(icmp_ln49_fu_353_p2),
        .I1(pkt_buf_ce0_local),
        .I2(\osr_idx_fu_160_reg[4] ),
        .I3(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I4(\bit_idx_fu_144_reg[1] ),
        .I5(\bit_idx_fu_144_reg[0] ),
        .O(E));
  LUT6 #(
    .INIT(64'hFFFFFEFFFFFFFFFF)) 
    \bit_idx_fu_144[2]_i_4 
       (.I0(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I1(\bit_idx_fu_144_reg[1]_0 ),
        .I2(\sect_idx_fu_140_reg[15] [2]),
        .I3(\sect_idx_fu_140_reg[15] [0]),
        .I4(\sect_idx_fu_140_reg[15] [1]),
        .I5(pkt_buf_ce0_local),
        .O(\bit_idx_fu_144[2]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00320000)) 
    \bit_idx_fu_144[2]_i_5 
       (.I0(\sect_idx_fu_140_reg[15] [2]),
        .I1(\bit_idx_fu_144_reg[1]_0 ),
        .I2(\sect_idx_fu_140_reg[15] [1]),
        .I3(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I4(pkt_buf_ce0_local),
        .O(\bit_idx_fu_144[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFBFFFFFFF)) 
    \bit_idx_fu_144[2]_i_6 
       (.I0(\bit_idx_fu_144_reg[0]_0 [4]),
        .I1(\bit_idx_fu_144_reg[0]_0 [2]),
        .I2(\bit_idx_fu_144_reg[0]_0 [0]),
        .I3(\bit_idx_fu_144_reg[0]_0 [1]),
        .I4(\bit_idx_fu_144_reg[0]_0 [3]),
        .I5(\bit_idx_fu_144_reg[0]_0 [5]),
        .O(\osr_idx_fu_160_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT3 #(
    .INIT(8'h7F)) 
    \bit_idx_fu_144[2]_i_7 
       (.I0(\phase_fu_136_reg[2]_0 [1]),
        .I1(\phase_fu_136_reg[2]_0 [0]),
        .I2(\phase_fu_136_reg[2]_0 [2]),
        .O(\bit_idx_fu_144_reg[1] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFF5545)) 
    \byte_start_fu_156[0]_i_1 
       (.I0(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I1(Q[0]),
        .I2(\bit_idx_fu_144[2]_i_4_n_0 ),
        .I3(\bit_idx_fu_144[2]_i_5_n_0 ),
        .I4(\phase_fu_136_reg[0] ),
        .I5(\byte_start_fu_156_reg[0] ),
        .O(\ap_CS_fsm_reg[0]_0 ));
  LUT4 #(
    .INIT(16'hA0A2)) 
    \cur_byte_3_reg_989[7]_i_1 
       (.I0(Q[1]),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(ack_in_t_reg_0),
        .I3(ap_enable_reg_pp0_iter3_reg_0),
        .O(\ap_CS_fsm_reg[1] ));
  LUT5 #(
    .INIT(32'hFFAE0C0C)) 
    \cur_byte_fu_148[0]_i_1 
       (.I0(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I1(DOUTBDOUT[0]),
        .I2(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I3(\cur_byte_fu_148_reg[7] [0]),
        .I4(\cur_byte_fu_148[7]_i_5_n_0 ),
        .O(ram_reg_bram_0[0]));
  LUT5 #(
    .INIT(32'hFFAB0303)) 
    \cur_byte_fu_148[1]_i_1 
       (.I0(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I1(DOUTBDOUT[1]),
        .I2(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I3(\cur_byte_fu_148_reg[7] [1]),
        .I4(\cur_byte_fu_148[7]_i_5_n_0 ),
        .O(ram_reg_bram_0[1]));
  LUT6 #(
    .INIT(64'hF222F222FF222222)) 
    \cur_byte_fu_148[2]_i_1 
       (.I0(DOUTBDOUT[2]),
        .I1(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I2(\cur_byte_fu_148[6]_i_2_n_0 ),
        .I3(\cur_byte_fu_148[7]_i_5_n_0 ),
        .I4(\cur_byte_fu_148_reg[7] [2]),
        .I5(\cur_byte_fu_148[7]_i_3_n_0 ),
        .O(ram_reg_bram_0[2]));
  LUT6 #(
    .INIT(64'hF111F111FF111111)) 
    \cur_byte_fu_148[3]_i_1 
       (.I0(DOUTBDOUT[3]),
        .I1(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I2(\cur_byte_fu_148[6]_i_2_n_0 ),
        .I3(\cur_byte_fu_148[7]_i_5_n_0 ),
        .I4(\cur_byte_fu_148_reg[7] [3]),
        .I5(\cur_byte_fu_148[7]_i_3_n_0 ),
        .O(ram_reg_bram_0[3]));
  LUT6 #(
    .INIT(64'h22FFF2F222222222)) 
    \cur_byte_fu_148[4]_i_1 
       (.I0(DOUTBDOUT[4]),
        .I1(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I2(\cur_byte_fu_148_reg[7] [4]),
        .I3(\cur_byte_fu_148[6]_i_2_n_0 ),
        .I4(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I5(\cur_byte_fu_148[7]_i_5_n_0 ),
        .O(ram_reg_bram_0[4]));
  LUT5 #(
    .INIT(32'h08FF0808)) 
    \cur_byte_fu_148[5]_i_1 
       (.I0(\cur_byte_fu_148[7]_i_5_n_0 ),
        .I1(\cur_byte_fu_148_reg[7] [5]),
        .I2(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I3(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I4(DOUTBDOUT[5]),
        .O(ram_reg_bram_0[5]));
  LUT6 #(
    .INIT(64'h11FFF1F111111111)) 
    \cur_byte_fu_148[6]_i_1 
       (.I0(DOUTBDOUT[6]),
        .I1(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I2(\cur_byte_fu_148_reg[7] [6]),
        .I3(\cur_byte_fu_148[6]_i_2_n_0 ),
        .I4(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I5(\cur_byte_fu_148[7]_i_5_n_0 ),
        .O(ram_reg_bram_0[6]));
  LUT6 #(
    .INIT(64'h0000000200000000)) 
    \cur_byte_fu_148[6]_i_2 
       (.I0(\cur_byte_fu_148[6]_i_3_n_0 ),
        .I1(\cur_byte_fu_148[6]_i_2_0 [1]),
        .I2(\cur_byte_fu_148[6]_i_2_0 [0]),
        .I3(\cur_byte_fu_148[6]_i_2_0 [3]),
        .I4(\cur_byte_fu_148[6]_i_2_0 [2]),
        .I5(\cur_byte_fu_148[6]_i_4_n_0 ),
        .O(\cur_byte_fu_148[6]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \cur_byte_fu_148[6]_i_3 
       (.I0(\cur_byte_fu_148[6]_i_2_0 [7]),
        .I1(\cur_byte_fu_148[6]_i_2_0 [6]),
        .I2(\cur_byte_fu_148[6]_i_2_0 [5]),
        .I3(\cur_byte_fu_148[6]_i_2_0 [4]),
        .O(\cur_byte_fu_148[6]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00010000)) 
    \cur_byte_fu_148[6]_i_4 
       (.I0(\cur_byte_fu_148[6]_i_2_0 [12]),
        .I1(\cur_byte_fu_148[6]_i_2_0 [13]),
        .I2(\cur_byte_fu_148[6]_i_2_0 [14]),
        .I3(\cur_byte_fu_148[6]_i_2_0 [15]),
        .I4(\cur_byte_fu_148[6]_i_5_n_0 ),
        .O(\cur_byte_fu_148[6]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h0001)) 
    \cur_byte_fu_148[6]_i_5 
       (.I0(\cur_byte_fu_148[6]_i_2_0 [11]),
        .I1(\cur_byte_fu_148[6]_i_2_0 [10]),
        .I2(\cur_byte_fu_148[6]_i_2_0 [9]),
        .I3(\cur_byte_fu_148[6]_i_2_0 [8]),
        .O(\cur_byte_fu_148[6]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hAABAAAAA)) 
    \cur_byte_fu_148[7]_i_1 
       (.I0(Q[0]),
        .I1(\cur_byte_fu_148_reg[0] ),
        .I2(byte_start_load_1_reg_985),
        .I3(ap_enable_reg_pp0_iter3_reg),
        .I4(\cur_byte_fu_148_reg[0]_0 ),
        .O(\ap_CS_fsm_reg[0]_4 ));
  LUT5 #(
    .INIT(32'hFFAB0303)) 
    \cur_byte_fu_148[7]_i_2 
       (.I0(\cur_byte_fu_148[7]_i_3_n_0 ),
        .I1(DOUTBDOUT[7]),
        .I2(\cur_byte_fu_148[7]_i_4_n_0 ),
        .I3(\cur_byte_fu_148_reg[7] [7]),
        .I4(\cur_byte_fu_148[7]_i_5_n_0 ),
        .O(ram_reg_bram_0[7]));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h0004)) 
    \cur_byte_fu_148[7]_i_3 
       (.I0(\cur_byte_fu_148_reg[7]_0 [0]),
        .I1(\cur_byte_fu_148_reg[7]_0 [1]),
        .I2(\cur_byte_fu_148_reg[7]_0 [2]),
        .I3(\cur_byte_fu_148[7]_i_6_n_0 ),
        .O(\cur_byte_fu_148[7]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'hAFAE)) 
    \cur_byte_fu_148[7]_i_4 
       (.I0(\cur_byte_fu_148[7]_i_6_n_0 ),
        .I1(\cur_byte_fu_148_reg[7]_0 [0]),
        .I2(\cur_byte_fu_148_reg[7]_0 [2]),
        .I3(\cur_byte_fu_148_reg[7]_0 [1]),
        .O(\cur_byte_fu_148[7]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h00F2)) 
    \cur_byte_fu_148[7]_i_5 
       (.I0(\cur_byte_fu_148_reg[7]_0 [1]),
        .I1(\cur_byte_fu_148_reg[7]_0 [2]),
        .I2(\cur_byte_fu_148[7]_i_6_n_0 ),
        .I3(Q[0]),
        .O(\cur_byte_fu_148[7]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFFDF)) 
    \cur_byte_fu_148[7]_i_6 
       (.I0(\cur_byte_fu_148_reg[0]_0 ),
        .I1(ap_enable_reg_pp0_iter3_reg),
        .I2(byte_start_load_1_reg_985),
        .I3(\cur_byte_fu_148_reg[0] ),
        .O(\cur_byte_fu_148[7]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h7545)) 
    \data_p1[14]_i_1 
       (.I0(\data_p1_reg[15]_0 ),
        .I1(state__0[0]),
        .I2(state__0[1]),
        .I3(\data_p2_reg_n_0_[14] ),
        .O(\data_p1[14]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'hD5008080)) 
    \data_p1[15]_i_1 
       (.I0(state__0[0]),
        .I1(ack_in_t_reg_0),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(M_AXIS_TREADY),
        .I4(state__0[1]),
        .O(load_p1));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'h2F222022)) 
    \data_p1[15]_i_2 
       (.I0(\data_p1[15]_i_3_n_0 ),
        .I1(\data_p1_reg[15]_0 ),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(\data_p2_reg_n_0_[15] ),
        .O(\data_p1[15]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'hAAAAAAA9)) 
    \data_p1[15]_i_3 
       (.I0(half_load_reg_1004_pp0_iter1_reg),
        .I1(\data_p1[15]_i_4_n_0 ),
        .I2(\data_p1[15]_i_5_n_0 ),
        .I3(\data_p1[15]_i_6_n_0 ),
        .I4(\data_p1[15]_i_7_n_0 ),
        .O(\data_p1[15]_i_3_n_0 ));
  LUT5 #(
    .INIT(32'h00044404)) 
    \data_p1[15]_i_4 
       (.I0(\data_p1[15]_i_3_0 [2]),
        .I1(\data_p1[15]_i_3_0 [1]),
        .I2(\data_p1[15]_i_3_1 [5]),
        .I3(\data_p1[15]_i_3_0 [0]),
        .I4(\data_p1[15]_i_3_1 [4]),
        .O(\data_p1[15]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00011101)) 
    \data_p1[15]_i_5 
       (.I0(\data_p1[15]_i_3_0 [2]),
        .I1(\data_p1[15]_i_3_0 [1]),
        .I2(\data_p1[15]_i_3_1 [7]),
        .I3(\data_p1[15]_i_3_0 [0]),
        .I4(\data_p1[15]_i_3_1 [6]),
        .O(\data_p1[15]_i_5_n_0 ));
  LUT5 #(
    .INIT(32'h00088808)) 
    \data_p1[15]_i_6 
       (.I0(\data_p1[15]_i_3_0 [2]),
        .I1(\data_p1[15]_i_3_0 [1]),
        .I2(\data_p1[15]_i_3_1 [1]),
        .I3(\data_p1[15]_i_3_0 [0]),
        .I4(\data_p1[15]_i_3_1 [0]),
        .O(\data_p1[15]_i_6_n_0 ));
  LUT5 #(
    .INIT(32'h00044404)) 
    \data_p1[15]_i_7 
       (.I0(\data_p1[15]_i_3_0 [1]),
        .I1(\data_p1[15]_i_3_0 [2]),
        .I2(\data_p1[15]_i_3_1 [3]),
        .I3(\data_p1[15]_i_3_0 [0]),
        .I4(\data_p1[15]_i_3_1 [2]),
        .O(\data_p1[15]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \data_p1[1]_i_2 
       (.I0(ack_in_t_reg_0),
        .I1(ap_enable_reg_pp0_iter2),
        .O(ack_in_t_reg_1));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[14] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[14]_i_1_n_0 ),
        .Q(M_AXIS_TDATA[0]),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[15] 
       (.C(ap_clk),
        .CE(load_p1),
        .D(\data_p1[15]_i_2_n_0 ),
        .Q(M_AXIS_TDATA[1]),
        .R(1'b0));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \data_p2[14]_i_1 
       (.I0(\data_p1_reg[15]_0 ),
        .O(ap_phi_mux_sample_1_phi_fu_257_p201));
  LUT2 #(
    .INIT(4'h8)) 
    \data_p2[15]_i_1 
       (.I0(ap_enable_reg_pp0_iter2),
        .I1(ack_in_t_reg_0),
        .O(load_p2));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h2)) 
    \data_p2[15]_i_2 
       (.I0(\data_p1[15]_i_3_n_0 ),
        .I1(\data_p1_reg[15]_0 ),
        .O(ap_phi_mux_sample_1_phi_fu_257_p20));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[14] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(ap_phi_mux_sample_1_phi_fu_257_p201),
        .Q(\data_p2_reg_n_0_[14] ),
        .R(1'b0));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[15] 
       (.C(ap_clk),
        .CE(load_p2),
        .D(ap_phi_mux_sample_1_phi_fu_257_p20),
        .Q(\data_p2_reg_n_0_[15] ),
        .R(1'b0));
  LUT6 #(
    .INIT(64'h0000000088888A88)) 
    \half_fu_152[0]_i_1 
       (.I0(\half_fu_152_reg[0]_0 ),
        .I1(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I2(Q[0]),
        .I3(\bit_idx_fu_144[2]_i_4_n_0 ),
        .I4(\bit_idx_fu_144[2]_i_5_n_0 ),
        .I5(\phase_fu_136_reg[0] ),
        .O(\ap_CS_fsm_reg[0] ));
  LUT6 #(
    .INIT(64'hFFFFFFFFEEEEFFFE)) 
    \osr_idx_fu_160[5]_i_1 
       (.I0(\osr_idx_fu_160[5]_i_4_n_0 ),
        .I1(\phase_fu_136_reg[0] ),
        .I2(\bit_idx_fu_144[2]_i_5_n_0 ),
        .I3(\osr_idx_fu_160[5]_i_5_n_0 ),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I5(E),
        .O(\half_fu_152_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'h88888880)) 
    \osr_idx_fu_160[5]_i_2 
       (.I0(\osr_idx_fu_160_reg[4] ),
        .I1(pkt_buf_ce0_local),
        .I2(\sect_idx_fu_140_reg[15] [2]),
        .I3(\sect_idx_fu_140_reg[15] [1]),
        .I4(\sect_idx_fu_140_reg[15] [0]),
        .O(\phase_fu_136_reg[2] ));
  LUT5 #(
    .INIT(32'hFFFF0004)) 
    \osr_idx_fu_160[5]_i_4 
       (.I0(\osr_idx_fu_160_reg[4] ),
        .I1(pkt_buf_ce0_local),
        .I2(icmp_ln49_fu_353_p2),
        .I3(\bit_idx_fu_144_reg[0] ),
        .I4(\phase_fu_136_reg[0]_1 ),
        .O(\osr_idx_fu_160[5]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAAAAAAAAAABAA)) 
    \osr_idx_fu_160[5]_i_5 
       (.I0(Q[0]),
        .I1(\phase_fu_136_reg[0]_0 ),
        .I2(\osr_idx_fu_160[5]_i_7_n_0 ),
        .I3(\sect_idx_fu_140_reg[15] [0]),
        .I4(\sect_idx_fu_140_reg[15] [1]),
        .I5(\phase_fu_136_reg[2]_i_3_n_0 ),
        .O(\osr_idx_fu_160[5]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h01FF)) 
    \osr_idx_fu_160[5]_i_6 
       (.I0(\sect_idx_fu_140_reg[15] [0]),
        .I1(\sect_idx_fu_140_reg[15] [1]),
        .I2(\sect_idx_fu_140_reg[15] [2]),
        .I3(pkt_buf_ce0_local),
        .O(\phase_fu_136_reg[0]_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFDFFFFFFF)) 
    \osr_idx_fu_160[5]_i_7 
       (.I0(\bit_idx_fu_144_reg[0] ),
        .I1(\osr_idx_fu_160_reg[4] ),
        .I2(\phase_fu_136_reg[2]_0 [2]),
        .I3(\phase_fu_136_reg[2]_0 [0]),
        .I4(\phase_fu_136_reg[2]_0 [1]),
        .I5(\sect_idx_fu_140_reg[15] [2]),
        .O(\osr_idx_fu_160[5]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF00100000)) 
    \phase_fu_136[0]_i_1 
       (.I0(\phase_fu_136[0]_i_2_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I2(pkt_buf_ce0_local),
        .I3(\sect_idx_fu_140_reg[15] [0]),
        .I4(\phase_fu_136[0]_i_3_n_0 ),
        .I5(\phase_fu_136_reg[0]_1 ),
        .O(D[0]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \phase_fu_136[0]_i_2 
       (.I0(\sect_idx_fu_140_reg[15] [2]),
        .I1(\bit_idx_fu_144_reg[1]_0 ),
        .I2(\sect_idx_fu_140_reg[15] [1]),
        .O(\phase_fu_136[0]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h000E00FF)) 
    \phase_fu_136[0]_i_3 
       (.I0(\phase_fu_136[2]_i_4_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I2(icmp_ln49_fu_353_p2),
        .I3(Q[0]),
        .I4(pkt_buf_ce0_local),
        .O(\phase_fu_136[0]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h020A020A020A0202)) 
    \phase_fu_136[1]_i_1 
       (.I0(\phase_fu_136[2]_i_5_n_0 ),
        .I1(pkt_buf_ce0_local),
        .I2(Q[0]),
        .I3(icmp_ln49_fu_353_p2),
        .I4(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I5(\phase_fu_136[2]_i_4_n_0 ),
        .O(D[1]));
  LUT5 #(
    .INIT(32'hFFFFF8FF)) 
    \phase_fu_136[2]_i_1 
       (.I0(pkt_buf_ce0_local),
        .I1(icmp_ln49_fu_353_p2),
        .I2(Q[0]),
        .I3(\bit_idx_fu_144[2]_i_4_n_0 ),
        .I4(\bit_idx_fu_144[2]_i_5_n_0 ),
        .O(\ap_CS_fsm_reg[0]_3 ));
  LUT6 #(
    .INIT(64'h0332230300200200)) 
    \phase_fu_136[2]_i_10 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [6]),
        .I1(\phase_fu_136[2]_i_4_n_0 ),
        .I2(\phase_fu_136_reg[2]_i_3_0 [7]),
        .I3(\sect_idx_fu_140_reg[4] ),
        .I4(\phase_fu_136_reg[2]_i_3_0 [6]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [7]),
        .O(\phase_fu_136[2]_i_10_n_0 ));
  LUT6 #(
    .INIT(64'h000000003EB30820)) 
    \phase_fu_136[2]_i_11 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [4]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [5]),
        .I2(\phase_fu_136[2]_i_24_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [4]),
        .I4(\phase_fu_136_reg[2]_i_3_1 [5]),
        .I5(\phase_fu_136[2]_i_4_n_0 ),
        .O(\phase_fu_136[2]_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h40000111C1117FFF)) 
    \phase_fu_136[2]_i_12 
       (.I0(\phase_fu_136[2]_i_25_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_0 [2]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I3(\phase_fu_136_reg[2]_i_3_0 [1]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [3]),
        .I5(\phase_fu_136[2]_i_26_n_0 ),
        .O(\phase_fu_136[2]_i_12_n_0 ));
  LUT6 #(
    .INIT(64'h32FF0000202230FF)) 
    \phase_fu_136[2]_i_13 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [0]),
        .I1(\phase_fu_136[2]_i_4_n_0 ),
        .I2(\phase_fu_136_reg[2]_i_3_1 [1]),
        .I3(\phase_fu_136[0]_i_2_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I5(\phase_fu_136_reg[2]_i_3_0 [1]),
        .O(\phase_fu_136[2]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'hC0032940C0034029)) 
    \phase_fu_136[2]_i_14 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [14]),
        .I1(\phase_fu_136[2]_i_22_n_0 ),
        .I2(\phase_fu_136_reg[2]_i_3_0 [14]),
        .I3(\phase_fu_136_reg[2]_i_3_0 [15]),
        .I4(\phase_fu_136[2]_i_4_n_0 ),
        .I5(\phase_fu_136_reg[2]_i_3_1 [15]),
        .O(\phase_fu_136[2]_i_14_n_0 ));
  LUT6 #(
    .INIT(64'h4290420942244242)) 
    \phase_fu_136[2]_i_15 
       (.I0(\sect_idx_fu_140_reg[10] ),
        .I1(\phase_fu_136_reg[2]_i_3_0 [12]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [13]),
        .I3(\phase_fu_136[2]_i_4_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_1 [13]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [12]),
        .O(\phase_fu_136[2]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h4A1401A00B0040B4)) 
    \phase_fu_136[2]_i_16 
       (.I0(\phase_fu_136[2]_i_4_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_1 [10]),
        .I2(\phase_fu_136[2]_i_23_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [10]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [11]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [11]),
        .O(\phase_fu_136[2]_i_16_n_0 ));
  LUT6 #(
    .INIT(64'h0802F10404F10802)) 
    \phase_fu_136[2]_i_17 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [8]),
        .I1(\phase_fu_136_reg[2]_i_3_1 [9]),
        .I2(\phase_fu_136[2]_i_4_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [9]),
        .I4(\sect_idx_fu_140_reg[6] ),
        .I5(\phase_fu_136_reg[2]_i_3_0 [8]),
        .O(\phase_fu_136[2]_i_17_n_0 ));
  LUT6 #(
    .INIT(64'h20C11C2002D00D02)) 
    \phase_fu_136[2]_i_18 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [6]),
        .I1(\phase_fu_136[2]_i_4_n_0 ),
        .I2(\phase_fu_136_reg[2]_i_3_0 [7]),
        .I3(\sect_idx_fu_140_reg[4] ),
        .I4(\phase_fu_136_reg[2]_i_3_0 [6]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [7]),
        .O(\phase_fu_136[2]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h40A41A0104B00B40)) 
    \phase_fu_136[2]_i_19 
       (.I0(\phase_fu_136[2]_i_4_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_1 [5]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [4]),
        .I3(\phase_fu_136[2]_i_24_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_0 [5]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [4]),
        .O(\phase_fu_136[2]_i_19_n_0 ));
  LUT6 #(
    .INIT(64'h0000000013131311)) 
    \phase_fu_136[2]_i_2 
       (.I0(pkt_buf_ce0_local),
        .I1(Q[0]),
        .I2(icmp_ln49_fu_353_p2),
        .I3(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I4(\phase_fu_136[2]_i_4_n_0 ),
        .I5(\phase_fu_136[2]_i_5_n_0 ),
        .O(D[2]));
  LUT6 #(
    .INIT(64'h9000066606666000)) 
    \phase_fu_136[2]_i_20 
       (.I0(\phase_fu_136[2]_i_26_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_0 [3]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [1]),
        .I3(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [2]),
        .I5(\phase_fu_136[2]_i_25_n_0 ),
        .O(\phase_fu_136[2]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hCD00202210DD0200)) 
    \phase_fu_136[2]_i_21 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [0]),
        .I1(\phase_fu_136[2]_i_4_n_0 ),
        .I2(\phase_fu_136_reg[2]_i_3_1 [1]),
        .I3(\phase_fu_136[0]_i_2_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I5(\phase_fu_136_reg[2]_i_3_0 [1]),
        .O(\phase_fu_136[2]_i_21_n_0 ));
  LUT4 #(
    .INIT(16'h0800)) 
    \phase_fu_136[2]_i_22 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [13]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [12]),
        .I2(\phase_fu_136[2]_i_27_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [11]),
        .O(\phase_fu_136[2]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \phase_fu_136[2]_i_23 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [8]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [6]),
        .I2(\sect_idx_fu_140_reg[4] ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [7]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [9]),
        .O(\phase_fu_136[2]_i_23_n_0 ));
  LUT4 #(
    .INIT(16'h7FFF)) 
    \phase_fu_136[2]_i_24 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [2]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [1]),
        .I3(\phase_fu_136_reg[2]_i_3_0 [3]),
        .O(\phase_fu_136[2]_i_24_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \phase_fu_136[2]_i_25 
       (.I0(\phase_fu_136[2]_i_4_n_0 ),
        .I1(\phase_fu_136_reg[2]_i_3_1 [2]),
        .O(\phase_fu_136[2]_i_25_n_0 ));
  LUT4 #(
    .INIT(16'h1310)) 
    \phase_fu_136[2]_i_26 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [3]),
        .I1(\bit_idx_fu_144_reg[1]_0 ),
        .I2(\sect_idx_fu_140_reg[15] [2]),
        .I3(\sect_idx_fu_140_reg[15] [1]),
        .O(\phase_fu_136[2]_i_26_n_0 ));
  LUT6 #(
    .INIT(64'hF7FFFFFFFFFFFFFF)) 
    \phase_fu_136[2]_i_27 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [9]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [7]),
        .I2(\sect_idx_fu_140_reg[4] ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [6]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [8]),
        .I5(\phase_fu_136_reg[2]_i_3_0 [10]),
        .O(\phase_fu_136[2]_i_27_n_0 ));
  LUT6 #(
    .INIT(64'hDFFFFFFFFFFFFFFF)) 
    \phase_fu_136[2]_i_4 
       (.I0(\bit_idx_fu_144_reg[0] ),
        .I1(\osr_idx_fu_160_reg[4] ),
        .I2(\phase_fu_136_reg[2]_0 [2]),
        .I3(\phase_fu_136_reg[2]_0 [0]),
        .I4(\phase_fu_136_reg[2]_0 [1]),
        .I5(\sect_idx_fu_140_reg[15] [2]),
        .O(\phase_fu_136[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000028)) 
    \phase_fu_136[2]_i_5 
       (.I0(pkt_buf_ce0_local),
        .I1(\sect_idx_fu_140_reg[15] [1]),
        .I2(\sect_idx_fu_140_reg[15] [0]),
        .I3(\sect_idx_fu_140_reg[15] [2]),
        .I4(\bit_idx_fu_144_reg[1]_0 ),
        .I5(\phase_fu_136_reg[2]_i_3_n_0 ),
        .O(\phase_fu_136[2]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'h0E08000C000C080E)) 
    \phase_fu_136[2]_i_6 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [14]),
        .I1(\phase_fu_136_reg[2]_i_3_1 [15]),
        .I2(\phase_fu_136[2]_i_4_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [15]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [14]),
        .I5(\phase_fu_136[2]_i_22_n_0 ),
        .O(\phase_fu_136[2]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h006F0042004B0000)) 
    \phase_fu_136[2]_i_7 
       (.I0(\sect_idx_fu_140_reg[10] ),
        .I1(\phase_fu_136_reg[2]_i_3_0 [12]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [13]),
        .I3(\phase_fu_136[2]_i_4_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_1 [13]),
        .I5(\phase_fu_136_reg[2]_i_3_1 [12]),
        .O(\phase_fu_136[2]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h000000002BE22282)) 
    \phase_fu_136[2]_i_8 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [11]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [11]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [10]),
        .I3(\phase_fu_136[2]_i_23_n_0 ),
        .I4(\phase_fu_136_reg[2]_i_3_1 [10]),
        .I5(\phase_fu_136[2]_i_4_n_0 ),
        .O(\phase_fu_136[2]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h000C0E08080E000C)) 
    \phase_fu_136[2]_i_9 
       (.I0(\phase_fu_136_reg[2]_i_3_1 [8]),
        .I1(\phase_fu_136_reg[2]_i_3_1 [9]),
        .I2(\phase_fu_136[2]_i_4_n_0 ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [9]),
        .I4(\sect_idx_fu_140_reg[6] ),
        .I5(\phase_fu_136_reg[2]_i_3_0 [8]),
        .O(\phase_fu_136[2]_i_9_n_0 ));
  (* COMPARATOR_THRESHOLD = "11" *) 
  CARRY8 \phase_fu_136_reg[2]_i_3 
       (.CI(1'b0),
        .CI_TOP(1'b0),
        .CO({\phase_fu_136_reg[2]_i_3_n_0 ,\phase_fu_136_reg[2]_i_3_n_1 ,\phase_fu_136_reg[2]_i_3_n_2 ,\phase_fu_136_reg[2]_i_3_n_3 ,\phase_fu_136_reg[2]_i_3_n_4 ,\phase_fu_136_reg[2]_i_3_n_5 ,\phase_fu_136_reg[2]_i_3_n_6 ,\phase_fu_136_reg[2]_i_3_n_7 }),
        .DI({\phase_fu_136[2]_i_6_n_0 ,\phase_fu_136[2]_i_7_n_0 ,\phase_fu_136[2]_i_8_n_0 ,\phase_fu_136[2]_i_9_n_0 ,\phase_fu_136[2]_i_10_n_0 ,\phase_fu_136[2]_i_11_n_0 ,\phase_fu_136[2]_i_12_n_0 ,\phase_fu_136[2]_i_13_n_0 }),
        .O(\NLW_phase_fu_136_reg[2]_i_3_O_UNCONNECTED [7:0]),
        .S({\phase_fu_136[2]_i_14_n_0 ,\phase_fu_136[2]_i_15_n_0 ,\phase_fu_136[2]_i_16_n_0 ,\phase_fu_136[2]_i_17_n_0 ,\phase_fu_136[2]_i_18_n_0 ,\phase_fu_136[2]_i_19_n_0 ,\phase_fu_136[2]_i_20_n_0 ,\phase_fu_136[2]_i_21_n_0 }));
  LUT6 #(
    .INIT(64'h0000000400000000)) 
    ram_reg_bram_0_i_1
       (.I0(ap_enable_reg_pp0_iter3_reg),
        .I1(icmp_ln49_fu_353_p2),
        .I2(ram_reg_bram_0_0[2]),
        .I3(ram_reg_bram_0_0[1]),
        .I4(ram_reg_bram_0_0[0]),
        .I5(ram_reg_bram_0_1),
        .O(\fill_idx_fu_132_reg[13] ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'h88008808)) 
    ram_reg_bram_0_i_2
       (.I0(ap_enable_reg_pp0_iter0),
        .I1(Q[1]),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(ack_in_t_reg_0),
        .I4(ap_enable_reg_pp0_iter3_reg_0),
        .O(pkt_buf_ce0_local));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h32FF)) 
    ram_reg_bram_0_i_3
       (.I0(ap_enable_reg_pp0_iter3_reg_0),
        .I1(ack_in_t_reg_0),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(Q[1]),
        .O(ap_enable_reg_pp0_iter3_reg));
  LUT6 #(
    .INIT(64'h7FFFFFFFFFFFFFFF)) 
    \sect_idx_fu_140[10]_i_2 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [4]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [2]),
        .I2(\phase_fu_136_reg[2]_i_3_0 [0]),
        .I3(\phase_fu_136_reg[2]_i_3_0 [1]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [3]),
        .I5(\phase_fu_136_reg[2]_i_3_0 [5]),
        .O(\sect_idx_fu_140_reg[4] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hDF)) 
    \sect_idx_fu_140[11]_i_2 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [6]),
        .I1(\sect_idx_fu_140_reg[4] ),
        .I2(\phase_fu_136_reg[2]_i_3_0 [7]),
        .O(\sect_idx_fu_140_reg[6] ));
  LUT6 #(
    .INIT(64'hFFFF554500005545)) 
    \sect_idx_fu_140[15]_i_1 
       (.I0(\phase_fu_136_reg[0] ),
        .I1(Q[0]),
        .I2(\bit_idx_fu_144[2]_i_4_n_0 ),
        .I3(\bit_idx_fu_144[2]_i_5_n_0 ),
        .I4(ap_phi_reg_pp0_iter1_sample_1_reg_252142_out),
        .I5(S_AXIS_TLAST_int_regslice),
        .O(\ap_CS_fsm_reg[0]_2 ));
  LUT6 #(
    .INIT(64'h00000000FE000000)) 
    \sect_idx_fu_140[15]_i_2 
       (.I0(\sect_idx_fu_140_reg[15] [0]),
        .I1(\sect_idx_fu_140_reg[15] [1]),
        .I2(\sect_idx_fu_140_reg[15] [2]),
        .I3(pkt_buf_ce0_local),
        .I4(\phase_fu_136_reg[2]_i_3_n_0 ),
        .I5(\bit_idx_fu_144_reg[1]_0 ),
        .O(\phase_fu_136_reg[0] ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hFF7FFFFF)) 
    \sect_idx_fu_140[15]_i_4 
       (.I0(\phase_fu_136_reg[2]_0 [1]),
        .I1(\phase_fu_136_reg[2]_0 [0]),
        .I2(\phase_fu_136_reg[2]_0 [2]),
        .I3(\osr_idx_fu_160_reg[4] ),
        .I4(\bit_idx_fu_144_reg[0] ),
        .O(\bit_idx_fu_144_reg[1]_0 ));
  LUT5 #(
    .INIT(32'hF7FFFFFF)) 
    \sect_idx_fu_140[15]_i_5 
       (.I0(\phase_fu_136_reg[2]_i_3_0 [10]),
        .I1(\phase_fu_136_reg[2]_i_3_0 [8]),
        .I2(\sect_idx_fu_140_reg[6] ),
        .I3(\phase_fu_136_reg[2]_i_3_0 [9]),
        .I4(\phase_fu_136_reg[2]_i_3_0 [11]),
        .O(\sect_idx_fu_140_reg[10] ));
  LUT5 #(
    .INIT(32'hF222AAAA)) 
    \state[0]_i_1__0 
       (.I0(M_AXIS_TVALID),
        .I1(M_AXIS_TREADY),
        .I2(ack_in_t_reg_0),
        .I3(ap_enable_reg_pp0_iter2),
        .I4(state),
        .O(\state[0]_i_1__0_n_0 ));
  LUT5 #(
    .INIT(32'hFF2AFFFF)) 
    \state[1]_i_1__0 
       (.I0(state),
        .I1(ack_in_t_reg_0),
        .I2(ap_enable_reg_pp0_iter2),
        .I3(M_AXIS_TREADY),
        .I4(M_AXIS_TVALID),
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

(* ORIG_REF_NAME = "manchester_mod_0_regslice_both" *) 
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_mod_0_regslice_both__parameterized2
   (M_AXIS_TSTRB,
    SR,
    ap_clk,
    ap_enable_reg_pp0_iter2,
    \data_p2_reg[1]_0 ,
    M_AXIS_TREADY,
    \data_p1_reg[1]_0 );
  output [0:0]M_AXIS_TSTRB;
  input [0:0]SR;
  input ap_clk;
  input ap_enable_reg_pp0_iter2;
  input \data_p2_reg[1]_0 ;
  input M_AXIS_TREADY;
  input \data_p1_reg[1]_0 ;

  wire M_AXIS_TREADY;
  wire [0:0]M_AXIS_TSTRB;
  wire [0:0]SR;
  wire ack_in_t_i_1__2_n_0;
  wire ack_in_t_reg_n_0;
  wire ap_clk;
  wire ap_enable_reg_pp0_iter2;
  wire \data_p1[1]_i_1_n_0 ;
  wire \data_p1_reg[1]_0 ;
  wire [1:1]data_p2;
  wire \data_p2[1]_i_1_n_0 ;
  wire \data_p2_reg[1]_0 ;
  wire [1:0]next__0;
  wire [1:0]state__0;

  LUT5 #(
    .INIT(32'hFFFF7F55)) 
    \FSM_sequential_state[0]_i_1__1 
       (.I0(state__0[1]),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(\data_p2_reg[1]_0 ),
        .I3(state__0[0]),
        .I4(M_AXIS_TREADY),
        .O(next__0[0]));
  LUT6 #(
    .INIT(64'hF222AAAAA222AAAA)) 
    \FSM_sequential_state[1]_i_1__1 
       (.I0(state__0[1]),
        .I1(M_AXIS_TREADY),
        .I2(\data_p2_reg[1]_0 ),
        .I3(ap_enable_reg_pp0_iter2),
        .I4(state__0[0]),
        .I5(ack_in_t_reg_n_0),
        .O(next__0[1]));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDSE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[0] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[0]),
        .Q(state__0[0]),
        .S(SR));
  (* FSM_ENCODED_STATES = "ZERO:01,TWO:10,ONE:11,iSTATE:00" *) 
  FDRE #(
    .INIT(1'b0)) 
    \FSM_sequential_state_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(next__0[1]),
        .Q(state__0[1]),
        .R(SR));
  LUT6 #(
    .INIT(64'hFFFF7FFF0FF000F0)) 
    ack_in_t_i_1__2
       (.I0(\data_p2_reg[1]_0 ),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(state__0[0]),
        .I3(state__0[1]),
        .I4(M_AXIS_TREADY),
        .I5(ack_in_t_reg_n_0),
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
    .INIT(64'hFFBBFFFF0C880F00)) 
    \data_p1[1]_i_1 
       (.I0(data_p2),
        .I1(M_AXIS_TREADY),
        .I2(\data_p1_reg[1]_0 ),
        .I3(state__0[0]),
        .I4(state__0[1]),
        .I5(M_AXIS_TSTRB),
        .O(\data_p1[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p1_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p1[1]_i_1_n_0 ),
        .Q(M_AXIS_TSTRB),
        .R(1'b0));
  LUT4 #(
    .INIT(16'hFF80)) 
    \data_p2[1]_i_1 
       (.I0(\data_p2_reg[1]_0 ),
        .I1(ap_enable_reg_pp0_iter2),
        .I2(ack_in_t_reg_n_0),
        .I3(data_p2),
        .O(\data_p2[1]_i_1_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \data_p2_reg[1] 
       (.C(ap_clk),
        .CE(1'b1),
        .D(\data_p2[1]_i_1_n_0 ),
        .Q(data_p2),
        .R(1'b0));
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
