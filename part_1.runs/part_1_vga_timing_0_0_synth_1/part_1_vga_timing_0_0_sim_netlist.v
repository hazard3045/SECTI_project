// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec  1 16:14:10 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_vga_timing_0_0_sim_netlist.v
// Design      : part_1_vga_timing_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "part_1_vga_timing_0_0,vga_timing,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "vga_timing,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    hsync,
    vsync,
    pixel_x,
    pixel_y,
    ven);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  output hsync;
  output vsync;
  output [9:0]pixel_x;
  output [9:0]pixel_y;
  output ven;

  wire clk;
  wire hsync;
  wire [9:0]pixel_x;
  wire [9:0]pixel_y;
  wire rst_n;
  wire ven;
  wire vsync;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing U0
       (.Q(pixel_x),
        .clk(clk),
        .hsync(hsync),
        .rst_n(rst_n),
        .\vcounter_reg[9]_0 (pixel_y),
        .ven(ven),
        .vsync(vsync));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_vga_timing
   (Q,
    ven,
    \vcounter_reg[9]_0 ,
    vsync,
    hsync,
    rst_n,
    clk);
  output [9:0]Q;
  output ven;
  output [9:0]\vcounter_reg[9]_0 ;
  output vsync;
  output hsync;
  input rst_n;
  input clk;

  wire [9:0]Q;
  wire clk;
  wire [9:0]hcounter;
  wire \hcounter[4]_i_1_n_0 ;
  wire \hcounter[9]_i_3_n_0 ;
  wire hsync;
  wire hsync_INST_0_i_1_n_0;
  wire p_0_in;
  wire rst_n;
  wire vcounter;
  wire \vcounter[0]_i_1_n_0 ;
  wire \vcounter[1]_i_1_n_0 ;
  wire \vcounter[2]_i_1_n_0 ;
  wire \vcounter[3]_i_1_n_0 ;
  wire \vcounter[3]_i_2_n_0 ;
  wire \vcounter[4]_i_1_n_0 ;
  wire \vcounter[5]_i_1_n_0 ;
  wire \vcounter[6]_i_1_n_0 ;
  wire \vcounter[7]_i_1_n_0 ;
  wire \vcounter[8]_i_1_n_0 ;
  wire \vcounter[8]_i_2_n_0 ;
  wire \vcounter[9]_i_2_n_0 ;
  wire \vcounter[9]_i_3_n_0 ;
  wire \vcounter[9]_i_4_n_0 ;
  wire \vcounter[9]_i_5_n_0 ;
  wire [9:0]\vcounter_reg[9]_0 ;
  wire ven;
  wire vsync;
  wire vsync_INST_0_i_1_n_0;
  wire vsync_INST_0_i_2_n_0;

  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT1 #(
    .INIT(2'h1)) 
    \hcounter[0]_i_1 
       (.I0(Q[0]),
        .O(hcounter[0]));
  (* SOFT_HLUTNM = "soft_lutpair8" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \hcounter[1]_i_1 
       (.I0(Q[1]),
        .I1(Q[0]),
        .O(hcounter[1]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \hcounter[2]_i_1 
       (.I0(Q[2]),
        .I1(Q[1]),
        .I2(Q[0]),
        .O(hcounter[2]));
  (* SOFT_HLUTNM = "soft_lutpair6" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \hcounter[3]_i_1 
       (.I0(Q[3]),
        .I1(Q[0]),
        .I2(Q[1]),
        .I3(Q[2]),
        .O(hcounter[3]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \hcounter[4]_i_1 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(\hcounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h0000FFFFFFDF0000)) 
    \hcounter[5]_i_1 
       (.I0(Q[9]),
        .I1(Q[7]),
        .I2(Q[8]),
        .I3(Q[6]),
        .I4(\hcounter[9]_i_3_n_0 ),
        .I5(Q[5]),
        .O(hcounter[5]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \hcounter[6]_i_1 
       (.I0(Q[6]),
        .I1(\hcounter[9]_i_3_n_0 ),
        .I2(Q[5]),
        .O(hcounter[6]));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \hcounter[7]_i_1 
       (.I0(Q[7]),
        .I1(Q[6]),
        .I2(Q[5]),
        .I3(\hcounter[9]_i_3_n_0 ),
        .O(hcounter[7]));
  LUT6 #(
    .INIT(64'h7FFD80007FFF8000)) 
    \hcounter[8]_i_1 
       (.I0(\hcounter[9]_i_3_n_0 ),
        .I1(Q[5]),
        .I2(Q[6]),
        .I3(Q[7]),
        .I4(Q[8]),
        .I5(Q[9]),
        .O(hcounter[8]));
  LUT1 #(
    .INIT(2'h1)) 
    \hcounter[9]_i_1 
       (.I0(rst_n),
        .O(p_0_in));
  LUT6 #(
    .INIT(64'h6AAAAAAAAA8AAAAA)) 
    \hcounter[9]_i_2 
       (.I0(Q[9]),
        .I1(Q[6]),
        .I2(Q[8]),
        .I3(Q[7]),
        .I4(\hcounter[9]_i_3_n_0 ),
        .I5(Q[5]),
        .O(hcounter[9]));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT5 #(
    .INIT(32'h80000000)) 
    \hcounter[9]_i_3 
       (.I0(Q[4]),
        .I1(Q[3]),
        .I2(Q[0]),
        .I3(Q[1]),
        .I4(Q[2]),
        .O(\hcounter[9]_i_3_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[0]),
        .Q(Q[0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[1]),
        .Q(Q[1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[2]),
        .Q(Q[2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[3]),
        .Q(Q[3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[4] 
       (.C(clk),
        .CE(1'b1),
        .D(\hcounter[4]_i_1_n_0 ),
        .Q(Q[4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[5] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[5]),
        .Q(Q[5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[6] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[6]),
        .Q(Q[6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[7] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[7]),
        .Q(Q[7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[8] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[8]),
        .Q(Q[8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \hcounter_reg[9] 
       (.C(clk),
        .CE(1'b1),
        .D(hcounter[9]),
        .Q(Q[9]),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'hBFBFBFFFFFBFBFBF)) 
    hsync_INST_0
       (.I0(Q[8]),
        .I1(Q[7]),
        .I2(Q[9]),
        .I3(Q[6]),
        .I4(Q[5]),
        .I5(hsync_INST_0_i_1_n_0),
        .O(hsync));
  LUT3 #(
    .INIT(8'h1F)) 
    hsync_INST_0_i_1
       (.I0(Q[2]),
        .I1(Q[3]),
        .I2(Q[4]),
        .O(hsync_INST_0_i_1_n_0));
  LUT6 #(
    .INIT(64'h00000000FFFFFFDF)) 
    \vcounter[0]_i_1 
       (.I0(\vcounter[9]_i_5_n_0 ),
        .I1(\vcounter_reg[9]_0 [1]),
        .I2(\vcounter_reg[9]_0 [3]),
        .I3(\vcounter_reg[9]_0 [4]),
        .I4(\vcounter_reg[9]_0 [5]),
        .I5(\vcounter_reg[9]_0 [0]),
        .O(\vcounter[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \vcounter[1]_i_1 
       (.I0(\vcounter_reg[9]_0 [1]),
        .I1(\vcounter_reg[9]_0 [0]),
        .O(\vcounter[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT5 #(
    .INIT(32'h6A6C6A6A)) 
    \vcounter[2]_i_1 
       (.I0(\vcounter_reg[9]_0 [2]),
        .I1(\vcounter_reg[9]_0 [0]),
        .I2(\vcounter_reg[9]_0 [1]),
        .I3(\vcounter[3]_i_2_n_0 ),
        .I4(\vcounter[9]_i_5_n_0 ),
        .O(\vcounter[2]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h66AAAFA066AAAAAA)) 
    \vcounter[3]_i_1 
       (.I0(\vcounter_reg[9]_0 [3]),
        .I1(\vcounter_reg[9]_0 [2]),
        .I2(\vcounter[3]_i_2_n_0 ),
        .I3(\vcounter_reg[9]_0 [0]),
        .I4(\vcounter_reg[9]_0 [1]),
        .I5(\vcounter[9]_i_5_n_0 ),
        .O(\vcounter[3]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT3 #(
    .INIT(8'hEF)) 
    \vcounter[3]_i_2 
       (.I0(\vcounter_reg[9]_0 [5]),
        .I1(\vcounter_reg[9]_0 [4]),
        .I2(\vcounter_reg[9]_0 [3]),
        .O(\vcounter[3]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h6AAAAAAA)) 
    \vcounter[4]_i_1 
       (.I0(\vcounter_reg[9]_0 [4]),
        .I1(\vcounter_reg[9]_0 [1]),
        .I2(\vcounter_reg[9]_0 [0]),
        .I3(\vcounter_reg[9]_0 [2]),
        .I4(\vcounter_reg[9]_0 [3]),
        .O(\vcounter[4]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h7FFFFFFF80000000)) 
    \vcounter[5]_i_1 
       (.I0(\vcounter_reg[9]_0 [1]),
        .I1(\vcounter_reg[9]_0 [0]),
        .I2(\vcounter_reg[9]_0 [2]),
        .I3(\vcounter_reg[9]_0 [3]),
        .I4(\vcounter_reg[9]_0 [4]),
        .I5(\vcounter_reg[9]_0 [5]),
        .O(\vcounter[5]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \vcounter[6]_i_1 
       (.I0(\vcounter_reg[9]_0 [6]),
        .I1(\vcounter[8]_i_2_n_0 ),
        .O(\vcounter[6]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT3 #(
    .INIT(8'h6A)) 
    \vcounter[7]_i_1 
       (.I0(\vcounter_reg[9]_0 [7]),
        .I1(\vcounter[8]_i_2_n_0 ),
        .I2(\vcounter_reg[9]_0 [6]),
        .O(\vcounter[7]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT4 #(
    .INIT(16'h6AAA)) 
    \vcounter[8]_i_1 
       (.I0(\vcounter_reg[9]_0 [8]),
        .I1(\vcounter_reg[9]_0 [6]),
        .I2(\vcounter[8]_i_2_n_0 ),
        .I3(\vcounter_reg[9]_0 [7]),
        .O(\vcounter[8]_i_1_n_0 ));
  LUT6 #(
    .INIT(64'h8000000000000000)) 
    \vcounter[8]_i_2 
       (.I0(\vcounter_reg[9]_0 [5]),
        .I1(\vcounter_reg[9]_0 [4]),
        .I2(\vcounter_reg[9]_0 [3]),
        .I3(\vcounter_reg[9]_0 [2]),
        .I4(\vcounter_reg[9]_0 [0]),
        .I5(\vcounter_reg[9]_0 [1]),
        .O(\vcounter[8]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000040000000000)) 
    \vcounter[9]_i_1 
       (.I0(Q[5]),
        .I1(\hcounter[9]_i_3_n_0 ),
        .I2(Q[6]),
        .I3(Q[8]),
        .I4(Q[7]),
        .I5(Q[9]),
        .O(vcounter));
  LUT6 #(
    .INIT(64'hD2D2D2D2D200D2D2)) 
    \vcounter[9]_i_2 
       (.I0(vsync_INST_0_i_2_n_0),
        .I1(\vcounter[9]_i_3_n_0 ),
        .I2(\vcounter_reg[9]_0 [9]),
        .I3(\vcounter[9]_i_4_n_0 ),
        .I4(\vcounter[9]_i_5_n_0 ),
        .I5(\vcounter_reg[9]_0 [0]),
        .O(\vcounter[9]_i_2_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT5 #(
    .INIT(32'h7FFFFFFF)) 
    \vcounter[9]_i_3 
       (.I0(\vcounter_reg[9]_0 [1]),
        .I1(\vcounter_reg[9]_0 [0]),
        .I2(\vcounter_reg[9]_0 [2]),
        .I3(\vcounter_reg[9]_0 [3]),
        .I4(\vcounter_reg[9]_0 [4]),
        .O(\vcounter[9]_i_3_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair7" *) 
  LUT4 #(
    .INIT(16'hFFFB)) 
    \vcounter[9]_i_4 
       (.I0(\vcounter_reg[9]_0 [1]),
        .I1(\vcounter_reg[9]_0 [3]),
        .I2(\vcounter_reg[9]_0 [4]),
        .I3(\vcounter_reg[9]_0 [5]),
        .O(\vcounter[9]_i_4_n_0 ));
  LUT5 #(
    .INIT(32'h00040000)) 
    \vcounter[9]_i_5 
       (.I0(\vcounter_reg[9]_0 [6]),
        .I1(\vcounter_reg[9]_0 [9]),
        .I2(\vcounter_reg[9]_0 [8]),
        .I3(\vcounter_reg[9]_0 [7]),
        .I4(\vcounter_reg[9]_0 [2]),
        .O(\vcounter[9]_i_5_n_0 ));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[0] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[0]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [0]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[1] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[1]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [1]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[2] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[2]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [2]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[3] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[3]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [3]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[4] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[4]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [4]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[5] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[5]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [5]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[6] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[6]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [6]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[7] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[7]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [7]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[8] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[8]_i_1_n_0 ),
        .Q(\vcounter_reg[9]_0 [8]),
        .R(p_0_in));
  FDRE #(
    .INIT(1'b0)) 
    \vcounter_reg[9] 
       (.C(clk),
        .CE(vcounter),
        .D(\vcounter[9]_i_2_n_0 ),
        .Q(\vcounter_reg[9]_0 [9]),
        .R(p_0_in));
  LUT6 #(
    .INIT(64'h0000050000001500)) 
    ven_INST_0
       (.I0(vsync_INST_0_i_2_n_0),
        .I1(Q[7]),
        .I2(Q[9]),
        .I3(rst_n),
        .I4(\vcounter_reg[9]_0 [9]),
        .I5(Q[8]),
        .O(ven));
  LUT6 #(
    .INIT(64'hFFFEFFFFFFFFFFFF)) 
    vsync_INST_0
       (.I0(vsync_INST_0_i_1_n_0),
        .I1(\vcounter_reg[9]_0 [4]),
        .I2(\vcounter_reg[9]_0 [9]),
        .I3(\vcounter_reg[9]_0 [0]),
        .I4(\vcounter_reg[9]_0 [1]),
        .I5(vsync_INST_0_i_2_n_0),
        .O(vsync));
  LUT2 #(
    .INIT(4'h7)) 
    vsync_INST_0_i_1
       (.I0(\vcounter_reg[9]_0 [2]),
        .I1(\vcounter_reg[9]_0 [3]),
        .O(vsync_INST_0_i_1_n_0));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT4 #(
    .INIT(16'h8000)) 
    vsync_INST_0_i_2
       (.I0(\vcounter_reg[9]_0 [6]),
        .I1(\vcounter_reg[9]_0 [8]),
        .I2(\vcounter_reg[9]_0 [5]),
        .I3(\vcounter_reg[9]_0 [7]),
        .O(vsync_INST_0_i_2_n_0));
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
