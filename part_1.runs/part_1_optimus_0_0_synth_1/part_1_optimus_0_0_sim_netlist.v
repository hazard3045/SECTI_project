// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec  8 14:25:10 2026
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
   (pixel_y_7_sp_1,
    \pixel_y[9] ,
    pixel_x_7_sp_1,
    \pixel_x[9] ,
    region,
    pixel_x,
    pixel_y,
    ven);
  output pixel_y_7_sp_1;
  output \pixel_y[9] ;
  output pixel_x_7_sp_1;
  output \pixel_x[9] ;
  output [2:0]region;
  input [8:0]pixel_x;
  input [8:0]pixel_y;
  input ven;

  wire \module_x[4]_INST_0_i_11_n_0 ;
  wire \module_x[4]_INST_0_i_12_n_0 ;
  wire \module_x[4]_INST_0_i_13_n_0 ;
  wire \module_x[4]_INST_0_i_14_n_0 ;
  wire \module_x[4]_INST_0_i_15_n_0 ;
  wire \module_x[4]_INST_0_i_16_n_0 ;
  wire \module_x[4]_INST_0_i_17_n_0 ;
  wire \module_x[4]_INST_0_i_18_n_0 ;
  wire \module_y[4]_INST_0_i_5_n_0 ;
  wire \module_y[4]_INST_0_i_6_n_0 ;
  wire \module_y[4]_INST_0_i_7_n_0 ;
  wire \module_y[4]_INST_0_i_8_n_0 ;
  wire \module_y[4]_INST_0_i_9_n_0 ;
  wire n;
  wire \n_reg[0]_i_1_n_0 ;
  wire \n_reg[1]_i_1_n_0 ;
  wire \n_reg[2]_i_1_n_0 ;
  wire \n_reg[2]_i_3_n_0 ;
  wire \n_reg_n_0_[0] ;
  wire \n_reg_n_0_[1] ;
  wire \n_reg_n_0_[2] ;
  wire [8:0]pixel_x;
  wire \pixel_x[9] ;
  wire pixel_x_7_sn_1;
  wire [8:0]pixel_y;
  wire \pixel_y[9] ;
  wire pixel_y_7_sn_1;
  wire [2:0]region;
  wire ven;
  wire x0;
  wire x16_out;
  wire x19_out;

  assign pixel_x_7_sp_1 = pixel_x_7_sn_1;
  assign pixel_y_7_sp_1 = pixel_y_7_sn_1;
  LUT6 #(
    .INIT(64'hFEEEEEEEAAAAAAAA)) 
    \module_x[4]_INST_0_i_11 
       (.I0(pixel_x[5]),
        .I1(pixel_x[3]),
        .I2(pixel_x[1]),
        .I3(pixel_x[2]),
        .I4(pixel_x[0]),
        .I5(pixel_x[4]),
        .O(\module_x[4]_INST_0_i_11_n_0 ));
  LUT6 #(
    .INIT(64'h07FFFFFFFFFFFFFF)) 
    \module_x[4]_INST_0_i_12 
       (.I0(pixel_x[0]),
        .I1(pixel_x[1]),
        .I2(pixel_x[2]),
        .I3(pixel_x[4]),
        .I4(pixel_x[5]),
        .I5(pixel_x[3]),
        .O(\module_x[4]_INST_0_i_12_n_0 ));
  LUT6 #(
    .INIT(64'hA888888800000000)) 
    \module_x[4]_INST_0_i_13 
       (.I0(pixel_x[5]),
        .I1(pixel_x[4]),
        .I2(pixel_x[2]),
        .I3(pixel_x[3]),
        .I4(pixel_x[1]),
        .I5(pixel_x[6]),
        .O(\module_x[4]_INST_0_i_13_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h00005557)) 
    \module_x[4]_INST_0_i_14 
       (.I0(pixel_x[4]),
        .I1(pixel_x[3]),
        .I2(pixel_x[2]),
        .I3(pixel_x[1]),
        .I4(pixel_x[5]),
        .O(\module_x[4]_INST_0_i_14_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEFEFEEE)) 
    \module_x[4]_INST_0_i_15 
       (.I0(pixel_x[7]),
        .I1(pixel_x[6]),
        .I2(pixel_x[2]),
        .I3(pixel_x[0]),
        .I4(pixel_x[1]),
        .I5(pixel_x[8]),
        .O(\module_x[4]_INST_0_i_15_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT3 #(
    .INIT(8'hFE)) 
    \module_x[4]_INST_0_i_16 
       (.I0(pixel_x[3]),
        .I1(pixel_x[5]),
        .I2(pixel_x[4]),
        .O(\module_x[4]_INST_0_i_16_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'hE)) 
    \module_x[4]_INST_0_i_17 
       (.I0(pixel_x[7]),
        .I1(pixel_x[8]),
        .O(\module_x[4]_INST_0_i_17_n_0 ));
  LUT5 #(
    .INIT(32'h00005557)) 
    \module_x[4]_INST_0_i_18 
       (.I0(pixel_x[3]),
        .I1(pixel_x[2]),
        .I2(pixel_x[1]),
        .I3(pixel_x[0]),
        .I4(pixel_x[4]),
        .O(\module_x[4]_INST_0_i_18_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h0E)) 
    \module_x[4]_INST_0_i_2 
       (.I0(x0),
        .I1(x16_out),
        .I2(x19_out),
        .O(\pixel_x[9] ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'hBA)) 
    \module_x[4]_INST_0_i_3 
       (.I0(x19_out),
        .I1(x16_out),
        .I2(x0),
        .O(pixel_x_7_sn_1));
  LUT5 #(
    .INIT(32'h220000C0)) 
    \module_x[4]_INST_0_i_6 
       (.I0(\module_x[4]_INST_0_i_11_n_0 ),
        .I1(pixel_x[8]),
        .I2(\module_x[4]_INST_0_i_12_n_0 ),
        .I3(pixel_x[7]),
        .I4(pixel_x[6]),
        .O(x0));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h30223322)) 
    \module_x[4]_INST_0_i_7 
       (.I0(\module_x[4]_INST_0_i_13_n_0 ),
        .I1(pixel_x[8]),
        .I2(\module_x[4]_INST_0_i_14_n_0 ),
        .I3(pixel_x[7]),
        .I4(pixel_x[6]),
        .O(x16_out));
  LUT6 #(
    .INIT(64'h0E000E0E0E0E0E0E)) 
    \module_x[4]_INST_0_i_8 
       (.I0(\module_x[4]_INST_0_i_15_n_0 ),
        .I1(\module_x[4]_INST_0_i_16_n_0 ),
        .I2(\module_x[4]_INST_0_i_17_n_0 ),
        .I3(\module_x[4]_INST_0_i_18_n_0 ),
        .I4(pixel_x[6]),
        .I5(pixel_x[5]),
        .O(x19_out));
  LUT6 #(
    .INIT(64'h00000000AAA88888)) 
    \module_y[4]_INST_0_i_2 
       (.I0(\module_y[4]_INST_0_i_5_n_0 ),
        .I1(pixel_y[8]),
        .I2(pixel_y[3]),
        .I3(\module_y[4]_INST_0_i_6_n_0 ),
        .I4(pixel_y[7]),
        .I5(pixel_y_7_sn_1),
        .O(\pixel_y[9] ));
  LUT6 #(
    .INIT(64'h00FF000000FE00FE)) 
    \module_y[4]_INST_0_i_3 
       (.I0(pixel_y[6]),
        .I1(\module_y[4]_INST_0_i_7_n_0 ),
        .I2(pixel_y[5]),
        .I3(pixel_y[8]),
        .I4(\module_y[4]_INST_0_i_8_n_0 ),
        .I5(pixel_y[7]),
        .O(pixel_y_7_sn_1));
  LUT5 #(
    .INIT(32'h0000FF7F)) 
    \module_y[4]_INST_0_i_5 
       (.I0(pixel_y[5]),
        .I1(pixel_y[7]),
        .I2(pixel_y[6]),
        .I3(\module_y[4]_INST_0_i_9_n_0 ),
        .I4(pixel_y[8]),
        .O(\module_y[4]_INST_0_i_5_n_0 ));
  LUT6 #(
    .INIT(64'hFFFFFFFFFEEEEEEE)) 
    \module_y[4]_INST_0_i_6 
       (.I0(pixel_y[5]),
        .I1(pixel_y[4]),
        .I2(pixel_y[0]),
        .I3(pixel_y[2]),
        .I4(pixel_y[1]),
        .I5(pixel_y[6]),
        .O(\module_y[4]_INST_0_i_6_n_0 ));
  LUT5 #(
    .INIT(32'hEAAAAAAA)) 
    \module_y[4]_INST_0_i_7 
       (.I0(pixel_y[8]),
        .I1(pixel_y[3]),
        .I2(pixel_y[4]),
        .I3(pixel_y[1]),
        .I4(pixel_y[2]),
        .O(\module_y[4]_INST_0_i_7_n_0 ));
  LUT6 #(
    .INIT(64'h0000000000000001)) 
    \module_y[4]_INST_0_i_8 
       (.I0(pixel_y[4]),
        .I1(pixel_y[3]),
        .I2(pixel_y[6]),
        .I3(pixel_y[5]),
        .I4(pixel_y[2]),
        .I5(pixel_y[1]),
        .O(\module_y[4]_INST_0_i_8_n_0 ));
  LUT5 #(
    .INIT(32'h00005777)) 
    \module_y[4]_INST_0_i_9 
       (.I0(pixel_y[3]),
        .I1(pixel_y[2]),
        .I2(pixel_y[1]),
        .I3(pixel_y[0]),
        .I4(pixel_y[4]),
        .O(\module_y[4]_INST_0_i_9_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDP" *) 
  LDPE #(
    .INIT(1'b0)) 
    \n_reg[0] 
       (.D(\n_reg[0]_i_1_n_0 ),
        .G(n),
        .GE(1'b1),
        .PRE(\n_reg[2]_i_3_n_0 ),
        .Q(\n_reg_n_0_[0] ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'hD2)) 
    \n_reg[0]_i_1 
       (.I0(pixel_y_7_sn_1),
        .I1(\pixel_y[9] ),
        .I2(pixel_x_7_sn_1),
        .O(\n_reg[0]_i_1_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDP" *) 
  LDPE #(
    .INIT(1'b0)) 
    \n_reg[1] 
       (.D(\n_reg[1]_i_1_n_0 ),
        .G(n),
        .GE(1'b1),
        .PRE(\n_reg[2]_i_3_n_0 ),
        .Q(\n_reg_n_0_[1] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'h08F7)) 
    \n_reg[1]_i_1 
       (.I0(pixel_x_7_sn_1),
        .I1(pixel_y_7_sn_1),
        .I2(\pixel_y[9] ),
        .I3(\pixel_x[9] ),
        .O(\n_reg[1]_i_1_n_0 ));
  (* XILINX_LEGACY_PRIM = "LDP" *) 
  LDPE #(
    .INIT(1'b0)) 
    \n_reg[2] 
       (.D(\n_reg[2]_i_1_n_0 ),
        .G(n),
        .GE(1'b1),
        .PRE(\n_reg[2]_i_3_n_0 ),
        .Q(\n_reg_n_0_[2] ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT4 #(
    .INIT(16'hF304)) 
    \n_reg[2]_i_1 
       (.I0(pixel_x_7_sn_1),
        .I1(pixel_y_7_sn_1),
        .I2(\pixel_y[9] ),
        .I3(\pixel_x[9] ),
        .O(\n_reg[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \n_reg[2]_i_2 
       (.I0(pixel_y_7_sn_1),
        .I1(\pixel_y[9] ),
        .O(n));
  LUT4 #(
    .INIT(16'h111F)) 
    \n_reg[2]_i_3 
       (.I0(\pixel_y[9] ),
        .I1(pixel_y_7_sn_1),
        .I2(\pixel_x[9] ),
        .I3(pixel_x_7_sn_1),
        .O(\n_reg[2]_i_3_n_0 ));
  LUT2 #(
    .INIT(4'hB)) 
    \region[0]_INST_0 
       (.I0(\n_reg_n_0_[0] ),
        .I1(ven),
        .O(region[0]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \region[1]_INST_0 
       (.I0(\n_reg_n_0_[1] ),
        .I1(ven),
        .O(region[1]));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'hB)) 
    \region[2]_INST_0 
       (.I0(\n_reg_n_0_[2] ),
        .I1(ven),
        .O(region[2]));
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

  wire U0_n_0;
  wire U0_n_1;
  wire U0_n_2;
  wire U0_n_3;
  wire [4:0]module_x;
  wire \module_x[1]_INST_0_i_2_n_0 ;
  wire \module_x[1]_INST_0_i_3_n_0 ;
  wire \module_x[2]_INST_0_i_1_n_0 ;
  wire \module_x[2]_INST_0_i_2_n_0 ;
  wire \module_x[3]_INST_0_i_2_n_0 ;
  wire \module_x[3]_INST_0_i_3_n_0 ;
  wire \module_x[4]_INST_0_i_10_n_0 ;
  wire \module_x[4]_INST_0_i_4_n_0 ;
  wire \module_x[4]_INST_0_i_9_n_0 ;
  wire [7:5]module_x_temp0;
  wire [7:4]module_x_temp00_in;
  wire [4:0]module_y;
  wire \module_y[1]_INST_0_i_1_n_0 ;
  wire \module_y[1]_INST_0_i_2_n_0 ;
  wire \module_y[2]_INST_0_i_1_n_0 ;
  wire \module_y[2]_INST_0_i_2_n_0 ;
  wire \module_y[3]_INST_0_i_1_n_0 ;
  wire \module_y[3]_INST_0_i_2_n_0 ;
  wire \module_y[4]_INST_0_i_1_n_0 ;
  wire \module_y[4]_INST_0_i_4_n_0 ;
  wire [9:0]pixel_x;
  wire [9:0]pixel_y;
  wire [2:0]region;
  wire ven;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_optimus U0
       (.pixel_x(pixel_x[9:1]),
        .\pixel_x[9] (U0_n_3),
        .pixel_x_7_sp_1(U0_n_2),
        .pixel_y(pixel_y[9:1]),
        .\pixel_y[9] (U0_n_1),
        .pixel_y_7_sp_1(U0_n_0),
        .region(region),
        .ven(ven));
  LUT6 #(
    .INIT(64'h280A2800A0282800)) 
    \module_x[0]_INST_0 
       (.I0(ven),
        .I1(pixel_x[2]),
        .I2(pixel_x[3]),
        .I3(U0_n_3),
        .I4(U0_n_2),
        .I5(pixel_x[1]),
        .O(module_x[0]));
  LUT6 #(
    .INIT(64'hAA80A0800A800080)) 
    \module_x[1]_INST_0 
       (.I0(ven),
        .I1(module_x_temp00_in[4]),
        .I2(U0_n_3),
        .I3(U0_n_2),
        .I4(\module_x[1]_INST_0_i_2_n_0 ),
        .I5(\module_x[1]_INST_0_i_3_n_0 ),
        .O(module_x[1]));
  LUT3 #(
    .INIT(8'h78)) 
    \module_x[1]_INST_0_i_1 
       (.I0(pixel_x[2]),
        .I1(pixel_x[3]),
        .I2(pixel_x[4]),
        .O(module_x_temp00_in[4]));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'hE01F)) 
    \module_x[1]_INST_0_i_2 
       (.I0(pixel_x[1]),
        .I1(pixel_x[2]),
        .I2(pixel_x[3]),
        .I3(pixel_x[4]),
        .O(\module_x[1]_INST_0_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair11" *) 
  LUT4 #(
    .INIT(16'h807F)) 
    \module_x[1]_INST_0_i_3 
       (.I0(pixel_x[2]),
        .I1(pixel_x[1]),
        .I2(pixel_x[3]),
        .I3(pixel_x[4]),
        .O(\module_x[1]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAA20A0200A200020)) 
    \module_x[2]_INST_0 
       (.I0(ven),
        .I1(\module_x[2]_INST_0_i_1_n_0 ),
        .I2(U0_n_3),
        .I3(U0_n_2),
        .I4(\module_x[2]_INST_0_i_2_n_0 ),
        .I5(module_x_temp0[5]),
        .O(module_x[2]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'h7F80)) 
    \module_x[2]_INST_0_i_1 
       (.I0(pixel_x[3]),
        .I1(pixel_x[2]),
        .I2(pixel_x[4]),
        .I3(pixel_x[5]),
        .O(\module_x[2]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hEEEA1115)) 
    \module_x[2]_INST_0_i_2 
       (.I0(pixel_x[4]),
        .I1(pixel_x[3]),
        .I2(pixel_x[2]),
        .I3(pixel_x[1]),
        .I4(pixel_x[5]),
        .O(\module_x[2]_INST_0_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'h1555EAAA)) 
    \module_x[2]_INST_0_i_3 
       (.I0(pixel_x[4]),
        .I1(pixel_x[3]),
        .I2(pixel_x[1]),
        .I3(pixel_x[2]),
        .I4(pixel_x[5]),
        .O(module_x_temp0[5]));
  LUT6 #(
    .INIT(64'hAA80A0800A800080)) 
    \module_x[3]_INST_0 
       (.I0(ven),
        .I1(module_x_temp00_in[6]),
        .I2(U0_n_3),
        .I3(U0_n_2),
        .I4(\module_x[3]_INST_0_i_2_n_0 ),
        .I5(\module_x[3]_INST_0_i_3_n_0 ),
        .O(module_x[3]));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT5 #(
    .INIT(32'h1555EAAA)) 
    \module_x[3]_INST_0_i_1 
       (.I0(pixel_x[5]),
        .I1(pixel_x[4]),
        .I2(pixel_x[2]),
        .I3(pixel_x[3]),
        .I4(pixel_x[6]),
        .O(module_x_temp00_in[6]));
  LUT6 #(
    .INIT(64'hFFFFFEAA00000155)) 
    \module_x[3]_INST_0_i_2 
       (.I0(pixel_x[5]),
        .I1(pixel_x[1]),
        .I2(pixel_x[2]),
        .I3(pixel_x[3]),
        .I4(pixel_x[4]),
        .I5(pixel_x[6]),
        .O(\module_x[3]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'hFF800000007FFFFF)) 
    \module_x[3]_INST_0_i_3 
       (.I0(pixel_x[2]),
        .I1(pixel_x[1]),
        .I2(pixel_x[3]),
        .I3(pixel_x[4]),
        .I4(pixel_x[5]),
        .I5(pixel_x[6]),
        .O(\module_x[3]_INST_0_i_3_n_0 ));
  LUT6 #(
    .INIT(64'hAA80A0800A800080)) 
    \module_x[4]_INST_0 
       (.I0(ven),
        .I1(module_x_temp00_in[7]),
        .I2(U0_n_3),
        .I3(U0_n_2),
        .I4(\module_x[4]_INST_0_i_4_n_0 ),
        .I5(module_x_temp0[7]),
        .O(module_x[4]));
  LUT6 #(
    .INIT(64'h007FFFFFFF800000)) 
    \module_x[4]_INST_0_i_1 
       (.I0(pixel_x[3]),
        .I1(pixel_x[2]),
        .I2(pixel_x[4]),
        .I3(pixel_x[5]),
        .I4(pixel_x[6]),
        .I5(pixel_x[7]),
        .O(module_x_temp00_in[7]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT5 #(
    .INIT(32'hA8888888)) 
    \module_x[4]_INST_0_i_10 
       (.I0(pixel_x[5]),
        .I1(pixel_x[4]),
        .I2(pixel_x[3]),
        .I3(pixel_x[1]),
        .I4(pixel_x[2]),
        .O(\module_x[4]_INST_0_i_10_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'hE1)) 
    \module_x[4]_INST_0_i_4 
       (.I0(pixel_x[6]),
        .I1(\module_x[4]_INST_0_i_9_n_0 ),
        .I2(pixel_x[7]),
        .O(\module_x[4]_INST_0_i_4_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair12" *) 
  LUT3 #(
    .INIT(8'h1E)) 
    \module_x[4]_INST_0_i_5 
       (.I0(pixel_x[6]),
        .I1(\module_x[4]_INST_0_i_10_n_0 ),
        .I2(pixel_x[7]),
        .O(module_x_temp0[7]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT5 #(
    .INIT(32'hFFFFEEEA)) 
    \module_x[4]_INST_0_i_9 
       (.I0(pixel_x[4]),
        .I1(pixel_x[3]),
        .I2(pixel_x[2]),
        .I3(pixel_x[1]),
        .I4(pixel_x[5]),
        .O(\module_x[4]_INST_0_i_9_n_0 ));
  LUT6 #(
    .INIT(64'h00000AA02A800000)) 
    \module_y[0]_INST_0 
       (.I0(ven),
        .I1(pixel_y[1]),
        .I2(pixel_y[2]),
        .I3(pixel_y[3]),
        .I4(U0_n_1),
        .I5(U0_n_0),
        .O(module_y[0]));
  LUT6 #(
    .INIT(64'h00A08200000A8200)) 
    \module_y[1]_INST_0 
       (.I0(ven),
        .I1(\module_y[1]_INST_0_i_1_n_0 ),
        .I2(pixel_y[4]),
        .I3(U0_n_1),
        .I4(U0_n_0),
        .I5(\module_y[1]_INST_0_i_2_n_0 ),
        .O(module_y[1]));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \module_y[1]_INST_0_i_1 
       (.I0(pixel_y[3]),
        .I1(pixel_y[1]),
        .I2(pixel_y[2]),
        .O(\module_y[1]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair13" *) 
  LUT2 #(
    .INIT(4'h7)) 
    \module_y[1]_INST_0_i_2 
       (.I0(pixel_y[2]),
        .I1(pixel_y[3]),
        .O(\module_y[1]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h000A820000A08200)) 
    \module_y[2]_INST_0 
       (.I0(ven),
        .I1(\module_y[2]_INST_0_i_1_n_0 ),
        .I2(pixel_y[5]),
        .I3(U0_n_1),
        .I4(U0_n_0),
        .I5(\module_y[2]_INST_0_i_2_n_0 ),
        .O(module_y[2]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT4 #(
    .INIT(16'hFF80)) 
    \module_y[2]_INST_0_i_1 
       (.I0(pixel_y[2]),
        .I1(pixel_y[1]),
        .I2(pixel_y[3]),
        .I3(pixel_y[4]),
        .O(\module_y[2]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT3 #(
    .INIT(8'h80)) 
    \module_y[2]_INST_0_i_2 
       (.I0(pixel_y[4]),
        .I1(pixel_y[3]),
        .I2(pixel_y[2]),
        .O(\module_y[2]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h00A08200000A8200)) 
    \module_y[3]_INST_0 
       (.I0(ven),
        .I1(\module_y[3]_INST_0_i_1_n_0 ),
        .I2(pixel_y[6]),
        .I3(U0_n_1),
        .I4(U0_n_0),
        .I5(\module_y[3]_INST_0_i_2_n_0 ),
        .O(module_y[3]));
  (* SOFT_HLUTNM = "soft_lutpair9" *) 
  LUT5 #(
    .INIT(32'hFFFFEAAA)) 
    \module_y[3]_INST_0_i_1 
       (.I0(pixel_y[4]),
        .I1(pixel_y[3]),
        .I2(pixel_y[1]),
        .I3(pixel_y[2]),
        .I4(pixel_y[5]),
        .O(\module_y[3]_INST_0_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair10" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    \module_y[3]_INST_0_i_2 
       (.I0(pixel_y[5]),
        .I1(pixel_y[2]),
        .I2(pixel_y[3]),
        .I3(pixel_y[4]),
        .O(\module_y[3]_INST_0_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000820000AA8200)) 
    \module_y[4]_INST_0 
       (.I0(ven),
        .I1(\module_y[4]_INST_0_i_1_n_0 ),
        .I2(pixel_y[7]),
        .I3(U0_n_1),
        .I4(U0_n_0),
        .I5(\module_y[4]_INST_0_i_4_n_0 ),
        .O(module_y[4]));
  LUT6 #(
    .INIT(64'hFFFFFFFFFFFFEAAA)) 
    \module_y[4]_INST_0_i_1 
       (.I0(pixel_y[5]),
        .I1(pixel_y[2]),
        .I2(pixel_y[1]),
        .I3(pixel_y[3]),
        .I4(pixel_y[4]),
        .I5(pixel_y[6]),
        .O(\module_y[4]_INST_0_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h15555555EAAAAAAA)) 
    \module_y[4]_INST_0_i_4 
       (.I0(pixel_y[6]),
        .I1(pixel_y[5]),
        .I2(pixel_y[2]),
        .I3(pixel_y[3]),
        .I4(pixel_y[4]),
        .I5(pixel_y[7]),
        .O(\module_y[4]_INST_0_i_4_n_0 ));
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
