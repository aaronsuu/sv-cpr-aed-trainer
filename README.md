# CPR/AED Instructional Simulator

A SystemVerilog instructional simulator for the Terasic DE1-SoC FPGA that walks a trainee through a simplified adult Basic Life Support (BLS) cardiac arrest call. It was built for UW EE 271 (Digital Logic & Design Lab 8) as a low-cost, open-source alternative to commercial CPR feedback manikins.

## Features

- Guided BLS scenario: breathing check, cycles of 30 compressions followed by 2 breaths, and two simulated AED analyses (one advising a shock, one advising no shock).
- Compression-rate feedback: the rate is estimated over 6-second windows, with a flashing metronome LED and too-slow / too-fast indicator LEDs.
- Mistake tracking: compression rate, early breaths, slow breath checks, hands-on-chest during AED analysis, and shock errors are counted.
- End screen: the 16x16 LED board shows a fault chart with one row per category, and LEDs show which categories had faults.

## Controls

| Input | Function |
|---|---|
| `CLOCK_50` | 50 MHz system clock |
| `KEY[3]` | Check breathing |
| `KEY[2]` | Compression (one press = one compression) |
| `KEY[1]` | Breath (one press = one breath) |
| `KEY[0]` | Shock |
| `SW[9]` | Reset (returns to Ready) |

| Output | Function |
|---|---|
| `HEX5–HEX3` | Status code (`rDy`, `Chc`, `CPr`, `Br`, `AnA`, `ShC`, `NSh`, `End`) |
| `HEX2–HEX0` | Current compression rate in BPM, or total fault count on the End screen |
| `LEDR[7]` | Flashing metronome |
| `LEDR[8]` | Too-slow indicator |
| `LEDR[9]` | Too-fast indicator |
| `LEDR[5:0]` | End screen Incons, one LED per fault category with at least one fault |
| 16x16 LED board | Shock / no-shock icon during the scenario; fault chart at End |

## Scenario flow

1. **Ready:** waits for the user to start.
2. **Check:** the user confirms the patient is not breathing. Taking more than 10 seconds here is a fault.
3. **CPR:** compressions are counted and their rate is checked against the 100–120 per minute target. A breath given before 30 compressions is a fault.
4. **Breaths:** the user gives two breaths, then the system returns to CPR or moves to an AED analysis.
5. **AED:** the AED analyzes for about 10 seconds. Compressions during this window are a fault. The shock decision comes from a 4-bit LFSR, which advises a shock about 27% (4/15) of the time.
6. **End:** after the pulse returns, the total fault count and per-category fault chart are shown until reset.

Fault categories on the End screen:

- Compressions too slow
- Compressions too fast
- Inadequate breaths (given before 30 compressions)
- Breath check longer than 10 seconds
- CPR during AED analysis (hands-off error)
- Shock error (shock pressed when not advised, or not delivered within 10 seconds)

## Design

- **Clock:** the design runs on the 50 MHz clock so timing values are simple cycle counts (for example, 10 seconds = 500,000,000 cycles). The LED board driver uses a divided clock of about 97.7 kHz.
- **Structure:** all outputs are driven only by the top-level module and the display modules. Sub-level modules send short codes upward, which avoids multiple drivers on the same output.
- **Parameters:** timing windows (`WINDOW`, `ANALYZE`, `NOSHOCK`, `SHOCKLATE`, `CHECKTIME`) and `AEDCYCLES` (CPR cycles between analyses, default 2) are parameters, so the scenario can be made more realistic (for example, 6 cycles to match the 2-minute AED interval) without other changes.

### Modules

| File | Role |
|---|---|
| `DE1_SoC.sv` | Top level: state machine, input routing, output selection |
| `compressionAndCount.sv` | Compression counter and rate measurement |
| `bpmCount.sv` | Rate calculation over the timing window |
| `analyize.sv` | AED analysis timing and shock result |
| `LSFR.sv` | 4-bit LFSR producing the shock decision |
| `counter.sv` | Parameterized up-counter, reused across the design |
| `timer.sv` | 29-bit timer for long intervals |
| `userIn.sv` | Debounces buttons and switches into one-cycle pulses |
| `seg7.sv`, `masterHEX.sv` | Seven-segment decoding and HEX display control |
| `MasterLED.sv` | LED and 16x16 board output |
| `testbench` | Runs the full scenario with shortened timers and deliberate faults |

## Limitations

- Button presses do not measure compression depth, recoil, or hand placement.
- The scenario is fixed and short, so a returning user can memorize the sequence.
- The 7-segment displays show abbreviations that new users need to learn.


## Author

Aaron Su, University of Washington, B.S. Electrical & Computer Engineering
