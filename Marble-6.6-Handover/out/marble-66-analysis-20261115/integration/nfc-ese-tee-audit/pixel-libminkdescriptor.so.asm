
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/pixel-libminkdescriptor.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000008000 <.text>:
    8000: d503201f     	nop
    8004: 1003ffe0     	adr	x0, 0x10000
    8008: 1400142a     	b	0xd0b0 <__cxa_finalize@plt>
    800c: d65f03c0     	ret
    8010: 17ffffff     	b	0x800c <.text+0xc>
    8014: d503245f     	bti	c
    8018: 4e080c20     	dup	v0.2d, x1
    801c: d0ffffc8     	adrp	x8, 0x2000
    8020: 4f0005e3     	movi	v3.4s, #0xf
    8024: 3dc23502     	ldr	q2, [x8, #0x8d0]
    8028: d0ffffc8     	adrp	x8, 0x2000
    802c: d0ffffc9     	adrp	x9, 0x2000
    8030: 3dc23d05     	ldr	q5, [x8, #0x8f0]
    8034: d0ffffc8     	adrp	x8, 0x2000
    8038: d0ffffca     	adrp	x10, 0x2000
    803c: 4e801801     	uzp1	v1.4s, v0.4s, v0.4s
    8040: fd449126     	ldr	d6, [x9, #0x920]
    8044: 0f0005e4     	movi	v4.2s, #0xf
    8048: 6ee54405     	ushl	v5.2d, v0.2d, v5.2d
    804c: 3dc24107     	ldr	q7, [x8, #0x900]
    8050: 3dc24551     	ldr	q17, [x10, #0x910]
    8054: 1e270032     	fmov	s18, w1
    8058: d37cfc28     	lsr	x8, x1, #60
    805c: d378ec29     	ubfx	x9, x1, #56, #4
    8060: 6ee74407     	ushl	v7.2d, v0.2d, v7.2d
    8064: 6ea24421     	ushl	v1.4s, v1.4s, v2.4s
    8068: 0ea12802     	xtn	v2.2s, v0.2d
    806c: 6ef14400     	ushl	v0.2d, v0.2d, v17.2d
    8070: 0ea128a5     	xtn	v5.2s, v5.2d
    8074: 1e270111     	fmov	s17, w8
    8078: d35c7c28     	ubfx	x8, x1, #28, #4
    807c: 4e231c21     	and	v1.16b, v1.16b, v3.16b
    8080: 4e871800     	uzp1	v0.4s, v0.4s, v7.4s
    8084: 2ea64442     	ushl	v2.2s, v2.2s, v6.2s
    8088: 6e122246     	ext	v6.16b, v18.16b, v18.16b, #0x4
    808c: 4e0c1d31     	mov	v17.s[1], w9
    8090: d0ffffc9     	adrp	x9, 0x2000
    8094: 4e1c0430     	dup	v16.4s, v1.s[3]
    8098: 3dc23927     	ldr	q7, [x9, #0x8e0]
    809c: 12000c29     	and	w9, w1, #0xf
    80a0: 0e241c42     	and	v2.8b, v2.8b, v4.8b
    80a4: 0e241ca4     	and	v4.8b, v5.8b, v4.8b
    80a8: 4f000545     	movi	v5.4s, #0xa
    80ac: 6e0160c1     	ext	v1.16b, v6.16b, v1.16b, #0xc
    80b0: 4f0206e6     	movi	v6.4s, #0x57
    80b4: 4e231c00     	and	v0.16b, v0.16b, v3.16b
    80b8: 6e102210     	ext	v16.16b, v16.16b, v16.16b, #0x4
    80bc: 6e180491     	mov	v17.d[1], v4.d[0]
    80c0: 6ea034a4     	cmhi	v4.4s, v5.4s, v0.4s
    80c4: 6ea134e3     	cmhi	v3.4s, v7.4s, v1.4s
    80c8: 4e041d01     	mov	v1.s[0], w8
    80cc: 4ea68407     	add	v7.4s, v0.4s, v6.4s
    80d0: 6e026202     	ext	v2.16b, v16.16b, v2.16b, #0xc
    80d4: 4f011600     	orr	v0.4s, #0x30
    80d8: 52800148     	mov	w8, #0xa                // =10
    80dc: 6eb134b0     	cmhi	v16.4s, v5.4s, v17.4s
    80e0: 4ea68632     	add	v18.4s, v17.4s, v6.4s
    80e4: 4f011611     	orr	v17.4s, #0x30
    80e8: 79002008     	strh	w8, [x0, #0x10]
    80ec: 4ea68433     	add	v19.4s, v1.4s, v6.4s
    80f0: 4f011601     	orr	v1.4s, #0x30
    80f4: 6ee41ce0     	bif	v0.16b, v7.16b, v4.16b
    80f8: 4e1c1d22     	mov	v2.s[3], w9
    80fc: 4eb01e04     	mov	v4.16b, v16.16b
    8100: 6e721e24     	bsl	v4.16b, v17.16b, v18.16b
    8104: 6ee31e61     	bif	v1.16b, v19.16b, v3.16b
    8108: 4ea68446     	add	v6.4s, v2.4s, v6.4s
    810c: 6ea234a5     	cmhi	v5.4s, v5.4s, v2.4s
    8110: 4f011602     	orr	v2.4s, #0x30
    8114: 4e401880     	uzp1	v0.8h, v4.8h, v0.8h
    8118: 6ee51cc2     	bif	v2.16b, v6.16b, v5.16b
    811c: 4e421821     	uzp1	v1.8h, v1.8h, v2.8h
    8120: 4e011800     	uzp1	v0.16b, v0.16b, v1.16b
    8124: 3d800000     	str	q0, [x0]
    8128: d65f03c0     	ret
    812c: d503233f     	paciasp
    8130: d10103ff     	sub	sp, sp, #0x40
    8134: f9001bfe     	str	x30, [sp, #0x30]
    8138: d503201f     	nop
    813c: 10fd3f68     	adr	x8, 0x2928
    8140: ad400500     	ldp	q0, q1, [x8]
    8144: 3cc1b102     	ldur	q2, [x8, #0x1b]
    8148: 910003e8     	mov	x8, sp
    814c: 91006500     	add	x0, x8, #0x19
    8150: ad0007e0     	stp	q0, q1, [sp]
    8154: 3c81b3e2     	stur	q2, [sp, #0x1b]
    8158: d50320ff     	xpaclri
    815c: aa1e03e1     	mov	x1, x30
    8160: 97ffffad     	bl	0x8014 <.text+0x14>
    8164: 910003e0     	mov	x0, sp
    8168: 9400150e     	bl	0xd5a0 <strlen@plt>
    816c: aa0003e2     	mov	x2, x0
    8170: 910003e1     	mov	x1, sp
    8174: 52800040     	mov	w0, #0x2                // =2
    8178: 9400150e     	bl	0xd5b0 <write@plt>
    817c: 90000048     	adrp	x8, 0x10000
    8180: f941d908     	ldr	x8, [x8, #0x3b0]
    8184: b4000068     	cbz	x8, 0x8190 <.text+0x190>
    8188: 910003e0     	mov	x0, sp
    818c: 9400150d     	bl	0xd5c0 <android_set_abort_message@plt>
    8190: 94001510     	bl	0xd5d0 <abort@plt>
    8194: d503233f     	paciasp
    8198: d10103ff     	sub	sp, sp, #0x40
    819c: f9001bfe     	str	x30, [sp, #0x30]
    81a0: d503201f     	nop
    81a4: 70fd3d68     	adr	x8, 0x2953
    81a8: ad400500     	ldp	q0, q1, [x8]
    81ac: 3cc1b102     	ldur	q2, [x8, #0x1b]
    81b0: 910003e8     	mov	x8, sp
    81b4: 91006500     	add	x0, x8, #0x19
    81b8: ad0007e0     	stp	q0, q1, [sp]
    81bc: 3c81b3e2     	stur	q2, [sp, #0x1b]
    81c0: d50320ff     	xpaclri
    81c4: aa1e03e1     	mov	x1, x30
    81c8: 97ffff93     	bl	0x8014 <.text+0x14>
    81cc: 910003e0     	mov	x0, sp
    81d0: 940014f4     	bl	0xd5a0 <strlen@plt>
    81d4: aa0003e2     	mov	x2, x0
    81d8: 910003e1     	mov	x1, sp
    81dc: 52800040     	mov	w0, #0x2                // =2
    81e0: 940014f4     	bl	0xd5b0 <write@plt>
    81e4: 90000048     	adrp	x8, 0x10000
    81e8: f941d908     	ldr	x8, [x8, #0x3b0]
    81ec: b4000068     	cbz	x8, 0x81f8 <.text+0x1f8>
    81f0: 910003e0     	mov	x0, sp
    81f4: 940014f3     	bl	0xd5c0 <android_set_abort_message@plt>
    81f8: 940014f6     	bl	0xd5d0 <abort@plt>
    81fc: d503233f     	paciasp
    8200: d10103ff     	sub	sp, sp, #0x40
    8204: f9001bfe     	str	x30, [sp, #0x30]
    8208: d503201f     	nop
    820c: 50fd3b88     	adr	x8, 0x297e
    8210: ad400500     	ldp	q0, q1, [x8]
    8214: 3cc1b102     	ldur	q2, [x8, #0x1b]
    8218: 910003e8     	mov	x8, sp
    821c: 91006500     	add	x0, x8, #0x19
    8220: ad0007e0     	stp	q0, q1, [sp]
    8224: 3c81b3e2     	stur	q2, [sp, #0x1b]
    8228: d50320ff     	xpaclri
    822c: aa1e03e1     	mov	x1, x30
    8230: 97ffff79     	bl	0x8014 <.text+0x14>
    8234: 910003e0     	mov	x0, sp
    8238: 940014da     	bl	0xd5a0 <strlen@plt>
    823c: aa0003e2     	mov	x2, x0
    8240: 910003e1     	mov	x1, sp
    8244: 52800040     	mov	w0, #0x2                // =2
    8248: 940014da     	bl	0xd5b0 <write@plt>
    824c: 90000048     	adrp	x8, 0x10000
    8250: f941d908     	ldr	x8, [x8, #0x3b0]
    8254: b4000068     	cbz	x8, 0x8260 <.text+0x260>
    8258: 910003e0     	mov	x0, sp
    825c: 940014d9     	bl	0xd5c0 <android_set_abort_message@plt>
    8260: 940014dc     	bl	0xd5d0 <abort@plt>
    8264: d503233f     	paciasp
    8268: d101c3ff     	sub	sp, sp, #0x70
    826c: f90033fe     	str	x30, [sp, #0x60]
    8270: 52800200     	mov	w0, #0x10               // =16
    8274: 940014db     	bl	0xd5e0 <getauxval@plt>
    8278: 374000e0     	tbnz	w0, #0x8, 0x8294 <.text+0x294>
    827c: 90000069     	adrp	x9, 0x14000
    8280: f94033fe     	ldr	x30, [sp, #0x60]
    8284: 3900413f     	strb	wzr, [x9, #0x10]
    8288: 9101c3ff     	add	sp, sp, #0x70
    828c: d50323bf     	autiasp
    8290: d65f03c0     	ret
    8294: d503201f     	nop
    8298: 50fd4500     	adr	x0, 0x2b3a
    829c: 910013e1     	add	x1, sp, #0x4
    82a0: 940014d4     	bl	0xd5f0 <__system_property_get@plt>
    82a4: 7100001f     	cmp	w0, #0x0
    82a8: 540001cd     	b.le	0x82e0 <.text+0x2e0>
    82ac: d0ffffc1     	adrp	x1, 0x2000
    82b0: 912f5c21     	add	x1, x1, #0xbd7
    82b4: 910013e0     	add	x0, sp, #0x4
    82b8: 52800142     	mov	w2, #0xa                // =10
    82bc: 940014d1     	bl	0xd600 <strncmp@plt>
    82c0: 7100001f     	cmp	w0, #0x0
    82c4: 1a9f07e8     	cset	w8, ne
    82c8: 90000069     	adrp	x9, 0x14000
    82cc: f94033fe     	ldr	x30, [sp, #0x60]
    82d0: 39004128     	strb	w8, [x9, #0x10]
    82d4: 9101c3ff     	add	sp, sp, #0x70
    82d8: d50323bf     	autiasp
    82dc: d65f03c0     	ret
    82e0: 52800028     	mov	w8, #0x1                // =1
    82e4: 90000069     	adrp	x9, 0x14000
    82e8: f94033fe     	ldr	x30, [sp, #0x60]
    82ec: 39004128     	strb	w8, [x9, #0x10]
    82f0: 9101c3ff     	add	sp, sp, #0x70
    82f4: d50323bf     	autiasp
    82f8: d65f03c0     	ret
    82fc: d503245f     	bti	c
    8300: b7f000a0     	tbnz	x0, #0x3e, 0x8314 <.text+0x314>
    8304: aa1f03e9     	mov	x9, xzr
    8308: 90000068     	adrp	x8, 0x14000
    830c: 373800a0     	tbnz	w0, #0x7, 0x8320 <.text+0x320>
    8310: 14000007     	b	0x832c <.text+0x32c>
    8314: f9400829     	ldr	x9, [x1, #0x10]
    8318: 90000068     	adrp	x8, 0x14000
    831c: 36380080     	tbz	w0, #0x7, 0x832c <.text+0x32c>
    8320: f9400d0a     	ldr	x10, [x8, #0x18]
    8324: b276014a     	orr	x10, x10, #0x400
    8328: f9000d0a     	str	x10, [x8, #0x18]
    832c: 37200a20     	tbnz	w0, #0x4, 0x8470 <.text+0x470>
    8330: 37d80a80     	tbnz	w0, #0x1b, 0x8480 <.text+0x480>
    8334: 37380ae9     	tbnz	w9, #0x7, 0x8490 <.text+0x490>
    8338: 2a2003ea     	mvn	w10, w0
    833c: f26e055f     	tst	x10, #0xc0000
    8340: 54000b40     	b.eq	0x84a8 <.text+0x4a8>
    8344: 37a00ba0     	tbnz	w0, #0x14, 0x84b8 <.text+0x4b8>
    8348: 37b80c00     	tbnz	w0, #0x17, 0x84c8 <.text+0x4c8>
    834c: 37480c60     	tbnz	w0, #0x9, 0x84d8 <.text+0x4d8>
    8350: 37c00d00     	tbnz	w0, #0x18, 0x84f0 <.text+0x4f0>
    8354: 37600d60     	tbnz	w0, #0xc, 0x8500 <.text+0x500>
    8358: 37d00dc0     	tbnz	w0, #0x1a, 0x8510 <.text+0x510>
    835c: 37180e20     	tbnz	w0, #0x3, 0x8520 <.text+0x520>
    8360: 37280e80     	tbnz	w0, #0x5, 0x8530 <.text+0x530>
    8364: 37300ee0     	tbnz	w0, #0x6, 0x8540 <.text+0x540>
    8368: 37680f40     	tbnz	w0, #0xd, 0x8550 <.text+0x550>
    836c: 37700fa0     	tbnz	w0, #0xe, 0x8560 <.text+0x560>
    8370: 37e81000     	tbnz	w0, #0x1d, 0x8570 <.text+0x570>
    8374: 37e01060     	tbnz	w0, #0x1c, 0x8580 <.text+0x580>
    8378: 379010c9     	tbnz	w9, #0x12, 0x8590 <.text+0x590>
    837c: 37b01129     	tbnz	w9, #0x16, 0x85a0 <.text+0x5a0>
    8380: 37101189     	tbnz	w9, #0x2, 0x85b0 <.text+0x5b0>
    8384: 371811e9     	tbnz	w9, #0x3, 0x85c0 <.text+0x5c0>
    8388: 37201249     	tbnz	w9, #0x4, 0x85d0 <.text+0x5d0>
    838c: 372812a9     	tbnz	w9, #0x5, 0x85e0 <.text+0x5e0>
    8390: 37301309     	tbnz	w9, #0x6, 0x85f0 <.text+0x5f0>
    8394: 37001369     	tbnz	w9, #0x0, 0x8600 <.text+0x600>
    8398: 374013c0     	tbnz	w0, #0x8, 0x8610 <.text+0x610>
    839c: 37801429     	tbnz	w9, #0x10, 0x8620 <.text+0x620>
    83a0: 37681489     	tbnz	w9, #0xd, 0x8630 <.text+0x630>
    83a4: b70014e9     	tbnz	x9, #0x20, 0x8640 <.text+0x640>
    83a8: b7081549     	tbnz	x9, #0x21, 0x8650 <.text+0x650>
    83ac: 377815a9     	tbnz	w9, #0xf, 0x8660 <.text+0x660>
    83b0: 37401609     	tbnz	w9, #0x8, 0x8670 <.text+0x670>
    83b4: 37481669     	tbnz	w9, #0x9, 0x8680 <.text+0x680>
    83b8: 375016c9     	tbnz	w9, #0xa, 0x8690 <.text+0x690>
    83bc: 37581729     	tbnz	w9, #0xb, 0x86a0 <.text+0x6a0>
    83c0: 37881789     	tbnz	w9, #0x11, 0x86b0 <.text+0x6b0>
    83c4: 37a817e9     	tbnz	w9, #0x15, 0x86c0 <.text+0x6c0>
    83c8: 37f81849     	tbnz	w9, #0x1f, 0x86d0 <.text+0x6d0>
    83cc: 37b818a9     	tbnz	w9, #0x17, 0x86e0 <.text+0x6e0>
    83d0: 37c01909     	tbnz	w9, #0x18, 0x86f0 <.text+0x6f0>
    83d4: 37c81969     	tbnz	w9, #0x19, 0x8700 <.text+0x700>
    83d8: b75819c9     	tbnz	x9, #0x2b, 0x8710 <.text+0x710>
    83dc: 37581a20     	tbnz	w0, #0xb, 0x8720 <.text+0x720>
    83e0: f9400d0a     	ldr	x10, [x8, #0x18]
    83e4: 5280402c     	mov	w12, #0x201             // =513
    83e8: 9240012b     	and	x11, x9, #0x1
    83ec: ea0c001f     	tst	x0, x12
    83f0: 9270000c     	and	x12, x0, #0x10000
    83f4: b278054d     	orr	x13, x10, #0x300
    83f8: aa0c016b     	orr	x11, x11, x12
    83fc: 9a8d014a     	csel	x10, x10, x13, eq
    8400: f100017f     	cmp	x11, #0x0
    8404: 5290000b     	mov	w11, #0x8000            // =32768
    8408: b26e014c     	orr	x12, x10, #0x40000
    840c: 72a0800b     	movk	w11, #0x400, lsl #16
    8410: 9a8c014a     	csel	x10, x10, x12, eq
    8414: ea0b001f     	tst	x0, x11
    8418: 54000060     	b.eq	0x8424 <.text+0x424>
    841c: b26a014a     	orr	x10, x10, #0x400000
    8420: f9000d0a     	str	x10, [x8, #0x18]
    8424: d288000b     	mov	x11, #0x4000            // =16384
    8428: 530d312c     	lsl	w12, w9, #19
    842c: b265014d     	orr	x13, x10, #0x8000000
    8430: f2c0002b     	movk	x11, #0x1, lsl #32
    8434: ea0b013f     	tst	x9, x11
    8438: 9261018b     	and	x11, x12, #0x80000000
    843c: 9a8d014a     	csel	x10, x10, x13, eq
    8440: f27f013f     	tst	x9, #0x2
    8444: 926a0009     	and	x9, x0, #0x400000
    8448: aa0b014a     	orr	x10, x10, x11
    844c: d344fc0b     	lsr	x11, x0, #4
    8450: fa401924     	ccmp	x9, #0x0, #0x4, ne
    8454: b25c0149     	orr	x9, x10, #0x1000000000
    8458: 9a890149     	csel	x9, x10, x9, eq
    845c: 9273016a     	and	x10, x11, #0x2000
    8460: aa0a012a     	orr	x10, x9, x10
    8464: b2410149     	orr	x9, x10, #0x8000000000000000
    8468: f9000d09     	str	x9, [x8, #0x18]
    846c: d65f03c0     	ret
    8470: f9400d0a     	ldr	x10, [x8, #0x18]
    8474: b271014a     	orr	x10, x10, #0x8000
    8478: f9000d0a     	str	x10, [x8, #0x18]
    847c: 36dff5c0     	tbz	w0, #0x1b, 0x8334 <.text+0x334>
    8480: f9400d0a     	ldr	x10, [x8, #0x18]
    8484: b27f014a     	orr	x10, x10, #0x2
    8488: f9000d0a     	str	x10, [x8, #0x18]
    848c: 363ff569     	tbz	w9, #0x7, 0x8338 <.text+0x338>
    8490: f9400d0a     	ldr	x10, [x8, #0x18]
    8494: b27f054a     	orr	x10, x10, #0x6
    8498: f9000d0a     	str	x10, [x8, #0x18]
    849c: 2a2003ea     	mvn	w10, w0
    84a0: f26e055f     	tst	x10, #0xc0000
    84a4: 54fff501     	b.ne	0x8344 <.text+0x344>
    84a8: f9400d0a     	ldr	x10, [x8, #0x18]
    84ac: b27b014a     	orr	x10, x10, #0x20
    84b0: f9000d0a     	str	x10, [x8, #0x18]
    84b4: 36a7f4a0     	tbz	w0, #0x14, 0x8348 <.text+0x348>
    84b8: f9400d0a     	ldr	x10, [x8, #0x18]
    84bc: b27c014a     	orr	x10, x10, #0x10
    84c0: f9000d0a     	str	x10, [x8, #0x18]
    84c4: 36bff440     	tbz	w0, #0x17, 0x834c <.text+0x34c>
    84c8: f9400d0a     	ldr	x10, [x8, #0x18]
    84cc: b27d014a     	orr	x10, x10, #0x8
    84d0: f9000d0a     	str	x10, [x8, #0x18]
    84d4: 364ff3e0     	tbz	w0, #0x9, 0x8350 <.text+0x350>
    84d8: f9400d0a     	ldr	x10, [x8, #0x18]
    84dc: 5280200b     	mov	w11, #0x100             // =256
    84e0: 72a0002b     	movk	w11, #0x1, lsl #16
    84e4: aa0b014a     	orr	x10, x10, x11
    84e8: f9000d0a     	str	x10, [x8, #0x18]
    84ec: 36c7f340     	tbz	w0, #0x18, 0x8354 <.text+0x354>
    84f0: f9400d0a     	ldr	x10, [x8, #0x18]
    84f4: b26f014a     	orr	x10, x10, #0x20000
    84f8: f9000d0a     	str	x10, [x8, #0x18]
    84fc: 3667f2e0     	tbz	w0, #0xc, 0x8358 <.text+0x358>
    8500: f9400d0a     	ldr	x10, [x8, #0x18]
    8504: b27a014a     	orr	x10, x10, #0x40
    8508: f9000d0a     	str	x10, [x8, #0x18]
    850c: 36d7f280     	tbz	w0, #0x1a, 0x835c <.text+0x35c>
    8510: f9400d0a     	ldr	x10, [x8, #0x18]
    8514: b269014a     	orr	x10, x10, #0x800000
    8518: f9000d0a     	str	x10, [x8, #0x18]
    851c: 361ff220     	tbz	w0, #0x3, 0x8360 <.text+0x360>
    8520: f9400d0a     	ldr	x10, [x8, #0x18]
    8524: b272014a     	orr	x10, x10, #0x4000
    8528: f9000d0a     	str	x10, [x8, #0x18]
    852c: 362ff1c0     	tbz	w0, #0x5, 0x8364 <.text+0x364>
    8530: f9400d0a     	ldr	x10, [x8, #0x18]
    8534: b275014a     	orr	x10, x10, #0x800
    8538: f9000d0a     	str	x10, [x8, #0x18]
    853c: 3637f160     	tbz	w0, #0x6, 0x8368 <.text+0x368>
    8540: f9400d0a     	ldr	x10, [x8, #0x18]
    8544: b274014a     	orr	x10, x10, #0x1000
    8548: f9000d0a     	str	x10, [x8, #0x18]
    854c: 366ff100     	tbz	w0, #0xd, 0x836c <.text+0x36c>
    8550: f9400d0a     	ldr	x10, [x8, #0x18]
    8554: b26c014a     	orr	x10, x10, #0x100000
    8558: f9000d0a     	str	x10, [x8, #0x18]
    855c: 3677f0a0     	tbz	w0, #0xe, 0x8370 <.text+0x370>
    8560: f9400d0a     	ldr	x10, [x8, #0x18]
    8564: b26b014a     	orr	x10, x10, #0x200000
    8568: f9000d0a     	str	x10, [x8, #0x18]
    856c: 36eff040     	tbz	w0, #0x1d, 0x8374 <.text+0x374>
    8570: f9400d0a     	ldr	x10, [x8, #0x18]
    8574: b252014a     	orr	x10, x10, #0x400000000000
    8578: f9000d0a     	str	x10, [x8, #0x18]
    857c: 36e7efe0     	tbz	w0, #0x1c, 0x8378 <.text+0x378>
    8580: f9400d0a     	ldr	x10, [x8, #0x18]
    8584: b24f014a     	orr	x10, x10, #0x2000000000000
    8588: f9000d0a     	str	x10, [x8, #0x18]
    858c: 3697ef89     	tbz	w9, #0x12, 0x837c <.text+0x37c>
    8590: f9400d0a     	ldr	x10, [x8, #0x18]
    8594: b255054a     	orr	x10, x10, #0x180000000000
    8598: f9000d0a     	str	x10, [x8, #0x18]
    859c: 36b7ef29     	tbz	w9, #0x16, 0x8380 <.text+0x380>
    85a0: f9400d0a     	ldr	x10, [x8, #0x18]
    85a4: b255094a     	orr	x10, x10, #0x380000000000
    85a8: f9000d0a     	str	x10, [x8, #0x18]
    85ac: 3617eec9     	tbz	w9, #0x2, 0x8384 <.text+0x384>
    85b0: f9400d0a     	ldr	x10, [x8, #0x18]
    85b4: b25b014a     	orr	x10, x10, #0x2000000000
    85b8: f9000d0a     	str	x10, [x8, #0x18]
    85bc: 361fee69     	tbz	w9, #0x3, 0x8388 <.text+0x388>
    85c0: f9400d0a     	ldr	x10, [x8, #0x18]
    85c4: b25b054a     	orr	x10, x10, #0x6000000000
    85c8: f9000d0a     	str	x10, [x8, #0x18]
    85cc: 3627ee09     	tbz	w9, #0x4, 0x838c <.text+0x38c>
    85d0: f9400d0a     	ldr	x10, [x8, #0x18]
    85d4: b259014a     	orr	x10, x10, #0x8000000000
    85d8: f9000d0a     	str	x10, [x8, #0x18]
    85dc: 362feda9     	tbz	w9, #0x5, 0x8390 <.text+0x390>
    85e0: f9400d0a     	ldr	x10, [x8, #0x18]
    85e4: b258014a     	orr	x10, x10, #0x10000000000
    85e8: f9000d0a     	str	x10, [x8, #0x18]
    85ec: 3637ed49     	tbz	w9, #0x6, 0x8394 <.text+0x394>
    85f0: f9400d0a     	ldr	x10, [x8, #0x18]
    85f4: b257014a     	orr	x10, x10, #0x20000000000
    85f8: f9000d0a     	str	x10, [x8, #0x18]
    85fc: 3607ece9     	tbz	w9, #0x0, 0x8398 <.text+0x398>
    8600: f9400d0a     	ldr	x10, [x8, #0x18]
    8604: b26d014a     	orr	x10, x10, #0x80000
    8608: f9000d0a     	str	x10, [x8, #0x18]
    860c: 3647ec80     	tbz	w0, #0x8, 0x839c <.text+0x39c>
    8610: f9400d0a     	ldr	x10, [x8, #0x18]
    8614: b279014a     	orr	x10, x10, #0x80
    8618: f9000d0a     	str	x10, [x8, #0x18]
    861c: 3687ec29     	tbz	w9, #0x10, 0x83a0 <.text+0x3a0>
    8620: f9400d0a     	ldr	x10, [x8, #0x18]
    8624: b240014a     	orr	x10, x10, #0x1
    8628: f9000d0a     	str	x10, [x8, #0x18]
    862c: 366febc9     	tbz	w9, #0xd, 0x83a4 <.text+0x3a4>
    8630: f9400d0a     	ldr	x10, [x8, #0x18]
    8634: b266014a     	orr	x10, x10, #0x4000000
    8638: f9000d0a     	str	x10, [x8, #0x18]
    863c: b607eb69     	tbz	x9, #0x20, 0x83a8 <.text+0x3a8>
    8640: f9400d0a     	ldr	x10, [x8, #0x18]
    8644: b264014a     	orr	x10, x10, #0x10000000
    8648: f9000d0a     	str	x10, [x8, #0x18]
    864c: b60feb09     	tbz	x9, #0x21, 0x83ac <.text+0x3ac>
    8650: f9400d0a     	ldr	x10, [x8, #0x18]
    8654: b260014a     	orr	x10, x10, #0x100000000
    8658: f9000d0a     	str	x10, [x8, #0x18]
    865c: 367feaa9     	tbz	w9, #0xf, 0x83b0 <.text+0x3b0>
    8660: f9400d0a     	ldr	x10, [x8, #0x18]
    8664: b267014a     	orr	x10, x10, #0x2000000
    8668: f9000d0a     	str	x10, [x8, #0x18]
    866c: 3647ea49     	tbz	w9, #0x8, 0x83b4 <.text+0x3b4>
    8670: f9400d0a     	ldr	x10, [x8, #0x18]
    8674: b268014a     	orr	x10, x10, #0x1000000
    8678: f9000d0a     	str	x10, [x8, #0x18]
    867c: 364fe9e9     	tbz	w9, #0x9, 0x83b8 <.text+0x3b8>
    8680: f9400d0a     	ldr	x10, [x8, #0x18]
    8684: b25f014a     	orr	x10, x10, #0x200000000
    8688: f9000d0a     	str	x10, [x8, #0x18]
    868c: 3657e989     	tbz	w9, #0xa, 0x83bc <.text+0x3bc>
    8690: f9400d0a     	ldr	x10, [x8, #0x18]
    8694: b25e014a     	orr	x10, x10, #0x400000000
    8698: f9000d0a     	str	x10, [x8, #0x18]
    869c: 365fe929     	tbz	w9, #0xb, 0x83c0 <.text+0x3c0>
    86a0: f9400d0a     	ldr	x10, [x8, #0x18]
    86a4: b25d014a     	orr	x10, x10, #0x800000000
    86a8: f9000d0a     	str	x10, [x8, #0x18]
    86ac: 368fe8c9     	tbz	w9, #0x11, 0x83c4 <.text+0x3c4>
    86b0: f9400d0a     	ldr	x10, [x8, #0x18]
    86b4: b24e014a     	orr	x10, x10, #0x4000000000000
    86b8: f9000d0a     	str	x10, [x8, #0x18]
    86bc: 36afe869     	tbz	w9, #0x15, 0x83c8 <.text+0x3c8>
    86c0: f9400d0a     	ldr	x10, [x8, #0x18]
    86c4: b263014a     	orr	x10, x10, #0x20000000
    86c8: f9000d0a     	str	x10, [x8, #0x18]
    86cc: 36ffe809     	tbz	w9, #0x1f, 0x83cc <.text+0x3cc>
    86d0: f9400d0a     	ldr	x10, [x8, #0x18]
    86d4: b24a014a     	orr	x10, x10, #0x40000000000000
    86d8: f9000d0a     	str	x10, [x8, #0x18]
    86dc: 36bfe7a9     	tbz	w9, #0x17, 0x83d0 <.text+0x3d0>
    86e0: f9400d0a     	ldr	x10, [x8, #0x18]
    86e4: b256014a     	orr	x10, x10, #0x40000000000
    86e8: f9000d0a     	str	x10, [x8, #0x18]
    86ec: 36c7e749     	tbz	w9, #0x18, 0x83d4 <.text+0x3d4>
    86f0: f9400d0a     	ldr	x10, [x8, #0x18]
    86f4: b248014a     	orr	x10, x10, #0x100000000000000
    86f8: f9000d0a     	str	x10, [x8, #0x18]
    86fc: 36cfe6e9     	tbz	w9, #0x19, 0x83d8 <.text+0x3d8>
    8700: f9400d0a     	ldr	x10, [x8, #0x18]
    8704: b249014a     	orr	x10, x10, #0x80000000000000
    8708: f9000d0a     	str	x10, [x8, #0x18]
    870c: b65fe689     	tbz	x9, #0x2b, 0x83dc <.text+0x3dc>
    8710: f9400d0a     	ldr	x10, [x8, #0x18]
    8714: b245014a     	orr	x10, x10, #0x800000000000000
    8718: f9000d0a     	str	x10, [x8, #0x18]
    871c: 365fe620     	tbz	w0, #0xb, 0x83e0 <.text+0x3e0>
    8720: d5380429     	mrs	x9, ID_AA64PFR1_EL1
    8724: f2780d3f     	tst	x9, #0xf00
    8728: 54000080     	b.eq	0x8738 <.text+0x738>
    872c: f9400d0a     	ldr	x10, [x8, #0x18]
    8730: b255014a     	orr	x10, x10, #0x80000000000
    8734: f9000d0a     	str	x10, [x8, #0x18]
    8738: 927c0d2a     	and	x10, x9, #0xf0
    873c: f100415f     	cmp	x10, #0x10
    8740: 54000260     	b.eq	0x878c <.text+0x78c>
    8744: 92680d29     	and	x9, x9, #0xf000000
    8748: 52a0400a     	mov	w10, #0x2000000         // =33554432
    874c: eb0a013f     	cmp	x9, x10
    8750: 540002c0     	b.eq	0x87a8 <.text+0x7a8>
    8754: d5380409     	mrs	x9, ID_AA64PFR0_EL1
    8758: 2a2903ea     	mvn	w10, w9
    875c: f2700d5f     	tst	x10, #0xf0000
    8760: 54000321     	b.ne	0x87c4 <.text+0x7c4>
    8764: f2600d3f     	tst	x9, #0xf00000000
    8768: 54000380     	b.eq	0x87d8 <.text+0x7d8>
    876c: d5380489     	mrs	x9, ID_AA64ZFR0_EL1
    8770: 92400d2b     	and	x11, x9, #0xf
    8774: f9400d0a     	ldr	x10, [x8, #0x18]
    8778: f100057f     	cmp	x11, #0x1
    877c: 54000320     	b.eq	0x87e0 <.text+0x7e0>
    8780: b500032b     	cbnz	x11, 0x87e4 <.text+0x7e4>
    8784: b262014a     	orr	x10, x10, #0x40000000
    8788: 14000017     	b	0x87e4 <.text+0x7e4>
    878c: f9400d0a     	ldr	x10, [x8, #0x18]
    8790: b250014a     	orr	x10, x10, #0x1000000000000
    8794: f9000d0a     	str	x10, [x8, #0x18]
    8798: 92680d29     	and	x9, x9, #0xf000000
    879c: 52a0400a     	mov	w10, #0x2000000         // =33554432
    87a0: eb0a013f     	cmp	x9, x10
    87a4: 54fffd81     	b.ne	0x8754 <.text+0x754>
    87a8: f9400d09     	ldr	x9, [x8, #0x18]
    87ac: b2470129     	orr	x9, x9, #0x200000000000000
    87b0: f9000d09     	str	x9, [x8, #0x18]
    87b4: d5380409     	mrs	x9, ID_AA64PFR0_EL1
    87b8: 2a2903ea     	mvn	w10, w9
    87bc: f2700d5f     	tst	x10, #0xf0000
    87c0: 54fffd20     	b.eq	0x8764 <.text+0x764>
    87c4: f9400d0a     	ldr	x10, [x8, #0x18]
    87c8: b278054a     	orr	x10, x10, #0x300
    87cc: f9000d0a     	str	x10, [x8, #0x18]
    87d0: f2600d3f     	tst	x9, #0xf00000000
    87d4: 54fffcc1     	b.ne	0x876c <.text+0x76c>
    87d8: f9400d0a     	ldr	x10, [x8, #0x18]
    87dc: 14000005     	b	0x87f0 <.text+0x7f0>
    87e0: b25c014a     	orr	x10, x10, #0x1000000000
    87e4: b261014b     	orr	x11, x10, #0x80000000
    87e8: f26c0d3f     	tst	x9, #0xf00000
    87ec: 9a8b014a     	csel	x10, x10, x11, eq
    87f0: d5380609     	mrs	x9, ID_AA64ISAR0_EL1
    87f4: b273014b     	orr	x11, x10, #0x2000
    87f8: f2600d3f     	tst	x9, #0xf00000000
    87fc: 9a8b014a     	csel	x10, x10, x11, eq
    8800: d5380629     	mrs	x9, ID_AA64ISAR1_EL1
    8804: d3545d2b     	ubfx	x11, x9, #20, #4
    8808: b26e014c     	orr	x12, x10, #0x40000
    880c: f2400d3f     	tst	x9, #0xf
    8810: 9a8c014a     	csel	x10, x10, x12, eq
    8814: b400012b     	cbz	x11, 0x8838 <.text+0x838>
    8818: f1000d7f     	cmp	x11, #0x3
    881c: 540000c1     	b.ne	0x8834 <.text+0x834>
    8820: d2a0080b     	mov	x11, #0x400000          // =4194304
    8824: f2e0800b     	movk	x11, #0x400, lsl #48
    8828: aa0b014a     	orr	x10, x10, x11
    882c: f9000d0a     	str	x10, [x8, #0x18]
    8830: 14000002     	b	0x8838 <.text+0x838>
    8834: b26a014a     	orr	x10, x10, #0x400000
    8838: 92580d2b     	and	x11, x9, #0xf0000000000
    883c: d2c0400c     	mov	x12, #0x20000000000     // =2199023255552
    8840: b251014d     	orr	x13, x10, #0x800000000000
    8844: eb0c017f     	cmp	x11, x12
    8848: d37cfd2b     	lsr	x11, x9, #60
    884c: 9a8a01aa     	csel	x10, x13, x10, eq
    8850: f2540d3f     	tst	x9, #0xf00000000000
    8854: b265014c     	orr	x12, x10, #0x8000000
    8858: 9a8c014a     	csel	x10, x10, x12, eq
    885c: b4ffe04b     	cbz	x11, 0x8464 <.text+0x464>
    8860: d37dfd29     	lsr	x9, x9, #61
    8864: b4000129     	cbz	x9, 0x8888 <.text+0x888>
    8868: f100097f     	cmp	x11, #0x2
    886c: d2e00309     	mov	x9, #0x18000000000000   // =6755399441055744
    8870: d2e0070b     	mov	x11, #0x38000000000000  // =15762598695796736
    8874: 9a898169     	csel	x9, x11, x9, hi
    8878: aa09014a     	orr	x10, x10, x9
    887c: b2410149     	orr	x9, x10, #0x8000000000000000
    8880: f9000d09     	str	x9, [x8, #0x18]
    8884: d65f03c0     	ret
    8888: b24d014a     	orr	x10, x10, #0x8000000000000
    888c: b2410149     	orr	x9, x10, #0x8000000000000000
    8890: f9000d09     	str	x9, [x8, #0x18]
    8894: d65f03c0     	ret
    8898: d503245f     	bti	c
    889c: 90000068     	adrp	x8, 0x14000
    88a0: f9400d08     	ldr	x8, [x8, #0x18]
    88a4: b4000048     	cbz	x8, 0x88ac <.text+0x8ac>
    88a8: d65f03c0     	ret
    88ac: d503233f     	paciasp
    88b0: d101c3ff     	sub	sp, sp, #0x70
    88b4: a9064ffe     	stp	x30, x19, [sp, #0x60]
    88b8: d503201f     	nop
    88bc: 50fd13e0     	adr	x0, 0x2b3a
    88c0: 910003e1     	mov	x1, sp
    88c4: 9400134b     	bl	0xd5f0 <__system_property_get@plt>
    88c8: 7100001f     	cmp	w0, #0x0
    88cc: 540000ed     	b.le	0x88e8 <.text+0x8e8>
    88d0: d0ffffc1     	adrp	x1, 0x2000
    88d4: 912f5c21     	add	x1, x1, #0xbd7
    88d8: 910003e0     	mov	x0, sp
    88dc: 52800142     	mov	w2, #0xa                // =10
    88e0: 94001348     	bl	0xd600 <strncmp@plt>
    88e4: 34000180     	cbz	w0, 0x8914 <.text+0x914>
    88e8: 52800200     	mov	w0, #0x10               // =16
    88ec: 9400133d     	bl	0xd5e0 <getauxval@plt>
    88f0: aa0003f3     	mov	x19, x0
    88f4: 52800340     	mov	w0, #0x1a               // =26
    88f8: 9400133a     	bl	0xd5e0 <getauxval@plt>
    88fc: 52800308     	mov	w8, #0x18               // =24
    8900: f9000be0     	str	x0, [sp, #0x10]
    8904: b2420260     	orr	x0, x19, #0x4000000000000000
    8908: 910003e1     	mov	x1, sp
    890c: a9004fe8     	stp	x8, x19, [sp]
    8910: 97fffe7b     	bl	0x82fc <.text+0x2fc>
    8914: a9464ffe     	ldp	x30, x19, [sp, #0x60]
    8918: 9101c3ff     	add	sp, sp, #0x70
    891c: d50323bf     	autiasp
    8920: d65f03c0     	ret
    8924: b40000a0     	cbz	x0, 0x8938 <.text+0x938>
    8928: 39400008     	ldrb	w8, [x0]
    892c: 7100151f     	cmp	w8, #0x5
    8930: 54000043     	b.lo	0x8938 <.text+0x938>
    8934: d65f03c0     	ret
    8938: d42aa040     	brk	#0x5502
    893c: aa0003e2     	mov	x2, x0
    8940: 52800080     	mov	w0, #0x4                // =4
    8944: 52820001     	mov	w1, #0x1000             // =4096
    8948: 140011e2     	b	0xd0d0 <MinkDescriptor_getRootEnv@plt>
    894c: 140011e1     	b	0xd0d0 <MinkDescriptor_getRootEnv@plt>
    8950: d10483ff     	sub	sp, sp, #0x120
    8954: a90c7bfd     	stp	x29, x30, [sp, #0xc0]
    8958: f9006bfc     	str	x28, [sp, #0xd0]
    895c: a90e67fa     	stp	x26, x25, [sp, #0xe0]
    8960: a90f5ff8     	stp	x24, x23, [sp, #0xf0]
    8964: a91057f6     	stp	x22, x21, [sp, #0x100]
    8968: a9114ff4     	stp	x20, x19, [sp, #0x110]
    896c: 910303fd     	add	x29, sp, #0xc0
    8970: d53bd059     	mrs	x25, TPIDR_EL0
    8974: aa0003f3     	mov	x19, x0
    8978: 910023e2     	add	x2, sp, #0x8
    897c: f9401728     	ldr	x8, [x25, #0x28]
    8980: 52800080     	mov	w0, #0x4                // =4
    8984: 52820001     	mov	w1, #0x1000             // =4096
    8988: f81f83a8     	stur	x8, [x29, #-0x8]
    898c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    8990: 940011d0     	bl	0xd0d0 <MinkDescriptor_getRootEnv@plt>
    8994: 34000120     	cbz	w0, 0x89b8 <.text+0x9b8>
    8998: d503201f     	nop
    899c: 70fd1f01     	adr	x1, 0x2d7f
    89a0: f0ffffc2     	adrp	x2, 0x3000
    89a4: 91074042     	add	x2, x2, #0x1d0
    89a8: 528000c0     	mov	w0, #0x6                // =6
    89ac: 52800023     	mov	w3, #0x1                // =1
    89b0: 940011cc     	bl	0xd0e0 <__android_log_print@plt>
    89b4: 140000aa     	b	0x8c5c <.text+0xc5c>
    89b8: 6f00e400     	movi	v0.2d, #0000000000000000
    89bc: d29ef9f7     	mov	x23, #0xf7cf            // =63439
    89c0: aa1f03f6     	mov	x22, xzr
    89c4: f2bc6a77     	movk	x23, #0xe353, lsl #16
    89c8: aa1f03f4     	mov	x20, xzr
    89cc: 9100c3e8     	add	x8, sp, #0x30
    89d0: f2d374b7     	movk	x23, #0x9ba5, lsl #32
    89d4: f9005bff     	str	xzr, [sp, #0xb0]
    89d8: f2e41897     	movk	x23, #0x20c4, lsl #48
    89dc: a901ffff     	stp	xzr, xzr, [sp, #0x18]
    89e0: ad030100     	stp	q0, q0, [x8, #0x60]
    89e4: ad0183e0     	stp	q0, q0, [sp, #0x30]
    89e8: ad0283e0     	stp	q0, q0, [sp, #0x50]
    89ec: ad0383e0     	stp	q0, q0, [sp, #0x70]
    89f0: f90017ff     	str	xzr, [sp, #0x28]
    89f4: b14006d5     	adds	x21, x22, #0x1, lsl #12 // =0x1000
    89f8: 540014c2     	b.hs	0x8c90 <.text+0xc90>
    89fc: aa1403e0     	mov	x0, x20
    8a00: 940011bc     	bl	0xd0f0 <free@plt>
    8a04: 52800020     	mov	w0, #0x1                // =1
    8a08: aa1503e1     	mov	x1, x21
    8a0c: 940011bd     	bl	0xd100 <calloc@plt>
    8a10: b4000f60     	cbz	x0, 0x8bfc <.text+0xbfc>
    8a14: aa0003f4     	mov	x20, x0
    8a18: 9100c3e0     	add	x0, sp, #0x30
    8a1c: aa1503e2     	mov	x2, x21
    8a20: aa1403e1     	mov	x1, x20
    8a24: 940011bb     	bl	0xd110 <QCBOREncode_Init@plt>
    8a28: 9100c3e0     	add	x0, sp, #0x30
    8a2c: aa1f03e1     	mov	x1, xzr
    8a30: 92f00002     	mov	x2, #0x7fffffffffffffff // =9223372036854775807
    8a34: 92800003     	mov	x3, #-0x1               // =-1
    8a38: 2a1f03e4     	mov	w4, wzr
    8a3c: 940011b9     	bl	0xd120 <QCBOREncode_OpenMap_3@plt>
    8a40: 940011c0     	bl	0xd140 <getuid@plt>
    8a44: 2a0003e4     	mov	w4, w0
    8a48: 9100c3e0     	add	x0, sp, #0x30
    8a4c: aa1f03e1     	mov	x1, xzr
    8a50: 52800022     	mov	w2, #0x1                // =1
    8a54: 92800003     	mov	x3, #-0x1               // =-1
    8a58: 940011b6     	bl	0xd130 <QCBOREncode_AddInt64_3@plt>
    8a5c: 940011bd     	bl	0xd150 <_ZNSt3__16chrono12system_clock3nowEv@plt>
    8a60: 9b577c08     	smulh	x8, x0, x23
    8a64: 9100c3e0     	add	x0, sp, #0x30
    8a68: aa1f03e1     	mov	x1, xzr
    8a6c: 528000c2     	mov	w2, #0x6                // =6
    8a70: 92800003     	mov	x3, #-0x1               // =-1
    8a74: 9347fd09     	asr	x9, x8, #7
    8a78: 8b48fd24     	add	x4, x9, x8, lsr #63
    8a7c: 940011ad     	bl	0xd130 <QCBOREncode_AddInt64_3@plt>
    8a80: 9100c3e0     	add	x0, sp, #0x30
    8a84: 940011b7     	bl	0xd160 <QCBOREncode_CloseArray@plt>
    8a88: 9100c3e0     	add	x0, sp, #0x30
    8a8c: 910063e1     	add	x1, sp, #0x18
    8a90: 940011b8     	bl	0xd170 <QCBOREncode_Finish2@plt>
    8a94: 7100041f     	cmp	w0, #0x1
    8a98: 914006d6     	add	x22, x22, #0x1, lsl #12 // =0x1000
    8a9c: 54fffac0     	b.eq	0x89f4 <.text+0x9f4>
    8aa0: f94013f8     	ldr	x24, [sp, #0x20]
    8aa4: 52800300     	mov	w0, #0x18               // =24
    8aa8: 9400128e     	bl	0xd4e0 <_Znwm@plt>
    8aac: 52800028     	mov	w8, #0x1                // =1
    8ab0: aa0003f5     	mov	x21, x0
    8ab4: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    8ab8: f900001f     	str	xzr, [x0]
    8abc: b9000008     	str	w8, [x0]
    8ac0: aa1803e0     	mov	x0, x24
    8ac4: 9400129f     	bl	0xd540 <_Znam@plt>
    8ac8: aa1403e1     	mov	x1, x20
    8acc: aa1803e2     	mov	x2, x24
    8ad0: aa0003f7     	mov	x23, x0
    8ad4: f9000ab8     	str	x24, [x21, #0x10]
    8ad8: 940012de     	bl	0xd650 <memcpy@plt>
    8adc: f90006b7     	str	x23, [x21, #0x8]
    8ae0: a940dff6     	ldp	x22, x23, [sp, #0x8]
    8ae4: d503201f     	nop
    8ae8: 10022848     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    8aec: a9047fff     	stp	xzr, xzr, [sp, #0x40]
    8af0: cb0802c8     	sub	x8, x22, x8
    8af4: 93c8091a     	ror	x26, x8, #0x2
    8af8: 90000028     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    8afc: 913fd108     	add	x8, x8, #0xff4
    8b00: a90357e8     	stp	x8, x21, [sp, #0x30]
    8b04: f100135f     	cmp	x26, #0x4
    8b08: 54000dc2     	b.hs	0x8cc0 <.text+0xcc0>
    8b0c: 9100c3e2     	add	x2, sp, #0x30
    8b10: aa1703e0     	mov	x0, x23
    8b14: 52800041     	mov	w1, #0x2                // =2
    8b18: 52822003     	mov	w3, #0x1100             // =4352
    8b1c: d63f02c0     	blr	x22
    8b20: 3dc013e0     	ldr	q0, [sp, #0x40]
    8b24: 7100081f     	cmp	w0, #0x2
    8b28: 3d800260     	str	q0, [x19]
    8b2c: 54000060     	b.eq	0x8b38 <.text+0xb38>
    8b30: 3101701f     	cmn	w0, #0x5c
    8b34: 54000381     	b.ne	0x8ba4 <.text+0xba4>
    8b38: d503201f     	nop
    8b3c: 70fd1201     	adr	x1, 0x2d7f
    8b40: d0ffffc2     	adrp	x2, 0x2000
    8b44: 913b8c42     	add	x2, x2, #0xee3
    8b48: 52800060     	mov	w0, #0x3                // =3
    8b4c: 94001165     	bl	0xd0e0 <__android_log_print@plt>
    8b50: f100135f     	cmp	x26, #0x4
    8b54: a9047fff     	stp	xzr, xzr, [sp, #0x40]
    8b58: a90363f4     	stp	x20, x24, [sp, #0x30]
    8b5c: 54000ce2     	b.hs	0x8cf8 <.text+0xcf8>
    8b60: 9100c3e2     	add	x2, sp, #0x30
    8b64: aa1703e0     	mov	x0, x23
    8b68: 52800021     	mov	w1, #0x1                // =1
    8b6c: 52820023     	mov	w3, #0x1001             // =4097
    8b70: d63f02c0     	blr	x22
    8b74: 3dc013e0     	ldr	q0, [sp, #0x40]
    8b78: 3d800260     	str	q0, [x19]
    8b7c: 34000140     	cbz	w0, 0x8ba4 <.text+0xba4>
    8b80: 2a0003f3     	mov	w19, w0
    8b84: d503201f     	nop
    8b88: 70fd0fa1     	adr	x1, 0x2d7f
    8b8c: d0ffffc2     	adrp	x2, 0x2000
    8b90: 912f8842     	add	x2, x2, #0xbe2
    8b94: 528000c0     	mov	w0, #0x6                // =6
    8b98: 2a1303e3     	mov	w3, w19
    8b9c: 94001151     	bl	0xd0e0 <__android_log_print@plt>
    8ba0: 2a1303e0     	mov	w0, w19
    8ba4: 2a0003f3     	mov	w19, w0
    8ba8: aa1403e0     	mov	x0, x20
    8bac: 94001151     	bl	0xd0f0 <free@plt>
    8bb0: f100135f     	cmp	x26, #0x4
    8bb4: 54000942     	b.hs	0x8cdc <.text+0xcdc>
    8bb8: aa1703e0     	mov	x0, x23
    8bbc: 529fffe1     	mov	w1, #0xffff             // =65535
    8bc0: aa1f03e2     	mov	x2, xzr
    8bc4: 2a1f03e3     	mov	w3, wzr
    8bc8: d63f02c0     	blr	x22
    8bcc: 12800000     	mov	w0, #-0x1               // =-1
    8bd0: aa1503e1     	mov	x1, x21
    8bd4: 9400110b     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    8bd8: 7100041f     	cmp	w0, #0x1
    8bdc: 540000c1     	b.ne	0x8bf4 <.text+0xbf4>
    8be0: f94006a0     	ldr	x0, [x21, #0x8]
    8be4: b4000040     	cbz	x0, 0x8bec <.text+0xbec>
    8be8: 9400125a     	bl	0xd550 <_ZdaPv@plt>
    8bec: aa1503e0     	mov	x0, x21
    8bf0: 94001240     	bl	0xd4f0 <_ZdlPv@plt>
    8bf4: 2a1303e0     	mov	w0, w19
    8bf8: 1400001a     	b	0x8c60 <.text+0xc60>
    8bfc: d503201f     	nop
    8c00: 70fd0bf3     	adr	x19, 0x2d7f
    8c04: d0ffffc2     	adrp	x2, 0x2000
    8c08: 912d0842     	add	x2, x2, #0xb42
    8c0c: 528000c0     	mov	w0, #0x6                // =6
    8c10: aa1303e1     	mov	x1, x19
    8c14: aa1503e3     	mov	x3, x21
    8c18: 94001132     	bl	0xd0e0 <__android_log_print@plt>
    8c1c: d0ffffc2     	adrp	x2, 0x2000
    8c20: 9131b842     	add	x2, x2, #0xc6e
    8c24: 528000c0     	mov	w0, #0x6                // =6
    8c28: aa1303e1     	mov	x1, x19
    8c2c: 9400112d     	bl	0xd0e0 <__android_log_print@plt>
    8c30: a94083f3     	ldp	x19, x0, [sp, #0x8]
    8c34: d503201f     	nop
    8c38: 10021dc8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    8c3c: cb080268     	sub	x8, x19, x8
    8c40: 93c80908     	ror	x8, x8, #0x2
    8c44: f100111f     	cmp	x8, #0x4
    8c48: 54000282     	b.hs	0x8c98 <.text+0xc98>
    8c4c: 529fffe1     	mov	w1, #0xffff             // =65535
    8c50: aa1f03e2     	mov	x2, xzr
    8c54: 2a1f03e3     	mov	w3, wzr
    8c58: d63f0260     	blr	x19
    8c5c: 12800000     	mov	w0, #-0x1               // =-1
    8c60: f9401728     	ldr	x8, [x25, #0x28]
    8c64: f85f83a9     	ldur	x9, [x29, #-0x8]
    8c68: eb09011f     	cmp	x8, x9
    8c6c: 54000141     	b.ne	0x8c94 <.text+0xc94>
    8c70: a9514ff4     	ldp	x20, x19, [sp, #0x110]
    8c74: f9406bfc     	ldr	x28, [sp, #0xd0]
    8c78: a95057f6     	ldp	x22, x21, [sp, #0x100]
    8c7c: a94f5ff8     	ldp	x24, x23, [sp, #0xf0]
    8c80: a94e67fa     	ldp	x26, x25, [sp, #0xe0]
    8c84: a94c7bfd     	ldp	x29, x30, [sp, #0xc0]
    8c88: 910483ff     	add	sp, sp, #0x120
    8c8c: d65f03c0     	ret
    8c90: 97fffd27     	bl	0x812c <.text+0x12c>
    8c94: 94001263     	bl	0xd620 <__stack_chk_fail@plt>
    8c98: d2955a88     	mov	x8, #0xaad4             // =43732
    8c9c: aa0003f4     	mov	x20, x0
    8ca0: aa1303e1     	mov	x1, x19
    8ca4: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    8ca8: f2c518a8     	movk	x8, #0x28c5, lsl #32
    8cac: f2e4cac8     	movk	x8, #0x2656, lsl #48
    8cb0: aa0803e0     	mov	x0, x8
    8cb4: 94001133     	bl	0xd180 <__cfi_slowpath@plt>
    8cb8: aa1403e0     	mov	x0, x20
    8cbc: 17ffffe4     	b	0x8c4c <.text+0xc4c>
    8cc0: d2955a80     	mov	x0, #0xaad4             // =43732
    8cc4: aa1603e1     	mov	x1, x22
    8cc8: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    8ccc: f2c518a0     	movk	x0, #0x28c5, lsl #32
    8cd0: f2e4cac0     	movk	x0, #0x2656, lsl #48
    8cd4: 9400112b     	bl	0xd180 <__cfi_slowpath@plt>
    8cd8: 17ffff8d     	b	0x8b0c <.text+0xb0c>
    8cdc: d2955a80     	mov	x0, #0xaad4             // =43732
    8ce0: aa1603e1     	mov	x1, x22
    8ce4: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    8ce8: f2c518a0     	movk	x0, #0x28c5, lsl #32
    8cec: f2e4cac0     	movk	x0, #0x2656, lsl #48
    8cf0: 94001124     	bl	0xd180 <__cfi_slowpath@plt>
    8cf4: 17ffffb1     	b	0x8bb8 <.text+0xbb8>
    8cf8: d2955a80     	mov	x0, #0xaad4             // =43732
    8cfc: aa1603e1     	mov	x1, x22
    8d00: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    8d04: f2c518a0     	movk	x0, #0x28c5, lsl #32
    8d08: f2e4cac0     	movk	x0, #0x2656, lsl #48
    8d0c: 9400111d     	bl	0xd180 <__cfi_slowpath@plt>
    8d10: 17ffff94     	b	0x8b60 <.text+0xb60>
    8d14: d10203ff     	sub	sp, sp, #0x80
    8d18: a9047bfd     	stp	x29, x30, [sp, #0x40]
    8d1c: a9055ff8     	stp	x24, x23, [sp, #0x50]
    8d20: a90657f6     	stp	x22, x21, [sp, #0x60]
    8d24: a9074ff4     	stp	x20, x19, [sp, #0x70]
    8d28: 910103fd     	add	x29, sp, #0x40
    8d2c: d53bd057     	mrs	x23, TPIDR_EL0
    8d30: f94016e8     	ldr	x8, [x23, #0x28]
    8d34: f81f83a8     	stur	x8, [x29, #-0x8]
    8d38: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    8d3c: b40002a1     	cbz	x1, 0x8d90 <.text+0xd90>
    8d40: aa0203f4     	mov	x20, x2
    8d44: aa0103f6     	mov	x22, x1
    8d48: aa0003f5     	mov	x21, x0
    8d4c: 910023e2     	add	x2, sp, #0x8
    8d50: 52800080     	mov	w0, #0x4                // =4
    8d54: 52820001     	mov	w1, #0x1000             // =4096
    8d58: 940010de     	bl	0xd0d0 <MinkDescriptor_getRootEnv@plt>
    8d5c: d503201f     	nop
    8d60: 10021498     	adr	x24, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    8d64: 34000260     	cbz	w0, 0x8db0 <.text+0xdb0>
    8d68: 2a0003e3     	mov	w3, w0
    8d6c: d503201f     	nop
    8d70: 70fd0061     	adr	x1, 0x2d7f
    8d74: f0ffffc2     	adrp	x2, 0x3000
    8d78: 91074042     	add	x2, x2, #0x1d0
    8d7c: 528000c0     	mov	w0, #0x6                // =6
    8d80: 940010d8     	bl	0xd0e0 <__android_log_print@plt>
    8d84: f94007f3     	ldr	x19, [sp, #0x8]
    8d88: 52800034     	mov	w20, #0x1               // =1
    8d8c: 14000022     	b	0x8e14 <.text+0xe14>
    8d90: d503201f     	nop
    8d94: 70fcff41     	adr	x1, 0x2d7f
    8d98: d0ffffc2     	adrp	x2, 0x2000
    8d9c: 9126a442     	add	x2, x2, #0x9a9
    8da0: 528000c0     	mov	w0, #0x6                // =6
    8da4: 940010cf     	bl	0xd0e0 <__android_log_print@plt>
    8da8: 12800b74     	mov	w20, #-0x5c             // =-92
    8dac: 14000024     	b	0x8e3c <.text+0xe3c>
    8db0: a94083f3     	ldp	x19, x0, [sp, #0x8]
    8db4: a902ffff     	stp	xzr, xzr, [sp, #0x28]
    8db8: a901d3f6     	stp	x22, x20, [sp, #0x18]
    8dbc: cb180268     	sub	x8, x19, x24
    8dc0: 93c80908     	ror	x8, x8, #0x2
    8dc4: f100111f     	cmp	x8, #0x4
    8dc8: 54000662     	b.hs	0x8e94 <.text+0xe94>
    8dcc: 910063e2     	add	x2, sp, #0x18
    8dd0: 528000a1     	mov	w1, #0x5                // =5
    8dd4: 52822003     	mov	w3, #0x1100             // =4352
    8dd8: d63f0260     	blr	x19
    8ddc: 3cc283e0     	ldur	q0, [sp, #0x28]
    8de0: 2a0003f4     	mov	w20, w0
    8de4: 7100081f     	cmp	w0, #0x2
    8de8: 3d8002a0     	str	q0, [x21]
    8dec: 54000060     	b.eq	0x8df8 <.text+0xdf8>
    8df0: 3101729f     	cmn	w20, #0x5c
    8df4: 54000101     	b.ne	0x8e14 <.text+0xe14>
    8df8: d503201f     	nop
    8dfc: 70fcfc01     	adr	x1, 0x2d7f
    8e00: d0ffffc2     	adrp	x2, 0x2000
    8e04: 912ff842     	add	x2, x2, #0xbfe
    8e08: 52800060     	mov	w0, #0x3                // =3
    8e0c: 2a1403e3     	mov	w3, w20
    8e10: 940010b4     	bl	0xd0e0 <__android_log_print@plt>
    8e14: b4000153     	cbz	x19, 0x8e3c <.text+0xe3c>
    8e18: cb180268     	sub	x8, x19, x24
    8e1c: f9400be0     	ldr	x0, [sp, #0x10]
    8e20: 93c80908     	ror	x8, x8, #0x2
    8e24: f100111f     	cmp	x8, #0x4
    8e28: 54000222     	b.hs	0x8e6c <.text+0xe6c>
    8e2c: 529fffe1     	mov	w1, #0xffff             // =65535
    8e30: aa1f03e2     	mov	x2, xzr
    8e34: 2a1f03e3     	mov	w3, wzr
    8e38: d63f0260     	blr	x19
    8e3c: f94016e8     	ldr	x8, [x23, #0x28]
    8e40: f85f83a9     	ldur	x9, [x29, #-0x8]
    8e44: eb09011f     	cmp	x8, x9
    8e48: 54000101     	b.ne	0x8e68 <.text+0xe68>
    8e4c: 2a1403e0     	mov	w0, w20
    8e50: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    8e54: a94657f6     	ldp	x22, x21, [sp, #0x60]
    8e58: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    8e5c: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    8e60: 910203ff     	add	sp, sp, #0x80
    8e64: d65f03c0     	ret
    8e68: 940011ee     	bl	0xd620 <__stack_chk_fail@plt>
    8e6c: d2955a88     	mov	x8, #0xaad4             // =43732
    8e70: aa0003f5     	mov	x21, x0
    8e74: aa1303e1     	mov	x1, x19
    8e78: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    8e7c: f2c518a8     	movk	x8, #0x28c5, lsl #32
    8e80: f2e4cac8     	movk	x8, #0x2656, lsl #48
    8e84: aa0803e0     	mov	x0, x8
    8e88: 940010be     	bl	0xd180 <__cfi_slowpath@plt>
    8e8c: aa1503e0     	mov	x0, x21
    8e90: 17ffffe7     	b	0x8e2c <.text+0xe2c>
    8e94: d2955a88     	mov	x8, #0xaad4             // =43732
    8e98: aa0003f4     	mov	x20, x0
    8e9c: aa1303e1     	mov	x1, x19
    8ea0: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    8ea4: f2c518a8     	movk	x8, #0x28c5, lsl #32
    8ea8: f2e4cac8     	movk	x8, #0x2656, lsl #48
    8eac: aa0803e0     	mov	x0, x8
    8eb0: 940010b4     	bl	0xd180 <__cfi_slowpath@plt>
    8eb4: aa1403e0     	mov	x0, x20
    8eb8: 17ffffc5     	b	0x8dcc <.text+0xdcc>
    8ebc: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    8ec0: f9000bf5     	str	x21, [sp, #0x10]
    8ec4: a9024ff4     	stp	x20, x19, [sp, #0x20]
    8ec8: 910003fd     	mov	x29, sp
    8ecc: 2a0003f4     	mov	w20, w0
    8ed0: 37f801e0     	tbnz	w0, #0x1f, 0x8f0c <.text+0xf0c>
    8ed4: aa0103f3     	mov	x19, x1
    8ed8: b40001a1     	cbz	x1, 0x8f0c <.text+0xf0c>
    8edc: 52800020     	mov	w0, #0x1                // =1
    8ee0: 52800401     	mov	w1, #0x20               // =32
    8ee4: 52800035     	mov	w21, #0x1               // =1
    8ee8: 94001086     	bl	0xd100 <calloc@plt>
    8eec: b4000220     	cbz	x0, 0x8f30 <.text+0xf30>
    8ef0: aa0003e8     	mov	x8, x0
    8ef4: 2a1f03e0     	mov	w0, wzr
    8ef8: 90000029     	adrp	x9, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    8efc: 913fe129     	add	x9, x9, #0xff8
    8f00: b9001115     	str	w21, [x8, #0x10]
    8f04: b9001914     	str	w20, [x8, #0x18]
    8f08: 14000012     	b	0x8f50 <.text+0xf50>
    8f0c: d503201f     	nop
    8f10: 70fcf361     	adr	x1, 0x2d7f
    8f14: f0ffffc2     	adrp	x2, 0x3000
    8f18: 9107bc42     	add	x2, x2, #0x1ef
    8f1c: 528000c0     	mov	w0, #0x6                // =6
    8f20: 2a1403e3     	mov	w3, w20
    8f24: 9400106f     	bl	0xd0e0 <__android_log_print@plt>
    8f28: 52800020     	mov	w0, #0x1                // =1
    8f2c: 1400000a     	b	0x8f54 <.text+0xf54>
    8f30: f0ffffc2     	adrp	x2, 0x3000
    8f34: 91015c42     	add	x2, x2, #0x57
    8f38: 528000c0     	mov	w0, #0x6                // =6
    8f3c: aa1f03e1     	mov	x1, xzr
    8f40: 94001068     	bl	0xd0e0 <__android_log_print@plt>
    8f44: aa1f03e9     	mov	x9, xzr
    8f48: aa1f03e8     	mov	x8, xzr
    8f4c: 12800c00     	mov	w0, #-0x61              // =-97
    8f50: a9002269     	stp	x9, x8, [x19]
    8f54: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    8f58: f9400bf5     	ldr	x21, [sp, #0x10]
    8f5c: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    8f60: d65f03c0     	ret
		...

0000000000009000 <__cfi_check>:
    9000: d29b1de8     	mov	x8, #0xd8ef             // =55535
    9004: f2a7d208     	movk	x8, #0x3e90, lsl #16
    9008: f2c71ea8     	movk	x8, #0x38f5, lsl #32
    900c: f2fffc88     	movk	x8, #0xffe4, lsl #48
    9010: eb08001f     	cmp	x0, x8
    9014: 540003cd     	b.le	0x908c <__cfi_check+0x8c>
    9018: d284b828     	mov	x8, #0x25c1             // =9665
    901c: f2b268a8     	movk	x8, #0x9345, lsl #16
    9020: f2c94428     	movk	x8, #0x4a21, lsl #32
    9024: f2eb93e8     	movk	x8, #0x5c9f, lsl #48
    9028: eb08001f     	cmp	x0, x8
    902c: 5400072c     	b.gt	0x9110 <__cfi_check+0x110>
    9030: d2955a68     	mov	x8, #0xaad3             // =43731
    9034: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    9038: f2c518a8     	movk	x8, #0x28c5, lsl #32
    903c: f2e4cac8     	movk	x8, #0x2656, lsl #48
    9040: eb08001f     	cmp	x0, x8
    9044: 5400102d     	b.le	0x9248 <__cfi_check+0x248>
    9048: d2955a88     	mov	x8, #0xaad4             // =43732
    904c: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    9050: f2c518a8     	movk	x8, #0x28c5, lsl #32
    9054: f2e4cac8     	movk	x8, #0x2656, lsl #48
    9058: eb08001f     	cmp	x0, x8
    905c: 540015a0     	b.eq	0x9310 <__cfi_check+0x310>
    9060: d299b928     	mov	x8, #0xcdc9             // =52681
    9064: f2b1ba08     	movk	x8, #0x8dd0, lsl #16
    9068: f2dbac88     	movk	x8, #0xdd64, lsl #32
    906c: f2e65648     	movk	x8, #0x32b2, lsl #48
    9070: eb08001f     	cmp	x0, x8
    9074: 54001420     	b.eq	0x92f8 <__cfi_check+0x2f8>
    9078: d2863608     	mov	x8, #0x31b0             // =12720
    907c: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    9080: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    9084: f2ea8028     	movk	x8, #0x5401, lsl #48
    9088: 1400006b     	b	0x9234 <__cfi_check+0x234>
    908c: d2872d28     	mov	x8, #0x3969             // =14697
    9090: f2ac4388     	movk	x8, #0x621c, lsl #16
    9094: f2cf8768     	movk	x8, #0x7c3b, lsl #32
    9098: f2f75808     	movk	x8, #0xbac0, lsl #48
    909c: eb08001f     	cmp	x0, x8
    90a0: 540006ed     	b.le	0x917c <__cfi_check+0x17c>
    90a4: d280d108     	mov	x8, #0x688              // =1672
    90a8: f2b7d6e8     	movk	x8, #0xbeb7, lsl #16
    90ac: f2cd3908     	movk	x8, #0x69c8, lsl #32
    90b0: f2fce188     	movk	x8, #0xe70c, lsl #48
    90b4: eb08001f     	cmp	x0, x8
    90b8: 54000aad     	b.le	0x920c <__cfi_check+0x20c>
    90bc: d280d128     	mov	x8, #0x689              // =1673
    90c0: f2b7d6e8     	movk	x8, #0xbeb7, lsl #16
    90c4: f2cd3908     	movk	x8, #0x69c8, lsl #32
    90c8: f2fce188     	movk	x8, #0xe70c, lsl #48
    90cc: eb08001f     	cmp	x0, x8
    90d0: 54001020     	b.eq	0x92d4 <__cfi_check+0x2d4>
    90d4: d29a0908     	mov	x8, #0xd048             // =53320
    90d8: f2b11d68     	movk	x8, #0x88eb, lsl #16
    90dc: f2d743c8     	movk	x8, #0xba1e, lsl #32
    90e0: f2ff4288     	movk	x8, #0xfa14, lsl #48
    90e4: eb08001f     	cmp	x0, x8
    90e8: 54000aa0     	b.eq	0x923c <__cfi_check+0x23c>
    90ec: d2915708     	mov	x8, #0x8ab8             // =35512
    90f0: f2b257c8     	movk	x8, #0x92be, lsl #16
    90f4: f2d49aa8     	movk	x8, #0xa4d5, lsl #32
    90f8: f2ffbae8     	movk	x8, #0xfdd7, lsl #48
    90fc: eb08001f     	cmp	x0, x8
    9100: 54000e61     	b.ne	0x92cc <__cfi_check+0x2cc>
    9104: d503201f     	nop
    9108: 1001f448     	adr	x8, 0xcf90 <_Z8CIO_openPKvmP6Object>
    910c: 14000090     	b	0x934c <__cfi_check+0x34c>
    9110: d2903608     	mov	x8, #0x81b0             // =33200
    9114: f2abf748     	movk	x8, #0x5fba, lsl #16
    9118: f2dd0568     	movk	x8, #0xe82b, lsl #32
    911c: f2ee0668     	movk	x8, #0x7033, lsl #48
    9120: eb08001f     	cmp	x0, x8
    9124: 54000b0d     	b.le	0x9284 <__cfi_check+0x284>
    9128: d2903628     	mov	x8, #0x81b1             // =33201
    912c: f2abf748     	movk	x8, #0x5fba, lsl #16
    9130: f2dd0568     	movk	x8, #0xe82b, lsl #32
    9134: f2ee0668     	movk	x8, #0x7033, lsl #48
    9138: eb08001f     	cmp	x0, x8
    913c: 54000f80     	b.eq	0x932c <__cfi_check+0x32c>
    9140: d288afa8     	mov	x8, #0x457d             // =17789
    9144: f2bf7148     	movk	x8, #0xfb8a, lsl #16
    9148: f2ceb388     	movk	x8, #0x759c, lsl #32
    914c: f2ee4d88     	movk	x8, #0x726c, lsl #48
    9150: eb08001f     	cmp	x0, x8
    9154: 54000d80     	b.eq	0x9304 <__cfi_check+0x304>
    9158: d2944a68     	mov	x8, #0xa253             // =41555
    915c: f2ad5928     	movk	x8, #0x6ac9, lsl #16
    9160: f2c967a8     	movk	x8, #0x4b3d, lsl #32
    9164: f2eeeb48     	movk	x8, #0x775a, lsl #48
    9168: eb08001f     	cmp	x0, x8
    916c: 54000b01     	b.ne	0x92cc <__cfi_check+0x2cc>
    9170: d503201f     	nop
    9174: 1001efe8     	adr	x8, 0xcf70 <TZCom_getRootEnvObjectWithCB>
    9178: 14000051     	b	0x92bc <__cfi_check+0x2bc>
    917c: d29ea7e8     	mov	x8, #0xf53f             // =62783
    9180: f2ad07e8     	movk	x8, #0x683f, lsl #16
    9184: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    9188: f2f19668     	movk	x8, #0x8cb3, lsl #48
    918c: eb08001f     	cmp	x0, x8
    9190: 5400020c     	b.gt	0x91d0 <__cfi_check+0x1d0>
    9194: d28c83e8     	mov	x8, #0x641f             // =25631
    9198: f2ad2d88     	movk	x8, #0x696c, lsl #16
    919c: f2cad3a8     	movk	x8, #0x569d, lsl #32
    91a0: f2f03ae8     	movk	x8, #0x81d7, lsl #48
    91a4: eb08001f     	cmp	x0, x8
    91a8: 540009c0     	b.eq	0x92e0 <__cfi_check+0x2e0>
    91ac: d28d60a8     	mov	x8, #0x6b05             // =27397
    91b0: f2a42c48     	movk	x8, #0x2162, lsl #16
    91b4: f2c23d68     	movk	x8, #0x11eb, lsl #32
    91b8: f2f0d728     	movk	x8, #0x86b9, lsl #48
    91bc: eb08001f     	cmp	x0, x8
    91c0: 54000861     	b.ne	0x92cc <__cfi_check+0x2cc>
    91c4: d503201f     	nop
    91c8: 1001ecc8     	adr	x8, 0xcf60 <_Z27minkcbserver_signal_handleri>
    91cc: 14000060     	b	0x934c <__cfi_check+0x34c>
    91d0: d29ea808     	mov	x8, #0xf540             // =62784
    91d4: f2ad07e8     	movk	x8, #0x683f, lsl #16
    91d8: f2cc55c8     	movk	x8, #0x62ae, lsl #32
    91dc: f2f19668     	movk	x8, #0x8cb3, lsl #48
    91e0: eb08001f     	cmp	x0, x8
    91e4: 54000840     	b.eq	0x92ec <__cfi_check+0x2ec>
    91e8: d299cf28     	mov	x8, #0xce79             // =52857
    91ec: f2a1f408     	movk	x8, #0xfa0, lsl #16
    91f0: f2d9bf28     	movk	x8, #0xcdf9, lsl #32
    91f4: f2f27ca8     	movk	x8, #0x93e5, lsl #48
    91f8: eb08001f     	cmp	x0, x8
    91fc: 54000681     	b.ne	0x92cc <__cfi_check+0x2cc>
    9200: d503201f     	nop
    9204: 1001e968     	adr	x8, 0xcf30 <TZCom_getClientEnvObjectWithCreds>
    9208: 14000051     	b	0x934c <__cfi_check+0x34c>
    920c: d2872d48     	mov	x8, #0x396a             // =14698
    9210: f2ac4388     	movk	x8, #0x621c, lsl #16
    9214: f2cf8768     	movk	x8, #0x7c3b, lsl #32
    9218: f2f75808     	movk	x8, #0xbac0, lsl #48
    921c: eb08001f     	cmp	x0, x8
    9220: 540005a0     	b.eq	0x92d4 <__cfi_check+0x2d4>
    9224: d29fe028     	mov	x8, #0xff01             // =65281
    9228: f2a2cb28     	movk	x8, #0x1659, lsl #16
    922c: f2d31168     	movk	x8, #0x988b, lsl #32
    9230: f2fa0ec8     	movk	x8, #0xd076, lsl #48
    9234: eb08001f     	cmp	x0, x8
    9238: 540004a1     	b.ne	0x92cc <__cfi_check+0x2cc>
    923c: f0000028     	adrp	x8, 0x10000
    9240: 91038108     	add	x8, x8, #0xe0
    9244: 14000042     	b	0x934c <__cfi_check+0x34c>
    9248: d29b1e08     	mov	x8, #0xd8f0             // =55536
    924c: f2a7d208     	movk	x8, #0x3e90, lsl #16
    9250: f2c71ea8     	movk	x8, #0x38f5, lsl #32
    9254: f2fffc88     	movk	x8, #0xffe4, lsl #48
    9258: eb08001f     	cmp	x0, x8
    925c: 540006e0     	b.eq	0x9338 <__cfi_check+0x338>
    9260: d288cd08     	mov	x8, #0x4668             // =18024
    9264: f2a55a68     	movk	x8, #0x2ad3, lsl #16
    9268: f2d61de8     	movk	x8, #0xb0ef, lsl #32
    926c: f2e13428     	movk	x8, #0x9a1, lsl #48
    9270: eb08001f     	cmp	x0, x8
    9274: 540002c1     	b.ne	0x92cc <__cfi_check+0x2cc>
    9278: d503201f     	nop
    927c: 1001e928     	adr	x8, 0xcfa0 <FdWrapper_delete>
    9280: 14000033     	b	0x934c <__cfi_check+0x34c>
    9284: d284b848     	mov	x8, #0x25c2             // =9666
    9288: f2b268a8     	movk	x8, #0x9345, lsl #16
    928c: f2c94428     	movk	x8, #0x4a21, lsl #32
    9290: f2eb93e8     	movk	x8, #0x5c9f, lsl #48
    9294: eb08001f     	cmp	x0, x8
    9298: 54000560     	b.eq	0x9344 <__cfi_check+0x344>
    929c: d2889b68     	mov	x8, #0x44db             // =17627
    92a0: f2a65188     	movk	x8, #0x328c, lsl #16
    92a4: f2cc62e8     	movk	x8, #0x6317, lsl #32
    92a8: f2eddb28     	movk	x8, #0x6ed9, lsl #48
    92ac: eb08001f     	cmp	x0, x8
    92b0: 540000e1     	b.ne	0x92cc <__cfi_check+0x2cc>
    92b4: d503201f     	nop
    92b8: 1001e348     	adr	x8, 0xcf20 <TZCom_getRootEnvObject>
    92bc: cb080028     	sub	x8, x1, x8
    92c0: 93c80908     	ror	x8, x8, #0x2
    92c4: f100091f     	cmp	x8, #0x2
    92c8: 54000463     	b.lo	0x9354 <__cfi_check+0x354>
    92cc: aa0203e0     	mov	x0, x2
    92d0: 17fffd95     	b	0x8924 <.text+0x924>
    92d4: f0000028     	adrp	x8, 0x10000
    92d8: 9102e108     	add	x8, x8, #0xb8
    92dc: 1400001c     	b	0x934c <__cfi_check+0x34c>
    92e0: d503201f     	nop
    92e4: 1001e4e8     	adr	x8, 0xcf80 <MinkDescriptor_shutdownCBService>
    92e8: 14000019     	b	0x934c <__cfi_check+0x34c>
    92ec: d503201f     	nop
    92f0: 1001e308     	adr	x8, 0xcf50 <_ZN13MinkCBContext6workerEPv>
    92f4: 14000016     	b	0x934c <__cfi_check+0x34c>
    92f8: d503201f     	nop
    92fc: 1001e6a8     	adr	x8, 0xcfd0 <FdWrapper_new>
    9300: 14000013     	b	0x934c <__cfi_check+0x34c>
    9304: d503201f     	nop
    9308: 1001e5c8     	adr	x8, 0xcfc0 <FdWrapperFromObject>
    930c: 14000010     	b	0x934c <__cfi_check+0x34c>
    9310: d503201f     	nop
    9314: 1001e6e8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    9318: cb080028     	sub	x8, x1, x8
    931c: 93c80908     	ror	x8, x8, #0x2
    9320: f100111f     	cmp	x8, #0x4
    9324: 54000183     	b.lo	0x9354 <__cfi_check+0x354>
    9328: 17ffffe9     	b	0x92cc <__cfi_check+0x2cc>
    932c: d503201f     	nop
    9330: 1001e588     	adr	x8, 0xcfe0 <_Z23TimedRetryForwarder_newmm6ObjectPS_>
    9334: 14000006     	b	0x934c <__cfi_check+0x34c>
    9338: d503201f     	nop
    933c: 1001e3a8     	adr	x8, 0xcfb0 <FdWrapper_release>
    9340: 14000003     	b	0x934c <__cfi_check+0x34c>
    9344: d503201f     	nop
    9348: 1001dfc8     	adr	x8, 0xcf40 <TZCom_getFdObject>
    934c: eb08003f     	cmp	x1, x8
    9350: 54fffbe1     	b.ne	0x92cc <__cfi_check+0x2cc>
    9354: d65f03c0     	ret
    9358: f0000021     	adrp	x1, 0x10000
    935c: f0000020     	adrp	x0, 0x10000
    9360: d503201f     	nop
    9364: 100364e2     	adr	x2, 0x10000
    9368: f941b021     	ldr	x1, [x1, #0x360]
    936c: f941c000     	ldr	x0, [x0, #0x380]
    9370: f0000028     	adrp	x8, 0x10000
    9374: 9102e108     	add	x8, x8, #0xb8
    9378: f9000028     	str	x8, [x1]
    937c: 14000f51     	b	0xd0c0 <__cxa_atexit@plt>
    9380: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9384: f9000bf3     	str	x19, [sp, #0x10]
    9388: 910003fd     	mov	x29, sp
    938c: aa0003f3     	mov	x19, x0
    9390: 94000fc0     	bl	0xd290 <_ZNSt9exceptionD2Ev@plt>
    9394: aa1303e0     	mov	x0, x19
    9398: f9400bf3     	ldr	x19, [sp, #0x10]
    939c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    93a0: 14001054     	b	0xd4f0 <_ZdlPv@plt>
    93a4: d0ffffc0     	adrp	x0, 0x3000
    93a8: 91044000     	add	x0, x0, #0x110
    93ac: d65f03c0     	ret

00000000000093b0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi>:
    93b0: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    93b4: f9000bfb     	str	x27, [sp, #0x10]
    93b8: a90267fa     	stp	x26, x25, [sp, #0x20]
    93bc: a9035ff8     	stp	x24, x23, [sp, #0x30]
    93c0: a90457f6     	stp	x22, x21, [sp, #0x40]
    93c4: a9054ff4     	stp	x20, x19, [sp, #0x50]
    93c8: 910003fd     	mov	x29, sp
    93cc: b40002e3     	cbz	x3, 0x9428 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x78>
    93d0: aa0003f3     	mov	x19, x0
    93d4: 9101a000     	add	x0, x0, #0x68
    93d8: aa0303f6     	mov	x22, x3
    93dc: aa0203f4     	mov	x20, x2
    93e0: aa0103f5     	mov	x21, x1
    93e4: 94000f9b     	bl	0xd250 <pthread_mutex_lock@plt>
    93e8: a9426677     	ldp	x23, x25, [x19, #0x20]
    93ec: eb170328     	subs	x8, x25, x23
    93f0: 540002c0     	b.eq	0x9448 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x98>
    93f4: 9344fd08     	asr	x8, x8, #4
    93f8: aa1f03fa     	mov	x26, xzr
    93fc: aa1f03f8     	mov	x24, xzr
    9400: f100051f     	cmp	x8, #0x1
    9404: 9a9f8508     	csinc	x8, x8, xzr, hi
    9408: f87a6ae9     	ldr	x9, [x23, x26]
    940c: b4000229     	cbz	x9, 0x9450 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xa0>
    9410: 91000718     	add	x24, x24, #0x1
    9414: 9100435a     	add	x26, x26, #0x10
    9418: eb18011f     	cmp	x8, x24
    941c: 54ffff61     	b.ne	0x9408 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x58>
    9420: aa0803f8     	mov	x24, x8
    9424: 1400002a     	b	0x94cc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x11c>
    9428: b0ffffc1     	adrp	x1, 0x2000
    942c: 91351c21     	add	x1, x1, #0xd47
    9430: b0ffffc2     	adrp	x2, 0x2000
    9434: 913d1442     	add	x2, x2, #0xf45
    9438: 528000c0     	mov	w0, #0x6                // =6
    943c: 94000f29     	bl	0xd0e0 <__android_log_print@plt>
    9440: 12800b60     	mov	w0, #-0x5c              // =-92
    9444: 14000079     	b	0x9628 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x278>
    9448: aa1f03f8     	mov	x24, xzr
    944c: 14000020     	b	0x94cc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x11c>
    9450: 12800028     	mov	w8, #-0x2               // =-2
    9454: d503201f     	nop
    9458: 1001dcdb     	adr	x27, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    945c: 4b180108     	sub	w8, w8, w24
    9460: b90002c8     	str	w8, [x22]
    9464: f9401279     	ldr	x25, [x19, #0x20]
    9468: f87a6b37     	ldr	x23, [x25, x26]
    946c: b4000177     	cbz	x23, 0x9498 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xe8>
    9470: cb1b02e8     	sub	x8, x23, x27
    9474: 8b1a0329     	add	x9, x25, x26
    9478: 93c80908     	ror	x8, x8, #0x2
    947c: f9400520     	ldr	x0, [x9, #0x8]
    9480: f100111f     	cmp	x8, #0x4
    9484: 54001082     	b.hs	0x9694 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2e4>
    9488: 529fffe1     	mov	w1, #0xffff             // =65535
    948c: aa1f03e2     	mov	x2, xzr
    9490: 2a1f03e3     	mov	w3, wzr
    9494: d63f02e0     	blr	x23
    9498: b4000155     	cbz	x21, 0x94c0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x110>
    949c: cb1b02a8     	sub	x8, x21, x27
    94a0: 93c80908     	ror	x8, x8, #0x2
    94a4: f100111f     	cmp	x8, #0x4
    94a8: 540010a2     	b.hs	0x96bc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x30c>
    94ac: aa1403e0     	mov	x0, x20
    94b0: 529fffc1     	mov	w1, #0xfffe             // =65534
    94b4: aa1f03e2     	mov	x2, xzr
    94b8: 2a1f03e3     	mov	w3, wzr
    94bc: d63f02a0     	blr	x21
    94c0: 8b1a0328     	add	x8, x25, x26
    94c4: a9005115     	stp	x21, x20, [x8]
    94c8: a9426677     	ldp	x23, x25, [x19, #0x20]
    94cc: cb170328     	sub	x8, x25, x23
    94d0: eb88131f     	cmp	x24, x8, asr #4
    94d4: 540009c1     	b.ne	0x960c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x25c>
    94d8: f9401a7a     	ldr	x26, [x19, #0x30]
    94dc: eb1a033f     	cmp	x25, x26
    94e0: 54000082     	b.hs	0x94f0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x140>
    94e4: a9007f3f     	stp	xzr, xzr, [x25]
    94e8: 9100433b     	add	x27, x25, #0x10
    94ec: 14000027     	b	0x9588 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1d8>
    94f0: b1000708     	adds	x8, x24, #0x1
    94f4: 54000a82     	b.hs	0x9644 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x294>
    94f8: d37cfd09     	lsr	x9, x8, #60
    94fc: b5000ca9     	cbnz	x9, 0x9690 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2e0>
    9500: cb170349     	sub	x9, x26, x23
    9504: b27cebeb     	mov	x11, #0x7ffffffffffffff0 // =9223372036854775792
    9508: d343fd2a     	lsr	x10, x9, #3
    950c: eb08015f     	cmp	x10, x8
    9510: 9a888148     	csel	x8, x10, x8, hi
    9514: eb0b013f     	cmp	x9, x11
    9518: 92fe0009     	mov	x9, #0xfffffffffffffff  // =1152921504606846975
    951c: 9a89311b     	csel	x27, x8, x9, lo
    9520: b400009b     	cbz	x27, 0x9530 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x180>
    9524: d37cef60     	lsl	x0, x27, #4
    9528: 94000fee     	bl	0xd4e0 <_Znwm@plt>
    952c: 14000002     	b	0x9534 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x184>
    9530: aa1f03e0     	mov	x0, xzr
    9534: 8b181009     	add	x9, x0, x24, lsl #4
    9538: 8b1b1008     	add	x8, x0, x27, lsl #4
    953c: eb17033f     	cmp	x25, x23
    9540: 9100413b     	add	x27, x9, #0x10
    9544: a9007d3f     	stp	xzr, xzr, [x9]
    9548: 54000120     	b.eq	0x956c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1bc>
    954c: 3cdf0320     	ldur	q0, [x25, #-0x10]
    9550: d1004339     	sub	x25, x25, #0x10
    9554: eb17033f     	cmp	x25, x23
    9558: 3c9f0120     	stur	q0, [x9, #-0x10]
    955c: d1004129     	sub	x9, x9, #0x10
    9560: 54ffff61     	b.ne	0x954c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x19c>
    9564: f9401277     	ldr	x23, [x19, #0x20]
    9568: f9401a7a     	ldr	x26, [x19, #0x30]
    956c: a9026e69     	stp	x9, x27, [x19, #0x20]
    9570: f9001a68     	str	x8, [x19, #0x30]
    9574: b40000b7     	cbz	x23, 0x9588 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x1d8>
    9578: eb17035f     	cmp	x26, x23
    957c: 54000ae4     	b.mi	0x96d8 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x328>
    9580: aa1703e0     	mov	x0, x23
    9584: 94000fdb     	bl	0xd4f0 <_ZdlPv@plt>
    9588: 92800028     	mov	x8, #-0x2               // =-2
    958c: f900167b     	str	x27, [x19, #0x28]
    9590: eb180108     	subs	x8, x8, x24
    9594: 540005a3     	b.lo	0x9648 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x298>
    9598: b90002c8     	str	w8, [x22]
    959c: f9401268     	ldr	x8, [x19, #0x20]
    95a0: 8b181117     	add	x23, x8, x24, lsl #4
    95a4: f94002f6     	ldr	x22, [x23]
    95a8: b4000196     	cbz	x22, 0x95d8 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x228>
    95ac: d503201f     	nop
    95b0: 1001d208     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    95b4: f94006e0     	ldr	x0, [x23, #0x8]
    95b8: cb0802c8     	sub	x8, x22, x8
    95bc: 93c80908     	ror	x8, x8, #0x2
    95c0: f100111f     	cmp	x8, #0x4
    95c4: 54000442     	b.hs	0x964c <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x29c>
    95c8: 529fffe1     	mov	w1, #0xffff             // =65535
    95cc: aa1f03e2     	mov	x2, xzr
    95d0: 2a1f03e3     	mov	w3, wzr
    95d4: d63f02c0     	blr	x22
    95d8: b4000195     	cbz	x21, 0x9608 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x258>
    95dc: d503201f     	nop
    95e0: 1001d088     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    95e4: cb0802a8     	sub	x8, x21, x8
    95e8: 93c80908     	ror	x8, x8, #0x2
    95ec: f100111f     	cmp	x8, #0x4
    95f0: 54000422     	b.hs	0x9674 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x2c4>
    95f4: aa1403e0     	mov	x0, x20
    95f8: 529fffc1     	mov	w1, #0xfffe             // =65534
    95fc: aa1f03e2     	mov	x2, xzr
    9600: 2a1f03e3     	mov	w3, wzr
    9604: d63f02a0     	blr	x21
    9608: a90052f5     	stp	x21, x20, [x23]
    960c: b9404a68     	ldr	w8, [x19, #0x48]
    9610: 31000508     	adds	w8, w8, #0x1
    9614: 54000186     	b.vs	0x9644 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x294>
    9618: 9101a260     	add	x0, x19, #0x68
    961c: b9004a68     	str	w8, [x19, #0x48]
    9620: 94000f10     	bl	0xd260 <pthread_mutex_unlock@plt>
    9624: 2a1f03e0     	mov	w0, wzr
    9628: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    962c: f9400bfb     	ldr	x27, [sp, #0x10]
    9630: a94457f6     	ldp	x22, x21, [sp, #0x40]
    9634: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    9638: a94267fa     	ldp	x26, x25, [sp, #0x20]
    963c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    9640: d65f03c0     	ret
    9644: 97fffaba     	bl	0x812c <.text+0x12c>
    9648: 97fffad3     	bl	0x8194 <.text+0x194>
    964c: d2955a88     	mov	x8, #0xaad4             // =43732
    9650: aa0003f8     	mov	x24, x0
    9654: aa1603e1     	mov	x1, x22
    9658: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    965c: f2c518a8     	movk	x8, #0x28c5, lsl #32
    9660: f2e4cac8     	movk	x8, #0x2656, lsl #48
    9664: aa0803e0     	mov	x0, x8
    9668: 94000ec6     	bl	0xd180 <__cfi_slowpath@plt>
    966c: aa1803e0     	mov	x0, x24
    9670: 17ffffd6     	b	0x95c8 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x218>
    9674: d2955a80     	mov	x0, #0xaad4             // =43732
    9678: aa1503e1     	mov	x1, x21
    967c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    9680: f2c518a0     	movk	x0, #0x28c5, lsl #32
    9684: f2e4cac0     	movk	x0, #0x2656, lsl #48
    9688: 94000ebe     	bl	0xd180 <__cfi_slowpath@plt>
    968c: 17ffffda     	b	0x95f4 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x244>
    9690: 94000013     	bl	0x96dc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x32c>
    9694: d2955a88     	mov	x8, #0xaad4             // =43732
    9698: f9000fa0     	str	x0, [x29, #0x18]
    969c: aa1703e1     	mov	x1, x23
    96a0: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    96a4: f2c518a8     	movk	x8, #0x28c5, lsl #32
    96a8: f2e4cac8     	movk	x8, #0x2656, lsl #48
    96ac: aa0803e0     	mov	x0, x8
    96b0: 94000eb4     	bl	0xd180 <__cfi_slowpath@plt>
    96b4: f9400fa0     	ldr	x0, [x29, #0x18]
    96b8: 17ffff74     	b	0x9488 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xd8>
    96bc: d2955a80     	mov	x0, #0xaad4             // =43732
    96c0: aa1503e1     	mov	x1, x21
    96c4: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    96c8: f2c518a0     	movk	x0, #0x28c5, lsl #32
    96cc: f2e4cac0     	movk	x0, #0x2656, lsl #48
    96d0: 94000eac     	bl	0xd180 <__cfi_slowpath@plt>
    96d4: 17ffff76     	b	0x94ac <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0xfc>
    96d8: 97fffac9     	bl	0x81fc <.text+0x1fc>
    96dc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    96e0: 910003fd     	mov	x29, sp
    96e4: b0ffffc0     	adrp	x0, 0x2000
    96e8: 913e7400     	add	x0, x0, #0xf9d
    96ec: 94000001     	bl	0x96f0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x340>
    96f0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    96f4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    96f8: 910003fd     	mov	x29, sp
    96fc: aa0003f4     	mov	x20, x0
    9700: 52800200     	mov	w0, #0x10               // =16
    9704: 94000f4b     	bl	0xd430 <__cxa_allocate_exception@plt>
    9708: aa0003f3     	mov	x19, x0
    970c: aa1403e1     	mov	x1, x20
    9710: 9400000c     	bl	0x9740 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x390>
    9714: f0000021     	adrp	x1, 0x10000
    9718: f0000022     	adrp	x2, 0x10000
    971c: aa1303e0     	mov	x0, x19
    9720: f941b821     	ldr	x1, [x1, #0x370]
    9724: f941c442     	ldr	x2, [x2, #0x388]
    9728: 94000f46     	bl	0xd440 <__cxa_throw@plt>
    972c: aa0003f4     	mov	x20, x0
    9730: aa1303e0     	mov	x0, x19
    9734: 94000f63     	bl	0xd4c0 <__cxa_free_exception@plt>
    9738: aa1403e0     	mov	x0, x20
    973c: 94000fc1     	bl	0xd640 <_Unwind_Resume@plt>
    9740: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9744: f9000bf3     	str	x19, [sp, #0x10]
    9748: 910003fd     	mov	x29, sp
    974c: aa0003f3     	mov	x19, x0
    9750: 94000f60     	bl	0xd4d0 <_ZNSt11logic_errorC2EPKc@plt>
    9754: f0000028     	adrp	x8, 0x10000
    9758: f941cd08     	ldr	x8, [x8, #0x398]
    975c: 91004108     	add	x8, x8, #0x10
    9760: f9000268     	str	x8, [x19]
    9764: f9400bf3     	ldr	x19, [sp, #0x10]
    9768: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    976c: d65f03c0     	ret

0000000000009770 <_ZN13MinkCBContext15addMemObjToListE6Objecti>:
    9770: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9774: a90157f6     	stp	x22, x21, [sp, #0x10]
    9778: a9024ff4     	stp	x20, x19, [sp, #0x20]
    977c: 910003fd     	mov	x29, sp
    9780: aa0003f3     	mov	x19, x0
    9784: 9103c000     	add	x0, x0, #0xf0
    9788: 2a0303f4     	mov	w20, w3
    978c: aa0203f5     	mov	x21, x2
    9790: aa0103f6     	mov	x22, x1
    9794: 94000eaf     	bl	0xd250 <pthread_mutex_lock@plt>
    9798: f0000008     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    979c: 913fe108     	add	x8, x8, #0xff8
    97a0: eb0802df     	cmp	x22, x8
    97a4: 54000121     	b.ne	0x97c8 <_ZN13MinkCBContext15addMemObjToListE6Objecti+0x58>
    97a8: b4000115     	cbz	x21, 0x97c8 <_ZN13MinkCBContext15addMemObjToListE6Objecti+0x58>
    97ac: f9402269     	ldr	x9, [x19, #0x40]
    97b0: 9100e268     	add	x8, x19, #0x38
    97b4: 2a1f03f4     	mov	w20, wzr
    97b8: a90026a8     	stp	x8, x9, [x21]
    97bc: f9000135     	str	x21, [x9]
    97c0: f9002275     	str	x21, [x19, #0x40]
    97c4: 14000009     	b	0x97e8 <_ZN13MinkCBContext15addMemObjToListE6Objecti+0x78>
    97c8: b0ffffc1     	adrp	x1, 0x2000
    97cc: 91351c21     	add	x1, x1, #0xd47
    97d0: b0ffffc2     	adrp	x2, 0x2000
    97d4: 913d4842     	add	x2, x2, #0xf52
    97d8: 528000c0     	mov	w0, #0x6                // =6
    97dc: 2a1403e3     	mov	w3, w20
    97e0: 94000e40     	bl	0xd0e0 <__android_log_print@plt>
    97e4: 12800b74     	mov	w20, #-0x5c             // =-92
    97e8: 9103c260     	add	x0, x19, #0xf0
    97ec: 94000e9d     	bl	0xd260 <pthread_mutex_unlock@plt>
    97f0: 2a1403e0     	mov	w0, w20
    97f4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    97f8: a94157f6     	ldp	x22, x21, [sp, #0x10]
    97fc: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    9800: d65f03c0     	ret

0000000000009804 <_ZN13MinkCBContext16clearLocalMemObjEi>:
    9804: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    9808: f9000bf5     	str	x21, [sp, #0x10]
    980c: a9024ff4     	stp	x20, x19, [sp, #0x20]
    9810: 910003fd     	mov	x29, sp
    9814: aa0003f3     	mov	x19, x0
    9818: 9103c000     	add	x0, x0, #0xf0
    981c: 2a0103f5     	mov	w21, w1
    9820: 94000e8c     	bl	0xd250 <pthread_mutex_lock@plt>
    9824: 9100e268     	add	x8, x19, #0x38
    9828: aa0803f4     	mov	x20, x8
    982c: f9400294     	ldr	x20, [x20]
    9830: eb08029f     	cmp	x20, x8
    9834: 54000360     	b.eq	0x98a0 <_ZN13MinkCBContext16clearLocalMemObjEi+0x9c>
    9838: b9401a89     	ldr	w9, [x20, #0x18]
    983c: 6b15013f     	cmp	w9, w21
    9840: 54ffff61     	b.ne	0x982c <_ZN13MinkCBContext16clearLocalMemObjEi+0x28>
    9844: b0ffffc1     	adrp	x1, 0x2000
    9848: 91351c21     	add	x1, x1, #0xd47
    984c: d0ffffc2     	adrp	x2, 0x3000
    9850: 91058842     	add	x2, x2, #0x162
    9854: 528000c0     	mov	w0, #0x6                // =6
    9858: 94000e22     	bl	0xd0e0 <__android_log_print@plt>
    985c: 91004281     	add	x1, x20, #0x10
    9860: 12800000     	mov	w0, #-0x1               // =-1
    9864: 94000de7     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    9868: 7100041f     	cmp	w0, #0x1
    986c: 54000161     	b.ne	0x9898 <_ZN13MinkCBContext16clearLocalMemObjEi+0x94>
    9870: f9400288     	ldr	x8, [x20]
    9874: b40000a8     	cbz	x8, 0x9888 <_ZN13MinkCBContext16clearLocalMemObjEi+0x84>
    9878: f9400689     	ldr	x9, [x20, #0x8]
    987c: f9000128     	str	x8, [x9]
    9880: f9000509     	str	x9, [x8, #0x8]
    9884: a9007e9f     	stp	xzr, xzr, [x20]
    9888: b9401a80     	ldr	w0, [x20, #0x18]
    988c: 94000ea9     	bl	0xd330 <close@plt>
    9890: aa1403e0     	mov	x0, x20
    9894: 94000e17     	bl	0xd0f0 <free@plt>
    9898: 2a1f03f4     	mov	w20, wzr
    989c: 14000002     	b	0x98a4 <_ZN13MinkCBContext16clearLocalMemObjEi+0xa0>
    98a0: 52800034     	mov	w20, #0x1               // =1
    98a4: 9103c260     	add	x0, x19, #0xf0
    98a8: 94000e6e     	bl	0xd260 <pthread_mutex_unlock@plt>
    98ac: 2a1403e0     	mov	w0, w20
    98b0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    98b4: f9400bf5     	ldr	x21, [sp, #0x10]
    98b8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    98bc: d65f03c0     	ret

00000000000098c0 <_ZN13MinkCBContext13clearLocalObjEi>:
    98c0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    98c4: f9000bf5     	str	x21, [sp, #0x10]
    98c8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    98cc: 910003fd     	mov	x29, sp
    98d0: 92800028     	mov	x8, #-0x2               // =-2
    98d4: eb21c115     	subs	x21, x8, w1, sxtw
    98d8: 54000703     	b.lo	0x99b8 <_ZN13MinkCBContext13clearLocalObjEi+0xf8>
    98dc: 2a0103f4     	mov	w20, w1
    98e0: 3100043f     	cmn	w1, #0x1
    98e4: 5400014b     	b.lt	0x990c <_ZN13MinkCBContext13clearLocalObjEi+0x4c>
    98e8: b0ffffc1     	adrp	x1, 0x2000
    98ec: 91351c21     	add	x1, x1, #0xd47
    98f0: d0ffffc2     	adrp	x2, 0x3000
    98f4: 9101dc42     	add	x2, x2, #0x77
    98f8: 528000c0     	mov	w0, #0x6                // =6
    98fc: 2a1403e3     	mov	w3, w20
    9900: 94000df8     	bl	0xd0e0 <__android_log_print@plt>
    9904: 12800b74     	mov	w20, #-0x5c             // =-92
    9908: 14000027     	b	0x99a4 <_ZN13MinkCBContext13clearLocalObjEi+0xe4>
    990c: aa0003f3     	mov	x19, x0
    9910: 9101a000     	add	x0, x0, #0x68
    9914: 94000e4f     	bl	0xd250 <pthread_mutex_lock@plt>
    9918: a9422668     	ldp	x8, x9, [x19, #0x20]
    991c: cb080129     	sub	x9, x9, x8
    9920: eb8912bf     	cmp	x21, x9, asr #4
    9924: 540002c2     	b.hs	0x997c <_ZN13MinkCBContext13clearLocalObjEi+0xbc>
    9928: 8b151115     	add	x21, x8, x21, lsl #4
    992c: f94002b4     	ldr	x20, [x21]
    9930: b4000194     	cbz	x20, 0x9960 <_ZN13MinkCBContext13clearLocalObjEi+0xa0>
    9934: d503201f     	nop
    9938: 1001b5c8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    993c: f94006a0     	ldr	x0, [x21, #0x8]
    9940: cb080288     	sub	x8, x20, x8
    9944: 93c80908     	ror	x8, x8, #0x2
    9948: f100111f     	cmp	x8, #0x4
    994c: 54000382     	b.hs	0x99bc <_ZN13MinkCBContext13clearLocalObjEi+0xfc>
    9950: 529fffe1     	mov	w1, #0xffff             // =65535
    9954: aa1f03e2     	mov	x2, xzr
    9958: 2a1f03e3     	mov	w3, wzr
    995c: d63f0280     	blr	x20
    9960: a9007ebf     	stp	xzr, xzr, [x21]
    9964: b9404a68     	ldr	w8, [x19, #0x48]
    9968: 71000508     	subs	w8, w8, #0x1
    996c: 54000266     	b.vs	0x99b8 <_ZN13MinkCBContext13clearLocalObjEi+0xf8>
    9970: 2a1f03f4     	mov	w20, wzr
    9974: b9004a68     	str	w8, [x19, #0x48]
    9978: 14000009     	b	0x999c <_ZN13MinkCBContext13clearLocalObjEi+0xdc>
    997c: b0ffffc1     	adrp	x1, 0x2000
    9980: 91351c21     	add	x1, x1, #0xd47
    9984: b0ffffc2     	adrp	x2, 0x2000
    9988: 912a2442     	add	x2, x2, #0xa89
    998c: 528000c0     	mov	w0, #0x6                // =6
    9990: 2a1403e3     	mov	w3, w20
    9994: 94000dd3     	bl	0xd0e0 <__android_log_print@plt>
    9998: 12800b74     	mov	w20, #-0x5c             // =-92
    999c: 9101a260     	add	x0, x19, #0x68
    99a0: 94000e30     	bl	0xd260 <pthread_mutex_unlock@plt>
    99a4: 2a1403e0     	mov	w0, w20
    99a8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    99ac: f9400bf5     	ldr	x21, [sp, #0x10]
    99b0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    99b4: d65f03c0     	ret
    99b8: 97fff9f7     	bl	0x8194 <.text+0x194>
    99bc: d2955a88     	mov	x8, #0xaad4             // =43732
    99c0: f9000fa0     	str	x0, [x29, #0x18]
    99c4: aa1403e1     	mov	x1, x20
    99c8: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    99cc: f2c518a8     	movk	x8, #0x28c5, lsl #32
    99d0: f2e4cac8     	movk	x8, #0x2656, lsl #48
    99d4: aa0803e0     	mov	x0, x8
    99d8: 94000dea     	bl	0xd180 <__cfi_slowpath@plt>
    99dc: f9400fa0     	ldr	x0, [x29, #0x18]
    99e0: 17ffffdc     	b	0x9950 <_ZN13MinkCBContext13clearLocalObjEi+0x90>

00000000000099e4 <_ZN13MinkCBContext11getLocalObjEiP6Object>:
    99e4: d10143ff     	sub	sp, sp, #0x50
    99e8: a9017bfd     	stp	x29, x30, [sp, #0x10]
    99ec: f90013f7     	str	x23, [sp, #0x20]
    99f0: a90357f6     	stp	x22, x21, [sp, #0x30]
    99f4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    99f8: 910043fd     	add	x29, sp, #0x10
    99fc: 2a0103f6     	mov	w22, w1
    9a00: 3100083f     	cmn	w1, #0x2
    9a04: 5400052c     	b.gt	0x9aa8 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xc4>
    9a08: aa0203f4     	mov	x20, x2
    9a0c: b40004e2     	cbz	x2, 0x9aa8 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xc4>
    9a10: aa0003f3     	mov	x19, x0
    9a14: 92800028     	mov	x8, #-0x2               // =-2
    9a18: 9101a000     	add	x0, x0, #0x68
    9a1c: cb36c115     	sub	x21, x8, w22, sxtw
    9a20: 94000e0c     	bl	0xd250 <pthread_mutex_lock@plt>
    9a24: a9422668     	ldp	x8, x9, [x19, #0x20]
    9a28: cb080129     	sub	x9, x9, x8
    9a2c: eb8912bf     	cmp	x21, x9, asr #4
    9a30: 540004e2     	b.hs	0x9acc <_ZN13MinkCBContext11getLocalObjEiP6Object+0xe8>
    9a34: 8b151109     	add	x9, x8, x21, lsl #4
    9a38: f9400135     	ldr	x21, [x9]
    9a3c: b4000495     	cbz	x21, 0x9acc <_ZN13MinkCBContext11getLocalObjEiP6Object+0xe8>
    9a40: f9400288     	ldr	x8, [x20]
    9a44: f9400536     	ldr	x22, [x9, #0x8]
    9a48: d503201f     	nop
    9a4c: 1001ad37     	adr	x23, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    9a50: b4000148     	cbz	x8, 0x9a78 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x94>
    9a54: cb170109     	sub	x9, x8, x23
    9a58: f9400680     	ldr	x0, [x20, #0x8]
    9a5c: 93c90929     	ror	x9, x9, #0x2
    9a60: f100113f     	cmp	x9, #0x4
    9a64: 54000642     	b.hs	0x9b2c <_ZN13MinkCBContext11getLocalObjEiP6Object+0x148>
    9a68: 529fffe1     	mov	w1, #0xffff             // =65535
    9a6c: aa1f03e2     	mov	x2, xzr
    9a70: 2a1f03e3     	mov	w3, wzr
    9a74: d63f0100     	blr	x8
    9a78: cb1702a8     	sub	x8, x21, x23
    9a7c: 93c80908     	ror	x8, x8, #0x2
    9a80: f100111f     	cmp	x8, #0x4
    9a84: 54000462     	b.hs	0x9b10 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x12c>
    9a88: aa1603e0     	mov	x0, x22
    9a8c: 529fffc1     	mov	w1, #0xfffe             // =65534
    9a90: aa1f03e2     	mov	x2, xzr
    9a94: 2a1f03e3     	mov	w3, wzr
    9a98: d63f02a0     	blr	x21
    9a9c: 2a1f03f7     	mov	w23, wzr
    9aa0: a9005a95     	stp	x21, x22, [x20]
    9aa4: 14000012     	b	0x9aec <_ZN13MinkCBContext11getLocalObjEiP6Object+0x108>
    9aa8: b0ffffc1     	adrp	x1, 0x2000
    9aac: 91351c21     	add	x1, x1, #0xd47
    9ab0: b0ffffc2     	adrp	x2, 0x2000
    9ab4: 9132bc42     	add	x2, x2, #0xcaf
    9ab8: 528000c0     	mov	w0, #0x6                // =6
    9abc: 2a1603e3     	mov	w3, w22
    9ac0: 94000d88     	bl	0xd0e0 <__android_log_print@plt>
    9ac4: 12800b77     	mov	w23, #-0x5c             // =-92
    9ac8: 1400000b     	b	0x9af4 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x110>
    9acc: b0ffffc1     	adrp	x1, 0x2000
    9ad0: 91351c21     	add	x1, x1, #0xd47
    9ad4: b0ffffc2     	adrp	x2, 0x2000
    9ad8: 912a2442     	add	x2, x2, #0xa89
    9adc: 528000c0     	mov	w0, #0x6                // =6
    9ae0: 2a1603e3     	mov	w3, w22
    9ae4: 94000d7f     	bl	0xd0e0 <__android_log_print@plt>
    9ae8: 12800b77     	mov	w23, #-0x5c             // =-92
    9aec: 9101a260     	add	x0, x19, #0x68
    9af0: 94000ddc     	bl	0xd260 <pthread_mutex_unlock@plt>
    9af4: 2a1703e0     	mov	w0, w23
    9af8: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    9afc: f94013f7     	ldr	x23, [sp, #0x20]
    9b00: a94357f6     	ldp	x22, x21, [sp, #0x30]
    9b04: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9b08: 910143ff     	add	sp, sp, #0x50
    9b0c: d65f03c0     	ret
    9b10: d2955a80     	mov	x0, #0xaad4             // =43732
    9b14: aa1503e1     	mov	x1, x21
    9b18: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    9b1c: f2c518a0     	movk	x0, #0x28c5, lsl #32
    9b20: f2e4cac0     	movk	x0, #0x2656, lsl #48
    9b24: 94000d97     	bl	0xd180 <__cfi_slowpath@plt>
    9b28: 17ffffd8     	b	0x9a88 <_ZN13MinkCBContext11getLocalObjEiP6Object+0xa4>
    9b2c: d2955a89     	mov	x9, #0xaad4             // =43732
    9b30: f9000fa0     	str	x0, [x29, #0x18]
    9b34: aa0803e1     	mov	x1, x8
    9b38: f2bcf889     	movk	x9, #0xe7c4, lsl #16
    9b3c: f90007e8     	str	x8, [sp, #0x8]
    9b40: f2c518a9     	movk	x9, #0x28c5, lsl #32
    9b44: f2e4cac9     	movk	x9, #0x2656, lsl #48
    9b48: aa0903e0     	mov	x0, x9
    9b4c: 94000d8d     	bl	0xd180 <__cfi_slowpath@plt>
    9b50: f9400fa0     	ldr	x0, [x29, #0x18]
    9b54: f94007e8     	ldr	x8, [sp, #0x8]
    9b58: 17ffffc4     	b	0x9a68 <_ZN13MinkCBContext11getLocalObjEiP6Object+0x84>

0000000000009b5c <_ZN13MinkCBContext16check_dma_buf_fdEi>:
    9b5c: d100c3ff     	sub	sp, sp, #0x30
    9b60: a9017bfd     	stp	x29, x30, [sp, #0x10]
    9b64: f90013f3     	str	x19, [sp, #0x20]
    9b68: 910043fd     	add	x29, sp, #0x10
    9b6c: d53bd053     	mrs	x19, TPIDR_EL0
    9b70: 2a0103e0     	mov	w0, w1
    9b74: 528c4001     	mov	w1, #0x6200             // =25088
    9b78: f9401668     	ldr	x8, [x19, #0x28]
    9b7c: 928000e9     	mov	x9, #-0x8               // =-8
    9b80: 910003e2     	mov	x2, sp
    9b84: 72a80101     	movk	w1, #0x4008, lsl #16
    9b88: f90007e8     	str	x8, [sp, #0x8]
    9b8c: f90003e9     	str	x9, [sp]
    9b90: 94000db8     	bl	0xd270 <ioctl@plt>
    9b94: 340000e0     	cbz	w0, 0x9bb0 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x54>
    9b98: 94000dba     	bl	0xd280 <__errno@plt>
    9b9c: b9400008     	ldr	w8, [x0]
    9ba0: 7100591f     	cmp	w8, #0x16
    9ba4: 54000061     	b.ne	0x9bb0 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x54>
    9ba8: 52800020     	mov	w0, #0x1                // =1
    9bac: 14000002     	b	0x9bb4 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x58>
    9bb0: 2a1f03e0     	mov	w0, wzr
    9bb4: f9401668     	ldr	x8, [x19, #0x28]
    9bb8: f94007e9     	ldr	x9, [sp, #0x8]
    9bbc: eb09011f     	cmp	x8, x9
    9bc0: 540000a1     	b.ne	0x9bd4 <_ZN13MinkCBContext16check_dma_buf_fdEi+0x78>
    9bc4: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    9bc8: f94013f3     	ldr	x19, [sp, #0x20]
    9bcc: 9100c3ff     	add	sp, sp, #0x30
    9bd0: d65f03c0     	ret
    9bd4: 94000e93     	bl	0xd620 <__stack_chk_fail@plt>

0000000000009bd8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object>:
    9bd8: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    9bdc: a9015ff8     	stp	x24, x23, [sp, #0x10]
    9be0: a90257f6     	stp	x22, x21, [sp, #0x20]
    9be4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    9be8: 910003fd     	mov	x29, sp
    9bec: aa0203f3     	mov	x19, x2
    9bf0: 3100043f     	cmn	w1, #0x1
    9bf4: 54000380     	b.eq	0x9c64 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8c>
    9bf8: 2a0103f4     	mov	w20, w1
    9bfc: 37f80541     	tbnz	w1, #0x1f, 0x9ca4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xcc>
    9c00: f9400408     	ldr	x8, [x0, #0x8]
    9c04: b4000a08     	cbz	x8, 0x9d44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x16c>
    9c08: f9400017     	ldr	x23, [x0]
    9c0c: aa0803e0     	mov	x0, x8
    9c10: 94000e40     	bl	0xd510 <_ZNSt3__119__shared_weak_count4lockEv@plt>
    9c14: b4000980     	cbz	x0, 0x9d44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x16c>
    9c18: aa0003f5     	mov	x21, x0
    9c1c: 52800020     	mov	w0, #0x1                // =1
    9c20: 52800f01     	mov	w1, #0x78               // =120
    9c24: 52800038     	mov	w24, #0x1               // =1
    9c28: 94000d36     	bl	0xd100 <calloc@plt>
    9c2c: aa0003f6     	mov	x22, x0
    9c30: b4000480     	cbz	x0, 0x9cc0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe8>
    9c34: 910022a1     	add	x1, x21, #0x8
    9c38: 52800020     	mov	w0, #0x1                // =1
    9c3c: 290062d4     	stp	w20, w24, [x22]
    9c40: 94000cfc     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    9c44: a900d6d7     	stp	x23, x21, [x22, #0x8]
    9c48: b9001ad8     	str	w24, [x22, #0x18]
    9c4c: 910072c0     	add	x0, x22, #0x1c
    9c50: aa1f03e1     	mov	x1, xzr
    9c54: 94000ddf     	bl	0xd3d0 <pthread_mutex_init@plt>
    9c58: d503201f     	nop
    9c5c: 10019ca8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    9c60: 14000019     	b	0x9cc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xec>
    9c64: f9400274     	ldr	x20, [x19]
    9c68: b4000194     	cbz	x20, 0x9c98 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc0>
    9c6c: d503201f     	nop
    9c70: 10019c08     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    9c74: f9400660     	ldr	x0, [x19, #0x8]
    9c78: cb080288     	sub	x8, x20, x8
    9c7c: 93c80908     	ror	x8, x8, #0x2
    9c80: f100111f     	cmp	x8, #0x4
    9c84: 54000622     	b.hs	0x9d48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x170>
    9c88: 529fffe1     	mov	w1, #0xffff             // =65535
    9c8c: aa1f03e2     	mov	x2, xzr
    9c90: 2a1f03e3     	mov	w3, wzr
    9c94: d63f0280     	blr	x20
    9c98: 2a1f03e0     	mov	w0, wzr
    9c9c: a9007e7f     	stp	xzr, xzr, [x19]
    9ca0: 14000024     	b	0x9d30 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x158>
    9ca4: 2a1403e1     	mov	w1, w20
    9ca8: aa1303e2     	mov	x2, x19
    9cac: 94000d45     	bl	0xd1c0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>
    9cb0: f9400268     	ldr	x8, [x19]
    9cb4: b40002a8     	cbz	x8, 0x9d08 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x130>
    9cb8: 350002a0     	cbnz	w0, 0x9d0c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x134>
    9cbc: 1400001d     	b	0x9d30 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x158>
    9cc0: aa1f03e8     	mov	x8, xzr
    9cc4: 910022a1     	add	x1, x21, #0x8
    9cc8: 92800000     	mov	x0, #-0x1               // =-1
    9ccc: a9005a68     	stp	x8, x22, [x19]
    9cd0: 94000ce4     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    9cd4: b40000a0     	cbz	x0, 0x9ce8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x110>
    9cd8: f9400268     	ldr	x8, [x19]
    9cdc: b4000168     	cbz	x8, 0x9d08 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x130>
    9ce0: 2a1f03e0     	mov	w0, wzr
    9ce4: 14000013     	b	0x9d30 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x158>
    9ce8: f94002a8     	ldr	x8, [x21]
    9cec: aa1503e0     	mov	x0, x21
    9cf0: f9400908     	ldr	x8, [x8, #0x10]
    9cf4: d63f0100     	blr	x8
    9cf8: aa1503e0     	mov	x0, x21
    9cfc: 94000e09     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    9d00: f9400268     	ldr	x8, [x19]
    9d04: b5fffee8     	cbnz	x8, 0x9ce0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x108>
    9d08: 12800b60     	mov	w0, #-0x5c              // =-92
    9d0c: b0ffffc1     	adrp	x1, 0x2000
    9d10: 91351c21     	add	x1, x1, #0xd47
    9d14: d0ffffc2     	adrp	x2, 0x3000
    9d18: 9104ac42     	add	x2, x2, #0x12b
    9d1c: 2a0003f3     	mov	w19, w0
    9d20: 528000c0     	mov	w0, #0x6                // =6
    9d24: 2a1403e3     	mov	w3, w20
    9d28: 94000cee     	bl	0xd0e0 <__android_log_print@plt>
    9d2c: 2a1303e0     	mov	w0, w19
    9d30: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    9d34: a94257f6     	ldp	x22, x21, [sp, #0x20]
    9d38: a9415ff8     	ldp	x24, x23, [sp, #0x10]
    9d3c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    9d40: d65f03c0     	ret
    9d44: 940004df     	bl	0xb0c0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x4ac>
    9d48: d2955a88     	mov	x8, #0xaad4             // =43732
    9d4c: aa0003f5     	mov	x21, x0
    9d50: aa1403e1     	mov	x1, x20
    9d54: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    9d58: f2c518a8     	movk	x8, #0x28c5, lsl #32
    9d5c: f2e4cac8     	movk	x8, #0x2656, lsl #48
    9d60: aa0803e0     	mov	x0, x8
    9d64: 94000d07     	bl	0xd180 <__cfi_slowpath@plt>
    9d68: aa1503e0     	mov	x0, x21
    9d6c: 17ffffc7     	b	0x9c88 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb0>
    9d70: aa0003f3     	mov	x19, x0
    9d74: 910022a1     	add	x1, x21, #0x8
    9d78: 92800000     	mov	x0, #-0x1               // =-1
    9d7c: 94000cb9     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    9d80: b50000e0     	cbnz	x0, 0x9d9c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1c4>
    9d84: f94002a8     	ldr	x8, [x21]
    9d88: aa1503e0     	mov	x0, x21
    9d8c: f9400908     	ldr	x8, [x8, #0x10]
    9d90: d63f0100     	blr	x8
    9d94: aa1503e0     	mov	x0, x21
    9d98: 94000de2     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    9d9c: aa1303e0     	mov	x0, x19
    9da0: 94000e28     	bl	0xd640 <_Unwind_Resume@plt>
    9da4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    9da8: f9000bf3     	str	x19, [sp, #0x10]
    9dac: 910003fd     	mov	x29, sp
    9db0: b40000c0     	cbz	x0, 0x9dc8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1f0>
    9db4: aa0003f3     	mov	x19, x0
    9db8: 91002001     	add	x1, x0, #0x8
    9dbc: 92800000     	mov	x0, #-0x1               // =-1
    9dc0: 94000ca8     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    9dc4: b4000080     	cbz	x0, 0x9dd4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1fc>
    9dc8: f9400bf3     	ldr	x19, [sp, #0x10]
    9dcc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9dd0: d65f03c0     	ret
    9dd4: f9400268     	ldr	x8, [x19]
    9dd8: aa1303e0     	mov	x0, x19
    9ddc: f9400908     	ldr	x8, [x8, #0x10]
    9de0: d63f0100     	blr	x8
    9de4: aa1303e0     	mov	x0, x19
    9de8: f9400bf3     	ldr	x19, [sp, #0x10]
    9dec: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    9df0: 14000dcc     	b	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    9df4: d105c3ff     	sub	sp, sp, #0x170
    9df8: a9117bfd     	stp	x29, x30, [sp, #0x110]
    9dfc: a9126ffc     	stp	x28, x27, [sp, #0x120]
    9e00: a91367fa     	stp	x26, x25, [sp, #0x130]
    9e04: a9145ff8     	stp	x24, x23, [sp, #0x140]
    9e08: a91557f6     	stp	x22, x21, [sp, #0x150]
    9e0c: a9164ff4     	stp	x20, x19, [sp, #0x160]
    9e10: 910443fd     	add	x29, sp, #0x110
    9e14: d53bd05b     	mrs	x27, TPIDR_EL0
    9e18: 53041c69     	ubfx	w9, w3, #4, #4
    9e1c: 6f00e400     	movi	v0.2d, #0000000000000000
    9e20: f9401768     	ldr	x8, [x27, #0x28]
    9e24: 12000c7c     	and	w28, w3, #0xf
    9e28: 53082c73     	ubfx	w19, w3, #8, #4
    9e2c: 0b1c0136     	add	w22, w9, w28
    9e30: 2a0303f8     	mov	w24, w3
    9e34: aa0203f7     	mov	x23, x2
    9e38: f81f03a8     	stur	x8, [x29, #-0x10]
    9e3c: 530c3c68     	ubfx	w8, w3, #12, #4
    9e40: 0b1302d5     	add	w21, w22, w19
    9e44: 2a0103e4     	mov	w4, w1
    9e48: aa0003f9     	mov	x25, x0
    9e4c: ad0383e0     	stp	q0, q0, [sp, #0x70]
    9e50: 0b0802ba     	add	w26, w21, w8
    9e54: 290923e9     	stp	w9, w8, [sp, #0x48]
    9e58: 340001e8     	cbz	w8, 0x9e94 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x2bc>
    9e5c: 910006a8     	add	x8, x21, #0x1
    9e60: 8b1512e0     	add	x0, x23, x21, lsl #4
    9e64: 2a1f03e1     	mov	w1, wzr
    9e68: eb1a011f     	cmp	x8, x26
    9e6c: aa1903f4     	mov	x20, x25
    9e70: aa1b03f9     	mov	x25, x27
    9e74: 9a959748     	csinc	x8, x26, x21, ls
    9e78: 2a0403fb     	mov	w27, w4
    9e7c: cb150108     	sub	x8, x8, x21
    9e80: d37ced02     	lsl	x2, x8, #4
    9e84: 94000df7     	bl	0xd660 <memset@plt>
    9e88: 2a1b03e4     	mov	w4, w27
    9e8c: aa1903fb     	mov	x27, x25
    9e90: aa1403f9     	mov	x25, x20
    9e94: b40008b9     	cbz	x25, 0x9fa8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x3d0>
    9e98: 37780984     	tbnz	w4, #0xf, 0x9fc8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x3f0>
    9e9c: aa1a03e0     	mov	x0, x26
    9ea0: 52800301     	mov	w1, #0x18               // =24
    9ea4: b90037e4     	str	w4, [sp, #0x34]
    9ea8: f9001ff6     	str	x22, [sp, #0x38]
    9eac: 52800316     	mov	w22, #0x18              // =24
    9eb0: 94000c94     	bl	0xd100 <calloc@plt>
    9eb4: b4001300     	cbz	x0, 0xa114 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x53c>
    9eb8: b94037e8     	ldr	w8, [sp, #0x34]
    9ebc: a9016bfc     	stp	x28, x26, [sp, #0x10]
    9ec0: aa1903fc     	mov	x28, x25
    9ec4: f90017fb     	str	x27, [sp, #0x28]
    9ec8: 290e63e8     	stp	w8, w24, [sp, #0x70]
    9ecc: f9401fe8     	ldr	x8, [sp, #0x38]
    9ed0: b9007ff6     	str	w22, [sp, #0x7c]
    9ed4: f90043e0     	str	x0, [sp, #0x80]
    9ed8: 340000e8     	cbz	w8, 0x9ef4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x31c>
    9edc: aa1703e9     	mov	x9, x23
    9ee0: aa0003ea     	mov	x10, x0
    9ee4: a8c1312b     	ldp	x11, x12, [x9], #0x10
    9ee8: f1000508     	subs	x8, x8, #0x1
    9eec: a881b14b     	stp	x11, x12, [x10], #0x18
    9ef0: 54ffffa1     	b.ne	0x9ee4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x30c>
    9ef4: f90013f7     	str	x23, [sp, #0x20]
    9ef8: f90023e0     	str	x0, [sp, #0x40]
    9efc: 340008b3     	cbz	w19, 0xa010 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x438>
    9f00: a943a7fa     	ldp	x26, x9, [sp, #0x38]
    9f04: 52800308     	mov	w8, #0x18               // =24
    9f08: f94013ea     	ldr	x10, [sp, #0x20]
    9f0c: 12800017     	mov	w23, #-0x1              // =-1
    9f10: 928000f3     	mov	x19, #-0x8              // =-8
    9f14: 9ba82748     	umaddl	x8, w26, w8, x9
    9f18: 91000749     	add	x9, x26, #0x1
    9f1c: 8b1a114a     	add	x10, x10, x26, lsl #4
    9f20: eb15013f     	cmp	x9, x21
    9f24: 9a9a96bb     	csinc	x27, x21, x26, ls
    9f28: 91002156     	add	x22, x10, #0x8
    9f2c: 91002119     	add	x25, x8, #0x8
    9f30: 14000009     	b	0x9f54 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x37c>
    9f34: f9400788     	ldr	x8, [x28, #0x8]
    9f38: b9801108     	ldrsw	x8, [x8, #0x10]
    9f3c: f9000328     	str	x8, [x25]
    9f40: 9100075a     	add	x26, x26, #0x1
    9f44: 910042d6     	add	x22, x22, #0x10
    9f48: 91006339     	add	x25, x25, #0x18
    9f4c: eb1a037f     	cmp	x27, x26
    9f50: 54000600     	b.eq	0xa010 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x438>
    9f54: a97f8ac1     	ldp	x1, x2, [x22, #-0x8]
    9f58: 910143e3     	add	x3, sp, #0x50
    9f5c: f9400780     	ldr	x0, [x28, #0x8]
    9f60: b90053f7     	str	w23, [sp, #0x50]
    9f64: 94000c9f     	bl	0xd1e0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>
    9f68: 350013e0     	cbnz	w0, 0xa1e4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x60c>
    9f6c: b98053e0     	ldrsw	x0, [sp, #0x50]
    9f70: 3100041f     	cmn	w0, #0x1
    9f74: f81f8320     	stur	x0, [x25, #-0x8]
    9f78: 54fffdeb     	b.lt	0x9f34 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x35c>
    9f7c: 528c4001     	mov	w1, #0x6200             // =25088
    9f80: d10203a2     	sub	x2, x29, #0x80
    9f84: f81803b3     	stur	x19, [x29, #-0x80]
    9f88: 72a80101     	movk	w1, #0x4008, lsl #16
    9f8c: 94000cb9     	bl	0xd270 <ioctl@plt>
    9f90: 34fffd80     	cbz	w0, 0x9f40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x368>
    9f94: 94000cbb     	bl	0xd280 <__errno@plt>
    9f98: b9400008     	ldr	w8, [x0]
    9f9c: 7100591f     	cmp	w8, #0x16
    9fa0: 54fffca0     	b.eq	0x9f34 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x35c>
    9fa4: 17ffffe7     	b	0x9f40 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x368>
    9fa8: b0ffffc1     	adrp	x1, 0x2000
    9fac: 91351c21     	add	x1, x1, #0xd47
    9fb0: d0ffffc2     	adrp	x2, 0x3000
    9fb4: 91062842     	add	x2, x2, #0x18a
    9fb8: 528000c0     	mov	w0, #0x6                // =6
    9fbc: 94000c49     	bl	0xd0e0 <__android_log_print@plt>
    9fc0: 12800b60     	mov	w0, #-0x5c              // =-92
    9fc4: 140002e1     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    9fc8: 12003c88     	and	w8, w4, #0xffff
    9fcc: 529fff89     	mov	w9, #0xfffc             // =65532
    9fd0: 6b09011f     	cmp	w8, w9
    9fd4: 54000be0     	b.eq	0xa150 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x578>
    9fd8: 529fffe9     	mov	w9, #0xffff             // =65535
    9fdc: 6b09011f     	cmp	w8, w9
    9fe0: 540009e0     	b.eq	0xa11c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x544>
    9fe4: 529fffc9     	mov	w9, #0xfffe             // =65534
    9fe8: 6b09011f     	cmp	w8, w9
    9fec: 54000f41     	b.ne	0xa1d4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5fc>
    9ff0: b9400728     	ldr	w8, [x25, #0x4]
    9ff4: 12b00009     	mov	w9, #0x7fffffff         // =2147483647
    9ff8: 6b09011f     	cmp	w8, w9
    9ffc: 54000f00     	b.eq	0xa1dc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x604>
    a000: 91001321     	add	x1, x25, #0x4
    a004: 52800020     	mov	w0, #0x1                // =1
    a008: 94000bfe     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    a00c: 140002ce     	b	0xab44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf6c>
    a010: f94023f7     	ldr	x23, [sp, #0x40]
    a014: f9400ffa     	ldr	x26, [sp, #0x18]
    a018: aa1c03f6     	mov	x22, x28
    a01c: b9404ff4     	ldr	w20, [sp, #0x4c]
    a020: 34000394     	cbz	w20, 0xa090 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x4b8>
    a024: 910006a8     	add	x8, x21, #0x1
    a028: aa1503ea     	mov	x10, x21
    a02c: eb1a011f     	cmp	x8, x26
    a030: 9a959748     	csinc	x8, x26, x21, ls
    a034: cb150109     	sub	x9, x8, x21
    a038: f100093f     	cmp	x9, #0x2
    a03c: 540001c3     	b.lo	0xa074 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x49c>
    a040: 5280030a     	mov	w10, #0x18              // =24
    a044: 927ff92b     	and	x11, x9, #0xfffffffffffffffe
    a048: 9280000d     	mov	x13, #-0x1              // =-1
    a04c: 9baa5eac     	umaddl	x12, w21, w10, x23
    a050: 8b15016a     	add	x10, x11, x21
    a054: aa0b03ee     	mov	x14, x11
    a058: f900018d     	str	x13, [x12]
    a05c: f10009ce     	subs	x14, x14, #0x2
    a060: f9000d8d     	str	x13, [x12, #0x18]
    a064: 9100c18c     	add	x12, x12, #0x30
    a068: 54ffff81     	b.ne	0xa058 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x480>
    a06c: eb0b013f     	cmp	x9, x11
    a070: 54000100     	b.eq	0xa090 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x4b8>
    a074: 52800309     	mov	w9, #0x18               // =24
    a078: cb080148     	sub	x8, x10, x8
    a07c: 9b295d49     	smaddl	x9, w10, w9, x23
    a080: 9280000a     	mov	x10, #-0x1              // =-1
    a084: b1000508     	adds	x8, x8, #0x1
    a088: f801852a     	str	x10, [x9], #0x18
    a08c: 54ffffc3     	b.lo	0xa084 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x4ac>
    a090: b9401ac8     	ldr	w8, [x22, #0x18]
    a094: 34001488     	cbz	w8, 0xa324 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x74c>
    a098: 910072c0     	add	x0, x22, #0x1c
    a09c: 94000c6d     	bl	0xd250 <pthread_mutex_lock@plt>
    a0a0: f9403ac8     	ldr	x8, [x22, #0x70]
    a0a4: b40013c8     	cbz	x8, 0xa31c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x744>
    a0a8: f94036c9     	ldr	x9, [x22, #0x68]
    a0ac: b202c7f3     	mov	x19, #-0x3f3f3f3f3f3f3f40 // =-4557430888798830400
    a0b0: 5280154a     	mov	w10, #0xaa              // =170
    a0b4: f2981833     	movk	x19, #0xc0c1
    a0b8: 6f00e400     	movi	v0.2d, #0000000000000000
    a0bc: b81e03bf     	stur	wzr, [x29, #-0x20]
    a0c0: 9bd37d28     	umulh	x8, x9, x19
    a0c4: a9057fff     	stp	xzr, xzr, [sp, #0x50]
    a0c8: 5280030b     	mov	w11, #0x18              // =24
    a0cc: f90033ff     	str	xzr, [sp, #0x60]
    a0d0: ad3c03a0     	stp	q0, q0, [x29, #-0x80]
    a0d4: ad3d03a0     	stp	q0, q0, [x29, #-0x60]
    a0d8: d347fd08     	lsr	x8, x8, #7
    a0dc: ad3e03a0     	stp	q0, q0, [x29, #-0x40]
    a0e0: d503201f     	nop
    a0e4: 9b0aa509     	msub	x9, x8, x10, x9
    a0e8: f9402aca     	ldr	x10, [x22, #0x50]
    a0ec: f868794c     	ldr	x12, [x10, x8, lsl #3]
    a0f0: d503201f     	nop
    a0f4: 9b0b312b     	madd	x11, x9, x11, x12
    a0f8: 3940016c     	ldrb	w12, [x11]
    a0fc: 3700086c     	tbnz	w12, #0x0, 0xa208 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x630>
    a100: f940096c     	ldr	x12, [x11, #0x10]
    a104: 3dc00160     	ldr	q0, [x11]
    a108: f90033ec     	str	x12, [sp, #0x60]
    a10c: 3d8017e0     	str	q0, [sp, #0x50]
    a110: 14000047     	b	0xa22c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x654>
    a114: 12800c00     	mov	w0, #-0x61              // =-97
    a118: 1400028c     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    a11c: b9400728     	ldr	w8, [x25, #0x4]
    a120: 7100051f     	cmp	w8, #0x1
    a124: 540005cb     	b.lt	0xa1dc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x604>
    a128: 91001321     	add	x1, x25, #0x4
    a12c: 12800000     	mov	w0, #-0x1               // =-1
    a130: 94000bb4     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    a134: 7100041f     	cmp	w0, #0x1
    a138: 54005061     	b.ne	0xab44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf6c>
    a13c: b9400321     	ldr	w1, [x25]
    a140: 37f82341     	tbnz	w1, #0x1f, 0xa5a8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9d0>
    a144: 2a0103e0     	mov	w0, w1
    a148: 94000c7a     	bl	0xd330 <close@plt>
    a14c: 14000119     	b	0xa5b0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x9d8>
    a150: b9401b28     	ldr	w8, [x25, #0x18]
    a154: 34000408     	cbz	w8, 0xa1d4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5fc>
    a158: 7100071f     	cmp	w24, #0x1
    a15c: 540015e1     	b.ne	0xa418 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x840>
    a160: f94006e4     	ldr	x4, [x23, #0x8]
    a164: f100e09f     	cmp	x4, #0x38
    a168: 54000163     	b.lo	0xa194 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x5bc>
    a16c: f94002e6     	ldr	x6, [x23]
    a170: 90ffffc1     	adrp	x1, 0x2000
    a174: 91351c21     	add	x1, x1, #0xd47
    a178: b0ffffc2     	adrp	x2, 0x3000
    a17c: 91006c42     	add	x2, x2, #0x1b
    a180: 90ffffc3     	adrp	x3, 0x2000
    a184: 9139dc63     	add	x3, x3, #0xe77
    a188: 528000c0     	mov	w0, #0x6                // =6
    a18c: 528006e5     	mov	w5, #0x37               // =55
    a190: 94000bd4     	bl	0xd0e0 <__android_log_print@plt>
    a194: 91007320     	add	x0, x25, #0x1c
    a198: 94000c2e     	bl	0xd250 <pthread_mutex_lock@plt>
    a19c: f94006f3     	ldr	x19, [x23, #0x8]
    a1a0: a9387fbf     	stp	xzr, xzr, [x29, #-0x80]
    a1a4: f81903bf     	stur	xzr, [x29, #-0x70]
    a1a8: 93407e74     	sxtw	x20, w19
    a1ac: b100429f     	cmn	x20, #0x10
    a1b0: 54004e82     	b.hs	0xab80 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa8>
    a1b4: f94002f5     	ldr	x21, [x23]
    a1b8: f1005a9f     	cmp	x20, #0x16
    a1bc: 54001b88     	b.hi	0xa52c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x954>
    a1c0: 531f7a68     	lsl	w8, w19, #1
    a1c4: d10203a9     	sub	x9, x29, #0x80
    a1c8: b2400136     	orr	x22, x9, #0x1
    a1cc: 381803a8     	sturb	w8, [x29, #-0x80]
    a1d0: 140000e3     	b	0xa55c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x984>
    a1d4: 12800c20     	mov	w0, #-0x62              // =-98
    a1d8: 1400025c     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    a1dc: 12800bc0     	mov	w0, #-0x5f              // =-95
    a1e0: 1400025a     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    a1e4: 90ffffc1     	adrp	x1, 0x2000
    a1e8: 91351c21     	add	x1, x1, #0xd47
    a1ec: 90ffffc2     	adrp	x2, 0x2000
    a1f0: 912e9442     	add	x2, x2, #0xba5
    a1f4: 528000c0     	mov	w0, #0x6                // =6
    a1f8: aa1a03e3     	mov	x3, x26
    a1fc: 94000bb9     	bl	0xd0e0 <__android_log_print@plt>
    a200: 12800b76     	mov	w22, #-0x5c             // =-92
    a204: 1400007f     	b	0xa400 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x828>
    a208: a9408562     	ldp	x2, x1, [x11, #0x8]
    a20c: 910143e0     	add	x0, sp, #0x50
    a210: 94000310     	bl	0xae50 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x23c>
    a214: f94036c9     	ldr	x9, [x22, #0x68]
    a218: 5280154a     	mov	w10, #0xaa              // =170
    a21c: 9bd37d28     	umulh	x8, x9, x19
    a220: d347fd08     	lsr	x8, x8, #7
    a224: 9b0aa509     	msub	x9, x8, x10, x9
    a228: f9402aca     	ldr	x10, [x22, #0x50]
    a22c: 5280030b     	mov	w11, #0x18              // =24
    a230: f8687948     	ldr	x8, [x10, x8, lsl #3]
    a234: d503201f     	nop
    a238: 9b0b2128     	madd	x8, x9, x11, x8
    a23c: 39400109     	ldrb	w9, [x8]
    a240: 36000069     	tbz	w9, #0x0, 0xa24c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x674>
    a244: f9400900     	ldr	x0, [x8, #0x10]
    a248: 94000caa     	bl	0xd4f0 <_ZdlPv@plt>
    a24c: f9403ac8     	ldr	x8, [x22, #0x70]
    a250: f1000509     	subs	x9, x8, #0x1
    a254: 54004943     	b.lo	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a258: f94036c8     	ldr	x8, [x22, #0x68]
    a25c: f9003ac9     	str	x9, [x22, #0x70]
    a260: b1000508     	adds	x8, x8, #0x1
    a264: 540048a2     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    a268: f105511f     	cmp	x8, #0x154
    a26c: f90036c8     	str	x8, [x22, #0x68]
    a270: 54000163     	b.lo	0xa29c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x6c4>
    a274: f9402ac8     	ldr	x8, [x22, #0x50]
    a278: f9400100     	ldr	x0, [x8]
    a27c: 94000c9d     	bl	0xd4f0 <_ZdlPv@plt>
    a280: f9402ac8     	ldr	x8, [x22, #0x50]
    a284: f94036c9     	ldr	x9, [x22, #0x68]
    a288: 9100210a     	add	x10, x8, #0x8
    a28c: f102a928     	subs	x8, x9, #0xaa
    a290: f9002aca     	str	x10, [x22, #0x50]
    a294: 54004743     	b.lo	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a298: f90036c8     	str	x8, [x22, #0x68]
    a29c: 394143e8     	ldrb	w8, [sp, #0x50]
    a2a0: f94033e9     	ldr	x9, [sp, #0x60]
    a2a4: 910143ea     	add	x10, sp, #0x50
    a2a8: b94002c4     	ldr	w4, [x22]
    a2ac: b240014a     	orr	x10, x10, #0x1
    a2b0: b94037e5     	ldr	w5, [sp, #0x34]
    a2b4: 7200011f     	tst	w8, #0x1
    a2b8: d10203a0     	sub	x0, x29, #0x80
    a2bc: 2a1803e6     	mov	w6, w24
    a2c0: 9a890147     	csel	x7, x10, x9, eq
    a2c4: 940002bb     	bl	0xadb0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x19c>
    a2c8: b94002c0     	ldr	w0, [x22]
    a2cc: 52931fe1     	mov	w1, #0x98ff             // =39167
    a2d0: d10203a2     	sub	x2, x29, #0x80
    a2d4: 72b80c81     	movk	w1, #0xc064, lsl #16
    a2d8: 94000be6     	bl	0xd270 <ioctl@plt>
    a2dc: 2a0003e5     	mov	w5, w0
    a2e0: 34000160     	cbz	w0, 0xa30c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x734>
    a2e4: 90ffffc1     	adrp	x1, 0x2000
    a2e8: 91351c21     	add	x1, x1, #0xd47
    a2ec: 90ffffc2     	adrp	x2, 0x2000
    a2f0: 91369042     	add	x2, x2, #0xda4
    a2f4: 90ffffc3     	adrp	x3, 0x2000
    a2f8: 9139dc63     	add	x3, x3, #0xe77
    a2fc: d10203a4     	sub	x4, x29, #0x80
    a300: 528000c0     	mov	w0, #0x6                // =6
    a304: 94000b77     	bl	0xd0e0 <__android_log_print@plt>
    a308: b9001adf     	str	wzr, [x22, #0x18]
    a30c: 394143e8     	ldrb	w8, [sp, #0x50]
    a310: 36000068     	tbz	w8, #0x0, 0xa31c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x744>
    a314: f94033e0     	ldr	x0, [sp, #0x60]
    a318: 94000c76     	bl	0xd4f0 <_ZdlPv@plt>
    a31c: 910072c0     	add	x0, x22, #0x1c
    a320: 94000bd0     	bl	0xd260 <pthread_mutex_unlock@plt>
    a324: b94002c0     	ldr	w0, [x22]
    a328: 52930021     	mov	w1, #0x9801             // =38913
    a32c: 9101c3e2     	add	x2, sp, #0x70
    a330: 72b80401     	movk	w1, #0xc020, lsl #16
    a334: 94000bcf     	bl	0xd270 <ioctl@plt>
    a338: b9407bf8     	ldr	w24, [sp, #0x78]
    a33c: 340005e0     	cbz	w0, 0xa3f8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x820>
    a340: 2a0003f9     	mov	w25, w0
    a344: 94000bcf     	bl	0xd280 <__errno@plt>
    a348: b9400005     	ldr	w5, [x0]
    a34c: aa0003f3     	mov	x19, x0
    a350: 90ffffc1     	adrp	x1, 0x2000
    a354: 91351c21     	add	x1, x1, #0xd47
    a358: 90ffffc2     	adrp	x2, 0x2000
    a35c: 91279042     	add	x2, x2, #0x9e4
    a360: 528000c0     	mov	w0, #0x6                // =6
    a364: 2a1903e3     	mov	w3, w25
    a368: 2a1803e4     	mov	w4, w24
    a36c: 94000b5d     	bl	0xd0e0 <__android_log_print@plt>
    a370: 34000334     	cbz	w20, 0xa3d4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7fc>
    a374: 52800308     	mov	w8, #0x18               // =24
    a378: 910006a9     	add	x9, x21, #0x1
    a37c: 90ffffd6     	adrp	x22, 0x2000
    a380: 91351ed6     	add	x22, x22, #0xd47
    a384: 9ba85eb4     	umaddl	x20, w21, w8, x23
    a388: eb1a013f     	cmp	x9, x26
    a38c: 9a959759     	csinc	x25, x26, x21, ls
    a390: b0ffffd7     	adrp	x23, 0x3000
    a394: 91052ef7     	add	x23, x23, #0x14b
    a398: 14000004     	b	0xa3a8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7d0>
    a39c: 910006b5     	add	x21, x21, #0x1
    a3a0: eb15033f     	cmp	x25, x21
    a3a4: 54000180     	b.eq	0xa3d4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7fc>
    a3a8: f8418698     	ldr	x24, [x20], #0x18
    a3ac: b7ffff98     	tbnz	x24, #0x3f, 0xa39c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7c4>
    a3b0: 528000c0     	mov	w0, #0x6                // =6
    a3b4: aa1603e1     	mov	x1, x22
    a3b8: aa1703e2     	mov	x2, x23
    a3bc: aa1503e3     	mov	x3, x21
    a3c0: 2a1803e4     	mov	w4, w24
    a3c4: 94000b47     	bl	0xd0e0 <__android_log_print@plt>
    a3c8: 2a1803e0     	mov	w0, w24
    a3cc: 94000bd9     	bl	0xd330 <close@plt>
    a3d0: 17fffff3     	b	0xa39c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x7c4>
    a3d4: b9400268     	ldr	w8, [x19]
    a3d8: 12800be9     	mov	w9, #-0x60              // =-96
    a3dc: 12800c4a     	mov	w10, #-0x63             // =-99
    a3e0: 7100411f     	cmp	w8, #0x10
    a3e4: 1a890149     	csel	w9, w10, w9, eq
    a3e8: 7100311f     	cmp	w8, #0xc
    a3ec: 12800c08     	mov	w8, #-0x61              // =-97
    a3f0: 1a890116     	csel	w22, w8, w9, eq
    a3f4: 14000003     	b	0xa400 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x828>
    a3f8: 34000278     	cbz	w24, 0xa444 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x86c>
    a3fc: 2a1f03f6     	mov	w22, wzr
    a400: f94023e0     	ldr	x0, [sp, #0x40]
    a404: 94000b3b     	bl	0xd0f0 <free@plt>
    a408: b9407be8     	ldr	w8, [sp, #0x78]
    a40c: f94017fb     	ldr	x27, [sp, #0x28]
    a410: 2a160100     	orr	w0, w8, w22
    a414: 140001cd     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    a418: 90ffffc1     	adrp	x1, 0x2000
    a41c: 91351c21     	add	x1, x1, #0xd47
    a420: 90ffffc2     	adrp	x2, 0x2000
    a424: 91358042     	add	x2, x2, #0xd60
    a428: 90ffffc3     	adrp	x3, 0x2000
    a42c: 9139dc63     	add	x3, x3, #0xe77
    a430: 528000c0     	mov	w0, #0x6                // =6
    a434: 2a1803e5     	mov	w5, w24
    a438: 94000b2a     	bl	0xd0e0 <__android_log_print@plt>
    a43c: 12800c20     	mov	w0, #-0x62              // =-98
    a440: 140001c2     	b	0xab48 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf70>
    a444: f94043e8     	ldr	x8, [sp, #0x80]
    a448: f94013ed     	ldr	x13, [sp, #0x20]
    a44c: b9404be9     	ldr	w9, [sp, #0x48]
    a450: 34000209     	cbz	w9, 0xa490 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8b8>
    a454: f9400bec     	ldr	x12, [sp, #0x10]
    a458: 52800309     	mov	w9, #0x18               // =24
    a45c: 9ba9218b     	umaddl	x11, w12, w9, x8
    a460: f9401fe9     	ldr	x9, [sp, #0x38]
    a464: 9100058a     	add	x10, x12, #0x1
    a468: eb09015f     	cmp	x10, x9
    a46c: 8b2c51aa     	add	x10, x13, w12, uxtw #4
    a470: 9a8c9529     	csinc	x9, x9, x12, ls
    a474: 9100216b     	add	x11, x11, #0x8
    a478: cb090189     	sub	x9, x12, x9
    a47c: 9100214a     	add	x10, x10, #0x8
    a480: f841856c     	ldr	x12, [x11], #0x18
    a484: b1000529     	adds	x9, x9, #0x1
    a488: f801054c     	str	x12, [x10], #0x10
    a48c: 54ffffa3     	b.lo	0xa480 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8a8>
    a490: 34fffb74     	cbz	w20, 0xa3fc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x824>
    a494: 910006a9     	add	x9, x21, #0x1
    a498: 5280030a     	mov	w10, #0x18              // =24
    a49c: 8b1511b4     	add	x20, x13, x21, lsl #4
    a4a0: eb1a013f     	cmp	x9, x26
    a4a4: 9baa22b8     	umaddl	x24, w21, w10, x8
    a4a8: cb1503fb     	neg	x27, x21
    a4ac: 9a95975a     	csinc	x26, x26, x21, ls
    a4b0: 90ffffd7     	adrp	x23, 0x2000
    a4b4: 913a26f7     	add	x23, x23, #0xe89
    a4b8: cb1a03f3     	neg	x19, x26
    a4bc: aa1403f9     	mov	x25, x20
    a4c0: 14000007     	b	0xa4dc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x904>
    a4c4: d100077b     	sub	x27, x27, #0x1
    a4c8: 2a1f03f6     	mov	w22, wzr
    a4cc: 91004339     	add	x25, x25, #0x10
    a4d0: eb1b027f     	cmp	x19, x27
    a4d4: 91006318     	add	x24, x24, #0x18
    a4d8: 54fff940     	b.eq	0xa400 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x828>
    a4dc: f9400780     	ldr	x0, [x28, #0x8]
    a4e0: b9400301     	ldr	w1, [x24]
    a4e4: aa1903e2     	mov	x2, x25
    a4e8: 94000b3a     	bl	0xd1d0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>
    a4ec: f9400304     	ldr	x4, [x24]
    a4f0: 35000c00     	cbnz	w0, 0xa670 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa98>
    a4f4: b100089f     	cmn	x4, #0x2
    a4f8: 54fffe6c     	b.gt	0xa4c4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8ec>
    a4fc: f9400788     	ldr	x8, [x28, #0x8]
    a500: 52930081     	mov	w1, #0x9804             // =38916
    a504: aa1803e2     	mov	x2, x24
    a508: 72b80101     	movk	w1, #0xc008, lsl #16
    a50c: b9401100     	ldr	w0, [x8, #0x10]
    a510: 94000b58     	bl	0xd270 <ioctl@plt>
    a514: 34fffd80     	cbz	w0, 0xa4c4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x8ec>
    a518: f9400304     	ldr	x4, [x24]
    a51c: 2a0003f6     	mov	w22, w0
    a520: 90ffffd7     	adrp	x23, 0x2000
    a524: 912936f7     	add	x23, x23, #0xa4d
    a528: 14000053     	b	0xa674 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa9c>
    a52c: 927cee88     	and	x8, x20, #0xfffffffffffffff0
    a530: 91004108     	add	x8, x8, #0x10
    a534: f1000508     	subs	x8, x8, #0x1
    a538: 54003223     	b.lo	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a53c: b1000517     	adds	x23, x8, #0x1
    a540: 540031c2     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    a544: aa1703e0     	mov	x0, x23
    a548: 94000be6     	bl	0xd4e0 <_Znwm@plt>
    a54c: aa0003f6     	mov	x22, x0
    a550: b24002e8     	orr	x8, x23, #0x1
    a554: a93883b4     	stp	x20, x0, [x29, #-0x78]
    a558: f81803a8     	stur	x8, [x29, #-0x80]
    a55c: d3607e68     	lsl	x8, x19, #32
    a560: b40000a8     	cbz	x8, 0xa574 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x99c>
    a564: aa1603e0     	mov	x0, x22
    a568: aa1503e1     	mov	x1, x21
    a56c: aa1403e2     	mov	x2, x20
    a570: 94000c28     	bl	0xd610 <memmove@plt>
    a574: a9456337     	ldp	x23, x24, [x25, #0x50]
    a578: 38346adf     	strb	wzr, [x22, x20]
    a57c: eb17031a     	subs	x26, x24, x23
    a580: 54000380     	b.eq	0xa5f0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa18>
    a584: 9343ff48     	asr	x8, x26, #3
    a588: 52801549     	mov	w9, #0xaa               // =170
    a58c: 9bc97d0a     	umulh	x10, x8, x9
    a590: eb0a03ff     	cmp	xzr, x10
    a594: 54003181     	b.ne	0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    a598: 9b097d08     	mul	x8, x8, x9
    a59c: f1000508     	subs	x8, x8, #0x1
    a5a0: 540002a2     	b.hs	0xa5f4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa1c>
    a5a4: 14000176     	b	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a5a8: f9400720     	ldr	x0, [x25, #0x8]
    a5ac: 94000b01     	bl	0xd1b0 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    a5b0: f9400b34     	ldr	x20, [x25, #0x10]
    a5b4: a900ff3f     	stp	xzr, xzr, [x25, #0x8]
    a5b8: b4000174     	cbz	x20, 0xa5e4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa0c>
    a5bc: 91002281     	add	x1, x20, #0x8
    a5c0: 92800000     	mov	x0, #-0x1               // =-1
    a5c4: 94000aa7     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    a5c8: b50000e0     	cbnz	x0, 0xa5e4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa0c>
    a5cc: f9400288     	ldr	x8, [x20]
    a5d0: aa1403e0     	mov	x0, x20
    a5d4: f9400908     	ldr	x8, [x8, #0x10]
    a5d8: d63f0100     	blr	x8
    a5dc: aa1403e0     	mov	x0, x20
    a5e0: 94000bd0     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    a5e4: aa1903e0     	mov	x0, x25
    a5e8: 94000ac2     	bl	0xd0f0 <free@plt>
    a5ec: 14000156     	b	0xab44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf6c>
    a5f0: aa1f03e8     	mov	x8, xzr
    a5f4: a946ab29     	ldp	x9, x10, [x25, #0x68]
    a5f8: ab0a012a     	adds	x10, x9, x10
    a5fc: 54002be2     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    a600: eb0a011f     	cmp	x8, x10
    a604: 54002bc3     	b.lo	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a608: eb0a011f     	cmp	x8, x10
    a60c: 54002541     	b.ne	0xaab4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xedc>
    a610: f102a928     	subs	x8, x9, #0xaa
    a614: 54000123     	b.lo	0xa638 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xa60>
    a618: f9003728     	str	x8, [x25, #0x68]
    a61c: f84086e8     	ldr	x8, [x23], #0x8
    a620: f9002b37     	str	x23, [x25, #0x50]
    a624: f9002be8     	str	x8, [sp, #0x50]
    a628: 91012320     	add	x0, x25, #0x48
    a62c: 910143e1     	add	x1, sp, #0x50
    a630: 9400022c     	bl	0xaee0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2cc>
    a634: 14000120     	b	0xaab4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xedc>
    a638: f9403328     	ldr	x8, [x25, #0x60]
    a63c: f9402734     	ldr	x20, [x25, #0x48]
    a640: cb140113     	sub	x19, x8, x20
    a644: eb13035f     	cmp	x26, x19
    a648: 540005a2     	b.hs	0xa6fc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb24>
    a64c: eb18011f     	cmp	x8, x24
    a650: 540006a0     	b.eq	0xa724 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb4c>
    a654: 5281fe00     	mov	w0, #0xff0              // =4080
    a658: 94000ba2     	bl	0xd4e0 <_Znwm@plt>
    a65c: f9000300     	str	x0, [x24]
    a660: f9402f28     	ldr	x8, [x25, #0x58]
    a664: 91002108     	add	x8, x8, #0x8
    a668: f9002f28     	str	x8, [x25, #0x58]
    a66c: 1400008f     	b	0xa8a8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xcd0>
    a670: 2a0003f6     	mov	w22, w0
    a674: cb1b03e3     	neg	x3, x27
    a678: 90ffffc1     	adrp	x1, 0x2000
    a67c: 91351c21     	add	x1, x1, #0xd47
    a680: 528000c0     	mov	w0, #0x6                // =6
    a684: aa1703e2     	mov	x2, x23
    a688: 94000a96     	bl	0xd0e0 <__android_log_print@plt>
    a68c: d2955a93     	mov	x19, #0xaad4            // =43732
    a690: cb150357     	sub	x23, x26, x21
    a694: d503201f     	nop
    a698: 10014ad8     	adr	x24, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    a69c: f2bcf893     	movk	x19, #0xe7c4, lsl #16
    a6a0: f2c518b3     	movk	x19, #0x28c5, lsl #32
    a6a4: f2e4cad3     	movk	x19, #0x2656, lsl #48
    a6a8: 14000008     	b	0xa6c8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xaf0>
    a6ac: 529fffe1     	mov	w1, #0xffff             // =65535
    a6b0: aa1f03e2     	mov	x2, xzr
    a6b4: 2a1f03e3     	mov	w3, wzr
    a6b8: d63f02a0     	blr	x21
    a6bc: f10006f7     	subs	x23, x23, #0x1
    a6c0: a8817e9f     	stp	xzr, xzr, [x20], #0x10
    a6c4: 54ffe9e0     	b.eq	0xa400 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x828>
    a6c8: f9400295     	ldr	x21, [x20]
    a6cc: b4ffff95     	cbz	x21, 0xa6bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xae4>
    a6d0: cb1802a8     	sub	x8, x21, x24
    a6d4: f9400680     	ldr	x0, [x20, #0x8]
    a6d8: 93c80908     	ror	x8, x8, #0x2
    a6dc: f100111f     	cmp	x8, #0x4
    a6e0: 54fffe63     	b.lo	0xa6ac <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xad4>
    a6e4: aa0003f9     	mov	x25, x0
    a6e8: aa1303e0     	mov	x0, x19
    a6ec: aa1503e1     	mov	x1, x21
    a6f0: 94000aa4     	bl	0xd180 <__cfi_slowpath@plt>
    a6f4: aa1903e0     	mov	x0, x25
    a6f8: 17ffffed     	b	0xa6ac <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xad4>
    a6fc: b7f82653     	tbnz	x19, #0x3f, 0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    a700: d342fe69     	lsr	x9, x19, #2
    a704: eb14011f     	cmp	x8, x20
    a708: f90007f9     	str	x25, [sp, #0x8]
    a70c: 9a9f1533     	csinc	x19, x9, xzr, ne
    a710: b4000193     	cbz	x19, 0xa740 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb68>
    a714: d37df260     	lsl	x0, x19, #3
    a718: 94000b72     	bl	0xd4e0 <_Znwm@plt>
    a71c: aa0003f4     	mov	x20, x0
    a720: 14000009     	b	0xa744 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xb6c>
    a724: 5281fe00     	mov	w0, #0xff0              // =4080
    a728: 94000b6e     	bl	0xd4e0 <_Znwm@plt>
    a72c: aa0003f5     	mov	x21, x0
    a730: eb1402ff     	cmp	x23, x20
    a734: 540003a0     	b.eq	0xa7a8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xbd0>
    a738: aa1703e8     	mov	x8, x23
    a73c: 14000050     	b	0xa87c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xca4>
    a740: aa1f03f4     	mov	x20, xzr
    a744: 8b130e99     	add	x25, x20, x19, lsl #3
    a748: 5281fe00     	mov	w0, #0xff0              // =4080
    a74c: f90017fb     	str	x27, [sp, #0x28]
    a750: 94000b64     	bl	0xd4e0 <_Znwm@plt>
    a754: 9343ff48     	asr	x8, x26, #3
    a758: 8b080e95     	add	x21, x20, x8, lsl #3
    a75c: eb13011f     	cmp	x8, x19
    a760: 54000c41     	b.ne	0xa8e8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd10>
    a764: f100075f     	cmp	x26, #0x1
    a768: 540000cb     	b.lt	0xa780 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xba8>
    a76c: d341ff48     	lsr	x8, x26, #1
    a770: 91001108     	add	x8, x8, #0x4
    a774: 927df108     	and	x8, x8, #0xfffffffffffffff8
    a778: cb0802b5     	sub	x21, x21, x8
    a77c: 1400005b     	b	0xa8e8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd10>
    a780: 9342ff48     	asr	x8, x26, #2
    a784: f100027f     	cmp	x19, #0x0
    a788: 9a9f1513     	csinc	x19, x8, xzr, ne
    a78c: b4000973     	cbz	x19, 0xa8b8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xce0>
    a790: aa0003f5     	mov	x21, x0
    a794: d37df260     	lsl	x0, x19, #3
    a798: 94000b52     	bl	0xd4e0 <_Znwm@plt>
    a79c: aa0003f6     	mov	x22, x0
    a7a0: aa1503e0     	mov	x0, x21
    a7a4: 14000046     	b	0xa8bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xce4>
    a7a8: b7f820f3     	tbnz	x19, #0x3f, 0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    a7ac: d342fe68     	lsr	x8, x19, #2
    a7b0: eb17031f     	cmp	x24, x23
    a7b4: 9a9f1513     	csinc	x19, x8, xzr, ne
    a7b8: d37df260     	lsl	x0, x19, #3
    a7bc: 94000b49     	bl	0xd4e0 <_Znwm@plt>
    a7c0: 91000e68     	add	x8, x19, #0x3
    a7c4: 8b130c09     	add	x9, x0, x19, lsl #3
    a7c8: eb17030b     	subs	x11, x24, x23
    a7cc: d342fd0c     	lsr	x12, x8, #2
    a7d0: 8b0c0c08     	add	x8, x0, x12, lsl #3
    a7d4: aa0803ea     	mov	x10, x8
    a7d8: 54000460     	b.eq	0xa864 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc8c>
    a7dc: d100216d     	sub	x13, x11, #0x8
    a7e0: aa1703eb     	mov	x11, x23
    a7e4: aa0803ea     	mov	x10, x8
    a7e8: f100e1bf     	cmp	x13, #0x38
    a7ec: 54000323     	b.lo	0xa850 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc78>
    a7f0: d37df18a     	lsl	x10, x12, #3
    a7f4: aa1703eb     	mov	x11, x23
    a7f8: 8b00014e     	add	x14, x10, x0
    a7fc: cb1701ca     	sub	x10, x14, x23
    a800: f100815f     	cmp	x10, #0x20
    a804: aa0803ea     	mov	x10, x8
    a808: 54000243     	b.lo	0xa850 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc78>
    a80c: d343fdaa     	lsr	x10, x13, #3
    a810: 910041ce     	add	x14, x14, #0x10
    a814: 910042ef     	add	x15, x23, #0x10
    a818: 9100054c     	add	x12, x10, #0x1
    a81c: 927eed8d     	and	x13, x12, #0x3ffffffffffffffc
    a820: d37df1aa     	lsl	x10, x13, #3
    a824: aa0d03f0     	mov	x16, x13
    a828: 8b0a02eb     	add	x11, x23, x10
    a82c: 8b0a010a     	add	x10, x8, x10
    a830: ad7f85e0     	ldp	q0, q1, [x15, #-0x10]
    a834: f1001210     	subs	x16, x16, #0x4
    a838: 910081ef     	add	x15, x15, #0x20
    a83c: ad3f85c0     	stp	q0, q1, [x14, #-0x10]
    a840: 910081ce     	add	x14, x14, #0x20
    a844: 54ffff61     	b.ne	0xa830 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc58>
    a848: eb0d019f     	cmp	x12, x13
    a84c: 540000c0     	b.eq	0xa864 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc8c>
    a850: 8b1a010c     	add	x12, x8, x26
    a854: f840856d     	ldr	x13, [x11], #0x8
    a858: f800854d     	str	x13, [x10], #0x8
    a85c: eb0c015f     	cmp	x10, x12
    a860: 54ffffa1     	b.ne	0xa854 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xc7c>
    a864: a904a320     	stp	x0, x8, [x25, #0x48]
    a868: a905a72a     	stp	x10, x9, [x25, #0x58]
    a86c: b4000097     	cbz	x23, 0xa87c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xca4>
    a870: aa1403e0     	mov	x0, x20
    a874: 94000b1f     	bl	0xd4f0 <_ZdlPv@plt>
    a878: f9402b28     	ldr	x8, [x25, #0x50]
    a87c: f81f8115     	stur	x21, [x8, #-0x8]
    a880: f9402b28     	ldr	x8, [x25, #0x50]
    a884: d1002109     	sub	x9, x8, #0x8
    a888: f9002b29     	str	x9, [x25, #0x50]
    a88c: f85f8109     	ldur	x9, [x8, #-0x8]
    a890: f9002b28     	str	x8, [x25, #0x50]
    a894: f9002be9     	str	x9, [sp, #0x50]
    a898: 91012320     	add	x0, x25, #0x48
    a89c: 910143e1     	add	x1, sp, #0x50
    a8a0: 94000190     	bl	0xaee0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2cc>
    a8a4: f9402f28     	ldr	x8, [x25, #0x58]
    a8a8: f9402b29     	ldr	x9, [x25, #0x50]
    a8ac: eb09011f     	cmp	x8, x9
    a8b0: 54001021     	b.ne	0xaab4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xedc>
    a8b4: 140000b2     	b	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    a8b8: aa1f03f6     	mov	x22, xzr
    a8bc: d342fe68     	lsr	x8, x19, #2
    a8c0: 8b130ed9     	add	x25, x22, x19, lsl #3
    a8c4: 8b080ed5     	add	x21, x22, x8, lsl #3
    a8c8: b40000f4     	cbz	x20, 0xa8e4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd0c>
    a8cc: aa0003f3     	mov	x19, x0
    a8d0: aa1403e0     	mov	x0, x20
    a8d4: 94000b07     	bl	0xd4f0 <_ZdlPv@plt>
    a8d8: f94007e8     	ldr	x8, [sp, #0x8]
    a8dc: aa1303e0     	mov	x0, x19
    a8e0: a9456117     	ldp	x23, x24, [x8, #0x50]
    a8e4: aa1603f4     	mov	x20, x22
    a8e8: aa1503fb     	mov	x27, x21
    a8ec: eb17031f     	cmp	x24, x23
    a8f0: f8008760     	str	x0, [x27], #0x8
    a8f4: 54000c20     	b.eq	0xaa78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xea0>
    a8f8: d280003a     	mov	x26, #0x1               // =1
    a8fc: f2e4001a     	movk	x26, #0x2000, lsl #48
    a900: 1400000b     	b	0xa92c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd54>
    a904: aa1403f7     	mov	x23, x20
    a908: aa1503f6     	mov	x22, x21
    a90c: f85f8f08     	ldr	x8, [x24, #-0x8]!
    a910: aa1703f4     	mov	x20, x23
    a914: f81f8ec8     	str	x8, [x22, #-0x8]!
    a918: f94007e8     	ldr	x8, [sp, #0x8]
    a91c: aa1603f5     	mov	x21, x22
    a920: f9402908     	ldr	x8, [x8, #0x50]
    a924: eb08031f     	cmp	x24, x8
    a928: 54000ac0     	b.eq	0xaa80 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xea8>
    a92c: eb1402bf     	cmp	x21, x20
    a930: 54fffea1     	b.ne	0xa904 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd2c>
    a934: eb19037f     	cmp	x27, x25
    a938: 54000302     	b.hs	0xa998 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xdc0>
    a93c: cb1b0328     	sub	x8, x25, x27
    a940: 9343fd08     	asr	x8, x8, #3
    a944: b100051f     	cmn	x8, #0x1
    a948: 91000909     	add	x9, x8, #0x2
    a94c: 9a88b528     	csinc	x8, x9, x8, lt
    a950: eb150369     	subs	x9, x27, x21
    a954: d341fd08     	lsr	x8, x8, #1
    a958: 8b080f6a     	add	x10, x27, x8, lsl #3
    a95c: eb150368     	subs	x8, x27, x21
    a960: cb090156     	sub	x22, x10, x9
    a964: aa0a03fb     	mov	x27, x10
    a968: 540002a0     	b.eq	0xa9bc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xde4>
    a96c: 9343fd09     	asr	x9, x8, #3
    a970: eb1a013f     	cmp	x9, x26
    a974: 54001282     	b.hs	0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    a978: d1002108     	sub	x8, x8, #0x8
    a97c: b1002102     	adds	x2, x8, #0x8
    a980: 54000fc2     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    a984: aa1603e0     	mov	x0, x22
    a988: aa1503e1     	mov	x1, x21
    a98c: 94000b21     	bl	0xd610 <memmove@plt>
    a990: aa1403f7     	mov	x23, x20
    a994: 17ffffde     	b	0xa90c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd34>
    a998: eb150328     	subs	x8, x25, x21
    a99c: 54001144     	b.mi	0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    a9a0: d342fd08     	lsr	x8, x8, #2
    a9a4: 9a9f151c     	csinc	x28, x8, xzr, ne
    a9a8: b40000fc     	cbz	x28, 0xa9c4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xdec>
    a9ac: d37df380     	lsl	x0, x28, #3
    a9b0: 94000acc     	bl	0xd4e0 <_Znwm@plt>
    a9b4: aa0003f7     	mov	x23, x0
    a9b8: 14000004     	b	0xa9c8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xdf0>
    a9bc: aa1403f7     	mov	x23, x20
    a9c0: 17ffffd3     	b	0xa90c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd34>
    a9c4: aa1f03f7     	mov	x23, xzr
    a9c8: 91000f88     	add	x8, x28, #0x3
    a9cc: d342fd09     	lsr	x9, x8, #2
    a9d0: eb150368     	subs	x8, x27, x21
    a9d4: 8b090ef6     	add	x22, x23, x9, lsl #3
    a9d8: aa1603fb     	mov	x27, x22
    a9dc: 54000200     	b.eq	0xaa1c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe44>
    a9e0: d100210a     	sub	x10, x8, #0x8
    a9e4: f100615f     	cmp	x10, #0x18
    a9e8: 540000c3     	b.lo	0xaa00 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe28>
    a9ec: d37df129     	lsl	x9, x9, #3
    a9f0: 8b17012b     	add	x11, x9, x23
    a9f4: cb15016b     	sub	x11, x11, x21
    a9f8: f100817f     	cmp	x11, #0x20
    a9fc: 54000182     	b.hs	0xaa2c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe54>
    aa00: aa1503e9     	mov	x9, x21
    aa04: aa1603fb     	mov	x27, x22
    aa08: 8b0802c8     	add	x8, x22, x8
    aa0c: f840852a     	ldr	x10, [x9], #0x8
    aa10: f800876a     	str	x10, [x27], #0x8
    aa14: eb08037f     	cmp	x27, x8
    aa18: 54ffffa1     	b.ne	0xaa0c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe34>
    aa1c: aa1403e0     	mov	x0, x20
    aa20: 8b1c0ef9     	add	x25, x23, x28, lsl #3
    aa24: 94000ab3     	bl	0xd4f0 <_ZdlPv@plt>
    aa28: 17ffffb9     	b	0xa90c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xd34>
    aa2c: d343fd4a     	lsr	x10, x10, #3
    aa30: 8b0902ed     	add	x13, x23, x9
    aa34: 9100054a     	add	x10, x10, #0x1
    aa38: 927eed4b     	and	x11, x10, #0x3ffffffffffffffc
    aa3c: d37df16c     	lsl	x12, x11, #3
    aa40: aa0b03ee     	mov	x14, x11
    aa44: 8b0c02a9     	add	x9, x21, x12
    aa48: 8b0c02db     	add	x27, x22, x12
    aa4c: 910041ac     	add	x12, x13, #0x10
    aa50: 910042ad     	add	x13, x21, #0x10
    aa54: ad7f85a0     	ldp	q0, q1, [x13, #-0x10]
    aa58: f10011ce     	subs	x14, x14, #0x4
    aa5c: 910081ad     	add	x13, x13, #0x20
    aa60: ad3f8580     	stp	q0, q1, [x12, #-0x10]
    aa64: 9100818c     	add	x12, x12, #0x20
    aa68: 54ffff61     	b.ne	0xaa54 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe7c>
    aa6c: eb0b015f     	cmp	x10, x11
    aa70: 54fffcc1     	b.ne	0xaa08 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe30>
    aa74: 17ffffea     	b	0xaa1c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xe44>
    aa78: aa1403f7     	mov	x23, x20
    aa7c: aa1503f6     	mov	x22, x21
    aa80: f94007e9     	ldr	x9, [sp, #0x8]
    aa84: eb16037f     	cmp	x27, x22
    aa88: f9402520     	ldr	x0, [x9, #0x48]
    aa8c: f9403128     	ldr	x8, [x9, #0x60]
    aa90: a904d937     	stp	x23, x22, [x9, #0x48]
    aa94: a905e53b     	stp	x27, x25, [x9, #0x58]
    aa98: 54000720     	b.eq	0xab7c <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa4>
    aa9c: f94017fb     	ldr	x27, [sp, #0x28]
    aaa0: aa0903f9     	mov	x25, x9
    aaa4: b4000080     	cbz	x0, 0xaab4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xedc>
    aaa8: eb00011f     	cmp	x8, x0
    aaac: 540008c4     	b.mi	0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    aab0: 94000a90     	bl	0xd4f0 <_ZdlPv@plt>
    aab4: a946a329     	ldp	x9, x8, [x25, #0x68]
    aab8: ab090108     	adds	x8, x8, x9
    aabc: 540005e2     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    aac0: a9452b29     	ldp	x9, x10, [x25, #0x50]
    aac4: eb09015f     	cmp	x10, x9
    aac8: 54000180     	b.eq	0xaaf8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf20>
    aacc: b202c7ea     	mov	x10, #-0x3f3f3f3f3f3f3f40 // =-4557430888798830400
    aad0: 5280154b     	mov	w11, #0xaa              // =170
    aad4: f298182a     	movk	x10, #0xc0c1
    aad8: 9bca7d0a     	umulh	x10, x8, x10
    aadc: d347fd4a     	lsr	x10, x10, #7
    aae0: 9b0ba148     	msub	x8, x10, x11, x8
    aae4: 5280030b     	mov	w11, #0x18              // =24
    aae8: f86a7929     	ldr	x9, [x9, x10, lsl #3]
    aaec: d503201f     	nop
    aaf0: 9b0b2500     	madd	x0, x8, x11, x9
    aaf4: 14000002     	b	0xaafc <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf24>
    aaf8: aa1f03e0     	mov	x0, xzr
    aafc: 385803b3     	ldurb	w19, [x29, #-0x80]
    ab00: 370000d3     	tbnz	w19, #0x0, 0xab18 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf40>
    ab04: 3cd803a0     	ldur	q0, [x29, #-0x80]
    ab08: 3d800000     	str	q0, [x0]
    ab0c: f85903a8     	ldur	x8, [x29, #-0x70]
    ab10: f9000808     	str	x8, [x0, #0x10]
    ab14: 14000003     	b	0xab20 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf48>
    ab18: a97887a2     	ldp	x2, x1, [x29, #-0x78]
    ab1c: 940000cd     	bl	0xae50 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x23c>
    ab20: f9403b28     	ldr	x8, [x25, #0x70]
    ab24: b1000508     	adds	x8, x8, #0x1
    ab28: 54000282     	b.hs	0xab78 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfa0>
    ab2c: f9003b28     	str	x8, [x25, #0x70]
    ab30: 91007320     	add	x0, x25, #0x1c
    ab34: 940009cb     	bl	0xd260 <pthread_mutex_unlock@plt>
    ab38: 36000073     	tbz	w19, #0x0, 0xab44 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xf6c>
    ab3c: f85903a0     	ldur	x0, [x29, #-0x70]
    ab40: 94000a6c     	bl	0xd4f0 <_ZdlPv@plt>
    ab44: 2a1f03e0     	mov	w0, wzr
    ab48: f9401768     	ldr	x8, [x27, #0x28]
    ab4c: f85f03a9     	ldur	x9, [x29, #-0x10]
    ab50: eb09011f     	cmp	x8, x9
    ab54: 540005e1     	b.ne	0xac10 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1038>
    ab58: a9564ff4     	ldp	x20, x19, [sp, #0x160]
    ab5c: a95557f6     	ldp	x22, x21, [sp, #0x150]
    ab60: a9545ff8     	ldp	x24, x23, [sp, #0x140]
    ab64: a95367fa     	ldp	x26, x25, [sp, #0x130]
    ab68: a9526ffc     	ldp	x28, x27, [sp, #0x120]
    ab6c: a9517bfd     	ldp	x29, x30, [sp, #0x110]
    ab70: 9105c3ff     	add	sp, sp, #0x170
    ab74: d65f03c0     	ret
    ab78: 97fff56d     	bl	0x812c <.text+0x12c>
    ab7c: 97fff586     	bl	0x8194 <.text+0x194>
    ab80: f9401768     	ldr	x8, [x27, #0x28]
    ab84: f85f03a9     	ldur	x9, [x29, #-0x10]
    ab88: eb09011f     	cmp	x8, x9
    ab8c: 54000421     	b.ne	0xac10 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1038>
    ab90: 940000cb     	bl	0xaebc <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2a8>
    ab94: aa0003f3     	mov	x19, x0
    ab98: aa1503e0     	mov	x0, x21
    ab9c: 94000a55     	bl	0xd4f0 <_ZdlPv@plt>
    aba0: 14000003     	b	0xabac <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfd4>
    aba4: 14000001     	b	0xaba8 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfd0>
    aba8: aa0003f3     	mov	x19, x0
    abac: b4000134     	cbz	x20, 0xabd0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xff8>
    abb0: eb14033f     	cmp	x25, x20
    abb4: 54000084     	b.mi	0xabc4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xfec>
    abb8: aa1403e0     	mov	x0, x20
    abbc: 94000a4d     	bl	0xd4f0 <_ZdlPv@plt>
    abc0: 14000004     	b	0xabd0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0xff8>
    abc4: 97fff58e     	bl	0x81fc <.text+0x1fc>
    abc8: aa0003f3     	mov	x19, x0
    abcc: f90017fb     	str	x27, [sp, #0x28]
    abd0: 385803a8     	ldurb	w8, [x29, #-0x80]
    abd4: 36000108     	tbz	w8, #0x0, 0xabf4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x101c>
    abd8: f85903a0     	ldur	x0, [x29, #-0x70]
    abdc: 14000005     	b	0xabf0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1018>
    abe0: 394143e8     	ldrb	w8, [sp, #0x50]
    abe4: aa0003f3     	mov	x19, x0
    abe8: 36000068     	tbz	w8, #0x0, 0xabf4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x101c>
    abec: f94033e0     	ldr	x0, [sp, #0x60]
    abf0: 94000a40     	bl	0xd4f0 <_ZdlPv@plt>
    abf4: f94017e8     	ldr	x8, [sp, #0x28]
    abf8: f9401508     	ldr	x8, [x8, #0x28]
    abfc: f85f03a9     	ldur	x9, [x29, #-0x10]
    ac00: eb09011f     	cmp	x8, x9
    ac04: 54000061     	b.ne	0xac10 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1038>
    ac08: aa1303e0     	mov	x0, x19
    ac0c: 94000a8d     	bl	0xd640 <_Unwind_Resume@plt>
    ac10: 94000a84     	bl	0xd620 <__stack_chk_fail@plt>

000000000000ac14 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi>:
    ac14: d10183ff     	sub	sp, sp, #0x60
    ac18: a9027bfd     	stp	x29, x30, [sp, #0x20]
    ac1c: f9001bf7     	str	x23, [sp, #0x30]
    ac20: a90457f6     	stp	x22, x21, [sp, #0x40]
    ac24: a9054ff4     	stp	x20, x19, [sp, #0x50]
    ac28: 910083fd     	add	x29, sp, #0x20
    ac2c: d53bd056     	mrs	x22, TPIDR_EL0
    ac30: f94016c8     	ldr	x8, [x22, #0x28]
    ac34: f81f83a8     	stur	x8, [x29, #-0x8]
    ac38: b40004e1     	cbz	x1, 0xacd4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xc0>
    ac3c: d503201f     	nop
    ac40: 10011d88     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    ac44: aa0203f3     	mov	x19, x2
    ac48: aa0103f4     	mov	x20, x1
    ac4c: eb08003f     	cmp	x1, x8
    ac50: 54000460     	b.eq	0xacdc <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xc8>
    ac54: d503201f     	nop
    ac58: 10011cc8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    ac5c: aa0003f5     	mov	x21, x0
    ac60: cb080288     	sub	x8, x20, x8
    ac64: 52800089     	mov	w9, #0x4                // =4
    ac68: aa0303f7     	mov	x23, x3
    ac6c: 93c80908     	ror	x8, x8, #0x2
    ac70: a900a7e3     	stp	x3, x9, [sp, #0x8]
    ac74: f100111f     	cmp	x8, #0x4
    ac78: 540008e2     	b.hs	0xad94 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x180>
    ac7c: 910023e2     	add	x2, sp, #0x8
    ac80: aa1303e0     	mov	x0, x19
    ac84: 529fffa1     	mov	w1, #0xfffd             // =65533
    ac88: 52800203     	mov	w3, #0x10               // =16
    ac8c: d63f0280     	blr	x20
    ac90: aa1703e3     	mov	x3, x23
    ac94: 340002e0     	cbz	w0, 0xacf0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xdc>
    ac98: aa1503e0     	mov	x0, x21
    ac9c: aa1403e1     	mov	x1, x20
    aca0: aa1303e2     	mov	x2, x19
    aca4: 9400093b     	bl	0xd190 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi@plt>
    aca8: 34000600     	cbz	w0, 0xad68 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x154>
    acac: 2a0003f3     	mov	w19, w0
    acb0: 90ffffc1     	adrp	x1, 0x2000
    acb4: 91351c21     	add	x1, x1, #0xd47
    acb8: 90ffffc2     	adrp	x2, 0x2000
    acbc: 913dd042     	add	x2, x2, #0xf74
    acc0: 528000c0     	mov	w0, #0x6                // =6
    acc4: 2a1303e3     	mov	w3, w19
    acc8: 94000906     	bl	0xd0e0 <__android_log_print@plt>
    accc: 2a1303e0     	mov	w0, w19
    acd0: 14000026     	b	0xad68 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x154>
    acd4: 12800008     	mov	w8, #-0x1               // =-1
    acd8: 14000003     	b	0xace4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0xd0>
    acdc: b4000293     	cbz	x19, 0xad2c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x118>
    ace0: b9400268     	ldr	w8, [x19]
    ace4: 2a1f03e0     	mov	w0, wzr
    ace8: b9000068     	str	w8, [x3]
    acec: 1400001f     	b	0xad68 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x154>
    acf0: b9400060     	ldr	w0, [x3]
    acf4: 37fffd20     	tbnz	w0, #0x1f, 0xac98 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x84>
    acf8: 528c4001     	mov	w1, #0x6200             // =25088
    acfc: 928000e8     	mov	x8, #-0x8               // =-8
    ad00: 910023e2     	add	x2, sp, #0x8
    ad04: 72a80101     	movk	w1, #0x4008, lsl #16
    ad08: f90007e8     	str	x8, [sp, #0x8]
    ad0c: 94000959     	bl	0xd270 <ioctl@plt>
    ad10: 340001c0     	cbz	w0, 0xad48 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x134>
    ad14: 9400095b     	bl	0xd280 <__errno@plt>
    ad18: b9400008     	ldr	w8, [x0]
    ad1c: 7100591f     	cmp	w8, #0x16
    ad20: 54000141     	b.ne	0xad48 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x134>
    ad24: 2a1f03e0     	mov	w0, wzr
    ad28: 14000010     	b	0xad68 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x154>
    ad2c: 90ffffc1     	adrp	x1, 0x2000
    ad30: 91351c21     	add	x1, x1, #0xd47
    ad34: 90ffffc2     	adrp	x2, 0x2000
    ad38: 91334c42     	add	x2, x2, #0xcd3
    ad3c: 528000c0     	mov	w0, #0x6                // =6
    ad40: 2a1f03e3     	mov	w3, wzr
    ad44: 14000007     	b	0xad60 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x14c>
    ad48: b94002e3     	ldr	w3, [x23]
    ad4c: 90ffffc1     	adrp	x1, 0x2000
    ad50: 91351c21     	add	x1, x1, #0xd47
    ad54: 90ffffc2     	adrp	x2, 0x2000
    ad58: 91308442     	add	x2, x2, #0xc21
    ad5c: 528000c0     	mov	w0, #0x6                // =6
    ad60: 940008e0     	bl	0xd0e0 <__android_log_print@plt>
    ad64: 12800b60     	mov	w0, #-0x5c              // =-92
    ad68: f94016c8     	ldr	x8, [x22, #0x28]
    ad6c: f85f83a9     	ldur	x9, [x29, #-0x8]
    ad70: eb09011f     	cmp	x8, x9
    ad74: 540000e1     	b.ne	0xad90 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x17c>
    ad78: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    ad7c: f9401bf7     	ldr	x23, [sp, #0x30]
    ad80: a94457f6     	ldp	x22, x21, [sp, #0x40]
    ad84: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    ad88: 910183ff     	add	sp, sp, #0x60
    ad8c: d65f03c0     	ret
    ad90: 94000a24     	bl	0xd620 <__stack_chk_fail@plt>
    ad94: d2955a80     	mov	x0, #0xaad4             // =43732
    ad98: aa1403e1     	mov	x1, x20
    ad9c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    ada0: f2c518a0     	movk	x0, #0x28c5, lsl #32
    ada4: f2e4cac0     	movk	x0, #0x2656, lsl #48
    ada8: 940008f6     	bl	0xd180 <__cfi_slowpath@plt>
    adac: 17ffffb4     	b	0xac7c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x68>
    adb0: d10443ff     	sub	sp, sp, #0x110
    adb4: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    adb8: a9104ffc     	stp	x28, x19, [sp, #0x100]
    adbc: 9103c3fd     	add	x29, sp, #0xf0
    adc0: a93917a4     	stp	x4, x5, [x29, #-0x70]
    adc4: d101c3a9     	sub	x9, x29, #0x70
    adc8: 910003ea     	mov	x10, sp
    adcc: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    add0: 91008129     	add	x9, x9, #0x20
    add4: 90ffffc2     	adrp	x2, 0x2000
    add8: 912ed442     	add	x2, x2, #0xbb5
    addc: ad0007e0     	stp	q0, q1, [sp]
    ade0: 6f00e400     	movi	v0.2d, #0000000000000000
    ade4: ad010fe2     	stp	q2, q3, [sp, #0x20]
    ade8: d10143a3     	sub	x3, x29, #0x50
    adec: 52800c81     	mov	w1, #0x64               // =100
    adf0: ad0217e4     	stp	q4, q5, [sp, #0x40]
    adf4: ad031fe6     	stp	q6, q7, [sp, #0x60]
    adf8: d53bd053     	mrs	x19, TPIDR_EL0
    adfc: f9401668     	ldr	x8, [x19, #0x28]
    ae00: f81f83a8     	stur	x8, [x29, #-0x8]
    ae04: 910083a8     	add	x8, x29, #0x20
    ae08: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    ae0c: a93d27a8     	stp	x8, x9, [x29, #-0x30]
    ae10: 928003e9     	mov	x9, #-0x20              // =-32
    ae14: 91020148     	add	x8, x10, #0x80
    ae18: f2dff009     	movk	x9, #0xff80, lsl #32
    ae1c: a93e27a8     	stp	x8, x9, [x29, #-0x20]
    ae20: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    ae24: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    ae28: 94000a02     	bl	0xd630 <vsnprintf@plt>
    ae2c: f9401668     	ldr	x8, [x19, #0x28]
    ae30: f85f83a9     	ldur	x9, [x29, #-0x8]
    ae34: eb09011f     	cmp	x8, x9
    ae38: 540000a1     	b.ne	0xae4c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x238>
    ae3c: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    ae40: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    ae44: 910443ff     	add	sp, sp, #0x110
    ae48: d65f03c0     	ret
    ae4c: 940009f5     	bl	0xd620 <__stack_chk_fail@plt>
    ae50: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    ae54: a90157f6     	stp	x22, x21, [sp, #0x10]
    ae58: a9024ff4     	stp	x20, x19, [sp, #0x20]
    ae5c: 910003fd     	mov	x29, sp
    ae60: aa0203f3     	mov	x19, x2
    ae64: f100585f     	cmp	x2, #0x16
    ae68: 54000088     	b.hi	0xae78 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x264>
    ae6c: 531f7a68     	lsl	w8, w19, #1
    ae70: 38001408     	strb	w8, [x0], #0x1
    ae74: 1400000c     	b	0xaea4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x290>
    ae78: b100427f     	cmn	x19, #0x10
    ae7c: 540001e2     	b.hs	0xaeb8 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2a4>
    ae80: b2400e76     	orr	x22, x19, #0xf
    ae84: aa0003f5     	mov	x21, x0
    ae88: aa0103f4     	mov	x20, x1
    ae8c: 910006c0     	add	x0, x22, #0x1
    ae90: 94000994     	bl	0xd4e0 <_Znwm@plt>
    ae94: 91000ac8     	add	x8, x22, #0x2
    ae98: aa1403e1     	mov	x1, x20
    ae9c: a90082b3     	stp	x19, x0, [x21, #0x8]
    aea0: f90002a8     	str	x8, [x21]
    aea4: 91000662     	add	x2, x19, #0x1
    aea8: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    aeac: a94157f6     	ldp	x22, x21, [sp, #0x10]
    aeb0: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    aeb4: 140009d7     	b	0xd610 <memmove@plt>
    aeb8: 94000001     	bl	0xaebc <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2a8>
    aebc: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    aec0: 910003fd     	mov	x29, sp
    aec4: b0ffffc0     	adrp	x0, 0x3000
    aec8: 91003800     	add	x0, x0, #0xe
    aecc: 97fffa09     	bl	0x96f0 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x340>
    aed0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    aed4: 910003fd     	mov	x29, sp
    aed8: 94000962     	bl	0xd460 <__cxa_begin_catch@plt>
    aedc: 94000965     	bl	0xd470 <_ZSt9terminatev@plt>
    aee0: a9bb7bfd     	stp	x29, x30, [sp, #-0x50]!
    aee4: f9000bf9     	str	x25, [sp, #0x10]
    aee8: a9025ff8     	stp	x24, x23, [sp, #0x20]
    aeec: a90357f6     	stp	x22, x21, [sp, #0x30]
    aef0: a9044ff4     	stp	x20, x19, [sp, #0x40]
    aef4: 910003fd     	mov	x29, sp
    aef8: a9412015     	ldp	x21, x8, [x0, #0x10]
    aefc: eb0802bf     	cmp	x21, x8
    af00: aa1503eb     	mov	x11, x21
    af04: 54000c41     	b.ne	0xb08c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x478>
    af08: a9404c14     	ldp	x20, x19, [x0]
    af0c: eb140268     	subs	x8, x19, x20
    af10: 54000349     	b.ls	0xaf78 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x364>
    af14: 9343fd08     	asr	x8, x8, #3
    af18: b100051f     	cmn	x8, #0x1
    af1c: 91000909     	add	x9, x8, #0x2
    af20: 9a88b528     	csinc	x8, x9, x8, lt
    af24: eb1302b5     	subs	x21, x21, x19
    af28: 9341fd16     	asr	x22, x8, #1
    af2c: cb160e74     	sub	x20, x19, x22, lsl #3
    af30: 540001a0     	b.eq	0xaf64 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x350>
    af34: b7f80c35     	tbnz	x21, #0x3f, 0xb0b8 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x4a4>
    af38: d10022a8     	sub	x8, x21, #0x8
    af3c: b1002102     	adds	x2, x8, #0x8
    af40: 54000be2     	b.hs	0xb0bc <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x4a8>
    af44: aa0103f7     	mov	x23, x1
    af48: aa0003f8     	mov	x24, x0
    af4c: aa1403e0     	mov	x0, x20
    af50: aa1303e1     	mov	x1, x19
    af54: 940009af     	bl	0xd610 <memmove@plt>
    af58: f9400713     	ldr	x19, [x24, #0x8]
    af5c: aa1803e0     	mov	x0, x24
    af60: aa1703e1     	mov	x1, x23
    af64: cb1603e8     	neg	x8, x22
    af68: 8b15028b     	add	x11, x20, x21
    af6c: 8b080e68     	add	x8, x19, x8, lsl #3
    af70: a900ac08     	stp	x8, x11, [x0, #0x8]
    af74: 14000046     	b	0xb08c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x478>
    af78: eb1402a8     	subs	x8, x21, x20
    af7c: 540009e4     	b.mi	0xb0b8 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x4a4>
    af80: d342fd08     	lsr	x8, x8, #2
    af84: 9a9f1517     	csinc	x23, x8, xzr, ne
    af88: d342fef6     	lsr	x22, x23, #2
    af8c: b4000157     	cbz	x23, 0xafb4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x3a0>
    af90: d37df2e8     	lsl	x8, x23, #3
    af94: aa0003f8     	mov	x24, x0
    af98: aa0103f9     	mov	x25, x1
    af9c: aa0803e0     	mov	x0, x8
    afa0: 94000950     	bl	0xd4e0 <_Znwm@plt>
    afa4: aa1903e1     	mov	x1, x25
    afa8: aa0003e8     	mov	x8, x0
    afac: aa1803e0     	mov	x0, x24
    afb0: 14000002     	b	0xafb8 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x3a4>
    afb4: aa1f03e8     	mov	x8, xzr
    afb8: 8b160d09     	add	x9, x8, x22, lsl #3
    afbc: 8b170d0a     	add	x10, x8, x23, lsl #3
    afc0: eb1302ac     	subs	x12, x21, x19
    afc4: 540000c0     	b.eq	0xafdc <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x3c8>
    afc8: d100218d     	sub	x13, x12, #0x8
    afcc: f100e1bf     	cmp	x13, #0x38
    afd0: 540000a2     	b.hs	0xafe4 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x3d0>
    afd4: aa0903eb     	mov	x11, x9
    afd8: 1400001b     	b	0xb044 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x430>
    afdc: aa0903eb     	mov	x11, x9
    afe0: 1400001f     	b	0xb05c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x448>
    afe4: d37df2cb     	lsl	x11, x22, #3
    afe8: 8b080170     	add	x16, x11, x8
    afec: cb13020b     	sub	x11, x16, x19
    aff0: f100817f     	cmp	x11, #0x20
    aff4: aa0903eb     	mov	x11, x9
    aff8: 54000263     	b.lo	0xb044 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x430>
    affc: d343fdab     	lsr	x11, x13, #3
    b000: 91004210     	add	x16, x16, #0x10
    b004: 91004271     	add	x17, x19, #0x10
    b008: 9100056d     	add	x13, x11, #0x1
    b00c: 927eedae     	and	x14, x13, #0x3ffffffffffffffc
    b010: d37df1cb     	lsl	x11, x14, #3
    b014: aa0e03e2     	mov	x2, x14
    b018: 8b0b026f     	add	x15, x19, x11
    b01c: 8b0b012b     	add	x11, x9, x11
    b020: ad7f8620     	ldp	q0, q1, [x17, #-0x10]
    b024: f1001042     	subs	x2, x2, #0x4
    b028: 91008231     	add	x17, x17, #0x20
    b02c: ad3f8600     	stp	q0, q1, [x16, #-0x10]
    b030: 91008210     	add	x16, x16, #0x20
    b034: 54ffff61     	b.ne	0xb020 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x40c>
    b038: eb0e01bf     	cmp	x13, x14
    b03c: aa0f03f3     	mov	x19, x15
    b040: 540000c0     	b.eq	0xb058 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x444>
    b044: 8b0c012c     	add	x12, x9, x12
    b048: f840866d     	ldr	x13, [x19], #0x8
    b04c: f800856d     	str	x13, [x11], #0x8
    b050: eb0c017f     	cmp	x11, x12
    b054: 54ffffa1     	b.ne	0xb048 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x434>
    b058: f9400014     	ldr	x20, [x0]
    b05c: a9002408     	stp	x8, x9, [x0]
    b060: a901280b     	stp	x11, x10, [x0, #0x10]
    b064: b4000154     	cbz	x20, 0xb08c <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x478>
    b068: eb1402bf     	cmp	x21, x20
    b06c: 54000264     	b.mi	0xb0b8 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x4a4>
    b070: aa0003f6     	mov	x22, x0
    b074: aa1403e0     	mov	x0, x20
    b078: aa0103f3     	mov	x19, x1
    b07c: 9400091d     	bl	0xd4f0 <_ZdlPv@plt>
    b080: f9400acb     	ldr	x11, [x22, #0x10]
    b084: aa1603e0     	mov	x0, x22
    b088: aa1303e1     	mov	x1, x19
    b08c: f9400028     	ldr	x8, [x1]
    b090: f9000168     	str	x8, [x11]
    b094: f9400808     	ldr	x8, [x0, #0x10]
    b098: 91002108     	add	x8, x8, #0x8
    b09c: f9000808     	str	x8, [x0, #0x10]
    b0a0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    b0a4: f9400bf9     	ldr	x25, [sp, #0x10]
    b0a8: a94357f6     	ldp	x22, x21, [sp, #0x30]
    b0ac: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    b0b0: a8c57bfd     	ldp	x29, x30, [sp], #0x50
    b0b4: d65f03c0     	ret
    b0b8: 97fff451     	bl	0x81fc <.text+0x1fc>
    b0bc: 97fff41c     	bl	0x812c <.text+0x12c>
    b0c0: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b0c4: 910003fd     	mov	x29, sp
    b0c8: 52800100     	mov	w0, #0x8                // =8
    b0cc: 940008d9     	bl	0xd430 <__cxa_allocate_exception@plt>
    b0d0: b0000028     	adrp	x8, 0x10000
    b0d4: b0000021     	adrp	x1, 0x10000
    b0d8: b0000022     	adrp	x2, 0x10000
    b0dc: f941d108     	ldr	x8, [x8, #0x3a0]
    b0e0: 91004108     	add	x8, x8, #0x10
    b0e4: f9000008     	str	x8, [x0]
    b0e8: f941bc21     	ldr	x1, [x1, #0x378]
    b0ec: f941c842     	ldr	x2, [x2, #0x390]
    b0f0: 940008d4     	bl	0xd440 <__cxa_throw@plt>

000000000000b0f4 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg>:
    b0f4: d10143ff     	sub	sp, sp, #0x50
    b0f8: a9017bfd     	stp	x29, x30, [sp, #0x10]
    b0fc: a9025ff8     	stp	x24, x23, [sp, #0x20]
    b100: a90357f6     	stp	x22, x21, [sp, #0x30]
    b104: a9044ff4     	stp	x20, x19, [sp, #0x40]
    b108: 910043fd     	add	x29, sp, #0x10
    b10c: b9400c2a     	ldr	w10, [x1, #0xc]
    b110: f9401828     	ldr	x8, [x1, #0x30]
    b114: aa0203f4     	mov	x20, x2
    b118: aa0103f3     	mov	x19, x1
    b11c: aa0003f5     	mov	x21, x0
    b120: 72000d5f     	tst	w10, #0xf
    b124: 54000200     	b.eq	0xb164 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x70>
    b128: aa1f03eb     	mov	x11, xzr
    b12c: aa0803ec     	mov	x12, x8
    b130: aa1403ed     	mov	x13, x20
    b134: f9400189     	ldr	x9, [x12]
    b138: 9100056b     	add	x11, x11, #0x1
    b13c: f90001a9     	str	x9, [x13]
    b140: f9400589     	ldr	x9, [x12, #0x8]
    b144: 9100618c     	add	x12, x12, #0x18
    b148: f90005a9     	str	x9, [x13, #0x8]
    b14c: 910041ad     	add	x13, x13, #0x10
    b150: b9400e6a     	ldr	w10, [x19, #0xc]
    b154: 92400d49     	and	x9, x10, #0xf
    b158: eb09017f     	cmp	x11, x9
    b15c: 54fffec3     	b.lo	0xb134 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x40>
    b160: 14000002     	b	0xb168 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x74>
    b164: aa1f03e9     	mov	x9, xzr
    b168: 53041d4b     	ubfx	w11, w10, #4, #4
    b16c: 12000d4c     	and	w12, w10, #0xf
    b170: 0b0c0177     	add	w23, w11, w12
    b174: eb17013f     	cmp	x9, x23
    b178: 54000222     	b.hs	0xb1bc <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0xc8>
    b17c: 5280030a     	mov	w10, #0x18              // =24
    b180: 8b09128b     	add	x11, x20, x9, lsl #4
    b184: 9baa212a     	umaddl	x10, w9, w10, x8
    b188: 9100216b     	add	x11, x11, #0x8
    b18c: 9100214c     	add	x12, x10, #0x8
    b190: f85f818a     	ldur	x10, [x12, #-0x8]
    b194: 91000529     	add	x9, x9, #0x1
    b198: f81f816a     	stur	x10, [x11, #-0x8]
    b19c: f841858a     	ldr	x10, [x12], #0x18
    b1a0: f801056a     	str	x10, [x11], #0x10
    b1a4: b9400e6a     	ldr	w10, [x19, #0xc]
    b1a8: 53041d4d     	ubfx	w13, w10, #4, #4
    b1ac: 12000d4e     	and	w14, w10, #0xf
    b1b0: 0b0e01b7     	add	w23, w13, w14
    b1b4: eb17013f     	cmp	x9, x23
    b1b8: 54fffec3     	b.lo	0xb190 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x9c>
    b1bc: 53041d49     	ubfx	w9, w10, #4, #4
    b1c0: 12000d4b     	and	w11, w10, #0xf
    b1c4: 53082d4a     	ubfx	w10, w10, #8, #4
    b1c8: 0b0b0129     	add	w9, w9, w11
    b1cc: 0b0a0129     	add	w9, w9, w10
    b1d0: eb0902ff     	cmp	x23, x9
    b1d4: 54000262     	b.hs	0xb220 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x12c>
    b1d8: 52800309     	mov	w9, #0x18               // =24
    b1dc: 8b171296     	add	x22, x20, x23, lsl #4
    b1e0: 9ba922f8     	umaddl	x24, w23, w9, x8
    b1e4: b8418701     	ldr	w1, [x24], #0x18
    b1e8: aa1503e0     	mov	x0, x21
    b1ec: aa1603e2     	mov	x2, x22
    b1f0: 940007f8     	bl	0xd1d0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>
    b1f4: 350001a0     	cbnz	w0, 0xb228 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x134>
    b1f8: b9400e68     	ldr	w8, [x19, #0xc]
    b1fc: 910006f7     	add	x23, x23, #0x1
    b200: 910042d6     	add	x22, x22, #0x10
    b204: 53041d09     	ubfx	w9, w8, #4, #4
    b208: 12000d0a     	and	w10, w8, #0xf
    b20c: 53082d08     	ubfx	w8, w8, #8, #4
    b210: 0b0a0129     	add	w9, w9, w10
    b214: 0b080128     	add	w8, w9, w8
    b218: eb0802ff     	cmp	x23, x8
    b21c: 54fffe43     	b.lo	0xb1e4 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0xf0>
    b220: 2a1f03e0     	mov	w0, wzr
    b224: 1400002b     	b	0xb2d0 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1dc>
    b228: b9400e68     	ldr	w8, [x19, #0xc]
    b22c: 72180d1f     	tst	w8, #0xf00
    b230: 540004e0     	b.eq	0xb2cc <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1d8>
    b234: 53041d09     	ubfx	w9, w8, #4, #4
    b238: 12000d08     	and	w8, w8, #0xf
    b23c: d503201f     	nop
    b240: 1000ed98     	adr	x24, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    b244: 0b080136     	add	w22, w9, w8
    b248: 8b365297     	add	x23, x20, w22, uxtw #4
    b24c: d2955a94     	mov	x20, #0xaad4            // =43732
    b250: f2bcf894     	movk	x20, #0xe7c4, lsl #16
    b254: f2c518b4     	movk	x20, #0x28c5, lsl #32
    b258: f2e4cad4     	movk	x20, #0x2656, lsl #48
    b25c: 1400000f     	b	0xb298 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1a4>
    b260: 529fffe1     	mov	w1, #0xffff             // =65535
    b264: aa1f03e2     	mov	x2, xzr
    b268: 2a1f03e3     	mov	w3, wzr
    b26c: d63f02a0     	blr	x21
    b270: a8817eff     	stp	xzr, xzr, [x23], #0x10
    b274: 910006d6     	add	x22, x22, #0x1
    b278: b9400e68     	ldr	w8, [x19, #0xc]
    b27c: 53041d09     	ubfx	w9, w8, #4, #4
    b280: 12000d0a     	and	w10, w8, #0xf
    b284: 53082d08     	ubfx	w8, w8, #8, #4
    b288: 0b0a0129     	add	w9, w9, w10
    b28c: 0b080128     	add	w8, w9, w8
    b290: eb0802df     	cmp	x22, x8
    b294: 540001c2     	b.hs	0xb2cc <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x1d8>
    b298: f94002f5     	ldr	x21, [x23]
    b29c: b4fffeb5     	cbz	x21, 0xb270 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x17c>
    b2a0: cb1802a8     	sub	x8, x21, x24
    b2a4: f94006e0     	ldr	x0, [x23, #0x8]
    b2a8: 93c80908     	ror	x8, x8, #0x2
    b2ac: f100111f     	cmp	x8, #0x4
    b2b0: 54fffd83     	b.lo	0xb260 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x16c>
    b2b4: f90007e0     	str	x0, [sp, #0x8]
    b2b8: aa1403e0     	mov	x0, x20
    b2bc: aa1503e1     	mov	x1, x21
    b2c0: 940007b0     	bl	0xd180 <__cfi_slowpath@plt>
    b2c4: f94007e0     	ldr	x0, [sp, #0x8]
    b2c8: 17ffffe6     	b	0xb260 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg+0x16c>
    b2cc: 12800b60     	mov	w0, #-0x5c              // =-92
    b2d0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    b2d4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    b2d8: a9425ff8     	ldp	x24, x23, [sp, #0x20]
    b2dc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    b2e0: 910143ff     	add	sp, sp, #0x50
    b2e4: d65f03c0     	ret

000000000000b2e8 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg>:
    b2e8: d10243ff     	sub	sp, sp, #0x90
    b2ec: a9037bfd     	stp	x29, x30, [sp, #0x30]
    b2f0: a9046ffc     	stp	x28, x27, [sp, #0x40]
    b2f4: a90567fa     	stp	x26, x25, [sp, #0x50]
    b2f8: a9065ff8     	stp	x24, x23, [sp, #0x60]
    b2fc: a90757f6     	stp	x22, x21, [sp, #0x70]
    b300: a9084ff4     	stp	x20, x19, [sp, #0x80]
    b304: 9100c3fd     	add	x29, sp, #0x30
    b308: d53bd04e     	mrs	x14, TPIDR_EL0
    b30c: aa0103f3     	mov	x19, x1
    b310: aa0003f4     	mov	x20, x0
    b314: f94015c8     	ldr	x8, [x14, #0x28]
    b318: f81f83a8     	stur	x8, [x29, #-0x8]
    b31c: b9400c29     	ldr	w9, [x1, #0xc]
    b320: f940182f     	ldr	x15, [x1, #0x30]
    b324: 53041d2a     	ubfx	w10, w9, #4, #4
    b328: 92400d28     	and	x8, x9, #0xf
    b32c: 3400020a     	cbz	w10, 0xb36c <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x84>
    b330: 52800309     	mov	w9, #0x18               // =24
    b334: 8b08104a     	add	x10, x2, x8, lsl #4
    b338: 9ba93d09     	umaddl	x9, w8, w9, x15
    b33c: 9100214c     	add	x12, x10, #0x8
    b340: 9100212b     	add	x11, x9, #0x8
    b344: f8410589     	ldr	x9, [x12], #0x10
    b348: 91000508     	add	x8, x8, #0x1
    b34c: f8018569     	str	x9, [x11], #0x18
    b350: b9400e69     	ldr	w9, [x19, #0xc]
    b354: 53041d2a     	ubfx	w10, w9, #4, #4
    b358: 12000d2d     	and	w13, w9, #0xf
    b35c: 0b0d014a     	add	w10, w10, w13
    b360: eb0a011f     	cmp	x8, x10
    b364: 54ffff03     	b.lo	0xb344 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x5c>
    b368: 14000002     	b	0xb370 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x88>
    b36c: 0b08014a     	add	w10, w10, w8
    b370: 53082d28     	ubfx	w8, w9, #8, #4
    b374: 53041d2b     	ubfx	w11, w9, #4, #4
    b378: 530c3d2c     	ubfx	w12, w9, #12, #4
    b37c: 12000d29     	and	w9, w9, #0xf
    b380: 0b090169     	add	w9, w11, w9
    b384: 0b0c010b     	add	w11, w8, w12
    b388: 0b08015c     	add	w28, w10, w8
    b38c: 0b0b0128     	add	w8, w9, w11
    b390: 6b08039f     	cmp	w28, w8
    b394: 54000a02     	b.hs	0xb4d4 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1ec>
    b398: 52800308     	mov	w8, #0x18               // =24
    b39c: 8b3c5049     	add	x9, x2, w28, uxtw #4
    b3a0: 2a1f03f5     	mov	w21, wzr
    b3a4: 9ba83f88     	umaddl	x8, w28, w8, x15
    b3a8: 9100e29a     	add	x26, x20, #0x38
    b3ac: 928000fb     	mov	x27, #-0x8              // =-8
    b3b0: 91002137     	add	x23, x9, #0x8
    b3b4: a900bbef     	stp	x15, x14, [sp, #0x8]
    b3b8: 91002118     	add	x24, x8, #0x8
    b3bc: 1400000f     	b	0xb3f8 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x110>
    b3c0: 2a150335     	orr	w21, w25, w21
    b3c4: b9400e68     	ldr	w8, [x19, #0xc]
    b3c8: 9100079c     	add	x28, x28, #0x1
    b3cc: 910042f7     	add	x23, x23, #0x10
    b3d0: 91006318     	add	x24, x24, #0x18
    b3d4: 53041d09     	ubfx	w9, w8, #4, #4
    b3d8: 12000d0b     	and	w11, w8, #0xf
    b3dc: 53082d0a     	ubfx	w10, w8, #8, #4
    b3e0: 0b0b012c     	add	w12, w9, w11
    b3e4: 530c3d0b     	ubfx	w11, w8, #12, #4
    b3e8: 0b0a0199     	add	w25, w12, w10
    b3ec: 0b0b032c     	add	w12, w25, w11
    b3f0: eb0c039f     	cmp	x28, x12
    b3f4: 54000742     	b.hs	0xb4dc <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1f4>
    b3f8: a97f8ae1     	ldp	x1, x2, [x23, #-0x8]
    b3fc: d10053a3     	sub	x3, x29, #0x14
    b400: aa1403e0     	mov	x0, x20
    b404: b81ec3bf     	stur	wzr, [x29, #-0x14]
    b408: 94000776     	bl	0xd1e0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>
    b40c: 2a0003f9     	mov	w25, w0
    b410: b89ec3a0     	ldursw	x0, [x29, #-0x14]
    b414: 528c4001     	mov	w1, #0x6200             // =25088
    b418: d10043a2     	sub	x2, x29, #0x10
    b41c: 72a80101     	movk	w1, #0x4008, lsl #16
    b420: f81f8300     	stur	x0, [x24, #-0x8]
    b424: b9801288     	ldrsw	x8, [x20, #0x10]
    b428: f9000308     	str	x8, [x24]
    b42c: f81f03bb     	stur	x27, [x29, #-0x10]
    b430: 94000790     	bl	0xd270 <ioctl@plt>
    b434: 34fffc60     	cbz	w0, 0xb3c0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0xd8>
    b438: 94000792     	bl	0xd280 <__errno@plt>
    b43c: b9400008     	ldr	w8, [x0]
    b440: 7100591f     	cmp	w8, #0x16
    b444: 54fffbe1     	b.ne	0xb3c0 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0xd8>
    b448: a97fe6f6     	ldp	x22, x25, [x23, #-0x8]
    b44c: 9103c280     	add	x0, x20, #0xf0
    b450: b85ec3b5     	ldur	w21, [x29, #-0x14]
    b454: 9400077f     	bl	0xd250 <pthread_mutex_lock@plt>
    b458: b0000008     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    b45c: 913fe108     	add	x8, x8, #0xff8
    b460: eb0802df     	cmp	x22, x8
    b464: 54000121     	b.ne	0xb488 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a0>
    b468: b4000119     	cbz	x25, 0xb488 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1a0>
    b46c: f9402288     	ldr	x8, [x20, #0x40]
    b470: 9103c280     	add	x0, x20, #0xf0
    b474: a900233a     	stp	x26, x8, [x25]
    b478: f9000119     	str	x25, [x8]
    b47c: f9002299     	str	x25, [x20, #0x40]
    b480: 94000778     	bl	0xd260 <pthread_mutex_unlock@plt>
    b484: 14000012     	b	0xb4cc <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x1e4>
    b488: f0ffffb6     	adrp	x22, 0x2000
    b48c: 91351ed6     	add	x22, x22, #0xd47
    b490: 528000c0     	mov	w0, #0x6                // =6
    b494: aa1603e1     	mov	x1, x22
    b498: f0ffffa2     	adrp	x2, 0x2000
    b49c: 913d4842     	add	x2, x2, #0xf52
    b4a0: 2a1503e3     	mov	w3, w21
    b4a4: 9400070f     	bl	0xd0e0 <__android_log_print@plt>
    b4a8: 9103c280     	add	x0, x20, #0xf0
    b4ac: 9400076d     	bl	0xd260 <pthread_mutex_unlock@plt>
    b4b0: b85ec3a3     	ldur	w3, [x29, #-0x14]
    b4b4: 528000c0     	mov	w0, #0x6                // =6
    b4b8: aa1603e1     	mov	x1, x22
    b4bc: f0ffffa2     	adrp	x2, 0x2000
    b4c0: 913acc42     	add	x2, x2, #0xeb3
    b4c4: 12800b64     	mov	w4, #-0x5c              // =-92
    b4c8: 94000706     	bl	0xd0e0 <__android_log_print@plt>
    b4cc: 2a1f03f5     	mov	w21, wzr
    b4d0: 17ffffbd     	b	0xb3c4 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0xdc>
    b4d4: 2a1f03f5     	mov	w21, wzr
    b4d8: 1400001f     	b	0xb554 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x26c>
    b4dc: 340003b5     	cbz	w21, 0xb550 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x268>
    b4e0: 12000d0c     	and	w12, w8, #0xf
    b4e4: 0b0b014a     	add	w10, w10, w11
    b4e8: 0b0c0129     	add	w9, w9, w12
    b4ec: 0b0a0129     	add	w9, w9, w10
    b4f0: 6b09033f     	cmp	w25, w9
    b4f4: 540002e2     	b.hs	0xb550 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x268>
    b4f8: 52800309     	mov	w9, #0x18               // =24
    b4fc: f94007ea     	ldr	x10, [sp, #0x8]
    b500: d503201f     	nop
    b504: 9ba92b36     	umaddl	x22, w25, w9, x10
    b508: 1400000b     	b	0xb534 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x24c>
    b50c: 53041d09     	ubfx	w9, w8, #4, #4
    b510: 53082d0a     	ubfx	w10, w8, #8, #4
    b514: 530c3d0b     	ubfx	w11, w8, #12, #4
    b518: 12000d0c     	and	w12, w8, #0xf
    b51c: 91000739     	add	x25, x25, #0x1
    b520: 0b0c0129     	add	w9, w9, w12
    b524: 0b0b014a     	add	w10, w10, w11
    b528: 0b0a0129     	add	w9, w9, w10
    b52c: eb09033f     	cmp	x25, x9
    b530: 54000102     	b.hs	0xb550 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x268>
    b534: f84186c1     	ldr	x1, [x22], #0x18
    b538: b100083f     	cmn	x1, #0x2
    b53c: 54fffe8c     	b.gt	0xb50c <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x224>
    b540: aa1403e0     	mov	x0, x20
    b544: 9400071b     	bl	0xd1b0 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    b548: b9400e68     	ldr	w8, [x19, #0xc]
    b54c: 17fffff0     	b	0xb50c <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x224>
    b550: f9400bee     	ldr	x14, [sp, #0x10]
    b554: f94015c8     	ldr	x8, [x14, #0x28]
    b558: f85f83a9     	ldur	x9, [x29, #-0x8]
    b55c: eb09011f     	cmp	x8, x9
    b560: 54000141     	b.ne	0xb588 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg+0x2a0>
    b564: 2a1503e0     	mov	w0, w21
    b568: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    b56c: a94757f6     	ldp	x22, x21, [sp, #0x70]
    b570: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    b574: a94567fa     	ldp	x26, x25, [sp, #0x50]
    b578: a9446ffc     	ldp	x28, x27, [sp, #0x40]
    b57c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    b580: 910243ff     	add	sp, sp, #0x90
    b584: d65f03c0     	ret
    b588: 94000826     	bl	0xd620 <__stack_chk_fail@plt>

000000000000b58c <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv>:
    b58c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    b590: f9000bf3     	str	x19, [sp, #0x10]
    b594: 910003fd     	mov	x29, sp
    b598: aa0003f3     	mov	x19, x0
    b59c: 91032000     	add	x0, x0, #0xc8
    b5a0: 9400072c     	bl	0xd250 <pthread_mutex_lock@plt>
    b5a4: 3945c268     	ldrb	w8, [x19, #0x170]
    b5a8: 35000128     	cbnz	w8, 0xb5cc <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x40>
    b5ac: 91050260     	add	x0, x19, #0x140
    b5b0: 91032261     	add	x1, x19, #0xc8
    b5b4: 9400073b     	bl	0xd2a0 <pthread_cond_wait@plt>
    b5b8: 3945c268     	ldrb	w8, [x19, #0x170]
    b5bc: 34ffff88     	cbz	w8, 0xb5ac <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x20>
    b5c0: 14000003     	b	0xb5cc <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x40>
    b5c4: 52807d00     	mov	w0, #0x3e8              // =1000
    b5c8: 9400073a     	bl	0xd2b0 <usleep@plt>
    b5cc: b9817668     	ldrsw	x8, [x19, #0x174]
    b5d0: f940be69     	ldr	x9, [x19, #0x178]
    b5d4: eb08013f     	cmp	x9, x8
    b5d8: 54ffff61     	b.ne	0xb5c4 <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x38>
    b5dc: 91032260     	add	x0, x19, #0xc8
    b5e0: f9400bf3     	ldr	x19, [sp, #0x10]
    b5e4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    b5e8: 1400071e     	b	0xd260 <pthread_mutex_unlock@plt>
    b5ec: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    b5f0: 910003fd     	mov	x29, sp
    b5f4: 94000707     	bl	0xd210 <_ZN13MinkCBContext7worker2EPS_@plt>
    b5f8: aa1f03e0     	mov	x0, xzr
    b5fc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    b600: d65f03c0     	ret

000000000000b604 <_ZN13MinkCBContext7worker2EPS_>:
    b604: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    b608: a9016ffc     	stp	x28, x27, [sp, #0x10]
    b60c: a90267fa     	stp	x26, x25, [sp, #0x20]
    b610: a9035ff8     	stp	x24, x23, [sp, #0x30]
    b614: a90457f6     	stp	x22, x21, [sp, #0x40]
    b618: a9054ff4     	stp	x20, x19, [sp, #0x50]
    b61c: 910003fd     	mov	x29, sp
    b620: d11143ff     	sub	sp, sp, #0x450
    b624: d53bd056     	mrs	x22, TPIDR_EL0
    b628: aa0003f3     	mov	x19, x0
    b62c: 2a1f03e1     	mov	w1, wzr
    b630: f94016c8     	ldr	x8, [x22, #0x28]
    b634: 910203e0     	add	x0, sp, #0x80
    b638: f81f03a8     	stur	x8, [x29, #-0x10]
    b63c: 52807808     	mov	w8, #0x3c0              // =960
    b640: 2a0803e2     	mov	w2, w8
    b644: 94000807     	bl	0xd660 <memset@plt>
    b648: 9400071e     	bl	0xd2c0 <pthread_self@plt>
    b64c: 6f00e400     	movi	v0.2d, #0000000000000000
    b650: f9400e75     	ldr	x21, [x19, #0x18]
    b654: 52800028     	mov	w8, #0x1                // =1
    b658: aa0003f4     	mov	x20, x0
    b65c: 52800309     	mov	w9, #0x18               // =24
    b660: 2a0803e1     	mov	w1, w8
    b664: aa1503e0     	mov	x0, x21
    b668: a90657ff     	stp	xzr, x21, [sp, #0x60]
    b66c: ad0203e0     	stp	q0, q0, [sp, #0x40]
    b670: b90057e9     	str	w9, [sp, #0x54]
    b674: 940006a3     	bl	0xd100 <calloc@plt>
    b678: f9003be0     	str	x0, [sp, #0x70]
    b67c: b4001e00     	cbz	x0, 0xba3c <_ZN13MinkCBContext7worker2EPS_+0x438>
    b680: b0000020     	adrp	x0, 0x10000
    b684: f941a801     	ldr	x1, [x0, #0x350]
    b688: 910d4000     	add	x0, x0, #0x350
    b68c: d63f0020     	blr	x1
    b690: 8b0002c0     	add	x0, x22, x0
    b694: 52800021     	mov	w1, #0x1                // =1
    b698: 9400070e     	bl	0xd2d0 <sigsetjmp@plt>
    b69c: 7100041f     	cmp	w0, #0x1
    b6a0: 54002420     	b.eq	0xbb24 <_ZN13MinkCBContext7worker2EPS_+0x520>
    b6a4: 9101e3f5     	add	x21, sp, #0x78
    b6a8: f9003fff     	str	xzr, [sp, #0x78]
    b6ac: aa1503e0     	mov	x0, x21
    b6b0: 9400070c     	bl	0xd2e0 <sigemptyset@plt>
    b6b4: aa1503e0     	mov	x0, x21
    b6b8: 52800141     	mov	w1, #0xa                // =10
    b6bc: 9400070d     	bl	0xd2f0 <sigaddset@plt>
    b6c0: 91046260     	add	x0, x19, #0x118
    b6c4: 940006e3     	bl	0xd250 <pthread_mutex_lock@plt>
    b6c8: b9417668     	ldr	w8, [x19, #0x174]
    b6cc: 31000508     	adds	w8, w8, #0x1
    b6d0: 540023a6     	b.vs	0xbb44 <_ZN13MinkCBContext7worker2EPS_+0x540>
    b6d4: 91046260     	add	x0, x19, #0x118
    b6d8: b9017668     	str	w8, [x19, #0x174]
    b6dc: 940006e1     	bl	0xd260 <pthread_mutex_unlock@plt>
    b6e0: 91024260     	add	x0, x19, #0x90
    b6e4: 94000707     	bl	0xd300 <pthread_rwlock_tryrdlock@plt>
    b6e8: 7100401f     	cmp	w0, #0x10
    b6ec: 54002100     	b.eq	0xbb0c <_ZN13MinkCBContext7worker2EPS_+0x508>
    b6f0: 910203fb     	add	x27, sp, #0x80
    b6f4: 52800036     	mov	w22, #0x1               // =1
    b6f8: f0ffffb7     	adrp	x23, 0x2000
    b6fc: 91351ef7     	add	x23, x23, #0xd47
    b700: 91002369     	add	x9, x27, #0x8
    b704: 9101e3f8     	add	x24, sp, #0x78
    b708: f0ffffb9     	adrp	x25, 0x2000
    b70c: 91341739     	add	x25, x25, #0xd05
    b710: 910103fa     	add	x26, sp, #0x40
    b714: 52807808     	mov	w8, #0x3c0              // =960
    b718: a90227e8     	stp	x8, x9, [sp, #0x20]
    b71c: 14000007     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b720: 52800060     	mov	w0, #0x3                // =3
    b724: aa1703e1     	mov	x1, x23
    b728: f0ffffa2     	adrp	x2, 0x2000
    b72c: 913c6c42     	add	x2, x2, #0xf1b
    b730: aa1403e3     	mov	x3, x20
    b734: 9400066b     	bl	0xd0e0 <__android_log_print@plt>
    b738: 91024260     	add	x0, x19, #0x90
    b73c: 940006f5     	bl	0xd310 <pthread_rwlock_unlock@plt>
    b740: 2a1603e0     	mov	w0, w22
    b744: aa1803e1     	mov	x1, x24
    b748: aa1f03e2     	mov	x2, xzr
    b74c: aa1f03fc     	mov	x28, xzr
    b750: 940006f4     	bl	0xd320 <pthread_sigmask@plt>
    b754: b9401260     	ldr	w0, [x19, #0x10]
    b758: 52930041     	mov	w1, #0x9802             // =38914
    b75c: aa1a03e2     	mov	x2, x26
    b760: 72b80701     	movk	w1, #0xc038, lsl #16
    b764: 940006c3     	bl	0xd270 <ioctl@plt>
    b768: 2a0003f5     	mov	w21, w0
    b76c: 2a1f03e0     	mov	w0, wzr
    b770: aa1803e1     	mov	x1, x24
    b774: aa1f03e2     	mov	x2, xzr
    b778: 940006ea     	bl	0xd320 <pthread_sigmask@plt>
    b77c: 91024260     	add	x0, x19, #0x90
    b780: 940006e0     	bl	0xd300 <pthread_rwlock_tryrdlock@plt>
    b784: 7100401f     	cmp	w0, #0x10
    b788: 54001c20     	b.eq	0xbb0c <_ZN13MinkCBContext7worker2EPS_+0x508>
    b78c: 34000215     	cbz	w21, 0xb7cc <_ZN13MinkCBContext7worker2EPS_+0x1c8>
    b790: b90043ff     	str	wzr, [sp, #0x40]
    b794: 940006bb     	bl	0xd280 <__errno@plt>
    b798: b9400005     	ldr	w5, [x0]
    b79c: 710010bf     	cmp	w5, #0x4
    b7a0: 54fffc00     	b.eq	0xb720 <_ZN13MinkCBContext7worker2EPS_+0x11c>
    b7a4: 71002cbf     	cmp	w5, #0xb
    b7a8: 54001721     	b.ne	0xba8c <_ZN13MinkCBContext7worker2EPS_+0x488>
    b7ac: 52800060     	mov	w0, #0x3                // =3
    b7b0: aa1703e1     	mov	x1, x23
    b7b4: f0ffffa2     	adrp	x2, 0x2000
    b7b8: 913efc42     	add	x2, x2, #0xfbf
    b7bc: aa1403e3     	mov	x3, x20
    b7c0: 52800164     	mov	w4, #0xb                // =11
    b7c4: 94000647     	bl	0xd0e0 <__android_log_print@plt>
    b7c8: 17ffffdc     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b7cc: 794093e8     	ldrh	w8, [sp, #0x48]
    b7d0: b90043f6     	str	w22, [sp, #0x40]
    b7d4: 52003d08     	eor	w8, w8, #0xffff
    b7d8: 350002e8     	cbnz	w8, 0xb834 <_ZN13MinkCBContext7worker2EPS_+0x230>
    b7dc: b94063e0     	ldr	w0, [sp, #0x60]
    b7e0: 528c4001     	mov	w1, #0x6200             // =25088
    b7e4: 928000e8     	mov	x8, #-0x8               // =-8
    b7e8: 72a80101     	movk	w1, #0x4008, lsl #16
    b7ec: 9100c3e2     	add	x2, sp, #0x30
    b7f0: f9001be8     	str	x8, [sp, #0x30]
    b7f4: 9400069f     	bl	0xd270 <ioctl@plt>
    b7f8: 340003a0     	cbz	w0, 0xb86c <_ZN13MinkCBContext7worker2EPS_+0x268>
    b7fc: 940006a1     	bl	0xd280 <__errno@plt>
    b800: b9400008     	ldr	w8, [x0]
    b804: 7100591f     	cmp	w8, #0x16
    b808: 54000321     	b.ne	0xb86c <_ZN13MinkCBContext7worker2EPS_+0x268>
    b80c: b94063e1     	ldr	w1, [sp, #0x60]
    b810: aa1303e0     	mov	x0, x19
    b814: 94000663     	bl	0xd1a0 <_ZN13MinkCBContext16clearLocalMemObjEi@plt>
    b818: 34fff900     	cbz	w0, 0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b81c: f94033e3     	ldr	x3, [sp, #0x60]
    b820: 528000c0     	mov	w0, #0x6                // =6
    b824: aa1703e1     	mov	x1, x23
    b828: aa1903e2     	mov	x2, x25
    b82c: 9400062d     	bl	0xd0e0 <__android_log_print@plt>
    b830: 17ffffc2     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b834: b94063e1     	ldr	w1, [sp, #0x60]
    b838: aa1303e0     	mov	x0, x19
    b83c: 9100c3e2     	add	x2, sp, #0x30
    b840: a9037fff     	stp	xzr, xzr, [sp, #0x30]
    b844: 9400065f     	bl	0xd1c0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>
    b848: b90047e0     	str	w0, [sp, #0x44]
    b84c: 34000180     	cbz	w0, 0xb87c <_ZN13MinkCBContext7worker2EPS_+0x278>
    b850: f94033e3     	ldr	x3, [sp, #0x60]
    b854: 528000c0     	mov	w0, #0x6                // =6
    b858: aa1703e1     	mov	x1, x23
    b85c: f0ffffa2     	adrp	x2, 0x2000
    b860: 913fa442     	add	x2, x2, #0xfe9
    b864: 9400061f     	bl	0xd0e0 <__android_log_print@plt>
    b868: 17ffffb4     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b86c: b94063e1     	ldr	w1, [sp, #0x60]
    b870: aa1303e0     	mov	x0, x19
    b874: 9400064f     	bl	0xd1b0 <_ZN13MinkCBContext13clearLocalObjEi@plt>
    b878: 17ffffb0     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b87c: f94013e2     	ldr	x2, [sp, #0x20]
    b880: 2a1f03e1     	mov	w1, wzr
    b884: aa1b03e0     	mov	x0, x27
    b888: 94000776     	bl	0xd660 <memset@plt>
    b88c: aa1303e0     	mov	x0, x19
    b890: aa1a03e1     	mov	x1, x26
    b894: aa1b03e2     	mov	x2, x27
    b898: 94000656     	bl	0xd1f0 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg@plt>
    b89c: b90047e0     	str	w0, [sp, #0x44]
    b8a0: 34000100     	cbz	w0, 0xb8c0 <_ZN13MinkCBContext7worker2EPS_+0x2bc>
    b8a4: 2a0003e3     	mov	w3, w0
    b8a8: 528000c0     	mov	w0, #0x6                // =6
    b8ac: aa1703e1     	mov	x1, x23
    b8b0: f0ffffa2     	adrp	x2, 0x2000
    b8b4: 912aa442     	add	x2, x2, #0xaa9
    b8b8: 9400060a     	bl	0xd0e0 <__android_log_print@plt>
    b8bc: 17ffff9f     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b8c0: a94367f5     	ldp	x21, x25, [sp, #0x30]
    b8c4: d503201f     	nop
    b8c8: 1000b948     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    b8cc: 294973fb     	ldp	w27, w28, [sp, #0x48]
    b8d0: cb0802a8     	sub	x8, x21, x8
    b8d4: 93c80908     	ror	x8, x8, #0x2
    b8d8: f100111f     	cmp	x8, #0x4
    b8dc: 54000942     	b.hs	0xba04 <_ZN13MinkCBContext7worker2EPS_+0x400>
    b8e0: 2a1b03e1     	mov	w1, w27
    b8e4: 910203fb     	add	x27, sp, #0x80
    b8e8: aa1903e0     	mov	x0, x25
    b8ec: 2a1c03e3     	mov	w3, w28
    b8f0: aa1b03e2     	mov	x2, x27
    b8f4: d63f02a0     	blr	x21
    b8f8: b9404fe8     	ldr	w8, [sp, #0x4c]
    b8fc: b90047e0     	str	w0, [sp, #0x44]
    b900: 72180d1f     	tst	w8, #0xf00
    b904: 540007a0     	b.eq	0xb9f8 <_ZN13MinkCBContext7worker2EPS_+0x3f4>
    b908: 53041d09     	ubfx	w9, w8, #4, #4
    b90c: 12000d08     	and	w8, w8, #0xf
    b910: 0b080128     	add	w8, w9, w8
    b914: f94017e9     	ldr	x9, [sp, #0x28]
    b918: 2a0803fc     	mov	w28, w8
    b91c: 8b285139     	add	x25, x9, w8, uxtw #4
    b920: a97fef35     	ldp	x21, x27, [x25, #-0x8]
    b924: d503201f     	nop
    b928: 1000b648     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    b92c: cb0802a8     	sub	x8, x21, x8
    b930: 93c80908     	ror	x8, x8, #0x2
    b934: f100111f     	cmp	x8, #0x4
    b938: 54000242     	b.hs	0xb980 <_ZN13MinkCBContext7worker2EPS_+0x37c>
    b93c: aa1f03e2     	mov	x2, xzr
    b940: 2a1f03e3     	mov	w3, wzr
    b944: aa1b03e0     	mov	x0, x27
    b948: 529fffe1     	mov	w1, #0xffff             // =65535
    b94c: 91004339     	add	x25, x25, #0x10
    b950: d63f02a0     	blr	x21
    b954: b9404fe8     	ldr	w8, [sp, #0x4c]
    b958: 53041d09     	ubfx	w9, w8, #4, #4
    b95c: 12000d0a     	and	w10, w8, #0xf
    b960: 53082d08     	ubfx	w8, w8, #8, #4
    b964: 0b0a0129     	add	w9, w9, w10
    b968: 9100078a     	add	x10, x28, #0x1
    b96c: 0b080128     	add	w8, w9, w8
    b970: aa0a03fc     	mov	x28, x10
    b974: eb08015f     	cmp	x10, x8
    b978: 54fffd43     	b.lo	0xb920 <_ZN13MinkCBContext7worker2EPS_+0x31c>
    b97c: 14000008     	b	0xb99c <_ZN13MinkCBContext7worker2EPS_+0x398>
    b980: d2955a80     	mov	x0, #0xaad4             // =43732
    b984: aa1503e1     	mov	x1, x21
    b988: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    b98c: f2c518a0     	movk	x0, #0x28c5, lsl #32
    b990: f2e4cac0     	movk	x0, #0x2656, lsl #48
    b994: 940005fb     	bl	0xd180 <__cfi_slowpath@plt>
    b998: 17ffffe9     	b	0xb93c <_ZN13MinkCBContext7worker2EPS_+0x338>
    b99c: b94047e8     	ldr	w8, [sp, #0x44]
    b9a0: 910203fb     	add	x27, sp, #0x80
    b9a4: 350000c8     	cbnz	w8, 0xb9bc <_ZN13MinkCBContext7worker2EPS_+0x3b8>
    b9a8: aa1303e0     	mov	x0, x19
    b9ac: aa1a03e1     	mov	x1, x26
    b9b0: aa1b03e2     	mov	x2, x27
    b9b4: 94000613     	bl	0xd200 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg@plt>
    b9b8: b90047e0     	str	w0, [sp, #0x44]
    b9bc: a94367f5     	ldp	x21, x25, [sp, #0x30]
    b9c0: d503201f     	nop
    b9c4: 1000b168     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    b9c8: cb0802a8     	sub	x8, x21, x8
    b9cc: 93c80908     	ror	x8, x8, #0x2
    b9d0: f100111f     	cmp	x8, #0x4
    b9d4: 54000262     	b.hs	0xba20 <_ZN13MinkCBContext7worker2EPS_+0x41c>
    b9d8: aa1903e0     	mov	x0, x25
    b9dc: aa1f03e2     	mov	x2, xzr
    b9e0: 2a1f03e3     	mov	w3, wzr
    b9e4: 529fffe1     	mov	w1, #0xffff             // =65535
    b9e8: d63f02a0     	blr	x21
    b9ec: f0ffffb9     	adrp	x25, 0x2000
    b9f0: 91341739     	add	x25, x25, #0xd05
    b9f4: 17ffff51     	b	0xb738 <_ZN13MinkCBContext7worker2EPS_+0x134>
    b9f8: 2a0003e8     	mov	w8, w0
    b9fc: 35fffe08     	cbnz	w8, 0xb9bc <_ZN13MinkCBContext7worker2EPS_+0x3b8>
    ba00: 17ffffea     	b	0xb9a8 <_ZN13MinkCBContext7worker2EPS_+0x3a4>
    ba04: d2955a80     	mov	x0, #0xaad4             // =43732
    ba08: aa1503e1     	mov	x1, x21
    ba0c: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    ba10: f2c518a0     	movk	x0, #0x28c5, lsl #32
    ba14: f2e4cac0     	movk	x0, #0x2656, lsl #48
    ba18: 940005da     	bl	0xd180 <__cfi_slowpath@plt>
    ba1c: 17ffffb1     	b	0xb8e0 <_ZN13MinkCBContext7worker2EPS_+0x2dc>
    ba20: d2955a80     	mov	x0, #0xaad4             // =43732
    ba24: aa1503e1     	mov	x1, x21
    ba28: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    ba2c: f2c518a0     	movk	x0, #0x28c5, lsl #32
    ba30: f2e4cac0     	movk	x0, #0x2656, lsl #48
    ba34: 940005d3     	bl	0xd180 <__cfi_slowpath@plt>
    ba38: 17ffffe8     	b	0xb9d8 <_ZN13MinkCBContext7worker2EPS_+0x3d4>
    ba3c: f0ffffa1     	adrp	x1, 0x2000
    ba40: 91351c21     	add	x1, x1, #0xd47
    ba44: 90ffffc2     	adrp	x2, 0x3000
    ba48: 91022842     	add	x2, x2, #0x8a
    ba4c: 528000c0     	mov	w0, #0x6                // =6
    ba50: aa1503e3     	mov	x3, x21
    ba54: 940005a3     	bl	0xd0e0 <__android_log_print@plt>
    ba58: f94016c8     	ldr	x8, [x22, #0x28]
    ba5c: f85f03a9     	ldur	x9, [x29, #-0x10]
    ba60: eb09011f     	cmp	x8, x9
    ba64: 54000721     	b.ne	0xbb48 <_ZN13MinkCBContext7worker2EPS_+0x544>
    ba68: aa1f03e0     	mov	x0, xzr
    ba6c: 911143ff     	add	sp, sp, #0x450
    ba70: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    ba74: a94457f6     	ldp	x22, x21, [sp, #0x40]
    ba78: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    ba7c: a94267fa     	ldp	x26, x25, [sp, #0x20]
    ba80: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    ba84: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    ba88: d65f03c0     	ret
    ba8c: 7101b0bf     	cmp	w5, #0x6c
    ba90: 54000181     	b.ne	0xbac0 <_ZN13MinkCBContext7worker2EPS_+0x4bc>
    ba94: b9401264     	ldr	w4, [x19, #0x10]
    ba98: f0ffffa1     	adrp	x1, 0x2000
    ba9c: 91351c21     	add	x1, x1, #0xd47
    baa0: f0ffffa2     	adrp	x2, 0x2000
    baa4: 912dc442     	add	x2, x2, #0xb71
    baa8: 528000c0     	mov	w0, #0x6                // =6
    baac: aa1403e3     	mov	x3, x20
    bab0: 9400058c     	bl	0xd0e0 <__android_log_print@plt>
    bab4: b9401260     	ldr	w0, [x19, #0x10]
    bab8: 9400061e     	bl	0xd330 <close@plt>
    babc: 14000012     	b	0xbb04 <_ZN13MinkCBContext7worker2EPS_+0x500>
    bac0: a945a3e7     	ldp	x7, x8, [sp, #0x58]
    bac4: 910003ec     	mov	x12, sp
    bac8: 2948abe9     	ldp	w9, w10, [sp, #0x44]
    bacc: b9404feb     	ldr	w11, [sp, #0x4c]
    bad0: 2a1f03e6     	mov	w6, wzr
    bad4: 528000c0     	mov	w0, #0x6                // =6
    bad8: f0ffffa1     	adrp	x1, 0x2000
    badc: 91351c21     	add	x1, x1, #0xd47
    bae0: f0ffffa2     	adrp	x2, 0x2000
    bae4: 91377042     	add	x2, x2, #0xddc
    bae8: aa1403e3     	mov	x3, x20
    baec: 2a1503e4     	mov	w4, w21
    baf0: b900198b     	str	w11, [x12, #0x18]
    baf4: b900118a     	str	w10, [x12, #0x10]
    baf8: f9000588     	str	x8, [x12, #0x8]
    bafc: b9000189     	str	w9, [x12]
    bb00: 94000578     	bl	0xd0e0 <__android_log_print@plt>
    bb04: 91024260     	add	x0, x19, #0x90
    bb08: 94000602     	bl	0xd310 <pthread_rwlock_unlock@plt>
    bb0c: aa1f03e2     	mov	x2, xzr
    bb10: 9101e3e1     	add	x1, sp, #0x78
    bb14: 52800020     	mov	w0, #0x1                // =1
    bb18: 94000602     	bl	0xd320 <pthread_sigmask@plt>
    bb1c: 9400060d     	bl	0xd350 <pause@plt>
    bb20: 17ffffff     	b	0xbb1c <_ZN13MinkCBContext7worker2EPS_+0x518>
    bb24: f9403be0     	ldr	x0, [sp, #0x70]
    bb28: 94000572     	bl	0xd0f0 <free@plt>
    bb2c: f94016c8     	ldr	x8, [x22, #0x28]
    bb30: f85f03a9     	ldur	x9, [x29, #-0x10]
    bb34: eb09011f     	cmp	x8, x9
    bb38: 54000081     	b.ne	0xbb48 <_ZN13MinkCBContext7worker2EPS_+0x544>
    bb3c: aa1f03e0     	mov	x0, xzr
    bb40: 94000600     	bl	0xd340 <pthread_exit@plt>
    bb44: 97fff17a     	bl	0x812c <.text+0x12c>
    bb48: 940006b6     	bl	0xd620 <__stack_chk_fail@plt>

000000000000bb4c <_ZN13MinkCBContext8shutdownEv>:
    bb4c: d10103ff     	sub	sp, sp, #0x40
    bb50: a9017bfd     	stp	x29, x30, [sp, #0x10]
    bb54: a90257f6     	stp	x22, x21, [sp, #0x20]
    bb58: a9034ff4     	stp	x20, x19, [sp, #0x30]
    bb5c: 910043fd     	add	x29, sp, #0x10
    bb60: aa0003f3     	mov	x19, x0
    bb64: 9101a000     	add	x0, x0, #0x68
    bb68: 940005ba     	bl	0xd250 <pthread_mutex_lock@plt>
    bb6c: a9422275     	ldp	x21, x8, [x19, #0x20]
    bb70: eb0802bf     	cmp	x21, x8
    bb74: 540003a0     	b.eq	0xbbe8 <_ZN13MinkCBContext8shutdownEv+0x9c>
    bb78: d2955a94     	mov	x20, #0xaad4            // =43732
    bb7c: d503201f     	nop
    bb80: 1000a396     	adr	x22, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    bb84: f2bcf894     	movk	x20, #0xe7c4, lsl #16
    bb88: f2c518b4     	movk	x20, #0x28c5, lsl #32
    bb8c: f2e4cad4     	movk	x20, #0x2656, lsl #48
    bb90: 14000009     	b	0xbbb4 <_ZN13MinkCBContext8shutdownEv+0x68>
    bb94: 529fffe1     	mov	w1, #0xffff             // =65535
    bb98: aa1f03e2     	mov	x2, xzr
    bb9c: 2a1f03e3     	mov	w3, wzr
    bba0: d63f0100     	blr	x8
    bba4: a8817ebf     	stp	xzr, xzr, [x21], #0x10
    bba8: f9401668     	ldr	x8, [x19, #0x28]
    bbac: eb0802bf     	cmp	x21, x8
    bbb0: 540001c0     	b.eq	0xbbe8 <_ZN13MinkCBContext8shutdownEv+0x9c>
    bbb4: f94002a8     	ldr	x8, [x21]
    bbb8: b4ffff68     	cbz	x8, 0xbba4 <_ZN13MinkCBContext8shutdownEv+0x58>
    bbbc: cb160109     	sub	x9, x8, x22
    bbc0: f94006a0     	ldr	x0, [x21, #0x8]
    bbc4: 93c90929     	ror	x9, x9, #0x2
    bbc8: f100113f     	cmp	x9, #0x4
    bbcc: 54fffe43     	b.lo	0xbb94 <_ZN13MinkCBContext8shutdownEv+0x48>
    bbd0: a90003e8     	stp	x8, x0, [sp]
    bbd4: aa1403e0     	mov	x0, x20
    bbd8: aa0803e1     	mov	x1, x8
    bbdc: 94000569     	bl	0xd180 <__cfi_slowpath@plt>
    bbe0: a94003e8     	ldp	x8, x0, [sp]
    bbe4: 17ffffec     	b	0xbb94 <_ZN13MinkCBContext8shutdownEv+0x48>
    bbe8: 9101a260     	add	x0, x19, #0x68
    bbec: 9400059d     	bl	0xd260 <pthread_mutex_unlock@plt>
    bbf0: 91024260     	add	x0, x19, #0x90
    bbf4: 940005db     	bl	0xd360 <pthread_rwlock_wrlock@plt>
    bbf8: a9452269     	ldp	x9, x8, [x19, #0x50]
    bbfc: eb08013f     	cmp	x9, x8
    bc00: 540001a0     	b.eq	0xbc34 <_ZN13MinkCBContext8shutdownEv+0xe8>
    bc04: f85f8114     	ldur	x20, [x8, #-0x8]
    bc08: 52800141     	mov	w1, #0xa                // =10
    bc0c: aa1403e0     	mov	x0, x20
    bc10: 940005d8     	bl	0xd370 <pthread_kill@plt>
    bc14: aa1403e0     	mov	x0, x20
    bc18: aa1f03e1     	mov	x1, xzr
    bc1c: 940005d9     	bl	0xd380 <pthread_join@plt>
    bc20: a9452269     	ldp	x9, x8, [x19, #0x50]
    bc24: d1002108     	sub	x8, x8, #0x8
    bc28: eb08013f     	cmp	x9, x8
    bc2c: f9002e68     	str	x8, [x19, #0x58]
    bc30: 54fffea1     	b.ne	0xbc04 <_ZN13MinkCBContext8shutdownEv+0xb8>
    bc34: b9401260     	ldr	w0, [x19, #0x10]
    bc38: 3100041f     	cmn	w0, #0x1
    bc3c: 54000080     	b.eq	0xbc4c <_ZN13MinkCBContext8shutdownEv+0x100>
    bc40: 940005bc     	bl	0xd330 <close@plt>
    bc44: 12800008     	mov	w8, #-0x1               // =-1
    bc48: b9001268     	str	w8, [x19, #0x10]
    bc4c: 91024260     	add	x0, x19, #0x90
    bc50: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    bc54: a94257f6     	ldp	x22, x21, [sp, #0x20]
    bc58: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    bc5c: 910103ff     	add	sp, sp, #0x40
    bc60: 140005ac     	b	0xd310 <pthread_rwlock_unlock@plt>
    bc64: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    bc68: 910003fd     	mov	x29, sp
    bc6c: b0000020     	adrp	x0, 0x10000
    bc70: f941a801     	ldr	x1, [x0, #0x350]
    bc74: 910d4000     	add	x0, x0, #0x350
    bc78: d63f0020     	blr	x1
    bc7c: d53bd048     	mrs	x8, TPIDR_EL0
    bc80: 52800021     	mov	w1, #0x1                // =1
    bc84: 8b000100     	add	x0, x8, x0
    bc88: 940005c2     	bl	0xd390 <siglongjmp@plt>

000000000000bc8c <_ZN13MinkCBContextC2Emmi>:
    bc8c: d103c3ff     	sub	sp, sp, #0xf0
    bc90: a9097bfd     	stp	x29, x30, [sp, #0x90]
    bc94: a90a6ffc     	stp	x28, x27, [sp, #0xa0]
    bc98: a90b67fa     	stp	x26, x25, [sp, #0xb0]
    bc9c: a90c5ff8     	stp	x24, x23, [sp, #0xc0]
    bca0: a90d57f6     	stp	x22, x21, [sp, #0xd0]
    bca4: a90e4ff4     	stp	x20, x19, [sp, #0xe0]
    bca8: 910243fd     	add	x29, sp, #0x90
    bcac: d53bd048     	mrs	x8, TPIDR_EL0
    bcb0: 6f00e400     	movi	v0.2d, #0000000000000000
    bcb4: aa0103f4     	mov	x20, x1
    bcb8: f9000be8     	str	x8, [sp, #0x10]
    bcbc: aa0003f3     	mov	x19, x0
    bcc0: f9401508     	ldr	x8, [x8, #0x28]
    bcc4: f81f83a8     	stur	x8, [x29, #-0x8]
    bcc8: aa0003e8     	mov	x8, x0
    bccc: f8020d1f     	str	xzr, [x8, #0x20]!
    bcd0: f90007e8     	str	x8, [sp, #0x8]
    bcd4: aa0003e8     	mov	x8, x0
    bcd8: f8050d1f     	str	xzr, [x8, #0x50]!
    bcdc: a9007c1f     	stp	xzr, xzr, [x0]
    bce0: b9001003     	str	w3, [x0, #0x10]
    bce4: f9000c02     	str	x2, [x0, #0x18]
    bce8: b900481f     	str	wzr, [x0, #0x48]
    bcec: f9000fe8     	str	x8, [sp, #0x18]
    bcf0: 9100c3e8     	add	x8, sp, #0x30
    bcf4: b901741f     	str	wzr, [x0, #0x174]
    bcf8: a902fc1f     	stp	xzr, xzr, [x0, #0x28]
    bcfc: a905fc1f     	stp	xzr, xzr, [x0, #0x58]
    bd00: f900bc01     	str	x1, [x0, #0x178]
    bd04: f81f03bf     	stur	xzr, [x29, #-0x10]
    bd08: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    bd0c: 3c9c03a0     	stur	q0, [x29, #-0x40]
    bd10: ad0183e0     	stp	q0, q0, [sp, #0x30]
    bd14: 91004100     	add	x0, x8, #0x10
    bd18: 94000572     	bl	0xd2e0 <sigemptyset@plt>
    bd1c: b0000028     	adrp	x8, 0x10000
    bd20: f941a508     	ldr	x8, [x8, #0x348]
    bd24: b90033ff     	str	wzr, [sp, #0x30]
    bd28: f9001fe8     	str	x8, [sp, #0x38]
    bd2c: 9100c3e1     	add	x1, sp, #0x30
    bd30: 52800140     	mov	w0, #0xa                // =10
    bd34: aa1f03e2     	mov	x2, xzr
    bd38: 9400059a     	bl	0xd3a0 <sigaction@plt>
    bd3c: 52800140     	mov	w0, #0xa                // =10
    bd40: 52800021     	mov	w1, #0x1                // =1
    bd44: 9400059b     	bl	0xd3b0 <siginterrupt@plt>
    bd48: f90017ff     	str	xzr, [sp, #0x28]
    bd4c: 9100a3e0     	add	x0, sp, #0x28
    bd50: 94000564     	bl	0xd2e0 <sigemptyset@plt>
    bd54: 9100a3e0     	add	x0, sp, #0x28
    bd58: 52800141     	mov	w1, #0xa                // =10
    bd5c: 94000565     	bl	0xd2f0 <sigaddset@plt>
    bd60: 9100a3e1     	add	x1, sp, #0x28
    bd64: 2a1f03e0     	mov	w0, wzr
    bd68: aa1f03e2     	mov	x2, xzr
    bd6c: 94000595     	bl	0xd3c0 <sigprocmask@plt>
    bd70: 9101a260     	add	x0, x19, #0x68
    bd74: aa1f03e1     	mov	x1, xzr
    bd78: 94000596     	bl	0xd3d0 <pthread_mutex_init@plt>
    bd7c: 91024260     	add	x0, x19, #0x90
    bd80: aa1f03e1     	mov	x1, xzr
    bd84: 94000597     	bl	0xd3e0 <pthread_rwlock_init@plt>
    bd88: 91046260     	add	x0, x19, #0x118
    bd8c: aa1f03e1     	mov	x1, xzr
    bd90: 94000590     	bl	0xd3d0 <pthread_mutex_init@plt>
    bd94: 91032260     	add	x0, x19, #0xc8
    bd98: aa1f03e1     	mov	x1, xzr
    bd9c: 9400058d     	bl	0xd3d0 <pthread_mutex_init@plt>
    bda0: 9103c260     	add	x0, x19, #0xf0
    bda4: aa1f03e1     	mov	x1, xzr
    bda8: 9400058a     	bl	0xd3d0 <pthread_mutex_init@plt>
    bdac: 91032260     	add	x0, x19, #0xc8
    bdb0: 94000528     	bl	0xd250 <pthread_mutex_lock@plt>
    bdb4: 9100e268     	add	x8, x19, #0x38
    bdb8: 3905c27f     	strb	wzr, [x19, #0x170]
    bdbc: a903a268     	stp	x8, x8, [x19, #0x38]
    bdc0: 91032260     	add	x0, x19, #0xc8
    bdc4: 94000527     	bl	0xd260 <pthread_mutex_unlock@plt>
    bdc8: 91050260     	add	x0, x19, #0x140
    bdcc: aa1f03e1     	mov	x1, xzr
    bdd0: 94000588     	bl	0xd3f0 <pthread_cond_init@plt>
    bdd4: d10103a0     	sub	x0, x29, #0x40
    bdd8: 9400058a     	bl	0xd400 <pthread_attr_init@plt>
    bddc: d10103a0     	sub	x0, x29, #0x40
    bde0: 2a1f03e1     	mov	w1, wzr
    bde4: 9400058b     	bl	0xd410 <pthread_attr_setdetachstate@plt>
    bde8: b0000036     	adrp	x22, 0x10000
    bdec: aa1f03f5     	mov	x21, xzr
    bdf0: f941a2d6     	ldr	x22, [x22, #0x340]
    bdf4: 14000008     	b	0xbe14 <_ZN13MinkCBContextC2Emmi+0x188>
    bdf8: f94013e8     	ldr	x8, [sp, #0x20]
    bdfc: f8008708     	str	x8, [x24], #0x8
    be00: aa1803fa     	mov	x26, x24
    be04: f9002e78     	str	x24, [x19, #0x58]
    be08: b10006b5     	adds	x21, x21, #0x1
    be0c: f9002e7a     	str	x26, [x19, #0x58]
    be10: 54000d02     	b.hs	0xbfb0 <_ZN13MinkCBContextC2Emmi+0x324>
    be14: eb1402bf     	cmp	x21, x20
    be18: 54000a22     	b.hs	0xbf5c <_ZN13MinkCBContextC2Emmi+0x2d0>
    be1c: f90013ff     	str	xzr, [sp, #0x20]
    be20: 910083e0     	add	x0, sp, #0x20
    be24: d10103a1     	sub	x1, x29, #0x40
    be28: aa1603e2     	mov	x2, x22
    be2c: aa1303e3     	mov	x3, x19
    be30: 9400057c     	bl	0xd420 <pthread_create@plt>
    be34: 35000c00     	cbnz	w0, 0xbfb4 <_ZN13MinkCBContextC2Emmi+0x328>
    be38: a945ee78     	ldp	x24, x27, [x19, #0x58]
    be3c: eb1b031f     	cmp	x24, x27
    be40: 54fffdc3     	b.lo	0xbdf8 <_ZN13MinkCBContextC2Emmi+0x16c>
    be44: f9400fe8     	ldr	x8, [sp, #0x18]
    be48: f9400117     	ldr	x23, [x8]
    be4c: cb17031c     	sub	x28, x24, x23
    be50: 9343ff9a     	asr	x26, x28, #3
    be54: b1000748     	adds	x8, x26, #0x1
    be58: 54000ac2     	b.hs	0xbfb0 <_ZN13MinkCBContextC2Emmi+0x324>
    be5c: d37dfd09     	lsr	x9, x8, #61
    be60: b5000da9     	cbnz	x9, 0xc014 <_ZN13MinkCBContextC2Emmi+0x388>
    be64: cb170369     	sub	x9, x27, x23
    be68: d342fd2a     	lsr	x10, x9, #2
    be6c: eb08015f     	cmp	x10, x8
    be70: 9a888148     	csel	x8, x10, x8, hi
    be74: b27defea     	mov	x10, #0x7ffffffffffffff8 // =9223372036854775800
    be78: eb0a013f     	cmp	x9, x10
    be7c: 92fc0009     	mov	x9, #0x1fffffffffffffff // =2305843009213693951
    be80: 9a893119     	csel	x25, x8, x9, lo
    be84: b4000099     	cbz	x25, 0xbe94 <_ZN13MinkCBContextC2Emmi+0x208>
    be88: d37df320     	lsl	x0, x25, #3
    be8c: 94000595     	bl	0xd4e0 <_Znwm@plt>
    be90: 14000002     	b	0xbe98 <_ZN13MinkCBContextC2Emmi+0x20c>
    be94: aa1f03e0     	mov	x0, xzr
    be98: 8b1a0c09     	add	x9, x0, x26, lsl #3
    be9c: f94013ea     	ldr	x10, [sp, #0x20]
    bea0: eb170308     	subs	x8, x24, x23
    bea4: aa0903fa     	mov	x26, x9
    bea8: f800874a     	str	x10, [x26], #0x8
    beac: 54000460     	b.eq	0xbf38 <_ZN13MinkCBContextC2Emmi+0x2ac>
    beb0: d1002108     	sub	x8, x8, #0x8
    beb4: f100611f     	cmp	x8, #0x18
    beb8: 54000303     	b.lo	0xbf18 <_ZN13MinkCBContextC2Emmi+0x28c>
    bebc: cb00030a     	sub	x10, x24, x0
    bec0: cb1c014a     	sub	x10, x10, x28
    bec4: f100815f     	cmp	x10, #0x20
    bec8: 54000283     	b.lo	0xbf18 <_ZN13MinkCBContextC2Emmi+0x28c>
    becc: d343fd08     	lsr	x8, x8, #3
    bed0: d100430d     	sub	x13, x24, #0x10
    bed4: 9100050a     	add	x10, x8, #0x1
    bed8: 927eed4b     	and	x11, x10, #0x3ffffffffffffffc
    bedc: d37df168     	lsl	x8, x11, #3
    bee0: aa0b03ee     	mov	x14, x11
    bee4: cb08030c     	sub	x12, x24, x8
    bee8: cb080128     	sub	x8, x9, x8
    beec: d1004129     	sub	x9, x9, #0x10
    bef0: ad7f81a1     	ldp	q1, q0, [x13, #-0x10]
    bef4: f10011ce     	subs	x14, x14, #0x4
    bef8: d10081ad     	sub	x13, x13, #0x20
    befc: ad3f8121     	stp	q1, q0, [x9, #-0x10]
    bf00: d1008129     	sub	x9, x9, #0x20
    bf04: 54ffff61     	b.ne	0xbef0 <_ZN13MinkCBContextC2Emmi+0x264>
    bf08: eb0b015f     	cmp	x10, x11
    bf0c: aa0c03f8     	mov	x24, x12
    bf10: aa0803e9     	mov	x9, x8
    bf14: 540000c0     	b.eq	0xbf2c <_ZN13MinkCBContextC2Emmi+0x2a0>
    bf18: aa0903e8     	mov	x8, x9
    bf1c: f85f8f09     	ldr	x9, [x24, #-0x8]!
    bf20: eb17031f     	cmp	x24, x23
    bf24: f81f8d09     	str	x9, [x8, #-0x8]!
    bf28: 54ffffa1     	b.ne	0xbf1c <_ZN13MinkCBContextC2Emmi+0x290>
    bf2c: f9402a77     	ldr	x23, [x19, #0x50]
    bf30: f940327b     	ldr	x27, [x19, #0x60]
    bf34: aa0803e9     	mov	x9, x8
    bf38: 8b190c08     	add	x8, x0, x25, lsl #3
    bf3c: a9056a69     	stp	x9, x26, [x19, #0x50]
    bf40: f9003268     	str	x8, [x19, #0x60]
    bf44: b4fff637     	cbz	x23, 0xbe08 <_ZN13MinkCBContextC2Emmi+0x17c>
    bf48: eb17037f     	cmp	x27, x23
    bf4c: 54000ac4     	b.mi	0xc0a4 <_ZN13MinkCBContextC2Emmi+0x418>
    bf50: aa1703e0     	mov	x0, x23
    bf54: 94000567     	bl	0xd4f0 <_ZdlPv@plt>
    bf58: 17ffffac     	b	0xbe08 <_ZN13MinkCBContextC2Emmi+0x17c>
    bf5c: 91032260     	add	x0, x19, #0xc8
    bf60: 940004bc     	bl	0xd250 <pthread_mutex_lock@plt>
    bf64: 52800028     	mov	w8, #0x1                // =1
    bf68: 3905c268     	strb	w8, [x19, #0x170]
    bf6c: 91032260     	add	x0, x19, #0xc8
    bf70: 940004bc     	bl	0xd260 <pthread_mutex_unlock@plt>
    bf74: 91050260     	add	x0, x19, #0x140
    bf78: 94000536     	bl	0xd450 <pthread_cond_signal@plt>
    bf7c: f9400be8     	ldr	x8, [sp, #0x10]
    bf80: f9401508     	ldr	x8, [x8, #0x28]
    bf84: f85f83a9     	ldur	x9, [x29, #-0x8]
    bf88: eb09011f     	cmp	x8, x9
    bf8c: 540008e1     	b.ne	0xc0a8 <_ZN13MinkCBContextC2Emmi+0x41c>
    bf90: a94e4ff4     	ldp	x20, x19, [sp, #0xe0]
    bf94: a94d57f6     	ldp	x22, x21, [sp, #0xd0]
    bf98: a94c5ff8     	ldp	x24, x23, [sp, #0xc0]
    bf9c: a94b67fa     	ldp	x26, x25, [sp, #0xb0]
    bfa0: a94a6ffc     	ldp	x28, x27, [sp, #0xa0]
    bfa4: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    bfa8: 9103c3ff     	add	sp, sp, #0xf0
    bfac: d65f03c0     	ret
    bfb0: 97fff05f     	bl	0x812c <.text+0x12c>
    bfb4: f0ffffa1     	adrp	x1, 0x2000
    bfb8: 91351c21     	add	x1, x1, #0xd47
    bfbc: f0ffffa2     	adrp	x2, 0x2000
    bfc0: 91324442     	add	x2, x2, #0xc91
    bfc4: 528000c0     	mov	w0, #0x6                // =6
    bfc8: aa1503e3     	mov	x3, x21
    bfcc: 94000445     	bl	0xd0e0 <__android_log_print@plt>
    bfd0: aa1303e0     	mov	x0, x19
    bfd4: 94000493     	bl	0xd220 <_ZN13MinkCBContext8shutdownEv@plt>
    bfd8: 52800100     	mov	w0, #0x8                // =8
    bfdc: 94000515     	bl	0xd430 <__cxa_allocate_exception@plt>
    bfe0: b0000028     	adrp	x8, 0x10000
    bfe4: 9102e108     	add	x8, x8, #0xb8
    bfe8: f9000008     	str	x8, [x0]
    bfec: f9400be8     	ldr	x8, [sp, #0x10]
    bff0: f9401508     	ldr	x8, [x8, #0x28]
    bff4: f85f83a9     	ldur	x9, [x29, #-0x8]
    bff8: eb09011f     	cmp	x8, x9
    bffc: 54000561     	b.ne	0xc0a8 <_ZN13MinkCBContextC2Emmi+0x41c>
    c000: 90000021     	adrp	x1, 0x10000
    c004: 90000022     	adrp	x2, 0x10000
    c008: f941b421     	ldr	x1, [x1, #0x368]
    c00c: f941c042     	ldr	x2, [x2, #0x380]
    c010: 9400050c     	bl	0xd440 <__cxa_throw@plt>
    c014: f9400be8     	ldr	x8, [sp, #0x10]
    c018: f9401508     	ldr	x8, [x8, #0x28]
    c01c: f85f83a9     	ldur	x9, [x29, #-0x8]
    c020: eb09011f     	cmp	x8, x9
    c024: 54000421     	b.ne	0xc0a8 <_ZN13MinkCBContextC2Emmi+0x41c>
    c028: 97fff5ad     	bl	0x96dc <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi+0x32c>
    c02c: 14000003     	b	0xc038 <_ZN13MinkCBContextC2Emmi+0x3ac>
    c030: 14000002     	b	0xc038 <_ZN13MinkCBContextC2Emmi+0x3ac>
    c034: 14000001     	b	0xc038 <_ZN13MinkCBContextC2Emmi+0x3ac>
    c038: f9400fe8     	ldr	x8, [sp, #0x18]
    c03c: aa0003f4     	mov	x20, x0
    c040: f9400100     	ldr	x0, [x8]
    c044: b40000c0     	cbz	x0, 0xc05c <_ZN13MinkCBContextC2Emmi+0x3d0>
    c048: f9403268     	ldr	x8, [x19, #0x60]
    c04c: f9002e60     	str	x0, [x19, #0x58]
    c050: eb00011f     	cmp	x8, x0
    c054: 54000284     	b.mi	0xc0a4 <_ZN13MinkCBContextC2Emmi+0x418>
    c058: 94000526     	bl	0xd4f0 <_ZdlPv@plt>
    c05c: f94007e8     	ldr	x8, [sp, #0x8]
    c060: f9400100     	ldr	x0, [x8]
    c064: b40000c0     	cbz	x0, 0xc07c <_ZN13MinkCBContextC2Emmi+0x3f0>
    c068: f9401a68     	ldr	x8, [x19, #0x30]
    c06c: f9001660     	str	x0, [x19, #0x28]
    c070: eb00011f     	cmp	x8, x0
    c074: 54000184     	b.mi	0xc0a4 <_ZN13MinkCBContextC2Emmi+0x418>
    c078: 9400051e     	bl	0xd4f0 <_ZdlPv@plt>
    c07c: f9400660     	ldr	x0, [x19, #0x8]
    c080: b4000040     	cbz	x0, 0xc088 <_ZN13MinkCBContextC2Emmi+0x3fc>
    c084: 94000527     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c088: f9400be8     	ldr	x8, [sp, #0x10]
    c08c: f9401508     	ldr	x8, [x8, #0x28]
    c090: f85f83a9     	ldur	x9, [x29, #-0x8]
    c094: eb09011f     	cmp	x8, x9
    c098: 54000081     	b.ne	0xc0a8 <_ZN13MinkCBContextC2Emmi+0x41c>
    c09c: aa1403e0     	mov	x0, x20
    c0a0: 94000568     	bl	0xd640 <_Unwind_Resume@plt>
    c0a4: 97fff056     	bl	0x81fc <.text+0x1fc>
    c0a8: 9400055e     	bl	0xd620 <__stack_chk_fail@plt>

000000000000c0ac <_ZN13MinkCBContextD2Ev>:
    c0ac: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c0b0: f9000bf3     	str	x19, [sp, #0x10]
    c0b4: 910003fd     	mov	x29, sp
    c0b8: aa0003f3     	mov	x19, x0
    c0bc: 94000459     	bl	0xd220 <_ZN13MinkCBContext8shutdownEv@plt>
    c0c0: 9101a260     	add	x0, x19, #0x68
    c0c4: 940004ef     	bl	0xd480 <pthread_mutex_destroy@plt>
    c0c8: 91024260     	add	x0, x19, #0x90
    c0cc: 940004f1     	bl	0xd490 <pthread_rwlock_destroy@plt>
    c0d0: 91046260     	add	x0, x19, #0x118
    c0d4: 940004eb     	bl	0xd480 <pthread_mutex_destroy@plt>
    c0d8: 91032260     	add	x0, x19, #0xc8
    c0dc: 940004e9     	bl	0xd480 <pthread_mutex_destroy@plt>
    c0e0: 91050260     	add	x0, x19, #0x140
    c0e4: 940004ef     	bl	0xd4a0 <pthread_cond_destroy@plt>
    c0e8: f9402a60     	ldr	x0, [x19, #0x50]
    c0ec: b40000c0     	cbz	x0, 0xc104 <_ZN13MinkCBContextD2Ev+0x58>
    c0f0: f9403268     	ldr	x8, [x19, #0x60]
    c0f4: f9002e60     	str	x0, [x19, #0x58]
    c0f8: eb00011f     	cmp	x8, x0
    c0fc: 54000224     	b.mi	0xc140 <_ZN13MinkCBContextD2Ev+0x94>
    c100: 940004fc     	bl	0xd4f0 <_ZdlPv@plt>
    c104: f9401260     	ldr	x0, [x19, #0x20]
    c108: b40000c0     	cbz	x0, 0xc120 <_ZN13MinkCBContextD2Ev+0x74>
    c10c: f9401a68     	ldr	x8, [x19, #0x30]
    c110: f9001660     	str	x0, [x19, #0x28]
    c114: eb00011f     	cmp	x8, x0
    c118: 54000144     	b.mi	0xc140 <_ZN13MinkCBContextD2Ev+0x94>
    c11c: 940004f5     	bl	0xd4f0 <_ZdlPv@plt>
    c120: f9400660     	ldr	x0, [x19, #0x8]
    c124: b4000080     	cbz	x0, 0xc134 <_ZN13MinkCBContextD2Ev+0x88>
    c128: f9400bf3     	ldr	x19, [sp, #0x10]
    c12c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c130: 140004fc     	b	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c134: f9400bf3     	ldr	x19, [sp, #0x10]
    c138: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c13c: d65f03c0     	ret
    c140: 97fff02f     	bl	0x81fc <.text+0x1fc>
    c144: 97fffb63     	bl	0xaed0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2bc>
    c148: d101c3ff     	sub	sp, sp, #0x70
    c14c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    c150: a90367fa     	stp	x26, x25, [sp, #0x30]
    c154: a9045ff8     	stp	x24, x23, [sp, #0x40]
    c158: a90557f6     	stp	x22, x21, [sp, #0x50]
    c15c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    c160: 910083fd     	add	x29, sp, #0x20
    c164: d53bd05a     	mrs	x26, TPIDR_EL0
    c168: aa0103f7     	mov	x23, x1
    c16c: aa0003f8     	mov	x24, x0
    c170: f9401748     	ldr	x8, [x26, #0x28]
    c174: f0ffffa0     	adrp	x0, 0x3000
    c178: 9102d800     	add	x0, x0, #0xb6
    c17c: 52800041     	mov	w1, #0x2                // =2
    c180: aa0203f5     	mov	x21, x2
    c184: f81f83a8     	stur	x8, [x29, #-0x8]
    c188: 940004de     	bl	0xd500 <__open_2@plt>
    c18c: 37f80520     	tbnz	w0, #0x1f, 0xc230 <_ZN13MinkCBContextD2Ev+0x184>
    c190: 2a0003f4     	mov	w20, w0
    c194: 92407ee8     	and	x8, x23, #0xffffffff
    c198: a900ffe8     	stp	x8, xzr, [sp, #0x8]
    c19c: 52930061     	mov	w1, #0x9803             // =38915
    c1a0: 910023e2     	add	x2, sp, #0x8
    c1a4: aa1f03f3     	mov	x19, xzr
    c1a8: 72b80201     	movk	w1, #0xc010, lsl #16
    c1ac: 94000431     	bl	0xd270 <ioctl@plt>
    c1b0: 2a0003f9     	mov	w25, w0
    c1b4: 37f80500     	tbnz	w0, #0x1f, 0xc254 <_ZN13MinkCBContextD2Ev+0x1a8>
    c1b8: 52803300     	mov	w0, #0x198              // =408
    c1bc: 940004c9     	bl	0xd4e0 <_Znwm@plt>
    c1c0: aa0003f3     	mov	x19, x0
    c1c4: 90000028     	adrp	x8, 0x10000
    c1c8: 91038108     	add	x8, x8, #0xe0
    c1cc: 91006016     	add	x22, x0, #0x18
    c1d0: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    c1d4: f9000008     	str	x8, [x0]
    c1d8: aa1603e0     	mov	x0, x22
    c1dc: aa1803e1     	mov	x1, x24
    c1e0: aa1703e2     	mov	x2, x23
    c1e4: 2a1903e3     	mov	w3, w25
    c1e8: 94000412     	bl	0xd230 <_ZN13MinkCBContextC1Emmi@plt>
    c1ec: f9401277     	ldr	x23, [x19, #0x20]
    c1f0: b40004b7     	cbz	x23, 0xc284 <_ZN13MinkCBContextD2Ev+0x1d8>
    c1f4: f94006e8     	ldr	x8, [x23, #0x8]
    c1f8: b1000508     	adds	x8, x8, #0x1
    c1fc: 540012a6     	b.vs	0xc450 <_ZN13MinkCBContextD2Ev+0x3a4>
    c200: b5000668     	cbnz	x8, 0xc2cc <_ZN13MinkCBContextD2Ev+0x220>
    c204: 91002261     	add	x1, x19, #0x8
    c208: 52800020     	mov	w0, #0x1                // =1
    c20c: 94000389     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c210: 91004261     	add	x1, x19, #0x10
    c214: 52800020     	mov	w0, #0x1                // =1
    c218: 94000386     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c21c: 91006268     	add	x8, x19, #0x18
    c220: aa1703e0     	mov	x0, x23
    c224: a901ce68     	stp	x8, x19, [x19, #0x18]
    c228: 940004be     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c22c: 1400001e     	b	0xc2a4 <_ZN13MinkCBContextD2Ev+0x1f8>
    c230: 94000414     	bl	0xd280 <__errno@plt>
    c234: b9400003     	ldr	w3, [x0]
    c238: d0ffffa1     	adrp	x1, 0x2000
    c23c: 91351c21     	add	x1, x1, #0xd47
    c240: f0ffffa2     	adrp	x2, 0x3000
    c244: 91031442     	add	x2, x2, #0xc5
    c248: 528000c0     	mov	w0, #0x6                // =6
    c24c: 940003a5     	bl	0xd0e0 <__android_log_print@plt>
    c250: 14000074     	b	0xc420 <_ZN13MinkCBContextD2Ev+0x374>
    c254: 9400040b     	bl	0xd280 <__errno@plt>
    c258: b9400005     	ldr	w5, [x0]
    c25c: d0ffffa1     	adrp	x1, 0x2000
    c260: 91351c21     	add	x1, x1, #0xd47
    c264: d0ffffa2     	adrp	x2, 0x2000
    c268: 912b4042     	add	x2, x2, #0xad0
    c26c: 528000c0     	mov	w0, #0x6                // =6
    c270: aa1703e3     	mov	x3, x23
    c274: 2a1903e4     	mov	w4, w25
    c278: aa1f03f3     	mov	x19, xzr
    c27c: 94000399     	bl	0xd0e0 <__android_log_print@plt>
    c280: 14000068     	b	0xc420 <_ZN13MinkCBContextD2Ev+0x374>
    c284: 91002261     	add	x1, x19, #0x8
    c288: 52800020     	mov	w0, #0x1                // =1
    c28c: 94000369     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c290: 91004261     	add	x1, x19, #0x10
    c294: 52800020     	mov	w0, #0x1                // =1
    c298: 94000366     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c29c: 91006268     	add	x8, x19, #0x18
    c2a0: a901ce68     	stp	x8, x19, [x19, #0x18]
    c2a4: 91002261     	add	x1, x19, #0x8
    c2a8: 92800000     	mov	x0, #-0x1               // =-1
    c2ac: 9400036d     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    c2b0: b50000e0     	cbnz	x0, 0xc2cc <_ZN13MinkCBContextD2Ev+0x220>
    c2b4: f9400268     	ldr	x8, [x19]
    c2b8: aa1303e0     	mov	x0, x19
    c2bc: f9400908     	ldr	x8, [x8, #0x10]
    c2c0: d63f0100     	blr	x8
    c2c4: aa1303e0     	mov	x0, x19
    c2c8: 94000496     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c2cc: 91038260     	add	x0, x19, #0xe0
    c2d0: 940003e0     	bl	0xd250 <pthread_mutex_lock@plt>
    c2d4: 39462268     	ldrb	w8, [x19, #0x188]
    c2d8: 350000e8     	cbnz	w8, 0xc2f4 <_ZN13MinkCBContextD2Ev+0x248>
    c2dc: 91056260     	add	x0, x19, #0x158
    c2e0: 91038261     	add	x1, x19, #0xe0
    c2e4: 940003ef     	bl	0xd2a0 <pthread_cond_wait@plt>
    c2e8: 17fffffb     	b	0xc2d4 <_ZN13MinkCBContextD2Ev+0x228>
    c2ec: 52807d00     	mov	w0, #0x3e8              // =1000
    c2f0: 940003f0     	bl	0xd2b0 <usleep@plt>
    c2f4: b9818e68     	ldrsw	x8, [x19, #0x18c]
    c2f8: f940ca69     	ldr	x9, [x19, #0x190]
    c2fc: eb08013f     	cmp	x9, x8
    c300: 54ffff61     	b.ne	0xc2ec <_ZN13MinkCBContextD2Ev+0x240>
    c304: 91038260     	add	x0, x19, #0xe0
    c308: 940003d6     	bl	0xd260 <pthread_mutex_unlock@plt>
    c30c: 91002261     	add	x1, x19, #0x8
    c310: 52800020     	mov	w0, #0x1                // =1
    c314: 52800038     	mov	w24, #0x1               // =1
    c318: 94000346     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c31c: 52800020     	mov	w0, #0x1                // =1
    c320: 52800f01     	mov	w1, #0x78               // =120
    c324: 94000377     	bl	0xd100 <calloc@plt>
    c328: aa0003f7     	mov	x23, x0
    c32c: b40001a0     	cbz	x0, 0xc360 <_ZN13MinkCBContextD2Ev+0x2b4>
    c330: 91002261     	add	x1, x19, #0x8
    c334: 52800020     	mov	w0, #0x1                // =1
    c338: 290062f4     	stp	w20, w24, [x23]
    c33c: 9400033d     	bl	0xd030 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x50>
    c340: a900cef6     	stp	x22, x19, [x23, #0x8]
    c344: b9001af8     	str	w24, [x23, #0x18]
    c348: 910072e0     	add	x0, x23, #0x1c
    c34c: aa1f03e1     	mov	x1, xzr
    c350: 94000420     	bl	0xd3d0 <pthread_mutex_init@plt>
    c354: d503201f     	nop
    c358: 100064c8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    c35c: 14000002     	b	0xc364 <_ZN13MinkCBContextD2Ev+0x2b8>
    c360: aa1f03e8     	mov	x8, xzr
    c364: 91002261     	add	x1, x19, #0x8
    c368: 92800000     	mov	x0, #-0x1               // =-1
    c36c: a9005ea8     	stp	x8, x23, [x21]
    c370: 9400033c     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    c374: b40001e0     	cbz	x0, 0xc3b0 <_ZN13MinkCBContextD2Ev+0x304>
    c378: f94002a8     	ldr	x8, [x21]
    c37c: b40002a8     	cbz	x8, 0xc3d0 <_ZN13MinkCBContextD2Ev+0x324>
    c380: 91002261     	add	x1, x19, #0x8
    c384: 92800000     	mov	x0, #-0x1               // =-1
    c388: 94000336     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    c38c: b50000e0     	cbnz	x0, 0xc3a8 <_ZN13MinkCBContextD2Ev+0x2fc>
    c390: f9400268     	ldr	x8, [x19]
    c394: aa1303e0     	mov	x0, x19
    c398: f9400908     	ldr	x8, [x8, #0x10]
    c39c: d63f0100     	blr	x8
    c3a0: aa1303e0     	mov	x0, x19
    c3a4: 9400045f     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c3a8: 2a1f03e0     	mov	w0, wzr
    c3ac: 1400001e     	b	0xc424 <_ZN13MinkCBContextD2Ev+0x378>
    c3b0: f9400268     	ldr	x8, [x19]
    c3b4: aa1303e0     	mov	x0, x19
    c3b8: f9400908     	ldr	x8, [x8, #0x10]
    c3bc: d63f0100     	blr	x8
    c3c0: aa1303e0     	mov	x0, x19
    c3c4: 94000457     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c3c8: f94002a8     	ldr	x8, [x21]
    c3cc: b5fffda8     	cbnz	x8, 0xc380 <_ZN13MinkCBContextD2Ev+0x2d4>
    c3d0: 940003ac     	bl	0xd280 <__errno@plt>
    c3d4: b9400003     	ldr	w3, [x0]
    c3d8: d0ffffa1     	adrp	x1, 0x2000
    c3dc: 91351c21     	add	x1, x1, #0xd47
    c3e0: d0ffffa2     	adrp	x2, 0x2000
    c3e4: 91271042     	add	x2, x2, #0x9c4
    c3e8: 528000c0     	mov	w0, #0x6                // =6
    c3ec: 9400033d     	bl	0xd0e0 <__android_log_print@plt>
    c3f0: 2a1403e0     	mov	w0, w20
    c3f4: 940003cf     	bl	0xd330 <close@plt>
    c3f8: 91002261     	add	x1, x19, #0x8
    c3fc: 92800000     	mov	x0, #-0x1               // =-1
    c400: 94000318     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    c404: b50000e0     	cbnz	x0, 0xc420 <_ZN13MinkCBContextD2Ev+0x374>
    c408: f9400268     	ldr	x8, [x19]
    c40c: aa1303e0     	mov	x0, x19
    c410: f9400908     	ldr	x8, [x8, #0x10]
    c414: d63f0100     	blr	x8
    c418: aa1303e0     	mov	x0, x19
    c41c: 94000441     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c420: 52800020     	mov	w0, #0x1                // =1
    c424: f9401748     	ldr	x8, [x26, #0x28]
    c428: f85f83a9     	ldur	x9, [x29, #-0x8]
    c42c: eb09011f     	cmp	x8, x9
    c430: 540008c1     	b.ne	0xc548 <_ZN13MinkCBContextD2Ev+0x49c>
    c434: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    c438: a94557f6     	ldp	x22, x21, [sp, #0x50]
    c43c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    c440: a94367fa     	ldp	x26, x25, [sp, #0x30]
    c444: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    c448: 9101c3ff     	add	sp, sp, #0x70
    c44c: d65f03c0     	ret
    c450: 97ffef37     	bl	0x812c <.text+0x12c>
    c454: aa0003f4     	mov	x20, x0
    c458: aa1303e0     	mov	x0, x19
    c45c: 97fff652     	bl	0x9da4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1cc>
    c460: 14000032     	b	0xc528 <_ZN13MinkCBContextD2Ev+0x47c>
    c464: aa0003f4     	mov	x20, x0
    c468: aa1303e0     	mov	x0, x19
    c46c: aa0103f5     	mov	x21, x1
    c470: 94000430     	bl	0xd530 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    c474: aa1303e0     	mov	x0, x19
    c478: 9400041e     	bl	0xd4f0 <_ZdlPv@plt>
    c47c: 14000003     	b	0xc488 <_ZN13MinkCBContextD2Ev+0x3dc>
    c480: aa0103f5     	mov	x21, x1
    c484: aa0003f4     	mov	x20, x0
    c488: 710006bf     	cmp	w21, #0x1
    c48c: 54000421     	b.ne	0xc510 <_ZN13MinkCBContextD2Ev+0x464>
    c490: aa1403e0     	mov	x0, x20
    c494: 940003f3     	bl	0xd460 <__cxa_begin_catch@plt>
    c498: f9400008     	ldr	x8, [x0]
    c49c: f9400908     	ldr	x8, [x8, #0x10]
    c4a0: d63f0100     	blr	x8
    c4a4: aa0003e3     	mov	x3, x0
    c4a8: d0ffffa1     	adrp	x1, 0x2000
    c4ac: 91351c21     	add	x1, x1, #0xd47
    c4b0: d0ffffa2     	adrp	x2, 0x2000
    c4b4: 91363c42     	add	x2, x2, #0xd8f
    c4b8: 528000c0     	mov	w0, #0x6                // =6
    c4bc: 94000309     	bl	0xd0e0 <__android_log_print@plt>
    c4c0: d0ffffa1     	adrp	x1, 0x2000
    c4c4: 91351c21     	add	x1, x1, #0xd47
    c4c8: f0ffffa2     	adrp	x2, 0x3000
    c4cc: 9103b842     	add	x2, x2, #0xee
    c4d0: 528000c0     	mov	w0, #0x6                // =6
    c4d4: 94000303     	bl	0xd0e0 <__android_log_print@plt>
    c4d8: 940003f6     	bl	0xd4b0 <__cxa_end_catch@plt>
    c4dc: d0ffffa1     	adrp	x1, 0x2000
    c4e0: 91351c21     	add	x1, x1, #0xd47
    c4e4: d0ffffa2     	adrp	x2, 0x2000
    c4e8: 9128b842     	add	x2, x2, #0xa2e
    c4ec: 528000c0     	mov	w0, #0x6                // =6
    c4f0: aa1f03f3     	mov	x19, xzr
    c4f4: 940002fb     	bl	0xd0e0 <__android_log_print@plt>
    c4f8: 17ffffca     	b	0xc420 <_ZN13MinkCBContextD2Ev+0x374>
    c4fc: aa0003f4     	mov	x20, x0
    c500: aa1f03f3     	mov	x19, xzr
    c504: 14000009     	b	0xc528 <_ZN13MinkCBContextD2Ev+0x47c>
    c508: aa0003f4     	mov	x20, x0
    c50c: 940003e9     	bl	0xd4b0 <__cxa_end_catch@plt>
    c510: aa1f03f3     	mov	x19, xzr
    c514: 14000005     	b	0xc528 <_ZN13MinkCBContextD2Ev+0x47c>
    c518: 97fffa6e     	bl	0xaed0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi+0x2bc>
    c51c: 14000002     	b	0xc524 <_ZN13MinkCBContextD2Ev+0x478>
    c520: 14000001     	b	0xc524 <_ZN13MinkCBContextD2Ev+0x478>
    c524: aa0003f4     	mov	x20, x0
    c528: aa1303e0     	mov	x0, x19
    c52c: 97fff61e     	bl	0x9da4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x1cc>
    c530: f9401748     	ldr	x8, [x26, #0x28]
    c534: f85f83a9     	ldur	x9, [x29, #-0x8]
    c538: eb09011f     	cmp	x8, x9
    c53c: 54000061     	b.ne	0xc548 <_ZN13MinkCBContextD2Ev+0x49c>
    c540: aa1403e0     	mov	x0, x20
    c544: 9400043f     	bl	0xd640 <_Unwind_Resume@plt>
    c548: 94000436     	bl	0xd620 <__stack_chk_fail@plt>
    c54c: 90000028     	adrp	x8, 0x10000
    c550: 91038108     	add	x8, x8, #0xe0
    c554: f9000008     	str	x8, [x0]
    c558: 140003f6     	b	0xd530 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    c55c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c560: f9000bf3     	str	x19, [sp, #0x10]
    c564: 910003fd     	mov	x29, sp
    c568: 90000028     	adrp	x8, 0x10000
    c56c: 91038108     	add	x8, x8, #0xe0
    c570: aa0003f3     	mov	x19, x0
    c574: f9000008     	str	x8, [x0]
    c578: 940003ee     	bl	0xd530 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    c57c: aa1303e0     	mov	x0, x19
    c580: f9400bf3     	ldr	x19, [sp, #0x10]
    c584: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c588: 140003da     	b	0xd4f0 <_ZdlPv@plt>
    c58c: 91006000     	add	x0, x0, #0x18
    c590: 1400032c     	b	0xd240 <_ZN13MinkCBContextD1Ev@plt>
    c594: 140003d7     	b	0xd4f0 <_ZdlPv@plt>
    c598: d503201f     	nop
    c59c: 100052a8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    c5a0: eb08001f     	cmp	x0, x8
    c5a4: 54000060     	b.eq	0xc5b0 <_ZN13MinkCBContextD2Ev+0x504>
    c5a8: 52800020     	mov	w0, #0x1                // =1
    c5ac: d65f03c0     	ret
    c5b0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c5b4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    c5b8: 910003fd     	mov	x29, sp
    c5bc: b4000261     	cbz	x1, 0xc608 <_ZN13MinkCBContextD2Ev+0x55c>
    c5c0: f9400420     	ldr	x0, [x1, #0x8]
    c5c4: aa0103f4     	mov	x20, x1
    c5c8: 94000316     	bl	0xd220 <_ZN13MinkCBContext8shutdownEv@plt>
    c5cc: f9400a93     	ldr	x19, [x20, #0x10]
    c5d0: a900fe9f     	stp	xzr, xzr, [x20, #0x8]
    c5d4: b4000173     	cbz	x19, 0xc600 <_ZN13MinkCBContextD2Ev+0x554>
    c5d8: 91002261     	add	x1, x19, #0x8
    c5dc: 92800000     	mov	x0, #-0x1               // =-1
    c5e0: 940002a0     	bl	0xd060 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x80>
    c5e4: b50000e0     	cbnz	x0, 0xc600 <_ZN13MinkCBContextD2Ev+0x554>
    c5e8: f9400268     	ldr	x8, [x19]
    c5ec: aa1303e0     	mov	x0, x19
    c5f0: f9400908     	ldr	x8, [x8, #0x10]
    c5f4: d63f0100     	blr	x8
    c5f8: aa1303e0     	mov	x0, x19
    c5fc: 940003c9     	bl	0xd520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    c600: 2a1f03e0     	mov	w0, wzr
    c604: 14000008     	b	0xc624 <_ZN13MinkCBContextD2Ev+0x578>
    c608: d0ffffa1     	adrp	x1, 0x2000
    c60c: 91351c21     	add	x1, x1, #0xd47
    c610: d0ffffa2     	adrp	x2, 0x2000
    c614: 91393842     	add	x2, x2, #0xe4e
    c618: 528000c0     	mov	w0, #0x6                // =6
    c61c: 940002b1     	bl	0xd0e0 <__android_log_print@plt>
    c620: 12800b60     	mov	w0, #-0x5c              // =-92
    c624: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    c628: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c62c: d65f03c0     	ret
    c630: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    c634: f9000bf7     	str	x23, [sp, #0x10]
    c638: a90257f6     	stp	x22, x21, [sp, #0x20]
    c63c: a9034ff4     	stp	x20, x19, [sp, #0x30]
    c640: 910003fd     	mov	x29, sp
    c644: aa0003f5     	mov	x21, x0
    c648: 52800300     	mov	w0, #0x18               // =24
    c64c: aa0203f3     	mov	x19, x2
    c650: aa0103f4     	mov	x20, x1
    c654: 940003a3     	bl	0xd4e0 <_Znwm@plt>
    c658: 52800028     	mov	w8, #0x1                // =1
    c65c: aa0003f6     	mov	x22, x0
    c660: a900fc1f     	stp	xzr, xzr, [x0, #0x8]
    c664: f900001f     	str	xzr, [x0]
    c668: b9000008     	str	w8, [x0]
    c66c: aa1403e0     	mov	x0, x20
    c670: 940003b4     	bl	0xd540 <_Znam@plt>
    c674: aa1503e1     	mov	x1, x21
    c678: aa1403e2     	mov	x2, x20
    c67c: aa0003f7     	mov	x23, x0
    c680: f9000ad4     	str	x20, [x22, #0x10]
    c684: 940003f3     	bl	0xd650 <memcpy@plt>
    c688: 90000008     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    c68c: 913fd108     	add	x8, x8, #0xff4
    c690: 2a1f03e0     	mov	w0, wzr
    c694: f90006d7     	str	x23, [x22, #0x8]
    c698: a9005a68     	stp	x8, x22, [x19]
    c69c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    c6a0: f9400bf7     	ldr	x23, [sp, #0x10]
    c6a4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    c6a8: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    c6ac: d65f03c0     	ret
    c6b0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c6b4: a9014ff4     	stp	x20, x19, [sp, #0x10]
    c6b8: 910003fd     	mov	x29, sp
    c6bc: 12003c28     	and	w8, w1, #0xffff
    c6c0: aa0003f3     	mov	x19, x0
    c6c4: 52800040     	mov	w0, #0x2                // =2
    c6c8: 7100051f     	cmp	w8, #0x1
    c6cc: 5400028d     	b.le	0xc71c <_ZN13MinkCBContextD2Ev+0x670>
    c6d0: 7100091f     	cmp	w8, #0x2
    c6d4: 54000580     	b.eq	0xc784 <_ZN13MinkCBContextD2Ev+0x6d8>
    c6d8: 529fffc9     	mov	w9, #0xfffe             // =65534
    c6dc: 6b09011f     	cmp	w8, w9
    c6e0: 54000600     	b.eq	0xc7a0 <_ZN13MinkCBContextD2Ev+0x6f4>
    c6e4: 529fffe9     	mov	w9, #0xffff             // =65535
    c6e8: 6b09011f     	cmp	w8, w9
    c6ec: 54000621     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c6f0: 12800000     	mov	w0, #-0x1               // =-1
    c6f4: aa1303e1     	mov	x1, x19
    c6f8: 94000242     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    c6fc: 7100041f     	cmp	w0, #0x1
    c700: 54000561     	b.ne	0xc7ac <_ZN13MinkCBContextD2Ev+0x700>
    c704: f9400660     	ldr	x0, [x19, #0x8]
    c708: b4000040     	cbz	x0, 0xc710 <_ZN13MinkCBContextD2Ev+0x664>
    c70c: 94000391     	bl	0xd550 <_ZdaPv@plt>
    c710: aa1303e0     	mov	x0, x19
    c714: 94000377     	bl	0xd4f0 <_ZdlPv@plt>
    c718: 14000025     	b	0xc7ac <_ZN13MinkCBContextD2Ev+0x700>
    c71c: 34000508     	cbz	w8, 0xc7bc <_ZN13MinkCBContextD2Ev+0x710>
    c720: 7100051f     	cmp	w8, #0x1
    c724: 54000461     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c728: 7100447f     	cmp	w3, #0x11
    c72c: 54000421     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c730: f9400448     	ldr	x8, [x2, #0x8]
    c734: f100211f     	cmp	x8, #0x8
    c738: 540003c1     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c73c: f9400048     	ldr	x8, [x2]
    c740: f9400a69     	ldr	x9, [x19, #0x10]
    c744: f9400c54     	ldr	x20, [x2, #0x18]
    c748: f9400108     	ldr	x8, [x8]
    c74c: eb080129     	subs	x9, x9, x8
    c750: 540004a9     	b.ls	0xc7e4 <_ZN13MinkCBContextD2Ev+0x738>
    c754: f940066a     	ldr	x10, [x19, #0x8]
    c758: eb09029f     	cmp	x20, x9
    c75c: f9400840     	ldr	x0, [x2, #0x10]
    c760: 9a893294     	csel	x20, x20, x9, lo
    c764: aa0203f3     	mov	x19, x2
    c768: 8b080141     	add	x1, x10, x8
    c76c: aa1403e2     	mov	x2, x20
    c770: 940003b8     	bl	0xd650 <memcpy@plt>
    c774: aa1303e2     	mov	x2, x19
    c778: 2a1f03e0     	mov	w0, wzr
    c77c: f9000e74     	str	x20, [x19, #0x18]
    c780: 1400000c     	b	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c784: 7100087f     	cmp	w3, #0x2
    c788: 54000141     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c78c: f9400448     	ldr	x8, [x2, #0x8]
    c790: f100211f     	cmp	x8, #0x8
    c794: 52800028     	mov	w8, #0x1                // =1
    c798: 1a880500     	cinc	w0, w8, ne
    c79c: 14000005     	b	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c7a0: 52800020     	mov	w0, #0x1                // =1
    c7a4: aa1303e1     	mov	x1, x19
    c7a8: 94000216     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    c7ac: 2a1f03e0     	mov	w0, wzr
    c7b0: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    c7b4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c7b8: d65f03c0     	ret
    c7bc: 7100407f     	cmp	w3, #0x10
    c7c0: 54ffff81     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c7c4: f9400448     	ldr	x8, [x2, #0x8]
    c7c8: f100211f     	cmp	x8, #0x8
    c7cc: 54ffff21     	b.ne	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c7d0: f9400048     	ldr	x8, [x2]
    c7d4: f9400a69     	ldr	x9, [x19, #0x10]
    c7d8: 2a1f03e0     	mov	w0, wzr
    c7dc: f9000109     	str	x9, [x8]
    c7e0: 17fffff4     	b	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c7e4: 52800140     	mov	w0, #0xa                // =10
    c7e8: f9000c54     	str	x20, [x2, #0x18]
    c7ec: 17fffff1     	b	0xc7b0 <_ZN13MinkCBContextD2Ev+0x704>
    c7f0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c7f4: f9000bf3     	str	x19, [sp, #0x10]
    c7f8: 910003fd     	mov	x29, sp
    c7fc: f9400008     	ldr	x8, [x0]
    c800: aa0003f3     	mov	x19, x0
    c804: b40000a8     	cbz	x8, 0xc818 <_ZN13MinkCBContextD2Ev+0x76c>
    c808: f9400669     	ldr	x9, [x19, #0x8]
    c80c: f9000128     	str	x8, [x9]
    c810: f9000509     	str	x9, [x8, #0x8]
    c814: a9007e7f     	stp	xzr, xzr, [x19]
    c818: b9401a60     	ldr	w0, [x19, #0x18]
    c81c: 940002c5     	bl	0xd330 <close@plt>
    c820: aa1303e0     	mov	x0, x19
    c824: f9400bf3     	ldr	x19, [sp, #0x10]
    c828: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c82c: 14000231     	b	0xd0f0 <free@plt>
    c830: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c834: f9000bf3     	str	x19, [sp, #0x10]
    c838: 910003fd     	mov	x29, sp
    c83c: aa0003f3     	mov	x19, x0
    c840: 91004001     	add	x1, x0, #0x10
    c844: 12800000     	mov	w0, #-0x1               // =-1
    c848: 940001ee     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    c84c: 7100041f     	cmp	w0, #0x1
    c850: 54000161     	b.ne	0xc87c <_ZN13MinkCBContextD2Ev+0x7d0>
    c854: f9400268     	ldr	x8, [x19]
    c858: b40000a8     	cbz	x8, 0xc86c <_ZN13MinkCBContextD2Ev+0x7c0>
    c85c: f9400669     	ldr	x9, [x19, #0x8]
    c860: f9000128     	str	x8, [x9]
    c864: f9000509     	str	x9, [x8, #0x8]
    c868: a9007e7f     	stp	xzr, xzr, [x19]
    c86c: b9401a60     	ldr	w0, [x19, #0x18]
    c870: 940002b0     	bl	0xd330 <close@plt>
    c874: aa1303e0     	mov	x0, x19
    c878: 9400021e     	bl	0xd0f0 <free@plt>
    c87c: 2a1f03e0     	mov	w0, wzr
    c880: f9400bf3     	ldr	x19, [sp, #0x10]
    c884: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c888: d65f03c0     	ret
    c88c: 90000008     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    c890: 913fe108     	add	x8, x8, #0xff8
    c894: eb08001f     	cmp	x0, x8
    c898: 9a9f0020     	csel	x0, x1, xzr, eq
    c89c: d65f03c0     	ret
    c8a0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c8a4: f9000bf3     	str	x19, [sp, #0x10]
    c8a8: 910003fd     	mov	x29, sp
    c8ac: 12003c28     	and	w8, w1, #0xffff
    c8b0: 529fffa9     	mov	w9, #0xfffd             // =65533
    c8b4: 6b09011f     	cmp	w8, w9
    c8b8: 54000380     	b.eq	0xc928 <_ZN13MinkCBContextD2Ev+0x87c>
    c8bc: 529fffe9     	mov	w9, #0xffff             // =65535
    c8c0: 6b09011f     	cmp	w8, w9
    c8c4: 54000100     	b.eq	0xc8e4 <_ZN13MinkCBContextD2Ev+0x838>
    c8c8: 529fffc9     	mov	w9, #0xfffe             // =65534
    c8cc: 6b09011f     	cmp	w8, w9
    c8d0: 54000421     	b.ne	0xc954 <_ZN13MinkCBContextD2Ev+0x8a8>
    c8d4: 91004001     	add	x1, x0, #0x10
    c8d8: 52800020     	mov	w0, #0x1                // =1
    c8dc: 940001c9     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    c8e0: 1400001b     	b	0xc94c <_ZN13MinkCBContextD2Ev+0x8a0>
    c8e4: aa0003f3     	mov	x19, x0
    c8e8: 91004001     	add	x1, x0, #0x10
    c8ec: 12800000     	mov	w0, #-0x1               // =-1
    c8f0: 940001c4     	bl	0xd000 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x20>
    c8f4: 7100041f     	cmp	w0, #0x1
    c8f8: 540002a1     	b.ne	0xc94c <_ZN13MinkCBContextD2Ev+0x8a0>
    c8fc: f9400268     	ldr	x8, [x19]
    c900: b40000a8     	cbz	x8, 0xc914 <_ZN13MinkCBContextD2Ev+0x868>
    c904: f9400669     	ldr	x9, [x19, #0x8]
    c908: f9000128     	str	x8, [x9]
    c90c: f9000509     	str	x9, [x8, #0x8]
    c910: a9007e7f     	stp	xzr, xzr, [x19]
    c914: b9401a60     	ldr	w0, [x19, #0x18]
    c918: 94000286     	bl	0xd330 <close@plt>
    c91c: aa1303e0     	mov	x0, x19
    c920: 940001f4     	bl	0xd0f0 <free@plt>
    c924: 1400000a     	b	0xc94c <_ZN13MinkCBContextD2Ev+0x8a0>
    c928: 7100407f     	cmp	w3, #0x10
    c92c: 54000141     	b.ne	0xc954 <_ZN13MinkCBContextD2Ev+0x8a8>
    c930: a9402448     	ldp	x8, x9, [x2]
    c934: 5280008a     	mov	w10, #0x4               // =4
    c938: 91006001     	add	x1, x0, #0x18
    c93c: f100113f     	cmp	x9, #0x4
    c940: aa0803e0     	mov	x0, x8
    c944: 9a8a3122     	csel	x2, x9, x10, lo
    c948: 94000342     	bl	0xd650 <memcpy@plt>
    c94c: 2a1f03e0     	mov	w0, wzr
    c950: 14000002     	b	0xc958 <_ZN13MinkCBContextD2Ev+0x8ac>
    c954: 52800020     	mov	w0, #0x1                // =1
    c958: f9400bf3     	ldr	x19, [sp, #0x10]
    c95c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c960: d65f03c0     	ret
    c964: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    c968: a9014ff4     	stp	x20, x19, [sp, #0x10]
    c96c: 910003fd     	mov	x29, sp
    c970: 2a0003f3     	mov	w19, w0
    c974: 52800020     	mov	w0, #0x1                // =1
    c978: 52800401     	mov	w1, #0x20               // =32
    c97c: 52800034     	mov	w20, #0x1               // =1
    c980: 940001e0     	bl	0xd100 <calloc@plt>
    c984: aa0003e1     	mov	x1, x0
    c988: b40000c0     	cbz	x0, 0xc9a0 <_ZN13MinkCBContextD2Ev+0x8f4>
    c98c: 90000000     	adrp	x0, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    c990: 913fe000     	add	x0, x0, #0xff8
    c994: b9001034     	str	w20, [x1, #0x10]
    c998: b9001833     	str	w19, [x1, #0x18]
    c99c: 14000007     	b	0xc9b8 <_ZN13MinkCBContextD2Ev+0x90c>
    c9a0: f0ffffa2     	adrp	x2, 0x3000
    c9a4: 91015c42     	add	x2, x2, #0x57
    c9a8: 528000c0     	mov	w0, #0x6                // =6
    c9ac: 940001cd     	bl	0xd0e0 <__android_log_print@plt>
    c9b0: aa1f03e0     	mov	x0, xzr
    c9b4: aa1f03e1     	mov	x1, xzr
    c9b8: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    c9bc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    c9c0: d65f03c0     	ret
    c9c4: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    c9c8: f9000bf7     	str	x23, [sp, #0x10]
    c9cc: a90257f6     	stp	x22, x21, [sp, #0x20]
    c9d0: a9034ff4     	stp	x20, x19, [sp, #0x30]
    c9d4: 910003fd     	mov	x29, sp
    c9d8: aa0103f6     	mov	x22, x1
    c9dc: 90000021     	adrp	x1, 0x10000
    c9e0: aa0003f7     	mov	x23, x0
    c9e4: f941d421     	ldr	x1, [x1, #0x3a8]
    c9e8: 52800a00     	mov	w0, #0x50               // =80
    c9ec: aa0403f3     	mov	x19, x4
    c9f0: aa0303f4     	mov	x20, x3
    c9f4: aa0203f5     	mov	x21, x2
    c9f8: 940002da     	bl	0xd560 <_ZnwmRKSt9nothrow_t@plt>
    c9fc: b40001e0     	cbz	x0, 0xca38 <_ZN13MinkCBContextD2Ev+0x98c>
    ca00: 6f00e400     	movi	v0.2d, #0000000000000000
    ca04: aa0003e8     	mov	x8, x0
    ca08: 52800029     	mov	w9, #0x1                // =1
    ca0c: 2a1f03e0     	mov	w0, wzr
    ca10: b9000109     	str	w9, [x8]
    ca14: 90000009     	adrp	x9, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    ca18: 913ff129     	add	x9, x9, #0xffc
    ca1c: a900d917     	stp	x23, x22, [x8, #0x8]
    ca20: a901d115     	stp	x21, x20, [x8, #0x18]
    ca24: a9002269     	stp	x9, x8, [x19]
    ca28: 3c828100     	stur	q0, [x8, #0x28]
    ca2c: 3c838100     	stur	q0, [x8, #0x38]
    ca30: f900251f     	str	xzr, [x8, #0x48]
    ca34: 14000002     	b	0xca3c <_ZN13MinkCBContextD2Ev+0x990>
    ca38: 12800c00     	mov	w0, #-0x61              // =-97
    ca3c: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    ca40: f9400bf7     	ldr	x23, [sp, #0x10]
    ca44: a94257f6     	ldp	x22, x21, [sp, #0x20]
    ca48: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    ca4c: d65f03c0     	ret
    ca50: d10203ff     	sub	sp, sp, #0x80
    ca54: a9027bfd     	stp	x29, x30, [sp, #0x20]
    ca58: a9036ffc     	stp	x28, x27, [sp, #0x30]
    ca5c: a90467fa     	stp	x26, x25, [sp, #0x40]
    ca60: a9055ff8     	stp	x24, x23, [sp, #0x50]
    ca64: a90657f6     	stp	x22, x21, [sp, #0x60]
    ca68: a9074ff4     	stp	x20, x19, [sp, #0x70]
    ca6c: 910083fd     	add	x29, sp, #0x20
    ca70: d53bd059     	mrs	x25, TPIDR_EL0
    ca74: aa0003f3     	mov	x19, x0
    ca78: 9100a000     	add	x0, x0, #0x28
    ca7c: f9401728     	ldr	x8, [x25, #0x28]
    ca80: 2a0303f5     	mov	w21, w3
    ca84: aa0203f4     	mov	x20, x2
    ca88: 2a0103f6     	mov	w22, w1
    ca8c: f81f83a8     	stur	x8, [x29, #-0x8]
    ca90: 940001f0     	bl	0xd250 <pthread_mutex_lock@plt>
    ca94: 12003ec8     	and	w8, w22, #0xffff
    ca98: 529fffc9     	mov	w9, #0xfffe             // =65534
    ca9c: 6b09011f     	cmp	w8, w9
    caa0: 54000500     	b.eq	0xcb40 <_ZN13MinkCBContextD2Ev+0xa94>
    caa4: 529fffe9     	mov	w9, #0xffff             // =65535
    caa8: 6b09011f     	cmp	w8, w9
    caac: 540005c1     	b.ne	0xcb64 <_ZN13MinkCBContextD2Ev+0xab8>
    cab0: 350005c0     	cbnz	w0, 0xcb68 <_ZN13MinkCBContextD2Ev+0xabc>
    cab4: b9400268     	ldr	w8, [x19]
    cab8: 71000508     	subs	w8, w8, #0x1
    cabc: 54002066     	b.vs	0xcec8 <_ZN13MinkCBContextD2Ev+0xe1c>
    cac0: b9000268     	str	w8, [x19]
    cac4: 35000488     	cbnz	w8, 0xcb54 <_ZN13MinkCBContextD2Ev+0xaa8>
    cac8: d0ffffa2     	adrp	x2, 0x2000
    cacc: 91371c42     	add	x2, x2, #0xdc7
    cad0: d0ffffa3     	adrp	x3, 0x2000
    cad4: 9134ac63     	add	x3, x3, #0xd2b
    cad8: 52800060     	mov	w0, #0x3                // =3
    cadc: aa1f03e1     	mov	x1, xzr
    cae0: 528009e4     	mov	w4, #0x4f               // =79
    cae4: aa1303e5     	mov	x5, x19
    cae8: 9400017e     	bl	0xd0e0 <__android_log_print@plt>
    caec: aa1303f5     	mov	x21, x19
    caf0: f8418eb4     	ldr	x20, [x21, #0x18]!
    caf4: b4000194     	cbz	x20, 0xcb24 <_ZN13MinkCBContextD2Ev+0xa78>
    caf8: d503201f     	nop
    cafc: 100027a8     	adr	x8, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    cb00: f9401260     	ldr	x0, [x19, #0x20]
    cb04: cb080288     	sub	x8, x20, x8
    cb08: 93c80908     	ror	x8, x8, #0x2
    cb0c: f100111f     	cmp	x8, #0x4
    cb10: 54001de2     	b.hs	0xcecc <_ZN13MinkCBContextD2Ev+0xe20>
    cb14: 529fffe1     	mov	w1, #0xffff             // =65535
    cb18: aa1f03e2     	mov	x2, xzr
    cb1c: 2a1f03e3     	mov	w3, wzr
    cb20: d63f0280     	blr	x20
    cb24: 9100a260     	add	x0, x19, #0x28
    cb28: a9007ebf     	stp	xzr, xzr, [x21]
    cb2c: 940001cd     	bl	0xd260 <pthread_mutex_unlock@plt>
    cb30: aa1303e0     	mov	x0, x19
    cb34: 9400026f     	bl	0xd4f0 <_ZdlPv@plt>
    cb38: 2a1f03f7     	mov	w23, wzr
    cb3c: 14000017     	b	0xcb98 <_ZN13MinkCBContextD2Ev+0xaec>
    cb40: 35000140     	cbnz	w0, 0xcb68 <_ZN13MinkCBContextD2Ev+0xabc>
    cb44: b9400268     	ldr	w8, [x19]
    cb48: 31000508     	adds	w8, w8, #0x1
    cb4c: 54001b86     	b.vs	0xcebc <_ZN13MinkCBContextD2Ev+0xe10>
    cb50: b9000268     	str	w8, [x19]
    cb54: 9100a260     	add	x0, x19, #0x28
    cb58: 940001c2     	bl	0xd260 <pthread_mutex_unlock@plt>
    cb5c: 2a1f03f7     	mov	w23, wzr
    cb60: 1400000e     	b	0xcb98 <_ZN13MinkCBContextD2Ev+0xaec>
    cb64: 34000340     	cbz	w0, 0xcbcc <_ZN13MinkCBContextD2Ev+0xb20>
    cb68: 940001c6     	bl	0xd280 <__errno@plt>
    cb6c: aa0003f3     	mov	x19, x0
    cb70: b9400000     	ldr	w0, [x0]
    cb74: 9400027f     	bl	0xd570 <strerror@plt>
    cb78: b9400264     	ldr	w4, [x19]
    cb7c: aa0003e3     	mov	x3, x0
    cb80: d0ffffa2     	adrp	x2, 0x2000
    cb84: 912c3c42     	add	x2, x2, #0xb0f
    cb88: 528000c0     	mov	w0, #0x6                // =6
    cb8c: aa1f03e1     	mov	x1, xzr
    cb90: 94000154     	bl	0xd0e0 <__android_log_print@plt>
    cb94: 12800bf7     	mov	w23, #-0x60             // =-96
    cb98: f9401728     	ldr	x8, [x25, #0x28]
    cb9c: f85f83a9     	ldur	x9, [x29, #-0x8]
    cba0: eb09011f     	cmp	x8, x9
    cba4: 54001901     	b.ne	0xcec4 <_ZN13MinkCBContextD2Ev+0xe18>
    cba8: 2a1703e0     	mov	w0, w23
    cbac: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    cbb0: a94657f6     	ldp	x22, x21, [sp, #0x60]
    cbb4: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    cbb8: a94467fa     	ldp	x26, x25, [sp, #0x40]
    cbbc: a9436ffc     	ldp	x28, x27, [sp, #0x30]
    cbc0: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    cbc4: 910203ff     	add	sp, sp, #0x80
    cbc8: d65f03c0     	ret
    cbcc: f9400677     	ldr	x23, [x19, #0x8]
    cbd0: 910023e1     	add	x1, sp, #0x8
    cbd4: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    cbd8: 9400026a     	bl	0xd580 <clock_gettime@plt>
    cbdc: f94007e9     	ldr	x9, [sp, #0x8]
    cbe0: 52807d0a     	mov	w10, #0x3e8             // =1000
    cbe4: 9b0a7d28     	mul	x8, x9, x10
    cbe8: 9b4a7d29     	smulh	x9, x9, x10
    cbec: eb88fd3f     	cmp	x9, x8, asr #63
    cbf0: 54001681     	b.ne	0xcec0 <_ZN13MinkCBContextD2Ev+0xe14>
    cbf4: d2869b7b     	mov	x27, #0x34db            // =13531
    cbf8: f9400be9     	ldr	x9, [sp, #0x10]
    cbfc: f2baf6db     	movk	x27, #0xd7b6, lsl #16
    cc00: f2dbd05b     	movk	x27, #0xde82, lsl #32
    cc04: f2e8637b     	movk	x27, #0x431b, lsl #48
    cc08: 9b5b7d29     	smulh	x9, x9, x27
    cc0c: 9352fd2a     	asr	x10, x9, #18
    cc10: 8b49fd49     	add	x9, x10, x9, lsr #63
    cc14: ab090108     	adds	x8, x8, x9
    cc18: 54001526     	b.vs	0xcebc <_ZN13MinkCBContextD2Ev+0xe10>
    cc1c: ab17011c     	adds	x28, x8, x23
    cc20: 540014e6     	b.vs	0xcebc <_ZN13MinkCBContextD2Ev+0xe10>
    cc24: d503201f     	nop
    cc28: 10001e5a     	adr	x26, 0xcff0 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x10>
    cc2c: 52807d18     	mov	w24, #0x3e8             // =1000
    cc30: a9418277     	ldp	x23, x0, [x19, #0x18]
    cc34: cb1a02e8     	sub	x8, x23, x26
    cc38: 93c80908     	ror	x8, x8, #0x2
    cc3c: f100111f     	cmp	x8, #0x4
    cc40: 540007a2     	b.hs	0xcd34 <_ZN13MinkCBContextD2Ev+0xc88>
    cc44: 2a1603e1     	mov	w1, w22
    cc48: aa1403e2     	mov	x2, x20
    cc4c: 2a1503e3     	mov	w3, w21
    cc50: d63f02e0     	blr	x23
    cc54: 2a0003f7     	mov	w23, w0
    cc58: 910023e1     	add	x1, sp, #0x8
    cc5c: 2a1f03e0     	mov	w0, wzr
    cc60: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    cc64: 94000247     	bl	0xd580 <clock_gettime@plt>
    cc68: f94007e9     	ldr	x9, [sp, #0x8]
    cc6c: 9b187d28     	mul	x8, x9, x24
    cc70: 9b587d29     	smulh	x9, x9, x24
    cc74: eb88fd3f     	cmp	x9, x8, asr #63
    cc78: 54001241     	b.ne	0xcec0 <_ZN13MinkCBContextD2Ev+0xe14>
    cc7c: f9400be9     	ldr	x9, [sp, #0x10]
    cc80: 9b5b7d29     	smulh	x9, x9, x27
    cc84: 9352fd2a     	asr	x10, x9, #18
    cc88: 8b49fd49     	add	x9, x10, x9, lsr #63
    cc8c: ab090108     	adds	x8, x8, x9
    cc90: 54001166     	b.vs	0xcebc <_ZN13MinkCBContextD2Ev+0xe10>
    cc94: eb1c011f     	cmp	x8, x28
    cc98: 5400060a     	b.ge	0xcd58 <_ZN13MinkCBContextD2Ev+0xcac>
    cc9c: 31018eff     	cmn	w23, #0x63
    cca0: 54000221     	b.ne	0xcce4 <_ZN13MinkCBContextD2Ev+0xc38>
    cca4: d29ef9e9     	mov	x9, #0xf7cf             // =63439
    cca8: f9400a68     	ldr	x8, [x19, #0x10]
    ccac: 910023e0     	add	x0, sp, #0x8
    ccb0: f2bc6a69     	movk	x9, #0xe353, lsl #16
    ccb4: aa1f03e1     	mov	x1, xzr
    ccb8: f2d374a9     	movk	x9, #0x9ba5, lsl #32
    ccbc: f2e41889     	movk	x9, #0x20c4, lsl #48
    ccc0: 9b497d09     	smulh	x9, x8, x9
    ccc4: 9347fd2a     	asr	x10, x9, #7
    ccc8: 8b49fd49     	add	x9, x10, x9, lsr #63
    cccc: 5288480a     	mov	w10, #0x4240            // =16960
    ccd0: 72a001ea     	movk	w10, #0xf, lsl #16
    ccd4: 9b18a128     	msub	x8, x9, x24, x8
    ccd8: 9b0a7d08     	mul	x8, x8, x10
    ccdc: a900a3e9     	stp	x9, x8, [sp, #0x8]
    cce0: 9400022c     	bl	0xd590 <nanosleep@plt>
    cce4: 910023e1     	add	x1, sp, #0x8
    cce8: 2a1f03e0     	mov	w0, wzr
    ccec: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    ccf0: 94000224     	bl	0xd580 <clock_gettime@plt>
    ccf4: f94007e9     	ldr	x9, [sp, #0x8]
    ccf8: 9b187d28     	mul	x8, x9, x24
    ccfc: 9b587d29     	smulh	x9, x9, x24
    cd00: eb88fd3f     	cmp	x9, x8, asr #63
    cd04: 54000de1     	b.ne	0xcec0 <_ZN13MinkCBContextD2Ev+0xe14>
    cd08: f9400be9     	ldr	x9, [sp, #0x10]
    cd0c: 9b5b7d29     	smulh	x9, x9, x27
    cd10: 9352fd2a     	asr	x10, x9, #18
    cd14: 8b49fd49     	add	x9, x10, x9, lsr #63
    cd18: ab090108     	adds	x8, x8, x9
    cd1c: 54000d06     	b.vs	0xcebc <_ZN13MinkCBContextD2Ev+0xe10>
    cd20: 31018eff     	cmn	w23, #0x63
    cd24: 540001a1     	b.ne	0xcd58 <_ZN13MinkCBContextD2Ev+0xcac>
    cd28: eb1c011f     	cmp	x8, x28
    cd2c: 54fff82b     	b.lt	0xcc30 <_ZN13MinkCBContextD2Ev+0xb84>
    cd30: 1400000a     	b	0xcd58 <_ZN13MinkCBContextD2Ev+0xcac>
    cd34: f90003e0     	str	x0, [sp]
    cd38: d2955a80     	mov	x0, #0xaad4             // =43732
    cd3c: aa1703e1     	mov	x1, x23
    cd40: f2bcf880     	movk	x0, #0xe7c4, lsl #16
    cd44: f2c518a0     	movk	x0, #0x28c5, lsl #32
    cd48: f2e4cac0     	movk	x0, #0x2656, lsl #48
    cd4c: 9400010d     	bl	0xd180 <__cfi_slowpath@plt>
    cd50: f94003e0     	ldr	x0, [sp]
    cd54: 17ffffbc     	b	0xcc44 <_ZN13MinkCBContextD2Ev+0xb98>
    cd58: 34000177     	cbz	w23, 0xcd84 <_ZN13MinkCBContextD2Ev+0xcd8>
    cd5c: 31018eff     	cmn	w23, #0x63
    cd60: 54000a81     	b.ne	0xceb0 <_ZN13MinkCBContextD2Ev+0xe04>
    cd64: f0ffffa2     	adrp	x2, 0x3000
    cd68: 91065c42     	add	x2, x2, #0x197
    cd6c: d0ffffa3     	adrp	x3, 0x2000
    cd70: 913e9063     	add	x3, x3, #0xfa4
    cd74: 528000c0     	mov	w0, #0x6                // =6
    cd78: aa1f03e1     	mov	x1, xzr
    cd7c: 940000d9     	bl	0xd0e0 <__android_log_print@plt>
    cd80: 1400004c     	b	0xceb0 <_ZN13MinkCBContextD2Ev+0xe04>
    cd84: 530c3ea8     	ubfx	w8, w21, #12, #4
    cd88: 34000928     	cbz	w8, 0xceac <_ZN13MinkCBContextD2Ev+0xe00>
    cd8c: 53041ea9     	ubfx	w9, w21, #4, #4
    cd90: 12000eaa     	and	w10, w21, #0xf
    cd94: 53082eab     	ubfx	w11, w21, #8, #4
    cd98: aa1f03f6     	mov	x22, xzr
    cd9c: 0b0a0129     	add	w9, w9, w10
    cda0: 0b0b012a     	add	w10, w9, w11
    cda4: 0b080148     	add	w8, w10, w8
    cda8: 91000549     	add	x9, x10, #0x1
    cdac: 8b0a1298     	add	x24, x20, x10, lsl #4
    cdb0: eb08013f     	cmp	x9, x8
    cdb4: f90003ea     	str	x10, [sp]
    cdb8: 9a8a9508     	csinc	x8, x8, x10, ls
    cdbc: cb080154     	sub	x20, x10, x8
    cdc0: 14000010     	b	0xce00 <_ZN13MinkCBContextD2Ev+0xd54>
    cdc4: 6f00e400     	movi	v0.2d, #0000000000000000
    cdc8: 52800028     	mov	w8, #0x1                // =1
    cdcc: a900f017     	stp	x23, x28, [x0, #0x8]
    cdd0: b9000008     	str	w8, [x0]
    cdd4: 90000008     	adrp	x8, 0xc000 <_ZN13MinkCBContextC2Emmi+0x374>
    cdd8: 913ff108     	add	x8, x8, #0xffc
    cddc: a901d41b     	stp	x27, x21, [x0, #0x18]
    cde0: f900241f     	str	xzr, [x0, #0x48]
    cde4: 3c828000     	stur	q0, [x0, #0x28]
    cde8: 3c838000     	stur	q0, [x0, #0x38]
    cdec: a9000308     	stp	x8, x0, [x24]
    cdf0: 910006d6     	add	x22, x22, #0x1
    cdf4: 91004318     	add	x24, x24, #0x10
    cdf8: ab16029f     	cmn	x20, x22
    cdfc: 54000580     	b.eq	0xceac <_ZN13MinkCBContextD2Ev+0xe00>
    ce00: f940031b     	ldr	x27, [x24]
    ce04: f9400e68     	ldr	x8, [x19, #0x18]
    ce08: eb08037f     	cmp	x27, x8
    ce0c: 54ffff21     	b.ne	0xcdf0 <_ZN13MinkCBContextD2Ev+0xd44>
    ce10: 90000021     	adrp	x1, 0x10000
    ce14: a940f277     	ldp	x23, x28, [x19, #0x8]
    ce18: f9400715     	ldr	x21, [x24, #0x8]
    ce1c: f941d421     	ldr	x1, [x1, #0x3a8]
    ce20: 52800a00     	mov	w0, #0x50               // =80
    ce24: 940001cf     	bl	0xd560 <_ZnwmRKSt9nothrow_t@plt>
    ce28: b5fffce0     	cbnz	x0, 0xcdc4 <_ZN13MinkCBContextD2Ev+0xd18>
    ce2c: d0ffffa2     	adrp	x2, 0x2000
    ce30: 9130e842     	add	x2, x2, #0xc3a
    ce34: d0ffffa3     	adrp	x3, 0x2000
    ce38: 913e9063     	add	x3, x3, #0xfa4
    ce3c: 528000c0     	mov	w0, #0x6                // =6
    ce40: aa1f03e1     	mov	x1, xzr
    ce44: 12800c04     	mov	w4, #-0x61              // =-97
    ce48: 12800c17     	mov	w23, #-0x61             // =-97
    ce4c: 940000a5     	bl	0xd0e0 <__android_log_print@plt>
    ce50: f94003e9     	ldr	x9, [sp]
    ce54: 8b160128     	add	x8, x9, x22
    ce58: eb09011f     	cmp	x8, x9
    ce5c: 540002a9     	b.ls	0xceb0 <_ZN13MinkCBContextD2Ev+0xe04>
    ce60: f9400314     	ldr	x20, [x24]
    ce64: b4000154     	cbz	x20, 0xce8c <_ZN13MinkCBContextD2Ev+0xde0>
    ce68: cb1a0288     	sub	x8, x20, x26
    ce6c: f9400700     	ldr	x0, [x24, #0x8]
    ce70: 93c80908     	ror	x8, x8, #0x2
    ce74: f100111f     	cmp	x8, #0x4
    ce78: 540003e2     	b.hs	0xcef4 <_ZN13MinkCBContextD2Ev+0xe48>
    ce7c: 529fffe1     	mov	w1, #0xffff             // =65535
    ce80: aa1f03e2     	mov	x2, xzr
    ce84: 2a1f03e3     	mov	w3, wzr
    ce88: d63f0280     	blr	x20
    ce8c: f10006df     	cmp	x22, #0x1
    ce90: a9007f1f     	stp	xzr, xzr, [x24]
    ce94: 540000e0     	b.eq	0xceb0 <_ZN13MinkCBContextD2Ev+0xe04>
    ce98: d10006c8     	sub	x8, x22, #0x1
    ce9c: f1000508     	subs	x8, x8, #0x1
    cea0: a9007f1f     	stp	xzr, xzr, [x24]
    cea4: 54ffffc1     	b.ne	0xce9c <_ZN13MinkCBContextD2Ev+0xdf0>
    cea8: 14000002     	b	0xceb0 <_ZN13MinkCBContextD2Ev+0xe04>
    ceac: 2a1f03f7     	mov	w23, wzr
    ceb0: 9100a260     	add	x0, x19, #0x28
    ceb4: 940000eb     	bl	0xd260 <pthread_mutex_unlock@plt>
    ceb8: 17ffff38     	b	0xcb98 <_ZN13MinkCBContextD2Ev+0xaec>
    cebc: 97ffec9c     	bl	0x812c <.text+0x12c>
    cec0: 97ffeccf     	bl	0x81fc <.text+0x1fc>
    cec4: 940001d7     	bl	0xd620 <__stack_chk_fail@plt>
    cec8: 97ffecb3     	bl	0x8194 <.text+0x194>
    cecc: d2955a88     	mov	x8, #0xaad4             // =43732
    ced0: aa0003f6     	mov	x22, x0
    ced4: aa1403e1     	mov	x1, x20
    ced8: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    cedc: f2c518a8     	movk	x8, #0x28c5, lsl #32
    cee0: f2e4cac8     	movk	x8, #0x2656, lsl #48
    cee4: aa0803e0     	mov	x0, x8
    cee8: 940000a6     	bl	0xd180 <__cfi_slowpath@plt>
    ceec: aa1603e0     	mov	x0, x22
    cef0: 17ffff09     	b	0xcb14 <_ZN13MinkCBContextD2Ev+0xa68>
    cef4: d2955a88     	mov	x8, #0xaad4             // =43732
    cef8: aa0003f5     	mov	x21, x0
    cefc: aa1403e1     	mov	x1, x20
    cf00: f2bcf888     	movk	x8, #0xe7c4, lsl #16
    cf04: f2c518a8     	movk	x8, #0x28c5, lsl #32
    cf08: f2e4cac8     	movk	x8, #0x2656, lsl #48
    cf0c: aa0803e0     	mov	x0, x8
    cf10: 9400009c     	bl	0xd180 <__cfi_slowpath@plt>
    cf14: aa1503e0     	mov	x0, x21
    cf18: 17ffffd9     	b	0xce7c <_ZN13MinkCBContextD2Ev+0xdd0>
    cf1c: 00000000     	udf	#0x0

000000000000cf20 <TZCom_getRootEnvObject>:
    cf20: 17ffee87     	b	0x893c <.text+0x93c>

000000000000cf24 <TZCom_getClientEnvObject>:
    cf24: 17ffee8b     	b	0x8950 <.text+0x950>
		...

000000000000cf30 <TZCom_getClientEnvObjectWithCreds>:
    cf30: 17ffef79     	b	0x8d14 <.text+0xd14>
		...

000000000000cf40 <TZCom_getFdObject>:
    cf40: 17ffefdf     	b	0x8ebc <.text+0xebc>
		...

000000000000cf50 <_ZN13MinkCBContext6workerEPv>:
    cf50: 17fff9a7     	b	0xb5ec <_ZN13MinkCBContext31WaitTillAcceptThreadsAreCreatedEv+0x60>
		...

000000000000cf60 <_Z27minkcbserver_signal_handleri>:
    cf60: 17fffb41     	b	0xbc64 <_ZN13MinkCBContext8shutdownEv+0x118>
		...

000000000000cf70 <TZCom_getRootEnvObjectWithCB>:
    cf70: 17ffee77     	b	0x894c <.text+0x94c>

000000000000cf74 <MinkDescriptor_getRootEnv>:
    cf74: 17fffc75     	b	0xc148 <_ZN13MinkCBContextD2Ev+0x9c>
		...

000000000000cf80 <MinkDescriptor_shutdownCBService>:
    cf80: 17fffd86     	b	0xc598 <_ZN13MinkCBContextD2Ev+0x4ec>
		...

000000000000cf90 <_Z8CIO_openPKvmP6Object>:
    cf90: 17fffda8     	b	0xc630 <_ZN13MinkCBContextD2Ev+0x584>
		...

000000000000cfa0 <FdWrapper_delete>:
    cfa0: 17fffe14     	b	0xc7f0 <_ZN13MinkCBContextD2Ev+0x744>
		...

000000000000cfb0 <FdWrapper_release>:
    cfb0: 17fffe20     	b	0xc830 <_ZN13MinkCBContextD2Ev+0x784>
		...

000000000000cfc0 <FdWrapperFromObject>:
    cfc0: 17fffe33     	b	0xc88c <_ZN13MinkCBContextD2Ev+0x7e0>
		...

000000000000cfd0 <FdWrapper_new>:
    cfd0: 17fffe65     	b	0xc964 <_ZN13MinkCBContextD2Ev+0x8b8>
		...

000000000000cfe0 <_Z23TimedRetryForwarder_newmm6ObjectPS_>:
    cfe0: 17fffe79     	b	0xc9c4 <_ZN13MinkCBContextD2Ev+0x918>
		...
    cff0: 17fff381     	b	0x9df4 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object+0x21c>
    cff4: 17fffdaf     	b	0xc6b0 <_ZN13MinkCBContextD2Ev+0x604>
    cff8: 17fffe2a     	b	0xc8a0 <_ZN13MinkCBContextD2Ev+0x7f4>
    cffc: 17fffe95     	b	0xca50 <_ZN13MinkCBContextD2Ev+0x9a4>
    d000: d503245f     	bti	c
    d004: f0000030     	adrp	x16, 0x14000
    d008: 39404210     	ldrb	w16, [x16, #0x10]
    d00c: 34000070     	cbz	w16, 0xd018 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x38>
    d010: b8e00020     	ldaddal	w0, w0, [x1]
    d014: d65f03c0     	ret
    d018: 2a0003f0     	mov	w16, w0
    d01c: 885ffc20     	ldaxr	w0, [x1]
    d020: 0b100011     	add	w17, w0, w16
    d024: 880ffc31     	stlxr	w15, w17, [x1]
    d028: 35ffffaf     	cbnz	w15, 0xd01c <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x3c>
    d02c: d65f03c0     	ret
    d030: d503245f     	bti	c
    d034: f0000030     	adrp	x16, 0x14000
    d038: 39404210     	ldrb	w16, [x16, #0x10]
    d03c: 34000070     	cbz	w16, 0xd048 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x68>
    d040: f8200020     	ldadd	x0, x0, [x1]
    d044: d65f03c0     	ret
    d048: aa0003f0     	mov	x16, x0
    d04c: c85f7c20     	ldxr	x0, [x1]
    d050: 8b100011     	add	x17, x0, x16
    d054: c80f7c31     	stxr	w15, x17, [x1]
    d058: 35ffffaf     	cbnz	w15, 0xd04c <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x6c>
    d05c: d65f03c0     	ret
    d060: d503245f     	bti	c
    d064: f0000030     	adrp	x16, 0x14000
    d068: 39404210     	ldrb	w16, [x16, #0x10]
    d06c: 34000070     	cbz	w16, 0xd078 <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x98>
    d070: f8e00020     	ldaddal	x0, x0, [x1]
    d074: d65f03c0     	ret
    d078: aa0003f0     	mov	x16, x0
    d07c: c85ffc20     	ldaxr	x0, [x1]
    d080: 8b100011     	add	x17, x0, x16
    d084: c80ffc31     	stlxr	w15, x17, [x1]
    d088: 35ffffaf     	cbnz	w15, 0xd07c <_Z23TimedRetryForwarder_newmm6ObjectPS_+0x9c>
    d08c: d65f03c0     	ret

Disassembly of section .plt:

000000000000d090 <.plt>:
    d090: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    d094: f0000010     	adrp	x16, 0x10000
    d098: f941e611     	ldr	x17, [x16, #0x3c8]
    d09c: 910f2210     	add	x16, x16, #0x3c8
    d0a0: d61f0220     	br	x17
    d0a4: d503201f     	nop
    d0a8: d503201f     	nop
    d0ac: d503201f     	nop

000000000000d0b0 <__cxa_finalize@plt>:
    d0b0: f0000010     	adrp	x16, 0x10000
    d0b4: f941ea11     	ldr	x17, [x16, #0x3d0]
    d0b8: 910f4210     	add	x16, x16, #0x3d0
    d0bc: d61f0220     	br	x17

000000000000d0c0 <__cxa_atexit@plt>:
    d0c0: f0000010     	adrp	x16, 0x10000
    d0c4: f941ee11     	ldr	x17, [x16, #0x3d8]
    d0c8: 910f6210     	add	x16, x16, #0x3d8
    d0cc: d61f0220     	br	x17

000000000000d0d0 <MinkDescriptor_getRootEnv@plt>:
    d0d0: f0000010     	adrp	x16, 0x10000
    d0d4: f941f211     	ldr	x17, [x16, #0x3e0]
    d0d8: 910f8210     	add	x16, x16, #0x3e0
    d0dc: d61f0220     	br	x17

000000000000d0e0 <__android_log_print@plt>:
    d0e0: f0000010     	adrp	x16, 0x10000
    d0e4: f941f611     	ldr	x17, [x16, #0x3e8]
    d0e8: 910fa210     	add	x16, x16, #0x3e8
    d0ec: d61f0220     	br	x17

000000000000d0f0 <free@plt>:
    d0f0: f0000010     	adrp	x16, 0x10000
    d0f4: f941fa11     	ldr	x17, [x16, #0x3f0]
    d0f8: 910fc210     	add	x16, x16, #0x3f0
    d0fc: d61f0220     	br	x17

000000000000d100 <calloc@plt>:
    d100: f0000010     	adrp	x16, 0x10000
    d104: f941fe11     	ldr	x17, [x16, #0x3f8]
    d108: 910fe210     	add	x16, x16, #0x3f8
    d10c: d61f0220     	br	x17

000000000000d110 <QCBOREncode_Init@plt>:
    d110: f0000010     	adrp	x16, 0x10000
    d114: f9420211     	ldr	x17, [x16, #0x400]
    d118: 91100210     	add	x16, x16, #0x400
    d11c: d61f0220     	br	x17

000000000000d120 <QCBOREncode_OpenMap_3@plt>:
    d120: f0000010     	adrp	x16, 0x10000
    d124: f9420611     	ldr	x17, [x16, #0x408]
    d128: 91102210     	add	x16, x16, #0x408
    d12c: d61f0220     	br	x17

000000000000d130 <QCBOREncode_AddInt64_3@plt>:
    d130: f0000010     	adrp	x16, 0x10000
    d134: f9420a11     	ldr	x17, [x16, #0x410]
    d138: 91104210     	add	x16, x16, #0x410
    d13c: d61f0220     	br	x17

000000000000d140 <getuid@plt>:
    d140: f0000010     	adrp	x16, 0x10000
    d144: f9420e11     	ldr	x17, [x16, #0x418]
    d148: 91106210     	add	x16, x16, #0x418
    d14c: d61f0220     	br	x17

000000000000d150 <_ZNSt3__16chrono12system_clock3nowEv@plt>:
    d150: f0000010     	adrp	x16, 0x10000
    d154: f9421211     	ldr	x17, [x16, #0x420]
    d158: 91108210     	add	x16, x16, #0x420
    d15c: d61f0220     	br	x17

000000000000d160 <QCBOREncode_CloseArray@plt>:
    d160: f0000010     	adrp	x16, 0x10000
    d164: f9421611     	ldr	x17, [x16, #0x428]
    d168: 9110a210     	add	x16, x16, #0x428
    d16c: d61f0220     	br	x17

000000000000d170 <QCBOREncode_Finish2@plt>:
    d170: f0000010     	adrp	x16, 0x10000
    d174: f9421a11     	ldr	x17, [x16, #0x430]
    d178: 9110c210     	add	x16, x16, #0x430
    d17c: d61f0220     	br	x17

000000000000d180 <__cfi_slowpath@plt>:
    d180: f0000010     	adrp	x16, 0x10000
    d184: f9421e11     	ldr	x17, [x16, #0x438]
    d188: 9110e210     	add	x16, x16, #0x438
    d18c: d61f0220     	br	x17

000000000000d190 <_ZN13MinkCBContext15getLocObjHandleE6ObjectPi@plt>:
    d190: f0000010     	adrp	x16, 0x10000
    d194: f9422211     	ldr	x17, [x16, #0x440]
    d198: 91110210     	add	x16, x16, #0x440
    d19c: d61f0220     	br	x17

000000000000d1a0 <_ZN13MinkCBContext16clearLocalMemObjEi@plt>:
    d1a0: f0000010     	adrp	x16, 0x10000
    d1a4: f9422611     	ldr	x17, [x16, #0x448]
    d1a8: 91112210     	add	x16, x16, #0x448
    d1ac: d61f0220     	br	x17

000000000000d1b0 <_ZN13MinkCBContext13clearLocalObjEi@plt>:
    d1b0: f0000010     	adrp	x16, 0x10000
    d1b4: f9422a11     	ldr	x17, [x16, #0x450]
    d1b8: 91114210     	add	x16, x16, #0x450
    d1bc: d61f0220     	br	x17

000000000000d1c0 <_ZN13MinkCBContext11getLocalObjEiP6Object@plt>:
    d1c0: f0000010     	adrp	x16, 0x10000
    d1c4: f9422e11     	ldr	x17, [x16, #0x458]
    d1c8: 91116210     	add	x16, x16, #0x458
    d1cc: d61f0220     	br	x17

000000000000d1d0 <_ZN13MinkCBContext19getObjectFromHandleEiR6Object@plt>:
    d1d0: f0000010     	adrp	x16, 0x10000
    d1d4: f9423211     	ldr	x17, [x16, #0x460]
    d1d8: 91118210     	add	x16, x16, #0x460
    d1dc: d61f0220     	br	x17

000000000000d1e0 <_ZN13MinkCBContext19getHandleFromObjectE6ObjectRi@plt>:
    d1e0: f0000010     	adrp	x16, 0x10000
    d1e4: f9423611     	ldr	x17, [x16, #0x468]
    d1e8: 9111a210     	add	x16, x16, #0x468
    d1ec: d61f0220     	br	x17

000000000000d1f0 <_ZN13MinkCBContext16marshalRequestInEP16smcinvoke_acceptP9ObjectArg@plt>:
    d1f0: f0000010     	adrp	x16, 0x10000
    d1f4: f9423a11     	ldr	x17, [x16, #0x470]
    d1f8: 9111c210     	add	x16, x16, #0x470
    d1fc: d61f0220     	br	x17

000000000000d200 <_ZN13MinkCBContext18marshalResponseOutEP16smcinvoke_acceptP9ObjectArg@plt>:
    d200: f0000010     	adrp	x16, 0x10000
    d204: f9423e11     	ldr	x17, [x16, #0x478]
    d208: 9111e210     	add	x16, x16, #0x478
    d20c: d61f0220     	br	x17

000000000000d210 <_ZN13MinkCBContext7worker2EPS_@plt>:
    d210: f0000010     	adrp	x16, 0x10000
    d214: f9424211     	ldr	x17, [x16, #0x480]
    d218: 91120210     	add	x16, x16, #0x480
    d21c: d61f0220     	br	x17

000000000000d220 <_ZN13MinkCBContext8shutdownEv@plt>:
    d220: f0000010     	adrp	x16, 0x10000
    d224: f9424611     	ldr	x17, [x16, #0x488]
    d228: 91122210     	add	x16, x16, #0x488
    d22c: d61f0220     	br	x17

000000000000d230 <_ZN13MinkCBContextC1Emmi@plt>:
    d230: f0000010     	adrp	x16, 0x10000
    d234: f9424a11     	ldr	x17, [x16, #0x490]
    d238: 91124210     	add	x16, x16, #0x490
    d23c: d61f0220     	br	x17

000000000000d240 <_ZN13MinkCBContextD1Ev@plt>:
    d240: f0000010     	adrp	x16, 0x10000
    d244: f9424e11     	ldr	x17, [x16, #0x498]
    d248: 91126210     	add	x16, x16, #0x498
    d24c: d61f0220     	br	x17

000000000000d250 <pthread_mutex_lock@plt>:
    d250: f0000010     	adrp	x16, 0x10000
    d254: f9425211     	ldr	x17, [x16, #0x4a0]
    d258: 91128210     	add	x16, x16, #0x4a0
    d25c: d61f0220     	br	x17

000000000000d260 <pthread_mutex_unlock@plt>:
    d260: f0000010     	adrp	x16, 0x10000
    d264: f9425611     	ldr	x17, [x16, #0x4a8]
    d268: 9112a210     	add	x16, x16, #0x4a8
    d26c: d61f0220     	br	x17

000000000000d270 <ioctl@plt>:
    d270: f0000010     	adrp	x16, 0x10000
    d274: f9425a11     	ldr	x17, [x16, #0x4b0]
    d278: 9112c210     	add	x16, x16, #0x4b0
    d27c: d61f0220     	br	x17

000000000000d280 <__errno@plt>:
    d280: f0000010     	adrp	x16, 0x10000
    d284: f9425e11     	ldr	x17, [x16, #0x4b8]
    d288: 9112e210     	add	x16, x16, #0x4b8
    d28c: d61f0220     	br	x17

000000000000d290 <_ZNSt9exceptionD2Ev@plt>:
    d290: f0000010     	adrp	x16, 0x10000
    d294: f9426211     	ldr	x17, [x16, #0x4c0]
    d298: 91130210     	add	x16, x16, #0x4c0
    d29c: d61f0220     	br	x17

000000000000d2a0 <pthread_cond_wait@plt>:
    d2a0: f0000010     	adrp	x16, 0x10000
    d2a4: f9426611     	ldr	x17, [x16, #0x4c8]
    d2a8: 91132210     	add	x16, x16, #0x4c8
    d2ac: d61f0220     	br	x17

000000000000d2b0 <usleep@plt>:
    d2b0: f0000010     	adrp	x16, 0x10000
    d2b4: f9426a11     	ldr	x17, [x16, #0x4d0]
    d2b8: 91134210     	add	x16, x16, #0x4d0
    d2bc: d61f0220     	br	x17

000000000000d2c0 <pthread_self@plt>:
    d2c0: f0000010     	adrp	x16, 0x10000
    d2c4: f9426e11     	ldr	x17, [x16, #0x4d8]
    d2c8: 91136210     	add	x16, x16, #0x4d8
    d2cc: d61f0220     	br	x17

000000000000d2d0 <sigsetjmp@plt>:
    d2d0: f0000010     	adrp	x16, 0x10000
    d2d4: f9427211     	ldr	x17, [x16, #0x4e0]
    d2d8: 91138210     	add	x16, x16, #0x4e0
    d2dc: d61f0220     	br	x17

000000000000d2e0 <sigemptyset@plt>:
    d2e0: f0000010     	adrp	x16, 0x10000
    d2e4: f9427611     	ldr	x17, [x16, #0x4e8]
    d2e8: 9113a210     	add	x16, x16, #0x4e8
    d2ec: d61f0220     	br	x17

000000000000d2f0 <sigaddset@plt>:
    d2f0: f0000010     	adrp	x16, 0x10000
    d2f4: f9427a11     	ldr	x17, [x16, #0x4f0]
    d2f8: 9113c210     	add	x16, x16, #0x4f0
    d2fc: d61f0220     	br	x17

000000000000d300 <pthread_rwlock_tryrdlock@plt>:
    d300: f0000010     	adrp	x16, 0x10000
    d304: f9427e11     	ldr	x17, [x16, #0x4f8]
    d308: 9113e210     	add	x16, x16, #0x4f8
    d30c: d61f0220     	br	x17

000000000000d310 <pthread_rwlock_unlock@plt>:
    d310: f0000010     	adrp	x16, 0x10000
    d314: f9428211     	ldr	x17, [x16, #0x500]
    d318: 91140210     	add	x16, x16, #0x500
    d31c: d61f0220     	br	x17

000000000000d320 <pthread_sigmask@plt>:
    d320: f0000010     	adrp	x16, 0x10000
    d324: f9428611     	ldr	x17, [x16, #0x508]
    d328: 91142210     	add	x16, x16, #0x508
    d32c: d61f0220     	br	x17

000000000000d330 <close@plt>:
    d330: f0000010     	adrp	x16, 0x10000
    d334: f9428a11     	ldr	x17, [x16, #0x510]
    d338: 91144210     	add	x16, x16, #0x510
    d33c: d61f0220     	br	x17

000000000000d340 <pthread_exit@plt>:
    d340: f0000010     	adrp	x16, 0x10000
    d344: f9428e11     	ldr	x17, [x16, #0x518]
    d348: 91146210     	add	x16, x16, #0x518
    d34c: d61f0220     	br	x17

000000000000d350 <pause@plt>:
    d350: f0000010     	adrp	x16, 0x10000
    d354: f9429211     	ldr	x17, [x16, #0x520]
    d358: 91148210     	add	x16, x16, #0x520
    d35c: d61f0220     	br	x17

000000000000d360 <pthread_rwlock_wrlock@plt>:
    d360: f0000010     	adrp	x16, 0x10000
    d364: f9429611     	ldr	x17, [x16, #0x528]
    d368: 9114a210     	add	x16, x16, #0x528
    d36c: d61f0220     	br	x17

000000000000d370 <pthread_kill@plt>:
    d370: f0000010     	adrp	x16, 0x10000
    d374: f9429a11     	ldr	x17, [x16, #0x530]
    d378: 9114c210     	add	x16, x16, #0x530
    d37c: d61f0220     	br	x17

000000000000d380 <pthread_join@plt>:
    d380: f0000010     	adrp	x16, 0x10000
    d384: f9429e11     	ldr	x17, [x16, #0x538]
    d388: 9114e210     	add	x16, x16, #0x538
    d38c: d61f0220     	br	x17

000000000000d390 <siglongjmp@plt>:
    d390: f0000010     	adrp	x16, 0x10000
    d394: f942a211     	ldr	x17, [x16, #0x540]
    d398: 91150210     	add	x16, x16, #0x540
    d39c: d61f0220     	br	x17

000000000000d3a0 <sigaction@plt>:
    d3a0: f0000010     	adrp	x16, 0x10000
    d3a4: f942a611     	ldr	x17, [x16, #0x548]
    d3a8: 91152210     	add	x16, x16, #0x548
    d3ac: d61f0220     	br	x17

000000000000d3b0 <siginterrupt@plt>:
    d3b0: f0000010     	adrp	x16, 0x10000
    d3b4: f942aa11     	ldr	x17, [x16, #0x550]
    d3b8: 91154210     	add	x16, x16, #0x550
    d3bc: d61f0220     	br	x17

000000000000d3c0 <sigprocmask@plt>:
    d3c0: f0000010     	adrp	x16, 0x10000
    d3c4: f942ae11     	ldr	x17, [x16, #0x558]
    d3c8: 91156210     	add	x16, x16, #0x558
    d3cc: d61f0220     	br	x17

000000000000d3d0 <pthread_mutex_init@plt>:
    d3d0: f0000010     	adrp	x16, 0x10000
    d3d4: f942b211     	ldr	x17, [x16, #0x560]
    d3d8: 91158210     	add	x16, x16, #0x560
    d3dc: d61f0220     	br	x17

000000000000d3e0 <pthread_rwlock_init@plt>:
    d3e0: f0000010     	adrp	x16, 0x10000
    d3e4: f942b611     	ldr	x17, [x16, #0x568]
    d3e8: 9115a210     	add	x16, x16, #0x568
    d3ec: d61f0220     	br	x17

000000000000d3f0 <pthread_cond_init@plt>:
    d3f0: f0000010     	adrp	x16, 0x10000
    d3f4: f942ba11     	ldr	x17, [x16, #0x570]
    d3f8: 9115c210     	add	x16, x16, #0x570
    d3fc: d61f0220     	br	x17

000000000000d400 <pthread_attr_init@plt>:
    d400: f0000010     	adrp	x16, 0x10000
    d404: f942be11     	ldr	x17, [x16, #0x578]
    d408: 9115e210     	add	x16, x16, #0x578
    d40c: d61f0220     	br	x17

000000000000d410 <pthread_attr_setdetachstate@plt>:
    d410: f0000010     	adrp	x16, 0x10000
    d414: f942c211     	ldr	x17, [x16, #0x580]
    d418: 91160210     	add	x16, x16, #0x580
    d41c: d61f0220     	br	x17

000000000000d420 <pthread_create@plt>:
    d420: f0000010     	adrp	x16, 0x10000
    d424: f942c611     	ldr	x17, [x16, #0x588]
    d428: 91162210     	add	x16, x16, #0x588
    d42c: d61f0220     	br	x17

000000000000d430 <__cxa_allocate_exception@plt>:
    d430: f0000010     	adrp	x16, 0x10000
    d434: f942ca11     	ldr	x17, [x16, #0x590]
    d438: 91164210     	add	x16, x16, #0x590
    d43c: d61f0220     	br	x17

000000000000d440 <__cxa_throw@plt>:
    d440: f0000010     	adrp	x16, 0x10000
    d444: f942ce11     	ldr	x17, [x16, #0x598]
    d448: 91166210     	add	x16, x16, #0x598
    d44c: d61f0220     	br	x17

000000000000d450 <pthread_cond_signal@plt>:
    d450: f0000010     	adrp	x16, 0x10000
    d454: f942d211     	ldr	x17, [x16, #0x5a0]
    d458: 91168210     	add	x16, x16, #0x5a0
    d45c: d61f0220     	br	x17

000000000000d460 <__cxa_begin_catch@plt>:
    d460: f0000010     	adrp	x16, 0x10000
    d464: f942d611     	ldr	x17, [x16, #0x5a8]
    d468: 9116a210     	add	x16, x16, #0x5a8
    d46c: d61f0220     	br	x17

000000000000d470 <_ZSt9terminatev@plt>:
    d470: f0000010     	adrp	x16, 0x10000
    d474: f942da11     	ldr	x17, [x16, #0x5b0]
    d478: 9116c210     	add	x16, x16, #0x5b0
    d47c: d61f0220     	br	x17

000000000000d480 <pthread_mutex_destroy@plt>:
    d480: f0000010     	adrp	x16, 0x10000
    d484: f942de11     	ldr	x17, [x16, #0x5b8]
    d488: 9116e210     	add	x16, x16, #0x5b8
    d48c: d61f0220     	br	x17

000000000000d490 <pthread_rwlock_destroy@plt>:
    d490: f0000010     	adrp	x16, 0x10000
    d494: f942e211     	ldr	x17, [x16, #0x5c0]
    d498: 91170210     	add	x16, x16, #0x5c0
    d49c: d61f0220     	br	x17

000000000000d4a0 <pthread_cond_destroy@plt>:
    d4a0: f0000010     	adrp	x16, 0x10000
    d4a4: f942e611     	ldr	x17, [x16, #0x5c8]
    d4a8: 91172210     	add	x16, x16, #0x5c8
    d4ac: d61f0220     	br	x17

000000000000d4b0 <__cxa_end_catch@plt>:
    d4b0: f0000010     	adrp	x16, 0x10000
    d4b4: f942ea11     	ldr	x17, [x16, #0x5d0]
    d4b8: 91174210     	add	x16, x16, #0x5d0
    d4bc: d61f0220     	br	x17

000000000000d4c0 <__cxa_free_exception@plt>:
    d4c0: f0000010     	adrp	x16, 0x10000
    d4c4: f942ee11     	ldr	x17, [x16, #0x5d8]
    d4c8: 91176210     	add	x16, x16, #0x5d8
    d4cc: d61f0220     	br	x17

000000000000d4d0 <_ZNSt11logic_errorC2EPKc@plt>:
    d4d0: f0000010     	adrp	x16, 0x10000
    d4d4: f942f211     	ldr	x17, [x16, #0x5e0]
    d4d8: 91178210     	add	x16, x16, #0x5e0
    d4dc: d61f0220     	br	x17

000000000000d4e0 <_Znwm@plt>:
    d4e0: f0000010     	adrp	x16, 0x10000
    d4e4: f942f611     	ldr	x17, [x16, #0x5e8]
    d4e8: 9117a210     	add	x16, x16, #0x5e8
    d4ec: d61f0220     	br	x17

000000000000d4f0 <_ZdlPv@plt>:
    d4f0: f0000010     	adrp	x16, 0x10000
    d4f4: f942fa11     	ldr	x17, [x16, #0x5f0]
    d4f8: 9117c210     	add	x16, x16, #0x5f0
    d4fc: d61f0220     	br	x17

000000000000d500 <__open_2@plt>:
    d500: f0000010     	adrp	x16, 0x10000
    d504: f942fe11     	ldr	x17, [x16, #0x5f8]
    d508: 9117e210     	add	x16, x16, #0x5f8
    d50c: d61f0220     	br	x17

000000000000d510 <_ZNSt3__119__shared_weak_count4lockEv@plt>:
    d510: f0000010     	adrp	x16, 0x10000
    d514: f9430211     	ldr	x17, [x16, #0x600]
    d518: 91180210     	add	x16, x16, #0x600
    d51c: d61f0220     	br	x17

000000000000d520 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>:
    d520: f0000010     	adrp	x16, 0x10000
    d524: f9430611     	ldr	x17, [x16, #0x608]
    d528: 91182210     	add	x16, x16, #0x608
    d52c: d61f0220     	br	x17

000000000000d530 <_ZNSt3__119__shared_weak_countD2Ev@plt>:
    d530: f0000010     	adrp	x16, 0x10000
    d534: f9430a11     	ldr	x17, [x16, #0x610]
    d538: 91184210     	add	x16, x16, #0x610
    d53c: d61f0220     	br	x17

000000000000d540 <_Znam@plt>:
    d540: f0000010     	adrp	x16, 0x10000
    d544: f9430e11     	ldr	x17, [x16, #0x618]
    d548: 91186210     	add	x16, x16, #0x618
    d54c: d61f0220     	br	x17

000000000000d550 <_ZdaPv@plt>:
    d550: f0000010     	adrp	x16, 0x10000
    d554: f9431211     	ldr	x17, [x16, #0x620]
    d558: 91188210     	add	x16, x16, #0x620
    d55c: d61f0220     	br	x17

000000000000d560 <_ZnwmRKSt9nothrow_t@plt>:
    d560: f0000010     	adrp	x16, 0x10000
    d564: f9431611     	ldr	x17, [x16, #0x628]
    d568: 9118a210     	add	x16, x16, #0x628
    d56c: d61f0220     	br	x17

000000000000d570 <strerror@plt>:
    d570: f0000010     	adrp	x16, 0x10000
    d574: f9431a11     	ldr	x17, [x16, #0x630]
    d578: 9118c210     	add	x16, x16, #0x630
    d57c: d61f0220     	br	x17

000000000000d580 <clock_gettime@plt>:
    d580: f0000010     	adrp	x16, 0x10000
    d584: f9431e11     	ldr	x17, [x16, #0x638]
    d588: 9118e210     	add	x16, x16, #0x638
    d58c: d61f0220     	br	x17

000000000000d590 <nanosleep@plt>:
    d590: f0000010     	adrp	x16, 0x10000
    d594: f9432211     	ldr	x17, [x16, #0x640]
    d598: 91190210     	add	x16, x16, #0x640
    d59c: d61f0220     	br	x17

000000000000d5a0 <strlen@plt>:
    d5a0: f0000010     	adrp	x16, 0x10000
    d5a4: f9432611     	ldr	x17, [x16, #0x648]
    d5a8: 91192210     	add	x16, x16, #0x648
    d5ac: d61f0220     	br	x17

000000000000d5b0 <write@plt>:
    d5b0: f0000010     	adrp	x16, 0x10000
    d5b4: f9432a11     	ldr	x17, [x16, #0x650]
    d5b8: 91194210     	add	x16, x16, #0x650
    d5bc: d61f0220     	br	x17

000000000000d5c0 <android_set_abort_message@plt>:
    d5c0: f0000010     	adrp	x16, 0x10000
    d5c4: f9432e11     	ldr	x17, [x16, #0x658]
    d5c8: 91196210     	add	x16, x16, #0x658
    d5cc: d61f0220     	br	x17

000000000000d5d0 <abort@plt>:
    d5d0: f0000010     	adrp	x16, 0x10000
    d5d4: f9433211     	ldr	x17, [x16, #0x660]
    d5d8: 91198210     	add	x16, x16, #0x660
    d5dc: d61f0220     	br	x17

000000000000d5e0 <getauxval@plt>:
    d5e0: f0000010     	adrp	x16, 0x10000
    d5e4: f9433611     	ldr	x17, [x16, #0x668]
    d5e8: 9119a210     	add	x16, x16, #0x668
    d5ec: d61f0220     	br	x17

000000000000d5f0 <__system_property_get@plt>:
    d5f0: f0000010     	adrp	x16, 0x10000
    d5f4: f9433a11     	ldr	x17, [x16, #0x670]
    d5f8: 9119c210     	add	x16, x16, #0x670
    d5fc: d61f0220     	br	x17

000000000000d600 <strncmp@plt>:
    d600: f0000010     	adrp	x16, 0x10000
    d604: f9433e11     	ldr	x17, [x16, #0x678]
    d608: 9119e210     	add	x16, x16, #0x678
    d60c: d61f0220     	br	x17

000000000000d610 <memmove@plt>:
    d610: f0000010     	adrp	x16, 0x10000
    d614: f9434211     	ldr	x17, [x16, #0x680]
    d618: 911a0210     	add	x16, x16, #0x680
    d61c: d61f0220     	br	x17

000000000000d620 <__stack_chk_fail@plt>:
    d620: f0000010     	adrp	x16, 0x10000
    d624: f9434611     	ldr	x17, [x16, #0x688]
    d628: 911a2210     	add	x16, x16, #0x688
    d62c: d61f0220     	br	x17

000000000000d630 <vsnprintf@plt>:
    d630: f0000010     	adrp	x16, 0x10000
    d634: f9434a11     	ldr	x17, [x16, #0x690]
    d638: 911a4210     	add	x16, x16, #0x690
    d63c: d61f0220     	br	x17

000000000000d640 <_Unwind_Resume@plt>:
    d640: f0000010     	adrp	x16, 0x10000
    d644: f9434e11     	ldr	x17, [x16, #0x698]
    d648: 911a6210     	add	x16, x16, #0x698
    d64c: d61f0220     	br	x17

000000000000d650 <memcpy@plt>:
    d650: f0000010     	adrp	x16, 0x10000
    d654: f9435211     	ldr	x17, [x16, #0x6a0]
    d658: 911a8210     	add	x16, x16, #0x6a0
    d65c: d61f0220     	br	x17

000000000000d660 <memset@plt>:
    d660: f0000010     	adrp	x16, 0x10000
    d664: f9435611     	ldr	x17, [x16, #0x6a8]
    d668: 911aa210     	add	x16, x16, #0x6a8
    d66c: d61f0220     	br	x17
