`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:25:17 05/22/2024
// Design Name:   RSFlipFlop
// Module Name:   RSFlipFlop_tb.v
// Project Name:  Lab06
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: RSFlipFlop
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module RSFlipFlop_tb;

	// Inputs
	reg R;
	reg S;
	reg En;

	// Outputs
	wire Q;
	wire QN;
	wire clk;

	// Instantiate the Unit Under Test (UUT)
	SimpleOscillator cut (
		.En(En), 
		.clk(clk)
	);
	
	RSFlipFlop uut (
		.R(R), 
		.S(S), 
		.clk(clk), 
		.Q(Q), 
		.QN(QN)
	);

	initial begin
		// Initialize Inputs
		En = 0; R = 0; S = 0; #10;
		En = 1; #8;
		R = 0; S = 1; #10;
		R = 0; S = 0; #10;
		R = 1; S = 0; #10;
		R = 0; S = 0; #3;
		R = 0; S = 1; #1;
		R = 0; S = 0;
		
		// Wait 100 ns for global reset to finish
		#100;
        
		// Add stimulus here
		$finish;

	end
      
endmodule

