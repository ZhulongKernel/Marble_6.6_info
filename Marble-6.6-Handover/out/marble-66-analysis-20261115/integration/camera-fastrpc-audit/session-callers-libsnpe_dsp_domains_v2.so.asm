    2994:      	ldr	x19, [sp, #0x10]
    2998:      	add	sp, sp, #0x30
    299c:      	ret
    29a0:      	ldr	w8, [sp, #0x8]
    29a4:      	cbz	w8, 0x2a54 <snpe_dsp_create_unsigned_pd+0x16c>
    29a8:      	adrp	x8, 0x16000
    29ac:      	ldr	x8, [x8, #0xfe0]
    29b0:      	cbz	x8, 0x2a5c <snpe_dsp_create_unsigned_pd+0x174>
    29b4:      	mov	x8, #0x3                // =3
    29b8:      	movk	x8, #0x1, lsl #32
    29bc:      	orr	w0, wzr, #0x2
    29c0:      	mov	x1, sp
    29c4:      	orr	w2, wzr, #0x8
    29c8:      	str	x8, [sp]
    29cc:      	bl	0x27d0 <remote_session_control@plt>
    29d0:      	adrp	x8, 0x17000
    29d4:      	ldr	x8, [x8, #0x1e0]
    29d8:      	mov	w19, w0
    29dc:      	cbz	x8, 0x29f8 <snpe_dsp_create_unsigned_pd+0x110>
    29e0:      	adrp	x1, 0x4000 <rpcmem_init+0x84>
    29e4:      	add	x1, x1, #0xfb0
    29e8:      	orr	w0, wzr, #0x8
    29ec:      	mov	w3, #0xa4               // =164
    29f0:      	mov	w2, w19
    29f4:      	blr	x8
    29f8:      	cmp	w19, #0x2b
    29fc:      	b.hi	0x2a1c <snpe_dsp_create_unsigned_pd+0x134>
    2a00:      	mov	w8, w19
    2a04:      	orr	w9, wzr, #0x1
    2a08:      	lsl	x8, x9, x8
    2a0c:      	mov	x9, #0x4001             // =16385
    2a10:      	movk	x9, #0x800, lsl #32
    2a14:      	tst	x8, x9
    2a18:      	b.ne	0x2a4c <snpe_dsp_create_unsigned_pd+0x164>
    2a1c:      	adrp	x0, 0x17000
    2a20:      	add	x0, x0, #0x1b8
    2a24:      	bl	0x24c0 <__emutls_get_address@plt>
    2a28:      	mov	w8, #0xb0               // =176
