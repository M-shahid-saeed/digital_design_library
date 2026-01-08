module adder32_tb;

logic [31:0]a,b;
logic cin;
logic cout;
logic [31:0] sum;
logic [32:0]expected ;

integer test_case=0;
integer pass_case=0;
integer fail_case=0;

adder32 dut(
.a(a),
.b(b),
.cin(cin),
.sum(sum),
.cout(cout)
);

task run_time(
input logic[31:0]ta,
input logic[31:0]tb,
input logic tc);
begin 
a=ta;
b=tb;
cin=tc;
expected = ta+tb+tc;
test_case++;
if({cout,sum}===expected)begin
pass_case++;
$display("pass");
$display("no:%d, pass:%d",test_case,pass_case);
end
else begin
fail_case++;
$display("fail");
$display("no:%d",test_case);
end
end
endtask

initial begin

run_time(32'h00000001,32'h10000000,1'b0);
run_time(32'h0000_0000, 32'h0000_0000, 1'b0);  
run_time(32'hFFFF_FFFF, 32'hFFFF_FFFF, 1'b0); 
run_time(32'hFFFF_FFFF, 32'h0000_0001, 1'b0);  
run_time(32'h8000_0000, 32'h8000_0000, 1'b0);  
run_time(32'h7FFF_FFFF, 32'h0000_0001, 1'b0); 
run_time(32'h0000_0000, 32'h0000_0000, 1'b1);

repeat(1000) begin
run_time($random,$random,$random % 2);
end

if(fail_case > pass_case) begin
$display("yourall fail");
end
else
$display("yourall pass");

end
endmodule
