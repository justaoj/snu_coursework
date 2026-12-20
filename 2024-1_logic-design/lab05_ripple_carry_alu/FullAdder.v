`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:37:59 05/08/2024 
// Design Name: 
// Module Name:    FullAdder 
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
module FullAdder(
    input a,
    input b,
    input c,
    output sum,
    output cout
    );

wire s, c1, c2;

HalfAdder H1(a, b, s, c1);
HalfAdder H2(s, c, sum, c2);
or H3(cout, c2, c1);

endmodule
