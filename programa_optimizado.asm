.data
vector_x: .word 1, 2, 3, 4, 5, 6, 7, 8
vector_y: .space 32
const_a:  .word 3
const_b:  .word 5
tamano:   .word 8

.text
.globl main

main:
    la   $s0, vector_x      # base X
    la   $s1, vector_y      # base Y
    lw   $t0, const_a       # A
    lw   $t1, const_b       # B
    lw   $t2, tamano        # tamaño
    li   $t3, 0             # i = 0

loop:
    beq  $t3, $t2, fin

    sll  $t4, $t3, 2        # offset = i * 4
    addu $t5, $s0, $t4      # &X[i]
    lw   $t6, 0($t5)        # X[i]

    addu $t9, $s1, $t4      # &Y[i]   ← INSTRUCCIÓN REORDENADA (rellena stall)

    mul  $t7, $t6, $t0      # A * X[i]
    addu $t8, $t7, $t1      # A * X[i] + B
    sw   $t8, 0($t9)        # Y[i] = resultado

    addi $t3, $t3, 1        # i++
    j    loop

fin:
    li $v0, 10
    syscall