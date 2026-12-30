	.file	"high_ilp.c"
	.option pic
	.attribute arch, "rv64i2p1_m2p0_a2p1_f2p2_d2p2_c2p0_zicsr2p0_zifencei2p0"
	.attribute unaligned_access, 0
	.attribute stack_align, 16
	.text
	.align	1
	.globl	high_ilp
	.type	high_ilp, @function
high_ilp:
.LFB0:
	.cfi_startproc
	addw	t1,a0,a1
	slliw	a1,t1,1
	addw	a1,a1,t1
	addw	a3,a2,a3
	slliw	t1,a3,1
	addw	t1,t1,a3
	addw	a3,a4,a5
	slliw	a5,a3,1
	addw	a5,a5,a3
	addw	a7,a6,a7
	slliw	a3,a7,1
	addw	a3,a3,a7
	addw	a0,a1,a0
	addw	t1,t1,a2
	addw	a0,a0,t1
	addw	a5,a5,a4
	addw	a6,a3,a6
	addw	a5,a5,a6
	addw	a0,a0,a5
	ret
	.cfi_endproc
.LFE0:
	.size	high_ilp, .-high_ilp
	.ident	"GCC: (Ubuntu 13.3.0-6ubuntu2~24.04.1) 13.3.0"
	.section	.note.GNU-stack,"",@progbits
