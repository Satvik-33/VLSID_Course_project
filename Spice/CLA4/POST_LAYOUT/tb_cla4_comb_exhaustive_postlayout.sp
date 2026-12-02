Original CLA4 post-layout exhaustive DC arithmetic test
.include "cla4_comb_pex.sp"
VDD VDD 0 1.8
Vword code 0 0

Bcin cin 0 V=1.8*(floor(v(code)/1)-2*floor(v(code)/2))
Bb0 b0 0 V=1.8*(floor(v(code)/2)-2*floor(v(code)/4))
Bb1 b1 0 V=1.8*(floor(v(code)/4)-2*floor(v(code)/8))
Bb2 b2 0 V=1.8*(floor(v(code)/8)-2*floor(v(code)/16))
Bb3 b3 0 V=1.8*(floor(v(code)/16)-2*floor(v(code)/32))
Ba0 a0 0 V=1.8*(floor(v(code)/32)-2*floor(v(code)/64))
Ba1 a1 0 V=1.8*(floor(v(code)/64)-2*floor(v(code)/128))
Ba2 a2 0 V=1.8*(floor(v(code)/128)-2*floor(v(code)/256))
Ba3 a3 0 V=1.8*(floor(v(code)/256)-2*floor(v(code)/512))

XDUT a3 a2 a1 a0 b3 b2 b1 b0 cin s3 s2 s1 s0 cout VDD 0 cla4_comb

.control
set wr_singlescale
dc Vword 0 511 1
wrdata cla4_exhaustive_postlayout.txt v(s3) v(s2) v(s1) v(s0) v(cout)
quit
.endc
.end
