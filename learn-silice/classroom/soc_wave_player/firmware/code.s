
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	00010137          	lui	sp,0x10
       4:	00000097          	auipc	ra,0x0
       8:	584080e7          	jalr	1412(ra) # 588 <main>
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
      30:	ff010113          	addi	sp,sp,-16 # fff0 <f_putchar+0xef98>
      34:	00812423          	sw	s0,8(sp)
      38:	00112623          	sw	ra,12(sp)
      3c:	00050413          	mv	s0,a0
      40:	00001097          	auipc	ra,0x1
      44:	8d4080e7          	jalr	-1836(ra) # 914 <display_framebuffer>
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

00000070 <bg_color>:
      70:	00700793          	li	a5,7
      74:	02a7d063          	bge	a5,a0,94 <bg_color+0x24>
      78:	ff850513          	addi	a0,a0,-8
      7c:	40555793          	srai	a5,a0,0x5
      80:	00279513          	slli	a0,a5,0x2
      84:	01c57513          	andi	a0,a0,28
      88:	0037f793          	andi	a5,a5,3
      8c:	00f56533          	or	a0,a0,a5
      90:	00008067          	ret
      94:	00100513          	li	a0,1
      98:	00008067          	ret

0000009c <run_menu>:
      9c:	fc010113          	addi	sp,sp,-64
      a0:	00000513          	li	a0,0
      a4:	02812c23          	sw	s0,56(sp)
      a8:	03212823          	sw	s2,48(sp)
      ac:	03312623          	sw	s3,44(sp)
      b0:	03412423          	sw	s4,40(sp)
      b4:	01712e23          	sw	s7,28(sp)
      b8:	01812c23          	sw	s8,24(sp)
      bc:	01912a23          	sw	s9,20(sp)
      c0:	01a12823          	sw	s10,16(sp)
      c4:	01b12623          	sw	s11,12(sp)
      c8:	02112e23          	sw	ra,60(sp)
      cc:	02912a23          	sw	s1,52(sp)
      d0:	03512223          	sw	s5,36(sp)
      d4:	03612023          	sw	s6,32(sp)
      d8:	00000097          	auipc	ra,0x0
      dc:	f58080e7          	jalr	-168(ra) # 30 <fb_clear>
      e0:	000017b7          	lui	a5,0x1
      e4:	d887a783          	lw	a5,-632(a5) # d88 <LEDS>
      e8:	00001a37          	lui	s4,0x1
      ec:	00000913          	li	s2,0
      f0:	0007a023          	sw	zero,0(a5)
      f4:	000017b7          	lui	a5,0x1
      f8:	d8c78c93          	addi	s9,a5,-628 # d8c <LEDS+0x4>
      fc:	000017b7          	lui	a5,0x1
     100:	da878c13          	addi	s8,a5,-600 # da8 <LEDS+0x20>
     104:	000017b7          	lui	a5,0x1
     108:	db078d13          	addi	s10,a5,-592 # db0 <LEDS+0x28>
     10c:	000017b7          	lui	a5,0x1
     110:	dc878d93          	addi	s11,a5,-568 # dc8 <LEDS+0x40>
     114:	000017b7          	lui	a5,0x1
     118:	d7c7ab83          	lw	s7,-644(a5) # d7c <BUTTONS>
     11c:	000017b7          	lui	a5,0x1
     120:	d787a983          	lw	s3,-648(a5) # d78 <SNDGEN>
     124:	00000413          	li	s0,0
     128:	d6ca0a13          	addi	s4,s4,-660 # d6c <dvd_colors>
     12c:	00000593          	li	a1,0
     130:	00000513          	li	a0,0
     134:	00000097          	auipc	ra,0x0
     138:	7ec080e7          	jalr	2028(ra) # 920 <display_set_cursor>
     13c:	012a07b3          	add	a5,s4,s2
     140:	0007c583          	lbu	a1,0(a5)
     144:	00000513          	li	a0,0
     148:	00001ab7          	lui	s5,0x1
     14c:	00000097          	auipc	ra,0x0
     150:	7e8080e7          	jalr	2024(ra) # 934 <display_set_front_back_color>
     154:	000c8513          	mv	a0,s9
     158:	00001097          	auipc	ra,0x1
     15c:	aa0080e7          	jalr	-1376(ra) # bf8 <printf>
     160:	040a8a93          	addi	s5,s5,64 # 1040 <menu_items>
     164:	00000493          	li	s1,0
     168:	00300b13          	li	s6,3
     16c:	0c941e63          	bne	s0,s1,248 <run_menu+0x1ac>
     170:	01f00593          	li	a1,31
     174:	00000513          	li	a0,0
     178:	00000097          	auipc	ra,0x0
     17c:	7bc080e7          	jalr	1980(ra) # 934 <display_set_front_back_color>
     180:	000aa603          	lw	a2,0(s5)
     184:	00048593          	mv	a1,s1
     188:	000c0513          	mv	a0,s8
     18c:	00148493          	addi	s1,s1,1
     190:	00001097          	auipc	ra,0x1
     194:	a68080e7          	jalr	-1432(ra) # bf8 <printf>
     198:	004a8a93          	addi	s5,s5,4
     19c:	fd6498e3          	bne	s1,s6,16c <run_menu+0xd0>
     1a0:	06800593          	li	a1,104
     1a4:	00000513          	li	a0,0
     1a8:	00000097          	auipc	ra,0x0
     1ac:	778080e7          	jalr	1912(ra) # 920 <display_set_cursor>
     1b0:	00000593          	li	a1,0
     1b4:	07700513          	li	a0,119
     1b8:	00000097          	auipc	ra,0x0
     1bc:	77c080e7          	jalr	1916(ra) # 934 <display_set_front_back_color>
     1c0:	000d0513          	mv	a0,s10
     1c4:	00001097          	auipc	ra,0x1
     1c8:	a34080e7          	jalr	-1484(ra) # bf8 <printf>
     1cc:	000d8513          	mv	a0,s11
     1d0:	00001097          	auipc	ra,0x1
     1d4:	a28080e7          	jalr	-1496(ra) # bf8 <printf>
     1d8:	00001537          	lui	a0,0x1
     1dc:	ddc50513          	addi	a0,a0,-548 # ddc <LEDS+0x54>
     1e0:	00001097          	auipc	ra,0x1
     1e4:	a18080e7          	jalr	-1512(ra) # bf8 <printf>
     1e8:	002dc537          	lui	a0,0x2dc
     1ec:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     1f0:	00000097          	auipc	ra,0x0
     1f4:	e2c080e7          	jalr	-468(ra) # 1c <pause>
     1f8:	000ba783          	lw	a5,0(s7)
     1fc:	0107f713          	andi	a4,a5,16
     200:	04070a63          	beqz	a4,254 <run_menu+0x1b8>
     204:	00140513          	addi	a0,s0,1
     208:	00048593          	mv	a1,s1
     20c:	00000097          	auipc	ra,0x0
     210:	49c080e7          	jalr	1180(ra) # 6a8 <__modsi3>
     214:	00100793          	li	a5,1
     218:	00050413          	mv	s0,a0
     21c:	00f9a023          	sw	a5,0(s3)
     220:	002dc537          	lui	a0,0x2dc
     224:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     228:	00000097          	auipc	ra,0x0
     22c:	df4080e7          	jalr	-524(ra) # 1c <pause>
     230:	00190513          	addi	a0,s2,1
     234:	00600593          	li	a1,6
     238:	00000097          	auipc	ra,0x0
     23c:	470080e7          	jalr	1136(ra) # 6a8 <__modsi3>
     240:	00050913          	mv	s2,a0
     244:	ee9ff06f          	j	12c <run_menu+0x90>
     248:	00000593          	li	a1,0
     24c:	0ff00513          	li	a0,255
     250:	f29ff06f          	j	178 <run_menu+0xdc>
     254:	0087f713          	andi	a4,a5,8
     258:	02070063          	beqz	a4,278 <run_menu+0x1dc>
     25c:	00240513          	addi	a0,s0,2
     260:	00048593          	mv	a1,s1
     264:	00000097          	auipc	ra,0x0
     268:	444080e7          	jalr	1092(ra) # 6a8 <__modsi3>
     26c:	00050413          	mv	s0,a0
     270:	0099a023          	sw	s1,0(s3)
     274:	fadff06f          	j	220 <run_menu+0x184>
     278:	0027f793          	andi	a5,a5,2
     27c:	fa078ae3          	beqz	a5,230 <run_menu+0x194>
     280:	00200793          	li	a5,2
     284:	003d1537          	lui	a0,0x3d1
     288:	00f9a023          	sw	a5,0(s3)
     28c:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     290:	00000097          	auipc	ra,0x0
     294:	d8c080e7          	jalr	-628(ra) # 1c <pause>
     298:	03c12083          	lw	ra,60(sp)
     29c:	00040513          	mv	a0,s0
     2a0:	03812403          	lw	s0,56(sp)
     2a4:	03412483          	lw	s1,52(sp)
     2a8:	03012903          	lw	s2,48(sp)
     2ac:	02c12983          	lw	s3,44(sp)
     2b0:	02812a03          	lw	s4,40(sp)
     2b4:	02412a83          	lw	s5,36(sp)
     2b8:	02012b03          	lw	s6,32(sp)
     2bc:	01c12b83          	lw	s7,28(sp)
     2c0:	01812c03          	lw	s8,24(sp)
     2c4:	01412c83          	lw	s9,20(sp)
     2c8:	01012d03          	lw	s10,16(sp)
     2cc:	00c12d83          	lw	s11,12(sp)
     2d0:	04010113          	addi	sp,sp,64
     2d4:	00008067          	ret

000002d8 <run_dvd_game>:
     2d8:	fa010113          	addi	sp,sp,-96
     2dc:	04812c23          	sw	s0,88(sp)
     2e0:	04912a23          	sw	s1,84(sp)
     2e4:	05212823          	sw	s2,80(sp)
     2e8:	05512223          	sw	s5,68(sp)
     2ec:	04112e23          	sw	ra,92(sp)
     2f0:	05312623          	sw	s3,76(sp)
     2f4:	05412423          	sw	s4,72(sp)
     2f8:	05612023          	sw	s6,64(sp)
     2fc:	03712e23          	sw	s7,60(sp)
     300:	03812c23          	sw	s8,56(sp)
     304:	03912a23          	sw	s9,52(sp)
     308:	03a12823          	sw	s10,48(sp)
     30c:	03b12623          	sw	s11,44(sp)
     310:	00a12a23          	sw	a0,20(sp)
     314:	000044b7          	lui	s1,0x4
     318:	00000097          	auipc	ra,0x0
     31c:	5fc080e7          	jalr	1532(ra) # 914 <display_framebuffer>
     320:	00050a93          	mv	s5,a0
     324:	00000413          	li	s0,0
     328:	009504b3          	add	s1,a0,s1
     32c:	08000913          	li	s2,128
     330:	00040513          	mv	a0,s0
     334:	00000097          	auipc	ra,0x0
     338:	d3c080e7          	jalr	-708(ra) # 70 <bg_color>
     33c:	008a87b3          	add	a5,s5,s0
     340:	00848733          	add	a4,s1,s0
     344:	00a78023          	sb	a0,0(a5)
     348:	08078793          	addi	a5,a5,128
     34c:	fee79ce3          	bne	a5,a4,344 <run_dvd_game+0x6c>
     350:	00140413          	addi	s0,s0,1
     354:	fd241ee3          	bne	s0,s2,330 <run_dvd_game+0x58>
     358:	000017b7          	lui	a5,0x1
     35c:	d887a783          	lw	a5,-632(a5) # d88 <LEDS>
     360:	00200c93          	li	s9,2
     364:	00001a37          	lui	s4,0x1
     368:	00f12223          	sw	a5,4(sp)
     36c:	0007a023          	sw	zero,0(a5)
     370:	000017b7          	lui	a5,0x1
     374:	df078793          	addi	a5,a5,-528 # df0 <LEDS+0x68>
     378:	00f12623          	sw	a5,12(sp)
     37c:	000017b7          	lui	a5,0x1
     380:	e0478793          	addi	a5,a5,-508 # e04 <LEDS+0x7c>
     384:	00f12823          	sw	a5,16(sp)
     388:	000017b7          	lui	a5,0x1
     38c:	d7c7a783          	lw	a5,-644(a5) # d7c <BUTTONS>
     390:	00000493          	li	s1,0
     394:	00000913          	li	s2,0
     398:	00f12423          	sw	a5,8(sp)
     39c:	000017b7          	lui	a5,0x1
     3a0:	d787a983          	lw	s3,-648(a5) # d78 <SNDGEN>
     3a4:	00800b93          	li	s7,8
     3a8:	00000413          	li	s0,0
     3ac:	000c8d13          	mv	s10,s9
     3b0:	00100b13          	li	s6,1
     3b4:	d6ca0a13          	addi	s4,s4,-660 # d6c <dvd_colors>
     3b8:	00000593          	li	a1,0
     3bc:	00000513          	li	a0,0
     3c0:	00000097          	auipc	ra,0x0
     3c4:	560080e7          	jalr	1376(ra) # 920 <display_set_cursor>
     3c8:	00100593          	li	a1,1
     3cc:	0fc00513          	li	a0,252
     3d0:	00000097          	auipc	ra,0x0
     3d4:	564080e7          	jalr	1380(ra) # 934 <display_set_front_back_color>
     3d8:	00c12503          	lw	a0,12(sp)
     3dc:	00090593          	mv	a1,s2
     3e0:	00001097          	auipc	ra,0x1
     3e4:	818080e7          	jalr	-2024(ra) # bf8 <printf>
     3e8:	000b8593          	mv	a1,s7
     3ec:	00040513          	mv	a0,s0
     3f0:	00000097          	auipc	ra,0x0
     3f4:	530080e7          	jalr	1328(ra) # 920 <display_set_cursor>
     3f8:	009a07b3          	add	a5,s4,s1
     3fc:	0007c503          	lbu	a0,0(a5)
     400:	00000593          	li	a1,0
     404:	00000097          	auipc	ra,0x0
     408:	530080e7          	jalr	1328(ra) # 934 <display_set_front_back_color>
     40c:	01012503          	lw	a0,16(sp)
     410:	00000097          	auipc	ra,0x0
     414:	7e8080e7          	jalr	2024(ra) # bf8 <printf>
     418:	01412503          	lw	a0,20(sp)
     41c:	00000097          	auipc	ra,0x0
     420:	c00080e7          	jalr	-1024(ra) # 1c <pause>
     424:	00812783          	lw	a5,8(sp)
     428:	0007ac03          	lw	s8,0(a5)
     42c:	004c7c13          	andi	s8,s8,4
     430:	0a0c1a63          	bnez	s8,4e4 <run_dvd_game+0x20c>
     434:	008b8693          	addi	a3,s7,8
     438:	000b8d93          	mv	s11,s7
     43c:	03c40613          	addi	a2,s0,60
     440:	000d8513          	mv	a0,s11
     444:	00d12e23          	sw	a3,28(sp)
     448:	00c12c23          	sw	a2,24(sp)
     44c:	00000097          	auipc	ra,0x0
     450:	c24080e7          	jalr	-988(ra) # 70 <bg_color>
     454:	01c12683          	lw	a3,28(sp)
     458:	01812603          	lw	a2,24(sp)
     45c:	00040793          	mv	a5,s0
     460:	01ba85b3          	add	a1,s5,s11
     464:	00779713          	slli	a4,a5,0x7
     468:	00e58733          	add	a4,a1,a4
     46c:	00a70023          	sb	a0,0(a4) # 4000 <f_putchar+0x2fa8>
     470:	00178793          	addi	a5,a5,1
     474:	fef618e3          	bne	a2,a5,464 <run_dvd_game+0x18c>
     478:	001d8d93          	addi	s11,s11,1
     47c:	fcdd92e3          	bne	s11,a3,440 <run_dvd_game+0x168>
     480:	01a40433          	add	s0,s0,s10
     484:	04300793          	li	a5,67
     488:	0a87da63          	bge	a5,s0,53c <run_dvd_game+0x264>
     48c:	41a00d33          	neg	s10,s10
     490:	00100d93          	li	s11,1
     494:	04400413          	li	s0,68
     498:	019b8bb3          	add	s7,s7,s9
     49c:	07700793          	li	a5,119
     4a0:	0b77da63          	bge	a5,s7,554 <run_dvd_game+0x27c>
     4a4:	41900cb3          	neg	s9,s9
     4a8:	00100c13          	li	s8,1
     4ac:	07800b93          	li	s7,120
     4b0:	00148513          	addi	a0,s1,1 # 4001 <f_putchar+0x2fa9>
     4b4:	00600593          	li	a1,6
     4b8:	00000097          	auipc	ra,0x0
     4bc:	1f0080e7          	jalr	496(ra) # 6a8 <__modsi3>
     4c0:	00050493          	mv	s1,a0
     4c4:	0a0d8c63          	beqz	s11,57c <run_dvd_game+0x2a4>
     4c8:	0a0c0663          	beqz	s8,574 <run_dvd_game+0x29c>
     4cc:	00412783          	lw	a5,4(sp)
     4d0:	00190913          	addi	s2,s2,1
     4d4:	0127a023          	sw	s2,0(a5)
     4d8:	00200793          	li	a5,2
     4dc:	00f9a023          	sw	a5,0(s3)
     4e0:	ed9ff06f          	j	3b8 <run_dvd_game+0xe0>
     4e4:	000017b7          	lui	a5,0x1
     4e8:	d787a783          	lw	a5,-648(a5) # d78 <SNDGEN>
     4ec:	05812403          	lw	s0,88(sp)
     4f0:	05c12083          	lw	ra,92(sp)
     4f4:	05412483          	lw	s1,84(sp)
     4f8:	05012903          	lw	s2,80(sp)
     4fc:	04c12983          	lw	s3,76(sp)
     500:	04812a03          	lw	s4,72(sp)
     504:	04412a83          	lw	s5,68(sp)
     508:	04012b03          	lw	s6,64(sp)
     50c:	03c12b83          	lw	s7,60(sp)
     510:	03812c03          	lw	s8,56(sp)
     514:	03412c83          	lw	s9,52(sp)
     518:	03012d03          	lw	s10,48(sp)
     51c:	02c12d83          	lw	s11,44(sp)
     520:	00100713          	li	a4,1
     524:	00e7a023          	sw	a4,0(a5)
     528:	003d1537          	lui	a0,0x3d1
     52c:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     530:	06010113          	addi	sp,sp,96
     534:	00000317          	auipc	t1,0x0
     538:	ae830067          	jr	-1304(t1) # 1c <pause>
     53c:	00000d93          	li	s11,0
     540:	f4804ce3          	bgtz	s0,498 <run_dvd_game+0x1c0>
     544:	41a00d33          	neg	s10,s10
     548:	00000413          	li	s0,0
     54c:	00100d93          	li	s11,1
     550:	f49ff06f          	j	498 <run_dvd_game+0x1c0>
     554:	00800793          	li	a5,8
     558:	0177ca63          	blt	a5,s7,56c <run_dvd_game+0x294>
     55c:	41900cb3          	neg	s9,s9
     560:	00100c13          	li	s8,1
     564:	00078b93          	mv	s7,a5
     568:	f49ff06f          	j	4b0 <run_dvd_game+0x1d8>
     56c:	e40d86e3          	beqz	s11,3b8 <run_dvd_game+0xe0>
     570:	f41ff06f          	j	4b0 <run_dvd_game+0x1d8>
     574:	0169a023          	sw	s6,0(s3)
     578:	e41ff06f          	j	3b8 <run_dvd_game+0xe0>
     57c:	e20c0ee3          	beqz	s8,3b8 <run_dvd_game+0xe0>
     580:	00300793          	li	a5,3
     584:	f59ff06f          	j	4dc <run_dvd_game+0x204>

00000588 <main>:
     588:	000017b7          	lui	a5,0x1
     58c:	ff010113          	addi	sp,sp,-16
     590:	94878793          	addi	a5,a5,-1720 # 948 <display_putchar>
     594:	00001737          	lui	a4,0x1
     598:	04f72c23          	sw	a5,88(a4) # 1058 <f_putchar>
     59c:	00112623          	sw	ra,12(sp)
     5a0:	00812423          	sw	s0,8(sp)
     5a4:	00912223          	sw	s1,4(sp)
     5a8:	01212023          	sw	s2,0(sp)
     5ac:	00000097          	auipc	ra,0x0
     5b0:	248080e7          	jalr	584(ra) # 7f4 <oled_init>
     5b4:	00000097          	auipc	ra,0x0
     5b8:	24c080e7          	jalr	588(ra) # 800 <oled_fullscreen>
     5bc:	00000513          	li	a0,0
     5c0:	00000097          	auipc	ra,0x0
     5c4:	2d8080e7          	jalr	728(ra) # 898 <oled_clear>
     5c8:	000017b7          	lui	a5,0x1
     5cc:	d787a903          	lw	s2,-648(a5) # d78 <SNDGEN>
     5d0:	00100493          	li	s1,1
     5d4:	00200413          	li	s0,2
     5d8:	00000097          	auipc	ra,0x0
     5dc:	ac4080e7          	jalr	-1340(ra) # 9c <run_menu>
     5e0:	00051c63          	bnez	a0,5f8 <main+0x70>
     5e4:	0007a537          	lui	a0,0x7a
     5e8:	12050513          	addi	a0,a0,288 # 7a120 <__stacktop+0x6a120>
     5ec:	00000097          	auipc	ra,0x0
     5f0:	cec080e7          	jalr	-788(ra) # 2d8 <run_dvd_game>
     5f4:	fe5ff06f          	j	5d8 <main+0x50>
     5f8:	00951863          	bne	a0,s1,608 <main+0x80>
     5fc:	00031537          	lui	a0,0x31
     600:	d4050513          	addi	a0,a0,-704 # 30d40 <__stacktop+0x20d40>
     604:	fe9ff06f          	j	5ec <main+0x64>
     608:	fc8518e3          	bne	a0,s0,5d8 <main+0x50>
     60c:	007a1537          	lui	a0,0x7a1
     610:	00892023          	sw	s0,0(s2)
     614:	20050513          	addi	a0,a0,512 # 7a1200 <__stacktop+0x791200>
     618:	00000097          	auipc	ra,0x0
     61c:	a04080e7          	jalr	-1532(ra) # 1c <pause>
     620:	fb9ff06f          	j	5d8 <main+0x50>

00000624 <__divsi3>:
     624:	06054063          	bltz	a0,684 <__umodsi3+0x10>
     628:	0605c663          	bltz	a1,694 <__umodsi3+0x20>

0000062c <__udivsi3>:
     62c:	00058613          	mv	a2,a1
     630:	00050593          	mv	a1,a0
     634:	fff00513          	li	a0,-1
     638:	02060c63          	beqz	a2,670 <__udivsi3+0x44>
     63c:	00100693          	li	a3,1
     640:	00b67a63          	bgeu	a2,a1,654 <__udivsi3+0x28>
     644:	00c05863          	blez	a2,654 <__udivsi3+0x28>
     648:	00161613          	slli	a2,a2,0x1
     64c:	00169693          	slli	a3,a3,0x1
     650:	feb66ae3          	bltu	a2,a1,644 <__udivsi3+0x18>
     654:	00000513          	li	a0,0
     658:	00c5e663          	bltu	a1,a2,664 <__udivsi3+0x38>
     65c:	40c585b3          	sub	a1,a1,a2
     660:	00d56533          	or	a0,a0,a3
     664:	0016d693          	srli	a3,a3,0x1
     668:	00165613          	srli	a2,a2,0x1
     66c:	fe0696e3          	bnez	a3,658 <__udivsi3+0x2c>
     670:	00008067          	ret

00000674 <__umodsi3>:
     674:	00008293          	mv	t0,ra
     678:	fb5ff0ef          	jal	62c <__udivsi3>
     67c:	00058513          	mv	a0,a1
     680:	00028067          	jr	t0
     684:	40a00533          	neg	a0,a0
     688:	0005d863          	bgez	a1,698 <__umodsi3+0x24>
     68c:	40b005b3          	neg	a1,a1
     690:	f95ff06f          	j	624 <__divsi3>
     694:	40b005b3          	neg	a1,a1
     698:	00008293          	mv	t0,ra
     69c:	f89ff0ef          	jal	624 <__divsi3>
     6a0:	40a00533          	neg	a0,a0
     6a4:	00028067          	jr	t0

000006a8 <__modsi3>:
     6a8:	00008293          	mv	t0,ra
     6ac:	0005ca63          	bltz	a1,6c0 <__modsi3+0x18>
     6b0:	00054c63          	bltz	a0,6c8 <__modsi3+0x20>
     6b4:	f79ff0ef          	jal	62c <__udivsi3>
     6b8:	00058513          	mv	a0,a1
     6bc:	00028067          	jr	t0
     6c0:	40b005b3          	neg	a1,a1
     6c4:	fe0558e3          	bgez	a0,6b4 <__modsi3+0xc>
     6c8:	40a00533          	neg	a0,a0
     6cc:	f61ff0ef          	jal	62c <__udivsi3>
     6d0:	40b00533          	neg	a0,a1
     6d4:	00028067          	jr	t0

000006d8 <oled_wait>:
     6d8:	00000013          	nop
     6dc:	00000013          	nop
     6e0:	00000013          	nop
     6e4:	00000013          	nop
     6e8:	00000013          	nop
     6ec:	00000013          	nop
     6f0:	00000013          	nop
     6f4:	00008067          	ret

000006f8 <oled_init_mode>:
     6f8:	000017b7          	lui	a5,0x1
     6fc:	d807a703          	lw	a4,-640(a5) # d80 <OLED_RST>
     700:	fe010113          	addi	sp,sp,-32
     704:	00112e23          	sw	ra,28(sp)
     708:	00812c23          	sw	s0,24(sp)
     70c:	00072023          	sw	zero,0(a4)
     710:	00040737          	lui	a4,0x40
     714:	00000013          	nop
     718:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
     71c:	fe071ce3          	bnez	a4,714 <oled_init_mode+0x1c>
     720:	d807a703          	lw	a4,-640(a5)
     724:	00100693          	li	a3,1
     728:	00d72023          	sw	a3,0(a4)
     72c:	00040737          	lui	a4,0x40
     730:	00000013          	nop
     734:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
     738:	fe071ce3          	bnez	a4,730 <oled_init_mode+0x38>
     73c:	d807a783          	lw	a5,-640(a5)
     740:	0007a023          	sw	zero,0(a5)
     744:	000407b7          	lui	a5,0x40
     748:	00000013          	nop
     74c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
     750:	fe079ce3          	bnez	a5,748 <oled_init_mode+0x50>
     754:	00001737          	lui	a4,0x1
     758:	d8472783          	lw	a5,-636(a4) # d84 <OLED>
     75c:	2af00693          	li	a3,687
     760:	00d7a023          	sw	a3,0(a5)
     764:	000407b7          	lui	a5,0x40
     768:	00000013          	nop
     76c:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
     770:	fe079ce3          	bnez	a5,768 <oled_init_mode+0x70>
     774:	d8472403          	lw	s0,-636(a4)
     778:	2a000793          	li	a5,672
     77c:	00a12623          	sw	a0,12(sp)
     780:	00f42023          	sw	a5,0(s0)
     784:	00000097          	auipc	ra,0x0
     788:	f54080e7          	jalr	-172(ra) # 6d8 <oled_wait>
     78c:	00c12503          	lw	a0,12(sp)
     790:	4a000793          	li	a5,1184
     794:	00050463          	beqz	a0,79c <oled_init_mode+0xa4>
     798:	42000793          	li	a5,1056
     79c:	00f42023          	sw	a5,0(s0)
     7a0:	00000097          	auipc	ra,0x0
     7a4:	f38080e7          	jalr	-200(ra) # 6d8 <oled_wait>
     7a8:	2fd00793          	li	a5,765
     7ac:	00f42023          	sw	a5,0(s0)
     7b0:	00000097          	auipc	ra,0x0
     7b4:	f28080e7          	jalr	-216(ra) # 6d8 <oled_wait>
     7b8:	4b100793          	li	a5,1201
     7bc:	00f42023          	sw	a5,0(s0)
     7c0:	00000097          	auipc	ra,0x0
     7c4:	f18080e7          	jalr	-232(ra) # 6d8 <oled_wait>
     7c8:	2a200793          	li	a5,674
     7cc:	00f42023          	sw	a5,0(s0)
     7d0:	00000097          	auipc	ra,0x0
     7d4:	f08080e7          	jalr	-248(ra) # 6d8 <oled_wait>
     7d8:	40000793          	li	a5,1024
     7dc:	00f42023          	sw	a5,0(s0)
     7e0:	01812403          	lw	s0,24(sp)
     7e4:	01c12083          	lw	ra,28(sp)
     7e8:	02010113          	addi	sp,sp,32
     7ec:	00000317          	auipc	t1,0x0
     7f0:	eec30067          	jr	-276(t1) # 6d8 <oled_wait>

000007f4 <oled_init>:
     7f4:	00000513          	li	a0,0
     7f8:	00000317          	auipc	t1,0x0
     7fc:	f0030067          	jr	-256(t1) # 6f8 <oled_init_mode>

00000800 <oled_fullscreen>:
     800:	ff010113          	addi	sp,sp,-16
     804:	000017b7          	lui	a5,0x1
     808:	00812423          	sw	s0,8(sp)
     80c:	d847a403          	lw	s0,-636(a5) # d84 <OLED>
     810:	00112623          	sw	ra,12(sp)
     814:	00912223          	sw	s1,4(sp)
     818:	01212023          	sw	s2,0(sp)
     81c:	21500793          	li	a5,533
     820:	00f42023          	sw	a5,0(s0)
     824:	40000913          	li	s2,1024
     828:	00000097          	auipc	ra,0x0
     82c:	eb0080e7          	jalr	-336(ra) # 6d8 <oled_wait>
     830:	47f00493          	li	s1,1151
     834:	01242023          	sw	s2,0(s0)
     838:	00000097          	auipc	ra,0x0
     83c:	ea0080e7          	jalr	-352(ra) # 6d8 <oled_wait>
     840:	00942023          	sw	s1,0(s0)
     844:	00000097          	auipc	ra,0x0
     848:	e94080e7          	jalr	-364(ra) # 6d8 <oled_wait>
     84c:	27500793          	li	a5,629
     850:	00f42023          	sw	a5,0(s0)
     854:	00000097          	auipc	ra,0x0
     858:	e84080e7          	jalr	-380(ra) # 6d8 <oled_wait>
     85c:	01242023          	sw	s2,0(s0)
     860:	00000097          	auipc	ra,0x0
     864:	e78080e7          	jalr	-392(ra) # 6d8 <oled_wait>
     868:	00942023          	sw	s1,0(s0)
     86c:	00000097          	auipc	ra,0x0
     870:	e6c080e7          	jalr	-404(ra) # 6d8 <oled_wait>
     874:	25c00793          	li	a5,604
     878:	00f42023          	sw	a5,0(s0)
     87c:	00812403          	lw	s0,8(sp)
     880:	00c12083          	lw	ra,12(sp)
     884:	00412483          	lw	s1,4(sp)
     888:	00012903          	lw	s2,0(sp)
     88c:	01010113          	addi	sp,sp,16
     890:	00000317          	auipc	t1,0x0
     894:	e4830067          	jr	-440(t1) # 6d8 <oled_wait>

00000898 <oled_clear>:
     898:	fe010113          	addi	sp,sp,-32
     89c:	000017b7          	lui	a5,0x1
     8a0:	01312623          	sw	s3,12(sp)
     8a4:	d847a983          	lw	s3,-636(a5) # d84 <OLED>
     8a8:	00812c23          	sw	s0,24(sp)
     8ac:	01212823          	sw	s2,16(sp)
     8b0:	00112e23          	sw	ra,28(sp)
     8b4:	00912a23          	sw	s1,20(sp)
     8b8:	08000913          	li	s2,128
     8bc:	40056413          	ori	s0,a0,1024
     8c0:	08000493          	li	s1,128
     8c4:	0089a023          	sw	s0,0(s3)
     8c8:	00000097          	auipc	ra,0x0
     8cc:	e10080e7          	jalr	-496(ra) # 6d8 <oled_wait>
     8d0:	0089a023          	sw	s0,0(s3)
     8d4:	00000097          	auipc	ra,0x0
     8d8:	e04080e7          	jalr	-508(ra) # 6d8 <oled_wait>
     8dc:	fff48493          	addi	s1,s1,-1
     8e0:	0089a023          	sw	s0,0(s3)
     8e4:	00000097          	auipc	ra,0x0
     8e8:	df4080e7          	jalr	-524(ra) # 6d8 <oled_wait>
     8ec:	fc049ce3          	bnez	s1,8c4 <oled_clear+0x2c>
     8f0:	fff90913          	addi	s2,s2,-1
     8f4:	fc0916e3          	bnez	s2,8c0 <oled_clear+0x28>
     8f8:	01c12083          	lw	ra,28(sp)
     8fc:	01812403          	lw	s0,24(sp)
     900:	01412483          	lw	s1,20(sp)
     904:	01012903          	lw	s2,16(sp)
     908:	00c12983          	lw	s3,12(sp)
     90c:	02010113          	addi	sp,sp,32
     910:	00008067          	ret

00000914 <display_framebuffer>:
     914:	000017b7          	lui	a5,0x1
     918:	d747a503          	lw	a0,-652(a5) # d74 <DISPLAY>
     91c:	00008067          	ret

00000920 <display_set_cursor>:
     920:	000017b7          	lui	a5,0x1
     924:	04a7aa23          	sw	a0,84(a5) # 1054 <cursor_x>
     928:	000017b7          	lui	a5,0x1
     92c:	04b7a823          	sw	a1,80(a5) # 1050 <cursor_y>
     930:	00008067          	ret

00000934 <display_set_front_back_color>:
     934:	000017b7          	lui	a5,0x1
     938:	04a786a3          	sb	a0,77(a5) # 104d <front_color>
     93c:	000017b7          	lui	a5,0x1
     940:	04b78623          	sb	a1,76(a5) # 104c <back_color>
     944:	00008067          	ret

00000948 <display_putchar>:
     948:	00a00793          	li	a5,10
     94c:	00001737          	lui	a4,0x1
     950:	02f51663          	bne	a0,a5,97c <display_putchar+0x34>
     954:	04072a23          	sw	zero,84(a4) # 1054 <cursor_x>
     958:	00001737          	lui	a4,0x1
     95c:	05072783          	lw	a5,80(a4) # 1050 <cursor_y>
     960:	00878793          	addi	a5,a5,8
     964:	04f72823          	sw	a5,80(a4)
     968:	07f00713          	li	a4,127
     96c:	00f75663          	bge	a4,a5,978 <display_putchar+0x30>
     970:	000017b7          	lui	a5,0x1
     974:	0407a823          	sw	zero,80(a5) # 1050 <cursor_y>
     978:	00008067          	ret
     97c:	ff010113          	addi	sp,sp,-16
     980:	00812623          	sw	s0,12(sp)
     984:	01f00793          	li	a5,31
     988:	0ca7d263          	bge	a5,a0,a4c <display_putchar+0x104>
     98c:	00001e37          	lui	t3,0x1
     990:	050e2783          	lw	a5,80(t3) # 1050 <cursor_y>
     994:	07800693          	li	a3,120
     998:	00800593          	li	a1,8
     99c:	00f6d663          	bge	a3,a5,9a8 <display_putchar+0x60>
     9a0:	08000593          	li	a1,128
     9a4:	40f585b3          	sub	a1,a1,a5
     9a8:	05472783          	lw	a5,84(a4)
     9ac:	07b00693          	li	a3,123
     9b0:	00500813          	li	a6,5
     9b4:	00f6d663          	bge	a3,a5,9c0 <display_putchar+0x78>
     9b8:	08000813          	li	a6,128
     9bc:	40f80833          	sub	a6,a6,a5
     9c0:	000017b7          	lui	a5,0x1
     9c4:	d747a283          	lw	t0,-652(a5) # d74 <DISPLAY>
     9c8:	000016b7          	lui	a3,0x1
     9cc:	00251793          	slli	a5,a0,0x2
     9d0:	e6068693          	addi	a3,a3,-416 # e60 <font>
     9d4:	00a787b3          	add	a5,a5,a0
     9d8:	00d78533          	add	a0,a5,a3
     9dc:	00100f93          	li	t6,1
     9e0:	00000693          	li	a3,0
     9e4:	000013b7          	lui	t2,0x1
     9e8:	00001437          	lui	s0,0x1
     9ec:	06b6d063          	bge	a3,a1,a4c <display_putchar+0x104>
     9f0:	00df9f33          	sll	t5,t6,a3
     9f4:	00050893          	mv	a7,a0
     9f8:	00000613          	li	a2,0
     9fc:	03c0006f          	j	a38 <display_putchar+0xf0>
     a00:	f608c783          	lbu	a5,-160(a7)
     a04:	01e7f7b3          	and	a5,a5,t5
     a08:	02078e63          	beqz	a5,a44 <display_putchar+0xfc>
     a0c:	04d44e83          	lbu	t4,77(s0) # 104d <front_color>
     a10:	05472783          	lw	a5,84(a4)
     a14:	050e2303          	lw	t1,80(t3)
     a18:	00188893          	addi	a7,a7,1
     a1c:	00f607b3          	add	a5,a2,a5
     a20:	00779793          	slli	a5,a5,0x7
     a24:	00668333          	add	t1,a3,t1
     a28:	006787b3          	add	a5,a5,t1
     a2c:	00f287b3          	add	a5,t0,a5
     a30:	01d78023          	sb	t4,0(a5)
     a34:	00160613          	addi	a2,a2,1
     a38:	fd0644e3          	blt	a2,a6,a00 <display_putchar+0xb8>
     a3c:	00168693          	addi	a3,a3,1
     a40:	fadff06f          	j	9ec <display_putchar+0xa4>
     a44:	04c3ce83          	lbu	t4,76(t2) # 104c <back_color>
     a48:	fc9ff06f          	j	a10 <display_putchar+0xc8>
     a4c:	05472783          	lw	a5,84(a4)
     a50:	07f00693          	li	a3,127
     a54:	00578793          	addi	a5,a5,5
     a58:	00f6c663          	blt	a3,a5,a64 <display_putchar+0x11c>
     a5c:	04f72a23          	sw	a5,84(a4)
     a60:	0240006f          	j	a84 <display_putchar+0x13c>
     a64:	04072a23          	sw	zero,84(a4)
     a68:	00001737          	lui	a4,0x1
     a6c:	05072783          	lw	a5,80(a4) # 1050 <cursor_y>
     a70:	00878793          	addi	a5,a5,8
     a74:	04f72823          	sw	a5,80(a4)
     a78:	00f6d663          	bge	a3,a5,a84 <display_putchar+0x13c>
     a7c:	000017b7          	lui	a5,0x1
     a80:	0407a823          	sw	zero,80(a5) # 1050 <cursor_y>
     a84:	00c12403          	lw	s0,12(sp)
     a88:	01010113          	addi	sp,sp,16
     a8c:	00008067          	ret

00000a90 <print_string>:
     a90:	ff010113          	addi	sp,sp,-16
     a94:	00812423          	sw	s0,8(sp)
     a98:	00912223          	sw	s1,4(sp)
     a9c:	00112623          	sw	ra,12(sp)
     aa0:	00050413          	mv	s0,a0
     aa4:	000014b7          	lui	s1,0x1
     aa8:	00044503          	lbu	a0,0(s0)
     aac:	00051c63          	bnez	a0,ac4 <print_string+0x34>
     ab0:	00c12083          	lw	ra,12(sp)
     ab4:	00812403          	lw	s0,8(sp)
     ab8:	00412483          	lw	s1,4(sp)
     abc:	01010113          	addi	sp,sp,16
     ac0:	00008067          	ret
     ac4:	0584a783          	lw	a5,88(s1) # 1058 <f_putchar>
     ac8:	00140413          	addi	s0,s0,1
     acc:	000780e7          	jalr	a5
     ad0:	fd9ff06f          	j	aa8 <print_string+0x18>

00000ad4 <print_dec>:
     ad4:	ef010113          	addi	sp,sp,-272
     ad8:	10812423          	sw	s0,264(sp)
     adc:	10912223          	sw	s1,260(sp)
     ae0:	10112623          	sw	ra,268(sp)
     ae4:	11212023          	sw	s2,256(sp)
     ae8:	00050413          	mv	s0,a0
     aec:	000014b7          	lui	s1,0x1
     af0:	08045063          	bgez	s0,b70 <print_dec+0x9c>
     af4:	0584a783          	lw	a5,88(s1) # 1058 <f_putchar>
     af8:	02d00513          	li	a0,45
     afc:	40800433          	neg	s0,s0
     b00:	000780e7          	jalr	a5
     b04:	fedff06f          	j	af0 <print_dec+0x1c>
     b08:	00040513          	mv	a0,s0
     b0c:	00a00593          	li	a1,10
     b10:	00000097          	auipc	ra,0x0
     b14:	b14080e7          	jalr	-1260(ra) # 624 <__divsi3>
     b18:	00251793          	slli	a5,a0,0x2
     b1c:	00f507b3          	add	a5,a0,a5
     b20:	00179793          	slli	a5,a5,0x1
     b24:	40f40433          	sub	s0,s0,a5
     b28:	00148493          	addi	s1,s1,1
     b2c:	fe848fa3          	sb	s0,-1(s1)
     b30:	00050413          	mv	s0,a0
     b34:	fc041ae3          	bnez	s0,b08 <print_dec+0x34>
     b38:	fd2488e3          	beq	s1,s2,b08 <print_dec+0x34>
     b3c:	00001437          	lui	s0,0x1
     b40:	fff4c503          	lbu	a0,-1(s1)
     b44:	05842783          	lw	a5,88(s0) # 1058 <f_putchar>
     b48:	fff48493          	addi	s1,s1,-1
     b4c:	03050513          	addi	a0,a0,48
     b50:	000780e7          	jalr	a5
     b54:	ff2496e3          	bne	s1,s2,b40 <print_dec+0x6c>
     b58:	10c12083          	lw	ra,268(sp)
     b5c:	10812403          	lw	s0,264(sp)
     b60:	10412483          	lw	s1,260(sp)
     b64:	10012903          	lw	s2,256(sp)
     b68:	11010113          	addi	sp,sp,272
     b6c:	00008067          	ret
     b70:	00010493          	mv	s1,sp
     b74:	00010913          	mv	s2,sp
     b78:	fbdff06f          	j	b34 <print_dec+0x60>

00000b7c <print_hex_digits>:
     b7c:	fe010113          	addi	sp,sp,-32
     b80:	00812c23          	sw	s0,24(sp)
     b84:	00912a23          	sw	s1,20(sp)
     b88:	fff58413          	addi	s0,a1,-1
     b8c:	000014b7          	lui	s1,0x1
     b90:	01212823          	sw	s2,16(sp)
     b94:	01312623          	sw	s3,12(sp)
     b98:	00112e23          	sw	ra,28(sp)
     b9c:	00050993          	mv	s3,a0
     ba0:	00241413          	slli	s0,s0,0x2
     ba4:	e4c48493          	addi	s1,s1,-436 # e4c <LEDS+0xc4>
     ba8:	00001937          	lui	s2,0x1
     bac:	02045063          	bgez	s0,bcc <print_hex_digits+0x50>
     bb0:	01c12083          	lw	ra,28(sp)
     bb4:	01812403          	lw	s0,24(sp)
     bb8:	01412483          	lw	s1,20(sp)
     bbc:	01012903          	lw	s2,16(sp)
     bc0:	00c12983          	lw	s3,12(sp)
     bc4:	02010113          	addi	sp,sp,32
     bc8:	00008067          	ret
     bcc:	0089d7b3          	srl	a5,s3,s0
     bd0:	00f7f793          	andi	a5,a5,15
     bd4:	00f487b3          	add	a5,s1,a5
     bd8:	05892703          	lw	a4,88(s2) # 1058 <f_putchar>
     bdc:	0007c503          	lbu	a0,0(a5)
     be0:	ffc40413          	addi	s0,s0,-4
     be4:	000700e7          	jalr	a4
     be8:	fc5ff06f          	j	bac <print_hex_digits+0x30>

00000bec <print_hex>:
     bec:	00800593          	li	a1,8
     bf0:	00000317          	auipc	t1,0x0
     bf4:	f8c30067          	jr	-116(t1) # b7c <print_hex_digits>

00000bf8 <printf>:
     bf8:	fb010113          	addi	sp,sp,-80
     bfc:	04f12223          	sw	a5,68(sp)
     c00:	03410793          	addi	a5,sp,52
     c04:	02812423          	sw	s0,40(sp)
     c08:	02912223          	sw	s1,36(sp)
     c0c:	03212023          	sw	s2,32(sp)
     c10:	01312e23          	sw	s3,28(sp)
     c14:	01412c23          	sw	s4,24(sp)
     c18:	01512a23          	sw	s5,20(sp)
     c1c:	02112623          	sw	ra,44(sp)
     c20:	01612823          	sw	s6,16(sp)
     c24:	00050413          	mv	s0,a0
     c28:	02b12a23          	sw	a1,52(sp)
     c2c:	02c12c23          	sw	a2,56(sp)
     c30:	02d12e23          	sw	a3,60(sp)
     c34:	04e12023          	sw	a4,64(sp)
     c38:	05012423          	sw	a6,72(sp)
     c3c:	05112623          	sw	a7,76(sp)
     c40:	00f12623          	sw	a5,12(sp)
     c44:	02500913          	li	s2,37
     c48:	000019b7          	lui	s3,0x1
     c4c:	06400493          	li	s1,100
     c50:	07300a13          	li	s4,115
     c54:	06200a93          	li	s5,98
     c58:	00044503          	lbu	a0,0(s0)
     c5c:	02051663          	bnez	a0,c88 <printf+0x90>
     c60:	02c12083          	lw	ra,44(sp)
     c64:	02812403          	lw	s0,40(sp)
     c68:	02412483          	lw	s1,36(sp)
     c6c:	02012903          	lw	s2,32(sp)
     c70:	01c12983          	lw	s3,28(sp)
     c74:	01812a03          	lw	s4,24(sp)
     c78:	01412a83          	lw	s5,20(sp)
     c7c:	01012b03          	lw	s6,16(sp)
     c80:	05010113          	addi	sp,sp,80
     c84:	00008067          	ret
     c88:	0d251c63          	bne	a0,s2,d60 <printf+0x168>
     c8c:	00144503          	lbu	a0,1(s0)
     c90:	00140b13          	addi	s6,s0,1
     c94:	08950863          	beq	a0,s1,d24 <printf+0x12c>
     c98:	02a4e063          	bltu	s1,a0,cb8 <printf+0xc0>
     c9c:	07550463          	beq	a0,s5,d04 <printf+0x10c>
     ca0:	06300793          	li	a5,99
     ca4:	08f50e63          	beq	a0,a5,d40 <printf+0x148>
     ca8:	000017b7          	lui	a5,0x1
     cac:	0587a783          	lw	a5,88(a5) # 1058 <f_putchar>
     cb0:	000780e7          	jalr	a5
     cb4:	0440006f          	j	cf8 <printf+0x100>
     cb8:	03450463          	beq	a0,s4,ce0 <printf+0xe8>
     cbc:	07800793          	li	a5,120
     cc0:	fef514e3          	bne	a0,a5,ca8 <printf+0xb0>
     cc4:	00c12783          	lw	a5,12(sp)
     cc8:	0007a503          	lw	a0,0(a5)
     ccc:	00478713          	addi	a4,a5,4
     cd0:	00e12623          	sw	a4,12(sp)
     cd4:	00000097          	auipc	ra,0x0
     cd8:	f18080e7          	jalr	-232(ra) # bec <print_hex>
     cdc:	01c0006f          	j	cf8 <printf+0x100>
     ce0:	00c12783          	lw	a5,12(sp)
     ce4:	0007a503          	lw	a0,0(a5)
     ce8:	00478713          	addi	a4,a5,4
     cec:	00e12623          	sw	a4,12(sp)
     cf0:	00000097          	auipc	ra,0x0
     cf4:	da0080e7          	jalr	-608(ra) # a90 <print_string>
     cf8:	000b0413          	mv	s0,s6
     cfc:	00140413          	addi	s0,s0,1
     d00:	f59ff06f          	j	c58 <printf+0x60>
     d04:	00c12783          	lw	a5,12(sp)
     d08:	00200593          	li	a1,2
     d0c:	0007a503          	lw	a0,0(a5)
     d10:	00478713          	addi	a4,a5,4
     d14:	00e12623          	sw	a4,12(sp)
     d18:	00000097          	auipc	ra,0x0
     d1c:	e64080e7          	jalr	-412(ra) # b7c <print_hex_digits>
     d20:	fd9ff06f          	j	cf8 <printf+0x100>
     d24:	00c12783          	lw	a5,12(sp)
     d28:	0007a503          	lw	a0,0(a5)
     d2c:	00478713          	addi	a4,a5,4
     d30:	00e12623          	sw	a4,12(sp)
     d34:	00000097          	auipc	ra,0x0
     d38:	da0080e7          	jalr	-608(ra) # ad4 <print_dec>
     d3c:	fbdff06f          	j	cf8 <printf+0x100>
     d40:	000017b7          	lui	a5,0x1
     d44:	0587a703          	lw	a4,88(a5) # 1058 <f_putchar>
     d48:	00c12783          	lw	a5,12(sp)
     d4c:	0007a503          	lw	a0,0(a5)
     d50:	00478693          	addi	a3,a5,4
     d54:	00d12623          	sw	a3,12(sp)
     d58:	000700e7          	jalr	a4
     d5c:	f9dff06f          	j	cf8 <printf+0x100>
     d60:	0589a783          	lw	a5,88(s3) # 1058 <f_putchar>
     d64:	000780e7          	jalr	a5
     d68:	f95ff06f          	j	cfc <printf+0x104>

00000d6c <dvd_colors>:
     d6c:	1ce3fc1f 0000e0f0                       ........

00000d74 <DISPLAY>:
     d74:	00014000                                .@..

00000d78 <SNDGEN>:
     d78:	00010200                                ....

00000d7c <BUTTONS>:
     d7c:	00010100                                ....

00000d80 <OLED_RST>:
     d80:	00010010                                ....

00000d84 <OLED>:
     d84:	00010008                                ....

00000d88 <LEDS>:
     d88:	00010004 20202020 3d3d3d20 4d203d3d     ....     ===== M
     d98:	20554e45 3d3d3d3d 2020203d 000a0a20     ENU =====    ...
     da8:	203e6425 000a7325 442f5055 204e574f     %d> %s..UP/DOWN 
     db8:	6863203a 6973696f 00000a72 00000000     : choisir.......
     dc8:	45524946 20202031 616c203a 7265636e     FIRE1   : lancer
     dd8:	0000000a 45524946 20202032 7571203a     ....FIRE2   : qu
     de8:	65747469 00000a72 6e696f43 74612073     itter...Coins at
     df8:	6e696574 3a207374 00642520 6c6c6548     teints : %d.Hell
     e08:	6f77206f 21646c72 00000000 20445644     o world!....DVD 
     e18:	6e756f42 28206563 6d726f6e 00296c61     Bounce (normal).
     e28:	20445644 6e756f42 28206563 69706172     DVD Bounce (rapi
     e38:	00296564 74736554 6e6f7320 696f6320     de).Test son coi
     e48:	0000006e 33323130 37363534 42413938     n...0123456789AB
     e58:	46454443 00000000                       CDEF....

00000e60 <font>:
     e60:	00000000 00002f00 00030000 14000003     ...../..........
     e70:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
     e80:	03003415 00000000 0000211e 001e2100     .4.......!...!..
     e90:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
     ea0:	00080800 00200000 20000000 02040810     ...... .... ....
     eb0:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
     ec0:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
     ed0:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
     ee0:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
     ef0:	00141400 0a110000 01000004 0007052d     ............-...
     f00:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
     f10:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
     f20:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
     f30:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
     f40:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
     f50:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
     f60:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
     f70:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
     f80:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
     f90:	003f2102 01020000 20000201 00000020     .!?........  ...
     fa0:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
     fb0:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
     fc0:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
     fd0:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
     fe0:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
     ff0:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    1000:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    1010:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    1020:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    1030:	043f2100 02010000 00000102 00000000     .!?.............

00001040 <menu_items>:
    1040:	00000e14 00000e28 00000e3c              ....(...<...

0000104c <back_color>:
	...

0000104d <front_color>:
    104d:	                                         ...

00001050 <cursor_y>:
    1050:	00000000                                ....

00001054 <cursor_x>:
    1054:	00000000                                ....

00001058 <f_putchar>:
    1058:	00000000                                ....
