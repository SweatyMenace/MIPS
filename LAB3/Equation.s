.data
msg_a: .asciiz "Enter value for a: "
msg_b: .asciiz "Enter value for b: "
msg_c: .asciiz "Enter value for c: "
msg_d: .asciiz "Enter value for d: "
msg_e: .asciiz "Enter value for e: "
a: .asciiz "The result is: "

.text
.globl main

main:
    li $v0, 4
    la $a0, msg_a
    syscall
    li $v0, 5
    syscall
    move $t0, $v0       

    li $v0, 4
    la $a0, msg_b
    syscall
    li $v0, 5
    syscall
    move $t1, $v0       

    li $v0, 4
    la $a0, msg_c
    syscall
    li $v0, 5
    syscall
    move $t2, $v0      
    
    li $v0, 4
    la $a0, msg_d
    syscall
    li $v0, 5
    syscall
    move $t3, $v0       

    li $v0, 4
    syscall
    li $v0, 5
    syscall
    move $t4, $v0       

mult $t0,$t1
mflo $t5

div $t5,$t2
mflo $t6

div $t6,$t3
mfhi $t7

add $t8,$t7,$t4

li $v0,4
lw $a0,a
syscall

li $v0, 1
move $a0, $t8      
syscall

li $v0,10
syscall
.end main

#a  = a * b / c % d + e;