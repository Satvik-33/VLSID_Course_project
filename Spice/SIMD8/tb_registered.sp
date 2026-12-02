Part II SIMD8 registered verification and power
.include simd8.sp
.temp 27
.options klu noinit
.param tclk=1.6n clk_start=0.5n slew=40p switch_mode=0
.param t1={clk_start+2.5*tclk} t2={t1+tclk} t3={t2+tclk} t4={t3+tclk}
.param t5={t4+tclk} t6={t5+tclk} t7={t6+tclk} t8={t7+tclk} t9={t8+tclk} t10={t9+tclk}

* Identical input sources and independent power supplies.
VBASE vbase 0 1.8
VWIDE vwide 0 1.8
VSPLIT vsplit 0 1.8
VH high 0 1.8
VCLK clk 0 PULSE(0 1.8 {clk_start} {slew} {slew} {tclk/2-slew} {tclk})

* Input vectors (A, B, Cin):
* 0 FF 00 0  initial vector held through clock startup
* 1 FF 00 1  full Cin carry path
* 2 FF 00 0
* 3 FE 01 0
* 4 FF 01 0  full lower A0 path
* 5 FE 01 0
* 6 EF 10 0
* 7 FF 10 0  full upper A4 path
* 8 EF 10 0
* 9 6C 95 1  mixed operands and both carry outputs
* 10 FF 00 0  return to initial vector
VA0 a0 0 PWL(0 1.8 {t3} 1.8 {t3+slew} 0 {t4} 0 {t4+slew} 1.8
+ {t5} 1.8 {t5+slew} 0 {t6} 0 {t6+slew} 1.8 {t9} 1.8 {t9+slew} 0 {t10} 0 {t10+slew} 1.8)
VA4 a4 0 PWL(0 1.8 {t6} 1.8 {t6+slew} 0 {t7} 0 {t7+slew} 1.8
+ {t8} 1.8 {t8+slew} 0 {t10} 0 {t10+slew} 1.8)
VA17 a17 0 PWL(0 1.8 {t9} 1.8 {t9+slew} 0 {t10} 0 {t10+slew} 1.8)
VB0 b0 0 PWL(0 0 {t3} 0 {t3+slew} 1.8 {t6} 1.8 {t6+slew} 0
+ {t9} 0 {t9+slew} 1.8 {t10} 1.8 {t10+slew} 0)
VB4 b4 0 PWL(0 0 {t6} 0 {t6+slew} 1.8 {t10} 1.8 {t10+slew} 0)
VB27 b27 0 PWL(0 0 {t9} 0 {t9+slew} 1.8 {t10} 1.8 {t10+slew} 0)
VCIN cin 0 PWL(0 0 {t1} 0 {t1+slew} 1.8 {t2} 1.8 {t2+slew} 0
+ {t9} 0 {t9+slew} 1.8 {t10} 1.8 {t10+slew} 0)
VMODE mode 0 PWL(0 0 {t4} 0 {t4+slew} {1.8*switch_mode}
+ {t8} {1.8*switch_mode} {t8+slew} 0)

Xbase a17 high high a4 high high a17 a0 b27 0 0 b4 0 b27 0 b0 cin clk
+ base_s7 base_s6 base_s5 base_s4 base_s3 base_s2 base_s1 base_s0 base_cout1 base_cout0 vbase 0 direct8_top
XLbase base_s7 base_s6 base_s5 base_s4 base_s3 base_s2 base_s1 base_s0 base_cout1 base_cout0 vbase 0 adder8_loads
Xwide a17 high high a4 high high a17 a0 b27 0 0 b4 0 b27 0 b0 cin mode clk
+ wide_s7 wide_s6 wide_s5 wide_s4 wide_s3 wide_s2 wide_s1 wide_s0 wide_cout1 wide_cout0 vwide 0 simd8_top
XLwide wide_s7 wide_s6 wide_s5 wide_s4 wide_s3 wide_s2 wide_s1 wide_s0 wide_cout1 wide_cout0 vwide 0 adder8_loads
Xsplit a17 high high a4 high high a17 a0 b27 0 0 b4 0 b27 0 b0 cin high clk
+ split_s7 split_s6 split_s5 split_s4 split_s3 split_s2 split_s1 split_s0 split_cout1 split_cout0 vsplit 0 simd8_top
XLsplit split_s7 split_s6 split_s5 split_s4 split_s3 split_s2 split_s1 split_s0 split_cout1 split_cout0 vsplit 0 adder8_loads

.save v(clk) v(cin) v(mode) v(a0) v(a4) i(vbase) i(vwide) i(vsplit)
.save v(base_s7) v(base_s6) v(base_s5) v(base_s4) v(base_s3) v(base_s2) v(base_s1) v(base_s0) v(base_cout1) v(base_cout0)
.save v(wide_s7) v(wide_s6) v(wide_s5) v(wide_s4) v(wide_s3) v(wide_s2) v(wide_s1) v(wide_s0) v(wide_cout1) v(wide_cout0)
.save v(split_s7) v(split_s6) v(split_s5) v(split_s4) v(split_s3) v(split_s2) v(split_s1) v(split_s0) v(split_cout1) v(split_cout0)

.control
set hcopydevtype=svg
set svg_intopts = ( 1250 650 18 0 1 2 1 )
setcs svg_stropts = ( white Arial Arial )
set color1=black
set color2=blue
set color3="#008450"
set color4=red
set color5="#8140A8"

* Bits 0-7 are sum, bit 8 is lower carry, bit 9 is upper carry.
compose expect_base values 255 768 255 255 768 255 255 527 255 770 255
compose expect_split values 255 496 255 255 496 255 255 527 255 498 255
compose expect_switch values 255 768 255 255 496 255 255 527 255 770 255
let base_best_ps = 0
let wide_best_ps = 0
let split_best_ps = 0
let common_ps = 0
let base_uw = 0
let wide_uw = 0
let split_uw = 0
let plot_from = 0
let plot_to = 0

echo "period_ps base_pass wide_pass split_pass" > clock_sweep.txt
echo "vector sample_ns expected_base base expected_wide wide expected_split split" > functional.txt
echo "design min_passing_period_ps max_tested_GHz" > power.txt

* Sweep static modes, then rerun at 1.6 ns with mode changing on live inputs.
foreach reconfigure 0 1
    let period_ps = 1500
    if $reconfigure
        let period_ps = 1600
    end
    alterparam switch_mode = $reconfigure
    while const.period_ps >= 650
        let period = const.period_ps * 1p
        let finish = 0.5n + 14 * period
        let power_start = 0.5n + 2.25 * period
        let power_stop = power_start + 10 * period
        alterparam tclk = $&period
        reset
        tran 3p $&finish 0 3p

        let base_code = (v(base_s0) gt 0.9) + 2*(v(base_s1) gt 0.9) + 4*(v(base_s2) gt 0.9) + 8*(v(base_s3) gt 0.9)
        + + 16*(v(base_s4) gt 0.9) + 32*(v(base_s5) gt 0.9) + 64*(v(base_s6) gt 0.9) + 128*(v(base_s7) gt 0.9)
        + + 256*(v(base_cout0) gt 0.9) + 512*(v(base_cout1) gt 0.9)
        let wide_code = (v(wide_s0) gt 0.9) + 2*(v(wide_s1) gt 0.9) + 4*(v(wide_s2) gt 0.9) + 8*(v(wide_s3) gt 0.9)
        + + 16*(v(wide_s4) gt 0.9) + 32*(v(wide_s5) gt 0.9) + 64*(v(wide_s6) gt 0.9) + 128*(v(wide_s7) gt 0.9)
        + + 256*(v(wide_cout0) gt 0.9) + 512*(v(wide_cout1) gt 0.9)
        let split_code = (v(split_s0) gt 0.9) + 2*(v(split_s1) gt 0.9) + 4*(v(split_s2) gt 0.9) + 8*(v(split_s3) gt 0.9)
        + + 16*(v(split_s4) gt 0.9) + 32*(v(split_s5) gt 0.9) + 64*(v(split_s6) gt 0.9) + 128*(v(split_s7) gt 0.9)
        + + 256*(v(split_cout0) gt 0.9) + 512*(v(split_cout1) gt 0.9)
        let base_pass = 1
        let wide_pass = 1
        let split_pass = 1
        let index = 0
        while index <= 10
            * Input launches at (index+2) clocks, output captures one clock later.
            let sample = 0.5n + (index + 3.5) * const.period_ps * 1p
            let base_value = -1
            let wide_value = -1
            let split_value = -1
            meas tran base_value FIND base_code AT=$&sample
            meas tran wide_value FIND wide_code AT=$&sample
            meas tran split_value FIND split_code AT=$&sample
            let base_expected = const.expect_base[index]
            let wide_expected = base_expected
            let split_expected = const.expect_split[index]
            if $reconfigure
                let wide_expected = const.expect_switch[index]
            end
            if abs(base_value - base_expected) > 0.1
                let base_pass = 0
            end
            if abs(wide_value - wide_expected) > 0.1
                let wide_pass = 0
            end
            if abs(split_value - split_expected) > 0.1
                let split_pass = 0
            end
            if $reconfigure
                let sample_ns = sample * 1e9
                echo $&index $&sample_ns $&base_expected $&base_value $&wide_expected $&wide_value $&split_expected $&split_value >> functional.txt
            end
            let index = index + 1
        end

        if $reconfigure
            echo "Mode-switch run pass flags" $&base_pass $&wide_pass $&split_pass >> functional.txt
            setcs curplottitle = "Koppu Satvik - 2026122008 - Q1 - Part II - registered mode switch"
            hardcopy plots/q1_mode_switch.svg v(clk) v(mode) v(wide_s7) v(wide_cout1) xlimit 4.5n 21.5n
            destroy $curplot
            break
        end

        echo $&const.period_ps $&base_pass $&wide_pass $&split_pass >> clock_sweep.txt
        if base_pass
            let const.base_best_ps = const.period_ps
        end
        if wide_pass
            let const.wide_best_ps = const.period_ps
        end
        if split_pass
            let const.split_best_ps = const.period_ps
        end
        if base_pass & wide_pass & split_pass
            meas tran ibase AVG i(vbase) FROM=$&power_start TO=$&power_stop
            meas tran iwide AVG i(vwide) FROM=$&power_start TO=$&power_stop
            meas tran isplit AVG i(vsplit) FROM=$&power_start TO=$&power_stop
            let const.base_uw = -1.8e6 * ibase
            let const.wide_uw = -1.8e6 * iwide
            let const.split_uw = -1.8e6 * isplit
            let const.plot_from = power_start
            let const.plot_to = power_stop
            if const.common_ps > 0
                destroy $best_plot
            end
            let const.common_ps = const.period_ps
            set best_plot = $curplot
        else
            if (base_pass = 0) & (wide_pass = 0) & (split_pass = 0)
                destroy $curplot
                break
            end
            destroy $curplot
        end
        setplot const
        let period_ps = period_ps - 50
    end
    setplot const
end

if common_ps = 0
    echo "ERROR: no common passing clock period." >> power.txt
    quit
end

let base_ghz = 1000 / base_best_ps
let wide_ghz = 1000 / wide_best_ps
let split_ghz = 1000 / split_best_ps
let common_ghz = 1000 / common_ps
let overhead_pct = 100 * (wide_uw - base_uw) / base_uw
echo baseline $&base_best_ps $&base_ghz >> power.txt
echo simd_mode0 $&wide_best_ps $&wide_ghz >> power.txt
echo simd_mode1 $&split_best_ps $&split_ghz >> power.txt
echo "Q4b common_period_ps common_GHz base_uW mode0_uW mode1_uW mode0_overhead_pct" >> power.txt
echo $&common_ps $&common_ghz $&base_uw $&wide_uw $&split_uw $&overhead_pct >> power.txt

* Delay from Q4(a). 1 uW * ps^2 = 1e-30 J*s.
source delay_values.inc
let base_edp = base_uw * base_path_ps^2
let wide_edp = wide_uw * wide_path_ps^2
let edp_overhead_pct = 100 * (wide_edp - base_edp) / base_edp
echo "Q4c base_EDP_in_1e-30_Js mode0_EDP_in_1e-30_Js overhead_pct" >> power.txt
echo $&base_edp $&wide_edp $&edp_overhead_pct >> power.txt

setplot $best_plot
setcs curplottitle = "Koppu Satvik - 2026122008 - Q1 - Part II - 8-bit mode"
hardcopy plots/q1_mode0.svg v(clk) v(cin) v(wide_s7) v(wide_cout1) xlimit $&const.plot_from $&const.plot_to
setcs curplottitle = "Koppu Satvik - 2026122008 - Q1 - Part II - dual 4-bit mode"
hardcopy plots/q1_mode1.svg v(clk) v(cin) v(split_s3) v(split_s7) v(split_cout0) xlimit $&const.plot_from $&const.plot_to

let p_base = -1.8 * i(vbase)
let p_mode0 = -1.8 * i(vwide)
let p_mode1 = -1.8 * i(vsplit)
settype power p_base p_mode0 p_mode1
setcs curplottitle = "Koppu Satvik - 2026122008 - Q4b - Part II"
hardcopy plots/q4b_power.svg p_base p_mode0 p_mode1 xlimit $&const.plot_from $&const.plot_to
quit
.endc
.end
