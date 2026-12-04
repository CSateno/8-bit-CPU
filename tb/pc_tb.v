`timescale 1ns/1ps

module pc_tb;
    reg clk, reset, enable, load;
    reg [3:0] load_addr;
    wire [3:0] count;

    pc uut (.clk(clk), .reset(reset), .enable(enable),
            .load(load), .load_addr(load_addr), .count(count));

    always #5 clk = ~clk;

    initial begin
        $dumpfile("pc.vcd");
        $dumpvars(0, pc_tb);

        clk = 0; reset = 1; enable = 0; load = 0; load_addr = 0;
        #12 reset = 0; enable = 1;           // count up
        #50 enable = 0; load_addr = 4'd2; load = 1;   // jump to 2
        #10 load = 0; enable = 1;            // count up again
        #50 enable = 0;
        #20 $finish;
    end
endmodule