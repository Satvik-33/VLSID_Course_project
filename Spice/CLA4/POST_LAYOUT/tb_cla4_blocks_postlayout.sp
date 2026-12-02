* Unit-Level Functional Verification of Individual Static CMOS CLA Blocks — original CLA4 post-layout DUT
.include "cla4_comb_pex.sp"
* Tests pg_block, brent_kung_carry, and sum_block independently (Part-I Q3)


VDD VDD 0 DC 1.8
VVSS VSS 0 DC 0

* ============================================================================
* 1. Test pg_block (t = 0..6ns):
*    0..2ns: a=0011, b=0101 -> p=0110, g=0001
*    2..4ns: a=1100, b=1010 -> p=0110, g=1000
*    4..6ns: a=1111, b=1111 -> p=0000, g=1111
*    6..8ns: a=1010, b=0101 -> p=1111, g=0000
* ============================================================================
Va3 a3 0 PWL(0n 0   2n 0   2.05n 1.8 8n 1.8)
Va2 a2 0 PWL(0n 0   2n 0   2.05n 1.8 6n 1.8 6.05n 0   8n 0)
Va1 a1 0 PWL(0n 1.8 2n 1.8 2.05n 0   4n 0   4.05n 1.8 8n 1.8)
Va0 a0 0 PWL(0n 1.8 2n 1.8 2.05n 0   4n 0   4.05n 1.8 6n 1.8 6.05n 0 8n 0)

Vb3 b3 0 PWL(0n 0   2n 0   2.05n 1.8 6n 1.8 6.05n 0   8n 0)
Vb2 b2 0 PWL(0n 1.8 2n 1.8 2.05n 0   4n 0   4.05n 1.8 8n 1.8)
Vb1 b1 0 PWL(0n 0   2n 0   2.05n 1.8 6n 1.8 6.05n 0   8n 0)
Vb0 b0 0 PWL(0n 1.8 2n 1.8 2.05n 0   4n 0   4.05n 1.8 8n 1.8)

XPG a3 a2 a1 a0 b3 b2 b1 b0 p3 p2 p1 p0 g3 g2 g1 g0 VDD VSS pg_block

* ============================================================================
* 2. Test brent_kung_carry (independent test signals tp[3:0], tg[3:0], tcin):
*    0..2ns: tp=1111, tg=0000, tcin=0 -> c=00000
*    2..4ns: tp=1111, tg=0000, tcin=1 -> c=11111 (full propagate)
*    4..6ns: tp=1110, tg=0001, tcin=0 -> c=11110 (generate at bit 0)
*    6..8ns: tp=1011, tg=0001, tcin=1 -> c=00111 (kill at bit 2)
* ============================================================================
Vtp3 tp3 0 DC 1.8
Vtp2 tp2 0 PWL(0n 1.8 6n 1.8 6.05n 0   8n 0)
Vtp1 tp1 0 DC 1.8
Vtp0 tp0 0 PWL(0n 1.8 4n 1.8 4.05n 0   6n 0   6.05n 1.8 8n 1.8)

Vtg3 tg3 0 DC 0
Vtg2 tg2 0 DC 0
Vtg1 tg1 0 DC 0
Vtg0 tg0 0 PWL(0n 0   4n 0   4.05n 1.8 8n 1.8)
Vtcin tcin 0 PWL(0n 0 2n 0 2.05n 1.8 4n 1.8 4.05n 0 6n 0 6.05n 1.8 8n 1.8)

XBK tp3 tp2 tp1 tp0 tg3 tg2 tg1 tg0 tc4 tc3b tc2 tc1 tcin VDD VSS brent_kung_carry
* The extracted c0 port is the Cin conductor. Observe c0 without loading the DUT.
Btc0 tc0 VSS V=V(tcin,VSS)
* Report the carry waveform in active-high form without loading the DUT.
Btc3 tc3 VSS V=V(VDD,VSS)-V(tc3b,VSS)

* ============================================================================
* 3. Test sum_block (independent inputs sp[3:0], sc[3:0]):
*    0..4ns: sp=0011, sc=0101 -> s=0110
*    4..8ns: sp=1100, sc=1010 -> s=0110
* ============================================================================
Vsp3 sp3 0 PWL(0n 0   4n 0   4.05n 1.8 8n 1.8)
Vsp2 sp2 0 PWL(0n 0   4n 0   4.05n 1.8 8n 1.8)
Vsp1 sp1 0 PWL(0n 1.8 4n 1.8 4.05n 0   8n 0)
Vsp0 sp0 0 PWL(0n 1.8 4n 1.8 4.05n 0   8n 0)

Vsc3b sc3b 0 PWL(0n 1.8 4n 1.8 4.05n 0   8n 0)
Vsc2 sc2 0 PWL(0n 1.8 4n 1.8 4.05n 0   8n 0)
Vsc1 sc1 0 PWL(0n 0   4n 0   4.05n 1.8 8n 1.8)
Vsc0 sc0 0 PWL(0n 1.8 4n 1.8 4.05n 0   8n 0)

XSB sp3 sp2 sp1 sp0 sc3b sc2 sc1 sc0 ss3 ss2 ss1 ss0 VDD VSS sum_block

.control
tran 5p 8n
set curplottitle="Koppu Satvik - 2026122008 - PartI-Q3-CLA_Blocks"

echo "=== PG_BLOCK CHECK (at 1.5ns, 3.5ns, 5.5ns, 7.5ns) ==="
foreach ts 1.5n 3.5n 5.5n 7.5n
    meas tran vp3 FIND v(p3) AT=$ts
    meas tran vp2 FIND v(p2) AT=$ts
    meas tran vp1 FIND v(p1) AT=$ts
    meas tran vp0 FIND v(p0) AT=$ts
    meas tran vg3 FIND v(g3) AT=$ts
    meas tran vg2 FIND v(g2) AT=$ts
    meas tran vg1 FIND v(g1) AT=$ts
    meas tran vg0 FIND v(g0) AT=$ts
end

echo "=== BRENT_KUNG_CARRY CHECK (at 1.5ns, 3.5ns, 5.5ns, 7.5ns) ==="
foreach ts 1.5n 3.5n 5.5n 7.5n
    meas tran vc4 FIND v(tc4) AT=$ts
    meas tran vc3 FIND v(tc3) AT=$ts
    meas tran vc2 FIND v(tc2) AT=$ts
    meas tran vc1 FIND v(tc1) AT=$ts
    meas tran vc0 FIND v(tc0) AT=$ts
end

echo "=== SUM_BLOCK CHECK (at 2.0ns, 6.0ns) ==="
foreach ts 2.0n 6.0n
    meas tran vs3 FIND v(ss3) AT=$ts
    meas tran vs2 FIND v(ss2) AT=$ts
    meas tran vs1 FIND v(ss1) AT=$ts
    meas tran vs0 FIND v(ss0) AT=$ts
end

wrdata cla4_blocks_postlayout.txt v(p3) v(p2) v(p1) v(p0) v(g3) v(g2) v(g1) v(g0) v(tc4) v(tc3) v(tc2) v(tc1) v(tc0) v(ss3) v(ss2) v(ss1) v(ss0)
quit
.endc
.end
