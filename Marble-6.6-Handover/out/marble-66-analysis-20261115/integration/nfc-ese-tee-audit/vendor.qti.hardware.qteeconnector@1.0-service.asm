
<WORKSPACE_ROOT>/out/marble-66-analysis-20261115/integration/nfc-ese-tee-audit/inputs/bin/hw/vendor.qti.hardware.qteeconnector@1.0-service:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000001000 <.text>:
    1000: d503249f     	bti	j
    1004: d280001d     	mov	x29, #0x0               // =0
    1008: d280001e     	mov	x30, #0x0               // =0
    100c: 910003e0     	mov	x0, sp
    1010: 14000001     	b	0x1014 <.text+0x14>
    1014: d503233f     	paciasp
    1018: d100c3ff     	sub	sp, sp, #0x30
    101c: a9027bfd     	stp	x29, x30, [sp, #0x20]
    1020: 910083fd     	add	x29, sp, #0x20
    1024: d0000008     	adrp	x8, 0x3000
    1028: d0000009     	adrp	x9, 0x3000
    102c: d000000a     	adrp	x10, 0x3000
    1030: 91000108     	add	x8, x8, #0x0
    1034: 91004129     	add	x9, x9, #0x10
    1038: 9100814a     	add	x10, x10, #0x20
    103c: a900a7e8     	stp	x8, x9, [sp, #0x8]
    1040: f9000fea     	str	x10, [sp, #0x18]
    1044: d0000002     	adrp	x2, 0x3000
    1048: f9415c42     	ldr	x2, [x2, #0x2b8]
    104c: 910023e3     	add	x3, sp, #0x8
    1050: aa1f03e1     	mov	x1, xzr
    1054: 94000427     	bl	0x20f0 <__libc_init@plt>
    1058: d503233f     	paciasp
    105c: a9bf7bfd     	stp	x29, x30, [sp, #-0x10]!
    1060: 910003fd     	mov	x29, sp
    1064: b40000e0     	cbz	x0, 0x1080 <.text+0x80>
    1068: 39400008     	ldrb	w8, [x0]
    106c: 7100151f     	cmp	w8, #0x5
    1070: 54000083     	b.lo	0x1080 <.text+0x80>
    1074: a8c17bfd     	ldp	x29, x30, [sp], #0x10
    1078: d50323bf     	autiasp
    107c: d65f03c0     	ret
    1080: 52800040     	mov	w0, #0x2                // =2
    1084: 94000421     	bl	0x2108 <abort@plt>
    1088: d503233f     	paciasp
    108c: d10203ff     	sub	sp, sp, #0x80
    1090: a9047bfd     	stp	x29, x30, [sp, #0x40]
    1094: a9055ff8     	stp	x24, x23, [sp, #0x50]
    1098: a90657f6     	stp	x22, x21, [sp, #0x60]
    109c: a9074ff4     	stp	x20, x19, [sp, #0x70]
    10a0: 910103fd     	add	x29, sp, #0x40
    10a4: d53bd057     	mrs	x23, TPIDR_EL0
    10a8: f94016e8     	ldr	x8, [x23, #0x28]
    10ac: 52840000     	mov	w0, #0x2000             // =8192
    10b0: f81f83a8     	stur	x8, [x29, #-0x8]
    10b4: 910063e8     	add	x8, sp, #0x18
    10b8: 9400041a     	bl	0x2120 <_ZN7android8hardware12ProcessState16initWithMmapSizeEm@plt>
    10bc: f9400fe8     	ldr	x8, [sp, #0x18]
    10c0: b40001a8     	cbz	x8, 0x10f4 <.text+0xf4>
    10c4: f9400109     	ldr	x9, [x8]
    10c8: d29ef500     	mov	x0, #0xf7a8             // =63400
    10cc: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    10d0: f2ca35e0     	movk	x0, #0x51af, lsl #32
    10d4: f85e8129     	ldur	x9, [x9, #-0x18]
    10d8: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    10dc: 8b090113     	add	x19, x8, x9
    10e0: f9400261     	ldr	x1, [x19]
    10e4: 94000415     	bl	0x2138 <__cfi_slowpath@plt>
    10e8: 910063e1     	add	x1, sp, #0x18
    10ec: aa1303e0     	mov	x0, x19
    10f0: 94000418     	bl	0x2150 <_ZNK7android7RefBase9decStrongEPKv@plt>
    10f4: 52800140     	mov	w0, #0xa                // =10
    10f8: 52800021     	mov	w1, #0x1                // =1
    10fc: 9400041b     	bl	0x2168 <_ZN7android8hardware22configureRpcThreadpoolEmb@plt>
    1100: 528001c8     	mov	w8, #0xe                // =14
    1104: 528cac89     	mov	w9, #0x6564             // =25956
    1108: 528eac2a     	mov	w10, #0x7561            // =30049
    110c: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    1110: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    1114: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    1118: 390083e8     	strb	w8, [sp, #0x20]
    111c: 910043e8     	add	x8, sp, #0x10
    1120: 910083e0     	add	x0, sp, #0x20
    1124: 52800021     	mov	w1, #0x1                // =1
    1128: f9000bff     	str	xzr, [sp, #0x10]
    112c: f9001bff     	str	xzr, [sp, #0x30]
    1130: b80213e9     	stur	w9, [sp, #0x21]
    1134: b90027ea     	str	w10, [sp, #0x24]
    1138: 3900a3ff     	strb	wzr, [sp, #0x28]
    113c: 94000411     	bl	0x2180 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    1140: 394083e8     	ldrb	w8, [sp, #0x20]
    1144: 36000068     	tbz	w8, #0x0, 0x1150 <.text+0x150>
    1148: f9401be0     	ldr	x0, [sp, #0x30]
    114c: 94000413     	bl	0x2198 <_ZdlPv@plt>
    1150: f9400bf3     	ldr	x19, [sp, #0x10]
    1154: b4000473     	cbz	x19, 0x11e0 <.text+0x1e0>
    1158: f9400261     	ldr	x1, [x19]
    115c: d29d2c00     	mov	x0, #0xe960             // =59744
    1160: f2b24420     	movk	x0, #0x9221, lsl #16
    1164: f2d7de40     	movk	x0, #0xbef2, lsl #32
    1168: f2e5c4c0     	movk	x0, #0x2e26, lsl #48
    116c: 940003f3     	bl	0x2138 <__cfi_slowpath@plt>
    1170: 528cac89     	mov	w9, #0x6564             // =25956
    1174: 528eac2a     	mov	w10, #0x7561            // =30049
    1178: 528001c8     	mov	w8, #0xe                // =14
    117c: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    1180: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    1184: 910083e1     	add	x1, sp, #0x20
    1188: aa1303e0     	mov	x0, x19
    118c: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    1190: f9001bff     	str	xzr, [sp, #0x30]
    1194: 390083e8     	strb	w8, [sp, #0x20]
    1198: b80213e9     	stur	w9, [sp, #0x21]
    119c: b90027ea     	str	w10, [sp, #0x24]
    11a0: 3900a3ff     	strb	wzr, [sp, #0x28]
    11a4: 94000403     	bl	0x21b0 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE@plt>
    11a8: 394083e8     	ldrb	w8, [sp, #0x20]
    11ac: 2a0003f3     	mov	w19, w0
    11b0: 36000068     	tbz	w8, #0x0, 0x11bc <.text+0x1bc>
    11b4: f9401be0     	ldr	x0, [sp, #0x30]
    11b8: 940003f8     	bl	0x2198 <_ZdlPv@plt>
    11bc: 34000213     	cbz	w19, 0x11fc <.text+0x1fc>
    11c0: f0ffffe1     	adrp	x1, 0x0
    11c4: f0ffffe2     	adrp	x2, 0x0
    11c8: 9138e421     	add	x1, x1, #0xe39
    11cc: 91399c42     	add	x2, x2, #0xe67
    11d0: 528000c0     	mov	w0, #0x6                // =6
    11d4: 2a1303e3     	mov	w3, w19
    11d8: 940003fc     	bl	0x21c8 <__android_log_print@plt>
    11dc: 140000c7     	b	0x14f8 <.text+0x4f8>
    11e0: f0ffffe1     	adrp	x1, 0x0
    11e4: f0ffffe2     	adrp	x2, 0x0
    11e8: 9138e421     	add	x1, x1, #0xe39
    11ec: 91369c42     	add	x2, x2, #0xda7
    11f0: 528000c0     	mov	w0, #0x6                // =6
    11f4: 940003f5     	bl	0x21c8 <__android_log_print@plt>
    11f8: 140000c0     	b	0x14f8 <.text+0x4f8>
    11fc: 528001c8     	mov	w8, #0xe                // =14
    1200: 528cac89     	mov	w9, #0x6564             // =25956
    1204: 528eac2a     	mov	w10, #0x7561            // =30049
    1208: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    120c: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    1210: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    1214: 390083e8     	strb	w8, [sp, #0x20]
    1218: 910023e8     	add	x8, sp, #0x8
    121c: 910083e0     	add	x0, sp, #0x20
    1220: 52800021     	mov	w1, #0x1                // =1
    1224: f90007ff     	str	xzr, [sp, #0x8]
    1228: f9001bff     	str	xzr, [sp, #0x30]
    122c: b80213e9     	stur	w9, [sp, #0x21]
    1230: b90027ea     	str	w10, [sp, #0x24]
    1234: 3900a3ff     	strb	wzr, [sp, #0x28]
    1238: 940003ea     	bl	0x21e0 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>
    123c: 394083e8     	ldrb	w8, [sp, #0x20]
    1240: 36000068     	tbz	w8, #0x0, 0x124c <.text+0x24c>
    1244: f9401be0     	ldr	x0, [sp, #0x30]
    1248: 940003d4     	bl	0x2198 <_ZdlPv@plt>
    124c: f94007f3     	ldr	x19, [sp, #0x8]
    1250: b4000473     	cbz	x19, 0x12dc <.text+0x2dc>
    1254: f9400261     	ldr	x1, [x19]
    1258: d2949ce0     	mov	x0, #0xa4e7             // =42215
    125c: f2b92280     	movk	x0, #0xc914, lsl #16
    1260: f2dad380     	movk	x0, #0xd69c, lsl #32
    1264: f2fc22e0     	movk	x0, #0xe117, lsl #48
    1268: 940003b4     	bl	0x2138 <__cfi_slowpath@plt>
    126c: 528cac89     	mov	w9, #0x6564             // =25956
    1270: 528eac2a     	mov	w10, #0x7561            // =30049
    1274: 528001c8     	mov	w8, #0xe                // =14
    1278: 72ac2cc9     	movk	w9, #0x6166, lsl #16
    127c: 72ae8d8a     	movk	w10, #0x746c, lsl #16
    1280: 910083e1     	add	x1, sp, #0x20
    1284: aa1303e0     	mov	x0, x19
    1288: a9027fff     	stp	xzr, xzr, [sp, #0x20]
    128c: f9001bff     	str	xzr, [sp, #0x30]
    1290: 390083e8     	strb	w8, [sp, #0x20]
    1294: b80213e9     	stur	w9, [sp, #0x21]
    1298: b90027ea     	str	w10, [sp, #0x24]
    129c: 3900a3ff     	strb	wzr, [sp, #0x28]
    12a0: 940003d6     	bl	0x21f8 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE@plt>
    12a4: 394083e8     	ldrb	w8, [sp, #0x20]
    12a8: 2a0003f3     	mov	w19, w0
    12ac: 36000068     	tbz	w8, #0x0, 0x12b8 <.text+0x2b8>
    12b0: f9401be0     	ldr	x0, [sp, #0x30]
    12b4: 940003b9     	bl	0x2198 <_ZdlPv@plt>
    12b8: 34000213     	cbz	w19, 0x12f8 <.text+0x2f8>
    12bc: f0ffffe1     	adrp	x1, 0x0
    12c0: f0ffffe2     	adrp	x2, 0x0
    12c4: 9138e421     	add	x1, x1, #0xe39
    12c8: 91399c42     	add	x2, x2, #0xe67
    12cc: 528000c0     	mov	w0, #0x6                // =6
    12d0: 2a1303e3     	mov	w3, w19
    12d4: 940003bd     	bl	0x21c8 <__android_log_print@plt>
    12d8: 1400007a     	b	0x14c0 <.text+0x4c0>
    12dc: f0ffffe1     	adrp	x1, 0x0
    12e0: f0ffffe2     	adrp	x2, 0x0
    12e4: 9138e421     	add	x1, x1, #0xe39
    12e8: 91369c42     	add	x2, x2, #0xda7
    12ec: 528000c0     	mov	w0, #0x6                // =6
    12f0: 940003b6     	bl	0x21c8 <__android_log_print@plt>
    12f4: 14000073     	b	0x14c0 <.text+0x4c0>
    12f8: f0ffffe0     	adrp	x0, 0x0
    12fc: 91355000     	add	x0, x0, #0xd54
    1300: 52800041     	mov	w1, #0x2                // =2
    1304: 940003c3     	bl	0x2210 <dlopen@plt>
    1308: b4000780     	cbz	x0, 0x13f8 <.text+0x3f8>
    130c: f0ffffe1     	adrp	x1, 0x0
    1310: 91363c21     	add	x1, x1, #0xd8f
    1314: aa0003f3     	mov	x19, x0
    1318: 940003c4     	bl	0x2228 <dlsym@plt>
    131c: aa0003f4     	mov	x20, x0
    1320: 940003c8     	bl	0x2240 <dlerror@plt>
    1324: aa0003e3     	mov	x3, x0
    1328: b40007d4     	cbz	x20, 0x1420 <.text+0x420>
    132c: b50007a3     	cbnz	x3, 0x1420 <.text+0x420>
    1330: d29e0260     	mov	x0, #0xf013             // =61459
    1334: f2b233e0     	movk	x0, #0x919f, lsl #16
    1338: f2d164c0     	movk	x0, #0x8b26, lsl #32
    133c: f2e6be80     	movk	x0, #0x35f4, lsl #48
    1340: aa1403e1     	mov	x1, x20
    1344: 9400037d     	bl	0x2138 <__cfi_slowpath@plt>
    1348: 52840040     	mov	w0, #0x2002             // =8194
    134c: d63f0280     	blr	x20
    1350: aa0003f5     	mov	x21, x0
    1354: 52800400     	mov	w0, #0x20               // =32
    1358: 940003c0     	bl	0x2258 <_Znwm@plt>
    135c: d0000008     	adrp	x8, 0x3000
    1360: aa0003f8     	mov	x24, x0
    1364: 9100c108     	add	x8, x8, #0x30
    1368: aa0003f4     	mov	x20, x0
    136c: f8008f1f     	str	xzr, [x24, #0x8]!
    1370: 91004108     	add	x8, x8, #0x10
    1374: f9000008     	str	x8, [x0]
    1378: a901541f     	stp	xzr, x21, [x0, #0x10]
    137c: b4000675     	cbz	x21, 0x1448 <.text+0x448>
    1380: f94002b6     	ldr	x22, [x21]
    1384: d2996520     	mov	x0, #0xcb29             // =52009
    1388: f2bc8720     	movk	x0, #0xe439, lsl #16
    138c: f2c0e000     	movk	x0, #0x700, lsl #32
    1390: f2e7ee80     	movk	x0, #0x3f74, lsl #48
    1394: aa1603e1     	mov	x1, x22
    1398: 94000368     	bl	0x2138 <__cfi_slowpath@plt>
    139c: f9400ac8     	ldr	x8, [x22, #0x10]
    13a0: aa1503e0     	mov	x0, x21
    13a4: d63f0100     	blr	x8
    13a8: 34000640     	cbz	w0, 0x1470 <.text+0x470>
    13ac: f0ffffe1     	adrp	x1, 0x0
    13b0: f0ffffe2     	adrp	x2, 0x0
    13b4: 2a0003e3     	mov	w3, w0
    13b8: 9138e421     	add	x1, x1, #0xe39
    13bc: 91383442     	add	x2, x2, #0xe0d
    13c0: 528000c0     	mov	w0, #0x6                // =6
    13c4: 94000381     	bl	0x21c8 <__android_log_print@plt>
    13c8: c85fff08     	ldaxr	x8, [x24]
    13cc: d1000509     	sub	x9, x8, #0x1
    13d0: c80aff09     	stlxr	w10, x9, [x24]
    13d4: 35ffffaa     	cbnz	w10, 0x13c8 <.text+0x3c8>
    13d8: b5000308     	cbnz	x8, 0x1438 <.text+0x438>
    13dc: f9400288     	ldr	x8, [x20]
    13e0: aa1403e0     	mov	x0, x20
    13e4: f9400908     	ldr	x8, [x8, #0x10]
    13e8: d63f0100     	blr	x8
    13ec: aa1403e0     	mov	x0, x20
    13f0: 940003a0     	bl	0x2270 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    13f4: 14000011     	b	0x1438 <.text+0x438>
    13f8: 94000392     	bl	0x2240 <dlerror@plt>
    13fc: f0ffffe1     	adrp	x1, 0x0
    1400: f0ffffe2     	adrp	x2, 0x0
    1404: aa0003e3     	mov	x3, x0
    1408: 9138e421     	add	x1, x1, #0xe39
    140c: 91348042     	add	x2, x2, #0xd20
    1410: 528000c0     	mov	w0, #0x6                // =6
    1414: 9400036d     	bl	0x21c8 <__android_log_print@plt>
    1418: 9400039c     	bl	0x2288 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>
    141c: 14000029     	b	0x14c0 <.text+0x4c0>
    1420: f0ffffe1     	adrp	x1, 0x0
    1424: f0ffffe2     	adrp	x2, 0x0
    1428: 9138e421     	add	x1, x1, #0xe39
    142c: 9136ec42     	add	x2, x2, #0xdbb
    1430: 528000c0     	mov	w0, #0x6                // =6
    1434: 94000365     	bl	0x21c8 <__android_log_print@plt>
    1438: aa1303e0     	mov	x0, x19
    143c: 94000399     	bl	0x22a0 <dlclose@plt>
    1440: 94000392     	bl	0x2288 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>
    1444: 1400001f     	b	0x14c0 <.text+0x4c0>
    1448: f0ffffe1     	adrp	x1, 0x0
    144c: f0ffffe2     	adrp	x2, 0x0
    1450: 9138e421     	add	x1, x1, #0xe39
    1454: 9137a842     	add	x2, x2, #0xdea
    1458: 528000c0     	mov	w0, #0x6                // =6
    145c: 9400035b     	bl	0x21c8 <__android_log_print@plt>
    1460: aa1303e0     	mov	x0, x19
    1464: 9400038f     	bl	0x22a0 <dlclose@plt>
    1468: 94000388     	bl	0x2288 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>
    146c: 1400000a     	b	0x1494 <.text+0x494>
    1470: f0ffffe1     	adrp	x1, 0x0
    1474: f0ffffe2     	adrp	x2, 0x0
    1478: 9138e421     	add	x1, x1, #0xe39
    147c: 9135c442     	add	x2, x2, #0xd71
    1480: 52800060     	mov	w0, #0x3                // =3
    1484: 94000351     	bl	0x21c8 <__android_log_print@plt>
    1488: 94000380     	bl	0x2288 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>
    148c: aa1303e0     	mov	x0, x19
    1490: 94000384     	bl	0x22a0 <dlclose@plt>
    1494: c85fff08     	ldaxr	x8, [x24]
    1498: d1000509     	sub	x9, x8, #0x1
    149c: c80aff09     	stlxr	w10, x9, [x24]
    14a0: 35ffffaa     	cbnz	w10, 0x1494 <.text+0x494>
    14a4: b50000e8     	cbnz	x8, 0x14c0 <.text+0x4c0>
    14a8: f9400288     	ldr	x8, [x20]
    14ac: aa1403e0     	mov	x0, x20
    14b0: f9400908     	ldr	x8, [x8, #0x10]
    14b4: d63f0100     	blr	x8
    14b8: aa1403e0     	mov	x0, x20
    14bc: 9400036d     	bl	0x2270 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>
    14c0: f94007e8     	ldr	x8, [sp, #0x8]
    14c4: b40001a8     	cbz	x8, 0x14f8 <.text+0x4f8>
    14c8: f9400109     	ldr	x9, [x8]
    14cc: d29ef500     	mov	x0, #0xf7a8             // =63400
    14d0: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    14d4: f2ca35e0     	movk	x0, #0x51af, lsl #32
    14d8: f85e8129     	ldur	x9, [x9, #-0x18]
    14dc: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    14e0: 8b090113     	add	x19, x8, x9
    14e4: f9400261     	ldr	x1, [x19]
    14e8: 94000314     	bl	0x2138 <__cfi_slowpath@plt>
    14ec: 910023e1     	add	x1, sp, #0x8
    14f0: aa1303e0     	mov	x0, x19
    14f4: 94000317     	bl	0x2150 <_ZNK7android7RefBase9decStrongEPKv@plt>
    14f8: f9400be8     	ldr	x8, [sp, #0x10]
    14fc: b40001a8     	cbz	x8, 0x1530 <.text+0x530>
    1500: f9400109     	ldr	x9, [x8]
    1504: d29ef500     	mov	x0, #0xf7a8             // =63400
    1508: f2a59b80     	movk	x0, #0x2cdc, lsl #16
    150c: f2ca35e0     	movk	x0, #0x51af, lsl #32
    1510: f85e8129     	ldur	x9, [x9, #-0x18]
    1514: f2f7e5a0     	movk	x0, #0xbf2d, lsl #48
    1518: 8b090113     	add	x19, x8, x9
    151c: f9400261     	ldr	x1, [x19]
    1520: 94000306     	bl	0x2138 <__cfi_slowpath@plt>
    1524: 910043e1     	add	x1, sp, #0x10
    1528: aa1303e0     	mov	x0, x19
    152c: 94000309     	bl	0x2150 <_ZNK7android7RefBase9decStrongEPKv@plt>
    1530: f94016e8     	ldr	x8, [x23, #0x28]
    1534: f85f83a9     	ldur	x9, [x29, #-0x8]
    1538: eb09011f     	cmp	x8, x9
    153c: 54000121     	b.ne	0x1560 <.text+0x560>
    1540: a9474ff4     	ldp	x20, x19, [sp, #0x70]
    1544: a94657f6     	ldp	x22, x21, [sp, #0x60]
    1548: a9455ff8     	ldp	x24, x23, [sp, #0x50]
    154c: a9447bfd     	ldp	x29, x30, [sp, #0x40]
    1550: 52800020     	mov	w0, #0x1                // =1
    1554: 910203ff     	add	sp, sp, #0x80
    1558: d50323bf     	autiasp
    155c: d65f03c0     	ret
    1560: 94000356     	bl	0x22b8 <__stack_chk_fail@plt>
    1564: d503233f     	paciasp
    1568: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    156c: f9000bf3     	str	x19, [sp, #0x10]
    1570: 910003fd     	mov	x29, sp
    1574: aa0003f3     	mov	x19, x0
    1578: 94000356     	bl	0x22d0 <_ZNSt3__119__shared_weak_countD2Ev@plt>
    157c: aa1303e0     	mov	x0, x19
    1580: f9400bf3     	ldr	x19, [sp, #0x10]
    1584: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    1588: d50323bf     	autiasp
    158c: 14000303     	b	0x2198 <_ZdlPv@plt>
    1590: d503233f     	paciasp
    1594: a9be7bfd     	stp	x29, x30, [sp, #-0x20]!
    1598: a9014ff4     	stp	x20, x19, [sp, #0x10]
    159c: 910003fd     	mov	x29, sp
    15a0: f9400c13     	ldr	x19, [x0, #0x18]
    15a4: b40001d3     	cbz	x19, 0x15dc <.text+0x5dc>
    15a8: f9400274     	ldr	x20, [x19]
    15ac: d2996520     	mov	x0, #0xcb29             // =52009
    15b0: f2bc8720     	movk	x0, #0xe439, lsl #16
    15b4: f2c0e000     	movk	x0, #0x700, lsl #32
    15b8: f2e7ee80     	movk	x0, #0x3f74, lsl #48
    15bc: aa1403e1     	mov	x1, x20
    15c0: 940002de     	bl	0x2138 <__cfi_slowpath@plt>
    15c4: f9400690     	ldr	x16, [x20, #0x8]
    15c8: aa1303e0     	mov	x0, x19
    15cc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    15d0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    15d4: d50323bf     	autiasp
    15d8: d61f0200     	br	x16
    15dc: a9414ff4     	ldp	x20, x19, [sp, #0x10]
    15e0: a8c27bfd     	ldp	x29, x30, [sp], #0x20
    15e4: d50323bf     	autiasp
    15e8: d65f03c0     	ret
    15ec: d503245f     	bti	c
    15f0: 140002ea     	b	0x2198 <_ZdlPv@plt>
		...

0000000000002000 <__cfi_check>:
    2000: d503245f     	bti	c
    2004: d2932e68     	mov	x8, #0x9973             // =39283
    2008: f2a3e408     	movk	x8, #0x1f20, lsl #16
    200c: f2d868e8     	movk	x8, #0xc347, lsl #32
    2010: f2ea7628     	movk	x8, #0x53b1, lsl #48
    2014: eb08001f     	cmp	x0, x8
    2018: 5400020c     	b.gt	0x2058 <__cfi_check+0x58>
    201c: d29fe028     	mov	x8, #0xff01             // =65281
    2020: f2a2cb28     	movk	x8, #0x1659, lsl #16
    2024: f2d31168     	movk	x8, #0x988b, lsl #32
    2028: f2fa0ec8     	movk	x8, #0xd076, lsl #48
    202c: eb08001f     	cmp	x0, x8
    2030: 540002c0     	b.eq	0x2088 <__cfi_check+0x88>
    2034: d29793e8     	mov	x8, #0xbc9f             // =48287
    2038: f2a36e28     	movk	x8, #0x1b71, lsl #16
    203c: f2c72c48     	movk	x8, #0x3962, lsl #32
    2040: f2fd0008     	movk	x8, #0xe800, lsl #48
    2044: eb08001f     	cmp	x0, x8
    2048: 540002c1     	b.ne	0x20a0 <__cfi_check+0xa0>
    204c: 90000008     	adrp	x8, 0x2000 <__cfi_check>
    2050: 91030108     	add	x8, x8, #0xc0
    2054: 14000010     	b	0x2094 <__cfi_check+0x94>
    2058: d2932e88     	mov	x8, #0x9974             // =39284
    205c: f2a3e408     	movk	x8, #0x1f20, lsl #16
    2060: f2d868e8     	movk	x8, #0xc347, lsl #32
    2064: f2ea7628     	movk	x8, #0x53b1, lsl #48
    2068: eb08001f     	cmp	x0, x8
    206c: 540000e0     	b.eq	0x2088 <__cfi_check+0x88>
    2070: d2863608     	mov	x8, #0x31b0             // =12720
    2074: f2bba0c8     	movk	x8, #0xdd06, lsl #16
    2078: f2d6de28     	movk	x8, #0xb6f1, lsl #32
    207c: f2ea8028     	movk	x8, #0x5401, lsl #48
    2080: eb08001f     	cmp	x0, x8
    2084: 540000e1     	b.ne	0x20a0 <__cfi_check+0xa0>
    2088: b0000008     	adrp	x8, 0x3000
    208c: 9100c108     	add	x8, x8, #0x30
    2090: 91004108     	add	x8, x8, #0x10
    2094: eb08003f     	cmp	x1, x8
    2098: 54000041     	b.ne	0x20a0 <__cfi_check+0xa0>
    209c: d65f03c0     	ret
    20a0: d503233f     	paciasp
    20a4: f81f0ffe     	str	x30, [sp, #-0x10]!
    20a8: aa0203e0     	mov	x0, x2
    20ac: 97fffbeb     	bl	0x1058 <.text+0x58>
    20b0: f84107fe     	ldr	x30, [sp], #0x10
    20b4: d50323bf     	autiasp
    20b8: d65f03c0     	ret
    20bc: 00000000     	udf	#0x0
    20c0: d503245f     	bti	c
    20c4: 17fffbf1     	b	0x1088 <.text+0x88>

Disassembly of section .plt:

00000000000020d0 <.plt>:
    20d0: d503245f     	bti	c
    20d4: a9bf7bf0     	stp	x16, x30, [sp, #-0x10]!
    20d8: b0000010     	adrp	x16, 0x3000
    20dc: f9416a11     	ldr	x17, [x16, #0x2d0]
    20e0: 910b4210     	add	x16, x16, #0x2d0
    20e4: d61f0220     	br	x17
    20e8: d503201f     	nop
    20ec: d503201f     	nop

00000000000020f0 <__libc_init@plt>:
    20f0: d503245f     	bti	c
    20f4: b0000010     	adrp	x16, 0x3000
    20f8: f9416e11     	ldr	x17, [x16, #0x2d8]
    20fc: 910b6210     	add	x16, x16, #0x2d8
    2100: d61f0220     	br	x17
    2104: d503201f     	nop

0000000000002108 <abort@plt>:
    2108: d503245f     	bti	c
    210c: b0000010     	adrp	x16, 0x3000
    2110: f9417211     	ldr	x17, [x16, #0x2e0]
    2114: 910b8210     	add	x16, x16, #0x2e0
    2118: d61f0220     	br	x17
    211c: d503201f     	nop

0000000000002120 <_ZN7android8hardware12ProcessState16initWithMmapSizeEm@plt>:
    2120: d503245f     	bti	c
    2124: b0000010     	adrp	x16, 0x3000
    2128: f9417611     	ldr	x17, [x16, #0x2e8]
    212c: 910ba210     	add	x16, x16, #0x2e8
    2130: d61f0220     	br	x17
    2134: d503201f     	nop

0000000000002138 <__cfi_slowpath@plt>:
    2138: d503245f     	bti	c
    213c: b0000010     	adrp	x16, 0x3000
    2140: f9417a11     	ldr	x17, [x16, #0x2f0]
    2144: 910bc210     	add	x16, x16, #0x2f0
    2148: d61f0220     	br	x17
    214c: d503201f     	nop

0000000000002150 <_ZNK7android7RefBase9decStrongEPKv@plt>:
    2150: d503245f     	bti	c
    2154: b0000010     	adrp	x16, 0x3000
    2158: f9417e11     	ldr	x17, [x16, #0x2f8]
    215c: 910be210     	add	x16, x16, #0x2f8
    2160: d61f0220     	br	x17
    2164: d503201f     	nop

0000000000002168 <_ZN7android8hardware22configureRpcThreadpoolEmb@plt>:
    2168: d503245f     	bti	c
    216c: b0000010     	adrp	x16, 0x3000
    2170: f9418211     	ldr	x17, [x16, #0x300]
    2174: 910c0210     	add	x16, x16, #0x300
    2178: d61f0220     	br	x17
    217c: d503201f     	nop

0000000000002180 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>:
    2180: d503245f     	bti	c
    2184: b0000010     	adrp	x16, 0x3000
    2188: f9418611     	ldr	x17, [x16, #0x308]
    218c: 910c2210     	add	x16, x16, #0x308
    2190: d61f0220     	br	x17
    2194: d503201f     	nop

0000000000002198 <_ZdlPv@plt>:
    2198: d503245f     	bti	c
    219c: b0000010     	adrp	x16, 0x3000
    21a0: f9418a11     	ldr	x17, [x16, #0x310]
    21a4: 910c4210     	add	x16, x16, #0x310
    21a8: d61f0220     	br	x17
    21ac: d503201f     	nop

00000000000021b0 <_ZN6vendor3qti8hardware13qteeconnector4V1_013IAppConnector17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE@plt>:
    21b0: d503245f     	bti	c
    21b4: b0000010     	adrp	x16, 0x3000
    21b8: f9418e11     	ldr	x17, [x16, #0x318]
    21bc: 910c6210     	add	x16, x16, #0x318
    21c0: d61f0220     	br	x17
    21c4: d503201f     	nop

00000000000021c8 <__android_log_print@plt>:
    21c8: d503245f     	bti	c
    21cc: b0000010     	adrp	x16, 0x3000
    21d0: f9419211     	ldr	x17, [x16, #0x320]
    21d4: 910c8210     	add	x16, x16, #0x320
    21d8: d61f0220     	br	x17
    21dc: d503201f     	nop

00000000000021e0 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector10getServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEEb@plt>:
    21e0: d503245f     	bti	c
    21e4: b0000010     	adrp	x16, 0x3000
    21e8: f9419611     	ldr	x17, [x16, #0x328]
    21ec: 910ca210     	add	x16, x16, #0x328
    21f0: d61f0220     	br	x17
    21f4: d503201f     	nop

00000000000021f8 <_ZN6vendor3qti8hardware13qteeconnector4V1_015IGPAppConnector17registerAsServiceERKNSt3__112basic_stringIcNS5_11char_traitsIcEENS5_9allocatorIcEEEE@plt>:
    21f8: d503245f     	bti	c
    21fc: b0000010     	adrp	x16, 0x3000
    2200: f9419a11     	ldr	x17, [x16, #0x330]
    2204: 910cc210     	add	x16, x16, #0x330
    2208: d61f0220     	br	x17
    220c: d503201f     	nop

0000000000002210 <dlopen@plt>:
    2210: d503245f     	bti	c
    2214: b0000010     	adrp	x16, 0x3000
    2218: f9419e11     	ldr	x17, [x16, #0x338]
    221c: 910ce210     	add	x16, x16, #0x338
    2220: d61f0220     	br	x17
    2224: d503201f     	nop

0000000000002228 <dlsym@plt>:
    2228: d503245f     	bti	c
    222c: b0000010     	adrp	x16, 0x3000
    2230: f941a211     	ldr	x17, [x16, #0x340]
    2234: 910d0210     	add	x16, x16, #0x340
    2238: d61f0220     	br	x17
    223c: d503201f     	nop

0000000000002240 <dlerror@plt>:
    2240: d503245f     	bti	c
    2244: b0000010     	adrp	x16, 0x3000
    2248: f941a611     	ldr	x17, [x16, #0x348]
    224c: 910d2210     	add	x16, x16, #0x348
    2250: d61f0220     	br	x17
    2254: d503201f     	nop

0000000000002258 <_Znwm@plt>:
    2258: d503245f     	bti	c
    225c: b0000010     	adrp	x16, 0x3000
    2260: f941aa11     	ldr	x17, [x16, #0x350]
    2264: 910d4210     	add	x16, x16, #0x350
    2268: d61f0220     	br	x17
    226c: d503201f     	nop

0000000000002270 <_ZNSt3__119__shared_weak_count14__release_weakEv@plt>:
    2270: d503245f     	bti	c
    2274: b0000010     	adrp	x16, 0x3000
    2278: f941ae11     	ldr	x17, [x16, #0x358]
    227c: 910d6210     	add	x16, x16, #0x358
    2280: d61f0220     	br	x17
    2284: d503201f     	nop

0000000000002288 <_ZN7android8hardware17joinRpcThreadpoolEv@plt>:
    2288: d503245f     	bti	c
    228c: b0000010     	adrp	x16, 0x3000
    2290: f941b211     	ldr	x17, [x16, #0x360]
    2294: 910d8210     	add	x16, x16, #0x360
    2298: d61f0220     	br	x17
    229c: d503201f     	nop

00000000000022a0 <dlclose@plt>:
    22a0: d503245f     	bti	c
    22a4: b0000010     	adrp	x16, 0x3000
    22a8: f941b611     	ldr	x17, [x16, #0x368]
    22ac: 910da210     	add	x16, x16, #0x368
    22b0: d61f0220     	br	x17
    22b4: d503201f     	nop

00000000000022b8 <__stack_chk_fail@plt>:
    22b8: d503245f     	bti	c
    22bc: b0000010     	adrp	x16, 0x3000
    22c0: f941ba11     	ldr	x17, [x16, #0x370]
    22c4: 910dc210     	add	x16, x16, #0x370
    22c8: d61f0220     	br	x17
    22cc: d503201f     	nop

00000000000022d0 <_ZNSt3__119__shared_weak_countD2Ev@plt>:
    22d0: d503245f     	bti	c
    22d4: b0000010     	adrp	x16, 0x3000
    22d8: f941be11     	ldr	x17, [x16, #0x378]
    22dc: 910de210     	add	x16, x16, #0x378
    22e0: d61f0220     	br	x17
    22e4: d503201f     	nop
