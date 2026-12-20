	.option nopic
	.attribute arch, "rv32i2p1_m2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	2
	.globl	digitsum
	.type	digitsum, @function
	
digitsum:

	#------Your code starts here------
	#LHS: a0, RHS: a1

	li t0, 0 #sum = 0
	li t1, 10 #constant 10 for % and / operation
lhs:
	beq a0, zero, rhs #while lhs!= 0
	remu t2, a0, t1 #t2= lhs%10
	add t0, t0, t2 #sum+= t2
	divu a0, a0, t1 #lhs= lhs/10
	jal x0, lhs

rhs: 
	beq a1, zero, return #while rhs!=0
	remu t2, a1, t1 #t2= rhs%10
	add t0, t0, t2 #sum+= t2
	divu a1, a1, t1 #rhs= rhs/10
	jal x0, rhs

return:
	mv  a0, t0 # return sum

	#Load return value to reg a0
	#------Your code ends here------

	#Ret
	jr	ra
	.size	digitsum, .-digitsum
	.ident	"GCC: (g2ee5e430018) 12.2.0"
