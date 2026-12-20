/*-----------------------------------------------------------------------------
4190.308-002 Computer Architecture
Instructor: Prof. Jae W. Lee

Homework #3: RISC-V Pipeline in Verilog
-----------------------------------------------------------------------------*/

module inst_decoder(
    input  [31:0] inst,
    output [6:0]  opcode,
    output [2:0]  funct3,
    output [6:0]  funct7,
    output [4:0]  rs1,
    output [4:0]  rs2,
    output [4:0]  rd,
    output [63:0] imm64,
    output        beq
);
    assign opcode = inst[6:0];
    assign funct3 = inst[14:12];
    assign funct7 = inst[31:25];
    assign rs1    = inst[19:15];
    assign rs2    = inst[24:20];
    assign rd     = inst[11:7];


    wire [63:0] i_imm  = {{52{inst[31]}}, inst[31:20]};

    wire [63:0] s_imm  = {{52{inst[31]}}, inst[31:25], inst[11:7]};

    wire [63:0] sb_imm = {{51{inst[31]}}, inst[31], inst[7], inst[30:25], inst[11:8], 1'b0};

    assign imm64 = (opcode == 7'b0100011) ? s_imm  :
                   (opcode == 7'b1100011) ? sb_imm :
                                            i_imm;

    assign beq = (opcode == 7'b1100011) && (funct3 == 3'b000);
endmodule