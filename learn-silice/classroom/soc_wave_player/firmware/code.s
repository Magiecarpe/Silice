
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00010137          	lui	sp,0x10
   4:	00000097          	auipc	ra,0x0
   8:	4c8080e7          	jalr	1224(ra) # 4cc <main>
   c:	00000317          	auipc	t1,0x0
  10:	00830067          	jr	8(t1) # 14 <exit>

00000014 <exit>:
  14:	00000000          	.word	0x00000000
  18:	00008067          	ret

0000001c <pause>:
  1c:	c0002773          	rdcycle	a4
  20:	c00027f3          	rdcycle	a5
  24:	40e787b3          	sub	a5,a5,a4
  28:	fea7ece3          	bltu	a5,a0,20 <pause+0x4>
  2c:	00008067          	ret

00000030 <fb_clear>:
  30:	ff010113          	addi	sp,sp,-16 # fff0 <f_putchar+0xf05c>
  34:	00812423          	sw	s0,8(sp)
  38:	00112623          	sw	ra,12(sp)
  3c:	00050413          	mv	s0,a0
  40:	00001097          	auipc	ra,0x1
  44:	818080e7          	jalr	-2024(ra) # 858 <display_framebuffer>
  48:	00000793          	li	a5,0
  4c:	00004737          	lui	a4,0x4
  50:	00f506b3          	add	a3,a0,a5
  54:	00868023          	sb	s0,0(a3)
  58:	00178793          	addi	a5,a5,1
  5c:	fee79ae3          	bne	a5,a4,50 <fb_clear+0x20>
  60:	00c12083          	lw	ra,12(sp)
  64:	00812403          	lw	s0,8(sp)
  68:	01010113          	addi	sp,sp,16
  6c:	00008067          	ret

00000070 <run_menu>:
  70:	fc010113          	addi	sp,sp,-64
  74:	00000513          	li	a0,0
  78:	02812c23          	sw	s0,56(sp)
  7c:	03212823          	sw	s2,48(sp)
  80:	03312623          	sw	s3,44(sp)
  84:	03612023          	sw	s6,32(sp)
  88:	01712e23          	sw	s7,28(sp)
  8c:	01812c23          	sw	s8,24(sp)
  90:	01912a23          	sw	s9,20(sp)
  94:	01a12823          	sw	s10,16(sp)
  98:	01b12623          	sw	s11,12(sp)
  9c:	02112e23          	sw	ra,60(sp)
  a0:	02912a23          	sw	s1,52(sp)
  a4:	03412423          	sw	s4,40(sp)
  a8:	03512223          	sw	s5,36(sp)
  ac:	00000097          	auipc	ra,0x0
  b0:	f84080e7          	jalr	-124(ra) # 30 <fb_clear>
  b4:	000017b7          	lui	a5,0x1
  b8:	cc47a783          	lw	a5,-828(a5) # cc4 <LEDS>
  bc:	00000993          	li	s3,0
  c0:	00000413          	li	s0,0
  c4:	0007a023          	sw	zero,0(a5)
  c8:	000017b7          	lui	a5,0x1
  cc:	cc878c13          	addi	s8,a5,-824 # cc8 <LEDS+0x4>
  d0:	000017b7          	lui	a5,0x1
  d4:	ce478b93          	addi	s7,a5,-796 # ce4 <LEDS+0x20>
  d8:	000017b7          	lui	a5,0x1
  dc:	cec78c93          	addi	s9,a5,-788 # cec <LEDS+0x28>
  e0:	000017b7          	lui	a5,0x1
  e4:	d0478d13          	addi	s10,a5,-764 # d04 <LEDS+0x40>
  e8:	000017b7          	lui	a5,0x1
  ec:	d1878d93          	addi	s11,a5,-744 # d18 <LEDS+0x54>
  f0:	000017b7          	lui	a5,0x1
  f4:	cb87ab03          	lw	s6,-840(a5) # cb8 <BUTTONS>
  f8:	000017b7          	lui	a5,0x1
  fc:	cb47a903          	lw	s2,-844(a5) # cb4 <SNDGEN>
 100:	00000593          	li	a1,0
 104:	00000513          	li	a0,0
 108:	00000097          	auipc	ra,0x0
 10c:	75c080e7          	jalr	1884(ra) # 864 <display_set_cursor>
 110:	0ff9f593          	zext.b	a1,s3
 114:	07f58513          	addi	a0,a1,127
 118:	0ff57513          	zext.b	a0,a0
 11c:	00000097          	auipc	ra,0x0
 120:	75c080e7          	jalr	1884(ra) # 878 <display_set_front_back_color>
 124:	000c0513          	mv	a0,s8
 128:	00001a37          	lui	s4,0x1
 12c:	00001097          	auipc	ra,0x1
 130:	a10080e7          	jalr	-1520(ra) # b3c <printf>
 134:	f7ca0a13          	addi	s4,s4,-132 # f7c <menu_items>
 138:	00000493          	li	s1,0
 13c:	00300a93          	li	s5,3
 140:	0c941463          	bne	s0,s1,208 <run_menu+0x198>
 144:	0ff00593          	li	a1,255
 148:	00000513          	li	a0,0
 14c:	00000097          	auipc	ra,0x0
 150:	72c080e7          	jalr	1836(ra) # 878 <display_set_front_back_color>
 154:	000a2603          	lw	a2,0(s4)
 158:	00048593          	mv	a1,s1
 15c:	000b8513          	mv	a0,s7
 160:	00148493          	addi	s1,s1,1
 164:	00001097          	auipc	ra,0x1
 168:	9d8080e7          	jalr	-1576(ra) # b3c <printf>
 16c:	004a0a13          	addi	s4,s4,4
 170:	fd5498e3          	bne	s1,s5,140 <run_menu+0xd0>
 174:	06800593          	li	a1,104
 178:	00000513          	li	a0,0
 17c:	00000097          	auipc	ra,0x0
 180:	6e8080e7          	jalr	1768(ra) # 864 <display_set_cursor>
 184:	00000593          	li	a1,0
 188:	0b400513          	li	a0,180
 18c:	00000097          	auipc	ra,0x0
 190:	6ec080e7          	jalr	1772(ra) # 878 <display_set_front_back_color>
 194:	000c8513          	mv	a0,s9
 198:	00001097          	auipc	ra,0x1
 19c:	9a4080e7          	jalr	-1628(ra) # b3c <printf>
 1a0:	000d0513          	mv	a0,s10
 1a4:	00001097          	auipc	ra,0x1
 1a8:	998080e7          	jalr	-1640(ra) # b3c <printf>
 1ac:	000d8513          	mv	a0,s11
 1b0:	00001097          	auipc	ra,0x1
 1b4:	98c080e7          	jalr	-1652(ra) # b3c <printf>
 1b8:	0016e537          	lui	a0,0x16e
 1bc:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
 1c0:	00000097          	auipc	ra,0x0
 1c4:	e5c080e7          	jalr	-420(ra) # 1c <pause>
 1c8:	000b2783          	lw	a5,0(s6)
 1cc:	0107f713          	andi	a4,a5,16
 1d0:	04070263          	beqz	a4,214 <run_menu+0x1a4>
 1d4:	00140513          	addi	a0,s0,1
 1d8:	00048593          	mv	a1,s1
 1dc:	00000097          	auipc	ra,0x0
 1e0:	410080e7          	jalr	1040(ra) # 5ec <__modsi3>
 1e4:	00100793          	li	a5,1
 1e8:	00050413          	mv	s0,a0
 1ec:	00f92023          	sw	a5,0(s2)
 1f0:	002dc537          	lui	a0,0x2dc
 1f4:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
 1f8:	00000097          	auipc	ra,0x0
 1fc:	e24080e7          	jalr	-476(ra) # 1c <pause>
 200:	00798993          	addi	s3,s3,7
 204:	efdff06f          	j	100 <run_menu+0x90>
 208:	00000593          	li	a1,0
 20c:	0ff00513          	li	a0,255
 210:	f3dff06f          	j	14c <run_menu+0xdc>
 214:	0087f713          	andi	a4,a5,8
 218:	02070063          	beqz	a4,238 <run_menu+0x1c8>
 21c:	00240513          	addi	a0,s0,2
 220:	00048593          	mv	a1,s1
 224:	00000097          	auipc	ra,0x0
 228:	3c8080e7          	jalr	968(ra) # 5ec <__modsi3>
 22c:	00050413          	mv	s0,a0
 230:	00992023          	sw	s1,0(s2)
 234:	fbdff06f          	j	1f0 <run_menu+0x180>
 238:	0027f793          	andi	a5,a5,2
 23c:	fc0782e3          	beqz	a5,200 <run_menu+0x190>
 240:	00200793          	li	a5,2
 244:	003d1537          	lui	a0,0x3d1
 248:	00f92023          	sw	a5,0(s2)
 24c:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
 250:	00000097          	auipc	ra,0x0
 254:	dcc080e7          	jalr	-564(ra) # 1c <pause>
 258:	03c12083          	lw	ra,60(sp)
 25c:	00040513          	mv	a0,s0
 260:	03812403          	lw	s0,56(sp)
 264:	03412483          	lw	s1,52(sp)
 268:	03012903          	lw	s2,48(sp)
 26c:	02c12983          	lw	s3,44(sp)
 270:	02812a03          	lw	s4,40(sp)
 274:	02412a83          	lw	s5,36(sp)
 278:	02012b03          	lw	s6,32(sp)
 27c:	01c12b83          	lw	s7,28(sp)
 280:	01812c03          	lw	s8,24(sp)
 284:	01412c83          	lw	s9,20(sp)
 288:	01012d03          	lw	s10,16(sp)
 28c:	00c12d83          	lw	s11,12(sp)
 290:	04010113          	addi	sp,sp,64
 294:	00008067          	ret

00000298 <run_dvd_game>:
 298:	fb010113          	addi	sp,sp,-80
 29c:	04112623          	sw	ra,76(sp)
 2a0:	03412c23          	sw	s4,56(sp)
 2a4:	04812423          	sw	s0,72(sp)
 2a8:	04912223          	sw	s1,68(sp)
 2ac:	05212023          	sw	s2,64(sp)
 2b0:	03312e23          	sw	s3,60(sp)
 2b4:	03512a23          	sw	s5,52(sp)
 2b8:	03612823          	sw	s6,48(sp)
 2bc:	03712623          	sw	s7,44(sp)
 2c0:	03812423          	sw	s8,40(sp)
 2c4:	03912223          	sw	s9,36(sp)
 2c8:	03a12023          	sw	s10,32(sp)
 2cc:	01b12e23          	sw	s11,28(sp)
 2d0:	00a12623          	sw	a0,12(sp)
 2d4:	00000097          	auipc	ra,0x0
 2d8:	584080e7          	jalr	1412(ra) # 858 <display_framebuffer>
 2dc:	00050a13          	mv	s4,a0
 2e0:	00000593          	li	a1,0
 2e4:	0ff00513          	li	a0,255
 2e8:	00000097          	auipc	ra,0x0
 2ec:	590080e7          	jalr	1424(ra) # 878 <display_set_front_back_color>
 2f0:	000046b7          	lui	a3,0x4
 2f4:	00000793          	li	a5,0
 2f8:	00da06b3          	add	a3,s4,a3
 2fc:	08000513          	li	a0,128
 300:	00fa0733          	add	a4,s4,a5
 304:	00078593          	mv	a1,a5
 308:	00f68633          	add	a2,a3,a5
 30c:	00b70023          	sb	a1,0(a4) # 4000 <f_putchar+0x306c>
 310:	08070713          	addi	a4,a4,128
 314:	fec71ce3          	bne	a4,a2,30c <run_dvd_game+0x74>
 318:	00178793          	addi	a5,a5,1
 31c:	fea792e3          	bne	a5,a0,300 <run_dvd_game+0x68>
 320:	000017b7          	lui	a5,0x1
 324:	cc47a783          	lw	a5,-828(a5) # cc4 <LEDS>
 328:	00200913          	li	s2,2
 32c:	00000a93          	li	s5,0
 330:	00078c93          	mv	s9,a5
 334:	0007a023          	sw	zero,0(a5)
 338:	000017b7          	lui	a5,0x1
 33c:	d2c78d93          	addi	s11,a5,-724 # d2c <LEDS+0x68>
 340:	000017b7          	lui	a5,0x1
 344:	d4078793          	addi	a5,a5,-704 # d40 <LEDS+0x7c>
 348:	00f12423          	sw	a5,8(sp)
 34c:	000017b7          	lui	a5,0x1
 350:	cb87ad03          	lw	s10,-840(a5) # cb8 <BUTTONS>
 354:	000017b7          	lui	a5,0x1
 358:	cb47ab03          	lw	s6,-844(a5) # cb4 <SNDGEN>
 35c:	00800413          	li	s0,8
 360:	00000493          	li	s1,0
 364:	00090993          	mv	s3,s2
 368:	04300b93          	li	s7,67
 36c:	00100c13          	li	s8,1
 370:	00000593          	li	a1,0
 374:	00000513          	li	a0,0
 378:	00000097          	auipc	ra,0x0
 37c:	4ec080e7          	jalr	1260(ra) # 864 <display_set_cursor>
 380:	000a8593          	mv	a1,s5
 384:	000d8513          	mv	a0,s11
 388:	00000097          	auipc	ra,0x0
 38c:	7b4080e7          	jalr	1972(ra) # b3c <printf>
 390:	00040593          	mv	a1,s0
 394:	00048513          	mv	a0,s1
 398:	00000097          	auipc	ra,0x0
 39c:	4cc080e7          	jalr	1228(ra) # 864 <display_set_cursor>
 3a0:	00812503          	lw	a0,8(sp)
 3a4:	00000097          	auipc	ra,0x0
 3a8:	798080e7          	jalr	1944(ra) # b3c <printf>
 3ac:	00c12503          	lw	a0,12(sp)
 3b0:	00000097          	auipc	ra,0x0
 3b4:	c6c080e7          	jalr	-916(ra) # 1c <pause>
 3b8:	000d2783          	lw	a5,0(s10)
 3bc:	0047f793          	andi	a5,a5,4
 3c0:	06079c63          	bnez	a5,438 <run_dvd_game+0x1a0>
 3c4:	00840893          	addi	a7,s0,8
 3c8:	00040713          	mv	a4,s0
 3cc:	03c48813          	addi	a6,s1,60
 3d0:	00048693          	mv	a3,s1
 3d4:	00ea0533          	add	a0,s4,a4
 3d8:	00070593          	mv	a1,a4
 3dc:	00769613          	slli	a2,a3,0x7
 3e0:	00a60633          	add	a2,a2,a0
 3e4:	00b60023          	sb	a1,0(a2)
 3e8:	00168693          	addi	a3,a3,1 # 4001 <f_putchar+0x306d>
 3ec:	fed818e3          	bne	a6,a3,3dc <run_dvd_game+0x144>
 3f0:	00170713          	addi	a4,a4,1
 3f4:	fd171ee3          	bne	a4,a7,3d0 <run_dvd_game+0x138>
 3f8:	013484b3          	add	s1,s1,s3
 3fc:	089bda63          	bge	s7,s1,490 <run_dvd_game+0x1f8>
 400:	413009b3          	neg	s3,s3
 404:	00100793          	li	a5,1
 408:	04400493          	li	s1,68
 40c:	01240433          	add	s0,s0,s2
 410:	07700713          	li	a4,119
 414:	08875863          	bge	a4,s0,4a4 <run_dvd_game+0x20c>
 418:	41200933          	neg	s2,s2
 41c:	07800413          	li	s0,120
 420:	08078c63          	beqz	a5,4b8 <run_dvd_game+0x220>
 424:	001a8a93          	addi	s5,s5,1
 428:	015ca023          	sw	s5,0(s9)
 42c:	00200793          	li	a5,2
 430:	00fb2023          	sw	a5,0(s6)
 434:	f3dff06f          	j	370 <run_dvd_game+0xd8>
 438:	000017b7          	lui	a5,0x1
 43c:	cb47a783          	lw	a5,-844(a5) # cb4 <SNDGEN>
 440:	04812403          	lw	s0,72(sp)
 444:	04c12083          	lw	ra,76(sp)
 448:	04412483          	lw	s1,68(sp)
 44c:	04012903          	lw	s2,64(sp)
 450:	03c12983          	lw	s3,60(sp)
 454:	03812a03          	lw	s4,56(sp)
 458:	03412a83          	lw	s5,52(sp)
 45c:	03012b03          	lw	s6,48(sp)
 460:	02c12b83          	lw	s7,44(sp)
 464:	02812c03          	lw	s8,40(sp)
 468:	02412c83          	lw	s9,36(sp)
 46c:	02012d03          	lw	s10,32(sp)
 470:	01c12d83          	lw	s11,28(sp)
 474:	00100713          	li	a4,1
 478:	00e7a023          	sw	a4,0(a5)
 47c:	003d1537          	lui	a0,0x3d1
 480:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
 484:	05010113          	addi	sp,sp,80
 488:	00000317          	auipc	t1,0x0
 48c:	b9430067          	jr	-1132(t1) # 1c <pause>
 490:	f6904ee3          	bgtz	s1,40c <run_dvd_game+0x174>
 494:	413009b3          	neg	s3,s3
 498:	00000493          	li	s1,0
 49c:	00100793          	li	a5,1
 4a0:	f6dff06f          	j	40c <run_dvd_game+0x174>
 4a4:	00800713          	li	a4,8
 4a8:	00874c63          	blt	a4,s0,4c0 <run_dvd_game+0x228>
 4ac:	41200933          	neg	s2,s2
 4b0:	00070413          	mv	s0,a4
 4b4:	f6dff06f          	j	420 <run_dvd_game+0x188>
 4b8:	00300793          	li	a5,3
 4bc:	f75ff06f          	j	430 <run_dvd_game+0x198>
 4c0:	ea0788e3          	beqz	a5,370 <run_dvd_game+0xd8>
 4c4:	018b2023          	sw	s8,0(s6)
 4c8:	ea9ff06f          	j	370 <run_dvd_game+0xd8>

000004cc <main>:
 4cc:	000017b7          	lui	a5,0x1
 4d0:	ff010113          	addi	sp,sp,-16
 4d4:	88c78793          	addi	a5,a5,-1908 # 88c <display_putchar>
 4d8:	00001737          	lui	a4,0x1
 4dc:	f8f72a23          	sw	a5,-108(a4) # f94 <f_putchar>
 4e0:	00112623          	sw	ra,12(sp)
 4e4:	00812423          	sw	s0,8(sp)
 4e8:	00912223          	sw	s1,4(sp)
 4ec:	01212023          	sw	s2,0(sp)
 4f0:	00000097          	auipc	ra,0x0
 4f4:	248080e7          	jalr	584(ra) # 738 <oled_init>
 4f8:	00000097          	auipc	ra,0x0
 4fc:	24c080e7          	jalr	588(ra) # 744 <oled_fullscreen>
 500:	00000513          	li	a0,0
 504:	00000097          	auipc	ra,0x0
 508:	2d8080e7          	jalr	728(ra) # 7dc <oled_clear>
 50c:	000017b7          	lui	a5,0x1
 510:	cb47a903          	lw	s2,-844(a5) # cb4 <SNDGEN>
 514:	00100493          	li	s1,1
 518:	00200413          	li	s0,2
 51c:	00000097          	auipc	ra,0x0
 520:	b54080e7          	jalr	-1196(ra) # 70 <run_menu>
 524:	00051c63          	bnez	a0,53c <main+0x70>
 528:	0007a537          	lui	a0,0x7a
 52c:	12050513          	addi	a0,a0,288 # 7a120 <__stacktop+0x6a120>
 530:	00000097          	auipc	ra,0x0
 534:	d68080e7          	jalr	-664(ra) # 298 <run_dvd_game>
 538:	fe5ff06f          	j	51c <main+0x50>
 53c:	00951863          	bne	a0,s1,54c <main+0x80>
 540:	00031537          	lui	a0,0x31
 544:	d4050513          	addi	a0,a0,-704 # 30d40 <__stacktop+0x20d40>
 548:	fe9ff06f          	j	530 <main+0x64>
 54c:	fc8518e3          	bne	a0,s0,51c <main+0x50>
 550:	007a1537          	lui	a0,0x7a1
 554:	00892023          	sw	s0,0(s2)
 558:	20050513          	addi	a0,a0,512 # 7a1200 <__stacktop+0x791200>
 55c:	00000097          	auipc	ra,0x0
 560:	ac0080e7          	jalr	-1344(ra) # 1c <pause>
 564:	fb9ff06f          	j	51c <main+0x50>

00000568 <__divsi3>:
 568:	06054063          	bltz	a0,5c8 <__umodsi3+0x10>
 56c:	0605c663          	bltz	a1,5d8 <__umodsi3+0x20>

00000570 <__udivsi3>:
 570:	00058613          	mv	a2,a1
 574:	00050593          	mv	a1,a0
 578:	fff00513          	li	a0,-1
 57c:	02060c63          	beqz	a2,5b4 <__udivsi3+0x44>
 580:	00100693          	li	a3,1
 584:	00b67a63          	bgeu	a2,a1,598 <__udivsi3+0x28>
 588:	00c05863          	blez	a2,598 <__udivsi3+0x28>
 58c:	00161613          	slli	a2,a2,0x1
 590:	00169693          	slli	a3,a3,0x1
 594:	feb66ae3          	bltu	a2,a1,588 <__udivsi3+0x18>
 598:	00000513          	li	a0,0
 59c:	00c5e663          	bltu	a1,a2,5a8 <__udivsi3+0x38>
 5a0:	40c585b3          	sub	a1,a1,a2
 5a4:	00d56533          	or	a0,a0,a3
 5a8:	0016d693          	srli	a3,a3,0x1
 5ac:	00165613          	srli	a2,a2,0x1
 5b0:	fe0696e3          	bnez	a3,59c <__udivsi3+0x2c>
 5b4:	00008067          	ret

000005b8 <__umodsi3>:
 5b8:	00008293          	mv	t0,ra
 5bc:	fb5ff0ef          	jal	570 <__udivsi3>
 5c0:	00058513          	mv	a0,a1
 5c4:	00028067          	jr	t0
 5c8:	40a00533          	neg	a0,a0
 5cc:	0005d863          	bgez	a1,5dc <__umodsi3+0x24>
 5d0:	40b005b3          	neg	a1,a1
 5d4:	f95ff06f          	j	568 <__divsi3>
 5d8:	40b005b3          	neg	a1,a1
 5dc:	00008293          	mv	t0,ra
 5e0:	f89ff0ef          	jal	568 <__divsi3>
 5e4:	40a00533          	neg	a0,a0
 5e8:	00028067          	jr	t0

000005ec <__modsi3>:
 5ec:	00008293          	mv	t0,ra
 5f0:	0005ca63          	bltz	a1,604 <__modsi3+0x18>
 5f4:	00054c63          	bltz	a0,60c <__modsi3+0x20>
 5f8:	f79ff0ef          	jal	570 <__udivsi3>
 5fc:	00058513          	mv	a0,a1
 600:	00028067          	jr	t0
 604:	40b005b3          	neg	a1,a1
 608:	fe0558e3          	bgez	a0,5f8 <__modsi3+0xc>
 60c:	40a00533          	neg	a0,a0
 610:	f61ff0ef          	jal	570 <__udivsi3>
 614:	40b00533          	neg	a0,a1
 618:	00028067          	jr	t0

0000061c <oled_wait>:
 61c:	00000013          	nop
 620:	00000013          	nop
 624:	00000013          	nop
 628:	00000013          	nop
 62c:	00000013          	nop
 630:	00000013          	nop
 634:	00000013          	nop
 638:	00008067          	ret

0000063c <oled_init_mode>:
 63c:	000017b7          	lui	a5,0x1
 640:	cbc7a703          	lw	a4,-836(a5) # cbc <OLED_RST>
 644:	fe010113          	addi	sp,sp,-32
 648:	00112e23          	sw	ra,28(sp)
 64c:	00812c23          	sw	s0,24(sp)
 650:	00072023          	sw	zero,0(a4)
 654:	00040737          	lui	a4,0x40
 658:	00000013          	nop
 65c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 660:	fe071ce3          	bnez	a4,658 <oled_init_mode+0x1c>
 664:	cbc7a703          	lw	a4,-836(a5)
 668:	00100693          	li	a3,1
 66c:	00d72023          	sw	a3,0(a4)
 670:	00040737          	lui	a4,0x40
 674:	00000013          	nop
 678:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
 67c:	fe071ce3          	bnez	a4,674 <oled_init_mode+0x38>
 680:	cbc7a783          	lw	a5,-836(a5)
 684:	0007a023          	sw	zero,0(a5)
 688:	000407b7          	lui	a5,0x40
 68c:	00000013          	nop
 690:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 694:	fe079ce3          	bnez	a5,68c <oled_init_mode+0x50>
 698:	00001737          	lui	a4,0x1
 69c:	cc072783          	lw	a5,-832(a4) # cc0 <OLED>
 6a0:	2af00693          	li	a3,687
 6a4:	00d7a023          	sw	a3,0(a5)
 6a8:	000407b7          	lui	a5,0x40
 6ac:	00000013          	nop
 6b0:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
 6b4:	fe079ce3          	bnez	a5,6ac <oled_init_mode+0x70>
 6b8:	cc072403          	lw	s0,-832(a4)
 6bc:	2a000793          	li	a5,672
 6c0:	00a12623          	sw	a0,12(sp)
 6c4:	00f42023          	sw	a5,0(s0)
 6c8:	00000097          	auipc	ra,0x0
 6cc:	f54080e7          	jalr	-172(ra) # 61c <oled_wait>
 6d0:	00c12503          	lw	a0,12(sp)
 6d4:	4a000793          	li	a5,1184
 6d8:	00050463          	beqz	a0,6e0 <oled_init_mode+0xa4>
 6dc:	42000793          	li	a5,1056
 6e0:	00f42023          	sw	a5,0(s0)
 6e4:	00000097          	auipc	ra,0x0
 6e8:	f38080e7          	jalr	-200(ra) # 61c <oled_wait>
 6ec:	2fd00793          	li	a5,765
 6f0:	00f42023          	sw	a5,0(s0)
 6f4:	00000097          	auipc	ra,0x0
 6f8:	f28080e7          	jalr	-216(ra) # 61c <oled_wait>
 6fc:	4b100793          	li	a5,1201
 700:	00f42023          	sw	a5,0(s0)
 704:	00000097          	auipc	ra,0x0
 708:	f18080e7          	jalr	-232(ra) # 61c <oled_wait>
 70c:	2a200793          	li	a5,674
 710:	00f42023          	sw	a5,0(s0)
 714:	00000097          	auipc	ra,0x0
 718:	f08080e7          	jalr	-248(ra) # 61c <oled_wait>
 71c:	40000793          	li	a5,1024
 720:	00f42023          	sw	a5,0(s0)
 724:	01812403          	lw	s0,24(sp)
 728:	01c12083          	lw	ra,28(sp)
 72c:	02010113          	addi	sp,sp,32
 730:	00000317          	auipc	t1,0x0
 734:	eec30067          	jr	-276(t1) # 61c <oled_wait>

00000738 <oled_init>:
 738:	00000513          	li	a0,0
 73c:	00000317          	auipc	t1,0x0
 740:	f0030067          	jr	-256(t1) # 63c <oled_init_mode>

00000744 <oled_fullscreen>:
 744:	ff010113          	addi	sp,sp,-16
 748:	000017b7          	lui	a5,0x1
 74c:	00812423          	sw	s0,8(sp)
 750:	cc07a403          	lw	s0,-832(a5) # cc0 <OLED>
 754:	00112623          	sw	ra,12(sp)
 758:	00912223          	sw	s1,4(sp)
 75c:	01212023          	sw	s2,0(sp)
 760:	21500793          	li	a5,533
 764:	00f42023          	sw	a5,0(s0)
 768:	40000913          	li	s2,1024
 76c:	00000097          	auipc	ra,0x0
 770:	eb0080e7          	jalr	-336(ra) # 61c <oled_wait>
 774:	47f00493          	li	s1,1151
 778:	01242023          	sw	s2,0(s0)
 77c:	00000097          	auipc	ra,0x0
 780:	ea0080e7          	jalr	-352(ra) # 61c <oled_wait>
 784:	00942023          	sw	s1,0(s0)
 788:	00000097          	auipc	ra,0x0
 78c:	e94080e7          	jalr	-364(ra) # 61c <oled_wait>
 790:	27500793          	li	a5,629
 794:	00f42023          	sw	a5,0(s0)
 798:	00000097          	auipc	ra,0x0
 79c:	e84080e7          	jalr	-380(ra) # 61c <oled_wait>
 7a0:	01242023          	sw	s2,0(s0)
 7a4:	00000097          	auipc	ra,0x0
 7a8:	e78080e7          	jalr	-392(ra) # 61c <oled_wait>
 7ac:	00942023          	sw	s1,0(s0)
 7b0:	00000097          	auipc	ra,0x0
 7b4:	e6c080e7          	jalr	-404(ra) # 61c <oled_wait>
 7b8:	25c00793          	li	a5,604
 7bc:	00f42023          	sw	a5,0(s0)
 7c0:	00812403          	lw	s0,8(sp)
 7c4:	00c12083          	lw	ra,12(sp)
 7c8:	00412483          	lw	s1,4(sp)
 7cc:	00012903          	lw	s2,0(sp)
 7d0:	01010113          	addi	sp,sp,16
 7d4:	00000317          	auipc	t1,0x0
 7d8:	e4830067          	jr	-440(t1) # 61c <oled_wait>

000007dc <oled_clear>:
 7dc:	fe010113          	addi	sp,sp,-32
 7e0:	000017b7          	lui	a5,0x1
 7e4:	01312623          	sw	s3,12(sp)
 7e8:	cc07a983          	lw	s3,-832(a5) # cc0 <OLED>
 7ec:	00812c23          	sw	s0,24(sp)
 7f0:	01212823          	sw	s2,16(sp)
 7f4:	00112e23          	sw	ra,28(sp)
 7f8:	00912a23          	sw	s1,20(sp)
 7fc:	08000913          	li	s2,128
 800:	40056413          	ori	s0,a0,1024
 804:	08000493          	li	s1,128
 808:	0089a023          	sw	s0,0(s3)
 80c:	00000097          	auipc	ra,0x0
 810:	e10080e7          	jalr	-496(ra) # 61c <oled_wait>
 814:	0089a023          	sw	s0,0(s3)
 818:	00000097          	auipc	ra,0x0
 81c:	e04080e7          	jalr	-508(ra) # 61c <oled_wait>
 820:	fff48493          	addi	s1,s1,-1
 824:	0089a023          	sw	s0,0(s3)
 828:	00000097          	auipc	ra,0x0
 82c:	df4080e7          	jalr	-524(ra) # 61c <oled_wait>
 830:	fc049ce3          	bnez	s1,808 <oled_clear+0x2c>
 834:	fff90913          	addi	s2,s2,-1
 838:	fc0916e3          	bnez	s2,804 <oled_clear+0x28>
 83c:	01c12083          	lw	ra,28(sp)
 840:	01812403          	lw	s0,24(sp)
 844:	01412483          	lw	s1,20(sp)
 848:	01012903          	lw	s2,16(sp)
 84c:	00c12983          	lw	s3,12(sp)
 850:	02010113          	addi	sp,sp,32
 854:	00008067          	ret

00000858 <display_framebuffer>:
 858:	000017b7          	lui	a5,0x1
 85c:	cb07a503          	lw	a0,-848(a5) # cb0 <DISPLAY>
 860:	00008067          	ret

00000864 <display_set_cursor>:
 864:	000017b7          	lui	a5,0x1
 868:	f8a7a823          	sw	a0,-112(a5) # f90 <cursor_x>
 86c:	000017b7          	lui	a5,0x1
 870:	f8b7a623          	sw	a1,-116(a5) # f8c <cursor_y>
 874:	00008067          	ret

00000878 <display_set_front_back_color>:
 878:	000017b7          	lui	a5,0x1
 87c:	f8a784a3          	sb	a0,-119(a5) # f89 <front_color>
 880:	000017b7          	lui	a5,0x1
 884:	f8b78423          	sb	a1,-120(a5) # f88 <back_color>
 888:	00008067          	ret

0000088c <display_putchar>:
 88c:	00a00793          	li	a5,10
 890:	00001737          	lui	a4,0x1
 894:	02f51663          	bne	a0,a5,8c0 <display_putchar+0x34>
 898:	f8072823          	sw	zero,-112(a4) # f90 <cursor_x>
 89c:	00001737          	lui	a4,0x1
 8a0:	f8c72783          	lw	a5,-116(a4) # f8c <cursor_y>
 8a4:	00878793          	addi	a5,a5,8
 8a8:	f8f72623          	sw	a5,-116(a4)
 8ac:	07f00713          	li	a4,127
 8b0:	00f75663          	bge	a4,a5,8bc <display_putchar+0x30>
 8b4:	000017b7          	lui	a5,0x1
 8b8:	f807a623          	sw	zero,-116(a5) # f8c <cursor_y>
 8bc:	00008067          	ret
 8c0:	ff010113          	addi	sp,sp,-16
 8c4:	00812623          	sw	s0,12(sp)
 8c8:	01f00793          	li	a5,31
 8cc:	0ca7d263          	bge	a5,a0,990 <display_putchar+0x104>
 8d0:	00001e37          	lui	t3,0x1
 8d4:	f8ce2783          	lw	a5,-116(t3) # f8c <cursor_y>
 8d8:	07800693          	li	a3,120
 8dc:	00800593          	li	a1,8
 8e0:	00f6d663          	bge	a3,a5,8ec <display_putchar+0x60>
 8e4:	08000593          	li	a1,128
 8e8:	40f585b3          	sub	a1,a1,a5
 8ec:	f9072783          	lw	a5,-112(a4)
 8f0:	07b00693          	li	a3,123
 8f4:	00500813          	li	a6,5
 8f8:	00f6d663          	bge	a3,a5,904 <display_putchar+0x78>
 8fc:	08000813          	li	a6,128
 900:	40f80833          	sub	a6,a6,a5
 904:	000017b7          	lui	a5,0x1
 908:	cb07a283          	lw	t0,-848(a5) # cb0 <DISPLAY>
 90c:	000016b7          	lui	a3,0x1
 910:	00251793          	slli	a5,a0,0x2
 914:	d9c68693          	addi	a3,a3,-612 # d9c <font>
 918:	00a787b3          	add	a5,a5,a0
 91c:	00d78533          	add	a0,a5,a3
 920:	00100f93          	li	t6,1
 924:	00000693          	li	a3,0
 928:	000013b7          	lui	t2,0x1
 92c:	00001437          	lui	s0,0x1
 930:	06b6d063          	bge	a3,a1,990 <display_putchar+0x104>
 934:	00df9f33          	sll	t5,t6,a3
 938:	00050893          	mv	a7,a0
 93c:	00000613          	li	a2,0
 940:	03c0006f          	j	97c <display_putchar+0xf0>
 944:	f608c783          	lbu	a5,-160(a7)
 948:	01e7f7b3          	and	a5,a5,t5
 94c:	02078e63          	beqz	a5,988 <display_putchar+0xfc>
 950:	f8944e83          	lbu	t4,-119(s0) # f89 <front_color>
 954:	f9072783          	lw	a5,-112(a4)
 958:	f8ce2303          	lw	t1,-116(t3)
 95c:	00188893          	addi	a7,a7,1
 960:	00f607b3          	add	a5,a2,a5
 964:	00779793          	slli	a5,a5,0x7
 968:	00668333          	add	t1,a3,t1
 96c:	006787b3          	add	a5,a5,t1
 970:	00f287b3          	add	a5,t0,a5
 974:	01d78023          	sb	t4,0(a5)
 978:	00160613          	addi	a2,a2,1
 97c:	fd0644e3          	blt	a2,a6,944 <display_putchar+0xb8>
 980:	00168693          	addi	a3,a3,1
 984:	fadff06f          	j	930 <display_putchar+0xa4>
 988:	f883ce83          	lbu	t4,-120(t2) # f88 <back_color>
 98c:	fc9ff06f          	j	954 <display_putchar+0xc8>
 990:	f9072783          	lw	a5,-112(a4)
 994:	07f00693          	li	a3,127
 998:	00578793          	addi	a5,a5,5
 99c:	00f6c663          	blt	a3,a5,9a8 <display_putchar+0x11c>
 9a0:	f8f72823          	sw	a5,-112(a4)
 9a4:	0240006f          	j	9c8 <display_putchar+0x13c>
 9a8:	f8072823          	sw	zero,-112(a4)
 9ac:	00001737          	lui	a4,0x1
 9b0:	f8c72783          	lw	a5,-116(a4) # f8c <cursor_y>
 9b4:	00878793          	addi	a5,a5,8
 9b8:	f8f72623          	sw	a5,-116(a4)
 9bc:	00f6d663          	bge	a3,a5,9c8 <display_putchar+0x13c>
 9c0:	000017b7          	lui	a5,0x1
 9c4:	f807a623          	sw	zero,-116(a5) # f8c <cursor_y>
 9c8:	00c12403          	lw	s0,12(sp)
 9cc:	01010113          	addi	sp,sp,16
 9d0:	00008067          	ret

000009d4 <print_string>:
 9d4:	ff010113          	addi	sp,sp,-16
 9d8:	00812423          	sw	s0,8(sp)
 9dc:	00912223          	sw	s1,4(sp)
 9e0:	00112623          	sw	ra,12(sp)
 9e4:	00050413          	mv	s0,a0
 9e8:	000014b7          	lui	s1,0x1
 9ec:	00044503          	lbu	a0,0(s0)
 9f0:	00051c63          	bnez	a0,a08 <print_string+0x34>
 9f4:	00c12083          	lw	ra,12(sp)
 9f8:	00812403          	lw	s0,8(sp)
 9fc:	00412483          	lw	s1,4(sp)
 a00:	01010113          	addi	sp,sp,16
 a04:	00008067          	ret
 a08:	f944a783          	lw	a5,-108(s1) # f94 <f_putchar>
 a0c:	00140413          	addi	s0,s0,1
 a10:	000780e7          	jalr	a5
 a14:	fd9ff06f          	j	9ec <print_string+0x18>

00000a18 <print_dec>:
 a18:	ef010113          	addi	sp,sp,-272
 a1c:	10812423          	sw	s0,264(sp)
 a20:	10912223          	sw	s1,260(sp)
 a24:	10112623          	sw	ra,268(sp)
 a28:	11212023          	sw	s2,256(sp)
 a2c:	00050413          	mv	s0,a0
 a30:	000014b7          	lui	s1,0x1
 a34:	08045063          	bgez	s0,ab4 <print_dec+0x9c>
 a38:	f944a783          	lw	a5,-108(s1) # f94 <f_putchar>
 a3c:	02d00513          	li	a0,45
 a40:	40800433          	neg	s0,s0
 a44:	000780e7          	jalr	a5
 a48:	fedff06f          	j	a34 <print_dec+0x1c>
 a4c:	00040513          	mv	a0,s0
 a50:	00a00593          	li	a1,10
 a54:	00000097          	auipc	ra,0x0
 a58:	b14080e7          	jalr	-1260(ra) # 568 <__divsi3>
 a5c:	00251793          	slli	a5,a0,0x2
 a60:	00f507b3          	add	a5,a0,a5
 a64:	00179793          	slli	a5,a5,0x1
 a68:	40f40433          	sub	s0,s0,a5
 a6c:	00148493          	addi	s1,s1,1
 a70:	fe848fa3          	sb	s0,-1(s1)
 a74:	00050413          	mv	s0,a0
 a78:	fc041ae3          	bnez	s0,a4c <print_dec+0x34>
 a7c:	fd2488e3          	beq	s1,s2,a4c <print_dec+0x34>
 a80:	00001437          	lui	s0,0x1
 a84:	fff4c503          	lbu	a0,-1(s1)
 a88:	f9442783          	lw	a5,-108(s0) # f94 <f_putchar>
 a8c:	fff48493          	addi	s1,s1,-1
 a90:	03050513          	addi	a0,a0,48
 a94:	000780e7          	jalr	a5
 a98:	ff2496e3          	bne	s1,s2,a84 <print_dec+0x6c>
 a9c:	10c12083          	lw	ra,268(sp)
 aa0:	10812403          	lw	s0,264(sp)
 aa4:	10412483          	lw	s1,260(sp)
 aa8:	10012903          	lw	s2,256(sp)
 aac:	11010113          	addi	sp,sp,272
 ab0:	00008067          	ret
 ab4:	00010493          	mv	s1,sp
 ab8:	00010913          	mv	s2,sp
 abc:	fbdff06f          	j	a78 <print_dec+0x60>

00000ac0 <print_hex_digits>:
 ac0:	fe010113          	addi	sp,sp,-32
 ac4:	00812c23          	sw	s0,24(sp)
 ac8:	00912a23          	sw	s1,20(sp)
 acc:	fff58413          	addi	s0,a1,-1
 ad0:	000014b7          	lui	s1,0x1
 ad4:	01212823          	sw	s2,16(sp)
 ad8:	01312623          	sw	s3,12(sp)
 adc:	00112e23          	sw	ra,28(sp)
 ae0:	00050993          	mv	s3,a0
 ae4:	00241413          	slli	s0,s0,0x2
 ae8:	d8848493          	addi	s1,s1,-632 # d88 <LEDS+0xc4>
 aec:	00001937          	lui	s2,0x1
 af0:	02045063          	bgez	s0,b10 <print_hex_digits+0x50>
 af4:	01c12083          	lw	ra,28(sp)
 af8:	01812403          	lw	s0,24(sp)
 afc:	01412483          	lw	s1,20(sp)
 b00:	01012903          	lw	s2,16(sp)
 b04:	00c12983          	lw	s3,12(sp)
 b08:	02010113          	addi	sp,sp,32
 b0c:	00008067          	ret
 b10:	0089d7b3          	srl	a5,s3,s0
 b14:	00f7f793          	andi	a5,a5,15
 b18:	00f487b3          	add	a5,s1,a5
 b1c:	f9492703          	lw	a4,-108(s2) # f94 <f_putchar>
 b20:	0007c503          	lbu	a0,0(a5)
 b24:	ffc40413          	addi	s0,s0,-4
 b28:	000700e7          	jalr	a4
 b2c:	fc5ff06f          	j	af0 <print_hex_digits+0x30>

00000b30 <print_hex>:
 b30:	00800593          	li	a1,8
 b34:	00000317          	auipc	t1,0x0
 b38:	f8c30067          	jr	-116(t1) # ac0 <print_hex_digits>

00000b3c <printf>:
 b3c:	fb010113          	addi	sp,sp,-80
 b40:	04f12223          	sw	a5,68(sp)
 b44:	03410793          	addi	a5,sp,52
 b48:	02812423          	sw	s0,40(sp)
 b4c:	02912223          	sw	s1,36(sp)
 b50:	03212023          	sw	s2,32(sp)
 b54:	01312e23          	sw	s3,28(sp)
 b58:	01412c23          	sw	s4,24(sp)
 b5c:	01512a23          	sw	s5,20(sp)
 b60:	02112623          	sw	ra,44(sp)
 b64:	01612823          	sw	s6,16(sp)
 b68:	00050413          	mv	s0,a0
 b6c:	02b12a23          	sw	a1,52(sp)
 b70:	02c12c23          	sw	a2,56(sp)
 b74:	02d12e23          	sw	a3,60(sp)
 b78:	04e12023          	sw	a4,64(sp)
 b7c:	05012423          	sw	a6,72(sp)
 b80:	05112623          	sw	a7,76(sp)
 b84:	00f12623          	sw	a5,12(sp)
 b88:	02500913          	li	s2,37
 b8c:	000019b7          	lui	s3,0x1
 b90:	06400493          	li	s1,100
 b94:	07300a13          	li	s4,115
 b98:	06200a93          	li	s5,98
 b9c:	00044503          	lbu	a0,0(s0)
 ba0:	02051663          	bnez	a0,bcc <printf+0x90>
 ba4:	02c12083          	lw	ra,44(sp)
 ba8:	02812403          	lw	s0,40(sp)
 bac:	02412483          	lw	s1,36(sp)
 bb0:	02012903          	lw	s2,32(sp)
 bb4:	01c12983          	lw	s3,28(sp)
 bb8:	01812a03          	lw	s4,24(sp)
 bbc:	01412a83          	lw	s5,20(sp)
 bc0:	01012b03          	lw	s6,16(sp)
 bc4:	05010113          	addi	sp,sp,80
 bc8:	00008067          	ret
 bcc:	0d251c63          	bne	a0,s2,ca4 <printf+0x168>
 bd0:	00144503          	lbu	a0,1(s0)
 bd4:	00140b13          	addi	s6,s0,1
 bd8:	08950863          	beq	a0,s1,c68 <printf+0x12c>
 bdc:	02a4e063          	bltu	s1,a0,bfc <printf+0xc0>
 be0:	07550463          	beq	a0,s5,c48 <printf+0x10c>
 be4:	06300793          	li	a5,99
 be8:	08f50e63          	beq	a0,a5,c84 <printf+0x148>
 bec:	000017b7          	lui	a5,0x1
 bf0:	f947a783          	lw	a5,-108(a5) # f94 <f_putchar>
 bf4:	000780e7          	jalr	a5
 bf8:	0440006f          	j	c3c <printf+0x100>
 bfc:	03450463          	beq	a0,s4,c24 <printf+0xe8>
 c00:	07800793          	li	a5,120
 c04:	fef514e3          	bne	a0,a5,bec <printf+0xb0>
 c08:	00c12783          	lw	a5,12(sp)
 c0c:	0007a503          	lw	a0,0(a5)
 c10:	00478713          	addi	a4,a5,4
 c14:	00e12623          	sw	a4,12(sp)
 c18:	00000097          	auipc	ra,0x0
 c1c:	f18080e7          	jalr	-232(ra) # b30 <print_hex>
 c20:	01c0006f          	j	c3c <printf+0x100>
 c24:	00c12783          	lw	a5,12(sp)
 c28:	0007a503          	lw	a0,0(a5)
 c2c:	00478713          	addi	a4,a5,4
 c30:	00e12623          	sw	a4,12(sp)
 c34:	00000097          	auipc	ra,0x0
 c38:	da0080e7          	jalr	-608(ra) # 9d4 <print_string>
 c3c:	000b0413          	mv	s0,s6
 c40:	00140413          	addi	s0,s0,1
 c44:	f59ff06f          	j	b9c <printf+0x60>
 c48:	00c12783          	lw	a5,12(sp)
 c4c:	00200593          	li	a1,2
 c50:	0007a503          	lw	a0,0(a5)
 c54:	00478713          	addi	a4,a5,4
 c58:	00e12623          	sw	a4,12(sp)
 c5c:	00000097          	auipc	ra,0x0
 c60:	e64080e7          	jalr	-412(ra) # ac0 <print_hex_digits>
 c64:	fd9ff06f          	j	c3c <printf+0x100>
 c68:	00c12783          	lw	a5,12(sp)
 c6c:	0007a503          	lw	a0,0(a5)
 c70:	00478713          	addi	a4,a5,4
 c74:	00e12623          	sw	a4,12(sp)
 c78:	00000097          	auipc	ra,0x0
 c7c:	da0080e7          	jalr	-608(ra) # a18 <print_dec>
 c80:	fbdff06f          	j	c3c <printf+0x100>
 c84:	000017b7          	lui	a5,0x1
 c88:	f947a703          	lw	a4,-108(a5) # f94 <f_putchar>
 c8c:	00c12783          	lw	a5,12(sp)
 c90:	0007a503          	lw	a0,0(a5)
 c94:	00478693          	addi	a3,a5,4
 c98:	00d12623          	sw	a3,12(sp)
 c9c:	000700e7          	jalr	a4
 ca0:	f9dff06f          	j	c3c <printf+0x100>
 ca4:	f949a783          	lw	a5,-108(s3) # f94 <f_putchar>
 ca8:	000780e7          	jalr	a5
 cac:	f95ff06f          	j	c40 <printf+0x104>

00000cb0 <DISPLAY>:
 cb0:	00014000                                .@..

00000cb4 <SNDGEN>:
 cb4:	00010200                                ....

00000cb8 <BUTTONS>:
 cb8:	00010100                                ....

00000cbc <OLED_RST>:
 cbc:	00010010                                ....

00000cc0 <OLED>:
 cc0:	00010008                                ....

00000cc4 <LEDS>:
 cc4:	00010004 20202020 3d3d3d20 4d203d3d     ....     ===== M
 cd4:	20554e45 3d3d3d3d 2020203d 000a0a20     ENU =====    ...
 ce4:	203e6425 000a7325 442f5055 204e574f     %d> %s..UP/DOWN 
 cf4:	6863203a 6973696f 00000a72 00000000     : choisir.......
 d04:	45524946 20202031 616c203a 7265636e     FIRE1   : lancer
 d14:	0000000a 45524946 20202032 7571203a     ....FIRE2   : qu
 d24:	65747469 00000a72 6e696f43 74612073     itter...Coins at
 d34:	6e696574 3a207374 00642520 6c6c6548     teints : %d.Hell
 d44:	6f77206f 21646c72 00000000 20445644     o world!....DVD 
 d54:	6e756f42 28206563 6d726f6e 00296c61     Bounce (normal).
 d64:	20445644 6e756f42 28206563 69706172     DVD Bounce (rapi
 d74:	00296564 74736554 6e6f7320 696f6320     de).Test son coi
 d84:	0000006e 33323130 37363534 42413938     n...0123456789AB
 d94:	46454443 00000000                       CDEF....

00000d9c <font>:
 d9c:	00000000 00002f00 00030000 14000003     ...../..........
 dac:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
 dbc:	03003415 00000000 0000211e 001e2100     .4.......!...!..
 dcc:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
 ddc:	00080800 00200000 20000000 02040810     ...... .... ....
 dec:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
 dfc:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
 e0c:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
 e1c:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
 e2c:	00141400 0a110000 01000004 0007052d     ............-...
 e3c:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
 e4c:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
 e5c:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
 e6c:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
 e7c:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
 e8c:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
 e9c:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
 eac:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
 ebc:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
 ecc:	003f2102 01020000 20000201 00000020     .!?........  ...
 edc:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
 eec:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
 efc:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
 f0c:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
 f1c:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
 f2c:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
 f3c:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
 f4c:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
 f5c:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
 f6c:	043f2100 02010000 00000102 00000000     .!?.............

00000f7c <menu_items>:
 f7c:	00000d50 00000d64 00000d78              P...d...x...

00000f88 <back_color>:
	...

00000f89 <front_color>:
 f89:	                                         ...

00000f8c <cursor_y>:
 f8c:	00000000                                ....

00000f90 <cursor_x>:
 f90:	00000000                                ....

00000f94 <f_putchar>:
 f94:	00000000                                ....
