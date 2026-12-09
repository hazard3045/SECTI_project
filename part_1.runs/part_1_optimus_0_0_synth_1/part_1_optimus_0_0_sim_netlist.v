// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec  8 15:35:39 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_optimus_0_0_sim_netlist.v
// Design      : part_1_optimus_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus
   (module_x,
    module_y,
    region,
    pixel_x,
    pixel_y,
    clk,
    rst_n,
    ven);
  output [4:0]module_x;
  output [4:0]module_y;
  output [2:0]region;
  input [8:0]pixel_x;
  input [8:0]pixel_y;
  input clk;
  input rst_n;
  input ven;

  wire clk;
  wire [4:0]module_x;
  wire \module_x[1]_i_1_n_0 ;
  wire \module_x[2]_i_2_n_0 ;
  wire \module_x[2]_i_3_n_0 ;
  wire \module_x[2]_i_4_n_0 ;
  wire \module_x[3]_i_1_n_0 ;
  wire \module_x[3]_i_2_n_0 ;
  wire \module_x[3]_i_3_n_0 ;
  wire \module_x[3]_i_4_n_0 ;
  wire \module_x[4]_i_1_n_0 ;
  wire \module_x[4]_i_3_n_0 ;
  wire \module_x[4]_i_4_n_0 ;
  wire \module_x[4]_i_5_n_0 ;
  wire \module_x[4]_i_6_n_0 ;
  wire \module_x[4]_i_7_n_0 ;
  wire [4:0]module_y;
  wire \module_y[1]_i_1_n_0 ;
  wire \module_y[3]_i_2_n_0 ;
  wire \module_y[4]_i_10_n_0 ;
  wire \module_y[4]_i_11_n_0 ;
  wire \module_y[4]_i_1_n_0 ;
  wire \module_y[4]_i_3_n_0 ;
  wire \module_y[4]_i_4_n_0 ;
  wire \module_y[4]_i_5_n_0 ;
  wire \module_y[4]_i_6_n_0 ;
  wire \module_y[4]_i_7_n_0 ;
  wire \module_y[4]_i_8_n_0 ;
  wire \module_y[4]_i_9_n_0 ;
  wire [7:3]module_y_temp;
  wire [4:0]p_1_in;
  wire [8:0]pixel_x;
  wire [8:0]pixel_y;
  wire [2:0]region;
  wire \region[0]_i_1_n_0 ;
  wire \region[1]_i_1_n_0 ;
  wire \region[1]_i_2_n_0 ;
  wire \region[1]_i_3_n_0 ;
  wire \region[1]_i_4_n_0 ;
  wire \region[1]_i_5_n_0 ;
  wire \region[2]_i_1_n_0 ;
  wire \region[2]_i_2_n_0 ;
  wire \region[2]_i_3_n_0 ;
  wire \region[2]_i_4_n_0 ;
  wire rst_n;
  wire ven;

  LUT5 #(
    .INIT(32'h10EF7788)) 
    \module_x[0]_i_1 
       (.I0(\module_x[4]_i_4_n_0 ),
        .I1(pixel_x[0]),
        .I2(\module_x[4]_i_3_n_0 ),
        .I3(pixel_x[2]),
        .I4(pixel_x[1]),
        .O(p_1_in[0]));
  LUT6 #(
    .INIT(64'hA5A59595956A556A)) 
    \module_x[1]_i_1 
       (.I0(pixel_x[3]),
        .I1(pixel_x[1]),
        .I2(pixel_x[2]),
        .I3(\module_x[4]_i_3_n_0 ),
        .I4(pixel_x[0]),
        .I5(\module_x[4]_i_4_n_0 ),
        .O(\module_x[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB4B4B4878787B487)) 
    \module_x[2]_i_1 
       (.I0(\module_x[2]_i_2_n_0 ),
        .I1(\module_x[4]_i_4_n_0 ),
        .I2(pixel_x[4]),
        .I3(\module_x[2]_i_3_n_0 ),
        .I4(\module_x[4]_i_3_n_0 ),
        .I5(\module_x[2]_i_4_n_0 ),
        .O(p_1_in[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'hFEAA)) 
    \module_x[2]_i_2 
       (.I0(pixel_x[3]),
        .I1(pixel_x[1]),
        .I2(pixel_x[0]),
        .I3(pixel_x[2]),
        .O(\module_x[2]_i_2_n_0 ));
  LUT3 #(
    .INIT(8'h80)) 
    \module_x[2]_i_3 
       (.I0(pixel_x[3]),
        .I1(pixel_x[1]),
        .I2(pixel_x[2]),
        .O(\module_x[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h1555)) 
    \module_x[2]_i_4 
       (.I0(pixel_x[3]),
        .I1(pixel_x[2]),
        .I2(pixel_x[1]),
        .I3(pixel_x[0]),
        .O(\module_x[2]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAA9595555A959)) 
    \module_x[3]_i_1 
       (.I0(pixel_x[5]),
        .I1(\module_x[3]_i_2_n_0 ),
        .I2(\module_x[4]_i_3_n_0 ),
        .I3(\module_x[3]_i_3_n_0 ),
        .I4(\module_x[4]_i_4_n_0 ),
        .I5(\module_x[3]_i_4_n_0 ),
        .O(\module_x[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h1555)) 
    \module_x[3]_i_2 
       (.I0(pixel_x[4]),
        .I1(pixel_x[2]),
        .I2(pixel_x[1]),
        .I3(pixel_x[3]),
        .O(\module_x[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT5 #(
    .INIT(32'hAAAA8000)) 
    \module_x[3]_i_3 
       (.I0(pixel_x[4]),
        .I1(pixel_x[0]),
        .I2(pixel_x[1]),
        .I3(pixel_x[2]),
        .I4(pixel_x[3]),
        .O(\module_x[3]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \module_x[3]_i_4 
       (.I0(pixel_x[4]),
        .I1(pixel_x[2]),
        .I2(pixel_x[0]),
        .I3(pixel_x[1]),
        .I4(pixel_x[3]),
        .O(\module_x[3]_i_4_n_0 ));
  LUT4 #(
    .INIT(16'h4FFF)) 
    \module_x[4]_i_1 
       (.I0(\module_x[4]_i_3_n_0 ),
        .I1(\module_x[4]_i_4_n_0 ),
        .I2(rst_n),
        .I3(ven),
        .O(\module_x[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h6A6A6A6A5959596A)) 
    \module_x[4]_i_2 
       (.I0(pixel_x[6]),
        .I1(\module_x[4]_i_4_n_0 ),
        .I2(\module_x[4]_i_5_n_0 ),
        .I3(\module_x[4]_i_3_n_0 ),
        .I4(\module_x[4]_i_6_n_0 ),
        .I5(\module_x[4]_i_7_n_0 ),
        .O(p_1_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \module_x[4]_i_3 
       (.I0(\region[1]_i_2_n_0 ),
        .I1(\region[2]_i_2_n_0 ),
        .O(\module_x[4]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT2 #(
    .INIT(4'h1)) 
    \module_x[4]_i_4 
       (.I0(\region[1]_i_3_n_0 ),
        .I1(\region[1]_i_2_n_0 ),
        .O(\module_x[4]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000011111)) 
    \module_x[4]_i_5 
       (.I0(pixel_x[5]),
        .I1(pixel_x[3]),
        .I2(pixel_x[1]),
        .I3(pixel_x[0]),
        .I4(pixel_x[2]),
        .I5(pixel_x[4]),
        .O(\module_x[4]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hAAAA8000)) 
    \module_x[4]_i_6 
       (.I0(pixel_x[5]),
        .I1(pixel_x[3]),
        .I2(pixel_x[1]),
        .I3(pixel_x[2]),
        .I4(pixel_x[4]),
        .O(\module_x[4]_i_6_n_0 ));
  LUT6 #(
    .INIT(64'h0111111155555555)) 
    \module_x[4]_i_7 
       (.I0(pixel_x[5]),
        .I1(pixel_x[3]),
        .I2(pixel_x[2]),
        .I3(pixel_x[1]),
        .I4(pixel_x[0]),
        .I5(pixel_x[4]),
        .O(\module_x[4]_i_7_n_0 ));
  FDRE \module_x_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[0]),
        .Q(module_x[0]),
        .R(\module_x[4]_i_1_n_0 ));
  FDRE \module_x_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\module_x[1]_i_1_n_0 ),
        .Q(module_x[1]),
        .R(\module_x[4]_i_1_n_0 ));
  FDRE \module_x_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[2]),
        .Q(module_x[2]),
        .R(\module_x[4]_i_1_n_0 ));
  FDRE \module_x_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\module_x[3]_i_1_n_0 ),
        .Q(module_x[3]),
        .R(\module_x[4]_i_1_n_0 ));
  FDRE \module_x_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in[4]),
        .Q(module_x[4]),
        .R(\module_x[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT4 #(
    .INIT(16'h4FB0)) 
    \module_y[0]_i_1 
       (.I0(pixel_y[0]),
        .I1(\module_y[4]_i_3_n_0 ),
        .I2(pixel_y[1]),
        .I3(pixel_y[2]),
        .O(module_y_temp[3]));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h956A556A)) 
    \module_y[1]_i_1 
       (.I0(pixel_y[3]),
        .I1(pixel_y[2]),
        .I2(pixel_y[1]),
        .I3(\module_y[4]_i_3_n_0 ),
        .I4(pixel_y[0]),
        .O(\module_y[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hA9996AAA99996AAA)) 
    \module_y[2]_i_1 
       (.I0(pixel_y[4]),
        .I1(pixel_y[3]),
        .I2(pixel_y[1]),
        .I3(pixel_y[2]),
        .I4(\module_y[4]_i_3_n_0 ),
        .I5(pixel_y[0]),
        .O(module_y_temp[5]));
  LUT6 #(
    .INIT(64'hAAAA9A9959595555)) 
    \module_y[3]_i_1 
       (.I0(pixel_y[5]),
        .I1(pixel_y[3]),
        .I2(\module_y[3]_i_2_n_0 ),
        .I3(pixel_y[0]),
        .I4(pixel_y[4]),
        .I5(\module_y[4]_i_3_n_0 ),
        .O(module_y_temp[6]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \module_y[3]_i_2 
       (.I0(pixel_y[1]),
        .I1(pixel_y[2]),
        .O(\module_y[3]_i_2_n_0 ));
  LUT4 #(
    .INIT(16'h4FFF)) 
    \module_y[4]_i_1 
       (.I0(\module_y[4]_i_3_n_0 ),
        .I1(\module_y[4]_i_4_n_0 ),
        .I2(rst_n),
        .I3(ven),
        .O(\module_y[4]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h8)) 
    \module_y[4]_i_10 
       (.I0(pixel_y[1]),
        .I1(pixel_y[0]),
        .O(\module_y[4]_i_10_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \module_y[4]_i_11 
       (.I0(pixel_y[8]),
        .I1(pixel_y[7]),
        .O(\module_y[4]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hAAA9A9A9)) 
    \module_y[4]_i_2 
       (.I0(pixel_y[6]),
        .I1(pixel_y[5]),
        .I2(\module_y[4]_i_5_n_0 ),
        .I3(\module_y[4]_i_3_n_0 ),
        .I4(\module_y[4]_i_6_n_0 ),
        .O(module_y_temp[7]));
  LUT6 #(
    .INIT(64'h00000000000000E0)) 
    \module_y[4]_i_3 
       (.I0(\module_y[4]_i_6_n_0 ),
        .I1(\module_y[4]_i_7_n_0 ),
        .I2(pixel_y[7]),
        .I3(pixel_y[8]),
        .I4(\module_y[4]_i_8_n_0 ),
        .I5(\module_y[4]_i_9_n_0 ),
        .O(\module_y[4]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h00000000FFFFFF01)) 
    \module_y[4]_i_4 
       (.I0(\module_y[4]_i_5_n_0 ),
        .I1(pixel_y[5]),
        .I2(pixel_y[6]),
        .I3(pixel_y[7]),
        .I4(pixel_y[8]),
        .I5(\module_y[4]_i_9_n_0 ),
        .O(\module_y[4]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \module_y[4]_i_5 
       (.I0(pixel_y[4]),
        .I1(pixel_y[3]),
        .I2(pixel_y[1]),
        .I3(pixel_y[2]),
        .O(\module_y[4]_i_5_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFFFFEAAA)) 
    \module_y[4]_i_6 
       (.I0(pixel_y[4]),
        .I1(pixel_y[0]),
        .I2(pixel_y[2]),
        .I3(pixel_y[1]),
        .I4(pixel_y[3]),
        .O(\module_y[4]_i_6_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \module_y[4]_i_7 
       (.I0(pixel_y[6]),
        .I1(pixel_y[5]),
        .O(\module_y[4]_i_7_n_0 ));
  LUT6 #(
    .INIT(64'hF000E000F0000000)) 
    \module_y[4]_i_8 
       (.I0(pixel_y[2]),
        .I1(\module_y[4]_i_10_n_0 ),
        .I2(pixel_y[6]),
        .I3(pixel_y[5]),
        .I4(pixel_y[4]),
        .I5(pixel_y[3]),
        .O(\module_y[4]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \module_y[4]_i_9 
       (.I0(\module_y[4]_i_7_n_0 ),
        .I1(pixel_y[4]),
        .I2(pixel_y[3]),
        .I3(\module_y[4]_i_11_n_0 ),
        .I4(pixel_y[1]),
        .I5(pixel_y[2]),
        .O(\module_y[4]_i_9_n_0 ));
  FDRE \module_y_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y_temp[3]),
        .Q(module_y[0]),
        .R(\module_y[4]_i_1_n_0 ));
  FDRE \module_y_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\module_y[1]_i_1_n_0 ),
        .Q(module_y[1]),
        .R(\module_y[4]_i_1_n_0 ));
  FDRE \module_y_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y_temp[5]),
        .Q(module_y[2]),
        .R(\module_y[4]_i_1_n_0 ));
  FDRE \module_y_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y_temp[6]),
        .Q(module_y[3]),
        .R(\module_y[4]_i_1_n_0 ));
  FDRE \module_y_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(module_y_temp[7]),
        .Q(module_y[4]),
        .R(\module_y[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFBCFFFFFFFFFFFFF)) 
    \region[0]_i_1 
       (.I0(\module_x[4]_i_4_n_0 ),
        .I1(\module_y[4]_i_4_n_0 ),
        .I2(\module_x[4]_i_3_n_0 ),
        .I3(\module_y[4]_i_3_n_0 ),
        .I4(rst_n),
        .I5(ven),
        .O(\region[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF3074307F)) 
    \region[1]_i_1 
       (.I0(\region[1]_i_2_n_0 ),
        .I1(\module_y[4]_i_3_n_0 ),
        .I2(\module_y[4]_i_4_n_0 ),
        .I3(\region[1]_i_3_n_0 ),
        .I4(\region[2]_i_2_n_0 ),
        .I5(\region[2]_i_3_n_0 ),
        .O(\region[1]_i_1_n_0 ));
  LUT5 #(
    .INIT(32'h03400040)) 
    \region[1]_i_2 
       (.I0(\module_x[4]_i_7_n_0 ),
        .I1(pixel_x[6]),
        .I2(pixel_x[7]),
        .I3(pixel_x[8]),
        .I4(\region[1]_i_4_n_0 ),
        .O(\region[1]_i_2_n_0 ));
  LUT5 #(
    .INIT(32'h03203320)) 
    \region[1]_i_3 
       (.I0(\module_x[4]_i_6_n_0 ),
        .I1(pixel_x[8]),
        .I2(pixel_x[6]),
        .I3(pixel_x[7]),
        .I4(\region[1]_i_5_n_0 ),
        .O(\region[1]_i_3_n_0 ));
  LUT6 #(
    .INIT(64'h7F7F7F7F7FFFFFFF)) 
    \region[1]_i_4 
       (.I0(pixel_x[5]),
        .I1(pixel_x[3]),
        .I2(pixel_x[4]),
        .I3(pixel_x[1]),
        .I4(pixel_x[0]),
        .I5(pixel_x[2]),
        .O(\region[1]_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hFFFECCCC)) 
    \region[1]_i_5 
       (.I0(pixel_x[3]),
        .I1(pixel_x[5]),
        .I2(pixel_x[2]),
        .I3(pixel_x[1]),
        .I4(pixel_x[4]),
        .O(\region[1]_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFF72FF7272)) 
    \region[2]_i_1 
       (.I0(\module_y[4]_i_3_n_0 ),
        .I1(\region[2]_i_2_n_0 ),
        .I2(\module_y[4]_i_4_n_0 ),
        .I3(\module_x[4]_i_3_n_0 ),
        .I4(\module_x[4]_i_4_n_0 ),
        .I5(\region[2]_i_3_n_0 ),
        .O(\region[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0003030301010101)) 
    \region[2]_i_2 
       (.I0(\module_x[4]_i_5_n_0 ),
        .I1(pixel_x[7]),
        .I2(pixel_x[8]),
        .I3(\region[2]_i_4_n_0 ),
        .I4(pixel_x[5]),
        .I5(pixel_x[6]),
        .O(\region[2]_i_2_n_0 ));
  LUT2 #(
    .INIT(4'h7)) 
    \region[2]_i_3 
       (.I0(ven),
        .I1(rst_n),
        .O(\region[2]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFFEAAAA)) 
    \region[2]_i_4 
       (.I0(pixel_x[4]),
        .I1(pixel_x[0]),
        .I2(pixel_x[1]),
        .I3(pixel_x[2]),
        .I4(pixel_x[3]),
        .O(\region[2]_i_4_n_0 ));
  FDRE \region_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\region[0]_i_1_n_0 ),
        .Q(region[0]),
        .R(1'b0));
  FDRE \region_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\region[1]_i_1_n_0 ),
        .Q(region[1]),
        .R(1'b0));
  FDRE \region_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\region[2]_i_1_n_0 ),
        .Q(region[2]),
        .R(1'b0));
endmodule

(* CHECK_LICENSE_TYPE = "part_1_optimus_0_0,optimus,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "optimus,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    ven,
    pixel_x,
    pixel_y,
    module_x,
    module_y,
    region);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input ven;
  input [9:0]pixel_x;
  input [9:0]pixel_y;
  output [4:0]module_x;
  output [4:0]module_y;
  output [2:0]region;

  wire clk;
  wire [4:0]module_x;
  wire [4:0]module_y;
  wire [9:0]pixel_x;
  wire [9:0]pixel_y;
  wire [2:0]region;
  wire rst_n;
  wire ven;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus U0
       (.clk(clk),
        .module_x(module_x),
        .module_y(module_y),
        .pixel_x(pixel_x[9:1]),
        .pixel_y(pixel_y[9:1]),
        .region(region),
        .rst_n(rst_n),
        .ven(ven));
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
