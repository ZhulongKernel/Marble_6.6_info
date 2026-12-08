
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/pixel/vendor_dlkm/lib/modules/smcinvoke_dlkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

00000000000061fc <smcinvoke_ioctl>:
    61fc: d503233f     	paciasp
    6200: d10643ff     	sub	sp, sp, #0x190
    6204: a9137bfd     	stp	x29, x30, [sp, #0x130]
    6208: a9146ffc     	stp	x28, x27, [sp, #0x140]
    620c: a91567fa     	stp	x26, x25, [sp, #0x150]
    6210: a9165ff8     	stp	x24, x23, [sp, #0x160]
    6214: a91757f6     	stp	x22, x21, [sp, #0x170]
    6218: a9184ff4     	stp	x20, x19, [sp, #0x180]
    621c: 9104c3fd     	add	x29, sp, #0x130
    6220: d5384108     	mrs	x8, SP_EL0
    6224: 52930009     	mov	w9, #0x9800             // =38912
    6228: aa0203f5     	mov	x21, x2
    622c: f9431108     	ldr	x8, [x8, #0x620]
    6230: 72b80409     	movk	w9, #0xc020, lsl #16
    6234: 2a0103f6     	mov	w22, w1
    6238: 6b09003f     	cmp	w1, w9
    623c: 92804054     	mov	x20, #-0x203            // =-515
    6240: f81f03a8     	stur	x8, [x29, #-0x10]
    6244: 5400026d     	b.le	0x6290 <smcinvoke_ioctl+0x94>
    6248: 52931fe8     	mov	w8, #0x98ff             // =39167
    624c: 72b80c88     	movk	w8, #0xc064, lsl #16
    6250: 6b0802df     	cmp	w22, w8
    6254: 54000e40     	b.eq	0x641c <smcinvoke_ioctl+0x220>
    6258: 52930048     	mov	w8, #0x9802             // =38914
    625c: 72b80708     	movk	w8, #0xc038, lsl #16
    6260: 6b0802df     	cmp	w22, w8
    6264: 54001000     	b.eq	0x6464 <smcinvoke_ioctl+0x268>
    6268: 52930028     	mov	w8, #0x9801             // =38913
    626c: 72b80408     	movk	w8, #0xc020, lsl #16
    6270: 6b0802df     	cmp	w22, w8
    6274: 5400c3e1     	b.ne	0x7af0 <smcinvoke_ioctl+0x18f4>
    6278: 52930021     	mov	w1, #0x9801             // =38913
    627c: aa1503e2     	mov	x2, x21
    6280: 72b80401     	movk	w1, #0xc020, lsl #16
    6284: 97fff7c3     	bl	0x4190 <process_invoke_req>
    6288: aa0003f4     	mov	x20, x0
    628c: 14000619     	b	0x7af0 <smcinvoke_ioctl+0x18f4>
    6290: 52930088     	mov	w8, #0x9804             // =38916
    6294: 72b80108     	movk	w8, #0xc008, lsl #16
    6298: 6b0802df     	cmp	w22, w8
    629c: 540013a0     	b.eq	0x6510 <smcinvoke_ioctl+0x314>
    62a0: 52930068     	mov	w8, #0x9803             // =38915
    62a4: 72b80208     	movk	w8, #0xc010, lsl #16
    62a8: 6b0802df     	cmp	w22, w8
    62ac: 5400c221     	b.ne	0x7af0 <smcinvoke_ioctl+0x18f4>
    62b0: 12800008     	mov	w8, #-0x1               // =-1
    62b4: d101e3a0     	sub	x0, x29, #0x78
    62b8: aa1503e1     	mov	x1, x21
    62bc: 52800202     	mov	w2, #0x10               // =16
    62c0: b9005be8     	str	w8, [sp, #0x58]
    62c4: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
    62c8: 94000734     	bl	0x7f98 <_copy_from_user>
    62cc: 35006ac0     	cbnz	w0, 0x7024 <smcinvoke_ioctl+0xe28>
    62d0: 90000008     	adrp	x8, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    62d4: 5281b801     	mov	w1, #0xdc0              // =3520
    62d8: 52802e02     	mov	w2, #0x170              // =368
    62dc: f9400100     	ldr	x0, [x8]
    62e0: 94000000     	bl	0x62e0 <smcinvoke_ioctl+0xe4>
    62e4: b40040a0     	cbz	x0, 0x6af8 <smcinvoke_ioctl+0x8fc>
    62e8: 52800028     	mov	w8, #0x1                // =1
    62ec: aa0003f4     	mov	x20, x0
    62f0: 5290c8f5     	mov	w21, #0x8647            // =34375
    62f4: b9000808     	str	w8, [x0, #0x8]
    62f8: 91004000     	add	x0, x0, #0x10
    62fc: 90000001     	adrp	x1, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    6300: 91000021     	add	x1, x1, #0x0
    6304: 90000002     	adrp	x2, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    6308: 91000042     	add	x2, x2, #0x0
    630c: 72ac3915     	movk	w21, #0x61c8, lsl #16
    6310: 94000000     	bl	0x6310 <smcinvoke_ioctl+0x114>
    6314: 9100a280     	add	x0, x20, #0x28
    6318: 90000001     	adrp	x1, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    631c: 91000021     	add	x1, x1, #0x0
    6320: 90000002     	adrp	x2, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    6324: 91000042     	add	x2, x2, #0x0
    6328: 94000000     	bl	0x6328 <smcinvoke_ioctl+0x12c>
    632c: f85883a8     	ldur	x8, [x29, #-0x78]
    6330: 90000000     	adrp	x0, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    6334: 91000000     	add	x0, x0, #0x0
    6338: a9057e9f     	stp	xzr, xzr, [x20, #0x50]
    633c: a9047e88     	stp	x8, xzr, [x20, #0x40]
    6340: 91056288     	add	x8, x20, #0x158
    6344: a9067e9f     	stp	xzr, xzr, [x20, #0x60]
    6348: a9077e9f     	stp	xzr, xzr, [x20, #0x70]
    634c: a9087e9f     	stp	xzr, xzr, [x20, #0x80]
    6350: a9097e9f     	stp	xzr, xzr, [x20, #0x90]
    6354: a90a7e9f     	stp	xzr, xzr, [x20, #0xa0]
    6358: a90b7e9f     	stp	xzr, xzr, [x20, #0xb0]
    635c: a90c7e9f     	stp	xzr, xzr, [x20, #0xc0]
    6360: a90d7e9f     	stp	xzr, xzr, [x20, #0xd0]
    6364: a90e7e9f     	stp	xzr, xzr, [x20, #0xe0]
    6368: a90f7e9f     	stp	xzr, xzr, [x20, #0xf0]
    636c: a9107e9f     	stp	xzr, xzr, [x20, #0x100]
    6370: a9117e9f     	stp	xzr, xzr, [x20, #0x110]
    6374: a9127e9f     	stp	xzr, xzr, [x20, #0x120]
    6378: a9137e9f     	stp	xzr, xzr, [x20, #0x130]
    637c: f900a29f     	str	xzr, [x20, #0x140]
    6380: f900ae88     	str	x8, [x20, #0x158]
    6384: f900b288     	str	x8, [x20, #0x160]
    6388: 3905a29f     	strb	wzr, [x20, #0x168]
    638c: 94000000     	bl	0x638c <smcinvoke_ioctl+0x190>
    6390: 9000000a     	adrp	x10, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    6394: 79400148     	ldrh	w8, [x10]
    6398: 11000509     	add	w9, w8, #0x1
    639c: 7210013f     	tst	w9, #0x10000
    63a0: 52800229     	mov	w9, #0x11               // =17
    63a4: 1a881528     	csinc	w8, w9, w8, ne
    63a8: 12003d09     	and	w9, w8, #0xffff
    63ac: 79000148     	strh	w8, [x10]
    63b0: 1b157d29     	mul	w9, w9, w21
    63b4: 53187d2b     	lsr	w11, w9, #24
    63b8: 90000009     	adrp	x9, 0x6000 <trace_raw_output_process_accept_req_ret+0x60>
    63bc: 91000129     	add	x9, x9, #0x0
    63c0: f86b592c     	ldr	x12, [x9, w11, uxtw #3]
    63c4: b4003a6c     	cbz	x12, 0x6b10 <smcinvoke_ioctl+0x914>
    63c8: d105218d     	sub	x13, x12, #0x148
    63cc: b4003a2d     	cbz	x13, 0x6b10 <smcinvoke_ioctl+0x914>
    63d0: 794001ab     	ldrh	w11, [x13]
    63d4: 6b28217f     	cmp	w11, w8, uxth
    63d8: 540000c0     	b.eq	0x63f0 <smcinvoke_ioctl+0x1f4>
    63dc: f940a5ab     	ldr	x11, [x13, #0x148]
    63e0: b400390b     	cbz	x11, 0x6b00 <smcinvoke_ioctl+0x904>
    63e4: d105216d     	sub	x13, x11, #0x148
    63e8: b5ffff4d     	cbnz	x13, 0x63d0 <smcinvoke_ioctl+0x1d4>
    63ec: 140001c5     	b	0x6b00 <smcinvoke_ioctl+0x904>
    63f0: 11000508     	add	w8, w8, #0x1
    63f4: 12003d0b     	and	w11, w8, #0xffff
    63f8: 79000148     	strh	w8, [x10]
    63fc: 1b157d6b     	mul	w11, w11, w21
    6400: 53187d6b     	lsr	w11, w11, #24
    6404: f86b592c     	ldr	x12, [x9, w11, uxtw #3]
    6408: d105218d     	sub	x13, x12, #0x148
    640c: f100019f     	cmp	x12, #0x0
    6410: fa4019a4     	ccmp	x13, #0x0, #0x4, ne
    6414: 54fffde1     	b.ne	0x63d0 <smcinvoke_ioctl+0x1d4>
    6418: 140001be     	b	0x6b10 <smcinvoke_ioctl+0x914>
    641c: f9406c13     	ldr	x19, [x0, #0xd8]
    6420: d101e3a0     	sub	x0, x29, #0x78
    6424: aa1503e1     	mov	x1, x21
    6428: 52800c82     	mov	w2, #0x64               // =100
    642c: b81e83bf     	stur	wzr, [x29, #-0x18]
    6430: a93dffbf     	stp	xzr, xzr, [x29, #-0x28]
    6434: a93cffbf     	stp	xzr, xzr, [x29, #-0x38]
    6438: a93bffbf     	stp	xzr, xzr, [x29, #-0x48]
    643c: a93affbf     	stp	xzr, xzr, [x29, #-0x58]
    6440: a939ffbf     	stp	xzr, xzr, [x29, #-0x68]
    6444: a938ffbf     	stp	xzr, xzr, [x29, #-0x78]
    6448: 940006d4     	bl	0x7f98 <_copy_from_user>
    644c: 35005d80     	cbnz	w0, 0x6ffc <smcinvoke_ioctl+0xe00>
    6450: 381eb3bf     	sturb	wzr, [x29, #-0x15]
    6454: 29405674     	ldp	w20, w21, [x19]
    6458: d503201f     	nop
