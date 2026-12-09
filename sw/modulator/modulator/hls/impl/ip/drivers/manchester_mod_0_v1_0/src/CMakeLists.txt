# ==============================================================
# Vitis HLS - High-Level Synthesis from C, C++ and OpenCL v2026.1 (64-bit)
# Tool Version Limit: 2026.06
# Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
# Copyright 2022-2026 Advanced Micro Devices, Inc. All Rights Reserved.
# 
# ==============================================================
cmake_minimum_required(VERSION 3.15)
project(manchester_mod_0)
find_package(common)
collector_create (PROJECT_LIB_SOURCES "${CMAKE_CURRENT_SOURCE_DIR}")
collect (PROJECT_LIB_SOURCES xmanchester_mod_0.c)
collect (PROJECT_LIB_SOURCES xmanchester_mod_0_sinit.c)
collect (PROJECT_LIB_SOURCES xmanchester_mod_0_linux.c)
collect (PROJECT_LIB_SOURCES xmanchester_mod_0_g.c)
collector_list (_sources PROJECT_LIB_SOURCES)
collector_create (PROJECT_LIB_HEADERS "${CMAKE_CURRENT_SOURCE_DIR}")
collect (PROJECT_LIB_HEADERS xmanchester_mod_0.h)
collect (PROJECT_LIB_HEADERS xmanchester_mod_0_hw.h)
collector_list (_headers PROJECT_LIB_HEADERS)
file(COPY ${_headers} DESTINATION ${CMAKE_BINARY_DIR}/include)
include_directories(${CMAKE_BINARY_DIR}/include)
add_library(manchester_mod_0 STATIC ${_sources})
set_target_properties(manchester_mod_0 PROPERTIES LINKER_LANGUAGE C)

