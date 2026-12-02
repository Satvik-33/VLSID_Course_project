* Positive-Edge-Triggered TSPC D Flip-Flop (11-Transistor: 9T Core + 2T Output Inverter)
* Technology: TSMC 180nm (lambda = 0.09 um, L = 2*lambda = 0.18 um)
* VDD = 1.8 V
*
* Topology:
*   Stage 1 (Input clocked inverter, transparent when CLK=0): M1, M2, M3 -> node X
*   Stage 2 (Precharge/Evaluate dynamic stage, precharges Y=1 when CLK=0, evaluates Y=D on CLK rising): M4, M5, M6 -> node Y
*   Stage 3 (Output dynamic latch, holds Qb when CLK=0, evaluates Qb=~Y on CLK=1): M7, M8, M9 -> node Qb
*   Stage 4 (Output inverter, restores Q = ~Qb): M10, M11 -> node Q
*
* Sizing (in lambda = 0.09 um):
*   Stage 1: M1, M2 (PMOS) = 16*lambda (1.44u), M3 (NMOS) = 8*lambda (0.72u)
*   Stage 2: M4 (PMOS) = 12*lambda (1.08u), M5, M6 (NMOS) = 16*lambda (1.44u)
*   Stage 3: M7 (PMOS) = 16*lambda (1.44u), M8, M9 (NMOS) = 10*lambda (0.90u)
*   Stage 4: M10 (PMOS) = 20*lambda (1.80u), M11 (NMOS) = 10*lambda (0.90u)

.subckt tspc_dff D CLK Q Qb VDD VSS
* Stage 1: Clocked input stage (X = ~D when CLK = 0)
M1 n1 D   VDD VDD CMOSP W=1.44u L=0.18u
+ AS={5*1.44u*0.09u} PS={10*0.09u+2*1.44u}
+ AD={5*1.44u*0.09u} PD={10*0.09u+2*1.44u}
M2 X  CLK n1  VDD CMOSP W=1.44u L=0.18u
+ AS={5*1.44u*0.09u} PS={10*0.09u+2*1.44u}
+ AD={5*1.44u*0.09u} PD={10*0.09u+2*1.44u}
M3 X  D   VSS VSS CMOSN W=0.72u L=0.18u
+ AS={5*0.72u*0.09u} PS={10*0.09u+2*0.72u}
+ AD={5*0.72u*0.09u} PD={10*0.09u+2*0.72u}

* Stage 2: Dynamic evaluation stage (Y = 1 when CLK = 0; Y = ~X = D when CLK = 1)
M4 Y  CLK VDD VDD CMOSP W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
M5 Y  X   n2  VSS CMOSN W=1.44u L=0.18u
+ AS={5*1.44u*0.09u} PS={10*0.09u+2*1.44u}
+ AD={5*1.44u*0.09u} PD={10*0.09u+2*1.44u}
M6 n2 CLK VSS VSS CMOSN W=1.44u L=0.18u
+ AS={5*1.44u*0.09u} PS={10*0.09u+2*1.44u}
+ AD={5*1.44u*0.09u} PD={10*0.09u+2*1.44u}

* Stage 3: Output clocked latch stage (holds Qb when CLK = 0; Qb = ~Y when CLK = 1)
M7 Qb Y   VDD VDD CMOSP W=1.44u L=0.18u
+ AS={5*1.44u*0.09u} PS={10*0.09u+2*1.44u}
+ AD={5*1.44u*0.09u} PD={10*0.09u+2*1.44u}
M8 Qb CLK n3  VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}
M9 n3 Y   VSS VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}

* Stage 4: Output inverter (Q = ~Qb)
M10 Q Qb VDD VDD CMOSP W=1.80u L=0.18u
+ AS={5*1.80u*0.09u} PS={10*0.09u+2*1.80u}
+ AD={5*1.80u*0.09u} PD={10*0.09u+2*1.80u}
M11 Q Qb VSS VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}
.ends tspc_dff

* Standard output load inverter (Wp/Wn = 20*lambda / 10*lambda = 1.80u / 0.90u, L = 2*lambda = 0.18u)
.subckt inv_load IN OUT VDD VSS
Mp OUT IN VDD VDD CMOSP W=1.80u L=0.18u
+ AS={5*1.80u*0.09u} PS={10*0.09u+2*1.80u}
+ AD={5*1.80u*0.09u} PD={10*0.09u+2*1.80u}
Mn OUT IN VSS VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}
.ends inv_load
