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
// CREATED		"Thu Nov 14 14:58:36 2024"

module lab10step2b(
	CLRN,
	Clock,
	Enable,
	Q4,
	Q3,
	Q2,
	Q1,
	Q0
);


input wire	CLRN;
input wire	Clock;
input wire	Enable;
output reg	Q4;
output wire	Q3;
output wire	Q2;
output wire	Q1;
output wire	Q0;

wire	SYNTHESIZED_WIRE_10;
reg	SYNTHESIZED_WIRE_11;
wire	SYNTHESIZED_WIRE_12;
wire	SYNTHESIZED_WIRE_13;
reg	TFF_inst1;
reg	TFF_inst2;
wire	SYNTHESIZED_WIRE_8;
reg	TFF_inst3;

assign	Q3 = TFF_inst3;
assign	Q2 = TFF_inst2;
assign	Q1 = TFF_inst1;
assign	Q0 = SYNTHESIZED_WIRE_11;
assign	SYNTHESIZED_WIRE_10 = 1;




always@(posedge Clock or negedge CLRN or negedge SYNTHESIZED_WIRE_10)
begin
if (!CLRN)
	begin
	SYNTHESIZED_WIRE_11 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_10)
	begin
	SYNTHESIZED_WIRE_11 <= 1;
	end
else
	SYNTHESIZED_WIRE_11 <= SYNTHESIZED_WIRE_11 ^ Enable;
end


always@(posedge Clock or negedge CLRN or negedge SYNTHESIZED_WIRE_10)
begin
if (!CLRN)
	begin
	TFF_inst1 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_10)
	begin
	TFF_inst1 <= 1;
	end
else
	TFF_inst1 <= TFF_inst1 ^ SYNTHESIZED_WIRE_11;
end


always@(posedge Clock or negedge CLRN or negedge SYNTHESIZED_WIRE_10)
begin
if (!CLRN)
	begin
	TFF_inst2 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_10)
	begin
	TFF_inst2 <= 1;
	end
else
	TFF_inst2 <= TFF_inst2 ^ SYNTHESIZED_WIRE_12;
end


always@(posedge Clock or negedge CLRN or negedge SYNTHESIZED_WIRE_10)
begin
if (!CLRN)
	begin
	TFF_inst3 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_10)
	begin
	TFF_inst3 <= 1;
	end
else
	TFF_inst3 <= TFF_inst3 ^ SYNTHESIZED_WIRE_13;
end


assign	SYNTHESIZED_WIRE_12 = SYNTHESIZED_WIRE_11 & TFF_inst1;

assign	SYNTHESIZED_WIRE_13 = SYNTHESIZED_WIRE_12 & TFF_inst2;


always@(posedge Clock or negedge CLRN or negedge SYNTHESIZED_WIRE_10)
begin
if (!CLRN)
	begin
	Q4 <= 0;
	end
else
if (!SYNTHESIZED_WIRE_10)
	begin
	Q4 <= 1;
	end
else
	Q4 <= Q4 ^ SYNTHESIZED_WIRE_8;
end

assign	SYNTHESIZED_WIRE_8 = SYNTHESIZED_WIRE_13 & TFF_inst3;


endmodule
