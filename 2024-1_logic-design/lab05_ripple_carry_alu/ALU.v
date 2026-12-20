`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    20:16:37 05/08/2024 
// Design Name: 
// Module Name:    ALU 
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
module ALU(
    input M,
    input S1,
    input S0,
    input A,
    input B,
    output reg F0, F1, F2, F3, F4, F5
    );

wire [2:0] temp;

assign temp = {M, S1, S0};

always @ (*) begin
	F0 = 0; F1 = 0; F2 = 0; F3 = 0; F4 = 0; F5 = 0;
	case (temp)
		3'b000 : F0 = A;
		3'b001 : F1 = ~A;
		3'b010 : F2 = A ^ B;
		3'b011 : F3 = ~(A ^ B);
		3'b100 : F0 = A;
		3'b101 : F1 = ~A;
		3'b110 : F4 = A + B;
		3'b111 : F5 = (~A) + B;
	endcase
end

endmodule
