// Testbench for Universal Shift Register
// Compatible with Cadence 21.15

`timescale 1ns/1ps

module tb_usr;

    // Parameters
    parameter WIDTH = 8;
    parameter CLOCK_PERIOD = 10; // 10ns = 100MHz

    // Testbench signals
    reg                 clk;
    reg                 rst_n;
    reg [1:0]           mode;
    reg                 serial_in_l;
    reg                 serial_in_r;
    reg [WIDTH-1:0]     parallel_in;
    wire [WIDTH-1:0]    data_out;
    wire                serial_out_l;
    wire                serial_out_r;

    // Mode definitions
    localparam HOLD         = 2'b00;
    localparam SHIFT_LEFT   = 2'b01;
    localparam SHIFT_RIGHT  = 2'b10;
    localparam PARALLEL_LOAD = 2'b11;

    // DUT instantiation
    universal_shift_register #(
        .WIDTH(WIDTH)
    ) dut (
        .clk(clk),
        .rst_n(rst_n),
        .mode(mode),
        .serial_in_l(serial_in_l),
        .serial_in_r(serial_in_r),
        .parallel_in(parallel_in),
        .data_out(data_out),
        .serial_out_l(serial_out_l),
        .serial_out_r(serial_out_r)
    );

    // Clock generation
    initial begin
        clk = 0;
        forever #(CLOCK_PERIOD/2) clk = ~clk;
    end

    // Test stimulus
    initial begin
        // Initialize signals
        rst_n = 0;
        mode = HOLD;
        serial_in_l = 0;
        serial_in_r = 0;
        parallel_in = 8'h00;

        // Reset sequence
        $display("Starting Universal Shift Register Test");
        $display("Time=%0t: Reset asserted", $time);
        #(CLOCK_PERIOD * 2);
        rst_n = 1;
        $display("Time=%0t: Reset released", $time);
        #(CLOCK_PERIOD);

        // Test 1: Parallel Load
        $display("\n=== Test 1: Parallel Load ===");
        mode = PARALLEL_LOAD;
        parallel_in = 8'hA5;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Parallel load 0xA5, Output: 0x%02h", $time, data_out);
        
        // Test 2: Hold mode
        $display("\n=== Test 2: Hold Mode ===");
        mode = HOLD;
        parallel_in = 8'h00; // Change input but should not affect output
        #(CLOCK_PERIOD * 3);
        $display("Time=%0t: Hold mode, Output: 0x%02h (should remain 0xA5)", $time, data_out);

        // Test 3: Shift Left
        $display("\n=== Test 3: Shift Left ===");
        mode = SHIFT_LEFT;
        serial_in_l = 1;
        repeat(4) begin
            #(CLOCK_PERIOD);
            $display("Time=%0t: Shift left with serial_in=1, Output: 0x%02h, Serial_out_l: %b", 
                     $time, data_out, serial_out_l);
        end

        // Test 4: Shift Right
        $display("\n=== Test 4: Shift Right ===");
        mode = PARALLEL_LOAD;
        parallel_in = 8'hF0;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Load 0xF0 for right shift test, Output: 0x%02h", $time, data_out);
        
        mode = SHIFT_RIGHT;
        serial_in_r = 1;
        repeat(4) begin
            #(CLOCK_PERIOD);
            $display("Time=%0t: Shift right with serial_in=1, Output: 0x%02h, Serial_out_r: %b", 
                     $time, data_out, serial_out_r);
        end

        // Test 5: Continuous shift patterns
        $display("\n=== Test 5: Pattern Shift Test ===");
        mode = PARALLEL_LOAD;
        parallel_in = 8'b10101010;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Load pattern 10101010, Output: 0x%02h", $time, data_out);
        
        mode = SHIFT_LEFT;
        serial_in_l = 0;
        repeat(8) begin
            #(CLOCK_PERIOD);
            $display("Time=%0t: Left shift, Output: 0x%02h", $time, data_out);
        end

        // Test 6: Reset during operation
        $display("\n=== Test 6: Reset During Operation ===");
        mode = PARALLEL_LOAD;
        parallel_in = 8'hFF;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Load 0xFF, Output: 0x%02h", $time, data_out);
        
        rst_n = 0;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Reset asserted, Output: 0x%02h", $time, data_out);
        rst_n = 1;
        #(CLOCK_PERIOD);
        $display("Time=%0t: Reset released, Output: 0x%02h", $time, data_out);

        // End simulation
        $display("\n=== Test Completed ===");
        #(CLOCK_PERIOD * 5);
        $finish;
    end

    // Monitor for debugging
    initial begin
        $monitor("Time=%0t: rst_n=%b, mode=%b, data_out=0x%02h, serial_out_l=%b, serial_out_r=%b", 
                 $time, rst_n, mode, data_out, serial_out_l, serial_out_r);
    end

    // Waveform dump for viewing
    initial begin
        $dumpfile("shift_register.vcd");
        $dumpvars(0, tb_usr);
    end

endmodule
