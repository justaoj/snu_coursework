`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:13:16 05/29/2024 
// Design Name: 
// Module Name:    BCDto7 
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
module BCDto7(
		input [3:0] bcd,
     output reg [6:0] seg
    );

    always @(bcd)
    begin
        case (bcd) //case statement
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
            //switch off 7 segment character when the bcd digit is not a decimal number.
            default : seg = 7'bxxxxxxx; 
        endcase
    end
 
endmodule