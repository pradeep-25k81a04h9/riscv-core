`timescale 1ns/1ps

module data_memory (
    input wire clk,
    input wire MemRead,
    input wire MemWrite,
    input wire [31:0] address,
    input wire [31:0] write_data,
    output reg [31:0] read_data
);

    reg [31:0] memory [0:255];
    integer i;

    wire valid_address;

    assign valid_address =
        (address >= 32'h10010000) &&
        (address < 32'h10010400) &&
        (address[1:0] == 2'b00);

    initial begin
        for (i = 0; i < 256; i = i + 1)
            memory[i] = 32'b0;
    end

    // Write operation
    always @(posedge clk) begin
        if (MemWrite && valid_address)
            memory[(address - 32'h10010000) >> 2]
                <= write_data;
    end

    // Read operation
    always @(*) begin
        if (MemRead && valid_address)
            read_data =
                memory[(address - 32'h10010000) >> 2];
        else
            read_data = 32'b0;
    end

endmodule