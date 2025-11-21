.data
str:.asciiz "Siril"
msg1: .asciiz "String Length = "
.text
.globl main

main:
li $v0,4
la $a0,msg1
syscall
la $a0, str         
jal strlen 
move $s0, $v0           
li $v0, 1
move $a0, $s0
syscall
li $v0, 10
syscall

strlen:
move $t0, $a0        
li $v0, 0

strlen_loop:
lb $t1, 0($t0)       
beq $t1, $zero, strlen_done  # if byte == 0 (null), done
addi $v0, $v0, 1    # increment length counter
addi $t0, $t0, 1    # move to next byte
j strlen_loop

strlen_done:
jr $ra              # return to caller
