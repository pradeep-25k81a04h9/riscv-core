`timescale 1ns/1ps

module riscv_core_tb;

    reg clk = 0;
    reg reset = 1;

    riscv_core #(
        .HEX_FILE("sum.hex"),
        .PROGRAM_WORDS(7)
    ) dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, riscv_core_tb);

        #20;
        reset = 0;

        repeat (60) @(negedge clk);

        $display("------------------------");
        $display("SUM PROGRAM RESULT");
        $display("------------------------");

        $display("x5 = %0d",
                 dut.RF.registers[5]);

        $display("x6 = %0d",
                 dut.RF.registers[6]);

        $display("x7 = %0d",
                 dut.RF.registers[7]);

        if (dut.RF.registers[5] === 32'd11 &&
            dut.RF.registers[6] === 32'd10 &&
            dut.RF.registers[7] === 32'd55 &&
            dut.pc_out === 32'h00400018)
            $display("SUM PROGRAM PASSED");
        else
            $fatal(1, "SUM PROGRAM FAILED");

        $finish;
    end

endmodule