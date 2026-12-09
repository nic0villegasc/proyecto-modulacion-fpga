// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
`timescale 1ns/1ps
(* DowngradeIPIdentifiedWarnings="yes" *) module manchester_demod_0_ctrl_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 9,
    C_S_AXI_DATA_WIDTH = 32
)(
    input  wire                          ACLK,
    input  wire                          ARESET,
    input  wire                          ACLK_EN,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] AWADDR,
    input  wire                          AWVALID,
    output wire                          AWREADY,
    input  wire [C_S_AXI_DATA_WIDTH-1:0] WDATA,
    input  wire [C_S_AXI_DATA_WIDTH/8-1:0] WSTRB,
    input  wire                          WVALID,
    output wire                          WREADY,
    output wire [1:0]                    BRESP,
    output wire                          BVALID,
    input  wire                          BREADY,
    input  wire [C_S_AXI_ADDR_WIDTH-1:0] ARADDR,
    input  wire                          ARVALID,
    output wire                          ARREADY,
    output wire [C_S_AXI_DATA_WIDTH-1:0] RDATA,
    output wire [1:0]                    RRESP,
    output wire                          RVALID,
    input  wire                          RREADY,
    output wire [5:0]                    osr,
    output wire [15:0]                   squelch,
    output wire [3:0]                    peak_shift,
    output wire [2:0]                    lf_hunt,
    output wire [2:0]                    lf_frame,
    output wire [2:0]                    mid_run,
    output wire [2:0]                    sync_tol,
    output wire [7:0]                    whiten,
    output wire [0:0]                    test_mode,
    output wire [4:0]                    env_shift,
    input  wire [31:0]                   sync_hits,
    input  wire                          sync_hits_ap_vld,
    input  wire [31:0]                   frames_out,
    input  wire                          frames_out_ap_vld,
    input  wire [31:0]                   hdr_rejects,
    input  wire                          hdr_rejects_ap_vld,
    input  wire [31:0]                   viol_count,
    input  wire                          viol_count_ap_vld,
    input  wire [31:0]                   test_frames,
    input  wire                          test_frames_ap_vld,
    input  wire [31:0]                   test_lost,
    input  wire                          test_lost_ap_vld,
    input  wire [31:0]                   test_bits,
    input  wire                          test_bits_ap_vld,
    input  wire [31:0]                   test_errs,
    input  wire                          test_errs_ap_vld,
    input  wire [31:0]                   env_on_sum,
    input  wire                          env_on_sum_ap_vld,
    input  wire [31:0]                   env_on_cnt,
    input  wire                          env_on_cnt_ap_vld,
    input  wire [31:0]                   env_peak,
    input  wire                          env_peak_ap_vld
);
//------------------------Address Info-------------------
// Protocol Used: ap_ctrl_none
//
// 0x000 : reserved
// 0x004 : reserved
// 0x008 : reserved
// 0x00c : reserved
// 0x010 : Data signal of osr
//         bit 5~0 - osr[5:0] (Read/Write)
//         others  - reserved
// 0x014 : reserved
// 0x018 : Data signal of squelch
//         bit 15~0 - squelch[15:0] (Read/Write)
//         others   - reserved
// 0x01c : reserved
// 0x020 : Data signal of peak_shift
//         bit 3~0 - peak_shift[3:0] (Read/Write)
//         others  - reserved
// 0x024 : reserved
// 0x028 : Data signal of lf_hunt
//         bit 2~0 - lf_hunt[2:0] (Read/Write)
//         others  - reserved
// 0x02c : reserved
// 0x030 : Data signal of lf_frame
//         bit 2~0 - lf_frame[2:0] (Read/Write)
//         others  - reserved
// 0x034 : reserved
// 0x038 : Data signal of mid_run
//         bit 2~0 - mid_run[2:0] (Read/Write)
//         others  - reserved
// 0x03c : reserved
// 0x040 : Data signal of sync_tol
//         bit 2~0 - sync_tol[2:0] (Read/Write)
//         others  - reserved
// 0x044 : reserved
// 0x048 : Data signal of whiten
//         bit 7~0 - whiten[7:0] (Read/Write)
//         others  - reserved
// 0x04c : reserved
// 0x050 : Data signal of test_mode
//         bit 0  - test_mode[0] (Read/Write)
//         others - reserved
// 0x054 : reserved
// 0x058 : Data signal of env_shift
//         bit 4~0 - env_shift[4:0] (Read/Write)
//         others  - reserved
// 0x05c : reserved
// 0x060 : Data signal of sync_hits
//         bit 31~0 - sync_hits[31:0] (Read)
// 0x064 : Control signal of sync_hits
//         bit 0  - sync_hits_ap_vld (Read/COR)
//         others - reserved
// 0x070 : Data signal of frames_out
//         bit 31~0 - frames_out[31:0] (Read)
// 0x074 : Control signal of frames_out
//         bit 0  - frames_out_ap_vld (Read/COR)
//         others - reserved
// 0x080 : Data signal of hdr_rejects
//         bit 31~0 - hdr_rejects[31:0] (Read)
// 0x084 : Control signal of hdr_rejects
//         bit 0  - hdr_rejects_ap_vld (Read/COR)
//         others - reserved
// 0x090 : Data signal of viol_count
//         bit 31~0 - viol_count[31:0] (Read)
// 0x094 : Control signal of viol_count
//         bit 0  - viol_count_ap_vld (Read/COR)
//         others - reserved
// 0x0a0 : Data signal of test_frames
//         bit 31~0 - test_frames[31:0] (Read)
// 0x0a4 : Control signal of test_frames
//         bit 0  - test_frames_ap_vld (Read/COR)
//         others - reserved
// 0x0b0 : Data signal of test_lost
//         bit 31~0 - test_lost[31:0] (Read)
// 0x0b4 : Control signal of test_lost
//         bit 0  - test_lost_ap_vld (Read/COR)
//         others - reserved
// 0x0c0 : Data signal of test_bits
//         bit 31~0 - test_bits[31:0] (Read)
// 0x0c4 : Control signal of test_bits
//         bit 0  - test_bits_ap_vld (Read/COR)
//         others - reserved
// 0x0d0 : Data signal of test_errs
//         bit 31~0 - test_errs[31:0] (Read)
// 0x0d4 : Control signal of test_errs
//         bit 0  - test_errs_ap_vld (Read/COR)
//         others - reserved
// 0x0e0 : Data signal of env_on_sum
//         bit 31~0 - env_on_sum[31:0] (Read)
// 0x0e4 : Control signal of env_on_sum
//         bit 0  - env_on_sum_ap_vld (Read/COR)
//         others - reserved
// 0x0f0 : Data signal of env_on_cnt
//         bit 31~0 - env_on_cnt[31:0] (Read)
// 0x0f4 : Control signal of env_on_cnt
//         bit 0  - env_on_cnt_ap_vld (Read/COR)
//         others - reserved
// 0x100 : Data signal of env_peak
//         bit 31~0 - env_peak[31:0] (Read)
// 0x104 : Control signal of env_peak
//         bit 0  - env_peak_ap_vld (Read/COR)
//         others - reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_OSR_DATA_0         = 9'h010,
    ADDR_OSR_CTRL           = 9'h014,
    ADDR_SQUELCH_DATA_0     = 9'h018,
    ADDR_SQUELCH_CTRL       = 9'h01c,
    ADDR_PEAK_SHIFT_DATA_0  = 9'h020,
    ADDR_PEAK_SHIFT_CTRL    = 9'h024,
    ADDR_LF_HUNT_DATA_0     = 9'h028,
    ADDR_LF_HUNT_CTRL       = 9'h02c,
    ADDR_LF_FRAME_DATA_0    = 9'h030,
    ADDR_LF_FRAME_CTRL      = 9'h034,
    ADDR_MID_RUN_DATA_0     = 9'h038,
    ADDR_MID_RUN_CTRL       = 9'h03c,
    ADDR_SYNC_TOL_DATA_0    = 9'h040,
    ADDR_SYNC_TOL_CTRL      = 9'h044,
    ADDR_WHITEN_DATA_0      = 9'h048,
    ADDR_WHITEN_CTRL        = 9'h04c,
    ADDR_TEST_MODE_DATA_0   = 9'h050,
    ADDR_TEST_MODE_CTRL     = 9'h054,
    ADDR_ENV_SHIFT_DATA_0   = 9'h058,
    ADDR_ENV_SHIFT_CTRL     = 9'h05c,
    ADDR_SYNC_HITS_DATA_0   = 9'h060,
    ADDR_SYNC_HITS_CTRL     = 9'h064,
    ADDR_FRAMES_OUT_DATA_0  = 9'h070,
    ADDR_FRAMES_OUT_CTRL    = 9'h074,
    ADDR_HDR_REJECTS_DATA_0 = 9'h080,
    ADDR_HDR_REJECTS_CTRL   = 9'h084,
    ADDR_VIOL_COUNT_DATA_0  = 9'h090,
    ADDR_VIOL_COUNT_CTRL    = 9'h094,
    ADDR_TEST_FRAMES_DATA_0 = 9'h0a0,
    ADDR_TEST_FRAMES_CTRL   = 9'h0a4,
    ADDR_TEST_LOST_DATA_0   = 9'h0b0,
    ADDR_TEST_LOST_CTRL     = 9'h0b4,
    ADDR_TEST_BITS_DATA_0   = 9'h0c0,
    ADDR_TEST_BITS_CTRL     = 9'h0c4,
    ADDR_TEST_ERRS_DATA_0   = 9'h0d0,
    ADDR_TEST_ERRS_CTRL     = 9'h0d4,
    ADDR_ENV_ON_SUM_DATA_0  = 9'h0e0,
    ADDR_ENV_ON_SUM_CTRL    = 9'h0e4,
    ADDR_ENV_ON_CNT_DATA_0  = 9'h0f0,
    ADDR_ENV_ON_CNT_CTRL    = 9'h0f4,
    ADDR_ENV_PEAK_DATA_0    = 9'h100,
    ADDR_ENV_PEAK_CTRL      = 9'h104,
    WRIDLE                  = 2'd0,
    WRDATA                  = 2'd1,
    WRRESP                  = 2'd2,
    WRRESET                 = 2'd3,
    RDIDLE                  = 2'd0,
    RDDATA                  = 2'd1,
    RDRESET                 = 2'd2,
    ADDR_BITS                = 9;

//------------------------Local signal-------------------
    reg  [1:0]                    wstate = WRRESET;
    reg  [1:0]                    wnext;
    reg  [ADDR_BITS-1:0]          waddr;
    wire [C_S_AXI_DATA_WIDTH-1:0] wmask;
    wire                          aw_hs;
    wire                          w_hs;
    reg  [1:0]                    rstate = RDRESET;
    reg  [1:0]                    rnext;
    reg  [C_S_AXI_DATA_WIDTH-1:0] rdata;
    wire                          ar_hs;
    wire [ADDR_BITS-1:0]          raddr;
    // internal registers
    reg  [5:0]                    int_osr = 'b0;
    reg  [15:0]                   int_squelch = 'b0;
    reg  [3:0]                    int_peak_shift = 'b0;
    reg  [2:0]                    int_lf_hunt = 'b0;
    reg  [2:0]                    int_lf_frame = 'b0;
    reg  [2:0]                    int_mid_run = 'b0;
    reg  [2:0]                    int_sync_tol = 'b0;
    reg  [7:0]                    int_whiten = 'b0;
    reg  [0:0]                    int_test_mode = 'b0;
    reg  [4:0]                    int_env_shift = 'b0;
    reg                           int_sync_hits_ap_vld;
    reg  [31:0]                   int_sync_hits = 'b0;
    reg                           int_frames_out_ap_vld;
    reg  [31:0]                   int_frames_out = 'b0;
    reg                           int_hdr_rejects_ap_vld;
    reg  [31:0]                   int_hdr_rejects = 'b0;
    reg                           int_viol_count_ap_vld;
    reg  [31:0]                   int_viol_count = 'b0;
    reg                           int_test_frames_ap_vld;
    reg  [31:0]                   int_test_frames = 'b0;
    reg                           int_test_lost_ap_vld;
    reg  [31:0]                   int_test_lost = 'b0;
    reg                           int_test_bits_ap_vld;
    reg  [31:0]                   int_test_bits = 'b0;
    reg                           int_test_errs_ap_vld;
    reg  [31:0]                   int_test_errs = 'b0;
    reg                           int_env_on_sum_ap_vld;
    reg  [31:0]                   int_env_on_sum = 'b0;
    reg                           int_env_on_cnt_ap_vld;
    reg  [31:0]                   int_env_on_cnt = 'b0;
    reg                           int_env_peak_ap_vld;
    reg  [31:0]                   int_env_peak = 'b0;

//------------------------Instantiation------------------


//------------------------AXI write fsm------------------
assign AWREADY = (wstate == WRIDLE);
assign WREADY  = (wstate == WRDATA);
assign BVALID  = (wstate == WRRESP);
assign BRESP   = 2'b00;  // OKAY
assign wmask   = { {8{WSTRB[3]}}, {8{WSTRB[2]}}, {8{WSTRB[1]}}, {8{WSTRB[0]}} };
assign aw_hs   = AWVALID & AWREADY;
assign w_hs    = WVALID & WREADY;

// wstate
always @(posedge ACLK) begin
    if (ARESET)
        wstate <= WRRESET;
    else if (ACLK_EN)
        wstate <= wnext;
end

// wnext
always @(*) begin
    case (wstate)
        WRIDLE:
            if (AWVALID)
                wnext = WRDATA;
            else
                wnext = WRIDLE;
        WRDATA:
            if (WVALID)
                wnext = WRRESP;
            else
                wnext = WRDATA;
        WRRESP:
            if (BREADY & BVALID)
                wnext = WRIDLE;
            else
                wnext = WRRESP;
        default:
            wnext = WRIDLE;
    endcase
end

// waddr
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (aw_hs)
            waddr <= {AWADDR[ADDR_BITS-1:2], {2{1'b0}}};
    end
end

//------------------------AXI read fsm-------------------
assign ARREADY = (rstate == RDIDLE);
assign RDATA   = rdata;
assign RRESP   = 2'b00;  // OKAY
assign RVALID  = (rstate == RDDATA);
assign ar_hs   = ARVALID & ARREADY;
assign raddr   = ARADDR[ADDR_BITS-1:0];

// rstate
always @(posedge ACLK) begin
    if (ARESET)
        rstate <= RDRESET;
    else if (ACLK_EN)
        rstate <= rnext;
end

// rnext
always @(*) begin
    case (rstate)
        RDIDLE:
            if (ARVALID)
                rnext = RDDATA;
            else
                rnext = RDIDLE;
        RDDATA:
            if (RREADY & RVALID)
                rnext = RDIDLE;
            else
                rnext = RDDATA;
        default:
            rnext = RDIDLE;
    endcase
end

// rdata
always @(posedge ACLK) begin
    if (ACLK_EN) begin
        if (ar_hs) begin
            rdata <= 'b0;
            case (raddr)
                ADDR_OSR_DATA_0: begin
                    rdata <= int_osr[5:0];
                end
                ADDR_SQUELCH_DATA_0: begin
                    rdata <= int_squelch[15:0];
                end
                ADDR_PEAK_SHIFT_DATA_0: begin
                    rdata <= int_peak_shift[3:0];
                end
                ADDR_LF_HUNT_DATA_0: begin
                    rdata <= int_lf_hunt[2:0];
                end
                ADDR_LF_FRAME_DATA_0: begin
                    rdata <= int_lf_frame[2:0];
                end
                ADDR_MID_RUN_DATA_0: begin
                    rdata <= int_mid_run[2:0];
                end
                ADDR_SYNC_TOL_DATA_0: begin
                    rdata <= int_sync_tol[2:0];
                end
                ADDR_WHITEN_DATA_0: begin
                    rdata <= int_whiten[7:0];
                end
                ADDR_TEST_MODE_DATA_0: begin
                    rdata <= int_test_mode[0:0];
                end
                ADDR_ENV_SHIFT_DATA_0: begin
                    rdata <= int_env_shift[4:0];
                end
                ADDR_SYNC_HITS_DATA_0: begin
                    rdata <= int_sync_hits[31:0];
                end
                ADDR_SYNC_HITS_CTRL: begin
                    rdata[0] <= int_sync_hits_ap_vld;
                end
                ADDR_FRAMES_OUT_DATA_0: begin
                    rdata <= int_frames_out[31:0];
                end
                ADDR_FRAMES_OUT_CTRL: begin
                    rdata[0] <= int_frames_out_ap_vld;
                end
                ADDR_HDR_REJECTS_DATA_0: begin
                    rdata <= int_hdr_rejects[31:0];
                end
                ADDR_HDR_REJECTS_CTRL: begin
                    rdata[0] <= int_hdr_rejects_ap_vld;
                end
                ADDR_VIOL_COUNT_DATA_0: begin
                    rdata <= int_viol_count[31:0];
                end
                ADDR_VIOL_COUNT_CTRL: begin
                    rdata[0] <= int_viol_count_ap_vld;
                end
                ADDR_TEST_FRAMES_DATA_0: begin
                    rdata <= int_test_frames[31:0];
                end
                ADDR_TEST_FRAMES_CTRL: begin
                    rdata[0] <= int_test_frames_ap_vld;
                end
                ADDR_TEST_LOST_DATA_0: begin
                    rdata <= int_test_lost[31:0];
                end
                ADDR_TEST_LOST_CTRL: begin
                    rdata[0] <= int_test_lost_ap_vld;
                end
                ADDR_TEST_BITS_DATA_0: begin
                    rdata <= int_test_bits[31:0];
                end
                ADDR_TEST_BITS_CTRL: begin
                    rdata[0] <= int_test_bits_ap_vld;
                end
                ADDR_TEST_ERRS_DATA_0: begin
                    rdata <= int_test_errs[31:0];
                end
                ADDR_TEST_ERRS_CTRL: begin
                    rdata[0] <= int_test_errs_ap_vld;
                end
                ADDR_ENV_ON_SUM_DATA_0: begin
                    rdata <= int_env_on_sum[31:0];
                end
                ADDR_ENV_ON_SUM_CTRL: begin
                    rdata[0] <= int_env_on_sum_ap_vld;
                end
                ADDR_ENV_ON_CNT_DATA_0: begin
                    rdata <= int_env_on_cnt[31:0];
                end
                ADDR_ENV_ON_CNT_CTRL: begin
                    rdata[0] <= int_env_on_cnt_ap_vld;
                end
                ADDR_ENV_PEAK_DATA_0: begin
                    rdata <= int_env_peak[31:0];
                end
                ADDR_ENV_PEAK_CTRL: begin
                    rdata[0] <= int_env_peak_ap_vld;
                end
            endcase
        end
    end
end


//------------------------Register logic-----------------
assign osr        = int_osr;
assign squelch    = int_squelch;
assign peak_shift = int_peak_shift;
assign lf_hunt    = int_lf_hunt;
assign lf_frame   = int_lf_frame;
assign mid_run    = int_mid_run;
assign sync_tol   = int_sync_tol;
assign whiten     = int_whiten;
assign test_mode  = int_test_mode;
assign env_shift  = int_env_shift;
// int_osr[5:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osr[5:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSR_DATA_0)
            int_osr[5:0] <= (WDATA[31:0] & wmask) | (int_osr[5:0] & ~wmask);
    end
end

// int_squelch[15:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_squelch[15:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_SQUELCH_DATA_0)
            int_squelch[15:0] <= (WDATA[31:0] & wmask) | (int_squelch[15:0] & ~wmask);
    end
end

// int_peak_shift[3:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_peak_shift[3:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_PEAK_SHIFT_DATA_0)
            int_peak_shift[3:0] <= (WDATA[31:0] & wmask) | (int_peak_shift[3:0] & ~wmask);
    end
end

// int_lf_hunt[2:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lf_hunt[2:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LF_HUNT_DATA_0)
            int_lf_hunt[2:0] <= (WDATA[31:0] & wmask) | (int_lf_hunt[2:0] & ~wmask);
    end
end

// int_lf_frame[2:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_lf_frame[2:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_LF_FRAME_DATA_0)
            int_lf_frame[2:0] <= (WDATA[31:0] & wmask) | (int_lf_frame[2:0] & ~wmask);
    end
end

// int_mid_run[2:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_mid_run[2:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_MID_RUN_DATA_0)
            int_mid_run[2:0] <= (WDATA[31:0] & wmask) | (int_mid_run[2:0] & ~wmask);
    end
end

// int_sync_tol[2:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_sync_tol[2:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_SYNC_TOL_DATA_0)
            int_sync_tol[2:0] <= (WDATA[31:0] & wmask) | (int_sync_tol[2:0] & ~wmask);
    end
end

// int_whiten[7:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_whiten[7:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_WHITEN_DATA_0)
            int_whiten[7:0] <= (WDATA[31:0] & wmask) | (int_whiten[7:0] & ~wmask);
    end
end

// int_test_mode[0:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_test_mode[0:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_TEST_MODE_DATA_0)
            int_test_mode[0:0] <= (WDATA[31:0] & wmask) | (int_test_mode[0:0] & ~wmask);
    end
end

// int_env_shift[4:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_env_shift[4:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_ENV_SHIFT_DATA_0)
            int_env_shift[4:0] <= (WDATA[31:0] & wmask) | (int_env_shift[4:0] & ~wmask);
    end
end

// int_sync_hits
always @(posedge ACLK) begin
    if (ARESET)
        int_sync_hits <= 0;
    else if (ACLK_EN) begin
        if (sync_hits_ap_vld)
            int_sync_hits <= sync_hits;
    end
end

// int_sync_hits_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_sync_hits_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (sync_hits_ap_vld)
            int_sync_hits_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_SYNC_HITS_CTRL)
            int_sync_hits_ap_vld <= 1'b0; // clear on read
    end
end

// int_frames_out
always @(posedge ACLK) begin
    if (ARESET)
        int_frames_out <= 0;
    else if (ACLK_EN) begin
        if (frames_out_ap_vld)
            int_frames_out <= frames_out;
    end
end

// int_frames_out_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_frames_out_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (frames_out_ap_vld)
            int_frames_out_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_FRAMES_OUT_CTRL)
            int_frames_out_ap_vld <= 1'b0; // clear on read
    end
end

// int_hdr_rejects
always @(posedge ACLK) begin
    if (ARESET)
        int_hdr_rejects <= 0;
    else if (ACLK_EN) begin
        if (hdr_rejects_ap_vld)
            int_hdr_rejects <= hdr_rejects;
    end
end

// int_hdr_rejects_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_hdr_rejects_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (hdr_rejects_ap_vld)
            int_hdr_rejects_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_HDR_REJECTS_CTRL)
            int_hdr_rejects_ap_vld <= 1'b0; // clear on read
    end
end

// int_viol_count
always @(posedge ACLK) begin
    if (ARESET)
        int_viol_count <= 0;
    else if (ACLK_EN) begin
        if (viol_count_ap_vld)
            int_viol_count <= viol_count;
    end
end

// int_viol_count_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_viol_count_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (viol_count_ap_vld)
            int_viol_count_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_VIOL_COUNT_CTRL)
            int_viol_count_ap_vld <= 1'b0; // clear on read
    end
end

// int_test_frames
always @(posedge ACLK) begin
    if (ARESET)
        int_test_frames <= 0;
    else if (ACLK_EN) begin
        if (test_frames_ap_vld)
            int_test_frames <= test_frames;
    end
end

// int_test_frames_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_test_frames_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (test_frames_ap_vld)
            int_test_frames_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_TEST_FRAMES_CTRL)
            int_test_frames_ap_vld <= 1'b0; // clear on read
    end
end

// int_test_lost
always @(posedge ACLK) begin
    if (ARESET)
        int_test_lost <= 0;
    else if (ACLK_EN) begin
        if (test_lost_ap_vld)
            int_test_lost <= test_lost;
    end
end

// int_test_lost_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_test_lost_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (test_lost_ap_vld)
            int_test_lost_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_TEST_LOST_CTRL)
            int_test_lost_ap_vld <= 1'b0; // clear on read
    end
end

// int_test_bits
always @(posedge ACLK) begin
    if (ARESET)
        int_test_bits <= 0;
    else if (ACLK_EN) begin
        if (test_bits_ap_vld)
            int_test_bits <= test_bits;
    end
end

// int_test_bits_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_test_bits_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (test_bits_ap_vld)
            int_test_bits_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_TEST_BITS_CTRL)
            int_test_bits_ap_vld <= 1'b0; // clear on read
    end
end

// int_test_errs
always @(posedge ACLK) begin
    if (ARESET)
        int_test_errs <= 0;
    else if (ACLK_EN) begin
        if (test_errs_ap_vld)
            int_test_errs <= test_errs;
    end
end

// int_test_errs_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_test_errs_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (test_errs_ap_vld)
            int_test_errs_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_TEST_ERRS_CTRL)
            int_test_errs_ap_vld <= 1'b0; // clear on read
    end
end

// int_env_on_sum
always @(posedge ACLK) begin
    if (ARESET)
        int_env_on_sum <= 0;
    else if (ACLK_EN) begin
        if (env_on_sum_ap_vld)
            int_env_on_sum <= env_on_sum;
    end
end

// int_env_on_sum_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_env_on_sum_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (env_on_sum_ap_vld)
            int_env_on_sum_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_ENV_ON_SUM_CTRL)
            int_env_on_sum_ap_vld <= 1'b0; // clear on read
    end
end

// int_env_on_cnt
always @(posedge ACLK) begin
    if (ARESET)
        int_env_on_cnt <= 0;
    else if (ACLK_EN) begin
        if (env_on_cnt_ap_vld)
            int_env_on_cnt <= env_on_cnt;
    end
end

// int_env_on_cnt_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_env_on_cnt_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (env_on_cnt_ap_vld)
            int_env_on_cnt_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_ENV_ON_CNT_CTRL)
            int_env_on_cnt_ap_vld <= 1'b0; // clear on read
    end
end

// int_env_peak
always @(posedge ACLK) begin
    if (ARESET)
        int_env_peak <= 0;
    else if (ACLK_EN) begin
        if (env_peak_ap_vld)
            int_env_peak <= env_peak;
    end
end

// int_env_peak_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_env_peak_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (env_peak_ap_vld)
            int_env_peak_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_ENV_PEAK_CTRL)
            int_env_peak_ap_vld <= 1'b0; // clear on read
    end
end


//------------------------Memory logic-------------------

endmodule
