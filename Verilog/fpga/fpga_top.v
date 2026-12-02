`timescale 1ns/1ps

module fpga_top (
    input  wire       clk,
    input  wire [8:0] sw,
    output wire [4:0] led
);
    cla4_top adder (
        .clk(clk),
        .a_in(sw[3:0]),
        .b_in(sw[7:4]),
        .cin_in(sw[8]),
        .sum(led[3:0]),
        .cout(led[4])
    );
endmodule
