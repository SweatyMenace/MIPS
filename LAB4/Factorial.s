.data
msg: .asciiz "enter a number to take out its factorial "
result: .asciiz "the factorial of the number entered is "

.text
main:

li $t1,1 # for start multipli

li $v0,4
la $a0,msg
syscall

li $v0,5
syscall
move $t0,$v0   #number from user loaded on $t0

blt $t0,1,endd


mult $t0,$t1
loop:
mflo $t2

sub $t0,$t0,$t1
beq $t0,0,endd
mult $t0,$t2
j loop

endd:
li $v0,1
move $a0,$t2
syscall

li $v0,10
syscall
.end main