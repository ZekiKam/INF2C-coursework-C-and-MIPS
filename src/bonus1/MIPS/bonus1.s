.data
stack: .space 4096 # A buffer for storing opening brackets
new_input: .space 4096 # A buffer for storing commentless input

.text
.globl bonus1
# Return 0 for valid syntax, 1 for a syntax error. 
# Arguments in $a0; result in $v0. Preserve $s0-$s7 and $sp.

#t0 
#t1 
#t2 
#t3 
#t4 
#t5 
#t6 
#t7 free
#t8 free
#t9 free

remove_comments:
    # Add your code here.
    # Store return address in memory
    addi $sp, $sp, -4
    sw $ra, 0($sp)

    # Initialise variables
    # a0 = input string pointer; a1 = output buffer pointer
    addi $t0, $zero, 0 # t0 = comment = 0
    addi $t1, $zero, 0 # t1 = output_index = 0
    addi $t2, $zero, 0 # t2 = i = 0

while_loop_comments:
    add $t3, $a0, $t2 # work out address of input[i] = input pointer + i
    lbu $t3, 0($t3) # t3 = input[i] 

    # while (input[i] != '\0')
    beq $t3, $zero, return_output_index # exit while loop and return output_index
    nop

    add $t4, $a0, $t2 # work out address of input[i+1] = input pointer + [i+1]
    addi $t4, $t4, 1
    lbu $t4, 0($t4) # t4 = input[i+1] 
    
    # -------- while loop body --------- 
    # if (comment == 0): branch to comment0
    beq $t0, $zero, comment0 
    nop
    # if (comment == 1): branch to comment1 
    addi $t5, $zero, 1 # t5 as temp holder for value 1
    beq $t0, $t5, comment1 
    nop
    # if (comment == 2): branch to comment2
    addi $t5, $zero, 2 # t5 as temp holder for value 2
    beq $t0, $t5, comment2 
    nop

# ------- comment0 stuff -------
comment0:
    # if ((input[i] == '/') && (input[i+1] == '/'))
    # Start of a line comment
    addi $t5, $zero, 47 # t5 = ascii of '/'
    # seq is a pseudo-instruction, make sure it works
    seq $t6, $t3, $t5 # if (input[i] == '/'): t6 = 1
    seq $t7, $t4, $t5 # if (input[i+1] == '/'): t7 = 1
    and $t8, $t6, $t7 # t8 = ((input[i] == '/') && (input[i+1] == '/')) 
    addi $t6, $zero, 1 # temp hold value 1 in t6
    beq $t8, $t6, branch1 # find this branch1 comment in C program (line 49)
    nop

    # else if ((input[i] == '/') && (input[i+1] == '*')) 
    # Start of a block comment
    seq $t6, $t3, $t5 # if (input[i] == '/'): t6 = 1
    addi $t5, $zero, 42 # t5 = ascii of '*'
    seq $t7, $t4, $t5 # if (input[i+1] == '*'): t7 = 1
    and $t8, $t6, $t7 # t8 = ((input[i] == '/') && (input[i+1] == '/')) 
    addi $t9, $zero, 1 # temp hold value 1 in t6
    beq $t8, $t9, branch2 # find branch2 comment in C program (line 56)
    nop

    # else
    # Not in a comment, so copy the char
    add $t6, $a1, $t1 # work out address of output[output_index] = output pointer + output_index
    sb $t3, 0($t6) # write output[output_index] = input[i] to output buffer
    addi $t2, $t2, 1 # i++
    addi $t1, $t1, 1 # output_index++
    j while_loop_comments
    nop
 
branch1:
    addi $t0, $zero, 1 # comment = 1
    addi $t2, $t2, 2 # i += 2
    j while_loop_comments
    nop

branch2:
    addi $t5, $zero, 32 # t5 = ascii of space
    add $t6, $a1, $t1 # address of output[output_index] = output pointer + output_index
    sb $t5, 0($t6) # write a space ' ' at output[output_index]
    addi $t1, $t1, 1 # output_index++
    addi $t0, $zero, 2 # comment = 2
    addi $t2, $t2, 2 # i += 2 
    j while_loop_comments
    nop


# ------- comment1 stuff -------
comment1:
    # Inside a line comment
    addi $t5, $zero, 10 # t5 = ascii of '\n'
    seq $t7, $t3, $t5 # if (input[i] == '\n'): t7 = 1
    addi $t8, $zero, 1 # t8 as temp holder for value 1
    beq $t7, $t8, branch3 # find branch3 comment in C program (line 73)
    nop
    addi $t2, $t2, 1 # i++
    j while_loop_comments
    nop

branch3:
    addi $t0, $zero, 0 # comment = 0
    add $t6, $a1, $t1 # work out address of output[output_index] = output pointer + output_index
    sb $t3, 0($t6) # write output[output_index] = input[i] to output buffer

    addi $t1, $t1, 1 # output_index++
    addi $t2, $t2, 1 # i++
    j while_loop_comments
    nop


# ------- comment2 stuff -------
comment2:
    addi $t5, $zero, 42 # t5 = ascii of '*'
    seq $t7, $t3, $t5 # if (input[i] == '*'): t7 = 1
    addi $t5, $zero, 47 # t5 = ascii of '/'
    seq $t8, $t4, $t5 # if (input[i+1] == '/'): t8 = 1
    and $t5, $t7, $t8 # if ((input[i] == '*') && (input[i+1] == '/')): t5 = 1
    addi $t7, $zero, 1 # t7 as temp holder for value 1
    beq $t5, $t7, branch4 # find branch4 comment in C program (line 84)
    nop
    # else
    addi $t2, $t2, 1 # i++
    j while_loop_comments
    nop

branch4:
    addi $t0, $zero, 0 # comment = 0
    addi $t2, $t2, 2 # i += 2
    j while_loop_comments
    nop

# --------------------

return_output_index:
    add $t6, $a1, $t1 # t6 = address of output[output_index]
    sb $zero, 0($t6) # output[output_index] = '\0' (NUL-terminate the result)
    add $v0, $zero, $t1
    lw $ra, 0($sp) #restore return address
    addi $sp, $sp, 4
    jr $ra
    nop

# --------------------------
# --------------------------
#t0 i
#t1 address of stack pointer
#t2 pointer
#t3 s[i]
#t4 free
#t5 free
#t6 free
#t7 free
#t8 free
#t9 free

check_brackets:
    addiu $t0, $zero, 0 # t0 = i = 0
    la $t1, stack # load address of stack pointer to t1
    addiu $t2, $zero, 0 # t2 = pointer = 0

    
while_loop_brackets: # while (s[i] != '\0')
    addu $t4, $a0, $t0 # work out address of s[i] = s pointer + i
    lbu $t3, 0($t4) # t3 = s[i] 
    beq $t3, $zero, end_while_brackets
    nop

    # while loop body
    # if (s[i] == '(' || s[i] == '{' || s[i] == '[')
    addiu $t4, $zero, 40 # ascii of '('
    seq $t5, $t3, $t4 # s[i] == '('
    addiu $t4, $zero, 123 # ascii of '{'
    seq $t6, $t3, $t4 # s[i] == '{'
    addiu $t4, $zero, 91 # ascii of '['
    seq $t7, $t3, $t4 # s[i] == '['
    # (s[i] == '(' || s[i] == '{' || s[i] == '[')
    or $t5, $t5, $t6 # '(' || '{'
    or $t5, $t5, $t7 # ('(' || '{') || '['
    beq $t5, $zero, branch1_brackets # if condition is false
    nop
    # Check stack has space before pushing
    addiu $t4, $zero, 4096
    sltu $t5, $t2, $t4
    beq $t5, $zero, return_1_brackets
    nop
    addu $t4, $t1, $t2 # stack[pointer]
    sb $t3, 0($t4) # Store s[i] in stack[pointer]
    addiu $t2, $t2, 1 # pointer++
    j increment_i_brackets
    nop

branch1_brackets: # line 102 in C
    # else if (s[i] == ')' || s[i] == '}' || s[i] == ']')
    addiu $t4, $zero, 41 # ascii of ')'
    seq $t5, $t3, $t4 # s[i] == ')'
    addiu $t4, $zero, 125 # ascii of '}'
    seq $t6, $t3, $t4 # s[i] == '}'
    addiu $t4, $zero, 93 # ascii of ']'
    seq $t7, $t3, $t4 # s[i] == ']'
    # (s[i] == ')' || s[i] == '}' || s[i] == ']')
    or $t5, $t5, $t6 # ')' || '}'
    or $t5, $t5, $t7 # (')' || '}') || ']'
    beq $t5, $zero, increment_i_brackets # if condition is false
    nop
    # If condition is true: if (s[i] == ')' || s[i] == '}' || s[i] == ']') == 1
    # if (pointer == 0)
    beq $t2, $zero, return_1_brackets
    nop
    # else
    # if (s[i] == ')')
    addiu $t4, $zero, 41 # ascii of ')'
    beq $t3, $t4, branch2_brackets
    nop
    j branch3_brackets # if (s[i] == ']')
    nop

branch2_brackets: # line 109 in C
    # if (stack[pointer-1] != '(')
    addiu $t4, $t2, -1 # t4 = pointer - 1
    addu $t5, $t1, $t4 # t5 = address of stack[pointer-1]
    addiu $t4, $zero, 40 # ascii of '('
    lbu $t5, 0($t5) # # t5 = stack[pointer-1]
    bne $t5, $t4, return_1_brackets
    nop
    # else
    j branch3_brackets # if (s[i] == ']')
    nop

branch3_brackets: # line 114 in C
    # if (s[i] == ']')
    addiu $t4, $zero, 93 # ascii of ']'
    beq $t3, $t4, branch4_brackets
    nop
    # else
    j branch5_brackets # if (s[i] == '}')
    nop

branch4_brackets: # line 116 in C
    # if (stack[pointer-1] != '[')
    addiu $t4, $t2, -1 # t4 = pointer - 1
    addu $t5, $t1, $t4 # t5 = address of stack[pointer-1]
    lbu $t5, 0($t5) # t5 = stack[pointer-1]
    addiu $t4, $zero, 91 # ascii of '['
    bne $t5, $t4, return_1_brackets
    nop
    # else
    j branch5_brackets # if (s[i] == '}')
    nop

branch5_brackets: # line 121 in C
    # if (s[i] == }')
    addiu $t4, $zero, 125 # ascii of '}'
    beq $t3, $t4, branch6_brackets
    nop
    # else
    addiu $t2, $t2, -1 # pointer--
    j increment_i_brackets
    nop

branch6_brackets: # line 123 in C
    # if (stack[pointer-1] != '{')
    addiu $t4, $t2, -1 # t4 = pointer - 1
    addu $t5, $t1, $t4 # t5 = address of stack[pointer-1]
    lbu $t5, 0($t5) # t5 = stack[pointer-1]
    addiu $t4, $zero, 123 # ascii of '{'
    bne $t5, $t4, return_1_brackets
    nop
    # else
    addiu $t2, $t2, -1 # pointer--
    j increment_i_brackets
    nop

end_while_brackets:
    beq $t2, $zero, return_0_brackets
    nop
    j return_1_brackets
    nop

return_0_brackets:
    addiu $v0, $zero, 0
    jr $ra
    nop

return_1_brackets:
    addiu $v0, $zero, 1
    jr $ra
    nop

increment_i_brackets:
    addiu $t0, $t0, 1 # i++
    j while_loop_brackets
    nop
    

# --------------------------
# --------------------------
#a0 address of input file pointer 
#t0 i
#t1 s[i]
#t2 j
#t3 c
#t4
#t5 s[i-j]
#t6 
#t7 
#t8 
#t9 


check_semicolons:
    addiu $t0, $zero, 0 # t0 = i = 0

while_loop_semi:
    # while (1) i.e. loop infinitely until break statement

    # if (s[i] == '\0' || s[i] == '\n')
    addu $t1, $a0, $t0 # t1 = address of s[i]
    lbu $t1, 0($t1) # t1 = s[i]
    # t2 = (s[i] == '\0')
    seq $t2, $t1, $zero
    # t3 = (s[i] == '\n')
    addiu $t4, $zero, 10 # t4 = ascii of '\n'
    seq $t3, $t1, $t4
    # t4 = (s[i] == '\0' || s[i] == '\n')
    or $t4, $t2, $t3
    beq $t4, $zero, branch1_semi # if condition is false
    nop

    # if condition is true
    addiu $t2, $zero, 1 # t2 = j = 1
    addu $t3, $zero, $zero # t3 = c = '\0'

inner_while_semi:
    # while (((i-j) >= 0) && (s[i - j] != '\n'))
    subu $t4, $t0, $t2 # t4 = i - j
    # Since both conditions must be true (&&), check them one by one
    # Check first condition first
    bltz $t4, branch2_semi # bltz = branch if less than zero
    nop
    # Check second condition
    addu $t5, $a0, $t4 # t5 = address of s[i-j]
    lbu $t5, 0($t5) # t5 = s[i-j]
    addiu $t4, $zero, 10 # t4 = ascii of '\n'
    beq $t5, $t4, branch2_semi
    nop

    # if (s[i-j] != ' ' && s[i-j] != '\t' && s[i-j] != '\r')
    addiu $t4, $zero, 32 # t4 = ascii of ' '
    beq $t5, $t4, increment_j_semi
    nop

    addiu $t4, $zero, 9 # t4 = ascii of '\t'
    beq $t5, $t4, increment_j_semi # If tab, condition is false
    nop

    addiu $t4, $zero, 13 # t4 = ascii of '\r'
    beq $t5, $t4, increment_j_semi # If carriage return, condition is false
    nop

    # All three comparisons are true
    addu $t3, $t5, $zero # c = s[i-j]
    j branch2_semi # break away from inner while loop
    nop

branch1_semi: # line 181 in C
    # if (s[i] == '\0')
    beq $t1, $zero, return_0_semi # end the infinite outer loop and return 0
    nop
    addiu $t0, $t0, 1 # i++
    j while_loop_semi
    nop

branch2_semi: # line 174 in C
    # if (c != '\0')
    beq $t3, $zero, branch1_semi
    nop
    # else
    # if (!(c == ';' || c == ':' || c == '{' || c == '}'))
    addiu $t4, $zero, 59 # t4 = ascii of ';'
    seq $t6, $t3, $t4 # t6 = (c == ';')
    addiu $t4, $zero, 58 # t4 = ascii of ':'
    seq $t7, $t3, $t4 # t7 = (c == ':')
    or $t6, $t6, $t7 # t6 = (c == ';' || c == ':')

    addiu $t4, $zero, 123 # t4 = ascii of '{'
    seq $t7, $t3, $t4 # t7 = (c == '{')
    or $t6, $t6, $t7 # add (c == '{') to current t6

    addiu $t4, $zero, 125 # t4 = ascii of '}'
    seq $t7, $t3, $t4 # t7 = (c == '}')
    or $t6, $t6, $t7 # t6 = combined all four conditions OR-ed

    beq $t6, $zero, return_1_semi
    nop
    j branch1_semi
    nop

increment_j_semi:
    addiu $t2, $t2, 1 # j++
    j inner_while_semi
    nop

return_0_semi:
    addiu $v0, $zero, 0
    jr $ra
    nop

return_1_semi:
    addiu $v0, $zero, 1
    jr $ra
    nop


# --------------------------
# --------------------------
#t0 address of new_input
#t1 address of input
#t2 
#t3 
#t4 
#t5 
#t6 
#t7 
#t8 
#t9 

bonus1:
    # Add your code here.
    # store original return address on stack
    addiu $sp, $sp, -4
    sw $ra, 0($sp)

    la $t0, new_input # load address of new_input into t0
    # remove_comments needs two arguments:
    # a0 is already = input
    # a1 = new_input
    addu $a1, $zero, $t0
    jal remove_comments
    nop

    la $a0, new_input
    jal check_brackets
    nop
    # v0 = return value of check_brackets (1/ 0)
    bne $v0, $zero, invalid_syntax
    nop

    la $a0, new_input
    jal check_semicolons
    nop
    # v0 = return value of check_semicolons (1/ 0)
    bne $v0, $zero, invalid_syntax
    nop

    # Both checks returned 0 -> valid syntax
    addiu $v0, $zero, 0
    j end_bonus1
    nop

invalid_syntax:
    addiu $v0, $zero, 1 # return 1

end_bonus1:
    # restore return address
    lw $ra, 0($sp)
    addiu $sp, $sp, 4
    jr $ra
    nop
