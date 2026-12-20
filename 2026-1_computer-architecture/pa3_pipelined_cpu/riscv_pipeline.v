/*-----------------------------------------------------------------------------
4190.308-002 Computer Architecture
Instructor: Prof. Jae W. Lee

Homework #3: RISC-V Pipeline in Verilog
-----------------------------------------------------------------------------*/

module riscv_pipeline
(
    input clk,
    input reset
);
    //========================== IF stage ==========================
    reg  [63:0] IF_pc;
    wire [31:0] IF_inst;
    wire [63:0] IF_pc_plus4 = IF_pc + 64'd4;

    //========================== ID stage ==========================
    reg  [31:0] ID_inst;
    reg  [63:0] ID_pc;

    wire [6:0]  ID_opcode;
    wire [2:0]  ID_funct3;
    wire [6:0]  ID_funct7;
    wire [4:0]  ID_rs1, ID_rs2, ID_rd;
    wire [63:0] ID_rf_data_rs1, ID_rf_data_rs2;
    wire [63:0] ID_imm64;
    wire        ID_beq;

    wire        ID_alu_src;
    wire        ID_mem_to_reg;
    wire        ID_reg_write;
    wire        ID_mem_read;
    wire        ID_mem_write;
    wire [2:0]  ID_alu_op;
    wire        ID_halt;


    wire        hazarded;
    wire [63:0] ID_branch_target;
    wire        ID_branch_taken;
    wire        IF_flush;

    //========================== EX stage ==========================
    reg  [63:0] EX_rs1_data, EX_rs2_data;
    reg  [63:0] EX_imm64;
    reg  [4:0]  EX_rs1, EX_rs2, EX_rd;
    reg         EX_alu_src;
    reg         EX_mem_to_reg;
    reg         EX_reg_write;
    reg         EX_mem_read;
    reg         EX_mem_write;
    reg  [2:0]  EX_alu_op;
    reg         EX_halt;

    wire [63:0] alu_lhs, alu_rhs, EX_alu_result;
    wire        alu_zero, alu_sign;
    
    wire [1:0]  forwardA, forwardB;
    wire [63:0] forwardA_data, forwardB_data;

    //========================== MEM stage =========================
    reg  [63:0] MEM_rs2_data;
    reg  [63:0] MEM_alu_result;
    reg         MEM_zero, MEM_sign;
    reg  [4:0]  MEM_rd;
    reg         MEM_mem_to_reg;
    reg         MEM_reg_write;
    reg         MEM_mem_read;
    reg         MEM_mem_write;
    reg         MEM_halt;
    wire [63:0] MEM_read_data;

    //========================== WB stage ==========================
    reg  [63:0] WB_alu_result;
    reg  [63:0] WB_mem_rddata;
    reg  [4:0]  WB_rd;
    reg         WB_reg_write;
    reg         WB_mem_to_reg;
    wire [63:0] WB_write_data;


    //=================================================================
    //                          IF stage
    //=================================================================
    rom64 imem(IF_pc, IF_inst);
    wire [63:0] IF_pc_next  = ID_branch_taken ? ID_branch_target : IF_pc_plus4;
    wire        PC_write    = ~hazarded;
    wire        IFID_write  = ~hazarded;
    assign      IF_flush    = ID_branch_taken;

    always @(posedge clk) begin
        if (reset) begin
            IF_pc   <= 64'h0;
            ID_inst <= 32'h00000013;   // NOP
            ID_pc   <= 64'h0;
        end else begin
            // PC update
            if (PC_write) IF_pc <= IF_pc_next;

            // IF/ID register update
            if (IF_flush) begin
                ID_inst <= 32'h00000013; // NOP
                ID_pc   <= 64'h0;
            end else if (IFID_write) begin
                ID_inst <= IF_inst;
                ID_pc   <= IF_pc;
            end
        end
    end


    //=================================================================
    //                          ID stage
    //=================================================================
    inst_decoder id_unit(
        .inst   (ID_inst),
        .opcode (ID_opcode),
        .funct3 (ID_funct3),
        .funct7 (ID_funct7),
        .rs1    (ID_rs1),
        .rs2    (ID_rs2),
        .rd     (ID_rd),
        .imm64  (ID_imm64),
        .beq    (ID_beq)
    );

    pipeline_ctl id_ctl(
        .opcode        (ID_opcode),
        .funct3        (ID_funct3),
        .funct7        (ID_funct7),
        .hazarded      (hazarded),
        .alu_src       (ID_alu_src),
        .mem_to_reg    (ID_mem_to_reg),
        .reg_write     (ID_reg_write),
        .mem_read      (ID_mem_read),
        .mem_write     (ID_mem_write),
        .alu_operation (ID_alu_op),
        .halt          (ID_halt)
    );


    reg_file id_regfile(
        .clk        (~clk),
        .rs1        (ID_rs1),
        .rs2        (ID_rs2),
        .rs1_data   (ID_rf_data_rs1),
        .rs2_data   (ID_rf_data_rs2),
        .rd         (WB_rd),
        .write      (WB_reg_write),
        .write_data (WB_write_data)
    );

    wire fwd_id_a_from_mem = MEM_reg_write && ~MEM_mem_read &&
                             (MEM_rd != 5'd0) && (MEM_rd == ID_rs1);
    wire fwd_id_b_from_mem = MEM_reg_write && ~MEM_mem_read &&
                             (MEM_rd != 5'd0) && (MEM_rd == ID_rs2);

    wire [63:0] ID_rs1_for_branch = fwd_id_a_from_mem ? MEM_alu_result : ID_rf_data_rs1;
    wire [63:0] ID_rs2_for_branch = fwd_id_b_from_mem ? MEM_alu_result : ID_rf_data_rs2;
    wire ID_branch_eq = (ID_rs1_for_branch == ID_rs2_for_branch);

    assign ID_branch_target = ID_pc + ID_imm64;
    assign ID_branch_taken  = ID_beq & ID_branch_eq & ~hazarded;

    wire ID_uses_rs2 = (ID_opcode == 7'b0110011) ||  // R-type
                       (ID_opcode == 7'b0100011) ||  // SD (S-type)
                       (ID_opcode == 7'b1100011);    // BEQ (SB-type)

    wire load_use_hazard =
            EX_mem_read && (EX_rd != 5'd0) &&
            ((EX_rd == ID_rs1) || (ID_uses_rs2 && (EX_rd == ID_rs2)));

    wire branch_ex_hazard =
            ID_beq && EX_reg_write && (EX_rd != 5'd0) &&
            ((EX_rd == ID_rs1) || (EX_rd == ID_rs2));

    wire branch_mem_load_hazard =
            ID_beq && MEM_mem_read && (MEM_rd != 5'd0) &&
            ((MEM_rd == ID_rs1) || (MEM_rd == ID_rs2));

    assign hazarded = load_use_hazard | branch_ex_hazard | branch_mem_load_hazard;


    //=================================================================
    //                  ID/EX pipeline register
    //=================================================================
    always @(posedge clk) begin
        if (reset) begin
            EX_alu_src    <= 1'b0;
            EX_mem_to_reg <= 1'b0;
            EX_reg_write  <= 1'b0;
            EX_mem_read   <= 1'b0;
            EX_mem_write  <= 1'b0;
            EX_alu_op     <= 3'b0;
            EX_halt       <= 1'b0;
            EX_rs1_data   <= 64'h0;
            EX_rs2_data   <= 64'h0;
            EX_imm64      <= 64'h0;
            EX_rs1        <= 5'h0;
            EX_rs2        <= 5'h0;
            EX_rd         <= 5'h0;
        end else begin
            EX_alu_src    <= ID_alu_src;
            EX_mem_to_reg <= ID_mem_to_reg;
            EX_reg_write  <= ID_reg_write;
            EX_mem_read   <= ID_mem_read;
            EX_mem_write  <= ID_mem_write;
            EX_alu_op     <= ID_alu_op;
            EX_halt       <= ID_halt;
            EX_rs1_data   <= ID_rf_data_rs1;
            EX_rs2_data   <= ID_rf_data_rs2;
            EX_imm64      <= ID_imm64;
            EX_rs1        <= ID_rs1;
            EX_rs2        <= ID_rs2;
            EX_rd         <= ID_rd;
        end
    end


    //=================================================================
    //                          EX stage
    //=================================================================
    assign forwardA =
        (MEM_reg_write && (MEM_rd != 5'd0) && (MEM_rd == EX_rs1)) ? 2'b10 :
        (WB_reg_write  && (WB_rd  != 5'd0) && (WB_rd  == EX_rs1)) ? 2'b01 : 2'b00;

    assign forwardB =
        (MEM_reg_write && (MEM_rd != 5'd0) && (MEM_rd == EX_rs2)) ? 2'b10 :
        (WB_reg_write  && (WB_rd  != 5'd0) && (WB_rd  == EX_rs2)) ? 2'b01 : 2'b00;

    assign forwardA_data = (forwardA == 2'b10) ? MEM_alu_result :
                           (forwardA == 2'b01) ? WB_write_data  :
                                                 EX_rs1_data;

    assign forwardB_data = (forwardB == 2'b10) ? MEM_alu_result :
                           (forwardB == 2'b01) ? WB_write_data  :
                                                 EX_rs2_data;

    assign alu_lhs = forwardA_data;
    assign alu_rhs = EX_alu_src ? EX_imm64 : forwardB_data;

    alu EX_alu(
        .op     (EX_alu_op),
        .lhs    (alu_lhs),
        .rhs    (alu_rhs),
        .result (EX_alu_result),
        .zero   (alu_zero),
        .sign   (alu_sign)
    );

    //=================================================================
    //                  EX/MEM pipeline register
    //=================================================================
    always @(posedge clk) begin
        if (reset) begin
            MEM_mem_to_reg <= 1'b0;
            MEM_reg_write  <= 1'b0;
            MEM_mem_read   <= 1'b0;
            MEM_mem_write  <= 1'b0;
            MEM_halt       <= 1'b0;
            MEM_rs2_data   <= 64'h0;
            MEM_alu_result <= 64'h0;
            MEM_zero       <= 1'b0;
            MEM_sign       <= 1'b0;
            MEM_rd         <= 5'h0;
        end else begin
            MEM_mem_to_reg <= EX_mem_to_reg;
            MEM_reg_write  <= EX_reg_write;
            MEM_mem_read   <= EX_mem_read;
            MEM_mem_write  <= EX_mem_write;
            MEM_halt       <= EX_halt;
            MEM_rs2_data   <= forwardB_data;
            MEM_alu_result <= EX_alu_result;
            MEM_zero       <= alu_zero;
            MEM_sign       <= alu_sign;
            MEM_rd         <= EX_rd;
        end
    end


    //=================================================================
    //                          MEM stage
    //=================================================================
    mem64 MEM_dmem(
        .clk          (clk),
        .write_enable (MEM_mem_write),
        .halt         (EX_halt), 
        .address      (MEM_alu_result),
        .write_data   (MEM_rs2_data),
        .read_data    (MEM_read_data)
    );

    //=================================================================
    //                  MEM/WB pipeline register
    //=================================================================
    always @(posedge clk) begin
        if (reset) begin
            WB_reg_write  <= 1'b0;
            WB_rd         <= 5'h0;
            WB_alu_result <= 64'h0;
            WB_mem_rddata <= 64'h0;
            WB_mem_to_reg <= 1'b0;
        end else begin
            WB_reg_write  <= MEM_reg_write;
            WB_rd         <= MEM_rd;
            WB_alu_result <= MEM_alu_result;
            WB_mem_rddata <= MEM_read_data;
            WB_mem_to_reg <= MEM_mem_to_reg;
        end
    end


    //=================================================================
    //                          WB stage
    //=================================================================
    assign WB_write_data = WB_mem_to_reg ? WB_mem_rddata : WB_alu_result;

endmodule