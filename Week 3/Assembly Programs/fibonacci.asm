
.text
.globl main

main:
    addi x5, x0, 0      # First number
    addi x6, x0, 1      # Second number
    addi x7, x0, 10     # Number of iterations
    addi x8, x0, 0      # Counter

loop:
    add x9, x5, x6      # Next Fibonacci number
    addi x5, x6, 0      # Update first number
    addi x6, x9, 0      # Update second number
    addi x8, x8, 1      # Increment counter
    blt x8, x7, loop    # Repeat 10 times

done:
    jal x0, done        # Infinite loop
