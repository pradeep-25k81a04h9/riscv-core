# Week 2 – RV32I Instruction Decoder and Control Unit

## Objective

To design and verify an RV32I instruction decoder and control unit using Verilog HDL.

## Tools Used

- EDA Playground
- Icarus Verilog 12.0
- EPWave
- Verilog HDL

## Tasks Completed

- Designed a 32-bit instruction decoder.
- Extracted opcode, funct3 and funct7 fields.
- Generated register, ALU source, memory, branch and jump control signals.
- Designed an ALU control module.
- Created self-checking testbenches.
- Tested all six RV32I instruction formats.
- Generated simulation waveforms.

## Instruction Field Extraction

| Field | Bit Position |
|---|---|
| Opcode | [6:0] |
| funct3 | [14:12] |
| funct7 | [31:25] |

## Control Signal Table

| Instruction | Opcode | RegWrite | ALUSrc | MemRead | MemWrite | Branch | Jump |
|---|---|---|---|---|---|---|---|
| R-type | 0110011 | 1 | 0 | 0 | 0 | 0 | 0 |
| I-type Arithmetic | 0010011 | 1 | 1 | 0 | 0 | 0 | 0 |
| Load | 0000011 | 1 | 1 | 1 | 0 | 0 | 0 |
| Store | 0100011 | 0 | 1 | 0 | 1 | 0 | 0 |
| Branch | 1100011 | 0 | 0 | 0 | 0 | 1 | 0 |
| LUI | 0110111 | 1 | 1 | 0 | 0 | 0 | 0 |
| AUIPC | 0010111 | 1 | 1 | 0 | 0 | 0 | 0 |
| JAL | 1101111 | 1 | 0 | 0 | 0 | 0 | 1 |
| JALR | 1100111 | 1 | 1 | 0 | 0 | 0 | 1 |

## ALU Control Table

| Operation | ALUControl |
|---|---|
| ADD | 0000 |
| SUB | 0001 |
| AND | 0010 |
| OR | 0011 |
| XOR | 0100 |
| SLL | 0101 |
| SRL | 0110 |
| SRA | 0111 |
| SLT | 1000 |
| SLTU | 1001 |

## Simulation Results

| Module | Total Tests | Passed | Failed |
|---|---|---|---|
| Instruction Decoder | 11 | 11 | 0 |
| ALU Control | 30 | 30 | 0 |
| Total | 41 | 41 | 0 |

All 41 standalone simulation tests passed successfully.

## Files Included

- decoder.v
- decoder_tb.v
- alu_control.v
- alu_control_tb.v
- README.md
- Simulation and waveform screenshots

## Learning Outcomes

- Understood RV32I instruction formats.
- Learned how to extract opcode, funct3 and funct7 fields.
- Understood how processor control signals are generated.
- Learned how to implement combinational control logic using Verilog.
- Gained experience in self-checking testbenches and waveform analysis.

## Limitations

The modules have been tested independently. Compatibility with the Week 1 ALU and full processor integration remain to be verified. Complete illegal-instruction detection is outside the current implementation.

## Conclusion

The RV32I instruction decoder and ALU control modules were successfully designed and verified using Verilog HDL and Icarus Verilog. All 41 standalone test cases passed, demonstrating correct control-signal generation for the tested instructions.