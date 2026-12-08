00000000000bbf84 <sdm::HWPeripheralDRM::InitBrightnessFd()>:
   bbf84: d503233f     	paciasp
   bbf88: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
   bbf8c: f9000bfc     	str	x28, [sp, #0x10]
   bbf90: a90267fa     	stp	x26, x25, [sp, #0x20]
   bbf94: a9035ff8     	stp	x24, x23, [sp, #0x30]
   bbf98: a90457f6     	stp	x22, x21, [sp, #0x40]
   bbf9c: a9054ff4     	stp	x20, x19, [sp, #0x50]
   bbfa0: 910003fd     	mov	x29, sp
   bbfa4: d11103ff     	sub	sp, sp, #0x440
   bbfa8: d53bd058     	mrs	x24, TPIDR_EL0
   bbfac: f9401708     	ldr	x8, [x24, #0x28]
   bbfb0: aa0003f3     	mov	x19, x0
   bbfb4: 9100e3e0     	add	x0, sp, #0x38
   bbfb8: 52808002     	mov	w2, #0x400              // =1024
   bbfbc: 2a1f03e1     	mov	w1, wzr
   bbfc0: f81f83a8     	stur	x8, [x29, #-0x8]
   bbfc4: 940036df     	bl	0xc9b40 <memset@plt>
   bbfc8: b9450668     	ldr	w8, [x19, #0x504]
   bbfcc: 71000504     	subs	w4, w8, #0x1
   bbfd0: 54001403     	b.lo	0xbc250 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x2cc>
   bbfd4: f0fffba3     	adrp	x3, 0x32000
   bbfd8: 913d8c63     	add	x3, x3, #0xf63
   bbfdc: 9100e3e0     	add	x0, sp, #0x38
   bbfe0: 52808001     	mov	w1, #0x400              // =1024
   bbfe4: 52808002     	mov	w2, #0x400              // =1024
   bbfe8: 97fe4da0     	bl	0x4f668 <sdm::CoreIPCVmCallbackImpl::SendPanelBootParams()+0x2fc>
   bbfec: 911fa260     	add	x0, x19, #0x7e8
   bbff0: 9100e3e1     	add	x1, sp, #0x38
   bbff4: 9400375b     	bl	0xc9d60 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6assignEPKc@plt>
   bbff8: b9450668     	ldr	w8, [x19, #0x504]
   bbffc: 71000504     	subs	w4, w8, #0x1
   bc000: 54001283     	b.lo	0xbc250 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x2cc>
   bc004: d0fffb63     	adrp	x3, 0x2a000
   bc008: 912f7c63     	add	x3, x3, #0xbdf
   bc00c: 9100e3e0     	add	x0, sp, #0x38
   bc010: 52808001     	mov	w1, #0x400              // =1024
   bc014: 52808002     	mov	w2, #0x400              // =1024
   bc018: 97fe4d94     	bl	0x4f668 <sdm::CoreIPCVmCallbackImpl::SendPanelBootParams()+0x2fc>
   bc01c: 91200274     	add	x20, x19, #0x800
   bc020: 9100e3e1     	add	x1, sp, #0x38
   bc024: aa1403e0     	mov	x0, x20
   bc028: 9400374e     	bl	0xc9d60 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEE6assignEPKc@plt>
   bc02c: 90fffb82     	adrp	x2, 0x2c000
   bc030: 9129c442     	add	x2, x2, #0xa71
   bc034: 910083e0     	add	x0, sp, #0x20
   bc038: aa1403e1     	mov	x1, x20
   bc03c: a9027fff     	stp	xzr, xzr, [sp, #0x20]
   bc040: f9001bff     	str	xzr, [sp, #0x30]
   bc044: 910083f5     	add	x21, sp, #0x20
   bc048: 97fffdce     	bl	0xbb780 <sdm::HWPeripheralDRM::SetVMReqState()+0x2c0>
   bc04c: f0fffb82     	adrp	x2, 0x2f000
   bc050: 911c5042     	add	x2, x2, #0x714
   bc054: 910023e0     	add	x0, sp, #0x8
   bc058: aa1403e1     	mov	x1, x20
   bc05c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
   bc060: f9000fff     	str	xzr, [sp, #0x18]
   bc064: 910023f9     	add	x25, sp, #0x8
   bc068: 97fffdc6     	bl	0xbb780 <sdm::HWPeripheralDRM::SetVMReqState()+0x2c0>
   bc06c: f000009a     	adrp	x26, 0xcf000
   bc070: f9420f5a     	ldr	x26, [x26, #0x418]
   bc074: d29792a0     	mov	x0, #0xbc95             // =48277
   bc078: f2b63640     	movk	x0, #0xb1b2, lsl #16
   bc07c: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
   bc080: f9400354     	ldr	x20, [x26]
   bc084: f2e48140     	movk	x0, #0x240a, lsl #48
   bc088: aa1403e1     	mov	x1, x20
   bc08c: 940035a9     	bl	0xc9730 <__cfi_slowpath@plt>
   bc090: 394083e8     	ldrb	w8, [sp, #0x20]
   bc094: f9401be9     	ldr	x9, [sp, #0x30]
   bc098: b24002b5     	orr	x21, x21, #0x1
   bc09c: 2a1f03e1     	mov	w1, wzr
   bc0a0: 7200011f     	tst	w8, #0x1
   bc0a4: 9a8902a0     	csel	x0, x21, x9, eq
   bc0a8: d63f0280     	blr	x20
   bc0ac: b9081e60     	str	w0, [x19, #0x81c]
   bc0b0: 36f80380     	tbz	w0, #0x1f, 0xbc120 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x19c>
   bc0b4: f0000088     	adrp	x8, 0xcf000
   bc0b8: f9414908     	ldr	x8, [x8, #0x290]
   bc0bc: 394083e9     	ldrb	w9, [sp, #0x20]
   bc0c0: f9401bea     	ldr	x10, [sp, #0x30]
   bc0c4: f9400114     	ldr	x20, [x8]
   bc0c8: 7200013f     	tst	w9, #0x1
   bc0cc: 9a8a02b5     	csel	x21, x21, x10, eq
   bc0d0: 94003830     	bl	0xca190 <__errno@plt>
   bc0d4: b9400000     	ldr	w0, [x0]
   bc0d8: 94003832     	bl	0xca1a0 <strerror@plt>
   bc0dc: f9400296     	ldr	x22, [x20]
   bc0e0: aa0003f7     	mov	x23, x0
   bc0e4: d286e3a0     	mov	x0, #0x371d             // =14109
   bc0e8: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bc0ec: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bc0f0: f2e12cc0     	movk	x0, #0x966, lsl #48
   bc0f4: aa1603e1     	mov	x1, x22
   bc0f8: 9400358e     	bl	0xc9730 <__cfi_slowpath@plt>
   bc0fc: f94006c8     	ldr	x8, [x22, #0x8]
   bc100: d0fffba1     	adrp	x1, 0x32000
   bc104: 90fffb62     	adrp	x2, 0x28000
   bc108: 913b5421     	add	x1, x1, #0xed5
   bc10c: 912f8842     	add	x2, x2, #0xbe2
   bc110: aa1403e0     	mov	x0, x20
   bc114: aa1503e3     	mov	x3, x21
   bc118: aa1703e4     	mov	x4, x23
   bc11c: d63f0100     	blr	x8
   bc120: f9400354     	ldr	x20, [x26]
   bc124: d29792a0     	mov	x0, #0xbc95             // =48277
   bc128: f2b63640     	movk	x0, #0xb1b2, lsl #16
   bc12c: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
   bc130: f2e48140     	movk	x0, #0x240a, lsl #48
   bc134: aa1403e1     	mov	x1, x20
   bc138: 9400357e     	bl	0xc9730 <__cfi_slowpath@plt>
   bc13c: 394023e8     	ldrb	w8, [sp, #0x8]
   bc140: f9400fe9     	ldr	x9, [sp, #0x18]
   bc144: b2400335     	orr	x21, x25, #0x1
   bc148: 52800041     	mov	w1, #0x2                // =2
   bc14c: 7200011f     	tst	w8, #0x1
   bc150: 9a8902a0     	csel	x0, x21, x9, eq
   bc154: d63f0280     	blr	x20
   bc158: b9081a60     	str	w0, [x19, #0x818]
   bc15c: 37f803e0     	tbnz	w0, #0x1f, 0xbc1d8 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x254>
   bc160: 52800148     	mov	w8, #0xa                // =10
   bc164: b9085e60     	str	w0, [x19, #0x85c]
   bc168: 7910c268     	strh	w8, [x19, #0x860]
   bc16c: f0000082     	adrp	x2, 0xcf000
   bc170: f9425c42     	ldr	x2, [x2, #0x4b8]
   bc174: 9121a260     	add	x0, x19, #0x868
   bc178: aa1f03e1     	mov	x1, xzr
   bc17c: aa1303e3     	mov	x3, x19
   bc180: 94003624     	bl	0xc9a10 <pthread_create@plt>
   bc184: 394023e8     	ldrb	w8, [sp, #0x8]
   bc188: 36000068     	tbz	w8, #0x0, 0xbc194 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x210>
   bc18c: f9400fe0     	ldr	x0, [sp, #0x18]
   bc190: 94003534     	bl	0xc9660 <_ZdlPv@plt>
   bc194: 394083e8     	ldrb	w8, [sp, #0x20]
   bc198: 36000068     	tbz	w8, #0x0, 0xbc1a4 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x220>
   bc19c: f9401be0     	ldr	x0, [sp, #0x30]
   bc1a0: 94003530     	bl	0xc9660 <_ZdlPv@plt>
   bc1a4: f9401708     	ldr	x8, [x24, #0x28]
   bc1a8: f85f83a9     	ldur	x9, [x29, #-0x8]
   bc1ac: eb09011f     	cmp	x8, x9
   bc1b0: 54000541     	b.ne	0xbc258 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x2d4>
   bc1b4: 911103ff     	add	sp, sp, #0x440
   bc1b8: a9454ff4     	ldp	x20, x19, [sp, #0x50]
   bc1bc: a94457f6     	ldp	x22, x21, [sp, #0x40]
   bc1c0: a9435ff8     	ldp	x24, x23, [sp, #0x30]
   bc1c4: a94267fa     	ldp	x26, x25, [sp, #0x20]
   bc1c8: f9400bfc     	ldr	x28, [sp, #0x10]
   bc1cc: a8c67bfd     	ldp	x29, x30, [sp], #0x60
   bc1d0: d50323bf     	autiasp
   bc1d4: d65f03c0     	ret
   bc1d8: f0000088     	adrp	x8, 0xcf000
   bc1dc: f9414908     	ldr	x8, [x8, #0x290]
   bc1e0: 394023e9     	ldrb	w9, [sp, #0x8]
   bc1e4: f9400fea     	ldr	x10, [sp, #0x18]
   bc1e8: f9400113     	ldr	x19, [x8]
   bc1ec: 7200013f     	tst	w9, #0x1
   bc1f0: 9a8a02b4     	csel	x20, x21, x10, eq
   bc1f4: 940037e7     	bl	0xca190 <__errno@plt>
   bc1f8: b9400000     	ldr	w0, [x0]
   bc1fc: 940037e9     	bl	0xca1a0 <strerror@plt>
   bc200: f9400275     	ldr	x21, [x19]
   bc204: aa0003f6     	mov	x22, x0
   bc208: d286e3a0     	mov	x0, #0x371d             // =14109
   bc20c: f2ac3560     	movk	x0, #0x61ab, lsl #16
   bc210: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   bc214: f2e12cc0     	movk	x0, #0x966, lsl #48
   bc218: aa1503e1     	mov	x1, x21
   bc21c: 94003545     	bl	0xc9730 <__cfi_slowpath@plt>
   bc220: f94006a8     	ldr	x8, [x21, #0x8]
   bc224: b0fffb81     	adrp	x1, 0x2d000
   bc228: 90fffb62     	adrp	x2, 0x28000
   bc22c: 91304021     	add	x1, x1, #0xc10
   bc230: 912f8842     	add	x2, x2, #0xbe2
   bc234: aa1303e0     	mov	x0, x19
   bc238: aa1403e3     	mov	x3, x20
   bc23c: aa1603e4     	mov	x4, x22
   bc240: d63f0100     	blr	x8
   bc244: 394023e8     	ldrb	w8, [sp, #0x8]
   bc248: 3707fa28     	tbnz	w8, #0x0, 0xbc18c <sdm::HWPeripheralDRM::InitBrightnessFd()+0x208>
   bc24c: 17ffffd2     	b	0xbc194 <sdm::HWPeripheralDRM::InitBrightnessFd()+0x210>
   bc250: 528002a0     	mov	w0, #0x15               // =21
   bc254: 94003507     	bl	0xc9670 <abort@plt>
   bc258: 9400350a     	bl	0xc9680 <__stack_chk_fail@plt>

