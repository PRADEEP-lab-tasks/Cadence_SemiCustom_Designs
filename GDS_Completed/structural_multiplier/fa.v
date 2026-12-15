`timescale 1ns / 1ps


module fa(sum, carry, a, b, c);
input a, b, c;
output sum, carry;
    
    assign sum = a^b^c;
    assign carry = a&b | a&c | b&c ;
    
endmodule








`timescale 1ns / 1ps

module multiplier(
    input clk,
    input [3:0] in1,
    input [3:0] in2,
    output reg [7:0] out
    );
    wire [3:0] add1, add2, add3, add4, s1, s2;
    wire z1,z2;
    
    assign add1[0] = in1[0] & in2[0];
    assign add1[1] = in1[0] & in2[1];
    assign add1[2] = in1[0] & in2[2];
    assign add1[3] = in1[0] & in2[3];
    
    assign add2[0] = in1[1] & in2[0];
    assign add2[1] = in1[1] & in2[1];
    assign add2[2] = in1[1] & in2[2];
    assign add2[3] = in1[1] & in2[3];
    
    assign add3[0] = in1[2] & in2[0];
    assign add3[1] = in1[2] & in2[1];
    assign add3[2] = in1[2] & in2[2];
    assign add3[3] = in1[2] & in2[3];
    
    assign add4[0] = in1[3] & in2[0];
    assign add4[1] = in1[3] & in2[1];
    assign add4[2] = in1[3] & in2[2];
    assign add4[3] = in1[3] & in2[3];
    
wire [3:0] add2_shifted = {add1[2:0], 1'b0};
wire [3:0] add3_shifted = {s1[2:0], 1'b0};
wire [3:0] add4_shifted = {s2[2:0], 1'b0};

wire [3:0] final_sum;
wire final_cout;

rca r1 (.in1 (add2), .in2(add2_shifted), .sum(s1), .cout(z1));    
rca r2 (.in1 (add3), .in2(add3_shifted), .sum(s2), .cout(z2));

rca r3 (.in1 (add4), .in2(add4_shifted), .sum(final_sum), .cout(final_cout));

always @(posedge clk) begin
	out[0] <= add1[0];
	out[1] <= s1[0];
	out[2] <= s2[0];
	out[3] <= final_sum[0];
	out[4] <= final_sum[1];
	out[5] <= final_sum[2];
	out[6] <= final_sum[3];
	out[7] <= final_cout;
end

endmodule




module rca(
    input [3:0] in1,
    input [3:0] in2,
    output cout,
    output [3:0] sum
    );
    wire c1,c2,c3;
    fa m1 (.a(in1[0]),.b(in2[0]),.c(1'b0),.sum(sum[0]),.carry(c1));
    fa m2 (.a(in1[1]),.b(in2[1]),.c(c1),.sum(sum[1]),.carry(c2));
    fa m3 (.a(in1[2]),.b(in2[2]),.c(c2),.sum(sum[2]),.carry(c3));
    fa m4 (.a(in1[3]),.b(in2[3]),.c(c3),.sum(sum[3]),.carry(cout));
    
endmodule







module fa(sum, carry, a, b, c);
input a, b, c;
output sum, carry;
    
    assign sum = a^b^c;
    assign carry = a&b | a&c | b&c ;
    
endmodule



