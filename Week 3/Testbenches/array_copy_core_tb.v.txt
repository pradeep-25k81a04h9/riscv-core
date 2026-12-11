`timescale 1ns/1ps

module array_copy_core_tb;

    reg clk;
    reg reset;

    integer i;
    integer errors;

    riscv_core #(
        .HEX_FILE("array_copy.hex"),
        .PROGRAM_WORDS(21)
    ) dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("array_copy_core.vcd");
        $dumpvars(0, array_copy_core_tb);

        clk = 0;
        reset = 1;
        errors = 0;

        #20;
        reset = 0;

        repeat (100) @(negedge clk);

        $display("===== ARRAY COPY TEST =====");

        for (i = 0; i < 5; i = i + 1) begin

            $display("Source[%0d] = %0d, Destination[%0d] = %0d",
                i, dut.DMEM.memory[i],
                i, dut.DMEM.memory[i+8]);

            if ((dut.DMEM.memory[i] !== ((i+1)*10)) ||
                (dut.DMEM.memory[i+8] !== ((i+1)*10)))
                errors = errors + 1;

        end

        if (errors == 0)
            $display("ARRAY COPY PROGRAM: PASS");
        else
            $display("ARRAY COPY PROGRAM: FAIL");

        $finish;
    end

endmodule