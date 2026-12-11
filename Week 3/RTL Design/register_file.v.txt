module register_file (
    input wire clk,
    input wire write_enable,
    input wire [4:0] rs1,
    input wire [4:0] rs2,
    input wire [4:0] rd,
    input wire [31:0] write_data,
    output wire [31:0] read_data1,
    output wire [31:0] read_data2
);

    reg [31:0] registers [0:31];

    // Initialize x0 to zero
    initial begin
        registers[0] = 32'b0;
    end

    // Synchronous write operation
    always @(posedge clk) begin
        if (write_enable && rd != 5'd0)
            registers[rd] <= write_data;
    end

    // Asynchronous read operations
    assign read_data1 = (rs1 == 5'd0) ?
                        32'd0 : registers[rs1];

    assign read_data2 = (rs2 == 5'd0) ?
                        32'd0 : registers[rs2];

endmodule