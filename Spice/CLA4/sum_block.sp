* 4-bit Sum Block (Static CMOS)
* Matches Verilog module sum_block in cla4.v:
*   s0 through s2 = p[i] XOR c[i]
*   s3 = p3 XNOR c3b = p3 XOR c3
* Transistor count: 3*(10T XOR2) + 4T NAND2 + 6T OAI21 = 40T

.subckt sum_block p3 p2 p1 p0 c3b c2 c1 c0 s3 s2 s1 s0 VDD VSS
Xs0 p0 c0 s0 VDD VSS xor2
Xs1 p1 c1 s1 VDD VSS xor2
Xs2 p2 c2 s2 VDD VSS xor2
Xs3_nand p3 c3b n_s3 VDD VSS nand2
Xs3_oai n_s3 p3 c3b s3 VDD VSS oai21
.ends sum_block
