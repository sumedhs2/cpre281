module regfile (
    output [5:0] DATAP, DATAQ, // 6-bit output buses for data ports
    input RP2, RP1, RP0, RQ2, RQ1, RQ0, 
    input WA2, WA1, WA0, WR, CLRN, CLK, 
    input [5:0] LD_DATA // 6-bit input for data load
);

    // Wire declarations for 6-bit registers
    wire [5:0] VALUE0, VALUE1, VALUE2, VALUE3, VALUE4, VALUE5, VALUE6, VALUE7;
    wire Y0, Y1, Y2, Y3, Y4, Y5, Y6, Y7;

    // Decoder instantiation
    Decoder3to8 my_decoder(
        .EN(WR), 
        .W2(WA2), 
        .W1(WA1), 
        .WO(WA0), 
        .YO(Y0), 
        .Y1(Y1), 
        .Y2(Y2), 
        .Y3(Y3), 
        .Y4(Y4), 
        .Y5(Y5), 
        .Y6(Y6), 
        .Y7(Y7)
    );

    // 8 6-bit registers
    reg4b my_reg0(.IN(LD_DATA), .LOAD(Y0), .CLK(CLK), .OUT(VALUE0), .CLRN(CLRN));
    reg4b my_reg1(.IN(LD_DATA), .LOAD(Y1), .CLK(CLK), .OUT(VALUE1), .CLRN(CLRN));
    reg4b my_reg2(.IN(LD_DATA), .LOAD(Y2), .CLK(CLK), .OUT(VALUE2), .CLRN(CLRN));
    reg4b my_reg3(.IN(LD_DATA), .LOAD(Y3), .CLK(CLK), .OUT(VALUE3), .CLRN(CLRN));
    reg4b my_reg4(.IN(LD_DATA), .LOAD(Y4), .CLK(CLK), .OUT(VALUE4), .CLRN(CLRN));
    reg4b my_reg5(.IN(LD_DATA), .LOAD(Y5), .CLK(CLK), .OUT(VALUE5), .CLRN(CLRN));
    reg4b my_reg6(.IN(LD_DATA), .LOAD(Y6), .CLK(CLK), .OUT(VALUE6), .CLRN(CLRN));
    reg4b my_reg7(.IN(LD_DATA), .LOAD(Y7), .CLK(CLK), .OUT(VALUE7), .CLRN(CLRN));

    // Multiplexers for reading data (using the 6-bit Mux)
    Mux8_6b my_muxP(
        .S2(RP2), 
        .S1(RP1), 
        .SO(RP0), 
        .WO(VALUE0), 
        .W1(VALUE1), 
        .W2(VALUE2), 
        .W3(VALUE3), 
        .W4(VALUE4), 
        .W5(VALUE5), 
        .W6(VALUE6), 
        .W7(VALUE7), 
        .F(DATAP) // 6-bit wide output
    );

    Mux8_6b my_muxQ(
        .S2(RQ2), 
        .S1(RQ1), 
        .SO(RQ0), 
        .WO(VALUE0), 
        .W1(VALUE1), 
        .W2(VALUE2), 
        .W3(VALUE3), 
        .W4(VALUE4), 
        .W5(VALUE5), 
        .W6(VALUE6), 
        .W7(VALUE7), 
        .F(DATAQ) // 6-bit wide output
    );

endmodule
