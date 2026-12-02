* 4-bit Propagate & Generate (PG) Block (Static CMOS)
* Matches Verilog module pg_block in cla4.v:
*   p[i] = a[i] ^ b[i]
*   g[i] = a[i] & b[i]
* Transistor count: 4*(10T XOR2) + 4*(4T NAND2 + 2T INV) = 64T

.subckt pg_block a3 a2 a1 a0 b3 b2 b1 b0 p3 p2 p1 p0 g3 g2 g1 g0 VDD VSS
Xp0 a0 b0 p0 VDD VSS xor2
Xp1 a1 b1 p1 VDD VSS xor2
Xp2 a2 b2 p2 VDD VSS xor2
Xp3 a3 b3 p3 VDD VSS xor2

Xn0 a0 b0 g0b VDD VSS nand2
Xi0 g0b g0 VDD VSS inv_1x
Xn1 a1 b1 g1b VDD VSS nand2
Xi1 g1b g1 VDD VSS inv_1x
Xn2 a2 b2 g2b VDD VSS nand2
Xi2 g2b g2 VDD VSS inv_1x
Xn3 a3 b3 g3b VDD VSS nand2
Xi3 g3b g3 VDD VSS inv_1x
.ends pg_block
