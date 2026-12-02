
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
  20:	fb010113          	addi	sp,sp,-80 # ffb0 <f_putchar+0xf424>
  24:	00001737          	lui	a4,0x1
  28:	53878793          	addi	a5,a5,1336 # 538 <display_putchar>
  2c:	04112623          	sw	ra,76(sp)
  30:	b8f72623          	sw	a5,-1140(a4) # b8c <f_putchar>
  34:	04812423          	sw	s0,72(sp)
  38:	03312e23          	sw	s3,60(sp)
  3c:	03512a23          	sw	s5,52(sp)
  40:	04912223          	sw	s1,68(sp)
  44:	05212023          	sw	s2,64(sp)
  48:	03412c23          	sw	s4,56(sp)
  4c:	03612823          	sw	s6,48(sp)
  50:	03712623          	sw	s7,44(sp)
  54:	03812423          	sw	s8,40(sp)
  58:	03912223          	sw	s9,36(sp)
  5c:	03a12023          	sw	s10,32(sp)
  60:	01b12e23          	sw	s11,28(sp)
  64:	00000097          	auipc	ra,0x0
  68:	380080e7          	jalr	896(ra) # 3e4 <oled_init>
  6c:	00000097          	auipc	ra,0x0
  70:	384080e7          	jalr	900(ra) # 3f0 <oled_fullscreen>
  74:	00000513          	li	a0,0
  78:	00000097          	auipc	ra,0x0
  7c:	410080e7          	jalr	1040(ra) # 488 <oled_clear>
  80:	00000593          	li	a1,0
  84:	00000513          	li	a0,0
  88:	00000097          	auipc	ra,0x0
  8c:	488080e7          	jalr	1160(ra) # 510 <display_set_cursor>
  90:	00000593          	li	a1,0
  94:	0ff00513          	li	a0,255
  98:	00000097          	auipc	ra,0x0
  9c:	48c080e7          	jalr	1164(ra) # 524 <display_set_front_back_color>
  a0:	00000413          	li	s0,0
  a4:	000049b7          	lui	s3,0x4
  a8:	08000a93          	li	s5,128
  ac:	00040493          	mv	s1,s0
  b0:	00040a13          	mv	s4,s0
  b4:	01340933          	add	s2,s0,s3
  b8:	00000097          	auipc	ra,0x0
  bc:	44c080e7          	jalr	1100(ra) # 504 <display_framebuffer>
  c0:	00950533          	add	a0,a0,s1
  c4:	01450023          	sb	s4,0(a0)
  c8:	08048493          	addi	s1,s1,128
  cc:	ff2496e3          	bne	s1,s2,b8 <main+0x9c>
  d0:	00140413          	addi	s0,s0,1
  d4:	fd541ce3          	bne	s0,s5,ac <main+0x90>
  d8:	000017b7          	lui	a5,0x1
  dc:	96878793          	addi	a5,a5,-1688 # 968 <OLED+0x4>
  e0:	00f12223          	sw	a5,4(sp)
  e4:	000017b7          	lui	a5,0x1
  e8:	97c78793          	addi	a5,a5,-1668 # 97c <OLED+0x18>
  ec:	0007a9b7          	lui	s3,0x7a
  f0:	00000913          	li	s2,0
  f4:	00800493          	li	s1,8
  f8:	00000413          	li	s0,0
  fc:	00100c13          	li	s8,1
 100:	00200b13          	li	s6,2
 104:	00f12423          	sw	a5,8(sp)
 108:	11f98993          	addi	s3,s3,287 # 7a11f <__stacktop+0x6a11f>
 10c:	04400a13          	li	s4,68
 110:	07800a93          	li	s5,120
 114:	00c0006f          	j	120 <main+0x104>
 118:	000c0713          	mv	a4,s8
 11c:	00070c13          	mv	s8,a4
 120:	00000593          	li	a1,0
 124:	00000513          	li	a0,0
 128:	00000097          	auipc	ra,0x0
 12c:	3e8080e7          	jalr	1000(ra) # 510 <display_set_cursor>
 130:	00412503          	lw	a0,4(sp)
 134:	00090593          	mv	a1,s2
 138:	00000097          	auipc	ra,0x0
 13c:	6b0080e7          	jalr	1712(ra) # 7e8 <printf>
 140:	00048593          	mv	a1,s1
 144:	00040513          	mv	a0,s0
 148:	00000097          	auipc	ra,0x0
 14c:	3c8080e7          	jalr	968(ra) # 510 <display_set_cursor>
 150:	00812503          	lw	a0,8(sp)
 154:	00000097          	auipc	ra,0x0
 158:	694080e7          	jalr	1684(ra) # 7e8 <printf>
 15c:	c0002773          	rdcycle	a4
 160:	c00027f3          	rdcycle	a5
 164:	40e787b3          	sub	a5,a5,a4
 168:	fef9fce3          	bgeu	s3,a5,160 <main+0x144>
 16c:	00848d93          	addi	s11,s1,8
 170:	00048b93          	mv	s7,s1
 174:	03c40713          	addi	a4,s0,60
 178:	00040c93          	mv	s9,s0
 17c:	000b8d13          	mv	s10,s7
 180:	00e12623          	sw	a4,12(sp)
 184:	00000097          	auipc	ra,0x0
 188:	380080e7          	jalr	896(ra) # 504 <display_framebuffer>
 18c:	007c9793          	slli	a5,s9,0x7
 190:	017787b3          	add	a5,a5,s7
 194:	00c12703          	lw	a4,12(sp)
 198:	00f50533          	add	a0,a0,a5
 19c:	01a50023          	sb	s10,0(a0)
 1a0:	001c8c93          	addi	s9,s9,1
 1a4:	fd971ee3          	bne	a4,s9,180 <main+0x164>
 1a8:	001b8b93          	addi	s7,s7,1
 1ac:	fd7d96e3          	bne	s11,s7,178 <main+0x15c>
 1b0:	01640433          	add	s0,s0,s6
 1b4:	028a5a63          	bge	s4,s0,1e8 <main+0x1cc>
 1b8:	41600b33          	neg	s6,s6
 1bc:	00100793          	li	a5,1
 1c0:	04400413          	li	s0,68
 1c4:	018484b3          	add	s1,s1,s8
 1c8:	41800733          	neg	a4,s8
 1cc:	029ada63          	bge	s5,s1,200 <main+0x1e4>
 1d0:	00178793          	addi	a5,a5,1
 1d4:	07800493          	li	s1,120
 1d8:	ffe78793          	addi	a5,a5,-2
 1dc:	0017b793          	seqz	a5,a5
 1e0:	00f90933          	add	s2,s2,a5
 1e4:	f39ff06f          	j	11c <main+0x100>
 1e8:	00000793          	li	a5,0
 1ec:	fc045ce3          	bgez	s0,1c4 <main+0x1a8>
 1f0:	41600b33          	neg	s6,s6
 1f4:	00100793          	li	a5,1
 1f8:	00000413          	li	s0,0
 1fc:	fc9ff06f          	j	1c4 <main+0x1a8>
 200:	00700693          	li	a3,7
 204:	f096cae3          	blt	a3,s1,118 <main+0xfc>
 208:	00178793          	addi	a5,a5,1
 20c:	00800493          	li	s1,8
 210:	fc9ff06f          	j	1d8 <main+0x1bc>

00000214 <__divsi3>:
 214:	06054063          	bltz	a0,274 <__umodsi3+0x10>
 218:	0605c663          	bltz	a1,284 <__umodsi3+0x20>

0000021c <__udivsi3>:
 21c:	00058613          	mv	a2,a1
 220:	00050593          	mv	a1,a0
 224:	fff00513          	li	a0,-1
 228:	02060c63          	beqz	a2,260 <__udivsi3+0x44>
 22c:	00100693          	li	a3,1
 230:	00b67a63          	bgeu	a2,a1,244 <__udivsi3+0x28>
 234:	00c05863          	blez	a2,244 <__udivsi3+0x28>
 238:	00161613          	slli	a2,a2,0x1
 23c:	00169693          	slli	a3,a3,0x1
 240:	feb66ae3          	bltu	a2,a1,234 <__udivsi3+0x18>
 244:	00000513          	li	a0,0
 248:	00c5e663          	bltu	a1,a2,254 <__udivsi3+0x38>
 24c:	40c585b3          	sub	a1,a1,a2
 250:	00d56533          	or	a0,a0,a3
 254:	0016d693          	srli	a3,a3,0x1
 258:	00165613          	srli	a2,a2,0x1
 25c:	fe0696e3          	bnez	a3,248 <__udivsi3+0x2c>
 260:	00008067          	ret

00000264 <__umodsi3>:
 264:	00008293          	mv	t0,ra
 268:	fb5ff0ef          	jal	21c <__udivsi3>
 26c:	00058513          	mv	a0,a1
 270:	00028067          	jr	t0
 274:	40a00533          	neg	a0,a0
 278:	0005d863          	bgez	a1,288 <__umodsi3+0x24>
 27c:	40b005b3          	neg	a1,a1
 280:	f95ff06f          	j	214 <__divsi3>
 284:	40b005b3          	neg	a1,a1
 288:	00008293          	mv	t0,ra
 28c:	f89ff0ef          	jal	214 <__divsi3>
 290:	40a00533          	neg	a0,a0
 294:	00028067          	jr	t0

00000298 <__modsi3>:
 298:	00008293          	mv	t0,ra
 29c:	0005ca63          	bltz	a1,2b0 <__modsi3+0x18>
 2a0:	00054c63          	bltz	a0,2b8 <__modsi3+0x20>
 2a4:	f79ff0ef          	jal	21c <__udivsi3>
 2a8:	00058513          	mv	a0,a1
 2ac:	00028067          	jr	t0
 2b0:	40b005b3          	neg	a1,a1
 2b4:	fe0558e3          	bgez	a0,2a4 <__modsi3+0xc>
 2b8:	40a00533          	neg	a0,a0
 2bc:	f61ff0ef          	jal	21c <__udivsi3>
 2c0:	40b00533          	neg	a0,a1
 2c4:	00028067          	jr	t0

000002c8 <oled_wait>:
 2c8:	00000013          	nop
 2cc:	00000013          	nop
 2d0:	00000013          	nop
 2d4:	00000013          	nop
 2d8:	00000013          	nop
 2dc:	00000013          	nop
 2e0:	00000013          	nop
 2e4:	00008067          	ret

000002e8 <oled_init_mode>:
 2e8:	000017b7          	lui	a5,0x1
 2ec:	9607a703          	lw	a4,-1696(a5) # 960 <OLED_RST>
 2f0:	fe010113          	addi	sp,sp,-32
 2f4:	00112e23          	sw	ra,28(sp)
 2f8:	00812c23          	sw	s0,24(sp)
 2fc:	00072023          	sw	zero,0(a4)
 300:	00040737          	lui	a4,0x40
 304:	00000013          	nop
 308:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 30c:	fe071ce3          	bnez	a4,304 <oled_init_mode+0x1c>
 310:	9607a703          	lw	a4,-1696(a5)
 314:	00100693          	li	a3,1
 318:	00d72023          	sw	a3,0(a4)
 31c:	00040737          	lui	a4,0x40
 320:	00000013          	nop
 324:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 328:	fe071ce3          	bnez	a4,320 <oled_init_mode+0x38>
 32c:	9607a783          	lw	a5,-1696(a5)
 330:	0007a023          	sw	zero,0(a5)
 334:	000407b7          	lui	a5,0x40
 338:	00000013          	nop
 33c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 340:	fe079ce3          	bnez	a5,338 <oled_init_mode+0x50>
 344:	00001737          	lui	a4,0x1
 348:	96472783          	lw	a5,-1692(a4) # 964 <OLED>
 34c:	2af00693          	li	a3,687
 350:	00d7a023          	sw	a3,0(a5)
 354:	000407b7          	lui	a5,0x40
 358:	00000013          	nop
 35c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 360:	fe079ce3          	bnez	a5,358 <oled_init_mode+0x70>
 364:	96472403          	lw	s0,-1692(a4)
 368:	2a000793          	li	a5,672
 36c:	00a12623          	sw	a0,12(sp)
 370:	00f42023          	sw	a5,0(s0)
 374:	00000097          	auipc	ra,0x0
 378:	f54080e7          	jalr	-172(ra) # 2c8 <oled_wait>
 37c:	00c12503          	lw	a0,12(sp)
 380:	4a000793          	li	a5,1184
 384:	00050463          	beqz	a0,38c <oled_init_mode+0xa4>
 388:	42000793          	li	a5,1056
 38c:	00f42023          	sw	a5,0(s0)
 390:	00000097          	auipc	ra,0x0
 394:	f38080e7          	jalr	-200(ra) # 2c8 <oled_wait>
 398:	2fd00793          	li	a5,765
 39c:	00f42023          	sw	a5,0(s0)
 3a0:	00000097          	auipc	ra,0x0
 3a4:	f28080e7          	jalr	-216(ra) # 2c8 <oled_wait>
 3a8:	4b100793          	li	a5,1201
 3ac:	00f42023          	sw	a5,0(s0)
 3b0:	00000097          	auipc	ra,0x0
 3b4:	f18080e7          	jalr	-232(ra) # 2c8 <oled_wait>
 3b8:	2a200793          	li	a5,674
 3bc:	00f42023          	sw	a5,0(s0)
 3c0:	00000097          	auipc	ra,0x0
 3c4:	f08080e7          	jalr	-248(ra) # 2c8 <oled_wait>
 3c8:	40000793          	li	a5,1024
 3cc:	00f42023          	sw	a5,0(s0)
 3d0:	01812403          	lw	s0,24(sp)
 3d4:	01c12083          	lw	ra,28(sp)
 3d8:	02010113          	addi	sp,sp,32
 3dc:	00000317          	auipc	t1,0x0
 3e0:	eec30067          	jr	-276(t1) # 2c8 <oled_wait>

000003e4 <oled_init>:
 3e4:	00000513          	li	a0,0
 3e8:	00000317          	auipc	t1,0x0
 3ec:	f0030067          	jr	-256(t1) # 2e8 <oled_init_mode>

000003f0 <oled_fullscreen>:
 3f0:	ff010113          	addi	sp,sp,-16
 3f4:	000017b7          	lui	a5,0x1
 3f8:	00812423          	sw	s0,8(sp)
 3fc:	9647a403          	lw	s0,-1692(a5) # 964 <OLED>
 400:	00112623          	sw	ra,12(sp)
 404:	00912223          	sw	s1,4(sp)
 408:	01212023          	sw	s2,0(sp)
 40c:	21500793          	li	a5,533
 410:	00f42023          	sw	a5,0(s0)
 414:	40000913          	li	s2,1024
 418:	00000097          	auipc	ra,0x0
 41c:	eb0080e7          	jalr	-336(ra) # 2c8 <oled_wait>
 420:	47f00493          	li	s1,1151
 424:	01242023          	sw	s2,0(s0)
 428:	00000097          	auipc	ra,0x0
 42c:	ea0080e7          	jalr	-352(ra) # 2c8 <oled_wait>
 430:	00942023          	sw	s1,0(s0)
 434:	00000097          	auipc	ra,0x0
 438:	e94080e7          	jalr	-364(ra) # 2c8 <oled_wait>
 43c:	27500793          	li	a5,629
 440:	00f42023          	sw	a5,0(s0)
 444:	00000097          	auipc	ra,0x0
 448:	e84080e7          	jalr	-380(ra) # 2c8 <oled_wait>
 44c:	01242023          	sw	s2,0(s0)
 450:	00000097          	auipc	ra,0x0
 454:	e78080e7          	jalr	-392(ra) # 2c8 <oled_wait>
 458:	00942023          	sw	s1,0(s0)
 45c:	00000097          	auipc	ra,0x0
 460:	e6c080e7          	jalr	-404(ra) # 2c8 <oled_wait>
 464:	25c00793          	li	a5,604
 468:	00f42023          	sw	a5,0(s0)
 46c:	00812403          	lw	s0,8(sp)
 470:	00c12083          	lw	ra,12(sp)
 474:	00412483          	lw	s1,4(sp)
 478:	00012903          	lw	s2,0(sp)
 47c:	01010113          	addi	sp,sp,16
 480:	00000317          	auipc	t1,0x0
 484:	e4830067          	jr	-440(t1) # 2c8 <oled_wait>

00000488 <oled_clear>:
 488:	fe010113          	addi	sp,sp,-32
 48c:	000017b7          	lui	a5,0x1
 490:	01312623          	sw	s3,12(sp)
 494:	9647a983          	lw	s3,-1692(a5) # 964 <OLED>
 498:	00812c23          	sw	s0,24(sp)
 49c:	01212823          	sw	s2,16(sp)
 4a0:	00112e23          	sw	ra,28(sp)
 4a4:	00912a23          	sw	s1,20(sp)
 4a8:	08000913          	li	s2,128
 4ac:	40056413          	ori	s0,a0,1024
 4b0:	08000493          	li	s1,128
 4b4:	0089a023          	sw	s0,0(s3)
 4b8:	00000097          	auipc	ra,0x0
 4bc:	e10080e7          	jalr	-496(ra) # 2c8 <oled_wait>
 4c0:	0089a023          	sw	s0,0(s3)
 4c4:	00000097          	auipc	ra,0x0
 4c8:	e04080e7          	jalr	-508(ra) # 2c8 <oled_wait>
 4cc:	fff48493          	addi	s1,s1,-1
 4d0:	0089a023          	sw	s0,0(s3)
 4d4:	00000097          	auipc	ra,0x0
 4d8:	df4080e7          	jalr	-524(ra) # 2c8 <oled_wait>
 4dc:	fc049ce3          	bnez	s1,4b4 <oled_clear+0x2c>
 4e0:	fff90913          	addi	s2,s2,-1
 4e4:	fc0916e3          	bnez	s2,4b0 <oled_clear+0x28>
 4e8:	01c12083          	lw	ra,28(sp)
 4ec:	01812403          	lw	s0,24(sp)
 4f0:	01412483          	lw	s1,20(sp)
 4f4:	01012903          	lw	s2,16(sp)
 4f8:	00c12983          	lw	s3,12(sp)
 4fc:	02010113          	addi	sp,sp,32
 500:	00008067          	ret

00000504 <display_framebuffer>:
 504:	000017b7          	lui	a5,0x1
 508:	95c7a503          	lw	a0,-1700(a5) # 95c <DISPLAY>
 50c:	00008067          	ret

00000510 <display_set_cursor>:
 510:	000017b7          	lui	a5,0x1
 514:	b8a7a423          	sw	a0,-1144(a5) # b88 <cursor_x>
 518:	000017b7          	lui	a5,0x1
 51c:	b8b7a223          	sw	a1,-1148(a5) # b84 <cursor_y>
 520:	00008067          	ret

00000524 <display_set_front_back_color>:
 524:	000017b7          	lui	a5,0x1
 528:	b8a780a3          	sb	a0,-1151(a5) # b81 <front_color>
 52c:	000017b7          	lui	a5,0x1
 530:	b8b78023          	sb	a1,-1152(a5) # b80 <back_color>
 534:	00008067          	ret

00000538 <display_putchar>:
 538:	00a00793          	li	a5,10
 53c:	00001737          	lui	a4,0x1
 540:	02f51663          	bne	a0,a5,56c <display_putchar+0x34>
 544:	b8072423          	sw	zero,-1144(a4) # b88 <cursor_x>
 548:	00001737          	lui	a4,0x1
 54c:	b8472783          	lw	a5,-1148(a4) # b84 <cursor_y>
 550:	00878793          	addi	a5,a5,8
 554:	b8f72223          	sw	a5,-1148(a4)
 558:	07f00713          	li	a4,127
 55c:	00f75663          	bge	a4,a5,568 <display_putchar+0x30>
 560:	000017b7          	lui	a5,0x1
 564:	b807a223          	sw	zero,-1148(a5) # b84 <cursor_y>
 568:	00008067          	ret
 56c:	ff010113          	addi	sp,sp,-16
 570:	00812623          	sw	s0,12(sp)
 574:	01f00793          	li	a5,31
 578:	0ca7d263          	bge	a5,a0,63c <display_putchar+0x104>
 57c:	00001e37          	lui	t3,0x1
 580:	b84e2783          	lw	a5,-1148(t3) # b84 <cursor_y>
 584:	07800693          	li	a3,120
 588:	00800593          	li	a1,8
 58c:	00f6d663          	bge	a3,a5,598 <display_putchar+0x60>
 590:	08000593          	li	a1,128
 594:	40f585b3          	sub	a1,a1,a5
 598:	b8872783          	lw	a5,-1144(a4)
 59c:	07b00693          	li	a3,123
 5a0:	00500813          	li	a6,5
 5a4:	00f6d663          	bge	a3,a5,5b0 <display_putchar+0x78>
 5a8:	08000813          	li	a6,128
 5ac:	40f80833          	sub	a6,a6,a5
 5b0:	000017b7          	lui	a5,0x1
 5b4:	95c7a283          	lw	t0,-1700(a5) # 95c <DISPLAY>
 5b8:	000016b7          	lui	a3,0x1
 5bc:	00251793          	slli	a5,a0,0x2
 5c0:	9a068693          	addi	a3,a3,-1632 # 9a0 <font>
 5c4:	00a787b3          	add	a5,a5,a0
 5c8:	00d78533          	add	a0,a5,a3
 5cc:	00100f93          	li	t6,1
 5d0:	00000693          	li	a3,0
 5d4:	000013b7          	lui	t2,0x1
 5d8:	00001437          	lui	s0,0x1
 5dc:	06b6d063          	bge	a3,a1,63c <display_putchar+0x104>
 5e0:	00df9f33          	sll	t5,t6,a3
 5e4:	00050893          	mv	a7,a0
 5e8:	00000613          	li	a2,0
 5ec:	03c0006f          	j	628 <display_putchar+0xf0>
 5f0:	f608c783          	lbu	a5,-160(a7)
 5f4:	01e7f7b3          	and	a5,a5,t5
 5f8:	02078e63          	beqz	a5,634 <display_putchar+0xfc>
 5fc:	b8144e83          	lbu	t4,-1151(s0) # b81 <front_color>
 600:	b8872783          	lw	a5,-1144(a4)
 604:	b84e2303          	lw	t1,-1148(t3)
 608:	00188893          	addi	a7,a7,1
 60c:	00f607b3          	add	a5,a2,a5
 610:	00779793          	slli	a5,a5,0x7
 614:	00668333          	add	t1,a3,t1
 618:	006787b3          	add	a5,a5,t1
 61c:	00f287b3          	add	a5,t0,a5
 620:	01d78023          	sb	t4,0(a5)
 624:	00160613          	addi	a2,a2,1
 628:	fd0644e3          	blt	a2,a6,5f0 <display_putchar+0xb8>
 62c:	00168693          	addi	a3,a3,1
 630:	fadff06f          	j	5dc <display_putchar+0xa4>
 634:	b803ce83          	lbu	t4,-1152(t2) # b80 <back_color>
 638:	fc9ff06f          	j	600 <display_putchar+0xc8>
 63c:	b8872783          	lw	a5,-1144(a4)
 640:	07f00693          	li	a3,127
 644:	00578793          	addi	a5,a5,5
 648:	00f6c663          	blt	a3,a5,654 <display_putchar+0x11c>
 64c:	b8f72423          	sw	a5,-1144(a4)
 650:	0240006f          	j	674 <display_putchar+0x13c>
 654:	b8072423          	sw	zero,-1144(a4)
 658:	00001737          	lui	a4,0x1
 65c:	b8472783          	lw	a5,-1148(a4) # b84 <cursor_y>
 660:	00878793          	addi	a5,a5,8
 664:	b8f72223          	sw	a5,-1148(a4)
 668:	00f6d663          	bge	a3,a5,674 <display_putchar+0x13c>
 66c:	000017b7          	lui	a5,0x1
 670:	b807a223          	sw	zero,-1148(a5) # b84 <cursor_y>
 674:	00c12403          	lw	s0,12(sp)
 678:	01010113          	addi	sp,sp,16
 67c:	00008067          	ret

00000680 <print_string>:
 680:	ff010113          	addi	sp,sp,-16
 684:	00812423          	sw	s0,8(sp)
 688:	00912223          	sw	s1,4(sp)
 68c:	00112623          	sw	ra,12(sp)
 690:	00050413          	mv	s0,a0
 694:	000014b7          	lui	s1,0x1
 698:	00044503          	lbu	a0,0(s0)
 69c:	00051c63          	bnez	a0,6b4 <print_string+0x34>
 6a0:	00c12083          	lw	ra,12(sp)
 6a4:	00812403          	lw	s0,8(sp)
 6a8:	00412483          	lw	s1,4(sp)
 6ac:	01010113          	addi	sp,sp,16
 6b0:	00008067          	ret
 6b4:	b8c4a783          	lw	a5,-1140(s1) # b8c <f_putchar>
 6b8:	00140413          	addi	s0,s0,1
 6bc:	000780e7          	jalr	a5
 6c0:	fd9ff06f          	j	698 <print_string+0x18>

000006c4 <print_dec>:
 6c4:	ef010113          	addi	sp,sp,-272
 6c8:	10812423          	sw	s0,264(sp)
 6cc:	10912223          	sw	s1,260(sp)
 6d0:	10112623          	sw	ra,268(sp)
 6d4:	11212023          	sw	s2,256(sp)
 6d8:	00050413          	mv	s0,a0
 6dc:	000014b7          	lui	s1,0x1
 6e0:	08045063          	bgez	s0,760 <print_dec+0x9c>
 6e4:	b8c4a783          	lw	a5,-1140(s1) # b8c <f_putchar>
 6e8:	02d00513          	li	a0,45
 6ec:	40800433          	neg	s0,s0
 6f0:	000780e7          	jalr	a5
 6f4:	fedff06f          	j	6e0 <print_dec+0x1c>
 6f8:	00040513          	mv	a0,s0
 6fc:	00a00593          	li	a1,10
 700:	00000097          	auipc	ra,0x0
 704:	b14080e7          	jalr	-1260(ra) # 214 <__divsi3>
 708:	00251793          	slli	a5,a0,0x2
 70c:	00f507b3          	add	a5,a0,a5
 710:	00179793          	slli	a5,a5,0x1
 714:	40f40433          	sub	s0,s0,a5
 718:	00148493          	addi	s1,s1,1
 71c:	fe848fa3          	sb	s0,-1(s1)
 720:	00050413          	mv	s0,a0
 724:	fc041ae3          	bnez	s0,6f8 <print_dec+0x34>
 728:	fd2488e3          	beq	s1,s2,6f8 <print_dec+0x34>
 72c:	00001437          	lui	s0,0x1
 730:	fff4c503          	lbu	a0,-1(s1)
 734:	b8c42783          	lw	a5,-1140(s0) # b8c <f_putchar>
 738:	fff48493          	addi	s1,s1,-1
 73c:	03050513          	addi	a0,a0,48
 740:	000780e7          	jalr	a5
 744:	ff2496e3          	bne	s1,s2,730 <print_dec+0x6c>
 748:	10c12083          	lw	ra,268(sp)
 74c:	10812403          	lw	s0,264(sp)
 750:	10412483          	lw	s1,260(sp)
 754:	10012903          	lw	s2,256(sp)
 758:	11010113          	addi	sp,sp,272
 75c:	00008067          	ret
 760:	00010493          	mv	s1,sp
 764:	00010913          	mv	s2,sp
 768:	fbdff06f          	j	724 <print_dec+0x60>

0000076c <print_hex_digits>:
 76c:	fe010113          	addi	sp,sp,-32
 770:	00812c23          	sw	s0,24(sp)
 774:	00912a23          	sw	s1,20(sp)
 778:	fff58413          	addi	s0,a1,-1
 77c:	000014b7          	lui	s1,0x1
 780:	01212823          	sw	s2,16(sp)
 784:	01312623          	sw	s3,12(sp)
 788:	00112e23          	sw	ra,28(sp)
 78c:	00050993          	mv	s3,a0
 790:	00241413          	slli	s0,s0,0x2
 794:	98c48493          	addi	s1,s1,-1652 # 98c <OLED+0x28>
 798:	00001937          	lui	s2,0x1
 79c:	02045063          	bgez	s0,7bc <print_hex_digits+0x50>
 7a0:	01c12083          	lw	ra,28(sp)
 7a4:	01812403          	lw	s0,24(sp)
 7a8:	01412483          	lw	s1,20(sp)
 7ac:	01012903          	lw	s2,16(sp)
 7b0:	00c12983          	lw	s3,12(sp)
 7b4:	02010113          	addi	sp,sp,32
 7b8:	00008067          	ret
 7bc:	0089d7b3          	srl	a5,s3,s0
 7c0:	00f7f793          	andi	a5,a5,15
 7c4:	00f487b3          	add	a5,s1,a5
 7c8:	b8c92703          	lw	a4,-1140(s2) # b8c <f_putchar>
 7cc:	0007c503          	lbu	a0,0(a5)
 7d0:	ffc40413          	addi	s0,s0,-4
 7d4:	000700e7          	jalr	a4
 7d8:	fc5ff06f          	j	79c <print_hex_digits+0x30>

000007dc <print_hex>:
 7dc:	00800593          	li	a1,8
 7e0:	00000317          	auipc	t1,0x0
 7e4:	f8c30067          	jr	-116(t1) # 76c <print_hex_digits>

000007e8 <printf>:
 7e8:	fb010113          	addi	sp,sp,-80
 7ec:	04f12223          	sw	a5,68(sp)
 7f0:	03410793          	addi	a5,sp,52
 7f4:	02812423          	sw	s0,40(sp)
 7f8:	02912223          	sw	s1,36(sp)
 7fc:	03212023          	sw	s2,32(sp)
 800:	01312e23          	sw	s3,28(sp)
 804:	01412c23          	sw	s4,24(sp)
 808:	01512a23          	sw	s5,20(sp)
 80c:	02112623          	sw	ra,44(sp)
 810:	01612823          	sw	s6,16(sp)
 814:	00050413          	mv	s0,a0
 818:	02b12a23          	sw	a1,52(sp)
 81c:	02c12c23          	sw	a2,56(sp)
 820:	02d12e23          	sw	a3,60(sp)
 824:	04e12023          	sw	a4,64(sp)
 828:	05012423          	sw	a6,72(sp)
 82c:	05112623          	sw	a7,76(sp)
 830:	00f12623          	sw	a5,12(sp)
 834:	02500913          	li	s2,37
 838:	000019b7          	lui	s3,0x1
 83c:	06400493          	li	s1,100
 840:	07300a13          	li	s4,115
 844:	06200a93          	li	s5,98
 848:	00044503          	lbu	a0,0(s0)
 84c:	02051663          	bnez	a0,878 <printf+0x90>
 850:	02c12083          	lw	ra,44(sp)
 854:	02812403          	lw	s0,40(sp)
 858:	02412483          	lw	s1,36(sp)
 85c:	02012903          	lw	s2,32(sp)
 860:	01c12983          	lw	s3,28(sp)
 864:	01812a03          	lw	s4,24(sp)
 868:	01412a83          	lw	s5,20(sp)
 86c:	01012b03          	lw	s6,16(sp)
 870:	05010113          	addi	sp,sp,80
 874:	00008067          	ret
 878:	0d251c63          	bne	a0,s2,950 <printf+0x168>
 87c:	00144503          	lbu	a0,1(s0)
 880:	00140b13          	addi	s6,s0,1
 884:	08950863          	beq	a0,s1,914 <printf+0x12c>
 888:	02a4e063          	bltu	s1,a0,8a8 <printf+0xc0>
 88c:	07550463          	beq	a0,s5,8f4 <printf+0x10c>
 890:	06300793          	li	a5,99
 894:	08f50e63          	beq	a0,a5,930 <printf+0x148>
 898:	000017b7          	lui	a5,0x1
 89c:	b8c7a783          	lw	a5,-1140(a5) # b8c <f_putchar>
 8a0:	000780e7          	jalr	a5
 8a4:	0440006f          	j	8e8 <printf+0x100>
 8a8:	03450463          	beq	a0,s4,8d0 <printf+0xe8>
 8ac:	07800793          	li	a5,120
 8b0:	fef514e3          	bne	a0,a5,898 <printf+0xb0>
 8b4:	00c12783          	lw	a5,12(sp)
 8b8:	0007a503          	lw	a0,0(a5)
 8bc:	00478713          	addi	a4,a5,4
 8c0:	00e12623          	sw	a4,12(sp)
 8c4:	00000097          	auipc	ra,0x0
 8c8:	f18080e7          	jalr	-232(ra) # 7dc <print_hex>
 8cc:	01c0006f          	j	8e8 <printf+0x100>
 8d0:	00c12783          	lw	a5,12(sp)
 8d4:	0007a503          	lw	a0,0(a5)
 8d8:	00478713          	addi	a4,a5,4
 8dc:	00e12623          	sw	a4,12(sp)
 8e0:	00000097          	auipc	ra,0x0
 8e4:	da0080e7          	jalr	-608(ra) # 680 <print_string>
 8e8:	000b0413          	mv	s0,s6
 8ec:	00140413          	addi	s0,s0,1
 8f0:	f59ff06f          	j	848 <printf+0x60>
 8f4:	00c12783          	lw	a5,12(sp)
 8f8:	00200593          	li	a1,2
 8fc:	0007a503          	lw	a0,0(a5)
 900:	00478713          	addi	a4,a5,4
 904:	00e12623          	sw	a4,12(sp)
 908:	00000097          	auipc	ra,0x0
 90c:	e64080e7          	jalr	-412(ra) # 76c <print_hex_digits>
 910:	fd9ff06f          	j	8e8 <printf+0x100>
 914:	00c12783          	lw	a5,12(sp)
 918:	0007a503          	lw	a0,0(a5)
 91c:	00478713          	addi	a4,a5,4
 920:	00e12623          	sw	a4,12(sp)
 924:	00000097          	auipc	ra,0x0
 928:	da0080e7          	jalr	-608(ra) # 6c4 <print_dec>
 92c:	fbdff06f          	j	8e8 <printf+0x100>
 930:	000017b7          	lui	a5,0x1
 934:	b8c7a703          	lw	a4,-1140(a5) # b8c <f_putchar>
 938:	00c12783          	lw	a5,12(sp)
 93c:	0007a503          	lw	a0,0(a5)
 940:	00478693          	addi	a3,a5,4
 944:	00d12623          	sw	a3,12(sp)
 948:	000700e7          	jalr	a4
 94c:	f9dff06f          	j	8e8 <printf+0x100>
 950:	b8c9a783          	lw	a5,-1140(s3) # b8c <f_putchar>
 954:	000780e7          	jalr	a5
 958:	f95ff06f          	j	8ec <printf+0x104>

0000095c <DISPLAY>:
 95c:	00014000                                .@..

00000960 <OLED_RST>:
 960:	00010010                                ....

00000964 <OLED>:
 964:	00010008 6e696f43 74612073 6e696574     ....Coins attein
 974:	3a207374 00642520 6c6c6548 6f77206f     ts : %d.Hello wo
 984:	21646c72 00000000 33323130 37363534     rld!....01234567
 994:	42413938 46454443 00000000              89ABCDEF....

000009a0 <font>:
 9a0:	00000000 00002f00 00030000 14000003     ...../..........
 9b0:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 9c0:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 9d0:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 9e0:	00080800 00200000 20000000 02040810     ...... .... ....
 9f0:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 a00:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 a10:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 a20:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 a30:	00141400 0a110000 01000004 0007052d     ............-...
 a40:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 a50:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 a60:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 a70:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 a80:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 a90:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 aa0:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 ab0:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 ac0:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 ad0:	003f2102 01020000 20000201 00000020     .!?........  ...
 ae0:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 af0:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 b00:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 b10:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 b20:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 b30:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 b40:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 b50:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 b60:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 b70:	043f2100 02010000 00000102 00000000     .!?.............

00000b80 <back_color>:
	...

00000b81 <front_color>:
 b81:	                                         ...

00000b84 <cursor_y>:
 b84:	00000000                                ....

00000b88 <cursor_x>:
 b88:	00000000                                ....

00000b8c <f_putchar>:
 b8c:	00000000                                ....
