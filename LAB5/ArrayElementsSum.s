.data
A: .word 1, 2, 3, 4, 5
msg1: .asciiz "The sum of the numbers in the array is: "

.text
main:

li $v0,4
la $a0,msg1
syscall

li $t2,5    # Loop counter, i = 5
li $t3,1    # Loop Decrement by 1
la $s1,A
li $t1,0    # Sum

loop:
lw $t0,0($s1)
add $t1,$t1,$t0
addi $s1,$s1,4
sub $t2,$t2,$t3
beq $t2,$0,endd
j loop

endd:
li $v0,1
move $a0,$t1
syscall

li $v0,10
syscall
.end main
