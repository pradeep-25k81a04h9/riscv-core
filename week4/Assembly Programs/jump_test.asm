.text
.globl main

main:
    addi x5, x0, 10
    jal x1, function
    addi x6, x0, 20
    jal x0, done

function:
    addi x7, x0, 30
    jalr x0, 0(x1)

done:
    jal x0, done