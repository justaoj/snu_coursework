`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:54:19 05/29/2024 
// Design Name: 
// Module Name:    counter 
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
module counter(
    input reset,
    input clk,
    output reg [6:0] cnt
);
	 
	 always @ (posedge clk or posedge reset) begin 
		if (reset) begin
			cnt <= 7'b0; 
		end
		else if (cnt == 7'b1100011) begin
			cnt <= 7'b0; 
		end
		else begin
			cnt <= cnt + 7'b1; 
		end
	end 
	 

 
endmodule