.data
siri: .word 1, 2, 3, 4, 5, 6, 7, 8, 9, 10
size: .word 10
kaioken: .word 9  
yes: .asciiz "I can see the element here\n"
nawr: .asciiz "Sorry boss, wrong element\n"
.text
main:
    la $a0, siri          
    lw $a1, size          
    lw $a2, kaioken
    jal linear_search
    beq $v0, 1, found
    li $v0, 4
    la $a0, nawr
    syscall
    j exit
found:
    li $v0, 4
    la $a0, yes
    syscall
exit:
    li $v0, 10
    syscall
linear_search:
    li $t0, 0  
loop:
    beq $t0, $a1, not_found
    sll $t1, $t0, 2         
    add $t1, $t1, $a0       
    lw $t2, 0($t1)          
    beq $t2, $a2, element_found  
    addi $t0, $t0, 1   
    j loop
not_found:
    li $v0, 0
    jr $ra
element_found:
    li $v0, 1
    jr $ra
