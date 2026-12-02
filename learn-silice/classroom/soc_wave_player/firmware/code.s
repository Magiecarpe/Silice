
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
  20:	fb010113          	addi	sp,sp,-80 # ffb0 <f_putchar+0xf400>
  24:	00001737          	lui	a4,0x1
  28:	55878793          	addi	a5,a5,1368 # 558 <display_putchar>
  2c:	04112623          	sw	ra,76(sp)
  30:	baf72823          	sw	a5,-1104(a4) # bb0 <f_putchar>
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
  68:	3a0080e7          	jalr	928(ra) # 404 <oled_init>
  6c:	00000097          	auipc	ra,0x0
  70:	3a4080e7          	jalr	932(ra) # 410 <oled_fullscreen>
  74:	00000513          	li	a0,0
  78:	00000097          	auipc	ra,0x0
  7c:	430080e7          	jalr	1072(ra) # 4a8 <oled_clear>
  80:	00000593          	li	a1,0
  84:	00000513          	li	a0,0
  88:	00000097          	auipc	ra,0x0
  8c:	4a8080e7          	jalr	1192(ra) # 530 <display_set_cursor>
  90:	00000593          	li	a1,0
  94:	0ff00513          	li	a0,255
  98:	00000097          	auipc	ra,0x0
  9c:	4ac080e7          	jalr	1196(ra) # 544 <display_set_front_back_color>
  a0:	00000413          	li	s0,0
  a4:	000049b7          	lui	s3,0x4
  a8:	08000a93          	li	s5,128
  ac:	00040493          	mv	s1,s0
  b0:	00040a13          	mv	s4,s0
  b4:	01340933          	add	s2,s0,s3
  b8:	00000097          	auipc	ra,0x0
  bc:	46c080e7          	jalr	1132(ra) # 524 <display_framebuffer>
  c0:	00950533          	add	a0,a0,s1
  c4:	01450023          	sb	s4,0(a0)
  c8:	08048493          	addi	s1,s1,128
  cc:	ff2496e3          	bne	s1,s2,b8 <main+0x9c>
  d0:	00140413          	addi	s0,s0,1
  d4:	fd541ce3          	bne	s0,s5,ac <main+0x90>
  d8:	000017b7          	lui	a5,0x1
  dc:	98c78793          	addi	a5,a5,-1652 # 98c <OLED+0x4>
  e0:	00f12223          	sw	a5,4(sp)
  e4:	000017b7          	lui	a5,0x1
  e8:	9a078793          	addi	a5,a5,-1632 # 9a0 <OLED+0x18>
  ec:	00200a13          	li	s4,2
  f0:	00f12423          	sw	a5,8(sp)
  f4:	0007abb7          	lui	s7,0x7a
  f8:	000017b7          	lui	a5,0x1
  fc:	9807a903          	lw	s2,-1664(a5) # 980 <SNDGEN>
 100:	00000b13          	li	s6,0
 104:	00800493          	li	s1,8
 108:	00000413          	li	s0,0
 10c:	000a0993          	mv	s3,s4
 110:	11fb8b93          	addi	s7,s7,287 # 7a11f <__stacktop+0x6a11f>
 114:	00100c13          	li	s8,1
 118:	00c0006f          	j	124 <main+0x108>
 11c:	000a0713          	mv	a4,s4
 120:	00070a13          	mv	s4,a4
 124:	00000593          	li	a1,0
 128:	00000513          	li	a0,0
 12c:	00000097          	auipc	ra,0x0
 130:	404080e7          	jalr	1028(ra) # 530 <display_set_cursor>
 134:	00412503          	lw	a0,4(sp)
 138:	000b0593          	mv	a1,s6
 13c:	00000097          	auipc	ra,0x0
 140:	6cc080e7          	jalr	1740(ra) # 808 <printf>
 144:	00048593          	mv	a1,s1
 148:	00040513          	mv	a0,s0
 14c:	00000097          	auipc	ra,0x0
 150:	3e4080e7          	jalr	996(ra) # 530 <display_set_cursor>
 154:	00812503          	lw	a0,8(sp)
 158:	00000097          	auipc	ra,0x0
 15c:	6b0080e7          	jalr	1712(ra) # 808 <printf>
 160:	c0002773          	rdcycle	a4
 164:	c00027f3          	rdcycle	a5
 168:	40e787b3          	sub	a5,a5,a4
 16c:	fefbfce3          	bgeu	s7,a5,164 <main+0x148>
 170:	00848d93          	addi	s11,s1,8
 174:	00048a93          	mv	s5,s1
 178:	03c40713          	addi	a4,s0,60
 17c:	00040c93          	mv	s9,s0
 180:	000a8d13          	mv	s10,s5
 184:	00e12623          	sw	a4,12(sp)
 188:	00000097          	auipc	ra,0x0
 18c:	39c080e7          	jalr	924(ra) # 524 <display_framebuffer>
 190:	007c9793          	slli	a5,s9,0x7
 194:	015787b3          	add	a5,a5,s5
 198:	00c12703          	lw	a4,12(sp)
 19c:	00f50533          	add	a0,a0,a5
 1a0:	01a50023          	sb	s10,0(a0)
 1a4:	001c8c93          	addi	s9,s9,1
 1a8:	fd971ee3          	bne	a4,s9,184 <main+0x168>
 1ac:	001a8a93          	addi	s5,s5,1
 1b0:	fd5d96e3          	bne	s11,s5,17c <main+0x160>
 1b4:	01340433          	add	s0,s0,s3
 1b8:	04400713          	li	a4,68
 1bc:	04875263          	bge	a4,s0,200 <main+0x1e4>
 1c0:	413009b3          	neg	s3,s3
 1c4:	01892023          	sw	s8,0(s2)
 1c8:	00100793          	li	a5,1
 1cc:	00070413          	mv	s0,a4
 1d0:	014484b3          	add	s1,s1,s4
 1d4:	07800693          	li	a3,120
 1d8:	41400733          	neg	a4,s4
 1dc:	0496d063          	bge	a3,s1,21c <main+0x200>
 1e0:	00178793          	addi	a5,a5,1
 1e4:	01892023          	sw	s8,0(s2)
 1e8:	00068493          	mv	s1,a3
 1ec:	00200693          	li	a3,2
 1f0:	f2d798e3          	bne	a5,a3,120 <main+0x104>
 1f4:	001b0b13          	addi	s6,s6,1
 1f8:	00f92023          	sw	a5,0(s2)
 1fc:	f25ff06f          	j	120 <main+0x104>
 200:	00000793          	li	a5,0
 204:	fc0456e3          	bgez	s0,1d0 <main+0x1b4>
 208:	413009b3          	neg	s3,s3
 20c:	01892023          	sw	s8,0(s2)
 210:	00100793          	li	a5,1
 214:	00000413          	li	s0,0
 218:	fb9ff06f          	j	1d0 <main+0x1b4>
 21c:	00700693          	li	a3,7
 220:	ee96cee3          	blt	a3,s1,11c <main+0x100>
 224:	00178793          	addi	a5,a5,1
 228:	01892023          	sw	s8,0(s2)
 22c:	00800493          	li	s1,8
 230:	fbdff06f          	j	1ec <main+0x1d0>

00000234 <__divsi3>:
 234:	06054063          	bltz	a0,294 <__umodsi3+0x10>
 238:	0605c663          	bltz	a1,2a4 <__umodsi3+0x20>

0000023c <__udivsi3>:
 23c:	00058613          	mv	a2,a1
 240:	00050593          	mv	a1,a0
 244:	fff00513          	li	a0,-1
 248:	02060c63          	beqz	a2,280 <__udivsi3+0x44>
 24c:	00100693          	li	a3,1
 250:	00b67a63          	bgeu	a2,a1,264 <__udivsi3+0x28>
 254:	00c05863          	blez	a2,264 <__udivsi3+0x28>
 258:	00161613          	slli	a2,a2,0x1
 25c:	00169693          	slli	a3,a3,0x1
 260:	feb66ae3          	bltu	a2,a1,254 <__udivsi3+0x18>
 264:	00000513          	li	a0,0
 268:	00c5e663          	bltu	a1,a2,274 <__udivsi3+0x38>
 26c:	40c585b3          	sub	a1,a1,a2
 270:	00d56533          	or	a0,a0,a3
 274:	0016d693          	srli	a3,a3,0x1
 278:	00165613          	srli	a2,a2,0x1
 27c:	fe0696e3          	bnez	a3,268 <__udivsi3+0x2c>
 280:	00008067          	ret

00000284 <__umodsi3>:
 284:	00008293          	mv	t0,ra
 288:	fb5ff0ef          	jal	23c <__udivsi3>
 28c:	00058513          	mv	a0,a1
 290:	00028067          	jr	t0
 294:	40a00533          	neg	a0,a0
 298:	0005d863          	bgez	a1,2a8 <__umodsi3+0x24>
 29c:	40b005b3          	neg	a1,a1
 2a0:	f95ff06f          	j	234 <__divsi3>
 2a4:	40b005b3          	neg	a1,a1
 2a8:	00008293          	mv	t0,ra
 2ac:	f89ff0ef          	jal	234 <__divsi3>
 2b0:	40a00533          	neg	a0,a0
 2b4:	00028067          	jr	t0

000002b8 <__modsi3>:
 2b8:	00008293          	mv	t0,ra
 2bc:	0005ca63          	bltz	a1,2d0 <__modsi3+0x18>
 2c0:	00054c63          	bltz	a0,2d8 <__modsi3+0x20>
 2c4:	f79ff0ef          	jal	23c <__udivsi3>
 2c8:	00058513          	mv	a0,a1
 2cc:	00028067          	jr	t0
 2d0:	40b005b3          	neg	a1,a1
 2d4:	fe0558e3          	bgez	a0,2c4 <__modsi3+0xc>
 2d8:	40a00533          	neg	a0,a0
 2dc:	f61ff0ef          	jal	23c <__udivsi3>
 2e0:	40b00533          	neg	a0,a1
 2e4:	00028067          	jr	t0

000002e8 <oled_wait>:
 2e8:	00000013          	nop
 2ec:	00000013          	nop
 2f0:	00000013          	nop
 2f4:	00000013          	nop
 2f8:	00000013          	nop
 2fc:	00000013          	nop
 300:	00000013          	nop
 304:	00008067          	ret

00000308 <oled_init_mode>:
 308:	000017b7          	lui	a5,0x1
 30c:	9847a703          	lw	a4,-1660(a5) # 984 <OLED_RST>
 310:	fe010113          	addi	sp,sp,-32
 314:	00112e23          	sw	ra,28(sp)
 318:	00812c23          	sw	s0,24(sp)
 31c:	00072023          	sw	zero,0(a4)
 320:	00040737          	lui	a4,0x40
 324:	00000013          	nop
 328:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 32c:	fe071ce3          	bnez	a4,324 <oled_init_mode+0x1c>
 330:	9847a703          	lw	a4,-1660(a5)
 334:	00100693          	li	a3,1
 338:	00d72023          	sw	a3,0(a4)
 33c:	00040737          	lui	a4,0x40
 340:	00000013          	nop
 344:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 348:	fe071ce3          	bnez	a4,340 <oled_init_mode+0x38>
 34c:	9847a783          	lw	a5,-1660(a5)
 350:	0007a023          	sw	zero,0(a5)
 354:	000407b7          	lui	a5,0x40
 358:	00000013          	nop
 35c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 360:	fe079ce3          	bnez	a5,358 <oled_init_mode+0x50>
 364:	00001737          	lui	a4,0x1
 368:	98872783          	lw	a5,-1656(a4) # 988 <OLED>
 36c:	2af00693          	li	a3,687
 370:	00d7a023          	sw	a3,0(a5)
 374:	000407b7          	lui	a5,0x40
 378:	00000013          	nop
 37c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 380:	fe079ce3          	bnez	a5,378 <oled_init_mode+0x70>
 384:	98872403          	lw	s0,-1656(a4)
 388:	2a000793          	li	a5,672
 38c:	00a12623          	sw	a0,12(sp)
 390:	00f42023          	sw	a5,0(s0)
 394:	00000097          	auipc	ra,0x0
 398:	f54080e7          	jalr	-172(ra) # 2e8 <oled_wait>
 39c:	00c12503          	lw	a0,12(sp)
 3a0:	4a000793          	li	a5,1184
 3a4:	00050463          	beqz	a0,3ac <oled_init_mode+0xa4>
 3a8:	42000793          	li	a5,1056
 3ac:	00f42023          	sw	a5,0(s0)
 3b0:	00000097          	auipc	ra,0x0
 3b4:	f38080e7          	jalr	-200(ra) # 2e8 <oled_wait>
 3b8:	2fd00793          	li	a5,765
 3bc:	00f42023          	sw	a5,0(s0)
 3c0:	00000097          	auipc	ra,0x0
 3c4:	f28080e7          	jalr	-216(ra) # 2e8 <oled_wait>
 3c8:	4b100793          	li	a5,1201
 3cc:	00f42023          	sw	a5,0(s0)
 3d0:	00000097          	auipc	ra,0x0
 3d4:	f18080e7          	jalr	-232(ra) # 2e8 <oled_wait>
 3d8:	2a200793          	li	a5,674
 3dc:	00f42023          	sw	a5,0(s0)
 3e0:	00000097          	auipc	ra,0x0
 3e4:	f08080e7          	jalr	-248(ra) # 2e8 <oled_wait>
 3e8:	40000793          	li	a5,1024
 3ec:	00f42023          	sw	a5,0(s0)
 3f0:	01812403          	lw	s0,24(sp)
 3f4:	01c12083          	lw	ra,28(sp)
 3f8:	02010113          	addi	sp,sp,32
 3fc:	00000317          	auipc	t1,0x0
 400:	eec30067          	jr	-276(t1) # 2e8 <oled_wait>

00000404 <oled_init>:
 404:	00000513          	li	a0,0
 408:	00000317          	auipc	t1,0x0
 40c:	f0030067          	jr	-256(t1) # 308 <oled_init_mode>

00000410 <oled_fullscreen>:
 410:	ff010113          	addi	sp,sp,-16
 414:	000017b7          	lui	a5,0x1
 418:	00812423          	sw	s0,8(sp)
 41c:	9887a403          	lw	s0,-1656(a5) # 988 <OLED>
 420:	00112623          	sw	ra,12(sp)
 424:	00912223          	sw	s1,4(sp)
 428:	01212023          	sw	s2,0(sp)
 42c:	21500793          	li	a5,533
 430:	00f42023          	sw	a5,0(s0)
 434:	40000913          	li	s2,1024
 438:	00000097          	auipc	ra,0x0
 43c:	eb0080e7          	jalr	-336(ra) # 2e8 <oled_wait>
 440:	47f00493          	li	s1,1151
 444:	01242023          	sw	s2,0(s0)
 448:	00000097          	auipc	ra,0x0
 44c:	ea0080e7          	jalr	-352(ra) # 2e8 <oled_wait>
 450:	00942023          	sw	s1,0(s0)
 454:	00000097          	auipc	ra,0x0
 458:	e94080e7          	jalr	-364(ra) # 2e8 <oled_wait>
 45c:	27500793          	li	a5,629
 460:	00f42023          	sw	a5,0(s0)
 464:	00000097          	auipc	ra,0x0
 468:	e84080e7          	jalr	-380(ra) # 2e8 <oled_wait>
 46c:	01242023          	sw	s2,0(s0)
 470:	00000097          	auipc	ra,0x0
 474:	e78080e7          	jalr	-392(ra) # 2e8 <oled_wait>
 478:	00942023          	sw	s1,0(s0)
 47c:	00000097          	auipc	ra,0x0
 480:	e6c080e7          	jalr	-404(ra) # 2e8 <oled_wait>
 484:	25c00793          	li	a5,604
 488:	00f42023          	sw	a5,0(s0)
 48c:	00812403          	lw	s0,8(sp)
 490:	00c12083          	lw	ra,12(sp)
 494:	00412483          	lw	s1,4(sp)
 498:	00012903          	lw	s2,0(sp)
 49c:	01010113          	addi	sp,sp,16
 4a0:	00000317          	auipc	t1,0x0
 4a4:	e4830067          	jr	-440(t1) # 2e8 <oled_wait>

000004a8 <oled_clear>:
 4a8:	fe010113          	addi	sp,sp,-32
 4ac:	000017b7          	lui	a5,0x1
 4b0:	01312623          	sw	s3,12(sp)
 4b4:	9887a983          	lw	s3,-1656(a5) # 988 <OLED>
 4b8:	00812c23          	sw	s0,24(sp)
 4bc:	01212823          	sw	s2,16(sp)
 4c0:	00112e23          	sw	ra,28(sp)
 4c4:	00912a23          	sw	s1,20(sp)
 4c8:	08000913          	li	s2,128
 4cc:	40056413          	ori	s0,a0,1024
 4d0:	08000493          	li	s1,128
 4d4:	0089a023          	sw	s0,0(s3) # 4000 <f_putchar+0x3450>
 4d8:	00000097          	auipc	ra,0x0
 4dc:	e10080e7          	jalr	-496(ra) # 2e8 <oled_wait>
 4e0:	0089a023          	sw	s0,0(s3)
 4e4:	00000097          	auipc	ra,0x0
 4e8:	e04080e7          	jalr	-508(ra) # 2e8 <oled_wait>
 4ec:	fff48493          	addi	s1,s1,-1
 4f0:	0089a023          	sw	s0,0(s3)
 4f4:	00000097          	auipc	ra,0x0
 4f8:	df4080e7          	jalr	-524(ra) # 2e8 <oled_wait>
 4fc:	fc049ce3          	bnez	s1,4d4 <oled_clear+0x2c>
 500:	fff90913          	addi	s2,s2,-1
 504:	fc0916e3          	bnez	s2,4d0 <oled_clear+0x28>
 508:	01c12083          	lw	ra,28(sp)
 50c:	01812403          	lw	s0,24(sp)
 510:	01412483          	lw	s1,20(sp)
 514:	01012903          	lw	s2,16(sp)
 518:	00c12983          	lw	s3,12(sp)
 51c:	02010113          	addi	sp,sp,32
 520:	00008067          	ret

00000524 <display_framebuffer>:
 524:	000017b7          	lui	a5,0x1
 528:	97c7a503          	lw	a0,-1668(a5) # 97c <DISPLAY>
 52c:	00008067          	ret

00000530 <display_set_cursor>:
 530:	000017b7          	lui	a5,0x1
 534:	baa7a623          	sw	a0,-1108(a5) # bac <cursor_x>
 538:	000017b7          	lui	a5,0x1
 53c:	bab7a423          	sw	a1,-1112(a5) # ba8 <cursor_y>
 540:	00008067          	ret

00000544 <display_set_front_back_color>:
 544:	000017b7          	lui	a5,0x1
 548:	baa782a3          	sb	a0,-1115(a5) # ba5 <front_color>
 54c:	000017b7          	lui	a5,0x1
 550:	bab78223          	sb	a1,-1116(a5) # ba4 <back_color>
 554:	00008067          	ret

00000558 <display_putchar>:
 558:	00a00793          	li	a5,10
 55c:	00001737          	lui	a4,0x1
 560:	02f51663          	bne	a0,a5,58c <display_putchar+0x34>
 564:	ba072623          	sw	zero,-1108(a4) # bac <cursor_x>
 568:	00001737          	lui	a4,0x1
 56c:	ba872783          	lw	a5,-1112(a4) # ba8 <cursor_y>
 570:	00878793          	addi	a5,a5,8
 574:	baf72423          	sw	a5,-1112(a4)
 578:	07f00713          	li	a4,127
 57c:	00f75663          	bge	a4,a5,588 <display_putchar+0x30>
 580:	000017b7          	lui	a5,0x1
 584:	ba07a423          	sw	zero,-1112(a5) # ba8 <cursor_y>
 588:	00008067          	ret
 58c:	ff010113          	addi	sp,sp,-16
 590:	00812623          	sw	s0,12(sp)
 594:	01f00793          	li	a5,31
 598:	0ca7d263          	bge	a5,a0,65c <display_putchar+0x104>
 59c:	00001e37          	lui	t3,0x1
 5a0:	ba8e2783          	lw	a5,-1112(t3) # ba8 <cursor_y>
 5a4:	07800693          	li	a3,120
 5a8:	00800593          	li	a1,8
 5ac:	00f6d663          	bge	a3,a5,5b8 <display_putchar+0x60>
 5b0:	08000593          	li	a1,128
 5b4:	40f585b3          	sub	a1,a1,a5
 5b8:	bac72783          	lw	a5,-1108(a4)
 5bc:	07b00693          	li	a3,123
 5c0:	00500813          	li	a6,5
 5c4:	00f6d663          	bge	a3,a5,5d0 <display_putchar+0x78>
 5c8:	08000813          	li	a6,128
 5cc:	40f80833          	sub	a6,a6,a5
 5d0:	000017b7          	lui	a5,0x1
 5d4:	97c7a283          	lw	t0,-1668(a5) # 97c <DISPLAY>
 5d8:	000016b7          	lui	a3,0x1
 5dc:	00251793          	slli	a5,a0,0x2
 5e0:	9c468693          	addi	a3,a3,-1596 # 9c4 <font>
 5e4:	00a787b3          	add	a5,a5,a0
 5e8:	00d78533          	add	a0,a5,a3
 5ec:	00100f93          	li	t6,1
 5f0:	00000693          	li	a3,0
 5f4:	000013b7          	lui	t2,0x1
 5f8:	00001437          	lui	s0,0x1
 5fc:	06b6d063          	bge	a3,a1,65c <display_putchar+0x104>
 600:	00df9f33          	sll	t5,t6,a3
 604:	00050893          	mv	a7,a0
 608:	00000613          	li	a2,0
 60c:	03c0006f          	j	648 <display_putchar+0xf0>
 610:	f608c783          	lbu	a5,-160(a7)
 614:	01e7f7b3          	and	a5,a5,t5
 618:	02078e63          	beqz	a5,654 <display_putchar+0xfc>
 61c:	ba544e83          	lbu	t4,-1115(s0) # ba5 <front_color>
 620:	bac72783          	lw	a5,-1108(a4)
 624:	ba8e2303          	lw	t1,-1112(t3)
 628:	00188893          	addi	a7,a7,1
 62c:	00f607b3          	add	a5,a2,a5
 630:	00779793          	slli	a5,a5,0x7
 634:	00668333          	add	t1,a3,t1
 638:	006787b3          	add	a5,a5,t1
 63c:	00f287b3          	add	a5,t0,a5
 640:	01d78023          	sb	t4,0(a5)
 644:	00160613          	addi	a2,a2,1
 648:	fd0644e3          	blt	a2,a6,610 <display_putchar+0xb8>
 64c:	00168693          	addi	a3,a3,1
 650:	fadff06f          	j	5fc <display_putchar+0xa4>
 654:	ba43ce83          	lbu	t4,-1116(t2) # ba4 <back_color>
 658:	fc9ff06f          	j	620 <display_putchar+0xc8>
 65c:	bac72783          	lw	a5,-1108(a4)
 660:	07f00693          	li	a3,127
 664:	00578793          	addi	a5,a5,5
 668:	00f6c663          	blt	a3,a5,674 <display_putchar+0x11c>
 66c:	baf72623          	sw	a5,-1108(a4)
 670:	0240006f          	j	694 <display_putchar+0x13c>
 674:	ba072623          	sw	zero,-1108(a4)
 678:	00001737          	lui	a4,0x1
 67c:	ba872783          	lw	a5,-1112(a4) # ba8 <cursor_y>
 680:	00878793          	addi	a5,a5,8
 684:	baf72423          	sw	a5,-1112(a4)
 688:	00f6d663          	bge	a3,a5,694 <display_putchar+0x13c>
 68c:	000017b7          	lui	a5,0x1
 690:	ba07a423          	sw	zero,-1112(a5) # ba8 <cursor_y>
 694:	00c12403          	lw	s0,12(sp)
 698:	01010113          	addi	sp,sp,16
 69c:	00008067          	ret

000006a0 <print_string>:
 6a0:	ff010113          	addi	sp,sp,-16
 6a4:	00812423          	sw	s0,8(sp)
 6a8:	00912223          	sw	s1,4(sp)
 6ac:	00112623          	sw	ra,12(sp)
 6b0:	00050413          	mv	s0,a0
 6b4:	000014b7          	lui	s1,0x1
 6b8:	00044503          	lbu	a0,0(s0)
 6bc:	00051c63          	bnez	a0,6d4 <print_string+0x34>
 6c0:	00c12083          	lw	ra,12(sp)
 6c4:	00812403          	lw	s0,8(sp)
 6c8:	00412483          	lw	s1,4(sp)
 6cc:	01010113          	addi	sp,sp,16
 6d0:	00008067          	ret
 6d4:	bb04a783          	lw	a5,-1104(s1) # bb0 <f_putchar>
 6d8:	00140413          	addi	s0,s0,1
 6dc:	000780e7          	jalr	a5
 6e0:	fd9ff06f          	j	6b8 <print_string+0x18>

000006e4 <print_dec>:
 6e4:	ef010113          	addi	sp,sp,-272
 6e8:	10812423          	sw	s0,264(sp)
 6ec:	10912223          	sw	s1,260(sp)
 6f0:	10112623          	sw	ra,268(sp)
 6f4:	11212023          	sw	s2,256(sp)
 6f8:	00050413          	mv	s0,a0
 6fc:	000014b7          	lui	s1,0x1
 700:	08045063          	bgez	s0,780 <print_dec+0x9c>
 704:	bb04a783          	lw	a5,-1104(s1) # bb0 <f_putchar>
 708:	02d00513          	li	a0,45
 70c:	40800433          	neg	s0,s0
 710:	000780e7          	jalr	a5
 714:	fedff06f          	j	700 <print_dec+0x1c>
 718:	00040513          	mv	a0,s0
 71c:	00a00593          	li	a1,10
 720:	00000097          	auipc	ra,0x0
 724:	b14080e7          	jalr	-1260(ra) # 234 <__divsi3>
 728:	00251793          	slli	a5,a0,0x2
 72c:	00f507b3          	add	a5,a0,a5
 730:	00179793          	slli	a5,a5,0x1
 734:	40f40433          	sub	s0,s0,a5
 738:	00148493          	addi	s1,s1,1
 73c:	fe848fa3          	sb	s0,-1(s1)
 740:	00050413          	mv	s0,a0
 744:	fc041ae3          	bnez	s0,718 <print_dec+0x34>
 748:	fd2488e3          	beq	s1,s2,718 <print_dec+0x34>
 74c:	00001437          	lui	s0,0x1
 750:	fff4c503          	lbu	a0,-1(s1)
 754:	bb042783          	lw	a5,-1104(s0) # bb0 <f_putchar>
 758:	fff48493          	addi	s1,s1,-1
 75c:	03050513          	addi	a0,a0,48
 760:	000780e7          	jalr	a5
 764:	ff2496e3          	bne	s1,s2,750 <print_dec+0x6c>
 768:	10c12083          	lw	ra,268(sp)
 76c:	10812403          	lw	s0,264(sp)
 770:	10412483          	lw	s1,260(sp)
 774:	10012903          	lw	s2,256(sp)
 778:	11010113          	addi	sp,sp,272
 77c:	00008067          	ret
 780:	00010493          	mv	s1,sp
 784:	00010913          	mv	s2,sp
 788:	fbdff06f          	j	744 <print_dec+0x60>

0000078c <print_hex_digits>:
 78c:	fe010113          	addi	sp,sp,-32
 790:	00812c23          	sw	s0,24(sp)
 794:	00912a23          	sw	s1,20(sp)
 798:	fff58413          	addi	s0,a1,-1
 79c:	000014b7          	lui	s1,0x1
 7a0:	01212823          	sw	s2,16(sp)
 7a4:	01312623          	sw	s3,12(sp)
 7a8:	00112e23          	sw	ra,28(sp)
 7ac:	00050993          	mv	s3,a0
 7b0:	00241413          	slli	s0,s0,0x2
 7b4:	9b048493          	addi	s1,s1,-1616 # 9b0 <OLED+0x28>
 7b8:	00001937          	lui	s2,0x1
 7bc:	02045063          	bgez	s0,7dc <print_hex_digits+0x50>
 7c0:	01c12083          	lw	ra,28(sp)
 7c4:	01812403          	lw	s0,24(sp)
 7c8:	01412483          	lw	s1,20(sp)
 7cc:	01012903          	lw	s2,16(sp)
 7d0:	00c12983          	lw	s3,12(sp)
 7d4:	02010113          	addi	sp,sp,32
 7d8:	00008067          	ret
 7dc:	0089d7b3          	srl	a5,s3,s0
 7e0:	00f7f793          	andi	a5,a5,15
 7e4:	00f487b3          	add	a5,s1,a5
 7e8:	bb092703          	lw	a4,-1104(s2) # bb0 <f_putchar>
 7ec:	0007c503          	lbu	a0,0(a5)
 7f0:	ffc40413          	addi	s0,s0,-4
 7f4:	000700e7          	jalr	a4
 7f8:	fc5ff06f          	j	7bc <print_hex_digits+0x30>

000007fc <print_hex>:
 7fc:	00800593          	li	a1,8
 800:	00000317          	auipc	t1,0x0
 804:	f8c30067          	jr	-116(t1) # 78c <print_hex_digits>

00000808 <printf>:
 808:	fb010113          	addi	sp,sp,-80
 80c:	04f12223          	sw	a5,68(sp)
 810:	03410793          	addi	a5,sp,52
 814:	02812423          	sw	s0,40(sp)
 818:	02912223          	sw	s1,36(sp)
 81c:	03212023          	sw	s2,32(sp)
 820:	01312e23          	sw	s3,28(sp)
 824:	01412c23          	sw	s4,24(sp)
 828:	01512a23          	sw	s5,20(sp)
 82c:	02112623          	sw	ra,44(sp)
 830:	01612823          	sw	s6,16(sp)
 834:	00050413          	mv	s0,a0
 838:	02b12a23          	sw	a1,52(sp)
 83c:	02c12c23          	sw	a2,56(sp)
 840:	02d12e23          	sw	a3,60(sp)
 844:	04e12023          	sw	a4,64(sp)
 848:	05012423          	sw	a6,72(sp)
 84c:	05112623          	sw	a7,76(sp)
 850:	00f12623          	sw	a5,12(sp)
 854:	02500913          	li	s2,37
 858:	000019b7          	lui	s3,0x1
 85c:	06400493          	li	s1,100
 860:	07300a13          	li	s4,115
 864:	06200a93          	li	s5,98
 868:	00044503          	lbu	a0,0(s0)
 86c:	02051663          	bnez	a0,898 <printf+0x90>
 870:	02c12083          	lw	ra,44(sp)
 874:	02812403          	lw	s0,40(sp)
 878:	02412483          	lw	s1,36(sp)
 87c:	02012903          	lw	s2,32(sp)
 880:	01c12983          	lw	s3,28(sp)
 884:	01812a03          	lw	s4,24(sp)
 888:	01412a83          	lw	s5,20(sp)
 88c:	01012b03          	lw	s6,16(sp)
 890:	05010113          	addi	sp,sp,80
 894:	00008067          	ret
 898:	0d251c63          	bne	a0,s2,970 <printf+0x168>
 89c:	00144503          	lbu	a0,1(s0)
 8a0:	00140b13          	addi	s6,s0,1
 8a4:	08950863          	beq	a0,s1,934 <printf+0x12c>
 8a8:	02a4e063          	bltu	s1,a0,8c8 <printf+0xc0>
 8ac:	07550463          	beq	a0,s5,914 <printf+0x10c>
 8b0:	06300793          	li	a5,99
 8b4:	08f50e63          	beq	a0,a5,950 <printf+0x148>
 8b8:	000017b7          	lui	a5,0x1
 8bc:	bb07a783          	lw	a5,-1104(a5) # bb0 <f_putchar>
 8c0:	000780e7          	jalr	a5
 8c4:	0440006f          	j	908 <printf+0x100>
 8c8:	03450463          	beq	a0,s4,8f0 <printf+0xe8>
 8cc:	07800793          	li	a5,120
 8d0:	fef514e3          	bne	a0,a5,8b8 <printf+0xb0>
 8d4:	00c12783          	lw	a5,12(sp)
 8d8:	0007a503          	lw	a0,0(a5)
 8dc:	00478713          	addi	a4,a5,4
 8e0:	00e12623          	sw	a4,12(sp)
 8e4:	00000097          	auipc	ra,0x0
 8e8:	f18080e7          	jalr	-232(ra) # 7fc <print_hex>
 8ec:	01c0006f          	j	908 <printf+0x100>
 8f0:	00c12783          	lw	a5,12(sp)
 8f4:	0007a503          	lw	a0,0(a5)
 8f8:	00478713          	addi	a4,a5,4
 8fc:	00e12623          	sw	a4,12(sp)
 900:	00000097          	auipc	ra,0x0
 904:	da0080e7          	jalr	-608(ra) # 6a0 <print_string>
 908:	000b0413          	mv	s0,s6
 90c:	00140413          	addi	s0,s0,1
 910:	f59ff06f          	j	868 <printf+0x60>
 914:	00c12783          	lw	a5,12(sp)
 918:	00200593          	li	a1,2
 91c:	0007a503          	lw	a0,0(a5)
 920:	00478713          	addi	a4,a5,4
 924:	00e12623          	sw	a4,12(sp)
 928:	00000097          	auipc	ra,0x0
 92c:	e64080e7          	jalr	-412(ra) # 78c <print_hex_digits>
 930:	fd9ff06f          	j	908 <printf+0x100>
 934:	00c12783          	lw	a5,12(sp)
 938:	0007a503          	lw	a0,0(a5)
 93c:	00478713          	addi	a4,a5,4
 940:	00e12623          	sw	a4,12(sp)
 944:	00000097          	auipc	ra,0x0
 948:	da0080e7          	jalr	-608(ra) # 6e4 <print_dec>
 94c:	fbdff06f          	j	908 <printf+0x100>
 950:	000017b7          	lui	a5,0x1
 954:	bb07a703          	lw	a4,-1104(a5) # bb0 <f_putchar>
 958:	00c12783          	lw	a5,12(sp)
 95c:	0007a503          	lw	a0,0(a5)
 960:	00478693          	addi	a3,a5,4
 964:	00d12623          	sw	a3,12(sp)
 968:	000700e7          	jalr	a4
 96c:	f9dff06f          	j	908 <printf+0x100>
 970:	bb09a783          	lw	a5,-1104(s3) # bb0 <f_putchar>
 974:	000780e7          	jalr	a5
 978:	f95ff06f          	j	90c <printf+0x104>

0000097c <DISPLAY>:
 97c:	00014000                                .@..

00000980 <SNDGEN>:
 980:	00010200                                ....

00000984 <OLED_RST>:
 984:	00010010                                ....

00000988 <OLED>:
 988:	00010008 6e696f43 74612073 6e696574     ....Coins attein
 998:	3a207374 00642520 6c6c6548 6f77206f     ts : %d.Hello wo
 9a8:	21646c72 00000000 33323130 37363534     rld!....01234567
 9b8:	42413938 46454443 00000000              89ABCDEF....

000009c4 <font>:
 9c4:	00000000 00002f00 00030000 14000003     ...../..........
 9d4:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 9e4:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 9f4:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 a04:	00080800 00200000 20000000 02040810     ...... .... ....
 a14:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 a24:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 a34:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 a44:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 a54:	00141400 0a110000 01000004 0007052d     ............-...
 a64:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 a74:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 a84:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 a94:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 aa4:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 ab4:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 ac4:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 ad4:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 ae4:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 af4:	003f2102 01020000 20000201 00000020     .!?........  ...
 b04:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 b14:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 b24:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 b34:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 b44:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 b54:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 b64:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 b74:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 b84:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 b94:	043f2100 02010000 00000102 00000000     .!?.............

00000ba4 <back_color>:
	...

00000ba5 <front_color>:
 ba5:	                                         ...

00000ba8 <cursor_y>:
 ba8:	00000000                                ....

00000bac <cursor_x>:
 bac:	00000000                                ....

00000bb0 <f_putchar>:
 bb0:	00000000                                ....
