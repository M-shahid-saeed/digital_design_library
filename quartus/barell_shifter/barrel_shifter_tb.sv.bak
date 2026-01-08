module barrel_shifter_tb();
logic [31:0]in;
logic [4:0]shift_amt;
logic dir;
logic [31:0]out;
logic [31:0]expected;
int pass_count;
int fail_count;

barrel_shifter dut(
.in(in),
.shift_amt(shift_amt),
.dir(dir),
.out(out));

task automatic run_time(
input logic [31:0]ip,
input logic [4:0]shift_amtt,
input logic dirr);
in = ip;
shift_amt = shift_amtt;
dir = dirr;

if(dir==0)begin
expected = ip >> shift_amtt;
end
else begin
expected = ip << shift_amtt;
end

#1;
if(out==expected)begin
$display("pass in=%h shift=%0d dir=%0d out=%h",in,shift_amt,dir,out);
pass_count++;
end
else begin
$display("fail in=%h shift=%0d dir=%0d out=%h exp=%h",in,shift_amt,dir,out,expected);
fail_count++;
end
endtask

initial begin
pass_count = 0;
fail_count = 0;

run_time(32'h00000001,5'd2,1'b0);
run_time(32'h00000010,5'd4,1'b0);
run_time(32'h000000FF,5'd8,1'b0);
run_time(32'h80000000,5'd1,1'b1);

repeat(10) begin
run_time($random,$random,$random);
end

$display("TOTAL PASS = %0d",pass_count);
$display("TOTAL FAIL = %0d",fail_count);
$finish;
end
endmodule

