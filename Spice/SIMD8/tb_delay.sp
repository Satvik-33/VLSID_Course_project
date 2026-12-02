Part II SIMD8 carry gate and combinational delay
.include simd8.sp
.temp 27
.options klu noinit
VDD vdd 0 1.8
VH high 0 1.8

* A=FF and B=00 for both Cin edges at 1 and 3 ns.
* A=FE/FF and B=01 for both A0 edges at 7 and 9 ns.
* A=EF/FF and B=10 for both A4 edges at 13 and 15 ns.
VCIN cin 0 PWL(0 0 1n 0 1.04n 1.8 3n 1.8 3.04n 0)
VA0 a0 0 PWL(0 1.8 5n 1.8 5.04n 0 7n 0 7.04n 1.8 9n 1.8 9.04n 0 11n 0 11.04n 1.8)
VB0 b0 0 PWL(0 0 5n 0 5.04n 1.8 11n 1.8 11.04n 0)
VA4 a4 0 PWL(0 1.8 11n 1.8 11.04n 0 13n 0 13.04n 1.8 15n 1.8 15.04n 0)
VB4 b4 0 PWL(0 0 11n 0 11.04n 1.8)

Xbase high high high a4 high high high a0 0 0 0 b4 0 0 0 b0 cin
+ base_s7 base_s6 base_s5 base_s4 base_s3 base_s2 base_s1 base_s0 base_cout1 base_cout0 vdd 0 direct8_comb
XLbase base_s7 base_s6 base_s5 base_s4 base_s3 base_s2 base_s1 base_s0 base_cout1 base_cout0 vdd 0 adder8_loads
Xwide high high high a4 high high high a0 0 0 0 b4 0 0 0 b0 cin 0
+ wide_s7 wide_s6 wide_s5 wide_s4 wide_s3 wide_s2 wide_s1 wide_s0 wide_cout1 wide_cout0 vdd 0 simd8_comb
XLwide wide_s7 wide_s6 wide_s5 wide_s4 wide_s3 wide_s2 wide_s1 wide_s0 wide_cout1 wide_cout0 vdd 0 adder8_loads
Xsplit high high high a4 high high high a0 0 0 0 b4 0 0 0 b0 cin high
+ split_s7 split_s6 split_s5 split_s4 split_s3 split_s2 split_s1 split_s0 split_cout1 split_cout0 vdd 0 simd8_comb
XLsplit split_s7 split_s6 split_s5 split_s4 split_s3 split_s2 split_s1 split_s0 split_cout1 split_cout0 vdd 0 adder8_loads

* Standalone carry-gate truth table for the four input combinations.
VG_CARRY gate_cout0 0 PWL(0 0 2n 0 2.04n 1.8 6n 1.8 6.04n 0)
VG_MODE gate_mode 0 PWL(0 0 4n 0 4.04n 1.8)
XG gate_cout0 gate_mode gate_cin1 vdd 0 carry_gate
XLG gate_cin1 gate_load vdd 0 inv_2x

.control
set hcopydevtype=svg
set svg_intopts = ( 1250 650 18 0 1 2 1 )
setcs svg_stropts = ( white Arial Arial )
set color1=black
set color2=blue
set color3="#008450"
set color4=red
set color5="#8140A8"
tran 1p 17n 0 1p

meas tran gate00 FIND v(gate_cin1) AT=1n
meas tran gate10 FIND v(gate_cin1) AT=3n
meas tran gate11 FIND v(gate_cin1) AT=5n
meas tran gate01 FIND v(gate_cin1) AT=7n
echo "cout0 mode cin1_V expected_bit" > carry_gate.txt
echo 0 0 $&gate00 0 >> carry_gate.txt
echo 1 0 $&gate10 1 >> carry_gate.txt
echo 1 1 $&gate11 0 >> carry_gate.txt
echo 0 1 $&gate01 0 >> carry_gate.txt
if (abs(gate00) < 0.2) & (abs(gate10 - 1.8) < 0.2) & (abs(gate11) < 0.2) & (abs(gate01) < 0.2)
    echo "PASS" >> carry_gate.txt
else
    echo "FAIL" >> carry_gate.txt
end
setcs curplottitle = "Koppu Satvik - 2026122008 - Q2 - Part II"
hardcopy plots/q2_carry_gate.svg v(gate_cout0) v(gate_mode) v(gate_cin1) xlimit 0 8n

echo "design input input_edge output delay_ps" > delay_detail.txt
echo "design worst_measured_delay_ps input input_edge output" > delay.txt
foreach mode 0 1 2
    set design = base
    set prefix = base_
    if $mode = 1
        set design = wide
        set prefix = wide_
    end
    if $mode = 2
        set design = split
        set prefix = split_
    end
    let worst = 0
    foreach path 0 1 2
        set input = cin
        set rising_from = 0.95n
        set falling_from = 2.95n
        if $path = 1
            set input = a0
            set rising_from = 6.95n
            set falling_from = 8.95n
        end
        if $path = 2
            set input = a4
            set rising_from = 12.95n
            set falling_from = 14.95n
        end
        foreach rising 1 0
            set edge = rise
            set from = $rising_from
            set source_edge = RISE=1
            set sum_edge = FALL=1
            if $rising = 0
                set edge = fall
                set from = $falling_from
                set source_edge = FALL=1
                set sum_edge = RISE=1
            end
            * Pins 8 and 9 are the lower and upper carry outputs.
            foreach pin 7 6 5 4 3 2 1 0 9 8
                let measure_pin = 1
                if $path = 2
                    if ($pin < 4) | ($pin = 8)
                        let measure_pin = 0
                    end
                else
                    if ($mode = 2) & ($pin >= 4) & ($pin <> 8)
                        let measure_pin = 0
                    end
                end
                if measure_pin
                    set output = s$pin
                    set target_edge = $sum_edge
                    if $pin >= 8
                        set output = cout0
                        if $pin = 9
                            set output = cout1
                        end
                        set target_edge = $source_edge
                    end
                    set node = $prefix$output
                    let delay = -1
                    meas tran delay TRIG v($input) VAL=0.9 $source_edge TD=$from TARG v($node) VAL=0.9 $target_edge TD=$from
                    let ps = delay * 1e12
                    echo $design $input $edge $output $&ps >> delay_detail.txt
                    if ps > worst
                        let worst = ps
                        set worst_input = $input
                        set worst_edge = $edge
                        set worst_output = $output
                    end
                end
            end
        end
    end
    echo $design $&worst $worst_input $worst_edge $worst_output >> delay.txt
end

* PDF Q4(a): Cin rising to S7 falling with A=FF, B=00.
meas tran base_cin_s7 TRIG v(cin) VAL=0.9 RISE=1 TARG v(base_s7) VAL=0.9 FALL=1
meas tran wide_cin_s7 TRIG v(cin) VAL=0.9 RISE=1 TARG v(wide_s7) VAL=0.9 FALL=1
let base_ps = base_cin_s7 * 1e12
let wide_ps = wide_cin_s7 * 1e12
let penalty_ps = wide_ps - base_ps
let penalty_pct = 100 * penalty_ps / base_ps
echo "Q4a base_ps wide_ps delay_penalty_ps delay_penalty_pct" >> delay.txt
echo $&base_ps $&wide_ps $&penalty_ps $&penalty_pct >> delay.txt
echo "* Measured Q4a delays" > delay_values.inc
echo .control >> delay_values.inc
echo let base_path_ps = $&base_ps >> delay_values.inc
echo let wide_path_ps = $&wide_ps >> delay_values.inc
echo .endc >> delay_values.inc

setcs curplottitle = "Koppu Satvik - 2026122008 - Q3 - Part II - 8-bit mode"
hardcopy plots/q3_mode0_delay.svg v(a0) v(wide_s3) v(wide_s7) v(wide_cout1) xlimit 6.8n 10.5n
setcs curplottitle = "Koppu Satvik - 2026122008 - Q3 - Part II - dual 4-bit mode"
hardcopy plots/q3_mode1_low_delay.svg v(a0) v(split_s3) v(split_cout0) xlimit 6.8n 9.8n
hardcopy plots/q3_mode1_high_delay.svg v(a4) v(split_s7) v(split_cout1) xlimit 12.8n 15.8n
setcs curplottitle = "Koppu Satvik - 2026122008 - Q4a - Part II"
hardcopy plots/q4a_delay_penalty.svg v(cin) v(base_s7) v(wide_s7) xlimit 0.8n 3.8n
quit
.endc
.end
