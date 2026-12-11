`timescale 1ns/1ps
module decoder (
    input [31:0] instruction,

    output [6:0] opcode,
    output [2:0] funct3,
    output [6:0] funct7,

    output reg RegWrite,
    output reg ALUSrc,
    output reg MemRead,
    output reg MemWrite,
    output reg Branch,
    output reg Jump
);

    // Extract instruction fields
    assign opcode = instruction[6:0];
    assign funct3 = instruction[14:12];
    assign funct7 = instruction[31:25];

    always @(*) begin

        // Default control signals
        RegWrite = 0;
        ALUSrc   = 0;
        MemRead  = 0;
        MemWrite = 0;
        Branch   = 0;
        Jump     = 0;

        case (opcode)

            7'b0110011: begin // R-type
                RegWrite = 1;
            end

            7'b0010011: begin // I-type arithmetic
                RegWrite = 1;
                ALUSrc   = 1;
            end

            7'b0000011: begin // Load
                RegWrite = 1;
                ALUSrc   = 1;
                MemRead  = 1;
            end

            7'b0100011: begin // S-type (Store)
                ALUSrc   = 1;
                MemWrite = 1;
            end

            7'b1100011: begin // B-type (Branch)
                Branch = 1;
            end

            7'b0110111: begin // LUI
                RegWrite = 1;
                ALUSrc   = 1;
            end

            7'b0010111: begin // AUIPC
                RegWrite = 1;
                ALUSrc   = 1;
            end

            7'b1101111: begin // JAL
                RegWrite = 1;
                Jump     = 1;
            end

            7'b1100111: begin // JALR
                RegWrite = 1;
                ALUSrc   = 1;
                Jump     = 1;
            end

            default: begin
                RegWrite = 0;
            end

        endcase
    end
endmodule
