`timescale 1ns/1ps
module counter_tb;
    reg clk = 0, rstN = 0, enable = 0, load = 0;
    reg [3:0] loadValue = 0;
    wire [3:0] count;
    integer errorCount = 0;

    counter dut (.clk(clk), .rstN(rstN), .enable(enable),
                 .load(load), .loadValue(loadValue), .count(count));

    always #5 clk = ~clk;

    task checkCount(input [3:0] expected, input [8*24-1:0] label);
        begin
            if (count !== expected) begin
                $display("FAIL %0s: expected %0d, got %0d", label, expected, count);
                errorCount = errorCount + 1;
            end else
                $display("PASS %0s: count = %0d", label, count);
        end
    endtask

    initial begin
        $dumpfile("counter.vcd");
        $dumpvars(0, counter_tb);
        repeat (2) @(posedge clk); #1 checkCount(4'd0, "reset");
        rstN = 1; enable = 1;
        repeat (5) @(posedge clk); #1 checkCount(4'd5, "count to 5");
        enable = 0;
        repeat (3) @(posedge clk); #1 checkCount(4'd5, "paused");
        enable = 1;
        repeat (11) @(posedge clk); #1 checkCount(4'd0, "wraparound");
        loadValue = 4'd9; load = 1;
        @(posedge clk); #1 checkCount(4'd9, "load 9");
        load = 0;
        if (errorCount == 0) $display("ALL TESTS PASSED");
        else $display("%0d TEST(S) FAILED", errorCount);
        $finish;
    end
endmodule
