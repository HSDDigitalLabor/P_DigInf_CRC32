// Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
// Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
// Date        : Thu Dec 10 14:19:56 2026
// Host        : LAPTOP-A1OPUR72 running 64-bit major release  (build 9200)
// Command     : write_verilog -force -mode synth_stub
//               c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_bram_crc32_controller_0_0/crc32_bd_bram_crc32_controller_0_0_stub.v
// Design      : crc32_bd_bram_crc32_controller_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z010clg225-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* CHECK_LICENSE_TYPE = "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{}" *) (* core_generation_info = "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=bram_crc32_controller,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,ADDR_WIDTH=16,DATA_BYTES=49208}" *) (* downgradeipidentifiedwarnings = "yes" *) 
(* ip_definition_source = "module_ref" *) (* x_core_info = "bram_crc32_controller,Vivado 2024.2" *) 
module crc32_bd_bram_crc32_controller_0_0(clk, rst, bram_en, bram_addr, bram_dout, crc_clear, 
  crc_data_in, crc_data_valid, crc_ready, crc_in, crc_out, done, cycle_cnt)
/* synthesis syn_black_box black_box_pad_pin="rst,bram_en,bram_addr[15:0],bram_dout[7:0],crc_clear,crc_data_in[7:0],crc_data_valid,crc_ready,crc_in[31:0],crc_out[31:0],done,cycle_cnt[31:0]" */
/* synthesis syn_force_seq_prim="clk" */;
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_mode = "slave clk" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk /* synthesis syn_isclock = 1 */;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst RST" *) (* x_interface_mode = "slave rst" *) (* x_interface_parameter = "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0" *) input rst;
  output bram_en;
  output [15:0]bram_addr;
  input [7:0]bram_dout;
  output crc_clear;
  output [7:0]crc_data_in;
  output crc_data_valid;
  input crc_ready;
  input [31:0]crc_in;
  output [31:0]crc_out;
  output done;
  output [31:0]cycle_cnt;
endmodule
