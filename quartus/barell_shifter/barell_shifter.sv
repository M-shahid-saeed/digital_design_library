module barell_shifter(
input logic [31:0]in,
input logic [4:0]shift_amt,
input logic dir,
output logic [31:0]out);
logic [31:0]in_ar,in_arr;
assign in_ar = in << shift_amt ;
assign in_arr = in >> shift_amt ;
assign out= (dir==0) ? in_arr : in_ar;
endmodule 


