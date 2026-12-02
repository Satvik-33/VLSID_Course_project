* Full Registered 4-bit Brent-Kung CLA Functional Verification (Part-I Q6)
* Clock period = 2ns (500 MHz), rising 50% edges at 1.025, 3.025, 5.025, 7.025, 9.025, 11.025, 13.025, 15.025 ns
* Inputs update at 0.2ns after rising edge (during CLK=1/0 transition) and are sampled on next rising edge:
*   Edge 1 (1ns):  A=0000, B=0000, Cin=0 -> Edge 2 (3ns) outputs: sum=0000, cout=0
*   Edge 2 (3ns):  A=0101, B=1010, Cin=0 -> Edge 3 (5ns) outputs: sum=1111, cout=0
*   Edge 3 (5ns):  A=1111, B=0000, Cin=0 -> Edge 4 (7ns) outputs: sum=1111, cout=0
*   Edge 4 (7ns):  A=1111, B=0000, Cin=1 -> Edge 5 (9ns) outputs: sum=0000, cout=1 (Q9 carry propagate)
*   Edge 5 (9ns):  A=1111, B=1111, Cin=1 -> Edge 6 (11ns) outputs: sum=1111, cout=1
*   Edge 6 (11ns): A=1110, B=0001, Cin=0 -> Edge 7 (13ns) outputs: sum=1111, cout=0
*   Edge 7 (13ns): A=1111, B=0001, Cin=0 -> Edge 8 (15ns) outputs: sum=0000, cout=1 (full A0 ripple)

.include ../../TSMC_180nm.txt
.include ../LIB/cmos_gates.sp
.include ../TSPC_DFF/tspc_dff.sp
.include pg_block.sp
.include brent_kung_carry.sp
.include sum_block.sp
.include cla4_comb.sp
.include cla4_top.sp

VDD VDD 0 DC 1.8
VVSS VSS 0 DC 0

VCLK clk 0 PULSE(0 1.8 1n 50p 50p 0.95n 2n)

Va3 a3_in 0 PWL(0n 0   3.8n 0   3.85n 1.8 16.5n 1.8)
Va2 a2_in 0 PWL(0n 0   1.8n 0   1.85n 1.8 16.5n 1.8)
Va1 a1_in 0 PWL(0n 0   3.8n 0   3.85n 1.8 16.5n 1.8)
Va0 a0_in 0 PWL(0n 0   1.8n 0   1.85n 1.8 9.8n 1.8 9.85n 0 11.8n 0 11.85n 1.8 16.5n 1.8)

Vb3 b3_in 0 PWL(0n 0   1.8n 0   1.85n 1.8 3.8n 1.8 3.85n 0   7.8n 0   7.85n 1.8 9.8n 1.8 9.85n 0 16.5n 0)
Vb2 b2_in 0 PWL(0n 0   7.8n 0   7.85n 1.8 9.8n 1.8 9.85n 0   16.5n 0)
Vb1 b1_in 0 PWL(0n 0   1.8n 0   1.85n 1.8 3.8n 1.8 3.85n 0   7.8n 0   7.85n 1.8 9.8n 1.8 9.85n 0 16.5n 0)
Vb0 b0_in 0 PWL(0n 0   7.8n 0   7.85n 1.8 16.5n 1.8)

Vcin cin_in 0 PWL(0n 0 5.8n 0   5.85n 1.8 9.8n 1.8 9.85n 0   16.5n 0)

XDUT a3_in a2_in a1_in a0_in b3_in b2_in b1_in b0_in cin_in clk sum3 sum2 sum1 sum0 cout VDD VSS cla4_top

* Required 20*lambda / 10*lambda inverter loads on sum outputs (and cout)
XLs3 sum3 s3_ld VDD VSS inv_2x
XLs2 sum2 s2_ld VDD VSS inv_2x
XLs1 sum1 s1_ld VDD VSS inv_2x
XLs0 sum0 s0_ld VDD VSS inv_2x
XLco cout co_ld VDD VSS inv_2x

.control
tran 2p 16.5n
set curplottitle="Koppu Satvik - 2026122008 - PartI-Q6-CLA4_Top_Func"

echo "=== REGISTERED OUTPUTS SAMPLED MID-CYCLE AFTER CAPTURE EDGE ==="
foreach ts 4.0n 6.0n 8.0n 10.0n 12.0n 14.0n 16.0n
    meas tran vco FIND v(cout) AT=$ts
    meas tran vs3 FIND v(sum3) AT=$ts
    meas tran vs2 FIND v(sum2) AT=$ts
    meas tran vs1 FIND v(sum1) AT=$ts
    meas tran vs0 FIND v(sum0) AT=$ts
end

* Also measure internal combinational delay during Q9 edge (at 7.025ns when cin_in=1 enters CLA)
meas tran t_comb_q9_s2 TRIG v(xdut.cin) VAL=0.9 TD=7.0n RISE=1 TARG v(xdut.s2_comb) VAL=0.9 FALL=1 TD=7.0n
meas tran t_comb_q9_c4 TRIG v(xdut.cin) VAL=0.9 TD=7.0n RISE=1 TARG v(xdut.cout_comb) VAL=0.9 RISE=1 TD=7.0n

* Average power across active switching cycles (3ns to 15ns = 6 cycles at 500 MHz)
meas tran i_avg_500M AVG i(VDD) FROM=3n TO=15n
let p_avg_500M_uW = -i_avg_500M * 1.8 * 1e6
print t_comb_q9_s2 t_comb_q9_c4 p_avg_500M_uW

wrdata cla4_top_waveforms.txt v(clk) v(cin_in) v(a0_in) v(sum3) v(sum2) v(sum1) v(sum0) v(cout)
.endc
.end
