`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:04:21 06/15/2024 
// Design Name: 
// Module Name:    DataMemory 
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
module DataMemory(
	input clk, reset, 
    input [4:0] Address,
    input [7:0] WriteData,
    input MemRead,
    input MemWrite, 
	 output [7:0] ReadData
    );
	 
	 reg [7:0] memory [31:0];
	 integer i; 
	 
	 always @ (posedge clk or posedge reset) begin 
		if (reset) begin 
			for (i= 0; i<32; i=i+1) begin 
				if (i<16) begin 
					memory [i] <= i; 
				end 
				else begin 
					memory [i] <= 16-i; 
				end 
			end 
		end 
		else if (MemWrite) begin 
			memory[Address] <= WriteData; 
		end 
	end 
	
	assign ReadData = MemRead ? memory[Address] : 8'b00000000; 



endmodule