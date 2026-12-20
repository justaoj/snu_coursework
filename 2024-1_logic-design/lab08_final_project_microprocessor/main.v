`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    14:47:33 06/18/2024 
// Design Name: 
// Module Name:    main 
// Project Name: 
// Target Devices: 
// Tool versions: 
// Description: 
//
// Dependencies: 
//
// Revision: 
// Revision 0.01 - File Created
// Additional Comments: 
//
//////////////////////////////////////////////////////////////////////////////////
module main(
	input sec,
	input reset,
	
	 output [6:0] out10,
    output [6:0] out1, 
	 output [6:0] count10, 
	 output [6:0] count1,
	 output [6:0] work10, 
	 output [6:0] work1,
	 output [3:0] light
	 //output [7:0] databctout
    );

wire [7:0] instruction, Read_Address;

Microprocessor T1(sec, reset, instruction, Read_Address, out10, out1, count10, count1, work10, work1, light);
//Microprocessor T1(sec, reset, instruction, Read_Address, out10, out1, count10, count1, work10, work1, light, databctout);
IMEM T2( Read_Address, instruction);

endmodule
