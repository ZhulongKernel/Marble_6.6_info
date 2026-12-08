
stock/platform/lib/modules/goodix_3626.ko:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000000000 <__cfi_check>:
       0:      	bti	c
       4:      	mov	x8, #0xb5ac             // =46508
       8:      	movk	x8, #0x78e5, lsl #16
       c:      	movk	x8, #0xf8bc, lsl #32
      10:      	movk	x8, #0xff76, lsl #48
      14:      	cmp	x0, x8
      18:      	b.gt	0x88 <__cfi_check+0x88>
      1c:      	mov	x8, #0x848e             // =33934
      20:      	movk	x8, #0x472f, lsl #16
      24:      	movk	x8, #0xce70, lsl #32
      28:      	movk	x8, #0xcaa8, lsl #48
      2c:      	cmp	x0, x8
      30:      	b.le	0xf4 <__cfi_check+0xf4>
      34:      	mov	x8, #0x848f             // =33935
      38:      	movk	x8, #0x472f, lsl #16
      3c:      	movk	x8, #0xce70, lsl #32
      40:      	movk	x8, #0xcaa8, lsl #48
      44:      	cmp	x0, x8
      48:      	b.eq	0x16c <__cfi_check+0x16c>
      4c:      	mov	x8, #0xbc84             // =48260
      50:      	movk	x8, #0x3197, lsl #16
      54:      	movk	x8, #0x8ef2, lsl #32
      58:      	movk	x8, #0xd11f, lsl #48
      5c:      	cmp	x0, x8
      60:      	b.eq	0x178 <__cfi_check+0x178>
      64:      	mov	x8, #0x5ac8             // =23240
      68:      	movk	x8, #0xfc53, lsl #16
      6c:      	movk	x8, #0x7fe6, lsl #32
      70:      	movk	x8, #0xf723, lsl #48
      74:      	cmp	x0, x8
      78:      	b.ne	0x1c8 <__cfi_check+0x1c8>
      7c:      	adrp	x8, 0x0 <__cfi_check>
      80:      	add	x8, x8, #0x0
      84:      	b	0x1b8 <__cfi_check+0x1b8>
      88:      	mov	x8, #0x2444             // =9284
      8c:      	movk	x8, #0x2924, lsl #16
      90:      	movk	x8, #0xa43e, lsl #32
      94:      	movk	x8, #0x2b3, lsl #48
      98:      	cmp	x0, x8
      9c:      	b.le	0x130 <__cfi_check+0x130>
      a0:      	mov	x8, #0x2445             // =9285
      a4:      	movk	x8, #0x2924, lsl #16
      a8:      	movk	x8, #0xa43e, lsl #32
      ac:      	movk	x8, #0x2b3, lsl #48
      b0:      	cmp	x0, x8
      b4:      	b.eq	0x184 <__cfi_check+0x184>
      b8:      	mov	x8, #0x715e             // =29022
      bc:      	movk	x8, #0xfce1, lsl #16
      c0:      	movk	x8, #0x1453, lsl #32
      c4:      	movk	x8, #0x6813, lsl #48
      c8:      	cmp	x0, x8
      cc:      	b.eq	0x190 <__cfi_check+0x190>
      d0:      	mov	x8, #0xbcd5             // =48341
      d4:      	movk	x8, #0x7ad8, lsl #16
      d8:      	movk	x8, #0xa0fb, lsl #32
      dc:      	movk	x8, #0x7e04, lsl #48
      e0:      	cmp	x0, x8
      e4:      	b.ne	0x1c8 <__cfi_check+0x1c8>
      e8:      	adrp	x8, 0x0 <__cfi_check>
      ec:      	add	x8, x8, #0x0
      f0:      	b	0x1a4 <__cfi_check+0x1a4>
      f4:      	mov	x8, #0x39ec             // =14828
      f8:      	movk	x8, #0xca65, lsl #16
      fc:      	movk	x8, #0x61ad, lsl #32
     100:      	movk	x8, #0xaaf4, lsl #48
     104:      	cmp	x0, x8
     108:      	b.eq	0x19c <__cfi_check+0x19c>
     10c:      	mov	x8, #0x68d7             // =26839
     110:      	movk	x8, #0x911d, lsl #16
     114:      	movk	x8, #0x3f1d, lsl #32
     118:      	movk	x8, #0xc678, lsl #48
     11c:      	cmp	x0, x8
     120:      	b.ne	0x1c8 <__cfi_check+0x1c8>
     124:      	adrp	x8, 0x0 <__cfi_check>
     128:      	add	x8, x8, #0x0
     12c:      	b	0x1a4 <__cfi_check+0x1a4>
     130:      	mov	x8, #0xb5ad             // =46509
     134:      	movk	x8, #0x78e5, lsl #16
     138:      	movk	x8, #0xf8bc, lsl #32
     13c:      	movk	x8, #0xff76, lsl #48
     140:      	cmp	x0, x8
     144:      	b.eq	0x1b0 <__cfi_check+0x1b0>
     148:      	mov	x8, #0x197e             // =6526
     14c:      	movk	x8, #0x31c6, lsl #16
     150:      	movk	x8, #0xc87a, lsl #32
     154:      	movk	x8, #0x51, lsl #48
     158:      	cmp	x0, x8
     15c:      	b.ne	0x1c8 <__cfi_check+0x1c8>
     160:      	adrp	x8, 0x0 <__cfi_check>
     164:      	add	x8, x8, #0x0
     168:      	b	0x1a4 <__cfi_check+0x1a4>
     16c:      	adrp	x8, 0x0 <__cfi_check>
     170:      	add	x8, x8, #0x0
     174:      	b	0x1b8 <__cfi_check+0x1b8>
     178:      	adrp	x8, 0x0 <__cfi_check>
     17c:      	add	x8, x8, #0x0
     180:      	b	0x1a4 <__cfi_check+0x1a4>
     184:      	adrp	x8, 0x0 <__cfi_check>
     188:      	add	x8, x8, #0x0
     18c:      	b	0x1a4 <__cfi_check+0x1a4>
     190:      	adrp	x8, 0x0 <__cfi_check>
     194:      	add	x8, x8, #0x0
     198:      	b	0x1a4 <__cfi_check+0x1a4>
     19c:      	adrp	x8, 0x0 <__cfi_check>
     1a0:      	add	x8, x8, #0x0
     1a4:      	cmp	x1, x8
     1a8:      	b.ne	0x1c8 <__cfi_check+0x1c8>
     1ac:      	ret
     1b0:      	adrp	x8, 0x0 <__cfi_check>
     1b4:      	add	x8, x8, #0x0
     1b8:      	sub	x8, x1, x8
     1bc:      	ror	x8, x8, #0x3
     1c0:      	cmp	x8, #0x2
     1c4:      	b.lo	0x1ac <__cfi_check+0x1ac>
     1c8:      	paciasp
     1cc:      	str	x30, [sp, #-0x10]!
     1d0:      	mov	x0, x2
     1d4:      	bl	0x1d4 <__cfi_check+0x1d4>
     1d8:      	ldr	x30, [sp], #0x10
     1dc:      	autiasp
     1e0:      	ret
     1e4:      	paciasp
     1e8:      	brk	#0x1

00000000000001ec <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619>:
     1ec:      	paciasp
     1f0:      	sub	sp, sp, #0x50
     1f4:      	str	x30, [x18], #0x8
     1f8:      	stp	x29, x30, [sp, #0x20]
     1fc:      	str	x21, [sp, #0x30]
     200:      	stp	x20, x19, [sp, #0x40]
     204:      	add	x29, sp, #0x20
     208:      	adrp	x8, 0x0 <__cfi_check>
     20c:      	ldr	x8, [x8]
     210:      	and	w10, w1, #0xff00
     214:      	mov	w11, #0x6700            // =26368
     218:      	mov	w9, #0x19               // =25
     21c:      	cmp	w10, w11
     220:      	stur	x8, [x29, #-0x8]
     224:      	str	xzr, [sp, #0x10]
     228:      	str	wzr, [sp, #0xc]
     22c:      	strb	w9, [sp, #0x8]
     230:      	str	xzr, [sp]
     234:      	b.ne	0x28c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xa0>
     238:      	mov	x19, x2
     23c:      	mov	w20, w1
     240:      	tbnz	w1, #0x1f, 0x294 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xa8>
     244:      	tbz	w20, #0x1e, 0x2d4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xe8>
     248:      	mrs	x10, SP_EL0
     24c:      	ldrb	w11, [x10, #0x46]
     250:      	ldr	x8, [x10, #0x8]
     254:      	ubfx	w9, w20, #16, #14
     258:      	tbnz	w11, #0x5, 0x268 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x7c>
     25c:      	ldr	x11, [x10]
     260:      	mov	x10, x19
     264:      	tbz	w11, #0x1a, 0x270 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x84>
     268:      	lsl	x10, x19, #8
     26c:      	and	x10, x19, x10, asr #8
     270:      	adds	x10, x10, x9
     274:      	csel	x8, xzr, x8, hi
     278:      	csinv	x10, x10, xzr, lo
     27c:      	sbcs	xzr, x10, x8
     280:      	cset	x10, ls
     284:      	cbnz	x10, 0x2d4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xe8>
     288:      	b	0x3a8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1bc>
     28c:      	mov	x0, #-0x13              // =-19
     290:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     294:      	mrs	x10, SP_EL0
     298:      	ldrb	w11, [x10, #0x46]
     29c:      	ldr	x8, [x10, #0x8]
     2a0:      	ubfx	w9, w20, #16, #14
     2a4:      	tbnz	w11, #0x5, 0x2b4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xc8>
     2a8:      	ldr	x11, [x10]
     2ac:      	mov	x10, x19
     2b0:      	tbz	w11, #0x1a, 0x2bc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xd0>
     2b4:      	lsl	x10, x19, #8
     2b8:      	and	x10, x19, x10, asr #8
     2bc:      	adds	x10, x10, x9
     2c0:      	csel	x8, xzr, x8, hi
     2c4:      	csinv	x10, x10, xzr, lo
     2c8:      	sbcs	xzr, x10, x8
     2cc:      	cset	x10, ls
     2d0:      	cbz	x10, 0x3a8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1bc>
     2d4:      	adrp	x21, 0x0 <__cfi_check>
     2d8:      	ldrb	w8, [x21]
     2dc:      	cbz	w8, 0x3b0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1c4>
     2e0:      	mov	w8, #0x6704             // =26372
     2e4:      	movk	w8, #0x4004, lsl #16
     2e8:      	cmp	w20, w8
     2ec:      	mov	x0, xzr
     2f0:      	b.gt	0x32c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x140>
     2f4:      	mov	w8, #-0x6701            // =-26369
     2f8:      	add	w8, w20, w8
     2fc:      	cmp	w8, #0xb
     300:      	b.hi	0x3d0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1e4>
     304:      	adrp	x9, 0x0 <__cfi_check>
     308:      	add	x9, x9, #0x0
     30c:      	adr	x10, 0x30c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x120>
     310:      	ldrsw	x11, [x9, x8, lsl #2]
     314:      	add	x10, x10, x11
     318:      	br	x10
     31c:      	bti	j
     320:      	adrp	x0, 0x0 <__cfi_check>
     324:      	add	x0, x0, #0x0
     328:      	b	0x558 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x36c>
     32c:      	mov	w8, #0x670d             // =26381
     330:      	movk	w8, #0x4004, lsl #16
     334:      	cmp	w20, w8
     338:      	b.gt	0x350 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x164>
     33c:      	mov	w8, #0x6705             // =26373
     340:      	movk	w8, #0x4004, lsl #16
     344:      	cmp	w20, w8
     348:      	b.eq	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     34c:      	b	0x414 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x228>
     350:      	mov	w8, #0x670e             // =26382
     354:      	movk	w8, #0x4004, lsl #16
     358:      	cmp	w20, w8
     35c:      	b.eq	0x59c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x3b0>
     360:      	mov	w8, #0x6709             // =26377
     364:      	movk	w8, #0x4008, lsl #16
     368:      	cmp	w20, w8
     36c:      	b.eq	0x5fc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x410>
     370:      	mov	w8, #0x670d             // =26381
     374:      	movk	w8, #0x4008, lsl #16
     378:      	cmp	w20, w8
     37c:      	b.ne	0x414 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x228>
     380:      	adrp	x0, 0x0 <__cfi_check>
     384:      	adrp	x1, 0x0 <__cfi_check>
     388:      	add	x0, x0, #0x0
     38c:      	add	x1, x1, #0x0
     390:      	bl	0x390 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1a4>
     394:      	mov	x0, sp
     398:      	mov	w2, #0x8                // =8
     39c:      	mov	x1, x19
     3a0:      	bl	0x3a0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1b4>
     3a4:      	cbz	x0, 0x8cc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6e0>
     3a8:      	mov	x0, #-0xe               // =-14
     3ac:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     3b0:      	mov	w8, #-0x6707            // =-26375
     3b4:      	add	w8, w20, w8
     3b8:      	cmp	w8, #0x1
     3bc:      	b.hi	0x3fc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x210>
     3c0:      	adrp	x0, 0x0 <__cfi_check>
     3c4:      	add	x0, x0, #0x0
     3c8:      	bl	0x3c8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x1dc>
     3cc:      	b	0x2e0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0xf4>
     3d0:      	mov	w8, #0x6700             // =26368
     3d4:      	movk	w8, #0x8001, lsl #16
     3d8:      	cmp	w20, w8
     3dc:      	b.eq	0x710 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x524>
     3e0:      	mov	w8, #0x670b             // =26379
     3e4:      	movk	w8, #0x8001, lsl #16
     3e8:      	cmp	w20, w8
     3ec:      	b.ne	0x414 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x228>
     3f0:      	adrp	x0, 0x0 <__cfi_check>
     3f4:      	add	x0, x0, #0x0
     3f8:      	b	0x558 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x36c>
     3fc:      	adrp	x0, 0x0 <__cfi_check>
     400:      	and	w1, w20, #0xff
     404:      	add	x0, x0, #0x0
     408:      	bl	0x408 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x21c>
     40c:      	mov	x0, #-0x13              // =-19
     410:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     414:      	bti	j
     418:      	adrp	x0, 0x0 <__cfi_check>
     41c:      	add	x0, x0, #0x0
     420:      	mov	w1, w20
     424:      	bl	0x424 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x238>
     428:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     42c:      	bti	j
     430:      	adrp	x0, 0x0 <__cfi_check>
     434:      	adrp	x1, 0x0 <__cfi_check>
     438:      	add	x0, x0, #0x0
     43c:      	add	x1, x1, #0x0
     440:      	bl	0x440 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x254>
     444:      	adrp	x0, 0x0 <__cfi_check>
     448:      	add	x0, x0, #0x0
     44c:      	mov	w1, #0x3                // =3
     450:      	bl	0x450 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x264>
     454:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     458:      	bti	j
     45c:      	adrp	x0, 0x0 <__cfi_check>
     460:      	adrp	x1, 0x0 <__cfi_check>
     464:      	add	x0, x0, #0x0
     468:      	add	x1, x1, #0x0
     46c:      	bl	0x46c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x280>
     470:      	adrp	x8, 0x0 <__cfi_check>
     474:      	ldr	w8, [x8]
     478:      	cbnz	w8, 0x8ac <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6c0>
     47c:      	adrp	x19, 0x0 <__cfi_check>
     480:      	add	x19, x19, #0x0
     484:      	ldr	w0, [x19]
     488:      	bl	0x488 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x29c>
     48c:      	mov	w8, #0x1                // =1
     490:      	mov	x0, xzr
     494:      	str	w8, [x19, #0x4]
     498:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     49c:      	bti	j
     4a0:      	adrp	x0, 0x0 <__cfi_check>
     4a4:      	adrp	x1, 0x0 <__cfi_check>
     4a8:      	add	x0, x0, #0x0
     4ac:      	add	x1, x1, #0x0
     4b0:      	bl	0x4b0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x2c4>
     4b4:      	adrp	x8, 0x0 <__cfi_check>
     4b8:      	ldr	w8, [x8]
     4bc:      	cbz	w8, 0x8bc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6d0>
     4c0:      	adrp	x8, 0x0 <__cfi_check>
     4c4:      	add	x8, x8, #0x0
     4c8:      	ldr	w0, [x8]
     4cc:      	str	wzr, [x8, #0x4]
     4d0:      	bl	0x4d0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x2e4>
     4d4:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     4d8:      	bti	j
     4dc:      	adrp	x0, 0x0 <__cfi_check>
     4e0:      	adrp	x1, 0x0 <__cfi_check>
     4e4:      	add	x0, x0, #0x0
     4e8:      	add	x1, x1, #0x0
     4ec:      	bl	0x4ec <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x300>
     4f0:      	ldrb	w8, [x21]
     4f4:      	cmp	w8, #0x1
     4f8:      	b.ne	0x740 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x554>
     4fc:      	adrp	x0, 0x0 <__cfi_check>
     500:      	add	x0, x0, #0x0
     504:      	bl	0x504 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x318>
     508:      	b	0xad0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8e4>
     50c:      	bti	j
     510:      	adrp	x0, 0x0 <__cfi_check>
     514:      	adrp	x1, 0x0 <__cfi_check>
     518:      	add	x0, x0, #0x0
     51c:      	add	x1, x1, #0x0
     520:      	bl	0x520 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x334>
     524:      	ldrb	w8, [x21]
     528:      	cbnz	w8, 0x7b4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5c8>
     52c:      	adrp	x0, 0x0 <__cfi_check>
     530:      	add	x0, x0, #0x0
     534:      	bl	0x534 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x348>
     538:      	b	0x7c4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5d8>
     53c:      	bti	j
     540:      	adrp	x0, 0x0 <__cfi_check>
     544:      	add	x0, x0, #0x0
     548:      	b	0x558 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x36c>
     54c:      	bti	j
     550:      	adrp	x0, 0x0 <__cfi_check>
     554:      	add	x0, x0, #0x0
     558:      	adrp	x1, 0x0 <__cfi_check>
     55c:      	add	x1, x1, #0x0
     560:      	bl	0x560 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x374>
     564:      	mov	x0, xzr
     568:      	bti	j
     56c:      	adrp	x9, 0x0 <__cfi_check>
     570:      	ldur	x8, [x29, #-0x8]
     574:      	ldr	x9, [x9]
     578:      	cmp	x9, x8
     57c:      	b.ne	0xae0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8f4>
     580:      	ldp	x29, x30, [sp, #0x20]
     584:      	ldp	x20, x19, [sp, #0x40]
     588:      	ldr	x21, [sp, #0x30]
     58c:      	ldr	x30, [x18, #-0x8]!
     590:      	add	sp, sp, #0x50
     594:      	autiasp
     598:      	ret
     59c:      	adrp	x0, 0x0 <__cfi_check>
     5a0:      	adrp	x1, 0x0 <__cfi_check>
     5a4:      	add	x0, x0, #0x0
     5a8:      	add	x1, x1, #0x0
     5ac:      	bl	0x5ac <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x3c0>
     5b0:      	add	x0, sp, #0xc
     5b4:      	mov	w2, #0x4                // =4
     5b8:      	mov	x1, x19
     5bc:      	bl	0x5bc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x3d0>
     5c0:      	cbnz	x0, 0x7d0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5e4>
     5c4:      	ldr	w2, [sp, #0xc]
     5c8:      	sub	w8, w2, #0x1
     5cc:      	cmp	w8, #0x9
     5d0:      	b.hi	0x8fc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x710>
     5d4:      	adrp	x9, 0x0 <__cfi_check>
     5d8:      	add	x9, x9, #0x0
     5dc:      	adr	x10, 0x5dc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x3f0>
     5e0:      	ldrsw	x11, [x9, x8, lsl #2]
     5e4:      	add	x10, x10, x11
     5e8:      	br	x10
     5ec:      	bti	j
     5f0:      	adrp	x0, 0x0 <__cfi_check>
     5f4:      	add	x0, x0, #0x0
     5f8:      	b	0x924 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x738>
     5fc:      	add	x0, sp, #0x10
     600:      	mov	w2, #0x8                // =8
     604:      	mov	x1, x19
     608:      	bl	0x608 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x41c>
     60c:      	cbnz	x0, 0x7dc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5f0>
     610:      	ldr	w3, [sp, #0x10]
     614:      	sub	w8, w3, #0x1
     618:      	cmp	w8, #0x5
     61c:      	mov	w19, w3
     620:      	b.hi	0x640 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x454>
     624:      	mov	w9, #0x33               // =51
     628:      	lsr	w9, w9, w8
     62c:      	mov	w19, w3
     630:      	tbz	w9, #0x0, 0x640 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x454>
     634:      	adrp	x9, 0x0 <__cfi_check>
     638:      	add	x9, x9, #0x0
     63c:      	ldr	w19, [x9, w8, sxtw #2]
     640:      	ldr	w4, [sp, #0x14]
     644:      	adrp	x0, 0x0 <__cfi_check>
     648:      	adrp	x1, 0x0 <__cfi_check>
     64c:      	add	x0, x0, #0x0
     650:      	add	x1, x1, #0x0
     654:      	mov	w2, w19
     658:      	bl	0x658 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x46c>
     65c:      	ldr	w8, [sp, #0x10]
     660:      	cmp	w8, #0x5
     664:      	b.eq	0x670 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x484>
     668:      	cmp	w8, #0x2
     66c:      	b.ne	0x6d4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4e8>
     670:      	ldr	w9, [sp, #0x14]
     674:      	cmp	w9, #0x1
     678:      	b.ne	0x6d4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4e8>
     67c:      	adrp	x20, 0x0 <__cfi_check>
     680:      	ldr	x0, [x20]
     684:      	mov	w1, #0x1                // =1
     688:      	mov	w3, #0x1                // =1
     68c:      	mov	w2, w19
     690:      	bl	0x690 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4a4>
     694:      	ldr	x0, [x20]
     698:      	mov	w1, wzr
     69c:      	mov	w2, wzr
     6a0:      	mov	w3, wzr
     6a4:      	bl	0x6a4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4b8>
     6a8:      	ldr	x0, [x20]
     6ac:      	mov	w1, #0x1                // =1
     6b0:      	mov	w2, w19
     6b4:      	mov	w3, wzr
     6b8:      	bl	0x6b8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4cc>
     6bc:      	ldr	x0, [x20]
     6c0:      	mov	w1, wzr
     6c4:      	mov	w2, wzr
     6c8:      	mov	w3, wzr
     6cc:      	bl	0x6cc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4e0>
     6d0:      	ldr	w8, [sp, #0x10]
     6d4:      	cmp	w8, #0x6
     6d8:      	b.eq	0x6e4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x4f8>
     6dc:      	cmp	w8, #0x1
     6e0:      	b.ne	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     6e4:      	adrp	x0, 0x0 <__cfi_check>
     6e8:      	add	x0, x0, #0x0
     6ec:      	bl	0x6ec <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x500>
     6f0:      	ldr	w8, [sp, #0x14]
     6f4:      	adrp	x20, 0x0 <__cfi_check>
     6f8:      	ldr	x0, [x20]
     6fc:      	mov	w1, #0x1                // =1
     700:      	cmp	w8, #0x0
     704:      	cset	w3, ne
     708:      	mov	w2, w19
     70c:      	b	0xa68 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x87c>
     710:      	adrp	x0, 0x0 <__cfi_check>
     714:      	adrp	x1, 0x0 <__cfi_check>
     718:      	add	x0, x0, #0x0
     71c:      	add	x1, x1, #0x0
     720:      	bl	0x720 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x534>
     724:      	add	x1, sp, #0x8
     728:      	mov	x0, x19
     72c:      	bl	0x72c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x540>
     730:      	cmp	x0, #0x0
     734:      	mov	x8, #-0xe               // =-14
     738:      	csel	x0, xzr, x8, eq
     73c:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     740:      	adrp	x8, 0x0 <__cfi_check>
     744:      	ldr	x8, [x8]
     748:      	adrp	x0, 0x0 <__cfi_check>
     74c:      	add	x0, x0, #0x0
     750:      	add	x19, x8, #0x10
     754:      	bl	0x754 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x568>
     758:      	adrp	x1, 0x0 <__cfi_check>
     75c:      	add	x1, x1, #0x0
     760:      	mov	x0, x19
     764:      	bl	0x764 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x578>
     768:      	adrp	x20, 0x0 <__cfi_check>
     76c:      	cmn	x0, #0x1, lsl #12       // =0x1000
     770:      	str	x0, [x20]
     774:      	b.ls	0x7f0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x604>
     778:      	adrp	x0, 0x0 <__cfi_check>
     77c:      	adrp	x1, 0x0 <__cfi_check>
     780:      	add	x0, x0, #0x0
     784:      	add	x1, x1, #0x0
     788:      	bl	0x788 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x59c>
     78c:      	adrp	x0, 0x0 <__cfi_check>
     790:      	add	x0, x0, #0x0
     794:      	bl	0x794 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5a8>
     798:      	ldr	x19, [x20]
     79c:      	adrp	x0, 0x0 <__cfi_check>
     7a0:      	add	x0, x0, #0x0
     7a4:      	mov	x1, x19
     7a8:      	bl	0x7a8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5bc>
     7ac:      	cbz	w19, 0xac8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8dc>
     7b0:      	b	0xab8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8cc>
     7b4:      	adrp	x0, 0x0 <__cfi_check>
     7b8:      	add	x0, x0, #0x0
     7bc:      	bl	0x7bc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5d0>
     7c0:      	bl	0x7c0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5d4>
     7c4:      	mov	x0, xzr
     7c8:      	strb	wzr, [x21]
     7cc:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     7d0:      	adrp	x0, 0x0 <__cfi_check>
     7d4:      	add	x0, x0, #0x0
     7d8:      	b	0x7e4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5f8>
     7dc:      	adrp	x0, 0x0 <__cfi_check>
     7e0:      	add	x0, x0, #0x0
     7e4:      	bl	0x7e4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x5f8>
     7e8:      	mov	x0, #-0xe               // =-14
     7ec:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     7f0:      	adrp	x0, 0x0 <__cfi_check>
     7f4:      	adrp	x1, 0x0 <__cfi_check>
     7f8:      	add	x0, x0, #0x0
     7fc:      	add	x1, x1, #0x0
     800:      	bl	0x800 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x614>
     804:      	ldr	x0, [x20]
     808:      	bl	0x808 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x61c>
     80c:      	cbnz	w0, 0x84c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x660>
     810:      	ldr	x0, [x20]
     814:      	mov	w1, #0xd40              // =3392
     818:      	movk	w1, #0x3, lsl #16
     81c:      	bl	0x81c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x630>
     820:      	cbnz	w0, 0x884 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x698>
     824:      	ldr	x0, [x20]
     828:      	bl	0x828 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x63c>
     82c:      	cbnz	w0, 0xa84 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x898>
     830:      	adrp	x0, 0x0 <__cfi_check>
     834:      	add	x0, x0, #0x0
     838:      	bl	0x838 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x64c>
     83c:      	adrp	x0, 0x0 <__cfi_check>
     840:      	add	x0, x0, #0x0
     844:      	bl	0x844 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x658>
     848:      	b	0x870 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x684>
     84c:      	adrp	x1, 0x0 <__cfi_check>
     850:      	adrp	x2, 0x0 <__cfi_check>
     854:      	add	x1, x1, #0x0
     858:      	add	x2, x2, #0x0
     85c:      	mov	x0, x19
     860:      	bl	0x860 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x674>
     864:      	adrp	x0, 0x0 <__cfi_check>
     868:      	add	x0, x0, #0x0
     86c:      	bl	0x86c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x680>
     870:      	ldr	x1, [x20]
     874:      	adrp	x0, 0x0 <__cfi_check>
     878:      	add	x0, x0, #0x0
     87c:      	bl	0x87c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x690>
     880:      	b	0xac8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8dc>
     884:      	adrp	x1, 0x0 <__cfi_check>
     888:      	adrp	x2, 0x0 <__cfi_check>
     88c:      	add	x1, x1, #0x0
     890:      	add	x2, x2, #0x0
     894:      	mov	x0, x19
     898:      	bl	0x898 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6ac>
     89c:      	ldr	x0, [x20]
     8a0:      	bl	0x8a0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6b4>
     8a4:      	str	xzr, [x20]
     8a8:      	b	0xa9c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8b0>
     8ac:      	adrp	x0, 0x0 <__cfi_check>
     8b0:      	add	x0, x0, #0x0
     8b4:      	bl	0x8b4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6c8>
     8b8:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     8bc:      	adrp	x0, 0x0 <__cfi_check>
     8c0:      	add	x0, x0, #0x0
     8c4:      	bl	0x8c4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6d8>
     8c8:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     8cc:      	ldrb	w1, [sp]
     8d0:      	adrp	x0, 0x0 <__cfi_check>
     8d4:      	add	x0, x0, #0x0
     8d8:      	bl	0x8d8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6ec>
     8dc:      	ldrb	w1, [sp, #0x1]
     8e0:      	adrp	x0, 0x0 <__cfi_check>
     8e4:      	add	x0, x0, #0x0
     8e8:      	bl	0x8e8 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x6fc>
     8ec:      	ldrb	w1, [sp, #0x2]
     8f0:      	adrp	x0, 0x0 <__cfi_check>
     8f4:      	add	x0, x0, #0x0
     8f8:      	b	0x424 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x238>
     8fc:      	adrp	x0, 0x0 <__cfi_check>
     900:      	adrp	x1, 0x0 <__cfi_check>
     904:      	add	x0, x0, #0x0
     908:      	add	x1, x1, #0x0
     90c:      	bl	0x90c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x720>
     910:      	mov	w19, wzr
     914:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     918:      	bti	j
     91c:      	adrp	x0, 0x0 <__cfi_check>
     920:      	add	x0, x0, #0x0
     924:      	adrp	x1, 0x0 <__cfi_check>
     928:      	add	x1, x1, #0x0
     92c:      	b	0x560 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x374>
     930:      	bti	j
     934:      	adrp	x0, 0x0 <__cfi_check>
     938:      	adrp	x1, 0x0 <__cfi_check>
     93c:      	add	x0, x0, #0x0
     940:      	add	x1, x1, #0x0
     944:      	bl	0x944 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x758>
     948:      	mov	w19, #0x67              // =103
     94c:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     950:      	bti	j
     954:      	adrp	x0, 0x0 <__cfi_check>
     958:      	adrp	x1, 0x0 <__cfi_check>
     95c:      	add	x0, x0, #0x0
     960:      	add	x1, x1, #0x0
     964:      	bl	0x964 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x778>
     968:      	mov	w19, #0x6c              // =108
     96c:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     970:      	bti	j
     974:      	adrp	x0, 0x0 <__cfi_check>
     978:      	adrp	x1, 0x0 <__cfi_check>
     97c:      	add	x0, x0, #0x0
     980:      	add	x1, x1, #0x0
     984:      	bl	0x984 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x798>
     988:      	mov	w19, #0x69              // =105
     98c:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     990:      	bti	j
     994:      	adrp	x0, 0x0 <__cfi_check>
     998:      	adrp	x1, 0x0 <__cfi_check>
     99c:      	add	x0, x0, #0x0
     9a0:      	add	x1, x1, #0x0
     9a4:      	bl	0x9a4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x7b8>
     9a8:      	mov	w19, #0x6a              // =106
     9ac:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     9b0:      	bti	j
     9b4:      	adrp	x0, 0x0 <__cfi_check>
     9b8:      	adrp	x1, 0x0 <__cfi_check>
     9bc:      	add	x0, x0, #0x0
     9c0:      	add	x1, x1, #0x0
     9c4:      	bl	0x9c4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x7d8>
     9c8:      	mov	w19, #0x72              // =114
     9cc:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     9d0:      	bti	j
     9d4:      	adrp	x0, 0x0 <__cfi_check>
     9d8:      	adrp	x1, 0x0 <__cfi_check>
     9dc:      	add	x0, x0, #0x0
     9e0:      	add	x1, x1, #0x0
     9e4:      	bl	0x9e4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x7f8>
     9e8:      	mov	w19, #0xd8              // =216
     9ec:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     9f0:      	bti	j
     9f4:      	adrp	x0, 0x0 <__cfi_check>
     9f8:      	adrp	x1, 0x0 <__cfi_check>
     9fc:      	add	x0, x0, #0x0
     a00:      	add	x1, x1, #0x0
     a04:      	bl	0xa04 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x818>
     a08:      	mov	w19, #0xd9              // =217
     a0c:      	b	0xa2c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x840>
     a10:      	bti	j
     a14:      	adrp	x0, 0x0 <__cfi_check>
     a18:      	adrp	x1, 0x0 <__cfi_check>
     a1c:      	add	x0, x0, #0x0
     a20:      	add	x1, x1, #0x0
     a24:      	bl	0xa24 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x838>
     a28:      	mov	w19, #0x73              // =115
     a2c:      	adrp	x20, 0x0 <__cfi_check>
     a30:      	ldr	x0, [x20]
     a34:      	mov	w1, #0x1                // =1
     a38:      	mov	w3, #0x1                // =1
     a3c:      	mov	w2, w19
     a40:      	bl	0xa40 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x854>
     a44:      	ldr	x0, [x20]
     a48:      	mov	w1, wzr
     a4c:      	mov	w2, wzr
     a50:      	mov	w3, wzr
     a54:      	bl	0xa54 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x868>
     a58:      	ldr	x0, [x20]
     a5c:      	mov	w1, #0x1                // =1
     a60:      	mov	w2, w19
     a64:      	mov	w3, wzr
     a68:      	bl	0xa68 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x87c>
     a6c:      	ldr	x0, [x20]
     a70:      	mov	w1, wzr
     a74:      	mov	w2, wzr
     a78:      	mov	w3, wzr
     a7c:      	bl	0xa7c <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x890>
     a80:      	b	0x564 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x378>
     a84:      	adrp	x1, 0x0 <__cfi_check>
     a88:      	adrp	x2, 0x0 <__cfi_check>
     a8c:      	add	x1, x1, #0x0
     a90:      	add	x2, x2, #0x0
     a94:      	mov	x0, x19
     a98:      	bl	0xa98 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8ac>
     a9c:      	adrp	x0, 0x0 <__cfi_check>
     aa0:      	add	x0, x0, #0x0
     aa4:      	bl	0xaa4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8b8>
     aa8:      	ldr	x1, [x20]
     aac:      	adrp	x0, 0x0 <__cfi_check>
     ab0:      	add	x0, x0, #0x0
     ab4:      	bl	0xab4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8c8>
     ab8:      	adrp	x0, 0x0 <__cfi_check>
     abc:      	add	x0, x0, #0x0
     ac0:      	bl	0xac0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8d4>
     ac4:      	bl	0xac4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8d8>
     ac8:      	mov	w0, #0xa                // =10
     acc:      	bl	0xacc <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8e0>
     ad0:      	mov	w8, #0x1                // =1
     ad4:      	mov	x0, xzr
     ad8:      	strb	w8, [x21]
     adc:      	b	0x568 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x37c>
     ae0:      	bl	0xae0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x8f4>

0000000000000ae4 <gf_compat_ioctl$9422672c6e2f3b23ed01cf5c89af1619>:
     ae4:      	paciasp
     ae8:      	str	x30, [x18], #0x8
     aec:      	stp	x29, x30, [sp, #-0x10]!
     af0:      	mov	x29, sp
     af4:      	and	x2, x2, #0xffffffff
     af8:      	bl	0xaf8 <gf_compat_ioctl$9422672c6e2f3b23ed01cf5c89af1619+0x14>
     afc:      	ldp	x29, x30, [sp], #0x10
     b00:      	ldr	x30, [x18, #-0x8]!
     b04:      	autiasp
     b08:      	ret

0000000000000b0c <gf_open$9422672c6e2f3b23ed01cf5c89af1619>:
     b0c:      	paciasp
     b10:      	str	x30, [x18], #0x8
     b14:      	stp	x29, x30, [sp, #-0x30]!
     b18:      	stp	x22, x21, [sp, #0x10]
     b1c:      	stp	x20, x19, [sp, #0x20]
     b20:      	mov	x29, sp
     b24:      	mov	x20, x0
     b28:      	adrp	x0, 0x0 <__cfi_check>
     b2c:      	add	x0, x0, #0x0
     b30:      	mov	x19, x1
     b34:      	bl	0xb34 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x28>
     b38:      	adrp	x8, 0x0 <__cfi_check>
     b3c:      	add	x8, x8, #0x0
     b40:      	ldr	x22, [x8]
     b44:      	ldr	w9, [x20, #0x4c]
     b48:      	cmp	x22, x8
     b4c:      	b.eq	0xb6c <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x60>
     b50:      	mov	x21, x22
     b54:      	ldr	w10, [x21, #-0x8]!
     b58:      	cmp	w10, w9
     b5c:      	b.eq	0xb90 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x84>
     b60:      	ldr	x22, [x22]
     b64:      	cmp	x22, x8
     b68:      	b.ne	0xb50 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x44>
     b6c:      	adrp	x0, 0x0 <__cfi_check>
     b70:      	and	w1, w9, #0xfffff
     b74:      	add	x0, x0, #0x0
     b78:      	bl	0xb78 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x6c>
     b7c:      	mov	w19, #-0x6              // =-6
     b80:      	adrp	x0, 0x0 <__cfi_check>
     b84:      	add	x0, x0, #0x0
     b88:      	bl	0xb88 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x7c>
     b8c:      	b	0xc1c <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x110>
     b90:      	adrp	x0, 0x0 <__cfi_check>
     b94:      	add	x0, x0, #0x0
     b98:      	bl	0xb98 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x8c>
     b9c:      	ldr	w0, [x22, #0x38]
     ba0:      	adrp	x1, 0x0 <__cfi_check>
     ba4:      	add	x1, x1, #0x0
     ba8:      	bl	0xba8 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x9c>
     bac:      	cbnz	w0, 0xc38 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x12c>
     bb0:      	ldr	w0, [x22, #0x38]
     bb4:      	bl	0xbb4 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xa8>
     bb8:      	mov	w1, wzr
     bbc:      	bl	0xbbc <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xb0>
     bc0:      	ldr	w0, [x22, #0x34]
     bc4:      	adrp	x1, 0x0 <__cfi_check>
     bc8:      	add	x1, x1, #0x0
     bcc:      	bl	0xbcc <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xc0>
     bd0:      	cbnz	w0, 0xc60 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x154>
     bd4:      	ldr	w0, [x22, #0x34]
     bd8:      	bl	0xbd8 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xcc>
     bdc:      	bl	0xbdc <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xd0>
     be0:      	ldr	w0, [x22, #0x40]
     be4:      	adrp	x2, 0x0 <__cfi_check>
     be8:      	adrp	x4, 0x0 <__cfi_check>
     bec:      	add	x2, x2, #0x0
     bf0:      	add	x4, x4, #0x0
     bf4:      	mov	w3, #0x2001             // =8193
     bf8:      	mov	x1, xzr
     bfc:      	mov	x5, x21
     c00:      	bl	0xc00 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0xf4>
     c04:      	cbz	w0, 0xc88 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x17c>
     c08:      	ldr	w0, [x22, #0x34]
     c0c:      	bl	0xc0c <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x100>
     c10:      	ldr	w0, [x22, #0x38]
     c14:      	bl	0xc14 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x108>
     c18:      	mov	w19, #-0x1              // =-1
     c1c:      	mov	w0, w19
     c20:      	ldp	x20, x19, [sp, #0x20]
     c24:      	ldp	x22, x21, [sp, #0x10]
     c28:      	ldp	x29, x30, [sp], #0x30
     c2c:      	ldr	x30, [x18, #-0x8]!
     c30:      	autiasp
     c34:      	ret
     c38:      	ldr	x8, [x22, #0x10]
     c3c:      	adrp	x1, 0x0 <__cfi_check>
     c40:      	mov	w2, w0
     c44:      	add	x1, x1, #0x0
     c48:      	add	x0, x8, #0x10
     c4c:      	bl	0xc4c <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x140>
     c50:      	adrp	x0, 0x0 <__cfi_check>
     c54:      	add	x0, x0, #0x0
     c58:      	bl	0xc58 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x14c>
     c5c:      	b	0xc18 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x10c>
     c60:      	ldr	x8, [x22, #0x10]
     c64:      	adrp	x1, 0x0 <__cfi_check>
     c68:      	mov	w2, w0
     c6c:      	add	x1, x1, #0x0
     c70:      	add	x0, x8, #0x10
     c74:      	bl	0xc74 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x168>
     c78:      	adrp	x0, 0x0 <__cfi_check>
     c7c:      	add	x0, x0, #0x0
     c80:      	bl	0xc80 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x174>
     c84:      	b	0xc10 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x104>
     c88:      	ldr	w0, [x22, #0x40]
     c8c:      	mov	w1, #0x1                // =1
     c90:      	bl	0xc90 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x184>
     c94:      	ldr	w0, [x22, #0x40]
     c98:      	str	wzr, [x22, #0x44]
     c9c:      	bl	0xc9c <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x190>
     ca0:      	ldr	w8, [x22, #0x30]
     ca4:      	mov	x0, x20
     ca8:      	mov	x1, x19
     cac:      	add	w8, w8, #0x1
     cb0:      	str	w8, [x22, #0x30]
     cb4:      	str	x21, [x19, #0xd8]
     cb8:      	bl	0xcb8 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x1ac>
     cbc:      	ldr	w1, [x22, #0x40]
     cc0:      	adrp	x0, 0x0 <__cfi_check>
     cc4:      	add	x0, x0, #0x0
     cc8:      	bl	0xcc8 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x1bc>
     ccc:      	ldr	x1, [x22, #0x50]
     cd0:      	mov	w19, wzr
     cd4:      	cbz	x1, 0xb80 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x74>
     cd8:      	add	x2, x22, #0x58
     cdc:      	mov	w0, #0x20               // =32
     ce0:      	mov	w3, #0x4e2              // =1250
     ce4:      	bl	0xce4 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x1d8>
     ce8:      	adrp	x0, 0x0 <__cfi_check>
     cec:      	adrp	x1, 0x0 <__cfi_check>
     cf0:      	add	x0, x0, #0x0
     cf4:      	add	x1, x1, #0x0
     cf8:      	bl	0xcf8 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x1ec>
     cfc:      	mov	w19, wzr
     d00:      	b	0xb80 <gf_open$9422672c6e2f3b23ed01cf5c89af1619+0x74>

0000000000000d04 <gf_release$9422672c6e2f3b23ed01cf5c89af1619>:
     d04:      	paciasp
     d08:      	str	x30, [x18], #0x8
     d0c:      	stp	x29, x30, [sp, #-0x20]!
     d10:      	stp	x20, x19, [sp, #0x10]
     d14:      	mov	x29, sp
     d18:      	mov	x20, x1
     d1c:      	adrp	x0, 0x0 <__cfi_check>
     d20:      	adrp	x1, 0x0 <__cfi_check>
     d24:      	add	x0, x0, #0x0
     d28:      	add	x1, x1, #0x0
     d2c:      	bl	0xd2c <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x28>
     d30:      	adrp	x0, 0x0 <__cfi_check>
     d34:      	add	x0, x0, #0x0
     d38:      	bl	0xd38 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x34>
     d3c:      	ldr	x19, [x20, #0xd8]
     d40:      	str	xzr, [x20, #0xd8]
     d44:      	ldr	w8, [x19, #0x38]
     d48:      	subs	w8, w8, #0x1
     d4c:      	str	w8, [x19, #0x38]
     d50:      	b.eq	0xd80 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x7c>
     d54:      	ldr	x8, [x19, #0x58]
     d58:      	cbnz	x8, 0xdd0 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xcc>
     d5c:      	adrp	x0, 0x0 <__cfi_check>
     d60:      	add	x0, x0, #0x0
     d64:      	bl	0xd64 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x60>
     d68:      	ldp	x20, x19, [sp, #0x10]
     d6c:      	mov	w0, wzr
     d70:      	ldp	x29, x30, [sp], #0x20
     d74:      	ldr	x30, [x18, #-0x8]!
     d78:      	autiasp
     d7c:      	ret
     d80:      	ldr	w1, [x19, #0x48]
     d84:      	adrp	x0, 0x0 <__cfi_check>
     d88:      	add	x0, x0, #0x0
     d8c:      	bl	0xd8c <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x88>
     d90:      	ldr	w8, [x19, #0x4c]
     d94:      	cbz	w8, 0xdf0 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xec>
     d98:      	ldr	w0, [x19, #0x48]
     d9c:      	str	wzr, [x19, #0x4c]
     da0:      	bl	0xda0 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x9c>
     da4:      	ldr	w0, [x19, #0x48]
     da8:      	mov	x1, x19
     dac:      	strb	wzr, [x19, #0xe8]
     db0:      	bl	0xdb0 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xac>
     db4:      	ldr	w0, [x19, #0x3c]
     db8:      	bl	0xdb8 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xb4>
     dbc:      	ldr	w0, [x19, #0x40]
     dc0:      	bl	0xdc0 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xbc>
     dc4:      	bl	0xdc4 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xc0>
     dc8:      	ldr	x8, [x19, #0x58]
     dcc:      	cbz	x8, 0xd5c <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x58>
     dd0:      	add	x0, x19, #0x60
     dd4:      	bl	0xdd4 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xd0>
     dd8:      	adrp	x0, 0x0 <__cfi_check>
     ddc:      	adrp	x1, 0x0 <__cfi_check>
     de0:      	add	x0, x0, #0x0
     de4:      	add	x1, x1, #0x0
     de8:      	bl	0xde8 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xe4>
     dec:      	b	0xd5c <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0x58>
     df0:      	adrp	x0, 0x0 <__cfi_check>
     df4:      	add	x0, x0, #0x0
     df8:      	bl	0xdf8 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xf4>
     dfc:      	b	0xda4 <gf_release$9422672c6e2f3b23ed01cf5c89af1619+0xa0>

0000000000000e00 <disable_regulator_3V3>:
     e00:      	paciasp
     e04:      	str	x30, [x18], #0x8
     e08:      	stp	x29, x30, [sp, #-0x20]!
     e0c:      	str	x19, [sp, #0x10]
     e10:      	mov	x29, sp
     e14:      	adrp	x0, 0x0 <__cfi_check>
     e18:      	add	x0, x0, #0x0
     e1c:      	bl	0xe1c <disable_regulator_3V3+0x1c>
     e20:      	adrp	x19, 0x0 <__cfi_check>
     e24:      	ldr	x0, [x19]
     e28:      	cbnz	x0, 0xe38 <disable_regulator_3V3+0x38>
     e2c:      	adrp	x0, 0x0 <__cfi_check>
     e30:      	add	x0, x0, #0x0
     e34:      	b	0xe88 <disable_regulator_3V3+0x88>
     e38:      	bl	0xe38 <disable_regulator_3V3+0x38>
     e3c:      	cbz	w0, 0xe58 <disable_regulator_3V3+0x58>
     e40:      	adrp	x0, 0x0 <__cfi_check>
     e44:      	add	x0, x0, #0x0
     e48:      	bl	0xe48 <disable_regulator_3V3+0x48>
     e4c:      	ldr	x0, [x19]
     e50:      	bl	0xe50 <disable_regulator_3V3+0x50>
     e54:      	cbnz	w0, 0xe80 <disable_regulator_3V3+0x80>
     e58:      	ldr	x0, [x19]
     e5c:      	bl	0xe5c <disable_regulator_3V3+0x5c>
     e60:      	adrp	x0, 0x0 <__cfi_check>
     e64:      	add	x0, x0, #0x0
     e68:      	str	xzr, [x19]
     e6c:      	bl	0xe6c <disable_regulator_3V3+0x6c>
     e70:      	adrp	x0, 0x0 <__cfi_check>
     e74:      	add	x0, x0, #0x0
     e78:      	bl	0xe78 <disable_regulator_3V3+0x78>
     e7c:      	b	0xe98 <disable_regulator_3V3+0x98>
     e80:      	adrp	x0, 0x0 <__cfi_check>
     e84:      	add	x0, x0, #0x0
     e88:      	bl	0xe88 <disable_regulator_3V3+0x88>
     e8c:      	adrp	x0, 0x0 <__cfi_check>
     e90:      	add	x0, x0, #0x0
     e94:      	bl	0xe94 <disable_regulator_3V3+0x94>
     e98:      	ldr	x19, [sp, #0x10]
     e9c:      	ldp	x29, x30, [sp], #0x20
     ea0:      	ldr	x30, [x18, #-0x8]!
     ea4:      	autiasp
     ea8:      	ret

0000000000000eac <_copy_to_user>:
     eac:      	paciasp
     eb0:      	str	x30, [x18], #0x8
     eb4:      	stp	x29, x30, [sp, #-0x10]!
     eb8:      	mov	x29, sp
     ebc:      	mrs	x8, SP_EL0
     ec0:      	ldrb	w11, [x8, #0x46]
     ec4:      	ldr	x10, [x8, #0x8]
     ec8:      	lsl	x9, x0, #8
     ecc:      	tbnz	w11, #0x5, 0xedc <_copy_to_user+0x30>
     ed0:      	ldr	x12, [x8]
     ed4:      	mov	x11, x0
     ed8:      	tbz	w12, #0x1a, 0xee0 <_copy_to_user+0x34>
     edc:      	and	x11, x0, x9, asr #8
     ee0:      	adds	x11, x11, #0x1
     ee4:      	csel	x10, xzr, x10, hi
     ee8:      	csinv	x11, x11, xzr, lo
     eec:      	sbcs	xzr, x11, x10
     ef0:      	cset	x11, ls
     ef4:      	cbz	x11, 0xfa4 <_copy_to_user+0xf8>
     ef8:      	b	0xfb8 <_copy_to_user+0x10c>
     efc:      	nop
     f00:      	mrs	x10, DAIF
     f04:      	and	w11, w10, #0x80
     f08:      	cbnz	w11, 0xf18 <_copy_to_user+0x6c>
     f0c:      	nop
     f10:      	mov	w11, #0x60              // =96
     f14:      	msr	DAIFSet, #0x2
     f18:      	add	x11, x8, #0x10
     f1c:      	ldar	x11, [x11]
     f20:      	mov	x13, x11
     f24:      	mrs	x12, TTBR1_EL1
     f28:      	bfxil	x13, x12, #0, #48
     f2c:      	msr	TTBR1_EL1, x13
     f30:      	isb
     f34:      	msr	TTBR0_EL1, x11
     f38:      	isb
     f3c:      	msr	DAIF, x10
     f40:      	ldr	x10, [x8, #0x8]
     f44:      	and	x9, x0, x9, asr #8
     f48:      	bics	xzr, x9, x10
     f4c:      	csel	x8, x0, xzr, eq
     f50:      	csdb
     f54:      	mov	w2, #0x1                // =1
     f58:      	mov	x0, x8
     f5c:      	bl	0xf5c <_copy_to_user+0xb0>
     f60:      	b	0xfd4 <_copy_to_user+0x128>
     f64:      	nop
     f68:      	mrs	x8, DAIF
     f6c:      	and	w9, w8, #0x80
     f70:      	cbnz	w9, 0xf80 <_copy_to_user+0xd4>
     f74:      	nop
     f78:      	mov	w9, #0x60               // =96
     f7c:      	msr	DAIFSet, #0x2
     f80:      	mrs	x9, TTBR1_EL1
     f84:      	and	x9, x9, #0xffffffffffff
     f88:      	sub	x10, x9, #0x1, lsl #12  // =0x1000
     f8c:      	msr	TTBR0_EL1, x10
     f90:      	isb
     f94:      	msr	TTBR1_EL1, x9
     f98:      	isb
     f9c:      	msr	DAIF, x8
     fa0:      	b	0xfa8 <_copy_to_user+0xfc>
     fa4:      	mov	w0, #0x1                // =1
     fa8:      	ldp	x29, x30, [sp], #0x10
     fac:      	ldr	x30, [x18, #-0x8]!
     fb0:      	autiasp
     fb4:      	ret
     fb8:      	bti	j
     fbc:      	adrp	x10, 0x0 <__cfi_check>
     fc0:      	ldr	x10, [x10]
     fc4:      	tbz	w10, #0x4, 0xf00 <_copy_to_user+0x54>
     fc8:      	bti	j
     fcc:      	nop
     fd0:      	b	0xf40 <_copy_to_user+0x94>
     fd4:      	bti	j
     fd8:      	adrp	x8, 0x0 <__cfi_check>
     fdc:      	ldr	x8, [x8]
     fe0:      	tbz	w8, #0x4, 0xf68 <_copy_to_user+0xbc>
     fe4:      	bti	j
     fe8:      	nop
     fec:      	b	0xfa8 <_copy_to_user+0xfc>
     ff0:      	bti	j
     ff4:      	mov	w11, #0xa0              // =160
     ff8:      	b	0xf14 <_copy_to_user+0x68>
     ffc:      	bti	j
    1000:      	mov	w9, #0xa0               // =160
    1004:      	b	0xf7c <_copy_to_user+0xd0>
    1008:      	mrs	x10, ICC_PMR_EL1
    100c:      	eor	w11, w10, #0xe0
    1010:      	msr	ICC_PMR_EL1, x11
    1014:      	ldapr	x11, [x11]
    1018:      	msr	ICC_PMR_EL1, x10
    101c:      	mrs	x8, ICC_PMR_EL1
    1020:      	eor	w9, w8, #0xe0
    1024:      	msr	ICC_PMR_EL1, x9
    1028:      	msr	ICC_PMR_EL1, x8
    102c:      	msr	PAN, #0x0
    1030:      	msr	PAN, #0x1

0000000000001034 <_copy_from_user>:
    1034:      	paciasp
    1038:      	str	x30, [x18], #0x8
    103c:      	stp	x29, x30, [sp, #-0x30]!
    1040:      	str	x21, [sp, #0x10]
    1044:      	stp	x20, x19, [sp, #0x20]
    1048:      	mov	x29, sp
    104c:      	mrs	x8, SP_EL0
    1050:      	ldrb	w11, [x8, #0x46]
    1054:      	ldr	x10, [x8, #0x8]
    1058:      	mov	x19, x2
    105c:      	mov	x20, x0
    1060:      	lsl	x9, x1, #8
    1064:      	tbnz	w11, #0x5, 0x1074 <_copy_from_user+0x40>
    1068:      	ldr	x12, [x8]
    106c:      	mov	x11, x1
    1070:      	tbz	w12, #0x1a, 0x1078 <_copy_from_user+0x44>
    1074:      	and	x11, x1, x9, asr #8
    1078:      	mov	x21, x19
    107c:      	adds	x11, x11, x19
    1080:      	csel	x10, xzr, x10, hi
    1084:      	csinv	x11, x11, xzr, lo
    1088:      	sbcs	xzr, x11, x10
    108c:      	cset	x11, ls
    1090:      	cbz	x11, 0x1144 <_copy_from_user+0x110>
    1094:      	b	0x1164 <_copy_from_user+0x130>
    1098:      	nop
    109c:      	mrs	x10, DAIF
    10a0:      	and	w11, w10, #0x80
    10a4:      	cbnz	w11, 0x10b4 <_copy_from_user+0x80>
    10a8:      	nop
    10ac:      	mov	w11, #0x60              // =96
    10b0:      	msr	DAIFSet, #0x2
    10b4:      	add	x11, x8, #0x10
    10b8:      	ldar	x11, [x11]
    10bc:      	mov	x13, x11
    10c0:      	mrs	x12, TTBR1_EL1
    10c4:      	bfxil	x13, x12, #0, #48
    10c8:      	msr	TTBR1_EL1, x13
    10cc:      	isb
    10d0:      	msr	TTBR0_EL1, x11
    10d4:      	isb
    10d8:      	msr	DAIF, x10
    10dc:      	ldr	x10, [x8, #0x8]
    10e0:      	and	x9, x1, x9, asr #8
    10e4:      	bics	xzr, x9, x10
    10e8:      	csel	x8, x1, xzr, eq
    10ec:      	csdb
    10f0:      	mov	x0, x20
    10f4:      	mov	x1, x8
    10f8:      	mov	x2, x19
    10fc:      	bl	0x10fc <_copy_from_user+0xc8>
    1100:      	mov	x21, x0
    1104:      	b	0x1180 <_copy_from_user+0x14c>
    1108:      	nop
    110c:      	mrs	x8, DAIF
    1110:      	and	w9, w8, #0x80
    1114:      	cbnz	w9, 0x1124 <_copy_from_user+0xf0>
    1118:      	nop
    111c:      	mov	w9, #0x60               // =96
    1120:      	msr	DAIFSet, #0x2
    1124:      	mrs	x9, TTBR1_EL1
    1128:      	and	x9, x9, #0xffffffffffff
    112c:      	sub	x10, x9, #0x1, lsl #12  // =0x1000
    1130:      	msr	TTBR0_EL1, x10
    1134:      	isb
    1138:      	msr	TTBR1_EL1, x9
    113c:      	isb
    1140:      	msr	DAIF, x8
    1144:      	cbnz	x21, 0x119c <_copy_from_user+0x168>
    1148:      	mov	x0, x21
    114c:      	ldp	x20, x19, [sp, #0x20]
    1150:      	ldr	x21, [sp, #0x10]
    1154:      	ldp	x29, x30, [sp], #0x30
    1158:      	ldr	x30, [x18, #-0x8]!
    115c:      	autiasp
    1160:      	ret
    1164:      	bti	j
    1168:      	adrp	x10, 0x1000 <_copy_to_user+0x154>
    116c:      	ldr	x10, [x10]
    1170:      	tbz	w10, #0x4, 0x109c <_copy_from_user+0x68>
    1174:      	bti	j
    1178:      	nop
    117c:      	b	0x10dc <_copy_from_user+0xa8>
    1180:      	bti	j
    1184:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1188:      	ldr	x8, [x8]
    118c:      	tbz	w8, #0x4, 0x110c <_copy_from_user+0xd8>
    1190:      	bti	j
    1194:      	nop
    1198:      	cbz	x21, 0x1148 <_copy_from_user+0x114>
    119c:      	sub	x8, x19, x21
    11a0:      	add	x0, x20, x8
    11a4:      	mov	w1, wzr
    11a8:      	mov	x2, x21
    11ac:      	bl	0x11ac <_copy_from_user+0x178>
    11b0:      	b	0x1148 <_copy_from_user+0x114>
    11b4:      	bti	j
    11b8:      	mov	w11, #0xa0              // =160
    11bc:      	b	0x10b0 <_copy_from_user+0x7c>
    11c0:      	bti	j
    11c4:      	mov	w9, #0xa0               // =160
    11c8:      	b	0x1120 <_copy_from_user+0xec>
    11cc:      	mrs	x10, ICC_PMR_EL1
    11d0:      	eor	w11, w10, #0xe0
    11d4:      	msr	ICC_PMR_EL1, x11
    11d8:      	ldapr	x11, [x11]
    11dc:      	msr	ICC_PMR_EL1, x10
    11e0:      	mrs	x8, ICC_PMR_EL1
    11e4:      	eor	w9, w8, #0xe0
    11e8:      	msr	ICC_PMR_EL1, x9
    11ec:      	msr	ICC_PMR_EL1, x8
    11f0:      	msr	PAN, #0x0
    11f4:      	msr	PAN, #0x1

00000000000011f8 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619>:
    11f8:      	paciasp
    11fc:      	sub	sp, sp, #0x20
    1200:      	str	x30, [x18], #0x8
    1204:      	stp	x29, x30, [sp, #0x10]
    1208:      	add	x29, sp, #0x10
    120c:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1210:      	ldr	x8, [x8]
    1214:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1218:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    121c:      	mov	w9, #0x1                // =1
    1220:      	add	x0, x0, #0x0
    1224:      	add	x1, x1, #0x0
    1228:      	str	x8, [sp, #0x8]
    122c:      	str	w9, [sp, #0x4]
    1230:      	bl	0x1230 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x38>
    1234:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1238:      	ldr	x0, [x8]
    123c:      	cbz	x0, 0x124c <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x54>
    1240:      	mov	w1, #0x7d0              // =2000
    1244:      	mov	w2, wzr
    1248:      	bl	0x1248 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x50>
    124c:      	add	x0, sp, #0x4
    1250:      	bl	0x1250 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x58>
    1254:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1258:      	add	x8, x8, #0x0
    125c:      	ldrb	w9, [x8, #0x2]
    1260:      	cmp	w9, #0x1
    1264:      	b.ne	0x1288 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x90>
    1268:      	ldrb	w9, [x8]
    126c:      	cmp	w9, #0x1
    1270:      	b.ne	0x1288 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x90>
    1274:      	ldrb	w8, [x8, #0x1]
    1278:      	cmp	w8, #0x1
    127c:      	b.ne	0x1288 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0x90>
    1280:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1284:      	strb	wzr, [x8]
    1288:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    128c:      	ldr	x8, [sp, #0x8]
    1290:      	ldr	x9, [x9]
    1294:      	cmp	x9, x8
    1298:      	b.ne	0x12b4 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0xbc>
    129c:      	ldp	x29, x30, [sp, #0x10]
    12a0:      	ldr	x30, [x18, #-0x8]!
    12a4:      	mov	w0, #0x1                // =1
    12a8:      	add	sp, sp, #0x20
    12ac:      	autiasp
    12b0:      	ret
    12b4:      	bl	0x12b4 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619+0xbc>

00000000000012b8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619>:
    12b8:      	paciasp
    12bc:      	str	x30, [x18], #0x8
    12c0:      	stp	x29, x30, [sp, #-0x40]!
    12c4:      	stp	x24, x23, [sp, #0x10]
    12c8:      	stp	x22, x21, [sp, #0x20]
    12cc:      	stp	x20, x19, [sp, #0x30]
    12d0:      	mov	x29, sp
    12d4:      	adrp	x19, 0x1000 <_copy_to_user+0x154>
    12d8:      	add	x19, x19, #0x0
    12dc:      	mov	x8, #-0x16              // =-22
    12e0:      	add	x9, x19, #0x8
    12e4:      	movk	x8, #0xffea, lsl #32
    12e8:      	mov	w21, #-0x16             // =-22
    12ec:      	str	x9, [x19, #0x8]
    12f0:      	stp	x9, x0, [x19, #0x10]
    12f4:      	mov	x0, x19
    12f8:      	stur	x8, [x19, #0x3c]
    12fc:      	str	w21, [x19, #0x44]
    1300:      	strh	wzr, [x19, #0xe8]
    1304:      	strb	wzr, [x19, #0xea]
    1308:      	bl	0x1308 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x50>
    130c:      	cbz	w0, 0x133c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x84>
    1310:      	mov	x0, x19
    1314:      	bl	0x1314 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x5c>
    1318:      	strb	wzr, [x19, #0xe8]
    131c:      	mov	w0, w21
    1320:      	ldp	x20, x19, [sp, #0x30]
    1324:      	ldp	x22, x21, [sp, #0x20]
    1328:      	ldp	x24, x23, [sp, #0x10]
    132c:      	ldp	x29, x30, [sp], #0x40
    1330:      	ldr	x30, [x18, #-0x8]!
    1334:      	autiasp
    1338:      	ret
    133c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1340:      	add	x0, x0, #0x0
    1344:      	bl	0x1344 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x8c>
    1348:      	adrp	x20, 0x1000 <_copy_to_user+0x154>
    134c:      	add	x20, x20, #0x0
    1350:      	mov	w1, #0x20               // =32
    1354:      	mov	x0, x20
    1358:      	mov	x2, xzr
    135c:      	bl	0x135c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0xa4>
    1360:      	cmp	x0, #0x1f
    1364:      	b.hi	0x1438 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x180>
    1368:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    136c:      	ldr	w8, [x8]
    1370:      	adrp	x24, 0x1000 <_copy_to_user+0x154>
    1374:      	ldr	x9, [x19, #0x18]
    1378:      	mov	x22, x0
    137c:      	ldr	x0, [x24]
    1380:      	adrp	x4, 0x1000 <_copy_to_user+0x154>
    1384:      	orr	w2, w22, w8, lsl #20
    1388:      	add	x1, x9, #0x10
    138c:      	add	x4, x4, #0x0
    1390:      	mov	x3, x19
    1394:      	str	w2, [x19]
    1398:      	bl	0x1398 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    139c:      	cmn	x0, #0xfff
    13a0:      	b.lo	0x13ac <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0xf4>
    13a4:      	mov	x21, x0
    13a8:      	cbnz	w21, 0x1600 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x348>
    13ac:      	mov	w8, #0x1                // =1
    13b0:      	lsl	x8, x8, x22
    13b4:      	b	0x16c4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x40c>
    13b8:      	b	0x16c4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x40c>
    13bc:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    13c0:      	add	x9, x9, #0x0
    13c4:      	stset	x8, [x9]
    13c8:      	adrp	x21, 0x1000 <_copy_to_user+0x154>
    13cc:      	add	x21, x21, #0x0
    13d0:      	ldr	x23, [x21]
    13d4:      	adrp	x22, 0x1000 <_copy_to_user+0x154>
    13d8:      	add	x22, x22, #0x0
    13dc:      	mov	x0, x22
    13e0:      	mov	x1, x21
    13e4:      	mov	x2, x23
    13e8:      	bl	0x13e8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x130>
    13ec:      	tbz	w0, #0x0, 0x1400 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x148>
    13f0:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    13f4:      	str	x22, [x23, #0x8]
    13f8:      	stp	x23, x21, [x22]
    13fc:      	str	x22, [x8]
    1400:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1404:      	add	x0, x0, #0x0
    1408:      	bl	0x1408 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x150>
    140c:      	bl	0x140c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x154>
    1410:      	adrp	x22, 0x1000 <_copy_to_user+0x154>
    1414:      	str	x0, [x22]
    1418:      	cbnz	x0, 0x146c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1b4>
    141c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1420:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1424:      	add	x0, x0, #0x0
    1428:      	add	x1, x1, #0x0
    142c:      	bl	0x142c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x174>
    1430:      	mov	w21, #-0xc              // =-12
    1434:      	b	0x1568 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2b0>
    1438:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    143c:      	ldr	x8, [x8]
    1440:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1444:      	adrp	x2, 0x1000 <_copy_to_user+0x154>
    1448:      	add	x0, x0, #0x0
    144c:      	add	x1, x8, #0x10
    1450:      	add	x2, x2, #0x0
    1454:      	bl	0x1454 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x19c>
    1458:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    145c:      	add	x0, x0, #0x0
    1460:      	bl	0x1460 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1a8>
    1464:      	mov	w21, #-0x13             // =-19
    1468:      	b	0x1310 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x58>
    146c:      	adrp	x21, 0x1000 <_copy_to_user+0x154>
    1470:      	add	x21, x21, #0x0
    1474:      	ldp	w1, w2, [x21]
    1478:      	bl	0x1478 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1c0>
    147c:      	ldr	x0, [x22]
    1480:      	ldp	w1, w2, [x21, #0x8]
    1484:      	bl	0x1484 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1cc>
    1488:      	ldr	x0, [x22]
    148c:      	ldp	w1, w2, [x21, #0x10]
    1490:      	bl	0x1490 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1d8>
    1494:      	ldr	x0, [x22]
    1498:      	ldp	w1, w2, [x21, #0x18]
    149c:      	bl	0x149c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1e4>
    14a0:      	ldr	x0, [x22]
    14a4:      	ldp	w1, w2, [x21, #0x20]
    14a8:      	bl	0x14a8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1f0>
    14ac:      	ldr	x0, [x22]
    14b0:      	ldp	w1, w2, [x21, #0x28]
    14b4:      	bl	0x14b4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x1fc>
    14b8:      	ldr	x0, [x22]
    14bc:      	ldp	w1, w2, [x21, #0x30]
    14c0:      	bl	0x14c0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x208>
    14c4:      	ldr	x0, [x22]
    14c8:      	ldp	w1, w2, [x21, #0x38]
    14cc:      	bl	0x14cc <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x214>
    14d0:      	ldr	x0, [x22]
    14d4:      	ldp	w1, w2, [x21, #0x40]
    14d8:      	bl	0x14d8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x220>
    14dc:      	ldr	x0, [x22]
    14e0:      	ldp	w1, w2, [x21, #0x48]
    14e4:      	bl	0x14e4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x22c>
    14e8:      	ldr	x0, [x22]
    14ec:      	ldp	w1, w2, [x21, #0x50]
    14f0:      	bl	0x14f0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x238>
    14f4:      	ldr	x0, [x22]
    14f8:      	ldp	w1, w2, [x21, #0x58]
    14fc:      	bl	0x14fc <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x244>
    1500:      	ldr	x0, [x22]
    1504:      	ldp	w1, w2, [x21, #0x60]
    1508:      	bl	0x1508 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x250>
    150c:      	ldr	x0, [x22]
    1510:      	ldp	w1, w2, [x21, #0x68]
    1514:      	bl	0x1514 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x25c>
    1518:      	ldr	x8, [x22]
    151c:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    1520:      	add	x9, x9, #0x0
    1524:      	str	x9, [x8]
    1528:      	ldr	x8, [x22]
    152c:      	mov	w9, #0x666              // =1638
    1530:      	strh	w9, [x8, #0x1a]
    1534:      	ldr	x8, [x22]
    1538:      	mov	w9, #0x888              // =2184
    153c:      	strh	w9, [x8, #0x1c]
    1540:      	ldr	x0, [x22]
    1544:      	bl	0x1544 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x28c>
    1548:      	mov	w21, w0
    154c:      	cbz	w0, 0x1614 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x35c>
    1550:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1554:      	add	x0, x0, #0x0
    1558:      	bl	0x1558 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2a0>
    155c:      	ldr	x0, [x22]
    1560:      	cbz	x0, 0x1568 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2b0>
    1564:      	bl	0x1564 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2ac>
    1568:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    156c:      	ldr	w8, [x8]
    1570:      	cbz	w8, 0x1310 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x58>
    1574:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1578:      	add	x0, x0, #0x0
    157c:      	mov	w1, w21
    1580:      	bl	0x1580 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2c8>
    1584:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1588:      	add	x0, x0, #0x0
    158c:      	bl	0x158c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2d4>
    1590:      	adrp	x22, 0x1000 <_copy_to_user+0x154>
    1594:      	add	x22, x22, #0x0
    1598:      	mov	x0, x22
    159c:      	bl	0x159c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2e4>
    15a0:      	tbz	w0, #0x0, 0x15b0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x2f8>
    15a4:      	ldp	x9, x8, [x22]
    15a8:      	str	x8, [x9, #0x8]
    15ac:      	str	x9, [x8]
    15b0:      	ldr	x0, [x24]
    15b4:      	ldr	w1, [x19]
    15b8:      	mov	x8, #0x100              // =256
    15bc:      	movk	x8, #0xdead, lsl #48
    15c0:      	mov	w9, #0x22               // =34
    15c4:      	orr	x9, x8, x9
    15c8:      	stp	x8, x9, [x19, #0x8]
    15cc:      	bl	0x15cc <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x314>
    15d0:      	ldr	w9, [x19]
    15d4:      	mov	w10, #0x1               // =1
    15d8:      	ubfx	x8, x9, #6, #14
    15dc:      	add	x8, x20, x8, lsl #3
    15e0:      	lsl	x9, x10, x9
    15e4:      	b	0x16d8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x420>
    15e8:      	b	0x16d8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x420>
    15ec:      	stclr	x9, [x8]
    15f0:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    15f4:      	add	x0, x0, #0x0
    15f8:      	bl	0x15f8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x340>
    15fc:      	b	0x1310 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x58>
    1600:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1604:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1608:      	add	x0, x0, #0x0
    160c:      	str	wzr, [x8]
    1610:      	bl	0x1610 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x358>
    1614:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1618:      	adrp	x3, 0x1000 <_copy_to_user+0x154>
    161c:      	mov	w1, #0xa                // =10
    1620:      	add	x0, x0, #0x0
    1624:      	add	x3, x3, #0x0
    1628:      	movk	w1, #0xe, lsl #16
    162c:      	mov	w2, #0x1                // =1
    1630:      	bl	0x1630 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x378>
    1634:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1638:      	str	x0, [x8]
    163c:      	cbz	x0, 0x1680 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x3c8>
    1640:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1644:      	add	x8, x8, #0x0
    1648:      	mov	x9, #0xfffffffe0        // =68719476704
    164c:      	adrp	x10, 0x1000 <_copy_to_user+0x154>
    1650:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1654:      	add	x10, x10, #0x0
    1658:      	str	x9, [x8]
    165c:      	add	x9, x8, #0x8
    1660:      	add	x0, x8, #0x30
    1664:      	add	x1, x1, #0x0
    1668:      	mov	w2, #0x200000           // =2097152
    166c:      	mov	x3, xzr
    1670:      	mov	x4, xzr
    1674:      	str	x9, [x8, #0x8]
    1678:      	stp	x9, x10, [x8, #0x10]
    167c:      	bl	0x167c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x3c4>
    1680:      	mov	x0, x19
    1684:      	bl	0x1684 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x3cc>
    1688:      	ldr	x8, [x19, #0x18]
    168c:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1690:      	str	w0, [x19, #0x48]
    1694:      	add	x1, x1, #0x0
    1698:      	add	x0, x8, #0x10
    169c:      	bl	0x169c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x3e4>
    16a0:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    16a4:      	str	x0, [x8]
    16a8:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    16ac:      	add	x0, x0, #0x0
    16b0:      	mov	w1, #0x1                // =1
    16b4:      	mov	w2, #0x2                // =2
    16b8:      	mov	w3, #0x1                // =1
    16bc:      	bl	0x16bc <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x404>
    16c0:      	b	0x131c <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x64>
    16c4:      	bti	j
    16c8:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    16cc:      	add	x9, x9, #0x0
    16d0:      	b	0x16e4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x42c>
    16d4:      	b	0x13c8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x110>
    16d8:      	bti	j
    16dc:      	b	0x16fc <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x444>
    16e0:      	b	0x15f0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x338>
    16e4:      	prfm	pstl1strm, [x9]
    16e8:      	ldxr	x10, [x9]
    16ec:      	orr	x10, x10, x8
    16f0:      	stxr	w11, x10, [x9]
    16f4:      	cbnz	w11, 0x16e8 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x430>
    16f8:      	b	0x16d4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x41c>
    16fc:      	prfm	pstl1strm, [x8]
    1700:      	ldxr	x10, [x8]
    1704:      	bic	x10, x10, x9
    1708:      	stxr	w11, x10, [x8]
    170c:      	cbnz	w11, 0x1700 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x448>
    1710:      	b	0x16e0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619+0x428>

0000000000001714 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619>:
    1714:      	paciasp
    1718:      	str	x30, [x18], #0x8
    171c:      	stp	x29, x30, [sp, #-0x20]!
    1720:      	stp	x20, x19, [sp, #0x10]
    1724:      	mov	x29, sp
    1728:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    172c:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1730:      	add	x0, x0, #0x0
    1734:      	add	x1, x1, #0x0
    1738:      	bl	0x1738 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x24>
    173c:      	bl	0x173c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x28>
    1740:      	adrp	x19, 0x1000 <_copy_to_user+0x154>
    1744:      	ldr	x0, [x19]
    1748:      	bl	0x1748 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x34>
    174c:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1750:      	ldr	w0, [x8]
    1754:      	str	xzr, [x19]
    1758:      	cbz	w0, 0x1768 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x54>
    175c:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1760:      	add	x1, x1, #0x0
    1764:      	bl	0x1764 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x50>
    1768:      	adrp	x19, 0x1000 <_copy_to_user+0x154>
    176c:      	ldr	x0, [x19]
    1770:      	cbz	x0, 0x177c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x68>
    1774:      	bl	0x1774 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x60>
    1778:      	ldr	x0, [x19]
    177c:      	adrp	x20, 0x1000 <_copy_to_user+0x154>
    1780:      	add	x20, x20, #0x0
    1784:      	bl	0x1784 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x70>
    1788:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    178c:      	add	x0, x0, #0x0
    1790:      	bl	0x1790 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x7c>
    1794:      	adrp	x19, 0x1000 <_copy_to_user+0x154>
    1798:      	add	x19, x19, #0x0
    179c:      	mov	x0, x19
    17a0:      	bl	0x17a0 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x8c>
    17a4:      	tbz	w0, #0x0, 0x17b4 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0xa0>
    17a8:      	ldp	x9, x8, [x19]
    17ac:      	str	x8, [x9, #0x8]
    17b0:      	str	x9, [x8]
    17b4:      	adrp	x10, 0x1000 <_copy_to_user+0x154>
    17b8:      	ldr	x0, [x10]
    17bc:      	ldr	w1, [x20]
    17c0:      	mov	x8, #0x100              // =256
    17c4:      	movk	x8, #0xdead, lsl #48
    17c8:      	mov	w9, #0x22               // =34
    17cc:      	orr	x9, x8, x9
    17d0:      	stp	x8, x9, [x20, #0x8]
    17d4:      	bl	0x17d4 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0xc0>
    17d8:      	ldr	w9, [x20]
    17dc:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    17e0:      	add	x8, x8, #0x0
    17e4:      	mov	w10, #0x1               // =1
    17e8:      	ubfx	x11, x9, #6, #14
    17ec:      	add	x8, x8, x11, lsl #3
    17f0:      	lsl	x9, x10, x9
    17f4:      	b	0x1884 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x170>
    17f8:      	b	0x1884 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x170>
    17fc:      	stclr	x9, [x8]
    1800:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1804:      	ldr	w8, [x8]
    1808:      	cbnz	w8, 0x1818 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x104>
    180c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1810:      	add	x0, x0, #0x0
    1814:      	bl	0x1814 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x100>
    1818:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    181c:      	ldr	x0, [x8]
    1820:      	cbz	x0, 0x1828 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x114>
    1824:      	bl	0x1824 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x110>
    1828:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    182c:      	ldr	x8, [x8]
    1830:      	cbz	x8, 0x186c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x158>
    1834:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1838:      	ldr	x0, [x8]
    183c:      	cmn	x0, #0x1, lsl #12       // =0x1000
    1840:      	b.hi	0x186c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x158>
    1844:      	bl	0x1844 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x130>
    1848:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    184c:      	add	x0, x0, #0x0
    1850:      	bl	0x1850 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x13c>
    1854:      	ldp	x20, x19, [sp, #0x10]
    1858:      	mov	w0, wzr
    185c:      	ldp	x29, x30, [sp], #0x20
    1860:      	ldr	x30, [x18, #-0x8]!
    1864:      	autiasp
    1868:      	ret
    186c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1870:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1874:      	add	x0, x0, #0x0
    1878:      	add	x1, x1, #0x0
    187c:      	bl	0x187c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x168>
    1880:      	b	0x1848 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x134>
    1884:      	bti	j
    1888:      	b	0x1890 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x17c>
    188c:      	b	0x1800 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0xec>
    1890:      	prfm	pstl1strm, [x8]
    1894:      	ldxr	x10, [x8]
    1898:      	bic	x10, x10, x9
    189c:      	stxr	w11, x10, [x8]
    18a0:      	cbnz	w11, 0x1894 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x180>
    18a4:      	b	0x188c <gf_remove$9422672c6e2f3b23ed01cf5c89af1619+0x178>

00000000000018a8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619>:
    18a8:      	paciasp
    18ac:      	str	x30, [x18], #0x8
    18b0:      	stp	x29, x30, [sp, #-0x50]!
    18b4:      	stp	x26, x25, [sp, #0x10]
    18b8:      	stp	x24, x23, [sp, #0x20]
    18bc:      	stp	x22, x21, [sp, #0x30]
    18c0:      	stp	x20, x19, [sp, #0x40]
    18c4:      	mov	x29, sp
    18c8:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    18cc:      	mov	x19, x0
    18d0:      	add	x1, x1, #0x0
    18d4:      	mov	x0, xzr
    18d8:      	bl	0x18d8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x30>
    18dc:      	cbnz	x0, 0x18f8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x50>
    18e0:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    18e4:      	add	x0, x0, #0x0
    18e8:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    18ec:      	add	x1, x1, #0x0
    18f0:      	bl	0x18f0 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x48>
    18f4:      	b	0x1a0c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x164>
    18f8:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    18fc:      	add	x1, x1, #0x0
    1900:      	mov	x2, xzr
    1904:      	mov	x20, x0
    1908:      	bl	0x1908 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x60>
    190c:      	mov	w21, w0
    1910:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1914:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1918:      	add	x0, x0, #0x0
    191c:      	add	x1, x1, #0x0
    1920:      	mov	w2, w21
    1924:      	bl	0x1924 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x7c>
    1928:      	cmp	w21, #0x1
    192c:      	adrp	x26, 0x1000 <_copy_to_user+0x154>
    1930:      	b.lt	0x1988 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    1934:      	adrp	x23, 0x1000 <_copy_to_user+0x154>
    1938:      	adrp	x24, 0x1000 <_copy_to_user+0x154>
    193c:      	adrp	x25, 0x1000 <_copy_to_user+0x154>
    1940:      	mov	w22, wzr
    1944:      	add	x23, x23, #0x0
    1948:      	add	x24, x24, #0x0
    194c:      	add	x25, x25, #0x0
    1950:      	mov	x0, x20
    1954:      	mov	x1, x23
    1958:      	mov	w2, w22
    195c:      	bl	0x195c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xb4>
    1960:      	bl	0x1960 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xb8>
    1964:      	cmn	x0, #0x1, lsl #12       // =0x1000
    1968:      	b.ls	0x19cc <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x124>
    196c:      	mov	x0, x24
    1970:      	mov	x1, x25
    1974:      	str	xzr, [x26]
    1978:      	bl	0x1978 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xd0>
    197c:      	add	w22, w22, #0x1
    1980:      	cmp	w21, w22
    1984:      	b.ne	0x1950 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xa8>
    1988:      	ldr	x8, [x26]
    198c:      	cbnz	x8, 0x19ec <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x144>
    1990:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1994:      	add	x0, x0, #0x0
    1998:      	bl	0x1998 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xf0>
    199c:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    19a0:      	ldr	w9, [x8]
    19a4:      	add	w10, w9, #0x1
    19a8:      	cmp	w9, #0x4
    19ac:      	str	w10, [x8]
    19b0:      	b.gt	0x1a2c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x184>
    19b4:      	ldur	x1, [x19, #-0x8]
    19b8:      	mov	w0, #0x20               // =32
    19bc:      	mov	w3, #0x4e2              // =1250
    19c0:      	mov	x2, x19
    19c4:      	bl	0x19c4 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x11c>
    19c8:      	b	0x1a0c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x164>
    19cc:      	str	x0, [x26]
    19d0:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    19d4:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    19d8:      	add	x0, x0, #0x0
    19dc:      	add	x1, x1, #0x0
    19e0:      	bl	0x19e0 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x138>
    19e4:      	ldr	x8, [x26]
    19e8:      	cbz	x8, 0x1990 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0xe8>
    19ec:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    19f0:      	ldr	w1, [x8]
    19f4:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    19f8:      	add	x0, x0, #0x0
    19fc:      	bl	0x19fc <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x154>
    1a00:      	adrp	x20, 0x1000 <_copy_to_user+0x154>
    1a04:      	ldr	x8, [x20]
    1a08:      	cbz	x8, 0x1a3c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x194>
    1a0c:      	ldp	x20, x19, [sp, #0x40]
    1a10:      	ldp	x22, x21, [sp, #0x30]
    1a14:      	ldp	x24, x23, [sp, #0x20]
    1a18:      	ldp	x26, x25, [sp, #0x10]
    1a1c:      	ldp	x29, x30, [sp], #0x50
    1a20:      	ldr	x30, [x18, #-0x8]!
    1a24:      	autiasp
    1a28:      	ret
    1a2c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1a30:      	add	x0, x0, #0x0
    1a34:      	bl	0x1a34 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x18c>
    1a38:      	b	0x1a0c <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x164>
    1a3c:      	ldr	x2, [x26]
    1a40:      	adrp	x3, 0x1000 <_copy_to_user+0x154>
    1a44:      	sub	x4, x19, #0x60
    1a48:      	add	x3, x3, #0x0
    1a4c:      	mov	w0, #0x1                // =1
    1a50:      	mov	w1, #0x8                // =8
    1a54:      	bl	0x1a54 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x1ac>
    1a58:      	cmn	x0, #0xfff
    1a5c:      	str	x0, [x20]
    1a60:      	b.lo	0x1a70 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x1c8>
    1a64:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1a68:      	add	x0, x0, #0x0
    1a6c:      	b	0x18e8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x40>
    1a70:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1a74:      	add	x0, x0, #0x0
    1a78:      	b	0x18e8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619+0x40>

0000000000001a7c <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619>:
    1a7c:      	paciasp
    1a80:      	sub	sp, sp, #0x30
    1a84:      	str	x30, [x18], #0x8
    1a88:      	stp	x29, x30, [sp, #0x10]
    1a8c:      	str	x19, [sp, #0x20]
    1a90:      	add	x29, sp, #0x10
    1a94:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1a98:      	ldr	x8, [x8]
    1a9c:      	str	x8, [sp, #0x8]
    1aa0:      	str	wzr, [sp, #0x4]
    1aa4:      	cbz	x2, 0x1b5c <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    1aa8:      	cbz	x1, 0x1b04 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0x88>
    1aac:      	cmp	w0, #0x1
    1ab0:      	b.ne	0x1b5c <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    1ab4:      	ldrb	w8, [x1, #0xc]
    1ab8:      	cbnz	w8, 0x1b5c <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    1abc:      	ldr	w8, [x1]
    1ac0:      	mov	x19, x2
    1ac4:      	cmp	w8, #0x1
    1ac8:      	b.eq	0x1b10 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0x94>
    1acc:      	cmp	w8, #0x2
    1ad0:      	b.ne	0x1b5c <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xe0>
    1ad4:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1ad8:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1adc:      	add	x0, x0, #0x0
    1ae0:      	add	x1, x1, #0x0
    1ae4:      	bl	0x1ae4 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0x68>
    1ae8:      	ldrb	w8, [x19, #0xe8]
    1aec:      	cmp	w8, #0x1
    1af0:      	b.ne	0x1b48 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xcc>
    1af4:      	mov	w8, #0x3                // =3
    1af8:      	strb	wzr, [x19, #0xe9]
    1afc:      	strb	w8, [sp, #0x4]
    1b00:      	b	0x1b40 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xc4>
    1b04:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1b08:      	add	x0, x0, #0x0
    1b0c:      	b	0x1b50 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xd4>
    1b10:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1b14:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1b18:      	add	x0, x0, #0x0
    1b1c:      	add	x1, x1, #0x0
    1b20:      	bl	0x1b20 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xa4>
    1b24:      	ldrb	w8, [x19, #0xe8]
    1b28:      	cmp	w8, #0x1
    1b2c:      	b.ne	0x1b48 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xcc>
    1b30:      	mov	w8, #0x101              // =257
    1b34:      	mov	w9, #0x2                // =2
    1b38:      	sturh	w8, [x19, #0xe9]
    1b3c:      	strb	w9, [sp, #0x4]
    1b40:      	add	x0, sp, #0x4
    1b44:      	bl	0x1b44 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xc8>
    1b48:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1b4c:      	add	x0, x0, #0x0
    1b50:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1b54:      	add	x1, x1, #0x0
    1b58:      	bl	0x1b58 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0xdc>
    1b5c:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    1b60:      	ldr	x8, [sp, #0x8]
    1b64:      	ldr	x9, [x9]
    1b68:      	cmp	x9, x8
    1b6c:      	b.ne	0x1b88 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0x10c>
    1b70:      	ldp	x29, x30, [sp, #0x10]
    1b74:      	ldr	x19, [sp, #0x20]
    1b78:      	ldr	x30, [x18, #-0x8]!
    1b7c:      	add	sp, sp, #0x30
    1b80:      	autiasp
    1b84:      	ret
    1b88:      	bl	0x1b88 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619+0x10c>

0000000000001b8c <__cfi_check_fail>:
    1b8c:      	bti	c
    1b90:      	cbz	x0, 0x1bac <__cfi_check_fail+0x20>
    1b94:      	paciasp
    1b98:      	ldrb	w8, [x0]
    1b9c:      	autiasp
    1ba0:      	cmp	w8, #0x5
    1ba4:      	b.lo	0x1bac <__cfi_check_fail+0x20>
    1ba8:      	ret
    1bac:      	brk	#0x5502

0000000000001bb0 <gf_parse_dts>:
    1bb0:      	paciasp
    1bb4:      	str	x30, [x18], #0x8
    1bb8:      	stp	x29, x30, [sp, #-0x20]!
    1bbc:      	str	x19, [sp, #0x10]
    1bc0:      	mov	x29, sp
    1bc4:      	ldr	x8, [x0, #0x18]
    1bc8:      	mov	x19, x0
    1bcc:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1bd0:      	add	x1, x1, #0x0
    1bd4:      	ldr	x0, [x8, #0x2f0]
    1bd8:      	mov	w2, wzr
    1bdc:      	mov	x3, xzr
    1be0:      	bl	0x1be0 <gf_parse_dts+0x30>
    1be4:      	cmp	w0, #0x1ff
    1be8:      	str	w0, [x19, #0x40]
    1bec:      	b.hi	0x1c3c <gf_parse_dts+0x8c>
    1bf0:      	ldr	x8, [x19, #0x18]
    1bf4:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1bf8:      	add	x1, x1, #0x0
    1bfc:      	mov	w2, wzr
    1c00:      	ldr	x0, [x8, #0x2f0]
    1c04:      	mov	x3, xzr
    1c08:      	bl	0x1c08 <gf_parse_dts+0x58>
    1c0c:      	mov	w1, w0
    1c10:      	str	w0, [x19, #0x3c]
    1c14:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1c18:      	add	x0, x0, #0x0
    1c1c:      	bl	0x1c1c <gf_parse_dts+0x6c>
    1c20:      	ldr	w8, [x19, #0x3c]
    1c24:      	mov	w0, wzr
    1c28:      	cmp	w8, #0x200
    1c2c:      	b.lo	0x1c4c <gf_parse_dts+0x9c>
    1c30:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1c34:      	add	x0, x0, #0x0
    1c38:      	b	0x1c44 <gf_parse_dts+0x94>
    1c3c:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1c40:      	add	x0, x0, #0x0
    1c44:      	bl	0x1c44 <gf_parse_dts+0x94>
    1c48:      	mov	w0, #-0x1               // =-1
    1c4c:      	ldr	x19, [sp, #0x10]
    1c50:      	ldp	x29, x30, [sp], #0x20
    1c54:      	ldr	x30, [x18, #-0x8]!
    1c58:      	autiasp
    1c5c:      	ret

0000000000001c60 <gf_cleanup>:
    1c60:      	paciasp
    1c64:      	str	x30, [x18], #0x8
    1c68:      	stp	x29, x30, [sp, #-0x20]!
    1c6c:      	str	x19, [sp, #0x10]
    1c70:      	mov	x29, sp
    1c74:      	mov	x19, x0
    1c78:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1c7c:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1c80:      	add	x0, x0, #0x0
    1c84:      	add	x1, x1, #0x0
    1c88:      	bl	0x1c88 <gf_cleanup+0x28>
    1c8c:      	ldr	w0, [x19, #0x3c]
    1c90:      	cmp	w0, #0x1ff
    1c94:      	b.ls	0x1cb8 <gf_cleanup+0x58>
    1c98:      	ldr	w0, [x19, #0x40]
    1c9c:      	cmp	w0, #0x1ff
    1ca0:      	b.ls	0x1ccc <gf_cleanup+0x6c>
    1ca4:      	ldr	x19, [sp, #0x10]
    1ca8:      	ldp	x29, x30, [sp], #0x20
    1cac:      	ldr	x30, [x18, #-0x8]!
    1cb0:      	autiasp
    1cb4:      	ret
    1cb8:      	bl	0x1cb8 <gf_cleanup+0x58>
    1cbc:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1cc0:      	add	x0, x0, #0x0
    1cc4:      	bl	0x1cc4 <gf_cleanup+0x64>
    1cc8:      	b	0x1c98 <gf_cleanup+0x38>
    1ccc:      	bl	0x1ccc <gf_cleanup+0x6c>
    1cd0:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1cd4:      	add	x0, x0, #0x0
    1cd8:      	bl	0x1cd8 <gf_cleanup+0x78>
    1cdc:      	b	0x1ca4 <gf_cleanup+0x44>

0000000000001ce0 <gf_power_on>:
    1ce0:      	paciasp
    1ce4:      	str	x30, [x18], #0x8
    1ce8:      	stp	x29, x30, [sp, #-0x10]!
    1cec:      	mov	x29, sp
    1cf0:      	mov	w0, #0xa                // =10
    1cf4:      	bl	0x1cf4 <gf_power_on+0x14>
    1cf8:      	mov	w0, wzr
    1cfc:      	ldp	x29, x30, [sp], #0x10
    1d00:      	ldr	x30, [x18, #-0x8]!
    1d04:      	autiasp
    1d08:      	ret

0000000000001d0c <gf_power_off>:
    1d0c:      	paciasp
    1d10:      	mov	w0, wzr
    1d14:      	autiasp
    1d18:      	ret

0000000000001d1c <gf_hw_reset>:
    1d1c:      	paciasp
    1d20:      	str	x30, [x18], #0x8
    1d24:      	stp	x29, x30, [sp, #-0x20]!
    1d28:      	stp	x20, x19, [sp, #0x10]
    1d2c:      	mov	x29, sp
    1d30:      	cbnz	x0, 0x1d48 <gf_hw_reset+0x2c>
    1d34:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1d38:      	add	x0, x0, #0x0
    1d3c:      	bl	0x1d3c <gf_hw_reset+0x20>
    1d40:      	mov	w0, #-0x1               // =-1
    1d44:      	b	0x1db0 <gf_hw_reset+0x94>
    1d48:      	mov	x20, x0
    1d4c:      	ldr	w0, [x0, #0x40]
    1d50:      	mov	w19, w1
    1d54:      	bl	0x1d54 <gf_hw_reset+0x38>
    1d58:      	mov	w1, wzr
    1d5c:      	bl	0x1d5c <gf_hw_reset+0x40>
    1d60:      	mov	w0, #0x9c08             // =39944
    1d64:      	movk	w0, #0xc4, lsl #16
    1d68:      	bl	0x1d68 <gf_hw_reset+0x4c>
    1d6c:      	ldr	w0, [x20, #0x40]
    1d70:      	bl	0x1d70 <gf_hw_reset+0x54>
    1d74:      	mov	w1, #0x1                // =1
    1d78:      	bl	0x1d78 <gf_hw_reset+0x5c>
    1d7c:      	cbz	w19, 0x1d98 <gf_hw_reset+0x7c>
    1d80:      	mov	w19, w19
    1d84:      	mov	w0, #0x8958             // =35160
    1d88:      	movk	w0, #0x41, lsl #16
    1d8c:      	sub	x19, x19, #0x1
    1d90:      	bl	0x1d90 <gf_hw_reset+0x74>
    1d94:      	cbnz	x19, 0x1d84 <gf_hw_reset+0x68>
    1d98:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1d9c:      	adrp	x1, 0x1000 <_copy_to_user+0x154>
    1da0:      	add	x0, x0, #0x0
    1da4:      	add	x1, x1, #0x0
    1da8:      	bl	0x1da8 <gf_hw_reset+0x8c>
    1dac:      	mov	w0, wzr
    1db0:      	ldp	x20, x19, [sp, #0x10]
    1db4:      	ldp	x29, x30, [sp], #0x20
    1db8:      	ldr	x30, [x18, #-0x8]!
    1dbc:      	autiasp
    1dc0:      	ret

0000000000001dc4 <gf_irq_num>:
    1dc4:      	paciasp
    1dc8:      	str	x30, [x18], #0x8
    1dcc:      	stp	x29, x30, [sp, #-0x10]!
    1dd0:      	mov	x29, sp
    1dd4:      	cbz	x0, 0x1df4 <gf_irq_num+0x30>
    1dd8:      	ldr	w0, [x0, #0x3c]
    1ddc:      	bl	0x1ddc <gf_irq_num+0x18>
    1de0:      	bl	0x1de0 <gf_irq_num+0x1c>
    1de4:      	ldp	x29, x30, [sp], #0x10
    1de8:      	ldr	x30, [x18, #-0x8]!
    1dec:      	autiasp
    1df0:      	ret
    1df4:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1df8:      	add	x0, x0, #0x0
    1dfc:      	bl	0x1dfc <gf_irq_num+0x38>
    1e00:      	mov	w0, #-0x1               // =-1
    1e04:      	b	0x1de4 <gf_irq_num+0x20>

0000000000001e08 <sendnlmsg>:
    1e08:      	paciasp
    1e0c:      	str	x30, [x18], #0x8
    1e10:      	stp	x29, x30, [sp, #-0x40]!
    1e14:      	str	x23, [sp, #0x10]
    1e18:      	stp	x22, x21, [sp, #0x20]
    1e1c:      	stp	x20, x19, [sp, #0x30]
    1e20:      	mov	x29, sp
    1e24:      	cbz	x0, 0x1edc <sendnlmsg+0xd4>
    1e28:      	adrp	x22, 0x1000 <_copy_to_user+0x154>
    1e2c:      	ldr	x8, [x22]
    1e30:      	cbz	x8, 0x1edc <sendnlmsg+0xd4>
    1e34:      	adrp	x23, 0x1000 <_copy_to_user+0x154>
    1e38:      	ldr	w8, [x23]
    1e3c:      	cbz	w8, 0x1edc <sendnlmsg+0xd4>
    1e40:      	mov	x19, x0
    1e44:      	mov	w0, #0x30               // =48
    1e48:      	mov	w1, #0xcc0              // =3264
    1e4c:      	mov	w3, #-0x1               // =-1
    1e50:      	mov	w2, wzr
    1e54:      	bl	0x1e54 <sendnlmsg+0x4c>
    1e58:      	cbz	x0, 0x1ef8 <sendnlmsg+0xf0>
    1e5c:      	mov	x20, x0
    1e60:      	mov	x0, x19
    1e64:      	bl	0x1e64 <sendnlmsg+0x5c>
    1e68:      	ldr	w8, [x20, #0x74]
    1e6c:      	mov	x21, x0
    1e70:      	cbz	w8, 0x1e7c <sendnlmsg+0x74>
    1e74:      	mov	x0, xzr
    1e78:      	b	0x1ea8 <sendnlmsg+0xa0>
    1e7c:      	ldp	w9, w8, [x20, #0xc8]
    1e80:      	sub	w8, w8, w9
    1e84:      	cmp	w8, #0x30
    1e88:      	b.lt	0x1e74 <sendnlmsg+0x6c>
    1e8c:      	mov	w4, #0x20               // =32
    1e90:      	mov	x0, x20
    1e94:      	mov	w1, wzr
    1e98:      	mov	w2, wzr
    1e9c:      	mov	w3, wzr
    1ea0:      	mov	w5, wzr
    1ea4:      	bl	0x1ea4 <sendnlmsg+0x9c>
    1ea8:      	add	w8, w21, #0x1
    1eac:      	add	x0, x0, #0x10
    1eb0:      	sxtw	x2, w8
    1eb4:      	mov	x1, x19
    1eb8:      	stur	xzr, [x20, #0x34]
    1ebc:      	strb	wzr, [x19, w21, sxtw]
    1ec0:      	bl	0x1ec0 <sendnlmsg+0xb8>
    1ec4:      	ldr	x0, [x22]
    1ec8:      	ldr	w2, [x23]
    1ecc:      	mov	w3, #0x40               // =64
    1ed0:      	mov	x1, x20
    1ed4:      	bl	0x1ed4 <sendnlmsg+0xcc>
    1ed8:      	cbz	w0, 0x1f08 <sendnlmsg+0x100>
    1edc:      	ldp	x20, x19, [sp, #0x30]
    1ee0:      	ldp	x22, x21, [sp, #0x20]
    1ee4:      	ldr	x23, [sp, #0x10]
    1ee8:      	ldp	x29, x30, [sp], #0x40
    1eec:      	ldr	x30, [x18, #-0x8]!
    1ef0:      	autiasp
    1ef4:      	ret
    1ef8:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1efc:      	add	x0, x0, #0x0
    1f00:      	bl	0x1f00 <sendnlmsg+0xf8>
    1f04:      	b	0x1edc <sendnlmsg+0xd4>
    1f08:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1f0c:      	add	x0, x0, #0x0
    1f10:      	mov	w1, wzr
    1f14:      	bl	0x1f14 <sendnlmsg+0x10c>
    1f18:      	b	0x1edc <sendnlmsg+0xd4>

0000000000001f1c <nl_data_ready>:
    1f1c:      	paciasp
    1f20:      	str	x30, [x18], #0x8
    1f24:      	stp	x29, x30, [sp, #-0x20]!
    1f28:      	str	x19, [sp, #0x10]
    1f2c:      	mov	x29, sp
    1f30:      	mov	x19, x0
    1f34:      	add	x0, x0, #0xe4
    1f38:      	b	0x1f98 <nl_data_ready+0x7c>
    1f3c:      	b	0x1f98 <nl_data_ready+0x7c>
    1f40:      	mov	w8, #0x1                // =1
    1f44:      	ldadd	w8, w8, [x0]
    1f48:      	cbz	w8, 0x1fa4 <nl_data_ready+0x88>
    1f4c:      	add	w9, w8, #0x1
    1f50:      	orr	w8, w9, w8
    1f54:      	tbnz	w8, #0x1f, 0x1f90 <nl_data_ready+0x74>
    1f58:      	ldr	w8, [x19, #0x70]
    1f5c:      	cmp	w8, #0x10
    1f60:      	b.lo	0x1f7c <nl_data_ready+0x60>
    1f64:      	ldr	x8, [x19, #0xd8]
    1f68:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    1f6c:      	mov	x0, x19
    1f70:      	ldr	w8, [x8, #0xc]
    1f74:      	str	w8, [x9]
    1f78:      	bl	0x1f78 <nl_data_ready+0x5c>
    1f7c:      	ldr	x19, [sp, #0x10]
    1f80:      	ldp	x29, x30, [sp], #0x20
    1f84:      	ldr	x30, [x18, #-0x8]!
    1f88:      	autiasp
    1f8c:      	ret
    1f90:      	mov	w1, #0x1                // =1
    1f94:      	b	0x1fa8 <nl_data_ready+0x8c>
    1f98:      	bti	j
    1f9c:      	b	0x1fb0 <nl_data_ready+0x94>
    1fa0:      	cbnz	w8, 0x1f4c <nl_data_ready+0x30>
    1fa4:      	mov	w1, #0x2                // =2
    1fa8:      	bl	0x1fa8 <nl_data_ready+0x8c>
    1fac:      	b	0x1f58 <nl_data_ready+0x3c>
    1fb0:      	prfm	pstl1strm, [x0]
    1fb4:      	ldxr	w8, [x0]
    1fb8:      	add	w9, w8, #0x1
    1fbc:      	stxr	w10, w9, [x0]
    1fc0:      	cbnz	w10, 0x1fb4 <nl_data_ready+0x98>
    1fc4:      	b	0x1fa0 <nl_data_ready+0x84>

0000000000001fc8 <netlink_init>:
    1fc8:      	paciasp
    1fcc:      	sub	sp, sp, #0x50
    1fd0:      	str	x30, [x18], #0x8
    1fd4:      	stp	x29, x30, [sp, #0x40]
    1fd8:      	add	x29, sp, #0x40
    1fdc:      	adrp	x8, 0x1000 <_copy_to_user+0x154>
    1fe0:      	ldr	x8, [x8]
    1fe4:      	adrp	x9, 0x1000 <_copy_to_user+0x154>
    1fe8:      	adrp	x0, 0x1000 <_copy_to_user+0x154>
    1fec:      	adrp	x2, 0x1000 <_copy_to_user+0x154>
    1ff0:      	add	x9, x9, #0x0
    1ff4:      	add	x0, x0, #0x0
    1ff8:      	add	x2, x2, #0x0
    1ffc:      	add	x3, sp, #0x8
    2000:      	mov	w1, #0x19               // =25
    2004:      	stur	x8, [x29, #-0x8]
    2008:      	stp	xzr, xzr, [sp, #0x28]
    200c:      	stp	xzr, xzr, [sp, #0x18]
    2010:      	stp	xzr, x9, [sp, #0x8]
    2014:      	bl	0x2014 <netlink_init+0x4c>
    2018:      	adrp	x8, 0x2000 <netlink_init+0x38>
    201c:      	str	x0, [x8]
    2020:      	cbz	x0, 0x2050 <netlink_init+0x88>
    2024:      	mov	w0, wzr
    2028:      	adrp	x9, 0x2000 <netlink_init+0x38>
    202c:      	ldur	x8, [x29, #-0x8]
    2030:      	ldr	x9, [x9]
    2034:      	cmp	x9, x8
    2038:      	b.ne	0x2064 <netlink_init+0x9c>
    203c:      	ldp	x29, x30, [sp, #0x40]
    2040:      	ldr	x30, [x18, #-0x8]!
    2044:      	add	sp, sp, #0x50
    2048:      	autiasp
    204c:      	ret
    2050:      	adrp	x0, 0x2000 <netlink_init+0x38>
    2054:      	add	x0, x0, #0x0
    2058:      	bl	0x2058 <netlink_init+0x90>
    205c:      	mov	w0, #0x1                // =1
    2060:      	b	0x2028 <netlink_init+0x60>
    2064:      	bl	0x2064 <netlink_init+0x9c>

0000000000002068 <netlink_exit>:
    2068:      	paciasp
    206c:      	str	x30, [x18], #0x8
    2070:      	stp	x29, x30, [sp, #-0x20]!
    2074:      	str	x19, [sp, #0x10]
    2078:      	mov	x29, sp
    207c:      	adrp	x19, 0x2000 <netlink_init+0x38>
    2080:      	ldr	x0, [x19]
    2084:      	cbz	x0, 0x2090 <netlink_exit+0x28>
    2088:      	bl	0x2088 <netlink_exit+0x20>
    208c:      	str	xzr, [x19]
    2090:      	adrp	x0, 0x2000 <netlink_init+0x38>
    2094:      	add	x0, x0, #0x0
    2098:      	bl	0x2098 <netlink_exit+0x30>
    209c:      	ldr	x19, [sp, #0x10]
    20a0:      	ldp	x29, x30, [sp], #0x20
    20a4:      	ldr	x30, [x18, #-0x8]!
    20a8:      	autiasp
    20ac:      	ret

00000000000020b0 <nl_data_ready.cfi_jt>:
    20b0:      	bti	c
    20b4:      	b	0x20b4 <nl_data_ready.cfi_jt+0x4>

00000000000020b8 <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20b8:      	bti	c
    20bc:      	b	0x20bc <goodix_register_panel_notifier_work$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

00000000000020c0 <delayed_work_timer_fn.cfi_jt>:
    20c0:      	bti	c
    20c4:      	b	0x20c4 <delayed_work_timer_fn.cfi_jt+0x4>

00000000000020c8 <cleanup_module.cfi_jt>:
    20c8:      	bti	c
    20cc:      	b	0x20cc <cleanup_module.cfi_jt+0x4>

00000000000020d0 <init_module.cfi_jt>:
    20d0:      	bti	c
    20d4:      	b	0x20d4 <init_module.cfi_jt+0x4>

00000000000020d8 <gf_compat_ioctl$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20d8:      	bti	c
    20dc:      	b	0x20dc <gf_compat_ioctl$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

00000000000020e0 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20e0:      	bti	c
    20e4:      	b	0x20e4 <gf_ioctl$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

00000000000020e8 <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20e8:      	bti	c
    20ec:      	b	0x20ec <goodix_screen_state_for_fingerprint_callback$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

00000000000020f0 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20f0:      	bti	c
    20f4:      	b	0x20f4 <gf_probe$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

00000000000020f8 <gf_remove$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    20f8:      	bti	c
    20fc:      	b	0x20fc <gf_remove$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

0000000000002100 <gf_open$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    2100:      	bti	c
    2104:      	b	0x2104 <gf_open$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

0000000000002108 <gf_release$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    2108:      	bti	c
    210c:      	b	0x210c <gf_release$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

0000000000002110 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt>:
    2110:      	bti	c
    2114:      	b	0x2114 <gf_irq$9422672c6e2f3b23ed01cf5c89af1619.cfi_jt+0x4>

Disassembly of section .plt:

0000000000000000 <.plt>:
       0:      	<unknown>

Disassembly of section .init.plt:

0000000000000000 <.init.plt>:
       0:      	<unknown>

Disassembly of section .text.ftrace_trampoline:

0000000000000000 <.text.ftrace_trampoline>:
       0:      	<unknown>

Disassembly of section .init.text:

0000000000000000 <init_module>:
       0:      	paciasp
       4:      	str	x30, [x18], #0x8
       8:      	stp	x29, x30, [sp, #-0x30]!
       c:      	str	x21, [sp, #0x10]
      10:      	stp	x20, x19, [sp, #0x20]
      14:      	mov	x29, sp
      18:      	adrp	x20, 0x0 <init_module>
      1c:      	ldr	w0, [x20]
      20:      	adrp	x3, 0x0 <init_module>
      24:      	adrp	x4, 0x0 <init_module>
      28:      	add	x3, x3, #0x0
      2c:      	add	x4, x4, #0x0
      30:      	mov	w2, #0x100              // =256
      34:      	mov	w1, wzr
      38:      	bl	0x38 <init_module+0x38>
      3c:      	mov	w19, w0
      40:      	tbz	w0, #0x1f, 0x54 <init_module+0x54>
      44:      	adrp	x0, 0x0 <init_module>
      48:      	add	x0, x0, #0x0
      4c:      	bl	0x4c <init_module+0x4c>
      50:      	b	0x110 <init_module+0x110>
      54:      	adrp	x0, 0x0 <init_module>
      58:      	adrp	x1, 0x0 <init_module>
      5c:      	adrp	x2, 0x0 <init_module>
      60:      	add	x0, x0, #0x0
      64:      	add	x1, x1, #0x0
      68:      	add	x2, x2, #0x0
      6c:      	str	w19, [x20]
      70:      	bl	0x70 <init_module+0x70>
      74:      	adrp	x21, 0x0 <init_module>
      78:      	cmn	x0, #0xfff
      7c:      	str	x0, [x21]
      80:      	b.lo	0xb0 <init_module+0xb0>
      84:      	adrp	x8, 0x0 <init_module>
      88:      	ldr	w0, [x20]
      8c:      	ldr	x3, [x8]
      90:      	mov	w2, #0x100              // =256
      94:      	mov	w1, wzr
      98:      	bl	0x98 <init_module+0x98>
      9c:      	adrp	x0, 0x0 <init_module>
      a0:      	add	x0, x0, #0x0
      a4:      	bl	0xa4 <init_module+0xa4>
      a8:      	ldr	w19, [x21]
      ac:      	b	0x110 <init_module+0x110>
      b0:      	adrp	x0, 0x0 <init_module>
      b4:      	adrp	x1, 0x0 <init_module>
      b8:      	add	x0, x0, #0x0
      bc:      	add	x1, x1, #0x0
      c0:      	bl	0xc0 <init_module+0xc0>
      c4:      	mov	w19, w0
      c8:      	tbz	w0, #0x1f, 0xf8 <init_module+0xf8>
      cc:      	ldr	x0, [x21]
      d0:      	bl	0xd0 <init_module+0xd0>
      d4:      	adrp	x8, 0x0 <init_module>
      d8:      	ldr	w0, [x20]
      dc:      	ldr	x3, [x8]
      e0:      	mov	w2, #0x100              // =256
      e4:      	mov	w1, wzr
      e8:      	bl	0xe8 <init_module+0xe8>
      ec:      	adrp	x0, 0x0 <init_module>
      f0:      	add	x0, x0, #0x0
      f4:      	bl	0xf4 <init_module+0xf4>
      f8:      	bl	0xf8 <init_module+0xf8>
      fc:      	adrp	x0, 0x0 <init_module>
     100:      	add	x0, x0, #0x0
     104:      	mov	w1, w19
     108:      	bl	0x108 <init_module+0x108>
     10c:      	mov	w19, wzr
     110:      	mov	w0, w19
     114:      	ldp	x20, x19, [sp, #0x20]
     118:      	ldr	x21, [sp, #0x10]
     11c:      	ldp	x29, x30, [sp], #0x30
     120:      	ldr	x30, [x18, #-0x8]!
     124:      	autiasp
     128:      	ret

Disassembly of section .exit.text:

0000000000000000 <cleanup_module>:
       0:      	paciasp
       4:      	str	x30, [x18], #0x8
       8:      	stp	x29, x30, [sp, #-0x20]!
       c:      	str	x19, [sp, #0x10]
      10:      	mov	x29, sp
      14:      	bl	0x14 <cleanup_module+0x14>
      18:      	adrp	x19, 0x0 <cleanup_module>
      1c:      	add	x19, x19, #0x0
      20:      	mov	x0, x19
      24:      	bl	0x24 <cleanup_module+0x24>
      28:      	adrp	x8, 0x0 <cleanup_module>
      2c:      	ldr	x0, [x8]
      30:      	bl	0x30 <cleanup_module+0x30>
      34:      	adrp	x8, 0x0 <cleanup_module>
      38:      	ldr	w0, [x8]
      3c:      	ldr	x3, [x19, #0x28]
      40:      	mov	w2, #0x100              // =256
      44:      	mov	w1, wzr
      48:      	bl	0x48 <cleanup_module+0x48>
      4c:      	ldr	x19, [sp, #0x10]
      50:      	ldp	x29, x30, [sp], #0x20
      54:      	ldr	x30, [x18, #-0x8]!
      58:      	autiasp
      5c:      	ret
