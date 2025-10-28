.data
name_msg:    .asciiz "Name: Omar Mounir Mohamed Arafa\n"
id_msg:      .asciiz "ID: 20812022100358\n"
course_msg:  .asciiz "Course: CSE321-Computer-Organization\n"

.text

main:
    
    li $v0, 4              
    la $a0, name_msg      
    syscall                     
    
    
    li $v0, 4           
    la $a0, id_msg         
    syscall                    
    
    
    li $v0, 4              
    la $a0, course_msg     
    syscall                     
    
    li $v0, 10             
    syscall                     