* Full Registered 4-bit Brent-Kung Carry Look-Ahead Adder (Fig. 1(i))
* Integrates:
*   - 9x positive-edge-triggered TSPC D Flip-Flops (input registers: a[3:0], b[3:0], cin)
*   - 1x static CMOS 4-bit Brent-Kung CLA (cla4_comb)
*   - 5x positive-edge-triggered TSPC D Flip-Flops (output registers: sum[3:0], cout)
* Total transistor count: 9*11T + 178T + 5*11T = 332T (342T with the five testbench inverter loads)
*
* Dependencies: ../LIB/cmos_gates.sp, ../TSPC_DFF/tspc_dff.sp, pg_block.sp,
*               brent_kung_carry.sp, sum_block.sp, cla4_comb.sp

.subckt cla4_top a3_in a2_in a1_in a0_in b3_in b2_in b1_in b0_in cin_in clk sum3 sum2 sum1 sum0 cout VDD VSS
* Input TSPC D Flip-Flops
XDFF_A3 a3_in clk a3 a3_qb VDD VSS tspc_dff
XDFF_A2 a2_in clk a2 a2_qb VDD VSS tspc_dff
XDFF_A1 a1_in clk a1 a1_qb VDD VSS tspc_dff
XDFF_A0 a0_in clk a0 a0_qb VDD VSS tspc_dff

XDFF_B3 b3_in clk b3 b3_qb VDD VSS tspc_dff
XDFF_B2 b2_in clk b2 b2_qb VDD VSS tspc_dff
XDFF_B1 b1_in clk b1 b1_qb VDD VSS tspc_dff
XDFF_B0 b0_in clk b0 b0_qb VDD VSS tspc_dff

XDFF_CIN cin_in clk cin cin_qb VDD VSS tspc_dff

* Combinational 4-bit Brent-Kung CLA
XCLA a3 a2 a1 a0 b3 b2 b1 b0 cin s3_comb s2_comb s1_comb s0_comb cout_comb VDD VSS cla4_comb

* Output TSPC D Flip-Flops
XDFF_S3 s3_comb clk sum3 sum3_qb VDD VSS tspc_dff
XDFF_S2 s2_comb clk sum2 sum2_qb VDD VSS tspc_dff
XDFF_S1 s1_comb clk sum1 sum1_qb VDD VSS tspc_dff
XDFF_S0 s0_comb clk sum0 sum0_qb VDD VSS tspc_dff

XDFF_CO cout_comb clk cout cout_qb VDD VSS tspc_dff
.ends cla4_top
