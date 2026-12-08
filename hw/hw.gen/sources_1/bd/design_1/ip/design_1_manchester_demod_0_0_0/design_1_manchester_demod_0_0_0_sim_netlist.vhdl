-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Fri Jul 17 23:31:03 2026
-- Host        : NicoLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/nicol/Documents/GitHub/proyecto-modulacion-fpga/hw/hw.gen/sources_1/bd/design_1/ip/design_1_manchester_demod_0_0_0/design_1_manchester_demod_0_0_0_sim_netlist.vhdl
-- Design      : design_1_manchester_demod_0_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu48dr-ffvg1517-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both is
  port (
    ack_in_t_reg_0 : out STD_LOGIC;
    \len_idx_fu_224_reg[0]\ : out STD_LOGIC;
    \boundary_reg_1932_reg[0]\ : out STD_LOGIC;
    \state_fu_236_reg[1]\ : out STD_LOGIC;
    \state_fu_236_reg[0]\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]\ : out STD_LOGIC;
    \armed_fu_200_reg[0]\ : out STD_LOGIC;
    \boundary_reg_1932_reg[0]_0\ : out STD_LOGIC;
    ap_enable_reg_pp0_iter0_reg : out STD_LOGIC;
    hb_val_2_fu_567_p2 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in5_in : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 5 downto 0 );
    \ap_CS_fsm_reg[0]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_shift_fu_216_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]_2\ : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \ap_CS_fsm_reg[0]_3\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_block_pp0_stage0_11001_grp134_in : out STD_LOGIC;
    \pre_run_fu_208_reg[6]\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    p_35_in : out STD_LOGIC;
    \rx_bits_fu_232_reg[6]\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \ap_CS_fsm_reg[0]_4\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \state_fu_236_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \payload_cnt_fu_204_reg[15]\ : out STD_LOGIC_VECTOR ( 3 downto 0 );
    ap_enable_reg_pp0_iter1_reg : out STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_val_2_reg_1936_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rx_bit_cnt_fu_228_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln157_fu_670_p2 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \acc_fu_188_reg[5]\ : out STD_LOGIC_VECTOR ( 5 downto 0 );
    \payload_cnt_fu_204_reg[5]\ : out STD_LOGIC;
    \payload_cnt_fu_204_reg[10]\ : out STD_LOGIC;
    \dc_fu_192_reg[13]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \hb_val_2_reg_1936_reg[0]_0\ : out STD_LOGIC;
    \level_reg_1921_reg[0]\ : out STD_LOGIC;
    \ap_CS_fsm_reg[0]_5\ : out STD_LOGIC;
    ap_enable_reg_pp0_iter1_reg_0 : out STD_LOGIC;
    load_p2 : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    \len_idx_fu_224_reg[0]_0\ : in STD_LOGIC;
    \state_fu_236_reg[1]_0\ : in STD_LOGIC;
    \state_fu_236_reg[0]_1\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \hb_parity_fu_240_reg[0]\ : in STD_LOGIC;
    \armed_fu_200_reg[0]_0\ : in STD_LOGIC;
    S_AXIS_TVALID : in STD_LOGIC;
    \hb_val_2_reg_1936_reg[0]_1\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \cnt_fu_244_reg[1]\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    level_reg_1921 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_shift_fu_216_reg[30]\ : in STD_LOGIC;
    \prev_level_reg_278_reg[0]\ : in STD_LOGIC;
    hb_shift_1_fu_877_p3 : in STD_LOGIC_VECTOR ( 0 to 0 );
    first_half_fu_196 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_shift_1_fu_877_p3__0\ : in STD_LOGIC_VECTOR ( 30 downto 0 );
    \pre_run_fu_208_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \frame_len_fu_220_reg[7]\ : in STD_LOGIC_VECTOR ( 6 downto 0 );
    \payload_cnt_fu_204_reg[15]_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    boundary_reg_1932 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rx_bit_cnt_fu_228_reg[0]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    ack_in : in STD_LOGIC;
    ap_enable_reg_pp0_iter3_reg : in STD_LOGIC;
    ap_enable_reg_pp0_iter3_reg_0 : in STD_LOGIC;
    ap_enable_reg_pp0_iter3_reg_1 : in STD_LOGIC;
    ap_enable_reg_pp0_iter3_reg_2 : in STD_LOGIC;
    \payload_cnt_fu_204_reg[15]_1\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \dc_fu_192_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    ap_rst_n : in STD_LOGIC;
    icmp_ln107_reg_1946 : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter2 : in STD_LOGIC;
    boundary_reg_1932_pp0_iter1_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    hb_parity_load_1_reg_1950 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both : entity is "manchester_demod_0_regslice_both";
end design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both;

architecture STRUCTURE of design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal RESIZE : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \acc_fu_188[4]_i_10_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_11_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_12_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_13_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_14_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_15_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_16_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_17_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_18_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_21_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_22_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_23_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_24_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_25_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_26_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_27_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_28_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_29_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_30_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_31_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_32_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_33_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_34_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_35_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_36_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_3_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_4_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_5_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_6_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_7_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_8_n_0\ : STD_LOGIC;
  signal \acc_fu_188[4]_i_9_n_0\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_1\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_2\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_3\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_4\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_5\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_6\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_19_n_7\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_0\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_1\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_2\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_3\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_4\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_5\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_6\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_20_n_7\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_1\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_2\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_3\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_4\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_5\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_6\ : STD_LOGIC;
  signal \acc_fu_188_reg[4]_i_2_n_7\ : STD_LOGIC;
  signal ack_in_t_i_2_n_0 : STD_LOGIC;
  signal \^ack_in_t_reg_0\ : STD_LOGIC;
  signal \^ap_block_pp0_stage0_11001_grp134_in\ : STD_LOGIC;
  signal \^ap_enable_reg_pp0_iter0_reg\ : STD_LOGIC;
  signal ap_enable_reg_pp0_iter1_i_3_n_0 : STD_LOGIC;
  signal armed_fu_200050_out : STD_LOGIC;
  signal \^boundary_reg_1932_reg[0]\ : STD_LOGIC;
  signal \^boundary_reg_1932_reg[0]_0\ : STD_LOGIC;
  signal \cnt_fu_244[1]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[2]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[2]_i_3_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_3_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_4_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[4]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_3_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_4_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_5_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_6_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_7_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[5]_i_8_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[10]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[11]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[12]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[13]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[14]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[15]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[6]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[7]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[8]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[9]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[10]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[11]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[12]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[13]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[14]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[15]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[7]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[8]\ : STD_LOGIC;
  signal \data_p1_reg_n_0_[9]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[10]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[11]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[12]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[13]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[14]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[15]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[7]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[8]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[9]\ : STD_LOGIC;
  signal dc_3_fu_431_p2 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \dc_fu_192[15]_i_10_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_11_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_12_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_13_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_14_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_15_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_16_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_17_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_18_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_3_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_4_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_5_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_6_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_7_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_8_n_0\ : STD_LOGIC;
  signal \dc_fu_192[15]_i_9_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_10_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_11_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_12_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_13_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_14_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_15_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_16_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_17_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_18_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_3_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_4_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_5_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_6_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_7_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_8_n_0\ : STD_LOGIC;
  signal \dc_fu_192[7]_i_9_n_0\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_1\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_0\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_4\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_5\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_6\ : STD_LOGIC;
  signal \dc_fu_192_reg[15]_i_2_n_7\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_0\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_1\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_2\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_3\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_4\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_5\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_6\ : STD_LOGIC;
  signal \dc_fu_192_reg[7]_i_2_n_7\ : STD_LOGIC;
  signal \first_half_fu_196[0]_i_2_n_0\ : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_4_n_0\ : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_5_n_0\ : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_6_n_0\ : STD_LOGIC;
  signal \hb_parity_fu_240[0]_i_2_n_0\ : STD_LOGIC;
  signal \^hb_shift_fu_216_reg[0]\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \hb_val_2_reg_1936[0]_i_2_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_3_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_4_n_0\ : STD_LOGIC;
  signal \^icmp_ln157_fu_670_p2\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal level_fu_437_p2 : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal load_p2_0 : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \payload_cnt_fu_204[15]_i_10_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_11_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_4_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_5_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_7_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_8_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_9_n_0\ : STD_LOGIC;
  signal \^payload_cnt_fu_204_reg[10]\ : STD_LOGIC;
  signal \^payload_cnt_fu_204_reg[15]\ : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal \^payload_cnt_fu_204_reg[5]\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[4]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[4]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[5]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[5]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[6]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[7]_i_4_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[7]_i_5_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[7]_i_6_n_0\ : STD_LOGIC;
  signal \rx_bit_cnt_fu_228[3]_i_4_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_10_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_11_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_12_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_13_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_14_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_15_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_16_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_17_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_18_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_19_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_20_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_21_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_22_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_23_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_24_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_25_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_26_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_27_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_28_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_29_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_30_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_31_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_32_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_33_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_34_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_35_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_36_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_37_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_38_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_39_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_40_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_41_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_42_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_43_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_44_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_45_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_46_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_47_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_4_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_5_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_6_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_7_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_8_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_9_n_0\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state_fu_236 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state_fu_236[0]_i_2_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_10_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_11_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_12_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_13_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_14_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_15_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_16_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_17_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_18_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_19_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_2_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_3_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_4_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_5_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_6_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_7_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_8_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_9_n_0\ : STD_LOGIC;
  signal vld_out : STD_LOGIC;
  signal \NLW_acc_fu_188_reg[4]_i_19_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_acc_fu_188_reg[4]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_acc_fu_188_reg[4]_i_20_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_dc_fu_192_reg[15]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_dc_fu_192_reg[7]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 5 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair30";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \acc_fu_188[0]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \acc_fu_188[1]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \acc_fu_188[2]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \acc_fu_188[3]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \acc_fu_188[5]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \acc_fu_188[5]_i_2\ : label is "soft_lutpair10";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \acc_fu_188_reg[4]_i_19\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \acc_fu_188_reg[4]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \acc_fu_188_reg[4]_i_20\ : label is 35;
  attribute SOFT_HLUTNM of ack_in_t_i_2 : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_1 : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_3 : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \cnt_fu_244[2]_i_1\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \cnt_fu_244[2]_i_2\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \cnt_fu_244[2]_i_3\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \cnt_fu_244[3]_i_3\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \cnt_fu_244[3]_i_4\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \cnt_fu_244[4]_i_1\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_2\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_5\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_7\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_8\ : label is "soft_lutpair39";
  attribute ADDER_THRESHOLD of \dc_fu_192_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \dc_fu_192_reg[7]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \first_half_fu_196[0]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \frame_len_fu_220[0]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \frame_len_fu_220[15]_i_1\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \frame_len_fu_220[2]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \frame_len_fu_220[3]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \frame_len_fu_220[4]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \frame_len_fu_220[5]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \frame_len_fu_220[6]_i_1\ : label is "soft_lutpair49";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_3\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_5\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_6\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_7\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \hb_val_2_reg_1936[0]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \hb_val_2_reg_1936[0]_i_3\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \icmp_ln157_reg_1971[0]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \len_idx_fu_224[0]_i_1\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \level_reg_1921[0]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[15]_i_1\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[15]_i_10\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[8]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[9]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \payload_cnt_load_reg_1975[15]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \pre_run_fu_208[1]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \pre_run_fu_208[2]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \pre_run_fu_208[3]_i_2\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \pre_run_fu_208[5]_i_2\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \pre_run_fu_208[5]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \pre_run_fu_208[6]_i_2\ : label is "soft_lutpair42";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_2\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_3\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_4\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_5\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_2\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \rx_bits_2_reg_1962[7]_i_1\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_1\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_11\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_13\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_15\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_16\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_18\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_19\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_20\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_21\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_22\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_24\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_26\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_27\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_28\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_29\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_32\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_35\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_37\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_38\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_40\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_41\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_46\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_5\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_9\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \state[1]_i_1\ : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \state_fu_236[0]_i_2\ : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_15\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_16\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_4\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_8\ : label is "soft_lutpair28";
begin
  E(0) <= \^e\(0);
  ack_in_t_reg_0 <= \^ack_in_t_reg_0\;
  ap_block_pp0_stage0_11001_grp134_in <= \^ap_block_pp0_stage0_11001_grp134_in\;
  ap_enable_reg_pp0_iter0_reg <= \^ap_enable_reg_pp0_iter0_reg\;
  \boundary_reg_1932_reg[0]\ <= \^boundary_reg_1932_reg[0]\;
  \boundary_reg_1932_reg[0]_0\ <= \^boundary_reg_1932_reg[0]_0\;
  \hb_shift_fu_216_reg[0]\(0) <= \^hb_shift_fu_216_reg[0]\(0);
  icmp_ln157_fu_670_p2(0) <= \^icmp_ln157_fu_670_p2\(0);
  \payload_cnt_fu_204_reg[10]\ <= \^payload_cnt_fu_204_reg[10]\;
  \payload_cnt_fu_204_reg[15]\(3 downto 0) <= \^payload_cnt_fu_204_reg[15]\(3 downto 0);
  \payload_cnt_fu_204_reg[5]\ <= \^payload_cnt_fu_204_reg[5]\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFAF"
    )
        port map (
      I0 => \^ap_enable_reg_pp0_iter0_reg\,
      I1 => S_AXIS_TVALID,
      I2 => \state__0\(1),
      I3 => \state__0\(0),
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F5C0FF00"
    )
        port map (
      I0 => \^ap_enable_reg_pp0_iter0_reg\,
      I1 => \^ack_in_t_reg_0\,
      I2 => S_AXIS_TVALID,
      I3 => \state__0\(1),
      I4 => \state__0\(0),
      O => \next_st__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\acc_fu_188[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => level_fu_437_p2,
      I1 => \hb_val_2_reg_1936_reg[0]_1\(0),
      O => \acc_fu_188_reg[5]\(0)
    );
\acc_fu_188[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(1),
      I1 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I2 => level_fu_437_p2,
      O => \acc_fu_188_reg[5]\(1)
    );
\acc_fu_188[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(2),
      I1 => level_fu_437_p2,
      I2 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I3 => \hb_val_2_reg_1936_reg[0]_1\(1),
      O => \acc_fu_188_reg[5]\(2)
    );
\acc_fu_188[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(3),
      I1 => \hb_val_2_reg_1936_reg[0]_1\(1),
      I2 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I3 => level_fu_437_p2,
      I4 => \hb_val_2_reg_1936_reg[0]_1\(2),
      O => \acc_fu_188_reg[5]\(3)
    );
\acc_fu_188[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(4),
      I1 => \hb_val_2_reg_1936_reg[0]_1\(2),
      I2 => level_fu_437_p2,
      I3 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I4 => \hb_val_2_reg_1936_reg[0]_1\(1),
      I5 => \hb_val_2_reg_1936_reg[0]_1\(3),
      O => \acc_fu_188_reg[5]\(4)
    );
\acc_fu_188[4]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(1),
      I1 => \data_p1_reg_n_0_[1]\,
      I2 => \data_p1_reg_n_0_[0]\,
      I3 => dc_3_fu_431_p2(0),
      O => \acc_fu_188[4]_i_10_n_0\
    );
\acc_fu_188[4]_i_11\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => dc_3_fu_431_p2(15),
      I1 => \data_p1_reg_n_0_[15]\,
      I2 => \data_p1_reg_n_0_[14]\,
      I3 => dc_3_fu_431_p2(14),
      O => \acc_fu_188[4]_i_11_n_0\
    );
\acc_fu_188[4]_i_12\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[13]\,
      I1 => dc_3_fu_431_p2(13),
      I2 => \data_p1_reg_n_0_[12]\,
      I3 => dc_3_fu_431_p2(12),
      O => \acc_fu_188[4]_i_12_n_0\
    );
\acc_fu_188[4]_i_13\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[11]\,
      I1 => dc_3_fu_431_p2(11),
      I2 => \data_p1_reg_n_0_[10]\,
      I3 => dc_3_fu_431_p2(10),
      O => \acc_fu_188[4]_i_13_n_0\
    );
\acc_fu_188[4]_i_14\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[9]\,
      I1 => dc_3_fu_431_p2(9),
      I2 => \data_p1_reg_n_0_[8]\,
      I3 => dc_3_fu_431_p2(8),
      O => \acc_fu_188[4]_i_14_n_0\
    );
\acc_fu_188[4]_i_15\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[7]\,
      I1 => dc_3_fu_431_p2(7),
      I2 => \data_p1_reg_n_0_[6]\,
      I3 => dc_3_fu_431_p2(6),
      O => \acc_fu_188[4]_i_15_n_0\
    );
\acc_fu_188[4]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[5]\,
      I1 => dc_3_fu_431_p2(5),
      I2 => \data_p1_reg_n_0_[4]\,
      I3 => dc_3_fu_431_p2(4),
      O => \acc_fu_188[4]_i_16_n_0\
    );
\acc_fu_188[4]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[3]\,
      I1 => dc_3_fu_431_p2(3),
      I2 => \data_p1_reg_n_0_[2]\,
      I3 => dc_3_fu_431_p2(2),
      O => \acc_fu_188[4]_i_17_n_0\
    );
\acc_fu_188[4]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9009"
    )
        port map (
      I0 => \data_p1_reg_n_0_[1]\,
      I1 => dc_3_fu_431_p2(1),
      I2 => \data_p1_reg_n_0_[0]\,
      I3 => dc_3_fu_431_p2(0),
      O => \acc_fu_188[4]_i_18_n_0\
    );
\acc_fu_188[4]_i_21\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(14),
      I1 => \dc_fu_192_reg[15]\(15),
      O => \acc_fu_188[4]_i_21_n_0\
    );
\acc_fu_188[4]_i_22\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(13),
      I1 => \dc_fu_192_reg[15]\(14),
      O => \acc_fu_188[4]_i_22_n_0\
    );
\acc_fu_188[4]_i_23\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(12),
      I1 => \dc_fu_192_reg[15]\(13),
      O => \acc_fu_188[4]_i_23_n_0\
    );
\acc_fu_188[4]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(11),
      I1 => \dc_fu_192_reg[15]\(12),
      O => \acc_fu_188[4]_i_24_n_0\
    );
\acc_fu_188[4]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(10),
      I1 => \dc_fu_192_reg[15]\(11),
      O => \acc_fu_188[4]_i_25_n_0\
    );
\acc_fu_188[4]_i_26\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(10),
      I1 => \dc_fu_192_reg[15]_i_2_n_0\,
      O => \acc_fu_188[4]_i_26_n_0\
    );
\acc_fu_188[4]_i_27\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(9),
      I1 => \dc_fu_192_reg[15]\(9),
      O => \acc_fu_188[4]_i_27_n_0\
    );
\acc_fu_188[4]_i_28\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(8),
      I1 => \dc_fu_192_reg[15]\(8),
      O => \acc_fu_188[4]_i_28_n_0\
    );
\acc_fu_188[4]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(7),
      I1 => \dc_fu_192_reg[15]\(7),
      O => \acc_fu_188[4]_i_29_n_0\
    );
\acc_fu_188[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => \data_p1_reg_n_0_[15]\,
      I1 => dc_3_fu_431_p2(15),
      I2 => \data_p1_reg_n_0_[14]\,
      I3 => dc_3_fu_431_p2(14),
      O => \acc_fu_188[4]_i_3_n_0\
    );
\acc_fu_188[4]_i_30\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(6),
      I1 => \dc_fu_192_reg[15]\(6),
      O => \acc_fu_188[4]_i_30_n_0\
    );
\acc_fu_188[4]_i_31\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(5),
      I1 => \dc_fu_192_reg[15]\(5),
      O => \acc_fu_188[4]_i_31_n_0\
    );
\acc_fu_188[4]_i_32\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(4),
      I1 => \dc_fu_192_reg[15]\(4),
      O => \acc_fu_188[4]_i_32_n_0\
    );
\acc_fu_188[4]_i_33\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(3),
      I1 => \dc_fu_192_reg[15]\(3),
      O => \acc_fu_188[4]_i_33_n_0\
    );
\acc_fu_188[4]_i_34\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(2),
      I1 => \dc_fu_192_reg[15]\(2),
      O => \acc_fu_188[4]_i_34_n_0\
    );
\acc_fu_188[4]_i_35\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(1),
      I1 => \dc_fu_192_reg[15]\(1),
      O => \acc_fu_188[4]_i_35_n_0\
    );
\acc_fu_188[4]_i_36\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(0),
      I1 => \dc_fu_192_reg[15]\(0),
      O => \acc_fu_188[4]_i_36_n_0\
    );
\acc_fu_188[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(13),
      I1 => \data_p1_reg_n_0_[13]\,
      I2 => \data_p1_reg_n_0_[12]\,
      I3 => dc_3_fu_431_p2(12),
      O => \acc_fu_188[4]_i_4_n_0\
    );
\acc_fu_188[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(11),
      I1 => \data_p1_reg_n_0_[11]\,
      I2 => \data_p1_reg_n_0_[10]\,
      I3 => dc_3_fu_431_p2(10),
      O => \acc_fu_188[4]_i_5_n_0\
    );
\acc_fu_188[4]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(9),
      I1 => \data_p1_reg_n_0_[9]\,
      I2 => \data_p1_reg_n_0_[8]\,
      I3 => dc_3_fu_431_p2(8),
      O => \acc_fu_188[4]_i_6_n_0\
    );
\acc_fu_188[4]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(7),
      I1 => \data_p1_reg_n_0_[7]\,
      I2 => \data_p1_reg_n_0_[6]\,
      I3 => dc_3_fu_431_p2(6),
      O => \acc_fu_188[4]_i_7_n_0\
    );
\acc_fu_188[4]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(5),
      I1 => \data_p1_reg_n_0_[5]\,
      I2 => \data_p1_reg_n_0_[4]\,
      I3 => dc_3_fu_431_p2(4),
      O => \acc_fu_188[4]_i_8_n_0\
    );
\acc_fu_188[4]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"44D4"
    )
        port map (
      I0 => dc_3_fu_431_p2(3),
      I1 => \data_p1_reg_n_0_[3]\,
      I2 => \data_p1_reg_n_0_[2]\,
      I3 => dc_3_fu_431_p2(2),
      O => \acc_fu_188[4]_i_9_n_0\
    );
\acc_fu_188[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => Q(0),
      I1 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      I2 => \^ap_enable_reg_pp0_iter0_reg\,
      O => \ap_CS_fsm_reg[0]_0\(0)
    );
\acc_fu_188[5]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(5),
      I1 => \hb_val_2_reg_1936[0]_i_3_n_0\,
      I2 => \hb_val_2_reg_1936_reg[0]_1\(4),
      O => \acc_fu_188_reg[5]\(5)
    );
\acc_fu_188_reg[4]_i_19\: unisim.vcomponents.CARRY8
     port map (
      CI => \acc_fu_188_reg[4]_i_20_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_acc_fu_188_reg[4]_i_19_CO_UNCONNECTED\(7),
      CO(6) => \acc_fu_188_reg[4]_i_19_n_1\,
      CO(5) => \acc_fu_188_reg[4]_i_19_n_2\,
      CO(4) => \acc_fu_188_reg[4]_i_19_n_3\,
      CO(3) => \acc_fu_188_reg[4]_i_19_n_4\,
      CO(2) => \acc_fu_188_reg[4]_i_19_n_5\,
      CO(1) => \acc_fu_188_reg[4]_i_19_n_6\,
      CO(0) => \acc_fu_188_reg[4]_i_19_n_7\,
      DI(7) => '0',
      DI(6 downto 3) => \dc_fu_192_reg[15]\(13 downto 10),
      DI(2) => \dc_fu_192_reg[15]_i_2_n_0\,
      DI(1 downto 0) => RESIZE(9 downto 8),
      O(7 downto 0) => dc_3_fu_431_p2(15 downto 8),
      S(7) => \acc_fu_188[4]_i_21_n_0\,
      S(6) => \acc_fu_188[4]_i_22_n_0\,
      S(5) => \acc_fu_188[4]_i_23_n_0\,
      S(4) => \acc_fu_188[4]_i_24_n_0\,
      S(3) => \acc_fu_188[4]_i_25_n_0\,
      S(2) => \acc_fu_188[4]_i_26_n_0\,
      S(1) => \acc_fu_188[4]_i_27_n_0\,
      S(0) => \acc_fu_188[4]_i_28_n_0\
    );
\acc_fu_188_reg[4]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => level_fu_437_p2,
      CO(6) => \acc_fu_188_reg[4]_i_2_n_1\,
      CO(5) => \acc_fu_188_reg[4]_i_2_n_2\,
      CO(4) => \acc_fu_188_reg[4]_i_2_n_3\,
      CO(3) => \acc_fu_188_reg[4]_i_2_n_4\,
      CO(2) => \acc_fu_188_reg[4]_i_2_n_5\,
      CO(1) => \acc_fu_188_reg[4]_i_2_n_6\,
      CO(0) => \acc_fu_188_reg[4]_i_2_n_7\,
      DI(7) => \acc_fu_188[4]_i_3_n_0\,
      DI(6) => \acc_fu_188[4]_i_4_n_0\,
      DI(5) => \acc_fu_188[4]_i_5_n_0\,
      DI(4) => \acc_fu_188[4]_i_6_n_0\,
      DI(3) => \acc_fu_188[4]_i_7_n_0\,
      DI(2) => \acc_fu_188[4]_i_8_n_0\,
      DI(1) => \acc_fu_188[4]_i_9_n_0\,
      DI(0) => \acc_fu_188[4]_i_10_n_0\,
      O(7 downto 0) => \NLW_acc_fu_188_reg[4]_i_2_O_UNCONNECTED\(7 downto 0),
      S(7) => \acc_fu_188[4]_i_11_n_0\,
      S(6) => \acc_fu_188[4]_i_12_n_0\,
      S(5) => \acc_fu_188[4]_i_13_n_0\,
      S(4) => \acc_fu_188[4]_i_14_n_0\,
      S(3) => \acc_fu_188[4]_i_15_n_0\,
      S(2) => \acc_fu_188[4]_i_16_n_0\,
      S(1) => \acc_fu_188[4]_i_17_n_0\,
      S(0) => \acc_fu_188[4]_i_18_n_0\
    );
\acc_fu_188_reg[4]_i_20\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \acc_fu_188_reg[4]_i_20_n_0\,
      CO(6) => \acc_fu_188_reg[4]_i_20_n_1\,
      CO(5) => \acc_fu_188_reg[4]_i_20_n_2\,
      CO(4) => \acc_fu_188_reg[4]_i_20_n_3\,
      CO(3) => \acc_fu_188_reg[4]_i_20_n_4\,
      CO(2) => \acc_fu_188_reg[4]_i_20_n_5\,
      CO(1) => \acc_fu_188_reg[4]_i_20_n_6\,
      CO(0) => \acc_fu_188_reg[4]_i_20_n_7\,
      DI(7 downto 0) => RESIZE(7 downto 0),
      O(7 downto 1) => dc_3_fu_431_p2(7 downto 1),
      O(0) => \NLW_acc_fu_188_reg[4]_i_20_O_UNCONNECTED\(0),
      S(7) => \acc_fu_188[4]_i_29_n_0\,
      S(6) => \acc_fu_188[4]_i_30_n_0\,
      S(5) => \acc_fu_188[4]_i_31_n_0\,
      S(4) => \acc_fu_188[4]_i_32_n_0\,
      S(3) => \acc_fu_188[4]_i_33_n_0\,
      S(2) => \acc_fu_188[4]_i_34_n_0\,
      S(1) => \acc_fu_188[4]_i_35_n_0\,
      S(0) => \acc_fu_188[4]_i_36_n_0\
    );
ack_in_t_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF7F3C0C"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \^ap_enable_reg_pp0_iter0_reg\,
      I4 => \^ack_in_t_reg_0\,
      O => ack_in_t_i_2_n_0
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ack_in_t_i_2_n_0,
      Q => \^ack_in_t_reg_0\,
      R => SR(0)
    );
ap_enable_reg_pp0_iter1_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4F"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => Q(0),
      I2 => ap_rst_n,
      O => \ap_CS_fsm_reg[0]_5\
    );
ap_enable_reg_pp0_iter1_i_2: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5455545554554444"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter1_i_3_n_0,
      I1 => ack_in,
      I2 => ap_enable_reg_pp0_iter3_reg,
      I3 => ap_enable_reg_pp0_iter3_reg_0,
      I4 => ap_enable_reg_pp0_iter3_reg_1,
      I5 => ap_enable_reg_pp0_iter3_reg_2,
      O => \^ap_block_pp0_stage0_11001_grp134_in\
    );
ap_enable_reg_pp0_iter1_i_3: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter0,
      I1 => vld_out,
      O => ap_enable_reg_pp0_iter1_i_3_n_0
    );
\armed_fu_200[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"3333000A"
    )
        port map (
      I0 => \armed_fu_200_reg[0]_0\,
      I1 => \rx_bits_fu_232[6]_i_4_n_0\,
      I2 => Q(0),
      I3 => \^boundary_reg_1932_reg[0]_0\,
      I4 => armed_fu_200050_out,
      O => \armed_fu_200_reg[0]\
    );
\boundary_reg_1932[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      O => p_0_in5_in
    );
\cnt_fu_244[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F0FF0F2"
    )
        port map (
      I0 => \cnt_fu_244[2]_i_3_n_0\,
      I1 => \cnt_fu_244_reg[1]\(1),
      I2 => \cnt_fu_244_reg[1]\(0),
      I3 => \cnt_fu_244_reg[1]\(2),
      I4 => \cnt_fu_244[2]_i_2_n_0\,
      O => D(0)
    );
\cnt_fu_244[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0100FEFF01FFFE00"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(4),
      I1 => \cnt_fu_244_reg[1]\(3),
      I2 => \cnt_fu_244_reg[1]\(5),
      I3 => \cnt_fu_244[1]_i_2_n_0\,
      I4 => \cnt_fu_244_reg[1]\(1),
      I5 => \cnt_fu_244_reg[1]\(0),
      O => D(1)
    );
\cnt_fu_244[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"20002AAA8AAA8000"
    )
        port map (
      I0 => \^ap_enable_reg_pp0_iter0_reg\,
      I1 => level_reg_1921(0),
      I2 => Q(1),
      I3 => \hb_shift_fu_216_reg[30]\,
      I4 => \prev_level_reg_278_reg[0]\,
      I5 => level_fu_437_p2,
      O => \cnt_fu_244[1]_i_2_n_0\
    );
\cnt_fu_244[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4BE1F0F0"
    )
        port map (
      I0 => \cnt_fu_244[2]_i_2_n_0\,
      I1 => \cnt_fu_244[2]_i_3_n_0\,
      I2 => \cnt_fu_244_reg[1]\(2),
      I3 => \cnt_fu_244_reg[1]\(0),
      I4 => \cnt_fu_244_reg[1]\(1),
      O => D(2)
    );
\cnt_fu_244[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A9995999"
    )
        port map (
      I0 => level_fu_437_p2,
      I1 => \prev_level_reg_278_reg[0]\,
      I2 => \hb_shift_fu_216_reg[30]\,
      I3 => Q(1),
      I4 => level_reg_1921(0),
      O => \cnt_fu_244[2]_i_2_n_0\
    );
\cnt_fu_244[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(5),
      I1 => \cnt_fu_244_reg[1]\(3),
      I2 => \cnt_fu_244_reg[1]\(4),
      O => \cnt_fu_244[2]_i_3_n_0\
    );
\cnt_fu_244[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEAEAAEA"
    )
        port map (
      I0 => \cnt_fu_244[3]_i_2_n_0\,
      I1 => \cnt_fu_244[3]_i_3_n_0\,
      I2 => \cnt_fu_244_reg[1]\(2),
      I3 => \cnt_fu_244[3]_i_4_n_0\,
      I4 => \cnt_fu_244_reg[1]\(3),
      O => D(3)
    );
\cnt_fu_244[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F8000007F807F80"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(0),
      I1 => \cnt_fu_244_reg[1]\(1),
      I2 => \cnt_fu_244_reg[1]\(2),
      I3 => \cnt_fu_244_reg[1]\(3),
      I4 => \cnt_fu_244[2]_i_2_n_0\,
      I5 => \^ap_enable_reg_pp0_iter0_reg\,
      O => \cnt_fu_244[3]_i_2_n_0\
    );
\cnt_fu_244[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00015555"
    )
        port map (
      I0 => \cnt_fu_244[2]_i_2_n_0\,
      I1 => \cnt_fu_244_reg[1]\(2),
      I2 => \cnt_fu_244_reg[1]\(0),
      I3 => \cnt_fu_244_reg[1]\(1),
      I4 => \cnt_fu_244[2]_i_3_n_0\,
      O => \cnt_fu_244[3]_i_3_n_0\
    );
\cnt_fu_244[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0001FFFF"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(5),
      I1 => \cnt_fu_244_reg[1]\(3),
      I2 => \cnt_fu_244_reg[1]\(4),
      I3 => \cnt_fu_244_reg[1]\(0),
      I4 => \cnt_fu_244_reg[1]\(1),
      O => \cnt_fu_244[3]_i_4_n_0\
    );
\cnt_fu_244[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \cnt_fu_244[5]_i_3_n_0\,
      I1 => \^ap_enable_reg_pp0_iter0_reg\,
      I2 => \cnt_fu_244[4]_i_2_n_0\,
      O => D(4)
    );
\cnt_fu_244[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7A5AAAAA6A00AAAA"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(4),
      I1 => \cnt_fu_244_reg[1]\(0),
      I2 => \cnt_fu_244[5]_i_8_n_0\,
      I3 => \cnt_fu_244[2]_i_2_n_0\,
      I4 => \cnt_fu_244[5]_i_5_n_0\,
      I5 => \cnt_fu_244[3]_i_3_n_0\,
      O => \cnt_fu_244[4]_i_2_n_0\
    );
\cnt_fu_244[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => ap_enable_reg_pp0_iter0,
      I2 => Q(1),
      O => \^ap_enable_reg_pp0_iter0_reg\
    );
\cnt_fu_244[5]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"04"
    )
        port map (
      I0 => \cnt_fu_244[5]_i_3_n_0\,
      I1 => \^ap_enable_reg_pp0_iter0_reg\,
      I2 => \cnt_fu_244[5]_i_4_n_0\,
      O => D(5)
    );
\cnt_fu_244[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88CC00C044C0CCCC"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(0),
      I1 => \cnt_fu_244[5]_i_5_n_0\,
      I2 => \cnt_fu_244[5]_i_6_n_0\,
      I3 => \cnt_fu_244[2]_i_2_n_0\,
      I4 => \cnt_fu_244[5]_i_7_n_0\,
      I5 => \cnt_fu_244_reg[1]\(5),
      O => \cnt_fu_244[5]_i_3_n_0\
    );
\cnt_fu_244[5]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CC080C0808CCC8CC"
    )
        port map (
      I0 => \cnt_fu_244[5]_i_6_n_0\,
      I1 => \cnt_fu_244[5]_i_5_n_0\,
      I2 => \cnt_fu_244[2]_i_2_n_0\,
      I3 => \cnt_fu_244[5]_i_8_n_0\,
      I4 => \cnt_fu_244_reg[1]\(0),
      I5 => \cnt_fu_244_reg[1]\(4),
      O => \cnt_fu_244[5]_i_4_n_0\
    );
\cnt_fu_244[5]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => ap_enable_reg_pp0_iter0,
      O => \cnt_fu_244[5]_i_5_n_0\
    );
\cnt_fu_244[5]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0101010101010100"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(4),
      I1 => \cnt_fu_244_reg[1]\(3),
      I2 => \cnt_fu_244_reg[1]\(5),
      I3 => \cnt_fu_244_reg[1]\(1),
      I4 => \cnt_fu_244_reg[1]\(0),
      I5 => \cnt_fu_244_reg[1]\(2),
      O => \cnt_fu_244[5]_i_6_n_0\
    );
\cnt_fu_244[5]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(2),
      I1 => \cnt_fu_244_reg[1]\(1),
      I2 => \cnt_fu_244_reg[1]\(3),
      I3 => \cnt_fu_244_reg[1]\(4),
      O => \cnt_fu_244[5]_i_7_n_0\
    );
\cnt_fu_244[5]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(3),
      I1 => \cnt_fu_244_reg[1]\(1),
      I2 => \cnt_fu_244_reg[1]\(2),
      O => \cnt_fu_244[5]_i_8_n_0\
    );
\data_p1[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[0]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(0),
      O => \data_p1[0]_i_1_n_0\
    );
\data_p1[10]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[10]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(10),
      O => \data_p1[10]_i_1_n_0\
    );
\data_p1[11]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[11]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(11),
      O => \data_p1[11]_i_1_n_0\
    );
\data_p1[12]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[12]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(12),
      O => \data_p1[12]_i_1_n_0\
    );
\data_p1[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[13]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(13),
      O => \data_p1[13]_i_1_n_0\
    );
\data_p1[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[14]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(14),
      O => \data_p1[14]_i_1_n_0\
    );
\data_p1[15]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"B088"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \state__0\(0),
      I2 => \^ap_enable_reg_pp0_iter0_reg\,
      I3 => \state__0\(1),
      O => load_p1
    );
\data_p1[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[15]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(15),
      O => \data_p1[15]_i_2_n_0\
    );
\data_p1[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[1]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(1),
      O => \data_p1[1]_i_1_n_0\
    );
\data_p1[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[2]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(2),
      O => \data_p1[2]_i_1_n_0\
    );
\data_p1[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[3]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(3),
      O => \data_p1[3]_i_1_n_0\
    );
\data_p1[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[4]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(4),
      O => \data_p1[4]_i_1_n_0\
    );
\data_p1[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[5]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(5),
      O => \data_p1[5]_i_1_n_0\
    );
\data_p1[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[6]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(6),
      O => \data_p1[6]_i_1_n_0\
    );
\data_p1[7]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[7]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(7),
      O => \data_p1[7]_i_1__0_n_0\
    );
\data_p1[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[8]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(8),
      O => \data_p1[8]_i_1_n_0\
    );
\data_p1[9]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[9]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(9),
      O => \data_p1[9]_i_1_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[0]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[0]\,
      R => '0'
    );
\data_p1_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[10]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[10]\,
      R => '0'
    );
\data_p1_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[11]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[11]\,
      R => '0'
    );
\data_p1_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[12]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[12]\,
      R => '0'
    );
\data_p1_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[13]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[13]\,
      R => '0'
    );
\data_p1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[14]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[14]\,
      R => '0'
    );
\data_p1_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[15]_i_2_n_0\,
      Q => \data_p1_reg_n_0_[15]\,
      R => '0'
    );
\data_p1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[1]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[1]\,
      R => '0'
    );
\data_p1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[2]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[2]\,
      R => '0'
    );
\data_p1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[3]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[3]\,
      R => '0'
    );
\data_p1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[4]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[4]\,
      R => '0'
    );
\data_p1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[5]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[5]\,
      R => '0'
    );
\data_p1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[6]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[6]\,
      R => '0'
    );
\data_p1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[7]_i_1__0_n_0\,
      Q => \data_p1_reg_n_0_[7]\,
      R => '0'
    );
\data_p1_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[8]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[8]\,
      R => '0'
    );
\data_p1_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[9]_i_1_n_0\,
      Q => \data_p1_reg_n_0_[9]\,
      R => '0'
    );
\data_p2[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \^ack_in_t_reg_0\,
      O => load_p2_0
    );
\data_p2[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000400000000000"
    )
        port map (
      I0 => icmp_ln107_reg_1946(0),
      I1 => ap_enable_reg_pp0_iter2,
      I2 => boundary_reg_1932_pp0_iter1_reg(0),
      I3 => hb_parity_load_1_reg_1950(0),
      I4 => ap_enable_reg_pp0_iter3_reg_1,
      I5 => \^ap_block_pp0_stage0_11001_grp134_in\,
      O => load_p2
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(0),
      Q => \data_p2_reg_n_0_[0]\,
      R => '0'
    );
\data_p2_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(10),
      Q => \data_p2_reg_n_0_[10]\,
      R => '0'
    );
\data_p2_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(11),
      Q => \data_p2_reg_n_0_[11]\,
      R => '0'
    );
\data_p2_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(12),
      Q => \data_p2_reg_n_0_[12]\,
      R => '0'
    );
\data_p2_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(13),
      Q => \data_p2_reg_n_0_[13]\,
      R => '0'
    );
\data_p2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(14),
      Q => \data_p2_reg_n_0_[14]\,
      R => '0'
    );
\data_p2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(15),
      Q => \data_p2_reg_n_0_[15]\,
      R => '0'
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(1),
      Q => \data_p2_reg_n_0_[1]\,
      R => '0'
    );
\data_p2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(2),
      Q => \data_p2_reg_n_0_[2]\,
      R => '0'
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(3),
      Q => \data_p2_reg_n_0_[3]\,
      R => '0'
    );
\data_p2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(4),
      Q => \data_p2_reg_n_0_[4]\,
      R => '0'
    );
\data_p2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(5),
      Q => \data_p2_reg_n_0_[5]\,
      R => '0'
    );
\data_p2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(6),
      Q => \data_p2_reg_n_0_[6]\,
      R => '0'
    );
\data_p2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(7),
      Q => \data_p2_reg_n_0_[7]\,
      R => '0'
    );
\data_p2_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(8),
      Q => \data_p2_reg_n_0_[8]\,
      R => '0'
    );
\data_p2_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2_0,
      D => S_AXIS_TDATA(9),
      Q => \data_p2_reg_n_0_[9]\,
      R => '0'
    );
\dc_fu_192[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(0),
      I1 => \dc_fu_192_reg[15]\(0),
      O => \dc_fu_192_reg[13]\(0)
    );
\dc_fu_192[15]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(8),
      I1 => \dc_fu_192_reg[15]\(8),
      O => \dc_fu_192[15]_i_10_n_0\
    );
\dc_fu_192[15]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[15]\,
      I1 => \dc_fu_192_reg[15]\(15),
      O => \dc_fu_192[15]_i_11_n_0\
    );
\dc_fu_192[15]_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[14]\,
      I1 => \dc_fu_192_reg[15]\(14),
      O => \dc_fu_192[15]_i_12_n_0\
    );
\dc_fu_192[15]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[13]\,
      I1 => \dc_fu_192_reg[15]\(13),
      O => \dc_fu_192[15]_i_13_n_0\
    );
\dc_fu_192[15]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[12]\,
      I1 => \dc_fu_192_reg[15]\(12),
      O => \dc_fu_192[15]_i_14_n_0\
    );
\dc_fu_192[15]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[11]\,
      I1 => \dc_fu_192_reg[15]\(11),
      O => \dc_fu_192[15]_i_15_n_0\
    );
\dc_fu_192[15]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[10]\,
      I1 => \dc_fu_192_reg[15]\(10),
      O => \dc_fu_192[15]_i_16_n_0\
    );
\dc_fu_192[15]_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[9]\,
      I1 => \dc_fu_192_reg[15]\(9),
      O => \dc_fu_192[15]_i_17_n_0\
    );
\dc_fu_192[15]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[8]\,
      I1 => \dc_fu_192_reg[15]\(8),
      O => \dc_fu_192[15]_i_18_n_0\
    );
\dc_fu_192[15]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(14),
      I1 => \dc_fu_192_reg[15]\(15),
      O => \dc_fu_192[15]_i_3_n_0\
    );
\dc_fu_192[15]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(13),
      I1 => \dc_fu_192_reg[15]\(14),
      O => \dc_fu_192[15]_i_4_n_0\
    );
\dc_fu_192[15]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(12),
      I1 => \dc_fu_192_reg[15]\(13),
      O => \dc_fu_192[15]_i_5_n_0\
    );
\dc_fu_192[15]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(11),
      I1 => \dc_fu_192_reg[15]\(12),
      O => \dc_fu_192[15]_i_6_n_0\
    );
\dc_fu_192[15]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(10),
      I1 => \dc_fu_192_reg[15]\(11),
      O => \dc_fu_192[15]_i_7_n_0\
    );
\dc_fu_192[15]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \dc_fu_192_reg[15]\(10),
      I1 => \dc_fu_192_reg[15]_i_2_n_0\,
      O => \dc_fu_192[15]_i_8_n_0\
    );
\dc_fu_192[15]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(9),
      I1 => \dc_fu_192_reg[15]\(9),
      O => \dc_fu_192[15]_i_9_n_0\
    );
\dc_fu_192[7]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(0),
      I1 => \dc_fu_192_reg[15]\(0),
      O => \dc_fu_192[7]_i_10_n_0\
    );
\dc_fu_192[7]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[7]\,
      I1 => \dc_fu_192_reg[15]\(7),
      O => \dc_fu_192[7]_i_11_n_0\
    );
\dc_fu_192[7]_i_12\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[6]\,
      I1 => \dc_fu_192_reg[15]\(6),
      O => \dc_fu_192[7]_i_12_n_0\
    );
\dc_fu_192[7]_i_13\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[5]\,
      I1 => \dc_fu_192_reg[15]\(5),
      O => \dc_fu_192[7]_i_13_n_0\
    );
\dc_fu_192[7]_i_14\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[4]\,
      I1 => \dc_fu_192_reg[15]\(4),
      O => \dc_fu_192[7]_i_14_n_0\
    );
\dc_fu_192[7]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[3]\,
      I1 => \dc_fu_192_reg[15]\(3),
      O => \dc_fu_192[7]_i_15_n_0\
    );
\dc_fu_192[7]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[2]\,
      I1 => \dc_fu_192_reg[15]\(2),
      O => \dc_fu_192[7]_i_16_n_0\
    );
\dc_fu_192[7]_i_17\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[1]\,
      I1 => \dc_fu_192_reg[15]\(1),
      O => \dc_fu_192[7]_i_17_n_0\
    );
\dc_fu_192[7]_i_18\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \data_p1_reg_n_0_[0]\,
      I1 => \dc_fu_192_reg[15]\(0),
      O => \dc_fu_192[7]_i_18_n_0\
    );
\dc_fu_192[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(7),
      I1 => \dc_fu_192_reg[15]\(7),
      O => \dc_fu_192[7]_i_3_n_0\
    );
\dc_fu_192[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(6),
      I1 => \dc_fu_192_reg[15]\(6),
      O => \dc_fu_192[7]_i_4_n_0\
    );
\dc_fu_192[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(5),
      I1 => \dc_fu_192_reg[15]\(5),
      O => \dc_fu_192[7]_i_5_n_0\
    );
\dc_fu_192[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(4),
      I1 => \dc_fu_192_reg[15]\(4),
      O => \dc_fu_192[7]_i_6_n_0\
    );
\dc_fu_192[7]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(3),
      I1 => \dc_fu_192_reg[15]\(3),
      O => \dc_fu_192[7]_i_7_n_0\
    );
\dc_fu_192[7]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(2),
      I1 => \dc_fu_192_reg[15]\(2),
      O => \dc_fu_192[7]_i_8_n_0\
    );
\dc_fu_192[7]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => RESIZE(1),
      I1 => \dc_fu_192_reg[15]\(1),
      O => \dc_fu_192[7]_i_9_n_0\
    );
\dc_fu_192_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \dc_fu_192_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_dc_fu_192_reg[15]_i_1_CO_UNCONNECTED\(7),
      CO(6) => \dc_fu_192_reg[15]_i_1_n_1\,
      CO(5) => \dc_fu_192_reg[15]_i_1_n_2\,
      CO(4) => \dc_fu_192_reg[15]_i_1_n_3\,
      CO(3) => \dc_fu_192_reg[15]_i_1_n_4\,
      CO(2) => \dc_fu_192_reg[15]_i_1_n_5\,
      CO(1) => \dc_fu_192_reg[15]_i_1_n_6\,
      CO(0) => \dc_fu_192_reg[15]_i_1_n_7\,
      DI(7) => '0',
      DI(6 downto 3) => \dc_fu_192_reg[15]\(13 downto 10),
      DI(2) => \dc_fu_192_reg[15]_i_2_n_0\,
      DI(1 downto 0) => RESIZE(9 downto 8),
      O(7 downto 0) => \dc_fu_192_reg[13]\(15 downto 8),
      S(7) => \dc_fu_192[15]_i_3_n_0\,
      S(6) => \dc_fu_192[15]_i_4_n_0\,
      S(5) => \dc_fu_192[15]_i_5_n_0\,
      S(4) => \dc_fu_192[15]_i_6_n_0\,
      S(3) => \dc_fu_192[15]_i_7_n_0\,
      S(2) => \dc_fu_192[15]_i_8_n_0\,
      S(1) => \dc_fu_192[15]_i_9_n_0\,
      S(0) => \dc_fu_192[15]_i_10_n_0\
    );
\dc_fu_192_reg[15]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \dc_fu_192_reg[7]_i_2_n_0\,
      CI_TOP => '0',
      CO(7) => \dc_fu_192_reg[15]_i_2_n_0\,
      CO(6) => \dc_fu_192_reg[15]_i_2_n_1\,
      CO(5) => \dc_fu_192_reg[15]_i_2_n_2\,
      CO(4) => \dc_fu_192_reg[15]_i_2_n_3\,
      CO(3) => \dc_fu_192_reg[15]_i_2_n_4\,
      CO(2) => \dc_fu_192_reg[15]_i_2_n_5\,
      CO(1) => \dc_fu_192_reg[15]_i_2_n_6\,
      CO(0) => \dc_fu_192_reg[15]_i_2_n_7\,
      DI(7) => \dc_fu_192_reg[15]\(15),
      DI(6) => \data_p1_reg_n_0_[14]\,
      DI(5) => \data_p1_reg_n_0_[13]\,
      DI(4) => \data_p1_reg_n_0_[12]\,
      DI(3) => \data_p1_reg_n_0_[11]\,
      DI(2) => \data_p1_reg_n_0_[10]\,
      DI(1) => \data_p1_reg_n_0_[9]\,
      DI(0) => \data_p1_reg_n_0_[8]\,
      O(7 downto 0) => RESIZE(9 downto 2),
      S(7) => \dc_fu_192[15]_i_11_n_0\,
      S(6) => \dc_fu_192[15]_i_12_n_0\,
      S(5) => \dc_fu_192[15]_i_13_n_0\,
      S(4) => \dc_fu_192[15]_i_14_n_0\,
      S(3) => \dc_fu_192[15]_i_15_n_0\,
      S(2) => \dc_fu_192[15]_i_16_n_0\,
      S(1) => \dc_fu_192[15]_i_17_n_0\,
      S(0) => \dc_fu_192[15]_i_18_n_0\
    );
\dc_fu_192_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \dc_fu_192_reg[7]_i_1_n_0\,
      CO(6) => \dc_fu_192_reg[7]_i_1_n_1\,
      CO(5) => \dc_fu_192_reg[7]_i_1_n_2\,
      CO(4) => \dc_fu_192_reg[7]_i_1_n_3\,
      CO(3) => \dc_fu_192_reg[7]_i_1_n_4\,
      CO(2) => \dc_fu_192_reg[7]_i_1_n_5\,
      CO(1) => \dc_fu_192_reg[7]_i_1_n_6\,
      CO(0) => \dc_fu_192_reg[7]_i_1_n_7\,
      DI(7 downto 0) => RESIZE(7 downto 0),
      O(7 downto 1) => \dc_fu_192_reg[13]\(7 downto 1),
      O(0) => dc_3_fu_431_p2(0),
      S(7) => \dc_fu_192[7]_i_3_n_0\,
      S(6) => \dc_fu_192[7]_i_4_n_0\,
      S(5) => \dc_fu_192[7]_i_5_n_0\,
      S(4) => \dc_fu_192[7]_i_6_n_0\,
      S(3) => \dc_fu_192[7]_i_7_n_0\,
      S(2) => \dc_fu_192[7]_i_8_n_0\,
      S(1) => \dc_fu_192[7]_i_9_n_0\,
      S(0) => \dc_fu_192[7]_i_10_n_0\
    );
\dc_fu_192_reg[7]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '1',
      CI_TOP => '0',
      CO(7) => \dc_fu_192_reg[7]_i_2_n_0\,
      CO(6) => \dc_fu_192_reg[7]_i_2_n_1\,
      CO(5) => \dc_fu_192_reg[7]_i_2_n_2\,
      CO(4) => \dc_fu_192_reg[7]_i_2_n_3\,
      CO(3) => \dc_fu_192_reg[7]_i_2_n_4\,
      CO(2) => \dc_fu_192_reg[7]_i_2_n_5\,
      CO(1) => \dc_fu_192_reg[7]_i_2_n_6\,
      CO(0) => \dc_fu_192_reg[7]_i_2_n_7\,
      DI(7) => \data_p1_reg_n_0_[7]\,
      DI(6) => \data_p1_reg_n_0_[6]\,
      DI(5) => \data_p1_reg_n_0_[5]\,
      DI(4) => \data_p1_reg_n_0_[4]\,
      DI(3) => \data_p1_reg_n_0_[3]\,
      DI(2) => \data_p1_reg_n_0_[2]\,
      DI(1) => \data_p1_reg_n_0_[1]\,
      DI(0) => \data_p1_reg_n_0_[0]\,
      O(7 downto 6) => RESIZE(1 downto 0),
      O(5 downto 0) => \NLW_dc_fu_192_reg[7]_i_2_O_UNCONNECTED\(5 downto 0),
      S(7) => \dc_fu_192[7]_i_11_n_0\,
      S(6) => \dc_fu_192[7]_i_12_n_0\,
      S(5) => \dc_fu_192[7]_i_13_n_0\,
      S(4) => \dc_fu_192[7]_i_14_n_0\,
      S(3) => \dc_fu_192[7]_i_15_n_0\,
      S(2) => \dc_fu_192[7]_i_16_n_0\,
      S(1) => \dc_fu_192[7]_i_17_n_0\,
      S(0) => \dc_fu_192[7]_i_18_n_0\
    );
\first_half_fu_196[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \first_half_fu_196[0]_i_2_n_0\,
      I2 => first_half_fu_196(0),
      O => \hb_val_2_reg_1936_reg[0]_0\
    );
\first_half_fu_196[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4000400040000000"
    )
        port map (
      I0 => \hb_parity_fu_240_reg[0]\,
      I1 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I2 => \frame_len_fu_220[7]_i_6_n_0\,
      I3 => boundary_reg_1932(0),
      I4 => \state_fu_236_reg[1]_0\,
      I5 => \state_fu_236_reg[0]_1\,
      O => \first_half_fu_196[0]_i_2_n_0\
    );
\frame_len_fu_220[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA8A"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => first_half_fu_196(0),
      I3 => \payload_cnt_fu_204_reg[15]_0\(0),
      O => \rx_bits_fu_232_reg[6]\(0)
    );
\frame_len_fu_220[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^boundary_reg_1932_reg[0]\,
      I1 => \len_idx_fu_224_reg[0]_0\,
      O => \^e\(0)
    );
\frame_len_fu_220[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(0),
      I2 => \payload_cnt_fu_204_reg[15]_0\(1),
      O => \rx_bits_fu_232_reg[6]\(1)
    );
\frame_len_fu_220[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(1),
      I2 => \payload_cnt_fu_204_reg[15]_0\(2),
      O => \rx_bits_fu_232_reg[6]\(2)
    );
\frame_len_fu_220[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(2),
      I2 => \payload_cnt_fu_204_reg[15]_0\(3),
      O => \rx_bits_fu_232_reg[6]\(3)
    );
\frame_len_fu_220[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(3),
      I2 => \payload_cnt_fu_204_reg[15]_0\(4),
      O => \rx_bits_fu_232_reg[6]\(4)
    );
\frame_len_fu_220[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(4),
      I2 => \payload_cnt_fu_204_reg[15]_0\(5),
      O => \rx_bits_fu_232_reg[6]\(5)
    );
\frame_len_fu_220[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(5),
      I2 => \payload_cnt_fu_204_reg[15]_0\(6),
      O => \rx_bits_fu_232_reg[6]\(6)
    );
\frame_len_fu_220[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFF8"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_4_n_0\,
      I1 => armed_fu_200050_out,
      I2 => Q(0),
      I3 => \^e\(0),
      O => \ap_CS_fsm_reg[0]_2\(0)
    );
\frame_len_fu_220[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0400000000000000"
    )
        port map (
      I0 => \frame_len_fu_220[7]_i_4_n_0\,
      I1 => boundary_reg_1932(0),
      I2 => \frame_len_fu_220[7]_i_5_n_0\,
      I3 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I4 => \frame_len_fu_220[7]_i_6_n_0\,
      I5 => \^icmp_ln157_fu_670_p2\(0),
      O => \^boundary_reg_1932_reg[0]\
    );
\frame_len_fu_220[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \frame_len_fu_220_reg[7]\(6),
      I2 => \payload_cnt_fu_204_reg[15]_0\(7),
      O => \rx_bits_fu_232_reg[6]\(7)
    );
\frame_len_fu_220[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"9F9F9FFF"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      I2 => \hb_parity_fu_240_reg[0]\,
      I3 => \state_fu_236_reg[1]_0\,
      I4 => \state_fu_236_reg[0]_1\,
      O => \frame_len_fu_220[7]_i_4_n_0\
    );
\frame_len_fu_220[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFFF"
    )
        port map (
      I0 => \rx_bit_cnt_fu_228_reg[0]_0\(3),
      I1 => \rx_bit_cnt_fu_228_reg[0]_0\(2),
      I2 => \rx_bit_cnt_fu_228_reg[0]_0\(1),
      I3 => \rx_bit_cnt_fu_228_reg[0]_0\(0),
      O => \frame_len_fu_220[7]_i_5_n_0\
    );
\frame_len_fu_220[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \hb_shift_fu_216_reg[30]\,
      O => \frame_len_fu_220[7]_i_6_n_0\
    );
\frame_len_fu_220[7]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \len_idx_fu_224_reg[0]_0\,
      I1 => \^boundary_reg_1932_reg[0]\,
      O => state_fu_236(1)
    );
\hb_parity_fu_240[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"474400CF"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_4_n_0\,
      I1 => armed_fu_200050_out,
      I2 => Q(0),
      I3 => \hb_parity_fu_240[0]_i_2_n_0\,
      I4 => \hb_parity_fu_240_reg[0]\,
      O => \ap_CS_fsm_reg[0]\
    );
\hb_parity_fu_240[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => boundary_reg_1932(0),
      I3 => \hb_shift_fu_216_reg[30]\,
      I4 => Q(1),
      I5 => \^ap_block_pp0_stage0_11001_grp134_in\,
      O => \hb_parity_fu_240[0]_i_2_n_0\
    );
\hb_shift_fu_216[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000008000"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => boundary_reg_1932(0),
      I2 => \hb_shift_fu_216_reg[30]\,
      I3 => Q(1),
      I4 => \state_fu_236_reg[1]_0\,
      I5 => \state_fu_236_reg[0]_1\,
      O => \^boundary_reg_1932_reg[0]_0\
    );
\hb_val_2_reg_1936[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000BEEE"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_2_n_0\,
      I1 => \hb_val_2_reg_1936_reg[0]_1\(5),
      I2 => \hb_val_2_reg_1936[0]_i_3_n_0\,
      I3 => \hb_val_2_reg_1936_reg[0]_1\(4),
      I4 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      O => hb_val_2_fu_567_p2(0)
    );
\hb_val_2_reg_1936[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFEAAAAAAAA"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(4),
      I1 => \hb_val_2_reg_1936_reg[0]_1\(1),
      I2 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I3 => level_fu_437_p2,
      I4 => \hb_val_2_reg_1936_reg[0]_1\(2),
      I5 => \hb_val_2_reg_1936_reg[0]_1\(3),
      O => \hb_val_2_reg_1936[0]_i_2_n_0\
    );
\hb_val_2_reg_1936[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \hb_val_2_reg_1936_reg[0]_1\(3),
      I1 => \hb_val_2_reg_1936_reg[0]_1\(1),
      I2 => \hb_val_2_reg_1936_reg[0]_1\(0),
      I3 => level_fu_437_p2,
      I4 => \hb_val_2_reg_1936_reg[0]_1\(2),
      O => \hb_val_2_reg_1936[0]_i_3_n_0\
    );
\hb_val_2_reg_1936[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A0A0B0BBB0BBB0BB"
    )
        port map (
      I0 => \cnt_fu_244[5]_i_4_n_0\,
      I1 => \cnt_fu_244_reg[1]\(4),
      I2 => \cnt_fu_244[5]_i_3_n_0\,
      I3 => \cnt_fu_244_reg[1]\(5),
      I4 => ap_enable_reg_pp0_iter0,
      I5 => Q(1),
      O => \hb_val_2_reg_1936[0]_i_4_n_0\
    );
\icmp_ln157_reg_1971[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\,
      I1 => \state_fu_236_reg[1]_0\,
      O => \^icmp_ln157_fu_670_p2\(0)
    );
\len_idx_fu_224[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7F0"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_4_n_0\,
      I1 => armed_fu_200050_out,
      I2 => \^boundary_reg_1932_reg[0]\,
      I3 => \len_idx_fu_224_reg[0]_0\,
      O => \len_idx_fu_224_reg[0]\
    );
\level_reg_1921[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => level_fu_437_p2,
      I1 => \^ap_enable_reg_pp0_iter0_reg\,
      I2 => level_reg_1921(0),
      O => \level_reg_1921_reg[0]\
    );
\payload_cnt_fu_204[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(10),
      I1 => \payload_cnt_fu_204_reg[15]_1\(8),
      I2 => \payload_cnt_fu_204_reg[15]_1\(6),
      I3 => \^payload_cnt_fu_204_reg[5]\,
      I4 => \payload_cnt_fu_204_reg[15]_1\(7),
      I5 => \payload_cnt_fu_204_reg[15]_1\(9),
      O => \^payload_cnt_fu_204_reg[15]\(2)
    );
\payload_cnt_fu_204[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(5),
      I1 => \payload_cnt_fu_204_reg[15]_1\(3),
      I2 => \payload_cnt_fu_204_reg[15]_1\(1),
      I3 => \payload_cnt_fu_204_reg[15]_1\(0),
      I4 => \payload_cnt_fu_204_reg[15]_1\(2),
      I5 => \payload_cnt_fu_204_reg[15]_1\(4),
      O => \^payload_cnt_fu_204_reg[5]\
    );
\payload_cnt_fu_204[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => Q(0),
      I1 => \payload_cnt_fu_204[15]_i_4_n_0\,
      I2 => state_fu_236(1),
      O => \ap_CS_fsm_reg[0]_4\(0)
    );
\payload_cnt_fu_204[15]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \frame_len_fu_220_reg[7]\(3),
      I1 => \payload_cnt_fu_204_reg[15]_0\(4),
      I2 => \frame_len_fu_220_reg[7]\(0),
      I3 => \payload_cnt_fu_204_reg[15]_0\(1),
      O => \payload_cnt_fu_204[15]_i_10_n_0\
    );
\payload_cnt_fu_204[15]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFB"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      I2 => \payload_cnt_fu_204_reg[15]_0\(0),
      I3 => \payload_cnt_fu_204_reg[15]_0\(10),
      I4 => \payload_cnt_fu_204_reg[15]_0\(9),
      I5 => \payload_cnt_fu_204_reg[15]_0\(8),
      O => \payload_cnt_fu_204[15]_i_11_n_0\
    );
\payload_cnt_fu_204[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A2"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_5_n_0\,
      I1 => \state_fu_236_reg[0]_1\,
      I2 => \state_fu_236_reg[1]_0\,
      O => \state_fu_236_reg[0]_0\(0)
    );
\payload_cnt_fu_204[15]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(15),
      I1 => \payload_cnt_fu_204_reg[15]_1\(13),
      I2 => \payload_cnt_fu_204_reg[15]_1\(11),
      I3 => \^payload_cnt_fu_204_reg[10]\,
      I4 => \payload_cnt_fu_204_reg[15]_1\(12),
      I5 => \payload_cnt_fu_204_reg[15]_1\(14),
      O => \^payload_cnt_fu_204_reg[15]\(3)
    );
\payload_cnt_fu_204[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001000000000001"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(14),
      I1 => \payload_cnt_fu_204_reg[15]_0\(12),
      I2 => \payload_cnt_fu_204_reg[15]_0\(13),
      I3 => \payload_cnt_fu_204_reg[15]_0\(15),
      I4 => \payload_cnt_fu_204_reg[15]_0\(11),
      I5 => \payload_cnt_fu_204[15]_i_7_n_0\,
      O => \payload_cnt_fu_204[15]_i_4_n_0\
    );
\payload_cnt_fu_204[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000800000"
    )
        port map (
      I0 => Q(1),
      I1 => \hb_shift_fu_216_reg[30]\,
      I2 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I3 => \frame_len_fu_220[7]_i_5_n_0\,
      I4 => boundary_reg_1932(0),
      I5 => \frame_len_fu_220[7]_i_4_n_0\,
      O => \payload_cnt_fu_204[15]_i_5_n_0\
    );
\payload_cnt_fu_204[15]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(10),
      I1 => \payload_cnt_fu_204_reg[15]_1\(8),
      I2 => \payload_cnt_fu_204_reg[15]_1\(6),
      I3 => \^payload_cnt_fu_204_reg[5]\,
      I4 => \payload_cnt_fu_204_reg[15]_1\(7),
      I5 => \payload_cnt_fu_204_reg[15]_1\(9),
      O => \^payload_cnt_fu_204_reg[10]\
    );
\payload_cnt_fu_204[15]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000008"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_8_n_0\,
      I1 => \payload_cnt_fu_204[15]_i_9_n_0\,
      I2 => \payload_cnt_fu_204_reg[15]_0\(6),
      I3 => \frame_len_fu_220_reg[7]\(5),
      I4 => \payload_cnt_fu_204[15]_i_10_n_0\,
      I5 => \payload_cnt_fu_204[15]_i_11_n_0\,
      O => \payload_cnt_fu_204[15]_i_7_n_0\
    );
\payload_cnt_fu_204[15]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \frame_len_fu_220_reg[7]\(2),
      I1 => \payload_cnt_fu_204_reg[15]_0\(3),
      I2 => \payload_cnt_fu_204_reg[15]_0\(2),
      I3 => \frame_len_fu_220_reg[7]\(1),
      I4 => \payload_cnt_fu_204_reg[15]_0\(7),
      I5 => \frame_len_fu_220_reg[7]\(6),
      O => \payload_cnt_fu_204[15]_i_8_n_0\
    );
\payload_cnt_fu_204[15]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(5),
      I1 => \frame_len_fu_220_reg[7]\(4),
      O => \payload_cnt_fu_204[15]_i_9_n_0\
    );
\payload_cnt_fu_204[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(8),
      I1 => \payload_cnt_fu_204_reg[15]_1\(6),
      I2 => \^payload_cnt_fu_204_reg[5]\,
      I3 => \payload_cnt_fu_204_reg[15]_1\(7),
      O => \^payload_cnt_fu_204_reg[15]\(0)
    );
\payload_cnt_fu_204[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(9),
      I1 => \payload_cnt_fu_204_reg[15]_1\(7),
      I2 => \^payload_cnt_fu_204_reg[5]\,
      I3 => \payload_cnt_fu_204_reg[15]_1\(6),
      I4 => \payload_cnt_fu_204_reg[15]_1\(8),
      O => \^payload_cnt_fu_204_reg[15]\(1)
    );
\payload_cnt_load_reg_1975[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => \hb_shift_fu_216_reg[30]\,
      I2 => Q(1),
      O => ap_enable_reg_pp0_iter1_reg(0)
    );
\pre_run_fu_208[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"2A"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_5_n_0\,
      I1 => \pre_run_fu_208[3]_i_2_n_0\,
      I2 => \pre_run_fu_208_reg[7]\(0),
      O => \pre_run_fu_208_reg[6]\(0)
    );
\pre_run_fu_208[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"28AA"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_5_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(1),
      I2 => \pre_run_fu_208_reg[7]\(0),
      I3 => \pre_run_fu_208[3]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(1)
    );
\pre_run_fu_208[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2888AAAA"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_5_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(2),
      I2 => \pre_run_fu_208_reg[7]\(0),
      I3 => \pre_run_fu_208_reg[7]\(1),
      I4 => \pre_run_fu_208[3]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(2)
    );
\pre_run_fu_208[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"28888888AAAAAAAA"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_5_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(3),
      I2 => \pre_run_fu_208_reg[7]\(2),
      I3 => \pre_run_fu_208_reg[7]\(1),
      I4 => \pre_run_fu_208_reg[7]\(0),
      I5 => \pre_run_fu_208[3]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(3)
    );
\pre_run_fu_208[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"7F"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(7),
      I1 => \pre_run_fu_208[7]_i_6_n_0\,
      I2 => \pre_run_fu_208_reg[7]\(6),
      O => \pre_run_fu_208[3]_i_2_n_0\
    );
\pre_run_fu_208[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0000006F60FFFF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \pre_run_fu_208[7]_i_4_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(4),
      I4 => armed_fu_200050_out,
      I5 => \pre_run_fu_208[4]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(4)
    );
\pre_run_fu_208[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"007FFF00"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(6),
      I1 => \pre_run_fu_208_reg[7]\(5),
      I2 => \pre_run_fu_208_reg[7]\(7),
      I3 => \pre_run_fu_208[4]_i_3_n_0\,
      I4 => \pre_run_fu_208_reg[7]\(4),
      O => \pre_run_fu_208[4]_i_2_n_0\
    );
\pre_run_fu_208[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(2),
      I1 => \pre_run_fu_208_reg[7]\(1),
      I2 => \pre_run_fu_208_reg[7]\(0),
      I3 => \pre_run_fu_208_reg[7]\(3),
      O => \pre_run_fu_208[4]_i_3_n_0\
    );
\pre_run_fu_208[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0000006F60FFFF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \pre_run_fu_208[7]_i_4_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(5),
      I4 => armed_fu_200050_out,
      I5 => \pre_run_fu_208[5]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(5)
    );
\pre_run_fu_208[5]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"700F"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(6),
      I1 => \pre_run_fu_208_reg[7]\(7),
      I2 => \pre_run_fu_208[5]_i_3_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(5),
      O => \pre_run_fu_208[5]_i_2_n_0\
    );
\pre_run_fu_208[5]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(4),
      I1 => \pre_run_fu_208_reg[7]\(3),
      I2 => \pre_run_fu_208_reg[7]\(0),
      I3 => \pre_run_fu_208_reg[7]\(1),
      I4 => \pre_run_fu_208_reg[7]\(2),
      O => \pre_run_fu_208[5]_i_3_n_0\
    );
\pre_run_fu_208[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0F0000006F60FFFF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \pre_run_fu_208[7]_i_4_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(6),
      I4 => armed_fu_200050_out,
      I5 => \pre_run_fu_208[6]_i_2_n_0\,
      O => \pre_run_fu_208_reg[6]\(6)
    );
\pre_run_fu_208[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"43"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(7),
      I1 => \pre_run_fu_208[7]_i_6_n_0\,
      I2 => \pre_run_fu_208_reg[7]\(6),
      O => \pre_run_fu_208[6]_i_2_n_0\
    );
\pre_run_fu_208[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8888FFF8"
    )
        port map (
      I0 => armed_fu_200050_out,
      I1 => \rx_bits_fu_232[6]_i_4_n_0\,
      I2 => Q(0),
      I3 => \^boundary_reg_1932_reg[0]_0\,
      I4 => \^hb_shift_fu_216_reg[0]\(0),
      O => \ap_CS_fsm_reg[0]_1\(0)
    );
\pre_run_fu_208[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AEEAAAAA"
    )
        port map (
      I0 => armed_fu_200050_out,
      I1 => \pre_run_fu_208[7]_i_4_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(0),
      I3 => hb_shift_1_fu_877_p3(0),
      I4 => \^ap_block_pp0_stage0_11001_grp134_in\,
      O => \^hb_shift_fu_216_reg[0]\(0)
    );
\pre_run_fu_208[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA80"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_5_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(6),
      I2 => \pre_run_fu_208[7]_i_6_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(7),
      O => \pre_run_fu_208_reg[6]\(7)
    );
\pre_run_fu_208[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10000000"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => Q(1),
      I3 => \hb_shift_fu_216_reg[30]\,
      I4 => boundary_reg_1932(0),
      O => \pre_run_fu_208[7]_i_4_n_0\
    );
\pre_run_fu_208[7]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2EE2FFFF"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(7),
      I1 => \pre_run_fu_208[7]_i_4_n_0\,
      I2 => hb_shift_1_fu_877_p3(0),
      I3 => \hb_shift_1_fu_877_p3__0\(0),
      I4 => armed_fu_200050_out,
      O => \pre_run_fu_208[7]_i_5_n_0\
    );
\pre_run_fu_208[7]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(5),
      I1 => \pre_run_fu_208_reg[7]\(2),
      I2 => \pre_run_fu_208_reg[7]\(1),
      I3 => \pre_run_fu_208_reg[7]\(0),
      I4 => \pre_run_fu_208_reg[7]\(3),
      I5 => \pre_run_fu_208_reg[7]\(4),
      O => \pre_run_fu_208[7]_i_6_n_0\
    );
\prev_level_reg_278[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80800000FF807F00"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => \hb_shift_fu_216_reg[30]\,
      I2 => Q(1),
      I3 => \prev_level_reg_278_reg[0]\,
      I4 => level_reg_1921(0),
      I5 => Q(0),
      O => ap_enable_reg_pp0_iter1_reg_0
    );
\rx_bit_cnt_fu_228[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F3E2"
    )
        port map (
      I0 => Q(0),
      I1 => armed_fu_200050_out,
      I2 => \rx_bits_fu_232[6]_i_4_n_0\,
      I3 => \payload_cnt_fu_204[15]_i_5_n_0\,
      O => \ap_CS_fsm_reg[0]_3\(0)
    );
\rx_bit_cnt_fu_228[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000FF7F"
    )
        port map (
      I0 => \rx_bit_cnt_fu_228_reg[0]_0\(0),
      I1 => \rx_bit_cnt_fu_228_reg[0]_0\(1),
      I2 => \rx_bit_cnt_fu_228_reg[0]_0\(2),
      I3 => \rx_bit_cnt_fu_228_reg[0]_0\(3),
      I4 => \rx_bit_cnt_fu_228[3]_i_4_n_0\,
      O => \rx_bit_cnt_fu_228_reg[0]\(0)
    );
\rx_bit_cnt_fu_228[3]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF1F1FFFFFFFFFFF"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \hb_parity_fu_240_reg[0]\,
      I3 => first_half_fu_196(0),
      I4 => hb_shift_1_fu_877_p3(0),
      I5 => \rx_bits_fu_232[6]_i_5_n_0\,
      O => \rx_bit_cnt_fu_228[3]_i_4_n_0\
    );
\rx_bits_2_reg_1962[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => Q(1),
      I1 => \^ap_block_pp0_stage0_11001_grp134_in\,
      O => p_35_in
    );
\rx_bits_fu_232[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EA"
    )
        port map (
      I0 => Q(0),
      I1 => armed_fu_200050_out,
      I2 => \rx_bits_fu_232[6]_i_4_n_0\,
      O => \ap_CS_fsm_reg[0]_2\(1)
    );
\rx_bits_fu_232[6]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEFEEFFEF"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_22_n_0\,
      I1 => \rx_bits_fu_232[6]_i_23_n_0\,
      I2 => \rx_bits_fu_232[6]_i_24_n_0\,
      I3 => \rx_bits_fu_232[6]_i_25_n_0\,
      I4 => \rx_bits_fu_232[6]_i_26_n_0\,
      I5 => \rx_bits_fu_232[6]_i_27_n_0\,
      O => \rx_bits_fu_232[6]_i_10_n_0\
    );
\rx_bits_fu_232[6]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B2FFFFB2"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_17_n_0\,
      I1 => \rx_bits_fu_232[6]_i_18_n_0\,
      I2 => \rx_bits_fu_232[6]_i_19_n_0\,
      I3 => \rx_bits_fu_232[6]_i_20_n_0\,
      I4 => \rx_bits_fu_232[6]_i_21_n_0\,
      O => \rx_bits_fu_232[6]_i_11_n_0\
    );
\rx_bits_fu_232[6]_i_12\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_24_n_0\,
      I1 => \rx_bits_fu_232[6]_i_25_n_0\,
      I2 => \rx_bits_fu_232[6]_i_26_n_0\,
      O => \rx_bits_fu_232[6]_i_12_n_0\
    );
\rx_bits_fu_232[6]_i_13\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B24D4DB2"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \hb_shift_1_fu_877_p3__0\(2),
      I3 => \rx_bits_fu_232[6]_i_28_n_0\,
      I4 => \rx_bits_fu_232[6]_i_29_n_0\,
      O => \rx_bits_fu_232[6]_i_13_n_0\
    );
\rx_bits_fu_232[6]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9600009600969600"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_30_n_0\,
      I1 => \rx_bits_fu_232[6]_i_31_n_0\,
      I2 => \rx_bits_fu_232[6]_i_32_n_0\,
      I3 => \rx_bits_fu_232[6]_i_18_n_0\,
      I4 => \rx_bits_fu_232[6]_i_19_n_0\,
      I5 => \rx_bits_fu_232[6]_i_17_n_0\,
      O => \rx_bits_fu_232[6]_i_14_n_0\
    );
\rx_bits_fu_232[6]_i_15\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      O => \rx_bits_fu_232[6]_i_15_n_0\
    );
\rx_bits_fu_232[6]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"95555555"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(4),
      I1 => \pre_run_fu_208_reg[7]\(3),
      I2 => \pre_run_fu_208_reg[7]\(0),
      I3 => \pre_run_fu_208_reg[7]\(1),
      I4 => \pre_run_fu_208_reg[7]\(2),
      O => \rx_bits_fu_232[6]_i_16_n_0\
    );
\rx_bits_fu_232[6]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6996"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(18),
      I1 => \hb_shift_1_fu_877_p3__0\(15),
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      I3 => \rx_bits_fu_232[6]_i_33_n_0\,
      O => \rx_bits_fu_232[6]_i_17_n_0\
    );
\rx_bits_fu_232[6]_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96696996"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(25),
      I1 => \hb_shift_1_fu_877_p3__0\(21),
      I2 => \hb_shift_1_fu_877_p3__0\(27),
      I3 => \hb_shift_1_fu_877_p3__0\(13),
      I4 => \hb_shift_1_fu_877_p3__0\(29),
      O => \rx_bits_fu_232[6]_i_18_n_0\
    );
\rx_bits_fu_232[6]_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96696996"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_34_n_0\,
      I1 => \rx_bits_fu_232[6]_i_35_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(8),
      I3 => \hb_shift_1_fu_877_p3__0\(10),
      I4 => \hb_shift_1_fu_877_p3__0\(1),
      O => \rx_bits_fu_232[6]_i_19_n_0\
    );
\rx_bits_fu_232[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2800280028000000"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_5_n_0\,
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => first_half_fu_196(0),
      I3 => \hb_parity_fu_240_reg[0]\,
      I4 => \state_fu_236_reg[1]_0\,
      I5 => \state_fu_236_reg[0]_1\,
      O => \hb_val_2_reg_1936_reg[0]\(0)
    );
\rx_bits_fu_232[6]_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"17717117"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(29),
      I1 => \hb_shift_1_fu_877_p3__0\(13),
      I2 => \hb_shift_1_fu_877_p3__0\(27),
      I3 => \hb_shift_1_fu_877_p3__0\(21),
      I4 => \hb_shift_1_fu_877_p3__0\(25),
      O => \rx_bits_fu_232[6]_i_20_n_0\
    );
\rx_bits_fu_232[6]_i_21\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"006969FF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(30),
      I1 => \hb_shift_1_fu_877_p3__0\(23),
      I2 => \hb_shift_1_fu_877_p3__0\(28),
      I3 => \rx_bits_fu_232[6]_i_30_n_0\,
      I4 => \rx_bits_fu_232[6]_i_31_n_0\,
      O => \rx_bits_fu_232[6]_i_21_n_0\
    );
\rx_bits_fu_232[6]_i_22\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8A08"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_36_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(25),
      I2 => \hb_shift_1_fu_877_p3__0\(21),
      I3 => \hb_shift_1_fu_877_p3__0\(27),
      O => \rx_bits_fu_232[6]_i_22_n_0\
    );
\rx_bits_fu_232[6]_i_23\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFEFCEFFEF"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_28_n_0\,
      I1 => \rx_bits_fu_232[6]_i_37_n_0\,
      I2 => \rx_bits_fu_232[6]_i_38_n_0\,
      I3 => \rx_bits_fu_232[6]_i_39_n_0\,
      I4 => \rx_bits_fu_232[6]_i_40_n_0\,
      I5 => \rx_bits_fu_232[6]_i_41_n_0\,
      O => \rx_bits_fu_232[6]_i_23_n_0\
    );
\rx_bits_fu_232[6]_i_24\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF696900"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(1),
      I1 => \hb_shift_1_fu_877_p3__0\(10),
      I2 => \hb_shift_1_fu_877_p3__0\(8),
      I3 => \rx_bits_fu_232[6]_i_35_n_0\,
      I4 => \rx_bits_fu_232[6]_i_34_n_0\,
      O => \rx_bits_fu_232[6]_i_24_n_0\
    );
\rx_bits_fu_232[6]_i_25\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8AA8A88A"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_42_n_0\,
      I1 => \rx_bits_fu_232[6]_i_43_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      I3 => \hb_shift_1_fu_877_p3__0\(15),
      I4 => \hb_shift_1_fu_877_p3__0\(18),
      O => \rx_bits_fu_232[6]_i_25_n_0\
    );
\rx_bits_fu_232[6]_i_26\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9A59"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_44_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(25),
      I2 => \hb_shift_1_fu_877_p3__0\(21),
      I3 => \hb_shift_1_fu_877_p3__0\(27),
      O => \rx_bits_fu_232[6]_i_26_n_0\
    );
\rx_bits_fu_232[6]_i_27\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B2B2B200"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \hb_shift_1_fu_877_p3__0\(2),
      I3 => \rx_bits_fu_232[6]_i_28_n_0\,
      I4 => \rx_bits_fu_232[6]_i_29_n_0\,
      O => \rx_bits_fu_232[6]_i_27_n_0\
    );
\rx_bits_fu_232[6]_i_28\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B24D4DB2"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(22),
      I1 => \hb_shift_1_fu_877_p3__0\(19),
      I2 => \hb_shift_1_fu_877_p3__0\(20),
      I3 => \rx_bits_fu_232[6]_i_45_n_0\,
      I4 => \rx_bits_fu_232[6]_i_46_n_0\,
      O => \rx_bits_fu_232[6]_i_28_n_0\
    );
\rx_bits_fu_232[6]_i_29\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"66969699"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_40_n_0\,
      I1 => \rx_bits_fu_232[6]_i_39_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(7),
      I3 => \hb_shift_1_fu_877_p3__0\(14),
      I4 => \hb_shift_1_fu_877_p3__0\(12),
      O => \rx_bits_fu_232[6]_i_29_n_0\
    );
\rx_bits_fu_232[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A0A0A080"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => \rx_bits_fu_232[6]_i_6_n_0\,
      I2 => \pre_run_fu_208[7]_i_4_n_0\,
      I3 => \rx_bits_fu_232[6]_i_7_n_0\,
      I4 => \rx_bits_fu_232[6]_i_8_n_0\,
      O => armed_fu_200050_out
    );
\rx_bits_fu_232[6]_i_30\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(20),
      I1 => \hb_shift_1_fu_877_p3__0\(19),
      I2 => \hb_shift_1_fu_877_p3__0\(22),
      O => \rx_bits_fu_232[6]_i_30_n_0\
    );
\rx_bits_fu_232[6]_i_31\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(24),
      I1 => \hb_shift_1_fu_877_p3__0\(17),
      I2 => \hb_shift_1_fu_877_p3__0\(26),
      O => \rx_bits_fu_232[6]_i_31_n_0\
    );
\rx_bits_fu_232[6]_i_32\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(30),
      I1 => \hb_shift_1_fu_877_p3__0\(23),
      I2 => \hb_shift_1_fu_877_p3__0\(28),
      O => \rx_bits_fu_232[6]_i_32_n_0\
    );
\rx_bits_fu_232[6]_i_33\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669969669"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(7),
      I1 => \hb_shift_1_fu_877_p3__0\(12),
      I2 => \hb_shift_1_fu_877_p3__0\(14),
      I3 => \hb_shift_1_fu_877_p3__0\(11),
      I4 => \hb_shift_1_fu_877_p3__0\(9),
      I5 => \hb_shift_1_fu_877_p3__0\(5),
      O => \rx_bits_fu_232[6]_i_33_n_0\
    );
\rx_bits_fu_232[6]_i_34\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(2),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => hb_shift_1_fu_877_p3(0),
      O => \rx_bits_fu_232[6]_i_34_n_0\
    );
\rx_bits_fu_232[6]_i_35\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(4),
      I1 => \hb_shift_1_fu_877_p3__0\(6),
      I2 => \hb_shift_1_fu_877_p3__0\(3),
      O => \rx_bits_fu_232[6]_i_35_n_0\
    );
\rx_bits_fu_232[6]_i_36\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF171717FFFFFF17"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(17),
      I1 => \hb_shift_1_fu_877_p3__0\(26),
      I2 => \hb_shift_1_fu_877_p3__0\(24),
      I3 => \hb_shift_1_fu_877_p3__0\(30),
      I4 => \hb_shift_1_fu_877_p3__0\(23),
      I5 => \hb_shift_1_fu_877_p3__0\(28),
      O => \rx_bits_fu_232[6]_i_36_n_0\
    );
\rx_bits_fu_232[6]_i_37\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"B2B2B200"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(22),
      I1 => \hb_shift_1_fu_877_p3__0\(19),
      I2 => \hb_shift_1_fu_877_p3__0\(20),
      I3 => \rx_bits_fu_232[6]_i_45_n_0\,
      I4 => \rx_bits_fu_232[6]_i_46_n_0\,
      O => \rx_bits_fu_232[6]_i_37_n_0\
    );
\rx_bits_fu_232[6]_i_38\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"71"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(12),
      I1 => \hb_shift_1_fu_877_p3__0\(14),
      I2 => \hb_shift_1_fu_877_p3__0\(7),
      O => \rx_bits_fu_232[6]_i_38_n_0\
    );
\rx_bits_fu_232[6]_i_39\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4D"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(1),
      I1 => \hb_shift_1_fu_877_p3__0\(8),
      I2 => \hb_shift_1_fu_877_p3__0\(10),
      O => \rx_bits_fu_232[6]_i_39_n_0\
    );
\rx_bits_fu_232[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0001011100000001"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_9_n_0\,
      I1 => \rx_bits_fu_232[6]_i_10_n_0\,
      I2 => \rx_bits_fu_232[6]_i_11_n_0\,
      I3 => \rx_bits_fu_232[6]_i_12_n_0\,
      I4 => \rx_bits_fu_232[6]_i_13_n_0\,
      I5 => \rx_bits_fu_232[6]_i_14_n_0\,
      O => \rx_bits_fu_232[6]_i_4_n_0\
    );
\rx_bits_fu_232[6]_i_40\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B2"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(6),
      I1 => \hb_shift_1_fu_877_p3__0\(3),
      I2 => \hb_shift_1_fu_877_p3__0\(4),
      O => \rx_bits_fu_232[6]_i_40_n_0\
    );
\rx_bits_fu_232[6]_i_41\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EAEEAAEA"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_47_n_0\,
      I1 => \rx_bits_fu_232[6]_i_45_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      I3 => \hb_shift_1_fu_877_p3__0\(15),
      I4 => \hb_shift_1_fu_877_p3__0\(18),
      O => \rx_bits_fu_232[6]_i_41_n_0\
    );
\rx_bits_fu_232[6]_i_42\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"69FFFF69FF6969FF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(5),
      I1 => \hb_shift_1_fu_877_p3__0\(9),
      I2 => \hb_shift_1_fu_877_p3__0\(11),
      I3 => \hb_shift_1_fu_877_p3__0\(14),
      I4 => \hb_shift_1_fu_877_p3__0\(12),
      I5 => \hb_shift_1_fu_877_p3__0\(7),
      O => \rx_bits_fu_232[6]_i_42_n_0\
    );
\rx_bits_fu_232[6]_i_43\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0069690069000069"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(5),
      I1 => \hb_shift_1_fu_877_p3__0\(9),
      I2 => \hb_shift_1_fu_877_p3__0\(11),
      I3 => \hb_shift_1_fu_877_p3__0\(14),
      I4 => \hb_shift_1_fu_877_p3__0\(12),
      I5 => \hb_shift_1_fu_877_p3__0\(7),
      O => \rx_bits_fu_232[6]_i_43_n_0\
    );
\rx_bits_fu_232[6]_i_44\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D4D4D42BD42B2B2B"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(28),
      I1 => \hb_shift_1_fu_877_p3__0\(23),
      I2 => \hb_shift_1_fu_877_p3__0\(30),
      I3 => \hb_shift_1_fu_877_p3__0\(24),
      I4 => \hb_shift_1_fu_877_p3__0\(26),
      I5 => \hb_shift_1_fu_877_p3__0\(17),
      O => \rx_bits_fu_232[6]_i_44_n_0\
    );
\rx_bits_fu_232[6]_i_45\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(9),
      I1 => \hb_shift_1_fu_877_p3__0\(5),
      I2 => \hb_shift_1_fu_877_p3__0\(11),
      O => \rx_bits_fu_232[6]_i_45_n_0\
    );
\rx_bits_fu_232[6]_i_46\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B2"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(16),
      I1 => \hb_shift_1_fu_877_p3__0\(15),
      I2 => \hb_shift_1_fu_877_p3__0\(18),
      O => \rx_bits_fu_232[6]_i_46_n_0\
    );
\rx_bits_fu_232[6]_i_47\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1700000017171700"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(17),
      I1 => \hb_shift_1_fu_877_p3__0\(26),
      I2 => \hb_shift_1_fu_877_p3__0\(24),
      I3 => \hb_shift_1_fu_877_p3__0\(30),
      I4 => \hb_shift_1_fu_877_p3__0\(23),
      I5 => \hb_shift_1_fu_877_p3__0\(28),
      O => \rx_bits_fu_232[6]_i_47_n_0\
    );
\rx_bits_fu_232[6]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I1 => Q(1),
      I2 => \hb_shift_fu_216_reg[30]\,
      I3 => boundary_reg_1932(0),
      O => \rx_bits_fu_232[6]_i_5_n_0\
    );
\rx_bits_fu_232[6]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F3F3E2A273F3E2A2"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(6),
      I1 => \pre_run_fu_208[7]_i_4_n_0\,
      I2 => \rx_bits_fu_232[6]_i_15_n_0\,
      I3 => \pre_run_fu_208[5]_i_3_n_0\,
      I4 => \pre_run_fu_208_reg[7]\(5),
      I5 => \pre_run_fu_208_reg[7]\(7),
      O => \rx_bits_fu_232[6]_i_6_n_0\
    );
\rx_bits_fu_232[6]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8808080808080808"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_15_n_0\,
      I1 => \pre_run_fu_208[7]_i_4_n_0\,
      I2 => \rx_bits_fu_232[6]_i_16_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(7),
      I4 => \pre_run_fu_208[7]_i_6_n_0\,
      I5 => \pre_run_fu_208_reg[7]\(6),
      O => \rx_bits_fu_232[6]_i_7_n_0\
    );
\rx_bits_fu_232[6]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEEEAAAAEEEEEEEE"
    )
        port map (
      I0 => \armed_fu_200_reg[0]_0\,
      I1 => \pre_run_fu_208_reg[7]\(7),
      I2 => \pre_run_fu_208[7]_i_6_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(6),
      I4 => \rx_bits_fu_232[6]_i_15_n_0\,
      I5 => \pre_run_fu_208[7]_i_4_n_0\,
      O => \rx_bits_fu_232[6]_i_8_n_0\
    );
\rx_bits_fu_232[6]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFB2B200"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_17_n_0\,
      I1 => \rx_bits_fu_232[6]_i_18_n_0\,
      I2 => \rx_bits_fu_232[6]_i_19_n_0\,
      I3 => \rx_bits_fu_232[6]_i_20_n_0\,
      I4 => \rx_bits_fu_232[6]_i_21_n_0\,
      O => \rx_bits_fu_232[6]_i_9_n_0\
    );
\state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF77C000"
    )
        port map (
      I0 => \^ap_enable_reg_pp0_iter0_reg\,
      I1 => state(1),
      I2 => \^ack_in_t_reg_0\,
      I3 => S_AXIS_TVALID,
      I4 => vld_out,
      O => \state[0]_i_1_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AEFF"
    )
        port map (
      I0 => \^ap_enable_reg_pp0_iter0_reg\,
      I1 => state(1),
      I2 => S_AXIS_TVALID,
      I3 => vld_out,
      O => \state[1]_i_1_n_0\
    );
\state_fu_236[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEE2EEE2E2E20000"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\,
      I1 => \state_fu_236[1]_i_2_n_0\,
      I2 => \^e\(0),
      I3 => \rx_bits_fu_232[6]_i_4_n_0\,
      I4 => \state_fu_236[0]_i_2_n_0\,
      I5 => armed_fu_200050_out,
      O => \state_fu_236_reg[0]\
    );
\state_fu_236[0]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236[1]_i_3_n_0\,
      O => \state_fu_236[0]_i_2_n_0\
    );
\state_fu_236[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000054040004"
    )
        port map (
      I0 => armed_fu_200050_out,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236[1]_i_2_n_0\,
      I3 => state_fu_236(1),
      I4 => \payload_cnt_fu_204[15]_i_4_n_0\,
      I5 => \state_fu_236[1]_i_3_n_0\,
      O => \state_fu_236_reg[1]\
    );
\state_fu_236[1]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000800080000000"
    )
        port map (
      I0 => \hb_parity_fu_240_reg[0]\,
      I1 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I2 => \frame_len_fu_220[7]_i_6_n_0\,
      I3 => boundary_reg_1932(0),
      I4 => \state_fu_236_reg[1]_0\,
      I5 => \state_fu_236_reg[0]_1\,
      O => \state_fu_236[1]_i_10_n_0\
    );
\state_fu_236[1]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000045004545"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_8_n_0\,
      I1 => \pre_run_fu_208[4]_i_2_n_0\,
      I2 => \state_fu_236[1]_i_16_n_0\,
      I3 => \pre_run_fu_208[7]_i_4_n_0\,
      I4 => \pre_run_fu_208_reg[7]\(4),
      I5 => \rx_bits_fu_232[6]_i_6_n_0\,
      O => \state_fu_236[1]_i_11_n_0\
    );
\state_fu_236[1]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEFFFFFFFFFFFFF"
    )
        port map (
      I0 => \^icmp_ln157_fu_670_p2\(0),
      I1 => \frame_len_fu_220[7]_i_4_n_0\,
      I2 => boundary_reg_1932(0),
      I3 => \frame_len_fu_220[7]_i_5_n_0\,
      I4 => \^ap_block_pp0_stage0_11001_grp134_in\,
      I5 => \frame_len_fu_220[7]_i_6_n_0\,
      O => \state_fu_236[1]_i_12_n_0\
    );
\state_fu_236[1]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFF96F6FF6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(5),
      I1 => \payload_cnt_fu_204_reg[15]_0\(5),
      I2 => \payload_cnt_fu_204_reg[15]_0\(4),
      I3 => \state_fu_236[1]_i_17_n_0\,
      I4 => \payload_cnt_fu_204_reg[15]_1\(4),
      I5 => \state_fu_236[1]_i_18_n_0\,
      O => \state_fu_236[1]_i_13_n_0\
    );
\state_fu_236[1]_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E77BBDDE"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(6),
      I1 => \payload_cnt_fu_204_reg[15]_1\(7),
      I2 => \^payload_cnt_fu_204_reg[5]\,
      I3 => \payload_cnt_fu_204_reg[15]_1\(6),
      I4 => \payload_cnt_fu_204_reg[15]_0\(7),
      O => \state_fu_236[1]_i_14_n_0\
    );
\state_fu_236[1]_i_15\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(12),
      I1 => \^payload_cnt_fu_204_reg[10]\,
      I2 => \payload_cnt_fu_204_reg[15]_1\(11),
      O => \state_fu_236[1]_i_15_n_0\
    );
\state_fu_236[1]_i_16\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \pre_run_fu_208[7]_i_4_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => hb_shift_1_fu_877_p3(0),
      O => \state_fu_236[1]_i_16_n_0\
    );
\state_fu_236[1]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_1\(3),
      I1 => \payload_cnt_fu_204_reg[15]_1\(1),
      I2 => \payload_cnt_fu_204_reg[15]_1\(0),
      I3 => \payload_cnt_fu_204_reg[15]_1\(2),
      O => \state_fu_236[1]_i_17_n_0\
    );
\state_fu_236[1]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EBBBBBBBBEEEEEEE"
    )
        port map (
      I0 => \state_fu_236[1]_i_19_n_0\,
      I1 => \payload_cnt_fu_204_reg[15]_1\(3),
      I2 => \payload_cnt_fu_204_reg[15]_1\(1),
      I3 => \payload_cnt_fu_204_reg[15]_1\(0),
      I4 => \payload_cnt_fu_204_reg[15]_1\(2),
      I5 => \payload_cnt_fu_204_reg[15]_0\(3),
      O => \state_fu_236[1]_i_18_n_0\
    );
\state_fu_236[1]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FE7FDFBFEFF7FDFB"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(1),
      I1 => \payload_cnt_fu_204_reg[15]_0\(0),
      I2 => \payload_cnt_fu_204_reg[15]_1\(2),
      I3 => \payload_cnt_fu_204_reg[15]_1\(0),
      I4 => \payload_cnt_fu_204_reg[15]_1\(1),
      I5 => \payload_cnt_fu_204_reg[15]_0\(2),
      O => \state_fu_236[1]_i_19_n_0\
    );
\state_fu_236[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAAAAAAAAAAB"
    )
        port map (
      I0 => \state_fu_236[1]_i_4_n_0\,
      I1 => \state_fu_236[1]_i_5_n_0\,
      I2 => \state_fu_236[1]_i_6_n_0\,
      I3 => \state_fu_236[1]_i_7_n_0\,
      I4 => \state_fu_236[1]_i_8_n_0\,
      I5 => \state_fu_236[1]_i_9_n_0\,
      O => \state_fu_236[1]_i_2_n_0\
    );
\state_fu_236[1]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFF90FF90FF90"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      I2 => \state_fu_236[1]_i_10_n_0\,
      I3 => Q(0),
      I4 => \state_fu_236[1]_i_11_n_0\,
      I5 => \^boundary_reg_1932_reg[0]_0\,
      O => \state_fu_236[1]_i_3_n_0\
    );
\state_fu_236[1]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^boundary_reg_1932_reg[0]\,
      I1 => armed_fu_200050_out,
      O => \state_fu_236[1]_i_4_n_0\
    );
\state_fu_236[1]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(15),
      I1 => \^payload_cnt_fu_204_reg[15]\(3),
      O => \state_fu_236[1]_i_5_n_0\
    );
\state_fu_236[1]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EFFEFFFFFFFFEFFE"
    )
        port map (
      I0 => \state_fu_236[1]_i_12_n_0\,
      I1 => \state_fu_236[1]_i_13_n_0\,
      I2 => \payload_cnt_fu_204_reg[15]_0\(8),
      I3 => \^payload_cnt_fu_204_reg[15]\(0),
      I4 => \^payload_cnt_fu_204_reg[15]\(2),
      I5 => \payload_cnt_fu_204_reg[15]_0\(10),
      O => \state_fu_236[1]_i_6_n_0\
    );
\state_fu_236[1]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BE"
    )
        port map (
      I0 => \state_fu_236[1]_i_14_n_0\,
      I1 => \^payload_cnt_fu_204_reg[15]\(1),
      I2 => \payload_cnt_fu_204_reg[15]_0\(9),
      O => \state_fu_236[1]_i_7_n_0\
    );
\state_fu_236[1]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D6BFBFD6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(11),
      I1 => \^payload_cnt_fu_204_reg[10]\,
      I2 => \payload_cnt_fu_204_reg[15]_1\(11),
      I3 => \payload_cnt_fu_204_reg[15]_0\(12),
      I4 => \payload_cnt_fu_204_reg[15]_1\(12),
      O => \state_fu_236[1]_i_8_n_0\
    );
\state_fu_236[1]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E77BBDDE"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]_0\(13),
      I1 => \payload_cnt_fu_204_reg[15]_1\(14),
      I2 => \state_fu_236[1]_i_15_n_0\,
      I3 => \payload_cnt_fu_204_reg[15]_1\(13),
      I4 => \payload_cnt_fu_204_reg[15]_0\(14),
      O => \state_fu_236[1]_i_9_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[0]_i_1_n_0\,
      Q => vld_out,
      R => SR(0)
    );
\state_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[1]_i_1_n_0\,
      Q => state(1),
      S => SR(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3\ is
  port (
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    load_p2 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3\ : entity is "manchester_demod_0_regslice_both";
end \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3\;

architecture STRUCTURE of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3\ is
  signal \^m_axis_tkeep\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__1_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__1_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \data_p2[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__1\ : label is "soft_lutpair5";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__1\ : label is "soft_lutpair5";
begin
  M_AXIS_TKEEP(0) <= \^m_axis_tkeep\(0);
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFDD"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => load_p2,
      I3 => \state__0\(0),
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F3FF8080"
    )
        port map (
      I0 => ack_in_t_reg_n_0,
      I1 => \state__0\(0),
      I2 => load_p2,
      I3 => M_AXIS_TREADY,
      I4 => \state__0\(1),
      O => \next_st__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(0),
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFF5588"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => load_p2,
      I3 => \state__0\(0),
      I4 => ack_in_t_reg_n_0,
      O => \ack_in_t_i_1__1_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__1_n_0\,
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\data_p1[0]_i_1__1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFBFF3008080"
    )
        port map (
      I0 => data_p2(0),
      I1 => \state__0\(1),
      I2 => M_AXIS_TREADY,
      I3 => load_p2,
      I4 => \state__0\(0),
      I5 => \^m_axis_tkeep\(0),
      O => \data_p1[0]_i_1__1_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[0]_i_1__1_n_0\,
      Q => \^m_axis_tkeep\(0),
      R => '0'
    );
\data_p2[0]_i_1__0\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => load_p2,
      I1 => ack_in_t_reg_n_0,
      I2 => data_p2(0),
      O => \data_p2[0]_i_1__0_n_0\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[0]_i_1__0_n_0\,
      Q => data_p2(0),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0\ is
  port (
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    load_p2 : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \data_p2_reg[0]_i_2_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0\ : entity is "manchester_demod_0_regslice_both";
end \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0\;

architecture STRUCTURE of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0\ is
  signal \FSM_sequential_state[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \^m_axis_tlast\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__2_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__2_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_2_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \data_p2[0]_i_10_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_11_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_12_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_13_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_14_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_15_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_16_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_17_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_18_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_6_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_7_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_8_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_9_n_0\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_2\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_data_p2_reg[0]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_data_p2_reg[0]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__2\ : label is "soft_lutpair8";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \data_p2[0]_i_10\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \data_p2[0]_i_16\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_p2[0]_i_17\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \data_p2[0]_i_9\ : label is "soft_lutpair6";
begin
  M_AXIS_TLAST(0) <= \^m_axis_tlast\(0);
\FSM_sequential_state[0]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4FF"
    )
        port map (
      I0 => load_p2,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
      O => \FSM_sequential_state[0]_i_1__2_n_0\
    );
\FSM_sequential_state[1]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAB0F0F0"
    )
        port map (
      I0 => load_p2,
      I1 => M_AXIS_TREADY,
      I2 => \state__0\(1),
      I3 => ack_in_t_reg_n_0,
      I4 => \state__0\(0),
      O => \next_st__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1__2_n_0\,
      Q => \state__0\(0),
      S => SR(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF30CC"
    )
        port map (
      I0 => load_p2,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
      I4 => ack_in_t_reg_n_0,
      O => \ack_in_t_i_1__2_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__2_n_0\,
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\data_p1[0]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEFFBFBFA2008080"
    )
        port map (
      I0 => \data_p1[0]_i_2_n_0\,
      I1 => \state__0\(1),
      I2 => M_AXIS_TREADY,
      I3 => load_p2,
      I4 => \state__0\(0),
      I5 => \^m_axis_tlast\(0),
      O => \data_p1[0]_i_1__2_n_0\
    );
\data_p1[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => data_p2(0),
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \data_p2_reg[0]_i_2_n_2\,
      O => \data_p1[0]_i_2_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[0]_i_1__2_n_0\,
      Q => \^m_axis_tlast\(0),
      R => '0'
    );
\data_p2[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_n_2\,
      I1 => ack_in_t_reg_n_0,
      I2 => load_p2,
      I3 => data_p2(0),
      O => \data_p2[0]_i_1_n_0\
    );
\data_p2[0]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(13),
      I1 => \data_p2_reg[0]_i_2_0\(11),
      I2 => \data_p2[0]_i_18_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(12),
      O => \data_p2[0]_i_10_n_0\
    );
\data_p2[0]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"777BBBBDDDDEEEE7"
    )
        port map (
      I0 => Q(12),
      I1 => \data_p2_reg[0]_i_2_0\(13),
      I2 => \data_p2_reg[0]_i_2_0\(11),
      I3 => \data_p2[0]_i_18_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(12),
      I5 => Q(13),
      O => \data_p2[0]_i_11_n_0\
    );
\data_p2[0]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(9),
      I1 => \data_p2_reg[0]_i_2_0\(7),
      I2 => \data_p2[0]_i_14_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(6),
      I4 => \data_p2_reg[0]_i_2_0\(8),
      O => \data_p2[0]_i_12_n_0\
    );
\data_p2[0]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAAAA955555556"
    )
        port map (
      I0 => Q(9),
      I1 => \data_p2_reg[0]_i_2_0\(8),
      I2 => \data_p2_reg[0]_i_2_0\(6),
      I3 => \data_p2[0]_i_14_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(7),
      I5 => \data_p2_reg[0]_i_2_0\(9),
      O => \data_p2[0]_i_13_n_0\
    );
\data_p2[0]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(5),
      I1 => \data_p2_reg[0]_i_2_0\(3),
      I2 => \data_p2_reg[0]_i_2_0\(1),
      I3 => \data_p2_reg[0]_i_2_0\(0),
      I4 => \data_p2_reg[0]_i_2_0\(2),
      I5 => \data_p2_reg[0]_i_2_0\(4),
      O => \data_p2[0]_i_14_n_0\
    );
\data_p2[0]_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7BBDDEE7"
    )
        port map (
      I0 => Q(6),
      I1 => \data_p2_reg[0]_i_2_0\(7),
      I2 => \data_p2[0]_i_14_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(6),
      I4 => Q(7),
      O => \data_p2[0]_i_15_n_0\
    );
\data_p2[0]_i_16\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(3),
      I1 => \data_p2_reg[0]_i_2_0\(1),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      I3 => \data_p2_reg[0]_i_2_0\(2),
      O => \data_p2[0]_i_16_n_0\
    );
\data_p2[0]_i_17\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA95556"
    )
        port map (
      I0 => Q(3),
      I1 => \data_p2_reg[0]_i_2_0\(2),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      I3 => \data_p2_reg[0]_i_2_0\(1),
      I4 => \data_p2_reg[0]_i_2_0\(3),
      O => \data_p2[0]_i_17_n_0\
    );
\data_p2[0]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(10),
      I1 => \data_p2_reg[0]_i_2_0\(8),
      I2 => \data_p2_reg[0]_i_2_0\(6),
      I3 => \data_p2[0]_i_14_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(7),
      I5 => \data_p2_reg[0]_i_2_0\(9),
      O => \data_p2[0]_i_18_n_0\
    );
\data_p2[0]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"29"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(15),
      I1 => \data_p2[0]_i_9_n_0\,
      I2 => Q(15),
      O => \data_p2[0]_i_3_n_0\
    );
\data_p2[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0096"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(14),
      I1 => \data_p2[0]_i_10_n_0\,
      I2 => Q(14),
      I3 => \data_p2[0]_i_11_n_0\,
      O => \data_p2[0]_i_4_n_0\
    );
\data_p2[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009096000000000"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(11),
      I1 => Q(11),
      I2 => Q(10),
      I3 => \data_p2[0]_i_12_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(10),
      I5 => \data_p2[0]_i_13_n_0\,
      O => \data_p2[0]_i_5_n_0\
    );
\data_p2[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000AAA95556"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(8),
      I1 => \data_p2_reg[0]_i_2_0\(6),
      I2 => \data_p2[0]_i_14_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(7),
      I4 => Q(8),
      I5 => \data_p2[0]_i_15_n_0\,
      O => \data_p2[0]_i_6_n_0\
    );
\data_p2[0]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9009096000000000"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(5),
      I1 => Q(5),
      I2 => Q(4),
      I3 => \data_p2[0]_i_16_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(4),
      I5 => \data_p2[0]_i_17_n_0\,
      O => \data_p2[0]_i_7_n_0\
    );
\data_p2[0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4210000800084210"
    )
        port map (
      I0 => Q(0),
      I1 => Q(1),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      I3 => \data_p2_reg[0]_i_2_0\(1),
      I4 => Q(2),
      I5 => \data_p2_reg[0]_i_2_0\(2),
      O => \data_p2[0]_i_8_n_0\
    );
\data_p2[0]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(14),
      I1 => \data_p2_reg[0]_i_2_0\(12),
      I2 => \data_p2[0]_i_18_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(11),
      I4 => \data_p2_reg[0]_i_2_0\(13),
      O => \data_p2[0]_i_9_n_0\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[0]_i_1_n_0\,
      Q => data_p2(0),
      R => '0'
    );
\data_p2_reg[0]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => '1',
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_data_p2_reg[0]_i_2_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \data_p2_reg[0]_i_2_n_2\,
      CO(4) => \data_p2_reg[0]_i_2_n_3\,
      CO(3) => \data_p2_reg[0]_i_2_n_4\,
      CO(2) => \data_p2_reg[0]_i_2_n_5\,
      CO(1) => \data_p2_reg[0]_i_2_n_6\,
      CO(0) => \data_p2_reg[0]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => \NLW_data_p2_reg[0]_i_2_O_UNCONNECTED\(7 downto 0),
      S(7 downto 6) => B"00",
      S(5) => \data_p2[0]_i_3_n_0\,
      S(4) => \data_p2[0]_i_4_n_0\,
      S(3) => \data_p2[0]_i_5_n_0\,
      S(2) => \data_p2[0]_i_6_n_0\,
      S(1) => \data_p2[0]_i_7_n_0\,
      S(0) => \data_p2[0]_i_8_n_0\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5\ is
  port (
    ack_in : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TVALID : out STD_LOGIC;
    \or_ln144_reg_1954_reg[0]\ : out STD_LOGIC;
    \hb_parity_load_1_reg_1950_reg[0]\ : out STD_LOGIC;
    \or_ln145_reg_1958_pp0_iter2_reg_reg[0]\ : out STD_LOGIC;
    ap_enable_reg_pp0_iter3_reg : out STD_LOGIC;
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 7 downto 0 );
    ap_clk : in STD_LOGIC;
    load_p2 : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    or_ln144_reg_1954 : in STD_LOGIC_VECTOR ( 0 to 0 );
    D : in STD_LOGIC_VECTOR ( 3 downto 0 );
    icmp_ln153_reg_1967 : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln157_reg_1971 : in STD_LOGIC_VECTOR ( 0 to 0 );
    hb_parity_load_1_reg_1950 : in STD_LOGIC_VECTOR ( 0 to 0 );
    boundary_reg_1932_pp0_iter1_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter2 : in STD_LOGIC;
    icmp_ln107_reg_1946 : in STD_LOGIC_VECTOR ( 0 to 0 );
    or_ln145_reg_1958_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    or_ln144_reg_1954_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    hb_parity_load_1_reg_1950_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln107_reg_1946_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter3_reg_0 : in STD_LOGIC;
    icmp_ln153_reg_1967_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    boundary_reg_1932_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln157_reg_1971_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_rst_n : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5\ : entity is "manchester_demod_0_regslice_both";
end \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5\;

architecture STRUCTURE of \design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5\ is
  signal \FSM_sequential_state[0]_i_1__1_n_0\ : STD_LOGIC;
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^ack_in\ : STD_LOGIC;
  signal \ack_in_t_i_1__0_n_0\ : STD_LOGIC;
  signal data_in : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal \data_p1[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[7]\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 to 1 );
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__0\ : label is "soft_lutpair0";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__0\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \data_p1[1]_i_1__0\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_p1[3]_i_1__0\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \data_p1[6]_i_1__0\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_p1[7]_i_2\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \data_p2[1]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \data_p2[3]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \data_p2[6]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \data_p2[7]_i_2\ : label is "soft_lutpair1";
begin
  M_AXIS_TVALID <= \^m_axis_tvalid\;
  SR(0) <= \^sr\(0);
  ack_in <= \^ack_in\;
\FSM_sequential_state[0]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F4FF"
    )
        port map (
      I0 => load_p2,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
      O => \FSM_sequential_state[0]_i_1__1_n_0\
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BAB0F0F0"
    )
        port map (
      I0 => load_p2,
      I1 => M_AXIS_TREADY,
      I2 => \state__0\(1),
      I3 => \^ack_in\,
      I4 => \state__0\(0),
      O => \next_st__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \FSM_sequential_state[0]_i_1__1_n_0\,
      Q => \state__0\(0),
      S => \^sr\(0)
    );
\FSM_sequential_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next_st__0\(1),
      Q => \state__0\(1),
      R => \^sr\(0)
    );
ack_in_t_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => ap_rst_n,
      O => \^sr\(0)
    );
\ack_in_t_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF30CC"
    )
        port map (
      I0 => load_p2,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
      I4 => \^ack_in\,
      O => \ack_in_t_i_1__0_n_0\
    );
ack_in_t_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \ack_in_t_i_1__0_n_0\,
      Q => \^ack_in\,
      R => \^sr\(0)
    );
ap_enable_reg_pp0_iter1_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF8F"
    )
        port map (
      I0 => or_ln145_reg_1958_pp0_iter2_reg(0),
      I1 => or_ln144_reg_1954_pp0_iter2_reg(0),
      I2 => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      I3 => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      O => \or_ln145_reg_1958_pp0_iter2_reg_reg[0]\
    );
ap_enable_reg_pp0_iter1_i_5: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter3_reg_0,
      I1 => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      I2 => boundary_reg_1932_pp0_iter2_reg(0),
      I3 => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      O => ap_enable_reg_pp0_iter3_reg
    );
ap_enable_reg_pp0_iter1_i_6: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => hb_parity_load_1_reg_1950(0),
      I1 => boundary_reg_1932_pp0_iter1_reg(0),
      I2 => ap_enable_reg_pp0_iter2,
      I3 => icmp_ln107_reg_1946(0),
      O => \hb_parity_load_1_reg_1950_reg[0]\
    );
\data_p1[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[0]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => D(0),
      O => \data_p1[0]_i_1__0_n_0\
    );
\data_p1[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08FB"
    )
        port map (
      I0 => \data_p2_reg_n_0_[1]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => Q(0),
      O => \data_p1[1]_i_1__0_n_0\
    );
\data_p1[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[2]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => D(1),
      O => \data_p1[2]_i_1__0_n_0\
    );
\data_p1[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08FB"
    )
        port map (
      I0 => \data_p2_reg_n_0_[3]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => Q(1),
      O => \data_p1[3]_i_1__0_n_0\
    );
\data_p1[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[4]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => D(2),
      O => \data_p1[4]_i_1__0_n_0\
    );
\data_p1[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[5]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => D(3),
      O => \data_p1[5]_i_1__0_n_0\
    );
\data_p1[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08FB"
    )
        port map (
      I0 => \data_p2_reg_n_0_[6]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => Q(2),
      O => \data_p1[6]_i_1__0_n_0\
    );
\data_p1[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D088"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => load_p2,
      I3 => \state__0\(0),
      O => load_p1
    );
\data_p1[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08FB"
    )
        port map (
      I0 => \data_p2_reg_n_0_[7]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => Q(3),
      O => \data_p1[7]_i_2_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[0]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(0),
      R => '0'
    );
\data_p1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[1]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(1),
      R => '0'
    );
\data_p1_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[2]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(2),
      R => '0'
    );
\data_p1_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[3]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(3),
      R => '0'
    );
\data_p1_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[4]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(4),
      R => '0'
    );
\data_p1_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[5]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(5),
      R => '0'
    );
\data_p1_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[6]_i_1__0_n_0\,
      Q => M_AXIS_TDATA(6),
      R => '0'
    );
\data_p1_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[7]_i_2_n_0\,
      Q => M_AXIS_TDATA(7),
      R => '0'
    );
\data_p2[1]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(0),
      O => data_in(1)
    );
\data_p2[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(1),
      O => data_in(3)
    );
\data_p2[6]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(2),
      O => data_in(6)
    );
\data_p2[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => Q(3),
      O => data_in(7)
    );
\data_p2[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF8F"
    )
        port map (
      I0 => or_ln144_reg_1954(0),
      I1 => D(0),
      I2 => icmp_ln153_reg_1967(0),
      I3 => icmp_ln157_reg_1971(0),
      O => \or_ln144_reg_1954_reg[0]\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => D(0),
      Q => \data_p2_reg_n_0_[0]\,
      R => '0'
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => data_in(1),
      Q => \data_p2_reg_n_0_[1]\,
      R => '0'
    );
\data_p2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => D(1),
      Q => \data_p2_reg_n_0_[2]\,
      R => '0'
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => data_in(3),
      Q => \data_p2_reg_n_0_[3]\,
      R => '0'
    );
\data_p2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => D(2),
      Q => \data_p2_reg_n_0_[4]\,
      R => '0'
    );
\data_p2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => D(3),
      Q => \data_p2_reg_n_0_[5]\,
      R => '0'
    );
\data_p2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => data_in(6),
      Q => \data_p2_reg_n_0_[6]\,
      R => '0'
    );
\data_p2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
      D => data_in(7),
      Q => \data_p2_reg_n_0_[7]\,
      R => '0'
    );
\state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FC4C"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => \^m_axis_tvalid\,
      I2 => state(1),
      I3 => load_p2,
      O => \state[0]_i_1__0_n_0\
    );
\state[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F2FF"
    )
        port map (
      I0 => state(1),
      I1 => load_p2,
      I2 => M_AXIS_TREADY,
      I3 => \^m_axis_tvalid\,
      O => \state[1]_i_1__0_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[0]_i_1__0_n_0\,
      Q => \^m_axis_tvalid\,
      R => \^sr\(0)
    );
\state_reg[1]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[1]_i_1__0_n_0\,
      Q => state(1),
      S => \^sr\(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_demod_0_0_0_manchester_demod_0 is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    S_AXIS_TREADY : out STD_LOGIC;
    S_AXIS_TKEEP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXIS_TSTRB : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXIS_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXIS_TVALID : out STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TSTRB : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_manchester_demod_0_0_0_manchester_demod_0 : entity is "manchester_demod_0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_manchester_demod_0_0_0_manchester_demod_0 : entity is "yes";
end design_1_manchester_demod_0_0_0_manchester_demod_0;

architecture STRUCTURE of design_1_manchester_demod_0_0_0_manchester_demod_0 is
  signal \^m_axis_tkeep\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal acc_fu_188_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal ack_in : STD_LOGIC;
  signal ap_CS_fsm_pp0_stage0 : STD_LOGIC;
  signal ap_CS_fsm_state1 : STD_LOGIC;
  signal ap_block_pp0_stage0_11001_grp134_in : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0_i_1_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter1_reg_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter2 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3_reg_n_0 : STD_LOGIC;
  signal ap_rst : STD_LOGIC;
  signal \armed_fu_200_reg_n_0_[0]\ : STD_LOGIC;
  signal boundary_reg_1932 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal boundary_reg_1932_pp0_iter1_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal boundary_reg_1932_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \cnt_fu_244_reg_n_0_[0]\ : STD_LOGIC;
  signal \cnt_fu_244_reg_n_0_[1]\ : STD_LOGIC;
  signal \cnt_fu_244_reg_n_0_[2]\ : STD_LOGIC;
  signal \cnt_fu_244_reg_n_0_[3]\ : STD_LOGIC;
  signal \cnt_fu_244_reg_n_0_[4]\ : STD_LOGIC;
  signal \cnt_fu_244_reg_n_0_[5]\ : STD_LOGIC;
  signal dc_3_fu_431_p2 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal dc_fu_192_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal first_half_fu_196 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \frame_len_1_fu_781_p3__0\ : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal \frame_len_fu_220_reg_n_0_[0]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[1]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[2]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[3]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[4]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[5]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[6]\ : STD_LOGIC;
  signal \frame_len_fu_220_reg_n_0_[7]\ : STD_LOGIC;
  signal frame_len_load_2_reg_1980 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \hb_parity_fu_240_reg_n_0_[0]\ : STD_LOGIC;
  signal hb_parity_load_1_reg_1950 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal hb_parity_load_1_reg_1950_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal hb_shift_1_fu_877_p3 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \hb_shift_1_fu_877_p3__0\ : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal hb_val_2_fu_567_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln107_fu_594_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln107_reg_1946 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln107_reg_1946_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln153_fu_649_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln153_reg_1967 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln153_reg_1967_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln157_fu_670_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln157_reg_1971 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln157_reg_1971_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \len_idx_fu_224_reg_n_0_[0]\ : STD_LOGIC;
  signal level_reg_1921 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal load_p2 : STD_LOGIC;
  signal or_ln144_reg_1954 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \or_ln144_reg_1954[0]_i_1_n_0\ : STD_LOGIC;
  signal or_ln144_reg_1954_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal or_ln145_reg_1958 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal or_ln145_reg_1958_pp0_iter2_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_0_in5_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC_VECTOR ( 8 to 8 );
  signal \p_2_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_35_in : STD_LOGIC;
  signal p_42_in : STD_LOGIC;
  signal payload_cnt_fu_204 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \payload_cnt_fu_204[0]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[11]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[12]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[13]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[14]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[1]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[2]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[3]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[4]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[5]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[6]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[7]_i_1_n_0\ : STD_LOGIC;
  signal payload_cnt_fu_204_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal payload_cnt_load_reg_1975 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \pre_run_fu_208__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \prev_level_reg_278_reg_n_0_[0]\ : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_3 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_4 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_5 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_6 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_1 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_11 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_13 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_14 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_15 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_16 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_17 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_18 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_19 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_2 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_20 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_21 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_22 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_23 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_25 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_26 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_27 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_28 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_29 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_3 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_30 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_31 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_32 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_4 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_42 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_44 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_45 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_46 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_47 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_50 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_52 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_53 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_54 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_55 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_56 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_57 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_58 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_59 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_6 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_7 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_75 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_76 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_77 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_78 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_79 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_8 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_9 : STD_LOGIC;
  signal rx_bit_cnt_1_fu_643_p2 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rx_bit_cnt_fu_228_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rx_bits_2_fu_635_p3 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rx_bits_2_reg_1962 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rx_bits_fu_232 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rx_bits_fu_232[0]_i_1_n_0\ : STD_LOGIC;
  signal \state_fu_236_reg_n_0_[0]\ : STD_LOGIC;
  signal \state_fu_236_reg_n_0_[1]\ : STD_LOGIC;
  attribute FSM_ENCODING : string;
  attribute FSM_ENCODING of \ap_CS_fsm_reg[0]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[1]\ : label is "none";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \or_ln144_reg_1954[0]_i_1\ : label is "soft_lutpair59";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[11]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[12]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[13]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[14]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[1]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[2]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[3]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[4]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[6]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[7]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[0]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[1]_i_1\ : label is "soft_lutpair60";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[2]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_3\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[0]_i_1\ : label is "soft_lutpair59";
begin
  M_AXIS_TKEEP(0) <= \^m_axis_tkeep\(0);
  M_AXIS_TSTRB(0) <= \^m_axis_tkeep\(0);
\acc_fu_188_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_57,
      Q => acc_fu_188_reg(0),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\acc_fu_188_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_56,
      Q => acc_fu_188_reg(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\acc_fu_188_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_55,
      Q => acc_fu_188_reg(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\acc_fu_188_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_54,
      Q => acc_fu_188_reg(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\acc_fu_188_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_53,
      Q => acc_fu_188_reg(4),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\acc_fu_188_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_52,
      Q => acc_fu_188_reg(5),
      R => regslice_both_S_AXIS_V_data_V_U_n_11
    );
\ap_CS_fsm_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => '0',
      Q => ap_CS_fsm_state1,
      S => ap_rst
    );
\ap_CS_fsm_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => '1',
      Q => ap_CS_fsm_pp0_stage0,
      R => ap_rst
    );
ap_enable_reg_pp0_iter0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => ap_CS_fsm_state1,
      I1 => ap_enable_reg_pp0_iter0,
      O => ap_enable_reg_pp0_iter0_i_1_n_0
    );
ap_enable_reg_pp0_iter0_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => ap_enable_reg_pp0_iter0_i_1_n_0,
      Q => ap_enable_reg_pp0_iter0,
      R => ap_rst
    );
ap_enable_reg_pp0_iter1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => ap_enable_reg_pp0_iter0,
      Q => ap_enable_reg_pp0_iter1_reg_n_0,
      R => regslice_both_S_AXIS_V_data_V_U_n_78
    );
ap_enable_reg_pp0_iter2_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => ap_enable_reg_pp0_iter1_reg_n_0,
      Q => ap_enable_reg_pp0_iter2,
      R => regslice_both_S_AXIS_V_data_V_U_n_78
    );
ap_enable_reg_pp0_iter3_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => ap_enable_reg_pp0_iter2,
      Q => ap_enable_reg_pp0_iter3_reg_n_0,
      R => regslice_both_S_AXIS_V_data_V_U_n_78
    );
\armed_fu_200_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_7,
      Q => \armed_fu_200_reg_n_0_[0]\,
      R => '0'
    );
\boundary_reg_1932_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => boundary_reg_1932(0),
      Q => boundary_reg_1932_pp0_iter1_reg(0),
      R => '0'
    );
\boundary_reg_1932_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => boundary_reg_1932_pp0_iter1_reg(0),
      Q => boundary_reg_1932_pp0_iter2_reg(0),
      R => '0'
    );
\boundary_reg_1932_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => p_0_in5_in,
      Q => boundary_reg_1932(0),
      R => '0'
    );
\cnt_fu_244_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_18,
      Q => \cnt_fu_244_reg_n_0_[0]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_17,
      Q => \cnt_fu_244_reg_n_0_[1]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_16,
      Q => \cnt_fu_244_reg_n_0_[2]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_15,
      Q => \cnt_fu_244_reg_n_0_[3]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_14,
      Q => \cnt_fu_244_reg_n_0_[4]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_13,
      Q => \cnt_fu_244_reg_n_0_[5]\,
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => regslice_both_S_AXIS_V_data_V_U_n_75,
      Q => dc_fu_192_reg(0),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(10),
      Q => dc_fu_192_reg(10),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(11),
      Q => dc_fu_192_reg(11),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(12),
      Q => dc_fu_192_reg(12),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(13),
      Q => dc_fu_192_reg(13),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(14),
      Q => dc_fu_192_reg(14),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(15),
      Q => dc_fu_192_reg(15),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(1),
      Q => dc_fu_192_reg(1),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(2),
      Q => dc_fu_192_reg(2),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(3),
      Q => dc_fu_192_reg(3),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(4),
      Q => dc_fu_192_reg(4),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(5),
      Q => dc_fu_192_reg(5),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(6),
      Q => dc_fu_192_reg(6),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(7),
      Q => dc_fu_192_reg(7),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(8),
      Q => dc_fu_192_reg(8),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_9,
      D => dc_3_fu_431_p2(9),
      Q => dc_fu_192_reg(9),
      R => ap_CS_fsm_state1
    );
\first_half_fu_196_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_76,
      Q => first_half_fu_196(0),
      R => ap_CS_fsm_state1
    );
\frame_len_fu_220_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(0),
      Q => \frame_len_fu_220_reg_n_0_[0]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(2),
      Q => \frame_len_1_fu_781_p3__0\(10),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(3),
      Q => \frame_len_1_fu_781_p3__0\(11),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(4),
      Q => \frame_len_1_fu_781_p3__0\(12),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(5),
      Q => \frame_len_1_fu_781_p3__0\(13),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(6),
      Q => \frame_len_1_fu_781_p3__0\(14),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(7),
      Q => \frame_len_1_fu_781_p3__0\(15),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(1),
      Q => \frame_len_fu_220_reg_n_0_[1]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(2),
      Q => \frame_len_fu_220_reg_n_0_[2]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(3),
      Q => \frame_len_fu_220_reg_n_0_[3]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(4),
      Q => \frame_len_fu_220_reg_n_0_[4]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(5),
      Q => \frame_len_fu_220_reg_n_0_[5]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(6),
      Q => \frame_len_fu_220_reg_n_0_[6]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_2,
      D => \p_2_in__0\(7),
      Q => \frame_len_fu_220_reg_n_0_[7]\,
      R => regslice_both_S_AXIS_V_data_V_U_n_22
    );
\frame_len_fu_220_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => \rx_bits_fu_232[0]_i_1_n_0\,
      Q => \frame_len_1_fu_781_p3__0\(8),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_fu_220_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(1),
      Q => \frame_len_1_fu_781_p3__0\(9),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\frame_len_load_2_reg_1980_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[0]\,
      Q => frame_len_load_2_reg_1980(0),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(10),
      Q => frame_len_load_2_reg_1980(10),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(11),
      Q => frame_len_load_2_reg_1980(11),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(12),
      Q => frame_len_load_2_reg_1980(12),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(13),
      Q => frame_len_load_2_reg_1980(13),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(14),
      Q => frame_len_load_2_reg_1980(14),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(15),
      Q => frame_len_load_2_reg_1980(15),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[1]\,
      Q => frame_len_load_2_reg_1980(1),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[2]\,
      Q => frame_len_load_2_reg_1980(2),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[3]\,
      Q => frame_len_load_2_reg_1980(3),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[4]\,
      Q => frame_len_load_2_reg_1980(4),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[5]\,
      Q => frame_len_load_2_reg_1980(5),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[6]\,
      Q => frame_len_load_2_reg_1980(6),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_fu_220_reg_n_0_[7]\,
      Q => frame_len_load_2_reg_1980(7),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(8),
      Q => frame_len_load_2_reg_1980(8),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \frame_len_1_fu_781_p3__0\(9),
      Q => frame_len_load_2_reg_1980(9),
      R => '0'
    );
\hb_parity_fu_240_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_6,
      Q => \hb_parity_fu_240_reg_n_0_[0]\,
      R => '0'
    );
\hb_parity_load_1_reg_1950_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => hb_parity_load_1_reg_1950(0),
      Q => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      R => '0'
    );
\hb_parity_load_1_reg_1950_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => \hb_parity_fu_240_reg_n_0_[0]\,
      Q => hb_parity_load_1_reg_1950(0),
      R => '0'
    );
\hb_shift_fu_216_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => hb_shift_1_fu_877_p3(0),
      Q => \hb_shift_1_fu_877_p3__0\(1),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(10),
      Q => \hb_shift_1_fu_877_p3__0\(11),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(11),
      Q => \hb_shift_1_fu_877_p3__0\(12),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(12),
      Q => \hb_shift_1_fu_877_p3__0\(13),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(13),
      Q => \hb_shift_1_fu_877_p3__0\(14),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(14),
      Q => \hb_shift_1_fu_877_p3__0\(15),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(15),
      Q => \hb_shift_1_fu_877_p3__0\(16),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(16),
      Q => \hb_shift_1_fu_877_p3__0\(17),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(17),
      Q => \hb_shift_1_fu_877_p3__0\(18),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(18),
      Q => \hb_shift_1_fu_877_p3__0\(19),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(19),
      Q => \hb_shift_1_fu_877_p3__0\(20),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(1),
      Q => \hb_shift_1_fu_877_p3__0\(2),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(20),
      Q => \hb_shift_1_fu_877_p3__0\(21),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(21),
      Q => \hb_shift_1_fu_877_p3__0\(22),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(22),
      Q => \hb_shift_1_fu_877_p3__0\(23),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(23),
      Q => \hb_shift_1_fu_877_p3__0\(24),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(24),
      Q => \hb_shift_1_fu_877_p3__0\(25),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(25),
      Q => \hb_shift_1_fu_877_p3__0\(26),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(26),
      Q => \hb_shift_1_fu_877_p3__0\(27),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(27),
      Q => \hb_shift_1_fu_877_p3__0\(28),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(28),
      Q => \hb_shift_1_fu_877_p3__0\(29),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(29),
      Q => \hb_shift_1_fu_877_p3__0\(30),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(2),
      Q => \hb_shift_1_fu_877_p3__0\(3),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(30),
      Q => \hb_shift_1_fu_877_p3__0\(31),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(3),
      Q => \hb_shift_1_fu_877_p3__0\(4),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(4),
      Q => \hb_shift_1_fu_877_p3__0\(5),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(5),
      Q => \hb_shift_1_fu_877_p3__0\(6),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(6),
      Q => \hb_shift_1_fu_877_p3__0\(7),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(7),
      Q => \hb_shift_1_fu_877_p3__0\(8),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(8),
      Q => \hb_shift_1_fu_877_p3__0\(9),
      R => ap_CS_fsm_state1
    );
\hb_shift_fu_216_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_8,
      D => \hb_shift_1_fu_877_p3__0\(9),
      Q => \hb_shift_1_fu_877_p3__0\(10),
      R => ap_CS_fsm_state1
    );
\hb_val_2_reg_1936_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => hb_val_2_fu_567_p2(0),
      Q => hb_shift_1_fu_877_p3(0),
      R => '0'
    );
\icmp_ln107_reg_1946[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \state_fu_236_reg_n_0_[1]\,
      I1 => \state_fu_236_reg_n_0_[0]\,
      O => icmp_ln107_fu_594_p2(0)
    );
\icmp_ln107_reg_1946_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => icmp_ln107_reg_1946(0),
      Q => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln107_reg_1946_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => icmp_ln107_fu_594_p2(0),
      Q => icmp_ln107_reg_1946(0),
      R => '0'
    );
\icmp_ln153_reg_1967[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(0),
      I1 => rx_bit_cnt_fu_228_reg(1),
      I2 => rx_bit_cnt_fu_228_reg(2),
      I3 => rx_bit_cnt_fu_228_reg(3),
      O => icmp_ln153_fu_649_p2(0)
    );
\icmp_ln153_reg_1967_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => icmp_ln153_reg_1967(0),
      Q => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln153_reg_1967_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => icmp_ln153_fu_649_p2(0),
      Q => icmp_ln153_reg_1967(0),
      R => '0'
    );
\icmp_ln157_reg_1971_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => icmp_ln157_reg_1971(0),
      Q => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln157_reg_1971_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => icmp_ln157_fu_670_p2(0),
      Q => icmp_ln157_reg_1971(0),
      R => '0'
    );
\len_idx_fu_224_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_1,
      Q => \len_idx_fu_224_reg_n_0_[0]\,
      R => ap_CS_fsm_state1
    );
\level_reg_1921_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_77,
      Q => level_reg_1921(0),
      R => '0'
    );
\or_ln144_reg_1954[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => first_half_fu_196(0),
      I1 => hb_shift_1_fu_877_p3(0),
      O => \or_ln144_reg_1954[0]_i_1_n_0\
    );
\or_ln144_reg_1954_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => or_ln144_reg_1954(0),
      Q => or_ln144_reg_1954_pp0_iter2_reg(0),
      R => '0'
    );
\or_ln144_reg_1954_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => \or_ln144_reg_1954[0]_i_1_n_0\,
      Q => or_ln144_reg_1954(0),
      R => '0'
    );
\or_ln145_reg_1958_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp134_in,
      D => or_ln145_reg_1958(0),
      Q => or_ln145_reg_1958_pp0_iter2_reg(0),
      R => '0'
    );
\or_ln145_reg_1958_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => \rx_bits_fu_232[0]_i_1_n_0\,
      Q => or_ln145_reg_1958(0),
      R => '0'
    );
\payload_cnt_fu_204[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(0),
      O => \payload_cnt_fu_204[0]_i_1_n_0\
    );
\payload_cnt_fu_204[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(11),
      I1 => regslice_both_S_AXIS_V_data_V_U_n_59,
      O => \payload_cnt_fu_204[11]_i_1_n_0\
    );
\payload_cnt_fu_204[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(12),
      I1 => regslice_both_S_AXIS_V_data_V_U_n_59,
      I2 => payload_cnt_fu_204_reg(11),
      O => \payload_cnt_fu_204[12]_i_1_n_0\
    );
\payload_cnt_fu_204[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(13),
      I1 => payload_cnt_fu_204_reg(11),
      I2 => regslice_both_S_AXIS_V_data_V_U_n_59,
      I3 => payload_cnt_fu_204_reg(12),
      O => \payload_cnt_fu_204[13]_i_1_n_0\
    );
\payload_cnt_fu_204[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(14),
      I1 => payload_cnt_fu_204_reg(12),
      I2 => regslice_both_S_AXIS_V_data_V_U_n_59,
      I3 => payload_cnt_fu_204_reg(11),
      I4 => payload_cnt_fu_204_reg(13),
      O => \payload_cnt_fu_204[14]_i_1_n_0\
    );
\payload_cnt_fu_204[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(1),
      I1 => payload_cnt_fu_204_reg(0),
      O => \payload_cnt_fu_204[1]_i_1_n_0\
    );
\payload_cnt_fu_204[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(2),
      I1 => payload_cnt_fu_204_reg(0),
      I2 => payload_cnt_fu_204_reg(1),
      O => \payload_cnt_fu_204[2]_i_1_n_0\
    );
\payload_cnt_fu_204[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(3),
      I1 => payload_cnt_fu_204_reg(1),
      I2 => payload_cnt_fu_204_reg(0),
      I3 => payload_cnt_fu_204_reg(2),
      O => \payload_cnt_fu_204[3]_i_1_n_0\
    );
\payload_cnt_fu_204[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(4),
      I1 => payload_cnt_fu_204_reg(2),
      I2 => payload_cnt_fu_204_reg(0),
      I3 => payload_cnt_fu_204_reg(1),
      I4 => payload_cnt_fu_204_reg(3),
      O => \payload_cnt_fu_204[4]_i_1_n_0\
    );
\payload_cnt_fu_204[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(5),
      I1 => payload_cnt_fu_204_reg(3),
      I2 => payload_cnt_fu_204_reg(1),
      I3 => payload_cnt_fu_204_reg(0),
      I4 => payload_cnt_fu_204_reg(2),
      I5 => payload_cnt_fu_204_reg(4),
      O => \payload_cnt_fu_204[5]_i_1_n_0\
    );
\payload_cnt_fu_204[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(6),
      I1 => regslice_both_S_AXIS_V_data_V_U_n_58,
      O => \payload_cnt_fu_204[6]_i_1_n_0\
    );
\payload_cnt_fu_204[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(7),
      I1 => regslice_both_S_AXIS_V_data_V_U_n_58,
      I2 => payload_cnt_fu_204_reg(6),
      O => \payload_cnt_fu_204[7]_i_1_n_0\
    );
\payload_cnt_fu_204_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[0]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(0),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_S_AXIS_V_data_V_U_n_45,
      Q => payload_cnt_fu_204_reg(10),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[11]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(11),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[12]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(12),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[13]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(13),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[14]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(14),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_S_AXIS_V_data_V_U_n_44,
      Q => payload_cnt_fu_204_reg(15),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[1]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[2]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[3]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[4]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(4),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[5]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(5),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[6]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(6),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => \payload_cnt_fu_204[7]_i_1_n_0\,
      Q => payload_cnt_fu_204_reg(7),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_S_AXIS_V_data_V_U_n_47,
      Q => payload_cnt_fu_204_reg(8),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_fu_204_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_S_AXIS_V_data_V_U_n_46,
      Q => payload_cnt_fu_204_reg(9),
      R => regslice_both_S_AXIS_V_data_V_U_n_42
    );
\payload_cnt_load_reg_1975_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(0),
      Q => payload_cnt_load_reg_1975(0),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(10),
      Q => payload_cnt_load_reg_1975(10),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(11),
      Q => payload_cnt_load_reg_1975(11),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(12),
      Q => payload_cnt_load_reg_1975(12),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(13),
      Q => payload_cnt_load_reg_1975(13),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(14),
      Q => payload_cnt_load_reg_1975(14),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(15),
      Q => payload_cnt_load_reg_1975(15),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(1),
      Q => payload_cnt_load_reg_1975(1),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(2),
      Q => payload_cnt_load_reg_1975(2),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(3),
      Q => payload_cnt_load_reg_1975(3),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(4),
      Q => payload_cnt_load_reg_1975(4),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(5),
      Q => payload_cnt_load_reg_1975(5),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(6),
      Q => payload_cnt_load_reg_1975(6),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(7),
      Q => payload_cnt_load_reg_1975(7),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(8),
      Q => payload_cnt_load_reg_1975(8),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_42_in,
      D => payload_cnt_fu_204_reg(9),
      Q => payload_cnt_load_reg_1975(9),
      R => '0'
    );
\pre_run_fu_208_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_32,
      Q => \pre_run_fu_208__0\(0),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_31,
      Q => \pre_run_fu_208__0\(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_30,
      Q => \pre_run_fu_208__0\(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_29,
      Q => \pre_run_fu_208__0\(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_28,
      Q => \pre_run_fu_208__0\(4),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_27,
      Q => \pre_run_fu_208__0\(5),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_26,
      Q => \pre_run_fu_208__0\(6),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\pre_run_fu_208_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_20,
      D => regslice_both_S_AXIS_V_data_V_U_n_25,
      Q => \pre_run_fu_208__0\(7),
      R => regslice_both_S_AXIS_V_data_V_U_n_19
    );
\prev_level_reg_278_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_79,
      Q => \prev_level_reg_278_reg_n_0_[0]\,
      R => '0'
    );
regslice_both_M_AXIS_V_data_V_U: entity work.\design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized5\
     port map (
      D(3 downto 2) => rx_bits_2_reg_1962(5 downto 4),
      D(1) => rx_bits_2_reg_1962(2),
      D(0) => or_ln145_reg_1958(0),
      M_AXIS_TDATA(7 downto 0) => M_AXIS_TDATA(7 downto 0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TVALID => M_AXIS_TVALID,
      Q(3 downto 2) => rx_bits_2_reg_1962(7 downto 6),
      Q(1) => rx_bits_2_reg_1962(3),
      Q(0) => rx_bits_2_reg_1962(1),
      SR(0) => ap_rst,
      ack_in => ack_in,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      ap_enable_reg_pp0_iter3_reg => regslice_both_M_AXIS_V_data_V_U_n_6,
      ap_enable_reg_pp0_iter3_reg_0 => ap_enable_reg_pp0_iter3_reg_n_0,
      ap_rst_n => ap_rst_n,
      boundary_reg_1932_pp0_iter1_reg(0) => boundary_reg_1932_pp0_iter1_reg(0),
      boundary_reg_1932_pp0_iter2_reg(0) => boundary_reg_1932_pp0_iter2_reg(0),
      hb_parity_load_1_reg_1950(0) => hb_parity_load_1_reg_1950(0),
      hb_parity_load_1_reg_1950_pp0_iter2_reg(0) => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      \hb_parity_load_1_reg_1950_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_4,
      icmp_ln107_reg_1946(0) => icmp_ln107_reg_1946(0),
      icmp_ln107_reg_1946_pp0_iter2_reg(0) => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      icmp_ln153_reg_1967(0) => icmp_ln153_reg_1967(0),
      icmp_ln153_reg_1967_pp0_iter2_reg(0) => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      icmp_ln157_reg_1971(0) => icmp_ln157_reg_1971(0),
      icmp_ln157_reg_1971_pp0_iter2_reg(0) => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      load_p2 => load_p2,
      or_ln144_reg_1954(0) => or_ln144_reg_1954(0),
      or_ln144_reg_1954_pp0_iter2_reg(0) => or_ln144_reg_1954_pp0_iter2_reg(0),
      \or_ln144_reg_1954_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_3,
      or_ln145_reg_1958_pp0_iter2_reg(0) => or_ln145_reg_1958_pp0_iter2_reg(0),
      \or_ln145_reg_1958_pp0_iter2_reg_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_5
    );
regslice_both_M_AXIS_V_keep_V_U: entity work.\design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3\
     port map (
      M_AXIS_TKEEP(0) => \^m_axis_tkeep\(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      SR(0) => ap_rst,
      ap_clk => ap_clk,
      load_p2 => load_p2
    );
regslice_both_M_AXIS_V_last_V_U: entity work.\design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both__parameterized3_0\
     port map (
      M_AXIS_TLAST(0) => M_AXIS_TLAST(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      Q(15 downto 0) => payload_cnt_load_reg_1975(15 downto 0),
      SR(0) => ap_rst,
      ap_clk => ap_clk,
      \data_p2_reg[0]_i_2_0\(15 downto 0) => frame_len_load_2_reg_1980(15 downto 0),
      load_p2 => load_p2
    );
regslice_both_S_AXIS_V_data_V_U: entity work.design_1_manchester_demod_0_0_0_manchester_demod_0_regslice_both
     port map (
      D(5) => regslice_both_S_AXIS_V_data_V_U_n_13,
      D(4) => regslice_both_S_AXIS_V_data_V_U_n_14,
      D(3) => regslice_both_S_AXIS_V_data_V_U_n_15,
      D(2) => regslice_both_S_AXIS_V_data_V_U_n_16,
      D(1) => regslice_both_S_AXIS_V_data_V_U_n_17,
      D(0) => regslice_both_S_AXIS_V_data_V_U_n_18,
      E(0) => p_1_in(8),
      Q(1) => ap_CS_fsm_pp0_stage0,
      Q(0) => ap_CS_fsm_state1,
      SR(0) => ap_rst,
      S_AXIS_TDATA(15 downto 0) => S_AXIS_TDATA(15 downto 0),
      S_AXIS_TVALID => S_AXIS_TVALID,
      \acc_fu_188_reg[5]\(5) => regslice_both_S_AXIS_V_data_V_U_n_52,
      \acc_fu_188_reg[5]\(4) => regslice_both_S_AXIS_V_data_V_U_n_53,
      \acc_fu_188_reg[5]\(3) => regslice_both_S_AXIS_V_data_V_U_n_54,
      \acc_fu_188_reg[5]\(2) => regslice_both_S_AXIS_V_data_V_U_n_55,
      \acc_fu_188_reg[5]\(1) => regslice_both_S_AXIS_V_data_V_U_n_56,
      \acc_fu_188_reg[5]\(0) => regslice_both_S_AXIS_V_data_V_U_n_57,
      ack_in => ack_in,
      ack_in_t_reg_0 => S_AXIS_TREADY,
      \ap_CS_fsm_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_6,
      \ap_CS_fsm_reg[0]_0\(0) => regslice_both_S_AXIS_V_data_V_U_n_11,
      \ap_CS_fsm_reg[0]_1\(0) => regslice_both_S_AXIS_V_data_V_U_n_19,
      \ap_CS_fsm_reg[0]_2\(1) => regslice_both_S_AXIS_V_data_V_U_n_21,
      \ap_CS_fsm_reg[0]_2\(0) => regslice_both_S_AXIS_V_data_V_U_n_22,
      \ap_CS_fsm_reg[0]_3\(0) => regslice_both_S_AXIS_V_data_V_U_n_23,
      \ap_CS_fsm_reg[0]_4\(0) => regslice_both_S_AXIS_V_data_V_U_n_42,
      \ap_CS_fsm_reg[0]_5\ => regslice_both_S_AXIS_V_data_V_U_n_78,
      ap_block_pp0_stage0_11001_grp134_in => ap_block_pp0_stage0_11001_grp134_in,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter0_reg => regslice_both_S_AXIS_V_data_V_U_n_9,
      ap_enable_reg_pp0_iter1_reg(0) => p_42_in,
      ap_enable_reg_pp0_iter1_reg_0 => regslice_both_S_AXIS_V_data_V_U_n_79,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      ap_enable_reg_pp0_iter3_reg => regslice_both_M_AXIS_V_data_V_U_n_5,
      ap_enable_reg_pp0_iter3_reg_0 => regslice_both_M_AXIS_V_data_V_U_n_6,
      ap_enable_reg_pp0_iter3_reg_1 => regslice_both_M_AXIS_V_data_V_U_n_3,
      ap_enable_reg_pp0_iter3_reg_2 => regslice_both_M_AXIS_V_data_V_U_n_4,
      ap_rst_n => ap_rst_n,
      \armed_fu_200_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_7,
      \armed_fu_200_reg[0]_0\ => \armed_fu_200_reg_n_0_[0]\,
      boundary_reg_1932(0) => boundary_reg_1932(0),
      boundary_reg_1932_pp0_iter1_reg(0) => boundary_reg_1932_pp0_iter1_reg(0),
      \boundary_reg_1932_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_2,
      \boundary_reg_1932_reg[0]_0\ => regslice_both_S_AXIS_V_data_V_U_n_8,
      \cnt_fu_244_reg[1]\(5) => \cnt_fu_244_reg_n_0_[5]\,
      \cnt_fu_244_reg[1]\(4) => \cnt_fu_244_reg_n_0_[4]\,
      \cnt_fu_244_reg[1]\(3) => \cnt_fu_244_reg_n_0_[3]\,
      \cnt_fu_244_reg[1]\(2) => \cnt_fu_244_reg_n_0_[2]\,
      \cnt_fu_244_reg[1]\(1) => \cnt_fu_244_reg_n_0_[1]\,
      \cnt_fu_244_reg[1]\(0) => \cnt_fu_244_reg_n_0_[0]\,
      \dc_fu_192_reg[13]\(15 downto 1) => dc_3_fu_431_p2(15 downto 1),
      \dc_fu_192_reg[13]\(0) => regslice_both_S_AXIS_V_data_V_U_n_75,
      \dc_fu_192_reg[15]\(15 downto 0) => dc_fu_192_reg(15 downto 0),
      first_half_fu_196(0) => first_half_fu_196(0),
      \frame_len_fu_220_reg[7]\(6 downto 0) => rx_bits_2_fu_635_p3(7 downto 1),
      \hb_parity_fu_240_reg[0]\ => \hb_parity_fu_240_reg_n_0_[0]\,
      hb_parity_load_1_reg_1950(0) => hb_parity_load_1_reg_1950(0),
      hb_shift_1_fu_877_p3(0) => hb_shift_1_fu_877_p3(0),
      \hb_shift_1_fu_877_p3__0\(30 downto 0) => \hb_shift_1_fu_877_p3__0\(31 downto 1),
      \hb_shift_fu_216_reg[0]\(0) => regslice_both_S_AXIS_V_data_V_U_n_20,
      \hb_shift_fu_216_reg[30]\ => ap_enable_reg_pp0_iter1_reg_n_0,
      hb_val_2_fu_567_p2(0) => hb_val_2_fu_567_p2(0),
      \hb_val_2_reg_1936_reg[0]\(0) => rx_bits_fu_232(0),
      \hb_val_2_reg_1936_reg[0]_0\ => regslice_both_S_AXIS_V_data_V_U_n_76,
      \hb_val_2_reg_1936_reg[0]_1\(5 downto 0) => acc_fu_188_reg(5 downto 0),
      icmp_ln107_reg_1946(0) => icmp_ln107_reg_1946(0),
      icmp_ln157_fu_670_p2(0) => icmp_ln157_fu_670_p2(0),
      \len_idx_fu_224_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_1,
      \len_idx_fu_224_reg[0]_0\ => \len_idx_fu_224_reg_n_0_[0]\,
      level_reg_1921(0) => level_reg_1921(0),
      \level_reg_1921_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_77,
      load_p2 => load_p2,
      p_0_in5_in => p_0_in5_in,
      p_35_in => p_35_in,
      \payload_cnt_fu_204_reg[10]\ => regslice_both_S_AXIS_V_data_V_U_n_59,
      \payload_cnt_fu_204_reg[15]\(3) => regslice_both_S_AXIS_V_data_V_U_n_44,
      \payload_cnt_fu_204_reg[15]\(2) => regslice_both_S_AXIS_V_data_V_U_n_45,
      \payload_cnt_fu_204_reg[15]\(1) => regslice_both_S_AXIS_V_data_V_U_n_46,
      \payload_cnt_fu_204_reg[15]\(0) => regslice_both_S_AXIS_V_data_V_U_n_47,
      \payload_cnt_fu_204_reg[15]_0\(15 downto 8) => \frame_len_1_fu_781_p3__0\(15 downto 8),
      \payload_cnt_fu_204_reg[15]_0\(7) => \frame_len_fu_220_reg_n_0_[7]\,
      \payload_cnt_fu_204_reg[15]_0\(6) => \frame_len_fu_220_reg_n_0_[6]\,
      \payload_cnt_fu_204_reg[15]_0\(5) => \frame_len_fu_220_reg_n_0_[5]\,
      \payload_cnt_fu_204_reg[15]_0\(4) => \frame_len_fu_220_reg_n_0_[4]\,
      \payload_cnt_fu_204_reg[15]_0\(3) => \frame_len_fu_220_reg_n_0_[3]\,
      \payload_cnt_fu_204_reg[15]_0\(2) => \frame_len_fu_220_reg_n_0_[2]\,
      \payload_cnt_fu_204_reg[15]_0\(1) => \frame_len_fu_220_reg_n_0_[1]\,
      \payload_cnt_fu_204_reg[15]_0\(0) => \frame_len_fu_220_reg_n_0_[0]\,
      \payload_cnt_fu_204_reg[15]_1\(15 downto 0) => payload_cnt_fu_204_reg(15 downto 0),
      \payload_cnt_fu_204_reg[5]\ => regslice_both_S_AXIS_V_data_V_U_n_58,
      \pre_run_fu_208_reg[6]\(7) => regslice_both_S_AXIS_V_data_V_U_n_25,
      \pre_run_fu_208_reg[6]\(6) => regslice_both_S_AXIS_V_data_V_U_n_26,
      \pre_run_fu_208_reg[6]\(5) => regslice_both_S_AXIS_V_data_V_U_n_27,
      \pre_run_fu_208_reg[6]\(4) => regslice_both_S_AXIS_V_data_V_U_n_28,
      \pre_run_fu_208_reg[6]\(3) => regslice_both_S_AXIS_V_data_V_U_n_29,
      \pre_run_fu_208_reg[6]\(2) => regslice_both_S_AXIS_V_data_V_U_n_30,
      \pre_run_fu_208_reg[6]\(1) => regslice_both_S_AXIS_V_data_V_U_n_31,
      \pre_run_fu_208_reg[6]\(0) => regslice_both_S_AXIS_V_data_V_U_n_32,
      \pre_run_fu_208_reg[7]\(7 downto 0) => \pre_run_fu_208__0\(7 downto 0),
      \prev_level_reg_278_reg[0]\ => \prev_level_reg_278_reg_n_0_[0]\,
      \rx_bit_cnt_fu_228_reg[0]\(0) => regslice_both_S_AXIS_V_data_V_U_n_50,
      \rx_bit_cnt_fu_228_reg[0]_0\(3 downto 0) => rx_bit_cnt_fu_228_reg(3 downto 0),
      \rx_bits_fu_232_reg[6]\(7 downto 0) => \p_2_in__0\(7 downto 0),
      \state_fu_236_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_4,
      \state_fu_236_reg[0]_0\(0) => payload_cnt_fu_204(0),
      \state_fu_236_reg[0]_1\ => \state_fu_236_reg_n_0_[0]\,
      \state_fu_236_reg[1]\ => regslice_both_S_AXIS_V_data_V_U_n_3,
      \state_fu_236_reg[1]_0\ => \state_fu_236_reg_n_0_[1]\
    );
\rx_bit_cnt_fu_228[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(0),
      O => rx_bit_cnt_1_fu_643_p2(0)
    );
\rx_bit_cnt_fu_228[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(1),
      I1 => rx_bit_cnt_fu_228_reg(0),
      O => rx_bit_cnt_1_fu_643_p2(1)
    );
\rx_bit_cnt_fu_228[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(2),
      I1 => rx_bit_cnt_fu_228_reg(1),
      I2 => rx_bit_cnt_fu_228_reg(0),
      O => rx_bit_cnt_1_fu_643_p2(2)
    );
\rx_bit_cnt_fu_228[3]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7F80"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(0),
      I1 => rx_bit_cnt_fu_228_reg(1),
      I2 => rx_bit_cnt_fu_228_reg(2),
      I3 => rx_bit_cnt_fu_228_reg(3),
      O => rx_bit_cnt_1_fu_643_p2(3)
    );
\rx_bit_cnt_fu_228_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_50,
      D => rx_bit_cnt_1_fu_643_p2(0),
      Q => rx_bit_cnt_fu_228_reg(0),
      R => regslice_both_S_AXIS_V_data_V_U_n_23
    );
\rx_bit_cnt_fu_228_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_50,
      D => rx_bit_cnt_1_fu_643_p2(1),
      Q => rx_bit_cnt_fu_228_reg(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_23
    );
\rx_bit_cnt_fu_228_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_50,
      D => rx_bit_cnt_1_fu_643_p2(2),
      Q => rx_bit_cnt_fu_228_reg(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_23
    );
\rx_bit_cnt_fu_228_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_S_AXIS_V_data_V_U_n_50,
      D => rx_bit_cnt_1_fu_643_p2(3),
      Q => rx_bit_cnt_fu_228_reg(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_23
    );
\rx_bits_2_reg_1962_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(1),
      Q => rx_bits_2_reg_1962(1),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(2),
      Q => rx_bits_2_reg_1962(2),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(3),
      Q => rx_bits_2_reg_1962(3),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(4),
      Q => rx_bits_2_reg_1962(4),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(5),
      Q => rx_bits_2_reg_1962(5),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(6),
      Q => rx_bits_2_reg_1962(6),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_35_in,
      D => rx_bits_2_fu_635_p3(7),
      Q => rx_bits_2_reg_1962(7),
      R => '0'
    );
\rx_bits_fu_232[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      O => \rx_bits_fu_232[0]_i_1_n_0\
    );
\rx_bits_fu_232_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => \rx_bits_fu_232[0]_i_1_n_0\,
      Q => rx_bits_2_fu_635_p3(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(1),
      Q => rx_bits_2_fu_635_p3(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(2),
      Q => rx_bits_2_fu_635_p3(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(3),
      Q => rx_bits_2_fu_635_p3(4),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(4),
      Q => rx_bits_2_fu_635_p3(5),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(5),
      Q => rx_bits_2_fu_635_p3(6),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\rx_bits_fu_232_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => rx_bits_2_fu_635_p3(6),
      Q => rx_bits_2_fu_635_p3(7),
      R => regslice_both_S_AXIS_V_data_V_U_n_21
    );
\state_fu_236_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_4,
      Q => \state_fu_236_reg_n_0_[0]\,
      R => '0'
    );
\state_fu_236_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_3,
      Q => \state_fu_236_reg_n_0_[1]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_demod_0_0_0 is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXIS_TKEEP : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXIS_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TREADY : out STD_LOGIC;
    S_AXIS_TSTRB : in STD_LOGIC_VECTOR ( 1 downto 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 7 downto 0 );
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TREADY : in STD_LOGIC;
    M_AXIS_TSTRB : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TVALID : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_manchester_demod_0_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_manchester_demod_0_0_0 : entity is "design_1_manchester_demod_0_0_0,manchester_demod_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_manchester_demod_0_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_manchester_demod_0_0_0 : entity is "HLS";
  attribute x_core_info : string;
  attribute x_core_info of design_1_manchester_demod_0_0_0 : entity is "manchester_demod_0,Vivado 2026.1";
end design_1_manchester_demod_0_0_0;

architecture STRUCTURE of design_1_manchester_demod_0_0_0 is
  attribute downgradeipidentifiedwarnings of U0 : label is "yes";
  attribute sdx_kernel : string;
  attribute sdx_kernel of U0 : label is "true";
  attribute sdx_kernel_synth_inst : string;
  attribute sdx_kernel_synth_inst of U0 : label is "U0";
  attribute sdx_kernel_type : string;
  attribute sdx_kernel_type of U0 : label is "hls";
  attribute x_interface_info : string;
  attribute x_interface_info of M_AXIS_TREADY : signal is "xilinx.com:interface:axis:1.0 M_AXIS TREADY";
  attribute x_interface_info of M_AXIS_TVALID : signal is "xilinx.com:interface:axis:1.0 M_AXIS TVALID";
  attribute x_interface_info of S_AXIS_TREADY : signal is "xilinx.com:interface:axis:1.0 S_AXIS TREADY";
  attribute x_interface_info of S_AXIS_TVALID : signal is "xilinx.com:interface:axis:1.0 S_AXIS TVALID";
  attribute x_interface_info of ap_clk : signal is "xilinx.com:signal:clock:1.0 ap_clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of ap_clk : signal is "slave ap_clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of ap_clk : signal is "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 153600000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, INSERT_VIP 0";
  attribute x_interface_info of ap_rst_n : signal is "xilinx.com:signal:reset:1.0 ap_rst_n RST";
  attribute x_interface_mode of ap_rst_n : signal is "slave ap_rst_n";
  attribute x_interface_parameter of ap_rst_n : signal is "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute x_interface_info of M_AXIS_TDATA : signal is "xilinx.com:interface:axis:1.0 M_AXIS TDATA";
  attribute x_interface_mode of M_AXIS_TDATA : signal is "master M_AXIS";
  attribute x_interface_parameter of M_AXIS_TDATA : signal is "XIL_INTERFACENAME M_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of M_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 M_AXIS TKEEP";
  attribute x_interface_info of M_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 M_AXIS TLAST";
  attribute x_interface_info of M_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 M_AXIS TSTRB";
  attribute x_interface_info of S_AXIS_TDATA : signal is "xilinx.com:interface:axis:1.0 S_AXIS TDATA";
  attribute x_interface_mode of S_AXIS_TDATA : signal is "slave S_AXIS";
  attribute x_interface_parameter of S_AXIS_TDATA : signal is "XIL_INTERFACENAME S_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of S_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 S_AXIS TKEEP";
  attribute x_interface_info of S_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 S_AXIS TLAST";
  attribute x_interface_info of S_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 S_AXIS TSTRB";
begin
U0: entity work.design_1_manchester_demod_0_0_0_manchester_demod_0
     port map (
      M_AXIS_TDATA(7 downto 0) => M_AXIS_TDATA(7 downto 0),
      M_AXIS_TKEEP(0) => M_AXIS_TKEEP(0),
      M_AXIS_TLAST(0) => M_AXIS_TLAST(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TSTRB(0) => M_AXIS_TSTRB(0),
      M_AXIS_TVALID => M_AXIS_TVALID,
      S_AXIS_TDATA(15 downto 0) => S_AXIS_TDATA(15 downto 0),
      S_AXIS_TKEEP(1 downto 0) => B"00",
      S_AXIS_TLAST(0) => '0',
      S_AXIS_TREADY => S_AXIS_TREADY,
      S_AXIS_TSTRB(1 downto 0) => B"00",
      S_AXIS_TVALID => S_AXIS_TVALID,
      ap_clk => ap_clk,
      ap_rst_n => ap_rst_n
    );
end STRUCTURE;
