// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
/***************************** Include Files *********************************/
#include "xmanchester_mod_0.h"

/************************** Function Implementation *************************/
#ifndef __linux__
int XManchester_mod_0_CfgInitialize(XManchester_mod_0 *InstancePtr, XManchester_mod_0_Config *ConfigPtr) {
    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(ConfigPtr != NULL);

    InstancePtr->Ctrl_BaseAddress = ConfigPtr->Ctrl_BaseAddress;
    InstancePtr->IsReady = XIL_COMPONENT_IS_READY;

    return XST_SUCCESS;
}
#endif

void XManchester_mod_0_Set_osr(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_OSR_DATA, Data);
}

u32 XManchester_mod_0_Get_osr(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_OSR_DATA);
    return Data;
}

void XManchester_mod_0_Set_tx_amp(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TX_AMP_DATA, Data);
}

u32 XManchester_mod_0_Get_tx_amp(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TX_AMP_DATA);
    return Data;
}

void XManchester_mod_0_Set_whiten(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_WHITEN_DATA, Data);
}

u32 XManchester_mod_0_Get_whiten(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_WHITEN_DATA);
    return Data;
}

void XManchester_mod_0_Set_test_mode(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_MODE_DATA, Data);
}

u32 XManchester_mod_0_Get_test_mode(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_MODE_DATA);
    return Data;
}

void XManchester_mod_0_Set_test_len(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_LEN_DATA, Data);
}

u32 XManchester_mod_0_Get_test_len(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_LEN_DATA);
    return Data;
}

void XManchester_mod_0_Set_test_gap(XManchester_mod_0 *InstancePtr, u32 Data) {
    Xil_AssertVoid(InstancePtr != NULL);
    Xil_AssertVoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    XManchester_mod_0_WriteReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_GAP_DATA, Data);
}

u32 XManchester_mod_0_Get_test_gap(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TEST_GAP_DATA);
    return Data;
}

u32 XManchester_mod_0_Get_tx_frames(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TX_FRAMES_DATA);
    return Data;
}

u32 XManchester_mod_0_Get_tx_frames_vld(XManchester_mod_0 *InstancePtr) {
    u32 Data;

    Xil_AssertNonvoid(InstancePtr != NULL);
    Xil_AssertNonvoid(InstancePtr->IsReady == XIL_COMPONENT_IS_READY);

    Data = XManchester_mod_0_ReadReg(InstancePtr->Ctrl_BaseAddress, XMANCHESTER_MOD_0_CTRL_ADDR_TX_FRAMES_CTRL);
    return Data & 0x1;
}

