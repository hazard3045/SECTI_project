-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec  1 16:14:10 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_vga_timing_0_0_sim_netlist.vhdl
-- Design      : part_1_vga_timing_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing is
  port (
    Q : out STD_LOGIC_VECTOR ( 9 downto 0 );
    ven : out STD_LOGIC;
    \vcounter_reg[9]_0\ : out STD_LOGIC_VECTOR ( 9 downto 0 );
    vsync : out STD_LOGIC;
    hsync : out STD_LOGIC;
    rst_n : in STD_LOGIC;
    clk : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing is
  signal \^q\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal hcounter : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal \hcounter[4]_i_1_n_0\ : STD_LOGIC;
  signal \hcounter[9]_i_3_n_0\ : STD_LOGIC;
  signal hsync_INST_0_i_1_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal vcounter : STD_LOGIC;
  signal \vcounter[0]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[1]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[2]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[3]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[3]_i_2_n_0\ : STD_LOGIC;
  signal \vcounter[4]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[5]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[6]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[7]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[8]_i_1_n_0\ : STD_LOGIC;
  signal \vcounter[8]_i_2_n_0\ : STD_LOGIC;
  signal \vcounter[9]_i_2_n_0\ : STD_LOGIC;
  signal \vcounter[9]_i_3_n_0\ : STD_LOGIC;
  signal \vcounter[9]_i_4_n_0\ : STD_LOGIC;
  signal \vcounter[9]_i_5_n_0\ : STD_LOGIC;
  signal \^vcounter_reg[9]_0\ : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal vsync_INST_0_i_1_n_0 : STD_LOGIC;
  signal vsync_INST_0_i_2_n_0 : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \hcounter[0]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \hcounter[1]_i_1\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \hcounter[2]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \hcounter[3]_i_1\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \hcounter[4]_i_1\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \hcounter[6]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \hcounter[7]_i_1\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \hcounter[9]_i_3\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \vcounter[1]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \vcounter[2]_i_1\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \vcounter[3]_i_2\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \vcounter[4]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \vcounter[6]_i_1\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \vcounter[7]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vcounter[8]_i_1\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \vcounter[9]_i_3\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \vcounter[9]_i_4\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of vsync_INST_0_i_2 : label is "soft_lutpair5";
begin
  Q(9 downto 0) <= \^q\(9 downto 0);
  \vcounter_reg[9]_0\(9 downto 0) <= \^vcounter_reg[9]_0\(9 downto 0);
\hcounter[0]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \^q\(0),
      O => hcounter(0)
    );
\hcounter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^q\(1),
      I1 => \^q\(0),
      O => hcounter(1)
    );
\hcounter[2]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(1),
      I2 => \^q\(0),
      O => hcounter(2)
    );
\hcounter[3]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^q\(3),
      I1 => \^q\(0),
      I2 => \^q\(1),
      I3 => \^q\(2),
      O => hcounter(3)
    );
\hcounter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(2),
      O => \hcounter[4]_i_1_n_0\
    );
\hcounter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000FFFFFFDF0000"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(7),
      I2 => \^q\(8),
      I3 => \^q\(6),
      I4 => \hcounter[9]_i_3_n_0\,
      I5 => \^q\(5),
      O => hcounter(5)
    );
\hcounter[6]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^q\(6),
      I1 => \hcounter[9]_i_3_n_0\,
      I2 => \^q\(5),
      O => hcounter(6)
    );
\hcounter[7]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^q\(7),
      I1 => \^q\(6),
      I2 => \^q\(5),
      I3 => \hcounter[9]_i_3_n_0\,
      O => hcounter(7)
    );
\hcounter[8]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFD80007FFF8000"
    )
        port map (
      I0 => \hcounter[9]_i_3_n_0\,
      I1 => \^q\(5),
      I2 => \^q\(6),
      I3 => \^q\(7),
      I4 => \^q\(8),
      I5 => \^q\(9),
      O => hcounter(8)
    );
\hcounter[9]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => p_0_in
    );
\hcounter[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6AAAAAAAAA8AAAAA"
    )
        port map (
      I0 => \^q\(9),
      I1 => \^q\(6),
      I2 => \^q\(8),
      I3 => \^q\(7),
      I4 => \hcounter[9]_i_3_n_0\,
      I5 => \^q\(5),
      O => hcounter(9)
    );
\hcounter[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"80000000"
    )
        port map (
      I0 => \^q\(4),
      I1 => \^q\(3),
      I2 => \^q\(0),
      I3 => \^q\(1),
      I4 => \^q\(2),
      O => \hcounter[9]_i_3_n_0\
    );
\hcounter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(0),
      Q => \^q\(0),
      R => p_0_in
    );
\hcounter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(1),
      Q => \^q\(1),
      R => p_0_in
    );
\hcounter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(2),
      Q => \^q\(2),
      R => p_0_in
    );
\hcounter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(3),
      Q => \^q\(3),
      R => p_0_in
    );
\hcounter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => \hcounter[4]_i_1_n_0\,
      Q => \^q\(4),
      R => p_0_in
    );
\hcounter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(5),
      Q => \^q\(5),
      R => p_0_in
    );
\hcounter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(6),
      Q => \^q\(6),
      R => p_0_in
    );
\hcounter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(7),
      Q => \^q\(7),
      R => p_0_in
    );
\hcounter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(8),
      Q => \^q\(8),
      R => p_0_in
    );
\hcounter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => '1',
      D => hcounter(9),
      Q => \^q\(9),
      R => p_0_in
    );
hsync_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFBFBFFFFFBFBFBF"
    )
        port map (
      I0 => \^q\(8),
      I1 => \^q\(7),
      I2 => \^q\(9),
      I3 => \^q\(6),
      I4 => \^q\(5),
      I5 => hsync_INST_0_i_1_n_0,
      O => hsync
    );
hsync_INST_0_i_1: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => \^q\(2),
      I1 => \^q\(3),
      I2 => \^q\(4),
      O => hsync_INST_0_i_1_n_0
    );
\vcounter[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFFDF"
    )
        port map (
      I0 => \vcounter[9]_i_5_n_0\,
      I1 => \^vcounter_reg[9]_0\(1),
      I2 => \^vcounter_reg[9]_0\(3),
      I3 => \^vcounter_reg[9]_0\(4),
      I4 => \^vcounter_reg[9]_0\(5),
      I5 => \^vcounter_reg[9]_0\(0),
      O => \vcounter[0]_i_1_n_0\
    );
\vcounter[1]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(1),
      I1 => \^vcounter_reg[9]_0\(0),
      O => \vcounter[1]_i_1_n_0\
    );
\vcounter[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6A6C6A6A"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(2),
      I1 => \^vcounter_reg[9]_0\(0),
      I2 => \^vcounter_reg[9]_0\(1),
      I3 => \vcounter[3]_i_2_n_0\,
      I4 => \vcounter[9]_i_5_n_0\,
      O => \vcounter[2]_i_1_n_0\
    );
\vcounter[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"66AAAFA066AAAAAA"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(3),
      I1 => \^vcounter_reg[9]_0\(2),
      I2 => \vcounter[3]_i_2_n_0\,
      I3 => \^vcounter_reg[9]_0\(0),
      I4 => \^vcounter_reg[9]_0\(1),
      I5 => \vcounter[9]_i_5_n_0\,
      O => \vcounter[3]_i_1_n_0\
    );
\vcounter[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"EF"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(5),
      I1 => \^vcounter_reg[9]_0\(4),
      I2 => \^vcounter_reg[9]_0\(3),
      O => \vcounter[3]_i_2_n_0\
    );
\vcounter[4]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"6AAAAAAA"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(4),
      I1 => \^vcounter_reg[9]_0\(1),
      I2 => \^vcounter_reg[9]_0\(0),
      I3 => \^vcounter_reg[9]_0\(2),
      I4 => \^vcounter_reg[9]_0\(3),
      O => \vcounter[4]_i_1_n_0\
    );
\vcounter[5]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7FFFFFFF80000000"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(1),
      I1 => \^vcounter_reg[9]_0\(0),
      I2 => \^vcounter_reg[9]_0\(2),
      I3 => \^vcounter_reg[9]_0\(3),
      I4 => \^vcounter_reg[9]_0\(4),
      I5 => \^vcounter_reg[9]_0\(5),
      O => \vcounter[5]_i_1_n_0\
    );
\vcounter[6]_i_1\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"6"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(6),
      I1 => \vcounter[8]_i_2_n_0\,
      O => \vcounter[6]_i_1_n_0\
    );
\vcounter[7]_i_1\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"6A"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(7),
      I1 => \vcounter[8]_i_2_n_0\,
      I2 => \^vcounter_reg[9]_0\(6),
      O => \vcounter[7]_i_1_n_0\
    );
\vcounter[8]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"6AAA"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(8),
      I1 => \^vcounter_reg[9]_0\(6),
      I2 => \vcounter[8]_i_2_n_0\,
      I3 => \^vcounter_reg[9]_0\(7),
      O => \vcounter[8]_i_1_n_0\
    );
\vcounter[8]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"8000000000000000"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(5),
      I1 => \^vcounter_reg[9]_0\(4),
      I2 => \^vcounter_reg[9]_0\(3),
      I3 => \^vcounter_reg[9]_0\(2),
      I4 => \^vcounter_reg[9]_0\(0),
      I5 => \^vcounter_reg[9]_0\(1),
      O => \vcounter[8]_i_2_n_0\
    );
\vcounter[9]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000040000000000"
    )
        port map (
      I0 => \^q\(5),
      I1 => \hcounter[9]_i_3_n_0\,
      I2 => \^q\(6),
      I3 => \^q\(8),
      I4 => \^q\(7),
      I5 => \^q\(9),
      O => vcounter
    );
\vcounter[9]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"D2D2D2D2D200D2D2"
    )
        port map (
      I0 => vsync_INST_0_i_2_n_0,
      I1 => \vcounter[9]_i_3_n_0\,
      I2 => \^vcounter_reg[9]_0\(9),
      I3 => \vcounter[9]_i_4_n_0\,
      I4 => \vcounter[9]_i_5_n_0\,
      I5 => \^vcounter_reg[9]_0\(0),
      O => \vcounter[9]_i_2_n_0\
    );
\vcounter[9]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"7FFFFFFF"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(1),
      I1 => \^vcounter_reg[9]_0\(0),
      I2 => \^vcounter_reg[9]_0\(2),
      I3 => \^vcounter_reg[9]_0\(3),
      I4 => \^vcounter_reg[9]_0\(4),
      O => \vcounter[9]_i_3_n_0\
    );
\vcounter[9]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FFFB"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(1),
      I1 => \^vcounter_reg[9]_0\(3),
      I2 => \^vcounter_reg[9]_0\(4),
      I3 => \^vcounter_reg[9]_0\(5),
      O => \vcounter[9]_i_4_n_0\
    );
\vcounter[9]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"00040000"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(6),
      I1 => \^vcounter_reg[9]_0\(9),
      I2 => \^vcounter_reg[9]_0\(8),
      I3 => \^vcounter_reg[9]_0\(7),
      I4 => \^vcounter_reg[9]_0\(2),
      O => \vcounter[9]_i_5_n_0\
    );
\vcounter_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[0]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(0),
      R => p_0_in
    );
\vcounter_reg[1]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[1]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(1),
      R => p_0_in
    );
\vcounter_reg[2]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[2]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(2),
      R => p_0_in
    );
\vcounter_reg[3]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[3]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(3),
      R => p_0_in
    );
\vcounter_reg[4]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[4]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(4),
      R => p_0_in
    );
\vcounter_reg[5]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[5]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(5),
      R => p_0_in
    );
\vcounter_reg[6]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[6]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(6),
      R => p_0_in
    );
\vcounter_reg[7]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[7]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(7),
      R => p_0_in
    );
\vcounter_reg[8]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[8]_i_1_n_0\,
      Q => \^vcounter_reg[9]_0\(8),
      R => p_0_in
    );
\vcounter_reg[9]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '0'
    )
        port map (
      C => clk,
      CE => vcounter,
      D => \vcounter[9]_i_2_n_0\,
      Q => \^vcounter_reg[9]_0\(9),
      R => p_0_in
    );
ven_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000050000001500"
    )
        port map (
      I0 => vsync_INST_0_i_2_n_0,
      I1 => \^q\(7),
      I2 => \^q\(9),
      I3 => rst_n,
      I4 => \^vcounter_reg[9]_0\(9),
      I5 => \^q\(8),
      O => ven
    );
vsync_INST_0: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFEFFFFFFFFFFFF"
    )
        port map (
      I0 => vsync_INST_0_i_1_n_0,
      I1 => \^vcounter_reg[9]_0\(4),
      I2 => \^vcounter_reg[9]_0\(9),
      I3 => \^vcounter_reg[9]_0\(0),
      I4 => \^vcounter_reg[9]_0\(1),
      I5 => vsync_INST_0_i_2_n_0,
      O => vsync
    );
vsync_INST_0_i_1: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(2),
      I1 => \^vcounter_reg[9]_0\(3),
      O => vsync_INST_0_i_1_n_0
    );
vsync_INST_0_i_2: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => \^vcounter_reg[9]_0\(6),
      I1 => \^vcounter_reg[9]_0\(8),
      I2 => \^vcounter_reg[9]_0\(5),
      I3 => \^vcounter_reg[9]_0\(7),
      O => vsync_INST_0_i_2_n_0
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    pixel_x : out STD_LOGIC_VECTOR ( 9 downto 0 );
    pixel_y : out STD_LOGIC_VECTOR ( 9 downto 0 );
    ven : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "part_1_vga_timing_0_0,vga_timing,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "vga_timing,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing
     port map (
      Q(9 downto 0) => pixel_x(9 downto 0),
      clk => clk,
      hsync => hsync,
      rst_n => rst_n,
      \vcounter_reg[9]_0\(9 downto 0) => pixel_y(9 downto 0),
      ven => ven,
      vsync => vsync
    );
end STRUCTURE;
