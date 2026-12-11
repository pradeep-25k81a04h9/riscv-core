
.text
.globl main

main:
    lui x5, 0x10010     # Source address
    addi x6, x5, 32     # Destination address

    # Initialize source array
    addi x7, x0, 10
    sw x7, 0(x5)

    addi x7, x0, 20
    sw x7, 4(x5)

    addi x7, x0, 30
    sw x7, 8(x5)

    addi x7, x0, 40
    sw x7, 12(x5)

    addi x7, x0, 50
    sw x7, 16(x5)

    addi x8, x0, 5      # Array size
    addi x9, x0, 0      # Counter

loop:
    lw x10, 0(x5)       # Read source
    sw x10, 0(x6)       # Write destination

    addi x5, x5, 4
    addi x6, x6, 4
    addi x9, x9, 1

    blt x9, x8, loop

done:
    jal x0, done
