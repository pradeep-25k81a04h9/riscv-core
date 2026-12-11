# Instruction coverage plan
Candidate implemented instructions from RTL inspection (not individually certified):
- R: ADD SUB AND OR XOR SLL SRL SRA SLT SLTU
- I: ADDI ANDI ORI XORI SLLI SRLI SRAI SLTI SLTIU
- Memory: LW SW
- Branch: BEQ BNE BLT BGE BLTU BGEU
- Jump: JAL JALR
- Upper immediate: LUI AUIPC

Unsupported or not implemented as architectural operations: LB LH LBU LHU SB SH FENCE ECALL EBREAK. No architectural trap handling; no claim of full RV32I compliance. Extensions such as M and CSR instructions are outside scope.

For each candidate instruction, compare destination register or memory and next PC against RARS. Test signed/unsigned edge cases, taken and untaken branches, shift amounts 0 and 31, x0 writes, negative immediates and JALR bit-zero clearing. Individual test results pending.
