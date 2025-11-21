.data
array: .word 2, 5, 8, 12, 16, 23, 38, 56, 72, 91
target: .word 16              # Hardcoded target value
array_size: .word 10

msg_found: .asciiz "\nTarget found at index: "
msg_not_found: .asciiz "\nTarget not found (returns -1).\n"
msg_setup: .asciiz "Starting Recursive Binary Search...\n"

.text
.globl main

main:
li $v0, 4
la $a0, msg_setup
syscall

la $a0, array
addi $a1, $zero, 0
lw $t0, array_size
sub $a2, $t0, 1

lw $a3, target      
jal r_binary_search

addi $t0, $zero, -1
beq $v0, $t0, print_not_found

la $a0, msg_found
li $v0, 4
syscall

move $a0, $v0
li $v0, 1
syscall

j exit

print_not_found:
la $a0, msg_not_found
li $v0, 4
syscall

exit:
li $v0, 10
syscall

r_binary_search:
addi $sp, $sp, -4
sw $ra, 0($sp)

slt $t0, $a2, $a1
bne $t0, $zero, not_found

add $t1, $a1, $a2
sra $t2, $t1, 1

sll $t3, $t2, 2
add $t4, $a0, $t3
lw $t5, 0($t4)

beq $t5, $a3, found

slt $t6, $a3, $t5
bne $t6, $zero, search_left

addi $a1, $t2, 1
j recurse_call
    
search_left:
addi $a2, $t2, -1
    
recurse_call:
jal r_binary_search

j done

found:
move $v0, $t2
j done

not_found:
addi $v0, $zero, -1
    
done:
lw $ra, 0($sp)
addi $sp, $sp, 4
jr $ra