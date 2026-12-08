
/mnt/marble-vendor-original/lib64/libXMFaceFocus.so:	file format elf64-littleaarch64

Disassembly of section .text:

000000000006893c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv>:
   a9d00: eb09011f     	cmp	x8, x9
   a9d04: 540000e1     	b.ne	0xa9d20 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x413e4>
   a9d08: a9557bfd     	ldp	x29, x30, [sp, #0x150]
   a9d0c: a9544ff4     	ldp	x20, x19, [sp, #0x140]
   a9d10: a95357f6     	ldp	x22, x21, [sp, #0x130]
   a9d14: f94093fc     	ldr	x28, [sp, #0x120]
   a9d18: 910583ff     	add	sp, sp, #0x160
   a9d1c: d65f03c0     	ret
   a9d20: 97fe5478     	bl	0x3ef00 <__stack_chk_fail@plt>
   a9d24: 14000002     	b	0xa9d2c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x413f0>
   a9d28: 14000001     	b	0xa9d2c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x413f0>
   a9d2c: aa0003f3     	mov	x19, x0
   a9d30: 910003e0     	mov	x0, sp
   a9d34: 97fefd64     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   a9d38: aa1303e0     	mov	x0, x19
   a9d3c: 94071210     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>
   a9d40: d10643ff     	sub	sp, sp, #0x190
   a9d44: a91467fc     	stp	x28, x25, [sp, #0x140]
   a9d48: a9155ff8     	stp	x24, x23, [sp, #0x150]
   a9d4c: a91657f6     	stp	x22, x21, [sp, #0x160]
   a9d50: a9174ff4     	stp	x20, x19, [sp, #0x170]
   a9d54: a9187bfd     	stp	x29, x30, [sp, #0x180]
   a9d58: 910603fd     	add	x29, sp, #0x180
   a9d5c: d53bd059     	mrs	x25, TPIDR_EL0
   a9d60: f9401728     	ldr	x8, [x25, #0x28]
   a9d64: aa0003f3     	mov	x19, x0
   a9d68: aa0003f4     	mov	x20, x0
   a9d6c: f81b83a8     	stur	x8, [x29, #-0x48]
   a9d70: 38488e78     	ldrb	w24, [x19, #0x88]!
   a9d74: f9400675     	ldr	x21, [x19, #0x8]
   a9d78: 53017f08     	lsr	w8, w24, #1
   a9d7c: 7200031f     	tst	w24, #0x1
   a9d80: 9a950108     	csel	x8, x8, x21, eq
   a9d84: f1000d1f     	cmp	x8, #0x3
   a9d88: 540002c1     	b.ne	0xa9de0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x414a4>
   a9d8c: f9404e96     	ldr	x22, [x20, #0x98]
   a9d90: 7200031f     	tst	w24, #0x1
   a9d94: 90000e61     	adrp	x1, 0x275000
   a9d98: 91046c21     	add	x1, x1, #0x11b
   a9d9c: 9a9316d7     	csinc	x23, x22, x19, ne
   a9da0: 320007e2     	orr	w2, wzr, #0x3
   a9da4: aa1703e0     	mov	x0, x23
   a9da8: 97fe53fe     	bl	0x3eda0 <memcmp@plt>
   a9dac: 340004e0     	cbz	w0, 0xa9e48 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4150c>
   a9db0: 90000e61     	adrp	x1, 0x275000
   a9db4: 91047c21     	add	x1, x1, #0x11f
   a9db8: 320007e2     	orr	w2, wzr, #0x3
   a9dbc: aa1703e0     	mov	x0, x23
   a9dc0: 97fe53f8     	bl	0x3eda0 <memcmp@plt>
   a9dc4: 340003c0     	cbz	w0, 0xa9e3c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41500>
   a9dc8: 90000e41     	adrp	x1, 0x271000
   a9dcc: 91029421     	add	x1, x1, #0xa5
   a9dd0: 320007e2     	orr	w2, wzr, #0x3
   a9dd4: aa1703e0     	mov	x0, x23
   a9dd8: 97fe53f2     	bl	0x3eda0 <memcmp@plt>
   a9ddc: 34000340     	cbz	w0, 0xa9e44 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41508>
   a9de0: 90000e61     	adrp	x1, 0x275000
   a9de4: 911ac021     	add	x1, x1, #0x6b0
   a9de8: 910083e0     	add	x0, sp, #0x20
   a9dec: 52803be2     	mov	w2, #0x1df              // =479
   a9df0: 321f03e3     	orr	w3, wzr, #0x2
   a9df4: 97fefb87     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   a9df8: 90000e61     	adrp	x1, 0x275000
   a9dfc: 91048c21     	add	x1, x1, #0x123
   a9e00: 910083e0     	add	x0, sp, #0x20
   a9e04: 52800282     	mov	w2, #0x14               // =20
   a9e08: 97fed2ca     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9e0c: 39422288     	ldrb	w8, [x20, #0x88]
   a9e10: a949268a     	ldp	x10, x9, [x20, #0x90]
   a9e14: 7200011f     	tst	w8, #0x1
   a9e18: 53017d0b     	lsr	w11, w8, #1
   a9e1c: 9a931521     	csinc	x1, x9, x19, ne
   a9e20: 9a8a0162     	csel	x2, x11, x10, eq
   a9e24: 910083e0     	add	x0, sp, #0x20
   a9e28: 97fed2c2     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9e2c: 910083e0     	add	x0, sp, #0x20
   a9e30: 97fefd25     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   a9e34: 2a1f03e0     	mov	w0, wzr
   a9e38: 1400002e     	b	0xa9ef0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x415b4>
   a9e3c: 320003e0     	orr	w0, wzr, #0x1
   a9e40: 14000002     	b	0xa9e48 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4150c>
   a9e44: 321f03e0     	orr	w0, wzr, #0x2
   a9e48: b9021280     	str	w0, [x20, #0x210]
   a9e4c: a9007fff     	stp	xzr, xzr, [sp]
   a9e50: f9000bff     	str	xzr, [sp, #0x10]
   a9e54: 370000d8     	tbnz	w24, #0x0, 0xa9e6c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41530>
   a9e58: f9400a68     	ldr	x8, [x19, #0x10]
   a9e5c: f9000be8     	str	x8, [sp, #0x10]
   a9e60: 3dc00260     	ldr	q0, [x19]
   a9e64: 3d8003e0     	str	q0, [sp]
   a9e68: 14000019     	b	0xa9ecc <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41590>
   a9e6c: b10042bf     	cmn	x21, #0x10
   a9e70: 54000ca2     	b.hs	0xaa004 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x416c8>
   a9e74: f1005ebf     	cmp	x21, #0x17
   a9e78: 540000e2     	b.hs	0xa9e94 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41558>
   a9e7c: 910003e9     	mov	x9, sp
   a9e80: 531f7aa8     	lsl	w8, w21, #1
   a9e84: b2400137     	orr	x23, x9, #0x1
   a9e88: 390003e8     	strb	w8, [sp]
   a9e8c: b5000155     	cbnz	x21, 0xa9eb4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41578>
   a9e90: 1400000d     	b	0xa9ec4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41588>
   a9e94: 910042a8     	add	x8, x21, #0x10
   a9e98: 927ced18     	and	x24, x8, #0xfffffffffffffff0
   a9e9c: aa1803e0     	mov	x0, x24
   a9ea0: 9406b826     	bl	0x257f38 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef5fc>
   a9ea4: b2400308     	orr	x8, x24, #0x1
   a9ea8: aa0003f7     	mov	x23, x0
   a9eac: a90083f5     	stp	x21, x0, [sp, #0x8]
   a9eb0: f90003e8     	str	x8, [sp]
   a9eb4: aa1703e0     	mov	x0, x23
   a9eb8: aa1603e1     	mov	x1, x22
   a9ebc: aa1503e2     	mov	x2, x21
   a9ec0: 97fe56c0     	bl	0x3f9c0 <memcpy@plt>
   a9ec4: 38356aff     	strb	wzr, [x23, x21]
   a9ec8: b9421280     	ldr	w0, [x20, #0x210]
   a9ecc: 91084295     	add	x21, x20, #0x210
   a9ed0: 321f03e1     	orr	w1, wzr, #0x2
   a9ed4: 97fe569b     	bl	0x3f940 <Snpe_Util_IsRuntimeAvailableCheckOption@plt>
   a9ed8: 34000220     	cbz	w0, 0xa9f1c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x415e0>
   a9edc: 394003e8     	ldrb	w8, [sp]
   a9ee0: 36000068     	tbz	w8, #0x0, 0xa9eec <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x415b0>
   a9ee4: f9400be0     	ldr	x0, [sp, #0x10]
   a9ee8: 9406b842     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   a9eec: 320003e0     	orr	w0, wzr, #0x1
   a9ef0: f9401728     	ldr	x8, [x25, #0x28]
   a9ef4: f85b83a9     	ldur	x9, [x29, #-0x48]
   a9ef8: eb09011f     	cmp	x8, x9
   a9efc: 54000821     	b.ne	0xaa000 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x416c4>
   a9f00: a9587bfd     	ldp	x29, x30, [sp, #0x180]
   a9f04: a9574ff4     	ldp	x20, x19, [sp, #0x170]
   a9f08: a95657f6     	ldp	x22, x21, [sp, #0x160]
   a9f0c: a9555ff8     	ldp	x24, x23, [sp, #0x150]
   a9f10: a95467fc     	ldp	x28, x25, [sp, #0x140]
   a9f14: 910643ff     	add	sp, sp, #0x190
   a9f18: d65f03c0     	ret
   a9f1c: 320003e0     	orr	w0, wzr, #0x1
   a9f20: 97fe53b8     	bl	0x3ee00 <Snpe_Util_IsRuntimeAvailable@plt>
   a9f24: 34000120     	cbz	w0, 0xa9f48 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4160c>
   a9f28: 320003e8     	orr	w8, wzr, #0x1
   a9f2c: b90002a8     	str	w8, [x21]
   a9f30: 90000e61     	adrp	x1, 0x275000
   a9f34: 91047c21     	add	x1, x1, #0x11f
   a9f38: 320007e2     	orr	w2, wzr, #0x3
   a9f3c: aa1303e0     	mov	x0, x19
   a9f40: 97feeeed     	bl	0x65af4 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x13b8>
   a9f44: 14000007     	b	0xa9f60 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41624>
   a9f48: b90002bf     	str	wzr, [x21]
   a9f4c: 90000e61     	adrp	x1, 0x275000
   a9f50: 91046c21     	add	x1, x1, #0x11b
   a9f54: 320007e2     	orr	w2, wzr, #0x3
   a9f58: aa1303e0     	mov	x0, x19
   a9f5c: 97feeee6     	bl	0x65af4 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x13b8>
   a9f60: 90000e61     	adrp	x1, 0x275000
   a9f64: 911ac021     	add	x1, x1, #0x6b0
   a9f68: 910083e0     	add	x0, sp, #0x20
   a9f6c: 321f1fe2     	orr	w2, wzr, #0x1fe
   a9f70: 320003e3     	orr	w3, wzr, #0x1
   a9f74: 97fefb27     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   a9f78: 90000e61     	adrp	x1, 0x275000
   a9f7c: 9104e021     	add	x1, x1, #0x138
   a9f80: 910083e0     	add	x0, sp, #0x20
   a9f84: 52800142     	mov	w2, #0xa                // =10
   a9f88: 97fed26a     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9f8c: 394003e8     	ldrb	w8, [sp]
   a9f90: a940a7ea     	ldp	x10, x9, [sp, #0x8]
   a9f94: 910003eb     	mov	x11, sp
   a9f98: b240016b     	orr	x11, x11, #0x1
   a9f9c: 7200011f     	tst	w8, #0x1
   a9fa0: 53017d0c     	lsr	w12, w8, #1
   a9fa4: 9a890161     	csel	x1, x11, x9, eq
   a9fa8: 9a8a0182     	csel	x2, x12, x10, eq
   a9fac: 910083e0     	add	x0, sp, #0x20
   a9fb0: 97fed260     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9fb4: 90000e61     	adrp	x1, 0x275000
   a9fb8: 91050c21     	add	x1, x1, #0x143
   a9fbc: 910083e0     	add	x0, sp, #0x20
   a9fc0: 52800362     	mov	w2, #0x1b               // =27
   a9fc4: 97fed25b     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9fc8: 39422288     	ldrb	w8, [x20, #0x88]
   a9fcc: a9492a89     	ldp	x9, x10, [x20, #0x90]
   a9fd0: 9100066b     	add	x11, x19, #0x1
   a9fd4: 7200011f     	tst	w8, #0x1
   a9fd8: 53017d0c     	lsr	w12, w8, #1
   a9fdc: 9a8a0161     	csel	x1, x11, x10, eq
   a9fe0: 9a890182     	csel	x2, x12, x9, eq
   a9fe4: 910083e0     	add	x0, sp, #0x20
   a9fe8: 97fed252     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   a9fec: 910083e0     	add	x0, sp, #0x20
   a9ff0: 97fefcb5     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   a9ff4: 394003e8     	ldrb	w8, [sp]
   a9ff8: 3707f768     	tbnz	w8, #0x0, 0xa9ee4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x415a8>
   a9ffc: 17ffffbc     	b	0xa9eec <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x415b0>
   aa000: 97fe53c0     	bl	0x3ef00 <__stack_chk_fail@plt>
   aa004: 910003e0     	mov	x0, sp
   aa008: 97feef0f     	bl	0x65c44 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0x1508>
   aa00c: 14000007     	b	0xaa028 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x416ec>
   aa010: aa0003f3     	mov	x19, x0
   aa014: 910083e0     	add	x0, sp, #0x20
   aa018: 97fefcab     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   aa01c: 394003e8     	ldrb	w8, [sp]
   aa020: 370000a8     	tbnz	w8, #0x0, 0xaa034 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x416f8>
   aa024: 1400000b     	b	0xaa050 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41714>
   aa028: aa0003f3     	mov	x19, x0
   aa02c: 394003e8     	ldrb	w8, [sp]
   aa030: 36000108     	tbz	w8, #0x0, 0xaa050 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41714>
   aa034: f9400be0     	ldr	x0, [sp, #0x10]
   aa038: 9406b7ee     	bl	0x257ff0 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x1ef6b4>
   aa03c: aa1303e0     	mov	x0, x19
   aa040: 9407114f     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>
   aa044: aa0003f3     	mov	x19, x0
   aa048: 910083e0     	add	x0, sp, #0x20
   aa04c: 97fefc9e     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   aa050: aa1303e0     	mov	x0, x19
   aa054: 9407114a     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>
   aa058: d10583ff     	sub	sp, sp, #0x160
   aa05c: f90093fc     	str	x28, [sp, #0x120]
   aa060: a91357f6     	stp	x22, x21, [sp, #0x130]
   aa064: a9144ff4     	stp	x20, x19, [sp, #0x140]
   aa068: a9157bfd     	stp	x29, x30, [sp, #0x150]
   aa06c: 910543fd     	add	x29, sp, #0x150
   aa070: d53bd055     	mrs	x21, TPIDR_EL0
   aa074: f94016a8     	ldr	x8, [x21, #0x28]
   aa078: aa0003f6     	mov	x22, x0
   aa07c: aa0003f3     	mov	x19, x0
   aa080: f81c83a8     	stur	x8, [x29, #-0x38]
   aa084: 38488ec8     	ldrb	w8, [x22, #0x88]!
   aa088: f94006c9     	ldr	x9, [x22, #0x8]
   aa08c: 53017d0a     	lsr	w10, w8, #1
   aa090: 7200011f     	tst	w8, #0x1
   aa094: 9a890149     	csel	x9, x10, x9, eq
   aa098: f1000d3f     	cmp	x9, #0x3
   aa09c: 540007e1     	b.ne	0xaa198 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4185c>
   aa0a0: f9404e69     	ldr	x9, [x19, #0x98]
   aa0a4: 7200011f     	tst	w8, #0x1
   aa0a8: f0000e41     	adrp	x1, 0x275000
   aa0ac: 91046c21     	add	x1, x1, #0x11b
   aa0b0: 9a961534     	csinc	x20, x9, x22, ne
   aa0b4: 320007e2     	orr	w2, wzr, #0x3
   aa0b8: aa1403e0     	mov	x0, x20
   aa0bc: 97fe5339     	bl	0x3eda0 <memcmp@plt>
   aa0c0: 35000060     	cbnz	w0, 0xaa0cc <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41790>
   aa0c4: b9421268     	ldr	w8, [x19, #0x210]
   aa0c8: 34000968     	cbz	w8, 0xaa1f4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x418b8>
   aa0cc: f0000e41     	adrp	x1, 0x275000
   aa0d0: 91047c21     	add	x1, x1, #0x11f
   aa0d4: 320007e2     	orr	w2, wzr, #0x3
   aa0d8: aa1403e0     	mov	x0, x20
   aa0dc: 97fe5331     	bl	0x3eda0 <memcmp@plt>
   aa0e0: 35000240     	cbnz	w0, 0xaa128 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x417ec>
   aa0e4: b9421268     	ldr	w8, [x19, #0x210]
   aa0e8: 7100051f     	cmp	w8, #0x1
   aa0ec: 540001e1     	b.ne	0xaa128 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x417ec>
   aa0f0: f0000e41     	adrp	x1, 0x275000
   aa0f4: 321e03e8     	orr	w8, wzr, #0x4
   aa0f8: 911ac021     	add	x1, x1, #0x6b0
   aa0fc: 910003e0     	mov	x0, sp
   aa100: 528041c2     	mov	w2, #0x20e              // =526
   aa104: 2a1f03e3     	mov	w3, wzr
   aa108: b9021668     	str	w8, [x19, #0x214]
   aa10c: 97fefac1     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   aa110: f0000e41     	adrp	x1, 0x275000
   aa114: 9105e421     	add	x1, x1, #0x179
   aa118: 910003e0     	mov	x0, sp
   aa11c: 52800322     	mov	w2, #0x19               // =25
   aa120: 97fed204     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   aa124: 14000041     	b	0xaa228 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x418ec>
   aa128: f0000e21     	adrp	x1, 0x271000
   aa12c: 91029421     	add	x1, x1, #0xa5
   aa130: 320007e2     	orr	w2, wzr, #0x3
   aa134: aa1403e0     	mov	x0, x20
   aa138: 97fe531a     	bl	0x3eda0 <memcmp@plt>
   aa13c: 350002e0     	cbnz	w0, 0xaa198 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4185c>
   aa140: b9421268     	ldr	w8, [x19, #0x210]
   aa144: 7100091f     	cmp	w8, #0x2
   aa148: 54000281     	b.ne	0xaa198 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x4185c>
   aa14c: d0000e48     	adrp	x8, 0x274000
   aa150: fd47a500     	ldr	d0, [x8, #0xf48]
   aa154: f0000e41     	adrp	x1, 0x275000
   aa158: 91085268     	add	x8, x19, #0x214
   aa15c: 911ac021     	add	x1, x1, #0x6b0
   aa160: 910003e0     	mov	x0, sp
   aa164: 52804282     	mov	w2, #0x214              // =532
   aa168: 2a1f03e3     	mov	w3, wzr
   aa16c: fd000100     	str	d0, [x8]
   aa170: 97fefaa8     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   aa174: f0000e41     	adrp	x1, 0x275000
   aa178: 91064c21     	add	x1, x1, #0x193
   aa17c: 910003e0     	mov	x0, sp
   aa180: 528002a2     	mov	w2, #0x15               // =21
   aa184: 97fed1eb     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   aa188: b9421a61     	ldr	w1, [x19, #0x218]
   aa18c: 910003e0     	mov	x0, sp
   aa190: 97feebf4     	bl	0x65160 <_ZN9XMFaceImp10getEyeRectERKNSt6__ndk16vectorI8XMPointFNS0_9allocatorIS2_EEEER6XMRectS9_+0xa24>
   aa194: 14000025     	b	0xaa228 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x418ec>
   aa198: f0000e41     	adrp	x1, 0x275000
   aa19c: 911ac021     	add	x1, x1, #0x6b0
   aa1a0: 910003e0     	mov	x0, sp
   aa1a4: 52804302     	mov	w2, #0x218              // =536
   aa1a8: 321f03e3     	orr	w3, wzr, #0x2
   aa1ac: 97fefa99     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   aa1b0: f0000e41     	adrp	x1, 0x275000
   aa1b4: 9106a421     	add	x1, x1, #0x1a9
   aa1b8: 910003e0     	mov	x0, sp
   aa1bc: 528002c2     	mov	w2, #0x16               // =22
   aa1c0: 97fed1dc     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   aa1c4: 39422268     	ldrb	w8, [x19, #0x88]
   aa1c8: a949266a     	ldp	x10, x9, [x19, #0x90]
   aa1cc: 7200011f     	tst	w8, #0x1
   aa1d0: 53017d0b     	lsr	w11, w8, #1
   aa1d4: 9a961521     	csinc	x1, x9, x22, ne
   aa1d8: 9a8a0162     	csel	x2, x11, x10, eq
   aa1dc: 910003e0     	mov	x0, sp
   aa1e0: 97fed1d4     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   aa1e4: 910003e0     	mov	x0, sp
   aa1e8: 97fefc37     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   aa1ec: 2a1f03e0     	mov	w0, wzr
   aa1f0: 14000011     	b	0xaa234 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x418f8>
   aa1f4: f0000e41     	adrp	x1, 0x275000
   aa1f8: 321e03e8     	orr	w8, wzr, #0x4
   aa1fc: 911ac021     	add	x1, x1, #0x6b0
   aa200: 910003e0     	mov	x0, sp
   aa204: 52804122     	mov	w2, #0x209              // =521
   aa208: 2a1f03e3     	mov	w3, wzr
   aa20c: b9021668     	str	w8, [x19, #0x214]
   aa210: 97fefa80     	bl	0x68c10 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x2d4>
   aa214: f0000e41     	adrp	x1, 0x275000
   aa218: 91057c21     	add	x1, x1, #0x15f
   aa21c: 910003e0     	mov	x0, sp
   aa220: 52800322     	mov	w2, #0x19               // =25
   aa224: 97fed1c3     	bl	0x5e930 <XMFaceSetParam_MinFaceSize+0x3c>
   aa228: 910003e0     	mov	x0, sp
   aa22c: 97fefc26     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   aa230: 320003e0     	orr	w0, wzr, #0x1
   aa234: f94016a8     	ldr	x8, [x21, #0x28]
   aa238: f85c83a9     	ldur	x9, [x29, #-0x38]
   aa23c: eb09011f     	cmp	x8, x9
   aa240: 540000e1     	b.ne	0xaa25c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41920>
   aa244: a9557bfd     	ldp	x29, x30, [sp, #0x150]
   aa248: a9544ff4     	ldp	x20, x19, [sp, #0x140]
   aa24c: a95357f6     	ldp	x22, x21, [sp, #0x130]
   aa250: f94093fc     	ldr	x28, [sp, #0x120]
   aa254: 910583ff     	add	sp, sp, #0x160
   aa258: d65f03c0     	ret
   aa25c: 97fe5329     	bl	0x3ef00 <__stack_chk_fail@plt>
   aa260: 14000003     	b	0xaa26c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41930>
   aa264: 14000002     	b	0xaa26c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41930>
   aa268: 14000001     	b	0xaa26c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x41930>
   aa26c: aa0003f3     	mov	x19, x0
   aa270: 910003e0     	mov	x0, sp
   aa274: 97fefc14     	bl	0x692c4 <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x988>
   aa278: aa1303e0     	mov	x0, x19
   aa27c: 940710c0     	bl	0x26e57c <_ZN7MiAILab10XMFaceProp15getSDKDebugFlagEv+0x205c40>
