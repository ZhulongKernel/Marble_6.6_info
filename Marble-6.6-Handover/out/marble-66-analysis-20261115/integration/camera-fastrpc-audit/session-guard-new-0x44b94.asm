
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   44af4:      	bl	0x45b30 <__cfi_check+0x10b30>
   44af8:      	cbnz	w0, 0x45094 <__cfi_check+0x10094>
   44afc:      	mov	w0, #0x10               // =16
   44b00:      	mov	x1, x23
   44b04:      	mov	w2, #0xb57              // =2903
   44b08:      	mov	x3, x25
   44b0c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44b10:      	add	w22, w22, #0x1
   44b14:      	cmp	w22, #0x10
   44b18:      	b.ne	0x44ad8 <__cfi_check+0xfad8>
   44b1c:      	b	0x45370 <__cfi_check+0x10370>
   44b20:      	mov	w23, wzr
   44b24:      	adrp	x24, 0x10000
   44b28:      	add	x24, x24, #0x7bf
   44b2c:      	adrp	x25, 0x25000
   44b30:      	add	x25, x25, #0xf14
   44b34:      	adrp	x26, 0x20000
   44b38:      	add	x26, x26, #0x1e0
   44b3c:      	mov	w0, #0x10               // =16
   44b40:      	mov	x1, x24
   44b44:      	mov	w2, #0xb84              // =2948
   44b48:      	mov	x3, x25
   44b4c:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44b50:      	mov	w0, w23
   44b54:      	mov	w1, w22
   44b58:      	mov	w2, #-0x1               // =-1
   44b5c:      	bl	0x45b30 <__cfi_check+0x10b30>
   44b60:      	cbnz	w0, 0x450b4 <__cfi_check+0x100b4>
   44b64:      	mov	w0, #0x10               // =16
   44b68:      	mov	x1, x24
   44b6c:      	mov	w2, #0xb84              // =2948
   44b70:      	mov	x3, x26
   44b74:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44b78:      	add	w23, w23, #0x1
   44b7c:      	cmp	w23, #0x10
   44b80:      	b.ne	0x44b3c <__cfi_check+0xfb3c>
   44b84:      	b	0x453b8 <__cfi_check+0x103b8>
   44b88:      	mov	w22, wzr
   44b8c:      	adrp	x23, 0x10000
   44b90:      	add	x23, x23, #0x7bf
   44b94:      	adrp	x24, 0x14000
   44b98:      	add	x24, x24, #0xde2
   44b9c:      	adrp	x25, 0x18000
   44ba0:      	add	x25, x25, #0xcea
   44ba4:      	mov	w0, #0x10               // =16
   44ba8:      	mov	x1, x23
   44bac:      	mov	w2, #0xb68              // =2920
   44bb0:      	mov	x3, x24
   44bb4:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44bb8:      	ldr	w1, [x20, #0x4]
   44bbc:      	mov	w0, w22
   44bc0:      	bl	0x45de8 <__cfi_check+0x10de8>
   44bc4:      	cbnz	w0, 0x450d4 <__cfi_check+0x100d4>
   44bc8:      	mov	w0, #0x10               // =16
   44bcc:      	mov	x1, x23
   44bd0:      	mov	w2, #0xb68              // =2920
   44bd4:      	mov	x3, x25
   44bd8:      	bl	0x720b0 <HAP_debug_runtime@plt>
   44bdc:      	add	w22, w22, #0x1
   44be0:      	cmp	w22, #0x10
   44be4:      	b.ne	0x44ba4 <__cfi_check+0xfba4>
   44be8:      	b	0x4540c <__cfi_check+0x1040c>
   44bec:      	mov	w28, #0x1               // =1
   44bf0:      	mov	x21, xzr
   44bf4:      	adrp	x22, 0x10000
   44bf8:      	add	x22, x22, #0x7bf
   44bfc:      	movk	w28, #0xc50, lsl #16
   44c00:      	mov	w24, #0x244             // =580
   44c04:      	adrp	x25, 0x4000
   44c08:      	add	x25, x25, #0x1c5
   44c0c:      	adrp	x23, 0x78000
   44c10:      	adrp	x26, 0x2c000
   44c14:      	add	x26, x26, #0xa14
   44c18:      	b	0x44c48 <__cfi_check+0xfc48>
   44c1c:      	mov	w0, #0x2                // =2
   44c20:      	mov	x1, x22
   44c24:      	mov	w2, #0xc0c              // =3084
   44c28:      	mov	x3, x25
   44c2c:      	mov	x4, x26
   44c30:      	mov	w5, w21
   44c34:      	bl	0x720a0 <HAP_debug_v2@plt>
   44c38:      	add	x21, x21, #0x1
   44c3c:      	add	x24, x24, #0x278
   44c40:      	cmp	x21, #0x10
   44c44:      	b.eq	0x45498 <__cfi_check+0x10498>
   44c48:      	ldr	x8, [x23, #0x120]
   44c4c:      	add	x8, x8, x24
   44c50:      	ldur	w8, [x8, #-0x8c]
   44c54:      	cbnz	w8, 0x44c1c <__cfi_check+0xfc1c>
   44c58:      	mov	w0, #0x10               // =16
