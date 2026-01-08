module adder32 (
input logic [31:0] a,b,
input logic cin,
output logic cout,
output logic [31:0]sum);

logic [32:0] c;
 assign c[0]=cin;
genvar i;
generate 
for(i=0;i<32;i++) begin  : gen_adder
assign sum[i]=a[i]^b[i]^c[i];
assign c[i+1]=((a[i]^b[i]) & c[i])| (a[i]&b[i]);
end
endgenerate 

assign cout=c[32];
endmodule
