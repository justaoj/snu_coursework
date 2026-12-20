`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:01:34 05/22/2024
// Design Name:   RSLatch
// Module Name:   RSLatch_tb.v
// Project Name:  Lab06
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: RSLatch
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module RSLatch_tb;

	// Inputs
	reg R;
	reg S;

	// Outputs
	wire Q;
	wire QN;

	// Instantiate the Unit Under Test (UUT)
	RSLatch uut (
		.R(R), 
		.S(S), 
		.Q(Q), 
		.QN(QN)
	);

	initial begin
		// Initialize Inputs
		R = 0;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
		
		R = 1;
		S = 0;

		// Wait 100 ns for global reset to finish
		#100;
		
		R = 0;
		S = 1;

		// Wait 100 ns for global reset to finish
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

