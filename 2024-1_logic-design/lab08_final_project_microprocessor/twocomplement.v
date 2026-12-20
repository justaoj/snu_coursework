`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    17:17:00 06/19/2024 
// Design Name: 
// Module Name:    twocomplement 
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
module signextend(
    input [1:0] in,
    output reg [7:0] out
    );

always @ (in) begin
	out <= {in[1], in[1], in[1], in[1], in[1], in[1], in[1], in[0]};
end

endmodule
