-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Fri Jul 17 23:02:45 2026
-- Host        : NicoLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ bd_0_hls_inst_0_sim_netlist.vhdl
-- Design      : bd_0_hls_inst_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu48dr-ffvg1517-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both is
  port (
    ack_in_t_reg_0 : out STD_LOGIC;
    hb_val_2_fu_567_p2 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    p_0_in5_in : out STD_LOGIC;
    ap_enable_reg_pp0_iter0_reg : out STD_LOGIC;
    CO : out STD_LOGIC_VECTOR ( 0 to 0 );
    D : out STD_LOGIC_VECTOR ( 5 downto 0 );
    \cnt_fu_244_reg[4]\ : out STD_LOGIC_VECTOR ( 4 downto 0 );
    \dc_fu_192_reg[13]\ : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \level_reg_1921_reg[0]\ : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 5 downto 0 );
    ack_in_t_reg_1 : in STD_LOGIC;
    \cnt_fu_244_reg[0]\ : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \cnt_fu_244_reg[4]_0\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    \cnt_fu_244_reg[0]_0\ : in STD_LOGIC;
    \cnt_fu_244_reg[0]_1\ : in STD_LOGIC;
    level_reg_1921 : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \dc_fu_192_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both is
  signal \^co\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal S_AXIS_TVALID_int_regslice : STD_LOGIC;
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
  signal \cnt_fu_244[2]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_2_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_3_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_4_n_0\ : STD_LOGIC;
  signal \cnt_fu_244[3]_i_5_n_0\ : STD_LOGIC;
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
  signal \hb_val_2_reg_1936[0]_i_2_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_3_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_4_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_5_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_6_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_7_n_0\ : STD_LOGIC;
  signal \hb_val_2_reg_1936[0]_i_8_n_0\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal load_p2 : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal sext_ln80_2_fu_427_p1 : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_acc_fu_188_reg[4]_i_19_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_acc_fu_188_reg[4]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \NLW_acc_fu_188_reg[4]_i_20_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_dc_fu_192_reg[15]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  signal \NLW_dc_fu_192_reg[7]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 5 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair48";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \acc_fu_188[0]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \acc_fu_188[1]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \acc_fu_188[2]_i_1\ : label is "soft_lutpair50";
  attribute SOFT_HLUTNM of \acc_fu_188[3]_i_1\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \acc_fu_188[5]_i_1\ : label is "soft_lutpair49";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \acc_fu_188_reg[4]_i_19\ : label is 35;
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \acc_fu_188_reg[4]_i_2\ : label is 11;
  attribute ADDER_THRESHOLD of \acc_fu_188_reg[4]_i_20\ : label is 35;
  attribute SOFT_HLUTNM of ack_in_t_i_2 : label is "soft_lutpair48";
  attribute SOFT_HLUTNM of \boundary_reg_1932[0]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \cnt_fu_244[0]_i_1\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \cnt_fu_244[2]_i_1\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \cnt_fu_244[3]_i_2\ : label is "soft_lutpair45";
  attribute SOFT_HLUTNM of \cnt_fu_244[3]_i_5\ : label is "soft_lutpair46";
  attribute SOFT_HLUTNM of \cnt_fu_244[4]_i_1\ : label is "soft_lutpair54";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_2\ : label is "soft_lutpair49";
  attribute ADDER_THRESHOLD of \dc_fu_192_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \dc_fu_192_reg[7]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \hb_val_2_reg_1936[0]_i_2\ : label is "soft_lutpair47";
  attribute SOFT_HLUTNM of \hb_val_2_reg_1936[0]_i_7\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \hb_val_2_reg_1936[0]_i_8\ : label is "soft_lutpair52";
  attribute SOFT_HLUTNM of \level_reg_1921[0]_i_1\ : label is "soft_lutpair53";
  attribute SOFT_HLUTNM of \rx_bits_2_reg_1962[7]_i_3\ : label is "soft_lutpair51";
  attribute SOFT_HLUTNM of \state[1]_i_1\ : label is "soft_lutpair51";
begin
  CO(0) <= \^co\(0);
  ack_in_t_reg_0 <= \^ack_in_t_reg_0\;
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BBFB"
    )
        port map (
      I0 => ack_in_t_reg_1,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TVALID,
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BBFF8080"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \state__0\(0),
      I2 => \^ack_in_t_reg_0\,
      I3 => ack_in_t_reg_1,
      I4 => \state__0\(1),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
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
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\acc_fu_188[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^co\(0),
      I1 => Q(0),
      O => D(0)
    );
\acc_fu_188[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => Q(1),
      I1 => Q(0),
      I2 => \^co\(0),
      O => D(1)
    );
\acc_fu_188[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => Q(2),
      I1 => \^co\(0),
      I2 => Q(0),
      I3 => Q(1),
      O => D(2)
    );
\acc_fu_188[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => Q(3),
      I1 => Q(1),
      I2 => Q(0),
      I3 => \^co\(0),
      I4 => Q(2),
      O => D(3)
    );
\acc_fu_188[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => Q(4),
      I1 => Q(2),
      I2 => \^co\(0),
      I3 => Q(0),
      I4 => Q(1),
      I5 => Q(3),
      O => D(4)
    );
\acc_fu_188[4]_i_10\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[0]\,
      I1 => dc_3_fu_431_p2(0),
      I2 => dc_3_fu_431_p2(1),
      I3 => \data_p1_reg_n_0_[1]\,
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
      I0 => sext_ln80_2_fu_427_p1(9),
      I1 => \dc_fu_192_reg[15]\(9),
      O => \acc_fu_188[4]_i_27_n_0\
    );
\acc_fu_188[4]_i_28\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(8),
      I1 => \dc_fu_192_reg[15]\(8),
      O => \acc_fu_188[4]_i_28_n_0\
    );
\acc_fu_188[4]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(7),
      I1 => \dc_fu_192_reg[15]\(7),
      O => \acc_fu_188[4]_i_29_n_0\
    );
\acc_fu_188[4]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[14]\,
      I1 => dc_3_fu_431_p2(14),
      I2 => \data_p1_reg_n_0_[15]\,
      I3 => dc_3_fu_431_p2(15),
      O => \acc_fu_188[4]_i_3_n_0\
    );
\acc_fu_188[4]_i_30\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(6),
      I1 => \dc_fu_192_reg[15]\(6),
      O => \acc_fu_188[4]_i_30_n_0\
    );
\acc_fu_188[4]_i_31\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(5),
      I1 => \dc_fu_192_reg[15]\(5),
      O => \acc_fu_188[4]_i_31_n_0\
    );
\acc_fu_188[4]_i_32\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(4),
      I1 => \dc_fu_192_reg[15]\(4),
      O => \acc_fu_188[4]_i_32_n_0\
    );
\acc_fu_188[4]_i_33\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(3),
      I1 => \dc_fu_192_reg[15]\(3),
      O => \acc_fu_188[4]_i_33_n_0\
    );
\acc_fu_188[4]_i_34\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(2),
      I1 => \dc_fu_192_reg[15]\(2),
      O => \acc_fu_188[4]_i_34_n_0\
    );
\acc_fu_188[4]_i_35\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(1),
      I1 => \dc_fu_192_reg[15]\(1),
      O => \acc_fu_188[4]_i_35_n_0\
    );
\acc_fu_188[4]_i_36\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(0),
      I1 => \dc_fu_192_reg[15]\(0),
      O => \acc_fu_188[4]_i_36_n_0\
    );
\acc_fu_188[4]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[12]\,
      I1 => dc_3_fu_431_p2(12),
      I2 => dc_3_fu_431_p2(13),
      I3 => \data_p1_reg_n_0_[13]\,
      O => \acc_fu_188[4]_i_4_n_0\
    );
\acc_fu_188[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[10]\,
      I1 => dc_3_fu_431_p2(10),
      I2 => dc_3_fu_431_p2(11),
      I3 => \data_p1_reg_n_0_[11]\,
      O => \acc_fu_188[4]_i_5_n_0\
    );
\acc_fu_188[4]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[8]\,
      I1 => dc_3_fu_431_p2(8),
      I2 => dc_3_fu_431_p2(9),
      I3 => \data_p1_reg_n_0_[9]\,
      O => \acc_fu_188[4]_i_6_n_0\
    );
\acc_fu_188[4]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[6]\,
      I1 => dc_3_fu_431_p2(6),
      I2 => dc_3_fu_431_p2(7),
      I3 => \data_p1_reg_n_0_[7]\,
      O => \acc_fu_188[4]_i_7_n_0\
    );
\acc_fu_188[4]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[4]\,
      I1 => dc_3_fu_431_p2(4),
      I2 => dc_3_fu_431_p2(5),
      I3 => \data_p1_reg_n_0_[5]\,
      O => \acc_fu_188[4]_i_8_n_0\
    );
\acc_fu_188[4]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2F02"
    )
        port map (
      I0 => \data_p1_reg_n_0_[2]\,
      I1 => dc_3_fu_431_p2(2),
      I2 => dc_3_fu_431_p2(3),
      I3 => \data_p1_reg_n_0_[3]\,
      O => \acc_fu_188[4]_i_9_n_0\
    );
\acc_fu_188[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFD0"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_5_n_0\,
      I1 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      I2 => ack_in_t_reg_1,
      I3 => \cnt_fu_244_reg[0]\(0),
      O => \ap_CS_fsm_reg[0]\(0)
    );
\acc_fu_188[5]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => Q(5),
      I1 => \hb_val_2_reg_1936[0]_i_2_n_0\,
      I2 => Q(4),
      O => D(5)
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
      DI(1 downto 0) => sext_ln80_2_fu_427_p1(9 downto 8),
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
      CO(7) => \^co\(0),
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
      DI(7 downto 0) => sext_ln80_2_fu_427_p1(7 downto 0),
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
      I3 => ack_in_t_reg_1,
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
\boundary_reg_1932[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      I1 => \hb_val_2_reg_1936[0]_i_5_n_0\,
      O => p_0_in5_in
    );
\cnt_fu_244[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"5555ABAA"
    )
        port map (
      I0 => \cnt_fu_244[3]_i_4_n_0\,
      I1 => \cnt_fu_244_reg[4]_0\(1),
      I2 => \cnt_fu_244_reg[4]_0\(2),
      I3 => \cnt_fu_244[2]_i_2_n_0\,
      I4 => \cnt_fu_244_reg[4]_0\(0),
      O => \cnt_fu_244_reg[4]\(0)
    );
\cnt_fu_244[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"2DE1F0F0"
    )
        port map (
      I0 => \cnt_fu_244[2]_i_2_n_0\,
      I1 => \cnt_fu_244[3]_i_4_n_0\,
      I2 => \cnt_fu_244_reg[4]_0\(2),
      I3 => \cnt_fu_244_reg[4]_0\(0),
      I4 => \cnt_fu_244_reg[4]_0\(1),
      O => \cnt_fu_244_reg[4]\(1)
    );
\cnt_fu_244[2]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \cnt_fu_244_reg[4]_0\(5),
      I1 => \cnt_fu_244_reg[4]_0\(4),
      I2 => \cnt_fu_244_reg[4]_0\(3),
      O => \cnt_fu_244[2]_i_2_n_0\
    );
\cnt_fu_244[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22F2F222"
    )
        port map (
      I0 => \cnt_fu_244[3]_i_2_n_0\,
      I1 => \cnt_fu_244[3]_i_3_n_0\,
      I2 => \cnt_fu_244[3]_i_4_n_0\,
      I3 => \cnt_fu_244[3]_i_5_n_0\,
      I4 => \cnt_fu_244_reg[4]_0\(3),
      O => \cnt_fu_244_reg[4]\(2)
    );
\cnt_fu_244[3]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"11111113"
    )
        port map (
      I0 => \cnt_fu_244[2]_i_2_n_0\,
      I1 => \cnt_fu_244[3]_i_4_n_0\,
      I2 => \cnt_fu_244_reg[4]_0\(2),
      I3 => \cnt_fu_244_reg[4]_0\(1),
      I4 => \cnt_fu_244_reg[4]_0\(0),
      O => \cnt_fu_244[3]_i_2_n_0\
    );
\cnt_fu_244[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAB555555555555"
    )
        port map (
      I0 => \cnt_fu_244_reg[4]_0\(3),
      I1 => \cnt_fu_244_reg[4]_0\(4),
      I2 => \cnt_fu_244_reg[4]_0\(5),
      I3 => \cnt_fu_244_reg[4]_0\(0),
      I4 => \cnt_fu_244_reg[4]_0\(1),
      I5 => \cnt_fu_244_reg[4]_0\(2),
      O => \cnt_fu_244[3]_i_3_n_0\
    );
\cnt_fu_244[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"A9995999"
    )
        port map (
      I0 => \^co\(0),
      I1 => \cnt_fu_244_reg[0]_0\,
      I2 => \cnt_fu_244_reg[0]_1\,
      I3 => \cnt_fu_244_reg[0]\(1),
      I4 => level_reg_1921(0),
      O => \cnt_fu_244[3]_i_4_n_0\
    );
\cnt_fu_244[3]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \cnt_fu_244_reg[4]_0\(0),
      I1 => \cnt_fu_244_reg[4]_0\(1),
      I2 => \cnt_fu_244_reg[4]_0\(2),
      O => \cnt_fu_244[3]_i_5_n_0\
    );
\cnt_fu_244[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_5_n_0\,
      I1 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      O => \cnt_fu_244_reg[4]\(3)
    );
\cnt_fu_244[5]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"4"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_5_n_0\,
      I1 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      O => \cnt_fu_244_reg[4]\(4)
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
      INIT => X"A2C0"
    )
        port map (
      I0 => ack_in_t_reg_1,
      I1 => \state__0\(0),
      I2 => S_AXIS_TVALID,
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
      I0 => \^ack_in_t_reg_0\,
      I1 => S_AXIS_TVALID,
      O => load_p2
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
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
      CE => load_p2,
      D => S_AXIS_TDATA(9),
      Q => \data_p2_reg_n_0_[9]\,
      R => '0'
    );
\dc_fu_192[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(0),
      I1 => \dc_fu_192_reg[15]\(0),
      O => \dc_fu_192_reg[13]\(0)
    );
\dc_fu_192[15]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(8),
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
      I0 => sext_ln80_2_fu_427_p1(9),
      I1 => \dc_fu_192_reg[15]\(9),
      O => \dc_fu_192[15]_i_9_n_0\
    );
\dc_fu_192[7]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(0),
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
      I0 => sext_ln80_2_fu_427_p1(7),
      I1 => \dc_fu_192_reg[15]\(7),
      O => \dc_fu_192[7]_i_3_n_0\
    );
\dc_fu_192[7]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(6),
      I1 => \dc_fu_192_reg[15]\(6),
      O => \dc_fu_192[7]_i_4_n_0\
    );
\dc_fu_192[7]_i_5\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(5),
      I1 => \dc_fu_192_reg[15]\(5),
      O => \dc_fu_192[7]_i_5_n_0\
    );
\dc_fu_192[7]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(4),
      I1 => \dc_fu_192_reg[15]\(4),
      O => \dc_fu_192[7]_i_6_n_0\
    );
\dc_fu_192[7]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(3),
      I1 => \dc_fu_192_reg[15]\(3),
      O => \dc_fu_192[7]_i_7_n_0\
    );
\dc_fu_192[7]_i_8\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(2),
      I1 => \dc_fu_192_reg[15]\(2),
      O => \dc_fu_192[7]_i_8_n_0\
    );
\dc_fu_192[7]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sext_ln80_2_fu_427_p1(1),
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
      DI(1 downto 0) => sext_ln80_2_fu_427_p1(9 downto 8),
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
      O(7 downto 0) => sext_ln80_2_fu_427_p1(9 downto 2),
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
      DI(7 downto 0) => sext_ln80_2_fu_427_p1(7 downto 0),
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
      O(7 downto 6) => sext_ln80_2_fu_427_p1(1 downto 0),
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
\hb_val_2_reg_1936[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF6A0000FF6AFF6A"
    )
        port map (
      I0 => Q(5),
      I1 => \hb_val_2_reg_1936[0]_i_2_n_0\,
      I2 => Q(4),
      I3 => \hb_val_2_reg_1936[0]_i_3_n_0\,
      I4 => \hb_val_2_reg_1936[0]_i_4_n_0\,
      I5 => \hb_val_2_reg_1936[0]_i_5_n_0\,
      O => hb_val_2_fu_567_p2(0)
    );
\hb_val_2_reg_1936[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => Q(3),
      I1 => Q(1),
      I2 => Q(0),
      I3 => \^co\(0),
      I4 => Q(2),
      O => \hb_val_2_reg_1936[0]_i_2_n_0\
    );
\hb_val_2_reg_1936[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFAAAAAAA8"
    )
        port map (
      I0 => Q(3),
      I1 => Q(1),
      I2 => Q(0),
      I3 => \^co\(0),
      I4 => Q(2),
      I5 => Q(4),
      O => \hb_val_2_reg_1936[0]_i_3_n_0\
    );
\hb_val_2_reg_1936[0]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AEAE5540FFEE0000"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_6_n_0\,
      I1 => \cnt_fu_244[3]_i_4_n_0\,
      I2 => \cnt_fu_244_reg[4]_0\(0),
      I3 => \cnt_fu_244[3]_i_2_n_0\,
      I4 => \cnt_fu_244_reg[4]_0\(5),
      I5 => \hb_val_2_reg_1936[0]_i_7_n_0\,
      O => \hb_val_2_reg_1936[0]_i_4_n_0\
    );
\hb_val_2_reg_1936[0]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"33333333999F139F"
    )
        port map (
      I0 => \hb_val_2_reg_1936[0]_i_8_n_0\,
      I1 => \cnt_fu_244_reg[4]_0\(4),
      I2 => \cnt_fu_244[3]_i_2_n_0\,
      I3 => \cnt_fu_244[3]_i_4_n_0\,
      I4 => \cnt_fu_244_reg[4]_0\(0),
      I5 => \hb_val_2_reg_1936[0]_i_6_n_0\,
      O => \hb_val_2_reg_1936[0]_i_5_n_0\
    );
\hb_val_2_reg_1936[0]_i_6\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter0,
      I1 => \cnt_fu_244_reg[0]\(1),
      O => \hb_val_2_reg_1936[0]_i_6_n_0\
    );
\hb_val_2_reg_1936[0]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \cnt_fu_244_reg[4]_0\(1),
      I1 => \cnt_fu_244_reg[4]_0\(2),
      I2 => \cnt_fu_244_reg[4]_0\(3),
      I3 => \cnt_fu_244_reg[4]_0\(4),
      O => \hb_val_2_reg_1936[0]_i_7_n_0\
    );
\hb_val_2_reg_1936[0]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \cnt_fu_244_reg[4]_0\(3),
      I1 => \cnt_fu_244_reg[4]_0\(2),
      I2 => \cnt_fu_244_reg[4]_0\(1),
      O => \hb_val_2_reg_1936[0]_i_8_n_0\
    );
\level_reg_1921[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \^co\(0),
      I1 => ack_in_t_reg_1,
      I2 => level_reg_1921(0),
      O => \level_reg_1921_reg[0]\
    );
\rx_bits_2_reg_1962[7]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter0,
      I1 => S_AXIS_TVALID_int_regslice,
      O => ap_enable_reg_pp0_iter0_reg
    );
\state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DDFF8080"
    )
        port map (
      I0 => state(1),
      I1 => S_AXIS_TVALID,
      I2 => \^ack_in_t_reg_0\,
      I3 => ack_in_t_reg_1,
      I4 => S_AXIS_TVALID_int_regslice,
      O => \state[0]_i_1_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFBB"
    )
        port map (
      I0 => ack_in_t_reg_1,
      I1 => S_AXIS_TVALID_int_regslice,
      I2 => S_AXIS_TVALID,
      I3 => state(1),
      O => \state[1]_i_1_n_0\
    );
\state_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \state[0]_i_1_n_0\,
      Q => S_AXIS_TVALID_int_regslice,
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1\ is
  port (
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    load_p2 : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1\ : entity is "manchester_demod_0_regslice_both";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1\ is
  signal \^m_axis_tkeep\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__1_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__1_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \data_p2[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__1\ : label is "soft_lutpair42";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__1\ : label is "soft_lutpair42";
begin
  M_AXIS_TKEEP(0) <= \^m_axis_tkeep\(0);
\FSM_sequential_state[0]_i_1__1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFDD"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => load_p2,
      I3 => \state__0\(0),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FC4CCC4C"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => load_p2,
      I4 => ack_in_t_reg_n_0,
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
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
      D => \next__0\(1),
      Q => \state__0\(1),
      R => SR(0)
    );
\ack_in_t_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF30CC"
    )
        port map (
      I0 => load_p2,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1_0\ is
  port (
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    load_p2 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \data_p2_reg[0]_i_2_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1_0\ : entity is "manchester_demod_0_regslice_both";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1_0\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1_0\ is
  signal \^m_axis_tlast\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal M_AXIS_TLAST_int_regslice : STD_LOGIC_VECTOR ( 0 to 0 );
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
  signal \data_p2[0]_i_19_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_4_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_5_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_6_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_7_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_8_n_0\ : STD_LOGIC;
  signal \data_p2[0]_i_9_n_0\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_3\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_4\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_5\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_6\ : STD_LOGIC;
  signal \data_p2_reg[0]_i_2_n_7\ : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_data_p2_reg[0]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_data_p2_reg[0]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__2\ : label is "soft_lutpair44";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__2\ : label is "soft_lutpair44";
  attribute SOFT_HLUTNM of \data_p2[0]_i_11\ : label is "soft_lutpair43";
  attribute SOFT_HLUTNM of \data_p2[0]_i_9\ : label is "soft_lutpair43";
begin
  M_AXIS_TLAST(0) <= \^m_axis_tlast\(0);
\FSM_sequential_state[0]_i_1__2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFDD"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => load_p2,
      I3 => \state__0\(0),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FC4CCC4C"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => load_p2,
      I4 => ack_in_t_reg_n_0,
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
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
      D => \next__0\(1),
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
      INIT => X"BA8A"
    )
        port map (
      I0 => M_AXIS_TLAST_int_regslice(0),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => data_p2(0),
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
      I0 => M_AXIS_TLAST_int_regslice(0),
      I1 => ack_in_t_reg_n_0,
      I2 => load_p2,
      I3 => data_p2(0),
      O => \data_p2[0]_i_1_n_0\
    );
\data_p2[0]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6F6F6FF9F6F6F66F"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(13),
      I1 => Q(13),
      I2 => \data_p2_reg[0]_i_2_0\(12),
      I3 => \data_p2[0]_i_13_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(11),
      I5 => Q(12),
      O => \data_p2[0]_i_10_n_0\
    );
\data_p2[0]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55555556"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(14),
      I1 => \data_p2_reg[0]_i_2_0\(12),
      I2 => \data_p2[0]_i_13_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(11),
      I4 => \data_p2_reg[0]_i_2_0\(13),
      O => \data_p2[0]_i_11_n_0\
    );
\data_p2[0]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6FF9F66F"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(10),
      I1 => Q(10),
      I2 => \data_p2_reg[0]_i_2_0\(9),
      I3 => \data_p2[0]_i_18_n_0\,
      I4 => Q(9),
      O => \data_p2[0]_i_12_n_0\
    );
\data_p2[0]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(10),
      I1 => \data_p2_reg[0]_i_2_0\(8),
      I2 => \data_p2_reg[0]_i_2_0\(6),
      I3 => \data_p2[0]_i_15_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(7),
      I5 => \data_p2_reg[0]_i_2_0\(9),
      O => \data_p2[0]_i_13_n_0\
    );
\data_p2[0]_i_14\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6FF9F66F"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(7),
      I1 => Q(7),
      I2 => \data_p2_reg[0]_i_2_0\(6),
      I3 => \data_p2[0]_i_15_n_0\,
      I4 => Q(6),
      O => \data_p2[0]_i_14_n_0\
    );
\data_p2[0]_i_15\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(5),
      I1 => \data_p2_reg[0]_i_2_0\(3),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      I3 => \data_p2_reg[0]_i_2_0\(1),
      I4 => \data_p2_reg[0]_i_2_0\(2),
      I5 => \data_p2_reg[0]_i_2_0\(4),
      O => \data_p2[0]_i_15_n_0\
    );
\data_p2[0]_i_16\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6FF9F66F"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(4),
      I1 => Q(4),
      I2 => \data_p2_reg[0]_i_2_0\(3),
      I3 => \data_p2[0]_i_19_n_0\,
      I4 => Q(3),
      O => \data_p2[0]_i_16_n_0\
    );
\data_p2[0]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5555555555555556"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(5),
      I1 => \data_p2_reg[0]_i_2_0\(3),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      I3 => \data_p2_reg[0]_i_2_0\(1),
      I4 => \data_p2_reg[0]_i_2_0\(2),
      I5 => \data_p2_reg[0]_i_2_0\(4),
      O => \data_p2[0]_i_17_n_0\
    );
\data_p2[0]_i_18\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(8),
      I1 => \data_p2_reg[0]_i_2_0\(6),
      I2 => \data_p2[0]_i_15_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(7),
      O => \data_p2[0]_i_18_n_0\
    );
\data_p2[0]_i_19\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FE"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(2),
      I1 => \data_p2_reg[0]_i_2_0\(1),
      I2 => \data_p2_reg[0]_i_2_0\(0),
      O => \data_p2[0]_i_19_n_0\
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
\data_p2[0]_i_4\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \data_p2[0]_i_10_n_0\,
      I1 => Q(14),
      I2 => \data_p2[0]_i_11_n_0\,
      O => \data_p2[0]_i_4_n_0\
    );
\data_p2[0]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4114"
    )
        port map (
      I0 => \data_p2[0]_i_12_n_0\,
      I1 => Q(11),
      I2 => \data_p2[0]_i_13_n_0\,
      I3 => \data_p2_reg[0]_i_2_0\(11),
      O => \data_p2[0]_i_5_n_0\
    );
\data_p2[0]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4444444111111114"
    )
        port map (
      I0 => \data_p2[0]_i_14_n_0\,
      I1 => Q(8),
      I2 => \data_p2_reg[0]_i_2_0\(7),
      I3 => \data_p2[0]_i_15_n_0\,
      I4 => \data_p2_reg[0]_i_2_0\(6),
      I5 => \data_p2_reg[0]_i_2_0\(8),
      O => \data_p2[0]_i_6_n_0\
    );
\data_p2[0]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"14"
    )
        port map (
      I0 => \data_p2[0]_i_16_n_0\,
      I1 => Q(5),
      I2 => \data_p2[0]_i_17_n_0\,
      O => \data_p2[0]_i_7_n_0\
    );
\data_p2[0]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0042001884002100"
    )
        port map (
      I0 => Q(1),
      I1 => \data_p2_reg[0]_i_2_0\(2),
      I2 => \data_p2_reg[0]_i_2_0\(1),
      I3 => \data_p2_reg[0]_i_2_0\(0),
      I4 => Q(2),
      I5 => Q(0),
      O => \data_p2[0]_i_8_n_0\
    );
\data_p2[0]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000001"
    )
        port map (
      I0 => \data_p2_reg[0]_i_2_0\(14),
      I1 => \data_p2_reg[0]_i_2_0\(12),
      I2 => \data_p2[0]_i_13_n_0\,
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
      CO(5) => M_AXIS_TLAST_int_regslice(0),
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
entity \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized2\ is
  port (
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    \len_idx_fu_224_reg[0]\ : out STD_LOGIC;
    p_1_in : out STD_LOGIC_VECTOR ( 1 downto 0 );
    \state_fu_236_reg[1]\ : out STD_LOGIC;
    \state_fu_236_reg[0]\ : out STD_LOGIC;
    \ap_CS_fsm_reg[0]\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]_0\ : out STD_LOGIC;
    p_43_in : out STD_LOGIC;
    \ap_CS_fsm_reg[0]_1\ : out STD_LOGIC;
    hb_shift_fu_2160 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[1]\ : out STD_LOGIC;
    \ap_CS_fsm_reg[0]_2\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \ap_CS_fsm_reg[0]_3\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \payload_cnt_fu_204_reg[13]\ : out STD_LOGIC;
    \hb_shift_fu_216_reg[0]\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    \ap_CS_fsm_reg[0]_4\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \rx_bit_cnt_fu_228_reg[3]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_val_2_reg_1936_reg[0]\ : out STD_LOGIC_VECTOR ( 8 downto 0 );
    \ap_CS_fsm_reg[0]_5\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \payload_cnt_fu_204_reg[14]\ : out STD_LOGIC_VECTOR ( 8 downto 0 );
    \boundary_reg_1932_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln157_fu_670_p2 : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter3 : out STD_LOGIC;
    ap_block_pp0_stage0_11001_grp135_in : out STD_LOGIC;
    p_36_in : out STD_LOGIC;
    load_p2 : out STD_LOGIC;
    M_AXIS_TVALID : out STD_LOGIC;
    \payload_cnt_fu_204_reg[5]\ : out STD_LOGIC;
    \payload_cnt_fu_204_reg[10]\ : out STD_LOGIC;
    \hb_val_2_reg_1936_reg[0]_0\ : out STD_LOGIC;
    \len_idx_fu_224_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 7 downto 0 );
    ap_clk : in STD_LOGIC;
    \len_idx_fu_224_reg[0]_1\ : in STD_LOGIC;
    \state_fu_236_reg[1]_0\ : in STD_LOGIC;
    \state_fu_236_reg[0]_0\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 1 downto 0 );
    level_reg_1921 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \prev_level_reg_278_reg[0]\ : in STD_LOGIC;
    \armed_fu_200_reg[0]\ : in STD_LOGIC;
    \cnt_fu_244_reg[1]\ : in STD_LOGIC_VECTOR ( 4 downto 0 );
    \hb_shift_fu_216_reg[0]_0\ : in STD_LOGIC;
    CO : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    \state_fu_236_reg[0]_1\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \pre_run_fu_208_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    hb_shift_1_fu_877_p3 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \hb_shift_1_fu_877_p3__0\ : in STD_LOGIC_VECTOR ( 30 downto 0 );
    boundary_reg_1932 : in STD_LOGIC_VECTOR ( 0 to 0 );
    first_half_fu_196 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \first_half_fu_196_reg[0]\ : in STD_LOGIC;
    \rx_bit_cnt_fu_228_reg[3]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    \frame_len_fu_220_reg[7]\ : in STD_LOGIC_VECTOR ( 6 downto 0 );
    ap_rst_n : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    \data_p2_reg[7]_0\ : in STD_LOGIC;
    icmp_ln153_reg_1967_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    \rx_bits_2_reg_1962[7]_i_2_0\ : in STD_LOGIC;
    or_ln144_reg_1954_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    or_ln145_reg_1958_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    boundary_reg_1932_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    hb_parity_load_1_reg_1950_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln157_reg_1971_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln107_reg_1946_pp0_iter2_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln153_reg_1967 : in STD_LOGIC_VECTOR ( 0 to 0 );
    hb_parity_load_1_reg_1950 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p2_reg[5]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 );
    or_ln144_reg_1954 : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter2 : in STD_LOGIC;
    icmp_ln157_reg_1971 : in STD_LOGIC_VECTOR ( 0 to 0 );
    boundary_reg_1932_pp0_iter1_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln107_reg_1946 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \payload_cnt_fu_204_reg[15]\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \data_p1_reg[7]_0\ : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized2\ : entity is "manchester_demod_0_regslice_both";
end \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized2\;

architecture STRUCTURE of \decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized2\ is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal M_AXIS_TDATA_int_regslice : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal M_AXIS_TREADY_int_regslice : STD_LOGIC;
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__0_n_0\ : STD_LOGIC;
  signal \^ap_cs_fsm_reg[1]\ : STD_LOGIC;
  signal armed_fu_200051_out : STD_LOGIC;
  signal \cnt_fu_244[1]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[6]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2[7]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[7]\ : STD_LOGIC;
  signal first_half_fu_1960 : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_4_n_0\ : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_5_n_0\ : STD_LOGIC;
  signal \frame_len_fu_220[7]_i_6_n_0\ : STD_LOGIC;
  signal \hb_parity_fu_240[0]_i_2_n_0\ : STD_LOGIC;
  signal \hb_parity_fu_240[0]_i_3_n_0\ : STD_LOGIC;
  signal \^hb_shift_fu_2160\ : STD_LOGIC;
  signal \^hb_val_2_reg_1936_reg[0]\ : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \^icmp_ln157_fu_670_p2\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal load_p1 : STD_LOGIC;
  signal \^load_p2\ : STD_LOGIC;
  signal \next__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^p_1_in\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^p_43_in\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_4_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_6_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_7_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_8_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[15]_i_9_n_0\ : STD_LOGIC;
  signal \^payload_cnt_fu_204_reg[10]\ : STD_LOGIC;
  signal \^payload_cnt_fu_204_reg[13]\ : STD_LOGIC;
  signal \^payload_cnt_fu_204_reg[14]\ : STD_LOGIC_VECTOR ( 8 downto 0 );
  signal \^payload_cnt_fu_204_reg[5]\ : STD_LOGIC;
  signal \pre_run_fu_208[0]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[0]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[1]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[1]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[2]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[2]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_4_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_5_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_6_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_7_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[3]_i_8_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[4]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[4]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[5]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[5]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[5]_i_4_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[6]_i_2_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[7]_i_3_n_0\ : STD_LOGIC;
  signal \pre_run_fu_208[7]_i_4_n_0\ : STD_LOGIC;
  signal \rx_bit_cnt_fu_228[3]_i_4_n_0\ : STD_LOGIC;
  signal \^rx_bit_cnt_fu_228_reg[3]\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \rx_bits_2_reg_1962[7]_i_2_n_0\ : STD_LOGIC;
  signal \rx_bits_2_reg_1962[7]_i_4_n_0\ : STD_LOGIC;
  signal \rx_bits_2_reg_1962[7]_i_5_n_0\ : STD_LOGIC;
  signal \rx_bits_2_reg_1962[7]_i_6_n_0\ : STD_LOGIC;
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
  signal \rx_bits_fu_232[6]_i_48_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_49_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_50_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_51_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_52_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_53_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_54_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_55_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_56_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_57_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_58_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_59_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_5_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_60_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_61_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_62_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_6_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_7_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_8_n_0\ : STD_LOGIC;
  signal \rx_bits_fu_232[6]_i_9_n_0\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state_fu_236 : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state_fu_236[0]_i_3_n_0\ : STD_LOGIC;
  signal \state_fu_236[0]_i_4_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_10_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_11_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_12_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_13_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_14_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_2_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_3_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_4_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_5_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_6_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_7_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_8_n_0\ : STD_LOGIC;
  signal \state_fu_236[1]_i_9_n_0\ : STD_LOGIC;
  signal xor_ln124_fu_1675_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__0\ : label is "soft_lutpair17";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "ZERO:01,TWO:10,ONE:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__0\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_1 : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_2 : label is "soft_lutpair41";
  attribute SOFT_HLUTNM of \armed_fu_200[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \cnt_fu_244[5]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \data_p1[1]_i_1__0\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_p1[3]_i_1__0\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \data_p1[6]_i_1__0\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \data_p1[7]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \data_p2[1]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \data_p2[3]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \data_p2[6]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \data_p2[7]_i_2\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \frame_len_fu_220[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \frame_len_fu_220[1]_i_1\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \frame_len_fu_220[2]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \frame_len_fu_220[3]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \frame_len_fu_220[4]_i_1\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \frame_len_fu_220[5]_i_1\ : label is "soft_lutpair39";
  attribute SOFT_HLUTNM of \frame_len_fu_220[6]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_3\ : label is "soft_lutpair40";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_4\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_6\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \frame_len_fu_220[7]_i_7\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \icmp_ln157_reg_1971[0]_i_1\ : label is "soft_lutpair15";
  attribute SOFT_HLUTNM of \len_idx_fu_224[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[11]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[12]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[15]_i_1\ : label is "soft_lutpair32";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[15]_i_8\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[8]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[9]_i_1\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \payload_cnt_load_reg_1975[15]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \pre_run_fu_208[0]_i_2\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pre_run_fu_208[1]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \pre_run_fu_208[2]_i_3\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \pre_run_fu_208[3]_i_3\ : label is "soft_lutpair16";
  attribute SOFT_HLUTNM of \pre_run_fu_208[3]_i_4\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \pre_run_fu_208[3]_i_5\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \pre_run_fu_208[3]_i_8\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \pre_run_fu_208[4]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \pre_run_fu_208[4]_i_3\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \pre_run_fu_208[5]_i_1\ : label is "soft_lutpair35";
  attribute SOFT_HLUTNM of \pre_run_fu_208[5]_i_3\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \pre_run_fu_208[5]_i_4\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \pre_run_fu_208[7]_i_2\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_4\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \rx_bits_2_reg_1962[7]_i_1\ : label is "soft_lutpair38";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_13\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_15\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_18\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_19\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_2\ : label is "soft_lutpair37";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_20\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_21\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_23\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_24\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_25\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_26\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_27\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_31\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_33\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_36\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_38\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_39\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_46\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_47\ : label is "soft_lutpair30";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_48\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_52\ : label is "soft_lutpair33";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_54\ : label is "soft_lutpair31";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_56\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \rx_bits_fu_232[6]_i_6\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \state_fu_236[0]_i_3\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \state_fu_236[0]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_11\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_13\ : label is "soft_lutpair36";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_7\ : label is "soft_lutpair34";
  attribute SOFT_HLUTNM of \state_fu_236[1]_i_8\ : label is "soft_lutpair7";
begin
  E(0) <= \^e\(0);
  M_AXIS_TVALID <= \^m_axis_tvalid\;
  SR(0) <= \^sr\(0);
  \ap_CS_fsm_reg[1]\ <= \^ap_cs_fsm_reg[1]\;
  hb_shift_fu_2160 <= \^hb_shift_fu_2160\;
  \hb_val_2_reg_1936_reg[0]\(8 downto 0) <= \^hb_val_2_reg_1936_reg[0]\(8 downto 0);
  icmp_ln157_fu_670_p2(0) <= \^icmp_ln157_fu_670_p2\(0);
  load_p2 <= \^load_p2\;
  p_1_in(1 downto 0) <= \^p_1_in\(1 downto 0);
  p_43_in <= \^p_43_in\;
  \payload_cnt_fu_204_reg[10]\ <= \^payload_cnt_fu_204_reg[10]\;
  \payload_cnt_fu_204_reg[13]\ <= \^payload_cnt_fu_204_reg[13]\;
  \payload_cnt_fu_204_reg[14]\(8 downto 0) <= \^payload_cnt_fu_204_reg[14]\(8 downto 0);
  \payload_cnt_fu_204_reg[5]\ <= \^payload_cnt_fu_204_reg[5]\;
  \rx_bit_cnt_fu_228_reg[3]\(0) <= \^rx_bit_cnt_fu_228_reg[3]\(0);
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFDD"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => \^load_p2\,
      I3 => \state__0\(0),
      O => \next__0\(0)
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7F7C000"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => \state__0\(0),
      I2 => \^load_p2\,
      I3 => M_AXIS_TREADY_int_regslice,
      I4 => \state__0\(1),
      O => \next__0\(1)
    );
\FSM_sequential_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \next__0\(0),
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
      D => \next__0\(1),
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
      I0 => \^load_p2\,
      I1 => \state__0\(0),
      I2 => M_AXIS_TREADY,
      I3 => \state__0\(1),
      I4 => M_AXIS_TREADY_int_regslice,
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
      Q => M_AXIS_TREADY_int_regslice,
      R => \^sr\(0)
    );
ap_enable_reg_pp0_iter1_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8F"
    )
        port map (
      I0 => Q(0),
      I1 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I2 => ap_rst_n,
      O => ap_enable_reg_pp0_iter3
    );
ap_enable_reg_pp0_iter1_i_2: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      O => ap_block_pp0_stage0_11001_grp135_in
    );
\armed_fu_200[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F101F000"
    )
        port map (
      I0 => \^hb_shift_fu_2160\,
      I1 => Q(0),
      I2 => armed_fu_200051_out,
      I3 => xor_ln124_fu_1675_p2(0),
      I4 => \armed_fu_200_reg[0]\,
      O => \ap_CS_fsm_reg[0]_1\
    );
\cnt_fu_244[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1111111DEEEEEEE2"
    )
        port map (
      I0 => \cnt_fu_244_reg[1]\(0),
      I1 => \cnt_fu_244[1]_i_2_n_0\,
      I2 => \cnt_fu_244_reg[1]\(4),
      I3 => \cnt_fu_244_reg[1]\(3),
      I4 => \cnt_fu_244_reg[1]\(2),
      I5 => \cnt_fu_244_reg[1]\(1),
      O => D(0)
    );
\cnt_fu_244[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"20002AAA8AAA8000"
    )
        port map (
      I0 => \^ap_cs_fsm_reg[1]\,
      I1 => level_reg_1921(0),
      I2 => Q(1),
      I3 => \hb_shift_fu_216_reg[0]_0\,
      I4 => \prev_level_reg_278_reg[0]\,
      I5 => CO(0),
      O => \cnt_fu_244[1]_i_2_n_0\
    );
\cnt_fu_244[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I1 => Q(1),
      I2 => ap_enable_reg_pp0_iter0,
      O => \^ap_cs_fsm_reg[1]\
    );
\data_p1[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BA8A"
    )
        port map (
      I0 => \data_p2_reg[5]_0\(0),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[0]\,
      O => \data_p1[0]_i_1__0_n_0\
    );
\data_p1[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7545"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(0),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[1]\,
      O => \data_p1[1]_i_1__0_n_0\
    );
\data_p1[2]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BA8A"
    )
        port map (
      I0 => \data_p2_reg[5]_0\(1),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[2]\,
      O => \data_p1[2]_i_1__0_n_0\
    );
\data_p1[3]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7545"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(1),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[3]\,
      O => \data_p1[3]_i_1__0_n_0\
    );
\data_p1[4]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BA8A"
    )
        port map (
      I0 => \data_p2_reg[5]_0\(2),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[4]\,
      O => \data_p1[4]_i_1__0_n_0\
    );
\data_p1[5]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BA8A"
    )
        port map (
      I0 => \data_p2_reg[5]_0\(3),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[5]\,
      O => \data_p1[5]_i_1__0_n_0\
    );
\data_p1[6]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7545"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(2),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[6]\,
      O => \data_p1[6]_i_1__0_n_0\
    );
\data_p1[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D088"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => \^load_p2\,
      I3 => \state__0\(0),
      O => load_p1
    );
\data_p1[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7545"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(3),
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \data_p2_reg_n_0_[7]\,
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
      I0 => \data_p1_reg[7]_0\(0),
      O => M_AXIS_TDATA_int_regslice(1)
    );
\data_p2[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(1),
      O => M_AXIS_TDATA_int_regslice(3)
    );
\data_p2[6]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(2),
      O => M_AXIS_TDATA_int_regslice(6)
    );
\data_p2[7]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000400"
    )
        port map (
      I0 => icmp_ln107_reg_1946(0),
      I1 => boundary_reg_1932_pp0_iter1_reg(0),
      I2 => icmp_ln157_reg_1971(0),
      I3 => ap_enable_reg_pp0_iter2,
      I4 => \data_p2[7]_i_3_n_0\,
      I5 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      O => \^load_p2\
    );
\data_p2[7]_i_2\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \data_p1_reg[7]_0\(3),
      O => M_AXIS_TDATA_int_regslice(7)
    );
\data_p2[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F777"
    )
        port map (
      I0 => icmp_ln153_reg_1967(0),
      I1 => hb_parity_load_1_reg_1950(0),
      I2 => \data_p2_reg[5]_0\(0),
      I3 => or_ln144_reg_1954(0),
      O => \data_p2[7]_i_3_n_0\
    );
\data_p2_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => \data_p2_reg[5]_0\(0),
      Q => \data_p2_reg_n_0_[0]\,
      R => '0'
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => M_AXIS_TDATA_int_regslice(1),
      Q => \data_p2_reg_n_0_[1]\,
      R => '0'
    );
\data_p2_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => \data_p2_reg[5]_0\(1),
      Q => \data_p2_reg_n_0_[2]\,
      R => '0'
    );
\data_p2_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => M_AXIS_TDATA_int_regslice(3),
      Q => \data_p2_reg_n_0_[3]\,
      R => '0'
    );
\data_p2_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => \data_p2_reg[5]_0\(2),
      Q => \data_p2_reg_n_0_[4]\,
      R => '0'
    );
\data_p2_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => \data_p2_reg[5]_0\(3),
      Q => \data_p2_reg_n_0_[5]\,
      R => '0'
    );
\data_p2_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => M_AXIS_TDATA_int_regslice(6),
      Q => \data_p2_reg_n_0_[6]\,
      R => '0'
    );
\data_p2_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^load_p2\,
      D => M_AXIS_TDATA_int_regslice(7),
      Q => \data_p2_reg_n_0_[7]\,
      R => '0'
    );
\first_half_fu_196[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EEEFFFFF22200000"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \first_half_fu_196_reg[0]\,
      I2 => \state_fu_236_reg[1]_0\,
      I3 => \state_fu_236_reg[0]_0\,
      I4 => \rx_bit_cnt_fu_228[3]_i_4_n_0\,
      I5 => first_half_fu_196(0),
      O => \hb_val_2_reg_1936_reg[0]_0\
    );
\frame_len_fu_220[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AA8A"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => first_half_fu_196(0),
      I3 => \state_fu_236_reg[0]_1\(0),
      O => \^hb_val_2_reg_1936_reg[0]\(0)
    );
\frame_len_fu_220[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \^p_1_in\(0),
      I1 => \len_idx_fu_224_reg[0]_1\,
      O => \^p_1_in\(1)
    );
\frame_len_fu_220[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(1),
      I2 => \frame_len_fu_220_reg[7]\(0),
      O => \^hb_val_2_reg_1936_reg[0]\(1)
    );
\frame_len_fu_220[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(2),
      I2 => \frame_len_fu_220_reg[7]\(1),
      O => \^hb_val_2_reg_1936_reg[0]\(2)
    );
\frame_len_fu_220[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(3),
      I2 => \frame_len_fu_220_reg[7]\(2),
      O => \^hb_val_2_reg_1936_reg[0]\(3)
    );
\frame_len_fu_220[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(4),
      I2 => \frame_len_fu_220_reg[7]\(3),
      O => \^hb_val_2_reg_1936_reg[0]\(4)
    );
\frame_len_fu_220[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(5),
      I2 => \frame_len_fu_220_reg[7]\(4),
      O => \^hb_val_2_reg_1936_reg[0]\(5)
    );
\frame_len_fu_220[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A8"
    )
        port map (
      I0 => state_fu_236(1),
      I1 => \state_fu_236_reg[0]_1\(6),
      I2 => \frame_len_fu_220_reg[7]\(5),
      O => \^hb_val_2_reg_1936_reg[0]\(6)
    );
\frame_len_fu_220[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F2F2FFF2"
    )
        port map (
      I0 => \^p_1_in\(0),
      I1 => \len_idx_fu_224_reg[0]_1\,
      I2 => Q(0),
      I3 => armed_fu_200051_out,
      I4 => xor_ln124_fu_1675_p2(0),
      O => \len_idx_fu_224_reg[0]_0\(0)
    );
\frame_len_fu_220[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000001000000000"
    )
        port map (
      I0 => \frame_len_fu_220[7]_i_4_n_0\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => \frame_len_fu_220[7]_i_5_n_0\,
      I4 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I5 => \frame_len_fu_220[7]_i_6_n_0\,
      O => \^p_1_in\(0)
    );
\frame_len_fu_220[7]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"E0"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\(7),
      I1 => \frame_len_fu_220_reg[7]\(6),
      I2 => state_fu_236(1),
      O => \^hb_val_2_reg_1936_reg[0]\(7)
    );
\frame_len_fu_220[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF5757FF"
    )
        port map (
      I0 => \first_half_fu_196_reg[0]\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => hb_shift_1_fu_877_p3(0),
      I4 => first_half_fu_196(0),
      O => \frame_len_fu_220[7]_i_4_n_0\
    );
\frame_len_fu_220[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFFF"
    )
        port map (
      I0 => \rx_bit_cnt_fu_228_reg[3]_0\(3),
      I1 => \rx_bit_cnt_fu_228_reg[3]_0\(2),
      I2 => \rx_bit_cnt_fu_228_reg[3]_0\(0),
      I3 => \rx_bit_cnt_fu_228_reg[3]_0\(1),
      O => \frame_len_fu_220[7]_i_5_n_0\
    );
\frame_len_fu_220[7]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => boundary_reg_1932(0),
      I1 => \hb_shift_fu_216_reg[0]_0\,
      I2 => Q(1),
      O => \frame_len_fu_220[7]_i_6_n_0\
    );
\frame_len_fu_220[7]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^p_1_in\(0),
      I1 => \len_idx_fu_224_reg[0]_1\,
      O => state_fu_236(1)
    );
\hb_parity_fu_240[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF010000"
    )
        port map (
      I0 => \^e\(0),
      I1 => Q(0),
      I2 => \hb_parity_fu_240[0]_i_2_n_0\,
      I3 => armed_fu_200051_out,
      I4 => \hb_parity_fu_240[0]_i_3_n_0\,
      O => \ap_CS_fsm_reg[0]\
    );
\hb_parity_fu_240[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9090900000000000"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      I2 => \first_half_fu_196_reg[0]\,
      I3 => \state_fu_236_reg[0]_0\,
      I4 => \state_fu_236_reg[1]_0\,
      I5 => \rx_bit_cnt_fu_228[3]_i_4_n_0\,
      O => \hb_parity_fu_240[0]_i_2_n_0\
    );
\hb_parity_fu_240[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFEFFFFFF0000"
    )
        port map (
      I0 => \state_fu_236[0]_i_3_n_0\,
      I1 => \rx_bits_fu_232[6]_i_9_n_0\,
      I2 => \rx_bits_fu_232[6]_i_10_n_0\,
      I3 => armed_fu_200051_out,
      I4 => first_half_fu_1960,
      I5 => \first_half_fu_196_reg[0]\,
      O => \hb_parity_fu_240[0]_i_3_n_0\
    );
\hb_parity_fu_240[0]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"5400"
    )
        port map (
      I0 => \first_half_fu_196_reg[0]\,
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => \rx_bit_cnt_fu_228[3]_i_4_n_0\,
      O => first_half_fu_1960
    );
\hb_shift_fu_216[30]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000010000000"
    )
        port map (
      I0 => \state_fu_236_reg[1]_0\,
      I1 => \state_fu_236_reg[0]_0\,
      I2 => boundary_reg_1932(0),
      I3 => \hb_shift_fu_216_reg[0]_0\,
      I4 => Q(1),
      I5 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      O => \^hb_shift_fu_2160\
    );
\icmp_ln157_reg_1971[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \state_fu_236_reg[0]_0\,
      I1 => \state_fu_236_reg[1]_0\,
      O => \^icmp_ln157_fu_670_p2\(0)
    );
\len_idx_fu_224[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FBF0"
    )
        port map (
      I0 => xor_ln124_fu_1675_p2(0),
      I1 => armed_fu_200051_out,
      I2 => \^p_1_in\(0),
      I3 => \len_idx_fu_224_reg[0]_1\,
      O => \len_idx_fu_224_reg[0]\
    );
\payload_cnt_fu_204[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(10),
      I1 => \payload_cnt_fu_204_reg[15]\(8),
      I2 => \payload_cnt_fu_204_reg[15]\(6),
      I3 => \^payload_cnt_fu_204_reg[5]\,
      I4 => \payload_cnt_fu_204_reg[15]\(7),
      I5 => \payload_cnt_fu_204_reg[15]\(9),
      O => \^payload_cnt_fu_204_reg[14]\(5)
    );
\payload_cnt_fu_204[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(5),
      I1 => \payload_cnt_fu_204_reg[15]\(3),
      I2 => \payload_cnt_fu_204_reg[15]\(0),
      I3 => \payload_cnt_fu_204_reg[15]\(1),
      I4 => \payload_cnt_fu_204_reg[15]\(2),
      I5 => \payload_cnt_fu_204_reg[15]\(4),
      O => \^payload_cnt_fu_204_reg[5]\
    );
\payload_cnt_fu_204[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(11),
      I1 => \^payload_cnt_fu_204_reg[10]\,
      O => \^payload_cnt_fu_204_reg[14]\(6)
    );
\payload_cnt_fu_204[12]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(12),
      I1 => \^payload_cnt_fu_204_reg[10]\,
      I2 => \payload_cnt_fu_204_reg[15]\(11),
      O => \^payload_cnt_fu_204_reg[14]\(7)
    );
\payload_cnt_fu_204[14]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(14),
      I1 => \payload_cnt_fu_204_reg[15]\(12),
      I2 => \^payload_cnt_fu_204_reg[10]\,
      I3 => \payload_cnt_fu_204_reg[15]\(11),
      I4 => \payload_cnt_fu_204_reg[15]\(13),
      O => \^payload_cnt_fu_204_reg[14]\(8)
    );
\payload_cnt_fu_204[14]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(10),
      I1 => \payload_cnt_fu_204_reg[15]\(8),
      I2 => \payload_cnt_fu_204_reg[15]\(6),
      I3 => \^payload_cnt_fu_204_reg[5]\,
      I4 => \payload_cnt_fu_204_reg[15]\(7),
      I5 => \payload_cnt_fu_204_reg[15]\(9),
      O => \^payload_cnt_fu_204_reg[10]\
    );
\payload_cnt_fu_204[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F8"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_4_n_0\,
      I1 => state_fu_236(1),
      I2 => Q(0),
      O => \ap_CS_fsm_reg[0]_5\(0)
    );
\payload_cnt_fu_204[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"000000A200000000"
    )
        port map (
      I0 => boundary_reg_1932(0),
      I1 => \state_fu_236_reg[0]_0\,
      I2 => \state_fu_236_reg[1]_0\,
      I3 => \frame_len_fu_220[7]_i_5_n_0\,
      I4 => \frame_len_fu_220[7]_i_4_n_0\,
      I5 => \^p_43_in\,
      O => \boundary_reg_1932_reg[0]\(0)
    );
\payload_cnt_fu_204[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000006"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_6_n_0\,
      I1 => \state_fu_236_reg[0]_1\(11),
      I2 => \state_fu_236_reg[0]_1\(13),
      I3 => \state_fu_236_reg[0]_1\(15),
      I4 => \state_fu_236_reg[0]_1\(14),
      I5 => \state_fu_236_reg[0]_1\(12),
      O => \payload_cnt_fu_204[15]_i_4_n_0\
    );
\payload_cnt_fu_204[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"800000007FFFFFFF"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(13),
      I1 => \payload_cnt_fu_204_reg[15]\(11),
      I2 => \^payload_cnt_fu_204_reg[10]\,
      I3 => \payload_cnt_fu_204_reg[15]\(12),
      I4 => \payload_cnt_fu_204_reg[15]\(14),
      I5 => \payload_cnt_fu_204_reg[15]\(15),
      O => \^payload_cnt_fu_204_reg[13]\
    );
\payload_cnt_fu_204[15]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_7_n_0\,
      I1 => \state_fu_236_reg[0]_1\(9),
      I2 => \state_fu_236_reg[0]_1\(7),
      I3 => \frame_len_fu_220_reg[7]\(6),
      I4 => \state_fu_236_reg[0]_1\(10),
      I5 => \state_fu_236_reg[0]_1\(8),
      O => \payload_cnt_fu_204[15]_i_6_n_0\
    );
\payload_cnt_fu_204[15]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \payload_cnt_fu_204[15]_i_8_n_0\,
      I1 => \state_fu_236_reg[0]_1\(2),
      I2 => \frame_len_fu_220_reg[7]\(1),
      I3 => \state_fu_236_reg[0]_1\(5),
      I4 => \frame_len_fu_220_reg[7]\(4),
      I5 => \payload_cnt_fu_204[15]_i_9_n_0\,
      O => \payload_cnt_fu_204[15]_i_7_n_0\
    );
\payload_cnt_fu_204[15]_i_8\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\(3),
      I1 => \frame_len_fu_220_reg[7]\(2),
      I2 => \state_fu_236_reg[0]_1\(6),
      I3 => \frame_len_fu_220_reg[7]\(5),
      O => \payload_cnt_fu_204[15]_i_8_n_0\
    );
\payload_cnt_fu_204[15]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \frame_len_fu_220_reg[7]\(0),
      I1 => \state_fu_236_reg[0]_1\(1),
      I2 => \frame_len_fu_220_reg[7]\(3),
      I3 => \state_fu_236_reg[0]_1\(4),
      I4 => \^hb_val_2_reg_1936_reg[0]\(8),
      I5 => \state_fu_236_reg[0]_1\(0),
      O => \payload_cnt_fu_204[15]_i_9_n_0\
    );
\payload_cnt_fu_204[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(4),
      I1 => \payload_cnt_fu_204_reg[15]\(2),
      I2 => \payload_cnt_fu_204_reg[15]\(1),
      I3 => \payload_cnt_fu_204_reg[15]\(0),
      I4 => \payload_cnt_fu_204_reg[15]\(3),
      O => \^payload_cnt_fu_204_reg[14]\(0)
    );
\payload_cnt_fu_204[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(5),
      I1 => \payload_cnt_fu_204_reg[15]\(3),
      I2 => \payload_cnt_fu_204_reg[15]\(0),
      I3 => \payload_cnt_fu_204_reg[15]\(1),
      I4 => \payload_cnt_fu_204_reg[15]\(2),
      I5 => \payload_cnt_fu_204_reg[15]\(4),
      O => \^payload_cnt_fu_204_reg[14]\(1)
    );
\payload_cnt_fu_204[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(6),
      I1 => \^payload_cnt_fu_204_reg[5]\,
      O => \^payload_cnt_fu_204_reg[14]\(2)
    );
\payload_cnt_fu_204[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(8),
      I1 => \payload_cnt_fu_204_reg[15]\(6),
      I2 => \^payload_cnt_fu_204_reg[5]\,
      I3 => \payload_cnt_fu_204_reg[15]\(7),
      O => \^payload_cnt_fu_204_reg[14]\(3)
    );
\payload_cnt_fu_204[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(9),
      I1 => \payload_cnt_fu_204_reg[15]\(7),
      I2 => \^payload_cnt_fu_204_reg[5]\,
      I3 => \payload_cnt_fu_204_reg[15]\(6),
      I4 => \payload_cnt_fu_204_reg[15]\(8),
      O => \^payload_cnt_fu_204_reg[14]\(4)
    );
\payload_cnt_load_reg_1975[15]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I1 => \hb_shift_fu_216_reg[0]_0\,
      I2 => Q(1),
      O => \^p_43_in\
    );
\pre_run_fu_208[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"80FFFFFF80808080"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_2_n_0\,
      I1 => xor_ln124_fu_1675_p2(0),
      I2 => armed_fu_200051_out,
      I3 => \pre_run_fu_208[0]_i_3_n_0\,
      I4 => \pre_run_fu_208_reg[7]\(0),
      I5 => \pre_run_fu_208[3]_i_5_n_0\,
      O => \hb_shift_fu_216_reg[0]\(0)
    );
\pre_run_fu_208[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0C7C7C0C"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_3_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(0),
      I2 => \rx_bits_fu_232[6]_i_15_n_0\,
      I3 => \hb_shift_1_fu_877_p3__0\(0),
      I4 => hb_shift_1_fu_877_p3(0),
      O => \pre_run_fu_208[0]_i_2_n_0\
    );
\pre_run_fu_208[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(5),
      I1 => \pre_run_fu_208_reg[7]\(4),
      I2 => \pre_run_fu_208[4]_i_3_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(6),
      I4 => \pre_run_fu_208_reg[7]\(7),
      O => \pre_run_fu_208[0]_i_3_n_0\
    );
\pre_run_fu_208[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A000FFFFA000E000"
    )
        port map (
      I0 => \pre_run_fu_208[1]_i_2_n_0\,
      I1 => \pre_run_fu_208[3]_i_3_n_0\,
      I2 => xor_ln124_fu_1675_p2(0),
      I3 => armed_fu_200051_out,
      I4 => \pre_run_fu_208[1]_i_3_n_0\,
      I5 => \pre_run_fu_208[3]_i_5_n_0\,
      O => \hb_shift_fu_216_reg[0]\(1)
    );
\pre_run_fu_208[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAAAAAAAAAAAAA"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(1),
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => boundary_reg_1932(0),
      I4 => \hb_shift_fu_216_reg[0]_0\,
      I5 => Q(1),
      O => \pre_run_fu_208[1]_i_2_n_0\
    );
\pre_run_fu_208[1]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"82"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_3_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(0),
      I2 => \pre_run_fu_208_reg[7]\(1),
      O => \pre_run_fu_208[1]_i_3_n_0\
    );
\pre_run_fu_208[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A000FFFFA000E000"
    )
        port map (
      I0 => \pre_run_fu_208[2]_i_2_n_0\,
      I1 => \pre_run_fu_208[3]_i_3_n_0\,
      I2 => xor_ln124_fu_1675_p2(0),
      I3 => armed_fu_200051_out,
      I4 => \pre_run_fu_208[2]_i_3_n_0\,
      I5 => \pre_run_fu_208[3]_i_5_n_0\,
      O => \hb_shift_fu_216_reg[0]\(2)
    );
\pre_run_fu_208[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAAAAAAAAAAAAA"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(2),
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => boundary_reg_1932(0),
      I4 => \hb_shift_fu_216_reg[0]_0\,
      I5 => Q(1),
      O => \pre_run_fu_208[2]_i_2_n_0\
    );
\pre_run_fu_208[2]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"802A"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_3_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(0),
      I2 => \pre_run_fu_208_reg[7]\(1),
      I3 => \pre_run_fu_208_reg[7]\(2),
      O => \pre_run_fu_208[2]_i_3_n_0\
    );
\pre_run_fu_208[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A000FFFFA000E000"
    )
        port map (
      I0 => \pre_run_fu_208[3]_i_2_n_0\,
      I1 => \pre_run_fu_208[3]_i_3_n_0\,
      I2 => xor_ln124_fu_1675_p2(0),
      I3 => armed_fu_200051_out,
      I4 => \pre_run_fu_208[3]_i_4_n_0\,
      I5 => \pre_run_fu_208[3]_i_5_n_0\,
      O => \hb_shift_fu_216_reg[0]\(3)
    );
\pre_run_fu_208[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A8AAAAAAAAAAAAAA"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(3),
      I1 => \state_fu_236_reg[1]_0\,
      I2 => \state_fu_236_reg[0]_0\,
      I3 => boundary_reg_1932(0),
      I4 => \hb_shift_fu_216_reg[0]_0\,
      I5 => Q(1),
      O => \pre_run_fu_208[3]_i_2_n_0\
    );
\pre_run_fu_208[3]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"28"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_15_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => hb_shift_1_fu_877_p3(0),
      O => \pre_run_fu_208[3]_i_3_n_0\
    );
\pre_run_fu_208[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80002AAA"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_3_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(2),
      I2 => \pre_run_fu_208_reg[7]\(1),
      I3 => \pre_run_fu_208_reg[7]\(0),
      I4 => \pre_run_fu_208_reg[7]\(3),
      O => \pre_run_fu_208[3]_i_4_n_0\
    );
\pre_run_fu_208[3]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0060"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => \^hb_shift_fu_2160\,
      I3 => \pre_run_fu_208[3]_i_6_n_0\,
      O => \pre_run_fu_208[3]_i_5_n_0\
    );
\pre_run_fu_208[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \pre_run_fu_208[3]_i_7_n_0\,
      I1 => \pre_run_fu_208[3]_i_8_n_0\,
      I2 => \rx_bits_fu_232[6]_i_13_n_0\,
      I3 => \armed_fu_200_reg[0]\,
      I4 => \pre_run_fu_208[7]_i_3_n_0\,
      I5 => \rx_bits_fu_232[6]_i_11_n_0\,
      O => \pre_run_fu_208[3]_i_6_n_0\
    );
\pre_run_fu_208[3]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6000000000000000"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => \rx_bits_fu_232[6]_i_15_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(7),
      I4 => \pre_run_fu_208_reg[7]\(6),
      I5 => \pre_run_fu_208[7]_i_4_n_0\,
      O => \pre_run_fu_208[3]_i_7_n_0\
    );
\pre_run_fu_208[3]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"08800000"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(4),
      I1 => \pre_run_fu_208[4]_i_3_n_0\,
      I2 => hb_shift_1_fu_877_p3(0),
      I3 => \hb_shift_1_fu_877_p3__0\(0),
      I4 => \rx_bits_fu_232[6]_i_15_n_0\,
      O => \pre_run_fu_208[3]_i_8_n_0\
    );
\pre_run_fu_208[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \pre_run_fu_208[4]_i_2_n_0\,
      I1 => \^hb_shift_fu_2160\,
      I2 => xor_ln124_fu_1675_p2(0),
      O => \hb_shift_fu_216_reg[0]\(4)
    );
\pre_run_fu_208[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00D7D700CCCCCCCC"
    )
        port map (
      I0 => \pre_run_fu_208[0]_i_3_n_0\,
      I1 => \pre_run_fu_208_reg[7]\(4),
      I2 => \pre_run_fu_208[4]_i_3_n_0\,
      I3 => hb_shift_1_fu_877_p3(0),
      I4 => \hb_shift_1_fu_877_p3__0\(0),
      I5 => \rx_bits_fu_232[6]_i_15_n_0\,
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
\pre_run_fu_208[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \pre_run_fu_208[5]_i_2_n_0\,
      I1 => \^hb_shift_fu_2160\,
      I2 => xor_ln124_fu_1675_p2(0),
      O => \hb_shift_fu_216_reg[0]\(5)
    );
\pre_run_fu_208[5]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F0F000F08FF000F0"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(7),
      I1 => \pre_run_fu_208_reg[7]\(6),
      I2 => \pre_run_fu_208_reg[7]\(5),
      I3 => \rx_bits_fu_232[6]_i_15_n_0\,
      I4 => \pre_run_fu_208[5]_i_3_n_0\,
      I5 => \pre_run_fu_208[5]_i_4_n_0\,
      O => \pre_run_fu_208[5]_i_2_n_0\
    );
\pre_run_fu_208[5]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      O => \pre_run_fu_208[5]_i_3_n_0\
    );
\pre_run_fu_208[5]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(3),
      I1 => \pre_run_fu_208_reg[7]\(0),
      I2 => \pre_run_fu_208_reg[7]\(1),
      I3 => \pre_run_fu_208_reg[7]\(2),
      I4 => \pre_run_fu_208_reg[7]\(4),
      O => \pre_run_fu_208[5]_i_4_n_0\
    );
\pre_run_fu_208[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \pre_run_fu_208[6]_i_2_n_0\,
      I1 => \^hb_shift_fu_2160\,
      I2 => xor_ln124_fu_1675_p2(0),
      O => \hb_shift_fu_216_reg[0]\(6)
    );
\pre_run_fu_208[6]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0CBCBC0C0CCCCC0C"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(7),
      I1 => \pre_run_fu_208_reg[7]\(6),
      I2 => \rx_bits_fu_232[6]_i_15_n_0\,
      I3 => \hb_shift_1_fu_877_p3__0\(0),
      I4 => hb_shift_1_fu_877_p3(0),
      I5 => \pre_run_fu_208[7]_i_4_n_0\,
      O => \pre_run_fu_208[6]_i_2_n_0\
    );
\pre_run_fu_208[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^hb_shift_fu_2160\,
      I1 => Q(0),
      O => \ap_CS_fsm_reg[0]_4\(0)
    );
\pre_run_fu_208[7]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => armed_fu_200051_out,
      I1 => xor_ln124_fu_1675_p2(0),
      I2 => \pre_run_fu_208[7]_i_3_n_0\,
      O => \hb_shift_fu_216_reg[0]\(7)
    );
\pre_run_fu_208[7]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7D287D007D007D00"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_15_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => hb_shift_1_fu_877_p3(0),
      I3 => \pre_run_fu_208_reg[7]\(7),
      I4 => \pre_run_fu_208[7]_i_4_n_0\,
      I5 => \pre_run_fu_208_reg[7]\(6),
      O => \pre_run_fu_208[7]_i_3_n_0\
    );
\pre_run_fu_208[7]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(5),
      I1 => \pre_run_fu_208_reg[7]\(4),
      I2 => \pre_run_fu_208_reg[7]\(2),
      I3 => \pre_run_fu_208_reg[7]\(1),
      I4 => \pre_run_fu_208_reg[7]\(0),
      I5 => \pre_run_fu_208_reg[7]\(3),
      O => \pre_run_fu_208[7]_i_4_n_0\
    );
\prev_level_reg_278[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"D1C0"
    )
        port map (
      I0 => Q(0),
      I1 => \^p_43_in\,
      I2 => level_reg_1921(0),
      I3 => \prev_level_reg_278_reg[0]\,
      O => \ap_CS_fsm_reg[0]_0\
    );
\rx_bit_cnt_fu_228[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FFFDFD"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_5_n_0\,
      I1 => Q(0),
      I2 => \^p_1_in\(0),
      I3 => xor_ln124_fu_1675_p2(0),
      I4 => armed_fu_200051_out,
      O => \ap_CS_fsm_reg[0]_2\(0)
    );
\rx_bit_cnt_fu_228[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4555555500000000"
    )
        port map (
      I0 => \frame_len_fu_220[7]_i_4_n_0\,
      I1 => \rx_bit_cnt_fu_228_reg[3]_0\(3),
      I2 => \rx_bit_cnt_fu_228_reg[3]_0\(2),
      I3 => \rx_bit_cnt_fu_228_reg[3]_0\(0),
      I4 => \rx_bit_cnt_fu_228_reg[3]_0\(1),
      I5 => \rx_bit_cnt_fu_228[3]_i_4_n_0\,
      O => \^rx_bit_cnt_fu_228_reg[3]\(0)
    );
\rx_bit_cnt_fu_228[3]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => Q(1),
      I1 => \hb_shift_fu_216_reg[0]_0\,
      I2 => boundary_reg_1932(0),
      I3 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      O => \rx_bit_cnt_fu_228[3]_i_4_n_0\
    );
\rx_bits_2_reg_1962[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => Q(1),
      I1 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      O => p_36_in
    );
\rx_bits_2_reg_1962[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAABFFFFAAABAAAB"
    )
        port map (
      I0 => \data_p2_reg[7]_0\,
      I1 => M_AXIS_TREADY_int_regslice,
      I2 => \data_p2[7]_i_3_n_0\,
      I3 => \rx_bits_2_reg_1962[7]_i_4_n_0\,
      I4 => \rx_bits_2_reg_1962[7]_i_5_n_0\,
      I5 => \rx_bits_2_reg_1962[7]_i_6_n_0\,
      O => \rx_bits_2_reg_1962[7]_i_2_n_0\
    );
\rx_bits_2_reg_1962[7]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFDF"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter2,
      I1 => icmp_ln157_reg_1971(0),
      I2 => boundary_reg_1932_pp0_iter1_reg(0),
      I3 => icmp_ln107_reg_1946(0),
      O => \rx_bits_2_reg_1962[7]_i_4_n_0\
    );
\rx_bits_2_reg_1962[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F777"
    )
        port map (
      I0 => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      I1 => \rx_bits_2_reg_1962[7]_i_2_0\,
      I2 => or_ln144_reg_1954_pp0_iter2_reg(0),
      I3 => or_ln145_reg_1958_pp0_iter2_reg(0),
      O => \rx_bits_2_reg_1962[7]_i_5_n_0\
    );
\rx_bits_2_reg_1962[7]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000040"
    )
        port map (
      I0 => M_AXIS_TREADY_int_regslice,
      I1 => boundary_reg_1932_pp0_iter2_reg(0),
      I2 => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      I3 => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      I4 => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      O => \rx_bits_2_reg_1962[7]_i_6_n_0\
    );
\rx_bits_fu_232[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => first_half_fu_196(0),
      O => \^hb_val_2_reg_1936_reg[0]\(8)
    );
\rx_bits_fu_232[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BA"
    )
        port map (
      I0 => Q(0),
      I1 => xor_ln124_fu_1675_p2(0),
      I2 => armed_fu_200051_out,
      O => \ap_CS_fsm_reg[0]_3\(0)
    );
\rx_bits_fu_232[6]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFEFCFC"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_33_n_0\,
      I1 => \rx_bits_fu_232[6]_i_34_n_0\,
      I2 => \rx_bits_fu_232[6]_i_35_n_0\,
      I3 => \rx_bits_fu_232[6]_i_36_n_0\,
      I4 => \rx_bits_fu_232[6]_i_37_n_0\,
      I5 => \rx_bits_fu_232[6]_i_38_n_0\,
      O => \rx_bits_fu_232[6]_i_10_n_0\
    );
\rx_bits_fu_232[6]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"CFCFCF408FCFCF40"
    )
        port map (
      I0 => \pre_run_fu_208[5]_i_4_n_0\,
      I1 => \pre_run_fu_208[5]_i_3_n_0\,
      I2 => \rx_bits_fu_232[6]_i_15_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(5),
      I4 => \pre_run_fu_208_reg[7]\(6),
      I5 => \pre_run_fu_208_reg[7]\(7),
      O => \rx_bits_fu_232[6]_i_11_n_0\
    );
\rx_bits_fu_232[6]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFEAAAAAFFAAFFAA"
    )
        port map (
      I0 => \armed_fu_200_reg[0]\,
      I1 => \pre_run_fu_208_reg[7]\(6),
      I2 => \pre_run_fu_208[7]_i_4_n_0\,
      I3 => \pre_run_fu_208_reg[7]\(7),
      I4 => \pre_run_fu_208[5]_i_3_n_0\,
      I5 => \rx_bits_fu_232[6]_i_15_n_0\,
      O => \rx_bits_fu_232[6]_i_12_n_0\
    );
\rx_bits_fu_232[6]_i_13\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"55550028"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_15_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => hb_shift_1_fu_877_p3(0),
      I3 => \pre_run_fu_208[4]_i_3_n_0\,
      I4 => \pre_run_fu_208_reg[7]\(4),
      O => \rx_bits_fu_232[6]_i_13_n_0\
    );
\rx_bits_fu_232[6]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"EAAA000000000000"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_39_n_0\,
      I1 => \pre_run_fu_208[7]_i_4_n_0\,
      I2 => \pre_run_fu_208_reg[7]\(6),
      I3 => \pre_run_fu_208_reg[7]\(7),
      I4 => \rx_bits_fu_232[6]_i_15_n_0\,
      I5 => \pre_run_fu_208[5]_i_3_n_0\,
      O => \rx_bits_fu_232[6]_i_14_n_0\
    );
\rx_bits_fu_232[6]_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000080"
    )
        port map (
      I0 => Q(1),
      I1 => \hb_shift_fu_216_reg[0]_0\,
      I2 => boundary_reg_1932(0),
      I3 => \state_fu_236_reg[0]_0\,
      I4 => \state_fu_236_reg[1]_0\,
      O => \rx_bits_fu_232[6]_i_15_n_0\
    );
\rx_bits_fu_232[6]_i_16\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => Q(1),
      I1 => \hb_shift_fu_216_reg[0]_0\,
      O => \rx_bits_fu_232[6]_i_16_n_0\
    );
\rx_bits_fu_232[6]_i_17\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"2BD4"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(21),
      I1 => \hb_shift_1_fu_877_p3__0\(25),
      I2 => \hb_shift_1_fu_877_p3__0\(27),
      I3 => \rx_bits_fu_232[6]_i_40_n_0\,
      O => \rx_bits_fu_232[6]_i_17_n_0\
    );
\rx_bits_fu_232[6]_i_18\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00FF0096"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(15),
      I1 => \hb_shift_1_fu_877_p3__0\(18),
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      I3 => \rx_bits_fu_232[6]_i_41_n_0\,
      I4 => \rx_bits_fu_232[6]_i_42_n_0\,
      O => \rx_bits_fu_232[6]_i_18_n_0\
    );
\rx_bits_fu_232[6]_i_19\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"E88E8EE8"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_23_n_0\,
      I1 => \rx_bits_fu_232[6]_i_24_n_0\,
      I2 => \hb_shift_1_fu_877_p3__0\(1),
      I3 => \hb_shift_1_fu_877_p3__0\(8),
      I4 => \hb_shift_1_fu_877_p3__0\(10),
      O => \rx_bits_fu_232[6]_i_19_n_0\
    );
\rx_bits_fu_232[6]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"FD"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_5_n_0\,
      I1 => \^p_1_in\(0),
      I2 => \^rx_bit_cnt_fu_228_reg[3]\(0),
      O => \^e\(0)
    );
\rx_bits_fu_232[6]_i_20\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF969600"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(25),
      I1 => \hb_shift_1_fu_877_p3__0\(27),
      I2 => \hb_shift_1_fu_877_p3__0\(21),
      I3 => \hb_shift_1_fu_877_p3__0\(13),
      I4 => \hb_shift_1_fu_877_p3__0\(29),
      O => \rx_bits_fu_232[6]_i_20_n_0\
    );
\rx_bits_fu_232[6]_i_21\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(30),
      I1 => \hb_shift_1_fu_877_p3__0\(28),
      I2 => \hb_shift_1_fu_877_p3__0\(23),
      O => \rx_bits_fu_232[6]_i_21_n_0\
    );
\rx_bits_fu_232[6]_i_22\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(19),
      I1 => \hb_shift_1_fu_877_p3__0\(22),
      I2 => \hb_shift_1_fu_877_p3__0\(20),
      O => \rx_bits_fu_232[6]_i_22_n_0\
    );
\rx_bits_fu_232[6]_i_23\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(0),
      I1 => hb_shift_1_fu_877_p3(0),
      I2 => \hb_shift_1_fu_877_p3__0\(2),
      O => \rx_bits_fu_232[6]_i_23_n_0\
    );
\rx_bits_fu_232[6]_i_24\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(4),
      I1 => \hb_shift_1_fu_877_p3__0\(3),
      I2 => \hb_shift_1_fu_877_p3__0\(6),
      O => \rx_bits_fu_232[6]_i_24_n_0\
    );
\rx_bits_fu_232[6]_i_25\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(1),
      I1 => \hb_shift_1_fu_877_p3__0\(8),
      I2 => \hb_shift_1_fu_877_p3__0\(10),
      O => \rx_bits_fu_232[6]_i_25_n_0\
    );
\rx_bits_fu_232[6]_i_26\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"69969669"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(21),
      I1 => \hb_shift_1_fu_877_p3__0\(27),
      I2 => \hb_shift_1_fu_877_p3__0\(25),
      I3 => \hb_shift_1_fu_877_p3__0\(29),
      I4 => \hb_shift_1_fu_877_p3__0\(13),
      O => \rx_bits_fu_232[6]_i_26_n_0\
    );
\rx_bits_fu_232[6]_i_27\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"96"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(15),
      I1 => \hb_shift_1_fu_877_p3__0\(18),
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      O => \rx_bits_fu_232[6]_i_27_n_0\
    );
\rx_bits_fu_232[6]_i_28\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996966996696996"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(14),
      I1 => \hb_shift_1_fu_877_p3__0\(12),
      I2 => \hb_shift_1_fu_877_p3__0\(7),
      I3 => \hb_shift_1_fu_877_p3__0\(9),
      I4 => \hb_shift_1_fu_877_p3__0\(11),
      I5 => \hb_shift_1_fu_877_p3__0\(5),
      O => \rx_bits_fu_232[6]_i_28_n_0\
    );
\rx_bits_fu_232[6]_i_29\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6996966996696996"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(20),
      I1 => \hb_shift_1_fu_877_p3__0\(22),
      I2 => \hb_shift_1_fu_877_p3__0\(19),
      I3 => \hb_shift_1_fu_877_p3__0\(17),
      I4 => \hb_shift_1_fu_877_p3__0\(26),
      I5 => \hb_shift_1_fu_877_p3__0\(24),
      O => \rx_bits_fu_232[6]_i_29_n_0\
    );
\rx_bits_fu_232[6]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFF8E"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_6_n_0\,
      I1 => \rx_bits_fu_232[6]_i_7_n_0\,
      I2 => \rx_bits_fu_232[6]_i_8_n_0\,
      I3 => \rx_bits_fu_232[6]_i_9_n_0\,
      I4 => \rx_bits_fu_232[6]_i_10_n_0\,
      O => xor_ln124_fu_1675_p2(0)
    );
\rx_bits_fu_232[6]_i_30\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFF69FFFF"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_17_n_0\,
      I1 => \rx_bits_fu_232[6]_i_18_n_0\,
      I2 => \rx_bits_fu_232[6]_i_19_n_0\,
      I3 => \rx_bits_fu_232[6]_i_7_n_0\,
      I4 => \rx_bits_fu_232[6]_i_8_n_0\,
      I5 => \rx_bits_fu_232[6]_i_37_n_0\,
      O => \rx_bits_fu_232[6]_i_30_n_0\
    );
\rx_bits_fu_232[6]_i_31\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96969669"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(16),
      I1 => \hb_shift_1_fu_877_p3__0\(18),
      I2 => \hb_shift_1_fu_877_p3__0\(15),
      I3 => \rx_bits_fu_232[6]_i_41_n_0\,
      I4 => \rx_bits_fu_232[6]_i_42_n_0\,
      O => \rx_bits_fu_232[6]_i_31_n_0\
    );
\rx_bits_fu_232[6]_i_32\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669969669"
    )
        port map (
      I0 => \state_fu_236[0]_i_4_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(13),
      I2 => \hb_shift_1_fu_877_p3__0\(29),
      I3 => \hb_shift_1_fu_877_p3__0\(25),
      I4 => \hb_shift_1_fu_877_p3__0\(27),
      I5 => \hb_shift_1_fu_877_p3__0\(21),
      O => \rx_bits_fu_232[6]_i_32_n_0\
    );
\rx_bits_fu_232[6]_i_33\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"41"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_31_n_0\,
      I1 => \rx_bits_fu_232[6]_i_26_n_0\,
      I2 => \state_fu_236[0]_i_4_n_0\,
      O => \rx_bits_fu_232[6]_i_33_n_0\
    );
\rx_bits_fu_232[6]_i_34\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFEFEFE"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_43_n_0\,
      I1 => \rx_bits_fu_232[6]_i_44_n_0\,
      I2 => \rx_bits_fu_232[6]_i_45_n_0\,
      I3 => \rx_bits_fu_232[6]_i_46_n_0\,
      I4 => \rx_bits_fu_232[6]_i_47_n_0\,
      I5 => \rx_bits_fu_232[6]_i_48_n_0\,
      O => \rx_bits_fu_232[6]_i_34_n_0\
    );
\rx_bits_fu_232[6]_i_35\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFF2FFF2FFFFFFF2"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_17_n_0\,
      I1 => \rx_bits_fu_232[6]_i_49_n_0\,
      I2 => \rx_bits_fu_232[6]_i_50_n_0\,
      I3 => \rx_bits_fu_232[6]_i_51_n_0\,
      I4 => \rx_bits_fu_232[6]_i_52_n_0\,
      I5 => \rx_bits_fu_232[6]_i_53_n_0\,
      O => \rx_bits_fu_232[6]_i_35_n_0\
    );
\rx_bits_fu_232[6]_i_36\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0069"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(23),
      I1 => \hb_shift_1_fu_877_p3__0\(28),
      I2 => \hb_shift_1_fu_877_p3__0\(30),
      I3 => \rx_bits_fu_232[6]_i_29_n_0\,
      O => \rx_bits_fu_232[6]_i_36_n_0\
    );
\rx_bits_fu_232[6]_i_37\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9669699669969669"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_52_n_0\,
      I1 => \rx_bits_fu_232[6]_i_54_n_0\,
      I2 => \rx_bits_fu_232[6]_i_55_n_0\,
      I3 => \rx_bits_fu_232[6]_i_56_n_0\,
      I4 => \rx_bits_fu_232[6]_i_57_n_0\,
      I5 => \rx_bits_fu_232[6]_i_47_n_0\,
      O => \rx_bits_fu_232[6]_i_37_n_0\
    );
\rx_bits_fu_232[6]_i_38\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"DFFDFDDF"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_8_n_0\,
      I1 => \rx_bits_fu_232[6]_i_7_n_0\,
      I2 => \rx_bits_fu_232[6]_i_19_n_0\,
      I3 => \rx_bits_fu_232[6]_i_18_n_0\,
      I4 => \rx_bits_fu_232[6]_i_17_n_0\,
      O => \rx_bits_fu_232[6]_i_38_n_0\
    );
\rx_bits_fu_232[6]_i_39\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF0000"
    )
        port map (
      I0 => \pre_run_fu_208_reg[7]\(3),
      I1 => \pre_run_fu_208_reg[7]\(0),
      I2 => \pre_run_fu_208_reg[7]\(1),
      I3 => \pre_run_fu_208_reg[7]\(2),
      I4 => \pre_run_fu_208_reg[7]\(4),
      O => \rx_bits_fu_232[6]_i_39_n_0\
    );
\rx_bits_fu_232[6]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFE00000000"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_11_n_0\,
      I1 => \rx_bits_fu_232[6]_i_12_n_0\,
      I2 => \rx_bits_fu_232[6]_i_13_n_0\,
      I3 => \rx_bits_fu_232[6]_i_14_n_0\,
      I4 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I5 => \rx_bits_fu_232[6]_i_15_n_0\,
      O => armed_fu_200051_out
    );
\rx_bits_fu_232[6]_i_40\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E817E8E81717E817"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(24),
      I1 => \hb_shift_1_fu_877_p3__0\(17),
      I2 => \hb_shift_1_fu_877_p3__0\(26),
      I3 => \hb_shift_1_fu_877_p3__0\(30),
      I4 => \hb_shift_1_fu_877_p3__0\(28),
      I5 => \hb_shift_1_fu_877_p3__0\(23),
      O => \rx_bits_fu_232[6]_i_40_n_0\
    );
\rx_bits_fu_232[6]_i_41\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0069690069000069"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(5),
      I1 => \hb_shift_1_fu_877_p3__0\(11),
      I2 => \hb_shift_1_fu_877_p3__0\(9),
      I3 => \hb_shift_1_fu_877_p3__0\(7),
      I4 => \hb_shift_1_fu_877_p3__0\(12),
      I5 => \hb_shift_1_fu_877_p3__0\(14),
      O => \rx_bits_fu_232[6]_i_41_n_0\
    );
\rx_bits_fu_232[6]_i_42\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9600009600969600"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(7),
      I1 => \hb_shift_1_fu_877_p3__0\(12),
      I2 => \hb_shift_1_fu_877_p3__0\(14),
      I3 => \hb_shift_1_fu_877_p3__0\(5),
      I4 => \hb_shift_1_fu_877_p3__0\(11),
      I5 => \hb_shift_1_fu_877_p3__0\(9),
      O => \rx_bits_fu_232[6]_i_42_n_0\
    );
\rx_bits_fu_232[6]_i_43\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0096960096000096"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_58_n_0\,
      I1 => \rx_bits_fu_232[6]_i_46_n_0\,
      I2 => \rx_bits_fu_232[6]_i_47_n_0\,
      I3 => \rx_bits_fu_232[6]_i_54_n_0\,
      I4 => \rx_bits_fu_232[6]_i_55_n_0\,
      I5 => \rx_bits_fu_232[6]_i_56_n_0\,
      O => \rx_bits_fu_232[6]_i_43_n_0\
    );
\rx_bits_fu_232[6]_i_44\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"E8E80000E8E800E8"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_25_n_0\,
      I1 => \rx_bits_fu_232[6]_i_24_n_0\,
      I2 => \rx_bits_fu_232[6]_i_23_n_0\,
      I3 => \rx_bits_fu_232[6]_i_42_n_0\,
      I4 => \rx_bits_fu_232[6]_i_41_n_0\,
      I5 => \rx_bits_fu_232[6]_i_27_n_0\,
      O => \rx_bits_fu_232[6]_i_44_n_0\
    );
\rx_bits_fu_232[6]_i_45\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF405440544054"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_59_n_0\,
      I1 => \hb_shift_1_fu_877_p3__0\(27),
      I2 => \hb_shift_1_fu_877_p3__0\(25),
      I3 => \hb_shift_1_fu_877_p3__0\(21),
      I4 => \rx_bits_fu_232[6]_i_58_n_0\,
      I5 => \rx_bits_fu_232[6]_i_60_n_0\,
      O => \rx_bits_fu_232[6]_i_45_n_0\
    );
\rx_bits_fu_232[6]_i_46\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4D"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(1),
      I1 => \hb_shift_1_fu_877_p3__0\(8),
      I2 => \hb_shift_1_fu_877_p3__0\(10),
      O => \rx_bits_fu_232[6]_i_46_n_0\
    );
\rx_bits_fu_232[6]_i_47\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"4D"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(4),
      I1 => \hb_shift_1_fu_877_p3__0\(3),
      I2 => \hb_shift_1_fu_877_p3__0\(6),
      O => \rx_bits_fu_232[6]_i_47_n_0\
    );
\rx_bits_fu_232[6]_i_48\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF8E00"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(22),
      I1 => \hb_shift_1_fu_877_p3__0\(20),
      I2 => \hb_shift_1_fu_877_p3__0\(19),
      I3 => \rx_bits_fu_232[6]_i_61_n_0\,
      I4 => \rx_bits_fu_232[6]_i_62_n_0\,
      O => \rx_bits_fu_232[6]_i_48_n_0\
    );
\rx_bits_fu_232[6]_i_49\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000003200323232"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_42_n_0\,
      I1 => \rx_bits_fu_232[6]_i_41_n_0\,
      I2 => \rx_bits_fu_232[6]_i_27_n_0\,
      I3 => \rx_bits_fu_232[6]_i_25_n_0\,
      I4 => \rx_bits_fu_232[6]_i_24_n_0\,
      I5 => \rx_bits_fu_232[6]_i_23_n_0\,
      O => \rx_bits_fu_232[6]_i_49_n_0\
    );
\rx_bits_fu_232[6]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFEFFFFFFFF"
    )
        port map (
      I0 => \rx_bits_2_reg_1962[7]_i_2_n_0\,
      I1 => \rx_bits_fu_232[6]_i_16_n_0\,
      I2 => \frame_len_fu_220[7]_i_4_n_0\,
      I3 => \frame_len_fu_220[7]_i_5_n_0\,
      I4 => \^icmp_ln157_fu_670_p2\(0),
      I5 => boundary_reg_1932(0),
      O => \rx_bits_fu_232[6]_i_5_n_0\
    );
\rx_bits_fu_232[6]_i_50\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D4000000D4D4D400"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(11),
      I1 => \hb_shift_1_fu_877_p3__0\(9),
      I2 => \hb_shift_1_fu_877_p3__0\(5),
      I3 => \hb_shift_1_fu_877_p3__0\(16),
      I4 => \hb_shift_1_fu_877_p3__0\(18),
      I5 => \hb_shift_1_fu_877_p3__0\(15),
      O => \rx_bits_fu_232[6]_i_50_n_0\
    );
\rx_bits_fu_232[6]_i_51\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0115150115010115"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_20_n_0\,
      I1 => \rx_bits_fu_232[6]_i_21_n_0\,
      I2 => \rx_bits_fu_232[6]_i_22_n_0\,
      I3 => \hb_shift_1_fu_877_p3__0\(24),
      I4 => \hb_shift_1_fu_877_p3__0\(26),
      I5 => \hb_shift_1_fu_877_p3__0\(17),
      O => \rx_bits_fu_232[6]_i_51_n_0\
    );
\rx_bits_fu_232[6]_i_52\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => hb_shift_1_fu_877_p3(0),
      I1 => \hb_shift_1_fu_877_p3__0\(0),
      I2 => \hb_shift_1_fu_877_p3__0\(2),
      O => \rx_bits_fu_232[6]_i_52_n_0\
    );
\rx_bits_fu_232[6]_i_53\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0096960096000096"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_54_n_0\,
      I1 => \rx_bits_fu_232[6]_i_55_n_0\,
      I2 => \rx_bits_fu_232[6]_i_56_n_0\,
      I3 => \rx_bits_fu_232[6]_i_58_n_0\,
      I4 => \rx_bits_fu_232[6]_i_46_n_0\,
      I5 => \rx_bits_fu_232[6]_i_47_n_0\,
      O => \rx_bits_fu_232[6]_i_53_n_0\
    );
\rx_bits_fu_232[6]_i_54\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"8E"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(16),
      I1 => \hb_shift_1_fu_877_p3__0\(18),
      I2 => \hb_shift_1_fu_877_p3__0\(15),
      O => \rx_bits_fu_232[6]_i_54_n_0\
    );
\rx_bits_fu_232[6]_i_55\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(11),
      I1 => \hb_shift_1_fu_877_p3__0\(9),
      I2 => \hb_shift_1_fu_877_p3__0\(5),
      O => \rx_bits_fu_232[6]_i_55_n_0\
    );
\rx_bits_fu_232[6]_i_56\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"71"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(22),
      I1 => \hb_shift_1_fu_877_p3__0\(20),
      I2 => \hb_shift_1_fu_877_p3__0\(19),
      O => \rx_bits_fu_232[6]_i_56_n_0\
    );
\rx_bits_fu_232[6]_i_57\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8E718E8E71718E71"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(14),
      I1 => \hb_shift_1_fu_877_p3__0\(12),
      I2 => \hb_shift_1_fu_877_p3__0\(7),
      I3 => \hb_shift_1_fu_877_p3__0\(10),
      I4 => \hb_shift_1_fu_877_p3__0\(8),
      I5 => \hb_shift_1_fu_877_p3__0\(1),
      O => \rx_bits_fu_232[6]_i_57_n_0\
    );
\rx_bits_fu_232[6]_i_58\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"D4"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(7),
      I1 => \hb_shift_1_fu_877_p3__0\(12),
      I2 => \hb_shift_1_fu_877_p3__0\(14),
      O => \rx_bits_fu_232[6]_i_58_n_0\
    );
\rx_bits_fu_232[6]_i_59\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4D4D4D004D000000"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(23),
      I1 => \hb_shift_1_fu_877_p3__0\(28),
      I2 => \hb_shift_1_fu_877_p3__0\(30),
      I3 => \hb_shift_1_fu_877_p3__0\(26),
      I4 => \hb_shift_1_fu_877_p3__0\(17),
      I5 => \hb_shift_1_fu_877_p3__0\(24),
      O => \rx_bits_fu_232[6]_i_59_n_0\
    );
\rx_bits_fu_232[6]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"69"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_17_n_0\,
      I1 => \rx_bits_fu_232[6]_i_18_n_0\,
      I2 => \rx_bits_fu_232[6]_i_19_n_0\,
      O => \rx_bits_fu_232[6]_i_6_n_0\
    );
\rx_bits_fu_232[6]_i_60\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"4DFF4D4DFFFF4DFF"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(6),
      I1 => \hb_shift_1_fu_877_p3__0\(3),
      I2 => \hb_shift_1_fu_877_p3__0\(4),
      I3 => \hb_shift_1_fu_877_p3__0\(10),
      I4 => \hb_shift_1_fu_877_p3__0\(8),
      I5 => \hb_shift_1_fu_877_p3__0\(1),
      O => \rx_bits_fu_232[6]_i_60_n_0\
    );
\rx_bits_fu_232[6]_i_61\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFD4D4D4FFFFFFD4"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(15),
      I1 => \hb_shift_1_fu_877_p3__0\(18),
      I2 => \hb_shift_1_fu_877_p3__0\(16),
      I3 => \hb_shift_1_fu_877_p3__0\(5),
      I4 => \hb_shift_1_fu_877_p3__0\(9),
      I5 => \hb_shift_1_fu_877_p3__0\(11),
      O => \rx_bits_fu_232[6]_i_61_n_0\
    );
\rx_bits_fu_232[6]_i_62\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1700171700001700"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(26),
      I1 => \hb_shift_1_fu_877_p3__0\(17),
      I2 => \hb_shift_1_fu_877_p3__0\(24),
      I3 => \hb_shift_1_fu_877_p3__0\(23),
      I4 => \hb_shift_1_fu_877_p3__0\(28),
      I5 => \hb_shift_1_fu_877_p3__0\(30),
      O => \rx_bits_fu_232[6]_i_62_n_0\
    );
\rx_bits_fu_232[6]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"566A6A566A56566A"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_20_n_0\,
      I1 => \rx_bits_fu_232[6]_i_21_n_0\,
      I2 => \rx_bits_fu_232[6]_i_22_n_0\,
      I3 => \hb_shift_1_fu_877_p3__0\(24),
      I4 => \hb_shift_1_fu_877_p3__0\(26),
      I5 => \hb_shift_1_fu_877_p3__0\(17),
      O => \rx_bits_fu_232[6]_i_7_n_0\
    );
\rx_bits_fu_232[6]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"006969FF69FF0069"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_23_n_0\,
      I1 => \rx_bits_fu_232[6]_i_24_n_0\,
      I2 => \rx_bits_fu_232[6]_i_25_n_0\,
      I3 => \rx_bits_fu_232[6]_i_26_n_0\,
      I4 => \rx_bits_fu_232[6]_i_27_n_0\,
      I5 => \rx_bits_fu_232[6]_i_28_n_0\,
      O => \rx_bits_fu_232[6]_i_8_n_0\
    );
\rx_bits_fu_232[6]_i_9\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F0808080"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_21_n_0\,
      I1 => \rx_bits_fu_232[6]_i_29_n_0\,
      I2 => \rx_bits_fu_232[6]_i_30_n_0\,
      I3 => \rx_bits_fu_232[6]_i_31_n_0\,
      I4 => \rx_bits_fu_232[6]_i_32_n_0\,
      O => \rx_bits_fu_232[6]_i_9_n_0\
    );
\state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DFC0"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => \^load_p2\,
      I2 => state(1),
      I3 => \^m_axis_tvalid\,
      O => \state[0]_i_1__0_n_0\
    );
\state[1]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DDFD"
    )
        port map (
      I0 => \^m_axis_tvalid\,
      I1 => M_AXIS_TREADY,
      I2 => state(1),
      I3 => \^load_p2\,
      O => \state[1]_i_1__0_n_0\
    );
\state_fu_236[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F100F1F1F1000000"
    )
        port map (
      I0 => \state_fu_236[1]_i_3_n_0\,
      I1 => state_fu_236(1),
      I2 => armed_fu_200051_out,
      I3 => state_fu_236(0),
      I4 => \state_fu_236[1]_i_2_n_0\,
      I5 => \state_fu_236_reg[0]_0\,
      O => \state_fu_236_reg[0]\
    );
\state_fu_236[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2222222F22222222"
    )
        port map (
      I0 => \^p_1_in\(0),
      I1 => \len_idx_fu_224_reg[0]_1\,
      I2 => \state_fu_236[0]_i_3_n_0\,
      I3 => \rx_bits_fu_232[6]_i_9_n_0\,
      I4 => \rx_bits_fu_232[6]_i_10_n_0\,
      I5 => armed_fu_200051_out,
      O => state_fu_236(0)
    );
\state_fu_236[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EE8E8E88"
    )
        port map (
      I0 => \rx_bits_fu_232[6]_i_6_n_0\,
      I1 => \rx_bits_fu_232[6]_i_7_n_0\,
      I2 => \rx_bits_fu_232[6]_i_31_n_0\,
      I3 => \rx_bits_fu_232[6]_i_26_n_0\,
      I4 => \state_fu_236[0]_i_4_n_0\,
      O => \state_fu_236[0]_i_3_n_0\
    );
\state_fu_236[0]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96696996"
    )
        port map (
      I0 => \hb_shift_1_fu_877_p3__0\(10),
      I1 => \hb_shift_1_fu_877_p3__0\(8),
      I2 => \hb_shift_1_fu_877_p3__0\(1),
      I3 => \rx_bits_fu_232[6]_i_24_n_0\,
      I4 => \rx_bits_fu_232[6]_i_23_n_0\,
      O => \state_fu_236[0]_i_4_n_0\
    );
\state_fu_236[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000044400050"
    )
        port map (
      I0 => armed_fu_200051_out,
      I1 => \payload_cnt_fu_204[15]_i_4_n_0\,
      I2 => \state_fu_236_reg[1]_0\,
      I3 => \state_fu_236[1]_i_2_n_0\,
      I4 => state_fu_236(1),
      I5 => \state_fu_236[1]_i_3_n_0\,
      O => \state_fu_236_reg[1]\
    );
\state_fu_236[1]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFF6FF6"
    )
        port map (
      I0 => \^payload_cnt_fu_204_reg[14]\(2),
      I1 => \state_fu_236_reg[0]_1\(6),
      I2 => \state_fu_236_reg[0]_1\(9),
      I3 => \^payload_cnt_fu_204_reg[14]\(4),
      I4 => \state_fu_236[1]_i_12_n_0\,
      I5 => \state_fu_236[1]_i_13_n_0\,
      O => \state_fu_236[1]_i_10_n_0\
    );
\state_fu_236[1]_i_11\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"90FFFF90"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(11),
      I1 => \^payload_cnt_fu_204_reg[10]\,
      I2 => \state_fu_236_reg[0]_1\(11),
      I3 => \^payload_cnt_fu_204_reg[14]\(3),
      I4 => \state_fu_236_reg[0]_1\(8),
      O => \state_fu_236[1]_i_11_n_0\
    );
\state_fu_236[1]_i_12\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"96FFFF96"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(0),
      I1 => \payload_cnt_fu_204_reg[15]\(1),
      I2 => \state_fu_236_reg[0]_1\(1),
      I3 => \^payload_cnt_fu_204_reg[14]\(1),
      I4 => \state_fu_236_reg[0]_1\(5),
      O => \state_fu_236[1]_i_12_n_0\
    );
\state_fu_236[1]_i_13\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"BE"
    )
        port map (
      I0 => \state_fu_236[1]_i_14_n_0\,
      I1 => \^payload_cnt_fu_204_reg[14]\(0),
      I2 => \state_fu_236_reg[0]_1\(4),
      O => \state_fu_236[1]_i_13_n_0\
    );
\state_fu_236[1]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F66F6F6F9FF6F6F6"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(3),
      I1 => \state_fu_236_reg[0]_1\(3),
      I2 => \payload_cnt_fu_204_reg[15]\(2),
      I3 => \payload_cnt_fu_204_reg[15]\(1),
      I4 => \payload_cnt_fu_204_reg[15]\(0),
      I5 => \state_fu_236_reg[0]_1\(2),
      O => \state_fu_236[1]_i_14_n_0\
    );
\state_fu_236[1]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF00000006"
    )
        port map (
      I0 => \^payload_cnt_fu_204_reg[13]\,
      I1 => \state_fu_236_reg[0]_1\(15),
      I2 => \state_fu_236[1]_i_4_n_0\,
      I3 => \state_fu_236[1]_i_5_n_0\,
      I4 => \state_fu_236[1]_i_6_n_0\,
      I5 => \state_fu_236[1]_i_7_n_0\,
      O => \state_fu_236[1]_i_2_n_0\
    );
\state_fu_236[1]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFEE"
    )
        port map (
      I0 => Q(0),
      I1 => \hb_parity_fu_240[0]_i_2_n_0\,
      I2 => \pre_run_fu_208[3]_i_6_n_0\,
      I3 => \^hb_shift_fu_2160\,
      O => \state_fu_236[1]_i_3_n_0\
    );
\state_fu_236[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"956AFFFFFFFF956A"
    )
        port map (
      I0 => \payload_cnt_fu_204_reg[15]\(7),
      I1 => \^payload_cnt_fu_204_reg[5]\,
      I2 => \payload_cnt_fu_204_reg[15]\(6),
      I3 => \state_fu_236_reg[0]_1\(7),
      I4 => \^payload_cnt_fu_204_reg[14]\(5),
      I5 => \state_fu_236_reg[0]_1\(10),
      O => \state_fu_236[1]_i_4_n_0\
    );
\state_fu_236[1]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFEFFFEFE"
    )
        port map (
      I0 => \state_fu_236[1]_i_8_n_0\,
      I1 => \rx_bits_fu_232[6]_i_5_n_0\,
      I2 => \state_fu_236[1]_i_9_n_0\,
      I3 => \state_fu_236_reg[0]_1\(11),
      I4 => \^payload_cnt_fu_204_reg[14]\(6),
      I5 => \state_fu_236[1]_i_10_n_0\,
      O => \state_fu_236[1]_i_5_n_0\
    );
\state_fu_236[1]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BEFFFFBE"
    )
        port map (
      I0 => \state_fu_236[1]_i_11_n_0\,
      I1 => \state_fu_236_reg[0]_1\(14),
      I2 => \^payload_cnt_fu_204_reg[14]\(8),
      I3 => \state_fu_236_reg[0]_1\(12),
      I4 => \^payload_cnt_fu_204_reg[14]\(7),
      O => \state_fu_236[1]_i_6_n_0\
    );
\state_fu_236[1]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \^p_1_in\(0),
      I1 => armed_fu_200051_out,
      O => \state_fu_236[1]_i_7_n_0\
    );
\state_fu_236[1]_i_8\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"95556AAA"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\(13),
      I1 => \payload_cnt_fu_204_reg[15]\(12),
      I2 => \^payload_cnt_fu_204_reg[10]\,
      I3 => \payload_cnt_fu_204_reg[15]\(11),
      I4 => \payload_cnt_fu_204_reg[15]\(13),
      O => \state_fu_236[1]_i_8_n_0\
    );
\state_fu_236[1]_i_9\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => \state_fu_236_reg[0]_1\(0),
      I1 => \payload_cnt_fu_204_reg[15]\(0),
      O => \state_fu_236[1]_i_9_n_0\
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
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 is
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
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 : entity is "yes";
  attribute ap_ST_fsm_pp0_stage0 : string;
  attribute ap_ST_fsm_pp0_stage0 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 : entity is "2'b10";
  attribute ap_ST_fsm_state1 : string;
  attribute ap_ST_fsm_state1 of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 : entity is "2'b01";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0 is
  signal \^m_axis_tkeep\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal acc_fu_188_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal ap_CS_fsm_pp0_stage0 : STD_LOGIC;
  signal ap_CS_fsm_state1 : STD_LOGIC;
  signal ap_block_pp0_stage0_11001_grp135_in : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0_i_1_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter1_reg_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter2 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3_reg_n_0 : STD_LOGIC;
  signal ap_rst_n_inv : STD_LOGIC;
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
  signal frame_len_1_fu_781_p3 : STD_LOGIC_VECTOR ( 15 downto 8 );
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
  signal hb_shift_fu_2160 : STD_LOGIC;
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
  signal p_1_in : STD_LOGIC_VECTOR ( 8 downto 2 );
  signal \p_2_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_36_in : STD_LOGIC;
  signal p_43_in : STD_LOGIC;
  signal payload_cnt_1_fu_676_p2 : STD_LOGIC_VECTOR ( 15 to 15 );
  signal payload_cnt_fu_204 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \payload_cnt_fu_204[0]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[13]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[1]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[2]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[3]_i_1_n_0\ : STD_LOGIC;
  signal \payload_cnt_fu_204[7]_i_1_n_0\ : STD_LOGIC;
  signal payload_cnt_fu_204_reg : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal payload_cnt_load_reg_1975 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal pre_run_fu_208 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \prev_level_reg_278_reg_n_0_[0]\ : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_1 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_10 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_12 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_13 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_14 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_15 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_16 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_17 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_18 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_19 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_20 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_21 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_22 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_23 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_24 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_25 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_26 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_27 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_36 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_37 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_38 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_39 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_4 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_40 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_41 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_42 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_43 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_44 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_45 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_5 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_53 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_54 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_55 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_56 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_6 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_8 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_10 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_11 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_12 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_13 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_14 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_15 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_16 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_2 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_32 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_33 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_4 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_6 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_7 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_8 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_9 : STD_LOGIC;
  signal rx_bit_cnt_1_fu_643_p2 : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rx_bit_cnt_fu_228_reg : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal rx_bits_2_fu_635_p3 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rx_bits_2_reg_1962 : STD_LOGIC_VECTOR ( 7 downto 1 );
  signal rx_bits_fu_232 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \state_fu_236_reg_n_0_[0]\ : STD_LOGIC;
  signal \state_fu_236_reg_n_0_[1]\ : STD_LOGIC;
  signal zext_ln86_fu_449_p1 : STD_LOGIC;
  attribute FSM_ENCODING : string;
  attribute FSM_ENCODING of \ap_CS_fsm_reg[0]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[1]\ : label is "none";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[0]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[1]_i_1\ : label is "soft_lutpair57";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[2]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \payload_cnt_fu_204[3]_i_1\ : label is "soft_lutpair56";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[0]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[1]_i_1\ : label is "soft_lutpair58";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[2]_i_1\ : label is "soft_lutpair55";
  attribute SOFT_HLUTNM of \rx_bit_cnt_fu_228[3]_i_3\ : label is "soft_lutpair55";
begin
  M_AXIS_TKEEP(0) <= \^m_axis_tkeep\(0);
  M_AXIS_TSTRB(0) <= \^m_axis_tkeep\(0);
\acc_fu_188_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_11,
      Q => acc_fu_188_reg(0),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
    );
\acc_fu_188_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_10,
      Q => acc_fu_188_reg(1),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
    );
\acc_fu_188_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_9,
      Q => acc_fu_188_reg(2),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
    );
\acc_fu_188_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_8,
      Q => acc_fu_188_reg(3),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
    );
\acc_fu_188_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_7,
      Q => acc_fu_188_reg(4),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
    );
\acc_fu_188_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_6,
      Q => acc_fu_188_reg(5),
      R => regslice_both_S_AXIS_V_data_V_U_n_2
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
      S => ap_rst_n_inv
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
      R => ap_rst_n_inv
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
      R => ap_rst_n_inv
    );
ap_enable_reg_pp0_iter1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => ap_enable_reg_pp0_iter0,
      Q => ap_enable_reg_pp0_iter1_reg_n_0,
      R => ap_enable_reg_pp0_iter3
    );
ap_enable_reg_pp0_iter2_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => ap_enable_reg_pp0_iter1_reg_n_0,
      Q => ap_enable_reg_pp0_iter2,
      R => ap_enable_reg_pp0_iter3
    );
ap_enable_reg_pp0_iter3_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => ap_enable_reg_pp0_iter2,
      Q => ap_enable_reg_pp0_iter3_reg_n_0,
      R => ap_enable_reg_pp0_iter3
    );
\armed_fu_200_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_M_AXIS_V_data_V_U_n_10,
      Q => \armed_fu_200_reg_n_0_[0]\,
      R => '0'
    );
\boundary_reg_1932_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => boundary_reg_1932(0),
      Q => boundary_reg_1932_pp0_iter1_reg(0),
      R => '0'
    );
\boundary_reg_1932_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => boundary_reg_1932_pp0_iter1_reg(0),
      Q => boundary_reg_1932_pp0_iter2_reg(0),
      R => '0'
    );
\boundary_reg_1932_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_16,
      Q => \cnt_fu_244_reg_n_0_[0]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_M_AXIS_V_data_V_U_n_12,
      Q => \cnt_fu_244_reg_n_0_[1]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_15,
      Q => \cnt_fu_244_reg_n_0_[2]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_14,
      Q => \cnt_fu_244_reg_n_0_[3]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_13,
      Q => \cnt_fu_244_reg_n_0_[4]\,
      R => ap_CS_fsm_state1
    );
\cnt_fu_244_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_12,
      Q => \cnt_fu_244_reg_n_0_[5]\,
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
      D => regslice_both_S_AXIS_V_data_V_U_n_32,
      Q => dc_fu_192_reg(0),
      R => ap_CS_fsm_state1
    );
\dc_fu_192_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_13,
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
      D => regslice_both_M_AXIS_V_data_V_U_n_55,
      Q => first_half_fu_196(0),
      R => ap_CS_fsm_state1
    );
\frame_len_fu_220_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(0),
      Q => \frame_len_fu_220_reg_n_0_[0]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(2),
      Q => frame_len_1_fu_781_p3(10),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(3),
      Q => frame_len_1_fu_781_p3(11),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(4),
      Q => frame_len_1_fu_781_p3(12),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(5),
      Q => frame_len_1_fu_781_p3(13),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(6),
      Q => frame_len_1_fu_781_p3(14),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(7),
      Q => frame_len_1_fu_781_p3(15),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(1),
      Q => \frame_len_fu_220_reg_n_0_[1]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(2),
      Q => \frame_len_fu_220_reg_n_0_[2]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(3),
      Q => \frame_len_fu_220_reg_n_0_[3]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(4),
      Q => \frame_len_fu_220_reg_n_0_[4]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(5),
      Q => \frame_len_fu_220_reg_n_0_[5]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(6),
      Q => \frame_len_fu_220_reg_n_0_[6]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(2),
      D => \p_2_in__0\(7),
      Q => \frame_len_fu_220_reg_n_0_[7]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_56
    );
\frame_len_fu_220_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => regslice_both_M_AXIS_V_data_V_U_n_27,
      Q => frame_len_1_fu_781_p3(8),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_fu_220_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_1_in(8),
      D => rx_bits_2_fu_635_p3(1),
      Q => frame_len_1_fu_781_p3(9),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\frame_len_load_2_reg_1980_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[0]\,
      Q => frame_len_load_2_reg_1980(0),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(10),
      Q => frame_len_load_2_reg_1980(10),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(11),
      Q => frame_len_load_2_reg_1980(11),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(12),
      Q => frame_len_load_2_reg_1980(12),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(13),
      Q => frame_len_load_2_reg_1980(13),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(14),
      Q => frame_len_load_2_reg_1980(14),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(15),
      Q => frame_len_load_2_reg_1980(15),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[1]\,
      Q => frame_len_load_2_reg_1980(1),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[2]\,
      Q => frame_len_load_2_reg_1980(2),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[3]\,
      Q => frame_len_load_2_reg_1980(3),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[4]\,
      Q => frame_len_load_2_reg_1980(4),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[5]\,
      Q => frame_len_load_2_reg_1980(5),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[6]\,
      Q => frame_len_load_2_reg_1980(6),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => \frame_len_fu_220_reg_n_0_[7]\,
      Q => frame_len_load_2_reg_1980(7),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(8),
      Q => frame_len_load_2_reg_1980(8),
      R => '0'
    );
\frame_len_load_2_reg_1980_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => frame_len_1_fu_781_p3(9),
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
      D => regslice_both_M_AXIS_V_data_V_U_n_6,
      Q => \hb_parity_fu_240_reg_n_0_[0]\,
      R => '0'
    );
\hb_parity_load_1_reg_1950_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => hb_parity_load_1_reg_1950(0),
      Q => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      R => '0'
    );
\hb_parity_load_1_reg_1950_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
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
      CE => hb_shift_fu_2160,
      D => \hb_shift_1_fu_877_p3__0\(9),
      Q => \hb_shift_1_fu_877_p3__0\(10),
      R => ap_CS_fsm_state1
    );
\hb_val_2_reg_1936_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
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
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => icmp_ln107_reg_1946(0),
      Q => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln107_reg_1946_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => icmp_ln107_fu_594_p2(0),
      Q => icmp_ln107_reg_1946(0),
      R => '0'
    );
\icmp_ln153_reg_1967[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0080"
    )
        port map (
      I0 => rx_bit_cnt_fu_228_reg(1),
      I1 => rx_bit_cnt_fu_228_reg(0),
      I2 => rx_bit_cnt_fu_228_reg(2),
      I3 => rx_bit_cnt_fu_228_reg(3),
      O => icmp_ln153_fu_649_p2(0)
    );
\icmp_ln153_reg_1967_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => icmp_ln153_reg_1967(0),
      Q => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln153_reg_1967_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => icmp_ln153_fu_649_p2(0),
      Q => icmp_ln153_reg_1967(0),
      R => '0'
    );
\icmp_ln157_reg_1971_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => icmp_ln157_reg_1971(0),
      Q => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      R => '0'
    );
\icmp_ln157_reg_1971_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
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
      D => regslice_both_M_AXIS_V_data_V_U_n_1,
      Q => \len_idx_fu_224_reg_n_0_[0]\,
      R => ap_CS_fsm_state1
    );
\level_reg_1921_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_S_AXIS_V_data_V_U_n_33,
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
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => or_ln144_reg_1954(0),
      Q => or_ln144_reg_1954_pp0_iter2_reg(0),
      R => '0'
    );
\or_ln144_reg_1954_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => \or_ln144_reg_1954[0]_i_1_n_0\,
      Q => or_ln144_reg_1954(0),
      R => '0'
    );
\or_ln145_reg_1958_pp0_iter2_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp135_in,
      D => or_ln145_reg_1958(0),
      Q => or_ln145_reg_1958_pp0_iter2_reg(0),
      R => '0'
    );
\or_ln145_reg_1958_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => regslice_both_M_AXIS_V_data_V_U_n_27,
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
\payload_cnt_fu_204[13]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(13),
      I1 => payload_cnt_fu_204_reg(11),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_54,
      I3 => payload_cnt_fu_204_reg(12),
      O => \payload_cnt_fu_204[13]_i_1_n_0\
    );
\payload_cnt_fu_204[15]_i_3\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => regslice_both_M_AXIS_V_data_V_U_n_16,
      O => payload_cnt_1_fu_676_p2(15)
    );
\payload_cnt_fu_204[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(0),
      I1 => payload_cnt_fu_204_reg(1),
      O => \payload_cnt_fu_204[1]_i_1_n_0\
    );
\payload_cnt_fu_204[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(2),
      I1 => payload_cnt_fu_204_reg(1),
      I2 => payload_cnt_fu_204_reg(0),
      O => \payload_cnt_fu_204[2]_i_1_n_0\
    );
\payload_cnt_fu_204[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(3),
      I1 => payload_cnt_fu_204_reg(0),
      I2 => payload_cnt_fu_204_reg(1),
      I3 => payload_cnt_fu_204_reg(2),
      O => \payload_cnt_fu_204[3]_i_1_n_0\
    );
\payload_cnt_fu_204[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => payload_cnt_fu_204_reg(7),
      I1 => regslice_both_M_AXIS_V_data_V_U_n_53,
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_40,
      Q => payload_cnt_fu_204_reg(10),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_39,
      Q => payload_cnt_fu_204_reg(11),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_38,
      Q => payload_cnt_fu_204_reg(12),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_37,
      Q => payload_cnt_fu_204_reg(14),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => payload_cnt_1_fu_676_p2(15),
      Q => payload_cnt_fu_204_reg(15),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_45,
      Q => payload_cnt_fu_204_reg(4),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_44,
      Q => payload_cnt_fu_204_reg(5),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_43,
      Q => payload_cnt_fu_204_reg(6),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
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
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_42,
      Q => payload_cnt_fu_204_reg(8),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_fu_204_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => payload_cnt_fu_204(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_41,
      Q => payload_cnt_fu_204_reg(9),
      R => regslice_both_M_AXIS_V_data_V_U_n_36
    );
\payload_cnt_load_reg_1975_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(0),
      Q => payload_cnt_load_reg_1975(0),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(10),
      Q => payload_cnt_load_reg_1975(10),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(11),
      Q => payload_cnt_load_reg_1975(11),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(12),
      Q => payload_cnt_load_reg_1975(12),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(13),
      Q => payload_cnt_load_reg_1975(13),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(14),
      Q => payload_cnt_load_reg_1975(14),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(15),
      Q => payload_cnt_load_reg_1975(15),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(1),
      Q => payload_cnt_load_reg_1975(1),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(2),
      Q => payload_cnt_load_reg_1975(2),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(3),
      Q => payload_cnt_load_reg_1975(3),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(4),
      Q => payload_cnt_load_reg_1975(4),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(5),
      Q => payload_cnt_load_reg_1975(5),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(6),
      Q => payload_cnt_load_reg_1975(6),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(7),
      Q => payload_cnt_load_reg_1975(7),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
      D => payload_cnt_fu_204_reg(8),
      Q => payload_cnt_load_reg_1975(8),
      R => '0'
    );
\payload_cnt_load_reg_1975_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_43_in,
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_24,
      Q => pre_run_fu_208(0),
      R => '0'
    );
\pre_run_fu_208_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_23,
      Q => pre_run_fu_208(1),
      R => '0'
    );
\pre_run_fu_208_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_22,
      Q => pre_run_fu_208(2),
      R => '0'
    );
\pre_run_fu_208_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_21,
      Q => pre_run_fu_208(3),
      R => '0'
    );
\pre_run_fu_208_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_20,
      Q => pre_run_fu_208(4),
      R => '0'
    );
\pre_run_fu_208_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_19,
      Q => pre_run_fu_208(5),
      R => '0'
    );
\pre_run_fu_208_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_18,
      Q => pre_run_fu_208(6),
      R => '0'
    );
\pre_run_fu_208_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_25,
      D => regslice_both_M_AXIS_V_data_V_U_n_17,
      Q => pre_run_fu_208(7),
      R => '0'
    );
\prev_level_reg_278_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_M_AXIS_V_data_V_U_n_8,
      Q => \prev_level_reg_278_reg_n_0_[0]\,
      R => '0'
    );
regslice_both_M_AXIS_V_data_V_U: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized2\
     port map (
      CO(0) => zext_ln86_fu_449_p1,
      D(0) => regslice_both_M_AXIS_V_data_V_U_n_12,
      E(0) => rx_bits_fu_232(0),
      M_AXIS_TDATA(7 downto 0) => M_AXIS_TDATA(7 downto 0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TVALID => M_AXIS_TVALID,
      Q(1) => ap_CS_fsm_pp0_stage0,
      Q(0) => ap_CS_fsm_state1,
      SR(0) => ap_rst_n_inv,
      \ap_CS_fsm_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_6,
      \ap_CS_fsm_reg[0]_0\ => regslice_both_M_AXIS_V_data_V_U_n_8,
      \ap_CS_fsm_reg[0]_1\ => regslice_both_M_AXIS_V_data_V_U_n_10,
      \ap_CS_fsm_reg[0]_2\(0) => regslice_both_M_AXIS_V_data_V_U_n_14,
      \ap_CS_fsm_reg[0]_3\(0) => regslice_both_M_AXIS_V_data_V_U_n_15,
      \ap_CS_fsm_reg[0]_4\(0) => regslice_both_M_AXIS_V_data_V_U_n_25,
      \ap_CS_fsm_reg[0]_5\(0) => regslice_both_M_AXIS_V_data_V_U_n_36,
      \ap_CS_fsm_reg[1]\ => regslice_both_M_AXIS_V_data_V_U_n_13,
      ap_block_pp0_stage0_11001_grp135_in => ap_block_pp0_stage0_11001_grp135_in,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      ap_enable_reg_pp0_iter3 => ap_enable_reg_pp0_iter3,
      ap_rst_n => ap_rst_n,
      \armed_fu_200_reg[0]\ => \armed_fu_200_reg_n_0_[0]\,
      boundary_reg_1932(0) => boundary_reg_1932(0),
      boundary_reg_1932_pp0_iter1_reg(0) => boundary_reg_1932_pp0_iter1_reg(0),
      boundary_reg_1932_pp0_iter2_reg(0) => boundary_reg_1932_pp0_iter2_reg(0),
      \boundary_reg_1932_reg[0]\(0) => payload_cnt_fu_204(0),
      \cnt_fu_244_reg[1]\(4) => \cnt_fu_244_reg_n_0_[5]\,
      \cnt_fu_244_reg[1]\(3) => \cnt_fu_244_reg_n_0_[4]\,
      \cnt_fu_244_reg[1]\(2) => \cnt_fu_244_reg_n_0_[3]\,
      \cnt_fu_244_reg[1]\(1) => \cnt_fu_244_reg_n_0_[1]\,
      \cnt_fu_244_reg[1]\(0) => \cnt_fu_244_reg_n_0_[0]\,
      \data_p1_reg[7]_0\(3 downto 2) => rx_bits_2_reg_1962(7 downto 6),
      \data_p1_reg[7]_0\(1) => rx_bits_2_reg_1962(3),
      \data_p1_reg[7]_0\(0) => rx_bits_2_reg_1962(1),
      \data_p2_reg[5]_0\(3 downto 2) => rx_bits_2_reg_1962(5 downto 4),
      \data_p2_reg[5]_0\(1) => rx_bits_2_reg_1962(2),
      \data_p2_reg[5]_0\(0) => or_ln145_reg_1958(0),
      \data_p2_reg[7]_0\ => regslice_both_S_AXIS_V_data_V_U_n_4,
      first_half_fu_196(0) => first_half_fu_196(0),
      \first_half_fu_196_reg[0]\ => \hb_parity_fu_240_reg_n_0_[0]\,
      \frame_len_fu_220_reg[7]\(6 downto 0) => rx_bits_2_fu_635_p3(7 downto 1),
      hb_parity_load_1_reg_1950(0) => hb_parity_load_1_reg_1950(0),
      hb_parity_load_1_reg_1950_pp0_iter2_reg(0) => hb_parity_load_1_reg_1950_pp0_iter2_reg(0),
      hb_shift_1_fu_877_p3(0) => hb_shift_1_fu_877_p3(0),
      \hb_shift_1_fu_877_p3__0\(30 downto 0) => \hb_shift_1_fu_877_p3__0\(31 downto 1),
      hb_shift_fu_2160 => hb_shift_fu_2160,
      \hb_shift_fu_216_reg[0]\(7) => regslice_both_M_AXIS_V_data_V_U_n_17,
      \hb_shift_fu_216_reg[0]\(6) => regslice_both_M_AXIS_V_data_V_U_n_18,
      \hb_shift_fu_216_reg[0]\(5) => regslice_both_M_AXIS_V_data_V_U_n_19,
      \hb_shift_fu_216_reg[0]\(4) => regslice_both_M_AXIS_V_data_V_U_n_20,
      \hb_shift_fu_216_reg[0]\(3) => regslice_both_M_AXIS_V_data_V_U_n_21,
      \hb_shift_fu_216_reg[0]\(2) => regslice_both_M_AXIS_V_data_V_U_n_22,
      \hb_shift_fu_216_reg[0]\(1) => regslice_both_M_AXIS_V_data_V_U_n_23,
      \hb_shift_fu_216_reg[0]\(0) => regslice_both_M_AXIS_V_data_V_U_n_24,
      \hb_shift_fu_216_reg[0]_0\ => ap_enable_reg_pp0_iter1_reg_n_0,
      \hb_val_2_reg_1936_reg[0]\(8) => regslice_both_M_AXIS_V_data_V_U_n_27,
      \hb_val_2_reg_1936_reg[0]\(7 downto 0) => \p_2_in__0\(7 downto 0),
      \hb_val_2_reg_1936_reg[0]_0\ => regslice_both_M_AXIS_V_data_V_U_n_55,
      icmp_ln107_reg_1946(0) => icmp_ln107_reg_1946(0),
      icmp_ln107_reg_1946_pp0_iter2_reg(0) => icmp_ln107_reg_1946_pp0_iter2_reg(0),
      icmp_ln153_reg_1967(0) => icmp_ln153_reg_1967(0),
      icmp_ln153_reg_1967_pp0_iter2_reg(0) => icmp_ln153_reg_1967_pp0_iter2_reg(0),
      icmp_ln157_fu_670_p2(0) => icmp_ln157_fu_670_p2(0),
      icmp_ln157_reg_1971(0) => icmp_ln157_reg_1971(0),
      icmp_ln157_reg_1971_pp0_iter2_reg(0) => icmp_ln157_reg_1971_pp0_iter2_reg(0),
      \len_idx_fu_224_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_1,
      \len_idx_fu_224_reg[0]_0\(0) => regslice_both_M_AXIS_V_data_V_U_n_56,
      \len_idx_fu_224_reg[0]_1\ => \len_idx_fu_224_reg_n_0_[0]\,
      level_reg_1921(0) => level_reg_1921(0),
      load_p2 => load_p2,
      or_ln144_reg_1954(0) => or_ln144_reg_1954(0),
      or_ln144_reg_1954_pp0_iter2_reg(0) => or_ln144_reg_1954_pp0_iter2_reg(0),
      or_ln145_reg_1958_pp0_iter2_reg(0) => or_ln145_reg_1958_pp0_iter2_reg(0),
      p_1_in(1) => p_1_in(8),
      p_1_in(0) => p_1_in(2),
      p_36_in => p_36_in,
      p_43_in => p_43_in,
      \payload_cnt_fu_204_reg[10]\ => regslice_both_M_AXIS_V_data_V_U_n_54,
      \payload_cnt_fu_204_reg[13]\ => regslice_both_M_AXIS_V_data_V_U_n_16,
      \payload_cnt_fu_204_reg[14]\(8) => regslice_both_M_AXIS_V_data_V_U_n_37,
      \payload_cnt_fu_204_reg[14]\(7) => regslice_both_M_AXIS_V_data_V_U_n_38,
      \payload_cnt_fu_204_reg[14]\(6) => regslice_both_M_AXIS_V_data_V_U_n_39,
      \payload_cnt_fu_204_reg[14]\(5) => regslice_both_M_AXIS_V_data_V_U_n_40,
      \payload_cnt_fu_204_reg[14]\(4) => regslice_both_M_AXIS_V_data_V_U_n_41,
      \payload_cnt_fu_204_reg[14]\(3) => regslice_both_M_AXIS_V_data_V_U_n_42,
      \payload_cnt_fu_204_reg[14]\(2) => regslice_both_M_AXIS_V_data_V_U_n_43,
      \payload_cnt_fu_204_reg[14]\(1) => regslice_both_M_AXIS_V_data_V_U_n_44,
      \payload_cnt_fu_204_reg[14]\(0) => regslice_both_M_AXIS_V_data_V_U_n_45,
      \payload_cnt_fu_204_reg[15]\(15 downto 0) => payload_cnt_fu_204_reg(15 downto 0),
      \payload_cnt_fu_204_reg[5]\ => regslice_both_M_AXIS_V_data_V_U_n_53,
      \pre_run_fu_208_reg[7]\(7 downto 0) => pre_run_fu_208(7 downto 0),
      \prev_level_reg_278_reg[0]\ => \prev_level_reg_278_reg_n_0_[0]\,
      \rx_bit_cnt_fu_228_reg[3]\(0) => regslice_both_M_AXIS_V_data_V_U_n_26,
      \rx_bit_cnt_fu_228_reg[3]_0\(3 downto 0) => rx_bit_cnt_fu_228_reg(3 downto 0),
      \rx_bits_2_reg_1962[7]_i_2_0\ => ap_enable_reg_pp0_iter3_reg_n_0,
      \state_fu_236_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_5,
      \state_fu_236_reg[0]_0\ => \state_fu_236_reg_n_0_[0]\,
      \state_fu_236_reg[0]_1\(15 downto 8) => frame_len_1_fu_781_p3(15 downto 8),
      \state_fu_236_reg[0]_1\(7) => \frame_len_fu_220_reg_n_0_[7]\,
      \state_fu_236_reg[0]_1\(6) => \frame_len_fu_220_reg_n_0_[6]\,
      \state_fu_236_reg[0]_1\(5) => \frame_len_fu_220_reg_n_0_[5]\,
      \state_fu_236_reg[0]_1\(4) => \frame_len_fu_220_reg_n_0_[4]\,
      \state_fu_236_reg[0]_1\(3) => \frame_len_fu_220_reg_n_0_[3]\,
      \state_fu_236_reg[0]_1\(2) => \frame_len_fu_220_reg_n_0_[2]\,
      \state_fu_236_reg[0]_1\(1) => \frame_len_fu_220_reg_n_0_[1]\,
      \state_fu_236_reg[0]_1\(0) => \frame_len_fu_220_reg_n_0_[0]\,
      \state_fu_236_reg[1]\ => regslice_both_M_AXIS_V_data_V_U_n_4,
      \state_fu_236_reg[1]_0\ => \state_fu_236_reg_n_0_[1]\
    );
regslice_both_M_AXIS_V_keep_V_U: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1\
     port map (
      M_AXIS_TKEEP(0) => \^m_axis_tkeep\(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      SR(0) => ap_rst_n_inv,
      ap_clk => ap_clk,
      load_p2 => load_p2
    );
regslice_both_M_AXIS_V_last_V_U: entity work.\decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both__parameterized1_0\
     port map (
      M_AXIS_TLAST(0) => M_AXIS_TLAST(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      Q(15 downto 0) => payload_cnt_load_reg_1975(15 downto 0),
      SR(0) => ap_rst_n_inv,
      ap_clk => ap_clk,
      \data_p2_reg[0]_i_2_0\(15 downto 0) => frame_len_load_2_reg_1980(15 downto 0),
      load_p2 => load_p2
    );
regslice_both_S_AXIS_V_data_V_U: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0_regslice_both
     port map (
      CO(0) => zext_ln86_fu_449_p1,
      D(5) => regslice_both_S_AXIS_V_data_V_U_n_6,
      D(4) => regslice_both_S_AXIS_V_data_V_U_n_7,
      D(3) => regslice_both_S_AXIS_V_data_V_U_n_8,
      D(2) => regslice_both_S_AXIS_V_data_V_U_n_9,
      D(1) => regslice_both_S_AXIS_V_data_V_U_n_10,
      D(0) => regslice_both_S_AXIS_V_data_V_U_n_11,
      Q(5 downto 0) => acc_fu_188_reg(5 downto 0),
      SR(0) => ap_rst_n_inv,
      S_AXIS_TDATA(15 downto 0) => S_AXIS_TDATA(15 downto 0),
      S_AXIS_TVALID => S_AXIS_TVALID,
      ack_in_t_reg_0 => S_AXIS_TREADY,
      ack_in_t_reg_1 => regslice_both_M_AXIS_V_data_V_U_n_13,
      \ap_CS_fsm_reg[0]\(0) => regslice_both_S_AXIS_V_data_V_U_n_2,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter0_reg => regslice_both_S_AXIS_V_data_V_U_n_4,
      \cnt_fu_244_reg[0]\(1) => ap_CS_fsm_pp0_stage0,
      \cnt_fu_244_reg[0]\(0) => ap_CS_fsm_state1,
      \cnt_fu_244_reg[0]_0\ => \prev_level_reg_278_reg_n_0_[0]\,
      \cnt_fu_244_reg[0]_1\ => ap_enable_reg_pp0_iter1_reg_n_0,
      \cnt_fu_244_reg[4]\(4) => regslice_both_S_AXIS_V_data_V_U_n_12,
      \cnt_fu_244_reg[4]\(3) => regslice_both_S_AXIS_V_data_V_U_n_13,
      \cnt_fu_244_reg[4]\(2) => regslice_both_S_AXIS_V_data_V_U_n_14,
      \cnt_fu_244_reg[4]\(1) => regslice_both_S_AXIS_V_data_V_U_n_15,
      \cnt_fu_244_reg[4]\(0) => regslice_both_S_AXIS_V_data_V_U_n_16,
      \cnt_fu_244_reg[4]_0\(5) => \cnt_fu_244_reg_n_0_[5]\,
      \cnt_fu_244_reg[4]_0\(4) => \cnt_fu_244_reg_n_0_[4]\,
      \cnt_fu_244_reg[4]_0\(3) => \cnt_fu_244_reg_n_0_[3]\,
      \cnt_fu_244_reg[4]_0\(2) => \cnt_fu_244_reg_n_0_[2]\,
      \cnt_fu_244_reg[4]_0\(1) => \cnt_fu_244_reg_n_0_[1]\,
      \cnt_fu_244_reg[4]_0\(0) => \cnt_fu_244_reg_n_0_[0]\,
      \dc_fu_192_reg[13]\(15 downto 1) => dc_3_fu_431_p2(15 downto 1),
      \dc_fu_192_reg[13]\(0) => regslice_both_S_AXIS_V_data_V_U_n_32,
      \dc_fu_192_reg[15]\(15 downto 0) => dc_fu_192_reg(15 downto 0),
      hb_val_2_fu_567_p2(0) => hb_val_2_fu_567_p2(0),
      level_reg_1921(0) => level_reg_1921(0),
      \level_reg_1921_reg[0]\ => regslice_both_S_AXIS_V_data_V_U_n_33,
      p_0_in5_in => p_0_in5_in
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
      I0 => rx_bit_cnt_fu_228_reg(0),
      I1 => rx_bit_cnt_fu_228_reg(1),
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
      I0 => rx_bit_cnt_fu_228_reg(1),
      I1 => rx_bit_cnt_fu_228_reg(0),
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
      CE => regslice_both_M_AXIS_V_data_V_U_n_26,
      D => rx_bit_cnt_1_fu_643_p2(0),
      Q => rx_bit_cnt_fu_228_reg(0),
      R => regslice_both_M_AXIS_V_data_V_U_n_14
    );
\rx_bit_cnt_fu_228_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_26,
      D => rx_bit_cnt_1_fu_643_p2(1),
      Q => rx_bit_cnt_fu_228_reg(1),
      R => regslice_both_M_AXIS_V_data_V_U_n_14
    );
\rx_bit_cnt_fu_228_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_26,
      D => rx_bit_cnt_1_fu_643_p2(2),
      Q => rx_bit_cnt_fu_228_reg(2),
      R => regslice_both_M_AXIS_V_data_V_U_n_14
    );
\rx_bit_cnt_fu_228_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_26,
      D => rx_bit_cnt_1_fu_643_p2(3),
      Q => rx_bit_cnt_fu_228_reg(3),
      R => regslice_both_M_AXIS_V_data_V_U_n_14
    );
\rx_bits_2_reg_1962_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(1),
      Q => rx_bits_2_reg_1962(1),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(2),
      Q => rx_bits_2_reg_1962(2),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(3),
      Q => rx_bits_2_reg_1962(3),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(4),
      Q => rx_bits_2_reg_1962(4),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(5),
      Q => rx_bits_2_reg_1962(5),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(6),
      Q => rx_bits_2_reg_1962(6),
      R => '0'
    );
\rx_bits_2_reg_1962_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_36_in,
      D => rx_bits_2_fu_635_p3(7),
      Q => rx_bits_2_reg_1962(7),
      R => '0'
    );
\rx_bits_fu_232_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => rx_bits_fu_232(0),
      D => regslice_both_M_AXIS_V_data_V_U_n_27,
      Q => rx_bits_2_fu_635_p3(1),
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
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
      R => regslice_both_M_AXIS_V_data_V_U_n_15
    );
\state_fu_236_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_M_AXIS_V_data_V_U_n_5,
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
      D => regslice_both_M_AXIS_V_data_V_U_n_4,
      Q => \state_fu_236_reg_n_0_[1]\,
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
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
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "bd_0_hls_inst_0,manchester_demod_0,{}";
  attribute DowngradeIPIdentifiedWarnings : string;
  attribute DowngradeIPIdentifiedWarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute IP_DEFINITION_SOURCE : string;
  attribute IP_DEFINITION_SOURCE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "HLS";
  attribute X_CORE_INFO : string;
  attribute X_CORE_INFO of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "manchester_demod_0,Vivado 2026.1";
  attribute hls_module : string;
  attribute hls_module of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute DowngradeIPIdentifiedWarnings of inst : label is "yes";
  attribute SDX_KERNEL : string;
  attribute SDX_KERNEL of inst : label is "true";
  attribute SDX_KERNEL_SYNTH_INST : string;
  attribute SDX_KERNEL_SYNTH_INST of inst : label is "inst";
  attribute SDX_KERNEL_TYPE : string;
  attribute SDX_KERNEL_TYPE of inst : label is "hls";
  attribute ap_ST_fsm_pp0_stage0 : string;
  attribute ap_ST_fsm_pp0_stage0 of inst : label is "2'b10";
  attribute ap_ST_fsm_state1 : string;
  attribute ap_ST_fsm_state1 of inst : label is "2'b01";
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of M_AXIS_TREADY : signal is "xilinx.com:interface:axis:1.0 M_AXIS TREADY";
  attribute X_INTERFACE_INFO of M_AXIS_TVALID : signal is "xilinx.com:interface:axis:1.0 M_AXIS TVALID";
  attribute X_INTERFACE_INFO of S_AXIS_TREADY : signal is "xilinx.com:interface:axis:1.0 S_AXIS TREADY";
  attribute X_INTERFACE_INFO of S_AXIS_TVALID : signal is "xilinx.com:interface:axis:1.0 S_AXIS TVALID";
  attribute X_INTERFACE_INFO of ap_clk : signal is "xilinx.com:signal:clock:1.0 ap_clk CLK";
  attribute X_INTERFACE_MODE : string;
  attribute X_INTERFACE_MODE of ap_clk : signal is "slave";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of ap_clk : signal is "XIL_INTERFACENAME ap_clk, ASSOCIATED_BUSIF S_AXIS:M_AXIS, ASSOCIATED_RESET ap_rst_n, FREQ_HZ 100000000.0, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of ap_rst_n : signal is "xilinx.com:signal:reset:1.0 ap_rst_n RST";
  attribute X_INTERFACE_MODE of ap_rst_n : signal is "slave";
  attribute X_INTERFACE_PARAMETER of ap_rst_n : signal is "XIL_INTERFACENAME ap_rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of M_AXIS_TDATA : signal is "xilinx.com:interface:axis:1.0 M_AXIS TDATA";
  attribute X_INTERFACE_MODE of M_AXIS_TDATA : signal is "master";
  attribute X_INTERFACE_PARAMETER of M_AXIS_TDATA : signal is "XIL_INTERFACENAME M_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000.0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of M_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 M_AXIS TKEEP";
  attribute X_INTERFACE_INFO of M_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 M_AXIS TLAST";
  attribute X_INTERFACE_INFO of M_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 M_AXIS TSTRB";
  attribute X_INTERFACE_INFO of S_AXIS_TDATA : signal is "xilinx.com:interface:axis:1.0 S_AXIS TDATA";
  attribute X_INTERFACE_MODE of S_AXIS_TDATA : signal is "slave";
  attribute X_INTERFACE_PARAMETER of S_AXIS_TDATA : signal is "XIL_INTERFACENAME S_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 100000000.0, PHASE 0.0, CLK_DOMAIN bd_0_ap_clk_0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute X_INTERFACE_INFO of S_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 S_AXIS TKEEP";
  attribute X_INTERFACE_INFO of S_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 S_AXIS TLAST";
  attribute X_INTERFACE_INFO of S_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 S_AXIS TSTRB";
begin
inst: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_manchester_demod_0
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
