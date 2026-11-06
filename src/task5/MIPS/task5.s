.text
.globl task5
# Count overlapping matches; an empty pattern has zero matches.
# Arguments in $a0/$a1; result in $v0. Preserve $s0-$s7 and $sp.

# Function to find the length of a string
find_len:
    addiu $v0, $zero, 0 # v0 = l = 0 | v0 stores the result (l) of the function find_len

find_len_loop:
    # Each char is stored as one byte, followed by \0 at the end
    lbu $t0, 0($a0) # load (byte) s[l] (current char)
    beq $t0, $zero, find_len_end # if end of string (current == null): return
    nop

    addiu $v0, $v0, 1 # l++
    addiu $a0, $a0, 1 # Next char in string (next byte)
    j find_len_loop
    nop

find_len_end:
    jr $ra
    nop

task5:
    # Add your code here.
    # Store the original value of return address, s0 and s1 before using them
    addiu $sp, $sp, -16 # allocate 16 bytes for 4 words
    sw $ra, 12($sp)
    sw $s0, 8($sp)
    sw $s1, 4($sp)
    # last word is the value of l1

    addu $s0, $zero, $a0 # s0 = address of str1
    addu $s1, $zero, $a1 # s1 = address of str2

    # Calculate l1 = find_len(str1)
    addu $a0, $zero, $s0 # Make str1 the argument
    jal find_len 
    nop
    sw $v0, 0($sp) 
    # Store the returned length l1 on the top of the stack, as we need to make another function call for l2 which will overwrite $v0

    # Calculate l2 = find_len(str2)
    addu $a0, $zero, $s1 # Make str2 the argument
    jal find_len # l2 in $v0
    # no need to store the returned length l2 in the stack, just leave it in $v0
    nop

    # So now: 0($sp) = l1; $v0 = l2
    lw $t0, 0($sp) # t0 = l1
    addu $t1, $zero, $v0 # t1 = l2
    addiu $t2, $zero, 0 # t2 = count = 0

    # if pattern is empty: no match
    beq $t1, $zero, return_count # if (l2 = '\0'): return 0
    nop

    # t3 = outer for loop condition l1-l2+1
    subu $t3, $t0, $t1
    addiu $t3, $t3, 1

# Outer for loop
    addiu $t4, $zero, 0 # t4 = outer for loop counter i = 0
outer_loop:
    slt $t5, $t4, $t3 # if i < (l1-l2+1): t5 = 1
    beq $t5, $zero, return_count 
    nop

# Inner for loop
    addiu $t7, $zero, 0 # t7 = j = 0
inner_loop:
    slt $t5, $t7, $t1 # if (j < l2): t5 = 1
    beq $t5, $zero, increment_count
    nop
    # inner loop body
    # Load str1[i+j] and str2[j] (byte)
    addu $t5, $t4, $t7 # temp hold i+j for indexing  
    addu $t8, $s0, $t5 # t8 = address of str1[i+j] = address of str1 + (i+j)
    addu $t9, $s1, $t7 # t9 = address of str2[j] = address of str2 + j
    lbu $t8, 0($t8) # Load character t8 = str1[i+j]
    lbu $t9, 0($t9) # Load character t9 = str2[j]

    # if statement inside inner loop
    # if chars are diff, stop checking this match
    bne $t8, $t9, next_outer_loop # str1[i+j] != str2[j]: no match
    nop
    addiu $t7, $t7, 1 # j++ for next inner loop
    j inner_loop # next inner loop
    nop

increment_count:
    # if the current iteration of the inner for loop executed without break, all characters matched, so increment count
    addiu $t2, $t2, 1 # temp hold the value 1

next_outer_loop:
    addiu $t4, $t4, 1 # i++
    j outer_loop
    nop

return_count:
    addu $v0, $zero, $t2 # return count
    #restore original values and return address
    lw $s1, 4($sp)
    lw $s0, 8($sp)
    lw $ra, 12($sp)
    addiu $sp, $sp, 16 #move sp up
    jr $ra
    nop


    

