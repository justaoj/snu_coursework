`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   20:58:49 05/08/2024
// Design Name:   ALU
// Module Name:   ALU_tb.v
// Project Name:  Lab05
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: ALU
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module ALU_tb;

	// Inputs
	reg M;
	reg S1;
	reg S0;
	reg A;
	reg B;

	// Outputs
	wire F0;
	wire F1;
	wire F2;
	wire F3;
	wire F4;
	wire F5;

	// Instantiate the Unit Under Test (UUT)
	ALU uut (
		.M(M), 
		.S1(S1), 
		.S0(S0), 
		.A(A), 
		.B(B), 
		.F0(F0), 
		.F1(F1), 
		.F2(F2), 
		.F3(F3), 
		.F4(F4), 
		.F5(F5)
	);

	initial begin
		
		M = 0; S1 = 0; S0 = 0; A = 0; B = 0;
		#30;
		
		M = 0; S1 = 0; S0 = 0; A = 1; B = 0;
		#30;
		
		M = 0; S1 = 0; S0 = 1; A = 0; B = 0;
		#30;
		
		M = 0; S1 = 0; S0 = 1; A = 1; B = 0;
		#30;
		
		M = 0; S1 = 0; S0 = 0; A = 0; B = 1;
		#30;
		
		M = 0; S1 = 0; S0 = 0; A = 1; B = 1;
		#30;
		
		M = 0; S1 = 0; S0 = 1; A = 0; B = 1;
		#30;
		
		M = 0; S1 = 0; S0 = 1; A = 1; B = 1;
		#30;
		
		//
		
		M = 0; S1 = 1; S0 = 0; A = 0; B = 0;
		#30;
		
		M = 0; S1 = 1; S0 = 0; A = 1; B = 0;
		#30;
		
		M = 0; S1 = 1; S0 = 1; A = 0; B = 0;
		#30;
		
		M = 0; S1 = 1; S0 = 1; A = 1; B = 0;
		#30;
		
		M = 0; S1 = 1; S0 = 0; A = 0; B = 1;
		#30;
		
		M = 0; S1 = 1; S0 = 0; A = 1; B = 1;
		#30;
		
		M = 0; S1 = 1; S0 = 1; A = 0; B = 1;
		#30;
		
		M = 0; S1 = 1; S0 = 1; A = 1; B = 1;
		#30;
		
		//
		
		M = 1; S1 = 0; S0 = 0; A = 0; B = 0;
		#30;
		
		M = 1; S1 = 0; S0 = 0; A = 1; B = 0;
		#30;
		
		M = 1; S1 = 0; S0 = 1; A = 0; B = 0;
		#30;
		
		M = 1; S1 = 0; S0 = 1; A = 1; B = 0;
		#30;
		
		M = 1; S1 = 0; S0 = 0; A = 0; B = 1;
		#30;
		
		M = 1; S1 = 0; S0 = 0; A = 1; B = 1;
		#30;
		
		M = 1; S1 = 0; S0 = 1; A = 0; B = 1;
		#30;
		
		M = 1; S1 = 0; S0 = 1; A = 1; B = 1;
		#30;
		
		// 
		
		M = 1; S1 = 1; S0 = 0; A = 0; B = 0;
		#30;
		
		M = 1; S1 = 1; S0 = 0; A = 1; B = 0;
		#30;
		
		M = 1; S1 = 1; S0 = 1; A = 0; B = 0;
		#30;
		
		M = 1; S1 = 1; S0 = 1; A = 1; B = 0;
		#30;
		
		M = 1; S1 = 1; S0 = 0; A = 0; B = 1;
		#30;
		
		M = 1; S1 = 1; S0 = 0; A = 1; B = 1;
		#30;
		
		M = 1; S1 = 1; S0 = 1; A = 0; B = 1;
		#30;
		
		M = 1; S1 = 1; S0 = 1; A = 1; B = 1;
		#30;

	end
      
endmodule

