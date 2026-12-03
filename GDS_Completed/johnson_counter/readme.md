Author: Pradeep L

Johnson Counter (Twisted Ring Counter)
Overview
This project implements a parameterized Johnson Counter (also known as a Twisted Ring Counter) in Verilog HDL.

A Johnson counter is a shift register in which the inverted output of the most significant bit (MSB) is fed back to the least significant bit (LSB). For an N-bit counter, it generates 2N unique states before repeating.

Features
Parameterized counter width (N)
Active-low asynchronous reset (rst_n)
Synchronous enable control (en)
Positive-edge clock triggering
Generates 2N valid Johnson counter states
Synthesizable RTL design
Module Declaration
module john_counter #(
    parameter integer N = 4
)(
    input  wire         clk,
    input  wire         rst_n,
    input  wire         en,
    output reg [N-1:0] q
);
Port Description
Port	Direction	Width	Description
clk	Input	1	Clock signal
rst_n	Input	1	Active-low asynchronous reset
en	Input	1	Counter enable
q	Output	N	Current counter state
Functional Description
The counter operates according to the following rules:

Reset Operation
When rst_n = 0:

q <= {N{1'b0}};
The counter is immediately reset to all zeros, regardless of the clock.

Counting Operation
When:

rst_n = 1
en = 1
At every rising edge of the clock:

q <= { q[N-2:0], ~q[N-1] };
This shifts all bits left and feeds the inverted MSB back into the LSB.

Hold Operation
When:

en = 0
The current state is retained.

State Sequence Example (N = 4)
Starting from reset:

Clock Cycle	Counter State (q)
Reset	0000
1	0001
2	0011
3	0111
4	1111
5	1110
6	1100
7	1000
8	0000
Repeat	...
Since N = 4, the counter produces:

2 × N = 8 states
before repeating.

Timing Behavior
The counter updates on:

posedge clk
and resets on:

negedge rst_n
always @(posedge clk or negedge rst_n)
This makes the reset asynchronous and the counting operation synchronous.

Logic Diagram
        +-----+    +-----+    +-----+    +-----+
  ----->| Q0  |--->| Q1  |--->| Q2  |--->| Q3  |
        +-----+    +-----+    +-----+    +-----+
            ^                           |
            |                           |
            +--------- NOT(Q3) ---------+
The inverted MSB (~Q3) is fed back into the first flip-flop.

Applications
Sequence generators
Digital control circuits
Frequency division
Pattern generation
FSM state encoding
Test pattern generation
Advantages
Simple hardware implementation
Generates twice as many states as a ring counter of the same width
Glitch-free state transitions
Efficient utilization of flip-flops
Example Instantiation
john_counter #(
    .N(4)
) u_john_counter (
    .clk   (clk),
    .rst_n (rst_n),
    .en    (en),
    .q     (q)
);
