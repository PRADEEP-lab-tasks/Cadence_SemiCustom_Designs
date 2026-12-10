`timescale 1ns/1ps
module PE_tb;
  parameter WIDTH = 16;
  parameter IDXW  = 4;
  reg  clk, rst_n;
  reg  [WIDTH-1:0] in;
  wire valid;
  wire [IDXW-1:0] index;

  
  priority_encoder #(.WIDTH(WIDTH), .IDXW(IDXW)) dut (
    .clk    (clk),
    .rst_n  (rst_n),
    .in     (in),
    .valid  (valid),
    .index  (index)
  );

  initial clk = 0;
  always #5 clk = ~clk;

  function integer msb_idx(input [WIDTH-1:0] v);
    integer i;
    begin
      msb_idx = 0;
      for (i = WIDTH-1; i >= 0; i = i-1)
        if (v[i]) begin
          msb_idx = i;
        end
    end
  endfunction

  initial begin
    rst_n = 0;
    in    = 0;
    repeat (3) @(posedge clk);
    rst_n = 1;

    drive(0);
    drive(1);
    drive(16'h8000);
    drive(16'h00F0);
    drive(16'hAAAA);

    repeat (100) drive($urandom);

    $display("tb_prio_enc PASS");
    $finish;
  end

  task drive(input [WIDTH-1:0] v);
    integer exp_v;
    integer exp_i;
    begin
      @(posedge clk);
      in = v;
      exp_v = |v;
      exp_i = msb_idx(v);
      @(posedge clk);
      if (valid !== exp_v) begin
        $display("ERROR: valid mismatch in=%h", v);
        $stop;
      end
      if (valid && (index !== exp_i)) begin
        $display("ERROR: index mismatch in=%h got=%0d exp=%0d",
                 v, index, exp_i);
        $stop;
      end
    end
  endtask

endmodule
