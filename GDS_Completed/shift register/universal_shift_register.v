// Universal Shift Register
// 8-bit shift register with multiple operation modes
// Compatible with Cadence 21.15
`timescale 1ns/1ps
module universal_shift_register #(
    parameter WIDTH = 8
)(
    input  wire                 clk,        // Clock
    input  wire                 rst_n,      // Active low reset
    input  wire [1:0]           mode,       // Mode select: 00=Hold, 01=Shift Left, 10=Shift Right, 11=Parallel Load
    input  wire                 serial_in_l, // Serial input for left shift
    input  wire                 serial_in_r, // Serial input for right shift
    input  wire [WIDTH-1:0]     parallel_in, // Parallel data input
    output reg  [WIDTH-1:0]     data_out,    // Output data
    output wire                 serial_out_l, // Serial output left (MSB)
    output wire                 serial_out_r  // Serial output right (LSB)
);

    // Mode definitions
    localparam HOLD         = 2'b00;
    localparam SHIFT_LEFT   = 2'b01;
    localparam SHIFT_RIGHT  = 2'b10;
    localparam PARALLEL_LOAD = 2'b11;

    // Main register logic
    always @(posedge clk or negedge rst_n) begin
        if (!rst_n) begin
            data_out <= {WIDTH{1'b0}};
        end else begin
            case (mode)
                HOLD: begin
                    data_out <= data_out;  // Hold current value
                end
                SHIFT_LEFT: begin
                    data_out <= {data_out[WIDTH-2:0], serial_in_l};
                end
                SHIFT_RIGHT: begin
                    data_out <= {serial_in_r, data_out[WIDTH-1:1]};
                end
                PARALLEL_LOAD: begin
                    data_out <= parallel_in;
                end
                default: begin
                    data_out <= data_out;  // Default to hold
                end
            endcase
        end
    end

    // Serial outputs
    assign serial_out_l = data_out[WIDTH-1];  // MSB for left shift out
    assign serial_out_r = data_out[0];        // LSB for right shift out

endmodule
