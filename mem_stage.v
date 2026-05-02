`timescale 1ns / 1ps

module mem_stage(
    input wire        clk,
    input wire [31:0] ALUResult,
    input wire [31:0] WriteData,
    input wire [4:0]  WriteReg,
    input wire [1:0]  WBControl,
    input wire        MemWrite,
    input wire        MemRead,
    input wire        Branch,
    input wire        Zero,
    output wire [31:0] ReadData,
    output wire [31:0] ALUResult_out,
    output wire [4:0]  WriteReg_out,
    output wire [1:0]  WBControl_out,
    output wire        PCSrc
);

    wire [31:0] read_data_internal;

    AND and0(
        .membranch(Branch),
        .zero(Zero),
        .PCSrc(PCSrc)
    );

    data_memory dm0(
        .clk(clk),
        .addr(ALUResult),
        .write_data(WriteData),
        .memread(MemRead),
        .memwrite(MemWrite),
        .read_data(read_data_internal)
    );

    mem_wb mwb0(
        .clk(clk),
        .control_wb_in(WBControl),
        .read_data_in(read_data_internal),
        .alu_result_in(ALUResult),
        .write_reg_in(WriteReg),
        .control_wb_out(WBControl_out),
        .read_data(ReadData),
        .mem_alu_result(ALUResult_out),
        .mem_write_reg(WriteReg_out)
    );

endmodule
