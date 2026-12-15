// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec 15 17:19:37 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_reg5_gen_0_0_sim_netlist.v
// Design      : part_1_reg5_gen_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "part_1_reg5_gen_0_0,reg5_gen,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "reg5_gen,Vivado 2020.2" *) 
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
    data,
    ready,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    addrx,
    addry);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input [4:0]module_x;
  input [4:0]module_y;
  input [2:0]n;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [3:0]VGA_B;
  input reserved;
  input data;
  input ready;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  output [4:0]addrx;
  output [4:0]addry;

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire data;
  wire [4:0]module_x;
  wire [4:0]module_y;
  wire [2:0]n;
  wire [3:0]out_VGA_B;
  wire [3:0]out_VGA_G;
  wire [3:0]out_VGA_R;
  wire ready;
  wire reserved;
  wire rst_n;

  assign addrx[4:0] = module_x;
  assign addry[4:0] = module_y;
  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg5_gen U0
       (.VGA_B(VGA_B),
        .VGA_G(VGA_G),
        .VGA_R(VGA_R),
        .clk(clk),
        .data(data),
        .n(n),
        .out_VGA_B(out_VGA_B),
        .out_VGA_G(out_VGA_G),
        .out_VGA_R(out_VGA_R),
        .ready(ready),
        .reserved(reserved),
        .rst_n(rst_n));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_reg5_gen
   (out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    clk,
    rst_n,
    VGA_G,
    VGA_R,
    VGA_B,
    data,
    n,
    ready,
    reserved);
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  input clk;
  input rst_n;
  input [3:0]VGA_G;
  input [3:0]VGA_R;
  input [3:0]VGA_B;
  input data;
  input [2:0]n;
  input ready;
  input reserved;

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire data;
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
  wire \out_VGA_R[0]_i_1_n_0 ;
  wire \out_VGA_R[1]_i_1_n_0 ;
  wire \out_VGA_R[2]_i_1_n_0 ;
  wire \out_VGA_R[3]_i_2_n_0 ;
  wire \out_VGA_R[3]_i_3_n_0 ;
  wire p_0_in;
  wire ready;
  wire reserved;
  wire rst_n;

  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_B[0]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_B[0]),
        .O(\out_VGA_B[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair4" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_B[1]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_B[1]),
        .O(\out_VGA_B[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_B[2]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_B[2]),
        .O(\out_VGA_B[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair5" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_B[3]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_B[3]),
        .O(\out_VGA_B[3]_i_1_n_0 ));
  FDRE \out_VGA_B_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[0]_i_1_n_0 ),
        .Q(out_VGA_B[0]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[1]_i_1_n_0 ),
        .Q(out_VGA_B[1]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[2]_i_1_n_0 ),
        .Q(out_VGA_B[2]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_B[3]_i_1_n_0 ),
        .Q(out_VGA_B[3]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_G[0]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_G[0]),
        .O(\out_VGA_G[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair1" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_G[1]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_G[1]),
        .O(\out_VGA_G[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_G[2]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_G[2]),
        .O(\out_VGA_G[2]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair0" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_G[3]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_G[3]),
        .O(\out_VGA_G[3]_i_1_n_0 ));
  FDRE \out_VGA_G_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[0]_i_1_n_0 ),
        .Q(out_VGA_G[0]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[1]_i_1_n_0 ),
        .Q(out_VGA_G[1]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[2]_i_1_n_0 ),
        .Q(out_VGA_G[2]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_G[3]_i_1_n_0 ),
        .Q(out_VGA_G[3]),
        .R(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_R[0]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_R[0]),
        .O(\out_VGA_R[0]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair2" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_R[1]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_R[1]),
        .O(\out_VGA_R[1]_i_1_n_0 ));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_R[2]_i_1 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_R[2]),
        .O(\out_VGA_R[2]_i_1_n_0 ));
  LUT1 #(
    .INIT(2'h1)) 
    \out_VGA_R[3]_i_1 
       (.I0(rst_n),
        .O(p_0_in));
  (* SOFT_HLUTNM = "soft_lutpair3" *) 
  LUT2 #(
    .INIT(4'h6)) 
    \out_VGA_R[3]_i_2 
       (.I0(\out_VGA_R[3]_i_3_n_0 ),
        .I1(VGA_R[3]),
        .O(\out_VGA_R[3]_i_2_n_0 ));
  LUT6 #(
    .INIT(64'h0000000020000000)) 
    \out_VGA_R[3]_i_3 
       (.I0(data),
        .I1(n[1]),
        .I2(n[0]),
        .I3(n[2]),
        .I4(ready),
        .I5(reserved),
        .O(\out_VGA_R[3]_i_3_n_0 ));
  FDRE \out_VGA_R_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[0]_i_1_n_0 ),
        .Q(out_VGA_R[0]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[1]_i_1_n_0 ),
        .Q(out_VGA_R[1]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[2]_i_1_n_0 ),
        .Q(out_VGA_R[2]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(\out_VGA_R[3]_i_2_n_0 ),
        .Q(out_VGA_R[3]),
        .R(p_0_in));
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
