# Allocate memory
.data
current_substring: .space 65536 # reserve 65536 bytes

.text
.globl task7
# Write the first longest substring with unique bytes; return its byte length.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.

# t0 current_substring pointer
# t1 i
# t2 current_substring_len
# t3 output_len
# t4 input[i] -> 12($sp) -> removed_chars -> x
# t5 appeared -> 8($sp)-> k -> free
# t6 j 
# t7 current_substring[j] -> 4($sp) -> free
# t8 free
# t9 free
# a0 input pointer
# a1 output pointer
# v0


task7:
    # Add your code here.
    # reserve stack sapce for storing variables later because t-registers won't be enough
    addi $sp, $sp, -16 
    
    # Load address of the pointer of current_substring into t0
    la $t0, current_substring
    sb $zero, 0($t0) # Write one byte - '\0', into current_substring

    # Initialise variables
    addi $t1, $zero, 0 # t1 = i
    addi $t2, $zero, 0 # t2 = current_substring_len
    addi $t3, $zero, 0 # t3 = output_len

    # a0 = input pointer; a1 = output pointer
    sb $zero, 0($a1) # output[0] = '\0'

while_loop:
    # while (input[i] != '\0')
    add $t4, $a0, $t1 # t4 = address of input[i]
    lbu $t4, 0($t4) # load value of input[i] into t4
    beq $t4, $zero, return_output_len # if (input[i] == '\0'): return output_len (end of while loop)
    nop

    # Store input[i] because t4 needs to be freed up later in the program
    sw $t4, 12($sp)

    # ------ Outer while loop body --------
    addi $t5, $zero, 0 # t5 = appeared = 0
    addi $t6, $zero, 0 # t6 = j = 0

inner_while_loop:
    # while (current_substring[j] != '\0')
    add $t7, $t0, $t6 # t7 = address of current_substring[j]
    lbu $t7, 0($t7) # load value of current_substring[j] into t7
    beq $t7, $zero, branch3 # line 29 in C program
    nop
    # if (input[i] == current_substring[j])
    beq $t4, $t7, branch2 # line 22 in C program
    nop
    addi $t6, $t6, 1 # j++
    j inner_while_loop
    nop

branch2: 
    addi $t5, $zero, 1 # appeared = 1
    # break
    j branch3 
    nop

branch3: # if (appeared == 1)
    addi $t8, $zero, 1 # t8 as temp holder for value 1
    beq $t5, $t8, branch4 # line 33 in C program
    nop
    # if (appeared != 1): straight to branch6
    j branch6 # line 43 in C program
    nop

branch4: # for loop
    addi $t4, $t6, 1 # t4 = removed_chars = j + 1
    addi $t5, $zero, 0 # t5 = k = 0

for_loop_k:
    sub $t7, $t2, $t4 # t7 = current_substring_len - removed_chars
    # k <= current_substring_len - removed_chars
    # t5 <= t7 equivalent to not(t7 < t5)
    slt $t8, $t7, $t5 # if (t7 < t5): t8 = 1
    addi $t7, $zero, 1 # t7 as temp holder for value 1
    # end loop if loop condition unsatisfied
    beq $t8, $t7, branch5 # line 38 in C program
    nop
    # ------ for loop body (k) -------
    add $t7, $t0, $t5 # t7 = address of current_substring[k]
    add $t8, $t5, $t4 # t8 = k + removed_chars
    add $t9, $t0, $t8 # t9 = address of (current_substring[k + removed_chars])

    # current_substring[k] = current_substring[k + removed_chars]
    lbu $t8, 0($t9) # load the value in current_substring[k + removed_chars] into t8
    sb $t8, 0($t7) # write t7 into address of current_substring[k]

    addi $t5, $t5, 1 # k++

    j for_loop_k # next iteration of for loop k
    nop

branch5:
    sub $t2, $t2, $t4 # current_substring_len -= removed_chars
    j branch6 # line 43 in C program
    nop

branch6:
    lw $t4, 12($sp) # t4 = input[i], needs to be loaded from stack

    # current_substring[current_substring_len] = input[i]
    add $t5, $t0, $t2 # t5 = current_substring[current_substring_len]
    sb $t4, 0($t5) # current_substring[current_substring_len] = input[i]

    addi $t2, $t2, 1 # current_substring_len++

    # current_substring[current_substring_len] = '\0'
    add $t5, $t0, $t2
    sb $zero, 0($t5)

    # if (current_substring_len > output_len)
    slt $t8, $t3, $t2 # if (output_len < current_substring_len): t8 = 1
    beq $t8, $zero, next_iteration
    nop

    addi $t4, $zero, 0 # t4 = x = 0 (initialise this first for the for loop x)

branch7:  # save the longest substring to output 
    # for (int x = 0; x <= current_substring_len; x++)
    # x <= current_substring_len
    # t4 <= t2 equivalent to not(t2 < t4)
    slt $t8, $t2, $t4 # if (t2 < t4): t8 = 1
    addi $t9, $zero, 1 # t9 as temp holder for value 1
    # end loop if loop condition unsatisfied
    beq $t8, $t9, branch8 # line 54 in C program
    nop
    # -------- for loop body (x) ---------
    add $t8, $a1, $t4 # t8 = address of output[x] = output pointer + x
    add $t9, $t0, $t4 # t9 = address of current_substring[x] = current_substring pointer + x
    # output[x] = current_substring[x]
    lbu $t7, 0($t9) 
    sb $t7, 0($t8)

    addi $t4, $t4, 1 # x++
    j branch7 # next iteration of for loop (x)
    nop

branch8: #output_len = current_substring_len
    add $t3, $zero, $t2

next_iteration:
    add $t1, $t1, 1 # i++
    j while_loop
    nop

return_output_len:
    add $v0, $zero, $t3 # return output_len
    addi $sp, $sp, 16 # restore stack space
    jr $ra
    nop