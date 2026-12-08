
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libGPTEE_vendor.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000002000 <.text>:
    2000: d503245f     	bti	c
    2004: 90000020     	adrp	x0, 0x6000
    2008: 91000000     	add	x0, x0, #0x0
    200c: 14000c99     	b	0x5270 <__cxa_finalize@plt>
    2010: d503245f     	bti	c
    2014: d65f03c0     	ret
    2018: d503245f     	bti	c
    201c: 17fffffd     	b	0x2010 <.text+0x10>
    2020: d503245f     	bti	c
    2024: f0ffffe8     	adrp	x8, 0x1000
    2028: 91080d08     	add	x8, x8, #0x203
    202c: f0ffffe1     	adrp	x1, 0x1000
    2030: d0ffffe2     	adrp	x2, 0x0
    2034: f0ffffe5     	adrp	x5, 0x1000
    2038: 9109e821     	add	x1, x1, #0x27a
    203c: 913f4442     	add	x2, x2, #0xfd1
    2040: 9112c4a5     	add	x5, x5, #0x4b1
    2044: 9100cd03     	add	x3, x8, #0x33
    2048: 52800060     	mov	w0, #0x3                // =3
    204c: 52800544     	mov	w4, #0x2a               // =42
    2050: 14000c8c     	b	0x5280 <__android_log_print@plt>
    2054: d503233f     	paciasp
    2058: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    205c: f9000bf3     	str	x19, [sp, #0x10]
    2060: 910003fd     	mov	x29, sp
    2064: 90000033     	adrp	x19, 0x6000
    2068: b0000021     	adrp	x1, 0x7000
    206c: 90000000     	adrp	x0, 0x2000 <.text>
    2070: 91000273     	add	x19, x19, #0x0
    2074: 910ca021     	add	x1, x1, #0x328
    2078: 9102c000     	add	x0, x0, #0xb0
    207c: aa1303e2     	mov	x2, x19
    2080: a9000421     	stp	x1, x1, [x1]
    2084: f900083f     	str	xzr, [x1, #0x10]
    2088: 94000c82     	bl	0x5290 <__cxa_atexit@plt>
    208c: 90000020     	adrp	x0, 0x6000
    2090: f9412800     	ldr	x0, [x0, #0x250]
    2094: aa1303e2     	mov	x2, x19
    2098: f9400bf3     	ldr	x19, [sp, #0x10]
    209c: b0000021     	adrp	x1, 0x7000
    20a0: 910d0021     	add	x1, x1, #0x340
    20a4: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    20a8: d50323bf     	autiasp
    20ac: 14000c79     	b	0x5290 <__cxa_atexit@plt>
    20b0: d503233f     	paciasp
    20b4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    20b8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    20bc: 910003fd     	mov	x29, sp
    20c0: f9400808     	ldr	x8, [x0, #0x10]
    20c4: b4000228     	cbz	x8, 0x2108 <.text+0x108>
    20c8: aa0003f3     	mov	x19, x0
    20cc: a9400008     	ldp	x8, x0, [x0]
    20d0: f9400509     	ldr	x9, [x8, #0x8]
    20d4: f940000a     	ldr	x10, [x0]
    20d8: eb13001f     	cmp	x0, x19
    20dc: f9000549     	str	x9, [x10, #0x8]
    20e0: f9400009     	ldr	x9, [x0]
    20e4: f9400508     	ldr	x8, [x8, #0x8]
    20e8: f9000109     	str	x9, [x8]
    20ec: f9000a7f     	str	xzr, [x19, #0x10]
    20f0: 540000c0     	b.eq	0x2108 <.text+0x108>
    20f4: f9400414     	ldr	x20, [x0, #0x8]
    20f8: 94000c6a     	bl	0x52a0 <_ZdlPv@plt>
    20fc: eb13029f     	cmp	x20, x19
    2100: aa1403e0     	mov	x0, x20
    2104: 54ffff81     	b.ne	0x20f4 <.text+0xf4>
    2108: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    210c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2110: d50323bf     	autiasp
    2114: d65f03c0     	ret
    2118: d503233f     	paciasp
    211c: d100c3ff     	sub	sp, sp, #0x30
    2120: a9017bfd     	stp	x29, x30, [sp, #0x10]
    2124: a9024ff4     	stp	x20, x19, [sp, #0x20]
    2128: 910043fd     	add	x29, sp, #0x10
    212c: d53bd054     	mrs	x20, TPIDR_EL0
    2130: f9401688     	ldr	x8, [x20, #0x28]
    2134: f0ffffe1     	adrp	x1, 0x1000
    2138: f0ffffe2     	adrp	x2, 0x1000
    213c: f0ffffe5     	adrp	x5, 0x1000
    2140: f90007e8     	str	x8, [sp, #0x8]
    2144: f0ffffe8     	adrp	x8, 0x1000
    2148: 91080d08     	add	x8, x8, #0x203
    214c: 9109e821     	add	x1, x1, #0x27a
    2150: 91092442     	add	x2, x2, #0x249
    2154: 910bf0a5     	add	x5, x5, #0x2fc
    2158: 9100cd03     	add	x3, x8, #0x33
    215c: 52800060     	mov	w0, #0x3                // =3
    2160: 528005a4     	mov	w4, #0x2d               // =45
    2164: 94000c47     	bl	0x5280 <__android_log_print@plt>
    2168: b0000033     	adrp	x19, 0x7000
    216c: 910ca273     	add	x19, x19, #0x328
    2170: f9400a68     	ldr	x8, [x19, #0x10]
    2174: b4000148     	cbz	x8, 0x219c <.text+0x19c>
    2178: f9400268     	ldr	x8, [x19]
    217c: f9400900     	ldr	x0, [x8, #0x10]
    2180: f90003e0     	str	x0, [sp]
    2184: 94000c4b     	bl	0x52b0 <TEEC_FinalizeContext@plt>
    2188: 910003e1     	mov	x1, sp
    218c: aa1303e0     	mov	x0, x19
    2190: 94000c4c     	bl	0x52c0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_@plt>
    2194: f9400a68     	ldr	x8, [x19, #0x10]
    2198: b5ffff08     	cbnz	x8, 0x2178 <.text+0x178>
    219c: f9401688     	ldr	x8, [x20, #0x28]
    21a0: f94007e9     	ldr	x9, [sp, #0x8]
    21a4: eb09011f     	cmp	x8, x9
    21a8: 540000c1     	b.ne	0x21c0 <.text+0x1c0>
    21ac: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    21b0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    21b4: 9100c3ff     	add	sp, sp, #0x30
    21b8: d50323bf     	autiasp
    21bc: d65f03c0     	ret
    21c0: 94000c44     	bl	0x52d0 <__stack_chk_fail@plt>
    21c4: d503233f     	paciasp
    21c8: d10183ff     	sub	sp, sp, #0x60
    21cc: a9027bfd     	stp	x29, x30, [sp, #0x20]
    21d0: f9001bf7     	str	x23, [sp, #0x30]
    21d4: a90457f6     	stp	x22, x21, [sp, #0x40]
    21d8: a9054ff4     	stp	x20, x19, [sp, #0x50]
    21dc: 910083fd     	add	x29, sp, #0x20
    21e0: d53bd056     	mrs	x22, TPIDR_EL0
    21e4: f94016c8     	ldr	x8, [x22, #0x28]
    21e8: f81f83a8     	stur	x8, [x29, #-0x8]
    21ec: f9000be0     	str	x0, [sp, #0x10]
    21f0: b4000aa0     	cbz	x0, 0x2344 <.text+0x344>
    21f4: f9400013     	ldr	x19, [x0]
    21f8: b4000a73     	cbz	x19, 0x2344 <.text+0x344>
    21fc: f9401268     	ldr	x8, [x19, #0x20]
    2200: 91004274     	add	x20, x19, #0x10
    2204: b4000148     	cbz	x8, 0x222c <.text+0x22c>
    2208: f9400a68     	ldr	x8, [x19, #0x10]
    220c: f9400900     	ldr	x0, [x8, #0x10]
    2210: f90007e0     	str	x0, [sp, #0x8]
    2214: 94000c33     	bl	0x52e0 <TEEC_CloseSession@plt>
    2218: 910023e1     	add	x1, sp, #0x8
    221c: aa1403e0     	mov	x0, x20
    2220: 94000c34     	bl	0x52f0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_@plt>
    2224: f9401268     	ldr	x8, [x19, #0x20]
    2228: b5ffff08     	cbnz	x8, 0x2208 <.text+0x208>
    222c: f9401e68     	ldr	x8, [x19, #0x38]
    2230: 9100a275     	add	x21, x19, #0x28
    2234: b4000148     	cbz	x8, 0x225c <.text+0x25c>
    2238: f9401668     	ldr	x8, [x19, #0x28]
    223c: f9400900     	ldr	x0, [x8, #0x10]
    2240: f90007e0     	str	x0, [sp, #0x8]
    2244: 94000c2f     	bl	0x5300 <TEEC_ReleaseSharedMemory@plt>
    2248: 910023e1     	add	x1, sp, #0x8
    224c: aa1503e0     	mov	x0, x21
    2250: 94000c30     	bl	0x5310 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_@plt>
    2254: f9401e68     	ldr	x8, [x19, #0x38]
    2258: b5ffff08     	cbnz	x8, 0x2238 <.text+0x238>
    225c: f9400268     	ldr	x8, [x19]
    2260: f9400508     	ldr	x8, [x8, #0x8]
    2264: b4000308     	cbz	x8, 0x22c4 <.text+0x2c4>
    2268: f0000009     	adrp	x9, 0x5000 <__cfi_check>
    226c: 9107e129     	add	x9, x9, #0x1f8
    2270: eb09011f     	cmp	x8, x9
    2274: 54000961     	b.ne	0x23a0 <.text+0x3a0>
    2278: f9400be0     	ldr	x0, [sp, #0x10]
    227c: d63f0100     	blr	x8
    2280: f9401e68     	ldr	x8, [x19, #0x38]
    2284: b4000208     	cbz	x8, 0x22c4 <.text+0x2c4>
    2288: a9428268     	ldp	x8, x0, [x19, #0x28]
    228c: f9400509     	ldr	x9, [x8, #0x8]
    2290: f940000a     	ldr	x10, [x0]
    2294: eb15001f     	cmp	x0, x21
    2298: f9000549     	str	x9, [x10, #0x8]
    229c: f9400009     	ldr	x9, [x0]
    22a0: f9400508     	ldr	x8, [x8, #0x8]
    22a4: f9000109     	str	x9, [x8]
    22a8: f9001e7f     	str	xzr, [x19, #0x38]
    22ac: 540000c0     	b.eq	0x22c4 <.text+0x2c4>
    22b0: f9400417     	ldr	x23, [x0, #0x8]
    22b4: 94000bfb     	bl	0x52a0 <_ZdlPv@plt>
    22b8: eb1502ff     	cmp	x23, x21
    22bc: aa1703e0     	mov	x0, x23
    22c0: 54ffff81     	b.ne	0x22b0 <.text+0x2b0>
    22c4: f9401268     	ldr	x8, [x19, #0x20]
    22c8: b4000208     	cbz	x8, 0x2308 <.text+0x308>
    22cc: a9410268     	ldp	x8, x0, [x19, #0x10]
    22d0: f9400509     	ldr	x9, [x8, #0x8]
    22d4: f940000a     	ldr	x10, [x0]
    22d8: eb14001f     	cmp	x0, x20
    22dc: f9000549     	str	x9, [x10, #0x8]
    22e0: f9400009     	ldr	x9, [x0]
    22e4: f9400508     	ldr	x8, [x8, #0x8]
    22e8: f9000109     	str	x9, [x8]
    22ec: f900127f     	str	xzr, [x19, #0x20]
    22f0: 540000c0     	b.eq	0x2308 <.text+0x308>
    22f4: f9400415     	ldr	x21, [x0, #0x8]
    22f8: 94000bea     	bl	0x52a0 <_ZdlPv@plt>
    22fc: eb1402bf     	cmp	x21, x20
    2300: aa1503e0     	mov	x0, x21
    2304: 54ffff81     	b.ne	0x22f4 <.text+0x2f4>
    2308: aa1303e0     	mov	x0, x19
    230c: 94000be5     	bl	0x52a0 <_ZdlPv@plt>
    2310: f9400be8     	ldr	x8, [sp, #0x10]
    2314: b0000033     	adrp	x19, 0x7000
    2318: 910d0273     	add	x19, x19, #0x340
    231c: aa1303e0     	mov	x0, x19
    2320: f900011f     	str	xzr, [x8]
    2324: 94000bff     	bl	0x5320 <_ZNSt3__15mutex4lockEv@plt>
    2328: b0000020     	adrp	x0, 0x7000
    232c: 910ca000     	add	x0, x0, #0x328
    2330: 910043e1     	add	x1, sp, #0x10
    2334: 94000be3     	bl	0x52c0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_@plt>
    2338: aa1303e0     	mov	x0, x19
    233c: 94000bfd     	bl	0x5330 <_ZNSt3__15mutex6unlockEv@plt>
    2340: 1400000d     	b	0x2374 <.text+0x374>
    2344: f0ffffe8     	adrp	x8, 0x1000
    2348: 91080d08     	add	x8, x8, #0x203
    234c: f0ffffe1     	adrp	x1, 0x1000
    2350: f0ffffe2     	adrp	x2, 0x1000
    2354: f0ffffe5     	adrp	x5, 0x1000
    2358: 9109e821     	add	x1, x1, #0x27a
    235c: 910edc42     	add	x2, x2, #0x3b7
    2360: 910508a5     	add	x5, x5, #0x142
    2364: 9100cd03     	add	x3, x8, #0x33
    2368: 528000c0     	mov	w0, #0x6                // =6
    236c: 528016a4     	mov	w4, #0xb5               // =181
    2370: 94000bc4     	bl	0x5280 <__android_log_print@plt>
    2374: f94016c8     	ldr	x8, [x22, #0x28]
    2378: f85f83a9     	ldur	x9, [x29, #-0x8]
    237c: eb09011f     	cmp	x8, x9
    2380: 54000221     	b.ne	0x23c4 <.text+0x3c4>
    2384: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    2388: a94457f6     	ldp	x22, x21, [sp, #0x40]
    238c: f9401bf7     	ldr	x23, [sp, #0x30]
    2390: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    2394: 910183ff     	add	sp, sp, #0x60
    2398: d50323bf     	autiasp
    239c: d65f03c0     	ret
    23a0: d281f640     	mov	x0, #0xfb2              // =4018
    23a4: f2acc920     	movk	x0, #0x6649, lsl #16
    23a8: f2d75020     	movk	x0, #0xba81, lsl #32
    23ac: f2e79660     	movk	x0, #0x3cb3, lsl #48
    23b0: aa0803e1     	mov	x1, x8
    23b4: f90003e8     	str	x8, [sp]
    23b8: 94000be2     	bl	0x5340 <__cfi_slowpath@plt>
    23bc: f94003e8     	ldr	x8, [sp]
    23c0: 17ffffae     	b	0x2278 <.text+0x278>
    23c4: 94000bc3     	bl	0x52d0 <__stack_chk_fail@plt>

00000000000023c8 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_>:
    23c8: d503233f     	paciasp
    23cc: d10143ff     	sub	sp, sp, #0x50
    23d0: a9027bfd     	stp	x29, x30, [sp, #0x20]
    23d4: f9001bf5     	str	x21, [sp, #0x30]
    23d8: a9044ff4     	stp	x20, x19, [sp, #0x40]
    23dc: 910083fd     	add	x29, sp, #0x20
    23e0: d53bd053     	mrs	x19, TPIDR_EL0
    23e4: f9401669     	ldr	x9, [x19, #0x28]
    23e8: 910003e8     	mov	x8, sp
    23ec: f81f83a9     	stur	x9, [x29, #-0x8]
    23f0: a90023e8     	stp	x8, x8, [sp]
    23f4: f9000bff     	str	xzr, [sp, #0x10]
    23f8: f940040b     	ldr	x11, [x0, #0x8]
    23fc: eb00017f     	cmp	x11, x0
    2400: 54000a60     	b.eq	0x254c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2404: 910003e9     	mov	x9, sp
    2408: 14000004     	b	0x2418 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x50>
    240c: eb00015f     	cmp	x10, x0
    2410: aa0a03eb     	mov	x11, x10
    2414: 54000780     	b.eq	0x2504 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x13c>
    2418: f940002c     	ldr	x12, [x1]
    241c: a940b56a     	ldp	x10, x13, [x11, #0x8]
    2420: eb0c01bf     	cmp	x13, x12
    2424: 54ffff41     	b.ne	0x240c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2428: eb00015f     	cmp	x10, x0
    242c: 54000120     	b.eq	0x2450 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x88>
    2430: f940094c     	ldr	x12, [x10, #0x10]
    2434: eb0d019f     	cmp	x12, x13
    2438: 1a9f17ec     	cset	w12, eq
    243c: 540000e1     	b.ne	0x2458 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x90>
    2440: f940054a     	ldr	x10, [x10, #0x8]
    2444: eb00015f     	cmp	x10, x0
    2448: 54ffff41     	b.ne	0x2430 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x68>
    244c: 14000002     	b	0x2454 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x8c>
    2450: 5280002c     	mov	w12, #0x1               // =1
    2454: aa0003ea     	mov	x10, x0
    2458: eb0a017f     	cmp	x11, x10
    245c: 540004e0     	b.eq	0x24f8 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x130>
    2460: f9400149     	ldr	x9, [x10]
    2464: eb00011f     	cmp	x8, x0
    2468: 54000320     	b.eq	0x24cc <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x104>
    246c: eb0b013f     	cmp	x9, x11
    2470: 54000180     	b.eq	0x24a0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0xd8>
    2474: aa1f03ee     	mov	x14, xzr
    2478: aa0b03ef     	mov	x15, x11
    247c: b10005cd     	adds	x13, x14, #0x1
    2480: 540007a6     	b.vs	0x2574 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    2484: f94005ef     	ldr	x15, [x15, #0x8]
    2488: 910005ce     	add	x14, x14, #0x1
    248c: eb0901ff     	cmp	x15, x9
    2490: 54ffff61     	b.ne	0x247c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0xb4>
    2494: b10005ad     	adds	x13, x13, #0x1
    2498: 540000a7     	b.vc	0x24ac <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0xe4>
    249c: 14000036     	b	0x2574 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    24a0: aa1f03ed     	mov	x13, xzr
    24a4: b10005ad     	adds	x13, x13, #0x1
    24a8: 54000666     	b.vs	0x2574 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    24ac: f940080e     	ldr	x14, [x0, #0x10]
    24b0: eb0d01ce     	subs	x14, x14, x13
    24b4: 54000643     	b.lo	0x257c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1b4>
    24b8: f900080e     	str	x14, [x0, #0x10]
    24bc: f9400bee     	ldr	x14, [sp, #0x10]
    24c0: ab0d01cd     	adds	x13, x14, x13
    24c4: 54000582     	b.hs	0x2574 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    24c8: f9000bed     	str	x13, [sp, #0x10]
    24cc: f940052d     	ldr	x13, [x9, #0x8]
    24d0: f940016e     	ldr	x14, [x11]
    24d4: f90005cd     	str	x13, [x14, #0x8]
    24d8: f940016d     	ldr	x13, [x11]
    24dc: f940052e     	ldr	x14, [x9, #0x8]
    24e0: f90001cd     	str	x13, [x14]
    24e4: f94003ed     	ldr	x13, [sp]
    24e8: f90005ab     	str	x11, [x13, #0x8]
    24ec: f900016d     	str	x13, [x11]
    24f0: f90003e9     	str	x9, [sp]
    24f4: f9000528     	str	x8, [x9, #0x8]
    24f8: 3707f8ac     	tbnz	w12, #0x0, 0x240c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    24fc: f940054a     	ldr	x10, [x10, #0x8]
    2500: 17ffffc3     	b	0x240c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2504: f9400be8     	ldr	x8, [sp, #0x10]
    2508: b4000228     	cbz	x8, 0x254c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    250c: f94007e0     	ldr	x0, [sp, #0x8]
    2510: f9400528     	ldr	x8, [x9, #0x8]
    2514: 910003f4     	mov	x20, sp
    2518: f940000a     	ldr	x10, [x0]
    251c: eb14001f     	cmp	x0, x20
    2520: f9000548     	str	x8, [x10, #0x8]
    2524: f9400008     	ldr	x8, [x0]
    2528: f9400529     	ldr	x9, [x9, #0x8]
    252c: f9000128     	str	x8, [x9]
    2530: f9000bff     	str	xzr, [sp, #0x10]
    2534: 540000c0     	b.eq	0x254c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2538: f9400415     	ldr	x21, [x0, #0x8]
    253c: 94000b59     	bl	0x52a0 <_ZdlPv@plt>
    2540: eb1402bf     	cmp	x21, x20
    2544: aa1503e0     	mov	x0, x21
    2548: 54ffff81     	b.ne	0x2538 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x170>
    254c: f9401668     	ldr	x8, [x19, #0x28]
    2550: f85f83a9     	ldur	x9, [x29, #-0x8]
    2554: eb09011f     	cmp	x8, x9
    2558: 54000161     	b.ne	0x2584 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_+0x1bc>
    255c: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    2560: f9401bf5     	ldr	x21, [sp, #0x30]
    2564: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    2568: 910143ff     	add	sp, sp, #0x50
    256c: d50323bf     	autiasp
    2570: d65f03c0     	ret
    2574: 2a1f03e0     	mov	w0, wzr
    2578: 94000b76     	bl	0x5350 <abort@plt>
    257c: 528002a0     	mov	w0, #0x15               // =21
    2580: 94000b74     	bl	0x5350 <abort@plt>
    2584: 94000b53     	bl	0x52d0 <__stack_chk_fail@plt>

0000000000002588 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_>:
    2588: d503233f     	paciasp
    258c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2590: 910003fd     	mov	x29, sp
    2594: eb04007f     	cmp	x3, x4
    2598: 54000500     	b.eq	0x2638 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xb0>
    259c: f9400088     	ldr	x8, [x4]
    25a0: eb02001f     	cmp	x0, x2
    25a4: 54000320     	b.eq	0x2608 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x80>
    25a8: eb03011f     	cmp	x8, x3
    25ac: 54000180     	b.eq	0x25dc <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x54>
    25b0: aa1f03ea     	mov	x10, xzr
    25b4: aa0303eb     	mov	x11, x3
    25b8: b1000549     	adds	x9, x10, #0x1
    25bc: 54000446     	b.vs	0x2644 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    25c0: f940056b     	ldr	x11, [x11, #0x8]
    25c4: 9100054a     	add	x10, x10, #0x1
    25c8: eb08017f     	cmp	x11, x8
    25cc: 54ffff61     	b.ne	0x25b8 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x30>
    25d0: b1000529     	adds	x9, x9, #0x1
    25d4: 540000a7     	b.vc	0x25e8 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x60>
    25d8: 1400001b     	b	0x2644 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    25dc: aa1f03e9     	mov	x9, xzr
    25e0: b1000529     	adds	x9, x9, #0x1
    25e4: 54000306     	b.vs	0x2644 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    25e8: f940084a     	ldr	x10, [x2, #0x10]
    25ec: eb09014a     	subs	x10, x10, x9
    25f0: 540002e3     	b.lo	0x264c <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xc4>
    25f4: f900084a     	str	x10, [x2, #0x10]
    25f8: f940080a     	ldr	x10, [x0, #0x10]
    25fc: ab090149     	adds	x9, x10, x9
    2600: 54000222     	b.hs	0x2644 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2604: f9000809     	str	x9, [x0, #0x10]
    2608: f9400509     	ldr	x9, [x8, #0x8]
    260c: f940006a     	ldr	x10, [x3]
    2610: f9000549     	str	x9, [x10, #0x8]
    2614: f9400069     	ldr	x9, [x3]
    2618: f940050a     	ldr	x10, [x8, #0x8]
    261c: f9000149     	str	x9, [x10]
    2620: f9400029     	ldr	x9, [x1]
    2624: f9000523     	str	x3, [x9, #0x8]
    2628: f9400029     	ldr	x9, [x1]
    262c: f9000069     	str	x9, [x3]
    2630: f9000028     	str	x8, [x1]
    2634: f9000501     	str	x1, [x8, #0x8]
    2638: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    263c: d50323bf     	autiasp
    2640: d65f03c0     	ret
    2644: 2a1f03e0     	mov	w0, wzr
    2648: 94000b42     	bl	0x5350 <abort@plt>
    264c: 528002a0     	mov	w0, #0x15               // =21
    2650: 94000b40     	bl	0x5350 <abort@plt>
    2654: d503233f     	paciasp
    2658: d10143ff     	sub	sp, sp, #0x50
    265c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    2660: a90357f6     	stp	x22, x21, [sp, #0x30]
    2664: a9044ff4     	stp	x20, x19, [sp, #0x40]
    2668: 910083fd     	add	x29, sp, #0x20
    266c: d53bd055     	mrs	x21, TPIDR_EL0
    2670: f94016a8     	ldr	x8, [x21, #0x28]
    2674: f81f83a8     	stur	x8, [x29, #-0x8]
    2678: f9000be0     	str	x0, [sp, #0x10]
    267c: b40002c0     	cbz	x0, 0x26d4 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x14c>
    2680: f9400014     	ldr	x20, [x0]
    2684: aa0003f3     	mov	x19, x0
    2688: b40003f4     	cbz	x20, 0x2704 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x17c>
    268c: f9400296     	ldr	x22, [x20]
    2690: b4000536     	cbz	x22, 0x2734 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1ac>
    2694: f94002c8     	ldr	x8, [x22]
    2698: f9401908     	ldr	x8, [x8, #0x30]
    269c: b4000648     	cbz	x8, 0x2764 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1dc>
    26a0: f0000009     	adrp	x9, 0x5000 <__cfi_check>
    26a4: 91080129     	add	x9, x9, #0x200
    26a8: eb09011f     	cmp	x8, x9
    26ac: 54000881     	b.ne	0x27bc <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x234>
    26b0: aa1303e0     	mov	x0, x19
    26b4: d63f0100     	blr	x8
    26b8: aa1403e0     	mov	x0, x20
    26bc: 94000af9     	bl	0x52a0 <_ZdlPv@plt>
    26c0: 910042c0     	add	x0, x22, #0x10
    26c4: 910043e1     	add	x1, sp, #0x10
    26c8: f900027f     	str	xzr, [x19]
    26cc: 94000b09     	bl	0x52f0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_@plt>
    26d0: 14000031     	b	0x2794 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x20c>
    26d4: f0ffffe8     	adrp	x8, 0x1000
    26d8: 91080d08     	add	x8, x8, #0x203
    26dc: f0ffffe1     	adrp	x1, 0x1000
    26e0: f0ffffe2     	adrp	x2, 0x1000
    26e4: f0ffffe5     	adrp	x5, 0x1000
    26e8: 9109e821     	add	x1, x1, #0x27a
    26ec: 91113442     	add	x2, x2, #0x44d
    26f0: 911068a5     	add	x5, x5, #0x41a
    26f4: 9100cd03     	add	x3, x8, #0x33
    26f8: 528000c0     	mov	w0, #0x6                // =6
    26fc: 52805564     	mov	w4, #0x2ab              // =683
    2700: 14000024     	b	0x2790 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x208>
    2704: f0ffffe8     	adrp	x8, 0x1000
    2708: 91080d08     	add	x8, x8, #0x203
    270c: f0ffffe1     	adrp	x1, 0x1000
    2710: f0ffffe2     	adrp	x2, 0x1000
    2714: f0ffffe5     	adrp	x5, 0x1000
    2718: 9109e821     	add	x1, x1, #0x27a
    271c: 91021842     	add	x2, x2, #0x86
    2720: 911068a5     	add	x5, x5, #0x41a
    2724: 9100cd03     	add	x3, x8, #0x33
    2728: 528000c0     	mov	w0, #0x6                // =6
    272c: 52805624     	mov	w4, #0x2b1              // =689
    2730: 14000018     	b	0x2790 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x208>
    2734: f0ffffe8     	adrp	x8, 0x1000
    2738: 91080d08     	add	x8, x8, #0x203
    273c: f0ffffe1     	adrp	x1, 0x1000
    2740: f0ffffe2     	adrp	x2, 0x1000
    2744: f0ffffe5     	adrp	x5, 0x1000
    2748: 9109e821     	add	x1, x1, #0x27a
    274c: 91172442     	add	x2, x2, #0x5c9
    2750: 911068a5     	add	x5, x5, #0x41a
    2754: 9100cd03     	add	x3, x8, #0x33
    2758: 528000c0     	mov	w0, #0x6                // =6
    275c: 528056e4     	mov	w4, #0x2b7              // =695
    2760: 1400000c     	b	0x2790 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x208>
    2764: f0ffffe8     	adrp	x8, 0x1000
    2768: 91080d08     	add	x8, x8, #0x203
    276c: f0ffffe1     	adrp	x1, 0x1000
    2770: f0ffffe2     	adrp	x2, 0x1000
    2774: f0ffffe5     	adrp	x5, 0x1000
    2778: 9109e821     	add	x1, x1, #0x27a
    277c: 91071042     	add	x2, x2, #0x1c4
    2780: 911068a5     	add	x5, x5, #0x41a
    2784: 9100cd03     	add	x3, x8, #0x33
    2788: 528000c0     	mov	w0, #0x6                // =6
    278c: 52805784     	mov	w4, #0x2bc              // =700
    2790: 94000abc     	bl	0x5280 <__android_log_print@plt>
    2794: f94016a8     	ldr	x8, [x21, #0x28]
    2798: f85f83a9     	ldur	x9, [x29, #-0x8]
    279c: eb09011f     	cmp	x8, x9
    27a0: 54000201     	b.ne	0x27e0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x258>
    27a4: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    27a8: a94357f6     	ldp	x22, x21, [sp, #0x30]
    27ac: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    27b0: 910143ff     	add	sp, sp, #0x50
    27b4: d50323bf     	autiasp
    27b8: d65f03c0     	ret
    27bc: d2806180     	mov	x0, #0x30c              // =780
    27c0: f2a254c0     	movk	x0, #0x12a6, lsl #16
    27c4: f2d590e0     	movk	x0, #0xac87, lsl #32
    27c8: f2ee3a00     	movk	x0, #0x71d0, lsl #48
    27cc: aa0803e1     	mov	x1, x8
    27d0: f90007e8     	str	x8, [sp, #0x8]
    27d4: 94000adb     	bl	0x5340 <__cfi_slowpath@plt>
    27d8: f94007e8     	ldr	x8, [sp, #0x8]
    27dc: 17ffffb5     	b	0x26b0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x128>
    27e0: 94000abc     	bl	0x52d0 <__stack_chk_fail@plt>

00000000000027e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_>:
    27e4: d503233f     	paciasp
    27e8: d10143ff     	sub	sp, sp, #0x50
    27ec: a9027bfd     	stp	x29, x30, [sp, #0x20]
    27f0: f9001bf5     	str	x21, [sp, #0x30]
    27f4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    27f8: 910083fd     	add	x29, sp, #0x20
    27fc: d53bd053     	mrs	x19, TPIDR_EL0
    2800: f9401669     	ldr	x9, [x19, #0x28]
    2804: 910003e8     	mov	x8, sp
    2808: f81f83a9     	stur	x9, [x29, #-0x8]
    280c: a90023e8     	stp	x8, x8, [sp]
    2810: f9000bff     	str	xzr, [sp, #0x10]
    2814: f940040b     	ldr	x11, [x0, #0x8]
    2818: eb00017f     	cmp	x11, x0
    281c: 54000a60     	b.eq	0x2968 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2820: 910003e9     	mov	x9, sp
    2824: 14000004     	b	0x2834 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x50>
    2828: eb00015f     	cmp	x10, x0
    282c: aa0a03eb     	mov	x11, x10
    2830: 54000780     	b.eq	0x2920 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x13c>
    2834: f940002c     	ldr	x12, [x1]
    2838: a940b56a     	ldp	x10, x13, [x11, #0x8]
    283c: eb0c01bf     	cmp	x13, x12
    2840: 54ffff41     	b.ne	0x2828 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2844: eb00015f     	cmp	x10, x0
    2848: 54000120     	b.eq	0x286c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x88>
    284c: f940094c     	ldr	x12, [x10, #0x10]
    2850: eb0d019f     	cmp	x12, x13
    2854: 1a9f17ec     	cset	w12, eq
    2858: 540000e1     	b.ne	0x2874 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x90>
    285c: f940054a     	ldr	x10, [x10, #0x8]
    2860: eb00015f     	cmp	x10, x0
    2864: 54ffff41     	b.ne	0x284c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x68>
    2868: 14000002     	b	0x2870 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x8c>
    286c: 5280002c     	mov	w12, #0x1               // =1
    2870: aa0003ea     	mov	x10, x0
    2874: eb0a017f     	cmp	x11, x10
    2878: 540004e0     	b.eq	0x2914 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x130>
    287c: f9400149     	ldr	x9, [x10]
    2880: eb00011f     	cmp	x8, x0
    2884: 54000320     	b.eq	0x28e8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x104>
    2888: eb0b013f     	cmp	x9, x11
    288c: 54000180     	b.eq	0x28bc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0xd8>
    2890: aa1f03ee     	mov	x14, xzr
    2894: aa0b03ef     	mov	x15, x11
    2898: b10005cd     	adds	x13, x14, #0x1
    289c: 540007a6     	b.vs	0x2990 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    28a0: f94005ef     	ldr	x15, [x15, #0x8]
    28a4: 910005ce     	add	x14, x14, #0x1
    28a8: eb0901ff     	cmp	x15, x9
    28ac: 54ffff61     	b.ne	0x2898 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0xb4>
    28b0: b10005ad     	adds	x13, x13, #0x1
    28b4: 540000a7     	b.vc	0x28c8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0xe4>
    28b8: 14000036     	b	0x2990 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    28bc: aa1f03ed     	mov	x13, xzr
    28c0: b10005ad     	adds	x13, x13, #0x1
    28c4: 54000666     	b.vs	0x2990 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    28c8: f940080e     	ldr	x14, [x0, #0x10]
    28cc: eb0d01ce     	subs	x14, x14, x13
    28d0: 54000643     	b.lo	0x2998 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1b4>
    28d4: f900080e     	str	x14, [x0, #0x10]
    28d8: f9400bee     	ldr	x14, [sp, #0x10]
    28dc: ab0d01cd     	adds	x13, x14, x13
    28e0: 54000582     	b.hs	0x2990 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    28e4: f9000bed     	str	x13, [sp, #0x10]
    28e8: f940052d     	ldr	x13, [x9, #0x8]
    28ec: f940016e     	ldr	x14, [x11]
    28f0: f90005cd     	str	x13, [x14, #0x8]
    28f4: f940016d     	ldr	x13, [x11]
    28f8: f940052e     	ldr	x14, [x9, #0x8]
    28fc: f90001cd     	str	x13, [x14]
    2900: f94003ed     	ldr	x13, [sp]
    2904: f90005ab     	str	x11, [x13, #0x8]
    2908: f900016d     	str	x13, [x11]
    290c: f90003e9     	str	x9, [sp]
    2910: f9000528     	str	x8, [x9, #0x8]
    2914: 3707f8ac     	tbnz	w12, #0x0, 0x2828 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2918: f940054a     	ldr	x10, [x10, #0x8]
    291c: 17ffffc3     	b	0x2828 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2920: f9400be8     	ldr	x8, [sp, #0x10]
    2924: b4000228     	cbz	x8, 0x2968 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2928: f94007e0     	ldr	x0, [sp, #0x8]
    292c: f9400528     	ldr	x8, [x9, #0x8]
    2930: 910003f4     	mov	x20, sp
    2934: f940000a     	ldr	x10, [x0]
    2938: eb14001f     	cmp	x0, x20
    293c: f9000548     	str	x8, [x10, #0x8]
    2940: f9400008     	ldr	x8, [x0]
    2944: f9400529     	ldr	x9, [x9, #0x8]
    2948: f9000128     	str	x8, [x9]
    294c: f9000bff     	str	xzr, [sp, #0x10]
    2950: 540000c0     	b.eq	0x2968 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2954: f9400415     	ldr	x21, [x0, #0x8]
    2958: 94000a52     	bl	0x52a0 <_ZdlPv@plt>
    295c: eb1402bf     	cmp	x21, x20
    2960: aa1503e0     	mov	x0, x21
    2964: 54ffff81     	b.ne	0x2954 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x170>
    2968: f9401668     	ldr	x8, [x19, #0x28]
    296c: f85f83a9     	ldur	x9, [x29, #-0x8]
    2970: eb09011f     	cmp	x8, x9
    2974: 54000161     	b.ne	0x29a0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1bc>
    2978: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    297c: f9401bf5     	ldr	x21, [sp, #0x30]
    2980: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    2984: 910143ff     	add	sp, sp, #0x50
    2988: d50323bf     	autiasp
    298c: d65f03c0     	ret
    2990: 2a1f03e0     	mov	w0, wzr
    2994: 94000a6f     	bl	0x5350 <abort@plt>
    2998: 528002a0     	mov	w0, #0x15               // =21
    299c: 94000a6d     	bl	0x5350 <abort@plt>
    29a0: 94000a4c     	bl	0x52d0 <__stack_chk_fail@plt>
    29a4: d503233f     	paciasp
    29a8: d10143ff     	sub	sp, sp, #0x50
    29ac: a9027bfd     	stp	x29, x30, [sp, #0x20]
    29b0: a90357f6     	stp	x22, x21, [sp, #0x30]
    29b4: a9044ff4     	stp	x20, x19, [sp, #0x40]
    29b8: 910083fd     	add	x29, sp, #0x20
    29bc: d53bd055     	mrs	x21, TPIDR_EL0
    29c0: f94016a8     	ldr	x8, [x21, #0x28]
    29c4: f81f83a8     	stur	x8, [x29, #-0x8]
    29c8: f9000be0     	str	x0, [sp, #0x10]
    29cc: b40002c0     	cbz	x0, 0x2a24 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x240>
    29d0: f9400c14     	ldr	x20, [x0, #0x18]
    29d4: aa0003f3     	mov	x19, x0
    29d8: b40003f4     	cbz	x20, 0x2a54 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x270>
    29dc: f9400296     	ldr	x22, [x20]
    29e0: b4000536     	cbz	x22, 0x2a84 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x2a0>
    29e4: f94002c8     	ldr	x8, [x22]
    29e8: f9401108     	ldr	x8, [x8, #0x20]
    29ec: b4000648     	cbz	x8, 0x2ab4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x2d0>
    29f0: f0000009     	adrp	x9, 0x5000 <__cfi_check>
    29f4: 91082129     	add	x9, x9, #0x208
    29f8: eb09011f     	cmp	x8, x9
    29fc: 54000881     	b.ne	0x2b0c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x328>
    2a00: aa1303e0     	mov	x0, x19
    2a04: d63f0100     	blr	x8
    2a08: aa1403e0     	mov	x0, x20
    2a0c: 94000a25     	bl	0x52a0 <_ZdlPv@plt>
    2a10: 9100a2c0     	add	x0, x22, #0x28
    2a14: 910043e1     	add	x1, sp, #0x10
    2a18: f9000e7f     	str	xzr, [x19, #0x18]
    2a1c: 94000a3d     	bl	0x5310 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_@plt>
    2a20: 14000031     	b	0x2ae4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x300>
    2a24: f0ffffe8     	adrp	x8, 0x1000
    2a28: 91080d08     	add	x8, x8, #0x203
    2a2c: f0ffffe1     	adrp	x1, 0x1000
    2a30: f0ffffe2     	adrp	x2, 0x1000
    2a34: f0ffffe5     	adrp	x5, 0x1000
    2a38: 9109e821     	add	x1, x1, #0x27a
    2a3c: 9116ac42     	add	x2, x2, #0x5ab
    2a40: 9106aca5     	add	x5, x5, #0x1ab
    2a44: 9100cd03     	add	x3, x8, #0x33
    2a48: 528000c0     	mov	w0, #0x6                // =6
    2a4c: 52803a04     	mov	w4, #0x1d0              // =464
    2a50: 14000024     	b	0x2ae0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x2fc>
    2a54: f0ffffe8     	adrp	x8, 0x1000
    2a58: 91080d08     	add	x8, x8, #0x203
    2a5c: f0ffffe1     	adrp	x1, 0x1000
    2a60: f0ffffe2     	adrp	x2, 0x1000
    2a64: f0ffffe5     	adrp	x5, 0x1000
    2a68: 9109e821     	add	x1, x1, #0x27a
    2a6c: 91032042     	add	x2, x2, #0xc8
    2a70: 9106aca5     	add	x5, x5, #0x1ab
    2a74: 9100cd03     	add	x3, x8, #0x33
    2a78: 528000c0     	mov	w0, #0x6                // =6
    2a7c: 52803ac4     	mov	w4, #0x1d6              // =470
    2a80: 14000018     	b	0x2ae0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x2fc>
    2a84: f0ffffe8     	adrp	x8, 0x1000
    2a88: 91080d08     	add	x8, x8, #0x203
    2a8c: f0ffffe1     	adrp	x1, 0x1000
    2a90: f0ffffe2     	adrp	x2, 0x1000
    2a94: f0ffffe5     	adrp	x5, 0x1000
    2a98: 9109e821     	add	x1, x1, #0x27a
    2a9c: 91032042     	add	x2, x2, #0xc8
    2aa0: 9106aca5     	add	x5, x5, #0x1ab
    2aa4: 9100cd03     	add	x3, x8, #0x33
    2aa8: 528000c0     	mov	w0, #0x6                // =6
    2aac: 52803b84     	mov	w4, #0x1dc              // =476
    2ab0: 1400000c     	b	0x2ae0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x2fc>
    2ab4: f0ffffe8     	adrp	x8, 0x1000
    2ab8: 91080d08     	add	x8, x8, #0x203
    2abc: f0ffffe1     	adrp	x1, 0x1000
    2ac0: f0ffffe2     	adrp	x2, 0x1000
    2ac4: f0ffffe5     	adrp	x5, 0x1000
    2ac8: 9109e821     	add	x1, x1, #0x27a
    2acc: 91071042     	add	x2, x2, #0x1c4
    2ad0: 9106aca5     	add	x5, x5, #0x1ab
    2ad4: 9100cd03     	add	x3, x8, #0x33
    2ad8: 528000c0     	mov	w0, #0x6                // =6
    2adc: 52803c24     	mov	w4, #0x1e1              // =481
    2ae0: 940009e8     	bl	0x5280 <__android_log_print@plt>
    2ae4: f94016a8     	ldr	x8, [x21, #0x28]
    2ae8: f85f83a9     	ldur	x9, [x29, #-0x8]
    2aec: eb09011f     	cmp	x8, x9
    2af0: 54000201     	b.ne	0x2b30 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x34c>
    2af4: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    2af8: a94357f6     	ldp	x22, x21, [sp, #0x30]
    2afc: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    2b00: 910143ff     	add	sp, sp, #0x50
    2b04: d50323bf     	autiasp
    2b08: d65f03c0     	ret
    2b0c: d2843760     	mov	x0, #0x21bb             // =8635
    2b10: f2bc82e0     	movk	x0, #0xe417, lsl #16
    2b14: f2dc02c0     	movk	x0, #0xe016, lsl #32
    2b18: f2ea2820     	movk	x0, #0x5141, lsl #48
    2b1c: aa0803e1     	mov	x1, x8
    2b20: f90007e8     	str	x8, [sp, #0x8]
    2b24: 94000a07     	bl	0x5340 <__cfi_slowpath@plt>
    2b28: f94007e8     	ldr	x8, [sp, #0x8]
    2b2c: 17ffffb5     	b	0x2a00 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x21c>
    2b30: 940009e8     	bl	0x52d0 <__stack_chk_fail@plt>

0000000000002b34 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_>:
    2b34: d503233f     	paciasp
    2b38: d10143ff     	sub	sp, sp, #0x50
    2b3c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    2b40: f9001bf5     	str	x21, [sp, #0x30]
    2b44: a9044ff4     	stp	x20, x19, [sp, #0x40]
    2b48: 910083fd     	add	x29, sp, #0x20
    2b4c: d53bd053     	mrs	x19, TPIDR_EL0
    2b50: f9401669     	ldr	x9, [x19, #0x28]
    2b54: 910003e8     	mov	x8, sp
    2b58: f81f83a9     	stur	x9, [x29, #-0x8]
    2b5c: a90023e8     	stp	x8, x8, [sp]
    2b60: f9000bff     	str	xzr, [sp, #0x10]
    2b64: f940040b     	ldr	x11, [x0, #0x8]
    2b68: eb00017f     	cmp	x11, x0
    2b6c: 54000a60     	b.eq	0x2cb8 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2b70: 910003e9     	mov	x9, sp
    2b74: 14000004     	b	0x2b84 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x50>
    2b78: eb00015f     	cmp	x10, x0
    2b7c: aa0a03eb     	mov	x11, x10
    2b80: 54000780     	b.eq	0x2c70 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x13c>
    2b84: f940002c     	ldr	x12, [x1]
    2b88: a940b56a     	ldp	x10, x13, [x11, #0x8]
    2b8c: eb0c01bf     	cmp	x13, x12
    2b90: 54ffff41     	b.ne	0x2b78 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2b94: eb00015f     	cmp	x10, x0
    2b98: 54000120     	b.eq	0x2bbc <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x88>
    2b9c: f940094c     	ldr	x12, [x10, #0x10]
    2ba0: eb0d019f     	cmp	x12, x13
    2ba4: 1a9f17ec     	cset	w12, eq
    2ba8: 540000e1     	b.ne	0x2bc4 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x90>
    2bac: f940054a     	ldr	x10, [x10, #0x8]
    2bb0: eb00015f     	cmp	x10, x0
    2bb4: 54ffff41     	b.ne	0x2b9c <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x68>
    2bb8: 14000002     	b	0x2bc0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x8c>
    2bbc: 5280002c     	mov	w12, #0x1               // =1
    2bc0: aa0003ea     	mov	x10, x0
    2bc4: eb0a017f     	cmp	x11, x10
    2bc8: 540004e0     	b.eq	0x2c64 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x130>
    2bcc: f9400149     	ldr	x9, [x10]
    2bd0: eb00011f     	cmp	x8, x0
    2bd4: 54000320     	b.eq	0x2c38 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x104>
    2bd8: eb0b013f     	cmp	x9, x11
    2bdc: 54000180     	b.eq	0x2c0c <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0xd8>
    2be0: aa1f03ee     	mov	x14, xzr
    2be4: aa0b03ef     	mov	x15, x11
    2be8: b10005cd     	adds	x13, x14, #0x1
    2bec: 540007a6     	b.vs	0x2ce0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    2bf0: f94005ef     	ldr	x15, [x15, #0x8]
    2bf4: 910005ce     	add	x14, x14, #0x1
    2bf8: eb0901ff     	cmp	x15, x9
    2bfc: 54ffff61     	b.ne	0x2be8 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0xb4>
    2c00: b10005ad     	adds	x13, x13, #0x1
    2c04: 540000a7     	b.vc	0x2c18 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0xe4>
    2c08: 14000036     	b	0x2ce0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    2c0c: aa1f03ed     	mov	x13, xzr
    2c10: b10005ad     	adds	x13, x13, #0x1
    2c14: 54000666     	b.vs	0x2ce0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    2c18: f940080e     	ldr	x14, [x0, #0x10]
    2c1c: eb0d01ce     	subs	x14, x14, x13
    2c20: 54000643     	b.lo	0x2ce8 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1b4>
    2c24: f900080e     	str	x14, [x0, #0x10]
    2c28: f9400bee     	ldr	x14, [sp, #0x10]
    2c2c: ab0d01cd     	adds	x13, x14, x13
    2c30: 54000582     	b.hs	0x2ce0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1ac>
    2c34: f9000bed     	str	x13, [sp, #0x10]
    2c38: f940052d     	ldr	x13, [x9, #0x8]
    2c3c: f940016e     	ldr	x14, [x11]
    2c40: f90005cd     	str	x13, [x14, #0x8]
    2c44: f940016d     	ldr	x13, [x11]
    2c48: f940052e     	ldr	x14, [x9, #0x8]
    2c4c: f90001cd     	str	x13, [x14]
    2c50: f94003ed     	ldr	x13, [sp]
    2c54: f90005ab     	str	x11, [x13, #0x8]
    2c58: f900016d     	str	x13, [x11]
    2c5c: f90003e9     	str	x9, [sp]
    2c60: f9000528     	str	x8, [x9, #0x8]
    2c64: 3707f8ac     	tbnz	w12, #0x0, 0x2b78 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2c68: f940054a     	ldr	x10, [x10, #0x8]
    2c6c: 17ffffc3     	b	0x2b78 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x44>
    2c70: f9400be8     	ldr	x8, [sp, #0x10]
    2c74: b4000228     	cbz	x8, 0x2cb8 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2c78: f94007e0     	ldr	x0, [sp, #0x8]
    2c7c: f9400528     	ldr	x8, [x9, #0x8]
    2c80: 910003f4     	mov	x20, sp
    2c84: f940000a     	ldr	x10, [x0]
    2c88: eb14001f     	cmp	x0, x20
    2c8c: f9000548     	str	x8, [x10, #0x8]
    2c90: f9400008     	ldr	x8, [x0]
    2c94: f9400529     	ldr	x9, [x9, #0x8]
    2c98: f9000128     	str	x8, [x9]
    2c9c: f9000bff     	str	xzr, [sp, #0x10]
    2ca0: 540000c0     	b.eq	0x2cb8 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x184>
    2ca4: f9400415     	ldr	x21, [x0, #0x8]
    2ca8: 9400097e     	bl	0x52a0 <_ZdlPv@plt>
    2cac: eb1402bf     	cmp	x21, x20
    2cb0: aa1503e0     	mov	x0, x21
    2cb4: 54ffff81     	b.ne	0x2ca4 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x170>
    2cb8: f9401668     	ldr	x8, [x19, #0x28]
    2cbc: f85f83a9     	ldur	x9, [x29, #-0x8]
    2cc0: eb09011f     	cmp	x8, x9
    2cc4: 54000161     	b.ne	0x2cf0 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_+0x1bc>
    2cc8: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    2ccc: f9401bf5     	ldr	x21, [sp, #0x30]
    2cd0: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    2cd4: 910143ff     	add	sp, sp, #0x50
    2cd8: d50323bf     	autiasp
    2cdc: d65f03c0     	ret
    2ce0: 2a1f03e0     	mov	w0, wzr
    2ce4: 9400099b     	bl	0x5350 <abort@plt>
    2ce8: 528002a0     	mov	w0, #0x15               // =21
    2cec: 94000999     	bl	0x5350 <abort@plt>
    2cf0: 94000978     	bl	0x52d0 <__stack_chk_fail@plt>

0000000000002cf4 <_ZNSt3__110__list_impIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE5clearEv>:
    2cf4: d503233f     	paciasp
    2cf8: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2cfc: a9014ff4     	stp	x20, x19, [sp, #0x10]
    2d00: 910003fd     	mov	x29, sp
    2d04: f9400808     	ldr	x8, [x0, #0x10]
    2d08: b4000228     	cbz	x8, 0x2d4c <_ZNSt3__110__list_impIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE5clearEv+0x58>
    2d0c: aa0003f3     	mov	x19, x0
    2d10: a9400008     	ldp	x8, x0, [x0]
    2d14: f9400509     	ldr	x9, [x8, #0x8]
    2d18: f940000a     	ldr	x10, [x0]
    2d1c: eb13001f     	cmp	x0, x19
    2d20: f9000549     	str	x9, [x10, #0x8]
    2d24: f9400009     	ldr	x9, [x0]
    2d28: f9400508     	ldr	x8, [x8, #0x8]
    2d2c: f9000109     	str	x9, [x8]
    2d30: f9000a7f     	str	xzr, [x19, #0x10]
    2d34: 540000c0     	b.eq	0x2d4c <_ZNSt3__110__list_impIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE5clearEv+0x58>
    2d38: f9400414     	ldr	x20, [x0, #0x8]
    2d3c: 94000959     	bl	0x52a0 <_ZdlPv@plt>
    2d40: eb13029f     	cmp	x20, x19
    2d44: aa1403e0     	mov	x0, x20
    2d48: 54ffff81     	b.ne	0x2d38 <_ZNSt3__110__list_impIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE5clearEv+0x44>
    2d4c: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    2d50: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2d54: d50323bf     	autiasp
    2d58: d65f03c0     	ret

0000000000002d5c <_ZNSt3__110__list_impIP12TEEC_SessionNS_9allocatorIS2_EEE5clearEv>:
    2d5c: d503233f     	paciasp
    2d60: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    2d64: a9014ff4     	stp	x20, x19, [sp, #0x10]
    2d68: 910003fd     	mov	x29, sp
    2d6c: f9400808     	ldr	x8, [x0, #0x10]
    2d70: b4000228     	cbz	x8, 0x2db4 <_ZNSt3__110__list_impIP12TEEC_SessionNS_9allocatorIS2_EEE5clearEv+0x58>
    2d74: aa0003f3     	mov	x19, x0
    2d78: a9400008     	ldp	x8, x0, [x0]
    2d7c: f9400509     	ldr	x9, [x8, #0x8]
    2d80: f940000a     	ldr	x10, [x0]
    2d84: eb13001f     	cmp	x0, x19
    2d88: f9000549     	str	x9, [x10, #0x8]
    2d8c: f9400009     	ldr	x9, [x0]
    2d90: f9400508     	ldr	x8, [x8, #0x8]
    2d94: f9000109     	str	x9, [x8]
    2d98: f9000a7f     	str	xzr, [x19, #0x10]
    2d9c: 540000c0     	b.eq	0x2db4 <_ZNSt3__110__list_impIP12TEEC_SessionNS_9allocatorIS2_EEE5clearEv+0x58>
    2da0: f9400414     	ldr	x20, [x0, #0x8]
    2da4: 9400093f     	bl	0x52a0 <_ZdlPv@plt>
    2da8: eb13029f     	cmp	x20, x19
    2dac: aa1403e0     	mov	x0, x20
    2db0: 54ffff81     	b.ne	0x2da0 <_ZNSt3__110__list_impIP12TEEC_SessionNS_9allocatorIS2_EEE5clearEv+0x44>
    2db4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    2db8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    2dbc: d50323bf     	autiasp
    2dc0: d65f03c0     	ret

0000000000002dc4 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_>:
    2dc4: d503233f     	paciasp
    2dc8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2dcc: 910003fd     	mov	x29, sp
    2dd0: eb04007f     	cmp	x3, x4
    2dd4: 54000500     	b.eq	0x2e74 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xb0>
    2dd8: f9400088     	ldr	x8, [x4]
    2ddc: eb02001f     	cmp	x0, x2
    2de0: 54000320     	b.eq	0x2e44 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x80>
    2de4: eb03011f     	cmp	x8, x3
    2de8: 54000180     	b.eq	0x2e18 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x54>
    2dec: aa1f03ea     	mov	x10, xzr
    2df0: aa0303eb     	mov	x11, x3
    2df4: b1000549     	adds	x9, x10, #0x1
    2df8: 54000446     	b.vs	0x2e80 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2dfc: f940056b     	ldr	x11, [x11, #0x8]
    2e00: 9100054a     	add	x10, x10, #0x1
    2e04: eb08017f     	cmp	x11, x8
    2e08: 54ffff61     	b.ne	0x2df4 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x30>
    2e0c: b1000529     	adds	x9, x9, #0x1
    2e10: 540000a7     	b.vc	0x2e24 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x60>
    2e14: 1400001b     	b	0x2e80 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2e18: aa1f03e9     	mov	x9, xzr
    2e1c: b1000529     	adds	x9, x9, #0x1
    2e20: 54000306     	b.vs	0x2e80 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2e24: f940084a     	ldr	x10, [x2, #0x10]
    2e28: eb09014a     	subs	x10, x10, x9
    2e2c: 540002e3     	b.lo	0x2e88 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xc4>
    2e30: f900084a     	str	x10, [x2, #0x10]
    2e34: f940080a     	ldr	x10, [x0, #0x10]
    2e38: ab090149     	adds	x9, x10, x9
    2e3c: 54000222     	b.hs	0x2e80 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2e40: f9000809     	str	x9, [x0, #0x10]
    2e44: f9400509     	ldr	x9, [x8, #0x8]
    2e48: f940006a     	ldr	x10, [x3]
    2e4c: f9000549     	str	x9, [x10, #0x8]
    2e50: f9400069     	ldr	x9, [x3]
    2e54: f940050a     	ldr	x10, [x8, #0x8]
    2e58: f9000149     	str	x9, [x10]
    2e5c: f9400029     	ldr	x9, [x1]
    2e60: f9000523     	str	x3, [x9, #0x8]
    2e64: f9400029     	ldr	x9, [x1]
    2e68: f9000069     	str	x9, [x3]
    2e6c: f9000028     	str	x8, [x1]
    2e70: f9000501     	str	x1, [x8, #0x8]
    2e74: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2e78: d50323bf     	autiasp
    2e7c: d65f03c0     	ret
    2e80: 2a1f03e0     	mov	w0, wzr
    2e84: 94000933     	bl	0x5350 <abort@plt>
    2e88: 528002a0     	mov	w0, #0x15               // =21
    2e8c: 94000931     	bl	0x5350 <abort@plt>

0000000000002e90 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_>:
    2e90: d503233f     	paciasp
    2e94: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2e98: 910003fd     	mov	x29, sp
    2e9c: eb04007f     	cmp	x3, x4
    2ea0: 54000500     	b.eq	0x2f40 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xb0>
    2ea4: f9400088     	ldr	x8, [x4]
    2ea8: eb02001f     	cmp	x0, x2
    2eac: 54000320     	b.eq	0x2f10 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x80>
    2eb0: eb03011f     	cmp	x8, x3
    2eb4: 54000180     	b.eq	0x2ee4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x54>
    2eb8: aa1f03ea     	mov	x10, xzr
    2ebc: aa0303eb     	mov	x11, x3
    2ec0: b1000549     	adds	x9, x10, #0x1
    2ec4: 54000446     	b.vs	0x2f4c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2ec8: f940056b     	ldr	x11, [x11, #0x8]
    2ecc: 9100054a     	add	x10, x10, #0x1
    2ed0: eb08017f     	cmp	x11, x8
    2ed4: 54ffff61     	b.ne	0x2ec0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x30>
    2ed8: b1000529     	adds	x9, x9, #0x1
    2edc: 540000a7     	b.vc	0x2ef0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x60>
    2ee0: 1400001b     	b	0x2f4c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2ee4: aa1f03e9     	mov	x9, xzr
    2ee8: b1000529     	adds	x9, x9, #0x1
    2eec: 54000306     	b.vs	0x2f4c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2ef0: f940084a     	ldr	x10, [x2, #0x10]
    2ef4: eb09014a     	subs	x10, x10, x9
    2ef8: 540002e3     	b.lo	0x2f54 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xc4>
    2efc: f900084a     	str	x10, [x2, #0x10]
    2f00: f940080a     	ldr	x10, [x0, #0x10]
    2f04: ab090149     	adds	x9, x10, x9
    2f08: 54000222     	b.hs	0x2f4c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbc>
    2f0c: f9000809     	str	x9, [x0, #0x10]
    2f10: f9400509     	ldr	x9, [x8, #0x8]
    2f14: f940006a     	ldr	x10, [x3]
    2f18: f9000549     	str	x9, [x10, #0x8]
    2f1c: f9400069     	ldr	x9, [x3]
    2f20: f940050a     	ldr	x10, [x8, #0x8]
    2f24: f9000149     	str	x9, [x10]
    2f28: f9400029     	ldr	x9, [x1]
    2f2c: f9000523     	str	x3, [x9, #0x8]
    2f30: f9400029     	ldr	x9, [x1]
    2f34: f9000069     	str	x9, [x3]
    2f38: f9000028     	str	x8, [x1]
    2f3c: f9000501     	str	x1, [x8, #0x8]
    2f40: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2f44: d50323bf     	autiasp
    2f48: d65f03c0     	ret
    2f4c: 2a1f03e0     	mov	w0, wzr
    2f50: 94000900     	bl	0x5350 <abort@plt>
    2f54: 528002a0     	mov	w0, #0x15               // =21
    2f58: 940008fe     	bl	0x5350 <abort@plt>
    2f5c: d503233f     	paciasp
    2f60: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    2f64: 910003fd     	mov	x29, sp
    2f68: b40000e0     	cbz	x0, 0x2f84 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xf4>
    2f6c: 39400008     	ldrb	w8, [x0]
    2f70: 7100151f     	cmp	w8, #0x5
    2f74: 54000083     	b.lo	0x2f84 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xf4>
    2f78: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    2f7c: d50323bf     	autiasp
    2f80: d65f03c0     	ret
    2f84: 52800040     	mov	w0, #0x2                // =2
    2f88: 940008f2     	bl	0x5350 <abort@plt>
    2f8c: d503233f     	paciasp
    2f90: d102c3ff     	sub	sp, sp, #0xb0
    2f94: a9057bfd     	stp	x29, x30, [sp, #0x50]
    2f98: f90033fb     	str	x27, [sp, #0x60]
    2f9c: a90767fa     	stp	x26, x25, [sp, #0x70]
    2fa0: a9085ff8     	stp	x24, x23, [sp, #0x80]
    2fa4: a90957f6     	stp	x22, x21, [sp, #0x90]
    2fa8: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
    2fac: 910143fd     	add	x29, sp, #0x50
    2fb0: d53bd058     	mrs	x24, TPIDR_EL0
    2fb4: f9401708     	ldr	x8, [x24, #0x28]
    2fb8: 6f00e400     	movi	v0.2d, #0000000000000000
    2fbc: f81f83a8     	stur	x8, [x29, #-0x8]
    2fc0: ad0103e0     	stp	q0, q0, [sp, #0x20]
    2fc4: ad0003e0     	stp	q0, q0, [sp]
    2fc8: b4000381     	cbz	x1, 0x3038 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1a8>
    2fcc: aa0103f3     	mov	x19, x1
    2fd0: 90000021     	adrp	x1, 0x6000
    2fd4: f9412c21     	ldr	x1, [x1, #0x258]
    2fd8: aa0003f6     	mov	x22, x0
    2fdc: 52800800     	mov	w0, #0x40               // =64
    2fe0: 940008e0     	bl	0x5360 <_ZnwmRKSt9nothrow_t@plt>
    2fe4: b4000480     	cbz	x0, 0x3074 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1e4>
    2fe8: f0fffffb     	adrp	x27, 0x1000
    2fec: 91080f7b     	add	x27, x27, #0x203
    2ff0: f0ffffe1     	adrp	x1, 0x1000
    2ff4: aa0003f4     	mov	x20, x0
    2ff8: 91004019     	add	x25, x0, #0x10
    2ffc: 9100a01a     	add	x26, x0, #0x28
    3000: 9100cf63     	add	x3, x27, #0x33
    3004: 9109e821     	add	x1, x1, #0x27a
    3008: a9007c1f     	stp	xzr, xzr, [x0]
    300c: a9016419     	stp	x25, x25, [x0, #0x10]
    3010: a902681f     	stp	xzr, x26, [x0, #0x20]
    3014: a9037c1a     	stp	x26, xzr, [x0, #0x30]
    3018: b4000336     	cbz	x22, 0x307c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1ec>
    301c: d0ffffe2     	adrp	x2, 0x1000
    3020: d0ffffe5     	adrp	x5, 0x1000
    3024: 91039442     	add	x2, x2, #0xe5
    3028: 910c20a5     	add	x5, x5, #0x308
    302c: 52800060     	mov	w0, #0x3                // =3
    3030: 52800fa4     	mov	w4, #0x7d               // =125
    3034: 1400001a     	b	0x309c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x20c>
    3038: d0ffffe8     	adrp	x8, 0x1000
    303c: 91080d08     	add	x8, x8, #0x203
    3040: d0ffffe1     	adrp	x1, 0x1000
    3044: b0ffffe2     	adrp	x2, 0x0
    3048: d0ffffe5     	adrp	x5, 0x1000
    304c: 9109e821     	add	x1, x1, #0x27a
    3050: 913f9442     	add	x2, x2, #0xfe5
    3054: 910c20a5     	add	x5, x5, #0x308
    3058: 9100cd03     	add	x3, x8, #0x33
    305c: 528000c0     	mov	w0, #0x6                // =6
    3060: 52800de4     	mov	w4, #0x6f               // =111
    3064: aa1f03e6     	mov	x6, xzr
    3068: 94000886     	bl	0x5280 <__android_log_print@plt>
    306c: 129fff36     	mov	w22, #-0xfffa           // =-65530
    3070: 1400009b     	b	0x32dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x44c>
    3074: 129ffe76     	mov	w22, #-0xfff4           // =-65524
    3078: 14000099     	b	0x32dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x44c>
    307c: d0ffffe2     	adrp	x2, 0x1000
    3080: d0ffffe5     	adrp	x5, 0x1000
    3084: d0fffff6     	adrp	x22, 0x1000
    3088: 9112e842     	add	x2, x2, #0x4ba
    308c: 910c20a5     	add	x5, x5, #0x308
    3090: 9110b2d6     	add	x22, x22, #0x42c
    3094: 52800060     	mov	w0, #0x3                // =3
    3098: 52800f44     	mov	w4, #0x7a               // =122
    309c: aa1603e6     	mov	x6, x22
    30a0: 94000878     	bl	0x5280 <__android_log_print@plt>
    30a4: d0ffffe5     	adrp	x5, 0x1000
    30a8: 9110d0a5     	add	x5, x5, #0x434
    30ac: 910003e0     	mov	x0, sp
    30b0: aa1603e4     	mov	x4, x22
    30b4: 940000a2     	bl	0x333c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x4ac>
    30b8: 7101001f     	cmp	w0, #0x40
    30bc: 540001c3     	b.lo	0x30f4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x264>
    30c0: d0ffffe1     	adrp	x1, 0x1000
    30c4: d0ffffe2     	adrp	x2, 0x1000
    30c8: d0ffffe5     	adrp	x5, 0x1000
    30cc: 9100cf63     	add	x3, x27, #0x33
    30d0: 9109e821     	add	x1, x1, #0x27a
    30d4: 910f4842     	add	x2, x2, #0x3d2
    30d8: 910c20a5     	add	x5, x5, #0x308
    30dc: 528000c0     	mov	w0, #0x6                // =6
    30e0: 52801084     	mov	w4, #0x84               // =132
    30e4: aa1603e6     	mov	x6, x22
    30e8: 94000866     	bl	0x5280 <__android_log_print@plt>
    30ec: aa1f03f5     	mov	x21, xzr
    30f0: 14000052     	b	0x3238 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3a8>
    30f4: 9100cf77     	add	x23, x27, #0x33
    30f8: d0ffffe1     	adrp	x1, 0x1000
    30fc: d0ffffe2     	adrp	x2, 0x1000
    3100: d0ffffe5     	adrp	x5, 0x1000
    3104: 9109e821     	add	x1, x1, #0x27a
    3108: 910c7c42     	add	x2, x2, #0x31f
    310c: 910c20a5     	add	x5, x5, #0x308
    3110: 910003e6     	mov	x6, sp
    3114: 52800060     	mov	w0, #0x3                // =3
    3118: 52801144     	mov	w4, #0x8a               // =138
    311c: aa1703e3     	mov	x3, x23
    3120: 94000858     	bl	0x5280 <__android_log_print@plt>
    3124: 910003e0     	mov	x0, sp
    3128: 52800041     	mov	w1, #0x2                // =2
    312c: 94000891     	bl	0x5370 <dlopen@plt>
    3130: aa0003f5     	mov	x21, x0
    3134: b40004e0     	cbz	x0, 0x31d0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x340>
    3138: d0ffffe1     	adrp	x1, 0x1000
    313c: 91041821     	add	x1, x1, #0x106
    3140: aa1503e0     	mov	x0, x21
    3144: 9400088f     	bl	0x5380 <dlsym@plt>
    3148: f9000280     	str	x0, [x20]
    314c: b40005e0     	cbz	x0, 0x3208 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x378>
    3150: f9000274     	str	x20, [x19]
    3154: f9400017     	ldr	x23, [x0]
    3158: d0000008     	adrp	x8, 0x5000 <__cfi_check>
    315c: 91084108     	add	x8, x8, #0x210
    3160: eb0802ff     	cmp	x23, x8
    3164: 54000d81     	b.ne	0x3314 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x484>
    3168: aa1603e0     	mov	x0, x22
    316c: aa1303e1     	mov	x1, x19
    3170: d63f02e0     	blr	x23
    3174: 2a0003f6     	mov	w22, w0
    3178: 35000620     	cbnz	w0, 0x323c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3ac>
    317c: 90000020     	adrp	x0, 0x7000
    3180: 910d0000     	add	x0, x0, #0x340
    3184: 94000867     	bl	0x5320 <_ZNSt3__15mutex4lockEv@plt>
    3188: 52800300     	mov	w0, #0x18               // =24
    318c: 94000881     	bl	0x5390 <_Znwm@plt>
    3190: 90000028     	adrp	x8, 0x7000
    3194: 910ca108     	add	x8, x8, #0x328
    3198: f9400509     	ldr	x9, [x8, #0x8]
    319c: f9000008     	str	x8, [x0]
    31a0: a900cc09     	stp	x9, x19, [x0, #0x8]
    31a4: f9000120     	str	x0, [x9]
    31a8: f9400909     	ldr	x9, [x8, #0x10]
    31ac: f9000500     	str	x0, [x8, #0x8]
    31b0: b1000529     	adds	x9, x9, #0x1
    31b4: 54000be2     	b.hs	0x3330 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x4a0>
    31b8: 90000020     	adrp	x0, 0x7000
    31bc: 910d0000     	add	x0, x0, #0x340
    31c0: f9000909     	str	x9, [x8, #0x10]
    31c4: 9400085b     	bl	0x5330 <_ZNSt3__15mutex6unlockEv@plt>
    31c8: 2a1f03f6     	mov	w22, wzr
    31cc: 14000044     	b	0x32dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x44c>
    31d0: 94000874     	bl	0x53a0 <dlerror@plt>
    31d4: d0ffffe1     	adrp	x1, 0x1000
    31d8: d0ffffe2     	adrp	x2, 0x1000
    31dc: d0ffffe5     	adrp	x5, 0x1000
    31e0: aa0003e7     	mov	x7, x0
    31e4: 9109e821     	add	x1, x1, #0x27a
    31e8: 91055c42     	add	x2, x2, #0x157
    31ec: 910c20a5     	add	x5, x5, #0x308
    31f0: 910003e6     	mov	x6, sp
    31f4: 528000c0     	mov	w0, #0x6                // =6
    31f8: 528011a4     	mov	w4, #0x8d               // =141
    31fc: aa1703e3     	mov	x3, x23
    3200: 94000820     	bl	0x5280 <__android_log_print@plt>
    3204: 1400000d     	b	0x3238 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3a8>
    3208: 94000866     	bl	0x53a0 <dlerror@plt>
    320c: d0ffffe1     	adrp	x1, 0x1000
    3210: d0ffffe2     	adrp	x2, 0x1000
    3214: d0ffffe5     	adrp	x5, 0x1000
    3218: aa0003e6     	mov	x6, x0
    321c: 9100cf63     	add	x3, x27, #0x33
    3220: 9109e821     	add	x1, x1, #0x27a
    3224: 9105fc42     	add	x2, x2, #0x17f
    3228: 910c20a5     	add	x5, x5, #0x308
    322c: 528000c0     	mov	w0, #0x6                // =6
    3230: 528012a4     	mov	w4, #0x95               // =149
    3234: 94000813     	bl	0x5280 <__android_log_print@plt>
    3238: 129fff36     	mov	w22, #-0xfffa           // =-65530
    323c: f9401e88     	ldr	x8, [x20, #0x38]
    3240: b4000208     	cbz	x8, 0x3280 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3f0>
    3244: a9428288     	ldp	x8, x0, [x20, #0x28]
    3248: f9400509     	ldr	x9, [x8, #0x8]
    324c: f940000a     	ldr	x10, [x0]
    3250: eb1a001f     	cmp	x0, x26
    3254: f9000549     	str	x9, [x10, #0x8]
    3258: f9400009     	ldr	x9, [x0]
    325c: f9400508     	ldr	x8, [x8, #0x8]
    3260: f9000109     	str	x9, [x8]
    3264: f9001e9f     	str	xzr, [x20, #0x38]
    3268: 540000c0     	b.eq	0x3280 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3f0>
    326c: f9400417     	ldr	x23, [x0, #0x8]
    3270: 9400080c     	bl	0x52a0 <_ZdlPv@plt>
    3274: eb1a02ff     	cmp	x23, x26
    3278: aa1703e0     	mov	x0, x23
    327c: 54ffff81     	b.ne	0x326c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x3dc>
    3280: f9401288     	ldr	x8, [x20, #0x20]
    3284: b4000208     	cbz	x8, 0x32c4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x434>
    3288: a9410288     	ldp	x8, x0, [x20, #0x10]
    328c: f9400509     	ldr	x9, [x8, #0x8]
    3290: f940000a     	ldr	x10, [x0]
    3294: eb19001f     	cmp	x0, x25
    3298: f9000549     	str	x9, [x10, #0x8]
    329c: f9400009     	ldr	x9, [x0]
    32a0: f9400508     	ldr	x8, [x8, #0x8]
    32a4: f9000109     	str	x9, [x8]
    32a8: f900129f     	str	xzr, [x20, #0x20]
    32ac: 540000c0     	b.eq	0x32c4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x434>
    32b0: f9400417     	ldr	x23, [x0, #0x8]
    32b4: 940007fb     	bl	0x52a0 <_ZdlPv@plt>
    32b8: eb1902ff     	cmp	x23, x25
    32bc: aa1703e0     	mov	x0, x23
    32c0: 54ffff81     	b.ne	0x32b0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x420>
    32c4: aa1403e0     	mov	x0, x20
    32c8: 940007f6     	bl	0x52a0 <_ZdlPv@plt>
    32cc: b4000075     	cbz	x21, 0x32d8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x448>
    32d0: aa1503e0     	mov	x0, x21
    32d4: 94000837     	bl	0x53b0 <dlclose@plt>
    32d8: f900027f     	str	xzr, [x19]
    32dc: f9401708     	ldr	x8, [x24, #0x28]
    32e0: f85f83a9     	ldur	x9, [x29, #-0x8]
    32e4: eb09011f     	cmp	x8, x9
    32e8: 54000281     	b.ne	0x3338 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x4a8>
    32ec: 2a1603e0     	mov	w0, w22
    32f0: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
    32f4: a94957f6     	ldp	x22, x21, [sp, #0x90]
    32f8: a9485ff8     	ldp	x24, x23, [sp, #0x80]
    32fc: a94767fa     	ldp	x26, x25, [sp, #0x70]
    3300: f94033fb     	ldr	x27, [sp, #0x60]
    3304: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    3308: 9102c3ff     	add	sp, sp, #0xb0
    330c: d50323bf     	autiasp
    3310: d65f03c0     	ret
    3314: d2856ac0     	mov	x0, #0x2b56             // =11094
    3318: f2bc1be0     	movk	x0, #0xe0df, lsl #16
    331c: f2cff120     	movk	x0, #0x7f89, lsl #32
    3320: f2ef6520     	movk	x0, #0x7b29, lsl #48
    3324: aa1703e1     	mov	x1, x23
    3328: 94000806     	bl	0x5340 <__cfi_slowpath@plt>
    332c: 17ffff8f     	b	0x3168 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x2d8>
    3330: 2a1f03e0     	mov	w0, wzr
    3334: 94000807     	bl	0x5350 <abort@plt>
    3338: 940007e6     	bl	0x52d0 <__stack_chk_fail@plt>
    333c: d503233f     	paciasp
    3340: d10443ff     	sub	sp, sp, #0x110
    3344: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    3348: a9104ffc     	stp	x28, x19, [sp, #0x100]
    334c: 9103c3fd     	add	x29, sp, #0xf0
    3350: a93917a4     	stp	x4, x5, [x29, #-0x70]
    3354: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    3358: ad0007e0     	stp	q0, q1, [sp]
    335c: ad010fe2     	stp	q2, q3, [sp, #0x20]
    3360: ad0217e4     	stp	q4, q5, [sp, #0x40]
    3364: ad031fe6     	stp	q6, q7, [sp, #0x60]
    3368: d53bd053     	mrs	x19, TPIDR_EL0
    336c: f9401668     	ldr	x8, [x19, #0x28]
    3370: d101c3aa     	sub	x10, x29, #0x70
    3374: 910003eb     	mov	x11, sp
    3378: 6f00e400     	movi	v0.2d, #0000000000000000
    337c: f81f83a8     	stur	x8, [x29, #-0x8]
    3380: 928003e8     	mov	x8, #-0x20              // =-32
    3384: 910083a9     	add	x9, x29, #0x20
    3388: f2dff008     	movk	x8, #0xff80, lsl #32
    338c: 9100814a     	add	x10, x10, #0x20
    3390: 9102016b     	add	x11, x11, #0x80
    3394: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    3398: a93d2ba9     	stp	x9, x10, [x29, #-0x30]
    339c: a93e23ab     	stp	x11, x8, [x29, #-0x20]
    33a0: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    33a4: d0ffffe2     	adrp	x2, 0x1000
    33a8: 9113b442     	add	x2, x2, #0x4ed
    33ac: d10143a3     	sub	x3, x29, #0x50
    33b0: 52800801     	mov	w1, #0x40               // =64
    33b4: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    33b8: 94000802     	bl	0x53c0 <vsnprintf@plt>
    33bc: f9401668     	ldr	x8, [x19, #0x28]
    33c0: f85f83a9     	ldur	x9, [x29, #-0x8]
    33c4: eb09011f     	cmp	x8, x9
    33c8: 540000c1     	b.ne	0x33e0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x550>
    33cc: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    33d0: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    33d4: 910443ff     	add	sp, sp, #0x110
    33d8: d50323bf     	autiasp
    33dc: d65f03c0     	ret
    33e0: 940007bc     	bl	0x52d0 <__stack_chk_fail@plt>
    33e4: d503233f     	paciasp
    33e8: d10103ff     	sub	sp, sp, #0x40
    33ec: a9017bfd     	stp	x29, x30, [sp, #0x10]
    33f0: a90257f6     	stp	x22, x21, [sp, #0x20]
    33f4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    33f8: 910043fd     	add	x29, sp, #0x10
    33fc: b40003a0     	cbz	x0, 0x3470 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x5e0>
    3400: aa0103f3     	mov	x19, x1
    3404: b4000361     	cbz	x1, 0x3470 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x5e0>
    3408: f9400268     	ldr	x8, [x19]
    340c: b40004a8     	cbz	x8, 0x34a0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x610>
    3410: b9401266     	ldr	w6, [x19, #0x10]
    3414: 710010df     	cmp	w6, #0x4
    3418: 540005c2     	b.hs	0x34d0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x640>
    341c: 34000746     	cbz	w6, 0x3504 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x674>
    3420: f9400666     	ldr	x6, [x19, #0x8]
    3424: 52800028     	mov	w8, #0x1                // =1
    3428: 72a02008     	movk	w8, #0x100, lsl #16
    342c: eb0800df     	cmp	x6, x8
    3430: 54000823     	b.lo	0x3534 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x6a4>
    3434: d0ffffe8     	adrp	x8, 0x1000
    3438: 91080d08     	add	x8, x8, #0x203
    343c: d0ffffe1     	adrp	x1, 0x1000
    3440: d0ffffe2     	adrp	x2, 0x1000
    3444: d0ffffe5     	adrp	x5, 0x1000
    3448: 9109e821     	add	x1, x1, #0x27a
    344c: 91002c42     	add	x2, x2, #0xb
    3450: 9117b0a5     	add	x5, x5, #0x5ec
    3454: 9100cd03     	add	x3, x8, #0x33
    3458: 528000c0     	mov	w0, #0x6                // =6
    345c: 52802344     	mov	w4, #0x11a              // =282
    3460: 52a02007     	mov	w7, #0x1000000          // =16777216
    3464: 94000787     	bl	0x5280 <__android_log_print@plt>
    3468: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    346c: 1400005e     	b	0x35e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x754>
    3470: d0ffffe8     	adrp	x8, 0x1000
    3474: 91080d08     	add	x8, x8, #0x203
    3478: d0ffffe1     	adrp	x1, 0x1000
    347c: d0ffffe2     	adrp	x2, 0x1000
    3480: d0ffffe5     	adrp	x5, 0x1000
    3484: 9109e821     	add	x1, x1, #0x27a
    3488: 9111a042     	add	x2, x2, #0x468
    348c: 9117b0a5     	add	x5, x5, #0x5ec
    3490: 9100cd03     	add	x3, x8, #0x33
    3494: 528000c0     	mov	w0, #0x6                // =6
    3498: 52802084     	mov	w4, #0x104              // =260
    349c: 14000050     	b	0x35dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x74c>
    34a0: d0ffffe8     	adrp	x8, 0x1000
    34a4: 91080d08     	add	x8, x8, #0x203
    34a8: d0ffffe1     	adrp	x1, 0x1000
    34ac: d0ffffe2     	adrp	x2, 0x1000
    34b0: d0ffffe5     	adrp	x5, 0x1000
    34b4: 9109e821     	add	x1, x1, #0x27a
    34b8: 9113e042     	add	x2, x2, #0x4f8
    34bc: 9117b0a5     	add	x5, x5, #0x5ec
    34c0: 9100cd03     	add	x3, x8, #0x33
    34c4: 528000c0     	mov	w0, #0x6                // =6
    34c8: 52802124     	mov	w4, #0x109              // =265
    34cc: 14000044     	b	0x35dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x74c>
    34d0: d0ffffe8     	adrp	x8, 0x1000
    34d4: 91080d08     	add	x8, x8, #0x203
    34d8: d0ffffe1     	adrp	x1, 0x1000
    34dc: b0ffffe2     	adrp	x2, 0x0
    34e0: d0ffffe5     	adrp	x5, 0x1000
    34e4: 9109e821     	add	x1, x1, #0x27a
    34e8: 913e4042     	add	x2, x2, #0xf90
    34ec: 9117b0a5     	add	x5, x5, #0x5ec
    34f0: 9100cd03     	add	x3, x8, #0x33
    34f4: 528000c0     	mov	w0, #0x6                // =6
    34f8: 528021e4     	mov	w4, #0x10f              // =271
    34fc: 94000761     	bl	0x5280 <__android_log_print@plt>
    3500: 14000038     	b	0x35e0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x750>
    3504: d0ffffe8     	adrp	x8, 0x1000
    3508: 91080d08     	add	x8, x8, #0x203
    350c: d0ffffe1     	adrp	x1, 0x1000
    3510: b0ffffe2     	adrp	x2, 0x0
    3514: d0ffffe5     	adrp	x5, 0x1000
    3518: 9109e821     	add	x1, x1, #0x27a
    351c: 913ed042     	add	x2, x2, #0xfb4
    3520: 9117b0a5     	add	x5, x5, #0x5ec
    3524: 9100cd03     	add	x3, x8, #0x33
    3528: 528000c0     	mov	w0, #0x6                // =6
    352c: 52802284     	mov	w4, #0x114              // =276
    3530: 1400002b     	b	0x35dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x74c>
    3534: f9400016     	ldr	x22, [x0]
    3538: aa0003f4     	mov	x20, x0
    353c: b40003b6     	cbz	x22, 0x35b0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x720>
    3540: f94002c8     	ldr	x8, [x22]
    3544: f9400908     	ldr	x8, [x8, #0x10]
    3548: b40005c8     	cbz	x8, 0x3600 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x770>
    354c: f0000001     	adrp	x1, 0x6000
    3550: f9412c21     	ldr	x1, [x1, #0x258]
    3554: 52800200     	mov	w0, #0x10               // =16
    3558: 94000782     	bl	0x5360 <_ZnwmRKSt9nothrow_t@plt>
    355c: b40006e0     	cbz	x0, 0x3638 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x7a8>
    3560: a9007c16     	stp	x22, xzr, [x0]
    3564: f9000e60     	str	x0, [x19, #0x18]
    3568: f94002c8     	ldr	x8, [x22]
    356c: d0000009     	adrp	x9, 0x5000 <__cfi_check>
    3570: 91086129     	add	x9, x9, #0x218
    3574: aa0003f5     	mov	x21, x0
    3578: f9400908     	ldr	x8, [x8, #0x10]
    357c: cb090109     	sub	x9, x8, x9
    3580: 93c90d29     	ror	x9, x9, #0x3
    3584: f100093f     	cmp	x9, #0x2
    3588: 54000922     	b.hs	0x36ac <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x81c>
    358c: aa1403e0     	mov	x0, x20
    3590: aa1303e1     	mov	x1, x19
    3594: d63f0100     	blr	x8
    3598: 340006c0     	cbz	w0, 0x3670 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x7e0>
    359c: 2a0003f4     	mov	w20, w0
    35a0: aa1503e0     	mov	x0, x21
    35a4: 9400073f     	bl	0x52a0 <_ZdlPv@plt>
    35a8: f9000e7f     	str	xzr, [x19, #0x18]
    35ac: 1400000e     	b	0x35e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x754>
    35b0: d0ffffe8     	adrp	x8, 0x1000
    35b4: 91080d08     	add	x8, x8, #0x203
    35b8: d0ffffe1     	adrp	x1, 0x1000
    35bc: d0ffffe2     	adrp	x2, 0x1000
    35c0: d0ffffe5     	adrp	x5, 0x1000
    35c4: 9109e821     	add	x1, x1, #0x27a
    35c8: 91010842     	add	x2, x2, #0x42
    35cc: 9117b0a5     	add	x5, x5, #0x5ec
    35d0: 9100cd03     	add	x3, x8, #0x33
    35d4: 528000c0     	mov	w0, #0x6                // =6
    35d8: 52802404     	mov	w4, #0x120              // =288
    35dc: 94000729     	bl	0x5280 <__android_log_print@plt>
    35e0: 129fff34     	mov	w20, #-0xfffa           // =-65530
    35e4: 2a1403e0     	mov	w0, w20
    35e8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    35ec: a94257f6     	ldp	x22, x21, [sp, #0x20]
    35f0: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    35f4: 910103ff     	add	sp, sp, #0x40
    35f8: d50323bf     	autiasp
    35fc: d65f03c0     	ret
    3600: d0ffffe8     	adrp	x8, 0x1000
    3604: 91080d08     	add	x8, x8, #0x203
    3608: d0ffffe1     	adrp	x1, 0x1000
    360c: d0ffffe2     	adrp	x2, 0x1000
    3610: d0ffffe5     	adrp	x5, 0x1000
    3614: 9109e821     	add	x1, x1, #0x27a
    3618: 91071042     	add	x2, x2, #0x1c4
    361c: 9117b0a5     	add	x5, x5, #0x5ec
    3620: 9100cd03     	add	x3, x8, #0x33
    3624: 528000c0     	mov	w0, #0x6                // =6
    3628: 528024a4     	mov	w4, #0x125              // =293
    362c: 94000715     	bl	0x5280 <__android_log_print@plt>
    3630: 129ffed4     	mov	w20, #-0xfff7           // =-65527
    3634: 17ffffec     	b	0x35e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x754>
    3638: d0ffffe8     	adrp	x8, 0x1000
    363c: 91080d08     	add	x8, x8, #0x203
    3640: d0ffffe1     	adrp	x1, 0x1000
    3644: d0ffffe2     	adrp	x2, 0x1000
    3648: d0ffffe5     	adrp	x5, 0x1000
    364c: 9109e821     	add	x1, x1, #0x27a
    3650: 91181842     	add	x2, x2, #0x606
    3654: 9117b0a5     	add	x5, x5, #0x5ec
    3658: 9100cd03     	add	x3, x8, #0x33
    365c: 528000c0     	mov	w0, #0x6                // =6
    3660: 52802564     	mov	w4, #0x12b              // =299
    3664: 94000707     	bl	0x5280 <__android_log_print@plt>
    3668: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    366c: 17ffffde     	b	0x35e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x754>
    3670: 52800300     	mov	w0, #0x18               // =24
    3674: 94000747     	bl	0x5390 <_Znwm@plt>
    3678: 9100a2c8     	add	x8, x22, #0x28
    367c: f9000813     	str	x19, [x0, #0x10]
    3680: f9000008     	str	x8, [x0]
    3684: f9401ac8     	ldr	x8, [x22, #0x30]
    3688: f9000408     	str	x8, [x0, #0x8]
    368c: f9000100     	str	x0, [x8]
    3690: f9401ec8     	ldr	x8, [x22, #0x38]
    3694: f9001ac0     	str	x0, [x22, #0x30]
    3698: b1000508     	adds	x8, x8, #0x1
    369c: 540001a2     	b.hs	0x36d0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x840>
    36a0: 2a1f03f4     	mov	w20, wzr
    36a4: f9001ec8     	str	x8, [x22, #0x38]
    36a8: 17ffffcf     	b	0x35e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x754>
    36ac: d285b520     	mov	x0, #0x2da9             // =11689
    36b0: f2aef1c0     	movk	x0, #0x778e, lsl #16
    36b4: f2cd64c0     	movk	x0, #0x6b26, lsl #32
    36b8: f2eac680     	movk	x0, #0x5634, lsl #48
    36bc: aa0803e1     	mov	x1, x8
    36c0: f90007e8     	str	x8, [sp, #0x8]
    36c4: 9400071f     	bl	0x5340 <__cfi_slowpath@plt>
    36c8: f94007e8     	ldr	x8, [sp, #0x8]
    36cc: 17ffffb0     	b	0x358c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x6fc>
    36d0: 2a1f03e0     	mov	w0, wzr
    36d4: 9400071f     	bl	0x5350 <abort@plt>
    36d8: d503233f     	paciasp
    36dc: d10103ff     	sub	sp, sp, #0x40
    36e0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    36e4: a90257f6     	stp	x22, x21, [sp, #0x20]
    36e8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    36ec: 910043fd     	add	x29, sp, #0x10
    36f0: b4000420     	cbz	x0, 0x3774 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x8e4>
    36f4: aa0103f3     	mov	x19, x1
    36f8: b40003e1     	cbz	x1, 0x3774 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x8e4>
    36fc: f9400016     	ldr	x22, [x0]
    3700: aa0003f4     	mov	x20, x0
    3704: b4000516     	cbz	x22, 0x37a4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x914>
    3708: b9401266     	ldr	w6, [x19, #0x10]
    370c: 710010df     	cmp	w6, #0x4
    3710: 54000622     	b.hs	0x37d4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x944>
    3714: 340007a6     	cbz	w6, 0x3808 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x978>
    3718: f94002c8     	ldr	x8, [x22]
    371c: f9400d08     	ldr	x8, [x8, #0x18]
    3720: b40009c8     	cbz	x8, 0x3858 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9c8>
    3724: f9400666     	ldr	x6, [x19, #0x8]
    3728: 52800028     	mov	w8, #0x1                // =1
    372c: 72a02008     	movk	w8, #0x100, lsl #16
    3730: eb0800df     	cmp	x6, x8
    3734: 54000ae3     	b.lo	0x3890 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xa00>
    3738: d0ffffe8     	adrp	x8, 0x1000
    373c: 91080d08     	add	x8, x8, #0x203
    3740: d0ffffe1     	adrp	x1, 0x1000
    3744: d0ffffe2     	adrp	x2, 0x1000
    3748: d0ffffe5     	adrp	x5, 0x1000
    374c: 9109e821     	add	x1, x1, #0x27a
    3750: 91002c42     	add	x2, x2, #0xb
    3754: 910980a5     	add	x5, x5, #0x260
    3758: 9100cd03     	add	x3, x8, #0x33
    375c: 528000c0     	mov	w0, #0x6                // =6
    3760: 52803284     	mov	w4, #0x194              // =404
    3764: 52a02007     	mov	w7, #0x1000000          // =16777216
    3768: 940006c6     	bl	0x5280 <__android_log_print@plt>
    376c: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    3770: 14000033     	b	0x383c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9ac>
    3774: d0ffffe8     	adrp	x8, 0x1000
    3778: 91080d08     	add	x8, x8, #0x203
    377c: d0ffffe1     	adrp	x1, 0x1000
    3780: d0ffffe2     	adrp	x2, 0x1000
    3784: d0ffffe5     	adrp	x5, 0x1000
    3788: 9109e821     	add	x1, x1, #0x27a
    378c: 9116ac42     	add	x2, x2, #0x5ab
    3790: 910980a5     	add	x5, x5, #0x260
    3794: 9100cd03     	add	x3, x8, #0x33
    3798: 528000c0     	mov	w0, #0x6                // =6
    379c: 52802f24     	mov	w4, #0x179              // =377
    37a0: 14000025     	b	0x3834 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9a4>
    37a4: d0ffffe8     	adrp	x8, 0x1000
    37a8: 91080d08     	add	x8, x8, #0x203
    37ac: d0ffffe1     	adrp	x1, 0x1000
    37b0: d0ffffe2     	adrp	x2, 0x1000
    37b4: d0ffffe5     	adrp	x5, 0x1000
    37b8: 9109e821     	add	x1, x1, #0x27a
    37bc: 91010842     	add	x2, x2, #0x42
    37c0: 910980a5     	add	x5, x5, #0x260
    37c4: 9100cd03     	add	x3, x8, #0x33
    37c8: 528000c0     	mov	w0, #0x6                // =6
    37cc: 52802fc4     	mov	w4, #0x17e              // =382
    37d0: 14000019     	b	0x3834 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9a4>
    37d4: d0ffffe8     	adrp	x8, 0x1000
    37d8: 91080d08     	add	x8, x8, #0x203
    37dc: d0ffffe1     	adrp	x1, 0x1000
    37e0: b0ffffe2     	adrp	x2, 0x0
    37e4: d0ffffe5     	adrp	x5, 0x1000
    37e8: 9109e821     	add	x1, x1, #0x27a
    37ec: 913e4042     	add	x2, x2, #0xf90
    37f0: 910980a5     	add	x5, x5, #0x260
    37f4: 9100cd03     	add	x3, x8, #0x33
    37f8: 528000c0     	mov	w0, #0x6                // =6
    37fc: 52803084     	mov	w4, #0x184              // =388
    3800: 940006a0     	bl	0x5280 <__android_log_print@plt>
    3804: 1400000d     	b	0x3838 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9a8>
    3808: d0ffffe8     	adrp	x8, 0x1000
    380c: 91080d08     	add	x8, x8, #0x203
    3810: d0ffffe1     	adrp	x1, 0x1000
    3814: b0ffffe2     	adrp	x2, 0x0
    3818: d0ffffe5     	adrp	x5, 0x1000
    381c: 9109e821     	add	x1, x1, #0x27a
    3820: 913ed042     	add	x2, x2, #0xfb4
    3824: 910980a5     	add	x5, x5, #0x260
    3828: 9100cd03     	add	x3, x8, #0x33
    382c: 528000c0     	mov	w0, #0x6                // =6
    3830: 52803124     	mov	w4, #0x189              // =393
    3834: 94000693     	bl	0x5280 <__android_log_print@plt>
    3838: 129fff34     	mov	w20, #-0xfffa           // =-65530
    383c: 2a1403e0     	mov	w0, w20
    3840: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    3844: a94257f6     	ldp	x22, x21, [sp, #0x20]
    3848: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    384c: 910103ff     	add	sp, sp, #0x40
    3850: d50323bf     	autiasp
    3854: d65f03c0     	ret
    3858: d0ffffe8     	adrp	x8, 0x1000
    385c: 91080d08     	add	x8, x8, #0x203
    3860: d0ffffe1     	adrp	x1, 0x1000
    3864: d0ffffe2     	adrp	x2, 0x1000
    3868: d0ffffe5     	adrp	x5, 0x1000
    386c: 9109e821     	add	x1, x1, #0x27a
    3870: 91071042     	add	x2, x2, #0x1c4
    3874: 910980a5     	add	x5, x5, #0x260
    3878: 9100cd03     	add	x3, x8, #0x33
    387c: 528000c0     	mov	w0, #0x6                // =6
    3880: 528031c4     	mov	w4, #0x18e              // =398
    3884: 9400067f     	bl	0x5280 <__android_log_print@plt>
    3888: 129ffed4     	mov	w20, #-0xfff7           // =-65527
    388c: 17ffffec     	b	0x383c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9ac>
    3890: f0000001     	adrp	x1, 0x6000
    3894: f9412c21     	ldr	x1, [x1, #0x258]
    3898: 52800200     	mov	w0, #0x10               // =16
    389c: 940006b1     	bl	0x5360 <_ZnwmRKSt9nothrow_t@plt>
    38a0: b40002a0     	cbz	x0, 0x38f4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xa64>
    38a4: a9007c16     	stp	x22, xzr, [x0]
    38a8: f9000e60     	str	x0, [x19, #0x18]
    38ac: f94002c8     	ldr	x8, [x22]
    38b0: d0000009     	adrp	x9, 0x5000 <__cfi_check>
    38b4: 91086129     	add	x9, x9, #0x218
    38b8: aa0003f5     	mov	x21, x0
    38bc: f9400d08     	ldr	x8, [x8, #0x18]
    38c0: cb090109     	sub	x9, x8, x9
    38c4: 93c90d29     	ror	x9, x9, #0x3
    38c8: f100093f     	cmp	x9, #0x2
    38cc: 540004e2     	b.hs	0x3968 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xad8>
    38d0: aa1403e0     	mov	x0, x20
    38d4: aa1303e1     	mov	x1, x19
    38d8: d63f0100     	blr	x8
    38dc: 34000280     	cbz	w0, 0x392c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xa9c>
    38e0: 2a0003f4     	mov	w20, w0
    38e4: aa1503e0     	mov	x0, x21
    38e8: 9400066e     	bl	0x52a0 <_ZdlPv@plt>
    38ec: f9000e7f     	str	xzr, [x19, #0x18]
    38f0: 17ffffd3     	b	0x383c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9ac>
    38f4: d0ffffe8     	adrp	x8, 0x1000
    38f8: 91080d08     	add	x8, x8, #0x203
    38fc: d0ffffe1     	adrp	x1, 0x1000
    3900: d0ffffe2     	adrp	x2, 0x1000
    3904: d0ffffe5     	adrp	x5, 0x1000
    3908: 9109e821     	add	x1, x1, #0x27a
    390c: 91150c42     	add	x2, x2, #0x543
    3910: 910980a5     	add	x5, x5, #0x260
    3914: 9100cd03     	add	x3, x8, #0x33
    3918: 528000c0     	mov	w0, #0x6                // =6
    391c: 52803344     	mov	w4, #0x19a              // =410
    3920: 94000658     	bl	0x5280 <__android_log_print@plt>
    3924: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    3928: 17ffffc5     	b	0x383c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9ac>
    392c: 52800300     	mov	w0, #0x18               // =24
    3930: 94000698     	bl	0x5390 <_Znwm@plt>
    3934: 9100a2c8     	add	x8, x22, #0x28
    3938: f9000813     	str	x19, [x0, #0x10]
    393c: f9000008     	str	x8, [x0]
    3940: f9401ac8     	ldr	x8, [x22, #0x30]
    3944: f9000408     	str	x8, [x0, #0x8]
    3948: f9000100     	str	x0, [x8]
    394c: f9401ec8     	ldr	x8, [x22, #0x38]
    3950: f9001ac0     	str	x0, [x22, #0x30]
    3954: b1000508     	adds	x8, x8, #0x1
    3958: 540001a2     	b.hs	0x398c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xafc>
    395c: 2a1f03f4     	mov	w20, wzr
    3960: f9001ec8     	str	x8, [x22, #0x38]
    3964: 17ffffb6     	b	0x383c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x9ac>
    3968: d285b520     	mov	x0, #0x2da9             // =11689
    396c: f2aef1c0     	movk	x0, #0x778e, lsl #16
    3970: f2cd64c0     	movk	x0, #0x6b26, lsl #32
    3974: f2eac680     	movk	x0, #0x5634, lsl #48
    3978: aa0803e1     	mov	x1, x8
    397c: f90007e8     	str	x8, [sp, #0x8]
    3980: 94000670     	bl	0x5340 <__cfi_slowpath@plt>
    3984: f94007e8     	ldr	x8, [sp, #0x8]
    3988: 17ffffd2     	b	0x38d0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xa40>
    398c: 2a1f03e0     	mov	w0, wzr
    3990: 94000670     	bl	0x5350 <abort@plt>
    3994: d503233f     	paciasp
    3998: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    399c: f9000bfb     	str	x27, [sp, #0x10]
    39a0: a90267fa     	stp	x26, x25, [sp, #0x20]
    39a4: a9035ff8     	stp	x24, x23, [sp, #0x30]
    39a8: a90457f6     	stp	x22, x21, [sp, #0x40]
    39ac: a9054ff4     	stp	x20, x19, [sp, #0x50]
    39b0: 910003fd     	mov	x29, sp
    39b4: aa0603f4     	mov	x20, x6
    39b8: aa0503f5     	mov	x21, x5
    39bc: aa0403f6     	mov	x22, x4
    39c0: 2a0303f7     	mov	w23, w3
    39c4: aa0203f8     	mov	x24, x2
    39c8: aa0103f3     	mov	x19, x1
    39cc: aa0003f9     	mov	x25, x0
    39d0: b4000066     	cbz	x6, 0x39dc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xb4c>
    39d4: 52800028     	mov	w8, #0x1                // =1
    39d8: b9000288     	str	w8, [x20]
    39dc: b40002d3     	cbz	x19, 0x3a34 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xba4>
    39e0: b40002b9     	cbz	x25, 0x3a34 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xba4>
    39e4: b4000298     	cbz	x24, 0x3a34 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xba4>
    39e8: 710006ff     	cmp	w23, #0x1
    39ec: 1a9f97e8     	cset	w8, hi
    39f0: 710016ff     	cmp	w23, #0x5
    39f4: 1a9f07e9     	cset	w9, ne
    39f8: 0a090108     	and	w8, w8, w9
    39fc: 37000488     	tbnz	w8, #0x0, 0x3a8c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbfc>
    3a00: b4000476     	cbz	x22, 0x3a8c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbfc>
    3a04: d0ffffe8     	adrp	x8, 0x1000
    3a08: 91080d08     	add	x8, x8, #0x203
    3a0c: d0ffffe1     	adrp	x1, 0x1000
    3a10: d0ffffe2     	adrp	x2, 0x1000
    3a14: d0ffffe5     	adrp	x5, 0x1000
    3a18: 9109e821     	add	x1, x1, #0x27a
    3a1c: 910a0042     	add	x2, x2, #0x280
    3a20: 9110f0a5     	add	x5, x5, #0x43c
    3a24: 9100cd03     	add	x3, x8, #0x33
    3a28: 528000c0     	mov	w0, #0x6                // =6
    3a2c: 52804b64     	mov	w4, #0x25b              // =603
    3a30: 1400000c     	b	0x3a60 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd0>
    3a34: d0ffffe8     	adrp	x8, 0x1000
    3a38: 91080d08     	add	x8, x8, #0x203
    3a3c: d0ffffe1     	adrp	x1, 0x1000
    3a40: d0ffffe2     	adrp	x2, 0x1000
    3a44: d0ffffe5     	adrp	x5, 0x1000
    3a48: 9109e821     	add	x1, x1, #0x27a
    3a4c: 910d8842     	add	x2, x2, #0x362
    3a50: 9110f0a5     	add	x5, x5, #0x43c
    3a54: 9100cd03     	add	x3, x8, #0x33
    3a58: 528000c0     	mov	w0, #0x6                // =6
    3a5c: 52804a44     	mov	w4, #0x252              // =594
    3a60: 94000608     	bl	0x5280 <__android_log_print@plt>
    3a64: 129fff34     	mov	w20, #-0xfffa           // =-65530
    3a68: 2a1403e0     	mov	w0, w20
    3a6c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    3a70: a94457f6     	ldp	x22, x21, [sp, #0x40]
    3a74: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    3a78: a94267fa     	ldp	x26, x25, [sp, #0x20]
    3a7c: f9400bfb     	ldr	x27, [sp, #0x10]
    3a80: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    3a84: d50323bf     	autiasp
    3a88: d65f03c0     	ret
    3a8c: 121d7ae8     	and	w8, w23, #0xfffffffb
    3a90: 7100091f     	cmp	w8, #0x2
    3a94: 540001c1     	b.ne	0x3acc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xc3c>
    3a98: b50001b6     	cbnz	x22, 0x3acc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xc3c>
    3a9c: d0ffffe8     	adrp	x8, 0x1000
    3aa0: 91080d08     	add	x8, x8, #0x203
    3aa4: d0ffffe1     	adrp	x1, 0x1000
    3aa8: d0ffffe2     	adrp	x2, 0x1000
    3aac: d0ffffe5     	adrp	x5, 0x1000
    3ab0: 9109e821     	add	x1, x1, #0x27a
    3ab4: 910dec42     	add	x2, x2, #0x37b
    3ab8: 9110f0a5     	add	x5, x5, #0x43c
    3abc: 9100cd03     	add	x3, x8, #0x33
    3ac0: 528000c0     	mov	w0, #0x6                // =6
    3ac4: 52804c44     	mov	w4, #0x262              // =610
    3ac8: 17ffffe6     	b	0x3a60 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd0>
    3acc: b4000495     	cbz	x21, 0x3b5c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xccc>
    3ad0: b94006a8     	ldr	w8, [x21, #0x4]
    3ad4: 7140411f     	cmp	w8, #0x10, lsl #12      // =0x10000
    3ad8: 54000842     	b.hs	0x3be0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xd50>
    3adc: 12000d06     	and	w6, w8, #0xf
    3ae0: 71003cdf     	cmp	w6, #0xf
    3ae4: 54000cc8     	b.hi	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3ae8: 52800029     	mov	w9, #0x1                // =1
    3aec: 1ac62129     	lsl	w9, w9, w6
    3af0: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3af4: 6a0a013f     	tst	w9, w10
    3af8: 54000c20     	b.eq	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3afc: 53041d06     	ubfx	w6, w8, #4, #4
    3b00: 71003cdf     	cmp	w6, #0xf
    3b04: 54000bc8     	b.hi	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b08: 52800029     	mov	w9, #0x1                // =1
    3b0c: 1ac62129     	lsl	w9, w9, w6
    3b10: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3b14: 6a0a013f     	tst	w9, w10
    3b18: 54000b20     	b.eq	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b1c: 53082d06     	ubfx	w6, w8, #8, #4
    3b20: 71003cdf     	cmp	w6, #0xf
    3b24: 54000ac8     	b.hi	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b28: 52800029     	mov	w9, #0x1                // =1
    3b2c: 1ac62129     	lsl	w9, w9, w6
    3b30: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3b34: 6a0a013f     	tst	w9, w10
    3b38: 54000a20     	b.eq	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b3c: 530c7d06     	lsr	w6, w8, #12
    3b40: 71003cdf     	cmp	w6, #0xf
    3b44: 540009c8     	b.hi	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b48: 52800028     	mov	w8, #0x1                // =1
    3b4c: 1ac62108     	lsl	w8, w8, w6
    3b50: 529e1de9     	mov	w9, #0xf0ef             // =61679
    3b54: 6a09011f     	tst	w8, w9
    3b58: 54000920     	b.eq	0x3c7c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdec>
    3b5c: f940033b     	ldr	x27, [x25]
    3b60: b40005bb     	cbz	x27, 0x3c14 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xd84>
    3b64: f9400368     	ldr	x8, [x27]
    3b68: f9401508     	ldr	x8, [x8, #0x28]
    3b6c: b40006c8     	cbz	x8, 0x3c44 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xdb4>
    3b70: f0000001     	adrp	x1, 0x6000
    3b74: f9412c21     	ldr	x1, [x1, #0x258]
    3b78: 52800200     	mov	w0, #0x10               // =16
    3b7c: 940005f9     	bl	0x5360 <_ZnwmRKSt9nothrow_t@plt>
    3b80: b4000980     	cbz	x0, 0x3cb0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xe20>
    3b84: a9007c1b     	stp	x27, xzr, [x0]
    3b88: f9000260     	str	x0, [x19]
    3b8c: f9400368     	ldr	x8, [x27]
    3b90: d0000009     	adrp	x9, 0x5000 <__cfi_check>
    3b94: 9108a129     	add	x9, x9, #0x228
    3b98: aa0003fa     	mov	x26, x0
    3b9c: f9401508     	ldr	x8, [x8, #0x28]
    3ba0: eb09011f     	cmp	x8, x9
    3ba4: 54000c01     	b.ne	0x3d24 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xe94>
    3ba8: aa1903e0     	mov	x0, x25
    3bac: aa1303e1     	mov	x1, x19
    3bb0: aa1803e2     	mov	x2, x24
    3bb4: 2a1703e3     	mov	w3, w23
    3bb8: aa1603e4     	mov	x4, x22
    3bbc: aa1503e5     	mov	x5, x21
    3bc0: aa1403e6     	mov	x6, x20
    3bc4: d63f0100     	blr	x8
    3bc8: 34000900     	cbz	w0, 0x3ce8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xe58>
    3bcc: 2a0003f4     	mov	w20, w0
    3bd0: aa1a03e0     	mov	x0, x26
    3bd4: 940005b3     	bl	0x52a0 <_ZdlPv@plt>
    3bd8: f900027f     	str	xzr, [x19]
    3bdc: 17ffffa3     	b	0x3a68 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd8>
    3be0: d0ffffe9     	adrp	x9, 0x1000
    3be4: 91080d29     	add	x9, x9, #0x203
    3be8: d0ffffe1     	adrp	x1, 0x1000
    3bec: d0ffffe2     	adrp	x2, 0x1000
    3bf0: d0ffffe5     	adrp	x5, 0x1000
    3bf4: 9109e821     	add	x1, x1, #0x27a
    3bf8: 910cf442     	add	x2, x2, #0x33d
    3bfc: 910b00a5     	add	x5, x5, #0x2c0
    3c00: 9100cd23     	add	x3, x9, #0x33
    3c04: 528000c0     	mov	w0, #0x6                // =6
    3c08: 52800744     	mov	w4, #0x3a               // =58
    3c0c: 2a0803e6     	mov	w6, w8
    3c10: 14000026     	b	0x3ca8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xe18>
    3c14: d0ffffe8     	adrp	x8, 0x1000
    3c18: 91080d08     	add	x8, x8, #0x203
    3c1c: d0ffffe1     	adrp	x1, 0x1000
    3c20: d0ffffe2     	adrp	x2, 0x1000
    3c24: d0ffffe5     	adrp	x5, 0x1000
    3c28: 9109e821     	add	x1, x1, #0x27a
    3c2c: 9107a042     	add	x2, x2, #0x1e8
    3c30: 9110f0a5     	add	x5, x5, #0x43c
    3c34: 9100cd03     	add	x3, x8, #0x33
    3c38: 528000c0     	mov	w0, #0x6                // =6
    3c3c: 52804dc4     	mov	w4, #0x26e              // =622
    3c40: 17ffff88     	b	0x3a60 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd0>
    3c44: d0ffffe8     	adrp	x8, 0x1000
    3c48: 91080d08     	add	x8, x8, #0x203
    3c4c: d0ffffe1     	adrp	x1, 0x1000
    3c50: d0ffffe2     	adrp	x2, 0x1000
    3c54: d0ffffe5     	adrp	x5, 0x1000
    3c58: 9109e821     	add	x1, x1, #0x27a
    3c5c: 91071042     	add	x2, x2, #0x1c4
    3c60: 9110f0a5     	add	x5, x5, #0x43c
    3c64: 9100cd03     	add	x3, x8, #0x33
    3c68: 528000c0     	mov	w0, #0x6                // =6
    3c6c: 52804e64     	mov	w4, #0x273              // =627
    3c70: 94000584     	bl	0x5280 <__android_log_print@plt>
    3c74: 129ffed4     	mov	w20, #-0xfff7           // =-65527
    3c78: 17ffff7c     	b	0x3a68 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd8>
    3c7c: d0ffffe8     	adrp	x8, 0x1000
    3c80: 91080d08     	add	x8, x8, #0x203
    3c84: d0ffffe1     	adrp	x1, 0x1000
    3c88: d0ffffe2     	adrp	x2, 0x1000
    3c8c: d0ffffe5     	adrp	x5, 0x1000
    3c90: 9109e821     	add	x1, x1, #0x27a
    3c94: 910b5842     	add	x2, x2, #0x2d6
    3c98: 910b00a5     	add	x5, x5, #0x2c0
    3c9c: 9100cd03     	add	x3, x8, #0x33
    3ca0: 528000c0     	mov	w0, #0x6                // =6
    3ca4: 52800884     	mov	w4, #0x44               // =68
    3ca8: 94000576     	bl	0x5280 <__android_log_print@plt>
    3cac: 17ffff6e     	b	0x3a64 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd4>
    3cb0: d0ffffe8     	adrp	x8, 0x1000
    3cb4: 91080d08     	add	x8, x8, #0x203
    3cb8: d0ffffe1     	adrp	x1, 0x1000
    3cbc: d0ffffe2     	adrp	x2, 0x1000
    3cc0: d0ffffe5     	adrp	x5, 0x1000
    3cc4: 9109e821     	add	x1, x1, #0x27a
    3cc8: 91150c42     	add	x2, x2, #0x543
    3ccc: 9110f0a5     	add	x5, x5, #0x43c
    3cd0: 9100cd03     	add	x3, x8, #0x33
    3cd4: 528000c0     	mov	w0, #0x6                // =6
    3cd8: 52804f24     	mov	w4, #0x279              // =633
    3cdc: 94000569     	bl	0x5280 <__android_log_print@plt>
    3ce0: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    3ce4: 17ffff61     	b	0x3a68 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd8>
    3ce8: 52800300     	mov	w0, #0x18               // =24
    3cec: 940005a9     	bl	0x5390 <_Znwm@plt>
    3cf0: 91004368     	add	x8, x27, #0x10
    3cf4: f9000813     	str	x19, [x0, #0x10]
    3cf8: f9000008     	str	x8, [x0]
    3cfc: f9400f68     	ldr	x8, [x27, #0x18]
    3d00: f9000408     	str	x8, [x0, #0x8]
    3d04: f9000100     	str	x0, [x8]
    3d08: f9401368     	ldr	x8, [x27, #0x20]
    3d0c: f9000f60     	str	x0, [x27, #0x18]
    3d10: b1000508     	adds	x8, x8, #0x1
    3d14: 540001a2     	b.hs	0x3d48 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xeb8>
    3d18: 2a1f03f4     	mov	w20, wzr
    3d1c: f9001368     	str	x8, [x27, #0x20]
    3d20: 17ffff52     	b	0x3a68 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xbd8>
    3d24: d299e220     	mov	x0, #0xcf11             // =53009
    3d28: f2b0a280     	movk	x0, #0x8514, lsl #16
    3d2c: f2df79e0     	movk	x0, #0xfbcf, lsl #32
    3d30: f2f3e320     	movk	x0, #0x9f19, lsl #48
    3d34: aa0803e1     	mov	x1, x8
    3d38: f9000fa8     	str	x8, [x29, #0x18]
    3d3c: 94000581     	bl	0x5340 <__cfi_slowpath@plt>
    3d40: f9400fa8     	ldr	x8, [x29, #0x18]
    3d44: 17ffff99     	b	0x3ba8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xd18>
    3d48: 2a1f03e0     	mov	w0, wzr
    3d4c: 94000581     	bl	0x5350 <abort@plt>
    3d50: d503233f     	paciasp
    3d54: d10103ff     	sub	sp, sp, #0x40
    3d58: a9037bfd     	stp	x29, x30, [sp, #0x30]
    3d5c: 9100c3fd     	add	x29, sp, #0x30
    3d60: b4000063     	cbz	x3, 0x3d6c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xedc>
    3d64: 52800028     	mov	w8, #0x1                // =1
    3d68: b9000068     	str	w8, [x3]
    3d6c: b4000680     	cbz	x0, 0x3e3c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xfac>
    3d70: b4000482     	cbz	x2, 0x3e00 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xf70>
    3d74: b9400448     	ldr	w8, [x2, #0x4]
    3d78: 7140411f     	cmp	w8, #0x10, lsl #12      // =0x10000
    3d7c: 54000782     	b.hs	0x3e6c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xfdc>
    3d80: 12000d06     	and	w6, w8, #0xf
    3d84: 71003cdf     	cmp	w6, #0xf
    3d88: 54000be8     	b.hi	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3d8c: 52800029     	mov	w9, #0x1                // =1
    3d90: 1ac62129     	lsl	w9, w9, w6
    3d94: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3d98: 6a0a013f     	tst	w9, w10
    3d9c: 54000b40     	b.eq	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3da0: 53041d06     	ubfx	w6, w8, #4, #4
    3da4: 71003cdf     	cmp	w6, #0xf
    3da8: 54000ae8     	b.hi	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3dac: 52800029     	mov	w9, #0x1                // =1
    3db0: 1ac62129     	lsl	w9, w9, w6
    3db4: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3db8: 6a0a013f     	tst	w9, w10
    3dbc: 54000a40     	b.eq	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3dc0: 53082d06     	ubfx	w6, w8, #8, #4
    3dc4: 71003cdf     	cmp	w6, #0xf
    3dc8: 540009e8     	b.hi	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3dcc: 52800029     	mov	w9, #0x1                // =1
    3dd0: 1ac62129     	lsl	w9, w9, w6
    3dd4: 529e1dea     	mov	w10, #0xf0ef            // =61679
    3dd8: 6a0a013f     	tst	w9, w10
    3ddc: 54000940     	b.eq	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3de0: 530c7d06     	lsr	w6, w8, #12
    3de4: 71003cdf     	cmp	w6, #0xf
    3de8: 540008e8     	b.hi	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3dec: 52800028     	mov	w8, #0x1                // =1
    3df0: 1ac62108     	lsl	w8, w8, w6
    3df4: 529e1de9     	mov	w9, #0xf0ef             // =61679
    3df8: 6a09011f     	tst	w8, w9
    3dfc: 54000840     	b.eq	0x3f04 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1074>
    3e00: f9400008     	ldr	x8, [x0]
    3e04: b40004e8     	cbz	x8, 0x3ea0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1010>
    3e08: f9400108     	ldr	x8, [x8]
    3e0c: b4000628     	cbz	x8, 0x3ed0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1040>
    3e10: f9400108     	ldr	x8, [x8]
    3e14: f9401d10     	ldr	x16, [x8, #0x38]
    3e18: b4000990     	cbz	x16, 0x3f48 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x10b8>
    3e1c: d0000008     	adrp	x8, 0x5000 <__cfi_check>
    3e20: 9108c108     	add	x8, x8, #0x230
    3e24: eb08021f     	cmp	x16, x8
    3e28: 54000ac1     	b.ne	0x3f80 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x10f0>
    3e2c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    3e30: 910103ff     	add	sp, sp, #0x40
    3e34: d50323bf     	autiasp
    3e38: d61f0200     	br	x16
    3e3c: d0ffffe8     	adrp	x8, 0x1000
    3e40: 91080d08     	add	x8, x8, #0x203
    3e44: d0ffffe1     	adrp	x1, 0x1000
    3e48: d0ffffe2     	adrp	x2, 0x1000
    3e4c: d0ffffe5     	adrp	x5, 0x1000
    3e50: 9109e821     	add	x1, x1, #0x27a
    3e54: 91113442     	add	x2, x2, #0x44d
    3e58: 910fdca5     	add	x5, x5, #0x3f7
    3e5c: 9100cd03     	add	x3, x8, #0x33
    3e60: 528000c0     	mov	w0, #0x6                // =6
    3e64: 52806284     	mov	w4, #0x314              // =788
    3e68: 14000025     	b	0x3efc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x106c>
    3e6c: d0ffffe9     	adrp	x9, 0x1000
    3e70: 91080d29     	add	x9, x9, #0x203
    3e74: d0ffffe1     	adrp	x1, 0x1000
    3e78: d0ffffe2     	adrp	x2, 0x1000
    3e7c: d0ffffe5     	adrp	x5, 0x1000
    3e80: 9109e821     	add	x1, x1, #0x27a
    3e84: 910cf442     	add	x2, x2, #0x33d
    3e88: 910b00a5     	add	x5, x5, #0x2c0
    3e8c: 9100cd23     	add	x3, x9, #0x33
    3e90: 528000c0     	mov	w0, #0x6                // =6
    3e94: 52800744     	mov	w4, #0x3a               // =58
    3e98: 2a0803e6     	mov	w6, w8
    3e9c: 14000025     	b	0x3f30 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x10a0>
    3ea0: d0ffffe8     	adrp	x8, 0x1000
    3ea4: 91080d08     	add	x8, x8, #0x203
    3ea8: d0ffffe1     	adrp	x1, 0x1000
    3eac: d0ffffe2     	adrp	x2, 0x1000
    3eb0: d0ffffe5     	adrp	x5, 0x1000
    3eb4: 9109e821     	add	x1, x1, #0x27a
    3eb8: 91018842     	add	x2, x2, #0x62
    3ebc: 910fdca5     	add	x5, x5, #0x3f7
    3ec0: 9100cd03     	add	x3, x8, #0x33
    3ec4: 528000c0     	mov	w0, #0x6                // =6
    3ec8: 52806404     	mov	w4, #0x320              // =800
    3ecc: 1400000c     	b	0x3efc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x106c>
    3ed0: d0ffffe8     	adrp	x8, 0x1000
    3ed4: 91080d08     	add	x8, x8, #0x203
    3ed8: d0ffffe1     	adrp	x1, 0x1000
    3edc: d0ffffe2     	adrp	x2, 0x1000
    3ee0: d0ffffe5     	adrp	x5, 0x1000
    3ee4: 9109e821     	add	x1, x1, #0x27a
    3ee8: 91123442     	add	x2, x2, #0x48d
    3eec: 910fdca5     	add	x5, x5, #0x3f7
    3ef0: 9100cd03     	add	x3, x8, #0x33
    3ef4: 528000c0     	mov	w0, #0x6                // =6
    3ef8: 528064c4     	mov	w4, #0x326              // =806
    3efc: 940004e1     	bl	0x5280 <__android_log_print@plt>
    3f00: 1400000d     	b	0x3f34 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x10a4>
    3f04: d0ffffe8     	adrp	x8, 0x1000
    3f08: 91080d08     	add	x8, x8, #0x203
    3f0c: d0ffffe1     	adrp	x1, 0x1000
    3f10: d0ffffe2     	adrp	x2, 0x1000
    3f14: d0ffffe5     	adrp	x5, 0x1000
    3f18: 9109e821     	add	x1, x1, #0x27a
    3f1c: 910b5842     	add	x2, x2, #0x2d6
    3f20: 910b00a5     	add	x5, x5, #0x2c0
    3f24: 9100cd03     	add	x3, x8, #0x33
    3f28: 528000c0     	mov	w0, #0x6                // =6
    3f2c: 52800884     	mov	w4, #0x44               // =68
    3f30: 940004d4     	bl	0x5280 <__android_log_print@plt>
    3f34: 129fff20     	mov	w0, #-0xfffa            // =-65530
    3f38: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    3f3c: 910103ff     	add	sp, sp, #0x40
    3f40: d50323bf     	autiasp
    3f44: d65f03c0     	ret
    3f48: d0ffffe8     	adrp	x8, 0x1000
    3f4c: 91080d08     	add	x8, x8, #0x203
    3f50: d0ffffe1     	adrp	x1, 0x1000
    3f54: d0ffffe2     	adrp	x2, 0x1000
    3f58: d0ffffe5     	adrp	x5, 0x1000
    3f5c: 9109e821     	add	x1, x1, #0x27a
    3f60: 91071042     	add	x2, x2, #0x1c4
    3f64: 910fdca5     	add	x5, x5, #0x3f7
    3f68: 9100cd03     	add	x3, x8, #0x33
    3f6c: 528000c0     	mov	w0, #0x6                // =6
    3f70: 52806564     	mov	w4, #0x32b              // =811
    3f74: 940004c3     	bl	0x5280 <__android_log_print@plt>
    3f78: 129ffec0     	mov	w0, #-0xfff7            // =-65527
    3f7c: 17ffffef     	b	0x3f38 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x10a8>
    3f80: f81f83a0     	stur	x0, [x29, #-0x8]
    3f84: d2907540     	mov	x0, #0x83aa             // =33706
    3f88: f2bad820     	movk	x0, #0xd6c1, lsl #16
    3f8c: f2cfc3e0     	movk	x0, #0x7e1f, lsl #32
    3f90: f2ee7d00     	movk	x0, #0x73e8, lsl #48
    3f94: b81f43a1     	stur	w1, [x29, #-0xc]
    3f98: aa1003e1     	mov	x1, x16
    3f9c: a9010fe2     	stp	x2, x3, [sp, #0x10]
    3fa0: f90007f0     	str	x16, [sp, #0x8]
    3fa4: 940004e7     	bl	0x5340 <__cfi_slowpath@plt>
    3fa8: a9408bf0     	ldp	x16, x2, [sp, #0x8]
    3fac: f85f83a0     	ldur	x0, [x29, #-0x8]
    3fb0: b85f43a1     	ldur	w1, [x29, #-0xc]
    3fb4: f9400fe3     	ldr	x3, [sp, #0x18]
    3fb8: 17ffff9d     	b	0x3e2c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xf9c>
    3fbc: d503233f     	paciasp
    3fc0: d10083ff     	sub	sp, sp, #0x20
    3fc4: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3fc8: 910043fd     	add	x29, sp, #0x10
    3fcc: b4000240     	cbz	x0, 0x4014 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1184>
    3fd0: f9403408     	ldr	x8, [x0, #0x68]
    3fd4: b4000388     	cbz	x8, 0x4044 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x11b4>
    3fd8: f9400108     	ldr	x8, [x8]
    3fdc: b40004c8     	cbz	x8, 0x4074 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x11e4>
    3fe0: f9400108     	ldr	x8, [x8]
    3fe4: b4000608     	cbz	x8, 0x40a4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1214>
    3fe8: f9400108     	ldr	x8, [x8]
    3fec: f9402110     	ldr	x16, [x8, #0x40]
    3ff0: b4000730     	cbz	x16, 0x40d4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1244>
    3ff4: d0000008     	adrp	x8, 0x5000 <__cfi_check>
    3ff8: 9108e108     	add	x8, x8, #0x238
    3ffc: eb08021f     	cmp	x16, x8
    4000: 54000881     	b.ne	0x4110 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1280>
    4004: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    4008: 910083ff     	add	sp, sp, #0x20
    400c: d50323bf     	autiasp
    4010: d61f0200     	br	x16
    4014: b0ffffe8     	adrp	x8, 0x1000
    4018: 91080d08     	add	x8, x8, #0x203
    401c: b0ffffe1     	adrp	x1, 0x1000
    4020: b0ffffe2     	adrp	x2, 0x1000
    4024: b0ffffe5     	adrp	x5, 0x1000
    4028: 9109e821     	add	x1, x1, #0x27a
    402c: 9118cc42     	add	x2, x2, #0x633
    4030: 911998a5     	add	x5, x5, #0x666
    4034: 9100cd03     	add	x3, x8, #0x33
    4038: 528000c0     	mov	w0, #0x6                // =6
    403c: 52806b84     	mov	w4, #0x35c              // =860
    4040: 14000030     	b	0x4100 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1270>
    4044: b0ffffe8     	adrp	x8, 0x1000
    4048: 91080d08     	add	x8, x8, #0x203
    404c: b0ffffe1     	adrp	x1, 0x1000
    4050: b0ffffe2     	adrp	x2, 0x1000
    4054: b0ffffe5     	adrp	x5, 0x1000
    4058: 9109e821     	add	x1, x1, #0x27a
    405c: 9115c042     	add	x2, x2, #0x570
    4060: 911998a5     	add	x5, x5, #0x666
    4064: 9100cd03     	add	x3, x8, #0x33
    4068: 528000c0     	mov	w0, #0x6                // =6
    406c: 52806c44     	mov	w4, #0x362              // =866
    4070: 14000024     	b	0x4100 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1270>
    4074: b0ffffe8     	adrp	x8, 0x1000
    4078: 91080d08     	add	x8, x8, #0x203
    407c: b0ffffe1     	adrp	x1, 0x1000
    4080: b0ffffe2     	adrp	x2, 0x1000
    4084: b0ffffe5     	adrp	x5, 0x1000
    4088: 9109e821     	add	x1, x1, #0x27a
    408c: 91046c42     	add	x2, x2, #0x11b
    4090: 911998a5     	add	x5, x5, #0x666
    4094: 9100cd03     	add	x3, x8, #0x33
    4098: 528000c0     	mov	w0, #0x6                // =6
    409c: 52806d04     	mov	w4, #0x368              // =872
    40a0: 14000018     	b	0x4100 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1270>
    40a4: b0ffffe8     	adrp	x8, 0x1000
    40a8: 91080d08     	add	x8, x8, #0x203
    40ac: b0ffffe1     	adrp	x1, 0x1000
    40b0: b0ffffe2     	adrp	x2, 0x1000
    40b4: b0ffffe5     	adrp	x5, 0x1000
    40b8: 9109e821     	add	x1, x1, #0x27a
    40bc: 91123442     	add	x2, x2, #0x48d
    40c0: 911998a5     	add	x5, x5, #0x666
    40c4: 9100cd03     	add	x3, x8, #0x33
    40c8: 528000c0     	mov	w0, #0x6                // =6
    40cc: 52806dc4     	mov	w4, #0x36e              // =878
    40d0: 1400000c     	b	0x4100 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1270>
    40d4: b0ffffe8     	adrp	x8, 0x1000
    40d8: 91080d08     	add	x8, x8, #0x203
    40dc: b0ffffe1     	adrp	x1, 0x1000
    40e0: b0ffffe2     	adrp	x2, 0x1000
    40e4: b0ffffe5     	adrp	x5, 0x1000
    40e8: 9109e821     	add	x1, x1, #0x27a
    40ec: 91071042     	add	x2, x2, #0x1c4
    40f0: 911998a5     	add	x5, x5, #0x666
    40f4: 9100cd03     	add	x3, x8, #0x33
    40f8: 528000c0     	mov	w0, #0x6                // =6
    40fc: 52806e64     	mov	w4, #0x373              // =883
    4100: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    4104: 910083ff     	add	sp, sp, #0x20
    4108: d50323bf     	autiasp
    410c: 1400045d     	b	0x5280 <__android_log_print@plt>
    4110: a90003f0     	stp	x16, x0, [sp]
    4114: d28b1860     	mov	x0, #0x58c3             // =22723
    4118: f2b89e20     	movk	x0, #0xc4f1, lsl #16
    411c: f2d3f2e0     	movk	x0, #0x9f97, lsl #32
    4120: f2ea6fa0     	movk	x0, #0x537d, lsl #48
    4124: aa1003e1     	mov	x1, x16
    4128: 94000486     	bl	0x5340 <__cfi_slowpath@plt>
    412c: a94003f0     	ldp	x16, x0, [sp]
    4130: 17ffffb5     	b	0x4004 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1174>
    4134: d503233f     	paciasp
    4138: d10103ff     	sub	sp, sp, #0x40
    413c: a9037bfd     	stp	x29, x30, [sp, #0x30]
    4140: 9100c3fd     	add	x29, sp, #0x30
    4144: b4000223     	cbz	x3, 0x4188 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12f8>
    4148: b4000201     	cbz	x1, 0x4188 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12f8>
    414c: b40001e0     	cbz	x0, 0x4188 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12f8>
    4150: b40001c2     	cbz	x2, 0x4188 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12f8>
    4154: f9400008     	ldr	x8, [x0]
    4158: b4000308     	cbz	x8, 0x41b8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1328>
    415c: f9400108     	ldr	x8, [x8]
    4160: f9402510     	ldr	x16, [x8, #0x48]
    4164: b40004d0     	cbz	x16, 0x41fc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x136c>
    4168: b0000008     	adrp	x8, 0x5000 <__cfi_check>
    416c: 91090108     	add	x8, x8, #0x240
    4170: eb08021f     	cmp	x16, x8
    4174: 54000601     	b.ne	0x4234 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x13a4>
    4178: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    417c: 910103ff     	add	sp, sp, #0x40
    4180: d50323bf     	autiasp
    4184: d61f0200     	br	x16
    4188: b0ffffe8     	adrp	x8, 0x1000
    418c: 91080d08     	add	x8, x8, #0x203
    4190: b0ffffe1     	adrp	x1, 0x1000
    4194: b0ffffe2     	adrp	x2, 0x1000
    4198: b0ffffe5     	adrp	x5, 0x1000
    419c: 9109e821     	add	x1, x1, #0x27a
    41a0: 91149842     	add	x2, x2, #0x526
    41a4: 911028a5     	add	x5, x5, #0x40a
    41a8: 9100cd03     	add	x3, x8, #0x33
    41ac: 528000c0     	mov	w0, #0x6                // =6
    41b0: 52807204     	mov	w4, #0x390              // =912
    41b4: 1400000c     	b	0x41e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x1354>
    41b8: b0ffffe8     	adrp	x8, 0x1000
    41bc: 91080d08     	add	x8, x8, #0x203
    41c0: b0ffffe1     	adrp	x1, 0x1000
    41c4: b0ffffe2     	adrp	x2, 0x1000
    41c8: b0ffffe5     	adrp	x5, 0x1000
    41cc: 9109e821     	add	x1, x1, #0x27a
    41d0: 9102a442     	add	x2, x2, #0xa9
    41d4: 911028a5     	add	x5, x5, #0x40a
    41d8: 9100cd03     	add	x3, x8, #0x33
    41dc: 528000c0     	mov	w0, #0x6                // =6
    41e0: 528072c4     	mov	w4, #0x396              // =918
    41e4: 94000427     	bl	0x5280 <__android_log_print@plt>
    41e8: 129fff20     	mov	w0, #-0xfffa            // =-65530
    41ec: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    41f0: 910103ff     	add	sp, sp, #0x40
    41f4: d50323bf     	autiasp
    41f8: d65f03c0     	ret
    41fc: b0ffffe8     	adrp	x8, 0x1000
    4200: 91080d08     	add	x8, x8, #0x203
    4204: b0ffffe1     	adrp	x1, 0x1000
    4208: b0ffffe2     	adrp	x2, 0x1000
    420c: b0ffffe5     	adrp	x5, 0x1000
    4210: 9109e821     	add	x1, x1, #0x27a
    4214: 91071042     	add	x2, x2, #0x1c4
    4218: 911028a5     	add	x5, x5, #0x40a
    421c: 9100cd03     	add	x3, x8, #0x33
    4220: 528000c0     	mov	w0, #0x6                // =6
    4224: 52807364     	mov	w4, #0x39b              // =923
    4228: 94000416     	bl	0x5280 <__android_log_print@plt>
    422c: 129ffec0     	mov	w0, #-0xfff7            // =-65527
    4230: 17ffffef     	b	0x41ec <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x135c>
    4234: a93f03a1     	stp	x1, x0, [x29, #-0x10]
    4238: d29c6e20     	mov	x0, #0xe371             // =58225
    423c: f2b443a0     	movk	x0, #0xa21d, lsl #16
    4240: f2d702e0     	movk	x0, #0xb817, lsl #32
    4244: f2e4e760     	movk	x0, #0x273b, lsl #48
    4248: aa1003e1     	mov	x1, x16
    424c: a9010fe2     	stp	x2, x3, [sp, #0x10]
    4250: f90007f0     	str	x16, [sp, #0x8]
    4254: 9400043b     	bl	0x5340 <__cfi_slowpath@plt>
    4258: a9408bf0     	ldp	x16, x2, [sp, #0x8]
    425c: a97f03a1     	ldp	x1, x0, [x29, #-0x10]
    4260: f9400fe3     	ldr	x3, [sp, #0x18]
    4264: 17ffffc5     	b	0x4178 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12e8>
		...

0000000000005000 <__cfi_check>:
    5000: d503245f     	bti	c
    5004: d285b508     	mov	x8, #0x2da8             // =11688
    5008: f2aef1c8     	movk	x8, #0x778e, lsl #16
    500c: f2cd64c8     	movk	x8, #0x6b26, lsl #32
    5010: f2eac688     	movk	x8, #0x5634, lsl #48
    5014: eb08001f     	cmp	x0, x8
    5018: 5400038c     	b.gt	0x5088 <__cfi_check+0x88>
    501c: d281f628     	mov	x8, #0xfb1              // =4017
    5020: f2acc928     	movk	x8, #0x6649, lsl #16
    5024: f2d75028     	movk	x8, #0xba81, lsl #32
    5028: f2e79668     	movk	x8, #0x3cb3, lsl #48
    502c: eb08001f     	cmp	x0, x8
    5030: 5400062d     	b.le	0x50f4 <__cfi_check+0xf4>
    5034: d281f648     	mov	x8, #0xfb2              // =4018
    5038: f2acc928     	movk	x8, #0x6649, lsl #16
    503c: f2d75028     	movk	x8, #0xba81, lsl #32
    5040: f2e79668     	movk	x8, #0x3cb3, lsl #48
    5044: eb08001f     	cmp	x0, x8
    5048: 54000920     	b.eq	0x516c <__cfi_check+0x16c>
    504c: d2843768     	mov	x8, #0x21bb             // =8635
    5050: f2bc82e8     	movk	x8, #0xe417, lsl #16
    5054: f2dc02c8     	movk	x8, #0xe016, lsl #32
    5058: f2ea2828     	movk	x8, #0x5141, lsl #48
    505c: eb08001f     	cmp	x0, x8
    5060: 540008c0     	b.eq	0x5178 <__cfi_check+0x178>
    5064: d28b1868     	mov	x8, #0x58c3             // =22723
    5068: f2b89e28     	movk	x8, #0xc4f1, lsl #16
    506c: f2d3f2e8     	movk	x8, #0x9f97, lsl #32
    5070: f2ea6fa8     	movk	x8, #0x537d, lsl #48
    5074: eb08001f     	cmp	x0, x8
    5078: 54000a81     	b.ne	0x51c8 <__cfi_check+0x1c8>
    507c: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5080: 9108e108     	add	x8, x8, #0x238
    5084: 14000048     	b	0x51a4 <__cfi_check+0x1a4>
    5088: d2907528     	mov	x8, #0x83a9             // =33705
    508c: f2bad828     	movk	x8, #0xd6c1, lsl #16
    5090: f2cfc3e8     	movk	x8, #0x7e1f, lsl #32
    5094: f2ee7d08     	movk	x8, #0x73e8, lsl #48
    5098: eb08001f     	cmp	x0, x8
    509c: 540004ad     	b.le	0x5130 <__cfi_check+0x130>
    50a0: d2907548     	mov	x8, #0x83aa             // =33706
    50a4: f2bad828     	movk	x8, #0xd6c1, lsl #16
    50a8: f2cfc3e8     	movk	x8, #0x7e1f, lsl #32
    50ac: f2ee7d08     	movk	x8, #0x73e8, lsl #48
    50b0: eb08001f     	cmp	x0, x8
    50b4: 54000680     	b.eq	0x5184 <__cfi_check+0x184>
    50b8: d2856ac8     	mov	x8, #0x2b56             // =11094
    50bc: f2bc1be8     	movk	x8, #0xe0df, lsl #16
    50c0: f2cff128     	movk	x8, #0x7f89, lsl #32
    50c4: f2ef6528     	movk	x8, #0x7b29, lsl #48
    50c8: eb08001f     	cmp	x0, x8
    50cc: 54000620     	b.eq	0x5190 <__cfi_check+0x190>
    50d0: d2979aa8     	mov	x8, #0xbcd5             // =48341
    50d4: f2af5b08     	movk	x8, #0x7ad8, lsl #16
    50d8: f2d41f68     	movk	x8, #0xa0fb, lsl #32
    50dc: f2efc088     	movk	x8, #0x7e04, lsl #48
    50e0: eb08001f     	cmp	x0, x8
    50e4: 54000721     	b.ne	0x51c8 <__cfi_check+0x1c8>
    50e8: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    50ec: 9107a108     	add	x8, x8, #0x1e8
    50f0: 14000032     	b	0x51b8 <__cfi_check+0x1b8>
    50f4: d299e228     	mov	x8, #0xcf11             // =53009
    50f8: f2b0a288     	movk	x8, #0x8514, lsl #16
    50fc: f2df79e8     	movk	x8, #0xfbcf, lsl #32
    5100: f2f3e328     	movk	x8, #0x9f19, lsl #48
    5104: eb08001f     	cmp	x0, x8
    5108: 540004a0     	b.eq	0x519c <__cfi_check+0x19c>
    510c: d29c6e28     	mov	x8, #0xe371             // =58225
    5110: f2b443a8     	movk	x8, #0xa21d, lsl #16
    5114: f2d702e8     	movk	x8, #0xb817, lsl #32
    5118: f2e4e768     	movk	x8, #0x273b, lsl #48
    511c: eb08001f     	cmp	x0, x8
    5120: 54000541     	b.ne	0x51c8 <__cfi_check+0x1c8>
    5124: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5128: 91090108     	add	x8, x8, #0x240
    512c: 1400001e     	b	0x51a4 <__cfi_check+0x1a4>
    5130: d285b528     	mov	x8, #0x2da9             // =11689
    5134: f2aef1c8     	movk	x8, #0x778e, lsl #16
    5138: f2cd64c8     	movk	x8, #0x6b26, lsl #32
    513c: f2eac688     	movk	x8, #0x5634, lsl #48
    5140: eb08001f     	cmp	x0, x8
    5144: 54000360     	b.eq	0x51b0 <__cfi_check+0x1b0>
    5148: d2806188     	mov	x8, #0x30c              // =780
    514c: f2a254c8     	movk	x8, #0x12a6, lsl #16
    5150: f2d590e8     	movk	x8, #0xac87, lsl #32
    5154: f2ee3a08     	movk	x8, #0x71d0, lsl #48
    5158: eb08001f     	cmp	x0, x8
    515c: 54000361     	b.ne	0x51c8 <__cfi_check+0x1c8>
    5160: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5164: 91080108     	add	x8, x8, #0x200
    5168: 1400000f     	b	0x51a4 <__cfi_check+0x1a4>
    516c: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5170: 9107e108     	add	x8, x8, #0x1f8
    5174: 1400000c     	b	0x51a4 <__cfi_check+0x1a4>
    5178: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    517c: 91082108     	add	x8, x8, #0x208
    5180: 14000009     	b	0x51a4 <__cfi_check+0x1a4>
    5184: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5188: 9108c108     	add	x8, x8, #0x230
    518c: 14000006     	b	0x51a4 <__cfi_check+0x1a4>
    5190: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    5194: 91084108     	add	x8, x8, #0x210
    5198: 14000003     	b	0x51a4 <__cfi_check+0x1a4>
    519c: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    51a0: 9108a108     	add	x8, x8, #0x228
    51a4: eb08003f     	cmp	x1, x8
    51a8: 54000101     	b.ne	0x51c8 <__cfi_check+0x1c8>
    51ac: d65f03c0     	ret
    51b0: 90000008     	adrp	x8, 0x5000 <__cfi_check>
    51b4: 91086108     	add	x8, x8, #0x218
    51b8: cb080028     	sub	x8, x1, x8
    51bc: 93c80d08     	ror	x8, x8, #0x3
    51c0: f100091f     	cmp	x8, #0x2
    51c4: 54ffff43     	b.lo	0x51ac <__cfi_check+0x1ac>
    51c8: d503233f     	paciasp
    51cc: f81f0ffe     	str	x30, [sp, #-0x10]!
    51d0: aa0203e0     	mov	x0, x2
    51d4: 97fff762     	bl	0x2f5c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xcc>
    51d8: f84107fe     	ldr	x30, [sp], #0x10
    51dc: d50323bf     	autiasp
    51e0: d65f03c0     	ret
    51e4: 00000000     	udf	#0x0

00000000000051e8 <_Z8initTEECv>:
    51e8: d503245f     	bti	c
    51ec: 17fff38d     	b	0x2020 <.text+0x20>

00000000000051f0 <_Z11destroyTEECv>:
    51f0: d503245f     	bti	c
    51f4: 17fff3c9     	b	0x2118 <.text+0x118>

00000000000051f8 <TEEC_FinalizeContext>:
    51f8: d503245f     	bti	c
    51fc: 17fff3f2     	b	0x21c4 <.text+0x1c4>

0000000000005200 <TEEC_CloseSession>:
    5200: d503245f     	bti	c
    5204: 17fff514     	b	0x2654 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xcc>

0000000000005208 <TEEC_ReleaseSharedMemory>:
    5208: d503245f     	bti	c
    520c: 17fff5e6     	b	0x29a4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_+0x1c0>

0000000000005210 <TEEC_InitializeContext>:
    5210: d503245f     	bti	c
    5214: 17fff75e     	b	0x2f8c <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xfc>

0000000000005218 <TEEC_RegisterSharedMemory>:
    5218: d503245f     	bti	c
    521c: 17fff872     	b	0x33e4 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x554>

0000000000005220 <TEEC_AllocateSharedMemory>:
    5220: d503245f     	bti	c
    5224: 17fff92d     	b	0x36d8 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x848>

0000000000005228 <TEEC_OpenSession>:
    5228: d503245f     	bti	c
    522c: 17fff9da     	b	0x3994 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xb04>

0000000000005230 <TEEC_InvokeCommand>:
    5230: d503245f     	bti	c
    5234: 17fffac7     	b	0x3d50 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0xec0>

0000000000005238 <TEEC_RequestCancellation>:
    5238: d503245f     	bti	c
    523c: 17fffb60     	b	0x3fbc <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x112c>

0000000000005240 <TEEC_RegisterTA>:
    5240: d503245f     	bti	c
    5244: 17fffbbc     	b	0x4134 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6spliceENS_21__list_const_iteratorIS2_PvEERS5_S8_S8_+0x12a4>

Disassembly of section .plt:

0000000000005250 <.plt>:
    5250: d503245f     	bti	c
    5254: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    5258: b0000010     	adrp	x16, 0x6000
    525c: f9413a11     	ldr	x17, [x16, #0x270]
    5260: 9109c210     	add	x16, x16, #0x270
    5264: d61f0220     	br	x17
    5268: d503201f     	nop
    526c: d503201f     	nop

0000000000005270 <__cxa_finalize@plt>:
    5270: b0000010     	adrp	x16, 0x6000
    5274: f9413e11     	ldr	x17, [x16, #0x278]
    5278: 9109e210     	add	x16, x16, #0x278
    527c: d61f0220     	br	x17

0000000000005280 <__android_log_print@plt>:
    5280: b0000010     	adrp	x16, 0x6000
    5284: f9414211     	ldr	x17, [x16, #0x280]
    5288: 910a0210     	add	x16, x16, #0x280
    528c: d61f0220     	br	x17

0000000000005290 <__cxa_atexit@plt>:
    5290: b0000010     	adrp	x16, 0x6000
    5294: f9414611     	ldr	x17, [x16, #0x288]
    5298: 910a2210     	add	x16, x16, #0x288
    529c: d61f0220     	br	x17

00000000000052a0 <_ZdlPv@plt>:
    52a0: b0000010     	adrp	x16, 0x6000
    52a4: f9414a11     	ldr	x17, [x16, #0x290]
    52a8: 910a4210     	add	x16, x16, #0x290
    52ac: d61f0220     	br	x17

00000000000052b0 <TEEC_FinalizeContext@plt>:
    52b0: b0000010     	adrp	x16, 0x6000
    52b4: f9414e11     	ldr	x17, [x16, #0x298]
    52b8: 910a6210     	add	x16, x16, #0x298
    52bc: d61f0220     	br	x17

00000000000052c0 <_ZNSt3__14listIP12TEEC_ContextNS_9allocatorIS2_EEE6removeERKS2_@plt>:
    52c0: b0000010     	adrp	x16, 0x6000
    52c4: f9415211     	ldr	x17, [x16, #0x2a0]
    52c8: 910a8210     	add	x16, x16, #0x2a0
    52cc: d61f0220     	br	x17

00000000000052d0 <__stack_chk_fail@plt>:
    52d0: b0000010     	adrp	x16, 0x6000
    52d4: f9415611     	ldr	x17, [x16, #0x2a8]
    52d8: 910aa210     	add	x16, x16, #0x2a8
    52dc: d61f0220     	br	x17

00000000000052e0 <TEEC_CloseSession@plt>:
    52e0: b0000010     	adrp	x16, 0x6000
    52e4: f9415a11     	ldr	x17, [x16, #0x2b0]
    52e8: 910ac210     	add	x16, x16, #0x2b0
    52ec: d61f0220     	br	x17

00000000000052f0 <_ZNSt3__14listIP12TEEC_SessionNS_9allocatorIS2_EEE6removeERKS2_@plt>:
    52f0: b0000010     	adrp	x16, 0x6000
    52f4: f9415e11     	ldr	x17, [x16, #0x2b8]
    52f8: 910ae210     	add	x16, x16, #0x2b8
    52fc: d61f0220     	br	x17

0000000000005300 <TEEC_ReleaseSharedMemory@plt>:
    5300: b0000010     	adrp	x16, 0x6000
    5304: f9416211     	ldr	x17, [x16, #0x2c0]
    5308: 910b0210     	add	x16, x16, #0x2c0
    530c: d61f0220     	br	x17

0000000000005310 <_ZNSt3__14listIP17TEEC_SharedMemoryNS_9allocatorIS2_EEE6removeERKS2_@plt>:
    5310: b0000010     	adrp	x16, 0x6000
    5314: f9416611     	ldr	x17, [x16, #0x2c8]
    5318: 910b2210     	add	x16, x16, #0x2c8
    531c: d61f0220     	br	x17

0000000000005320 <_ZNSt3__15mutex4lockEv@plt>:
    5320: b0000010     	adrp	x16, 0x6000
    5324: f9416a11     	ldr	x17, [x16, #0x2d0]
    5328: 910b4210     	add	x16, x16, #0x2d0
    532c: d61f0220     	br	x17

0000000000005330 <_ZNSt3__15mutex6unlockEv@plt>:
    5330: b0000010     	adrp	x16, 0x6000
    5334: f9416e11     	ldr	x17, [x16, #0x2d8]
    5338: 910b6210     	add	x16, x16, #0x2d8
    533c: d61f0220     	br	x17

0000000000005340 <__cfi_slowpath@plt>:
    5340: b0000010     	adrp	x16, 0x6000
    5344: f9417211     	ldr	x17, [x16, #0x2e0]
    5348: 910b8210     	add	x16, x16, #0x2e0
    534c: d61f0220     	br	x17

0000000000005350 <abort@plt>:
    5350: b0000010     	adrp	x16, 0x6000
    5354: f9417611     	ldr	x17, [x16, #0x2e8]
    5358: 910ba210     	add	x16, x16, #0x2e8
    535c: d61f0220     	br	x17

0000000000005360 <_ZnwmRKSt9nothrow_t@plt>:
    5360: b0000010     	adrp	x16, 0x6000
    5364: f9417a11     	ldr	x17, [x16, #0x2f0]
    5368: 910bc210     	add	x16, x16, #0x2f0
    536c: d61f0220     	br	x17

0000000000005370 <dlopen@plt>:
    5370: b0000010     	adrp	x16, 0x6000
    5374: f9417e11     	ldr	x17, [x16, #0x2f8]
    5378: 910be210     	add	x16, x16, #0x2f8
    537c: d61f0220     	br	x17

0000000000005380 <dlsym@plt>:
    5380: b0000010     	adrp	x16, 0x6000
    5384: f9418211     	ldr	x17, [x16, #0x300]
    5388: 910c0210     	add	x16, x16, #0x300
    538c: d61f0220     	br	x17

0000000000005390 <_Znwm@plt>:
    5390: b0000010     	adrp	x16, 0x6000
    5394: f9418611     	ldr	x17, [x16, #0x308]
    5398: 910c2210     	add	x16, x16, #0x308
    539c: d61f0220     	br	x17

00000000000053a0 <dlerror@plt>:
    53a0: b0000010     	adrp	x16, 0x6000
    53a4: f9418a11     	ldr	x17, [x16, #0x310]
    53a8: 910c4210     	add	x16, x16, #0x310
    53ac: d61f0220     	br	x17

00000000000053b0 <dlclose@plt>:
    53b0: b0000010     	adrp	x16, 0x6000
    53b4: f9418e11     	ldr	x17, [x16, #0x318]
    53b8: 910c6210     	add	x16, x16, #0x318
    53bc: d61f0220     	br	x17

00000000000053c0 <vsnprintf@plt>:
    53c0: b0000010     	adrp	x16, 0x6000
    53c4: f9419211     	ldr	x17, [x16, #0x320]
    53c8: 910c8210     	add	x16, x16, #0x320
    53cc: d61f0220     	br	x17
