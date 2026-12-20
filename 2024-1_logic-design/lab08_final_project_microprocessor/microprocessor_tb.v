`timescale 1ns / 1ps

////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer:
//
// Create Date:   13:35:57 06/18/2024
// Design Name:   Microprocessor
// Module Name:   Microprocessor_test_bench.v
// Project Name:  final_tobefinal
// Target Device:  
// Tool versions:  
// Description: 
//
// Verilog Test Fixture created by ISE for module: Microprocessor
//
// Dependencies:
// 
// Revision:
// Revision 0.01 - File Created
// Additional Comments:
// 
////////////////////////////////////////////////////////////////////////////////

module Microprocessor_test_bench;

	// Inputs
	reg sec;
	reg reset;
	reg [7:0] instruction;

	// Outputs

	wire [7:0] Read_Address;
	wire [6:0] out10;
	wire [6:0] out1;
	wire [6:0] count10;
	wire [6:0] count1;
	wire [6:0] work10;
	wire [6:0] work1;
	wire [3:0] light;
	
	wire temp; 
	
	/*
	
	Frequency_divider uut(
	.clr (reset), 
	.clk (clk), 
	.clkout (temp)

    );
	 */ 
	

	// Instantiate the Unit Under Test (UUT)
	Microprocessor uut (
		.sec(sec), 
		.reset(reset), 
		.instruction(instruction), 
		.Read_Address(Read_Address), 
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
	initial begin
		// Initialize Inputs
		
		
		instruction = 8'b00000000;

		// Wait 100 ns for global reset to finish
		#100; 
		
		#100
		instruction = 8'b01_00_10_01;
		#100
		instruction = 8'b00_10_10_10;
		#100
		instruction = 8'b00_10_10_10;
		#100
		instruction = 8'b01_11_00_10;
		#100
		instruction = 8'b01_11_00_01;
	 
		
		
/*
 // jmp, load, add
wire [7:0] instruction[9:0];
 assign instruction[0] = 8'b01_00_10_01; // s2 = mem[s0 + 1] : 01
 assign instructions[1] = 8'b00_10_10_10; // s2 = s2 + s2 : 02
 assign instructions[2] = 8'b00_10_10_10; // s2 = s2 + s2 : 04
 assign instructions[3] = 8'b01_10_00_10; // s0 = mem[s2 - 2] : 02
 assign instructions[4] = 8'b00_10_10_10; // s2 = s2 + s2 : 08
 assign instructions[5] = 8'b00_10_10_10; // s2 = s2 + s2 : 10
 assign instructions[6] = 8'b00_10_10_10; // s2 = s2 + s2 : 20
 assign instructions[7] = 8'b01_10_00_11; // s0 = mem[s2 - 1] : F1
 assign instructions[8] = 8'b11_00_00_00; // goto +0 : 00
 assign instructions[9] = 8'b11_00_00_11; // goto -1 : 00

// store, load

//assign instructions[0] = 8'b01_00_11_01; // s3 = mem[s0 + 1] : 01
//assign instructions[1] = 8'b00_11_11_11; // s3 = s3 + s3 : 02
//assign instructions[2] = 8'b00_11_11_11; // s3 = s3 + s3 : 04
//assign instructions[3] = 8'b01_11_00_00; // s0 = mem[s3 + 0] : 04
//assign instructions[4] = 8'b10_11_01_10; // mem[s3 - 2] = s1 : 00
//assign instructions[5] = 8'b10_00_00_01; // mem[s0 + 1] = s0 : 00
//assign instructions[6] = 8'b11_10_10_01; // goto +1: 00
//assign instructions[7] = 8'b00_11_11_11; // s3 = s3 + s3 : (08)
//assign instructions[8] = 8'b01_11_00_10; // s0 = mem[s3 - 2] : 00
//assign instructions[9] = 8'b01_11_00_01; // s0 = mem[s3 + 1] : 04


        
		// Add stimulus here
		
		*/ 
		
		
		
		
		
		

	end
      
endmodule

