// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec 15 16:31:54 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_reg3_gen_0_0_sim_netlist.v
// Design      : part_1_reg3_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "part_1_reg3_gen_0_0,reg3_gen,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "reg3_gen,Vivado 2020.2" *) 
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
    out_module_x,
    out_module_y,
    out_n,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    out_reserved,
    mask_id);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [4:0]module_x;
  input [4:0]module_y;
  input [2:0]n;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [3:0]VGA_B;
  input reserved;
  output [4:0]out_module_x;
  output [4:0]out_module_y;
  output [2:0]out_n;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  output out_reserved;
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
  wire [3:0]out_VGA_G;
  wire [3:0]out_VGA_R;
  wire [4:0]out_module_x;
  wire [4:0]out_module_y;
  wire [2:0]out_n;
  wire out_reserved;
  wire reserved;
  wire rst_n;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg3_gen U0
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

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg3_gen
   (out_module_x,
    out_module_y,
    out_n,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    out_reserved,
    module_x,
    clk,
    module_y,
    n,
    reserved,
    VGA_B,
    VGA_R,
    VGA_G,
    mask_id,
    rst_n);
  output [4:0]out_module_x;
  output [4:0]out_module_y;
  output [2:0]out_n;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  output out_reserved;
  input [4:0]module_x;
  input clk;
  input [4:0]module_y;
  input [2:0]n;
  input reserved;
  input [3:0]VGA_B;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [2:0]mask_id;
  input rst_n;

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
  wire out_VGA_R110_out;
  wire out_VGA_R17_out;
  wire out_VGA_R1__9;
  wire \out_VGA_R[0]_i_1_n_0 ;
  wire \out_VGA_R[1]_i_1_n_0 ;
  wire \out_VGA_R[2]_i_1_n_0 ;
  wire \out_VGA_R[3]_i_10_n_0 ;
  wire \out_VGA_R[3]_i_11_n_0 ;
  wire \out_VGA_R[3]_i_12_n_0 ;
  wire \out_VGA_R[3]_i_13_n_0 ;
  wire \out_VGA_R[3]_i_14_n_0 ;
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
  wire \out_VGA_R[3]_i_2_n_0 ;
  wire \out_VGA_R[3]_i_4_n_0 ;
  wire \out_VGA_R[3]_i_7_n_0 ;
  wire \out_VGA_R[3]_i_8_n_0 ;
  wire \out_VGA_R[3]_i_9_n_0 ;
  wire [4:0]out_module_x;
  wire \out_module_x[4]_i_1_n_0 ;
  wire [4:0]out_module_y;
  wire [2:0]out_n;
  wire out_reserved;
  wire out_reserved_i_1_n_0;
  wire reserved;
  wire rst_n;

  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_B[0]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_B[0]),
        .O(\out_VGA_B[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_B[1]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_B[1]),
        .O(\out_VGA_B[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_B[2]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_B[2]),
        .O(\out_VGA_B[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_B[3]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_B[3]),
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
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_G[0]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_G[0]),
        .O(\out_VGA_G[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_G[1]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_G[1]),
        .O(\out_VGA_G[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_G[2]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_G[2]),
        .O(\out_VGA_G[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_G[3]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_G[3]),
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
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_R[0]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_R[0]),
        .O(\out_VGA_R[0]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_R[1]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_R[1]),
        .O(\out_VGA_R[1]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_R[2]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_R[2]),
        .O(\out_VGA_R[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hB8BBFFFFB8880000)) 
    \out_VGA_R[3]_i_1 
       (.I0(\out_VGA_R[3]_i_2_n_0 ),
        .I1(out_VGA_R17_out),
        .I2(\out_VGA_R[3]_i_4_n_0 ),
        .I3(out_VGA_R1__9),
        .I4(out_VGA_R110_out),
        .I5(VGA_R[3]),
        .O(\out_VGA_R[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hEF00EE18)) 
    \out_VGA_R[3]_i_10 
       (.I0(module_y[1]),
        .I1(module_y[2]),
        .I2(module_y[4]),
        .I3(module_y[3]),
        .I4(module_y[0]),
        .O(\out_VGA_R[3]_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'hFFF7)) 
    \out_VGA_R[3]_i_11 
       (.I0(module_y[0]),
        .I1(module_y[4]),
        .I2(module_y[2]),
        .I3(module_y[1]),
        .O(\out_VGA_R[3]_i_11_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT5 #(
    .INIT(32'hFF31FE37)) 
    \out_VGA_R[3]_i_12 
       (.I0(module_y[1]),
        .I1(module_y[3]),
        .I2(module_y[0]),
        .I3(module_y[4]),
        .I4(module_y[2]),
        .O(\out_VGA_R[3]_i_12_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hCCC4DCC6)) 
    \out_VGA_R[3]_i_13 
       (.I0(module_x[4]),
        .I1(module_x[3]),
        .I2(module_x[1]),
        .I3(module_x[2]),
        .I4(module_x[0]),
        .O(\out_VGA_R[3]_i_13_n_0 ));
  LUT6 #(
    .INIT(64'h5F5FC03FAFAF3F3F)) 
    \out_VGA_R[3]_i_14 
       (.I0(mask_id[1]),
        .I1(mask_id[0]),
        .I2(\out_VGA_R[3]_i_21_n_0 ),
        .I3(mask_id[2]),
        .I4(\out_VGA_R[3]_i_22_n_0 ),
        .I5(\out_VGA_R[3]_i_23_n_0 ),
        .O(\out_VGA_R[3]_i_14_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h01FE0000)) 
    \out_VGA_R[3]_i_15 
       (.I0(module_x[0]),
        .I1(module_x[2]),
        .I2(module_x[1]),
        .I3(module_x[3]),
        .I4(module_x[4]),
        .O(\out_VGA_R[3]_i_15_n_0 ));
  LUT6 #(
    .INIT(64'hC06D3A623FC8C5C7)) 
    \out_VGA_R[3]_i_16 
       (.I0(\out_VGA_R[3]_i_21_n_0 ),
        .I1(mask_id[0]),
        .I2(\out_VGA_R[3]_i_23_n_0 ),
        .I3(\out_VGA_R[3]_i_22_n_0 ),
        .I4(mask_id[1]),
        .I5(mask_id[2]),
        .O(\out_VGA_R[3]_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT5 #(
    .INIT(32'hFF31FE33)) 
    \out_VGA_R[3]_i_17 
       (.I0(module_x[1]),
        .I1(module_x[3]),
        .I2(module_x[0]),
        .I3(module_x[4]),
        .I4(module_x[2]),
        .O(\out_VGA_R[3]_i_17_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h9F9C)) 
    \out_VGA_R[3]_i_18 
       (.I0(module_y[1]),
        .I1(module_y[2]),
        .I2(module_y[4]),
        .I3(module_y[3]),
        .O(\out_VGA_R[3]_i_18_n_0 ));
  LUT3 #(
    .INIT(8'h76)) 
    \out_VGA_R[3]_i_19 
       (.I0(module_y[1]),
        .I1(module_y[4]),
        .I2(module_y[3]),
        .O(\out_VGA_R[3]_i_19_n_0 ));
  LUT5 #(
    .INIT(32'hFF470000)) 
    \out_VGA_R[3]_i_2 
       (.I0(\out_VGA_R[3]_i_7_n_0 ),
        .I1(\out_VGA_R[3]_i_8_n_0 ),
        .I2(\out_VGA_R[3]_i_9_n_0 ),
        .I3(\out_VGA_R[3]_i_10_n_0 ),
        .I4(\out_VGA_R[3]_i_11_n_0 ),
        .O(\out_VGA_R[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'hFFF70F18)) 
    \out_VGA_R[3]_i_20 
       (.I0(module_y[1]),
        .I1(module_y[2]),
        .I2(module_y[4]),
        .I3(module_y[3]),
        .I4(module_y[0]),
        .O(\out_VGA_R[3]_i_20_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'hC9C800AC)) 
    \out_VGA_R[3]_i_21 
       (.I0(module_x[0]),
        .I1(module_x[2]),
        .I2(module_x[1]),
        .I3(module_x[3]),
        .I4(module_x[4]),
        .O(\out_VGA_R[3]_i_21_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hEFFF5446)) 
    \out_VGA_R[3]_i_22 
       (.I0(module_x[4]),
        .I1(module_x[3]),
        .I2(module_x[1]),
        .I3(module_x[2]),
        .I4(module_x[0]),
        .O(\out_VGA_R[3]_i_22_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'hA5A4009A)) 
    \out_VGA_R[3]_i_23 
       (.I0(module_x[0]),
        .I1(module_x[2]),
        .I2(module_x[1]),
        .I3(module_x[3]),
        .I4(module_x[4]),
        .O(\out_VGA_R[3]_i_23_n_0 ));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    \out_VGA_R[3]_i_3 
       (.I0(module_x[4]),
        .I1(module_x[0]),
        .I2(module_x[1]),
        .I3(module_x[2]),
        .I4(module_x[3]),
        .I5(\out_VGA_R[3]_i_12_n_0 ),
        .O(out_VGA_R17_out));
  LUT4 #(
    .INIT(16'hABFB)) 
    \out_VGA_R[3]_i_4 
       (.I0(\out_VGA_R[3]_i_13_n_0 ),
        .I1(\out_VGA_R[3]_i_14_n_0 ),
        .I2(\out_VGA_R[3]_i_15_n_0 ),
        .I3(\out_VGA_R[3]_i_16_n_0 ),
        .O(\out_VGA_R[3]_i_4_n_0 ));
  LUT6 #(
    .INIT(64'h0001000000000000)) 
    \out_VGA_R[3]_i_5 
       (.I0(module_y[4]),
        .I1(module_y[0]),
        .I2(module_y[1]),
        .I3(module_y[2]),
        .I4(module_y[3]),
        .I5(\out_VGA_R[3]_i_17_n_0 ),
        .O(out_VGA_R1__9));
  LUT3 #(
    .INIT(8'h2C)) 
    \out_VGA_R[3]_i_6 
       (.I0(n[0]),
        .I1(n[2]),
        .I2(n[1]),
        .O(out_VGA_R110_out));
  LUT6 #(
    .INIT(64'hEB99EBCCEBAAEBFF)) 
    \out_VGA_R[3]_i_7 
       (.I0(\out_VGA_R[3]_i_18_n_0 ),
        .I1(\out_VGA_R[3]_i_19_n_0 ),
        .I2(mask_id[1]),
        .I3(\out_VGA_R[3]_i_20_n_0 ),
        .I4(mask_id[0]),
        .I5(mask_id[2]),
        .O(\out_VGA_R[3]_i_7_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h1FF01EF8)) 
    \out_VGA_R[3]_i_8 
       (.I0(module_y[1]),
        .I1(module_y[2]),
        .I2(module_y[4]),
        .I3(module_y[3]),
        .I4(module_y[0]),
        .O(\out_VGA_R[3]_i_8_n_0 ));
  LUT6 #(
    .INIT(64'h34E2CB7B0795F80C)) 
    \out_VGA_R[3]_i_9 
       (.I0(\out_VGA_R[3]_i_18_n_0 ),
        .I1(\out_VGA_R[3]_i_19_n_0 ),
        .I2(mask_id[1]),
        .I3(\out_VGA_R[3]_i_20_n_0 ),
        .I4(mask_id[2]),
        .I5(mask_id[0]),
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
  FDSE \out_n_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(n[0]),
        .Q(out_n[0]),
        .S(\out_module_x[4]_i_1_n_0 ));
  FDSE \out_n_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(n[1]),
        .Q(out_n[1]),
        .S(\out_module_x[4]_i_1_n_0 ));
  FDSE \out_n_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(n[2]),
        .Q(out_n[2]),
        .S(\out_module_x[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'hAAAAFEAAFEFEAAAA)) 
    out_reserved_i_1
       (.I0(reserved),
        .I1(out_VGA_R17_out),
        .I2(out_VGA_R1__9),
        .I3(n[0]),
        .I4(n[2]),
        .I5(n[1]),
        .O(out_reserved_i_1_n_0));
  FDRE out_reserved_reg
       (.C(clk),
        .CE(1'b1),
        .D(out_reserved_i_1_n_0),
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
