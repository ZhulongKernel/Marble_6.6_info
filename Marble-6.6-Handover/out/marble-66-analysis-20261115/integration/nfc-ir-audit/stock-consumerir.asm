
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ir-audit/stock/lib64/hw/consumerir.qcom.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000001000 <.text>:
    1000: d503245f     	bti	c
    1004: b0000000     	adrp	x0, 0x2000
    1008: 91000000     	add	x0, x0, #0x0
    100c: 14000189     	b	0x1630 <__cxa_finalize@plt>
    1010: d503245f     	bti	c
    1014: d65f03c0     	ret
    1018: d503245f     	bti	c
    101c: 17fffffd     	b	0x1010 <.text+0x10>
    1020: d503233f     	paciasp
    1024: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1028: a9014ff4     	stp	x20, x19, [sp, #0x10]
    102c: 910003fd     	mov	x29, sp
    1030: aa0103e8     	mov	x8, x1
    1034: f0ffffe1     	adrp	x1, 0x0
    1038: aa0003f4     	mov	x20, x0
    103c: 911fb421     	add	x1, x1, #0x7ed
    1040: aa0803e0     	mov	x0, x8
    1044: aa0203f3     	mov	x19, x2
    1048: 9400017e     	bl	0x1640 <strcmp@plt>
    104c: 34000060     	cbz	w0, 0x1058 <.text+0x58>
    1050: 128002a0     	mov	w0, #-0x16              // =-22
    1054: 1400001c     	b	0x10c4 <.text+0xc4>
    1058: b40003f3     	cbz	x19, 0x10d4 <.text+0xd4>
    105c: 52801700     	mov	w0, #0xb8               // =184
    1060: 9400017c     	bl	0x1650 <malloc@plt>
    1064: aa0003e8     	mov	x8, x0
    1068: 6f00e400     	movi	v0.2d, #0000000000000000
    106c: f0ffffe9     	adrp	x9, 0x0
    1070: 9000000a     	adrp	x10, 0x1000 <.text>
    1074: 9000000b     	adrp	x11, 0x1000 <.text>
    1078: ad038100     	stp	q0, q0, [x8, #0x70]
    107c: ad008100     	stp	q0, q0, [x8, #0x10]
    1080: ad018100     	stp	q0, q0, [x8, #0x30]
    1084: ad028100     	stp	q0, q0, [x8, #0x50]
    1088: ad048100     	stp	q0, q0, [x8, #0x90]
    108c: fd439d20     	ldr	d0, [x9, #0x738]
    1090: 9103c14a     	add	x10, x10, #0xf0
    1094: 9104416b     	add	x11, x11, #0x110
    1098: 90000009     	adrp	x9, 0x1000 <.text>
    109c: a9072d0a     	stp	x10, x11, [x8, #0x70]
    10a0: 9000000a     	adrp	x10, 0x1000 <.text>
    10a4: 2a1f03e0     	mov	w0, wzr
    10a8: 9116f129     	add	x9, x9, #0x5bc
    10ac: 9117214a     	add	x10, x10, #0x5c8
    10b0: f900591f     	str	xzr, [x8, #0xb0]
    10b4: f9000514     	str	x20, [x8, #0x8]
    10b8: a9082909     	stp	x9, x10, [x8, #0x80]
    10bc: fd000100     	str	d0, [x8]
    10c0: f9000268     	str	x8, [x19]
    10c4: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    10c8: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    10cc: d50323bf     	autiasp
    10d0: d65f03c0     	ret
    10d4: f0ffffe1     	adrp	x1, 0x0
    10d8: f0ffffe2     	adrp	x2, 0x0
    10dc: 911d0021     	add	x1, x1, #0x740
    10e0: 9120a042     	add	x2, x2, #0x828
    10e4: 528000c0     	mov	w0, #0x6                // =6
    10e8: 9400015e     	bl	0x1660 <__android_log_print@plt>
    10ec: 17ffffd9     	b	0x1050 <.text+0x50>
    10f0: d503233f     	paciasp
    10f4: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    10f8: 910003fd     	mov	x29, sp
    10fc: 9400015d     	bl	0x1670 <free@plt>
    1100: 2a1f03e0     	mov	w0, wzr
    1104: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1108: d50323bf     	autiasp
    110c: d65f03c0     	ret
    1110: d503233f     	paciasp
    1114: d101c3ff     	sub	sp, sp, #0x70
    1118: a9017bfd     	stp	x29, x30, [sp, #0x10]
    111c: a9026ffc     	stp	x28, x27, [sp, #0x20]
    1120: a90367fa     	stp	x26, x25, [sp, #0x30]
    1124: a9045ff8     	stp	x24, x23, [sp, #0x40]
    1128: a90557f6     	stp	x22, x21, [sp, #0x50]
    112c: a9064ff4     	stp	x20, x19, [sp, #0x60]
    1130: 910043fd     	add	x29, sp, #0x10
    1134: d53bd05a     	mrs	x26, TPIDR_EL0
    1138: f9401748     	ldr	x8, [x26, #0x28]
    113c: 2a0303f8     	mov	w24, w3
    1140: 937e7f00     	sbfiz	x0, x24, #2, #32
    1144: aa0203f5     	mov	x21, x2
    1148: 2a0103f7     	mov	w23, w1
    114c: f90007e8     	str	x8, [sp, #0x8]
    1150: 94000140     	bl	0x1650 <malloc@plt>
    1154: b4000440     	cbz	x0, 0x11dc <.text+0x1dc>
    1158: aa0003f3     	mov	x19, x0
    115c: f0ffffe0     	adrp	x0, 0x0
    1160: 911ea800     	add	x0, x0, #0x7aa
    1164: 52800041     	mov	w1, #0x2                // =2
    1168: 94000146     	bl	0x1680 <__open_2@plt>
    116c: 37f80460     	tbnz	w0, #0x1f, 0x11f8 <.text+0x1f8>
    1170: 2a0003f4     	mov	w20, w0
    1174: 710006ff     	cmp	w23, #0x1
    1178: 5400054b     	b.lt	0x1220 <.text+0x220>
    117c: 7100071f     	cmp	w24, #0x1
    1180: 540005ab     	b.lt	0x1234 <.text+0x234>
    1184: aa1f03e8     	mov	x8, xzr
    1188: aa1f03e9     	mov	x9, xzr
    118c: 2a1803ea     	mov	w10, w24
    1190: 12800083     	mov	w3, #-0x5               // =-5
    1194: b8686aab     	ldr	w11, [x21, x8]
    1198: 91000529     	add	x9, x9, #0x1
    119c: eb0a013f     	cmp	x9, x10
    11a0: 0b030163     	add	w3, w11, w3
    11a4: b8286a63     	str	w3, [x19, x8]
    11a8: 91001108     	add	x8, x8, #0x4
    11ac: 54ffff41     	b.ne	0x1194 <.text+0x194>
    11b0: 52822248     	mov	w8, #0x1112             // =4370
    11b4: 72a00228     	movk	w8, #0x11, lsl #16
    11b8: 6b08007f     	cmp	w3, w8
    11bc: 540003eb     	b.lt	0x1238 <.text+0x238>
    11c0: f0ffffe1     	adrp	x1, 0x0
    11c4: f0ffffe2     	adrp	x2, 0x0
    11c8: 911d0021     	add	x1, x1, #0x740
    11cc: 911e2042     	add	x2, x2, #0x788
    11d0: 528000c0     	mov	w0, #0x6                // =6
    11d4: 94000123     	bl	0x1660 <__android_log_print@plt>
    11d8: 14000091     	b	0x141c <.text+0x41c>
    11dc: f0ffffe1     	adrp	x1, 0x0
    11e0: f0ffffe2     	adrp	x2, 0x0
    11e4: 911d0021     	add	x1, x1, #0x740
    11e8: 9121ac42     	add	x2, x2, #0x86b
    11ec: 528000c0     	mov	w0, #0x6                // =6
    11f0: 9400011c     	bl	0x1660 <__android_log_print@plt>
    11f4: 1400008e     	b	0x142c <.text+0x42c>
    11f8: f0ffffe1     	adrp	x1, 0x0
    11fc: f0ffffe2     	adrp	x2, 0x0
    1200: 911d0021     	add	x1, x1, #0x740
    1204: 91201442     	add	x2, x2, #0x805
    1208: 52800060     	mov	w0, #0x3                // =3
    120c: 94000115     	bl	0x1660 <__android_log_print@plt>
    1210: aa1303e0     	mov	x0, x19
    1214: 94000117     	bl	0x1670 <free@plt>
    1218: 128001a0     	mov	w0, #-0xe               // =-14
    121c: 14000085     	b	0x1430 <.text+0x430>
    1220: f0ffffe1     	adrp	x1, 0x0
    1224: f0ffffe2     	adrp	x2, 0x0
    1228: 911d0021     	add	x1, x1, #0x740
    122c: 911d3842     	add	x2, x2, #0x74e
    1230: 14000079     	b	0x1414 <.text+0x414>
    1234: 12800083     	mov	w3, #-0x5               // =-5
    1238: 5280f008     	mov	w8, #0x780              // =1920
    123c: 5289ba69     	mov	w9, #0x4dd3             // =19923
    1240: 72a20c49     	movk	w9, #0x1062, lsl #16
    1244: 1b087c7b     	mul	w27, w3, w8
    1248: 9b297f79     	smull	x25, w27, w9
    124c: d37fff36     	lsr	x22, x25, #63
    1250: 9366ff28     	asr	x8, x25, #38
    1254: 0b16011c     	add	w28, w8, w22
    1258: 93407f80     	sxtw	x0, w28
    125c: 940000fd     	bl	0x1650 <malloc@plt>
    1260: b4000d20     	cbz	x0, 0x1404 <.text+0x404>
    1264: 710002ff     	cmp	w23, #0x0
    1268: 9369ff28     	asr	x8, x25, #41
    126c: 1a97a6e9     	cinc	w9, w23, lt
    1270: 72000b9f     	tst	w28, #0x7
    1274: 0b160108     	add	w8, w8, w22
    1278: 1a880508     	cinc	w8, w8, ne
    127c: aa0003f5     	mov	x21, x0
    1280: 7200251f     	tst	w8, #0x3ff
    1284: b90003e9     	str	w9, [sp]
    1288: 540000c0     	b.eq	0x12a0 <.text+0x2a0>
    128c: 110ffd09     	add	w9, w8, #0x3ff
    1290: 7100011f     	cmp	w8, #0x0
    1294: 1a88b128     	csel	w8, w9, w8, lt
    1298: 12165508     	and	w8, w8, #0xfffffc00
    129c: 11100108     	add	w8, w8, #0x400
    12a0: 937e7d19     	sbfiz	x25, x8, #2, #32
    12a4: aa1903e0     	mov	x0, x25
    12a8: b90007e8     	str	w8, [sp, #0x4]
    12ac: 940000e9     	bl	0x1650 <malloc@plt>
    12b0: b4000da0     	cbz	x0, 0x1464 <.text+0x464>
    12b4: 2a1f03e1     	mov	w1, wzr
    12b8: aa1903e2     	mov	x2, x25
    12bc: aa0003f6     	mov	x22, x0
    12c0: 940000f4     	bl	0x1690 <memset@plt>
    12c4: 710fa37f     	cmp	w27, #0x3e8
    12c8: 540011eb     	b.lt	0x1504 <.text+0x504>
    12cc: 51000788     	sub	w8, w28, #0x1
    12d0: 7100031f     	cmp	w24, #0x0
    12d4: 2a1c03e9     	mov	w9, w28
    12d8: 2a1f03ea     	mov	w10, wzr
    12dc: 54000dcd     	b.le	0x1494 <.text+0x494>
    12e0: b94003e2     	ldr	w2, [sp]
    12e4: 52898000     	mov	w0, #0x4c00             // =19456
    12e8: 72a003a0     	movk	w0, #0x1d, lsl #16
    12ec: 5290a3e1     	mov	w1, #0x851f             // =34079
    12f0: 0b820400     	add	w0, w0, w2, asr #1
    12f4: 1ad70c00     	sdiv	w0, w0, w23
    12f8: 0b000802     	add	w2, w0, w0, lsl #2
    12fc: 72aa3d61     	movk	w1, #0x51eb, lsl #16
    1300: 531f7842     	lsl	w2, w2, #1
    1304: 9b217c41     	smull	x1, w2, w1
    1308: 52911130     	mov	w16, #0x8889            // =34953
    130c: d37ffc22     	lsr	x2, x1, #63
    1310: 9363fc21     	asr	x1, x1, #35
    1314: 2a1f03ec     	mov	w12, wzr
    1318: aa1f03eb     	mov	x11, xzr
    131c: 2a1803ed     	mov	w13, w24
    1320: 528003ee     	mov	w14, #0x1f              // =31
    1324: 52807d0f     	mov	w15, #0x3e8             // =1000
    1328: 72b11110     	movk	w16, #0x8888, lsl #16
    132c: 52800031     	mov	w17, #0x1               // =1
    1330: 0b020021     	add	w1, w1, w2
    1334: 528003e3     	mov	w3, #0x1f               // =31
    1338: aa1503e2     	mov	x2, x21
    133c: 1400000c     	b	0x136c <.text+0x36c>
    1340: 71000463     	subs	w3, w3, #0x1
    1344: 1a9fa7e4     	cset	w4, lt
    1348: eb08017f     	cmp	x11, x8
    134c: 1a9f17e5     	cset	w5, eq
    1350: 2a0400a4     	orr	w4, w5, w4
    1354: 9100056b     	add	x11, x11, #0x1
    1358: 7100009f     	cmp	w4, #0x0
    135c: 1a8311c3     	csel	w3, w14, w3, ne
    1360: eb09017f     	cmp	x11, x9
    1364: 0b04014a     	add	w10, w10, w4
    1368: 54000ce0     	b.eq	0x1504 <.text+0x504>
    136c: 1b0f7d65     	mul	w5, w11, w15
    1370: 9bb07ca5     	umull	x5, w5, w16
    1374: aa1f03e4     	mov	x4, xzr
    1378: d36afca5     	lsr	x5, x5, #42
    137c: b8647a66     	ldr	w6, [x19, x4, lsl #2]
    1380: 6b0600bf     	cmp	w5, w6
    1384: 540000ed     	b.le	0x13a0 <.text+0x3a0>
    1388: 91000484     	add	x4, x4, #0x1
    138c: eb0d009f     	cmp	x4, x13
    1390: 54ffff61     	b.ne	0x137c <.text+0x37c>
    1394: 38401444     	ldrb	w4, [x2], #0x1
    1398: 35000284     	cbnz	w4, 0x13e8 <.text+0x3e8>
    139c: 17ffffe9     	b	0x1340 <.text+0x340>
    13a0: 37000104     	tbnz	w4, #0x0, 0x13c0 <.text+0x3c0>
    13a4: 6b01019f     	cmp	w12, w1
    13a8: 1100058c     	add	w12, w12, #0x1
    13ac: 5400014a     	b.ge	0x13d4 <.text+0x3d4>
    13b0: 382b6ab1     	strb	w17, [x21, x11]
    13b4: 38401444     	ldrb	w4, [x2], #0x1
    13b8: 35000184     	cbnz	w4, 0x13e8 <.text+0x3e8>
    13bc: 17ffffe1     	b	0x1340 <.text+0x340>
    13c0: 2a1f03ec     	mov	w12, wzr
    13c4: 382b6abf     	strb	wzr, [x21, x11]
    13c8: 38401444     	ldrb	w4, [x2], #0x1
    13cc: 350000e4     	cbnz	w4, 0x13e8 <.text+0x3e8>
    13d0: 17ffffdc     	b	0x1340 <.text+0x340>
    13d4: 6b00019f     	cmp	w12, w0
    13d8: 382b6abf     	strb	wzr, [x21, x11]
    13dc: 1a8c03ec     	csel	w12, wzr, w12, eq
    13e0: 38401444     	ldrb	w4, [x2], #0x1
    13e4: 34fffae4     	cbz	w4, 0x1340 <.text+0x340>
    13e8: 2a0a03e4     	mov	w4, w10
    13ec: d37ef484     	lsl	x4, x4, #2
    13f0: b8646ac5     	ldr	w5, [x22, x4]
    13f4: 1ac32226     	lsl	w6, w17, w3
    13f8: 2a0600a5     	orr	w5, w5, w6
    13fc: b8246ac5     	str	w5, [x22, x4]
    1400: 17ffffd0     	b	0x1340 <.text+0x340>
    1404: f0ffffe1     	adrp	x1, 0x0
    1408: f0ffffe2     	adrp	x2, 0x0
    140c: 911d0021     	add	x1, x1, #0x740
    1410: 91213842     	add	x2, x2, #0x84e
    1414: 528000c0     	mov	w0, #0x6                // =6
    1418: 94000092     	bl	0x1660 <__android_log_print@plt>
    141c: 2a1403e0     	mov	w0, w20
    1420: 940000a0     	bl	0x16a0 <close@plt>
    1424: aa1303e0     	mov	x0, x19
    1428: 94000092     	bl	0x1670 <free@plt>
    142c: 128002a0     	mov	w0, #-0x16              // =-22
    1430: f9401748     	ldr	x8, [x26, #0x28]
    1434: f94007e9     	ldr	x9, [sp, #0x8]
    1438: eb09011f     	cmp	x8, x9
    143c: 54000be1     	b.ne	0x15b8 <.text+0x5b8>
    1440: a9464ff4     	ldp	x20, x19, [sp, #0x60]
    1444: a94557f6     	ldp	x22, x21, [sp, #0x50]
    1448: a9445ff8     	ldp	x24, x23, [sp, #0x40]
    144c: a94367fa     	ldp	x26, x25, [sp, #0x30]
    1450: a9426ffc     	ldp	x28, x27, [sp, #0x20]
    1454: a9417bfd     	ldp	x29, x30, [sp, #0x10]
    1458: 9101c3ff     	add	sp, sp, #0x70
    145c: d50323bf     	autiasp
    1460: d65f03c0     	ret
    1464: f0ffffe1     	adrp	x1, 0x0
    1468: f0ffffe2     	adrp	x2, 0x0
    146c: 911d0021     	add	x1, x1, #0x740
    1470: 911f3c42     	add	x2, x2, #0x7cf
    1474: 528000c0     	mov	w0, #0x6                // =6
    1478: 9400007a     	bl	0x1660 <__android_log_print@plt>
    147c: 2a1403e0     	mov	w0, w20
    1480: 94000088     	bl	0x16a0 <close@plt>
    1484: aa1303e0     	mov	x0, x19
    1488: 9400007a     	bl	0x1670 <free@plt>
    148c: aa1503e0     	mov	x0, x21
    1490: 17ffffe6     	b	0x1428 <.text+0x428>
    1494: aa1f03eb     	mov	x11, xzr
    1498: 910006ac     	add	x12, x21, #0x1
    149c: 528003ed     	mov	w13, #0x1f              // =31
    14a0: 5280002e     	mov	w14, #0x1               // =1
    14a4: 528003ef     	mov	w15, #0x1f              // =31
    14a8: 72001e1f     	tst	w16, #0xff
    14ac: 54000121     	b.ne	0x14d0 <.text+0x4d0>
    14b0: 1400000e     	b	0x14e8 <.text+0x4e8>
    14b4: 2a100231     	orr	w17, w17, w16
    14b8: 38401590     	ldrb	w16, [x12], #0x1
    14bc: 7100023f     	cmp	w17, #0x0
    14c0: 0b11014a     	add	w10, w10, w17
    14c4: 1a8f11af     	csel	w15, w13, w15, ne
    14c8: 72001e1f     	tst	w16, #0xff
    14cc: 540000e0     	b.eq	0x14e8 <.text+0x4e8>
    14d0: 2a0a03f0     	mov	w16, w10
    14d4: d37ef610     	lsl	x16, x16, #2
    14d8: b8706ad1     	ldr	w17, [x22, x16]
    14dc: 1acf21c0     	lsl	w0, w14, w15
    14e0: 2a000231     	orr	w17, w17, w0
    14e4: b8306ad1     	str	w17, [x22, x16]
    14e8: 710005ef     	subs	w15, w15, #0x1
    14ec: 1a9fa7f0     	cset	w16, lt
    14f0: eb08017f     	cmp	x11, x8
    14f4: 9100056b     	add	x11, x11, #0x1
    14f8: 1a9f17f1     	cset	w17, eq
    14fc: eb09017f     	cmp	x11, x9
    1500: 54fffda1     	b.ne	0x14b4 <.text+0x4b4>
    1504: 528d2221     	mov	w1, #0x6911             // =26897
    1508: 910013e2     	add	x2, sp, #0x4
    150c: 72a80081     	movk	w1, #0x4004, lsl #16
    1510: 2a1403e0     	mov	w0, w20
    1514: 94000067     	bl	0x16b0 <ioctl@plt>
    1518: 37f80260     	tbnz	w0, #0x1f, 0x1564 <.text+0x564>
    151c: b98007e2     	ldrsw	x2, [sp, #0x4]
    1520: 92800003     	mov	x3, #-0x1               // =-1
    1524: 2a1403e0     	mov	w0, w20
    1528: aa1603e1     	mov	x1, x22
    152c: 94000065     	bl	0x16c0 <__write_chk@plt>
    1530: b94007e8     	ldr	w8, [sp, #0x4]
    1534: 6b00011f     	cmp	w8, w0
    1538: 54000201     	b.ne	0x1578 <.text+0x578>
    153c: aa1603e0     	mov	x0, x22
    1540: 9400004c     	bl	0x1670 <free@plt>
    1544: 2a1403e0     	mov	w0, w20
    1548: 94000056     	bl	0x16a0 <close@plt>
    154c: aa1303e0     	mov	x0, x19
    1550: 94000048     	bl	0x1670 <free@plt>
    1554: aa1503e0     	mov	x0, x21
    1558: 94000046     	bl	0x1670 <free@plt>
    155c: 2a1f03e0     	mov	w0, wzr
    1560: 17ffffb4     	b	0x1430 <.text+0x430>
    1564: f0ffffe1     	adrp	x1, 0x0
    1568: f0ffffe2     	adrp	x2, 0x0
    156c: 911d0021     	add	x1, x1, #0x740
    1570: 911dbc42     	add	x2, x2, #0x76f
    1574: 14000005     	b	0x1588 <.text+0x588>
    1578: f0ffffe1     	adrp	x1, 0x0
    157c: f0ffffe2     	adrp	x2, 0x0
    1580: 911d0021     	add	x1, x1, #0x740
    1584: 911ed842     	add	x2, x2, #0x7b6
    1588: 52800060     	mov	w0, #0x3                // =3
    158c: 94000035     	bl	0x1660 <__android_log_print@plt>
    1590: aa1603e0     	mov	x0, x22
    1594: 94000037     	bl	0x1670 <free@plt>
    1598: 2a1403e0     	mov	w0, w20
    159c: 94000041     	bl	0x16a0 <close@plt>
    15a0: aa1303e0     	mov	x0, x19
    15a4: 94000033     	bl	0x1670 <free@plt>
    15a8: aa1503e0     	mov	x0, x21
    15ac: 94000031     	bl	0x1670 <free@plt>
    15b0: 12800000     	mov	w0, #-0x1               // =-1
    15b4: 17ffff9f     	b	0x1430 <.text+0x430>
    15b8: 94000046     	bl	0x16d0 <__stack_chk_fail@plt>
    15bc: d503245f     	bti	c
    15c0: 528000c0     	mov	w0, #0x6                // =6
    15c4: d65f03c0     	ret
    15c8: d503233f     	paciasp
    15cc: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    15d0: f9000bf3     	str	x19, [sp, #0x10]
    15d4: 910003fd     	mov	x29, sp
    15d8: f100183f     	cmp	x1, #0x6
    15dc: 528000c8     	mov	w8, #0x6                // =6
    15e0: 9a883033     	csel	x19, x1, x8, lo
    15e4: f0ffffe1     	adrp	x1, 0x0
    15e8: aa0203e0     	mov	x0, x2
    15ec: d37df262     	lsl	x2, x19, #3
    15f0: 9122a021     	add	x1, x1, #0x8a8
    15f4: 9400003b     	bl	0x16e0 <memcpy@plt>
    15f8: 2a1303e0     	mov	w0, w19
    15fc: f9400bf3     	ldr	x19, [sp, #0x10]
    1600: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1604: d50323bf     	autiasp
    1608: d65f03c0     	ret

Disassembly of section .plt:

0000000000001610 <.plt>:
    1610: d503245f     	bti	c
    1614: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    1618: b0000010     	adrp	x16, 0x2000
    161c: f940f611     	ldr	x17, [x16, #0x1e8]
    1620: 9107a210     	add	x16, x16, #0x1e8
    1624: d61f0220     	br	x17
    1628: d503201f     	nop
    162c: d503201f     	nop

0000000000001630 <__cxa_finalize@plt>:
    1630: b0000010     	adrp	x16, 0x2000
    1634: f940fa11     	ldr	x17, [x16, #0x1f0]
    1638: 9107c210     	add	x16, x16, #0x1f0
    163c: d61f0220     	br	x17

0000000000001640 <strcmp@plt>:
    1640: b0000010     	adrp	x16, 0x2000
    1644: f940fe11     	ldr	x17, [x16, #0x1f8]
    1648: 9107e210     	add	x16, x16, #0x1f8
    164c: d61f0220     	br	x17

0000000000001650 <malloc@plt>:
    1650: b0000010     	adrp	x16, 0x2000
    1654: f9410211     	ldr	x17, [x16, #0x200]
    1658: 91080210     	add	x16, x16, #0x200
    165c: d61f0220     	br	x17

0000000000001660 <__android_log_print@plt>:
    1660: b0000010     	adrp	x16, 0x2000
    1664: f9410611     	ldr	x17, [x16, #0x208]
    1668: 91082210     	add	x16, x16, #0x208
    166c: d61f0220     	br	x17

0000000000001670 <free@plt>:
    1670: b0000010     	adrp	x16, 0x2000
    1674: f9410a11     	ldr	x17, [x16, #0x210]
    1678: 91084210     	add	x16, x16, #0x210
    167c: d61f0220     	br	x17

0000000000001680 <__open_2@plt>:
    1680: b0000010     	adrp	x16, 0x2000
    1684: f9410e11     	ldr	x17, [x16, #0x218]
    1688: 91086210     	add	x16, x16, #0x218
    168c: d61f0220     	br	x17

0000000000001690 <memset@plt>:
    1690: b0000010     	adrp	x16, 0x2000
    1694: f9411211     	ldr	x17, [x16, #0x220]
    1698: 91088210     	add	x16, x16, #0x220
    169c: d61f0220     	br	x17

00000000000016a0 <close@plt>:
    16a0: b0000010     	adrp	x16, 0x2000
    16a4: f9411611     	ldr	x17, [x16, #0x228]
    16a8: 9108a210     	add	x16, x16, #0x228
    16ac: d61f0220     	br	x17

00000000000016b0 <ioctl@plt>:
    16b0: b0000010     	adrp	x16, 0x2000
    16b4: f9411a11     	ldr	x17, [x16, #0x230]
    16b8: 9108c210     	add	x16, x16, #0x230
    16bc: d61f0220     	br	x17

00000000000016c0 <__write_chk@plt>:
    16c0: b0000010     	adrp	x16, 0x2000
    16c4: f9411e11     	ldr	x17, [x16, #0x238]
    16c8: 9108e210     	add	x16, x16, #0x238
    16cc: d61f0220     	br	x17

00000000000016d0 <__stack_chk_fail@plt>:
    16d0: b0000010     	adrp	x16, 0x2000
    16d4: f9412211     	ldr	x17, [x16, #0x240]
    16d8: 91090210     	add	x16, x16, #0x240
    16dc: d61f0220     	br	x17

00000000000016e0 <memcpy@plt>:
    16e0: b0000010     	adrp	x16, 0x2000
    16e4: f9412611     	ldr	x17, [x16, #0x248]
    16e8: 91092210     	add	x16, x16, #0x248
    16ec: d61f0220     	br	x17
