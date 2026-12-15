// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec 15 16:31:55 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode synth_stub -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_reg4_gen_0_0_stub.v
// Design      : part_1_reg4_gen_0_0
// Purpose     : Stub declaration of top-level module interface
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------

// This empty module with port declaration file causes synthesis tools to infer a black box for IP.
// The synthesis directives are for Synopsys Synplify support to prevent IO buffer insertion.
// Please paste the declaration into a Verilog source file or add the file as an additional source.
(* x_core_info = "reg4_gen,Vivado 2020.2" *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix(clk, rst_n, module_x, module_y, n, VGA_R, VGA_G, VGA_B, 
  reserved, mask_id, out_module_x, out_module_y, out_n, out_VGA_R, out_VGA_G, out_VGA_B, 
  out_reserved)
/* synthesis syn_black_box black_box_pad_pin="clk,rst_n,module_x[4:0],module_y[4:0],n[2:0],VGA_R[3:0],VGA_G[3:0],VGA_B[3:0],reserved,mask_id[2:0],out_module_x[4:0],out_module_y[4:0],out_n[2:0],out_VGA_R[3:0],out_VGA_G[3:0],out_VGA_B[3:0],out_reserved" */;
  input clk;
  input rst_n;
  input [4:0]module_x;
  input [4:0]module_y;
  input [2:0]n;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [3:0]VGA_B;
  input reserved;
  input [2:0]mask_id;
  output [4:0]out_module_x;
  output [4:0]out_module_y;
  output [2:0]out_n;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  output out_reserved;
endmodule
