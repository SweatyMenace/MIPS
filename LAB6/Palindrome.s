.data
deshmukh: .asciiz "aamma" 
yes:      .asciiz "yes"
no:       .asciiz "no"

.text
.globl main
main:
la $t0, deshmukh   
la $t1, deshmukh   
find_null:
lb $t2, ($t1)  
beqz $t2, null_found
addi $t1, $t1, 1
j find_null

null_found:
addi $t1, $t1, -1  

check_loop:
bge $t0, $t1, is_palindrome 
lb $t2, ($t0)               
lb $t3, ($t1)               
        
bne $t2, $t3, not_palindrome 
        
addi $t0, $t0, 1            
addi $t1, $t1, -1           
j check_loop

is_palindrome:
li $v0, 4
la $a0, yes
syscall
j exit
        
not_palindrome:
li $v0, 4
la $a0, no
syscall
        
exit:
li $v0, 10
syscall
