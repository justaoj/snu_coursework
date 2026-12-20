`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:22:17 04/24/2024 
// Design Name: 
// Module Name:    decoder 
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
module decoder(
    input A2,
    input A1,
    input A0,
    output [7:0] Y
    );

	 wire [3:0] out1, out2;
	 wire [7:0] N_Y;
	 wire N_A2;
	 
	 not (N_A2, A2);
	 
	 v74x139h_structural T1(.G(N_A2), .B(A1), .A(A0), .Y(out1));
	 v74x139h_structural T2(.G(A2), .B(A1), .A(A0), .Y(out2));
	 
	 assign N_Y = {out1, out2};
	 assign Y = ~N_Y;
endmodule
