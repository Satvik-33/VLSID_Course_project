* Maximum Operating Frequency (f_max) and Power-Delay Product (PDP) Characterization
* for the Registered 4-bit Brent-Kung CLA (cla4_top) - Schematic Baseline (Part-I Q6, Q10, Q11)
*
* Tests the worst-case full-path register-to-register transition:
*   Cycle 0: A=1110, B=0001, Cin=0 -> S=1111, Cout=0
*   Cycle 1: A=1111, B=0001, Cin=0 -> S=0000, Cout=1 (A0 0->1 ripples through PG -> BK -> Sum/Cout)
*   Cycle 2: A=1111, B=0000, Cin=0 -> S=1111, Cout=0
*   Cycle 3: A=1111, B=0000, Cin=1 -> S=0000, Cout=1 (Part-I Q9 Cin 0->1 carry propagate)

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

* Clock and input sources (updated per T_clk inside .control loop)
VCLK clk 0 PULSE(0 1.8 0.5n 40p 40p 0.46n 1.0n)

Va3 a3_in 0 DC 1.8
Va2 a2_in 0 DC 1.8
Va1 a1_in 0 DC 1.8
Va0 a0_in 0 PWL(0n 0 1n 0 1.04n 1.8 10n 1.8)

Vb3 b3_in 0 DC 0
Vb2 b2_in 0 DC 0
Vb1 b1_in 0 DC 0
Vb0 b0_in 0 PWL(0n 1.8 2n 1.8 2.04n 0 10n 0)

Vcin cin_in 0 PWL(0n 0 3n 0 3.04n 1.8 10n 1.8)

XDUT a3_in a2_in a1_in a0_in b3_in b2_in b1_in b0_in cin_in clk sum3 sum2 sum1 sum0 cout VDD VSS cla4_top

XLs3 sum3 s3_ld VDD VSS inv_2x
XLs2 sum2 s2_ld VDD VSS inv_2x
XLs1 sum1 s1_ld VDD VSS inv_2x
XLs0 sum0 s0_ld VDD VSS inv_2x
XLco cout co_ld VDD VSS inv_2x

.control
echo "=== T_clk SWEEP FOR REGISTERED cla4_top (A0 full-path + Cin Q9 path) ==="
echo "Tclk(ps)  fclk(GHz)  sum3_cyc2(V)  co_cyc2(V)  sum2_cyc4(V)  co_cyc4(V)  Pavg(mW)" > cla4_fmax_sweep.txt

foreach tper 1000p 800p 700p 650p 600p 580p 560p 540p 520p 500p 480p
    let td_clk = 0.5n
    let trf = 40p
    let pw = 0.5 * $tper - trf
    * Edge 1: td_clk (0.5n) captures Vector 0 (A=1110, B=0001, Cin=0)
    * Edge 2: td_clk + tper captures Vector 1 (A=1111, B=0001, Cin=0)
    * Edge 3: td_clk + 2*tper captures Output of Vector 1 (expect sum3=0, co=1) AND Vector 2 (A=1111, B=0000, Cin=0)
    * Edge 4: td_clk + 3*tper captures Vector 3 (A=1111, B=0000, Cin=1)
    * Edge 5: td_clk + 4*tper captures Output of Vector 3 (expect sum2=0, co=1)
    let ta0_s = td_clk + 0.5 * $tper
    let ta0_e = ta0_s + trf
    let tb0_s = td_clk + 1.5 * $tper
    let tb0_e = tb0_s + trf
    let tci_s = td_clk + 2.5 * $tper
    let tci_e = tci_s + trf
    let t_end = td_clk + 5.5 * $tper
    let ts_v1 = td_clk + 2.5 * $tper
    let ts_v3 = td_clk + 4.5 * $tper
    let tp_start = td_clk + 0.5 * $tper
    let tp_end = td_clk + 4.5 * $tper

    alter @vclk[pulse] = [ 0 1.8 $&td_clk $&trf $&trf $&pw $tper ]
    alter @va0[pwl] = [ 0n 0 $&ta0_s 0 $&ta0_e 1.8 $&t_end 1.8 ]
    alter @vb0[pwl] = [ 0n 1.8 $&tb0_s 1.8 $&tb0_e 0 $&t_end 0 ]
    alter @vcin[pwl] = [ 0n 0 $&tci_s 0 $&tci_e 1.8 $&t_end 1.8 ]

    tran 1p $&t_end
    meas tran s3_c2 FIND v(sum3) AT=$&ts_v1
    meas tran co_c2 FIND v(cout) AT=$&ts_v1
    meas tran s2_c4 FIND v(sum2) AT=$&ts_v3
    meas tran co_c4 FIND v(cout) AT=$&ts_v3
    meas tran i_avg AVG i(VDD) FROM=$&tp_start TO=$&tp_end

    let tper_ps = $tper * 1e12
    let f_ghz = 1e-9 / $tper
    let p_mw = -i_avg * 1.8 * 1e3
    echo "$&tper_ps  $&f_ghz  $&s3_c2  $&co_c2  $&s2_c4  $&co_c4  $&p_mw" >> cla4_fmax_sweep.txt
    destroy all
end

echo "FMAX SWEEP COMPLETE"
.endc
.end
