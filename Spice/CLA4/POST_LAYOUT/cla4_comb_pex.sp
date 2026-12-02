* cla4_comb extracted layout, Magic SCN6M_DEEP.09.tech27
* Coupled capacitance extraction with MOS diffusion geometry.
.include "TSMC_180nm.txt"
* NGSPICE file created from cla4_comb.ext - technology: scmos



.subckt OAI21 A B C Y VDD VSS
M1000 Y C a_8_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=1.944e-12 pd=1.044e-05 as=1.1664e-12 ps=5.4e-06
M1001 a_8_0# B VDD VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=1.1664e-12 ps=5.4e-06
M1002 a_0_n35# A Y 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=1.0692e-12 pd=6.3e-06 as=4.86e-13 ps=3.06e-06
M1003 a_0_n35# C VSS 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=5.832e-13 ps=3.24e-06
M1004 VDD A Y VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1005 VSS B a_0_n35# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
C0 Y a_0_n35# 0.12fF
C1 A a_0_n35# 0.03fF
C2 a_0_n35# VSS 0.36fF
C3 B VDD 0.06fF
C4 C VDD 0.06fF
C5 Y A 0.18fF
C6 C B 0.14fF
C7 Y VSS 0.04fF
C8 B a_0_n35# 0.12fF
C9 C a_0_n35# 0.28fF
C10 Y VDD 0.73fF
C11 Y B 0.16fF
C12 A VDD 0.06fF
C13 A B 0.35fF
C14 C Y 0.19fF
C15 C VSS 0.04fF
C16 VSS 0 0.13fF
C17 Y 0 0.22fF
C18 C 0 0.29fF
C19 B 0 0.21fF
C20 A 0 0.19fF
C21 VDD 0 1.53fF
C22 a_0_n35# 0 0.08fF
.ends

.subckt NOR2 A B Y VDD VSS
M1000 VSS B Y 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=4.86e-13 pd=3.96e-06 as=2.916e-13 ps=2.16e-06
M1001 a_n3_0# A VDD VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=1.1664e-12 pd=5.4e-06 as=9.72e-13 ps=5.22e-06
M1002 Y B a_n3_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=9.72e-13 pd=5.22e-06 as=0 ps=0
M1003 Y A VSS 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
C0 B VDD 0.11fF
C1 VSS Y 0.31fF
C2 VDD A 0.21fF
C3 Y VDD 0.21fF
C4 B A 0.42fF
C5 B Y 0.21fF
C6 VSS B 0.05fF
C7 VSS 0 0.20fF
C8 Y 0 0.35fF
C9 B 0 0.20fF
C10 A 0 0.13fF
C11 VDD 0 1.43fF
.ends

.subckt AOI21 A B C Y VDD VSS
M1000 VDD A a_n7_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=9.72e-13 pd=5.22e-06 as=2.1384e-12 ps=1.062e-05
M1001 a_n7_0# C Y VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=1.1664e-12 ps=5.4e-06
M1002 Y A VSS 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=7.29e-13 pd=5.04e-06 as=5.346e-13 ps=3.24e-06
M1003 a_0_n44# B Y 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=5.832e-13 pd=3.24e-06 as=0 ps=0
M1004 Y B a_n7_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1005 VSS C a_0_n44# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
C0 Y a_0_n44# 0.18fF
C1 a_n7_0# VDD 0.45fF
C2 a_n7_0# C 0.08fF
C3 a_0_n44# VSS 0.18fF
C4 C VDD 0.09fF
C5 a_n7_0# A 0.05fF
C6 A VDD 0.16fF
C7 A C 0.15fF
C8 Y B 0.08fF
C9 Y VSS 0.23fF
C10 B VSS 0.02fF
C11 a_n7_0# Y 0.28fF
C12 Y VDD 0.23fF
C13 Y C 0.36fF
C14 a_n7_0# B 0.15fF
C15 B VDD 0.09fF
C16 B C 0.35fF
C17 A Y 0.15fF
C18 C VSS 0.02fF
C19 A B 0.09fF
C20 A VSS 0.02fF
C21 VSS 0 0.14fF
C22 Y 0 0.34fF
C23 A 0 0.53fF
C24 C 0 0.27fF
C25 B 0 0.25fF
C26 VDD 0 1.57fF
C27 a_0_n44# 0 0.01fF
C28 a_n7_0# 0 0.02fF
.ends

.subckt INV_1X IN OUT VDD VSS
M1000 OUT IN VDD VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=4.86e-13 pd=3.06e-06 as=4.86e-13 ps=3.06e-06
M1001 OUT IN VSS 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=2.43e-13 pd=1.98e-06 as=2.43e-13 ps=1.98e-06
C0 VSS IN 0.08fF
C1 VDD OUT 0.19fF
C2 VDD IN 0.09fF
C3 IN OUT 0.05fF
C4 VSS OUT 0.12fF
C5 VSS 0 0.11fF
C6 OUT 0 0.06fF
C7 IN 0 0.16fF
C8 VDD 0 0.77fF
.ends

.subckt NAND2 A B Y VDD VSS
M1000 Y B VDD VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=5.832e-13 pd=3.24e-06 as=9.72e-13 ps=6.12e-06
M1001 VDD A Y VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1002 Y A a_n3_n34# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=4.86e-13 pd=3.06e-06 as=5.832e-13 ps=3.24e-06
M1003 a_n3_n34# B VSS 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=4.86e-13 ps=3.06e-06
C0 A VDD 0.11fF
C1 Y B 0.05fF
C2 VSS B 0.04fF
C3 VSS Y 0.05fF
C4 VDD B 0.20fF
C5 Y VDD 0.38fF
C6 A B 0.28fF
C7 A Y 0.20fF
C8 VSS A 0.06fF
C9 VSS 0 0.14fF
C10 Y 0 0.11fF
C11 A 0 0.22fF
C12 B 0 0.19fF
C13 VDD 0 0.97fF
.ends

.subckt brent_kung_carry p3 p2 p1 p0 g3 g2 g1 g0 c4 c3b c2 c1 c0 VDD VSS
Xoai_g30 oai_g30/A oai_g30/B oai_c2/A aoi_c4/A VDD VSS OAI21
Xoai_g20 oai_g20/A oai_g20/B oai_c2/A aoi_c3/A VDD VSS OAI21
Xnor_p30 oai_g30/B oai_c2/B aoi_c4/B VDD VSS NOR2
Xnor_p20 oai_g20/B oai_c2/B aoi_c3/B VDD VSS NOR2
Xaoi_g10 g1 p1 g0 oai_c2/A VDD VSS AOI21
Xaoi_g32 g3 p3 g2 oai_g30/A VDD VSS AOI21
Xinv_p2 p2 oai_g20/B VDD VSS INV_1X
Xoai_c2 oai_c2/A oai_c2/B oai_c2/C c2 VDD VSS OAI21
Xaoi_c1 g0 p0 c0 aoi_c1/Y VDD VSS AOI21
Xaoi_c3 aoi_c3/A aoi_c3/B c0 c3b VDD VSS AOI21
Xaoi_c4 aoi_c4/A aoi_c4/B c0 aoi_c4/Y VDD VSS AOI21
Xnad_p10 p1 p0 oai_c2/B VDD VSS NAND2
Xinv_g2 g2 oai_g20/A VDD VSS INV_1X
Xnad_p32 p3 p2 oai_g30/B VDD VSS NAND2
Xinv_c0 c0 oai_c2/C VDD VSS INV_1X
Xinv_c1 aoi_c1/Y c1 VDD VSS INV_1X
Xinv_c4 aoi_c4/Y c4 VDD VSS INV_1X
C0 oai_c2/A VDD 0.21fF
C1 oai_g20/B oai_c2/B 0.36fF
C2 VDD VSS 1.93fF
C3 g1 p1 0.18fF
C4 p1 p2 0.06fF
C5 p0 p3 0.12fF
C6 VSS c1 0.40fF
C7 g2 p3 0.38fF
C8 oai_c2/A oai_c2/C 0.15fF
C9 oai_c2/C VSS 0.05fF
C10 c0 p0 0.44fF
C11 VSS p1 0.05fF
C12 VSS aoi_c4/Y 0.05fF
C13 c0 g2 0.06fF
C14 oai_g20/B g1 0.06fF
C15 oai_c2/A oai_g20/B 0.04fF
C16 c0 aoi_c3/A 0.08fF
C17 oai_g30/B oai_g20/A 0.06fF
C18 aoi_c4/A aoi_c3/A 0.06fF
C19 oai_g20/B VSS 1.58fF
C20 g0 p0 0.24fF
C21 VDD aoi_c1/Y 0.70fF
C22 g2 g0 0.06fF
C23 p3 oai_g20/A 0.06fF
C24 c0 p3 0.06fF
C25 oai_g30/A oai_g30/B 0.40fF
C26 VSS aoi_c3/B 0.14fF
C27 aoi_c4/A c0 0.08fF
C28 oai_c2/A oai_c2/B 0.44fF
C29 oai_c2/B VSS 0.47fF
C30 VDD p0 0.31fF
C31 g0 p3 0.06fF
C32 g1 p2 0.06fF
C33 g2 VDD 0.01fF
C34 g1 g3 0.06fF
C35 g3 p2 0.06fF
C36 aoi_c3/A aoi_c4/B 0.06fF
C37 oai_c2/C p0 0.04fF
C38 c2 c3b 0.06fF
C39 c0 g0 0.20fF
C40 p0 p1 0.36fF
C41 g1 VSS 0.05fF
C42 c2 c1 0.06fF
C43 VSS p2 0.03fF
C44 aoi_c3/A VDD 0.05fF
C45 VDD oai_g30/B 1.32fF
C46 c2 oai_c2/C 0.01fF
C47 oai_c2/A VSS 0.43fF
C48 c4 c2 0.06fF
C49 oai_g20/B p0 0.10fF
C50 VDD p3 1.91fF
C51 c0 aoi_c4/B 0.32fF
C52 aoi_c4/A aoi_c4/B 0.42fF
C53 g2 oai_g20/B 0.12fF
C54 c0 VDD 1.19fF
C55 aoi_c4/A VDD 0.19fF
C56 oai_c2/C p3 0.06fF
C57 p1 p3 0.06fF
C58 oai_g20/B oai_g30/B 0.06fF
C59 c0 oai_c2/C 0.12fF
C60 c0 p1 0.06fF
C61 VDD oai_g30/A 0.16fF
C62 oai_g20/B p3 0.06fF
C63 VDD g0 0.06fF
C64 aoi_c3/A aoi_c3/B 0.24fF
C65 oai_g20/B oai_g20/A 0.40fF
C66 g0 oai_c2/C 0.06fF
C67 oai_c2/B oai_g30/B 0.42fF
C68 g1 p0 0.06fF
C69 g0 p1 0.44fF
C70 p0 p2 0.06fF
C71 g2 g1 0.06fF
C72 oai_g20/B oai_g30/A 0.06fF
C73 g2 p2 0.12fF
C74 g2 g3 0.20fF
C75 VSS p0 0.15fF
C76 aoi_c4/A aoi_c3/B 0.06fF
C77 c0 aoi_c3/B 0.32fF
C78 g2 VSS 0.05fF
C79 VDD c1 0.15fF
C80 oai_c2/B oai_g20/A 0.06fF
C81 c0 oai_c2/B 0.06fF
C82 c3b c1 0.06fF
C83 VDD oai_c2/C 0.15fF
C84 oai_c2/A aoi_c3/A 0.01fF
C85 oai_c2/A oai_g30/B 0.08fF
C86 VDD p1 0.33fF
C87 aoi_c3/A VSS 0.10fF
C88 VSS oai_g30/B 0.14fF
C89 VDD aoi_c4/Y 0.18fF
C90 g1 p3 0.12fF
C91 p2 p3 0.29fF
C92 aoi_c4/Y c1 0.06fF
C93 c4 c3b 0.06fF
C94 oai_g30/A oai_c2/B 0.10fF
C95 g3 p3 0.24fF
C96 oai_c2/C p1 0.06fF
C97 g1 oai_g20/A 0.06fF
C98 c0 g1 0.06fF
C99 c0 p2 0.06fF
C100 VSS p3 0.08fF
C101 g3 oai_g20/A 0.06fF
C102 oai_g20/B VDD 0.26fF
C103 c0 g3 0.07fF
C104 oai_c2/A oai_g20/A 0.04fF
C105 oai_c2/A c0 0.06fF
C106 oai_c2/A aoi_c4/A 0.01fF
C107 VSS oai_g20/A 0.51fF
C108 c0 VSS 0.21fF
C109 aoi_c4/A VSS 0.05fF
C110 aoi_c4/B aoi_c3/B 0.06fF
C111 oai_c2/A oai_g30/A 0.04fF
C112 VDD aoi_c3/B 0.05fF
C113 g0 g1 0.27fF
C114 oai_g30/A VSS 0.11fF
C115 g0 p2 0.06fF
C116 g0 g3 0.06fF
C117 VDD oai_c2/B 0.54fF
C118 g0 VSS 0.16fF
C119 oai_c2/C oai_c2/B 0.16fF
C120 c4 0 0.01fF
C121 aoi_c4/Y 0 0.36fF
C122 c1 0 0.01fF
C123 aoi_c1/Y 0 -0.32fF
C124 VSS 0 0.04fF
C125 p3 0 0.01fF
C126 p2 0 0.01fF
C127 oai_g20/A 0 0.08fF
C128 g2 0 0.10fF
C129 oai_c2/B 0 0.13fF
C130 p1 0 0.09fF
C131 p0 0 -0.97fF
C132 c0 0 0.01fF
C133 aoi_c4/B 0 0.73fF
C134 c3b 0 0.01fF
C135 aoi_c3/A 0 0.16fF
C136 aoi_c3/B 0 1.08fF
C137 c2 0 0.01fF
C138 oai_c2/C 0 0.08fF
C139 g3 0 0.01fF
C140 g1 0 0.09fF
C141 g0 0 0.01fF
C142 VDD 0 0.04fF
C143 oai_g30/B 0 -0.96fF
C144 oai_g20/B 0 -1.17fF
C145 aoi_c4/A 0 0.31fF
C146 oai_c2/A 0 -0.46fF
C147 oai_g30/A 0 -0.16fF
.ends

.subckt XOR2 A B Y VDD VSS
M1000 VDD a_6_n43# a_43_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=3.4992e-12 pd=1.188e-05 as=3.888e-12 ps=1.224e-05
M1001 a_17_0# A VDD VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=2.1384e-12 pd=6.3e-06 as=0 ps=0
M1002 a_6_n43# B a_17_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=1.7496e-12 pd=5.94e-06 as=0 ps=0
M1003 VSS B a_54_n49# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=1.3122e-12 pd=7.2e-06 as=1.0692e-12 ps=4.14e-06
M1004 a_54_n49# A Y 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=1.3122e-12 ps=6.48e-06
M1005 a_6_n43# B VSS 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=8.748e-13 pd=5.4e-06 as=0 ps=0
M1006 VSS A a_6_n43# 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1007 Y A a_43_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=2.1384e-12 pd=6.3e-06 as=0 ps=0
M1008 Y a_6_n43# VSS 0 CMOSN w=5.4e-07 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1009 a_43_0# B Y VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
C0 VSS B 0.05fF
C1 a_6_n43# B 0.27fF
C2 VSS A 0.05fF
C3 B A 0.12fF
C4 VDD B 0.13fF
C5 a_6_n43# a_43_0# 0.02fF
C6 Y VSS 0.01fF
C7 a_6_n43# A 0.25fF
C8 Y B 0.08fF
C9 a_6_n43# VDD 0.80fF
C10 a_6_n43# Y 0.48fF
C11 VDD a_43_0# 0.04fF
C12 VDD A 0.13fF
C13 a_43_0# Y 0.01fF
C14 Y A 0.20fF
C15 VDD Y 0.02fF
C16 VSS a_54_n49# 0.01fF
C17 VSS 0 0.27fF
C18 Y 0 0.77fF
C19 B 0 1.09fF
C20 A 0 0.97fF
C21 VDD 0 3.63fF
C22 a_6_n43# 0 0.44fF
.ends

.subckt XNOR2 A B Y VDD VSS
M1000 Y B a_57_0# VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=3.4992e-12 pd=1.188e-05 as=1.1664e-12 ps=5.4e-06
M1001 VDD A a_6_n49# VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=1.7496e-12 pd=8.64e-06 as=1.7496e-12 ps=7.56e-06
M1002 a_49_n49# a_6_n49# Y 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=1.458e-12 pd=7.02e-06 as=8.748e-13 ps=3.78e-06
M1003 a_6_n49# B VDD VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1004 VSS A a_49_n49# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=1.458e-12 pd=7.02e-06 as=0 ps=0
M1005 VDD a_6_n49# Y VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1006 a_17_n49# A a_6_n49# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=5.832e-13 pd=3.24e-06 as=8.748e-13 ps=3.78e-06
M1007 a_49_n49# B VSS 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1008 a_57_0# A VDD VDD CMOSP w=2.16e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
M1009 VSS B a_17_n49# 0 CMOSN w=1.08e-06 l=1.8e-07
+  ad=0 pd=0 as=0 ps=0
C0 a_6_n49# B 0.35fF
C1 a_49_n49# A 0.06fF
C2 Y a_49_n49# 0.03fF
C3 B A 0.46fF
C4 VDD B 0.18fF
C5 a_6_n49# A 0.42fF
C6 Y B 0.19fF
C7 a_6_n49# VDD 0.16fF
C8 a_6_n49# Y 0.49fF
C9 VDD A 0.66fF
C10 Y A 0.08fF
C11 VDD Y 0.07fF
C12 VSS a_49_n49# 0.15fF
C13 VDD a_57_0# 0.01fF
C14 VSS 0 0.26fF
C15 Y 0 0.60fF
C16 B 0 1.05fF
C17 A 0 0.47fF
C18 VDD 0 2.74fF
C19 a_49_n49# 0 0.06fF
C20 a_6_n49# 0 0.82fF
.ends

.subckt sum_block p3 p2 p1 p0 c3b c2 c1 c0 s3 s2 s1 s0 VDD VSS
Xs0 p0 c0 s0 VDD VSS XOR2
Xs1 p1 c1 s1 VDD VSS XOR2
Xs2 p2 c2 s2 VDD VSS XOR2
Xs3 p3 c3b s3 VDD VSS XNOR2
C0 c2 p2 0.03fF
C1 VSS c0 0.05fF
C2 p1 VSS 0.09fF
C3 VSS p2 0.09fF
C4 p1 c3b 0.06fF
C5 p2 c3b 0.06fF
C6 c2 p0 0.06fF
C7 c1 p0 0.06fF
C8 VDD c2 0.78fF
C9 c1 VDD 0.39fF
C10 VSS p0 0.09fF
C11 p0 c3b 0.06fF
C12 c0 p0 0.03fF
C13 p3 c3b 0.31fF
C14 VDD VSS 0.52fF
C15 VDD c3b 0.09fF
C16 p1 VDD 0.03fF
C17 VDD p2 0.03fF
C18 VDD p3 -0.02fF
C19 VSS c2 0.11fF
C20 c1 VSS 0.11fF
C21 p1 c2 0.06fF
C22 p1 c1 0.03fF
C23 s3 0 0.01fF
C24 c3b 0 0.03fF
C25 p3 0 -0.07fF
C26 s2 0 0.07fF
C27 c2 0 0.16fF
C28 p2 0 -0.53fF
C29 s1 0 0.27fF
C30 c1 0 0.13fF
C31 p1 0 0.07fF
C32 VSS 0 1.31fF
C33 s0 0 0.09fF
C34 c0 0 0.37fF
C35 p0 0 0.09fF
C36 VDD 0 1.05fF
.ends

.subckt pg_block a3 a2 a1 a0 b3 b2 b1 b0 p3 p2 p1 p0 g3 g2 g1 g0 VDD VSS
Xp0 a0 b0 p0 VDD VSS XOR2
Xp1 a1 b1 p1 VDD VSS XOR2
Xp2 a2 b2 p2 VDD VSS XOR2
Xn0 a0 b0 n0/Y VDD VSS NAND2
Xp3 a3 b3 p3 VDD VSS XOR2
Xn2 a2 b2 n2/Y VDD VSS NAND2
Xn1 a1 b1 n1/Y VDD VSS NAND2
Xn3 a3 b3 n3/Y VDD VSS NAND2
Xi0 n0/Y g0 VDD VSS INV_1X
Xi1 n1/Y g1 VDD VSS INV_1X
Xi2 n2/Y g2 VDD VSS INV_1X
Xi3 n3/Y g3 VDD VSS INV_1X
C0 a2 VSS 0.18fF
C1 p0 VSS 0.21fF
C2 VDD n3/Y 0.10fF
C3 VSS g0 0.29fF
C4 a2 b3 0.12fF
C5 a0 VSS 0.18fF
C6 a0 b3 0.06fF
C7 VDD n2/Y 0.10fF
C8 b1 a1 0.32fF
C9 g2 g3 0.12fF
C10 p1 n2/Y 0.06fF
C11 VDD b2 0.79fF
C12 p1 g3 0.06fF
C13 p0 a1 0.06fF
C14 b1 p0 0.06fF
C15 VDD p2 0.16fF
C16 b1 a0 0.06fF
C17 VDD n1/Y 0.20fF
C18 VSS b2 0.19fF
C19 a0 p0 0.06fF
C20 p1 n1/Y 0.06fF
C21 b3 p2 0.06fF
C22 b3 p3 0.06fF
C23 VDD p1 0.52fF
C24 b0 VSS 0.13fF
C25 a3 p2 0.06fF
C26 VDD VSS 0.73fF
C27 a1 b2 0.12fF
C28 g2 VSS 0.10fF
C29 VDD b3 1.15fF
C30 p0 g3 0.06fF
C31 p1 VSS 0.16fF
C32 a2 b2 0.32fF
C33 a3 VDD 0.07fF
C34 g1 VSS 0.10fF
C35 a0 b2 0.06fF
C36 a2 p2 0.06fF
C37 VSS b3 0.11fF
C38 b0 p0 0.12fF
C39 a3 VSS 0.18fF
C40 VDD a1 0.09fF
C41 b1 VDD 0.54fF
C42 a3 b3 0.50fF
C43 a0 b0 0.32fF
C44 b1 p1 0.06fF
C45 VDD a2 0.09fF
C46 VDD p0 0.17fF
C47 g2 p0 0.06fF
C48 VDD a0 0.01fF
C49 p1 p0 0.12fF
C50 VSS a1 0.18fF
C51 b1 VSS 0.13fF
C52 a1 b3 0.06fF
C53 g3 0 0.01fF
C54 n3/Y 0 -0.36fF
C55 g2 0 0.01fF
C56 n2/Y 0 0.14fF
C57 g1 0 0.01fF
C58 n1/Y 0 0.14fF
C59 g0 0 0.01fF
C60 n0/Y 0 0.14fF
C61 a3 0 -0.54fF
C62 p3 0 0.01fF
C63 b3 0 0.03fF
C64 p2 0 0.01fF
C65 b2 0 0.16fF
C66 a2 0 -0.99fF
C67 p1 0 0.01fF
C68 b1 0 0.16fF
C69 a1 0 0.08fF
C70 VSS 0 1.30fF
C71 p0 0 0.01fF
C72 b0 0 0.41fF
C73 a0 0 0.09fF
C74 VDD 0 1.04fF
.ends

.subckt cla4_comb a3 a2 a1 a0 b3 b2 b1 b0 cin s3 s2 s1 s0 cout VDD VSS
Xbk sb/p3 sb/p2 sb/p1 sb/p0 pg/g3 pg/g2 pg/g1 pg/g0 cout sb/c3b sb/c2 sb/c1 cin VDD
+ VSS brent_kung_carry
Xsb sb/p3 sb/p2 sb/p1 sb/p0 sb/c3b sb/c2 sb/c1 cin s3 s2 s1 s0 VDD VSS sum_block
Xpg a3 a2 a1 a0 b3 b2 b1 b0 sb/p3 sb/p2 sb/p1 sb/p0 pg/g3 pg/g2 pg/g1 pg/g0 VDD VSS
+ pg_block
C0 a3 VDD 0.41fF
C1 sb/p0 cout 0.12fF
C2 sb/p0 sb/c3b 0.12fF
C3 sb/p0 sb/p3 0.06fF
C4 sb/c2 cout 0.06fF
C5 sb/p2 cout 0.12fF
C6 VDD sb/p3 0.10fF
C7 sb/p0 sb/p1 0.06fF
C8 VSS cout 0.05fF
C9 sb/p2 sb/p3 0.12fF
C10 sb/p1 VDD 0.10fF
C11 cin VSS 11.16fF
C12 sb/p1 sb/p2 0.06fF
C13 sb/c3b cout 0.06fF
C14 cin cout 0.06fF
C15 sb/p3 cout 0.12fF
C16 sb/p0 VDD 10.93fF
C17 a3 a2 0.12fF
C18 sb/c1 cout 0.06fF
C19 sb/p0 sb/p2 0.06fF
C20 sb/p1 cout 0.12fF
C21 VDD sb/p2 0.10fF
C22 sb/c3b sb/p1 0.12fF
C23 sb/p1 sb/p3 0.06fF
C24 a3 0 0.01fF
C25 b3 0 0.15fF
C26 b2 0 0.13fF
C27 a2 0 0.06fF
C28 b1 0 0.09fF
C29 a1 0 0.04fF
C30 b0 0 0.12fF
C31 a0 0 0.04fF
C32 VDD 0 0.04fF
C33 s3 0 0.01fF
C34 s2 0 0.01fF
C35 s1 0 0.01fF
C36 sb/p1 0 1.59fF
C37 s0 0 -0.13fF
C38 sb/p0 0 1.66fF
C39 cout 0 0.01fF
C40 sb/c1 0 0.14fF
C41 VSS 0 0.04fF
C42 sb/p3 0 1.42fF
C43 sb/p2 0 1.54fF
C44 pg/g2 0 0.13fF
C45 cin 0 0.01fF
C46 sb/c3b 0 0.25fF
C47 sb/c2 0 0.20fF
C48 pg/g3 0 0.15fF
C49 pg/g1 0 0.12fF
C50 pg/g0 0 0.12fF
.ends

