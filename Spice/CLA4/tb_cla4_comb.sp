* Combinational 4-bit Brent-Kung CLA Verification & Critical Path Delay (t_pd,max)
* Includes arithmetic verification and Part-I Q9 worst-case carry propagation:
*   A = 1111_2, B = 0000_2, Cin toggling 0->1 (and 1->0), plus full PG+BK+Sum path (A0 0->1 with B=0001)
* Outputs drive standard 20*lambda / 10*lambda inverters (inv_2x)

.include ../../TSMC_180nm.txt
.include ../LIB/cmos_gates.sp
.include pg_block.sp
.include brent_kung_carry.sp
.include sum_block.sp
.include cla4_comb.sp

VDD VDD 0 DC 1.8
VVSS VSS 0 DC 0

* Vector timeline (50ps edge transitions):
*   0..2ns   : A=0000, B=0000, Cin=0 -> S=0000, Cout=0
*   2..4ns   : A=0101, B=1010, Cin=0 -> S=1111, Cout=0
*   4..6ns   : A=0101, B=1010, Cin=1 -> S=0000, Cout=1
*   6..8ns   : A=1111, B=1111, Cin=1 -> S=1111, Cout=1
*   8..10ns  : A=1111, B=0000, Cin=0 -> S=1111, Cout=0
*  10..12ns  : A=1111, B=0000, Cin: 0->1 -> S=0000, Cout=1 (Part-I Q9 critical path)
*  12..14ns  : A=1111, B=0000, Cin: 1->0 -> S=1111, Cout=0 (reverse critical path)
*  14..16ns  : A=1110, B=0001, Cin=0 -> S=1111, Cout=0
*  16..18ns  : A=1111, B=0001, Cin=0 -> S=0000, Cout=1 (full PG->BK->Sum ripple from A0)

Va3 a3 0 PWL(0n 0   2n 0   2.05n 0   6n 0   6.05n 1.8 18n 1.8)
Va2 a2 0 PWL(0n 0   2n 0   2.05n 1.8 4n 1.8 6n 1.8 6.05n 1.8 18n 1.8)
Va1 a1 0 PWL(0n 0   2n 0   2.05n 0   6n 0   6.05n 1.8 18n 1.8)
Va0 a0 0 PWL(0n 0   2n 0   2.05n 1.8 14n 1.8 14.05n 0   16n 0   16.05n 1.8 18n 1.8)

Vb3 b3 0 PWL(0n 0   2n 0   2.05n 1.8 8n 1.8 8.05n 0   18n 0)
Vb2 b2 0 PWL(0n 0   6n 0   6.05n 1.8 8n 1.8 8.05n 0   18n 0)
Vb1 b1 0 PWL(0n 0   2n 0   2.05n 1.8 8n 1.8 8.05n 0   18n 0)
Vb0 b0 0 PWL(0n 0   6n 0   6.05n 1.8 8n 1.8 8.05n 0   14n 0   14.05n 1.8 18n 1.8)

Vcin cin 0 PWL(0n 0 4n 0 4.05n 1.8 8n 1.8 8.05n 0 10n 0 10.05n 1.8 12n 1.8 12.05n 0 18n 0)

XDUT a3 a2 a1 a0 b3 b2 b1 b0 cin s3 s2 s1 s0 cout VDD VSS cla4_comb

* Standard 20*lambda / 10*lambda inverter loads
XLs0 s0 s0_ld VDD VSS inv_2x
XLs1 s1 s1_ld VDD VSS inv_2x
XLs2 s2 s2_ld VDD VSS inv_2x
XLs3 s3 s3_ld VDD VSS inv_2x
XLco cout cout_ld VDD VSS inv_2x

.control
tran 1p 18n
set curplottitle="Koppu Satvik - 2026122008 - PartI-Q6Q9-CLA4_Comb"

echo "=== ARITHMETIC VERIFICATION ==="
foreach ts 1.5n 3.5n 5.5n 7.5n 9.5n 11.5n 13.5n 15.5n 17.5n
    meas tran vc FIND v(cout) AT=$ts
    meas tran vs3 FIND v(s3) AT=$ts
    meas tran vs2 FIND v(s2) AT=$ts
    meas tran vs1 FIND v(s1) AT=$ts
    meas tran vs0 FIND v(s0) AT=$ts
end

echo "=== CRITICAL PATH: Cin 0->1 (10.025ns) with A=1111, B=0000 ==="
meas tran tpHL_c0_s0 TRIG v(cin) VAL=0.9 TD=9.8n RISE=1 TARG v(s0) VAL=0.9 TD=9.8n FALL=1
meas tran tpHL_c0_s1 TRIG v(cin) VAL=0.9 TD=9.8n RISE=1 TARG v(s1) VAL=0.9 FALL=1 TD=9.8n
meas tran tpHL_c0_s2 TRIG v(cin) VAL=0.9 TD=9.8n RISE=1 TARG v(s2) VAL=0.9 FALL=1 TD=9.8n
meas tran tpHL_c0_s3 TRIG v(cin) VAL=0.9 TD=9.8n RISE=1 TARG v(s3) VAL=0.9 FALL=1 TD=9.8n
meas tran tpLH_c0_c4 TRIG v(cin) VAL=0.9 TD=9.8n RISE=1 TARG v(cout) VAL=0.9 RISE=1 TD=9.8n

echo "=== REVERSE CRITICAL PATH: Cin 1->0 (12.025ns) with A=1111, B=0000 ==="
meas tran tpLH_c0_s0 TRIG v(cin) VAL=0.9 TD=11.8n FALL=1 TARG v(s0) VAL=0.9 RISE=1 TD=11.8n
meas tran tpLH_c0_s1 TRIG v(cin) VAL=0.9 TD=11.8n FALL=1 TARG v(s1) VAL=0.9 RISE=1 TD=11.8n
meas tran tpLH_c0_s2 TRIG v(cin) VAL=0.9 TD=11.8n FALL=1 TARG v(s2) VAL=0.9 RISE=1 TD=11.8n
meas tran tpLH_c0_s3 TRIG v(cin) VAL=0.9 TD=11.8n FALL=1 TARG v(s3) VAL=0.9 RISE=1 TD=11.8n
meas tran tpHL_c0_c4 TRIG v(cin) VAL=0.9 TD=11.8n FALL=1 TARG v(cout) VAL=0.9 FALL=1 TD=11.8n

echo "=== FULL PG+BK+SUM PATH: A0 0->1 (16.025ns) with A=1110->1111, B=0001, Cin=0 ==="
meas tran tpHL_a0_s0 TRIG v(a0) VAL=0.9 TD=15.8n RISE=1 TARG v(s0) VAL=0.9 FALL=1 TD=15.8n
meas tran tpHL_a0_s1 TRIG v(a0) VAL=0.9 TD=15.8n RISE=1 TARG v(s1) VAL=0.9 FALL=1 TD=15.8n
meas tran tpHL_a0_s2 TRIG v(a0) VAL=0.9 TD=15.8n RISE=1 TARG v(s2) VAL=0.9 FALL=1 TD=15.8n
meas tran tpHL_a0_s3 TRIG v(a0) VAL=0.9 TD=15.8n RISE=1 TARG v(s3) VAL=0.9 FALL=1 TD=15.8n
meas tran tpLH_a0_c4 TRIG v(a0) VAL=0.9 TD=15.8n RISE=1 TARG v(cout) VAL=0.9 RISE=1 TD=15.8n

wrdata cla4_comb_waveforms.txt v(cin) v(a0) v(s3) v(s2) v(s1) v(s0) v(cout)
.endc
.end
