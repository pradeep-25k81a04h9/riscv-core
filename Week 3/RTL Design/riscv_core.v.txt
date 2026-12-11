`timescale 1ns/1ps

module riscv_core #(
    parameter HEX_FILE = "sum.hex",
    parameter PROGRAM_WORDS = 7
)(
    input wire clk,
    input wire reset
);

    wire [31:0] pc_out;
    reg [31:0] next_pc;
    wire [31:0] instruction;

    wire [6:0] opcode;
    wire [2:0] funct3;
    wire [6:0] funct7;

    wire RegWrite, ALUSrc;
    wire MemRead, MemWrite;
    wire Branch, Jump;

    wire [4:0] rs1, rs2, rd;

    wire [31:0] read_data1;
    wire [31:0] read_data2;
    wire [31:0] write_back;

    reg [2:0] imm_select;
    wire [31:0] immediate;

    wire [3:0] ALUControl;
    wire [31:0] alu_a, alu_b;
    wire [31:0] alu_result;
    wire zero;

    wire [31:0] memory_data;
    reg branch_taken;

    // Program Counter
    pc pc_unit (
        .clk(clk),
        .reset(reset),
        .next_pc(next_pc),
        .pc_out(pc_out)
    );

    // Instruction Memory
    instruction_memory #(
        .HEX_FILE(HEX_FILE),
        .PROGRAM_WORDS(PROGRAM_WORDS)
    ) imem (
        .address(pc_out),
        .instruction(instruction)
    );

    // Instruction Decoder
    decoder control_unit (
        .instruction(instruction),
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .RegWrite(RegWrite),
        .ALUSrc(ALUSrc),
        .MemRead(MemRead),
        .MemWrite(MemWrite),
        .Branch(Branch),
        .Jump(Jump)
    );

    // Register addresses
    assign rs1 = instruction[19:15];
    assign rs2 = instruction[24:20];
    assign rd  = instruction[11:7];

    // Register File
    register_file RF (
        .clk(clk),
        .write_enable(RegWrite && !reset &&
            ((opcode != 7'h03) || funct3 == 3'b010)),
        .rs1(rs1),
        .rs2(rs2),
        .rd(rd),
        .write_data(write_back),
        .read_data1(read_data1),
        .read_data2(read_data2)
    );

    // Immediate selection
    always @(*) begin
        case (opcode)
            7'b0100011: imm_select = 3'b001;
            7'b1100011: imm_select = 3'b010;
            7'b0110111,
            7'b0010111: imm_select = 3'b011;
            7'b1101111: imm_select = 3'b100;
            default:    imm_select = 3'b000;
        endcase
    end

    // Immediate Generator
    immediate_generator imm_gen (
        .instruction(instruction),
        .imm_select(imm_select),
        .immediate(immediate)
    );

    // ALU Control
    alu_control alu_ctrl (
        .opcode(opcode),
        .funct3(funct3),
        .funct7(funct7),
        .ALUControl(ALUControl)
    );

    // ALU input selection
    assign alu_a =
        (opcode == 7'b0010111) ?
        pc_out : read_data1;

    assign alu_b =
        ALUSrc ? immediate : read_data2;

    // Arithmetic Logic Unit
    alu alu_unit (
        .A(alu_a),
        .B(alu_b),
        .alu_control(ALUControl),
        .result(alu_result),
        .zero(zero)
    );

    // Data Memory
    data_memory DMEM (
        .clk(clk),
        .MemRead(MemRead && funct3 == 3'b010),
        .MemWrite(MemWrite && !reset &&
                  funct3 == 3'b010),
        .address(alu_result),
        .write_data(read_data2),
        .read_data(memory_data)
    );

    // Branch decision
    always @(*) begin
        branch_taken = 0;

        if (Branch) begin
            case (funct3)
                3'b000: branch_taken =
                    (read_data1 == read_data2);

                3'b001: branch_taken =
                    (read_data1 != read_data2);

                3'b100: branch_taken =
                    ($signed(read_data1) <
                     $signed(read_data2));

                3'b101: branch_taken =
                    ($signed(read_data1) >=
                     $signed(read_data2));

                3'b110: branch_taken =
                    (read_data1 < read_data2);

                3'b111: branch_taken =
                    (read_data1 >= read_data2);

                default: branch_taken = 0;
            endcase
        end
    end

    // Next PC selection
    always @(*) begin
        next_pc = pc_out + 32'd4;

        if (Jump) begin
            if (opcode == 7'b1100111)
                next_pc =
                    (read_data1 + immediate)
                    & 32'hfffffffe;
            else
                next_pc = pc_out + immediate;
        end
        else if (branch_taken)
            next_pc = pc_out + immediate;
    end

    // Register write-back selection
    assign write_back =
        Jump ? (pc_out + 32'd4) :
        MemRead ? memory_data :
        (opcode == 7'b0110111) ? immediate :
        alu_result;

endmodule