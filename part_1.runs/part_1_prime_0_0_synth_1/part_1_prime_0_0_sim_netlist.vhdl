-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec  8 17:21:34 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
--               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_prime_0_0_sim_netlist.vhdl
-- Design      : part_1_prime_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime is
  port (
    out_hsync : out STD_LOGIC;
    out_vsync : out STD_LOGIC;
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    rst_n : in STD_LOGIC;
    clk : in STD_LOGIC;
    hsync : in STD_LOGIC;
    vsync : in STD_LOGIC;
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 )
  );
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime is
  signal \delay_hsync_reg_n_0_[0]\ : STD_LOGIC;
  signal delay_vsync : STD_LOGIC_VECTOR ( 6 to 6 );
  signal \delay_vsync_reg_n_0_[0]\ : STD_LOGIC;
  signal p_0_in : STD_LOGIC;
  signal p_1_in : STD_LOGIC;
  attribute srl_bus_name : string;
  attribute srl_bus_name of \delay_hsync_reg[6]_srl6\ : label is "\U0/delay_hsync_reg ";
  attribute srl_name : string;
  attribute srl_name of \delay_hsync_reg[6]_srl6\ : label is "\U0/delay_hsync_reg[6]_srl6 ";
  attribute srl_bus_name of \delay_vsync_reg[6]_srl6\ : label is "\U0/delay_vsync_reg ";
  attribute srl_name of \delay_vsync_reg[6]_srl6\ : label is "\U0/delay_vsync_reg[6]_srl6 ";
begin
\delay_hsync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => rst_n,
      D => hsync,
      Q => \delay_hsync_reg_n_0_[0]\,
      R => '0'
    );
\delay_hsync_reg[6]_srl6\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"003F"
    )
        port map (
      A0 => '1',
      A1 => '0',
      A2 => '1',
      A3 => '0',
      CE => rst_n,
      CLK => clk,
      D => \delay_hsync_reg_n_0_[0]\,
      Q => p_1_in
    );
\delay_vsync_reg[0]\: unisim.vcomponents.FDRE
    generic map(
      INIT => '1'
    )
        port map (
      C => clk,
      CE => rst_n,
      D => vsync,
      Q => \delay_vsync_reg_n_0_[0]\,
      R => '0'
    );
\delay_vsync_reg[6]_srl6\: unisim.vcomponents.SRL16E
    generic map(
      INIT => X"003F"
    )
        port map (
      A0 => '1',
      A1 => '0',
      A2 => '1',
      A3 => '0',
      CE => rst_n,
      CLK => clk,
      D => \delay_vsync_reg_n_0_[0]\,
      Q => delay_vsync(6)
    );
\out_VGA_B_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_B(0),
      Q => out_VGA_B(0),
      R => p_0_in
    );
\out_VGA_B_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_B(1),
      Q => out_VGA_B(1),
      R => p_0_in
    );
\out_VGA_B_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_B(2),
      Q => out_VGA_B(2),
      R => p_0_in
    );
\out_VGA_B_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_B(3),
      Q => out_VGA_B(3),
      R => p_0_in
    );
\out_VGA_G_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_G(0),
      Q => out_VGA_G(0),
      R => p_0_in
    );
\out_VGA_G_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_G(1),
      Q => out_VGA_G(1),
      R => p_0_in
    );
\out_VGA_G_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_G(2),
      Q => out_VGA_G(2),
      R => p_0_in
    );
\out_VGA_G_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_G(3),
      Q => out_VGA_G(3),
      R => p_0_in
    );
\out_VGA_R_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_R(0),
      Q => out_VGA_R(0),
      R => p_0_in
    );
\out_VGA_R_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_R(1),
      Q => out_VGA_R(1),
      R => p_0_in
    );
\out_VGA_R_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_R(2),
      Q => out_VGA_R(2),
      R => p_0_in
    );
\out_VGA_R_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => VGA_R(3),
      Q => out_VGA_R(3),
      R => p_0_in
    );
out_hsync_i_1: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => p_0_in
    );
out_hsync_reg: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => p_1_in,
      Q => out_hsync,
      S => p_0_in
    );
out_vsync_reg: unisim.vcomponents.FDSE
     port map (
      C => clk,
      CE => '1',
      D => delay_vsync(6),
      Q => out_vsync,
      S => p_0_in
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
    hsync : in STD_LOGIC;
    vsync : in STD_LOGIC;
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    out_hsync : out STD_LOGIC;
    out_vsync : out STD_LOGIC;
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "part_1_prime_0_0,prime,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix : entity is "prime,Vivado 2020.2";
end decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix;

architecture STRUCTURE of decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix is
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
U0: entity work.decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime
     port map (
      VGA_B(3 downto 0) => VGA_B(3 downto 0),
      VGA_G(3 downto 0) => VGA_G(3 downto 0),
      VGA_R(3 downto 0) => VGA_R(3 downto 0),
      clk => clk,
      hsync => hsync,
      out_VGA_B(3 downto 0) => out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => out_VGA_R(3 downto 0),
      out_hsync => out_hsync,
      out_vsync => out_vsync,
      rst_n => rst_n,
      vsync => vsync
    );
end STRUCTURE;
