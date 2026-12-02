
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00010137          	lui	sp,0x10
   4:	00000097          	auipc	ra,0x0
   8:	018080e7          	jalr	24(ra) # 1c <main>
   c:	00000317          	auipc	t1,0x0
  10:	00830067          	jr	8(t1) # 14 <exit>

00000014 <exit>:
  14:	00000000          	.word	0x00000000
  18:	00008067          	ret

0000001c <main>:
  1c:	000007b7          	lui	a5,0x0
  20:	fe010113          	addi	sp,sp,-32 # ffe0 <f_putchar+0xf530>
  24:	00001737          	lui	a4,0x1
  28:	47078793          	addi	a5,a5,1136 # 470 <display_putchar>
  2c:	00112e23          	sw	ra,28(sp)
  30:	aaf72823          	sw	a5,-1360(a4) # ab0 <f_putchar>
  34:	00812c23          	sw	s0,24(sp)
  38:	01312623          	sw	s3,12(sp)
  3c:	01512223          	sw	s5,4(sp)
  40:	00912a23          	sw	s1,20(sp)
  44:	01212823          	sw	s2,16(sp)
  48:	01412423          	sw	s4,8(sp)
  4c:	01612023          	sw	s6,0(sp)
  50:	00000097          	auipc	ra,0x0
  54:	2cc080e7          	jalr	716(ra) # 31c <oled_init>
  58:	00000097          	auipc	ra,0x0
  5c:	2d0080e7          	jalr	720(ra) # 328 <oled_fullscreen>
  60:	00000513          	li	a0,0
  64:	00000097          	auipc	ra,0x0
  68:	35c080e7          	jalr	860(ra) # 3c0 <oled_clear>
  6c:	00000593          	li	a1,0
  70:	00000513          	li	a0,0
  74:	00000097          	auipc	ra,0x0
  78:	3d4080e7          	jalr	980(ra) # 448 <display_set_cursor>
  7c:	00000593          	li	a1,0
  80:	0ff00513          	li	a0,255
  84:	00000097          	auipc	ra,0x0
  88:	3d8080e7          	jalr	984(ra) # 45c <display_set_front_back_color>
  8c:	00000413          	li	s0,0
  90:	000049b7          	lui	s3,0x4
  94:	08000a93          	li	s5,128
  98:	00040493          	mv	s1,s0
  9c:	00040a13          	mv	s4,s0
  a0:	01340933          	add	s2,s0,s3
  a4:	00000097          	auipc	ra,0x0
  a8:	398080e7          	jalr	920(ra) # 43c <display_framebuffer>
  ac:	00950533          	add	a0,a0,s1
  b0:	01450023          	sb	s4,0(a0)
  b4:	08048493          	addi	s1,s1,128
  b8:	ff2496e3          	bne	s1,s2,a4 <main+0x88>
  bc:	00140413          	addi	s0,s0,1
  c0:	fd541ce3          	bne	s0,s5,98 <main+0x7c>
  c4:	000017b7          	lui	a5,0x1
  c8:	00000a93          	li	s5,0
  cc:	00000413          	li	s0,0
  d0:	00100913          	li	s2,1
  d4:	00300493          	li	s1,3
  d8:	8a078b13          	addi	s6,a5,-1888 # 8a0 <OLED+0x4>
  dc:	04000993          	li	s3,64
  e0:	06c00a13          	li	s4,108
  e4:	00c0006f          	j	f0 <main+0xd4>
  e8:	06c00a93          	li	s5,108
  ec:	00078913          	mv	s2,a5
  f0:	00040513          	mv	a0,s0
  f4:	000a8593          	mv	a1,s5
  f8:	00000097          	auipc	ra,0x0
  fc:	350080e7          	jalr	848(ra) # 448 <display_set_cursor>
 100:	000b0513          	mv	a0,s6
 104:	00940433          	add	s0,s0,s1
 108:	00000097          	auipc	ra,0x0
 10c:	618080e7          	jalr	1560(ra) # 720 <printf>
 110:	0289d663          	bge	s3,s0,13c <main+0x120>
 114:	409004b3          	neg	s1,s1
 118:	04000413          	li	s0,64
 11c:	012a8ab3          	add	s5,s5,s2
 120:	412007b3          	neg	a5,s2
 124:	fd5a42e3          	blt	s4,s5,e8 <main+0xcc>
 128:	000ac663          	bltz	s5,134 <main+0x118>
 12c:	00090793          	mv	a5,s2
 130:	fbdff06f          	j	ec <main+0xd0>
 134:	00000a93          	li	s5,0
 138:	fb5ff06f          	j	ec <main+0xd0>
 13c:	fe0450e3          	bgez	s0,11c <main+0x100>
 140:	409004b3          	neg	s1,s1
 144:	00000413          	li	s0,0
 148:	fd5ff06f          	j	11c <main+0x100>

0000014c <__divsi3>:
 14c:	06054063          	bltz	a0,1ac <__umodsi3+0x10>
 150:	0605c663          	bltz	a1,1bc <__umodsi3+0x20>

00000154 <__udivsi3>:
 154:	00058613          	mv	a2,a1
 158:	00050593          	mv	a1,a0
 15c:	fff00513          	li	a0,-1
 160:	02060c63          	beqz	a2,198 <__udivsi3+0x44>
 164:	00100693          	li	a3,1
 168:	00b67a63          	bgeu	a2,a1,17c <__udivsi3+0x28>
 16c:	00c05863          	blez	a2,17c <__udivsi3+0x28>
 170:	00161613          	slli	a2,a2,0x1
 174:	00169693          	slli	a3,a3,0x1
 178:	feb66ae3          	bltu	a2,a1,16c <__udivsi3+0x18>
 17c:	00000513          	li	a0,0
 180:	00c5e663          	bltu	a1,a2,18c <__udivsi3+0x38>
 184:	40c585b3          	sub	a1,a1,a2
 188:	00d56533          	or	a0,a0,a3
 18c:	0016d693          	srli	a3,a3,0x1
 190:	00165613          	srli	a2,a2,0x1
 194:	fe0696e3          	bnez	a3,180 <__udivsi3+0x2c>
 198:	00008067          	ret

0000019c <__umodsi3>:
 19c:	00008293          	mv	t0,ra
 1a0:	fb5ff0ef          	jal	154 <__udivsi3>
 1a4:	00058513          	mv	a0,a1
 1a8:	00028067          	jr	t0
 1ac:	40a00533          	neg	a0,a0
 1b0:	0005d863          	bgez	a1,1c0 <__umodsi3+0x24>
 1b4:	40b005b3          	neg	a1,a1
 1b8:	f95ff06f          	j	14c <__divsi3>
 1bc:	40b005b3          	neg	a1,a1
 1c0:	00008293          	mv	t0,ra
 1c4:	f89ff0ef          	jal	14c <__divsi3>
 1c8:	40a00533          	neg	a0,a0
 1cc:	00028067          	jr	t0

000001d0 <__modsi3>:
 1d0:	00008293          	mv	t0,ra
 1d4:	0005ca63          	bltz	a1,1e8 <__modsi3+0x18>
 1d8:	00054c63          	bltz	a0,1f0 <__modsi3+0x20>
 1dc:	f79ff0ef          	jal	154 <__udivsi3>
 1e0:	00058513          	mv	a0,a1
 1e4:	00028067          	jr	t0
 1e8:	40b005b3          	neg	a1,a1
 1ec:	fe0558e3          	bgez	a0,1dc <__modsi3+0xc>
 1f0:	40a00533          	neg	a0,a0
 1f4:	f61ff0ef          	jal	154 <__udivsi3>
 1f8:	40b00533          	neg	a0,a1
 1fc:	00028067          	jr	t0

00000200 <oled_wait>:
 200:	00000013          	nop
 204:	00000013          	nop
 208:	00000013          	nop
 20c:	00000013          	nop
 210:	00000013          	nop
 214:	00000013          	nop
 218:	00000013          	nop
 21c:	00008067          	ret

00000220 <oled_init_mode>:
 220:	000017b7          	lui	a5,0x1
 224:	8987a703          	lw	a4,-1896(a5) # 898 <OLED_RST>
 228:	fe010113          	addi	sp,sp,-32
 22c:	00112e23          	sw	ra,28(sp)
 230:	00812c23          	sw	s0,24(sp)
 234:	00072023          	sw	zero,0(a4)
 238:	00040737          	lui	a4,0x40
 23c:	00000013          	nop
 240:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 244:	fe071ce3          	bnez	a4,23c <oled_init_mode+0x1c>
 248:	8987a703          	lw	a4,-1896(a5)
 24c:	00100693          	li	a3,1
 250:	00d72023          	sw	a3,0(a4)
 254:	00040737          	lui	a4,0x40
 258:	00000013          	nop
 25c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 260:	fe071ce3          	bnez	a4,258 <oled_init_mode+0x38>
 264:	8987a783          	lw	a5,-1896(a5)
 268:	0007a023          	sw	zero,0(a5)
 26c:	000407b7          	lui	a5,0x40
 270:	00000013          	nop
 274:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 278:	fe079ce3          	bnez	a5,270 <oled_init_mode+0x50>
 27c:	00001737          	lui	a4,0x1
 280:	89c72783          	lw	a5,-1892(a4) # 89c <OLED>
 284:	2af00693          	li	a3,687
 288:	00d7a023          	sw	a3,0(a5)
 28c:	000407b7          	lui	a5,0x40
 290:	00000013          	nop
 294:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 298:	fe079ce3          	bnez	a5,290 <oled_init_mode+0x70>
 29c:	89c72403          	lw	s0,-1892(a4)
 2a0:	2a000793          	li	a5,672
 2a4:	00a12623          	sw	a0,12(sp)
 2a8:	00f42023          	sw	a5,0(s0)
 2ac:	00000097          	auipc	ra,0x0
 2b0:	f54080e7          	jalr	-172(ra) # 200 <oled_wait>
 2b4:	00c12503          	lw	a0,12(sp)
 2b8:	4a000793          	li	a5,1184
 2bc:	00050463          	beqz	a0,2c4 <oled_init_mode+0xa4>
 2c0:	42000793          	li	a5,1056
 2c4:	00f42023          	sw	a5,0(s0)
 2c8:	00000097          	auipc	ra,0x0
 2cc:	f38080e7          	jalr	-200(ra) # 200 <oled_wait>
 2d0:	2fd00793          	li	a5,765
 2d4:	00f42023          	sw	a5,0(s0)
 2d8:	00000097          	auipc	ra,0x0
 2dc:	f28080e7          	jalr	-216(ra) # 200 <oled_wait>
 2e0:	4b100793          	li	a5,1201
 2e4:	00f42023          	sw	a5,0(s0)
 2e8:	00000097          	auipc	ra,0x0
 2ec:	f18080e7          	jalr	-232(ra) # 200 <oled_wait>
 2f0:	2a200793          	li	a5,674
 2f4:	00f42023          	sw	a5,0(s0)
 2f8:	00000097          	auipc	ra,0x0
 2fc:	f08080e7          	jalr	-248(ra) # 200 <oled_wait>
 300:	40000793          	li	a5,1024
 304:	00f42023          	sw	a5,0(s0)
 308:	01812403          	lw	s0,24(sp)
 30c:	01c12083          	lw	ra,28(sp)
 310:	02010113          	addi	sp,sp,32
 314:	00000317          	auipc	t1,0x0
 318:	eec30067          	jr	-276(t1) # 200 <oled_wait>

0000031c <oled_init>:
 31c:	00000513          	li	a0,0
 320:	00000317          	auipc	t1,0x0
 324:	f0030067          	jr	-256(t1) # 220 <oled_init_mode>

00000328 <oled_fullscreen>:
 328:	ff010113          	addi	sp,sp,-16
 32c:	000017b7          	lui	a5,0x1
 330:	00812423          	sw	s0,8(sp)
 334:	89c7a403          	lw	s0,-1892(a5) # 89c <OLED>
 338:	00112623          	sw	ra,12(sp)
 33c:	00912223          	sw	s1,4(sp)
 340:	01212023          	sw	s2,0(sp)
 344:	21500793          	li	a5,533
 348:	00f42023          	sw	a5,0(s0)
 34c:	40000913          	li	s2,1024
 350:	00000097          	auipc	ra,0x0
 354:	eb0080e7          	jalr	-336(ra) # 200 <oled_wait>
 358:	47f00493          	li	s1,1151
 35c:	01242023          	sw	s2,0(s0)
 360:	00000097          	auipc	ra,0x0
 364:	ea0080e7          	jalr	-352(ra) # 200 <oled_wait>
 368:	00942023          	sw	s1,0(s0)
 36c:	00000097          	auipc	ra,0x0
 370:	e94080e7          	jalr	-364(ra) # 200 <oled_wait>
 374:	27500793          	li	a5,629
 378:	00f42023          	sw	a5,0(s0)
 37c:	00000097          	auipc	ra,0x0
 380:	e84080e7          	jalr	-380(ra) # 200 <oled_wait>
 384:	01242023          	sw	s2,0(s0)
 388:	00000097          	auipc	ra,0x0
 38c:	e78080e7          	jalr	-392(ra) # 200 <oled_wait>
 390:	00942023          	sw	s1,0(s0)
 394:	00000097          	auipc	ra,0x0
 398:	e6c080e7          	jalr	-404(ra) # 200 <oled_wait>
 39c:	25c00793          	li	a5,604
 3a0:	00f42023          	sw	a5,0(s0)
 3a4:	00812403          	lw	s0,8(sp)
 3a8:	00c12083          	lw	ra,12(sp)
 3ac:	00412483          	lw	s1,4(sp)
 3b0:	00012903          	lw	s2,0(sp)
 3b4:	01010113          	addi	sp,sp,16
 3b8:	00000317          	auipc	t1,0x0
 3bc:	e4830067          	jr	-440(t1) # 200 <oled_wait>

000003c0 <oled_clear>:
 3c0:	fe010113          	addi	sp,sp,-32
 3c4:	000017b7          	lui	a5,0x1
 3c8:	01312623          	sw	s3,12(sp)
 3cc:	89c7a983          	lw	s3,-1892(a5) # 89c <OLED>
 3d0:	00812c23          	sw	s0,24(sp)
 3d4:	01212823          	sw	s2,16(sp)
 3d8:	00112e23          	sw	ra,28(sp)
 3dc:	00912a23          	sw	s1,20(sp)
 3e0:	08000913          	li	s2,128
 3e4:	40056413          	ori	s0,a0,1024
 3e8:	08000493          	li	s1,128
 3ec:	0089a023          	sw	s0,0(s3) # 4000 <f_putchar+0x3550>
 3f0:	00000097          	auipc	ra,0x0
 3f4:	e10080e7          	jalr	-496(ra) # 200 <oled_wait>
 3f8:	0089a023          	sw	s0,0(s3)
 3fc:	00000097          	auipc	ra,0x0
 400:	e04080e7          	jalr	-508(ra) # 200 <oled_wait>
 404:	fff48493          	addi	s1,s1,-1
 408:	0089a023          	sw	s0,0(s3)
 40c:	00000097          	auipc	ra,0x0
 410:	df4080e7          	jalr	-524(ra) # 200 <oled_wait>
 414:	fc049ce3          	bnez	s1,3ec <oled_clear+0x2c>
 418:	fff90913          	addi	s2,s2,-1
 41c:	fc0916e3          	bnez	s2,3e8 <oled_clear+0x28>
 420:	01c12083          	lw	ra,28(sp)
 424:	01812403          	lw	s0,24(sp)
 428:	01412483          	lw	s1,20(sp)
 42c:	01012903          	lw	s2,16(sp)
 430:	00c12983          	lw	s3,12(sp)
 434:	02010113          	addi	sp,sp,32
 438:	00008067          	ret

0000043c <display_framebuffer>:
 43c:	000017b7          	lui	a5,0x1
 440:	8947a503          	lw	a0,-1900(a5) # 894 <DISPLAY>
 444:	00008067          	ret

00000448 <display_set_cursor>:
 448:	000017b7          	lui	a5,0x1
 44c:	aaa7a623          	sw	a0,-1364(a5) # aac <cursor_x>
 450:	000017b7          	lui	a5,0x1
 454:	aab7a423          	sw	a1,-1368(a5) # aa8 <cursor_y>
 458:	00008067          	ret

0000045c <display_set_front_back_color>:
 45c:	000017b7          	lui	a5,0x1
 460:	aaa782a3          	sb	a0,-1371(a5) # aa5 <front_color>
 464:	000017b7          	lui	a5,0x1
 468:	aab78223          	sb	a1,-1372(a5) # aa4 <back_color>
 46c:	00008067          	ret

00000470 <display_putchar>:
 470:	00a00793          	li	a5,10
 474:	00001737          	lui	a4,0x1
 478:	02f51663          	bne	a0,a5,4a4 <display_putchar+0x34>
 47c:	aa072623          	sw	zero,-1364(a4) # aac <cursor_x>
 480:	00001737          	lui	a4,0x1
 484:	aa872783          	lw	a5,-1368(a4) # aa8 <cursor_y>
 488:	00878793          	addi	a5,a5,8
 48c:	aaf72423          	sw	a5,-1368(a4)
 490:	07f00713          	li	a4,127
 494:	00f75663          	bge	a4,a5,4a0 <display_putchar+0x30>
 498:	000017b7          	lui	a5,0x1
 49c:	aa07a423          	sw	zero,-1368(a5) # aa8 <cursor_y>
 4a0:	00008067          	ret
 4a4:	ff010113          	addi	sp,sp,-16
 4a8:	00812623          	sw	s0,12(sp)
 4ac:	01f00793          	li	a5,31
 4b0:	0ca7d263          	bge	a5,a0,574 <display_putchar+0x104>
 4b4:	00001e37          	lui	t3,0x1
 4b8:	aa8e2783          	lw	a5,-1368(t3) # aa8 <cursor_y>
 4bc:	07800693          	li	a3,120
 4c0:	00800593          	li	a1,8
 4c4:	00f6d663          	bge	a3,a5,4d0 <display_putchar+0x60>
 4c8:	08000593          	li	a1,128
 4cc:	40f585b3          	sub	a1,a1,a5
 4d0:	aac72783          	lw	a5,-1364(a4)
 4d4:	07b00693          	li	a3,123
 4d8:	00500813          	li	a6,5
 4dc:	00f6d663          	bge	a3,a5,4e8 <display_putchar+0x78>
 4e0:	08000813          	li	a6,128
 4e4:	40f80833          	sub	a6,a6,a5
 4e8:	000017b7          	lui	a5,0x1
 4ec:	8947a283          	lw	t0,-1900(a5) # 894 <DISPLAY>
 4f0:	000016b7          	lui	a3,0x1
 4f4:	00251793          	slli	a5,a0,0x2
 4f8:	8c468693          	addi	a3,a3,-1852 # 8c4 <font>
 4fc:	00a787b3          	add	a5,a5,a0
 500:	00d78533          	add	a0,a5,a3
 504:	00100f93          	li	t6,1
 508:	00000693          	li	a3,0
 50c:	000013b7          	lui	t2,0x1
 510:	00001437          	lui	s0,0x1
 514:	06b6d063          	bge	a3,a1,574 <display_putchar+0x104>
 518:	00df9f33          	sll	t5,t6,a3
 51c:	00050893          	mv	a7,a0
 520:	00000613          	li	a2,0
 524:	03c0006f          	j	560 <display_putchar+0xf0>
 528:	f608c783          	lbu	a5,-160(a7)
 52c:	01e7f7b3          	and	a5,a5,t5
 530:	02078e63          	beqz	a5,56c <display_putchar+0xfc>
 534:	aa544e83          	lbu	t4,-1371(s0) # aa5 <front_color>
 538:	aac72783          	lw	a5,-1364(a4)
 53c:	aa8e2303          	lw	t1,-1368(t3)
 540:	00188893          	addi	a7,a7,1
 544:	00f607b3          	add	a5,a2,a5
 548:	00779793          	slli	a5,a5,0x7
 54c:	00668333          	add	t1,a3,t1
 550:	006787b3          	add	a5,a5,t1
 554:	00f287b3          	add	a5,t0,a5
 558:	01d78023          	sb	t4,0(a5)
 55c:	00160613          	addi	a2,a2,1
 560:	fd0644e3          	blt	a2,a6,528 <display_putchar+0xb8>
 564:	00168693          	addi	a3,a3,1
 568:	fadff06f          	j	514 <display_putchar+0xa4>
 56c:	aa43ce83          	lbu	t4,-1372(t2) # aa4 <back_color>
 570:	fc9ff06f          	j	538 <display_putchar+0xc8>
 574:	aac72783          	lw	a5,-1364(a4)
 578:	07f00693          	li	a3,127
 57c:	00578793          	addi	a5,a5,5
 580:	00f6c663          	blt	a3,a5,58c <display_putchar+0x11c>
 584:	aaf72623          	sw	a5,-1364(a4)
 588:	0240006f          	j	5ac <display_putchar+0x13c>
 58c:	aa072623          	sw	zero,-1364(a4)
 590:	00001737          	lui	a4,0x1
 594:	aa872783          	lw	a5,-1368(a4) # aa8 <cursor_y>
 598:	00878793          	addi	a5,a5,8
 59c:	aaf72423          	sw	a5,-1368(a4)
 5a0:	00f6d663          	bge	a3,a5,5ac <display_putchar+0x13c>
 5a4:	000017b7          	lui	a5,0x1
 5a8:	aa07a423          	sw	zero,-1368(a5) # aa8 <cursor_y>
 5ac:	00c12403          	lw	s0,12(sp)
 5b0:	01010113          	addi	sp,sp,16
 5b4:	00008067          	ret

000005b8 <print_string>:
 5b8:	ff010113          	addi	sp,sp,-16
 5bc:	00812423          	sw	s0,8(sp)
 5c0:	00912223          	sw	s1,4(sp)
 5c4:	00112623          	sw	ra,12(sp)
 5c8:	00050413          	mv	s0,a0
 5cc:	000014b7          	lui	s1,0x1
 5d0:	00044503          	lbu	a0,0(s0)
 5d4:	00051c63          	bnez	a0,5ec <print_string+0x34>
 5d8:	00c12083          	lw	ra,12(sp)
 5dc:	00812403          	lw	s0,8(sp)
 5e0:	00412483          	lw	s1,4(sp)
 5e4:	01010113          	addi	sp,sp,16
 5e8:	00008067          	ret
 5ec:	ab04a783          	lw	a5,-1360(s1) # ab0 <f_putchar>
 5f0:	00140413          	addi	s0,s0,1
 5f4:	000780e7          	jalr	a5
 5f8:	fd9ff06f          	j	5d0 <print_string+0x18>

000005fc <print_dec>:
 5fc:	ef010113          	addi	sp,sp,-272
 600:	10812423          	sw	s0,264(sp)
 604:	10912223          	sw	s1,260(sp)
 608:	10112623          	sw	ra,268(sp)
 60c:	11212023          	sw	s2,256(sp)
 610:	00050413          	mv	s0,a0
 614:	000014b7          	lui	s1,0x1
 618:	08045063          	bgez	s0,698 <print_dec+0x9c>
 61c:	ab04a783          	lw	a5,-1360(s1) # ab0 <f_putchar>
 620:	02d00513          	li	a0,45
 624:	40800433          	neg	s0,s0
 628:	000780e7          	jalr	a5
 62c:	fedff06f          	j	618 <print_dec+0x1c>
 630:	00040513          	mv	a0,s0
 634:	00a00593          	li	a1,10
 638:	00000097          	auipc	ra,0x0
 63c:	b14080e7          	jalr	-1260(ra) # 14c <__divsi3>
 640:	00251793          	slli	a5,a0,0x2
 644:	00f507b3          	add	a5,a0,a5
 648:	00179793          	slli	a5,a5,0x1
 64c:	40f40433          	sub	s0,s0,a5
 650:	00148493          	addi	s1,s1,1
 654:	fe848fa3          	sb	s0,-1(s1)
 658:	00050413          	mv	s0,a0
 65c:	fc041ae3          	bnez	s0,630 <print_dec+0x34>
 660:	fd2488e3          	beq	s1,s2,630 <print_dec+0x34>
 664:	00001437          	lui	s0,0x1
 668:	fff4c503          	lbu	a0,-1(s1)
 66c:	ab042783          	lw	a5,-1360(s0) # ab0 <f_putchar>
 670:	fff48493          	addi	s1,s1,-1
 674:	03050513          	addi	a0,a0,48
 678:	000780e7          	jalr	a5
 67c:	ff2496e3          	bne	s1,s2,668 <print_dec+0x6c>
 680:	10c12083          	lw	ra,268(sp)
 684:	10812403          	lw	s0,264(sp)
 688:	10412483          	lw	s1,260(sp)
 68c:	10012903          	lw	s2,256(sp)
 690:	11010113          	addi	sp,sp,272
 694:	00008067          	ret
 698:	00010493          	mv	s1,sp
 69c:	00010913          	mv	s2,sp
 6a0:	fbdff06f          	j	65c <print_dec+0x60>

000006a4 <print_hex_digits>:
 6a4:	fe010113          	addi	sp,sp,-32
 6a8:	00812c23          	sw	s0,24(sp)
 6ac:	00912a23          	sw	s1,20(sp)
 6b0:	fff58413          	addi	s0,a1,-1
 6b4:	000014b7          	lui	s1,0x1
 6b8:	01212823          	sw	s2,16(sp)
 6bc:	01312623          	sw	s3,12(sp)
 6c0:	00112e23          	sw	ra,28(sp)
 6c4:	00050993          	mv	s3,a0
 6c8:	00241413          	slli	s0,s0,0x2
 6cc:	8b048493          	addi	s1,s1,-1872 # 8b0 <OLED+0x14>
 6d0:	00001937          	lui	s2,0x1
 6d4:	02045063          	bgez	s0,6f4 <print_hex_digits+0x50>
 6d8:	01c12083          	lw	ra,28(sp)
 6dc:	01812403          	lw	s0,24(sp)
 6e0:	01412483          	lw	s1,20(sp)
 6e4:	01012903          	lw	s2,16(sp)
 6e8:	00c12983          	lw	s3,12(sp)
 6ec:	02010113          	addi	sp,sp,32
 6f0:	00008067          	ret
 6f4:	0089d7b3          	srl	a5,s3,s0
 6f8:	00f7f793          	andi	a5,a5,15
 6fc:	00f487b3          	add	a5,s1,a5
 700:	ab092703          	lw	a4,-1360(s2) # ab0 <f_putchar>
 704:	0007c503          	lbu	a0,0(a5)
 708:	ffc40413          	addi	s0,s0,-4
 70c:	000700e7          	jalr	a4
 710:	fc5ff06f          	j	6d4 <print_hex_digits+0x30>

00000714 <print_hex>:
 714:	00800593          	li	a1,8
 718:	00000317          	auipc	t1,0x0
 71c:	f8c30067          	jr	-116(t1) # 6a4 <print_hex_digits>

00000720 <printf>:
 720:	fb010113          	addi	sp,sp,-80
 724:	04f12223          	sw	a5,68(sp)
 728:	03410793          	addi	a5,sp,52
 72c:	02812423          	sw	s0,40(sp)
 730:	02912223          	sw	s1,36(sp)
 734:	03212023          	sw	s2,32(sp)
 738:	01312e23          	sw	s3,28(sp)
 73c:	01412c23          	sw	s4,24(sp)
 740:	01512a23          	sw	s5,20(sp)
 744:	02112623          	sw	ra,44(sp)
 748:	01612823          	sw	s6,16(sp)
 74c:	00050413          	mv	s0,a0
 750:	02b12a23          	sw	a1,52(sp)
 754:	02c12c23          	sw	a2,56(sp)
 758:	02d12e23          	sw	a3,60(sp)
 75c:	04e12023          	sw	a4,64(sp)
 760:	05012423          	sw	a6,72(sp)
 764:	05112623          	sw	a7,76(sp)
 768:	00f12623          	sw	a5,12(sp)
 76c:	02500913          	li	s2,37
 770:	000019b7          	lui	s3,0x1
 774:	06400493          	li	s1,100
 778:	07300a13          	li	s4,115
 77c:	06200a93          	li	s5,98
 780:	00044503          	lbu	a0,0(s0)
 784:	02051663          	bnez	a0,7b0 <printf+0x90>
 788:	02c12083          	lw	ra,44(sp)
 78c:	02812403          	lw	s0,40(sp)
 790:	02412483          	lw	s1,36(sp)
 794:	02012903          	lw	s2,32(sp)
 798:	01c12983          	lw	s3,28(sp)
 79c:	01812a03          	lw	s4,24(sp)
 7a0:	01412a83          	lw	s5,20(sp)
 7a4:	01012b03          	lw	s6,16(sp)
 7a8:	05010113          	addi	sp,sp,80
 7ac:	00008067          	ret
 7b0:	0d251c63          	bne	a0,s2,888 <printf+0x168>
 7b4:	00144503          	lbu	a0,1(s0)
 7b8:	00140b13          	addi	s6,s0,1
 7bc:	08950863          	beq	a0,s1,84c <printf+0x12c>
 7c0:	02a4e063          	bltu	s1,a0,7e0 <printf+0xc0>
 7c4:	07550463          	beq	a0,s5,82c <printf+0x10c>
 7c8:	06300793          	li	a5,99
 7cc:	08f50e63          	beq	a0,a5,868 <printf+0x148>
 7d0:	000017b7          	lui	a5,0x1
 7d4:	ab07a783          	lw	a5,-1360(a5) # ab0 <f_putchar>
 7d8:	000780e7          	jalr	a5
 7dc:	0440006f          	j	820 <printf+0x100>
 7e0:	03450463          	beq	a0,s4,808 <printf+0xe8>
 7e4:	07800793          	li	a5,120
 7e8:	fef514e3          	bne	a0,a5,7d0 <printf+0xb0>
 7ec:	00c12783          	lw	a5,12(sp)
 7f0:	0007a503          	lw	a0,0(a5)
 7f4:	00478713          	addi	a4,a5,4
 7f8:	00e12623          	sw	a4,12(sp)
 7fc:	00000097          	auipc	ra,0x0
 800:	f18080e7          	jalr	-232(ra) # 714 <print_hex>
 804:	01c0006f          	j	820 <printf+0x100>
 808:	00c12783          	lw	a5,12(sp)
 80c:	0007a503          	lw	a0,0(a5)
 810:	00478713          	addi	a4,a5,4
 814:	00e12623          	sw	a4,12(sp)
 818:	00000097          	auipc	ra,0x0
 81c:	da0080e7          	jalr	-608(ra) # 5b8 <print_string>
 820:	000b0413          	mv	s0,s6
 824:	00140413          	addi	s0,s0,1
 828:	f59ff06f          	j	780 <printf+0x60>
 82c:	00c12783          	lw	a5,12(sp)
 830:	00200593          	li	a1,2
 834:	0007a503          	lw	a0,0(a5)
 838:	00478713          	addi	a4,a5,4
 83c:	00e12623          	sw	a4,12(sp)
 840:	00000097          	auipc	ra,0x0
 844:	e64080e7          	jalr	-412(ra) # 6a4 <print_hex_digits>
 848:	fd9ff06f          	j	820 <printf+0x100>
 84c:	00c12783          	lw	a5,12(sp)
 850:	0007a503          	lw	a0,0(a5)
 854:	00478713          	addi	a4,a5,4
 858:	00e12623          	sw	a4,12(sp)
 85c:	00000097          	auipc	ra,0x0
 860:	da0080e7          	jalr	-608(ra) # 5fc <print_dec>
 864:	fbdff06f          	j	820 <printf+0x100>
 868:	000017b7          	lui	a5,0x1
 86c:	ab07a703          	lw	a4,-1360(a5) # ab0 <f_putchar>
 870:	00c12783          	lw	a5,12(sp)
 874:	0007a503          	lw	a0,0(a5)
 878:	00478693          	addi	a3,a5,4
 87c:	00d12623          	sw	a3,12(sp)
 880:	000700e7          	jalr	a4
 884:	f9dff06f          	j	820 <printf+0x100>
 888:	ab09a783          	lw	a5,-1360(s3) # ab0 <f_putchar>
 88c:	000780e7          	jalr	a5
 890:	f95ff06f          	j	824 <printf+0x104>

00000894 <DISPLAY>:
 894:	00014000                                .@..

00000898 <OLED_RST>:
 898:	00010010                                ....

0000089c <OLED>:
 89c:	00010008 6c6c6548 6f77206f 21646c72     ....Hello world!
 8ac:	00000000 33323130 37363534 42413938     ....0123456789AB
 8bc:	46454443 00000000                       CDEF....

000008c4 <font>:
 8c4:	00000000 00002f00 00030000 14000003     ...../..........
 8d4:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 8e4:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 8f4:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 904:	00080800 00200000 20000000 02040810     ...... .... ....
 914:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 924:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 934:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 944:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 954:	00141400 0a110000 01000004 0007052d     ............-...
 964:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 974:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 984:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 994:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 9a4:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 9b4:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 9c4:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 9d4:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 9e4:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 9f4:	003f2102 01020000 20000201 00000020     .!?........  ...
 a04:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 a14:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 a24:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 a34:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 a44:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 a54:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 a64:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 a74:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 a84:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 a94:	043f2100 02010000 00000102 00000000     .!?.............

00000aa4 <back_color>:
	...

00000aa5 <front_color>:
 aa5:	                                         ...

00000aa8 <cursor_y>:
 aa8:	00000000                                ....

00000aac <cursor_x>:
 aac:	00000000                                ....

00000ab0 <f_putchar>:
 ab0:	00000000                                ....
