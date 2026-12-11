onerror {resume}
quietly WaveActivateNextPane {} 0
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[0]}
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[1]}
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[2]}
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[3]}
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[4]}
add wave -noupdate -radix unsigned {/scoreboard_testbench/counts[5]}

add wave -noupdate -radix binary {/scoreboard_testbench/red[0]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[0]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[1]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[2]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[2]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[4]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[4]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[6]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[6]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[8]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[8]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[10]}
add wave -noupdate -radix binary {/scoreboard_testbench/green[10]}
add wave -noupdate -radix binary {/scoreboard_testbench/red[12]}
add wave -noupdate -radix binary {/scoreboard_testbench/blue}

TreeUpdate [SetDefaultTree]
WaveRestoreCursors {{Cursor 1} {0 ps} 0}
quietly wave cursor active 1
configure wave -namecolwidth 200
configure wave -valuecolwidth 140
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
WaveRestoreZoom {0 ps} {40 ps}
