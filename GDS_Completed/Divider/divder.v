`timescale 1ns/1ps
module divider #(
  parameter W = 16
)(
  input  wire             clk,
  input  wire             rst_n,
  input  wire             start,
  input  wire [W-1:0]     dividend,
  input  wire [W-1:0]     divisor,
  output wire             busy,
  output wire             done,
  output wire             div_by_zero,
  output reg  [W-1:0]     quotient,
  output reg  [W-1:0]     remainder
);

  // State encoding
  localparam IDLE = 2'b00,
             RUN  = 2'b01,
             DONE = 2'b10;

  reg [1:0]        state, next_state;
  reg [W-1:0]      Q, D;
  reg [W:0]        R;      // one extra bit
  reg [W-1:0]      cnt;

  assign div_by_zero = (state == IDLE) && start && (divisor == {W{1'b0}});
  assign busy        = (state == RUN);
  assign done        = (state == DONE);

  // Next-state logic
  always @(*) begin
    next_state = state;
    case (state)
      IDLE: if (start && divisor != {W{1'b0}}) next_state = RUN;
      RUN:  if (cnt == {W{1'b0}})              next_state = DONE;
      DONE: next_state = IDLE;
    endcase
  end

  // State & datapath
  always @(posedge clk or negedge rst_n) begin
    if (!rst_n) begin
      state    <= IDLE;
      Q        <= {W{1'b0}};
      D        <= {W{1'b0}};
      R        <= {W+1{1'b0}};
      cnt      <= {W{1'b0}};
      quotient <= {W{1'b0}};
      remainder<= {W{1'b0}};
    end else begin
      state <= next_state;
      case (state)
        IDLE: begin
          if (start && divisor != {W{1'b0}}) begin
            Q   <= dividend;
            D   <= divisor;
            R   <= {W+1{1'b0}};
            cnt <= W-1;
          end
        end
        RUN: begin
          // shift left {R,Q}
          R <= {R[W-1:0], Q[W-1]};
          Q <= {Q[W-2:0], 1'b0};
          // subtract or restore
          if (R >= {1'b0, D}) begin
            R[W:0] <= R - {1'b0, D};
            Q[0]   <= 1'b1;
          end else begin
            Q[0]   <= 1'b0;
          end
          cnt <= cnt - 1;
        end
        DONE: begin
          quotient  <= Q;
          remainder <= R[W-1:0];
        end
      endcase
    end
  end

endmodule

