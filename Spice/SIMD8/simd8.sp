* Part II: 8-bit adder built from the Part I CMOS cells.
.include ../../TSMC_180nm.txt
.include ../LIB/cmos_gates.sp
.include ../TSPC_DFF/tspc_dff.sp
.include ../CLA4/pg_block.sp
.include ../CLA4/brent_kung_carry.sp
.include ../CLA4/sum_block.sp
.include ../CLA4/cla4_comb.sp

* cin1 = cout0 AND (NOT simd_mode).
* The two 1x inverters and NAND2 use the library AS, AD, PS and PD.
.subckt carry_gate cout0 simd_mode cin1 vdd vss
XMODE simd_mode wide vdd vss inv_1x
XNAND cout0 wide cin1b vdd vss nand2
XOUT cin1b cin1 vdd vss inv_1x
.ends carry_gate

* Two independent lanes with separate carry inputs.
.subckt adder8_lanes a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0
+ cin0 cin1 s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XCLA0 a3 a2 a1 a0 b3 b2 b1 b0 cin0 s3 s2 s1 s0 cout0 vdd vss cla4_comb
XCLA1 a7 a6 a5 a4 b7 b6 b5 b4 cin1 s7 s6 s5 s4 cout1 vdd vss cla4_comb
.ends adder8_lanes

.subckt simd8_comb a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0
+ cin0 simd_mode s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XLANES a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0
+ cin0 cin1 s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss adder8_lanes
XGATE cout0 simd_mode cin1 vdd vss carry_gate
.ends simd8_comb

.subckt direct8_comb a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0
+ cin0 s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XLANES a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0
+ cin0 cout0 s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss adder8_lanes
.ends direct8_comb

.subckt adder8_input_regs a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0 cin clk
+ ra7 ra6 ra5 ra4 ra3 ra2 ra1 ra0 rb7 rb6 rb5 rb4 rb3 rb2 rb1 rb0 rcin vdd vss
XA7 a7 clk ra7 qb_a7 vdd vss tspc_dff
XA6 a6 clk ra6 qb_a6 vdd vss tspc_dff
XA5 a5 clk ra5 qb_a5 vdd vss tspc_dff
XA4 a4 clk ra4 qb_a4 vdd vss tspc_dff
XA3 a3 clk ra3 qb_a3 vdd vss tspc_dff
XA2 a2 clk ra2 qb_a2 vdd vss tspc_dff
XA1 a1 clk ra1 qb_a1 vdd vss tspc_dff
XA0 a0 clk ra0 qb_a0 vdd vss tspc_dff
XB7 b7 clk rb7 qb_b7 vdd vss tspc_dff
XB6 b6 clk rb6 qb_b6 vdd vss tspc_dff
XB5 b5 clk rb5 qb_b5 vdd vss tspc_dff
XB4 b4 clk rb4 qb_b4 vdd vss tspc_dff
XB3 b3 clk rb3 qb_b3 vdd vss tspc_dff
XB2 b2 clk rb2 qb_b2 vdd vss tspc_dff
XB1 b1 clk rb1 qb_b1 vdd vss tspc_dff
XB0 b0 clk rb0 qb_b0 vdd vss tspc_dff
XCIN cin clk rcin qb_cin vdd vss tspc_dff
.ends adder8_input_regs

.subckt adder8_output_regs d7 d6 d5 d4 d3 d2 d1 d0 dc1 dc0 clk
+ s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XS7 d7 clk s7 qb_s7 vdd vss tspc_dff
XS6 d6 clk s6 qb_s6 vdd vss tspc_dff
XS5 d5 clk s5 qb_s5 vdd vss tspc_dff
XS4 d4 clk s4 qb_s4 vdd vss tspc_dff
XS3 d3 clk s3 qb_s3 vdd vss tspc_dff
XS2 d2 clk s2 qb_s2 vdd vss tspc_dff
XS1 d1 clk s1 qb_s1 vdd vss tspc_dff
XS0 d0 clk s0 qb_s0 vdd vss tspc_dff
XC1 dc1 clk cout1 qb_c1 vdd vss tspc_dff
XC0 dc0 clk cout0 qb_c0 vdd vss tspc_dff
.ends adder8_output_regs

.subckt simd8_top a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0 cin simd_mode clk
+ s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XIN a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0 cin clk
+ ra7 ra6 ra5 ra4 ra3 ra2 ra1 ra0 rb7 rb6 rb5 rb4 rb3 rb2 rb1 rb0 rcin vdd vss adder8_input_regs
XMODE simd_mode clk rmode qb_mode vdd vss tspc_dff
XADD ra7 ra6 ra5 ra4 ra3 ra2 ra1 ra0 rb7 rb6 rb5 rb4 rb3 rb2 rb1 rb0 rcin rmode
+ d7 d6 d5 d4 d3 d2 d1 d0 dc1 dc0 vdd vss simd8_comb
XOUT d7 d6 d5 d4 d3 d2 d1 d0 dc1 dc0 clk s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss adder8_output_regs
.ends simd8_top

.subckt direct8_top a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0 cin clk
+ s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XIN a7 a6 a5 a4 a3 a2 a1 a0 b7 b6 b5 b4 b3 b2 b1 b0 cin clk
+ ra7 ra6 ra5 ra4 ra3 ra2 ra1 ra0 rb7 rb6 rb5 rb4 rb3 rb2 rb1 rb0 rcin vdd vss adder8_input_regs
XADD ra7 ra6 ra5 ra4 ra3 ra2 ra1 ra0 rb7 rb6 rb5 rb4 rb3 rb2 rb1 rb0 rcin
+ d7 d6 d5 d4 d3 d2 d1 d0 dc1 dc0 vdd vss direct8_comb
XOUT d7 d6 d5 d4 d3 d2 d1 d0 dc1 dc0 clk s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss adder8_output_regs
.ends direct8_top

.subckt adder8_loads s7 s6 s5 s4 s3 s2 s1 s0 cout1 cout0 vdd vss
XL_s7 s7 s7_load vdd vss inv_2x
XL_s6 s6 s6_load vdd vss inv_2x
XL_s5 s5 s5_load vdd vss inv_2x
XL_s4 s4 s4_load vdd vss inv_2x
XL_s3 s3 s3_load vdd vss inv_2x
XL_s2 s2 s2_load vdd vss inv_2x
XL_s1 s1 s1_load vdd vss inv_2x
XL_s0 s0 s0_load vdd vss inv_2x
XL_cout1 cout1 cout1_load vdd vss inv_2x
XL_cout0 cout0 cout0_load vdd vss inv_2x
.ends adder8_loads
