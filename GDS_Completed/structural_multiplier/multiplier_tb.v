`timescale 1ns / 1ps

module multiplier_tb(
    );
    reg [3:0] in1,in2;
    wire [7:0] out;
    reg clk;

    multiplier uut (.in1(in1),.in2(in2),.out(out), .clk(clk));

initial begin
clk = 0;
forever #5 clk = ~clk;
end    
    initial begin
    $display("time\tin1\tin2\tout\tExpected");
    $monitor ("%g\t%b\t%b\t%h\t%d", $time, in1 , in2, out, in1 * in2);
    
    in1=4'b0000; in2=4'b0101; #10;
    in1=4'b0001; in2=4'b1101; #10;
    in1=4'b0010; in2=4'b0101; #10;
    in1=4'b0011; in2=4'b0111; #10;
    in1=4'b1100; in2=4'b1101; #10;
    in1=4'b0110; in2=4'b0100; #10;
    in1=4'b1000; in2=4'b0011; #10;
    in1=4'b1100; in2=4'b1101; #10;
    in1=4'b1110; in2=4'b1011; #10;
    in1=4'b0000; in2=4'b0101; #10;
    in1= {$random}%15; in2={$random}%15; #10;
    in1= {$random}%15; in2={$random}%15; #10;
    in1= {$random}%15; in2={$random}%15; #10;
    in1= {$random}%15; in2={$random}%15; #10;
    $finish;
    end
    
endmodule
