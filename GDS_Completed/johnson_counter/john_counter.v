`timescale 1ns/1ps
module john_counter #(
    parameter integer N = 4          // Width of the counter (states = 2N)
)(
    input  wire                 clk,   // Clock
    input  wire                 rst_n, // Active-low asynchronous reset
    input  wire                 en,    // Count enable, sampled on clk rising edge
    output reg  [N-1:0]         q      // Counter state
);

    // Asynchronous reset, synchronous enable update on posedge clk
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            q <= {N{1'b0}};                     // Reset state to all zeros
        end else if (en) begin
            q <= { q[N-2:0], ~q[N-1] };         // Johnson step: invert MSB into LSB
        end
        // If en == 0, hold previous state
    end

endmodule
