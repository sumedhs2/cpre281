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
// CREATED		"Thu Sep 12 16:43:56 2024"

module lab2step2(
	pin_name1,
	pin_name2,
	pin_name3,
	pin_name4
);


input wire	pin_name1;
input wire	pin_name2;
input wire	pin_name3;
output wire	pin_name4;

wire	SYNTHESIZED_WIRE_15;
wire	SYNTHESIZED_WIRE_16;
wire	SYNTHESIZED_WIRE_17;
wire	SYNTHESIZED_WIRE_9;
wire	SYNTHESIZED_WIRE_10;
wire	SYNTHESIZED_WIRE_11;
wire	SYNTHESIZED_WIRE_12;
wire	SYNTHESIZED_WIRE_13;
wire	SYNTHESIZED_WIRE_14;




assign	SYNTHESIZED_WIRE_15 =  ~pin_name1;

assign	SYNTHESIZED_WIRE_16 =  ~pin_name2;

assign	SYNTHESIZED_WIRE_17 =  ~pin_name3;

assign	SYNTHESIZED_WIRE_9 = SYNTHESIZED_WIRE_15 & SYNTHESIZED_WIRE_16 & SYNTHESIZED_WIRE_17;

assign	SYNTHESIZED_WIRE_11 = SYNTHESIZED_WIRE_15 & SYNTHESIZED_WIRE_16 & pin_name3;

assign	SYNTHESIZED_WIRE_10 = SYNTHESIZED_WIRE_15 & pin_name2 & pin_name3;

assign	SYNTHESIZED_WIRE_12 = pin_name1 & SYNTHESIZED_WIRE_16 & SYNTHESIZED_WIRE_17;

assign	SYNTHESIZED_WIRE_13 = pin_name1 & pin_name2 & SYNTHESIZED_WIRE_17;

assign	SYNTHESIZED_WIRE_14 = pin_name1 & pin_name2 & pin_name3;

assign	pin_name4 = SYNTHESIZED_WIRE_9 | SYNTHESIZED_WIRE_10 | SYNTHESIZED_WIRE_11 | SYNTHESIZED_WIRE_12 | SYNTHESIZED_WIRE_13 | SYNTHESIZED_WIRE_14;


endmodule
