`timescale 1ns/1ps

module tb_cla4;
    reg clk = 1'b0;
    reg [3:0] a, b;
    reg cin;
    wire [3:0] sum;
    wire cout;
    reg [4:0] expected;
    reg [8:0] vector;
    integer i;

    cla4_top dut (
        .clk(clk),
        .a_in(a),
        .b_in(b),
        .cin_in(cin),
        .sum(sum),
        .cout(cout)
    );

    always #5 clk = ~clk;

    initial begin
        if ($test$plusargs("vcd")) begin
            $dumpfile("cla4.vcd");
            $dumpvars(0, tb_cla4);
        end

        @(negedge clk);
        {a, b, cin} = 9'b0;

        // Drive one vector per cycle while checking the previous capture.
        for (i = 0; i < 512; i = i + 1) begin
            vector = i[8:0];
            expected = {1'b0, vector[8:5]} + {1'b0, vector[4:1]} + vector[0];

            @(negedge clk);
            {a, b, cin} = vector + 9'd1;
            @(posedge clk);
            #1;
            if ({cout, sum} !== expected)
                $fatal(1, "CLA4 A=%h B=%h Cin=%b: expected %h, got %h",
                       vector[8:5], vector[4:1], vector[0], expected, {cout, sum});
        end

        $display("PASS: %0d CLA4 vectors", i);
        $finish;
    end
endmodule
