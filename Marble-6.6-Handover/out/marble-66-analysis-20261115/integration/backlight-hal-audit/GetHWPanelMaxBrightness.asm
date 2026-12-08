00000000000bb888 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()>:
   bb888: d503233f     	paciasp
   bb88c: fc1b0fe8     	str	d8, [sp, #-0x50]!
   bb890: a900fbfd     	stp	x29, x30, [sp, #0x8]
   bb894: f9000ffc     	str	x28, [sp, #0x18]
   bb898: a9025ff8     	stp	x24, x23, [sp, #0x20]
   bb89c: a90357f6     	stp	x22, x21, [sp, #0x30]
   bb8a0: a9044ff4     	stp	x20, x19, [sp, #0x40]
   bb8a4: 910023fd     	add	x29, sp, #0x8
   bb8a8: d11083ff     	sub	sp, sp, #0x420
   bb8ac: d53bd057     	mrs	x23, TPIDR_EL0
   bb8b0: f94016e8     	ldr	x8, [x23, #0x28]
   bb8b4: 900000b8     	adrp	x24, 0xcf000
   bb8b8: aa0003f3     	mov	x19, x0
   bb8bc: d286e3a0     	mov	x0, #0x371d             // =14109
   bb8c0: f81f03a8     	stur	x8, [x29, #-0x10]
   bb8c4: f9414b18     	ldr	x24, [x24, #0x290]
   bb8c8: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bb8cc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bb8d0: f2e12cc0     	movk	x0, #0x966, lsl #48
   bb8d4: f9400314     	ldr	x20, [x24]
   bb8d8: f9400295     	ldr	x21, [x20]
   bb8dc: aa1503e1     	mov	x1, x21
   bb8e0: 94003794     	bl	0xc9730 <__cfi_slowpath@plt>
   bb8e4: f94016a8     	ldr	x8, [x21, #0x28]
   bb8e8: 90fffb81     	adrp	x1, 0x2b000
   bb8ec: d0fffb82     	adrp	x2, 0x2d000
   bb8f0: f0fffba3     	adrp	x3, 0x32000
   bb8f4: 910bdc21     	add	x1, x1, #0x2f7
   bb8f8: 91194042     	add	x2, x2, #0x650
   bb8fc: 9100b463     	add	x3, x3, #0x2d
   bb900: aa1403e0     	mov	x0, x20
   bb904: d63f0100     	blr	x8
   bb908: 910063e0     	add	x0, sp, #0x18
   bb90c: 52808002     	mov	w2, #0x400              // =1024
   bb910: 2a1f03e1     	mov	w1, wzr
   bb914: 9400388b     	bl	0xc9b40 <memset@plt>
   bb918: b0fffb82     	adrp	x2, 0x2c000
   bb91c: 52a86fe8     	mov	w8, #0x437f0000         // =1132396544
   bb920: 91200261     	add	x1, x19, #0x800
   bb924: 9129c442     	add	x2, x2, #0xa71
   bb928: 910003e0     	mov	x0, sp
   bb92c: b9042e68     	str	w8, [x19, #0x42c]
   bb930: a9007fff     	stp	xzr, xzr, [sp]
   bb934: f9000bff     	str	xzr, [sp, #0x10]
   bb938: 910003f5     	mov	x21, sp
   bb93c: 97ffff91     	bl	0xbb780 <sdm::HWPeripheralDRM::SetVMReqState()+0x2c0>
   bb940: b9481e68     	ldr	w8, [x19, #0x81c]
   bb944: 36f80268     	tbz	w8, #0x1f, 0xbb990 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x108>
   bb948: 900000a8     	adrp	x8, 0xcf000
   bb94c: f9420d08     	ldr	x8, [x8, #0x418]
   bb950: d29792a0     	mov	x0, #0xbc95             // =48277
   bb954: f2b63640     	movk	x0, #0xb1b2, lsl #16
   bb958: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
   bb95c: f9400114     	ldr	x20, [x8]
   bb960: f2e48140     	movk	x0, #0x240a, lsl #48
   bb964: aa1403e1     	mov	x1, x20
   bb968: 94003772     	bl	0xc9730 <__cfi_slowpath@plt>
   bb96c: 394003e8     	ldrb	w8, [sp]
   bb970: f9400be9     	ldr	x9, [sp, #0x10]
   bb974: b24002b5     	orr	x21, x21, #0x1
   bb978: 2a1f03e1     	mov	w1, wzr
   bb97c: 7200011f     	tst	w8, #0x1
   bb980: 9a8902a0     	csel	x0, x21, x9, eq
   bb984: d63f0280     	blr	x20
   bb988: b9081e60     	str	w0, [x19, #0x81c]
   bb98c: 37f80e80     	tbnz	w0, #0x1f, 0xbbb5c <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x2d4>
   bb990: 900000a8     	adrp	x8, 0xcf000
   bb994: f9421108     	ldr	x8, [x8, #0x420]
   bb998: d28bc0e0     	mov	x0, #0x5e07             // =24071
   bb99c: f2ab6d60     	movk	x0, #0x5b6b, lsl #16
   bb9a0: f2d8a920     	movk	x0, #0xc549, lsl #32
   bb9a4: f9400114     	ldr	x20, [x8]
   bb9a8: f2fbe900     	movk	x0, #0xdf48, lsl #48
   bb9ac: aa1403e1     	mov	x1, x20
   bb9b0: 94003760     	bl	0xc9730 <__cfi_slowpath@plt>
   bb9b4: b9481e60     	ldr	w0, [x19, #0x81c]
   bb9b8: 910063e1     	add	x1, sp, #0x18
   bb9bc: 52808002     	mov	w2, #0x400              // =1024
   bb9c0: aa1f03e3     	mov	x3, xzr
   bb9c4: d63f0280     	blr	x20
   bb9c8: f100041f     	cmp	x0, #0x1
   bb9cc: 5400036b     	b.lt	0xbba38 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x1b0>
   bb9d0: 910063e0     	add	x0, sp, #0x18
   bb9d4: 94003f5f     	bl	0xcb750 <atof@plt>
   bb9d8: 1e624000     	fcvt	s0, d0
   bb9dc: bd042e60     	str	s0, [x19, #0x42c]
   bb9e0: 900000a8     	adrp	x8, 0xcf000
   bb9e4: f9417908     	ldr	x8, [x8, #0x2f0]
   bb9e8: 39400108     	ldrb	w8, [x8]
   bb9ec: 362004e8     	tbz	w8, #0x4, 0xbba88 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x200>
   bb9f0: f9400314     	ldr	x20, [x24]
   bb9f4: d286e3a0     	mov	x0, #0x371d             // =14109
   bb9f8: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bb9fc: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bba00: f9400295     	ldr	x21, [x20]
   bba04: f2e12cc0     	movk	x0, #0x966, lsl #48
   bba08: 1e22c008     	fcvt	d8, s0
   bba0c: aa1503e1     	mov	x1, x21
   bba10: 94003748     	bl	0xc9730 <__cfi_slowpath@plt>
   bba14: f9400aa8     	ldr	x8, [x21, #0x10]
   bba18: f0fffb41     	adrp	x1, 0x26000
   bba1c: d0fffb82     	adrp	x2, 0x2d000
   bba20: 91322c21     	add	x1, x1, #0xc8b
   bba24: 91194042     	add	x2, x2, #0x650
   bba28: aa1403e0     	mov	x0, x20
   bba2c: 4ea81d00     	mov	v0.16b, v8.16b
   bba30: d63f0100     	blr	x8
   bba34: 14000015     	b	0xbba88 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x200>
   bba38: f9400314     	ldr	x20, [x24]
   bba3c: 940039d5     	bl	0xca190 <__errno@plt>
   bba40: b9400000     	ldr	w0, [x0]
   bba44: 940039d7     	bl	0xca1a0 <strerror@plt>
   bba48: f9400295     	ldr	x21, [x20]
   bba4c: aa0003f6     	mov	x22, x0
   bba50: d286e3a0     	mov	x0, #0x371d             // =14109
   bba54: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bba58: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bba5c: f2e12cc0     	movk	x0, #0x966, lsl #48
   bba60: aa1503e1     	mov	x1, x21
   bba64: 94003733     	bl	0xc9730 <__cfi_slowpath@plt>
   bba68: f94002a8     	ldr	x8, [x21]
   bba6c: d0fffb61     	adrp	x1, 0x29000
   bba70: d0fffb82     	adrp	x2, 0x2d000
   bba74: 913c1c21     	add	x1, x1, #0xf07
   bba78: 91194042     	add	x2, x2, #0x650
   bba7c: aa1403e0     	mov	x0, x20
   bba80: aa1603e3     	mov	x3, x22
   bba84: d63f0100     	blr	x8
   bba88: f9400314     	ldr	x20, [x24]
   bba8c: 394003e8     	ldrb	w8, [sp]
   bba90: bd442e60     	ldr	s0, [x19, #0x42c]
   bba94: f9400be9     	ldr	x9, [sp, #0x10]
   bba98: f9400293     	ldr	x19, [x20]
   bba9c: d286e3a0     	mov	x0, #0x371d             // =14109
   bbaa0: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bbaa4: 910003ea     	mov	x10, sp
   bbaa8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bbaac: b240014a     	orr	x10, x10, #0x1
   bbab0: 7200011f     	tst	w8, #0x1
   bbab4: f2e12cc0     	movk	x0, #0x966, lsl #48
   bbab8: aa1303e1     	mov	x1, x19
   bbabc: 9a890155     	csel	x21, x10, x9, eq
   bbac0: 1e22c008     	fcvt	d8, s0
   bbac4: 9400371b     	bl	0xc9730 <__cfi_slowpath@plt>
   bbac8: f9401268     	ldr	x8, [x19, #0x20]
   bbacc: f0fffba1     	adrp	x1, 0x32000
   bbad0: d0fffb82     	adrp	x2, 0x2d000
   bbad4: 913c7821     	add	x1, x1, #0xf1e
   bbad8: 91194042     	add	x2, x2, #0x650
   bbadc: aa1403e0     	mov	x0, x20
   bbae0: aa1503e3     	mov	x3, x21
   bbae4: 4ea81d00     	mov	v0.16b, v8.16b
   bbae8: d63f0100     	blr	x8
   bbaec: 394003e8     	ldrb	w8, [sp]
   bbaf0: 36000068     	tbz	w8, #0x0, 0xbbafc <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x274>
   bbaf4: f9400be0     	ldr	x0, [sp, #0x10]
   bbaf8: 940036da     	bl	0xc9660 <_ZdlPv@plt>
   bbafc: f9400313     	ldr	x19, [x24]
   bbb00: d286e3a0     	mov	x0, #0x371d             // =14109
   bbb04: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bbb08: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bbb0c: f9400274     	ldr	x20, [x19]
   bbb10: f2e12cc0     	movk	x0, #0x966, lsl #48
   bbb14: aa1403e1     	mov	x1, x20
   bbb18: 94003706     	bl	0xc9730 <__cfi_slowpath@plt>
   bbb1c: f9401a88     	ldr	x8, [x20, #0x30]
   bbb20: aa1303e0     	mov	x0, x19
   bbb24: d63f0100     	blr	x8
   bbb28: f94016e8     	ldr	x8, [x23, #0x28]
   bbb2c: f85f03a9     	ldur	x9, [x29, #-0x10]
   bbb30: eb09011f     	cmp	x8, x9
   bbb34: 540004c1     	b.ne	0xbbbcc <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x344>
   bbb38: 911083ff     	add	sp, sp, #0x420
   bbb3c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
   bbb40: a94357f6     	ldp	x22, x21, [sp, #0x30]
   bbb44: a9425ff8     	ldp	x24, x23, [sp, #0x20]
   bbb48: f9400ffc     	ldr	x28, [sp, #0x18]
   bbb4c: a940fbfd     	ldp	x29, x30, [sp, #0x8]
   bbb50: fc4507e8     	ldr	d8, [sp], #0x50
   bbb54: d50323bf     	autiasp
   bbb58: d65f03c0     	ret
   bbb5c: 394003e8     	ldrb	w8, [sp]
   bbb60: f9400be9     	ldr	x9, [sp, #0x10]
   bbb64: f9400313     	ldr	x19, [x24]
   bbb68: 7200011f     	tst	w8, #0x1
   bbb6c: 9a8902b4     	csel	x20, x21, x9, eq
   bbb70: 94003988     	bl	0xca190 <__errno@plt>
   bbb74: b9400000     	ldr	w0, [x0]
   bbb78: 9400398a     	bl	0xca1a0 <strerror@plt>
   bbb7c: f9400275     	ldr	x21, [x19]
   bbb80: aa0003f6     	mov	x22, x0
   bbb84: d286e3a0     	mov	x0, #0x371d             // =14109
   bbb88: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bbb8c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bbb90: f2e12cc0     	movk	x0, #0x966, lsl #48
   bbb94: aa1503e1     	mov	x1, x21
   bbb98: 940036e6     	bl	0xc9730 <__cfi_slowpath@plt>
   bbb9c: f94002a8     	ldr	x8, [x21]
   bbba0: f0fffba1     	adrp	x1, 0x32000
   bbba4: d0fffb82     	adrp	x2, 0x2d000
   bbba8: 913b5421     	add	x1, x1, #0xed5
   bbbac: 91194042     	add	x2, x2, #0x650
   bbbb0: aa1303e0     	mov	x0, x19
   bbbb4: aa1403e3     	mov	x3, x20
   bbbb8: aa1603e4     	mov	x4, x22
   bbbbc: d63f0100     	blr	x8
   bbbc0: 394003e8     	ldrb	w8, [sp]
   bbbc4: 3707f988     	tbnz	w8, #0x0, 0xbbaf4 <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x26c>
   bbbc8: 17ffffcd     	b	0xbbafc <sdm::HWPeripheralDRM::GetHWPanelMaxBrightness()+0x274>
   bbbcc: 940036ad     	bl	0xc9680 <__stack_chk_fail@plt>

