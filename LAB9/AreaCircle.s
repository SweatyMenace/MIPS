.data
PI:         .float 3.1415926535897924
prompt_r:   .asciiz "Enter Radius (r) for Circle Area: " #Radius (r)
result_a:   .asciiz "Area of Circle: "
newline:    .asciiz "\n"

.text
.globl main

main:
li $v0, 4             
la $a0, prompt_r      
syscall

li $v0, 6             
syscall               
l.s $f1, PI        

mul.s $f2, $f0, $f0 
mul.s $f12, $f1, $f2  #(Area)

li $v0, 4
la $a0, result_a
syscall
li $v0, 2             
syscall               
li $v0, 10            
syscall