`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:21:16 05/01/2024 
// Design Name: 
// Module Name:    BCDto7seg_dataflow 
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
module BCDto7seg_dataflow(
    input [3:0] bcd,
    output [6:0] seg
);

assign seg = (bcd == 4'b0000) ? 7'b1111110 :
             (bcd == 4'b0001) ? 7'b0110000 :
             (bcd == 4'b0010) ? 7'b1101101 :
             (bcd == 4'b0011) ? 7'b1111001 :
             (bcd == 4'b0100) ? 7'b0110011 :
             (bcd == 4'b0101) ? 7'b1011011 :
             (bcd == 4'b0110) ? 7'b1011111 :
             (bcd == 4'b0111) ? 7'b1110000 :
             (bcd == 4'b1000) ? 7'b1111111:
             (bcd == 4'b1001) ? 7'b1111011 : 7'bxxxxxxx;




endmodule