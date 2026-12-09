// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XMANCHESTER_DEMOD_0_H
#define XMANCHESTER_DEMOD_0_H

#ifdef __cplusplus
extern "C" {
#endif

/***************************** Include Files *********************************/
#ifndef __linux__
#include "xil_types.h"
#include "xil_assert.h"
#include "xstatus.h"
#include "xil_io.h"
#else
#include <stdint.h>
#include <assert.h>
#include <dirent.h>
#include <fcntl.h>
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <sys/mman.h>
#include <unistd.h>
#include <stddef.h>
#endif
#include "xmanchester_demod_0_hw.h"

/**************************** Type Definitions ******************************/
#ifdef __linux__
typedef uint8_t u8;
typedef uint16_t u16;
typedef uint32_t u32;
typedef uint64_t u64;
#else
typedef struct {
#ifdef SDT
    char *Name;
#else
    u16 DeviceId;
#endif
    u64 Ctrl_BaseAddress;
} XManchester_demod_0_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XManchester_demod_0;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XManchester_demod_0_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XManchester_demod_0_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XManchester_demod_0_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XManchester_demod_0_ReadReg(BaseAddress, RegOffset) \
    *(volatile u32*)((BaseAddress) + (RegOffset))

#define Xil_AssertVoid(expr)    assert(expr)
#define Xil_AssertNonvoid(expr) assert(expr)

#define XST_SUCCESS             0
#define XST_DEVICE_NOT_FOUND    2
#define XST_OPEN_DEVICE_FAILED  3
#define XIL_COMPONENT_IS_READY  1
#endif

/************************** Function Prototypes *****************************/
#ifndef __linux__
#ifdef SDT
int XManchester_demod_0_Initialize(XManchester_demod_0 *InstancePtr, UINTPTR BaseAddress);
XManchester_demod_0_Config* XManchester_demod_0_LookupConfig(UINTPTR BaseAddress);
#else
int XManchester_demod_0_Initialize(XManchester_demod_0 *InstancePtr, u16 DeviceId);
XManchester_demod_0_Config* XManchester_demod_0_LookupConfig(u16 DeviceId);
#endif
int XManchester_demod_0_CfgInitialize(XManchester_demod_0 *InstancePtr, XManchester_demod_0_Config *ConfigPtr);
#else
int XManchester_demod_0_Initialize(XManchester_demod_0 *InstancePtr, const char* InstanceName);
int XManchester_demod_0_Release(XManchester_demod_0 *InstancePtr);
#endif


void XManchester_demod_0_Set_osr(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_osr(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_squelch(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_squelch(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_peak_shift(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_peak_shift(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_lf_hunt(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_lf_hunt(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_lf_frame(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_lf_frame(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_mid_run(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_mid_run(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_sync_tol(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_sync_tol(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_whiten(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_whiten(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_test_mode(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_test_mode(XManchester_demod_0 *InstancePtr);
void XManchester_demod_0_Set_env_shift(XManchester_demod_0 *InstancePtr, u32 Data);
u32 XManchester_demod_0_Get_env_shift(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_sync_hits(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_sync_hits_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_frames_out(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_frames_out_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_hdr_rejects(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_hdr_rejects_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_viol_count(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_viol_count_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_frames(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_frames_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_lost(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_lost_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_bits(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_bits_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_errs(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_test_errs_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_on_sum(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_on_sum_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_on_cnt(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_on_cnt_vld(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_peak(XManchester_demod_0 *InstancePtr);
u32 XManchester_demod_0_Get_env_peak_vld(XManchester_demod_0 *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
