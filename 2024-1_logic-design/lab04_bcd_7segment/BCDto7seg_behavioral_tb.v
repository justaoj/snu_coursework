`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   19:15:19 05/01/2024
// Design Name:   BCDto7seg_behavioral
// Module Name:   BCDto7seg_behavioral_tb.v
// Project Name:  week4_lab
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: BCDto7seg_behavioral
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module BCDto7seg_behavioral_tb;

	// Inputs
	reg [3:0] bcd;

	// Outputs
	wire [6:0] seg;

	// Instantiate the Unit Under Test (UUT)
	BCDto7seg_behavioral uut (
		.bcd(bcd), 
		.seg(seg)
	);

	initial begin
		// Initialize Inputs
		bcd = 4'b0000;
		#100;
        
		// Add stimulus here
		bcd = 4'b0001;
		#100;
		
		bcd = 4'b0010;
		#100;
		
		bcd = 4'b0011;
		#100;
		
		bcd = 4'b0100;
		#100;
		
		bcd = 4'b0101;
		#100;
		
		bcd = 4'b0110;
		#100;
		
		bcd = 4'b0111;
		#100;
		
		bcd = 4'b1000;
		#100;
		
		bcd = 4'b1001;
		#100;

	end
      
endmodule

