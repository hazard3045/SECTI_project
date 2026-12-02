// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec  1 16:14:10 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_vga_timing_0_0_stub.v
// Design      : part_1_vga_timing_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "vga_timing,Vivado 2020.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clk, rst_n, hsync, vsync, pixel_x, pixel_y, ven)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,hsync,vsync,pixel_x[9:0],pixel_y[9:0],ven" */;
  input clk;
  input rst_n;
  output hsync;
  output vsync;
  output [9:0]pixel_x;
  output [9:0]pixel_y;
  output ven;
endmodule
