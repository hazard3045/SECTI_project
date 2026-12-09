--Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
--Date        : Wed Dec  9 14:46:11 2026
--Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
--Command     : generate_target part_1_wrapper.bd
--Design      : part_1_wrapper
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity part_1_wrapper is
  port (
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync : out STD_LOGIC;
    reset_rtl : in STD_LOGIC;
    sys_clock : in STD_LOGIC;
    vsync : out STD_LOGIC
  );
end part_1_wrapper;

architecture STRUCTURE of part_1_wrapper is
  component part_1 is
  port (
    sys_clock : in STD_LOGIC;
    reset_rtl : in STD_LOGIC;
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component part_1;
begin
part_1_i: component part_1
     port map (
      VGA_B(3 downto 0) => VGA_B(3 downto 0),
      VGA_G(3 downto 0) => VGA_G(3 downto 0),
      VGA_R(3 downto 0) => VGA_R(3 downto 0),
      hsync => hsync,
      reset_rtl => reset_rtl,
      sys_clock => sys_clock,
      vsync => vsync
    );
end STRUCTURE;
