.data

msg1: .asciiz "Please enter a number to check if its odd or even : "
msg2: .asciiz "entered number is odd"
msg3: .asciiz "entered number is even"
.text
main:

li $v0,4
la $a0,msg1
syscall
li $v0,5          #printing string and taking input from the user and saving in $t0
syscall
move $t0,$v0

li $t1,2
div $t0,$t1  #putting remainder into $t3
mfhi $t3

beq $t3,$0,even

odd:
li $v0,4
la $a0,msg2
syscall        # printing the required string accd to the number entered
j endd

even:
li $v0,4
la $a0,msg3
syscall

endd:
li $v0,10
syscall
.end main

