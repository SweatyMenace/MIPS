.data
msg1: .asciiz "Enter a value for n: "
msg2: .asciiz "result Sum = "

.text
.globl main

RSum:
    addi $sp, $sp, -8
    sw $ra, 0($sp)
    sw $a0, 4($sp)
    beq $a0, 1, base_case
    addi $a0, $a0, -1
    jal RSum
    lw $a0, 4($sp)
    add $v0, $a0, $v0
    j end_RSum

base_case:
    li $v0, 1

end_RSum:
    lw $ra, 0($sp)
    addi $sp, $sp, 8
    jr $ra

main:
    li $v0, 4
    la $a0, msg1
    syscall

    li $v0, 5
    syscall
    move $a0, $v0

    jal RSum
    move $t0, $v0

    li $v0, 4
    la $a0, msg2
    syscall

    li $v0, 1
    move $a0, $t0
    syscall

    li $v0, 10
    syscall
