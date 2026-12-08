    21b4:      	ldr	x19, [sp, #0x10]
    21b8:      	add	sp, sp, #0x30
    21bc:      	ret
    21c0:      	ldr	w8, [sp, #0x8]
    21c4:      	cbz	w8, 0x2274 <snpe_dsp_create_unsigned_pd+0x16c>
    21c8:      	adrp	x8, 0x14000
    21cc:      	ldr	x8, [x8, #0xfe0]
    21d0:      	cbz	x8, 0x227c <snpe_dsp_create_unsigned_pd+0x174>
    21d4:      	mov	x8, #0x3                // =3
    21d8:      	movk	x8, #0x1, lsl #32
    21dc:      	orr	w0, wzr, #0x2
    21e0:      	mov	x1, sp
    21e4:      	orr	w2, wzr, #0x8
    21e8:      	str	x8, [sp]
    21ec:      	bl	0x1ff0 <remote_session_control@plt>
    21f0:      	adrp	x8, 0x15000
    21f4:      	ldr	x8, [x8, #0x160]
    21f8:      	mov	w19, w0
    21fc:      	cbz	x8, 0x2218 <snpe_dsp_create_unsigned_pd+0x110>
    2200:      	adrp	x1, 0x3000 <snpe_dsp_domains_v3_execute2+0xd0>
    2204:      	add	x1, x1, #0x990
    2208:      	orr	w0, wzr, #0x8
    220c:      	mov	w3, #0xa4               // =164
    2210:      	mov	w2, w19
    2214:      	blr	x8
    2218:      	cmp	w19, #0x2b
    221c:      	b.hi	0x223c <snpe_dsp_create_unsigned_pd+0x134>
    2220:      	mov	w8, w19
    2224:      	orr	w9, wzr, #0x1
    2228:      	lsl	x8, x9, x8
    222c:      	mov	x9, #0x4001             // =16385
    2230:      	movk	x9, #0x800, lsl #32
    2234:      	tst	x8, x9
    2238:      	b.ne	0x226c <snpe_dsp_create_unsigned_pd+0x164>
    223c:      	adrp	x0, 0x15000
    2240:      	add	x0, x0, #0x140
    2244:      	bl	0x1dc0 <__emutls_get_address@plt>
    2248:      	mov	w8, #0xb0               // =176
