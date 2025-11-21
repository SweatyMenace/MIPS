.data
msg1: .asciiz "base: "
msg2: .asciiz "Exponent: "
msg3: .asciiz "Final Result: "

.text
.globl main

power:
    addi $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a1, 4($sp)
    beq $a1, 1, base_case
    addi $a1, $a1, -1
    jal power
    lw $a1, 4($sp)
    mul $v0, $a0, $v0
    j end_power
base_case:
    move $v0, $a0
end_power:
    lw $ra, 0($sp)
    addi $sp, $sp, 8
    jr $ra

main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $t0, $v0

    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 5
    syscall
    move $t1, $v0

    move $a0, $t0
    move $a1, $t1
    jal power
    move $t2, $v0

    li $v0, 4
    la $a0, msg3
    syscall

    li $v0, 1
    move $a0, $t2
    syscall

    li $v0, 10
    syscall
