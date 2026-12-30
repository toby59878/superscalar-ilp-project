	.file	"test_ilp.c"
	.option pic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	compute
	.type	compute, @function
compute:
.LFB0:
	.cfi_startproc
	addw	a0,a0,a1
	addw	a2,a2,a3
	addw	a0,a0,a2
	addw	a4,a4,a5
	addw	a0,a0,a4
	ret
	.cfi_endproc
.LFE0:
	.size	compute, .-compute
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
