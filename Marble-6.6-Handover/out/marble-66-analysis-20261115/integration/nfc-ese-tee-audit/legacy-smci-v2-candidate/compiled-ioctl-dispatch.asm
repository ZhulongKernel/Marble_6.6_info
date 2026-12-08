
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/legacy-smci-v2-candidate/unsigned-smcinvoke_dlkm.ko:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000007a3c <smcinvoke_ioctl>:
    7a3c:      	paciasp
    7a40:      	stp	x29, x30, [sp, #-0x60]!
    7a44:      	stp	x28, x27, [sp, #0x10]
    7a48:      	stp	x26, x25, [sp, #0x20]
    7a4c:      	stp	x24, x23, [sp, #0x30]
    7a50:      	stp	x22, x21, [sp, #0x40]
    7a54:      	stp	x20, x19, [sp, #0x50]
    7a58:      	mov	x29, sp
    7a5c:      	sub	sp, sp, #0x2b0
    7a60:      	mrs	x8, SP_EL0
    7a64:      	mov	w9, #0x9800             // =38912
    7a68:      	mov	x23, x2
    7a6c:      	ldr	x8, [x8, #0x620]
    7a70:      	movk	w9, #0xc018, lsl #16
    7a74:      	mov	w19, w1
    7a78:      	cmp	w1, w9
    7a7c:      	mov	x20, #-0x203            // =-515
    7a80:      	stur	x8, [x29, #-0x10]
    7a84:      	b.le	0x7b10 <smcinvoke_ioctl+0xd4>
    7a88:      	mov	w8, #0x9801             // =38913
    7a8c:      	movk	w8, #0xc030, lsl #16
    7a90:      	cmp	w19, w8
    7a94:      	b.le	0x7bc0 <smcinvoke_ioctl+0x184>
    7a98:      	mov	w21, #0x9802            // =38914
    7a9c:      	movk	w21, #0xc030, lsl #16
    7aa0:      	cmp	w19, w21
    7aa4:      	b.eq	0x7c28 <smcinvoke_ioctl+0x1ec>
    7aa8:      	mov	w8, #0x9802             // =38914
    7aac:      	movk	w8, #0xc038, lsl #16
    7ab0:      	cmp	w19, w8
    7ab4:      	b.eq	0x7c28 <smcinvoke_ioctl+0x1ec>
    7ab8:      	mov	w8, #0x98ff             // =39167
    7abc:      	movk	w8, #0xc064, lsl #16
    7ac0:      	cmp	w19, w8
    7ac4:      	b.ne	0x9a48 <smcinvoke_ioctl+0x200c>
    7ac8:      	ldr	x21, [x0, #0xd8]
    7acc:      	add	x0, sp, #0xd0
    7ad0:      	mov	x1, x23
    7ad4:      	mov	w2, #0x64               // =100
    7ad8:      	str	wzr, [sp, #0x130]
    7adc:      	stp	xzr, xzr, [sp, #0x120]
    7ae0:      	stp	xzr, xzr, [sp, #0x110]
    7ae4:      	stp	xzr, xzr, [sp, #0x100]
    7ae8:      	stp	xzr, xzr, [sp, #0xf0]
    7aec:      	stp	xzr, xzr, [sp, #0xe0]
    7af0:      	stp	xzr, xzr, [sp, #0xd0]
    7af4:      	bl	0xa12c <_copy_from_user>
    7af8:      	cbnz	w0, 0x8c00 <smcinvoke_ioctl+0x11c4>
    7afc:      	strb	wzr, [sp, #0x133]
    7b00:      	ldp	w20, w21, [x21, #0x8]
    7b04:      	nop
    7b08:      	mov	x20, xzr
    7b0c:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7b10:      	mov	w8, #0x9803             // =38915
    7b14:      	movk	w8, #0xc008, lsl #16
    7b18:      	cmp	w19, w8
    7b1c:      	b.gt	0x7b44 <smcinvoke_ioctl+0x108>
    7b20:      	mov	w8, #0x9803             // =38915
    7b24:      	movk	w8, #0xc004, lsl #16
    7b28:      	cmp	w19, w8
    7b2c:      	b.eq	0x7b64 <smcinvoke_ioctl+0x128>
    7b30:      	mov	w8, #0x9804             // =38916
    7b34:      	movk	w8, #0xc004, lsl #16
    7b38:      	cmp	w19, w8
    7b3c:      	b.eq	0x7bf4 <smcinvoke_ioctl+0x1b8>
    7b40:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7b44:      	mov	w8, #0x9804             // =38916
    7b48:      	movk	w8, #0xc008, lsl #16
    7b4c:      	cmp	w19, w8
    7b50:      	b.eq	0x7bf4 <smcinvoke_ioctl+0x1b8>
    7b54:      	mov	w8, #0x9803             // =38915
    7b58:      	movk	w8, #0xc010, lsl #16
    7b5c:      	cmp	w19, w8
    7b60:      	b.ne	0x9a48 <smcinvoke_ioctl+0x200c>
    7b64:      	mov	w8, #0x9803             // =38915
    7b68:      	mov	w9, #-0x1               // =-1
    7b6c:      	ubfx	w10, w19, #16, #14
    7b70:      	movk	w8, #0xc004, lsl #16
    7b74:      	mov	w11, #0x10              // =16
    7b78:      	mov	w12, #0x4               // =4
    7b7c:      	cmp	w19, w8
    7b80:      	str	w9, [sp, #0x60]
    7b84:      	csel	x9, x12, x11, eq
    7b88:      	stp	xzr, xzr, [sp, #0xd0]
    7b8c:      	cmp	x9, x10
    7b90:      	b.ne	0x8728 <smcinvoke_ioctl+0xcec>
    7b94:      	cmp	w19, w8
    7b98:      	stur	wzr, [x29, #-0x50]
    7b9c:      	b.ne	0x7ca4 <smcinvoke_ioctl+0x268>
    7ba0:      	sub	x0, x29, #0x50
    7ba4:      	mov	x1, x23
    7ba8:      	mov	w2, #0x4                // =4
    7bac:      	bl	0xa12c <_copy_from_user>
    7bb0:      	cbnz	x0, 0x8748 <smcinvoke_ioctl+0xd0c>
    7bb4:      	ldur	w8, [x29, #-0x50]
    7bb8:      	stp	x8, xzr, [sp, #0xd0]
    7bbc:      	b	0x7cb8 <smcinvoke_ioctl+0x27c>
    7bc0:      	mov	w8, #0x9801             // =38913
    7bc4:      	movk	w8, #0xc018, lsl #16
    7bc8:      	cmp	w19, w8
    7bcc:      	b.eq	0x7be0 <smcinvoke_ioctl+0x1a4>
    7bd0:      	mov	w8, #0x9801             // =38913
    7bd4:      	movk	w8, #0xc020, lsl #16
    7bd8:      	cmp	w19, w8
    7bdc:      	b.ne	0x9a48 <smcinvoke_ioctl+0x200c>
    7be0:      	mov	w1, w19
    7be4:      	mov	x2, x23
    7be8:      	bl	0x5578 <process_invoke_req>
    7bec:      	mov	x20, x0
    7bf0:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7bf4:      	and	w8, w19, #0x3fff0000
    7bf8:      	mov	w9, #-0x1               // =-1
    7bfc:      	cmp	w8, #0x40, lsl #12      // =0x40000
    7c00:      	str	w9, [sp, #0xd0]
    7c04:      	b.ne	0x7e68 <smcinvoke_ioctl+0x42c>
    7c08:      	ldr	x20, [x0, #0xd8]
    7c0c:      	add	x0, sp, #0xd0
    7c10:      	mov	x1, x23
    7c14:      	mov	w2, #0x4                // =4
    7c18:      	bl	0xa12c <_copy_from_user>
    7c1c:      	cbz	w0, 0x8458 <smcinvoke_ioctl+0xa1c>
    7c20:      	mov	x20, #-0xe              // =-14
    7c24:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7c28:      	ldr	x24, [x0, #0xd8]
    7c2c:      	add	x0, sp, #0xd0
    7c30:      	mov	w1, wzr
    7c34:      	mov	w2, #0x190              // =400
    7c38:      	stp	xzr, xzr, [sp, #0x88]
    7c3c:      	stp	xzr, xzr, [sp, #0x78]
    7c40:      	stp	xzr, xzr, [sp, #0x68]
    7c44:      	str	xzr, [sp, #0x60]
    7c48:      	bl	0x7c48 <smcinvoke_ioctl+0x20c>
    7c4c:      	ubfx	w8, w19, #16, #14
    7c50:      	cmp	w19, w21
    7c54:      	mov	w9, #0x30               // =48
    7c58:      	mov	w10, #0x38              // =56
    7c5c:      	csel	x9, x10, x9, ne
    7c60:      	cmp	x9, x8
    7c64:      	b.ne	0x873c <smcinvoke_ioctl+0xd00>
    7c68:      	mov	w8, #0x9802             // =38914
    7c6c:      	stp	xzr, xzr, [x29, #-0x30]
    7c70:      	movk	w8, #0xc030, lsl #16
    7c74:      	stp	xzr, xzr, [x29, #-0x40]
    7c78:      	cmp	w19, w8
    7c7c:      	stp	xzr, xzr, [x29, #-0x50]
    7c80:      	b.eq	0x7e04 <smcinvoke_ioctl+0x3c8>
    7c84:      	add	x0, sp, #0x60
    7c88:      	mov	x1, x23
    7c8c:      	mov	w2, #0x38               // =56
    7c90:      	bl	0xa12c <_copy_from_user>
    7c94:      	cbnz	x0, 0x875c <smcinvoke_ioctl+0xd20>
    7c98:      	ldr	w8, [sp, #0x74]
    7c9c:      	mov	w9, #0x18               // =24
    7ca0:      	b	0x7e48 <smcinvoke_ioctl+0x40c>
    7ca4:      	add	x0, sp, #0xd0
    7ca8:      	mov	x1, x23
    7cac:      	mov	w2, #0x10               // =16
    7cb0:      	bl	0xa12c <_copy_from_user>
    7cb4:      	cbnz	x0, 0x8748 <smcinvoke_ioctl+0xd0c>
    7cb8:      	adrp	x8, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7cbc:      	mov	w1, #0xdc0              // =3520
    7cc0:      	mov	w2, #0x170              // =368
    7cc4:      	ldr	x0, [x8]
    7cc8:      	bl	0x7cc8 <smcinvoke_ioctl+0x28c>
    7ccc:      	cbz	x0, 0x7e70 <smcinvoke_ioctl+0x434>
    7cd0:      	mov	w8, #0x1                // =1
    7cd4:      	mov	x20, x0
    7cd8:      	mov	w21, #0x8647            // =34375
    7cdc:      	str	w8, [x0, #0x8]
    7ce0:      	add	x0, x0, #0x10
    7ce4:      	adrp	x1, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7ce8:      	add	x1, x1, #0x0
    7cec:      	adrp	x2, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7cf0:      	add	x2, x2, #0x0
    7cf4:      	movk	w21, #0x61c8, lsl #16
    7cf8:      	bl	0x7cf8 <smcinvoke_ioctl+0x2bc>
    7cfc:      	add	x0, x20, #0x28
    7d00:      	adrp	x1, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7d04:      	add	x1, x1, #0x0
    7d08:      	adrp	x2, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7d0c:      	add	x2, x2, #0x0
    7d10:      	bl	0x7d10 <smcinvoke_ioctl+0x2d4>
    7d14:      	ldr	x8, [sp, #0xd0]
    7d18:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7d1c:      	add	x0, x0, #0x0
    7d20:      	stp	xzr, xzr, [x20, #0x50]
    7d24:      	stp	x8, xzr, [x20, #0x40]
    7d28:      	add	x8, x20, #0x158
    7d2c:      	stp	xzr, xzr, [x20, #0x60]
    7d30:      	stp	xzr, xzr, [x20, #0x70]
    7d34:      	stp	xzr, xzr, [x20, #0x80]
    7d38:      	stp	xzr, xzr, [x20, #0x90]
    7d3c:      	stp	xzr, xzr, [x20, #0xa0]
    7d40:      	stp	xzr, xzr, [x20, #0xb0]
    7d44:      	stp	xzr, xzr, [x20, #0xc0]
    7d48:      	stp	xzr, xzr, [x20, #0xd0]
    7d4c:      	stp	xzr, xzr, [x20, #0xe0]
    7d50:      	stp	xzr, xzr, [x20, #0xf0]
    7d54:      	stp	xzr, xzr, [x20, #0x100]
    7d58:      	stp	xzr, xzr, [x20, #0x110]
    7d5c:      	stp	xzr, xzr, [x20, #0x120]
    7d60:      	stp	xzr, xzr, [x20, #0x130]
    7d64:      	str	xzr, [x20, #0x140]
    7d68:      	str	x8, [x20, #0x158]
    7d6c:      	str	x8, [x20, #0x160]
    7d70:      	strb	wzr, [x20, #0x168]
    7d74:      	bl	0x7d74 <smcinvoke_ioctl+0x338>
    7d78:      	adrp	x10, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7d7c:      	ldrh	w8, [x10]
    7d80:      	add	w9, w8, #0x1
    7d84:      	tst	w9, #0x10000
    7d88:      	mov	w9, #0x11               // =17
    7d8c:      	csinc	w8, w9, w8, ne
    7d90:      	and	w9, w8, #0xffff
    7d94:      	strh	w8, [x10]
    7d98:      	mul	w9, w9, w21
    7d9c:      	lsr	w11, w9, #24
    7da0:      	adrp	x9, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7da4:      	add	x9, x9, #0x0
    7da8:      	ldr	x12, [x9, w11, uxtw #3]
    7dac:      	cbz	x12, 0x7f08 <smcinvoke_ioctl+0x4cc>
    7db0:      	sub	x13, x12, #0x148
    7db4:      	cbz	x13, 0x7f08 <smcinvoke_ioctl+0x4cc>
    7db8:      	ldrh	w11, [x13]
    7dbc:      	cmp	w11, w8, uxth
    7dc0:      	b.eq	0x7dd8 <smcinvoke_ioctl+0x39c>
    7dc4:      	ldr	x11, [x13, #0x148]
    7dc8:      	cbz	x11, 0x7ef8 <smcinvoke_ioctl+0x4bc>
    7dcc:      	sub	x13, x11, #0x148
    7dd0:      	cbnz	x13, 0x7db8 <smcinvoke_ioctl+0x37c>
    7dd4:      	b	0x7ef8 <smcinvoke_ioctl+0x4bc>
    7dd8:      	add	w8, w8, #0x1
    7ddc:      	and	w11, w8, #0xffff
    7de0:      	strh	w8, [x10]
    7de4:      	mul	w11, w11, w21
    7de8:      	lsr	w11, w11, #24
    7dec:      	ldr	x12, [x9, w11, uxtw #3]
    7df0:      	sub	x13, x12, #0x148
    7df4:      	cmp	x12, #0x0
    7df8:      	ccmp	x13, #0x0, #0x4, ne
    7dfc:      	b.ne	0x7db8 <smcinvoke_ioctl+0x37c>
    7e00:      	b	0x7f08 <smcinvoke_ioctl+0x4cc>
    7e04:      	sub	x0, x29, #0x50
    7e08:      	mov	x1, x23
    7e0c:      	mov	w2, #0x30               // =48
    7e10:      	bl	0xa12c <_copy_from_user>
    7e14:      	cbnz	x0, 0x875c <smcinvoke_ioctl+0xd20>
    7e18:      	ldp	w8, w9, [x29, #-0x50]
    7e1c:      	ldp	w10, w11, [x29, #-0x48]
    7e20:      	sxtw	x11, w11
    7e24:      	stp	w8, w10, [sp, #0x60]
    7e28:      	ldp	w8, w12, [x29, #-0x40]
    7e2c:      	stp	x9, x11, [sp, #0x78]
    7e30:      	stp	w8, w12, [sp, #0x68]
    7e34:      	ldp	w10, w8, [x29, #-0x38]
    7e38:      	stp	w10, w8, [sp, #0x70]
    7e3c:      	ldp	x9, x10, [x29, #-0x30]
    7e40:      	stp	x9, x10, [sp, #0x88]
    7e44:      	mov	w9, #0x10               // =16
    7e48:      	cmp	x9, w8, uxtw
    7e4c:      	b.ne	0x8770 <smcinvoke_ioctl+0xd34>
    7e50:      	orr	w8, w8, #0x8
    7e54:      	cmp	w8, #0x18
    7e58:      	b.ne	0x7e68 <smcinvoke_ioctl+0x42c>
    7e5c:      	ldp	x9, x8, [sp, #0x88]
    7e60:      	cmn	x9, x8
    7e64:      	b.lo	0x7e78 <smcinvoke_ioctl+0x43c>
    7e68:      	mov	x20, #-0x16             // =-22
    7e6c:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7e70:      	mov	x20, #-0xc              // =-12
    7e74:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7e78:      	ldr	w8, [x24, #0x8]
    7e7c:      	cmp	w8, #0x1
    7e80:      	b.ne	0x8c3c <smcinvoke_ioctl+0x1200>
    7e84:      	mov	w22, #0x8647            // =34375
    7e88:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7e8c:      	add	x0, x0, #0x0
    7e90:      	movk	w22, #0x61c8, lsl #16
    7e94:      	bl	0x7e94 <smcinvoke_ioctl+0x458>
    7e98:      	ldrh	w2, [x24, #0xc]
    7e9c:      	adrp	x9, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7ea0:      	add	x9, x9, #0x0
    7ea4:      	mul	w8, w2, w22
    7ea8:      	lsr	w8, w8, #24
    7eac:      	ldr	x8, [x9, w8, uxtw #3]
    7eb0:      	cbz	x8, 0x7ed0 <smcinvoke_ioctl+0x494>
    7eb4:      	sub	x20, x8, #0x148
    7eb8:      	cbz	x20, 0x7ed0 <smcinvoke_ioctl+0x494>
    7ebc:      	ldrh	w8, [x20]
    7ec0:      	cmp	w8, w2
    7ec4:      	b.eq	0x7f74 <smcinvoke_ioctl+0x538>
    7ec8:      	ldr	x8, [x20, #0x148]
    7ecc:      	cbnz	x8, 0x7eb4 <smcinvoke_ioctl+0x478>
    7ed0:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7ed4:      	add	x0, x0, #0x0
    7ed8:      	adrp	x1, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7edc:      	add	x1, x1, #0x0
    7ee0:      	bl	0x7ee0 <smcinvoke_ioctl+0x4a4>
    7ee4:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7ee8:      	add	x0, x0, #0x0
    7eec:      	bl	0x7eec <smcinvoke_ioctl+0x4b0>
    7ef0:      	mov	x20, #-0x16             // =-22
    7ef4:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7ef8:      	and	w10, w8, #0xffff
    7efc:      	mul	w10, w10, w21
    7f00:      	lsr	w11, w10, #24
    7f04:      	ldr	x12, [x9, w11, uxtw #3]
    7f08:      	strh	w8, [x20]
    7f0c:      	add	x8, x9, x11, lsl #3
    7f10:      	add	x9, x20, #0x148
    7f14:      	str	x12, [x20, #0x148]
    7f18:      	cbz	x12, 0x7f20 <smcinvoke_ioctl+0x4e4>
    7f1c:      	str	x9, [x12, #0x8]
    7f20:      	str	x9, [x8]
    7f24:      	adrp	x9, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7f28:      	str	x8, [x20, #0x150]
    7f2c:      	ldr	x10, [x9]
    7f30:      	ldr	x8, [sp, #0xd0]
    7f34:      	cmp	x10, x8
    7f38:      	b.hs	0x7f40 <smcinvoke_ioctl+0x504>
    7f3c:      	str	x8, [x9]
    7f40:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7f44:      	add	x0, x0, #0x0
    7f48:      	bl	0x7f48 <smcinvoke_ioctl+0x50c>
    7f4c:      	ldrh	w1, [x20]
    7f50:      	add	x2, sp, #0x60
    7f54:      	mov	w0, #0x1                // =1
    7f58:      	mov	x3, xzr
    7f5c:      	bl	0x78a8 <get_fd_for_obj_pending>
    7f60:      	cbz	w0, 0x7f6c <smcinvoke_ioctl+0x530>
    7f64:      	ldrh	w0, [x20]
    7f68:      	bl	0x68d4 <release_cb_server>
    7f6c:      	ldrsw	x20, [sp, #0x60]
    7f70:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    7f74:      	add	x28, x20, #0x8
    7f78:      	str	x24, [sp, #0x58]
    7f7c:      	str	x23, [sp, #0x30]
    7f80:      	b	0x9564 <smcinvoke_ioctl+0x1b28>
    7f84:      	mov	w8, #0x1                // =1
    7f88:      	ldadd	w8, w8, [x28]
    7f8c:      	cbz	w8, 0x957c <smcinvoke_ioctl+0x1b40>
    7f90:      	add	w9, w8, #0x1
    7f94:      	orr	w8, w9, w8
    7f98:      	tbnz	w8, #0x1f, 0x9158 <smcinvoke_ioctl+0x171c>
    7f9c:      	ldrh	w8, [x20, #0x2]
    7fa0:      	cmp	w8, #0x1
    7fa4:      	b.ne	0x7fac <smcinvoke_ioctl+0x570>
    7fa8:      	strh	wzr, [x20, #0x2]
    7fac:      	mrs	x24, SP_EL0
    7fb0:      	ldr	w8, [x24, #0x618]
    7fb4:      	mov	w9, #0x1                // =1
    7fb8:      	ldrb	w10, [x20, #0x168]
    7fbc:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7fc0:      	add	x0, x0, #0x0
    7fc4:      	and	x8, x8, #0x3
    7fc8:      	lsl	w8, w9, w8
    7fcc:      	bic	w8, w10, w8
    7fd0:      	strb	w8, [x20, #0x168]
    7fd4:      	bl	0x7fd4 <smcinvoke_ioctl+0x598>
    7fd8:      	ldr	w8, [sp, #0x60]
    7fdc:      	stp	x24, x28, [sp, #0x38]
    7fe0:      	cbz	w8, 0x8054 <smcinvoke_ioctl+0x618>
    7fe4:      	ldr	w21, [x24, #0x618]
    7fe8:      	ldr	w23, [x24, #0x61c]
    7fec:      	nop
    7ff0:      	adrp	x0, 0x7000 <trace_raw_output_process_tzcb_req_wait+0x7c>
    7ff4:      	add	x0, x0, #0x0
    7ff8:      	bl	0x7ff8 <smcinvoke_ioctl+0x5bc>
    7ffc:      	ldr	w8, [sp, #0x78]
    8000:      	mul	w9, w8, w22
    8004:      	lsr	w9, w9, #28
    8008:      	add	x9, x20, w9, uxtw #3
    800c:      	ldr	x9, [x9, #0xc8]
    8010:      	cbz	x9, 0x8030 <smcinvoke_ioctl+0x5f4>
    8014:      	sub	x24, x9, #0x20
    8018:      	cbz	x24, 0x8030 <smcinvoke_ioctl+0x5f4>
    801c:      	ldr	w9, [x24]
    8020:      	cmp	w9, w8
    8024:      	b.eq	0x8a94 <smcinvoke_ioctl+0x1058>
    8028:      	ldr	x9, [x24, #0x20]
    802c:      	cbnz	x9, 0x8014 <smcinvoke_ioctl+0x5d8>
    8030:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8034:      	add	x0, x0, #0x0
    8038:      	bl	0x8038 <smcinvoke_ioctl+0x5fc>
    803c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8040:      	add	x0, x0, #0x0
    8044:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8048:      	add	x1, x1, #0x0
    804c:      	bl	0x804c <smcinvoke_ioctl+0x610>
    8050:      	cbnz	w0, 0x8ca8 <smcinvoke_ioctl+0x126c>
    8054:      	mov	w21, #0x9802            // =38914
    8058:      	add	x26, x20, #0x10
    805c:      	adrp	x27, 0x8000 <smcinvoke_ioctl+0x5c4>
    8060:      	add	x27, x27, #0x0
    8064:      	movk	w21, #0xc030, lsl #16
    8068:      	ldr	x8, [x20, #0x48]
    806c:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8070:      	ldr	x8, [x20, #0x50]
    8074:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8078:      	ldr	x8, [x20, #0x58]
    807c:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8080:      	ldr	x8, [x20, #0x60]
    8084:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8088:      	ldr	x8, [x20, #0x68]
    808c:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8090:      	ldr	x8, [x20, #0x70]
    8094:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    8098:      	ldr	x8, [x20, #0x78]
    809c:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80a0:      	ldr	x8, [x20, #0x80]
    80a4:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80a8:      	ldr	x8, [x20, #0x88]
    80ac:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80b0:      	ldr	x8, [x20, #0x90]
    80b4:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80b8:      	ldr	x8, [x20, #0x98]
    80bc:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80c0:      	ldr	x8, [x20, #0xa0]
    80c4:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80c8:      	ldr	x8, [x20, #0xa8]
    80cc:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80d0:      	ldr	x8, [x20, #0xb0]
    80d4:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80d8:      	ldr	x8, [x20, #0xb8]
    80dc:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80e0:      	ldr	x8, [x20, #0xc0]
    80e4:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    80e8:      	sub	x0, x29, #0x50
    80ec:      	mov	w1, wzr
    80f0:      	mov	x24, x28
    80f4:      	stp	xzr, xzr, [x29, #-0x38]
    80f8:      	stp	xzr, xzr, [x29, #-0x48]
    80fc:      	stur	xzr, [x29, #-0x50]
    8100:      	bl	0x8100 <smcinvoke_ioctl+0x6c4>
    8104:      	sub	x1, x29, #0x50
    8108:      	mov	x0, x26
    810c:      	mov	w2, #0x1                // =1
    8110:      	bl	0x8110 <smcinvoke_ioctl+0x6d4>
    8114:      	ldr	x8, [x20, #0x48]
    8118:      	cbz	x8, 0x8130 <smcinvoke_ioctl+0x6f4>
    811c:      	sub	x1, x29, #0x50
    8120:      	mov	x0, x26
    8124:      	bl	0x8124 <smcinvoke_ioctl+0x6e8>
    8128:      	mov	x28, x24
    812c:      	b	0x81dc <smcinvoke_ioctl+0x7a0>
    8130:      	mov	x25, x0
    8134:      	ldr	x8, [x20, #0x50]
    8138:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    813c:      	ldr	x8, [x20, #0x58]
    8140:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8144:      	ldr	x8, [x20, #0x60]
    8148:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    814c:      	ldr	x8, [x20, #0x68]
    8150:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8154:      	ldr	x8, [x20, #0x70]
    8158:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    815c:      	ldr	x8, [x20, #0x78]
    8160:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8164:      	ldr	x8, [x20, #0x80]
    8168:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    816c:      	ldr	x8, [x20, #0x88]
    8170:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8174:      	ldr	x8, [x20, #0x90]
    8178:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    817c:      	ldr	x8, [x20, #0x98]
    8180:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8184:      	ldr	x8, [x20, #0xa0]
    8188:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    818c:      	ldr	x8, [x20, #0xa8]
    8190:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    8194:      	ldr	x8, [x20, #0xb0]
    8198:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    819c:      	ldr	x8, [x20, #0xb8]
    81a0:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    81a4:      	ldr	x8, [x20, #0xc0]
    81a8:      	cbnz	x8, 0x811c <smcinvoke_ioctl+0x6e0>
    81ac:      	cbnz	x25, 0x81d4 <smcinvoke_ioctl+0x798>
    81b0:      	bl	0x81b0 <smcinvoke_ioctl+0x774>
    81b4:      	sub	x1, x29, #0x50
    81b8:      	mov	x0, x26
    81bc:      	mov	w2, #0x1                // =1
    81c0:      	bl	0x81c0 <smcinvoke_ioctl+0x784>
    81c4:      	ldr	x8, [x20, #0x48]
    81c8:      	mov	x25, x0
    81cc:      	cbz	x8, 0x8134 <smcinvoke_ioctl+0x6f8>
    81d0:      	b	0x811c <smcinvoke_ioctl+0x6e0>
    81d4:      	mov	x28, x24
    81d8:      	cbnz	w25, 0x958c <smcinvoke_ioctl+0x1b50>
    81dc:      	cmp	w19, w21
    81e0:      	b.ne	0x81f4 <smcinvoke_ioctl+0x7b8>
    81e4:      	add	x0, sp, #0xd0
    81e8:      	mov	w1, #0xf                // =15
    81ec:      	bl	0x9e58 <smci_pending_reserve_owners>
    81f0:      	cbnz	w0, 0x8ca0 <smcinvoke_ioctl+0x1264>
    81f4:      	mov	x0, x27
    81f8:      	bl	0x81f8 <smcinvoke_ioctl+0x7bc>
    81fc:      	ldr	x22, [x20, #0x48]
    8200:      	cbz	x22, 0x820c <smcinvoke_ioctl+0x7d0>
    8204:      	sub	x24, x22, #0x20
    8208:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    820c:      	ldr	x22, [x20, #0x50]
    8210:      	cbz	x22, 0x821c <smcinvoke_ioctl+0x7e0>
    8214:      	sub	x24, x22, #0x20
    8218:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    821c:      	ldr	x22, [x20, #0x58]
    8220:      	cbz	x22, 0x822c <smcinvoke_ioctl+0x7f0>
    8224:      	sub	x24, x22, #0x20
    8228:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    822c:      	ldr	x22, [x20, #0x60]
    8230:      	cbz	x22, 0x823c <smcinvoke_ioctl+0x800>
    8234:      	sub	x24, x22, #0x20
    8238:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    823c:      	ldr	x22, [x20, #0x68]
    8240:      	cbz	x22, 0x824c <smcinvoke_ioctl+0x810>
    8244:      	sub	x24, x22, #0x20
    8248:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    824c:      	ldr	x22, [x20, #0x70]
    8250:      	cbz	x22, 0x825c <smcinvoke_ioctl+0x820>
    8254:      	sub	x24, x22, #0x20
    8258:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    825c:      	ldr	x22, [x20, #0x78]
    8260:      	cbz	x22, 0x826c <smcinvoke_ioctl+0x830>
    8264:      	sub	x24, x22, #0x20
    8268:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    826c:      	ldr	x22, [x20, #0x80]
    8270:      	cbz	x22, 0x827c <smcinvoke_ioctl+0x840>
    8274:      	sub	x24, x22, #0x20
    8278:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    827c:      	ldr	x22, [x20, #0x88]
    8280:      	cbz	x22, 0x828c <smcinvoke_ioctl+0x850>
    8284:      	sub	x24, x22, #0x20
    8288:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    828c:      	ldr	x22, [x20, #0x90]
    8290:      	cbz	x22, 0x829c <smcinvoke_ioctl+0x860>
    8294:      	sub	x24, x22, #0x20
    8298:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    829c:      	ldr	x22, [x20, #0x98]
    82a0:      	cbz	x22, 0x82ac <smcinvoke_ioctl+0x870>
    82a4:      	sub	x24, x22, #0x20
    82a8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82ac:      	ldr	x22, [x20, #0xa0]
    82b0:      	cbz	x22, 0x82bc <smcinvoke_ioctl+0x880>
    82b4:      	sub	x24, x22, #0x20
    82b8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82bc:      	ldr	x22, [x20, #0xa8]
    82c0:      	cbz	x22, 0x82cc <smcinvoke_ioctl+0x890>
    82c4:      	sub	x24, x22, #0x20
    82c8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82cc:      	ldr	x22, [x20, #0xb0]
    82d0:      	cbz	x22, 0x82dc <smcinvoke_ioctl+0x8a0>
    82d4:      	sub	x24, x22, #0x20
    82d8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82dc:      	ldr	x22, [x20, #0xb8]
    82e0:      	cbz	x22, 0x82ec <smcinvoke_ioctl+0x8b0>
    82e4:      	sub	x24, x22, #0x20
    82e8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82ec:      	ldr	x22, [x20, #0xc0]
    82f0:      	cbz	x22, 0x82fc <smcinvoke_ioctl+0x8c0>
    82f4:      	sub	x24, x22, #0x20
    82f8:      	cbnz	x24, 0x8310 <smcinvoke_ioctl+0x8d4>
    82fc:      	mov	x0, x27
    8300:      	bl	0x8300 <smcinvoke_ioctl+0x8c4>
    8304:      	ldr	x8, [x20, #0x48]
    8308:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    830c:      	b	0x8070 <smcinvoke_ioctl+0x634>
    8310:      	add	x0, x22, #0x10
    8314:      	b	0x95f4 <smcinvoke_ioctl+0x1bb8>
    8318:      	mov	w8, #0x1                // =1
    831c:      	ldadd	w8, w8, [x0]
    8320:      	cbz	w8, 0x960c <smcinvoke_ioctl+0x1bd0>
    8324:      	add	w9, w8, #0x1
    8328:      	orr	w8, w9, w8
    832c:      	tbnz	w8, #0x1f, 0x9160 <smcinvoke_ioctl+0x1724>
    8330:      	ldr	x8, [x22, #0x8]
    8334:      	cbz	x8, 0x834c <smcinvoke_ioctl+0x910>
    8338:      	ldr	x9, [x22]
    833c:      	str	x9, [x8]
    8340:      	cbz	x9, 0x8348 <smcinvoke_ioctl+0x90c>
    8344:      	str	x8, [x9, #0x8]
    8348:      	stp	xzr, xzr, [x22]
    834c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8350:      	add	x0, x0, #0x0
    8354:      	bl	0x8354 <smcinvoke_ioctl+0x918>
    8358:      	mov	w8, #0x2                // =2
    835c:      	add	x13, sp, #0xd0
    8360:      	str	w8, [x24, #0x4]
    8364:      	ldr	x8, [sp, #0x58]
    8368:      	stur	xzr, [x29, #-0x50]
    836c:      	ldrh	w8, [x8, #0xc]
    8370:      	stp	xzr, xzr, [x29, #-0x48]
    8374:      	ldp	x22, x14, [x24, #0x8]
    8378:      	str	w8, [sp, #0x54]
    837c:      	ldr	w8, [x22, #0xc]
    8380:      	str	x14, [sp, #0x58]
    8384:      	ubfx	x9, x8, #4, #4
    8388:      	ubfx	x10, x8, #8, #4
    838c:      	ubfx	x11, x8, #12, #4
    8390:      	and	x12, x8, #0xf
    8394:      	add	x12, x9, x12
    8398:      	add	x9, x11, x10
    839c:      	add	x23, x9, x12
    83a0:      	mov	w9, #0x9802             // =38914
    83a4:      	lsl	x11, x23, #3
    83a8:      	movk	w9, #0xc030, lsl #16
    83ac:      	cmp	w19, w9
    83b0:      	add	x11, x11, #0x10
    83b4:      	csel	x21, xzr, x13, ne
    83b8:      	cmp	x11, x14
    83bc:      	b.hi	0x89f8 <smcinvoke_ioctl+0xfbc>
    83c0:      	ldr	w27, [sp, #0x74]
    83c4:      	cmp	w19, w9
    83c8:      	mov	w9, w23
    83cc:      	mov	w11, w27
    83d0:      	b.ne	0x8494 <smcinvoke_ioctl+0xa58>
    83d4:      	mov	w9, w23
    83d8:      	mov	w11, w27
    83dc:      	cbz	w10, 0x8494 <smcinvoke_ioctl+0xa58>
    83e0:      	add	x10, x22, w12, uxtw #3
    83e4:      	mov	w11, #0x9802            // =38914
    83e8:      	mov	w9, w12
    83ec:      	movk	w11, #0xc030, lsl #16
    83f0:      	add	x10, x10, #0x10
    83f4:      	b	0x8430 <smcinvoke_ioctl+0x9f4>
    83f8:      	add	x8, x21, w8, uxtw #3
    83fc:      	ldr	x12, [x8, #0x110]
    8400:      	str	w13, [x12, #0x10]
    8404:      	ldr	x8, [x8, #0x110]
    8408:      	str	wzr, [x8, #0x14]
    840c:      	ldr	w8, [x22, #0xc]
    8410:      	ubfx	w12, w8, #4, #4
    8414:      	and	w13, w8, #0xf
    8418:      	ubfx	w14, w8, #8, #4
    841c:      	add	x9, x9, #0x1
    8420:      	add	w12, w12, w13
    8424:      	add	w13, w12, w14
    8428:      	cmp	x9, x13
    842c:      	b.hs	0x8488 <smcinvoke_ioctl+0xa4c>
    8430:      	ldr	w13, [x10], #0x8
    8434:      	cmp	w13, #0x1
    8438:      	b.lt	0x8410 <smcinvoke_ioctl+0x9d4>
    843c:      	neg	w8, w12
    8440:      	add	x8, x9, x8
    8444:      	cmp	w8, #0x10
    8448:      	b.hs	0x94c0 <smcinvoke_ioctl+0x1a84>
    844c:      	cmp	w19, w11
    8450:      	b.eq	0x83f8 <smcinvoke_ioctl+0x9bc>
    8454:      	brk	#0x1
    8458:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    845c:      	add	x0, x0, #0x0
    8460:      	bl	0x8460 <smcinvoke_ioctl+0xa24>
    8464:      	ldr	w8, [sp, #0xd0]
    8468:      	cmn	w8, #0x2
    846c:      	b.gt	0x8640 <smcinvoke_ioctl+0xc04>
    8470:      	mov	w9, #-0x2               // =-2
    8474:      	ldrh	w0, [x20, #0xc]
    8478:      	sub	w1, w9, w8
    847c:      	bl	0xa90c <put_pending_cbobj_locked>
    8480:      	sxtw	x20, w0
    8484:      	b	0x8644 <smcinvoke_ioctl+0xc08>
    8488:      	ubfx	w8, w8, #12, #4
    848c:      	ldr	w11, [sp, #0x74]
    8490:      	add	w9, w13, w8
    8494:      	orr	w8, w11, #0x8
    8498:      	cmp	w8, #0x18
    849c:      	b.ne	0x89f8 <smcinvoke_ioctl+0xfbc>
    84a0:      	ldp	x8, x10, [sp, #0x88]
    84a4:      	cmn	x8, x10
    84a8:      	b.hs	0x89f8 <smcinvoke_ioctl+0xfbc>
    84ac:      	mov	w10, w11
    84b0:      	udiv	x8, x8, x10
    84b4:      	cmp	x8, w9, uxtw
    84b8:      	b.lo	0x89f8 <smcinvoke_ioctl+0xfbc>
    84bc:      	ldr	w8, [x24]
    84c0:      	ldr	w1, [sp, #0x54]
    84c4:      	mov	w3, #0x1                // =1
    84c8:      	mov	w4, wzr
    84cc:      	mov	x5, x21
    84d0:      	str	x8, [sp, #0x78]
    84d4:      	add	x8, sp, #0x60
    84d8:      	ldr	w0, [x22, #0x4]
    84dc:      	add	x2, x8, #0x20
    84e0:      	bl	0xb55c <smci_get_uhandle_pending>
    84e4:      	cbnz	w0, 0x89f8 <smcinvoke_ioctl+0xfbc>
    84e8:      	ldr	w8, [sp, #0x74]
    84ec:      	str	x21, [sp, #0x48]
    84f0:      	ldr	x21, [sp, #0x80]
    84f4:      	ldp	w25, w28, [x22, #0x8]
    84f8:      	cmp	w8, #0x10
    84fc:      	stp	w25, w28, [sp, #0x68]
    8500:      	b.ne	0x850c <smcinvoke_ioctl+0xad0>
    8504:      	sxtw	x21, w21
    8508:      	str	x21, [sp, #0x80]
    850c:      	umull	x27, w23, w27
    8510:      	ldr	w23, [x22, #0x4]
    8514:      	nop
    8518:      	ldr	w9, [x22, #0xc]
    851c:      	tst	w9, #0xf
    8520:      	b.eq	0x8654 <smcinvoke_ioctl+0xc18>
    8524:      	mov	x28, xzr
    8528:      	add	x26, x22, #0x14
    852c:      	ldr	w8, [x26]
    8530:      	neg	w9, w27
    8534:      	and	x9, x9, #0x7
    8538:      	stur	x8, [x29, #-0x48]
    853c:      	adds	x9, x27, x9
    8540:      	ldur	w10, [x26, #-0x4]
    8544:      	csinv	x27, x9, xzr, lo
    8548:      	ldr	x9, [sp, #0x58]
    854c:      	subs	x9, x9, x10
    8550:      	b.lo	0x8c1c <smcinvoke_ioctl+0x11e0>
    8554:      	ldr	w10, [x26]
    8558:      	cmp	x9, x10
    855c:      	b.lo	0x8c1c <smcinvoke_ioctl+0x11e0>
    8560:      	ldr	x11, [sp, #0x88]
    8564:      	subs	x9, x11, x27
    8568:      	b.lo	0x8c1c <smcinvoke_ioctl+0x11e0>
    856c:      	cmp	x9, x8
    8570:      	b.lo	0x8c1c <smcinvoke_ioctl+0x11e0>
    8574:      	ldr	w8, [sp, #0x74]
    8578:      	ldr	x10, [sp, #0x90]
    857c:      	mov	w25, #-0xe              // =-14
    8580:      	mul	x9, x28, x8
    8584:      	add	x13, x10, x27
    8588:      	stur	x13, [x29, #-0x50]
    858c:      	cmn	x9, x10
    8590:      	cset	w12, hs
    8594:      	subs	x11, x11, x9
    8598:      	b.lo	0x9078 <smcinvoke_ioctl+0x163c>
    859c:      	cmp	x11, x8
    85a0:      	b.lo	0x9078 <smcinvoke_ioctl+0x163c>
    85a4:      	tbnz	w12, #0x0, 0x9078 <smcinvoke_ioctl+0x163c>
    85a8:      	cmp	w8, #0x10
    85ac:      	add	x0, x9, x10
    85b0:      	str	xzr, [sp, #0xa0]
    85b4:      	b.eq	0x85cc <smcinvoke_ioctl+0xb90>
    85b8:      	cmp	w8, #0x18
    85bc:      	b.ne	0x9074 <smcinvoke_ioctl+0x1638>
    85c0:      	sub	x1, x29, #0x50
    85c4:      	mov	w2, #0x18               // =24
    85c8:      	b	0x85dc <smcinvoke_ioctl+0xba0>
    85cc:      	ldp	x8, x9, [x29, #-0x50]
    85d0:      	add	x1, sp, #0x98
    85d4:      	mov	w2, #0x10               // =16
    85d8:      	stp	x8, x9, [sp, #0x98]
    85dc:      	bl	0xb734 <_copy_to_user>
    85e0:      	cbnz	x0, 0x9074 <smcinvoke_ioctl+0x1638>
    85e4:      	ldr	w21, [x26]
    85e8:      	tbnz	w21, #0x1f, 0x9070 <smcinvoke_ioctl+0x1634>
    85ec:      	ldur	w8, [x26, #-0x4]
    85f0:      	ldur	x23, [x29, #-0x50]
    85f4:      	mov	x1, x21
    85f8:      	mov	w2, #0x1                // =1
    85fc:      	add	x25, x22, x8
    8600:      	mov	x0, x25
    8604:      	bl	0x8604 <smcinvoke_ioctl+0xbc8>
    8608:      	mov	x0, x23
    860c:      	mov	x1, x25
    8610:      	mov	x2, x21
    8614:      	bl	0xb734 <_copy_to_user>
    8618:      	cbnz	x0, 0x9074 <smcinvoke_ioctl+0x1638>
    861c:      	ldr	w9, [x22, #0xc]
    8620:      	ldur	x10, [x29, #-0x48]
    8624:      	add	x28, x28, #0x1
    8628:      	add	x26, x26, #0x8
    862c:      	and	x8, x9, #0xf
    8630:      	add	x27, x10, x27
    8634:      	cmp	x28, x8
    8638:      	b.lo	0x852c <smcinvoke_ioctl+0xaf0>
    863c:      	b	0x8658 <smcinvoke_ioctl+0xc1c>
    8640:      	mov	x20, xzr
    8644:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8648:      	add	x0, x0, #0x0
    864c:      	bl	0x864c <smcinvoke_ioctl+0xc10>
    8650:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    8654:      	mov	w8, wzr
    8658:      	ubfx	w10, w9, #4, #4
    865c:      	cbz	w10, 0x878c <smcinvoke_ioctl+0xd50>
    8660:      	add	x9, x22, w8, uxtw #3
    8664:      	mov	w21, w8
    8668:      	add	x23, x9, #0x14
    866c:      	neg	w8, w27
    8670:      	ldr	x11, [sp, #0x88]
    8674:      	and	x8, x8, #0x7
    8678:      	adds	x8, x27, x8
    867c:      	csinv	x26, x8, xzr, lo
    8680:      	ldr	w8, [x23], #0x8
    8684:      	subs	x9, x11, x26
    8688:      	ccmp	x9, x8, #0x0, hs
    868c:      	stur	x8, [x29, #-0x48]
    8690:      	b.lo	0x8c1c <smcinvoke_ioctl+0x11e0>
    8694:      	ldr	w8, [sp, #0x74]
    8698:      	ldr	x10, [sp, #0x90]
    869c:      	mov	w25, #-0xe              // =-14
    86a0:      	mul	x9, x21, x8
    86a4:      	add	x13, x10, x26
    86a8:      	stur	x13, [x29, #-0x50]
    86ac:      	cmn	x9, x10
    86b0:      	cset	w12, hs
    86b4:      	subs	x11, x11, x9
    86b8:      	ccmp	x11, x8, #0x0, hs
    86bc:      	b.lo	0x9078 <smcinvoke_ioctl+0x163c>
    86c0:      	tbnz	w12, #0x0, 0x9078 <smcinvoke_ioctl+0x163c>
    86c4:      	cmp	w8, #0x10
    86c8:      	add	x0, x9, x10
    86cc:      	str	xzr, [sp, #0xa0]
    86d0:      	b.eq	0x86e8 <smcinvoke_ioctl+0xcac>
    86d4:      	cmp	w8, #0x18
    86d8:      	b.ne	0x9074 <smcinvoke_ioctl+0x1638>
    86dc:      	sub	x1, x29, #0x50
    86e0:      	mov	w2, #0x18               // =24
    86e4:      	b	0x86f8 <smcinvoke_ioctl+0xcbc>
    86e8:      	ldp	x8, x9, [x29, #-0x50]
    86ec:      	add	x1, sp, #0x98
    86f0:      	mov	w2, #0x10               // =16
    86f4:      	stp	x8, x9, [sp, #0x98]
    86f8:      	bl	0xb734 <_copy_to_user>
    86fc:      	cbnz	x0, 0x9074 <smcinvoke_ioctl+0x1638>
    8700:      	ldr	w9, [x22, #0xc]
    8704:      	ldur	x11, [x29, #-0x48]
    8708:      	add	x21, x21, #0x1
    870c:      	ubfx	x8, x9, #4, #4
    8710:      	and	x10, x9, #0xf
    8714:      	add	x27, x11, x26
    8718:      	add	x8, x8, x10
    871c:      	cmp	x21, x8
    8720:      	b.lo	0x866c <smcinvoke_ioctl+0xc30>
    8724:      	b	0x8790 <smcinvoke_ioctl+0xd54>
    8728:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    872c:      	add	x0, x0, #0x0
    8730:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8734:      	add	x1, x1, #0x0
    8738:      	b	0x8780 <smcinvoke_ioctl+0xd44>
    873c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8740:      	add	x0, x0, #0x0
    8744:      	b	0x8778 <smcinvoke_ioctl+0xd3c>
    8748:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    874c:      	add	x0, x0, #0x0
    8750:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8754:      	add	x1, x1, #0x0
    8758:      	b	0x8c10 <smcinvoke_ioctl+0x11d4>
    875c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8760:      	add	x0, x0, #0x0
    8764:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8768:      	add	x1, x1, #0x0
    876c:      	b	0x8c10 <smcinvoke_ioctl+0x11d4>
    8770:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8774:      	add	x0, x0, #0x0
    8778:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    877c:      	add	x1, x1, #0x0
    8780:      	bl	0x8780 <smcinvoke_ioctl+0xd44>
    8784:      	mov	x20, #-0x16             // =-22
    8788:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    878c:      	add	w8, w10, w8
    8790:      	tst	w9, #0xf00
    8794:      	b.eq	0x8940 <smcinvoke_ioctl+0xf04>
    8798:      	sub	x9, x29, #0x50
    879c:      	add	x26, x22, #0x10
    87a0:      	mov	w28, w8
    87a4:      	add	x27, x9, #0x8
    87a8:      	mov	w9, #0x9802             // =38914
    87ac:      	movk	w9, #0xc030, lsl #16
    87b0:      	cmp	w19, w9
    87b4:      	mov	w9, #-0x1               // =-1
    87b8:      	str	w9, [sp, #0xc0]
    87bc:      	b.ne	0x87c8 <smcinvoke_ioctl+0xd8c>
    87c0:      	sub	w8, w28, w8
    87c4:      	str	w8, [sp, #0x1dc]
    87c8:      	add	x21, x26, x28, lsl #3
    87cc:      	ldr	w1, [sp, #0x54]
    87d0:      	ldr	x5, [sp, #0x48]
    87d4:      	add	x2, sp, #0xc0
    87d8:      	mov	w3, #0x1                // =1
    87dc:      	mov	w4, wzr
    87e0:      	ldr	w0, [x21]
    87e4:      	bl	0xb55c <smci_get_uhandle_pending>
    87e8:      	ldrsw	x8, [sp, #0xc0]
    87ec:      	stp	xzr, xzr, [x27]
    87f0:      	stur	x8, [x29, #-0x50]
    87f4:      	cbnz	w0, 0x89f8 <smcinvoke_ioctl+0xfbc>
    87f8:      	ldr	w9, [sp, #0x74]
    87fc:      	ldr	x11, [sp, #0x88]
    8800:      	mov	w25, #-0xe              // =-14
    8804:      	mul	x10, x28, x9
    8808:      	subs	x11, x11, x10
    880c:      	b.lo	0x9078 <smcinvoke_ioctl+0x163c>
    8810:      	cmp	x11, x9
    8814:      	b.lo	0x9078 <smcinvoke_ioctl+0x163c>
    8818:      	ldr	x11, [sp, #0x90]
    881c:      	cmn	x10, x11
    8820:      	b.hs	0x9074 <smcinvoke_ioctl+0x1638>
    8824:      	cmp	w9, #0x10
    8828:      	add	x0, x11, x10
    882c:      	str	xzr, [sp, #0xa0]
    8830:      	b.eq	0x8848 <smcinvoke_ioctl+0xe0c>
    8834:      	cmp	w9, #0x18
    8838:      	b.ne	0x9074 <smcinvoke_ioctl+0x1638>
    883c:      	sub	x1, x29, #0x50
    8840:      	mov	w2, #0x18               // =24
    8844:      	b	0x8858 <smcinvoke_ioctl+0xe1c>
    8848:      	add	x1, sp, #0x98
    884c:      	mov	w2, #0x10               // =16
    8850:      	str	x8, [sp, #0x98]
    8854:      	str	wzr, [sp, #0xa0]
    8858:      	bl	0xb734 <_copy_to_user>
    885c:      	cbnz	x0, 0x9074 <smcinvoke_ioctl+0x1638>
    8860:      	ldr	w21, [x21]
    8864:      	ldr	w23, [sp, #0xc0]
    8868:      	nop
    886c:      	ldr	w8, [x22, #0xc]
    8870:      	add	x28, x28, #0x1
    8874:      	ubfx	x9, x8, #4, #4
    8878:      	and	x10, x8, #0xf
    887c:      	ubfx	x11, x8, #8, #4
    8880:      	add	x8, x9, x10
    8884:      	add	x9, x8, x11
    8888:      	cmp	x28, x9
    888c:      	b.lo	0x87a8 <smcinvoke_ioctl+0xd6c>
    8890:      	b	0x8940 <smcinvoke_ioctl+0xf04>
    8894:      	mrs	x8, TPIDR_EL1
    8898:      	adrp	x9, 0x8000 <smcinvoke_ioctl+0x5c4>
    889c:      	add	x9, x9, #0x0
    88a0:      	ldr	w8, [x8, x9]
    88a4:      	adrp	x10, 0x8000 <smcinvoke_ioctl+0x5c4>
    88a8:      	add	x10, x10, #0x0
    88ac:      	lsr	x9, x8, #3
    88b0:      	and	x9, x9, #0x1ffffff8
    88b4:      	ldr	x9, [x10, x9]
    88b8:      	lsr	x8, x9, x8
    88bc:      	tbz	w8, #0x0, 0x886c <smcinvoke_ioctl+0xe30>
    88c0:      	ldr	x9, [sp, #0x38]
    88c4:      	ldr	w8, [x9, #0x10]
    88c8:      	add	w8, w8, #0x1
    88cc:      	str	w8, [x9, #0x10]
    88d0:      	adrp	x8, 0x8000 <smcinvoke_ioctl+0x5c4>
    88d4:      	ldr	x25, [x8]
    88d8:      	cbz	x25, 0x8918 <smcinvoke_ioctl+0xedc>
    88dc:      	ldr	x8, [x25]
    88e0:      	ldr	x0, [x25, #0x8]
    88e4:      	mov	w1, w28
    88e8:      	ldr	w3, [sp, #0x54]
    88ec:      	mov	w2, w21
    88f0:      	mov	w4, w23
    88f4:      	ldur	w16, [x8, #-0x4]
    88f8:      	movk	w17, #0x72ed
    88fc:      	movk	w17, #0xe1c6, lsl #16
    8900:      	cmp	w16, w17
    8904:      	b.eq	0x890c <smcinvoke_ioctl+0xed0>
    8908:      	brk	#0x8228
    890c:      	blr	x8
    8910:      	ldr	x8, [x25, #0x18]!
    8914:      	cbnz	x8, 0x88dc <smcinvoke_ioctl+0xea0>
    8918:      	ldr	x9, [sp, #0x38]
    891c:      	ldr	x8, [x9, #0x10]
    8920:      	subs	x8, x8, #0x1
    8924:      	str	w8, [x9, #0x10]
    8928:      	b.eq	0x8938 <smcinvoke_ioctl+0xefc>
    892c:      	ldr	x8, [sp, #0x38]
    8930:      	ldr	x8, [x8, #0x10]
    8934:      	cbnz	x8, 0x886c <smcinvoke_ioctl+0xe30>
    8938:      	bl	0x8938 <smcinvoke_ioctl+0xefc>
    893c:      	b	0x886c <smcinvoke_ioctl+0xe30>
    8940:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8944:      	add	x0, x0, #0x0
    8948:      	bl	0x8948 <smcinvoke_ioctl+0xf0c>
    894c:      	mov	w8, #0x9802             // =38914
    8950:      	movk	w8, #0xc030, lsl #16
    8954:      	cmp	w19, w8
    8958:      	b.eq	0x8a00 <smcinvoke_ioctl+0xfc4>
    895c:      	ldr	w8, [x24]
    8960:      	mov	w9, #0x8647             // =34375
    8964:      	mov	x21, x24
    8968:      	movk	w9, #0x61c8, lsl #16
    896c:      	mul	w8, w8, w9
    8970:      	lsr	w8, w8, #28
    8974:      	add	x8, x20, w8, uxtw #3
    8978:      	ldr	x9, [x8, #0xc8]!
    897c:      	str	x9, [x21, #0x20]!
    8980:      	ldp	x26, x28, [sp, #0x38]
    8984:      	cbz	x9, 0x898c <smcinvoke_ioctl+0xf50>
    8988:      	str	x21, [x9, #0x8]
    898c:      	add	x0, x24, #0x30
    8990:      	str	x21, [x8]
    8994:      	str	x8, [x24, #0x28]
    8998:      	b	0x9788 <smcinvoke_ioctl+0x1d4c>
    899c:      	mov	w8, #-0x1               // =-1
    89a0:      	ldaddl	w8, w8, [x0]
    89a4:      	cmp	w8, #0x1
    89a8:      	b.ne	0x97a8 <smcinvoke_ioctl+0x1d6c>
    89ac:      	dmb	ishld
    89b0:      	ldr	x0, [x24, #0x8]
    89b4:      	ldrh	w8, [x0, #0x8]
    89b8:      	eor	w8, w8, #0xffff
    89bc:      	cbnz	w8, 0x89cc <smcinvoke_ioctl+0xf90>
    89c0:      	ldr	w0, [x0, #0x4]
    89c4:      	bl	0xa75c <release_tzhandle_locked>
    89c8:      	ldr	x0, [x24, #0x8]
    89cc:      	bl	0x89cc <smcinvoke_ioctl+0xf90>
    89d0:      	ldr	x8, [x24, #0x28]
    89d4:      	cbz	x8, 0x89ec <smcinvoke_ioctl+0xfb0>
    89d8:      	ldr	x9, [x21]
    89dc:      	str	x9, [x8]
    89e0:      	cbz	x9, 0x89e8 <smcinvoke_ioctl+0xfac>
    89e4:      	str	x8, [x9, #0x8]
    89e8:      	stp	xzr, xzr, [x21]
    89ec:      	mov	x0, x24
    89f0:      	bl	0x89f0 <smcinvoke_ioctl+0xfb4>
    89f4:      	b	0x97b0 <smcinvoke_ioctl+0x1d74>
    89f8:      	mov	w25, #-0x16             // =-22
    89fc:      	b	0x9078 <smcinvoke_ioctl+0x163c>
    8a00:      	ldr	w8, [x24]
    8a04:      	mov	w9, #0x8647             // =34375
    8a08:      	mov	x21, x24
    8a0c:      	movk	w9, #0x61c8, lsl #16
    8a10:      	mul	w8, w8, w9
    8a14:      	lsr	w8, w8, #28
    8a18:      	add	x8, x20, w8, uxtw #3
    8a1c:      	ldr	x9, [x8, #0xc8]!
    8a20:      	str	x9, [x21, #0x20]!
    8a24:      	ldp	x26, x28, [sp, #0x38]
    8a28:      	cbz	x9, 0x8a30 <smcinvoke_ioctl+0xff4>
    8a2c:      	str	x21, [x9, #0x8]
    8a30:      	str	x21, [x8]
    8a34:      	str	x8, [x24, #0x28]
    8a38:      	ldr	x9, [sp, #0x78]
    8a3c:      	lsr	x10, x9, #32
    8a40:      	cbnz	x10, 0x8b68 <smcinvoke_ioctl+0x112c>
    8a44:      	ldr	x10, [sp, #0x80]
    8a48:      	cmp	x10, w10, sxtw
    8a4c:      	b.ne	0x8b68 <smcinvoke_ioctl+0x112c>
    8a50:      	ldp	w8, w11, [sp, #0x60]
    8a54:      	ldr	x0, [sp, #0x30]
    8a58:      	sub	x1, x29, #0x50
    8a5c:      	mov	w2, #0x30               // =48
    8a60:      	stp	w8, w9, [x29, #-0x50]
    8a64:      	ldr	x8, [sp, #0x68]
    8a68:      	stp	w11, w10, [x29, #-0x48]
    8a6c:      	ldp	w9, w10, [sp, #0x70]
    8a70:      	stur	x8, [x29, #-0x40]
    8a74:      	stp	w9, w10, [x29, #-0x38]
    8a78:      	ldp	x8, x9, [sp, #0x88]
    8a7c:      	stp	x8, x9, [x29, #-0x30]
    8a80:      	bl	0xb734 <_copy_to_user>
    8a84:      	cbz	x0, 0x8fc0 <smcinvoke_ioctl+0x1584>
    8a88:      	ldr	x8, [x24, #0x28]
    8a8c:      	mov	w25, #-0xe              // =-14
    8a90:      	b	0x8b6c <smcinvoke_ioctl+0x1130>
    8a94:      	add	x11, x24, #0x30
    8a98:      	b	0x9914 <smcinvoke_ioctl+0x1ed8>
    8a9c:      	mov	w8, #0x1                // =1
    8aa0:      	ldadd	w8, w8, [x11]
    8aa4:      	str	x11, [sp, #0x48]
    8aa8:      	cbz	w8, 0x9930 <smcinvoke_ioctl+0x1ef4>
    8aac:      	add	w9, w8, #0x1
    8ab0:      	orr	w8, w9, w8
    8ab4:      	tbnz	w8, #0x1f, 0x94b8 <smcinvoke_ioctl+0x1a7c>
    8ab8:      	ldr	x8, [x24, #0x28]
    8abc:      	add	x10, x24, #0x20
    8ac0:      	cbz	x8, 0x8ad8 <smcinvoke_ioctl+0x109c>
    8ac4:      	ldr	x9, [x10]
    8ac8:      	str	x9, [x8]
    8acc:      	cbz	x9, 0x8ad4 <smcinvoke_ioctl+0x1098>
    8ad0:      	str	x8, [x9, #0x8]
    8ad4:      	stp	xzr, xzr, [x10]
    8ad8:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8adc:      	add	x0, x0, #0x0
    8ae0:      	str	x10, [sp, #0x20]
    8ae4:      	bl	0x8ae4 <smcinvoke_ioctl+0x10a8>
    8ae8:      	ldr	x23, [x24, #0x18]
    8aec:      	stur	wzr, [x29, #-0x18]
    8af0:      	add	x8, sp, #0xb0
    8af4:      	stp	xzr, xzr, [x29, #-0x28]
    8af8:      	stp	xzr, xzr, [x29, #-0x38]
    8afc:      	stp	xzr, xzr, [x29, #-0x48]
    8b00:      	stur	xzr, [x29, #-0x50]
    8b04:      	ldr	x22, [x24, #0x8]
    8b08:      	ldr	w9, [x22, #0xc]
    8b0c:      	stp	x8, x8, [sp, #0xb0]
    8b10:      	ldr	w8, [x22, #0x4]
    8b14:      	str	w9, [sp, #0x2c]
    8b18:      	mov	w9, #0x7fffffff         // =2147483647
    8b1c:      	and	w8, w8, #0x8000ffff
    8b20:      	add	w8, w8, w9
    8b24:      	cmp	w8, #0x2
    8b28:      	b.lo	0x8b4c <smcinvoke_ioctl+0x1110>
    8b2c:      	adrp	x21, 0x8000 <smcinvoke_ioctl+0x5c4>
    8b30:      	add	x21, x21, #0x0
    8b34:      	mov	x0, x21
    8b38:      	bl	0x8b38 <smcinvoke_ioctl+0x10fc>
    8b3c:      	ldr	w0, [x22, #0x4]
    8b40:      	bl	0xa75c <release_tzhandle_locked>
    8b44:      	mov	x0, x21
    8b48:      	bl	0x8b48 <smcinvoke_ioctl+0x110c>
    8b4c:      	ldr	w8, [sp, #0x64]
    8b50:      	str	w8, [x22]
    8b54:      	cbz	w8, 0x8c58 <smcinvoke_ioctl+0x121c>
    8b58:      	mov	w26, wzr
    8b5c:      	str	wzr, [sp, #0x54]
    8b60:      	mov	w25, wzr
    8b64:      	b	0x9180 <smcinvoke_ioctl+0x1744>
    8b68:      	mov	w25, #-0x4b             // =-75
    8b6c:      	cbz	x8, 0x8b84 <smcinvoke_ioctl+0x1148>
    8b70:      	ldr	x9, [x21]
    8b74:      	str	x9, [x8]
    8b78:      	cbz	x9, 0x8b80 <smcinvoke_ioctl+0x1144>
    8b7c:      	str	x8, [x9, #0x8]
    8b80:      	stp	xzr, xzr, [x21]
    8b84:      	ldr	x8, [x24, #0x8]
    8b88:      	mov	w9, #-0x60              // =-96
    8b8c:      	mov	w10, #0x3               // =3
    8b90:      	mov	w22, wzr
    8b94:      	str	w9, [x8]
    8b98:      	str	w10, [x24, #0x4]
    8b9c:      	add	x0, x24, #0x30
    8ba0:      	b	0x97cc <smcinvoke_ioctl+0x1d90>
    8ba4:      	mov	w8, #-0x1               // =-1
    8ba8:      	ldaddl	w8, w8, [x0]
    8bac:      	cmp	w8, #0x1
    8bb0:      	b.ne	0x97ec <smcinvoke_ioctl+0x1db0>
    8bb4:      	dmb	ishld
    8bb8:      	ldr	x0, [x24, #0x8]
    8bbc:      	ldrh	w8, [x0, #0x8]
    8bc0:      	eor	w8, w8, #0xffff
    8bc4:      	cbnz	w8, 0x8bd4 <smcinvoke_ioctl+0x1198>
    8bc8:      	ldr	w0, [x0, #0x4]
    8bcc:      	bl	0xa75c <release_tzhandle_locked>
    8bd0:      	ldr	x0, [x24, #0x8]
    8bd4:      	bl	0x8bd4 <smcinvoke_ioctl+0x1198>
    8bd8:      	ldr	x8, [x24, #0x28]
    8bdc:      	cbz	x8, 0x8bf4 <smcinvoke_ioctl+0x11b8>
    8be0:      	ldr	x9, [x21]
    8be4:      	str	x9, [x8]
    8be8:      	cbz	x9, 0x8bf0 <smcinvoke_ioctl+0x11b4>
    8bec:      	str	x8, [x9, #0x8]
    8bf0:      	stp	xzr, xzr, [x21]
    8bf4:      	mov	x0, x24
    8bf8:      	bl	0x8bf8 <smcinvoke_ioctl+0x11bc>
    8bfc:      	b	0x97f4 <smcinvoke_ioctl+0x1db8>
    8c00:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c04:      	add	x0, x0, #0x0
    8c08:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c0c:      	add	x1, x1, #0x0
    8c10:      	bl	0x8c10 <smcinvoke_ioctl+0x11d4>
    8c14:      	mov	x20, #-0xe              // =-14
    8c18:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    8c1c:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c20:      	add	x1, x1, #0x0
    8c24:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c28:      	add	x0, x0, #0x0
    8c2c:      	mov	x2, x1
    8c30:      	bl	0x8c30 <smcinvoke_ioctl+0x11f4>
    8c34:      	mov	w25, #-0x16             // =-22
    8c38:      	b	0x9078 <smcinvoke_ioctl+0x163c>
    8c3c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c40:      	add	x0, x0, #0x0
    8c44:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c48:      	add	x1, x1, #0x0
    8c4c:      	bl	0x8c4c <smcinvoke_ioctl+0x1210>
    8c50:      	mov	x20, #-0x1              // =-1
    8c54:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    8c58:      	ldr	w8, [x22, #0xc]
    8c5c:      	str	x23, [sp, #0x18]
    8c60:      	and	x9, x8, #0xf
    8c64:      	cbz	w9, 0x8cc4 <smcinvoke_ioctl+0x1288>
    8c68:      	mov	w13, wzr
    8c6c:      	mov	w26, wzr
    8c70:      	add	x10, x22, #0x14
    8c74:      	mov	x11, x9
    8c78:      	b	0x8c88 <smcinvoke_ioctl+0x124c>
    8c7c:      	subs	x11, x11, #0x1
    8c80:      	add	x10, x10, #0x8
    8c84:      	b.eq	0x8ccc <smcinvoke_ioctl+0x1290>
    8c88:      	ldur	w12, [x10, #-0x4]
    8c8c:      	cmp	w12, w26
    8c90:      	b.ls	0x8c7c <smcinvoke_ioctl+0x1240>
    8c94:      	ldr	w13, [x10]
    8c98:      	mov	w26, w12
    8c9c:      	b	0x8c7c <smcinvoke_ioctl+0x1240>
    8ca0:      	mov	w25, w0
    8ca4:      	b	0x9994 <smcinvoke_ioctl+0x1f58>
    8ca8:      	ldr	x2, [sp, #0x78]
    8cac:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8cb0:      	add	x0, x0, #0x0
    8cb4:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8cb8:      	add	x1, x1, #0x0
    8cbc:      	bl	0x8cbc <smcinvoke_ioctl+0x1280>
    8cc0:      	b	0x8054 <smcinvoke_ioctl+0x618>
    8cc4:      	mov	w26, wzr
    8cc8:      	mov	w13, wzr
    8ccc:      	ubfx	w10, w8, #4, #4
    8cd0:      	str	w13, [sp, #0x54]
    8cd4:      	cbz	w10, 0x8de0 <smcinvoke_ioctl+0x13a4>
    8cd8:      	add	x8, x22, w9, uxtw #3
    8cdc:      	mov	w27, w9
    8ce0:      	add	x28, x8, #0x14
    8ce4:      	b	0x8d08 <smcinvoke_ioctl+0x12cc>
    8ce8:      	ldr	w8, [x22, #0xc]
    8cec:      	add	x27, x27, #0x1
    8cf0:      	add	x28, x28, #0x8
    8cf4:      	ubfx	x9, x8, #4, #4
    8cf8:      	and	x10, x8, #0xf
    8cfc:      	add	x9, x9, x10
    8d00:      	cmp	x27, x9
    8d04:      	b.hs	0x905c <smcinvoke_ioctl+0x1620>
    8d08:      	ldr	w8, [sp, #0x74]
    8d0c:      	ldr	x10, [sp, #0x88]
    8d10:      	stp	xzr, xzr, [sp, #0xa0]
    8d14:      	str	xzr, [sp, #0x98]
    8d18:      	mul	x9, x27, x8
    8d1c:      	subs	x10, x10, x9
    8d20:      	ccmp	x10, x8, #0x0, hs
    8d24:      	b.lo	0x9178 <smcinvoke_ioctl+0x173c>
    8d28:      	ldr	x10, [sp, #0x90]
    8d2c:      	cmn	x9, x10
    8d30:      	b.hs	0x9178 <smcinvoke_ioctl+0x173c>
    8d34:      	cmp	w8, #0x10
    8d38:      	add	x1, x10, x9
    8d3c:      	stp	xzr, xzr, [sp, #0xc0]
    8d40:      	b.eq	0x8d60 <smcinvoke_ioctl+0x1324>
    8d44:      	cmp	w8, #0x18
    8d48:      	b.ne	0x9178 <smcinvoke_ioctl+0x173c>
    8d4c:      	add	x0, sp, #0x98
    8d50:      	mov	w2, #0x18               // =24
    8d54:      	bl	0xa12c <_copy_from_user>
    8d58:      	cbz	x0, 0x8d7c <smcinvoke_ioctl+0x1340>
    8d5c:      	b	0x9178 <smcinvoke_ioctl+0x173c>
    8d60:      	add	x0, sp, #0xc0
    8d64:      	mov	w2, #0x10               // =16
    8d68:      	bl	0xa12c <_copy_from_user>
    8d6c:      	cbnz	x0, 0x9178 <smcinvoke_ioctl+0x173c>
    8d70:      	ldp	x8, x9, [sp, #0xc0]
    8d74:      	stp	x9, xzr, [sp, #0xa0]
    8d78:      	str	x8, [sp, #0x98]
    8d7c:      	ldr	x21, [sp, #0xa0]
    8d80:      	ldr	w8, [x28]
    8d84:      	cmp	x21, x8
    8d88:      	b.hi	0x9050 <smcinvoke_ioctl+0x1614>
    8d8c:      	lsr	x8, x21, #31
    8d90:      	cbnz	x8, 0x9174 <smcinvoke_ioctl+0x1738>
    8d94:      	ldur	w8, [x28, #-0x4]
    8d98:      	ldr	x23, [sp, #0x98]
    8d9c:      	mov	x1, x21
    8da0:      	mov	w2, wzr
    8da4:      	add	x25, x22, x8
    8da8:      	mov	x0, x25
    8dac:      	bl	0x8dac <smcinvoke_ioctl+0x1370>
    8db0:      	mov	x0, x25
    8db4:      	mov	x1, x23
    8db8:      	mov	x2, x21
    8dbc:      	bl	0xa12c <_copy_from_user>
    8dc0:      	cbnz	x0, 0x9178 <smcinvoke_ioctl+0x173c>
    8dc4:      	ldur	w8, [x28, #-0x4]
    8dc8:      	cmp	w8, w26
    8dcc:      	b.ls	0x8ce8 <smcinvoke_ioctl+0x12ac>
    8dd0:      	ldr	w9, [x28]
    8dd4:      	mov	w26, w8
    8dd8:      	str	w9, [sp, #0x54]
    8ddc:      	b	0x8ce8 <smcinvoke_ioctl+0x12ac>
    8de0:      	add	w9, w10, w9
    8de4:      	tst	w8, #0xf000
    8de8:      	b.eq	0x9068 <smcinvoke_ioctl+0x162c>
    8dec:      	ubfx	w8, w8, #8, #4
    8df0:      	add	x10, x22, #0x10
    8df4:      	str	x10, [sp, #0x10]
    8df8:      	mov	w10, #0xf               // =15
    8dfc:      	add	w11, w8, w9
    8e00:      	add	x27, x8, w9, uxtw
    8e04:      	cmp	w11, #0xf
    8e08:      	csel	w8, w11, w10, hi
    8e0c:      	str	x8, [sp, #0x8]
    8e10:      	ldr	w8, [sp, #0x74]
    8e14:      	ldr	x10, [sp, #0x88]
    8e18:      	stp	xzr, xzr, [sp, #0xa0]
    8e1c:      	str	xzr, [sp, #0x98]
    8e20:      	mul	x9, x27, x8
    8e24:      	subs	x10, x10, x9
    8e28:      	ccmp	x10, x8, #0x0, hs
    8e2c:      	b.lo	0x917c <smcinvoke_ioctl+0x1740>
    8e30:      	ldr	x10, [sp, #0x90]
    8e34:      	cmn	x9, x10
    8e38:      	b.hs	0x917c <smcinvoke_ioctl+0x1740>
    8e3c:      	cmp	w8, #0x10
    8e40:      	add	x1, x10, x9
    8e44:      	stp	xzr, xzr, [sp, #0xc0]
    8e48:      	b.eq	0x8e6c <smcinvoke_ioctl+0x1430>
    8e4c:      	cmp	w8, #0x18
    8e50:      	b.ne	0x917c <smcinvoke_ioctl+0x1740>
    8e54:      	add	x0, sp, #0x98
    8e58:      	mov	w2, #0x18               // =24
    8e5c:      	bl	0xa12c <_copy_from_user>
    8e60:      	cbnz	x0, 0x917c <smcinvoke_ioctl+0x1740>
    8e64:      	ldp	x0, x1, [sp, #0x98]
    8e68:      	b	0x8e8c <smcinvoke_ioctl+0x1450>
    8e6c:      	add	x0, sp, #0xc0
    8e70:      	mov	w2, #0x10               // =16
    8e74:      	bl	0xa12c <_copy_from_user>
    8e78:      	cbnz	x0, 0x917c <smcinvoke_ioctl+0x1740>
    8e7c:      	ldr	x0, [sp, #0xc0]
    8e80:      	ldrsw	x1, [sp, #0xc8]
    8e84:      	str	x0, [sp, #0x98]
    8e88:      	stp	x1, xzr, [sp, #0xa0]
    8e8c:      	lsl	x8, x27, #3
    8e90:      	ldr	x9, [sp, #0x18]
    8e94:      	add	x4, sp, #0xb0
    8e98:      	add	x2, x9, x8
    8e9c:      	ldr	x9, [sp, #0x10]
    8ea0:      	add	x21, x9, x8
    8ea4:      	mov	x3, x21
    8ea8:      	bl	0xa24c <get_tzhandle_from_uhandle>
    8eac:      	cbnz	w0, 0x9150 <smcinvoke_ioctl+0x1714>
    8eb0:      	ldr	x8, [sp, #0x8]
    8eb4:      	cmp	x27, x8
    8eb8:      	b.eq	0x94c0 <smcinvoke_ioctl+0x1a84>
    8ebc:      	lsl	x8, x27, #2
    8ec0:      	cmp	x8, #0x3b
    8ec4:      	b.hi	0x8454 <smcinvoke_ioctl+0xa18>
    8ec8:      	b.hi	0x8454 <smcinvoke_ioctl+0xa18>
    8ecc:      	ldr	w21, [x21]
    8ed0:      	ldr	w23, [sp, #0x98]
    8ed4:      	sub	x8, x29, #0x50
    8ed8:      	ldr	w25, [sp, #0xa0]
    8edc:      	str	w21, [x8, x27, lsl #2]
    8ee0:      	nop
    8ee4:      	ldr	w8, [x22, #0xc]
    8ee8:      	add	x27, x27, #0x1
    8eec:      	ubfx	x9, x8, #4, #4
    8ef0:      	ubfx	x10, x8, #8, #4
    8ef4:      	ubfx	x11, x8, #12, #4
    8ef8:      	and	x8, x8, #0xf
    8efc:      	add	x8, x9, x8
    8f00:      	add	x9, x10, x11
    8f04:      	add	x8, x8, x9
    8f08:      	cmp	x27, x8
    8f0c:      	b.lo	0x8e10 <smcinvoke_ioctl+0x13d4>
    8f10:      	b	0x9068 <smcinvoke_ioctl+0x162c>
    8f14:      	mrs	x8, TPIDR_EL1
    8f18:      	adrp	x9, 0x8000 <smcinvoke_ioctl+0x5c4>
    8f1c:      	add	x9, x9, #0x0
    8f20:      	ldr	w8, [x8, x9]
    8f24:      	adrp	x10, 0x8000 <smcinvoke_ioctl+0x5c4>
    8f28:      	add	x10, x10, #0x0
    8f2c:      	lsr	x9, x8, #3
    8f30:      	and	x9, x9, #0x1ffffff8
    8f34:      	ldr	x9, [x10, x9]
    8f38:      	lsr	x8, x9, x8
    8f3c:      	tbz	w8, #0x0, 0x8ee4 <smcinvoke_ioctl+0x14a8>
    8f40:      	ldr	x9, [sp, #0x38]
    8f44:      	ldr	w8, [x9, #0x10]
    8f48:      	add	w8, w8, #0x1
    8f4c:      	str	w8, [x9, #0x10]
    8f50:      	adrp	x8, 0x8000 <smcinvoke_ioctl+0x5c4>
    8f54:      	ldr	x28, [x8]
    8f58:      	cbz	x28, 0x8f98 <smcinvoke_ioctl+0x155c>
    8f5c:      	ldr	x8, [x28]
    8f60:      	ldr	x0, [x28, #0x8]
    8f64:      	mov	w1, w27
    8f68:      	mov	w2, w23
    8f6c:      	mov	w3, w25
    8f70:      	mov	w4, w21
    8f74:      	ldur	w16, [x8, #-0x4]
    8f78:      	movk	w17, #0x3c23
    8f7c:      	movk	w17, #0x6343, lsl #16
    8f80:      	cmp	w16, w17
    8f84:      	b.eq	0x8f8c <smcinvoke_ioctl+0x1550>
    8f88:      	brk	#0x8228
    8f8c:      	blr	x8
    8f90:      	ldr	x8, [x28, #0x18]!
    8f94:      	cbnz	x8, 0x8f5c <smcinvoke_ioctl+0x1520>
    8f98:      	ldp	x9, x28, [sp, #0x38]
    8f9c:      	ldr	x8, [x9, #0x10]
    8fa0:      	subs	x8, x8, #0x1
    8fa4:      	str	w8, [x9, #0x10]
    8fa8:      	b.eq	0x8fb8 <smcinvoke_ioctl+0x157c>
    8fac:      	ldr	x8, [sp, #0x38]
    8fb0:      	ldr	x8, [x8, #0x10]
    8fb4:      	cbnz	x8, 0x8ee4 <smcinvoke_ioctl+0x14a8>
    8fb8:      	bl	0x8fb8 <smcinvoke_ioctl+0x157c>
    8fbc:      	b	0x8ee4 <smcinvoke_ioctl+0x14a8>
    8fc0:      	ldr	w8, [sp, #0xd0]
    8fc4:      	cbz	w8, 0x8ffc <smcinvoke_ioctl+0x15c0>
    8fc8:      	mov	x22, xzr
    8fcc:      	add	x23, sp, #0xd0
    8fd0:      	cmp	x22, #0x10
    8fd4:      	b.eq	0x94c0 <smcinvoke_ioctl+0x1a84>
    8fd8:      	add	x8, x23, x22, lsl #2
    8fdc:      	add	x9, x23, x22, lsl #3
    8fe0:      	ldr	w0, [x8, #0x8]
    8fe4:      	ldr	x1, [x9, #0x48]
    8fe8:      	bl	0x8fe8 <smcinvoke_ioctl+0x15ac>
    8fec:      	ldr	w8, [sp, #0xd0]
    8ff0:      	add	x22, x22, #0x1
    8ff4:      	cmp	x22, x8
    8ff8:      	b.lo	0x8fd0 <smcinvoke_ioctl+0x1594>
    8ffc:      	ldr	w8, [sp, #0x1d8]
    9000:      	str	xzr, [sp, #0xd0]
    9004:      	cbz	w8, 0x9040 <smcinvoke_ioctl+0x1604>
    9008:      	add	x8, sp, #0xd0
    900c:      	mov	x22, xzr
    9010:      	add	x23, x8, #0x110
    9014:      	cmp	x22, #0x10
    9018:      	b.eq	0x94c0 <smcinvoke_ioctl+0x1a84>
    901c:      	b.eq	0x8454 <smcinvoke_ioctl+0xa18>
    9020:      	lsl	x25, x22, #3
    9024:      	ldr	x0, [x23, x25]
    9028:      	bl	0x69d8 <smci_owner_queue>
    902c:      	ldr	w8, [sp, #0x1d8]
    9030:      	add	x22, x22, #0x1
    9034:      	str	xzr, [x23, x25]
    9038:      	cmp	x22, x8
    903c:      	b.lo	0x9014 <smcinvoke_ioctl+0x15d8>
    9040:      	mov	w25, wzr
    9044:      	mov	w22, #0x1               // =1
    9048:      	str	wzr, [sp, #0x1d8]
    904c:      	b	0x8b9c <smcinvoke_ioctl+0x1160>
    9050:      	ldr	x28, [sp, #0x40]
    9054:      	mov	w25, #-0x16             // =-22
    9058:      	b	0x9180 <smcinvoke_ioctl+0x1744>
    905c:      	ldr	x28, [sp, #0x40]
    9060:      	tst	w8, #0xf000
    9064:      	b.ne	0x8dec <smcinvoke_ioctl+0x13b0>
    9068:      	mov	w25, wzr
    906c:      	b	0x9180 <smcinvoke_ioctl+0x1744>
    9070:      	brk	#0x800
    9074:      	mov	w25, #-0xe              // =-14
    9078:      	add	x0, sp, #0xd0
    907c:      	mov	w1, wzr
    9080:      	bl	0xa018 <smci_pending_finish>
    9084:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9088:      	add	x0, x0, #0x0
    908c:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9090:      	add	x1, x1, #0x0
    9094:      	bl	0x9094 <smcinvoke_ioctl+0x1658>
    9098:      	ldr	x8, [x24, #0x8]
    909c:      	mov	w9, #-0x60              // =-96
    90a0:      	mov	w10, #0x3               // =3
    90a4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    90a8:      	add	x0, x0, #0x0
    90ac:      	str	w9, [x8]
    90b0:      	str	w10, [x24, #0x4]
    90b4:      	bl	0x90b4 <smcinvoke_ioctl+0x1678>
    90b8:      	add	x0, x24, #0x30
    90bc:      	b	0x976c <smcinvoke_ioctl+0x1d30>
    90c0:      	mov	w8, #-0x1               // =-1
    90c4:      	ldaddl	w8, w8, [x0]
    90c8:      	ldr	x28, [sp, #0x40]
    90cc:      	cmp	w8, #0x1
    90d0:      	b.ne	0x9124 <smcinvoke_ioctl+0x16e8>
    90d4:      	dmb	ishld
    90d8:      	ldr	x0, [x24, #0x8]
    90dc:      	ldrh	w8, [x0, #0x8]
    90e0:      	eor	w8, w8, #0xffff
    90e4:      	cbnz	w8, 0x90f4 <smcinvoke_ioctl+0x16b8>
    90e8:      	ldr	w0, [x0, #0x4]
    90ec:      	bl	0xa75c <release_tzhandle_locked>
    90f0:      	ldr	x0, [x24, #0x8]
    90f4:      	bl	0x90f4 <smcinvoke_ioctl+0x16b8>
    90f8:      	ldr	x8, [x24, #0x28]
    90fc:      	cbz	x8, 0x9118 <smcinvoke_ioctl+0x16dc>
    9100:      	add	x9, x24, #0x20
    9104:      	ldr	x10, [x9]
    9108:      	str	x10, [x8]
    910c:      	cbz	x10, 0x9114 <smcinvoke_ioctl+0x16d8>
    9110:      	str	x8, [x10, #0x8]
    9114:      	stp	xzr, xzr, [x9]
    9118:      	mov	x0, x24
    911c:      	bl	0x911c <smcinvoke_ioctl+0x16e0>
    9120:      	b	0x912c <smcinvoke_ioctl+0x16f0>
    9124:      	cmp	w8, #0x0
    9128:      	b.le	0x9168 <smcinvoke_ioctl+0x172c>
    912c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9130:      	add	x0, x0, #0x0
    9134:      	bl	0x9134 <smcinvoke_ioctl+0x16f8>
    9138:      	add	x0, x20, #0x28
    913c:      	mov	w1, #0x1                // =1
    9140:      	mov	w2, #0x1                // =1
    9144:      	mov	x3, xzr
    9148:      	bl	0x9148 <smcinvoke_ioctl+0x170c>
    914c:      	b	0x9994 <smcinvoke_ioctl+0x1f58>
    9150:      	mov	w25, w0
    9154:      	b	0x9180 <smcinvoke_ioctl+0x1744>
    9158:      	mov	w1, #0x1                // =1
    915c:      	b	0x9580 <smcinvoke_ioctl+0x1b44>
    9160:      	mov	w1, #0x1                // =1
    9164:      	b	0x9610 <smcinvoke_ioctl+0x1bd4>
    9168:      	mov	w1, #0x3                // =3
    916c:      	bl	0x916c <smcinvoke_ioctl+0x1730>
    9170:      	b	0x912c <smcinvoke_ioctl+0x16f0>
    9174:      	brk	#0x800
    9178:      	ldr	x28, [sp, #0x40]
    917c:      	mov	w25, #-0xe              // =-14
    9180:      	ldr	w8, [x22, #0xc]
    9184:      	tst	w8, #0xf00
    9188:      	b.eq	0x9200 <smcinvoke_ioctl+0x17c4>
    918c:      	ubfx	w9, w8, #4, #4
    9190:      	and	w10, w8, #0xf
    9194:      	adrp	x21, 0x9000 <smcinvoke_ioctl+0x15c4>
    9198:      	add	x21, x21, #0x0
    919c:      	add	w23, w9, w10
    91a0:      	add	x9, x22, w23, uxtw #3
    91a4:      	add	x27, x9, #0x10
    91a8:      	b	0x91d0 <smcinvoke_ioctl+0x1794>
    91ac:      	ubfx	w9, w8, #4, #4
    91b0:      	and	w10, w8, #0xf
    91b4:      	ubfx	w11, w8, #8, #4
    91b8:      	add	x23, x23, #0x1
    91bc:      	add	x27, x27, #0x8
    91c0:      	add	w9, w9, w10
    91c4:      	add	w9, w9, w11
    91c8:      	cmp	x23, x9
    91cc:      	b.hs	0x9200 <smcinvoke_ioctl+0x17c4>
    91d0:      	ldr	w9, [x27]
    91d4:      	tbz	w9, #0x1f, 0x91ac <smcinvoke_ioctl+0x1770>
    91d8:      	and	w9, w9, #0xfff0
    91dc:      	cbz	w9, 0x91ac <smcinvoke_ioctl+0x1770>
    91e0:      	mov	x0, x21
    91e4:      	bl	0x91e4 <smcinvoke_ioctl+0x17a8>
    91e8:      	ldr	w0, [x27]
    91ec:      	bl	0xa75c <release_tzhandle_locked>
    91f0:      	mov	x0, x21
    91f4:      	bl	0x91f4 <smcinvoke_ioctl+0x17b8>
    91f8:      	ldr	w8, [x22, #0xc]
    91fc:      	b	0x91ac <smcinvoke_ioctl+0x1770>
    9200:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9204:      	ldrb	w8, [x8]
    9208:      	cmp	w8, #0x1
    920c:      	b.ne	0x9300 <smcinvoke_ioctl+0x18c4>
    9210:      	ldr	w11, [sp, #0x2c]
    9214:      	cmp	w26, #0x0
    9218:      	ubfx	w8, w11, #4, #4
    921c:      	ubfx	w9, w11, #8, #4
    9220:      	ubfx	w10, w11, #12, #4
    9224:      	and	w11, w11, #0xf
    9228:      	add	w8, w8, w11
    922c:      	add	w9, w9, w10
    9230:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9234:      	add	w8, w8, w9
    9238:      	ldr	w9, [sp, #0x54]
    923c:      	ldr	x10, [x10]
    9240:      	lsl	w8, w8, #3
    9244:      	add	w9, w9, w26
    9248:      	add	w8, w8, #0x10
    924c:      	csel	w8, w8, w9, eq
    9250:      	neg	w9, w8
    9254:      	and	w9, w9, #0x7
    9258:      	add	w8, w9, w8
    925c:      	subs	x21, x10, x8
    9260:      	b.lo	0x9424 <smcinvoke_ioctl+0x19e8>
    9264:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9268:      	add	x0, x0, #0x0
    926c:      	add	x23, x22, x8
    9270:      	bl	0x9270 <smcinvoke_ioctl+0x1834>
    9274:      	add	x2, sp, #0xb0
    9278:      	mov	x0, x23
    927c:      	mov	x1, x21
    9280:      	add	x21, sp, #0xb0
    9284:      	bl	0xa5d4 <add_mem_obj_info_to_async_side_channel_locked>
    9288:      	ldr	x9, [sp, #0xb0]
    928c:      	cmp	x9, x21
    9290:      	b.eq	0x92f4 <smcinvoke_ioctl+0x18b8>
    9294:      	mov	x22, #0x100             // =256
    9298:      	movk	x22, #0xdead, lsl #48
    929c:      	ldp	x23, x8, [x9]
    92a0:      	mov	x10, x9
    92a4:      	str	xzr, [x10, #-0x8]!
    92a8:      	ldr	x11, [x8]
    92ac:      	cmp	x11, x9
    92b0:      	b.ne	0x92e8 <smcinvoke_ioctl+0x18ac>
    92b4:      	ldr	x11, [x23, #0x8]
    92b8:      	cmp	x11, x9
    92bc:      	b.ne	0x92e8 <smcinvoke_ioctl+0x18ac>
    92c0:      	str	x8, [x23, #0x8]
    92c4:      	str	x23, [x8]
    92c8:      	add	x8, x22, #0x22
    92cc:      	mov	x0, x10
    92d0:      	stp	x22, x8, [x9]
    92d4:      	bl	0x92d4 <smcinvoke_ioctl+0x1898>
    92d8:      	cmp	x23, x21
    92dc:      	mov	x9, x23
    92e0:      	b.ne	0x929c <smcinvoke_ioctl+0x1860>
    92e4:      	b	0x92f4 <smcinvoke_ioctl+0x18b8>
    92e8:      	mov	x0, x9
    92ec:      	bl	0x92ec <smcinvoke_ioctl+0x18b0>
    92f0:      	b	0x92c8 <smcinvoke_ioctl+0x188c>
    92f4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    92f8:      	add	x0, x0, #0x0
    92fc:      	bl	0x92fc <smcinvoke_ioctl+0x18c0>
    9300:      	cbz	w25, 0x943c <smcinvoke_ioctl+0x1a00>
    9304:      	adrp	x27, 0x9000 <smcinvoke_ioctl+0x15c4>
    9308:      	add	x27, x27, #0x0
    930c:      	mov	x0, x27
    9310:      	bl	0x9310 <smcinvoke_ioctl+0x18d4>
    9314:      	ldur	w0, [x29, #-0x50]
    9318:      	bl	0xa75c <release_tzhandle_locked>
    931c:      	ldur	w0, [x29, #-0x4c]
    9320:      	bl	0xa75c <release_tzhandle_locked>
    9324:      	ldur	w0, [x29, #-0x48]
    9328:      	bl	0xa75c <release_tzhandle_locked>
    932c:      	ldur	w0, [x29, #-0x44]
    9330:      	bl	0xa75c <release_tzhandle_locked>
    9334:      	ldur	w0, [x29, #-0x40]
    9338:      	bl	0xa75c <release_tzhandle_locked>
    933c:      	ldur	w0, [x29, #-0x3c]
    9340:      	bl	0xa75c <release_tzhandle_locked>
    9344:      	ldur	w0, [x29, #-0x38]
    9348:      	bl	0xa75c <release_tzhandle_locked>
    934c:      	ldur	w0, [x29, #-0x34]
    9350:      	bl	0xa75c <release_tzhandle_locked>
    9354:      	ldur	w0, [x29, #-0x30]
    9358:      	bl	0xa75c <release_tzhandle_locked>
    935c:      	ldur	w0, [x29, #-0x2c]
    9360:      	bl	0xa75c <release_tzhandle_locked>
    9364:      	ldur	w0, [x29, #-0x28]
    9368:      	bl	0xa75c <release_tzhandle_locked>
    936c:      	ldur	w0, [x29, #-0x24]
    9370:      	bl	0xa75c <release_tzhandle_locked>
    9374:      	ldur	w0, [x29, #-0x20]
    9378:      	bl	0xa75c <release_tzhandle_locked>
    937c:      	ldur	w0, [x29, #-0x1c]
    9380:      	bl	0xa75c <release_tzhandle_locked>
    9384:      	ldur	w0, [x29, #-0x18]
    9388:      	bl	0xa75c <release_tzhandle_locked>
    938c:      	mov	x0, x27
    9390:      	bl	0x9390 <smcinvoke_ioctl+0x1954>
    9394:      	ldr	x8, [x24, #0x8]
    9398:      	ldr	x21, [sp, #0x48]
    939c:      	ldr	w9, [x8]
    93a0:      	cbnz	w9, 0x93ac <smcinvoke_ioctl+0x1970>
    93a4:      	mov	w9, #-0x60              // =-96
    93a8:      	str	w9, [x8]
    93ac:      	mov	w8, #0x3                // =3
    93b0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    93b4:      	add	x0, x0, #0x0
    93b8:      	str	w8, [x24, #0x4]
    93bc:      	bl	0x93bc <smcinvoke_ioctl+0x1980>
    93c0:      	b	0x9940 <smcinvoke_ioctl+0x1f04>
    93c4:      	mov	w8, #-0x1               // =-1
    93c8:      	ldaddl	w8, w8, [x21]
    93cc:      	cmp	w8, #0x1
    93d0:      	b.ne	0x9960 <smcinvoke_ioctl+0x1f24>
    93d4:      	dmb	ishld
    93d8:      	ldr	x0, [x24, #0x8]
    93dc:      	ldrh	w8, [x0, #0x8]
    93e0:      	eor	w8, w8, #0xffff
    93e4:      	cbnz	w8, 0x93f4 <smcinvoke_ioctl+0x19b8>
    93e8:      	ldr	w0, [x0, #0x4]
    93ec:      	bl	0xa75c <release_tzhandle_locked>
    93f0:      	ldr	x0, [x24, #0x8]
    93f4:      	bl	0x93f4 <smcinvoke_ioctl+0x19b8>
    93f8:      	ldr	x8, [x24, #0x28]
    93fc:      	cbz	x8, 0x9418 <smcinvoke_ioctl+0x19dc>
    9400:      	ldr	x10, [sp, #0x20]
    9404:      	ldr	x9, [x10]
    9408:      	str	x9, [x8]
    940c:      	cbz	x9, 0x9414 <smcinvoke_ioctl+0x19d8>
    9410:      	str	x8, [x9, #0x8]
    9414:      	stp	xzr, xzr, [x10]
    9418:      	mov	x0, x24
    941c:      	bl	0x941c <smcinvoke_ioctl+0x19e0>
    9420:      	b	0x9968 <smcinvoke_ioctl+0x1f2c>
    9424:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9428:      	add	x0, x0, #0x0
    942c:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9430:      	add	x1, x1, #0x0
    9434:      	bl	0x9434 <smcinvoke_ioctl+0x19f8>
    9438:      	cbnz	w25, 0x9304 <smcinvoke_ioctl+0x18c8>
    943c:      	mov	w8, #0x3                // =3
    9440:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9444:      	add	x0, x0, #0x0
    9448:      	str	w8, [x24, #0x4]
    944c:      	bl	0x944c <smcinvoke_ioctl+0x1a10>
    9450:      	ldr	x0, [sp, #0x48]
    9454:      	b	0x9b60 <smcinvoke_ioctl+0x2124>
    9458:      	mov	w8, #-0x1               // =-1
    945c:      	ldaddl	w8, w8, [x0]
    9460:      	cmp	w8, #0x1
    9464:      	b.ne	0x9b80 <smcinvoke_ioctl+0x2144>
    9468:      	dmb	ishld
    946c:      	ldr	x0, [x24, #0x8]
    9470:      	ldrh	w8, [x0, #0x8]
    9474:      	eor	w8, w8, #0xffff
    9478:      	cbnz	w8, 0x9488 <smcinvoke_ioctl+0x1a4c>
    947c:      	ldr	w0, [x0, #0x4]
    9480:      	bl	0xa75c <release_tzhandle_locked>
    9484:      	ldr	x0, [x24, #0x8]
    9488:      	bl	0x9488 <smcinvoke_ioctl+0x1a4c>
    948c:      	ldr	x8, [x24, #0x28]
    9490:      	cbz	x8, 0x94ac <smcinvoke_ioctl+0x1a70>
    9494:      	ldr	x10, [sp, #0x20]
    9498:      	ldr	x9, [x10]
    949c:      	str	x9, [x8]
    94a0:      	cbz	x9, 0x94a8 <smcinvoke_ioctl+0x1a6c>
    94a4:      	str	x8, [x9, #0x8]
    94a8:      	stp	xzr, xzr, [x10]
    94ac:      	mov	x0, x24
    94b0:      	bl	0x94b0 <smcinvoke_ioctl+0x1a74>
    94b4:      	b	0x9b88 <smcinvoke_ioctl+0x214c>
    94b8:      	mov	w1, #0x1                // =1
    94bc:      	b	0x9934 <smcinvoke_ioctl+0x1ef8>
    94c0:      	brk	#0x5512
    94c4:      	mrs	x8, TPIDR_EL1
    94c8:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    94cc:      	add	x9, x9, #0x0
    94d0:      	ldr	w8, [x8, x9]
    94d4:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    94d8:      	add	x10, x10, #0x0
    94dc:      	lsr	x9, x8, #3
    94e0:      	and	x9, x9, #0x1ffffff8
    94e4:      	ldr	x9, [x10, x9]
    94e8:      	lsr	x8, x9, x8
    94ec:      	tbz	w8, #0x0, 0x7b08 <smcinvoke_ioctl+0xcc>
    94f0:      	mrs	x22, SP_EL0
    94f4:      	ldr	w8, [x22, #0x10]
    94f8:      	add	w8, w8, #0x1
    94fc:      	str	w8, [x22, #0x10]
    9500:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9504:      	ldr	x23, [x8]
    9508:      	cbz	x23, 0x9544 <smcinvoke_ioctl+0x1b08>
    950c:      	ldr	x8, [x23]
    9510:      	ldr	x0, [x23, #0x8]
    9514:      	add	x1, sp, #0xd0
    9518:      	mov	w2, w20
    951c:      	mov	w3, w21
    9520:      	ldur	w16, [x8, #-0x4]
    9524:      	movk	w17, #0xd660
    9528:      	movk	w17, #0x6f88, lsl #16
    952c:      	cmp	w16, w17
    9530:      	b.eq	0x9538 <smcinvoke_ioctl+0x1afc>
    9534:      	brk	#0x8228
    9538:      	blr	x8
    953c:      	ldr	x8, [x23, #0x18]!
    9540:      	cbnz	x8, 0x950c <smcinvoke_ioctl+0x1ad0>
    9544:      	ldr	x8, [x22, #0x10]
    9548:      	subs	x8, x8, #0x1
    954c:      	str	w8, [x22, #0x10]
    9550:      	b.eq	0x955c <smcinvoke_ioctl+0x1b20>
    9554:      	ldr	x8, [x22, #0x10]
    9558:      	cbnz	x8, 0x7b08 <smcinvoke_ioctl+0xcc>
    955c:      	bl	0x955c <smcinvoke_ioctl+0x1b20>
    9560:      	b	0x7b08 <smcinvoke_ioctl+0xcc>
    9564:      	prfm	pstl1strm, [x28]
    9568:      	ldxr	w8, [x28]
    956c:      	add	w9, w8, #0x1
    9570:      	stxr	w10, w9, [x28]
    9574:      	cbnz	w10, 0x9568 <smcinvoke_ioctl+0x1b2c>
    9578:      	cbnz	w8, 0x7f90 <smcinvoke_ioctl+0x554>
    957c:      	mov	w1, #0x2                // =2
    9580:      	mov	x0, x28
    9584:      	bl	0x9584 <smcinvoke_ioctl+0x1b48>
    9588:      	b	0x7f9c <smcinvoke_ioctl+0x560>
    958c:      	ldr	x8, [sp, #0x38]
    9590:      	ldr	w21, [x8, #0x618]
    9594:      	ldr	w22, [x8, #0x61c]
    9598:      	nop
    959c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    95a0:      	add	x0, x0, #0x0
    95a4:      	bl	0x95a4 <smcinvoke_ioctl+0x1b68>
    95a8:      	nop
    95ac:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    95b0:      	add	x0, x0, #0x0
    95b4:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    95b8:      	add	x1, x1, #0x0
    95bc:      	bl	0x95bc <smcinvoke_ioctl+0x1b80>
    95c0:      	cbnz	w0, 0x9bb8 <smcinvoke_ioctl+0x217c>
    95c4:      	mov	w8, #0x1                // =1
    95c8:      	strh	w8, [x20, #0x2]
    95cc:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    95d0:      	add	x0, x0, #0x0
    95d4:      	bl	0x95d4 <smcinvoke_ioctl+0x1b98>
    95d8:      	add	x0, x20, #0x28
    95dc:      	mov	w1, #0x1                // =1
    95e0:      	mov	w2, #0x1                // =1
    95e4:      	mov	x3, xzr
    95e8:      	bl	0x95e8 <smcinvoke_ioctl+0x1bac>
    95ec:      	mov	x28, x24
    95f0:      	b	0x9994 <smcinvoke_ioctl+0x1f58>
    95f4:      	prfm	pstl1strm, [x0]
    95f8:      	ldxr	w8, [x0]
    95fc:      	add	w9, w8, #0x1
    9600:      	stxr	w10, w9, [x0]
    9604:      	cbnz	w10, 0x95f8 <smcinvoke_ioctl+0x1bbc>
    9608:      	cbnz	w8, 0x8324 <smcinvoke_ioctl+0x8e8>
    960c:      	mov	w1, #0x2                // =2
    9610:      	bl	0x9610 <smcinvoke_ioctl+0x1bd4>
    9614:      	ldr	x8, [x22, #0x8]
    9618:      	cbnz	x8, 0x8338 <smcinvoke_ioctl+0x8fc>
    961c:      	b	0x834c <smcinvoke_ioctl+0x910>
    9620:      	mrs	x8, TPIDR_EL1
    9624:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9628:      	add	x9, x9, #0x0
    962c:      	ldr	w8, [x8, x9]
    9630:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9634:      	add	x10, x10, #0x0
    9638:      	lsr	x9, x8, #3
    963c:      	and	x9, x9, #0x1ffffff8
    9640:      	ldr	x9, [x10, x9]
    9644:      	lsr	x8, x9, x8
    9648:      	tbz	w8, #0x0, 0x8518 <smcinvoke_ioctl+0xadc>
    964c:      	ldr	x9, [sp, #0x38]
    9650:      	ldr	w8, [x9, #0x10]
    9654:      	add	w8, w8, #0x1
    9658:      	str	w8, [x9, #0x10]
    965c:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9660:      	ldr	x26, [x8]
    9664:      	cbz	x26, 0x96a8 <smcinvoke_ioctl+0x1c6c>
    9668:      	ldr	x8, [x26]
    966c:      	ldr	x0, [x26, #0x8]
    9670:      	mov	w1, w23
    9674:      	ldr	w2, [sp, #0x54]
    9678:      	mov	w3, w21
    967c:      	mov	w4, w25
    9680:      	mov	w5, w28
    9684:      	ldur	w16, [x8, #-0x4]
    9688:      	movk	w17, #0xaa2e
    968c:      	movk	w17, #0x649f, lsl #16
    9690:      	cmp	w16, w17
    9694:      	b.eq	0x969c <smcinvoke_ioctl+0x1c60>
    9698:      	brk	#0x8228
    969c:      	blr	x8
    96a0:      	ldr	x8, [x26, #0x18]!
    96a4:      	cbnz	x8, 0x9668 <smcinvoke_ioctl+0x1c2c>
    96a8:      	ldr	x9, [sp, #0x38]
    96ac:      	ldr	x8, [x9, #0x10]
    96b0:      	subs	x8, x8, #0x1
    96b4:      	str	w8, [x9, #0x10]
    96b8:      	b.eq	0x96c8 <smcinvoke_ioctl+0x1c8c>
    96bc:      	ldr	x8, [sp, #0x38]
    96c0:      	ldr	x8, [x8, #0x10]
    96c4:      	cbnz	x8, 0x8518 <smcinvoke_ioctl+0xadc>
    96c8:      	bl	0x96c8 <smcinvoke_ioctl+0x1c8c>
    96cc:      	b	0x8518 <smcinvoke_ioctl+0xadc>
    96d0:      	mrs	x8, TPIDR_EL1
    96d4:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    96d8:      	add	x9, x9, #0x0
    96dc:      	ldr	w8, [x8, x9]
    96e0:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    96e4:      	add	x10, x10, #0x0
    96e8:      	lsr	x9, x8, #3
    96ec:      	and	x9, x9, #0x1ffffff8
    96f0:      	ldr	x9, [x10, x9]
    96f4:      	lsr	x8, x9, x8
    96f8:      	tbz	w8, #0x0, 0x7ff0 <smcinvoke_ioctl+0x5b4>
    96fc:      	ldr	w8, [x24, #0x10]
    9700:      	add	w8, w8, #0x1
    9704:      	str	w8, [x24, #0x10]
    9708:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    970c:      	ldr	x24, [x8]
    9710:      	cbz	x24, 0x9748 <smcinvoke_ioctl+0x1d0c>
    9714:      	ldr	x8, [x24]
    9718:      	ldr	x0, [x24, #0x8]
    971c:      	mov	w1, w21
    9720:      	mov	w2, w23
    9724:      	ldur	w16, [x8, #-0x4]
    9728:      	movk	w17, #0xf495
    972c:      	movk	w17, #0x5885, lsl #16
    9730:      	cmp	w16, w17
    9734:      	b.eq	0x973c <smcinvoke_ioctl+0x1d00>
    9738:      	brk	#0x8228
    973c:      	blr	x8
    9740:      	ldr	x8, [x24, #0x18]!
    9744:      	cbnz	x8, 0x9714 <smcinvoke_ioctl+0x1cd8>
    9748:      	ldr	x9, [sp, #0x38]
    974c:      	ldr	x8, [x9, #0x10]
    9750:      	subs	x8, x8, #0x1
    9754:      	str	w8, [x9, #0x10]
    9758:      	b.eq	0x9764 <smcinvoke_ioctl+0x1d28>
    975c:      	ldr	x8, [x9, #0x10]
    9760:      	cbnz	x8, 0x7ff0 <smcinvoke_ioctl+0x5b4>
    9764:      	bl	0x9764 <smcinvoke_ioctl+0x1d28>
    9768:      	b	0x7ff0 <smcinvoke_ioctl+0x5b4>
    976c:      	mov	w9, #0x1                // =1
    9770:      	prfm	pstl1strm, [x0]
    9774:      	ldxr	w8, [x0]
    9778:      	sub	w10, w8, w9
    977c:      	stlxr	w11, w10, [x0]
    9780:      	cbnz	w11, 0x9774 <smcinvoke_ioctl+0x1d38>
    9784:      	b	0x90c8 <smcinvoke_ioctl+0x168c>
    9788:      	mov	w9, #0x1                // =1
    978c:      	prfm	pstl1strm, [x0]
    9790:      	ldxr	w8, [x0]
    9794:      	sub	w10, w8, w9
    9798:      	stlxr	w11, w10, [x0]
    979c:      	cbnz	w11, 0x9790 <smcinvoke_ioctl+0x1d54>
    97a0:      	cmp	w8, #0x1
    97a4:      	b.eq	0x89ac <smcinvoke_ioctl+0xf70>
    97a8:      	cmp	w8, #0x0
    97ac:      	b.le	0x97c0 <smcinvoke_ioctl+0x1d84>
    97b0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    97b4:      	add	x0, x0, #0x0
    97b8:      	bl	0x97b8 <smcinvoke_ioctl+0x1d7c>
    97bc:      	b	0x9828 <smcinvoke_ioctl+0x1dec>
    97c0:      	mov	w1, #0x3                // =3
    97c4:      	bl	0x97c4 <smcinvoke_ioctl+0x1d88>
    97c8:      	b	0x97b0 <smcinvoke_ioctl+0x1d74>
    97cc:      	mov	w9, #0x1                // =1
    97d0:      	prfm	pstl1strm, [x0]
    97d4:      	ldxr	w8, [x0]
    97d8:      	sub	w10, w8, w9
    97dc:      	stlxr	w11, w10, [x0]
    97e0:      	cbnz	w11, 0x97d4 <smcinvoke_ioctl+0x1d98>
    97e4:      	cmp	w8, #0x1
    97e8:      	b.eq	0x8bb4 <smcinvoke_ioctl+0x1178>
    97ec:      	cmp	w8, #0x0
    97f0:      	b.le	0x986c <smcinvoke_ioctl+0x1e30>
    97f4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    97f8:      	add	x0, x0, #0x0
    97fc:      	bl	0x97fc <smcinvoke_ioctl+0x1dc0>
    9800:      	tbnz	w22, #0x0, 0x9824 <smcinvoke_ioctl+0x1de8>
    9804:      	add	x0, sp, #0xd0
    9808:      	mov	w1, wzr
    980c:      	bl	0xa018 <smci_pending_finish>
    9810:      	add	x0, x20, #0x28
    9814:      	mov	w1, #0x1                // =1
    9818:      	mov	w2, #0x1                // =1
    981c:      	mov	x3, xzr
    9820:      	bl	0x9820 <smcinvoke_ioctl+0x1de4>
    9824:      	cbnz	w25, 0x9994 <smcinvoke_ioctl+0x1f58>
    9828:      	ldr	w21, [x26, #0x618]
    982c:      	ldr	w23, [x26, #0x61c]
    9830:      	nop
    9834:      	mov	w8, #0x9802             // =38914
    9838:      	movk	w8, #0xc030, lsl #16
    983c:      	cmp	w19, w8
    9840:      	b.eq	0x9864 <smcinvoke_ioctl+0x1e28>
    9844:      	ldr	x0, [sp, #0x30]
    9848:      	add	x1, sp, #0x60
    984c:      	mov	w2, #0x38               // =56
    9850:      	bl	0xb734 <_copy_to_user>
    9854:      	mov	w8, #-0xe               // =-14
    9858:      	cmp	x0, #0x0
    985c:      	csel	w25, wzr, w8, eq
    9860:      	b	0x9994 <smcinvoke_ioctl+0x1f58>
    9864:      	mov	w25, wzr
    9868:      	b	0x9994 <smcinvoke_ioctl+0x1f58>
    986c:      	mov	w1, #0x3                // =3
    9870:      	bl	0x9870 <smcinvoke_ioctl+0x1e34>
    9874:      	b	0x97f4 <smcinvoke_ioctl+0x1db8>
    9878:      	mrs	x8, TPIDR_EL1
    987c:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9880:      	add	x9, x9, #0x0
    9884:      	ldr	w8, [x8, x9]
    9888:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    988c:      	add	x10, x10, #0x0
    9890:      	lsr	x9, x8, #3
    9894:      	and	x9, x9, #0x1ffffff8
    9898:      	ldr	x9, [x10, x9]
    989c:      	lsr	x8, x9, x8
    98a0:      	tbz	w8, #0x0, 0x9834 <smcinvoke_ioctl+0x1df8>
    98a4:      	ldr	w8, [x26, #0x10]
    98a8:      	add	w8, w8, #0x1
    98ac:      	str	w8, [x26, #0x10]
    98b0:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    98b4:      	ldr	x22, [x8]
    98b8:      	cbz	x22, 0x98f0 <smcinvoke_ioctl+0x1eb4>
    98bc:      	ldr	x8, [x22]
    98c0:      	ldr	x0, [x22, #0x8]
    98c4:      	mov	w1, w21
    98c8:      	mov	w2, w23
    98cc:      	ldur	w16, [x8, #-0x4]
    98d0:      	movk	w17, #0xf495
    98d4:      	movk	w17, #0x5885, lsl #16
    98d8:      	cmp	w16, w17
    98dc:      	b.eq	0x98e4 <smcinvoke_ioctl+0x1ea8>
    98e0:      	brk	#0x8228
    98e4:      	blr	x8
    98e8:      	ldr	x8, [x22, #0x18]!
    98ec:      	cbnz	x8, 0x98bc <smcinvoke_ioctl+0x1e80>
    98f0:      	ldp	x9, x28, [sp, #0x38]
    98f4:      	ldr	x8, [x9, #0x10]
    98f8:      	subs	x8, x8, #0x1
    98fc:      	str	w8, [x9, #0x10]
    9900:      	b.eq	0x990c <smcinvoke_ioctl+0x1ed0>
    9904:      	ldr	x8, [x9, #0x10]
    9908:      	cbnz	x8, 0x9834 <smcinvoke_ioctl+0x1df8>
    990c:      	bl	0x990c <smcinvoke_ioctl+0x1ed0>
    9910:      	b	0x9834 <smcinvoke_ioctl+0x1df8>
    9914:      	prfm	pstl1strm, [x11]
    9918:      	ldxr	w8, [x11]
    991c:      	add	w9, w8, #0x1
    9920:      	stxr	w10, w9, [x11]
    9924:      	cbnz	w10, 0x9918 <smcinvoke_ioctl+0x1edc>
    9928:      	str	x11, [sp, #0x48]
    992c:      	cbnz	w8, 0x8aac <smcinvoke_ioctl+0x1070>
    9930:      	mov	w1, #0x2                // =2
    9934:      	ldr	x0, [sp, #0x48]
    9938:      	bl	0x9938 <smcinvoke_ioctl+0x1efc>
    993c:      	b	0x8ab8 <smcinvoke_ioctl+0x107c>
    9940:      	mov	w9, #0x1                // =1
    9944:      	prfm	pstl1strm, [x21]
    9948:      	ldxr	w8, [x21]
    994c:      	sub	w10, w8, w9
    9950:      	stlxr	w11, w10, [x21]
    9954:      	cbnz	w11, 0x9948 <smcinvoke_ioctl+0x1f0c>
    9958:      	cmp	w8, #0x1
    995c:      	b.eq	0x93d4 <smcinvoke_ioctl+0x1998>
    9960:      	cmp	w8, #0x0
    9964:      	b.le	0x99f4 <smcinvoke_ioctl+0x1fb8>
    9968:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    996c:      	add	x0, x0, #0x0
    9970:      	bl	0x9970 <smcinvoke_ioctl+0x1f34>
    9974:      	add	x0, x20, #0x28
    9978:      	mov	w1, #0x3                // =3
    997c:      	mov	w2, #0x1                // =1
    9980:      	mov	x3, xzr
    9984:      	bl	0x9984 <smcinvoke_ioctl+0x1f48>
    9988:      	ldrb	w8, [sp, #0x6d]
    998c:      	tst	w8, #0xf0
    9990:      	b.eq	0x8054 <smcinvoke_ioctl+0x618>
    9994:      	add	x0, sp, #0xd0
    9998:      	mov	w1, wzr
    999c:      	bl	0xa018 <smci_pending_finish>
    99a0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    99a4:      	add	x0, x0, #0x0
    99a8:      	bl	0x99a8 <smcinvoke_ioctl+0x1f6c>
    99ac:      	b	0x9a04 <smcinvoke_ioctl+0x1fc8>
    99b0:      	mov	w8, #-0x1               // =-1
    99b4:      	ldaddl	w8, w8, [x28]
    99b8:      	cmp	w8, #0x1
    99bc:      	b.ne	0x9a24 <smcinvoke_ioctl+0x1fe8>
    99c0:      	dmb	ishld
    99c4:      	cbz	x20, 0x9a2c <smcinvoke_ioctl+0x1ff0>
    99c8:      	ldr	x8, [x20, #0x150]
    99cc:      	cbz	x8, 0x99e8 <smcinvoke_ioctl+0x1fac>
    99d0:      	add	x9, x20, #0x148
    99d4:      	ldr	x10, [x9]
    99d8:      	str	x10, [x8]
    99dc:      	cbz	x10, 0x99e4 <smcinvoke_ioctl+0x1fa8>
    99e0:      	str	x8, [x10, #0x8]
    99e4:      	stp	xzr, xzr, [x9]
    99e8:      	mov	x0, x20
    99ec:      	bl	0x99ec <smcinvoke_ioctl+0x1fb0>
    99f0:      	b	0x9a2c <smcinvoke_ioctl+0x1ff0>
    99f4:      	mov	x0, x21
    99f8:      	mov	w1, #0x3                // =3
    99fc:      	bl	0x99fc <smcinvoke_ioctl+0x1fc0>
    9a00:      	b	0x9968 <smcinvoke_ioctl+0x1f2c>
    9a04:      	mov	w9, #0x1                // =1
    9a08:      	prfm	pstl1strm, [x28]
    9a0c:      	ldxr	w8, [x28]
    9a10:      	sub	w10, w8, w9
    9a14:      	stlxr	w11, w10, [x28]
    9a18:      	cbnz	w11, 0x9a0c <smcinvoke_ioctl+0x1fd0>
    9a1c:      	cmp	w8, #0x1
    9a20:      	b.eq	0x99c0 <smcinvoke_ioctl+0x1f84>
    9a24:      	cmp	w8, #0x0
    9a28:      	b.le	0x9aa4 <smcinvoke_ioctl+0x2068>
    9a2c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9a30:      	add	x0, x0, #0x0
    9a34:      	bl	0x9a34 <smcinvoke_ioctl+0x1ff8>
    9a38:      	cmn	w25, #0x200
    9a3c:      	b.eq	0x9a44 <smcinvoke_ioctl+0x2008>
    9a40:      	cbnz	w25, 0x9a88 <smcinvoke_ioctl+0x204c>
    9a44:      	sxtw	x20, w25
    9a48:      	nop
    9a4c:      	mrs	x8, SP_EL0
    9a50:      	ldr	x8, [x8, #0x620]
    9a54:      	ldur	x9, [x29, #-0x10]
    9a58:      	cmp	x8, x9
    9a5c:      	b.ne	0x9ab4 <smcinvoke_ioctl+0x2078>
    9a60:      	mov	x0, x20
    9a64:      	add	sp, sp, #0x2b0
    9a68:      	ldp	x20, x19, [sp, #0x50]
    9a6c:      	ldp	x22, x21, [sp, #0x40]
    9a70:      	ldp	x24, x23, [sp, #0x30]
    9a74:      	ldp	x26, x25, [sp, #0x20]
    9a78:      	ldp	x28, x27, [sp, #0x10]
    9a7c:      	ldp	x29, x30, [sp], #0x60
    9a80:      	autiasp
    9a84:      	ret
    9a88:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9a8c:      	add	x0, x0, #0x0
    9a90:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9a94:      	add	x1, x1, #0x0
    9a98:      	mov	w2, w25
    9a9c:      	bl	0x9a9c <smcinvoke_ioctl+0x2060>
    9aa0:      	b	0x9a44 <smcinvoke_ioctl+0x2008>
    9aa4:      	mov	x0, x28
    9aa8:      	mov	w1, #0x3                // =3
    9aac:      	bl	0x9aac <smcinvoke_ioctl+0x2070>
    9ab0:      	b	0x9a2c <smcinvoke_ioctl+0x1ff0>
    9ab4:      	bl	0x9ab4 <smcinvoke_ioctl+0x2078>
    9ab8:      	mrs	x8, TPIDR_EL1
    9abc:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ac0:      	add	x9, x9, #0x0
    9ac4:      	ldr	w8, [x8, x9]
    9ac8:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9acc:      	add	x10, x10, #0x0
    9ad0:      	lsr	x9, x8, #3
    9ad4:      	and	x9, x9, #0x1ffffff8
    9ad8:      	ldr	x9, [x10, x9]
    9adc:      	cbz	x20, 0x9a4c <smcinvoke_ioctl+0x2010>
    9ae0:      	mov	w10, #0x1               // =1
    9ae4:      	lsl	x8, x10, x8
    9ae8:      	and	x8, x8, x9
    9aec:      	cbz	x8, 0x9a4c <smcinvoke_ioctl+0x2010>
    9af0:      	mrs	x21, SP_EL0
    9af4:      	ldr	w8, [x21, #0x10]
    9af8:      	add	w8, w8, #0x1
    9afc:      	str	w8, [x21, #0x10]
    9b00:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9b04:      	ldr	x22, [x8]
    9b08:      	cbz	x22, 0x9b40 <smcinvoke_ioctl+0x2104>
    9b0c:      	ldr	x8, [x22]
    9b10:      	ldr	x0, [x22, #0x8]
    9b14:      	mov	w1, w19
    9b18:      	mov	x2, x20
    9b1c:      	ldur	w16, [x8, #-0x4]
    9b20:      	movk	w17, #0x85b7
    9b24:      	movk	w17, #0x91bf, lsl #16
    9b28:      	cmp	w16, w17
    9b2c:      	b.eq	0x9b34 <smcinvoke_ioctl+0x20f8>
    9b30:      	brk	#0x8228
    9b34:      	blr	x8
    9b38:      	ldr	x8, [x22, #0x18]!
    9b3c:      	cbnz	x8, 0x9b0c <smcinvoke_ioctl+0x20d0>
    9b40:      	ldr	x8, [x21, #0x10]
    9b44:      	subs	x8, x8, #0x1
    9b48:      	str	w8, [x21, #0x10]
    9b4c:      	b.eq	0x9b58 <smcinvoke_ioctl+0x211c>
    9b50:      	ldr	x8, [x21, #0x10]
    9b54:      	cbnz	x8, 0x9a4c <smcinvoke_ioctl+0x2010>
    9b58:      	bl	0x9b58 <smcinvoke_ioctl+0x211c>
    9b5c:      	b	0x9a4c <smcinvoke_ioctl+0x2010>
    9b60:      	mov	w9, #0x1                // =1
    9b64:      	prfm	pstl1strm, [x0]
    9b68:      	ldxr	w8, [x0]
    9b6c:      	sub	w10, w8, w9
    9b70:      	stlxr	w11, w10, [x0]
    9b74:      	cbnz	w11, 0x9b68 <smcinvoke_ioctl+0x212c>
    9b78:      	cmp	w8, #0x1
    9b7c:      	b.eq	0x9468 <smcinvoke_ioctl+0x1a2c>
    9b80:      	cmp	w8, #0x0
    9b84:      	b.le	0x9bac <smcinvoke_ioctl+0x2170>
    9b88:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9b8c:      	add	x0, x0, #0x0
    9b90:      	bl	0x9b90 <smcinvoke_ioctl+0x2154>
    9b94:      	add	x0, x20, #0x28
    9b98:      	mov	w1, #0x3                // =3
    9b9c:      	mov	w2, #0x1                // =1
    9ba0:      	mov	x3, xzr
    9ba4:      	bl	0x9ba4 <smcinvoke_ioctl+0x2168>
    9ba8:      	b	0x8054 <smcinvoke_ioctl+0x618>
    9bac:      	mov	w1, #0x3                // =3
    9bb0:      	bl	0x9bb0 <smcinvoke_ioctl+0x2174>
    9bb4:      	b	0x9b88 <smcinvoke_ioctl+0x214c>
    9bb8:      	ldr	x8, [sp, #0x38]
    9bbc:      	ldrh	w3, [x20]
    9bc0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9bc4:      	add	x0, x0, #0x0
    9bc8:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9bcc:      	add	x1, x1, #0x0
    9bd0:      	ldr	w2, [x8, #0x618]
    9bd4:      	bl	0x9bd4 <smcinvoke_ioctl+0x2198>
    9bd8:      	b	0x95c4 <smcinvoke_ioctl+0x1b88>
    9bdc:      	mrs	x8, TPIDR_EL1
    9be0:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9be4:      	add	x9, x9, #0x0
    9be8:      	ldr	w8, [x8, x9]
    9bec:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9bf0:      	add	x10, x10, #0x0
    9bf4:      	lsr	x9, x8, #3
    9bf8:      	and	x9, x9, #0x1ffffff8
    9bfc:      	ldr	x9, [x10, x9]
    9c00:      	lsr	x8, x9, x8
    9c04:      	tbz	w8, #0x0, 0x959c <smcinvoke_ioctl+0x1b60>
    9c08:      	ldr	x9, [sp, #0x38]
    9c0c:      	ldr	w8, [x9, #0x10]
    9c10:      	add	w8, w8, #0x1
    9c14:      	str	w8, [x9, #0x10]
    9c18:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9c1c:      	ldr	x23, [x8]
    9c20:      	cbz	x23, 0x9c5c <smcinvoke_ioctl+0x2220>
    9c24:      	ldr	x8, [x23]
    9c28:      	ldr	x0, [x23, #0x8]
    9c2c:      	mov	w1, w21
    9c30:      	mov	w2, w22
    9c34:      	mov	w3, w25
    9c38:      	ldur	w16, [x8, #-0x4]
    9c3c:      	movk	w17, #0x30d0
    9c40:      	movk	w17, #0xb7dd, lsl #16
    9c44:      	cmp	w16, w17
    9c48:      	b.eq	0x9c50 <smcinvoke_ioctl+0x2214>
    9c4c:      	brk	#0x8228
    9c50:      	blr	x8
    9c54:      	ldr	x8, [x23, #0x18]!
    9c58:      	cbnz	x8, 0x9c24 <smcinvoke_ioctl+0x21e8>
    9c5c:      	ldr	x9, [sp, #0x38]
    9c60:      	ldr	x8, [x9, #0x10]
    9c64:      	subs	x8, x8, #0x1
    9c68:      	str	w8, [x9, #0x10]
    9c6c:      	b.eq	0x9c7c <smcinvoke_ioctl+0x2240>
    9c70:      	ldr	x8, [sp, #0x38]
    9c74:      	ldr	x8, [x8, #0x10]
    9c78:      	cbnz	x8, 0x959c <smcinvoke_ioctl+0x1b60>
    9c7c:      	bl	0x9c7c <smcinvoke_ioctl+0x2240>
    9c80:      	b	0x959c <smcinvoke_ioctl+0x1b60>
    9c84:      	ldr	x0, [sp, #0x38]
    9c88:      	bl	0x9c88 <smcinvoke_ioctl+0x224c>
    9c8c:      	tbz	w0, #0x0, 0x95ac <smcinvoke_ioctl+0x1b70>
    9c90:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9c94:      	add	x0, x0, #0x0
    9c98:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9c9c:      	add	x1, x1, #0x0
    9ca0:      	bl	0x9ca0 <smcinvoke_ioctl+0x2264>
    9ca4:      	cbz	w0, 0x9cc8 <smcinvoke_ioctl+0x228c>
    9ca8:      	ldr	x8, [sp, #0x38]
    9cac:      	ldrh	w2, [x20]
    9cb0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9cb4:      	add	x0, x0, #0x0
    9cb8:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9cbc:      	add	x1, x1, #0x0
    9cc0:      	ldr	w3, [x8, #0x618]
    9cc4:      	bl	0x9cc4 <smcinvoke_ioctl+0x2288>
    9cc8:      	ldr	x8, [sp, #0x38]
    9ccc:      	mov	w9, #0x1                // =1
    9cd0:      	ldrb	w10, [x20, #0x168]
    9cd4:      	ldr	w8, [x8, #0x618]
    9cd8:      	and	x8, x8, #0x3
    9cdc:      	lsl	w8, w9, w8
    9ce0:      	orr	w8, w10, w8
    9ce4:      	strb	w8, [x20, #0x168]
    9ce8:      	b	0x95cc <smcinvoke_ioctl+0x1b90>
