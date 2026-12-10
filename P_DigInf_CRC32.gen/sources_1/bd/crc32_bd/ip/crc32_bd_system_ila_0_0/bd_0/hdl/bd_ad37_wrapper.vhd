--Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
--Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Command: generate_target bd_ad37_wrapper.bd
--Design : bd_ad37_wrapper
--Purpose: IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity bd_ad37_wrapper is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    probe1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    probe2 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
end bd_ad37_wrapper;

architecture STRUCTURE of bd_ad37_wrapper is
  component bd_ad37 is
  port (
    clk : in STD_LOGIC;
    probe0 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    probe1 : in STD_LOGIC_VECTOR ( 31 downto 0 );
    probe2 : in STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component bd_ad37;
begin
bd_ad37_i: component bd_ad37
     port map (
      clk => clk,
      probe0(31 downto 0) => probe0(31 downto 0),
      probe1(31 downto 0) => probe1(31 downto 0),
      probe2(0) => probe2(0)
    );
end STRUCTURE;
