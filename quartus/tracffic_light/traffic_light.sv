module traffic_light(
    input logic clk, rst,
    output logic r, y, g
);

    typedef enum logic [2:0] {S0,S1,S2,S3,S4,S5,S6,S7} state_t;
    state_t s, ns;
    
    logic clk0;      // PLL output (10MHz)
    logic locked;    // PLL lock signal
    logic clk_1hz;   // 1Hz signal for state transitions

    // PLL Instance
    pll pll1(
        .refclk(clk),   
        .rst(1'b0),      
        .outclk_0(clk0), 
        .locked(locked)  
    );

    // Clock Divider Instance
    // Yahan humne instance ka naam 'cd1' rakha hai aur signal 'clk_1hz'
    clock_divider cd1 (
        .clk_in(clk0),    // 10 MHz Input from PLL
        .rst(rst),        // Proper reset connection
        .clk_out(clk_1hz) // 1 Hz Output
    );

    // Combinational Logic (Moore)
    always_comb begin
        case(s)
            S0: begin ns=S1; {r,y,g}=3'b100; end
            S1: begin ns=S2; {r,y,g}=3'b100; end
            S2: begin ns=S3; {r,y,g}=3'b100; end
            S3: begin ns=S4; {r,y,g}=3'b110; end
            S4: begin ns=S5; {r,y,g}=3'b001; end
            S5: begin ns=S6; {r,y,g}=3'b001; end
            S6: begin ns=S7; {r,y,g}=3'b001; end
            S7: begin ns=S0; {r,y,g}=3'b010; end
            default: begin ns=S0; {r,y,g}=3'b100; end
        endcase
    end

    // Sequential Logic
    // Ab transitions har 1 second (clk_1hz) par hongi
    always_ff @(posedge clk_1hz or posedge rst) begin
        if (rst) begin
            s <= S0;
        end else if (locked) begin
            s <= ns;
        end
    end

endmodule

// Clock Divider Module
module clock_divider (
    input  logic clk_in,   // 10 MHz Input
    input  logic rst,      // Reset
    output logic clk_out   // 1 Hz Output
);
    logic [22:0] counter;

    always_ff @(posedge clk_in or posedge rst) begin
        if (rst) begin
            counter <= 0;
            clk_out <= 0;
        end else begin
            if (counter == 4999999) begin 
                counter <= 0;
                clk_out <= ~clk_out;
            end else begin
                counter <= counter + 1;
            end
        end
    end
endmodule