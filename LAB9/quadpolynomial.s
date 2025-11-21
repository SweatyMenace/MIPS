.data
COEFF_A:    .float 2.0
COEFF_B:    .float 3.0
COEFF_C:    .float 4.0
prompt_x:   .asciiz "Enter variable X for Polynomial (ax^2 + bx + c): "
result_p:   .asciiz "Polynomial Result: "
newline:    .asciiz "\n"

.text
.globl main

main:
li $v0, 4
la $a0, prompt_x
syscall

li $v0, 6
syscall   
l.s $f1, COEFF_A      
l.s $f2, COEFF_B      
l.s $f3, COEFF_C      

mul.s $f4, $f0, $f0
mul.s $f5, $f1, $f4   
mul.s $f6, $f2, $f0   
add.s $f7, $f5, $f6   
add.s $f12, $f7, $f3  

li $v0, 4
la $a0, result_p
syscall
li $v0, 2
syscall  
li $v0, 10
syscall