-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Thu Dec 10 14:19:56 2026
-- Host        : LAPTOP-A1OPUR72 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode synth_stub
--               c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_bram_crc32_controller_0_0/crc32_bd_bram_crc32_controller_0_0_stub.vhdl
-- Design      : crc32_bd_bram_crc32_controller_0_0
-- Purpose     : Stub declaration of top-level module interface
-- Device      : xc7z010clg225-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;

entity crc32_bd_bram_crc32_controller_0_0 is
  Port ( 
    clk : in STD_LOGIC;
    rst : in STD_LOGIC;
    bram_en : out STD_LOGIC;
    bram_addr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    bram_dout : in STD_LOGIC_VECTOR ( 7 downto 0 );
    crc_clear : out STD_LOGIC;
    crc_data_in : out STD_LOGIC_VECTOR ( 7 downto 0 );
    crc_data_valid : out STD_LOGIC;
    crc_ready : in STD_LOGIC;
    crc_in : in STD_LOGIC_VECTOR ( 31 downto 0 );
    crc_out : out STD_LOGIC_VECTOR ( 31 downto 0 );
    done : out STD_LOGIC;
    cycle_cnt : out STD_LOGIC_VECTOR ( 31 downto 0 )
  );

  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of crc32_bd_bram_crc32_controller_0_0 : entity is "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{}";
  attribute core_generation_info : string;
  attribute core_generation_info of crc32_bd_bram_crc32_controller_0_0 : entity is "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{x_ipProduct=Vivado 2024.2,x_ipVendor=xilinx.com,x_ipLibrary=module_ref,x_ipName=bram_crc32_controller,x_ipVersion=1.0,x_ipCoreRevision=1,x_ipLanguage=VHDL,x_ipSimLanguage=VHDL,ADDR_WIDTH=16,DATA_BYTES=49208}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of crc32_bd_bram_crc32_controller_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of crc32_bd_bram_crc32_controller_0_0 : entity is "module_ref";
end crc32_bd_bram_crc32_controller_0_0;

architecture stub of crc32_bd_bram_crc32_controller_0_0 is
  attribute syn_black_box : boolean;
  attribute black_box_pad_pin : string;
  attribute syn_black_box of stub : architecture is true;
  attribute black_box_pad_pin of stub : architecture is "clk,rst,bram_en,bram_addr[15:0],bram_dout[7:0],crc_clear,crc_data_in[7:0],crc_data_valid,crc_ready,crc_in[31:0],crc_out[31:0],done,cycle_cnt[31:0]";
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
  attribute x_core_info : string;
  attribute x_core_info of stub : architecture is "bram_crc32_controller,Vivado 2024.2";
begin
end;
