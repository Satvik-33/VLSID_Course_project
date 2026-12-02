Original registered CLA4 post-layout four-vector clock and power sweep
.include "cla4_top_pex.sp"
.include "inv_2x_schematic_test_load.sp"
* for the Registered 4-bit Brent-Kung CLA (cla4_top) - Schematic Baseline (Part-I Q6, Q10, Q11)
*
* Tests the worst-case full-path register-to-register transition:
*   Cycle 0: A=1110, B=0001, Cin=0 -> S=1111, Cout=0
*   Cycle 1: A=1111, B=0001, Cin=0 -> S=0000, Cout=1 (A0 0->1 ripples through PG -> BK -> Sum/Cout)
*   Cycle 2: A=1111, B=0000, Cin=0 -> S=1111, Cout=0
*   Cycle 3: A=1111, B=0000, Cin=1 -> S=0000, Cout=1 (Part-I Q9 Cin 0->1 carry propagate)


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
set num_threads=1
set numdgt=10
echo "period_ps frequency_GHz pass power_uW vector0 vector1 vector2 vector3" > cla4_frequency_power_postlayout.txt

foreach period_ps 2000 1600 1400 1300 1250 1200 1150 1100 1050 1000 990 980 970 960 950 940 930 920 910 900 800 700 650 600 580 560 540 520 500 480
    let tper = $period_ps * 1e-12
    let td_clk = 0.5n
    let trf = 40p
    let pw = 0.5 * tper - trf
    let ta0_s = td_clk + 0.5 * tper
    let ta0_e = ta0_s + trf
    let tb0_s = td_clk + 1.5 * tper
    let tb0_e = tb0_s + trf
    let tci_s = td_clk + 2.5 * tper
    let tci_e = tci_s + trf
    let t_end = td_clk + 5.5 * tper
    let ts_v1 = td_clk + 2.5 * tper
    let ts_v3 = td_clk + 4.5 * tper
    let tp_start = td_clk + 0.5 * tper
    let tp_end = td_clk + 4.5 * tper

    alter @vclk[pulse] = [ 0 1.8 $&td_clk $&trf $&trf $&pw $&tper ]
    alter @va0[pwl] = [ 0n 0 $&ta0_s 0 $&ta0_e 1.8 $&t_end 1.8 ]
    alter @vb0[pwl] = [ 0n 1.8 $&tb0_s 1.8 $&tb0_e 0 $&t_end 0 ]
    alter @vcin[pwl] = [ 0n 0 $&tci_s 0 $&tci_e 1.8 $&t_end 1.8 ]
    tran 1p $&t_end
    let passed = 1
    let sample = td_clk + 1.5 * tper
    meas tran out00 find v(sum3) at=$&sample
    meas tran out01 find v(sum2) at=$&sample
    meas tran out02 find v(sum1) at=$&sample
    meas tran out03 find v(sum0) at=$&sample
    meas tran out04 find v(cout) at=$&sample
    let word0 = (out00 gt 0.9)*8 + (out01 gt 0.9)*4 + (out02 gt 0.9)*2 + (out03 gt 0.9)*1 + (out04 gt 0.9)*16
    let passed = passed * (out00 gt 1.35) * (out01 gt 1.35) * (out02 gt 1.35) * (out03 gt 1.35) * (out04 lt 0.45)
    let sample = td_clk + 2.5 * tper
    meas tran out10 find v(sum3) at=$&sample
    meas tran out11 find v(sum2) at=$&sample
    meas tran out12 find v(sum1) at=$&sample
    meas tran out13 find v(sum0) at=$&sample
    meas tran out14 find v(cout) at=$&sample
    let word1 = (out10 gt 0.9)*8 + (out11 gt 0.9)*4 + (out12 gt 0.9)*2 + (out13 gt 0.9)*1 + (out14 gt 0.9)*16
    let passed = passed * (out10 lt 0.45) * (out11 lt 0.45) * (out12 lt 0.45) * (out13 lt 0.45) * (out14 gt 1.35)
    let sample = td_clk + 3.5 * tper
    meas tran out20 find v(sum3) at=$&sample
    meas tran out21 find v(sum2) at=$&sample
    meas tran out22 find v(sum1) at=$&sample
    meas tran out23 find v(sum0) at=$&sample
    meas tran out24 find v(cout) at=$&sample
    let word2 = (out20 gt 0.9)*8 + (out21 gt 0.9)*4 + (out22 gt 0.9)*2 + (out23 gt 0.9)*1 + (out24 gt 0.9)*16
    let passed = passed * (out20 gt 1.35) * (out21 gt 1.35) * (out22 gt 1.35) * (out23 gt 1.35) * (out24 lt 0.45)
    let sample = td_clk + 4.5 * tper
    meas tran out30 find v(sum3) at=$&sample
    meas tran out31 find v(sum2) at=$&sample
    meas tran out32 find v(sum1) at=$&sample
    meas tran out33 find v(sum0) at=$&sample
    meas tran out34 find v(cout) at=$&sample
    let word3 = (out30 gt 0.9)*8 + (out31 gt 0.9)*4 + (out32 gt 0.9)*2 + (out33 gt 0.9)*1 + (out34 gt 0.9)*16
    let passed = passed * (out30 lt 0.45) * (out31 lt 0.45) * (out32 lt 0.45) * (out33 lt 0.45) * (out34 gt 1.35)
    meas tran i_avg avg i(VDD) from=$&tp_start to=$&tp_end
    let p_uw = -i_avg * 1.8e6
    let f_ghz = 1e-9 / tper
    echo "$period_ps $&f_ghz $&passed $&p_uw $&word0 $&word1 $&word2 $&word3" >> cla4_frequency_power_postlayout.txt
    destroy all
end
quit
.endc
.end
