`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:13:03 04/24/2024 
// Design Name: 
// Module Name:    v64x139 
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
module v64x139(
    input G1,
    input G2,
    input B1,
    input B2,
    input A1,
    input A2,
    output [3:0] Y1,
    output [3:0] Y2
    );

	 v74x139h_behavioral T1(.G(G1), .A(A1), .B(B1), .Y(Y1));
	 v74x139h_behavioral T2(.G(G2), .A(A2), .B(B2), .Y(Y2));
endmodule
