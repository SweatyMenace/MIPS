.data
x: .word 10
y: .word 5
sum_msg: .asciiz "Sum: "
diff_msg: .asciiz "Difference: "
prod_msg: .asciiz "Product: "
quot_msg: .asciiz "Quotient: "
newline: .asciiz "\n"
.text
main:
    lw $a0, x
    lw $a1, y
    jal sum
    move $t0, $v0  # Save result
    la $a0, sum_msg
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    lw $a0, x
    lw $a1, y
    jal difference
    move $t0, $v0
    la $a0, diff_msg
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    lw $a0, x
    lw $a1, y
    jal product
    move $t0, $v0
    la $a0, prod_msg
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall
    lw $a0, x
    lw $a1, y
    jal quotient
    move $t0, $v0
    la $a0, quot_msg
    li $v0, 4
    syscall
    move $a0, $t0
    li $v0, 1
    syscall
    la $a0, newline
    li $v0, 4
    syscall

    # Exit
    li $v0, 10
    syscall
sum:
    add $v0, $a0, $a1
    jr $ra
difference:
    sub $v0, $a0, $a1
    jr $ra
product:
    mul $v0, $a0, $a1
    jr $ra
quotient:
    div $a0, $a1
    mflo $v0
    jr $ra
