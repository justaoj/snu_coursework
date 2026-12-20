/*-----------------------------------------------------------------------------
4190.308-002 Computer Architecture
Instructor: Prof. Jae W. Lee

Homework #3: RISC-V Pipeline in Verilog
-----------------------------------------------------------------------------*/

module pipeline_ctl(
    input  [6:0] opcode,
    input  [2:0] funct3,
    input  [6:0] funct7,
    input        hazarded,
    output reg   alu_src, mem_to_reg, reg_write, mem_read, mem_write,
    output reg [2:0] alu_operation,
    output reg   halt
);
    // Opcode parameters
    parameter R_FORMAT = 7'b0110011;
    parameter I_FORMAT = 7'b0010011;
    parameter LOAD     = 7'b0000011;
    parameter STORE    = 7'b0100011;
    parameter SB       = 7'b1100011;

    // ALU op codes
    parameter ALU_NOP = 3'b000;
    parameter ALU_AND = 3'b001;
    parameter ALU_OR  = 3'b010;
    parameter ALU_XOR = 3'b011;
    parameter ALU_ADD = 3'b110;
    parameter ALU_SUB = 3'b111;

    always @(*) begin
        if (hazarded) begin
            alu_src       = 1'b0;
            mem_to_reg    = 1'b0;
            reg_write     = 1'b0;
            mem_read      = 1'b0;
            mem_write     = 1'b0;
            halt          = 1'b0;
            alu_operation = ALU_NOP;
        end else begin
            alu_src    = (opcode == I_FORMAT) || (opcode == LOAD) || (opcode == STORE);
            mem_to_reg = (opcode == LOAD);
            reg_write  = (opcode == R_FORMAT) || (opcode == I_FORMAT) || (opcode == LOAD);
            mem_read   = (opcode == LOAD);
            mem_write  = (opcode == STORE);
            halt       = (opcode == 7'b0) && (funct3 == 3'b0);

            case (opcode)
                R_FORMAT: begin
                    case (funct3)
                        3'b000: alu_operation = (funct7 == 7'h20) ? ALU_SUB : ALU_ADD;
                        3'b111: alu_operation = ALU_AND;
                        3'b110: alu_operation = ALU_OR;
                        3'b100: alu_operation = ALU_XOR;
                        default: alu_operation = ALU_ADD;
                    endcase
                end
                I_FORMAT: begin
                    case (funct3)
                        3'b000: alu_operation = ALU_ADD;
                        3'b111: alu_operation = ALU_AND;
                        3'b110: alu_operation = ALU_OR;
                        3'b100: alu_operation = ALU_XOR;
                        default: alu_operation = ALU_ADD;
                    endcase
                end
                LOAD:    alu_operation = ALU_ADD;
                STORE:   alu_operation = ALU_ADD;
                SB:      alu_operation = ALU_SUB;
                default: alu_operation = ALU_NOP;
            endcase
        end
    end
endmodule