`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:32:09 05/29/2024
// Design Name:   TwoDigitCounter
// Module Name:   TDC_tb.v
// Project Name:  lab07
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: TwoDigitCounter
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module TDC_tb;

	// Inputs
	reg reset;
	reg clk;

	// Outputs
	wire [6:0] ten;
	wire [6:0] one;

	// Instantiate the Unit Under Test (UUT)
	TDC uut (
		.reset(reset), 
		.clk(clk), 
		.ten(ten), 
		.one(one)
	);

	always #10 clk = ~clk; 

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 1;
		
		#10 
		reset= 0;
		#1000;
		$finish;
	end
      
endmodule
