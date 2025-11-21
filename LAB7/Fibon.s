.data
space:.asciiz" "
newline:.asciiz"\n"
.text
.globl main
main:
li$a0,0
jal fib
move$t1,$v0
li$v0,1
move$a0,$t1
syscall
li$v0,4
la$a0,space
syscall
li$a0,1
jal fib
move$t1,$v0
li$v0,1
move$a0,$t1
syscall
li$v0,4
la$a0,space
syscall
li$a0,2
jal fib
move$t1,$v0
li$v0,1
move$a0,$t1
syscall
li$v0,4
la$a0,space
syscall
li$a0,3
jal fib
move $t1,$v0
li $v0,1
move $a0,$t1
syscall
li $v0,4
la $a0,space
syscall
li $a0,4
jal fib
move $t1,$v0
li $v0,1
move $a0,$t1
syscall
li $v0,4
la $a0,space
syscall
li $a0,5
jal fib
move $t1,$v0
li $v0,1
move $a0,$t1
syscall
li $v0,4
la $a0,newline
syscall
li $v0,10
syscall
fib:
beq $a0,$zero,fib_zero
li $t0,1
beq $a0,$t0,fib_one
addi $sp,$sp,-12
sw $ra,8($sp)
sw $a0,4($sp)
addi $a0,$a0,-1
jal fib
sw$v0,0($sp)
lw$a0,4($sp)
addi$a0,$a0,-2
jal fib
lw$t0,0($sp)
add$v0,$v0,$t0
lw$ra,8($sp)
addi$sp,$sp,12
jr$ra
fib_zero:
li$v0,0
jr$ra
fib_one:
li$v0,1
jr$ra