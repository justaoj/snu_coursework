`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:44:58 05/08/2024
// Design Name:   RippleCarryAdder
// Module Name:   RippleCarryAdder_tb.v
// Project Name:  Lab05
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: RippleCarryAdder
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module RippleCarryAdder_tb;

	// Inputs
	reg a1;
	reg a0;
	reg b1;
	reg b0;
	reg c0;

	// Outputs
	wire s1;
	wire s0;
	wire c2;

	// Instantiate the Unit Under Test (UUT)
	RippleCarryAdder uut (
		.a1(a1), 
		.a0(a0), 
		.b1(b1), 
		.b0(b0), 
		.c0(c0), 
		.s1(s1), 
		.s0(s0), 
		.c2(c2)
	);

	initial begin
		// Initialize Inputs
		a1 = 0; a0 = 0; b1 = 0; b0 = 0; c0 = 0;
		#30;
		
		a1 = 0; a0 = 0; b1 = 0; b0 = 1; c0 = 0;
		#30;
		
		a1 = 0; a0 = 0; b1 = 1; b0 = 0; c0 = 0;
		#30;
		
		a1 = 0; a0 = 0; b1 = 1; b0 = 1; c0 = 0;
		#30;
		
		a1 = 0; a0 = 0; b1 = 0; b0 = 0; c0 = 1;
		#30;
		
		a1 = 0; a0 = 0; b1 = 0; b0 = 1; c0 = 1;
		#30;
		
		a1 = 0; a0 = 0; b1 = 1; b0 = 0; c0 = 1;
		#30;
		
		a1 = 0; a0 = 0; b1 = 1; b0 = 1; c0 = 1;
		#30;
		
		//
		
		a1 = 0; a0 = 1; b1 = 0; b0 = 0; c0 = 0;
		#30;
		
		a1 = 0; a0 = 1; b1 = 0; b0 = 1; c0 = 0;
		#30;
		
		a1 = 0; a0 = 1; b1 = 1; b0 = 0; c0 = 0;
		#30;
		
		a1 = 0; a0 = 1; b1 = 1; b0 = 1; c0 = 0;
		#30;
		
		a1 = 0; a0 = 1; b1 = 0; b0 = 0; c0 = 1;
		#30;
		
		a1 = 0; a0 = 1; b1 = 0; b0 = 1; c0 = 1;
		#30;
		
		a1 = 0; a0 = 1; b1 = 1; b0 = 0; c0 = 1;
		#30;
		
		a1 = 0; a0 = 1; b1 = 1; b0 = 1; c0 = 1;
		#30;
		
		//
		
		a1 = 1; a0 = 0; b1 = 0; b0 = 0; c0 = 0;
		#30;
		
		a1 = 1; a0 = 0; b1 = 0; b0 = 1; c0 = 0;
		#30;
		
		a1 = 1; a0 = 0; b1 = 1; b0 = 0; c0 = 0;
		#30;
		
		a1 = 1; a0 = 0; b1 = 1; b0 = 1; c0 = 0;
		#30;
		
		a1 = 1; a0 = 0; b1 = 0; b0 = 0; c0 = 1;
		#30;
		
		a1 = 1; a0 = 0; b1 = 0; b0 = 1; c0 = 1;
		#30;
		
		a1 = 1; a0 = 0; b1 = 1; b0 = 0; c0 = 1;
		#30;
		
		a1 = 1; a0 = 0; b1 = 1; b0 = 1; c0 = 1;
		#30;
		
		// 
		
		a1 = 1; a0 = 1; b1 = 0; b0 = 0; c0 = 0;
		#30;
		
		a1 = 1; a0 = 1; b1 = 0; b0 = 1; c0 = 0;
		#30;
		
		a1 = 1; a0 = 1; b1 = 1; b0 = 0; c0 = 0;
		#30;
		
		a1 = 1; a0 = 1; b1 = 1; b0 = 1; c0 = 0;
		#30;
		
		a1 = 1; a0 = 1; b1 = 0; b0 = 0; c0 = 1;
		#30;
		
		a1 = 1; a0 = 1; b1 = 0; b0 = 1; c0 = 1;
		#30;
		
		a1 = 1; a0 = 1; b1 = 1; b0 = 0; c0 = 1;
		#30;
		
		a1 = 1; a0 = 1; b1 = 1; b0 = 1; c0 = 1;
		#30;
		

        
		// Add stimulus here

	end
      
endmodule

