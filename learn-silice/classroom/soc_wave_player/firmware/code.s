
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
  20:	fb010113          	addi	sp,sp,-80 # ffb0 <f_putchar+0xf494>
  24:	00001737          	lui	a4,0x1
  28:	4dc78793          	addi	a5,a5,1244 # 4dc <display_putchar>
  2c:	04112623          	sw	ra,76(sp)
  30:	b0f72e23          	sw	a5,-1252(a4) # b1c <f_putchar>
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
  68:	324080e7          	jalr	804(ra) # 388 <oled_init>
  6c:	00000097          	auipc	ra,0x0
  70:	328080e7          	jalr	808(ra) # 394 <oled_fullscreen>
  74:	00000513          	li	a0,0
  78:	00000097          	auipc	ra,0x0
  7c:	3b4080e7          	jalr	948(ra) # 42c <oled_clear>
  80:	00000593          	li	a1,0
  84:	00000513          	li	a0,0
  88:	00000097          	auipc	ra,0x0
  8c:	42c080e7          	jalr	1068(ra) # 4b4 <display_set_cursor>
  90:	00000593          	li	a1,0
  94:	0ff00513          	li	a0,255
  98:	00000097          	auipc	ra,0x0
  9c:	430080e7          	jalr	1072(ra) # 4c8 <display_set_front_back_color>
  a0:	00000413          	li	s0,0
  a4:	000049b7          	lui	s3,0x4
  a8:	08000a93          	li	s5,128
  ac:	00040493          	mv	s1,s0
  b0:	00040a13          	mv	s4,s0
  b4:	01340933          	add	s2,s0,s3
  b8:	00000097          	auipc	ra,0x0
  bc:	3f0080e7          	jalr	1008(ra) # 4a8 <display_framebuffer>
  c0:	00950533          	add	a0,a0,s1
  c4:	01450023          	sb	s4,0(a0)
  c8:	08048493          	addi	s1,s1,128
  cc:	ff2496e3          	bne	s1,s2,b8 <main+0x9c>
  d0:	00140413          	addi	s0,s0,1
  d4:	fd541ce3          	bne	s0,s5,ac <main+0x90>
  d8:	000017b7          	lui	a5,0x1
  dc:	90c78793          	addi	a5,a5,-1780 # 90c <OLED+0x4>
  e0:	0007ab37          	lui	s6,0x7a
  e4:	00000493          	li	s1,0
  e8:	00000413          	li	s0,0
  ec:	00100a13          	li	s4,1
  f0:	00200913          	li	s2,2
  f4:	00f12623          	sw	a5,12(sp)
  f8:	11fb0b13          	addi	s6,s6,287 # 7a11f <__stacktop+0x6a11f>
  fc:	04400b93          	li	s7,68
 100:	07800c13          	li	s8,120
 104:	00c0006f          	j	110 <main+0xf4>
 108:	07800493          	li	s1,120
 10c:	00078a13          	mv	s4,a5
 110:	00048593          	mv	a1,s1
 114:	00040513          	mv	a0,s0
 118:	00000097          	auipc	ra,0x0
 11c:	39c080e7          	jalr	924(ra) # 4b4 <display_set_cursor>
 120:	00c12503          	lw	a0,12(sp)
 124:	00000097          	auipc	ra,0x0
 128:	668080e7          	jalr	1640(ra) # 78c <printf>
 12c:	c0002773          	rdcycle	a4
 130:	c00027f3          	rdcycle	a5
 134:	40e787b3          	sub	a5,a5,a4
 138:	fefb7ce3          	bgeu	s6,a5,130 <main+0x114>
 13c:	00848d93          	addi	s11,s1,8
 140:	00048993          	mv	s3,s1
 144:	03c40d13          	addi	s10,s0,60
 148:	00040a93          	mv	s5,s0
 14c:	00098c93          	mv	s9,s3
 150:	00000097          	auipc	ra,0x0
 154:	358080e7          	jalr	856(ra) # 4a8 <display_framebuffer>
 158:	007a9793          	slli	a5,s5,0x7
 15c:	013787b3          	add	a5,a5,s3
 160:	00f50533          	add	a0,a0,a5
 164:	01950023          	sb	s9,0(a0)
 168:	001a8a93          	addi	s5,s5,1
 16c:	ff5d12e3          	bne	s10,s5,150 <main+0x134>
 170:	00198993          	addi	s3,s3,1 # 4001 <f_putchar+0x34e5>
 174:	fdb99ae3          	bne	s3,s11,148 <main+0x12c>
 178:	01240433          	add	s0,s0,s2
 17c:	028bd663          	bge	s7,s0,1a8 <main+0x18c>
 180:	41200933          	neg	s2,s2
 184:	04000413          	li	s0,64
 188:	014484b3          	add	s1,s1,s4
 18c:	414007b3          	neg	a5,s4
 190:	f69c4ce3          	blt	s8,s1,108 <main+0xec>
 194:	0004c663          	bltz	s1,1a0 <main+0x184>
 198:	000a0793          	mv	a5,s4
 19c:	f71ff06f          	j	10c <main+0xf0>
 1a0:	00000493          	li	s1,0
 1a4:	f69ff06f          	j	10c <main+0xf0>
 1a8:	fe0450e3          	bgez	s0,188 <main+0x16c>
 1ac:	41200933          	neg	s2,s2
 1b0:	00000413          	li	s0,0
 1b4:	fd5ff06f          	j	188 <main+0x16c>

000001b8 <__divsi3>:
 1b8:	06054063          	bltz	a0,218 <__umodsi3+0x10>
 1bc:	0605c663          	bltz	a1,228 <__umodsi3+0x20>

000001c0 <__udivsi3>:
 1c0:	00058613          	mv	a2,a1
 1c4:	00050593          	mv	a1,a0
 1c8:	fff00513          	li	a0,-1
 1cc:	02060c63          	beqz	a2,204 <__udivsi3+0x44>
 1d0:	00100693          	li	a3,1
 1d4:	00b67a63          	bgeu	a2,a1,1e8 <__udivsi3+0x28>
 1d8:	00c05863          	blez	a2,1e8 <__udivsi3+0x28>
 1dc:	00161613          	slli	a2,a2,0x1
 1e0:	00169693          	slli	a3,a3,0x1
 1e4:	feb66ae3          	bltu	a2,a1,1d8 <__udivsi3+0x18>
 1e8:	00000513          	li	a0,0
 1ec:	00c5e663          	bltu	a1,a2,1f8 <__udivsi3+0x38>
 1f0:	40c585b3          	sub	a1,a1,a2
 1f4:	00d56533          	or	a0,a0,a3
 1f8:	0016d693          	srli	a3,a3,0x1
 1fc:	00165613          	srli	a2,a2,0x1
 200:	fe0696e3          	bnez	a3,1ec <__udivsi3+0x2c>
 204:	00008067          	ret

00000208 <__umodsi3>:
 208:	00008293          	mv	t0,ra
 20c:	fb5ff0ef          	jal	1c0 <__udivsi3>
 210:	00058513          	mv	a0,a1
 214:	00028067          	jr	t0
 218:	40a00533          	neg	a0,a0
 21c:	0005d863          	bgez	a1,22c <__umodsi3+0x24>
 220:	40b005b3          	neg	a1,a1
 224:	f95ff06f          	j	1b8 <__divsi3>
 228:	40b005b3          	neg	a1,a1
 22c:	00008293          	mv	t0,ra
 230:	f89ff0ef          	jal	1b8 <__divsi3>
 234:	40a00533          	neg	a0,a0
 238:	00028067          	jr	t0

0000023c <__modsi3>:
 23c:	00008293          	mv	t0,ra
 240:	0005ca63          	bltz	a1,254 <__modsi3+0x18>
 244:	00054c63          	bltz	a0,25c <__modsi3+0x20>
 248:	f79ff0ef          	jal	1c0 <__udivsi3>
 24c:	00058513          	mv	a0,a1
 250:	00028067          	jr	t0
 254:	40b005b3          	neg	a1,a1
 258:	fe0558e3          	bgez	a0,248 <__modsi3+0xc>
 25c:	40a00533          	neg	a0,a0
 260:	f61ff0ef          	jal	1c0 <__udivsi3>
 264:	40b00533          	neg	a0,a1
 268:	00028067          	jr	t0

0000026c <oled_wait>:
 26c:	00000013          	nop
 270:	00000013          	nop
 274:	00000013          	nop
 278:	00000013          	nop
 27c:	00000013          	nop
 280:	00000013          	nop
 284:	00000013          	nop
 288:	00008067          	ret

0000028c <oled_init_mode>:
 28c:	000017b7          	lui	a5,0x1
 290:	9047a703          	lw	a4,-1788(a5) # 904 <OLED_RST>
 294:	fe010113          	addi	sp,sp,-32
 298:	00112e23          	sw	ra,28(sp)
 29c:	00812c23          	sw	s0,24(sp)
 2a0:	00072023          	sw	zero,0(a4)
 2a4:	00040737          	lui	a4,0x40
 2a8:	00000013          	nop
 2ac:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 2b0:	fe071ce3          	bnez	a4,2a8 <oled_init_mode+0x1c>
 2b4:	9047a703          	lw	a4,-1788(a5)
 2b8:	00100693          	li	a3,1
 2bc:	00d72023          	sw	a3,0(a4)
 2c0:	00040737          	lui	a4,0x40
 2c4:	00000013          	nop
 2c8:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 2cc:	fe071ce3          	bnez	a4,2c4 <oled_init_mode+0x38>
 2d0:	9047a783          	lw	a5,-1788(a5)
 2d4:	0007a023          	sw	zero,0(a5)
 2d8:	000407b7          	lui	a5,0x40
 2dc:	00000013          	nop
 2e0:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 2e4:	fe079ce3          	bnez	a5,2dc <oled_init_mode+0x50>
 2e8:	00001737          	lui	a4,0x1
 2ec:	90872783          	lw	a5,-1784(a4) # 908 <OLED>
 2f0:	2af00693          	li	a3,687
 2f4:	00d7a023          	sw	a3,0(a5)
 2f8:	000407b7          	lui	a5,0x40
 2fc:	00000013          	nop
 300:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 304:	fe079ce3          	bnez	a5,2fc <oled_init_mode+0x70>
 308:	90872403          	lw	s0,-1784(a4)
 30c:	2a000793          	li	a5,672
 310:	00a12623          	sw	a0,12(sp)
 314:	00f42023          	sw	a5,0(s0)
 318:	00000097          	auipc	ra,0x0
 31c:	f54080e7          	jalr	-172(ra) # 26c <oled_wait>
 320:	00c12503          	lw	a0,12(sp)
 324:	4a000793          	li	a5,1184
 328:	00050463          	beqz	a0,330 <oled_init_mode+0xa4>
 32c:	42000793          	li	a5,1056
 330:	00f42023          	sw	a5,0(s0)
 334:	00000097          	auipc	ra,0x0
 338:	f38080e7          	jalr	-200(ra) # 26c <oled_wait>
 33c:	2fd00793          	li	a5,765
 340:	00f42023          	sw	a5,0(s0)
 344:	00000097          	auipc	ra,0x0
 348:	f28080e7          	jalr	-216(ra) # 26c <oled_wait>
 34c:	4b100793          	li	a5,1201
 350:	00f42023          	sw	a5,0(s0)
 354:	00000097          	auipc	ra,0x0
 358:	f18080e7          	jalr	-232(ra) # 26c <oled_wait>
 35c:	2a200793          	li	a5,674
 360:	00f42023          	sw	a5,0(s0)
 364:	00000097          	auipc	ra,0x0
 368:	f08080e7          	jalr	-248(ra) # 26c <oled_wait>
 36c:	40000793          	li	a5,1024
 370:	00f42023          	sw	a5,0(s0)
 374:	01812403          	lw	s0,24(sp)
 378:	01c12083          	lw	ra,28(sp)
 37c:	02010113          	addi	sp,sp,32
 380:	00000317          	auipc	t1,0x0
 384:	eec30067          	jr	-276(t1) # 26c <oled_wait>

00000388 <oled_init>:
 388:	00000513          	li	a0,0
 38c:	00000317          	auipc	t1,0x0
 390:	f0030067          	jr	-256(t1) # 28c <oled_init_mode>

00000394 <oled_fullscreen>:
 394:	ff010113          	addi	sp,sp,-16
 398:	000017b7          	lui	a5,0x1
 39c:	00812423          	sw	s0,8(sp)
 3a0:	9087a403          	lw	s0,-1784(a5) # 908 <OLED>
 3a4:	00112623          	sw	ra,12(sp)
 3a8:	00912223          	sw	s1,4(sp)
 3ac:	01212023          	sw	s2,0(sp)
 3b0:	21500793          	li	a5,533
 3b4:	00f42023          	sw	a5,0(s0)
 3b8:	40000913          	li	s2,1024
 3bc:	00000097          	auipc	ra,0x0
 3c0:	eb0080e7          	jalr	-336(ra) # 26c <oled_wait>
 3c4:	47f00493          	li	s1,1151
 3c8:	01242023          	sw	s2,0(s0)
 3cc:	00000097          	auipc	ra,0x0
 3d0:	ea0080e7          	jalr	-352(ra) # 26c <oled_wait>
 3d4:	00942023          	sw	s1,0(s0)
 3d8:	00000097          	auipc	ra,0x0
 3dc:	e94080e7          	jalr	-364(ra) # 26c <oled_wait>
 3e0:	27500793          	li	a5,629
 3e4:	00f42023          	sw	a5,0(s0)
 3e8:	00000097          	auipc	ra,0x0
 3ec:	e84080e7          	jalr	-380(ra) # 26c <oled_wait>
 3f0:	01242023          	sw	s2,0(s0)
 3f4:	00000097          	auipc	ra,0x0
 3f8:	e78080e7          	jalr	-392(ra) # 26c <oled_wait>
 3fc:	00942023          	sw	s1,0(s0)
 400:	00000097          	auipc	ra,0x0
 404:	e6c080e7          	jalr	-404(ra) # 26c <oled_wait>
 408:	25c00793          	li	a5,604
 40c:	00f42023          	sw	a5,0(s0)
 410:	00812403          	lw	s0,8(sp)
 414:	00c12083          	lw	ra,12(sp)
 418:	00412483          	lw	s1,4(sp)
 41c:	00012903          	lw	s2,0(sp)
 420:	01010113          	addi	sp,sp,16
 424:	00000317          	auipc	t1,0x0
 428:	e4830067          	jr	-440(t1) # 26c <oled_wait>

0000042c <oled_clear>:
 42c:	fe010113          	addi	sp,sp,-32
 430:	000017b7          	lui	a5,0x1
 434:	01312623          	sw	s3,12(sp)
 438:	9087a983          	lw	s3,-1784(a5) # 908 <OLED>
 43c:	00812c23          	sw	s0,24(sp)
 440:	01212823          	sw	s2,16(sp)
 444:	00112e23          	sw	ra,28(sp)
 448:	00912a23          	sw	s1,20(sp)
 44c:	08000913          	li	s2,128
 450:	40056413          	ori	s0,a0,1024
 454:	08000493          	li	s1,128
 458:	0089a023          	sw	s0,0(s3)
 45c:	00000097          	auipc	ra,0x0
 460:	e10080e7          	jalr	-496(ra) # 26c <oled_wait>
 464:	0089a023          	sw	s0,0(s3)
 468:	00000097          	auipc	ra,0x0
 46c:	e04080e7          	jalr	-508(ra) # 26c <oled_wait>
 470:	fff48493          	addi	s1,s1,-1
 474:	0089a023          	sw	s0,0(s3)
 478:	00000097          	auipc	ra,0x0
 47c:	df4080e7          	jalr	-524(ra) # 26c <oled_wait>
 480:	fc049ce3          	bnez	s1,458 <oled_clear+0x2c>
 484:	fff90913          	addi	s2,s2,-1
 488:	fc0916e3          	bnez	s2,454 <oled_clear+0x28>
 48c:	01c12083          	lw	ra,28(sp)
 490:	01812403          	lw	s0,24(sp)
 494:	01412483          	lw	s1,20(sp)
 498:	01012903          	lw	s2,16(sp)
 49c:	00c12983          	lw	s3,12(sp)
 4a0:	02010113          	addi	sp,sp,32
 4a4:	00008067          	ret

000004a8 <display_framebuffer>:
 4a8:	000017b7          	lui	a5,0x1
 4ac:	9007a503          	lw	a0,-1792(a5) # 900 <DISPLAY>
 4b0:	00008067          	ret

000004b4 <display_set_cursor>:
 4b4:	000017b7          	lui	a5,0x1
 4b8:	b0a7ac23          	sw	a0,-1256(a5) # b18 <cursor_x>
 4bc:	000017b7          	lui	a5,0x1
 4c0:	b0b7aa23          	sw	a1,-1260(a5) # b14 <cursor_y>
 4c4:	00008067          	ret

000004c8 <display_set_front_back_color>:
 4c8:	000017b7          	lui	a5,0x1
 4cc:	b0a788a3          	sb	a0,-1263(a5) # b11 <front_color>
 4d0:	000017b7          	lui	a5,0x1
 4d4:	b0b78823          	sb	a1,-1264(a5) # b10 <back_color>
 4d8:	00008067          	ret

000004dc <display_putchar>:
 4dc:	00a00793          	li	a5,10
 4e0:	00001737          	lui	a4,0x1
 4e4:	02f51663          	bne	a0,a5,510 <display_putchar+0x34>
 4e8:	b0072c23          	sw	zero,-1256(a4) # b18 <cursor_x>
 4ec:	00001737          	lui	a4,0x1
 4f0:	b1472783          	lw	a5,-1260(a4) # b14 <cursor_y>
 4f4:	00878793          	addi	a5,a5,8
 4f8:	b0f72a23          	sw	a5,-1260(a4)
 4fc:	07f00713          	li	a4,127
 500:	00f75663          	bge	a4,a5,50c <display_putchar+0x30>
 504:	000017b7          	lui	a5,0x1
 508:	b007aa23          	sw	zero,-1260(a5) # b14 <cursor_y>
 50c:	00008067          	ret
 510:	ff010113          	addi	sp,sp,-16
 514:	00812623          	sw	s0,12(sp)
 518:	01f00793          	li	a5,31
 51c:	0ca7d263          	bge	a5,a0,5e0 <display_putchar+0x104>
 520:	00001e37          	lui	t3,0x1
 524:	b14e2783          	lw	a5,-1260(t3) # b14 <cursor_y>
 528:	07800693          	li	a3,120
 52c:	00800593          	li	a1,8
 530:	00f6d663          	bge	a3,a5,53c <display_putchar+0x60>
 534:	08000593          	li	a1,128
 538:	40f585b3          	sub	a1,a1,a5
 53c:	b1872783          	lw	a5,-1256(a4)
 540:	07b00693          	li	a3,123
 544:	00500813          	li	a6,5
 548:	00f6d663          	bge	a3,a5,554 <display_putchar+0x78>
 54c:	08000813          	li	a6,128
 550:	40f80833          	sub	a6,a6,a5
 554:	000017b7          	lui	a5,0x1
 558:	9007a283          	lw	t0,-1792(a5) # 900 <DISPLAY>
 55c:	000016b7          	lui	a3,0x1
 560:	00251793          	slli	a5,a0,0x2
 564:	93068693          	addi	a3,a3,-1744 # 930 <font>
 568:	00a787b3          	add	a5,a5,a0
 56c:	00d78533          	add	a0,a5,a3
 570:	00100f93          	li	t6,1
 574:	00000693          	li	a3,0
 578:	000013b7          	lui	t2,0x1
 57c:	00001437          	lui	s0,0x1
 580:	06b6d063          	bge	a3,a1,5e0 <display_putchar+0x104>
 584:	00df9f33          	sll	t5,t6,a3
 588:	00050893          	mv	a7,a0
 58c:	00000613          	li	a2,0
 590:	03c0006f          	j	5cc <display_putchar+0xf0>
 594:	f608c783          	lbu	a5,-160(a7)
 598:	01e7f7b3          	and	a5,a5,t5
 59c:	02078e63          	beqz	a5,5d8 <display_putchar+0xfc>
 5a0:	b1144e83          	lbu	t4,-1263(s0) # b11 <front_color>
 5a4:	b1872783          	lw	a5,-1256(a4)
 5a8:	b14e2303          	lw	t1,-1260(t3)
 5ac:	00188893          	addi	a7,a7,1
 5b0:	00f607b3          	add	a5,a2,a5
 5b4:	00779793          	slli	a5,a5,0x7
 5b8:	00668333          	add	t1,a3,t1
 5bc:	006787b3          	add	a5,a5,t1
 5c0:	00f287b3          	add	a5,t0,a5
 5c4:	01d78023          	sb	t4,0(a5)
 5c8:	00160613          	addi	a2,a2,1
 5cc:	fd0644e3          	blt	a2,a6,594 <display_putchar+0xb8>
 5d0:	00168693          	addi	a3,a3,1
 5d4:	fadff06f          	j	580 <display_putchar+0xa4>
 5d8:	b103ce83          	lbu	t4,-1264(t2) # b10 <back_color>
 5dc:	fc9ff06f          	j	5a4 <display_putchar+0xc8>
 5e0:	b1872783          	lw	a5,-1256(a4)
 5e4:	07f00693          	li	a3,127
 5e8:	00578793          	addi	a5,a5,5
 5ec:	00f6c663          	blt	a3,a5,5f8 <display_putchar+0x11c>
 5f0:	b0f72c23          	sw	a5,-1256(a4)
 5f4:	0240006f          	j	618 <display_putchar+0x13c>
 5f8:	b0072c23          	sw	zero,-1256(a4)
 5fc:	00001737          	lui	a4,0x1
 600:	b1472783          	lw	a5,-1260(a4) # b14 <cursor_y>
 604:	00878793          	addi	a5,a5,8
 608:	b0f72a23          	sw	a5,-1260(a4)
 60c:	00f6d663          	bge	a3,a5,618 <display_putchar+0x13c>
 610:	000017b7          	lui	a5,0x1
 614:	b007aa23          	sw	zero,-1260(a5) # b14 <cursor_y>
 618:	00c12403          	lw	s0,12(sp)
 61c:	01010113          	addi	sp,sp,16
 620:	00008067          	ret

00000624 <print_string>:
 624:	ff010113          	addi	sp,sp,-16
 628:	00812423          	sw	s0,8(sp)
 62c:	00912223          	sw	s1,4(sp)
 630:	00112623          	sw	ra,12(sp)
 634:	00050413          	mv	s0,a0
 638:	000014b7          	lui	s1,0x1
 63c:	00044503          	lbu	a0,0(s0)
 640:	00051c63          	bnez	a0,658 <print_string+0x34>
 644:	00c12083          	lw	ra,12(sp)
 648:	00812403          	lw	s0,8(sp)
 64c:	00412483          	lw	s1,4(sp)
 650:	01010113          	addi	sp,sp,16
 654:	00008067          	ret
 658:	b1c4a783          	lw	a5,-1252(s1) # b1c <f_putchar>
 65c:	00140413          	addi	s0,s0,1
 660:	000780e7          	jalr	a5
 664:	fd9ff06f          	j	63c <print_string+0x18>

00000668 <print_dec>:
 668:	ef010113          	addi	sp,sp,-272
 66c:	10812423          	sw	s0,264(sp)
 670:	10912223          	sw	s1,260(sp)
 674:	10112623          	sw	ra,268(sp)
 678:	11212023          	sw	s2,256(sp)
 67c:	00050413          	mv	s0,a0
 680:	000014b7          	lui	s1,0x1
 684:	08045063          	bgez	s0,704 <print_dec+0x9c>
 688:	b1c4a783          	lw	a5,-1252(s1) # b1c <f_putchar>
 68c:	02d00513          	li	a0,45
 690:	40800433          	neg	s0,s0
 694:	000780e7          	jalr	a5
 698:	fedff06f          	j	684 <print_dec+0x1c>
 69c:	00040513          	mv	a0,s0
 6a0:	00a00593          	li	a1,10
 6a4:	00000097          	auipc	ra,0x0
 6a8:	b14080e7          	jalr	-1260(ra) # 1b8 <__divsi3>
 6ac:	00251793          	slli	a5,a0,0x2
 6b0:	00f507b3          	add	a5,a0,a5
 6b4:	00179793          	slli	a5,a5,0x1
 6b8:	40f40433          	sub	s0,s0,a5
 6bc:	00148493          	addi	s1,s1,1
 6c0:	fe848fa3          	sb	s0,-1(s1)
 6c4:	00050413          	mv	s0,a0
 6c8:	fc041ae3          	bnez	s0,69c <print_dec+0x34>
 6cc:	fd2488e3          	beq	s1,s2,69c <print_dec+0x34>
 6d0:	00001437          	lui	s0,0x1
 6d4:	fff4c503          	lbu	a0,-1(s1)
 6d8:	b1c42783          	lw	a5,-1252(s0) # b1c <f_putchar>
 6dc:	fff48493          	addi	s1,s1,-1
 6e0:	03050513          	addi	a0,a0,48
 6e4:	000780e7          	jalr	a5
 6e8:	ff2496e3          	bne	s1,s2,6d4 <print_dec+0x6c>
 6ec:	10c12083          	lw	ra,268(sp)
 6f0:	10812403          	lw	s0,264(sp)
 6f4:	10412483          	lw	s1,260(sp)
 6f8:	10012903          	lw	s2,256(sp)
 6fc:	11010113          	addi	sp,sp,272
 700:	00008067          	ret
 704:	00010493          	mv	s1,sp
 708:	00010913          	mv	s2,sp
 70c:	fbdff06f          	j	6c8 <print_dec+0x60>

00000710 <print_hex_digits>:
 710:	fe010113          	addi	sp,sp,-32
 714:	00812c23          	sw	s0,24(sp)
 718:	00912a23          	sw	s1,20(sp)
 71c:	fff58413          	addi	s0,a1,-1
 720:	000014b7          	lui	s1,0x1
 724:	01212823          	sw	s2,16(sp)
 728:	01312623          	sw	s3,12(sp)
 72c:	00112e23          	sw	ra,28(sp)
 730:	00050993          	mv	s3,a0
 734:	00241413          	slli	s0,s0,0x2
 738:	91c48493          	addi	s1,s1,-1764 # 91c <OLED+0x14>
 73c:	00001937          	lui	s2,0x1
 740:	02045063          	bgez	s0,760 <print_hex_digits+0x50>
 744:	01c12083          	lw	ra,28(sp)
 748:	01812403          	lw	s0,24(sp)
 74c:	01412483          	lw	s1,20(sp)
 750:	01012903          	lw	s2,16(sp)
 754:	00c12983          	lw	s3,12(sp)
 758:	02010113          	addi	sp,sp,32
 75c:	00008067          	ret
 760:	0089d7b3          	srl	a5,s3,s0
 764:	00f7f793          	andi	a5,a5,15
 768:	00f487b3          	add	a5,s1,a5
 76c:	b1c92703          	lw	a4,-1252(s2) # b1c <f_putchar>
 770:	0007c503          	lbu	a0,0(a5)
 774:	ffc40413          	addi	s0,s0,-4
 778:	000700e7          	jalr	a4
 77c:	fc5ff06f          	j	740 <print_hex_digits+0x30>

00000780 <print_hex>:
 780:	00800593          	li	a1,8
 784:	00000317          	auipc	t1,0x0
 788:	f8c30067          	jr	-116(t1) # 710 <print_hex_digits>

0000078c <printf>:
 78c:	fb010113          	addi	sp,sp,-80
 790:	04f12223          	sw	a5,68(sp)
 794:	03410793          	addi	a5,sp,52
 798:	02812423          	sw	s0,40(sp)
 79c:	02912223          	sw	s1,36(sp)
 7a0:	03212023          	sw	s2,32(sp)
 7a4:	01312e23          	sw	s3,28(sp)
 7a8:	01412c23          	sw	s4,24(sp)
 7ac:	01512a23          	sw	s5,20(sp)
 7b0:	02112623          	sw	ra,44(sp)
 7b4:	01612823          	sw	s6,16(sp)
 7b8:	00050413          	mv	s0,a0
 7bc:	02b12a23          	sw	a1,52(sp)
 7c0:	02c12c23          	sw	a2,56(sp)
 7c4:	02d12e23          	sw	a3,60(sp)
 7c8:	04e12023          	sw	a4,64(sp)
 7cc:	05012423          	sw	a6,72(sp)
 7d0:	05112623          	sw	a7,76(sp)
 7d4:	00f12623          	sw	a5,12(sp)
 7d8:	02500913          	li	s2,37
 7dc:	000019b7          	lui	s3,0x1
 7e0:	06400493          	li	s1,100
 7e4:	07300a13          	li	s4,115
 7e8:	06200a93          	li	s5,98
 7ec:	00044503          	lbu	a0,0(s0)
 7f0:	02051663          	bnez	a0,81c <printf+0x90>
 7f4:	02c12083          	lw	ra,44(sp)
 7f8:	02812403          	lw	s0,40(sp)
 7fc:	02412483          	lw	s1,36(sp)
 800:	02012903          	lw	s2,32(sp)
 804:	01c12983          	lw	s3,28(sp)
 808:	01812a03          	lw	s4,24(sp)
 80c:	01412a83          	lw	s5,20(sp)
 810:	01012b03          	lw	s6,16(sp)
 814:	05010113          	addi	sp,sp,80
 818:	00008067          	ret
 81c:	0d251c63          	bne	a0,s2,8f4 <printf+0x168>
 820:	00144503          	lbu	a0,1(s0)
 824:	00140b13          	addi	s6,s0,1
 828:	08950863          	beq	a0,s1,8b8 <printf+0x12c>
 82c:	02a4e063          	bltu	s1,a0,84c <printf+0xc0>
 830:	07550463          	beq	a0,s5,898 <printf+0x10c>
 834:	06300793          	li	a5,99
 838:	08f50e63          	beq	a0,a5,8d4 <printf+0x148>
 83c:	000017b7          	lui	a5,0x1
 840:	b1c7a783          	lw	a5,-1252(a5) # b1c <f_putchar>
 844:	000780e7          	jalr	a5
 848:	0440006f          	j	88c <printf+0x100>
 84c:	03450463          	beq	a0,s4,874 <printf+0xe8>
 850:	07800793          	li	a5,120
 854:	fef514e3          	bne	a0,a5,83c <printf+0xb0>
 858:	00c12783          	lw	a5,12(sp)
 85c:	0007a503          	lw	a0,0(a5)
 860:	00478713          	addi	a4,a5,4
 864:	00e12623          	sw	a4,12(sp)
 868:	00000097          	auipc	ra,0x0
 86c:	f18080e7          	jalr	-232(ra) # 780 <print_hex>
 870:	01c0006f          	j	88c <printf+0x100>
 874:	00c12783          	lw	a5,12(sp)
 878:	0007a503          	lw	a0,0(a5)
 87c:	00478713          	addi	a4,a5,4
 880:	00e12623          	sw	a4,12(sp)
 884:	00000097          	auipc	ra,0x0
 888:	da0080e7          	jalr	-608(ra) # 624 <print_string>
 88c:	000b0413          	mv	s0,s6
 890:	00140413          	addi	s0,s0,1
 894:	f59ff06f          	j	7ec <printf+0x60>
 898:	00c12783          	lw	a5,12(sp)
 89c:	00200593          	li	a1,2
 8a0:	0007a503          	lw	a0,0(a5)
 8a4:	00478713          	addi	a4,a5,4
 8a8:	00e12623          	sw	a4,12(sp)
 8ac:	00000097          	auipc	ra,0x0
 8b0:	e64080e7          	jalr	-412(ra) # 710 <print_hex_digits>
 8b4:	fd9ff06f          	j	88c <printf+0x100>
 8b8:	00c12783          	lw	a5,12(sp)
 8bc:	0007a503          	lw	a0,0(a5)
 8c0:	00478713          	addi	a4,a5,4
 8c4:	00e12623          	sw	a4,12(sp)
 8c8:	00000097          	auipc	ra,0x0
 8cc:	da0080e7          	jalr	-608(ra) # 668 <print_dec>
 8d0:	fbdff06f          	j	88c <printf+0x100>
 8d4:	000017b7          	lui	a5,0x1
 8d8:	b1c7a703          	lw	a4,-1252(a5) # b1c <f_putchar>
 8dc:	00c12783          	lw	a5,12(sp)
 8e0:	0007a503          	lw	a0,0(a5)
 8e4:	00478693          	addi	a3,a5,4
 8e8:	00d12623          	sw	a3,12(sp)
 8ec:	000700e7          	jalr	a4
 8f0:	f9dff06f          	j	88c <printf+0x100>
 8f4:	b1c9a783          	lw	a5,-1252(s3) # b1c <f_putchar>
 8f8:	000780e7          	jalr	a5
 8fc:	f95ff06f          	j	890 <printf+0x104>

00000900 <DISPLAY>:
 900:	00014000                                .@..

00000904 <OLED_RST>:
 904:	00010010                                ....

00000908 <OLED>:
 908:	00010008 6c6c6548 6f77206f 21646c72     ....Hello world!
 918:	00000000 33323130 37363534 42413938     ....0123456789AB
 928:	46454443 00000000                       CDEF....

00000930 <font>:
 930:	00000000 00002f00 00030000 14000003     ...../..........
 940:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 950:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 960:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 970:	00080800 00200000 20000000 02040810     ...... .... ....
 980:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 990:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 9a0:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 9b0:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 9c0:	00141400 0a110000 01000004 0007052d     ............-...
 9d0:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 9e0:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 9f0:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 a00:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 a10:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 a20:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 a30:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 a40:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 a50:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 a60:	003f2102 01020000 20000201 00000020     .!?........  ...
 a70:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 a80:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 a90:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 aa0:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 ab0:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 ac0:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 ad0:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 ae0:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 af0:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 b00:	043f2100 02010000 00000102 00000000     .!?.............

00000b10 <back_color>:
	...

00000b11 <front_color>:
 b11:	                                         ...

00000b14 <cursor_y>:
 b14:	00000000                                ....

00000b18 <cursor_x>:
 b18:	00000000                                ....

00000b1c <f_putchar>:
 b1c:	00000000                                ....
