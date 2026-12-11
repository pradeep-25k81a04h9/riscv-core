
.text
.globl main

main:
    addi x5, x0, 1      # Counter = 1
    addi x6, x0, 10     # Limit = 10
    addi x7, x0, 0      # Sum = 0

loop:
    add x7, x7, x5      # Sum = Sum + Counter
    addi x5, x5, 1      # Counter = Counter + 1
    bge x6, x5, loop    # Repeat while Counter <= 10

done:
    jal x0, done        # Stop in an infinite loop
