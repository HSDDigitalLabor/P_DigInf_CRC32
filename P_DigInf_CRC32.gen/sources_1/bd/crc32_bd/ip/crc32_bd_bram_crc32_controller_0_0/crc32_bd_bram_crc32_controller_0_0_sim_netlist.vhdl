-- Copyright 1986-2022 Xilinx, Inc. All Rights Reserved.
-- Copyright 2022-2024 Advanced Micro Devices, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2024.2 (win64) Build 5239630 Fri Nov 08 22:35:27 MST 2024
-- Date        : Thu Dec 10 14:19:56 2026
-- Host        : LAPTOP-A1OPUR72 running 64-bit major release  (build 9200)
-- Command     : write_vhdl -force -mode funcsim
--               c:/Users/Max/Documents/GIT/Prak/P_DigInf_CRC32/P_DigInf_CRC32.gen/sources_1/bd/crc32_bd/ip/crc32_bd_bram_crc32_controller_0_0/crc32_bd_bram_crc32_controller_0_0_sim_netlist.vhdl
-- Design      : crc32_bd_bram_crc32_controller_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z010clg225-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller is
  port (
    bram_addr : out STD_LOGIC_VECTOR ( 15 downto 0 );
    crc_clear : out STD_LOGIC;
    crc_data_valid : out STD_LOGIC;
    cycle_cnt : out STD_LOGIC_VECTOR ( 31 downto 0 );
    bram_en : out STD_LOGIC;
    done : out STD_LOGIC;
    rst : in STD_LOGIC;
    clk : in STD_LOGIC;
    crc_ready : in STD_LOGIC
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller : entity is "bram_crc32_controller";
end crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller;

architecture STRUCTURE of crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller is
  signal \FSM_onehot_state[4]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state[5]_i_1_n_0\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[1]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[2]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[3]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[4]\ : STD_LOGIC;
  signal \FSM_onehot_state_reg_n_0_[5]\ : STD_LOGIC;
  signal addr_cnt : STD_LOGIC;
  signal \addr_cnt[0]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[10]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[11]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[12]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[13]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[14]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[15]_i_2_n_0\ : STD_LOGIC;
  signal \addr_cnt[15]_i_3_n_0\ : STD_LOGIC;
  signal \addr_cnt[15]_i_4_n_0\ : STD_LOGIC;
  signal \addr_cnt[15]_i_5_n_0\ : STD_LOGIC;
  signal \addr_cnt[15]_i_6_n_0\ : STD_LOGIC;
  signal \addr_cnt[1]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[2]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[3]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[4]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[5]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[6]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[7]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[8]_i_1_n_0\ : STD_LOGIC;
  signal \addr_cnt[9]_i_1_n_0\ : STD_LOGIC;
  signal \^bram_addr\ : STD_LOGIC_VECTOR ( 15 downto 0 );
  signal \^bram_en\ : STD_LOGIC;
  signal bram_en_i_1_n_0 : STD_LOGIC;
  signal crc_clear_reg : STD_LOGIC;
  signal crc_valid_reg : STD_LOGIC;
  signal \cyc_reg[0]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[12]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[12]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[12]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[12]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[16]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[16]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[16]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[16]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[20]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[20]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[20]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[20]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[24]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[24]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[24]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[24]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[28]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[28]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[28]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[28]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[31]_i_2_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[31]_i_2_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[4]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[4]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[4]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[4]_i_1_n_3\ : STD_LOGIC;
  signal \cyc_reg_reg[8]_i_1_n_0\ : STD_LOGIC;
  signal \cyc_reg_reg[8]_i_1_n_1\ : STD_LOGIC;
  signal \cyc_reg_reg[8]_i_1_n_2\ : STD_LOGIC;
  signal \cyc_reg_reg[8]_i_1_n_3\ : STD_LOGIC;
  signal \^cycle_cnt\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  signal \^done\ : STD_LOGIC;
  signal done_i_1_n_0 : STD_LOGIC;
  signal in5 : STD_LOGIC_VECTOR ( 15 downto 1 );
  signal measuring_i_1_n_0 : STD_LOGIC;
  signal measuring_reg_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC_VECTOR ( 31 to 31 );
  signal plusOp : STD_LOGIC_VECTOR ( 31 downto 1 );
  signal \plusOp_carry__0_n_0\ : STD_LOGIC;
  signal \plusOp_carry__0_n_1\ : STD_LOGIC;
  signal \plusOp_carry__0_n_2\ : STD_LOGIC;
  signal \plusOp_carry__0_n_3\ : STD_LOGIC;
  signal \plusOp_carry__1_n_0\ : STD_LOGIC;
  signal \plusOp_carry__1_n_1\ : STD_LOGIC;
  signal \plusOp_carry__1_n_2\ : STD_LOGIC;
  signal \plusOp_carry__1_n_3\ : STD_LOGIC;
  signal \plusOp_carry__2_n_2\ : STD_LOGIC;
  signal \plusOp_carry__2_n_3\ : STD_LOGIC;
  signal plusOp_carry_n_0 : STD_LOGIC;
  signal plusOp_carry_n_1 : STD_LOGIC;
  signal plusOp_carry_n_2 : STD_LOGIC;
  signal plusOp_carry_n_3 : STD_LOGIC;
  signal \NLW_cyc_reg_reg[31]_i_2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_cyc_reg_reg[31]_i_2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  signal \NLW_plusOp_carry__2_CO_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 downto 2 );
  signal \NLW_plusOp_carry__2_O_UNCONNECTED\ : STD_LOGIC_VECTOR ( 3 to 3 );
  attribute FSM_ENCODED_STATES : string;
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[0]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[1]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[2]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[3]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[4]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute FSM_ENCODED_STATES of \FSM_onehot_state_reg[5]\ : label is "s_start:000001,s_send:000100,s_wait_ack:001000,s_done:100000,s_bram_wait:000010,s_wait_done:010000";
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \addr_cnt[0]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \addr_cnt[10]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \addr_cnt[11]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \addr_cnt[12]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \addr_cnt[13]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \addr_cnt[14]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \addr_cnt[15]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \addr_cnt[15]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \addr_cnt[2]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \addr_cnt[3]_i_1\ : label is "soft_lutpair9";
  attribute SOFT_HLUTNM of \addr_cnt[4]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_cnt[5]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \addr_cnt[6]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \addr_cnt[7]_i_1\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \addr_cnt[8]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \addr_cnt[9]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of bram_en_i_1 : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \cyc_reg[0]_i_1\ : label is "soft_lutpair2";
  attribute ADDER_THRESHOLD : integer;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[12]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[16]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[20]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[24]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[28]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[31]_i_2\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[4]_i_1\ : label is 35;
  attribute ADDER_THRESHOLD of \cyc_reg_reg[8]_i_1\ : label is 35;
  attribute SOFT_HLUTNM of done_i_1 : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of measuring_i_1 : label is "soft_lutpair0";
  attribute ADDER_THRESHOLD of plusOp_carry : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__0\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__1\ : label is 35;
  attribute ADDER_THRESHOLD of \plusOp_carry__2\ : label is 35;
begin
  bram_addr(15 downto 0) <= \^bram_addr\(15 downto 0);
  bram_en <= \^bram_en\;
  cycle_cnt(31 downto 0) <= \^cycle_cnt\(31 downto 0);
  done <= \^done\;
\FSM_onehot_state[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00000002"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => \addr_cnt[15]_i_6_n_0\,
      I2 => \addr_cnt[15]_i_5_n_0\,
      I3 => \addr_cnt[15]_i_4_n_0\,
      I4 => \addr_cnt[15]_i_3_n_0\,
      O => \FSM_onehot_state[4]_i_1_n_0\
    );
\FSM_onehot_state[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFFFFFFEAA"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[1]\,
      I1 => \FSM_onehot_state_reg_n_0_[2]\,
      I2 => \FSM_onehot_state_reg_n_0_[4]\,
      I3 => crc_ready,
      I4 => crc_clear_reg,
      I5 => \FSM_onehot_state_reg_n_0_[3]\,
      O => \FSM_onehot_state[5]_i_1_n_0\
    );
\FSM_onehot_state_reg[0]\: unisim.vcomponents.FDSE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => '0',
      Q => crc_clear_reg,
      S => rst
    );
\FSM_onehot_state_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => addr_cnt,
      Q => \FSM_onehot_state_reg_n_0_[1]\,
      R => rst
    );
\FSM_onehot_state_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => \FSM_onehot_state_reg_n_0_[1]\,
      Q => \FSM_onehot_state_reg_n_0_[2]\,
      R => rst
    );
\FSM_onehot_state_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => \FSM_onehot_state_reg_n_0_[2]\,
      Q => \FSM_onehot_state_reg_n_0_[3]\,
      R => rst
    );
\FSM_onehot_state_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => \FSM_onehot_state[4]_i_1_n_0\,
      Q => \FSM_onehot_state_reg_n_0_[4]\,
      R => rst
    );
\FSM_onehot_state_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => \FSM_onehot_state[5]_i_1_n_0\,
      D => \FSM_onehot_state_reg_n_0_[4]\,
      Q => \FSM_onehot_state_reg_n_0_[5]\,
      R => rst
    );
\addr_cnt[0]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => \^bram_addr\(0),
      O => \addr_cnt[0]_i_1_n_0\
    );
\addr_cnt[10]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(10),
      O => \addr_cnt[10]_i_1_n_0\
    );
\addr_cnt[11]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(11),
      O => \addr_cnt[11]_i_1_n_0\
    );
\addr_cnt[12]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(12),
      O => \addr_cnt[12]_i_1_n_0\
    );
\addr_cnt[13]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(13),
      O => \addr_cnt[13]_i_1_n_0\
    );
\addr_cnt[14]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(14),
      O => \addr_cnt[14]_i_1_n_0\
    );
\addr_cnt[15]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFFAAAAAAA8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => \addr_cnt[15]_i_3_n_0\,
      I2 => \addr_cnt[15]_i_4_n_0\,
      I3 => \addr_cnt[15]_i_5_n_0\,
      I4 => \addr_cnt[15]_i_6_n_0\,
      I5 => crc_clear_reg,
      O => addr_cnt
    );
\addr_cnt[15]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(15),
      O => \addr_cnt[15]_i_2_n_0\
    );
\addr_cnt[15]_i_3\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFF7"
    )
        port map (
      I0 => \^bram_addr\(5),
      I1 => \^bram_addr\(4),
      I2 => \^bram_addr\(7),
      I3 => \^bram_addr\(6),
      O => \addr_cnt[15]_i_3_n_0\
    );
\addr_cnt[15]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF7F"
    )
        port map (
      I0 => \^bram_addr\(1),
      I1 => \^bram_addr\(0),
      I2 => \^bram_addr\(2),
      I3 => \^bram_addr\(3),
      O => \addr_cnt[15]_i_4_n_0\
    );
\addr_cnt[15]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"EFFF"
    )
        port map (
      I0 => \^bram_addr\(13),
      I1 => \^bram_addr\(12),
      I2 => \^bram_addr\(15),
      I3 => \^bram_addr\(14),
      O => \addr_cnt[15]_i_5_n_0\
    );
\addr_cnt[15]_i_6\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFE"
    )
        port map (
      I0 => \^bram_addr\(9),
      I1 => \^bram_addr\(8),
      I2 => \^bram_addr\(11),
      I3 => \^bram_addr\(10),
      O => \addr_cnt[15]_i_6_n_0\
    );
\addr_cnt[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(1),
      O => \addr_cnt[1]_i_1_n_0\
    );
\addr_cnt[2]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(2),
      O => \addr_cnt[2]_i_1_n_0\
    );
\addr_cnt[3]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(3),
      O => \addr_cnt[3]_i_1_n_0\
    );
\addr_cnt[4]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(4),
      O => \addr_cnt[4]_i_1_n_0\
    );
\addr_cnt[5]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(5),
      O => \addr_cnt[5]_i_1_n_0\
    );
\addr_cnt[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(6),
      O => \addr_cnt[6]_i_1_n_0\
    );
\addr_cnt[7]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(7),
      O => \addr_cnt[7]_i_1_n_0\
    );
\addr_cnt[8]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(8),
      O => \addr_cnt[8]_i_1_n_0\
    );
\addr_cnt[9]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[3]\,
      I1 => in5(9),
      O => \addr_cnt[9]_i_1_n_0\
    );
\addr_cnt_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[0]_i_1_n_0\,
      Q => \^bram_addr\(0),
      R => rst
    );
\addr_cnt_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[10]_i_1_n_0\,
      Q => \^bram_addr\(10),
      R => rst
    );
\addr_cnt_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[11]_i_1_n_0\,
      Q => \^bram_addr\(11),
      R => rst
    );
\addr_cnt_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[12]_i_1_n_0\,
      Q => \^bram_addr\(12),
      R => rst
    );
\addr_cnt_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[13]_i_1_n_0\,
      Q => \^bram_addr\(13),
      R => rst
    );
\addr_cnt_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[14]_i_1_n_0\,
      Q => \^bram_addr\(14),
      R => rst
    );
\addr_cnt_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[15]_i_2_n_0\,
      Q => \^bram_addr\(15),
      R => rst
    );
\addr_cnt_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[1]_i_1_n_0\,
      Q => \^bram_addr\(1),
      R => rst
    );
\addr_cnt_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[2]_i_1_n_0\,
      Q => \^bram_addr\(2),
      R => rst
    );
\addr_cnt_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[3]_i_1_n_0\,
      Q => \^bram_addr\(3),
      R => rst
    );
\addr_cnt_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[4]_i_1_n_0\,
      Q => \^bram_addr\(4),
      R => rst
    );
\addr_cnt_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[5]_i_1_n_0\,
      Q => \^bram_addr\(5),
      R => rst
    );
\addr_cnt_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[6]_i_1_n_0\,
      Q => \^bram_addr\(6),
      R => rst
    );
\addr_cnt_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[7]_i_1_n_0\,
      Q => \^bram_addr\(7),
      R => rst
    );
\addr_cnt_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[8]_i_1_n_0\,
      Q => \^bram_addr\(8),
      R => rst
    );
\addr_cnt_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => addr_cnt,
      D => \addr_cnt[9]_i_1_n_0\,
      Q => \^bram_addr\(9),
      R => rst
    );
bram_en_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"F7F0"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[4]\,
      I1 => crc_ready,
      I2 => crc_clear_reg,
      I3 => \^bram_en\,
      O => bram_en_i_1_n_0
    );
bram_en_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => bram_en_i_1_n_0,
      Q => \^bram_en\,
      R => rst
    );
crc_clear_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => crc_clear_reg,
      Q => crc_clear,
      R => rst
    );
crc_valid_reg_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => \FSM_onehot_state_reg_n_0_[2]\,
      I1 => crc_ready,
      O => crc_valid_reg
    );
crc_valid_reg_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => crc_valid_reg,
      Q => crc_data_valid,
      R => rst
    );
\cyc_reg[0]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DE"
    )
        port map (
      I0 => measuring_reg_n_0,
      I1 => crc_clear_reg,
      I2 => \^cycle_cnt\(0),
      O => \cyc_reg[0]_i_1_n_0\
    );
\cyc_reg[31]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => rst,
      I1 => crc_clear_reg,
      O => p_0_in(31)
    );
\cyc_reg_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \cyc_reg[0]_i_1_n_0\,
      Q => \^cycle_cnt\(0),
      R => rst
    );
\cyc_reg_reg[10]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(10),
      Q => \^cycle_cnt\(10),
      R => p_0_in(31)
    );
\cyc_reg_reg[11]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(11),
      Q => \^cycle_cnt\(11),
      R => p_0_in(31)
    );
\cyc_reg_reg[12]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(12),
      Q => \^cycle_cnt\(12),
      R => p_0_in(31)
    );
\cyc_reg_reg[12]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[8]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[12]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[12]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[12]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[12]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(12 downto 9),
      S(3 downto 0) => \^cycle_cnt\(12 downto 9)
    );
\cyc_reg_reg[13]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(13),
      Q => \^cycle_cnt\(13),
      R => p_0_in(31)
    );
\cyc_reg_reg[14]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(14),
      Q => \^cycle_cnt\(14),
      R => p_0_in(31)
    );
\cyc_reg_reg[15]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(15),
      Q => \^cycle_cnt\(15),
      R => p_0_in(31)
    );
\cyc_reg_reg[16]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(16),
      Q => \^cycle_cnt\(16),
      R => p_0_in(31)
    );
\cyc_reg_reg[16]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[12]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[16]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[16]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[16]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[16]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(16 downto 13),
      S(3 downto 0) => \^cycle_cnt\(16 downto 13)
    );
\cyc_reg_reg[17]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(17),
      Q => \^cycle_cnt\(17),
      R => p_0_in(31)
    );
\cyc_reg_reg[18]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(18),
      Q => \^cycle_cnt\(18),
      R => p_0_in(31)
    );
\cyc_reg_reg[19]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(19),
      Q => \^cycle_cnt\(19),
      R => p_0_in(31)
    );
\cyc_reg_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(1),
      Q => \^cycle_cnt\(1),
      R => p_0_in(31)
    );
\cyc_reg_reg[20]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(20),
      Q => \^cycle_cnt\(20),
      R => p_0_in(31)
    );
\cyc_reg_reg[20]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[16]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[20]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[20]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[20]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[20]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(20 downto 17),
      S(3 downto 0) => \^cycle_cnt\(20 downto 17)
    );
\cyc_reg_reg[21]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(21),
      Q => \^cycle_cnt\(21),
      R => p_0_in(31)
    );
\cyc_reg_reg[22]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(22),
      Q => \^cycle_cnt\(22),
      R => p_0_in(31)
    );
\cyc_reg_reg[23]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(23),
      Q => \^cycle_cnt\(23),
      R => p_0_in(31)
    );
\cyc_reg_reg[24]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(24),
      Q => \^cycle_cnt\(24),
      R => p_0_in(31)
    );
\cyc_reg_reg[24]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[20]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[24]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[24]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[24]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[24]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(24 downto 21),
      S(3 downto 0) => \^cycle_cnt\(24 downto 21)
    );
\cyc_reg_reg[25]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(25),
      Q => \^cycle_cnt\(25),
      R => p_0_in(31)
    );
\cyc_reg_reg[26]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(26),
      Q => \^cycle_cnt\(26),
      R => p_0_in(31)
    );
\cyc_reg_reg[27]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(27),
      Q => \^cycle_cnt\(27),
      R => p_0_in(31)
    );
\cyc_reg_reg[28]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(28),
      Q => \^cycle_cnt\(28),
      R => p_0_in(31)
    );
\cyc_reg_reg[28]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[24]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[28]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[28]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[28]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[28]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(28 downto 25),
      S(3 downto 0) => \^cycle_cnt\(28 downto 25)
    );
\cyc_reg_reg[29]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(29),
      Q => \^cycle_cnt\(29),
      R => p_0_in(31)
    );
\cyc_reg_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(2),
      Q => \^cycle_cnt\(2),
      R => p_0_in(31)
    );
\cyc_reg_reg[30]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(30),
      Q => \^cycle_cnt\(30),
      R => p_0_in(31)
    );
\cyc_reg_reg[31]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(31),
      Q => \^cycle_cnt\(31),
      R => p_0_in(31)
    );
\cyc_reg_reg[31]_i_2\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[28]_i_1_n_0\,
      CO(3 downto 2) => \NLW_cyc_reg_reg[31]_i_2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \cyc_reg_reg[31]_i_2_n_2\,
      CO(0) => \cyc_reg_reg[31]_i_2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_cyc_reg_reg[31]_i_2_O_UNCONNECTED\(3),
      O(2 downto 0) => plusOp(31 downto 29),
      S(3) => '0',
      S(2 downto 0) => \^cycle_cnt\(31 downto 29)
    );
\cyc_reg_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(3),
      Q => \^cycle_cnt\(3),
      R => p_0_in(31)
    );
\cyc_reg_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(4),
      Q => \^cycle_cnt\(4),
      R => p_0_in(31)
    );
\cyc_reg_reg[4]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => \cyc_reg_reg[4]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[4]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[4]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[4]_i_1_n_3\,
      CYINIT => \^cycle_cnt\(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(4 downto 1),
      S(3 downto 0) => \^cycle_cnt\(4 downto 1)
    );
\cyc_reg_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(5),
      Q => \^cycle_cnt\(5),
      R => p_0_in(31)
    );
\cyc_reg_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(6),
      Q => \^cycle_cnt\(6),
      R => p_0_in(31)
    );
\cyc_reg_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(7),
      Q => \^cycle_cnt\(7),
      R => p_0_in(31)
    );
\cyc_reg_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(8),
      Q => \^cycle_cnt\(8),
      R => p_0_in(31)
    );
\cyc_reg_reg[8]_i_1\: unisim.vcomponents.CARRY4
     port map (
      CI => \cyc_reg_reg[4]_i_1_n_0\,
      CO(3) => \cyc_reg_reg[8]_i_1_n_0\,
      CO(2) => \cyc_reg_reg[8]_i_1_n_1\,
      CO(1) => \cyc_reg_reg[8]_i_1_n_2\,
      CO(0) => \cyc_reg_reg[8]_i_1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => plusOp(8 downto 5),
      S(3 downto 0) => \^cycle_cnt\(8 downto 5)
    );
\cyc_reg_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => measuring_reg_n_0,
      D => plusOp(9),
      Q => \^cycle_cnt\(9),
      R => p_0_in(31)
    );
done_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"DC"
    )
        port map (
      I0 => crc_clear_reg,
      I1 => \FSM_onehot_state_reg_n_0_[5]\,
      I2 => \^done\,
      O => done_i_1_n_0
    );
done_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => done_i_1_n_0,
      Q => \^done\,
      R => rst
    );
measuring_i_1: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FF2A"
    )
        port map (
      I0 => measuring_reg_n_0,
      I1 => crc_ready,
      I2 => \FSM_onehot_state_reg_n_0_[4]\,
      I3 => crc_clear_reg,
      O => measuring_i_1_n_0
    );
measuring_reg: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => measuring_i_1_n_0,
      Q => measuring_reg_n_0,
      R => rst
    );
plusOp_carry: unisim.vcomponents.CARRY4
     port map (
      CI => '0',
      CO(3) => plusOp_carry_n_0,
      CO(2) => plusOp_carry_n_1,
      CO(1) => plusOp_carry_n_2,
      CO(0) => plusOp_carry_n_3,
      CYINIT => \^bram_addr\(0),
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(4 downto 1),
      S(3 downto 0) => \^bram_addr\(4 downto 1)
    );
\plusOp_carry__0\: unisim.vcomponents.CARRY4
     port map (
      CI => plusOp_carry_n_0,
      CO(3) => \plusOp_carry__0_n_0\,
      CO(2) => \plusOp_carry__0_n_1\,
      CO(1) => \plusOp_carry__0_n_2\,
      CO(0) => \plusOp_carry__0_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(8 downto 5),
      S(3 downto 0) => \^bram_addr\(8 downto 5)
    );
\plusOp_carry__1\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__0_n_0\,
      CO(3) => \plusOp_carry__1_n_0\,
      CO(2) => \plusOp_carry__1_n_1\,
      CO(1) => \plusOp_carry__1_n_2\,
      CO(0) => \plusOp_carry__1_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3 downto 0) => in5(12 downto 9),
      S(3 downto 0) => \^bram_addr\(12 downto 9)
    );
\plusOp_carry__2\: unisim.vcomponents.CARRY4
     port map (
      CI => \plusOp_carry__1_n_0\,
      CO(3 downto 2) => \NLW_plusOp_carry__2_CO_UNCONNECTED\(3 downto 2),
      CO(1) => \plusOp_carry__2_n_2\,
      CO(0) => \plusOp_carry__2_n_3\,
      CYINIT => '0',
      DI(3 downto 0) => B"0000",
      O(3) => \NLW_plusOp_carry__2_O_UNCONNECTED\(3),
      O(2 downto 0) => in5(15 downto 13),
      S(3) => '0',
      S(2 downto 0) => \^bram_addr\(15 downto 13)
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity crc32_bd_bram_crc32_controller_0_0 is
  port (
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
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of crc32_bd_bram_crc32_controller_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of crc32_bd_bram_crc32_controller_0_0 : entity is "crc32_bd_bram_crc32_controller_0_0,bram_crc32_controller,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of crc32_bd_bram_crc32_controller_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of crc32_bd_bram_crc32_controller_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of crc32_bd_bram_crc32_controller_0_0 : entity is "bram_crc32_controller,Vivado 2024.2";
end crc32_bd_bram_crc32_controller_0_0;

architecture STRUCTURE of crc32_bd_bram_crc32_controller_0_0 is
  signal \^bram_dout\ : STD_LOGIC_VECTOR ( 7 downto 0 );
  signal \^crc_in\ : STD_LOGIC_VECTOR ( 31 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_mode : string;
  attribute x_interface_mode of clk : signal is "slave clk";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, ASSOCIATED_RESET rst, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst : signal is "xilinx.com:signal:reset:1.0 rst RST";
  attribute x_interface_mode of rst : signal is "slave rst";
  attribute x_interface_parameter of rst : signal is "XIL_INTERFACENAME rst, POLARITY ACTIVE_HIGH, INSERT_VIP 0";
begin
  \^bram_dout\(7 downto 0) <= bram_dout(7 downto 0);
  \^crc_in\(31 downto 0) <= crc_in(31 downto 0);
  crc_data_in(7 downto 0) <= \^bram_dout\(7 downto 0);
  crc_out(31 downto 0) <= \^crc_in\(31 downto 0);
U0: entity work.crc32_bd_bram_crc32_controller_0_0_bram_crc32_controller
     port map (
      bram_addr(15 downto 0) => bram_addr(15 downto 0),
      bram_en => bram_en,
      clk => clk,
      crc_clear => crc_clear,
      crc_data_valid => crc_data_valid,
      crc_ready => crc_ready,
      cycle_cnt(31 downto 0) => cycle_cnt(31 downto 0),
      done => done,
      rst => rst
    );
end STRUCTURE;
