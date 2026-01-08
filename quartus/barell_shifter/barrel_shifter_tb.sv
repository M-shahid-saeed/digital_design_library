module barrel_shifter_tb;
logic [31:0]in,out,expected;
logic [4:0]shift_amt;
logic dir;
int pass_count=0,fail_count=0;
barrel_shifter dut(.*);
task automatic run_time(logic [31:0]ip,logic [4:0]sa,logic d);
begin
in=ip;shift_amt=sa;dir=d;
expected=(d==0)?(ip>>sa):(ip<<sa);
#1;
if(out===expected)begin
$display("PASS in=%h shift=%0d dir=%b out=%h",ip,sa,d,out);
pass_count++;
end else begin
$display("FAIL in=%h shift=%0d dir=%b out=%h exp=%h",ip,sa,d,out,expected);
fail_count++;
end
end
endtask
initial begin
run_time(32'hFFFFFFFF,5'd4,1'b0);
run_time(32'hFFFFFFFF,5'd4,1'b1);
run_time(32'h00000001,5'd31,1'b1);
run_time(32'h80000000,5'd31,1'b0);
repeat(20) begin
run_time($random,$random%32,$random%2);
end
$display("TOTAL PASS=%0d FAIL=%0d",pass_count,fail_count);
$finish;
end
endmodule