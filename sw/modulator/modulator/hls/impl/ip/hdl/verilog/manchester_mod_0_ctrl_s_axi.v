// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
`timescale 1ns/1ps
(* DowngradeIPIdentifiedWarnings="yes" *) module manchester_mod_0_ctrl_s_axi
#(parameter
    C_S_AXI_ADDR_WIDTH = 7,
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
    output wire [14:0]                   tx_amp,
    output wire [7:0]                    whiten,
    output wire [0:0]                    test_mode,
    output wire [15:0]                   test_len,
    output wire [31:0]                   test_gap,
    input  wire [31:0]                   tx_frames,
    input  wire                          tx_frames_ap_vld
);
//------------------------Address Info-------------------
// Protocol Used: ap_ctrl_none
//
// 0x00 : reserved
// 0x04 : reserved
// 0x08 : reserved
// 0x0c : reserved
// 0x10 : Data signal of osr
//        bit 5~0 - osr[5:0] (Read/Write)
//        others  - reserved
// 0x14 : reserved
// 0x18 : Data signal of tx_amp
//        bit 14~0 - tx_amp[14:0] (Read/Write)
//        others   - reserved
// 0x1c : reserved
// 0x20 : Data signal of whiten
//        bit 7~0 - whiten[7:0] (Read/Write)
//        others  - reserved
// 0x24 : reserved
// 0x28 : Data signal of test_mode
//        bit 0  - test_mode[0] (Read/Write)
//        others - reserved
// 0x2c : reserved
// 0x30 : Data signal of test_len
//        bit 15~0 - test_len[15:0] (Read/Write)
//        others   - reserved
// 0x34 : reserved
// 0x38 : Data signal of test_gap
//        bit 31~0 - test_gap[31:0] (Read/Write)
// 0x3c : reserved
// 0x40 : Data signal of tx_frames
//        bit 31~0 - tx_frames[31:0] (Read)
// 0x44 : Control signal of tx_frames
//        bit 0  - tx_frames_ap_vld (Read/COR)
//        others - reserved
// (SC = Self Clear, COR = Clear on Read, TOW = Toggle on Write, COH = Clear on Handshake)

//------------------------Parameter----------------------
localparam
    ADDR_OSR_DATA_0       = 7'h10,
    ADDR_OSR_CTRL         = 7'h14,
    ADDR_TX_AMP_DATA_0    = 7'h18,
    ADDR_TX_AMP_CTRL      = 7'h1c,
    ADDR_WHITEN_DATA_0    = 7'h20,
    ADDR_WHITEN_CTRL      = 7'h24,
    ADDR_TEST_MODE_DATA_0 = 7'h28,
    ADDR_TEST_MODE_CTRL   = 7'h2c,
    ADDR_TEST_LEN_DATA_0  = 7'h30,
    ADDR_TEST_LEN_CTRL    = 7'h34,
    ADDR_TEST_GAP_DATA_0  = 7'h38,
    ADDR_TEST_GAP_CTRL    = 7'h3c,
    ADDR_TX_FRAMES_DATA_0 = 7'h40,
    ADDR_TX_FRAMES_CTRL   = 7'h44,
    WRIDLE                = 2'd0,
    WRDATA                = 2'd1,
    WRRESP                = 2'd2,
    WRRESET               = 2'd3,
    RDIDLE                = 2'd0,
    RDDATA                = 2'd1,
    RDRESET               = 2'd2,
    ADDR_BITS                = 7;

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
    reg  [14:0]                   int_tx_amp = 'b0;
    reg  [7:0]                    int_whiten = 'b0;
    reg  [0:0]                    int_test_mode = 'b0;
    reg  [15:0]                   int_test_len = 'b0;
    reg  [31:0]                   int_test_gap = 'b0;
    reg                           int_tx_frames_ap_vld;
    reg  [31:0]                   int_tx_frames = 'b0;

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
                ADDR_TX_AMP_DATA_0: begin
                    rdata <= int_tx_amp[14:0];
                end
                ADDR_WHITEN_DATA_0: begin
                    rdata <= int_whiten[7:0];
                end
                ADDR_TEST_MODE_DATA_0: begin
                    rdata <= int_test_mode[0:0];
                end
                ADDR_TEST_LEN_DATA_0: begin
                    rdata <= int_test_len[15:0];
                end
                ADDR_TEST_GAP_DATA_0: begin
                    rdata <= int_test_gap[31:0];
                end
                ADDR_TX_FRAMES_DATA_0: begin
                    rdata <= int_tx_frames[31:0];
                end
                ADDR_TX_FRAMES_CTRL: begin
                    rdata[0] <= int_tx_frames_ap_vld;
                end
            endcase
        end
    end
end


//------------------------Register logic-----------------
assign osr       = int_osr;
assign tx_amp    = int_tx_amp;
assign whiten    = int_whiten;
assign test_mode = int_test_mode;
assign test_len  = int_test_len;
assign test_gap  = int_test_gap;
// int_osr[5:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_osr[5:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_OSR_DATA_0)
            int_osr[5:0] <= (WDATA[31:0] & wmask) | (int_osr[5:0] & ~wmask);
    end
end

// int_tx_amp[14:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_tx_amp[14:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_TX_AMP_DATA_0)
            int_tx_amp[14:0] <= (WDATA[31:0] & wmask) | (int_tx_amp[14:0] & ~wmask);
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

// int_test_len[15:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_test_len[15:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_TEST_LEN_DATA_0)
            int_test_len[15:0] <= (WDATA[31:0] & wmask) | (int_test_len[15:0] & ~wmask);
    end
end

// int_test_gap[31:0]
always @(posedge ACLK) begin
    if (ARESET)
        int_test_gap[31:0] <= 0;
    else if (ACLK_EN) begin
        if (w_hs && waddr == ADDR_TEST_GAP_DATA_0)
            int_test_gap[31:0] <= (WDATA[31:0] & wmask) | (int_test_gap[31:0] & ~wmask);
    end
end

// int_tx_frames
always @(posedge ACLK) begin
    if (ARESET)
        int_tx_frames <= 0;
    else if (ACLK_EN) begin
        if (tx_frames_ap_vld)
            int_tx_frames <= tx_frames;
    end
end

// int_tx_frames_ap_vld
always @(posedge ACLK) begin
    if (ARESET)
        int_tx_frames_ap_vld <= 1'b0;
    else if (ACLK_EN) begin
        if (tx_frames_ap_vld)
            int_tx_frames_ap_vld <= 1'b1;
        else if (ar_hs && raddr == ADDR_TX_FRAMES_CTRL)
            int_tx_frames_ap_vld <= 1'b0; // clear on read
    end
end


//------------------------Memory logic-------------------

endmodule
