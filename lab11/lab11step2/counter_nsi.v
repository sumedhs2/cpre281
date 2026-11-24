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
// CREATED		"Thu Nov 21 14:30:50 2024"

module counter_nsi(
	Q1,
	Q0,
	W,
	Y0,
	Y1
);


input wire	Q1;
input wire	Q0;
input wire	W;
output wire	Y0;
output wire	Y1;

wire	SYNTHESIZED_WIRE_0;
wire	SYNTHESIZED_WIRE_1;




assign	SYNTHESIZED_WIRE_0 = Q1 ^ Q0;

assign	Y0 = SYNTHESIZED_WIRE_0 & W;

assign	Y1 = SYNTHESIZED_WIRE_1 & W;

assign	SYNTHESIZED_WIRE_1 =  ~Q0;


endmodule
