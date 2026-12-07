`timescale 1ns/1ps
module modn_counter_tb;
  parameter N = 10;
  parameter W = 4;
  reg         clk, rst_n, en;
  wire [W-1:0] count;
  wire         tc;

  modn_counter #(.N(N), .W(W)) dut (
    .clk   (clk),
    .rst_n (rst_n),
    .en    (en),
    .count (count),
    .tc    (tc)
  );

  initial clk = 0;
  always #5 clk = ~clk;

  integer wraps;
  integer i;

  initial begin
    rst_n = 0;
    en    = 0;
    wraps = 0;
    repeat (3) @(posedge clk);
    rst_n = 1;
    en    = 1;

    for (i = 0; i < 50; i = i+1) begin
      @(posedge clk);
      if (tc) wraps = wraps + 1;
      if (count >= N) begin
        $display("ERROR: count out of range %0d", count);
        $stop;
      end
    end

    if (wraps == 0) begin
      $display("ERROR: no wrap detected");
      $stop;
    end

    $display("tb_modn_counter PASS");
    $finish;
  end

endmodule
