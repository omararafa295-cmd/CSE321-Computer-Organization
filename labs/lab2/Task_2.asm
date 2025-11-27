.data
    prompt_n: .asciiz "Enter the number of integers: "
    prompt_int: .asciiz "Enter an integer: "
    result_msg: .asciiz "The average is: "
    newline: .asciiz "\n"

.text

main:
    li $v0, 4
    la $a0, prompt_n
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0
    
    move $t1, $zero
    move $t2, $zero
    
loop:
    beq $t2, $t0, calculate
    
    li $v0, 4
    la $a0, prompt_int
    syscall
    
    li $v0, 5
    syscall
    
    add $t1, $t1, $v0
    
    addi $t2, $t2, 1
    
    j loop
    
calculate:
    div $t1, $t0
    mflo $t3
    
    li $v0, 4
    la $a0, result_msg
    syscall
    
    li $v0, 1
    move $a0, $t3
    syscall
    
    li $v0, 4
    la $a0, newline
    syscall
    
    li $v0, 10
    syscall