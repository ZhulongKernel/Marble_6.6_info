
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libQTEEConnector_vendor.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000003000 <.text>:
    3000: d503245f     	bti	c
    3004: b0000020     	adrp	x0, 0x8000
    3008: 91000000     	add	x0, x0, #0x0
    300c: 140011d1     	b	0x7750 <__cxa_finalize@plt>
    3010: d503245f     	bti	c
    3014: d65f03c0     	ret
    3018: d503245f     	bti	c
    301c: 17fffffd     	b	0x3010 <.text+0x10>
    3020: d503233f     	paciasp
    3024: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    3028: 910003fd     	mov	x29, sp
    302c: b40000e0     	cbz	x0, 0x3048 <.text+0x48>
    3030: 39400008     	ldrb	w8, [x0]
    3034: 7100151f     	cmp	w8, #0x5
    3038: 54000083     	b.lo	0x3048 <.text+0x48>
    303c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    3040: d50323bf     	autiasp
    3044: d65f03c0     	ret
    3048: 52800040     	mov	w0, #0x2                // =2
    304c: 940011c5     	bl	0x7760 <abort@plt>

0000000000003050 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j>:
    3050: d503233f     	paciasp
    3054: d10283ff     	sub	sp, sp, #0xa0
    3058: a9057bfd     	stp	x29, x30, [sp, #0x50]
    305c: a90667fa     	stp	x26, x25, [sp, #0x60]
    3060: a9075ff8     	stp	x24, x23, [sp, #0x70]
    3064: a90857f6     	stp	x22, x21, [sp, #0x80]
    3068: a9094ff4     	stp	x20, x19, [sp, #0x90]
    306c: 910143fd     	add	x29, sp, #0x50
    3070: d53bd059     	mrs	x25, TPIDR_EL0
    3074: b0000029     	adrp	x9, 0x8000
    3078: f9401728     	ldr	x8, [x25, #0x28]
    307c: f9444929     	ldr	x9, [x9, #0x890]
    3080: aa0103f6     	mov	x22, x1
    3084: aa0003f3     	mov	x19, x0
    3088: f81f83a8     	stur	x8, [x29, #-0x8]
    308c: aa0003e8     	mov	x8, x0
    3090: 91004129     	add	x9, x9, #0x10
    3094: f8008509     	str	x9, [x8], #0x8
    3098: 528001c9     	mov	w9, #0xe                // =14
    309c: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    30a0: 390023e9     	strb	w9, [sp, #0x8]
    30a4: 528cac89     	mov	w9, #0x6564             // =25956
    30a8: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    30ac: b80093e9     	stur	w9, [sp, #0x9]
    30b0: 528eac29     	mov	w9, #0x7561             // =30049
    30b4: 72ae8d89     	movk	w9, #0x746c, lsl #16
    30b8: 910023e0     	add	x0, sp, #0x8
    30bc: 2a1f03e1     	mov	w1, wzr
    30c0: 2a0303f4     	mov	w20, w3
    30c4: aa0203f5     	mov	x21, x2
    30c8: f9000fff     	str	xzr, [sp, #0x18]
    30cc: b9000fe9     	str	w9, [sp, #0xc]
    30d0: 390043ff     	strb	wzr, [sp, #0x10]
    30d4: 940011a7     	bl	0x7770 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector13tryGetServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    30d8: 394023e8     	ldrb	w8, [sp, #0x8]
    30dc: 36000068     	tbz	w8, #0x0, 0x30e8 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x98>
    30e0: f9400fe0     	ldr	x0, [sp, #0x18]
    30e4: 940011a7     	bl	0x7780 <_ZdlPv@plt>
    30e8: 52800400     	mov	w0, #0x20               // =32
    30ec: f9000a7f     	str	xzr, [x19, #0x10]
    30f0: 940011a8     	bl	0x7790 <_Znwm@plt>
    30f4: aa0003f8     	mov	x24, x0
    30f8: 91004000     	add	x0, x0, #0x10
    30fc: 940011a9     	bl	0x77a0 <_ZN7android7RefBaseC2Ev@plt>
    3100: b0000029     	adrp	x9, 0x8000
    3104: f9444d29     	ldr	x9, [x9, #0x898]
    3108: aa1303f7     	mov	x23, x19
    310c: ca1803aa     	eor	x10, x29, x24
    3110: f13ffd5f     	cmp	x10, #0xfff
    3114: 91006128     	add	x8, x9, #0x18
    3118: 9101a129     	add	x9, x9, #0x68
    311c: a900a713     	stp	x19, x9, [x24, #0x8]
    3120: f9000308     	str	x8, [x24]
    3124: f8018ef8     	str	x24, [x23, #0x18]!
    3128: 54000068     	b.hi	0x3134 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0xe4>
    312c: 940011a1     	bl	0x77b0 <_ZN7android23sp_report_stack_pointerEv@plt>
    3130: f9400308     	ldr	x8, [x24]
    3134: f85e8108     	ldur	x8, [x8, #-0x18]
    3138: b000003a     	adrp	x26, 0x8000
    313c: 9102235a     	add	x26, x26, #0x88
    3140: 8b080318     	add	x24, x24, x8
    3144: f9400301     	ldr	x1, [x24]
    3148: cb1a0028     	sub	x8, x1, x26
    314c: d101a108     	sub	x8, x8, #0x68
    3150: 93c81508     	ror	x8, x8, #0x5
    3154: f1003d1f     	cmp	x8, #0xf
    3158: 54000b28     	b.hi	0x32bc <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x26c>
    315c: 52800029     	mov	w9, #0x1                // =1
    3160: 1ac82128     	lsl	w8, w9, w8
    3164: 52908429     	mov	w9, #0x8421             // =33825
    3168: 6a09011f     	tst	w8, w9
    316c: 54000a80     	b.eq	0x32bc <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x26c>
    3170: aa1803e0     	mov	x0, x24
    3174: aa1703e1     	mov	x1, x23
    3178: 94001192     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    317c: 91008260     	add	x0, x19, #0x20
    3180: aa1603e1     	mov	x1, x22
    3184: 94001193     	bl	0x77d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    3188: 9100e260     	add	x0, x19, #0x38
    318c: aa1503e1     	mov	x1, x21
    3190: 94001190     	bl	0x77d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    3194: b9005274     	str	w20, [x19, #0x50]
    3198: f9400674     	ldr	x20, [x19, #0x8]
    319c: 6f00e400     	movi	v0.2d, #0000000000000000
    31a0: 7900aa7f     	strh	wzr, [x19, #0x54]
    31a4: 3c858260     	stur	q0, [x19, #0x58]
    31a8: 3c868260     	stur	q0, [x19, #0x68]
    31ac: f9003e7f     	str	xzr, [x19, #0x78]
    31b0: b40006f4     	cbz	x20, 0x328c <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x23c>
    31b4: f94002e8     	ldr	x8, [x23]
    31b8: f90007e8     	str	x8, [sp, #0x8]
    31bc: b4000248     	cbz	x8, 0x3204 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x1b4>
    31c0: f9400109     	ldr	x9, [x8]
    31c4: f85e8129     	ldur	x9, [x9, #-0x18]
    31c8: 8b090113     	add	x19, x8, x9
    31cc: f9400261     	ldr	x1, [x19]
    31d0: cb1a0028     	sub	x8, x1, x26
    31d4: d101a108     	sub	x8, x8, #0x68
    31d8: 93c81508     	ror	x8, x8, #0x5
    31dc: f1003d1f     	cmp	x8, #0xf
    31e0: 540007a8     	b.hi	0x32d4 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x284>
    31e4: 52800029     	mov	w9, #0x1                // =1
    31e8: 1ac82128     	lsl	w8, w9, w8
    31ec: 52908429     	mov	w9, #0x8421             // =33825
    31f0: 6a09011f     	tst	w8, w9
    31f4: 54000700     	b.eq	0x32d4 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x284>
    31f8: 910023e1     	add	x1, sp, #0x8
    31fc: aa1303e0     	mov	x0, x19
    3200: 94001170     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    3204: f9400293     	ldr	x19, [x20]
    3208: d29d2c00     	mov	x0, #0xe960             // =59744
    320c: f2b24420     	movk	x0, #0x9221, lsl #16
    3210: f2d7de40     	movk	x0, #0xbef2, lsl #32
    3214: f2e5c4c0     	movk	x0, #0x2e26, lsl #48
    3218: aa1303e1     	mov	x1, x19
    321c: 94001171     	bl	0x77e0 <__cfi_slowpath@plt>
    3220: f9401a69     	ldr	x9, [x19, #0x30]
    3224: 910083e8     	add	x8, sp, #0x20
    3228: 910023e1     	add	x1, sp, #0x8
    322c: aa1403e0     	mov	x0, x20
    3230: aa1f03e2     	mov	x2, xzr
    3234: d63f0120     	blr	x9
    3238: 910083e0     	add	x0, sp, #0x20
    323c: 9400116d     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    3240: f94007e8     	ldr	x8, [sp, #0x8]
    3244: b4000248     	cbz	x8, 0x328c <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x23c>
    3248: f9400109     	ldr	x9, [x8]
    324c: f85e8129     	ldur	x9, [x9, #-0x18]
    3250: 8b090113     	add	x19, x8, x9
    3254: f9400261     	ldr	x1, [x19]
    3258: cb1a0028     	sub	x8, x1, x26
    325c: d101a108     	sub	x8, x8, #0x68
    3260: 93c81508     	ror	x8, x8, #0x5
    3264: f1003d1f     	cmp	x8, #0xf
    3268: 54000428     	b.hi	0x32ec <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x29c>
    326c: 52800029     	mov	w9, #0x1                // =1
    3270: 1ac82128     	lsl	w8, w9, w8
    3274: 52908429     	mov	w9, #0x8421             // =33825
    3278: 6a09011f     	tst	w8, w9
    327c: 54000380     	b.eq	0x32ec <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x29c>
    3280: 910023e1     	add	x1, sp, #0x8
    3284: aa1303e0     	mov	x0, x19
    3288: 9400115e     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    328c: f9401728     	ldr	x8, [x25, #0x28]
    3290: f85f83a9     	ldur	x9, [x29, #-0x8]
    3294: eb09011f     	cmp	x8, x9
    3298: 54000361     	b.ne	0x3304 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x2b4>
    329c: a9494ff4     	ldp	x20, x19, [sp, #0x90]
    32a0: a94857f6     	ldp	x22, x21, [sp, #0x80]
    32a4: a9475ff8     	ldp	x24, x23, [sp, #0x70]
    32a8: a94667fa     	ldp	x26, x25, [sp, #0x60]
    32ac: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    32b0: 910283ff     	add	sp, sp, #0xa0
    32b4: d50323bf     	autiasp
    32b8: d65f03c0     	ret
    32bc: d29ef500     	mov	x0, #0xf7a8             // =63400
    32c0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    32c4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    32c8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    32cc: 94001145     	bl	0x77e0 <__cfi_slowpath@plt>
    32d0: 17ffffa8     	b	0x3170 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x120>
    32d4: d29ef500     	mov	x0, #0xf7a8             // =63400
    32d8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    32dc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    32e0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    32e4: 9400113f     	bl	0x77e0 <__cfi_slowpath@plt>
    32e8: 17ffffc4     	b	0x31f8 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x1a8>
    32ec: d29ef500     	mov	x0, #0xf7a8             // =63400
    32f0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    32f4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    32f8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    32fc: 94001139     	bl	0x77e0 <__cfi_slowpath@plt>
    3300: 17ffffe0     	b	0x3280 <_ZN4QTEE19QTEEConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x230>
    3304: 94001143     	bl	0x7810 <__stack_chk_fail@plt>

0000000000003308 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE>:
    3308: d503233f     	paciasp
    330c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    3310: a9014ff4     	stp	x20, x19, [sp, #0x10]
    3314: 910003fd     	mov	x29, sp
    3318: f9400408     	ldr	x8, [x0, #0x8]
    331c: aa0003f4     	mov	x20, x0
    3320: 91016113     	add	x19, x8, #0x58
    3324: aa1303e0     	mov	x0, x19
    3328: 9400113e     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    332c: f0ffffe1     	adrp	x1, 0x2000
    3330: f0ffffe2     	adrp	x2, 0x2000
    3334: 91092021     	add	x1, x1, #0x248
    3338: 91097042     	add	x2, x2, #0x25c
    333c: 528000c0     	mov	w0, #0x6                // =6
    3340: 9400113c     	bl	0x7830 <__android_log_print@plt>
    3344: f9400680     	ldr	x0, [x20, #0x8]
    3348: b0000028     	adrp	x8, 0x8000
    334c: 91012108     	add	x8, x8, #0x48
    3350: 91004108     	add	x8, x8, #0x10
    3354: f9400001     	ldr	x1, [x0]
    3358: eb08003f     	cmp	x1, x8
    335c: 540001c1     	b.ne	0x3394 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x8c>
    3360: 94001138     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    3364: 370000e0     	tbnz	w0, #0x0, 0x3380 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x78>
    3368: f0ffffe1     	adrp	x1, 0x2000
    336c: f0ffffe2     	adrp	x2, 0x2000
    3370: 91092021     	add	x1, x1, #0x248
    3374: 9112cc42     	add	x2, x2, #0x4b3
    3378: 528000c0     	mov	w0, #0x6                // =6
    337c: 9400112d     	bl	0x7830 <__android_log_print@plt>
    3380: aa1303e0     	mov	x0, x19
    3384: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    3388: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    338c: d50323bf     	autiasp
    3390: 14001130     	b	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    3394: aa0003f4     	mov	x20, x0
    3398: d29e7080     	mov	x0, #0xf384             // =62340
    339c: f2be0080     	movk	x0, #0xf004, lsl #16
    33a0: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    33a4: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    33a8: 9400110e     	bl	0x77e0 <__cfi_slowpath@plt>
    33ac: aa1403e0     	mov	x0, x20
    33b0: 94001124     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    33b4: 3607fda0     	tbz	w0, #0x0, 0x3368 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x60>
    33b8: 17fffff2     	b	0x3380 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x78>
    33bc: d503245f     	bti	c
    33c0: 91004000     	add	x0, x0, #0x10
    33c4: 14001127     	b	0x7860 <_ZN7android7RefBaseD2Ev@plt>
    33c8: d503233f     	paciasp
    33cc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    33d0: f9000bf3     	str	x19, [sp, #0x10]
    33d4: 910003fd     	mov	x29, sp
    33d8: aa0003f3     	mov	x19, x0
    33dc: 91004000     	add	x0, x0, #0x10
    33e0: 94001120     	bl	0x7860 <_ZN7android7RefBaseD2Ev@plt>
    33e4: aa1303e0     	mov	x0, x19
    33e8: f9400bf3     	ldr	x19, [sp, #0x10]
    33ec: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    33f0: d50323bf     	autiasp
    33f4: 140010e3     	b	0x7780 <_ZdlPv@plt>
    33f8: d503245f     	bti	c
    33fc: f9400008     	ldr	x8, [x0]
    3400: f85e8108     	ldur	x8, [x8, #-0x18]
    3404: 8b080008     	add	x8, x0, x8
    3408: 91004100     	add	x0, x8, #0x10
    340c: 14001115     	b	0x7860 <_ZN7android7RefBaseD2Ev@plt>
    3410: d503233f     	paciasp
    3414: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    3418: f9000bf3     	str	x19, [sp, #0x10]
    341c: 910003fd     	mov	x29, sp
    3420: f9400008     	ldr	x8, [x0]
    3424: f85e8108     	ldur	x8, [x8, #-0x18]
    3428: 8b080013     	add	x19, x0, x8
    342c: 91004260     	add	x0, x19, #0x10
    3430: 9400110c     	bl	0x7860 <_ZN7android7RefBaseD2Ev@plt>
    3434: aa1303e0     	mov	x0, x19
    3438: f9400bf3     	ldr	x19, [sp, #0x10]
    343c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    3440: d50323bf     	autiasp
    3444: 140010cf     	b	0x7780 <_ZdlPv@plt>

0000000000003448 <_ZN4QTEE19QTEEConnectorClient7recoverEv>:
    3448: d503233f     	paciasp
    344c: d102c3ff     	sub	sp, sp, #0xb0
    3450: a9057bfd     	stp	x29, x30, [sp, #0x50]
    3454: a9066ffc     	stp	x28, x27, [sp, #0x60]
    3458: a90767fa     	stp	x26, x25, [sp, #0x70]
    345c: a9085ff8     	stp	x24, x23, [sp, #0x80]
    3460: a90957f6     	stp	x22, x21, [sp, #0x90]
    3464: a90a4ff4     	stp	x20, x19, [sp, #0xa0]
    3468: 910143fd     	add	x29, sp, #0x50
    346c: d53bd048     	mrs	x8, TPIDR_EL0
    3470: f9000be8     	str	x8, [sp, #0x10]
    3474: f9401508     	ldr	x8, [x8, #0x28]
    3478: aa0003f4     	mov	x20, x0
    347c: aa0003f6     	mov	x22, x0
    3480: f81f83a8     	stur	x8, [x29, #-0x8]
    3484: f8410e93     	ldr	x19, [x20, #0x10]!
    3488: b4000293     	cbz	x19, 0x34d8 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x90>
    348c: f9400268     	ldr	x8, [x19]
    3490: f85e8108     	ldur	x8, [x8, #-0x18]
    3494: 8b080275     	add	x21, x19, x8
    3498: f94002a1     	ldr	x1, [x21]
    349c: b0000028     	adrp	x8, 0x8000
    34a0: 91022108     	add	x8, x8, #0x88
    34a4: cb080028     	sub	x8, x1, x8
    34a8: d101a108     	sub	x8, x8, #0x68
    34ac: 93c81508     	ror	x8, x8, #0x5
    34b0: f1003d1f     	cmp	x8, #0xf
    34b4: 540013e8     	b.hi	0x3730 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x2e8>
    34b8: 52800029     	mov	w9, #0x1                // =1
    34bc: 1ac82128     	lsl	w8, w9, w8
    34c0: 52908429     	mov	w9, #0x8421             // =33825
    34c4: 6a09011f     	tst	w8, w9
    34c8: 54001340     	b.eq	0x3730 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x2e8>
    34cc: aa1503e0     	mov	x0, x21
    34d0: aa1403e1     	mov	x1, x20
    34d4: 940010cb     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    34d8: f9400288     	ldr	x8, [x20]
    34dc: eb08027f     	cmp	x19, x8
    34e0: 54000040     	b.eq	0x34e8 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0xa0>
    34e4: 940010e3     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    34e8: aa1603f4     	mov	x20, x22
    34ec: f8408e93     	ldr	x19, [x20, #0x8]!
    34f0: f900069f     	str	xzr, [x20, #0x8]
    34f4: b4000293     	cbz	x19, 0x3544 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0xfc>
    34f8: f9400268     	ldr	x8, [x19]
    34fc: f85e8108     	ldur	x8, [x8, #-0x18]
    3500: 8b080275     	add	x21, x19, x8
    3504: f94002a1     	ldr	x1, [x21]
    3508: b0000028     	adrp	x8, 0x8000
    350c: 91022108     	add	x8, x8, #0x88
    3510: cb080028     	sub	x8, x1, x8
    3514: d101a108     	sub	x8, x8, #0x68
    3518: 93c81508     	ror	x8, x8, #0x5
    351c: f1003d1f     	cmp	x8, #0xf
    3520: 54001148     	b.hi	0x3748 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x300>
    3524: 52800029     	mov	w9, #0x1                // =1
    3528: 1ac82128     	lsl	w8, w9, w8
    352c: 52908429     	mov	w9, #0x8421             // =33825
    3530: 6a09011f     	tst	w8, w9
    3534: 540010a0     	b.eq	0x3748 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x300>
    3538: aa1503e0     	mov	x0, x21
    353c: aa1403e1     	mov	x1, x20
    3540: 940010b0     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3544: f90007f6     	str	x22, [sp, #0x8]
    3548: f9400288     	ldr	x8, [x20]
    354c: eb08027f     	cmp	x19, x8
    3550: 54000040     	b.eq	0x3558 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x110>
    3554: 940010c7     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    3558: 910083e8     	add	x8, sp, #0x20
    355c: 528eac37     	mov	w23, #0x7561            // =30049
    3560: 528cac93     	mov	w19, #0x6564            // =25956
    3564: 2a1f03fa     	mov	w26, wzr
    3568: 5280003b     	mov	w27, #0x1               // =1
    356c: 528001dc     	mov	w28, #0xe               // =14
    3570: 72ae8d97     	movk	w23, #0x746c, lsl #16
    3574: 72ac2cd3     	movk	w19, #0x6166, lsl #16
    3578: b2400118     	orr	x24, x8, #0x1
    357c: 52800039     	mov	w25, #0x1               // =1
    3580: f900029f     	str	xzr, [x20]
    3584: 14000008     	b	0x35a4 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x15c>
    3588: 52800020     	mov	w0, #0x1                // =1
    358c: 940010bd     	bl	0x7880 <sleep@plt>
    3590: 7100275f     	cmp	w26, #0x9
    3594: 1100075a     	add	w26, w26, #0x1
    3598: 1a9f27f9     	cset	w25, lo
    359c: 71002b5f     	cmp	w26, #0xa
    35a0: 54000aa0     	b.eq	0x36f4 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x2ac>
    35a4: 910063e8     	add	x8, sp, #0x18
    35a8: 910083e0     	add	x0, sp, #0x20
    35ac: 2a1f03e1     	mov	w1, wzr
    35b0: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    35b4: f9001bff     	str	xzr, [sp, #0x30]
    35b8: 390083fc     	strb	w28, [sp, #0x20]
    35bc: b8003317     	stur	w23, [x24, #0x3]
    35c0: b9000313     	str	w19, [x24]
    35c4: 3900a3ff     	strb	wzr, [sp, #0x28]
    35c8: 9400106a     	bl	0x7770 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector13tryGetServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    35cc: f9400296     	ldr	x22, [x20]
    35d0: b4000276     	cbz	x22, 0x361c <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x1d4>
    35d4: f94002c8     	ldr	x8, [x22]
    35d8: f85e8108     	ldur	x8, [x8, #-0x18]
    35dc: 8b0802d5     	add	x21, x22, x8
    35e0: f94002a1     	ldr	x1, [x21]
    35e4: b0000028     	adrp	x8, 0x8000
    35e8: 91022108     	add	x8, x8, #0x88
    35ec: cb080028     	sub	x8, x1, x8
    35f0: d101a108     	sub	x8, x8, #0x68
    35f4: 93c81508     	ror	x8, x8, #0x5
    35f8: f1003d1f     	cmp	x8, #0xf
    35fc: 54000528     	b.hi	0x36a0 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x258>
    3600: 1ac82368     	lsl	w8, w27, w8
    3604: 52908429     	mov	w9, #0x8421             // =33825
    3608: 6a09011f     	tst	w8, w9
    360c: 540004a0     	b.eq	0x36a0 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x258>
    3610: aa1503e0     	mov	x0, x21
    3614: aa1403e1     	mov	x1, x20
    3618: 9400107a     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    361c: f9400288     	ldr	x8, [x20]
    3620: eb0802df     	cmp	x22, x8
    3624: 54000040     	b.eq	0x362c <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x1e4>
    3628: 94001092     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    362c: f9400ff5     	ldr	x21, [sp, #0x18]
    3630: f9000295     	str	x21, [x20]
    3634: 394083e8     	ldrb	w8, [sp, #0x20]
    3638: f9000fff     	str	xzr, [sp, #0x18]
    363c: 36000088     	tbz	w8, #0x0, 0x364c <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x204>
    3640: f9401be0     	ldr	x0, [sp, #0x30]
    3644: 9400104f     	bl	0x7780 <_ZdlPv@plt>
    3648: f9400295     	ldr	x21, [x20]
    364c: b4fff9f5     	cbz	x21, 0x3588 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x140>
    3650: 6f00e400     	movi	v0.2d, #0000000000000000
    3654: f90023ff     	str	xzr, [sp, #0x40]
    3658: ad0103e0     	stp	q0, q0, [sp, #0x20]
    365c: f94002b6     	ldr	x22, [x21]
    3660: d29d2c00     	mov	x0, #0xe960             // =59744
    3664: f2b24420     	movk	x0, #0x9221, lsl #16
    3668: f2d7de40     	movk	x0, #0xbef2, lsl #32
    366c: f2e5c4c0     	movk	x0, #0x2e26, lsl #48
    3670: aa1603e1     	mov	x1, x22
    3674: 9400105b     	bl	0x77e0 <__cfi_slowpath@plt>
    3678: f9401ec9     	ldr	x9, [x22, #0x38]
    367c: 910083e8     	add	x8, sp, #0x20
    3680: aa1503e0     	mov	x0, x21
    3684: d63f0120     	blr	x9
    3688: b94023e8     	ldr	w8, [sp, #0x20]
    368c: 390103fb     	strb	w27, [sp, #0x40]
    3690: 34000148     	cbz	w8, 0x36b8 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x270>
    3694: 910083e0     	add	x0, sp, #0x20
    3698: 94001056     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    369c: 17ffffbb     	b	0x3588 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x140>
    36a0: d29ef500     	mov	x0, #0xf7a8             // =63400
    36a4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    36a8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    36ac: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    36b0: 9400104c     	bl	0x77e0 <__cfi_slowpath@plt>
    36b4: 17ffffd7     	b	0x3610 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x1c8>
    36b8: f94007f3     	ldr	x19, [sp, #0x8]
    36bc: 39415668     	ldrb	w8, [x19, #0x55]
    36c0: 34000168     	cbz	w8, 0x36ec <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x2a4>
    36c4: f9400261     	ldr	x1, [x19]
    36c8: b0000028     	adrp	x8, 0x8000
    36cc: 91012108     	add	x8, x8, #0x48
    36d0: 91004108     	add	x8, x8, #0x10
    36d4: eb08003f     	cmp	x1, x8
    36d8: 54000441     	b.ne	0x3760 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x318>
    36dc: aa1303e0     	mov	x0, x19
    36e0: 9400106c     	bl	0x7890 <_ZN4QTEE19QTEEConnectorClient6doLoadEv@plt>
    36e4: 12000008     	and	w8, w0, #0x1
    36e8: 39015668     	strb	w8, [x19, #0x55]
    36ec: 910083e0     	add	x0, sp, #0x20
    36f0: 94001040     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    36f4: f9400be8     	ldr	x8, [sp, #0x10]
    36f8: f9401508     	ldr	x8, [x8, #0x28]
    36fc: f85f83a9     	ldur	x9, [x29, #-0x8]
    3700: eb09011f     	cmp	x8, x9
    3704: 540003a1     	b.ne	0x3778 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x330>
    3708: 12000320     	and	w0, w25, #0x1
    370c: a94a4ff4     	ldp	x20, x19, [sp, #0xa0]
    3710: a94957f6     	ldp	x22, x21, [sp, #0x90]
    3714: a9485ff8     	ldp	x24, x23, [sp, #0x80]
    3718: a94767fa     	ldp	x26, x25, [sp, #0x70]
    371c: a9466ffc     	ldp	x28, x27, [sp, #0x60]
    3720: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    3724: 9102c3ff     	add	sp, sp, #0xb0
    3728: d50323bf     	autiasp
    372c: d65f03c0     	ret
    3730: d29ef500     	mov	x0, #0xf7a8             // =63400
    3734: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3738: f2ca35e0     	movk	x0, #0x51af, lsl #32
    373c: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3740: 94001028     	bl	0x77e0 <__cfi_slowpath@plt>
    3744: 17ffff62     	b	0x34cc <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x84>
    3748: d29ef500     	mov	x0, #0xf7a8             // =63400
    374c: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3750: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3754: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3758: 94001022     	bl	0x77e0 <__cfi_slowpath@plt>
    375c: 17ffff77     	b	0x3538 <_ZN4QTEE19QTEEConnectorClient7recoverEv+0xf0>
    3760: d29e7080     	mov	x0, #0xf384             // =62340
    3764: f2be0080     	movk	x0, #0xf004, lsl #16
    3768: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    376c: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    3770: 9400101c     	bl	0x77e0 <__cfi_slowpath@plt>
    3774: 17ffffda     	b	0x36dc <_ZN4QTEE19QTEEConnectorClient7recoverEv+0x294>
    3778: 94001026     	bl	0x7810 <__stack_chk_fail@plt>

000000000000377c <_ZN4QTEE19QTEEConnectorClient6doLoadEv>:
    377c: d503233f     	paciasp
    3780: d10383ff     	sub	sp, sp, #0xe0
    3784: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
    3788: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
    378c: a90c57f6     	stp	x22, x21, [sp, #0xc0]
    3790: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
    3794: 910283fd     	add	x29, sp, #0xa0
    3798: d53bd057     	mrs	x23, TPIDR_EL0
    379c: f94016e8     	ldr	x8, [x23, #0x28]
    37a0: 52b00009     	mov	w9, #-0x80000000        // =-2147483648
    37a4: aa0003f3     	mov	x19, x0
    37a8: f81f83a8     	stur	x8, [x29, #-0x8]
    37ac: b9000fe9     	str	w9, [sp, #0xc]
    37b0: f9400414     	ldr	x20, [x0, #0x8]
    37b4: b5000274     	cbnz	x20, 0x3800 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x84>
    37b8: f0ffffe1     	adrp	x1, 0x2000
    37bc: f0ffffe2     	adrp	x2, 0x2000
    37c0: f0ffffe3     	adrp	x3, 0x2000
    37c4: 91092021     	add	x1, x1, #0x248
    37c8: 910f3042     	add	x2, x2, #0x3cc
    37cc: 910b7063     	add	x3, x3, #0x2dc
    37d0: 528000c0     	mov	w0, #0x6                // =6
    37d4: 94001017     	bl	0x7830 <__android_log_print@plt>
    37d8: f9400261     	ldr	x1, [x19]
    37dc: b0000028     	adrp	x8, 0x8000
    37e0: 91012108     	add	x8, x8, #0x48
    37e4: 91004108     	add	x8, x8, #0x10
    37e8: eb08003f     	cmp	x1, x8
    37ec: 54000c01     	b.ne	0x396c <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x1f0>
    37f0: aa1303e0     	mov	x0, x19
    37f4: 94001013     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    37f8: 36000ae0     	tbz	w0, #0x0, 0x3954 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x1d8>
    37fc: f9400674     	ldr	x20, [x19, #0x8]
    3800: 6f00e400     	movi	v0.2d, #0000000000000000
    3804: 91008261     	add	x1, x19, #0x20
    3808: 910083e0     	add	x0, sp, #0x20
    380c: f9002bff     	str	xzr, [sp, #0x50]
    3810: ad0183e0     	stp	q0, q0, [sp, #0x30]
    3814: 94001023     	bl	0x78a0 <_ZN7android8hardware11hidl_stringC1ERKNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEE@plt>
    3818: 9100e261     	add	x1, x19, #0x38
    381c: 910043e0     	add	x0, sp, #0x10
    3820: 94001020     	bl	0x78a0 <_ZN7android8hardware11hidl_stringC1ERKNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEE@plt>
    3824: b0000028     	adrp	x8, 0x8000
    3828: 910c0108     	add	x8, x8, #0x300
    382c: 910033e9     	add	x9, sp, #0xc
    3830: d10103b8     	sub	x24, x29, #0x40
    3834: 91004108     	add	x8, x8, #0x10
    3838: b9405275     	ldr	w21, [x19, #0x50]
    383c: a93c27a8     	stp	x8, x9, [x29, #-0x40]
    3840: f81d03b3     	stur	x19, [x29, #-0x30]
    3844: f81e03b8     	stur	x24, [x29, #-0x20]
    3848: f9400296     	ldr	x22, [x20]
    384c: d29d2c00     	mov	x0, #0xe960             // =59744
    3850: f2b24420     	movk	x0, #0x9221, lsl #16
    3854: f2d7de40     	movk	x0, #0xbef2, lsl #32
    3858: f2e5c4c0     	movk	x0, #0x2e26, lsl #48
    385c: aa1603e1     	mov	x1, x22
    3860: 94000fe0     	bl	0x77e0 <__cfi_slowpath@plt>
    3864: f94036c9     	ldr	x9, [x22, #0x68]
    3868: 9100c3e8     	add	x8, sp, #0x30
    386c: 910083e1     	add	x1, sp, #0x20
    3870: 910043e2     	add	x2, sp, #0x10
    3874: d10103a4     	sub	x4, x29, #0x40
    3878: aa1403e0     	mov	x0, x20
    387c: 2a1503e3     	mov	w3, w21
    3880: d63f0120     	blr	x9
    3884: f85e03a0     	ldur	x0, [x29, #-0x20]
    3888: eb00031f     	cmp	x24, x0
    388c: 540000a0     	b.eq	0x38a0 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x124>
    3890: b40000e0     	cbz	x0, 0x38ac <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x130>
    3894: f9400008     	ldr	x8, [x0]
    3898: f9401508     	ldr	x8, [x8, #0x28]
    389c: 14000003     	b	0x38a8 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x12c>
    38a0: f9400008     	ldr	x8, [x0]
    38a4: f9401108     	ldr	x8, [x8, #0x20]
    38a8: d63f0100     	blr	x8
    38ac: 910043e0     	add	x0, sp, #0x10
    38b0: 94001000     	bl	0x78b0 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    38b4: 910083e0     	add	x0, sp, #0x20
    38b8: 94000ffe     	bl	0x78b0 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    38bc: b94033e8     	ldr	w8, [sp, #0x30]
    38c0: 52800029     	mov	w9, #0x1                // =1
    38c4: 390143e9     	strb	w9, [sp, #0x50]
    38c8: 34000148     	cbz	w8, 0x38f0 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x174>
    38cc: f0ffffe1     	adrp	x1, 0x2000
    38d0: f0ffffe2     	adrp	x2, 0x2000
    38d4: f0ffffe3     	adrp	x3, 0x2000
    38d8: 91092021     	add	x1, x1, #0x248
    38dc: 91126442     	add	x2, x2, #0x499
    38e0: 910b7063     	add	x3, x3, #0x2dc
    38e4: 528000c0     	mov	w0, #0x6                // =6
    38e8: 94000fd2     	bl	0x7830 <__android_log_print@plt>
    38ec: 1400000b     	b	0x3918 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x19c>
    38f0: b9400fe4     	ldr	w4, [sp, #0xc]
    38f4: 34000344     	cbz	w4, 0x395c <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x1e0>
    38f8: f0ffffe1     	adrp	x1, 0x2000
    38fc: f0ffffe2     	adrp	x2, 0x2000
    3900: f0ffffe3     	adrp	x3, 0x2000
    3904: 91092021     	add	x1, x1, #0x248
    3908: 910d6042     	add	x2, x2, #0x358
    390c: 910b7063     	add	x3, x3, #0x2dc
    3910: 528000c0     	mov	w0, #0x6                // =6
    3914: 94000fc7     	bl	0x7830 <__android_log_print@plt>
    3918: 2a1f03f3     	mov	w19, wzr
    391c: 9100c3e0     	add	x0, sp, #0x30
    3920: 94000fb4     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    3924: f94016e8     	ldr	x8, [x23, #0x28]
    3928: f85f83a9     	ldur	x9, [x29, #-0x8]
    392c: eb09011f     	cmp	x8, x9
    3930: 540002a1     	b.ne	0x3984 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x208>
    3934: 2a1303e0     	mov	w0, w19
    3938: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
    393c: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
    3940: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
    3944: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
    3948: 910383ff     	add	sp, sp, #0xe0
    394c: d50323bf     	autiasp
    3950: d65f03c0     	ret
    3954: 2a1f03f3     	mov	w19, wzr
    3958: 17fffff3     	b	0x3924 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x1a8>
    395c: f9400a68     	ldr	x8, [x19, #0x10]
    3960: b4fffcc8     	cbz	x8, 0x38f8 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x17c>
    3964: 52800033     	mov	w19, #0x1               // =1
    3968: 17ffffed     	b	0x391c <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x1a0>
    396c: d29e7080     	mov	x0, #0xf384             // =62340
    3970: f2be0080     	movk	x0, #0xf004, lsl #16
    3974: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    3978: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    397c: 94000f99     	bl	0x77e0 <__cfi_slowpath@plt>
    3980: 17ffff9c     	b	0x37f0 <_ZN4QTEE19QTEEConnectorClient6doLoadEv+0x74>
    3984: 94000fa3     	bl	0x7810 <__stack_chk_fail@plt>
    3988: d503245f     	bti	c
    398c: d65f03c0     	ret
    3990: d503245f     	bti	c
    3994: 14000f7b     	b	0x7780 <_ZdlPv@plt>
    3998: d503233f     	paciasp
    399c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    39a0: f9000bf3     	str	x19, [sp, #0x10]
    39a4: 910003fd     	mov	x29, sp
    39a8: aa0003f3     	mov	x19, x0
    39ac: 52800300     	mov	w0, #0x18               // =24
    39b0: 94000f78     	bl	0x7790 <_Znwm@plt>
    39b4: b0000028     	adrp	x8, 0x8000
    39b8: 910c0108     	add	x8, x8, #0x300
    39bc: 91004108     	add	x8, x8, #0x10
    39c0: f9000008     	str	x8, [x0]
    39c4: 3cc08260     	ldur	q0, [x19, #0x8]
    39c8: f9400bf3     	ldr	x19, [sp, #0x10]
    39cc: 3c808000     	stur	q0, [x0, #0x8]
    39d0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    39d4: d50323bf     	autiasp
    39d8: d65f03c0     	ret
    39dc: d503245f     	bti	c
    39e0: b0000028     	adrp	x8, 0x8000
    39e4: 910c0108     	add	x8, x8, #0x300
    39e8: 91004108     	add	x8, x8, #0x10
    39ec: f9000028     	str	x8, [x1]
    39f0: 3cc08000     	ldur	q0, [x0, #0x8]
    39f4: 3c808020     	stur	q0, [x1, #0x8]
    39f8: d65f03c0     	ret
    39fc: d503245f     	bti	c
    3a00: a940a809     	ldp	x9, x10, [x0, #0x8]
    3a04: b9400028     	ldr	w8, [x1]
    3a08: 3940004b     	ldrb	w11, [x2]
    3a0c: aa0303e1     	mov	x1, x3
    3a10: 91004140     	add	x0, x10, #0x10
    3a14: b9000128     	str	w8, [x9]
    3a18: 3901514b     	strb	w11, [x10, #0x54]
    3a1c: 14000fa9     	b	0x78c0 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_@plt>

0000000000003a20 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_>:
    3a20: d503233f     	paciasp
    3a24: d10103ff     	sub	sp, sp, #0x40
    3a28: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3a2c: a90257f6     	stp	x22, x21, [sp, #0x20]
    3a30: a9034ff4     	stp	x20, x19, [sp, #0x30]
    3a34: 910043fd     	add	x29, sp, #0x10
    3a38: f9400015     	ldr	x21, [x0]
    3a3c: f9400034     	ldr	x20, [x1]
    3a40: b0000036     	adrp	x22, 0x8000
    3a44: aa0003f3     	mov	x19, x0
    3a48: 910222d6     	add	x22, x22, #0x88
    3a4c: b4000234     	cbz	x20, 0x3a90 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x70>
    3a50: f9400288     	ldr	x8, [x20]
    3a54: f85e8108     	ldur	x8, [x8, #-0x18]
    3a58: 8b080280     	add	x0, x20, x8
    3a5c: f9400001     	ldr	x1, [x0]
    3a60: 52800028     	mov	w8, #0x1                // =1
    3a64: cb160029     	sub	x9, x1, x22
    3a68: d101a129     	sub	x9, x9, #0x68
    3a6c: 93c91529     	ror	x9, x9, #0x5
    3a70: f1003d3f     	cmp	x9, #0xf
    3a74: 1ac92108     	lsl	w8, w8, w9
    3a78: 52908429     	mov	w9, #0x8421             // =33825
    3a7c: 0a090108     	and	w8, w8, w9
    3a80: 7a409904     	ccmp	w8, #0x0, #0x4, ls
    3a84: 54000400     	b.eq	0x3b04 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0xe4>
    3a88: aa1303e1     	mov	x1, x19
    3a8c: 94000f4d     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    3a90: b4000235     	cbz	x21, 0x3ad4 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0xb4>
    3a94: f94002a8     	ldr	x8, [x21]
    3a98: f85e8108     	ldur	x8, [x8, #-0x18]
    3a9c: 8b0802a0     	add	x0, x21, x8
    3aa0: f9400001     	ldr	x1, [x0]
    3aa4: cb160028     	sub	x8, x1, x22
    3aa8: d101a108     	sub	x8, x8, #0x68
    3aac: 93c81508     	ror	x8, x8, #0x5
    3ab0: f1003d1f     	cmp	x8, #0xf
    3ab4: 54000388     	b.hi	0x3b24 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x104>
    3ab8: 52800029     	mov	w9, #0x1                // =1
    3abc: 1ac82128     	lsl	w8, w9, w8
    3ac0: 52908429     	mov	w9, #0x8421             // =33825
    3ac4: 6a09011f     	tst	w8, w9
    3ac8: 540002e0     	b.eq	0x3b24 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x104>
    3acc: aa1303e1     	mov	x1, x19
    3ad0: 94000f4c     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3ad4: f9400268     	ldr	x8, [x19]
    3ad8: eb0802bf     	cmp	x21, x8
    3adc: 54000040     	b.eq	0x3ae4 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0xc4>
    3ae0: 94000f64     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    3ae4: f9000274     	str	x20, [x19]
    3ae8: aa1303e0     	mov	x0, x19
    3aec: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    3af0: a94257f6     	ldp	x22, x21, [sp, #0x20]
    3af4: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    3af8: 910103ff     	add	sp, sp, #0x40
    3afc: d50323bf     	autiasp
    3b00: d65f03c0     	ret
    3b04: f90007e0     	str	x0, [sp, #0x8]
    3b08: d29ef500     	mov	x0, #0xf7a8             // =63400
    3b0c: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3b10: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3b14: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3b18: 94000f32     	bl	0x77e0 <__cfi_slowpath@plt>
    3b1c: f94007e0     	ldr	x0, [sp, #0x8]
    3b20: 17ffffda     	b	0x3a88 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x68>
    3b24: aa0003f6     	mov	x22, x0
    3b28: d29ef500     	mov	x0, #0xf7a8             // =63400
    3b2c: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3b30: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3b34: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3b38: 94000f2a     	bl	0x77e0 <__cfi_slowpath@plt>
    3b3c: aa1603e0     	mov	x0, x22
    3b40: 17ffffe3     	b	0x3acc <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0xac>
    3b44: d503233f     	paciasp
    3b48: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    3b4c: 910003fd     	mov	x29, sp
    3b50: 94000f04     	bl	0x7760 <abort@plt>

0000000000003b54 <_ZN4QTEE19QTEEConnectorClientD0Ev>:
    3b54: d503233f     	paciasp
    3b58: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    3b5c: f9000bf3     	str	x19, [sp, #0x10]
    3b60: 910003fd     	mov	x29, sp
    3b64: aa0003f3     	mov	x19, x0
    3b68: 94000f5a     	bl	0x78d0 <_ZN4QTEE19QTEEConnectorClientD2Ev@plt>
    3b6c: aa1303e0     	mov	x0, x19
    3b70: f9400bf3     	ldr	x19, [sp, #0x10]
    3b74: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    3b78: d50323bf     	autiasp
    3b7c: 14000f01     	b	0x7780 <_ZdlPv@plt>

0000000000003b80 <_ZN4QTEE19QTEEConnectorClientD2Ev>:
    3b80: d503233f     	paciasp
    3b84: d10203ff     	sub	sp, sp, #0x80
    3b88: a9047bfd     	stp	x29, x30, [sp, #0x40]
    3b8c: a9055ff8     	stp	x24, x23, [sp, #0x50]
    3b90: a90657f6     	stp	x22, x21, [sp, #0x60]
    3b94: a9074ff4     	stp	x20, x19, [sp, #0x70]
    3b98: 910103fd     	add	x29, sp, #0x40
    3b9c: d53bd057     	mrs	x23, TPIDR_EL0
    3ba0: b0000029     	adrp	x9, 0x8000
    3ba4: f94016e8     	ldr	x8, [x23, #0x28]
    3ba8: f9444929     	ldr	x9, [x9, #0x890]
    3bac: aa0003f4     	mov	x20, x0
    3bb0: f81f83a8     	stur	x8, [x29, #-0x8]
    3bb4: 91004129     	add	x9, x9, #0x10
    3bb8: f9000009     	str	x9, [x0]
    3bbc: 94000f49     	bl	0x78e0 <_ZN4QTEE19QTEEConnectorClient6unloadEv@plt>
    3bc0: aa1403f3     	mov	x19, x20
    3bc4: f8408e75     	ldr	x21, [x19, #0x8]!
    3bc8: b0000038     	adrp	x24, 0x8000
    3bcc: 91022318     	add	x24, x24, #0x88
    3bd0: b40006b5     	cbz	x21, 0x3ca4 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x124>
    3bd4: f9400e88     	ldr	x8, [x20, #0x18]
    3bd8: f90007e8     	str	x8, [sp, #0x8]
    3bdc: b4000228     	cbz	x8, 0x3c20 <_ZN4QTEE19QTEEConnectorClientD2Ev+0xa0>
    3be0: f9400109     	ldr	x9, [x8]
    3be4: f85e8129     	ldur	x9, [x9, #-0x18]
    3be8: 8b090100     	add	x0, x8, x9
    3bec: f9400001     	ldr	x1, [x0]
    3bf0: cb180028     	sub	x8, x1, x24
    3bf4: d101a108     	sub	x8, x8, #0x68
    3bf8: 93c81508     	ror	x8, x8, #0x5
    3bfc: f1003d1f     	cmp	x8, #0xf
    3c00: 54001168     	b.hi	0x3e2c <_ZN4QTEE19QTEEConnectorClientD2Ev+0x2ac>
    3c04: 52800029     	mov	w9, #0x1                // =1
    3c08: 1ac82128     	lsl	w8, w9, w8
    3c0c: 52908429     	mov	w9, #0x8421             // =33825
    3c10: 6a09011f     	tst	w8, w9
    3c14: 540010c0     	b.eq	0x3e2c <_ZN4QTEE19QTEEConnectorClientD2Ev+0x2ac>
    3c18: 910023e1     	add	x1, sp, #0x8
    3c1c: 94000ee9     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    3c20: f94002b6     	ldr	x22, [x21]
    3c24: d29d2c00     	mov	x0, #0xe960             // =59744
    3c28: f2b24420     	movk	x0, #0x9221, lsl #16
    3c2c: f2d7de40     	movk	x0, #0xbef2, lsl #32
    3c30: f2e5c4c0     	movk	x0, #0x2e26, lsl #48
    3c34: aa1603e1     	mov	x1, x22
    3c38: 94000eea     	bl	0x77e0 <__cfi_slowpath@plt>
    3c3c: f9402ac9     	ldr	x9, [x22, #0x50]
    3c40: 910043e8     	add	x8, sp, #0x10
    3c44: 910023e1     	add	x1, sp, #0x8
    3c48: aa1503e0     	mov	x0, x21
    3c4c: d63f0120     	blr	x9
    3c50: 910043e0     	add	x0, sp, #0x10
    3c54: 94000ee7     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    3c58: f94007e8     	ldr	x8, [sp, #0x8]
    3c5c: b4000248     	cbz	x8, 0x3ca4 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x124>
    3c60: f9400109     	ldr	x9, [x8]
    3c64: f85e8129     	ldur	x9, [x9, #-0x18]
    3c68: 8b090115     	add	x21, x8, x9
    3c6c: f94002a1     	ldr	x1, [x21]
    3c70: cb180028     	sub	x8, x1, x24
    3c74: d101a108     	sub	x8, x8, #0x68
    3c78: 93c81508     	ror	x8, x8, #0x5
    3c7c: f1003d1f     	cmp	x8, #0xf
    3c80: 54000e68     	b.hi	0x3e4c <_ZN4QTEE19QTEEConnectorClientD2Ev+0x2cc>
    3c84: 52800029     	mov	w9, #0x1                // =1
    3c88: 1ac82128     	lsl	w8, w9, w8
    3c8c: 52908429     	mov	w9, #0x8421             // =33825
    3c90: 6a09011f     	tst	w8, w9
    3c94: 54000dc0     	b.eq	0x3e4c <_ZN4QTEE19QTEEConnectorClientD2Ev+0x2cc>
    3c98: 910023e1     	add	x1, sp, #0x8
    3c9c: aa1503e0     	mov	x0, x21
    3ca0: 94000ed8     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3ca4: 91016280     	add	x0, x20, #0x58
    3ca8: 94000f12     	bl	0x78f0 <_ZNSt3__15mutexD1Ev@plt>
    3cac: 3940e288     	ldrb	w8, [x20, #0x38]
    3cb0: 36000068     	tbz	w8, #0x0, 0x3cbc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x13c>
    3cb4: f9402680     	ldr	x0, [x20, #0x48]
    3cb8: 94000eb2     	bl	0x7780 <_ZdlPv@plt>
    3cbc: 39408288     	ldrb	w8, [x20, #0x20]
    3cc0: 36000068     	tbz	w8, #0x0, 0x3ccc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x14c>
    3cc4: f9401a80     	ldr	x0, [x20, #0x30]
    3cc8: 94000eae     	bl	0x7780 <_ZdlPv@plt>
    3ccc: aa1403f5     	mov	x21, x20
    3cd0: f8418ea8     	ldr	x8, [x21, #0x18]!
    3cd4: b4000228     	cbz	x8, 0x3d18 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x198>
    3cd8: f9400109     	ldr	x9, [x8]
    3cdc: f85e8129     	ldur	x9, [x9, #-0x18]
    3ce0: 8b090100     	add	x0, x8, x9
    3ce4: f9400001     	ldr	x1, [x0]
    3ce8: cb180028     	sub	x8, x1, x24
    3cec: d101a108     	sub	x8, x8, #0x68
    3cf0: 93c81508     	ror	x8, x8, #0x5
    3cf4: f1003d1f     	cmp	x8, #0xf
    3cf8: 54000728     	b.hi	0x3ddc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x25c>
    3cfc: 52800029     	mov	w9, #0x1                // =1
    3d00: 1ac82128     	lsl	w8, w9, w8
    3d04: 52908429     	mov	w9, #0x8421             // =33825
    3d08: 6a09011f     	tst	w8, w9
    3d0c: 54000680     	b.eq	0x3ddc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x25c>
    3d10: aa1503e1     	mov	x1, x21
    3d14: 94000ebb     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3d18: f8410e88     	ldr	x8, [x20, #0x10]!
    3d1c: b4000248     	cbz	x8, 0x3d64 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x1e4>
    3d20: f9400109     	ldr	x9, [x8]
    3d24: f85e8129     	ldur	x9, [x9, #-0x18]
    3d28: 8b090115     	add	x21, x8, x9
    3d2c: f94002a1     	ldr	x1, [x21]
    3d30: cb180028     	sub	x8, x1, x24
    3d34: d101a108     	sub	x8, x8, #0x68
    3d38: 93c81508     	ror	x8, x8, #0x5
    3d3c: f1003d1f     	cmp	x8, #0xf
    3d40: 540005e8     	b.hi	0x3dfc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x27c>
    3d44: 52800029     	mov	w9, #0x1                // =1
    3d48: 1ac82128     	lsl	w8, w9, w8
    3d4c: 52908429     	mov	w9, #0x8421             // =33825
    3d50: 6a09011f     	tst	w8, w9
    3d54: 54000540     	b.eq	0x3dfc <_ZN4QTEE19QTEEConnectorClientD2Ev+0x27c>
    3d58: aa1503e0     	mov	x0, x21
    3d5c: aa1403e1     	mov	x1, x20
    3d60: 94000ea8     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3d64: f9400268     	ldr	x8, [x19]
    3d68: b4000248     	cbz	x8, 0x3db0 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x230>
    3d6c: f9400109     	ldr	x9, [x8]
    3d70: f85e8129     	ldur	x9, [x9, #-0x18]
    3d74: 8b090114     	add	x20, x8, x9
    3d78: f9400281     	ldr	x1, [x20]
    3d7c: cb180028     	sub	x8, x1, x24
    3d80: d101a108     	sub	x8, x8, #0x68
    3d84: 93c81508     	ror	x8, x8, #0x5
    3d88: f1003d1f     	cmp	x8, #0xf
    3d8c: 54000448     	b.hi	0x3e14 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x294>
    3d90: 52800029     	mov	w9, #0x1                // =1
    3d94: 1ac82128     	lsl	w8, w9, w8
    3d98: 52908429     	mov	w9, #0x8421             // =33825
    3d9c: 6a09011f     	tst	w8, w9
    3da0: 540003a0     	b.eq	0x3e14 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x294>
    3da4: aa1403e0     	mov	x0, x20
    3da8: aa1303e1     	mov	x1, x19
    3dac: 94000e95     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3db0: f94016e8     	ldr	x8, [x23, #0x28]
    3db4: f85f83a9     	ldur	x9, [x29, #-0x8]
    3db8: eb09011f     	cmp	x8, x9
    3dbc: 54000541     	b.ne	0x3e64 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x2e4>
    3dc0: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    3dc4: a94657f6     	ldp	x22, x21, [sp, #0x60]
    3dc8: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    3dcc: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    3dd0: 910203ff     	add	sp, sp, #0x80
    3dd4: d50323bf     	autiasp
    3dd8: d65f03c0     	ret
    3ddc: aa0003f6     	mov	x22, x0
    3de0: d29ef500     	mov	x0, #0xf7a8             // =63400
    3de4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3de8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3dec: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3df0: 94000e7c     	bl	0x77e0 <__cfi_slowpath@plt>
    3df4: aa1603e0     	mov	x0, x22
    3df8: 17ffffc6     	b	0x3d10 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x190>
    3dfc: d29ef500     	mov	x0, #0xf7a8             // =63400
    3e00: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3e04: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3e08: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3e0c: 94000e75     	bl	0x77e0 <__cfi_slowpath@plt>
    3e10: 17ffffd2     	b	0x3d58 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x1d8>
    3e14: d29ef500     	mov	x0, #0xf7a8             // =63400
    3e18: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3e1c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3e20: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3e24: 94000e6f     	bl	0x77e0 <__cfi_slowpath@plt>
    3e28: 17ffffdf     	b	0x3da4 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x224>
    3e2c: aa0003f6     	mov	x22, x0
    3e30: d29ef500     	mov	x0, #0xf7a8             // =63400
    3e34: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3e38: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3e3c: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3e40: 94000e68     	bl	0x77e0 <__cfi_slowpath@plt>
    3e44: aa1603e0     	mov	x0, x22
    3e48: 17ffff74     	b	0x3c18 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x98>
    3e4c: d29ef500     	mov	x0, #0xf7a8             // =63400
    3e50: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3e54: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3e58: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3e5c: 94000e61     	bl	0x77e0 <__cfi_slowpath@plt>
    3e60: 17ffff8e     	b	0x3c98 <_ZN4QTEE19QTEEConnectorClientD2Ev+0x118>
    3e64: 94000e6b     	bl	0x7810 <__stack_chk_fail@plt>

0000000000003e68 <_ZN4QTEE19QTEEConnectorClient6unloadEv>:
    3e68: d503233f     	paciasp
    3e6c: d101c3ff     	sub	sp, sp, #0x70
    3e70: a9037bfd     	stp	x29, x30, [sp, #0x30]
    3e74: a9045ff8     	stp	x24, x23, [sp, #0x40]
    3e78: a90557f6     	stp	x22, x21, [sp, #0x50]
    3e7c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    3e80: 9100c3fd     	add	x29, sp, #0x30
    3e84: d53bd058     	mrs	x24, TPIDR_EL0
    3e88: f9401708     	ldr	x8, [x24, #0x28]
    3e8c: 91016013     	add	x19, x0, #0x58
    3e90: aa0003f5     	mov	x21, x0
    3e94: aa1303e0     	mov	x0, x19
    3e98: f81f83a8     	stur	x8, [x29, #-0x8]
    3e9c: 94000e61     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    3ea0: aa1503f4     	mov	x20, x21
    3ea4: f8410e96     	ldr	x22, [x20, #0x10]!
    3ea8: 3901169f     	strb	wzr, [x20, #0x45]
    3eac: b40007f6     	cbz	x22, 0x3fa8 <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x140>
    3eb0: 6f00e400     	movi	v0.2d, #0000000000000000
    3eb4: f90013ff     	str	xzr, [sp, #0x20]
    3eb8: ad0003e0     	stp	q0, q0, [sp]
    3ebc: f94002d7     	ldr	x23, [x22]
    3ec0: d2921d40     	mov	x0, #0x90ea             // =37098
    3ec4: f2abce60     	movk	x0, #0x5e73, lsl #16
    3ec8: f2db3c80     	movk	x0, #0xd9e4, lsl #32
    3ecc: f2e6d9e0     	movk	x0, #0x36cf, lsl #48
    3ed0: aa1703e1     	mov	x1, x23
    3ed4: 94000e43     	bl	0x77e0 <__cfi_slowpath@plt>
    3ed8: f94036e9     	ldr	x9, [x23, #0x68]
    3edc: 910003e8     	mov	x8, sp
    3ee0: aa1603e0     	mov	x0, x22
    3ee4: d63f0120     	blr	x9
    3ee8: b94003e8     	ldr	w8, [sp]
    3eec: 52800029     	mov	w9, #0x1                // =1
    3ef0: 390083e9     	strb	w9, [sp, #0x20]
    3ef4: 34000228     	cbz	w8, 0x3f38 <_ZN4QTEE19QTEEConnectorClient6unloadEv+0xd0>
    3ef8: f0ffffe1     	adrp	x1, 0x2000
    3efc: f0ffffe2     	adrp	x2, 0x2000
    3f00: f0ffffe3     	adrp	x3, 0x2000
    3f04: 91092021     	add	x1, x1, #0x248
    3f08: 91126442     	add	x2, x2, #0x499
    3f0c: 9110fc63     	add	x3, x3, #0x43f
    3f10: 528000c0     	mov	w0, #0x6                // =6
    3f14: 94000e47     	bl	0x7830 <__android_log_print@plt>
    3f18: f94002a1     	ldr	x1, [x21]
    3f1c: b0000028     	adrp	x8, 0x8000
    3f20: 91012108     	add	x8, x8, #0x48
    3f24: 91004108     	add	x8, x8, #0x10
    3f28: eb08003f     	cmp	x1, x8
    3f2c: 54000641     	b.ne	0x3ff4 <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x18c>
    3f30: aa1503e0     	mov	x0, x21
    3f34: 94000e43     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    3f38: f9400296     	ldr	x22, [x20]
    3f3c: b4000296     	cbz	x22, 0x3f8c <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x124>
    3f40: f94002c8     	ldr	x8, [x22]
    3f44: f85e8108     	ldur	x8, [x8, #-0x18]
    3f48: 8b0802d5     	add	x21, x22, x8
    3f4c: f94002a1     	ldr	x1, [x21]
    3f50: b0000028     	adrp	x8, 0x8000
    3f54: 91022108     	add	x8, x8, #0x88
    3f58: cb080028     	sub	x8, x1, x8
    3f5c: d101a108     	sub	x8, x8, #0x68
    3f60: 93c81508     	ror	x8, x8, #0x5
    3f64: f1003d1f     	cmp	x8, #0xf
    3f68: 540003a8     	b.hi	0x3fdc <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x174>
    3f6c: 52800029     	mov	w9, #0x1                // =1
    3f70: 1ac82128     	lsl	w8, w9, w8
    3f74: 52908429     	mov	w9, #0x8421             // =33825
    3f78: 6a09011f     	tst	w8, w9
    3f7c: 54000300     	b.eq	0x3fdc <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x174>
    3f80: aa1503e0     	mov	x0, x21
    3f84: aa1403e1     	mov	x1, x20
    3f88: 94000e1e     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3f8c: f9400288     	ldr	x8, [x20]
    3f90: eb0802df     	cmp	x22, x8
    3f94: 54000040     	b.eq	0x3f9c <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x134>
    3f98: 94000e36     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    3f9c: 910003e0     	mov	x0, sp
    3fa0: f900029f     	str	xzr, [x20]
    3fa4: 94000e13     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    3fa8: aa1303e0     	mov	x0, x19
    3fac: 94000e29     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    3fb0: f9401708     	ldr	x8, [x24, #0x28]
    3fb4: f85f83a9     	ldur	x9, [x29, #-0x8]
    3fb8: eb09011f     	cmp	x8, x9
    3fbc: 54000281     	b.ne	0x400c <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x1a4>
    3fc0: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    3fc4: a94557f6     	ldp	x22, x21, [sp, #0x50]
    3fc8: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    3fcc: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    3fd0: 9101c3ff     	add	sp, sp, #0x70
    3fd4: d50323bf     	autiasp
    3fd8: d65f03c0     	ret
    3fdc: d29ef500     	mov	x0, #0xf7a8             // =63400
    3fe0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    3fe4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    3fe8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    3fec: 94000dfd     	bl	0x77e0 <__cfi_slowpath@plt>
    3ff0: 17ffffe4     	b	0x3f80 <_ZN4QTEE19QTEEConnectorClient6unloadEv+0x118>
    3ff4: d29e7080     	mov	x0, #0xf384             // =62340
    3ff8: f2be0080     	movk	x0, #0xf004, lsl #16
    3ffc: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    4000: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    4004: 94000df7     	bl	0x77e0 <__cfi_slowpath@plt>
    4008: 17ffffca     	b	0x3f30 <_ZN4QTEE19QTEEConnectorClient6unloadEv+0xc8>
    400c: 94000e01     	bl	0x7810 <__stack_chk_fail@plt>

0000000000004010 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifierC1ERS0_>:
    4010: d503233f     	paciasp
    4014: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    4018: a9014ff4     	stp	x20, x19, [sp, #0x10]
    401c: 910003fd     	mov	x29, sp
    4020: aa0003f4     	mov	x20, x0
    4024: 91004000     	add	x0, x0, #0x10
    4028: aa0103f3     	mov	x19, x1
    402c: 94000ddd     	bl	0x77a0 <_ZN7android7RefBaseC2Ev@plt>
    4030: 90000028     	adrp	x8, 0x8000
    4034: f9444d08     	ldr	x8, [x8, #0x898]
    4038: 91006109     	add	x9, x8, #0x18
    403c: 9101a108     	add	x8, x8, #0x68
    4040: a900a293     	stp	x19, x8, [x20, #0x8]
    4044: f9000289     	str	x9, [x20]
    4048: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    404c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    4050: d50323bf     	autiasp
    4054: d65f03c0     	ret

0000000000004058 <_ZN4QTEE19QTEEConnectorClient4loadEv>:
    4058: d503233f     	paciasp
    405c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    4060: f9000bf5     	str	x21, [sp, #0x10]
    4064: a9024ff4     	stp	x20, x19, [sp, #0x20]
    4068: 910003fd     	mov	x29, sp
    406c: 91016013     	add	x19, x0, #0x58
    4070: aa0003f4     	mov	x20, x0
    4074: aa1303e0     	mov	x0, x19
    4078: 94000dea     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    407c: f9400281     	ldr	x1, [x20]
    4080: 90000028     	adrp	x8, 0x8000
    4084: 91012108     	add	x8, x8, #0x48
    4088: 91004108     	add	x8, x8, #0x10
    408c: eb08003f     	cmp	x1, x8
    4090: 540001a1     	b.ne	0x40c4 <_ZN4QTEE19QTEEConnectorClient4loadEv+0x6c>
    4094: aa1403e0     	mov	x0, x20
    4098: 94000dfe     	bl	0x7890 <_ZN4QTEE19QTEEConnectorClient6doLoadEv@plt>
    409c: 12000015     	and	w21, w0, #0x1
    40a0: aa1303e0     	mov	x0, x19
    40a4: 39015695     	strb	w21, [x20, #0x55]
    40a8: 94000dea     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    40ac: 2a1503e0     	mov	w0, w21
    40b0: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    40b4: f9400bf5     	ldr	x21, [sp, #0x10]
    40b8: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    40bc: d50323bf     	autiasp
    40c0: d65f03c0     	ret
    40c4: d29e7080     	mov	x0, #0xf384             // =62340
    40c8: f2be0080     	movk	x0, #0xf004, lsl #16
    40cc: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    40d0: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    40d4: 94000dc3     	bl	0x77e0 <__cfi_slowpath@plt>
    40d8: 17ffffef     	b	0x4094 <_ZN4QTEE19QTEEConnectorClient4loadEv+0x3c>

00000000000040dc <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj>:
    40dc: d503233f     	paciasp
    40e0: d10383ff     	sub	sp, sp, #0xe0
    40e4: a9097bfd     	stp	x29, x30, [sp, #0x90]
    40e8: a90a67fa     	stp	x26, x25, [sp, #0xa0]
    40ec: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
    40f0: a90c57f6     	stp	x22, x21, [sp, #0xc0]
    40f4: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
    40f8: 910243fd     	add	x29, sp, #0x90
    40fc: d53bd05a     	mrs	x26, TPIDR_EL0
    4100: f9401748     	ldr	x8, [x26, #0x28]
    4104: 91016013     	add	x19, x0, #0x58
    4108: aa0003f4     	mov	x20, x0
    410c: aa1303e0     	mov	x0, x19
    4110: 2a0403f5     	mov	w21, w4
    4114: aa0303f8     	mov	x24, x3
    4118: 2a0203f6     	mov	w22, w2
    411c: aa0103f7     	mov	x23, x1
    4120: f81f83a8     	stur	x8, [x29, #-0x8]
    4124: f90007e3     	str	x3, [sp, #0x8]
    4128: b90007e4     	str	w4, [sp, #0x4]
    412c: 94000dbd     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    4130: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    4134: b90003e8     	str	w8, [sp]
    4138: f9400688     	ldr	x8, [x20, #0x8]
    413c: b5000248     	cbnz	x8, 0x4184 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0xa8>
    4140: d0ffffe1     	adrp	x1, 0x2000
    4144: d0ffffe2     	adrp	x2, 0x2000
    4148: d0ffffe3     	adrp	x3, 0x2000
    414c: 91092021     	add	x1, x1, #0x248
    4150: 910f3042     	add	x2, x2, #0x3cc
    4154: 9110cc63     	add	x3, x3, #0x433
    4158: 528000c0     	mov	w0, #0x6                // =6
    415c: 94000db5     	bl	0x7830 <__android_log_print@plt>
    4160: f9400281     	ldr	x1, [x20]
    4164: 90000028     	adrp	x8, 0x8000
    4168: 91012108     	add	x8, x8, #0x48
    416c: 91004108     	add	x8, x8, #0x10
    4170: eb08003f     	cmp	x1, x8
    4174: 54001301     	b.ne	0x43d4 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2f8>
    4178: aa1403e0     	mov	x0, x20
    417c: 94000db1     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    4180: 36000c00     	tbz	w0, #0x0, 0x4300 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x224>
    4184: f9400a88     	ldr	x8, [x20, #0x10]
    4188: b40008c8     	cbz	x8, 0x42a0 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x1c4>
    418c: 340009f5     	cbz	w21, 0x42c8 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x1ec>
    4190: 340009d6     	cbz	w22, 0x42c8 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x1ec>
    4194: b40009b7     	cbz	x23, 0x42c8 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x1ec>
    4198: b4000998     	cbz	x24, 0x42c8 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x1ec>
    419c: 2a1603f8     	mov	w24, w22
    41a0: aa1803e0     	mov	x0, x24
    41a4: 94000d7b     	bl	0x7790 <_Znwm@plt>
    41a8: aa1703e1     	mov	x1, x23
    41ac: aa1803e2     	mov	x2, x24
    41b0: aa0003f5     	mov	x21, x0
    41b4: 94000dd3     	bl	0x7900 <memcpy@plt>
    41b8: 6f00e400     	movi	v0.2d, #0000000000000000
    41bc: f90023ff     	str	xzr, [sp, #0x40]
    41c0: ad0103e0     	stp	q0, q0, [sp, #0x20]
    41c4: f9400a97     	ldr	x23, [x20, #0x10]
    41c8: 52800028     	mov	w8, #0x1                // =1
    41cc: aa1803e0     	mov	x0, x24
    41d0: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    41d4: b9001bf6     	str	w22, [sp, #0x18]
    41d8: 390073e8     	strb	w8, [sp, #0x1c]
    41dc: 94000dcd     	bl	0x7910 <_Znam@plt>
    41e0: 2a1f03e1     	mov	w1, wzr
    41e4: aa1803e2     	mov	x2, x24
    41e8: aa0003f9     	mov	x25, x0
    41ec: 94000dcd     	bl	0x7920 <memset@plt>
    41f0: 394002a8     	ldrb	w8, [x21]
    41f4: 710006df     	cmp	w22, #0x1
    41f8: f9000bf9     	str	x25, [sp, #0x10]
    41fc: 39000328     	strb	w8, [x25]
    4200: 54000100     	b.eq	0x4220 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x144>
    4204: 52800028     	mov	w8, #0x1                // =1
    4208: f9400be9     	ldr	x9, [sp, #0x10]
    420c: 38686aaa     	ldrb	w10, [x21, x8]
    4210: 3828692a     	strb	w10, [x9, x8]
    4214: 91000508     	add	x8, x8, #0x1
    4218: eb08031f     	cmp	x24, x8
    421c: 54ffff61     	b.ne	0x4208 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x12c>
    4220: 90000028     	adrp	x8, 0x8000
    4224: 910e4108     	add	x8, x8, #0x390
    4228: 910003e9     	mov	x9, sp
    422c: 910013ea     	add	x10, sp, #0x4
    4230: 910023eb     	add	x11, sp, #0x8
    4234: d10103b9     	sub	x25, x29, #0x40
    4238: 91004108     	add	x8, x8, #0x10
    423c: a93d2faa     	stp	x10, x11, [x29, #-0x30]
    4240: a93c27a8     	stp	x8, x9, [x29, #-0x40]
    4244: f81e03b9     	stur	x25, [x29, #-0x20]
    4248: f94002f8     	ldr	x24, [x23]
    424c: d2921d40     	mov	x0, #0x90ea             // =37098
    4250: b94007f6     	ldr	w22, [sp, #0x4]
    4254: f2abce60     	movk	x0, #0x5e73, lsl #16
    4258: f2db3c80     	movk	x0, #0xd9e4, lsl #32
    425c: f2e6d9e0     	movk	x0, #0x36cf, lsl #48
    4260: aa1803e1     	mov	x1, x24
    4264: 94000d5f     	bl	0x77e0 <__cfi_slowpath@plt>
    4268: f9403b09     	ldr	x9, [x24, #0x70]
    426c: 910083e8     	add	x8, sp, #0x20
    4270: 910043e1     	add	x1, sp, #0x10
    4274: d10103a3     	sub	x3, x29, #0x40
    4278: aa1703e0     	mov	x0, x23
    427c: 2a1603e2     	mov	w2, w22
    4280: d63f0120     	blr	x9
    4284: f85e03a0     	ldur	x0, [x29, #-0x20]
    4288: eb00033f     	cmp	x25, x0
    428c: 540003e0     	b.eq	0x4308 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x22c>
    4290: b4000420     	cbz	x0, 0x4314 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x238>
    4294: f9400008     	ldr	x8, [x0]
    4298: f9401508     	ldr	x8, [x8, #0x28]
    429c: 1400001d     	b	0x4310 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x234>
    42a0: d0ffffe1     	adrp	x1, 0x2000
    42a4: d0ffffe2     	adrp	x2, 0x2000
    42a8: d0ffffe3     	adrp	x3, 0x2000
    42ac: 91092021     	add	x1, x1, #0x248
    42b0: 91111842     	add	x2, x2, #0x446
    42b4: 9110cc63     	add	x3, x3, #0x433
    42b8: 528000c0     	mov	w0, #0x6                // =6
    42bc: 94000d5d     	bl	0x7830 <__android_log_print@plt>
    42c0: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    42c4: 14000035     	b	0x4398 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2bc>
    42c8: d0ffffe1     	adrp	x1, 0x2000
    42cc: d0ffffe2     	adrp	x2, 0x2000
    42d0: d0ffffe3     	adrp	x3, 0x2000
    42d4: 91092021     	add	x1, x1, #0x248
    42d8: 910fac42     	add	x2, x2, #0x3eb
    42dc: 9110cc63     	add	x3, x3, #0x433
    42e0: 528000c0     	mov	w0, #0x6                // =6
    42e4: aa1703e4     	mov	x4, x23
    42e8: aa1803e5     	mov	x5, x24
    42ec: 2a1603e6     	mov	w6, w22
    42f0: 2a1503e7     	mov	w7, w21
    42f4: 94000d4f     	bl	0x7830 <__android_log_print@plt>
    42f8: 128002b4     	mov	w20, #-0x16             // =-22
    42fc: 14000027     	b	0x4398 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2bc>
    4300: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    4304: 14000025     	b	0x4398 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2bc>
    4308: f9400008     	ldr	x8, [x0]
    430c: f9401108     	ldr	x8, [x8, #0x20]
    4310: d63f0100     	blr	x8
    4314: 394073e8     	ldrb	w8, [sp, #0x1c]
    4318: 34000088     	cbz	w8, 0x4328 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x24c>
    431c: f9400be0     	ldr	x0, [sp, #0x10]
    4320: b4000040     	cbz	x0, 0x4328 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x24c>
    4324: 94000d83     	bl	0x7930 <_ZdaPv@plt>
    4328: b94023e8     	ldr	w8, [sp, #0x20]
    432c: 52800029     	mov	w9, #0x1                // =1
    4330: 390103e9     	strb	w9, [sp, #0x40]
    4334: 34000288     	cbz	w8, 0x4384 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2a8>
    4338: d0ffffe1     	adrp	x1, 0x2000
    433c: d0ffffe2     	adrp	x2, 0x2000
    4340: d0ffffe3     	adrp	x3, 0x2000
    4344: 91092021     	add	x1, x1, #0x248
    4348: 91126442     	add	x2, x2, #0x499
    434c: 9110cc63     	add	x3, x3, #0x433
    4350: 528000c0     	mov	w0, #0x6                // =6
    4354: 94000d37     	bl	0x7830 <__android_log_print@plt>
    4358: f9400281     	ldr	x1, [x20]
    435c: 90000028     	adrp	x8, 0x8000
    4360: 91012108     	add	x8, x8, #0x48
    4364: 91004108     	add	x8, x8, #0x10
    4368: eb08003f     	cmp	x1, x8
    436c: 54000401     	b.ne	0x43ec <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x310>
    4370: aa1403e0     	mov	x0, x20
    4374: 94000d33     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    4378: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    437c: b90003f4     	str	w20, [sp]
    4380: 14000002     	b	0x4388 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x2ac>
    4384: b94003f4     	ldr	w20, [sp]
    4388: 910083e0     	add	x0, sp, #0x20
    438c: 94000d19     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    4390: aa1503e0     	mov	x0, x21
    4394: 94000cfb     	bl	0x7780 <_ZdlPv@plt>
    4398: aa1303e0     	mov	x0, x19
    439c: 94000d2d     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    43a0: f9401748     	ldr	x8, [x26, #0x28]
    43a4: f85f83a9     	ldur	x9, [x29, #-0x8]
    43a8: eb09011f     	cmp	x8, x9
    43ac: 540002c1     	b.ne	0x4404 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x328>
    43b0: 2a1403e0     	mov	w0, w20
    43b4: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
    43b8: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
    43bc: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
    43c0: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
    43c4: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    43c8: 910383ff     	add	sp, sp, #0xe0
    43cc: d50323bf     	autiasp
    43d0: d65f03c0     	ret
    43d4: d29e7080     	mov	x0, #0xf384             // =62340
    43d8: f2be0080     	movk	x0, #0xf004, lsl #16
    43dc: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    43e0: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    43e4: 94000cff     	bl	0x77e0 <__cfi_slowpath@plt>
    43e8: 17ffff64     	b	0x4178 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x9c>
    43ec: d29e7080     	mov	x0, #0xf384             // =62340
    43f0: f2be0080     	movk	x0, #0xf004, lsl #16
    43f4: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    43f8: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    43fc: 94000cf9     	bl	0x77e0 <__cfi_slowpath@plt>
    4400: 17ffffdc     	b	0x4370 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x294>
    4404: 94000d03     	bl	0x7810 <__stack_chk_fail@plt>
    4408: d503233f     	paciasp
    440c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    4410: f9000bf3     	str	x19, [sp, #0x10]
    4414: 910003fd     	mov	x29, sp
    4418: aa0003f3     	mov	x19, x0
    441c: 52800400     	mov	w0, #0x20               // =32
    4420: 94000cdc     	bl	0x7790 <_Znwm@plt>
    4424: 90000028     	adrp	x8, 0x8000
    4428: 910e4108     	add	x8, x8, #0x390
    442c: 91004108     	add	x8, x8, #0x10
    4430: f9000008     	str	x8, [x0]
    4434: 3cc08260     	ldur	q0, [x19, #0x8]
    4438: f9400e68     	ldr	x8, [x19, #0x18]
    443c: f9400bf3     	ldr	x19, [sp, #0x10]
    4440: 3c808000     	stur	q0, [x0, #0x8]
    4444: f9000c08     	str	x8, [x0, #0x18]
    4448: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    444c: d50323bf     	autiasp
    4450: d65f03c0     	ret
    4454: d503245f     	bti	c
    4458: 90000028     	adrp	x8, 0x8000
    445c: 910e4108     	add	x8, x8, #0x390
    4460: 91004108     	add	x8, x8, #0x10
    4464: f9000028     	str	x8, [x1]
    4468: f9400c08     	ldr	x8, [x0, #0x18]
    446c: 3cc08000     	ldur	q0, [x0, #0x8]
    4470: f9000c28     	str	x8, [x1, #0x18]
    4474: 3c808020     	stur	q0, [x1, #0x8]
    4478: d65f03c0     	ret
    447c: d503233f     	paciasp
    4480: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    4484: 910003fd     	mov	x29, sp
    4488: b9400028     	ldr	w8, [x1]
    448c: f9400409     	ldr	x9, [x0, #0x8]
    4490: b9000128     	str	w8, [x9]
    4494: f9400808     	ldr	x8, [x0, #0x10]
    4498: b9400844     	ldr	w4, [x2, #0x8]
    449c: b9400105     	ldr	w5, [x8]
    44a0: 6b05009f     	cmp	w4, w5
    44a4: 54000121     	b.ne	0x44c8 <_ZN4QTEE19QTEEConnectorClient11sendCommandEPKvjPvj+0x3ec>
    44a8: f9400c08     	ldr	x8, [x0, #0x18]
    44ac: f9400041     	ldr	x1, [x2]
    44b0: aa0403e2     	mov	x2, x4
    44b4: f9400100     	ldr	x0, [x8]
    44b8: 94000d12     	bl	0x7900 <memcpy@plt>
    44bc: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    44c0: d50323bf     	autiasp
    44c4: d65f03c0     	ret
    44c8: d0ffffe1     	adrp	x1, 0x2000
    44cc: d0ffffe2     	adrp	x2, 0x2000
    44d0: d0ffffe3     	adrp	x3, 0x2000
    44d4: 91092021     	add	x1, x1, #0x248
    44d8: 910be442     	add	x2, x2, #0x2f9
    44dc: 910cfc63     	add	x3, x3, #0x33f
    44e0: 528000c0     	mov	w0, #0x6                // =6
    44e4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    44e8: d50323bf     	autiasp
    44ec: 14000cd1     	b	0x7830 <__android_log_print@plt>

00000000000044f0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info>:
    44f0: d503233f     	paciasp
    44f4: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    44f8: a9016ffc     	stp	x28, x27, [sp, #0x10]
    44fc: a90267fa     	stp	x26, x25, [sp, #0x20]
    4500: a9035ff8     	stp	x24, x23, [sp, #0x30]
    4504: a90457f6     	stp	x22, x21, [sp, #0x40]
    4508: a9054ff4     	stp	x20, x19, [sp, #0x50]
    450c: 910003fd     	mov	x29, sp
    4510: d10a43ff     	sub	sp, sp, #0x290
    4514: d53bd053     	mrs	x19, TPIDR_EL0
    4518: f9401668     	ldr	x8, [x19, #0x28]
    451c: 91016018     	add	x24, x0, #0x58
    4520: aa0003f5     	mov	x21, x0
    4524: aa1803e0     	mov	x0, x24
    4528: aa0503fa     	mov	x26, x5
    452c: 2a0403f4     	mov	w20, w4
    4530: aa0303f7     	mov	x23, x3
    4534: 2a0203f9     	mov	w25, w2
    4538: aa0103f6     	mov	x22, x1
    453c: f81e83a8     	stur	x8, [x29, #-0x18]
    4540: f90033e3     	str	x3, [sp, #0x60]
    4544: b9005fe4     	str	w4, [sp, #0x5c]
    4548: 94000cb6     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    454c: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    4550: b9005be8     	str	w8, [sp, #0x58]
    4554: f94006a8     	ldr	x8, [x21, #0x8]
    4558: b5000248     	cbnz	x8, 0x45a0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0xb0>
    455c: d0ffffe1     	adrp	x1, 0x2000
    4560: d0ffffe2     	adrp	x2, 0x2000
    4564: d0ffffe3     	adrp	x3, 0x2000
    4568: 91092021     	add	x1, x1, #0x248
    456c: 910f3042     	add	x2, x2, #0x3cc
    4570: 910e7c63     	add	x3, x3, #0x39f
    4574: 528000c0     	mov	w0, #0x6                // =6
    4578: 94000cae     	bl	0x7830 <__android_log_print@plt>
    457c: f94002a1     	ldr	x1, [x21]
    4580: 90000028     	adrp	x8, 0x8000
    4584: 91012108     	add	x8, x8, #0x48
    4588: 91004108     	add	x8, x8, #0x10
    458c: eb08003f     	cmp	x1, x8
    4590: 540032a1     	b.ne	0x4be4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f4>
    4594: aa1503e0     	mov	x0, x21
    4598: 94000caa     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    459c: 36001f40     	tbz	w0, #0x0, 0x4984 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x494>
    45a0: f9400aa8     	ldr	x8, [x21, #0x10]
    45a4: b40012c8     	cbz	x8, 0x47fc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x30c>
    45a8: b40013fa     	cbz	x26, 0x4824 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x334>
    45ac: 340013d4     	cbz	w20, 0x4824 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x334>
    45b0: 340013b9     	cbz	w25, 0x4824 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x334>
    45b4: b4001396     	cbz	x22, 0x4824 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x334>
    45b8: b4001377     	cbz	x23, 0x4824 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x334>
    45bc: a904cff8     	stp	x24, x19, [sp, #0x48]
    45c0: 2a1903f3     	mov	w19, w25
    45c4: aa1303e0     	mov	x0, x19
    45c8: f9001ff5     	str	x21, [sp, #0x38]
    45cc: 910343f4     	add	x20, sp, #0xd0
    45d0: b90027f9     	str	w25, [sp, #0x24]
    45d4: 94000c6f     	bl	0x7790 <_Znwm@plt>
    45d8: aa1603e1     	mov	x1, x22
    45dc: aa1303e2     	mov	x2, x19
    45e0: f90023e0     	str	x0, [sp, #0x40]
    45e4: f9000bf3     	str	x19, [sp, #0x10]
    45e8: 94000cc6     	bl	0x7900 <memcpy@plt>
    45ec: 6f00e400     	movi	v0.2d, #0000000000000000
    45f0: 910443fc     	add	x28, sp, #0x110
    45f4: 910443e0     	add	x0, sp, #0x110
    45f8: ad0c0280     	stp	q0, q0, [x20, #0x180]
    45fc: ad0b0280     	stp	q0, q0, [x20, #0x160]
    4600: ad0a0280     	stp	q0, q0, [x20, #0x140]
    4604: ad090280     	stp	q0, q0, [x20, #0x120]
    4608: ad080280     	stp	q0, q0, [x20, #0x100]
    460c: ad070280     	stp	q0, q0, [x20, #0xe0]
    4610: ad060280     	stp	q0, q0, [x20, #0xc0]
    4614: ad050280     	stp	q0, q0, [x20, #0xa0]
    4618: ad040280     	stp	q0, q0, [x20, #0x80]
    461c: ad030280     	stp	q0, q0, [x20, #0x60]
    4620: ad020280     	stp	q0, q0, [x20, #0x40]
    4624: 9100c393     	add	x19, x28, #0x30
    4628: 94000cc6     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    462c: 91006380     	add	x0, x28, #0x18
    4630: f9001be0     	str	x0, [sp, #0x30]
    4634: 94000cc3     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    4638: aa1303e0     	mov	x0, x19
    463c: f90017f3     	str	x19, [sp, #0x28]
    4640: 94000cc0     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    4644: 91012380     	add	x0, x28, #0x48
    4648: f9000fe0     	str	x0, [sp, #0x18]
    464c: 94000cbd     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    4650: 90000029     	adrp	x9, 0x8000
    4654: 910343e8     	add	x8, sp, #0xd0
    4658: 91156129     	add	x9, x9, #0x558
    465c: aa1f03f6     	mov	x22, xzr
    4660: 52800219     	mov	w25, #0x10              // =16
    4664: 910283f3     	add	x19, sp, #0xa0
    4668: 91004114     	add	x20, x8, #0x10
    466c: 91004138     	add	x24, x9, #0x10
    4670: 9105c3fb     	add	x27, sp, #0x170
    4674: 1400000c     	b	0x46a4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x1b4>
    4678: aa1f03e1     	mov	x1, xzr
    467c: aa1c03e0     	mov	x0, x28
    4680: 94000cb4     	bl	0x7950 <_ZN7android8hardware11hidl_handleaSEPK13native_handle@plt>
    4684: 8b160348     	add	x8, x26, x22
    4688: b9400508     	ldr	w8, [x8, #0x4]
    468c: 910022d6     	add	x22, x22, #0x8
    4690: f10082df     	cmp	x22, #0x20
    4694: 91010339     	add	x25, x25, #0x40
    4698: b9001388     	str	w8, [x28, #0x10]
    469c: 9100639c     	add	x28, x28, #0x18
    46a0: 54000e00     	b.eq	0x4860 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x370>
    46a4: b8766b48     	ldr	w8, [x26, x22]
    46a8: 37fffe88     	tbnz	w8, #0x1f, 0x4678 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x188>
    46ac: 52800020     	mov	w0, #0x1                // =1
    46b0: 2a1f03e1     	mov	w1, wzr
    46b4: 94000cab     	bl	0x7960 <native_handle_create@plt>
    46b8: d37df2d5     	lsl	x21, x22, #3
    46bc: f8756b68     	ldr	x8, [x27, x21]
    46c0: f90053f8     	str	x24, [sp, #0xa0]
    46c4: f90063f3     	str	x19, [sp, #0xc0]
    46c8: f90083f4     	str	x20, [sp, #0x100]
    46cc: f90073f8     	str	x24, [sp, #0xe0]
    46d0: f9006bff     	str	xzr, [sp, #0xd0]
    46d4: f8356b60     	str	x0, [x27, x21]
    46d8: b4000128     	cbz	x8, 0x46fc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x20c>
    46dc: 8b160f69     	add	x9, x27, x22, lsl #3
    46e0: f9401920     	ldr	x0, [x9, #0x30]
    46e4: f90037e8     	str	x8, [sp, #0x68]
    46e8: b40027c0     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    46ec: f9400008     	ldr	x8, [x0]
    46f0: 9101a3e1     	add	x1, sp, #0x68
    46f4: f9401908     	ldr	x8, [x8, #0x30]
    46f8: d63f0100     	blr	x8
    46fc: 8b160f77     	add	x23, x27, x22, lsl #3
    4700: f9401ae0     	ldr	x0, [x23, #0x30]
    4704: 8b190373     	add	x19, x27, x25
    4708: f9001aff     	str	xzr, [x23, #0x30]
    470c: eb00027f     	cmp	x19, x0
    4710: 540000a0     	b.eq	0x4724 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x234>
    4714: b40000e0     	cbz	x0, 0x4730 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x240>
    4718: f9400008     	ldr	x8, [x0]
    471c: f9401508     	ldr	x8, [x8, #0x28]
    4720: 14000003     	b	0x472c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x23c>
    4724: f9400008     	ldr	x8, [x0]
    4728: f9401108     	ldr	x8, [x8, #0x20]
    472c: d63f0100     	blr	x8
    4730: f94083e0     	ldr	x0, [sp, #0x100]
    4734: b40000c0     	cbz	x0, 0x474c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x25c>
    4738: eb00029f     	cmp	x20, x0
    473c: 540000c0     	b.eq	0x4754 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x264>
    4740: f9001ae0     	str	x0, [x23, #0x30]
    4744: f90083ff     	str	xzr, [sp, #0x100]
    4748: 14000009     	b	0x476c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x27c>
    474c: f9001aff     	str	xzr, [x23, #0x30]
    4750: 14000007     	b	0x476c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x27c>
    4754: 8b160f68     	add	x8, x27, x22, lsl #3
    4758: f9001913     	str	x19, [x8, #0x30]
    475c: f9400008     	ldr	x8, [x0]
    4760: 8b190361     	add	x1, x27, x25
    4764: f9400d08     	ldr	x8, [x8, #0x18]
    4768: d63f0100     	blr	x8
    476c: f9406be8     	ldr	x8, [sp, #0xd0]
    4770: 910283f3     	add	x19, sp, #0xa0
    4774: f9006bff     	str	xzr, [sp, #0xd0]
    4778: b4000108     	cbz	x8, 0x4798 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2a8>
    477c: f94083e0     	ldr	x0, [sp, #0x100]
    4780: f90037e8     	str	x8, [sp, #0x68]
    4784: b40022e0     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    4788: f9400008     	ldr	x8, [x0]
    478c: 9101a3e1     	add	x1, sp, #0x68
    4790: f9401908     	ldr	x8, [x8, #0x30]
    4794: d63f0100     	blr	x8
    4798: f94083e0     	ldr	x0, [sp, #0x100]
    479c: eb00029f     	cmp	x20, x0
    47a0: 540000a0     	b.eq	0x47b4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2c4>
    47a4: b40000e0     	cbz	x0, 0x47c0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2d0>
    47a8: f9400008     	ldr	x8, [x0]
    47ac: f9401508     	ldr	x8, [x8, #0x28]
    47b0: 14000003     	b	0x47bc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2cc>
    47b4: f9400008     	ldr	x8, [x0]
    47b8: f9401108     	ldr	x8, [x8, #0x20]
    47bc: d63f0100     	blr	x8
    47c0: f94063e0     	ldr	x0, [sp, #0xc0]
    47c4: eb00027f     	cmp	x19, x0
    47c8: 540000a0     	b.eq	0x47dc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2ec>
    47cc: b40000e0     	cbz	x0, 0x47e8 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2f8>
    47d0: f9400008     	ldr	x8, [x0]
    47d4: f9401508     	ldr	x8, [x8, #0x28]
    47d8: 14000003     	b	0x47e4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2f4>
    47dc: f9400008     	ldr	x8, [x0]
    47e0: f9401108     	ldr	x8, [x8, #0x20]
    47e4: d63f0100     	blr	x8
    47e8: b8766b48     	ldr	w8, [x26, x22]
    47ec: f8756b69     	ldr	x9, [x27, x21]
    47f0: b9000d28     	str	w8, [x9, #0xc]
    47f4: f8756b61     	ldr	x1, [x27, x21]
    47f8: 17ffffa1     	b	0x467c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x18c>
    47fc: d0ffffe1     	adrp	x1, 0x2000
    4800: d0ffffe2     	adrp	x2, 0x2000
    4804: d0ffffe3     	adrp	x3, 0x2000
    4808: 91092021     	add	x1, x1, #0x248
    480c: 91111842     	add	x2, x2, #0x446
    4810: 910e7c63     	add	x3, x3, #0x39f
    4814: 528000c0     	mov	w0, #0x6                // =6
    4818: 94000c06     	bl	0x7830 <__android_log_print@plt>
    481c: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    4820: 140000e0     	b	0x4ba0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    4824: d0ffffe1     	adrp	x1, 0x2000
    4828: d0ffffe2     	adrp	x2, 0x2000
    482c: d0ffffe3     	adrp	x3, 0x2000
    4830: 91092021     	add	x1, x1, #0x248
    4834: 910a2c42     	add	x2, x2, #0x28b
    4838: 910e7c63     	add	x3, x3, #0x39f
    483c: 528000c0     	mov	w0, #0x6                // =6
    4840: aa1603e4     	mov	x4, x22
    4844: aa1703e5     	mov	x5, x23
    4848: 2a1903e6     	mov	w6, w25
    484c: 2a1403e7     	mov	w7, w20
    4850: f90003fa     	str	x26, [sp]
    4854: 94000bf7     	bl	0x7830 <__android_log_print@plt>
    4858: 128002b5     	mov	w21, #-0x16             // =-22
    485c: 140000d1     	b	0x4ba0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    4860: f9401ff5     	ldr	x21, [sp, #0x38]
    4864: 6f00e400     	movi	v0.2d, #0000000000000000
    4868: 910343e8     	add	x8, sp, #0xd0
    486c: f9400bf6     	ldr	x22, [sp, #0x10]
    4870: f9007bff     	str	xzr, [sp, #0xf0]
    4874: 3d800500     	str	q0, [x8, #0x10]
    4878: 3d8037e0     	str	q0, [sp, #0xd0]
    487c: b94027f3     	ldr	w19, [sp, #0x24]
    4880: f9400aba     	ldr	x26, [x21, #0x10]
    4884: 52800028     	mov	w8, #0x1                // =1
    4888: aa1603e0     	mov	x0, x22
    488c: a90a7fff     	stp	xzr, xzr, [sp, #0xa0]
    4890: b900abf3     	str	w19, [sp, #0xa8]
    4894: 3902b3e8     	strb	w8, [sp, #0xac]
    4898: 94000c1e     	bl	0x7910 <_Znam@plt>
    489c: 2a1f03e1     	mov	w1, wzr
    48a0: aa1603e2     	mov	x2, x22
    48a4: aa0003fc     	mov	x28, x0
    48a8: 94000c1e     	bl	0x7920 <memset@plt>
    48ac: f94023f4     	ldr	x20, [sp, #0x40]
    48b0: 7100067f     	cmp	w19, #0x1
    48b4: f90053fc     	str	x28, [sp, #0xa0]
    48b8: 39400288     	ldrb	w8, [x20]
    48bc: 39000388     	strb	w8, [x28]
    48c0: 54000180     	b.eq	0x48f0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x400>
    48c4: 39400688     	ldrb	w8, [x20, #0x1]
    48c8: 71000a7f     	cmp	w19, #0x2
    48cc: 39000788     	strb	w8, [x28, #0x1]
    48d0: 54000100     	b.eq	0x48f0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x400>
    48d4: 52800048     	mov	w8, #0x2                // =2
    48d8: f94053e9     	ldr	x9, [sp, #0xa0]
    48dc: 38686a8a     	ldrb	w10, [x20, x8]
    48e0: 3828692a     	strb	w10, [x9, x8]
    48e4: 91000508     	add	x8, x8, #0x1
    48e8: eb0802df     	cmp	x22, x8
    48ec: 54ffff61     	b.ne	0x48d8 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x3e8>
    48f0: 90000028     	adrp	x8, 0x8000
    48f4: 910fc108     	add	x8, x8, #0x3f0
    48f8: 910163e9     	add	x9, sp, #0x58
    48fc: 910173ea     	add	x10, sp, #0x5c
    4900: 910183eb     	add	x11, sp, #0x60
    4904: 9101c3f3     	add	x19, sp, #0x70
    4908: 91004108     	add	x8, x8, #0x10
    490c: a9082fea     	stp	x10, x11, [sp, #0x80]
    4910: a90727e8     	stp	x8, x9, [sp, #0x70]
    4914: f9004bf3     	str	x19, [sp, #0x90]
    4918: f940035b     	ldr	x27, [x26]
    491c: d2921d40     	mov	x0, #0x90ea             // =37098
    4920: b9405ff8     	ldr	w24, [sp, #0x5c]
    4924: f2abce60     	movk	x0, #0x5e73, lsl #16
    4928: f2db3c80     	movk	x0, #0xd9e4, lsl #32
    492c: f2e6d9e0     	movk	x0, #0x36cf, lsl #48
    4930: aa1b03e1     	mov	x1, x27
    4934: 94000bab     	bl	0x77e0 <__cfi_slowpath@plt>
    4938: f9403f69     	ldr	x9, [x27, #0x78]
    493c: 910343e8     	add	x8, sp, #0xd0
    4940: 910283e1     	add	x1, sp, #0xa0
    4944: 910443e3     	add	x3, sp, #0x110
    4948: 9101c3e4     	add	x4, sp, #0x70
    494c: aa1a03e0     	mov	x0, x26
    4950: 2a1803e2     	mov	w2, w24
    4954: d63f0120     	blr	x9
    4958: f9404be0     	ldr	x0, [sp, #0x90]
    495c: eb00027f     	cmp	x19, x0
    4960: 54000160     	b.eq	0x498c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x49c>
    4964: a944cff8     	ldp	x24, x19, [sp, #0x48]
    4968: b4000080     	cbz	x0, 0x4978 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x488>
    496c: f9400008     	ldr	x8, [x0]
    4970: f9401508     	ldr	x8, [x8, #0x28]
    4974: d63f0100     	blr	x8
    4978: 3942b3e8     	ldrb	w8, [sp, #0xac]
    497c: 35000148     	cbnz	w8, 0x49a4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4b4>
    4980: 1400000c     	b	0x49b0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4c0>
    4984: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    4988: 14000086     	b	0x4ba0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    498c: f9400008     	ldr	x8, [x0]
    4990: f9401108     	ldr	x8, [x8, #0x20]
    4994: d63f0100     	blr	x8
    4998: a944cff8     	ldp	x24, x19, [sp, #0x48]
    499c: 3942b3e8     	ldrb	w8, [sp, #0xac]
    49a0: 34000088     	cbz	w8, 0x49b0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4c0>
    49a4: f94053e0     	ldr	x0, [sp, #0xa0]
    49a8: b4000040     	cbz	x0, 0x49b0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4c0>
    49ac: 94000be1     	bl	0x7930 <_ZdaPv@plt>
    49b0: b940d3e8     	ldr	w8, [sp, #0xd0]
    49b4: 52800029     	mov	w9, #0x1                // =1
    49b8: 3903c3e9     	strb	w9, [sp, #0xf0]
    49bc: 34000288     	cbz	w8, 0x4a0c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x51c>
    49c0: d0ffffe1     	adrp	x1, 0x2000
    49c4: d0ffffe2     	adrp	x2, 0x2000
    49c8: d0ffffe3     	adrp	x3, 0x2000
    49cc: 91092021     	add	x1, x1, #0x248
    49d0: 91126442     	add	x2, x2, #0x499
    49d4: 910e7c63     	add	x3, x3, #0x39f
    49d8: 528000c0     	mov	w0, #0x6                // =6
    49dc: 94000b95     	bl	0x7830 <__android_log_print@plt>
    49e0: f94002a1     	ldr	x1, [x21]
    49e4: 90000028     	adrp	x8, 0x8000
    49e8: 91012108     	add	x8, x8, #0x48
    49ec: 91004108     	add	x8, x8, #0x10
    49f0: eb08003f     	cmp	x1, x8
    49f4: 54001041     	b.ne	0x4bfc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x70c>
    49f8: aa1503e0     	mov	x0, x21
    49fc: 94000b91     	bl	0x7840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>
    4a00: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    4a04: b9005bf5     	str	w21, [sp, #0x58]
    4a08: 14000002     	b	0x4a10 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x520>
    4a0c: b9405bf5     	ldr	w21, [sp, #0x58]
    4a10: 910343e0     	add	x0, sp, #0xd0
    4a14: 94000b77     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    4a18: f9400fe0     	ldr	x0, [sp, #0x18]
    4a1c: 94000bd5     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    4a20: f94017e0     	ldr	x0, [sp, #0x28]
    4a24: 94000bd3     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    4a28: f9401be0     	ldr	x0, [sp, #0x30]
    4a2c: 94000bd1     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    4a30: 910443e0     	add	x0, sp, #0x110
    4a34: 94000bcf     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    4a38: f9411be8     	ldr	x8, [sp, #0x230]
    4a3c: f9011bff     	str	xzr, [sp, #0x230]
    4a40: b4000108     	cbz	x8, 0x4a60 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x570>
    4a44: f94133e0     	ldr	x0, [sp, #0x260]
    4a48: f9008be8     	str	x8, [sp, #0x110]
    4a4c: b4000ca0     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    4a50: f9400008     	ldr	x8, [x0]
    4a54: 910443e1     	add	x1, sp, #0x110
    4a58: f9401908     	ldr	x8, [x8, #0x30]
    4a5c: d63f0100     	blr	x8
    4a60: f94133e0     	ldr	x0, [sp, #0x260]
    4a64: 9105c3e8     	add	x8, sp, #0x170
    4a68: 91034108     	add	x8, x8, #0xd0
    4a6c: eb00011f     	cmp	x8, x0
    4a70: 540000a0     	b.eq	0x4a84 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x594>
    4a74: b40000e0     	cbz	x0, 0x4a90 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5a0>
    4a78: f9400008     	ldr	x8, [x0]
    4a7c: f9401508     	ldr	x8, [x8, #0x28]
    4a80: 14000003     	b	0x4a8c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x59c>
    4a84: f9400008     	ldr	x8, [x0]
    4a88: f9401108     	ldr	x8, [x8, #0x20]
    4a8c: d63f0100     	blr	x8
    4a90: f940fbe8     	ldr	x8, [sp, #0x1f0]
    4a94: f900fbff     	str	xzr, [sp, #0x1f0]
    4a98: b4000108     	cbz	x8, 0x4ab8 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5c8>
    4a9c: f94113e0     	ldr	x0, [sp, #0x220]
    4aa0: f9008be8     	str	x8, [sp, #0x110]
    4aa4: b40009e0     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    4aa8: f9400008     	ldr	x8, [x0]
    4aac: 910443e1     	add	x1, sp, #0x110
    4ab0: f9401908     	ldr	x8, [x8, #0x30]
    4ab4: d63f0100     	blr	x8
    4ab8: f94113e0     	ldr	x0, [sp, #0x220]
    4abc: 9105c3e8     	add	x8, sp, #0x170
    4ac0: 91024108     	add	x8, x8, #0x90
    4ac4: eb00011f     	cmp	x8, x0
    4ac8: 540000a0     	b.eq	0x4adc <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5ec>
    4acc: b40000e0     	cbz	x0, 0x4ae8 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5f8>
    4ad0: f9400008     	ldr	x8, [x0]
    4ad4: f9401508     	ldr	x8, [x8, #0x28]
    4ad8: 14000003     	b	0x4ae4 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5f4>
    4adc: f9400008     	ldr	x8, [x0]
    4ae0: f9401108     	ldr	x8, [x8, #0x20]
    4ae4: d63f0100     	blr	x8
    4ae8: f940dbe8     	ldr	x8, [sp, #0x1b0]
    4aec: f900dbff     	str	xzr, [sp, #0x1b0]
    4af0: b4000108     	cbz	x8, 0x4b10 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x620>
    4af4: f940f3e0     	ldr	x0, [sp, #0x1e0]
    4af8: f9008be8     	str	x8, [sp, #0x110]
    4afc: b4000720     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    4b00: f9400008     	ldr	x8, [x0]
    4b04: 910443e1     	add	x1, sp, #0x110
    4b08: f9401908     	ldr	x8, [x8, #0x30]
    4b0c: d63f0100     	blr	x8
    4b10: f940f3e0     	ldr	x0, [sp, #0x1e0]
    4b14: 9105c3e8     	add	x8, sp, #0x170
    4b18: 91014108     	add	x8, x8, #0x50
    4b1c: eb00011f     	cmp	x8, x0
    4b20: 540000a0     	b.eq	0x4b34 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x644>
    4b24: b40000e0     	cbz	x0, 0x4b40 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x650>
    4b28: f9400008     	ldr	x8, [x0]
    4b2c: f9401508     	ldr	x8, [x8, #0x28]
    4b30: 14000003     	b	0x4b3c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x64c>
    4b34: f9400008     	ldr	x8, [x0]
    4b38: f9401108     	ldr	x8, [x8, #0x20]
    4b3c: d63f0100     	blr	x8
    4b40: f940bbe8     	ldr	x8, [sp, #0x170]
    4b44: f900bbff     	str	xzr, [sp, #0x170]
    4b48: b4000108     	cbz	x8, 0x4b68 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x678>
    4b4c: f940d3e0     	ldr	x0, [sp, #0x1a0]
    4b50: f9008be8     	str	x8, [sp, #0x110]
    4b54: b4000460     	cbz	x0, 0x4be0 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    4b58: f9400008     	ldr	x8, [x0]
    4b5c: 910443e1     	add	x1, sp, #0x110
    4b60: f9401908     	ldr	x8, [x8, #0x30]
    4b64: d63f0100     	blr	x8
    4b68: f940d3e0     	ldr	x0, [sp, #0x1a0]
    4b6c: 9105c3e8     	add	x8, sp, #0x170
    4b70: 91004108     	add	x8, x8, #0x10
    4b74: eb00011f     	cmp	x8, x0
    4b78: 540000a0     	b.eq	0x4b8c <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x69c>
    4b7c: b40000e0     	cbz	x0, 0x4b98 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6a8>
    4b80: f9400008     	ldr	x8, [x0]
    4b84: f9401508     	ldr	x8, [x8, #0x28]
    4b88: 14000003     	b	0x4b94 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6a4>
    4b8c: f9400008     	ldr	x8, [x0]
    4b90: f9401108     	ldr	x8, [x8, #0x20]
    4b94: d63f0100     	blr	x8
    4b98: aa1403e0     	mov	x0, x20
    4b9c: 94000af9     	bl	0x7780 <_ZdlPv@plt>
    4ba0: aa1803e0     	mov	x0, x24
    4ba4: 94000b2b     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    4ba8: f9401668     	ldr	x8, [x19, #0x28]
    4bac: f85e83a9     	ldur	x9, [x29, #-0x18]
    4bb0: eb09011f     	cmp	x8, x9
    4bb4: 54000301     	b.ne	0x4c14 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x724>
    4bb8: 2a1503e0     	mov	w0, w21
    4bbc: 910a43ff     	add	sp, sp, #0x290
    4bc0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    4bc4: a94457f6     	ldp	x22, x21, [sp, #0x40]
    4bc8: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    4bcc: a94267fa     	ldp	x26, x25, [sp, #0x20]
    4bd0: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    4bd4: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    4bd8: d50323bf     	autiasp
    4bdc: d65f03c0     	ret
    4be0: 97fffbd9     	bl	0x3b44 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x124>
    4be4: d29e7080     	mov	x0, #0xf384             // =62340
    4be8: f2be0080     	movk	x0, #0xf004, lsl #16
    4bec: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    4bf0: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    4bf4: 94000afb     	bl	0x77e0 <__cfi_slowpath@plt>
    4bf8: 17fffe67     	b	0x4594 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0xa4>
    4bfc: d29e7080     	mov	x0, #0xf384             // =62340
    4c00: f2be0080     	movk	x0, #0xf004, lsl #16
    4c04: f2d5d9c0     	movk	x0, #0xaece, lsl #32
    4c08: f2f19be0     	movk	x0, #0x8cdf, lsl #48
    4c0c: 94000af5     	bl	0x77e0 <__cfi_slowpath@plt>
    4c10: 17ffff7a     	b	0x49f8 <_ZN4QTEE19QTEEConnectorClient19sendModifiedCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x508>
    4c14: 94000aff     	bl	0x7810 <__stack_chk_fail@plt>
    4c18: d503233f     	paciasp
    4c1c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    4c20: 910003fd     	mov	x29, sp
    4c24: 52800200     	mov	w0, #0x10               // =16
    4c28: 94000ada     	bl	0x7790 <_Znwm@plt>
    4c2c: 90000028     	adrp	x8, 0x8000
    4c30: 91156108     	add	x8, x8, #0x558
    4c34: 91004108     	add	x8, x8, #0x10
    4c38: f9000008     	str	x8, [x0]
    4c3c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    4c40: d50323bf     	autiasp
    4c44: d65f03c0     	ret
    4c48: d503245f     	bti	c
    4c4c: 90000028     	adrp	x8, 0x8000
    4c50: 91156108     	add	x8, x8, #0x558
    4c54: 91004108     	add	x8, x8, #0x10
    4c58: f9000028     	str	x8, [x1]
    4c5c: d65f03c0     	ret
    4c60: d503245f     	bti	c
    4c64: f9400020     	ldr	x0, [x1]
    4c68: 14000b46     	b	0x7980 <native_handle_delete@plt>
    4c6c: d503233f     	paciasp
    4c70: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    4c74: f9000bf3     	str	x19, [sp, #0x10]
    4c78: 910003fd     	mov	x29, sp
    4c7c: aa0003f3     	mov	x19, x0
    4c80: 52800400     	mov	w0, #0x20               // =32
    4c84: 94000ac3     	bl	0x7790 <_Znwm@plt>
    4c88: 90000028     	adrp	x8, 0x8000
    4c8c: 910fc108     	add	x8, x8, #0x3f0
    4c90: 91004108     	add	x8, x8, #0x10
    4c94: f9000008     	str	x8, [x0]
    4c98: 3cc08260     	ldur	q0, [x19, #0x8]
    4c9c: f9400e68     	ldr	x8, [x19, #0x18]
    4ca0: f9400bf3     	ldr	x19, [sp, #0x10]
    4ca4: 3c808000     	stur	q0, [x0, #0x8]
    4ca8: f9000c08     	str	x8, [x0, #0x18]
    4cac: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    4cb0: d50323bf     	autiasp
    4cb4: d65f03c0     	ret
    4cb8: d503245f     	bti	c
    4cbc: 90000028     	adrp	x8, 0x8000
    4cc0: 910fc108     	add	x8, x8, #0x3f0
    4cc4: 91004108     	add	x8, x8, #0x10
    4cc8: f9000028     	str	x8, [x1]
    4ccc: f9400c08     	ldr	x8, [x0, #0x18]
    4cd0: 3cc08000     	ldur	q0, [x0, #0x8]
    4cd4: f9000c28     	str	x8, [x1, #0x18]
    4cd8: 3c808020     	stur	q0, [x1, #0x8]
    4cdc: d65f03c0     	ret

0000000000004ce0 <_ZN4QTEE19QTEEConnectorClient17QTEEDeathNotifierC2ERS0_>:
    4ce0: d503245f     	bti	c
    4ce4: f9400428     	ldr	x8, [x1, #0x8]
    4ce8: f9000008     	str	x8, [x0]
    4cec: f9400829     	ldr	x9, [x1, #0x10]
    4cf0: f85e8108     	ldur	x8, [x8, #-0x18]
    4cf4: f8286809     	str	x9, [x0, x8]
    4cf8: f9400028     	ldr	x8, [x1]
    4cfc: f9000008     	str	x8, [x0]
    4d00: f9400c29     	ldr	x9, [x1, #0x18]
    4d04: f85e8108     	ldur	x8, [x8, #-0x18]
    4d08: f8286809     	str	x9, [x0, x8]
    4d0c: f9000402     	str	x2, [x0, #0x8]
    4d10: d65f03c0     	ret
		...

0000000000005000 <__cfi_check>:
    5000: d503245f     	bti	c
    5004: d28e0ee8     	mov	x8, #0x7077             // =28791
    5008: f2ad3648     	movk	x8, #0x69b2, lsl #16
    500c: f2dde708     	movk	x8, #0xef38, lsl #32
    5010: f2ffa2e8     	movk	x8, #0xfd17, lsl #48
    5014: eb08001f     	cmp	x0, x8
    5018: 540003ac     	b.gt	0x508c <__cfi_check+0x8c>
    501c: d2834fc8     	mov	x8, #0x1a7e             // =6782
    5020: f2b8a408     	movk	x8, #0xc520, lsl #16
    5024: f2c6ab48     	movk	x8, #0x355a, lsl #32
    5028: f2f54a88     	movk	x8, #0xaa54, lsl #48
    502c: eb08001f     	cmp	x0, x8
    5030: 5400064d     	b.le	0x50f8 <__cfi_check+0xf8>
    5034: d2834fe8     	mov	x8, #0x1a7f             // =6783
    5038: f2b8a408     	movk	x8, #0xc520, lsl #16
    503c: f2c6ab48     	movk	x8, #0x355a, lsl #32
    5040: f2f54a88     	movk	x8, #0xaa54, lsl #48
    5044: eb08001f     	cmp	x0, x8
    5048: 54000940     	b.eq	0x5170 <__cfi_check+0x170>
    504c: d29ef508     	mov	x8, #0xf7a8             // =63400
    5050: f2a59b88     	movk	x8, #0x2cdc, lsl #16
    5054: f2ca35e8     	movk	x8, #0x51af, lsl #32
    5058: f2f7e5a8     	movk	x8, #0xbf2d, lsl #48
    505c: eb08001f     	cmp	x0, x8
    5060: 540009c0     	b.eq	0x5198 <__cfi_check+0x198>
    5064: d285eaa8     	mov	x8, #0x2f55             // =12117
    5068: f2ac0248     	movk	x8, #0x6012, lsl #16
    506c: f2d44308     	movk	x8, #0xa218, lsl #32
    5070: f2fb3fa8     	movk	x8, #0xd9fd, lsl #48
    5074: eb08001f     	cmp	x0, x8
    5078: 54000c61     	b.ne	0x5204 <__cfi_check+0x204>
    507c: f0000008     	adrp	x8, 0x8000
    5080: 91022108     	add	x8, x8, #0x88
    5084: 9102e108     	add	x8, x8, #0xb8
    5088: 1400006d     	b	0x523c <__cfi_check+0x23c>
    508c: d2840dc8     	mov	x8, #0x206e             // =8302
    5090: f2a3e0a8     	movk	x8, #0x1f05, lsl #16
    5094: f2dee8e8     	movk	x8, #0xf747, lsl #32
    5098: f2e57748     	movk	x8, #0x2bba, lsl #48
    509c: eb08001f     	cmp	x0, x8
    50a0: 540004ad     	b.le	0x5134 <__cfi_check+0x134>
    50a4: d2840de8     	mov	x8, #0x206f             // =8303
    50a8: f2a3e0a8     	movk	x8, #0x1f05, lsl #16
    50ac: f2dee8e8     	movk	x8, #0xf747, lsl #32
    50b0: f2e57748     	movk	x8, #0x2bba, lsl #48
    50b4: eb08001f     	cmp	x0, x8
    50b8: 540007a0     	b.eq	0x51ac <__cfi_check+0x1ac>
    50bc: d2908108     	mov	x8, #0x8408             // =33800
    50c0: f2b6afa8     	movk	x8, #0xb57d, lsl #16
    50c4: f2c20c88     	movk	x8, #0x1064, lsl #32
    50c8: f2e93f48     	movk	x8, #0x49fa, lsl #48
    50cc: eb08001f     	cmp	x0, x8
    50d0: 54000820     	b.eq	0x51d4 <__cfi_check+0x1d4>
    50d4: d28e5048     	mov	x8, #0x7282             // =29314
    50d8: f2a09de8     	movk	x8, #0x4ef, lsl #16
    50dc: f2d31328     	movk	x8, #0x9899, lsl #32
    50e0: f2eeb2a8     	movk	x8, #0x7595, lsl #48
    50e4: eb08001f     	cmp	x0, x8
    50e8: 540008e1     	b.ne	0x5204 <__cfi_check+0x204>
    50ec: f0000008     	adrp	x8, 0x8000
    50f0: 9101a108     	add	x8, x8, #0x68
    50f4: 1400004d     	b	0x5228 <__cfi_check+0x228>
    50f8: d28777e8     	mov	x8, #0x3bbf             // =15295
    50fc: f2b54548     	movk	x8, #0xaa2a, lsl #16
    5100: f2cbbc08     	movk	x8, #0x5de0, lsl #32
    5104: f2f15a48     	movk	x8, #0x8ad2, lsl #48
    5108: eb08001f     	cmp	x0, x8
    510c: 540008a0     	b.eq	0x5220 <__cfi_check+0x220>
    5110: d29e7088     	mov	x8, #0xf384             // =62340
    5114: f2be0088     	movk	x8, #0xf004, lsl #16
    5118: f2d5d9c8     	movk	x8, #0xaece, lsl #32
    511c: f2f19be8     	movk	x8, #0x8cdf, lsl #48
    5120: eb08001f     	cmp	x0, x8
    5124: 54000701     	b.ne	0x5204 <__cfi_check+0x204>
    5128: f0000008     	adrp	x8, 0x8000
    512c: 91012108     	add	x8, x8, #0x48
    5130: 1400003e     	b	0x5228 <__cfi_check+0x228>
    5134: d28e0f08     	mov	x8, #0x7078             // =28792
    5138: f2ad3648     	movk	x8, #0x69b2, lsl #16
    513c: f2dde708     	movk	x8, #0xef38, lsl #32
    5140: f2ffa2e8     	movk	x8, #0xfd17, lsl #48
    5144: eb08001f     	cmp	x0, x8
    5148: 54000740     	b.eq	0x5230 <__cfi_check+0x230>
    514c: d29f3b08     	mov	x8, #0xf9d8             // =63960
    5150: f2a1e288     	movk	x8, #0xf14, lsl #16
    5154: f2cb2ea8     	movk	x8, #0x5975, lsl #32
    5158: f2ffc068     	movk	x8, #0xfe03, lsl #48
    515c: eb08001f     	cmp	x0, x8
    5160: 54000521     	b.ne	0x5204 <__cfi_check+0x204>
    5164: f0000008     	adrp	x8, 0x8000
    5168: 910d2108     	add	x8, x8, #0x348
    516c: 1400002f     	b	0x5228 <__cfi_check+0x228>
    5170: f0000008     	adrp	x8, 0x8000
    5174: 910e4108     	add	x8, x8, #0x390
    5178: cb080028     	sub	x8, x1, x8
    517c: d1004108     	sub	x8, x8, #0x10
    5180: 93c81508     	ror	x8, x8, #0x5
    5184: f100311f     	cmp	x8, #0xc
    5188: 540003e8     	b.hi	0x5204 <__cfi_check+0x204>
    518c: 52800029     	mov	w9, #0x1                // =1
    5190: 5282492a     	mov	w10, #0x1249            // =4681
    5194: 14000019     	b	0x51f8 <__cfi_check+0x1f8>
    5198: f0000008     	adrp	x8, 0x8000
    519c: 91022108     	add	x8, x8, #0x88
    51a0: cb080028     	sub	x8, x1, x8
    51a4: d101a108     	sub	x8, x8, #0x68
    51a8: 14000005     	b	0x51bc <__cfi_check+0x1bc>
    51ac: f0000008     	adrp	x8, 0x8000
    51b0: 91022108     	add	x8, x8, #0x88
    51b4: cb080028     	sub	x8, x1, x8
    51b8: d1006108     	sub	x8, x8, #0x18
    51bc: 93c81508     	ror	x8, x8, #0x5
    51c0: f1003d1f     	cmp	x8, #0xf
    51c4: 54000208     	b.hi	0x5204 <__cfi_check+0x204>
    51c8: 52800029     	mov	w9, #0x1                // =1
    51cc: 5290842a     	mov	w10, #0x8421            // =33825
    51d0: 1400000a     	b	0x51f8 <__cfi_check+0x1f8>
    51d4: f0000008     	adrp	x8, 0x8000
    51d8: 91156108     	add	x8, x8, #0x558
    51dc: cb080028     	sub	x8, x1, x8
    51e0: d1004108     	sub	x8, x8, #0x10
    51e4: 93c81508     	ror	x8, x8, #0x5
    51e8: f100191f     	cmp	x8, #0x6
    51ec: 540000c8     	b.hi	0x5204 <__cfi_check+0x204>
    51f0: 52800029     	mov	w9, #0x1                // =1
    51f4: 5280092a     	mov	w10, #0x49              // =73
    51f8: 1ac82128     	lsl	w8, w9, w8
    51fc: 6a0a011f     	tst	w8, w10
    5200: 54000221     	b.ne	0x5244 <__cfi_check+0x244>
    5204: d503233f     	paciasp
    5208: f81f0ffe     	str	x30, [sp, #-0x10]!
    520c: aa0203e0     	mov	x0, x2
    5210: 97fff784     	bl	0x3020 <.text+0x20>
    5214: f84107fe     	ldr	x30, [sp], #0x10
    5218: d50323bf     	autiasp
    521c: 1400000a     	b	0x5244 <__cfi_check+0x244>
    5220: f0000008     	adrp	x8, 0x8000
    5224: 910c0108     	add	x8, x8, #0x300
    5228: 91004108     	add	x8, x8, #0x10
    522c: 14000004     	b	0x523c <__cfi_check+0x23c>
    5230: f0000008     	adrp	x8, 0x8000
    5234: 91022108     	add	x8, x8, #0x88
    5238: 9107e108     	add	x8, x8, #0x1f8
    523c: eb08003f     	cmp	x1, x8
    5240: 54fffe21     	b.ne	0x5204 <__cfi_check+0x204>
    5244: d65f03c0     	ret

0000000000005248 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j>:
    5248: d503233f     	paciasp
    524c: d10283ff     	sub	sp, sp, #0xa0
    5250: a9057bfd     	stp	x29, x30, [sp, #0x50]
    5254: a90667fa     	stp	x26, x25, [sp, #0x60]
    5258: a9075ff8     	stp	x24, x23, [sp, #0x70]
    525c: a90857f6     	stp	x22, x21, [sp, #0x80]
    5260: a9094ff4     	stp	x20, x19, [sp, #0x90]
    5264: 910143fd     	add	x29, sp, #0x50
    5268: d53bd059     	mrs	x25, TPIDR_EL0
    526c: f0000009     	adrp	x9, 0x8000
    5270: f9401728     	ldr	x8, [x25, #0x28]
    5274: f9445129     	ldr	x9, [x9, #0x8a0]
    5278: aa0103f6     	mov	x22, x1
    527c: aa0003f3     	mov	x19, x0
    5280: f81f83a8     	stur	x8, [x29, #-0x8]
    5284: aa0003e8     	mov	x8, x0
    5288: 91004129     	add	x9, x9, #0x10
    528c: f8008509     	str	x9, [x8], #0x8
    5290: 528001c9     	mov	w9, #0xe                // =14
    5294: a900ffff     	stp	xzr, xzr, [sp, #0x8]
    5298: 390023e9     	strb	w9, [sp, #0x8]
    529c: 528cac89     	mov	w9, #0x6564             // =25956
    52a0: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    52a4: b80093e9     	stur	w9, [sp, #0x9]
    52a8: 528eac29     	mov	w9, #0x7561             // =30049
    52ac: 72ae8d89     	movk	w9, #0x746c, lsl #16
    52b0: 910023e0     	add	x0, sp, #0x8
    52b4: 2a1f03e1     	mov	w1, wzr
    52b8: 2a0303f4     	mov	w20, w3
    52bc: aa0203f5     	mov	x21, x2
    52c0: f9000fff     	str	xzr, [sp, #0x18]
    52c4: b9000fe9     	str	w9, [sp, #0xc]
    52c8: 390043ff     	strb	wzr, [sp, #0x10]
    52cc: 940009b1     	bl	0x7990 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector13tryGetServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    52d0: 394023e8     	ldrb	w8, [sp, #0x8]
    52d4: 36000068     	tbz	w8, #0x0, 0x52e0 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x98>
    52d8: f9400fe0     	ldr	x0, [sp, #0x18]
    52dc: 94000929     	bl	0x7780 <_ZdlPv@plt>
    52e0: 52800400     	mov	w0, #0x20               // =32
    52e4: f9000a7f     	str	xzr, [x19, #0x10]
    52e8: 9400092a     	bl	0x7790 <_Znwm@plt>
    52ec: aa0003f8     	mov	x24, x0
    52f0: 91004000     	add	x0, x0, #0x10
    52f4: 9400092b     	bl	0x77a0 <_ZN7android7RefBaseC2Ev@plt>
    52f8: f0000009     	adrp	x9, 0x8000
    52fc: f9445529     	ldr	x9, [x9, #0x8a8]
    5300: aa1303f7     	mov	x23, x19
    5304: ca1803aa     	eor	x10, x29, x24
    5308: f13ffd5f     	cmp	x10, #0xfff
    530c: 91006128     	add	x8, x9, #0x18
    5310: 9101a129     	add	x9, x9, #0x68
    5314: a900a713     	stp	x19, x9, [x24, #0x8]
    5318: f9000308     	str	x8, [x24]
    531c: f8018ef8     	str	x24, [x23, #0x18]!
    5320: 54000068     	b.hi	0x532c <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0xe4>
    5324: 94000923     	bl	0x77b0 <_ZN7android23sp_report_stack_pointerEv@plt>
    5328: f9400308     	ldr	x8, [x24]
    532c: f85e8108     	ldur	x8, [x8, #-0x18]
    5330: f000001a     	adrp	x26, 0x8000
    5334: 9102235a     	add	x26, x26, #0x88
    5338: 8b080318     	add	x24, x24, x8
    533c: f9400301     	ldr	x1, [x24]
    5340: cb1a0028     	sub	x8, x1, x26
    5344: d101a108     	sub	x8, x8, #0x68
    5348: 93c81508     	ror	x8, x8, #0x5
    534c: f1003d1f     	cmp	x8, #0xf
    5350: 54000be8     	b.hi	0x54cc <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x284>
    5354: 52800029     	mov	w9, #0x1                // =1
    5358: 1ac82128     	lsl	w8, w9, w8
    535c: 52908429     	mov	w9, #0x8421             // =33825
    5360: 6a09011f     	tst	w8, w9
    5364: 54000b40     	b.eq	0x54cc <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x284>
    5368: aa1803e0     	mov	x0, x24
    536c: aa1703e1     	mov	x1, x23
    5370: 94000914     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    5374: 91008260     	add	x0, x19, #0x20
    5378: aa1603e1     	mov	x1, x22
    537c: 94000915     	bl	0x77d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    5380: 9100e260     	add	x0, x19, #0x38
    5384: aa1503e1     	mov	x1, x21
    5388: 94000912     	bl	0x77d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>
    538c: 91020275     	add	x21, x19, #0x80
    5390: 6f00e400     	movi	v0.2d, #0000000000000000
    5394: b9005274     	str	w20, [x19, #0x50]
    5398: 7900aa7f     	strh	wzr, [x19, #0x54]
    539c: 3c858260     	stur	q0, [x19, #0x58]
    53a0: 3c868260     	stur	q0, [x19, #0x68]
    53a4: 3c871260     	stur	q0, [x19, #0x71]
    53a8: 089ffebf     	stlrb	wzr, [x21]
    53ac: f9400673     	ldr	x19, [x19, #0x8]
    53b0: b4000773     	cbz	x19, 0x549c <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x254>
    53b4: f94002e8     	ldr	x8, [x23]
    53b8: f90007e8     	str	x8, [sp, #0x8]
    53bc: b4000248     	cbz	x8, 0x5404 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x1bc>
    53c0: f9400109     	ldr	x9, [x8]
    53c4: f85e8129     	ldur	x9, [x9, #-0x18]
    53c8: 8b090114     	add	x20, x8, x9
    53cc: f9400281     	ldr	x1, [x20]
    53d0: cb1a0028     	sub	x8, x1, x26
    53d4: d101a108     	sub	x8, x8, #0x68
    53d8: 93c81508     	ror	x8, x8, #0x5
    53dc: f1003d1f     	cmp	x8, #0xf
    53e0: 54000828     	b.hi	0x54e4 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x29c>
    53e4: 52800029     	mov	w9, #0x1                // =1
    53e8: 1ac82128     	lsl	w8, w9, w8
    53ec: 52908429     	mov	w9, #0x8421             // =33825
    53f0: 6a09011f     	tst	w8, w9
    53f4: 54000780     	b.eq	0x54e4 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x29c>
    53f8: 910023e1     	add	x1, sp, #0x8
    53fc: aa1403e0     	mov	x0, x20
    5400: 940008f0     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    5404: f9400274     	ldr	x20, [x19]
    5408: d2949ce0     	mov	x0, #0xa4e7             // =42215
    540c: f2b92280     	movk	x0, #0xc914, lsl #16
    5410: f2dad380     	movk	x0, #0xd69c, lsl #32
    5414: f2fc22e0     	movk	x0, #0xe117, lsl #48
    5418: aa1403e1     	mov	x1, x20
    541c: 940008f1     	bl	0x77e0 <__cfi_slowpath@plt>
    5420: f9401a89     	ldr	x9, [x20, #0x30]
    5424: 910083e8     	add	x8, sp, #0x20
    5428: 910023e1     	add	x1, sp, #0x8
    542c: aa1303e0     	mov	x0, x19
    5430: aa1f03e2     	mov	x2, xzr
    5434: d63f0120     	blr	x9
    5438: 910083e0     	add	x0, sp, #0x20
    543c: 940008ed     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    5440: f94007e8     	ldr	x8, [sp, #0x8]
    5444: b4000248     	cbz	x8, 0x548c <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x244>
    5448: f9400109     	ldr	x9, [x8]
    544c: f85e8129     	ldur	x9, [x9, #-0x18]
    5450: 8b090113     	add	x19, x8, x9
    5454: f9400261     	ldr	x1, [x19]
    5458: cb1a0028     	sub	x8, x1, x26
    545c: d101a108     	sub	x8, x8, #0x68
    5460: 93c81508     	ror	x8, x8, #0x5
    5464: f1003d1f     	cmp	x8, #0xf
    5468: 540004a8     	b.hi	0x54fc <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x2b4>
    546c: 52800029     	mov	w9, #0x1                // =1
    5470: 1ac82128     	lsl	w8, w9, w8
    5474: 52908429     	mov	w9, #0x8421             // =33825
    5478: 6a09011f     	tst	w8, w9
    547c: 54000400     	b.eq	0x54fc <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x2b4>
    5480: 910023e1     	add	x1, sp, #0x8
    5484: aa1303e0     	mov	x0, x19
    5488: 940008de     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    548c: 52800028     	mov	w8, #0x1                // =1
    5490: 085ffebf     	ldaxrb	wzr, [x21]
    5494: 0809fea8     	stlxrb	w9, w8, [x21]
    5498: 35ffffc9     	cbnz	w9, 0x5490 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x248>
    549c: f9401728     	ldr	x8, [x25, #0x28]
    54a0: f85f83a9     	ldur	x9, [x29, #-0x8]
    54a4: eb09011f     	cmp	x8, x9
    54a8: 54000361     	b.ne	0x5514 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x2cc>
    54ac: a9494ff4     	ldp	x20, x19, [sp, #0x90]
    54b0: a94857f6     	ldp	x22, x21, [sp, #0x80]
    54b4: a9475ff8     	ldp	x24, x23, [sp, #0x70]
    54b8: a94667fa     	ldp	x26, x25, [sp, #0x60]
    54bc: a9457bfd     	ldp	x29, x30, [sp, #0x50]
    54c0: 910283ff     	add	sp, sp, #0xa0
    54c4: d50323bf     	autiasp
    54c8: d65f03c0     	ret
    54cc: d29ef500     	mov	x0, #0xf7a8             // =63400
    54d0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    54d4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    54d8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    54dc: 940008c1     	bl	0x77e0 <__cfi_slowpath@plt>
    54e0: 17ffffa2     	b	0x5368 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x120>
    54e4: d29ef500     	mov	x0, #0xf7a8             // =63400
    54e8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    54ec: f2ca35e0     	movk	x0, #0x51af, lsl #32
    54f0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    54f4: 940008bb     	bl	0x77e0 <__cfi_slowpath@plt>
    54f8: 17ffffc0     	b	0x53f8 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x1b0>
    54fc: d29ef500     	mov	x0, #0xf7a8             // =63400
    5500: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    5504: f2ca35e0     	movk	x0, #0x51af, lsl #32
    5508: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    550c: 940008b5     	bl	0x77e0 <__cfi_slowpath@plt>
    5510: 17ffffdc     	b	0x5480 <_ZN4QTEE21QTEEGPConnectorClientC2ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j+0x238>
    5514: 940008bf     	bl	0x7810 <__stack_chk_fail@plt>

0000000000005518 <_ZN4QTEE21QTEEGPConnectorClient19QTEEGPDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE>:
    5518: d503233f     	paciasp
    551c: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5520: a9014ff4     	stp	x20, x19, [sp, #0x10]
    5524: 910003fd     	mov	x29, sp
    5528: f9400408     	ldr	x8, [x0, #0x8]
    552c: aa0003f4     	mov	x20, x0
    5530: 91016113     	add	x19, x8, #0x58
    5534: aa1303e0     	mov	x0, x19
    5538: 940008ba     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    553c: b0ffffe1     	adrp	x1, 0x2000
    5540: b0ffffe2     	adrp	x2, 0x2000
    5544: b0ffffe3     	adrp	x3, 0x2000
    5548: 910b8c21     	add	x1, x1, #0x2e3
    554c: 910e3842     	add	x2, x2, #0x38e
    5550: 910ecc63     	add	x3, x3, #0x3b3
    5554: 528000c0     	mov	w0, #0x6                // =6
    5558: 940008b6     	bl	0x7830 <__android_log_print@plt>
    555c: f9400680     	ldr	x0, [x20, #0x8]
    5560: f0000008     	adrp	x8, 0x8000
    5564: 9101a108     	add	x8, x8, #0x68
    5568: 91004108     	add	x8, x8, #0x10
    556c: f9400001     	ldr	x1, [x0]
    5570: eb08003f     	cmp	x1, x8
    5574: 54000101     	b.ne	0x5594 <_ZN4QTEE21QTEEGPConnectorClient19QTEEGPDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x7c>
    5578: 52800021     	mov	w1, #0x1                // =1
    557c: 94000909     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    5580: aa1303e0     	mov	x0, x19
    5584: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    5588: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    558c: d50323bf     	autiasp
    5590: 140008b0     	b	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    5594: aa0003f4     	mov	x20, x0
    5598: d28e5040     	mov	x0, #0x7282             // =29314
    559c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    55a0: f2d31320     	movk	x0, #0x9899, lsl #32
    55a4: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    55a8: 9400088e     	bl	0x77e0 <__cfi_slowpath@plt>
    55ac: aa1403e0     	mov	x0, x20
    55b0: 17fffff2     	b	0x5578 <_ZN4QTEE21QTEEGPConnectorClient19QTEEGPDeathNotifier11serviceDiedEmRKN7android2wpINS2_4hidl4base4V1_05IBaseEEE+0x60>

00000000000055b4 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb>:
    55b4: d503233f     	paciasp
    55b8: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    55bc: f9000bf7     	str	x23, [sp, #0x10]
    55c0: a90257f6     	stp	x22, x21, [sp, #0x20]
    55c4: a9034ff4     	stp	x20, x19, [sp, #0x30]
    55c8: 910003fd     	mov	x29, sp
    55cc: aa0003f5     	mov	x21, x0
    55d0: f8410eb7     	ldr	x23, [x21, #0x10]!
    55d4: f0000016     	adrp	x22, 0x8000
    55d8: 2a0103f4     	mov	w20, w1
    55dc: aa0003f3     	mov	x19, x0
    55e0: 910222d6     	add	x22, x22, #0x88
    55e4: b4000237     	cbz	x23, 0x5628 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x74>
    55e8: f94002e8     	ldr	x8, [x23]
    55ec: f85e8108     	ldur	x8, [x8, #-0x18]
    55f0: 8b0802e0     	add	x0, x23, x8
    55f4: f9400001     	ldr	x1, [x0]
    55f8: 52800028     	mov	w8, #0x1                // =1
    55fc: cb160029     	sub	x9, x1, x22
    5600: d101a129     	sub	x9, x9, #0x68
    5604: 93c91529     	ror	x9, x9, #0x5
    5608: f1003d3f     	cmp	x9, #0xf
    560c: 1ac92108     	lsl	w8, w8, w9
    5610: 52908429     	mov	w9, #0x8421             // =33825
    5614: 0a090108     	and	w8, w8, w9
    5618: 7a409904     	ccmp	w8, #0x0, #0x4, ls
    561c: 54000520     	b.eq	0x56c0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x10c>
    5620: aa1503e1     	mov	x1, x21
    5624: 94000877     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5628: f94002a8     	ldr	x8, [x21]
    562c: eb0802ff     	cmp	x23, x8
    5630: 54000040     	b.eq	0x5638 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x84>
    5634: 9400088f     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    5638: aa1303f5     	mov	x21, x19
    563c: f8408eb7     	ldr	x23, [x21, #0x8]!
    5640: f90006bf     	str	xzr, [x21, #0x8]
    5644: b4000237     	cbz	x23, 0x5688 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0xd4>
    5648: f94002e8     	ldr	x8, [x23]
    564c: f85e8108     	ldur	x8, [x8, #-0x18]
    5650: 8b0802e0     	add	x0, x23, x8
    5654: f9400001     	ldr	x1, [x0]
    5658: cb160028     	sub	x8, x1, x22
    565c: d101a108     	sub	x8, x8, #0x68
    5660: 93c81508     	ror	x8, x8, #0x5
    5664: f1003d1f     	cmp	x8, #0xf
    5668: 540003c8     	b.hi	0x56e0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x12c>
    566c: 52800029     	mov	w9, #0x1                // =1
    5670: 1ac82128     	lsl	w8, w9, w8
    5674: 52908429     	mov	w9, #0x8421             // =33825
    5678: 6a09011f     	tst	w8, w9
    567c: 54000320     	b.eq	0x56e0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x12c>
    5680: aa1503e1     	mov	x1, x21
    5684: 9400085f     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5688: f94002a8     	ldr	x8, [x21]
    568c: eb0802ff     	cmp	x23, x8
    5690: 54000040     	b.eq	0x5698 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0xe4>
    5694: 94000877     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    5698: f90002bf     	str	xzr, [x21]
    569c: 36000074     	tbz	w20, #0x0, 0x56a8 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0xf4>
    56a0: 91020268     	add	x8, x19, #0x80
    56a4: 089ffd1f     	stlrb	wzr, [x8]
    56a8: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    56ac: a94257f6     	ldp	x22, x21, [sp, #0x20]
    56b0: f9400bf7     	ldr	x23, [sp, #0x10]
    56b4: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    56b8: d50323bf     	autiasp
    56bc: d65f03c0     	ret
    56c0: f9000fa0     	str	x0, [x29, #0x18]
    56c4: d29ef500     	mov	x0, #0xf7a8             // =63400
    56c8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    56cc: f2ca35e0     	movk	x0, #0x51af, lsl #32
    56d0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    56d4: 94000843     	bl	0x77e0 <__cfi_slowpath@plt>
    56d8: f9400fa0     	ldr	x0, [x29, #0x18]
    56dc: 17ffffd1     	b	0x5620 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0x6c>
    56e0: aa0003f6     	mov	x22, x0
    56e4: d29ef500     	mov	x0, #0xf7a8             // =63400
    56e8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    56ec: f2ca35e0     	movk	x0, #0x51af, lsl #32
    56f0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    56f4: 9400083b     	bl	0x77e0 <__cfi_slowpath@plt>
    56f8: aa1603e0     	mov	x0, x22
    56fc: 17ffffe1     	b	0x5680 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb+0xcc>

0000000000005700 <_ZN4QTEE21QTEEGPConnectorClientD0Ev>:
    5700: d503233f     	paciasp
    5704: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5708: f9000bf3     	str	x19, [sp, #0x10]
    570c: 910003fd     	mov	x29, sp
    5710: aa0003f3     	mov	x19, x0
    5714: 940008a7     	bl	0x79b0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev@plt>
    5718: aa1303e0     	mov	x0, x19
    571c: f9400bf3     	ldr	x19, [sp, #0x10]
    5720: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5724: d50323bf     	autiasp
    5728: 14000816     	b	0x7780 <_ZdlPv@plt>

000000000000572c <_ZN4QTEE21QTEEGPConnectorClientD2Ev>:
    572c: d503233f     	paciasp
    5730: d10203ff     	sub	sp, sp, #0x80
    5734: a9047bfd     	stp	x29, x30, [sp, #0x40]
    5738: a9055ff8     	stp	x24, x23, [sp, #0x50]
    573c: a90657f6     	stp	x22, x21, [sp, #0x60]
    5740: a9074ff4     	stp	x20, x19, [sp, #0x70]
    5744: 910103fd     	add	x29, sp, #0x40
    5748: d53bd057     	mrs	x23, TPIDR_EL0
    574c: f0000009     	adrp	x9, 0x8000
    5750: f94016e8     	ldr	x8, [x23, #0x28]
    5754: f9445129     	ldr	x9, [x9, #0x8a0]
    5758: aa0003f4     	mov	x20, x0
    575c: f81f83a8     	stur	x8, [x29, #-0x8]
    5760: 91004129     	add	x9, x9, #0x10
    5764: f9000009     	str	x9, [x0]
    5768: 94000896     	bl	0x79c0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>
    576c: aa1403f3     	mov	x19, x20
    5770: f8408e75     	ldr	x21, [x19, #0x8]!
    5774: f0000018     	adrp	x24, 0x8000
    5778: 91022318     	add	x24, x24, #0x88
    577c: b40006f5     	cbz	x21, 0x5858 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x12c>
    5780: f9400e88     	ldr	x8, [x20, #0x18]
    5784: f90007e8     	str	x8, [sp, #0x8]
    5788: b4000228     	cbz	x8, 0x57cc <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0xa0>
    578c: f9400109     	ldr	x9, [x8]
    5790: f85e8129     	ldur	x9, [x9, #-0x18]
    5794: 8b090100     	add	x0, x8, x9
    5798: f9400001     	ldr	x1, [x0]
    579c: cb180028     	sub	x8, x1, x24
    57a0: d101a108     	sub	x8, x8, #0x68
    57a4: 93c81508     	ror	x8, x8, #0x5
    57a8: f1003d1f     	cmp	x8, #0xf
    57ac: 540011a8     	b.hi	0x59e0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x2b4>
    57b0: 52800029     	mov	w9, #0x1                // =1
    57b4: 1ac82128     	lsl	w8, w9, w8
    57b8: 52908429     	mov	w9, #0x8421             // =33825
    57bc: 6a09011f     	tst	w8, w9
    57c0: 54001100     	b.eq	0x59e0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x2b4>
    57c4: 910023e1     	add	x1, sp, #0x8
    57c8: 940007fe     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    57cc: f94002b6     	ldr	x22, [x21]
    57d0: d2949ce0     	mov	x0, #0xa4e7             // =42215
    57d4: f2b92280     	movk	x0, #0xc914, lsl #16
    57d8: f2dad380     	movk	x0, #0xd69c, lsl #32
    57dc: f2fc22e0     	movk	x0, #0xe117, lsl #48
    57e0: aa1603e1     	mov	x1, x22
    57e4: 940007ff     	bl	0x77e0 <__cfi_slowpath@plt>
    57e8: f9402ac9     	ldr	x9, [x22, #0x50]
    57ec: 910043e8     	add	x8, sp, #0x10
    57f0: 910023e1     	add	x1, sp, #0x8
    57f4: aa1503e0     	mov	x0, x21
    57f8: d63f0120     	blr	x9
    57fc: 910043e0     	add	x0, sp, #0x10
    5800: 940007fc     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    5804: f94007e8     	ldr	x8, [sp, #0x8]
    5808: b4000248     	cbz	x8, 0x5850 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x124>
    580c: f9400109     	ldr	x9, [x8]
    5810: f85e8129     	ldur	x9, [x9, #-0x18]
    5814: 8b090115     	add	x21, x8, x9
    5818: f94002a1     	ldr	x1, [x21]
    581c: cb180028     	sub	x8, x1, x24
    5820: d101a108     	sub	x8, x8, #0x68
    5824: 93c81508     	ror	x8, x8, #0x5
    5828: f1003d1f     	cmp	x8, #0xf
    582c: 54000ea8     	b.hi	0x5a00 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x2d4>
    5830: 52800029     	mov	w9, #0x1                // =1
    5834: 1ac82128     	lsl	w8, w9, w8
    5838: 52908429     	mov	w9, #0x8421             // =33825
    583c: 6a09011f     	tst	w8, w9
    5840: 54000e00     	b.eq	0x5a00 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x2d4>
    5844: 910023e1     	add	x1, sp, #0x8
    5848: aa1503e0     	mov	x0, x21
    584c: 940007ed     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5850: 91020288     	add	x8, x20, #0x80
    5854: 089ffd1f     	stlrb	wzr, [x8]
    5858: 91016280     	add	x0, x20, #0x58
    585c: 94000825     	bl	0x78f0 <_ZNSt3__15mutexD1Ev@plt>
    5860: 3940e288     	ldrb	w8, [x20, #0x38]
    5864: 36000068     	tbz	w8, #0x0, 0x5870 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x144>
    5868: f9402680     	ldr	x0, [x20, #0x48]
    586c: 940007c5     	bl	0x7780 <_ZdlPv@plt>
    5870: 39408288     	ldrb	w8, [x20, #0x20]
    5874: 36000068     	tbz	w8, #0x0, 0x5880 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x154>
    5878: f9401a80     	ldr	x0, [x20, #0x30]
    587c: 940007c1     	bl	0x7780 <_ZdlPv@plt>
    5880: aa1403f5     	mov	x21, x20
    5884: f8418ea8     	ldr	x8, [x21, #0x18]!
    5888: b4000228     	cbz	x8, 0x58cc <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x1a0>
    588c: f9400109     	ldr	x9, [x8]
    5890: f85e8129     	ldur	x9, [x9, #-0x18]
    5894: 8b090100     	add	x0, x8, x9
    5898: f9400001     	ldr	x1, [x0]
    589c: cb180028     	sub	x8, x1, x24
    58a0: d101a108     	sub	x8, x8, #0x68
    58a4: 93c81508     	ror	x8, x8, #0x5
    58a8: f1003d1f     	cmp	x8, #0xf
    58ac: 54000728     	b.hi	0x5990 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x264>
    58b0: 52800029     	mov	w9, #0x1                // =1
    58b4: 1ac82128     	lsl	w8, w9, w8
    58b8: 52908429     	mov	w9, #0x8421             // =33825
    58bc: 6a09011f     	tst	w8, w9
    58c0: 54000680     	b.eq	0x5990 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x264>
    58c4: aa1503e1     	mov	x1, x21
    58c8: 940007ce     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    58cc: f8410e88     	ldr	x8, [x20, #0x10]!
    58d0: b4000248     	cbz	x8, 0x5918 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x1ec>
    58d4: f9400109     	ldr	x9, [x8]
    58d8: f85e8129     	ldur	x9, [x9, #-0x18]
    58dc: 8b090115     	add	x21, x8, x9
    58e0: f94002a1     	ldr	x1, [x21]
    58e4: cb180028     	sub	x8, x1, x24
    58e8: d101a108     	sub	x8, x8, #0x68
    58ec: 93c81508     	ror	x8, x8, #0x5
    58f0: f1003d1f     	cmp	x8, #0xf
    58f4: 540005e8     	b.hi	0x59b0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x284>
    58f8: 52800029     	mov	w9, #0x1                // =1
    58fc: 1ac82128     	lsl	w8, w9, w8
    5900: 52908429     	mov	w9, #0x8421             // =33825
    5904: 6a09011f     	tst	w8, w9
    5908: 54000540     	b.eq	0x59b0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x284>
    590c: aa1503e0     	mov	x0, x21
    5910: aa1403e1     	mov	x1, x20
    5914: 940007bb     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5918: f9400268     	ldr	x8, [x19]
    591c: b4000248     	cbz	x8, 0x5964 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x238>
    5920: f9400109     	ldr	x9, [x8]
    5924: f85e8129     	ldur	x9, [x9, #-0x18]
    5928: 8b090114     	add	x20, x8, x9
    592c: f9400281     	ldr	x1, [x20]
    5930: cb180028     	sub	x8, x1, x24
    5934: d101a108     	sub	x8, x8, #0x68
    5938: 93c81508     	ror	x8, x8, #0x5
    593c: f1003d1f     	cmp	x8, #0xf
    5940: 54000448     	b.hi	0x59c8 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x29c>
    5944: 52800029     	mov	w9, #0x1                // =1
    5948: 1ac82128     	lsl	w8, w9, w8
    594c: 52908429     	mov	w9, #0x8421             // =33825
    5950: 6a09011f     	tst	w8, w9
    5954: 540003a0     	b.eq	0x59c8 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x29c>
    5958: aa1403e0     	mov	x0, x20
    595c: aa1303e1     	mov	x1, x19
    5960: 940007a8     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5964: f94016e8     	ldr	x8, [x23, #0x28]
    5968: f85f83a9     	ldur	x9, [x29, #-0x8]
    596c: eb09011f     	cmp	x8, x9
    5970: 54000541     	b.ne	0x5a18 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x2ec>
    5974: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    5978: a94657f6     	ldp	x22, x21, [sp, #0x60]
    597c: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    5980: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    5984: 910203ff     	add	sp, sp, #0x80
    5988: d50323bf     	autiasp
    598c: d65f03c0     	ret
    5990: aa0003f6     	mov	x22, x0
    5994: d29ef500     	mov	x0, #0xf7a8             // =63400
    5998: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    599c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    59a0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    59a4: 9400078f     	bl	0x77e0 <__cfi_slowpath@plt>
    59a8: aa1603e0     	mov	x0, x22
    59ac: 17ffffc6     	b	0x58c4 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x198>
    59b0: d29ef500     	mov	x0, #0xf7a8             // =63400
    59b4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    59b8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    59bc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    59c0: 94000788     	bl	0x77e0 <__cfi_slowpath@plt>
    59c4: 17ffffd2     	b	0x590c <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x1e0>
    59c8: d29ef500     	mov	x0, #0xf7a8             // =63400
    59cc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    59d0: f2ca35e0     	movk	x0, #0x51af, lsl #32
    59d4: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    59d8: 94000782     	bl	0x77e0 <__cfi_slowpath@plt>
    59dc: 17ffffdf     	b	0x5958 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x22c>
    59e0: aa0003f6     	mov	x22, x0
    59e4: d29ef500     	mov	x0, #0xf7a8             // =63400
    59e8: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    59ec: f2ca35e0     	movk	x0, #0x51af, lsl #32
    59f0: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    59f4: 9400077b     	bl	0x77e0 <__cfi_slowpath@plt>
    59f8: aa1603e0     	mov	x0, x22
    59fc: 17ffff72     	b	0x57c4 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x98>
    5a00: d29ef500     	mov	x0, #0xf7a8             // =63400
    5a04: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    5a08: f2ca35e0     	movk	x0, #0x51af, lsl #32
    5a0c: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    5a10: 94000774     	bl	0x77e0 <__cfi_slowpath@plt>
    5a14: 17ffff8c     	b	0x5844 <_ZN4QTEE21QTEEGPConnectorClientD2Ev+0x118>
    5a18: 9400077e     	bl	0x7810 <__stack_chk_fail@plt>

0000000000005a1c <_ZN4QTEE21QTEEGPConnectorClient6unloadEv>:
    5a1c: d503233f     	paciasp
    5a20: d101c3ff     	sub	sp, sp, #0x70
    5a24: a9037bfd     	stp	x29, x30, [sp, #0x30]
    5a28: a9045ff8     	stp	x24, x23, [sp, #0x40]
    5a2c: a90557f6     	stp	x22, x21, [sp, #0x50]
    5a30: a9064ff4     	stp	x20, x19, [sp, #0x60]
    5a34: 9100c3fd     	add	x29, sp, #0x30
    5a38: d53bd058     	mrs	x24, TPIDR_EL0
    5a3c: f9401708     	ldr	x8, [x24, #0x28]
    5a40: 91016013     	add	x19, x0, #0x58
    5a44: aa0003f5     	mov	x21, x0
    5a48: aa1303e0     	mov	x0, x19
    5a4c: f81f83a8     	stur	x8, [x29, #-0x8]
    5a50: 94000774     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    5a54: aa1503f4     	mov	x20, x21
    5a58: f8410e96     	ldr	x22, [x20, #0x10]!
    5a5c: 3901169f     	strb	wzr, [x20, #0x45]
    5a60: b40008d6     	cbz	x22, 0x5b78 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x15c>
    5a64: 6f00e400     	movi	v0.2d, #0000000000000000
    5a68: f90013ff     	str	xzr, [sp, #0x20]
    5a6c: ad0003e0     	stp	q0, q0, [sp]
    5a70: f94002d7     	ldr	x23, [x22]
    5a74: d29c82e0     	mov	x0, #0xe417             // =58391
    5a78: f2ad6c40     	movk	x0, #0x6b62, lsl #16
    5a7c: f2de7860     	movk	x0, #0xf3c3, lsl #32
    5a80: f2ef4680     	movk	x0, #0x7a34, lsl #48
    5a84: aa1703e1     	mov	x1, x23
    5a88: 94000756     	bl	0x77e0 <__cfi_slowpath@plt>
    5a8c: f94036e9     	ldr	x9, [x23, #0x68]
    5a90: 910003e8     	mov	x8, sp
    5a94: aa1603e0     	mov	x0, x22
    5a98: d63f0120     	blr	x9
    5a9c: b94003e8     	ldr	w8, [sp]
    5aa0: 52800029     	mov	w9, #0x1                // =1
    5aa4: 390083e9     	strb	w9, [sp, #0x20]
    5aa8: 34000308     	cbz	w8, 0x5b08 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0xec>
    5aac: aa1503e8     	mov	x8, x21
    5ab0: 38438d09     	ldrb	w9, [x8, #0x38]!
    5ab4: 37000069     	tbnz	w9, #0x0, 0x5ac0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0xa4>
    5ab8: 91000504     	add	x4, x8, #0x1
    5abc: 14000002     	b	0x5ac4 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0xa8>
    5ac0: f94026a4     	ldr	x4, [x21, #0x48]
    5ac4: b0ffffe1     	adrp	x1, 0x2000
    5ac8: b0ffffe2     	adrp	x2, 0x2000
    5acc: b0ffffe3     	adrp	x3, 0x2000
    5ad0: 910b8c21     	add	x1, x1, #0x2e3
    5ad4: 91116042     	add	x2, x2, #0x458
    5ad8: 9110fc63     	add	x3, x3, #0x43f
    5adc: 528000c0     	mov	w0, #0x6                // =6
    5ae0: 94000754     	bl	0x7830 <__android_log_print@plt>
    5ae4: f94002a1     	ldr	x1, [x21]
    5ae8: f0000008     	adrp	x8, 0x8000
    5aec: 9101a108     	add	x8, x8, #0x68
    5af0: 91004108     	add	x8, x8, #0x10
    5af4: eb08003f     	cmp	x1, x8
    5af8: 54000661     	b.ne	0x5bc4 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x1a8>
    5afc: aa1503e0     	mov	x0, x21
    5b00: 2a1f03e1     	mov	w1, wzr
    5b04: 940007a7     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    5b08: f9400296     	ldr	x22, [x20]
    5b0c: b4000296     	cbz	x22, 0x5b5c <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x140>
    5b10: f94002c8     	ldr	x8, [x22]
    5b14: f85e8108     	ldur	x8, [x8, #-0x18]
    5b18: 8b0802d5     	add	x21, x22, x8
    5b1c: f94002a1     	ldr	x1, [x21]
    5b20: f0000008     	adrp	x8, 0x8000
    5b24: 91022108     	add	x8, x8, #0x88
    5b28: cb080028     	sub	x8, x1, x8
    5b2c: d101a108     	sub	x8, x8, #0x68
    5b30: 93c81508     	ror	x8, x8, #0x5
    5b34: f1003d1f     	cmp	x8, #0xf
    5b38: 540003a8     	b.hi	0x5bac <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x190>
    5b3c: 52800029     	mov	w9, #0x1                // =1
    5b40: 1ac82128     	lsl	w8, w9, w8
    5b44: 52908429     	mov	w9, #0x8421             // =33825
    5b48: 6a09011f     	tst	w8, w9
    5b4c: 54000300     	b.eq	0x5bac <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x190>
    5b50: aa1503e0     	mov	x0, x21
    5b54: aa1403e1     	mov	x1, x20
    5b58: 9400072a     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    5b5c: f9400288     	ldr	x8, [x20]
    5b60: eb0802df     	cmp	x22, x8
    5b64: 54000040     	b.eq	0x5b6c <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x150>
    5b68: 94000742     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    5b6c: 910003e0     	mov	x0, sp
    5b70: f900029f     	str	xzr, [x20]
    5b74: 9400071f     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    5b78: aa1303e0     	mov	x0, x19
    5b7c: 94000735     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    5b80: f9401708     	ldr	x8, [x24, #0x28]
    5b84: f85f83a9     	ldur	x9, [x29, #-0x8]
    5b88: eb09011f     	cmp	x8, x9
    5b8c: 54000281     	b.ne	0x5bdc <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x1c0>
    5b90: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    5b94: a94557f6     	ldp	x22, x21, [sp, #0x50]
    5b98: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    5b9c: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    5ba0: 9101c3ff     	add	sp, sp, #0x70
    5ba4: d50323bf     	autiasp
    5ba8: d65f03c0     	ret
    5bac: d29ef500     	mov	x0, #0xf7a8             // =63400
    5bb0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    5bb4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    5bb8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    5bbc: 94000709     	bl	0x77e0 <__cfi_slowpath@plt>
    5bc0: 17ffffe4     	b	0x5b50 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0x134>
    5bc4: d28e5040     	mov	x0, #0x7282             // =29314
    5bc8: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5bcc: f2d31320     	movk	x0, #0x9899, lsl #32
    5bd0: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5bd4: 94000703     	bl	0x77e0 <__cfi_slowpath@plt>
    5bd8: 17ffffc9     	b	0x5afc <_ZN4QTEE21QTEEGPConnectorClient6unloadEv+0xe0>
    5bdc: 9400070d     	bl	0x7810 <__stack_chk_fail@plt>

0000000000005be0 <_ZN4QTEE21QTEEGPConnectorClient19QTEEGPDeathNotifierC1ERS0_>:
    5be0: d503233f     	paciasp
    5be4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5be8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    5bec: 910003fd     	mov	x29, sp
    5bf0: aa0003f4     	mov	x20, x0
    5bf4: 91004000     	add	x0, x0, #0x10
    5bf8: aa0103f3     	mov	x19, x1
    5bfc: 940006e9     	bl	0x77a0 <_ZN7android7RefBaseC2Ev@plt>
    5c00: f0000008     	adrp	x8, 0x8000
    5c04: f9445508     	ldr	x8, [x8, #0x8a8]
    5c08: 91006109     	add	x9, x8, #0x18
    5c0c: 9101a108     	add	x8, x8, #0x68
    5c10: a900a293     	stp	x19, x8, [x20, #0x8]
    5c14: f9000289     	str	x9, [x20]
    5c18: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    5c1c: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5c20: d50323bf     	autiasp
    5c24: d65f03c0     	ret

0000000000005c28 <_ZN4QTEE21QTEEGPConnectorClient4loadEv>:
    5c28: d503233f     	paciasp
    5c2c: d10103ff     	sub	sp, sp, #0x40
    5c30: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5c34: a90257f6     	stp	x22, x21, [sp, #0x20]
    5c38: a9034ff4     	stp	x20, x19, [sp, #0x30]
    5c3c: 910043fd     	add	x29, sp, #0x10
    5c40: d53bd056     	mrs	x22, TPIDR_EL0
    5c44: f94016c8     	ldr	x8, [x22, #0x28]
    5c48: 91016014     	add	x20, x0, #0x58
    5c4c: aa0003f3     	mov	x19, x0
    5c50: aa1403e0     	mov	x0, x20
    5c54: f90007e8     	str	x8, [sp, #0x8]
    5c58: 940006f2     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    5c5c: f9400261     	ldr	x1, [x19]
    5c60: f0000008     	adrp	x8, 0x8000
    5c64: 9101a108     	add	x8, x8, #0x68
    5c68: 91004115     	add	x21, x8, #0x10
    5c6c: eb15003f     	cmp	x1, x21
    5c70: 540002c1     	b.ne	0x5cc8 <_ZN4QTEE21QTEEGPConnectorClient4loadEv+0xa0>
    5c74: eb15003f     	cmp	x1, x21
    5c78: b90007ff     	str	wzr, [sp, #0x4]
    5c7c: 54000341     	b.ne	0x5ce4 <_ZN4QTEE21QTEEGPConnectorClient4loadEv+0xbc>
    5c80: 910013e1     	add	x1, sp, #0x4
    5c84: aa1303e0     	mov	x0, x19
    5c88: 94000752     	bl	0x79d0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi@plt>
    5c8c: 12000015     	and	w21, w0, #0x1
    5c90: aa1403e0     	mov	x0, x20
    5c94: 39015675     	strb	w21, [x19, #0x55]
    5c98: 940006ee     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    5c9c: f94016c8     	ldr	x8, [x22, #0x28]
    5ca0: f94007e9     	ldr	x9, [sp, #0x8]
    5ca4: eb09011f     	cmp	x8, x9
    5ca8: 540002a1     	b.ne	0x5cfc <_ZN4QTEE21QTEEGPConnectorClient4loadEv+0xd4>
    5cac: 2a1503e0     	mov	w0, w21
    5cb0: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    5cb4: a94257f6     	ldp	x22, x21, [sp, #0x20]
    5cb8: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    5cbc: 910103ff     	add	sp, sp, #0x40
    5cc0: d50323bf     	autiasp
    5cc4: d65f03c0     	ret
    5cc8: d28e5040     	mov	x0, #0x7282             // =29314
    5ccc: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5cd0: f2d31320     	movk	x0, #0x9899, lsl #32
    5cd4: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5cd8: 940006c2     	bl	0x77e0 <__cfi_slowpath@plt>
    5cdc: f9400261     	ldr	x1, [x19]
    5ce0: 17ffffe5     	b	0x5c74 <_ZN4QTEE21QTEEGPConnectorClient4loadEv+0x4c>
    5ce4: d28e5040     	mov	x0, #0x7282             // =29314
    5ce8: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5cec: f2d31320     	movk	x0, #0x9899, lsl #32
    5cf0: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5cf4: 940006bb     	bl	0x77e0 <__cfi_slowpath@plt>
    5cf8: 17ffffe2     	b	0x5c80 <_ZN4QTEE21QTEEGPConnectorClient4loadEv+0x58>
    5cfc: 940006c5     	bl	0x7810 <__stack_chk_fail@plt>

0000000000005d00 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi>:
    5d00: d503233f     	paciasp
    5d04: d103c3ff     	sub	sp, sp, #0xf0
    5d08: a90a7bfd     	stp	x29, x30, [sp, #0xa0]
    5d0c: f9005bf9     	str	x25, [sp, #0xb0]
    5d10: a90c5ff8     	stp	x24, x23, [sp, #0xc0]
    5d14: a90d57f6     	stp	x22, x21, [sp, #0xd0]
    5d18: a90e4ff4     	stp	x20, x19, [sp, #0xe0]
    5d1c: 910283fd     	add	x29, sp, #0xa0
    5d20: d53bd058     	mrs	x24, TPIDR_EL0
    5d24: f9401708     	ldr	x8, [x24, #0x28]
    5d28: 52b00009     	mov	w9, #-0x80000000        // =-2147483648
    5d2c: aa0003f3     	mov	x19, x0
    5d30: f81f83a8     	stur	x8, [x29, #-0x8]
    5d34: b9000fe9     	str	w9, [sp, #0xc]
    5d38: f9400415     	ldr	x21, [x0, #0x8]
    5d3c: b4000555     	cbz	x21, 0x5de4 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0xe4>
    5d40: aa0103f4     	mov	x20, x1
    5d44: 6f00e400     	movi	v0.2d, #0000000000000000
    5d48: 91008261     	add	x1, x19, #0x20
    5d4c: 910083e0     	add	x0, sp, #0x20
    5d50: f9002bff     	str	xzr, [sp, #0x50]
    5d54: ad0183e0     	stp	q0, q0, [sp, #0x30]
    5d58: 940006d2     	bl	0x78a0 <_ZN7android8hardware11hidl_stringC1ERKNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEE@plt>
    5d5c: 9100e261     	add	x1, x19, #0x38
    5d60: 910043e0     	add	x0, sp, #0x10
    5d64: 940006cf     	bl	0x78a0 <_ZN7android8hardware11hidl_stringC1ERKNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEE@plt>
    5d68: f0000008     	adrp	x8, 0x8000
    5d6c: 910d2108     	add	x8, x8, #0x348
    5d70: 910033e9     	add	x9, sp, #0xc
    5d74: d10103b9     	sub	x25, x29, #0x40
    5d78: 91004108     	add	x8, x8, #0x10
    5d7c: b9405276     	ldr	w22, [x19, #0x50]
    5d80: a93c27a8     	stp	x8, x9, [x29, #-0x40]
    5d84: f81d03b3     	stur	x19, [x29, #-0x30]
    5d88: f81e03b9     	stur	x25, [x29, #-0x20]
    5d8c: f94002b7     	ldr	x23, [x21]
    5d90: d2949ce0     	mov	x0, #0xa4e7             // =42215
    5d94: f2b92280     	movk	x0, #0xc914, lsl #16
    5d98: f2dad380     	movk	x0, #0xd69c, lsl #32
    5d9c: f2fc22e0     	movk	x0, #0xe117, lsl #48
    5da0: aa1703e1     	mov	x1, x23
    5da4: 9400068f     	bl	0x77e0 <__cfi_slowpath@plt>
    5da8: f94036e9     	ldr	x9, [x23, #0x68]
    5dac: 9100c3e8     	add	x8, sp, #0x30
    5db0: 910083e1     	add	x1, sp, #0x20
    5db4: 910043e2     	add	x2, sp, #0x10
    5db8: d10103a4     	sub	x4, x29, #0x40
    5dbc: aa1503e0     	mov	x0, x21
    5dc0: 2a1603e3     	mov	w3, w22
    5dc4: d63f0120     	blr	x9
    5dc8: f85e03a0     	ldur	x0, [x29, #-0x20]
    5dcc: eb00033f     	cmp	x25, x0
    5dd0: 54000300     	b.eq	0x5e30 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x130>
    5dd4: b4000340     	cbz	x0, 0x5e3c <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x13c>
    5dd8: f9400008     	ldr	x8, [x0]
    5ddc: f9401508     	ldr	x8, [x8, #0x28]
    5de0: 14000016     	b	0x5e38 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x138>
    5de4: b0ffffe1     	adrp	x1, 0x2000
    5de8: b0ffffe2     	adrp	x2, 0x2000
    5dec: b0ffffe3     	adrp	x3, 0x2000
    5df0: 910b8c21     	add	x1, x1, #0x2e3
    5df4: 910f3042     	add	x2, x2, #0x3cc
    5df8: 910b7063     	add	x3, x3, #0x2dc
    5dfc: 528000c0     	mov	w0, #0x6                // =6
    5e00: 9400068c     	bl	0x7830 <__android_log_print@plt>
    5e04: f9400261     	ldr	x1, [x19]
    5e08: f0000008     	adrp	x8, 0x8000
    5e0c: 9101a108     	add	x8, x8, #0x68
    5e10: 91004108     	add	x8, x8, #0x10
    5e14: eb08003f     	cmp	x1, x8
    5e18: 54000961     	b.ne	0x5f44 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x244>
    5e1c: 52800021     	mov	w1, #0x1                // =1
    5e20: aa1303e0     	mov	x0, x19
    5e24: 940006df     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    5e28: 2a1f03f3     	mov	w19, wzr
    5e2c: 14000033     	b	0x5ef8 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1f8>
    5e30: f9400008     	ldr	x8, [x0]
    5e34: f9401108     	ldr	x8, [x8, #0x20]
    5e38: d63f0100     	blr	x8
    5e3c: 910043e0     	add	x0, sp, #0x10
    5e40: 9400069c     	bl	0x78b0 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    5e44: 910083e0     	add	x0, sp, #0x20
    5e48: 9400069a     	bl	0x78b0 <_ZN7android8hardware11hidl_stringD1Ev@plt>
    5e4c: b94033e8     	ldr	w8, [sp, #0x30]
    5e50: 52800029     	mov	w9, #0x1                // =1
    5e54: 390143e9     	strb	w9, [sp, #0x50]
    5e58: 34000288     	cbz	w8, 0x5ea8 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1a8>
    5e5c: b0ffffe1     	adrp	x1, 0x2000
    5e60: b0ffffe2     	adrp	x2, 0x2000
    5e64: b0ffffe3     	adrp	x3, 0x2000
    5e68: 910b8c21     	add	x1, x1, #0x2e3
    5e6c: 91126442     	add	x2, x2, #0x499
    5e70: 910b7063     	add	x3, x3, #0x2dc
    5e74: 528000c0     	mov	w0, #0x6                // =6
    5e78: 9400066e     	bl	0x7830 <__android_log_print@plt>
    5e7c: f9400261     	ldr	x1, [x19]
    5e80: f0000008     	adrp	x8, 0x8000
    5e84: 9101a108     	add	x8, x8, #0x68
    5e88: 91004108     	add	x8, x8, #0x10
    5e8c: eb08003f     	cmp	x1, x8
    5e90: 540004e1     	b.ne	0x5f2c <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x22c>
    5e94: aa1303e0     	mov	x0, x19
    5e98: 2a1f03e1     	mov	w1, wzr
    5e9c: 940006c1     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    5ea0: 2a1f03f3     	mov	w19, wzr
    5ea4: 14000013     	b	0x5ef0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1f0>
    5ea8: b9400fe4     	ldr	w4, [sp, #0xc]
    5eac: 34000184     	cbz	w4, 0x5edc <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1dc>
    5eb0: b0ffffe1     	adrp	x1, 0x2000
    5eb4: b0ffffe2     	adrp	x2, 0x2000
    5eb8: b0ffffe3     	adrp	x3, 0x2000
    5ebc: 910b8c21     	add	x1, x1, #0x2e3
    5ec0: 910d6042     	add	x2, x2, #0x358
    5ec4: 910b7063     	add	x3, x3, #0x2dc
    5ec8: 528000c0     	mov	w0, #0x6                // =6
    5ecc: 94000659     	bl	0x7830 <__android_log_print@plt>
    5ed0: b9400fe8     	ldr	w8, [sp, #0xc]
    5ed4: 2a1f03f3     	mov	w19, wzr
    5ed8: 14000005     	b	0x5eec <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1ec>
    5edc: f9400a68     	ldr	x8, [x19, #0x10]
    5ee0: b4fffe88     	cbz	x8, 0x5eb0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x1b0>
    5ee4: 2a1f03e8     	mov	w8, wzr
    5ee8: 52800033     	mov	w19, #0x1               // =1
    5eec: b9000288     	str	w8, [x20]
    5ef0: 9100c3e0     	add	x0, sp, #0x30
    5ef4: 9400063f     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    5ef8: f9401708     	ldr	x8, [x24, #0x28]
    5efc: f85f83a9     	ldur	x9, [x29, #-0x8]
    5f00: eb09011f     	cmp	x8, x9
    5f04: 540002c1     	b.ne	0x5f5c <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x25c>
    5f08: 2a1303e0     	mov	w0, w19
    5f0c: a94e4ff4     	ldp	x20, x19, [sp, #0xe0]
    5f10: a94d57f6     	ldp	x22, x21, [sp, #0xd0]
    5f14: a94c5ff8     	ldp	x24, x23, [sp, #0xc0]
    5f18: f9405bf9     	ldr	x25, [sp, #0xb0]
    5f1c: a94a7bfd     	ldp	x29, x30, [sp, #0xa0]
    5f20: 9103c3ff     	add	sp, sp, #0xf0
    5f24: d50323bf     	autiasp
    5f28: d65f03c0     	ret
    5f2c: d28e5040     	mov	x0, #0x7282             // =29314
    5f30: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5f34: f2d31320     	movk	x0, #0x9899, lsl #32
    5f38: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5f3c: 94000629     	bl	0x77e0 <__cfi_slowpath@plt>
    5f40: 17ffffd5     	b	0x5e94 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x194>
    5f44: d28e5040     	mov	x0, #0x7282             // =29314
    5f48: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5f4c: f2d31320     	movk	x0, #0x9899, lsl #32
    5f50: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5f54: 94000623     	bl	0x77e0 <__cfi_slowpath@plt>
    5f58: 17ffffb1     	b	0x5e1c <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi+0x11c>
    5f5c: 9400062d     	bl	0x7810 <__stack_chk_fail@plt>
    5f60: d503233f     	paciasp
    5f64: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    5f68: f9000bf3     	str	x19, [sp, #0x10]
    5f6c: 910003fd     	mov	x29, sp
    5f70: aa0003f3     	mov	x19, x0
    5f74: 52800300     	mov	w0, #0x18               // =24
    5f78: 94000606     	bl	0x7790 <_Znwm@plt>
    5f7c: f0000008     	adrp	x8, 0x8000
    5f80: 910d2108     	add	x8, x8, #0x348
    5f84: 91004108     	add	x8, x8, #0x10
    5f88: f9000008     	str	x8, [x0]
    5f8c: 3cc08260     	ldur	q0, [x19, #0x8]
    5f90: f9400bf3     	ldr	x19, [sp, #0x10]
    5f94: 3c808000     	stur	q0, [x0, #0x8]
    5f98: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5f9c: d50323bf     	autiasp
    5fa0: d65f03c0     	ret
    5fa4: d503245f     	bti	c
    5fa8: f0000008     	adrp	x8, 0x8000
    5fac: 910d2108     	add	x8, x8, #0x348
    5fb0: 91004108     	add	x8, x8, #0x10
    5fb4: f9000028     	str	x8, [x1]
    5fb8: 3cc08000     	ldur	q0, [x0, #0x8]
    5fbc: 3c808020     	stur	q0, [x1, #0x8]
    5fc0: d65f03c0     	ret
    5fc4: d503245f     	bti	c
    5fc8: a940a809     	ldp	x9, x10, [x0, #0x8]
    5fcc: b9400028     	ldr	w8, [x1]
    5fd0: 3940004b     	ldrb	w11, [x2]
    5fd4: aa0303e1     	mov	x1, x3
    5fd8: 91004140     	add	x0, x10, #0x10
    5fdc: b9000128     	str	w8, [x9]
    5fe0: 3901514b     	strb	w11, [x10, #0x54]
    5fe4: 1400067f     	b	0x79e0 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_@plt>

0000000000005fe8 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_>:
    5fe8: d503233f     	paciasp
    5fec: d10103ff     	sub	sp, sp, #0x40
    5ff0: a9017bfd     	stp	x29, x30, [sp, #0x10]
    5ff4: a90257f6     	stp	x22, x21, [sp, #0x20]
    5ff8: a9034ff4     	stp	x20, x19, [sp, #0x30]
    5ffc: 910043fd     	add	x29, sp, #0x10
    6000: f9400015     	ldr	x21, [x0]
    6004: f9400034     	ldr	x20, [x1]
    6008: d0000016     	adrp	x22, 0x8000
    600c: aa0003f3     	mov	x19, x0
    6010: 910222d6     	add	x22, x22, #0x88
    6014: b4000234     	cbz	x20, 0x6058 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0x70>
    6018: f9400288     	ldr	x8, [x20]
    601c: f85e8108     	ldur	x8, [x8, #-0x18]
    6020: 8b080280     	add	x0, x20, x8
    6024: f9400001     	ldr	x1, [x0]
    6028: 52800028     	mov	w8, #0x1                // =1
    602c: cb160029     	sub	x9, x1, x22
    6030: d101a129     	sub	x9, x9, #0x68
    6034: 93c91529     	ror	x9, x9, #0x5
    6038: f1003d3f     	cmp	x9, #0xf
    603c: 1ac92108     	lsl	w8, w8, w9
    6040: 52908429     	mov	w9, #0x8421             // =33825
    6044: 0a090108     	and	w8, w8, w9
    6048: 7a409904     	ccmp	w8, #0x0, #0x4, ls
    604c: 54000400     	b.eq	0x60cc <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0xe4>
    6050: aa1303e1     	mov	x1, x19
    6054: 940005db     	bl	0x77c0 <_ZNK7android7RefBase9incStrongEPKv@plt>
    6058: b4000235     	cbz	x21, 0x609c <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0xb4>
    605c: f94002a8     	ldr	x8, [x21]
    6060: f85e8108     	ldur	x8, [x8, #-0x18]
    6064: 8b0802a0     	add	x0, x21, x8
    6068: f9400001     	ldr	x1, [x0]
    606c: cb160028     	sub	x8, x1, x22
    6070: d101a108     	sub	x8, x8, #0x68
    6074: 93c81508     	ror	x8, x8, #0x5
    6078: f1003d1f     	cmp	x8, #0xf
    607c: 54000388     	b.hi	0x60ec <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0x104>
    6080: 52800029     	mov	w9, #0x1                // =1
    6084: 1ac82128     	lsl	w8, w9, w8
    6088: 52908429     	mov	w9, #0x8421             // =33825
    608c: 6a09011f     	tst	w8, w9
    6090: 540002e0     	b.eq	0x60ec <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0x104>
    6094: aa1303e1     	mov	x1, x19
    6098: 940005da     	bl	0x7800 <_ZNK7android7RefBase9decStrongEPKv@plt>
    609c: f9400268     	ldr	x8, [x19]
    60a0: eb0802bf     	cmp	x21, x8
    60a4: 54000040     	b.eq	0x60ac <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0xc4>
    60a8: 940005f2     	bl	0x7870 <_ZN7android14sp_report_raceEv@plt>
    60ac: f9000274     	str	x20, [x19]
    60b0: aa1303e0     	mov	x0, x19
    60b4: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    60b8: a94257f6     	ldp	x22, x21, [sp, #0x20]
    60bc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    60c0: 910103ff     	add	sp, sp, #0x40
    60c4: d50323bf     	autiasp
    60c8: d65f03c0     	ret
    60cc: f90007e0     	str	x0, [sp, #0x8]
    60d0: d29ef500     	mov	x0, #0xf7a8             // =63400
    60d4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    60d8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    60dc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    60e0: 940005c0     	bl	0x77e0 <__cfi_slowpath@plt>
    60e4: f94007e0     	ldr	x0, [sp, #0x8]
    60e8: 17ffffda     	b	0x6050 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0x68>
    60ec: aa0003f6     	mov	x22, x0
    60f0: d29ef500     	mov	x0, #0xf7a8             // =63400
    60f4: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    60f8: f2ca35e0     	movk	x0, #0x51af, lsl #32
    60fc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    6100: 940005b8     	bl	0x77e0 <__cfi_slowpath@plt>
    6104: aa1603e0     	mov	x0, x22
    6108: 17ffffe3     	b	0x6094 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_+0xac>

000000000000610c <_ZN4QTEE21QTEEGPConnectorClient6doLoadEv>:
    610c: d503233f     	paciasp
    6110: d10103ff     	sub	sp, sp, #0x40
    6114: a9027bfd     	stp	x29, x30, [sp, #0x20]
    6118: f9001bf3     	str	x19, [sp, #0x30]
    611c: 910083fd     	add	x29, sp, #0x20
    6120: d53bd053     	mrs	x19, TPIDR_EL0
    6124: f9401668     	ldr	x8, [x19, #0x28]
    6128: f81f83a8     	stur	x8, [x29, #-0x8]
    612c: b81f43bf     	stur	wzr, [x29, #-0xc]
    6130: f9400001     	ldr	x1, [x0]
    6134: d0000008     	adrp	x8, 0x8000
    6138: 9101a108     	add	x8, x8, #0x68
    613c: 91004108     	add	x8, x8, #0x10
    6140: eb08003f     	cmp	x1, x8
    6144: 540001a1     	b.ne	0x6178 <_ZN4QTEE21QTEEGPConnectorClient6doLoadEv+0x6c>
    6148: d10033a1     	sub	x1, x29, #0xc
    614c: 94000621     	bl	0x79d0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi@plt>
    6150: f9401668     	ldr	x8, [x19, #0x28]
    6154: f85f83a9     	ldur	x9, [x29, #-0x8]
    6158: eb09011f     	cmp	x8, x9
    615c: 540001e1     	b.ne	0x6198 <_ZN4QTEE21QTEEGPConnectorClient6doLoadEv+0x8c>
    6160: f9401bf3     	ldr	x19, [sp, #0x30]
    6164: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    6168: 12000000     	and	w0, w0, #0x1
    616c: 910103ff     	add	sp, sp, #0x40
    6170: d50323bf     	autiasp
    6174: d65f03c0     	ret
    6178: f90007e0     	str	x0, [sp, #0x8]
    617c: d28e5040     	mov	x0, #0x7282             // =29314
    6180: f2a09de0     	movk	x0, #0x4ef, lsl #16
    6184: f2d31320     	movk	x0, #0x9899, lsl #32
    6188: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    618c: 94000595     	bl	0x77e0 <__cfi_slowpath@plt>
    6190: f94007e0     	ldr	x0, [sp, #0x8]
    6194: 17ffffed     	b	0x6148 <_ZN4QTEE21QTEEGPConnectorClient6doLoadEv+0x3c>
    6198: 9400059e     	bl	0x7810 <__stack_chk_fail@plt>

000000000000619c <_ZN4QTEE21QTEEGPConnectorClient4loadERi>:
    619c: d503233f     	paciasp
    61a0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    61a4: f9000bf5     	str	x21, [sp, #0x10]
    61a8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    61ac: 910003fd     	mov	x29, sp
    61b0: 91016013     	add	x19, x0, #0x58
    61b4: aa0003f4     	mov	x20, x0
    61b8: aa1303e0     	mov	x0, x19
    61bc: aa0103f5     	mov	x21, x1
    61c0: 94000598     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    61c4: f9400281     	ldr	x1, [x20]
    61c8: d0000008     	adrp	x8, 0x8000
    61cc: 9101a108     	add	x8, x8, #0x68
    61d0: 91004108     	add	x8, x8, #0x10
    61d4: eb08003f     	cmp	x1, x8
    61d8: 540001c1     	b.ne	0x6210 <_ZN4QTEE21QTEEGPConnectorClient4loadERi+0x74>
    61dc: aa1403e0     	mov	x0, x20
    61e0: aa1503e1     	mov	x1, x21
    61e4: 940005fb     	bl	0x79d0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi@plt>
    61e8: 12000015     	and	w21, w0, #0x1
    61ec: aa1303e0     	mov	x0, x19
    61f0: 39015695     	strb	w21, [x20, #0x55]
    61f4: 94000597     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    61f8: 2a1503e0     	mov	w0, w21
    61fc: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    6200: f9400bf5     	ldr	x21, [sp, #0x10]
    6204: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    6208: d50323bf     	autiasp
    620c: d65f03c0     	ret
    6210: d28e5040     	mov	x0, #0x7282             // =29314
    6214: f2a09de0     	movk	x0, #0x4ef, lsl #16
    6218: f2d31320     	movk	x0, #0x9899, lsl #32
    621c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    6220: 94000570     	bl	0x77e0 <__cfi_slowpath@plt>
    6224: 17ffffee     	b	0x61dc <_ZN4QTEE21QTEEGPConnectorClient4loadERi+0x40>

0000000000006228 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv>:
    6228: d503245f     	bti	c
    622c: 91020008     	add	x8, x0, #0x80
    6230: 5280002a     	mov	w10, #0x1               // =1
    6234: 085ffd09     	ldaxrb	w9, [x8]
    6238: 080bfd0a     	stlxrb	w11, w10, [x8]
    623c: 35ffffcb     	cbnz	w11, 0x6234 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv+0xc>
    6240: 37000049     	tbnz	w9, #0x0, 0x6248 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv+0x20>
    6244: 089ffd1f     	stlrb	wzr, [x8]
    6248: 12000120     	and	w0, w9, #0x1
    624c: d65f03c0     	ret

0000000000006250 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj>:
    6250: d503233f     	paciasp
    6254: d10383ff     	sub	sp, sp, #0xe0
    6258: a9097bfd     	stp	x29, x30, [sp, #0x90]
    625c: a90a67fa     	stp	x26, x25, [sp, #0xa0]
    6260: a90b5ff8     	stp	x24, x23, [sp, #0xb0]
    6264: a90c57f6     	stp	x22, x21, [sp, #0xc0]
    6268: a90d4ff4     	stp	x20, x19, [sp, #0xd0]
    626c: 910243fd     	add	x29, sp, #0x90
    6270: d53bd05a     	mrs	x26, TPIDR_EL0
    6274: f9401748     	ldr	x8, [x26, #0x28]
    6278: 91016013     	add	x19, x0, #0x58
    627c: aa0003f4     	mov	x20, x0
    6280: aa1303e0     	mov	x0, x19
    6284: 2a0403f5     	mov	w21, w4
    6288: aa0303f8     	mov	x24, x3
    628c: 2a0203f6     	mov	w22, w2
    6290: aa0103f7     	mov	x23, x1
    6294: f81f83a8     	stur	x8, [x29, #-0x8]
    6298: f90007e3     	str	x3, [sp, #0x8]
    629c: b90007e4     	str	w4, [sp, #0x4]
    62a0: 94000560     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    62a4: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    62a8: b90003e8     	str	w8, [sp]
    62ac: f9400688     	ldr	x8, [x20, #0x8]
    62b0: b4000908     	cbz	x8, 0x63d0 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x180>
    62b4: f9400a88     	ldr	x8, [x20, #0x10]
    62b8: b4000b28     	cbz	x8, 0x641c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1cc>
    62bc: 34000c55     	cbz	w21, 0x6444 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1f4>
    62c0: 34000c36     	cbz	w22, 0x6444 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1f4>
    62c4: b4000c17     	cbz	x23, 0x6444 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1f4>
    62c8: b4000bf8     	cbz	x24, 0x6444 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1f4>
    62cc: 2a1603f8     	mov	w24, w22
    62d0: aa1803e0     	mov	x0, x24
    62d4: 9400052f     	bl	0x7790 <_Znwm@plt>
    62d8: aa1703e1     	mov	x1, x23
    62dc: aa1803e2     	mov	x2, x24
    62e0: aa0003f5     	mov	x21, x0
    62e4: 94000587     	bl	0x7900 <memcpy@plt>
    62e8: 6f00e400     	movi	v0.2d, #0000000000000000
    62ec: f90023ff     	str	xzr, [sp, #0x40]
    62f0: ad0103e0     	stp	q0, q0, [sp, #0x20]
    62f4: f9400a97     	ldr	x23, [x20, #0x10]
    62f8: 52800028     	mov	w8, #0x1                // =1
    62fc: aa1803e0     	mov	x0, x24
    6300: a9017fff     	stp	xzr, xzr, [sp, #0x10]
    6304: b9001bf6     	str	w22, [sp, #0x18]
    6308: 390073e8     	strb	w8, [sp, #0x1c]
    630c: 94000581     	bl	0x7910 <_Znam@plt>
    6310: 2a1f03e1     	mov	w1, wzr
    6314: aa1803e2     	mov	x2, x24
    6318: aa0003f9     	mov	x25, x0
    631c: 94000581     	bl	0x7920 <memset@plt>
    6320: 394002a8     	ldrb	w8, [x21]
    6324: 710006df     	cmp	w22, #0x1
    6328: f9000bf9     	str	x25, [sp, #0x10]
    632c: 39000328     	strb	w8, [x25]
    6330: 54000100     	b.eq	0x6350 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x100>
    6334: 52800028     	mov	w8, #0x1                // =1
    6338: f9400be9     	ldr	x9, [sp, #0x10]
    633c: 38686aaa     	ldrb	w10, [x21, x8]
    6340: 3828692a     	strb	w10, [x9, x8]
    6344: 91000508     	add	x8, x8, #0x1
    6348: eb08031f     	cmp	x24, x8
    634c: 54ffff61     	b.ne	0x6338 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0xe8>
    6350: d0000008     	adrp	x8, 0x8000
    6354: 91114108     	add	x8, x8, #0x450
    6358: 910003e9     	mov	x9, sp
    635c: 910013ea     	add	x10, sp, #0x4
    6360: 910023eb     	add	x11, sp, #0x8
    6364: d10103b9     	sub	x25, x29, #0x40
    6368: 91004108     	add	x8, x8, #0x10
    636c: a93d2faa     	stp	x10, x11, [x29, #-0x30]
    6370: a93c27a8     	stp	x8, x9, [x29, #-0x40]
    6374: f81e03b9     	stur	x25, [x29, #-0x20]
    6378: f94002f8     	ldr	x24, [x23]
    637c: d29c82e0     	mov	x0, #0xe417             // =58391
    6380: b94007f6     	ldr	w22, [sp, #0x4]
    6384: f2ad6c40     	movk	x0, #0x6b62, lsl #16
    6388: f2de7860     	movk	x0, #0xf3c3, lsl #32
    638c: f2ef4680     	movk	x0, #0x7a34, lsl #48
    6390: aa1803e1     	mov	x1, x24
    6394: 94000513     	bl	0x77e0 <__cfi_slowpath@plt>
    6398: f9404309     	ldr	x9, [x24, #0x80]
    639c: 910083e8     	add	x8, sp, #0x20
    63a0: 910043e1     	add	x1, sp, #0x10
    63a4: d10103a3     	sub	x3, x29, #0x40
    63a8: aa1703e0     	mov	x0, x23
    63ac: 2a1603e2     	mov	w2, w22
    63b0: d63f0120     	blr	x9
    63b4: f85e03a0     	ldur	x0, [x29, #-0x20]
    63b8: eb00033f     	cmp	x25, x0
    63bc: 54000600     	b.eq	0x647c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x22c>
    63c0: b4000640     	cbz	x0, 0x6488 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x238>
    63c4: f9400008     	ldr	x8, [x0]
    63c8: f9401508     	ldr	x8, [x8, #0x28]
    63cc: 1400002e     	b	0x6484 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x234>
    63d0: 90ffffe1     	adrp	x1, 0x2000
    63d4: 90ffffe2     	adrp	x2, 0x2000
    63d8: 90ffffe3     	adrp	x3, 0x2000
    63dc: 910b8c21     	add	x1, x1, #0x2e3
    63e0: 910f3042     	add	x2, x2, #0x3cc
    63e4: 910efc63     	add	x3, x3, #0x3bf
    63e8: 528000c0     	mov	w0, #0x6                // =6
    63ec: 94000511     	bl	0x7830 <__android_log_print@plt>
    63f0: f9400281     	ldr	x1, [x20]
    63f4: d0000008     	adrp	x8, 0x8000
    63f8: 9101a108     	add	x8, x8, #0x68
    63fc: 91004108     	add	x8, x8, #0x10
    6400: eb08003f     	cmp	x1, x8
    6404: 54000a41     	b.ne	0x654c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2fc>
    6408: 52800021     	mov	w1, #0x1                // =1
    640c: aa1403e0     	mov	x0, x20
    6410: 94000564     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    6414: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    6418: 1400003e     	b	0x6510 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2c0>
    641c: 90ffffe1     	adrp	x1, 0x2000
    6420: 90ffffe2     	adrp	x2, 0x2000
    6424: 90ffffe3     	adrp	x3, 0x2000
    6428: 910b8c21     	add	x1, x1, #0x2e3
    642c: 91111842     	add	x2, x2, #0x446
    6430: 910efc63     	add	x3, x3, #0x3bf
    6434: 528000c0     	mov	w0, #0x6                // =6
    6438: 940004fe     	bl	0x7830 <__android_log_print@plt>
    643c: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    6440: 14000034     	b	0x6510 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2c0>
    6444: 90ffffe1     	adrp	x1, 0x2000
    6448: 90ffffe2     	adrp	x2, 0x2000
    644c: 90ffffe3     	adrp	x3, 0x2000
    6450: 910b8c21     	add	x1, x1, #0x2e3
    6454: 910fac42     	add	x2, x2, #0x3eb
    6458: 910efc63     	add	x3, x3, #0x3bf
    645c: 528000c0     	mov	w0, #0x6                // =6
    6460: aa1703e4     	mov	x4, x23
    6464: aa1803e5     	mov	x5, x24
    6468: 2a1603e6     	mov	w6, w22
    646c: 2a1503e7     	mov	w7, w21
    6470: 940004f0     	bl	0x7830 <__android_log_print@plt>
    6474: 128002b4     	mov	w20, #-0x16             // =-22
    6478: 14000026     	b	0x6510 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2c0>
    647c: f9400008     	ldr	x8, [x0]
    6480: f9401108     	ldr	x8, [x8, #0x20]
    6484: d63f0100     	blr	x8
    6488: 394073e8     	ldrb	w8, [sp, #0x1c]
    648c: 34000088     	cbz	w8, 0x649c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x24c>
    6490: f9400be0     	ldr	x0, [sp, #0x10]
    6494: b4000040     	cbz	x0, 0x649c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x24c>
    6498: 94000526     	bl	0x7930 <_ZdaPv@plt>
    649c: b94023e8     	ldr	w8, [sp, #0x20]
    64a0: 52800029     	mov	w9, #0x1                // =1
    64a4: 390103e9     	strb	w9, [sp, #0x40]
    64a8: 340002a8     	cbz	w8, 0x64fc <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2ac>
    64ac: 90ffffe1     	adrp	x1, 0x2000
    64b0: 90ffffe2     	adrp	x2, 0x2000
    64b4: 90ffffe3     	adrp	x3, 0x2000
    64b8: 910b8c21     	add	x1, x1, #0x2e3
    64bc: 91126442     	add	x2, x2, #0x499
    64c0: 910efc63     	add	x3, x3, #0x3bf
    64c4: 528000c0     	mov	w0, #0x6                // =6
    64c8: 940004da     	bl	0x7830 <__android_log_print@plt>
    64cc: f9400281     	ldr	x1, [x20]
    64d0: d0000008     	adrp	x8, 0x8000
    64d4: 9101a108     	add	x8, x8, #0x68
    64d8: 91004108     	add	x8, x8, #0x10
    64dc: eb08003f     	cmp	x1, x8
    64e0: 54000421     	b.ne	0x6564 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x314>
    64e4: aa1403e0     	mov	x0, x20
    64e8: 2a1f03e1     	mov	w1, wzr
    64ec: 9400052d     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    64f0: 52b00014     	mov	w20, #-0x80000000       // =-2147483648
    64f4: b90003f4     	str	w20, [sp]
    64f8: 14000002     	b	0x6500 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x2b0>
    64fc: b94003f4     	ldr	w20, [sp]
    6500: 910083e0     	add	x0, sp, #0x20
    6504: 940004bb     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    6508: aa1503e0     	mov	x0, x21
    650c: 9400049d     	bl	0x7780 <_ZdlPv@plt>
    6510: aa1303e0     	mov	x0, x19
    6514: 940004cf     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    6518: f9401748     	ldr	x8, [x26, #0x28]
    651c: f85f83a9     	ldur	x9, [x29, #-0x8]
    6520: eb09011f     	cmp	x8, x9
    6524: 540002c1     	b.ne	0x657c <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x32c>
    6528: 2a1403e0     	mov	w0, w20
    652c: a94d4ff4     	ldp	x20, x19, [sp, #0xd0]
    6530: a94c57f6     	ldp	x22, x21, [sp, #0xc0]
    6534: a94b5ff8     	ldp	x24, x23, [sp, #0xb0]
    6538: a94a67fa     	ldp	x26, x25, [sp, #0xa0]
    653c: a9497bfd     	ldp	x29, x30, [sp, #0x90]
    6540: 910383ff     	add	sp, sp, #0xe0
    6544: d50323bf     	autiasp
    6548: d65f03c0     	ret
    654c: d28e5040     	mov	x0, #0x7282             // =29314
    6550: f2a09de0     	movk	x0, #0x4ef, lsl #16
    6554: f2d31320     	movk	x0, #0x9899, lsl #32
    6558: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    655c: 940004a1     	bl	0x77e0 <__cfi_slowpath@plt>
    6560: 17ffffaa     	b	0x6408 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x1b8>
    6564: d28e5040     	mov	x0, #0x7282             // =29314
    6568: f2a09de0     	movk	x0, #0x4ef, lsl #16
    656c: f2d31320     	movk	x0, #0x9899, lsl #32
    6570: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    6574: 9400049b     	bl	0x77e0 <__cfi_slowpath@plt>
    6578: 17ffffdb     	b	0x64e4 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x294>
    657c: 940004a5     	bl	0x7810 <__stack_chk_fail@plt>
    6580: d503233f     	paciasp
    6584: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6588: f9000bf3     	str	x19, [sp, #0x10]
    658c: 910003fd     	mov	x29, sp
    6590: aa0003f3     	mov	x19, x0
    6594: 52800400     	mov	w0, #0x20               // =32
    6598: 9400047e     	bl	0x7790 <_Znwm@plt>
    659c: d0000008     	adrp	x8, 0x8000
    65a0: 91114108     	add	x8, x8, #0x450
    65a4: 91004108     	add	x8, x8, #0x10
    65a8: f9000008     	str	x8, [x0]
    65ac: 3cc08260     	ldur	q0, [x19, #0x8]
    65b0: f9400e68     	ldr	x8, [x19, #0x18]
    65b4: f9400bf3     	ldr	x19, [sp, #0x10]
    65b8: 3c808000     	stur	q0, [x0, #0x8]
    65bc: f9000c08     	str	x8, [x0, #0x18]
    65c0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    65c4: d50323bf     	autiasp
    65c8: d65f03c0     	ret
    65cc: d503245f     	bti	c
    65d0: d0000008     	adrp	x8, 0x8000
    65d4: 91114108     	add	x8, x8, #0x450
    65d8: 91004108     	add	x8, x8, #0x10
    65dc: f9000028     	str	x8, [x1]
    65e0: f9400c08     	ldr	x8, [x0, #0x18]
    65e4: 3cc08000     	ldur	q0, [x0, #0x8]
    65e8: f9000c28     	str	x8, [x1, #0x18]
    65ec: 3c808020     	stur	q0, [x1, #0x8]
    65f0: d65f03c0     	ret
    65f4: d503233f     	paciasp
    65f8: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    65fc: 910003fd     	mov	x29, sp
    6600: b9400028     	ldr	w8, [x1]
    6604: f9400409     	ldr	x9, [x0, #0x8]
    6608: b9000128     	str	w8, [x9]
    660c: f9400808     	ldr	x8, [x0, #0x10]
    6610: b9400844     	ldr	w4, [x2, #0x8]
    6614: b9400105     	ldr	w5, [x8]
    6618: 6b05009f     	cmp	w4, w5
    661c: 54000121     	b.ne	0x6640 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj+0x3f0>
    6620: f9400c08     	ldr	x8, [x0, #0x18]
    6624: f9400041     	ldr	x1, [x2]
    6628: aa0403e2     	mov	x2, x4
    662c: f9400100     	ldr	x0, [x8]
    6630: 940004b4     	bl	0x7900 <memcpy@plt>
    6634: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6638: d50323bf     	autiasp
    663c: d65f03c0     	ret
    6640: 90ffffe1     	adrp	x1, 0x2000
    6644: 90ffffe2     	adrp	x2, 0x2000
    6648: 90ffffe3     	adrp	x3, 0x2000
    664c: 910b8c21     	add	x1, x1, #0x2e3
    6650: 910be442     	add	x2, x2, #0x2f9
    6654: 910cfc63     	add	x3, x3, #0x33f
    6658: 528000c0     	mov	w0, #0x6                // =6
    665c: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6660: d50323bf     	autiasp
    6664: 14000473     	b	0x7830 <__android_log_print@plt>

0000000000006668 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info>:
    6668: d503233f     	paciasp
    666c: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    6670: a9016ffc     	stp	x28, x27, [sp, #0x10]
    6674: a90267fa     	stp	x26, x25, [sp, #0x20]
    6678: a9035ff8     	stp	x24, x23, [sp, #0x30]
    667c: a90457f6     	stp	x22, x21, [sp, #0x40]
    6680: a9054ff4     	stp	x20, x19, [sp, #0x50]
    6684: 910003fd     	mov	x29, sp
    6688: d10a43ff     	sub	sp, sp, #0x290
    668c: d53bd053     	mrs	x19, TPIDR_EL0
    6690: f9401668     	ldr	x8, [x19, #0x28]
    6694: 91016018     	add	x24, x0, #0x58
    6698: aa0003f5     	mov	x21, x0
    669c: aa1803e0     	mov	x0, x24
    66a0: aa0503fb     	mov	x27, x5
    66a4: 2a0403f4     	mov	w20, w4
    66a8: aa0303f7     	mov	x23, x3
    66ac: 2a0203f9     	mov	w25, w2
    66b0: aa0103f6     	mov	x22, x1
    66b4: f81e83a8     	stur	x8, [x29, #-0x18]
    66b8: f90033e3     	str	x3, [sp, #0x60]
    66bc: b9005fe4     	str	w4, [sp, #0x5c]
    66c0: 94000458     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    66c4: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    66c8: b9005be8     	str	w8, [sp, #0x58]
    66cc: f94006a8     	ldr	x8, [x21, #0x8]
    66d0: b4001308     	cbz	x8, 0x6930 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2c8>
    66d4: f9400aa8     	ldr	x8, [x21, #0x10]
    66d8: b4001528     	cbz	x8, 0x697c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x314>
    66dc: b400165b     	cbz	x27, 0x69a4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    66e0: 34001634     	cbz	w20, 0x69a4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    66e4: 34001619     	cbz	w25, 0x69a4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    66e8: b40015f6     	cbz	x22, 0x69a4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    66ec: b40015d7     	cbz	x23, 0x69a4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    66f0: a904d7f3     	stp	x19, x21, [sp, #0x48]
    66f4: 2a1903f3     	mov	w19, w25
    66f8: aa1303e0     	mov	x0, x19
    66fc: f90023f8     	str	x24, [sp, #0x40]
    6700: 910343f4     	add	x20, sp, #0xd0
    6704: b9001ff9     	str	w25, [sp, #0x1c]
    6708: 94000422     	bl	0x7790 <_Znwm@plt>
    670c: aa1603e1     	mov	x1, x22
    6710: aa1303e2     	mov	x2, x19
    6714: f9001fe0     	str	x0, [sp, #0x38]
    6718: f9000bf3     	str	x19, [sp, #0x10]
    671c: 94000479     	bl	0x7900 <memcpy@plt>
    6720: 6f00e400     	movi	v0.2d, #0000000000000000
    6724: 910443fc     	add	x28, sp, #0x110
    6728: 910443e0     	add	x0, sp, #0x110
    672c: ad0c0280     	stp	q0, q0, [x20, #0x180]
    6730: ad0b0280     	stp	q0, q0, [x20, #0x160]
    6734: ad0a0280     	stp	q0, q0, [x20, #0x140]
    6738: ad090280     	stp	q0, q0, [x20, #0x120]
    673c: ad080280     	stp	q0, q0, [x20, #0x100]
    6740: ad070280     	stp	q0, q0, [x20, #0xe0]
    6744: ad060280     	stp	q0, q0, [x20, #0xc0]
    6748: ad050280     	stp	q0, q0, [x20, #0xa0]
    674c: ad040280     	stp	q0, q0, [x20, #0x80]
    6750: ad030280     	stp	q0, q0, [x20, #0x60]
    6754: ad020280     	stp	q0, q0, [x20, #0x40]
    6758: 9100c393     	add	x19, x28, #0x30
    675c: 94000479     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6760: 91006380     	add	x0, x28, #0x18
    6764: f9001be0     	str	x0, [sp, #0x30]
    6768: 94000476     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    676c: aa1303e0     	mov	x0, x19
    6770: f90017f3     	str	x19, [sp, #0x28]
    6774: 94000473     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6778: 91012380     	add	x0, x28, #0x48
    677c: f90013e0     	str	x0, [sp, #0x20]
    6780: 94000470     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6784: d0000009     	adrp	x9, 0x8000
    6788: 910343e8     	add	x8, sp, #0xd0
    678c: 9116e129     	add	x9, x9, #0x5b8
    6790: aa1f03f6     	mov	x22, xzr
    6794: 52800214     	mov	w20, #0x10              // =16
    6798: 910283f5     	add	x21, sp, #0xa0
    679c: 91004113     	add	x19, x8, #0x10
    67a0: 91004139     	add	x25, x9, #0x10
    67a4: 9105c3fa     	add	x26, sp, #0x170
    67a8: 1400000c     	b	0x67d8 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x170>
    67ac: aa1f03e1     	mov	x1, xzr
    67b0: aa1c03e0     	mov	x0, x28
    67b4: 94000467     	bl	0x7950 <_ZN7android8hardware11hidl_handleaSEPK13native_handle@plt>
    67b8: 8b160368     	add	x8, x27, x22
    67bc: b9400508     	ldr	w8, [x8, #0x4]
    67c0: 910022d6     	add	x22, x22, #0x8
    67c4: f10082df     	cmp	x22, #0x20
    67c8: 91010294     	add	x20, x20, #0x40
    67cc: b9001388     	str	w8, [x28, #0x10]
    67d0: 9100639c     	add	x28, x28, #0x18
    67d4: 54001060     	b.eq	0x69e0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x378>
    67d8: b8766b68     	ldr	w8, [x27, x22]
    67dc: 37fffe88     	tbnz	w8, #0x1f, 0x67ac <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x144>
    67e0: 52800020     	mov	w0, #0x1                // =1
    67e4: 2a1f03e1     	mov	w1, wzr
    67e8: 9400045e     	bl	0x7960 <native_handle_create@plt>
    67ec: d37df2d7     	lsl	x23, x22, #3
    67f0: f8776b48     	ldr	x8, [x26, x23]
    67f4: f90053f9     	str	x25, [sp, #0xa0]
    67f8: f90063f5     	str	x21, [sp, #0xc0]
    67fc: f90083f3     	str	x19, [sp, #0x100]
    6800: f90073f9     	str	x25, [sp, #0xe0]
    6804: f9006bff     	str	xzr, [sp, #0xd0]
    6808: f8376b40     	str	x0, [x26, x23]
    680c: b4000128     	cbz	x8, 0x6830 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x1c8>
    6810: 8b160f49     	add	x9, x26, x22, lsl #3
    6814: f9401920     	ldr	x0, [x9, #0x30]
    6818: f90037e8     	str	x8, [sp, #0x68]
    681c: b40029e0     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    6820: f9400008     	ldr	x8, [x0]
    6824: 9101a3e1     	add	x1, sp, #0x68
    6828: f9401908     	ldr	x8, [x8, #0x30]
    682c: d63f0100     	blr	x8
    6830: 8b160f55     	add	x21, x26, x22, lsl #3
    6834: f9401aa0     	ldr	x0, [x21, #0x30]
    6838: 8b140358     	add	x24, x26, x20
    683c: f9001abf     	str	xzr, [x21, #0x30]
    6840: eb00031f     	cmp	x24, x0
    6844: 540000a0     	b.eq	0x6858 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x1f0>
    6848: b40000e0     	cbz	x0, 0x6864 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x1fc>
    684c: f9400008     	ldr	x8, [x0]
    6850: f9401508     	ldr	x8, [x8, #0x28]
    6854: 14000003     	b	0x6860 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x1f8>
    6858: f9400008     	ldr	x8, [x0]
    685c: f9401108     	ldr	x8, [x8, #0x20]
    6860: d63f0100     	blr	x8
    6864: f94083e0     	ldr	x0, [sp, #0x100]
    6868: b40000c0     	cbz	x0, 0x6880 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x218>
    686c: eb00027f     	cmp	x19, x0
    6870: 540000c0     	b.eq	0x6888 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x220>
    6874: f9001aa0     	str	x0, [x21, #0x30]
    6878: f90083ff     	str	xzr, [sp, #0x100]
    687c: 14000009     	b	0x68a0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x238>
    6880: f9001abf     	str	xzr, [x21, #0x30]
    6884: 14000007     	b	0x68a0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x238>
    6888: 8b160f48     	add	x8, x26, x22, lsl #3
    688c: f9001918     	str	x24, [x8, #0x30]
    6890: f9400008     	ldr	x8, [x0]
    6894: 8b140341     	add	x1, x26, x20
    6898: f9400d08     	ldr	x8, [x8, #0x18]
    689c: d63f0100     	blr	x8
    68a0: f9406be8     	ldr	x8, [sp, #0xd0]
    68a4: 910283f5     	add	x21, sp, #0xa0
    68a8: f9006bff     	str	xzr, [sp, #0xd0]
    68ac: b4000108     	cbz	x8, 0x68cc <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x264>
    68b0: f94083e0     	ldr	x0, [sp, #0x100]
    68b4: f90037e8     	str	x8, [sp, #0x68]
    68b8: b4002500     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    68bc: f9400008     	ldr	x8, [x0]
    68c0: 9101a3e1     	add	x1, sp, #0x68
    68c4: f9401908     	ldr	x8, [x8, #0x30]
    68c8: d63f0100     	blr	x8
    68cc: f94083e0     	ldr	x0, [sp, #0x100]
    68d0: eb00027f     	cmp	x19, x0
    68d4: 540000a0     	b.eq	0x68e8 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x280>
    68d8: b40000e0     	cbz	x0, 0x68f4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x28c>
    68dc: f9400008     	ldr	x8, [x0]
    68e0: f9401508     	ldr	x8, [x8, #0x28]
    68e4: 14000003     	b	0x68f0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x288>
    68e8: f9400008     	ldr	x8, [x0]
    68ec: f9401108     	ldr	x8, [x8, #0x20]
    68f0: d63f0100     	blr	x8
    68f4: f94063e0     	ldr	x0, [sp, #0xc0]
    68f8: eb0002bf     	cmp	x21, x0
    68fc: 540000a0     	b.eq	0x6910 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2a8>
    6900: b40000e0     	cbz	x0, 0x691c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2b4>
    6904: f9400008     	ldr	x8, [x0]
    6908: f9401508     	ldr	x8, [x8, #0x28]
    690c: 14000003     	b	0x6918 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x2b0>
    6910: f9400008     	ldr	x8, [x0]
    6914: f9401108     	ldr	x8, [x8, #0x20]
    6918: d63f0100     	blr	x8
    691c: b8766b68     	ldr	w8, [x27, x22]
    6920: f8776b49     	ldr	x9, [x26, x23]
    6924: b9000d28     	str	w8, [x9, #0xc]
    6928: f8776b41     	ldr	x1, [x26, x23]
    692c: 17ffffa1     	b	0x67b0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x148>
    6930: 90ffffe1     	adrp	x1, 0x2000
    6934: 90ffffe2     	adrp	x2, 0x2000
    6938: 90ffffe3     	adrp	x3, 0x2000
    693c: 910b8c21     	add	x1, x1, #0x2e3
    6940: 910f3042     	add	x2, x2, #0x3cc
    6944: 910d2863     	add	x3, x3, #0x34a
    6948: 528000c0     	mov	w0, #0x6                // =6
    694c: 940003b9     	bl	0x7830 <__android_log_print@plt>
    6950: f94002a1     	ldr	x1, [x21]
    6954: d0000008     	adrp	x8, 0x8000
    6958: 9101a108     	add	x8, x8, #0x68
    695c: 91004108     	add	x8, x8, #0x10
    6960: eb08003f     	cmp	x1, x8
    6964: 54001fc1     	b.ne	0x6d5c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f4>
    6968: 52800021     	mov	w1, #0x1                // =1
    696c: aa1503e0     	mov	x0, x21
    6970: 9400040c     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    6974: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    6978: 140000e8     	b	0x6d18 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    697c: 90ffffe1     	adrp	x1, 0x2000
    6980: 90ffffe2     	adrp	x2, 0x2000
    6984: 90ffffe3     	adrp	x3, 0x2000
    6988: 910b8c21     	add	x1, x1, #0x2e3
    698c: 91111842     	add	x2, x2, #0x446
    6990: 910d2863     	add	x3, x3, #0x34a
    6994: 528000c0     	mov	w0, #0x6                // =6
    6998: 940003a6     	bl	0x7830 <__android_log_print@plt>
    699c: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    69a0: 140000de     	b	0x6d18 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    69a4: 90ffffe1     	adrp	x1, 0x2000
    69a8: 90ffffe2     	adrp	x2, 0x2000
    69ac: 90ffffe3     	adrp	x3, 0x2000
    69b0: 910b8c21     	add	x1, x1, #0x2e3
    69b4: 910a2c42     	add	x2, x2, #0x28b
    69b8: 910d2863     	add	x3, x3, #0x34a
    69bc: 528000c0     	mov	w0, #0x6                // =6
    69c0: aa1603e4     	mov	x4, x22
    69c4: aa1703e5     	mov	x5, x23
    69c8: 2a1903e6     	mov	w6, w25
    69cc: 2a1403e7     	mov	w7, w20
    69d0: f90003fb     	str	x27, [sp]
    69d4: 94000397     	bl	0x7830 <__android_log_print@plt>
    69d8: 128002b5     	mov	w21, #-0x16             // =-22
    69dc: 140000cf     	b	0x6d18 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    69e0: 6f00e400     	movi	v0.2d, #0000000000000000
    69e4: 910343e8     	add	x8, sp, #0xd0
    69e8: 3d800500     	str	q0, [x8, #0x10]
    69ec: f9402be8     	ldr	x8, [sp, #0x50]
    69f0: f9400bf5     	ldr	x21, [sp, #0x10]
    69f4: f9007bff     	str	xzr, [sp, #0xf0]
    69f8: 3d8037e0     	str	q0, [sp, #0xd0]
    69fc: b9401ff3     	ldr	w19, [sp, #0x1c]
    6a00: f940091b     	ldr	x27, [x8, #0x10]
    6a04: 52800028     	mov	w8, #0x1                // =1
    6a08: aa1503e0     	mov	x0, x21
    6a0c: a90a7fff     	stp	xzr, xzr, [sp, #0xa0]
    6a10: b900abf3     	str	w19, [sp, #0xa8]
    6a14: 3902b3e8     	strb	w8, [sp, #0xac]
    6a18: 940003be     	bl	0x7910 <_Znam@plt>
    6a1c: 2a1f03e1     	mov	w1, wzr
    6a20: aa1503e2     	mov	x2, x21
    6a24: aa0003fc     	mov	x28, x0
    6a28: 940003be     	bl	0x7920 <memset@plt>
    6a2c: f9401ff4     	ldr	x20, [sp, #0x38]
    6a30: 7100067f     	cmp	w19, #0x1
    6a34: f90053fc     	str	x28, [sp, #0xa0]
    6a38: 39400288     	ldrb	w8, [x20]
    6a3c: 39000388     	strb	w8, [x28]
    6a40: 54000180     	b.eq	0x6a70 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x408>
    6a44: 39400688     	ldrb	w8, [x20, #0x1]
    6a48: 71000a7f     	cmp	w19, #0x2
    6a4c: 39000788     	strb	w8, [x28, #0x1]
    6a50: 54000100     	b.eq	0x6a70 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x408>
    6a54: 52800048     	mov	w8, #0x2                // =2
    6a58: f94053e9     	ldr	x9, [sp, #0xa0]
    6a5c: 38686a8a     	ldrb	w10, [x20, x8]
    6a60: 3828692a     	strb	w10, [x9, x8]
    6a64: 91000508     	add	x8, x8, #0x1
    6a68: eb0802bf     	cmp	x21, x8
    6a6c: 54ffff61     	b.ne	0x6a58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x3f0>
    6a70: d0000008     	adrp	x8, 0x8000
    6a74: 9112c108     	add	x8, x8, #0x4b0
    6a78: 910163e9     	add	x9, sp, #0x58
    6a7c: 910173ea     	add	x10, sp, #0x5c
    6a80: 910183eb     	add	x11, sp, #0x60
    6a84: 9101c3f3     	add	x19, sp, #0x70
    6a88: 91004108     	add	x8, x8, #0x10
    6a8c: a9082fea     	stp	x10, x11, [sp, #0x80]
    6a90: a90727e8     	stp	x8, x9, [sp, #0x70]
    6a94: f9004bf3     	str	x19, [sp, #0x90]
    6a98: f940037a     	ldr	x26, [x27]
    6a9c: d29c82e0     	mov	x0, #0xe417             // =58391
    6aa0: b9405ff9     	ldr	w25, [sp, #0x5c]
    6aa4: f2ad6c40     	movk	x0, #0x6b62, lsl #16
    6aa8: f2de7860     	movk	x0, #0xf3c3, lsl #32
    6aac: f2ef4680     	movk	x0, #0x7a34, lsl #48
    6ab0: aa1a03e1     	mov	x1, x26
    6ab4: 9400034b     	bl	0x77e0 <__cfi_slowpath@plt>
    6ab8: f9403b49     	ldr	x9, [x26, #0x70]
    6abc: 910343e8     	add	x8, sp, #0xd0
    6ac0: 910283e1     	add	x1, sp, #0xa0
    6ac4: 910443e3     	add	x3, sp, #0x110
    6ac8: 9101c3e4     	add	x4, sp, #0x70
    6acc: aa1b03e0     	mov	x0, x27
    6ad0: 2a1903e2     	mov	w2, w25
    6ad4: d63f0120     	blr	x9
    6ad8: f9404be0     	ldr	x0, [sp, #0x90]
    6adc: eb00027f     	cmp	x19, x0
    6ae0: 540000e0     	b.eq	0x6afc <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x494>
    6ae4: a9444ff8     	ldp	x24, x19, [sp, #0x40]
    6ae8: b4000120     	cbz	x0, 0x6b0c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4a4>
    6aec: f9400008     	ldr	x8, [x0]
    6af0: f9401508     	ldr	x8, [x8, #0x28]
    6af4: d63f0100     	blr	x8
    6af8: 14000005     	b	0x6b0c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4a4>
    6afc: f9400008     	ldr	x8, [x0]
    6b00: f9401108     	ldr	x8, [x8, #0x20]
    6b04: d63f0100     	blr	x8
    6b08: a9444ff8     	ldp	x24, x19, [sp, #0x40]
    6b0c: 3942b3e8     	ldrb	w8, [sp, #0xac]
    6b10: f9402bf5     	ldr	x21, [sp, #0x50]
    6b14: 34000088     	cbz	w8, 0x6b24 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4bc>
    6b18: f94053e0     	ldr	x0, [sp, #0xa0]
    6b1c: b4000040     	cbz	x0, 0x6b24 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x4bc>
    6b20: 94000384     	bl	0x7930 <_ZdaPv@plt>
    6b24: b940d3e8     	ldr	w8, [sp, #0xd0]
    6b28: 52800029     	mov	w9, #0x1                // =1
    6b2c: 3903c3e9     	strb	w9, [sp, #0xf0]
    6b30: 340002a8     	cbz	w8, 0x6b84 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x51c>
    6b34: 90ffffe1     	adrp	x1, 0x2000
    6b38: 90ffffe2     	adrp	x2, 0x2000
    6b3c: 90ffffe3     	adrp	x3, 0x2000
    6b40: 910b8c21     	add	x1, x1, #0x2e3
    6b44: 91126442     	add	x2, x2, #0x499
    6b48: 910d2863     	add	x3, x3, #0x34a
    6b4c: 528000c0     	mov	w0, #0x6                // =6
    6b50: 94000338     	bl	0x7830 <__android_log_print@plt>
    6b54: f94002a1     	ldr	x1, [x21]
    6b58: d0000008     	adrp	x8, 0x8000
    6b5c: 9101a108     	add	x8, x8, #0x68
    6b60: 91004108     	add	x8, x8, #0x10
    6b64: eb08003f     	cmp	x1, x8
    6b68: 54001061     	b.ne	0x6d74 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x70c>
    6b6c: aa1503e0     	mov	x0, x21
    6b70: 2a1f03e1     	mov	w1, wzr
    6b74: 9400038b     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    6b78: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    6b7c: b9005bf5     	str	w21, [sp, #0x58]
    6b80: 14000002     	b	0x6b88 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x520>
    6b84: b9405bf5     	ldr	w21, [sp, #0x58]
    6b88: 910343e0     	add	x0, sp, #0xd0
    6b8c: 94000319     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    6b90: f94013e0     	ldr	x0, [sp, #0x20]
    6b94: 94000377     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    6b98: f94017e0     	ldr	x0, [sp, #0x28]
    6b9c: 94000375     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    6ba0: f9401be0     	ldr	x0, [sp, #0x30]
    6ba4: 94000373     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    6ba8: 910443e0     	add	x0, sp, #0x110
    6bac: 94000371     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    6bb0: f9411be8     	ldr	x8, [sp, #0x230]
    6bb4: f9011bff     	str	xzr, [sp, #0x230]
    6bb8: b4000108     	cbz	x8, 0x6bd8 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x570>
    6bbc: f94133e0     	ldr	x0, [sp, #0x260]
    6bc0: f9008be8     	str	x8, [sp, #0x110]
    6bc4: b4000ca0     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    6bc8: f9400008     	ldr	x8, [x0]
    6bcc: 910443e1     	add	x1, sp, #0x110
    6bd0: f9401908     	ldr	x8, [x8, #0x30]
    6bd4: d63f0100     	blr	x8
    6bd8: f94133e0     	ldr	x0, [sp, #0x260]
    6bdc: 9105c3e8     	add	x8, sp, #0x170
    6be0: 91034108     	add	x8, x8, #0xd0
    6be4: eb00011f     	cmp	x8, x0
    6be8: 540000a0     	b.eq	0x6bfc <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x594>
    6bec: b40000e0     	cbz	x0, 0x6c08 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5a0>
    6bf0: f9400008     	ldr	x8, [x0]
    6bf4: f9401508     	ldr	x8, [x8, #0x28]
    6bf8: 14000003     	b	0x6c04 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x59c>
    6bfc: f9400008     	ldr	x8, [x0]
    6c00: f9401108     	ldr	x8, [x8, #0x20]
    6c04: d63f0100     	blr	x8
    6c08: f940fbe8     	ldr	x8, [sp, #0x1f0]
    6c0c: f900fbff     	str	xzr, [sp, #0x1f0]
    6c10: b4000108     	cbz	x8, 0x6c30 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5c8>
    6c14: f94113e0     	ldr	x0, [sp, #0x220]
    6c18: f9008be8     	str	x8, [sp, #0x110]
    6c1c: b40009e0     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    6c20: f9400008     	ldr	x8, [x0]
    6c24: 910443e1     	add	x1, sp, #0x110
    6c28: f9401908     	ldr	x8, [x8, #0x30]
    6c2c: d63f0100     	blr	x8
    6c30: f94113e0     	ldr	x0, [sp, #0x220]
    6c34: 9105c3e8     	add	x8, sp, #0x170
    6c38: 91024108     	add	x8, x8, #0x90
    6c3c: eb00011f     	cmp	x8, x0
    6c40: 540000a0     	b.eq	0x6c54 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5ec>
    6c44: b40000e0     	cbz	x0, 0x6c60 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5f8>
    6c48: f9400008     	ldr	x8, [x0]
    6c4c: f9401508     	ldr	x8, [x8, #0x28]
    6c50: 14000003     	b	0x6c5c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x5f4>
    6c54: f9400008     	ldr	x8, [x0]
    6c58: f9401108     	ldr	x8, [x8, #0x20]
    6c5c: d63f0100     	blr	x8
    6c60: f940dbe8     	ldr	x8, [sp, #0x1b0]
    6c64: f900dbff     	str	xzr, [sp, #0x1b0]
    6c68: b4000108     	cbz	x8, 0x6c88 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x620>
    6c6c: f940f3e0     	ldr	x0, [sp, #0x1e0]
    6c70: f9008be8     	str	x8, [sp, #0x110]
    6c74: b4000720     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    6c78: f9400008     	ldr	x8, [x0]
    6c7c: 910443e1     	add	x1, sp, #0x110
    6c80: f9401908     	ldr	x8, [x8, #0x30]
    6c84: d63f0100     	blr	x8
    6c88: f940f3e0     	ldr	x0, [sp, #0x1e0]
    6c8c: 9105c3e8     	add	x8, sp, #0x170
    6c90: 91014108     	add	x8, x8, #0x50
    6c94: eb00011f     	cmp	x8, x0
    6c98: 540000a0     	b.eq	0x6cac <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x644>
    6c9c: b40000e0     	cbz	x0, 0x6cb8 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x650>
    6ca0: f9400008     	ldr	x8, [x0]
    6ca4: f9401508     	ldr	x8, [x8, #0x28]
    6ca8: 14000003     	b	0x6cb4 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x64c>
    6cac: f9400008     	ldr	x8, [x0]
    6cb0: f9401108     	ldr	x8, [x8, #0x20]
    6cb4: d63f0100     	blr	x8
    6cb8: f940bbe8     	ldr	x8, [sp, #0x170]
    6cbc: f900bbff     	str	xzr, [sp, #0x170]
    6cc0: b4000108     	cbz	x8, 0x6ce0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x678>
    6cc4: f940d3e0     	ldr	x0, [sp, #0x1a0]
    6cc8: f9008be8     	str	x8, [sp, #0x110]
    6ccc: b4000460     	cbz	x0, 0x6d58 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    6cd0: f9400008     	ldr	x8, [x0]
    6cd4: 910443e1     	add	x1, sp, #0x110
    6cd8: f9401908     	ldr	x8, [x8, #0x30]
    6cdc: d63f0100     	blr	x8
    6ce0: f940d3e0     	ldr	x0, [sp, #0x1a0]
    6ce4: 9105c3e8     	add	x8, sp, #0x170
    6ce8: 91004108     	add	x8, x8, #0x10
    6cec: eb00011f     	cmp	x8, x0
    6cf0: 540000a0     	b.eq	0x6d04 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x69c>
    6cf4: b40000e0     	cbz	x0, 0x6d10 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6a8>
    6cf8: f9400008     	ldr	x8, [x0]
    6cfc: f9401508     	ldr	x8, [x8, #0x28]
    6d00: 14000003     	b	0x6d0c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x6a4>
    6d04: f9400008     	ldr	x8, [x0]
    6d08: f9401108     	ldr	x8, [x8, #0x20]
    6d0c: d63f0100     	blr	x8
    6d10: aa1403e0     	mov	x0, x20
    6d14: 9400029b     	bl	0x7780 <_ZdlPv@plt>
    6d18: aa1803e0     	mov	x0, x24
    6d1c: 940002cd     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    6d20: f9401668     	ldr	x8, [x19, #0x28]
    6d24: f85e83a9     	ldur	x9, [x29, #-0x18]
    6d28: eb09011f     	cmp	x8, x9
    6d2c: 54000301     	b.ne	0x6d8c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x724>
    6d30: 2a1503e0     	mov	w0, w21
    6d34: 910a43ff     	add	sp, sp, #0x290
    6d38: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    6d3c: a94457f6     	ldp	x22, x21, [sp, #0x40]
    6d40: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    6d44: a94267fa     	ldp	x26, x25, [sp, #0x20]
    6d48: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    6d4c: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    6d50: d50323bf     	autiasp
    6d54: d65f03c0     	ret
    6d58: 97fff37b     	bl	0x3b44 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x124>
    6d5c: d28e5040     	mov	x0, #0x7282             // =29314
    6d60: f2a09de0     	movk	x0, #0x4ef, lsl #16
    6d64: f2d31320     	movk	x0, #0x9899, lsl #32
    6d68: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    6d6c: 9400029d     	bl	0x77e0 <__cfi_slowpath@plt>
    6d70: 17fffefe     	b	0x6968 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x300>
    6d74: d28e5040     	mov	x0, #0x7282             // =29314
    6d78: f2a09de0     	movk	x0, #0x4ef, lsl #16
    6d7c: f2d31320     	movk	x0, #0x9899, lsl #32
    6d80: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    6d84: 94000297     	bl	0x77e0 <__cfi_slowpath@plt>
    6d88: 17ffff79     	b	0x6b6c <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info+0x504>
    6d8c: 940002a1     	bl	0x7810 <__stack_chk_fail@plt>
    6d90: d503233f     	paciasp
    6d94: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    6d98: 910003fd     	mov	x29, sp
    6d9c: 52800200     	mov	w0, #0x10               // =16
    6da0: 9400027c     	bl	0x7790 <_Znwm@plt>
    6da4: d0000008     	adrp	x8, 0x8000
    6da8: 9116e108     	add	x8, x8, #0x5b8
    6dac: 91004108     	add	x8, x8, #0x10
    6db0: f9000008     	str	x8, [x0]
    6db4: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    6db8: d50323bf     	autiasp
    6dbc: d65f03c0     	ret
    6dc0: d503245f     	bti	c
    6dc4: d0000008     	adrp	x8, 0x8000
    6dc8: 9116e108     	add	x8, x8, #0x5b8
    6dcc: 91004108     	add	x8, x8, #0x10
    6dd0: f9000028     	str	x8, [x1]
    6dd4: d65f03c0     	ret
    6dd8: d503233f     	paciasp
    6ddc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    6de0: f9000bf3     	str	x19, [sp, #0x10]
    6de4: 910003fd     	mov	x29, sp
    6de8: aa0003f3     	mov	x19, x0
    6dec: 52800400     	mov	w0, #0x20               // =32
    6df0: 94000268     	bl	0x7790 <_Znwm@plt>
    6df4: d0000008     	adrp	x8, 0x8000
    6df8: 9112c108     	add	x8, x8, #0x4b0
    6dfc: 91004108     	add	x8, x8, #0x10
    6e00: f9000008     	str	x8, [x0]
    6e04: 3cc08260     	ldur	q0, [x19, #0x8]
    6e08: f9400e68     	ldr	x8, [x19, #0x18]
    6e0c: f9400bf3     	ldr	x19, [sp, #0x10]
    6e10: 3c808000     	stur	q0, [x0, #0x8]
    6e14: f9000c08     	str	x8, [x0, #0x18]
    6e18: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    6e1c: d50323bf     	autiasp
    6e20: d65f03c0     	ret
    6e24: d503245f     	bti	c
    6e28: d0000008     	adrp	x8, 0x8000
    6e2c: 9112c108     	add	x8, x8, #0x4b0
    6e30: 91004108     	add	x8, x8, #0x10
    6e34: f9000028     	str	x8, [x1]
    6e38: f9400c08     	ldr	x8, [x0, #0x18]
    6e3c: 3cc08000     	ldur	q0, [x0, #0x8]
    6e40: f9000c28     	str	x8, [x1, #0x18]
    6e44: 3c808020     	stur	q0, [x1, #0x8]
    6e48: d65f03c0     	ret

0000000000006e4c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info>:
    6e4c: d503233f     	paciasp
    6e50: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    6e54: a9016ffc     	stp	x28, x27, [sp, #0x10]
    6e58: a90267fa     	stp	x26, x25, [sp, #0x20]
    6e5c: a9035ff8     	stp	x24, x23, [sp, #0x30]
    6e60: a90457f6     	stp	x22, x21, [sp, #0x40]
    6e64: a9054ff4     	stp	x20, x19, [sp, #0x50]
    6e68: 910003fd     	mov	x29, sp
    6e6c: d10a43ff     	sub	sp, sp, #0x290
    6e70: d53bd053     	mrs	x19, TPIDR_EL0
    6e74: f9401668     	ldr	x8, [x19, #0x28]
    6e78: 91016018     	add	x24, x0, #0x58
    6e7c: aa0003f5     	mov	x21, x0
    6e80: aa1803e0     	mov	x0, x24
    6e84: aa0503fb     	mov	x27, x5
    6e88: 2a0403f4     	mov	w20, w4
    6e8c: aa0303f7     	mov	x23, x3
    6e90: 2a0203f9     	mov	w25, w2
    6e94: aa0103f6     	mov	x22, x1
    6e98: f81e83a8     	stur	x8, [x29, #-0x18]
    6e9c: f90033e3     	str	x3, [sp, #0x60]
    6ea0: b9005fe4     	str	w4, [sp, #0x5c]
    6ea4: 9400025f     	bl	0x7820 <_ZNSt3__15mutex4lockEv@plt>
    6ea8: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    6eac: b9005be8     	str	w8, [sp, #0x58]
    6eb0: f94006a8     	ldr	x8, [x21, #0x8]
    6eb4: b4001308     	cbz	x8, 0x7114 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x2c8>
    6eb8: f9400aa8     	ldr	x8, [x21, #0x10]
    6ebc: b4001528     	cbz	x8, 0x7160 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x314>
    6ec0: b400165b     	cbz	x27, 0x7188 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    6ec4: 34001634     	cbz	w20, 0x7188 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    6ec8: 34001619     	cbz	w25, 0x7188 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    6ecc: b40015f6     	cbz	x22, 0x7188 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    6ed0: b40015d7     	cbz	x23, 0x7188 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x33c>
    6ed4: a904d7f3     	stp	x19, x21, [sp, #0x48]
    6ed8: 2a1903f3     	mov	w19, w25
    6edc: aa1303e0     	mov	x0, x19
    6ee0: f90023f8     	str	x24, [sp, #0x40]
    6ee4: 910343f4     	add	x20, sp, #0xd0
    6ee8: b9001ff9     	str	w25, [sp, #0x1c]
    6eec: 94000229     	bl	0x7790 <_Znwm@plt>
    6ef0: aa1603e1     	mov	x1, x22
    6ef4: aa1303e2     	mov	x2, x19
    6ef8: f9001fe0     	str	x0, [sp, #0x38]
    6efc: f9000bf3     	str	x19, [sp, #0x10]
    6f00: 94000280     	bl	0x7900 <memcpy@plt>
    6f04: 6f00e400     	movi	v0.2d, #0000000000000000
    6f08: 910443fc     	add	x28, sp, #0x110
    6f0c: 910443e0     	add	x0, sp, #0x110
    6f10: ad0c0280     	stp	q0, q0, [x20, #0x180]
    6f14: ad0b0280     	stp	q0, q0, [x20, #0x160]
    6f18: ad0a0280     	stp	q0, q0, [x20, #0x140]
    6f1c: ad090280     	stp	q0, q0, [x20, #0x120]
    6f20: ad080280     	stp	q0, q0, [x20, #0x100]
    6f24: ad070280     	stp	q0, q0, [x20, #0xe0]
    6f28: ad060280     	stp	q0, q0, [x20, #0xc0]
    6f2c: ad050280     	stp	q0, q0, [x20, #0xa0]
    6f30: ad040280     	stp	q0, q0, [x20, #0x80]
    6f34: ad030280     	stp	q0, q0, [x20, #0x60]
    6f38: ad020280     	stp	q0, q0, [x20, #0x40]
    6f3c: 9100c393     	add	x19, x28, #0x30
    6f40: 94000280     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6f44: 91006380     	add	x0, x28, #0x18
    6f48: f9001be0     	str	x0, [sp, #0x30]
    6f4c: 9400027d     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6f50: aa1303e0     	mov	x0, x19
    6f54: f90017f3     	str	x19, [sp, #0x28]
    6f58: 9400027a     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6f5c: 91012380     	add	x0, x28, #0x48
    6f60: f90013e0     	str	x0, [sp, #0x20]
    6f64: 94000277     	bl	0x7940 <_ZN7android8hardware11hidl_handleC1Ev@plt>
    6f68: d0000009     	adrp	x9, 0x8000
    6f6c: 910343e8     	add	x8, sp, #0xd0
    6f70: 91186129     	add	x9, x9, #0x618
    6f74: aa1f03f6     	mov	x22, xzr
    6f78: 52800214     	mov	w20, #0x10              // =16
    6f7c: 910283f5     	add	x21, sp, #0xa0
    6f80: 91004113     	add	x19, x8, #0x10
    6f84: 91004139     	add	x25, x9, #0x10
    6f88: 9105c3fa     	add	x26, sp, #0x170
    6f8c: 1400000c     	b	0x6fbc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x170>
    6f90: aa1f03e1     	mov	x1, xzr
    6f94: aa1c03e0     	mov	x0, x28
    6f98: 9400026e     	bl	0x7950 <_ZN7android8hardware11hidl_handleaSEPK13native_handle@plt>
    6f9c: 8b160368     	add	x8, x27, x22
    6fa0: b9400508     	ldr	w8, [x8, #0x4]
    6fa4: 910022d6     	add	x22, x22, #0x8
    6fa8: f10082df     	cmp	x22, #0x20
    6fac: 91010294     	add	x20, x20, #0x40
    6fb0: b9001388     	str	w8, [x28, #0x10]
    6fb4: 9100639c     	add	x28, x28, #0x18
    6fb8: 54001060     	b.eq	0x71c4 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x378>
    6fbc: b8766b68     	ldr	w8, [x27, x22]
    6fc0: 37fffe88     	tbnz	w8, #0x1f, 0x6f90 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x144>
    6fc4: 52800020     	mov	w0, #0x1                // =1
    6fc8: 2a1f03e1     	mov	w1, wzr
    6fcc: 94000265     	bl	0x7960 <native_handle_create@plt>
    6fd0: d37df2d7     	lsl	x23, x22, #3
    6fd4: f8776b48     	ldr	x8, [x26, x23]
    6fd8: f90053f9     	str	x25, [sp, #0xa0]
    6fdc: f90063f5     	str	x21, [sp, #0xc0]
    6fe0: f90083f3     	str	x19, [sp, #0x100]
    6fe4: f90073f9     	str	x25, [sp, #0xe0]
    6fe8: f9006bff     	str	xzr, [sp, #0xd0]
    6fec: f8376b40     	str	x0, [x26, x23]
    6ff0: b4000128     	cbz	x8, 0x7014 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x1c8>
    6ff4: 8b160f49     	add	x9, x26, x22, lsl #3
    6ff8: f9401920     	ldr	x0, [x9, #0x30]
    6ffc: f90037e8     	str	x8, [sp, #0x68]
    7000: b40029e0     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    7004: f9400008     	ldr	x8, [x0]
    7008: 9101a3e1     	add	x1, sp, #0x68
    700c: f9401908     	ldr	x8, [x8, #0x30]
    7010: d63f0100     	blr	x8
    7014: 8b160f55     	add	x21, x26, x22, lsl #3
    7018: f9401aa0     	ldr	x0, [x21, #0x30]
    701c: 8b140358     	add	x24, x26, x20
    7020: f9001abf     	str	xzr, [x21, #0x30]
    7024: eb00031f     	cmp	x24, x0
    7028: 540000a0     	b.eq	0x703c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x1f0>
    702c: b40000e0     	cbz	x0, 0x7048 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x1fc>
    7030: f9400008     	ldr	x8, [x0]
    7034: f9401508     	ldr	x8, [x8, #0x28]
    7038: 14000003     	b	0x7044 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x1f8>
    703c: f9400008     	ldr	x8, [x0]
    7040: f9401108     	ldr	x8, [x8, #0x20]
    7044: d63f0100     	blr	x8
    7048: f94083e0     	ldr	x0, [sp, #0x100]
    704c: b40000c0     	cbz	x0, 0x7064 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x218>
    7050: eb00027f     	cmp	x19, x0
    7054: 540000c0     	b.eq	0x706c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x220>
    7058: f9001aa0     	str	x0, [x21, #0x30]
    705c: f90083ff     	str	xzr, [sp, #0x100]
    7060: 14000009     	b	0x7084 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x238>
    7064: f9001abf     	str	xzr, [x21, #0x30]
    7068: 14000007     	b	0x7084 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x238>
    706c: 8b160f48     	add	x8, x26, x22, lsl #3
    7070: f9001918     	str	x24, [x8, #0x30]
    7074: f9400008     	ldr	x8, [x0]
    7078: 8b140341     	add	x1, x26, x20
    707c: f9400d08     	ldr	x8, [x8, #0x18]
    7080: d63f0100     	blr	x8
    7084: f9406be8     	ldr	x8, [sp, #0xd0]
    7088: 910283f5     	add	x21, sp, #0xa0
    708c: f9006bff     	str	xzr, [sp, #0xd0]
    7090: b4000108     	cbz	x8, 0x70b0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x264>
    7094: f94083e0     	ldr	x0, [sp, #0x100]
    7098: f90037e8     	str	x8, [sp, #0x68]
    709c: b4002500     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    70a0: f9400008     	ldr	x8, [x0]
    70a4: 9101a3e1     	add	x1, sp, #0x68
    70a8: f9401908     	ldr	x8, [x8, #0x30]
    70ac: d63f0100     	blr	x8
    70b0: f94083e0     	ldr	x0, [sp, #0x100]
    70b4: eb00027f     	cmp	x19, x0
    70b8: 540000a0     	b.eq	0x70cc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x280>
    70bc: b40000e0     	cbz	x0, 0x70d8 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x28c>
    70c0: f9400008     	ldr	x8, [x0]
    70c4: f9401508     	ldr	x8, [x8, #0x28]
    70c8: 14000003     	b	0x70d4 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x288>
    70cc: f9400008     	ldr	x8, [x0]
    70d0: f9401108     	ldr	x8, [x8, #0x20]
    70d4: d63f0100     	blr	x8
    70d8: f94063e0     	ldr	x0, [sp, #0xc0]
    70dc: eb0002bf     	cmp	x21, x0
    70e0: 540000a0     	b.eq	0x70f4 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x2a8>
    70e4: b40000e0     	cbz	x0, 0x7100 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x2b4>
    70e8: f9400008     	ldr	x8, [x0]
    70ec: f9401508     	ldr	x8, [x8, #0x28]
    70f0: 14000003     	b	0x70fc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x2b0>
    70f4: f9400008     	ldr	x8, [x0]
    70f8: f9401108     	ldr	x8, [x8, #0x20]
    70fc: d63f0100     	blr	x8
    7100: b8766b68     	ldr	w8, [x27, x22]
    7104: f8776b49     	ldr	x9, [x26, x23]
    7108: b9000d28     	str	w8, [x9, #0xc]
    710c: f8776b41     	ldr	x1, [x26, x23]
    7110: 17ffffa1     	b	0x6f94 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x148>
    7114: f0ffffc1     	adrp	x1, 0x2000
    7118: f0ffffc2     	adrp	x2, 0x2000
    711c: f0ffffc3     	adrp	x3, 0x2000
    7120: 910b8c21     	add	x1, x1, #0x2e3
    7124: 910f3042     	add	x2, x2, #0x3cc
    7128: 910ccc63     	add	x3, x3, #0x333
    712c: 528000c0     	mov	w0, #0x6                // =6
    7130: 940001c0     	bl	0x7830 <__android_log_print@plt>
    7134: f94002a1     	ldr	x1, [x21]
    7138: b0000008     	adrp	x8, 0x8000
    713c: 9101a108     	add	x8, x8, #0x68
    7140: 91004108     	add	x8, x8, #0x10
    7144: eb08003f     	cmp	x1, x8
    7148: 54001fc1     	b.ne	0x7540 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f4>
    714c: 52800021     	mov	w1, #0x1                // =1
    7150: aa1503e0     	mov	x0, x21
    7154: 94000213     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    7158: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    715c: 140000e8     	b	0x74fc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    7160: f0ffffc1     	adrp	x1, 0x2000
    7164: f0ffffc2     	adrp	x2, 0x2000
    7168: f0ffffc3     	adrp	x3, 0x2000
    716c: 910b8c21     	add	x1, x1, #0x2e3
    7170: 91111842     	add	x2, x2, #0x446
    7174: 910ccc63     	add	x3, x3, #0x333
    7178: 528000c0     	mov	w0, #0x6                // =6
    717c: 940001ad     	bl	0x7830 <__android_log_print@plt>
    7180: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    7184: 140000de     	b	0x74fc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    7188: f0ffffc1     	adrp	x1, 0x2000
    718c: f0ffffc2     	adrp	x2, 0x2000
    7190: f0ffffc3     	adrp	x3, 0x2000
    7194: 910b8c21     	add	x1, x1, #0x2e3
    7198: 910a2c42     	add	x2, x2, #0x28b
    719c: 910ccc63     	add	x3, x3, #0x333
    71a0: 528000c0     	mov	w0, #0x6                // =6
    71a4: aa1603e4     	mov	x4, x22
    71a8: aa1703e5     	mov	x5, x23
    71ac: 2a1903e6     	mov	w6, w25
    71b0: 2a1403e7     	mov	w7, w20
    71b4: f90003fb     	str	x27, [sp]
    71b8: 9400019e     	bl	0x7830 <__android_log_print@plt>
    71bc: 128002b5     	mov	w21, #-0x16             // =-22
    71c0: 140000cf     	b	0x74fc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6b0>
    71c4: 6f00e400     	movi	v0.2d, #0000000000000000
    71c8: 910343e8     	add	x8, sp, #0xd0
    71cc: 3d800500     	str	q0, [x8, #0x10]
    71d0: f9402be8     	ldr	x8, [sp, #0x50]
    71d4: f9400bf5     	ldr	x21, [sp, #0x10]
    71d8: f9007bff     	str	xzr, [sp, #0xf0]
    71dc: 3d8037e0     	str	q0, [sp, #0xd0]
    71e0: b9401ff3     	ldr	w19, [sp, #0x1c]
    71e4: f940091b     	ldr	x27, [x8, #0x10]
    71e8: 52800028     	mov	w8, #0x1                // =1
    71ec: aa1503e0     	mov	x0, x21
    71f0: a90a7fff     	stp	xzr, xzr, [sp, #0xa0]
    71f4: b900abf3     	str	w19, [sp, #0xa8]
    71f8: 3902b3e8     	strb	w8, [sp, #0xac]
    71fc: 940001c5     	bl	0x7910 <_Znam@plt>
    7200: 2a1f03e1     	mov	w1, wzr
    7204: aa1503e2     	mov	x2, x21
    7208: aa0003fc     	mov	x28, x0
    720c: 940001c5     	bl	0x7920 <memset@plt>
    7210: f9401ff4     	ldr	x20, [sp, #0x38]
    7214: 7100067f     	cmp	w19, #0x1
    7218: f90053fc     	str	x28, [sp, #0xa0]
    721c: 39400288     	ldrb	w8, [x20]
    7220: 39000388     	strb	w8, [x28]
    7224: 54000180     	b.eq	0x7254 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x408>
    7228: 39400688     	ldrb	w8, [x20, #0x1]
    722c: 71000a7f     	cmp	w19, #0x2
    7230: 39000788     	strb	w8, [x28, #0x1]
    7234: 54000100     	b.eq	0x7254 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x408>
    7238: 52800048     	mov	w8, #0x2                // =2
    723c: f94053e9     	ldr	x9, [sp, #0xa0]
    7240: 38686a8a     	ldrb	w10, [x20, x8]
    7244: 3828692a     	strb	w10, [x9, x8]
    7248: 91000508     	add	x8, x8, #0x1
    724c: eb0802bf     	cmp	x21, x8
    7250: 54ffff61     	b.ne	0x723c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x3f0>
    7254: b0000008     	adrp	x8, 0x8000
    7258: 91144108     	add	x8, x8, #0x510
    725c: 910163e9     	add	x9, sp, #0x58
    7260: 910173ea     	add	x10, sp, #0x5c
    7264: 910183eb     	add	x11, sp, #0x60
    7268: 9101c3f3     	add	x19, sp, #0x70
    726c: 91004108     	add	x8, x8, #0x10
    7270: a9082fea     	stp	x10, x11, [sp, #0x80]
    7274: a90727e8     	stp	x8, x9, [sp, #0x70]
    7278: f9004bf3     	str	x19, [sp, #0x90]
    727c: f940037a     	ldr	x26, [x27]
    7280: d29c82e0     	mov	x0, #0xe417             // =58391
    7284: b9405ff9     	ldr	w25, [sp, #0x5c]
    7288: f2ad6c40     	movk	x0, #0x6b62, lsl #16
    728c: f2de7860     	movk	x0, #0xf3c3, lsl #32
    7290: f2ef4680     	movk	x0, #0x7a34, lsl #48
    7294: aa1a03e1     	mov	x1, x26
    7298: 94000152     	bl	0x77e0 <__cfi_slowpath@plt>
    729c: f9403f49     	ldr	x9, [x26, #0x78]
    72a0: 910343e8     	add	x8, sp, #0xd0
    72a4: 910283e1     	add	x1, sp, #0xa0
    72a8: 910443e3     	add	x3, sp, #0x110
    72ac: 9101c3e4     	add	x4, sp, #0x70
    72b0: aa1b03e0     	mov	x0, x27
    72b4: 2a1903e2     	mov	w2, w25
    72b8: d63f0120     	blr	x9
    72bc: f9404be0     	ldr	x0, [sp, #0x90]
    72c0: eb00027f     	cmp	x19, x0
    72c4: 540000e0     	b.eq	0x72e0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x494>
    72c8: a9444ff8     	ldp	x24, x19, [sp, #0x40]
    72cc: b4000120     	cbz	x0, 0x72f0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x4a4>
    72d0: f9400008     	ldr	x8, [x0]
    72d4: f9401508     	ldr	x8, [x8, #0x28]
    72d8: d63f0100     	blr	x8
    72dc: 14000005     	b	0x72f0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x4a4>
    72e0: f9400008     	ldr	x8, [x0]
    72e4: f9401108     	ldr	x8, [x8, #0x20]
    72e8: d63f0100     	blr	x8
    72ec: a9444ff8     	ldp	x24, x19, [sp, #0x40]
    72f0: 3942b3e8     	ldrb	w8, [sp, #0xac]
    72f4: f9402bf5     	ldr	x21, [sp, #0x50]
    72f8: 34000088     	cbz	w8, 0x7308 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x4bc>
    72fc: f94053e0     	ldr	x0, [sp, #0xa0]
    7300: b4000040     	cbz	x0, 0x7308 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x4bc>
    7304: 9400018b     	bl	0x7930 <_ZdaPv@plt>
    7308: b940d3e8     	ldr	w8, [sp, #0xd0]
    730c: 52800029     	mov	w9, #0x1                // =1
    7310: 3903c3e9     	strb	w9, [sp, #0xf0]
    7314: 340002a8     	cbz	w8, 0x7368 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x51c>
    7318: f0ffffc1     	adrp	x1, 0x2000
    731c: f0ffffc2     	adrp	x2, 0x2000
    7320: f0ffffc3     	adrp	x3, 0x2000
    7324: 910b8c21     	add	x1, x1, #0x2e3
    7328: 91126442     	add	x2, x2, #0x499
    732c: 910ccc63     	add	x3, x3, #0x333
    7330: 528000c0     	mov	w0, #0x6                // =6
    7334: 9400013f     	bl	0x7830 <__android_log_print@plt>
    7338: f94002a1     	ldr	x1, [x21]
    733c: b0000008     	adrp	x8, 0x8000
    7340: 9101a108     	add	x8, x8, #0x68
    7344: 91004108     	add	x8, x8, #0x10
    7348: eb08003f     	cmp	x1, x8
    734c: 54001061     	b.ne	0x7558 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x70c>
    7350: aa1503e0     	mov	x0, x21
    7354: 2a1f03e1     	mov	w1, wzr
    7358: 94000192     	bl	0x79a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>
    735c: 52b00015     	mov	w21, #-0x80000000       // =-2147483648
    7360: b9005bf5     	str	w21, [sp, #0x58]
    7364: 14000002     	b	0x736c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x520>
    7368: b9405bf5     	ldr	w21, [sp, #0x58]
    736c: 910343e0     	add	x0, sp, #0xd0
    7370: 94000120     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    7374: f94013e0     	ldr	x0, [sp, #0x20]
    7378: 9400017e     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    737c: f94017e0     	ldr	x0, [sp, #0x28]
    7380: 9400017c     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    7384: f9401be0     	ldr	x0, [sp, #0x30]
    7388: 9400017a     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    738c: 910443e0     	add	x0, sp, #0x110
    7390: 94000178     	bl	0x7970 <_ZN7android8hardware11hidl_handleD1Ev@plt>
    7394: f9411be8     	ldr	x8, [sp, #0x230]
    7398: f9011bff     	str	xzr, [sp, #0x230]
    739c: b4000108     	cbz	x8, 0x73bc <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x570>
    73a0: f94133e0     	ldr	x0, [sp, #0x260]
    73a4: f9008be8     	str	x8, [sp, #0x110]
    73a8: b4000ca0     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    73ac: f9400008     	ldr	x8, [x0]
    73b0: 910443e1     	add	x1, sp, #0x110
    73b4: f9401908     	ldr	x8, [x8, #0x30]
    73b8: d63f0100     	blr	x8
    73bc: f94133e0     	ldr	x0, [sp, #0x260]
    73c0: 9105c3e8     	add	x8, sp, #0x170
    73c4: 91034108     	add	x8, x8, #0xd0
    73c8: eb00011f     	cmp	x8, x0
    73cc: 540000a0     	b.eq	0x73e0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x594>
    73d0: b40000e0     	cbz	x0, 0x73ec <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x5a0>
    73d4: f9400008     	ldr	x8, [x0]
    73d8: f9401508     	ldr	x8, [x8, #0x28]
    73dc: 14000003     	b	0x73e8 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x59c>
    73e0: f9400008     	ldr	x8, [x0]
    73e4: f9401108     	ldr	x8, [x8, #0x20]
    73e8: d63f0100     	blr	x8
    73ec: f940fbe8     	ldr	x8, [sp, #0x1f0]
    73f0: f900fbff     	str	xzr, [sp, #0x1f0]
    73f4: b4000108     	cbz	x8, 0x7414 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x5c8>
    73f8: f94113e0     	ldr	x0, [sp, #0x220]
    73fc: f9008be8     	str	x8, [sp, #0x110]
    7400: b40009e0     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    7404: f9400008     	ldr	x8, [x0]
    7408: 910443e1     	add	x1, sp, #0x110
    740c: f9401908     	ldr	x8, [x8, #0x30]
    7410: d63f0100     	blr	x8
    7414: f94113e0     	ldr	x0, [sp, #0x220]
    7418: 9105c3e8     	add	x8, sp, #0x170
    741c: 91024108     	add	x8, x8, #0x90
    7420: eb00011f     	cmp	x8, x0
    7424: 540000a0     	b.eq	0x7438 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x5ec>
    7428: b40000e0     	cbz	x0, 0x7444 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x5f8>
    742c: f9400008     	ldr	x8, [x0]
    7430: f9401508     	ldr	x8, [x8, #0x28]
    7434: 14000003     	b	0x7440 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x5f4>
    7438: f9400008     	ldr	x8, [x0]
    743c: f9401108     	ldr	x8, [x8, #0x20]
    7440: d63f0100     	blr	x8
    7444: f940dbe8     	ldr	x8, [sp, #0x1b0]
    7448: f900dbff     	str	xzr, [sp, #0x1b0]
    744c: b4000108     	cbz	x8, 0x746c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x620>
    7450: f940f3e0     	ldr	x0, [sp, #0x1e0]
    7454: f9008be8     	str	x8, [sp, #0x110]
    7458: b4000720     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    745c: f9400008     	ldr	x8, [x0]
    7460: 910443e1     	add	x1, sp, #0x110
    7464: f9401908     	ldr	x8, [x8, #0x30]
    7468: d63f0100     	blr	x8
    746c: f940f3e0     	ldr	x0, [sp, #0x1e0]
    7470: 9105c3e8     	add	x8, sp, #0x170
    7474: 91014108     	add	x8, x8, #0x50
    7478: eb00011f     	cmp	x8, x0
    747c: 540000a0     	b.eq	0x7490 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x644>
    7480: b40000e0     	cbz	x0, 0x749c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x650>
    7484: f9400008     	ldr	x8, [x0]
    7488: f9401508     	ldr	x8, [x8, #0x28]
    748c: 14000003     	b	0x7498 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x64c>
    7490: f9400008     	ldr	x8, [x0]
    7494: f9401108     	ldr	x8, [x8, #0x20]
    7498: d63f0100     	blr	x8
    749c: f940bbe8     	ldr	x8, [sp, #0x170]
    74a0: f900bbff     	str	xzr, [sp, #0x170]
    74a4: b4000108     	cbz	x8, 0x74c4 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x678>
    74a8: f940d3e0     	ldr	x0, [sp, #0x1a0]
    74ac: f9008be8     	str	x8, [sp, #0x110]
    74b0: b4000460     	cbz	x0, 0x753c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6f0>
    74b4: f9400008     	ldr	x8, [x0]
    74b8: 910443e1     	add	x1, sp, #0x110
    74bc: f9401908     	ldr	x8, [x8, #0x30]
    74c0: d63f0100     	blr	x8
    74c4: f940d3e0     	ldr	x0, [sp, #0x1a0]
    74c8: 9105c3e8     	add	x8, sp, #0x170
    74cc: 91004108     	add	x8, x8, #0x10
    74d0: eb00011f     	cmp	x8, x0
    74d4: 540000a0     	b.eq	0x74e8 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x69c>
    74d8: b40000e0     	cbz	x0, 0x74f4 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6a8>
    74dc: f9400008     	ldr	x8, [x0]
    74e0: f9401508     	ldr	x8, [x8, #0x28]
    74e4: 14000003     	b	0x74f0 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x6a4>
    74e8: f9400008     	ldr	x8, [x0]
    74ec: f9401108     	ldr	x8, [x8, #0x20]
    74f0: d63f0100     	blr	x8
    74f4: aa1403e0     	mov	x0, x20
    74f8: 940000a2     	bl	0x7780 <_ZdlPv@plt>
    74fc: aa1803e0     	mov	x0, x24
    7500: 940000d4     	bl	0x7850 <_ZNSt3__15mutex6unlockEv@plt>
    7504: f9401668     	ldr	x8, [x19, #0x28]
    7508: f85e83a9     	ldur	x9, [x29, #-0x18]
    750c: eb09011f     	cmp	x8, x9
    7510: 54000301     	b.ne	0x7570 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x724>
    7514: 2a1503e0     	mov	w0, w21
    7518: 910a43ff     	add	sp, sp, #0x290
    751c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    7520: a94457f6     	ldp	x22, x21, [sp, #0x40]
    7524: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    7528: a94267fa     	ldp	x26, x25, [sp, #0x20]
    752c: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    7530: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    7534: d50323bf     	autiasp
    7538: d65f03c0     	ret
    753c: 97fff182     	bl	0x3b44 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_+0x124>
    7540: d28e5040     	mov	x0, #0x7282             // =29314
    7544: f2a09de0     	movk	x0, #0x4ef, lsl #16
    7548: f2d31320     	movk	x0, #0x9899, lsl #32
    754c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    7550: 940000a4     	bl	0x77e0 <__cfi_slowpath@plt>
    7554: 17fffefe     	b	0x714c <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x300>
    7558: d28e5040     	mov	x0, #0x7282             // =29314
    755c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    7560: f2d31320     	movk	x0, #0x9899, lsl #32
    7564: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    7568: 9400009e     	bl	0x77e0 <__cfi_slowpath@plt>
    756c: 17ffff79     	b	0x7350 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info+0x504>
    7570: 940000a8     	bl	0x7810 <__stack_chk_fail@plt>
    7574: d503233f     	paciasp
    7578: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    757c: 910003fd     	mov	x29, sp
    7580: 52800200     	mov	w0, #0x10               // =16
    7584: 94000083     	bl	0x7790 <_Znwm@plt>
    7588: b0000008     	adrp	x8, 0x8000
    758c: 91186108     	add	x8, x8, #0x618
    7590: 91004108     	add	x8, x8, #0x10
    7594: f9000008     	str	x8, [x0]
    7598: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    759c: d50323bf     	autiasp
    75a0: d65f03c0     	ret
    75a4: d503245f     	bti	c
    75a8: b0000008     	adrp	x8, 0x8000
    75ac: 91186108     	add	x8, x8, #0x618
    75b0: 91004108     	add	x8, x8, #0x10
    75b4: f9000028     	str	x8, [x1]
    75b8: d65f03c0     	ret
    75bc: d503233f     	paciasp
    75c0: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    75c4: f9000bf3     	str	x19, [sp, #0x10]
    75c8: 910003fd     	mov	x29, sp
    75cc: aa0003f3     	mov	x19, x0
    75d0: 52800400     	mov	w0, #0x20               // =32
    75d4: 9400006f     	bl	0x7790 <_Znwm@plt>
    75d8: b0000008     	adrp	x8, 0x8000
    75dc: 91144108     	add	x8, x8, #0x510
    75e0: 91004108     	add	x8, x8, #0x10
    75e4: f9000008     	str	x8, [x0]
    75e8: 3cc08260     	ldur	q0, [x19, #0x8]
    75ec: f9400e68     	ldr	x8, [x19, #0x18]
    75f0: f9400bf3     	ldr	x19, [sp, #0x10]
    75f4: 3c808000     	stur	q0, [x0, #0x8]
    75f8: f9000c08     	str	x8, [x0, #0x18]
    75fc: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    7600: d50323bf     	autiasp
    7604: d65f03c0     	ret
    7608: d503245f     	bti	c
    760c: b0000008     	adrp	x8, 0x8000
    7610: 91144108     	add	x8, x8, #0x510
    7614: 91004108     	add	x8, x8, #0x10
    7618: f9000028     	str	x8, [x1]
    761c: f9400c08     	ldr	x8, [x0, #0x18]
    7620: 3cc08000     	ldur	q0, [x0, #0x8]
    7624: f9000c28     	str	x8, [x1, #0x18]
    7628: 3c808020     	stur	q0, [x1, #0x8]
    762c: d65f03c0     	ret

0000000000007630 <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj>:
    7630: d503233f     	paciasp
    7634: d10183ff     	sub	sp, sp, #0x60
    7638: a9037bfd     	stp	x29, x30, [sp, #0x30]
    763c: a90457f6     	stp	x22, x21, [sp, #0x40]
    7640: a9054ff4     	stp	x20, x19, [sp, #0x50]
    7644: 9100c3fd     	add	x29, sp, #0x30
    7648: d53bd056     	mrs	x22, TPIDR_EL0
    764c: f94016c8     	ldr	x8, [x22, #0x28]
    7650: f81f83a8     	stur	x8, [x29, #-0x8]
    7654: f9400814     	ldr	x20, [x0, #0x10]
    7658: b4000294     	cbz	x20, 0x76a8 <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj+0x78>
    765c: f9400295     	ldr	x21, [x20]
    7660: d29c82e0     	mov	x0, #0xe417             // =58391
    7664: f2ad6c40     	movk	x0, #0x6b62, lsl #16
    7668: f2de7860     	movk	x0, #0xf3c3, lsl #32
    766c: 2a0103f3     	mov	w19, w1
    7670: f2ef4680     	movk	x0, #0x7a34, lsl #48
    7674: aa1503e1     	mov	x1, x21
    7678: 9400005a     	bl	0x77e0 <__cfi_slowpath@plt>
    767c: f94046a9     	ldr	x9, [x21, #0x88]
    7680: 910003e8     	mov	x8, sp
    7684: aa1403e0     	mov	x0, x20
    7688: 2a1303e1     	mov	w1, w19
    768c: d63f0120     	blr	x9
    7690: 910003e0     	mov	x0, sp
    7694: 940000d7     	bl	0x79f0 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>
    7698: b94027f3     	ldr	w19, [sp, #0x24]
    769c: 910003e0     	mov	x0, sp
    76a0: 94000054     	bl	0x77f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    76a4: 1400000a     	b	0x76cc <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj+0x9c>
    76a8: f0ffffc1     	adrp	x1, 0x2000
    76ac: f0ffffc2     	adrp	x2, 0x2000
    76b0: f0ffffc3     	adrp	x3, 0x2000
    76b4: 910b8c21     	add	x1, x1, #0x2e3
    76b8: 91111842     	add	x2, x2, #0x446
    76bc: 910de863     	add	x3, x3, #0x37a
    76c0: 528000c0     	mov	w0, #0x6                // =6
    76c4: 9400005b     	bl	0x7830 <__android_log_print@plt>
    76c8: 52b00013     	mov	w19, #-0x80000000       // =-2147483648
    76cc: f94016c8     	ldr	x8, [x22, #0x28]
    76d0: f85f83a9     	ldur	x9, [x29, #-0x8]
    76d4: eb09011f     	cmp	x8, x9
    76d8: 54000101     	b.ne	0x76f8 <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj+0xc8>
    76dc: 2a1303e0     	mov	w0, w19
    76e0: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    76e4: a94457f6     	ldp	x22, x21, [sp, #0x40]
    76e8: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    76ec: 910183ff     	add	sp, sp, #0x60
    76f0: d50323bf     	autiasp
    76f4: d65f03c0     	ret
    76f8: 94000046     	bl	0x7810 <__stack_chk_fail@plt>

00000000000076fc <_ZN4QTEE21QTEEGPConnectorClient19QTEEGPDeathNotifierC2ERS0_>:
    76fc: d503245f     	bti	c
    7700: f9400428     	ldr	x8, [x1, #0x8]
    7704: f9000008     	str	x8, [x0]
    7708: f9400829     	ldr	x9, [x1, #0x10]
    770c: f85e8108     	ldur	x8, [x8, #-0x18]
    7710: f8286809     	str	x9, [x0, x8]
    7714: f9400028     	ldr	x8, [x1]
    7718: f9000008     	str	x8, [x0]
    771c: f9400c29     	ldr	x9, [x1, #0x18]
    7720: f85e8108     	ldur	x8, [x8, #-0x18]
    7724: f8286809     	str	x9, [x0, x8]
    7728: f9000402     	str	x2, [x0, #0x8]
    772c: d65f03c0     	ret

Disassembly of section .plt:

0000000000007730 <.plt>:
    7730: d503245f     	bti	c
    7734: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    7738: b0000010     	adrp	x16, 0x8000
    773c: f9446211     	ldr	x17, [x16, #0x8c0]
    7740: 91230210     	add	x16, x16, #0x8c0
    7744: d61f0220     	br	x17
    7748: d503201f     	nop
    774c: d503201f     	nop

0000000000007750 <__cxa_finalize@plt>:
    7750: b0000010     	adrp	x16, 0x8000
    7754: f9446611     	ldr	x17, [x16, #0x8c8]
    7758: 91232210     	add	x16, x16, #0x8c8
    775c: d61f0220     	br	x17

0000000000007760 <abort@plt>:
    7760: b0000010     	adrp	x16, 0x8000
    7764: f9446a11     	ldr	x17, [x16, #0x8d0]
    7768: 91234210     	add	x16, x16, #0x8d0
    776c: d61f0220     	br	x17

0000000000007770 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector13tryGetServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>:
    7770: b0000010     	adrp	x16, 0x8000
    7774: f9446e11     	ldr	x17, [x16, #0x8d8]
    7778: 91236210     	add	x16, x16, #0x8d8
    777c: d61f0220     	br	x17

0000000000007780 <_ZdlPv@plt>:
    7780: b0000010     	adrp	x16, 0x8000
    7784: f9447211     	ldr	x17, [x16, #0x8e0]
    7788: 91238210     	add	x16, x16, #0x8e0
    778c: d61f0220     	br	x17

0000000000007790 <_Znwm@plt>:
    7790: b0000010     	adrp	x16, 0x8000
    7794: f9447611     	ldr	x17, [x16, #0x8e8]
    7798: 9123a210     	add	x16, x16, #0x8e8
    779c: d61f0220     	br	x17

00000000000077a0 <_ZN7android7RefBaseC2Ev@plt>:
    77a0: b0000010     	adrp	x16, 0x8000
    77a4: f9447a11     	ldr	x17, [x16, #0x8f0]
    77a8: 9123c210     	add	x16, x16, #0x8f0
    77ac: d61f0220     	br	x17

00000000000077b0 <_ZN7android23sp_report_stack_pointerEv@plt>:
    77b0: b0000010     	adrp	x16, 0x8000
    77b4: f9447e11     	ldr	x17, [x16, #0x8f8]
    77b8: 9123e210     	add	x16, x16, #0x8f8
    77bc: d61f0220     	br	x17

00000000000077c0 <_ZNK7android7RefBase9incStrongEPKv@plt>:
    77c0: b0000010     	adrp	x16, 0x8000
    77c4: f9448211     	ldr	x17, [x16, #0x900]
    77c8: 91240210     	add	x16, x16, #0x900
    77cc: d61f0220     	br	x17

00000000000077d0 <_ZNSt3__112basic_stringIcNS_11char_traitsIcEENS_9allocatorIcEEEC1ERKS5_@plt>:
    77d0: b0000010     	adrp	x16, 0x8000
    77d4: f9448611     	ldr	x17, [x16, #0x908]
    77d8: 91242210     	add	x16, x16, #0x908
    77dc: d61f0220     	br	x17

00000000000077e0 <__cfi_slowpath@plt>:
    77e0: b0000010     	adrp	x16, 0x8000
    77e4: f9448a11     	ldr	x17, [x16, #0x910]
    77e8: 91244210     	add	x16, x16, #0x910
    77ec: d61f0220     	br	x17

00000000000077f0 <_ZN7android8hardware7details13return_statusD2Ev@plt>:
    77f0: b0000010     	adrp	x16, 0x8000
    77f4: f9448e11     	ldr	x17, [x16, #0x918]
    77f8: 91246210     	add	x16, x16, #0x918
    77fc: d61f0220     	br	x17

0000000000007800 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    7800: b0000010     	adrp	x16, 0x8000
    7804: f9449211     	ldr	x17, [x16, #0x920]
    7808: 91248210     	add	x16, x16, #0x920
    780c: d61f0220     	br	x17

0000000000007810 <__stack_chk_fail@plt>:
    7810: b0000010     	adrp	x16, 0x8000
    7814: f9449611     	ldr	x17, [x16, #0x928]
    7818: 9124a210     	add	x16, x16, #0x928
    781c: d61f0220     	br	x17

0000000000007820 <_ZNSt3__15mutex4lockEv@plt>:
    7820: b0000010     	adrp	x16, 0x8000
    7824: f9449a11     	ldr	x17, [x16, #0x930]
    7828: 9124c210     	add	x16, x16, #0x930
    782c: d61f0220     	br	x17

0000000000007830 <__android_log_print@plt>:
    7830: b0000010     	adrp	x16, 0x8000
    7834: f9449e11     	ldr	x17, [x16, #0x938]
    7838: 9124e210     	add	x16, x16, #0x938
    783c: d61f0220     	br	x17

0000000000007840 <_ZN4QTEE19QTEEConnectorClient7recoverEv@plt>:
    7840: b0000010     	adrp	x16, 0x8000
    7844: f944a211     	ldr	x17, [x16, #0x940]
    7848: 91250210     	add	x16, x16, #0x940
    784c: d61f0220     	br	x17

0000000000007850 <_ZNSt3__15mutex6unlockEv@plt>:
    7850: b0000010     	adrp	x16, 0x8000
    7854: f944a611     	ldr	x17, [x16, #0x948]
    7858: 91252210     	add	x16, x16, #0x948
    785c: d61f0220     	br	x17

0000000000007860 <_ZN7android7RefBaseD2Ev@plt>:
    7860: b0000010     	adrp	x16, 0x8000
    7864: f944aa11     	ldr	x17, [x16, #0x950]
    7868: 91254210     	add	x16, x16, #0x950
    786c: d61f0220     	br	x17

0000000000007870 <_ZN7android14sp_report_raceEv@plt>:
    7870: b0000010     	adrp	x16, 0x8000
    7874: f944ae11     	ldr	x17, [x16, #0x958]
    7878: 91256210     	add	x16, x16, #0x958
    787c: d61f0220     	br	x17

0000000000007880 <sleep@plt>:
    7880: b0000010     	adrp	x16, 0x8000
    7884: f944b211     	ldr	x17, [x16, #0x960]
    7888: 91258210     	add	x16, x16, #0x960
    788c: d61f0220     	br	x17

0000000000007890 <_ZN4QTEE19QTEEConnectorClient6doLoadEv@plt>:
    7890: b0000010     	adrp	x16, 0x8000
    7894: f944b611     	ldr	x17, [x16, #0x968]
    7898: 9125a210     	add	x16, x16, #0x968
    789c: d61f0220     	br	x17

00000000000078a0 <_ZN7android8hardware11hidl_stringC1ERKNSt3__112basic_stringIcNS2_11char_traitsIcEENS2_9allocatorIcEEEE@plt>:
    78a0: b0000010     	adrp	x16, 0x8000
    78a4: f944ba11     	ldr	x17, [x16, #0x970]
    78a8: 9125c210     	add	x16, x16, #0x970
    78ac: d61f0220     	br	x17

00000000000078b0 <_ZN7android8hardware11hidl_stringD1Ev@plt>:
    78b0: b0000010     	adrp	x16, 0x8000
    78b4: f944be11     	ldr	x17, [x16, #0x978]
    78b8: 9125e210     	add	x16, x16, #0x978
    78bc: d61f0220     	br	x17

00000000000078c0 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_04IAppEEaSERKS7_@plt>:
    78c0: b0000010     	adrp	x16, 0x8000
    78c4: f944c211     	ldr	x17, [x16, #0x980]
    78c8: 91260210     	add	x16, x16, #0x980
    78cc: d61f0220     	br	x17

00000000000078d0 <_ZN4QTEE19QTEEConnectorClientD2Ev@plt>:
    78d0: b0000010     	adrp	x16, 0x8000
    78d4: f944c611     	ldr	x17, [x16, #0x988]
    78d8: 91262210     	add	x16, x16, #0x988
    78dc: d61f0220     	br	x17

00000000000078e0 <_ZN4QTEE19QTEEConnectorClient6unloadEv@plt>:
    78e0: b0000010     	adrp	x16, 0x8000
    78e4: f944ca11     	ldr	x17, [x16, #0x990]
    78e8: 91264210     	add	x16, x16, #0x990
    78ec: d61f0220     	br	x17

00000000000078f0 <_ZNSt3__15mutexD1Ev@plt>:
    78f0: b0000010     	adrp	x16, 0x8000
    78f4: f944ce11     	ldr	x17, [x16, #0x998]
    78f8: 91266210     	add	x16, x16, #0x998
    78fc: d61f0220     	br	x17

0000000000007900 <memcpy@plt>:
    7900: b0000010     	adrp	x16, 0x8000
    7904: f944d211     	ldr	x17, [x16, #0x9a0]
    7908: 91268210     	add	x16, x16, #0x9a0
    790c: d61f0220     	br	x17

0000000000007910 <_Znam@plt>:
    7910: b0000010     	adrp	x16, 0x8000
    7914: f944d611     	ldr	x17, [x16, #0x9a8]
    7918: 9126a210     	add	x16, x16, #0x9a8
    791c: d61f0220     	br	x17

0000000000007920 <memset@plt>:
    7920: b0000010     	adrp	x16, 0x8000
    7924: f944da11     	ldr	x17, [x16, #0x9b0]
    7928: 9126c210     	add	x16, x16, #0x9b0
    792c: d61f0220     	br	x17

0000000000007930 <_ZdaPv@plt>:
    7930: b0000010     	adrp	x16, 0x8000
    7934: f944de11     	ldr	x17, [x16, #0x9b8]
    7938: 9126e210     	add	x16, x16, #0x9b8
    793c: d61f0220     	br	x17

0000000000007940 <_ZN7android8hardware11hidl_handleC1Ev@plt>:
    7940: b0000010     	adrp	x16, 0x8000
    7944: f944e211     	ldr	x17, [x16, #0x9c0]
    7948: 91270210     	add	x16, x16, #0x9c0
    794c: d61f0220     	br	x17

0000000000007950 <_ZN7android8hardware11hidl_handleaSEPK13native_handle@plt>:
    7950: b0000010     	adrp	x16, 0x8000
    7954: f944e611     	ldr	x17, [x16, #0x9c8]
    7958: 91272210     	add	x16, x16, #0x9c8
    795c: d61f0220     	br	x17

0000000000007960 <native_handle_create@plt>:
    7960: b0000010     	adrp	x16, 0x8000
    7964: f944ea11     	ldr	x17, [x16, #0x9d0]
    7968: 91274210     	add	x16, x16, #0x9d0
    796c: d61f0220     	br	x17

0000000000007970 <_ZN7android8hardware11hidl_handleD1Ev@plt>:
    7970: b0000010     	adrp	x16, 0x8000
    7974: f944ee11     	ldr	x17, [x16, #0x9d8]
    7978: 91276210     	add	x16, x16, #0x9d8
    797c: d61f0220     	br	x17

0000000000007980 <native_handle_delete@plt>:
    7980: b0000010     	adrp	x16, 0x8000
    7984: f944f211     	ldr	x17, [x16, #0x9e0]
    7988: 91278210     	add	x16, x16, #0x9e0
    798c: d61f0220     	br	x17

0000000000007990 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector13tryGetServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>:
    7990: b0000010     	adrp	x16, 0x8000
    7994: f944f611     	ldr	x17, [x16, #0x9e8]
    7998: 9127a210     	add	x16, x16, #0x9e8
    799c: d61f0220     	br	x17

00000000000079a0 <_ZN4QTEE21QTEEGPConnectorClient7clearUpEb@plt>:
    79a0: b0000010     	adrp	x16, 0x8000
    79a4: f944fa11     	ldr	x17, [x16, #0x9f0]
    79a8: 9127c210     	add	x16, x16, #0x9f0
    79ac: d61f0220     	br	x17

00000000000079b0 <_ZN4QTEE21QTEEGPConnectorClientD2Ev@plt>:
    79b0: b0000010     	adrp	x16, 0x8000
    79b4: f944fe11     	ldr	x17, [x16, #0x9f8]
    79b8: 9127e210     	add	x16, x16, #0x9f8
    79bc: d61f0220     	br	x17

00000000000079c0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>:
    79c0: b0000010     	adrp	x16, 0x8000
    79c4: f9450211     	ldr	x17, [x16, #0xa00]
    79c8: 91280210     	add	x16, x16, #0xa00
    79cc: d61f0220     	br	x17

00000000000079d0 <_ZN4QTEE21QTEEGPConnectorClient6doLoadERi@plt>:
    79d0: b0000010     	adrp	x16, 0x8000
    79d4: f9450611     	ldr	x17, [x16, #0xa08]
    79d8: 91282210     	add	x16, x16, #0xa08
    79dc: d61f0220     	br	x17

00000000000079e0 <_ZN7android2spIN6vendor3qti8hardware13qteeconnector4V1_06IGPAppEEaSERKS7_@plt>:
    79e0: b0000010     	adrp	x16, 0x8000
    79e4: f9450a11     	ldr	x17, [x16, #0xa10]
    79e8: 91284210     	add	x16, x16, #0xa10
    79ec: d61f0220     	br	x17

00000000000079f0 <_ZNK7android8hardware7details13return_status16onValueRetrievalEv@plt>:
    79f0: b0000010     	adrp	x16, 0x8000
    79f4: f9450e11     	ldr	x17, [x16, #0xa18]
    79f8: 91286210     	add	x16, x16, #0xa18
    79fc: d61f0220     	br	x17
