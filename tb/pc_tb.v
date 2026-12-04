`timescale 1ns/1ps

module pc_tb;
    reg clk, reset, enable;
    wire [3:0] count;

    pc uut (.clk(clk), .reset(reset), .enable(enable), .count(count));

    always #5 clk = ~clk;   // flips every 5 ns, so one full clock = 10 ns

    initial begin
        $dumpfile("pc.vcd");
        $dumpvars(0, pc_tb);

        clk = 0; reset = 1; enable = 0;
        #12 reset = 0;
        enable = 1;
        #100 enable = 0;
        #20 $finish;
    end
endmodule