`timescale 1ns / 1ps

module mips_pipeline(
    input wire clk,
    input wire rst
);

    // Fetch -> Decode
    wire [31:0] if_id_instr, if_id_npc;

    // Decode -> Execute
    wire [1:0] id_ex_wb;
    wire [2:0] id_ex_mem;
    wire [3:0] id_ex_execute;
    wire [31:0] id_ex_npc;
    wire [31:0] id_ex_readdat1;
    wire [31:0] id_ex_readdat2;
    wire [31:0] id_ex_sign_ext;
    wire [4:0] id_ex_rt, id_ex_rd;
    wire [5:0] id_ex_funct;

    // Execute -> Memory
    wire [1:0] ex_mem_wb;
    wire [2:0] ex_mem_mem;
    wire [31:0] ex_mem_add_result;
    wire ex_mem_zero;
    wire [31:0] ex_mem_alu_result;
    wire [31:0] ex_mem_rdata2;
    wire [4:0] ex_mem_write_reg;

    // Memory -> Writeback
    wire [31:0] mem_read_data;
    wire [31:0] mem_alu_result;
    wire [4:0] mem_write_reg;
    wire [1:0] mem_wb_control;
    wire pcsrc;

    // Writeback -> Decode
    wire regwrite;
    wire [31:0] writedata;
    wire [4:0] writereg;

    fetch F(
        .clk(clk),
        .rst(rst),
        .ex_mem_pc_src(pcsrc),
        .ex_mem_npc(ex_mem_add_result),
        .if_id_instr(if_id_instr),
        .if_id_npc(if_id_npc)
    );

    decode D(
        .clk(clk),
        .rst(rst),
        .wb_reg_write(regwrite),
        .wb_write_reg_location(writereg),
        .mem_wb_write_data(writedata),
        .if_id_instr(if_id_instr),
        .if_id_npc(if_id_npc),
        .id_ex_wb(id_ex_wb),
        .id_ex_mem(id_ex_mem),
        .id_ex_execute(id_ex_execute),
        .id_ex_npc(id_ex_npc),
        .id_ex_readdat1(id_ex_readdat1),
        .id_ex_readdat2(id_ex_readdat2),
        .id_ex_sign_ext(id_ex_sign_ext),
        .id_ex_instr_bits_20_16(id_ex_rt),
        .id_ex_instr_bits_15_11(id_ex_rd),
        .id_ex_funct(id_ex_funct)
    );

    execute E(
        .clk(clk),
        .rst(rst),
        .ctlwb_in(id_ex_wb),
        .ctlm_in(id_ex_mem),
        .ctl_ex_in(id_ex_execute),
        .npc(id_ex_npc),
        .rdata1(id_ex_readdat1),
        .rdata2(id_ex_readdat2),
        .s_extend(id_ex_sign_ext),
        .instr_2016(id_ex_rt),
        .instr_1511(id_ex_rd),
        .funct(id_ex_funct),
        .ctlwb_out(ex_mem_wb),
        .ctlm_out(ex_mem_mem),
        .add_result_out(ex_mem_add_result),
        .zero_out(ex_mem_zero),
        .alu_result_out(ex_mem_alu_result),
        .rdata2_out(ex_mem_rdata2),
        .muxout_out(ex_mem_write_reg)
    );

    mem_stage M(
        .clk(clk),
//      .rst(rst),
        .ALUResult(ex_mem_alu_result),
        .WriteData(ex_mem_rdata2),
        .WriteReg(ex_mem_write_reg),
        .WBControl(ex_mem_wb),
        .MemWrite(ex_mem_mem[0]),
        .MemRead(ex_mem_mem[1]),
        .Branch(ex_mem_mem[2]),
        .Zero(ex_mem_zero),
        .ReadData(mem_read_data),
        .ALUResult_out(mem_alu_result),
        .WriteReg_out(mem_write_reg),
        .WBControl_out(mem_wb_control),
        .PCSrc(pcsrc)
    );

    wb_stage WB(
        .WBControl(mem_wb_control),
        .ReadData(mem_read_data),
        .ALUResult(mem_alu_result),
        .WriteReg(mem_write_reg),
        .RegWrite(regwrite),
        .WriteData(writedata),
        .WriteReg_out(writereg)
    );

endmodule