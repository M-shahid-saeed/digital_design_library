module priority_encoder_8to3_parallel_pipe_tb;
logic clk,ena;
logic [7:0]in;
logic [2:0]out;
integer pass=0,fail=0;
priority_encoder_8to3_parallel_pipe dut(.*);
initial clk=0;
always #5 clk=~clk;
function [2:0]get_exp(logic [7:0]v);
for(int i=7;i>=0;i--) if(v[i]) return i[2:0];
return 3'd0;
endfunction
task automatic run_test(input logic [7:0]ip);
logic [2:0]exp;
exp=get_exp(ip);
in=ip;ena=1'b1;
repeat(2) @(posedge clk);
#1;
if(out===exp) begin
$display("PASS: in=%b out=%0d",ip,out);
pass++;
end else begin
$display("FAIL: in=%b out=%0d exp=%0d",ip,out,exp);
fail++;
end
endtask
initial begin
for(int i=0;i<8;i++) run_test(1<<i);
run_test(8'b00010001);
run_test(8'b10101010);
run_test(8'b11111111);
repeat(10) run_test($urandom_range(0,255));
$display("RESULT: PASS=%0d FAIL=%0d",pass,fail);
$finish;
end
endmodule