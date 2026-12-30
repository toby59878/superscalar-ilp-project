	.file	"low_ilp.c"
	.option pic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	low_ilp
	.type	low_ilp, @function
low_ilp:
.LFB0:
	.cfi_startproc
	addw	a1,a0,a1
	slliw	t1,a1,1
	addw	t1,t1,a1
	addw	t1,t1,a2
	addw	a3,t1,a3
	slliw	a1,a3,1
	addw	a1,a1,a3
	addw	a1,a1,a4
	addw	a5,a1,a5
	slliw	a3,a5,1
	addw	a3,a3,a5
	addw	a3,a3,a6
	addw	a7,a3,a7
	slliw	a5,a7,1
	addw	a5,a5,a7
	addw	a0,a5,a0
	ret
	.cfi_endproc
.LFE0:
	.size	low_ilp, .-low_ilp
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
