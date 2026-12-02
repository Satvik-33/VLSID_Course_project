* 4-bit Combinational Brent-Kung Carry Look-Ahead Adder (Static CMOS)
* Matches Verilog module cla4_comb in cla42.v
* Total transistor count: 64T (pg_block) + 74T (brent_kung_carry) + 40T (sum_block) = 178T
* Dependencies: ../LIB/cmos_gates.sp, pg_block.sp, brent_kung_carry.sp, sum_block.sp

.subckt cla4_comb a3 a2 a1 a0 b3 b2 b1 b0 cin s3 s2 s1 s0 cout VDD VSS
XPG a3 a2 a1 a0 b3 b2 b1 b0 p3 p2 p1 p0 g3 g2 g1 g0 VDD VSS pg_block
XBK p3 p2 p1 p0 g3 g2 g1 g0 cin cout c3b c2 c1 c0 VDD VSS brent_kung_carry
XSB p3 p2 p1 p0 c3b c2 c1 c0 s3 s2 s1 s0 VDD VSS sum_block
.ends cla4_comb
