.text
.globl task2
# Print rows of stars, separated by one space; no trailing spaces.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.
# rows in $a0
# To prevent the function called printChar to overwrite values
# Save i, j, rows into s-registers s0, s1, s2, respectively

task2:
    # Add your code here.
    # Save values in the stack
    addiu $sp, $sp, -16
    sw $ra, 12($sp) # return address
    sw $s0, 8($sp) # i
    sw $s1, 4($sp) # j
    sw $s2, 0($sp) # rows

    addiu $s0, $zero, 0 #initialise i 
    addiu $s2, $a0, 0 #copy row to t2

outerloop:
    slt $t3, $s0, $s2 #t3 = 1 if i < row
    beq $t3, $zero, endloop #if not(i < row), end outer loop
    nop 
    addiu $s1, $zero, 0 

innerloop:
    # (j <= i) == not(i < j)
    slt $t3, $s0, $s1  #t1 = 1 if i < j
    bne $t3, $zero, newline #if not(i < j), end innerloop
    nop

    #j==0 print star
    beq $s1, $zero, star
    nop
    j space #j!=0 print space
    nop

space: 
    addiu $a0, $zero, 32 #32 is the ASCII for ' '
    jal printChar
    nop

star:
    addiu $a0, $zero, 42 #42 is the ASCII for '*'
    jal printChar
    nop
    addiu $s1, $s1, 1 #j++
    j innerloop
    nop

newline:
    addiu $a0, $zero, 10
    jal printChar
    nop
    addiu $s0, $s0, 1 #i++
    j outerloop
    nop

endloop:
    # Restore values
    lw $ra, 12($sp) # return address
    lw $s0, 8($sp) # i
    lw $s1, 4($sp) # j
    lw $s2, 0($sp) # rows
    addiu $sp, $sp, 16
    jr $ra
    nop
