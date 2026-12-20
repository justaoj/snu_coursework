`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   14:53:18 06/18/2024
// Design Name:   main
// Module Name:   main_tbtb.v
// Project Name:  final_tobefinal
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: main
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module main_tbtb;

	// Inputs
	reg sec;
	reg reset;

	// Outputs
	wire [6:0] out10;
	wire [6:0] out1;
	wire [6:0] count10;
	wire [6:0] count1;
	wire [6:0] work10;
	wire [6:0] work1;
	wire [3:0] light;

	// Instantiate the Unit Under Test (UUT)
	main uut (
		.sec(sec), 
		.reset(reset), 
		.out10(out10), 
		.out1(out1), 
		.count10(count10), 
		.count1(count1), 
		.work10(work10), 
		.work1(work1), 
		.light(light)
	);
	
		always
	begin
		sec = 0;
		forever #50 sec = ~sec;
	end
	
	initial begin
		reset = 1;
		#1 reset = 0;
		#230 reset = 1;
		#30 reset = 0;
	end
	
      
endmodule

