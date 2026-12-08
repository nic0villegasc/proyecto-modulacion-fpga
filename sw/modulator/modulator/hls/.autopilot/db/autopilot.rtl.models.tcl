set SynModuleInfo {
  {SRCNAME manchester_mod_0 MODELNAME manchester_mod_0 RTLNAME manchester_mod_0 IS_TOP 1
    SUBMODULES {
      {MODELNAME manchester_mod_0_bitselect_1ns_8ns_3ns_1_1_1 RTLNAME manchester_mod_0_bitselect_1ns_8ns_3ns_1_1_1 BINDTYPE op TYPE bitselect IMPL auto}
      {MODELNAME manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W RTLNAME manchester_mod_0_pkt_buf_RAM_2P_BRAM_1R1W BINDTYPE storage TYPE ram_2p IMPL bram LATENCY 2 ALLOW_PRAGMA 1}
      {MODELNAME manchester_mod_0_regslice_both RTLNAME manchester_mod_0_regslice_both BINDTYPE interface TYPE adapter IMPL reg_slice}
    }
  }
}
