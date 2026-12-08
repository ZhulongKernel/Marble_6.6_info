
pixel/vendor_dlkm/lib/modules/goodix_tee.ko:	file format elf64-littleaarch64

Disassembly of section .plt:

0000000000000000 <.plt>:
       0:      	<unknown>

Disassembly of section .init.plt:

0000000000000000 <.init.plt>:
       0:      	<unknown>

Disassembly of section .text.ftrace_trampoline:

0000000000000000 <.text.ftrace_trampoline>:
       0:      	<unknown>

Disassembly of section .text:

0000000000000000 <.text>:
       0: cd 08 14 e0  	.word	0xe01408cd

0000000000000004 <gf_ioctl>:
       4:      	paciasp
       8:      	sub	sp, sp, #0x40
       c:      	stp	x29, x30, [sp, #0x20]
      10:      	str	x19, [sp, #0x30]
      14:      	add	x29, sp, #0x20
      18:      	mrs	x8, SP_EL0
      1c:      	mov	w9, #0x6700             // =26368
      20:      	and	w10, w1, #0xff00
      24:      	ldr	x8, [x8, #0x620]
      28:      	mov	w11, #0x19              // =25
      2c:      	cmp	w10, w9
      30:      	stur	x8, [x29, #-0x8]
      34:      	strb	w11, [sp, #0xc]
      38:      	b.ne	0xa8 <gf_ioctl+0xa4>
      3c:      	str	xzr, [sp, #0x10]
      40:      	tbnz	w1, #0x1f, 0x50 <gf_ioctl+0x4c>
      44:      	tbz	w1, #0x1e, 0x8c <gf_ioctl+0x88>
      48:      	mrs	x9, SP_EL0
      4c:      	b	0x54 <gf_ioctl+0x50>
      50:      	mrs	x9, SP_EL0
      54:      	ldrb	w10, [x9, #0x46]
      58:      	ubfx	w8, w1, #16, #14
      5c:      	tbnz	w10, #0x5, 0x6c <gf_ioctl+0x68>
      60:      	ldr	x10, [x9]
      64:      	mov	x9, x2
      68:      	tbz	w10, #0x1a, 0x74 <gf_ioctl+0x70>
      6c:      	lsl	x9, x2, #8
      70:      	and	x9, x2, x9, asr #8
      74:      	mov	x10, #0x8000000000      // =549755813888
      78:      	sub	x8, x10, x8
      7c:      	cmp	x8, x9
      80:      	b.hs	0x8c <gf_ioctl+0x88>
      84:      	mov	x0, #-0xe               // =-14
      88:      	b	0xac <gf_ioctl+0xa8>
      8c:      	mov	w8, #-0x6707            // =-26375
      90:      	adrp	x19, 0x0 <.text>
      94:      	add	w9, w1, w8
      98:      	ldrb	w8, [x19]
      9c:      	cmp	w9, #0x2
      a0:      	b.lo	0xd4 <gf_ioctl+0xd0>
      a4:      	cbnz	w8, 0xd4 <gf_ioctl+0xd0>
      a8:      	mov	x0, #-0x13              // =-19
      ac:      	mrs	x8, SP_EL0
      b0:      	ldr	x8, [x8, #0x620]
      b4:      	ldur	x9, [x29, #-0x8]
      b8:      	cmp	x8, x9
      bc:      	b.ne	0x208 <gf_ioctl+0x204>
      c0:      	ldp	x29, x30, [sp, #0x20]
      c4:      	ldr	x19, [sp, #0x30]
      c8:      	add	sp, sp, #0x40
      cc:      	autiasp
      d0:      	ret
      d4:      	mov	w9, #0x6700             // =26368
      d8:      	mov	x0, xzr
      dc:      	cmp	w1, w9
      e0:      	b.le	0x124 <gf_ioctl+0x120>
      e4:      	mov	w9, #-0x6701            // =-26369
      e8:      	add	w9, w1, w9
      ec:      	cmp	w9, #0xb
      f0:      	b.hi	0x148 <gf_ioctl+0x144>
      f4:      	adrp	x10, 0x0 <.text>
      f8:      	add	x10, x10, #0x0
      fc:      	adr	x11, 0xfc <gf_ioctl+0xf8>
     100:      	ldrsw	x12, [x10, x9, lsl #2]
     104:      	add	x11, x11, x12
     108:      	br	x11
     10c:      	adrp	x0, 0x0 <.text>
     110:      	add	x0, x0, #0x0
     114:      	mov	w1, #0x3                // =3
     118:      	bl	0x118 <gf_ioctl+0x114>
     11c:      	mov	x0, xzr
     120:      	b	0xac <gf_ioctl+0xa8>
     124:      	mov	w8, #0x6700             // =26368
     128:      	movk	w8, #0x8001, lsl #16
     12c:      	cmp	w1, w8
     130:      	b.eq	0x1d8 <gf_ioctl+0x1d4>
     134:      	mov	w8, #0x670b             // =26379
     138:      	movk	w8, #0x8001, lsl #16
     13c:      	cmp	w1, w8
     140:      	b.eq	0xac <gf_ioctl+0xa8>
     144:      	b	0x1f4 <gf_ioctl+0x1f0>
     148:      	mov	w8, #0x6705             // =26373
     14c:      	movk	w8, #0x4004, lsl #16
     150:      	cmp	w1, w8
     154:      	b.eq	0xac <gf_ioctl+0xa8>
     158:      	mov	w8, #0x670d             // =26381
     15c:      	movk	w8, #0x4008, lsl #16
     160:      	cmp	w1, w8
     164:      	b.ne	0x1f4 <gf_ioctl+0x1f0>
     168:      	add	x0, sp, #0x10
     16c:      	mov	x1, x2
     170:      	bl	0x5d0 <_copy_from_user>
     174:      	b	0x1e4 <gf_ioctl+0x1e0>
     178:      	bl	0x4a8 <gf_enable_irq>
     17c:      	mov	x0, xzr
     180:      	b	0xac <gf_ioctl+0xa8>
     184:      	adrp	x0, 0x0 <.text>
     188:      	add	x0, x0, #0x0
     18c:      	bl	0x468 <gf_disable_irq>
     190:      	mov	x0, xzr
     194:      	b	0xac <gf_ioctl+0xa8>
     198:      	cmp	w8, #0x1
     19c:      	b.eq	0x1ac <gf_ioctl+0x1a8>
     1a0:      	adrp	x0, 0x0 <.text>
     1a4:      	add	x0, x0, #0x0
     1a8:      	bl	0x1a8 <gf_ioctl+0x1a4>
     1ac:      	mov	w8, #0x1                // =1
     1b0:      	mov	x0, xzr
     1b4:      	strb	w8, [x19]
     1b8:      	b	0xac <gf_ioctl+0xa8>
     1bc:      	cbz	w8, 0x1cc <gf_ioctl+0x1c8>
     1c0:      	adrp	x0, 0x0 <.text>
     1c4:      	add	x0, x0, #0x0
     1c8:      	bl	0x1c8 <gf_ioctl+0x1c4>
     1cc:      	mov	x0, xzr
     1d0:      	strb	wzr, [x19]
     1d4:      	b	0xac <gf_ioctl+0xa8>
     1d8:      	add	x1, sp, #0xc
     1dc:      	mov	x0, x2
     1e0:      	bl	0x4fc <_copy_to_user>
     1e4:      	mov	x8, #-0xe               // =-14
     1e8:      	cmp	x0, #0x0
     1ec:      	csel	x0, xzr, x8, eq
     1f0:      	b	0xac <gf_ioctl+0xa8>
     1f4:      	adrp	x0, 0x0 <.text>
     1f8:      	add	x0, x0, #0x0
     1fc:      	bl	0x1fc <gf_ioctl+0x1f8>
     200:      	mov	x0, xzr
     204:      	b	0xac <gf_ioctl+0xa8>
     208:      	bl	0x208 <gf_ioctl+0x204>
     20c: cd 08 14 e0  	.word	0xe01408cd

0000000000000210 <gf_compat_ioctl>:
     210:      	paciasp
     214:      	stp	x29, x30, [sp, #-0x10]!
     218:      	mov	x29, sp
     21c:      	and	x2, x2, #0xffffffff
     220:      	bl	0x4 <gf_ioctl>
     224:      	ldp	x29, x30, [sp], #0x10
     228:      	autiasp
     22c:      	ret
     230: 55 ca 07 8f  	.word	0x8f07ca55

0000000000000234 <gf_open>:
     234:      	paciasp
     238:      	stp	x29, x30, [sp, #-0x30]!
     23c:      	stp	x22, x21, [sp, #0x10]
     240:      	stp	x20, x19, [sp, #0x20]
     244:      	mov	x29, sp
     248:      	mov	x20, x0
     24c:      	adrp	x0, 0x0 <.text>
     250:      	add	x0, x0, #0x0
     254:      	mov	x19, x1
     258:      	bl	0x258 <gf_open+0x24>
     25c:      	adrp	x8, 0x0 <.text>
     260:      	add	x8, x8, #0x0
     264:      	mov	x22, x8
     268:      	ldr	x22, [x22]
     26c:      	cmp	x22, x8
     270:      	b.eq	0x30c <gf_open+0xd8>
     274:      	ldur	w9, [x22, #-0x8]
     278:      	ldr	w10, [x20, #0x4c]
     27c:      	cmp	w9, w10
     280:      	b.ne	0x268 <gf_open+0x34>
     284:      	ldr	w0, [x22, #0x38]
     288:      	adrp	x1, 0x0 <.text>
     28c:      	add	x1, x1, #0x0
     290:      	bl	0x290 <gf_open+0x5c>
     294:      	cbnz	w0, 0x370 <gf_open+0x13c>
     298:      	ldr	w0, [x22, #0x38]
     29c:      	bl	0x29c <gf_open+0x68>
     2a0:      	mov	w1, wzr
     2a4:      	bl	0x2a4 <gf_open+0x70>
     2a8:      	ldr	w0, [x22, #0x34]
     2ac:      	adrp	x1, 0x0 <.text>
     2b0:      	add	x1, x1, #0x0
     2b4:      	bl	0x2b4 <gf_open+0x80>
     2b8:      	cbnz	w0, 0x398 <gf_open+0x164>
     2bc:      	ldr	w0, [x22, #0x34]
     2c0:      	sub	x21, x22, #0x8
     2c4:      	bl	0x2c4 <gf_open+0x90>
     2c8:      	bl	0x2c8 <gf_open+0x94>
     2cc:      	ldr	w0, [x22, #0x40]
     2d0:      	adrp	x2, 0x0 <.text>
     2d4:      	add	x2, x2, #0x0
     2d8:      	adrp	x4, 0x0 <.text>
     2dc:      	add	x4, x4, #0x0
     2e0:      	mov	x1, xzr
     2e4:      	mov	w3, #0x2001             // =8193
     2e8:      	mov	x5, x21
     2ec:      	bl	0x2ec <gf_open+0xb8>
     2f0:      	cbz	w0, 0x314 <gf_open+0xe0>
     2f4:      	ldr	w0, [x22, #0x34]
     2f8:      	bl	0x2f8 <gf_open+0xc4>
     2fc:      	ldr	w0, [x22, #0x38]
     300:      	bl	0x300 <gf_open+0xcc>
     304:      	mov	w19, #-0x1              // =-1
     308:      	b	0x358 <gf_open+0x124>
     30c:      	mov	w19, #-0x6              // =-6
     310:      	b	0x34c <gf_open+0x118>
     314:      	ldr	w0, [x22, #0x40]
     318:      	mov	w1, #0x1                // =1
     31c:      	bl	0x31c <gf_open+0xe8>
     320:      	ldr	w0, [x22, #0x40]
     324:      	str	wzr, [x22, #0x44]
     328:      	bl	0x328 <gf_open+0xf4>
     32c:      	ldr	w8, [x22, #0x30]
     330:      	mov	x0, x20
     334:      	mov	x1, x19
     338:      	add	w8, w8, #0x1
     33c:      	str	w8, [x22, #0x30]
     340:      	str	x21, [x19, #0xd8]
     344:      	bl	0x344 <gf_open+0x110>
     348:      	mov	w19, wzr
     34c:      	adrp	x0, 0x0 <.text>
     350:      	add	x0, x0, #0x0
     354:      	bl	0x354 <gf_open+0x120>
     358:      	mov	w0, w19
     35c:      	ldp	x20, x19, [sp, #0x20]
     360:      	ldp	x22, x21, [sp, #0x10]
     364:      	ldp	x29, x30, [sp], #0x30
     368:      	autiasp
     36c:      	ret
     370:      	ldr	x8, [x22, #0x10]
     374:      	mov	w2, w0
     378:      	adrp	x1, 0x0 <.text>
     37c:      	add	x1, x1, #0x0
     380:      	add	x0, x8, #0x10
     384:      	bl	0x384 <gf_open+0x150>
     388:      	adrp	x0, 0x0 <.text>
     38c:      	add	x0, x0, #0x0
     390:      	bl	0x390 <gf_open+0x15c>
     394:      	b	0x304 <gf_open+0xd0>
     398:      	ldr	x8, [x22, #0x10]
     39c:      	mov	w2, w0
     3a0:      	adrp	x1, 0x0 <.text>
     3a4:      	add	x1, x1, #0x0
     3a8:      	add	x0, x8, #0x10
     3ac:      	bl	0x3ac <gf_open+0x178>
     3b0:      	adrp	x0, 0x0 <.text>
     3b4:      	add	x0, x0, #0x0
     3b8:      	bl	0x3b8 <gf_open+0x184>
     3bc:      	b	0x2fc <gf_open+0xc8>
     3c0: 55 ca 07 8f  	.word	0x8f07ca55

00000000000003c4 <gf_release>:
     3c4:      	paciasp
     3c8:      	stp	x29, x30, [sp, #-0x20]!
     3cc:      	stp	x20, x19, [sp, #0x10]
     3d0:      	mov	x29, sp
     3d4:      	adrp	x0, 0x0 <.text>
     3d8:      	add	x0, x0, #0x0
     3dc:      	mov	x20, x1
     3e0:      	bl	0x3e0 <gf_release+0x1c>
     3e4:      	ldr	x19, [x20, #0xd8]
     3e8:      	str	xzr, [x20, #0xd8]
     3ec:      	ldr	w8, [x19, #0x38]
     3f0:      	subs	w8, w8, #0x1
     3f4:      	str	w8, [x19, #0x38]
     3f8:      	b.ne	0x438 <gf_release+0x74>
     3fc:      	ldr	w8, [x19, #0x4c]
     400:      	cbz	w8, 0x458 <gf_release+0x94>
     404:      	ldr	w0, [x19, #0x48]
     408:      	str	wzr, [x19, #0x4c]
     40c:      	bl	0x40c <gf_release+0x48>
     410:      	ldr	w0, [x19, #0x48]
     414:      	mov	x1, x19
     418:      	strb	wzr, [x19, #0x70]
     41c:      	bl	0x41c <gf_release+0x58>
     420:      	ldr	w0, [x19, #0x3c]
     424:      	bl	0x424 <gf_release+0x60>
     428:      	ldr	w0, [x19, #0x40]
     42c:      	bl	0x42c <gf_release+0x68>
     430:      	mov	x0, x19
     434:      	bl	0x434 <gf_release+0x70>
     438:      	adrp	x0, 0x0 <.text>
     43c:      	add	x0, x0, #0x0
     440:      	bl	0x440 <gf_release+0x7c>
     444:      	mov	w0, wzr
     448:      	ldp	x20, x19, [sp, #0x10]
     44c:      	ldp	x29, x30, [sp], #0x20
     450:      	autiasp
     454:      	ret
     458:      	adrp	x0, 0x0 <.text>
     45c:      	add	x0, x0, #0x0
     460:      	bl	0x460 <gf_release+0x9c>
     464:      	b	0x410 <gf_release+0x4c>

0000000000000468 <gf_disable_irq>:
     468:      	paciasp
     46c:      	stp	x29, x30, [sp, #-0x10]!
     470:      	mov	x29, sp
     474:      	ldr	w8, [x0, #0x4c]
     478:      	cbz	w8, 0x498 <gf_disable_irq+0x30>
     47c:      	ldr	w8, [x0, #0x48]
     480:      	str	wzr, [x0, #0x4c]
     484:      	mov	w0, w8
     488:      	bl	0x488 <gf_disable_irq+0x20>
     48c:      	ldp	x29, x30, [sp], #0x10
     490:      	autiasp
     494:      	ret
     498:      	adrp	x0, 0x0 <.text>
     49c:      	add	x0, x0, #0x0
     4a0:      	bl	0x4a0 <gf_disable_irq+0x38>
     4a4:      	b	0x48c <gf_disable_irq+0x24>

00000000000004a8 <gf_enable_irq>:
     4a8:      	paciasp
     4ac:      	stp	x29, x30, [sp, #-0x20]!
     4b0:      	str	x19, [sp, #0x10]
     4b4:      	mov	x29, sp
     4b8:      	adrp	x8, 0x0 <.text>
     4bc:      	ldr	w8, [x8]
     4c0:      	cbnz	w8, 0x4ec <gf_enable_irq+0x44>
     4c4:      	adrp	x19, 0x0 <.text>
     4c8:      	add	x19, x19, #0x0
     4cc:      	ldr	w0, [x19]
     4d0:      	bl	0x4d0 <gf_enable_irq+0x28>
     4d4:      	mov	w8, #0x1                // =1
     4d8:      	str	w8, [x19, #0x4]
     4dc:      	ldr	x19, [sp, #0x10]
     4e0:      	ldp	x29, x30, [sp], #0x20
     4e4:      	autiasp
     4e8:      	ret
     4ec:      	adrp	x0, 0x0 <.text>
     4f0:      	add	x0, x0, #0x0
     4f4:      	bl	0x4f4 <gf_enable_irq+0x4c>
     4f8:      	b	0x4dc <gf_enable_irq+0x34>

00000000000004fc <_copy_to_user>:
     4fc:      	mrs	x9, SP_EL0
     500:      	ldrb	w8, [x9, #0x46]
     504:      	tbnz	w8, #0x5, 0x514 <_copy_to_user+0x18>
     508:      	ldr	x10, [x9]
     50c:      	mov	x8, x0
     510:      	tbz	w10, #0x1a, 0x51c <_copy_to_user+0x20>
     514:      	lsl	x8, x0, #8
     518:      	and	x8, x0, x8, asr #8
     51c:      	paciasp
     520:      	stp	x29, x30, [sp, #-0x10]!
     524:      	mov	x29, sp
     528:      	lsr	x10, x8, #39
     52c:      	mov	w8, #0x1                // =1
     530:      	cbnz	x10, 0x5a0 <_copy_to_user+0xa4>
     534:      	b	0x5b0 <_copy_to_user+0xb4>
     538:      	nop
     53c:      	mrs	x8, DAIF
     540:      	msr	DAIFSet, #0x3
     544:      	ldr	x9, [x9, #0x8]
     548:      	mrs	x10, TTBR1_EL1
     54c:      	mov	x11, x9
     550:      	bfxil	x11, x10, #0, #48
     554:      	msr	TTBR1_EL1, x11
     558:      	msr	TTBR0_EL1, x9
     55c:      	isb
     560:      	msr	DAIF, x8
     564:      	and	x0, x0, #0xff7fffffffffffff
     568:      	mov	w2, #0x1                // =1
     56c:      	bl	0x56c <_copy_to_user+0x70>
     570:      	mov	x8, x0
     574:      	b	0x5c0 <_copy_to_user+0xc4>
     578:      	nop
     57c:      	mrs	x9, DAIF
     580:      	msr	DAIFSet, #0x3
     584:      	mrs	x10, TTBR1_EL1
     588:      	and	x10, x10, #0xffffffffffff
     58c:      	sub	x11, x10, #0x1, lsl #12 // =0x1000
     590:      	msr	TTBR0_EL1, x11
     594:      	msr	TTBR1_EL1, x10
     598:      	isb
     59c:      	msr	DAIF, x9
     5a0:      	mov	x0, x8
     5a4:      	ldp	x29, x30, [sp], #0x10
     5a8:      	autiasp
     5ac:      	ret
     5b0:      	adrp	x8, 0x0 <.text>
     5b4:      	ldr	x8, [x8]
     5b8:      	tbnz	x8, #0x26, 0x564 <_copy_to_user+0x68>
     5bc:      	b	0x53c <_copy_to_user+0x40>
     5c0:      	adrp	x9, 0x0 <.text>
     5c4:      	ldr	x9, [x9]
     5c8:      	tbnz	x9, #0x26, 0x5a0 <_copy_to_user+0xa4>
     5cc:      	b	0x57c <_copy_to_user+0x80>

00000000000005d0 <_copy_from_user>:
     5d0:      	paciasp
     5d4:      	stp	x29, x30, [sp, #-0x20]!
     5d8:      	stp	x20, x19, [sp, #0x10]
     5dc:      	mov	x29, sp
     5e0:      	mrs	x8, SP_EL0
     5e4:      	ldrb	w9, [x8, #0x46]
     5e8:      	mov	x19, x0
     5ec:      	tbnz	w9, #0x5, 0x5fc <_copy_from_user+0x2c>
     5f0:      	ldr	x10, [x8]
     5f4:      	mov	x9, x1
     5f8:      	tbz	w10, #0x1a, 0x604 <_copy_from_user+0x34>
     5fc:      	lsl	x9, x1, #8
     600:      	and	x9, x1, x9, asr #8
     604:      	mov	x10, #0x7ffffffff8      // =549755813880
     608:      	cmp	x9, x10
     60c:      	b.hi	0x698 <_copy_from_user+0xc8>
     610:      	b	0x6b4 <_copy_from_user+0xe4>
     614:      	nop
     618:      	mrs	x9, DAIF
     61c:      	msr	DAIFSet, #0x3
     620:      	ldr	x8, [x8, #0x8]
     624:      	mrs	x10, TTBR1_EL1
     628:      	mov	x11, x8
     62c:      	bfxil	x11, x10, #0, #48
     630:      	msr	TTBR1_EL1, x11
     634:      	msr	TTBR0_EL1, x8
     638:      	isb
     63c:      	msr	DAIF, x9
     640:      	and	x1, x1, #0xff7fffffffffffff
     644:      	mov	x0, x19
     648:      	mov	w2, #0x8                // =8
     64c:      	bl	0x64c <_copy_from_user+0x7c>
     650:      	mov	x20, x0
     654:      	b	0x6c4 <_copy_from_user+0xf4>
     658:      	nop
     65c:      	mrs	x8, DAIF
     660:      	msr	DAIFSet, #0x3
     664:      	mrs	x9, TTBR1_EL1
     668:      	and	x9, x9, #0xffffffffffff
     66c:      	sub	x10, x9, #0x1, lsl #12  // =0x1000
     670:      	msr	TTBR0_EL1, x10
     674:      	msr	TTBR1_EL1, x9
     678:      	isb
     67c:      	msr	DAIF, x8
     680:      	cbnz	x20, 0x69c <_copy_from_user+0xcc>
     684:      	mov	x0, x20
     688:      	ldp	x20, x19, [sp, #0x10]
     68c:      	ldp	x29, x30, [sp], #0x20
     690:      	autiasp
     694:      	ret
     698:      	mov	w20, #0x8               // =8
     69c:      	sub	x8, x19, x20
     6a0:      	mov	w1, wzr
     6a4:      	mov	x2, x20
     6a8:      	add	x0, x8, #0x8
     6ac:      	bl	0x6ac <_copy_from_user+0xdc>
     6b0:      	b	0x684 <_copy_from_user+0xb4>
     6b4:      	adrp	x9, 0x0 <.text>
     6b8:      	ldr	x9, [x9]
     6bc:      	tbnz	x9, #0x26, 0x640 <_copy_from_user+0x70>
     6c0:      	b	0x618 <_copy_from_user+0x48>
     6c4:      	adrp	x8, 0x0 <.text>
     6c8:      	ldr	x8, [x8]
     6cc:      	tbnz	x8, #0x26, 0x680 <_copy_from_user+0xb0>
     6d0:      	b	0x65c <_copy_from_user+0x8c>
     6d4: f6 05 0f f9  	.word	0xf90f05f6

00000000000006d8 <gf_irq>:
     6d8:      	paciasp
     6dc:      	sub	sp, sp, #0x30
     6e0:      	stp	x29, x30, [sp, #0x10]
     6e4:      	str	x19, [sp, #0x20]
     6e8:      	add	x29, sp, #0x10
     6ec:      	mrs	x8, SP_EL0
     6f0:      	ldr	x8, [x8, #0x620]
     6f4:      	str	x8, [sp, #0x8]
     6f8:      	adrp	x8, 0x0 <.text>
     6fc:      	ldr	x0, [x8]
     700:      	mov	w8, #0x1                // =1
     704:      	str	w8, [sp, #0x4]
     708:      	cbz	x0, 0x718 <gf_irq+0x40>
     70c:      	mov	w1, #0x7d0              // =2000
     710:      	mov	w2, wzr
     714:      	bl	0x714 <gf_irq+0x3c>
     718:      	add	x0, sp, #0x4
     71c:      	bl	0x71c <gf_irq+0x44>
     720:      	adrp	x8, 0x0 <.text>
     724:      	add	x8, x8, #0x0
     728:      	ldrb	w9, [x8, #0x2]
     72c:      	cmp	w9, #0x1
     730:      	b.ne	0x7bc <gf_irq+0xe4>
     734:      	ldrb	w9, [x8]
     738:      	cmp	w9, #0x1
     73c:      	b.ne	0x7bc <gf_irq+0xe4>
     740:      	ldrb	w8, [x8, #0x1]
     744:      	cmp	w8, #0x1
     748:      	b.ne	0x7bc <gf_irq+0xe4>
     74c:      	adrp	x19, 0x0 <.text>
     750:      	add	x19, x19, #0x0
     754:      	mov	w1, #0x1                // =1
     758:      	ldr	x0, [x19]
     75c:      	mov	w2, #0x6a               // =106
     760:      	mov	w3, #0x1                // =1
     764:      	bl	0x764 <gf_irq+0x8c>
     768:      	ldr	x0, [x19]
     76c:      	mov	w1, wzr
     770:      	mov	w2, wzr
     774:      	mov	w3, wzr
     778:      	bl	0x778 <gf_irq+0xa0>
     77c:      	ldr	x0, [x19]
     780:      	mov	w1, #0x1                // =1
     784:      	mov	w2, #0x6a               // =106
     788:      	mov	w3, wzr
     78c:      	bl	0x78c <gf_irq+0xb4>
     790:      	ldr	x0, [x19]
     794:      	mov	w1, wzr
     798:      	mov	w2, wzr
     79c:      	mov	w3, wzr
     7a0:      	bl	0x7a0 <gf_irq+0xc8>
     7a4:      	adrp	x8, 0x0 <.text>
     7a8:      	add	x2, x19, #0x48
     7ac:      	mov	w0, #0x20               // =32
     7b0:      	ldr	x1, [x8]
     7b4:      	strb	wzr, [x19, #0x42]
     7b8:      	bl	0x7b8 <gf_irq+0xe0>
     7bc:      	mrs	x8, SP_EL0
     7c0:      	ldr	x8, [x8, #0x620]
     7c4:      	ldr	x9, [sp, #0x8]
     7c8:      	cmp	x8, x9
     7cc:      	b.ne	0x7e8 <gf_irq+0x110>
     7d0:      	mov	w0, #0x1                // =1
     7d4:      	ldp	x29, x30, [sp, #0x10]
     7d8:      	ldr	x19, [sp, #0x20]
     7dc:      	add	sp, sp, #0x30
     7e0:      	autiasp
     7e4:      	ret
     7e8:      	bl	0x7e8 <gf_irq+0x110>
     7ec: 91 16 df 63  	.word	0x63df1691

00000000000007f0 <gf_probe>:
     7f0:      	paciasp
     7f4:      	stp	x29, x30, [sp, #-0x50]!
     7f8:      	str	x25, [sp, #0x10]
     7fc:      	stp	x24, x23, [sp, #0x20]
     800:      	stp	x22, x21, [sp, #0x30]
     804:      	stp	x20, x19, [sp, #0x40]
     808:      	mov	x29, sp
     80c:      	adrp	x19, 0x0 <.text>
     810:      	add	x19, x19, #0x0
     814:      	mov	w20, #-0x16             // =-22
     818:      	add	x8, x19, #0x8
     81c:      	str	x8, [x19, #0x8]
     820:      	str	x8, [x19, #0x10]
     824:      	mov	x8, #-0x16              // =-22
     828:      	str	x0, [x19, #0x18]
     82c:      	movk	x8, #0xffea, lsl #32
     830:      	mov	x0, x19
     834:      	stur	x8, [x19, #0x3c]
     838:      	str	w20, [x19, #0x44]
     83c:      	strh	wzr, [x19, #0x70]
     840:      	strb	wzr, [x19, #0x72]
     844:      	bl	0x844 <gf_probe+0x54>
     848:      	cbnz	w0, 0xb0c <gf_probe+0x31c>
     84c:      	adrp	x0, 0x0 <.text>
     850:      	add	x0, x0, #0x0
     854:      	bl	0x854 <gf_probe+0x64>
     858:      	adrp	x8, 0x0 <.text>
     85c:      	ldr	x8, [x8]
     860:      	orr	x8, x8, #0xffffffff00000000
     864:      	mvn	x9, x8
     868:      	cmn	x8, #0x1
     86c:      	mov	w8, #0x20               // =32
     870:      	rbit	x9, x9
     874:      	clz	x9, x9
     878:      	csel	x20, x8, x9, eq
     87c:      	cmp	x20, #0x1f
     880:      	b.hi	0x8e0 <gf_probe+0xf0>
     884:      	adrp	x8, 0x0 <.text>
     888:      	adrp	x21, 0x0 <.text>
     88c:      	adrp	x4, 0x0 <.text>
     890:      	add	x4, x4, #0x0
     894:      	ldr	w8, [x8]
     898:      	ldr	x0, [x21]
     89c:      	mov	x3, x19
     8a0:      	orr	w2, w20, w8, lsl #20
     8a4:      	ldr	x8, [x19, #0x18]
     8a8:      	add	x1, x8, #0x10
     8ac:      	str	w2, [x19]
     8b0:      	bl	0x8b0 <gf_probe+0xc0>
     8b4:      	cmn	x0, #0xfff
     8b8:      	adrp	x22, 0x0 <.text>
     8bc:      	adrp	x23, 0x0 <.text>
     8c0:      	b.lo	0x8e8 <gf_probe+0xf8>
     8c4:      	and	x8, x0, #0xffffffff
     8c8:      	cbz	x8, 0x8e8 <gf_probe+0xf8>
     8cc:      	adrp	x0, 0x0 <.text>
     8d0:      	add	x0, x0, #0x0
     8d4:      	str	wzr, [x22]
     8d8:      	bl	0x8d8 <gf_probe+0xe8>
     8dc:      	b	0x984 <gf_probe+0x194>
     8e0:      	mov	w20, #-0x13             // =-19
     8e4:      	b	0xb00 <gf_probe+0x310>
     8e8:      	mov	w8, #0x1                // =1
     8ec:      	lsl	x8, x8, x20
     8f0:      	b	0xbcc <gf_probe+0x3dc>
     8f4:      	adrp	x9, 0x0 <.text>
     8f8:      	add	x9, x9, #0x0
     8fc:      	stset	x8, [x9]
     900:      	adrp	x8, 0x0 <.text>
     904:      	add	x8, x8, #0x0
     908:      	ldr	x2, [x8]
     90c:      	ldr	x9, [x2, #0x8]
     910:      	cmp	x9, x8
     914:      	b.ne	0xbb4 <gf_probe+0x3c4>
     918:      	adrp	x9, 0x0 <.text>
     91c:      	add	x9, x9, #0x0
     920:      	cmp	x9, x8
     924:      	b.eq	0xbb4 <gf_probe+0x3c4>
     928:      	cmp	x2, x9
     92c:      	b.eq	0xbb4 <gf_probe+0x3c4>
     930:      	str	x9, [x2, #0x8]
     934:      	stp	x2, x8, [x9]
     938:      	str	x9, [x8]
     93c:      	adrp	x0, 0x0 <.text>
     940:      	add	x0, x0, #0x0
     944:      	bl	0x944 <gf_probe+0x154>
     948:      	bl	0x948 <gf_probe+0x158>
     94c:      	str	x0, [x23]
     950:      	cbz	x0, 0xb68 <gf_probe+0x378>
     954:      	adrp	x8, 0x0 <.text>
     958:      	add	x8, x8, #0x0
     95c:      	mov	w9, #0x666              // =1638
     960:      	str	x8, [x0]
     964:      	ldr	x8, [x23]
     968:      	strh	w9, [x8, #0x1a]
     96c:      	mov	w9, #0x888              // =2184
     970:      	ldr	x8, [x23]
     974:      	strh	w9, [x8, #0x1c]
     978:      	ldr	x0, [x23]
     97c:      	bl	0x97c <gf_probe+0x18c>
     980:      	cbnz	w0, 0xb94 <gf_probe+0x3a4>
     984:      	adrp	x24, 0x0 <.text>
     988:      	add	x24, x24, #0x0
     98c:      	adrp	x1, 0x0 <.text>
     990:      	add	x1, x1, #0x0
     994:      	ldr	x8, [x24]
     998:      	add	x20, x8, #0x10
     99c:      	mov	x0, x20
     9a0:      	bl	0x9a0 <gf_probe+0x1b0>
     9a4:      	adrp	x25, 0x0 <.text>
     9a8:      	cmn	x0, #0xfff
     9ac:      	str	x0, [x24, #0x90]
     9b0:      	adrp	x24, 0x0 <.text>
     9b4:      	b.lo	0x9f0 <gf_probe+0x200>
     9b8:      	mov	w20, w0
     9bc:      	cbnz	w20, 0xa44 <gf_probe+0x254>
     9c0:      	mov	x0, x19
     9c4:      	bl	0x9c4 <gf_probe+0x1d4>
     9c8:      	ldr	x8, [x19, #0x18]
     9cc:      	str	w0, [x19, #0x48]
     9d0:      	adrp	x1, 0x0 <.text>
     9d4:      	add	x1, x1, #0x0
     9d8:      	add	x0, x8, #0x10
     9dc:      	bl	0x9dc <gf_probe+0x1ec>
     9e0:      	adrp	x8, 0x0 <.text>
     9e4:      	mov	w20, wzr
     9e8:      	str	x0, [x8]
     9ec:      	b	0xb18 <gf_probe+0x328>
     9f0:      	adrp	x1, 0x0 <.text>
     9f4:      	add	x1, x1, #0x0
     9f8:      	mov	x0, x20
     9fc:      	bl	0x9fc <gf_probe+0x20c>
     a00:      	cmn	x0, #0xfff
     a04:      	str	x0, [x24]
     a08:      	b.lo	0xa1c <gf_probe+0x22c>
     a0c:      	mov	x20, x0
     a10:      	cmn	w20, #0x13
     a14:      	b.ne	0x9bc <gf_probe+0x1cc>
     a18:      	str	xzr, [x24]
     a1c:      	ldr	x0, [x25]
     a20:      	mov	w1, #0xd40              // =3392
     a24:      	movk	w1, #0x3, lsl #16
     a28:      	bl	0xa28 <gf_probe+0x238>
     a2c:      	mov	w20, w0
     a30:      	cbnz	w0, 0xa44 <gf_probe+0x254>
     a34:      	ldr	x0, [x25]
     a38:      	bl	0xa38 <gf_probe+0x248>
     a3c:      	mov	w20, w0
     a40:      	cbz	w0, 0xb38 <gf_probe+0x348>
     a44:      	ldr	x0, [x25]
     a48:      	cbz	x0, 0xa58 <gf_probe+0x268>
     a4c:      	cmn	x0, #0x1, lsl #12       // =0x1000
     a50:      	b.hi	0xa58 <gf_probe+0x268>
     a54:      	bl	0xa54 <gf_probe+0x264>
     a58:      	ldr	x0, [x24]
     a5c:      	cbz	x0, 0xa6c <gf_probe+0x27c>
     a60:      	cmn	x0, #0x1, lsl #12       // =0x1000
     a64:      	b.hi	0xa6c <gf_probe+0x27c>
     a68:      	bl	0xa68 <gf_probe+0x278>
     a6c:      	ldr	x0, [x23]
     a70:      	bl	0xa70 <gf_probe+0x280>
     a74:      	str	xzr, [x23]
     a78:      	ldr	w8, [x22]
     a7c:      	cbz	w8, 0xb0c <gf_probe+0x31c>
     a80:      	adrp	x0, 0x0 <.text>
     a84:      	add	x0, x0, #0x0
     a88:      	bl	0xa88 <gf_probe+0x298>
     a8c:      	adrp	x9, 0x0 <.text>
     a90:      	add	x9, x9, #0x0
     a94:      	ldr	x8, [x9, #0x8]
     a98:      	ldr	x10, [x8]
     a9c:      	cmp	x10, x9
     aa0:      	b.ne	0xb84 <gf_probe+0x394>
     aa4:      	ldr	x10, [x9]
     aa8:      	ldr	x11, [x10, #0x8]
     aac:      	cmp	x11, x9
     ab0:      	b.ne	0xb84 <gf_probe+0x394>
     ab4:      	str	x8, [x10, #0x8]
     ab8:      	str	x10, [x8]
     abc:      	mov	x8, #0x100              // =256
     ac0:      	mov	w9, #0x22               // =34
     ac4:      	ldr	x0, [x21]
     ac8:      	movk	x8, #0xdead, lsl #48
     acc:      	ldr	w1, [x19]
     ad0:      	orr	x9, x8, x9
     ad4:      	stp	x8, x9, [x19, #0x8]
     ad8:      	bl	0xad8 <gf_probe+0x2e8>
     adc:      	ldr	w8, [x19]
     ae0:      	mov	w10, #0x1               // =1
     ae4:      	ubfx	x9, x8, #6, #14
     ae8:      	lsl	x8, x10, x8
     aec:      	b	0xbec <gf_probe+0x3fc>
     af0:      	adrp	x10, 0x0 <.text>
     af4:      	add	x10, x10, #0x0
     af8:      	add	x9, x10, x9, lsl #3
     afc:      	stclr	x8, [x9]
     b00:      	adrp	x0, 0x0 <.text>
     b04:      	add	x0, x0, #0x0
     b08:      	bl	0xb08 <gf_probe+0x318>
     b0c:      	mov	x0, x19
     b10:      	bl	0xb10 <gf_probe+0x320>
     b14:      	strb	wzr, [x19, #0x70]
     b18:      	mov	w0, w20
     b1c:      	ldp	x20, x19, [sp, #0x40]
     b20:      	ldr	x25, [sp, #0x10]
     b24:      	ldp	x22, x21, [sp, #0x30]
     b28:      	ldp	x24, x23, [sp, #0x20]
     b2c:      	ldp	x29, x30, [sp], #0x50
     b30:      	autiasp
     b34:      	ret
     b38:      	ldr	x0, [x24]
     b3c:      	cbz	x0, 0x9c0 <gf_probe+0x1d0>
     b40:      	mov	w1, #0xd40              // =3392
     b44:      	movk	w1, #0x3, lsl #16
     b48:      	bl	0xb48 <gf_probe+0x358>
     b4c:      	mov	w20, w0
     b50:      	cbnz	w0, 0xa44 <gf_probe+0x254>
     b54:      	ldr	x0, [x24]
     b58:      	bl	0xb58 <gf_probe+0x368>
     b5c:      	mov	w20, w0
     b60:      	cbnz	w0, 0xa44 <gf_probe+0x254>
     b64:      	b	0x9c0 <gf_probe+0x1d0>
     b68:      	adrp	x0, 0x0 <.text>
     b6c:      	add	x0, x0, #0x0
     b70:      	adrp	x1, 0x0 <.text>
     b74:      	add	x1, x1, #0x0
     b78:      	bl	0xb78 <gf_probe+0x388>
     b7c:      	mov	w20, #-0xc              // =-12
     b80:      	b	0xa78 <gf_probe+0x288>
     b84:      	adrp	x0, 0x0 <.text>
     b88:      	add	x0, x0, #0x0
     b8c:      	bl	0xb8c <gf_probe+0x39c>
     b90:      	b	0xabc <gf_probe+0x2cc>
     b94:      	mov	w20, w0
     b98:      	adrp	x0, 0x0 <.text>
     b9c:      	add	x0, x0, #0x0
     ba0:      	bl	0xba0 <gf_probe+0x3b0>
     ba4:      	ldr	x0, [x23]
     ba8:      	cbz	x0, 0xa78 <gf_probe+0x288>
     bac:      	bl	0xbac <gf_probe+0x3bc>
     bb0:      	b	0xa78 <gf_probe+0x288>
     bb4:      	adrp	x0, 0x0 <.text>
     bb8:      	add	x0, x0, #0x0
     bbc:      	adrp	x1, 0x0 <.text>
     bc0:      	add	x1, x1, #0x0
     bc4:      	bl	0xbc4 <gf_probe+0x3d4>
     bc8:      	b	0x93c <gf_probe+0x14c>
     bcc:      	adrp	x9, 0x0 <.text>
     bd0:      	add	x9, x9, #0x0
     bd4:      	prfm	pstl1strm, [x9]
     bd8:      	ldxr	x10, [x9]
     bdc:      	orr	x10, x10, x8
     be0:      	stxr	w11, x10, [x9]
     be4:      	cbnz	w11, 0xbd8 <gf_probe+0x3e8>
     be8:      	b	0x900 <gf_probe+0x110>
     bec:      	adrp	x10, 0x0 <.text>
     bf0:      	add	x10, x10, #0x0
     bf4:      	add	x9, x10, x9, lsl #3
     bf8:      	prfm	pstl1strm, [x9]
     bfc:      	ldxr	x10, [x9]
     c00:      	bic	x10, x10, x8
     c04:      	stxr	w11, x10, [x9]
     c08:      	cbnz	w11, 0xbfc <gf_probe+0x40c>
     c0c:      	b	0xb00 <gf_probe+0x310>
     c10: 91 16 df 63  	.word	0x63df1691

0000000000000c14 <gf_remove>:
     c14:      	paciasp
     c18:      	stp	x29, x30, [sp, #-0x20]!
     c1c:      	str	x19, [sp, #0x10]
     c20:      	mov	x29, sp
     c24:      	adrp	x8, 0x0 <.text>
     c28:      	ldr	x0, [x8]
     c2c:      	cbz	x0, 0xc3c <gf_remove+0x28>
     c30:      	cmn	x0, #0x1, lsl #12       // =0x1000
     c34:      	b.hi	0xc3c <gf_remove+0x28>
     c38:      	bl	0xc38 <gf_remove+0x24>
     c3c:      	adrp	x8, 0x0 <.text>
     c40:      	ldr	x0, [x8]
     c44:      	cbz	x0, 0xc54 <gf_remove+0x40>
     c48:      	cmn	x0, #0x1, lsl #12       // =0x1000
     c4c:      	b.hi	0xc54 <gf_remove+0x40>
     c50:      	bl	0xc50 <gf_remove+0x3c>
     c54:      	adrp	x19, 0x0 <.text>
     c58:      	ldr	x0, [x19]
     c5c:      	bl	0xc5c <gf_remove+0x48>
     c60:      	adrp	x8, 0x0 <.text>
     c64:      	str	xzr, [x19]
     c68:      	ldr	w0, [x8]
     c6c:      	cbz	w0, 0xc7c <gf_remove+0x68>
     c70:      	adrp	x1, 0x0 <.text>
     c74:      	add	x1, x1, #0x0
     c78:      	bl	0xc78 <gf_remove+0x64>
     c7c:      	adrp	x19, 0x0 <.text>
     c80:      	ldr	x0, [x19]
     c84:      	cbz	x0, 0xc90 <gf_remove+0x7c>
     c88:      	bl	0xc88 <gf_remove+0x74>
     c8c:      	ldr	x0, [x19]
     c90:      	adrp	x19, 0x0 <.text>
     c94:      	add	x19, x19, #0x0
     c98:      	bl	0xc98 <gf_remove+0x84>
     c9c:      	adrp	x0, 0x0 <.text>
     ca0:      	add	x0, x0, #0x0
     ca4:      	bl	0xca4 <gf_remove+0x90>
     ca8:      	adrp	x9, 0x0 <.text>
     cac:      	add	x9, x9, #0x0
     cb0:      	ldr	x8, [x9, #0x8]
     cb4:      	ldr	x10, [x8]
     cb8:      	cmp	x10, x9
     cbc:      	b.ne	0xd58 <gf_remove+0x144>
     cc0:      	ldr	x10, [x9]
     cc4:      	ldr	x11, [x10, #0x8]
     cc8:      	cmp	x11, x9
     ccc:      	b.ne	0xd58 <gf_remove+0x144>
     cd0:      	str	x8, [x10, #0x8]
     cd4:      	str	x10, [x8]
     cd8:      	mov	x8, #0x100              // =256
     cdc:      	adrp	x10, 0x0 <.text>
     ce0:      	mov	w9, #0x22               // =34
     ce4:      	movk	x8, #0xdead, lsl #48
     ce8:      	ldr	x0, [x10]
     cec:      	ldr	w1, [x19]
     cf0:      	orr	x9, x8, x9
     cf4:      	stp	x8, x9, [x19, #0x8]
     cf8:      	bl	0xcf8 <gf_remove+0xe4>
     cfc:      	ldr	w8, [x19]
     d00:      	mov	w10, #0x1               // =1
     d04:      	ubfx	x9, x8, #6, #14
     d08:      	lsl	x8, x10, x8
     d0c:      	b	0xd68 <gf_remove+0x154>
     d10:      	adrp	x10, 0x0 <.text>
     d14:      	add	x10, x10, #0x0
     d18:      	add	x9, x10, x9, lsl #3
     d1c:      	stclr	x8, [x9]
     d20:      	adrp	x8, 0x0 <.text>
     d24:      	ldr	w8, [x8]
     d28:      	cbnz	w8, 0xd38 <gf_remove+0x124>
     d2c:      	adrp	x0, 0x0 <.text>
     d30:      	add	x0, x0, #0x0
     d34:      	bl	0xd34 <gf_remove+0x120>
     d38:      	adrp	x0, 0x0 <.text>
     d3c:      	add	x0, x0, #0x0
     d40:      	bl	0xd40 <gf_remove+0x12c>
     d44:      	mov	w0, wzr
     d48:      	ldr	x19, [sp, #0x10]
     d4c:      	ldp	x29, x30, [sp], #0x20
     d50:      	autiasp
     d54:      	ret
     d58:      	adrp	x0, 0x0 <.text>
     d5c:      	add	x0, x0, #0x0
     d60:      	bl	0xd60 <gf_remove+0x14c>
     d64:      	b	0xcd8 <gf_remove+0xc4>
     d68:      	adrp	x10, 0x0 <.text>
     d6c:      	add	x10, x10, #0x0
     d70:      	add	x9, x10, x9, lsl #3
     d74:      	prfm	pstl1strm, [x9]
     d78:      	ldxr	x10, [x9]
     d7c:      	bic	x10, x10, x8
     d80:      	stxr	w11, x10, [x9]
     d84:      	cbnz	w11, 0xd78 <gf_remove+0x164>
     d88:      	b	0xd20 <gf_remove+0x10c>
     d8c:      	b	0x564 <_copy_to_user+0x68>
     d90:      	b	0x5a0 <_copy_to_user+0xa4>
     d94:      	b	0x640 <_copy_from_user+0x70>
     d98:      	b	0x680 <_copy_from_user+0xb0>
     d9c: 65 b4 b2 cf  	.word	0xcfb2b465

0000000000000da0 <gf_parse_dts>:
     da0:      	paciasp
     da4:      	stp	x29, x30, [sp, #-0x20]!
     da8:      	str	x19, [sp, #0x10]
     dac:      	mov	x29, sp
     db0:      	ldr	x8, [x0, #0x18]
     db4:      	mov	x19, x0
     db8:      	adrp	x1, 0x0 <.text>
     dbc:      	add	x1, x1, #0x0
     dc0:      	mov	w2, wzr
     dc4:      	ldr	x0, [x8, #0x310]
     dc8:      	bl	0xdc8 <gf_parse_dts+0x28>
     dcc:      	str	w0, [x19, #0x40]
     dd0:      	tbnz	w0, #0x1f, 0xe18 <gf_parse_dts+0x78>
     dd4:      	ldr	x8, [x19, #0x18]
     dd8:      	adrp	x1, 0x0 <.text>
     ddc:      	add	x1, x1, #0x0
     de0:      	mov	w2, wzr
     de4:      	ldr	x0, [x8, #0x310]
     de8:      	bl	0xde8 <gf_parse_dts+0x48>
     dec:      	mov	w1, w0
     df0:      	str	w0, [x19, #0x3c]
     df4:      	adrp	x0, 0x0 <.text>
     df8:      	add	x0, x0, #0x0
     dfc:      	bl	0xdfc <gf_parse_dts+0x5c>
     e00:      	ldr	w8, [x19, #0x3c]
     e04:      	mov	w0, wzr
     e08:      	tbz	w8, #0x1f, 0xe28 <gf_parse_dts+0x88>
     e0c:      	adrp	x0, 0x0 <.text>
     e10:      	add	x0, x0, #0x0
     e14:      	b	0xe20 <gf_parse_dts+0x80>
     e18:      	adrp	x0, 0x0 <.text>
     e1c:      	add	x0, x0, #0x0
     e20:      	bl	0xe20 <gf_parse_dts+0x80>
     e24:      	mov	w0, #-0x1               // =-1
     e28:      	ldr	x19, [sp, #0x10]
     e2c:      	ldp	x29, x30, [sp], #0x20
     e30:      	autiasp
     e34:      	ret
     e38: 66 36 e5 d9  	.word	0xd9e53666

0000000000000e3c <gf_cleanup>:
     e3c:      	paciasp
     e40:      	stp	x29, x30, [sp, #-0x20]!
     e44:      	str	x19, [sp, #0x10]
     e48:      	mov	x29, sp
     e4c:      	mov	x19, x0
     e50:      	adrp	x0, 0x0 <.text>
     e54:      	add	x0, x0, #0x0
     e58:      	adrp	x1, 0x0 <.text>
     e5c:      	add	x1, x1, #0x0
     e60:      	bl	0xe60 <gf_cleanup+0x24>
     e64:      	ldr	w0, [x19, #0x3c]
     e68:      	tbz	w0, #0x1f, 0xe84 <gf_cleanup+0x48>
     e6c:      	ldr	w0, [x19, #0x40]
     e70:      	tbz	w0, #0x1f, 0xe9c <gf_cleanup+0x60>
     e74:      	ldr	x19, [sp, #0x10]
     e78:      	ldp	x29, x30, [sp], #0x20
     e7c:      	autiasp
     e80:      	ret
     e84:      	bl	0xe84 <gf_cleanup+0x48>
     e88:      	adrp	x0, 0x0 <.text>
     e8c:      	add	x0, x0, #0x0
     e90:      	bl	0xe90 <gf_cleanup+0x54>
     e94:      	ldr	w0, [x19, #0x40]
     e98:      	tbnz	w0, #0x1f, 0xe74 <gf_cleanup+0x38>
     e9c:      	bl	0xe9c <gf_cleanup+0x60>
     ea0:      	adrp	x0, 0x0 <.text>
     ea4:      	add	x0, x0, #0x0
     ea8:      	bl	0xea8 <gf_cleanup+0x6c>
     eac:      	b	0xe74 <gf_cleanup+0x38>
     eb0: 65 b4 b2 cf  	.word	0xcfb2b465

0000000000000eb4 <gf_power_on>:
     eb4:      	paciasp
     eb8:      	stp	x29, x30, [sp, #-0x10]!
     ebc:      	mov	x29, sp
     ec0:      	mov	w0, #0xa                // =10
     ec4:      	bl	0xec4 <gf_power_on+0x10>
     ec8:      	mov	w0, wzr
     ecc:      	ldp	x29, x30, [sp], #0x10
     ed0:      	autiasp
     ed4:      	ret
     ed8: 65 b4 b2 cf  	.word	0xcfb2b465

0000000000000edc <gf_power_off>:
     edc:      	mov	w0, wzr
     ee0:      	ret
     ee4: 3c ac cb 5d  	.word	0x5dcbac3c

0000000000000ee8 <gf_hw_reset>:
     ee8:      	paciasp
     eec:      	stp	x29, x30, [sp, #-0x20]!
     ef0:      	stp	x20, x19, [sp, #0x10]
     ef4:      	mov	x29, sp
     ef8:      	cbnz	x0, 0xf10 <gf_hw_reset+0x28>
     efc:      	adrp	x0, 0x0 <.text>
     f00:      	add	x0, x0, #0x0
     f04:      	bl	0xf04 <gf_hw_reset+0x1c>
     f08:      	mov	w0, #-0x1               // =-1
     f0c:      	b	0xf78 <gf_hw_reset+0x90>
     f10:      	mov	x20, x0
     f14:      	ldr	w0, [x0, #0x40]
     f18:      	mov	w19, w1
     f1c:      	bl	0xf1c <gf_hw_reset+0x34>
     f20:      	mov	w1, wzr
     f24:      	bl	0xf24 <gf_hw_reset+0x3c>
     f28:      	mov	w0, #0x9c08             // =39944
     f2c:      	movk	w0, #0xc4, lsl #16
     f30:      	bl	0xf30 <gf_hw_reset+0x48>
     f34:      	ldr	w0, [x20, #0x40]
     f38:      	bl	0xf38 <gf_hw_reset+0x50>
     f3c:      	mov	w1, #0x1                // =1
     f40:      	bl	0xf40 <gf_hw_reset+0x58>
     f44:      	cbz	w19, 0xf60 <gf_hw_reset+0x78>
     f48:      	mov	w19, w19
     f4c:      	mov	w0, #0x8958             // =35160
     f50:      	sub	x19, x19, #0x1
     f54:      	movk	w0, #0x41, lsl #16
     f58:      	bl	0xf58 <gf_hw_reset+0x70>
     f5c:      	cbnz	x19, 0xf4c <gf_hw_reset+0x64>
     f60:      	adrp	x0, 0x0 <.text>
     f64:      	add	x0, x0, #0x0
     f68:      	adrp	x1, 0x0 <.text>
     f6c:      	add	x1, x1, #0x0
     f70:      	bl	0xf70 <gf_hw_reset+0x88>
     f74:      	mov	w0, wzr
     f78:      	ldp	x20, x19, [sp, #0x10]
     f7c:      	ldp	x29, x30, [sp], #0x20
     f80:      	autiasp
     f84:      	ret
     f88: 65 b4 b2 cf  	.word	0xcfb2b465

0000000000000f8c <gf_irq_num>:
     f8c:      	paciasp
     f90:      	stp	x29, x30, [sp, #-0x10]!
     f94:      	mov	x29, sp
     f98:      	cbz	x0, 0xfb4 <gf_irq_num+0x28>
     f9c:      	ldr	w0, [x0, #0x3c]
     fa0:      	bl	0xfa0 <gf_irq_num+0x14>
     fa4:      	bl	0xfa4 <gf_irq_num+0x18>
     fa8:      	ldp	x29, x30, [sp], #0x10
     fac:      	autiasp
     fb0:      	ret
     fb4:      	adrp	x0, 0x0 <.text>
     fb8:      	add	x0, x0, #0x0
     fbc:      	bl	0xfbc <gf_irq_num+0x30>
     fc0:      	mov	w0, #-0x1               // =-1
     fc4:      	b	0xfa8 <gf_irq_num+0x1c>
     fc8: 6b c7 ff dc  	.word	0xdcffc76b

0000000000000fcc <sendnlmsg>:
     fcc:      	cbz	x0, 0x10b0 <sendnlmsg+0xe4>
     fd0:      	paciasp
     fd4:      	stp	x29, x30, [sp, #-0x40]!
     fd8:      	str	x23, [sp, #0x10]
     fdc:      	stp	x22, x21, [sp, #0x20]
     fe0:      	stp	x20, x19, [sp, #0x30]
     fe4:      	mov	x29, sp
     fe8:      	adrp	x22, 0x0 <.text>
     fec:      	ldr	x8, [x22]
     ff0:      	cbz	x8, 0x109c <sendnlmsg+0xd0>
     ff4:      	adrp	x23, 0x0 <.text>
     ff8:      	ldr	w8, [x23]
     ffc:      	cbz	w8, 0x109c <sendnlmsg+0xd0>
    1000:      	mov	x19, x0
    1004:      	mov	w0, #0x30               // =48
    1008:      	mov	w1, #0xcc0              // =3264
    100c:      	mov	w2, wzr
    1010:      	mov	w3, #-0x1               // =-1
    1014:      	bl	0x1014 <sendnlmsg+0x48>
    1018:      	cbz	x0, 0x10b4 <sendnlmsg+0xe8>
    101c:      	mov	x20, x0
    1020:      	mov	x0, x19
    1024:      	bl	0x1024 <sendnlmsg+0x58>
    1028:      	ldr	w8, [x20, #0x74]
    102c:      	mov	x21, x0
    1030:      	cbz	w8, 0x103c <sendnlmsg+0x70>
    1034:      	mov	x0, xzr
    1038:      	b	0x1068 <sendnlmsg+0x9c>
    103c:      	ldp	w9, w8, [x20, #0xc8]
    1040:      	sub	w8, w8, w9
    1044:      	cmp	w8, #0x30
    1048:      	b.lt	0x1034 <sendnlmsg+0x68>
    104c:      	mov	x0, x20
    1050:      	mov	w1, wzr
    1054:      	mov	w2, wzr
    1058:      	mov	w3, wzr
    105c:      	mov	w4, #0x20               // =32
    1060:      	mov	w5, wzr
    1064:      	bl	0x1064 <sendnlmsg+0x98>
    1068:      	add	w8, w21, #0x1
    106c:      	add	x0, x0, #0x10
    1070:      	mov	x1, x19
    1074:      	sxtw	x2, w8
    1078:      	stur	xzr, [x20, #0x34]
    107c:      	strb	wzr, [x19, w21, sxtw]
    1080:      	bl	0x1080 <sendnlmsg+0xb4>
    1084:      	ldr	x0, [x22]
    1088:      	ldr	w2, [x23]
    108c:      	mov	x1, x20
    1090:      	mov	w3, #0x40               // =64
    1094:      	bl	0x1094 <sendnlmsg+0xc8>
    1098:      	cbz	w0, 0x10c4 <sendnlmsg+0xf8>
    109c:      	ldp	x20, x19, [sp, #0x30]
    10a0:      	ldr	x23, [sp, #0x10]
    10a4:      	ldp	x22, x21, [sp, #0x20]
    10a8:      	ldp	x29, x30, [sp], #0x40
    10ac:      	autiasp
    10b0:      	ret
    10b4:      	adrp	x0, 0x1000 <sendnlmsg+0x34>
    10b8:      	add	x0, x0, #0x0
    10bc:      	bl	0x10bc <sendnlmsg+0xf0>
    10c0:      	b	0x109c <sendnlmsg+0xd0>
    10c4:      	adrp	x0, 0x1000 <sendnlmsg+0x34>
    10c8:      	add	x0, x0, #0x0
    10cc:      	mov	w1, wzr
    10d0:      	bl	0x10d0 <sendnlmsg+0x104>
    10d4:      	b	0x109c <sendnlmsg+0xd0>
    10d8: 3a 48 ad 50  	.word	0x50ad483a

00000000000010dc <nl_data_ready>:
    10dc:      	paciasp
    10e0:      	stp	x29, x30, [sp, #-0x20]!
    10e4:      	str	x19, [sp, #0x10]
    10e8:      	mov	x29, sp
    10ec:      	mov	x19, x0
    10f0:      	add	x0, x0, #0xe4
    10f4:      	b	0x1150 <nl_data_ready+0x74>
    10f8:      	mov	w8, #0x1                // =1
    10fc:      	ldadd	w8, w8, [x0]
    1100:      	cbz	w8, 0x1168 <nl_data_ready+0x8c>
    1104:      	add	w9, w8, #0x1
    1108:      	orr	w8, w9, w8
    110c:      	tbnz	w8, #0x1f, 0x1148 <nl_data_ready+0x6c>
    1110:      	ldr	w8, [x19, #0x70]
    1114:      	cmp	w8, #0x10
    1118:      	b.lo	0x1138 <nl_data_ready+0x5c>
    111c:      	ldr	x8, [x19, #0xd8]
    1120:      	adrp	x9, 0x1000 <sendnlmsg+0x34>
    1124:      	mov	x0, x19
    1128:      	mov	w1, #0x2                // =2
    112c:      	ldr	w8, [x8, #0xc]
    1130:      	str	w8, [x9]
    1134:      	bl	0x1134 <nl_data_ready+0x58>
    1138:      	ldr	x19, [sp, #0x10]
    113c:      	ldp	x29, x30, [sp], #0x20
    1140:      	autiasp
    1144:      	ret
    1148:      	mov	w1, #0x1                // =1
    114c:      	b	0x116c <nl_data_ready+0x90>
    1150:      	prfm	pstl1strm, [x0]
    1154:      	ldxr	w8, [x0]
    1158:      	add	w9, w8, #0x1
    115c:      	stxr	w10, w9, [x0]
    1160:      	cbnz	w10, 0x1154 <nl_data_ready+0x78>
    1164:      	cbnz	w8, 0x1104 <nl_data_ready+0x28>
    1168:      	mov	w1, #0x2                // =2
    116c:      	bl	0x116c <nl_data_ready+0x90>
    1170:      	b	0x1110 <nl_data_ready+0x34>
    1174: a6 c5 b1 36  	.word	0x36b1c5a6

0000000000001178 <netlink_init>:
    1178:      	paciasp
    117c:      	sub	sp, sp, #0x50
    1180:      	stp	x29, x30, [sp, #0x40]
    1184:      	add	x29, sp, #0x40
    1188:      	mrs	x8, SP_EL0
    118c:      	adrp	x0, 0x1000 <sendnlmsg+0x34>
    1190:      	add	x0, x0, #0x0
    1194:      	ldr	x8, [x8, #0x620]
    1198:      	adrp	x2, 0x1000 <sendnlmsg+0x34>
    119c:      	add	x2, x2, #0x0
    11a0:      	add	x3, sp, #0x8
    11a4:      	mov	w1, #0x19               // =25
    11a8:      	stur	x8, [x29, #-0x8]
    11ac:      	adrp	x8, 0x1000 <sendnlmsg+0x34>
    11b0:      	add	x8, x8, #0x0
    11b4:      	stp	xzr, xzr, [sp, #0x28]
    11b8:      	stp	xzr, xzr, [sp, #0x18]
    11bc:      	stp	xzr, x8, [sp, #0x8]
    11c0:      	bl	0x11c0 <netlink_init+0x48>
    11c4:      	adrp	x8, 0x1000 <sendnlmsg+0x34>
    11c8:      	str	x0, [x8]
    11cc:      	cbz	x0, 0x11f8 <netlink_init+0x80>
    11d0:      	mov	w0, wzr
    11d4:      	mrs	x8, SP_EL0
    11d8:      	ldr	x8, [x8, #0x620]
    11dc:      	ldur	x9, [x29, #-0x8]
    11e0:      	cmp	x8, x9
    11e4:      	b.ne	0x120c <netlink_init+0x94>
    11e8:      	ldp	x29, x30, [sp, #0x40]
    11ec:      	add	sp, sp, #0x50
    11f0:      	autiasp
    11f4:      	ret
    11f8:      	adrp	x0, 0x1000 <sendnlmsg+0x34>
    11fc:      	add	x0, x0, #0x0
    1200:      	bl	0x1200 <netlink_init+0x88>
    1204:      	mov	w0, #0x1                // =1
    1208:      	b	0x11d4 <netlink_init+0x5c>
    120c:      	bl	0x120c <netlink_init+0x94>
    1210: 0c 67 40 a5  	.word	0xa540670c

0000000000001214 <netlink_exit>:
    1214:      	paciasp
    1218:      	stp	x29, x30, [sp, #-0x20]!
    121c:      	str	x19, [sp, #0x10]
    1220:      	mov	x29, sp
    1224:      	adrp	x19, 0x1000 <sendnlmsg+0x34>
    1228:      	ldr	x0, [x19]
    122c:      	cbz	x0, 0x1238 <netlink_exit+0x24>
    1230:      	bl	0x1230 <netlink_exit+0x1c>
    1234:      	str	xzr, [x19]
    1238:      	adrp	x0, 0x1000 <sendnlmsg+0x34>
    123c:      	add	x0, x0, #0x0
    1240:      	bl	0x1240 <netlink_exit+0x2c>
    1244:      	ldr	x19, [sp, #0x10]
    1248:      	ldp	x29, x30, [sp], #0x20
    124c:      	autiasp
    1250:      	ret

Disassembly of section .init.text:

0000000000000000 <.init.text>:
       0: a6 c5 b1 36  	.word	0x36b1c5a6

0000000000000004 <init_module>:
       4:      	paciasp
       8:      	stp	x29, x30, [sp, #-0x20]!
       c:      	stp	x20, x19, [sp, #0x10]
      10:      	mov	x29, sp
      14:      	adrp	x20, 0x0 <.init.text>
      18:      	adrp	x3, 0x0 <.init.text>
      1c:      	add	x3, x3, #0x0
      20:      	ldr	w0, [x20]
      24:      	adrp	x4, 0x0 <.init.text>
      28:      	add	x4, x4, #0x0
      2c:      	mov	w1, wzr
      30:      	mov	w2, #0x100              // =256
      34:      	bl	0x34 <init_module+0x30>
      38:      	mov	w19, w0
      3c:      	tbnz	w0, #0x1f, 0x94 <init_module+0x90>
      40:      	adrp	x0, 0x0 <.init.text>
      44:      	add	x0, x0, #0x0
      48:      	str	w19, [x20]
      4c:      	bl	0x4c <init_module+0x48>
      50:      	adrp	x19, 0x0 <.init.text>
      54:      	cmn	x0, #0xfff
      58:      	str	x0, [x19]
      5c:      	b.hs	0xa4 <init_module+0xa0>
      60:      	adrp	x0, 0x0 <.init.text>
      64:      	add	x0, x0, #0x0
      68:      	adrp	x1, 0x0 <.init.text>
      6c:      	add	x1, x1, #0x0
      70:      	bl	0x70 <init_module+0x6c>
      74:      	tbnz	w0, #0x1f, 0xd0 <init_module+0xcc>
      78:      	bl	0x78 <init_module+0x74>
      7c:      	mov	w19, wzr
      80:      	mov	w0, w19
      84:      	ldp	x20, x19, [sp, #0x10]
      88:      	ldp	x29, x30, [sp], #0x20
      8c:      	autiasp
      90:      	ret
      94:      	adrp	x0, 0x0 <.init.text>
      98:      	add	x0, x0, #0x0
      9c:      	bl	0x9c <init_module+0x98>
      a0:      	b	0x80 <init_module+0x7c>
      a4:      	adrp	x8, 0x0 <.init.text>
      a8:      	ldr	w0, [x20]
      ac:      	mov	w1, wzr
      b0:      	ldr	x3, [x8]
      b4:      	mov	w2, #0x100              // =256
      b8:      	bl	0xb8 <init_module+0xb4>
      bc:      	adrp	x0, 0x0 <.init.text>
      c0:      	add	x0, x0, #0x0
      c4:      	bl	0xc4 <init_module+0xc0>
      c8:      	ldr	w19, [x19]
      cc:      	b	0x80 <init_module+0x7c>
      d0:      	ldr	x0, [x19]
      d4:      	bl	0xd4 <init_module+0xd0>
      d8:      	adrp	x8, 0x0 <.init.text>
      dc:      	ldr	w0, [x20]
      e0:      	mov	w1, wzr
      e4:      	ldr	x3, [x8]
      e8:      	mov	w2, #0x100              // =256
      ec:      	bl	0xec <init_module+0xe8>
      f0:      	adrp	x0, 0x0 <.init.text>
      f4:      	add	x0, x0, #0x0
      f8:      	bl	0xf8 <init_module+0xf4>
      fc:      	b	0x78 <init_module+0x74>

Disassembly of section .exit.text:

0000000000000000 <.exit.text>:
       0: 0c 67 40 a5  	.word	0xa540670c

0000000000000004 <cleanup_module>:
       4:      	paciasp
       8:      	stp	x29, x30, [sp, #-0x20]!
       c:      	str	x19, [sp, #0x10]
      10:      	mov	x29, sp
      14:      	bl	0x14 <cleanup_module+0x10>
      18:      	adrp	x19, 0x0 <.exit.text>
      1c:      	add	x19, x19, #0x0
      20:      	mov	x0, x19
      24:      	bl	0x24 <cleanup_module+0x20>
      28:      	adrp	x8, 0x0 <.exit.text>
      2c:      	ldr	x0, [x8]
      30:      	bl	0x30 <cleanup_module+0x2c>
      34:      	adrp	x8, 0x0 <.exit.text>
      38:      	ldr	x3, [x19, #0x30]
      3c:      	mov	w1, wzr
      40:      	ldr	w0, [x8]
      44:      	mov	w2, #0x100              // =256
      48:      	bl	0x48 <cleanup_module+0x44>
      4c:      	ldr	x19, [sp, #0x10]
      50:      	ldp	x29, x30, [sp], #0x20
      54:      	autiasp
      58:      	ret
