   1577c:      	str	w1, [sp, #0x8]
   15780:      	orr	w0, wzr, #0x2
   15784:      	add	x1, sp, #0x8
   15788:      	orr	w2, wzr, #0xc
   1578c:      	stur	d0, [sp, #0xc]
   15790:      	bl	0x14630 <remote_handle_control@plt>
   15794:      	ldr	w8, [sp, #0x10]
   15798:      	cbz	w8, 0x157d8 <.text+0x7c8>
   1579c:      	orr	x8, xzr, #0x100000000
   157a0:      	orr	w0, wzr, #0x2
   157a4:      	mov	x1, sp
   157a8:      	orr	w2, wzr, #0x8
   157ac:      	str	x8, [sp]
   157b0:      	str	w19, [sp]
   157b4:      	bl	0x14ec0 <remote_session_control@plt>
   157b8:      	cbz	w0, 0x157e8 <.text+0x7d8>
   157bc:      	cmp	w0, #0xe
   157c0:      	b.ne	0x15808 <.text+0x7f8>
   157c4:      	adrp	x0, 0x4a000
   157c8:      	add	x0, x0, #0x600
   157cc:      	bl	0x14c50 <puts@plt>
   157d0:      	mov	w0, wzr
   157d4:      	b	0x157e8 <.text+0x7d8>
   157d8:      	adrp	x0, 0x4a000
   157dc:      	add	x0, x0, #0x680
   157e0:      	bl	0x14c50 <puts@plt>
   157e4:      	orr	w0, wzr, #0x3
   157e8:      	ldr	x8, [x20, #0x28]
   157ec:      	ldr	x9, [sp, #0x18]
   157f0:      	cmp	x8, x9
   157f4:      	b.ne	0x1581c <.text+0x80c>
   157f8:      	ldp	x29, x30, [sp, #0x30]
   157fc:      	ldp	x20, x19, [sp, #0x20]
   15800:      	add	sp, sp, #0x40
   15804:      	ret
   15808:      	adrp	x0, 0x4a000
   1580c:      	add	x0, x0, #0x5c0
   15810:      	bl	0x14c50 <puts@plt>

   15924:      	sub	x8, x10, x8
   15928:      	ldr	w11, [x20, #0x28]
   1592c:      	cmn	x8, #0x1
   15930:      	ccmp	x10, x9, #0x4, ne
   15934:      	orr	w8, wzr, #0x3
   15938:      	cinc	w21, w8, ne
   1593c:      	cbz	w11, 0x159d4 <.text+0x9c4>
   15940:      	adrp	x8, 0x49000 <_Unwind_Backtrace+0x1154>
   15944:      	ldr	d0, [x8, #0x918]
   15948:      	orr	w0, wzr, #0x1
   1594c:      	add	x1, sp, #0x8
   15950:      	orr	w2, wzr, #0xc
   15954:      	str	w21, [sp, #0x8]
   15958:      	stur	d0, [sp, #0xc]
   1595c:      	bl	0x14ec0 <remote_session_control@plt>
   15960:      	cbz	w0, 0x15974 <.text+0x964>
   15964:      	mov	w1, w0
   15968:      	adrp	x0, 0x49000 <_Unwind_Backtrace+0x1154>
   1596c:      	add	x0, x0, #0xdcf
   15970:      	bl	0x145d0 <printf@plt>
   15974:      	ldrb	w8, [x24]
   15978:      	tbnz	w8, #0x0, 0x15984 <.text+0x974>
   1597c:      	add	x0, x24, #0x1
   15980:      	b	0x15988 <.text+0x978>
   15984:      	ldr	x0, [x20, #0x20]
   15988:      	mov	x1, x19
   1598c:      	bl	0x16edc <_ZNSt6__ndk117bad_function_callD0Ev+0x24>
   15990:      	cbz	w0, 0x15a28 <.text+0xa18>
   15994:      	mov	w20, w0
   15998:      	adrp	x0, 0x49000 <_Unwind_Backtrace+0x1154>
   1599c:      	add	x0, x0, #0xe0f
   159a0:      	mov	w1, w20
   159a4:      	bl	0x145d0 <printf@plt>
   159a8:      	add	w8, w20, #0x1
   159ac:      	cmp	w8, #0x28
   159b0:      	orr	w21, wzr, #0x7
   159b4:      	b.hi	0x15a90 <.text+0xa80>
   159b8:      	adrp	x9, 0x49000 <_Unwind_Backtrace+0x1154>
