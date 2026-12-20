`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    21:43:00 06/15/2024 
// Design Name: 
// Module Name:    control 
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
module control(
    input [1:0] opcode, 
	 output reg regDst,
    output reg regWrite,
    output reg aluSrc,
    output reg memRead,
    output reg memWrite,
    output reg memToReg,
    output reg jump,
    output reg aluOp,
	 
	 output reg [3:0] light
    );

 always @(*) begin
		light = 4'b1111; 
        case (opcode)
            2'b00: begin // add
                regDst = 1;
                regWrite = 1;
                aluSrc = 0;
					 jump = 0;
                memRead = 0;
                memWrite = 0;
                memToReg = 0;
                aluOp = 1;
				light[0] = 0; 	 
            end
            2'b01: begin // lw
                regDst = 0;
                regWrite = 1;
                aluSrc = 1;
					 jump = 0;
                memRead = 1;
                memWrite = 0;
                memToReg = 1;
                aluOp = 0;
				light[1] = 0; 
            end
				
            2'b10: begin // sw
                regDst = 0;
                regWrite = 0;
                aluSrc = 1;
                memRead = 0;
                memWrite = 1;
                memToReg = 0;
                jump = 0;
                aluOp = 0;
				light[2] = 0; 
            end
            2'b11: begin // j
                regDst = 0;
                regWrite = 0;
                aluSrc = 0;
					 jump = 1;
                memRead = 0;
                memWrite = 0;
                memToReg = 0;
                aluOp = 0;
				light[3] = 0; 
            end
            default: begin
                regDst = 0;
                regWrite = 0;
                aluSrc = 0;
                memRead = 0;
                memWrite = 0;
                memToReg = 0;
                jump = 0;
                aluOp = 0;
            end
        endcase
    end
endmodule