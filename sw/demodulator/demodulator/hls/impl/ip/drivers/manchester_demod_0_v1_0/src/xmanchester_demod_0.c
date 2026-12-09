// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xmanchester_demod_0.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XManchester_demod_0_CfgInitialize(XManchester_demod_0 *InstancePtr, XManchester_demod_0_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XManchester_demod_0_Set_osr(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_OSR_DATA, Data);
}

u32 XManchester_demod_0_Get_osr(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_OSR_DATA);
    return Data;
}

void XManchester_demod_0_Set_squelch(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SQUELCH_DATA, Data);
}

u32 XManchester_demod_0_Get_squelch(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SQUELCH_DATA);
    return Data;
}

void XManchester_demod_0_Set_peak_shift(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_PEAK_SHIFT_DATA, Data);
}

u32 XManchester_demod_0_Get_peak_shift(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_PEAK_SHIFT_DATA);
    return Data;
}

void XManchester_demod_0_Set_lf_hunt(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_HUNT_DATA, Data);
}

u32 XManchester_demod_0_Get_lf_hunt(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_HUNT_DATA);
    return Data;
}

void XManchester_demod_0_Set_lf_frame(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_FRAME_DATA, Data);
}

u32 XManchester_demod_0_Get_lf_frame(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_LF_FRAME_DATA);
    return Data;
}

void XManchester_demod_0_Set_mid_run(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_MID_RUN_DATA, Data);
}

u32 XManchester_demod_0_Get_mid_run(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_MID_RUN_DATA);
    return Data;
}

void XManchester_demod_0_Set_sync_tol(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_TOL_DATA, Data);
}

u32 XManchester_demod_0_Get_sync_tol(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_TOL_DATA);
    return Data;
}

void XManchester_demod_0_Set_whiten(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_WHITEN_DATA, Data);
}

u32 XManchester_demod_0_Get_whiten(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_WHITEN_DATA);
    return Data;
}

void XManchester_demod_0_Set_test_mode(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_MODE_DATA, Data);
}

u32 XManchester_demod_0_Get_test_mode(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_MODE_DATA);
    return Data;
}

void XManchester_demod_0_Set_env_shift(XManchester_demod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_demod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_SHIFT_DATA, Data);
}

u32 XManchester_demod_0_Get_env_shift(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_SHIFT_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_sync_hits(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_HITS_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_sync_hits_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_SYNC_HITS_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_frames_out(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_FRAMES_OUT_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_frames_out_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_FRAMES_OUT_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_hdr_rejects(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_HDR_REJECTS_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_hdr_rejects_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_HDR_REJECTS_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_viol_count(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_VIOL_COUNT_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_viol_count_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_VIOL_COUNT_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_test_frames(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_FRAMES_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_test_frames_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_FRAMES_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_test_lost(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_LOST_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_test_lost_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_LOST_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_test_bits(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_BITS_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_test_bits_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_BITS_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_test_errs(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_ERRS_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_test_errs_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_TEST_ERRS_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_env_on_sum(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_SUM_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_env_on_sum_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_SUM_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_env_on_cnt(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_CNT_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_env_on_cnt_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_ON_CNT_CTRL);
    return Data & 0x1;
}

u32 XManchester_demod_0_Get_env_peak(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_PEAK_DATA);
    return Data;
}

u32 XManchester_demod_0_Get_env_peak_vld(XManchester_demod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_demod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_DEMOD_0_CTRL_ADDR_ENV_PEAK_CTRL);
    return Data & 0x1;
}

