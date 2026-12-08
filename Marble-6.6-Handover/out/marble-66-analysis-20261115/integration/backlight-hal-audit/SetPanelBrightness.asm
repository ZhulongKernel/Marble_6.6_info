00000000000b8e0c <sdm::HWPeripheralDRM::SetPanelBrightness(int)>:
   b8e0c: d503233f     	paciasp
   b8e10: d10243ff     	sub	sp, sp, #0x90
   b8e14: a9037bfd     	stp	x29, x30, [sp, #0x30]
   b8e18: f90023fb     	str	x27, [sp, #0x40]
   b8e1c: a90567fa     	stp	x26, x25, [sp, #0x50]
   b8e20: a9065ff8     	stp	x24, x23, [sp, #0x60]
   b8e24: a90757f6     	stp	x22, x21, [sp, #0x70]
   b8e28: a9084ff4     	stp	x20, x19, [sp, #0x80]
   b8e2c: 9100c3fd     	add	x29, sp, #0x30
   b8e30: d53bd05a     	mrs	x26, TPIDR_EL0
   b8e34: f9401748     	ldr	x8, [x26, #0x28]
   b8e38: f00000bb     	adrp	x27, 0xcf000
   b8e3c: aa0003f4     	mov	x20, x0
   b8e40: d286e3a0     	mov	x0, #0x371d             // =14109
   b8e44: f81f83a8     	stur	x8, [x29, #-0x8]
   b8e48: f9414b7b     	ldr	x27, [x27, #0x290]
   b8e4c: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b8e50: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b8e54: 2a0103f3     	mov	w19, w1
   b8e58: f9400375     	ldr	x21, [x27]
   b8e5c: f2e12cc0     	movk	x0, #0x966, lsl #48
   b8e60: f94002b6     	ldr	x22, [x21]
   b8e64: aa1603e1     	mov	x1, x22
   b8e68: 94004232     	bl	0xc9730 <__cfi_slowpath@plt>
   b8e6c: f94016c8     	ldr	x8, [x22, #0x28]
   b8e70: f0fffb81     	adrp	x1, 0x2b000
   b8e74: b0fffb82     	adrp	x2, 0x29000
   b8e78: d0fffbc3     	adrp	x3, 0x32000
   b8e7c: 910bdc21     	add	x1, x1, #0x2f7
   b8e80: 91288842     	add	x2, x2, #0xa22
   b8e84: 9100b463     	add	x3, x3, #0x2d
   b8e88: aa1503e0     	mov	x0, x21
   b8e8c: d63f0100     	blr	x8
   b8e90: b9468695     	ldr	w21, [x20, #0x684]
   b8e94: 34000275     	cbz	w21, 0xb8ee0 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0xd4>
   b8e98: f9400373     	ldr	x19, [x27]
   b8e9c: d286e3a0     	mov	x0, #0x371d             // =14109
   b8ea0: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b8ea4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b8ea8: f9400274     	ldr	x20, [x19]
   b8eac: f2e12cc0     	movk	x0, #0x966, lsl #48
   b8eb0: aa1403e1     	mov	x1, x20
   b8eb4: 9400421f     	bl	0xc9730 <__cfi_slowpath@plt>
   b8eb8: f9400a88     	ldr	x8, [x20, #0x10]
   b8ebc: 90fffba1     	adrp	x1, 0x2c000
   b8ec0: b0fffb82     	adrp	x2, 0x29000
   b8ec4: 9111b821     	add	x1, x1, #0x46e
   b8ec8: 91288842     	add	x2, x2, #0xa22
   b8ecc: aa1303e0     	mov	x0, x19
   b8ed0: 2a1503e3     	mov	w3, w21
   b8ed4: d63f0100     	blr	x8
   b8ed8: 528002b5     	mov	w21, #0x15              // =21
   b8edc: 14000117     	b	0xb9338 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x52c>
   b8ee0: b9469e95     	ldr	w21, [x20, #0x69c]
   b8ee4: 710006bf     	cmp	w21, #0x1
   b8ee8: 54000061     	b.ne	0xb8ef4 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0xe8>
   b8eec: 350000b3     	cbnz	w19, 0xb8f00 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0xf4>
   b8ef0: 14000017     	b	0xb8f4c <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x140>
   b8ef4: 340002d3     	cbz	w19, 0xb8f4c <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x140>
   b8ef8: 71000abf     	cmp	w21, #0x2
   b8efc: 54000281     	b.ne	0xb8f4c <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x140>
   b8f00: f9400374     	ldr	x20, [x27]
   b8f04: d286e3a0     	mov	x0, #0x371d             // =14109
   b8f08: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b8f0c: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b8f10: f9400296     	ldr	x22, [x20]
   b8f14: f2e12cc0     	movk	x0, #0x966, lsl #48
   b8f18: aa1603e1     	mov	x1, x22
   b8f1c: 94004205     	bl	0xc9730 <__cfi_slowpath@plt>
   b8f20: f9400ac8     	ldr	x8, [x22, #0x10]
   b8f24: 90fffbc1     	adrp	x1, 0x30000
   b8f28: b0fffb82     	adrp	x2, 0x29000
   b8f2c: 91171421     	add	x1, x1, #0x5c5
   b8f30: 91288842     	add	x2, x2, #0xa22
   b8f34: aa1403e0     	mov	x0, x20
   b8f38: 2a1503e3     	mov	w3, w21
   b8f3c: 2a1303e4     	mov	w4, w19
   b8f40: d63f0100     	blr	x8
   b8f44: 528002b5     	mov	w21, #0x15              // =21
   b8f48: 140000fc     	b	0xb9338 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x52c>
   b8f4c: b90023ff     	str	wzr, [sp, #0x20]
   b8f50: f9000fff     	str	xzr, [sp, #0x18]
   b8f54: 395a4e88     	ldrb	w8, [x20, #0x693]
   b8f58: 34000ac8     	cbz	w8, 0xb90b0 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x2a4>
   b8f5c: 35001333     	cbnz	w19, 0xb91c0 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x3b4>
   b8f60: 90fffbe2     	adrp	x2, 0x34000
   b8f64: 911fa281     	add	x1, x20, #0x7e8
   b8f68: 91008842     	add	x2, x2, #0x22
   b8f6c: 910003e0     	mov	x0, sp
   b8f70: a9007fff     	stp	xzr, xzr, [sp]
   b8f74: f9000bff     	str	xzr, [sp, #0x10]
   b8f78: 910003f6     	mov	x22, sp
   b8f7c: 94000a01     	bl	0xbb780 <sdm::HWPeripheralDRM::SetVMReqState()+0x2c0>
   b8f80: f00000a8     	adrp	x8, 0xcf000
   b8f84: f9420d08     	ldr	x8, [x8, #0x418]
   b8f88: d29792a0     	mov	x0, #0xbc95             // =48277
   b8f8c: f2b63640     	movk	x0, #0xb1b2, lsl #16
   b8f90: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
   b8f94: f9400115     	ldr	x21, [x8]
   b8f98: f2e48140     	movk	x0, #0x240a, lsl #48
   b8f9c: aa1503e1     	mov	x1, x21
   b8fa0: 940041e4     	bl	0xc9730 <__cfi_slowpath@plt>
   b8fa4: 394003e8     	ldrb	w8, [sp]
   b8fa8: f9400be9     	ldr	x9, [sp, #0x10]
   b8fac: b24002d8     	orr	x24, x22, #0x1
   b8fb0: 52800041     	mov	w1, #0x2                // =2
   b8fb4: 7200011f     	tst	w8, #0x1
   b8fb8: 9a890300     	csel	x0, x24, x9, eq
   b8fbc: d63f02a0     	blr	x21
   b8fc0: 37f807c0     	tbnz	w0, #0x1f, 0xb90b8 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x2ac>
   b8fc4: b0fffba3     	adrp	x3, 0x2d000
   b8fc8: 2a0003f5     	mov	w21, w0
   b8fcc: 9119a063     	add	x3, x3, #0x668
   b8fd0: 910063e0     	add	x0, sp, #0x18
   b8fd4: 52800181     	mov	w1, #0xc                // =12
   b8fd8: 52800182     	mov	w2, #0xc                // =12
   b8fdc: 2a1f03e4     	mov	w4, wzr
   b8fe0: 97fe59a2     	bl	0x4f668 <sdm::CoreIPCVmCallbackImpl::SendPanelBootParams()+0x2fc>
   b8fe4: f00000a8     	adrp	x8, 0xcf000
   b8fe8: f9424908     	ldr	x8, [x8, #0x490]
   b8fec: 2a0003f7     	mov	w23, w0
   b8ff0: d2910ac0     	mov	x0, #0x8856             // =34902
   b8ff4: f2a596a0     	movk	x0, #0x2cb5, lsl #16
   b8ff8: f9400116     	ldr	x22, [x8]
   b8ffc: f2c35440     	movk	x0, #0x1aa2, lsl #32
   b9000: f2ebcec0     	movk	x0, #0x5e76, lsl #48
   b9004: aa1603e1     	mov	x1, x22
   b9008: 940041ca     	bl	0xc9730 <__cfi_slowpath@plt>
   b900c: 93407ee2     	sxtw	x2, w23
   b9010: 910063e1     	add	x1, sp, #0x18
   b9014: 2a1503e0     	mov	w0, w21
   b9018: aa1f03e3     	mov	x3, xzr
   b901c: d63f02c0     	blr	x22
   b9020: 394003e8     	ldrb	w8, [sp]
   b9024: f9400be9     	ldr	x9, [sp, #0x10]
   b9028: f9400377     	ldr	x23, [x27]
   b902c: 7200011f     	tst	w8, #0x1
   b9030: 9a890316     	csel	x22, x24, x9, eq
   b9034: f100001f     	cmp	x0, #0x0
   b9038: 5400078d     	b.le	0xb9128 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x31c>
   b903c: f94002f8     	ldr	x24, [x23]
   b9040: d286e3a0     	mov	x0, #0x371d             // =14109
   b9044: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b9048: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b904c: f2e12cc0     	movk	x0, #0x966, lsl #48
   b9050: aa1803e1     	mov	x1, x24
   b9054: 940041b7     	bl	0xc9730 <__cfi_slowpath@plt>
   b9058: f9400b08     	ldr	x8, [x24, #0x10]
   b905c: b0fffbc1     	adrp	x1, 0x32000
   b9060: 90fffb82     	adrp	x2, 0x29000
   b9064: 913a6021     	add	x1, x1, #0xe98
   b9068: 91288842     	add	x2, x2, #0xa22
   b906c: aa1703e0     	mov	x0, x23
   b9070: 2a1f03e3     	mov	w3, wzr
   b9074: aa1603e4     	mov	x4, x22
   b9078: d63f0100     	blr	x8
   b907c: d00000a8     	adrp	x8, 0xcf000
   b9080: f941b508     	ldr	x8, [x8, #0x368]
   b9084: d2874840     	mov	x0, #0x3a42             // =14914
   b9088: f2b0a680     	movk	x0, #0x8534, lsl #16
   b908c: f2c02b40     	movk	x0, #0x15a, lsl #32
   b9090: f9400116     	ldr	x22, [x8]
   b9094: f2e8f9c0     	movk	x0, #0x47ce, lsl #48
   b9098: aa1603e1     	mov	x1, x22
   b909c: 940041a5     	bl	0xc9730 <__cfi_slowpath@plt>
   b90a0: 2a1503e0     	mov	w0, w21
   b90a4: d63f02c0     	blr	x22
   b90a8: 52800036     	mov	w22, #0x1               // =1
   b90ac: 1400003f     	b	0xb91a8 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x39c>
   b90b0: 2a1f03f5     	mov	w21, wzr
   b90b4: 140000a1     	b	0xb9338 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x52c>
   b90b8: 394003e8     	ldrb	w8, [sp]
   b90bc: f9400be9     	ldr	x9, [sp, #0x10]
   b90c0: f9400375     	ldr	x21, [x27]
   b90c4: 7200011f     	tst	w8, #0x1
   b90c8: 9a890316     	csel	x22, x24, x9, eq
   b90cc: 94004431     	bl	0xca190 <__errno@plt>
   b90d0: b9400000     	ldr	w0, [x0]
   b90d4: 94004433     	bl	0xca1a0 <strerror@plt>
   b90d8: f94002b7     	ldr	x23, [x21]
   b90dc: aa0003f8     	mov	x24, x0
   b90e0: d286e3a0     	mov	x0, #0x371d             // =14109
   b90e4: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b90e8: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b90ec: f2e12cc0     	movk	x0, #0x966, lsl #48
   b90f0: aa1703e1     	mov	x1, x23
   b90f4: 9400418f     	bl	0xc9730 <__cfi_slowpath@plt>
   b90f8: f94002e8     	ldr	x8, [x23]
   b90fc: d0fffbc1     	adrp	x1, 0x33000
   b9100: 90fffb82     	adrp	x2, 0x29000
   b9104: 913f9c21     	add	x1, x1, #0xfe7
   b9108: 91288842     	add	x2, x2, #0xa22
   b910c: aa1503e0     	mov	x0, x21
   b9110: aa1603e3     	mov	x3, x22
   b9114: aa1803e4     	mov	x4, x24
   b9118: d63f0100     	blr	x8
   b911c: 2a1f03f6     	mov	w22, wzr
   b9120: 52800115     	mov	w21, #0x8               // =8
   b9124: 14000022     	b	0xb91ac <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x3a0>
   b9128: 9400441a     	bl	0xca190 <__errno@plt>
   b912c: b9400000     	ldr	w0, [x0]
   b9130: 9400441c     	bl	0xca1a0 <strerror@plt>
   b9134: f94002f8     	ldr	x24, [x23]
   b9138: aa0003f9     	mov	x25, x0
   b913c: d286e3a0     	mov	x0, #0x371d             // =14109
   b9140: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b9144: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b9148: f2e12cc0     	movk	x0, #0x966, lsl #48
   b914c: aa1803e1     	mov	x1, x24
   b9150: 94004178     	bl	0xc9730 <__cfi_slowpath@plt>
   b9154: f9400308     	ldr	x8, [x24]
   b9158: f0fffba1     	adrp	x1, 0x30000
   b915c: 90fffb82     	adrp	x2, 0x29000
   b9160: 91186021     	add	x1, x1, #0x618
   b9164: 91288842     	add	x2, x2, #0xa22
   b9168: aa1703e0     	mov	x0, x23
   b916c: aa1603e3     	mov	x3, x22
   b9170: aa1903e4     	mov	x4, x25
   b9174: d63f0100     	blr	x8
   b9178: d00000a8     	adrp	x8, 0xcf000
   b917c: f941b508     	ldr	x8, [x8, #0x368]
   b9180: d2874840     	mov	x0, #0x3a42             // =14914
   b9184: f2b0a680     	movk	x0, #0x8534, lsl #16
   b9188: f2c02b40     	movk	x0, #0x15a, lsl #32
   b918c: f9400116     	ldr	x22, [x8]
   b9190: f2e8f9c0     	movk	x0, #0x47ce, lsl #48
   b9194: aa1603e1     	mov	x1, x22
   b9198: 94004166     	bl	0xc9730 <__cfi_slowpath@plt>
   b919c: 2a1503e0     	mov	w0, w21
   b91a0: d63f02c0     	blr	x22
   b91a4: 2a1f03f6     	mov	w22, wzr
   b91a8: 52800175     	mov	w21, #0xb               // =11
   b91ac: 394003e8     	ldrb	w8, [sp]
   b91b0: 36000068     	tbz	w8, #0x0, 0xb91bc <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x3b0>
   b91b4: f9400be0     	ldr	x0, [sp, #0x10]
   b91b8: 9400412a     	bl	0xc9660 <_ZdlPv@plt>
   b91bc: 34000bf6     	cbz	w22, 0xb9338 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x52c>
   b91c0: d0fffba2     	adrp	x2, 0x2f000
   b91c4: 91200281     	add	x1, x20, #0x800
   b91c8: 911c5042     	add	x2, x2, #0x714
   b91cc: 910003e0     	mov	x0, sp
   b91d0: a9007fff     	stp	xzr, xzr, [sp]
   b91d4: f9000bff     	str	xzr, [sp, #0x10]
   b91d8: 910003f6     	mov	x22, sp
   b91dc: 94000969     	bl	0xbb780 <sdm::HWPeripheralDRM::SetVMReqState()+0x2c0>
   b91e0: b9481a88     	ldr	w8, [x20, #0x818]
   b91e4: 36f80268     	tbz	w8, #0x1f, 0xb9230 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x424>
   b91e8: d00000a8     	adrp	x8, 0xcf000
   b91ec: f9420d08     	ldr	x8, [x8, #0x418]
   b91f0: d29792a0     	mov	x0, #0xbc95             // =48277
   b91f4: f2b63640     	movk	x0, #0xb1b2, lsl #16
   b91f8: f2d9d9e0     	movk	x0, #0xcecf, lsl #32
   b91fc: f9400115     	ldr	x21, [x8]
   b9200: f2e48140     	movk	x0, #0x240a, lsl #48
   b9204: aa1503e1     	mov	x1, x21
   b9208: 9400414a     	bl	0xc9730 <__cfi_slowpath@plt>
   b920c: 394003e8     	ldrb	w8, [sp]
   b9210: f9400be9     	ldr	x9, [sp, #0x10]
   b9214: b24002d6     	orr	x22, x22, #0x1
   b9218: 52800041     	mov	w1, #0x2                // =2
   b921c: 7200011f     	tst	w8, #0x1
   b9220: 9a8902c0     	csel	x0, x22, x9, eq
   b9224: d63f02a0     	blr	x21
   b9228: b9081a80     	str	w0, [x20, #0x818]
   b922c: 37f80f20     	tbnz	w0, #0x1f, 0xb9410 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x604>
   b9230: 39614288     	ldrb	w8, [x20, #0x850]
   b9234: 34000128     	cbz	w8, 0xb9258 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x44c>
   b9238: f9442688     	ldr	x8, [x20, #0x848]
   b923c: b9001513     	str	w19, [x8, #0x14]
   b9240: f9442680     	ldr	x0, [x20, #0x848]
   b9244: b9400808     	ldr	w8, [x0, #0x8]
   b9248: 34000088     	cbz	w8, 0xb9258 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x44c>
   b924c: 6b13011f     	cmp	w8, w19
   b9250: 1a93b113     	csel	w19, w8, w19, lt
   b9254: 9400492f     	bl	0xcb710 <_ZN3sdm18HWBacklightThermal9StopTimerEv@plt>
   b9258: 90fffba3     	adrp	x3, 0x2d000
   b925c: 9119a063     	add	x3, x3, #0x668
   b9260: 910063e0     	add	x0, sp, #0x18
   b9264: 52800181     	mov	w1, #0xc                // =12
   b9268: 52800182     	mov	w2, #0xc                // =12
   b926c: 2a1303e4     	mov	w4, w19
   b9270: 97fe58fe     	bl	0x4f668 <sdm::CoreIPCVmCallbackImpl::SendPanelBootParams()+0x2fc>
   b9274: b9485a88     	ldr	w8, [x20, #0x858]
   b9278: 6b13011f     	cmp	w8, w19
   b927c: 54000540     	b.eq	0xb9324 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x518>
   b9280: d00000a8     	adrp	x8, 0xcf000
   b9284: f9424908     	ldr	x8, [x8, #0x490]
   b9288: 2a0003f5     	mov	w21, w0
   b928c: d2910ac0     	mov	x0, #0x8856             // =34902
   b9290: f2a596a0     	movk	x0, #0x2cb5, lsl #16
   b9294: f9400116     	ldr	x22, [x8]
   b9298: f2c35440     	movk	x0, #0x1aa2, lsl #32
   b929c: f2ebcec0     	movk	x0, #0x5e76, lsl #48
   b92a0: aa1603e1     	mov	x1, x22
   b92a4: 94004123     	bl	0xc9730 <__cfi_slowpath@plt>
   b92a8: b9481a80     	ldr	w0, [x20, #0x818]
   b92ac: 93407ea2     	sxtw	x2, w21
   b92b0: 910063e1     	add	x1, sp, #0x18
   b92b4: aa1f03e3     	mov	x3, xzr
   b92b8: d63f02c0     	blr	x22
   b92bc: f100001f     	cmp	x0, #0x0
   b92c0: 540006ed     	b.le	0xb939c <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x590>
   b92c4: b9085a93     	str	w19, [x20, #0x858]
   b92c8: f9400374     	ldr	x20, [x27]
   b92cc: 394003e8     	ldrb	w8, [sp]
   b92d0: f9400be9     	ldr	x9, [sp, #0x10]
   b92d4: d286e3a0     	mov	x0, #0x371d             // =14109
   b92d8: f9400295     	ldr	x21, [x20]
   b92dc: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b92e0: 910003ea     	mov	x10, sp
   b92e4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b92e8: b240014a     	orr	x10, x10, #0x1
   b92ec: 7200011f     	tst	w8, #0x1
   b92f0: f2e12cc0     	movk	x0, #0x966, lsl #48
   b92f4: aa1503e1     	mov	x1, x21
   b92f8: 9a890156     	csel	x22, x10, x9, eq
   b92fc: 9400410d     	bl	0xc9730 <__cfi_slowpath@plt>
   b9300: f94012a8     	ldr	x8, [x21, #0x20]
   b9304: b0fffbc1     	adrp	x1, 0x32000
   b9308: 90fffb82     	adrp	x2, 0x29000
   b930c: 913a6021     	add	x1, x1, #0xe98
   b9310: 91288842     	add	x2, x2, #0xa22
   b9314: aa1403e0     	mov	x0, x20
   b9318: 2a1303e3     	mov	w3, w19
   b931c: aa1603e4     	mov	x4, x22
   b9320: d63f0100     	blr	x8
   b9324: 2a1f03f5     	mov	w21, wzr
   b9328: 394003e8     	ldrb	w8, [sp]
   b932c: 36000068     	tbz	w8, #0x0, 0xb9338 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x52c>
   b9330: f9400be0     	ldr	x0, [sp, #0x10]
   b9334: 940040cb     	bl	0xc9660 <_ZdlPv@plt>
   b9338: f9400373     	ldr	x19, [x27]
   b933c: d286e3a0     	mov	x0, #0x371d             // =14109
   b9340: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b9344: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b9348: f9400274     	ldr	x20, [x19]
   b934c: f2e12cc0     	movk	x0, #0x966, lsl #48
   b9350: aa1403e1     	mov	x1, x20
   b9354: 940040f7     	bl	0xc9730 <__cfi_slowpath@plt>
   b9358: f9401a88     	ldr	x8, [x20, #0x30]
   b935c: aa1303e0     	mov	x0, x19
   b9360: d63f0100     	blr	x8
   b9364: f9401748     	ldr	x8, [x26, #0x28]
   b9368: f85f83a9     	ldur	x9, [x29, #-0x8]
   b936c: eb09011f     	cmp	x8, x9
   b9370: 54000861     	b.ne	0xb947c <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x670>
   b9374: 2a1503e0     	mov	w0, w21
   b9378: a9484ff4     	ldp	x20, x19, [sp, #0x80]
   b937c: a94757f6     	ldp	x22, x21, [sp, #0x70]
   b9380: a9465ff8     	ldp	x24, x23, [sp, #0x60]
   b9384: a94567fa     	ldp	x26, x25, [sp, #0x50]
   b9388: f94023fb     	ldr	x27, [sp, #0x40]
   b938c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
   b9390: 910243ff     	add	sp, sp, #0x90
   b9394: d50323bf     	autiasp
   b9398: d65f03c0     	ret
   b939c: 394003e8     	ldrb	w8, [sp]
   b93a0: f9400be9     	ldr	x9, [sp, #0x10]
   b93a4: f9400373     	ldr	x19, [x27]
   b93a8: 910003ea     	mov	x10, sp
   b93ac: b240014a     	orr	x10, x10, #0x1
   b93b0: 7200011f     	tst	w8, #0x1
   b93b4: 9a890154     	csel	x20, x10, x9, eq
   b93b8: 94004376     	bl	0xca190 <__errno@plt>
   b93bc: b9400000     	ldr	w0, [x0]
   b93c0: 94004378     	bl	0xca1a0 <strerror@plt>
   b93c4: f9400275     	ldr	x21, [x19]
   b93c8: aa0003f6     	mov	x22, x0
   b93cc: d286e3a0     	mov	x0, #0x371d             // =14109
   b93d0: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b93d4: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b93d8: f2e12cc0     	movk	x0, #0x966, lsl #48
   b93dc: aa1503e1     	mov	x1, x21
   b93e0: 940040d4     	bl	0xc9730 <__cfi_slowpath@plt>
   b93e4: f94002a8     	ldr	x8, [x21]
   b93e8: f0fffba1     	adrp	x1, 0x30000
   b93ec: 90fffb82     	adrp	x2, 0x29000
   b93f0: 91186021     	add	x1, x1, #0x618
   b93f4: 91288842     	add	x2, x2, #0xa22
   b93f8: aa1303e0     	mov	x0, x19
   b93fc: aa1403e3     	mov	x3, x20
   b9400: aa1603e4     	mov	x4, x22
   b9404: d63f0100     	blr	x8
   b9408: 52800175     	mov	w21, #0xb               // =11
   b940c: 17ffffc7     	b	0xb9328 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x51c>
   b9410: 394003e8     	ldrb	w8, [sp]
   b9414: f9400be9     	ldr	x9, [sp, #0x10]
   b9418: f9400373     	ldr	x19, [x27]
   b941c: 7200011f     	tst	w8, #0x1
   b9420: 9a8902d4     	csel	x20, x22, x9, eq
   b9424: 9400435b     	bl	0xca190 <__errno@plt>
   b9428: b9400000     	ldr	w0, [x0]
   b942c: 9400435d     	bl	0xca1a0 <strerror@plt>
   b9430: f9400275     	ldr	x21, [x19]
   b9434: aa0003f6     	mov	x22, x0
   b9438: d286e3a0     	mov	x0, #0x371d             // =14109
   b943c: f2ac3560     	movk	x0, #0x61ab, lsl #16
   b9440: f2d19f20     	movk	x0, #0x8cf9, lsl #32
   b9444: f2e12cc0     	movk	x0, #0x966, lsl #48
   b9448: aa1503e1     	mov	x1, x21
   b944c: 940040b9     	bl	0xc9730 <__cfi_slowpath@plt>
   b9450: f94002a8     	ldr	x8, [x21]
   b9454: d0fffbc1     	adrp	x1, 0x33000
   b9458: 90fffb82     	adrp	x2, 0x29000
   b945c: 913f9c21     	add	x1, x1, #0xfe7
   b9460: 91288842     	add	x2, x2, #0xa22
   b9464: aa1303e0     	mov	x0, x19
   b9468: aa1403e3     	mov	x3, x20
   b946c: aa1603e4     	mov	x4, x22
   b9470: d63f0100     	blr	x8
   b9474: 52800115     	mov	w21, #0x8               // =8
   b9478: 17ffffac     	b	0xb9328 <sdm::HWPeripheralDRM::SetPanelBrightness(int)+0x51c>
   b947c: 94004081     	bl	0xc9680 <__stack_chk_fail@plt>

