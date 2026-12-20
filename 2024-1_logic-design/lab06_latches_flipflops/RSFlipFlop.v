`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:22:33 05/22/2024 
// Design Name: 
// Module Name:    RSFlipFlop 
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
module RSFlipFlop(
    input R,
    input S,
    input clk,
    output Q,
    output QN
    );
wire tmp1, tmp2;

GatedRSLatch T1(R, S, clk, tmp1, tmp2);
GatedRSLatch T2(tmp2, tmp1, ~clk, Q, QN);

endmodule
