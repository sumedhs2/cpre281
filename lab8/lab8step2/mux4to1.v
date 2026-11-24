module mux4to1(i0,i1,i2,i3,s0,s1,f);
input s0,s1;
	input i0,i1,i2,i3;
	
	output f;
	assign f = ((s0==0 & s1==0)?i0:(s0==1 & s1==0 )?i1:(s0==0 & s1==1)?i2:(s1==1 & s0==1)?i3:1'b0);
endmodule	