onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate /DE1_SoC_testbench/CLOCK_50
add wave -noupdate {/DE1_SoC_testbench/SW[9]}
add wave -noupdate {/DE1_SoC_testbench/SW[1]}
add wave -noupdate {/DE1_SoC_testbench/KEY[3]}
add wave -noupdate {/DE1_SoC_testbench/KEY[2]}
add wave -noupdate {/DE1_SoC_testbench/KEY[1]}
add wave -noupdate {/DE1_SoC_testbench/KEY[0]}

add wave -noupdate /DE1_SoC_testbench/dut/ps
add wave -noupdate /DE1_SoC_testbench/dut/aedMod/ps
add wave -noupdate /DE1_SoC_testbench/dut/aedMod/shockAdv
add wave -noupdate -radix unsigned /DE1_SoC_testbench/dut/compress/count
add wave -noupdate -radix unsigned /DE1_SoC_testbench/dut/cycleCount
add wave -noupdate -radix unsigned /DE1_SoC_testbench/dut/bpm
add wave -noupdate /DE1_SoC_testbench/dut/rosc

add wave -noupdate -radix binary /DE1_SoC_testbench/dut/fault
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[0]}
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[1]}
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[2]}
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[3]}
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[4]}
add wave -noupdate -radix unsigned {/DE1_SoC_testbench/dut/faultCounts[5]}
add wave -noupdate -radix unsigned /DE1_SoC_testbench/dut/faultTotal

add wave -noupdate -radix binary /DE1_SoC_testbench/dut/hexStatus
add wave -noupdate -radix binary /DE1_SoC_testbench/dut/boardCode
add wave -noupdate -radix binary /DE1_SoC_testbench/LEDR

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 220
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
WaveRestoreZoom {0 ps} {33000 ps}
