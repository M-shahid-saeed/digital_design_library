module mealy_mancestor(
    input logic rst,
    input logic clk,
    input logic i,
    output logic w
);
    typedef enum logic {S0 = 1'b0, S1 = 1'b1} state_1;
    state_1 s, ns;

    logic clko;        
    logic locked; 

    pll_down pll_inst (
        .refclk(clk),     
        .rst(1'b0),        
        .outclk_0(clko), 
        .locked(locked)   
    );

    always_comb begin
        ns = s;   
        w = 1'b0;
        case(s)
            S0: begin
                if(i) begin
                    ns = S1;
                    w = 1'b0; // Logic 1 starts at 0
                end else begin
                    ns = S1;
                    w = 1'b1; // Logic 0 starts at 1
                end
            end
            S1: begin
                if(i) begin
                    ns = S0;
                    w = 1'b1; // Logic 1 transitions 0 -> 1
                end else begin
                    ns = S0;
                    w = 1'b0; // Logic 0 transitions 1 -> 0
                end
            end
            default: ns = S0;
        endcase
    end

    always_ff @(posedge clko or posedge rst) begin
        if(rst) begin
            s <= S0;
        end else if(locked) begin
            s <= ns;
        end
    end
endmodule