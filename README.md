# SWYNEX Task 4: Document timing and results

Start with **REPORT.md**, the simulation report. All data is synthetic.

## Reproduce (Icarus Verilog 12.0)
    iverilog -g2012 -s tb_controller -s dump -o sim controller.v tb_controller.v dump.v
    vvp sim

This rewrites results.csv and waveform.vcd. timing_waveform.png shows the values in results.csv.

## Changes from Task 3
Same design and testbench. Adds the report, timing diagram, timing assumptions and a VCD dump file (dump.v).

## Assumptions and limitations
See REPORT.md. No physical timing signoff.
