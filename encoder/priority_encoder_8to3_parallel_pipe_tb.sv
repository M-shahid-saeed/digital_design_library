module priority_encoder_8to3_parallel_pipe_tb();

logic clk,ena;
logic [7:0]in;
logic [2:0]out;

integer pass;
integer fail;

priority_encoder_8to3_parallel_pipe dut(
.clk(clk),
.ena(ena),
.in(in),
.out(out));

initial clk=0;
always #5 clk=~clk;

initial begin
pass=0;
fail=0;
end

task automatic run_time(
input logic [7:0]ip,
input logic [2:0]expected);
begin
in=ip;
ena=1'b1;

@(posedge clk);
@(posedge clk);

if(out==expected) begin
$display("PASS in=%b out=%0d",ip,out);
pass=pass+1;
end
else begin
$display("FAIL in=%b out=%0d exp=%0d",ip,out,expected);
fail=fail+1;
end
end
endtask

initial begin
ena=1'b1;

run_time(8'b00000001,3'd0);
run_time(8'b00000010,3'd1);
run_time(8'b00000100,3'd2);
run_time(8'b00001000,3'd3);
run_time(8'b00010000,3'd4);
run_time(8'b00100000,3'd5);
run_time(8'b01000000,3'd6);
run_time(8'b10000000,3'd7);
run_time(8'b00010001,3'd4);
run_time(8'b10101010,3'd7);
run_time(8'b00000000,3'd0);

$display("TEST COMPLETE PASS=%0d FAIL=%0d",pass,fail);
$stop;
end

endmodule

