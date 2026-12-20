`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    18:58:33 05/22/2024 
// Design Name: 
// Module Name:    RSLatch 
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
module RSLatch(
    input R,
    input S,
    output Q,
    output QN
    );
	 
wire q, qn;

assign Q = q;
assign QN = qn;

assign q = ~(R | qn);
assign qn = ~(q | S);

endmodule
