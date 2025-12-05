# Traffic Light Controller in Verilog

Simple 2-way traffic light controller written in Verilog with a testbench.

## Files

- `tlc.v`      – Traffic light controller (FSM-based)
- `tlc_tb.v`   – Testbench for simulation

## How to run (Icarus Verilog)

```bash
iverilog -o tlc_sim tlc_tb.v tlc.v
vvp tlc_sim
gtkwave dump.vcd
