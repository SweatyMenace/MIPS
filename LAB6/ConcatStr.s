.data
str1:.asciiz "Siril"
str2:.asciiz "Dudha"
result_msg:.asciiz "Concatenated string: "
newline:.asciiz "\n"
result:.space 200

.text
.globl main
main:
la $t0,str1
la $t1,result
copy_str1:
lb $t2,($t0)
beqz $t2,copy_str2_setup
sb $t2,($t1)
addi $t0,$t0,1
addi $t1,$t1,1
j copy_str1
copy_str2_setup:
la $t0,str2
copy_str2:
lb $t2,($t0)
sb $t2,($t1)
beqz $t2,done_concat
addi $t0,$t0,1
addi $t1,$t1,1
j copy_str2
done_concat:
li $v0,4
la $a0,result_msg
syscall
li $v0,4
la $a0,result
syscall
li $v0,4
la $a0,newline
syscall
li $v0,10
syscall