-- Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
-- --------------------------------------------------------------------------------
-- Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
-- Date        : Tue Dec  1 14:57:38 2026
-- Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
-- Command     : write_vhdl -force -mode funcsim
--               /users/local/SECTI/part_1_student_2026/part_1.gen/sources_1/bd/part_1/ip/part_1_frame_composition_0_0/part_1_frame_composition_0_0_sim_netlist.vhdl
-- Design      : part_1_frame_composition_0_0
-- Purpose     : This VHDL netlist is a functional simulation representation of the design and should not be modified or
--               synthesized. This netlist cannot be used for SDF annotated simulation.
-- Device      : xc7z020clg484-1
-- --------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity part_1_frame_composition_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    pixel_x : in STD_LOGIC_VECTOR ( 9 downto 0 );
    pixel_y : in STD_LOGIC_VECTOR ( 9 downto 0 );
    ven : in STD_LOGIC;
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  attribute NotValidForBitStream : boolean;
  attribute NotValidForBitStream of part_1_frame_composition_0_0 : entity is true;
  attribute CHECK_LICENSE_TYPE : string;
  attribute CHECK_LICENSE_TYPE of part_1_frame_composition_0_0 : entity is "part_1_frame_composition_0_0,frame_composition,{}";
  attribute downgradeipidentifiedwarnings : string;
  attribute downgradeipidentifiedwarnings of part_1_frame_composition_0_0 : entity is "yes";
  attribute ip_definition_source : string;
  attribute ip_definition_source of part_1_frame_composition_0_0 : entity is "module_ref";
  attribute x_core_info : string;
  attribute x_core_info of part_1_frame_composition_0_0 : entity is "frame_composition,Vivado 2020.2";
end part_1_frame_composition_0_0;

architecture STRUCTURE of part_1_frame_composition_0_0 is
  signal \<const0>\ : STD_LOGIC;
  signal \^ven\ : STD_LOGIC;
  attribute x_interface_info : string;
  attribute x_interface_info of clk : signal is "xilinx.com:signal:clock:1.0 clk CLK";
  attribute x_interface_parameter : string;
  attribute x_interface_parameter of clk : signal is "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0";
  attribute x_interface_info of rst_n : signal is "xilinx.com:signal:reset:1.0 rst_n RST";
  attribute x_interface_parameter of rst_n : signal is "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0";
begin
  VGA_B(3) <= \<const0>\;
  VGA_B(2) <= \<const0>\;
  VGA_B(1) <= \<const0>\;
  VGA_B(0) <= \<const0>\;
  VGA_G(3) <= \<const0>\;
  VGA_G(2) <= \<const0>\;
  VGA_G(1) <= \<const0>\;
  VGA_G(0) <= \<const0>\;
  VGA_R(3) <= \^ven\;
  VGA_R(2) <= \^ven\;
  VGA_R(1) <= \^ven\;
  VGA_R(0) <= \^ven\;
  \^ven\ <= ven;
GND: unisim.vcomponents.GND
     port map (
      G => \<const0>\
    );
end STRUCTURE;
