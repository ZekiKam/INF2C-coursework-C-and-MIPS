.text
.globl task3
# Print a hollow diamond of height 2 * rows - 1; no trailing spaces. Nonpositive rows print nothing.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.

task3:
    # Add your code here.
    #Save return address to the top of the stack
    addiu $sp, $sp, -4
    sw $ra 0($sp)

    add $t0, $a0, $zero #t0 = rows
    addiu $t1, $zero, 1 #initialise i

loop:
    sll $t3, $t0, 1 #t3 = rows * 2
    slt $t2, $t1, $t3 #t2 = 1 if (i < rows*2)
    beq $t2, $zero, endloop #endloop if t2=0
    nop

    # if (i <= rows) # not(rows < i)
    slt $t2, $t0, $t1  #t2 = 1 if (rows < i)
    bne $t2, $zero, else_part #if t2 = 1, execute else_part
    nop

#if t2 = 0 (i <= rows): execute if_part
if_part:
    addu $t4, $t1, $zero # j = i
    j calculate_left_spaces
    nop

else_part:
    # j = t4
    subu $t4, $t3, $t1 #j = 2 * rows - i
    # t3 = 2 * rows

calculate_left_spaces: #left spaces = 2 * (rows - j)
    subu $t3, $t0, $t4 #t3 = rows - j
    sll $t3, $t3, 1 #t3 = left_spaces
    addiu $t5, $zero, 0 # reset the for loop counter k = 0 before printing left spaces

inner_loop1:
    slt $t2, $t5, $t3 #if (k < left_spaces): t2 = 1
    beq $t2, $zero, print_star #print star if loop breaks
    nop

    #keep printing spaces until loop breaks
    addu $a0, $zero, 32
    jal printChar
    nop

    addiu $t5, $t5, 1 # k++
    j inner_loop1 #continue looping
    nop

print_star:
    #if j == 1, go straight to printLn after printing a star
    addiu $a0, $zero, 42 #print star
    jal printChar
    nop
    addiu $t2, $zero, 1 # temp placeholder for 1
    beq $t4, $t2, end_current_line # if j == 1, end this current outerloop
    nop

    # Calculate t6 = gaps = 4 * j - 5
    sll $t6, $t4, 2 
    addiu $t6, $t6, -5 
    addiu $t5, $zero, 0 # reset the for loop counter k = 0 before printing gap spaces

inner_loop2:
    slt $t2, $t5, $t6 # if k < gaps: t2 = 1
    beq $t2, $zero, print_second_star
    nop

    # Keep printing spaces until loop breaks
    addiu $a0, $zero, 32
    jal printChar
    nop

    addiu $t5, $t5, 1 # k++
    j inner_loop2
    nop

print_second_star:
    addiu $a0, $zero, 42
    jal printChar
    nop

end_current_line: #end current outer loop (increment i)
    jal printLn #new line
    addiu $t1, $t1, 1 # i++ 
    j loop
    nop

endloop:
    #restore return address
    lw $ra, 0($sp) 
    addiu $sp, $sp, 4
    jr $ra
    nop

