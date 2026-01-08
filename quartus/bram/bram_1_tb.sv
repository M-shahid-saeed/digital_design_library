`timescale 1ns / 1ps  // Time unit / Precision

module bram_1_tb();

    // 1. Testbench Signals (Inputs as 'reg', Outputs as 'wire')
    reg [7:0] address;
    reg       clock;
    reg [7:0] data;
    reg       wren;
    wire [7:0] q;

    // 2. Instantiate the Top Module (Unit Under Test - UUT)
    top_module uut (
        .address ( address ),
        .clock   ( clock   ),
        .data    ( data    ),
        .wren    ( wren    ),
        .q       ( q       )
    );

    // 3. Clock Generation (100MHz - 10ns period)
    initial begin
        clock = 0;
        forever #5 clock = ~clock; // Har 5ns baad toggle (Total 10ns cycle)
    end

    // 4. Stimulus Process (Testing the logic)
    initial begin
        // Initialize signals
        address = 0;
        data = 0;
        wren = 0;

        // Wait for 20ns (Global reset period)
        #20;

        // --- Task 1: Write Data to BRAM ---
        $display("Writing data to BRAM...");
        @(posedge clock);
        wren = 1; address = 8'h01; data = 8'hAA; // Address 1 par AA likho
        @(posedge clock);
        address = 8'h02; data = 8'hBB;           // Address 2 par BB likho
        @(posedge clock);
        wren = 0; // Write disable kar do

        #20;

        // --- Task 2: Read Data from BRAM ---
        $display("Reading data from BRAM...");
        @(posedge clock);
        address = 8'h01; // Address 1 read karo
        @(posedge clock);
        // BRAM aksar 1 clock cycle delay deta hai output 'q' par
        $display("At Address 01, Data q = %h", q);

        @(posedge clock);
        address = 8'h02; // Address 2 read karo
        @(posedge clock);
        $display("At Address 02, Data q = %h", q);

        #50;
        $display("Simulation Finished!");
        $finish; // Simulation stop karne ke liye
    end

endmodule