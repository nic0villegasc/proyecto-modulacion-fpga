// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef XMANCHESTER_MOD_0_H
#define XMANCHESTER_MOD_0_H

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
#include "xmanchester_mod_0_hw.h"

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
} XManchester_mod_0_Config;
#endif

typedef struct {
    u64 Ctrl_BaseAddress;
    u32 IsReady;
} XManchester_mod_0;

typedef u32 word_type;

/***************** Macros (Inline Functions) Definitions *********************/
#ifndef __linux__
#define XManchester_mod_0_WriteReg(BaseAddress, RegOffset, Data) \
    Xil_Out32((BaseAddress) + (RegOffset), (u32)(Data))
#define XManchester_mod_0_ReadReg(BaseAddress, RegOffset) \
    Xil_In32((BaseAddress) + (RegOffset))
#else
#define XManchester_mod_0_WriteReg(BaseAddress, RegOffset, Data) \
    *(volatile u32*)((BaseAddress) + (RegOffset)) = (u32)(Data)
#define XManchester_mod_0_ReadReg(BaseAddress, RegOffset) \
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
int XManchester_mod_0_Initialize(XManchester_mod_0 *InstancePtr, UINTPTR BaseAddress);
XManchester_mod_0_Config* XManchester_mod_0_LookupConfig(UINTPTR BaseAddress);
#else
int XManchester_mod_0_Initialize(XManchester_mod_0 *InstancePtr, u16 DeviceId);
XManchester_mod_0_Config* XManchester_mod_0_LookupConfig(u16 DeviceId);
#endif
int XManchester_mod_0_CfgInitialize(XManchester_mod_0 *InstancePtr, XManchester_mod_0_Config *ConfigPtr);
#else
int XManchester_mod_0_Initialize(XManchester_mod_0 *InstancePtr, const char* InstanceName);
int XManchester_mod_0_Release(XManchester_mod_0 *InstancePtr);
#endif


void XManchester_mod_0_Set_osr(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_osr(XManchester_mod_0 *InstancePtr);
void XManchester_mod_0_Set_tx_amp(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_tx_amp(XManchester_mod_0 *InstancePtr);
void XManchester_mod_0_Set_whiten(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_whiten(XManchester_mod_0 *InstancePtr);
void XManchester_mod_0_Set_test_mode(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_test_mode(XManchester_mod_0 *InstancePtr);
void XManchester_mod_0_Set_test_len(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_test_len(XManchester_mod_0 *InstancePtr);
void XManchester_mod_0_Set_test_gap(XManchester_mod_0 *InstancePtr, u32 Data);
u32 XManchester_mod_0_Get_test_gap(XManchester_mod_0 *InstancePtr);
u32 XManchester_mod_0_Get_tx_frames(XManchester_mod_0 *InstancePtr);
u32 XManchester_mod_0_Get_tx_frames_vld(XManchester_mod_0 *InstancePtr);

#ifdef __cplusplus
}
#endif

#endif
