
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/stock/dlkm-files/qseecom-mod.ko:	file format elf64-littleaarch64

Disassembly of section .text:

000000000001a704 <__qseecom_process_reentrancy_blocked_on_listener>:
   1a704: d503233f     	paciasp
   1a708: d104c3ff     	sub	sp, sp, #0x130
   1a70c: f800865e     	str	x30, [x18], #0x8
   1a710: a90d7bfd     	stp	x29, x30, [sp, #0xd0]
   1a714: a90e6ffc     	stp	x28, x27, [sp, #0xe0]
   1a718: a90f67fa     	stp	x26, x25, [sp, #0xf0]
   1a71c: a9105ff8     	stp	x24, x23, [sp, #0x100]
   1a720: a91157f6     	stp	x22, x21, [sp, #0x110]
   1a724: a9124ff4     	stp	x20, x19, [sp, #0x120]
   1a728: 910343fd     	add	x29, sp, #0xd0
   1a72c: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a72c:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1a730: f9400108     	ldr	x8, [x8]
		000000000001a730:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1a734: f81f03a8     	stur	x8, [x29, #-0x10]
   1a738: a9047fff     	stp	xzr, xzr, [sp, #0x40]
   1a73c: b9003bff     	str	wzr, [sp, #0x38]
   1a740: f9001bff     	str	xzr, [sp, #0x30]
   1a744: a93e7fbf     	stp	xzr, xzr, [x29, #-0x20]
   1a748: a90a7fff     	stp	xzr, xzr, [sp, #0xa0]
   1a74c: a9097fff     	stp	xzr, xzr, [sp, #0x90]
   1a750: a9087fff     	stp	xzr, xzr, [sp, #0x80]
   1a754: a9077fff     	stp	xzr, xzr, [sp, #0x70]
   1a758: a9067fff     	stp	xzr, xzr, [sp, #0x60]
   1a75c: a9057fff     	stp	xzr, xzr, [sp, #0x50]
   1a760: b40017a0     	cbz	x0, 0x1aa54 <__qseecom_process_reentrancy_blocked_on_listener+0x350>
   1a764: aa0203f9     	mov	x25, x2
   1a768: b4001762     	cbz	x2, 0x1aa54 <__qseecom_process_reentrancy_blocked_on_listener+0x350>
   1a76c: aa0103f5     	mov	x21, x1
   1a770: aa0003f4     	mov	x20, x0
   1a774: b5000101     	cbnz	x1, 0x1a794 <__qseecom_process_reentrancy_blocked_on_listener+0x90>
   1a778: 3945c328     	ldrb	w8, [x25, #0x170]
   1a77c: 35000068     	cbnz	w8, 0x1a788 <__qseecom_process_reentrancy_blocked_on_listener+0x84>
   1a780: 39464728     	ldrb	w8, [x25, #0x191]
   1a784: 34001748     	cbz	w8, 0x1aa6c <__qseecom_process_reentrancy_blocked_on_listener+0x368>
   1a788: b9400b28     	ldr	w8, [x25, #0x8]
   1a78c: 910123f5     	add	x21, sp, #0x48
   1a790: b9005be8     	str	w8, [sp, #0x58]
   1a794: f90003f9     	str	x25, [sp]
   1a798: 90000016     	adrp	x22, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a798:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x60
   1a79c: 9000001b     	adrp	x27, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a79c:  R_AARCH64_ADR_PREL_PG_HI21	.bss
   1a7a0: 90000019     	adrp	x25, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a7a0:  R_AARCH64_ADR_PREL_PG_HI21	.data
   1a7a4: 910002d6     	add	x22, x22, #0x0
		000000000001a7a4:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x60
   1a7a8: 9100037b     	add	x27, x27, #0x0
		000000000001a7a8:  R_AARCH64_ADD_ABS_LO12_NC	.bss
   1a7ac: 90000018     	adrp	x24, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a7ac:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x23c
   1a7b0: 52800033     	mov	w19, #0x1               // =1
   1a7b4: 91000339     	add	x25, x25, #0x0
		000000000001a7b4:  R_AARCH64_ADD_ABS_LO12_NC	.data
   1a7b8: b940069c     	ldr	w28, [x20, #0x4]
   1a7bc: aa1603e0     	mov	x0, x22
   1a7c0: 94000000     	bl	0x1a7c0 <__qseecom_process_reentrancy_blocked_on_listener+0xbc>
		000000000001a7c0:  R_AARCH64_CALL26	mutex_lock
   1a7c4: f940037a     	ldr	x26, [x27]
   1a7c8: b9400a82     	ldr	w2, [x20, #0x8]
   1a7cc: eb1b035f     	cmp	x26, x27
   1a7d0: 540000e0     	b.eq	0x1a7ec <__qseecom_process_reentrancy_blocked_on_listener+0xe8>
   1a7d4: b9401348     	ldr	w8, [x26, #0x10]
   1a7d8: 6b02011f     	cmp	w8, w2
   1a7dc: 54000080     	b.eq	0x1a7ec <__qseecom_process_reentrancy_blocked_on_listener+0xe8>
   1a7e0: f940035a     	ldr	x26, [x26]
   1a7e4: eb1b035f     	cmp	x26, x27
   1a7e8: 54ffff61     	b.ne	0x1a7d4 <__qseecom_process_reentrancy_blocked_on_listener+0xd0>
   1a7ec: b400121a     	cbz	x26, 0x1aa2c <__qseecom_process_reentrancy_blocked_on_listener+0x328>
   1a7f0: b9401348     	ldr	w8, [x26, #0x10]
   1a7f4: 6b02011f     	cmp	w8, w2
   1a7f8: 540011a1     	b.ne	0x1aa2c <__qseecom_process_reentrancy_blocked_on_listener+0x328>
   1a7fc: f94003e8     	ldr	x8, [sp]
   1a800: b90066a2     	str	w2, [x21, #0x64]
   1a804: b9400a82     	ldr	w2, [x20, #0x8]
   1a808: 39420343     	ldrb	w3, [x26, #0x80]
   1a80c: b9400905     	ldr	w5, [x8, #0x8]
   1a810: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a810:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x33d1
   1a814: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a814:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1a818: 91000000     	add	x0, x0, #0x0
		000000000001a818:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x33d1
   1a81c: 91000021     	add	x1, x1, #0x0
		000000000001a81c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1a820: 2a1c03e4     	mov	w4, w28
   1a824: 94000000     	bl	0x1a824 <__qseecom_process_reentrancy_blocked_on_listener+0x120>
		000000000001a824:  R_AARCH64_CALL26	printk
   1a828: 92800008     	mov	x8, #-0x1               // =-1
   1a82c: d10063a1     	sub	x1, x29, #0x18
   1a830: d10083a2     	sub	x2, x29, #0x20
   1a834: 52800040     	mov	w0, #0x2                // =2
   1a838: f81e83a8     	stur	x8, [x29, #-0x18]
   1a83c: 94000000     	bl	0x1a83c <__qseecom_process_reentrancy_blocked_on_listener+0x138>
		000000000001a83c:  R_AARCH64_CALL26	sigprocmask
   1a840: b9400308     	ldr	w8, [x24]
		000000000001a840:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x23c
   1a844: 91022357     	add	x23, x26, #0x88
   1a848: 1400000e     	b	0x1a880 <__qseecom_process_reentrancy_blocked_on_listener+0x17c>
   1a84c: 910023e1     	add	x1, sp, #0x8
   1a850: aa1703e0     	mov	x0, x23
   1a854: 94000000     	bl	0x1a854 <__qseecom_process_reentrancy_blocked_on_listener+0x150>
		000000000001a854:  R_AARCH64_CALL26	finish_wait
   1a858: aa1903e0     	mov	x0, x25
   1a85c: 94000000     	bl	0x1a85c <__qseecom_process_reentrancy_blocked_on_listener+0x158>
		000000000001a85c:  R_AARCH64_CALL26	mutex_lock
   1a860: aa1603e0     	mov	x0, x22
   1a864: 94000000     	bl	0x1a864 <__qseecom_process_reentrancy_blocked_on_listener+0x160>
		000000000001a864:  R_AARCH64_CALL26	mutex_lock
   1a868: 390172bf     	strb	wzr, [x21, #0x5c]
   1a86c: b9400308     	ldr	w8, [x24]
		000000000001a86c:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x23c
   1a870: 51000508     	sub	w8, w8, #0x1
   1a874: b9000308     	str	w8, [x24]
		000000000001a874:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x23c
   1a878: 39420349     	ldrb	w9, [x26, #0x80]
   1a87c: 34000329     	cbz	w9, 0x1a8e0 <__qseecom_process_reentrancy_blocked_on_listener+0x1dc>
   1a880: 11000508     	add	w8, w8, #0x1
   1a884: aa1603e0     	mov	x0, x22
   1a888: b9000308     	str	w8, [x24]
		000000000001a888:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0x23c
   1a88c: 390172b3     	strb	w19, [x21, #0x5c]
   1a890: 94000000     	bl	0x1a890 <__qseecom_process_reentrancy_blocked_on_listener+0x18c>
		000000000001a890:  R_AARCH64_CALL26	mutex_unlock
   1a894: aa1903e0     	mov	x0, x25
   1a898: 94000000     	bl	0x1a898 <__qseecom_process_reentrancy_blocked_on_listener+0x194>
		000000000001a898:  R_AARCH64_CALL26	mutex_unlock
   1a89c: 39420348     	ldrb	w8, [x26, #0x80]
   1a8a0: 34fffdc8     	cbz	w8, 0x1a858 <__qseecom_process_reentrancy_blocked_on_listener+0x154>
   1a8a4: 910023e0     	add	x0, sp, #0x8
   1a8a8: 2a1f03e1     	mov	w1, wzr
   1a8ac: a9027fff     	stp	xzr, xzr, [sp, #0x20]
   1a8b0: a9017fff     	stp	xzr, xzr, [sp, #0x10]
   1a8b4: f90007ff     	str	xzr, [sp, #0x8]
   1a8b8: 94000000     	bl	0x1a8b8 <__qseecom_process_reentrancy_blocked_on_listener+0x1b4>
		000000000001a8b8:  R_AARCH64_CALL26	init_wait_entry
   1a8bc: 910023e1     	add	x1, sp, #0x8
   1a8c0: 52800022     	mov	w2, #0x1                // =1
   1a8c4: aa1703e0     	mov	x0, x23
   1a8c8: 94000000     	bl	0x1a8c8 <__qseecom_process_reentrancy_blocked_on_listener+0x1c4>
		000000000001a8c8:  R_AARCH64_CALL26	prepare_to_wait_event
   1a8cc: 39420348     	ldrb	w8, [x26, #0x80]
   1a8d0: 34fffbe8     	cbz	w8, 0x1a84c <__qseecom_process_reentrancy_blocked_on_listener+0x148>
   1a8d4: b5fffc20     	cbnz	x0, 0x1a858 <__qseecom_process_reentrancy_blocked_on_listener+0x154>
   1a8d8: 94000000     	bl	0x1a8d8 <__qseecom_process_reentrancy_blocked_on_listener+0x1d4>
		000000000001a8d8:  R_AARCH64_CALL26	schedule
   1a8dc: 17fffff8     	b	0x1a8bc <__qseecom_process_reentrancy_blocked_on_listener+0x1b8>
   1a8e0: d10083a1     	sub	x1, x29, #0x20
   1a8e4: 52800040     	mov	w0, #0x2                // =2
   1a8e8: aa1f03e2     	mov	x2, xzr
   1a8ec: 94000000     	bl	0x1a8ec <__qseecom_process_reentrancy_blocked_on_listener+0x1e8>
		000000000001a8ec:  R_AARCH64_CALL26	sigprocmask
   1a8f0: f94003f7     	ldr	x23, [sp]
   1a8f4: b90066bf     	str	wzr, [x21, #0x64]
   1a8f8: b9400a82     	ldr	w2, [x20, #0x8]
   1a8fc: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a8fc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x466e
   1a900: b9400ae4     	ldr	w4, [x23, #0x8]
   1a904: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a904:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1a908: 91000000     	add	x0, x0, #0x0
		000000000001a908:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x466e
   1a90c: 91000021     	add	x1, x1, #0x0
		000000000001a90c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1a910: 2a1c03e3     	mov	w3, w28
   1a914: 94000000     	bl	0x1a914 <__qseecom_process_reentrancy_blocked_on_listener+0x210>
		000000000001a914:  R_AARCH64_CALL26	printk
   1a918: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a918:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x260
   1a91c: 39400109     	ldrb	w9, [x8]
		000000000001a91c:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x260
   1a920: 52800348     	mov	w8, #0x1a               // =26
   1a924: b90043e8     	str	w8, [sp, #0x40]
   1a928: 2a1c03e8     	mov	w8, w28
   1a92c: 35000049     	cbnz	w9, 0x1a934 <__qseecom_process_reentrancy_blocked_on_listener+0x230>
   1a930: b9400ae8     	ldr	w8, [x23, #0x8]
   1a934: 910103e2     	add	x2, sp, #0x40
   1a938: 9100c3e3     	add	x3, sp, #0x30
   1a93c: 52801f80     	mov	w0, #0xfc               // =252
   1a940: 52800021     	mov	w1, #0x1                // =1
   1a944: b90047e8     	str	w8, [sp, #0x44]
   1a948: 94000000     	bl	0x1a948 <__qseecom_process_reentrancy_blocked_on_listener+0x244>
		000000000001a948:  R_AARCH64_CALL26	.text+0x17a08
   1a94c: 2a0003f7     	mov	w23, w0
   1a950: 340002e0     	cbz	w0, 0x1a9ac <__qseecom_process_reentrancy_blocked_on_listener+0x2a8>
   1a954: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a954:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x260
   1a958: 39400108     	ldrb	w8, [x8]
		000000000001a958:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x260
   1a95c: 34000288     	cbz	w8, 0x1a9ac <__qseecom_process_reentrancy_blocked_on_listener+0x2a8>
   1a960: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a960:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x3e9d
   1a964: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a964:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1a968: 91000000     	add	x0, x0, #0x0
		000000000001a968:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x3e9d
   1a96c: 91000021     	add	x1, x1, #0x0
		000000000001a96c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1a970: 94000000     	bl	0x1a970 <__qseecom_process_reentrancy_blocked_on_listener+0x26c>
		000000000001a970:  R_AARCH64_CALL26	printk
   1a974: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a974:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x260
   1a978: 3900011f     	strb	wzr, [x8]
		000000000001a978:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x260
   1a97c: f94003e8     	ldr	x8, [sp]
   1a980: 910103e2     	add	x2, sp, #0x40
   1a984: 9100c3e3     	add	x3, sp, #0x30
   1a988: 52801f80     	mov	w0, #0xfc               // =252
   1a98c: b9400908     	ldr	w8, [x8, #0x8]
   1a990: 52800021     	mov	w1, #0x1                // =1
   1a994: b90047e8     	str	w8, [sp, #0x44]
   1a998: 94000000     	bl	0x1a998 <__qseecom_process_reentrancy_blocked_on_listener+0x294>
		000000000001a998:  R_AARCH64_CALL26	.text+0x17a08
   1a99c: 2a1f03f7     	mov	w23, wzr
   1a9a0: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a9a0:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x260
   1a9a4: 39000113     	strb	w19, [x8]
		000000000001a9a4:  R_AARCH64_LDST8_ABS_LO12_NC	.bss+0x260
   1a9a8: 35000a40     	cbnz	w0, 0x1aaf0 <__qseecom_process_reentrancy_blocked_on_listener+0x3ec>
   1a9ac: aa1603e0     	mov	x0, x22
   1a9b0: 94000000     	bl	0x1a9b0 <__qseecom_process_reentrancy_blocked_on_listener+0x2ac>
		000000000001a9b0:  R_AARCH64_CALL26	mutex_unlock
   1a9b4: 294623e2     	ldp	w2, w8, [sp, #0x30]
   1a9b8: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a9b8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x3ecb
   1a9bc: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a9bc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1a9c0: 91000000     	add	x0, x0, #0x0
		000000000001a9c0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x3ecb
   1a9c4: 29002282     	stp	w2, w8, [x20]
   1a9c8: b9403be8     	ldr	w8, [sp, #0x38]
   1a9cc: 91000021     	add	x1, x1, #0x0
		000000000001a9cc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1a9d0: b9000a88     	str	w8, [x20, #0x8]
   1a9d4: 94000000     	bl	0x1a9d4 <__qseecom_process_reentrancy_blocked_on_listener+0x2d0>
		000000000001a9d4:  R_AARCH64_CALL26	printk
   1a9d8: b9400282     	ldr	w2, [x20]
   1a9dc: 7100085f     	cmp	w2, #0x2
   1a9e0: 54ffeec0     	b.eq	0x1a7b8 <__qseecom_process_reentrancy_blocked_on_listener+0xb4>
   1a9e4: 7100045f     	cmp	w2, #0x1
   1a9e8: 54000761     	b.ne	0x1aad4 <__qseecom_process_reentrancy_blocked_on_listener+0x3d0>
   1a9ec: 90000009     	adrp	x9, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a9ec:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1a9f0: f85f03a8     	ldur	x8, [x29, #-0x10]
   1a9f4: f9400129     	ldr	x9, [x9]
		000000000001a9f4:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1a9f8: eb08013f     	cmp	x9, x8
   1a9fc: 54000b01     	b.ne	0x1ab5c <__qseecom_process_reentrancy_blocked_on_listener+0x458>
   1aa00: a94d7bfd     	ldp	x29, x30, [sp, #0xd0]
   1aa04: 2a1703e0     	mov	w0, w23
   1aa08: a9524ff4     	ldp	x20, x19, [sp, #0x120]
   1aa0c: a95157f6     	ldp	x22, x21, [sp, #0x110]
   1aa10: a9505ff8     	ldp	x24, x23, [sp, #0x100]
   1aa14: a94f67fa     	ldp	x26, x25, [sp, #0xf0]
   1aa18: a94e6ffc     	ldp	x28, x27, [sp, #0xe0]
   1aa1c: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1aa20: 9104c3ff     	add	sp, sp, #0x130
   1aa24: d50323bf     	autiasp
   1aa28: d65f03c0     	ret
   1aa2c: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa2c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x561
   1aa30: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa30:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1aa34: 91000000     	add	x0, x0, #0x0
		000000000001aa34:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x561
   1aa38: 91000021     	add	x1, x1, #0x0
		000000000001aa38:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1aa3c: 94000000     	bl	0x1aa3c <__qseecom_process_reentrancy_blocked_on_listener+0x338>
		000000000001aa3c:  R_AARCH64_CALL26	printk
   1aa40: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa40:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x60
   1aa44: 91000000     	add	x0, x0, #0x0
		000000000001aa44:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x60
   1aa48: 94000000     	bl	0x1aa48 <__qseecom_process_reentrancy_blocked_on_listener+0x344>
		000000000001aa48:  R_AARCH64_CALL26	mutex_unlock
   1aa4c: 12800797     	mov	w23, #-0x3d             // =-61
   1aa50: 17ffffe7     	b	0x1a9ec <__qseecom_process_reentrancy_blocked_on_listener+0x2e8>
   1aa54: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa54:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1a50
   1aa58: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa58:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1aa5c: 91000000     	add	x0, x0, #0x0
		000000000001aa5c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1a50
   1aa60: 91000021     	add	x1, x1, #0x0
		000000000001aa60:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1aa64: 94000000     	bl	0x1aa64 <__qseecom_process_reentrancy_blocked_on_listener+0x360>
		000000000001aa64:  R_AARCH64_CALL26	printk
   1aa68: 14000020     	b	0x1aae8 <__qseecom_process_reentrancy_blocked_on_listener+0x3e4>
   1aa6c: 90000013     	adrp	x19, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aa6c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x10
   1aa70: 91000273     	add	x19, x19, #0x0
		000000000001aa70:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x10
   1aa74: 91004260     	add	x0, x19, #0x10
   1aa78: 94000000     	bl	0x1aa78 <__qseecom_process_reentrancy_blocked_on_listener+0x374>
		000000000001aa78:  R_AARCH64_CALL26	_raw_spin_lock_irqsave
   1aa7c: f9400275     	ldr	x21, [x19]
   1aa80: aa0003f6     	mov	x22, x0
   1aa84: eb1302bf     	cmp	x21, x19
   1aa88: 54000500     	b.eq	0x1ab28 <__qseecom_process_reentrancy_blocked_on_listener+0x424>
   1aa8c: b9400b38     	ldr	w24, [x25, #0x8]
   1aa90: 91012337     	add	x23, x25, #0x48
   1aa94: 14000004     	b	0x1aaa4 <__qseecom_process_reentrancy_blocked_on_listener+0x3a0>
   1aa98: f94002b5     	ldr	x21, [x21]
   1aa9c: eb1302bf     	cmp	x21, x19
   1aaa0: 54000440     	b.eq	0x1ab28 <__qseecom_process_reentrancy_blocked_on_listener+0x424>
   1aaa4: b94012a8     	ldr	w8, [x21, #0x10]
   1aaa8: 6b18011f     	cmp	w8, w24
   1aaac: 54ffff61     	b.ne	0x1aa98 <__qseecom_process_reentrancy_blocked_on_listener+0x394>
   1aab0: 910062a0     	add	x0, x21, #0x18
   1aab4: aa1703e1     	mov	x1, x23
   1aab8: 94000000     	bl	0x1aab8 <__qseecom_process_reentrancy_blocked_on_listener+0x3b4>
		000000000001aab8:  R_AARCH64_CALL26	strcmp
   1aabc: 35fffee0     	cbnz	w0, 0x1aa98 <__qseecom_process_reentrancy_blocked_on_listener+0x394>
   1aac0: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aac0:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x20
   1aac4: 91000000     	add	x0, x0, #0x0
		000000000001aac4:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x20
   1aac8: aa1603e1     	mov	x1, x22
   1aacc: 94000000     	bl	0x1aacc <__qseecom_process_reentrancy_blocked_on_listener+0x3c8>
		000000000001aacc:  R_AARCH64_CALL26	_raw_spin_unlock_irqrestore
   1aad0: 17ffff31     	b	0x1a794 <__qseecom_process_reentrancy_blocked_on_listener+0x90>
   1aad4: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aad4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x214b
   1aad8: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aad8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1aadc: 91000000     	add	x0, x0, #0x0
		000000000001aadc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x214b
   1aae0: 91000021     	add	x1, x1, #0x0
		000000000001aae0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1aae4: 94000000     	bl	0x1aae4 <__qseecom_process_reentrancy_blocked_on_listener+0x3e0>
		000000000001aae4:  R_AARCH64_CALL26	printk
   1aae8: 128002b7     	mov	w23, #-0x16             // =-22
   1aaec: 17ffffc0     	b	0x1a9ec <__qseecom_process_reentrancy_blocked_on_listener+0x2e8>
   1aaf0: f94003e8     	ldr	x8, [sp]
   1aaf4: 2a0003fa     	mov	w26, w0
   1aaf8: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aaf8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x934
   1aafc: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001aafc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1ab00: b9400902     	ldr	w2, [x8, #0x8]
   1ab04: 91000000     	add	x0, x0, #0x0
		000000000001ab04:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x934
   1ab08: 91000021     	add	x1, x1, #0x0
		000000000001ab08:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1ab0c: 2a1c03e3     	mov	w3, w28
   1ab10: 94000000     	bl	0x1ab10 <__qseecom_process_reentrancy_blocked_on_listener+0x40c>
		000000000001ab10:  R_AARCH64_CALL26	printk
   1ab14: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001ab14:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x60
   1ab18: 91000000     	add	x0, x0, #0x0
		000000000001ab18:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x60
   1ab1c: 94000000     	bl	0x1ab1c <__qseecom_process_reentrancy_blocked_on_listener+0x418>
		000000000001ab1c:  R_AARCH64_CALL26	mutex_unlock
   1ab20: 2a1a03f7     	mov	w23, w26
   1ab24: 17ffffb2     	b	0x1a9ec <__qseecom_process_reentrancy_blocked_on_listener+0x2e8>
   1ab28: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001ab28:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0x20
   1ab2c: 91000000     	add	x0, x0, #0x0
		000000000001ab2c:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0x20
   1ab30: aa1603e1     	mov	x1, x22
   1ab34: 94000000     	bl	0x1ab34 <__qseecom_process_reentrancy_blocked_on_listener+0x430>
		000000000001ab34:  R_AARCH64_CALL26	_raw_spin_unlock_irqrestore
   1ab38: b9400b22     	ldr	w2, [x25, #0x8]
   1ab3c: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001ab3c:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x33a5
   1ab40: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001ab40:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x879
   1ab44: 91012323     	add	x3, x25, #0x48
   1ab48: 91000000     	add	x0, x0, #0x0
		000000000001ab48:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x33a5
   1ab4c: 91000021     	add	x1, x1, #0x0
		000000000001ab4c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x879
   1ab50: 94000000     	bl	0x1ab50 <__qseecom_process_reentrancy_blocked_on_listener+0x44c>
		000000000001ab50:  R_AARCH64_CALL26	printk
   1ab54: 12800037     	mov	w23, #-0x2              // =-2
   1ab58: 17ffffa5     	b	0x1a9ec <__qseecom_process_reentrancy_blocked_on_listener+0x2e8>
   1ab5c: 94000000     	bl	0x1ab5c <__qseecom_process_reentrancy_blocked_on_listener+0x458>
		000000000001ab5c:  R_AARCH64_CALL26	__stack_chk_fail
