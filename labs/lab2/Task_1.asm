.data
    prompt: .asciiz "Enter an integer: "
    result_msg: .asciiz "The average is: "
    newline: .asciiz "\n"

.text
main:
    li $v0, 4
    la $a0, prompt
    syscall
    
    li $v0, 5
    syscall
    move $t0, $v0
    
    li $v0, 4
    la $a0, prompt
    syscall
    
    li $v0, 5
    syscall
    move $t1, $v0
    
    li $v0, 4
    la $a0, prompt
    syscall
    
    li $v0, 5
    syscall
    move $t2, $v0
    
    li $v0, 4
    la $a0, prompt
    syscall
    
    li $v0, 5
    syscall
    move $t3, $v0
    
    add $t4, $t0, $t1
    add $t4, $t4, $t2
    add $t4, $t4, $t3
    
    li $t5, 4
    div $t4, $t5
    mflo $t6
    
    li $v0, 4
    la $a0, result_msg
    syscall
    
    li $v0, 1
    move $a0, $t6
    syscall
    
    li $v0, 4
    la $a0, newline
    syscall
    
    li $v0, 10
    syscall