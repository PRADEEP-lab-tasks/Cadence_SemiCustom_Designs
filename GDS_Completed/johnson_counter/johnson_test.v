`timescale 1ns/1ps
module tb_johnson;

    localparam N = 4;

    // DUT I/O
    reg                 clk;
    reg                 rst_n;
    reg                 en;
    wire [N-1:0]        q;

    // Instantiate DUT
    john_counter #(.N(N)) dut (
        .clk  (clk),
        .rst_n(rst_n),
        .en   (en),
        .q    (q)
    );

    // Clock: 100 MHz (10 ns period)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Precomputed expected sequence for N=4 starting from all-zeros
    // Sequence length = 2N = 8: 0000 -> 0001 -> 0011 -> 0111 -> 1111 -> 1110 -> 1100 -> 1000 -> repeat
    reg [N-1:0] exp_seq [0:(2*N)-1];
    integer i;

    initial begin
        exp_seq[0] = 4'b0000;
        exp_seq[1] = 4'b0001;
        exp_seq[2] = 4'b0011;
        exp_seq[3] = 4'b0111;
        exp_seq[4] = 4'b1111;
        exp_seq[5] = 4'b1110;
        exp_seq[6] = 4'b1100;
        exp_seq[7] = 4'b1000;
    end

    // Stimulus and checks
    initial begin
        rst_n = 1'b0; en = 1'b0;
        @(negedge clk);
        rst_n = 1'b0; en = 1'b1;   // Enable early; reset dominates
        repeat (2) @(negedge clk);
        rst_n = 1'b1;              // Release reset to start sequence

        // Check first 16 cycles (two full periods)
        for (i = 0; i < 16; i = i + 1) begin
            @(posedge clk);
            // Index into expected sequence (wrap every 2N steps)
            if (q !== exp_seq[i % (2*N)]) begin
                $display("[%0t] ERROR: expected %b, got %b at i=%0d", $time, exp_seq[i % (2*N)], q, i);
                $finish;
            end
        end

        $display("[%0t] PASS: Johnson counter N=%0d sequence OK", $time, N);
        $finish;
    end

endmodule
