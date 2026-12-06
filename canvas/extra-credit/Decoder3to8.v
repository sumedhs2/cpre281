module Decoder3to8 (input EN, W2, W1, WO, output YO, Y1, Y2, Y3, Y4, Y5, Y6, Y7);
  assign YO = EN & ~W2 & ~W1 & ~WO;
  assign Y1 = EN & ~W2 & ~W1 & WO;
  assign Y2 = EN & ~W2 & W1 & ~WO;
  assign Y3 = EN & ~W2 & W1 & WO;
  assign Y4 = EN & W2 & ~W1 & ~WO;
  assign Y5 = EN & W2 & ~W1 & WO;
  assign Y6 = EN & W2 & W1 & ~WO;
  assign Y7 = EN & W2 & W1 & WO;
endmodule