`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:12:28 05/01/2024 
// Design Name: 
// Module Name:    BCDto7seg_behavioral 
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
module BCDto7seg_behavioral(
     input [3:0] bcd,
     output reg [6:0] seg
    );
     

    always @(bcd)
    begin
        case (bcd) 
            0 : seg = 7'b1111110;
            1 : seg =7'b0110000;
            2 : seg =7'b1101101;
            3 : seg = 7'b1111001;
            4 : seg = 7'b0110011;
            5 : seg = 7'b1011011;
            6 : seg = 7'b1011111;
            7 : seg = 7'b1110000;
            8 : seg =7'b1111111;
            9 : seg = 7'b1111011;
            
            default : seg = 7'bxxxxxxx;
        endcase
    end
   
endmodule