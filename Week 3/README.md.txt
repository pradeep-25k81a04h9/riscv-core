# Week 3 – RISC-V RV32I Processor Integration and Verification

## Objective
To integrate the previously developed RV32I processor modules, execute assembly programs, and verify processor functionality using RARS and Verilog simulation.

## Work Completed
- Integrated the register file, ALU, immediate generator, decoder and ALU control.
- Implemented the program counter, instruction memory and data memory.
- Integrated the modules into a single-cycle RISC-V processor.
- Developed assembly programs using RARS.
- Generated hexadecimal machine code files.
- Developed unit and integrated processor testbenches.
- Verified processor functionality using EDA Playground and Icarus Verilog.
- Analyzed simulation waveforms using EPWave.
- Corrected the initialization of the x0 register.
- Performed regression testing.

## Verification Results

| Program | Expected Result | Status |
|---|---|---|
| Sum | 55 | PASS |
| Fibonacci | 55 and 89 | PASS |
| Array Copy | 10, 20, 30, 40, 50 | PASS |
| JAL and JALR | Correct jump and return operations | PASS |

## Tools Used
- RARS
- EDA Playground
- Icarus Verilog
- EPWave
- Verilog HDL

## What I Learned
- RISC-V processor architecture and datapath integration.
- Instruction execution and program counter operations.
- Register and memory operations.
- Branch and jump instruction execution.
- Assembly-to-machine-code conversion.
- Testbench development and waveform analysis.
- Hardware debugging and regression testing.

## Conclusion
The integrated RISC-V processor successfully executed all four tested assembly programs. The Verilog simulation results matched the RARS results, confirming the functionality of the tested processor operations.