
<WSL_HOME>/marble66-root-build-20261116/modules/qcom/opensource/securemsm-kernel/smcinvoke_dlkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000007628 <smcinvoke_ioctl>:
    7628: d503233f     	paciasp
    762c: d10643ff     	sub	sp, sp, #0x190
    7630: a9137bfd     	stp	x29, x30, [sp, #0x130]
    7634: a9146ffc     	stp	x28, x27, [sp, #0x140]
    7638: a91567fa     	stp	x26, x25, [sp, #0x150]
    763c: a9165ff8     	stp	x24, x23, [sp, #0x160]
    7640: a91757f6     	stp	x22, x21, [sp, #0x170]
    7644: a9184ff4     	stp	x20, x19, [sp, #0x180]
    7648: 9104c3fd     	add	x29, sp, #0x130
    764c: d5384108     	mrs	x8, SP_EL0
    7650: 52930009     	mov	w9, #0x9800             // =38912
    7654: aa0203f5     	mov	x21, x2
    7658: f9431108     	ldr	x8, [x8, #0x620]
    765c: 72b80409     	movk	w9, #0xc020, lsl #16
    7660: 2a0103f6     	mov	w22, w1
    7664: 6b09003f     	cmp	w1, w9
    7668: 92804054     	mov	x20, #-0x203            // =-515
    766c: f81f03a8     	stur	x8, [x29, #-0x10]
    7670: 5400026d     	b.le	0x76bc <smcinvoke_ioctl+0x94>
    7674: 52931fe8     	mov	w8, #0x98ff             // =39167
    7678: 72b80c88     	movk	w8, #0xc064, lsl #16
    767c: 6b0802df     	cmp	w22, w8
    7680: 54000e40     	b.eq	0x7848 <smcinvoke_ioctl+0x220>
    7684: 52930048     	mov	w8, #0x9802             // =38914
    7688: 72b80708     	movk	w8, #0xc038, lsl #16
    768c: 6b0802df     	cmp	w22, w8
    7690: 54001000     	b.eq	0x7890 <smcinvoke_ioctl+0x268>
    7694: 52930028     	mov	w8, #0x9801             // =38913
    7698: 72b80408     	movk	w8, #0xc020, lsl #16
    769c: 6b0802df     	cmp	w22, w8
    76a0: 5400c3e1     	b.ne	0x8f1c <smcinvoke_ioctl+0x18f4>
    76a4: 52930021     	mov	w1, #0x9801             // =38913
    76a8: aa1503e2     	mov	x2, x21
    76ac: 72b80401     	movk	w1, #0xc020, lsl #16
    76b0: 97fff7ec     	bl	0x5660 <process_invoke_req>
    76b4: aa0003f4     	mov	x20, x0
    76b8: 14000619     	b	0x8f1c <smcinvoke_ioctl+0x18f4>
    76bc: 52930088     	mov	w8, #0x9804             // =38916
    76c0: 72b80108     	movk	w8, #0xc008, lsl #16
    76c4: 6b0802df     	cmp	w22, w8
    76c8: 540013a0     	b.eq	0x793c <smcinvoke_ioctl+0x314>
    76cc: 52930068     	mov	w8, #0x9803             // =38915
    76d0: 72b80208     	movk	w8, #0xc010, lsl #16
    76d4: 6b0802df     	cmp	w22, w8
    76d8: 5400c221     	b.ne	0x8f1c <smcinvoke_ioctl+0x18f4>
    76dc: 12800008     	mov	w8, #-0x1               // =-1
    76e0: d101e3a0     	sub	x0, x29, #0x78
    76e4: aa1503e1     	mov	x1, x21
    76e8: 52800202     	mov	w2, #0x10               // =16
    76ec: b9005be8     	str	w8, [sp, #0x58]
    76f0: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
    76f4: 94000734     	bl	0x93c4 <_copy_from_user>
    76f8: 35006ac0     	cbnz	w0, 0x8450 <smcinvoke_ioctl+0xe28>
    76fc: 90000008     	adrp	x8, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    7700: 5281b801     	mov	w1, #0xdc0              // =3520
    7704: 52802e02     	mov	w2, #0x170              // =368
    7708: f9400100     	ldr	x0, [x8]
    770c: 94000000     	bl	0x770c <smcinvoke_ioctl+0xe4>
    7710: b40040a0     	cbz	x0, 0x7f24 <smcinvoke_ioctl+0x8fc>
    7714: 52800028     	mov	w8, #0x1                // =1
    7718: aa0003f4     	mov	x20, x0
    771c: 5290c8f5     	mov	w21, #0x8647            // =34375
    7720: b9000808     	str	w8, [x0, #0x8]
    7724: 91004000     	add	x0, x0, #0x10
    7728: 90000001     	adrp	x1, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    772c: 91000021     	add	x1, x1, #0x0
    7730: 90000002     	adrp	x2, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    7734: 91000042     	add	x2, x2, #0x0
    7738: 72ac3915     	movk	w21, #0x61c8, lsl #16
    773c: 94000000     	bl	0x773c <smcinvoke_ioctl+0x114>
    7740: 9100a280     	add	x0, x20, #0x28
    7744: 90000001     	adrp	x1, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    7748: 91000021     	add	x1, x1, #0x0
    774c: 90000002     	adrp	x2, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    7750: 91000042     	add	x2, x2, #0x0
    7754: 94000000     	bl	0x7754 <smcinvoke_ioctl+0x12c>
    7758: f85883a8     	ldur	x8, [x29, #-0x78]
    775c: 90000000     	adrp	x0, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    7760: 91000000     	add	x0, x0, #0x0
    7764: a9057e9f     	stp	xzr, xzr, [x20, #0x50]
    7768: a9047e88     	stp	x8, xzr, [x20, #0x40]
    776c: 91056288     	add	x8, x20, #0x158
    7770: a9067e9f     	stp	xzr, xzr, [x20, #0x60]
    7774: a9077e9f     	stp	xzr, xzr, [x20, #0x70]
    7778: a9087e9f     	stp	xzr, xzr, [x20, #0x80]
    777c: a9097e9f     	stp	xzr, xzr, [x20, #0x90]
    7780: a90a7e9f     	stp	xzr, xzr, [x20, #0xa0]
    7784: a90b7e9f     	stp	xzr, xzr, [x20, #0xb0]
    7788: a90c7e9f     	stp	xzr, xzr, [x20, #0xc0]
    778c: a90d7e9f     	stp	xzr, xzr, [x20, #0xd0]
    7790: a90e7e9f     	stp	xzr, xzr, [x20, #0xe0]
    7794: a90f7e9f     	stp	xzr, xzr, [x20, #0xf0]
    7798: a9107e9f     	stp	xzr, xzr, [x20, #0x100]
    779c: a9117e9f     	stp	xzr, xzr, [x20, #0x110]
    77a0: a9127e9f     	stp	xzr, xzr, [x20, #0x120]
    77a4: a9137e9f     	stp	xzr, xzr, [x20, #0x130]
    77a8: f900a29f     	str	xzr, [x20, #0x140]
    77ac: f900ae88     	str	x8, [x20, #0x158]
    77b0: f900b288     	str	x8, [x20, #0x160]
    77b4: 3905a29f     	strb	wzr, [x20, #0x168]
    77b8: 94000000     	bl	0x77b8 <smcinvoke_ioctl+0x190>
    77bc: 9000000a     	adrp	x10, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    77c0: 79400148     	ldrh	w8, [x10]
    77c4: 11000509     	add	w9, w8, #0x1
    77c8: 7210013f     	tst	w9, #0x10000
    77cc: 52800229     	mov	w9, #0x11               // =17
    77d0: 1a881528     	csinc	w8, w9, w8, ne
    77d4: 12003d09     	and	w9, w8, #0xffff
    77d8: 79000148     	strh	w8, [x10]
    77dc: 1b157d29     	mul	w9, w9, w21
    77e0: 53187d2b     	lsr	w11, w9, #24
    77e4: 90000009     	adrp	x9, 0x7000 <trace_raw_output_marshal_out_tzcb_req+0xc>
    77e8: 91000129     	add	x9, x9, #0x0
    77ec: f86b592c     	ldr	x12, [x9, w11, uxtw #3]
    77f0: b4003a6c     	cbz	x12, 0x7f3c <smcinvoke_ioctl+0x914>
    77f4: d105218d     	sub	x13, x12, #0x148
    77f8: b4003a2d     	cbz	x13, 0x7f3c <smcinvoke_ioctl+0x914>
    77fc: 794001ab     	ldrh	w11, [x13]
    7800: 6b28217f     	cmp	w11, w8, uxth
    7804: 540000c0     	b.eq	0x781c <smcinvoke_ioctl+0x1f4>
    7808: f940a5ab     	ldr	x11, [x13, #0x148]
    780c: b400390b     	cbz	x11, 0x7f2c <smcinvoke_ioctl+0x904>
    7810: d105216d     	sub	x13, x11, #0x148
    7814: b5ffff4d     	cbnz	x13, 0x77fc <smcinvoke_ioctl+0x1d4>
    7818: 140001c5     	b	0x7f2c <smcinvoke_ioctl+0x904>
    781c: 11000508     	add	w8, w8, #0x1
    7820: 12003d0b     	and	w11, w8, #0xffff
    7824: 79000148     	strh	w8, [x10]
    7828: 1b157d6b     	mul	w11, w11, w21
    782c: 53187d6b     	lsr	w11, w11, #24
    7830: f86b592c     	ldr	x12, [x9, w11, uxtw #3]
    7834: d105218d     	sub	x13, x12, #0x148
    7838: f100019f     	cmp	x12, #0x0
    783c: fa4019a4     	ccmp	x13, #0x0, #0x4, ne
    7840: 54fffde1     	b.ne	0x77fc <smcinvoke_ioctl+0x1d4>
    7844: 140001be     	b	0x7f3c <smcinvoke_ioctl+0x914>
    7848: f9406c13     	ldr	x19, [x0, #0xd8]
    784c: d101e3a0     	sub	x0, x29, #0x78
    7850: aa1503e1     	mov	x1, x21
    7854: 52800c82     	mov	w2, #0x64               // =100
    7858: b81e83bf     	stur	wzr, [x29, #-0x18]
    785c: a93dffbf     	stp	xzr, xzr, [x29, #-0x28]
    7860: a93cffbf     	stp	xzr, xzr, [x29, #-0x38]
    7864: a93bffbf     	stp	xzr, xzr, [x29, #-0x48]
    7868: a93affbf     	stp	xzr, xzr, [x29, #-0x58]
    786c: a939ffbf     	stp	xzr, xzr, [x29, #-0x68]
    7870: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
    7874: 940006d4     	bl	0x93c4 <_copy_from_user>
    7878: 35005d80     	cbnz	w0, 0x8428 <smcinvoke_ioctl+0xe00>
    787c: 381eb3bf     	sturb	wzr, [x29, #-0x15]
    7880: 29405674     	ldp	w20, w21, [x19]
    7884: d503201f     	nop
