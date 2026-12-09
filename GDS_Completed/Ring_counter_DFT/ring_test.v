
`timescale 1ns/1ps
module tb_ring;

    localparam N = 4;

    // DUT I/O
    reg                 clk;
    reg                 rst_n;
    reg                 en;
    wire [N-1:0]        q;

    // Instantiate DUT
    ring #(.N(N)) dut (
        .clk  (clk),
        .rst_n(rst_n),
        .en   (en),
        .q    (q)
    );

    // Clock: 100 MHz (10 ns)
    initial clk = 1'b0;
    always #5 clk = ~clk;

    // Expected one-hot rotate-left sequence for N=4:
    // 0001 -> 0010 -> 0100 -> 1000 -> repeat
    reg [N-1:0] exp_seq [0:N-1];
    integer i;

    initial begin
        exp_seq[0] = 4'b0001;
        exp_seq[1] = 4'b0010;
        exp_seq[2] = 4'b0100;
        exp_seq[3] = 4'b1000;
    end

    // Stimulus and checks
    initial begin
        rst_n = 1'b0; en = 1'b0;
        @(negedge clk);
        en = 1'b1;                   // Enable ahead of release
        repeat (2) @(negedge clk);
        rst_n = 1'b1;                // Seed to 0001

        // Verify two full cycles
        for (i = 0; i < 8; i = i + 1) begin
            @(posedge clk);
            if (q !== exp_seq[i % N]) begin
                $display("[%0t] ERROR: expected %b, got %b at i=%0d", $time, exp_seq[i % N], q, i);
                $finish;
            end
            // Optional one-hot assertion
            if (^q !== 1'b1) begin   // XOR-reduction equals 1 for one-hot (since exactly one '1')
                $display("[%0t] ERROR: not one-hot: q=%b", $time, q);
                $finish;
            end
        end

        $display("[%0t] PASS: Ring counter N=%0d sequence OK", $time, N);
        $finish;
    end

endmodule




/*`timescale 1ns / 1ps

module ring_test;

    reg        clk;
    reg        rst_n;
    reg        en;
    wire [7:0] q;

    // Instantiate DUT
    ring dut (
        .clk(clk),
        .rst_n(rst_n),
        .en(en),
        .q(q)
    );

    // Clock: 100 MHz (10 ns period)
    initial clk = 0;
    always #5 clk = ~clk;

    // Expected sequence
    reg [7:0] expected [0:7];
    integer i;

    initial begin
        expected[0] = 8'b0000_0001;
        expected[1] = 8'b0000_0010;
        expected[2] = 8'b0000_0100;
        expected[3] = 8'b0000_1000;
        expected[4] = 8'b0001_0000;
        expected[5] = 8'b0010_0000;
        expected[6] = 8'b0100_0000;
        expected[7] = 8'b1000_0000;
    end

    // Waveform dump
    initial begin
        $dumpfile("ring_test.vcd");
        $dumpvars(0, ring_test);
    end

    // Timeout safeguard
    initial begin
        #2000;
        $display("TIMEOUT: Simulation exceeded limit");
        $finish;
    end

    initial begin
        // Apply reset
        rst_n = 0;
        en    = 0;
        #20;

        // Release reset and enable counting
        rst_n = 1;
        en    = 1;

        // Check 3 full cycles
        for (i = 0; i < 24; i = i + 1) begin
            #10;
            if (q !== expected[i % 8]) begin
                $display("ERROR @ %0t ns: got %b, expected %b", $time, q, expected[i % 8]);
                $finish;
            end else begin
                $display("PASS @ %0t ns: q = %b", $time, q);
            end
        end

        $display(" All checks passed");
        $finish;
    end

endmodule*/


