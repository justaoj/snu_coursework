`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   16:40:58 05/08/2024
// Design Name:   Klingon_behavioral
// Module Name:   Klingon_behavioral_tb.v
// Project Name:  Lab04
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Klingon_behavioral
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Klingon_behavioral_tb;

	// Inputs
	reg [3:0] bcd;

	// Outputs
	wire [6:0] seg;

	// Instantiate the Unit Under Test (UUT)
	Klingon_behavioral uut (
		.bcd(bcd), 
		.seg(seg)
	);

	initial begin
		// Initialize Inputs
		bcd = 4'd0;
		#100;	bcd = 4'd1;
      #100;	bcd = 4'd2;
		#100;	bcd = 4'd3;
		#100;	bcd = 4'd4;
		#100;	bcd = 4'd5;
		#100;	bcd = 4'd6;
		#100;	bcd = 4'd7;
		#100;	bcd = 4'd8;
		#100;	bcd = 4'd9;

	end
      
endmodule

