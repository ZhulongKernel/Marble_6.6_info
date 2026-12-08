
/mnt/marble-vendor-original/lib64/libXMFaceFocus.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000061008 <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig>:
   611d0: 9407db88     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   611d4: f9403274     	ldr	x20, [x19, #0x60]
   611d8: b4000234     	cbz	x20, 0x6121c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x214>
   611dc: f9403668     	ldr	x8, [x19, #0x68]
   611e0: eb14011f     	cmp	x8, x20
   611e4: 54000160     	b.eq	0x61210 <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x208>
   611e8: aa0803f5     	mov	x21, x8
   611ec: 385e8ea9     	ldrb	w9, [x21, #-0x18]!
   611f0: 36000069     	tbz	w9, #0x0, 0x611fc <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x1f4>
   611f4: f85f8100     	ldur	x0, [x8, #-0x8]
   611f8: 9407db7e     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   611fc: eb15029f     	cmp	x20, x21
   61200: aa1503e8     	mov	x8, x21
   61204: 54ffff41     	b.ne	0x611ec <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x1e4>
   61208: f9403260     	ldr	x0, [x19, #0x60]
   6120c: 14000002     	b	0x61214 <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x20c>
   61210: aa1403e0     	mov	x0, x20
   61214: f9003674     	str	x20, [x19, #0x68]
   61218: 9407db76     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   6121c: 39412268     	ldrb	w8, [x19, #0x48]
   61220: 37000168     	tbnz	w8, #0x0, 0x6124c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x244>
   61224: 3940c268     	ldrb	w8, [x19, #0x30]
   61228: 370001a8     	tbnz	w8, #0x0, 0x6125c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x254>
   6122c: 39406268     	ldrb	w8, [x19, #0x18]
   61230: 370001e8     	tbnz	w8, #0x0, 0x6126c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x264>
   61234: 39400268     	ldrb	w8, [x19]
   61238: 37000228     	tbnz	w8, #0x0, 0x6127c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x274>
   6123c: a9427bfd     	ldp	x29, x30, [sp, #0x20]
   61240: a9414ff4     	ldp	x20, x19, [sp, #0x10]
   61244: f84307f5     	ldr	x21, [sp], #0x30
   61248: d65f03c0     	ret
   6124c: f9402e60     	ldr	x0, [x19, #0x58]
   61250: 9407db68     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   61254: 3940c268     	ldrb	w8, [x19, #0x30]
   61258: 3607fea8     	tbz	w8, #0x0, 0x6122c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x224>
   6125c: f9402260     	ldr	x0, [x19, #0x40]
   61260: 9407db64     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   61264: 39406268     	ldrb	w8, [x19, #0x18]
   61268: 3607fe68     	tbz	w8, #0x0, 0x61234 <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x22c>
   6126c: f9401660     	ldr	x0, [x19, #0x28]
   61270: 9407db60     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   61274: 39400268     	ldrb	w8, [x19]
   61278: 3607fe28     	tbz	w8, #0x0, 0x6123c <_ZN9XMFaceImp18updateTrackerParamERK8XMConfig+0x234>
   6127c: f9400a60     	ldr	x0, [x19, #0x10]
   61280: a9427bfd     	ldp	x29, x30, [sp, #0x20]
   61284: a9414ff4     	ldp	x20, x19, [sp, #0x10]
   61288: f84307f5     	ldr	x21, [sp], #0x30
   6128c: 1407db59     	b	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>

0000000000061290 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE>:
   61290: 6db63bef     	stp	d15, d14, [sp, #-0xa0]!
   61294: 6d0133ed     	stp	d13, d12, [sp, #0x10]
   61298: 6d022beb     	stp	d11, d10, [sp, #0x20]
   6129c: 6d0323e9     	stp	d9, d8, [sp, #0x30]
   612a0: a9046ffc     	stp	x28, x27, [sp, #0x40]
   612a4: a90567fa     	stp	x26, x25, [sp, #0x50]
   612a8: a9065ff8     	stp	x24, x23, [sp, #0x60]
   612ac: a90757f6     	stp	x22, x21, [sp, #0x70]
   612b0: a9084ff4     	stp	x20, x19, [sp, #0x80]
   612b4: a9097bfd     	stp	x29, x30, [sp, #0x90]
   612b8: 910243fd     	add	x29, sp, #0x90
   612bc: d14007ff     	sub	sp, sp, #0x1, lsl #12   // =0x1000
   612c0: d10a03ff     	sub	sp, sp, #0x280
   612c4: d53bd05c     	mrs	x28, TPIDR_EL0
   612c8: f9401788     	ldr	x8, [x28, #0x28]
   612cc: aa0003f7     	mov	x23, x0
   612d0: aa0203f4     	mov	x20, x2
   612d4: aa0103f5     	mov	x21, x1
   612d8: f90043e8     	str	x8, [sp, #0x80]
   612dc: f9400c00     	ldr	x0, [x0, #0x18]
   612e0: 94001d8d     	bl	0x68914 <_ZN7MiAILab10XMFaceProp8isByPassEv>
   612e4: 360001c0     	tbz	w0, #0x0, 0x6131c <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x8c>
   612e8: f0001061     	adrp	x1, 0x270000 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2076c4>
   612ec: 912c2021     	add	x1, x1, #0xb08
   612f0: 910883e0     	add	x0, sp, #0x220
   612f4: 528022c2     	mov	w2, #0x116              // =278
   612f8: 2a1f03e3     	mov	w3, wzr
   612fc: 94001e45     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   61300: f0001061     	adrp	x1, 0x270000 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2076c4>
   61304: 91365421     	add	x1, x1, #0xd95
   61308: 910883e0     	add	x0, sp, #0x220
   6130c: 52800142     	mov	w2, #0xa                // =10
   61310: 97fff588     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   61314: 910883e0     	add	x0, sp, #0x220
   61318: 14000098     	b	0x61578 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x2e8>
   6131c: f9400ee0     	ldr	x0, [x23, #0x18]
   61320: 94001d7f     	bl	0x6891c <_ZN7MiAILab10XMFaceProp10isFakeDataEv>
   61324: 36000500     	tbz	w0, #0x0, 0x613c4 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x134>
   61328: 910883e0     	add	x0, sp, #0x220
   6132c: 321503e2     	orr	w2, wzr, #0x800
   61330: 2a1f03e1     	mov	w1, wzr
   61334: 97ff7867     	bl	0x3f4d0 <memset@plt>
   61338: 2941aaa9     	ldp	w9, w10, [x21, #0xc]
   6133c: a940a295     	ldp	x21, x8, [x20, #0x8]
   61340: 7100013f     	cmp	w9, #0x0
   61344: 1a89a529     	cinc	w9, w9, lt
   61348: 7100015f     	cmp	w10, #0x0
   6134c: 1a8aa54a     	cinc	w10, w10, lt
   61350: 13017d29     	asr	w9, w9, #1
   61354: 13017d4a     	asr	w10, w10, #1
   61358: eb0802bf     	cmp	x21, x8
   6135c: 5100c938     	sub	w24, w9, #0x32
   61360: 1100c937     	add	w23, w9, #0x32
   61364: 5100c959     	sub	w25, w10, #0x32
   61368: 1100c956     	add	w22, w10, #0x32
   6136c: 54000562     	b.hs	0x61418 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x188>
   61370: 2900e6b8     	stp	w24, w25, [x21, #0x4]
   61374: 2901dab7     	stp	w23, w22, [x21, #0xc]
   61378: 3dc03fe0     	ldr	q0, [sp, #0xf0]
   6137c: 910122a0     	add	x0, x21, #0x48
   61380: 910883e1     	add	x1, sp, #0x220
   61384: 321503e2     	orr	w2, wzr, #0x800
   61388: 3c8242a0     	stur	q0, [x21, #0x24]
   6138c: 3dc03be0     	ldr	q0, [sp, #0xe0]
   61390: f803c2bf     	stur	xzr, [x21, #0x3c]
   61394: f80342bf     	stur	xzr, [x21, #0x34]
   61398: b90046bf     	str	wzr, [x21, #0x44]
   6139c: 3c8142a0     	stur	q0, [x21, #0x14]
   613a0: 97ff7988     	bl	0x3f9c0 <memcpy@plt>
   613a4: 912122a0     	add	x0, x21, #0x848
   613a8: 9139a3e1     	add	x1, sp, #0xe68
   613ac: 321603e2     	orr	w2, wzr, #0x400
   613b0: 97ff7984     	bl	0x3f9c0 <memcpy@plt>
   613b4: f9400688     	ldr	x8, [x20, #0x8]
   613b8: 91312108     	add	x8, x8, #0xc48
   613bc: f9000688     	str	x8, [x20, #0x8]
   613c0: 14000062     	b	0x61548 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x2b8>
   613c4: 94004727     	bl	0x73060 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0xa724>
   613c8: a90effff     	stp	xzr, xzr, [sp, #0xe8]
   613cc: f90073ff     	str	xzr, [sp, #0xe0]
   613d0: f9400ee0     	ldr	x0, [x23, #0x18]
   613d4: 4ea01c08     	mov	v8.16b, v0.16b
   613d8: 94001d4b     	bl	0x68904 <_ZN7MiAILab10XMFaceProp11isDumpInputEv>
   613dc: 910883fb     	add	x27, sp, #0x220
   613e0: 36001420     	tbz	w0, #0x0, 0x61664 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x3d4>
   613e4: f94032e8     	ldr	x8, [x23, #0x60]
   613e8: 52884809     	mov	w9, #0x4240             // =16960
   613ec: 72a001e9     	movk	w9, #0xf, lsl #16
   613f0: 8b090113     	add	x19, x8, x9
   613f4: 910883e8     	add	x8, sp, #0x220
   613f8: aa1703e0     	mov	x0, x23
   613fc: aa1503e1     	mov	x1, x21
   61400: aa1303e2     	mov	x2, x19
   61404: 940006d8     	bl	0x62f64 <_ZN9XMFaceImp16getDumpPrefixRomERK7XMImagex>
   61408: 394383e8     	ldrb	w8, [sp, #0xe0]
   6140c: 37000de8     	tbnz	w8, #0x0, 0x615c8 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x338>
   61410: 7901c3ff     	strh	wzr, [sp, #0xe0]
   61414: 14000075     	b	0x615e8 <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x358>
   61418: f9400293     	ldr	x19, [x20]
   6141c: d298972a     	mov	x10, #0xc4b9            // =50361
   61420: f2bdb84a     	movk	x10, #0xedc2, lsl #16
   61424: d285897a     	mov	x26, #0x2c4b            // =11339
   61428: cb1302b5     	sub	x21, x21, x19
   6142c: f2d0876a     	movk	x10, #0x843b, lsl #32
   61430: f2b7db9a     	movk	x26, #0xbedc, lsl #16
   61434: 9343fea9     	asr	x9, x21, #3
   61438: f2e029aa     	movk	x10, #0x14d, lsl #48
   6143c: f2db087a     	movk	x26, #0xd843, lsl #32
   61440: 9b0a7d3b     	mul	x27, x9, x10
   61444: f2e0029a     	movk	x26, #0x14, lsl #48
   61448: 91000769     	add	x9, x27, #0x1
   6144c: eb1a013f     	cmp	x9, x26
   61450: 5400c068     	b.hi	0x62c5c <_ZN9XMFaceImp6detectERK7XMImageRNSt6__ndk16vectorI6XMFaceNS3_9allocatorIS5_EEEE+0x19cc>
   61454: cb130108     	sub	x8, x8, x19
   61458: 9343fd08     	asr	x8, x8, #3
   6145c: 9b0a7d08     	mul	x8, x8, x10
   61460: d282c4aa     	mov	x10, #0x1625            // =5669
   61464: f2bbedca     	movk	x10, #0xdf6e, lsl #16
   61468: f2cd842a     	movk	x10, #0x6c21, lsl #32
   6146c: f2e0014a     	movk	x10, #0xa, lsl #48
