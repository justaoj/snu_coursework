`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:43:14 05/08/2024 
// Design Name: 
// Module Name:    RippleCarryAdder 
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
module RippleCarryAdder(
    input a1,
    input a0,
    input b1,
    input b0,
    input c0,
    output s1,
    output s0,
    output c2
    );

wire c1;

FullAdder H1(a0, b0, c0, s0, c1);
FullAdder H2(a1, b1, c1, s1, c2);

endmodule
