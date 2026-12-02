`timescale 1ns/1ps

module simd_adder8 (
    input  wire       clk,
    input  wire [7:0] a,
    input  wire [7:0] b,
    input  wire       cin,
    input  wire       simd_mode,
    output reg  [7:0] sum,
    output reg  [1:0] cout
);
    reg [7:0] a_reg, b_reg;
    reg cin_reg, mode_reg;
    wire [3:0] sum_lo, sum_hi;
    wire cout_lo, cout_hi;
    wire cin_hi = mode_reg ? 1'b0 : cout_lo;

    cla4_comb lower_lane (
        .a(a_reg[3:0]),
        .b(b_reg[3:0]),
        .cin(cin_reg),
        .sum(sum_lo),
        .cout(cout_lo)
    );

    cla4_comb upper_lane (
        .a(a_reg[7:4]),
        .b(b_reg[7:4]),
        .cin(cin_hi),
        .sum(sum_hi),
        .cout(cout_hi)
    );

    always @(posedge clk) begin
        a_reg    <= a;
        b_reg    <= b;
        cin_reg  <= cin;
        mode_reg <= simd_mode;
        sum      <= {sum_hi, sum_lo};
        cout     <= {cout_hi, cout_lo};
    end
endmodule
