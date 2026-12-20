/*-----------------------------------------------------------------------------

4190.308-002 Computer Architecture

Instructor: Prof. Jae W. Lee

Homework #2: RISC-V Single-Cycle CPU in Verilog

Description:
	This module is basic ALU with simple arithmetic/logic operation.
	It also provides two types of flag: zero and sign.

-----------------------------------------------------------------------------*/

module alu
(
	input [2:0] op,
	input [63:0] lhs,
	input [63:0] rhs,
	output [63:0] result,

	// Assume signed input only.
	output zero,	// Set 1 if result == 0
	output sign		// Set 1 if result < 0
);
	parameter ALU_ADD = 3'b000;
	parameter ALU_SUB = 3'b001;
	parameter ALU_AND = 3'b010;
	parameter ALU_OR  = 3'b011;
	parameter ALU_XOR = 3'b100;

	reg [63:0] alu_res;

	always @(*) begin
		case(op)
			ALU_ADD: alu_res = lhs + rhs;
			ALU_SUB: alu_res = lhs - rhs;
			ALU_AND: alu_res = lhs & rhs;
			ALU_OR:  alu_res = lhs | rhs;
			ALU_XOR: alu_res = lhs ^ rhs;
			default: alu_res = 64'b0;
		endcase
	end

	assign result = alu_res;
	assign zero = (alu_res == 64'b0) ? 1'b1 : 1'b0;
	assign sign = alu_res[63];

endmodule
