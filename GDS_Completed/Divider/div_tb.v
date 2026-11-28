`timescale 1ns/1ps
module div_tb;
  parameter W = 16;
  reg               clk, rst_n, start;
  reg  [W-1:0]      dividend, divisor;
  wire              busy, done, div_by_zero;
  wire [W-1:0]      quotient, remainder;

  divider #(.W(W)) dut (
    .clk         (clk),
    .rst_n       (rst_n),
    .start       (start),
    .dividend    (dividend),
    .divisor     (divisor),
    .busy        (busy),
    .done        (done),
    .div_by_zero (div_by_zero),
    .quotient    (quotient),
    .remainder   (remainder)
  );

  initial clk = 0;
  always #5 clk = ~clk;

  initial begin
    rst_n    = 0;
    start    = 0;
    dividend = 0;
    divisor  = 0;
    repeat (3) @(posedge clk);
    rst_n = 1;

    // Zero-divisor
    apply_div(100, 0, 1);

    // Known cases
    apply_div(0, 7, 0);
    apply_div(37,5, 0);
    apply_div(16'hFFFF, 16'h00FF, 0);

    // Random
    repeat (50) begin
      apply_div($urandom_range(0,2**W-1),
                $urandom_range(1,2**W-1), 0);
    end

    $display("tb_div PASS");
    $finish;
  end

  task apply_div(
    input [W-1:0] a,
    input [W-1:0] b,
    input         expect_z
  );
    integer q_ref, r_ref;
    begin
      @(posedge clk);
      dividend <= a;
      divisor  <= b;
      start    <= 1'b1;
      @(posedge clk);
      start    <= 1'b0;
      wait (done || div_by_zero);
      if (expect_z) begin
        if (!div_by_zero) begin
          $display("ERROR: expected div_by_zero a=%0d b=%0d", a, b);
          $stop;
        end
      end else begin
        q_ref = a / b;
        r_ref = a % b;
        if (quotient !== q_ref || remainder !== r_ref) begin
          $display("ERROR: a=%0d b=%0d got q=%0d r=%0d exp q=%0d r=%0d",
                   a, b, quotient, remainder, q_ref, r_ref);
          $stop;
        end
      end
      @(posedge clk);
    end
  endtask

endmodule
