`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    23:16:30 06/15/2024 
// Design Name: 
// Module Name:    pc 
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
module pc(
    input clk, reset, jump,
    input [7:0] in , imm,
    output reg [7:0] out
    );
	 
	/* always @(posedge clk or posedge reset)begin 
		if (reset) begin 
			out <= 8'b00000000; 
		end 
		else begin 
			out <= in; 
		end 
	end */
	
	always @ (posedge clk or posedge reset) begin
		if (reset) begin
			out <= 8'd0;
		end
		else if (jump) begin
			out <= out + imm + 1;
		end
		else begin
			out <= out + 1;
		end
	end

endmodule