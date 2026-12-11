onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /compressionAndCount_testbench/clk
add wave -noupdate /compressionAndCount_testbench/reset
add wave -noupdate /compressionAndCount_testbench/KEY

add wave -noupdate /compressionAndCount_testbench/dut/pulse
add wave -noupdate -radix unsigned /compressionAndCount_testbench/dut/count
add wave -noupdate /compressionAndCount_testbench/cycle

add wave -noupdate -radix unsigned /compressionAndCount_testbench/bpm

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
WaveRestoreZoom {0 ps} {14500 ps}
