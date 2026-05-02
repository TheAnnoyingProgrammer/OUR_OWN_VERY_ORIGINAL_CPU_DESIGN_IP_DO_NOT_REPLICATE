module control(       // Uses given opcode to generate signals
    input  wire       clk,
    input  wire       rst,
    input  wire [5:0] opcode,
    output reg  [1:0] wb,
    output reg  [2:0] mem,
    output reg  [3:0] ex
);

    // wb  = {RegWrite, MemtoReg}
    // mem = {Branch, MemRead, MemWrite}
    // ex  = {RegDst, ALUOp1, ALUOp0, ALUSrc}

// Based on the table given: 
    always @(*) begin
        // Safe default = all control signals off
        wb  = 2'b00;
        mem = 3'b000;
        ex  = 4'b0000;

        if (rst) begin
            wb  = 2'b00;
            mem = 3'b000;
            ex  = 4'b0000;
        end
        else begin
            case (opcode)
                6'b000000: begin    // R-type
                    // R-format
                    // RegDst=1, ALUOp=10, ALUSrc=0, Branch=0, MemRead=0, MemWrite=0, RegWrite=1, MemtoReg=0
                    wb  = 2'b10;
                    mem = 3'b000;
                    ex  = 4'b1100;
                end

                6'b100011: begin    // Load word
                    // LW
                    // RegDst=0, ALUOp=00, ALUSrc=1, Branch=0, MemRead=1, MemWrite=0, RegWrite=1, MemtoReg=1
                    wb  = 2'b11;
                    mem = 3'b010;
                    ex  = 4'b0001;
                end

                6'b101011: begin    // Store word
                    // SW
                    // RegDst=X, ALUOp=00, ALUSrc=1, Branch=0, MemRead=0, MemWrite=1, RegWrite=0, MemtoReg=X
                    wb  = 2'b00;
                    mem = 3'b001;
                    ex  = 4'b0001;
                end

                6'b000100: begin    // Bracnh Equal
                    // BEQ
                    // RegDst=X, ALUOp=01, ALUSrc=0, Branch=1, MemRead=0, MemWrite=0, RegWrite=0, MemtoReg=X
                    wb  = 2'b00;
                    mem = 3'b100;
                    ex  = 4'b0010;
                end

                default: begin
                    wb  = 2'b00;
                    mem = 3'b000;
                    ex  = 4'b0000;
                end
            endcase
        end
    end

endmodule
