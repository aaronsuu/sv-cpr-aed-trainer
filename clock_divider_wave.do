onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /clock_divider_testbench/clock

add wave -noupdate -radix unsigned /clock_divider_testbench/divided_clocks
add wave -noupdate {/clock_divider_testbench/divided_clocks[0]}
add wave -noupdate {/clock_divider_testbench/divided_clocks[1]}
add wave -noupdate {/clock_divider_testbench/divided_clocks[2]}
add wave -noupdate {/clock_divider_testbench/divided_clocks[3]}
add wave -noupdate {/clock_divider_testbench/divided_clocks[4]}

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 150
configure wave -valuecolwidth 100
configure wave -justifyvalue left
configure wave -signalnamewidth 0
configure wave -snapdistance 10
configure wave -datasetprefix 0
configure wave -rowmargin 4
configure wave -childrowmargin 2
configure wave -gridoffset 0
configure wave -gridperiod 1
configure wave -griddelta 40
configure wave -timeline 0
configure wave -timelineunits ps
update
WaveRestoreZoom {0 ps} {3400 ps}
