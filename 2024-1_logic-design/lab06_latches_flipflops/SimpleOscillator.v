`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:12:02 05/22/2024 
// Design Name: 
// Module Name:    SimpleOscillator 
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
module SimpleOscillator(
    input En,
    output clk
    );

wire temp;


assign temp = En & clk;
assign #5 clk = ~temp;
endmodule
