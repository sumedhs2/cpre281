module Mux8_6b (
    input S2, input S1, input SO,
    input [5:0] WO, W1, W2, W3, W4, W5, W6, W7,
    output [5:0] F
);

    assign F = (S2 & ~S1 & ~SO) ? WO :
               (~S2 & S1 & ~SO) ? W1 :
               (S2 & S1 & ~SO) ? W2 :
               (~S2 & ~S1 & SO) ? W3 :
               (S2 & ~S1 & SO) ? W4 :
               (~S2 & S1 & SO) ? W5 :
               (S2 & S1 & SO) ? W6 :
               (~S2 & ~S1 & ~SO) ? W7 :
               6'b000000; // Default case for 6 bits

endmodule
