// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
// ctrl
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

#define XMANCHESTER_DEMOD_0_CTRL_ADDR_OSR_DATA         0x010
#define XMANCHESTER_DEMOD_0_CTRL_BITS_OSR_DATA         6
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_SQUELCH_DATA     0x018
#define XMANCHESTER_DEMOD_0_CTRL_BITS_SQUELCH_DATA     16
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_PEAK_SHIFT_DATA  0x020
#define XMANCHESTER_DEMOD_0_CTRL_BITS_PEAK_SHIFT_DATA  4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_HUNT_DATA     0x028
#define XMANCHESTER_DEMOD_0_CTRL_BITS_LF_HUNT_DATA     3
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_FRAME_DATA    0x030
#define XMANCHESTER_DEMOD_0_CTRL_BITS_LF_FRAME_DATA    3
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_MID_RUN_DATA     0x038
#define XMANCHESTER_DEMOD_0_CTRL_BITS_MID_RUN_DATA     3
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_TOL_DATA    0x040
#define XMANCHESTER_DEMOD_0_CTRL_BITS_SYNC_TOL_DATA    3
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_WHITEN_DATA      0x048
#define XMANCHESTER_DEMOD_0_CTRL_BITS_WHITEN_DATA      8
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_MODE_DATA   0x050
#define XMANCHESTER_DEMOD_0_CTRL_BITS_TEST_MODE_DATA   1
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_SHIFT_DATA   0x058
#define XMANCHESTER_DEMOD_0_CTRL_BITS_ENV_SHIFT_DATA   5
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_HITS_DATA   0x060
#define XMANCHESTER_DEMOD_0_CTRL_BITS_SYNC_HITS_DATA   32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_HITS_CTRL   0x064
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_FRAMES_OUT_DATA  0x070
#define XMANCHESTER_DEMOD_0_CTRL_BITS_FRAMES_OUT_DATA  32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_FRAMES_OUT_CTRL  0x074
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_HDR_REJECTS_DATA 0x080
#define XMANCHESTER_DEMOD_0_CTRL_BITS_HDR_REJECTS_DATA 32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_HDR_REJECTS_CTRL 0x084
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_VIOL_COUNT_DATA  0x090
#define XMANCHESTER_DEMOD_0_CTRL_BITS_VIOL_COUNT_DATA  32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_VIOL_COUNT_CTRL  0x094
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_FRAMES_DATA 0x0a0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_TEST_FRAMES_DATA 32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_FRAMES_CTRL 0x0a4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_LOST_DATA   0x0b0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_TEST_LOST_DATA   32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_LOST_CTRL   0x0b4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_BITS_DATA   0x0c0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_TEST_BITS_DATA   32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_BITS_CTRL   0x0c4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_ERRS_DATA   0x0d0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_TEST_ERRS_DATA   32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_ERRS_CTRL   0x0d4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_SUM_DATA  0x0e0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_ENV_ON_SUM_DATA  32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_SUM_CTRL  0x0e4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_CNT_DATA  0x0f0
#define XMANCHESTER_DEMOD_0_CTRL_BITS_ENV_ON_CNT_DATA  32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_CNT_CTRL  0x0f4
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_PEAK_DATA    0x100
#define XMANCHESTER_DEMOD_0_CTRL_BITS_ENV_PEAK_DATA    32
#define XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_PEAK_CTRL    0x104

