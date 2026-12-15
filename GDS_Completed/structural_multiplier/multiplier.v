`timescale 1ns / 1ps
module multiplier(
    input clk,
    input [3:0] in1,
    input [3:0] in2,
    output reg [7:0] out
    );

    wire [3:0] pp0, pp1, pp2, pp3;
    wire [7:0] sum1, sum2, sum3;
    wire c1, c2;

    // Partial products
    assign pp0 = in1 & {4{in2[0]}};
    assign pp1 = in1 & {4{in2[1]}};
    assign pp2 = in1 & {4{in2[2]}};
    assign pp3 = in1 & {4{in2[3]}};

    // Shifted partial products
    wire [7:0] pp1_shifted = {pp1, 1'b0};
    wire [7:0] pp2_shifted = {pp2, 2'b00};
    wire [7:0] pp3_shifted = {pp3, 3'b000};

    // Add partial products
    rca8 r1 (.in1({4'b0000,pp0}), .in2(pp1_shifted), .sum(sum1), .cout(c1));
    rca8 r2 (.in1(sum1), .in2(pp2_shifted), .sum(sum2), .cout(c2));
    rca8 r3 (.in1(sum2), .in2(pp3_shifted), .sum(sum3), .cout());

    always @(posedge clk) begin
        out <= sum3;
    end
endmodule

module rca8(
    input [7:0] in1,
    input [7:0] in2,
    output [7:0] sum,
    output cout
    );
    wire [6:0] carry;
    fa fa0 (.a(in1[0]), .b(in2[0]), .c(1'b0), .sum(sum[0]), .carry(carry[0]));
    fa fa1 (.a(in1[1]), .b(in2[1]), .c(carry[0]), .sum(sum[1]), .carry(carry[1]));
    fa fa2 (.a(in1[2]), .b(in2[2]), .c(carry[1]), .sum(sum[2]), .carry(carry[2]));
    fa fa3 (.a(in1[3]), .b(in2[3]), .c(carry[2]), .sum(sum[3]), .carry(carry[3]));
    fa fa4 (.a(in1[4]), .b(in2[4]), .c(carry[3]), .sum(sum[4]), .carry(carry[4]));
    fa fa5 (.a(in1[5]), .b(in2[5]), .c(carry[4]), .sum(sum[5]), .carry(carry[5]));
    fa fa6 (.a(in1[6]), .b(in2[6]), .c(carry[5]), .sum(sum[6]), .carry(carry[6]));
    fa fa7 (.a(in1[7]), .b(in2[7]), .c(carry[6]), .sum(sum[7]), .carry(cout));
endmodule

module fa(
    input a, b, c,
    output sum, carry
    );
    assign sum = a ^ b ^ c;
    assign carry = (a & b) | (a & c) | (b & c);
endmodule


