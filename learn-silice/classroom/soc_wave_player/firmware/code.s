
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
  1c:	000017b7          	lui	a5,0x1
  20:	94c7a783          	lw	a5,-1716(a5) # 94c <LEDS>
  24:	fd010113          	addi	sp,sp,-48 # ffd0 <framebuffer+0xf3e8>
  28:	02112623          	sw	ra,44(sp)
  2c:	02812423          	sw	s0,40(sp)
  30:	02912223          	sw	s1,36(sp)
  34:	03212023          	sw	s2,32(sp)
  38:	01312e23          	sw	s3,28(sp)
  3c:	01412c23          	sw	s4,24(sp)
  40:	01712623          	sw	s7,12(sp)
  44:	01812423          	sw	s8,8(sp)
  48:	01912223          	sw	s9,4(sp)
  4c:	01512a23          	sw	s5,20(sp)
  50:	01612823          	sw	s6,16(sp)
  54:	0007a023          	sw	zero,0(a5)
  58:	000007b7          	lui	a5,0x0
  5c:	4a878793          	addi	a5,a5,1192 # 4a8 <display_putchar>
  60:	00001737          	lui	a4,0x1
  64:	bef72223          	sw	a5,-1052(a4) # be4 <f_putchar>
  68:	00000097          	auipc	ra,0x0
  6c:	2d8080e7          	jalr	728(ra) # 340 <oled_init>
  70:	00000097          	auipc	ra,0x0
  74:	2dc080e7          	jalr	732(ra) # 34c <oled_fullscreen>
  78:	00000513          	li	a0,0
  7c:	00000097          	auipc	ra,0x0
  80:	368080e7          	jalr	872(ra) # 3e4 <oled_clear>
  84:	000017b7          	lui	a5,0x1
  88:	95078c93          	addi	s9,a5,-1712 # 950 <LEDS+0x4>
  8c:	000017b7          	lui	a5,0x1
  90:	96c78c13          	addi	s8,a5,-1684 # 96c <LEDS+0x20>
  94:	000017b7          	lui	a5,0x1
  98:	9407ab83          	lw	s7,-1728(a5) # 940 <BUTTONS>
  9c:	00000493          	li	s1,0
  a0:	00000413          	li	s0,0
  a4:	000019b7          	lui	s3,0x1
  a8:	00500913          	li	s2,5
  ac:	fff00a13          	li	s4,-1
  b0:	00000593          	li	a1,0
  b4:	00000513          	li	a0,0
  b8:	00000097          	auipc	ra,0x0
  bc:	3c8080e7          	jalr	968(ra) # 480 <display_set_cursor>
  c0:	0ff4f593          	zext.b	a1,s1
  c4:	07f58513          	addi	a0,a1,127
  c8:	0ff57513          	zext.b	a0,a0
  cc:	00000097          	auipc	ra,0x0
  d0:	3c8080e7          	jalr	968(ra) # 494 <display_set_front_back_color>
  d4:	000c8513          	mv	a0,s9
  d8:	00000097          	auipc	ra,0x0
  dc:	6f4080e7          	jalr	1780(ra) # 7cc <printf>
  e0:	bc498b13          	addi	s6,s3,-1084 # bc4 <items>
  e4:	00000a93          	li	s5,0
  e8:	07541863          	bne	s0,s5,158 <main+0x13c>
  ec:	0ff00593          	li	a1,255
  f0:	00000513          	li	a0,0
  f4:	00000097          	auipc	ra,0x0
  f8:	3a0080e7          	jalr	928(ra) # 494 <display_set_front_back_color>
  fc:	000b2603          	lw	a2,0(s6)
 100:	000a8593          	mv	a1,s5
 104:	000c0513          	mv	a0,s8
 108:	001a8a93          	addi	s5,s5,1
 10c:	00000097          	auipc	ra,0x0
 110:	6c0080e7          	jalr	1728(ra) # 7cc <printf>
 114:	004b0b13          	addi	s6,s6,4
 118:	fd2a98e3          	bne	s5,s2,e8 <main+0xcc>
 11c:	00000097          	auipc	ra,0x0
 120:	4b8080e7          	jalr	1208(ra) # 5d4 <display_refresh>
 124:	000ba783          	lw	a5,0(s7)
 128:	0087f793          	andi	a5,a5,8
 12c:	00f037b3          	snez	a5,a5
 130:	00f40433          	add	s0,s0,a5
 134:	000ba783          	lw	a5,0(s7)
 138:	0107f793          	andi	a5,a5,16
 13c:	02078463          	beqz	a5,164 <main+0x148>
 140:	fff40793          	addi	a5,s0,-1
 144:	01479463          	bne	a5,s4,14c <main+0x130>
 148:	00400793          	li	a5,4
 14c:	00748493          	addi	s1,s1,7
 150:	00078413          	mv	s0,a5
 154:	f5dff06f          	j	b0 <main+0x94>
 158:	00000593          	li	a1,0
 15c:	0ff00513          	li	a0,255
 160:	f95ff06f          	j	f4 <main+0xd8>
 164:	ff2404e3          	beq	s0,s2,14c <main+0x130>
 168:	00040793          	mv	a5,s0
 16c:	fe1ff06f          	j	14c <main+0x130>

00000170 <__divsi3>:
 170:	06054063          	bltz	a0,1d0 <__umodsi3+0x10>
 174:	0605c663          	bltz	a1,1e0 <__umodsi3+0x20>

00000178 <__udivsi3>:
 178:	00058613          	mv	a2,a1
 17c:	00050593          	mv	a1,a0
 180:	fff00513          	li	a0,-1
 184:	02060c63          	beqz	a2,1bc <__udivsi3+0x44>
 188:	00100693          	li	a3,1
 18c:	00b67a63          	bgeu	a2,a1,1a0 <__udivsi3+0x28>
 190:	00c05863          	blez	a2,1a0 <__udivsi3+0x28>
 194:	00161613          	slli	a2,a2,0x1
 198:	00169693          	slli	a3,a3,0x1
 19c:	feb66ae3          	bltu	a2,a1,190 <__udivsi3+0x18>
 1a0:	00000513          	li	a0,0
 1a4:	00c5e663          	bltu	a1,a2,1b0 <__udivsi3+0x38>
 1a8:	40c585b3          	sub	a1,a1,a2
 1ac:	00d56533          	or	a0,a0,a3
 1b0:	0016d693          	srli	a3,a3,0x1
 1b4:	00165613          	srli	a2,a2,0x1
 1b8:	fe0696e3          	bnez	a3,1a4 <__udivsi3+0x2c>
 1bc:	00008067          	ret

000001c0 <__umodsi3>:
 1c0:	00008293          	mv	t0,ra
 1c4:	fb5ff0ef          	jal	178 <__udivsi3>
 1c8:	00058513          	mv	a0,a1
 1cc:	00028067          	jr	t0
 1d0:	40a00533          	neg	a0,a0
 1d4:	0005d863          	bgez	a1,1e4 <__umodsi3+0x24>
 1d8:	40b005b3          	neg	a1,a1
 1dc:	f95ff06f          	j	170 <__divsi3>
 1e0:	40b005b3          	neg	a1,a1
 1e4:	00008293          	mv	t0,ra
 1e8:	f89ff0ef          	jal	170 <__divsi3>
 1ec:	40a00533          	neg	a0,a0
 1f0:	00028067          	jr	t0

000001f4 <__modsi3>:
 1f4:	00008293          	mv	t0,ra
 1f8:	0005ca63          	bltz	a1,20c <__modsi3+0x18>
 1fc:	00054c63          	bltz	a0,214 <__modsi3+0x20>
 200:	f79ff0ef          	jal	178 <__udivsi3>
 204:	00058513          	mv	a0,a1
 208:	00028067          	jr	t0
 20c:	40b005b3          	neg	a1,a1
 210:	fe0558e3          	bgez	a0,200 <__modsi3+0xc>
 214:	40a00533          	neg	a0,a0
 218:	f61ff0ef          	jal	178 <__udivsi3>
 21c:	40b00533          	neg	a0,a1
 220:	00028067          	jr	t0

00000224 <oled_wait>:
 224:	00000013          	nop
 228:	00000013          	nop
 22c:	00000013          	nop
 230:	00000013          	nop
 234:	00000013          	nop
 238:	00000013          	nop
 23c:	00000013          	nop
 240:	00008067          	ret

00000244 <oled_init_mode>:
 244:	000017b7          	lui	a5,0x1
 248:	9447a703          	lw	a4,-1724(a5) # 944 <OLED_RST>
 24c:	fe010113          	addi	sp,sp,-32
 250:	00112e23          	sw	ra,28(sp)
 254:	00812c23          	sw	s0,24(sp)
 258:	00072023          	sw	zero,0(a4)
 25c:	00040737          	lui	a4,0x40
 260:	00000013          	nop
 264:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 268:	fe071ce3          	bnez	a4,260 <oled_init_mode+0x1c>
 26c:	9447a703          	lw	a4,-1724(a5)
 270:	00100693          	li	a3,1
 274:	00d72023          	sw	a3,0(a4)
 278:	00040737          	lui	a4,0x40
 27c:	00000013          	nop
 280:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 284:	fe071ce3          	bnez	a4,27c <oled_init_mode+0x38>
 288:	9447a783          	lw	a5,-1724(a5)
 28c:	0007a023          	sw	zero,0(a5)
 290:	000407b7          	lui	a5,0x40
 294:	00000013          	nop
 298:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 29c:	fe079ce3          	bnez	a5,294 <oled_init_mode+0x50>
 2a0:	00001737          	lui	a4,0x1
 2a4:	94872783          	lw	a5,-1720(a4) # 948 <OLED>
 2a8:	2af00693          	li	a3,687
 2ac:	00d7a023          	sw	a3,0(a5)
 2b0:	000407b7          	lui	a5,0x40
 2b4:	00000013          	nop
 2b8:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 2bc:	fe079ce3          	bnez	a5,2b4 <oled_init_mode+0x70>
 2c0:	94872403          	lw	s0,-1720(a4)
 2c4:	2a000793          	li	a5,672
 2c8:	00a12623          	sw	a0,12(sp)
 2cc:	00f42023          	sw	a5,0(s0)
 2d0:	00000097          	auipc	ra,0x0
 2d4:	f54080e7          	jalr	-172(ra) # 224 <oled_wait>
 2d8:	00c12503          	lw	a0,12(sp)
 2dc:	4a000793          	li	a5,1184
 2e0:	00050463          	beqz	a0,2e8 <oled_init_mode+0xa4>
 2e4:	42000793          	li	a5,1056
 2e8:	00f42023          	sw	a5,0(s0)
 2ec:	00000097          	auipc	ra,0x0
 2f0:	f38080e7          	jalr	-200(ra) # 224 <oled_wait>
 2f4:	2fd00793          	li	a5,765
 2f8:	00f42023          	sw	a5,0(s0)
 2fc:	00000097          	auipc	ra,0x0
 300:	f28080e7          	jalr	-216(ra) # 224 <oled_wait>
 304:	4b100793          	li	a5,1201
 308:	00f42023          	sw	a5,0(s0)
 30c:	00000097          	auipc	ra,0x0
 310:	f18080e7          	jalr	-232(ra) # 224 <oled_wait>
 314:	2a200793          	li	a5,674
 318:	00f42023          	sw	a5,0(s0)
 31c:	00000097          	auipc	ra,0x0
 320:	f08080e7          	jalr	-248(ra) # 224 <oled_wait>
 324:	40000793          	li	a5,1024
 328:	00f42023          	sw	a5,0(s0)
 32c:	01812403          	lw	s0,24(sp)
 330:	01c12083          	lw	ra,28(sp)
 334:	02010113          	addi	sp,sp,32
 338:	00000317          	auipc	t1,0x0
 33c:	eec30067          	jr	-276(t1) # 224 <oled_wait>

00000340 <oled_init>:
 340:	00000513          	li	a0,0
 344:	00000317          	auipc	t1,0x0
 348:	f0030067          	jr	-256(t1) # 244 <oled_init_mode>

0000034c <oled_fullscreen>:
 34c:	ff010113          	addi	sp,sp,-16
 350:	000017b7          	lui	a5,0x1
 354:	00812423          	sw	s0,8(sp)
 358:	9487a403          	lw	s0,-1720(a5) # 948 <OLED>
 35c:	00112623          	sw	ra,12(sp)
 360:	00912223          	sw	s1,4(sp)
 364:	01212023          	sw	s2,0(sp)
 368:	21500793          	li	a5,533
 36c:	00f42023          	sw	a5,0(s0)
 370:	40000913          	li	s2,1024
 374:	00000097          	auipc	ra,0x0
 378:	eb0080e7          	jalr	-336(ra) # 224 <oled_wait>
 37c:	47f00493          	li	s1,1151
 380:	01242023          	sw	s2,0(s0)
 384:	00000097          	auipc	ra,0x0
 388:	ea0080e7          	jalr	-352(ra) # 224 <oled_wait>
 38c:	00942023          	sw	s1,0(s0)
 390:	00000097          	auipc	ra,0x0
 394:	e94080e7          	jalr	-364(ra) # 224 <oled_wait>
 398:	27500793          	li	a5,629
 39c:	00f42023          	sw	a5,0(s0)
 3a0:	00000097          	auipc	ra,0x0
 3a4:	e84080e7          	jalr	-380(ra) # 224 <oled_wait>
 3a8:	01242023          	sw	s2,0(s0)
 3ac:	00000097          	auipc	ra,0x0
 3b0:	e78080e7          	jalr	-392(ra) # 224 <oled_wait>
 3b4:	00942023          	sw	s1,0(s0)
 3b8:	00000097          	auipc	ra,0x0
 3bc:	e6c080e7          	jalr	-404(ra) # 224 <oled_wait>
 3c0:	25c00793          	li	a5,604
 3c4:	00f42023          	sw	a5,0(s0)
 3c8:	00812403          	lw	s0,8(sp)
 3cc:	00c12083          	lw	ra,12(sp)
 3d0:	00412483          	lw	s1,4(sp)
 3d4:	00012903          	lw	s2,0(sp)
 3d8:	01010113          	addi	sp,sp,16
 3dc:	00000317          	auipc	t1,0x0
 3e0:	e4830067          	jr	-440(t1) # 224 <oled_wait>

000003e4 <oled_clear>:
 3e4:	fe010113          	addi	sp,sp,-32
 3e8:	000017b7          	lui	a5,0x1
 3ec:	01312623          	sw	s3,12(sp)
 3f0:	9487a983          	lw	s3,-1720(a5) # 948 <OLED>
 3f4:	00812c23          	sw	s0,24(sp)
 3f8:	01212823          	sw	s2,16(sp)
 3fc:	00112e23          	sw	ra,28(sp)
 400:	00912a23          	sw	s1,20(sp)
 404:	08000913          	li	s2,128
 408:	40056413          	ori	s0,a0,1024
 40c:	08000493          	li	s1,128
 410:	0089a023          	sw	s0,0(s3)
 414:	00000097          	auipc	ra,0x0
 418:	e10080e7          	jalr	-496(ra) # 224 <oled_wait>
 41c:	0089a023          	sw	s0,0(s3)
 420:	00000097          	auipc	ra,0x0
 424:	e04080e7          	jalr	-508(ra) # 224 <oled_wait>
 428:	fff48493          	addi	s1,s1,-1
 42c:	0089a023          	sw	s0,0(s3)
 430:	00000097          	auipc	ra,0x0
 434:	df4080e7          	jalr	-524(ra) # 224 <oled_wait>
 438:	fc049ce3          	bnez	s1,410 <oled_clear+0x2c>
 43c:	fff90913          	addi	s2,s2,-1
 440:	fc0916e3          	bnez	s2,40c <oled_clear+0x28>
 444:	01c12083          	lw	ra,28(sp)
 448:	01812403          	lw	s0,24(sp)
 44c:	01412483          	lw	s1,20(sp)
 450:	01012903          	lw	s2,16(sp)
 454:	00c12983          	lw	s3,12(sp)
 458:	02010113          	addi	sp,sp,32
 45c:	00008067          	ret

00000460 <oled_wait>:
 460:	00000013          	nop
 464:	00000013          	nop
 468:	00000013          	nop
 46c:	00000013          	nop
 470:	00000013          	nop
 474:	00000013          	nop
 478:	00000013          	nop
 47c:	00008067          	ret

00000480 <display_set_cursor>:
 480:	000017b7          	lui	a5,0x1
 484:	bea7a023          	sw	a0,-1056(a5) # be0 <cursor_x>
 488:	000017b7          	lui	a5,0x1
 48c:	bcb7ae23          	sw	a1,-1060(a5) # bdc <cursor_y>
 490:	00008067          	ret

00000494 <display_set_front_back_color>:
 494:	000017b7          	lui	a5,0x1
 498:	bca78ca3          	sb	a0,-1063(a5) # bd9 <front_color>
 49c:	000017b7          	lui	a5,0x1
 4a0:	bcb78c23          	sb	a1,-1064(a5) # bd8 <back_color>
 4a4:	00008067          	ret

000004a8 <display_putchar>:
 4a8:	00a00793          	li	a5,10
 4ac:	00001737          	lui	a4,0x1
 4b0:	02f51663          	bne	a0,a5,4dc <display_putchar+0x34>
 4b4:	be072023          	sw	zero,-1056(a4) # be0 <cursor_x>
 4b8:	00001737          	lui	a4,0x1
 4bc:	bdc72783          	lw	a5,-1060(a4) # bdc <cursor_y>
 4c0:	00878793          	addi	a5,a5,8
 4c4:	bcf72e23          	sw	a5,-1060(a4)
 4c8:	07f00713          	li	a4,127
 4cc:	10f75263          	bge	a4,a5,5d0 <display_putchar+0x128>
 4d0:	000017b7          	lui	a5,0x1
 4d4:	bc07ae23          	sw	zero,-1060(a5) # bdc <cursor_y>
 4d8:	00008067          	ret
 4dc:	01f00793          	li	a5,31
 4e0:	0ca7d063          	bge	a5,a0,5a0 <display_putchar+0xf8>
 4e4:	000017b7          	lui	a5,0x1
 4e8:	bdc7a783          	lw	a5,-1060(a5) # bdc <cursor_y>
 4ec:	07800693          	li	a3,120
 4f0:	00800593          	li	a1,8
 4f4:	00f6d663          	bge	a3,a5,500 <display_putchar+0x58>
 4f8:	08000593          	li	a1,128
 4fc:	40f585b3          	sub	a1,a1,a5
 500:	be072683          	lw	a3,-1056(a4)
 504:	07b00613          	li	a2,123
 508:	00500813          	li	a6,5
 50c:	00d65663          	bge	a2,a3,518 <display_putchar+0x70>
 510:	08000813          	li	a6,128
 514:	40d80833          	sub	a6,a6,a3
 518:	00001637          	lui	a2,0x1
 51c:	bd864283          	lbu	t0,-1064(a2) # bd8 <back_color>
 520:	00001637          	lui	a2,0x1
 524:	bd964383          	lbu	t2,-1063(a2) # bd9 <front_color>
 528:	00001637          	lui	a2,0x1
 52c:	be860613          	addi	a2,a2,-1048 # be8 <framebuffer>
 530:	00c787b3          	add	a5,a5,a2
 534:	00769693          	slli	a3,a3,0x7
 538:	00d787b3          	add	a5,a5,a3
 53c:	00001637          	lui	a2,0x1
 540:	00251693          	slli	a3,a0,0x2
 544:	9e460613          	addi	a2,a2,-1564 # 9e4 <font>
 548:	00a686b3          	add	a3,a3,a0
 54c:	00c686b3          	add	a3,a3,a2
 550:	00100f93          	li	t6,1
 554:	00000613          	li	a2,0
 558:	04b65463          	bge	a2,a1,5a0 <display_putchar+0xf8>
 55c:	00cf9f33          	sll	t5,t6,a2
 560:	00f60333          	add	t1,a2,a5
 564:	00068893          	mv	a7,a3
 568:	00000513          	li	a0,0
 56c:	0280006f          	j	594 <display_putchar+0xec>
 570:	f608ce03          	lbu	t3,-160(a7)
 574:	00038e93          	mv	t4,t2
 578:	01ee7e33          	and	t3,t3,t5
 57c:	000e1463          	bnez	t3,584 <display_putchar+0xdc>
 580:	00028e93          	mv	t4,t0
 584:	01d30023          	sb	t4,0(t1)
 588:	00150513          	addi	a0,a0,1
 58c:	08030313          	addi	t1,t1,128
 590:	00188893          	addi	a7,a7,1
 594:	fd054ee3          	blt	a0,a6,570 <display_putchar+0xc8>
 598:	00160613          	addi	a2,a2,1
 59c:	fbdff06f          	j	558 <display_putchar+0xb0>
 5a0:	be072783          	lw	a5,-1056(a4)
 5a4:	07f00693          	li	a3,127
 5a8:	00578793          	addi	a5,a5,5
 5ac:	00f6c663          	blt	a3,a5,5b8 <display_putchar+0x110>
 5b0:	bef72023          	sw	a5,-1056(a4)
 5b4:	00008067          	ret
 5b8:	be072023          	sw	zero,-1056(a4)
 5bc:	00001737          	lui	a4,0x1
 5c0:	bdc72783          	lw	a5,-1060(a4) # bdc <cursor_y>
 5c4:	00878793          	addi	a5,a5,8
 5c8:	bcf72e23          	sw	a5,-1060(a4)
 5cc:	f0f6c2e3          	blt	a3,a5,4d0 <display_putchar+0x28>
 5d0:	00008067          	ret

000005d4 <display_refresh>:
 5d4:	fe010113          	addi	sp,sp,-32
 5d8:	000017b7          	lui	a5,0x1
 5dc:	01212823          	sw	s2,16(sp)
 5e0:	9487a903          	lw	s2,-1720(a5) # 948 <OLED>
 5e4:	01312623          	sw	s3,12(sp)
 5e8:	000019b7          	lui	s3,0x1
 5ec:	00912a23          	sw	s1,20(sp)
 5f0:	01412423          	sw	s4,8(sp)
 5f4:	00112e23          	sw	ra,28(sp)
 5f8:	00812c23          	sw	s0,24(sp)
 5fc:	00000493          	li	s1,0
 600:	be898993          	addi	s3,s3,-1048 # be8 <framebuffer>
 604:	00004a37          	lui	s4,0x4
 608:	013487b3          	add	a5,s1,s3
 60c:	0007c403          	lbu	s0,0(a5)
 610:	00148493          	addi	s1,s1,1
 614:	00245413          	srli	s0,s0,0x2
 618:	40046413          	ori	s0,s0,1024
 61c:	00892023          	sw	s0,0(s2)
 620:	00000097          	auipc	ra,0x0
 624:	e40080e7          	jalr	-448(ra) # 460 <oled_wait>
 628:	00892023          	sw	s0,0(s2)
 62c:	00000097          	auipc	ra,0x0
 630:	e34080e7          	jalr	-460(ra) # 460 <oled_wait>
 634:	00892023          	sw	s0,0(s2)
 638:	00000097          	auipc	ra,0x0
 63c:	e28080e7          	jalr	-472(ra) # 460 <oled_wait>
 640:	fd4494e3          	bne	s1,s4,608 <display_refresh+0x34>
 644:	01c12083          	lw	ra,28(sp)
 648:	01812403          	lw	s0,24(sp)
 64c:	01412483          	lw	s1,20(sp)
 650:	01012903          	lw	s2,16(sp)
 654:	00c12983          	lw	s3,12(sp)
 658:	00812a03          	lw	s4,8(sp)
 65c:	02010113          	addi	sp,sp,32
 660:	00008067          	ret

00000664 <print_string>:
 664:	ff010113          	addi	sp,sp,-16
 668:	00812423          	sw	s0,8(sp)
 66c:	00912223          	sw	s1,4(sp)
 670:	00112623          	sw	ra,12(sp)
 674:	00050413          	mv	s0,a0
 678:	000014b7          	lui	s1,0x1
 67c:	00044503          	lbu	a0,0(s0)
 680:	00051c63          	bnez	a0,698 <print_string+0x34>
 684:	00c12083          	lw	ra,12(sp)
 688:	00812403          	lw	s0,8(sp)
 68c:	00412483          	lw	s1,4(sp)
 690:	01010113          	addi	sp,sp,16
 694:	00008067          	ret
 698:	be44a783          	lw	a5,-1052(s1) # be4 <f_putchar>
 69c:	00140413          	addi	s0,s0,1
 6a0:	000780e7          	jalr	a5
 6a4:	fd9ff06f          	j	67c <print_string+0x18>

000006a8 <print_dec>:
 6a8:	ef010113          	addi	sp,sp,-272
 6ac:	10812423          	sw	s0,264(sp)
 6b0:	10912223          	sw	s1,260(sp)
 6b4:	10112623          	sw	ra,268(sp)
 6b8:	11212023          	sw	s2,256(sp)
 6bc:	00050413          	mv	s0,a0
 6c0:	000014b7          	lui	s1,0x1
 6c4:	08045063          	bgez	s0,744 <print_dec+0x9c>
 6c8:	be44a783          	lw	a5,-1052(s1) # be4 <f_putchar>
 6cc:	02d00513          	li	a0,45
 6d0:	40800433          	neg	s0,s0
 6d4:	000780e7          	jalr	a5
 6d8:	fedff06f          	j	6c4 <print_dec+0x1c>
 6dc:	00040513          	mv	a0,s0
 6e0:	00a00593          	li	a1,10
 6e4:	00000097          	auipc	ra,0x0
 6e8:	a8c080e7          	jalr	-1396(ra) # 170 <__divsi3>
 6ec:	00251793          	slli	a5,a0,0x2
 6f0:	00f507b3          	add	a5,a0,a5
 6f4:	00179793          	slli	a5,a5,0x1
 6f8:	40f40433          	sub	s0,s0,a5
 6fc:	00148493          	addi	s1,s1,1
 700:	fe848fa3          	sb	s0,-1(s1)
 704:	00050413          	mv	s0,a0
 708:	fc041ae3          	bnez	s0,6dc <print_dec+0x34>
 70c:	fd2488e3          	beq	s1,s2,6dc <print_dec+0x34>
 710:	00001437          	lui	s0,0x1
 714:	fff4c503          	lbu	a0,-1(s1)
 718:	be442783          	lw	a5,-1052(s0) # be4 <f_putchar>
 71c:	fff48493          	addi	s1,s1,-1
 720:	03050513          	addi	a0,a0,48
 724:	000780e7          	jalr	a5
 728:	ff2496e3          	bne	s1,s2,714 <print_dec+0x6c>
 72c:	10c12083          	lw	ra,268(sp)
 730:	10812403          	lw	s0,264(sp)
 734:	10412483          	lw	s1,260(sp)
 738:	10012903          	lw	s2,256(sp)
 73c:	11010113          	addi	sp,sp,272
 740:	00008067          	ret
 744:	00010493          	mv	s1,sp
 748:	00010913          	mv	s2,sp
 74c:	fbdff06f          	j	708 <print_dec+0x60>

00000750 <print_hex_digits>:
 750:	fe010113          	addi	sp,sp,-32
 754:	00812c23          	sw	s0,24(sp)
 758:	00912a23          	sw	s1,20(sp)
 75c:	fff58413          	addi	s0,a1,-1
 760:	000014b7          	lui	s1,0x1
 764:	01212823          	sw	s2,16(sp)
 768:	01312623          	sw	s3,12(sp)
 76c:	00112e23          	sw	ra,28(sp)
 770:	00050993          	mv	s3,a0
 774:	00241413          	slli	s0,s0,0x2
 778:	9d048493          	addi	s1,s1,-1584 # 9d0 <LEDS+0x84>
 77c:	00001937          	lui	s2,0x1
 780:	02045063          	bgez	s0,7a0 <print_hex_digits+0x50>
 784:	01c12083          	lw	ra,28(sp)
 788:	01812403          	lw	s0,24(sp)
 78c:	01412483          	lw	s1,20(sp)
 790:	01012903          	lw	s2,16(sp)
 794:	00c12983          	lw	s3,12(sp)
 798:	02010113          	addi	sp,sp,32
 79c:	00008067          	ret
 7a0:	0089d7b3          	srl	a5,s3,s0
 7a4:	00f7f793          	andi	a5,a5,15
 7a8:	00f487b3          	add	a5,s1,a5
 7ac:	be492703          	lw	a4,-1052(s2) # be4 <f_putchar>
 7b0:	0007c503          	lbu	a0,0(a5)
 7b4:	ffc40413          	addi	s0,s0,-4
 7b8:	000700e7          	jalr	a4
 7bc:	fc5ff06f          	j	780 <print_hex_digits+0x30>

000007c0 <print_hex>:
 7c0:	00800593          	li	a1,8
 7c4:	00000317          	auipc	t1,0x0
 7c8:	f8c30067          	jr	-116(t1) # 750 <print_hex_digits>

000007cc <printf>:
 7cc:	fb010113          	addi	sp,sp,-80
 7d0:	04f12223          	sw	a5,68(sp)
 7d4:	03410793          	addi	a5,sp,52
 7d8:	02812423          	sw	s0,40(sp)
 7dc:	02912223          	sw	s1,36(sp)
 7e0:	03212023          	sw	s2,32(sp)
 7e4:	01312e23          	sw	s3,28(sp)
 7e8:	01412c23          	sw	s4,24(sp)
 7ec:	01512a23          	sw	s5,20(sp)
 7f0:	02112623          	sw	ra,44(sp)
 7f4:	01612823          	sw	s6,16(sp)
 7f8:	00050413          	mv	s0,a0
 7fc:	02b12a23          	sw	a1,52(sp)
 800:	02c12c23          	sw	a2,56(sp)
 804:	02d12e23          	sw	a3,60(sp)
 808:	04e12023          	sw	a4,64(sp)
 80c:	05012423          	sw	a6,72(sp)
 810:	05112623          	sw	a7,76(sp)
 814:	00f12623          	sw	a5,12(sp)
 818:	02500913          	li	s2,37
 81c:	000019b7          	lui	s3,0x1
 820:	06400493          	li	s1,100
 824:	07300a13          	li	s4,115
 828:	06200a93          	li	s5,98
 82c:	00044503          	lbu	a0,0(s0)
 830:	02051663          	bnez	a0,85c <printf+0x90>
 834:	02c12083          	lw	ra,44(sp)
 838:	02812403          	lw	s0,40(sp)
 83c:	02412483          	lw	s1,36(sp)
 840:	02012903          	lw	s2,32(sp)
 844:	01c12983          	lw	s3,28(sp)
 848:	01812a03          	lw	s4,24(sp)
 84c:	01412a83          	lw	s5,20(sp)
 850:	01012b03          	lw	s6,16(sp)
 854:	05010113          	addi	sp,sp,80
 858:	00008067          	ret
 85c:	0d251c63          	bne	a0,s2,934 <printf+0x168>
 860:	00144503          	lbu	a0,1(s0)
 864:	00140b13          	addi	s6,s0,1
 868:	08950863          	beq	a0,s1,8f8 <printf+0x12c>
 86c:	02a4e063          	bltu	s1,a0,88c <printf+0xc0>
 870:	07550463          	beq	a0,s5,8d8 <printf+0x10c>
 874:	06300793          	li	a5,99
 878:	08f50e63          	beq	a0,a5,914 <printf+0x148>
 87c:	000017b7          	lui	a5,0x1
 880:	be47a783          	lw	a5,-1052(a5) # be4 <f_putchar>
 884:	000780e7          	jalr	a5
 888:	0440006f          	j	8cc <printf+0x100>
 88c:	03450463          	beq	a0,s4,8b4 <printf+0xe8>
 890:	07800793          	li	a5,120
 894:	fef514e3          	bne	a0,a5,87c <printf+0xb0>
 898:	00c12783          	lw	a5,12(sp)
 89c:	0007a503          	lw	a0,0(a5)
 8a0:	00478713          	addi	a4,a5,4
 8a4:	00e12623          	sw	a4,12(sp)
 8a8:	00000097          	auipc	ra,0x0
 8ac:	f18080e7          	jalr	-232(ra) # 7c0 <print_hex>
 8b0:	01c0006f          	j	8cc <printf+0x100>
 8b4:	00c12783          	lw	a5,12(sp)
 8b8:	0007a503          	lw	a0,0(a5)
 8bc:	00478713          	addi	a4,a5,4
 8c0:	00e12623          	sw	a4,12(sp)
 8c4:	00000097          	auipc	ra,0x0
 8c8:	da0080e7          	jalr	-608(ra) # 664 <print_string>
 8cc:	000b0413          	mv	s0,s6
 8d0:	00140413          	addi	s0,s0,1
 8d4:	f59ff06f          	j	82c <printf+0x60>
 8d8:	00c12783          	lw	a5,12(sp)
 8dc:	00200593          	li	a1,2
 8e0:	0007a503          	lw	a0,0(a5)
 8e4:	00478713          	addi	a4,a5,4
 8e8:	00e12623          	sw	a4,12(sp)
 8ec:	00000097          	auipc	ra,0x0
 8f0:	e64080e7          	jalr	-412(ra) # 750 <print_hex_digits>
 8f4:	fd9ff06f          	j	8cc <printf+0x100>
 8f8:	00c12783          	lw	a5,12(sp)
 8fc:	0007a503          	lw	a0,0(a5)
 900:	00478713          	addi	a4,a5,4
 904:	00e12623          	sw	a4,12(sp)
 908:	00000097          	auipc	ra,0x0
 90c:	da0080e7          	jalr	-608(ra) # 6a8 <print_dec>
 910:	fbdff06f          	j	8cc <printf+0x100>
 914:	000017b7          	lui	a5,0x1
 918:	be47a703          	lw	a4,-1052(a5) # be4 <f_putchar>
 91c:	00c12783          	lw	a5,12(sp)
 920:	0007a503          	lw	a0,0(a5)
 924:	00478693          	addi	a3,a5,4
 928:	00d12623          	sw	a3,12(sp)
 92c:	000700e7          	jalr	a4
 930:	f9dff06f          	j	8cc <printf+0x100>
 934:	be49a783          	lw	a5,-1052(s3) # be4 <f_putchar>
 938:	000780e7          	jalr	a5
 93c:	f95ff06f          	j	8d0 <printf+0x104>

00000940 <BUTTONS>:
 940:	00010100                                ....

00000944 <OLED_RST>:
 944:	00010010                                ....

00000948 <OLED>:
 948:	00010008                                ....

0000094c <LEDS>:
 94c:	00010004 20202020 3d3d3d3d 6f73203d     ....    ===== so
 95c:	2073676e 3d3d3d3d 2020203d 000a0a20     ngs =====    ...
 96c:	203e6425 000a7325 20656874 6e756f73     %d> %s..the soun
 97c:	666f2064 6c697320 65636e65 00000000     d of silence....
 98c:	646e7573 62207961 646f6f6c 75732079     sunday bloody su
 99c:	7961646e 00000000 6f766e65 6d2d656c     nday....envole-m
 9ac:	0000696f 73796f62 6e6f6420 63207427     oi..boys don't c
 9bc:	00007972 756f6c62 206e6f73 72696f6e     ry..blouson noir
 9cc:	00000000 33323130 37363534 42413938     ....0123456789AB
 9dc:	46454443 00000000                       CDEF....

000009e4 <font>:
 9e4:	00000000 00002f00 00030000 14000003     ...../..........
 9f4:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 a04:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 a14:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 a24:	00080800 00200000 20000000 02040810     ...... .... ....
 a34:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 a44:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 a54:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 a64:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 a74:	00141400 0a110000 01000004 0007052d     ............-...
 a84:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 a94:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 aa4:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 ab4:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 ac4:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 ad4:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 ae4:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 af4:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 b04:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 b14:	003f2102 01020000 20000201 00000020     .!?........  ...
 b24:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 b34:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 b44:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 b54:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 b64:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 b74:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 b84:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 b94:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 ba4:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 bb4:	043f2100 02010000 00000102 00000000     .!?.............

00000bc4 <items>:
 bc4:	00000974 0000098c 000009a4 000009b0     t...............
 bd4:	000009c0                                ....

00000bd8 <back_color>:
	...

00000bd9 <front_color>:
 bd9:	                                         ...

00000bdc <cursor_y>:
 bdc:	00000000                                ....

00000be0 <cursor_x>:
 be0:	00000000                                ....

00000be4 <f_putchar>:
 be4:	00000000                                ....
