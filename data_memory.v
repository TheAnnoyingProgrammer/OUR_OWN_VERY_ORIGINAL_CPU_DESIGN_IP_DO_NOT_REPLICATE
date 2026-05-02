// TEST 1: Memory read
// ALUResult provides the memory address (address 4 here)
// Since MemRead = 1 and MemWrite = 0, data_memory outputs DMEM[4] on ReadData  
`timescale 1ns / 1ps

module data_memory(
    input wire        clk,
    input wire [31:0] addr,
    input wire [31:0] write_data,
    input wire        memread,
    input wire        memwrite,
    output reg [31:0] read_data
);

    reg [31:0] DMEM [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            DMEM[i] = 32'b0;

        $readmemb("data.txt", DMEM);
        read_data = 32'b0;
    end

// TEST 3: Read-after-write verification
// Read the same memory location again to confirm the previous write succeeded
// If ReadData matches WriteData, the memory write worked correctly
    always @(*) begin
        if (memread)
            read_data = DMEM[addr];
        else
            read_data = 32'b0;
    end

    always @(posedge clk) begin
        if (memwrite)
            DMEM[addr] <= write_data;
    end

endmodule
