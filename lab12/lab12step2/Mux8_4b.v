module Mux8_4b (
    input [2:0] S,                // 3-bit selector
    input [3:0] WO, W1, W2, W3, W4, W5, W6, W7, // 4-bit registers
    output reg [3:0] F            // Selected output
);

    always @(*) begin
        case (S)
            3'b000: F = WO;
            3'b001: F = W1;
            3'b010: F = W2;
            3'b011: F = W3;
            3'b100: F = W4;
            3'b101: F = W5;
            3'b110: F = W6;
            3'b111: F = W7;
            default: F = 4'b0000; // Default case (should not occur)
        endcase
    end
endmodule
