# Listing 1 - update one score of class A
        .data
classA: .word 72, 55, 90, 48, 63, 85, 39, 77, 60, 94
mFail:  .asciiz "failed\n"
mPass:  .asciiz "passed\n"
        .text
        .globl main
main:
    la   $s0, classA        # $s0 = address of class A
    addi $s1, $zero, 5       # $s1 = bonus
    addi $s2, $zero, 91      # $s2 = pass mark M = 91 (for D = 9)
    lw   $t1, 36($s0)     # old score: offset K = 36 (classA[9] = 94)
    add  $t2, $t1, $s1      # new score = 94 + 5 = 99
    sw   $t2, 36($s0)     # store new score back at offset K = 36 (0x10010024)
    slt  $t3, $t2, $s2      # $t3 = 0 (since 99 is not < 91)
    beq  $t3, $zero, passed
    la   $a0, mFail
    j    print
passed:
    la   $a0, mPass
print:
    li   $v0, 4
    syscall
    li   $v0, 10
    syscall
