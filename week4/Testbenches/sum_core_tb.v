`timescale 1ns/1ps

module sum_core_tb;

    reg clk;
    reg reset;

    riscv_core #(
        .HEX_FILE("sum.hex"),
        .PROGRAM_WORDS(7)
    ) dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("sum_core.vcd");
        $dumpvars(0, sum_core_tb);

        clk = 0;
        reset = 1;

        #20;
        reset = 0;

        repeat (50) @(negedge clk);

        $display("===== SUM PROGRAM TEST =====");
        $display("x7 = %0d", dut.RF.registers[7]);

        if (dut.RF.registers[7] === 32'd55)
            $display("SUM PROGRAM: PASS");
        else
            $display("SUM PROGRAM: FAIL");

        $finish;
    end

endmodule