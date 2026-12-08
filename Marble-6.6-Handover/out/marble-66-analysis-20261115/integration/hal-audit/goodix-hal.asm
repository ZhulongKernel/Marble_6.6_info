
integration/hal-audit/libgoodixhwfingerprint.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000003000 <.text>:
    3000:      	bti	c
    3004:      	adrp	x0, 0x4000
    3008:      	add	x0, x0, #0x0
    300c:      	b	0x3840 <__cxa_finalize@plt>
    3010:      	bti	c
    3014:      	ret
    3018:      	bti	c
    301c:      	b	0x3010 <.text+0x10>

0000000000003020 <_Z16registerServicesP21gf_fingerprint_device>:
    3020:      	paciasp
    3024:      	sub	sp, sp, #0x60
    3028:      	stp	x29, x30, [sp, #0x30]
    302c:      	str	x21, [sp, #0x40]
    3030:      	stp	x20, x19, [sp, #0x50]
    3034:      	add	x29, sp, #0x30
    3038:      	mrs	x21, TPIDR_EL0
    303c:      	ldr	x8, [x21, #0x28]
    3040:      	adrp	x1, 0x2000
    3044:      	adrp	x2, 0x2000
    3048:      	adrp	x3, 0x2000
    304c:      	mov	x19, x0
    3050:      	add	x1, x1, #0xfc
    3054:      	add	x2, x2, #0x15e
    3058:      	add	x3, x3, #0x112
    305c:      	mov	w0, #0x6                // =6
    3060:      	stur	x8, [x29, #-0x8]
    3064:      	bl	0x3850 <__android_log_print@plt>
    3068:      	adrp	x8, 0x3000 <.text>
    306c:      	add	x8, x8, #0x18c
    3070:      	str	x8, [x19, #0x8]
    3074:      	bl	0x3860 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon11getInstanceEv@plt>
    3078:      	stur	x0, [x29, #-0x10]
    307c:      	cbz	x0, 0x3104 <_Z16registerServicesP21gf_fingerprint_device+0xe4>
    3080:      	eor	x8, x29, x0
    3084:      	mov	x20, x0
    3088:      	cmp	x8, #0xfff
    308c:      	b.hi	0x3094 <_Z16registerServicesP21gf_fingerprint_device+0x74>
    3090:      	bl	0x3870 <_ZN7android23sp_report_stack_pointerEv@plt>
    3094:      	ldr	x8, [x20]
    3098:      	sub	x1, x29, #0x10
    309c:      	ldur	x8, [x8, #-0x18]
    30a0:      	add	x0, x20, x8
    30a4:      	bl	0x3880 <_ZNK7android7RefBase9incStrongEPKv@plt>
    30a8:      	ldur	x0, [x29, #-0x10]
    30ac:      	cbz	x0, 0x3104 <_Z16registerServicesP21gf_fingerprint_device+0xe4>
    30b0:      	mov	x1, x19
    30b4:      	bl	0x3890 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setDeviceEP21gf_fingerprint_device@plt>
    30b8:      	ldur	x0, [x29, #-0x10]
    30bc:      	mov	w8, #0xe                // =14
    30c0:      	stp	xzr, xzr, [sp, #0x8]
    30c4:      	mov	w9, #0x6564             // =25956
    30c8:      	strb	w8, [sp, #0x8]
    30cc:      	mov	w8, #0x7561             // =30049
    30d0:      	movk	w9, #0x6166, lsl #16
    30d4:      	movk	w8, #0x746c, lsl #16
    30d8:      	add	x1, sp, #0x8
    30dc:      	str	xzr, [sp, #0x18]
    30e0:      	stur	w9, [sp, #0x9]
    30e4:      	str	w8, [sp, #0xc]
    30e8:      	strb	wzr, [sp, #0x10]
    30ec:      	bl	0x38a0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_011IMiFxTunnel17registerAsServiceERKNSt3__112basic_stringIcNS6_11char_traitsIcEENS6_9allocatorIcEEEE@plt>
    30f0:      	ldrb	w8, [sp, #0x8]
    30f4:      	tbz	w8, #0x0, 0x3124 <_Z16registerServicesP21gf_fingerprint_device+0x104>
    30f8:      	ldr	x0, [sp, #0x18]
    30fc:      	bl	0x38b0 <_ZdlPv@plt>
    3100:      	b	0x3124 <_Z16registerServicesP21gf_fingerprint_device+0x104>
    3104:      	adrp	x1, 0x2000
    3108:      	adrp	x2, 0x2000
    310c:      	adrp	x3, 0x2000
    3110:      	add	x1, x1, #0xfc
    3114:      	add	x2, x2, #0x78
    3118:      	add	x3, x3, #0x112
    311c:      	mov	w0, #0x6                // =6
    3120:      	bl	0x3850 <__android_log_print@plt>
    3124:      	adrp	x1, 0x2000
    3128:      	adrp	x2, 0x2000
    312c:      	adrp	x3, 0x2000
    3130:      	add	x1, x1, #0xfc
    3134:      	add	x2, x2, #0x1a0
    3138:      	add	x3, x3, #0x112
    313c:      	mov	w0, #0x6                // =6
    3140:      	bl	0x3850 <__android_log_print@plt>
    3144:      	ldur	x8, [x29, #-0x10]
    3148:      	cbz	x8, 0x3160 <_Z16registerServicesP21gf_fingerprint_device+0x140>
    314c:      	ldr	x9, [x8]
    3150:      	sub	x1, x29, #0x10
    3154:      	ldur	x9, [x9, #-0x18]
    3158:      	add	x0, x8, x9
    315c:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3160:      	ldr	x8, [x21, #0x28]
    3164:      	ldur	x9, [x29, #-0x8]
    3168:      	cmp	x8, x9
    316c:      	b.ne	0x3188 <_Z16registerServicesP21gf_fingerprint_device+0x168>
    3170:      	ldp	x20, x19, [sp, #0x50]
    3174:      	ldr	x21, [sp, #0x40]
    3178:      	ldp	x29, x30, [sp, #0x30]
    317c:      	add	sp, sp, #0x60
    3180:      	autiasp
    3184:      	ret
    3188:      	bl	0x38d0 <__stack_chk_fail@plt>
    318c:      	bti	c
    3190:      	b	0x38e0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg@plt>

0000000000003194 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonC2Ev>:
    3194:      	bti	c
    3198:      	ldr	x8, [x1, #0x10]
    319c:      	str	x8, [x0]
    31a0:      	ldr	x9, [x1, #0x18]
    31a4:      	ldur	x8, [x8, #-0x18]
    31a8:      	str	x9, [x0, x8]
    31ac:      	ldr	x8, [x1, #0x8]
    31b0:      	str	x8, [x0]
    31b4:      	ldr	x9, [x1, #0x20]
    31b8:      	ldur	x8, [x8, #-0x18]
    31bc:      	str	x9, [x0, x8]
    31c0:      	ldr	x8, [x1]
    31c4:      	str	x8, [x0]
    31c8:      	ldr	x9, [x1, #0x28]
    31cc:      	ldur	x8, [x8, #-0x18]
    31d0:      	str	x9, [x0, x8]
    31d4:      	stp	xzr, xzr, [x0, #0x8]
    31d8:      	ret

00000000000031dc <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonC1Ev>:
    31dc:      	paciasp
    31e0:      	stp	x29, x30, [sp, #-0x20]!
    31e4:      	str	x19, [sp, #0x10]
    31e8:      	mov	x29, sp
    31ec:      	mov	x19, x0
    31f0:      	add	x0, x0, #0x18
    31f4:      	bl	0x38f0 <_ZN7android7RefBaseC2Ev@plt>
    31f8:      	adrp	x8, 0x4000
    31fc:      	ldr	x8, [x8, #0x580]
    3200:      	add	x9, x8, #0x18
    3204:      	add	x8, x8, #0xc8
    3208:      	stp	xzr, x8, [x19, #0x10]
    320c:      	stp	x9, xzr, [x19]
    3210:      	ldr	x19, [sp, #0x10]
    3214:      	ldp	x29, x30, [sp], #0x20
    3218:      	autiasp
    321c:      	ret

0000000000003220 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD2Ev>:
    3220:      	bti	c
    3224:      	ldr	x9, [x1]
    3228:      	mov	x8, x0
    322c:      	str	x9, [x0]
    3230:      	ldr	x10, [x1, #0x28]
    3234:      	ldur	x9, [x9, #-0x18]
    3238:      	str	x10, [x0, x9]
    323c:      	ldr	x9, [x8, #0x8]!
    3240:      	cbz	x9, 0x3258 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD2Ev+0x38>
    3244:      	ldr	x10, [x9]
    3248:      	mov	x1, x8
    324c:      	ldur	x10, [x10, #-0x18]
    3250:      	add	x0, x9, x10
    3254:      	b	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3258:      	ret

000000000000325c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD1Ev>:
    325c:      	paciasp
    3260:      	stp	x29, x30, [sp, #-0x20]!
    3264:      	str	x19, [sp, #0x10]
    3268:      	mov	x29, sp
    326c:      	adrp	x8, 0x4000
    3270:      	ldr	x8, [x8, #0x580]
    3274:      	mov	x1, x0
    3278:      	mov	x19, x0
    327c:      	add	x9, x8, #0x18
    3280:      	add	x8, x8, #0xc8
    3284:      	str	x9, [x0]
    3288:      	str	x8, [x0, #0x18]
    328c:      	ldr	x8, [x1, #0x8]!
    3290:      	cbz	x8, 0x32a4 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD1Ev+0x48>
    3294:      	ldr	x9, [x8]
    3298:      	ldur	x9, [x9, #-0x18]
    329c:      	add	x0, x8, x9
    32a0:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    32a4:      	add	x0, x19, #0x18
    32a8:      	ldr	x19, [sp, #0x10]
    32ac:      	ldp	x29, x30, [sp], #0x20
    32b0:      	autiasp
    32b4:      	b	0x3900 <_ZN7android7RefBaseD2Ev@plt>

00000000000032b8 <_ZTv0_n24_N6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD1Ev>:
    32b8:      	paciasp
    32bc:      	stp	x29, x30, [sp, #-0x20]!
    32c0:      	str	x19, [sp, #0x10]
    32c4:      	mov	x29, sp
    32c8:      	ldr	x8, [x0]
    32cc:      	adrp	x9, 0x4000
    32d0:      	ldur	x8, [x8, #-0x18]
    32d4:      	ldr	x9, [x9, #0x580]
    32d8:      	add	x1, x0, x8
    32dc:      	add	x10, x9, #0x18
    32e0:      	str	x10, [x0, x8]
    32e4:      	add	x8, x9, #0xc8
    32e8:      	mov	x19, x1
    32ec:      	str	x8, [x19, #0x18]!
    32f0:      	ldr	x8, [x1, #0x8]!
    32f4:      	cbz	x8, 0x3308 <_ZTv0_n24_N6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD1Ev+0x50>
    32f8:      	ldr	x9, [x8]
    32fc:      	ldur	x9, [x9, #-0x18]
    3300:      	add	x0, x8, x9
    3304:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3308:      	mov	x0, x19
    330c:      	ldr	x19, [sp, #0x10]
    3310:      	ldp	x29, x30, [sp], #0x20
    3314:      	autiasp
    3318:      	b	0x3900 <_ZN7android7RefBaseD2Ev@plt>

000000000000331c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD0Ev>:
    331c:      	paciasp
    3320:      	stp	x29, x30, [sp, #-0x20]!
    3324:      	str	x19, [sp, #0x10]
    3328:      	mov	x29, sp
    332c:      	adrp	x8, 0x4000
    3330:      	ldr	x8, [x8, #0x580]
    3334:      	mov	x1, x0
    3338:      	mov	x19, x0
    333c:      	add	x9, x8, #0x18
    3340:      	add	x8, x8, #0xc8
    3344:      	str	x9, [x0]
    3348:      	str	x8, [x0, #0x18]
    334c:      	ldr	x8, [x1, #0x8]!
    3350:      	cbz	x8, 0x3364 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD0Ev+0x48>
    3354:      	ldr	x9, [x8]
    3358:      	ldur	x9, [x9, #-0x18]
    335c:      	add	x0, x8, x9
    3360:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3364:      	add	x0, x19, #0x18
    3368:      	bl	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    336c:      	mov	x0, x19
    3370:      	ldr	x19, [sp, #0x10]
    3374:      	ldp	x29, x30, [sp], #0x20
    3378:      	autiasp
    337c:      	b	0x38b0 <_ZdlPv@plt>

0000000000003380 <_ZTv0_n24_N6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD0Ev>:
    3380:      	paciasp
    3384:      	stp	x29, x30, [sp, #-0x20]!
    3388:      	stp	x20, x19, [sp, #0x10]
    338c:      	mov	x29, sp
    3390:      	ldr	x8, [x0]
    3394:      	adrp	x9, 0x4000
    3398:      	ldur	x8, [x8, #-0x18]
    339c:      	ldr	x9, [x9, #0x580]
    33a0:      	add	x19, x0, x8
    33a4:      	add	x10, x9, #0x18
    33a8:      	add	x8, x9, #0xc8
    33ac:      	mov	x20, x19
    33b0:      	str	x10, [x19]
    33b4:      	str	x8, [x20, #0x18]!
    33b8:      	mov	x1, x19
    33bc:      	ldr	x8, [x1, #0x8]!
    33c0:      	cbz	x8, 0x33d4 <_ZTv0_n24_N6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemonD0Ev+0x54>
    33c4:      	ldr	x9, [x8]
    33c8:      	ldur	x9, [x9, #-0x18]
    33cc:      	add	x0, x8, x9
    33d0:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    33d4:      	mov	x0, x20
    33d8:      	bl	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    33dc:      	mov	x0, x19
    33e0:      	ldp	x20, x19, [sp, #0x10]
    33e4:      	ldp	x29, x30, [sp], #0x20
    33e8:      	autiasp
    33ec:      	b	0x38b0 <_ZdlPv@plt>

00000000000033f0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg>:
    33f0:      	paciasp
    33f4:      	sub	sp, sp, #0x80
    33f8:      	stp	x29, x30, [sp, #0x50]
    33fc:      	stp	x22, x21, [sp, #0x60]
    3400:      	stp	x20, x19, [sp, #0x70]
    3404:      	add	x29, sp, #0x50
    3408:      	mrs	x21, TPIDR_EL0
    340c:      	ldr	x8, [x21, #0x28]
    3410:      	adrp	x22, 0x4000
    3414:      	mov	x19, x0
    3418:      	stur	x8, [x29, #-0x8]
    341c:      	ldr	x22, [x22, #0x588]
    3420:      	ldr	x20, [x22]
    3424:      	cbz	x20, 0x34f4 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x104>
    3428:      	ldr	x8, [x20, #0x8]
    342c:      	cbz	x8, 0x352c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x13c>
    3430:      	ldr	x20, [x20, #0x10]
    3434:      	cbz	x20, 0x3540 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x150>
    3438:      	str	x8, [sp, #0x8]
    343c:      	ldr	x9, [x8]
    3440:      	add	x1, sp, #0x8
    3444:      	ldur	x9, [x9, #-0x18]
    3448:      	add	x0, x8, x9
    344c:      	bl	0x3880 <_ZNK7android7RefBase9incStrongEPKv@plt>
    3450:      	ldr	w8, [x19]
    3454:      	cmp	w8, #0x7
    3458:      	b.ne	0x3560 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x170>
    345c:      	ldr	w3, [x19, #0x8]
    3460:      	ldr	x4, [x19, #0x10]
    3464:      	ldr	w5, [x19, #0x18]
    3468:      	adrp	x1, 0x2000
    346c:      	adrp	x2, 0x2000
    3470:      	add	x1, x1, #0x126
    3474:      	add	x2, x2, #0x16b
    3478:      	mov	w0, #0x3                // =3
    347c:      	bl	0x3850 <__android_log_print@plt>
    3480:      	ldr	x8, [x19, #0x10]
    3484:      	ldr	w22, [x19, #0x18]
    3488:      	stp	x8, xzr, [x29, #-0x18]
    348c:      	tbz	w22, #0x1f, 0x349c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0xac>
    3490:      	adrp	x0, 0x2000
    3494:      	add	x0, x0, #0x1ac
    3498:      	bl	0x3910 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>
    349c:      	ldr	x0, [sp, #0x8]
    34a0:      	stur	w22, [x29, #-0x10]
    34a4:      	sturb	wzr, [x29, #-0xc]
    34a8:      	ldr	w2, [x19, #0x8]
    34ac:      	ldr	x8, [x0]
    34b0:      	sub	x4, x29, #0x18
    34b4:      	mov	x1, x20
    34b8:      	mov	w3, w2
    34bc:      	ldr	x9, [x8, #0x68]
    34c0:      	add	x8, sp, #0x10
    34c4:      	blr	x9
    34c8:      	add	x0, sp, #0x10
    34cc:      	bl	0x3920 <_ZN7android8hardware7details13return_statusD2Ev@plt>
    34d0:      	ldurb	w8, [x29, #-0xc]
    34d4:      	cbz	w8, 0x34e4 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0xf4>
    34d8:      	ldur	x0, [x29, #-0x18]
    34dc:      	cbz	x0, 0x34e4 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0xf4>
    34e0:      	bl	0x3930 <_ZdaPv@plt>
    34e4:      	mov	w19, #0x1               // =1
    34e8:      	ldr	x8, [sp, #0x8]
    34ec:      	cbnz	x8, 0x356c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x17c>
    34f0:      	b	0x3580 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x190>
    34f4:      	mov	w0, #0x28               // =40
    34f8:      	bl	0x3940 <_Znwm@plt>
    34fc:      	mov	x20, x0
    3500:      	add	x0, x0, #0x18
    3504:      	bl	0x38f0 <_ZN7android7RefBaseC2Ev@plt>
    3508:      	adrp	x8, 0x4000
    350c:      	ldr	x8, [x8, #0x580]
    3510:      	str	x20, [x22]
    3514:      	add	x9, x8, #0x18
    3518:      	add	x8, x8, #0xc8
    351c:      	stp	xzr, x8, [x20, #0x10]
    3520:      	stp	x9, xzr, [x20]
    3524:      	ldr	x8, [x20, #0x8]
    3528:      	cbnz	x8, 0x3430 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x40>
    352c:      	adrp	x1, 0x2000
    3530:      	adrp	x2, 0x2000
    3534:      	add	x1, x1, #0x126
    3538:      	add	x2, x2, #0xb8
    353c:      	b	0x3550 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x160>
    3540:      	adrp	x1, 0x2000
    3544:      	adrp	x2, 0x2000
    3548:      	add	x1, x1, #0x126
    354c:      	add	x2, x2, #0x96
    3550:      	mov	w0, #0x6                // =6
    3554:      	bl	0x3850 <__android_log_print@plt>
    3558:      	mov	w19, wzr
    355c:      	b	0x3580 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x190>
    3560:      	mov	w19, wzr
    3564:      	ldr	x8, [sp, #0x8]
    3568:      	cbz	x8, 0x3580 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x190>
    356c:      	ldr	x9, [x8]
    3570:      	add	x1, sp, #0x8
    3574:      	ldur	x9, [x9, #-0x18]
    3578:      	add	x0, x8, x9
    357c:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3580:      	ldr	x8, [x21, #0x28]
    3584:      	ldur	x9, [x29, #-0x8]
    3588:      	cmp	x8, x9
    358c:      	b.ne	0x35ac <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg+0x1bc>
    3590:      	mov	w0, w19
    3594:      	ldp	x20, x19, [sp, #0x70]
    3598:      	ldp	x22, x21, [sp, #0x60]
    359c:      	ldp	x29, x30, [sp, #0x50]
    35a0:      	add	sp, sp, #0x80
    35a4:      	autiasp
    35a8:      	ret
    35ac:      	bl	0x38d0 <__stack_chk_fail@plt>

00000000000035b0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon11getInstanceEv>:
    35b0:      	paciasp
    35b4:      	stp	x29, x30, [sp, #-0x20]!
    35b8:      	stp	x20, x19, [sp, #0x10]
    35bc:      	mov	x29, sp
    35c0:      	adrp	x20, 0x4000
    35c4:      	ldr	x20, [x20, #0x588]
    35c8:      	ldr	x19, [x20]
    35cc:      	cbnz	x19, 0x3600 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon11getInstanceEv+0x50>
    35d0:      	mov	w0, #0x28               // =40
    35d4:      	bl	0x3940 <_Znwm@plt>
    35d8:      	mov	x19, x0
    35dc:      	add	x0, x0, #0x18
    35e0:      	bl	0x38f0 <_ZN7android7RefBaseC2Ev@plt>
    35e4:      	adrp	x8, 0x4000
    35e8:      	ldr	x8, [x8, #0x580]
    35ec:      	str	x19, [x20]
    35f0:      	add	x9, x8, #0x18
    35f4:      	add	x8, x8, #0xc8
    35f8:      	stp	xzr, x8, [x19, #0x10]
    35fc:      	stp	x9, xzr, [x19]
    3600:      	mov	x0, x19
    3604:      	ldp	x20, x19, [sp, #0x10]
    3608:      	ldp	x29, x30, [sp], #0x20
    360c:      	autiasp
    3610:      	ret

0000000000003614 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setDeviceEP21gf_fingerprint_device>:
    3614:      	bti	c
    3618:      	str	x1, [x0, #0x10]
    361c:      	ret

0000000000003620 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setNotifyERKN7android2spINS4_19IMiFxTunnelCallbackEEE>:
    3620:      	paciasp
    3624:      	stp	x29, x30, [sp, #-0x30]!
    3628:      	stp	x22, x21, [sp, #0x10]
    362c:      	stp	x20, x19, [sp, #0x20]
    3630:      	mov	x29, sp
    3634:      	mov	x19, x0
    3638:      	ldr	x22, [x19, #0x8]!
    363c:      	ldr	x21, [x1]
    3640:      	mov	x20, x8
    3644:      	cbz	x21, 0x365c <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setNotifyERKN7android2spINS4_19IMiFxTunnelCallbackEEE+0x3c>
    3648:      	ldr	x8, [x21]
    364c:      	mov	x1, x19
    3650:      	ldur	x8, [x8, #-0x18]
    3654:      	add	x0, x21, x8
    3658:      	bl	0x3880 <_ZNK7android7RefBase9incStrongEPKv@plt>
    365c:      	cbz	x22, 0x3674 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setNotifyERKN7android2spINS4_19IMiFxTunnelCallbackEEE+0x54>
    3660:      	ldr	x8, [x22]
    3664:      	mov	x1, x19
    3668:      	ldur	x8, [x8, #-0x18]
    366c:      	add	x0, x22, x8
    3670:      	bl	0x38c0 <_ZNK7android7RefBase9decStrongEPKv@plt>
    3674:      	ldr	x8, [x19]
    3678:      	cmp	x22, x8
    367c:      	b.eq	0x3684 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setNotifyERKN7android2spINS4_19IMiFxTunnelCallbackEEE+0x64>
    3680:      	bl	0x3950 <_ZN7android14sp_report_raceEv@plt>
    3684:      	movi	v0.2d, #0000000000000000
    3688:      	str	x21, [x19]
    368c:      	strb	wzr, [x20, #0x20]
    3690:      	stp	q0, q0, [x20]
    3694:      	ldp	x20, x19, [sp, #0x20]
    3698:      	ldp	x22, x21, [sp, #0x10]
    369c:      	ldp	x29, x30, [sp], #0x30
    36a0:      	autiasp
    36a4:      	ret

00000000000036a8 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE>:
    36a8:      	paciasp
    36ac:      	sub	sp, sp, #0x50
    36b0:      	stp	x29, x30, [sp, #0x20]
    36b4:      	str	x21, [sp, #0x30]
    36b8:      	stp	x20, x19, [sp, #0x40]
    36bc:      	add	x29, sp, #0x20
    36c0:      	mrs	x21, TPIDR_EL0
    36c4:      	ldr	x9, [x21, #0x28]
    36c8:      	mov	x20, x3
    36cc:      	mov	x0, xzr
    36d0:      	mov	x19, x8
    36d4:      	stur	x9, [x29, #-0x8]
    36d8:      	stp	xzr, xzr, [sp, #0x8]
    36dc:      	ldr	x9, [x2]
    36e0:      	ldr	w3, [x2, #0x8]
    36e4:      	mov	x2, x9
    36e8:      	bl	0x3960 <gf_hal_test_cmd@plt>
    36ec:      	str	xzr, [sp, #0x8]
    36f0:      	str	wzr, [sp, #0x10]
    36f4:      	strb	wzr, [sp, #0x14]
    36f8:      	str	w0, [sp, #0x4]
    36fc:      	ldr	x0, [x20, #0x20]
    3700:      	cbz	x0, 0x3760 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE+0xb8>
    3704:      	ldr	x8, [x0]
    3708:      	add	x1, sp, #0x4
    370c:      	add	x2, sp, #0x8
    3710:      	ldr	x8, [x8, #0x30]
    3714:      	blr	x8
    3718:      	ldrb	w8, [sp, #0x14]
    371c:      	movi	v0.2d, #0000000000000000
    3720:      	strb	wzr, [x19, #0x20]
    3724:      	stp	q0, q0, [x19]
    3728:      	cbz	w8, 0x3738 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE+0x90>
    372c:      	ldr	x0, [sp, #0x8]
    3730:      	cbz	x0, 0x3738 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE+0x90>
    3734:      	bl	0x3930 <_ZdaPv@plt>
    3738:      	ldr	x8, [x21, #0x28]
    373c:      	ldur	x9, [x29, #-0x8]
    3740:      	cmp	x8, x9
    3744:      	b.ne	0x3764 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE+0xbc>
    3748:      	ldp	x20, x19, [sp, #0x40]
    374c:      	ldr	x21, [sp, #0x30]
    3750:      	ldp	x29, x30, [sp, #0x20]
    3754:      	add	sp, sp, #0x50
    3758:      	autiasp
    375c:      	ret
    3760:      	bl	0x3808 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon13invokeCommandEiRKN7android8hardware8hidl_vecIaEENSt3__18functionIFviSC_EEE+0x160>
    3764:      	bl	0x38d0 <__stack_chk_fail@plt>
    3768:      	bti	c
    376c:      	mov	w0, wzr
    3770:      	ret
    3774:      	bti	c
    3778:      	brk	#0x1
    377c:      	bti	c
    3780:      	add	x0, x0, #0x8
    3784:      	b	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    3788:      	paciasp
    378c:      	stp	x29, x30, [sp, #-0x20]!
    3790:      	str	x19, [sp, #0x10]
    3794:      	mov	x29, sp
    3798:      	mov	x19, x0
    379c:      	add	x0, x0, #0x8
    37a0:      	bl	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    37a4:      	mov	x0, x19
    37a8:      	ldr	x19, [sp, #0x10]
    37ac:      	ldp	x29, x30, [sp], #0x20
    37b0:      	autiasp
    37b4:      	b	0x38b0 <_ZdlPv@plt>
    37b8:      	bti	c
    37bc:      	ldr	x8, [x0]
    37c0:      	ldur	x8, [x8, #-0x18]
    37c4:      	add	x8, x0, x8
    37c8:      	add	x0, x8, #0x8
    37cc:      	b	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    37d0:      	paciasp
    37d4:      	stp	x29, x30, [sp, #-0x20]!
    37d8:      	str	x19, [sp, #0x10]
    37dc:      	mov	x29, sp
    37e0:      	ldr	x8, [x0]
    37e4:      	ldur	x8, [x8, #-0x18]
    37e8:      	add	x19, x0, x8
    37ec:      	add	x0, x19, #0x8
    37f0:      	bl	0x3900 <_ZN7android7RefBaseD2Ev@plt>
    37f4:      	mov	x0, x19
    37f8:      	ldr	x19, [sp, #0x10]
    37fc:      	ldp	x29, x30, [sp], #0x20
    3800:      	autiasp
    3804:      	b	0x38b0 <_ZdlPv@plt>
    3808:      	paciasp
    380c:      	stp	x29, x30, [sp, #-0x10]!
    3810:      	mov	x29, sp
    3814:      	bl	0x3970 <abort@plt>

Disassembly of section .plt:

0000000000003820 <.plt>:
    3820:      	bti	c
    3824:      	stp	x16, x30, [sp, #-0x10]!
    3828:      	adrp	x16, 0x4000
    382c:      	ldr	x17, [x16, #0x5a0]
    3830:      	add	x16, x16, #0x5a0
    3834:      	br	x17
    3838:      	nop
    383c:      	nop

0000000000003840 <__cxa_finalize@plt>:
    3840:      	adrp	x16, 0x4000
    3844:      	ldr	x17, [x16, #0x5a8]
    3848:      	add	x16, x16, #0x5a8
    384c:      	br	x17

0000000000003850 <__android_log_print@plt>:
    3850:      	adrp	x16, 0x4000
    3854:      	ldr	x17, [x16, #0x5b0]
    3858:      	add	x16, x16, #0x5b0
    385c:      	br	x17

0000000000003860 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon11getInstanceEv@plt>:
    3860:      	adrp	x16, 0x4000
    3864:      	ldr	x17, [x16, #0x5b8]
    3868:      	add	x16, x16, #0x5b8
    386c:      	br	x17

0000000000003870 <_ZN7android23sp_report_stack_pointerEv@plt>:
    3870:      	adrp	x16, 0x4000
    3874:      	ldr	x17, [x16, #0x5c0]
    3878:      	add	x16, x16, #0x5c0
    387c:      	br	x17

0000000000003880 <_ZNK7android7RefBase9incStrongEPKv@plt>:
    3880:      	adrp	x16, 0x4000
    3884:      	ldr	x17, [x16, #0x5c8]
    3888:      	add	x16, x16, #0x5c8
    388c:      	br	x17

0000000000003890 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon9setDeviceEP21gf_fingerprint_device@plt>:
    3890:      	adrp	x16, 0x4000
    3894:      	ldr	x17, [x16, #0x5d0]
    3898:      	add	x16, x16, #0x5d0
    389c:      	br	x17

00000000000038a0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_011IMiFxTunnel17registerAsServiceERKNSt3__112basic_stringIcNS6_11char_traitsIcEENS6_9allocatorIcEEEE@plt>:
    38a0:      	adrp	x16, 0x4000
    38a4:      	ldr	x17, [x16, #0x5d8]
    38a8:      	add	x16, x16, #0x5d8
    38ac:      	br	x17

00000000000038b0 <_ZdlPv@plt>:
    38b0:      	adrp	x16, 0x4000
    38b4:      	ldr	x17, [x16, #0x5e0]
    38b8:      	add	x16, x16, #0x5e0
    38bc:      	br	x17

00000000000038c0 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    38c0:      	adrp	x16, 0x4000
    38c4:      	ldr	x17, [x16, #0x5e8]
    38c8:      	add	x16, x16, #0x5e8
    38cc:      	br	x17

00000000000038d0 <__stack_chk_fail@plt>:
    38d0:      	adrp	x16, 0x4000
    38d4:      	ldr	x17, [x16, #0x5f0]
    38d8:      	add	x16, x16, #0x5f0
    38dc:      	br	x17

00000000000038e0 <_ZN6vendor6xiaomi8hardware2fx6tunnel4V1_014implementation23GoodixFingerprintDaemon6notifyEPK18gf_fingerprint_msg@plt>:
    38e0:      	adrp	x16, 0x4000
    38e4:      	ldr	x17, [x16, #0x5f8]
    38e8:      	add	x16, x16, #0x5f8
    38ec:      	br	x17

00000000000038f0 <_ZN7android7RefBaseC2Ev@plt>:
    38f0:      	adrp	x16, 0x4000
    38f4:      	ldr	x17, [x16, #0x600]
    38f8:      	add	x16, x16, #0x600
    38fc:      	br	x17

0000000000003900 <_ZN7android7RefBaseD2Ev@plt>:
    3900:      	adrp	x16, 0x4000
    3904:      	ldr	x17, [x16, #0x608]
    3908:      	add	x16, x16, #0x608
    390c:      	br	x17

0000000000003910 <_ZN7android8hardware7details14logAlwaysFatalEPKc@plt>:
    3910:      	adrp	x16, 0x4000
    3914:      	ldr	x17, [x16, #0x610]
    3918:      	add	x16, x16, #0x610
    391c:      	br	x17

0000000000003920 <_ZN7android8hardware7details13return_statusD2Ev@plt>:
    3920:      	adrp	x16, 0x4000
    3924:      	ldr	x17, [x16, #0x618]
    3928:      	add	x16, x16, #0x618
    392c:      	br	x17

0000000000003930 <_ZdaPv@plt>:
    3930:      	adrp	x16, 0x4000
    3934:      	ldr	x17, [x16, #0x620]
    3938:      	add	x16, x16, #0x620
    393c:      	br	x17

0000000000003940 <_Znwm@plt>:
    3940:      	adrp	x16, 0x4000
    3944:      	ldr	x17, [x16, #0x628]
    3948:      	add	x16, x16, #0x628
    394c:      	br	x17

0000000000003950 <_ZN7android14sp_report_raceEv@plt>:
    3950:      	adrp	x16, 0x4000
    3954:      	ldr	x17, [x16, #0x630]
    3958:      	add	x16, x16, #0x630
    395c:      	br	x17

0000000000003960 <gf_hal_test_cmd@plt>:
    3960:      	adrp	x16, 0x4000
    3964:      	ldr	x17, [x16, #0x638]
    3968:      	add	x16, x16, #0x638
    396c:      	br	x17

0000000000003970 <abort@plt>:
    3970:      	adrp	x16, 0x4000
    3974:      	ldr	x17, [x16, #0x640]
    3978:      	add	x16, x16, #0x640
    397c:      	br	x17
