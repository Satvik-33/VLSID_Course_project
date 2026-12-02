* 4-bit Brent-Kung Carry Prefix Tree (Static CMOS Alternating AOI21/OAI21)
* Matches Verilog module brent_kung_carry in cla4.v:
*   Up-sweep:
*     G10 = g1 | (p1 & g0),   P10 = p1 & p0
*     G32 = g3 | (p3 & g2),   P32 = p3 & p2
*     G30 = G32 | (P32 & G10), P30 = P32 & P10
*   Down-sweep:
*     G20 = g2 | (p2 & G10),  P20 = p2 & P10
*   Carries:
*     c0 = cin
*     c1 = g0 | (p0 & c0)
*     c2 = G10 | (P10 & c0)
*     c3b = ~(G20 | (P20 & c0))
*     c4 = G30 | (P30 & c0)
* Transistor count: 74T

.subckt brent_kung_carry p3 p2 p1 p0 g3 g2 g1 g0 cin c4 c3b c2 c1 c0 VDD VSS
* Pass-through c0 = cin (zero-delay wire via tiny 0V bridge or internal alias? Use V=0 or direct connection via buffer? No, in SPICE use 0V vsource or R=0, OR just use cin directly!)
* Note: in SPICE subcircuits, to expose cin as both cin and c0 cleanly without shorting ports, insert a 0V sense source:
Vc0_alias cin c0 DC 0

* Complementary local inputs needed for Level 2 OAI21/NOR2 (computed in parallel with Level 1)
Xinv_c0 c0 c0b VDD VSS inv_1x
Xinv_p2 p2 p2b VDD VSS inv_1x
Xinv_g2 g2 g2b VDD VSS inv_1x

* Level 1 (AOI21 / NAND2 -> active-low outputs)
Xaoi_c1  g0 p0 c0  c1b  VDD VSS aoi21
Xinv_c1  c1b c1 VDD VSS inv_1x

Xaoi_G10 g1 p1 g0  G10b VDD VSS aoi21
Xnad_P10 p1 p0 P10b VDD VSS nand2

Xaoi_G32 g3 p3 g2  G32b VDD VSS aoi21
Xnad_P32 p3 p2 P32b VDD VSS nand2

* Level 2 (OAI21 / NOR2 -> active-high outputs)
Xoai_c2  G10b P10b c0b  c2  VDD VSS oai21

Xoai_G30 G32b P32b G10b G30 VDD VSS oai21
Xnor_P30 P32b P10b P30  VDD VSS nor2

Xoai_G20 g2b  p2b  G10b G20 VDD VSS oai21
Xnor_P20 p2b  P10b P20  VDD VSS nor2

* Level 3: active-low c3b feeds the S3 XNOR. c4 is restored for Cout.
Xaoi_c3  G20 P20 c0 c3b VDD VSS aoi21

Xaoi_c4  G30 P30 c0 c4b VDD VSS aoi21
Xinv_c4  c4b c4 VDD VSS inv_1x
.ends brent_kung_carry
