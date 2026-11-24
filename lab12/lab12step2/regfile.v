module regfile (
    output DATAP3, DATAP2, DATAP1, DATAP0, 
    output DATAQ3, DATAQ2, DATAQ1, DATAQ0,
    input RP2, RP1, RP0, RQ2, RQ1, RQ0, 
    input WA2, WA1, WA0, WR, CLRN, CLK, 
    input [3:0] LD_DATA
);

    // Wire declarations
    wire [3:0] VALUE0, VALUE1, VALUE2, VALUE3, VALUE4, VALUE5, VALUE6, VALUE7;
    wire [3:0] DATAP, DATAQ;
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

    // 8 4-bit registers
    red4b my_reg0(.IN(LD_DATA), .LOAD(Y0), .CLK(CLK), .OUT(VALUE0), .CLRN(CLRN));
    red4b my_reg1(.IN(LD_DATA), .LOAD(Y1), .CLK(CLK), .OUT(VALUE1), .CLRN(CLRN));
    red4b my_reg2(.IN(LD_DATA), .LOAD(Y2), .CLK(CLK), .OUT(VALUE2), .CLRN(CLRN));
    red4b my_reg3(.IN(LD_DATA), .LOAD(Y3), .CLK(CLK), .OUT(VALUE3), .CLRN(CLRN));
    red4b my_reg4(.IN(LD_DATA), .LOAD(Y4), .CLK(CLK), .OUT(VALUE4), .CLRN(CLRN));
    red4b my_reg5(.IN(LD_DATA), .LOAD(Y5), .CLK(CLK), .OUT(VALUE5), .CLRN(CLRN));
    red4b my_reg6(.IN(LD_DATA), .LOAD(Y6), .CLK(CLK), .OUT(VALUE6), .CLRN(CLRN));
    red4b my_reg7(.IN(LD_DATA), .LOAD(Y7), .CLK(CLK), .OUT(VALUE7), .CLRN(CLRN));

    // Multiplexers for reading data
    // Multiplexers for reading data
    Mux8_4b my_muxP(
        .S({RP2, RP1, RP0}),   // Concatenate RP signals into a 3-bit selector
        .WO(VALUE0), 
        .W1(VALUE1), 
        .W2(VALUE2), 
        .W3(VALUE3), 
        .W4(VALUE4), 
        .W5(VALUE5), 
        .W6(VALUE6), 
        .W7(VALUE7), 
        .F(DATAP)
    );

    Mux8_4b my_muxQ(
        .S({RQ2, RQ1, RQ0}),   // Concatenate RQ signals into a 3-bit selector
        .WO(VALUE0), 
        .W1(VALUE1), 
        .W2(VALUE2), 
        .W3(VALUE3), 
        .W4(VALUE4), 
        .W5(VALUE5), 
        .W6(VALUE6), 
        .W7(VALUE7), 
        .F(DATAQ)
    );


    // Assign 4-bit buses to individual bits
    assign DATAP3 = DATAP[3];
    assign DATAP2 = DATAP[2];
    assign DATAP1 = DATAP[1];
    assign DATAP0 = DATAP[0];

    assign DATAQ3 = DATAQ[3];
    assign DATAQ2 = DATAQ[2];
    assign DATAQ1 = DATAQ[1];
    assign DATAQ0 = DATAQ[0];

endmodule
