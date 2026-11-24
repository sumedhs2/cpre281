module mux4to1(w0,w1,w2,w3,s,f);
	input w0,w1,w2,w3;
	input[1:0]s;
	output f;
	assign f = ((s==2'b00)?w0:(s==2'b01)?w1:(s==2'b10)?w2:(s==2'b11)?w3:1'b0);
endmodule		