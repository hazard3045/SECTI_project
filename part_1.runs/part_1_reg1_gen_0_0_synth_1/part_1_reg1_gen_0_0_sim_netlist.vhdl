-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Wed Dec  9 15:48:21 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_reg1_gen_0_0_sim_netlist.vhdl
-- Design      : part_1_reg1_gen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg1_gen is
  port (
    out_module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_n : out STD_LOGIC_VECTOR ( 2 downto 0 );
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_reserved : out STD_LOGIC;
    module_x : in STD_LOGIC_VECTOR ( 4 downto 0 );
    clk : in STD_LOGIC;
    module_y : in STD_LOGIC_VECTOR ( 4 downto 0 );
    n : in STD_LOGIC_VECTOR ( 2 downto 0 );
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    reserved : in STD_LOGIC;
    rst_n : in STD_LOGIC
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg1_gen;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg1_gen is
  signal \out_VGA_B[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_B[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_B[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_B[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_G[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_G[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_G[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_G[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_R[0]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_R[1]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_R[2]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_1_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_2_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_3_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_4_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_5_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_6_n_0\ : STD_LOGIC;
  signal \out_VGA_R[3]_i_7_n_0\ : STD_LOGIC;
  signal out_reserved_i_1_n_0 : STD_LOGIC;
  signal out_reserved_i_2_n_0 : STD_LOGIC;
  signal out_reserved_i_3_n_0 : STD_LOGIC;
  signal out_reserved_i_4_n_0 : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  attribute SOFT_HLUTNM : string;
  attribute SOFT_HLUTNM of \out_VGA_R[3]_i_4\ : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of \out_VGA_R[3]_i_7\ : label is "soft_lutpair0";
  attribute SOFT_HLUTNM of out_reserved_i_3 : label is "soft_lutpair1";
  attribute SOFT_HLUTNM of out_reserved_i_4 : label is "soft_lutpair0";
begin
\out_VGA_B[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_B(0),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_B[0]_i_1_n_0\
    );
\out_VGA_B[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_B(1),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_B[1]_i_1_n_0\
    );
\out_VGA_B[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_B(2),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_B[2]_i_1_n_0\
    );
\out_VGA_B[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_B(3),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_B[3]_i_1_n_0\
    );
\out_VGA_B_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_B[0]_i_1_n_0\,
      Q => out_VGA_B(0),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_B_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_B[1]_i_1_n_0\,
      Q => out_VGA_B(1),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_B_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_B[2]_i_1_n_0\,
      Q => out_VGA_B(2),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_B_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_B[3]_i_1_n_0\,
      Q => out_VGA_B(3),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_G[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_G(0),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_G[0]_i_1_n_0\
    );
\out_VGA_G[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_G(1),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_G[1]_i_1_n_0\
    );
\out_VGA_G[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_G(2),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_G[2]_i_1_n_0\
    );
\out_VGA_G[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_G(3),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_G[3]_i_1_n_0\
    );
\out_VGA_G_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_G[0]_i_1_n_0\,
      Q => out_VGA_G(0),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_G_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_G[1]_i_1_n_0\,
      Q => out_VGA_G(1),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_G_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_G[2]_i_1_n_0\,
      Q => out_VGA_G(2),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_G_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_G[3]_i_1_n_0\,
      Q => out_VGA_G(3),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_R[0]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_R(0),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_R[0]_i_1_n_0\
    );
\out_VGA_R[1]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_R(1),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_R[1]_i_1_n_0\
    );
\out_VGA_R[2]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_R(2),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_R[2]_i_1_n_0\
    );
\out_VGA_R[3]_i_1\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"00800000FFFFFFFF"
    )
        port map (
      I0 => \out_VGA_R[3]_i_3_n_0\,
      I1 => \out_VGA_R[3]_i_4_n_0\,
      I2 => module_x(4),
      I3 => module_x(3),
      I4 => \out_VGA_R[3]_i_5_n_0\,
      I5 => rst_n,
      O => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_R[3]_i_2\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"AAEAEAEAAAEAEAAA"
    )
        port map (
      I0 => VGA_R(3),
      I1 => \out_VGA_R[3]_i_6_n_0\,
      I2 => \out_VGA_R[3]_i_7_n_0\,
      I3 => n(1),
      I4 => n(2),
      I5 => n(0),
      O => \out_VGA_R[3]_i_2_n_0\
    );
\out_VGA_R[3]_i_3\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000005703031357"
    )
        port map (
      I0 => module_x(2),
      I1 => module_x(0),
      I2 => module_x(1),
      I3 => module_y(1),
      I4 => module_y(0),
      I5 => module_y(2),
      O => \out_VGA_R[3]_i_3_n_0\
    );
\out_VGA_R[3]_i_4\: unisim.vcomponents.LUT2
    generic map(
      INIT => X"2"
    )
        port map (
      I0 => module_y(4),
      I1 => module_y(3),
      O => \out_VGA_R[3]_i_4_n_0\
    );
\out_VGA_R[3]_i_5\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"3E"
    )
        port map (
      I0 => n(0),
      I1 => n(2),
      I2 => n(1),
      O => \out_VGA_R[3]_i_5_n_0\
    );
\out_VGA_R[3]_i_6\: unisim.vcomponents.LUT6
    generic map(
      INIT => X"0000000200000000"
    )
        port map (
      I0 => module_x(4),
      I1 => module_y(2),
      I2 => module_x(2),
      I3 => module_x(3),
      I4 => module_y(3),
      I5 => module_y(4),
      O => \out_VGA_R[3]_i_6_n_0\
    );
\out_VGA_R[3]_i_7\: unisim.vcomponents.LUT4
    generic map(
      INIT => X"FA88"
    )
        port map (
      I0 => module_y(0),
      I1 => module_x(1),
      I2 => module_y(1),
      I3 => module_x(0),
      O => \out_VGA_R[3]_i_7_n_0\
    );
\out_VGA_R_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_R[0]_i_1_n_0\,
      Q => out_VGA_R(0),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_R_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_R[1]_i_1_n_0\,
      Q => out_VGA_R(1),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_R_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_R[2]_i_1_n_0\,
      Q => out_VGA_R(2),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_VGA_R_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \out_VGA_R[3]_i_2_n_0\,
      Q => out_VGA_R(3),
      R => \out_VGA_R[3]_i_1_n_0\
    );
\out_module_x[4]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => p_0_in
    );
\out_module_x_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_x(0),
      Q => out_module_x(0),
      R => p_0_in
    );
\out_module_x_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_x(1),
      Q => out_module_x(1),
      R => p_0_in
    );
\out_module_x_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_x(2),
      Q => out_module_x(2),
      R => p_0_in
    );
\out_module_x_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_x(3),
      Q => out_module_x(3),
      R => p_0_in
    );
\out_module_x_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_x(4),
      Q => out_module_x(4),
      R => p_0_in
    );
\out_module_y_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y(0),
      Q => out_module_y(0),
      R => p_0_in
    );
\out_module_y_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y(1),
      Q => out_module_y(1),
      R => p_0_in
    );
\out_module_y_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y(2),
      Q => out_module_y(2),
      R => p_0_in
    );
\out_module_y_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y(3),
      Q => out_module_y(3),
      R => p_0_in
    );
\out_module_y_reg[4]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => module_y(4),
      Q => out_module_y(4),
      R => p_0_in
    );
\out_n_reg[0]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => n(0),
      Q => out_n(0),
      S => p_0_in
    );
\out_n_reg[1]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => n(1),
      Q => out_n(1),
      S => p_0_in
    );
\out_n_reg[2]\: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => n(2),
      Q => out_n(2),
      S => p_0_in
    );
out_reserved_i_1: unisim.vcomponents.LUT6
    generic map(
      INIT => X"BFAAAAAAAAAAAAAA"
    )
        port map (
      I0 => reserved,
      I1 => out_reserved_i_2_n_0,
      I2 => module_x(2),
      I3 => \out_VGA_R[3]_i_5_n_0\,
      I4 => out_reserved_i_3_n_0,
      I5 => out_reserved_i_4_n_0,
      O => out_reserved_i_1_n_0
    );
out_reserved_i_2: unisim.vcomponents.LUT2
    generic map(
      INIT => X"E"
    )
        port map (
      I0 => module_x(0),
      I1 => module_x(1),
      O => out_reserved_i_2_n_0
    );
out_reserved_i_3: unisim.vcomponents.LUT4
    generic map(
      INIT => X"0400"
    )
        port map (
      I0 => module_x(3),
      I1 => module_x(4),
      I2 => module_y(3),
      I3 => module_y(4),
      O => out_reserved_i_3_n_0
    );
out_reserved_i_4: unisim.vcomponents.LUT3
    generic map(
      INIT => X"1F"
    )
        port map (
      I0 => module_y(1),
      I1 => module_y(0),
      I2 => module_y(2),
      O => out_reserved_i_4_n_0
    );
out_reserved_reg: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => out_reserved_i_1_n_0,
      Q => out_reserved,
      R => p_0_in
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
    module_x : in STD_LOGIC_VECTOR ( 4 downto 0 );
    module_y : in STD_LOGIC_VECTOR ( 4 downto 0 );
    n : in STD_LOGIC_VECTOR ( 2 downto 0 );
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    reserved : in STD_LOGIC;
    out_module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_n : out STD_LOGIC_VECTOR ( 2 downto 0 );
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_reserved : out STD_LOGIC
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "part_1_reg1_gen_0_0,reg1_gen,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "reg1_gen,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg1_gen
     port map (
      VGA_B(3 downto 0) => VGA_B(3 downto 0),
      VGA_G(3 downto 0) => VGA_G(3 downto 0),
      VGA_R(3 downto 0) => VGA_R(3 downto 0),
      clk => clk,
      module_x(4 downto 0) => module_x(4 downto 0),
      module_y(4 downto 0) => module_y(4 downto 0),
      n(2 downto 0) => n(2 downto 0),
      out_VGA_B(3 downto 0) => out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => out_module_x(4 downto 0),
      out_module_y(4 downto 0) => out_module_y(4 downto 0),
      out_n(2 downto 0) => out_n(2 downto 0),
      out_reserved => out_reserved,
      reserved => reserved,
      rst_n => rst_n
    );
end STRUCTURE;
