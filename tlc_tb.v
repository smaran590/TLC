// tlc_tb.v - Testbench
`timescale 1ns/1ps

module tlc_tb;

    reg clk;
    reg reset_n;
    wire [2:0] ns_light;
    wire [2:0] ew_light;

    // DUT
    traffic_light_controller dut (
        .clk(clk),
        .reset_n(reset_n),
        .ns_light(ns_light),
        .ew_light(ew_light)
    );

    // Clock: 10 ns period
    always #5 clk = ~clk;

    initial begin
        clk = 0;
        reset_n = 0;
        #20;
        reset_n = 1;
        #500;          // run for 500 ns
        $finish;
    end

    // VCD dump
    initial begin
        $dumpfile("dump.vcd");
        $dumpvars(0, tlc_tb);   // NOTE: testbench module name = tlc_tb
    end

endmodule
