
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/lib64/libGPQTEEC_vendor.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000003000 <.text>:
    3000: d503245f     	bti	c
    3004: 90000020     	adrp	x0, 0x7000
    3008: 91000000     	add	x0, x0, #0x0
    300c: 14000c81     	b	0x6210 <__cxa_finalize@plt>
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
    304c: 94000c75     	bl	0x6220 <abort@plt>
    3050: d503245f     	bti	c
    3054: 2a1f03e0     	mov	w0, wzr
    3058: d65f03c0     	ret
    305c: d503245f     	bti	c
    3060: d65f03c0     	ret
    3064: d503233f     	paciasp
    3068: d10143ff     	sub	sp, sp, #0x50
    306c: a9017bfd     	stp	x29, x30, [sp, #0x10]
    3070: f90013f7     	str	x23, [sp, #0x20]
    3074: a90357f6     	stp	x22, x21, [sp, #0x30]
    3078: a9044ff4     	stp	x20, x19, [sp, #0x40]
    307c: 910043fd     	add	x29, sp, #0x10
    3080: aa0103f5     	mov	x21, x1
    3084: f9400c37     	ldr	x23, [x1, #0x18]
    3088: 90000021     	adrp	x1, 0x7000
    308c: f9415421     	ldr	x1, [x1, #0x2a8]
    3090: aa0003f6     	mov	x22, x0
    3094: 52800400     	mov	w0, #0x20               // =32
    3098: 94000c66     	bl	0x6230 <_ZnwmRKSt9nothrow_t@plt>
    309c: b4000360     	cbz	x0, 0x3108 <.text+0x108>
    30a0: 6f00e400     	movi	v0.2d, #0000000000000000
    30a4: ad000000     	stp	q0, q0, [x0]
    30a8: f90006e0     	str	x0, [x23, #0x8]
    30ac: f94006a1     	ldr	x1, [x21, #0x8]
    30b0: aa0003f3     	mov	x19, x0
    30b4: b4000461     	cbz	x1, 0x3140 <.text+0x140>
    30b8: aa1303e0     	mov	x0, x19
    30bc: 94000040     	bl	0x31bc <.text+0x1bc>
    30c0: 2a0003f4     	mov	w20, w0
    30c4: 34000460     	cbz	w0, 0x3150 <.text+0x150>
    30c8: d0ffffe8     	adrp	x8, 0x1000
    30cc: 911ffd08     	add	x8, x8, #0x7ff
    30d0: d0ffffe1     	adrp	x1, 0x1000
    30d4: d0ffffe2     	adrp	x2, 0x1000
    30d8: d0ffffe5     	adrp	x5, 0x1000
    30dc: 911db821     	add	x1, x1, #0x76e
    30e0: 91212842     	add	x2, x2, #0x84a
    30e4: 910c7ca5     	add	x5, x5, #0x31f
    30e8: 91010503     	add	x3, x8, #0x41
    30ec: 528000c0     	mov	w0, #0x6                // =6
    30f0: 52801bc4     	mov	w4, #0xde               // =222
    30f4: 94000c53     	bl	0x6240 <__android_log_print@plt>
    30f8: aa1303e0     	mov	x0, x19
    30fc: 94000c55     	bl	0x6250 <_ZdlPv@plt>
    3100: f90006ff     	str	xzr, [x23, #0x8]
    3104: 14000026     	b	0x319c <.text+0x19c>
    3108: d0ffffe8     	adrp	x8, 0x1000
    310c: 911ffd08     	add	x8, x8, #0x7ff
    3110: d0ffffe1     	adrp	x1, 0x1000
    3114: d0ffffe2     	adrp	x2, 0x1000
    3118: d0ffffe5     	adrp	x5, 0x1000
    311c: 911db821     	add	x1, x1, #0x76e
    3120: 91037442     	add	x2, x2, #0xdd
    3124: 910c7ca5     	add	x5, x5, #0x31f
    3128: 91010503     	add	x3, x8, #0x41
    312c: 528000c0     	mov	w0, #0x6                // =6
    3130: 52801aa4     	mov	w4, #0xd5               // =213
    3134: 94000c43     	bl	0x6240 <__android_log_print@plt>
    3138: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    313c: 14000018     	b	0x319c <.text+0x19c>
    3140: 12800008     	mov	w8, #-0x1               // =-1
    3144: 2a1f03f4     	mov	w20, wzr
    3148: b9000e68     	str	w8, [x19, #0xc]
    314c: 14000014     	b	0x319c <.text+0x19c>
    3150: 52800028     	mov	w8, #0x1                // =1
    3154: f9000276     	str	x22, [x19]
    3158: b9000a68     	str	w8, [x19, #0x8]
    315c: f9400a66     	ldr	x6, [x19, #0x10]
    3160: b9401a67     	ldr	w7, [x19, #0x18]
    3164: f94002a8     	ldr	x8, [x21]
    3168: d0ffffe9     	adrp	x9, 0x1000
    316c: 911ffd29     	add	x9, x9, #0x7ff
    3170: d0ffffe1     	adrp	x1, 0x1000
    3174: d0ffffe2     	adrp	x2, 0x1000
    3178: d0ffffe5     	adrp	x5, 0x1000
    317c: 911db821     	add	x1, x1, #0x76e
    3180: 91061442     	add	x2, x2, #0x185
    3184: 910c7ca5     	add	x5, x5, #0x31f
    3188: 91010523     	add	x3, x9, #0x41
    318c: 52800060     	mov	w0, #0x3                // =3
    3190: 52801cc4     	mov	w4, #0xe6               // =230
    3194: f90003e8     	str	x8, [sp]
    3198: 94000c2a     	bl	0x6240 <__android_log_print@plt>
    319c: 2a1403e0     	mov	w0, w20
    31a0: a9444ff4     	ldp	x20, x19, [sp, #0x40]
    31a4: a94357f6     	ldp	x22, x21, [sp, #0x30]
    31a8: f94013f7     	ldr	x23, [sp, #0x20]
    31ac: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    31b0: 910143ff     	add	sp, sp, #0x50
    31b4: d50323bf     	autiasp
    31b8: d65f03c0     	ret
    31bc: d503233f     	paciasp
    31c0: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    31c4: f9000bf5     	str	x21, [sp, #0x10]
    31c8: a9024ff4     	stp	x20, x19, [sp, #0x20]
    31cc: 910003fd     	mov	x29, sp
    31d0: b13ffc28     	adds	x8, x1, #0xfff
    31d4: 54000922     	b.hs	0x32f8 <.text+0x2f8>
    31d8: aa0003f3     	mov	x19, x0
    31dc: d0ffffe0     	adrp	x0, 0x1000
    31e0: aa0103f4     	mov	x20, x1
    31e4: 9274cd01     	and	x1, x8, #0xfffffffffffff000
    31e8: 910d8400     	add	x0, x0, #0x361
    31ec: 94000c1d     	bl	0x6260 <ashmem_create_region@plt>
    31f0: 37f803c0     	tbnz	w0, #0x1f, 0x3268 <.text+0x268>
    31f4: 2a0003f5     	mov	w21, w0
    31f8: 52800062     	mov	w2, #0x3                // =3
    31fc: 52800023     	mov	w3, #0x1                // =1
    3200: aa1f03e0     	mov	x0, xzr
    3204: aa1403e1     	mov	x1, x20
    3208: 2a1503e4     	mov	w4, w21
    320c: aa1f03e5     	mov	x5, xzr
    3210: 94000c18     	bl	0x6270 <mmap@plt>
    3214: b100041f     	cmn	x0, #0x1
    3218: 54000440     	b.eq	0x32a0 <.text+0x2a0>
    321c: d0ffffe8     	adrp	x8, 0x1000
    3220: 911ffd08     	add	x8, x8, #0x7ff
    3224: d0ffffe1     	adrp	x1, 0x1000
    3228: d0ffffe2     	adrp	x2, 0x1000
    322c: d0ffffe5     	adrp	x5, 0x1000
    3230: aa0003e6     	mov	x6, x0
    3234: f9000a60     	str	x0, [x19, #0x10]
    3238: 911db821     	add	x1, x1, #0x76e
    323c: 9125c442     	add	x2, x2, #0x971
    3240: 911ca8a5     	add	x5, x5, #0x72a
    3244: 91010503     	add	x3, x8, #0x41
    3248: 52800060     	mov	w0, #0x3                // =3
    324c: 52800da4     	mov	w4, #0x6d               // =109
    3250: 2a1403e7     	mov	w7, w20
    3254: b9001a74     	str	w20, [x19, #0x18]
    3258: b9000e75     	str	w21, [x19, #0xc]
    325c: 94000bf9     	bl	0x6240 <__android_log_print@plt>
    3260: 2a1f03e0     	mov	w0, wzr
    3264: 14000020     	b	0x32e4 <.text+0x2e4>
    3268: d0ffffe8     	adrp	x8, 0x1000
    326c: 911ffd08     	add	x8, x8, #0x7ff
    3270: d0ffffe1     	adrp	x1, 0x1000
    3274: d0ffffe2     	adrp	x2, 0x1000
    3278: d0ffffe5     	adrp	x5, 0x1000
    327c: 911db821     	add	x1, x1, #0x76e
    3280: 91107042     	add	x2, x2, #0x41c
    3284: 911ca8a5     	add	x5, x5, #0x72a
    3288: 91010503     	add	x3, x8, #0x41
    328c: 528000c0     	mov	w0, #0x6                // =6
    3290: 52800be4     	mov	w4, #0x5f               // =95
    3294: 94000beb     	bl	0x6240 <__android_log_print@plt>
    3298: 52bfffe0     	mov	w0, #-0x10000           // =-65536
    329c: 14000012     	b	0x32e4 <.text+0x2e4>
    32a0: d0ffffe8     	adrp	x8, 0x1000
    32a4: 911ffd08     	add	x8, x8, #0x7ff
    32a8: d0ffffe1     	adrp	x1, 0x1000
    32ac: d0ffffe2     	adrp	x2, 0x1000
    32b0: d0ffffe5     	adrp	x5, 0x1000
    32b4: 911db821     	add	x1, x1, #0x76e
    32b8: 91073442     	add	x2, x2, #0x1cd
    32bc: 911ca8a5     	add	x5, x5, #0x72a
    32c0: 91010503     	add	x3, x8, #0x41
    32c4: 528000c0     	mov	w0, #0x6                // =6
    32c8: 52800cc4     	mov	w4, #0x66               // =102
    32cc: 94000bdd     	bl	0x6240 <__android_log_print@plt>
    32d0: 2a1503e0     	mov	w0, w21
    32d4: 94000beb     	bl	0x6280 <close@plt>
    32d8: 12800008     	mov	w8, #-0x1               // =-1
    32dc: 129ffe60     	mov	w0, #-0xfff4            // =-65524
    32e0: b9000e68     	str	w8, [x19, #0xc]
    32e4: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    32e8: f9400bf5     	ldr	x21, [sp, #0x10]
    32ec: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    32f0: d50323bf     	autiasp
    32f4: d65f03c0     	ret
    32f8: 2a1f03e0     	mov	w0, wzr
    32fc: 94000bc9     	bl	0x6220 <abort@plt>
    3300: d503233f     	paciasp
    3304: a9bc7bfd     	stp	x29, x30, [sp, #-0x40]!
    3308: f9000bf7     	str	x23, [sp, #0x10]
    330c: a90257f6     	stp	x22, x21, [sp, #0x20]
    3310: a9034ff4     	stp	x20, x19, [sp, #0x30]
    3314: 910003fd     	mov	x29, sp
    3318: aa0103f6     	mov	x22, x1
    331c: f9400c37     	ldr	x23, [x1, #0x18]
    3320: 90000021     	adrp	x1, 0x7000
    3324: f9415421     	ldr	x1, [x1, #0x2a8]
    3328: aa0003f5     	mov	x21, x0
    332c: 52800400     	mov	w0, #0x20               // =32
    3330: 94000bc0     	bl	0x6230 <_ZnwmRKSt9nothrow_t@plt>
    3334: b4000340     	cbz	x0, 0x339c <.text+0x39c>
    3338: 6f00e400     	movi	v0.2d, #0000000000000000
    333c: ad000000     	stp	q0, q0, [x0]
    3340: f90006e0     	str	x0, [x23, #0x8]
    3344: f94006c1     	ldr	x1, [x22, #0x8]
    3348: aa0003f3     	mov	x19, x0
    334c: b4000481     	cbz	x1, 0x33dc <.text+0x3dc>
    3350: aa1303e0     	mov	x0, x19
    3354: 97ffff9a     	bl	0x31bc <.text+0x1bc>
    3358: 2a0003f4     	mov	w20, w0
    335c: 34000660     	cbz	w0, 0x3428 <.text+0x428>
    3360: d0ffffe8     	adrp	x8, 0x1000
    3364: 911ffd08     	add	x8, x8, #0x7ff
    3368: d0ffffe1     	adrp	x1, 0x1000
    336c: d0ffffe2     	adrp	x2, 0x1000
    3370: d0ffffe5     	adrp	x5, 0x1000
    3374: 911db821     	add	x1, x1, #0x76e
    3378: 91212842     	add	x2, x2, #0x84a
    337c: 911dd8a5     	add	x5, x5, #0x776
    3380: 91010503     	add	x3, x8, #0x41
    3384: 528000c0     	mov	w0, #0x6                // =6
    3388: 52802804     	mov	w4, #0x140              // =320
    338c: 94000bad     	bl	0x6240 <__android_log_print@plt>
    3390: aa1303e0     	mov	x0, x19
    3394: 94000baf     	bl	0x6250 <_ZdlPv@plt>
    3398: 1400000f     	b	0x33d4 <.text+0x3d4>
    339c: d0ffffe8     	adrp	x8, 0x1000
    33a0: 911ffd08     	add	x8, x8, #0x7ff
    33a4: d0ffffe1     	adrp	x1, 0x1000
    33a8: d0ffffe2     	adrp	x2, 0x1000
    33ac: d0ffffe5     	adrp	x5, 0x1000
    33b0: 911db821     	add	x1, x1, #0x76e
    33b4: 91037442     	add	x2, x2, #0xdd
    33b8: 911dd8a5     	add	x5, x5, #0x776
    33bc: 91010503     	add	x3, x8, #0x41
    33c0: 528000c0     	mov	w0, #0x6                // =6
    33c4: 52802644     	mov	w4, #0x132              // =306
    33c8: 94000b9e     	bl	0x6240 <__android_log_print@plt>
    33cc: 129ffe74     	mov	w20, #-0xfff4           // =-65524
    33d0: b40004f7     	cbz	x23, 0x346c <.text+0x46c>
    33d4: f90006ff     	str	xzr, [x23, #0x8]
    33d8: 14000025     	b	0x346c <.text+0x46c>
    33dc: d0ffffe8     	adrp	x8, 0x1000
    33e0: 911ffd08     	add	x8, x8, #0x7ff
    33e4: d0ffffe1     	adrp	x1, 0x1000
    33e8: d0ffffe2     	adrp	x2, 0x1000
    33ec: d0ffffe5     	adrp	x5, 0x1000
    33f0: 911db821     	add	x1, x1, #0x76e
    33f4: 911a5842     	add	x2, x2, #0x696
    33f8: 911dd8a5     	add	x5, x5, #0x776
    33fc: 91010503     	add	x3, x8, #0x41
    3400: 52800060     	mov	w0, #0x3                // =3
    3404: 52802704     	mov	w4, #0x138              // =312
    3408: 94000b8e     	bl	0x6240 <__android_log_print@plt>
    340c: 12800008     	mov	w8, #-0x1               // =-1
    3410: 6f00e400     	movi	v0.2d, #0000000000000000
    3414: 2a1f03f4     	mov	w20, wzr
    3418: f90002c8     	str	x8, [x22]
    341c: ad000260     	stp	q0, q0, [x19]
    3420: b9000e68     	str	w8, [x19, #0xc]
    3424: 14000012     	b	0x346c <.text+0x46c>
    3428: f9400a66     	ldr	x6, [x19, #0x10]
    342c: d0ffffe8     	adrp	x8, 0x1000
    3430: 911ffd08     	add	x8, x8, #0x7ff
    3434: d0ffffe1     	adrp	x1, 0x1000
    3438: f90002c6     	str	x6, [x22]
    343c: b9401a67     	ldr	w7, [x19, #0x18]
    3440: d0ffffe2     	adrp	x2, 0x1000
    3444: d0ffffe5     	adrp	x5, 0x1000
    3448: 911db821     	add	x1, x1, #0x76e
    344c: 91143842     	add	x2, x2, #0x50e
    3450: 911dd8a5     	add	x5, x5, #0x776
    3454: 91010503     	add	x3, x8, #0x41
    3458: 52800060     	mov	w0, #0x3                // =3
    345c: 528028a4     	mov	w4, #0x145              // =325
    3460: 94000b78     	bl	0x6240 <__android_log_print@plt>
    3464: b9000a7f     	str	wzr, [x19, #0x8]
    3468: f9000275     	str	x21, [x19]
    346c: 2a1403e0     	mov	w0, w20
    3470: a9434ff4     	ldp	x20, x19, [sp, #0x30]
    3474: a94257f6     	ldp	x22, x21, [sp, #0x20]
    3478: f9400bf7     	ldr	x23, [sp, #0x10]
    347c: a8c47bfd     	ldp	x29, x30, [sp], #0x40
    3480: d50323bf     	autiasp
    3484: d65f03c0     	ret
    3488: d503233f     	paciasp
    348c: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    3490: a90157f6     	stp	x22, x21, [sp, #0x10]
    3494: a9024ff4     	stp	x20, x19, [sp, #0x20]
    3498: 910003fd     	mov	x29, sp
    349c: f9400c16     	ldr	x22, [x0, #0x18]
    34a0: b4000656     	cbz	x22, 0x3568 <.text+0x568>
    34a4: f94006d4     	ldr	x20, [x22, #0x8]
    34a8: b4000614     	cbz	x20, 0x3568 <.text+0x568>
    34ac: b9400a88     	ldr	w8, [x20, #0x8]
    34b0: 7100051f     	cmp	w8, #0x1
    34b4: 54000548     	b.hi	0x355c <.text+0x55c>
    34b8: f9400a86     	ldr	x6, [x20, #0x10]
    34bc: d0ffffe8     	adrp	x8, 0x1000
    34c0: 911ffd08     	add	x8, x8, #0x7ff
    34c4: d0ffffe1     	adrp	x1, 0x1000
    34c8: d0ffffe2     	adrp	x2, 0x1000
    34cc: d0ffffe5     	adrp	x5, 0x1000
    34d0: 91010515     	add	x21, x8, #0x41
    34d4: aa0003f3     	mov	x19, x0
    34d8: 911db821     	add	x1, x1, #0x76e
    34dc: 91044c42     	add	x2, x2, #0x113
    34e0: 9116b0a5     	add	x5, x5, #0x5ac
    34e4: 52800060     	mov	w0, #0x3                // =3
    34e8: 52802f64     	mov	w4, #0x17b              // =379
    34ec: aa1503e3     	mov	x3, x21
    34f0: 94000b54     	bl	0x6240 <__android_log_print@plt>
    34f4: f9400a86     	ldr	x6, [x20, #0x10]
    34f8: b4000226     	cbz	x6, 0x353c <.text+0x53c>
    34fc: b9401a87     	ldr	w7, [x20, #0x18]
    3500: d0ffffe1     	adrp	x1, 0x1000
    3504: d0ffffe2     	adrp	x2, 0x1000
    3508: d0ffffe5     	adrp	x5, 0x1000
    350c: 911db821     	add	x1, x1, #0x76e
    3510: 91126c42     	add	x2, x2, #0x49b
    3514: 9118c4a5     	add	x5, x5, #0x631
    3518: 52800060     	mov	w0, #0x3                // =3
    351c: 52801024     	mov	w4, #0x81               // =129
    3520: aa1503e3     	mov	x3, x21
    3524: 94000b47     	bl	0x6240 <__android_log_print@plt>
    3528: f9400a80     	ldr	x0, [x20, #0x10]
    352c: b9401a81     	ldr	w1, [x20, #0x18]
    3530: 94000b58     	bl	0x6290 <munmap@plt>
    3534: f9000a9f     	str	xzr, [x20, #0x10]
    3538: b9001a9f     	str	wzr, [x20, #0x18]
    353c: b9400e80     	ldr	w0, [x20, #0xc]
    3540: 37f80080     	tbnz	w0, #0x1f, 0x3550 <.text+0x550>
    3544: 94000b4f     	bl	0x6280 <close@plt>
    3548: 12800008     	mov	w8, #-0x1               // =-1
    354c: b9000e88     	str	w8, [x20, #0xc]
    3550: b9400a88     	ldr	w8, [x20, #0x8]
    3554: 35000048     	cbnz	w8, 0x355c <.text+0x55c>
    3558: a9007e7f     	stp	xzr, xzr, [x19]
    355c: aa1403e0     	mov	x0, x20
    3560: 94000b3c     	bl	0x6250 <_ZdlPv@plt>
    3564: f90006df     	str	xzr, [x22, #0x8]
    3568: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    356c: a94157f6     	ldp	x22, x21, [sp, #0x10]
    3570: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    3574: d50323bf     	autiasp
    3578: d65f03c0     	ret
    357c: d503233f     	paciasp
    3580: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    3584: a9016ffc     	stp	x28, x27, [sp, #0x10]
    3588: a90267fa     	stp	x26, x25, [sp, #0x20]
    358c: a9035ff8     	stp	x24, x23, [sp, #0x30]
    3590: a90457f6     	stp	x22, x21, [sp, #0x40]
    3594: a9054ff4     	stp	x20, x19, [sp, #0x50]
    3598: 910003fd     	mov	x29, sp
    359c: d10a83ff     	sub	sp, sp, #0x2a0
    35a0: a9010fe4     	stp	x4, x3, [sp, #0x10]
    35a4: d53bd05c     	mrs	x28, TPIDR_EL0
    35a8: f9401789     	ldr	x9, [x28, #0x28]
    35ac: d0ffffe8     	adrp	x8, 0x1000
    35b0: 912c3108     	add	x8, x8, #0xb0c
    35b4: d10243b4     	sub	x20, x29, #0x90
    35b8: 9104c3f8     	add	x24, sp, #0x130
    35bc: ad400500     	ldp	q0, q1, [x8]
    35c0: 910203e8     	add	x8, sp, #0x80
    35c4: 6f00e402     	movi	v2.2d, #0000000000000000
    35c8: f81e83a9     	stur	x9, [x29, #-0x18]
    35cc: a93dffbf     	stp	xzr, xzr, [x29, #-0x28]
    35d0: 3c84c282     	stur	q2, [x20, #0x4c]
    35d4: ad018a82     	stp	q2, q2, [x20, #0x30]
    35d8: ad008a82     	stp	q2, q2, [x20, #0x10]
    35dc: 3d800282     	str	q2, [x20]
    35e0: 3c8cc302     	stur	q2, [x24, #0xcc]
    35e4: ad058b02     	stp	q2, q2, [x24, #0xb0]
    35e8: ad048b02     	stp	q2, q2, [x24, #0x90]
    35ec: ad038b02     	stp	q2, q2, [x24, #0x70]
    35f0: 3c85c302     	stur	q2, [x24, #0x5c]
    35f4: ad020b02     	stp	q2, q2, [x24, #0x40]
    35f8: ad010b02     	stp	q2, q2, [x24, #0x20]
    35fc: ad000b02     	stp	q2, q2, [x24]
    3600: ad048902     	stp	q2, q2, [x8, #0x90]
    3604: ad038902     	stp	q2, q2, [x8, #0x70]
    3608: ad028902     	stp	q2, q2, [x8, #0x50]
    360c: ad018902     	stp	q2, q2, [x8, #0x30]
    3610: f9400037     	ldr	x23, [x1]
    3614: aa0603f5     	mov	x21, x6
    3618: aa0503f6     	mov	x22, x5
    361c: aa0203f9     	mov	x25, x2
    3620: aa0103fb     	mov	x27, x1
    3624: aa0003fa     	mov	x26, x0
    3628: ad048be2     	stp	q2, q2, [sp, #0x90]
    362c: ad038be1     	stp	q1, q2, [sp, #0x70]
    3630: 3d801be0     	str	q0, [sp, #0x60]
    3634: b4000066     	cbz	x6, 0x3640 <.text+0x640>
    3638: 52800048     	mov	w8, #0x2                // =2
    363c: b90002a8     	str	w8, [x21]
    3640: 90000021     	adrp	x1, 0x7000
    3644: f9415421     	ldr	x1, [x1, #0x2a8]
    3648: 52800300     	mov	w0, #0x18               // =24
    364c: 94000af9     	bl	0x6230 <_ZnwmRKSt9nothrow_t@plt>
    3650: b4001c60     	cbz	x0, 0x39dc <.text+0x9dc>
    3654: a9007c1f     	stp	xzr, xzr, [x0]
    3658: f900081f     	str	xzr, [x0, #0x10]
    365c: f90006e0     	str	x0, [x23, #0x8]
    3660: f90007fb     	str	x27, [sp, #0x8]
    3664: f940081b     	ldr	x27, [x0, #0x10]
    3668: aa0003f3     	mov	x19, x0
    366c: f90013f6     	str	x22, [sp, #0x20]
    3670: aa1703f6     	mov	x22, x23
    3674: f900081f     	str	xzr, [x0, #0x10]
    3678: b40001bb     	cbz	x27, 0x36ac <.text+0x6ac>
    367c: aa1c03f7     	mov	x23, x28
    3680: f940037c     	ldr	x28, [x27]
    3684: d28e5040     	mov	x0, #0x7282             // =29314
    3688: f2a09de0     	movk	x0, #0x4ef, lsl #16
    368c: f2d31320     	movk	x0, #0x9899, lsl #32
    3690: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3694: aa1c03e1     	mov	x1, x28
    3698: 94000b02     	bl	0x62a0 <__cfi_slowpath@plt>
    369c: f9400788     	ldr	x8, [x28, #0x8]
    36a0: aa1b03e0     	mov	x0, x27
    36a4: aa1703fc     	mov	x28, x23
    36a8: d63f0100     	blr	x8
    36ac: b9000e7f     	str	wzr, [x19, #0xc]
    36b0: f900027a     	str	x26, [x19]
    36b4: b9400324     	ldr	w4, [x25]
    36b8: d0ffffe3     	adrp	x3, 0x1000
    36bc: 91169863     	add	x3, x3, #0x5a6
    36c0: 910203e0     	add	x0, sp, #0x80
    36c4: 52800801     	mov	w1, #0x40               // =64
    36c8: 52800482     	mov	w2, #0x24               // =36
    36cc: 5280049a     	mov	w26, #0x24              // =36
    36d0: 910203fb     	add	x27, sp, #0x80
    36d4: 94000249     	bl	0x3ff8 <.text+0xff8>
    36d8: 93407c08     	sxtw	x8, w0
    36dc: eb08035a     	subs	x26, x26, x8
    36e0: 54004863     	b.lo	0x3fec <.text+0xfec>
    36e4: 79400b24     	ldrh	w4, [x25, #0x4]
    36e8: 8b08037b     	add	x27, x27, x8
    36ec: d0ffffe3     	adrp	x3, 0x1000
    36f0: 9118ac63     	add	x3, x3, #0x62b
    36f4: 92800001     	mov	x1, #-0x1               // =-1
    36f8: aa1b03e0     	mov	x0, x27
    36fc: aa1a03e2     	mov	x2, x26
    3700: 9400023e     	bl	0x3ff8 <.text+0xff8>
    3704: 93407c08     	sxtw	x8, w0
    3708: eb08035a     	subs	x26, x26, x8
    370c: 54004703     	b.lo	0x3fec <.text+0xfec>
    3710: 79400f24     	ldrh	w4, [x25, #0x6]
    3714: 8b08037b     	add	x27, x27, x8
    3718: d0ffffe3     	adrp	x3, 0x1000
    371c: 9118ac63     	add	x3, x3, #0x62b
    3720: 92800001     	mov	x1, #-0x1               // =-1
    3724: aa1b03e0     	mov	x0, x27
    3728: aa1a03e2     	mov	x2, x26
    372c: 94000233     	bl	0x3ff8 <.text+0xff8>
    3730: 93407c08     	sxtw	x8, w0
    3734: eb08035a     	subs	x26, x26, x8
    3738: 540045a3     	b.lo	0x3fec <.text+0xfec>
    373c: 39402324     	ldrb	w4, [x25, #0x8]
    3740: 8b08037b     	add	x27, x27, x8
    3744: d0ffffe3     	adrp	x3, 0x1000
    3748: 911ad863     	add	x3, x3, #0x6b6
    374c: 92800001     	mov	x1, #-0x1               // =-1
    3750: aa1b03e0     	mov	x0, x27
    3754: aa1a03e2     	mov	x2, x26
    3758: 94000228     	bl	0x3ff8 <.text+0xff8>
    375c: 93407c08     	sxtw	x8, w0
    3760: eb08035a     	subs	x26, x26, x8
    3764: 54004443     	b.lo	0x3fec <.text+0xfec>
    3768: 39402724     	ldrb	w4, [x25, #0x9]
    376c: 8b08037b     	add	x27, x27, x8
    3770: d0ffffe3     	adrp	x3, 0x1000
    3774: 911ad863     	add	x3, x3, #0x6b6
    3778: 92800001     	mov	x1, #-0x1               // =-1
    377c: aa1b03e0     	mov	x0, x27
    3780: aa1a03e2     	mov	x2, x26
    3784: 9400021d     	bl	0x3ff8 <.text+0xff8>
    3788: 93407c08     	sxtw	x8, w0
    378c: eb08035a     	subs	x26, x26, x8
    3790: 540042e3     	b.lo	0x3fec <.text+0xfec>
    3794: 39402b24     	ldrb	w4, [x25, #0xa]
    3798: 8b08037b     	add	x27, x27, x8
    379c: d0ffffe3     	adrp	x3, 0x1000
    37a0: 911ad863     	add	x3, x3, #0x6b6
    37a4: 92800001     	mov	x1, #-0x1               // =-1
    37a8: aa1b03e0     	mov	x0, x27
    37ac: aa1a03e2     	mov	x2, x26
    37b0: 94000212     	bl	0x3ff8 <.text+0xff8>
    37b4: 93407c08     	sxtw	x8, w0
    37b8: eb08035a     	subs	x26, x26, x8
    37bc: 54004183     	b.lo	0x3fec <.text+0xfec>
    37c0: 39402f24     	ldrb	w4, [x25, #0xb]
    37c4: 8b08037b     	add	x27, x27, x8
    37c8: d0ffffe3     	adrp	x3, 0x1000
    37cc: 911ad863     	add	x3, x3, #0x6b6
    37d0: 92800001     	mov	x1, #-0x1               // =-1
    37d4: aa1b03e0     	mov	x0, x27
    37d8: aa1a03e2     	mov	x2, x26
    37dc: 94000207     	bl	0x3ff8 <.text+0xff8>
    37e0: 93407c08     	sxtw	x8, w0
    37e4: eb08035a     	subs	x26, x26, x8
    37e8: 54004023     	b.lo	0x3fec <.text+0xfec>
    37ec: 39403324     	ldrb	w4, [x25, #0xc]
    37f0: 8b08037b     	add	x27, x27, x8
    37f4: d0ffffe3     	adrp	x3, 0x1000
    37f8: 911ad863     	add	x3, x3, #0x6b6
    37fc: 92800001     	mov	x1, #-0x1               // =-1
    3800: aa1b03e0     	mov	x0, x27
    3804: aa1a03e2     	mov	x2, x26
    3808: 940001fc     	bl	0x3ff8 <.text+0xff8>
    380c: 93407c08     	sxtw	x8, w0
    3810: eb08035a     	subs	x26, x26, x8
    3814: 54003ec3     	b.lo	0x3fec <.text+0xfec>
    3818: 39403724     	ldrb	w4, [x25, #0xd]
    381c: 8b08037b     	add	x27, x27, x8
    3820: d0ffffe3     	adrp	x3, 0x1000
    3824: 911ad863     	add	x3, x3, #0x6b6
    3828: 92800001     	mov	x1, #-0x1               // =-1
    382c: aa1b03e0     	mov	x0, x27
    3830: aa1a03e2     	mov	x2, x26
    3834: 940001f1     	bl	0x3ff8 <.text+0xff8>
    3838: 93407c08     	sxtw	x8, w0
    383c: eb08035a     	subs	x26, x26, x8
    3840: 54003d63     	b.lo	0x3fec <.text+0xfec>
    3844: 39403b24     	ldrb	w4, [x25, #0xe]
    3848: 8b08037b     	add	x27, x27, x8
    384c: d0ffffe3     	adrp	x3, 0x1000
    3850: 911ad863     	add	x3, x3, #0x6b6
    3854: 92800001     	mov	x1, #-0x1               // =-1
    3858: aa1b03e0     	mov	x0, x27
    385c: aa1a03e2     	mov	x2, x26
    3860: 940001e6     	bl	0x3ff8 <.text+0xff8>
    3864: 93407c08     	sxtw	x8, w0
    3868: eb080342     	subs	x2, x26, x8
    386c: 54003c03     	b.lo	0x3fec <.text+0xfec>
    3870: 39403f24     	ldrb	w4, [x25, #0xf]
    3874: d0ffffe3     	adrp	x3, 0x1000
    3878: 8b080360     	add	x0, x27, x8
    387c: 911ad863     	add	x3, x3, #0x6b6
    3880: 92800001     	mov	x1, #-0x1               // =-1
    3884: 940001dd     	bl	0x3ff8 <.text+0xff8>
    3888: f9400a7a     	ldr	x26, [x19, #0x10]
    388c: 52b00008     	mov	w8, #-0x80000000        // =-2147483648
    3890: b9005fe8     	str	w8, [sp, #0x5c]
    3894: f9000a7f     	str	xzr, [x19, #0x10]
    3898: b400017a     	cbz	x26, 0x38c4 <.text+0x8c4>
    389c: f940035b     	ldr	x27, [x26]
    38a0: d28e5040     	mov	x0, #0x7282             // =29314
    38a4: f2a09de0     	movk	x0, #0x4ef, lsl #16
    38a8: f2d31320     	movk	x0, #0x9899, lsl #32
    38ac: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    38b0: aa1b03e1     	mov	x1, x27
    38b4: 94000a7b     	bl	0x62a0 <__cfi_slowpath@plt>
    38b8: f9400768     	ldr	x8, [x27, #0x8]
    38bc: aa1a03e0     	mov	x0, x26
    38c0: d63f0100     	blr	x8
    38c4: 52801100     	mov	w0, #0x88               // =136
    38c8: 94000a7a     	bl	0x62b0 <_Znwm@plt>
    38cc: d0ffffe1     	adrp	x1, 0x1000
    38d0: aa0003fb     	mov	x27, x0
    38d4: 910eb821     	add	x1, x1, #0x3ae
    38d8: 910103e0     	add	x0, sp, #0x40
    38dc: 940001f3     	bl	0x40a8 <.text+0x10a8>
    38e0: 9100a3e0     	add	x0, sp, #0x28
    38e4: 910203e1     	add	x1, sp, #0x80
    38e8: 940001f0     	bl	0x40a8 <.text+0x10a8>
    38ec: 910103e1     	add	x1, sp, #0x40
    38f0: 9100a3e2     	add	x2, sp, #0x28
    38f4: 52880003     	mov	w3, #0x4000             // =16384
    38f8: aa1b03e0     	mov	x0, x27
    38fc: 94000a71     	bl	0x62c0 <_ZN4QTEE21QTEEGPConnectorClientC1ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j@plt>
    3900: f9400a7a     	ldr	x26, [x19, #0x10]
    3904: f9000a7b     	str	x27, [x19, #0x10]
    3908: b400017a     	cbz	x26, 0x3934 <.text+0x934>
    390c: f940035b     	ldr	x27, [x26]
    3910: d28e5040     	mov	x0, #0x7282             // =29314
    3914: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3918: f2d31320     	movk	x0, #0x9899, lsl #32
    391c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3920: aa1b03e1     	mov	x1, x27
    3924: 94000a5f     	bl	0x62a0 <__cfi_slowpath@plt>
    3928: f9400768     	ldr	x8, [x27, #0x8]
    392c: aa1a03e0     	mov	x0, x26
    3930: d63f0100     	blr	x8
    3934: 3940a3e8     	ldrb	w8, [sp, #0x28]
    3938: 36000068     	tbz	w8, #0x0, 0x3944 <.text+0x944>
    393c: f9401fe0     	ldr	x0, [sp, #0x38]
    3940: 94000a44     	bl	0x6250 <_ZdlPv@plt>
    3944: 394103e8     	ldrb	w8, [sp, #0x40]
    3948: aa1603fb     	mov	x27, x22
    394c: 36000068     	tbz	w8, #0x0, 0x3958 <.text+0x958>
    3950: f9402be0     	ldr	x0, [sp, #0x50]
    3954: 94000a3f     	bl	0x6250 <_ZdlPv@plt>
    3958: f9400a7a     	ldr	x26, [x19, #0x10]
    395c: b40005da     	cbz	x26, 0x3a14 <.text+0xa14>
    3960: f9400341     	ldr	x1, [x26]
    3964: d28e5040     	mov	x0, #0x7282             // =29314
    3968: f2a09de0     	movk	x0, #0x4ef, lsl #16
    396c: f2d31320     	movk	x0, #0x9899, lsl #32
    3970: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3974: 94000a4b     	bl	0x62a0 <__cfi_slowpath@plt>
    3978: 910173e1     	add	x1, sp, #0x5c
    397c: aa1a03e0     	mov	x0, x26
    3980: 94000a54     	bl	0x62d0 <_ZN4QTEE21QTEEGPConnectorClient4loadERi@plt>
    3984: 360004c0     	tbz	w0, #0x0, 0x3a1c <.text+0xa1c>
    3988: f9400fe7     	ldr	x7, [sp, #0x18]
    398c: 71001cff     	cmp	w7, #0x7
    3990: 54000082     	b.hs	0x39a0 <.text+0x9a0>
    3994: 52800ee8     	mov	w8, #0x77               // =119
    3998: 1ac72508     	lsr	w8, w8, w7
    399c: 370007c8     	tbnz	w8, #0x0, 0x3a94 <.text+0xa94>
    39a0: d0ffffe8     	adrp	x8, 0x1000
    39a4: 911ffd08     	add	x8, x8, #0x7ff
    39a8: d0ffffe1     	adrp	x1, 0x1000
    39ac: d0ffffe2     	adrp	x2, 0x1000
    39b0: d0ffffe5     	adrp	x5, 0x1000
    39b4: 911db821     	add	x1, x1, #0x76e
    39b8: 91278842     	add	x2, x2, #0x9e2
    39bc: 9114fca5     	add	x5, x5, #0x53f
    39c0: 91010503     	add	x3, x8, #0x41
    39c4: 528000c0     	mov	w0, #0x6                // =6
    39c8: 52806ce4     	mov	w4, #0x367              // =871
    39cc: 2a0703e6     	mov	w6, w7
    39d0: 94000a1c     	bl	0x6240 <__android_log_print@plt>
    39d4: 52bffff7     	mov	w23, #-0x10000          // =-65536
    39d8: 14000055     	b	0x3b2c <.text+0xb2c>
    39dc: d0ffffe8     	adrp	x8, 0x1000
    39e0: 911ffd08     	add	x8, x8, #0x7ff
    39e4: d0ffffe1     	adrp	x1, 0x1000
    39e8: d0ffffe2     	adrp	x2, 0x1000
    39ec: d0ffffe5     	adrp	x5, 0x1000
    39f0: 911db821     	add	x1, x1, #0x76e
    39f4: 9121b842     	add	x2, x2, #0x86e
    39f8: 9114fca5     	add	x5, x5, #0x53f
    39fc: 91010503     	add	x3, x8, #0x41
    3a00: 52800060     	mov	w0, #0x3                // =3
    3a04: 52806504     	mov	w4, #0x328              // =808
    3a08: 94000a0e     	bl	0x6240 <__android_log_print@plt>
    3a0c: 129ffe77     	mov	w23, #-0xfff4           // =-65524
    3a10: 14000071     	b	0x3bd4 <.text+0xbd4>
    3a14: 52bffff7     	mov	w23, #-0x10000          // =-65536
    3a18: 14000045     	b	0x3b2c <.text+0xb2c>
    3a1c: d0fffff4     	adrp	x20, 0x1000
    3a20: 911ffe94     	add	x20, x20, #0x7ff
    3a24: d0ffffe1     	adrp	x1, 0x1000
    3a28: d0ffffe2     	adrp	x2, 0x1000
    3a2c: d0ffffe5     	adrp	x5, 0x1000
    3a30: 911db821     	add	x1, x1, #0x76e
    3a34: 9107c842     	add	x2, x2, #0x1f2
    3a38: 9114fca5     	add	x5, x5, #0x53f
    3a3c: 910203e6     	add	x6, sp, #0x80
    3a40: 91010683     	add	x3, x20, #0x41
    3a44: 528000c0     	mov	w0, #0x6                // =6
    3a48: 52806a64     	mov	w4, #0x353              // =851
    3a4c: 940009fd     	bl	0x6240 <__android_log_print@plt>
    3a50: b9405fe8     	ldr	w8, [sp, #0x5c]
    3a54: 3100411f     	cmn	w8, #0x10
    3a58: 54000061     	b.ne	0x3a64 <.text+0xa64>
    3a5c: 129ffe57     	mov	w23, #-0xfff3           // =-65523
    3a60: 14000026     	b	0x3af8 <.text+0xaf8>
    3a64: f9400a75     	ldr	x21, [x19, #0x10]
    3a68: d28e5040     	mov	x0, #0x7282             // =29314
    3a6c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3a70: f2d31320     	movk	x0, #0x9899, lsl #32
    3a74: f94002a1     	ldr	x1, [x21]
    3a78: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3a7c: 94000a09     	bl	0x62a0 <__cfi_slowpath@plt>
    3a80: aa1503e0     	mov	x0, x21
    3a84: 94000a17     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    3a88: 36000220     	tbz	w0, #0x0, 0x3acc <.text+0xacc>
    3a8c: 52bffff7     	mov	w23, #-0x10000          // =-65536
    3a90: 1400001a     	b	0x3af8 <.text+0xaf8>
    3a94: d0ffffe8     	adrp	x8, 0x1000
    3a98: f9400be6     	ldr	x6, [sp, #0x10]
    3a9c: 912cb108     	add	x8, x8, #0xb2c
    3aa0: b867d908     	ldr	w8, [x8, w7, sxtw #2]
    3aa4: f10000df     	cmp	x6, #0x0
    3aa8: 1a9f17e9     	cset	w9, eq
    3aac: 6b09011f     	cmp	w8, w9
    3ab0: 54000ae1     	b.ne	0x3c0c <.text+0xc0c>
    3ab4: 3dc00320     	ldr	q0, [x25]
    3ab8: 3d800280     	str	q0, [x20]
    3abc: b81803a7     	stur	w7, [x29, #-0x80]
    3ac0: b4000be6     	cbz	x6, 0x3c3c <.text+0xc3c>
    3ac4: b94000c8     	ldr	w8, [x6]
    3ac8: 1400005e     	b	0x3c40 <.text+0xc40>
    3acc: d0ffffe1     	adrp	x1, 0x1000
    3ad0: d0ffffe2     	adrp	x2, 0x1000
    3ad4: d0ffffe5     	adrp	x5, 0x1000
    3ad8: 91010683     	add	x3, x20, #0x41
    3adc: 911db821     	add	x1, x1, #0x76e
    3ae0: 91190842     	add	x2, x2, #0x642
    3ae4: 9114fca5     	add	x5, x5, #0x53f
    3ae8: 528000c0     	mov	w0, #0x6                // =6
    3aec: 52806ae4     	mov	w4, #0x357              // =855
    3af0: 940009d4     	bl	0x6240 <__android_log_print@plt>
    3af4: 129ffe37     	mov	w23, #-0xfff2           // =-65522
    3af8: f9400a75     	ldr	x21, [x19, #0x10]
    3afc: f9000a7f     	str	xzr, [x19, #0x10]
    3b00: b4000175     	cbz	x21, 0x3b2c <.text+0xb2c>
    3b04: f94002b6     	ldr	x22, [x21]
    3b08: d28e5040     	mov	x0, #0x7282             // =29314
    3b0c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3b10: f2d31320     	movk	x0, #0x9899, lsl #32
    3b14: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3b18: aa1603e1     	mov	x1, x22
    3b1c: 940009e1     	bl	0x62a0 <__cfi_slowpath@plt>
    3b20: f94006c8     	ldr	x8, [x22, #0x8]
    3b24: aa1503e0     	mov	x0, x21
    3b28: d63f0100     	blr	x8
    3b2c: f94013e0     	ldr	x0, [sp, #0x20]
    3b30: 910303e1     	add	x1, sp, #0xc0
    3b34: 94000447     	bl	0x4c50 <.text+0x1c50>
    3b38: f9400a74     	ldr	x20, [x19, #0x10]
    3b3c: b4000474     	cbz	x20, 0x3bc8 <.text+0xbc8>
    3b40: f9400281     	ldr	x1, [x20]
    3b44: d28e5040     	mov	x0, #0x7282             // =29314
    3b48: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3b4c: f2d31320     	movk	x0, #0x9899, lsl #32
    3b50: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3b54: 940009d3     	bl	0x62a0 <__cfi_slowpath@plt>
    3b58: aa1403e0     	mov	x0, x20
    3b5c: 940009e5     	bl	0x62f0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>
    3b60: f9400a74     	ldr	x20, [x19, #0x10]
    3b64: f9000a7f     	str	xzr, [x19, #0x10]
    3b68: b4000314     	cbz	x20, 0x3bc8 <.text+0xbc8>
    3b6c: f9400295     	ldr	x21, [x20]
    3b70: d28e5040     	mov	x0, #0x7282             // =29314
    3b74: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3b78: f2d31320     	movk	x0, #0x9899, lsl #32
    3b7c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3b80: aa1503e1     	mov	x1, x21
    3b84: 940009c7     	bl	0x62a0 <__cfi_slowpath@plt>
    3b88: f94006a8     	ldr	x8, [x21, #0x8]
    3b8c: aa1403e0     	mov	x0, x20
    3b90: d63f0100     	blr	x8
    3b94: f9400a74     	ldr	x20, [x19, #0x10]
    3b98: f9000a7f     	str	xzr, [x19, #0x10]
    3b9c: b4000174     	cbz	x20, 0x3bc8 <.text+0xbc8>
    3ba0: f9400295     	ldr	x21, [x20]
    3ba4: d28e5040     	mov	x0, #0x7282             // =29314
    3ba8: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3bac: f2d31320     	movk	x0, #0x9899, lsl #32
    3bb0: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3bb4: aa1503e1     	mov	x1, x21
    3bb8: 940009ba     	bl	0x62a0 <__cfi_slowpath@plt>
    3bbc: f94006a8     	ldr	x8, [x21, #0x8]
    3bc0: aa1403e0     	mov	x0, x20
    3bc4: d63f0100     	blr	x8
    3bc8: aa1303e0     	mov	x0, x19
    3bcc: 940009a1     	bl	0x6250 <_ZdlPv@plt>
    3bd0: f900077f     	str	xzr, [x27, #0x8]
    3bd4: f9401788     	ldr	x8, [x28, #0x28]
    3bd8: f85e83a9     	ldur	x9, [x29, #-0x18]
    3bdc: eb09011f     	cmp	x8, x9
    3be0: 540020a1     	b.ne	0x3ff4 <.text+0xff4>
    3be4: 2a1703e0     	mov	w0, w23
    3be8: 910a83ff     	add	sp, sp, #0x2a0
    3bec: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    3bf0: a94457f6     	ldp	x22, x21, [sp, #0x40]
    3bf4: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    3bf8: a94267fa     	ldp	x26, x25, [sp, #0x20]
    3bfc: a9416ffc     	ldp	x28, x27, [sp, #0x10]
    3c00: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    3c04: d50323bf     	autiasp
    3c08: d65f03c0     	ret
    3c0c: d0ffffe8     	adrp	x8, 0x1000
    3c10: 911ffd08     	add	x8, x8, #0x7ff
    3c14: d0ffffe1     	adrp	x1, 0x1000
    3c18: d0ffffe2     	adrp	x2, 0x1000
    3c1c: d0ffffe5     	adrp	x5, 0x1000
    3c20: 911db821     	add	x1, x1, #0x76e
    3c24: 91085442     	add	x2, x2, #0x215
    3c28: 9114fca5     	add	x5, x5, #0x53f
    3c2c: 91010503     	add	x3, x8, #0x41
    3c30: 528000c0     	mov	w0, #0x6                // =6
    3c34: 52806e24     	mov	w4, #0x371              // =881
    3c38: 14000057     	b	0x3d94 <.text+0xd94>
    3c3c: 2a1f03e8     	mov	w8, wzr
    3c40: 710010ff     	cmp	w7, #0x4
    3c44: b81843a8     	stur	w8, [x29, #-0x7c]
    3c48: 540001c1     	b.ne	0x3c80 <.text+0xc80>
    3c4c: 940009ad     	bl	0x6300 <getuid@plt>
    3c50: 528b58a9     	mov	w9, #0x5ac5             // =23237
    3c54: 53057c08     	lsr	w8, w0, #5
    3c58: 72a14f89     	movk	w9, #0xa7c, lsl #16
    3c5c: 9ba97d08     	umull	x8, w8, w9
    3c60: 5290d409     	mov	w9, #0x86a0             // =34464
    3c64: d367fd08     	lsr	x8, x8, #39
    3c68: 72a00029     	movk	w9, #0x1, lsl #16
    3c6c: 1b098107     	msub	w7, w8, w9, w0
    3c70: 53047ce8     	lsr	w8, w7, #4
    3c74: 7109c11f     	cmp	w8, #0x270
    3c78: 54000728     	b.hi	0x3d5c <.text+0xd5c>
    3c7c: b81843a7     	stur	w7, [x29, #-0x7c]
    3c80: f94013f6     	ldr	x22, [sp, #0x20]
    3c84: f9400260     	ldr	x0, [x19]
    3c88: 910303e2     	add	x2, sp, #0xc0
    3c8c: aa1603e1     	mov	x1, x22
    3c90: 94000133     	bl	0x415c <.text+0x115c>
    3c94: 34000200     	cbz	w0, 0x3cd4 <.text+0xcd4>
    3c98: d0ffffe8     	adrp	x8, 0x1000
    3c9c: 911ffd08     	add	x8, x8, #0x7ff
    3ca0: d0ffffe1     	adrp	x1, 0x1000
    3ca4: d0ffffe2     	adrp	x2, 0x1000
    3ca8: d0ffffe5     	adrp	x5, 0x1000
    3cac: 2a0003f7     	mov	w23, w0
    3cb0: 911db821     	add	x1, x1, #0x76e
    3cb4: 912a0042     	add	x2, x2, #0xa80
    3cb8: 9114fca5     	add	x5, x5, #0x53f
    3cbc: 91010503     	add	x3, x8, #0x41
    3cc0: 528000c0     	mov	w0, #0x6                // =6
    3cc4: 52807144     	mov	w4, #0x38a              // =906
    3cc8: 2a1703e6     	mov	w6, w23
    3ccc: 9400095d     	bl	0x6240 <__android_log_print@plt>
    3cd0: 17ffff97     	b	0x3b2c <.text+0xb2c>
    3cd4: b4000896     	cbz	x22, 0x3de4 <.text+0xde4>
    3cd8: d0ffffe8     	adrp	x8, 0x1000
    3cdc: 911ffd08     	add	x8, x8, #0x7ff
    3ce0: d0ffffe1     	adrp	x1, 0x1000
    3ce4: d0ffffe2     	adrp	x2, 0x1000
    3ce8: d0ffffe5     	adrp	x5, 0x1000
    3cec: 91010519     	add	x25, x8, #0x41
    3cf0: 911db821     	add	x1, x1, #0x76e
    3cf4: 9112d442     	add	x2, x2, #0x4b5
    3cf8: 9114fca5     	add	x5, x5, #0x53f
    3cfc: 52800060     	mov	w0, #0x3                // =3
    3d00: 528071e4     	mov	w4, #0x38f              // =911
    3d04: aa1903e3     	mov	x3, x25
    3d08: 9400094e     	bl	0x6240 <__android_log_print@plt>
    3d0c: f94007fa     	ldr	x26, [sp, #0x8]
    3d10: d10243a8     	sub	x8, x29, #0x90
    3d14: 91007102     	add	x2, x8, #0x1c
    3d18: d100a3a1     	sub	x1, x29, #0x28
    3d1c: 910183e3     	add	x3, sp, #0x60
    3d20: aa1603e0     	mov	x0, x22
    3d24: f90036da     	str	x26, [x22, #0x68]
    3d28: 940001a9     	bl	0x43cc <.text+0x13cc>
    3d2c: 340003a0     	cbz	w0, 0x3da0 <.text+0xda0>
    3d30: d0ffffe1     	adrp	x1, 0x1000
    3d34: d0ffffe2     	adrp	x2, 0x1000
    3d38: d0ffffe5     	adrp	x5, 0x1000
    3d3c: 2a0003f7     	mov	w23, w0
    3d40: 911db821     	add	x1, x1, #0x76e
    3d44: 91119842     	add	x2, x2, #0x466
    3d48: 9114fca5     	add	x5, x5, #0x53f
    3d4c: 528000c0     	mov	w0, #0x6                // =6
    3d50: 52807264     	mov	w4, #0x393              // =915
    3d54: aa1903e3     	mov	x3, x25
    3d58: 17ffffdc     	b	0x3cc8 <.text+0xcc8>
    3d5c: d0ffffe9     	adrp	x9, 0x1000
    3d60: d0ffffe5     	adrp	x5, 0x1000
    3d64: 5284e208     	mov	w8, #0x2710             // =10000
    3d68: 911ffd29     	add	x9, x9, #0x7ff
    3d6c: d0ffffe1     	adrp	x1, 0x1000
    3d70: d0ffffe2     	adrp	x2, 0x1000
    3d74: 9114fca5     	add	x5, x5, #0x53f
    3d78: 911db821     	add	x1, x1, #0x76e
    3d7c: 91226c42     	add	x2, x2, #0x89b
    3d80: 91010523     	add	x3, x9, #0x41
    3d84: 528000c0     	mov	w0, #0x6                // =6
    3d88: 52807044     	mov	w4, #0x382              // =898
    3d8c: b90003e8     	str	w8, [sp]
    3d90: aa0503e6     	mov	x6, x5
    3d94: 9400092b     	bl	0x6240 <__android_log_print@plt>
    3d98: 52bffff7     	mov	w23, #-0x10000          // =-65536
    3d9c: 17ffff64     	b	0x3b2c <.text+0xb2c>
    3da0: d10243a8     	sub	x8, x29, #0x90
    3da4: 91006101     	add	x1, x8, #0x18
    3da8: aa1603e0     	mov	x0, x22
    3dac: 9400024a     	bl	0x46d4 <.text+0x16d4>
    3db0: b94006c6     	ldr	w6, [x22, #0x4]
    3db4: b85883a7     	ldur	w7, [x29, #-0x78]
    3db8: d0ffffe1     	adrp	x1, 0x1000
    3dbc: d0ffffe2     	adrp	x2, 0x1000
    3dc0: d0ffffe5     	adrp	x5, 0x1000
    3dc4: 911db821     	add	x1, x1, #0x76e
    3dc8: 9100c042     	add	x2, x2, #0x30
    3dcc: 9114fca5     	add	x5, x5, #0x53f
    3dd0: 52800060     	mov	w0, #0x3                // =3
    3dd4: 52807304     	mov	w4, #0x398              // =920
    3dd8: aa1903e3     	mov	x3, x25
    3ddc: 94000919     	bl	0x6240 <__android_log_print@plt>
    3de0: f90036da     	str	x26, [x22, #0x68]
    3de4: ad410680     	ldp	q0, q1, [x20, #0x20]
    3de8: 3dc01282     	ldr	q2, [x20, #0x40]
    3dec: 3cc4c283     	ldur	q3, [x20, #0x4c]
    3df0: 3cdd83a4     	ldur	q4, [x29, #-0x28]
    3df4: f9400a76     	ldr	x22, [x19, #0x10]
    3df8: ad058b01     	stp	q1, q2, [x24, #0xb0]
    3dfc: ad400a81     	ldp	q1, q2, [x20]
    3e00: 3c8cc303     	stur	q3, [x24, #0xcc]
    3e04: d28e5040     	mov	x0, #0x7282             // =29314
    3e08: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3e0c: ad038704     	stp	q4, q1, [x24, #0x70]
    3e10: ad048302     	stp	q2, q0, [x24, #0x90]
    3e14: f94002c1     	ldr	x1, [x22]
    3e18: f2d31320     	movk	x0, #0x9899, lsl #32
    3e1c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3e20: 94000920     	bl	0x62a0 <__cfi_slowpath@plt>
    3e24: aa1603e0     	mov	x0, x22
    3e28: 9400092e     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    3e2c: 36000780     	tbz	w0, #0x0, 0x3f1c <.text+0xf1c>
    3e30: f9400a76     	ldr	x22, [x19, #0x10]
    3e34: d28e5040     	mov	x0, #0x7282             // =29314
    3e38: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3e3c: f2d31320     	movk	x0, #0x9899, lsl #32
    3e40: f94002c1     	ldr	x1, [x22]
    3e44: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3e48: 94000916     	bl	0x62a0 <__cfi_slowpath@plt>
    3e4c: d10403a1     	sub	x1, x29, #0x100
    3e50: 9104c3e3     	add	x3, sp, #0x130
    3e54: 910183e5     	add	x5, sp, #0x60
    3e58: 52800d82     	mov	w2, #0x6c               // =108
    3e5c: 52800d84     	mov	w4, #0x6c               // =108
    3e60: aa1603e0     	mov	x0, x22
    3e64: 9400092b     	bl	0x6310 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info@plt>
    3e68: 34000760     	cbz	w0, 0x3f54 <.text+0xf54>
    3e6c: d0ffffe8     	adrp	x8, 0x1000
    3e70: 911ffd08     	add	x8, x8, #0x7ff
    3e74: 2a0003f7     	mov	w23, w0
    3e78: d0ffffe1     	adrp	x1, 0x1000
    3e7c: d0ffffe2     	adrp	x2, 0x1000
    3e80: d0ffffe5     	adrp	x5, 0x1000
    3e84: 91010515     	add	x21, x8, #0x41
    3e88: 911db821     	add	x1, x1, #0x76e
    3e8c: 91292042     	add	x2, x2, #0xa48
    3e90: 9114fca5     	add	x5, x5, #0x53f
    3e94: 528000c0     	mov	w0, #0x6                // =6
    3e98: 528075e4     	mov	w4, #0x3af              // =943
    3e9c: aa1503e3     	mov	x3, x21
    3ea0: 2a1703e6     	mov	w6, w23
    3ea4: 940008e7     	bl	0x6240 <__android_log_print@plt>
    3ea8: f9400a76     	ldr	x22, [x19, #0x10]
    3eac: d28e5040     	mov	x0, #0x7282             // =29314
    3eb0: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3eb4: f2d31320     	movk	x0, #0x9899, lsl #32
    3eb8: f94002c1     	ldr	x1, [x22]
    3ebc: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3ec0: 940008f8     	bl	0x62a0 <__cfi_slowpath@plt>
    3ec4: aa1603e0     	mov	x0, x22
    3ec8: 9400090a     	bl	0x62f0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>
    3ecc: f9400a76     	ldr	x22, [x19, #0x10]
    3ed0: d28e5040     	mov	x0, #0x7282             // =29314
    3ed4: f2a09de0     	movk	x0, #0x4ef, lsl #16
    3ed8: f2d31320     	movk	x0, #0x9899, lsl #32
    3edc: f94002c1     	ldr	x1, [x22]
    3ee0: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    3ee4: 940008ef     	bl	0x62a0 <__cfi_slowpath@plt>
    3ee8: aa1603e0     	mov	x0, x22
    3eec: 940008fd     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    3ef0: 3707e1e0     	tbnz	w0, #0x0, 0x3b2c <.text+0xb2c>
    3ef4: d0ffffe1     	adrp	x1, 0x1000
    3ef8: d0ffffe2     	adrp	x2, 0x1000
    3efc: d0ffffe5     	adrp	x5, 0x1000
    3f00: 911db821     	add	x1, x1, #0x76e
    3f04: 91190842     	add	x2, x2, #0x642
    3f08: 9114fca5     	add	x5, x5, #0x53f
    3f0c: 528000c0     	mov	w0, #0x6                // =6
    3f10: 52807644     	mov	w4, #0x3b2              // =946
    3f14: aa1503e3     	mov	x3, x21
    3f18: 1400000c     	b	0x3f48 <.text+0xf48>
    3f1c: d0ffffe8     	adrp	x8, 0x1000
    3f20: 911ffd08     	add	x8, x8, #0x7ff
    3f24: d0ffffe1     	adrp	x1, 0x1000
    3f28: d0ffffe2     	adrp	x2, 0x1000
    3f2c: d0ffffe5     	adrp	x5, 0x1000
    3f30: 911db821     	add	x1, x1, #0x76e
    3f34: 91190842     	add	x2, x2, #0x642
    3f38: 9114fca5     	add	x5, x5, #0x53f
    3f3c: 91010503     	add	x3, x8, #0x41
    3f40: 528000c0     	mov	w0, #0x6                // =6
    3f44: 528074c4     	mov	w4, #0x3a6              // =934
    3f48: 940008be     	bl	0x6240 <__android_log_print@plt>
    3f4c: 129ffe37     	mov	w23, #-0xfff2           // =-65522
    3f50: 17fffef7     	b	0x3b2c <.text+0xb2c>
    3f54: ad410700     	ldp	q0, q1, [x24, #0x20]
    3f58: 3dc01302     	ldr	q2, [x24, #0x40]
    3f5c: 3cc4c303     	ldur	q3, [x24, #0x4c]
    3f60: b94193e9     	ldr	w9, [sp, #0x190]
    3f64: ad010680     	stp	q0, q1, [x20, #0x20]
    3f68: ad400700     	ldp	q0, q1, [x24]
    3f6c: b94197f7     	ldr	w23, [sp, #0x194]
    3f70: b9419be8     	ldr	w8, [sp, #0x198]
    3f74: 3d801282     	str	q2, [x20, #0x40]
    3f78: 3c84c283     	stur	q3, [x20, #0x4c]
    3f7c: ad000680     	stp	q0, q1, [x20]
    3f80: b9000a69     	str	w9, [x19, #0x8]
    3f84: b4000055     	cbz	x21, 0x3f8c <.text+0xf8c>
    3f88: b90002a8     	str	w8, [x21]
    3f8c: f94013f4     	ldr	x20, [sp, #0x20]
    3f90: b4000134     	cbz	x20, 0x3fb4 <.text+0xfb4>
    3f94: d10243a8     	sub	x8, x29, #0x90
    3f98: 91007101     	add	x1, x8, #0x1c
    3f9c: aa1403e0     	mov	x0, x20
    3fa0: 94000254     	bl	0x48f0 <.text+0x18f0>
    3fa4: 910303e1     	add	x1, sp, #0xc0
    3fa8: aa1403e0     	mov	x0, x20
    3fac: 94000329     	bl	0x4c50 <.text+0x1c50>
    3fb0: 1400000d     	b	0x3fe4 <.text+0xfe4>
    3fb4: d0ffffe8     	adrp	x8, 0x1000
    3fb8: 911ffd08     	add	x8, x8, #0x7ff
    3fbc: d0ffffe1     	adrp	x1, 0x1000
    3fc0: d0ffffe2     	adrp	x2, 0x1000
    3fc4: d0ffffe5     	adrp	x5, 0x1000
    3fc8: 911db821     	add	x1, x1, #0x76e
    3fcc: 910dac42     	add	x2, x2, #0x36b
    3fd0: 912624a5     	add	x5, x5, #0x989
    3fd4: 91010503     	add	x3, x8, #0x41
    3fd8: 52800060     	mov	w0, #0x3                // =3
    3fdc: 52803964     	mov	w4, #0x1cb              // =459
    3fe0: 94000898     	bl	0x6240 <__android_log_print@plt>
    3fe4: 35ffdab7     	cbnz	w23, 0x3b38 <.text+0xb38>
    3fe8: 17fffefb     	b	0x3bd4 <.text+0xbd4>
    3fec: 528002a0     	mov	w0, #0x15               // =21
    3ff0: 9400088c     	bl	0x6220 <abort@plt>
    3ff4: 940008cb     	bl	0x6320 <__stack_chk_fail@plt>
    3ff8: d503233f     	paciasp
    3ffc: d10443ff     	sub	sp, sp, #0x110
    4000: a90f7bfd     	stp	x29, x30, [sp, #0xf0]
    4004: a9104ffc     	stp	x28, x19, [sp, #0x100]
    4008: 9103c3fd     	add	x29, sp, #0xf0
    400c: a93917a4     	stp	x4, x5, [x29, #-0x70]
    4010: a93a1fa6     	stp	x6, x7, [x29, #-0x60]
    4014: ad0007e0     	stp	q0, q1, [sp]
    4018: ad010fe2     	stp	q2, q3, [sp, #0x20]
    401c: ad0217e4     	stp	q4, q5, [sp, #0x40]
    4020: ad031fe6     	stp	q6, q7, [sp, #0x60]
    4024: d53bd053     	mrs	x19, TPIDR_EL0
    4028: f9401669     	ldr	x9, [x19, #0x28]
    402c: d101c3ab     	sub	x11, x29, #0x70
    4030: 910003ec     	mov	x12, sp
    4034: 6f00e400     	movi	v0.2d, #0000000000000000
    4038: f81f83a9     	stur	x9, [x29, #-0x8]
    403c: 928003e9     	mov	x9, #-0x20              // =-32
    4040: 910083aa     	add	x10, x29, #0x20
    4044: f2dff009     	movk	x9, #0xff80, lsl #32
    4048: 9100816b     	add	x11, x11, #0x20
    404c: 9102018c     	add	x12, x12, #0x80
    4050: ad3e83a0     	stp	q0, q0, [x29, #-0x30]
    4054: a93d2faa     	stp	x10, x11, [x29, #-0x30]
    4058: a93e27ac     	stp	x12, x9, [x29, #-0x20]
    405c: ad7e87a0     	ldp	q0, q1, [x29, #-0x30]
    4060: aa0303e8     	mov	x8, x3
    4064: aa0103e3     	mov	x3, x1
    4068: d10143a5     	sub	x5, x29, #0x50
    406c: aa0203e1     	mov	x1, x2
    4070: 2a1f03e2     	mov	w2, wzr
    4074: aa0803e4     	mov	x4, x8
    4078: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    407c: 940008ad     	bl	0x6330 <__vsnprintf_chk@plt>
    4080: f9401668     	ldr	x8, [x19, #0x28]
    4084: f85f83a9     	ldur	x9, [x29, #-0x8]
    4088: eb09011f     	cmp	x8, x9
    408c: 540000c1     	b.ne	0x40a4 <.text+0x10a4>
    4090: a9504ffc     	ldp	x28, x19, [sp, #0x100]
    4094: a94f7bfd     	ldp	x29, x30, [sp, #0xf0]
    4098: 910443ff     	add	sp, sp, #0x110
    409c: d50323bf     	autiasp
    40a0: d65f03c0     	ret
    40a4: 9400089f     	bl	0x6320 <__stack_chk_fail@plt>
    40a8: d503233f     	paciasp
    40ac: a9bd7bfd     	stp	x29, x30, [sp, #-0x30]!
    40b0: a90157f6     	stp	x22, x21, [sp, #0x10]
    40b4: a9024ff4     	stp	x20, x19, [sp, #0x20]
    40b8: 910003fd     	mov	x29, sp
    40bc: aa0003f3     	mov	x19, x0
    40c0: a9007c1f     	stp	xzr, xzr, [x0]
    40c4: f900081f     	str	xzr, [x0, #0x10]
    40c8: aa0103e0     	mov	x0, x1
    40cc: aa0103f4     	mov	x20, x1
    40d0: 9400089c     	bl	0x6340 <strlen@plt>
    40d4: b100401f     	cmn	x0, #0x10
    40d8: 540003a2     	b.hs	0x414c <.text+0x114c>
    40dc: aa0003f5     	mov	x21, x0
    40e0: f1005c1f     	cmp	x0, #0x17
    40e4: 540000a2     	b.hs	0x40f8 <.text+0x10f8>
    40e8: 531f7aa8     	lsl	w8, w21, #1
    40ec: 38001668     	strb	w8, [x19], #0x1
    40f0: b50001b5     	cbnz	x21, 0x4124 <.text+0x1124>
    40f4: 14000010     	b	0x4134 <.text+0x1134>
    40f8: 910042a8     	add	x8, x21, #0x10
    40fc: 927ced08     	and	x8, x8, #0xfffffffffffffff0
    4100: f1000508     	subs	x8, x8, #0x1
    4104: 54000283     	b.lo	0x4154 <.text+0x1154>
    4108: 91000516     	add	x22, x8, #0x1
    410c: aa1603e0     	mov	x0, x22
    4110: 94000868     	bl	0x62b0 <_Znwm@plt>
    4114: b24002c8     	orr	x8, x22, #0x1
    4118: a9008275     	stp	x21, x0, [x19, #0x8]
    411c: f9000268     	str	x8, [x19]
    4120: aa0003f3     	mov	x19, x0
    4124: aa1303e0     	mov	x0, x19
    4128: aa1403e1     	mov	x1, x20
    412c: aa1503e2     	mov	x2, x21
    4130: 94000888     	bl	0x6350 <memcpy@plt>
    4134: 38356a7f     	strb	wzr, [x19, x21]
    4138: a9424ff4     	ldp	x20, x19, [sp, #0x20]
    413c: a94157f6     	ldp	x22, x21, [sp, #0x10]
    4140: a8c37bfd     	ldp	x29, x30, [sp], #0x30
    4144: d50323bf     	autiasp
    4148: d65f03c0     	ret
    414c: aa1303e0     	mov	x0, x19
    4150: 94000884     	bl	0x6360 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>
    4154: 528002a0     	mov	w0, #0x15               // =21
    4158: 94000832     	bl	0x6220 <abort@plt>
    415c: d503233f     	paciasp
    4160: d101c3ff     	sub	sp, sp, #0x70
    4164: a9017bfd     	stp	x29, x30, [sp, #0x10]
    4168: a9026ffc     	stp	x28, x27, [sp, #0x20]
    416c: a90367fa     	stp	x26, x25, [sp, #0x30]
    4170: a9045ff8     	stp	x24, x23, [sp, #0x40]
    4174: a90557f6     	stp	x22, x21, [sp, #0x50]
    4178: a9064ff4     	stp	x20, x19, [sp, #0x60]
    417c: 910043fd     	add	x29, sp, #0x10
    4180: b4000ce1     	cbz	x1, 0x431c <.text+0x131c>
    4184: aa0203fa     	mov	x26, x2
    4188: b4000ca2     	cbz	x2, 0x431c <.text+0x131c>
    418c: aa0003f4     	mov	x20, x0
    4190: b0ffffe0     	adrp	x0, 0x1000
    4194: 91155400     	add	x0, x0, #0x555
    4198: 52800e02     	mov	w2, #0x70               // =112
    419c: aa0103f3     	mov	x19, x1
    41a0: 94000327     	bl	0x4e3c <.text+0x1e3c>
    41a4: ad400660     	ldp	q0, q1, [x19]
    41a8: 3dc00a62     	ldr	q2, [x19, #0x20]
    41ac: b0ffffe8     	adrp	x8, 0x1000
    41b0: 911ffd08     	add	x8, x8, #0x7ff
    41b4: 3d800340     	str	q0, [x26]
    41b8: ad008b41     	stp	q1, q2, [x26, #0x10]
    41bc: ad428660     	ldp	q0, q1, [x19, #0x50]
    41c0: ad418e62     	ldp	q2, q3, [x19, #0x30]
    41c4: b0fffff6     	adrp	x22, 0x1000
    41c8: b0fffff8     	adrp	x24, 0x1000
    41cc: aa1f03f5     	mov	x21, xzr
    41d0: 9100427c     	add	x28, x19, #0x10
    41d4: 91004357     	add	x23, x26, #0x10
    41d8: 911dbad6     	add	x22, x22, #0x76e
    41dc: 9102f718     	add	x24, x24, #0xbd
    41e0: 91010519     	add	x25, x8, #0x41
    41e4: ad028740     	stp	q0, q1, [x26, #0x50]
    41e8: ad018f42     	stp	q2, q3, [x26, #0x30]
    41ec: 14000024     	b	0x427c <.text+0x127c>
    41f0: f85f8388     	ldur	x8, [x28, #-0x8]
    41f4: b9401109     	ldr	w9, [x8, #0x10]
    41f8: 321f0129     	orr	w9, w9, #0x2
    41fc: b9001109     	str	w9, [x8, #0x10]
    4200: f85f8381     	ldur	x1, [x28, #-0x8]
    4204: aa1403e0     	mov	x0, x20
    4208: 9400085a     	bl	0x6370 <TEEC_RegisterSharedMemory@plt>
    420c: 35000d40     	cbnz	w0, 0x43b4 <.text+0x13b4>
    4210: f94002e8     	ldr	x8, [x23]
    4214: 528001ea     	mov	w10, #0xf               // =15
    4218: 321d0349     	orr	w9, w26, #0x8
    421c: 1ad5214a     	lsl	w10, w10, w21
    4220: a9007f88     	stp	x8, xzr, [x28]
    4224: b9400668     	ldr	w8, [x19, #0x4]
    4228: 1ad52129     	lsl	w9, w9, w21
    422c: b0ffffe2     	adrp	x2, 0x1000
    4230: 52800060     	mov	w0, #0x3                // =3
    4234: 0a2a0108     	bic	w8, w8, w10
    4238: 2a090108     	orr	w8, w8, w9
    423c: b9000668     	str	w8, [x19, #0x4]
    4240: f85f8388     	ldur	x8, [x28, #-0x8]
    4244: 52803724     	mov	w4, #0x1b9              // =441
    4248: aa1603e1     	mov	x1, x22
    424c: 910cf842     	add	x2, x2, #0x33e
    4250: f9400106     	ldr	x6, [x8]
    4254: b0ffffe8     	adrp	x8, 0x1000
    4258: 911ffd08     	add	x8, x8, #0x7ff
    425c: 91010503     	add	x3, x8, #0x41
    4260: aa1803e5     	mov	x5, x24
    4264: 940007f7     	bl	0x6240 <__android_log_print@plt>
    4268: 910012b5     	add	x21, x21, #0x4
    426c: 9100639c     	add	x28, x28, #0x18
    4270: f10042bf     	cmp	x21, #0x10
    4274: 910062f7     	add	x23, x23, #0x18
    4278: 540006a0     	b.eq	0x434c <.text+0x134c>
    427c: b9400668     	ldr	w8, [x19, #0x4]
    4280: 1ad52508     	lsr	w8, w8, w21
    4284: 12000d1a     	and	w26, w8, #0xf
    4288: 51001748     	sub	w8, w26, #0x5
    428c: 7100091f     	cmp	w8, #0x2
    4290: 54fffec8     	b.hi	0x4268 <.text+0x1268>
    4294: f0000001     	adrp	x1, 0x7000
    4298: f9415421     	ldr	x1, [x1, #0x2a8]
    429c: 52800400     	mov	w0, #0x20               // =32
    42a0: 940007e4     	bl	0x6230 <_ZnwmRKSt9nothrow_t@plt>
    42a4: b40006a0     	cbz	x0, 0x4378 <.text+0x1378>
    42a8: a9017c1f     	stp	xzr, xzr, [x0, #0x10]
    42ac: f81f8380     	stur	x0, [x28, #-0x8]
    42b0: a97fa2e6     	ldp	x6, x8, [x23, #-0x8]
    42b4: b0ffffe2     	adrp	x2, 0x1000
    42b8: 528034c4     	mov	w4, #0x1a6              // =422
    42bc: aa1603e1     	mov	x1, x22
    42c0: a9002006     	stp	x6, x8, [x0]
    42c4: 52800060     	mov	w0, #0x3                // =3
    42c8: 910ac842     	add	x2, x2, #0x2b2
    42cc: aa1903e3     	mov	x3, x25
    42d0: aa1803e5     	mov	x5, x24
    42d4: aa0603e7     	mov	x7, x6
    42d8: f90003e8     	str	x8, [sp]
    42dc: 940007d9     	bl	0x6240 <__android_log_print@plt>
    42e0: f85f82e8     	ldur	x8, [x23, #-0x8]
    42e4: b4fff968     	cbz	x8, 0x4210 <.text+0x1210>
    42e8: 71001f5f     	cmp	w26, #0x7
    42ec: 540000a0     	b.eq	0x4300 <.text+0x1300>
    42f0: 71001b5f     	cmp	w26, #0x6
    42f4: 54fff7e0     	b.eq	0x41f0 <.text+0x11f0>
    42f8: 7100175f     	cmp	w26, #0x5
    42fc: 54fff821     	b.ne	0x4200 <.text+0x1200>
    4300: f85f8388     	ldur	x8, [x28, #-0x8]
    4304: 71001f5f     	cmp	w26, #0x7
    4308: b9401109     	ldr	w9, [x8, #0x10]
    430c: 32000129     	orr	w9, w9, #0x1
    4310: b9001109     	str	w9, [x8, #0x10]
    4314: 54fff6e0     	b.eq	0x41f0 <.text+0x11f0>
    4318: 17ffffba     	b	0x4200 <.text+0x1200>
    431c: b0ffffe8     	adrp	x8, 0x1000
    4320: 911ffd08     	add	x8, x8, #0x7ff
    4324: b0ffffe1     	adrp	x1, 0x1000
    4328: b0ffffe2     	adrp	x2, 0x1000
    432c: b0ffffe5     	adrp	x5, 0x1000
    4330: 911db821     	add	x1, x1, #0x76e
    4334: 910dac42     	add	x2, x2, #0x36b
    4338: 9102f4a5     	add	x5, x5, #0xbd
    433c: 91010503     	add	x3, x8, #0x41
    4340: 52800060     	mov	w0, #0x3                // =3
    4344: 52803204     	mov	w4, #0x190              // =400
    4348: 940007be     	bl	0x6240 <__android_log_print@plt>
    434c: 2a1f03fb     	mov	w27, wzr
    4350: 2a1b03e0     	mov	w0, w27
    4354: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    4358: a94557f6     	ldp	x22, x21, [sp, #0x50]
    435c: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    4360: a94367fa     	ldp	x26, x25, [sp, #0x30]
    4364: a9426ffc     	ldp	x28, x27, [sp, #0x20]
    4368: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    436c: 9101c3ff     	add	sp, sp, #0x70
    4370: d50323bf     	autiasp
    4374: d65f03c0     	ret
    4378: b0ffffe8     	adrp	x8, 0x1000
    437c: 911ffd08     	add	x8, x8, #0x7ff
    4380: b0ffffe1     	adrp	x1, 0x1000
    4384: b0ffffe2     	adrp	x2, 0x1000
    4388: b0ffffe5     	adrp	x5, 0x1000
    438c: 91010503     	add	x3, x8, #0x41
    4390: 911db821     	add	x1, x1, #0x76e
    4394: 91163442     	add	x2, x2, #0x58d
    4398: 9102f4a5     	add	x5, x5, #0xbd
    439c: 528000c0     	mov	w0, #0x6                // =6
    43a0: 528033c4     	mov	w4, #0x19e              // =414
    43a4: f81f839f     	stur	xzr, [x28, #-0x8]
    43a8: 940007a6     	bl	0x6240 <__android_log_print@plt>
    43ac: 129ffe7b     	mov	w27, #-0xfff4           // =-65524
    43b0: 17ffffe8     	b	0x4350 <.text+0x1350>
    43b4: 2a0003fb     	mov	w27, w0
    43b8: f85f8380     	ldur	x0, [x28, #-0x8]
    43bc: b4000040     	cbz	x0, 0x43c4 <.text+0x13c4>
    43c0: 940007a4     	bl	0x6250 <_ZdlPv@plt>
    43c4: f81f839f     	stur	xzr, [x28, #-0x8]
    43c8: 17ffffe2     	b	0x4350 <.text+0x1350>
    43cc: d503233f     	paciasp
    43d0: d10243ff     	sub	sp, sp, #0x90
    43d4: a9037bfd     	stp	x29, x30, [sp, #0x30]
    43d8: a9046ffc     	stp	x28, x27, [sp, #0x40]
    43dc: a90567fa     	stp	x26, x25, [sp, #0x50]
    43e0: a9065ff8     	stp	x24, x23, [sp, #0x60]
    43e4: a90757f6     	stp	x22, x21, [sp, #0x70]
    43e8: a9084ff4     	stp	x20, x19, [sp, #0x80]
    43ec: 9100c3fd     	add	x29, sp, #0x30
    43f0: b0ffffe8     	adrp	x8, 0x1000
    43f4: 911ffd08     	add	x8, x8, #0x7ff
    43f8: b0fffff9     	adrp	x25, 0x1000
    43fc: b0fffffc     	adrp	x28, 0x1000
    4400: aa0303f3     	mov	x19, x3
    4404: aa0203f4     	mov	x20, x2
    4408: aa0003f6     	mov	x22, x0
    440c: aa1f03fb     	mov	x27, xzr
    4410: aa1f03f8     	mov	x24, xzr
    4414: aa1f03f7     	mov	x23, xzr
    4418: 9100301a     	add	x26, x0, #0xc
    441c: 911dbb39     	add	x25, x25, #0x76e
    4420: 9129e39c     	add	x28, x28, #0xa78
    4424: 91010508     	add	x8, x8, #0x41
    4428: f90007e1     	str	x1, [sp, #0x8]
    442c: f81f83a8     	stur	x8, [x29, #-0x8]
    4430: f9000fe0     	str	x0, [sp, #0x18]
    4434: f81f03a2     	stur	x2, [x29, #-0x10]
    4438: 14000023     	b	0x44c4 <.text+0x14c4>
    443c: b0ffffe8     	adrp	x8, 0x1000
    4440: aa1903e5     	mov	x5, x25
    4444: b0fffff9     	adrp	x25, 0x1000
    4448: 911ffd08     	add	x8, x8, #0x7ff
    444c: 911dbb39     	add	x25, x25, #0x76e
    4450: b0ffffe2     	adrp	x2, 0x1000
    4454: 91010503     	add	x3, x8, #0x41
    4458: 52800060     	mov	w0, #0x3                // =3
    445c: 528044a4     	mov	w4, #0x225              // =549
    4460: aa1903e1     	mov	x1, x25
    4464: 9104e842     	add	x2, x2, #0x13a
    4468: aa1c03e6     	mov	x6, x28
    446c: 94000775     	bl	0x6240 <__android_log_print@plt>
    4470: 8b180288     	add	x8, x20, x24
    4474: b900091c     	str	w28, [x8, #0x8]
    4478: f85fc349     	ldur	x9, [x26, #-0x4]
    447c: f9400129     	ldr	x9, [x9]
    4480: f9000109     	str	x9, [x8]
    4484: 12800008     	mov	w8, #-0x1               // =-1
    4488: f9400ff6     	ldr	x22, [sp, #0x18]
    448c: b0fffffc     	adrp	x28, 0x1000
    4490: 9129e39c     	add	x28, x28, #0xa78
    4494: b9000268     	str	w8, [x19]
    4498: 8b180281     	add	x1, x20, x24
    449c: 52800202     	mov	w2, #0x10               // =16
    44a0: aa1c03e0     	mov	x0, x28
    44a4: 94000266     	bl	0x4e3c <.text+0x1e3c>
    44a8: 91004318     	add	x24, x24, #0x10
    44ac: 910006f7     	add	x23, x23, #0x1
    44b0: 91002273     	add	x19, x19, #0x8
    44b4: 9100137b     	add	x27, x27, #0x4
    44b8: f101031f     	cmp	x24, #0x40
    44bc: 9100635a     	add	x26, x26, #0x18
    44c0: 54000d80     	b.eq	0x4670 <.text+0x1670>
    44c4: b94006c8     	ldr	w8, [x22, #0x4]
    44c8: 1adb2508     	lsr	w8, w8, w27
    44cc: 12000d15     	and	w21, w8, #0xf
    44d0: 710016bf     	cmp	w21, #0x5
    44d4: 54000ba3     	b.lo	0x4648 <.text+0x1648>
    44d8: f840435c     	ldur	x28, [x26, #0x4]
    44dc: f840c356     	ldur	x22, [x26, #0xc]
    44e0: f85f83a3     	ldur	x3, [x29, #-0x8]
    44e4: b0fffff4     	adrp	x20, 0x1000
    44e8: b0ffffe2     	adrp	x2, 0x1000
    44ec: 912b4e94     	add	x20, x20, #0xad3
    44f0: 52800060     	mov	w0, #0x3                // =3
    44f4: 52803fe4     	mov	w4, #0x1ff              // =511
    44f8: aa1903e1     	mov	x1, x25
    44fc: 91158842     	add	x2, x2, #0x562
    4500: aa1403e5     	mov	x5, x20
    4504: aa1703e6     	mov	x6, x23
    4508: aa1c03e7     	mov	x7, x28
    450c: f90003f6     	str	x22, [sp]
    4510: 9400074c     	bl	0x6240 <__android_log_print@plt>
    4514: 710032bf     	cmp	w21, #0xc
    4518: 54000201     	b.ne	0x4558 <.text+0x1558>
    451c: f85fc348     	ldur	x8, [x26, #-0x4]
    4520: b0ffffe2     	adrp	x2, 0x1000
    4524: 52800060     	mov	w0, #0x3                // =3
    4528: 52804064     	mov	w4, #0x203              // =515
    452c: f940051c     	ldr	x28, [x8, #0x8]
    4530: b0ffffe8     	adrp	x8, 0x1000
    4534: 911ffd08     	add	x8, x8, #0x7ff
    4538: 91010503     	add	x3, x8, #0x41
    453c: aa1903e1     	mov	x1, x25
    4540: 9109d442     	add	x2, x2, #0x275
    4544: aa1403e5     	mov	x5, x20
    4548: aa1703e6     	mov	x6, x23
    454c: aa1c03e7     	mov	x7, x28
    4550: 9400073c     	bl	0x6240 <__android_log_print@plt>
    4554: aa1f03f6     	mov	x22, xzr
    4558: aa1403f9     	mov	x25, x20
    455c: f85f03b4     	ldur	x20, [x29, #-0x10]
    4560: f85fc348     	ldur	x8, [x26, #-0x4]
    4564: b4fff6c8     	cbz	x8, 0x443c <.text+0x143c>
    4568: f9400d08     	ldr	x8, [x8, #0x18]
    456c: b4fff688     	cbz	x8, 0x443c <.text+0x143c>
    4570: f9400515     	ldr	x21, [x8, #0x8]
    4574: b4fff655     	cbz	x21, 0x443c <.text+0x143c>
    4578: b9400ea8     	ldr	w8, [x21, #0xc]
    457c: 37fff608     	tbnz	w8, #0x1f, 0x443c <.text+0x143c>
    4580: b0ffffe8     	adrp	x8, 0x1000
    4584: 911ffd08     	add	x8, x8, #0x7ff
    4588: b0ffffe1     	adrp	x1, 0x1000
    458c: b0ffffe2     	adrp	x2, 0x1000
    4590: 91010503     	add	x3, x8, #0x41
    4594: 52800060     	mov	w0, #0x3                // =3
    4598: 52804124     	mov	w4, #0x209              // =521
    459c: 911db821     	add	x1, x1, #0x76e
    45a0: 910fc842     	add	x2, x2, #0x3f2
    45a4: aa1903e5     	mov	x5, x25
    45a8: aa1c03e6     	mov	x6, x28
    45ac: f9000be3     	str	x3, [sp, #0x10]
    45b0: 94000724     	bl	0x6240 <__android_log_print@plt>
    45b4: b9400aa8     	ldr	w8, [x21, #0x8]
    45b8: 7100051f     	cmp	w8, #0x1
    45bc: 54000301     	b.ne	0x461c <.text+0x161c>
    45c0: f9400aa6     	ldr	x6, [x21, #0x10]
    45c4: b9401aa7     	ldr	w7, [x21, #0x18]
    45c8: f9400be3     	ldr	x3, [sp, #0x10]
    45cc: b0ffffe1     	adrp	x1, 0x1000
    45d0: b0ffffe2     	adrp	x2, 0x1000
    45d4: 52800060     	mov	w0, #0x3                // =3
    45d8: 528041c4     	mov	w4, #0x20e              // =526
    45dc: 911db821     	add	x1, x1, #0x76e
    45e0: 9126a042     	add	x2, x2, #0x9a8
    45e4: aa1903e5     	mov	x5, x25
    45e8: 94000716     	bl	0x6240 <__android_log_print@plt>
    45ec: b9401aa7     	ldr	w7, [x21, #0x18]
    45f0: eb0702df     	cmp	x22, x7
    45f4: 54000528     	b.hi	0x4698 <.text+0x1698>
    45f8: f85fc348     	ldur	x8, [x26, #-0x4]
    45fc: f9400aa9     	ldr	x9, [x21, #0x10]
    4600: cb1600ea     	sub	x10, x7, x22
    4604: eb1c015f     	cmp	x10, x28
    4608: f9400108     	ldr	x8, [x8]
    460c: 8b160120     	add	x0, x9, x22
    4610: 9a8a8382     	csel	x2, x28, x10, hi
    4614: 8b160101     	add	x1, x8, x22
    4618: 9400074e     	bl	0x6350 <memcpy@plt>
    461c: 8b180288     	add	x8, x20, x24
    4620: 12800009     	mov	w9, #-0x1               // =-1
    4624: 2901591c     	stp	w28, w22, [x8, #0x8]
    4628: f9000109     	str	x9, [x8]
    462c: b9401aa8     	ldr	w8, [x21, #0x18]
    4630: f94007e9     	ldr	x9, [sp, #0x8]
    4634: b0fffff9     	adrp	x25, 0x1000
    4638: 911dbb39     	add	x25, x25, #0x76e
    463c: b83b6928     	str	w8, [x9, x27]
    4640: b9400ea8     	ldr	w8, [x21, #0xc]
    4644: 17ffff91     	b	0x4488 <.text+0x1488>
    4648: 52800169     	mov	w9, #0xb                // =11
    464c: 6a09011f     	tst	w8, w9
    4650: 54fff240     	b.eq	0x4498 <.text+0x1498>
    4654: b85fc348     	ldur	w8, [x26, #-0x4]
    4658: 8b180289     	add	x9, x20, x24
    465c: b9000128     	str	w8, [x9]
    4660: b9400348     	ldr	w8, [x26]
    4664: b9000528     	str	w8, [x9, #0x4]
    4668: 12800008     	mov	w8, #-0x1               // =-1
    466c: 17ffff8a     	b	0x4494 <.text+0x1494>
    4670: 2a1f03e0     	mov	w0, wzr
    4674: a9484ff4     	ldp	x20, x19, [sp, #0x80]
    4678: a94757f6     	ldp	x22, x21, [sp, #0x70]
    467c: a9465ff8     	ldp	x24, x23, [sp, #0x60]
    4680: a94567fa     	ldp	x26, x25, [sp, #0x50]
    4684: a9446ffc     	ldp	x28, x27, [sp, #0x40]
    4688: a9437bfd     	ldp	x29, x30, [sp, #0x30]
    468c: 910243ff     	add	sp, sp, #0x90
    4690: d50323bf     	autiasp
    4694: d65f03c0     	ret
    4698: b0ffffe8     	adrp	x8, 0x1000
    469c: 911ffd08     	add	x8, x8, #0x7ff
    46a0: b0ffffe1     	adrp	x1, 0x1000
    46a4: b0ffffe2     	adrp	x2, 0x1000
    46a8: b0ffffe5     	adrp	x5, 0x1000
    46ac: 91010503     	add	x3, x8, #0x41
    46b0: 911db821     	add	x1, x1, #0x76e
    46b4: 911b2c42     	add	x2, x2, #0x6cb
    46b8: 912b4ca5     	add	x5, x5, #0xad3
    46bc: 528000c0     	mov	w0, #0x6                // =6
    46c0: 52804244     	mov	w4, #0x212              // =530
    46c4: aa1603e6     	mov	x6, x22
    46c8: 940006de     	bl	0x6240 <__android_log_print@plt>
    46cc: 129fff20     	mov	w0, #-0xfffa            // =-65530
    46d0: 17ffffe9     	b	0x4674 <.text+0x1674>
    46d4: b9400408     	ldr	w8, [x0, #0x4]
    46d8: b9000028     	str	w8, [x1]
    46dc: b9400409     	ldr	w9, [x0, #0x4]
    46e0: 12000d29     	and	w9, w9, #0xf
    46e4: 7100153f     	cmp	w9, #0x5
    46e8: 540003c3     	b.lo	0x4760 <.text+0x1760>
    46ec: 51003129     	sub	w9, w9, #0xc
    46f0: 71000d3f     	cmp	w9, #0x3
    46f4: 54000368     	b.hi	0x4760 <.text+0x1760>
    46f8: b0ffffea     	adrp	x10, 0x1000
    46fc: 9100814a     	add	x10, x10, #0x20
    4700: 1000008b     	adr	x11, 0x4710 <.text+0x1710>
    4704: 3869694c     	ldrb	w12, [x10, x9]
    4708: 8b0c096b     	add	x11, x11, x12, lsl #2
    470c: d61f0160     	br	x11
    4710: d503249f     	bti	j
    4714: f9400409     	ldr	x9, [x0, #0x8]
    4718: b9401129     	ldr	w9, [x9, #0x10]
    471c: 2a2903ea     	mvn	w10, w9
    4720: 7200055f     	tst	w10, #0x3
    4724: 540000a1     	b.ne	0x4738 <.text+0x1738>
    4728: d503249f     	bti	j
    472c: 121c6d08     	and	w8, w8, #0xfffffff0
    4730: 32000908     	orr	w8, w8, #0x7
    4734: 1400000a     	b	0x475c <.text+0x175c>
    4738: 370000c9     	tbnz	w9, #0x0, 0x4750 <.text+0x1750>
    473c: 36080129     	tbz	w9, #0x1, 0x4760 <.text+0x1760>
    4740: d503249f     	bti	j
    4744: 121c6d08     	and	w8, w8, #0xfffffff0
    4748: 321f0508     	orr	w8, w8, #0x6
    474c: 14000004     	b	0x475c <.text+0x175c>
    4750: d503249f     	bti	j
    4754: 528000a9     	mov	w9, #0x5                // =5
    4758: 33000d28     	bfxil	w8, w9, #0, #4
    475c: b9000028     	str	w8, [x1]
    4760: b9400409     	ldr	w9, [x0, #0x4]
    4764: 53041d29     	ubfx	w9, w9, #4, #4
    4768: 7100153f     	cmp	w9, #0x5
    476c: 540003c3     	b.lo	0x47e4 <.text+0x17e4>
    4770: 51003129     	sub	w9, w9, #0xc
    4774: 71000d3f     	cmp	w9, #0x3
    4778: 54000368     	b.hi	0x47e4 <.text+0x17e4>
    477c: b0ffffea     	adrp	x10, 0x1000
    4780: 9100914a     	add	x10, x10, #0x24
    4784: 1000008b     	adr	x11, 0x4794 <.text+0x1794>
    4788: 3869694c     	ldrb	w12, [x10, x9]
    478c: 8b0c096b     	add	x11, x11, x12, lsl #2
    4790: d61f0160     	br	x11
    4794: d503249f     	bti	j
    4798: f9401009     	ldr	x9, [x0, #0x20]
    479c: b9401129     	ldr	w9, [x9, #0x10]
    47a0: 2a2903ea     	mvn	w10, w9
    47a4: 7200055f     	tst	w10, #0x3
    47a8: 540000a1     	b.ne	0x47bc <.text+0x17bc>
    47ac: d503249f     	bti	j
    47b0: 12186d08     	and	w8, w8, #0xffffff0f
    47b4: 321c0908     	orr	w8, w8, #0x70
    47b8: 1400000a     	b	0x47e0 <.text+0x17e0>
    47bc: 370000c9     	tbnz	w9, #0x0, 0x47d4 <.text+0x17d4>
    47c0: 36080129     	tbz	w9, #0x1, 0x47e4 <.text+0x17e4>
    47c4: d503249f     	bti	j
    47c8: 12186d08     	and	w8, w8, #0xffffff0f
    47cc: 321b0508     	orr	w8, w8, #0x60
    47d0: 14000004     	b	0x47e0 <.text+0x17e0>
    47d4: d503249f     	bti	j
    47d8: 528000a9     	mov	w9, #0x5                // =5
    47dc: 331c0d28     	bfi	w8, w9, #4, #4
    47e0: b9000028     	str	w8, [x1]
    47e4: b9400409     	ldr	w9, [x0, #0x4]
    47e8: 53082d29     	ubfx	w9, w9, #8, #4
    47ec: 7100153f     	cmp	w9, #0x5
    47f0: 540003c3     	b.lo	0x4868 <.text+0x1868>
    47f4: 51003129     	sub	w9, w9, #0xc
    47f8: 71000d3f     	cmp	w9, #0x3
    47fc: 54000368     	b.hi	0x4868 <.text+0x1868>
    4800: b0ffffea     	adrp	x10, 0x1000
    4804: 9100a14a     	add	x10, x10, #0x28
    4808: 1000008b     	adr	x11, 0x4818 <.text+0x1818>
    480c: 3869694c     	ldrb	w12, [x10, x9]
    4810: 8b0c096b     	add	x11, x11, x12, lsl #2
    4814: d61f0160     	br	x11
    4818: d503249f     	bti	j
    481c: f9401c09     	ldr	x9, [x0, #0x38]
    4820: b9401129     	ldr	w9, [x9, #0x10]
    4824: 2a2903ea     	mvn	w10, w9
    4828: 7200055f     	tst	w10, #0x3
    482c: 540000a1     	b.ne	0x4840 <.text+0x1840>
    4830: d503249f     	bti	j
    4834: 12146d08     	and	w8, w8, #0xfffff0ff
    4838: 32180908     	orr	w8, w8, #0x700
    483c: 1400000a     	b	0x4864 <.text+0x1864>
    4840: 370000c9     	tbnz	w9, #0x0, 0x4858 <.text+0x1858>
    4844: 36080129     	tbz	w9, #0x1, 0x4868 <.text+0x1868>
    4848: d503249f     	bti	j
    484c: 12146d08     	and	w8, w8, #0xfffff0ff
    4850: 32170508     	orr	w8, w8, #0x600
    4854: 14000004     	b	0x4864 <.text+0x1864>
    4858: d503249f     	bti	j
    485c: 528000a9     	mov	w9, #0x5                // =5
    4860: 33180d28     	bfi	w8, w9, #8, #4
    4864: b9000028     	str	w8, [x1]
    4868: b9400409     	ldr	w9, [x0, #0x4]
    486c: 530c3d29     	ubfx	w9, w9, #12, #4
    4870: 7100153f     	cmp	w9, #0x5
    4874: 540003c3     	b.lo	0x48ec <.text+0x18ec>
    4878: 51003129     	sub	w9, w9, #0xc
    487c: 71000d3f     	cmp	w9, #0x3
    4880: 54000368     	b.hi	0x48ec <.text+0x18ec>
    4884: b0ffffea     	adrp	x10, 0x1000
    4888: 9100b14a     	add	x10, x10, #0x2c
    488c: 1000008b     	adr	x11, 0x489c <.text+0x189c>
    4890: 3869694c     	ldrb	w12, [x10, x9]
    4894: 8b0c096b     	add	x11, x11, x12, lsl #2
    4898: d61f0160     	br	x11
    489c: d503249f     	bti	j
    48a0: f9402809     	ldr	x9, [x0, #0x50]
    48a4: b9401129     	ldr	w9, [x9, #0x10]
    48a8: 2a2903ea     	mvn	w10, w9
    48ac: 7200055f     	tst	w10, #0x3
    48b0: 540000a1     	b.ne	0x48c4 <.text+0x18c4>
    48b4: d503249f     	bti	j
    48b8: 12106d08     	and	w8, w8, #0xffff0fff
    48bc: 32140908     	orr	w8, w8, #0x7000
    48c0: 1400000a     	b	0x48e8 <.text+0x18e8>
    48c4: 370000c9     	tbnz	w9, #0x0, 0x48dc <.text+0x18dc>
    48c8: 36080129     	tbz	w9, #0x1, 0x48ec <.text+0x18ec>
    48cc: d503249f     	bti	j
    48d0: 12106d08     	and	w8, w8, #0xffff0fff
    48d4: 32130508     	orr	w8, w8, #0x6000
    48d8: 14000004     	b	0x48e8 <.text+0x18e8>
    48dc: d503249f     	bti	j
    48e0: 528000a9     	mov	w9, #0x5                // =5
    48e4: 33140d28     	bfi	w8, w9, #12, #4
    48e8: b9000028     	str	w8, [x1]
    48ec: d65f03c0     	ret
    48f0: d503233f     	paciasp
    48f4: d10203ff     	sub	sp, sp, #0x80
    48f8: a9027bfd     	stp	x29, x30, [sp, #0x20]
    48fc: a9036ffc     	stp	x28, x27, [sp, #0x30]
    4900: a90467fa     	stp	x26, x25, [sp, #0x40]
    4904: a9055ff8     	stp	x24, x23, [sp, #0x50]
    4908: a90657f6     	stp	x22, x21, [sp, #0x60]
    490c: a9074ff4     	stp	x20, x19, [sp, #0x70]
    4910: 910083fd     	add	x29, sp, #0x20
    4914: b0ffffe8     	adrp	x8, 0x1000
    4918: 911ffd08     	add	x8, x8, #0x7ff
    491c: b0fffff7     	adrp	x23, 0x1000
    4920: b0fffff9     	adrp	x25, 0x1000
    4924: b0fffffb     	adrp	x27, 0x1000
    4928: aa0003f3     	mov	x19, x0
    492c: 2a1f03f6     	mov	w22, wzr
    4930: aa1f03fc     	mov	x28, xzr
    4934: aa1f03f4     	mov	x20, xzr
    4938: 91002035     	add	x21, x1, #0x8
    493c: 911dbaf7     	add	x23, x23, #0x76e
    4940: 91112339     	add	x25, x25, #0x448
    4944: 912b037b     	add	x27, x27, #0xac0
    4948: 91010508     	add	x8, x8, #0x41
    494c: f9000be8     	str	x8, [sp, #0x10]
    4950: f81f83a0     	stur	x0, [x29, #-0x8]
    4954: 14000016     	b	0x49ac <.text+0x19ac>
    4958: f9400129     	ldr	x9, [x9]
    495c: f9400b0a     	ldr	x10, [x24, #0x10]
    4960: eb13011f     	cmp	x8, x19
    4964: 9a888262     	csel	x2, x19, x8, hi
    4968: 8b060120     	add	x0, x9, x6
    496c: 8b060141     	add	x1, x10, x6
    4970: 94000678     	bl	0x6350 <memcpy@plt>
    4974: b0fffff7     	adrp	x23, 0x1000
    4978: b0fffff9     	adrp	x25, 0x1000
    497c: b0fffffb     	adrp	x27, 0x1000
    4980: 911dbaf7     	add	x23, x23, #0x76e
    4984: 91112339     	add	x25, x25, #0x448
    4988: 912b037b     	add	x27, x27, #0xac0
    498c: f9000b53     	str	x19, [x26, #0x10]
    4990: f85f83b3     	ldur	x19, [x29, #-0x8]
    4994: 9100639c     	add	x28, x28, #0x18
    4998: 91000694     	add	x20, x20, #0x1
    499c: 110012d6     	add	w22, w22, #0x4
    49a0: f101839f     	cmp	x28, #0x60
    49a4: 910042b5     	add	x21, x21, #0x10
    49a8: 54001420     	b.eq	0x4c2c <.text+0x1c2c>
    49ac: b9400668     	ldr	w8, [x19, #0x4]
    49b0: 1ad62518     	lsr	w24, w8, w22
    49b4: 12000f1a     	and	w26, w24, #0xf
    49b8: 7100335f     	cmp	w26, #0xc
    49bc: 54000321     	b.ne	0x4a20 <.text+0x1a20>
    49c0: 8b1c0268     	add	x8, x19, x28
    49c4: f9400508     	ldr	x8, [x8, #0x8]
    49c8: f9400be3     	ldr	x3, [sp, #0x10]
    49cc: 52800060     	mov	w0, #0x3                // =3
    49d0: 528049a4     	mov	w4, #0x24d              // =589
    49d4: b9401118     	ldr	w24, [x8, #0x10]
    49d8: 52800187     	mov	w7, #0xc                // =12
    49dc: aa1703e1     	mov	x1, x23
    49e0: aa1903e2     	mov	x2, x25
    49e4: aa1b03e5     	mov	x5, x27
    49e8: aa1403e6     	mov	x6, x20
    49ec: 94000615     	bl	0x6240 <__android_log_print@plt>
    49f0: 360ffd38     	tbz	w24, #0x1, 0x4994 <.text+0x1994>
    49f4: b0ffffe8     	adrp	x8, 0x1000
    49f8: 911ffd08     	add	x8, x8, #0x7ff
    49fc: b0ffffe2     	adrp	x2, 0x1000
    4a00: 91010503     	add	x3, x8, #0x41
    4a04: 52800060     	mov	w0, #0x3                // =3
    4a08: 528049e4     	mov	w4, #0x24f              // =591
    4a0c: aa1703e1     	mov	x1, x23
    4a10: 910e5042     	add	x2, x2, #0x394
    4a14: aa1b03e5     	mov	x5, x27
    4a18: 9400060a     	bl	0x6240 <__android_log_print@plt>
    4a1c: 1400001f     	b	0x4a98 <.text+0x1a98>
    4a20: b0ffffe8     	adrp	x8, 0x1000
    4a24: 911ffd08     	add	x8, x8, #0x7ff
    4a28: 91010503     	add	x3, x8, #0x41
    4a2c: 52800060     	mov	w0, #0x3                // =3
    4a30: 528049a4     	mov	w4, #0x24d              // =589
    4a34: aa1703e1     	mov	x1, x23
    4a38: aa1903e2     	mov	x2, x25
    4a3c: aa1b03e5     	mov	x5, x27
    4a40: aa1403e6     	mov	x6, x20
    4a44: 2a1a03e7     	mov	w7, w26
    4a48: 940005fe     	bl	0x6240 <__android_log_print@plt>
    4a4c: 71003f5f     	cmp	w26, #0xf
    4a50: 54fffa28     	b.hi	0x4994 <.text+0x1994>
    4a54: 52800028     	mov	w8, #0x1                // =1
    4a58: 1ada2108     	lsl	w8, w8, w26
    4a5c: 52981989     	mov	w9, #0xc0cc             // =49356
    4a60: 6a09011f     	tst	w8, w9
    4a64: 54fff980     	b.eq	0x4994 <.text+0x1994>
    4a68: b0ffffe8     	adrp	x8, 0x1000
    4a6c: 911ffd08     	add	x8, x8, #0x7ff
    4a70: b0ffffe2     	adrp	x2, 0x1000
    4a74: 91010503     	add	x3, x8, #0x41
    4a78: 52800060     	mov	w0, #0x3                // =3
    4a7c: 528049e4     	mov	w4, #0x24f              // =591
    4a80: aa1703e1     	mov	x1, x23
    4a84: 910e5042     	add	x2, x2, #0x394
    4a88: aa1b03e5     	mov	x5, x27
    4a8c: 940005ed     	bl	0x6240 <__android_log_print@plt>
    4a90: 7100175f     	cmp	w26, #0x5
    4a94: 54000ba3     	b.lo	0x4c08 <.text+0x1c08>
    4a98: aa1303e8     	mov	x8, x19
    4a9c: b94002b3     	ldr	w19, [x21]
    4aa0: 7100335f     	cmp	w26, #0xc
    4aa4: 8b1c011a     	add	x26, x8, x28
    4aa8: 540000a1     	b.ne	0x4abc <.text+0x1abc>
    4aac: f9400748     	ldr	x8, [x26, #0x8]
    4ab0: f90007ff     	str	xzr, [sp, #0x8]
    4ab4: 91002108     	add	x8, x8, #0x8
    4ab8: 14000004     	b	0x4ac8 <.text+0x1ac8>
    4abc: f9400f48     	ldr	x8, [x26, #0x18]
    4ac0: f90007e8     	str	x8, [sp, #0x8]
    4ac4: 91004348     	add	x8, x26, #0x10
    4ac8: f9400119     	ldr	x25, [x8]
    4acc: b0ffffe8     	adrp	x8, 0x1000
    4ad0: 911ffd08     	add	x8, x8, #0x7ff
    4ad4: b0fffff7     	adrp	x23, 0x1000
    4ad8: b0fffffb     	adrp	x27, 0x1000
    4adc: 91010518     	add	x24, x8, #0x41
    4ae0: 911dbaf7     	add	x23, x23, #0x76e
    4ae4: b0ffffe2     	adrp	x2, 0x1000
    4ae8: 912b037b     	add	x27, x27, #0xac0
    4aec: 52800060     	mov	w0, #0x3                // =3
    4af0: 52804b44     	mov	w4, #0x25a              // =602
    4af4: aa1703e1     	mov	x1, x23
    4af8: 91058442     	add	x2, x2, #0x161
    4afc: aa1803e3     	mov	x3, x24
    4b00: aa1b03e5     	mov	x5, x27
    4b04: aa1903e6     	mov	x6, x25
    4b08: aa1303e7     	mov	x7, x19
    4b0c: 940005cd     	bl	0x6240 <__android_log_print@plt>
    4b10: eb13033f     	cmp	x25, x19
    4b14: 54000202     	b.hs	0x4b54 <.text+0x1b54>
    4b18: b0ffffe2     	adrp	x2, 0x1000
    4b1c: 52800060     	mov	w0, #0x3                // =3
    4b20: 52804bc4     	mov	w4, #0x25e              // =606
    4b24: aa1703e1     	mov	x1, x23
    4b28: 91239442     	add	x2, x2, #0x8e5
    4b2c: aa1803e3     	mov	x3, x24
    4b30: aa1b03e5     	mov	x5, x27
    4b34: aa1403e6     	mov	x6, x20
    4b38: aa1903e7     	mov	x7, x25
    4b3c: f90003f3     	str	x19, [sp]
    4b40: 940005c0     	bl	0x6240 <__android_log_print@plt>
    4b44: b0fffff9     	adrp	x25, 0x1000
    4b48: f9000b53     	str	x19, [x26, #0x10]
    4b4c: 91112339     	add	x25, x25, #0x448
    4b50: 17ffff90     	b	0x4990 <.text+0x1990>
    4b54: f85f83a8     	ldur	x8, [x29, #-0x8]
    4b58: 8b1c0119     	add	x25, x8, x28
    4b5c: f9400728     	ldr	x8, [x25, #0x8]
    4b60: f9400109     	ldr	x9, [x8]
    4b64: b4fff089     	cbz	x9, 0x4974 <.text+0x1974>
    4b68: f9400d08     	ldr	x8, [x8, #0x18]
    4b6c: b4fff048     	cbz	x8, 0x4974 <.text+0x1974>
    4b70: f9400518     	ldr	x24, [x8, #0x8]
    4b74: b4fff018     	cbz	x24, 0x4974 <.text+0x1974>
    4b78: b9400f08     	ldr	w8, [x24, #0xc]
    4b7c: 37ffefc8     	tbnz	w8, #0x1f, 0x4974 <.text+0x1974>
    4b80: b9400b08     	ldr	w8, [x24, #0x8]
    4b84: 7100051f     	cmp	w8, #0x1
    4b88: 54ffef61     	b.ne	0x4974 <.text+0x1974>
    4b8c: f9400b06     	ldr	x6, [x24, #0x10]
    4b90: b9401b07     	ldr	w7, [x24, #0x18]
    4b94: b0ffffe8     	adrp	x8, 0x1000
    4b98: b0fffffb     	adrp	x27, 0x1000
    4b9c: 911ffd08     	add	x8, x8, #0x7ff
    4ba0: b0ffffe1     	adrp	x1, 0x1000
    4ba4: b0ffffe2     	adrp	x2, 0x1000
    4ba8: 912b037b     	add	x27, x27, #0xac0
    4bac: 91010503     	add	x3, x8, #0x41
    4bb0: 52800060     	mov	w0, #0x3                // =3
    4bb4: 52804d44     	mov	w4, #0x26a              // =618
    4bb8: 911db821     	add	x1, x1, #0x76e
    4bbc: 91283842     	add	x2, x2, #0xa0e
    4bc0: aa1b03e5     	mov	x5, x27
    4bc4: aa0303f7     	mov	x23, x3
    4bc8: 9400059e     	bl	0x6240 <__android_log_print@plt>
    4bcc: f9400729     	ldr	x9, [x25, #0x8]
    4bd0: f94007e6     	ldr	x6, [sp, #0x8]
    4bd4: f9400527     	ldr	x7, [x9, #0x8]
    4bd8: eb0600e8     	subs	x8, x7, x6
    4bdc: 54ffebe2     	b.hs	0x4958 <.text+0x1958>
    4be0: b0ffffe1     	adrp	x1, 0x1000
    4be4: b0ffffe2     	adrp	x2, 0x1000
    4be8: 528000c0     	mov	w0, #0x6                // =6
    4bec: 52804dc4     	mov	w4, #0x26e              // =622
    4bf0: 911db821     	add	x1, x1, #0x76e
    4bf4: 9101d442     	add	x2, x2, #0x75
    4bf8: aa1703e3     	mov	x3, x23
    4bfc: aa1b03e5     	mov	x5, x27
    4c00: 94000590     	bl	0x6240 <__android_log_print@plt>
    4c04: 17ffff5c     	b	0x4974 <.text+0x1974>
    4c08: 52800168     	mov	w8, #0xb                // =11
    4c0c: 6a08031f     	tst	w24, w8
    4c10: 54ffec20     	b.eq	0x4994 <.text+0x1994>
    4c14: b85f82a8     	ldur	w8, [x21, #-0x8]
    4c18: 8b1c0269     	add	x9, x19, x28
    4c1c: b9000928     	str	w8, [x9, #0x8]
    4c20: b85fc2a8     	ldur	w8, [x21, #-0x4]
    4c24: b9000d28     	str	w8, [x9, #0xc]
    4c28: 17ffff5b     	b	0x4994 <.text+0x1994>
    4c2c: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    4c30: a94657f6     	ldp	x22, x21, [sp, #0x60]
    4c34: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    4c38: a94467fa     	ldp	x26, x25, [sp, #0x40]
    4c3c: a9436ffc     	ldp	x28, x27, [sp, #0x30]
    4c40: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    4c44: 910203ff     	add	sp, sp, #0x80
    4c48: d50323bf     	autiasp
    4c4c: d65f03c0     	ret
    4c50: d503233f     	paciasp
    4c54: d101c3ff     	sub	sp, sp, #0x70
    4c58: a9017bfd     	stp	x29, x30, [sp, #0x10]
    4c5c: a9026ffc     	stp	x28, x27, [sp, #0x20]
    4c60: a90367fa     	stp	x26, x25, [sp, #0x30]
    4c64: a9045ff8     	stp	x24, x23, [sp, #0x40]
    4c68: a90557f6     	stp	x22, x21, [sp, #0x50]
    4c6c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    4c70: 910043fd     	add	x29, sp, #0x10
    4c74: b4000a20     	cbz	x0, 0x4db8 <.text+0x1db8>
    4c78: aa0103f4     	mov	x20, x1
    4c7c: b40009e1     	cbz	x1, 0x4db8 <.text+0x1db8>
    4c80: b0ffffe8     	adrp	x8, 0x1000
    4c84: 911ffd08     	add	x8, x8, #0x7ff
    4c88: b0fffff5     	adrp	x21, 0x1000
    4c8c: b0fffff7     	adrp	x23, 0x1000
    4c90: aa0003f3     	mov	x19, x0
    4c94: aa1f03f6     	mov	x22, xzr
    4c98: 91002018     	add	x24, x0, #0x8
    4c9c: 9100229a     	add	x26, x20, #0x8
    4ca0: 911dbab5     	add	x21, x21, #0x76e
    4ca4: 912626f7     	add	x23, x23, #0x989
    4ca8: 91010508     	add	x8, x8, #0x41
    4cac: f90007e8     	str	x8, [sp, #0x8]
    4cb0: 14000025     	b	0x4d44 <.text+0x1d44>
    4cb4: f900031f     	str	xzr, [x24]
    4cb8: f9400348     	ldr	x8, [x26]
    4cbc: b0ffffe2     	adrp	x2, 0x1000
    4cc0: 52800060     	mov	w0, #0x3                // =3
    4cc4: 52803b84     	mov	w4, #0x1dc              // =476
    4cc8: a9006f08     	stp	x8, x27, [x24]
    4ccc: b0ffffe8     	adrp	x8, 0x1000
    4cd0: 911ffd08     	add	x8, x8, #0x7ff
    4cd4: 9101051c     	add	x28, x8, #0x41
    4cd8: aa1503e1     	mov	x1, x21
    4cdc: 911cf042     	add	x2, x2, #0x73c
    4ce0: aa1c03e3     	mov	x3, x28
    4ce4: aa1703e5     	mov	x5, x23
    4ce8: aa1b03e6     	mov	x6, x27
    4cec: 94000555     	bl	0x6240 <__android_log_print@plt>
    4cf0: b9400668     	ldr	w8, [x19, #0x4]
    4cf4: 528001e9     	mov	w9, #0xf                // =15
    4cf8: 1ad62129     	lsl	w9, w9, w22
    4cfc: b0ffffe2     	adrp	x2, 0x1000
    4d00: 0a290108     	bic	w8, w8, w9
    4d04: 1ad62329     	lsl	w9, w25, w22
    4d08: 2a090108     	orr	w8, w8, w9
    4d0c: b9000668     	str	w8, [x19, #0x4]
    4d10: f9400306     	ldr	x6, [x24]
    4d14: 52800060     	mov	w0, #0x3                // =3
    4d18: 52803bc4     	mov	w4, #0x1de              // =478
    4d1c: aa1503e1     	mov	x1, x21
    4d20: 910f2442     	add	x2, x2, #0x3c9
    4d24: aa1c03e3     	mov	x3, x28
    4d28: aa1703e5     	mov	x5, x23
    4d2c: 94000545     	bl	0x6240 <__android_log_print@plt>
    4d30: 910012d6     	add	x22, x22, #0x4
    4d34: 91006318     	add	x24, x24, #0x18
    4d38: f10042df     	cmp	x22, #0x10
    4d3c: 9100635a     	add	x26, x26, #0x18
    4d40: 54000640     	b.eq	0x4e08 <.text+0x1e08>
    4d44: b9400668     	ldr	w8, [x19, #0x4]
    4d48: 1ad62508     	lsr	w8, w8, w22
    4d4c: 361fff28     	tbz	w8, #0x3, 0x4d30 <.text+0x1d30>
    4d50: b9400688     	ldr	w8, [x20, #0x4]
    4d54: 1ad62508     	lsr	w8, w8, w22
    4d58: 12000d19     	and	w25, w8, #0xf
    4d5c: 51001728     	sub	w8, w25, #0x5
    4d60: 7100091f     	cmp	w8, #0x2
    4d64: 54fffe68     	b.hi	0x4d30 <.text+0x1d30>
    4d68: f9400308     	ldr	x8, [x24]
    4d6c: f9400346     	ldr	x6, [x26]
    4d70: f94007e3     	ldr	x3, [sp, #0x8]
    4d74: b0ffffe2     	adrp	x2, 0x1000
    4d78: f9400107     	ldr	x7, [x8]
    4d7c: 52800060     	mov	w0, #0x3                // =3
    4d80: 52803a64     	mov	w4, #0x1d3              // =467
    4d84: aa1503e1     	mov	x1, x21
    4d88: 911e5442     	add	x2, x2, #0x795
    4d8c: aa1703e5     	mov	x5, x23
    4d90: 9400052c     	bl	0x6240 <__android_log_print@plt>
    4d94: f9400348     	ldr	x8, [x26]
    4d98: f940071b     	ldr	x27, [x24, #0x8]
    4d9c: b4000068     	cbz	x8, 0x4da8 <.text+0x1da8>
    4da0: f9400300     	ldr	x0, [x24]
    4da4: 94000577     	bl	0x6380 <TEEC_ReleaseSharedMemory@plt>
    4da8: f9400300     	ldr	x0, [x24]
    4dac: b4fff840     	cbz	x0, 0x4cb4 <.text+0x1cb4>
    4db0: 94000528     	bl	0x6250 <_ZdlPv@plt>
    4db4: 17ffffc0     	b	0x4cb4 <.text+0x1cb4>
    4db8: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    4dbc: a94557f6     	ldp	x22, x21, [sp, #0x50]
    4dc0: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    4dc4: a94367fa     	ldp	x26, x25, [sp, #0x30]
    4dc8: a9426ffc     	ldp	x28, x27, [sp, #0x20]
    4dcc: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    4dd0: b0ffffe8     	adrp	x8, 0x1000
    4dd4: 911ffd08     	add	x8, x8, #0x7ff
    4dd8: b0ffffe1     	adrp	x1, 0x1000
    4ddc: b0ffffe2     	adrp	x2, 0x1000
    4de0: b0ffffe5     	adrp	x5, 0x1000
    4de4: 911db821     	add	x1, x1, #0x76e
    4de8: 910dac42     	add	x2, x2, #0x36b
    4dec: 912624a5     	add	x5, x5, #0x989
    4df0: 91010503     	add	x3, x8, #0x41
    4df4: 52800060     	mov	w0, #0x3                // =3
    4df8: 52803964     	mov	w4, #0x1cb              // =459
    4dfc: 9101c3ff     	add	sp, sp, #0x70
    4e00: d50323bf     	autiasp
    4e04: 1400050f     	b	0x6240 <__android_log_print@plt>
    4e08: aa1303e1     	mov	x1, x19
    4e0c: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    4e10: a94557f6     	ldp	x22, x21, [sp, #0x50]
    4e14: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    4e18: a94367fa     	ldp	x26, x25, [sp, #0x30]
    4e1c: a9426ffc     	ldp	x28, x27, [sp, #0x20]
    4e20: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    4e24: b0ffffe0     	adrp	x0, 0x1000
    4e28: 912ac800     	add	x0, x0, #0xab2
    4e2c: 52800e02     	mov	w2, #0x70               // =112
    4e30: 9101c3ff     	add	sp, sp, #0x70
    4e34: d50323bf     	autiasp
    4e38: 14000001     	b	0x4e3c <.text+0x1e3c>
    4e3c: d503233f     	paciasp
    4e40: d10603ff     	sub	sp, sp, #0x180
    4e44: a9127bfd     	stp	x29, x30, [sp, #0x120]
    4e48: a9136ffc     	stp	x28, x27, [sp, #0x130]
    4e4c: a91467fa     	stp	x26, x25, [sp, #0x140]
    4e50: a9155ff8     	stp	x24, x23, [sp, #0x150]
    4e54: a91657f6     	stp	x22, x21, [sp, #0x160]
    4e58: a9174ff4     	stp	x20, x19, [sp, #0x170]
    4e5c: 910483fd     	add	x29, sp, #0x120
    4e60: d53bd056     	mrs	x22, TPIDR_EL0
    4e64: f94016c8     	ldr	x8, [x22, #0x28]
    4e68: f81f03a8     	stur	x8, [x29, #-0x10]
    4e6c: b4000b80     	cbz	x0, 0x4fdc <.text+0x1fdc>
    4e70: aa0103f3     	mov	x19, x1
    4e74: b4000b41     	cbz	x1, 0x4fdc <.text+0x1fdc>
    4e78: b0ffffe8     	adrp	x8, 0x1000
    4e7c: 911ffd08     	add	x8, x8, #0x7ff
    4e80: 2a0203f5     	mov	w21, w2
    4e84: b0ffffe1     	adrp	x1, 0x1000
    4e88: b0ffffe2     	adrp	x2, 0x1000
    4e8c: b0ffffe5     	adrp	x5, 0x1000
    4e90: 91010514     	add	x20, x8, #0x41
    4e94: aa0003e6     	mov	x6, x0
    4e98: 6f00e400     	movi	v0.2d, #0000000000000000
    4e9c: 911db821     	add	x1, x1, #0x76e
    4ea0: 91172842     	add	x2, x2, #0x5ca
    4ea4: 912374a5     	add	x5, x5, #0x8dd
    4ea8: 52800060     	mov	w0, #0x3                // =3
    4eac: 528005a4     	mov	w4, #0x2d               // =45
    4eb0: aa1403e3     	mov	x3, x20
    4eb4: 2a1503e7     	mov	w7, w21
    4eb8: ad0783e0     	stp	q0, q0, [sp, #0xf0]
    4ebc: ad0683e0     	stp	q0, q0, [sp, #0xd0]
    4ec0: ad0583e0     	stp	q0, q0, [sp, #0xb0]
    4ec4: ad0483e0     	stp	q0, q0, [sp, #0x90]
    4ec8: ad0383e0     	stp	q0, q0, [sp, #0x70]
    4ecc: ad0283e0     	stp	q0, q0, [sp, #0x50]
    4ed0: ad0183e0     	stp	q0, q0, [sp, #0x30]
    4ed4: ad0083e0     	stp	q0, q0, [sp, #0x10]
    4ed8: f90003f3     	str	x19, [sp]
    4edc: 940004d9     	bl	0x6240 <__android_log_print@plt>
    4ee0: 340007f5     	cbz	w21, 0x4fdc <.text+0x1fdc>
    4ee4: f90007f6     	str	x22, [sp, #0x8]
    4ee8: 2a1503fc     	mov	w28, w21
    4eec: b0fffff5     	adrp	x21, 0x1000
    4ef0: b0fffff6     	adrp	x22, 0x1000
    4ef4: b0fffff7     	adrp	x23, 0x1000
    4ef8: b0fffff8     	adrp	x24, 0x1000
    4efc: 2a1f03fa     	mov	w26, wzr
    4f00: 910043fb     	add	x27, sp, #0x10
    4f04: 910fb2b5     	add	x21, x21, #0x3ec
    4f08: 911dbad6     	add	x22, x22, #0x76e
    4f0c: 911af6f7     	add	x23, x23, #0x6bd
    4f10: 91237718     	add	x24, x24, #0x8dd
    4f14: 1400000d     	b	0x4f48 <.text+0x1f48>
    4f18: 910043e6     	add	x6, sp, #0x10
    4f1c: 52800060     	mov	w0, #0x3                // =3
    4f20: 52800684     	mov	w4, #0x34               // =52
    4f24: aa1603e1     	mov	x1, x22
    4f28: aa1703e2     	mov	x2, x23
    4f2c: aa1403e3     	mov	x3, x20
    4f30: aa1803e5     	mov	x5, x24
    4f34: 940004c3     	bl	0x6240 <__android_log_print@plt>
    4f38: 2a1f03fa     	mov	w26, wzr
    4f3c: f100079c     	subs	x28, x28, #0x1
    4f40: 91000673     	add	x19, x19, #0x1
    4f44: 540002a0     	b.eq	0x4f98 <.text+0x1f98>
    4f48: 2a1a03e8     	mov	w8, w26
    4f4c: 8b3a4508     	add	x8, x8, w26, uxtw #1
    4f50: eb4883ff     	cmp	xzr, x8, lsr #32
    4f54: 54000621     	b.ne	0x5018 <.text+0x2018>
    4f58: 7104051f     	cmp	w8, #0x101
    4f5c: 540005a2     	b.hs	0x5010 <.text+0x2010>
    4f60: 39400264     	ldrb	w4, [x19]
    4f64: 8b284379     	add	x25, x27, w8, uxtw
    4f68: 92800001     	mov	x1, #-0x1               // =-1
    4f6c: 52800082     	mov	w2, #0x4                // =4
    4f70: aa1903e0     	mov	x0, x25
    4f74: aa1503e3     	mov	x3, x21
    4f78: 97fffc20     	bl	0x3ff8 <.text+0xff8>
    4f7c: 71003f5f     	cmp	w26, #0xf
    4f80: 39000f3f     	strb	wzr, [x25, #0x3]
    4f84: 54fffca0     	b.eq	0x4f18 <.text+0x1f18>
    4f88: 3100075a     	adds	w26, w26, #0x1
    4f8c: 54fffd83     	b.lo	0x4f3c <.text+0x1f3c>
    4f90: 2a1f03e0     	mov	w0, wzr
    4f94: 940004a3     	bl	0x6220 <abort@plt>
    4f98: f94007f6     	ldr	x22, [sp, #0x8]
    4f9c: 51000748     	sub	w8, w26, #0x1
    4fa0: 7100391f     	cmp	w8, #0xe
    4fa4: b0ffffe8     	adrp	x8, 0x1000
    4fa8: 911ffd08     	add	x8, x8, #0x7ff
    4fac: 54000188     	b.hi	0x4fdc <.text+0x1fdc>
    4fb0: b0ffffe1     	adrp	x1, 0x1000
    4fb4: b0ffffe2     	adrp	x2, 0x1000
    4fb8: b0ffffe5     	adrp	x5, 0x1000
    4fbc: 91010503     	add	x3, x8, #0x41
    4fc0: 911db821     	add	x1, x1, #0x76e
    4fc4: 911af442     	add	x2, x2, #0x6bd
    4fc8: 912374a5     	add	x5, x5, #0x8dd
    4fcc: 910043e6     	add	x6, sp, #0x10
    4fd0: 52800060     	mov	w0, #0x3                // =3
    4fd4: 52800764     	mov	w4, #0x3b               // =59
    4fd8: 9400049a     	bl	0x6240 <__android_log_print@plt>
    4fdc: f94016c8     	ldr	x8, [x22, #0x28]
    4fe0: f85f03a9     	ldur	x9, [x29, #-0x10]
    4fe4: eb09011f     	cmp	x8, x9
    4fe8: 540001c1     	b.ne	0x5020 <.text+0x2020>
    4fec: a9574ff4     	ldp	x20, x19, [sp, #0x170]
    4ff0: a95657f6     	ldp	x22, x21, [sp, #0x160]
    4ff4: a9555ff8     	ldp	x24, x23, [sp, #0x150]
    4ff8: a95467fa     	ldp	x26, x25, [sp, #0x140]
    4ffc: a9536ffc     	ldp	x28, x27, [sp, #0x130]
    5000: a9527bfd     	ldp	x29, x30, [sp, #0x120]
    5004: 910603ff     	add	sp, sp, #0x180
    5008: d50323bf     	autiasp
    500c: d65f03c0     	ret
    5010: 52800240     	mov	w0, #0x12               // =18
    5014: 94000483     	bl	0x6220 <abort@plt>
    5018: 52800180     	mov	w0, #0xc                // =12
    501c: 94000481     	bl	0x6220 <abort@plt>
    5020: 940004c0     	bl	0x6320 <__stack_chk_fail@plt>
    5024: d503233f     	paciasp
    5028: d10183ff     	sub	sp, sp, #0x60
    502c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    5030: f9001bf7     	str	x23, [sp, #0x30]
    5034: a90457f6     	stp	x22, x21, [sp, #0x40]
    5038: a9054ff4     	stp	x20, x19, [sp, #0x50]
    503c: 910083fd     	add	x29, sp, #0x20
    5040: d53bd056     	mrs	x22, TPIDR_EL0
    5044: f94016c8     	ldr	x8, [x22, #0x28]
    5048: f81f83a8     	stur	x8, [x29, #-0x8]
    504c: f9400017     	ldr	x23, [x0]
    5050: a9007fff     	stp	xzr, xzr, [sp]
    5054: b4001157     	cbz	x23, 0x527c <.text+0x227c>
    5058: f94006f3     	ldr	x19, [x23, #0x8]
    505c: b4001113     	cbz	x19, 0x527c <.text+0x227c>
    5060: f9400a74     	ldr	x20, [x19, #0x10]
    5064: b40010d4     	cbz	x20, 0x527c <.text+0x227c>
    5068: b9400a68     	ldr	w8, [x19, #0x8]
    506c: d28e5040     	mov	x0, #0x7282             // =29314
    5070: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5074: f2d31320     	movk	x0, #0x9899, lsl #32
    5078: b90013e8     	str	w8, [sp, #0x10]
    507c: f9400281     	ldr	x1, [x20]
    5080: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5084: 94000487     	bl	0x62a0 <__cfi_slowpath@plt>
    5088: aa1403e0     	mov	x0, x20
    508c: 94000495     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    5090: 36000700     	tbz	w0, #0x0, 0x5170 <.text+0x2170>
    5094: f9400a74     	ldr	x20, [x19, #0x10]
    5098: d28e5040     	mov	x0, #0x7282             // =29314
    509c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    50a0: f2d31320     	movk	x0, #0x9899, lsl #32
    50a4: f9400281     	ldr	x1, [x20]
    50a8: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    50ac: 9400047d     	bl	0x62a0 <__cfi_slowpath@plt>
    50b0: 910043e1     	add	x1, sp, #0x10
    50b4: 910003e3     	mov	x3, sp
    50b8: 52800082     	mov	w2, #0x4                // =4
    50bc: 52800204     	mov	w4, #0x10               // =16
    50c0: aa1403e0     	mov	x0, x20
    50c4: 940004b3     	bl	0x6390 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj@plt>
    50c8: 340004e0     	cbz	w0, 0x5164 <.text+0x2164>
    50cc: f9400a75     	ldr	x21, [x19, #0x10]
    50d0: 2a0003f4     	mov	w20, w0
    50d4: d28e5040     	mov	x0, #0x7282             // =29314
    50d8: f2a09de0     	movk	x0, #0x4ef, lsl #16
    50dc: f94002a1     	ldr	x1, [x21]
    50e0: f2d31320     	movk	x0, #0x9899, lsl #32
    50e4: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    50e8: 9400046e     	bl	0x62a0 <__cfi_slowpath@plt>
    50ec: aa1503e0     	mov	x0, x21
    50f0: 9400047c     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    50f4: 370001a0     	tbnz	w0, #0x0, 0x5128 <.text+0x2128>
    50f8: 90ffffe8     	adrp	x8, 0x1000
    50fc: 911ffd08     	add	x8, x8, #0x7ff
    5100: 90ffffe1     	adrp	x1, 0x1000
    5104: 90ffffe2     	adrp	x2, 0x1000
    5108: 90ffffe5     	adrp	x5, 0x1000
    510c: 91010503     	add	x3, x8, #0x41
    5110: 911db821     	add	x1, x1, #0x76e
    5114: 91190842     	add	x2, x2, #0x642
    5118: 911364a5     	add	x5, x5, #0x4d9
    511c: 528000c0     	mov	w0, #0x6                // =6
    5120: 52808044     	mov	w4, #0x402              // =1026
    5124: 94000447     	bl	0x6240 <__android_log_print@plt>
    5128: 9400049e     	bl	0x63a0 <__errno@plt>
    512c: b9400007     	ldr	w7, [x0]
    5130: 90ffffe8     	adrp	x8, 0x1000
    5134: 911ffd08     	add	x8, x8, #0x7ff
    5138: 90ffffe1     	adrp	x1, 0x1000
    513c: 90ffffe2     	adrp	x2, 0x1000
    5140: 90ffffe5     	adrp	x5, 0x1000
    5144: 911db821     	add	x1, x1, #0x76e
    5148: 911f0c42     	add	x2, x2, #0x7c3
    514c: 911364a5     	add	x5, x5, #0x4d9
    5150: 91010503     	add	x3, x8, #0x41
    5154: 528000c0     	mov	w0, #0x6                // =6
    5158: 52808064     	mov	w4, #0x403              // =1027
    515c: 2a1403e6     	mov	w6, w20
    5160: 94000438     	bl	0x6240 <__android_log_print@plt>
    5164: f9400a74     	ldr	x20, [x19, #0x10]
    5168: b5000214     	cbnz	x20, 0x51a8 <.text+0x21a8>
    516c: 1400003f     	b	0x5268 <.text+0x2268>
    5170: 90ffffe8     	adrp	x8, 0x1000
    5174: 911ffd08     	add	x8, x8, #0x7ff
    5178: 90ffffe1     	adrp	x1, 0x1000
    517c: 90ffffe2     	adrp	x2, 0x1000
    5180: 90ffffe5     	adrp	x5, 0x1000
    5184: 91010503     	add	x3, x8, #0x41
    5188: 911db821     	add	x1, x1, #0x76e
    518c: 91190842     	add	x2, x2, #0x642
    5190: 911364a5     	add	x5, x5, #0x4d9
    5194: 528000c0     	mov	w0, #0x6                // =6
    5198: 528080c4     	mov	w4, #0x406              // =1030
    519c: 94000429     	bl	0x6240 <__android_log_print@plt>
    51a0: f9400a74     	ldr	x20, [x19, #0x10]
    51a4: b4000634     	cbz	x20, 0x5268 <.text+0x2268>
    51a8: f9400281     	ldr	x1, [x20]
    51ac: d28e5040     	mov	x0, #0x7282             // =29314
    51b0: f2a09de0     	movk	x0, #0x4ef, lsl #16
    51b4: f2d31320     	movk	x0, #0x9899, lsl #32
    51b8: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    51bc: 94000439     	bl	0x62a0 <__cfi_slowpath@plt>
    51c0: aa1403e0     	mov	x0, x20
    51c4: 9400044b     	bl	0x62f0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>
    51c8: f9400a74     	ldr	x20, [x19, #0x10]
    51cc: f9000a7f     	str	xzr, [x19, #0x10]
    51d0: b40004d4     	cbz	x20, 0x5268 <.text+0x2268>
    51d4: f9400295     	ldr	x21, [x20]
    51d8: d28e5040     	mov	x0, #0x7282             // =29314
    51dc: f2a09de0     	movk	x0, #0x4ef, lsl #16
    51e0: f2d31320     	movk	x0, #0x9899, lsl #32
    51e4: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    51e8: aa1503e1     	mov	x1, x21
    51ec: 9400042d     	bl	0x62a0 <__cfi_slowpath@plt>
    51f0: f94006a8     	ldr	x8, [x21, #0x8]
    51f4: aa1403e0     	mov	x0, x20
    51f8: d63f0100     	blr	x8
    51fc: f9400a74     	ldr	x20, [x19, #0x10]
    5200: f9000a7f     	str	xzr, [x19, #0x10]
    5204: b4000354     	cbz	x20, 0x526c <.text+0x226c>
    5208: f9400295     	ldr	x21, [x20]
    520c: d28e5040     	mov	x0, #0x7282             // =29314
    5210: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5214: f2d31320     	movk	x0, #0x9899, lsl #32
    5218: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    521c: aa1503e1     	mov	x1, x21
    5220: 94000420     	bl	0x62a0 <__cfi_slowpath@plt>
    5224: f94006a8     	ldr	x8, [x21, #0x8]
    5228: aa1403e0     	mov	x0, x20
    522c: d63f0100     	blr	x8
    5230: f9400a74     	ldr	x20, [x19, #0x10]
    5234: f9000a7f     	str	xzr, [x19, #0x10]
    5238: b40001d4     	cbz	x20, 0x5270 <.text+0x2270>
    523c: f9400295     	ldr	x21, [x20]
    5240: d28e5040     	mov	x0, #0x7282             // =29314
    5244: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5248: f2d31320     	movk	x0, #0x9899, lsl #32
    524c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5250: aa1503e1     	mov	x1, x21
    5254: 94000413     	bl	0x62a0 <__cfi_slowpath@plt>
    5258: f94006a8     	ldr	x8, [x21, #0x8]
    525c: aa1403e0     	mov	x0, x20
    5260: d63f0100     	blr	x8
    5264: 14000003     	b	0x5270 <.text+0x2270>
    5268: f9000a7f     	str	xzr, [x19, #0x10]
    526c: f9000a7f     	str	xzr, [x19, #0x10]
    5270: aa1303e0     	mov	x0, x19
    5274: 940003f7     	bl	0x6250 <_ZdlPv@plt>
    5278: f90006ff     	str	xzr, [x23, #0x8]
    527c: f94016c8     	ldr	x8, [x22, #0x28]
    5280: f85f83a9     	ldur	x9, [x29, #-0x8]
    5284: eb09011f     	cmp	x8, x9
    5288: 54000101     	b.ne	0x52a8 <.text+0x22a8>
    528c: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    5290: a94457f6     	ldp	x22, x21, [sp, #0x40]
    5294: f9401bf7     	ldr	x23, [sp, #0x30]
    5298: a9427bfd     	ldp	x29, x30, [sp, #0x20]
    529c: 910183ff     	add	sp, sp, #0x60
    52a0: d50323bf     	autiasp
    52a4: d65f03c0     	ret
    52a8: 9400041e     	bl	0x6320 <__stack_chk_fail@plt>
    52ac: d503233f     	paciasp
    52b0: a9ba7bfd     	stp	x29, x30, [sp, #-0x60]!
    52b4: f9000bfc     	str	x28, [sp, #0x10]
    52b8: a90267fa     	stp	x26, x25, [sp, #0x20]
    52bc: a9035ff8     	stp	x24, x23, [sp, #0x30]
    52c0: a90457f6     	stp	x22, x21, [sp, #0x40]
    52c4: a9054ff4     	stp	x20, x19, [sp, #0x50]
    52c8: 910003fd     	mov	x29, sp
    52cc: d10703ff     	sub	sp, sp, #0x1c0
    52d0: d53bd058     	mrs	x24, TPIDR_EL0
    52d4: f9401708     	ldr	x8, [x24, #0x28]
    52d8: 910243f9     	add	x25, sp, #0x90
    52dc: 6f00e400     	movi	v0.2d, #0000000000000000
    52e0: aa0303f4     	mov	x20, x3
    52e4: f81f83a8     	stur	x8, [x29, #-0x8]
    52e8: 90ffffe8     	adrp	x8, 0x1000
    52ec: 912c3108     	add	x8, x8, #0xb0c
    52f0: 3c8fc320     	stur	q0, [x25, #0xfc]
    52f4: ad3d83a0     	stp	q0, q0, [x29, #-0x50]
    52f8: ad3c83a0     	stp	q0, q0, [x29, #-0x70]
    52fc: 3c8ac320     	stur	q0, [x25, #0xac]
    5300: ad3b03a0     	stp	q0, q0, [x29, #-0xa0]
    5304: ad3a03a0     	stp	q0, q0, [x29, #-0xc0]
    5308: 3c9303a0     	stur	q0, [x29, #-0xd0]
    530c: 3c84c320     	stur	q0, [x25, #0x4c]
    5310: ad0603e0     	stp	q0, q0, [sp, #0xc0]
    5314: ad0503e0     	stp	q0, q0, [sp, #0xa0]
    5318: ad0403e0     	stp	q0, q0, [sp, #0x80]
    531c: ad0303e0     	stp	q0, q0, [sp, #0x60]
    5320: ad0203e0     	stp	q0, q0, [sp, #0x40]
    5324: ad0103e0     	stp	q0, q0, [sp, #0x20]
    5328: ad400500     	ldp	q0, q1, [x8]
    532c: aa0203f3     	mov	x19, x2
    5330: aa0003f6     	mov	x22, x0
    5334: a93effbf     	stp	xzr, xzr, [x29, #-0x18]
    5338: ad0007e0     	stp	q0, q1, [sp]
    533c: b4000063     	cbz	x3, 0x5348 <.text+0x2348>
    5340: 52800048     	mov	w8, #0x2                // =2
    5344: b9000288     	str	w8, [x20]
    5348: b4000416     	cbz	x22, 0x53c8 <.text+0x23c8>
    534c: f94002c8     	ldr	x8, [x22]
    5350: b40003c8     	cbz	x8, 0x53c8 <.text+0x23c8>
    5354: f940051a     	ldr	x26, [x8, #0x8]
    5358: b400039a     	cbz	x26, 0x53c8 <.text+0x23c8>
    535c: f9400b48     	ldr	x8, [x26, #0x10]
    5360: b40006a8     	cbz	x8, 0x5434 <.text+0x2434>
    5364: b9400b48     	ldr	w8, [x26, #0x8]
    5368: 910083e2     	add	x2, sp, #0x20
    536c: 293207a8     	stp	w8, w1, [x29, #-0x70]
    5370: f9400340     	ldr	x0, [x26]
    5374: aa1303e1     	mov	x1, x19
    5378: 97fffb79     	bl	0x415c <.text+0x115c>
    537c: 34000780     	cbz	w0, 0x546c <.text+0x246c>
    5380: 90ffffe8     	adrp	x8, 0x1000
    5384: 911ffd08     	add	x8, x8, #0x7ff
    5388: 90ffffe1     	adrp	x1, 0x1000
    538c: 90ffffe2     	adrp	x2, 0x1000
    5390: 90ffffe5     	adrp	x5, 0x1000
    5394: 2a0003f5     	mov	w21, w0
    5398: 911db821     	add	x1, x1, #0x76e
    539c: 912a0042     	add	x2, x2, #0xa80
    53a0: 911c48a5     	add	x5, x5, #0x712
    53a4: 91010503     	add	x3, x8, #0x41
    53a8: 528000c0     	mov	w0, #0x6                // =6
    53ac: 52808fc4     	mov	w4, #0x47e              // =1150
    53b0: 2a1503e6     	mov	w6, w21
    53b4: 940003a3     	bl	0x6240 <__android_log_print@plt>
    53b8: 910083e1     	add	x1, sp, #0x20
    53bc: aa1303e0     	mov	x0, x19
    53c0: 97fffe24     	bl	0x4c50 <.text+0x1c50>
    53c4: 1400000e     	b	0x53fc <.text+0x23fc>
    53c8: 90ffffe8     	adrp	x8, 0x1000
    53cc: 911ffd08     	add	x8, x8, #0x7ff
    53d0: 90ffffe1     	adrp	x1, 0x1000
    53d4: 90ffffe2     	adrp	x2, 0x1000
    53d8: 90ffffe5     	adrp	x5, 0x1000
    53dc: 911db821     	add	x1, x1, #0x76e
    53e0: 910c1042     	add	x2, x2, #0x304
    53e4: 911c48a5     	add	x5, x5, #0x712
    53e8: 91010503     	add	x3, x8, #0x41
    53ec: 528000c0     	mov	w0, #0x6                // =6
    53f0: 52808e24     	mov	w4, #0x471              // =1137
    53f4: 94000393     	bl	0x6240 <__android_log_print@plt>
    53f8: 129fff35     	mov	w21, #-0xfffa           // =-65530
    53fc: f9401708     	ldr	x8, [x24, #0x28]
    5400: f85f83a9     	ldur	x9, [x29, #-0x8]
    5404: eb09011f     	cmp	x8, x9
    5408: 54001621     	b.ne	0x56cc <.text+0x26cc>
    540c: 2a1503e0     	mov	w0, w21
    5410: 910703ff     	add	sp, sp, #0x1c0
    5414: a9454ff4     	ldp	x20, x19, [sp, #0x50]
    5418: a94457f6     	ldp	x22, x21, [sp, #0x40]
    541c: a9435ff8     	ldp	x24, x23, [sp, #0x30]
    5420: a94267fa     	ldp	x26, x25, [sp, #0x20]
    5424: f9400bfc     	ldr	x28, [sp, #0x10]
    5428: a8c67bfd     	ldp	x29, x30, [sp], #0x60
    542c: d50323bf     	autiasp
    5430: d65f03c0     	ret
    5434: 90ffffe8     	adrp	x8, 0x1000
    5438: 911ffd08     	add	x8, x8, #0x7ff
    543c: 90ffffe1     	adrp	x1, 0x1000
    5440: 90ffffe2     	adrp	x2, 0x1000
    5444: 90ffffe5     	adrp	x5, 0x1000
    5448: 911db821     	add	x1, x1, #0x76e
    544c: 91095842     	add	x2, x2, #0x256
    5450: 911c48a5     	add	x5, x5, #0x712
    5454: 91010503     	add	x3, x8, #0x41
    5458: 528000c0     	mov	w0, #0x6                // =6
    545c: 52808ea4     	mov	w4, #0x475              // =1141
    5460: 94000378     	bl	0x6240 <__android_log_print@plt>
    5464: 52bffff5     	mov	w21, #-0x10000          // =-65536
    5468: 17ffffe5     	b	0x53fc <.text+0x23fc>
    546c: b4000613     	cbz	x19, 0x552c <.text+0x252c>
    5470: 90ffffe8     	adrp	x8, 0x1000
    5474: 911ffd08     	add	x8, x8, #0x7ff
    5478: 90ffffe1     	adrp	x1, 0x1000
    547c: 90ffffe2     	adrp	x2, 0x1000
    5480: 90ffffe5     	adrp	x5, 0x1000
    5484: 91010517     	add	x23, x8, #0x41
    5488: 911db821     	add	x1, x1, #0x76e
    548c: 9119d442     	add	x2, x2, #0x675
    5490: 911c48a5     	add	x5, x5, #0x712
    5494: 52800060     	mov	w0, #0x3                // =3
    5498: 52809064     	mov	w4, #0x483              // =1155
    549c: aa1703e3     	mov	x3, x23
    54a0: 94000368     	bl	0x6240 <__android_log_print@plt>
    54a4: f9003676     	str	x22, [x19, #0x68]
    54a8: d101c3b6     	sub	x22, x29, #0x70
    54ac: b27e06c2     	orr	x2, x22, #0xc
    54b0: d10063a1     	sub	x1, x29, #0x18
    54b4: 910003e3     	mov	x3, sp
    54b8: aa1303e0     	mov	x0, x19
    54bc: 97fffbc4     	bl	0x43cc <.text+0x13cc>
    54c0: 34000180     	cbz	w0, 0x54f0 <.text+0x24f0>
    54c4: 90ffffe1     	adrp	x1, 0x1000
    54c8: 90ffffe2     	adrp	x2, 0x1000
    54cc: 90ffffe5     	adrp	x5, 0x1000
    54d0: 2a0003f5     	mov	w21, w0
    54d4: 911db821     	add	x1, x1, #0x76e
    54d8: 91119842     	add	x2, x2, #0x466
    54dc: 911c48a5     	add	x5, x5, #0x712
    54e0: 528000c0     	mov	w0, #0x6                // =6
    54e4: 52809104     	mov	w4, #0x488              // =1160
    54e8: aa1703e3     	mov	x3, x23
    54ec: 17ffffb1     	b	0x53b0 <.text+0x23b0>
    54f0: b27d02c1     	orr	x1, x22, #0x8
    54f4: aa1303e0     	mov	x0, x19
    54f8: 97fffc77     	bl	0x46d4 <.text+0x16d4>
    54fc: b9400666     	ldr	w6, [x19, #0x4]
    5500: b85983a7     	ldur	w7, [x29, #-0x68]
    5504: 90ffffe1     	adrp	x1, 0x1000
    5508: 90ffffe2     	adrp	x2, 0x1000
    550c: 90ffffe5     	adrp	x5, 0x1000
    5510: 911db821     	add	x1, x1, #0x76e
    5514: 9100c042     	add	x2, x2, #0x30
    5518: 911c48a5     	add	x5, x5, #0x712
    551c: 52800060     	mov	w0, #0x3                // =3
    5520: 528091c4     	mov	w4, #0x48e              // =1166
    5524: aa1703e3     	mov	x3, x23
    5528: 94000346     	bl	0x6240 <__android_log_print@plt>
    552c: 3cde83a0     	ldur	q0, [x29, #-0x18]
    5530: ad7d0ba1     	ldp	q1, q2, [x29, #-0x60]
    5534: 3cdc03a3     	ldur	q3, [x29, #-0x40]
    5538: 3ccfc324     	ldur	q4, [x25, #0xfc]
    553c: 3cd903a5     	ldur	q5, [x29, #-0x70]
    5540: ad3a8ba1     	stp	q1, q2, [x29, #-0xb0]
    5544: 3c9703a3     	stur	q3, [x29, #-0x90]
    5548: d28e5040     	mov	x0, #0x7282             // =29314
    554c: ad3997a0     	stp	q0, q5, [x29, #-0xd0]
    5550: 3c8ac324     	stur	q4, [x25, #0xac]
    5554: f9400b55     	ldr	x21, [x26, #0x10]
    5558: f2a09de0     	movk	x0, #0x4ef, lsl #16
    555c: f2d31320     	movk	x0, #0x9899, lsl #32
    5560: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5564: f94002a1     	ldr	x1, [x21]
    5568: 9400034e     	bl	0x62a0 <__cfi_slowpath@plt>
    556c: aa1503e0     	mov	x0, x21
    5570: 9400035c     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    5574: 36000700     	tbz	w0, #0x0, 0x5654 <.text+0x2654>
    5578: f9400b55     	ldr	x21, [x26, #0x10]
    557c: d28e5040     	mov	x0, #0x7282             // =29314
    5580: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5584: f2d31320     	movk	x0, #0x9899, lsl #32
    5588: f94002a1     	ldr	x1, [x21]
    558c: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5590: 94000344     	bl	0x62a0 <__cfi_slowpath@plt>
    5594: d10343a1     	sub	x1, x29, #0xd0
    5598: 910243e3     	add	x3, sp, #0x90
    559c: 910003e5     	mov	x5, sp
    55a0: 52800b82     	mov	w2, #0x5c               // =92
    55a4: 52800b84     	mov	w4, #0x5c               // =92
    55a8: aa1503e0     	mov	x0, x21
    55ac: 94000381     	bl	0x63b0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info@plt>
    55b0: 340006e0     	cbz	w0, 0x568c <.text+0x268c>
    55b4: f9400b54     	ldr	x20, [x26, #0x10]
    55b8: 2a0003f5     	mov	w21, w0
    55bc: d28e5040     	mov	x0, #0x7282             // =29314
    55c0: f2a09de0     	movk	x0, #0x4ef, lsl #16
    55c4: f9400281     	ldr	x1, [x20]
    55c8: f2d31320     	movk	x0, #0x9899, lsl #32
    55cc: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    55d0: 94000334     	bl	0x62a0 <__cfi_slowpath@plt>
    55d4: aa1403e0     	mov	x0, x20
    55d8: 94000342     	bl	0x62e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>
    55dc: 370001c0     	tbnz	w0, #0x0, 0x5614 <.text+0x2614>
    55e0: 90ffffe8     	adrp	x8, 0x1000
    55e4: 911ffd08     	add	x8, x8, #0x7ff
    55e8: 90ffffe1     	adrp	x1, 0x1000
    55ec: 90ffffe2     	adrp	x2, 0x1000
    55f0: 90ffffe5     	adrp	x5, 0x1000
    55f4: 911db821     	add	x1, x1, #0x76e
    55f8: 91190842     	add	x2, x2, #0x642
    55fc: 911c48a5     	add	x5, x5, #0x712
    5600: 91010503     	add	x3, x8, #0x41
    5604: 528000c0     	mov	w0, #0x6                // =6
    5608: 528094a4     	mov	w4, #0x4a5              // =1189
    560c: 9400030d     	bl	0x6240 <__android_log_print@plt>
    5610: 129ffe35     	mov	w21, #-0xfff2           // =-65522
    5614: 94000363     	bl	0x63a0 <__errno@plt>
    5618: b9400007     	ldr	w7, [x0]
    561c: 90ffffe8     	adrp	x8, 0x1000
    5620: 911ffd08     	add	x8, x8, #0x7ff
    5624: 90ffffe1     	adrp	x1, 0x1000
    5628: 90ffffe2     	adrp	x2, 0x1000
    562c: 90ffffe5     	adrp	x5, 0x1000
    5630: 911db821     	add	x1, x1, #0x76e
    5634: 9124d042     	add	x2, x2, #0x934
    5638: 911c48a5     	add	x5, x5, #0x712
    563c: 91010503     	add	x3, x8, #0x41
    5640: 528000c0     	mov	w0, #0x6                // =6
    5644: 52809504     	mov	w4, #0x4a8              // =1192
    5648: 2a1503e6     	mov	w6, w21
    564c: 940002fd     	bl	0x6240 <__android_log_print@plt>
    5650: 17ffff5a     	b	0x53b8 <.text+0x23b8>
    5654: 90ffffe8     	adrp	x8, 0x1000
    5658: 911ffd08     	add	x8, x8, #0x7ff
    565c: 90ffffe1     	adrp	x1, 0x1000
    5660: 90ffffe2     	adrp	x2, 0x1000
    5664: 90ffffe5     	adrp	x5, 0x1000
    5668: 911db821     	add	x1, x1, #0x76e
    566c: 91190842     	add	x2, x2, #0x642
    5670: 911c48a5     	add	x5, x5, #0x712
    5674: 91010503     	add	x3, x8, #0x41
    5678: 528000c0     	mov	w0, #0x6                // =6
    567c: 52809364     	mov	w4, #0x49b              // =1179
    5680: 940002f0     	bl	0x6240 <__android_log_print@plt>
    5684: 129ffe35     	mov	w21, #-0xfff2           // =-65522
    5688: 17ffff4c     	b	0x53b8 <.text+0x23b8>
    568c: ad4587e0     	ldp	q0, q1, [sp, #0xb0]
    5690: 3cc3c322     	ldur	q2, [x25, #0x3c]
    5694: ad448fe4     	ldp	q4, q3, [sp, #0x90]
    5698: b940e7f5     	ldr	w21, [sp, #0xe4]
    569c: ad3d87a0     	stp	q0, q1, [x29, #-0x50]
    56a0: 3c8fc322     	stur	q2, [x25, #0xfc]
    56a4: ad3c8fa4     	stp	q4, q3, [x29, #-0x70]
    56a8: b4000074     	cbz	x20, 0x56b4 <.text+0x26b4>
    56ac: b940ebe8     	ldr	w8, [sp, #0xe8]
    56b0: b9000288     	str	w8, [x20]
    56b4: b4ffe833     	cbz	x19, 0x53b8 <.text+0x23b8>
    56b8: d101c3a8     	sub	x8, x29, #0x70
    56bc: b27e0501     	orr	x1, x8, #0xc
    56c0: aa1303e0     	mov	x0, x19
    56c4: 97fffc8b     	bl	0x48f0 <.text+0x18f0>
    56c8: 17ffff3c     	b	0x53b8 <.text+0x23b8>
    56cc: 94000315     	bl	0x6320 <__stack_chk_fail@plt>
    56d0: d503233f     	paciasp
    56d4: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    56d8: a9014ff4     	stp	x20, x19, [sp, #0x10]
    56dc: 910003fd     	mov	x29, sp
    56e0: f9403408     	ldr	x8, [x0, #0x68]
    56e4: b4000288     	cbz	x8, 0x5734 <.text+0x2734>
    56e8: f9400108     	ldr	x8, [x8]
    56ec: b4000248     	cbz	x8, 0x5734 <.text+0x2734>
    56f0: f9400508     	ldr	x8, [x8, #0x8]
    56f4: b4000208     	cbz	x8, 0x5734 <.text+0x2734>
    56f8: f9400913     	ldr	x19, [x8, #0x10]
    56fc: b40003b3     	cbz	x19, 0x5770 <.text+0x2770>
    5700: f9400261     	ldr	x1, [x19]
    5704: d28e5040     	mov	x0, #0x7282             // =29314
    5708: b9400914     	ldr	w20, [x8, #0x8]
    570c: f2a09de0     	movk	x0, #0x4ef, lsl #16
    5710: f2d31320     	movk	x0, #0x9899, lsl #32
    5714: f2eeb2a0     	movk	x0, #0x7595, lsl #48
    5718: 940002e2     	bl	0x62a0 <__cfi_slowpath@plt>
    571c: aa1303e0     	mov	x0, x19
    5720: 2a1403e1     	mov	w1, w20
    5724: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    5728: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    572c: d50323bf     	autiasp
    5730: 14000324     	b	0x63c0 <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj@plt>
    5734: 90ffffe8     	adrp	x8, 0x1000
    5738: 911ffd08     	add	x8, x8, #0x7ff
    573c: 90ffffe1     	adrp	x1, 0x1000
    5740: 90ffffe2     	adrp	x2, 0x1000
    5744: 90ffffe5     	adrp	x5, 0x1000
    5748: 911db821     	add	x1, x1, #0x76e
    574c: 9117a842     	add	x2, x2, #0x5ea
    5750: 9113c0a5     	add	x5, x5, #0x4f0
    5754: 91010503     	add	x3, x8, #0x41
    5758: 528000c0     	mov	w0, #0x6                // =6
    575c: 52809d64     	mov	w4, #0x4eb              // =1259
    5760: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    5764: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    5768: d50323bf     	autiasp
    576c: 140002b5     	b	0x6240 <__android_log_print@plt>
    5770: 90ffffe8     	adrp	x8, 0x1000
    5774: 911ffd08     	add	x8, x8, #0x7ff
    5778: 90ffffe1     	adrp	x1, 0x1000
    577c: 90ffffe2     	adrp	x2, 0x1000
    5780: 90ffffe5     	adrp	x5, 0x1000
    5784: 911db821     	add	x1, x1, #0x76e
    5788: 912b9442     	add	x2, x2, #0xae5
    578c: 9113c0a5     	add	x5, x5, #0x4f0
    5790: 91010503     	add	x3, x8, #0x41
    5794: 528000c0     	mov	w0, #0x6                // =6
    5798: 52809e44     	mov	w4, #0x4f2              // =1266
    579c: 17fffff1     	b	0x5760 <.text+0x2760>
		...

0000000000006000 <__cfi_check>:
    6000: d503245f     	bti	c
    6004: d285b508     	mov	x8, #0x2da8             // =11688
    6008: f2aef1c8     	movk	x8, #0x778e, lsl #16
    600c: f2cd64c8     	movk	x8, #0x6b26, lsl #32
    6010: f2eac688     	movk	x8, #0x5634, lsl #48
    6014: eb08001f     	cmp	x0, x8
    6018: 540002cc     	b.gt	0x6070 <__cfi_check+0x70>
    601c: d2843748     	mov	x8, #0x21ba             // =8634
    6020: f2bc82e8     	movk	x8, #0xe417, lsl #16
    6024: f2dc02c8     	movk	x8, #0xe016, lsl #32
    6028: f2ea2828     	movk	x8, #0x5141, lsl #48
    602c: eb08001f     	cmp	x0, x8
    6030: 540004ac     	b.gt	0x60c4 <__cfi_check+0xc4>
    6034: d299e228     	mov	x8, #0xcf11             // =53009
    6038: f2b0a288     	movk	x8, #0x8514, lsl #16
    603c: f2df79e8     	movk	x8, #0xfbcf, lsl #32
    6040: f2f3e328     	movk	x8, #0x9f19, lsl #48
    6044: eb08001f     	cmp	x0, x8
    6048: 540007a0     	b.eq	0x613c <__cfi_check+0x13c>
    604c: d281f648     	mov	x8, #0xfb2              // =4018
    6050: f2acc928     	movk	x8, #0x6649, lsl #16
    6054: f2d75028     	movk	x8, #0xba81, lsl #32
    6058: f2e79668     	movk	x8, #0x3cb3, lsl #48
    605c: eb08001f     	cmp	x0, x8
    6060: 54000801     	b.ne	0x6160 <__cfi_check+0x160>
    6064: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    6068: 9106a108     	add	x8, x8, #0x1a8
    606c: 14000049     	b	0x6190 <__cfi_check+0x190>
    6070: d2907528     	mov	x8, #0x83a9             // =33705
    6074: f2bad828     	movk	x8, #0xd6c1, lsl #16
    6078: f2cfc3e8     	movk	x8, #0x7e1f, lsl #32
    607c: f2ee7d08     	movk	x8, #0x73e8, lsl #48
    6080: eb08001f     	cmp	x0, x8
    6084: 540003ec     	b.gt	0x6100 <__cfi_check+0x100>
    6088: d285b528     	mov	x8, #0x2da9             // =11689
    608c: f2aef1c8     	movk	x8, #0x778e, lsl #16
    6090: f2cd64c8     	movk	x8, #0x6b26, lsl #32
    6094: f2eac688     	movk	x8, #0x5634, lsl #48
    6098: eb08001f     	cmp	x0, x8
    609c: 54000560     	b.eq	0x6148 <__cfi_check+0x148>
    60a0: d2806188     	mov	x8, #0x30c              // =780
    60a4: f2a254c8     	movk	x8, #0x12a6, lsl #16
    60a8: f2d590e8     	movk	x8, #0xac87, lsl #32
    60ac: f2ee3a08     	movk	x8, #0x71d0, lsl #48
    60b0: eb08001f     	cmp	x0, x8
    60b4: 54000561     	b.ne	0x6160 <__cfi_check+0x160>
    60b8: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    60bc: 91074108     	add	x8, x8, #0x1d0
    60c0: 14000034     	b	0x6190 <__cfi_check+0x190>
    60c4: d2843768     	mov	x8, #0x21bb             // =8635
    60c8: f2bc82e8     	movk	x8, #0xe417, lsl #16
    60cc: f2dc02c8     	movk	x8, #0xe016, lsl #32
    60d0: f2ea2828     	movk	x8, #0x5141, lsl #48
    60d4: eb08001f     	cmp	x0, x8
    60d8: 54000520     	b.eq	0x617c <__cfi_check+0x17c>
    60dc: d28b1868     	mov	x8, #0x58c3             // =22723
    60e0: f2b89e28     	movk	x8, #0xc4f1, lsl #16
    60e4: f2d3f2e8     	movk	x8, #0x9f97, lsl #32
    60e8: f2ea6fa8     	movk	x8, #0x537d, lsl #48
    60ec: eb08001f     	cmp	x0, x8
    60f0: 54000381     	b.ne	0x6160 <__cfi_check+0x160>
    60f4: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    60f8: 91078108     	add	x8, x8, #0x1e0
    60fc: 14000025     	b	0x6190 <__cfi_check+0x190>
    6100: d2907548     	mov	x8, #0x83aa             // =33706
    6104: f2bad828     	movk	x8, #0xd6c1, lsl #16
    6108: f2cfc3e8     	movk	x8, #0x7e1f, lsl #32
    610c: f2ee7d08     	movk	x8, #0x73e8, lsl #48
    6110: eb08001f     	cmp	x0, x8
    6114: 540003a0     	b.eq	0x6188 <__cfi_check+0x188>
    6118: d2856ac8     	mov	x8, #0x2b56             // =11094
    611c: f2bc1be8     	movk	x8, #0xe0df, lsl #16
    6120: f2cff128     	movk	x8, #0x7f89, lsl #32
    6124: f2ef6528     	movk	x8, #0x7b29, lsl #48
    6128: eb08001f     	cmp	x0, x8
    612c: 540001a1     	b.ne	0x6160 <__cfi_check+0x160>
    6130: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    6134: 91068108     	add	x8, x8, #0x1a0
    6138: 14000016     	b	0x6190 <__cfi_check+0x190>
    613c: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    6140: 91072108     	add	x8, x8, #0x1c8
    6144: 14000013     	b	0x6190 <__cfi_check+0x190>
    6148: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    614c: 9106c108     	add	x8, x8, #0x1b0
    6150: cb080028     	sub	x8, x1, x8
    6154: 93c80d08     	ror	x8, x8, #0x3
    6158: f100091f     	cmp	x8, #0x2
    615c: 540001e3     	b.lo	0x6198 <__cfi_check+0x198>
    6160: d503233f     	paciasp
    6164: f81f0ffe     	str	x30, [sp, #-0x10]!
    6168: aa0203e0     	mov	x0, x2
    616c: 97fff3ad     	bl	0x3020 <.text+0x20>
    6170: f84107fe     	ldr	x30, [sp], #0x10
    6174: d50323bf     	autiasp
    6178: d65f03c0     	ret
    617c: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    6180: 91070108     	add	x8, x8, #0x1c0
    6184: 14000003     	b	0x6190 <__cfi_check+0x190>
    6188: 90000008     	adrp	x8, 0x6000 <__cfi_check>
    618c: 91076108     	add	x8, x8, #0x1d8
    6190: eb08003f     	cmp	x1, x8
    6194: 54fffe61     	b.ne	0x6160 <__cfi_check+0x160>
    6198: d65f03c0     	ret
    619c: 00000000     	udf	#0x0

00000000000061a0 <TEEC_QTEE_InitializeContext>:
    61a0: d503245f     	bti	c
    61a4: 17fff3ab     	b	0x3050 <.text+0x50>

00000000000061a8 <TEEC_QTEE_FinalizeContext>:
    61a8: d503245f     	bti	c
    61ac: 17fff3ac     	b	0x305c <.text+0x5c>

00000000000061b0 <TEEC_QTEE_RegisterSharedMemory>:
    61b0: d503245f     	bti	c
    61b4: 17fff3ac     	b	0x3064 <.text+0x64>

00000000000061b8 <TEEC_QTEE_AllocateSharedMemory>:
    61b8: d503245f     	bti	c
    61bc: 17fff451     	b	0x3300 <.text+0x300>

00000000000061c0 <TEEC_QTEE_ReleaseSharedMemory>:
    61c0: d503245f     	bti	c
    61c4: 17fff4b1     	b	0x3488 <.text+0x488>

00000000000061c8 <TEEC_QTEE_OpenSession>:
    61c8: d503245f     	bti	c
    61cc: 17fff4ec     	b	0x357c <.text+0x57c>

00000000000061d0 <TEEC_QTEE_CloseSession>:
    61d0: d503245f     	bti	c
    61d4: 17fffb94     	b	0x5024 <.text+0x2024>

00000000000061d8 <TEEC_QTEE_InvokeCommand>:
    61d8: d503245f     	bti	c
    61dc: 17fffc34     	b	0x52ac <.text+0x22ac>

00000000000061e0 <TEEC_QTEE_RequestCancellation>:
    61e0: d503245f     	bti	c
    61e4: 17fffd3b     	b	0x56d0 <.text+0x26d0>

Disassembly of section .plt:

00000000000061f0 <.plt>:
    61f0: d503245f     	bti	c
    61f4: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    61f8: b0000010     	adrp	x16, 0x7000
    61fc: f9416211     	ldr	x17, [x16, #0x2c0]
    6200: 910b0210     	add	x16, x16, #0x2c0
    6204: d61f0220     	br	x17
    6208: d503201f     	nop
    620c: d503201f     	nop

0000000000006210 <__cxa_finalize@plt>:
    6210: b0000010     	adrp	x16, 0x7000
    6214: f9416611     	ldr	x17, [x16, #0x2c8]
    6218: 910b2210     	add	x16, x16, #0x2c8
    621c: d61f0220     	br	x17

0000000000006220 <abort@plt>:
    6220: b0000010     	adrp	x16, 0x7000
    6224: f9416a11     	ldr	x17, [x16, #0x2d0]
    6228: 910b4210     	add	x16, x16, #0x2d0
    622c: d61f0220     	br	x17

0000000000006230 <_ZnwmRKSt9nothrow_t@plt>:
    6230: b0000010     	adrp	x16, 0x7000
    6234: f9416e11     	ldr	x17, [x16, #0x2d8]
    6238: 910b6210     	add	x16, x16, #0x2d8
    623c: d61f0220     	br	x17

0000000000006240 <__android_log_print@plt>:
    6240: b0000010     	adrp	x16, 0x7000
    6244: f9417211     	ldr	x17, [x16, #0x2e0]
    6248: 910b8210     	add	x16, x16, #0x2e0
    624c: d61f0220     	br	x17

0000000000006250 <_ZdlPv@plt>:
    6250: b0000010     	adrp	x16, 0x7000
    6254: f9417611     	ldr	x17, [x16, #0x2e8]
    6258: 910ba210     	add	x16, x16, #0x2e8
    625c: d61f0220     	br	x17

0000000000006260 <ashmem_create_region@plt>:
    6260: b0000010     	adrp	x16, 0x7000
    6264: f9417a11     	ldr	x17, [x16, #0x2f0]
    6268: 910bc210     	add	x16, x16, #0x2f0
    626c: d61f0220     	br	x17

0000000000006270 <mmap@plt>:
    6270: b0000010     	adrp	x16, 0x7000
    6274: f9417e11     	ldr	x17, [x16, #0x2f8]
    6278: 910be210     	add	x16, x16, #0x2f8
    627c: d61f0220     	br	x17

0000000000006280 <close@plt>:
    6280: b0000010     	adrp	x16, 0x7000
    6284: f9418211     	ldr	x17, [x16, #0x300]
    6288: 910c0210     	add	x16, x16, #0x300
    628c: d61f0220     	br	x17

0000000000006290 <munmap@plt>:
    6290: b0000010     	adrp	x16, 0x7000
    6294: f9418611     	ldr	x17, [x16, #0x308]
    6298: 910c2210     	add	x16, x16, #0x308
    629c: d61f0220     	br	x17

00000000000062a0 <__cfi_slowpath@plt>:
    62a0: b0000010     	adrp	x16, 0x7000
    62a4: f9418a11     	ldr	x17, [x16, #0x310]
    62a8: 910c4210     	add	x16, x16, #0x310
    62ac: d61f0220     	br	x17

00000000000062b0 <_Znwm@plt>:
    62b0: b0000010     	adrp	x16, 0x7000
    62b4: f9418e11     	ldr	x17, [x16, #0x318]
    62b8: 910c6210     	add	x16, x16, #0x318
    62bc: d61f0220     	br	x17

00000000000062c0 <_ZN4QTEE21QTEEGPConnectorClientC1ERKNSt3__112basic_stringIcNS1_11char_traitsIcEENS1_9allocatorIcEEEES9_j@plt>:
    62c0: b0000010     	adrp	x16, 0x7000
    62c4: f9419211     	ldr	x17, [x16, #0x320]
    62c8: 910c8210     	add	x16, x16, #0x320
    62cc: d61f0220     	br	x17

00000000000062d0 <_ZN4QTEE21QTEEGPConnectorClient4loadERi@plt>:
    62d0: b0000010     	adrp	x16, 0x7000
    62d4: f9419611     	ldr	x17, [x16, #0x328]
    62d8: 910ca210     	add	x16, x16, #0x328
    62dc: d61f0220     	br	x17

00000000000062e0 <_ZN4QTEE21QTEEGPConnectorClient7isAliveEv@plt>:
    62e0: b0000010     	adrp	x16, 0x7000
    62e4: f9419a11     	ldr	x17, [x16, #0x330]
    62e8: 910cc210     	add	x16, x16, #0x330
    62ec: d61f0220     	br	x17

00000000000062f0 <_ZN4QTEE21QTEEGPConnectorClient6unloadEv@plt>:
    62f0: b0000010     	adrp	x16, 0x7000
    62f4: f9419e11     	ldr	x17, [x16, #0x338]
    62f8: 910ce210     	add	x16, x16, #0x338
    62fc: d61f0220     	br	x17

0000000000006300 <getuid@plt>:
    6300: b0000010     	adrp	x16, 0x7000
    6304: f941a211     	ldr	x17, [x16, #0x340]
    6308: 910d0210     	add	x16, x16, #0x340
    630c: d61f0220     	br	x17

0000000000006310 <_ZN4QTEE21QTEEGPConnectorClient11openSessionEPKvjPvjPK19QSEECom_ion_fd_info@plt>:
    6310: b0000010     	adrp	x16, 0x7000
    6314: f941a611     	ldr	x17, [x16, #0x348]
    6318: 910d2210     	add	x16, x16, #0x348
    631c: d61f0220     	br	x17

0000000000006320 <__stack_chk_fail@plt>:
    6320: b0000010     	adrp	x16, 0x7000
    6324: f941aa11     	ldr	x17, [x16, #0x350]
    6328: 910d4210     	add	x16, x16, #0x350
    632c: d61f0220     	br	x17

0000000000006330 <__vsnprintf_chk@plt>:
    6330: b0000010     	adrp	x16, 0x7000
    6334: f941ae11     	ldr	x17, [x16, #0x358]
    6338: 910d6210     	add	x16, x16, #0x358
    633c: d61f0220     	br	x17

0000000000006340 <strlen@plt>:
    6340: b0000010     	adrp	x16, 0x7000
    6344: f941b211     	ldr	x17, [x16, #0x360]
    6348: 910d8210     	add	x16, x16, #0x360
    634c: d61f0220     	br	x17

0000000000006350 <memcpy@plt>:
    6350: b0000010     	adrp	x16, 0x7000
    6354: f941b611     	ldr	x17, [x16, #0x368]
    6358: 910da210     	add	x16, x16, #0x368
    635c: d61f0220     	br	x17

0000000000006360 <_ZNKSt3__121__basic_string_commonILb1EE20__throw_length_errorEv@plt>:
    6360: b0000010     	adrp	x16, 0x7000
    6364: f941ba11     	ldr	x17, [x16, #0x370]
    6368: 910dc210     	add	x16, x16, #0x370
    636c: d61f0220     	br	x17

0000000000006370 <TEEC_RegisterSharedMemory@plt>:
    6370: b0000010     	adrp	x16, 0x7000
    6374: f941be11     	ldr	x17, [x16, #0x378]
    6378: 910de210     	add	x16, x16, #0x378
    637c: d61f0220     	br	x17

0000000000006380 <TEEC_ReleaseSharedMemory@plt>:
    6380: b0000010     	adrp	x16, 0x7000
    6384: f941c211     	ldr	x17, [x16, #0x380]
    6388: 910e0210     	add	x16, x16, #0x380
    638c: d61f0220     	br	x17

0000000000006390 <_ZN4QTEE21QTEEGPConnectorClient12closeSessionEPKvjPvj@plt>:
    6390: b0000010     	adrp	x16, 0x7000
    6394: f941c611     	ldr	x17, [x16, #0x388]
    6398: 910e2210     	add	x16, x16, #0x388
    639c: d61f0220     	br	x17

00000000000063a0 <__errno@plt>:
    63a0: b0000010     	adrp	x16, 0x7000
    63a4: f941ca11     	ldr	x17, [x16, #0x390]
    63a8: 910e4210     	add	x16, x16, #0x390
    63ac: d61f0220     	br	x17

00000000000063b0 <_ZN4QTEE21QTEEGPConnectorClient13invokeCommandEPKvjPvjPK19QSEECom_ion_fd_info@plt>:
    63b0: b0000010     	adrp	x16, 0x7000
    63b4: f941ce11     	ldr	x17, [x16, #0x398]
    63b8: 910e6210     	add	x16, x16, #0x398
    63bc: d61f0220     	br	x17

00000000000063c0 <_ZN4QTEE21QTEEGPConnectorClient19requestCancellationEj@plt>:
    63c0: b0000010     	adrp	x16, 0x7000
    63c4: f941d211     	ldr	x17, [x16, #0x3a0]
    63c8: 910e8210     	add	x16, x16, #0x3a0
    63cc: d61f0220     	br	x17
