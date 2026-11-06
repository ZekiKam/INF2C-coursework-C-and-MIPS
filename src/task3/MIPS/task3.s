.text
.globl task3
# Print a hollow diamond of height 2 * rows - 1; no trailing spaces. Nonpositive rows print nothing.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.
# To prevent function calls printChar and printLn to overwrite important values:
# Store $s0 = rows, $s1 = i, $s2 = j, $s3 = left_spaces, $s4 = k, $s5 = gaps

task3:
    # Add your code here.
    # Store values in the stack
    addiu $sp, $sp, -28
    sw $ra, 24($sp) # return address
    sw $s0, 20($sp) # rows
    sw $s1, 16($sp) # i
    sw $s2, 12($sp) # j
    sw $s3, 8($sp) # left_spaces
    sw $s4, 4($sp) # k
    sw $s5, 0($sp) # gaps

    addu $s0, $a0, $zero #s0 = rows
    addiu $s1, $zero, 1 #initialise i

loop:
    sll $t3, $s0, 1 #t3 = rows * 2
    slt $t2, $s1, $t3 #t2 = 1 if (i < rows*2)
    beq $t2, $zero, endloop #endloop if t2=0
    nop

    # if (i <= rows) # not(rows < i)
    slt $t2, $s0, $s1  #t2 = 1 if (rows < i)
    bne $t2, $zero, else_part #if t2 = 1, execute else_part
    nop

#if t2 = 0 (i <= rows): execute if_part
if_part:
    addu $s2, $s1, $zero # j = i
    j calculate_left_spaces
    nop

else_part:
    # j = s2
    subu $s2, $t3, $s1 #j = 2 * rows - i
    # t3 = 2 * rows

calculate_left_spaces: #left spaces = 2 * (rows - j)
    subu $s3, $s0, $s2 #s3 = rows - j
    sll $s3, $s3, 1 #t3 = left_spaces
    addiu $s4, $zero, 0 # reset the for loop counter k = 0 before printing left spaces

inner_loop1:
    slt $t2, $s4, $s3 #if (k < left_spaces): t2 = 1
    beq $t2, $zero, print_star #print star if loop breaks
    nop

    #keep printing spaces until loop breaks
    addiu $a0, $zero, 32 
    jal printChar
    nop

    addiu $s4, $s4, 1 # k++
    j inner_loop1 #continue looping
    nop

print_star:
    #if j == 1, go straight to printLn after printing a star
    addiu $a0, $zero, 42 #print star
    jal printChar
    nop
    addiu $t2, $zero, 1 # temp placeholder for 1
    beq $s2, $t2, end_current_line # if j == 1, end this current outerloop
    nop

    # Calculate s5 = gaps = 4 * j - 5
    sll $s5, $s2, 2 
    addiu $s5, $s5, -5 
    addiu $s4, $zero, 0 # reset the for loop counter k = 0 before printing gap spaces

inner_loop2:
    slt $t2, $s4, $s5 # if k < gaps: t2 = 1
    beq $t2, $zero, print_second_star
    nop

    # Keep printing spaces until loop breaks
    addiu $a0, $zero, 32
    jal printChar
    nop

    addiu $s4, $s4, 1 # k++
    j inner_loop2
    nop

print_second_star:
    addiu $a0, $zero, 42
    jal printChar
    nop

end_current_line: #end current outer loop (increment i)
    jal printLn #new line
    nop
    addiu $s1, $s1, 1 # i++ 
    j loop
    nop

endloop:
    # Restore values
    lw $ra, 24($sp) # return address
    lw $s0, 20($sp) # rows
    lw $s1, 16($sp) # i
    lw $s2, 12($sp) # j
    lw $s3, 8($sp) # left_spaces
    lw $s4, 4($sp) # k
    lw $s5, 0($sp) # gaps
    addiu $sp, $sp, 28
    jr $ra
    nop

