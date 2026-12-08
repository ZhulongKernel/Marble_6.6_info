
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/legacy-smci-v3-candidate/unsigned-smcinvoke_dlkm.ko:	file format elf64-littleaarch64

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
    7ac4:      	b.ne	0x9b5c <smcinvoke_ioctl+0x2120>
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
    7af4:      	bl	0xa080 <_copy_from_user>
    7af8:      	cbnz	w0, 0x8d08 <smcinvoke_ioctl+0x12cc>
    7afc:      	strb	wzr, [sp, #0x133]
    7b00:      	ldp	w20, w21, [x21, #0x8]
    7b04:      	nop
    7b08:      	mov	x20, xzr
    7b0c:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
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
    7b40:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    7b44:      	mov	w8, #0x9804             // =38916
    7b48:      	movk	w8, #0xc008, lsl #16
    7b4c:      	cmp	w19, w8
    7b50:      	b.eq	0x7bf4 <smcinvoke_ioctl+0x1b8>
    7b54:      	mov	w8, #0x9803             // =38915
    7b58:      	movk	w8, #0xc010, lsl #16
    7b5c:      	cmp	w19, w8
    7b60:      	b.ne	0x9b5c <smcinvoke_ioctl+0x2120>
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
    7b90:      	b.ne	0x8838 <smcinvoke_ioctl+0xdfc>
    7b94:      	cmp	w19, w8
    7b98:      	stur	wzr, [x29, #-0x50]
    7b9c:      	b.ne	0x7ca4 <smcinvoke_ioctl+0x268>
    7ba0:      	sub	x0, x29, #0x50
    7ba4:      	mov	x1, x23
    7ba8:      	mov	w2, #0x4                // =4
    7bac:      	bl	0xa080 <_copy_from_user>
    7bb0:      	cbnz	x0, 0x8858 <smcinvoke_ioctl+0xe1c>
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
    7bdc:      	b.ne	0x9b5c <smcinvoke_ioctl+0x2120>
    7be0:      	mov	w1, w19
    7be4:      	mov	x2, x23
    7be8:      	bl	0x5578 <process_invoke_req>
    7bec:      	mov	x20, x0
    7bf0:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    7bf4:      	and	w8, w19, #0x3fff0000
    7bf8:      	mov	w9, #-0x1               // =-1
    7bfc:      	cmp	w8, #0x40, lsl #12      // =0x40000
    7c00:      	str	w9, [sp, #0xd0]
    7c04:      	b.ne	0x7e68 <smcinvoke_ioctl+0x42c>
    7c08:      	ldr	x20, [x0, #0xd8]
    7c0c:      	add	x0, sp, #0xd0
    7c10:      	mov	x1, x23
    7c14:      	mov	w2, #0x4                // =4
    7c18:      	bl	0xa080 <_copy_from_user>
    7c1c:      	cbz	w0, 0x8568 <smcinvoke_ioctl+0xb2c>
    7c20:      	mov	x20, #-0xe              // =-14
    7c24:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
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
    7c64:      	b.ne	0x884c <smcinvoke_ioctl+0xe10>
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
    7c90:      	bl	0xa080 <_copy_from_user>
    7c94:      	cbnz	x0, 0x886c <smcinvoke_ioctl+0xe30>
    7c98:      	ldr	w8, [sp, #0x74]
    7c9c:      	mov	w9, #0x18               // =24
    7ca0:      	b	0x7e48 <smcinvoke_ioctl+0x40c>
    7ca4:      	add	x0, sp, #0xd0
    7ca8:      	mov	x1, x23
    7cac:      	mov	w2, #0x10               // =16
    7cb0:      	bl	0xa080 <_copy_from_user>
    7cb4:      	cbnz	x0, 0x8858 <smcinvoke_ioctl+0xe1c>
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
    7e10:      	bl	0xa080 <_copy_from_user>
    7e14:      	cbnz	x0, 0x886c <smcinvoke_ioctl+0xe30>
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
    7e4c:      	b.ne	0x8880 <smcinvoke_ioctl+0xe44>
    7e50:      	orr	w8, w8, #0x8
    7e54:      	cmp	w8, #0x18
    7e58:      	b.ne	0x7e68 <smcinvoke_ioctl+0x42c>
    7e5c:      	ldp	x9, x8, [sp, #0x88]
    7e60:      	cmn	x9, x8
    7e64:      	b.lo	0x7e78 <smcinvoke_ioctl+0x43c>
    7e68:      	mov	x20, #-0x16             // =-22
    7e6c:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    7e70:      	mov	x20, #-0xc              // =-12
    7e74:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    7e78:      	ldr	w8, [x24, #0x8]
    7e7c:      	cmp	w8, #0x1
    7e80:      	b.ne	0x8d44 <smcinvoke_ioctl+0x1308>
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
    7ef4:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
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
    7f70:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    7f74:      	add	x28, x20, #0x8
    7f78:      	str	x24, [sp, #0x58]
    7f7c:      	str	x23, [sp, #0x30]
    7f80:      	b	0x9678 <smcinvoke_ioctl+0x1c3c>
    7f84:      	mov	w8, #0x1                // =1
    7f88:      	ldadd	w8, w8, [x28]
    7f8c:      	cbz	w8, 0x9690 <smcinvoke_ioctl+0x1c54>
    7f90:      	add	w9, w8, #0x1
    7f94:      	orr	w8, w9, w8
    7f98:      	tbnz	w8, #0x1f, 0x926c <smcinvoke_ioctl+0x1830>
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
    8024:      	b.eq	0x8b9c <smcinvoke_ioctl+0x1160>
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
    8050:      	cbnz	w0, 0x8dbc <smcinvoke_ioctl+0x1380>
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
    81d8:      	cbnz	w25, 0x96a0 <smcinvoke_ioctl+0x1c64>
    81dc:      	mov	x0, x27
    81e0:      	bl	0x81e0 <smcinvoke_ioctl+0x7a4>
    81e4:      	ldr	x22, [x20, #0x48]
    81e8:      	cmp	w19, w21
    81ec:      	b.ne	0x8310 <smcinvoke_ioctl+0x8d4>
    81f0:      	cbz	x22, 0x8204 <smcinvoke_ioctl+0x7c8>
    81f4:      	sub	x8, x22, #0x20
    81f8:      	cbz	x8, 0x8204 <smcinvoke_ioctl+0x7c8>
    81fc:      	mov	x8, x22
    8200:      	b	0x82f4 <smcinvoke_ioctl+0x8b8>
    8204:      	ldr	x8, [x20, #0x50]
    8208:      	cbz	x8, 0x8214 <smcinvoke_ioctl+0x7d8>
    820c:      	sub	x9, x8, #0x20
    8210:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8214:      	ldr	x8, [x20, #0x58]
    8218:      	cbz	x8, 0x8224 <smcinvoke_ioctl+0x7e8>
    821c:      	sub	x9, x8, #0x20
    8220:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8224:      	ldr	x8, [x20, #0x60]
    8228:      	cbz	x8, 0x8234 <smcinvoke_ioctl+0x7f8>
    822c:      	sub	x9, x8, #0x20
    8230:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8234:      	ldr	x8, [x20, #0x68]
    8238:      	cbz	x8, 0x8244 <smcinvoke_ioctl+0x808>
    823c:      	sub	x9, x8, #0x20
    8240:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8244:      	ldr	x8, [x20, #0x70]
    8248:      	cbz	x8, 0x8254 <smcinvoke_ioctl+0x818>
    824c:      	sub	x9, x8, #0x20
    8250:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8254:      	ldr	x8, [x20, #0x78]
    8258:      	cbz	x8, 0x8264 <smcinvoke_ioctl+0x828>
    825c:      	sub	x9, x8, #0x20
    8260:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8264:      	ldr	x8, [x20, #0x80]
    8268:      	cbz	x8, 0x8274 <smcinvoke_ioctl+0x838>
    826c:      	sub	x9, x8, #0x20
    8270:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8274:      	ldr	x8, [x20, #0x88]
    8278:      	cbz	x8, 0x8284 <smcinvoke_ioctl+0x848>
    827c:      	sub	x9, x8, #0x20
    8280:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8284:      	ldr	x8, [x20, #0x90]
    8288:      	cbz	x8, 0x8294 <smcinvoke_ioctl+0x858>
    828c:      	sub	x9, x8, #0x20
    8290:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    8294:      	ldr	x8, [x20, #0x98]
    8298:      	cbz	x8, 0x82a4 <smcinvoke_ioctl+0x868>
    829c:      	sub	x9, x8, #0x20
    82a0:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    82a4:      	ldr	x8, [x20, #0xa0]
    82a8:      	cbz	x8, 0x82b4 <smcinvoke_ioctl+0x878>
    82ac:      	sub	x9, x8, #0x20
    82b0:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    82b4:      	ldr	x8, [x20, #0xa8]
    82b8:      	cbz	x8, 0x82c4 <smcinvoke_ioctl+0x888>
    82bc:      	sub	x9, x8, #0x20
    82c0:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    82c4:      	ldr	x8, [x20, #0xb0]
    82c8:      	cbz	x8, 0x82d4 <smcinvoke_ioctl+0x898>
    82cc:      	sub	x9, x8, #0x20
    82d0:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    82d4:      	ldr	x8, [x20, #0xb8]
    82d8:      	cbz	x8, 0x82e4 <smcinvoke_ioctl+0x8a8>
    82dc:      	sub	x9, x8, #0x20
    82e0:      	cbnz	x9, 0x82f4 <smcinvoke_ioctl+0x8b8>
    82e4:      	ldr	x8, [x20, #0xc0]
    82e8:      	cbz	x8, 0x8310 <smcinvoke_ioctl+0x8d4>
    82ec:      	sub	x9, x8, #0x20
    82f0:      	cbz	x9, 0x8310 <smcinvoke_ioctl+0x8d4>
    82f4:      	ldur	x8, [x8, #-0x18]
    82f8:      	add	x0, sp, #0xd0
    82fc:      	ldr	w8, [x8, #0xc]
    8300:      	ubfx	w1, w8, #8, #4
    8304:      	bl	0xb4b0 <smci_pending_reserve_owners>
    8308:      	cbnz	w0, 0x8da8 <smcinvoke_ioctl+0x136c>
    830c:      	ldr	x22, [x20, #0x48]
    8310:      	cbz	x22, 0x831c <smcinvoke_ioctl+0x8e0>
    8314:      	sub	x24, x22, #0x20
    8318:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    831c:      	ldr	x22, [x20, #0x50]
    8320:      	cbz	x22, 0x832c <smcinvoke_ioctl+0x8f0>
    8324:      	sub	x24, x22, #0x20
    8328:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    832c:      	ldr	x22, [x20, #0x58]
    8330:      	cbz	x22, 0x833c <smcinvoke_ioctl+0x900>
    8334:      	sub	x24, x22, #0x20
    8338:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    833c:      	ldr	x22, [x20, #0x60]
    8340:      	cbz	x22, 0x834c <smcinvoke_ioctl+0x910>
    8344:      	sub	x24, x22, #0x20
    8348:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    834c:      	ldr	x22, [x20, #0x68]
    8350:      	cbz	x22, 0x835c <smcinvoke_ioctl+0x920>
    8354:      	sub	x24, x22, #0x20
    8358:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    835c:      	ldr	x22, [x20, #0x70]
    8360:      	cbz	x22, 0x836c <smcinvoke_ioctl+0x930>
    8364:      	sub	x24, x22, #0x20
    8368:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    836c:      	ldr	x22, [x20, #0x78]
    8370:      	cbz	x22, 0x837c <smcinvoke_ioctl+0x940>
    8374:      	sub	x24, x22, #0x20
    8378:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    837c:      	ldr	x22, [x20, #0x80]
    8380:      	cbz	x22, 0x838c <smcinvoke_ioctl+0x950>
    8384:      	sub	x24, x22, #0x20
    8388:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    838c:      	ldr	x22, [x20, #0x88]
    8390:      	cbz	x22, 0x839c <smcinvoke_ioctl+0x960>
    8394:      	sub	x24, x22, #0x20
    8398:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    839c:      	ldr	x22, [x20, #0x90]
    83a0:      	cbz	x22, 0x83ac <smcinvoke_ioctl+0x970>
    83a4:      	sub	x24, x22, #0x20
    83a8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83ac:      	ldr	x22, [x20, #0x98]
    83b0:      	cbz	x22, 0x83bc <smcinvoke_ioctl+0x980>
    83b4:      	sub	x24, x22, #0x20
    83b8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83bc:      	ldr	x22, [x20, #0xa0]
    83c0:      	cbz	x22, 0x83cc <smcinvoke_ioctl+0x990>
    83c4:      	sub	x24, x22, #0x20
    83c8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83cc:      	ldr	x22, [x20, #0xa8]
    83d0:      	cbz	x22, 0x83dc <smcinvoke_ioctl+0x9a0>
    83d4:      	sub	x24, x22, #0x20
    83d8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83dc:      	ldr	x22, [x20, #0xb0]
    83e0:      	cbz	x22, 0x83ec <smcinvoke_ioctl+0x9b0>
    83e4:      	sub	x24, x22, #0x20
    83e8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83ec:      	ldr	x22, [x20, #0xb8]
    83f0:      	cbz	x22, 0x83fc <smcinvoke_ioctl+0x9c0>
    83f4:      	sub	x24, x22, #0x20
    83f8:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    83fc:      	ldr	x22, [x20, #0xc0]
    8400:      	cbz	x22, 0x840c <smcinvoke_ioctl+0x9d0>
    8404:      	sub	x24, x22, #0x20
    8408:      	cbnz	x24, 0x8420 <smcinvoke_ioctl+0x9e4>
    840c:      	mov	x0, x27
    8410:      	bl	0x8410 <smcinvoke_ioctl+0x9d4>
    8414:      	ldr	x8, [x20, #0x48]
    8418:      	cbnz	x8, 0x81dc <smcinvoke_ioctl+0x7a0>
    841c:      	b	0x8070 <smcinvoke_ioctl+0x634>
    8420:      	add	x0, x22, #0x10
    8424:      	b	0x9708 <smcinvoke_ioctl+0x1ccc>
    8428:      	mov	w8, #0x1                // =1
    842c:      	ldadd	w8, w8, [x0]
    8430:      	cbz	w8, 0x9720 <smcinvoke_ioctl+0x1ce4>
    8434:      	add	w9, w8, #0x1
    8438:      	orr	w8, w9, w8
    843c:      	tbnz	w8, #0x1f, 0x9274 <smcinvoke_ioctl+0x1838>
    8440:      	ldr	x8, [x22, #0x8]
    8444:      	cbz	x8, 0x845c <smcinvoke_ioctl+0xa20>
    8448:      	ldr	x9, [x22]
    844c:      	str	x9, [x8]
    8450:      	cbz	x9, 0x8458 <smcinvoke_ioctl+0xa1c>
    8454:      	str	x8, [x9, #0x8]
    8458:      	stp	xzr, xzr, [x22]
    845c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8460:      	add	x0, x0, #0x0
    8464:      	bl	0x8464 <smcinvoke_ioctl+0xa28>
    8468:      	mov	w8, #0x2                // =2
    846c:      	add	x13, sp, #0xd0
    8470:      	str	w8, [x24, #0x4]
    8474:      	ldr	x8, [sp, #0x58]
    8478:      	stur	xzr, [x29, #-0x50]
    847c:      	ldrh	w8, [x8, #0xc]
    8480:      	stp	xzr, xzr, [x29, #-0x48]
    8484:      	ldp	x22, x14, [x24, #0x8]
    8488:      	str	w8, [sp, #0x54]
    848c:      	ldr	w8, [x22, #0xc]
    8490:      	str	x14, [sp, #0x58]
    8494:      	ubfx	x9, x8, #4, #4
    8498:      	ubfx	x10, x8, #8, #4
    849c:      	ubfx	x11, x8, #12, #4
    84a0:      	and	x12, x8, #0xf
    84a4:      	add	x12, x9, x12
    84a8:      	add	x9, x11, x10
    84ac:      	add	x23, x9, x12
    84b0:      	mov	w9, #0x9802             // =38914
    84b4:      	lsl	x11, x23, #3
    84b8:      	movk	w9, #0xc030, lsl #16
    84bc:      	cmp	w19, w9
    84c0:      	add	x11, x11, #0x10
    84c4:      	csel	x21, xzr, x13, ne
    84c8:      	cmp	x11, x14
    84cc:      	b.hi	0x8b08 <smcinvoke_ioctl+0x10cc>
    84d0:      	ldr	w27, [sp, #0x74]
    84d4:      	cmp	w19, w9
    84d8:      	mov	w9, w23
    84dc:      	mov	w11, w27
    84e0:      	b.ne	0x85a4 <smcinvoke_ioctl+0xb68>
    84e4:      	mov	w9, w23
    84e8:      	mov	w11, w27
    84ec:      	cbz	w10, 0x85a4 <smcinvoke_ioctl+0xb68>
    84f0:      	add	x10, x22, w12, uxtw #3
    84f4:      	mov	w11, #0x9802            // =38914
    84f8:      	mov	w9, w12
    84fc:      	movk	w11, #0xc030, lsl #16
    8500:      	add	x10, x10, #0x10
    8504:      	b	0x8540 <smcinvoke_ioctl+0xb04>
    8508:      	add	x8, x21, w8, uxtw #3
    850c:      	ldr	x12, [x8, #0x110]
    8510:      	str	w13, [x12, #0x10]
    8514:      	ldr	x8, [x8, #0x110]
    8518:      	str	wzr, [x8, #0x14]
    851c:      	ldr	w8, [x22, #0xc]
    8520:      	ubfx	w12, w8, #4, #4
    8524:      	and	w13, w8, #0xf
    8528:      	ubfx	w14, w8, #8, #4
    852c:      	add	x9, x9, #0x1
    8530:      	add	w12, w12, w13
    8534:      	add	w13, w12, w14
    8538:      	cmp	x9, x13
    853c:      	b.hs	0x8598 <smcinvoke_ioctl+0xb5c>
    8540:      	ldr	w13, [x10], #0x8
    8544:      	cmp	w13, #0x1
    8548:      	b.lt	0x8520 <smcinvoke_ioctl+0xae4>
    854c:      	neg	w8, w12
    8550:      	add	x8, x9, x8
    8554:      	cmp	w8, #0x10
    8558:      	b.hs	0x95d4 <smcinvoke_ioctl+0x1b98>
    855c:      	cmp	w19, w11
    8560:      	b.eq	0x8508 <smcinvoke_ioctl+0xacc>
    8564:      	brk	#0x1
    8568:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    856c:      	add	x0, x0, #0x0
    8570:      	bl	0x8570 <smcinvoke_ioctl+0xb34>
    8574:      	ldr	w8, [sp, #0xd0]
    8578:      	cmn	w8, #0x2
    857c:      	b.gt	0x8750 <smcinvoke_ioctl+0xd14>
    8580:      	mov	w9, #-0x2               // =-2
    8584:      	ldrh	w0, [x20, #0xc]
    8588:      	sub	w1, w9, w8
    858c:      	bl	0xa860 <put_pending_cbobj_locked>
    8590:      	sxtw	x20, w0
    8594:      	b	0x8754 <smcinvoke_ioctl+0xd18>
    8598:      	ubfx	w8, w8, #12, #4
    859c:      	ldr	w11, [sp, #0x74]
    85a0:      	add	w9, w13, w8
    85a4:      	orr	w8, w11, #0x8
    85a8:      	cmp	w8, #0x18
    85ac:      	b.ne	0x8b08 <smcinvoke_ioctl+0x10cc>
    85b0:      	ldp	x8, x10, [sp, #0x88]
    85b4:      	cmn	x8, x10
    85b8:      	b.hs	0x8b08 <smcinvoke_ioctl+0x10cc>
    85bc:      	mov	w10, w11
    85c0:      	udiv	x8, x8, x10
    85c4:      	cmp	x8, w9, uxtw
    85c8:      	b.lo	0x8b08 <smcinvoke_ioctl+0x10cc>
    85cc:      	ldr	w8, [x24]
    85d0:      	ldr	w1, [sp, #0x54]
    85d4:      	mov	w3, #0x1                // =1
    85d8:      	mov	w4, wzr
    85dc:      	mov	x5, x21
    85e0:      	str	x8, [sp, #0x78]
    85e4:      	add	x8, sp, #0x60
    85e8:      	ldr	w0, [x22, #0x4]
    85ec:      	add	x2, x8, #0x20
    85f0:      	bl	0xb670 <smci_get_uhandle_pending>
    85f4:      	cbnz	w0, 0x8b08 <smcinvoke_ioctl+0x10cc>
    85f8:      	ldr	w8, [sp, #0x74]
    85fc:      	str	x21, [sp, #0x48]
    8600:      	ldr	x21, [sp, #0x80]
    8604:      	ldp	w25, w28, [x22, #0x8]
    8608:      	cmp	w8, #0x10
    860c:      	stp	w25, w28, [sp, #0x68]
    8610:      	b.ne	0x861c <smcinvoke_ioctl+0xbe0>
    8614:      	sxtw	x21, w21
    8618:      	str	x21, [sp, #0x80]
    861c:      	umull	x27, w23, w27
    8620:      	ldr	w23, [x22, #0x4]
    8624:      	nop
    8628:      	ldr	w9, [x22, #0xc]
    862c:      	tst	w9, #0xf
    8630:      	b.eq	0x8764 <smcinvoke_ioctl+0xd28>
    8634:      	mov	x28, xzr
    8638:      	add	x26, x22, #0x14
    863c:      	ldr	w8, [x26]
    8640:      	neg	w9, w27
    8644:      	and	x9, x9, #0x7
    8648:      	stur	x8, [x29, #-0x48]
    864c:      	adds	x9, x27, x9
    8650:      	ldur	w10, [x26, #-0x4]
    8654:      	csinv	x27, x9, xzr, lo
    8658:      	ldr	x9, [sp, #0x58]
    865c:      	subs	x9, x9, x10
    8660:      	b.lo	0x8d24 <smcinvoke_ioctl+0x12e8>
    8664:      	ldr	w10, [x26]
    8668:      	cmp	x9, x10
    866c:      	b.lo	0x8d24 <smcinvoke_ioctl+0x12e8>
    8670:      	ldr	x11, [sp, #0x88]
    8674:      	subs	x9, x11, x27
    8678:      	b.lo	0x8d24 <smcinvoke_ioctl+0x12e8>
    867c:      	cmp	x9, x8
    8680:      	b.lo	0x8d24 <smcinvoke_ioctl+0x12e8>
    8684:      	ldr	w8, [sp, #0x74]
    8688:      	ldr	x10, [sp, #0x90]
    868c:      	mov	w25, #-0xe              // =-14
    8690:      	mul	x9, x28, x8
    8694:      	add	x13, x10, x27
    8698:      	stur	x13, [x29, #-0x50]
    869c:      	cmn	x9, x10
    86a0:      	cset	w12, hs
    86a4:      	subs	x11, x11, x9
    86a8:      	b.lo	0x918c <smcinvoke_ioctl+0x1750>
    86ac:      	cmp	x11, x8
    86b0:      	b.lo	0x918c <smcinvoke_ioctl+0x1750>
    86b4:      	tbnz	w12, #0x0, 0x918c <smcinvoke_ioctl+0x1750>
    86b8:      	cmp	w8, #0x10
    86bc:      	add	x0, x9, x10
    86c0:      	str	xzr, [sp, #0xa0]
    86c4:      	b.eq	0x86dc <smcinvoke_ioctl+0xca0>
    86c8:      	cmp	w8, #0x18
    86cc:      	b.ne	0x9188 <smcinvoke_ioctl+0x174c>
    86d0:      	sub	x1, x29, #0x50
    86d4:      	mov	w2, #0x18               // =24
    86d8:      	b	0x86ec <smcinvoke_ioctl+0xcb0>
    86dc:      	ldp	x8, x9, [x29, #-0x50]
    86e0:      	add	x1, sp, #0x98
    86e4:      	mov	w2, #0x10               // =16
    86e8:      	stp	x8, x9, [sp, #0x98]
    86ec:      	bl	0xb848 <_copy_to_user>
    86f0:      	cbnz	x0, 0x9188 <smcinvoke_ioctl+0x174c>
    86f4:      	ldr	w21, [x26]
    86f8:      	tbnz	w21, #0x1f, 0x9184 <smcinvoke_ioctl+0x1748>
    86fc:      	ldur	w8, [x26, #-0x4]
    8700:      	ldur	x23, [x29, #-0x50]
    8704:      	mov	x1, x21
    8708:      	mov	w2, #0x1                // =1
    870c:      	add	x25, x22, x8
    8710:      	mov	x0, x25
    8714:      	bl	0x8714 <smcinvoke_ioctl+0xcd8>
    8718:      	mov	x0, x23
    871c:      	mov	x1, x25
    8720:      	mov	x2, x21
    8724:      	bl	0xb848 <_copy_to_user>
    8728:      	cbnz	x0, 0x9188 <smcinvoke_ioctl+0x174c>
    872c:      	ldr	w9, [x22, #0xc]
    8730:      	ldur	x10, [x29, #-0x48]
    8734:      	add	x28, x28, #0x1
    8738:      	add	x26, x26, #0x8
    873c:      	and	x8, x9, #0xf
    8740:      	add	x27, x10, x27
    8744:      	cmp	x28, x8
    8748:      	b.lo	0x863c <smcinvoke_ioctl+0xc00>
    874c:      	b	0x8768 <smcinvoke_ioctl+0xd2c>
    8750:      	mov	x20, xzr
    8754:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8758:      	add	x0, x0, #0x0
    875c:      	bl	0x875c <smcinvoke_ioctl+0xd20>
    8760:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    8764:      	mov	w8, wzr
    8768:      	ubfx	w10, w9, #4, #4
    876c:      	cbz	w10, 0x889c <smcinvoke_ioctl+0xe60>
    8770:      	add	x9, x22, w8, uxtw #3
    8774:      	mov	w21, w8
    8778:      	add	x23, x9, #0x14
    877c:      	neg	w8, w27
    8780:      	ldr	x11, [sp, #0x88]
    8784:      	and	x8, x8, #0x7
    8788:      	adds	x8, x27, x8
    878c:      	csinv	x26, x8, xzr, lo
    8790:      	ldr	w8, [x23], #0x8
    8794:      	subs	x9, x11, x26
    8798:      	ccmp	x9, x8, #0x0, hs
    879c:      	stur	x8, [x29, #-0x48]
    87a0:      	b.lo	0x8d24 <smcinvoke_ioctl+0x12e8>
    87a4:      	ldr	w8, [sp, #0x74]
    87a8:      	ldr	x10, [sp, #0x90]
    87ac:      	mov	w25, #-0xe              // =-14
    87b0:      	mul	x9, x21, x8
    87b4:      	add	x13, x10, x26
    87b8:      	stur	x13, [x29, #-0x50]
    87bc:      	cmn	x9, x10
    87c0:      	cset	w12, hs
    87c4:      	subs	x11, x11, x9
    87c8:      	ccmp	x11, x8, #0x0, hs
    87cc:      	b.lo	0x918c <smcinvoke_ioctl+0x1750>
    87d0:      	tbnz	w12, #0x0, 0x918c <smcinvoke_ioctl+0x1750>
    87d4:      	cmp	w8, #0x10
    87d8:      	add	x0, x9, x10
    87dc:      	str	xzr, [sp, #0xa0]
    87e0:      	b.eq	0x87f8 <smcinvoke_ioctl+0xdbc>
    87e4:      	cmp	w8, #0x18
    87e8:      	b.ne	0x9188 <smcinvoke_ioctl+0x174c>
    87ec:      	sub	x1, x29, #0x50
    87f0:      	mov	w2, #0x18               // =24
    87f4:      	b	0x8808 <smcinvoke_ioctl+0xdcc>
    87f8:      	ldp	x8, x9, [x29, #-0x50]
    87fc:      	add	x1, sp, #0x98
    8800:      	mov	w2, #0x10               // =16
    8804:      	stp	x8, x9, [sp, #0x98]
    8808:      	bl	0xb848 <_copy_to_user>
    880c:      	cbnz	x0, 0x9188 <smcinvoke_ioctl+0x174c>
    8810:      	ldr	w9, [x22, #0xc]
    8814:      	ldur	x11, [x29, #-0x48]
    8818:      	add	x21, x21, #0x1
    881c:      	ubfx	x8, x9, #4, #4
    8820:      	and	x10, x9, #0xf
    8824:      	add	x27, x11, x26
    8828:      	add	x8, x8, x10
    882c:      	cmp	x21, x8
    8830:      	b.lo	0x877c <smcinvoke_ioctl+0xd40>
    8834:      	b	0x88a0 <smcinvoke_ioctl+0xe64>
    8838:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    883c:      	add	x0, x0, #0x0
    8840:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8844:      	add	x1, x1, #0x0
    8848:      	b	0x8890 <smcinvoke_ioctl+0xe54>
    884c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8850:      	add	x0, x0, #0x0
    8854:      	b	0x8888 <smcinvoke_ioctl+0xe4c>
    8858:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    885c:      	add	x0, x0, #0x0
    8860:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8864:      	add	x1, x1, #0x0
    8868:      	b	0x8d18 <smcinvoke_ioctl+0x12dc>
    886c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8870:      	add	x0, x0, #0x0
    8874:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8878:      	add	x1, x1, #0x0
    887c:      	b	0x8d18 <smcinvoke_ioctl+0x12dc>
    8880:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8884:      	add	x0, x0, #0x0
    8888:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    888c:      	add	x1, x1, #0x0
    8890:      	bl	0x8890 <smcinvoke_ioctl+0xe54>
    8894:      	mov	x20, #-0x16             // =-22
    8898:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    889c:      	add	w8, w10, w8
    88a0:      	tst	w9, #0xf00
    88a4:      	b.eq	0x8a50 <smcinvoke_ioctl+0x1014>
    88a8:      	sub	x9, x29, #0x50
    88ac:      	add	x26, x22, #0x10
    88b0:      	mov	w28, w8
    88b4:      	add	x27, x9, #0x8
    88b8:      	mov	w9, #0x9802             // =38914
    88bc:      	movk	w9, #0xc030, lsl #16
    88c0:      	cmp	w19, w9
    88c4:      	mov	w9, #-0x1               // =-1
    88c8:      	str	w9, [sp, #0xc0]
    88cc:      	b.ne	0x88d8 <smcinvoke_ioctl+0xe9c>
    88d0:      	sub	w8, w28, w8
    88d4:      	str	w8, [sp, #0x1dc]
    88d8:      	add	x21, x26, x28, lsl #3
    88dc:      	ldr	w1, [sp, #0x54]
    88e0:      	ldr	x5, [sp, #0x48]
    88e4:      	add	x2, sp, #0xc0
    88e8:      	mov	w3, #0x1                // =1
    88ec:      	mov	w4, wzr
    88f0:      	ldr	w0, [x21]
    88f4:      	bl	0xb670 <smci_get_uhandle_pending>
    88f8:      	ldrsw	x8, [sp, #0xc0]
    88fc:      	stp	xzr, xzr, [x27]
    8900:      	stur	x8, [x29, #-0x50]
    8904:      	cbnz	w0, 0x8b08 <smcinvoke_ioctl+0x10cc>
    8908:      	ldr	w9, [sp, #0x74]
    890c:      	ldr	x11, [sp, #0x88]
    8910:      	mov	w25, #-0xe              // =-14
    8914:      	mul	x10, x28, x9
    8918:      	subs	x11, x11, x10
    891c:      	b.lo	0x918c <smcinvoke_ioctl+0x1750>
    8920:      	cmp	x11, x9
    8924:      	b.lo	0x918c <smcinvoke_ioctl+0x1750>
    8928:      	ldr	x11, [sp, #0x90]
    892c:      	cmn	x10, x11
    8930:      	b.hs	0x9188 <smcinvoke_ioctl+0x174c>
    8934:      	cmp	w9, #0x10
    8938:      	add	x0, x11, x10
    893c:      	str	xzr, [sp, #0xa0]
    8940:      	b.eq	0x8958 <smcinvoke_ioctl+0xf1c>
    8944:      	cmp	w9, #0x18
    8948:      	b.ne	0x9188 <smcinvoke_ioctl+0x174c>
    894c:      	sub	x1, x29, #0x50
    8950:      	mov	w2, #0x18               // =24
    8954:      	b	0x8968 <smcinvoke_ioctl+0xf2c>
    8958:      	add	x1, sp, #0x98
    895c:      	mov	w2, #0x10               // =16
    8960:      	str	x8, [sp, #0x98]
    8964:      	str	wzr, [sp, #0xa0]
    8968:      	bl	0xb848 <_copy_to_user>
    896c:      	cbnz	x0, 0x9188 <smcinvoke_ioctl+0x174c>
    8970:      	ldr	w21, [x21]
    8974:      	ldr	w23, [sp, #0xc0]
    8978:      	nop
    897c:      	ldr	w8, [x22, #0xc]
    8980:      	add	x28, x28, #0x1
    8984:      	ubfx	x9, x8, #4, #4
    8988:      	and	x10, x8, #0xf
    898c:      	ubfx	x11, x8, #8, #4
    8990:      	add	x8, x9, x10
    8994:      	add	x9, x8, x11
    8998:      	cmp	x28, x9
    899c:      	b.lo	0x88b8 <smcinvoke_ioctl+0xe7c>
    89a0:      	b	0x8a50 <smcinvoke_ioctl+0x1014>
    89a4:      	mrs	x8, TPIDR_EL1
    89a8:      	adrp	x9, 0x8000 <smcinvoke_ioctl+0x5c4>
    89ac:      	add	x9, x9, #0x0
    89b0:      	ldr	w8, [x8, x9]
    89b4:      	adrp	x10, 0x8000 <smcinvoke_ioctl+0x5c4>
    89b8:      	add	x10, x10, #0x0
    89bc:      	lsr	x9, x8, #3
    89c0:      	and	x9, x9, #0x1ffffff8
    89c4:      	ldr	x9, [x10, x9]
    89c8:      	lsr	x8, x9, x8
    89cc:      	tbz	w8, #0x0, 0x897c <smcinvoke_ioctl+0xf40>
    89d0:      	ldr	x9, [sp, #0x38]
    89d4:      	ldr	w8, [x9, #0x10]
    89d8:      	add	w8, w8, #0x1
    89dc:      	str	w8, [x9, #0x10]
    89e0:      	adrp	x8, 0x8000 <smcinvoke_ioctl+0x5c4>
    89e4:      	ldr	x25, [x8]
    89e8:      	cbz	x25, 0x8a28 <smcinvoke_ioctl+0xfec>
    89ec:      	ldr	x8, [x25]
    89f0:      	ldr	x0, [x25, #0x8]
    89f4:      	mov	w1, w28
    89f8:      	ldr	w3, [sp, #0x54]
    89fc:      	mov	w2, w21
    8a00:      	mov	w4, w23
    8a04:      	ldur	w16, [x8, #-0x4]
    8a08:      	movk	w17, #0x72ed
    8a0c:      	movk	w17, #0xe1c6, lsl #16
    8a10:      	cmp	w16, w17
    8a14:      	b.eq	0x8a1c <smcinvoke_ioctl+0xfe0>
    8a18:      	brk	#0x8228
    8a1c:      	blr	x8
    8a20:      	ldr	x8, [x25, #0x18]!
    8a24:      	cbnz	x8, 0x89ec <smcinvoke_ioctl+0xfb0>
    8a28:      	ldr	x9, [sp, #0x38]
    8a2c:      	ldr	x8, [x9, #0x10]
    8a30:      	subs	x8, x8, #0x1
    8a34:      	str	w8, [x9, #0x10]
    8a38:      	b.eq	0x8a48 <smcinvoke_ioctl+0x100c>
    8a3c:      	ldr	x8, [sp, #0x38]
    8a40:      	ldr	x8, [x8, #0x10]
    8a44:      	cbnz	x8, 0x897c <smcinvoke_ioctl+0xf40>
    8a48:      	bl	0x8a48 <smcinvoke_ioctl+0x100c>
    8a4c:      	b	0x897c <smcinvoke_ioctl+0xf40>
    8a50:      	mov	w21, #0x8647            // =34375
    8a54:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8a58:      	add	x0, x0, #0x0
    8a5c:      	movk	w21, #0x61c8, lsl #16
    8a60:      	bl	0x8a60 <smcinvoke_ioctl+0x1024>
    8a64:      	mov	w8, #0x9802             // =38914
    8a68:      	movk	w8, #0xc030, lsl #16
    8a6c:      	cmp	w19, w8
    8a70:      	b.eq	0x8b10 <smcinvoke_ioctl+0x10d4>
    8a74:      	ldr	w8, [x24]
    8a78:      	mul	w8, w8, w21
    8a7c:      	mov	x21, x24
    8a80:      	lsr	w8, w8, #28
    8a84:      	add	x8, x20, w8, uxtw #3
    8a88:      	ldr	x9, [x8, #0xc8]!
    8a8c:      	str	x9, [x21, #0x20]!
    8a90:      	ldp	x26, x28, [sp, #0x38]
    8a94:      	cbz	x9, 0x8a9c <smcinvoke_ioctl+0x1060>
    8a98:      	str	x21, [x9, #0x8]
    8a9c:      	add	x0, x24, #0x30
    8aa0:      	str	x21, [x8]
    8aa4:      	str	x8, [x24, #0x28]
    8aa8:      	b	0x989c <smcinvoke_ioctl+0x1e60>
    8aac:      	mov	w8, #-0x1               // =-1
    8ab0:      	ldaddl	w8, w8, [x0]
    8ab4:      	cmp	w8, #0x1
    8ab8:      	b.ne	0x98bc <smcinvoke_ioctl+0x1e80>
    8abc:      	dmb	ishld
    8ac0:      	ldr	x0, [x24, #0x8]
    8ac4:      	ldrh	w8, [x0, #0x8]
    8ac8:      	eor	w8, w8, #0xffff
    8acc:      	cbnz	w8, 0x8adc <smcinvoke_ioctl+0x10a0>
    8ad0:      	ldr	w0, [x0, #0x4]
    8ad4:      	bl	0xa6b0 <release_tzhandle_locked>
    8ad8:      	ldr	x0, [x24, #0x8]
    8adc:      	bl	0x8adc <smcinvoke_ioctl+0x10a0>
    8ae0:      	ldr	x8, [x24, #0x28]
    8ae4:      	cbz	x8, 0x8afc <smcinvoke_ioctl+0x10c0>
    8ae8:      	ldr	x9, [x21]
    8aec:      	str	x9, [x8]
    8af0:      	cbz	x9, 0x8af8 <smcinvoke_ioctl+0x10bc>
    8af4:      	str	x8, [x9, #0x8]
    8af8:      	stp	xzr, xzr, [x21]
    8afc:      	mov	x0, x24
    8b00:      	bl	0x8b00 <smcinvoke_ioctl+0x10c4>
    8b04:      	b	0x98c4 <smcinvoke_ioctl+0x1e88>
    8b08:      	mov	w25, #-0x16             // =-22
    8b0c:      	b	0x918c <smcinvoke_ioctl+0x1750>
    8b10:      	ldr	w8, [x24]
    8b14:      	mul	w8, w8, w21
    8b18:      	mov	x21, x24
    8b1c:      	lsr	w8, w8, #28
    8b20:      	add	x8, x20, w8, uxtw #3
    8b24:      	ldr	x9, [x8, #0xc8]!
    8b28:      	str	x9, [x21, #0x20]!
    8b2c:      	ldp	x26, x28, [sp, #0x38]
    8b30:      	cbz	x9, 0x8b38 <smcinvoke_ioctl+0x10fc>
    8b34:      	str	x21, [x9, #0x8]
    8b38:      	str	x21, [x8]
    8b3c:      	str	x8, [x24, #0x28]
    8b40:      	ldr	x9, [sp, #0x78]
    8b44:      	lsr	x10, x9, #32
    8b48:      	cbnz	x10, 0x8c70 <smcinvoke_ioctl+0x1234>
    8b4c:      	ldr	x10, [sp, #0x80]
    8b50:      	cmp	x10, w10, sxtw
    8b54:      	b.ne	0x8c70 <smcinvoke_ioctl+0x1234>
    8b58:      	ldp	w8, w11, [sp, #0x60]
    8b5c:      	ldr	x0, [sp, #0x30]
    8b60:      	sub	x1, x29, #0x50
    8b64:      	mov	w2, #0x30               // =48
    8b68:      	stp	w8, w9, [x29, #-0x50]
    8b6c:      	ldr	x8, [sp, #0x68]
    8b70:      	stp	w11, w10, [x29, #-0x48]
    8b74:      	ldp	w9, w10, [sp, #0x70]
    8b78:      	stur	x8, [x29, #-0x40]
    8b7c:      	stp	w9, w10, [x29, #-0x38]
    8b80:      	ldp	x8, x9, [sp, #0x88]
    8b84:      	stp	x8, x9, [x29, #-0x30]
    8b88:      	bl	0xb848 <_copy_to_user>
    8b8c:      	cbz	x0, 0x90d4 <smcinvoke_ioctl+0x1698>
    8b90:      	ldr	x8, [x24, #0x28]
    8b94:      	mov	w25, #-0xe              // =-14
    8b98:      	b	0x8c74 <smcinvoke_ioctl+0x1238>
    8b9c:      	add	x11, x24, #0x30
    8ba0:      	b	0x9a28 <smcinvoke_ioctl+0x1fec>
    8ba4:      	mov	w8, #0x1                // =1
    8ba8:      	ldadd	w8, w8, [x11]
    8bac:      	str	x11, [sp, #0x48]
    8bb0:      	cbz	w8, 0x9a44 <smcinvoke_ioctl+0x2008>
    8bb4:      	add	w9, w8, #0x1
    8bb8:      	orr	w8, w9, w8
    8bbc:      	tbnz	w8, #0x1f, 0x95cc <smcinvoke_ioctl+0x1b90>
    8bc0:      	ldr	x8, [x24, #0x28]
    8bc4:      	add	x10, x24, #0x20
    8bc8:      	cbz	x8, 0x8be0 <smcinvoke_ioctl+0x11a4>
    8bcc:      	ldr	x9, [x10]
    8bd0:      	str	x9, [x8]
    8bd4:      	cbz	x9, 0x8bdc <smcinvoke_ioctl+0x11a0>
    8bd8:      	str	x8, [x9, #0x8]
    8bdc:      	stp	xzr, xzr, [x10]
    8be0:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8be4:      	add	x0, x0, #0x0
    8be8:      	str	x10, [sp, #0x20]
    8bec:      	bl	0x8bec <smcinvoke_ioctl+0x11b0>
    8bf0:      	ldr	x23, [x24, #0x18]
    8bf4:      	stur	wzr, [x29, #-0x18]
    8bf8:      	add	x8, sp, #0xb0
    8bfc:      	stp	xzr, xzr, [x29, #-0x28]
    8c00:      	stp	xzr, xzr, [x29, #-0x38]
    8c04:      	stp	xzr, xzr, [x29, #-0x48]
    8c08:      	stur	xzr, [x29, #-0x50]
    8c0c:      	ldr	x22, [x24, #0x8]
    8c10:      	ldr	w9, [x22, #0xc]
    8c14:      	stp	x8, x8, [sp, #0xb0]
    8c18:      	ldr	w8, [x22, #0x4]
    8c1c:      	str	w9, [sp, #0x2c]
    8c20:      	mov	w9, #0x7fffffff         // =2147483647
    8c24:      	and	w8, w8, #0x8000ffff
    8c28:      	add	w8, w8, w9
    8c2c:      	cmp	w8, #0x2
    8c30:      	b.lo	0x8c54 <smcinvoke_ioctl+0x1218>
    8c34:      	adrp	x21, 0x8000 <smcinvoke_ioctl+0x5c4>
    8c38:      	add	x21, x21, #0x0
    8c3c:      	mov	x0, x21
    8c40:      	bl	0x8c40 <smcinvoke_ioctl+0x1204>
    8c44:      	ldr	w0, [x22, #0x4]
    8c48:      	bl	0xa6b0 <release_tzhandle_locked>
    8c4c:      	mov	x0, x21
    8c50:      	bl	0x8c50 <smcinvoke_ioctl+0x1214>
    8c54:      	ldr	w8, [sp, #0x64]
    8c58:      	str	w8, [x22]
    8c5c:      	cbz	w8, 0x8d60 <smcinvoke_ioctl+0x1324>
    8c60:      	mov	w26, wzr
    8c64:      	str	wzr, [sp, #0x54]
    8c68:      	mov	w25, wzr
    8c6c:      	b	0x9294 <smcinvoke_ioctl+0x1858>
    8c70:      	mov	w25, #-0x4b             // =-75
    8c74:      	cbz	x8, 0x8c8c <smcinvoke_ioctl+0x1250>
    8c78:      	ldr	x9, [x21]
    8c7c:      	str	x9, [x8]
    8c80:      	cbz	x9, 0x8c88 <smcinvoke_ioctl+0x124c>
    8c84:      	str	x8, [x9, #0x8]
    8c88:      	stp	xzr, xzr, [x21]
    8c8c:      	ldr	x8, [x24, #0x8]
    8c90:      	mov	w9, #-0x60              // =-96
    8c94:      	mov	w10, #0x3               // =3
    8c98:      	mov	w22, wzr
    8c9c:      	str	w9, [x8]
    8ca0:      	str	w10, [x24, #0x4]
    8ca4:      	add	x0, x24, #0x30
    8ca8:      	b	0x98e0 <smcinvoke_ioctl+0x1ea4>
    8cac:      	mov	w8, #-0x1               // =-1
    8cb0:      	ldaddl	w8, w8, [x0]
    8cb4:      	cmp	w8, #0x1
    8cb8:      	b.ne	0x9900 <smcinvoke_ioctl+0x1ec4>
    8cbc:      	dmb	ishld
    8cc0:      	ldr	x0, [x24, #0x8]
    8cc4:      	ldrh	w8, [x0, #0x8]
    8cc8:      	eor	w8, w8, #0xffff
    8ccc:      	cbnz	w8, 0x8cdc <smcinvoke_ioctl+0x12a0>
    8cd0:      	ldr	w0, [x0, #0x4]
    8cd4:      	bl	0xa6b0 <release_tzhandle_locked>
    8cd8:      	ldr	x0, [x24, #0x8]
    8cdc:      	bl	0x8cdc <smcinvoke_ioctl+0x12a0>
    8ce0:      	ldr	x8, [x24, #0x28]
    8ce4:      	cbz	x8, 0x8cfc <smcinvoke_ioctl+0x12c0>
    8ce8:      	ldr	x9, [x21]
    8cec:      	str	x9, [x8]
    8cf0:      	cbz	x9, 0x8cf8 <smcinvoke_ioctl+0x12bc>
    8cf4:      	str	x8, [x9, #0x8]
    8cf8:      	stp	xzr, xzr, [x21]
    8cfc:      	mov	x0, x24
    8d00:      	bl	0x8d00 <smcinvoke_ioctl+0x12c4>
    8d04:      	b	0x9908 <smcinvoke_ioctl+0x1ecc>
    8d08:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d0c:      	add	x0, x0, #0x0
    8d10:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d14:      	add	x1, x1, #0x0
    8d18:      	bl	0x8d18 <smcinvoke_ioctl+0x12dc>
    8d1c:      	mov	x20, #-0xe              // =-14
    8d20:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    8d24:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d28:      	add	x1, x1, #0x0
    8d2c:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d30:      	add	x0, x0, #0x0
    8d34:      	mov	x2, x1
    8d38:      	bl	0x8d38 <smcinvoke_ioctl+0x12fc>
    8d3c:      	mov	w25, #-0x16             // =-22
    8d40:      	b	0x918c <smcinvoke_ioctl+0x1750>
    8d44:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d48:      	add	x0, x0, #0x0
    8d4c:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8d50:      	add	x1, x1, #0x0
    8d54:      	bl	0x8d54 <smcinvoke_ioctl+0x1318>
    8d58:      	mov	x20, #-0x1              // =-1
    8d5c:      	b	0x9b5c <smcinvoke_ioctl+0x2120>
    8d60:      	ldr	w8, [x22, #0xc]
    8d64:      	str	x23, [sp, #0x18]
    8d68:      	and	x9, x8, #0xf
    8d6c:      	cbz	w9, 0x8dd8 <smcinvoke_ioctl+0x139c>
    8d70:      	mov	w13, wzr
    8d74:      	mov	w26, wzr
    8d78:      	add	x10, x22, #0x14
    8d7c:      	mov	x11, x9
    8d80:      	b	0x8d90 <smcinvoke_ioctl+0x1354>
    8d84:      	subs	x11, x11, #0x1
    8d88:      	add	x10, x10, #0x8
    8d8c:      	b.eq	0x8de0 <smcinvoke_ioctl+0x13a4>
    8d90:      	ldur	w12, [x10, #-0x4]
    8d94:      	cmp	w12, w26
    8d98:      	b.ls	0x8d84 <smcinvoke_ioctl+0x1348>
    8d9c:      	ldr	w13, [x10]
    8da0:      	mov	w26, w12
    8da4:      	b	0x8d84 <smcinvoke_ioctl+0x1348>
    8da8:      	mov	w25, w0
    8dac:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8db0:      	add	x0, x0, #0x0
    8db4:      	bl	0x8db4 <smcinvoke_ioctl+0x1378>
    8db8:      	b	0x9aa8 <smcinvoke_ioctl+0x206c>
    8dbc:      	ldr	x2, [sp, #0x78]
    8dc0:      	adrp	x0, 0x8000 <smcinvoke_ioctl+0x5c4>
    8dc4:      	add	x0, x0, #0x0
    8dc8:      	adrp	x1, 0x8000 <smcinvoke_ioctl+0x5c4>
    8dcc:      	add	x1, x1, #0x0
    8dd0:      	bl	0x8dd0 <smcinvoke_ioctl+0x1394>
    8dd4:      	b	0x8054 <smcinvoke_ioctl+0x618>
    8dd8:      	mov	w26, wzr
    8ddc:      	mov	w13, wzr
    8de0:      	ubfx	w10, w8, #4, #4
    8de4:      	str	w13, [sp, #0x54]
    8de8:      	cbz	w10, 0x8ef4 <smcinvoke_ioctl+0x14b8>
    8dec:      	add	x8, x22, w9, uxtw #3
    8df0:      	mov	w27, w9
    8df4:      	add	x28, x8, #0x14
    8df8:      	b	0x8e1c <smcinvoke_ioctl+0x13e0>
    8dfc:      	ldr	w8, [x22, #0xc]
    8e00:      	add	x27, x27, #0x1
    8e04:      	add	x28, x28, #0x8
    8e08:      	ubfx	x9, x8, #4, #4
    8e0c:      	and	x10, x8, #0xf
    8e10:      	add	x9, x9, x10
    8e14:      	cmp	x27, x9
    8e18:      	b.hs	0x9170 <smcinvoke_ioctl+0x1734>
    8e1c:      	ldr	w8, [sp, #0x74]
    8e20:      	ldr	x10, [sp, #0x88]
    8e24:      	stp	xzr, xzr, [sp, #0xa0]
    8e28:      	str	xzr, [sp, #0x98]
    8e2c:      	mul	x9, x27, x8
    8e30:      	subs	x10, x10, x9
    8e34:      	ccmp	x10, x8, #0x0, hs
    8e38:      	b.lo	0x928c <smcinvoke_ioctl+0x1850>
    8e3c:      	ldr	x10, [sp, #0x90]
    8e40:      	cmn	x9, x10
    8e44:      	b.hs	0x928c <smcinvoke_ioctl+0x1850>
    8e48:      	cmp	w8, #0x10
    8e4c:      	add	x1, x10, x9
    8e50:      	stp	xzr, xzr, [sp, #0xc0]
    8e54:      	b.eq	0x8e74 <smcinvoke_ioctl+0x1438>
    8e58:      	cmp	w8, #0x18
    8e5c:      	b.ne	0x928c <smcinvoke_ioctl+0x1850>
    8e60:      	add	x0, sp, #0x98
    8e64:      	mov	w2, #0x18               // =24
    8e68:      	bl	0xa080 <_copy_from_user>
    8e6c:      	cbz	x0, 0x8e90 <smcinvoke_ioctl+0x1454>
    8e70:      	b	0x928c <smcinvoke_ioctl+0x1850>
    8e74:      	add	x0, sp, #0xc0
    8e78:      	mov	w2, #0x10               // =16
    8e7c:      	bl	0xa080 <_copy_from_user>
    8e80:      	cbnz	x0, 0x928c <smcinvoke_ioctl+0x1850>
    8e84:      	ldp	x8, x9, [sp, #0xc0]
    8e88:      	stp	x9, xzr, [sp, #0xa0]
    8e8c:      	str	x8, [sp, #0x98]
    8e90:      	ldr	x21, [sp, #0xa0]
    8e94:      	ldr	w8, [x28]
    8e98:      	cmp	x21, x8
    8e9c:      	b.hi	0x9164 <smcinvoke_ioctl+0x1728>
    8ea0:      	lsr	x8, x21, #31
    8ea4:      	cbnz	x8, 0x9288 <smcinvoke_ioctl+0x184c>
    8ea8:      	ldur	w8, [x28, #-0x4]
    8eac:      	ldr	x23, [sp, #0x98]
    8eb0:      	mov	x1, x21
    8eb4:      	mov	w2, wzr
    8eb8:      	add	x25, x22, x8
    8ebc:      	mov	x0, x25
    8ec0:      	bl	0x8ec0 <smcinvoke_ioctl+0x1484>
    8ec4:      	mov	x0, x25
    8ec8:      	mov	x1, x23
    8ecc:      	mov	x2, x21
    8ed0:      	bl	0xa080 <_copy_from_user>
    8ed4:      	cbnz	x0, 0x928c <smcinvoke_ioctl+0x1850>
    8ed8:      	ldur	w8, [x28, #-0x4]
    8edc:      	cmp	w8, w26
    8ee0:      	b.ls	0x8dfc <smcinvoke_ioctl+0x13c0>
    8ee4:      	ldr	w9, [x28]
    8ee8:      	mov	w26, w8
    8eec:      	str	w9, [sp, #0x54]
    8ef0:      	b	0x8dfc <smcinvoke_ioctl+0x13c0>
    8ef4:      	add	w9, w10, w9
    8ef8:      	tst	w8, #0xf000
    8efc:      	b.eq	0x917c <smcinvoke_ioctl+0x1740>
    8f00:      	ubfx	w8, w8, #8, #4
    8f04:      	add	x10, x22, #0x10
    8f08:      	str	x10, [sp, #0x10]
    8f0c:      	mov	w10, #0xf               // =15
    8f10:      	add	w11, w8, w9
    8f14:      	add	x27, x8, w9, uxtw
    8f18:      	cmp	w11, #0xf
    8f1c:      	csel	w8, w11, w10, hi
    8f20:      	str	x8, [sp, #0x8]
    8f24:      	ldr	w8, [sp, #0x74]
    8f28:      	ldr	x10, [sp, #0x88]
    8f2c:      	stp	xzr, xzr, [sp, #0xa0]
    8f30:      	str	xzr, [sp, #0x98]
    8f34:      	mul	x9, x27, x8
    8f38:      	subs	x10, x10, x9
    8f3c:      	ccmp	x10, x8, #0x0, hs
    8f40:      	b.lo	0x9290 <smcinvoke_ioctl+0x1854>
    8f44:      	ldr	x10, [sp, #0x90]
    8f48:      	cmn	x9, x10
    8f4c:      	b.hs	0x9290 <smcinvoke_ioctl+0x1854>
    8f50:      	cmp	w8, #0x10
    8f54:      	add	x1, x10, x9
    8f58:      	stp	xzr, xzr, [sp, #0xc0]
    8f5c:      	b.eq	0x8f80 <smcinvoke_ioctl+0x1544>
    8f60:      	cmp	w8, #0x18
    8f64:      	b.ne	0x9290 <smcinvoke_ioctl+0x1854>
    8f68:      	add	x0, sp, #0x98
    8f6c:      	mov	w2, #0x18               // =24
    8f70:      	bl	0xa080 <_copy_from_user>
    8f74:      	cbnz	x0, 0x9290 <smcinvoke_ioctl+0x1854>
    8f78:      	ldp	x0, x1, [sp, #0x98]
    8f7c:      	b	0x8fa0 <smcinvoke_ioctl+0x1564>
    8f80:      	add	x0, sp, #0xc0
    8f84:      	mov	w2, #0x10               // =16
    8f88:      	bl	0xa080 <_copy_from_user>
    8f8c:      	cbnz	x0, 0x9290 <smcinvoke_ioctl+0x1854>
    8f90:      	ldr	x0, [sp, #0xc0]
    8f94:      	ldrsw	x1, [sp, #0xc8]
    8f98:      	str	x0, [sp, #0x98]
    8f9c:      	stp	x1, xzr, [sp, #0xa0]
    8fa0:      	lsl	x8, x27, #3
    8fa4:      	ldr	x9, [sp, #0x18]
    8fa8:      	add	x4, sp, #0xb0
    8fac:      	add	x2, x9, x8
    8fb0:      	ldr	x9, [sp, #0x10]
    8fb4:      	add	x21, x9, x8
    8fb8:      	mov	x3, x21
    8fbc:      	bl	0xa1a0 <get_tzhandle_from_uhandle>
    8fc0:      	cbnz	w0, 0x9264 <smcinvoke_ioctl+0x1828>
    8fc4:      	ldr	x8, [sp, #0x8]
    8fc8:      	cmp	x27, x8
    8fcc:      	b.eq	0x95d4 <smcinvoke_ioctl+0x1b98>
    8fd0:      	lsl	x8, x27, #2
    8fd4:      	cmp	x8, #0x3b
    8fd8:      	b.hi	0x8564 <smcinvoke_ioctl+0xb28>
    8fdc:      	b.hi	0x8564 <smcinvoke_ioctl+0xb28>
    8fe0:      	ldr	w21, [x21]
    8fe4:      	ldr	w23, [sp, #0x98]
    8fe8:      	sub	x8, x29, #0x50
    8fec:      	ldr	w25, [sp, #0xa0]
    8ff0:      	str	w21, [x8, x27, lsl #2]
    8ff4:      	nop
    8ff8:      	ldr	w8, [x22, #0xc]
    8ffc:      	add	x27, x27, #0x1
    9000:      	ubfx	x9, x8, #4, #4
    9004:      	ubfx	x10, x8, #8, #4
    9008:      	ubfx	x11, x8, #12, #4
    900c:      	and	x8, x8, #0xf
    9010:      	add	x8, x9, x8
    9014:      	add	x9, x10, x11
    9018:      	add	x8, x8, x9
    901c:      	cmp	x27, x8
    9020:      	b.lo	0x8f24 <smcinvoke_ioctl+0x14e8>
    9024:      	b	0x917c <smcinvoke_ioctl+0x1740>
    9028:      	mrs	x8, TPIDR_EL1
    902c:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9030:      	add	x9, x9, #0x0
    9034:      	ldr	w8, [x8, x9]
    9038:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    903c:      	add	x10, x10, #0x0
    9040:      	lsr	x9, x8, #3
    9044:      	and	x9, x9, #0x1ffffff8
    9048:      	ldr	x9, [x10, x9]
    904c:      	lsr	x8, x9, x8
    9050:      	tbz	w8, #0x0, 0x8ff8 <smcinvoke_ioctl+0x15bc>
    9054:      	ldr	x9, [sp, #0x38]
    9058:      	ldr	w8, [x9, #0x10]
    905c:      	add	w8, w8, #0x1
    9060:      	str	w8, [x9, #0x10]
    9064:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9068:      	ldr	x28, [x8]
    906c:      	cbz	x28, 0x90ac <smcinvoke_ioctl+0x1670>
    9070:      	ldr	x8, [x28]
    9074:      	ldr	x0, [x28, #0x8]
    9078:      	mov	w1, w27
    907c:      	mov	w2, w23
    9080:      	mov	w3, w25
    9084:      	mov	w4, w21
    9088:      	ldur	w16, [x8, #-0x4]
    908c:      	movk	w17, #0x3c23
    9090:      	movk	w17, #0x6343, lsl #16
    9094:      	cmp	w16, w17
    9098:      	b.eq	0x90a0 <smcinvoke_ioctl+0x1664>
    909c:      	brk	#0x8228
    90a0:      	blr	x8
    90a4:      	ldr	x8, [x28, #0x18]!
    90a8:      	cbnz	x8, 0x9070 <smcinvoke_ioctl+0x1634>
    90ac:      	ldp	x9, x28, [sp, #0x38]
    90b0:      	ldr	x8, [x9, #0x10]
    90b4:      	subs	x8, x8, #0x1
    90b8:      	str	w8, [x9, #0x10]
    90bc:      	b.eq	0x90cc <smcinvoke_ioctl+0x1690>
    90c0:      	ldr	x8, [sp, #0x38]
    90c4:      	ldr	x8, [x8, #0x10]
    90c8:      	cbnz	x8, 0x8ff8 <smcinvoke_ioctl+0x15bc>
    90cc:      	bl	0x90cc <smcinvoke_ioctl+0x1690>
    90d0:      	b	0x8ff8 <smcinvoke_ioctl+0x15bc>
    90d4:      	ldr	w8, [sp, #0xd0]
    90d8:      	cbz	w8, 0x9110 <smcinvoke_ioctl+0x16d4>
    90dc:      	mov	x22, xzr
    90e0:      	add	x23, sp, #0xd0
    90e4:      	cmp	x22, #0x10
    90e8:      	b.eq	0x95d4 <smcinvoke_ioctl+0x1b98>
    90ec:      	add	x8, x23, x22, lsl #2
    90f0:      	add	x9, x23, x22, lsl #3
    90f4:      	ldr	w0, [x8, #0x8]
    90f8:      	ldr	x1, [x9, #0x48]
    90fc:      	bl	0x90fc <smcinvoke_ioctl+0x16c0>
    9100:      	ldr	w8, [sp, #0xd0]
    9104:      	add	x22, x22, #0x1
    9108:      	cmp	x22, x8
    910c:      	b.lo	0x90e4 <smcinvoke_ioctl+0x16a8>
    9110:      	ldr	w8, [sp, #0x1d8]
    9114:      	str	xzr, [sp, #0xd0]
    9118:      	cbz	w8, 0x9154 <smcinvoke_ioctl+0x1718>
    911c:      	add	x8, sp, #0xd0
    9120:      	mov	x22, xzr
    9124:      	add	x23, x8, #0x110
    9128:      	cmp	x22, #0x10
    912c:      	b.eq	0x95d4 <smcinvoke_ioctl+0x1b98>
    9130:      	b.eq	0x8564 <smcinvoke_ioctl+0xb28>
    9134:      	lsl	x25, x22, #3
    9138:      	ldr	x0, [x23, x25]
    913c:      	bl	0x69d8 <smci_owner_queue>
    9140:      	ldr	w8, [sp, #0x1d8]
    9144:      	add	x22, x22, #0x1
    9148:      	str	xzr, [x23, x25]
    914c:      	cmp	x22, x8
    9150:      	b.lo	0x9128 <smcinvoke_ioctl+0x16ec>
    9154:      	mov	w25, wzr
    9158:      	mov	w22, #0x1               // =1
    915c:      	str	wzr, [sp, #0x1d8]
    9160:      	b	0x8ca4 <smcinvoke_ioctl+0x1268>
    9164:      	ldr	x28, [sp, #0x40]
    9168:      	mov	w25, #-0x16             // =-22
    916c:      	b	0x9294 <smcinvoke_ioctl+0x1858>
    9170:      	ldr	x28, [sp, #0x40]
    9174:      	tst	w8, #0xf000
    9178:      	b.ne	0x8f00 <smcinvoke_ioctl+0x14c4>
    917c:      	mov	w25, wzr
    9180:      	b	0x9294 <smcinvoke_ioctl+0x1858>
    9184:      	brk	#0x800
    9188:      	mov	w25, #-0xe              // =-14
    918c:      	add	x0, sp, #0xd0
    9190:      	mov	w1, wzr
    9194:      	bl	0x9f6c <smci_pending_finish>
    9198:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    919c:      	add	x0, x0, #0x0
    91a0:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    91a4:      	add	x1, x1, #0x0
    91a8:      	bl	0x91a8 <smcinvoke_ioctl+0x176c>
    91ac:      	ldr	x8, [x24, #0x8]
    91b0:      	mov	w9, #-0x60              // =-96
    91b4:      	mov	w10, #0x3               // =3
    91b8:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    91bc:      	add	x0, x0, #0x0
    91c0:      	str	w9, [x8]
    91c4:      	str	w10, [x24, #0x4]
    91c8:      	bl	0x91c8 <smcinvoke_ioctl+0x178c>
    91cc:      	add	x0, x24, #0x30
    91d0:      	b	0x9880 <smcinvoke_ioctl+0x1e44>
    91d4:      	mov	w8, #-0x1               // =-1
    91d8:      	ldaddl	w8, w8, [x0]
    91dc:      	ldr	x28, [sp, #0x40]
    91e0:      	cmp	w8, #0x1
    91e4:      	b.ne	0x9238 <smcinvoke_ioctl+0x17fc>
    91e8:      	dmb	ishld
    91ec:      	ldr	x0, [x24, #0x8]
    91f0:      	ldrh	w8, [x0, #0x8]
    91f4:      	eor	w8, w8, #0xffff
    91f8:      	cbnz	w8, 0x9208 <smcinvoke_ioctl+0x17cc>
    91fc:      	ldr	w0, [x0, #0x4]
    9200:      	bl	0xa6b0 <release_tzhandle_locked>
    9204:      	ldr	x0, [x24, #0x8]
    9208:      	bl	0x9208 <smcinvoke_ioctl+0x17cc>
    920c:      	ldr	x8, [x24, #0x28]
    9210:      	cbz	x8, 0x922c <smcinvoke_ioctl+0x17f0>
    9214:      	add	x9, x24, #0x20
    9218:      	ldr	x10, [x9]
    921c:      	str	x10, [x8]
    9220:      	cbz	x10, 0x9228 <smcinvoke_ioctl+0x17ec>
    9224:      	str	x8, [x10, #0x8]
    9228:      	stp	xzr, xzr, [x9]
    922c:      	mov	x0, x24
    9230:      	bl	0x9230 <smcinvoke_ioctl+0x17f4>
    9234:      	b	0x9240 <smcinvoke_ioctl+0x1804>
    9238:      	cmp	w8, #0x0
    923c:      	b.le	0x927c <smcinvoke_ioctl+0x1840>
    9240:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9244:      	add	x0, x0, #0x0
    9248:      	bl	0x9248 <smcinvoke_ioctl+0x180c>
    924c:      	add	x0, x20, #0x28
    9250:      	mov	w1, #0x1                // =1
    9254:      	mov	w2, #0x1                // =1
    9258:      	mov	x3, xzr
    925c:      	bl	0x925c <smcinvoke_ioctl+0x1820>
    9260:      	b	0x9aa8 <smcinvoke_ioctl+0x206c>
    9264:      	mov	w25, w0
    9268:      	b	0x9294 <smcinvoke_ioctl+0x1858>
    926c:      	mov	w1, #0x1                // =1
    9270:      	b	0x9694 <smcinvoke_ioctl+0x1c58>
    9274:      	mov	w1, #0x1                // =1
    9278:      	b	0x9724 <smcinvoke_ioctl+0x1ce8>
    927c:      	mov	w1, #0x3                // =3
    9280:      	bl	0x9280 <smcinvoke_ioctl+0x1844>
    9284:      	b	0x9240 <smcinvoke_ioctl+0x1804>
    9288:      	brk	#0x800
    928c:      	ldr	x28, [sp, #0x40]
    9290:      	mov	w25, #-0xe              // =-14
    9294:      	ldr	w8, [x22, #0xc]
    9298:      	tst	w8, #0xf00
    929c:      	b.eq	0x9314 <smcinvoke_ioctl+0x18d8>
    92a0:      	ubfx	w9, w8, #4, #4
    92a4:      	and	w10, w8, #0xf
    92a8:      	adrp	x21, 0x9000 <smcinvoke_ioctl+0x15c4>
    92ac:      	add	x21, x21, #0x0
    92b0:      	add	w23, w9, w10
    92b4:      	add	x9, x22, w23, uxtw #3
    92b8:      	add	x27, x9, #0x10
    92bc:      	b	0x92e4 <smcinvoke_ioctl+0x18a8>
    92c0:      	ubfx	w9, w8, #4, #4
    92c4:      	and	w10, w8, #0xf
    92c8:      	ubfx	w11, w8, #8, #4
    92cc:      	add	x23, x23, #0x1
    92d0:      	add	x27, x27, #0x8
    92d4:      	add	w9, w9, w10
    92d8:      	add	w9, w9, w11
    92dc:      	cmp	x23, x9
    92e0:      	b.hs	0x9314 <smcinvoke_ioctl+0x18d8>
    92e4:      	ldr	w9, [x27]
    92e8:      	tbz	w9, #0x1f, 0x92c0 <smcinvoke_ioctl+0x1884>
    92ec:      	and	w9, w9, #0xfff0
    92f0:      	cbz	w9, 0x92c0 <smcinvoke_ioctl+0x1884>
    92f4:      	mov	x0, x21
    92f8:      	bl	0x92f8 <smcinvoke_ioctl+0x18bc>
    92fc:      	ldr	w0, [x27]
    9300:      	bl	0xa6b0 <release_tzhandle_locked>
    9304:      	mov	x0, x21
    9308:      	bl	0x9308 <smcinvoke_ioctl+0x18cc>
    930c:      	ldr	w8, [x22, #0xc]
    9310:      	b	0x92c0 <smcinvoke_ioctl+0x1884>
    9314:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9318:      	ldrb	w8, [x8]
    931c:      	cmp	w8, #0x1
    9320:      	b.ne	0x9414 <smcinvoke_ioctl+0x19d8>
    9324:      	ldr	w11, [sp, #0x2c]
    9328:      	cmp	w26, #0x0
    932c:      	ubfx	w8, w11, #4, #4
    9330:      	ubfx	w9, w11, #8, #4
    9334:      	ubfx	w10, w11, #12, #4
    9338:      	and	w11, w11, #0xf
    933c:      	add	w8, w8, w11
    9340:      	add	w9, w9, w10
    9344:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9348:      	add	w8, w8, w9
    934c:      	ldr	w9, [sp, #0x54]
    9350:      	ldr	x10, [x10]
    9354:      	lsl	w8, w8, #3
    9358:      	add	w9, w9, w26
    935c:      	add	w8, w8, #0x10
    9360:      	csel	w8, w8, w9, eq
    9364:      	neg	w9, w8
    9368:      	and	w9, w9, #0x7
    936c:      	add	w8, w9, w8
    9370:      	subs	x21, x10, x8
    9374:      	b.lo	0x9538 <smcinvoke_ioctl+0x1afc>
    9378:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    937c:      	add	x0, x0, #0x0
    9380:      	add	x23, x22, x8
    9384:      	bl	0x9384 <smcinvoke_ioctl+0x1948>
    9388:      	add	x2, sp, #0xb0
    938c:      	mov	x0, x23
    9390:      	mov	x1, x21
    9394:      	add	x21, sp, #0xb0
    9398:      	bl	0xa528 <add_mem_obj_info_to_async_side_channel_locked>
    939c:      	ldr	x9, [sp, #0xb0]
    93a0:      	cmp	x9, x21
    93a4:      	b.eq	0x9408 <smcinvoke_ioctl+0x19cc>
    93a8:      	mov	x22, #0x100             // =256
    93ac:      	movk	x22, #0xdead, lsl #48
    93b0:      	ldp	x23, x8, [x9]
    93b4:      	mov	x10, x9
    93b8:      	str	xzr, [x10, #-0x8]!
    93bc:      	ldr	x11, [x8]
    93c0:      	cmp	x11, x9
    93c4:      	b.ne	0x93fc <smcinvoke_ioctl+0x19c0>
    93c8:      	ldr	x11, [x23, #0x8]
    93cc:      	cmp	x11, x9
    93d0:      	b.ne	0x93fc <smcinvoke_ioctl+0x19c0>
    93d4:      	str	x8, [x23, #0x8]
    93d8:      	str	x23, [x8]
    93dc:      	add	x8, x22, #0x22
    93e0:      	mov	x0, x10
    93e4:      	stp	x22, x8, [x9]
    93e8:      	bl	0x93e8 <smcinvoke_ioctl+0x19ac>
    93ec:      	cmp	x23, x21
    93f0:      	mov	x9, x23
    93f4:      	b.ne	0x93b0 <smcinvoke_ioctl+0x1974>
    93f8:      	b	0x9408 <smcinvoke_ioctl+0x19cc>
    93fc:      	mov	x0, x9
    9400:      	bl	0x9400 <smcinvoke_ioctl+0x19c4>
    9404:      	b	0x93dc <smcinvoke_ioctl+0x19a0>
    9408:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    940c:      	add	x0, x0, #0x0
    9410:      	bl	0x9410 <smcinvoke_ioctl+0x19d4>
    9414:      	cbz	w25, 0x9550 <smcinvoke_ioctl+0x1b14>
    9418:      	adrp	x27, 0x9000 <smcinvoke_ioctl+0x15c4>
    941c:      	add	x27, x27, #0x0
    9420:      	mov	x0, x27
    9424:      	bl	0x9424 <smcinvoke_ioctl+0x19e8>
    9428:      	ldur	w0, [x29, #-0x50]
    942c:      	bl	0xa6b0 <release_tzhandle_locked>
    9430:      	ldur	w0, [x29, #-0x4c]
    9434:      	bl	0xa6b0 <release_tzhandle_locked>
    9438:      	ldur	w0, [x29, #-0x48]
    943c:      	bl	0xa6b0 <release_tzhandle_locked>
    9440:      	ldur	w0, [x29, #-0x44]
    9444:      	bl	0xa6b0 <release_tzhandle_locked>
    9448:      	ldur	w0, [x29, #-0x40]
    944c:      	bl	0xa6b0 <release_tzhandle_locked>
    9450:      	ldur	w0, [x29, #-0x3c]
    9454:      	bl	0xa6b0 <release_tzhandle_locked>
    9458:      	ldur	w0, [x29, #-0x38]
    945c:      	bl	0xa6b0 <release_tzhandle_locked>
    9460:      	ldur	w0, [x29, #-0x34]
    9464:      	bl	0xa6b0 <release_tzhandle_locked>
    9468:      	ldur	w0, [x29, #-0x30]
    946c:      	bl	0xa6b0 <release_tzhandle_locked>
    9470:      	ldur	w0, [x29, #-0x2c]
    9474:      	bl	0xa6b0 <release_tzhandle_locked>
    9478:      	ldur	w0, [x29, #-0x28]
    947c:      	bl	0xa6b0 <release_tzhandle_locked>
    9480:      	ldur	w0, [x29, #-0x24]
    9484:      	bl	0xa6b0 <release_tzhandle_locked>
    9488:      	ldur	w0, [x29, #-0x20]
    948c:      	bl	0xa6b0 <release_tzhandle_locked>
    9490:      	ldur	w0, [x29, #-0x1c]
    9494:      	bl	0xa6b0 <release_tzhandle_locked>
    9498:      	ldur	w0, [x29, #-0x18]
    949c:      	bl	0xa6b0 <release_tzhandle_locked>
    94a0:      	mov	x0, x27
    94a4:      	bl	0x94a4 <smcinvoke_ioctl+0x1a68>
    94a8:      	ldr	x8, [x24, #0x8]
    94ac:      	ldr	x21, [sp, #0x48]
    94b0:      	ldr	w9, [x8]
    94b4:      	cbnz	w9, 0x94c0 <smcinvoke_ioctl+0x1a84>
    94b8:      	mov	w9, #-0x60              // =-96
    94bc:      	str	w9, [x8]
    94c0:      	mov	w8, #0x3                // =3
    94c4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    94c8:      	add	x0, x0, #0x0
    94cc:      	str	w8, [x24, #0x4]
    94d0:      	bl	0x94d0 <smcinvoke_ioctl+0x1a94>
    94d4:      	b	0x9a54 <smcinvoke_ioctl+0x2018>
    94d8:      	mov	w8, #-0x1               // =-1
    94dc:      	ldaddl	w8, w8, [x21]
    94e0:      	cmp	w8, #0x1
    94e4:      	b.ne	0x9a74 <smcinvoke_ioctl+0x2038>
    94e8:      	dmb	ishld
    94ec:      	ldr	x0, [x24, #0x8]
    94f0:      	ldrh	w8, [x0, #0x8]
    94f4:      	eor	w8, w8, #0xffff
    94f8:      	cbnz	w8, 0x9508 <smcinvoke_ioctl+0x1acc>
    94fc:      	ldr	w0, [x0, #0x4]
    9500:      	bl	0xa6b0 <release_tzhandle_locked>
    9504:      	ldr	x0, [x24, #0x8]
    9508:      	bl	0x9508 <smcinvoke_ioctl+0x1acc>
    950c:      	ldr	x8, [x24, #0x28]
    9510:      	cbz	x8, 0x952c <smcinvoke_ioctl+0x1af0>
    9514:      	ldr	x10, [sp, #0x20]
    9518:      	ldr	x9, [x10]
    951c:      	str	x9, [x8]
    9520:      	cbz	x9, 0x9528 <smcinvoke_ioctl+0x1aec>
    9524:      	str	x8, [x9, #0x8]
    9528:      	stp	xzr, xzr, [x10]
    952c:      	mov	x0, x24
    9530:      	bl	0x9530 <smcinvoke_ioctl+0x1af4>
    9534:      	b	0x9a7c <smcinvoke_ioctl+0x2040>
    9538:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    953c:      	add	x0, x0, #0x0
    9540:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9544:      	add	x1, x1, #0x0
    9548:      	bl	0x9548 <smcinvoke_ioctl+0x1b0c>
    954c:      	cbnz	w25, 0x9418 <smcinvoke_ioctl+0x19dc>
    9550:      	mov	w8, #0x3                // =3
    9554:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9558:      	add	x0, x0, #0x0
    955c:      	str	w8, [x24, #0x4]
    9560:      	bl	0x9560 <smcinvoke_ioctl+0x1b24>
    9564:      	ldr	x0, [sp, #0x48]
    9568:      	b	0x9c74 <smcinvoke_ioctl+0x2238>
    956c:      	mov	w8, #-0x1               // =-1
    9570:      	ldaddl	w8, w8, [x0]
    9574:      	cmp	w8, #0x1
    9578:      	b.ne	0x9c94 <smcinvoke_ioctl+0x2258>
    957c:      	dmb	ishld
    9580:      	ldr	x0, [x24, #0x8]
    9584:      	ldrh	w8, [x0, #0x8]
    9588:      	eor	w8, w8, #0xffff
    958c:      	cbnz	w8, 0x959c <smcinvoke_ioctl+0x1b60>
    9590:      	ldr	w0, [x0, #0x4]
    9594:      	bl	0xa6b0 <release_tzhandle_locked>
    9598:      	ldr	x0, [x24, #0x8]
    959c:      	bl	0x959c <smcinvoke_ioctl+0x1b60>
    95a0:      	ldr	x8, [x24, #0x28]
    95a4:      	cbz	x8, 0x95c0 <smcinvoke_ioctl+0x1b84>
    95a8:      	ldr	x10, [sp, #0x20]
    95ac:      	ldr	x9, [x10]
    95b0:      	str	x9, [x8]
    95b4:      	cbz	x9, 0x95bc <smcinvoke_ioctl+0x1b80>
    95b8:      	str	x8, [x9, #0x8]
    95bc:      	stp	xzr, xzr, [x10]
    95c0:      	mov	x0, x24
    95c4:      	bl	0x95c4 <smcinvoke_ioctl+0x1b88>
    95c8:      	b	0x9c9c <smcinvoke_ioctl+0x2260>
    95cc:      	mov	w1, #0x1                // =1
    95d0:      	b	0x9a48 <smcinvoke_ioctl+0x200c>
    95d4:      	brk	#0x5512
    95d8:      	mrs	x8, TPIDR_EL1
    95dc:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    95e0:      	add	x9, x9, #0x0
    95e4:      	ldr	w8, [x8, x9]
    95e8:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    95ec:      	add	x10, x10, #0x0
    95f0:      	lsr	x9, x8, #3
    95f4:      	and	x9, x9, #0x1ffffff8
    95f8:      	ldr	x9, [x10, x9]
    95fc:      	lsr	x8, x9, x8
    9600:      	tbz	w8, #0x0, 0x7b08 <smcinvoke_ioctl+0xcc>
    9604:      	mrs	x22, SP_EL0
    9608:      	ldr	w8, [x22, #0x10]
    960c:      	add	w8, w8, #0x1
    9610:      	str	w8, [x22, #0x10]
    9614:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9618:      	ldr	x23, [x8]
    961c:      	cbz	x23, 0x9658 <smcinvoke_ioctl+0x1c1c>
    9620:      	ldr	x8, [x23]
    9624:      	ldr	x0, [x23, #0x8]
    9628:      	add	x1, sp, #0xd0
    962c:      	mov	w2, w20
    9630:      	mov	w3, w21
    9634:      	ldur	w16, [x8, #-0x4]
    9638:      	movk	w17, #0xd660
    963c:      	movk	w17, #0x6f88, lsl #16
    9640:      	cmp	w16, w17
    9644:      	b.eq	0x964c <smcinvoke_ioctl+0x1c10>
    9648:      	brk	#0x8228
    964c:      	blr	x8
    9650:      	ldr	x8, [x23, #0x18]!
    9654:      	cbnz	x8, 0x9620 <smcinvoke_ioctl+0x1be4>
    9658:      	ldr	x8, [x22, #0x10]
    965c:      	subs	x8, x8, #0x1
    9660:      	str	w8, [x22, #0x10]
    9664:      	b.eq	0x9670 <smcinvoke_ioctl+0x1c34>
    9668:      	ldr	x8, [x22, #0x10]
    966c:      	cbnz	x8, 0x7b08 <smcinvoke_ioctl+0xcc>
    9670:      	bl	0x9670 <smcinvoke_ioctl+0x1c34>
    9674:      	b	0x7b08 <smcinvoke_ioctl+0xcc>
    9678:      	prfm	pstl1strm, [x28]
    967c:      	ldxr	w8, [x28]
    9680:      	add	w9, w8, #0x1
    9684:      	stxr	w10, w9, [x28]
    9688:      	cbnz	w10, 0x967c <smcinvoke_ioctl+0x1c40>
    968c:      	cbnz	w8, 0x7f90 <smcinvoke_ioctl+0x554>
    9690:      	mov	w1, #0x2                // =2
    9694:      	mov	x0, x28
    9698:      	bl	0x9698 <smcinvoke_ioctl+0x1c5c>
    969c:      	b	0x7f9c <smcinvoke_ioctl+0x560>
    96a0:      	ldr	x8, [sp, #0x38]
    96a4:      	ldr	w21, [x8, #0x618]
    96a8:      	ldr	w22, [x8, #0x61c]
    96ac:      	nop
    96b0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    96b4:      	add	x0, x0, #0x0
    96b8:      	bl	0x96b8 <smcinvoke_ioctl+0x1c7c>
    96bc:      	nop
    96c0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    96c4:      	add	x0, x0, #0x0
    96c8:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    96cc:      	add	x1, x1, #0x0
    96d0:      	bl	0x96d0 <smcinvoke_ioctl+0x1c94>
    96d4:      	cbnz	w0, 0x9ccc <smcinvoke_ioctl+0x2290>
    96d8:      	mov	w8, #0x1                // =1
    96dc:      	strh	w8, [x20, #0x2]
    96e0:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    96e4:      	add	x0, x0, #0x0
    96e8:      	bl	0x96e8 <smcinvoke_ioctl+0x1cac>
    96ec:      	add	x0, x20, #0x28
    96f0:      	mov	w1, #0x1                // =1
    96f4:      	mov	w2, #0x1                // =1
    96f8:      	mov	x3, xzr
    96fc:      	bl	0x96fc <smcinvoke_ioctl+0x1cc0>
    9700:      	mov	x28, x24
    9704:      	b	0x9aa8 <smcinvoke_ioctl+0x206c>
    9708:      	prfm	pstl1strm, [x0]
    970c:      	ldxr	w8, [x0]
    9710:      	add	w9, w8, #0x1
    9714:      	stxr	w10, w9, [x0]
    9718:      	cbnz	w10, 0x970c <smcinvoke_ioctl+0x1cd0>
    971c:      	cbnz	w8, 0x8434 <smcinvoke_ioctl+0x9f8>
    9720:      	mov	w1, #0x2                // =2
    9724:      	bl	0x9724 <smcinvoke_ioctl+0x1ce8>
    9728:      	ldr	x8, [x22, #0x8]
    972c:      	cbnz	x8, 0x8448 <smcinvoke_ioctl+0xa0c>
    9730:      	b	0x845c <smcinvoke_ioctl+0xa20>
    9734:      	mrs	x8, TPIDR_EL1
    9738:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    973c:      	add	x9, x9, #0x0
    9740:      	ldr	w8, [x8, x9]
    9744:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9748:      	add	x10, x10, #0x0
    974c:      	lsr	x9, x8, #3
    9750:      	and	x9, x9, #0x1ffffff8
    9754:      	ldr	x9, [x10, x9]
    9758:      	lsr	x8, x9, x8
    975c:      	tbz	w8, #0x0, 0x8628 <smcinvoke_ioctl+0xbec>
    9760:      	ldr	x9, [sp, #0x38]
    9764:      	ldr	w8, [x9, #0x10]
    9768:      	add	w8, w8, #0x1
    976c:      	str	w8, [x9, #0x10]
    9770:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9774:      	ldr	x26, [x8]
    9778:      	cbz	x26, 0x97bc <smcinvoke_ioctl+0x1d80>
    977c:      	ldr	x8, [x26]
    9780:      	ldr	x0, [x26, #0x8]
    9784:      	mov	w1, w23
    9788:      	ldr	w2, [sp, #0x54]
    978c:      	mov	w3, w21
    9790:      	mov	w4, w25
    9794:      	mov	w5, w28
    9798:      	ldur	w16, [x8, #-0x4]
    979c:      	movk	w17, #0xaa2e
    97a0:      	movk	w17, #0x649f, lsl #16
    97a4:      	cmp	w16, w17
    97a8:      	b.eq	0x97b0 <smcinvoke_ioctl+0x1d74>
    97ac:      	brk	#0x8228
    97b0:      	blr	x8
    97b4:      	ldr	x8, [x26, #0x18]!
    97b8:      	cbnz	x8, 0x977c <smcinvoke_ioctl+0x1d40>
    97bc:      	ldr	x9, [sp, #0x38]
    97c0:      	ldr	x8, [x9, #0x10]
    97c4:      	subs	x8, x8, #0x1
    97c8:      	str	w8, [x9, #0x10]
    97cc:      	b.eq	0x97dc <smcinvoke_ioctl+0x1da0>
    97d0:      	ldr	x8, [sp, #0x38]
    97d4:      	ldr	x8, [x8, #0x10]
    97d8:      	cbnz	x8, 0x8628 <smcinvoke_ioctl+0xbec>
    97dc:      	bl	0x97dc <smcinvoke_ioctl+0x1da0>
    97e0:      	b	0x8628 <smcinvoke_ioctl+0xbec>
    97e4:      	mrs	x8, TPIDR_EL1
    97e8:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    97ec:      	add	x9, x9, #0x0
    97f0:      	ldr	w8, [x8, x9]
    97f4:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    97f8:      	add	x10, x10, #0x0
    97fc:      	lsr	x9, x8, #3
    9800:      	and	x9, x9, #0x1ffffff8
    9804:      	ldr	x9, [x10, x9]
    9808:      	lsr	x8, x9, x8
    980c:      	tbz	w8, #0x0, 0x7ff0 <smcinvoke_ioctl+0x5b4>
    9810:      	ldr	w8, [x24, #0x10]
    9814:      	add	w8, w8, #0x1
    9818:      	str	w8, [x24, #0x10]
    981c:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9820:      	ldr	x24, [x8]
    9824:      	cbz	x24, 0x985c <smcinvoke_ioctl+0x1e20>
    9828:      	ldr	x8, [x24]
    982c:      	ldr	x0, [x24, #0x8]
    9830:      	mov	w1, w21
    9834:      	mov	w2, w23
    9838:      	ldur	w16, [x8, #-0x4]
    983c:      	movk	w17, #0xf495
    9840:      	movk	w17, #0x5885, lsl #16
    9844:      	cmp	w16, w17
    9848:      	b.eq	0x9850 <smcinvoke_ioctl+0x1e14>
    984c:      	brk	#0x8228
    9850:      	blr	x8
    9854:      	ldr	x8, [x24, #0x18]!
    9858:      	cbnz	x8, 0x9828 <smcinvoke_ioctl+0x1dec>
    985c:      	ldr	x9, [sp, #0x38]
    9860:      	ldr	x8, [x9, #0x10]
    9864:      	subs	x8, x8, #0x1
    9868:      	str	w8, [x9, #0x10]
    986c:      	b.eq	0x9878 <smcinvoke_ioctl+0x1e3c>
    9870:      	ldr	x8, [x9, #0x10]
    9874:      	cbnz	x8, 0x7ff0 <smcinvoke_ioctl+0x5b4>
    9878:      	bl	0x9878 <smcinvoke_ioctl+0x1e3c>
    987c:      	b	0x7ff0 <smcinvoke_ioctl+0x5b4>
    9880:      	mov	w9, #0x1                // =1
    9884:      	prfm	pstl1strm, [x0]
    9888:      	ldxr	w8, [x0]
    988c:      	sub	w10, w8, w9
    9890:      	stlxr	w11, w10, [x0]
    9894:      	cbnz	w11, 0x9888 <smcinvoke_ioctl+0x1e4c>
    9898:      	b	0x91dc <smcinvoke_ioctl+0x17a0>
    989c:      	mov	w9, #0x1                // =1
    98a0:      	prfm	pstl1strm, [x0]
    98a4:      	ldxr	w8, [x0]
    98a8:      	sub	w10, w8, w9
    98ac:      	stlxr	w11, w10, [x0]
    98b0:      	cbnz	w11, 0x98a4 <smcinvoke_ioctl+0x1e68>
    98b4:      	cmp	w8, #0x1
    98b8:      	b.eq	0x8abc <smcinvoke_ioctl+0x1080>
    98bc:      	cmp	w8, #0x0
    98c0:      	b.le	0x98d4 <smcinvoke_ioctl+0x1e98>
    98c4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    98c8:      	add	x0, x0, #0x0
    98cc:      	bl	0x98cc <smcinvoke_ioctl+0x1e90>
    98d0:      	b	0x993c <smcinvoke_ioctl+0x1f00>
    98d4:      	mov	w1, #0x3                // =3
    98d8:      	bl	0x98d8 <smcinvoke_ioctl+0x1e9c>
    98dc:      	b	0x98c4 <smcinvoke_ioctl+0x1e88>
    98e0:      	mov	w9, #0x1                // =1
    98e4:      	prfm	pstl1strm, [x0]
    98e8:      	ldxr	w8, [x0]
    98ec:      	sub	w10, w8, w9
    98f0:      	stlxr	w11, w10, [x0]
    98f4:      	cbnz	w11, 0x98e8 <smcinvoke_ioctl+0x1eac>
    98f8:      	cmp	w8, #0x1
    98fc:      	b.eq	0x8cbc <smcinvoke_ioctl+0x1280>
    9900:      	cmp	w8, #0x0
    9904:      	b.le	0x9980 <smcinvoke_ioctl+0x1f44>
    9908:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    990c:      	add	x0, x0, #0x0
    9910:      	bl	0x9910 <smcinvoke_ioctl+0x1ed4>
    9914:      	tbnz	w22, #0x0, 0x9938 <smcinvoke_ioctl+0x1efc>
    9918:      	add	x0, sp, #0xd0
    991c:      	mov	w1, wzr
    9920:      	bl	0x9f6c <smci_pending_finish>
    9924:      	add	x0, x20, #0x28
    9928:      	mov	w1, #0x1                // =1
    992c:      	mov	w2, #0x1                // =1
    9930:      	mov	x3, xzr
    9934:      	bl	0x9934 <smcinvoke_ioctl+0x1ef8>
    9938:      	cbnz	w25, 0x9aa8 <smcinvoke_ioctl+0x206c>
    993c:      	ldr	w21, [x26, #0x618]
    9940:      	ldr	w23, [x26, #0x61c]
    9944:      	nop
    9948:      	mov	w8, #0x9802             // =38914
    994c:      	movk	w8, #0xc030, lsl #16
    9950:      	cmp	w19, w8
    9954:      	b.eq	0x9978 <smcinvoke_ioctl+0x1f3c>
    9958:      	ldr	x0, [sp, #0x30]
    995c:      	add	x1, sp, #0x60
    9960:      	mov	w2, #0x38               // =56
    9964:      	bl	0xb848 <_copy_to_user>
    9968:      	mov	w8, #-0xe               // =-14
    996c:      	cmp	x0, #0x0
    9970:      	csel	w25, wzr, w8, eq
    9974:      	b	0x9aa8 <smcinvoke_ioctl+0x206c>
    9978:      	mov	w25, wzr
    997c:      	b	0x9aa8 <smcinvoke_ioctl+0x206c>
    9980:      	mov	w1, #0x3                // =3
    9984:      	bl	0x9984 <smcinvoke_ioctl+0x1f48>
    9988:      	b	0x9908 <smcinvoke_ioctl+0x1ecc>
    998c:      	mrs	x8, TPIDR_EL1
    9990:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9994:      	add	x9, x9, #0x0
    9998:      	ldr	w8, [x8, x9]
    999c:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    99a0:      	add	x10, x10, #0x0
    99a4:      	lsr	x9, x8, #3
    99a8:      	and	x9, x9, #0x1ffffff8
    99ac:      	ldr	x9, [x10, x9]
    99b0:      	lsr	x8, x9, x8
    99b4:      	tbz	w8, #0x0, 0x9948 <smcinvoke_ioctl+0x1f0c>
    99b8:      	ldr	w8, [x26, #0x10]
    99bc:      	add	w8, w8, #0x1
    99c0:      	str	w8, [x26, #0x10]
    99c4:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    99c8:      	ldr	x22, [x8]
    99cc:      	cbz	x22, 0x9a04 <smcinvoke_ioctl+0x1fc8>
    99d0:      	ldr	x8, [x22]
    99d4:      	ldr	x0, [x22, #0x8]
    99d8:      	mov	w1, w21
    99dc:      	mov	w2, w23
    99e0:      	ldur	w16, [x8, #-0x4]
    99e4:      	movk	w17, #0xf495
    99e8:      	movk	w17, #0x5885, lsl #16
    99ec:      	cmp	w16, w17
    99f0:      	b.eq	0x99f8 <smcinvoke_ioctl+0x1fbc>
    99f4:      	brk	#0x8228
    99f8:      	blr	x8
    99fc:      	ldr	x8, [x22, #0x18]!
    9a00:      	cbnz	x8, 0x99d0 <smcinvoke_ioctl+0x1f94>
    9a04:      	ldp	x9, x28, [sp, #0x38]
    9a08:      	ldr	x8, [x9, #0x10]
    9a0c:      	subs	x8, x8, #0x1
    9a10:      	str	w8, [x9, #0x10]
    9a14:      	b.eq	0x9a20 <smcinvoke_ioctl+0x1fe4>
    9a18:      	ldr	x8, [x9, #0x10]
    9a1c:      	cbnz	x8, 0x9948 <smcinvoke_ioctl+0x1f0c>
    9a20:      	bl	0x9a20 <smcinvoke_ioctl+0x1fe4>
    9a24:      	b	0x9948 <smcinvoke_ioctl+0x1f0c>
    9a28:      	prfm	pstl1strm, [x11]
    9a2c:      	ldxr	w8, [x11]
    9a30:      	add	w9, w8, #0x1
    9a34:      	stxr	w10, w9, [x11]
    9a38:      	cbnz	w10, 0x9a2c <smcinvoke_ioctl+0x1ff0>
    9a3c:      	str	x11, [sp, #0x48]
    9a40:      	cbnz	w8, 0x8bb4 <smcinvoke_ioctl+0x1178>
    9a44:      	mov	w1, #0x2                // =2
    9a48:      	ldr	x0, [sp, #0x48]
    9a4c:      	bl	0x9a4c <smcinvoke_ioctl+0x2010>
    9a50:      	b	0x8bc0 <smcinvoke_ioctl+0x1184>
    9a54:      	mov	w9, #0x1                // =1
    9a58:      	prfm	pstl1strm, [x21]
    9a5c:      	ldxr	w8, [x21]
    9a60:      	sub	w10, w8, w9
    9a64:      	stlxr	w11, w10, [x21]
    9a68:      	cbnz	w11, 0x9a5c <smcinvoke_ioctl+0x2020>
    9a6c:      	cmp	w8, #0x1
    9a70:      	b.eq	0x94e8 <smcinvoke_ioctl+0x1aac>
    9a74:      	cmp	w8, #0x0
    9a78:      	b.le	0x9b08 <smcinvoke_ioctl+0x20cc>
    9a7c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9a80:      	add	x0, x0, #0x0
    9a84:      	bl	0x9a84 <smcinvoke_ioctl+0x2048>
    9a88:      	add	x0, x20, #0x28
    9a8c:      	mov	w1, #0x3                // =3
    9a90:      	mov	w2, #0x1                // =1
    9a94:      	mov	x3, xzr
    9a98:      	bl	0x9a98 <smcinvoke_ioctl+0x205c>
    9a9c:      	ldrb	w8, [sp, #0x6d]
    9aa0:      	tst	w8, #0xf0
    9aa4:      	b.eq	0x8054 <smcinvoke_ioctl+0x618>
    9aa8:      	add	x0, sp, #0xd0
    9aac:      	mov	w1, wzr
    9ab0:      	bl	0x9f6c <smci_pending_finish>
    9ab4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ab8:      	add	x0, x0, #0x0
    9abc:      	bl	0x9abc <smcinvoke_ioctl+0x2080>
    9ac0:      	b	0x9b18 <smcinvoke_ioctl+0x20dc>
    9ac4:      	mov	w8, #-0x1               // =-1
    9ac8:      	ldaddl	w8, w8, [x28]
    9acc:      	cmp	w8, #0x1
    9ad0:      	b.ne	0x9b38 <smcinvoke_ioctl+0x20fc>
    9ad4:      	dmb	ishld
    9ad8:      	cbz	x20, 0x9b40 <smcinvoke_ioctl+0x2104>
    9adc:      	ldr	x8, [x20, #0x150]
    9ae0:      	cbz	x8, 0x9afc <smcinvoke_ioctl+0x20c0>
    9ae4:      	add	x9, x20, #0x148
    9ae8:      	ldr	x10, [x9]
    9aec:      	str	x10, [x8]
    9af0:      	cbz	x10, 0x9af8 <smcinvoke_ioctl+0x20bc>
    9af4:      	str	x8, [x10, #0x8]
    9af8:      	stp	xzr, xzr, [x9]
    9afc:      	mov	x0, x20
    9b00:      	bl	0x9b00 <smcinvoke_ioctl+0x20c4>
    9b04:      	b	0x9b40 <smcinvoke_ioctl+0x2104>
    9b08:      	mov	x0, x21
    9b0c:      	mov	w1, #0x3                // =3
    9b10:      	bl	0x9b10 <smcinvoke_ioctl+0x20d4>
    9b14:      	b	0x9a7c <smcinvoke_ioctl+0x2040>
    9b18:      	mov	w9, #0x1                // =1
    9b1c:      	prfm	pstl1strm, [x28]
    9b20:      	ldxr	w8, [x28]
    9b24:      	sub	w10, w8, w9
    9b28:      	stlxr	w11, w10, [x28]
    9b2c:      	cbnz	w11, 0x9b20 <smcinvoke_ioctl+0x20e4>
    9b30:      	cmp	w8, #0x1
    9b34:      	b.eq	0x9ad4 <smcinvoke_ioctl+0x2098>
    9b38:      	cmp	w8, #0x0
    9b3c:      	b.le	0x9bb8 <smcinvoke_ioctl+0x217c>
    9b40:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9b44:      	add	x0, x0, #0x0
    9b48:      	bl	0x9b48 <smcinvoke_ioctl+0x210c>
    9b4c:      	cmn	w25, #0x200
    9b50:      	b.eq	0x9b58 <smcinvoke_ioctl+0x211c>
    9b54:      	cbnz	w25, 0x9b9c <smcinvoke_ioctl+0x2160>
    9b58:      	sxtw	x20, w25
    9b5c:      	nop
    9b60:      	mrs	x8, SP_EL0
    9b64:      	ldr	x8, [x8, #0x620]
    9b68:      	ldur	x9, [x29, #-0x10]
    9b6c:      	cmp	x8, x9
    9b70:      	b.ne	0x9bc8 <smcinvoke_ioctl+0x218c>
    9b74:      	mov	x0, x20
    9b78:      	add	sp, sp, #0x2b0
    9b7c:      	ldp	x20, x19, [sp, #0x50]
    9b80:      	ldp	x22, x21, [sp, #0x40]
    9b84:      	ldp	x24, x23, [sp, #0x30]
    9b88:      	ldp	x26, x25, [sp, #0x20]
    9b8c:      	ldp	x28, x27, [sp, #0x10]
    9b90:      	ldp	x29, x30, [sp], #0x60
    9b94:      	autiasp
    9b98:      	ret
    9b9c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ba0:      	add	x0, x0, #0x0
    9ba4:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ba8:      	add	x1, x1, #0x0
    9bac:      	mov	w2, w25
    9bb0:      	bl	0x9bb0 <smcinvoke_ioctl+0x2174>
    9bb4:      	b	0x9b58 <smcinvoke_ioctl+0x211c>
    9bb8:      	mov	x0, x28
    9bbc:      	mov	w1, #0x3                // =3
    9bc0:      	bl	0x9bc0 <smcinvoke_ioctl+0x2184>
    9bc4:      	b	0x9b40 <smcinvoke_ioctl+0x2104>
    9bc8:      	bl	0x9bc8 <smcinvoke_ioctl+0x218c>
    9bcc:      	mrs	x8, TPIDR_EL1
    9bd0:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9bd4:      	add	x9, x9, #0x0
    9bd8:      	ldr	w8, [x8, x9]
    9bdc:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9be0:      	add	x10, x10, #0x0
    9be4:      	lsr	x9, x8, #3
    9be8:      	and	x9, x9, #0x1ffffff8
    9bec:      	ldr	x9, [x10, x9]
    9bf0:      	cbz	x20, 0x9b60 <smcinvoke_ioctl+0x2124>
    9bf4:      	mov	w10, #0x1               // =1
    9bf8:      	lsl	x8, x10, x8
    9bfc:      	and	x8, x8, x9
    9c00:      	cbz	x8, 0x9b60 <smcinvoke_ioctl+0x2124>
    9c04:      	mrs	x21, SP_EL0
    9c08:      	ldr	w8, [x21, #0x10]
    9c0c:      	add	w8, w8, #0x1
    9c10:      	str	w8, [x21, #0x10]
    9c14:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9c18:      	ldr	x22, [x8]
    9c1c:      	cbz	x22, 0x9c54 <smcinvoke_ioctl+0x2218>
    9c20:      	ldr	x8, [x22]
    9c24:      	ldr	x0, [x22, #0x8]
    9c28:      	mov	w1, w19
    9c2c:      	mov	x2, x20
    9c30:      	ldur	w16, [x8, #-0x4]
    9c34:      	movk	w17, #0x85b7
    9c38:      	movk	w17, #0x91bf, lsl #16
    9c3c:      	cmp	w16, w17
    9c40:      	b.eq	0x9c48 <smcinvoke_ioctl+0x220c>
    9c44:      	brk	#0x8228
    9c48:      	blr	x8
    9c4c:      	ldr	x8, [x22, #0x18]!
    9c50:      	cbnz	x8, 0x9c20 <smcinvoke_ioctl+0x21e4>
    9c54:      	ldr	x8, [x21, #0x10]
    9c58:      	subs	x8, x8, #0x1
    9c5c:      	str	w8, [x21, #0x10]
    9c60:      	b.eq	0x9c6c <smcinvoke_ioctl+0x2230>
    9c64:      	ldr	x8, [x21, #0x10]
    9c68:      	cbnz	x8, 0x9b60 <smcinvoke_ioctl+0x2124>
    9c6c:      	bl	0x9c6c <smcinvoke_ioctl+0x2230>
    9c70:      	b	0x9b60 <smcinvoke_ioctl+0x2124>
    9c74:      	mov	w9, #0x1                // =1
    9c78:      	prfm	pstl1strm, [x0]
    9c7c:      	ldxr	w8, [x0]
    9c80:      	sub	w10, w8, w9
    9c84:      	stlxr	w11, w10, [x0]
    9c88:      	cbnz	w11, 0x9c7c <smcinvoke_ioctl+0x2240>
    9c8c:      	cmp	w8, #0x1
    9c90:      	b.eq	0x957c <smcinvoke_ioctl+0x1b40>
    9c94:      	cmp	w8, #0x0
    9c98:      	b.le	0x9cc0 <smcinvoke_ioctl+0x2284>
    9c9c:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ca0:      	add	x0, x0, #0x0
    9ca4:      	bl	0x9ca4 <smcinvoke_ioctl+0x2268>
    9ca8:      	add	x0, x20, #0x28
    9cac:      	mov	w1, #0x3                // =3
    9cb0:      	mov	w2, #0x1                // =1
    9cb4:      	mov	x3, xzr
    9cb8:      	bl	0x9cb8 <smcinvoke_ioctl+0x227c>
    9cbc:      	b	0x8054 <smcinvoke_ioctl+0x618>
    9cc0:      	mov	w1, #0x3                // =3
    9cc4:      	bl	0x9cc4 <smcinvoke_ioctl+0x2288>
    9cc8:      	b	0x9c9c <smcinvoke_ioctl+0x2260>
    9ccc:      	ldr	x8, [sp, #0x38]
    9cd0:      	ldrh	w3, [x20]
    9cd4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9cd8:      	add	x0, x0, #0x0
    9cdc:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9ce0:      	add	x1, x1, #0x0
    9ce4:      	ldr	w2, [x8, #0x618]
    9ce8:      	bl	0x9ce8 <smcinvoke_ioctl+0x22ac>
    9cec:      	b	0x96d8 <smcinvoke_ioctl+0x1c9c>
    9cf0:      	mrs	x8, TPIDR_EL1
    9cf4:      	adrp	x9, 0x9000 <smcinvoke_ioctl+0x15c4>
    9cf8:      	add	x9, x9, #0x0
    9cfc:      	ldr	w8, [x8, x9]
    9d00:      	adrp	x10, 0x9000 <smcinvoke_ioctl+0x15c4>
    9d04:      	add	x10, x10, #0x0
    9d08:      	lsr	x9, x8, #3
    9d0c:      	and	x9, x9, #0x1ffffff8
    9d10:      	ldr	x9, [x10, x9]
    9d14:      	lsr	x8, x9, x8
    9d18:      	tbz	w8, #0x0, 0x96b0 <smcinvoke_ioctl+0x1c74>
    9d1c:      	ldr	x9, [sp, #0x38]
    9d20:      	ldr	w8, [x9, #0x10]
    9d24:      	add	w8, w8, #0x1
    9d28:      	str	w8, [x9, #0x10]
    9d2c:      	adrp	x8, 0x9000 <smcinvoke_ioctl+0x15c4>
    9d30:      	ldr	x23, [x8]
    9d34:      	cbz	x23, 0x9d70 <smcinvoke_ioctl+0x2334>
    9d38:      	ldr	x8, [x23]
    9d3c:      	ldr	x0, [x23, #0x8]
    9d40:      	mov	w1, w21
    9d44:      	mov	w2, w22
    9d48:      	mov	w3, w25
    9d4c:      	ldur	w16, [x8, #-0x4]
    9d50:      	movk	w17, #0x30d0
    9d54:      	movk	w17, #0xb7dd, lsl #16
    9d58:      	cmp	w16, w17
    9d5c:      	b.eq	0x9d64 <smcinvoke_ioctl+0x2328>
    9d60:      	brk	#0x8228
    9d64:      	blr	x8
    9d68:      	ldr	x8, [x23, #0x18]!
    9d6c:      	cbnz	x8, 0x9d38 <smcinvoke_ioctl+0x22fc>
    9d70:      	ldr	x9, [sp, #0x38]
    9d74:      	ldr	x8, [x9, #0x10]
    9d78:      	subs	x8, x8, #0x1
    9d7c:      	str	w8, [x9, #0x10]
    9d80:      	b.eq	0x9d90 <smcinvoke_ioctl+0x2354>
    9d84:      	ldr	x8, [sp, #0x38]
    9d88:      	ldr	x8, [x8, #0x10]
    9d8c:      	cbnz	x8, 0x96b0 <smcinvoke_ioctl+0x1c74>
    9d90:      	bl	0x9d90 <smcinvoke_ioctl+0x2354>
    9d94:      	b	0x96b0 <smcinvoke_ioctl+0x1c74>
    9d98:      	ldr	x0, [sp, #0x38]
    9d9c:      	bl	0x9d9c <smcinvoke_ioctl+0x2360>
    9da0:      	tbz	w0, #0x0, 0x96c0 <smcinvoke_ioctl+0x1c84>
    9da4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9da8:      	add	x0, x0, #0x0
    9dac:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9db0:      	add	x1, x1, #0x0
    9db4:      	bl	0x9db4 <smcinvoke_ioctl+0x2378>
    9db8:      	cbz	w0, 0x9ddc <smcinvoke_ioctl+0x23a0>
    9dbc:      	ldr	x8, [sp, #0x38]
    9dc0:      	ldrh	w2, [x20]
    9dc4:      	adrp	x0, 0x9000 <smcinvoke_ioctl+0x15c4>
    9dc8:      	add	x0, x0, #0x0
    9dcc:      	adrp	x1, 0x9000 <smcinvoke_ioctl+0x15c4>
    9dd0:      	add	x1, x1, #0x0
    9dd4:      	ldr	w3, [x8, #0x618]
    9dd8:      	bl	0x9dd8 <smcinvoke_ioctl+0x239c>
    9ddc:      	ldr	x8, [sp, #0x38]
    9de0:      	mov	w9, #0x1                // =1
    9de4:      	ldrb	w10, [x20, #0x168]
    9de8:      	ldr	w8, [x8, #0x618]
    9dec:      	and	x8, x8, #0x3
    9df0:      	lsl	w8, w9, w8
    9df4:      	orr	w8, w10, w8
    9df8:      	strb	w8, [x20, #0x168]
    9dfc:      	b	0x96e0 <smcinvoke_ioctl+0x1ca4>
