`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   18:54:40 05/29/2024
// Design Name:   counter
// Module Name:   counter_tb.v
// Project Name:  lab07
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: counter
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module counter_tb;

	// Inputs
	reg reset;
	reg clk;

	// Outputs
	wire [6:0] cnt;

	// Instantiate the Unit Under Test (UUT)
	counter uut (
		.reset(reset), 
		.clk(clk), 
		.cnt(cnt)
);
	
	always #10 clk = ~clk; 

	initial begin
		// Initialize Inputs
		clk = 0;
		reset = 1;
		#10
		reset = 0;
		#110 
		reset= 1;
		#10 
		reset = 0; 
		#200;
		$finish;
	end
      
endmodule
