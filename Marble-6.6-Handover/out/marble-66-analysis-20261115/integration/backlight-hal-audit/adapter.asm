
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/backlight-hal-audit/libmb_blfix.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000005000 <install_private_adapter.cfi>:
    5000: d503245f     	bti	c
    5004: b0000048     	adrp	x8, 0xe000 <__errno+0xe000>
    5008: f9413909     	ldr	x9, [x8, #0x270]
    500c: b5000169     	cbnz	x9, 0x5038 <install_private_adapter.cfi+0x38>
    5010: b0000029     	adrp	x9, 0xa000 <__errno@plt+0x3f48>
    5014: b000002a     	adrp	x10, 0xa000 <__errno@plt+0x3f48>
    5018: f9411d29     	ldr	x9, [x9, #0x238]
    501c: f940012b     	ldr	x11, [x9]
    5020: f941214a     	ldr	x10, [x10, #0x240]
    5024: eb0a017f     	cmp	x11, x10
    5028: 54000080     	b.eq	0x5038 <install_private_adapter.cfi+0x38>
    502c: f901390b     	str	x11, [x8, #0x270]
    5030: b400004b     	cbz	x11, 0x5038 <install_private_adapter.cfi+0x38>
    5034: f900012a     	str	x10, [x9]
    5038: d65f03c0     	ret

000000000000503c <marble_sdm_open_compat.cfi>:
    503c: d503233f     	paciasp
    5040: d10483ff     	sub	sp, sp, #0x120
    5044: a90d7bfd     	stp	x29, x30, [sp, #0xd0]
    5048: f90073fc     	str	x28, [sp, #0xe0]
    504c: a90f5ff8     	stp	x24, x23, [sp, #0xf0]
    5050: a91057f6     	stp	x22, x21, [sp, #0x100]
    5054: a9114ff4     	stp	x20, x19, [sp, #0x110]
    5058: 910343fd     	add	x29, sp, #0xd0
    505c: 2a0103f3     	mov	w19, w1
    5060: aa0003f5     	mov	x21, x0
    5064: a93b0fa2     	stp	x2, x3, [x29, #-0x50]
    5068: a93c17a4     	stp	x4, x5, [x29, #-0x40]
    506c: a93d1fa6     	stp	x6, x7, [x29, #-0x30]
    5070: ad0007e0     	stp	q0, q1, [sp]
    5074: ad010fe2     	stp	q2, q3, [sp, #0x20]
    5078: ad0217e4     	stp	q4, q5, [sp, #0x40]
    507c: ad031fe6     	stp	q6, q7, [sp, #0x60]
    5080: 373000e1     	tbnz	w1, #0x6, 0x509c <marble_sdm_open_compat.cfi+0x60>
    5084: 52a00828     	mov	w8, #0x410000           // =4259840
    5088: 0a080268     	and	w8, w19, w8
    508c: 7150411f     	cmp	w8, #0x410, lsl #12     // =0x410000
    5090: 54000060     	b.eq	0x509c <marble_sdm_open_compat.cfi+0x60>
    5094: 2a1f03f4     	mov	w20, wzr
    5098: 14000017     	b	0x50f4 <marble_sdm_open_compat.cfi+0xb8>
    509c: 928005e8     	mov	x8, #-0x30              // =-48
    50a0: 910003e9     	mov	x9, sp
    50a4: d10143ab     	sub	x11, x29, #0x50
    50a8: f2dff008     	movk	x8, #0xff80, lsl #32
    50ac: 91020129     	add	x9, x9, #0x80
    50b0: 910143aa     	add	x10, x29, #0x50
    50b4: a93f23a9     	stp	x9, x8, [x29, #-0x10]
    50b8: 928005e8     	mov	x8, #-0x30              // =-48
    50bc: 9100c169     	add	x9, x11, #0x30
    50c0: a93e27aa     	stp	x10, x9, [x29, #-0x20]
    50c4: 36f80108     	tbz	w8, #0x1f, 0x50e4 <marble_sdm_open_compat.cfi+0xa8>
    50c8: 11002109     	add	w9, w8, #0x8
    50cc: 3100211f     	cmn	w8, #0x8
    50d0: b81f83a9     	stur	w9, [x29, #-0x8]
    50d4: 54000088     	b.hi	0x50e4 <marble_sdm_open_compat.cfi+0xa8>
    50d8: f85e83a9     	ldur	x9, [x29, #-0x18]
    50dc: 8b080128     	add	x8, x9, x8
    50e0: 14000004     	b	0x50f0 <marble_sdm_open_compat.cfi+0xb4>
    50e4: f85e03a8     	ldur	x8, [x29, #-0x20]
    50e8: 91002109     	add	x9, x8, #0x8
    50ec: f81e03a9     	stur	x9, [x29, #-0x20]
    50f0: b9400114     	ldr	w20, [x8]
    50f4: b0000056     	adrp	x22, 0xe000 <__errno+0xe000>
    50f8: d503201f     	nop
    50fc: 10007bf7     	adr	x23, 0x6078 <marble_sdm_open_compat>
    5100: f9413ac8     	ldr	x8, [x22, #0x270]
    5104: eb17011f     	cmp	x8, x23
    5108: 540007e1     	b.ne	0x5204 <marble_sdm_open_compat.cfi+0x1c8>
    510c: aa1503e0     	mov	x0, x21
    5110: 2a1303e1     	mov	w1, w19
    5114: 2a1403e2     	mov	w2, w20
    5118: d63f0100     	blr	x8
    511c: 36f80640     	tbz	w0, #0x1f, 0x51e4 <marble_sdm_open_compat.cfi+0x1a8>
    5120: 2a0003f8     	mov	w24, w0
    5124: 940003e5     	bl	0x60b8 <__errno@plt>
    5128: b40002d5     	cbz	x21, 0x5180 <marble_sdm_open_compat.cfi+0x144>
    512c: b9400008     	ldr	w8, [x0]
    5130: 7100091f     	cmp	w8, #0x2
    5134: 54000261     	b.ne	0x5180 <marble_sdm_open_compat.cfi+0x144>
    5138: 394002a8     	ldrb	w8, [x21]
    513c: 2a1803e0     	mov	w0, w24
    5140: 34000248     	cbz	w8, 0x5188 <marble_sdm_open_compat.cfi+0x14c>
    5144: 910006ab     	add	x11, x21, #0x1
    5148: d503201f     	nop
    514c: 10fd9c6a     	adr	x10, 0x4d8 <__errno+0x4d8>
    5150: 2a0803e9     	mov	w9, w8
    5154: 3840154c     	ldrb	w12, [x10], #0x1
    5158: 6b0c013f     	cmp	w9, w12
    515c: 54000081     	b.ne	0x516c <marble_sdm_open_compat.cfi+0x130>
    5160: 38401569     	ldrb	w9, [x11], #0x1
    5164: 35ffff89     	cbnz	w9, 0x5154 <marble_sdm_open_compat.cfi+0x118>
    5168: 3940014c     	ldrb	w12, [x10]
    516c: 6b0c013f     	cmp	w9, w12
    5170: 54000121     	b.ne	0x5194 <marble_sdm_open_compat.cfi+0x158>
    5174: f0ffffc0     	adrp	x0, 0x0 <__errno>
    5178: 91142800     	add	x0, x0, #0x50a
    517c: 14000014     	b	0x51cc <marble_sdm_open_compat.cfi+0x190>
    5180: 2a1803e0     	mov	w0, w24
    5184: 14000018     	b	0x51e4 <marble_sdm_open_compat.cfi+0x1a8>
    5188: f0ffffc9     	adrp	x9, 0x0 <__errno>
    518c: 9115c129     	add	x9, x9, #0x570
    5190: 1400000a     	b	0x51b8 <marble_sdm_open_compat.cfi+0x17c>
    5194: 910006aa     	add	x10, x21, #0x1
    5198: f0ffffc9     	adrp	x9, 0x0 <__errno>
    519c: 9115c129     	add	x9, x9, #0x570
    51a0: 3940012b     	ldrb	w11, [x9]
    51a4: 6b0b011f     	cmp	w8, w11
    51a8: 54000081     	b.ne	0x51b8 <marble_sdm_open_compat.cfi+0x17c>
    51ac: 38401548     	ldrb	w8, [x10], #0x1
    51b0: 91000529     	add	x9, x9, #0x1
    51b4: 35ffff68     	cbnz	w8, 0x51a0 <marble_sdm_open_compat.cfi+0x164>
    51b8: 39400129     	ldrb	w9, [x9]
    51bc: 6b09011f     	cmp	w8, w9
    51c0: 54000121     	b.ne	0x51e4 <marble_sdm_open_compat.cfi+0x1a8>
    51c4: f0ffffc0     	adrp	x0, 0x0 <__errno>
    51c8: 9114ec00     	add	x0, x0, #0x53b
    51cc: f9413ad5     	ldr	x21, [x22, #0x270]
    51d0: eb1702bf     	cmp	x21, x23
    51d4: 540002a1     	b.ne	0x5228 <marble_sdm_open_compat.cfi+0x1ec>
    51d8: 2a1303e1     	mov	w1, w19
    51dc: 2a1403e2     	mov	w2, w20
    51e0: d63f02a0     	blr	x21
    51e4: a9514ff4     	ldp	x20, x19, [sp, #0x110]
    51e8: f94073fc     	ldr	x28, [sp, #0xe0]
    51ec: a95057f6     	ldp	x22, x21, [sp, #0x100]
    51f0: a94f5ff8     	ldp	x24, x23, [sp, #0xf0]
    51f4: a94d7bfd     	ldp	x29, x30, [sp, #0xd0]
    51f8: 910483ff     	add	sp, sp, #0x120
    51fc: d50323bf     	autiasp
    5200: d65f03c0     	ret
    5204: d29792a0     	mov	x0, #0xbc95             // =48277
    5208: aa0803e1     	mov	x1, x8
    520c: aa0803f8     	mov	x24, x8
    5210: f2b63640     	movk	x0, #0xb1b2, lsl #16
    5214: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
    5218: f2e48140     	movk	x0, #0x240a, lsl #48
    521c: 940003a1     	bl	0x60a0 <__cfi_slowpath@plt>
    5220: aa1803e8     	mov	x8, x24
    5224: 17ffffba     	b	0x510c <marble_sdm_open_compat.cfi+0xd0>
    5228: d29792a8     	mov	x8, #0xbc95             // =48277
    522c: aa0003f6     	mov	x22, x0
    5230: aa1503e1     	mov	x1, x21
    5234: f2b63648     	movk	x8, #0xb1b2, lsl #16
    5238: f2d9d9e8     	movk	x8, #0xcecf, lsl #32
    523c: f2e48148     	movk	x8, #0x240a, lsl #48
    5240: aa0803e0     	mov	x0, x8
    5244: 94000397     	bl	0x60a0 <__cfi_slowpath@plt>
    5248: aa1603e0     	mov	x0, x22
    524c: 17ffffe3     	b	0x51d8 <marble_sdm_open_compat.cfi+0x19c>

0000000000005250 <__cfi_check_fail>:
    5250: d503245f     	bti	c
    5254: b40000c0     	cbz	x0, 0x526c <__cfi_check_fail+0x1c>
    5258: 39400008     	ldrb	w8, [x0]
    525c: 7100111f     	cmp	w8, #0x4
    5260: 54000063     	b.lo	0x526c <__cfi_check_fail+0x1c>
    5264: 54000060     	b.eq	0x5270 <__cfi_check_fail+0x20>
    5268: d65f03c0     	ret
    526c: d42aa040     	brk	#0x5502
    5270: d42aa040     	brk	#0x5502
		...

0000000000006000 <__cfi_check>:
    6000: d503245f     	bti	c
    6004: d29792a8     	mov	x8, #0xbc95             // =48277
    6008: f2b63648     	movk	x8, #0xb1b2, lsl #16
    600c: f2d9d9e8     	movk	x8, #0xcecf, lsl #32
    6010: f2e48148     	movk	x8, #0x240a, lsl #48
    6014: eb08001f     	cmp	x0, x8
    6018: 54000140     	b.eq	0x6040 <__cfi_check+0x40>
    601c: d2979aa8     	mov	x8, #0xbcd5             // =48341
    6020: f2af5b08     	movk	x8, #0x7ad8, lsl #16
    6024: f2d41f68     	movk	x8, #0xa0fb, lsl #32
    6028: f2efc088     	movk	x8, #0x7e04, lsl #48
    602c: eb08001f     	cmp	x0, x8
    6030: 54000101     	b.ne	0x6050 <__cfi_check+0x50>
    6034: d503201f     	nop
    6038: 100001c8     	adr	x8, 0x6070 <install_private_adapter>
    603c: 14000003     	b	0x6048 <__cfi_check+0x48>
    6040: d503201f     	nop
    6044: 100001a8     	adr	x8, 0x6078 <marble_sdm_open_compat>
    6048: eb08003f     	cmp	x1, x8
    604c: 540000c0     	b.eq	0x6064 <__cfi_check+0x64>
    6050: b40000c2     	cbz	x2, 0x6068 <__cfi_check+0x68>
    6054: 39400048     	ldrb	w8, [x2]
    6058: 7100111f     	cmp	w8, #0x4
    605c: 54000063     	b.lo	0x6068 <__cfi_check+0x68>
    6060: 54000060     	b.eq	0x606c <__cfi_check+0x6c>
    6064: d65f03c0     	ret
    6068: d42aa040     	brk	#0x5502
    606c: d42aa040     	brk	#0x5502

0000000000006070 <install_private_adapter>:
    6070: d503245f     	bti	c
    6074: 17fffbe3     	b	0x5000 <install_private_adapter.cfi>

0000000000006078 <marble_sdm_open_compat>:
    6078: d503245f     	bti	c
    607c: 17fffbf0     	b	0x503c <marble_sdm_open_compat.cfi>

Disassembly of section .plt:

0000000000006080 <.plt>:
    6080: d503245f     	bti	c
    6084: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    6088: 90000030     	adrp	x16, 0xa000 <__errno@plt+0x3f48>
    608c: f9412e11     	ldr	x17, [x16, #0x258]
    6090: 91096210     	add	x16, x16, #0x258
    6094: d61f0220     	br	x17
    6098: d503201f     	nop
    609c: d503201f     	nop

00000000000060a0 <__cfi_slowpath@plt>:
    60a0: 90000030     	adrp	x16, 0xa000 <__errno@plt+0x3f48>
    60a4: f9413211     	ldr	x17, [x16, #0x260]
    60a8: 91098210     	add	x16, x16, #0x260
    60ac: d61f0220     	br	x17
    60b0: d503201f     	nop
    60b4: d503201f     	nop

00000000000060b8 <__errno@plt>:
    60b8: 90000030     	adrp	x16, 0xa000 <__errno@plt+0x3f48>
    60bc: f9413611     	ldr	x17, [x16, #0x268]
    60c0: 9109a210     	add	x16, x16, #0x268
    60c4: d61f0220     	br	x17
    60c8: d503201f     	nop
    60cc: d503201f     	nop
