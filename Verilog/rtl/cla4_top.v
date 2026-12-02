`timescale 1ns/1ps

module cla4_top (
    input  wire       clk,
    input  wire [3:0] a_in,
    input  wire [3:0] b_in,
    input  wire       cin_in,
    output reg  [3:0] sum,
    output reg        cout
);
    reg [3:0] a_reg, b_reg;
    reg cin_reg;
    wire [3:0] sum_comb;
    wire cout_comb;

    cla4_comb adder (
        .a(a_reg),
        .b(b_reg),
        .cin(cin_reg),
        .sum(sum_comb),
        .cout(cout_comb)
    );

    always @(posedge clk) begin
        a_reg   <= a_in;
        b_reg   <= b_in;
        cin_reg <= cin_in;
        sum     <= sum_comb;
        cout    <= cout_comb;
    end
endmodule
