// Copyright (C) 2024  Intel Corporation. All rights reserved.
// Your use of Intel Corporation's design tools, logic functions 
// and other software and tools, and any partner logic 
// functions, and any output files from any of the foregoing 
// (including device programming or simulation files), and any 
// associated documentation or information are expressly subject 
// to the terms and conditions of the Intel Program License 
// Subscription Agreement, the Intel Quartus Prime License Agreement,
// the Intel FPGA IP License Agreement, or other applicable license
// agreement, including, without limitation, that your use is for
// the sole purpose of programming logic devices manufactured by
// Intel and sold by Intel or its authorized distributors.  Please
// refer to the applicable agreement for further details, at
// https://fpgasoftware.intel.com/eula.

// PROGRAM		"Quartus Prime"
// VERSION		"Version 23.1std.1 Build 993 05/14/2024 SC Standard Edition"
// CREATED		"Sun Dec  8 18:10:09 2024"

module lab12step3(
	RP2,
	RP1,
	RP0,
	RQ2,
	RQ1,
	RQ0,
	WA2,
	WA1,
	WA0,
	WR,
	CLRN,
	CLK,
	sel,
	CTRL,
	LD_DATA,
	PA,
	PB,
	PC,
	PD,
	PE,
	PF,
	PG,
	QA,
	QB,
	QC,
	QD,
	QE,
	QF,
	QG,
	OF,
	COUT
);


input wire	RP2;
input wire	RP1;
input wire	RP0;
input wire	RQ2;
input wire	RQ1;
input wire	RQ0;
input wire	WA2;
input wire	WA1;
input wire	WA0;
input wire	WR;
input wire	CLRN;
input wire	CLK;
input wire	sel;
input wire	CTRL;
input wire	[3:0] LD_DATA;
output wire	PA;
output wire	PB;
output wire	PC;
output wire	PD;
output wire	PE;
output wire	PF;
output wire	PG;
output wire	QA;
output wire	QB;
output wire	QC;
output wire	QD;
output wire	QE;
output wire	QF;
output wire	QG;
output wire	OF;
output wire	COUT;

wire	[3:0] SUM;
wire	[3:0] SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_17;
wire	SYNTHESIZED_WIRE_18;
wire	SYNTHESIZED_WIRE_19;
wire	SYNTHESIZED_WIRE_20;
wire	SYNTHESIZED_WIRE_21;
wire	SYNTHESIZED_WIRE_22;
wire	SYNTHESIZED_WIRE_23;
wire	SYNTHESIZED_WIRE_24;





regfile	b2v_inst(
	.RP2(RP2),
	.RP1(RP1),
	.RP0(RP0),
	.RQ2(RQ2),
	.RQ1(RQ1),
	.RQ0(RQ0),
	.WA2(WA2),
	.WA1(WA1),
	.WA0(WA0),
	.WR(WR),
	.CLRN(CLRN),
	.CLK(CLK),
	.LD_DATA(SYNTHESIZED_WIRE_0),
	.DATAP3(SYNTHESIZED_WIRE_17),
	.DATAP2(SYNTHESIZED_WIRE_19),
	.DATAP1(SYNTHESIZED_WIRE_21),
	.DATAP0(SYNTHESIZED_WIRE_23),
	.DATAQ3(SYNTHESIZED_WIRE_18),
	.DATAQ2(SYNTHESIZED_WIRE_20),
	.DATAQ1(SYNTHESIZED_WIRE_22),
	.DATAQ0(SYNTHESIZED_WIRE_24));


lab07p1	b2v_inst1224(
	.X3(SYNTHESIZED_WIRE_17),
	.Y3(SYNTHESIZED_WIRE_18),
	.X2(SYNTHESIZED_WIRE_19),
	.Y2(SYNTHESIZED_WIRE_20),
	.X1(SYNTHESIZED_WIRE_21),
	.Y1(SYNTHESIZED_WIRE_22),
	.X0(SYNTHESIZED_WIRE_23),
	.Y0(SYNTHESIZED_WIRE_24),
	.Control(CTRL),
	.Overflow(OF),
	.S3(SUM[3]),
	.Cout(COUT),
	.S2(SUM[2]),
	.S1(SUM[1]),
	.S0(SUM[0]));


seven_seg_decoder	b2v_inst2(
	.P(SYNTHESIZED_WIRE_17),
	.Q(SYNTHESIZED_WIRE_19),
	.R(SYNTHESIZED_WIRE_21),
	.S(SYNTHESIZED_WIRE_23),
	.A(PA),
	.B(PB),
	.C(PC),
	.D(PD),
	.E(PE),
	.F(PF),
	.G(PG));


seven_seg_decoder	b2v_inst3(
	.P(SYNTHESIZED_WIRE_18),
	.Q(SYNTHESIZED_WIRE_20),
	.R(SYNTHESIZED_WIRE_22),
	.S(SYNTHESIZED_WIRE_24),
	.A(QA),
	.B(QB),
	.C(QC),
	.D(QD),
	.E(QE),
	.F(QF),
	.G(QG));


busmux_0	b2v_inst5(
	.sel(sel),
	.dataa(LD_DATA),
	.datab(SUM),
	.result(SYNTHESIZED_WIRE_0));


endmodule

module busmux_0(sel,dataa,datab,result);
/* synthesis black_box */

input sel;
input [3:0] dataa;
input [3:0] datab;
output [3:0] result;

endmodule
