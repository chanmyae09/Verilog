
`timescale 1ns/1ps

module tb_counter;

    reg clk;
    reg reset;
    wire [6:0] seg;
    wire [3:0] an;

    sv_counter #(.LAST(3)) dut(reset, clk, seg, an);

    initial clk = 0;

    always #5 clk  = ~clk;
    initial begin
        $dumpfile("wave.vcd");
        $dumpvars(0, tb_counter);
        reset =1;
        #20 reset = 0;
        #500 ;
        $finish;
    end




endmodule



/*

`timescale 1ns / 1ps

module counter_tb;

    // 1. Declare testbench signals (reg for inputs, wire for outputs)
    reg        clk;
    reg        reset;
    reg        enable;
    wire [3:0] count;

    // 2. Instantiate the Design Under Test (DUT)
    counter dut (
        .clk    (clk),
        .reset  (reset),
        .enable (enable),
        .count  (count)
    );

    // 3. Generate a clock (10ns period = 100MHz)
    initial clk = 0;
    always #5 clk = ~clk;

    // 4. Apply test stimulus
    initial begin
        // Optional: Dump waveforms for viewing in GTKWave or EDA Playground
        $dumpfile("counter_tb.vcd");
        $dumpvars(0, counter_tb);

        // Monitor changes automatically in the console
        $monitor("Time=%0t | reset=%b | enable=%b | count=%0d", $time, reset, enable, count);

        // Initialize all inputs at time 0 to avoid unknown ('x') states
        reset  = 1;
        enable = 0;

        // Release reset after 20ns (2 clock cycles)
        #20 reset = 0;

        // Start counting
        #10 enable = 1;

        // Let it count for 50ns (5 clock cycles), then pause
        #50 enable = 0;

        // Resume counting for 30ns, then end simulation
        #20 enable = 1;
        #30 $finish;
    end

endmodule
*/