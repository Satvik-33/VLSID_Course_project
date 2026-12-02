* Schematic output load used in the original post-layout CLA4 benches.
* Uses device models supplied by the extracted DUT include.
.subckt inv_2x IN OUT VDD VSS
Mp OUT IN VDD VDD CMOSP W=1.80u L=0.18u
+ AS={5*1.80u*0.09u} PS={10*0.09u+2*1.80u}
+ AD={5*1.80u*0.09u} PD={10*0.09u+2*1.80u}
Mn OUT IN VSS VSS CMOSN W=0.90u L=0.18u
+ AS={5*0.90u*0.09u} PS={10*0.09u+2*0.90u}
+ AD={5*0.90u*0.09u} PD={10*0.09u+2*0.90u}
.ends inv_2x
