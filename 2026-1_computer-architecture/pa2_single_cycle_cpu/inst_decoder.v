/*-----------------------------------------------------------------------------
4190.308-002 Computer Architecture
Instructor: Prof. Jae W. Lee
Homework #2: RISC-V Single-Cycle CPU in Verilog

Description:
	Instruction decoding unit.
-----------------------------------------------------------------------------*/

module inst_decoder
(
	input [31:0] inst,

	output [6:0] opcode,
	output [2:0] funct3,
	output [6:0] funct7,

	output [4:0] rs1,
	output [4:0] rs2,
	output [4:0] rd,

	output [63:0] imm64,

	output beq,
	output jal,
	output jalr
);
	assign opcode = inst[6:0];
	assign funct3 = inst[14:12];
	assign funct7 = inst[31:25];
	assign rs1    = inst[19:15];
	assign rs2    = inst[24:20];
	assign rd     = inst[11:7];

	assign beq  = (opcode == 7'b1100011);
	assign jal  = (opcode == 7'b1101111);
	assign jalr = (opcode == 7'b1100111);

	reg [63:0] imm_reg;

	always @(*) begin
		case(opcode)
			7'b0010011, 7'b0000011, 7'b1100111: // I-Type (ALU, ld, jalr)
				imm_reg = {{52{inst[31]}}, inst[31:20]};
			7'b0100011: // S-Type (sd)
				imm_reg = {{52{inst[31]}}, inst[31:25], inst[11:7]};
			7'b1100011: // B-Type (beq)
				imm_reg = {{52{inst[31]}}, inst[7], inst[30:25], inst[11:8], 1'b0};
			7'b1101111: // J-Type (jal)
				imm_reg = {{44{inst[31]}}, inst[19:12], inst[20], inst[30:21], 1'b0};
			default: // R-Type 
				imm_reg = 64'b0;
		endcase
	end

	assign imm64 = imm_reg;

endmodule