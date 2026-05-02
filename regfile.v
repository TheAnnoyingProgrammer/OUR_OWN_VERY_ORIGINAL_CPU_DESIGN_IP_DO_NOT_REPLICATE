module regfile(        // Stores and provides register values; 2 reads & 1 write operation
    input  wire        clk,
    input  wire        rst,
    input  wire        regwrite,
    input  wire [4:0]  rs,
    input  wire [4:0]  rt,
    input  wire [4:0]  rd,
    input  wire [31:0] writedata,
    output wire [31:0] A_readdat1,
    output wire [31:0] B_readdat2
);

    reg [31:0] registers [0:31];
    integer i;

    // Reset clears all registers.
    // Write happens on rising clock edge when regwrite is high.
    always @(posedge clk or posedge rst) begin
        if (rst) begin // Reset loop for all Registers
            for (i = 0; i < 32; i = i + 1)
                registers[i] <= 32'b0;
        end
        else if (regwrite) begin
            // Common MIPS convention: register 0 stays 0
            if (rd != 5'd0)
                registers[rd] <= writedata; // Write to all other Registers
        end
    end

    // Combinational reads
    assign A_readdat1 = (rs == 5'd0) ? 32'b0 : registers[rs]; // If 0, then 0 
    assign B_readdat2 = (rt == 5'd0) ? 32'b0 : registers[rt]; // If not 0, then output current Value

endmodule
