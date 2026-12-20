.option nopic
	.attribute arch, "rv32i2p1_m2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	2
	.globl	tree
	.type	tree, @function
tree:

	#------Your code starts here------
	# root tree node addr : a0, queue array addr : a1

	li t0, 0          
	li t1, 0          
	li t2, 0          

	sw a0, 0(a1)      
	addi t1, t1, 1    

loop:
	beq t2, t1, end   
	
	slli t3, t2, 2    
	add t3, a1, t3    
	lw t4, 0(t3)      
	addi t2, t2, 1    

	lw t5, 0(t4)      
	li t6, -1         
	beq t5, t6, loop  

	add t0, t0, t5    

	lw t5, 4(t4)      
	beqz t5, skip_l   
	slli t6, t1, 2    
	add t6, a1, t6    
	sw t5, 0(t6)      
	addi t1, t1, 1    

skip_l:
	# If right child exists, push to queue
	lw t5, 8(t4)      
	beqz t5, loop     
	slli t6, t1, 2    
	add t6, a1, t6    
	sw t5, 0(t6)      
	addi t1, t1, 1    
	j loop            

end:
	mv a0, t0         
	
	# Load return value to reg a0
	#------Your code ends here------

	jr	ra
	.size	tree, .-tree
	.ident	"GCC: (g2ee5e430018) 12.2.0"