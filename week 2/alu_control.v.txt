
`timescale 1ns/1ps

module alu_control (
    input [6:0] opcode,
    input [2:0] funct3,
    input [6:0] funct7,
    output reg [3:0] ALUControl
);

    always @(*) begin
        ALUControl = 4'b1111;

        case (opcode)

            // R-type and I-type arithmetic
            7'b0110011, 7'b0010011: begin
                case (funct3)

                    3'b000: begin
                        if (opcode == 7'b0110011
                            && funct7 == 7'b0100000)
                            ALUControl = 4'b0001; // SUB
                        else
                            ALUControl = 4'b0000; // ADD
                    end

                    3'b111: ALUControl = 4'b0010; // AND
                    3'b110: ALUControl = 4'b0011; // OR
                    3'b100: ALUControl = 4'b0100; // XOR
                    3'b001: ALUControl = 4'b0101; // SLL

                    3'b101: begin
                        if (funct7 == 7'b0100000)
                            ALUControl = 4'b0111; // SRA
                        else
                            ALUControl = 4'b0110; // SRL
                    end

                    3'b010: ALUControl = 4'b1000; // SLT
                    3'b011: ALUControl = 4'b1001; // SLTU

                    default: ALUControl = 4'b1111;

                endcase
            end

            // Load, Store, AUIPC and JALR
            7'b0000011,
            7'b0100011,
            7'b0010111,
            7'b1100111: ALUControl = 4'b0000;

            // Branch comparison
            7'b1100011: begin
                case (funct3)
                    3'b000, 3'b001:
                        ALUControl = 4'b0001;
                    3'b100, 3'b101:
                        ALUControl = 4'b1000;
                    3'b110, 3'b111:
                        ALUControl = 4'b1001;
                    default:
                        ALUControl = 4'b1111;
                endcase
            end

            default: ALUControl = 4'b1111;

        endcase
    end

endmodule
