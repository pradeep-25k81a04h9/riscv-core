`timescale 1ns/1ps

module instruction_memory #(
    parameter HEX_FILE = "sum.hex",
    parameter PROGRAM_WORDS = 7
)(
    input wire [31:0] address,
    output reg [31:0] instruction
);

    reg [31:0] memory [0:255];
    integer i;

    initial begin
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 32'h00000013;

        $readmemh(HEX_FILE, memory, 0,
                  PROGRAM_WORDS - 1);
    end

    always @(*) begin
        if (address >= 32'h00400000 &&
            address < 32'h00400400 &&
            address[1:0] == 2'b00)
            instruction =
                memory[(address - 32'h00400000) >> 2];
        else
            instruction = 32'h00000013;
    end

endmodule