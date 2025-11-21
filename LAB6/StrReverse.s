.data
original: .asciiz "bas karde betee"  
reversed: .space 16              # Space for the reversed string (same length + null terminator)

.text
main:
la $t0, original      
la $t1, reversed      
li $t2, 0             

len_loop:
lb $t3, 0($t0)        
beq $t3, $zero, end_len  
addi $t0, $t0, 1      
addi $t2, $t2, 1      
j len_loop

end_len:
la $t0, original
add $t1, $t1, $t2     
sb $zero, 0($t1)      
addi $t1, $t1, -1     

reverse_loop:
beq $t2, $zero, end_reverse  
lb $t3, 0($t0)        
sb $t3, 0($t1)        
addi $t0, $t0, 1      
addi $t1, $t1, -1     
addi $t2, $t2, -1     
j reverse_loop

end_reverse:
la $a0, reversed      
li $v0, 4             
syscall
li $v0, 10  
syscall
