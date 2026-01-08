`timescale 1ns/1ps

module mealy_mancestortb();
    logic clk;
    logic i;
    logic rst;
    logic w;

    integer pass_cnt=0;
    integer fail_cnt=0;

    // DUT Instance
    mealy_mancestor dut(
        .clk(clk),
        .i(i),
        .rst(rst),
        .w(w)
    );

    // 20MHz Input Clock Generation
    // Calculation: 1/20MHz = 50ns Period. Half-period = 25ns.
    initial begin
        clk = 0;
        forever #25 clk = ~clk; 
    end

    // Task for checking
    task automatic run_time(
        input logic ip,
        input logic expected
    );
        begin
            i = ip;
            // Hum 10MHz clock (clko) ke hisab se sample karenge
            // Lekin Testbench ki primary clock 20MHz hai
            @(posedge clk); 
            #5; // Strobe delay (Settle hone ka waqt)
            
            if(w === expected) begin
                $display("PASS | Input: %b, Expected: %b, Got: %b", ip, expected, w);
                pass_cnt++;
            end else begin
                $display("FAIL | Input: %b, Expected: %b, Got: %b", ip, expected, w);
                fail_cnt++;
            end
            @(negedge clk);
        end
    endtask

    initial begin
        // Reset and PLL Lock Phase
        rst = 1; i = 0;
        #500; // 20MHz slow hai, isliye reset thora lamba rakha hai
        rst = 0;
        
        // Wait for PLL to lock
        wait(dut.locked == 1'b1);
        #100;

        $display("Starting Manchester Test @ 10MHz Output");

        // Logic 1: 0 -> 1 transition (Har transition 50ns ki hogi)
        run_time(1'b1, 1'b0); 
        run_time(1'b1, 1'b1); 

        // Logic 0: 1 -> 0 transition
        run_time(1'b0, 1'b1); 
        run_time(1'b0, 1'b0); 

        #100;
        $display("--------------------------");
        $display("Final Result (20MHz In / 10MHz Out): PASS = %0d, FAIL = %0d", pass_cnt, fail_cnt);
        $display("--------------------------");
        $finish;
    end
endmodule