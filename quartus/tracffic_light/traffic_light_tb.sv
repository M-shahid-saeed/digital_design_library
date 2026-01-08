`timescale 1ns/1ps

module traffic_light_tb();

    // Signals
    logic clk;
    logic rst;
    logic r, y, g;

    // Instantiate the Unit Under Test (UUT)
    traffic_light uut (
        .clk(clk),
        .rst(rst),
        .r(r),
        .y(y),
        .g(g)
    );

    // Clock Generation: 10 MHz (100ns period -> 50ns half-period)
    initial begin
        clk = 0;
        forever #10 clk = ~clk;
    end

    // Stimulus Block
    initial begin
        // Initialize
        rst = 1;
        
        // Wait for 200ns to ensure reset is captured
        #200;
        rst = 0;

        // Monitor outputs in the console
        $display("Time\t RST\t R Y G \t State Interpretation");
        $monitor("%0t\t %b\t %b %b %b", $time, rst, r, y, g);

        // Run for enough time to see multiple cycles
        // 8 states * 100ns = 800ns minimum for one full cycle
        #2000;

        $display("Simulation Finished");
        $finish;
    end

    // Optional: VCD File for Waveform Viewing
    initial begin
        $dumpfile("traffic_light.vcd");
        $dumpvars(0, traffic_light_tb);
    end

endmodule