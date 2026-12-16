// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Wed Dec 16 09:31:43 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_reg4_gen_0_0_sim_netlist.v
// Design      : part_1_reg4_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "part_1_reg4_gen_0_0,reg4_gen,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "reg4_gen,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    module_x,
    module_y,
    n,
    VGA_R,
    VGA_G,
    VGA_B,
    reserved,
    mask_id,
    out_module_x,
    out_module_y,
    out_n,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    out_reserved);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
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

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire [2:0]mask_id;
  wire [4:0]module_x;
  wire [4:0]module_y;
  wire [2:0]n;
  wire [3:0]out_VGA_B;
  wire [3:0]out_VGA_G;
  wire [3:0]out_VGA_R;
  wire [4:0]out_module_x;
  wire [4:0]out_module_y;
  wire [2:0]out_n;
  wire out_reserved;
  wire reserved;
  wire rst_n;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg4_gen U0
       (.VGA_B(VGA_B),
        .VGA_G(VGA_G),
        .VGA_R(VGA_R),
        .clk(clk),
        .mask_id(mask_id),
        .module_x(module_x),
        .module_y(module_y),
        .n(n),
        .out_VGA_B(out_VGA_B),
        .out_VGA_G(out_VGA_G),
        .out_VGA_R(out_VGA_R),
        .out_module_x(out_module_x),
        .out_module_y(out_module_y),
        .out_n(out_n),
        .out_reserved(out_reserved),
        .reserved(reserved),
        .rst_n(rst_n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg4_gen
   (out_module_x,
    out_module_y,
    out_n,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    out_reserved,
    module_x,
    module_y,
    clk,
    n,
    rst_n,
    reserved,
    VGA_B,
    VGA_G,
    VGA_R,
    mask_id);
  output [4:0]out_module_x;
  output [4:0]out_module_y;
  output [2:0]out_n;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  output out_reserved;
  input [4:0]module_x;
  input [4:0]module_y;
  input clk;
  input [2:0]n;
  input rst_n;
  input reserved;
  input [3:0]VGA_B;
  input [3:0]VGA_G;
  input [3:0]VGA_R;
  input [2:0]mask_id;

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire [2:0]mask_id;
  wire [4:0]module_x;
  wire [4:0]module_y;
  wire [2:0]n;
  wire [3:0]out_VGA_B;
  wire \out_VGA_B[0]_i_1_n_0 ;
  wire \out_VGA_B[1]_i_1_n_0 ;
  wire \out_VGA_B[2]_i_1_n_0 ;
  wire \out_VGA_B[3]_i_1_n_0 ;
  wire [3:0]out_VGA_G;
  wire \out_VGA_G[0]_i_1_n_0 ;
  wire \out_VGA_G[1]_i_1_n_0 ;
  wire \out_VGA_G[2]_i_1_n_0 ;
  wire \out_VGA_G[3]_i_1_n_0 ;
  wire [3:0]out_VGA_R;
  wire [2:1]out_VGA_R2;
  wire out_VGA_R20;
  wire [9:0]out_VGA_R4;
  wire out_VGA_R4__0_carry__0_i_1_n_0;
  wire out_VGA_R4__0_carry__0_i_2_n_0;
  wire out_VGA_R4__0_carry__0_i_3_n_0;
  wire out_VGA_R4__0_carry__0_i_4_n_0;
  wire out_VGA_R4__0_carry__0_i_5_n_0;
  wire out_VGA_R4__0_carry__0_i_6_n_0;
  wire out_VGA_R4__0_carry__0_i_7_n_0;
  wire out_VGA_R4__0_carry__0_n_0;
  wire out_VGA_R4__0_carry__0_n_2;
  wire out_VGA_R4__0_carry__0_n_3;
  wire out_VGA_R4__0_carry__0_n_5;
  wire out_VGA_R4__0_carry__0_n_6;
  wire out_VGA_R4__0_carry__0_n_7;
  wire out_VGA_R4__0_carry_i_1_n_0;
  wire out_VGA_R4__0_carry_i_2_n_0;
  wire out_VGA_R4__0_carry_i_3_n_0;
  wire out_VGA_R4__0_carry_i_4_n_0;
  wire out_VGA_R4__0_carry_i_5_n_0;
  wire out_VGA_R4__0_carry_i_6_n_0;
  wire out_VGA_R4__0_carry_i_7_n_0;
  wire out_VGA_R4__0_carry_i_8_n_0;
  wire out_VGA_R4__0_carry_n_0;
  wire out_VGA_R4__0_carry_n_1;
  wire out_VGA_R4__0_carry_n_2;
  wire out_VGA_R4__0_carry_n_3;
  wire out_VGA_R4__0_carry_n_4;
  wire out_VGA_R4__0_carry_n_5;
  wire out_VGA_R4__21_carry__0_i_1_n_0;
  wire out_VGA_R4__21_carry__0_i_2_n_0;
  wire out_VGA_R4__21_carry__0_i_3_n_0;
  wire out_VGA_R4__21_carry__0_i_4_n_0;
  wire out_VGA_R4__21_carry__0_i_5_n_0;
  wire out_VGA_R4__21_carry__0_i_6_n_0;
  wire out_VGA_R4__21_carry__0_n_2;
  wire out_VGA_R4__21_carry__0_n_3;
  wire out_VGA_R4__21_carry_i_1_n_0;
  wire out_VGA_R4__21_carry_i_2_n_0;
  wire out_VGA_R4__21_carry_i_3_n_0;
  wire out_VGA_R4__21_carry_i_4_n_0;
  wire out_VGA_R4__21_carry_i_5_n_0;
  wire out_VGA_R4__21_carry_i_6_n_0;
  wire out_VGA_R4__21_carry_n_0;
  wire out_VGA_R4__21_carry_n_1;
  wire out_VGA_R4__21_carry_n_2;
  wire out_VGA_R4__21_carry_n_3;
  wire \out_VGA_R[0]_i_1_n_0 ;
  wire \out_VGA_R[1]_i_1_n_0 ;
  wire \out_VGA_R[2]_i_1_n_0 ;
  wire \out_VGA_R[3]_i_10_n_0 ;
  wire \out_VGA_R[3]_i_11_n_0 ;
  wire \out_VGA_R[3]_i_15_n_0 ;
  wire \out_VGA_R[3]_i_16_n_0 ;
  wire \out_VGA_R[3]_i_17_n_0 ;
  wire \out_VGA_R[3]_i_18_n_0 ;
  wire \out_VGA_R[3]_i_19_n_0 ;
  wire \out_VGA_R[3]_i_1_n_0 ;
  wire \out_VGA_R[3]_i_20_n_0 ;
  wire \out_VGA_R[3]_i_21_n_0 ;
  wire \out_VGA_R[3]_i_22_n_0 ;
  wire \out_VGA_R[3]_i_23_n_0 ;
  wire \out_VGA_R[3]_i_24_n_0 ;
  wire \out_VGA_R[3]_i_2_n_0 ;
  wire \out_VGA_R[3]_i_3_n_0 ;
  wire \out_VGA_R[3]_i_4_n_0 ;
  wire \out_VGA_R[3]_i_5_n_0 ;
  wire \out_VGA_R[3]_i_6_n_0 ;
  wire \out_VGA_R[3]_i_7_n_0 ;
  wire \out_VGA_R[3]_i_9_n_0 ;
  wire [4:0]out_module_x;
  wire \out_module_x[4]_i_1_n_0 ;
  wire [4:0]out_module_y;
  wire [2:0]out_n;
  wire \out_n[0]_i_1_n_0 ;
  wire \out_n[1]_i_1_n_0 ;
  wire \out_n[2]_i_1_n_0 ;
  wire out_reserved;
  wire [0:0]p_0_in;
  wire reserved;
  wire rst_n;
  wire [2:2]NLW_out_VGA_R4__0_carry__0_CO_UNCONNECTED;
  wire [3:3]NLW_out_VGA_R4__0_carry__0_O_UNCONNECTED;
  wire [2:2]NLW_out_VGA_R4__21_carry__0_CO_UNCONNECTED;
  wire [3:3]NLW_out_VGA_R4__21_carry__0_O_UNCONNECTED;

  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_B[0]_i_1 
       (.I0(VGA_B[0]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_B[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_B[1]_i_1 
       (.I0(VGA_B[1]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_B[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_B[2]_i_1 
       (.I0(VGA_B[2]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_B[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_B[3]_i_1 
       (.I0(VGA_B[3]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_B[3]_i_1_n_0 ));
  FDRE \out_VGA_B_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[0]_i_1_n_0 ),
        .Q(out_VGA_B[0]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_B_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[1]_i_1_n_0 ),
        .Q(out_VGA_B[1]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_B_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[2]_i_1_n_0 ),
        .Q(out_VGA_B[2]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_B_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[3]_i_1_n_0 ),
        .Q(out_VGA_B[3]),
        .R(\out_module_x[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_G[0]_i_1 
       (.I0(VGA_G[0]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_G[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_G[1]_i_1 
       (.I0(VGA_G[1]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_G[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_G[2]_i_1 
       (.I0(VGA_G[2]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_G[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_G[3]_i_1 
       (.I0(VGA_G[3]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_G[3]_i_1_n_0 ));
  FDRE \out_VGA_G_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[0]_i_1_n_0 ),
        .Q(out_VGA_G[0]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_G_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[1]_i_1_n_0 ),
        .Q(out_VGA_G[1]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_G_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[2]_i_1_n_0 ),
        .Q(out_VGA_G[2]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_G_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[3]_i_1_n_0 ),
        .Q(out_VGA_G[3]),
        .R(\out_module_x[4]_i_1_n_0 ));
  CARRY4 out_VGA_R4__0_carry
       (.CI(1'b0),
        .CO({out_VGA_R4__0_carry_n_0,out_VGA_R4__0_carry_n_1,out_VGA_R4__0_carry_n_2,out_VGA_R4__0_carry_n_3}),
        .CYINIT(1'b0),
        .DI({out_VGA_R4__0_carry_i_1_n_0,out_VGA_R4__0_carry_i_2_n_0,out_VGA_R4__0_carry_i_3_n_0,1'b0}),
        .O({out_VGA_R4__0_carry_n_4,out_VGA_R4__0_carry_n_5,out_VGA_R4[1:0]}),
        .S({out_VGA_R4__0_carry_i_4_n_0,out_VGA_R4__0_carry_i_5_n_0,out_VGA_R4__0_carry_i_6_n_0,out_VGA_R4__0_carry_i_7_n_0}));
  CARRY4 out_VGA_R4__0_carry__0
       (.CI(out_VGA_R4__0_carry_n_0),
        .CO({out_VGA_R4__0_carry__0_n_0,NLW_out_VGA_R4__0_carry__0_CO_UNCONNECTED[2],out_VGA_R4__0_carry__0_n_2,out_VGA_R4__0_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,out_VGA_R4__0_carry__0_i_1_n_0,out_VGA_R4__0_carry__0_i_2_n_0,out_VGA_R4__0_carry__0_i_3_n_0}),
        .O({NLW_out_VGA_R4__0_carry__0_O_UNCONNECTED[3],out_VGA_R4__0_carry__0_n_5,out_VGA_R4__0_carry__0_n_6,out_VGA_R4__0_carry__0_n_7}),
        .S({1'b1,out_VGA_R4__0_carry__0_i_4_n_0,out_VGA_R4__0_carry__0_i_5_n_0,out_VGA_R4__0_carry__0_i_6_n_0}));
  LUT4 #(
    .INIT(16'h8000)) 
    out_VGA_R4__0_carry__0_i_1
       (.I0(module_y[2]),
        .I1(module_x[4]),
        .I2(module_y[1]),
        .I3(module_x[3]),
        .O(out_VGA_R4__0_carry__0_i_1_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    out_VGA_R4__0_carry__0_i_2
       (.I0(module_y[1]),
        .I1(module_x[3]),
        .I2(module_x[2]),
        .I3(module_y[2]),
        .I4(module_x[4]),
        .I5(module_y[0]),
        .O(out_VGA_R4__0_carry__0_i_2_n_0));
  LUT6 #(
    .INIT(64'hF888800080008000)) 
    out_VGA_R4__0_carry__0_i_3
       (.I0(module_x[2]),
        .I1(module_y[1]),
        .I2(module_y[2]),
        .I3(module_x[1]),
        .I4(module_x[3]),
        .I5(module_y[0]),
        .O(out_VGA_R4__0_carry__0_i_3_n_0));
  LUT4 #(
    .INIT(16'h7000)) 
    out_VGA_R4__0_carry__0_i_4
       (.I0(module_x[3]),
        .I1(module_y[1]),
        .I2(module_y[2]),
        .I3(module_x[4]),
        .O(out_VGA_R4__0_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'hE37F50007080F000)) 
    out_VGA_R4__0_carry__0_i_5
       (.I0(module_y[0]),
        .I1(module_x[2]),
        .I2(module_x[4]),
        .I3(module_y[1]),
        .I4(module_y[2]),
        .I5(module_x[3]),
        .O(out_VGA_R4__0_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h956A6A956A956A95)) 
    out_VGA_R4__0_carry__0_i_6
       (.I0(out_VGA_R4__0_carry__0_i_3_n_0),
        .I1(module_y[1]),
        .I2(module_x[3]),
        .I3(out_VGA_R4__0_carry__0_i_7_n_0),
        .I4(module_x[4]),
        .I5(module_y[0]),
        .O(out_VGA_R4__0_carry__0_i_6_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h7)) 
    out_VGA_R4__0_carry__0_i_7
       (.I0(module_x[2]),
        .I1(module_y[2]),
        .O(out_VGA_R4__0_carry__0_i_7_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    out_VGA_R4__0_carry_i_1
       (.I0(module_y[0]),
        .I1(module_x[3]),
        .I2(module_y[2]),
        .I3(module_x[1]),
        .I4(module_x[2]),
        .I5(module_y[1]),
        .O(out_VGA_R4__0_carry_i_1_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    out_VGA_R4__0_carry_i_2
       (.I0(module_y[1]),
        .I1(module_x[1]),
        .I2(module_y[2]),
        .I3(module_x[0]),
        .O(out_VGA_R4__0_carry_i_2_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    out_VGA_R4__0_carry_i_3
       (.I0(module_x[1]),
        .I1(module_y[0]),
        .O(out_VGA_R4__0_carry_i_3_n_0));
  LUT6 #(
    .INIT(64'h6A6A6A95C03FC03F)) 
    out_VGA_R4__0_carry_i_4
       (.I0(module_x[2]),
        .I1(module_x[3]),
        .I2(module_y[0]),
        .I3(out_VGA_R4__0_carry_i_8_n_0),
        .I4(module_x[0]),
        .I5(module_y[1]),
        .O(out_VGA_R4__0_carry_i_4_n_0));
  LUT6 #(
    .INIT(64'h8777788878887888)) 
    out_VGA_R4__0_carry_i_5
       (.I0(module_x[0]),
        .I1(module_y[2]),
        .I2(module_x[1]),
        .I3(module_y[1]),
        .I4(module_y[0]),
        .I5(module_x[2]),
        .O(out_VGA_R4__0_carry_i_5_n_0));
  LUT4 #(
    .INIT(16'h7888)) 
    out_VGA_R4__0_carry_i_6
       (.I0(module_y[0]),
        .I1(module_x[1]),
        .I2(module_y[1]),
        .I3(module_x[0]),
        .O(out_VGA_R4__0_carry_i_6_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    out_VGA_R4__0_carry_i_7
       (.I0(module_x[0]),
        .I1(module_y[0]),
        .O(out_VGA_R4__0_carry_i_7_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h7)) 
    out_VGA_R4__0_carry_i_8
       (.I0(module_y[2]),
        .I1(module_x[1]),
        .O(out_VGA_R4__0_carry_i_8_n_0));
  CARRY4 out_VGA_R4__21_carry
       (.CI(1'b0),
        .CO({out_VGA_R4__21_carry_n_0,out_VGA_R4__21_carry_n_1,out_VGA_R4__21_carry_n_2,out_VGA_R4__21_carry_n_3}),
        .CYINIT(1'b0),
        .DI({out_VGA_R4__21_carry_i_1_n_0,out_VGA_R4__21_carry_i_2_n_0,out_VGA_R4__0_carry_n_4,1'b0}),
        .O(out_VGA_R4[5:2]),
        .S({out_VGA_R4__21_carry_i_3_n_0,out_VGA_R4__21_carry_i_4_n_0,out_VGA_R4__21_carry_i_5_n_0,out_VGA_R4__0_carry_n_5}));
  CARRY4 out_VGA_R4__21_carry__0
       (.CI(out_VGA_R4__21_carry_n_0),
        .CO({out_VGA_R4[9],NLW_out_VGA_R4__21_carry__0_CO_UNCONNECTED[2],out_VGA_R4__21_carry__0_n_2,out_VGA_R4__21_carry__0_n_3}),
        .CYINIT(1'b0),
        .DI({1'b0,out_VGA_R4__21_carry__0_i_1_n_0,out_VGA_R4__21_carry__0_i_2_n_0,out_VGA_R4__21_carry__0_i_3_n_0}),
        .O({NLW_out_VGA_R4__21_carry__0_O_UNCONNECTED[3],out_VGA_R4[8:6]}),
        .S({1'b1,out_VGA_R4__21_carry__0_i_4_n_0,out_VGA_R4__21_carry__0_i_5_n_0,out_VGA_R4__21_carry__0_i_6_n_0}));
  LUT2 #(
    .INIT(4'h8)) 
    out_VGA_R4__21_carry__0_i_1
       (.I0(module_y[4]),
        .I1(module_x[4]),
        .O(out_VGA_R4__21_carry__0_i_1_n_0));
  LUT5 #(
    .INIT(32'hEA808080)) 
    out_VGA_R4__21_carry__0_i_2
       (.I0(out_VGA_R4__0_carry__0_n_5),
        .I1(module_x[3]),
        .I2(module_y[3]),
        .I3(module_y[4]),
        .I4(module_x[2]),
        .O(out_VGA_R4__21_carry__0_i_2_n_0));
  LUT5 #(
    .INIT(32'hE888A000)) 
    out_VGA_R4__21_carry__0_i_3
       (.I0(out_VGA_R4__0_carry__0_n_6),
        .I1(module_y[4]),
        .I2(module_x[2]),
        .I3(module_y[3]),
        .I4(module_x[1]),
        .O(out_VGA_R4__21_carry__0_i_3_n_0));
  LUT5 #(
    .INIT(32'h17C0A000)) 
    out_VGA_R4__21_carry__0_i_4
       (.I0(module_y[3]),
        .I1(module_x[3]),
        .I2(out_VGA_R4__0_carry__0_n_0),
        .I3(module_x[4]),
        .I4(module_y[4]),
        .O(out_VGA_R4__21_carry__0_i_4_n_0));
  LUT6 #(
    .INIT(64'h6A959595956A6A6A)) 
    out_VGA_R4__21_carry__0_i_5
       (.I0(out_VGA_R4__21_carry__0_i_2_n_0),
        .I1(module_y[4]),
        .I2(module_x[3]),
        .I3(module_y[3]),
        .I4(module_x[4]),
        .I5(out_VGA_R4__0_carry__0_n_0),
        .O(out_VGA_R4__21_carry__0_i_5_n_0));
  LUT6 #(
    .INIT(64'h6A959595956A6A6A)) 
    out_VGA_R4__21_carry__0_i_6
       (.I0(out_VGA_R4__21_carry__0_i_3_n_0),
        .I1(module_y[4]),
        .I2(module_x[2]),
        .I3(module_y[3]),
        .I4(module_x[3]),
        .I5(out_VGA_R4__0_carry__0_n_5),
        .O(out_VGA_R4__21_carry__0_i_6_n_0));
  LUT5 #(
    .INIT(32'h87787878)) 
    out_VGA_R4__21_carry_i_1
       (.I0(module_x[2]),
        .I1(module_y[3]),
        .I2(out_VGA_R4__0_carry__0_n_6),
        .I3(module_y[4]),
        .I4(module_x[1]),
        .O(out_VGA_R4__21_carry_i_1_n_0));
  LUT3 #(
    .INIT(8'h78)) 
    out_VGA_R4__21_carry_i_2
       (.I0(module_x[0]),
        .I1(module_y[4]),
        .I2(out_VGA_R4__0_carry__0_n_7),
        .O(out_VGA_R4__21_carry_i_2_n_0));
  LUT6 #(
    .INIT(64'h693C963C963C963C)) 
    out_VGA_R4__21_carry_i_3
       (.I0(module_x[1]),
        .I1(out_VGA_R4__0_carry__0_n_6),
        .I2(out_VGA_R4__21_carry_i_6_n_0),
        .I3(module_y[4]),
        .I4(module_x[0]),
        .I5(out_VGA_R4__0_carry__0_n_7),
        .O(out_VGA_R4__21_carry_i_3_n_0));
  LUT5 #(
    .INIT(32'h956A6A6A)) 
    out_VGA_R4__21_carry_i_4
       (.I0(out_VGA_R4__0_carry__0_n_7),
        .I1(module_y[4]),
        .I2(module_x[0]),
        .I3(module_y[3]),
        .I4(module_x[1]),
        .O(out_VGA_R4__21_carry_i_4_n_0));
  LUT3 #(
    .INIT(8'h6A)) 
    out_VGA_R4__21_carry_i_5
       (.I0(out_VGA_R4__0_carry_n_4),
        .I1(module_y[3]),
        .I2(module_x[0]),
        .O(out_VGA_R4__21_carry_i_5_n_0));
  LUT2 #(
    .INIT(4'h8)) 
    out_VGA_R4__21_carry_i_6
       (.I0(module_y[3]),
        .I1(module_x[2]),
        .O(out_VGA_R4__21_carry_i_6_n_0));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_R[0]_i_1 
       (.I0(VGA_R[0]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_R[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_R[1]_i_1 
       (.I0(VGA_R[1]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_R[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_R[2]_i_1 
       (.I0(VGA_R[2]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_R[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hBBBBBBBBBBBBBBB8)) 
    \out_VGA_R[3]_i_1 
       (.I0(VGA_R[3]),
        .I1(\out_VGA_R[3]_i_2_n_0 ),
        .I2(\out_VGA_R[3]_i_3_n_0 ),
        .I3(\out_VGA_R[3]_i_4_n_0 ),
        .I4(\out_VGA_R[3]_i_5_n_0 ),
        .I5(\out_VGA_R[3]_i_6_n_0 ),
        .O(\out_VGA_R[3]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h932CFFFF932C0000)) 
    \out_VGA_R[3]_i_10 
       (.I0(\out_VGA_R[3]_i_19_n_0 ),
        .I1(\out_VGA_R[3]_i_20_n_0 ),
        .I2(out_VGA_R4[0]),
        .I3(out_VGA_R4[1]),
        .I4(mask_id[0]),
        .I5(\out_VGA_R[3]_i_21_n_0 ),
        .O(\out_VGA_R[3]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h40)) 
    \out_VGA_R[3]_i_11 
       (.I0(mask_id[2]),
        .I1(mask_id[1]),
        .I2(mask_id[0]),
        .O(\out_VGA_R[3]_i_11_n_0 ));
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_R[3]_i_12 
       (.I0(module_x[0]),
        .I1(module_y[0]),
        .O(out_VGA_R20));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h9666)) 
    \out_VGA_R[3]_i_13 
       (.I0(module_y[1]),
        .I1(module_x[1]),
        .I2(module_x[0]),
        .I3(module_y[0]),
        .O(out_VGA_R2[1]));
  LUT6 #(
    .INIT(64'hEA80157F157FEA80)) 
    \out_VGA_R[3]_i_14 
       (.I0(module_x[1]),
        .I1(module_x[0]),
        .I2(module_y[0]),
        .I3(module_y[1]),
        .I4(module_y[2]),
        .I5(module_x[2]),
        .O(out_VGA_R2[2]));
  LUT6 #(
    .INIT(64'h6A9696A996A9A96A)) 
    \out_VGA_R[3]_i_15 
       (.I0(out_VGA_R2[2]),
        .I1(module_x[4]),
        .I2(module_y[4]),
        .I3(module_x[3]),
        .I4(module_y[3]),
        .I5(\out_VGA_R[3]_i_22_n_0 ),
        .O(\out_VGA_R[3]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'h97E9E97E16818168)) 
    \out_VGA_R[3]_i_16 
       (.I0(\out_VGA_R[3]_i_22_n_0 ),
        .I1(module_y[3]),
        .I2(module_x[3]),
        .I3(module_y[4]),
        .I4(module_x[4]),
        .I5(out_VGA_R2[2]),
        .O(\out_VGA_R[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT4 #(
    .INIT(16'hCE8C)) 
    \out_VGA_R[3]_i_17 
       (.I0(\out_VGA_R[3]_i_23_n_0 ),
        .I1(\out_VGA_R[3]_i_24_n_0 ),
        .I2(out_VGA_R4[4]),
        .I3(out_VGA_R4[3]),
        .O(\out_VGA_R[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'h96)) 
    \out_VGA_R[3]_i_18 
       (.I0(out_VGA_R4[4]),
        .I1(out_VGA_R4[3]),
        .I2(\out_VGA_R[3]_i_23_n_0 ),
        .O(\out_VGA_R[3]_i_18_n_0 ));
  LUT6 #(
    .INIT(64'h9A69699AA66969A6)) 
    \out_VGA_R[3]_i_19 
       (.I0(out_VGA_R4[1]),
        .I1(out_VGA_R4[2]),
        .I2(out_VGA_R4[3]),
        .I3(out_VGA_R4[4]),
        .I4(\out_VGA_R[3]_i_23_n_0 ),
        .I5(\out_VGA_R[3]_i_24_n_0 ),
        .O(\out_VGA_R[3]_i_19_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \out_VGA_R[3]_i_2 
       (.I0(reserved),
        .I1(n[1]),
        .I2(n[2]),
        .O(\out_VGA_R[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hCE73B5DE8452318C)) 
    \out_VGA_R[3]_i_20 
       (.I0(\out_VGA_R[3]_i_23_n_0 ),
        .I1(\out_VGA_R[3]_i_24_n_0 ),
        .I2(out_VGA_R4[4]),
        .I3(out_VGA_R4[3]),
        .I4(out_VGA_R4[2]),
        .I5(out_VGA_R4[1]),
        .O(\out_VGA_R[3]_i_20_n_0 ));
  LUT6 #(
    .INIT(64'hC71C71C738E38E38)) 
    \out_VGA_R[3]_i_21 
       (.I0(module_x[0]),
        .I1(module_x[1]),
        .I2(module_x[2]),
        .I3(module_x[3]),
        .I4(module_x[4]),
        .I5(module_y[1]),
        .O(\out_VGA_R[3]_i_21_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFEA80EA800000)) 
    \out_VGA_R[3]_i_22 
       (.I0(module_y[1]),
        .I1(module_y[0]),
        .I2(module_x[0]),
        .I3(module_x[1]),
        .I4(module_y[2]),
        .I5(module_x[2]),
        .O(\out_VGA_R[3]_i_22_n_0 ));
  LUT6 #(
    .INIT(64'hB6DB6DB624924924)) 
    \out_VGA_R[3]_i_23 
       (.I0(out_VGA_R4[7]),
        .I1(out_VGA_R4[8]),
        .I2(out_VGA_R4[9]),
        .I3(out_VGA_R4[6]),
        .I4(out_VGA_R4[5]),
        .I5(out_VGA_R4[4]),
        .O(\out_VGA_R[3]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h69A69A69A69A69A6)) 
    \out_VGA_R[3]_i_24 
       (.I0(out_VGA_R4[4]),
        .I1(out_VGA_R4[5]),
        .I2(out_VGA_R4[6]),
        .I3(out_VGA_R4[7]),
        .I4(out_VGA_R4[8]),
        .I5(out_VGA_R4[9]),
        .O(\out_VGA_R[3]_i_24_n_0 ));
  LUT6 #(
    .INIT(64'h8C48C48C48C48C48)) 
    \out_VGA_R[3]_i_3 
       (.I0(module_x[0]),
        .I1(\out_VGA_R[3]_i_7_n_0 ),
        .I2(module_x[1]),
        .I3(module_x[4]),
        .I4(module_x[3]),
        .I5(module_x[2]),
        .O(\out_VGA_R[3]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h9F680C0C00000606)) 
    \out_VGA_R[3]_i_4 
       (.I0(module_x[0]),
        .I1(module_y[0]),
        .I2(mask_id[1]),
        .I3(p_0_in),
        .I4(mask_id[2]),
        .I5(mask_id[0]),
        .O(\out_VGA_R[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h09090000FF000000)) 
    \out_VGA_R[3]_i_5 
       (.I0(\out_VGA_R[3]_i_9_n_0 ),
        .I1(p_0_in),
        .I2(mask_id[0]),
        .I3(\out_VGA_R[3]_i_10_n_0 ),
        .I4(mask_id[2]),
        .I5(mask_id[1]),
        .O(\out_VGA_R[3]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hA282288A8AA2AA28)) 
    \out_VGA_R[3]_i_6 
       (.I0(\out_VGA_R[3]_i_11_n_0 ),
        .I1(out_VGA_R20),
        .I2(out_VGA_R2[1]),
        .I3(out_VGA_R2[2]),
        .I4(\out_VGA_R[3]_i_15_n_0 ),
        .I5(\out_VGA_R[3]_i_16_n_0 ),
        .O(\out_VGA_R[3]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h04)) 
    \out_VGA_R[3]_i_7 
       (.I0(mask_id[2]),
        .I1(mask_id[1]),
        .I2(mask_id[0]),
        .O(\out_VGA_R[3]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h4A1291A425894852)) 
    \out_VGA_R[3]_i_8 
       (.I0(out_VGA_R4[0]),
        .I1(\out_VGA_R[3]_i_17_n_0 ),
        .I2(\out_VGA_R[3]_i_18_n_0 ),
        .I3(out_VGA_R4[3]),
        .I4(out_VGA_R4[2]),
        .I5(out_VGA_R4[1]),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \out_VGA_R[3]_i_9 
       (.I0(module_y[0]),
        .I1(module_x[0]),
        .O(\out_VGA_R[3]_i_9_n_0 ));
  FDRE \out_VGA_R_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[0]_i_1_n_0 ),
        .Q(out_VGA_R[0]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_R_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[1]_i_1_n_0 ),
        .Q(out_VGA_R[1]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_R_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[2]_i_1_n_0 ),
        .Q(out_VGA_R[2]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_VGA_R_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[3]_i_1_n_0 ),
        .Q(out_VGA_R[3]),
        .R(\out_module_x[4]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \out_module_x[4]_i_1 
       (.I0(rst_n),
        .O(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_x_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(module_x[0]),
        .Q(out_module_x[0]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_x_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(module_x[1]),
        .Q(out_module_x[1]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_x_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(module_x[2]),
        .Q(out_module_x[2]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_x_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(module_x[3]),
        .Q(out_module_x[3]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_x_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(module_x[4]),
        .Q(out_module_x[4]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_y_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y[0]),
        .Q(out_module_y[0]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_y_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y[1]),
        .Q(out_module_y[1]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_y_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y[2]),
        .Q(out_module_y[2]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_y_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y[3]),
        .Q(out_module_y[3]),
        .R(\out_module_x[4]_i_1_n_0 ));
  FDRE \out_module_y_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y[4]),
        .Q(out_module_y[4]),
        .R(\out_module_x[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \out_n[0]_i_1 
       (.I0(n[0]),
        .I1(rst_n),
        .I2(out_n[0]),
        .O(\out_n[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \out_n[1]_i_1 
       (.I0(n[1]),
        .I1(rst_n),
        .I2(out_n[1]),
        .O(\out_n[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT3 #(
    .INIT(8'hB8)) 
    \out_n[2]_i_1 
       (.I0(n[2]),
        .I1(rst_n),
        .I2(out_n[2]),
        .O(\out_n[2]_i_1_n_0 ));
  FDRE \out_n_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_n[0]_i_1_n_0 ),
        .Q(out_n[0]),
        .R(1'b0));
  FDRE \out_n_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_n[1]_i_1_n_0 ),
        .Q(out_n[1]),
        .R(1'b0));
  FDRE \out_n_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_n[2]_i_1_n_0 ),
        .Q(out_n[2]),
        .R(1'b0));
  FDRE out_reserved_reg
       (.C(clk),
        .CE(1'b1),
        .D(reserved),
        .Q(out_reserved),
        .R(\out_module_x[4]_i_1_n_0 ));
endmodule
`ifndef GLBL
`define GLBL
`timescale  1 ps / 1 ps

module glbl ();

    parameter ROC_WIDTH = 100000;
    parameter TOC_WIDTH = 0;
    parameter GRES_WIDTH = 10000;
    parameter GRES_START = 10000;

//--------   STARTUP Globals --------------
    wire GSR;
    wire GTS;
    wire GWE;
    wire PRLD;
    wire GRESTORE;
    tri1 p_up_tmp;
    tri (weak1, strong0) PLL_LOCKG = p_up_tmp;

    wire PROGB_GLBL;
    wire CCLKO_GLBL;
    wire FCSBO_GLBL;
    wire [3:0] DO_GLBL;
    wire [3:0] DI_GLBL;
   
    reg GSR_int;
    reg GTS_int;
    reg PRLD_int;
    reg GRESTORE_int;

//--------   JTAG Globals --------------
    wire JTAG_TDO_GLBL;
    wire JTAG_TCK_GLBL;
    wire JTAG_TDI_GLBL;
    wire JTAG_TMS_GLBL;
    wire JTAG_TRST_GLBL;

    reg JTAG_CAPTURE_GLBL;
    reg JTAG_RESET_GLBL;
    reg JTAG_SHIFT_GLBL;
    reg JTAG_UPDATE_GLBL;
    reg JTAG_RUNTEST_GLBL;

    reg JTAG_SEL1_GLBL = 0;
    reg JTAG_SEL2_GLBL = 0 ;
    reg JTAG_SEL3_GLBL = 0;
    reg JTAG_SEL4_GLBL = 0;

    reg JTAG_USER_TDO1_GLBL = 1'bz;
    reg JTAG_USER_TDO2_GLBL = 1'bz;
    reg JTAG_USER_TDO3_GLBL = 1'bz;
    reg JTAG_USER_TDO4_GLBL = 1'bz;

    assign (strong1, weak0) GSR = GSR_int;
    assign (strong1, weak0) GTS = GTS_int;
    assign (weak1, weak0) PRLD = PRLD_int;
    assign (strong1, weak0) GRESTORE = GRESTORE_int;

    initial begin
	GSR_int = 1'b1;
	PRLD_int = 1'b1;
	#(ROC_WIDTH)
	GSR_int = 1'b0;
	PRLD_int = 1'b0;
    end

    initial begin
	GTS_int = 1'b1;
	#(TOC_WIDTH)
	GTS_int = 1'b0;
    end

    initial begin 
	GRESTORE_int = 1'b0;
	#(GRES_START);
	GRESTORE_int = 1'b1;
	#(GRES_WIDTH);
	GRESTORE_int = 1'b0;
    end

endmodule
`endif
