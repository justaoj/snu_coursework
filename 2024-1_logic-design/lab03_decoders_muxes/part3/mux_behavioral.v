`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:35:55 04/24/2024 
// Design Name: 
// Module Name:    mux_behavioral 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module mux_behavioral(
    input [3:0] X,
    input [1:0] C,
    output Y
    );
	 
	 reg out; 
	 
	 assign Y = out; 
	 
	 always @(C,X) begin 
		case (C) 
			2'b00 : out = X[0]; 
			2'b01 : out = X[1]; 
			2'b10 : out = X[2]; 
			2'b11 : out = X[3]; 
		endcase 
	end 
	
endmodule
