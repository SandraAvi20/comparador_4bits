## How it works

This project implements a 4-bit unsigned magnitude comparator written in **Verilog**, taking two 4-bit inputs `A` (`[3:0]`) and `B` (`[3:0]`) and evaluating them combinatorially from MSB (`[3]`) to LSB (`[0]`).

It compares the binary values (0 to 15) and asserts the corresponding output flag:
- Greater than (`A > B`)
- Equal (`A = B`)
- Less than (`A < B`)

## How to test

1. Compile the Verilog design module along with a testbench and run a logic simulation (checking all `16 × 16 = 256` input combinations or key corner cases).
2. Verify that `A > B`, `A == B`, and `A < B` match the expected comparison results without unknown (`X`) or high-impedance (`Z`) states on valid inputs.
3. If synthesizing for a FPGA or chip flow, map the ports to I/O pins/constraints and test with stimulus patterns or switches/LEDs.

## External hardware

- None required for pure Verilog RTL simulation.
- For hardware/board verification: 8 digital input lines (`A[3:0]`, `B[3:0]`) and 3 output lines/LEDs for `A > B`, `A = B`, and `A < B`.
