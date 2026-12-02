* Static CMOS Standard Cell Primitive Library
* Technology: TSMC 180nm (lambda = 0.09 um, Ln = Lp = 2*lambda = 0.18 um)
* VDD = 1.8 V
*
* Sizing convention (unit inverter = 12*lambda / 6*lambda):
*   inv_1x : Wp=12*lambda (1.08u), Wn=6*lambda  (0.54u)
*   inv_2x : Wp=20*lambda (1.80u), Wn=10*lambda (0.90u) -- matches spec output load
*   nand2  : Wp=12*lambda (1.08u), Wn=12*lambda (1.08u)
*   nor2   : Wp=24*lambda (2.16u), Wn=6*lambda  (0.54u)
*   aoi21  : Wp=24*lambda (2.16u), Wn_single=6*lambda (0.54u), Wn_series=12*lambda (1.08u)
*   oai21  : Wp=24*lambda (2.16u), Wn=12*lambda (1.08u)
*   xor2   : 10T static CMOS via NOR2 + AOI21: N = ~(A+B), Y = ~(N + A*B)

.subckt inv_1x IN OUT VDD VSS
Mp OUT IN VDD VDD CMOSP W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
Mn OUT IN VSS VSS CMOSN W=0.54u L=0.18u
+ AS={5*0.54u*0.09u} PS={10*0.09u+2*0.54u}
+ AD={5*0.54u*0.09u} PD={10*0.09u+2*0.54u}
.ends inv_1x

.subckt inv_2x IN OUT VDD VSS
Mp OUT IN VDD VDD CMOSP W=1.80u L=0.18u
+ AS={5*1.80u*0.09u} PS={10*0.09u+2*1.80u}
+ AD={5*1.80u*0.09u} PD={10*0.09u+2*1.80u}
Mn OUT IN VSS VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}
.ends inv_2x

.subckt nand2 A B Y VDD VSS
Mp1 Y  A VDD VDD CMOSP W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
Mp2 Y  B VDD VDD CMOSP W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
Mn1 Y  A n1  VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
Mn2 n1 B VSS VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
.ends nand2

.subckt nor2 A B Y VDD VSS
Mp1 n1 A VDD VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
Mp2 Y  B n1  VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
Mn1 Y  A VSS VSS CMOSN W=0.54u L=0.18u
+ AS={5*0.54u*0.09u} PS={10*0.09u+2*0.54u}
+ AD={5*0.54u*0.09u} PD={10*0.09u+2*0.54u}
Mn2 Y  B VSS VSS CMOSN W=0.54u L=0.18u
+ AS={5*0.54u*0.09u} PS={10*0.09u+2*0.54u}
+ AD={5*0.54u*0.09u} PD={10*0.09u+2*0.54u}
.ends nor2

* AOI21: Y = ~(A + B*C)
.subckt aoi21 A B C Y VDD VSS
MpA n1 A VDD VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MpB Y  B n1  VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MpC Y  C n1  VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MnA Y  A VSS VSS CMOSN W=0.54u L=0.18u
+ AS={5*0.54u*0.09u} PS={10*0.09u+2*0.54u}
+ AD={5*0.54u*0.09u} PD={10*0.09u+2*0.54u}
MnB Y  B n2  VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
MnC n2 C VSS VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
.ends aoi21

* OAI21: Y = ~(A * (B + C))
.subckt oai21 A B C Y VDD VSS
MpA Y  A VDD VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MpB n1 B VDD VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MpC Y  C n1  VDD CMOSP W=2.16u L=0.18u
+ AS={5*2.16u*0.09u} PS={10*0.09u+2*2.16u}
+ AD={5*2.16u*0.09u} PD={10*0.09u+2*2.16u}
MnA Y  A n2  VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
MnB n2 B VSS VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
MnC n2 C VSS VSS CMOSN W=1.08u L=0.18u
+ AS={5*1.08u*0.09u} PS={10*0.09u+2*1.08u}
+ AD={5*1.08u*0.09u} PD={10*0.09u+2*1.08u}
.ends oai21

* Static CMOS 10T XOR2: Y = A ^ B = ~(~(A+B) + A*B)
.subckt xor2 A B Y VDD VSS
Xnor A B n_or VDD VSS nor2
Xaoi n_or A B Y VDD VSS aoi21
.ends xor2
