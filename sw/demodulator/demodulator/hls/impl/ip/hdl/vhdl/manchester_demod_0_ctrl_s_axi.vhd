-- ==============================================================
-- Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
-- Tool Version Limit: 2026.06
-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
-- 
-- ==============================================================
library IEEE;
use IEEE.STD_LOGIC_1164.all;
use IEEE.NUMERIC_STD.all;

entity manchester_demod_0_ctrl_s_axi is
generic (
    C_S_AXI_ADDR_WIDTH    : INTEGER := 9;
    C_S_AXI_DATA_WIDTH    : INTEGER := 32);
port (
    ACLK                  :in   STD_LOGIC;
    ARESET                :in   STD_LOGIC;
    ACLK_EN               :in   STD_LOGIC;
    AWADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    AWVALID               :in   STD_LOGIC;
    AWREADY               :out  STD_LOGIC;
    WDATA                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    WSTRB                 :in   STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH/8-1 downto 0);
    WVALID                :in   STD_LOGIC;
    WREADY                :out  STD_LOGIC;
    BRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    BVALID                :out  STD_LOGIC;
    BREADY                :in   STD_LOGIC;
    ARADDR                :in   STD_LOGIC_VECTOR(C_S_AXI_ADDR_WIDTH-1 downto 0);
    ARVALID               :in   STD_LOGIC;
    ARREADY               :out  STD_LOGIC;
    RDATA                 :out  STD_LOGIC_VECTOR(C_S_AXI_DATA_WIDTH-1 downto 0);
    RRESP                 :out  STD_LOGIC_VECTOR(1 downto 0);
    RVALID                :out  STD_LOGIC;
    RREADY                :in   STD_LOGIC;
    osr                   :out  STD_LOGIC_VECTOR(5 downto 0);
    squelch               :out  STD_LOGIC_VECTOR(15 downto 0);
    peak_shift            :out  STD_LOGIC_VECTOR(3 downto 0);
    lf_hunt               :out  STD_LOGIC_VECTOR(2 downto 0);
    lf_frame              :out  STD_LOGIC_VECTOR(2 downto 0);
    mid_run               :out  STD_LOGIC_VECTOR(2 downto 0);
    sync_tol              :out  STD_LOGIC_VECTOR(2 downto 0);
    whiten                :out  STD_LOGIC_VECTOR(7 downto 0);
    test_mode             :out  STD_LOGIC_VECTOR(0 downto 0);
    env_shift             :out  STD_LOGIC_VECTOR(4 downto 0);
    sync_hits             :in   STD_LOGIC_VECTOR(31 downto 0);
    sync_hits_ap_vld      :in   STD_LOGIC;
    frames_out            :in   STD_LOGIC_VECTOR(31 downto 0);
    frames_out_ap_vld     :in   STD_LOGIC;
    hdr_rejects           :in   STD_LOGIC_VECTOR(31 downto 0);
    hdr_rejects_ap_vld    :in   STD_LOGIC;
    viol_count            :in   STD_LOGIC_VECTOR(31 downto 0);
    viol_count_ap_vld     :in   STD_LOGIC;
    test_frames           :in   STD_LOGIC_VECTOR(31 downto 0);
    test_frames_ap_vld    :in   STD_LOGIC;
    test_lost             :in   STD_LOGIC_VECTOR(31 downto 0);
    test_lost_ap_vld      :in   STD_LOGIC;
    test_bits             :in   STD_LOGIC_VECTOR(31 downto 0);
    test_bits_ap_vld      :in   STD_LOGIC;
    test_errs             :in   STD_LOGIC_VECTOR(31 downto 0);
    test_errs_ap_vld      :in   STD_LOGIC;
    env_on_sum            :in   STD_LOGIC_VECTOR(31 downto 0);
    env_on_sum_ap_vld     :in   STD_LOGIC;
    env_on_cnt            :in   STD_LOGIC_VECTOR(31 downto 0);
    env_on_cnt_ap_vld     :in   STD_LOGIC;
    env_peak              :in   STD_LOGIC_VECTOR(31 downto 0);
    env_peak_ap_vld       :in   STD_LOGIC
);
end entity manchester_demod_0_ctrl_s_axi;

-- ------------------------Address Info-------------------
-- Protocol Used: ap_ctrl_none
--
-- 0x000 : reserved
-- 0x004 : reserved
-- 0x008 : reserved
-- 0x00c : reserved
-- 0x010 : Data signal of osr
--         bit 5~0 - osr[5:0] (Read/Write)
--         others  - reserved
-- 0x014 : reserved
-- 0x018 : Data signal of squelch
--         bit 15~0 - squelch[15:0] (Read/Write)
--         others   - reserved
-- 0x01c : reserved
-- 0x020 : Data signal of peak_shift
--         bit 3~0 - peak_shift[3:0] (Read/Write)
--         others  - reserved
-- 0x024 : reserved
-- 0x028 : Data signal of lf_hunt
--         bit 2~0 - lf_hunt[2:0] (Read/Write)
--         others  - reserved
-- 0x02c : reserved
-- 0x030 : Data signal of lf_frame
--         bit 2~0 - lf_frame[2:0] (Read/Write)
--         others  - reserved
-- 0x034 : reserved
-- 0x038 : Data signal of mid_run
--         bit 2~0 - mid_run[2:0] (Read/Write)
--         others  - reserved
-- 0x03c : reserved
-- 0x040 : Data signal of sync_tol
--         bit 2~0 - sync_tol[2:0] (Read/Write)
--         others  - reserved
-- 0x044 : reserved
-- 0x048 : Data signal of whiten
--         bit 7~0 - whiten[7:0] (Read/Write)
--         others  - reserved
-- 0x04c : reserved
-- 0x050 : Data signal of test_mode
--         bit 0  - test_mode[0] (Read/Write)
--         others - reserved
-- 0x054 : reserved
-- 0x058 : Data signal of env_shift
--         bit 4~0 - env_shift[4:0] (Read/Write)
--         others  - reserved
-- 0x05c : reserved
-- 0x060 : Data signal of sync_hits
--         bit 31~0 - sync_hits[31:0] (Read)
-- 0x064 : Control signal of sync_hits
--         bit 0  - sync_hits_ap_vld (Read/COR)
--         others - reserved
-- 0x070 : Data signal of frames_out
--         bit 31~0 - frames_out[31:0] (Read)
-- 0x074 : Control signal of frames_out
--         bit 0  - frames_out_ap_vld (Read/COR)
--         others - reserved
-- 0x080 : Data signal of hdr_rejects
--         bit 31~0 - hdr_rejects[31:0] (Read)
-- 0x084 : Control signal of hdr_rejects
--         bit 0  - hdr_rejects_ap_vld (Read/COR)
--         others - reserved
-- 0x090 : Data signal of viol_count
--         bit 31~0 - viol_count[31:0] (Read)
-- 0x094 : Control signal of viol_count
--         bit 0  - viol_count_ap_vld (Read/COR)
--         others - reserved
-- 0x0a0 : Data signal of test_frames
--         bit 31~0 - test_frames[31:0] (Read)
-- 0x0a4 : Control signal of test_frames
--         bit 0  - test_frames_ap_vld (Read/COR)
--         others - reserved
-- 0x0b0 : Data signal of test_lost
--         bit 31~0 - test_lost[31:0] (Read)
-- 0x0b4 : Control signal of test_lost
--         bit 0  - test_lost_ap_vld (Read/COR)
--         others - reserved
-- 0x0c0 : Data signal of test_bits
--         bit 31~0 - test_bits[31:0] (Read)
-- 0x0c4 : Control signal of test_bits
--         bit 0  - test_bits_ap_vld (Read/COR)
--         others - reserved
-- 0x0d0 : Data signal of test_errs
--         bit 31~0 - test_errs[31:0] (Read)
-- 0x0d4 : Control signal of test_errs
--         bit 0  - test_errs_ap_vld (Read/COR)
--         others - reserved
-- 0x0e0 : Data signal of env_on_sum
--         bit 31~0 - env_on_sum[31:0] (Read)
-- 0x0e4 : Control signal of env_on_sum
--         bit 0  - env_on_sum_ap_vld (Read/COR)
--         others - reserved
-- 0x0f0 : Data signal of env_on_cnt
--         bit 31~0 - env_on_cnt[31:0] (Read)
-- 0x0f4 : Control signal of env_on_cnt
--         bit 0  - env_on_cnt_ap_vld (Read/COR)
--         others - reserved
-- 0x100 : Data signal of env_peak
--         bit 31~0 - env_peak[31:0] (Read)
-- 0x104 : Control signal of env_peak
--         bit 0  - env_peak_ap_vld (Read/COR)
--         others - reserved
-- (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

architecture behave of manchester_demod_0_ctrl_s_axi is
attribute DowngradeIPIdentifiedWarnings : STRING;
attribute DowngradeIPIdentifiedWarnings of behave : architecture is "yes";
    type states is (wridle, wrdata, wrresp, wrreset, rdidle, rddata, rdreset);  -- read and write fsm states
    signal wstate  : states := wrreset;
    signal rstate  : states := rdreset;
    signal wnext, rnext: states;
    constant ADDR_OSR_DATA_0         : INTEGER := 16#010#;
    constant ADDR_OSR_CTRL           : INTEGER := 16#014#;
    constant ADDR_SQUELCH_DATA_0     : INTEGER := 16#018#;
    constant ADDR_SQUELCH_CTRL       : INTEGER := 16#01c#;
    constant ADDR_PEAK_SHIFT_DATA_0  : INTEGER := 16#020#;
    constant ADDR_PEAK_SHIFT_CTRL    : INTEGER := 16#024#;
    constant ADDR_LF_HUNT_DATA_0     : INTEGER := 16#028#;
    constant ADDR_LF_HUNT_CTRL       : INTEGER := 16#02c#;
    constant ADDR_LF_FRAME_DATA_0    : INTEGER := 16#030#;
    constant ADDR_LF_FRAME_CTRL      : INTEGER := 16#034#;
    constant ADDR_MID_RUN_DATA_0     : INTEGER := 16#038#;
    constant ADDR_MID_RUN_CTRL       : INTEGER := 16#03c#;
    constant ADDR_SYNC_TOL_DATA_0    : INTEGER := 16#040#;
    constant ADDR_SYNC_TOL_CTRL      : INTEGER := 16#044#;
    constant ADDR_WHITEN_DATA_0      : INTEGER := 16#048#;
    constant ADDR_WHITEN_CTRL        : INTEGER := 16#04c#;
    constant ADDR_TEST_MODE_DATA_0   : INTEGER := 16#050#;
    constant ADDR_TEST_MODE_CTRL     : INTEGER := 16#054#;
    constant ADDR_ENV_SHIFT_DATA_0   : INTEGER := 16#058#;
    constant ADDR_ENV_SHIFT_CTRL     : INTEGER := 16#05c#;
    constant ADDR_SYNC_HITS_DATA_0   : INTEGER := 16#060#;
    constant ADDR_SYNC_HITS_CTRL     : INTEGER := 16#064#;
    constant ADDR_FRAMES_OUT_DATA_0  : INTEGER := 16#070#;
    constant ADDR_FRAMES_OUT_CTRL    : INTEGER := 16#074#;
    constant ADDR_HDR_REJECTS_DATA_0 : INTEGER := 16#080#;
    constant ADDR_HDR_REJECTS_CTRL   : INTEGER := 16#084#;
    constant ADDR_VIOL_COUNT_DATA_0  : INTEGER := 16#090#;
    constant ADDR_VIOL_COUNT_CTRL    : INTEGER := 16#094#;
    constant ADDR_TEST_FRAMES_DATA_0 : INTEGER := 16#0a0#;
    constant ADDR_TEST_FRAMES_CTRL   : INTEGER := 16#0a4#;
    constant ADDR_TEST_LOST_DATA_0   : INTEGER := 16#0b0#;
    constant ADDR_TEST_LOST_CTRL     : INTEGER := 16#0b4#;
    constant ADDR_TEST_BITS_DATA_0   : INTEGER := 16#0c0#;
    constant ADDR_TEST_BITS_CTRL     : INTEGER := 16#0c4#;
    constant ADDR_TEST_ERRS_DATA_0   : INTEGER := 16#0d0#;
    constant ADDR_TEST_ERRS_CTRL     : INTEGER := 16#0d4#;
    constant ADDR_ENV_ON_SUM_DATA_0  : INTEGER := 16#0e0#;
    constant ADDR_ENV_ON_SUM_CTRL    : INTEGER := 16#0e4#;
    constant ADDR_ENV_ON_CNT_DATA_0  : INTEGER := 16#0f0#;
    constant ADDR_ENV_ON_CNT_CTRL    : INTEGER := 16#0f4#;
    constant ADDR_ENV_PEAK_DATA_0    : INTEGER := 16#100#;
    constant ADDR_ENV_PEAK_CTRL      : INTEGER := 16#104#;
    constant ADDR_BITS         : INTEGER := 9;

    signal AWREADY_t           : STD_LOGIC;
    signal WREADY_t            : STD_LOGIC;
    signal ARREADY_t           : STD_LOGIC;
    signal RVALID_t            : STD_LOGIC;
    signal BVALID_t            : STD_LOGIC;
    signal waddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    signal wmask               : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal aw_hs               : STD_LOGIC;
    signal w_hs                : STD_LOGIC;
    signal rdata_data          : UNSIGNED(C_S_AXI_DATA_WIDTH-1 downto 0);
    signal ar_hs               : STD_LOGIC;
    signal raddr               : UNSIGNED(ADDR_BITS-1 downto 0);
    -- internal registers
    signal int_osr             : UNSIGNED(5 downto 0) := (others => '0');
    signal int_squelch         : UNSIGNED(15 downto 0) := (others => '0');
    signal int_peak_shift      : UNSIGNED(3 downto 0) := (others => '0');
    signal int_lf_hunt         : UNSIGNED(2 downto 0) := (others => '0');
    signal int_lf_frame        : UNSIGNED(2 downto 0) := (others => '0');
    signal int_mid_run         : UNSIGNED(2 downto 0) := (others => '0');
    signal int_sync_tol        : UNSIGNED(2 downto 0) := (others => '0');
    signal int_whiten          : UNSIGNED(7 downto 0) := (others => '0');
    signal int_test_mode       : UNSIGNED(0 downto 0) := (others => '0');
    signal int_env_shift       : UNSIGNED(4 downto 0) := (others => '0');
    signal int_sync_hits_ap_vld : STD_LOGIC;
    signal int_sync_hits       : UNSIGNED(31 downto 0) := (others => '0');
    signal int_frames_out_ap_vld : STD_LOGIC;
    signal int_frames_out      : UNSIGNED(31 downto 0) := (others => '0');
    signal int_hdr_rejects_ap_vld : STD_LOGIC;
    signal int_hdr_rejects     : UNSIGNED(31 downto 0) := (others => '0');
    signal int_viol_count_ap_vld : STD_LOGIC;
    signal int_viol_count      : UNSIGNED(31 downto 0) := (others => '0');
    signal int_test_frames_ap_vld : STD_LOGIC;
    signal int_test_frames     : UNSIGNED(31 downto 0) := (others => '0');
    signal int_test_lost_ap_vld : STD_LOGIC;
    signal int_test_lost       : UNSIGNED(31 downto 0) := (others => '0');
    signal int_test_bits_ap_vld : STD_LOGIC;
    signal int_test_bits       : UNSIGNED(31 downto 0) := (others => '0');
    signal int_test_errs_ap_vld : STD_LOGIC;
    signal int_test_errs       : UNSIGNED(31 downto 0) := (others => '0');
    signal int_env_on_sum_ap_vld : STD_LOGIC;
    signal int_env_on_sum      : UNSIGNED(31 downto 0) := (others => '0');
    signal int_env_on_cnt_ap_vld : STD_LOGIC;
    signal int_env_on_cnt      : UNSIGNED(31 downto 0) := (others => '0');
    signal int_env_peak_ap_vld : STD_LOGIC;
    signal int_env_peak        : UNSIGNED(31 downto 0) := (others => '0');


begin
-- ----------------------- Instantiation------------------


-- ----------------------- AXI WRITE ---------------------
    AWREADY_t <=  '1' when wstate = wridle else '0';
    AWREADY   <=  AWREADY_t;
    WREADY_t  <=  '1' when wstate = wrdata else '0';
    WREADY    <=  WREADY_t;
    BVALID_t  <=  '1' when wstate = wrresp else '0';
    BVALID    <=  BVALID_t;
    BRESP     <=  "00";  -- OKAY
    wmask     <=  (31 downto 24 => WSTRB(3), 23 downto 16 => WSTRB(2), 15 downto 8 => WSTRB(1), 7 downto 0 => WSTRB(0));
    aw_hs     <=  AWVALID and AWREADY_t;
    w_hs      <=  WVALID and WREADY_t;

    -- write FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                wstate <= wrreset;
            elsif (ACLK_EN = '1') then
                wstate <= wnext;
            end if;
        end if;
    end process;

    process (wstate, AWVALID, WVALID, BREADY, BVALID_t)
    begin
        case (wstate) is
        when wridle =>
            if (AWVALID = '1') then
                wnext <= wrdata;
            else
                wnext <= wridle;
            end if;
        when wrdata =>
            if (WVALID = '1') then
                wnext <= wrresp;
            else
                wnext <= wrdata;
            end if;
        when wrresp =>
            if (BREADY = '1' and BVALID_t = '1') then
                wnext <= wridle;
            else
                wnext <= wrresp;
            end if;
        when others =>
            wnext <= wridle;
        end case;
    end process;

    waddr_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (aw_hs = '1') then
                    waddr <= UNSIGNED(AWADDR(ADDR_BITS-1 downto 2) & (1 downto 0 => '0'));
                end if;
            end if;
        end if;
    end process;

-- ----------------------- AXI READ ----------------------
    ARREADY_t <= '1' when (rstate = rdidle) else '0';
    ARREADY <= ARREADY_t;
    RDATA   <= STD_LOGIC_VECTOR(rdata_data);
    RRESP   <= "00";  -- OKAY
    RVALID_t  <= '1' when (rstate = rddata) else '0';
    RVALID    <= RVALID_t;
    ar_hs   <= ARVALID and ARREADY_t;
    raddr   <= UNSIGNED(ARADDR(ADDR_BITS-1 downto 0));

    -- read FSM
    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                rstate <= rdreset;
            elsif (ACLK_EN = '1') then
                rstate <= rnext;
            end if;
        end if;
    end process;

    process (rstate, ARVALID, RREADY, RVALID_t)
    begin
        case (rstate) is
        when rdidle =>
            if (ARVALID = '1') then
                rnext <= rddata;
            else
                rnext <= rdidle;
            end if;
        when rddata =>
            if (RREADY = '1' and RVALID_t = '1') then
                rnext <= rdidle;
            else
                rnext <= rddata;
            end if;
        when others =>
            rnext <= rdidle;
        end case;
    end process;

    rdata_proc : process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ACLK_EN = '1') then
                if (ar_hs = '1') then
                    rdata_data <= (others => '0');
                    case (TO_INTEGER(raddr)) is
                    when ADDR_OSR_DATA_0 =>
                        rdata_data <= RESIZE(int_osr(5 downto 0), 32);
                    when ADDR_SQUELCH_DATA_0 =>
                        rdata_data <= RESIZE(int_squelch(15 downto 0), 32);
                    when ADDR_PEAK_SHIFT_DATA_0 =>
                        rdata_data <= RESIZE(int_peak_shift(3 downto 0), 32);
                    when ADDR_LF_HUNT_DATA_0 =>
                        rdata_data <= RESIZE(int_lf_hunt(2 downto 0), 32);
                    when ADDR_LF_FRAME_DATA_0 =>
                        rdata_data <= RESIZE(int_lf_frame(2 downto 0), 32);
                    when ADDR_MID_RUN_DATA_0 =>
                        rdata_data <= RESIZE(int_mid_run(2 downto 0), 32);
                    when ADDR_SYNC_TOL_DATA_0 =>
                        rdata_data <= RESIZE(int_sync_tol(2 downto 0), 32);
                    when ADDR_WHITEN_DATA_0 =>
                        rdata_data <= RESIZE(int_whiten(7 downto 0), 32);
                    when ADDR_TEST_MODE_DATA_0 =>
                        rdata_data <= RESIZE(int_test_mode(0 downto 0), 32);
                    when ADDR_ENV_SHIFT_DATA_0 =>
                        rdata_data <= RESIZE(int_env_shift(4 downto 0), 32);
                    when ADDR_SYNC_HITS_DATA_0 =>
                        rdata_data <= RESIZE(int_sync_hits(31 downto 0), 32);
                    when ADDR_SYNC_HITS_CTRL =>
                        rdata_data(0) <= int_sync_hits_ap_vld;
                    when ADDR_FRAMES_OUT_DATA_0 =>
                        rdata_data <= RESIZE(int_frames_out(31 downto 0), 32);
                    when ADDR_FRAMES_OUT_CTRL =>
                        rdata_data(0) <= int_frames_out_ap_vld;
                    when ADDR_HDR_REJECTS_DATA_0 =>
                        rdata_data <= RESIZE(int_hdr_rejects(31 downto 0), 32);
                    when ADDR_HDR_REJECTS_CTRL =>
                        rdata_data(0) <= int_hdr_rejects_ap_vld;
                    when ADDR_VIOL_COUNT_DATA_0 =>
                        rdata_data <= RESIZE(int_viol_count(31 downto 0), 32);
                    when ADDR_VIOL_COUNT_CTRL =>
                        rdata_data(0) <= int_viol_count_ap_vld;
                    when ADDR_TEST_FRAMES_DATA_0 =>
                        rdata_data <= RESIZE(int_test_frames(31 downto 0), 32);
                    when ADDR_TEST_FRAMES_CTRL =>
                        rdata_data(0) <= int_test_frames_ap_vld;
                    when ADDR_TEST_LOST_DATA_0 =>
                        rdata_data <= RESIZE(int_test_lost(31 downto 0), 32);
                    when ADDR_TEST_LOST_CTRL =>
                        rdata_data(0) <= int_test_lost_ap_vld;
                    when ADDR_TEST_BITS_DATA_0 =>
                        rdata_data <= RESIZE(int_test_bits(31 downto 0), 32);
                    when ADDR_TEST_BITS_CTRL =>
                        rdata_data(0) <= int_test_bits_ap_vld;
                    when ADDR_TEST_ERRS_DATA_0 =>
                        rdata_data <= RESIZE(int_test_errs(31 downto 0), 32);
                    when ADDR_TEST_ERRS_CTRL =>
                        rdata_data(0) <= int_test_errs_ap_vld;
                    when ADDR_ENV_ON_SUM_DATA_0 =>
                        rdata_data <= RESIZE(int_env_on_sum(31 downto 0), 32);
                    when ADDR_ENV_ON_SUM_CTRL =>
                        rdata_data(0) <= int_env_on_sum_ap_vld;
                    when ADDR_ENV_ON_CNT_DATA_0 =>
                        rdata_data <= RESIZE(int_env_on_cnt(31 downto 0), 32);
                    when ADDR_ENV_ON_CNT_CTRL =>
                        rdata_data(0) <= int_env_on_cnt_ap_vld;
                    when ADDR_ENV_PEAK_DATA_0 =>
                        rdata_data <= RESIZE(int_env_peak(31 downto 0), 32);
                    when ADDR_ENV_PEAK_CTRL =>
                        rdata_data(0) <= int_env_peak_ap_vld;
                    when others =>
                        NULL;
                    end case;
                end if;
            end if;
        end if;
    end process;

-- ----------------------- Register logic ----------------
    osr                  <= STD_LOGIC_VECTOR(int_osr);
    squelch              <= STD_LOGIC_VECTOR(int_squelch);
    peak_shift           <= STD_LOGIC_VECTOR(int_peak_shift);
    lf_hunt              <= STD_LOGIC_VECTOR(int_lf_hunt);
    lf_frame             <= STD_LOGIC_VECTOR(int_lf_frame);
    mid_run              <= STD_LOGIC_VECTOR(int_mid_run);
    sync_tol             <= STD_LOGIC_VECTOR(int_sync_tol);
    whiten               <= STD_LOGIC_VECTOR(int_whiten);
    test_mode            <= STD_LOGIC_VECTOR(int_test_mode);
    env_shift            <= STD_LOGIC_VECTOR(int_env_shift);

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_osr(5 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_OSR_DATA_0) then
                    int_osr(5 downto 0) <= (UNSIGNED(WDATA(5 downto 0)) and wmask(5 downto 0)) or ((not wmask(5 downto 0)) and int_osr(5 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_squelch(15 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_SQUELCH_DATA_0) then
                    int_squelch(15 downto 0) <= (UNSIGNED(WDATA(15 downto 0)) and wmask(15 downto 0)) or ((not wmask(15 downto 0)) and int_squelch(15 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_peak_shift(3 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_PEAK_SHIFT_DATA_0) then
                    int_peak_shift(3 downto 0) <= (UNSIGNED(WDATA(3 downto 0)) and wmask(3 downto 0)) or ((not wmask(3 downto 0)) and int_peak_shift(3 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lf_hunt(2 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LF_HUNT_DATA_0) then
                    int_lf_hunt(2 downto 0) <= (UNSIGNED(WDATA(2 downto 0)) and wmask(2 downto 0)) or ((not wmask(2 downto 0)) and int_lf_hunt(2 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_lf_frame(2 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_LF_FRAME_DATA_0) then
                    int_lf_frame(2 downto 0) <= (UNSIGNED(WDATA(2 downto 0)) and wmask(2 downto 0)) or ((not wmask(2 downto 0)) and int_lf_frame(2 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_mid_run(2 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_MID_RUN_DATA_0) then
                    int_mid_run(2 downto 0) <= (UNSIGNED(WDATA(2 downto 0)) and wmask(2 downto 0)) or ((not wmask(2 downto 0)) and int_mid_run(2 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_sync_tol(2 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_SYNC_TOL_DATA_0) then
                    int_sync_tol(2 downto 0) <= (UNSIGNED(WDATA(2 downto 0)) and wmask(2 downto 0)) or ((not wmask(2 downto 0)) and int_sync_tol(2 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_whiten(7 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_WHITEN_DATA_0) then
                    int_whiten(7 downto 0) <= (UNSIGNED(WDATA(7 downto 0)) and wmask(7 downto 0)) or ((not wmask(7 downto 0)) and int_whiten(7 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_mode(0 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_TEST_MODE_DATA_0) then
                    int_test_mode(0 downto 0) <= (UNSIGNED(WDATA(0 downto 0)) and wmask(0 downto 0)) or ((not wmask(0 downto 0)) and int_test_mode(0 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_shift(4 downto 0) <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (w_hs = '1' and waddr = ADDR_ENV_SHIFT_DATA_0) then
                    int_env_shift(4 downto 0) <= (UNSIGNED(WDATA(4 downto 0)) and wmask(4 downto 0)) or ((not wmask(4 downto 0)) and int_env_shift(4 downto 0));
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_sync_hits <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (sync_hits_ap_vld = '1') then
                    int_sync_hits <= UNSIGNED(sync_hits);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_sync_hits_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (sync_hits_ap_vld = '1') then
                    int_sync_hits_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_SYNC_HITS_CTRL) then
                    int_sync_hits_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_frames_out <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (frames_out_ap_vld = '1') then
                    int_frames_out <= UNSIGNED(frames_out);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_frames_out_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (frames_out_ap_vld = '1') then
                    int_frames_out_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_FRAMES_OUT_CTRL) then
                    int_frames_out_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_hdr_rejects <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (hdr_rejects_ap_vld = '1') then
                    int_hdr_rejects <= UNSIGNED(hdr_rejects);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_hdr_rejects_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (hdr_rejects_ap_vld = '1') then
                    int_hdr_rejects_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_HDR_REJECTS_CTRL) then
                    int_hdr_rejects_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_viol_count <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (viol_count_ap_vld = '1') then
                    int_viol_count <= UNSIGNED(viol_count);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_viol_count_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (viol_count_ap_vld = '1') then
                    int_viol_count_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_VIOL_COUNT_CTRL) then
                    int_viol_count_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_frames <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (test_frames_ap_vld = '1') then
                    int_test_frames <= UNSIGNED(test_frames);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_frames_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (test_frames_ap_vld = '1') then
                    int_test_frames_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_TEST_FRAMES_CTRL) then
                    int_test_frames_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_lost <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (test_lost_ap_vld = '1') then
                    int_test_lost <= UNSIGNED(test_lost);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_lost_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (test_lost_ap_vld = '1') then
                    int_test_lost_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_TEST_LOST_CTRL) then
                    int_test_lost_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_bits <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (test_bits_ap_vld = '1') then
                    int_test_bits <= UNSIGNED(test_bits);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_bits_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (test_bits_ap_vld = '1') then
                    int_test_bits_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_TEST_BITS_CTRL) then
                    int_test_bits_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_errs <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (test_errs_ap_vld = '1') then
                    int_test_errs <= UNSIGNED(test_errs);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_test_errs_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (test_errs_ap_vld = '1') then
                    int_test_errs_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_TEST_ERRS_CTRL) then
                    int_test_errs_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_on_sum <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (env_on_sum_ap_vld = '1') then
                    int_env_on_sum <= UNSIGNED(env_on_sum);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_on_sum_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (env_on_sum_ap_vld = '1') then
                    int_env_on_sum_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_ENV_ON_SUM_CTRL) then
                    int_env_on_sum_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_on_cnt <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (env_on_cnt_ap_vld = '1') then
                    int_env_on_cnt <= UNSIGNED(env_on_cnt);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_on_cnt_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (env_on_cnt_ap_vld = '1') then
                    int_env_on_cnt_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_ENV_ON_CNT_CTRL) then
                    int_env_on_cnt_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_peak <= (others => '0');
            elsif (ACLK_EN = '1') then
                if (env_peak_ap_vld = '1') then
                    int_env_peak <= UNSIGNED(env_peak);
                end if;
            end if;
        end if;
    end process;

    process (ACLK)
    begin
        if (ACLK'event and ACLK = '1') then
            if (ARESET = '1') then
                int_env_peak_ap_vld <= '0';
            elsif (ACLK_EN = '1') then
                if (env_peak_ap_vld = '1') then
                    int_env_peak_ap_vld <= '1';
                elsif (ar_hs = '1' and raddr = ADDR_ENV_PEAK_CTRL) then
                    int_env_peak_ap_vld <= '0'; -- clear on read
                end if;
            end if;
        end if;
    end process;


-- ----------------------- Memory logic ------------------

end architecture behave;
