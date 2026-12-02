TSPC D flip-flop timing
.include TSMC_180nm.txt
.include tspc_dff.sp

.temp 27
.options reltol=1e-4
VDD vdd 0 1.8
VCLK clk 0 PULSE(0 1.8 1n 50p 50p 950p 2n)
VD d 0 PWL(0 0 1.5n 0 1.55n 1.8 4.5n 1.8)
XDUT d clk q qb vdd 0 tspc_dff
XLOAD q load_out vdd 0 inv_load
.save v(clk) v(d) v(q)

.control
set numdgt=8
set hcopydevtype=svg
set svg_intopts = ( 1100 620 18 0 1 2 1 )
setcs svg_stropts = ( white Arial Arial )
set color1=black
set color2=blue
set color3="#008450"
set color4=red

echo "test Q_edge limit_ps clk_to_q_ps next_failing_offset_ps" > results.txt
echo "test Q_edge offset_ps clk_to_q_ps pass" > sweep.txt
echo "A clock-to-Q value of -1 means the capture failed." >> sweep.txt

let nominal_ps = 0
let last_delay = 0

foreach falling 0 1
    let before = 0
    let after = 1.8
    set edge = rise
    set suffix = rise.svg
    set q_crossing = RISE=1
    if $falling
        let before = 1.8
        let after = 0
        set edge = fall
        set suffix = fall.svg
        set q_crossing = FALL=1
    end
    * 0 = nominal delay, 1 = setup, 2 = hold. Offsets are in ps.
    foreach test 0 1 2
        let offset = 100
        let last_pass = -1000
        set xmin = 2.75n
        if $test = 0
            let offset = 1500
            set name = clock_to_q
            set prefix = plots/native/clock_to_q_
            set title = "Clock-to-Q"
            set xmin = 1.25n
        else
            if $test = 1
                set name = setup
                set prefix = plots/native/setup_
                set title = "Setup time"
            else
                set name = hold
                set prefix = plots/native/hold_
                set title = "Hold time"
            end
        end
        set plotfile = $prefix$suffix

        while const.offset >= -200
            * The second CLK rising edge crosses 0.9 V at 3.025 ns.
            * D ramps for 50 ps, so its midpoint is 25 ps after its start.
            if $test < 2
                let edge_start = 3n - const.offset * 1p
                let edge_end = edge_start + 50p
                alter @vd[pwl] = [ 0 $&const.before $&edge_start $&const.before $&edge_end $&const.after 4.5n $&const.after ]
            else
                let edge_start = 3n + const.offset * 1p
                let edge_end = edge_start + 50p
                alter @vd[pwl] = [ 0 $&const.before 1.5n $&const.before 1.55n $&const.after $&edge_start $&const.after $&edge_end $&const.before 4.5n $&const.before ]
            end

            tran 0.5p 4n 0 0.5p
            meas tran q_before FIND v(q) AT=2.75n
            meas tran q_min MIN v(q) FROM=3.3n TO=3.9n
            meas tran q_max MAX v(q) FROM=3.3n TO=3.9n
            let delay = -1
            let delay_ps = -1
            let passed = 0
            if (abs(q_before - const.before) < 0.2) & (abs(q_min - const.after) < 0.2) & (abs(q_max - const.after) < 0.2)
                meas tran delay TRIG v(clk) VAL=0.9 RISE=2 TARG v(q) VAL=0.9 $q_crossing TD=2.75n
                if delay > 0
                    let delay_ps = delay * 1e12
                end
            end

            if $test = 0
                if delay_ps < 0
                    echo "ERROR: nominal capture failed for Q $edge" >> results.txt
                    quit
                end
                let const.nominal_ps = delay_ps
                echo $name $edge - $&delay_ps - >> results.txt
                hardcopy $plotfile v(clk) v(d) v(q) xlimit $xmin 3.4n title "$title"
                destroy $curplot
                break
            end

            if (delay_ps > 0) & (delay_ps <= 1.05 * const.nominal_ps)
                let passed = 1
            end
            echo $name $edge $&const.offset $&delay_ps $&passed >> sweep.txt

            if passed
                if const.last_pass > -1000
                    destroy $last_plot
                end
                let const.last_pass = const.offset
                let const.last_delay = delay_ps
                set last_plot = $curplot
                let const.offset = const.offset - 1
            else
                destroy $curplot
                if const.last_pass = -1000
                    echo "ERROR: $name sweep did not start with a passing capture for Q $edge" >> results.txt
                    quit
                end
                echo $name $edge $&const.last_pass $&const.last_delay $&const.offset >> results.txt
                setplot $last_plot
                hardcopy $plotfile v(clk) v(d) v(q) xlimit $xmin 3.4n title "$title"
                destroy $curplot
                break
            end
        end
        if const.offset < -200
            echo "ERROR: $name sweep did not reach a failing capture for Q $edge" >> results.txt
            quit
        end
    end
end
quit
.endc
.end
