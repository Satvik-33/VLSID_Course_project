* cla4_top extracted layout, Magic SCN6M_DEEP.09.tech27
* Coupled capacitance extraction with MOS diffusion geometry.
.include "TSMC_180nm.txt"
* NGSPICE file created from cla4_top.ext - technology: scmos



.subckt TSPC_DFF D CLK Q Qb VDD VSS
M1000 a_17_0# D VDD VDD CMOSP w=1.44e-06 l=1.8e-07
+  ad=9.072e-13 pd=4.14e-06 as=4.6656e-12 ps=1.8e-05
M1001 VSS a_39_n44# a_83_n38# 0 CMOSN w=9e-07 l=1.8e-07
+  ad=3.2076e-12 pd=1.44e-05 as=5.67e-13 ps=3.06e-06
M1002 a_83_n38# CLK Qb 0 CMOSN w=9e-07 l=1.8e-07
+  ad=0 pd=0 as=7.29e-13 ps=3.42e-06
M1003 a_17_n36# CLK a_17_0# VDD CMOSP w=1.44e-06 l=1.8e-07
+  ad=1.1664e-12 pd=4.5e-06 as=0 ps=0
M1004 VSS CLK a_50_n44# 0 CMOSN w=1.44e-06 l=1.8e-07
+  ad=0 pd=0 as=9.072e-13 ps=4.14e-06
M1005 a_50_n44# a_17_n36# a_39_n44# 0 CMOSN w=1.44e-06 l=1.8e-07
+  ad=0 pd=0 as=1.1664e-12 ps=4.5e-06
M1006 Q Qb VDD VDD CMOSP w=1.8e-06 l=1.8e-07
+  ad=1.458e-12 pd=5.22e-06 as=0 ps=0
M1007 Q Qb VSS 0 CMOSN w=9e-07 l=1.8e-07
+  ad=7.29e-13 pd=3.42e-06 as=0 ps=0
M1008 Qb a_39_n44# VDD VDD CMOSP w=1.44e-06 l=1.8e-07
+  ad=1.1664e-12 pd=4.5e-06 as=0 ps=0
M1009 a_39_n44# CLK VDD VDD CMOSP w=1.08e-06 l=1.8e-07
+  ad=8.748e-13 pd=3.78e-06 as=0 ps=0
M1010 a_17_n36# D VSS 0 CMOSN w=7.2e-07 l=1.8e-07
+  ad=5.832e-13 pd=3.06e-06 as=0 ps=0
C0 CLK a_17_n36# 0.21fF
C1 a_39_n44# a_17_n36# 0.35fF
C2 VDD a_17_n36# 0.02fF
C3 VSS a_17_n36# 0.05fF
C4 a_39_n44# CLK 0.37fF
C5 VDD CLK 0.97fF
C6 VSS CLK 0.05fF
C7 Qb a_39_n44# 0.16fF
C8 Qb VDD 0.14fF
C9 D CLK 0.08fF
C10 Qb Q 0.18fF
C11 VDD a_39_n44# 0.09fF
C12 VSS a_39_n44# 0.01fF
C13 VSS a_50_n44# 0.01fF
C14 VDD Q 0.14fF
C15 VDD D 0.06fF
C16 a_17_n36# 0 0.53fF
C17 a_39_n44# 0 0.88fF
C18 VSS 0 0.02fF
C19 Q 0 0.05fF
C20 CLK 0 0.03fF
C21 D 0 0.09fF
C22 Qb 0 0.07fF
C23 VDD 0 0.16fF
.ends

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
C0 a_0_n35# VSS 0.36fF
C1 C Y 0.19fF
C2 B C 0.14fF
C3 C a_0_n35# 0.28fF
C4 C VSS 0.04fF
C5 Y VDD 0.73fF
C6 B VDD 0.06fF
C7 VDD A 0.06fF
C8 B Y 0.16fF
C9 Y A 0.18fF
C10 B A 0.35fF
C11 Y a_0_n35# 0.12fF
C12 C VDD 0.06fF
C13 B a_0_n35# 0.12fF
C14 Y VSS 0.04fF
C15 a_0_n35# A 0.03fF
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
C0 Y VSS 0.31fF
C1 VSS B 0.05fF
C2 A B 0.42fF
C3 VDD A 0.21fF
C4 Y B 0.21fF
C5 Y VDD 0.21fF
C6 VDD B 0.11fF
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
C0 B VSS 0.02fF
C1 a_0_n44# VSS 0.18fF
C2 a_n7_0# VDD 0.45fF
C3 A Y 0.15fF
C4 C A 0.15fF
C5 A B 0.09fF
C6 A VSS 0.02fF
C7 Y VDD 0.23fF
C8 C VDD 0.09fF
C9 a_n7_0# Y 0.28fF
C10 VDD B 0.09fF
C11 a_n7_0# C 0.08fF
C12 a_n7_0# B 0.15fF
C13 C Y 0.36fF
C14 Y B 0.08fF
C15 A VDD 0.16fF
C16 Y a_0_n44# 0.18fF
C17 C B 0.35fF
C18 Y VSS 0.23fF
C19 a_n7_0# A 0.05fF
C20 C VSS 0.02fF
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
C0 VDD OUT 0.19fF
C1 OUT VSS 0.12fF
C2 IN OUT 0.05fF
C3 VDD IN 0.09fF
C4 IN VSS 0.08fF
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
C0 Y VSS 0.05fF
C1 VSS A 0.06fF
C2 Y B 0.05fF
C3 B A 0.28fF
C4 VDD B 0.20fF
C5 Y A 0.20fF
C6 VSS B 0.04fF
C7 Y VDD 0.38fF
C8 VDD A 0.11fF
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
C0 c0 oai_c2/B 0.06fF
C1 oai_c2/B oai_g20/A 0.06fF
C2 oai_c2/B oai_c2/C 0.16fF
C3 aoi_c4/A VSS 0.05fF
C4 oai_g20/B oai_c2/B 0.36fF
C5 aoi_c3/A VSS 0.10fF
C6 aoi_c4/A oai_c2/A 0.01fF
C7 c0 p3 0.06fF
C8 p3 oai_g20/A 0.06fF
C9 oai_c2/B VSS 0.47fF
C10 p3 oai_c2/C 0.06fF
C11 oai_g20/B oai_g30/A 0.06fF
C12 c2 c4 0.06fF
C13 aoi_c3/A oai_c2/A 0.01fF
C14 VSS oai_g30/A 0.11fF
C15 c0 p1 0.06fF
C16 oai_c2/A oai_c2/B 0.44fF
C17 VDD g0 0.06fF
C18 p1 oai_c2/C 0.06fF
C19 oai_g20/B p3 0.06fF
C20 oai_c2/A oai_g30/A 0.04fF
C21 p3 VSS 0.08fF
C22 p3 g3 0.24fF
C23 p1 VSS 0.05fF
C24 c0 g2 0.06fF
C25 p2 p3 0.29fF
C26 oai_g30/B oai_g20/A 0.06fF
C27 VDD aoi_c4/Y 0.18fF
C28 p0 p3 0.12fF
C29 p1 p2 0.06fF
C30 oai_g20/B g2 0.12fF
C31 g2 VSS 0.05fF
C32 oai_g20/B oai_g30/B 0.06fF
C33 g2 g3 0.20fF
C34 p0 p1 0.36fF
C35 VDD aoi_c3/B 0.05fF
C36 oai_g30/B VSS 0.14fF
C37 g2 p2 0.12fF
C38 oai_c2/A oai_g30/B 0.08fF
C39 c3b c1 0.06fF
C40 aoi_c4/B aoi_c3/B 0.06fF
C41 g1 p3 0.12fF
C42 c3b c2 0.06fF
C43 VDD aoi_c1/Y 0.70fF
C44 g1 p1 0.18fF
C45 c0 g0 0.20fF
C46 VDD c0 1.19fF
C47 g0 oai_c2/C 0.06fF
C48 VDD oai_c2/C 0.15fF
C49 g1 g2 0.06fF
C50 VDD oai_g20/B 0.26fF
C51 aoi_c4/B c0 0.32fF
C52 g0 VSS 0.16fF
C53 VDD VSS 1.93fF
C54 g0 g3 0.06fF
C55 VDD c1 0.15fF
C56 VDD oai_c2/A 0.21fF
C57 g0 p2 0.06fF
C58 aoi_c3/A aoi_c4/A 0.06fF
C59 g0 p0 0.24fF
C60 c0 aoi_c3/B 0.32fF
C61 VDD p0 0.31fF
C62 aoi_c4/Y VSS 0.05fF
C63 aoi_c4/Y c1 0.06fF
C64 aoi_c3/B VSS 0.14fF
C65 oai_c2/B oai_g30/A 0.10fF
C66 g0 g1 0.27fF
C67 c0 oai_c2/C 0.12fF
C68 oai_g20/B oai_g20/A 0.40fF
C69 c0 VSS 0.21fF
C70 VSS oai_g20/A 0.51fF
C71 VSS oai_c2/C 0.05fF
C72 c0 g3 0.07fF
C73 g3 oai_g20/A 0.06fF
C74 p1 p3 0.06fF
C75 c0 oai_c2/A 0.06fF
C76 oai_c2/A oai_g20/A 0.04fF
C77 oai_c2/A oai_c2/C 0.15fF
C78 c2 oai_c2/C 0.01fF
C79 c0 p2 0.06fF
C80 oai_g20/B VSS 1.58fF
C81 oai_c2/B oai_g30/B 0.42fF
C82 c3b c4 0.06fF
C83 VSS c1 0.40fF
C84 oai_g30/B oai_g30/A 0.40fF
C85 oai_c2/A oai_g20/B 0.04fF
C86 c0 p0 0.44fF
C87 p0 oai_c2/C 0.04fF
C88 g2 p3 0.38fF
C89 oai_c2/A VSS 0.43fF
C90 c2 c1 0.06fF
C91 p2 VSS 0.03fF
C92 p2 g3 0.06fF
C93 oai_g20/B p0 0.10fF
C94 p0 VSS 0.15fF
C95 g1 oai_g20/A 0.06fF
C96 c0 g1 0.06fF
C97 VDD aoi_c4/A 0.19fF
C98 p0 p2 0.06fF
C99 aoi_c3/A VDD 0.05fF
C100 oai_g20/B g1 0.06fF
C101 VDD oai_c2/B 0.54fF
C102 aoi_c4/B aoi_c4/A 0.42fF
C103 g1 VSS 0.05fF
C104 g1 g3 0.06fF
C105 VDD oai_g30/A 0.16fF
C106 aoi_c3/A aoi_c4/B 0.06fF
C107 g0 p3 0.06fF
C108 g1 p2 0.06fF
C109 VDD p3 1.91fF
C110 g1 p0 0.06fF
C111 g0 p1 0.44fF
C112 aoi_c4/A aoi_c3/B 0.06fF
C113 VDD p1 0.33fF
C114 aoi_c3/A aoi_c3/B 0.24fF
C115 g0 g2 0.06fF
C116 VDD g2 0.01fF
C117 VDD oai_g30/B 1.32fF
C118 c0 aoi_c4/A 0.08fF
C119 aoi_c3/A c0 0.08fF
C120 c4 0 0.01fF
C121 c1 0 0.01fF
C122 oai_c2/C 0 0.08fF
C123 VSS 0 0.04fF
C124 oai_g30/B 0 -0.96fF
C125 p3 0 0.01fF
C126 p2 0 0.01fF
C127 g2 0 0.10fF
C128 p1 0 0.09fF
C129 p0 0 -0.97fF
C130 aoi_c4/Y 0 0.36fF
C131 aoi_c4/A 0 0.31fF
C132 c0 0 0.01fF
C133 c3b 0 0.01fF
C134 aoi_c1/Y 0 -0.32fF
C135 c2 0 0.01fF
C136 oai_g30/A 0 -0.16fF
C137 g3 0 0.01fF
C138 g1 0 0.09fF
C139 g0 0 0.01fF
C140 aoi_c3/B 0 1.08fF
C141 oai_c2/B 0 0.13fF
C142 oai_g20/B 0 -1.17fF
C143 VDD 0 0.04fF
C144 aoi_c4/B 0 0.73fF
C145 aoi_c3/A 0 0.16fF
C146 oai_c2/A 0 -0.46fF
C147 oai_g20/A 0 0.08fF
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
C0 B Y 0.08fF
C1 B A 0.12fF
C2 a_6_n43# B 0.27fF
C3 VSS Y 0.01fF
C4 VDD Y 0.02fF
C5 VSS A 0.05fF
C6 VDD A 0.13fF
C7 a_6_n43# VDD 0.80fF
C8 A Y 0.20fF
C9 VDD a_43_0# 0.04fF
C10 a_6_n43# Y 0.48fF
C11 Y a_43_0# 0.01fF
C12 a_6_n43# A 0.25fF
C13 a_6_n43# a_43_0# 0.02fF
C14 VSS a_54_n49# 0.01fF
C15 VSS B 0.05fF
C16 VDD B 0.13fF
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
C0 B Y 0.19fF
C1 B A 0.46fF
C2 a_6_n49# B 0.35fF
C3 VDD Y 0.07fF
C4 VDD A 0.66fF
C5 a_6_n49# VDD 0.16fF
C6 A Y 0.08fF
C7 a_6_n49# Y 0.49fF
C8 a_6_n49# A 0.42fF
C9 VSS a_49_n49# 0.15fF
C10 a_49_n49# Y 0.03fF
C11 a_49_n49# A 0.06fF
C12 VDD a_57_0# 0.01fF
C13 VDD B 0.18fF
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
C0 c1 p1 0.03fF
C1 p3 c3b 0.31fF
C2 VSS c1 0.11fF
C3 c0 p0 0.03fF
C4 VDD c1 0.39fF
C5 c3b p2 0.06fF
C6 p2 c2 0.03fF
C7 VSS p1 0.09fF
C8 VDD p1 0.03fF
C9 VSS VDD 0.52fF
C10 c1 p0 0.06fF
C11 c3b p1 0.06fF
C12 c2 p1 0.06fF
C13 c3b VDD 0.09fF
C14 VSS p0 0.09fF
C15 VSS c2 0.11fF
C16 VDD c2 0.78fF
C17 c3b p0 0.06fF
C18 c2 p0 0.06fF
C19 p3 VDD -0.02fF
C20 VSS c0 0.05fF
C21 VSS p2 0.09fF
C22 VDD p2 0.03fF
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
C0 VDD a3 0.07fF
C1 a1 p0 0.06fF
C2 a3 VSS 0.18fF
C3 a0 p0 0.06fF
C4 g0 VSS 0.29fF
C5 VDD p1 0.52fF
C6 p1 VSS 0.16fF
C7 VDD n3/Y 0.10fF
C8 n2/Y p1 0.06fF
C9 n1/Y p1 0.06fF
C10 b1 p1 0.06fF
C11 g1 VSS 0.10fF
C12 g3 p1 0.06fF
C13 VDD p0 0.17fF
C14 p0 VSS 0.21fF
C15 a1 b3 0.06fF
C16 a1 b2 0.12fF
C17 g2 VSS 0.10fF
C18 b1 p0 0.06fF
C19 VDD a1 0.09fF
C20 a1 VSS 0.18fF
C21 a0 b3 0.06fF
C22 b0 p0 0.12fF
C23 a0 b2 0.06fF
C24 g3 p0 0.06fF
C25 b1 a1 0.32fF
C26 a0 VDD 0.01fF
C27 a0 VSS 0.18fF
C28 g3 g2 0.12fF
C29 p2 a2 0.06fF
C30 p2 b3 0.06fF
C31 a0 b1 0.06fF
C32 a0 b0 0.32fF
C33 p3 b3 0.06fF
C34 VDD p2 0.16fF
C35 a2 b3 0.12fF
C36 a2 b2 0.32fF
C37 VDD a2 0.09fF
C38 a2 VSS 0.18fF
C39 p1 p0 0.12fF
C40 VDD b3 1.15fF
C41 b3 VSS 0.11fF
C42 VDD b2 0.79fF
C43 b2 VSS 0.19fF
C44 VDD VSS 0.73fF
C45 p2 a3 0.06fF
C46 VDD n2/Y 0.10fF
C47 VDD n1/Y 0.20fF
C48 VDD b1 0.54fF
C49 b1 VSS 0.13fF
C50 b0 VSS 0.13fF
C51 a3 b3 0.50fF
C52 g2 p0 0.06fF
C53 g3 0 0.01fF
C54 g2 0 0.01fF
C55 g1 0 0.01fF
C56 g0 0 0.01fF
C57 n3/Y 0 -0.36fF
C58 a3 0 -0.54fF
C59 n1/Y 0 0.14fF
C60 n2/Y 0 0.14fF
C61 p3 0 0.01fF
C62 b3 0 0.03fF
C63 n0/Y 0 0.14fF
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
C0 sb/p3 sb/p0 0.06fF
C1 VSS cout 0.05fF
C2 sb/p2 sb/p1 0.06fF
C3 cout sb/c3b 0.06fF
C4 sb/c1 cout 0.06fF
C5 sb/p3 cout 0.12fF
C6 sb/p2 VDD 0.10fF
C7 cin cout 0.06fF
C8 cout sb/p0 0.12fF
C9 VDD sb/p1 0.10fF
C10 sb/p2 sb/p3 0.12fF
C11 sb/c3b sb/p1 0.12fF
C12 sb/p2 sb/p0 0.06fF
C13 sb/p3 sb/p1 0.06fF
C14 sb/p3 VDD 0.10fF
C15 cin VSS 11.16fF
C16 sb/p1 sb/p0 0.06fF
C17 sb/p2 cout 0.12fF
C18 VDD sb/p0 10.93fF
C19 cout sb/c2 0.06fF
C20 cout sb/p1 0.12fF
C21 a3 VDD 0.41fF
C22 sb/c3b sb/p0 0.12fF
C23 a3 a2 0.12fF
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

.subckt cla4_top a3_in a2_in a1_in a0_in b3_in b2_in b1_in b0_in cin_in clk sum3 sum2
+ sum1 sum0 cout VDD VSS
Xdff_s3 s3_comb clk sum3 dff_s3/Qb VDD VSS TSPC_DFF
Xdff_co cout_comb clk cout dff_co/Qb VDD VSS TSPC_DFF
Xdff_cin cin_in clk cin dff_cin/Qb VDD VSS TSPC_DFF
Xdff_b0 b0_in clk b0 dff_b0/Qb VDD VSS TSPC_DFF
Xdff_a0 a0_in clk a0 dff_a0/Qb VDD VSS TSPC_DFF
Xdff_b1 b1_in clk b1 dff_b1/Qb VDD VSS TSPC_DFF
Xdff_a1 a1_in clk a1 dff_a1/Qb VDD VSS TSPC_DFF
Xdff_b2 b2_in clk b2 dff_b2/Qb VDD VSS TSPC_DFF
Xdff_a2 a2_in clk a2 dff_a2/Qb VDD VSS TSPC_DFF
Xdff_b3 b3_in clk b3 dff_b3/Qb VDD VSS TSPC_DFF
Xdff_a3 a3_in clk a3 dff_a3/Qb VDD VSS TSPC_DFF
Xcla a3 a2 a1 a0 b3 b2 b1 b0 cin s3_comb s2_comb
+ s1_comb s0_comb cout_comb VDD VSS cla4_comb
Xdff_s0 s0_comb clk sum0 dff_s0/Qb VDD VSS TSPC_DFF
Xdff_s1 s1_comb clk sum1 dff_s1/Qb VDD VSS TSPC_DFF
Xdff_s2 s2_comb clk sum2 dff_s2/Qb VDD VSS TSPC_DFF
C0 cin clk 0.05fF
C1 VSS s0_comb 0.03fF
C2 b1_in clk 0.97fF
C3 a3_in VDD 0.03fF
C4 VDD b3_in 0.03fF
C5 b0_in VDD 0.03fF
C6 s3_comb VDD 0.03fF
C7 a2_in clk 0.60fF
C8 VSS b3_in 0.03fF
C9 b0_in VSS 0.03fF
C10 VDD a1_in 0.03fF
C11 VDD s2_comb 0.03fF
C12 clk s0_comb 0.05fF
C13 VSS a1_in 0.03fF
C14 VSS s2_comb 0.03fF
C15 VDD b2_in 0.03fF
C16 a3_in clk 0.75fF
C17 b3_in clk 0.75fF
C18 b0_in clk 1.12fF
C19 VSS b2_in 0.03fF
C20 s3_comb clk 0.05fF
C21 VSS cout_comb 0.03fF
C22 VSS cin_in 0.03fF
C23 a1_in clk 0.44fF
C24 s2_comb clk 0.05fF
C25 VDD VSS 2.06fF
C26 s1_comb VDD 0.03fF
C27 a0_in VDD 0.03fF
C28 b2_in clk 0.90fF
C29 b1_in VDD 0.03fF
C30 cout_comb clk 0.74fF
C31 cin_in clk 1.25fF
C32 s1_comb VSS 0.03fF
C33 a0_in VSS 0.03fF
C34 cin VSS 0.05fF
C35 b1_in VSS 0.03fF
C36 VDD clk 1.25fF
C37 a2_in VDD 0.03fF
C38 VDD a3 0.05fF
C39 VSS clk 2.24fF
C40 VDD s0_comb 0.03fF
C41 a2_in VSS 0.03fF
C42 s1_comb clk 0.05fF
C43 a0_in clk 0.67fF
C44 sum2 0 0.01fF
C45 sum1 0 0.01fF
C46 sum0 0 0.01fF
C47 a3 0 0.14fF
C48 b3 0 0.14fF
C49 b2 0 0.14fF
C50 a2 0 0.14fF
C51 b1 0 0.14fF
C52 a1 0 0.14fF
C53 b0 0 0.19fF
C54 a0 0 -0.52fF
C55 VDD 0 1.35fF
C56 s3_comb 0 0.85fF
C57 s2_comb 0 0.83fF
C58 s1_comb 0 0.85fF
C59 s0_comb 0 0.88fF
C60 cout_comb 0 0.89fF
C61 VSS 0 1.36fF
C62 cin 0 -0.62fF
C63 a3_in 0 0.04fF
C64 b3_in 0 0.03fF
C65 a2_in 0 0.78fF
C66 b2_in 0 0.82fF
C67 a1_in 0 0.75fF
C68 b1_in 0 0.07fF
C69 a0_in 0 0.01fF
C70 b0_in 0 0.05fF
C71 clk 0 1.57fF
C72 cin_in 0 0.04fF
C73 cout 0 0.01fF
C74 sum3 0 0.01fF
.ends

