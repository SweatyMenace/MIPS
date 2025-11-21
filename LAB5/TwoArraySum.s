.data
A: .word 1, 2, 3, 4, 5
B: .word 1, 2, 3, 4, 5
C: .space 20
msg1: .asciiz "The summed array is: "
newline: .asciiz "\n"

.text
main:
    li $v0, 4
    la $a0, msg1
    syscall

    la $s0, A      
    la $s1, B      
    la $s2, C      
    li $t3, 5      # Loop counter, i = 5

loop:
    lw $t0, 0($s0) 
    lw $t1, 0($s1) 

    add $t2, $t0, $t1  
    sw $t2, 0($s2)     

    addi $s0, $s0, 4   
    addi $s1, $s1, 4   
    addi $s2, $s2, 4   

    addi $t3, $t3, -1  
    bne $t3, $zero, loop 

    la $s2, C           
    li $t3, 5           

print_loop:
    lw $a0, 0($s2)      
    li $v0, 1           
    syscall

    li $v0, 4           
    la $a0, newline     
    syscall

    addi $s2, $s2, 4    
    addi $t3, $t3, -1   
    bne $t3, $zero, print_loop 

    li $v0, 10
    syscall