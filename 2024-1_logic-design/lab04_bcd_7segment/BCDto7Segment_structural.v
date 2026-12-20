
module BCDto7segment_structural(
	input [3:0] bcd,
	output [6:0] seg
	);
	
	
	assign seg[6] = (bcd[1]) | (bcd[3]) | ((~bcd[2])&(~bcd[0])) | (bcd[2]&bcd[0]);
	assign seg[5] = (~bcd[2]) | ((~bcd[1])&(~bcd[0])) | (bcd[1]&bcd[0]);
	assign seg[4] = (~bcd[1]) | bcd[0] | bcd[2];
	assign seg[3] = bcd[3] | ((~bcd[2])&(~bcd[0])) | ((~bcd[2])&(bcd[1])) | ((bcd[1])&(~bcd[0])) | ((bcd[2])&(~bcd[1])&(bcd[0]));
	assign seg[2] = ((~bcd[2])&(~bcd[0])) | ((bcd[1])&(~bcd[0]));
	assign seg[1] = bcd[3] | ((~bcd[1])&(~bcd[0])) | ((bcd[2])&(~bcd[0])) | ((bcd[2])&(~bcd[1]));
	assign seg[0] = bcd[3] | ((~bcd[2])&(bcd[1])) | ((bcd[1])&(~bcd[0])) | ((bcd[2])&(~bcd[1]));
	
	/*
	
	assign seg[6] = (bcd[1]) | (bcd[2]) | ((bcd[3])&(bcd[0])); 
	assign seg[5] = ((~bcd[1])&(~bcd[0])) | ((bcd[2])&(bcd[1])&(bcd[0])) | (bcd[3]); 
	assign seg[4] = ((~bcd[2])&(~bcd[1])&(~bcd[0])) | ((bcd[2])&(~bcd[1])&bcd[0]) | ((bcd[2])&(bcd[1])&(~bcd[0])) | (bcd[3]) ; 
	assign seg[3] = ((~bcd[3])&(~bcd[2])&(~bcd[1])&(~bcd[0])) | ((bcd[2])&(bcd[0])) | (bcd[3]); 
	assign seg[2] = ((~bcd[2])&(~bcd[1])&(~bcd[0])) | ((bcd[2])&(bcd[0])) | (bcd[3]); 
	assign seg[1] = ((bcd[2])&(~bcd[0])) | ((~bcd[1])&(~bcd[0])) | (bcd[3]) ; 
	assign seg[0] = (~bcd[3])&(~bcd[2]); 
	*/ 

	endmodule
	