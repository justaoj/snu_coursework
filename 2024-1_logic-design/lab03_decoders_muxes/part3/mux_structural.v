`timescale 1ns / 1ps
//////////////////////////////////////////////////////////////////////////////////
// Company: 
// Engineer: 
// 
// Create Date:    19:51:33 04/24/2024 
// Design Name: 
// Module Name:    mux_structural 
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
module mux_structural(
    input [3:0] X,
    input [1:0] C,
    output Y
    );
	 
	 wire [1:0] N_C; 
	 wire[3:0] sel; 
	 
	 not T1(N_C[1], C[1]); 
	 not T2(N_C[0], C[0]); 
	 
	 nand T3(sel[0], N_C[1], N_C[0], X[0]); 
	 nand T4(sel[1], N_C[1], C[0], X[1]); 
	 nand T5(sel[2], C[1], N_C[0], X[2]); 
	 nand T6(sel[3], C[1], C[0], X[3]); 
	 
	 nand T7(Y, sel[0], sel[1], sel[2], sel[3]); 
	

endmodule
