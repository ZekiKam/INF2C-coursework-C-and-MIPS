.data
#Normal cases
main_a: .asciiz "hellohellohello"
main_b: .asciiz "hello"

#main_a: .asciiz "abcabcabc"
#main_b: .asciiz "abc"
#3

#main_a: .asciiz "banana"
#main_b: .asciiz "ana"
#2

#main_a: .asciiz "mississippi"
#main_b: .asciiz "iss"
#2

#main_a: .asciiz "abababab"
#main_b: .asciiz "ab"
#4

# Overlapping matches
#main_a: .asciiz "aaaa"
#main_b: .asciiz "aa"
#3

#main_a: .asciiz "aaaaa"
#main_b: .asciiz "aaa"
#3

#main_a: .asciiz "abababa"
#main_b: .asciiz "aba"
#3

#main_a: .asciiz "banana"
#main_b: .asciiz "ana"
#2

#main_a: .asciiz "aaaaaa"
#main_b: .asciiz "aaaa"
#3

# No matches
#main_a: .asciiz "hello"
#main_b: .asciiz "world"
#0

#main_a: .asciiz "abcdef"
#main_b: .asciiz "xyz"
#0

#main_a: .asciiz "computer"
#main_b: .asciiz "cat"
#0

#main_a: .asciiz "abcdefgh"
#main_b: .asciiz "ijk"
#0

#main_a: .asciiz "aaaa"
#main_b: .asciiz "b"
#0

# Pattern longer than string
#main_a: .asciiz "cat"
#main_b: .asciiz "cats"
#0

#main_a: .asciiz "a"
#main_b: .asciiz "abc"
#0

#main_a: .asciiz "hi"
#main_b: .asciiz "hello"
#0

# Exact matches
#main_a: .asciiz "hello"
#main_b: .asciiz "hello"
#1

#main_a: .asciiz "a"
#main_b: .asciiz "a"
#1

#main_a: .asciiz "12345"
#main_b: .asciiz "12345"
#1

# Single-character patterns
#main_a: .asciiz "banana"
#main_b: .asciiz "a"
#3

#main_a: .asciiz "mississippi"
#main_b: .asciiz "s"
#4

#main_a: .asciiz "hello"
#main_b: .asciiz "l"
#2

#main_a: .asciiz "aaaaa"
#main_b: .asciiz "a"
#5

# Matches at beginning and end
#main_a: .asciiz "abcXYZabc"
#main_b: .asciiz "abc"
#2

#main_a: .asciiz "xyzabc"
#main_b: .asciiz "abc"
#1

#main_a: .asciiz "abcxyz"
#main_b: .asciiz "abc"
#1

# Repeated patterns
#main_a: .asciiz "ababababab"
#main_b: .asciiz "abab"
#4

#main_a: .asciiz "12121212"
#main_b: .asciiz "12"
#4

#main_a: .asciiz "aaaaabaaaaa"
#main_b: .asciiz "aa"
#8

.text
main:
    la $a0, main_a
    la $a1, main_b
    jal task5
    nop
    move $a0, $v0
    jal printInt
    nop
    jal printLn
    nop
    move $v0, $zero
    move $a0, $v0
    li $v0, 17
    syscall
