.text
.globl task2
# Print rows of stars, separated by one space; no trailing spaces.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.
# rows in $a0

task2:
    # Add your code here.
    #Save return address to the top of the stack
    addiu $sp, $sp, -4
    sw $ra, 0($sp) 
    addiu $t0, $zero, 0 #initialise i 
    addiu $t2, $a0, 0 #copy row to t2

outerloop:
    slt $t3, $t0, $t2 #t0 = 1 if i < row
    beq $t3, $zero, endloop #if not(i < row)
    addiu $t1, $zero, 0 #reset j 

innerloop:
    # (j <= i) == not(i < j)
    slt $t3, $t0, $t1  #t1 = 1 if i < j
    bne $t3, $zero, newline #if not(i < j), end innerloop
    nop

    #j==0 print star
    beq $t1, $zero, star
    nop
    j space #j!=0 print space
    nop

star:
    addiu $a0, $zero, 42 #42 is the ASCII for '*'
    jal printChar
    nop
    addiu $t1, $t1, 1 #j++
    j innerloop
    nop

space: 
    addiu $a0, $zero, 32 #32 is the ASCII for ' '
    jal printChar
    nop
    j star_after_space
    nop

star_after_space:
    addiu $a0, $zero, 42
    jal printChar
    nop
    addiu $t1, $t1, 1 #j++
    j innerloop
    nop

newline:
    addiu $a0, $zero, 10
    jal printChar
    nop
    addiu $t0, $t0, 1 #i++
    j outerloop
    nop

endloop:
    lw $ra, 0($sp) #restore return address
    addiu $sp, $sp, 4
    jr $ra
    nop
