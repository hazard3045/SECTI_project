// Copyright 1986-2020 Xilinx, Inc. All Rights Reserved.
// --------------------------------------------------------------------------------
// Tool Version: Vivado v.2020.2 (lin64) Build 3064766 Wed Nov 18 09:12:47 MST 2020
// Date        : Tue Dec  8 14:31:08 2026
// Host        : fl-tp-br-521 running 64-bit Ubuntu 26.04.1 LTS
// Command     : write_verilog -force -mode funcsim -rename_top decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix -prefix
//               decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_ part_1_prime_0_0_sim_netlist.v
// Design      : part_1_prime_0_0
// Purpose     : This verilog netlist is a functional simulation representation of the design and should not be modified
//               or synthesized. This netlist cannot be used for SDF annotated simulation.
// Device      : xc7z020clg484-1
// --------------------------------------------------------------------------------
`timescale 1 ps / 1 ps

(* CHECK_LICENSE_TYPE = "part_1_prime_0_0,prime,{}" *) (* downgradeipidentifiedwarnings = "yes" *) (* ip_definition_source = "module_ref" *) 
(* x_core_info = "prime,Vivado 2020.2" *) 
(* NotValidForBitStream *)
module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix
   (clk,
    rst_n,
    hsync,
    vsync,
    VGA_R,
    VGA_G,
    VGA_B,
    out_hsync,
    out_vsync,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B);
  (* x_interface_info = "xilinx.com:signal:clock:1.0 clk CLK" *) (* x_interface_parameter = "XIL_INTERFACENAME clk, FREQ_HZ 25000000, FREQ_TOLERANCE_HZ 0, PHASE 0.0, CLK_DOMAIN /clk_wiz_0_clk_out1, INSERT_VIP 0" *) input clk;
  (* x_interface_info = "xilinx.com:signal:reset:1.0 rst_n RST" *) (* x_interface_parameter = "XIL_INTERFACENAME rst_n, POLARITY ACTIVE_LOW, INSERT_VIP 0" *) input rst_n;
  input hsync;
  input vsync;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [3:0]VGA_B;
  output out_hsync;
  output out_vsync;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire hsync;
  wire [3:0]out_VGA_B;
  wire [3:0]out_VGA_G;
  wire [3:0]out_VGA_R;
  wire out_hsync;
  wire out_vsync;
  wire rst_n;
  wire vsync;

  decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime U0
       (.VGA_B(VGA_B),
        .VGA_G(VGA_G),
        .VGA_R(VGA_R),
        .clk(clk),
        .hsync(hsync),
        .out_VGA_B(out_VGA_B),
        .out_VGA_G(out_VGA_G),
        .out_VGA_R(out_VGA_R),
        .out_hsync(out_hsync),
        .out_vsync(out_vsync),
        .rst_n(rst_n),
        .vsync(vsync));
endmodule

module decalper_eb_ot_sdeen_pot_pi_dehcac_xnilix_prime
   (out_hsync,
    out_vsync,
    out_VGA_R,
    out_VGA_G,
    out_VGA_B,
    rst_n,
    clk,
    hsync,
    vsync,
    VGA_R,
    VGA_G,
    VGA_B);
  output out_hsync;
  output out_vsync;
  output [3:0]out_VGA_R;
  output [3:0]out_VGA_G;
  output [3:0]out_VGA_B;
  input rst_n;
  input clk;
  input hsync;
  input vsync;
  input [3:0]VGA_R;
  input [3:0]VGA_G;
  input [3:0]VGA_B;

  wire [3:0]VGA_B;
  wire [3:0]VGA_G;
  wire [3:0]VGA_R;
  wire clk;
  wire \delay_hsync_reg_n_0_[0] ;
  wire [2:2]delay_vsync;
  wire \delay_vsync_reg_n_0_[0] ;
  wire hsync;
  wire [3:0]out_VGA_B;
  wire [3:0]out_VGA_G;
  wire [3:0]out_VGA_R;
  wire out_hsync;
  wire out_vsync;
  wire p_0_in;
  wire p_1_in;
  wire rst_n;
  wire vsync;

  FDRE #(
    .INIT(1'b1)) 
    \delay_hsync_reg[0] 
       (.C(clk),
        .CE(rst_n),
        .D(hsync),
        .Q(\delay_hsync_reg_n_0_[0] ),
        .R(1'b0));
  (* srl_bus_name = "\U0/delay_hsync_reg " *) 
  (* srl_name = "\U0/delay_hsync_reg[2]_srl2 " *) 
  SRL16E #(
    .INIT(16'h0003)) 
    \delay_hsync_reg[2]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(rst_n),
        .CLK(clk),
        .D(\delay_hsync_reg_n_0_[0] ),
        .Q(p_1_in));
  FDRE #(
    .INIT(1'b1)) 
    \delay_vsync_reg[0] 
       (.C(clk),
        .CE(rst_n),
        .D(vsync),
        .Q(\delay_vsync_reg_n_0_[0] ),
        .R(1'b0));
  (* srl_bus_name = "\U0/delay_vsync_reg " *) 
  (* srl_name = "\U0/delay_vsync_reg[2]_srl2 " *) 
  SRL16E #(
    .INIT(16'h0003)) 
    \delay_vsync_reg[2]_srl2 
       (.A0(1'b1),
        .A1(1'b0),
        .A2(1'b0),
        .A3(1'b0),
        .CE(rst_n),
        .CLK(clk),
        .D(\delay_vsync_reg_n_0_[0] ),
        .Q(delay_vsync));
  FDRE \out_VGA_B_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_B[0]),
        .Q(out_VGA_B[0]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_B[1]),
        .Q(out_VGA_B[1]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_B[2]),
        .Q(out_VGA_B[2]),
        .R(p_0_in));
  FDRE \out_VGA_B_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_B[3]),
        .Q(out_VGA_B[3]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_G[0]),
        .Q(out_VGA_G[0]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_G[1]),
        .Q(out_VGA_G[1]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_G[2]),
        .Q(out_VGA_G[2]),
        .R(p_0_in));
  FDRE \out_VGA_G_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_G[3]),
        .Q(out_VGA_G[3]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[0] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_R[0]),
        .Q(out_VGA_R[0]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[1] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_R[1]),
        .Q(out_VGA_R[1]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[2] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_R[2]),
        .Q(out_VGA_R[2]),
        .R(p_0_in));
  FDRE \out_VGA_R_reg[3] 
       (.C(clk),
        .CE(1'b1),
        .D(VGA_R[3]),
        .Q(out_VGA_R[3]),
        .R(p_0_in));
  LUT1 #(
    .INIT(2'h1)) 
    out_hsync_i_1
       (.I0(rst_n),
        .O(p_0_in));
  FDSE out_hsync_reg
       (.C(clk),
        .CE(1'b1),
        .D(p_1_in),
        .Q(out_hsync),
        .S(p_0_in));
  FDSE out_vsync_reg
       (.C(clk),
        .CE(1'b1),
        .D(delay_vsync),
        .Q(out_vsync),
        .S(p_0_in));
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
