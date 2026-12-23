`timescale 1ns/1ps
// Self-checking testbench for Swynex Task 01.
module tb_digital_controller;
    reg clk = 1'b0;
    reg reset, enable, input_a, input_b;
    wire output_y;
    integer passed = 0;
    integer failed = 0;
    integer i;
    reg expected;

    digital_controller dut (.clk(clk), .reset(reset), .enable(enable),
                            .input_a(input_a), .input_b(input_b), .output_y(output_y));
    always #5 clk = ~clk;

    task check_known;
        input [8*32-1:0] label;
        input exp;
        begin
            @(posedge clk); #1;
            if (output_y === exp) begin
                $display("PASS: %0s expected=%b observed=%b", label, exp, output_y);
                passed = passed + 1;
            end else begin
                $display("FAIL: %0s expected=%b observed=%b", label, exp, output_y);
                failed = failed + 1;
            end
        end
    endtask

    initial begin
        // T01: normal enabled operation, all required terms asserted.
        reset=0; enable=1; input_a=1; input_b=1;
        check_known("T01 normal enabled", 1'b1);

        // T02: missing/unknown input represented as X in four-state simulation.
        reset=0; enable=1; input_a=1'bx; input_b=1;
        @(posedge clk); #1;
        if (output_y === 1'bx) begin
            $display("PASS: T02 missing input expected=X observed=X"); passed=passed+1;
        end else begin
            $display("FAIL: T02 missing input expected=X observed=%b", output_y); failed=failed+1;
        end

        // T03: reset asserted; synchronous reset forces output low.
        reset=1; enable=1; input_a=1; input_b=1;
        check_known("T03 reset asserted", 1'b0);

        // Exhaustively check all 16 binary combinations from practice-data.csv.
        for (i=0; i<16; i=i+1) begin
            reset   = (i >> 3) & 1;
            enable  = (i >> 2) & 1;
            input_a = (i >> 1) & 1;
            input_b = i & 1;
            expected = (~reset) & enable & input_a & input_b;
            check_known("exhaustive truth-table row", expected);
        end

        $display("SUMMARY: passed=%0d failed=%0d", passed, failed);
        if (failed != 0) $fatal(1, "One or more tests failed");
        $finish;
    end
endmodule
