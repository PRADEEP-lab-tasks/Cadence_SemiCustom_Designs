`timescale 1ns/1ps
module ring #(
    parameter N = 4            // Width of the ring (states = N)
)(
    input  wire                 clk,    // Clock
    input  wire                 rst_n,  // Active-low asynchronous reset
    input  wire                 en,     // Count enable
    output reg  [N-1:0]         q       // One-hot ring state
);

    // Asynchronous reset, synchronous rotate on posedge clk
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
	q <= {{(N-1){1'b0}}, 1'b1};        // Seed one-hot: LSB=1          
           

        end else if (en) begin
 	q <= { q[N-2:0], q[N-1] };         // Rotate-left by 1  
        end
        // If en == 0, hold state
    end

endmodule



/*`timescale 1ns / 1ps

module ring (
    input  wire       clk,    // clock
    input  wire       rst_n,  // active-low async reset
    input  wire       en,     // enable
    output reg [7:0]  q       // one-hot output
);

    // Dataflow: rotate-left by 1 bit
    wire [7:0] next_q;
    assign next_q = {q[6:0], q[7]};

    // Sequential storage
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n)
            q <= 8'b0000_0001;   // start at 1
        else if (en)
            q <= next_q;
    end

endmodule*/
