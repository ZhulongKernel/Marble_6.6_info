
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/camera-fastrpc-audit/prepared-rpc/libcdsprpc.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000035000 <__cfi_check>:
   45040:      	add	x4, x4, #0xa14
   45044:      	mov	w0, #0x2                // =2
   45048:      	mov	w2, #0xbb7              // =2999
   4504c:      	b	0x454bc <__cfi_check+0x104bc>
   45050:      	adrp	x1, 0x10000
   45054:      	add	x1, x1, #0x7bf
   45058:      	adrp	x3, 0x1e000
   4505c:      	add	x3, x3, #0xb07
   45060:      	mov	w0, #0x13               // =19
   45064:      	mov	w2, #0xba4              // =2980
   45068:      	mov	w4, #-0x1               // =-1
   4506c:      	mov	w21, #-0x1              // =-1
   45070:      	b	0x447d8 <__cfi_check+0xf7d8>
   45074:      	mov	w21, w0
   45078:      	adrp	x1, 0x10000
   4507c:      	add	x1, x1, #0x7bf
   45080:      	adrp	x3, 0x2b000
   45084:      	add	x3, x3, #0x42b
   45088:      	mov	w0, #0x13               // =19
   4508c:      	mov	w2, #0xbb4              // =2996
   45090:      	b	0x43764 <__cfi_check+0xe764>
   45094:      	mov	w21, w0
   45098:      	adrp	x1, 0x10000
   4509c:      	add	x1, x1, #0x7bf
   450a0:      	adrp	x3, 0xa000
   450a4:      	add	x3, x3, #0x44d
   450a8:      	mov	w0, #0x13               // =19
   450ac:      	mov	w2, #0xb57              // =2903
   450b0:      	b	0x43764 <__cfi_check+0xe764>
   450b4:      	mov	w21, w0
   450b8:      	adrp	x1, 0x10000
   450bc:      	add	x1, x1, #0x7bf
   450c0:      	adrp	x3, 0x10000
   450c4:      	add	x3, x3, #0xb3e
   450c8:      	mov	w0, #0x13               // =19
   450cc:      	mov	w2, #0xb84              // =2948
   450d0:      	b	0x43764 <__cfi_check+0xe764>
   450d4:      	mov	w21, w0
   450d8:      	adrp	x1, 0x10000
   450dc:      	add	x1, x1, #0x7bf
   450e0:      	adrp	x3, 0xf000
   450e4:      	add	x3, x3, #0x40c
   450e8:      	mov	w0, #0x13               // =19
   450ec:      	mov	w2, #0xb68              // =2920
   450f0:      	b	0x43764 <__cfi_check+0xe764>
   450f4:      	adrp	x21, 0x78000
   450f8:      	ldr	w0, [x21, #0x78]
   450fc:      	cmn	w0, #0x1
   45100:      	b.eq	0x45868 <__cfi_check+0x10868>
   45104:      	mov	w1, #0x5000000          // =83886080
   45108:      	mov	x2, xzr
   4510c:      	bl	0x72170 <remote_handle_invoke@plt>
   45110:      	mov	w21, w0
   45114:      	cbz	w0, 0x45198 <__cfi_check+0x10198>
   45118:      	adrp	x1, 0x10000
   4511c:      	add	x1, x1, #0x7bf
   45120:      	adrp	x3, 0x2e000
   45124:      	add	x3, x3, #0x11f
   45128:      	mov	w0, #0x10               // =16
   4512c:      	mov	w2, #0xbce              // =3022
   45130:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45134:      	mov	w8, #0x414              // =1044
   45138:      	movk	w8, #0x8000, lsl #16
   4513c:      	sub	w8, w8, #0x7
   45140:      	cmp	w21, w8
   45144:      	b.ne	0x458a4 <__cfi_check+0x108a4>
   45148:      	adrp	x19, 0x10000
   4514c:      	add	x19, x19, #0x7bf
   45150:      	adrp	x3, 0x21000
   45154:      	add	x3, x3, #0x2ef
   45158:      	mov	w0, #0x10               // =16
   4515c:      	mov	x1, x19
   45160:      	mov	w2, #0xbce              // =3022
   45164:      	bl	0x720b0 <HAP_debug_runtime@plt>
   45168:      	adrp	x3, 0x13000
   4516c:      	add	x3, x3, #0x9f9
   45170:      	adrp	x4, 0x2c000
   45174:      	add	x4, x4, #0xa14
   45178:      	mov	w0, #0x2                // =2
   4517c:      	mov	x1, x19
   45180:      	mov	w2, #0xbcf              // =3023
   45184:      	mov	w5, w20
   45188:      	mov	x6, x22
   4518c:      	bl	0x720a0 <HAP_debug_v2@plt>
   45190:      	mov	w21, wzr
   45194:      	b	0x448a0 <__cfi_check+0xf8a0>
   45198:      	mov	w21, #0x200             // =512
   4519c:      	b	0x45888 <__cfi_check+0x10888>
   451a0:      	adrp	x1, 0x10000
   451a4:      	add	x1, x1, #0x7bf
