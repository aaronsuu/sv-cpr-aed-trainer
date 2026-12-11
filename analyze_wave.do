onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /analyze_testbench/clk
add wave -noupdate /analyze_testbench/reset
add wave -noupdate /analyze_testbench/start
add wave -noupdate {/analyze_testbench/KEY[2]}
add wave -noupdate {/analyze_testbench/KEY[0]}

add wave -noupdate /analyze_testbench/dut/ps
add wave -noupdate -radix binary /analyze_testbench/dut/random
add wave -noupdate /analyze_testbench/dut/shockAdv

add wave -noupdate /analyze_testbench/dut/cpr
add wave -noupdate /analyze_testbench/dut/shockPulse
add wave -noupdate /analyze_testbench/dut/tenSeconds
add wave -noupdate /analyze_testbench/dut/shockLate
add wave -noupdate /analyze_testbench/dut/noShockDone

add wave -noupdate -radix binary /analyze_testbench/errorCode
add wave -noupdate -radix binary /analyze_testbench/showBolt
add wave -noupdate /analyze_testbench/finalStatus
add wave -noupdate /analyze_testbench/dut/firstDone
add wave -noupdate /analyze_testbench/rosc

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
WaveRestoreZoom {0 ps} {3900 ps}
