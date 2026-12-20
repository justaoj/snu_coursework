`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:15:14 05/22/2024
// Design Name:   SimpleOscillator
// Module Name:   SimpleOscillator_tb.v
// Project Name:  Lab06
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: SimpleOscillator
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module SimpleOscillator_tb;

	// Inputs
	reg En;

	// Outputs
	wire clk;

	// Instantiate the Unit Under Test (UUT)
	SimpleOscillator uut (
		.En(En), 
		.clk(clk)
	);

	initial begin
		// Initialize Inputs
		En = 0;
		#100
		En = 1;

        
		// Add stimulus here
		#200;
		$finish;

	end
      
endmodule

