.data
    prompt:     .asciiz "Enter a number (1 or 2): "
    msg1:       .asciiz "\nCase One Selected"
    msg2:       .asciiz "\nCase Two Selected"
    msg_def:    .asciiz "\nDefault Case "

.text

main:
    li $v0, 4           
    la $a0, prompt
    syscall

    li $v0, 5           
    syscall
    move $t0, $v0     

    
    li $t1, 1
    beq $t0, $t1, case_1
    
    li $t1, 2
    beq $t0, $t1, case_2
    
    j default_case

case_1:
    li $v0, 4
    la $a0, msg1
    syscall
    j end_switch  

case_2:
    li $v0, 4
    la $a0, msg2
    syscall
    j end_switch        
default_case:
    li $v0, 4
    la $a0, msg_def
    syscall

end_switch:
    li $v0, 10
    syscall