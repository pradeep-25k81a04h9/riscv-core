`timescale 1ns/1ps

module fibonacci_core_tb;

    reg clk;
    reg reset;

    riscv_core #(
        .HEX_FILE("fibonacci.hex"),
        .PROGRAM_WORDS(10)
    ) dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("fibonacci_core.vcd");
        $dumpvars(0, fibonacci_core_tb);

        clk = 0;
        reset = 1;

        #20;
        reset = 0;

        repeat (80) @(negedge clk);

        $display("===== FIBONACCI TEST =====");

        $display("x5 = %0d", dut.RF.registers[5]);
        $display("x6 = %0d", dut.RF.registers[6]);

        if ((dut.RF.registers[5] === 32'd55) &&
            (dut.RF.registers[6] === 32'd89))
            $display("FIBONACCI PROGRAM: PASS");
        else
            $display("FIBONACCI PROGRAM: FAIL");

        $finish;
    end

endmodule