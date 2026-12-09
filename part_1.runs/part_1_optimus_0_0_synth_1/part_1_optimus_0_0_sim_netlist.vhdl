-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec  8 15:35:39 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_optimus_0_0_sim_netlist.vhdl
-- Design      : part_1_optimus_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus is
  port (
    module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    region : out STD_LOGIC_VECTOR ( 2 downto 0 );
    pixel_x : in STD_LOGIC_VECTOR ( 8 downto 0 );
    pixel_y : in STD_LOGIC_VECTOR ( 8 downto 0 );
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    ven : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus is
  signal \module_x[1]_i_1_n_0\ : STD_LOGIC;
  signal \module_x[2]_i_2_n_0\ : STD_LOGIC;
  signal \module_x[2]_i_3_n_0\ : STD_LOGIC;
  signal \module_x[2]_i_4_n_0\ : STD_LOGIC;
  signal \module_x[3]_i_1_n_0\ : STD_LOGIC;
  signal \module_x[3]_i_2_n_0\ : STD_LOGIC;
  signal \module_x[3]_i_3_n_0\ : STD_LOGIC;
  signal \module_x[3]_i_4_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_1_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_3_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_4_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_5_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_6_n_0\ : STD_LOGIC;
  signal \module_x[4]_i_7_n_0\ : STD_LOGIC;
  signal \module_y[1]_i_1_n_0\ : STD_LOGIC;
  signal \module_y[3]_i_2_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_10_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_11_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_1_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_3_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_4_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_5_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_6_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_7_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_8_n_0\ : STD_LOGIC;
  signal \module_y[4]_i_9_n_0\ : STD_LOGIC;
  signal module_y_temp : STD_LOGIC_VECTOR ( 7 downto 3 );
  signal p_1_in : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \region[0]_i_1_n_0\ : STD_LOGIC;
  signal \region[1]_i_1_n_0\ : STD_LOGIC;
  signal \region[1]_i_2_n_0\ : STD_LOGIC;
  signal \region[1]_i_3_n_0\ : STD_LOGIC;
  signal \region[1]_i_4_n_0\ : STD_LOGIC;
  signal \region[1]_i_5_n_0\ : STD_LOGIC;
  signal \region[2]_i_1_n_0\ : STD_LOGIC;
  signal \region[2]_i_2_n_0\ : STD_LOGIC;
  signal \region[2]_i_3_n_0\ : STD_LOGIC;
  signal \region[2]_i_4_n_0\ : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \module_x[2]_i_2\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \module_x[2]_i_4\ : label is "soft_lutpair6";
  attribute SOFT_HLUTNM of \module_x[3]_i_2\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \module_x[3]_i_3\ : label is "soft_lutpair5";
  attribute SOFT_HLUTNM of \module_x[3]_i_4\ : label is "soft_lutpair2";
  attribute SOFT_HLUTNM of \module_x[4]_i_3\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \module_x[4]_i_4\ : label is "soft_lutpair7";
  attribute SOFT_HLUTNM of \module_x[4]_i_6\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \module_y[0]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \module_y[1]_i_1\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of \module_y[3]_i_2\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \module_y[4]_i_10\ : label is "soft_lutpair8";
  attribute SOFT_HLUTNM of \module_y[4]_i_2\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \module_y[4]_i_5\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \module_y[4]_i_6\ : label is "soft_lutpair4";
  attribute SOFT_HLUTNM of \module_y[4]_i_7\ : label is "soft_lutpair3";
  attribute SOFT_HLUTNM of \region[1]_i_5\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \region[2]_i_4\ : label is "soft_lutpair2";
begin
\module_x[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"10EF7788"
    )
        port map (
      I0 => \module_x[4]_i_4_n_0\,
      I1 => pixel_x(0),
      I2 => \module_x[4]_i_3_n_0\,
      I3 => pixel_x(2),
      I4 => pixel_x(1),
      O => p_1_in(0)
    );
\module_x[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A5A59595956A556A"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(1),
      I2 => pixel_x(2),
      I3 => \module_x[4]_i_3_n_0\,
      I4 => pixel_x(0),
      I5 => \module_x[4]_i_4_n_0\,
      O => \module_x[1]_i_1_n_0\
    );
\module_x[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"B4B4B4878787B487"
    )
        port map (
      I0 => \module_x[2]_i_2_n_0\,
      I1 => \module_x[4]_i_4_n_0\,
      I2 => pixel_x(4),
      I3 => \module_x[2]_i_3_n_0\,
      I4 => \module_x[4]_i_3_n_0\,
      I5 => \module_x[2]_i_4_n_0\,
      O => p_1_in(2)
    );
\module_x[2]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FEAA"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(1),
      I2 => pixel_x(0),
      I3 => pixel_x(2),
      O => \module_x[2]_i_2_n_0\
    );
\module_x[2]_i_3\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"80"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(1),
      I2 => pixel_x(2),
      O => \module_x[2]_i_3_n_0\
    );
\module_x[2]_i_4\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1555"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(2),
      I2 => pixel_x(1),
      I3 => pixel_x(0),
      O => \module_x[2]_i_4_n_0\
    );
\module_x[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAAA9595555A959"
    )
        port map (
      I0 => pixel_x(5),
      I1 => \module_x[3]_i_2_n_0\,
      I2 => \module_x[4]_i_3_n_0\,
      I3 => \module_x[3]_i_3_n_0\,
      I4 => \module_x[4]_i_4_n_0\,
      I5 => \module_x[3]_i_4_n_0\,
      O => \module_x[3]_i_1_n_0\
    );
\module_x[3]_i_2\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"1555"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(2),
      I2 => pixel_x(1),
      I3 => pixel_x(3),
      O => \module_x[3]_i_2_n_0\
    );
\module_x[3]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA8000"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(0),
      I2 => pixel_x(1),
      I3 => pixel_x(2),
      I4 => pixel_x(3),
      O => \module_x[3]_i_3_n_0\
    );
\module_x[3]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEEEA"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(2),
      I2 => pixel_x(0),
      I3 => pixel_x(1),
      I4 => pixel_x(3),
      O => \module_x[3]_i_4_n_0\
    );
\module_x[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4FFF"
    )
        port map (
      I0 => \module_x[4]_i_3_n_0\,
      I1 => \module_x[4]_i_4_n_0\,
      I2 => rst_n,
      I3 => ven,
      O => \module_x[4]_i_1_n_0\
    );
\module_x[4]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"6A6A6A6A5959596A"
    )
        port map (
      I0 => pixel_x(6),
      I1 => \module_x[4]_i_4_n_0\,
      I2 => \module_x[4]_i_5_n_0\,
      I3 => \module_x[4]_i_3_n_0\,
      I4 => \module_x[4]_i_6_n_0\,
      I5 => \module_x[4]_i_7_n_0\,
      O => p_1_in(4)
    );
\module_x[4]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => \region[1]_i_2_n_0\,
      I1 => \region[2]_i_2_n_0\,
      O => \module_x[4]_i_3_n_0\
    );
\module_x[4]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => \region[1]_i_3_n_0\,
      I1 => \region[1]_i_2_n_0\,
      O => \module_x[4]_i_4_n_0\
    );
\module_x[4]_i_5\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000011111"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(3),
      I2 => pixel_x(1),
      I3 => pixel_x(0),
      I4 => pixel_x(2),
      I5 => pixel_x(4),
      O => \module_x[4]_i_5_n_0\
    );
\module_x[4]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAAA8000"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(3),
      I2 => pixel_x(1),
      I3 => pixel_x(2),
      I4 => pixel_x(4),
      O => \module_x[4]_i_6_n_0\
    );
\module_x[4]_i_7\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0111111155555555"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(3),
      I2 => pixel_x(2),
      I3 => pixel_x(1),
      I4 => pixel_x(0),
      I5 => pixel_x(4),
      O => \module_x[4]_i_7_n_0\
    );
\module_x_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(0),
      Q => module_x(0),
      R => \module_x[4]_i_1_n_0\
    );
\module_x_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \module_x[1]_i_1_n_0\,
      Q => module_x(1),
      R => \module_x[4]_i_1_n_0\
    );
\module_x_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(2),
      Q => module_x(2),
      R => \module_x[4]_i_1_n_0\
    );
\module_x_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \module_x[3]_i_1_n_0\,
      Q => module_x(3),
      R => \module_x[4]_i_1_n_0\
    );
\module_x_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in(4),
      Q => module_x(4),
      R => \module_x[4]_i_1_n_0\
    );
\module_y[0]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4FB0"
    )
        port map (
      I0 => pixel_y(0),
      I1 => \module_y[4]_i_3_n_0\,
      I2 => pixel_y(1),
      I3 => pixel_y(2),
      O => module_y_temp(3)
    );
\module_y[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"956A556A"
    )
        port map (
      I0 => pixel_y(3),
      I1 => pixel_y(2),
      I2 => pixel_y(1),
      I3 => \module_y[4]_i_3_n_0\,
      I4 => pixel_y(0),
      O => \module_y[1]_i_1_n_0\
    );
\module_y[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"A9996AAA99996AAA"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(3),
      I2 => pixel_y(1),
      I3 => pixel_y(2),
      I4 => \module_y[4]_i_3_n_0\,
      I5 => pixel_y(0),
      O => module_y_temp(5)
    );
\module_y[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAAA9A9959595555"
    )
        port map (
      I0 => pixel_y(5),
      I1 => pixel_y(3),
      I2 => \module_y[3]_i_2_n_0\,
      I3 => pixel_y(0),
      I4 => pixel_y(4),
      I5 => \module_y[4]_i_3_n_0\,
      O => module_y_temp(6)
    );
\module_y[3]_i_2\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => pixel_y(1),
      I1 => pixel_y(2),
      O => \module_y[3]_i_2_n_0\
    );
\module_y[4]_i_1\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"4FFF"
    )
        port map (
      I0 => \module_y[4]_i_3_n_0\,
      I1 => \module_y[4]_i_4_n_0\,
      I2 => rst_n,
      I3 => ven,
      O => \module_y[4]_i_1_n_0\
    );
\module_y[4]_i_10\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"8"
    )
        port map (
      I0 => pixel_y(1),
      I1 => pixel_y(0),
      O => \module_y[4]_i_10_n_0\
    );
\module_y[4]_i_11\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"B"
    )
        port map (
      I0 => pixel_y(8),
      I1 => pixel_y(7),
      O => \module_y[4]_i_11_n_0\
    );
\module_y[4]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"AAA9A9A9"
    )
        port map (
      I0 => pixel_y(6),
      I1 => pixel_y(5),
      I2 => \module_y[4]_i_5_n_0\,
      I3 => \module_y[4]_i_3_n_0\,
      I4 => \module_y[4]_i_6_n_0\,
      O => module_y_temp(7)
    );
\module_y[4]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000000000E0"
    )
        port map (
      I0 => \module_y[4]_i_6_n_0\,
      I1 => \module_y[4]_i_7_n_0\,
      I2 => pixel_y(7),
      I3 => pixel_y(8),
      I4 => \module_y[4]_i_8_n_0\,
      I5 => \module_y[4]_i_9_n_0\,
      O => \module_y[4]_i_3_n_0\
    );
\module_y[4]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00000000FFFFFF01"
    )
        port map (
      I0 => \module_y[4]_i_5_n_0\,
      I1 => pixel_y(5),
      I2 => pixel_y(6),
      I3 => pixel_y(7),
      I4 => pixel_y(8),
      I5 => \module_y[4]_i_9_n_0\,
      O => \module_y[4]_i_4_n_0\
    );
\module_y[4]_i_5\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"8000"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(3),
      I2 => pixel_y(1),
      I3 => pixel_y(2),
      O => \module_y[4]_i_5_n_0\
    );
\module_y[4]_i_6\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFFEAAA"
    )
        port map (
      I0 => pixel_y(4),
      I1 => pixel_y(0),
      I2 => pixel_y(2),
      I3 => pixel_y(1),
      I4 => pixel_y(3),
      O => \module_y[4]_i_6_n_0\
    );
\module_y[4]_i_7\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => pixel_y(6),
      I1 => pixel_y(5),
      O => \module_y[4]_i_7_n_0\
    );
\module_y[4]_i_8\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"F000E000F0000000"
    )
        port map (
      I0 => pixel_y(2),
      I1 => \module_y[4]_i_10_n_0\,
      I2 => pixel_y(6),
      I3 => pixel_y(5),
      I4 => pixel_y(4),
      I5 => pixel_y(3),
      O => \module_y[4]_i_8_n_0\
    );
\module_y[4]_i_9\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000000000001"
    )
        port map (
      I0 => \module_y[4]_i_7_n_0\,
      I1 => pixel_y(4),
      I2 => pixel_y(3),
      I3 => \module_y[4]_i_11_n_0\,
      I4 => pixel_y(1),
      I5 => pixel_y(2),
      O => \module_y[4]_i_9_n_0\
    );
\module_y_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y_temp(3),
      Q => module_y(0),
      R => \module_y[4]_i_1_n_0\
    );
\module_y_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \module_y[1]_i_1_n_0\,
      Q => module_y(1),
      R => \module_y[4]_i_1_n_0\
    );
\module_y_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y_temp(5),
      Q => module_y(2),
      R => \module_y[4]_i_1_n_0\
    );
\module_y_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y_temp(6),
      Q => module_y(3),
      R => \module_y[4]_i_1_n_0\
    );
\module_y_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y_temp(7),
      Q => module_y(4),
      R => \module_y[4]_i_1_n_0\
    );
\region[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FBCFFFFFFFFFFFFF"
    )
        port map (
      I0 => \module_x[4]_i_4_n_0\,
      I1 => \module_y[4]_i_4_n_0\,
      I2 => \module_x[4]_i_3_n_0\,
      I3 => \module_y[4]_i_3_n_0\,
      I4 => rst_n,
      I5 => ven,
      O => \region[0]_i_1_n_0\
    );
\region[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF3074307F"
    )
        port map (
      I0 => \region[1]_i_2_n_0\,
      I1 => \module_y[4]_i_3_n_0\,
      I2 => \module_y[4]_i_4_n_0\,
      I3 => \region[1]_i_3_n_0\,
      I4 => \region[2]_i_2_n_0\,
      I5 => \region[2]_i_3_n_0\,
      O => \region[1]_i_1_n_0\
    );
\region[1]_i_2\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"03400040"
    )
        port map (
      I0 => \module_x[4]_i_7_n_0\,
      I1 => pixel_x(6),
      I2 => pixel_x(7),
      I3 => pixel_x(8),
      I4 => \region[1]_i_4_n_0\,
      O => \region[1]_i_2_n_0\
    );
\region[1]_i_3\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"03203320"
    )
        port map (
      I0 => \module_x[4]_i_6_n_0\,
      I1 => pixel_x(8),
      I2 => pixel_x(6),
      I3 => pixel_x(7),
      I4 => \region[1]_i_5_n_0\,
      O => \region[1]_i_3_n_0\
    );
\region[1]_i_4\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"7F7F7F7F7FFFFFFF"
    )
        port map (
      I0 => pixel_x(5),
      I1 => pixel_x(3),
      I2 => pixel_x(4),
      I3 => pixel_x(1),
      I4 => pixel_x(0),
      I5 => pixel_x(2),
      O => \region[1]_i_4_n_0\
    );
\region[1]_i_5\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFECCCC"
    )
        port map (
      I0 => pixel_x(3),
      I1 => pixel_x(5),
      I2 => pixel_x(2),
      I3 => pixel_x(1),
      I4 => pixel_x(4),
      O => \region[1]_i_5_n_0\
    );
\region[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"FFFFFFFF72FF7272"
    )
        port map (
      I0 => \module_y[4]_i_3_n_0\,
      I1 => \region[2]_i_2_n_0\,
      I2 => \module_y[4]_i_4_n_0\,
      I3 => \module_x[4]_i_3_n_0\,
      I4 => \module_x[4]_i_4_n_0\,
      I5 => \region[2]_i_3_n_0\,
      O => \region[2]_i_1_n_0\
    );
\region[2]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0003030301010101"
    )
        port map (
      I0 => \module_x[4]_i_5_n_0\,
      I1 => pixel_x(7),
      I2 => pixel_x(8),
      I3 => \region[2]_i_4_n_0\,
      I4 => pixel_x(5),
      I5 => pixel_x(6),
      O => \region[2]_i_2_n_0\
    );
\region[2]_i_3\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"7"
    )
        port map (
      I0 => ven,
      I1 => rst_n,
      O => \region[2]_i_3_n_0\
    );
\region[2]_i_4\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"FFFEAAAA"
    )
        port map (
      I0 => pixel_x(4),
      I1 => pixel_x(0),
      I2 => pixel_x(1),
      I3 => pixel_x(2),
      I4 => pixel_x(3),
      O => \region[2]_i_4_n_0\
    );
\region_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \region[0]_i_1_n_0\,
      Q => region(0),
      R => '0'
    );
\region_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \region[1]_i_1_n_0\,
      Q => region(1),
      R => '0'
    );
\region_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \region[2]_i_1_n_0\,
      Q => region(2),
      R => '0'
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
    ven : in STD_LOGIC;
    pixel_x : in STD_LOGIC_VECTOR ( 9 downto 0 );
    pixel_y : in STD_LOGIC_VECTOR ( 9 downto 0 );
    module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    region : out STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "part_1_optimus_0_0,optimus,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "optimus,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus
     port map (
      clk => clk,
      module_x(4 downto 0) => module_x(4 downto 0),
      module_y(4 downto 0) => module_y(4 downto 0),
      pixel_x(8 downto 0) => pixel_x(9 downto 1),
      pixel_y(8 downto 0) => pixel_y(9 downto 1),
      region(2 downto 0) => region(2 downto 0),
      rst_n => rst_n,
      ven => ven
    );
end STRUCTURE;
