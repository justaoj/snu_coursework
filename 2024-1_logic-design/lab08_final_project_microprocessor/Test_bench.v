`timescale 1ns / 1ps

module Test_bench(
    input [7:0] Read_Address,
    output [7:0] instruction
    );
	 
	 wire [7:0] membyte[31:0];
	 
	 
	 //lw s1 1(S0)
	 //Reg_Write_Data : 01
	 //Address : 01
    assign membyte[0] = {2'b01, 2'b00, 2'b01, 2'b01};
    //sw s1 0(s0)
	 //Reg_Write_Data : 01
	 //Address : 02
    assign membyte[1] = {2'b10, 2'b00, 2'b01, 2'b00};
    // lw s2 1(s0)
	 //Reg_Write_Data : 01
	 //Address : 03
    assign membyte[2] = {2'b01, 2'b00, 2'b10, 2'b01};
    // add s3 s3 s1
	 //Reg_Write_Data : 02
	 //Address : 04
    assign membyte[3] = {2'b00, 2'b01, 2'b10, 2'b11};
    // add s2 s3 s2
	 //Reg_Write_Data : 03
	 //Address : 05
    assign membyte[4] = {2'b00, 2'b10, 2'b11, 2'b10};
    // add s2 s3 s2
	 //Reg_Write_Data : 05
	 //Address : 06
    assign membyte[5] = {2'b00, 2'b10, 2'b11, 2'b10};
    // add s1 s2 s3
	 //Reg_Write_Data : 07
	 //Address : 07
    assign membyte[6] = {2'b00, 2'b10, 2'b11, 2'b01};
    // sw s1 1(s0)
	 //Reg_Write_Data : 07
	 //Address : 08
    assign membyte[7] = {2'b10, 2'b00, 2'b01, 2'b01};
    // lw s3 1(s0)
	 //Reg_Write_Data : 07
	 //Address : 09
    assign membyte[8] = {2'b01, 2'b00, 2'b11, 2'b01};
    // add s2 s1 s3
	 //Reg_Write_Data : 0E
	 //Address : 0A
    assign membyte[9] = {2'b00, 2'b01, 2'b11, 2'b10};
    // lw s1 0(s0)
	 //Reg_Write_Data : 01
	 //Address : 0b
    assign membyte[10] = {2'b01, 2'b00, 2'b01, 2'b00};
    // add s2 s1 s2
	 //Reg_Write_Data : 0F
	 //Address : 0C
    assign membyte[11] = {2'b00, 2'b01, 2'b10, 2'b10};
    // add s2 s1 s2
	 //Reg_Write_Data : 10
	 //Address : 0d
    assign membyte[12] = {2'b00, 2'b01, 2'b10, 2'b10};
    // add s2 s1 s2
	 //Reg_Write_Data : 11
	 //Address : 0E
    assign membyte[13] = {2'b00, 2'b01, 2'b10, 2'b10};
    // add s2 s1 s2
	 //Reg_Write_Data : 12
	 //Address : 0F
    assign membyte[14] = {2'b00, 2'b01, 2'b10, 2'b10};
    // lw s3 -2(s2)
	 //Reg_Write_Data : FF
	 //Address : 10
    assign membyte[15] = {2'b01, 2'b10, 2'b11, 2'b11};
    // add s1 s2 s3 
	 ////Reg_Write_Data : 11
	 //Address : 11
    assign membyte[16] = {2'b00, 2'b10, 2'b11, 2'b01};
    // lw s2 1(s2)
	 //Reg_Write_Data : Fd
	 //Address : 12
    assign membyte[17] = {2'b01, 2'b10, 2'b10, 2'b01};
    // add s1 s2 s3
	 //Reg_Write_Data : FC
	 //Address : 13
    assign membyte[18] = {2'b00, 2'b10, 2'b11, 2'b01};
	 //jump +1
	 //Reg_Write_Data : FC
	 //Address : 15
	 assign membyte[19] = {2'b11, 2'b10, 2'b11, 2'b01};
	 // lw s1 1(s0)
	 //Reg_Write_Data : Fd
	 //JUMP여서 안 옴
    assign membyte[20] = {2'b01, 2'b00, 2'b01, 2'b01};
	 // lw s1 1(s0)
	 //Reg_Write_Data : 07
	 //Address : 16
    assign membyte[21] = {2'b01, 2'b00, 2'b01, 2'b01};
	

	 assign instruction = membyte[Read_Address];

endmodule
	 