`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:06:37 05/22/2024 
// Design Name: 
// Module Name:    GatedRSLatch 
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
module GatedRSLatch(
    input R,
    input S,
    input E,
    output Q,
    output QN
    );

wire temp1, temp2;

assign temp1 = R & E;
assign temp2 = S & E;

RSLatch T1(temp1, temp2, Q, QN);

endmodule
