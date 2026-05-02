`timescale 1ns / 1ps

module wb_stage(
    input wire [1:0]  WBControl,
    input wire [31:0] ReadData,
    input wire [31:0] ALUResult,
    input wire [4:0]  WriteReg,
    output wire       RegWrite,
    output wire [31:0] WriteData,
    output wire [4:0] WriteReg_out
);

    assign RegWrite    = WBControl[1];
    assign WriteData   = WBControl[0] ? ReadData : ALUResult;
    assign WriteReg_out = WriteReg;

endmodule
