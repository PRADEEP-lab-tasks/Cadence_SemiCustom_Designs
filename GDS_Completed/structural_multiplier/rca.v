`timescale 1ns / 1ps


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
