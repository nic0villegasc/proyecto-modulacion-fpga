// ==============================================================
// Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
// Tool Version Limit: 2026.06
// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
// 
// ==============================================================
#ifndef __linux__

#include "xstatus.h"
#ifdef SDT
#include "xparameters.h"
#endif
#include "xmanchester_demod_0.h"

extern XManchester_demod_0_Config XManchester_demod_0_ConfigTable[];

#ifdef SDT
XManchester_demod_0_Config *XManchester_demod_0_LookupConfig(UINTPTR BaseAddress) {
	XManchester_demod_0_Config *ConfigPtr = NULL;

	int Index;

	for (Index = (u32)0x0; XManchester_demod_0_ConfigTable[Index].Name != NULL; Index++) {
		if (!BaseAddress || XManchester_demod_0_ConfigTable[Index].Ctrl_BaseAddress == BaseAddress) {
			ConfigPtr = &XManchester_demod_0_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XManchester_demod_0_Initialize(XManchester_demod_0 *InstancePtr, UINTPTR BaseAddress) {
	XManchester_demod_0_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XManchester_demod_0_LookupConfig(BaseAddress);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XManchester_demod_0_CfgInitialize(InstancePtr, ConfigPtr);
}
#else
XManchester_demod_0_Config *XManchester_demod_0_LookupConfig(u16 DeviceId) {
	XManchester_demod_0_Config *ConfigPtr = NULL;

	int Index;

	for (Index = 0; Index < XPAR_XMANCHESTER_DEMOD_0_NUM_INSTANCES; Index++) {
		if (XManchester_demod_0_ConfigTable[Index].DeviceId == DeviceId) {
			ConfigPtr = &XManchester_demod_0_ConfigTable[Index];
			break;
		}
	}

	return ConfigPtr;
}

int XManchester_demod_0_Initialize(XManchester_demod_0 *InstancePtr, u16 DeviceId) {
	XManchester_demod_0_Config *ConfigPtr;

	Xil_AssertNonvoid(InstancePtr != NULL);

	ConfigPtr = XManchester_demod_0_LookupConfig(DeviceId);
	if (ConfigPtr == NULL) {
		InstancePtr->IsReady = 0;
		return (XST_DEVICE_NOT_FOUND);
	}

	return XManchester_demod_0_CfgInitialize(InstancePtr, ConfigPtr);
}
#endif

#endif

