module adder32_tb;
logic [31:0]a,b,sum;
logic cin,cout;
logic [32:0]expected;
integer test_case=0,pass_case=0,fail_case=0;
adder32 dut(.*);
task automatic run_time(logic [31:0]ta,logic [31:0]tb,logic tc);
begin 
a=ta;b=tb;cin=tc;
#5;
expected=ta+tb+tc;
test_case++;
if({cout,sum}===expected) begin
pass_case++;
$display("no:%0d PASS",test_case);
end else begin
fail_case++;
$display("no:%0d FAIL inA:%h inB:%h exp:%h got:%h",test_case,ta,tb,expected,{cout,sum});
end
end
endtask
initial begin
run_time(32'h00000001,32'h10000000,1'b0);
run_time(32'h00000000,32'h00000000,1'b0);  
run_time(32'hFFFFFFFF,32'hFFFFFFFF,1'b0); 
run_time(32'hFFFFFFFF,32'h00000001,1'b0);  
run_time(32'h80000000,32'h80000000,1'b0);  
run_time(32'h7FFFFFFF,32'h00000001,1'b0); 
run_time(32'h00000000,32'h00000000,1'b1);
repeat(100) begin
run_time($unsigned($random),$unsigned($random),$random%2);
end
$display("FINAL RESULT: PASS:%0d FAIL:%0d",pass_case,fail_case);
if(fail_case==0) $display("ALL PASS");
else $display("TEST FAILED");
$finish;
end
endmodule