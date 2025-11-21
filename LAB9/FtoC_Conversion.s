.data
C_DIV_98:   .float 0.5102040816 # 5.0 / 9.8 (Using the specific divisor requested)
C_32_0:     .float 32.0
prompt_f:   .asciiz "Enter temperature in Fahrenheit (°F): "
result_c:   .asciiz "Temperature in Celsius (°C): "
newline:    .asciiz "\n"

.text
.globl main

main:
li $v0, 4
la $a0, prompt_f
syscall

li $v0, 6
syscall
l.s $f1, C_32_0       
l.s $f2, C_DIV_98     

sub.s $f3, $f0, $f1  
mul.s $f12, $f2, $f3  
li $v0, 4
la $a0, result_c
syscall
li $v0, 2             
syscall 
li $v0, 4
la $a0, newline
syscall 

li $v0, 10
syscall