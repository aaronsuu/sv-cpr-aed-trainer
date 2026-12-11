onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix binary /masterHEX_testbench/status
add wave -noupdate -radix unsigned /masterHEX_testbench/value
add wave -noupdate /masterHEX_testbench/showValue

add wave -noupdate -radix unsigned /masterHEX_testbench/dut/hundred
add wave -noupdate -radix unsigned /masterHEX_testbench/dut/tens
add wave -noupdate -radix unsigned /masterHEX_testbench/dut/ones

add wave -noupdate -radix binary /masterHEX_testbench/HEX5
add wave -noupdate -radix binary /masterHEX_testbench/HEX4
add wave -noupdate -radix binary /masterHEX_testbench/HEX3
add wave -noupdate -radix binary /masterHEX_testbench/HEX2
add wave -noupdate -radix binary /masterHEX_testbench/HEX1
add wave -noupdate -radix binary /masterHEX_testbench/HEX0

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
WaveRestoreZoom {0 ps} {130 ps}
