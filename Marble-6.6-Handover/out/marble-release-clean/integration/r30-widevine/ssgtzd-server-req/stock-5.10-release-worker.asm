
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/stock/dlkm-files/qseecom-mod.ko:	file format elf64-littleaarch64

Disassembly of section .text:

000000000001f65c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b>:
   1f65c: d503233f     	paciasp
   1f660: f800865e     	str	x30, [x18], #0x8
   1f664: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
   1f668: f9000bf7     	str	x23, [sp, #0x10]
   1f66c: a90257f6     	stp	x22, x21, [sp, #0x20]
   1f670: a9034ff4     	stp	x20, x19, [sp, #0x30]
   1f674: 910003fd     	mov	x29, sp
   1f678: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f678:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x229
   1f67c: 39400108     	ldrb	w8, [x8]
		000000000001f67c:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x229
   1f680: f9406c33     	ldr	x19, [x1, #0xd8]
   1f684: 350003e8     	cbnz	w8, 0x1f700 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xa4>
   1f688: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f688:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x128
   1f68c: 39400108     	ldrb	w8, [x8]
		000000000001f68c:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x128
   1f690: 34000248     	cbz	w8, 0x1f6d8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x7c>
   1f694: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f694:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1f698: 91000000     	add	x0, x0, #0x0
		000000000001f698:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1f69c: 94000000     	bl	0x1f69c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x40>
		000000000001f69c:  R_AARCH64_CALL26	mutex_lock
   1f6a0: b941c268     	ldr	w8, [x19, #0x1c0]
   1f6a4: 34000128     	cbz	w8, 0x1f6c8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x6c>
   1f6a8: 90000009     	adrp	x9, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f6a8:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x12c
   1f6ac: b940012a     	ldr	w10, [x9]
		000000000001f6ac:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x12c
   1f6b0: 6b080148     	subs	w8, w10, w8
   1f6b4: b9000128     	str	w8, [x9]
		000000000001f6b4:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x12c
   1f6b8: b901c27f     	str	wzr, [x19, #0x1c0]
   1f6bc: 54000061     	b.ne	0x1f6c8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x6c>
   1f6c0: 2a1f03e0     	mov	w0, wzr
   1f6c4: 94000000     	bl	0x1f6c4 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x68>
		000000000001f6c4:  R_AARCH64_CALL26	.text+0x1ab60
   1f6c8: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f6c8:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1f6cc: 91000000     	add	x0, x0, #0x0
		000000000001f6cc:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1f6d0: 94000000     	bl	0x1f6d0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x74>
		000000000001f6d0:  R_AARCH64_CALL26	mutex_unlock
   1f6d4: 1400000b     	b	0x1f700 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xa4>
   1f6d8: 3946f668     	ldrb	w8, [x19, #0x1bd]
   1f6dc: 34000088     	cbz	w8, 0x1f6ec <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x90>
   1f6e0: 52800021     	mov	w1, #0x1                // =1
   1f6e4: aa1303e0     	mov	x0, x19
   1f6e8: 94000000     	bl	0x1f6e8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x8c>
		000000000001f6e8:  R_AARCH64_CALL26	.text+0x107d4
   1f6ec: 3946f268     	ldrb	w8, [x19, #0x1bc]
   1f6f0: 34000088     	cbz	w8, 0x1f700 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xa4>
   1f6f4: aa1303e0     	mov	x0, x19
   1f6f8: 2a1f03e1     	mov	w1, wzr
   1f6fc: 94000000     	bl	0x1f6fc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xa0>
		000000000001f6fc:  R_AARCH64_CALL26	.text+0x107d4
   1f700: 39466268     	ldrb	w8, [x19, #0x198]
   1f704: 340001e8     	cbz	w8, 0x1f740 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xe4>
   1f708: 2a1f03f4     	mov	w20, wzr
   1f70c: d503249f     	bti	j
   1f710: 91074260     	add	x0, x19, #0x1d0
   1f714: 94000000     	bl	0x1f714 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xb8>
		000000000001f714:  R_AARCH64_CALL26	qtee_shmbridge_free_shm
   1f718: aa1303e0     	mov	x0, x19
   1f71c: 94000000     	bl	0x1f71c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xc0>
		000000000001f71c:  R_AARCH64_CALL26	kfree
   1f720: 2a1403e0     	mov	w0, w20
   1f724: a9434ff4     	ldp	x20, x19, [sp, #0x30]
   1f728: a94257f6     	ldp	x22, x21, [sp, #0x20]
   1f72c: f9400bf7     	ldr	x23, [sp, #0x10]
   1f730: a8c47bfd     	ldp	x29, x30, [sp], #0x40
   1f734: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1f738: d50323bf     	autiasp
   1f73c: d65f03c0     	ret
   1f740: b9400262     	ldr	w2, [x19]
   1f744: 51000448     	sub	w8, w2, #0x1
   1f748: 7100111f     	cmp	w8, #0x4
   1f74c: 54000fe8     	b.hi	0x1f948 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x2ec>
   1f750: 90000009     	adrp	x9, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f750:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x5416
   1f754: 91000129     	add	x9, x9, #0x0
		000000000001f754:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x5416
   1f758: 10fffdaa     	adr	x10, 0x1f70c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xb0>
   1f75c: 3868692b     	ldrb	w11, [x9, x8]
   1f760: 8b0b094a     	add	x10, x10, x11, lsl #2
   1f764: 2a1f03f4     	mov	w20, wzr
   1f768: d61f0140     	br	x10
   1f76c: d503249f     	bti	j
   1f770: aa1303f7     	mov	x23, x19
   1f774: f8410ef4     	ldr	x20, [x23, #0x10]!
   1f778: b4fffcb4     	cbz	x20, 0x1f70c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xb0>
   1f77c: f9400e75     	ldr	x21, [x19, #0x18]
   1f780: b4000275     	cbz	x21, 0x1f7cc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x170>
   1f784: f9401661     	ldr	x1, [x19, #0x28]
   1f788: b4000221     	cbz	x1, 0x1f7cc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x170>
   1f78c: f9401276     	ldr	x22, [x19, #0x20]
   1f790: b40001f6     	cbz	x22, 0x1f7cc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x170>
   1f794: aa1403e0     	mov	x0, x20
   1f798: 94000000     	bl	0x1f798 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x13c>
		000000000001f798:  R_AARCH64_CALL26	dma_buf_vunmap
   1f79c: aa1403e0     	mov	x0, x20
   1f7a0: 2a1f03e1     	mov	w1, wzr
   1f7a4: 94000000     	bl	0x1f7a4 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x148>
		000000000001f7a4:  R_AARCH64_CALL26	dma_buf_end_cpu_access
   1f7a8: aa1503e0     	mov	x0, x21
   1f7ac: aa1603e1     	mov	x1, x22
   1f7b0: 2a1f03e2     	mov	w2, wzr
   1f7b4: 94000000     	bl	0x1f7b4 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x158>
		000000000001f7b4:  R_AARCH64_CALL26	dma_buf_unmap_attachment
   1f7b8: aa1403e0     	mov	x0, x20
   1f7bc: aa1503e1     	mov	x1, x21
   1f7c0: 94000000     	bl	0x1f7c0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x164>
		000000000001f7c0:  R_AARCH64_CALL26	dma_buf_detach
   1f7c4: aa1403e0     	mov	x0, x20
   1f7c8: 94000000     	bl	0x1f7c8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x16c>
		000000000001f7c8:  R_AARCH64_CALL26	dma_buf_put
   1f7cc: 2a1f03f4     	mov	w20, wzr
   1f7d0: a900feff     	stp	xzr, xzr, [x23, #0x8]
   1f7d4: f90002ff     	str	xzr, [x23]
   1f7d8: 17ffffcd     	b	0x1f70c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xb0>
   1f7dc: d503249f     	bti	j
   1f7e0: b9400a68     	ldr	w8, [x19, #0x8]
   1f7e4: 34fff928     	cbz	w8, 0x1f708 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xac>
   1f7e8: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f7e8:  R_AARCH64_ADR_PREL_PG_HI21	.data+0xd0
   1f7ec: 91000000     	add	x0, x0, #0x0
		000000000001f7ec:  R_AARCH64_ADD_ABS_LO12_NC	.data+0xd0
   1f7f0: 94000000     	bl	0x1f7f0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x194>
		000000000001f7f0:  R_AARCH64_CALL26	mutex_lock
   1f7f4: f9402668     	ldr	x8, [x19, #0x48]
   1f7f8: d28cad69     	mov	x9, #0x656b             // =25963
   1f7fc: f2adaf29     	movk	x9, #0x6d79, lsl #16
   1f800: f2ce6c29     	movk	x9, #0x7361, lsl #32
   1f804: f2ecae89     	movk	x9, #0x6574, lsl #48
   1f808: eb09011f     	cmp	x8, x9
   1f80c: 54000340     	b.eq	0x1f874 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x218>
   1f810: 39464268     	ldrb	w8, [x19, #0x190]
   1f814: 340006e8     	cbz	w8, 0x1f8f0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x294>
   1f818: 2a1f03f4     	mov	w20, wzr
   1f81c: 14000052     	b	0x1f964 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x308>
   1f820: d503249f     	bti	j
   1f824: 90000015     	adrp	x21, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f824:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x60
   1f828: 910002b5     	add	x21, x21, #0x0
		000000000001f828:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x60
   1f82c: aa1503e0     	mov	x0, x21
   1f830: 94000000     	bl	0x1f830 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x1d4>
		000000000001f830:  R_AARCH64_CALL26	mutex_lock
   1f834: aa1303e0     	mov	x0, x19
   1f838: 94000000     	bl	0x1f838 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x1dc>
		000000000001f838:  R_AARCH64_CALL26	.text+0x17120
   1f83c: 2a0003f4     	mov	w20, w0
   1f840: 52800036     	mov	w22, #0x1               // =1
   1f844: aa1503e0     	mov	x0, x21
   1f848: 39003676     	strb	w22, [x19, #0xd]
   1f84c: 94000000     	bl	0x1f84c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x1f0>
		000000000001f84c:  R_AARCH64_CALL26	mutex_unlock
   1f850: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f850:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2b0
   1f854: 91000000     	add	x0, x0, #0x0
		000000000001f854:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2b0
   1f858: 52800021     	mov	w1, #0x1                // =1
   1f85c: 52800022     	mov	w2, #0x1                // =1
   1f860: aa1f03e3     	mov	x3, xzr
   1f864: b9001816     	str	w22, [x0, #0x18]
   1f868: 94000000     	bl	0x1f868 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x20c>
		000000000001f868:  R_AARCH64_CALL26	__wake_up
   1f86c: 35fff514     	cbnz	w20, 0x1f70c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xb0>
   1f870: 17ffffac     	b	0x1f720 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xc4>
   1f874: aa1303f7     	mov	x23, x19
   1f878: f8410ef4     	ldr	x20, [x23, #0x10]!
   1f87c: b40002f4     	cbz	x20, 0x1f8d8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x27c>
   1f880: f9400e75     	ldr	x21, [x19, #0x18]
   1f884: b4000275     	cbz	x21, 0x1f8d0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x274>
   1f888: f9401661     	ldr	x1, [x19, #0x28]
   1f88c: b4000221     	cbz	x1, 0x1f8d0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x274>
   1f890: f9401276     	ldr	x22, [x19, #0x20]
   1f894: b40001f6     	cbz	x22, 0x1f8d0 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x274>
   1f898: aa1403e0     	mov	x0, x20
   1f89c: 94000000     	bl	0x1f89c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x240>
		000000000001f89c:  R_AARCH64_CALL26	dma_buf_vunmap
   1f8a0: aa1403e0     	mov	x0, x20
   1f8a4: 2a1f03e1     	mov	w1, wzr
   1f8a8: 94000000     	bl	0x1f8a8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x24c>
		000000000001f8a8:  R_AARCH64_CALL26	dma_buf_end_cpu_access
   1f8ac: aa1503e0     	mov	x0, x21
   1f8b0: aa1603e1     	mov	x1, x22
   1f8b4: 2a1f03e2     	mov	w2, wzr
   1f8b8: 94000000     	bl	0x1f8b8 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x25c>
		000000000001f8b8:  R_AARCH64_CALL26	dma_buf_unmap_attachment
   1f8bc: aa1403e0     	mov	x0, x20
   1f8c0: aa1503e1     	mov	x1, x21
   1f8c4: 94000000     	bl	0x1f8c4 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x268>
		000000000001f8c4:  R_AARCH64_CALL26	dma_buf_detach
   1f8c8: aa1403e0     	mov	x0, x20
   1f8cc: 94000000     	bl	0x1f8cc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x270>
		000000000001f8cc:  R_AARCH64_CALL26	dma_buf_put
   1f8d0: a900feff     	stp	xzr, xzr, [x23, #0x8]
   1f8d4: f90002ff     	str	xzr, [x23]
   1f8d8: 91074260     	add	x0, x19, #0x1d0
   1f8dc: 94000000     	bl	0x1f8dc <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x280>
		000000000001f8dc:  R_AARCH64_CALL26	qtee_shmbridge_free_shm
   1f8e0: 52800028     	mov	w8, #0x1                // =1
   1f8e4: 2a1f03f4     	mov	w20, wzr
   1f8e8: 39066268     	strb	w8, [x19, #0x198]
   1f8ec: 1400001e     	b	0x1f964 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x308>
   1f8f0: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f8f0:  R_AARCH64_ADR_PREL_PG_HI21	kmalloc_caches+0x38
   1f8f4: f9400100     	ldr	x0, [x8]
		000000000001f8f4:  R_AARCH64_LDST64_ABS_LO12_NC	kmalloc_caches+0x38
   1f8f8: 5281b801     	mov	w1, #0xdc0              // =3520
   1f8fc: 52800302     	mov	w2, #0x18               // =24
   1f900: 94000000     	bl	0x1f900 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x2a4>
		000000000001f900:  R_AARCH64_CALL26	kmem_cache_alloc_trace
   1f904: b40002e0     	cbz	x0, 0x1f960 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x304>
   1f908: 90000016     	adrp	x22, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f908:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2d0
   1f90c: 910002d6     	add	x22, x22, #0x0
		000000000001f90c:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2d0
   1f910: f94006d5     	ldr	x21, [x22, #0x8]
   1f914: aa1603e2     	mov	x2, x22
   1f918: aa0003f4     	mov	x20, x0
   1f91c: f9000813     	str	x19, [x0, #0x10]
   1f920: aa1503e1     	mov	x1, x21
   1f924: 94000000     	bl	0x1f924 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x2c8>
		000000000001f924:  R_AARCH64_CALL26	__list_add_valid
   1f928: 36000080     	tbz	w0, #0x0, 0x1f938 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x2dc>
   1f92c: f90006d4     	str	x20, [x22, #0x8]
   1f930: a9005696     	stp	x22, x21, [x20]
   1f934: f90002b4     	str	x20, [x21]
   1f938: 2a1f03f4     	mov	w20, wzr
   1f93c: 52800028     	mov	w8, #0x1                // =1
   1f940: 39064268     	strb	w8, [x19, #0x190]
   1f944: 14000008     	b	0x1f964 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x308>
   1f948: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f948:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x18c3
   1f94c: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f94c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x735
   1f950: 91000000     	add	x0, x0, #0x0
		000000000001f950:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x18c3
   1f954: 91000021     	add	x1, x1, #0x0
		000000000001f954:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x735
   1f958: 94000000     	bl	0x1f958 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x2fc>
		000000000001f958:  R_AARCH64_CALL26	printk
   1f95c: 17ffff6b     	b	0x1f708 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xac>
   1f960: 12800174     	mov	w20, #-0xc              // =-12
   1f964: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f964:  R_AARCH64_ADR_PREL_PG_HI21	.data+0xd0
   1f968: 91000000     	add	x0, x0, #0x0
		000000000001f968:  R_AARCH64_ADD_ABS_LO12_NC	.data+0xd0
   1f96c: 94000000     	bl	0x1f96c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x310>
		000000000001f96c:  R_AARCH64_CALL26	mutex_unlock
   1f970: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f970:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2e8
   1f974: 91000000     	add	x0, x0, #0x0
		000000000001f974:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2e8
   1f978: 52800028     	mov	w8, #0x1                // =1
   1f97c: 52800021     	mov	w1, #0x1                // =1
   1f980: 52800022     	mov	w2, #0x1                // =1
   1f984: aa1f03e3     	mov	x3, xzr
   1f988: b9001808     	str	w8, [x0, #0x18]
   1f98c: 94000000     	bl	0x1f98c <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0x330>
		000000000001f98c:  R_AARCH64_CALL26	__wake_up
   1f990: 17ffff64     	b	0x1f720 <qseecom_release$a767cb2f422bfab5f6e4ce00c598d67b+0xc4>

000000000001f994 <__qseecom_init_clk>:
   1f994: d503233f     	paciasp
   1f998: f800865e     	str	x30, [x18], #0x8
   1f99c: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
   1f9a0: a9015ff8     	stp	x24, x23, [sp, #0x10]
   1f9a4: a90257f6     	stp	x22, x21, [sp, #0x20]
   1f9a8: a9034ff4     	stp	x20, x19, [sp, #0x30]
   1f9ac: 910003fd     	mov	x29, sp
   1f9b0: 7100041f     	cmp	w0, #0x1
   1f9b4: 540001e0     	b.eq	0x1f9f0 <__qseecom_init_clk+0x5c>
   1f9b8: 2a0003e2     	mov	w2, w0
   1f9bc: 350007e0     	cbnz	w0, 0x1fab8 <__qseecom_init_clk+0x124>
   1f9c0: 90000017     	adrp	x23, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9c0:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xc8
   1f9c4: 910002f7     	add	x23, x23, #0x0
		000000000001f9c4:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xc8
   1f9c8: 90000013     	adrp	x19, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9c8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x462b
   1f9cc: 90000014     	adrp	x20, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9cc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1e17
   1f9d0: 90000015     	adrp	x21, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9d0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x2d17
   1f9d4: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9d4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x3db6
   1f9d8: 91000273     	add	x19, x19, #0x0
		000000000001f9d8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x462b
   1f9dc: 91000294     	add	x20, x20, #0x0
		000000000001f9dc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1e17
   1f9e0: 910002b5     	add	x21, x21, #0x0
		000000000001f9e0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x2d17
   1f9e4: b90002ff     	str	wzr, [x23]
   1f9e8: 91000021     	add	x1, x1, #0x0
		000000000001f9e8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x3db6
   1f9ec: 1400000d     	b	0x1fa20 <__qseecom_init_clk+0x8c>
   1f9f0: 90000017     	adrp	x23, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9f0:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xf8
   1f9f4: 90000013     	adrp	x19, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9f4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4c74
   1f9f8: 90000014     	adrp	x20, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9f8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x34c8
   1f9fc: 90000015     	adrp	x21, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001f9fc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x41e3
   1fa00: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fa00:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x3829
   1fa04: 910002f7     	add	x23, x23, #0x0
		000000000001fa04:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xf8
   1fa08: 52800028     	mov	w8, #0x1                // =1
   1fa0c: 91000273     	add	x19, x19, #0x0
		000000000001fa0c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4c74
   1fa10: 91000294     	add	x20, x20, #0x0
		000000000001fa10:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x34c8
   1fa14: 910002b5     	add	x21, x21, #0x0
		000000000001fa14:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x41e3
   1fa18: 91000021     	add	x1, x1, #0x0
		000000000001fa18:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x3829
   1fa1c: b90002e8     	str	w8, [x23]
   1fa20: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fa20:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x229
   1fa24: 39400108     	ldrb	w8, [x8]
		000000000001fa24:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x229
   1fa28: 340000a8     	cbz	w8, 0x1fa3c <__qseecom_init_clk+0xa8>
   1fa2c: 2a1f03e0     	mov	w0, wzr
   1fa30: a901feff     	stp	xzr, xzr, [x23, #0x18]
   1fa34: a900feff     	stp	xzr, xzr, [x23, #0x8]
   1fa38: 1400005a     	b	0x1fba0 <__qseecom_init_clk+0x20c>
   1fa3c: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fa3c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x68
   1fa40: f9400116     	ldr	x22, [x8]
		000000000001fa40:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0x68
   1fa44: aa1603e0     	mov	x0, x22
   1fa48: 94000000     	bl	0x1fa48 <__qseecom_init_clk+0xb4>
		000000000001fa48:  R_AARCH64_CALL26	clk_get
   1fa4c: b140041f     	cmn	x0, #0x1, lsl #12       // =0x1000
   1fa50: f9000ee0     	str	x0, [x23, #0x18]
   1fa54: 540003e8     	b.hi	0x1fad0 <__qseecom_init_clk+0x13c>
   1fa58: 90000018     	adrp	x24, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fa58:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x22c
   1fa5c: b9400301     	ldr	w1, [x24]
		000000000001fa5c:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x22c
   1fa60: 94000000     	bl	0x1fa60 <__qseecom_init_clk+0xcc>
		000000000001fa60:  R_AARCH64_CALL26	clk_set_rate
   1fa64: 35000440     	cbnz	w0, 0x1faec <__qseecom_init_clk+0x158>
   1fa68: aa1603e0     	mov	x0, x22
   1fa6c: aa1503e1     	mov	x1, x21
   1fa70: 94000000     	bl	0x1fa70 <__qseecom_init_clk+0xdc>
		000000000001fa70:  R_AARCH64_CALL26	clk_get
   1fa74: b13ffc1f     	cmn	x0, #0xfff
   1fa78: f90006e0     	str	x0, [x23, #0x8]
   1fa7c: 54000542     	b.hs	0x1fb24 <__qseecom_init_clk+0x190>
   1fa80: aa1603e0     	mov	x0, x22
   1fa84: aa1403e1     	mov	x1, x20
   1fa88: 94000000     	bl	0x1fa88 <__qseecom_init_clk+0xf4>
		000000000001fa88:  R_AARCH64_CALL26	clk_get
   1fa8c: b13ffc1f     	cmn	x0, #0xfff
   1fa90: f9000ae0     	str	x0, [x23, #0x10]
   1fa94: 54000582     	b.hs	0x1fb44 <__qseecom_init_clk+0x1b0>
   1fa98: aa1603e0     	mov	x0, x22
   1fa9c: aa1303e1     	mov	x1, x19
   1faa0: 94000000     	bl	0x1faa0 <__qseecom_init_clk+0x10c>
		000000000001faa0:  R_AARCH64_CALL26	clk_get
   1faa4: b13ffc1f     	cmn	x0, #0xfff
   1faa8: f90012e0     	str	x0, [x23, #0x20]
   1faac: 54000602     	b.hs	0x1fb6c <__qseecom_init_clk+0x1d8>
   1fab0: 2a1f03e0     	mov	w0, wzr
   1fab4: 1400003b     	b	0x1fba0 <__qseecom_init_clk+0x20c>
   1fab8: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fab8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x383d
   1fabc: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fabc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fac0: 91000000     	add	x0, x0, #0x0
		000000000001fac0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x383d
   1fac4: 91000021     	add	x1, x1, #0x0
		000000000001fac4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fac8: 94000000     	bl	0x1fac8 <__qseecom_init_clk+0x134>
		000000000001fac8:  R_AARCH64_CALL26	printk
   1facc: 14000034     	b	0x1fb9c <__qseecom_init_clk+0x208>
   1fad0: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fad0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0xd6b
   1fad4: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fad4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fad8: 91000000     	add	x0, x0, #0x0
		000000000001fad8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0xd6b
   1fadc: 91000021     	add	x1, x1, #0x0
		000000000001fadc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fae0: 94000000     	bl	0x1fae0 <__qseecom_init_clk+0x14c>
		000000000001fae0:  R_AARCH64_CALL26	printk
   1fae4: f9000eff     	str	xzr, [x23, #0x18]
   1fae8: 17ffffe0     	b	0x1fa68 <__qseecom_init_clk+0xd4>
   1faec: f9400ee0     	ldr	x0, [x23, #0x18]
   1faf0: 94000000     	bl	0x1faf0 <__qseecom_init_clk+0x15c>
		000000000001faf0:  R_AARCH64_CALL26	clk_put
   1faf4: f9000eff     	str	xzr, [x23, #0x18]
   1faf8: b9400308     	ldr	w8, [x24]
		000000000001faf8:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x22c
   1fafc: 529bd069     	mov	w9, #0xde83             // =56963
   1fb00: 72a86369     	movk	w9, #0x431b, lsl #16
   1fb04: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb04:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4c83
   1fb08: 9b097d08     	mul	x8, x8, x9
   1fb0c: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb0c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fb10: d372fd02     	lsr	x2, x8, #50
   1fb14: 91000000     	add	x0, x0, #0x0
		000000000001fb14:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4c83
   1fb18: 91000021     	add	x1, x1, #0x0
		000000000001fb18:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fb1c: 94000000     	bl	0x1fb1c <__qseecom_init_clk+0x188>
		000000000001fb1c:  R_AARCH64_CALL26	printk
   1fb20: 1400001f     	b	0x1fb9c <__qseecom_init_clk+0x208>
   1fb24: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb24:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x2d20
   1fb28: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb28:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fb2c: 91000000     	add	x0, x0, #0x0
		000000000001fb2c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x2d20
   1fb30: 91000021     	add	x1, x1, #0x0
		000000000001fb30:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fb34: 94000000     	bl	0x1fb34 <__qseecom_init_clk+0x1a0>
		000000000001fb34:  R_AARCH64_CALL26	printk
   1fb38: f9400ee0     	ldr	x0, [x23, #0x18]
   1fb3c: b50002e0     	cbnz	x0, 0x1fb98 <__qseecom_init_clk+0x204>
   1fb40: 14000017     	b	0x1fb9c <__qseecom_init_clk+0x208>
   1fb44: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb44:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x2335
   1fb48: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb48:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fb4c: 91000000     	add	x0, x0, #0x0
		000000000001fb4c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x2335
   1fb50: 91000021     	add	x1, x1, #0x0
		000000000001fb50:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fb54: 94000000     	bl	0x1fb54 <__qseecom_init_clk+0x1c0>
		000000000001fb54:  R_AARCH64_CALL26	printk
   1fb58: f9400ee0     	ldr	x0, [x23, #0x18]
   1fb5c: b4000040     	cbz	x0, 0x1fb64 <__qseecom_init_clk+0x1d0>
   1fb60: 94000000     	bl	0x1fb60 <__qseecom_init_clk+0x1cc>
		000000000001fb60:  R_AARCH64_CALL26	clk_put
   1fb64: f94006e0     	ldr	x0, [x23, #0x8]
   1fb68: 1400000c     	b	0x1fb98 <__qseecom_init_clk+0x204>
   1fb6c: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb6c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x2364
   1fb70: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fb70:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4a8e
   1fb74: 91000000     	add	x0, x0, #0x0
		000000000001fb74:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x2364
   1fb78: 91000021     	add	x1, x1, #0x0
		000000000001fb78:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4a8e
   1fb7c: 94000000     	bl	0x1fb7c <__qseecom_init_clk+0x1e8>
		000000000001fb7c:  R_AARCH64_CALL26	printk
   1fb80: f9400ee0     	ldr	x0, [x23, #0x18]
   1fb84: b4000040     	cbz	x0, 0x1fb8c <__qseecom_init_clk+0x1f8>
   1fb88: 94000000     	bl	0x1fb88 <__qseecom_init_clk+0x1f4>
		000000000001fb88:  R_AARCH64_CALL26	clk_put
   1fb8c: f94006e0     	ldr	x0, [x23, #0x8]
   1fb90: 94000000     	bl	0x1fb90 <__qseecom_init_clk+0x1fc>
		000000000001fb90:  R_AARCH64_CALL26	clk_put
   1fb94: f9400ae0     	ldr	x0, [x23, #0x10]
   1fb98: 94000000     	bl	0x1fb98 <__qseecom_init_clk+0x204>
		000000000001fb98:  R_AARCH64_CALL26	clk_put
   1fb9c: 12800080     	mov	w0, #-0x5               // =-5
   1fba0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
   1fba4: a94257f6     	ldp	x22, x21, [sp, #0x20]
   1fba8: a9415ff8     	ldp	x24, x23, [sp, #0x10]
   1fbac: a8c47bfd     	ldp	x29, x30, [sp], #0x40
   1fbb0: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1fbb4: d50323bf     	autiasp
   1fbb8: d65f03c0     	ret

000000000001fbbc <qseecom_scale_bus_bandwidth_timer_callback$a767cb2f422bfab5f6e4ce00c598d67b>:
   1fbbc: d503233f     	paciasp
   1fbc0: f800865e     	str	x30, [x18], #0x8
   1fbc4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
   1fbc8: 910003fd     	mov	x29, sp
   1fbcc: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fbcc:  R_AARCH64_ADR_PREL_PG_HI21	system_wq
   1fbd0: f9400101     	ldr	x1, [x8]
		000000000001fbd0:  R_AARCH64_LDST64_ABS_LO12_NC	system_wq
   1fbd4: 90000002     	adrp	x2, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fbd4:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x170
   1fbd8: 91000042     	add	x2, x2, #0x0
		000000000001fbd8:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x170
   1fbdc: 52800400     	mov	w0, #0x20               // =32
   1fbe0: 94000000     	bl	0x1fbe0 <qseecom_scale_bus_bandwidth_timer_callback$a767cb2f422bfab5f6e4ce00c598d67b+0x24>
		000000000001fbe0:  R_AARCH64_CALL26	queue_work_on
   1fbe4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
   1fbe8: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1fbec: d50323bf     	autiasp
   1fbf0: d65f03c0     	ret

000000000001fbf4 <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b>:
   1fbf4: d503233f     	paciasp
   1fbf8: f800865e     	str	x30, [x18], #0x8
   1fbfc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
   1fc00: f9000bf3     	str	x19, [sp, #0x10]
   1fc04: 910003fd     	mov	x29, sp
   1fc08: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc08:  R_AARCH64_ADR_PREL_PG_HI21	.data
   1fc0c: 91000000     	add	x0, x0, #0x0
		000000000001fc0c:  R_AARCH64_ADD_ABS_LO12_NC	.data
   1fc10: 94000000     	bl	0x1fc10 <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x1c>
		000000000001fc10:  R_AARCH64_CALL26	mutex_lock
   1fc14: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc14:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1fc18: 91000000     	add	x0, x0, #0x0
		000000000001fc18:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1fc1c: 94000000     	bl	0x1fc1c <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x28>
		000000000001fc1c:  R_AARCH64_CALL26	mutex_lock
   1fc20: 90000013     	adrp	x19, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc20:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x228
   1fc24: 39400268     	ldrb	w8, [x19]
		000000000001fc24:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x228
   1fc28: 34000068     	cbz	w8, 0x1fc34 <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x40>
   1fc2c: 2a1f03e0     	mov	w0, wzr
   1fc30: 94000000     	bl	0x1fc30 <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x3c>
		000000000001fc30:  R_AARCH64_CALL26	.text+0x1ab60
   1fc34: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc34:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1fc38: 91000000     	add	x0, x0, #0x0
		000000000001fc38:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1fc3c: 3900027f     	strb	wzr, [x19]
		000000000001fc3c:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x228
   1fc40: 94000000     	bl	0x1fc40 <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x4c>
		000000000001fc40:  R_AARCH64_CALL26	mutex_unlock
   1fc44: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc44:  R_AARCH64_ADR_PREL_PG_HI21	.data
   1fc48: 91000000     	add	x0, x0, #0x0
		000000000001fc48:  R_AARCH64_ADD_ABS_LO12_NC	.data
   1fc4c: 94000000     	bl	0x1fc4c <qseecom_bw_inactive_req_work$a767cb2f422bfab5f6e4ce00c598d67b+0x58>
		000000000001fc4c:  R_AARCH64_CALL26	mutex_unlock
   1fc50: f9400bf3     	ldr	x19, [sp, #0x10]
   1fc54: a8c27bfd     	ldp	x29, x30, [sp], #0x20
   1fc58: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1fc5c: d50323bf     	autiasp
   1fc60: d65f03c0     	ret

000000000001fc64 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b>:
   1fc64: d503233f     	paciasp
   1fc68: d102c3ff     	sub	sp, sp, #0xb0
   1fc6c: f800865e     	str	x30, [x18], #0x8
   1fc70: a9057bfd     	stp	x29, x30, [sp, #0x50]
   1fc74: a9066ffc     	stp	x28, x27, [sp, #0x60]
   1fc78: a90767fa     	stp	x26, x25, [sp, #0x70]
   1fc7c: a9085ff8     	stp	x24, x23, [sp, #0x80]
   1fc80: a90957f6     	stp	x22, x21, [sp, #0x90]
   1fc84: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
   1fc88: 910143fd     	add	x29, sp, #0x50
   1fc8c: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fc8c:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1fc90: f9400108     	ldr	x8, [x8]
		000000000001fc90:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1fc94: f81f83a8     	stur	x8, [x29, #-0x8]
   1fc98: 94000000     	bl	0x1fc98 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x34>
		000000000001fc98:  R_AARCH64_CALL26	kthread_should_stop
   1fc9c: 360002c0     	tbz	w0, #0x0, 0x1fcf4 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x90>
   1fca0: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fca0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1956
   1fca4: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fca4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0xb83
   1fca8: 91000000     	add	x0, x0, #0x0
		000000000001fca8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1956
   1fcac: 91000021     	add	x1, x1, #0x0
		000000000001fcac:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0xb83
   1fcb0: 94000000     	bl	0x1fcb0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4c>
		000000000001fcb0:  R_AARCH64_CALL26	printk
   1fcb4: 90000009     	adrp	x9, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fcb4:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1fcb8: f85f83a8     	ldur	x8, [x29, #-0x8]
   1fcbc: f9400129     	ldr	x9, [x9]
		000000000001fcbc:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1fcc0: eb08013f     	cmp	x9, x8
   1fcc4: 54002461     	b.ne	0x20150 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4ec>
   1fcc8: a9457bfd     	ldp	x29, x30, [sp, #0x50]
   1fccc: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
   1fcd0: a94957f6     	ldp	x22, x21, [sp, #0x90]
   1fcd4: a9485ff8     	ldp	x24, x23, [sp, #0x80]
   1fcd8: a94767fa     	ldp	x26, x25, [sp, #0x70]
   1fcdc: a9466ffc     	ldp	x28, x27, [sp, #0x60]
   1fce0: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1fce4: 2a1f03e0     	mov	w0, wzr
   1fce8: 9102c3ff     	add	sp, sp, #0xb0
   1fcec: d50323bf     	autiasp
   1fcf0: d65f03c0     	ret
   1fcf4: d2802014     	mov	x20, #0x100             // =256
   1fcf8: 9000001a     	adrp	x26, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fcf8:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x60
   1fcfc: 90000017     	adrp	x23, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fcfc:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   1fd00: 9000001c     	adrp	x28, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd00:  R_AARCH64_ADR_PREL_PG_HI21	.bss
   1fd04: 90000013     	adrp	x19, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd04:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2b0
   1fd08: f2fbd5b4     	movk	x20, #0xdead, lsl #48
   1fd0c: 9100035a     	add	x26, x26, #0x0
		000000000001fd0c:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x60
   1fd10: 910002f7     	add	x23, x23, #0x0
		000000000001fd10:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x280
   1fd14: 90000015     	adrp	x21, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd14:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   1fd18: 9100039c     	add	x28, x28, #0x0
		000000000001fd18:  R_AARCH64_ADD_ABS_LO12_NC	.bss
   1fd1c: 91000273     	add	x19, x19, #0x0
		000000000001fd1c:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2b0
   1fd20: 1400000f     	b	0x1fd5c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xf8>
   1fd24: aa1a03e0     	mov	x0, x26
   1fd28: 94000000     	bl	0x1fd28 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xc4>
		000000000001fd28:  R_AARCH64_CALL26	mutex_unlock
   1fd2c: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd2c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x290
   1fd30: 52800021     	mov	w1, #0x1                // =1
   1fd34: 52800022     	mov	w2, #0x1                // =1
   1fd38: 91000000     	add	x0, x0, #0x0
		000000000001fd38:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x290
   1fd3c: aa1f03e3     	mov	x3, xzr
   1fd40: 94000000     	bl	0x1fd40 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xdc>
		000000000001fd40:  R_AARCH64_CALL26	__wake_up
   1fd44: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd44:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2c8
   1fd48: b900011f     	str	wzr, [x8]
		000000000001fd48:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x2c8
   1fd4c: 94000000     	bl	0x1fd4c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xe8>
		000000000001fd4c:  R_AARCH64_CALL26	kthread_should_stop
   1fd50: 90000013     	adrp	x19, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd50:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2b0
   1fd54: 91000273     	add	x19, x19, #0x0
		000000000001fd54:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2b0
   1fd58: 3707fa40     	tbnz	w0, #0x0, 0x1fca0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3c>
   1fd5c: 90000008     	adrp	x8, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fd5c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2c8
   1fd60: 91000108     	add	x8, x8, #0x0
		000000000001fd60:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2c8
   1fd64: 88dffd08     	ldar	w8, [x8]
   1fd68: 7100051f     	cmp	w8, #0x1
   1fd6c: 54000380     	b.eq	0x1fddc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x178>
   1fd70: 910003e0     	mov	x0, sp
   1fd74: 2a1f03e1     	mov	w1, wzr
   1fd78: a901ffff     	stp	xzr, xzr, [sp, #0x18]
   1fd7c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
   1fd80: f90003ff     	str	xzr, [sp]
   1fd84: 94000000     	bl	0x1fd84 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x120>
		000000000001fd84:  R_AARCH64_CALL26	init_wait_entry
   1fd88: 910003e1     	mov	x1, sp
   1fd8c: 52800022     	mov	w2, #0x1                // =1
   1fd90: aa1303e0     	mov	x0, x19
   1fd94: 94000000     	bl	0x1fd94 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x130>
		000000000001fd94:  R_AARCH64_CALL26	prepare_to_wait_event
   1fd98: 91006268     	add	x8, x19, #0x18
   1fd9c: 88dffd08     	ldar	w8, [x8]
   1fda0: 7100051f     	cmp	w8, #0x1
   1fda4: 54000160     	b.eq	0x1fdd0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x16c>
   1fda8: b50001a0     	cbnz	x0, 0x1fddc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x178>
   1fdac: 94000000     	bl	0x1fdac <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x148>
		000000000001fdac:  R_AARCH64_CALL26	schedule
   1fdb0: 910003e1     	mov	x1, sp
   1fdb4: 52800022     	mov	w2, #0x1                // =1
   1fdb8: aa1303e0     	mov	x0, x19
   1fdbc: 94000000     	bl	0x1fdbc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x158>
		000000000001fdbc:  R_AARCH64_CALL26	prepare_to_wait_event
   1fdc0: 91006268     	add	x8, x19, #0x18
   1fdc4: 88dffd08     	ldar	w8, [x8]
   1fdc8: 7100051f     	cmp	w8, #0x1
   1fdcc: 54fffee1     	b.ne	0x1fda8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x144>
   1fdd0: 910003e1     	mov	x1, sp
   1fdd4: aa1303e0     	mov	x0, x19
   1fdd8: 94000000     	bl	0x1fdd8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x174>
		000000000001fdd8:  R_AARCH64_CALL26	finish_wait
   1fddc: aa1a03e0     	mov	x0, x26
   1fde0: 94000000     	bl	0x1fde0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x17c>
		000000000001fde0:  R_AARCH64_CALL26	mutex_lock
   1fde4: c8dffee8     	ldar	x8, [x23]
   1fde8: 14000006     	b	0x1fe00 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x19c>
   1fdec: 91008a88     	add	x8, x20, #0x22
   1fdf0: aa1b03e0     	mov	x0, x27
   1fdf4: a9002374     	stp	x20, x8, [x27]
   1fdf8: 94000000     	bl	0x1fdf8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x194>
		000000000001fdf8:  R_AARCH64_CALL26	kfree_sensitive
   1fdfc: c8dffee8     	ldar	x8, [x23]
   1fe00: eb17011f     	cmp	x8, x23
   1fe04: 54fff900     	b.eq	0x1fd24 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xc0>
   1fe08: f94002bb     	ldr	x27, [x21]
		000000000001fe08:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0x280
   1fe0c: b400139b     	cbz	x27, 0x2007c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x418>
   1fe10: f9400b73     	ldr	x19, [x27, #0x10]
   1fe14: b4001353     	cbz	x19, 0x2007c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x418>
   1fe18: 39403668     	ldrb	w8, [x19, #0xd]
   1fe1c: 340015e8     	cbz	w8, 0x200d8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x474>
   1fe20: f9400399     	ldr	x25, [x28]
   1fe24: b9400a62     	ldr	w2, [x19, #0x8]
   1fe28: 52800029     	mov	w9, #0x1                // =1
   1fe2c: eb1c033f     	cmp	x25, x28
   1fe30: 540000e0     	b.eq	0x1fe4c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1e8>
   1fe34: b9401328     	ldr	w8, [x25, #0x10]
   1fe38: 6b02011f     	cmp	w8, w2
   1fe3c: 54000080     	b.eq	0x1fe4c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1e8>
   1fe40: f9400339     	ldr	x25, [x25]
   1fe44: eb1c033f     	cmp	x25, x28
   1fe48: 54ffff61     	b.ne	0x1fe34 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1d0>
   1fe4c: b4001279     	cbz	x25, 0x20098 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x434>
   1fe50: b9401328     	ldr	w8, [x25, #0x10]
   1fe54: 6b02011f     	cmp	w8, w2
   1fe58: 54001201     	b.ne	0x20098 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x434>
   1fe5c: f81f03bf     	stur	xzr, [x29, #-0x10]
   1fe60: f802c3ff     	stur	xzr, [sp, #0x2c]
   1fe64: b9400a68     	ldr	w8, [x19, #0x8]
   1fe68: 528000aa     	mov	w10, #0x5               // =5
   1fe6c: aa1a03e0     	mov	x0, x26
   1fe70: b9002be9     	str	w9, [sp, #0x28]
   1fe74: 293d23aa     	stp	w10, w8, [x29, #-0x18]
   1fe78: 94000000     	bl	0x1fe78 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x214>
		000000000001fe78:  R_AARCH64_CALL26	mutex_unlock
   1fe7c: aa1a03f8     	mov	x24, x26
   1fe80: 9000001a     	adrp	x26, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001fe80:  R_AARCH64_ADR_PREL_PG_HI21	.data
   1fe84: 9100035a     	add	x26, x26, #0x0
		000000000001fe84:  R_AARCH64_ADD_ABS_LO12_NC	.data
   1fe88: aa1a03e0     	mov	x0, x26
   1fe8c: 94000000     	bl	0x1fe8c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x228>
		000000000001fe8c:  R_AARCH64_CALL26	mutex_lock
   1fe90: 52804040     	mov	w0, #0x202              // =514
   1fe94: 72a64000     	movk	w0, #0x3200, lsl #16
   1fe98: 94000000     	bl	0x1fe98 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x234>
		000000000001fe98:  R_AARCH64_CALL26	.text+0x198c8
   1fe9c: d10063a2     	sub	x2, x29, #0x18
   1fea0: 9100a3e3     	add	x3, sp, #0x28
   1fea4: 52801f80     	mov	w0, #0xfc               // =252
   1fea8: 52800021     	mov	w1, #0x1                // =1
   1feac: 94000000     	bl	0x1feac <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x248>
		000000000001feac:  R_AARCH64_CALL26	.text+0x17a08
   1feb0: 2a0003f6     	mov	w22, w0
   1feb4: aa1a03e0     	mov	x0, x26
   1feb8: aa1803fa     	mov	x26, x24
   1febc: 94000000     	bl	0x1febc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x258>
		000000000001febc:  R_AARCH64_CALL26	mutex_unlock
   1fec0: aa1803e0     	mov	x0, x24
   1fec4: 94000000     	bl	0x1fec4 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x260>
		000000000001fec4:  R_AARCH64_CALL26	mutex_lock
   1fec8: 350012d6     	cbnz	w22, 0x20120 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4bc>
   1fecc: b9402be2     	ldr	w2, [sp, #0x28]
   1fed0: 35000f42     	cbnz	w2, 0x200b8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x454>
   1fed4: 9106e268     	add	x8, x19, #0x1b8
   1fed8: 88dffd08     	ldar	w8, [x8]
   1fedc: 7100091f     	cmp	w8, #0x2
   1fee0: 540005cb     	b.lt	0x1ff98 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x334>
   1fee4: 2a1f03f8     	mov	w24, wzr
   1fee8: 91068276     	add	x22, x19, #0x1a0
   1feec: 14000007     	b	0x1ff08 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2a4>
   1fef0: 910003e1     	mov	x1, sp
   1fef4: aa1603e0     	mov	x0, x22
   1fef8: 94000000     	bl	0x1fef8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x294>
		000000000001fef8:  R_AARCH64_CALL26	finish_wait
   1fefc: 88dffee8     	ldar	w8, [x23]
   1ff00: 7100051f     	cmp	w8, #0x1
   1ff04: 540004cd     	b.le	0x1ff9c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x338>
   1ff08: 9106e277     	add	x23, x19, #0x1b8
   1ff0c: 88dffee8     	ldar	w8, [x23]
   1ff10: 7100091f     	cmp	w8, #0x2
   1ff14: 54ffff4b     	b.lt	0x1fefc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x298>
   1ff18: 910003e0     	mov	x0, sp
   1ff1c: 2a1f03e1     	mov	w1, wzr
   1ff20: a901ffff     	stp	xzr, xzr, [sp, #0x18]
   1ff24: a900ffff     	stp	xzr, xzr, [sp, #0x8]
   1ff28: f90003ff     	str	xzr, [sp]
   1ff2c: 94000000     	bl	0x1ff2c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2c8>
		000000000001ff2c:  R_AARCH64_CALL26	init_wait_entry
   1ff30: 910003e1     	mov	x1, sp
   1ff34: 52800022     	mov	w2, #0x1                // =1
   1ff38: aa1603e0     	mov	x0, x22
   1ff3c: 94000000     	bl	0x1ff3c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2d8>
		000000000001ff3c:  R_AARCH64_CALL26	prepare_to_wait_event
   1ff40: 88dffee8     	ldar	w8, [x23]
   1ff44: 7100091f     	cmp	w8, #0x2
   1ff48: 54fffd4b     	b.lt	0x1fef0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x28c>
   1ff4c: b5000160     	cbnz	x0, 0x1ff78 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x314>
   1ff50: 94000000     	bl	0x1ff50 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2ec>
		000000000001ff50:  R_AARCH64_CALL26	schedule
   1ff54: 910003e1     	mov	x1, sp
   1ff58: 52800022     	mov	w2, #0x1                // =1
   1ff5c: aa1603e0     	mov	x0, x22
   1ff60: 94000000     	bl	0x1ff60 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2fc>
		000000000001ff60:  R_AARCH64_CALL26	prepare_to_wait_event
   1ff64: 9106e268     	add	x8, x19, #0x1b8
   1ff68: 88dffd08     	ldar	w8, [x8]
   1ff6c: 7100051f     	cmp	w8, #0x1
   1ff70: 54fffeec     	b.gt	0x1ff4c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x2e8>
   1ff74: 17ffffdf     	b	0x1fef0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x28c>
   1ff78: 34fffc20     	cbz	w0, 0x1fefc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x298>
   1ff7c: 90000000     	adrp	x0, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001ff7c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4e34
   1ff80: 90000001     	adrp	x1, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001ff80:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1716
   1ff84: 91000000     	add	x0, x0, #0x0
		000000000001ff84:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4e34
   1ff88: 91000021     	add	x1, x1, #0x0
		000000000001ff88:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1716
   1ff8c: 94000000     	bl	0x1ff8c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x328>
		000000000001ff8c:  R_AARCH64_CALL26	printk
   1ff90: 12803ff8     	mov	w24, #-0x200            // =-512
   1ff94: 17ffffda     	b	0x1fefc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x298>
   1ff98: 2a1f03f8     	mov	w24, wzr
   1ff9c: aa1903f4     	mov	x20, x25
   1ffa0: f8430e96     	ldr	x22, [x20, #0x30]!
   1ffa4: 90000017     	adrp	x23, 0x1f000 <qseecom_remove$a767cb2f422bfab5f6e4ce00c598d67b+0x318>
		000000000001ffa4:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   1ffa8: 910002f7     	add	x23, x23, #0x0
		000000000001ffa8:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x280
   1ffac: b40003d6     	cbz	x22, 0x20024 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3c0>
   1ffb0: aa1703fc     	mov	x28, x23
   1ffb4: f9401f37     	ldr	x23, [x25, #0x38]
   1ffb8: aa1a03f5     	mov	x21, x26
   1ffbc: b4000277     	cbz	x23, 0x20008 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3a4>
   1ffc0: f9402721     	ldr	x1, [x25, #0x48]
   1ffc4: b4000221     	cbz	x1, 0x20008 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3a4>
   1ffc8: f940233a     	ldr	x26, [x25, #0x40]
   1ffcc: b40001fa     	cbz	x26, 0x20008 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3a4>
   1ffd0: aa1603e0     	mov	x0, x22
   1ffd4: 94000000     	bl	0x1ffd4 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x370>
		000000000001ffd4:  R_AARCH64_CALL26	dma_buf_vunmap
   1ffd8: aa1603e0     	mov	x0, x22
   1ffdc: 2a1f03e1     	mov	w1, wzr
   1ffe0: 94000000     	bl	0x1ffe0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x37c>
		000000000001ffe0:  R_AARCH64_CALL26	dma_buf_end_cpu_access
   1ffe4: aa1703e0     	mov	x0, x23
   1ffe8: aa1a03e1     	mov	x1, x26
   1ffec: 2a1f03e2     	mov	w2, wzr
   1fff0: 94000000     	bl	0x1fff0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x38c>
		000000000001fff0:  R_AARCH64_CALL26	dma_buf_unmap_attachment
   1fff4: aa1603e0     	mov	x0, x22
   1fff8: aa1703e1     	mov	x1, x23
   1fffc: 94000000     	bl	0x1fffc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x398>
		000000000001fffc:  R_AARCH64_CALL26	dma_buf_detach
   20000: aa1603e0     	mov	x0, x22
   20004: 94000000     	bl	0x20004 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3a0>
		0000000000020004:  R_AARCH64_CALL26	dma_buf_put
   20008: aa1c03f7     	mov	x23, x28
   2000c: 9000001c     	adrp	x28, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		000000000002000c:  R_AARCH64_ADR_PREL_PG_HI21	.bss
   20010: aa1503fa     	mov	x26, x21
   20014: 90000015     	adrp	x21, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020014:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   20018: 9100039c     	add	x28, x28, #0x0
		0000000000020018:  R_AARCH64_ADD_ABS_LO12_NC	.bss
   2001c: a900fe9f     	stp	xzr, xzr, [x20, #0x8]
   20020: f900029f     	str	xzr, [x20]
   20024: 9102a320     	add	x0, x25, #0xa8
   20028: 94000000     	bl	0x20028 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3c4>
		0000000000020028:  R_AARCH64_CALL26	qtee_shmbridge_free_shm
   2002c: aa1903e0     	mov	x0, x25
   20030: 94000000     	bl	0x20030 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3cc>
		0000000000020030:  R_AARCH64_CALL26	__list_del_entry_valid
   20034: 36000080     	tbz	w0, #0x0, 0x20044 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3e0>
   20038: a9402329     	ldp	x9, x8, [x25]
   2003c: f9000528     	str	x8, [x9, #0x8]
   20040: f9000109     	str	x9, [x8]
   20044: d2802014     	mov	x20, #0x100             // =256
   20048: f2fbd5b4     	movk	x20, #0xdead, lsl #48
   2004c: 91008a88     	add	x8, x20, #0x22
   20050: aa1903e0     	mov	x0, x25
   20054: a9002334     	stp	x20, x8, [x25]
   20058: 94000000     	bl	0x20058 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3f4>
		0000000000020058:  R_AARCH64_CALL26	kfree_sensitive
   2005c: 52800028     	mov	w8, #0x1                // =1
   20060: 39066268     	strb	w8, [x19, #0x198]
   20064: 35000718     	cbnz	w24, 0x20144 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4e0>
   20068: f9400b68     	ldr	x8, [x27, #0x10]
   2006c: 91074100     	add	x0, x8, #0x1d0
   20070: 94000000     	bl	0x20070 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x40c>
		0000000000020070:  R_AARCH64_CALL26	qtee_shmbridge_free_shm
   20074: f9400b60     	ldr	x0, [x27, #0x10]
   20078: 94000000     	bl	0x20078 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x414>
		0000000000020078:  R_AARCH64_CALL26	kfree_sensitive
   2007c: aa1b03e0     	mov	x0, x27
   20080: 94000000     	bl	0x20080 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x41c>
		0000000000020080:  R_AARCH64_CALL26	__list_del_entry_valid
   20084: 3607eb40     	tbz	w0, #0x0, 0x1fdec <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x188>
   20088: a9402369     	ldp	x9, x8, [x27]
   2008c: f9000528     	str	x8, [x9, #0x8]
   20090: f9000109     	str	x9, [x8]
   20094: 17ffff56     	b	0x1fdec <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x188>
   20098: 90000000     	adrp	x0, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020098:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x31ee
   2009c: 90000001     	adrp	x1, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		000000000002009c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x16e9
   200a0: 91000000     	add	x0, x0, #0x0
		00000000000200a0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x31ee
   200a4: 91000021     	add	x1, x1, #0x0
		00000000000200a4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x16e9
   200a8: 94000000     	bl	0x200a8 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x444>
		00000000000200a8:  R_AARCH64_CALL26	printk
   200ac: 90000017     	adrp	x23, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000200ac:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   200b0: 910002f7     	add	x23, x23, #0x0
		00000000000200b0:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x280
   200b4: 17ffffed     	b	0x20068 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x404>
   200b8: b9400a63     	ldr	w3, [x19, #0x8]
   200bc: 90000000     	adrp	x0, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000200bc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x3212
   200c0: 90000001     	adrp	x1, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000200c0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1716
   200c4: 91000000     	add	x0, x0, #0x0
		00000000000200c4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x3212
   200c8: 91000021     	add	x1, x1, #0x0
		00000000000200c8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1716
   200cc: 94000000     	bl	0x200cc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x468>
		00000000000200cc:  R_AARCH64_CALL26	printk
   200d0: 12800018     	mov	w24, #-0x1              // =-1
   200d4: 17ffffb2     	b	0x1ff9c <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x338>
   200d8: aa1b03e0     	mov	x0, x27
   200dc: 94000000     	bl	0x200dc <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x478>
		00000000000200dc:  R_AARCH64_CALL26	__list_del_entry_valid
   200e0: 36000080     	tbz	w0, #0x0, 0x200f0 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x48c>
   200e4: a9402369     	ldp	x9, x8, [x27]
   200e8: f9000528     	str	x8, [x9, #0x8]
   200ec: f9000109     	str	x9, [x8]
   200f0: 91008a88     	add	x8, x20, #0x22
   200f4: a9002374     	stp	x20, x8, [x27]
   200f8: f94006f6     	ldr	x22, [x23, #0x8]
   200fc: aa1b03e0     	mov	x0, x27
   20100: aa1703e2     	mov	x2, x23
   20104: aa1603e1     	mov	x1, x22
   20108: 94000000     	bl	0x20108 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4a4>
		0000000000020108:  R_AARCH64_CALL26	__list_add_valid
   2010c: 3607e0c0     	tbz	w0, #0x0, 0x1fd24 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xc0>
   20110: f90006fb     	str	x27, [x23, #0x8]
   20114: a9005b77     	stp	x23, x22, [x27]
   20118: f90002db     	str	x27, [x22]
   2011c: 17ffff02     	b	0x1fd24 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xc0>
   20120: b9400a63     	ldr	w3, [x19, #0x8]
   20124: 90000000     	adrp	x0, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020124:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4aa1
   20128: 90000001     	adrp	x1, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020128:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1716
   2012c: 91000000     	add	x0, x0, #0x0
		000000000002012c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4aa1
   20130: 91000021     	add	x1, x1, #0x0
		0000000000020130:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1716
   20134: 2a1603e2     	mov	w2, w22
   20138: 94000000     	bl	0x20138 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4d4>
		0000000000020138:  R_AARCH64_CALL26	printk
   2013c: 90000017     	adrp	x23, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		000000000002013c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x280
   20140: 910002f7     	add	x23, x23, #0x0
		0000000000020140:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x280
   20144: aa1a03e0     	mov	x0, x26
   20148: 94000000     	bl	0x20148 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4e4>
		0000000000020148:  R_AARCH64_CALL26	mutex_unlock
   2014c: 17fffefe     	b	0x1fd44 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xe0>
   20150: 94000000     	bl	0x20150 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4ec>
		0000000000020150:  R_AARCH64_CALL26	__stack_chk_fail
   20154: b8bfc108     	ldapr	w8, [x8]
   20158: b8bfc108     	ldapr	w8, [x8]
   2015c: b8bfc108     	ldapr	w8, [x8]
   20160: f8bfc2e8     	ldapr	x8, [x23]
   20164: f8bfc2e8     	ldapr	x8, [x23]
   20168: b8bfc108     	ldapr	w8, [x8]
   2016c: b8bfc2e8     	ldapr	w8, [x23]
   20170: b8bfc2e8     	ldapr	w8, [x23]
   20174: b8bfc2e8     	ldapr	w8, [x23]
   20178: b8bfc108     	ldapr	w8, [x8]

000000000002017c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b>:
   2017c: d503233f     	paciasp
   20180: d10243ff     	sub	sp, sp, #0x90
   20184: f800865e     	str	x30, [x18], #0x8
   20188: a9037bfd     	stp	x29, x30, [sp, #0x30]
   2018c: a9046ffc     	stp	x28, x27, [sp, #0x40]
   20190: a90567fa     	stp	x26, x25, [sp, #0x50]
   20194: a9065ff8     	stp	x24, x23, [sp, #0x60]
   20198: a90757f6     	stp	x22, x21, [sp, #0x70]
   2019c: a9084ff4     	stp	x20, x19, [sp, #0x80]
   201a0: 9100c3fd     	add	x29, sp, #0x30
   201a4: 90000008     	adrp	x8, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000201a4:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   201a8: f9400108     	ldr	x8, [x8]
		00000000000201a8:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   201ac: f81f83a8     	stur	x8, [x29, #-0x8]
   201b0: 94000000     	bl	0x201b0 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x34>
		00000000000201b0:  R_AARCH64_CALL26	kthread_should_stop
   201b4: 360002c0     	tbz	w0, #0x0, 0x2020c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x90>
   201b8: 90000000     	adrp	x0, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000201b8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0xde5
   201bc: 90000001     	adrp	x1, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000201bc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x198d
   201c0: 91000000     	add	x0, x0, #0x0
		00000000000201c0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0xde5
   201c4: 91000021     	add	x1, x1, #0x0
		00000000000201c4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x198d
   201c8: 94000000     	bl	0x201c8 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x4c>
		00000000000201c8:  R_AARCH64_CALL26	printk
   201cc: 90000009     	adrp	x9, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		00000000000201cc:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   201d0: f85f83a8     	ldur	x8, [x29, #-0x8]
   201d4: f9400129     	ldr	x9, [x9]
		00000000000201d4:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   201d8: eb08013f     	cmp	x9, x8
   201dc: 54000de1     	b.ne	0x20398 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x21c>
   201e0: a9437bfd     	ldp	x29, x30, [sp, #0x30]
   201e4: a9484ff4     	ldp	x20, x19, [sp, #0x80]
   201e8: a94757f6     	ldp	x22, x21, [sp, #0x70]
   201ec: a9465ff8     	ldp	x24, x23, [sp, #0x60]
   201f0: a94567fa     	ldp	x26, x25, [sp, #0x50]
   201f4: a9446ffc     	ldp	x28, x27, [sp, #0x40]
   201f8: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   201fc: 2a1f03e0     	mov	w0, wzr
   20200: 910243ff     	add	sp, sp, #0x90
   20204: d50323bf     	autiasp
   20208: d65f03c0     	ret
   2020c: d2802019     	mov	x25, #0x100             // =256
   20210: 9000001a     	adrp	x26, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020210:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x300
   20214: 90000013     	adrp	x19, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020214:  R_AARCH64_ADR_PREL_PG_HI21	.data+0xd0
   20218: 9000001b     	adrp	x27, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020218:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2d0
   2021c: 90000014     	adrp	x20, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		000000000002021c:  R_AARCH64_ADR_PREL_PG_HI21	.data
   20220: 90000016     	adrp	x22, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020220:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x47ed
   20224: 90000017     	adrp	x23, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020224:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2e8
   20228: f2fbd5b9     	movk	x25, #0xdead, lsl #48
   2022c: 9100035a     	add	x26, x26, #0x0
		000000000002022c:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x300
   20230: 91000273     	add	x19, x19, #0x0
		0000000000020230:  R_AARCH64_ADD_ABS_LO12_NC	.data+0xd0
   20234: 9100037b     	add	x27, x27, #0x0
		0000000000020234:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2d0
   20238: 9000001c     	adrp	x28, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020238:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x300
   2023c: 90000015     	adrp	x21, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		000000000002023c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x2d0
   20240: 91000294     	add	x20, x20, #0x0
		0000000000020240:  R_AARCH64_ADD_ABS_LO12_NC	.data
   20244: 910002d6     	add	x22, x22, #0x0
		0000000000020244:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x47ed
   20248: 910002f7     	add	x23, x23, #0x0
		0000000000020248:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x2e8
   2024c: 14000006     	b	0x20264 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xe8>
   20250: aa1303e0     	mov	x0, x19
   20254: 94000000     	bl	0x20254 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xd8>
		0000000000020254:  R_AARCH64_CALL26	mutex_unlock
   20258: b900039f     	str	wzr, [x28]
		0000000000020258:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x300
   2025c: 94000000     	bl	0x2025c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xe0>
		000000000002025c:  R_AARCH64_CALL26	kthread_should_stop
   20260: 3707fac0     	tbnz	w0, #0x0, 0x201b8 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x3c>
   20264: 88dfff48     	ldar	w8, [x26]
   20268: 7100051f     	cmp	w8, #0x1
   2026c: 54000380     	b.eq	0x202dc <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x160>
   20270: 910003e0     	mov	x0, sp
   20274: 2a1f03e1     	mov	w1, wzr
   20278: a901ffff     	stp	xzr, xzr, [sp, #0x18]
   2027c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
   20280: f90003ff     	str	xzr, [sp]
   20284: 94000000     	bl	0x20284 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x108>
		0000000000020284:  R_AARCH64_CALL26	init_wait_entry
   20288: 910003e1     	mov	x1, sp
   2028c: 52800022     	mov	w2, #0x1                // =1
   20290: aa1703e0     	mov	x0, x23
   20294: 94000000     	bl	0x20294 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x118>
		0000000000020294:  R_AARCH64_CALL26	prepare_to_wait_event
   20298: 910062e8     	add	x8, x23, #0x18
   2029c: 88dffd08     	ldar	w8, [x8]
   202a0: 7100051f     	cmp	w8, #0x1
   202a4: 54000160     	b.eq	0x202d0 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x154>
   202a8: b50001a0     	cbnz	x0, 0x202dc <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x160>
   202ac: 94000000     	bl	0x202ac <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x130>
		00000000000202ac:  R_AARCH64_CALL26	schedule
   202b0: 910003e1     	mov	x1, sp
   202b4: 52800022     	mov	w2, #0x1                // =1
   202b8: aa1703e0     	mov	x0, x23
   202bc: 94000000     	bl	0x202bc <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x140>
		00000000000202bc:  R_AARCH64_CALL26	prepare_to_wait_event
   202c0: 910062e8     	add	x8, x23, #0x18
   202c4: 88dffd08     	ldar	w8, [x8]
   202c8: 7100051f     	cmp	w8, #0x1
   202cc: 54fffee1     	b.ne	0x202a8 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x12c>
   202d0: 910003e1     	mov	x1, sp
   202d4: aa1703e0     	mov	x0, x23
   202d8: 94000000     	bl	0x202d8 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x15c>
		00000000000202d8:  R_AARCH64_CALL26	finish_wait
   202dc: aa1303e0     	mov	x0, x19
   202e0: 94000000     	bl	0x202e0 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x164>
		00000000000202e0:  R_AARCH64_CALL26	mutex_lock
   202e4: c8dfff68     	ldar	x8, [x27]
   202e8: 14000006     	b	0x20300 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x184>
   202ec: 91008b28     	add	x8, x25, #0x22
   202f0: aa1803e0     	mov	x0, x24
   202f4: a9002319     	stp	x25, x8, [x24]
   202f8: 94000000     	bl	0x202f8 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x17c>
		00000000000202f8:  R_AARCH64_CALL26	kfree_sensitive
   202fc: c8dfff68     	ldar	x8, [x27]
   20300: eb1b011f     	cmp	x8, x27
   20304: 54fffa60     	b.eq	0x20250 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0xd4>
   20308: f94002b8     	ldr	x24, [x21]
		0000000000020308:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0x2d0
   2030c: b4000298     	cbz	x24, 0x2035c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1e0>
   20310: f9400b08     	ldr	x8, [x24, #0x10]
   20314: b4000248     	cbz	x8, 0x2035c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1e0>
   20318: aa1303e0     	mov	x0, x19
   2031c: 94000000     	bl	0x2031c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1a0>
		000000000002031c:  R_AARCH64_CALL26	mutex_unlock
   20320: aa1403e0     	mov	x0, x20
   20324: 94000000     	bl	0x20324 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1a8>
		0000000000020324:  R_AARCH64_CALL26	mutex_lock
   20328: f9400b00     	ldr	x0, [x24, #0x10]
   2032c: 52800021     	mov	w1, #0x1                // =1
   20330: 94000000     	bl	0x20330 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1b4>
		0000000000020330:  R_AARCH64_CALL26	.text+0xfa84
   20334: 35000220     	cbnz	w0, 0x20378 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1fc>
   20338: aa1403e0     	mov	x0, x20
   2033c: 94000000     	bl	0x2033c <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1c0>
		000000000002033c:  R_AARCH64_CALL26	mutex_unlock
   20340: aa1303e0     	mov	x0, x19
   20344: 94000000     	bl	0x20344 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1c8>
		0000000000020344:  R_AARCH64_CALL26	mutex_lock
   20348: f9400b08     	ldr	x8, [x24, #0x10]
   2034c: 91074100     	add	x0, x8, #0x1d0
   20350: 94000000     	bl	0x20350 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1d4>
		0000000000020350:  R_AARCH64_CALL26	qtee_shmbridge_free_shm
   20354: f9400b00     	ldr	x0, [x24, #0x10]
   20358: 94000000     	bl	0x20358 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1dc>
		0000000000020358:  R_AARCH64_CALL26	kfree_sensitive
   2035c: aa1803e0     	mov	x0, x24
   20360: 94000000     	bl	0x20360 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1e4>
		0000000000020360:  R_AARCH64_CALL26	__list_del_entry_valid
   20364: 3607fc40     	tbz	w0, #0x0, 0x202ec <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x170>
   20368: a9402309     	ldp	x9, x8, [x24]
   2036c: f9000528     	str	x8, [x9, #0x8]
   20370: f9000109     	str	x9, [x8]
   20374: 17ffffde     	b	0x202ec <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x170>
   20378: f9400b08     	ldr	x8, [x24, #0x10]
   2037c: 2a0003e3     	mov	w3, w0
   20380: 90000000     	adrp	x0, 0x20000 <__qseecom_unregister_listener_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x39c>
		0000000000020380:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x34d9
   20384: 91000000     	add	x0, x0, #0x0
		0000000000020384:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x34d9
   20388: b9400902     	ldr	w2, [x8, #0x8]
   2038c: aa1603e1     	mov	x1, x22
   20390: 94000000     	bl	0x20390 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x214>
		0000000000020390:  R_AARCH64_CALL26	printk
   20394: 17ffffe9     	b	0x20338 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x1bc>
   20398: 94000000     	bl	0x20398 <__qseecom_unload_app_kthread_func$a767cb2f422bfab5f6e4ce00c598d67b+0x21c>
		0000000000020398:  R_AARCH64_CALL26	__stack_chk_fail
   2039c: b8bfc348     	ldapr	w8, [x26]
   203a0: b8bfc108     	ldapr	w8, [x8]
   203a4: b8bfc108     	ldapr	w8, [x8]
   203a8: f8bfc368     	ldapr	x8, [x27]
   203ac: f8bfc368     	ldapr	x8, [x27]

00000000000203b0 <qseecom_process_listener_from_smcinvoke.cfi_jt>:
   203b0: d503245f     	bti	c
   203b4: 14000000     	b	0x203b4 <qseecom_process_listener_from_smcinvoke.cfi_jt+0x4>
		00000000000203b4:  R_AARCH64_JUMP26	qseecom_process_listener_from_smcinvoke

00000000000203b8 <qseecom_shutdown_app.cfi_jt>:
   203b8: d503245f     	bti	c
   203bc: 14000000     	b	0x203bc <qseecom_shutdown_app.cfi_jt+0x4>
		00000000000203bc:  R_AARCH64_JUMP26	qseecom_shutdown_app

00000000000203c0 <cleanup_module.cfi_jt>:
   203c0: d503245f     	bti	c
   203c4: 14000000     	b	0x203c4 <cleanup_module.cfi_jt+0x4>
		00000000000203c4:  R_AARCH64_JUMP26	cleanup_module

00000000000203c8 <init_module.cfi_jt>:
   203c8: d503245f     	bti	c
   203cc: 14000000     	b	0x203cc <init_module.cfi_jt+0x4>
		00000000000203cc:  R_AARCH64_JUMP26	init_module

00000000000203d0 <qseecom_scale_bus_bandwidth_timer_callback$a767cb2f422bfab5f6e4ce00c598d67b.cfi_jt>:
   203d0: d503245f     	bti	c
   203d4: 14000000     	b	0x203d4 <qseecom_scale_bus_bandwidth_timer_callback$a767cb2f422bfab5f6e4ce00c598d67b.cfi_jt+0x4>
		00000000000203d4:  R_AARCH64_JUMP26	qseecom_scale_bus_bandwidth_timer_callback$a767cb2f422bfab5f6e4ce00c598d67b

00000000000203d8 <qseecom_suspend$a767cb2f422bfab5f6e4ce00c598d67b.cfi_jt>:
   203d8: d503245f     	bti	c
   203dc: 14000000     	b	0x203dc <qseecom_suspend$a767cb2f422bfab5f6e4ce00c598d67b.cfi_jt+0x4>
		00000000000203dc:  R_AARCH64_JUMP26	qseecom_suspend$a767cb2f422bfab5f6e4ce00c598d67b
