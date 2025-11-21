.data
msg1: .asciiz "Enter number to see the addition of digits: "
msg2: .asciiz "Here is the result: "
sum: .word 0
.text
main:

li $v0,4
la $a0,msg1
syscall

li $v0,5
syscall
move $t0,$v0

li $t1,10

rerun:
bne $t0,$0,parth
j outt

parth:

lw $t4,sum
div $t0,$t1
mfhi $t2
add $t3,$t2,$0
add $t4,$t4,$t3
sw $t4,sum
mflo $t6
move $t0,$t6
bne $t0,$0,rerun

outt:
li $v0,4
la $a0,msg2
syscall

li $v0,1
lw $a0,sum
syscall

li $v0,10
syscall
.end main

#sum = 0;
#while (N != 0)
#{
#      remainder = N % 10;
#      sum       = sum + remainder;
#      N         = N / 10;
#}