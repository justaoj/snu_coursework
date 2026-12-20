/*-----------------------------------------------------------------------------
4190.308-002 Computer Architecture
Instructor: Prof. Jae W. Lee
Homework #2: RISC-V Single-Cycle CPU in Verilog

Description:
    Control signal generator for the single-cycle RISC-V CPU.
-----------------------------------------------------------------------------*/

module control
(
	//From ID unit: opcode and register
	input [6:0] opcode,
	input [2:0] funct3,
	input [6:0] funct7,

	//To others-
	output reg alu_lhs_select,
    output reg alu_rhs_select,
	output reg mem_to_reg,
	output reg reg_write,
	output reg mem_read,
	output reg mem_write,
	output reg [2:0] alu_operation,
	output reg halt
);
    // opcodes
    parameter NOP    = 7'h00;
    parameter R_TYPE = 7'b0110011;
    parameter I_TYPE = 7'b0010011;
    parameter LD     = 7'b0000011;
    parameter SD     = 7'b0100011;
    parameter BEQ    = 7'b1100011;
    parameter JAL    = 7'b1101111;
    parameter JALR   = 7'b1100111;

    // ALU operation encoding
    parameter ALU_ADD = 3'b000;
    parameter ALU_SUB = 3'b001;
    parameter ALU_AND = 3'b010;
    parameter ALU_OR  = 3'b011;
    parameter ALU_XOR = 3'b100;

    always @(*) begin
        // Default control signals
        alu_lhs_select <= 1'b0;
        alu_rhs_select <= 1'b0;
        mem_to_reg <= 1'b0;
        reg_write <= 1'b0;
        mem_read <= 1'b0;
        mem_write <= 1'b0;
        alu_operation <= ALU_ADD;
        halt <= 1'b0;

        case(opcode)
            NOP: begin
                // Maintain defaults
            end
            R_TYPE: begin
                reg_write <= 1'b1;
                if (funct3 == 3'b000 && funct7 == 7'b0100000)
                    alu_operation <= ALU_SUB;
                else if (funct3 == 3'b000)
                    alu_operation <= ALU_ADD;
                else if (funct3 == 3'b111)
                    alu_operation <= ALU_AND;
                else if (funct3 == 3'b110)
                    alu_operation <= ALU_OR;
                else if (funct3 == 3'b100)
                    alu_operation <= ALU_XOR;
            end
            I_TYPE: begin
                alu_rhs_select <= 1'b1; // Immediate
                reg_write <= 1'b1;
                if (funct3 == 3'b000)
                    alu_operation <= ALU_ADD;
                else if (funct3 == 3'b111)
                    alu_operation <= ALU_AND;
                else if (funct3 == 3'b110)
                    alu_operation <= ALU_OR;
                else if (funct3 == 3'b100)
                    alu_operation <= ALU_XOR;
            end
            LD: begin
                alu_rhs_select <= 1'b1; // Immediate
                mem_to_reg <= 1'b1;
                reg_write <= 1'b1;
                mem_read <= 1'b1;
                alu_operation <= ALU_ADD;
            end
            SD: begin
                alu_rhs_select <= 1'b1; // Immediate
                mem_write <= 1'b1;
                alu_operation <= ALU_ADD;
            end
            BEQ: begin
                alu_operation <= ALU_SUB; // Subtract to test equality (zero flag)
            end
            JAL, JALR: begin
                reg_write <= 1'b1; // Write PC+4 to rd
            end
            default: begin
                halt <= 1'b1; // Unrecognized instruction triggers halt
            end
        endcase
    end

endmodule