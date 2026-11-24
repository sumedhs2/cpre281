module miniproject(W,X,Y,Z,B);
	input W,X,Y,Z;
	output B;
	assign B= ((~W&~X&Y&~Z)|(X&~Y&Z)|(W&Y&Z));
	
endmodule