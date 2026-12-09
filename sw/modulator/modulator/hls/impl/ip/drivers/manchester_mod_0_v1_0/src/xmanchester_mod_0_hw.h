// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// ctrl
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

#define XMANCHESTER_MOD_0_CTRL_ADDR_OSR_DATA       0x10
#define XMANCHESTER_MOD_0_CTRL_BITS_OSR_DATA       6
#define XMANCHESTER_MOD_0_CTRL_ADDR_TX_AMP_DATA    0x18
#define XMANCHESTER_MOD_0_CTRL_BITS_TX_AMP_DATA    15
#define XMANCHESTER_MOD_0_CTRL_ADDR_WHITEN_DATA    0x20
#define XMANCHESTER_MOD_0_CTRL_BITS_WHITEN_DATA    8
#define XMANCHESTER_MOD_0_CTRL_ADDR_TEST_MODE_DATA 0x28
#define XMANCHESTER_MOD_0_CTRL_BITS_TEST_MODE_DATA 1
#define XMANCHESTER_MOD_0_CTRL_ADDR_TEST_LEN_DATA  0x30
#define XMANCHESTER_MOD_0_CTRL_BITS_TEST_LEN_DATA  16
#define XMANCHESTER_MOD_0_CTRL_ADDR_TEST_GAP_DATA  0x38
#define XMANCHESTER_MOD_0_CTRL_BITS_TEST_GAP_DATA  32
#define XMANCHESTER_MOD_0_CTRL_ADDR_TX_FRAMES_DATA 0x40
#define XMANCHESTER_MOD_0_CTRL_BITS_TX_FRAMES_DATA 32
#define XMANCHESTER_MOD_0_CTRL_ADDR_TX_FRAMES_CTRL 0x44

