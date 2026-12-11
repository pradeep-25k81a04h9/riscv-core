# Synthesis report
Status: pending execution.
From week4, copy HEX Files/sum.hex to sum.hex, then run:
```sh
yosys -s synth.ys -l synthesis.log
```
Record Yosys version, hierarchy, cell types and total count. The current top exposes only clock and reset, so synthesis may optimize away the processor. Do not interpret a zero cell count as processor area; expose architectural state through a synthesis wrapper before reporting a meaningful estimate.
