Registered CLA4 with c3b feeding an XNOR at S3
* S3 = p3 XNOR c3b = p3 XOR c3. NAND2 + OAI21 implement the XNOR.
* The c3 inverter is omitted. S0-S2 and Cout follow the original circuit.
* Expanded registered stimulus and five inv_2x output loads match the baseline.
.include ../../TSMC_180nm.txt
.include ../LIB/cmos_gates.sp
.include ../TSPC_DFF/tspc_dff.sp
.include pg_block.sp
.include brent_kung_carry.sp
.include sum_block.sp
.include cla4_comb.sp
.include cla4_top.sp
VDD VDD 0 1.8
VVSS VSS 0 0
VCLK clk 0 PULSE(0 1.8 500p 40p 40p 395p 870p)
Vin_0 a0_in 0 PWL(0 0 935p 0 975p 1.8 5285p 1.8 5325p 0 6155p 0 6195p 1.8 15725p 1.8 15765p 0 16595p 0 16635p 1.8 21815p 1.8 21855p 0 24425p 0 24465p 1.8)
Vin_1 a1_in 0 PWL(0 1.8 6155p 1.8 6195p 0 7895p 0 7935p 1.8 10505p 1.8 10545p 0 13985p 0 14025p 1.8 19205p 1.8 19245p 0 21815p 0 21855p 1.8)
Vin_2 a2_in 0 PWL(0 1.8 16595p 1.8 16635p 0 18335p 0 18375p 1.8 26165p 1.8 26205p 0)
Vin_3 a3_in 0 PWL(0 1.8 6155p 1.8 6195p 0)
Vin_4 b0_in 0 PWL(0 1.8 1805p 1.8 1845p 0 4415p 0 4455p 1.8 13985p 1.8 14025p 0 16595p 0 16635p 1.8 23555p 1.8 23595p 0 24425p 0 24465p 1.8)
Vin_5 b1_in 0 PWL(0 0 13115p 0 13155p 1.8 13985p 1.8 14025p 0 19205p 0 19245p 1.8 20945p 1.8 20985p 0)
Vin_6 b2_in 0 PWL(0 0)
Vin_7 b3_in 0 PWL(0 0)
Vin_8 cin_in 0 PWL(0 0 2675p 0 2715p 1.8 3545p 1.8 3585p 0 8765p 0 8805p 1.8 11375p 1.8 11415p 0 13985p 0 14025p 1.8 16595p 1.8 16635p 0 19205p 0 19245p 1.8)
XDUT a3_in a2_in a1_in a0_in b3_in b2_in b1_in b0_in cin_in clk sum3 sum2 sum1 sum0 cout VDD VSS cla4_top
XL0 sum0 ld0 VDD VSS inv_2x
XL1 sum1 ld1 VDD VSS inv_2x
XL2 sum2 ld2 VDD VSS inv_2x
XL3 sum3 ld3 VDD VSS inv_2x
XL4 cout ld4 VDD VSS inv_2x
.control
tran 5p 28253p 0 5p
meas tran sample_0_0 FIND v(sum0) AT=1718p
meas tran sample_0_1 FIND v(sum1) AT=1718p
meas tran sample_0_2 FIND v(sum2) AT=1718p
meas tran sample_0_3 FIND v(sum3) AT=1718p
meas tran sample_0_4 FIND v(cout) AT=1718p
meas tran sample_1_0 FIND v(sum0) AT=2588p
meas tran sample_1_1 FIND v(sum1) AT=2588p
meas tran sample_1_2 FIND v(sum2) AT=2588p
meas tran sample_1_3 FIND v(sum3) AT=2588p
meas tran sample_1_4 FIND v(cout) AT=2588p
meas tran sample_2_0 FIND v(sum0) AT=3458p
meas tran sample_2_1 FIND v(sum1) AT=3458p
meas tran sample_2_2 FIND v(sum2) AT=3458p
meas tran sample_2_3 FIND v(sum3) AT=3458p
meas tran sample_2_4 FIND v(cout) AT=3458p
meas tran sample_3_0 FIND v(sum0) AT=4328p
meas tran sample_3_1 FIND v(sum1) AT=4328p
meas tran sample_3_2 FIND v(sum2) AT=4328p
meas tran sample_3_3 FIND v(sum3) AT=4328p
meas tran sample_3_4 FIND v(cout) AT=4328p
meas tran sample_4_0 FIND v(sum0) AT=5198p
meas tran sample_4_1 FIND v(sum1) AT=5198p
meas tran sample_4_2 FIND v(sum2) AT=5198p
meas tran sample_4_3 FIND v(sum3) AT=5198p
meas tran sample_4_4 FIND v(cout) AT=5198p
meas tran sample_5_0 FIND v(sum0) AT=6068p
meas tran sample_5_1 FIND v(sum1) AT=6068p
meas tran sample_5_2 FIND v(sum2) AT=6068p
meas tran sample_5_3 FIND v(sum3) AT=6068p
meas tran sample_5_4 FIND v(cout) AT=6068p
meas tran sample_6_0 FIND v(sum0) AT=6938p
meas tran sample_6_1 FIND v(sum1) AT=6938p
meas tran sample_6_2 FIND v(sum2) AT=6938p
meas tran sample_6_3 FIND v(sum3) AT=6938p
meas tran sample_6_4 FIND v(cout) AT=6938p
meas tran sample_7_0 FIND v(sum0) AT=7808p
meas tran sample_7_1 FIND v(sum1) AT=7808p
meas tran sample_7_2 FIND v(sum2) AT=7808p
meas tran sample_7_3 FIND v(sum3) AT=7808p
meas tran sample_7_4 FIND v(cout) AT=7808p
meas tran sample_8_0 FIND v(sum0) AT=8678p
meas tran sample_8_1 FIND v(sum1) AT=8678p
meas tran sample_8_2 FIND v(sum2) AT=8678p
meas tran sample_8_3 FIND v(sum3) AT=8678p
meas tran sample_8_4 FIND v(cout) AT=8678p
meas tran sample_9_0 FIND v(sum0) AT=9548p
meas tran sample_9_1 FIND v(sum1) AT=9548p
meas tran sample_9_2 FIND v(sum2) AT=9548p
meas tran sample_9_3 FIND v(sum3) AT=9548p
meas tran sample_9_4 FIND v(cout) AT=9548p
meas tran sample_10_0 FIND v(sum0) AT=10418p
meas tran sample_10_1 FIND v(sum1) AT=10418p
meas tran sample_10_2 FIND v(sum2) AT=10418p
meas tran sample_10_3 FIND v(sum3) AT=10418p
meas tran sample_10_4 FIND v(cout) AT=10418p
meas tran sample_11_0 FIND v(sum0) AT=11288p
meas tran sample_11_1 FIND v(sum1) AT=11288p
meas tran sample_11_2 FIND v(sum2) AT=11288p
meas tran sample_11_3 FIND v(sum3) AT=11288p
meas tran sample_11_4 FIND v(cout) AT=11288p
meas tran sample_12_0 FIND v(sum0) AT=12158p
meas tran sample_12_1 FIND v(sum1) AT=12158p
meas tran sample_12_2 FIND v(sum2) AT=12158p
meas tran sample_12_3 FIND v(sum3) AT=12158p
meas tran sample_12_4 FIND v(cout) AT=12158p
meas tran sample_13_0 FIND v(sum0) AT=13028p
meas tran sample_13_1 FIND v(sum1) AT=13028p
meas tran sample_13_2 FIND v(sum2) AT=13028p
meas tran sample_13_3 FIND v(sum3) AT=13028p
meas tran sample_13_4 FIND v(cout) AT=13028p
meas tran sample_14_0 FIND v(sum0) AT=13898p
meas tran sample_14_1 FIND v(sum1) AT=13898p
meas tran sample_14_2 FIND v(sum2) AT=13898p
meas tran sample_14_3 FIND v(sum3) AT=13898p
meas tran sample_14_4 FIND v(cout) AT=13898p
meas tran sample_15_0 FIND v(sum0) AT=14768p
meas tran sample_15_1 FIND v(sum1) AT=14768p
meas tran sample_15_2 FIND v(sum2) AT=14768p
meas tran sample_15_3 FIND v(sum3) AT=14768p
meas tran sample_15_4 FIND v(cout) AT=14768p
meas tran sample_16_0 FIND v(sum0) AT=15638p
meas tran sample_16_1 FIND v(sum1) AT=15638p
meas tran sample_16_2 FIND v(sum2) AT=15638p
meas tran sample_16_3 FIND v(sum3) AT=15638p
meas tran sample_16_4 FIND v(cout) AT=15638p
meas tran sample_17_0 FIND v(sum0) AT=16508p
meas tran sample_17_1 FIND v(sum1) AT=16508p
meas tran sample_17_2 FIND v(sum2) AT=16508p
meas tran sample_17_3 FIND v(sum3) AT=16508p
meas tran sample_17_4 FIND v(cout) AT=16508p
meas tran sample_18_0 FIND v(sum0) AT=17378p
meas tran sample_18_1 FIND v(sum1) AT=17378p
meas tran sample_18_2 FIND v(sum2) AT=17378p
meas tran sample_18_3 FIND v(sum3) AT=17378p
meas tran sample_18_4 FIND v(cout) AT=17378p
meas tran sample_19_0 FIND v(sum0) AT=18248p
meas tran sample_19_1 FIND v(sum1) AT=18248p
meas tran sample_19_2 FIND v(sum2) AT=18248p
meas tran sample_19_3 FIND v(sum3) AT=18248p
meas tran sample_19_4 FIND v(cout) AT=18248p
meas tran sample_20_0 FIND v(sum0) AT=19118p
meas tran sample_20_1 FIND v(sum1) AT=19118p
meas tran sample_20_2 FIND v(sum2) AT=19118p
meas tran sample_20_3 FIND v(sum3) AT=19118p
meas tran sample_20_4 FIND v(cout) AT=19118p
meas tran sample_21_0 FIND v(sum0) AT=19988p
meas tran sample_21_1 FIND v(sum1) AT=19988p
meas tran sample_21_2 FIND v(sum2) AT=19988p
meas tran sample_21_3 FIND v(sum3) AT=19988p
meas tran sample_21_4 FIND v(cout) AT=19988p
meas tran sample_22_0 FIND v(sum0) AT=20858p
meas tran sample_22_1 FIND v(sum1) AT=20858p
meas tran sample_22_2 FIND v(sum2) AT=20858p
meas tran sample_22_3 FIND v(sum3) AT=20858p
meas tran sample_22_4 FIND v(cout) AT=20858p
meas tran sample_23_0 FIND v(sum0) AT=21728p
meas tran sample_23_1 FIND v(sum1) AT=21728p
meas tran sample_23_2 FIND v(sum2) AT=21728p
meas tran sample_23_3 FIND v(sum3) AT=21728p
meas tran sample_23_4 FIND v(cout) AT=21728p
meas tran sample_24_0 FIND v(sum0) AT=22598p
meas tran sample_24_1 FIND v(sum1) AT=22598p
meas tran sample_24_2 FIND v(sum2) AT=22598p
meas tran sample_24_3 FIND v(sum3) AT=22598p
meas tran sample_24_4 FIND v(cout) AT=22598p
meas tran sample_25_0 FIND v(sum0) AT=23468p
meas tran sample_25_1 FIND v(sum1) AT=23468p
meas tran sample_25_2 FIND v(sum2) AT=23468p
meas tran sample_25_3 FIND v(sum3) AT=23468p
meas tran sample_25_4 FIND v(cout) AT=23468p
meas tran sample_26_0 FIND v(sum0) AT=24338p
meas tran sample_26_1 FIND v(sum1) AT=24338p
meas tran sample_26_2 FIND v(sum2) AT=24338p
meas tran sample_26_3 FIND v(sum3) AT=24338p
meas tran sample_26_4 FIND v(cout) AT=24338p
meas tran sample_27_0 FIND v(sum0) AT=25208p
meas tran sample_27_1 FIND v(sum1) AT=25208p
meas tran sample_27_2 FIND v(sum2) AT=25208p
meas tran sample_27_3 FIND v(sum3) AT=25208p
meas tran sample_27_4 FIND v(cout) AT=25208p
meas tran sample_28_0 FIND v(sum0) AT=26078p
meas tran sample_28_1 FIND v(sum1) AT=26078p
meas tran sample_28_2 FIND v(sum2) AT=26078p
meas tran sample_28_3 FIND v(sum3) AT=26078p
meas tran sample_28_4 FIND v(cout) AT=26078p
meas tran sample_29_0 FIND v(sum0) AT=26948p
meas tran sample_29_1 FIND v(sum1) AT=26948p
meas tran sample_29_2 FIND v(sum2) AT=26948p
meas tran sample_29_3 FIND v(sum3) AT=26948p
meas tran sample_29_4 FIND v(cout) AT=26948p
meas tran sample_30_0 FIND v(sum0) AT=27818p
meas tran sample_30_1 FIND v(sum1) AT=27818p
meas tran sample_30_2 FIND v(sum2) AT=27818p
meas tran sample_30_3 FIND v(sum3) AT=27818p
meas tran sample_30_4 FIND v(cout) AT=27818p
meas tran iavg AVG i(VDD) FROM=935p TO=27905p
.endc
.end
