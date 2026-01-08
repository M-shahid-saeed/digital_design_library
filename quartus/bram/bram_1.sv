module bram_1(
    input  [7:0] address,
    input        clock,
    input  [7:0] data,
    input        wren,
    output [7:0] q
);

    
    bram bram_inst (
        .address ( address ), 
        .clock   ( clock   ),
        .data    ( data    ),
        .wren    ( wren    ),
        .q       ( q       )  
    );

endmodule