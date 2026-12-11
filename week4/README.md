# Week 4 – RV32I subset verification and synthesis
Reuses the Week 3 single-cycle processor with corrected RF and DMEM instance names.

## Datapath
```mermaid
flowchart TD
 PC[PC] --> IM[Instruction memory]
 IM --> DEC[Decoder]
 IM --> RF[Register file]
 IM --> IG[Immediate generator]
 DEC --> AC[ALU control]
 DEC --> BM[Branch and jump control]
 PC --> AM[ALU A mux]
 RF --> AM
 RF --> B[ALU B mux]
 IG --> B
 AM --> ALU
 B --> ALU
 AC --> ALU
 ALU --> DM[Data memory]
 RF --> DM
 ALU --> WB[Write-back mux]
 DM --> WB
 IG --> WB
 PC --> WB
 WB --> RF
 RF --> BM
 IG --> BM
 PC --> BM
 BM --> PC
```

## Verification
See [comparison report](Comparison%20Results/comparison.md) and [instruction coverage plan](Instruction%20Tests/coverage.md).
Four historical program tests matched selected reference state. Fresh regression and individual instruction coverage are pending.

## Run simulation
From week4 in a POSIX shell with Icarus Verilog installed:
```sh
cp "HEX Files/"*.hex .
iverilog -g2012 -s riscv_core_tb -o sim "RTL Design/"*.v "Testbenches/riscv_core_tb.v"
vvp sim
```
Repeat with each other testbench module as the top. Inspect VCD waveforms.

## Synthesis
See [synthesis report](Synthesis%20Report/README.md). Actual cell count pending.

## Demo
Pending recording. Show RARS, RTL simulation, instruction coverage and synthesis output. This is a subset implementation, not a fully compliant RV32I core.
