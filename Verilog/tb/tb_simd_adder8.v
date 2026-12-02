`timescale 1ns/1ps

module tb_simd_adder8;
    reg clk = 1'b0;
    reg [7:0] a, b;
    reg cin, simd_mode;
    wire [7:0] sum;
    wire [1:0] cout;
    reg [17:0] vector;
    reg [7:0] test_a, test_b;
    reg test_cin, test_mode;
    reg [4:0] low_sum, high_sum;
    reg [8:0] wide_sum;
    reg [9:0] expected;
    integer i;

    simd_adder8 dut (
        .clk(clk),
        .a(a),
        .b(b),
        .cin(cin),
        .simd_mode(simd_mode),
        .sum(sum),
        .cout(cout)
    );

    always #5 clk = ~clk;

    initial begin
        if ($test$plusargs("vcd")) begin
            $dumpfile("simd_adder8.vcd");
            $dumpvars(0, tb_simd_adder8);
        end

        @(negedge clk);
        {a, b, cin, simd_mode} = 18'b0;

        // The mode is the low bit of the vector, so it changes every cycle.
        for (i = 0; i < 262144; i = i + 1) begin
            vector = i[17:0];
            {test_a, test_b, test_cin, test_mode} = vector;
            low_sum = {1'b0, test_a[3:0]} + {1'b0, test_b[3:0]} + test_cin;
            if (test_mode) begin
                high_sum = {1'b0, test_a[7:4]} + {1'b0, test_b[7:4]};
                expected = {high_sum[4], low_sum[4], high_sum[3:0], low_sum[3:0]};
            end else begin
                wide_sum = {1'b0, test_a} + {1'b0, test_b} + test_cin;
                expected = {wide_sum[8], low_sum[4], wide_sum[7:0]};
            end

            @(negedge clk);
            {a, b, cin, simd_mode} = vector + 18'd1;
            @(posedge clk);
            #1;
            if ({cout, sum} !== expected)
                $fatal(1, "SIMD A=%h B=%h Cin=%b Mode=%b: expected %h, got %h",
                       test_a, test_b, test_cin, test_mode, expected, {cout, sum});
        end

        $display("PASS: %0d SIMD vectors across both modes", i);
        $finish;
    end
endmodule
