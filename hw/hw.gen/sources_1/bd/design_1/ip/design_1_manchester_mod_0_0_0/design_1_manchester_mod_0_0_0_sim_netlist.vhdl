-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2026.1 (win64) Build 6511674 Tue Jun 16 11:02:23 MDT 2026
-- Date        : Fri Jul 17 23:30:45 2026
-- Host        : NicoLaptop running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/nicol/Documents/GitHub/proyecto-modulacion-fpga/hw/hw.gen/sources_1/bd/design_1/ip/design_1_manchester_mod_0_0_0/design_1_manchester_mod_0_0_0_sim_netlist.vhdl
-- Design      : design_1_manchester_mod_0_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xczu48dr-ffvg1517-2-e
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_mod_0_0_0_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W is
  port (
    DOUTBDOUT : out STD_LOGIC_VECTOR ( 7 downto 0 );
    icmp_ln49_fu_353_p231_in : out STD_LOGIC_VECTOR ( 0 to 0 );
    \fill_idx_fu_132_reg[12]\ : out STD_LOGIC;
    ap_clk : in STD_LOGIC;
    E : in STD_LOGIC_VECTOR ( 0 to 0 );
    ce0 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 14 downto 0 );
    ram_reg_bram_0_0 : in STD_LOGIC_VECTOR ( 10 downto 0 );
    ram_reg_bram_0_1 : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \icmp_ln49_reg_981_reg[0]\ : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_manchester_mod_0_0_0_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W : entity is "manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W";
end design_1_manchester_mod_0_0_0_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W;

architecture STRUCTURE of design_1_manchester_mod_0_0_0_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W is
  signal NLW_ram_reg_bram_0_CASDOUTA_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_ram_reg_bram_0_CASDOUTB_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_ram_reg_bram_0_CASDOUTPA_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_bram_0_CASDOUTPB_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_bram_0_DOUTADOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal NLW_ram_reg_bram_0_DOUTBDOUT_UNCONNECTED : STD_LOGIC_VECTOR ( 15 downto 8 );
  signal NLW_ram_reg_bram_0_DOUTPADOUTP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal NLW_ram_reg_bram_0_DOUTPBDOUTP_UNCONNECTED : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTA.DATA_BIT_LAYOUT\ of ram_reg_bram_0 : label is "p0_d8";
  attribute \MEM.PORTB.DATA_BIT_LAYOUT\ : string;
  attribute \MEM.PORTB.DATA_BIT_LAYOUT\ of ram_reg_bram_0 : label is "p0_d8";
  attribute METHODOLOGY_DRC_VIOS : string;
  attribute METHODOLOGY_DRC_VIOS of ram_reg_bram_0 : label is "{SYNTH-6 {cell *THIS*}}";
  attribute RTL_RAM_BITS : integer;
  attribute RTL_RAM_BITS of ram_reg_bram_0 : label is 16384;
  attribute RTL_RAM_NAME : string;
  attribute RTL_RAM_NAME of ram_reg_bram_0 : label is "manchester_mod_0/pkt_buf_U/ram_reg";
  attribute RTL_RAM_STYLE : string;
  attribute RTL_RAM_STYLE of ram_reg_bram_0 : label is "block";
  attribute RTL_RAM_TYPE : string;
  attribute RTL_RAM_TYPE of ram_reg_bram_0 : label is "RAM_SDP";
  attribute ram_addr_begin : integer;
  attribute ram_addr_begin of ram_reg_bram_0 : label is 0;
  attribute ram_addr_end : integer;
  attribute ram_addr_end of ram_reg_bram_0 : label is 2047;
  attribute ram_offset : integer;
  attribute ram_offset of ram_reg_bram_0 : label is 0;
  attribute ram_slice_begin : integer;
  attribute ram_slice_begin of ram_reg_bram_0 : label is 0;
  attribute ram_slice_end : integer;
  attribute ram_slice_end of ram_reg_bram_0 : label is 7;
begin
\icmp_ln49_reg_981[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"01"
    )
        port map (
      I0 => \icmp_ln49_reg_981_reg[0]\(2),
      I1 => \icmp_ln49_reg_981_reg[0]\(1),
      I2 => \icmp_ln49_reg_981_reg[0]\(0),
      O => icmp_ln49_fu_353_p231_in(0)
    );
ram_reg_bram_0: unisim.vcomponents.RAMB18E2
    generic map(
      CASCADE_ORDER_A => "NONE",
      CASCADE_ORDER_B => "NONE",
      CLOCK_DOMAINS => "COMMON",
      DOA_REG => 0,
      DOB_REG => 0,
      ENADDRENA => "FALSE",
      ENADDRENB => "FALSE",
      INIT_A => B"00" & X"0000",
      INIT_B => B"00" & X"0000",
      INIT_FILE => "NONE",
      RDADDRCHANGEA => "FALSE",
      RDADDRCHANGEB => "FALSE",
      READ_WIDTH_A => 9,
      READ_WIDTH_B => 9,
      RSTREG_PRIORITY_A => "RSTREG",
      RSTREG_PRIORITY_B => "RSTREG",
      SIM_COLLISION_CHECK => "ALL",
      SLEEP_ASYNC => "FALSE",
      SRVAL_A => B"00" & X"0000",
      SRVAL_B => B"00" & X"0000",
      WRITE_MODE_A => "READ_FIRST",
      WRITE_MODE_B => "WRITE_FIRST",
      WRITE_WIDTH_A => 9,
      WRITE_WIDTH_B => 9
    )
        port map (
      ADDRARDADDR(13 downto 3) => Q(10 downto 0),
      ADDRARDADDR(2 downto 0) => B"111",
      ADDRBWRADDR(13 downto 3) => ram_reg_bram_0_0(10 downto 0),
      ADDRBWRADDR(2 downto 0) => B"111",
      ADDRENA => '1',
      ADDRENB => '1',
      CASDIMUXA => '0',
      CASDIMUXB => '0',
      CASDINA(15 downto 0) => B"0000000000000000",
      CASDINB(15 downto 0) => B"0000000000000000",
      CASDINPA(1 downto 0) => B"00",
      CASDINPB(1 downto 0) => B"00",
      CASDOMUXA => '0',
      CASDOMUXB => '0',
      CASDOMUXEN_A => '1',
      CASDOMUXEN_B => '1',
      CASDOUTA(15 downto 0) => NLW_ram_reg_bram_0_CASDOUTA_UNCONNECTED(15 downto 0),
      CASDOUTB(15 downto 0) => NLW_ram_reg_bram_0_CASDOUTB_UNCONNECTED(15 downto 0),
      CASDOUTPA(1 downto 0) => NLW_ram_reg_bram_0_CASDOUTPA_UNCONNECTED(1 downto 0),
      CASDOUTPB(1 downto 0) => NLW_ram_reg_bram_0_CASDOUTPB_UNCONNECTED(1 downto 0),
      CASOREGIMUXA => '0',
      CASOREGIMUXB => '0',
      CASOREGIMUXEN_A => '1',
      CASOREGIMUXEN_B => '1',
      CLKARDCLK => ap_clk,
      CLKBWRCLK => ap_clk,
      DINADIN(15 downto 8) => B"00000000",
      DINADIN(7 downto 0) => ram_reg_bram_0_1(7 downto 0),
      DINBDIN(15 downto 0) => B"0000000011111111",
      DINPADINP(1 downto 0) => B"00",
      DINPBDINP(1 downto 0) => B"00",
      DOUTADOUT(15 downto 0) => NLW_ram_reg_bram_0_DOUTADOUT_UNCONNECTED(15 downto 0),
      DOUTBDOUT(15 downto 8) => NLW_ram_reg_bram_0_DOUTBDOUT_UNCONNECTED(15 downto 8),
      DOUTBDOUT(7 downto 0) => DOUTBDOUT(7 downto 0),
      DOUTPADOUTP(1 downto 0) => NLW_ram_reg_bram_0_DOUTPADOUTP_UNCONNECTED(1 downto 0),
      DOUTPBDOUTP(1 downto 0) => NLW_ram_reg_bram_0_DOUTPBDOUTP_UNCONNECTED(1 downto 0),
      ENARDEN => E(0),
      ENBWREN => ce0,
      REGCEAREGCE => '1',
      REGCEB => '1',
      RSTRAMARSTRAM => '0',
      RSTRAMB => '0',
      RSTREGARSTREG => '0',
      RSTREGB => '0',
      SLEEP => '0',
      WEA(1) => ce0,
      WEA(0) => ce0,
      WEBWE(3 downto 0) => B"0000"
    );
ram_reg_bram_0_i_4: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => Q(12),
      I1 => Q(11),
      I2 => Q(14),
      I3 => Q(13),
      O => \fill_idx_fu_132_reg[12]\
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both is
  port (
    ack_in_t_reg_0 : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 15 downto 0 );
    \state_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_phi_reg_pp0_iter1_sample_1_reg_252143_out : out STD_LOGIC;
    ap_enable_reg_pp0_iter0_reg : out STD_LOGIC;
    \data_p1_reg[7]_0\ : out STD_LOGIC_VECTOR ( 7 downto 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 15 downto 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    icmp_ln49_fu_353_p231_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    ce0 : in STD_LOGIC;
    ack_in_t_reg_1 : in STD_LOGIC_VECTOR ( 2 downto 0 );
    ram_reg_bram_0 : in STD_LOGIC;
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ram_reg_bram_0_0 : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 7 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both : entity is "manchester_mod_0_regslice_both";
end design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both;

architecture STRUCTURE of design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both is
  signal ack_in_t_i_2_n_0 : STD_LOGIC;
  signal \^ack_in_t_reg_0\ : STD_LOGIC;
  signal \^ap_enable_reg_pp0_iter0_reg\ : STD_LOGIC;
  signal \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\ : STD_LOGIC;
  signal \data_p1[0]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[1]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[2]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[3]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[4]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[5]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[6]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[7]_i_2_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[0]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[1]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[2]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[3]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[4]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[5]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[6]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[7]\ : STD_LOGIC;
  signal \frame_len_fu_128[7]_i_2_n_0\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_1\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_2\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_3\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_4\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_5\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_6\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[15]_i_2_n_7\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_0\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_1\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_2\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_3\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_4\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_5\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_6\ : STD_LOGIC;
  signal \frame_len_fu_128_reg[7]_i_1_n_7\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal load_p2 : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1_n_0\ : STD_LOGIC;
  signal \state[1]_i_1_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \^state_reg[0]_0\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \NLW_frame_len_fu_128_reg[15]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__0\ : label is "soft_lutpair15";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of ack_in_t_i_2 : label is "soft_lutpair15";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \frame_len_fu_128_reg[15]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \frame_len_fu_128_reg[7]_i_1\ : label is 35;
begin
  ack_in_t_reg_0 <= \^ack_in_t_reg_0\;
  ap_enable_reg_pp0_iter0_reg <= \^ap_enable_reg_pp0_iter0_reg\;
  ap_phi_reg_pp0_iter1_sample_1_reg_252143_out <= \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\;
  \state_reg[0]_0\(0) <= \^state_reg[0]_0\(0);
\FSM_sequential_state[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BBFB"
    )
        port map (
      I0 => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TVALID,
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF5F8800"
    )
        port map (
      I0 => \state__0\(0),
      I1 => \^ack_in_t_reg_0\,
      I2 => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\,
      I3 => S_AXIS_TVALID,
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
ack_in_t_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF7F3C0C"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\,
      I4 => \^ack_in_t_reg_0\,
      O => ack_in_t_i_2_n_0
    );
ack_in_t_i_3: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00020000"
    )
        port map (
      I0 => \^state_reg[0]_0\(0),
      I1 => ack_in_t_reg_1(2),
      I2 => ack_in_t_reg_1(1),
      I3 => ack_in_t_reg_1(0),
      I4 => ce0,
      O => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\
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
\data_p1[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"A2C0"
    )
        port map (
      I0 => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\,
      I1 => \state__0\(0),
      I2 => S_AXIS_TVALID,
      I3 => \state__0\(1),
      O => load_p1
    );
\data_p1[7]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => \data_p2_reg_n_0_[7]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TDATA(7),
      O => \data_p1[7]_i_2_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[0]_i_1_n_0\,
      Q => \data_p1_reg[7]_0\(0),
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
      Q => \data_p1_reg[7]_0\(1),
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
      Q => \data_p1_reg[7]_0\(2),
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
      Q => \data_p1_reg[7]_0\(3),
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
      Q => \data_p1_reg[7]_0\(4),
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
      Q => \data_p1_reg[7]_0\(5),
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
      Q => \data_p1_reg[7]_0\(6),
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
      Q => \data_p1_reg[7]_0\(7),
      R => '0'
    );
\data_p2[7]_i_1\: unisim.vcomponents.LUT2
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
\frame_len_fu_128[7]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => Q(0),
      I1 => \^ap_enable_reg_pp0_iter0_reg\,
      O => \frame_len_fu_128[7]_i_2_n_0\
    );
\frame_len_fu_128_reg[15]_i_2\: unisim.vcomponents.CARRY8
     port map (
      CI => \frame_len_fu_128_reg[7]_i_1_n_0\,
      CI_TOP => '0',
      CO(7) => \NLW_frame_len_fu_128_reg[15]_i_2_CO_UNCONNECTED\(7),
      CO(6) => \frame_len_fu_128_reg[15]_i_2_n_1\,
      CO(5) => \frame_len_fu_128_reg[15]_i_2_n_2\,
      CO(4) => \frame_len_fu_128_reg[15]_i_2_n_3\,
      CO(3) => \frame_len_fu_128_reg[15]_i_2_n_4\,
      CO(2) => \frame_len_fu_128_reg[15]_i_2_n_5\,
      CO(1) => \frame_len_fu_128_reg[15]_i_2_n_6\,
      CO(0) => \frame_len_fu_128_reg[15]_i_2_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => D(15 downto 8),
      S(7 downto 0) => Q(15 downto 8)
    );
\frame_len_fu_128_reg[7]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \frame_len_fu_128_reg[7]_i_1_n_0\,
      CO(6) => \frame_len_fu_128_reg[7]_i_1_n_1\,
      CO(5) => \frame_len_fu_128_reg[7]_i_1_n_2\,
      CO(4) => \frame_len_fu_128_reg[7]_i_1_n_3\,
      CO(3) => \frame_len_fu_128_reg[7]_i_1_n_4\,
      CO(2) => \frame_len_fu_128_reg[7]_i_1_n_5\,
      CO(1) => \frame_len_fu_128_reg[7]_i_1_n_6\,
      CO(0) => \frame_len_fu_128_reg[7]_i_1_n_7\,
      DI(7 downto 1) => B"0000000",
      DI(0) => Q(0),
      O(7 downto 0) => D(7 downto 0),
      S(7 downto 1) => Q(7 downto 1),
      S(0) => \frame_len_fu_128[7]_i_2_n_0\
    );
ram_reg_bram_0_i_3: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0080000000000000"
    )
        port map (
      I0 => ram_reg_bram_0,
      I1 => ap_enable_reg_pp0_iter0,
      I2 => ram_reg_bram_0_0(0),
      I3 => Q(15),
      I4 => \^state_reg[0]_0\(0),
      I5 => icmp_ln49_fu_353_p231_in(0),
      O => \^ap_enable_reg_pp0_iter0_reg\
    );
\state[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CFFF8080"
    )
        port map (
      I0 => \^ack_in_t_reg_0\,
      I1 => S_AXIS_TVALID,
      I2 => state(1),
      I3 => \^ap_phi_reg_pp0_iter1_sample_1_reg_252143_out\,
      I4 => \^state_reg[0]_0\(0),
      O => \state[0]_i_1_n_0\
    );
\state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF5D5D5D"
    )
        port map (
      I0 => \^state_reg[0]_0\(0),
      I1 => state(1),
      I2 => S_AXIS_TVALID,
      I3 => icmp_ln49_fu_353_p231_in(0),
      I4 => ce0,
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
      Q => \^state_reg[0]_0\(0),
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
entity \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized1\ is
  port (
    S_AXIS_TLAST_int_regslice : out STD_LOGIC_VECTOR ( 0 to 0 );
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[0]_0\ : out STD_LOGIC;
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    ce0 : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \frame_len_fu_128_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_phi_reg_pp0_iter1_sample_1_reg_252143_out : in STD_LOGIC;
    S_AXIS_TVALID : in STD_LOGIC;
    S_AXIS_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    byte_start_fu_1561_out : in STD_LOGIC_VECTOR ( 0 to 0 );
    \byte_start_fu_156_reg[0]\ : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized1\ : entity is "manchester_mod_0_regslice_both";
end \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized1\;

architecture STRUCTURE of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized1\ is
  signal \^s_axis_tlast_int_regslice\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__0_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \data_p1[0]_i_2_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \data_p2[0]_i_1_n_0\ : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1\ : label is "soft_lutpair16";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__0\ : label is "soft_lutpair16";
begin
  S_AXIS_TLAST_int_regslice(0) <= \^s_axis_tlast_int_regslice\(0);
\FSM_sequential_state[0]_i_1__0\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BFAF"
    )
        port map (
      I0 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I1 => S_AXIS_TVALID,
      I2 => \state__0\(1),
      I3 => \state__0\(0),
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF5F8800"
    )
        port map (
      I0 => \state__0\(0),
      I1 => ack_in_t_reg_n_0,
      I2 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I3 => S_AXIS_TVALID,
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
\ack_in_t_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF7F3C0C"
    )
        port map (
      I0 => S_AXIS_TVALID,
      I1 => \state__0\(0),
      I2 => \state__0\(1),
      I3 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I4 => ack_in_t_reg_n_0,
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
      Q => ack_in_t_reg_n_0,
      R => SR(0)
    );
\byte_start_fu_156[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0F08"
    )
        port map (
      I0 => \^s_axis_tlast_int_regslice\(0),
      I1 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I2 => byte_start_fu_1561_out(0),
      I3 => \byte_start_fu_156_reg[0]\,
      O => \data_p1_reg[0]_0\
    );
\data_p1[0]_i_1__0\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BBFBAFFF8808A000"
    )
        port map (
      I0 => \data_p1[0]_i_2_n_0\,
      I1 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I2 => \state__0\(0),
      I3 => S_AXIS_TVALID,
      I4 => \state__0\(1),
      I5 => \^s_axis_tlast_int_regslice\(0),
      O => \data_p1[0]_i_1__0_n_0\
    );
\data_p1[0]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FB08"
    )
        port map (
      I0 => data_p2(0),
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => S_AXIS_TLAST(0),
      O => \data_p1[0]_i_2_n_0\
    );
\data_p1_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[0]_i_1__0_n_0\,
      Q => \^s_axis_tlast_int_regslice\(0),
      R => '0'
    );
\data_p2[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"BF80"
    )
        port map (
      I0 => S_AXIS_TLAST(0),
      I1 => S_AXIS_TVALID,
      I2 => ack_in_t_reg_n_0,
      I3 => data_p2(0),
      O => \data_p2[0]_i_1_n_0\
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
\frame_len_fu_128[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000800000000"
    )
        port map (
      I0 => \^s_axis_tlast_int_regslice\(0),
      I1 => ce0,
      I2 => Q(0),
      I3 => Q(1),
      I4 => Q(2),
      I5 => \frame_len_fu_128_reg[0]\(0),
      O => E(0)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized3\ is
  port (
    ack_in : out STD_LOGIC;
    SR : out STD_LOGIC_VECTOR ( 0 to 0 );
    \half_fu_152_reg[0]\ : out STD_LOGIC;
    \half_fu_152_reg[0]_0\ : out STD_LOGIC;
    E : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[0]\ : out STD_LOGIC;
    D : out STD_LOGIC_VECTOR ( 2 downto 0 );
    ce0 : out STD_LOGIC;
    \half_fu_152_reg[0]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[0]_0\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[0]_1\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[0]_2\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    byte_start_fu_1561_out : out STD_LOGIC_VECTOR ( 0 to 0 );
    \phase_fu_136_reg[2]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    ack_in_t_reg_0 : out STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter3 : out STD_LOGIC;
    p_6_in : out STD_LOGIC;
    ram_reg_bram_0 : out STD_LOGIC_VECTOR ( 7 downto 0 );
    ap_block_pp0_stage0_11001_grp14_in : out STD_LOGIC;
    M_AXIS_TVALID : out STD_LOGIC;
    ack_in_t_reg_1 : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sect_idx_fu_140_reg[3]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    \sect_idx_fu_140_reg[2]\ : out STD_LOGIC;
    \sect_idx_fu_140_reg[4]\ : out STD_LOGIC;
    \sect_idx_fu_140_reg[8]\ : out STD_LOGIC;
    \sect_idx_fu_140_reg[10]\ : out STD_LOGIC;
    \ap_CS_fsm_reg[0]\ : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 1 downto 0 );
    ap_clk : in STD_LOGIC;
    ap_phi_reg_pp0_iter1_sample_1_reg_252143_out : in STD_LOGIC;
    \phase_fu_136_reg[1]\ : in STD_LOGIC;
    S_AXIS_TLAST_int_regslice : in STD_LOGIC_VECTOR ( 0 to 0 );
    \byte_start_fu_156_reg[0]\ : in STD_LOGIC;
    Q : in STD_LOGIC_VECTOR ( 2 downto 0 );
    ram_reg_bram_0_0 : in STD_LOGIC_VECTOR ( 1 downto 0 );
    \phase_fu_136_reg[0]\ : in STD_LOGIC_VECTOR ( 0 to 0 );
    icmp_ln49_fu_353_p231_in : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_enable_reg_pp0_iter2 : in STD_LOGIC;
    ram_reg_bram_0_1 : in STD_LOGIC;
    ram_reg_bram_0_2 : in STD_LOGIC;
    \phase_fu_136_reg[0]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    ap_enable_reg_pp0_iter0 : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    DOUTBDOUT : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \cur_byte_fu_148_reg[7]\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \cur_byte_fu_148_reg[6]\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    byte_start_load_1_reg_985 : in STD_LOGIC_VECTOR ( 0 to 0 );
    \cur_byte_fu_148_reg[0]\ : in STD_LOGIC;
    \cur_byte_fu_148_reg[0]_0\ : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    \sect_idx_fu_140_reg[15]_i_5_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \sect_idx_fu_140[15]_i_16_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 );
    \osr_idx_fu_160_reg[0]\ : in STD_LOGIC_VECTOR ( 5 downto 0 );
    \data_p2_reg[15]_0\ : in STD_LOGIC;
    half_load_reg_1004_pp0_iter1_reg : in STD_LOGIC_VECTOR ( 0 to 0 );
    \data_p1_reg[15]_0\ : in STD_LOGIC_VECTOR ( 2 downto 0 );
    \data_p1_reg[15]_i_3_0\ : in STD_LOGIC_VECTOR ( 7 downto 0 );
    \cur_byte_fu_148[6]_i_3_0\ : in STD_LOGIC_VECTOR ( 15 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized3\ : entity is "manchester_mod_0_regslice_both";
end \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized3\;

architecture STRUCTURE of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized3\ is
  signal \^e\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^m_axis_tvalid\ : STD_LOGIC;
  signal \^sr\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^ack_in\ : STD_LOGIC;
  signal \ack_in_t_i_1__1_n_0\ : STD_LOGIC;
  signal \^ack_in_t_reg_1\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^ap_block_pp0_stage0_11001_grp14_in\ : STD_LOGIC;
  signal ap_phi_mux_sample_1_phi_fu_257_p201 : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_4_n_0\ : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_5_n_0\ : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_6_n_0\ : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_7_n_0\ : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_8_n_0\ : STD_LOGIC;
  signal \bit_idx_fu_144[2]_i_9_n_0\ : STD_LOGIC;
  signal \^ce0\ : STD_LOGIC;
  signal \cur_byte_fu_148[6]_i_2_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[6]_i_3_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[6]_i_4_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[6]_i_5_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[6]_i_6_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[7]_i_3_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[7]_i_4_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[7]_i_5_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148[7]_i_6_n_0\ : STD_LOGIC;
  signal data_in : STD_LOGIC_VECTOR ( 15 to 15 );
  signal \data_p1[14]_i_1_n_0\ : STD_LOGIC;
  signal \data_p1[15]_i_2_n_0\ : STD_LOGIC;
  signal \data_p1[15]_i_4_n_0\ : STD_LOGIC;
  signal \data_p1[15]_i_5_n_0\ : STD_LOGIC;
  signal \data_p1_reg[15]_i_3_n_0\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[14]\ : STD_LOGIC;
  signal \data_p2_reg_n_0_[15]\ : STD_LOGIC;
  signal half_fu_1523_out : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \half_fu_152[0]_i_2_n_0\ : STD_LOGIC;
  signal \^half_fu_152_reg[0]_0\ : STD_LOGIC;
  signal load_p1 : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \osr_idx_fu_160[5]_i_4_n_0\ : STD_LOGIC;
  signal \phase_fu_136[0]_i_2_n_0\ : STD_LOGIC;
  signal \phase_fu_136[0]_i_3_n_0\ : STD_LOGIC;
  signal \phase_fu_136[2]_i_3_n_0\ : STD_LOGIC;
  signal \phase_fu_136[2]_i_4_n_0\ : STD_LOGIC;
  signal \phase_fu_136[2]_i_5_n_0\ : STD_LOGIC;
  signal \phase_fu_136[2]_i_6_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_10_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_11_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_12_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_13_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_14_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_15_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_16_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_17_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_18_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_19_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_20_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_21_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_22_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_23_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_24_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_25_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_26_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_27_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_28_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_29_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_30_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_31_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_32_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_4_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_6_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_8_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_9_n_0\ : STD_LOGIC;
  signal \^sect_idx_fu_140_reg[10]\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_1\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_2\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_3\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_4\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_5\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_6\ : STD_LOGIC;
  signal \sect_idx_fu_140_reg[15]_i_5_n_7\ : STD_LOGIC;
  signal \^sect_idx_fu_140_reg[2]\ : STD_LOGIC;
  signal \^sect_idx_fu_140_reg[3]\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \^sect_idx_fu_140_reg[4]\ : STD_LOGIC;
  signal \^sect_idx_fu_140_reg[8]\ : STD_LOGIC;
  signal state : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \state[0]_i_1__0_n_0\ : STD_LOGIC;
  signal \state[1]_i_1__0_n_0\ : STD_LOGIC;
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \NLW_sect_idx_fu_140_reg[15]_i_5_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \FSM_sequential_state[1]_i_1__1\ : label is "soft_lutpair8";
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute SOFT_HLUTNM of \ack_in_t_i_1__1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_1 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of ap_enable_reg_pp0_iter1_i_2 : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_2\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_6\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_8\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_9\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of \cur_byte_fu_148[6]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cur_byte_fu_148[7]_i_4\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \cur_byte_fu_148[7]_i_5\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \cur_byte_fu_148[7]_i_6\ : label is "soft_lutpair12";
  attribute SOFT_HLUTNM of \data_p1[14]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \data_p2[14]_i_1\ : label is "soft_lutpair13";
  attribute SOFT_HLUTNM of \osr_idx_fu_160[5]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \osr_idx_fu_160[5]_i_4\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \phase_1_reg_972[2]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \phase_fu_136[0]_i_3\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \phase_fu_136[2]_i_6\ : label is "soft_lutpair11";
  attribute SOFT_HLUTNM of ram_reg_bram_0_i_2 : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_24\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_29\ : label is "soft_lutpair14";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_30\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_31\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_4\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_6\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[3]_i_1\ : label is "soft_lutpair10";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[8]_i_2\ : label is "soft_lutpair10";
  attribute COMPARATOR_THRESHOLD : integer;
  attribute COMPARATOR_THRESHOLD of \sect_idx_fu_140_reg[15]_i_5\ : label is 11;
begin
  E(0) <= \^e\(0);
  M_AXIS_TVALID <= \^m_axis_tvalid\;
  SR(0) <= \^sr\(0);
  ack_in <= \^ack_in\;
  ack_in_t_reg_1(0) <= \^ack_in_t_reg_1\(0);
  ap_block_pp0_stage0_11001_grp14_in <= \^ap_block_pp0_stage0_11001_grp14_in\;
  ce0 <= \^ce0\;
  \half_fu_152_reg[0]_0\ <= \^half_fu_152_reg[0]_0\;
  \sect_idx_fu_140_reg[10]\ <= \^sect_idx_fu_140_reg[10]\;
  \sect_idx_fu_140_reg[2]\ <= \^sect_idx_fu_140_reg[2]\;
  \sect_idx_fu_140_reg[3]\(0) <= \^sect_idx_fu_140_reg[3]\(0);
  \sect_idx_fu_140_reg[4]\ <= \^sect_idx_fu_140_reg[4]\;
  \sect_idx_fu_140_reg[8]\ <= \^sect_idx_fu_140_reg[8]\;
\FSM_sequential_state[0]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF70FFFF"
    )
        port map (
      I0 => \^ack_in\,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => \state__0\(0),
      I3 => M_AXIS_TREADY,
      I4 => \state__0\(1),
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F222AAAA"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => \^ack_in\,
      I3 => ap_enable_reg_pp0_iter2,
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
\ack_in_t_i_1__1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"CF4CFCFC"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter2,
      I1 => \^ack_in\,
      I2 => \state__0\(0),
      I3 => M_AXIS_TREADY,
      I4 => \state__0\(1),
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
      Q => \^ack_in\,
      R => \^sr\(0)
    );
ap_enable_reg_pp0_iter1_i_1: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0E00FFFF"
    )
        port map (
      I0 => ram_reg_bram_0_1,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => \^ack_in\,
      I3 => ram_reg_bram_0_0(0),
      I4 => ap_rst_n,
      O => ap_enable_reg_pp0_iter3
    );
ap_enable_reg_pp0_iter1_i_2: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F1"
    )
        port map (
      I0 => ram_reg_bram_0_1,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => \^ack_in\,
      O => \^ap_block_pp0_stage0_11001_grp14_in\
    );
\bit_idx_fu_144[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEFFEEFC"
    )
        port map (
      I0 => S_AXIS_TLAST_int_regslice(0),
      I1 => \^half_fu_152_reg[0]_0\,
      I2 => \bit_idx_fu_144[2]_i_4_n_0\,
      I3 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I4 => \bit_idx_fu_144[2]_i_5_n_0\,
      O => \data_p1_reg[0]_2\(0)
    );
\bit_idx_fu_144[2]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00400000"
    )
        port map (
      I0 => icmp_ln49_fu_353_p231_in(0),
      I1 => \^ce0\,
      I2 => \phase_fu_136_reg[1]\,
      I3 => \bit_idx_fu_144[2]_i_6_n_0\,
      I4 => \bit_idx_fu_144[2]_i_7_n_0\,
      O => \^e\(0)
    );
\bit_idx_fu_144[2]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF20000000"
    )
        port map (
      I0 => \^ce0\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I2 => \bit_idx_fu_144[2]_i_6_n_0\,
      I3 => \bit_idx_fu_144[2]_i_7_n_0\,
      I4 => \phase_fu_136[0]_i_3_n_0\,
      I5 => ram_reg_bram_0_0(0),
      O => \bit_idx_fu_144[2]_i_4_n_0\
    );
\bit_idx_fu_144[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0C00000008000000"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_8_n_0\,
      I1 => \^ce0\,
      I2 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I3 => \bit_idx_fu_144[2]_i_6_n_0\,
      I4 => \bit_idx_fu_144[2]_i_7_n_0\,
      I5 => \bit_idx_fu_144[2]_i_9_n_0\,
      O => \bit_idx_fu_144[2]_i_5_n_0\
    );
\bit_idx_fu_144[2]_i_6\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => \phase_fu_136_reg[0]_0\(2),
      I1 => \phase_fu_136_reg[0]_0\(1),
      I2 => \phase_fu_136_reg[0]_0\(0),
      O => \bit_idx_fu_144[2]_i_6_n_0\
    );
\bit_idx_fu_144[2]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"1000000000000000"
    )
        port map (
      I0 => \osr_idx_fu_160_reg[0]\(5),
      I1 => \osr_idx_fu_160_reg[0]\(4),
      I2 => \osr_idx_fu_160_reg[0]\(2),
      I3 => \osr_idx_fu_160_reg[0]\(1),
      I4 => \osr_idx_fu_160_reg[0]\(0),
      I5 => \osr_idx_fu_160_reg[0]\(3),
      O => \bit_idx_fu_144[2]_i_7_n_0\
    );
\bit_idx_fu_144[2]_i_8\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => Q(2),
      I1 => Q(1),
      I2 => \phase_fu_136_reg[1]\,
      O => \bit_idx_fu_144[2]_i_8_n_0\
    );
\bit_idx_fu_144[2]_i_9\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => Q(0),
      I1 => \phase_fu_136_reg[1]\,
      I2 => Q(2),
      I3 => Q(1),
      O => \bit_idx_fu_144[2]_i_9_n_0\
    );
\byte_start_fu_156[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"EEFFEEFE"
    )
        port map (
      I0 => \byte_start_fu_156_reg[0]\,
      I1 => \^half_fu_152_reg[0]_0\,
      I2 => \bit_idx_fu_144[2]_i_4_n_0\,
      I3 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I4 => \bit_idx_fu_144[2]_i_5_n_0\,
      O => \data_p1_reg[0]\
    );
\byte_start_fu_156[0]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"07000F00"
    )
        port map (
      I0 => \phase_fu_136_reg[1]\,
      I1 => \bit_idx_fu_144[2]_i_6_n_0\,
      I2 => icmp_ln49_fu_353_p231_in(0),
      I3 => \^ce0\,
      I4 => \bit_idx_fu_144[2]_i_7_n_0\,
      O => byte_start_fu_1561_out(0)
    );
\cur_byte_fu_148[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFEAEAEA"
    )
        port map (
      I0 => \cur_byte_fu_148[7]_i_4_n_0\,
      I1 => DOUTBDOUT(0),
      I2 => \cur_byte_fu_148[7]_i_5_n_0\,
      I3 => \cur_byte_fu_148[7]_i_6_n_0\,
      I4 => \cur_byte_fu_148_reg[7]\(0),
      O => ram_reg_bram_0(0)
    );
\cur_byte_fu_148[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFAEAEAE"
    )
        port map (
      I0 => \cur_byte_fu_148[7]_i_4_n_0\,
      I1 => \cur_byte_fu_148[7]_i_5_n_0\,
      I2 => DOUTBDOUT(1),
      I3 => \cur_byte_fu_148[7]_i_6_n_0\,
      I4 => \cur_byte_fu_148_reg[7]\(1),
      O => ram_reg_bram_0(1)
    );
\cur_byte_fu_148[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFF888F888F888"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_2_n_0\,
      I1 => \cur_byte_fu_148_reg[7]\(2),
      I2 => DOUTBDOUT(2),
      I3 => \cur_byte_fu_148[7]_i_5_n_0\,
      I4 => \cur_byte_fu_148[6]_i_3_n_0\,
      I5 => \cur_byte_fu_148[7]_i_4_n_0\,
      O => ram_reg_bram_0(2)
    );
\cur_byte_fu_148[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFF88F888F888F8"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_2_n_0\,
      I1 => \cur_byte_fu_148_reg[7]\(3),
      I2 => \cur_byte_fu_148[7]_i_5_n_0\,
      I3 => DOUTBDOUT(3),
      I4 => \cur_byte_fu_148[6]_i_3_n_0\,
      I5 => \cur_byte_fu_148[7]_i_4_n_0\,
      O => ram_reg_bram_0(3)
    );
\cur_byte_fu_148[4]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F888FFFFF888F888"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_2_n_0\,
      I1 => \cur_byte_fu_148_reg[7]\(4),
      I2 => DOUTBDOUT(4),
      I3 => \cur_byte_fu_148[7]_i_5_n_0\,
      I4 => \cur_byte_fu_148[6]_i_3_n_0\,
      I5 => \cur_byte_fu_148[7]_i_4_n_0\,
      O => ram_reg_bram_0(4)
    );
\cur_byte_fu_148[5]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F888"
    )
        port map (
      I0 => \cur_byte_fu_148_reg[7]\(5),
      I1 => \cur_byte_fu_148[6]_i_2_n_0\,
      I2 => \cur_byte_fu_148[7]_i_5_n_0\,
      I3 => DOUTBDOUT(5),
      O => ram_reg_bram_0(5)
    );
\cur_byte_fu_148[6]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"88F8FFFF88F888F8"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_2_n_0\,
      I1 => \cur_byte_fu_148_reg[7]\(6),
      I2 => \cur_byte_fu_148[7]_i_5_n_0\,
      I3 => DOUTBDOUT(6),
      I4 => \cur_byte_fu_148[6]_i_3_n_0\,
      I5 => \cur_byte_fu_148[7]_i_4_n_0\,
      O => ram_reg_bram_0(6)
    );
\cur_byte_fu_148[6]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"15111111"
    )
        port map (
      I0 => ram_reg_bram_0_0(0),
      I1 => \cur_byte_fu_148[7]_i_3_n_0\,
      I2 => \cur_byte_fu_148_reg[6]\(2),
      I3 => \cur_byte_fu_148_reg[6]\(1),
      I4 => \cur_byte_fu_148_reg[6]\(0),
      O => \cur_byte_fu_148[6]_i_2_n_0\
    );
\cur_byte_fu_148[6]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000200000000"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_4_n_0\,
      I1 => \cur_byte_fu_148[6]_i_3_0\(1),
      I2 => \cur_byte_fu_148[6]_i_3_0\(0),
      I3 => \cur_byte_fu_148[6]_i_3_0\(3),
      I4 => \cur_byte_fu_148[6]_i_3_0\(2),
      I5 => \cur_byte_fu_148[6]_i_5_n_0\,
      O => \cur_byte_fu_148[6]_i_3_n_0\
    );
\cur_byte_fu_148[6]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_3_0\(7),
      I1 => \cur_byte_fu_148[6]_i_3_0\(6),
      I2 => \cur_byte_fu_148[6]_i_3_0\(5),
      I3 => \cur_byte_fu_148[6]_i_3_0\(4),
      O => \cur_byte_fu_148[6]_i_4_n_0\
    );
\cur_byte_fu_148[6]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00010000"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_3_0\(12),
      I1 => \cur_byte_fu_148[6]_i_3_0\(13),
      I2 => \cur_byte_fu_148[6]_i_3_0\(14),
      I3 => \cur_byte_fu_148[6]_i_3_0\(15),
      I4 => \cur_byte_fu_148[6]_i_6_n_0\,
      O => \cur_byte_fu_148[6]_i_5_n_0\
    );
\cur_byte_fu_148[6]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0001"
    )
        port map (
      I0 => \cur_byte_fu_148[6]_i_3_0\(11),
      I1 => \cur_byte_fu_148[6]_i_3_0\(10),
      I2 => \cur_byte_fu_148[6]_i_3_0\(9),
      I3 => \cur_byte_fu_148[6]_i_3_0\(8),
      O => \cur_byte_fu_148[6]_i_6_n_0\
    );
\cur_byte_fu_148[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \cur_byte_fu_148[7]_i_3_n_0\,
      I1 => ram_reg_bram_0_0(0),
      O => \ap_CS_fsm_reg[0]\(0)
    );
\cur_byte_fu_148[7]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFAEAEAE"
    )
        port map (
      I0 => \cur_byte_fu_148[7]_i_4_n_0\,
      I1 => \cur_byte_fu_148[7]_i_5_n_0\,
      I2 => DOUTBDOUT(7),
      I3 => \cur_byte_fu_148_reg[7]\(7),
      I4 => \cur_byte_fu_148[7]_i_6_n_0\,
      O => ram_reg_bram_0(7)
    );
\cur_byte_fu_148[7]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00800000"
    )
        port map (
      I0 => byte_start_load_1_reg_985(0),
      I1 => ram_reg_bram_0_0(1),
      I2 => \cur_byte_fu_148_reg[0]\,
      I3 => \cur_byte_fu_148_reg[0]_0\,
      I4 => \^ap_block_pp0_stage0_11001_grp14_in\,
      O => \cur_byte_fu_148[7]_i_3_n_0\
    );
\cur_byte_fu_148[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000400"
    )
        port map (
      I0 => ram_reg_bram_0_0(0),
      I1 => \cur_byte_fu_148[7]_i_3_n_0\,
      I2 => \cur_byte_fu_148_reg[6]\(2),
      I3 => \cur_byte_fu_148_reg[6]\(1),
      I4 => \cur_byte_fu_148_reg[6]\(0),
      O => \cur_byte_fu_148[7]_i_4_n_0\
    );
\cur_byte_fu_148[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F100"
    )
        port map (
      I0 => \cur_byte_fu_148_reg[6]\(0),
      I1 => \cur_byte_fu_148_reg[6]\(1),
      I2 => \cur_byte_fu_148_reg[6]\(2),
      I3 => \cur_byte_fu_148[7]_i_3_n_0\,
      O => \cur_byte_fu_148[7]_i_5_n_0\
    );
\cur_byte_fu_148[7]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1511"
    )
        port map (
      I0 => ram_reg_bram_0_0(0),
      I1 => \cur_byte_fu_148[7]_i_3_n_0\,
      I2 => \cur_byte_fu_148_reg[6]\(2),
      I3 => \cur_byte_fu_148_reg[6]\(1),
      O => \cur_byte_fu_148[7]_i_6_n_0\
    );
\data_p1[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"08FB"
    )
        port map (
      I0 => \data_p2_reg_n_0_[14]\,
      I1 => \state__0\(1),
      I2 => \state__0\(0),
      I3 => \data_p2_reg[15]_0\,
      O => \data_p1[14]_i_1_n_0\
    );
\data_p1[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"D0008888"
    )
        port map (
      I0 => \state__0\(1),
      I1 => M_AXIS_TREADY,
      I2 => \^ack_in\,
      I3 => ap_enable_reg_pp0_iter2,
      I4 => \state__0\(0),
      O => load_p1
    );
\data_p1[15]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"21212121FF002121"
    )
        port map (
      I0 => \data_p1_reg[15]_i_3_n_0\,
      I1 => \data_p2_reg[15]_0\,
      I2 => half_load_reg_1004_pp0_iter1_reg(0),
      I3 => \data_p2_reg_n_0_[15]\,
      I4 => \state__0\(1),
      I5 => \state__0\(0),
      O => \data_p1[15]_i_2_n_0\
    );
\data_p1[15]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CC1D1D33FF1D1D"
    )
        port map (
      I0 => \data_p1_reg[15]_i_3_0\(7),
      I1 => \data_p1_reg[15]_0\(1),
      I2 => \data_p1_reg[15]_i_3_0\(5),
      I3 => \data_p1_reg[15]_i_3_0\(4),
      I4 => \data_p1_reg[15]_0\(0),
      I5 => \data_p1_reg[15]_i_3_0\(6),
      O => \data_p1[15]_i_4_n_0\
    );
\data_p1[15]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00CC1D1D33FF1D1D"
    )
        port map (
      I0 => \data_p1_reg[15]_i_3_0\(3),
      I1 => \data_p1_reg[15]_0\(1),
      I2 => \data_p1_reg[15]_i_3_0\(1),
      I3 => \data_p1_reg[15]_i_3_0\(0),
      I4 => \data_p1_reg[15]_0\(0),
      I5 => \data_p1_reg[15]_i_3_0\(2),
      O => \data_p1[15]_i_5_n_0\
    );
\data_p1_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => load_p1,
      D => \data_p1[14]_i_1_n_0\,
      Q => M_AXIS_TDATA(0),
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
      Q => M_AXIS_TDATA(1),
      R => '0'
    );
\data_p1_reg[15]_i_3\: unisim.vcomponents.MUXF7
     port map (
      I0 => \data_p1[15]_i_4_n_0\,
      I1 => \data_p1[15]_i_5_n_0\,
      O => \data_p1_reg[15]_i_3_n_0\,
      S => \data_p1_reg[15]_0\(2)
    );
\data_p2[14]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \data_p2_reg[15]_0\,
      O => ap_phi_mux_sample_1_phi_fu_257_p201
    );
\data_p2[15]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \^ack_in\,
      I1 => ap_enable_reg_pp0_iter2,
      O => \^ack_in_t_reg_1\(0)
    );
\data_p2[15]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"21"
    )
        port map (
      I0 => \data_p1_reg[15]_i_3_n_0\,
      I1 => \data_p2_reg[15]_0\,
      I2 => half_load_reg_1004_pp0_iter1_reg(0),
      O => data_in(15)
    );
\data_p2_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^ack_in_t_reg_1\(0),
      D => ap_phi_mux_sample_1_phi_fu_257_p201,
      Q => \data_p2_reg_n_0_[14]\,
      R => '0'
    );
\data_p2_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => \^ack_in_t_reg_1\(0),
      D => data_in(15),
      Q => \data_p2_reg_n_0_[15]\,
      R => '0'
    );
\half_fu_152[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"22002202"
    )
        port map (
      I0 => \half_fu_152[0]_i_2_n_0\,
      I1 => \^half_fu_152_reg[0]_0\,
      I2 => \bit_idx_fu_144[2]_i_4_n_0\,
      I3 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I4 => \bit_idx_fu_144[2]_i_5_n_0\,
      O => \half_fu_152_reg[0]\
    );
\half_fu_152[0]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0000CEEE"
    )
        port map (
      I0 => \phase_fu_136_reg[1]\,
      I1 => half_fu_1523_out(0),
      I2 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I3 => S_AXIS_TLAST_int_regslice(0),
      I4 => \^e\(0),
      O => \half_fu_152[0]_i_2_n_0\
    );
\half_fu_152[0]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"5554000000000000"
    )
        port map (
      I0 => \phase_fu_136_reg[1]\,
      I1 => Q(0),
      I2 => Q(1),
      I3 => Q(2),
      I4 => \^ce0\,
      I5 => \bit_idx_fu_144[2]_i_7_n_0\,
      O => half_fu_1523_out(0)
    );
\osr_idx_fu_160[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FEFEFFFFFEFEFFFC"
    )
        port map (
      I0 => S_AXIS_TLAST_int_regslice(0),
      I1 => \osr_idx_fu_160[5]_i_4_n_0\,
      I2 => \^half_fu_152_reg[0]_0\,
      I3 => \bit_idx_fu_144[2]_i_4_n_0\,
      I4 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      I5 => \bit_idx_fu_144[2]_i_5_n_0\,
      O => \data_p1_reg[0]_1\(0)
    );
\osr_idx_fu_160[5]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"44444440"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_7_n_0\,
      I1 => \^ce0\,
      I2 => Q(2),
      I3 => Q(1),
      I4 => Q(0),
      O => \phase_fu_136_reg[2]\(0)
    );
\osr_idx_fu_160[5]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"004000C0"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_6_n_0\,
      I1 => \bit_idx_fu_144[2]_i_7_n_0\,
      I2 => \^ce0\,
      I3 => icmp_ln49_fu_353_p231_in(0),
      I4 => \phase_fu_136_reg[1]\,
      O => \osr_idx_fu_160[5]_i_4_n_0\
    );
\phase_1_reg_972[2]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"888A"
    )
        port map (
      I0 => ram_reg_bram_0_0(1),
      I1 => \^ack_in\,
      I2 => ap_enable_reg_pp0_iter2,
      I3 => ram_reg_bram_0_1,
      O => p_6_in
    );
\phase_fu_136[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF08080008"
    )
        port map (
      I0 => \phase_fu_136[0]_i_2_n_0\,
      I1 => \phase_fu_136[2]_i_4_n_0\,
      I2 => ram_reg_bram_0_0(0),
      I3 => \phase_fu_136[0]_i_3_n_0\,
      I4 => \phase_fu_136[2]_i_3_n_0\,
      I5 => \phase_fu_136_reg[0]\(0),
      O => D(0)
    );
\phase_fu_136[0]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000400000000000"
    )
        port map (
      I0 => Q(0),
      I1 => \bit_idx_fu_144[2]_i_8_n_0\,
      I2 => \bit_idx_fu_144[2]_i_7_n_0\,
      I3 => \bit_idx_fu_144[2]_i_6_n_0\,
      I4 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I5 => \^ce0\,
      O => \phase_fu_136[0]_i_2_n_0\
    );
\phase_fu_136[0]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \phase_fu_136_reg[1]\,
      I1 => Q(2),
      O => \phase_fu_136[0]_i_3_n_0\
    );
\phase_fu_136[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000BF0000"
    )
        port map (
      I0 => \phase_fu_136[2]_i_3_n_0\,
      I1 => \phase_fu_136_reg[1]\,
      I2 => Q(2),
      I3 => ram_reg_bram_0_0(0),
      I4 => \phase_fu_136[2]_i_4_n_0\,
      I5 => \phase_fu_136[2]_i_5_n_0\,
      O => D(1)
    );
\phase_fu_136[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBAAAFFFFFFFF"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_5_n_0\,
      I1 => \phase_fu_136[2]_i_3_n_0\,
      I2 => \phase_fu_136_reg[1]\,
      I3 => Q(2),
      I4 => ram_reg_bram_0_0(0),
      I5 => \phase_fu_136[2]_i_4_n_0\,
      O => \half_fu_152_reg[0]_1\(0)
    );
\phase_fu_136[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00BF000000000000"
    )
        port map (
      I0 => \phase_fu_136[2]_i_3_n_0\,
      I1 => \phase_fu_136_reg[1]\,
      I2 => Q(2),
      I3 => ram_reg_bram_0_0(0),
      I4 => \phase_fu_136[2]_i_4_n_0\,
      I5 => \phase_fu_136[2]_i_5_n_0\,
      O => D(2)
    );
\phase_fu_136[2]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"DFFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \^ce0\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I2 => \phase_fu_136_reg[0]_0\(0),
      I3 => \phase_fu_136_reg[0]_0\(1),
      I4 => \phase_fu_136_reg[0]_0\(2),
      I5 => \bit_idx_fu_144[2]_i_7_n_0\,
      O => \phase_fu_136[2]_i_3_n_0\
    );
\phase_fu_136[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFD"
    )
        port map (
      I0 => \^ce0\,
      I1 => Q(0),
      I2 => Q(1),
      I3 => Q(2),
      O => \phase_fu_136[2]_i_4_n_0\
    );
\phase_fu_136[2]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F3FFFFFFF7FFFFFF"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_9_n_0\,
      I1 => \^ce0\,
      I2 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I3 => \bit_idx_fu_144[2]_i_6_n_0\,
      I4 => \bit_idx_fu_144[2]_i_7_n_0\,
      I5 => \phase_fu_136[2]_i_6_n_0\,
      O => \phase_fu_136[2]_i_5_n_0\
    );
\phase_fu_136[2]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0008"
    )
        port map (
      I0 => \phase_fu_136_reg[1]\,
      I1 => Q(1),
      I2 => Q(2),
      I3 => Q(0),
      O => \phase_fu_136[2]_i_6_n_0\
    );
ram_reg_bram_0_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"AB00"
    )
        port map (
      I0 => \^ack_in\,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => ram_reg_bram_0_1,
      I3 => ram_reg_bram_0_2,
      O => ack_in_t_reg_0(0)
    );
ram_reg_bram_0_i_2: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80808088"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter0,
      I1 => ram_reg_bram_0_0(1),
      I2 => \^ack_in\,
      I3 => ap_enable_reg_pp0_iter2,
      I4 => ram_reg_bram_0_1,
      O => \^ce0\
    );
\sect_idx_fu_140[10]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFFFFFFFFFF"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(4),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(2),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(3),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(5),
      O => \^sect_idx_fu_140_reg[4]\
    );
\sect_idx_fu_140[11]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(8),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(6),
      I2 => \^sect_idx_fu_140_reg[4]\,
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(7),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(9),
      O => \^sect_idx_fu_140_reg[8]\
    );
\sect_idx_fu_140[15]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"0F000E0E"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_4_n_0\,
      I1 => \bit_idx_fu_144[2]_i_5_n_0\,
      I2 => \^half_fu_152_reg[0]_0\,
      I3 => S_AXIS_TLAST_int_regslice(0),
      I4 => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      O => \data_p1_reg[0]_0\(0)
    );
\sect_idx_fu_140[15]_i_10\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"38EF000020080000"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(10),
      I1 => \^sect_idx_fu_140_reg[8]\,
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(10),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(11),
      I4 => \sect_idx_fu_140[15]_i_27_n_0\,
      I5 => \sect_idx_fu_140[15]_i_16_0\(11),
      O => \sect_idx_fu_140[15]_i_10_n_0\
    );
\sect_idx_fu_140[15]_i_11\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"3EB3000008200000"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(8),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(9),
      I2 => \sect_idx_fu_140[15]_i_28_n_0\,
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(8),
      I4 => \sect_idx_fu_140[15]_i_27_n_0\,
      I5 => \sect_idx_fu_140[15]_i_16_0\(9),
      O => \sect_idx_fu_140[15]_i_11_n_0\
    );
\sect_idx_fu_140[15]_i_12\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00C0C88080C800C0"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(6),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      I2 => \sect_idx_fu_140[15]_i_16_0\(7),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(7),
      I4 => \^sect_idx_fu_140_reg[4]\,
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(6),
      O => \sect_idx_fu_140[15]_i_12_n_0\
    );
\sect_idx_fu_140[15]_i_13\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00C0C88080C800C0"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(4),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      I2 => \sect_idx_fu_140[15]_i_16_0\(5),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(5),
      I4 => \^sect_idx_fu_140_reg[2]\,
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(4),
      O => \sect_idx_fu_140[15]_i_13_n_0\
    );
\sect_idx_fu_140[15]_i_14\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B203032B032B032B"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_29_n_0\,
      I1 => \sect_idx_fu_140[15]_i_30_n_0\,
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(3),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(2),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      O => \sect_idx_fu_140[15]_i_14_n_0\
    );
\sect_idx_fu_140[15]_i_15\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F88000F0"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_27_n_0\,
      I1 => \sect_idx_fu_140[15]_i_16_0\(0),
      I2 => \sect_idx_fu_140[15]_i_31_n_0\,
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      O => \sect_idx_fu_140[15]_i_15_n_0\
    );
\sect_idx_fu_140[15]_i_16\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"009A9A0020454520"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(14),
      I1 => \^sect_idx_fu_140_reg[10]\,
      I2 => \sect_idx_fu_140[15]_i_25_n_0\,
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(15),
      I4 => \sect_idx_fu_140[15]_i_26_n_0\,
      I5 => \sect_idx_fu_140[15]_i_24_n_0\,
      O => \sect_idx_fu_140[15]_i_16_n_0\
    );
\sect_idx_fu_140[15]_i_17\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8224181841181818"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(13),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(12),
      I2 => \^sect_idx_fu_140_reg[10]\,
      I3 => \sect_idx_fu_140[15]_i_16_0\(12),
      I4 => \sect_idx_fu_140[15]_i_27_n_0\,
      I5 => \sect_idx_fu_140[15]_i_16_0\(13),
      O => \sect_idx_fu_140[15]_i_17_n_0\
    );
\sect_idx_fu_140[15]_i_18\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9042094224424242"
    )
        port map (
      I0 => \^sect_idx_fu_140_reg[8]\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(10),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(11),
      I3 => \sect_idx_fu_140[15]_i_27_n_0\,
      I4 => \sect_idx_fu_140[15]_i_16_0\(11),
      I5 => \sect_idx_fu_140[15]_i_16_0\(10),
      O => \sect_idx_fu_140[15]_i_18_n_0\
    );
\sect_idx_fu_140[15]_i_19\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8224412418242424"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(9),
      I1 => \sect_idx_fu_140[15]_i_28_n_0\,
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(8),
      I3 => \sect_idx_fu_140[15]_i_27_n_0\,
      I4 => \sect_idx_fu_140[15]_i_16_0\(9),
      I5 => \sect_idx_fu_140[15]_i_16_0\(8),
      O => \sect_idx_fu_140[15]_i_19_n_0\
    );
\sect_idx_fu_140[15]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4000"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_4_n_0\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      I2 => \phase_fu_136_reg[1]\,
      I3 => \sect_idx_fu_140[15]_i_6_n_0\,
      O => \^half_fu_152_reg[0]_0\
    );
\sect_idx_fu_140[15]_i_20\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"9242022204249444"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(6),
      I1 => \^sect_idx_fu_140_reg[4]\,
      I2 => \sect_idx_fu_140[15]_i_27_n_0\,
      I3 => \sect_idx_fu_140[15]_i_16_0\(6),
      I4 => \sect_idx_fu_140[15]_i_16_0\(7),
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(7),
      O => \sect_idx_fu_140[15]_i_20_n_0\
    );
\sect_idx_fu_140[15]_i_21\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8250058200788700"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_27_n_0\,
      I1 => \sect_idx_fu_140[15]_i_16_0\(5),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(5),
      I3 => \^sect_idx_fu_140_reg[2]\,
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(4),
      I5 => \sect_idx_fu_140[15]_i_16_0\(4),
      O => \sect_idx_fu_140[15]_i_21_n_0\
    );
\sect_idx_fu_140[15]_i_22\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"2A80802A802A802A"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_32_n_0\,
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      I2 => \sect_idx_fu_140[15]_i_16_0\(2),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(2),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      O => \sect_idx_fu_140[15]_i_22_n_0\
    );
\sect_idx_fu_140[15]_i_23\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"09606060"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_31_n_0\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      I3 => \sect_idx_fu_140[15]_i_27_n_0\,
      I4 => \sect_idx_fu_140[15]_i_16_0\(0),
      O => \sect_idx_fu_140[15]_i_23_n_0\
    );
\sect_idx_fu_140[15]_i_24\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(14),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      O => \sect_idx_fu_140[15]_i_24_n_0\
    );
\sect_idx_fu_140[15]_i_25\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(12),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(13),
      O => \sect_idx_fu_140[15]_i_25_n_0\
    );
\sect_idx_fu_140[15]_i_26\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(15),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      O => \sect_idx_fu_140[15]_i_26_n_0\
    );
\sect_idx_fu_140[15]_i_27\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \phase_fu_136_reg[0]_0\(2),
      I1 => \phase_fu_136_reg[0]_0\(1),
      I2 => \phase_fu_136_reg[0]_0\(0),
      I3 => \bit_idx_fu_144[2]_i_7_n_0\,
      I4 => Q(2),
      I5 => \phase_fu_136_reg[1]\,
      O => \sect_idx_fu_140[15]_i_27_n_0\
    );
\sect_idx_fu_140[15]_i_28\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FFFFFF"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(6),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(4),
      I2 => \^sect_idx_fu_140_reg[2]\,
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(5),
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(7),
      O => \sect_idx_fu_140[15]_i_28_n_0\
    );
\sect_idx_fu_140[15]_i_29\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(2),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      O => \sect_idx_fu_140[15]_i_29_n_0\
    );
\sect_idx_fu_140[15]_i_30\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"4C004000"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(3),
      I1 => \sect_idx_fu_140[15]_i_6_n_0\,
      I2 => Q(2),
      I3 => \phase_fu_136_reg[1]\,
      I4 => Q(1),
      O => \sect_idx_fu_140[15]_i_30_n_0\
    );
\sect_idx_fu_140[15]_i_31\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"8C800000"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(1),
      I1 => \phase_fu_136_reg[1]\,
      I2 => Q(2),
      I3 => Q(1),
      I4 => \sect_idx_fu_140[15]_i_6_n_0\,
      O => \sect_idx_fu_140[15]_i_31_n_0\
    );
\sect_idx_fu_140[15]_i_32\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AA6AAAAA5A6AAAAA"
    )
        port map (
      I0 => \^sect_idx_fu_140_reg[3]\(0),
      I1 => Q(1),
      I2 => \phase_fu_136_reg[1]\,
      I3 => Q(2),
      I4 => \sect_idx_fu_140[15]_i_6_n_0\,
      I5 => \sect_idx_fu_140[15]_i_16_0\(3),
      O => \sect_idx_fu_140[15]_i_32_n_0\
    );
\sect_idx_fu_140[15]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"01FF"
    )
        port map (
      I0 => Q(0),
      I1 => Q(1),
      I2 => Q(2),
      I3 => \^ce0\,
      O => \sect_idx_fu_140[15]_i_4_n_0\
    );
\sect_idx_fu_140[15]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \bit_idx_fu_144[2]_i_7_n_0\,
      I1 => \phase_fu_136_reg[0]_0\(0),
      I2 => \phase_fu_136_reg[0]_0\(1),
      I3 => \phase_fu_136_reg[0]_0\(2),
      O => \sect_idx_fu_140[15]_i_6_n_0\
    );
\sect_idx_fu_140[15]_i_7\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"F7"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(10),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(11),
      I2 => \^sect_idx_fu_140_reg[8]\,
      O => \^sect_idx_fu_140_reg[10]\
    );
\sect_idx_fu_140[15]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"080020222C22FBFF"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_24_n_0\,
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(14),
      I2 => \^sect_idx_fu_140_reg[10]\,
      I3 => \sect_idx_fu_140[15]_i_25_n_0\,
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(15),
      I5 => \sect_idx_fu_140[15]_i_26_n_0\,
      O => \sect_idx_fu_140[15]_i_8_n_0\
    );
\sect_idx_fu_140[15]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00C88000C080C8C0"
    )
        port map (
      I0 => \sect_idx_fu_140[15]_i_16_0\(12),
      I1 => \sect_idx_fu_140[15]_i_27_n_0\,
      I2 => \sect_idx_fu_140[15]_i_16_0\(13),
      I3 => \^sect_idx_fu_140_reg[10]\,
      I4 => \sect_idx_fu_140_reg[15]_i_5_0\(12),
      I5 => \sect_idx_fu_140_reg[15]_i_5_0\(13),
      O => \sect_idx_fu_140[15]_i_9_n_0\
    );
\sect_idx_fu_140[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(3),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(2),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      O => \^sect_idx_fu_140_reg[3]\(0)
    );
\sect_idx_fu_140[8]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"7FFF"
    )
        port map (
      I0 => \sect_idx_fu_140_reg[15]_i_5_0\(2),
      I1 => \sect_idx_fu_140_reg[15]_i_5_0\(3),
      I2 => \sect_idx_fu_140_reg[15]_i_5_0\(1),
      I3 => \sect_idx_fu_140_reg[15]_i_5_0\(0),
      O => \^sect_idx_fu_140_reg[2]\
    );
\sect_idx_fu_140_reg[15]_i_5\: unisim.vcomponents.CARRY8
     port map (
      CI => '0',
      CI_TOP => '0',
      CO(7) => \sect_idx_fu_140_reg[15]_i_5_n_0\,
      CO(6) => \sect_idx_fu_140_reg[15]_i_5_n_1\,
      CO(5) => \sect_idx_fu_140_reg[15]_i_5_n_2\,
      CO(4) => \sect_idx_fu_140_reg[15]_i_5_n_3\,
      CO(3) => \sect_idx_fu_140_reg[15]_i_5_n_4\,
      CO(2) => \sect_idx_fu_140_reg[15]_i_5_n_5\,
      CO(1) => \sect_idx_fu_140_reg[15]_i_5_n_6\,
      CO(0) => \sect_idx_fu_140_reg[15]_i_5_n_7\,
      DI(7) => \sect_idx_fu_140[15]_i_8_n_0\,
      DI(6) => \sect_idx_fu_140[15]_i_9_n_0\,
      DI(5) => \sect_idx_fu_140[15]_i_10_n_0\,
      DI(4) => \sect_idx_fu_140[15]_i_11_n_0\,
      DI(3) => \sect_idx_fu_140[15]_i_12_n_0\,
      DI(2) => \sect_idx_fu_140[15]_i_13_n_0\,
      DI(1) => \sect_idx_fu_140[15]_i_14_n_0\,
      DI(0) => \sect_idx_fu_140[15]_i_15_n_0\,
      O(7 downto 0) => \NLW_sect_idx_fu_140_reg[15]_i_5_O_UNCONNECTED\(7 downto 0),
      S(7) => \sect_idx_fu_140[15]_i_16_n_0\,
      S(6) => \sect_idx_fu_140[15]_i_17_n_0\,
      S(5) => \sect_idx_fu_140[15]_i_18_n_0\,
      S(4) => \sect_idx_fu_140[15]_i_19_n_0\,
      S(3) => \sect_idx_fu_140[15]_i_20_n_0\,
      S(2) => \sect_idx_fu_140[15]_i_21_n_0\,
      S(1) => \sect_idx_fu_140[15]_i_22_n_0\,
      S(0) => \sect_idx_fu_140[15]_i_23_n_0\
    );
\state[0]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F222AAAA"
    )
        port map (
      I0 => \^m_axis_tvalid\,
      I1 => M_AXIS_TREADY,
      I2 => \^ack_in\,
      I3 => ap_enable_reg_pp0_iter2,
      I4 => state(1),
      O => \state[0]_i_1__0_n_0\
    );
\state[1]_i_1__0\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FF70FFFF"
    )
        port map (
      I0 => \^ack_in\,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => state(1),
      I3 => M_AXIS_TREADY,
      I4 => \^m_axis_tvalid\,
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
entity \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized5\ is
  port (
    M_AXIS_TSTRB : out STD_LOGIC_VECTOR ( 0 to 0 );
    SR : in STD_LOGIC_VECTOR ( 0 to 0 );
    ap_clk : in STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    ack_in : in STD_LOGIC;
    ap_enable_reg_pp0_iter2 : in STD_LOGIC;
    \data_p1_reg[1]_0\ : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized5\ : entity is "manchester_mod_0_regslice_both";
end \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized5\;

architecture STRUCTURE of \design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized5\ is
  signal \^m_axis_tstrb\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \ack_in_t_i_1__2_n_0\ : STD_LOGIC;
  signal ack_in_t_reg_n_0 : STD_LOGIC;
  signal \data_p1[1]_i_1_n_0\ : STD_LOGIC;
  signal data_p2 : STD_LOGIC_VECTOR ( 1 to 1 );
  signal \data_p2[1]_i_1_n_0\ : STD_LOGIC;
  signal \next_st__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  signal \state__0\ : STD_LOGIC_VECTOR ( 1 downto 0 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[0]\ : label is "zero:01,two:10,one:11,iSTATE:00";
  attribute FSM_ENCODED_STATES of \FSM_sequential_state_reg[1]\ : label is "zero:01,two:10,one:11,iSTATE:00";
begin
  M_AXIS_TSTRB(0) <= \^m_axis_tstrb\(0);
\FSM_sequential_state[0]_i_1__2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFF5DDD"
    )
        port map (
      I0 => \state__0\(1),
      I1 => \state__0\(0),
      I2 => ap_enable_reg_pp0_iter2,
      I3 => ack_in,
      I4 => M_AXIS_TREADY,
      O => \next_st__0\(0)
    );
\FSM_sequential_state[1]_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D5D5FFFFC0000000"
    )
        port map (
      I0 => M_AXIS_TREADY,
      I1 => ack_in,
      I2 => ap_enable_reg_pp0_iter2,
      I3 => ack_in_t_reg_n_0,
      I4 => \state__0\(0),
      I5 => \state__0\(1),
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
\ack_in_t_i_1__2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FF7FFFFF0F00F0F0"
    )
        port map (
      I0 => ap_enable_reg_pp0_iter2,
      I1 => ack_in,
      I2 => \state__0\(0),
      I3 => M_AXIS_TREADY,
      I4 => \state__0\(1),
      I5 => ack_in_t_reg_n_0,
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
\data_p1[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFBFBFF3008080"
    )
        port map (
      I0 => data_p2(1),
      I1 => \state__0\(1),
      I2 => M_AXIS_TREADY,
      I3 => \data_p1_reg[1]_0\(0),
      I4 => \state__0\(0),
      I5 => \^m_axis_tstrb\(0),
      O => \data_p1[1]_i_1_n_0\
    );
\data_p1_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p1[1]_i_1_n_0\,
      Q => \^m_axis_tstrb\(0),
      R => '0'
    );
\data_p2[1]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF80"
    )
        port map (
      I0 => ack_in,
      I1 => ap_enable_reg_pp0_iter2,
      I2 => ack_in_t_reg_n_0,
      I3 => data_p2(1),
      O => \data_p2[1]_i_1_n_0\
    );
\data_p2_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => \data_p2[1]_i_1_n_0\,
      Q => data_p2(1),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_mod_0_0_0_manchester_mod_0 is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    S_AXIS_TREADY : out STD_LOGIC;
    S_AXIS_TKEEP : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TSTRB : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M_AXIS_TVALID : out STD_LOGIC;
    M_AXIS_TREADY : in STD_LOGIC;
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXIS_TSTRB : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of design_1_manchester_mod_0_0_0_manchester_mod_0 : entity is "manchester_mod_0";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_manchester_mod_0_0_0_manchester_mod_0 : entity is "yes";
end design_1_manchester_mod_0_0_0_manchester_mod_0;

architecture STRUCTURE of design_1_manchester_mod_0_0_0_manchester_mod_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal \^m_axis_tstrb\ : STD_LOGIC_VECTOR ( 0 to 0 );
  signal S_AXIS_TDATA_int_regslice : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal S_AXIS_TLAST_int_regslice : STD_LOGIC_VECTOR ( 0 to 0 );
  signal S_AXIS_TVALID_int_regslice : STD_LOGIC;
  signal ack_in : STD_LOGIC;
  signal ap_CS_fsm_pp0_stage0 : STD_LOGIC;
  signal ap_CS_fsm_state1 : STD_LOGIC;
  signal ap_block_pp0_stage0_11001_grp14_in : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter0_i_1_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter1_reg_n_0 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter2 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3 : STD_LOGIC;
  signal ap_enable_reg_pp0_iter3_reg_n_0 : STD_LOGIC;
  signal ap_phi_reg_pp0_iter1_sample_1_reg_252143_out : STD_LOGIC;
  signal ap_sig_allocacmp_fill_idx_3 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal bit_idx_3_reg_976 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal bit_idx_3_reg_976_pp0_iter1_reg : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal bit_idx_5_fu_445_p2 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal bit_idx_fu_144 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \bit_idx_fu_144_reg_n_0_[0]\ : STD_LOGIC;
  signal \bit_idx_fu_144_reg_n_0_[1]\ : STD_LOGIC;
  signal \bit_idx_fu_144_reg_n_0_[2]\ : STD_LOGIC;
  signal byte_start_fu_1561_out : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \byte_start_fu_156_reg_n_0_[0]\ : STD_LOGIC;
  signal byte_start_load_1_reg_985 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal ce0 : STD_LOGIC;
  signal cur_byte_3_fu_389_p3 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal cur_byte_3_reg_989 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \cur_byte_3_reg_989[7]_i_2_n_0\ : STD_LOGIC;
  signal \cur_byte_3_reg_989[7]_i_3_n_0\ : STD_LOGIC;
  signal \cur_byte_3_reg_989[7]_i_4_n_0\ : STD_LOGIC;
  signal \cur_byte_3_reg_989[7]_i_5_n_0\ : STD_LOGIC;
  signal \cur_byte_fu_148_reg_n_0_[0]\ : STD_LOGIC;
  signal data1 : STD_LOGIC;
  signal data2 : STD_LOGIC;
  signal data3 : STD_LOGIC;
  signal data4 : STD_LOGIC;
  signal data5 : STD_LOGIC;
  signal data6 : STD_LOGIC;
  signal data7 : STD_LOGIC;
  signal fill_idx_2_fu_687_p2 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal fill_idx_fu_132_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \fill_idx_fu_132_reg[15]_i_1_n_2\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[15]_i_1_n_3\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[15]_i_1_n_4\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[15]_i_1_n_5\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[15]_i_1_n_6\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[15]_i_1_n_7\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_4\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_5\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_6\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg[8]_i_1_n_7\ : STD_LOGIC;
  signal \fill_idx_fu_132_reg__0\ : STD_LOGIC_VECTOR ( 15 downto 11 );
  signal frame_len_fu_128 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \frame_len_fu_128_reg_n_0_[0]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[10]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[11]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[12]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[13]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[14]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[15]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[1]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[2]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[3]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[4]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[5]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[6]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[7]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[8]\ : STD_LOGIC;
  signal \frame_len_fu_128_reg_n_0_[9]\ : STD_LOGIC;
  signal \half_fu_152_reg_n_0_[0]\ : STD_LOGIC;
  signal half_load_reg_1004 : STD_LOGIC_VECTOR ( 0 to 0 );
  signal half_load_reg_1004_pp0_iter1_reg : STD_LOGIC_VECTOR ( 0 to 0 );
  signal icmp_ln49_fu_353_p231_in : STD_LOGIC_VECTOR ( 0 to 0 );
  signal \icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0]\ : STD_LOGIC;
  signal \icmp_ln49_reg_981_reg_n_0_[0]\ : STD_LOGIC;
  signal load_p2 : STD_LOGIC;
  signal osr_idx_5_fu_408_p2 : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal osr_idx_fu_160_reg : STD_LOGIC_VECTOR ( 5 downto 0 );
  signal \p_1_in__0\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal p_5_out : STD_LOGIC_VECTOR ( 0 to 0 );
  signal p_6_in : STD_LOGIC;
  signal phase_1_reg_972 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal phase_fu_136 : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal \phase_fu_136_reg_n_0_[0]\ : STD_LOGIC;
  signal \phase_fu_136_reg_n_0_[1]\ : STD_LOGIC;
  signal \phase_fu_136_reg_n_0_[2]\ : STD_LOGIC;
  signal pkt_buf_U_n_9 : STD_LOGIC;
  signal q0 : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal regslice_both_M_AXIS_V_data_V_U_n_11 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_12 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_13 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_15 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_2 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_3 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_30 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_31 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_32 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_33 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_34 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_35 : STD_LOGIC;
  signal regslice_both_M_AXIS_V_data_V_U_n_5 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_data_V_U_n_19 : STD_LOGIC;
  signal regslice_both_S_AXIS_V_last_V_U_n_2 : STD_LOGIC;
  signal reset : STD_LOGIC;
  signal sect_idx_2_fu_474_p2 : STD_LOGIC_VECTOR ( 12 to 12 );
  signal \sect_idx_fu_140[0]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[10]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[11]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[13]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[14]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[15]_i_3_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[1]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[2]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[4]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[5]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[6]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[7]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[8]_i_1_n_0\ : STD_LOGIC;
  signal \sect_idx_fu_140[9]_i_1_n_0\ : STD_LOGIC;
  signal sect_idx_fu_140_reg : STD_LOGIC_VECTOR ( 10 downto 0 );
  signal \sect_idx_fu_140_reg__0\ : STD_LOGIC_VECTOR ( 15 downto 11 );
  signal sect_idx_load_2_reg_994 : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal we1 : STD_LOGIC;
  signal \NLW_fill_idx_fu_132_reg[15]_i_1_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 downto 6 );
  signal \NLW_fill_idx_fu_132_reg[15]_i_1_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 7 to 7 );
  attribute FSM_ENCODING : string;
  attribute FSM_ENCODING of \ap_CS_fsm_reg[0]\ : label is "none";
  attribute FSM_ENCODING of \ap_CS_fsm_reg[1]\ : label is "none";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \bit_idx_fu_144[1]_i_1\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \bit_idx_fu_144[2]_i_3\ : label is "soft_lutpair29";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[0]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[1]_i_1\ : label is "soft_lutpair24";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[2]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[3]_i_1\ : label is "soft_lutpair25";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[4]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[5]_i_1\ : label is "soft_lutpair26";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[6]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[7]_i_1\ : label is "soft_lutpair27";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[7]_i_4\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \cur_byte_3_reg_989[7]_i_5\ : label is "soft_lutpair22";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \fill_idx_fu_132_reg[15]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \fill_idx_fu_132_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of \osr_idx_fu_160[1]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \osr_idx_fu_160[2]_i_1\ : label is "soft_lutpair28";
  attribute SOFT_HLUTNM of \osr_idx_fu_160[3]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \osr_idx_fu_160[4]_i_1\ : label is "soft_lutpair21";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[11]_i_1\ : label is "soft_lutpair22";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[12]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[13]_i_1\ : label is "soft_lutpair23";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[14]_i_1\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[15]_i_3\ : label is "soft_lutpair17";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[1]_i_1\ : label is "soft_lutpair18";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[2]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[4]_i_1\ : label is "soft_lutpair20";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[6]_i_1\ : label is "soft_lutpair19";
  attribute SOFT_HLUTNM of \sect_idx_fu_140[7]_i_1\ : label is "soft_lutpair19";
begin
  M_AXIS_TDATA(15 downto 14) <= \^m_axis_tdata\(15 downto 14);
  M_AXIS_TDATA(13) <= \<const0>\;
  M_AXIS_TDATA(12) <= \<const0>\;
  M_AXIS_TDATA(11) <= \<const0>\;
  M_AXIS_TDATA(10) <= \<const0>\;
  M_AXIS_TDATA(9) <= \<const0>\;
  M_AXIS_TDATA(8) <= \<const0>\;
  M_AXIS_TDATA(7) <= \<const0>\;
  M_AXIS_TDATA(6) <= \<const0>\;
  M_AXIS_TDATA(5) <= \<const0>\;
  M_AXIS_TDATA(4) <= \<const0>\;
  M_AXIS_TDATA(3) <= \<const0>\;
  M_AXIS_TDATA(2) <= \<const0>\;
  M_AXIS_TDATA(1) <= \<const0>\;
  M_AXIS_TDATA(0) <= \<const0>\;
  M_AXIS_TKEEP(1) <= \^m_axis_tstrb\(0);
  M_AXIS_TKEEP(0) <= \^m_axis_tstrb\(0);
  M_AXIS_TLAST(0) <= \<const0>\;
  M_AXIS_TSTRB(1) <= \^m_axis_tstrb\(0);
  M_AXIS_TSTRB(0) <= \^m_axis_tstrb\(0);
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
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
      S => reset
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
      R => reset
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
      R => reset
    );
ap_enable_reg_pp0_iter1_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => ap_block_pp0_stage0_11001_grp14_in,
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
      CE => ap_block_pp0_stage0_11001_grp14_in,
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
      CE => ap_block_pp0_stage0_11001_grp14_in,
      D => ap_enable_reg_pp0_iter2,
      Q => ap_enable_reg_pp0_iter3_reg_n_0,
      R => ap_enable_reg_pp0_iter3
    );
\bit_idx_3_reg_976_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => bit_idx_3_reg_976(0),
      Q => bit_idx_3_reg_976_pp0_iter1_reg(0),
      R => '0'
    );
\bit_idx_3_reg_976_pp0_iter1_reg_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => bit_idx_3_reg_976(1),
      Q => bit_idx_3_reg_976_pp0_iter1_reg(1),
      R => '0'
    );
\bit_idx_3_reg_976_pp0_iter1_reg_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => bit_idx_3_reg_976(2),
      Q => bit_idx_3_reg_976_pp0_iter1_reg(2),
      R => '0'
    );
\bit_idx_3_reg_976_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \bit_idx_fu_144_reg_n_0_[0]\,
      Q => bit_idx_3_reg_976(0),
      R => '0'
    );
\bit_idx_3_reg_976_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \bit_idx_fu_144_reg_n_0_[1]\,
      Q => bit_idx_3_reg_976(1),
      R => '0'
    );
\bit_idx_3_reg_976_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \bit_idx_fu_144_reg_n_0_[2]\,
      Q => bit_idx_3_reg_976(2),
      R => '0'
    );
\bit_idx_fu_144[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \bit_idx_fu_144_reg_n_0_[0]\,
      O => bit_idx_5_fu_445_p2(0)
    );
\bit_idx_fu_144[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \bit_idx_fu_144_reg_n_0_[0]\,
      I1 => \bit_idx_fu_144_reg_n_0_[1]\,
      O => bit_idx_5_fu_445_p2(1)
    );
\bit_idx_fu_144[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \bit_idx_fu_144_reg_n_0_[2]\,
      I1 => \bit_idx_fu_144_reg_n_0_[1]\,
      I2 => \bit_idx_fu_144_reg_n_0_[0]\,
      O => bit_idx_5_fu_445_p2(2)
    );
\bit_idx_fu_144_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => bit_idx_fu_144(0),
      D => bit_idx_5_fu_445_p2(0),
      Q => \bit_idx_fu_144_reg_n_0_[0]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_13
    );
\bit_idx_fu_144_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => bit_idx_fu_144(0),
      D => bit_idx_5_fu_445_p2(1),
      Q => \bit_idx_fu_144_reg_n_0_[1]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_13
    );
\bit_idx_fu_144_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => bit_idx_fu_144(0),
      D => bit_idx_5_fu_445_p2(2),
      Q => \bit_idx_fu_144_reg_n_0_[2]\,
      R => regslice_both_M_AXIS_V_data_V_U_n_13
    );
\byte_start_fu_156_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_M_AXIS_V_data_V_U_n_5,
      Q => \byte_start_fu_156_reg_n_0_[0]\,
      R => '0'
    );
\byte_start_load_1_reg_985_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \byte_start_fu_156_reg_n_0_[0]\,
      Q => byte_start_load_1_reg_985(0),
      R => '0'
    );
\cur_byte_3_reg_989[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[0]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[8]\,
      O => cur_byte_3_fu_389_p3(0)
    );
\cur_byte_3_reg_989[1]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[1]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[9]\,
      O => cur_byte_3_fu_389_p3(1)
    );
\cur_byte_3_reg_989[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[2]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[10]\,
      O => cur_byte_3_fu_389_p3(2)
    );
\cur_byte_3_reg_989[3]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[3]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[11]\,
      O => cur_byte_3_fu_389_p3(3)
    );
\cur_byte_3_reg_989[4]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[4]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[12]\,
      O => cur_byte_3_fu_389_p3(4)
    );
\cur_byte_3_reg_989[5]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[5]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[13]\,
      O => cur_byte_3_fu_389_p3(5)
    );
\cur_byte_3_reg_989[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[6]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[14]\,
      O => cur_byte_3_fu_389_p3(6)
    );
\cur_byte_3_reg_989[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"B8"
    )
        port map (
      I0 => \frame_len_fu_128_reg_n_0_[7]\,
      I1 => \cur_byte_3_reg_989[7]_i_2_n_0\,
      I2 => \frame_len_fu_128_reg_n_0_[15]\,
      O => cur_byte_3_fu_389_p3(7)
    );
\cur_byte_3_reg_989[7]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFFFE"
    )
        port map (
      I0 => \cur_byte_3_reg_989[7]_i_3_n_0\,
      I1 => \sect_idx_fu_140_reg__0\(15),
      I2 => \sect_idx_fu_140_reg__0\(12),
      I3 => sect_idx_fu_140_reg(9),
      I4 => sect_idx_fu_140_reg(6),
      I5 => \cur_byte_3_reg_989[7]_i_4_n_0\,
      O => \cur_byte_3_reg_989[7]_i_2_n_0\
    );
\cur_byte_3_reg_989[7]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(14),
      I1 => sect_idx_fu_140_reg(7),
      I2 => sect_idx_fu_140_reg(8),
      I3 => sect_idx_fu_140_reg(2),
      O => \cur_byte_3_reg_989[7]_i_3_n_0\
    );
\cur_byte_3_reg_989[7]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFFFFE"
    )
        port map (
      I0 => sect_idx_fu_140_reg(0),
      I1 => sect_idx_fu_140_reg(1),
      I2 => sect_idx_fu_140_reg(4),
      I3 => sect_idx_fu_140_reg(5),
      I4 => \cur_byte_3_reg_989[7]_i_5_n_0\,
      O => \cur_byte_3_reg_989[7]_i_4_n_0\
    );
\cur_byte_3_reg_989[7]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(13),
      I1 => \sect_idx_fu_140_reg__0\(11),
      I2 => sect_idx_fu_140_reg(10),
      I3 => sect_idx_fu_140_reg(3),
      O => \cur_byte_3_reg_989[7]_i_5_n_0\
    );
\cur_byte_3_reg_989_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(0),
      Q => cur_byte_3_reg_989(0),
      R => '0'
    );
\cur_byte_3_reg_989_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(1),
      Q => cur_byte_3_reg_989(1),
      R => '0'
    );
\cur_byte_3_reg_989_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(2),
      Q => cur_byte_3_reg_989(2),
      R => '0'
    );
\cur_byte_3_reg_989_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(3),
      Q => cur_byte_3_reg_989(3),
      R => '0'
    );
\cur_byte_3_reg_989_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(4),
      Q => cur_byte_3_reg_989(4),
      R => '0'
    );
\cur_byte_3_reg_989_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(5),
      Q => cur_byte_3_reg_989(5),
      R => '0'
    );
\cur_byte_3_reg_989_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(6),
      Q => cur_byte_3_reg_989(6),
      R => '0'
    );
\cur_byte_3_reg_989_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => cur_byte_3_fu_389_p3(7),
      Q => cur_byte_3_reg_989(7),
      R => '0'
    );
\cur_byte_fu_148_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(0),
      Q => \cur_byte_fu_148_reg_n_0_[0]\,
      R => '0'
    );
\cur_byte_fu_148_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(1),
      Q => data1,
      R => '0'
    );
\cur_byte_fu_148_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(2),
      Q => data2,
      R => '0'
    );
\cur_byte_fu_148_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(3),
      Q => data3,
      R => '0'
    );
\cur_byte_fu_148_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(4),
      Q => data4,
      R => '0'
    );
\cur_byte_fu_148_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(5),
      Q => data5,
      R => '0'
    );
\cur_byte_fu_148_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(6),
      Q => data6,
      R => '0'
    );
\cur_byte_fu_148_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_35,
      D => \p_1_in__0\(7),
      Q => data7,
      R => '0'
    );
\fill_idx_fu_132[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => fill_idx_fu_132_reg(0),
      O => fill_idx_2_fu_687_p2(0)
    );
\fill_idx_fu_132_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(0),
      Q => fill_idx_fu_132_reg(0),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(10),
      Q => fill_idx_fu_132_reg(10),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(11),
      Q => \fill_idx_fu_132_reg__0\(11),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(12),
      Q => \fill_idx_fu_132_reg__0\(12),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(13),
      Q => \fill_idx_fu_132_reg__0\(13),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(14),
      Q => \fill_idx_fu_132_reg__0\(14),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(15),
      Q => \fill_idx_fu_132_reg__0\(15),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[15]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => \fill_idx_fu_132_reg[8]_i_1_n_0\,
      CI_TOP => '0',
      CO(7 downto 6) => \NLW_fill_idx_fu_132_reg[15]_i_1_CO_UNCONNECTED\(7 downto 6),
      CO(5) => \fill_idx_fu_132_reg[15]_i_1_n_2\,
      CO(4) => \fill_idx_fu_132_reg[15]_i_1_n_3\,
      CO(3) => \fill_idx_fu_132_reg[15]_i_1_n_4\,
      CO(2) => \fill_idx_fu_132_reg[15]_i_1_n_5\,
      CO(1) => \fill_idx_fu_132_reg[15]_i_1_n_6\,
      CO(0) => \fill_idx_fu_132_reg[15]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7) => \NLW_fill_idx_fu_132_reg[15]_i_1_O_UNCONNECTED\(7),
      O(6 downto 0) => fill_idx_2_fu_687_p2(15 downto 9),
      S(7) => '0',
      S(6 downto 2) => \fill_idx_fu_132_reg__0\(15 downto 11),
      S(1 downto 0) => fill_idx_fu_132_reg(10 downto 9)
    );
\fill_idx_fu_132_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(1),
      Q => fill_idx_fu_132_reg(1),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(2),
      Q => fill_idx_fu_132_reg(2),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(3),
      Q => fill_idx_fu_132_reg(3),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(4),
      Q => fill_idx_fu_132_reg(4),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(5),
      Q => fill_idx_fu_132_reg(5),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(6),
      Q => fill_idx_fu_132_reg(6),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(7),
      Q => fill_idx_fu_132_reg(7),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(8),
      Q => fill_idx_fu_132_reg(8),
      R => ap_CS_fsm_state1
    );
\fill_idx_fu_132_reg[8]_i_1\: unisim.vcomponents.CARRY8
     port map (
      CI => fill_idx_fu_132_reg(0),
      CI_TOP => '0',
      CO(7) => \fill_idx_fu_132_reg[8]_i_1_n_0\,
      CO(6) => \fill_idx_fu_132_reg[8]_i_1_n_1\,
      CO(5) => \fill_idx_fu_132_reg[8]_i_1_n_2\,
      CO(4) => \fill_idx_fu_132_reg[8]_i_1_n_3\,
      CO(3) => \fill_idx_fu_132_reg[8]_i_1_n_4\,
      CO(2) => \fill_idx_fu_132_reg[8]_i_1_n_5\,
      CO(1) => \fill_idx_fu_132_reg[8]_i_1_n_6\,
      CO(0) => \fill_idx_fu_132_reg[8]_i_1_n_7\,
      DI(7 downto 0) => B"00000000",
      O(7 downto 0) => fill_idx_2_fu_687_p2(8 downto 1),
      S(7 downto 0) => fill_idx_fu_132_reg(8 downto 1)
    );
\fill_idx_fu_132_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => we1,
      D => fill_idx_2_fu_687_p2(9),
      Q => fill_idx_fu_132_reg(9),
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(0),
      Q => \frame_len_fu_128_reg_n_0_[0]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(10),
      Q => \frame_len_fu_128_reg_n_0_[10]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(11),
      Q => \frame_len_fu_128_reg_n_0_[11]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(12),
      Q => \frame_len_fu_128_reg_n_0_[12]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(13),
      Q => \frame_len_fu_128_reg_n_0_[13]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(14),
      Q => \frame_len_fu_128_reg_n_0_[14]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(15),
      Q => \frame_len_fu_128_reg_n_0_[15]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(1),
      Q => \frame_len_fu_128_reg_n_0_[1]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(2),
      Q => \frame_len_fu_128_reg_n_0_[2]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(3),
      Q => \frame_len_fu_128_reg_n_0_[3]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(4),
      Q => \frame_len_fu_128_reg_n_0_[4]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(5),
      Q => \frame_len_fu_128_reg_n_0_[5]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(6),
      Q => \frame_len_fu_128_reg_n_0_[6]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(7),
      Q => \frame_len_fu_128_reg_n_0_[7]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(8),
      Q => \frame_len_fu_128_reg_n_0_[8]\,
      R => ap_CS_fsm_state1
    );
\frame_len_fu_128_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => frame_len_fu_128(0),
      D => ap_sig_allocacmp_fill_idx_3(9),
      Q => \frame_len_fu_128_reg_n_0_[9]\,
      R => ap_CS_fsm_state1
    );
\half_fu_152_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => '1',
      D => regslice_both_M_AXIS_V_data_V_U_n_2,
      Q => \half_fu_152_reg_n_0_[0]\,
      R => '0'
    );
\half_load_reg_1004_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => half_load_reg_1004(0),
      Q => half_load_reg_1004_pp0_iter1_reg(0),
      R => '0'
    );
\half_load_reg_1004_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \half_fu_152_reg_n_0_[0]\,
      Q => half_load_reg_1004(0),
      R => '0'
    );
\icmp_ln49_reg_981_pp0_iter1_reg_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \icmp_ln49_reg_981_reg_n_0_[0]\,
      Q => \icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0]\,
      R => '0'
    );
\icmp_ln49_reg_981_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => icmp_ln49_fu_353_p231_in(0),
      Q => \icmp_ln49_reg_981_reg_n_0_[0]\,
      R => '0'
    );
\osr_idx_fu_160[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => osr_idx_fu_160_reg(0),
      O => osr_idx_5_fu_408_p2(0)
    );
\osr_idx_fu_160[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => osr_idx_fu_160_reg(0),
      I1 => osr_idx_fu_160_reg(1),
      O => osr_idx_5_fu_408_p2(1)
    );
\osr_idx_fu_160[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => osr_idx_fu_160_reg(2),
      I1 => osr_idx_fu_160_reg(1),
      I2 => osr_idx_fu_160_reg(0),
      O => osr_idx_5_fu_408_p2(2)
    );
\osr_idx_fu_160[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => osr_idx_fu_160_reg(3),
      I1 => osr_idx_fu_160_reg(0),
      I2 => osr_idx_fu_160_reg(1),
      I3 => osr_idx_fu_160_reg(2),
      O => osr_idx_5_fu_408_p2(3)
    );
\osr_idx_fu_160[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => osr_idx_fu_160_reg(4),
      I1 => osr_idx_fu_160_reg(2),
      I2 => osr_idx_fu_160_reg(1),
      I3 => osr_idx_fu_160_reg(0),
      I4 => osr_idx_fu_160_reg(3),
      O => osr_idx_5_fu_408_p2(4)
    );
\osr_idx_fu_160[5]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAAAAAAAA"
    )
        port map (
      I0 => osr_idx_fu_160_reg(5),
      I1 => osr_idx_fu_160_reg(3),
      I2 => osr_idx_fu_160_reg(0),
      I3 => osr_idx_fu_160_reg(1),
      I4 => osr_idx_fu_160_reg(2),
      I5 => osr_idx_fu_160_reg(4),
      O => osr_idx_5_fu_408_p2(5)
    );
\osr_idx_fu_160_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(0),
      Q => osr_idx_fu_160_reg(0),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\osr_idx_fu_160_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(1),
      Q => osr_idx_fu_160_reg(1),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\osr_idx_fu_160_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(2),
      Q => osr_idx_fu_160_reg(2),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\osr_idx_fu_160_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(3),
      Q => osr_idx_fu_160_reg(3),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\osr_idx_fu_160_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(4),
      Q => osr_idx_fu_160_reg(4),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\osr_idx_fu_160_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_15,
      D => osr_idx_5_fu_408_p2(5),
      Q => osr_idx_fu_160_reg(5),
      R => regslice_both_M_AXIS_V_data_V_U_n_12
    );
\phase_1_reg_972_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \phase_fu_136_reg_n_0_[0]\,
      Q => phase_1_reg_972(0),
      R => '0'
    );
\phase_1_reg_972_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \phase_fu_136_reg_n_0_[1]\,
      Q => phase_1_reg_972(1),
      R => '0'
    );
\phase_1_reg_972_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => p_6_in,
      D => \phase_fu_136_reg_n_0_[2]\,
      Q => phase_1_reg_972(2),
      R => '0'
    );
\phase_fu_136_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_5_out(0),
      D => phase_fu_136(0),
      Q => \phase_fu_136_reg_n_0_[0]\,
      R => '0'
    );
\phase_fu_136_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_5_out(0),
      D => phase_fu_136(1),
      Q => \phase_fu_136_reg_n_0_[1]\,
      R => '0'
    );
\phase_fu_136_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => p_5_out(0),
      D => phase_fu_136(2),
      Q => \phase_fu_136_reg_n_0_[2]\,
      R => '0'
    );
pkt_buf_U: entity work.design_1_manchester_mod_0_0_0_manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W
     port map (
      DOUTBDOUT(7 downto 0) => q0(7 downto 0),
      E(0) => we1,
      Q(14 downto 11) => \fill_idx_fu_132_reg__0\(14 downto 11),
      Q(10 downto 0) => fill_idx_fu_132_reg(10 downto 0),
      ap_clk => ap_clk,
      ce0 => ce0,
      \fill_idx_fu_132_reg[12]\ => pkt_buf_U_n_9,
      icmp_ln49_fu_353_p231_in(0) => icmp_ln49_fu_353_p231_in(0),
      \icmp_ln49_reg_981_reg[0]\(2) => \phase_fu_136_reg_n_0_[2]\,
      \icmp_ln49_reg_981_reg[0]\(1) => \phase_fu_136_reg_n_0_[1]\,
      \icmp_ln49_reg_981_reg[0]\(0) => \phase_fu_136_reg_n_0_[0]\,
      ram_reg_bram_0_0(10 downto 0) => sect_idx_fu_140_reg(10 downto 0),
      ram_reg_bram_0_1(7 downto 0) => S_AXIS_TDATA_int_regslice(7 downto 0)
    );
regslice_both_M_AXIS_V_data_V_U: entity work.\design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized3\
     port map (
      D(2 downto 0) => phase_fu_136(2 downto 0),
      DOUTBDOUT(7 downto 0) => q0(7 downto 0),
      E(0) => bit_idx_fu_144(0),
      M_AXIS_TDATA(1 downto 0) => \^m_axis_tdata\(15 downto 14),
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TVALID => M_AXIS_TVALID,
      Q(2) => \phase_fu_136_reg_n_0_[2]\,
      Q(1) => \phase_fu_136_reg_n_0_[1]\,
      Q(0) => \phase_fu_136_reg_n_0_[0]\,
      SR(0) => reset,
      S_AXIS_TLAST_int_regslice(0) => S_AXIS_TLAST_int_regslice(0),
      ack_in => ack_in,
      ack_in_t_reg_0(0) => we1,
      ack_in_t_reg_1(0) => load_p2,
      \ap_CS_fsm_reg[0]\(0) => regslice_both_M_AXIS_V_data_V_U_n_35,
      ap_block_pp0_stage0_11001_grp14_in => ap_block_pp0_stage0_11001_grp14_in,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      ap_enable_reg_pp0_iter3 => ap_enable_reg_pp0_iter3,
      ap_phi_reg_pp0_iter1_sample_1_reg_252143_out => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      ap_rst_n => ap_rst_n,
      byte_start_fu_1561_out(0) => byte_start_fu_1561_out(0),
      \byte_start_fu_156_reg[0]\ => regslice_both_S_AXIS_V_last_V_U_n_2,
      byte_start_load_1_reg_985(0) => byte_start_load_1_reg_985(0),
      ce0 => ce0,
      \cur_byte_fu_148[6]_i_3_0\(15 downto 0) => sect_idx_load_2_reg_994(15 downto 0),
      \cur_byte_fu_148_reg[0]\ => ap_enable_reg_pp0_iter1_reg_n_0,
      \cur_byte_fu_148_reg[0]_0\ => \icmp_ln49_reg_981_reg_n_0_[0]\,
      \cur_byte_fu_148_reg[6]\(2 downto 0) => phase_1_reg_972(2 downto 0),
      \cur_byte_fu_148_reg[7]\(7 downto 0) => cur_byte_3_reg_989(7 downto 0),
      \data_p1_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_5,
      \data_p1_reg[0]_0\(0) => regslice_both_M_AXIS_V_data_V_U_n_11,
      \data_p1_reg[0]_1\(0) => regslice_both_M_AXIS_V_data_V_U_n_12,
      \data_p1_reg[0]_2\(0) => regslice_both_M_AXIS_V_data_V_U_n_13,
      \data_p1_reg[15]_0\(2 downto 0) => bit_idx_3_reg_976_pp0_iter1_reg(2 downto 0),
      \data_p1_reg[15]_i_3_0\(7) => data7,
      \data_p1_reg[15]_i_3_0\(6) => data6,
      \data_p1_reg[15]_i_3_0\(5) => data5,
      \data_p1_reg[15]_i_3_0\(4) => data4,
      \data_p1_reg[15]_i_3_0\(3) => data3,
      \data_p1_reg[15]_i_3_0\(2) => data2,
      \data_p1_reg[15]_i_3_0\(1) => data1,
      \data_p1_reg[15]_i_3_0\(0) => \cur_byte_fu_148_reg_n_0_[0]\,
      \data_p2_reg[15]_0\ => \icmp_ln49_reg_981_pp0_iter1_reg_reg_n_0_[0]\,
      \half_fu_152_reg[0]\ => regslice_both_M_AXIS_V_data_V_U_n_2,
      \half_fu_152_reg[0]_0\ => regslice_both_M_AXIS_V_data_V_U_n_3,
      \half_fu_152_reg[0]_1\(0) => p_5_out(0),
      half_load_reg_1004_pp0_iter1_reg(0) => half_load_reg_1004_pp0_iter1_reg(0),
      icmp_ln49_fu_353_p231_in(0) => icmp_ln49_fu_353_p231_in(0),
      \osr_idx_fu_160_reg[0]\(5 downto 0) => osr_idx_fu_160_reg(5 downto 0),
      p_6_in => p_6_in,
      \phase_fu_136_reg[0]\(0) => frame_len_fu_128(0),
      \phase_fu_136_reg[0]_0\(2) => \bit_idx_fu_144_reg_n_0_[2]\,
      \phase_fu_136_reg[0]_0\(1) => \bit_idx_fu_144_reg_n_0_[1]\,
      \phase_fu_136_reg[0]_0\(0) => \bit_idx_fu_144_reg_n_0_[0]\,
      \phase_fu_136_reg[1]\ => \half_fu_152_reg_n_0_[0]\,
      \phase_fu_136_reg[2]\(0) => regslice_both_M_AXIS_V_data_V_U_n_15,
      ram_reg_bram_0(7 downto 0) => \p_1_in__0\(7 downto 0),
      ram_reg_bram_0_0(1) => ap_CS_fsm_pp0_stage0,
      ram_reg_bram_0_0(0) => ap_CS_fsm_state1,
      ram_reg_bram_0_1 => ap_enable_reg_pp0_iter3_reg_n_0,
      ram_reg_bram_0_2 => regslice_both_S_AXIS_V_data_V_U_n_19,
      \sect_idx_fu_140[15]_i_16_0\(15) => \frame_len_fu_128_reg_n_0_[15]\,
      \sect_idx_fu_140[15]_i_16_0\(14) => \frame_len_fu_128_reg_n_0_[14]\,
      \sect_idx_fu_140[15]_i_16_0\(13) => \frame_len_fu_128_reg_n_0_[13]\,
      \sect_idx_fu_140[15]_i_16_0\(12) => \frame_len_fu_128_reg_n_0_[12]\,
      \sect_idx_fu_140[15]_i_16_0\(11) => \frame_len_fu_128_reg_n_0_[11]\,
      \sect_idx_fu_140[15]_i_16_0\(10) => \frame_len_fu_128_reg_n_0_[10]\,
      \sect_idx_fu_140[15]_i_16_0\(9) => \frame_len_fu_128_reg_n_0_[9]\,
      \sect_idx_fu_140[15]_i_16_0\(8) => \frame_len_fu_128_reg_n_0_[8]\,
      \sect_idx_fu_140[15]_i_16_0\(7) => \frame_len_fu_128_reg_n_0_[7]\,
      \sect_idx_fu_140[15]_i_16_0\(6) => \frame_len_fu_128_reg_n_0_[6]\,
      \sect_idx_fu_140[15]_i_16_0\(5) => \frame_len_fu_128_reg_n_0_[5]\,
      \sect_idx_fu_140[15]_i_16_0\(4) => \frame_len_fu_128_reg_n_0_[4]\,
      \sect_idx_fu_140[15]_i_16_0\(3) => \frame_len_fu_128_reg_n_0_[3]\,
      \sect_idx_fu_140[15]_i_16_0\(2) => \frame_len_fu_128_reg_n_0_[2]\,
      \sect_idx_fu_140[15]_i_16_0\(1) => \frame_len_fu_128_reg_n_0_[1]\,
      \sect_idx_fu_140[15]_i_16_0\(0) => \frame_len_fu_128_reg_n_0_[0]\,
      \sect_idx_fu_140_reg[10]\ => regslice_both_M_AXIS_V_data_V_U_n_34,
      \sect_idx_fu_140_reg[15]_i_5_0\(15 downto 11) => \sect_idx_fu_140_reg__0\(15 downto 11),
      \sect_idx_fu_140_reg[15]_i_5_0\(10 downto 0) => sect_idx_fu_140_reg(10 downto 0),
      \sect_idx_fu_140_reg[2]\ => regslice_both_M_AXIS_V_data_V_U_n_31,
      \sect_idx_fu_140_reg[3]\(0) => regslice_both_M_AXIS_V_data_V_U_n_30,
      \sect_idx_fu_140_reg[4]\ => regslice_both_M_AXIS_V_data_V_U_n_32,
      \sect_idx_fu_140_reg[8]\ => regslice_both_M_AXIS_V_data_V_U_n_33
    );
regslice_both_M_AXIS_V_keep_V_U: entity work.\design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized5\
     port map (
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TSTRB(0) => \^m_axis_tstrb\(0),
      SR(0) => reset,
      ack_in => ack_in,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter2 => ap_enable_reg_pp0_iter2,
      \data_p1_reg[1]_0\(0) => load_p2
    );
regslice_both_S_AXIS_V_data_V_U: entity work.design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both
     port map (
      D(15 downto 0) => ap_sig_allocacmp_fill_idx_3(15 downto 0),
      Q(15 downto 11) => \fill_idx_fu_132_reg__0\(15 downto 11),
      Q(10 downto 0) => fill_idx_fu_132_reg(10 downto 0),
      SR(0) => reset,
      S_AXIS_TDATA(7 downto 0) => S_AXIS_TDATA(7 downto 0),
      S_AXIS_TVALID => S_AXIS_TVALID,
      ack_in_t_reg_0 => S_AXIS_TREADY,
      ack_in_t_reg_1(2) => \phase_fu_136_reg_n_0_[2]\,
      ack_in_t_reg_1(1) => \phase_fu_136_reg_n_0_[1]\,
      ack_in_t_reg_1(0) => \phase_fu_136_reg_n_0_[0]\,
      ap_clk => ap_clk,
      ap_enable_reg_pp0_iter0 => ap_enable_reg_pp0_iter0,
      ap_enable_reg_pp0_iter0_reg => regslice_both_S_AXIS_V_data_V_U_n_19,
      ap_phi_reg_pp0_iter1_sample_1_reg_252143_out => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      ce0 => ce0,
      \data_p1_reg[7]_0\(7 downto 0) => S_AXIS_TDATA_int_regslice(7 downto 0),
      icmp_ln49_fu_353_p231_in(0) => icmp_ln49_fu_353_p231_in(0),
      ram_reg_bram_0 => pkt_buf_U_n_9,
      ram_reg_bram_0_0(0) => ap_CS_fsm_pp0_stage0,
      \state_reg[0]_0\(0) => S_AXIS_TVALID_int_regslice
    );
regslice_both_S_AXIS_V_last_V_U: entity work.\design_1_manchester_mod_0_0_0_manchester_mod_0_regslice_both__parameterized1\
     port map (
      E(0) => frame_len_fu_128(0),
      Q(2) => \phase_fu_136_reg_n_0_[2]\,
      Q(1) => \phase_fu_136_reg_n_0_[1]\,
      Q(0) => \phase_fu_136_reg_n_0_[0]\,
      SR(0) => reset,
      S_AXIS_TLAST(0) => S_AXIS_TLAST(0),
      S_AXIS_TLAST_int_regslice(0) => S_AXIS_TLAST_int_regslice(0),
      S_AXIS_TVALID => S_AXIS_TVALID,
      ap_clk => ap_clk,
      ap_phi_reg_pp0_iter1_sample_1_reg_252143_out => ap_phi_reg_pp0_iter1_sample_1_reg_252143_out,
      byte_start_fu_1561_out(0) => byte_start_fu_1561_out(0),
      \byte_start_fu_156_reg[0]\ => \byte_start_fu_156_reg_n_0_[0]\,
      ce0 => ce0,
      \data_p1_reg[0]_0\ => regslice_both_S_AXIS_V_last_V_U_n_2,
      \frame_len_fu_128_reg[0]\(0) => S_AXIS_TVALID_int_regslice
    );
\sect_idx_fu_140[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => sect_idx_fu_140_reg(0),
      O => \sect_idx_fu_140[0]_i_1_n_0\
    );
\sect_idx_fu_140[10]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => sect_idx_fu_140_reg(9),
      I1 => sect_idx_fu_140_reg(7),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_32,
      I3 => sect_idx_fu_140_reg(6),
      I4 => sect_idx_fu_140_reg(8),
      I5 => sect_idx_fu_140_reg(10),
      O => \sect_idx_fu_140[10]_i_1_n_0\
    );
\sect_idx_fu_140[11]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(11),
      I1 => sect_idx_fu_140_reg(10),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_33,
      O => \sect_idx_fu_140[11]_i_1_n_0\
    );
\sect_idx_fu_140[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"9"
    )
        port map (
      I0 => regslice_both_M_AXIS_V_data_V_U_n_34,
      I1 => \sect_idx_fu_140_reg__0\(12),
      O => sect_idx_2_fu_474_p2(12)
    );
\sect_idx_fu_140[13]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"A6"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(13),
      I1 => \sect_idx_fu_140_reg__0\(12),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_34,
      O => \sect_idx_fu_140[13]_i_1_n_0\
    );
\sect_idx_fu_140[14]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"9AAA"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(14),
      I1 => regslice_both_M_AXIS_V_data_V_U_n_34,
      I2 => \sect_idx_fu_140_reg__0\(12),
      I3 => \sect_idx_fu_140_reg__0\(13),
      O => \sect_idx_fu_140[14]_i_1_n_0\
    );
\sect_idx_fu_140[15]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AA6AAAAA"
    )
        port map (
      I0 => \sect_idx_fu_140_reg__0\(15),
      I1 => \sect_idx_fu_140_reg__0\(13),
      I2 => \sect_idx_fu_140_reg__0\(12),
      I3 => regslice_both_M_AXIS_V_data_V_U_n_34,
      I4 => \sect_idx_fu_140_reg__0\(14),
      O => \sect_idx_fu_140[15]_i_3_n_0\
    );
\sect_idx_fu_140[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => sect_idx_fu_140_reg(0),
      I1 => sect_idx_fu_140_reg(1),
      O => \sect_idx_fu_140[1]_i_1_n_0\
    );
\sect_idx_fu_140[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"78"
    )
        port map (
      I0 => sect_idx_fu_140_reg(1),
      I1 => sect_idx_fu_140_reg(0),
      I2 => sect_idx_fu_140_reg(2),
      O => \sect_idx_fu_140[2]_i_1_n_0\
    );
\sect_idx_fu_140[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFF8000"
    )
        port map (
      I0 => sect_idx_fu_140_reg(0),
      I1 => sect_idx_fu_140_reg(1),
      I2 => sect_idx_fu_140_reg(3),
      I3 => sect_idx_fu_140_reg(2),
      I4 => sect_idx_fu_140_reg(4),
      O => \sect_idx_fu_140[4]_i_1_n_0\
    );
\sect_idx_fu_140[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => sect_idx_fu_140_reg(4),
      I1 => sect_idx_fu_140_reg(2),
      I2 => sect_idx_fu_140_reg(3),
      I3 => sect_idx_fu_140_reg(1),
      I4 => sect_idx_fu_140_reg(0),
      I5 => sect_idx_fu_140_reg(5),
      O => \sect_idx_fu_140[5]_i_1_n_0\
    );
\sect_idx_fu_140[6]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"DF20"
    )
        port map (
      I0 => sect_idx_fu_140_reg(5),
      I1 => regslice_both_M_AXIS_V_data_V_U_n_31,
      I2 => sect_idx_fu_140_reg(4),
      I3 => sect_idx_fu_140_reg(6),
      O => \sect_idx_fu_140[6]_i_1_n_0\
    );
\sect_idx_fu_140[7]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => sect_idx_fu_140_reg(6),
      I1 => sect_idx_fu_140_reg(4),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_31,
      I3 => sect_idx_fu_140_reg(5),
      I4 => sect_idx_fu_140_reg(7),
      O => \sect_idx_fu_140[7]_i_1_n_0\
    );
\sect_idx_fu_140[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F7FFFFFF08000000"
    )
        port map (
      I0 => sect_idx_fu_140_reg(7),
      I1 => sect_idx_fu_140_reg(5),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_31,
      I3 => sect_idx_fu_140_reg(4),
      I4 => sect_idx_fu_140_reg(6),
      I5 => sect_idx_fu_140_reg(8),
      O => \sect_idx_fu_140[8]_i_1_n_0\
    );
\sect_idx_fu_140[9]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"F7FF0800"
    )
        port map (
      I0 => sect_idx_fu_140_reg(8),
      I1 => sect_idx_fu_140_reg(6),
      I2 => regslice_both_M_AXIS_V_data_V_U_n_32,
      I3 => sect_idx_fu_140_reg(7),
      I4 => sect_idx_fu_140_reg(9),
      O => \sect_idx_fu_140[9]_i_1_n_0\
    );
\sect_idx_fu_140_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[0]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(0),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[10]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(10),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[11]_i_1_n_0\,
      Q => \sect_idx_fu_140_reg__0\(11),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => sect_idx_2_fu_474_p2(12),
      Q => \sect_idx_fu_140_reg__0\(12),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[13]_i_1_n_0\,
      Q => \sect_idx_fu_140_reg__0\(13),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[14]_i_1_n_0\,
      Q => \sect_idx_fu_140_reg__0\(14),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[15]_i_3_n_0\,
      Q => \sect_idx_fu_140_reg__0\(15),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[1]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(1),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[2]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(2),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => regslice_both_M_AXIS_V_data_V_U_n_30,
      Q => sect_idx_fu_140_reg(3),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[4]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(4),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[5]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(5),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[6]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(6),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[7]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(7),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[8]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(8),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_fu_140_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => ap_clk,
      CE => regslice_both_M_AXIS_V_data_V_U_n_3,
      D => \sect_idx_fu_140[9]_i_1_n_0\,
      Q => sect_idx_fu_140_reg(9),
      R => regslice_both_M_AXIS_V_data_V_U_n_11
    );
\sect_idx_load_2_reg_994_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(0),
      Q => sect_idx_load_2_reg_994(0),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[10]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(10),
      Q => sect_idx_load_2_reg_994(10),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[11]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \sect_idx_fu_140_reg__0\(11),
      Q => sect_idx_load_2_reg_994(11),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[12]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \sect_idx_fu_140_reg__0\(12),
      Q => sect_idx_load_2_reg_994(12),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[13]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \sect_idx_fu_140_reg__0\(13),
      Q => sect_idx_load_2_reg_994(13),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[14]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \sect_idx_fu_140_reg__0\(14),
      Q => sect_idx_load_2_reg_994(14),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[15]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => \sect_idx_fu_140_reg__0\(15),
      Q => sect_idx_load_2_reg_994(15),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(1),
      Q => sect_idx_load_2_reg_994(1),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(2),
      Q => sect_idx_load_2_reg_994(2),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(3),
      Q => sect_idx_load_2_reg_994(3),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(4),
      Q => sect_idx_load_2_reg_994(4),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[5]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(5),
      Q => sect_idx_load_2_reg_994(5),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[6]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(6),
      Q => sect_idx_load_2_reg_994(6),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[7]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(7),
      Q => sect_idx_load_2_reg_994(7),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[8]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(8),
      Q => sect_idx_load_2_reg_994(8),
      R => '0'
    );
\sect_idx_load_2_reg_994_reg[9]\: unisim.vcomponents.FDRE
     port map (
      C => ap_clk,
      CE => ce0,
      D => sect_idx_fu_140_reg(9),
      Q => sect_idx_load_2_reg_994(9),
      R => '0'
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity design_1_manchester_mod_0_0_0 is
  port (
    ap_clk : in STD_LOGIC;
    ap_rst_n : in STD_LOGIC;
    S_AXIS_TDATA : in STD_LOGIC_VECTOR ( 7 downto 0 );
    S_AXIS_TKEEP : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TLAST : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TREADY : out STD_LOGIC;
    S_AXIS_TSTRB : in STD_LOGIC_VECTOR ( 0 to 0 );
    S_AXIS_TVALID : in STD_LOGIC;
    M_AXIS_TDATA : out STD_LOGIC_VECTOR ( 15 downto 0 );
    M_AXIS_TKEEP : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXIS_TLAST : out STD_LOGIC_VECTOR ( 0 to 0 );
    M_AXIS_TREADY : in STD_LOGIC;
    M_AXIS_TSTRB : out STD_LOGIC_VECTOR ( 1 downto 0 );
    M_AXIS_TVALID : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of design_1_manchester_mod_0_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of design_1_manchester_mod_0_0_0 : entity is "design_1_manchester_mod_0_0_0,manchester_mod_0,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of design_1_manchester_mod_0_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of design_1_manchester_mod_0_0_0 : entity is "HLS";
  attribute x_core_info : string;
  attribute x_core_info of design_1_manchester_mod_0_0_0 : entity is "manchester_mod_0,Vivado 2026.1";
end design_1_manchester_mod_0_0_0;

architecture STRUCTURE of design_1_manchester_mod_0_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^m_axis_tdata\ : STD_LOGIC_VECTOR ( 15 downto 14 );
  signal NLW_U0_M_AXIS_TDATA_UNCONNECTED : STD_LOGIC_VECTOR ( 13 downto 0 );
  signal NLW_U0_M_AXIS_TLAST_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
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
  attribute x_interface_parameter of M_AXIS_TDATA : signal is "XIL_INTERFACENAME M_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 2, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of M_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 M_AXIS TKEEP";
  attribute x_interface_info of M_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 M_AXIS TLAST";
  attribute x_interface_info of M_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 M_AXIS TSTRB";
  attribute x_interface_info of S_AXIS_TDATA : signal is "xilinx.com:interface:axis:1.0 S_AXIS TDATA";
  attribute x_interface_mode of S_AXIS_TDATA : signal is "slave S_AXIS";
  attribute x_interface_parameter of S_AXIS_TDATA : signal is "XIL_INTERFACENAME S_AXIS, TUSER_WIDTH 0, TDATA_NUM_BYTES 1, TDEST_WIDTH 0, TID_WIDTH 0, HAS_TREADY 1, HAS_TSTRB 1, HAS_TKEEP 1, HAS_TLAST 1, FREQ_HZ 153600000, PHASE 0.0, CLK_DOMAIN design_1_usp_rf_data_converter_0_0_clk_dac0, LAYERED_METADATA undef, INSERT_VIP 0";
  attribute x_interface_info of S_AXIS_TKEEP : signal is "xilinx.com:interface:axis:1.0 S_AXIS TKEEP";
  attribute x_interface_info of S_AXIS_TLAST : signal is "xilinx.com:interface:axis:1.0 S_AXIS TLAST";
  attribute x_interface_info of S_AXIS_TSTRB : signal is "xilinx.com:interface:axis:1.0 S_AXIS TSTRB";
begin
  M_AXIS_TDATA(15 downto 14) <= \^m_axis_tdata\(15 downto 14);
  M_AXIS_TDATA(13) <= \<const0>\;
  M_AXIS_TDATA(12) <= \<const0>\;
  M_AXIS_TDATA(11) <= \<const0>\;
  M_AXIS_TDATA(10) <= \<const0>\;
  M_AXIS_TDATA(9) <= \<const0>\;
  M_AXIS_TDATA(8) <= \<const0>\;
  M_AXIS_TDATA(7) <= \<const0>\;
  M_AXIS_TDATA(6) <= \<const0>\;
  M_AXIS_TDATA(5) <= \<const0>\;
  M_AXIS_TDATA(4) <= \<const0>\;
  M_AXIS_TDATA(3) <= \<const0>\;
  M_AXIS_TDATA(2) <= \<const0>\;
  M_AXIS_TDATA(1) <= \<const0>\;
  M_AXIS_TDATA(0) <= \<const0>\;
  M_AXIS_TLAST(0) <= \<const0>\;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
U0: entity work.design_1_manchester_mod_0_0_0_manchester_mod_0
     port map (
      M_AXIS_TDATA(15 downto 14) => \^m_axis_tdata\(15 downto 14),
      M_AXIS_TDATA(13 downto 0) => NLW_U0_M_AXIS_TDATA_UNCONNECTED(13 downto 0),
      M_AXIS_TKEEP(1 downto 0) => M_AXIS_TKEEP(1 downto 0),
      M_AXIS_TLAST(0) => NLW_U0_M_AXIS_TLAST_UNCONNECTED(0),
      M_AXIS_TREADY => M_AXIS_TREADY,
      M_AXIS_TSTRB(1 downto 0) => M_AXIS_TSTRB(1 downto 0),
      M_AXIS_TVALID => M_AXIS_TVALID,
      S_AXIS_TDATA(7 downto 0) => S_AXIS_TDATA(7 downto 0),
      S_AXIS_TKEEP(0) => '0',
      S_AXIS_TLAST(0) => S_AXIS_TLAST(0),
      S_AXIS_TREADY => S_AXIS_TREADY,
      S_AXIS_TSTRB(0) => '0',
      S_AXIS_TVALID => S_AXIS_TVALID,
      ap_clk => ap_clk,
      ap_rst_n => ap_rst_n
    );
end STRUCTURE;
