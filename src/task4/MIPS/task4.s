.text
.globl task4
# Return 0 for equal NUL-terminated byte strings, otherwise 1.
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

task4:
    # Add your code here.

    #Will be using $s0 and $s1 for str1 and str2 because don't want the find_len function calls to overwrite them
    #so save original values of $s0 and $s1 beforehand
    #save 4 words: str1, str2, return address and l1 on the stack 
    addiu $sp, $sp, -16 #Allocate 16 bytes for 4 words
    sw $ra, 12($sp) #store return address
    sw $s0, 8($sp) #store original val of s0
    sw $s1, 4($sp) ##store original val of s1

    # Copy the addresses of str1 and str2 in s0 and s1
    addu $s0, $zero, $a0 # s0 = a0 (arg str1)
    addu $s1, $zero, $a1 # s1 = a1 (arg str2)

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
    bne $t0, $t1, return_1 # If (t0 != t1) return 1
    nop

    addiu $t2, $zero, 0 # initialise t2 = i = 0

while_loop:
    slt $t3, $t2, $t0 # while (i < l1): t3 = 1
    beq $t3, $zero, return_0 # if completed while loop, return 0 
    nop

    # while loop body
    # $s0 holds address of str1, $s1 holds str2
    addu $t4, $s0, $t2 # t4 = Address of str1[i] = address of str1 + i (each char in str1 is a byte)
    addu $t5, $s1, $t2 # t5 = Address of str2[i] = address of str2 + i 
    lbu $t6, 0($t4) # Load character (byte) str1[i]
    lbu $t7, 0($t5) # Load character (byte) str2[i]
    
    bne $t6, $t7, return_1 # if (str1[i] != str2[i]) return 1
    nop

    addiu $t2, $t2, 1 # i++
    j while_loop
    nop

return_1:
    addiu $v0, $zero, 1 # return 1 if diff length
    j end
    nop

return_0:
    addiu $v0, $zero, 0 # return 0 if all char the same
    j end
    nop

end: #restore original values and return address
    lw $s1, 4($sp)
    lw $s0, 8($sp)
    lw $ra, 12($sp)
    addiu $sp, $sp, 16 #move sp up
    jr $ra
    nop
