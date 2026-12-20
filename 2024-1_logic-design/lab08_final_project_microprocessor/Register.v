`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    13:50:16 06/15/2024 
// Design Name: 
// Module Name:    RegisterFileModule 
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

module RegisterFile(
	input clk, reset, 
    input RegWrite,
    input [1:0] readReg1,
    input [1:0] readReg2,
    input [1:0] writeReg,
    input [7:0] writeData,
    output [7:0] readData1,
    output [7:0] readData2, 
	 output reg [7:0] Data_bcd
	 
);
    reg [7:0] register [3:0];
	 
		  
	assign readData1 = register[readReg1];
	assign readData2 = register[readReg2];
	 
	 always @(posedge clk or posedge reset) begin 
		if (reset) begin 
        register[0] <= 8'b00000000;
        register[1] <= 8'b00000000;
        register[2] <= 8'b00000000;
        register[3] <= 8'b00000000;
		  Data_bcd <= 8'b00000000;
		 end
		 else if (RegWrite) begin 
          register[writeReg] <= writeData;
			 Data_bcd <= writeData; 
		end 
    end
	 
endmodule