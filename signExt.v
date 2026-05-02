module signExtend(     // Preserves the data value when increasing bit size
    input  wire [15:0] immediate,
    output wire [31:0] extended
);

    // Copy the sign bit (immediate[15]) into the upper 16 bits
    assign extended = {{16{immediate[15]}}, immediate};

endmodule
