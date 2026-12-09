--Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
----------------------------------------------------------------------------------
--Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
--Date        : Wed Dec  9 14:46:11 2026
--Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
--Command     : generate_target part_1.bd
--Design      : part_1
--Purpose     : IP block netlist
----------------------------------------------------------------------------------
library IEEE;
use IEEE.STD_LOGIC_1164.ALL;
library UNISIM;
use UNISIM.VCOMPONENTS.ALL;
entity part_1 is
  port (
    VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    hsync : out STD_LOGIC;
    reset_rtl : in STD_LOGIC;
    sys_clock : in STD_LOGIC;
    vsync : out STD_LOGIC
  );
  attribute CORE_GENERATION_INFO : string;
  attribute CORE_GENERATION_INFO of part_1 : entity is "part_1,IP_Integrator,{x_ipVendor=xilinx.com,x_ipLibrary=BlockDiagram,x_ipName=part_1,x_ipVersion=1.00.a,x_ipLanguage=VHDL,numBlks=12,numReposBlks=12,numNonXlnxBlks=0,numHierBlks=0,maxHierDepth=0,numSysgenBlks=0,numHlsBlks=0,numHdlrefBlks=10,numPkgbdBlks=0,bdsource=USER,da_board_cnt=1,da_clkrst_cnt=3,synth_mode=OOC_per_IP}";
  attribute HW_HANDOFF : string;
  attribute HW_HANDOFF of part_1 : entity is "part_1.hwdef";
end part_1;

architecture STRUCTURE of part_1 is
  component part_1_clk_wiz_0_0 is
  port (
    clk_in1 : in STD_LOGIC;
    clk_out1 : out STD_LOGIC
  );
  end component part_1_clk_wiz_0_0;
  component part_1_proc_sys_reset_0_0 is
  port (
    slowest_sync_clk : in STD_LOGIC;
    ext_reset_in : in STD_LOGIC;
    aux_reset_in : in STD_LOGIC;
    mb_debug_sys_rst : in STD_LOGIC;
    dcm_locked : in STD_LOGIC;
    mb_reset : out STD_LOGIC;
    bus_struct_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_reset : out STD_LOGIC_VECTOR ( 0 to 0 );
    interconnect_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 );
    peripheral_aresetn : out STD_LOGIC_VECTOR ( 0 to 0 )
  );
  end component part_1_proc_sys_reset_0_0;
  component part_1_vga_timing_0_0 is
  port (
    clk : in STD_LOGIC;
    rst_n : in STD_LOGIC;
    hsync : out STD_LOGIC;
    vsync : out STD_LOGIC;
    pixel_x : out STD_LOGIC_VECTOR ( 9 downto 0 );
    pixel_y : out STD_LOGIC_VECTOR ( 9 downto 0 );
    ven : out STD_LOGIC
  );
  end component part_1_vga_timing_0_0;
  component part_1_prime_0_0 is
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
  end component part_1_prime_0_0;
  component part_1_optimus_0_0 is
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
  end component part_1_optimus_0_0;
  component part_1_frame_composition_0_0 is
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
  end component part_1_frame_composition_0_0;
  component part_1_reg5_gen_0_0 is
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
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 )
  );
  end component part_1_reg5_gen_0_0;
  component part_1_reg4_gen_0_0 is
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
  end component part_1_reg4_gen_0_0;
  component part_1_reg0_gen_0_0 is
  port (
    clk : in STD_LOGIC;
    module_x : in STD_LOGIC_VECTOR ( 4 downto 0 );
    module_y : in STD_LOGIC_VECTOR ( 4 downto 0 );
    rst_n : in STD_LOGIC;
    n : in STD_LOGIC_VECTOR ( 2 downto 0 );
    VGA_R : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_G : in STD_LOGIC_VECTOR ( 3 downto 0 );
    VGA_B : in STD_LOGIC_VECTOR ( 3 downto 0 );
    out_module_x : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_module_y : out STD_LOGIC_VECTOR ( 4 downto 0 );
    out_n : out STD_LOGIC_VECTOR ( 2 downto 0 );
    out_VGA_R : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_G : out STD_LOGIC_VECTOR ( 3 downto 0 );
    out_VGA_B : out STD_LOGIC_VECTOR ( 3 downto 0 );
    reserved : out STD_LOGIC
  );
  end component part_1_reg0_gen_0_0;
  component part_1_reg1_gen_0_0 is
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
  end component part_1_reg1_gen_0_0;
  component part_1_reg2_gen_0_0 is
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
  end component part_1_reg2_gen_0_0;
  component part_1_reg3_gen_0_0 is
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
  end component part_1_reg3_gen_0_0;
  signal Sync_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal Sync_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal Sync_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal clk_wiz_0_clk_out1 : STD_LOGIC;
  signal frame_composition_0_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal frame_composition_0_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal frame_composition_0_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal optimus_0_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal optimus_0_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal optimus_0_region : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal prime_0_out_hsync : STD_LOGIC;
  signal prime_0_out_vsync : STD_LOGIC;
  signal proc_sys_reset_0_peripheral_aresetn : STD_LOGIC_VECTOR ( 0 to 0 );
  signal reg0_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg0_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg0_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg0_gen_0_out_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg0_gen_0_out_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg0_gen_0_out_n : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg0_gen_0_reserved : STD_LOGIC;
  signal reg1_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg1_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg1_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg1_gen_0_out_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg1_gen_0_out_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg1_gen_0_out_n : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg1_gen_0_out_reserved : STD_LOGIC;
  signal reg2_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg2_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg2_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg2_gen_0_out_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg2_gen_0_out_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg2_gen_0_out_n : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg2_gen_0_out_reserved : STD_LOGIC;
  signal reg3_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg3_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg3_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg3_gen_0_out_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg3_gen_0_out_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg3_gen_0_out_n : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg3_gen_0_out_reserved : STD_LOGIC;
  signal reg4_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg4_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg4_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg4_gen_0_out_module_x : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg4_gen_0_out_module_y : STD_LOGIC_VECTOR ( 4 downto 0 );
  signal reg4_gen_0_out_n : STD_LOGIC_VECTOR ( 2 downto 0 );
  signal reg4_gen_0_out_reserved : STD_LOGIC;
  signal reg5_gen_0_out_VGA_B : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg5_gen_0_out_VGA_G : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reg5_gen_0_out_VGA_R : STD_LOGIC_VECTOR ( 3 downto 0 );
  signal reset_rtl_1 : STD_LOGIC;
  signal sys_clock_1 : STD_LOGIC;
  signal vga_timing_0_hsync : STD_LOGIC;
  signal vga_timing_0_pixel_x : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal vga_timing_0_pixel_y : STD_LOGIC_VECTOR ( 9 downto 0 );
  signal vga_timing_0_ven : STD_LOGIC;
  signal vga_timing_0_vsync : STD_LOGIC;
  signal NLW_proc_sys_reset_0_mb_reset_UNCONNECTED : STD_LOGIC;
  signal NLW_proc_sys_reset_0_bus_struct_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_proc_sys_reset_0_interconnect_aresetn_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  signal NLW_proc_sys_reset_0_peripheral_reset_UNCONNECTED : STD_LOGIC_VECTOR ( 0 to 0 );
  attribute X_INTERFACE_INFO : string;
  attribute X_INTERFACE_INFO of reset_rtl : signal is "xilinx.com:signal:reset:1.0 RST.RESET_RTL RST";
  attribute X_INTERFACE_PARAMETER : string;
  attribute X_INTERFACE_PARAMETER of reset_rtl : signal is "XIL_INTERFACENAME RST.RESET_RTL, INSERT_VIP 0, POLARITY ACTIVE_HIGH";
  attribute X_INTERFACE_INFO of sys_clock : signal is "xilinx.com:signal:clock:1.0 CLK.SYS_CLOCK CLK";
  attribute X_INTERFACE_PARAMETER of sys_clock : signal is "XIL_INTERFACENAME CLK.SYS_CLOCK, CLK_DOMAIN part_1_sys_clock, FREQ_HZ 100000000, FREQ_TOLERANCE_HZ 0, INSERT_VIP 0, PHASE 0.000";
begin
  VGA_B(3 downto 0) <= Sync_out_VGA_B(3 downto 0);
  VGA_G(3 downto 0) <= Sync_out_VGA_G(3 downto 0);
  VGA_R(3 downto 0) <= Sync_out_VGA_R(3 downto 0);
  hsync <= prime_0_out_hsync;
  reset_rtl_1 <= reset_rtl;
  sys_clock_1 <= sys_clock;
  vsync <= prime_0_out_vsync;
Sync: component part_1_prime_0_0
     port map (
      VGA_B(3 downto 0) => reg5_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg5_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg5_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      hsync => vga_timing_0_hsync,
      out_VGA_B(3 downto 0) => Sync_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => Sync_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => Sync_out_VGA_R(3 downto 0),
      out_hsync => prime_0_out_hsync,
      out_vsync => prime_0_out_vsync,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0),
      vsync => vga_timing_0_vsync
    );
Transformer: component part_1_optimus_0_0
     port map (
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => optimus_0_module_x(4 downto 0),
      module_y(4 downto 0) => optimus_0_module_y(4 downto 0),
      pixel_x(9 downto 0) => vga_timing_0_pixel_x(9 downto 0),
      pixel_y(9 downto 0) => vga_timing_0_pixel_y(9 downto 0),
      region(2 downto 0) => optimus_0_region(2 downto 0),
      rst_n => proc_sys_reset_0_peripheral_aresetn(0),
      ven => vga_timing_0_ven
    );
clk_wiz_0: component part_1_clk_wiz_0_0
     port map (
      clk_in1 => sys_clock_1,
      clk_out1 => clk_wiz_0_clk_out1
    );
frame_composition_0: component part_1_frame_composition_0_0
     port map (
      VGA_B(3 downto 0) => frame_composition_0_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => frame_composition_0_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => frame_composition_0_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      pixel_x(9 downto 0) => vga_timing_0_pixel_x(9 downto 0),
      pixel_y(9 downto 0) => vga_timing_0_pixel_y(9 downto 0),
      rst_n => proc_sys_reset_0_peripheral_aresetn(0),
      ven => vga_timing_0_ven
    );
proc_sys_reset_0: component part_1_proc_sys_reset_0_0
     port map (
      aux_reset_in => '1',
      bus_struct_reset(0) => NLW_proc_sys_reset_0_bus_struct_reset_UNCONNECTED(0),
      dcm_locked => '1',
      ext_reset_in => reset_rtl_1,
      interconnect_aresetn(0) => NLW_proc_sys_reset_0_interconnect_aresetn_UNCONNECTED(0),
      mb_debug_sys_rst => '0',
      mb_reset => NLW_proc_sys_reset_0_mb_reset_UNCONNECTED,
      peripheral_aresetn(0) => proc_sys_reset_0_peripheral_aresetn(0),
      peripheral_reset(0) => NLW_proc_sys_reset_0_peripheral_reset_UNCONNECTED(0),
      slowest_sync_clk => clk_wiz_0_clk_out1
    );
reg0_gen_0: component part_1_reg0_gen_0_0
     port map (
      VGA_B(3 downto 0) => frame_composition_0_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => frame_composition_0_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => frame_composition_0_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => optimus_0_module_x(4 downto 0),
      module_y(4 downto 0) => optimus_0_module_y(4 downto 0),
      n(2 downto 0) => optimus_0_region(2 downto 0),
      out_VGA_B(3 downto 0) => reg0_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg0_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg0_gen_0_out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => reg0_gen_0_out_module_x(4 downto 0),
      out_module_y(4 downto 0) => reg0_gen_0_out_module_y(4 downto 0),
      out_n(2 downto 0) => reg0_gen_0_out_n(2 downto 0),
      reserved => reg0_gen_0_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
reg1_gen_0: component part_1_reg1_gen_0_0
     port map (
      VGA_B(3 downto 0) => reg0_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg0_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg0_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => reg0_gen_0_out_module_x(4 downto 0),
      module_y(4 downto 0) => reg0_gen_0_out_module_y(4 downto 0),
      n(2 downto 0) => reg0_gen_0_out_n(2 downto 0),
      out_VGA_B(3 downto 0) => reg1_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg1_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg1_gen_0_out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => reg1_gen_0_out_module_x(4 downto 0),
      out_module_y(4 downto 0) => reg1_gen_0_out_module_y(4 downto 0),
      out_n(2 downto 0) => reg1_gen_0_out_n(2 downto 0),
      out_reserved => reg1_gen_0_out_reserved,
      reserved => reg0_gen_0_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
reg2_gen_0: component part_1_reg2_gen_0_0
     port map (
      VGA_B(3 downto 0) => reg1_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg1_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg1_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => reg1_gen_0_out_module_x(4 downto 0),
      module_y(4 downto 0) => reg1_gen_0_out_module_y(4 downto 0),
      n(2 downto 0) => reg1_gen_0_out_n(2 downto 0),
      out_VGA_B(3 downto 0) => reg2_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg2_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg2_gen_0_out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => reg2_gen_0_out_module_x(4 downto 0),
      out_module_y(4 downto 0) => reg2_gen_0_out_module_y(4 downto 0),
      out_n(2 downto 0) => reg2_gen_0_out_n(2 downto 0),
      out_reserved => reg2_gen_0_out_reserved,
      reserved => reg1_gen_0_out_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
reg3_gen_0: component part_1_reg3_gen_0_0
     port map (
      VGA_B(3 downto 0) => reg2_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg2_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg2_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => reg2_gen_0_out_module_x(4 downto 0),
      module_y(4 downto 0) => reg2_gen_0_out_module_y(4 downto 0),
      n(2 downto 0) => reg2_gen_0_out_n(2 downto 0),
      out_VGA_B(3 downto 0) => reg3_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg3_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg3_gen_0_out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => reg3_gen_0_out_module_x(4 downto 0),
      out_module_y(4 downto 0) => reg3_gen_0_out_module_y(4 downto 0),
      out_n(2 downto 0) => reg3_gen_0_out_n(2 downto 0),
      out_reserved => reg3_gen_0_out_reserved,
      reserved => reg2_gen_0_out_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
reg4_gen_0: component part_1_reg4_gen_0_0
     port map (
      VGA_B(3 downto 0) => reg3_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg3_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg3_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => reg3_gen_0_out_module_x(4 downto 0),
      module_y(4 downto 0) => reg3_gen_0_out_module_y(4 downto 0),
      n(2 downto 0) => reg3_gen_0_out_n(2 downto 0),
      out_VGA_B(3 downto 0) => reg4_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg4_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg4_gen_0_out_VGA_R(3 downto 0),
      out_module_x(4 downto 0) => reg4_gen_0_out_module_x(4 downto 0),
      out_module_y(4 downto 0) => reg4_gen_0_out_module_y(4 downto 0),
      out_n(2 downto 0) => reg4_gen_0_out_n(2 downto 0),
      out_reserved => reg4_gen_0_out_reserved,
      reserved => reg3_gen_0_out_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
reg5_gen_0: component part_1_reg5_gen_0_0
     port map (
      VGA_B(3 downto 0) => reg4_gen_0_out_VGA_B(3 downto 0),
      VGA_G(3 downto 0) => reg4_gen_0_out_VGA_G(3 downto 0),
      VGA_R(3 downto 0) => reg4_gen_0_out_VGA_R(3 downto 0),
      clk => clk_wiz_0_clk_out1,
      module_x(4 downto 0) => reg4_gen_0_out_module_x(4 downto 0),
      module_y(4 downto 0) => reg4_gen_0_out_module_y(4 downto 0),
      n(2 downto 0) => reg4_gen_0_out_n(2 downto 0),
      out_VGA_B(3 downto 0) => reg5_gen_0_out_VGA_B(3 downto 0),
      out_VGA_G(3 downto 0) => reg5_gen_0_out_VGA_G(3 downto 0),
      out_VGA_R(3 downto 0) => reg5_gen_0_out_VGA_R(3 downto 0),
      reserved => reg4_gen_0_out_reserved,
      rst_n => proc_sys_reset_0_peripheral_aresetn(0)
    );
vga_timing_0: component part_1_vga_timing_0_0
     port map (
      clk => clk_wiz_0_clk_out1,
      hsync => vga_timing_0_hsync,
      pixel_x(9 downto 0) => vga_timing_0_pixel_x(9 downto 0),
      pixel_y(9 downto 0) => vga_timing_0_pixel_y(9 downto 0),
      rst_n => proc_sys_reset_0_peripheral_aresetn(0),
      ven => vga_timing_0_ven,
      vsync => vga_timing_0_vsync
    );
end STRUCTURE;
