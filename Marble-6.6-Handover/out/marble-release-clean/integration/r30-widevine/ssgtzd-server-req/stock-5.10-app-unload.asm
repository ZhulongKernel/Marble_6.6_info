
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/stock/dlkm-files/qseecom-mod.ko:	file format elf64-littleaarch64

Disassembly of section .text:

000000000001a034 <__qseecom_unload_app>:
   1a034: d503233f     	paciasp
   1a038: d10203ff     	sub	sp, sp, #0x80
   1a03c: f800865e     	str	x30, [x18], #0x8
   1a040: a9027bfd     	stp	x29, x30, [sp, #0x20]
   1a044: a9036ffc     	stp	x28, x27, [sp, #0x30]
   1a048: a90467fa     	stp	x26, x25, [sp, #0x40]
   1a04c: a9055ff8     	stp	x24, x23, [sp, #0x50]
   1a050: a90657f6     	stp	x22, x21, [sp, #0x60]
   1a054: a9074ff4     	stp	x20, x19, [sp, #0x70]
   1a058: 910083fd     	add	x29, sp, #0x20
   1a05c: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a05c:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1a060: f9400108     	ldr	x8, [x8]
		000000000001a060:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1a064: 52800049     	mov	w9, #0x2                // =2
   1a068: 2a0103f3     	mov	w19, w1
   1a06c: aa0003f4     	mov	x20, x0
   1a070: f81f83a8     	stur	x8, [x29, #-0x8]
   1a074: f9000be9     	str	x9, [sp, #0x10]
   1a078: b90017e1     	str	w1, [sp, #0x14]
   1a07c: 910043e2     	add	x2, sp, #0x10
   1a080: 910003e3     	mov	x3, sp
   1a084: 52801f80     	mov	w0, #0xfc               // =252
   1a088: 52800021     	mov	w1, #0x1                // =1
   1a08c: b9000bff     	str	wzr, [sp, #0x8]
   1a090: f90003ff     	str	xzr, [sp]
   1a094: 94000000     	bl	0x1a094 <__qseecom_unload_app+0x60>
		000000000001a094:  R_AARCH64_CALL26	.text+0x17a08
   1a098: 2a0003fc     	mov	w28, w0
   1a09c: 350009a0     	cbnz	w0, 0x1a1d0 <__qseecom_unload_app+0x19c>
   1a0a0: b94003e3     	ldr	w3, [sp]
   1a0a4: 90000015     	adrp	x21, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0a4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x4062
   1a0a8: 90000016     	adrp	x22, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0a8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x91f
   1a0ac: 9000001b     	adrp	x27, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0ac:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x5412
   1a0b0: 90000017     	adrp	x23, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0b0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1d62
   1a0b4: 90000018     	adrp	x24, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0b4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0xec6
   1a0b8: 90000019     	adrp	x25, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0b8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0xc00
   1a0bc: 9000001a     	adrp	x26, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a0bc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x2117
   1a0c0: 910002b5     	add	x21, x21, #0x0
		000000000001a0c0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x4062
   1a0c4: 910002d6     	add	x22, x22, #0x0
		000000000001a0c4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x91f
   1a0c8: 9100037b     	add	x27, x27, #0x0
		000000000001a0c8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x5412
   1a0cc: 910002f7     	add	x23, x23, #0x0
		000000000001a0cc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1d62
   1a0d0: 91000318     	add	x24, x24, #0x0
		000000000001a0d0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0xec6
   1a0d4: 91000339     	add	x25, x25, #0x0
		000000000001a0d4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0xc00
   1a0d8: 9100035a     	add	x26, x26, #0x0
		000000000001a0d8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x2117
   1a0dc: 11000468     	add	w8, w3, #0x1
   1a0e0: 71000d1f     	cmp	w8, #0x3
   1a0e4: 54000168     	b.hi	0x1a110 <__qseecom_unload_app+0xdc>
   1a0e8: 10000089     	adr	x9, 0x1a0f8 <__qseecom_unload_app+0xc4>
   1a0ec: 38686b6a     	ldrb	w10, [x27, x8]
   1a0f0: 8b0a0929     	add	x9, x9, x10, lsl #2
   1a0f4: d61f0120     	br	x9
   1a0f8: d503249f     	bti	j
   1a0fc: aa1703e0     	mov	x0, x23
   1a100: aa1603e1     	mov	x1, x22
   1a104: 2a1303e2     	mov	w2, w19
   1a108: 94000000     	bl	0x1a108 <__qseecom_unload_app+0xd4>
		000000000001a108:  R_AARCH64_CALL26	printk
   1a10c: 14000005     	b	0x1a120 <__qseecom_unload_app+0xec>
   1a110: aa1503e0     	mov	x0, x21
   1a114: aa1603e1     	mov	x1, x22
   1a118: 2a1303e2     	mov	w2, w19
   1a11c: 94000000     	bl	0x1a11c <__qseecom_unload_app+0xe8>
		000000000001a11c:  R_AARCH64_CALL26	printk
   1a120: 128001bc     	mov	w28, #-0xe              // =-14
   1a124: 14000020     	b	0x1a1a4 <__qseecom_unload_app+0x170>
   1a128: d503249f     	bti	j
   1a12c: 910003e1     	mov	x1, sp
   1a130: aa1403e0     	mov	x0, x20
   1a134: 94000000     	bl	0x1a134 <__qseecom_unload_app+0x100>
		000000000001a134:  R_AARCH64_CALL26	.text+0x11494
   1a138: 2a0003fc     	mov	w28, w0
   1a13c: 35000260     	cbnz	w0, 0x1a188 <__qseecom_unload_app+0x154>
   1a140: d503249f     	bti	j
   1a144: aa1803e0     	mov	x0, x24
   1a148: aa1603e1     	mov	x1, x22
   1a14c: 2a1303e2     	mov	w2, w19
   1a150: 94000000     	bl	0x1a150 <__qseecom_unload_app+0x11c>
		000000000001a150:  R_AARCH64_CALL26	printk
   1a154: 14000014     	b	0x1a1a4 <__qseecom_unload_app+0x170>
   1a158: d503249f     	bti	j
   1a15c: aa1a03e0     	mov	x0, x26
   1a160: aa1603e1     	mov	x1, x22
   1a164: 2a1303e2     	mov	w2, w19
   1a168: 94000000     	bl	0x1a168 <__qseecom_unload_app+0x134>
		000000000001a168:  R_AARCH64_CALL26	printk
   1a16c: 910003e0     	mov	x0, sp
   1a170: aa1f03e1     	mov	x1, xzr
   1a174: aa1403e2     	mov	x2, x20
   1a178: 94000000     	bl	0x1a178 <__qseecom_unload_app+0x144>
		000000000001a178:  R_AARCH64_CALL26	.text+0x1a704
   1a17c: 350001e0     	cbnz	w0, 0x1a1b8 <__qseecom_unload_app+0x184>
   1a180: 2a1f03fc     	mov	w28, wzr
   1a184: 14000008     	b	0x1a1a4 <__qseecom_unload_app+0x170>
   1a188: b94003e4     	ldr	w4, [sp]
   1a18c: b9400be5     	ldr	w5, [sp, #0x8]
   1a190: aa1903e0     	mov	x0, x25
   1a194: aa1603e1     	mov	x1, x22
   1a198: 2a1303e2     	mov	w2, w19
   1a19c: 2a1c03e3     	mov	w3, w28
   1a1a0: 94000000     	bl	0x1a1a0 <__qseecom_unload_app+0x16c>
		000000000001a1a0:  R_AARCH64_CALL26	printk
   1a1a4: b94003e3     	ldr	w3, [sp]
   1a1a8: 51000468     	sub	w8, w3, #0x1
   1a1ac: 7100091f     	cmp	w8, #0x2
   1a1b0: 54fff963     	b.lo	0x1a0dc <__qseecom_unload_app+0xa8>
   1a1b4: 1400000e     	b	0x1a1ec <__qseecom_unload_app+0x1b8>
   1a1b8: 2a0003e2     	mov	w2, w0
   1a1bc: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a1bc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x1442
   1a1c0: 91000000     	add	x0, x0, #0x0
		000000000001a1c0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x1442
   1a1c4: aa1603e1     	mov	x1, x22
   1a1c8: 94000000     	bl	0x1a1c8 <__qseecom_unload_app+0x194>
		000000000001a1c8:  R_AARCH64_CALL26	printk
   1a1cc: 17ffffd5     	b	0x1a120 <__qseecom_unload_app+0xec>
   1a1d0: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a1d0:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x27a9
   1a1d4: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a1d4:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x91f
   1a1d8: 91000000     	add	x0, x0, #0x0
		000000000001a1d8:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x27a9
   1a1dc: 91000021     	add	x1, x1, #0x0
		000000000001a1dc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x91f
   1a1e0: 2a1303e2     	mov	w2, w19
   1a1e4: 2a1c03e3     	mov	w3, w28
   1a1e8: 94000000     	bl	0x1a1e8 <__qseecom_unload_app+0x1b4>
		000000000001a1e8:  R_AARCH64_CALL26	printk
   1a1ec: 90000009     	adrp	x9, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a1ec:  R_AARCH64_ADR_PREL_PG_HI21	__stack_chk_guard
   1a1f0: f85f83a8     	ldur	x8, [x29, #-0x8]
   1a1f4: f9400129     	ldr	x9, [x9]
		000000000001a1f4:  R_AARCH64_LDST64_ABS_LO12_NC	__stack_chk_guard
   1a1f8: eb08013f     	cmp	x9, x8
   1a1fc: 54000181     	b.ne	0x1a22c <__qseecom_unload_app+0x1f8>
   1a200: a9427bfd     	ldp	x29, x30, [sp, #0x20]
   1a204: 2a1c03e0     	mov	w0, w28
   1a208: a9474ff4     	ldp	x20, x19, [sp, #0x70]
   1a20c: a94657f6     	ldp	x22, x21, [sp, #0x60]
   1a210: a9455ff8     	ldp	x24, x23, [sp, #0x50]
   1a214: a94467fa     	ldp	x26, x25, [sp, #0x40]
   1a218: a9436ffc     	ldp	x28, x27, [sp, #0x30]
   1a21c: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1a220: 910203ff     	add	sp, sp, #0x80
   1a224: d50323bf     	autiasp
   1a228: d65f03c0     	ret
   1a22c: 94000000     	bl	0x1a22c <__qseecom_unload_app+0x1f8>
		000000000001a22c:  R_AARCH64_CALL26	__stack_chk_fail

000000000001a230 <qsee_vote_for_clock>:
   1a230: d503233f     	paciasp
   1a234: f800865e     	str	x30, [x18], #0x8
   1a238: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
   1a23c: a90157f6     	stp	x22, x21, [sp, #0x10]
   1a240: a9024ff4     	stp	x20, x19, [sp, #0x20]
   1a244: 910003fd     	mov	x29, sp
   1a248: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a248:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xb0
   1a24c: 91000108     	add	x8, x8, #0x0
		000000000001a24c:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xb0
   1a250: 3945e509     	ldrb	w9, [x8, #0x179]
   1a254: 2a1f03f4     	mov	w20, wzr
   1a258: 35000b29     	cbnz	w9, 0x1a3bc <qsee_vote_for_clock+0x18c>
   1a25c: b9400108     	ldr	w8, [x8]
   1a260: 34000ae8     	cbz	w8, 0x1a3bc <qsee_vote_for_clock+0x18c>
   1a264: aa0003f3     	mov	x19, x0
   1a268: 7100043f     	cmp	w1, #0x1
   1a26c: 54000180     	b.eq	0x1a29c <qsee_vote_for_clock+0x6c>
   1a270: 35000b41     	cbnz	w1, 0x1a3d8 <qsee_vote_for_clock+0x1a8>
   1a274: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a274:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1a278: 91000000     	add	x0, x0, #0x0
		000000000001a278:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1a27c: 94000000     	bl	0x1a27c <qsee_vote_for_clock+0x4c>
		000000000001a27c:  R_AARCH64_CALL26	mutex_lock
   1a280: 90000015     	adrp	x21, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a280:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xa8
   1a284: b94002a8     	ldr	w8, [x21]
		000000000001a284:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xa8
   1a288: 340001e8     	cbz	w8, 0x1a2c4 <qsee_vote_for_clock+0x94>
   1a28c: 2a1f03f4     	mov	w20, wzr
   1a290: 11000508     	add	w8, w8, #0x1
   1a294: 52800029     	mov	w9, #0x1                // =1
   1a298: 14000031     	b	0x1a35c <qsee_vote_for_clock+0x12c>
   1a29c: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a29c:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1a2a0: 91000000     	add	x0, x0, #0x0
		000000000001a2a0:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1a2a4: 94000000     	bl	0x1a2a4 <qsee_vote_for_clock+0x74>
		000000000001a2a4:  R_AARCH64_CALL26	mutex_lock
   1a2a8: 90000015     	adrp	x21, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a2a8:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xac
   1a2ac: b94002a8     	ldr	w8, [x21]
		000000000001a2ac:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xac
   1a2b0: 34000208     	cbz	w8, 0x1a2f0 <qsee_vote_for_clock+0xc0>
   1a2b4: 2a1f03f4     	mov	w20, wzr
   1a2b8: 11000508     	add	w8, w8, #0x1
   1a2bc: 52800029     	mov	w9, #0x1                // =1
   1a2c0: 1400003a     	b	0x1a3a8 <qsee_vote_for_clock+0x178>
   1a2c4: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a2c4:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xac
   1a2c8: b9400108     	ldr	w8, [x8]
		000000000001a2c8:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xac
   1a2cc: 7100011f     	cmp	w8, #0x0
   1a2d0: 5400026d     	b.le	0x1a31c <qsee_vote_for_clock+0xec>
   1a2d4: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a2d4:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xb8
   1a2d8: 91000108     	add	x8, x8, #0x0
		000000000001a2d8:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xb8
   1a2dc: f9400100     	ldr	x0, [x8]
   1a2e0: 29410901     	ldp	w1, w2, [x8, #0x8]
   1a2e4: 94000000     	bl	0x1a2e4 <qsee_vote_for_clock+0xb4>
		000000000001a2e4:  R_AARCH64_CALL26	icc_set_bw
   1a2e8: 34000320     	cbz	w0, 0x1a34c <qsee_vote_for_clock+0x11c>
   1a2ec: 14000042     	b	0x1a3f4 <qsee_vote_for_clock+0x1c4>
   1a2f0: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a2f0:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xa8
   1a2f4: b9400108     	ldr	w8, [x8]
		000000000001a2f4:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xa8
   1a2f8: 7100011f     	cmp	w8, #0x0
   1a2fc: 5400036d     	b.le	0x1a368 <qsee_vote_for_clock+0x138>
   1a300: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a300:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xb8
   1a304: 91000108     	add	x8, x8, #0x0
		000000000001a304:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xb8
   1a308: f9400100     	ldr	x0, [x8]
   1a30c: 29410901     	ldp	w1, w2, [x8, #0x8]
   1a310: 94000000     	bl	0x1a310 <qsee_vote_for_clock+0xe0>
		000000000001a310:  R_AARCH64_CALL26	icc_set_bw
   1a314: 34000420     	cbz	w0, 0x1a398 <qsee_vote_for_clock+0x168>
   1a318: 1400003b     	b	0x1a404 <qsee_vote_for_clock+0x1d4>
   1a31c: 90000016     	adrp	x22, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a31c:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xe0
   1a320: f94002c8     	ldr	x8, [x22]
		000000000001a320:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0xe0
   1a324: b4000088     	cbz	x8, 0x1a334 <qsee_vote_for_clock+0x104>
   1a328: 2a1f03e0     	mov	w0, wzr
   1a32c: 94000000     	bl	0x1a32c <qsee_vote_for_clock+0xfc>
		000000000001a32c:  R_AARCH64_CALL26	.text+0x1a454
   1a330: 35000620     	cbnz	w0, 0x1a3f4 <qsee_vote_for_clock+0x1c4>
   1a334: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a334:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xb8
   1a338: 91000108     	add	x8, x8, #0x0
		000000000001a338:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xb8
   1a33c: f9400100     	ldr	x0, [x8]
   1a340: 29410901     	ldp	w1, w2, [x8, #0x8]
   1a344: 94000000     	bl	0x1a344 <qsee_vote_for_clock+0x114>
		000000000001a344:  R_AARCH64_CALL26	icc_set_bw
   1a348: 350006e0     	cbnz	w0, 0x1a424 <qsee_vote_for_clock+0x1f4>
   1a34c: b94002a8     	ldr	w8, [x21]
		000000000001a34c:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xa8
   1a350: 2a1f03f4     	mov	w20, wzr
   1a354: 52800029     	mov	w9, #0x1                // =1
   1a358: 11000508     	add	w8, w8, #0x1
   1a35c: b90002a8     	str	w8, [x21]
		000000000001a35c:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xa8
   1a360: 3906f269     	strb	w9, [x19, #0x1bc]
   1a364: 14000013     	b	0x1a3b0 <qsee_vote_for_clock+0x180>
   1a368: 90000016     	adrp	x22, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a368:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xe0
   1a36c: f94002c8     	ldr	x8, [x22]
		000000000001a36c:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0xe0
   1a370: b4000088     	cbz	x8, 0x1a380 <qsee_vote_for_clock+0x150>
   1a374: 2a1f03e0     	mov	w0, wzr
   1a378: 94000000     	bl	0x1a378 <qsee_vote_for_clock+0x148>
		000000000001a378:  R_AARCH64_CALL26	.text+0x1a454
   1a37c: 35000440     	cbnz	w0, 0x1a404 <qsee_vote_for_clock+0x1d4>
   1a380: 90000008     	adrp	x8, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a380:  R_AARCH64_ADR_PREL_PG_HI21	.bss+0xb8
   1a384: 91000108     	add	x8, x8, #0x0
		000000000001a384:  R_AARCH64_ADD_ABS_LO12_NC	.bss+0xb8
   1a388: f9400100     	ldr	x0, [x8]
   1a38c: 29410901     	ldp	w1, w2, [x8, #0x8]
   1a390: 94000000     	bl	0x1a390 <qsee_vote_for_clock+0x160>
		000000000001a390:  R_AARCH64_CALL26	icc_set_bw
   1a394: 35000540     	cbnz	w0, 0x1a43c <qsee_vote_for_clock+0x20c>
   1a398: b94002a8     	ldr	w8, [x21]
		000000000001a398:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xac
   1a39c: 2a1f03f4     	mov	w20, wzr
   1a3a0: 52800029     	mov	w9, #0x1                // =1
   1a3a4: 11000508     	add	w8, w8, #0x1
   1a3a8: b90002a8     	str	w8, [x21]
		000000000001a3a8:  R_AARCH64_LDST32_ABS_LO12_NC	.bss+0xac
   1a3ac: 3906f669     	strb	w9, [x19, #0x1bd]
   1a3b0: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a3b0:  R_AARCH64_ADR_PREL_PG_HI21	.data+0x30
   1a3b4: 91000000     	add	x0, x0, #0x0
		000000000001a3b4:  R_AARCH64_ADD_ABS_LO12_NC	.data+0x30
   1a3b8: 94000000     	bl	0x1a3b8 <qsee_vote_for_clock+0x188>
		000000000001a3b8:  R_AARCH64_CALL26	mutex_unlock
   1a3bc: 2a1403e0     	mov	w0, w20
   1a3c0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
   1a3c4: a94157f6     	ldp	x22, x21, [sp, #0x10]
   1a3c8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
   1a3cc: f85f8e5e     	ldr	x30, [x18, #-0x8]!
   1a3d0: d50323bf     	autiasp
   1a3d4: d65f03c0     	ret
   1a3d8: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a3d8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x50e7
   1a3dc: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a3dc:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x404e
   1a3e0: 91000000     	add	x0, x0, #0x0
		000000000001a3e0:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x50e7
   1a3e4: 91000021     	add	x1, x1, #0x0
		000000000001a3e4:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x404e
   1a3e8: 94000000     	bl	0x1a3e8 <qsee_vote_for_clock+0x1b8>
		000000000001a3e8:  R_AARCH64_CALL26	printk
   1a3ec: 2a1f03f4     	mov	w20, wzr
   1a3f0: 17fffff3     	b	0x1a3bc <qsee_vote_for_clock+0x18c>
   1a3f4: 2a0003f4     	mov	w20, w0
   1a3f8: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a3f8:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x17c2
   1a3fc: 91000000     	add	x0, x0, #0x0
		000000000001a3fc:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x17c2
   1a400: 14000004     	b	0x1a410 <qsee_vote_for_clock+0x1e0>
   1a404: 2a0003f4     	mov	w20, w0
   1a408: 90000000     	adrp	x0, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a408:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x277a
   1a40c: 91000000     	add	x0, x0, #0x0
		000000000001a40c:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x277a
   1a410: 90000001     	adrp	x1, 0x1a000 <__qseecom_get_fw_data+0x234>
		000000000001a410:  R_AARCH64_ADR_PREL_PG_HI21	.rodata+0x404e
   1a414: 91000021     	add	x1, x1, #0x0
		000000000001a414:  R_AARCH64_ADD_ABS_LO12_NC	.rodata+0x404e
   1a418: 2a1403e2     	mov	w2, w20
   1a41c: 94000000     	bl	0x1a41c <qsee_vote_for_clock+0x1ec>
		000000000001a41c:  R_AARCH64_CALL26	printk
   1a420: 17ffffe4     	b	0x1a3b0 <qsee_vote_for_clock+0x180>
   1a424: f94002c8     	ldr	x8, [x22]
		000000000001a424:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0xe0
   1a428: 2a0003f4     	mov	w20, w0
   1a42c: b4fffe68     	cbz	x8, 0x1a3f8 <qsee_vote_for_clock+0x1c8>
   1a430: 2a1f03e0     	mov	w0, wzr
   1a434: 94000000     	bl	0x1a434 <qsee_vote_for_clock+0x204>
		000000000001a434:  R_AARCH64_CALL26	.text+0x1a5f4
   1a438: 17fffff0     	b	0x1a3f8 <qsee_vote_for_clock+0x1c8>
   1a43c: f94002c8     	ldr	x8, [x22]
		000000000001a43c:  R_AARCH64_LDST64_ABS_LO12_NC	.bss+0xe0
   1a440: 2a0003f4     	mov	w20, w0
   1a444: b4fffe28     	cbz	x8, 0x1a408 <qsee_vote_for_clock+0x1d8>
   1a448: 2a1f03e0     	mov	w0, wzr
   1a44c: 94000000     	bl	0x1a44c <qsee_vote_for_clock+0x21c>
		000000000001a44c:  R_AARCH64_CALL26	.text+0x1a5f4
   1a450: 17ffffee     	b	0x1a408 <qsee_vote_for_clock+0x1d8>
