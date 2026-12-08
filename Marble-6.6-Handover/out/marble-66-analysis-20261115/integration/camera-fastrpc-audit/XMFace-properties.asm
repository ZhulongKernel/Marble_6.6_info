
/mnt/marble-vendor-original/lib64/libXMFaceFocus.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000006473c <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_>:
   68300: f10082df     	cmp	x22, #0x20
   68304: 54000662     	b.hs	0x683d0 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3c94>
   68308: aa1303e8     	mov	x8, x19
   6830c: 14000046     	b	0x68424 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3ce8>
   68310: 910042c8     	add	x8, x22, #0x10
   68314: 927ced14     	and	x20, x8, #0xfffffffffffffff0
   68318: aa1403e0     	mov	x0, x20
   6831c: 9407bf07     	bl	0x257f38 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef5fc>
   68320: b2400288     	orr	x8, x20, #0x1
   68324: a9008276     	stp	x22, x0, [x19, #0x8]
   68328: f9000268     	str	x8, [x19]
   6832c: aa0003f3     	mov	x19, x0
   68330: eb1502ff     	cmp	x23, x21
   68334: 54fffc41     	b.ne	0x682bc <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3b80>
   68338: 14000040     	b	0x68438 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cfc>
   6833c: eb15027f     	cmp	x19, x21
   68340: 540000a2     	b.hs	0x68354 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3c18>
   68344: 8b160268     	add	x8, x19, x22
   68348: eb0802ff     	cmp	x23, x8
   6834c: aa1303e8     	mov	x8, x19
   68350: 54000203     	b.lo	0x68390 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3c54>
   68354: 927beac9     	and	x9, x22, #0xffffffffffffffe0
   68358: 9100426b     	add	x11, x19, #0x10
   6835c: 8b0902ea     	add	x10, x23, x9
   68360: 8b090268     	add	x8, x19, x9
   68364: 910042ec     	add	x12, x23, #0x10
   68368: aa0903ed     	mov	x13, x9
   6836c: ad7f8580     	ldp	q0, q1, [x12, #-0x10]
   68370: f10081ad     	subs	x13, x13, #0x20
   68374: 9100818c     	add	x12, x12, #0x20
   68378: ad3f8560     	stp	q0, q1, [x11, #-0x10]
   6837c: 9100816b     	add	x11, x11, #0x20
   68380: 54ffff61     	b.ne	0x6836c <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3c30>
   68384: eb16013f     	cmp	x9, x22
   68388: aa0a03f7     	mov	x23, x10
   6838c: 54000540     	b.eq	0x68434 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cf8>
   68390: 384016e9     	ldrb	w9, [x23], #0x1
   68394: eb1702bf     	cmp	x21, x23
   68398: 38001509     	strb	w9, [x8], #0x1
   6839c: 54ffffa1     	b.ne	0x68390 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3c54>
   683a0: 14000025     	b	0x68434 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cf8>
   683a4: 910042c8     	add	x8, x22, #0x10
   683a8: 927ced14     	and	x20, x8, #0xfffffffffffffff0
   683ac: aa1403e0     	mov	x0, x20
   683b0: 9407bee2     	bl	0x257f38 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef5fc>
   683b4: b2400288     	orr	x8, x20, #0x1
   683b8: a9008276     	stp	x22, x0, [x19, #0x8]
   683bc: f9000268     	str	x8, [x19]
   683c0: aa0003f3     	mov	x19, x0
   683c4: eb1502ff     	cmp	x23, x21
   683c8: 54fff9c1     	b.ne	0x68300 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3bc4>
   683cc: 1400001b     	b	0x68438 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cfc>
   683d0: eb15027f     	cmp	x19, x21
   683d4: 540000a2     	b.hs	0x683e8 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cac>
   683d8: 8b160268     	add	x8, x19, x22
   683dc: eb0802ff     	cmp	x23, x8
   683e0: aa1303e8     	mov	x8, x19
   683e4: 54000203     	b.lo	0x68424 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3ce8>
   683e8: 927beac9     	and	x9, x22, #0xffffffffffffffe0
   683ec: 9100426b     	add	x11, x19, #0x10
   683f0: 8b0902ea     	add	x10, x23, x9
   683f4: 8b090268     	add	x8, x19, x9
   683f8: 910042ec     	add	x12, x23, #0x10
   683fc: aa0903ed     	mov	x13, x9
   68400: ad7f8580     	ldp	q0, q1, [x12, #-0x10]
   68404: f10081ad     	subs	x13, x13, #0x20
   68408: 9100818c     	add	x12, x12, #0x20
   6840c: ad3f8560     	stp	q0, q1, [x11, #-0x10]
   68410: 9100816b     	add	x11, x11, #0x20
   68414: 54ffff61     	b.ne	0x68400 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cc4>
   68418: eb0902df     	cmp	x22, x9
   6841c: aa0a03f7     	mov	x23, x10
   68420: 540000a0     	b.eq	0x68434 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3cf8>
   68424: 384016e9     	ldrb	w9, [x23], #0x1
   68428: eb1702bf     	cmp	x21, x23
   6842c: 38001509     	strb	w9, [x8], #0x1
   68430: 54ffffa1     	b.ne	0x68424 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3ce8>
   68434: 8b160273     	add	x19, x19, x22
   68438: 3900027f     	strb	wzr, [x19]
   6843c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
   68440: a9424ff4     	ldp	x20, x19, [sp, #0x20]
   68444: a94157f6     	ldp	x22, x21, [sp, #0x10]
   68448: f84407f7     	ldr	x23, [sp], #0x40
   6844c: d65f03c0     	ret
   68450: aa1303e0     	mov	x0, x19
   68454: 97fff5fc     	bl	0x65c44 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x1508>
   68458: d101c3ff     	sub	sp, sp, #0x70
   6845c: f90013f9     	str	x25, [sp, #0x20]
   68460: a9035ff8     	stp	x24, x23, [sp, #0x30]
   68464: a90457f6     	stp	x22, x21, [sp, #0x40]
   68468: a9054ff4     	stp	x20, x19, [sp, #0x50]
   6846c: a9067bfd     	stp	x29, x30, [sp, #0x60]
   68470: 910183fd     	add	x29, sp, #0x60
   68474: d53bd059     	mrs	x25, TPIDR_EL0
   68478: f9401728     	ldr	x8, [x25, #0x28]
   6847c: aa0003f3     	mov	x19, x0
   68480: aa0103f4     	mov	x20, x1
   68484: f9000fe8     	str	x8, [sp, #0x18]
   68488: 390003ff     	strb	wzr, [sp]
   6848c: f90007e0     	str	x0, [sp, #0x8]
   68490: f9400008     	ldr	x8, [x0]
   68494: f85e8d09     	ldr	x9, [x8, #-0x18]!
   68498: 8b090009     	add	x9, x0, x9
   6849c: b940212a     	ldr	w10, [x9, #0x20]
   684a0: 3500072a     	cbnz	w10, 0x68584 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e48>
   684a4: f9404520     	ldr	x0, [x9, #0x88]
   684a8: b4000080     	cbz	x0, 0x684b8 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3d7c>
   684ac: 97ffda20     	bl	0x5ed2c <XMFaceSetParam_MinFaceSize+0x438>
   684b0: f9400268     	ldr	x8, [x19]
   684b4: d1006108     	sub	x8, x8, #0x18
   684b8: 320003e9     	orr	w9, wzr, #0x1
   684bc: 390003e9     	strb	w9, [sp]
   684c0: f9400108     	ldr	x8, [x8]
   684c4: 8b080260     	add	x0, x19, x8
   684c8: 910043e8     	add	x8, sp, #0x10
   684cc: 9406748a     	bl	0x2056f4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19cdb8>
   684d0: f0001b21     	adrp	x1, 0x3cf000
   684d4: f9459021     	ldr	x1, [x1, #0xb20]
   684d8: 910043e0     	add	x0, sp, #0x10
   684dc: 940740c5     	bl	0x2387f0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cfeb4>
   684e0: aa0003f5     	mov	x21, x0
   684e4: 910043e0     	add	x0, sp, #0x10
   684e8: 94073e8b     	bl	0x237f14 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cf5d8>
   684ec: f9400268     	ldr	x8, [x19]
   684f0: f85e8108     	ldur	x8, [x8, #-0x18]
   684f4: 8b080276     	add	x22, x19, x8
   684f8: b94092c3     	ldr	w3, [x22, #0x90]
   684fc: f94016d7     	ldr	x23, [x22, #0x28]
   68500: 3100047f     	cmn	w3, #0x1
   68504: 54000221     	b.ne	0x68548 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e0c>
   68508: 910043e8     	add	x8, sp, #0x10
   6850c: aa1603e0     	mov	x0, x22
   68510: 94067479     	bl	0x2056f4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19cdb8>
   68514: f0001b21     	adrp	x1, 0x3cf000
   68518: f9464c21     	ldr	x1, [x1, #0xc98]
   6851c: 910043e0     	add	x0, sp, #0x10
   68520: 940740b4     	bl	0x2387f0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cfeb4>
   68524: f9400008     	ldr	x8, [x0]
   68528: f9401d08     	ldr	x8, [x8, #0x38]
   6852c: 321b03e1     	orr	w1, wzr, #0x20
   68530: d63f0100     	blr	x8
   68534: 2a0003f8     	mov	w24, w0
   68538: 910043e0     	add	x0, sp, #0x10
   6853c: 94073e76     	bl	0x237f14 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cf5d8>
   68540: 12001f03     	and	w3, w24, #0xff
   68544: b90092c3     	str	w3, [x22, #0x90]
   68548: f94002a8     	ldr	x8, [x21]
   6854c: f9402908     	ldr	x8, [x8, #0x50]
   68550: aa1503e0     	mov	x0, x21
   68554: aa1703e1     	mov	x1, x23
   68558: aa1603e2     	mov	x2, x22
   6855c: aa1403e4     	mov	x4, x20
   68560: d63f0100     	blr	x8
   68564: b5000100     	cbnz	x0, 0x68584 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e48>
   68568: f9400268     	ldr	x8, [x19]
   6856c: 528000a9     	mov	w9, #0x5                // =5
   68570: f85e8108     	ldur	x8, [x8, #-0x18]
   68574: 8b080260     	add	x0, x19, x8
   68578: b9402008     	ldr	w8, [x0, #0x20]
   6857c: 2a090101     	orr	w1, w8, w9
   68580: 94067249     	bl	0x204ea4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19c568>
   68584: 910003e0     	mov	x0, sp
   68588: 97ffd9c1     	bl	0x5ec8c <XMFaceSetParam_MinFaceSize+0x398>
   6858c: f9401728     	ldr	x8, [x25, #0x28]
   68590: f9400fe9     	ldr	x9, [sp, #0x18]
   68594: eb09011f     	cmp	x8, x9
   68598: 54000121     	b.ne	0x685bc <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e80>
   6859c: aa1303e0     	mov	x0, x19
   685a0: a9467bfd     	ldp	x29, x30, [sp, #0x60]
   685a4: a9454ff4     	ldp	x20, x19, [sp, #0x50]
   685a8: a94457f6     	ldp	x22, x21, [sp, #0x40]
   685ac: a9435ff8     	ldp	x24, x23, [sp, #0x30]
   685b0: f94013f9     	ldr	x25, [sp, #0x20]
   685b4: 9101c3ff     	add	sp, sp, #0x70
   685b8: d65f03c0     	ret
   685bc: 97ff5a51     	bl	0x3ef00 <__stack_chk_fail@plt>
   685c0: 14000009     	b	0x685e4 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3ea8>
   685c4: aa0003f4     	mov	x20, x0
   685c8: 1400000a     	b	0x685f0 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3eb4>
   685cc: 14000001     	b	0x685d0 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e94>
   685d0: aa0003f4     	mov	x20, x0
   685d4: 910043e0     	add	x0, sp, #0x10
   685d8: 94073e4f     	bl	0x237f14 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cf5d8>
   685dc: 14000003     	b	0x685e8 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3eac>
   685e0: 14000001     	b	0x685e4 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3ea8>
   685e4: aa0003f4     	mov	x20, x0
   685e8: 910003e0     	mov	x0, sp
   685ec: 97ffd9a8     	bl	0x5ec8c <XMFaceSetParam_MinFaceSize+0x398>
   685f0: aa1403e0     	mov	x0, x20
   685f4: 9407ad35     	bl	0x253ac8 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1eb18c>
   685f8: f9400268     	ldr	x8, [x19]
   685fc: f85e8108     	ldur	x8, [x8, #-0x18]
   68600: 8b080260     	add	x0, x19, x8
   68604: 94067be3     	bl	0x207590 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19ec54>
   68608: 9407ad56     	bl	0x253b60 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1eb224>
   6860c: 17ffffe0     	b	0x6858c <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x3e50>
   68610: aa0003f3     	mov	x19, x0
   68614: 9407ad53     	bl	0x253b60 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1eb224>
   68618: aa1303e0     	mov	x0, x19
   6861c: 940817d8     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>
   68620: 97ffd8c1     	bl	0x5e924 <XMFaceSetParam_MinFaceSize+0x30>

0000000000068624 <_ZN7MiAILab10XMFacePropC2Ev>:
   68624: d106c3ff     	sub	sp, sp, #0x1b0
   68628: f900c3fc     	str	x28, [sp, #0x180]
   6862c: a9194ff4     	stp	x20, x19, [sp, #0x190]
   68630: a91a7bfd     	stp	x29, x30, [sp, #0x1a0]
   68634: 910683fd     	add	x29, sp, #0x1a0
   68638: d53bd054     	mrs	x20, TPIDR_EL0
   6863c: f9401688     	ldr	x8, [x20, #0x28]
   68640: aa0003f3     	mov	x19, x0
   68644: d10213a0     	sub	x0, x29, #0x84
   68648: 52800b82     	mov	w2, #0x5c               // =92
   6864c: 2a1f03e1     	mov	w1, wzr
   68650: f81d83a8     	stur	x8, [x29, #-0x28]
   68654: 97ff5b9f     	bl	0x3f4d0 <memset@plt>
   68658: b0001040     	adrp	x0, 0x271000
   6865c: 9122c000     	add	x0, x0, #0x8b0
   68660: d10213a1     	sub	x1, x29, #0x84
   68664: 97ff5b63     	bl	0x3f3f0 <__system_property_get@plt>
   68668: 340000c0     	cbz	w0, 0x68680 <_ZN7MiAILab10XMFacePropC2Ev+0x5c>
   6866c: d10213a0     	sub	x0, x29, #0x84
   68670: 97ff5d34     	bl	0x3fb40 <atoi@plt>
   68674: 7100001f     	cmp	w0, #0x0
   68678: 1a9f07e8     	cset	w8, ne
   6867c: 14000002     	b	0x68684 <_ZN7MiAILab10XMFacePropC2Ev+0x60>
   68680: 2a1f03e8     	mov	w8, wzr
   68684: b0001040     	adrp	x0, 0x271000
   68688: 91235400     	add	x0, x0, #0x8d5
   6868c: d10213a1     	sub	x1, x29, #0x84
   68690: 39000268     	strb	w8, [x19]
   68694: 39000668     	strb	w8, [x19, #0x1]
   68698: 97ff5b56     	bl	0x3f3f0 <__system_property_get@plt>
   6869c: 340000c0     	cbz	w0, 0x686b4 <_ZN7MiAILab10XMFacePropC2Ev+0x90>
   686a0: d10213a0     	sub	x0, x29, #0x84
   686a4: 97ff5d27     	bl	0x3fb40 <atoi@plt>
   686a8: 7100001f     	cmp	w0, #0x0
   686ac: 1a9f07e8     	cset	w8, ne
   686b0: 14000002     	b	0x686b8 <_ZN7MiAILab10XMFacePropC2Ev+0x94>
   686b4: 2a1f03e8     	mov	w8, wzr
   686b8: b0001040     	adrp	x0, 0x271000
   686bc: 9123f400     	add	x0, x0, #0x8fd
   686c0: d10213a1     	sub	x1, x29, #0x84
   686c4: 39000a68     	strb	w8, [x19, #0x2]
   686c8: 97ff5b4a     	bl	0x3f3f0 <__system_property_get@plt>
   686cc: 340000c0     	cbz	w0, 0x686e4 <_ZN7MiAILab10XMFacePropC2Ev+0xc0>
   686d0: d10213a0     	sub	x0, x29, #0x84
   686d4: 97ff5d1b     	bl	0x3fb40 <atoi@plt>
   686d8: 7100001f     	cmp	w0, #0x0
   686dc: 1a9f07e8     	cset	w8, ne
   686e0: 14000002     	b	0x686e8 <_ZN7MiAILab10XMFacePropC2Ev+0xc4>
   686e4: 2a1f03e8     	mov	w8, wzr
   686e8: b0001040     	adrp	x0, 0x271000
   686ec: 91248800     	add	x0, x0, #0x922
   686f0: d10213a1     	sub	x1, x29, #0x84
   686f4: 39000e68     	strb	w8, [x19, #0x3]
   686f8: 97ff5b3e     	bl	0x3f3f0 <__system_property_get@plt>
   686fc: 34000080     	cbz	w0, 0x6870c <_ZN7MiAILab10XMFacePropC2Ev+0xe8>
   68700: d10213a0     	sub	x0, x29, #0x84
   68704: 97ff5d0f     	bl	0x3fb40 <atoi@plt>
   68708: 14000002     	b	0x68710 <_ZN7MiAILab10XMFacePropC2Ev+0xec>
   6870c: 321f03e0     	orr	w0, wzr, #0x2
   68710: b9000660     	str	w0, [x19, #0x4]
   68714: b0001040     	adrp	x0, 0x271000
   68718: 91252400     	add	x0, x0, #0x949
   6871c: d10213a1     	sub	x1, x29, #0x84
   68720: 97ff5b34     	bl	0x3f3f0 <__system_property_get@plt>
   68724: 340000c0     	cbz	w0, 0x6873c <_ZN7MiAILab10XMFacePropC2Ev+0x118>
   68728: d10213a0     	sub	x0, x29, #0x84
   6872c: 97ff5d05     	bl	0x3fb40 <atoi@plt>
   68730: 7100001f     	cmp	w0, #0x0
   68734: 1a9f07e8     	cset	w8, ne
   68738: 14000002     	b	0x68740 <_ZN7MiAILab10XMFacePropC2Ev+0x11c>
   6873c: 2a1f03e8     	mov	w8, wzr
   68740: b0001040     	adrp	x0, 0x271000
   68744: 9125c000     	add	x0, x0, #0x970
   68748: d10213a1     	sub	x1, x29, #0x84
   6874c: 39002268     	strb	w8, [x19, #0x8]
   68750: 97ff5b28     	bl	0x3f3f0 <__system_property_get@plt>
   68754: 340000c0     	cbz	w0, 0x6876c <_ZN7MiAILab10XMFacePropC2Ev+0x148>
   68758: d10213a0     	sub	x0, x29, #0x84
   6875c: 97ff5cf9     	bl	0x3fb40 <atoi@plt>
   68760: 7100001f     	cmp	w0, #0x0
   68764: 1a9f07e8     	cset	w8, ne
   68768: 14000002     	b	0x68770 <_ZN7MiAILab10XMFacePropC2Ev+0x14c>
   6876c: 2a1f03e8     	mov	w8, wzr
   68770: b0001040     	adrp	x0, 0x271000
   68774: 91267c00     	add	x0, x0, #0x99f
   68778: d10213a1     	sub	x1, x29, #0x84
   6877c: 39002668     	strb	w8, [x19, #0x9]
   68780: 97ff5b1c     	bl	0x3f3f0 <__system_property_get@plt>
   68784: 340000c0     	cbz	w0, 0x6879c <_ZN7MiAILab10XMFacePropC2Ev+0x178>
   68788: d10213a0     	sub	x0, x29, #0x84
   6878c: 97ff5ced     	bl	0x3fb40 <atoi@plt>
   68790: 7100001f     	cmp	w0, #0x0
   68794: 1a9f07e8     	cset	w8, ne
   68798: 14000002     	b	0x687a0 <_ZN7MiAILab10XMFacePropC2Ev+0x17c>
   6879c: 2a1f03e8     	mov	w8, wzr
   687a0: b0001041     	adrp	x1, 0x271000
   687a4: 91270c21     	add	x1, x1, #0x9c3
   687a8: 910003e0     	mov	x0, sp
   687ac: 52800b02     	mov	w2, #0x58               // =88
   687b0: 2a1f03e3     	mov	w3, wzr
   687b4: 39002a68     	strb	w8, [x19, #0xa]
   687b8: 94000116     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   687bc: b0001041     	adrp	x1, 0x271000
   687c0: 91288421     	add	x1, x1, #0xa21
   687c4: 910003e0     	mov	x0, sp
   687c8: 52800162     	mov	w2, #0xb                // =11
   687cc: 97ffd859     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   687d0: 39400261     	ldrb	w1, [x19]
   687d4: 910003e0     	mov	x0, sp
   687d8: 9400005b     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   687dc: b0001041     	adrp	x1, 0x271000
   687e0: 9128b421     	add	x1, x1, #0xa2d
   687e4: 910003e0     	mov	x0, sp
   687e8: 528001a2     	mov	w2, #0xd                // =13
   687ec: 97ffd851     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   687f0: 39400661     	ldrb	w1, [x19, #0x1]
   687f4: 910003e0     	mov	x0, sp
   687f8: 94000053     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   687fc: b0001041     	adrp	x1, 0x271000
   68800: 9128ec21     	add	x1, x1, #0xa3b
   68804: 910003e0     	mov	x0, sp
   68808: 321d03e2     	orr	w2, wzr, #0x8
   6880c: 97ffd849     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   68810: 39400a61     	ldrb	w1, [x19, #0x2]
   68814: 910003e0     	mov	x0, sp
   68818: 9400004b     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   6881c: b0001041     	adrp	x1, 0x271000
   68820: 91291021     	add	x1, x1, #0xa44
   68824: 910003e0     	mov	x0, sp
   68828: 321f07e2     	orr	w2, wzr, #0x6
   6882c: 97ffd841     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   68830: 39400e61     	ldrb	w1, [x19, #0x3]
   68834: 910003e0     	mov	x0, sp
   68838: 94000043     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   6883c: b0001041     	adrp	x1, 0x271000
   68840: 91292c21     	add	x1, x1, #0xa4b
   68844: 910003e0     	mov	x0, sp
   68848: 52800142     	mov	w2, #0xa                // =10
   6884c: 97ffd839     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   68850: b9400661     	ldr	w1, [x19, #0x4]
   68854: 910003e0     	mov	x0, sp
   68858: 97fff242     	bl	0x65160 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0xa24>
   6885c: b0001041     	adrp	x1, 0x271000
   68860: 91295821     	add	x1, x1, #0xa56
   68864: 910003e0     	mov	x0, sp
   68868: 52800162     	mov	w2, #0xb                // =11
   6886c: 97ffd831     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   68870: 39402261     	ldrb	w1, [x19, #0x8]
   68874: 910003e0     	mov	x0, sp
   68878: 94000033     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   6887c: b0001041     	adrp	x1, 0x271000
   68880: 91298821     	add	x1, x1, #0xa62
   68884: 910003e0     	mov	x0, sp
   68888: 32000fe2     	orr	w2, wzr, #0xf
   6888c: 97ffd829     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   68890: 39402661     	ldrb	w1, [x19, #0x9]
   68894: 910003e0     	mov	x0, sp
   68898: 9400002b     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   6889c: b0001041     	adrp	x1, 0x271000
   688a0: 9129c821     	add	x1, x1, #0xa72
   688a4: 910003e0     	mov	x0, sp
   688a8: 52800162     	mov	w2, #0xb                // =11
   688ac: 97ffd821     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   688b0: 39402a61     	ldrb	w1, [x19, #0xa]
   688b4: 910003e0     	mov	x0, sp
   688b8: 94000023     	bl	0x68944 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x8>
   688bc: 910003e0     	mov	x0, sp
   688c0: 94000281     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   688c4: f9401688     	ldr	x8, [x20, #0x28]
   688c8: f85d83a9     	ldur	x9, [x29, #-0x28]
   688cc: eb09011f     	cmp	x8, x9
   688d0: 540000c1     	b.ne	0x688e8 <_ZN7MiAILab10XMFacePropC2Ev+0x2c4>
   688d4: a95a7bfd     	ldp	x29, x30, [sp, #0x1a0]
   688d8: a9594ff4     	ldp	x20, x19, [sp, #0x190]
   688dc: f940c3fc     	ldr	x28, [sp, #0x180]
   688e0: 9106c3ff     	add	sp, sp, #0x1b0
   688e4: d65f03c0     	ret
   688e8: 97ff5986     	bl	0x3ef00 <__stack_chk_fail@plt>
   688ec: aa0003f3     	mov	x19, x0
   688f0: 910003e0     	mov	x0, sp
   688f4: 94000274     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   688f8: aa1303e0     	mov	x0, x19
   688fc: 94081720     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>

0000000000068900 <_ZN7MiAILab10XMFacePropD2Ev>:
   68900: d65f03c0     	ret

0000000000068904 <_ZN7MiAILab10XMFaceProp11isDumpInputEv>:
   68904: 39400000     	ldrb	w0, [x0]
   68908: d65f03c0     	ret

000000000006890c <_ZN7MiAILab10XMFaceProp12isDumpOutputEv>:
   6890c: 39400400     	ldrb	w0, [x0, #0x1]
   68910: d65f03c0     	ret

0000000000068914 <_ZN7MiAILab10XMFaceProp8isByPassEv>:
   68914: 39400800     	ldrb	w0, [x0, #0x2]
   68918: d65f03c0     	ret

000000000006891c <_ZN7MiAILab10XMFaceProp10isFakeDataEv>:
   6891c: 39400c00     	ldrb	w0, [x0, #0x3]
   68920: d65f03c0     	ret

0000000000068924 <_ZN7MiAILab10XMFaceProp11getLogLevelEv>:
   68924: b9400400     	ldr	w0, [x0, #0x4]
   68928: d65f03c0     	ret

000000000006892c <_ZN7MiAILab10XMFaceProp11getTimeFlagEv>:
   6892c: 39402000     	ldrb	w0, [x0, #0x8]
   68930: d65f03c0     	ret

0000000000068934 <_ZN7MiAILab10XMFaceProp19getAsyncFulldetFlagEv>:
   68934: 39402400     	ldrb	w0, [x0, #0x9]
   68938: d65f03c0     	ret

000000000006893c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv>:
   6893c: 39402800     	ldrb	w0, [x0, #0xa]
   68940: d65f03c0     	ret
   68944: d101c3ff     	sub	sp, sp, #0x70
   68948: f90013f9     	str	x25, [sp, #0x20]
   6894c: a9035ff8     	stp	x24, x23, [sp, #0x30]
   68950: a90457f6     	stp	x22, x21, [sp, #0x40]
   68954: a9054ff4     	stp	x20, x19, [sp, #0x50]
   68958: a9067bfd     	stp	x29, x30, [sp, #0x60]
   6895c: 910183fd     	add	x29, sp, #0x60
   68960: d53bd059     	mrs	x25, TPIDR_EL0
   68964: f9401728     	ldr	x8, [x25, #0x28]
   68968: aa0003f3     	mov	x19, x0
   6896c: 2a0103f4     	mov	w20, w1
   68970: f9000fe8     	str	x8, [sp, #0x18]
   68974: 390003ff     	strb	wzr, [sp]
   68978: f90007e0     	str	x0, [sp, #0x8]
   6897c: f9400008     	ldr	x8, [x0]
   68980: f85e8d09     	ldr	x9, [x8, #-0x18]!
   68984: 8b090009     	add	x9, x0, x9
   68988: b940212a     	ldr	w10, [x9, #0x20]
   6898c: 3500072a     	cbnz	w10, 0x68a70 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x134>
   68990: f9404520     	ldr	x0, [x9, #0x88]
   68994: b4000080     	cbz	x0, 0x689a4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x68>
   68998: 97ffd8e5     	bl	0x5ed2c <XMFaceSetParam_MinFaceSize+0x438>
   6899c: f9400268     	ldr	x8, [x19]
   689a0: d1006108     	sub	x8, x8, #0x18
   689a4: 320003e9     	orr	w9, wzr, #0x1
   689a8: 390003e9     	strb	w9, [sp]
   689ac: f9400108     	ldr	x8, [x8]
   689b0: 8b080260     	add	x0, x19, x8
   689b4: 910043e8     	add	x8, sp, #0x10
   689b8: 9406734f     	bl	0x2056f4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19cdb8>
   689bc: f0001b21     	adrp	x1, 0x3cf000
   689c0: f9459021     	ldr	x1, [x1, #0xb20]
   689c4: 910043e0     	add	x0, sp, #0x10
   689c8: 94073f8a     	bl	0x2387f0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cfeb4>
   689cc: aa0003f5     	mov	x21, x0
   689d0: 910043e0     	add	x0, sp, #0x10
   689d4: 94073d50     	bl	0x237f14 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1cf5d8>
   689d8: f9400268     	ldr	x8, [x19]
   689dc: f85e8108     	ldur	x8, [x8, #-0x18]
   689e0: 8b080276     	add	x22, x19, x8
   689e4: b94092c3     	ldr	w3, [x22, #0x90]
   689e8: f94016d7     	ldr	x23, [x22, #0x28]
   689ec: 3100047f     	cmn	w3, #0x1
   689f0: 54000221     	b.ne	0x68a34 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0xf8>
   689f4: 910043e8     	add	x8, sp, #0x10
   689f8: aa1603e0     	mov	x0, x22
   689fc: 9406733e     	bl	0x2056f4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x19cdb8>
