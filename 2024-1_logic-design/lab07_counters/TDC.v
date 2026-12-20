`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:15:33 05/29/2024 
// Design Name: 
// Module Name:    TwoDigitCounter 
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
module TDC (
	 input reset,
    input clk,
    output [6:0] ten,
	 output [6:0] one
    );
wire clk_out;	 
reg [3:0] ten_bcd;
reg [3:0] one_bcd;

always @ (posedge clk_out or posedge reset) begin 
		if (reset) begin
		ten_bcd <= 4'b0; 
		one_bcd <= 4'b0;
		end
		
		else if (one_bcd == 4'b1001) begin
			one_bcd <= 4'b0;
			if (ten_bcd == 4'b1001) begin
				ten_bcd <= 4'b0;
			end else begin	
				ten_bcd <= ten_bcd + 4'b1;
			end
		end
		else begin
			one_bcd <= one_bcd + 4'b1; 
		end
	end 

BCDto7 T1(ten_bcd, ten);
BCDto7 T2(one_bcd, one);
Frequency_divider T3(reset, clk, clk_out);

endmodule