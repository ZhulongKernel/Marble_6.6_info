
integration/hal-audit/fingerprint.goodix.so:	file format elf64-littleaarch64

Disassembly of section .text:

0000000000001000 <.text>:
    1000:      	bti	c
    1004:      	adrp	x0, 0x2000
    1008:      	add	x0, x0, #0x0
    100c:      	b	0x1410 <__cxa_finalize@plt>
    1010:      	bti	c
    1014:      	ret
    1018:      	bti	c
    101c:      	b	0x1010 <.text+0x10>
    1020:      	paciasp
    1024:      	stp	x29, x30, [sp, #-0x30]!
    1028:      	str	x21, [sp, #0x10]
    102c:      	stp	x20, x19, [sp, #0x20]
    1030:      	mov	x29, sp
    1034:      	cbz	x2, 0x1154 <.text+0x154>
    1038:      	mov	x21, x0
    103c:      	mov	w0, #0xf0               // =240
    1040:      	mov	x20, x2
    1044:      	bl	0x1420 <malloc@plt>
    1048:      	cbz	x0, 0x1168 <.text+0x168>
    104c:      	adrp	x11, 0x1000 <.text>
    1050:      	adrp	x12, 0x1000 <.text>
    1054:      	movi	v1.2d, #0000000000000000
    1058:      	adrp	x8, 0x0
    105c:      	add	x11, x11, #0x25c
    1060:      	add	x12, x12, #0x270
    1064:      	adrp	x10, 0x1000 <.text>
    1068:      	ldr	d0, [x8, #0x958]
    106c:      	adrp	x8, 0x1000 <.text>
    1070:      	stp	q1, q1, [x0, #0x90]
    1074:      	stp	x11, x12, [x0, #0x90]
    1078:      	adrp	x11, 0x1000 <.text>
    107c:      	adrp	x12, 0x1000 <.text>
    1080:      	add	x10, x10, #0x248
    1084:      	add	x8, x8, #0x2c0
    1088:      	add	x11, x11, #0x2d4
    108c:      	add	x12, x12, #0x2e8
    1090:      	adrp	x9, 0x1000 <.text>
    1094:      	adrp	x13, 0x1000 <.text>
    1098:      	adrp	x14, 0x1000 <.text>
    109c:      	adrp	x15, 0x1000 <.text>
    10a0:      	stp	q1, q1, [x0, #0xb0]
    10a4:      	stp	x8, x11, [x0, #0xc0]
    10a8:      	adrp	x8, 0x1000 <.text>
    10ac:      	stp	q1, q1, [x0, #0x70]
    10b0:      	stp	x12, x10, [x0, #0x80]
    10b4:      	adrp	x10, 0x1000 <.text>
    10b8:      	add	x9, x9, #0x1d0
    10bc:      	add	x13, x13, #0x284
    10c0:      	add	x14, x14, #0x298
    10c4:      	add	x15, x15, #0x2ac
    10c8:      	add	x8, x8, #0x30c
    10cc:      	add	x10, x10, #0x320
    10d0:      	mov	x19, x0
    10d4:      	str	x21, [x0, #0x8]
    10d8:      	stp	x13, x14, [x0, #0xa0]
    10dc:      	stp	q1, q1, [x0, #0xd0]
    10e0:      	stp	q1, q1, [x0, #0x50]
    10e4:      	stp	q1, q1, [x0, #0x30]
    10e8:      	stp	q1, q1, [x0, #0x10]
    10ec:      	stp	x9, xzr, [x0, #0x70]
    10f0:      	stp	x8, x15, [x0, #0xb0]
    10f4:      	str	d0, [x0]
    10f8:      	str	x10, [x0, #0xd0]
    10fc:      	mov	w0, #0x20               // =32
    1100:      	bl	0x1420 <malloc@plt>
    1104:      	adrp	x21, 0x2000
    1108:      	ldr	x21, [x21, #0x248]
    110c:      	str	x0, [x21]
    1110:      	cbz	x0, 0x1198 <.text+0x198>
    1114:      	movi	v0.2d, #0000000000000000
    1118:      	stp	q0, q0, [x0]
    111c:      	bl	0x1430 <gf_hal_open@plt>
    1120:      	cbz	w0, 0x11bc <.text+0x1bc>
    1124:      	adrp	x1, 0x0
    1128:      	adrp	x2, 0x0
    112c:      	add	x1, x1, #0x9f1
    1130:      	add	x2, x2, #0x9ba
    1134:      	mov	w0, #0x6                // =6
    1138:      	bl	0x1440 <__android_log_print@plt>
    113c:      	mov	x0, x19
    1140:      	bl	0x1450 <free@plt>
    1144:      	ldr	x0, [x21]
    1148:      	bl	0x1450 <free@plt>
    114c:      	str	xzr, [x21]
    1150:      	b	0x1180 <.text+0x180>
    1154:      	adrp	x1, 0x0
    1158:      	adrp	x2, 0x0
    115c:      	add	x1, x1, #0x9f1
    1160:      	add	x2, x2, #0xa0e
    1164:      	b	0x1178 <.text+0x178>
    1168:      	adrp	x1, 0x0
    116c:      	adrp	x2, 0x0
    1170:      	add	x1, x1, #0x9f1
    1174:      	add	x2, x2, #0xa00
    1178:      	mov	w0, #0x6                // =6
    117c:      	bl	0x1440 <__android_log_print@plt>
    1180:      	mov	w0, #-0x16              // =-22
    1184:      	ldp	x20, x19, [sp, #0x20]
    1188:      	ldr	x21, [sp, #0x10]
    118c:      	ldp	x29, x30, [sp], #0x30
    1190:      	autiasp
    1194:      	ret
    1198:      	adrp	x1, 0x0
    119c:      	adrp	x2, 0x0
    11a0:      	add	x1, x1, #0x9f1
    11a4:      	add	x2, x2, #0x96d
    11a8:      	mov	w0, #0x6                // =6
    11ac:      	bl	0x1440 <__android_log_print@plt>
    11b0:      	mov	x0, x19
    11b4:      	bl	0x1450 <free@plt>
    11b8:      	b	0x1180 <.text+0x180>
    11bc:      	str	x19, [x20]
    11c0:      	ldr	x0, [x21]
    11c4:      	bl	0x1460 <_Z16registerServicesP21gf_fingerprint_device@plt>
    11c8:      	mov	w0, wzr
    11cc:      	b	0x1184 <.text+0x184>
    11d0:      	paciasp
    11d4:      	stp	x29, x30, [sp, #-0x20]!
    11d8:      	stp	x20, x19, [sp, #0x10]
    11dc:      	mov	x29, sp
    11e0:      	adrp	x20, 0x2000
    11e4:      	ldr	x20, [x20, #0x248]
    11e8:      	mov	x19, x0
    11ec:      	ldr	x8, [x20]
    11f0:      	mov	x0, x8
    11f4:      	bl	0x1470 <gf_hal_close@plt>
    11f8:      	ldr	x0, [x20]
    11fc:      	cbz	x0, 0x1208 <.text+0x208>
    1200:      	bl	0x1450 <free@plt>
    1204:      	str	xzr, [x20]
    1208:      	cbz	x19, 0x121c <.text+0x21c>
    120c:      	mov	x0, x19
    1210:      	bl	0x1450 <free@plt>
    1214:      	mov	w0, wzr
    1218:      	b	0x1238 <.text+0x238>
    121c:      	adrp	x1, 0x0
    1220:      	adrp	x2, 0x0
    1224:      	add	x1, x1, #0x9f1
    1228:      	add	x2, x2, #0x98d
    122c:      	mov	w0, #0x6                // =6
    1230:      	bl	0x1440 <__android_log_print@plt>
    1234:      	mov	w0, #-0x1               // =-1
    1238:      	ldp	x20, x19, [sp, #0x10]
    123c:      	ldp	x29, x30, [sp], #0x20
    1240:      	autiasp
    1244:      	ret
    1248:      	bti	c
    124c:      	adrp	x8, 0x2000
    1250:      	ldr	x8, [x8, #0x248]
    1254:      	ldr	x0, [x8]
    1258:      	b	0x1480 <gf_hal_pre_enroll@plt>
    125c:      	bti	c
    1260:      	adrp	x8, 0x2000
    1264:      	ldr	x8, [x8, #0x248]
    1268:      	ldr	x0, [x8]
    126c:      	b	0x1490 <gf_hal_enroll@plt>
    1270:      	bti	c
    1274:      	adrp	x8, 0x2000
    1278:      	ldr	x8, [x8, #0x248]
    127c:      	ldr	x0, [x8]
    1280:      	b	0x14a0 <gf_hal_post_enroll@plt>
    1284:      	bti	c
    1288:      	adrp	x8, 0x2000
    128c:      	ldr	x8, [x8, #0x248]
    1290:      	ldr	x0, [x8]
    1294:      	b	0x14b0 <gf_hal_get_auth_id@plt>
    1298:      	bti	c
    129c:      	adrp	x8, 0x2000
    12a0:      	ldr	x8, [x8, #0x248]
    12a4:      	ldr	x0, [x8]
    12a8:      	b	0x14c0 <gf_hal_cancel@plt>
    12ac:      	bti	c
    12b0:      	adrp	x8, 0x2000
    12b4:      	ldr	x8, [x8, #0x248]
    12b8:      	ldr	x0, [x8]
    12bc:      	b	0x14d0 <gf_hal_remove@plt>
    12c0:      	bti	c
    12c4:      	adrp	x8, 0x2000
    12c8:      	ldr	x8, [x8, #0x248]
    12cc:      	ldr	x0, [x8]
    12d0:      	b	0x14e0 <gf_hal_set_active_group@plt>
    12d4:      	bti	c
    12d8:      	adrp	x8, 0x2000
    12dc:      	ldr	x8, [x8, #0x248]
    12e0:      	ldr	x0, [x8]
    12e4:      	b	0x14f0 <gf_hal_authenticate@plt>
    12e8:      	bti	c
    12ec:      	str	x1, [x0, #0x78]
    12f0:      	adrp	x8, 0x2000
    12f4:      	ldr	x8, [x8, #0x248]
    12f8:      	ldr	x8, [x8]
    12fc:      	cbz	x8, 0x1304 <.text+0x304>
    1300:      	str	x1, [x8]
    1304:      	mov	w0, wzr
    1308:      	ret
    130c:      	bti	c
    1310:      	adrp	x8, 0x2000
    1314:      	ldr	x8, [x8, #0x248]
    1318:      	ldr	x0, [x8]
    131c:      	b	0x1500 <gf_hal_enumerate_with_callback@plt>
    1320:      	paciasp
    1324:      	stp	x29, x30, [sp, #-0x20]!
    1328:      	stp	x20, x19, [sp, #0x10]
    132c:      	mov	x29, sp
    1330:      	mov	w19, w2
    1334:      	mov	w20, w1
    1338:      	adrp	x1, 0x0
    133c:      	adrp	x2, 0x0
    1340:      	adrp	x3, 0x0
    1344:      	add	x1, x1, #0x9f1
    1348:      	add	x2, x2, #0xa22
    134c:      	add	x3, x3, #0x960
    1350:      	mov	w0, #0x3                // =3
    1354:      	mov	w4, w20
    1358:      	mov	w5, w19
    135c:      	bl	0x1440 <__android_log_print@plt>
    1360:      	and	w8, w20, #0xff
    1364:      	cmp	w8, #0xc
    1368:      	b.ne	0x13d0 <.text+0x3d0>
    136c:      	adrp	x1, 0x0
    1370:      	adrp	x2, 0x0
    1374:      	adrp	x3, 0x0
    1378:      	add	x1, x1, #0x9f1
    137c:      	add	x2, x2, #0x9d1
    1380:      	add	x3, x3, #0x960
    1384:      	mov	w0, #0x3                // =3
    1388:      	mov	w4, w19
    138c:      	bl	0x1440 <__android_log_print@plt>
    1390:      	cmp	w19, #0x3
    1394:      	b.lo	0x13c8 <.text+0x3c8>
    1398:      	adrp	x1, 0x0
    139c:      	adrp	x2, 0x0
    13a0:      	adrp	x3, 0x0
    13a4:      	add	x1, x1, #0x9f1
    13a8:      	add	x2, x2, #0xa22
    13ac:      	add	x3, x3, #0x960
    13b0:      	mov	w0, #0x3                // =3
    13b4:      	mov	w4, w20
    13b8:      	mov	w5, w19
    13bc:      	bl	0x1440 <__android_log_print@plt>
    13c0:      	mov	w0, #0x3eb              // =1003
    13c4:      	b	0x13d4 <.text+0x3d4>
    13c8:      	mov	w0, w19
    13cc:      	bl	0x1510 <gf_hal_set_key_status@plt>
    13d0:      	mov	w0, wzr
    13d4:      	ldp	x20, x19, [sp, #0x10]
    13d8:      	ldp	x29, x30, [sp], #0x20
    13dc:      	autiasp
    13e0:      	ret

Disassembly of section .plt:

00000000000013f0 <.plt>:
    13f0:      	bti	c
    13f4:      	stp	x16, x30, [sp, #-0x10]!
    13f8:      	adrp	x16, 0x2000
    13fc:      	ldr	x17, [x16, #0x260]
    1400:      	add	x16, x16, #0x260
    1404:      	br	x17
    1408:      	nop
    140c:      	nop

0000000000001410 <__cxa_finalize@plt>:
    1410:      	adrp	x16, 0x2000
    1414:      	ldr	x17, [x16, #0x268]
    1418:      	add	x16, x16, #0x268
    141c:      	br	x17

0000000000001420 <malloc@plt>:
    1420:      	adrp	x16, 0x2000
    1424:      	ldr	x17, [x16, #0x270]
    1428:      	add	x16, x16, #0x270
    142c:      	br	x17

0000000000001430 <gf_hal_open@plt>:
    1430:      	adrp	x16, 0x2000
    1434:      	ldr	x17, [x16, #0x278]
    1438:      	add	x16, x16, #0x278
    143c:      	br	x17

0000000000001440 <__android_log_print@plt>:
    1440:      	adrp	x16, 0x2000
    1444:      	ldr	x17, [x16, #0x280]
    1448:      	add	x16, x16, #0x280
    144c:      	br	x17

0000000000001450 <free@plt>:
    1450:      	adrp	x16, 0x2000
    1454:      	ldr	x17, [x16, #0x288]
    1458:      	add	x16, x16, #0x288
    145c:      	br	x17

0000000000001460 <_Z16registerServicesP21gf_fingerprint_device@plt>:
    1460:      	adrp	x16, 0x2000
    1464:      	ldr	x17, [x16, #0x290]
    1468:      	add	x16, x16, #0x290
    146c:      	br	x17

0000000000001470 <gf_hal_close@plt>:
    1470:      	adrp	x16, 0x2000
    1474:      	ldr	x17, [x16, #0x298]
    1478:      	add	x16, x16, #0x298
    147c:      	br	x17

0000000000001480 <gf_hal_pre_enroll@plt>:
    1480:      	adrp	x16, 0x2000
    1484:      	ldr	x17, [x16, #0x2a0]
    1488:      	add	x16, x16, #0x2a0
    148c:      	br	x17

0000000000001490 <gf_hal_enroll@plt>:
    1490:      	adrp	x16, 0x2000
    1494:      	ldr	x17, [x16, #0x2a8]
    1498:      	add	x16, x16, #0x2a8
    149c:      	br	x17

00000000000014a0 <gf_hal_post_enroll@plt>:
    14a0:      	adrp	x16, 0x2000
    14a4:      	ldr	x17, [x16, #0x2b0]
    14a8:      	add	x16, x16, #0x2b0
    14ac:      	br	x17

00000000000014b0 <gf_hal_get_auth_id@plt>:
    14b0:      	adrp	x16, 0x2000
    14b4:      	ldr	x17, [x16, #0x2b8]
    14b8:      	add	x16, x16, #0x2b8
    14bc:      	br	x17

00000000000014c0 <gf_hal_cancel@plt>:
    14c0:      	adrp	x16, 0x2000
    14c4:      	ldr	x17, [x16, #0x2c0]
    14c8:      	add	x16, x16, #0x2c0
    14cc:      	br	x17

00000000000014d0 <gf_hal_remove@plt>:
    14d0:      	adrp	x16, 0x2000
    14d4:      	ldr	x17, [x16, #0x2c8]
    14d8:      	add	x16, x16, #0x2c8
    14dc:      	br	x17

00000000000014e0 <gf_hal_set_active_group@plt>:
    14e0:      	adrp	x16, 0x2000
    14e4:      	ldr	x17, [x16, #0x2d0]
    14e8:      	add	x16, x16, #0x2d0
    14ec:      	br	x17

00000000000014f0 <gf_hal_authenticate@plt>:
    14f0:      	adrp	x16, 0x2000
    14f4:      	ldr	x17, [x16, #0x2d8]
    14f8:      	add	x16, x16, #0x2d8
    14fc:      	br	x17

0000000000001500 <gf_hal_enumerate_with_callback@plt>:
    1500:      	adrp	x16, 0x2000
    1504:      	ldr	x17, [x16, #0x2e0]
    1508:      	add	x16, x16, #0x2e0
    150c:      	br	x17

0000000000001510 <gf_hal_set_key_status@plt>:
    1510:      	adrp	x16, 0x2000
    1514:      	ldr	x17, [x16, #0x2e8]
    1518:      	add	x16, x16, #0x2e8
    151c:      	br	x17
