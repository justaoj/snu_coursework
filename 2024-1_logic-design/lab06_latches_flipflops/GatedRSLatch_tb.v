`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:08:15 05/22/2024
// Design Name:   GatedRSLatch
// Module Name:   GatedRSLatch_tb.v
// Project Name:  Lab06
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: GatedRSLatch
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module GatedRSLatch_tb;

	// Inputs
	reg R;
	reg S;
	reg E;

	// Outputs
	wire Q;
	wire QN;

	// Instantiate the Unit Under Test (UUT)
	GatedRSLatch uut (
		.R(R), 
		.S(S), 
		.E(E), 
		.Q(Q), 
		.QN(QN)
	);

	initial begin
		E = 0;
		// Initialize Inputs
		R = 0;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
		E = 1;
		#100;
		R = 1;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
		
		R = 0;
		S = 1;

		// Wait 100 ns for global reset to finish
		#100;
		E = 0;
		R = 1;
		S = 0;
		
		#100;
		E = 1;
		
		#100;
		R = 0;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
		
		R = 1;
		S = 1;
        
		// Add stimulus here
	end
      
endmodule

