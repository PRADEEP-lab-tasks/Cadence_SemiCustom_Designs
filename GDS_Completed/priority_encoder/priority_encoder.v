`timescale 1ns/1ps
module priority_encoder #(
  parameter WIDTH = 16,
  parameter IDXW  = 4    // set IDXW = ceil(log2(WIDTH))
)(
  input  wire                clk,
  input  wire                rst_n,
  input  wire [WIDTH-1:0]    in,
  output reg                 valid,
  output reg [IDXW-1:0]      index
);

  integer i;
  reg                v_d;
  reg [IDXW-1:0]     idx_d;
  reg c;
  reg found_high_bit;
  always @(*) begin
    v_d   = |in;
    idx_d = {IDXW{1'b0}};
    found_high_bit = 1'b0;
    for (i = WIDTH-1; i >= 0; i = i-1) begin
      if (in[i] && !found_high_bit) begin
        idx_d = i[IDXW-1:0];
    	found_high_bit = 1'b1;
      end
    end
  end

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      valid <= 1'b0;
      index <= {IDXW{1'b0}};
    end else begin
      valid <= v_d;
      index <= idx_d;
    end
  end
endmodule
