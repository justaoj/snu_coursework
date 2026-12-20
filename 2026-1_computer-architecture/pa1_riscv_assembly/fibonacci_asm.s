.option nopic

.attribute arch, "rv32i2p1_m2p0"

.attribute unaligned_access, 0

.attribute stack_align, 16

.text

.align 2

.globl fibonacci

.type fibonacci, @function


fibonacci:



#------Your code starts here------

# fibonacci number : a0



li   t0, 2

bgt  a0, t0, recursion

li   a0, 1

jr ra



recursion:

addi sp, sp, -16

sw   ra, 12(sp)

sw   s0, 8(sp)

sw   s1, 4(sp)

mv   s0, a0



#fib(n-1)

addi a0, s0, -1

jal  ra, fibonacci

mv   s1, a0



#fib(n-2)

addi a0, s0, -2

jal  ra, fibonacci


add  a0, s1, a0



lw   s1, 4(sp)

lw   s0, 8(sp)

lw   ra, 12(sp)

addi sp, sp, 16



# Load return value to reg a0

#------Your code ends here------

jr ra

.size fibonacci, .-fibonacci

.ident "GCC: (g2ee5e430018) 12.2.0"