`timescale 1ns/1ps
module modn_counter #(
  parameter N = 10,
  parameter W = 4    // set W = ceil(log2(N))
)(
  input  wire         clk,
  input  wire         rst_n,
  input  wire         en,
  output reg  [W-1:0] count,
  output wire         tc    // terminal-count pulse
);

  assign tc = en && (count == (N-1));

  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      count <= {W{1'b0}};
    end else if (en) begin
      if (count == (N-1))
        count <= {W{1'b0}};
      else
        count <= count + 1'b1;
    end
  end

endmodule
