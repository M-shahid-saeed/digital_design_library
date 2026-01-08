module priority_encoder_8to3_parallel_pipe#(parameter w=8)(
input logic clk,ena,
input logic [w-1:0]in,
output logic [2:0]out);

logic [2:0]out_u,out_d;
logic valid_up,valid_d;

always_comb begin
valid_up=1'b1;
if(in[7]) out_u=3'd7;
else if(in[6]) out_u=3'd6;
else if(in[5]) out_u=3'd5;
else if(in[4]) out_u=3'd4;
else begin
out_u=3'd0;
valid_up=1'b0;
end
end

always_comb begin
valid_d=1'b1;
if(in[3]) out_d=3'd3;
else if(in[2]) out_d=3'd2;
else if(in[1]) out_d=3'd1;
else if(in[0]) out_d=3'd0;
else begin
out_d=3'd0;
valid_d=1'b0;
end
end

logic [2:0]out_uf,out_df;
logic valid_upf,valid_df;

always_ff @(posedge clk) begin
if(ena) begin
out_uf<=out_u;
out_df<=out_d;
valid_upf<=valid_up;
valid_df<=valid_d;
end
end

logic [2:0]out_uc;

always_comb begin
if(valid_upf)
out_uc=out_uf;
else if(valid_df)
out_uc=out_df;
else
out_uc=3'd0;
end

always_ff @(posedge clk) begin
if(ena)
out<=out_uc;
end

endmodule

