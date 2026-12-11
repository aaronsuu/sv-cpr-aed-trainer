onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /metronome_testbench/clk
add wave -noupdate /metronome_testbench/reset

add wave -noupdate -radix unsigned /metronome_testbench/dut/beatTime/count
add wave -noupdate /metronome_testbench/dut/beat
add wave -noupdate -radix unsigned /metronome_testbench/dut/flashTime/count
add wave -noupdate /metronome_testbench/dut/done

add wave -noupdate /metronome_testbench/flash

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
WaveRestoreZoom {0 ps} {3700 ps}
