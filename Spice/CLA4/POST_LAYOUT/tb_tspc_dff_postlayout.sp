* Functional Verification and Clock-to-Q (t_c2q) Measurement for TSPC D Flip-Flop — original CLA4 post-layout DUT
.include "modules/tspc_dff_pex.sp"
.include "inv_2x_schematic_test_load.sp"
* Covers:
*   - Initialization (CLK rising at 1ns samples D=0 -> Q=0)
*   - 0->1 transition (CLK rising at 3ns, D=1)
*   - Edge-trigger immunity when Q=1: D toggles 1->0->1 while CLK=1 (3.3ns-3.65ns)
*   - 1->1 hold (CLK rising at 5ns, D=1)
*   - 1->0 transition (CLK rising at 7ns, D=0)
*   - Edge-trigger immunity when Q=0: D toggles 0->1->0 while CLK=1 (7.3ns-7.65ns)
*   - 0->0 hold (CLK rising at 9ns, D=0)


.param vdd_val=1.8
VDD VDD 0 DC {vdd_val}
VVSS VSS 0 DC 0

* Clock: period = 2ns (500 MHz), 50ps rise/fall, rising 50% edges at 1.025, 3.025, 5.025, 7.025, 9.025 ns
VCLK CLK 0 PULSE(0 {vdd_val} 1n 50p 50p 0.95n 2n)

* Data waveform (50ps edges)
VD D 0 PWL(
+ 0n 0
+ 1.5n 0    1.55n 1.8
+ 3.3n 1.8  3.35n 0    3.6n 0    3.65n 1.8
+ 5.5n 1.8  5.55n 0
+ 7.3n 0    7.35n 1.8  7.6n 1.8  7.65n 0
+ 10.5n 0
+ )

* DUT + standard 20lambda/10lambda inverter load
XDUT D CLK Q Qb VDD VSS tspc_dff
XLOAD Q Q_LOAD_OUT VDD VSS inv_2x

.control
tran 2p 10.5n
set curplottitle="Koppu Satvik - 2026122008 - PartI-Q3-TSPC_Functional"

* Measure Clock-to-Q delays (50% VDD = 0.9V)
meas tran t_c2q_lh TRIG v(CLK) VAL=0.9 RISE=2 TARG v(Q) VAL=0.9 RISE=1
meas tran t_c2q_hl TRIG v(CLK) VAL=0.9 RISE=4 TARG v(Q) VAL=0.9 FALL=2
meas tran t_c2q_qb_hl TRIG v(CLK) VAL=0.9 RISE=2 TARG v(Qb) VAL=0.9 FALL=1
meas tran t_c2q_qb_lh TRIG v(CLK) VAL=0.9 RISE=4 TARG v(Qb) VAL=0.9 RISE=2

* Verify hold & edge-triggered immunity (no glitches during CLK=1 D-toggles or hold edges)
meas tran q_min_1hold MIN v(Q) FROM=3.2n TO=6.9n
meas tran q_max_0hold MAX v(Q) FROM=7.3n TO=10.4n

* Average power across active switching window (2ns to 10ns = 4 clock cycles at 500 MHz)
meas tran i_avg AVG i(VDD) FROM=2n TO=10n
let p_avg_uW = -i_avg * 1.8 * 1e6
print t_c2q_lh t_c2q_hl t_c2q_qb_hl t_c2q_qb_lh q_min_1hold q_max_0hold p_avg_uW

* Export the clock, data, and output waveforms.
wrdata tspc_dff_postlayout.txt v(CLK) v(D) v(Q) v(Qb)


* For interactive ngspice GUI plotting, run without -b and uncomment:
* plot v(CLK)+4.4 v(D)+2.2 v(Q)
quit
.endc
.end
