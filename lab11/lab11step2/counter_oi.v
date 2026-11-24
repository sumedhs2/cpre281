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
// CREATED		"Thu Nov 21 15:09:35 2024"

module counter_oi(
	clk,
	w,
	Z2,
	Z1,
	Z0
);


input wire	clk;
input wire	w;
output wire	Z2;
output wire	Z1;
output wire	Z0;

wire	SYNTHESIZED_WIRE_41;
wire	SYNTHESIZED_WIRE_42;
wire	SYNTHESIZED_WIRE_2;
reg	SYNTHESIZED_WIRE_43;
wire	SYNTHESIZED_WIRE_44;
reg	SYNTHESIZED_WIRE_45;
wire	SYNTHESIZED_WIRE_46;
wire	SYNTHESIZED_WIRE_47;
reg	SYNTHESIZED_WIRE_48;
wire	SYNTHESIZED_WIRE_49;
wire	SYNTHESIZED_WIRE_18;
wire	SYNTHESIZED_WIRE_20;
wire	SYNTHESIZED_WIRE_21;
wire	SYNTHESIZED_WIRE_22;
wire	SYNTHESIZED_WIRE_23;
wire	SYNTHESIZED_WIRE_28;
wire	SYNTHESIZED_WIRE_32;
wire	SYNTHESIZED_WIRE_33;
wire	SYNTHESIZED_WIRE_34;
wire	SYNTHESIZED_WIRE_35;
wire	SYNTHESIZED_WIRE_36;
wire	SYNTHESIZED_WIRE_37;

assign	Z2 = SYNTHESIZED_WIRE_43;
assign	Z1 = SYNTHESIZED_WIRE_48;
assign	Z0 = SYNTHESIZED_WIRE_45;
assign	SYNTHESIZED_WIRE_41 = 1;




clock_generator	b2v_inst(
	.CLK_IN(clk),
	.CLK_OUT(SYNTHESIZED_WIRE_42));


always@(posedge SYNTHESIZED_WIRE_42 or negedge SYNTHESIZED_WIRE_41 or negedge SYNTHESIZED_WIRE_41)
begin
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_43 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_43 <= 1;
	end
else
	begin
	SYNTHESIZED_WIRE_43 <= SYNTHESIZED_WIRE_2;
	end
end

assign	SYNTHESIZED_WIRE_33 = SYNTHESIZED_WIRE_43 & SYNTHESIZED_WIRE_44 & SYNTHESIZED_WIRE_45 & SYNTHESIZED_WIRE_46;

assign	SYNTHESIZED_WIRE_37 = SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_48 & SYNTHESIZED_WIRE_49;

assign	SYNTHESIZED_WIRE_35 = SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_44 & SYNTHESIZED_WIRE_45 & w;

assign	SYNTHESIZED_WIRE_36 = SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_48 & SYNTHESIZED_WIRE_45 & SYNTHESIZED_WIRE_46;

assign	SYNTHESIZED_WIRE_23 = SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_46 & SYNTHESIZED_WIRE_45;

assign	SYNTHESIZED_WIRE_21 = SYNTHESIZED_WIRE_43 & SYNTHESIZED_WIRE_44 & SYNTHESIZED_WIRE_49 & w;

assign	SYNTHESIZED_WIRE_49 =  ~SYNTHESIZED_WIRE_45;

assign	SYNTHESIZED_WIRE_44 =  ~SYNTHESIZED_WIRE_48;

assign	SYNTHESIZED_WIRE_47 =  ~SYNTHESIZED_WIRE_43;


always@(posedge SYNTHESIZED_WIRE_42 or negedge SYNTHESIZED_WIRE_41 or negedge SYNTHESIZED_WIRE_41)
begin
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_48 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_48 <= 1;
	end
else
	begin
	SYNTHESIZED_WIRE_48 <= SYNTHESIZED_WIRE_18;
	end
end

assign	SYNTHESIZED_WIRE_46 =  ~w;

assign	SYNTHESIZED_WIRE_28 = SYNTHESIZED_WIRE_20 | SYNTHESIZED_WIRE_21 | SYNTHESIZED_WIRE_22 | SYNTHESIZED_WIRE_23;

assign	SYNTHESIZED_WIRE_22 = SYNTHESIZED_WIRE_43 & SYNTHESIZED_WIRE_44 & SYNTHESIZED_WIRE_45 & SYNTHESIZED_WIRE_46;


always@(posedge SYNTHESIZED_WIRE_42 or negedge SYNTHESIZED_WIRE_41 or negedge SYNTHESIZED_WIRE_41)
begin
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_45 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_41)
	begin
	SYNTHESIZED_WIRE_45 <= 1;
	end
else
	begin
	SYNTHESIZED_WIRE_45 <= SYNTHESIZED_WIRE_28;
	end
end

assign	SYNTHESIZED_WIRE_20 = SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_49 & w;

assign	SYNTHESIZED_WIRE_2 = SYNTHESIZED_WIRE_32 | SYNTHESIZED_WIRE_33 | SYNTHESIZED_WIRE_34;

assign	SYNTHESIZED_WIRE_18 = SYNTHESIZED_WIRE_35 | SYNTHESIZED_WIRE_36 | SYNTHESIZED_WIRE_37;


assign	SYNTHESIZED_WIRE_34 = SYNTHESIZED_WIRE_43 & SYNTHESIZED_WIRE_44 & SYNTHESIZED_WIRE_49;

assign	SYNTHESIZED_WIRE_32 = SYNTHESIZED_WIRE_45 & w & SYNTHESIZED_WIRE_47 & SYNTHESIZED_WIRE_48;


endmodule
