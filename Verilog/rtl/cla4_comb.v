`timescale 1ns/1ps

module cla4_comb (
    input  wire [3:0] a,
    input  wire [3:0] b,
    input  wire       cin,
    output wire [3:0] sum,
    output wire       cout
);
    wire [3:0] p = a ^ b;
    wire [3:0] g = a & b;
    wire [4:0] carry;

    // Brent-Kung up-sweep for bit groups 1:0, 3:2, and 3:0.
    wire g10 = g[1] | (p[1] & g[0]);
    wire p10 = p[1] & p[0];
    wire g32 = g[3] | (p[3] & g[2]);
    wire p32 = p[3] & p[2];
    wire g30 = g32 | (p32 & g10);
    wire p30 = p32 & p10;

    // Down-sweep for bit group 2:0.
    wire g20 = g[2] | (p[2] & g10);
    wire p20 = p[2] & p10;

    assign carry[0] = cin;
    assign carry[1] = g[0] | (p[0] & cin);
    assign carry[2] = g10 | (p10 & cin);
    assign carry[3] = g20 | (p20 & cin);
    assign carry[4] = g30 | (p30 & cin);

    assign sum = p ^ carry[3:0];
    assign cout = carry[4];
endmodule
