-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec 15 15:37:10 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /users/local/SECTI/part_1_student_2026/part_1.gen/sources_1/bd/part_1/ip/part_1_reg5_gen_0_0/part_1_reg5_gen_0_0_sim_netlist.vhdl
-- Design      : part_1_reg5_gen_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity part_1_reg5_gen_0_0_reg5_gen is
  port (
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    reserved : in STD_LOGIC;
    data : in STD_LOGIC;
    ready : in STD_LOGIC;
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    n : in STD_LOGIC_VECTOR ( 2 downto 0 )
  );
  attribute ORIG_REF_NAME : string;
  attribute ORIG_REF_NAME of part_1_reg5_gen_0_0_reg5_gen : entity is "reg5_gen";
end part_1_reg5_gen_0_0_reg5_gen;

architecture STRUCTURE of part_1_reg5_gen_0_0_reg5_gen is
  signal p_0_in : STD_LOGIC;
  signal \temp_B[0]_i_1_n_0\ : STD_LOGIC;
  signal \temp_B[1]_i_1_n_0\ : STD_LOGIC;
  signal \temp_B[2]_i_1_n_0\ : STD_LOGIC;
  signal \temp_B[3]_i_1_n_0\ : STD_LOGIC;
  signal \temp_B_reg_n_0_[0]\ : STD_LOGIC;
  signal \temp_B_reg_n_0_[1]\ : STD_LOGIC;
  signal \temp_B_reg_n_0_[2]\ : STD_LOGIC;
  signal \temp_B_reg_n_0_[3]\ : STD_LOGIC;
  signal \temp_G[0]_i_1_n_0\ : STD_LOGIC;
  signal \temp_G[1]_i_1_n_0\ : STD_LOGIC;
  signal \temp_G[2]_i_1_n_0\ : STD_LOGIC;
  signal \temp_G[3]_i_1_n_0\ : STD_LOGIC;
  signal \temp_G_reg_n_0_[0]\ : STD_LOGIC;
  signal \temp_G_reg_n_0_[1]\ : STD_LOGIC;
  signal \temp_G_reg_n_0_[2]\ : STD_LOGIC;
  signal \temp_G_reg_n_0_[3]\ : STD_LOGIC;
  signal \temp_R[0]_i_1_n_0\ : STD_LOGIC;
  signal \temp_R[1]_i_1_n_0\ : STD_LOGIC;
  signal \temp_R[2]_i_1_n_0\ : STD_LOGIC;
  signal \temp_R[3]_i_1_n_0\ : STD_LOGIC;
  signal \temp_R[3]_i_2_n_0\ : STD_LOGIC;
  signal \temp_R_reg_n_0_[0]\ : STD_LOGIC;
  signal \temp_R_reg_n_0_[1]\ : STD_LOGIC;
  signal \temp_R_reg_n_0_[2]\ : STD_LOGIC;
  signal \temp_R_reg_n_0_[3]\ : STD_LOGIC;
begin
\out_VGA_B_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B_reg_n_0_[0]\,
      Q => out_VGA_B(0),
      R => p_0_in
    );
\out_VGA_B_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B_reg_n_0_[1]\,
      Q => out_VGA_B(1),
      R => p_0_in
    );
\out_VGA_B_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B_reg_n_0_[2]\,
      Q => out_VGA_B(2),
      R => p_0_in
    );
\out_VGA_B_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B_reg_n_0_[3]\,
      Q => out_VGA_B(3),
      R => p_0_in
    );
\out_VGA_G_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G_reg_n_0_[0]\,
      Q => out_VGA_G(0),
      R => p_0_in
    );
\out_VGA_G_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G_reg_n_0_[1]\,
      Q => out_VGA_G(1),
      R => p_0_in
    );
\out_VGA_G_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G_reg_n_0_[2]\,
      Q => out_VGA_G(2),
      R => p_0_in
    );
\out_VGA_G_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G_reg_n_0_[3]\,
      Q => out_VGA_G(3),
      R => p_0_in
    );
\out_VGA_R[3]_i_1\: unisim.vcomponents.LUT1
    generic map(
      INIT => X"1"
    )
        port map (
      I0 => rst_n,
      O => p_0_in
    );
\out_VGA_R_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R_reg_n_0_[0]\,
      Q => out_VGA_R(0),
      R => p_0_in
    );
\out_VGA_R_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R_reg_n_0_[1]\,
      Q => out_VGA_R(1),
      R => p_0_in
    );
\out_VGA_R_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R_reg_n_0_[2]\,
      Q => out_VGA_R(2),
      R => p_0_in
    );
\out_VGA_R_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R_reg_n_0_[3]\,
      Q => out_VGA_R(3),
      R => p_0_in
    );
\temp_B[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_B(0),
      O => \temp_B[0]_i_1_n_0\
    );
\temp_B[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_B(1),
      O => \temp_B[1]_i_1_n_0\
    );
\temp_B[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_B(2),
      O => \temp_B[2]_i_1_n_0\
    );
\temp_B[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_B(3),
      O => \temp_B[3]_i_1_n_0\
    );
\temp_B_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B[0]_i_1_n_0\,
      Q => \temp_B_reg_n_0_[0]\,
      R => p_0_in
    );
\temp_B_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B[1]_i_1_n_0\,
      Q => \temp_B_reg_n_0_[1]\,
      R => p_0_in
    );
\temp_B_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B[2]_i_1_n_0\,
      Q => \temp_B_reg_n_0_[2]\,
      R => p_0_in
    );
\temp_B_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_B[3]_i_1_n_0\,
      Q => \temp_B_reg_n_0_[3]\,
      R => p_0_in
    );
\temp_G[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_G(0),
      O => \temp_G[0]_i_1_n_0\
    );
\temp_G[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_G(1),
      O => \temp_G[1]_i_1_n_0\
    );
\temp_G[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_G(2),
      O => \temp_G[2]_i_1_n_0\
    );
\temp_G[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_G(3),
      O => \temp_G[3]_i_1_n_0\
    );
\temp_G_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G[0]_i_1_n_0\,
      Q => \temp_G_reg_n_0_[0]\,
      R => p_0_in
    );
\temp_G_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G[1]_i_1_n_0\,
      Q => \temp_G_reg_n_0_[1]\,
      R => p_0_in
    );
\temp_G_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G[2]_i_1_n_0\,
      Q => \temp_G_reg_n_0_[2]\,
      R => p_0_in
    );
\temp_G_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_G[3]_i_1_n_0\,
      Q => \temp_G_reg_n_0_[3]\,
      R => p_0_in
    );
\temp_R[0]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_R(0),
      O => \temp_R[0]_i_1_n_0\
    );
\temp_R[1]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_R(1),
      O => \temp_R[1]_i_1_n_0\
    );
\temp_R[2]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_R(2),
      O => \temp_R[2]_i_1_n_0\
    );
\temp_R[3]_i_1\: unisim.vcomponents.LUT5
    generic map(
      INIT => X"BFFF4000"
    )
        port map (
      I0 => reserved,
      I1 => data,
      I2 => ready,
      I3 => \temp_R[3]_i_2_n_0\,
      I4 => VGA_R(3),
      O => \temp_R[3]_i_1_n_0\
    );
\temp_R[3]_i_2\: unisim.vcomponents.LUT3
    generic map(
      INIT => X"40"
    )
        port map (
      I0 => n(1),
      I1 => n(2),
      I2 => n(0),
      O => \temp_R[3]_i_2_n_0\
    );
\temp_R_reg[0]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R[0]_i_1_n_0\,
      Q => \temp_R_reg_n_0_[0]\,
      R => p_0_in
    );
\temp_R_reg[1]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R[1]_i_1_n_0\,
      Q => \temp_R_reg_n_0_[1]\,
      R => p_0_in
    );
\temp_R_reg[2]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R[2]_i_1_n_0\,
      Q => \temp_R_reg_n_0_[2]\,
      R => p_0_in
    );
\temp_R_reg[3]\: unisim.vcomponents.FDRE
     port map (
      C => clk,
      CE => '1',
      D => \temp_R[3]_i_1_n_0\,
      Q => \temp_R_reg_n_0_[3]\,
      R => p_0_in
    );
end STRUCTURE;
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity part_1_reg5_gen_0_0 is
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
    data : in STD_LOGIC;
    ready : in STD_LOGIC;
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    addrx : out STD_LOGIC_VECTOR ( 4 downto 0 );
    addry : out STD_LOGIC_VECTOR ( 4 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of part_1_reg5_gen_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of part_1_reg5_gen_0_0 : entity is "part_1_reg5_gen_0_0,reg5_gen,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of part_1_reg5_gen_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of part_1_reg5_gen_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of part_1_reg5_gen_0_0 : entity is "reg5_gen,Vivado 2020.2";
end part_1_reg5_gen_0_0;

architecture STRUCTURE of part_1_reg5_gen_0_0 is
  signal \^module_x\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal \^module_y\ : STD_LOGIC_VECTOR ( 4 downto 0 );
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  \^module_x\(4 downto 0) <= module_x(4 downto 0);
  \^module_y\(4 downto 0) <= module_y(4 downto 0);
  addrx(4 downto 0) <= \^module_x\(4 downto 0);
  addry(4 downto 0) <= \^module_y\(4 downto 0);
U0: entity work.part_1_reg5_gen_0_0_reg5_gen
     port map (
      VGA_B(3 downto 0) => VGA_B(3 downto 0),
      VGA_G(3 downto 0) => VGA_G(3 downto 0),
      VGA_R(3 downto 0) => VGA_R(3 downto 0),
      clk => clk,
      data => data,
      n(2 downto 0) => n(2 downto 0),
      out_VGA_B(3 downto 0) => out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => out_VGA_R(3 downto 0),
      ready => ready,
      reserved => reserved,
      rst_n => rst_n
    );
end STRUCTURE;
