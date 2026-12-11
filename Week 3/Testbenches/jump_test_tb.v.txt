`timescale 1ns/1ps

module riscv_core_tb;

    reg clk = 0;
    reg reset;

    riscv_core #(
        .HEX_FILE("jump_test.hex"),
        .PROGRAM_WORDS(7)
    ) dut (
        .clk(clk),
        .reset(reset)
    );

    always #5 clk = ~clk;

    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, riscv_core_tb);

        reset = 1;
        #20;
        reset = 0;

        repeat (30) @(negedge clk);

        $display("Final PC = %h", dut.pc_out);
        $display("x1 = %h", dut.RF.registers[1]);
        $display("x5 = %d", dut.RF.registers[5]);
        $display("x6 = %d", dut.RF.registers[6]);
        $display("x7 = %d", dut.RF.registers[7]);
        $display("x0 = %h", dut.RF.registers[0]);

        if (dut.RF.registers[1] === 32'h00400008 &&
            dut.RF.registers[5] === 32'd10 &&
            dut.RF.registers[6] === 32'd20 &&
            dut.RF.registers[7] === 32'd30 &&
            dut.RF.registers[0] === 32'd0 &&
            dut.pc_out === 32'h00400018)

            $display("PASS: JAL AND JALR PROGRAM");

        else
            $fatal(1, "FAIL: JAL AND JALR PROGRAM");

        $finish;
    end

endmodule