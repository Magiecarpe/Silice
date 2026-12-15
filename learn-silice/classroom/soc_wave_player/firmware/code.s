
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	00010137          	lui	sp,0x10
       4:	00001097          	auipc	ra,0x1
       8:	028080e7          	jalr	40(ra) # 102c <main>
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
      30:	ff010113          	addi	sp,sp,-16 # fff0 <_files+0x9a60>
      34:	00812423          	sw	s0,8(sp)
      38:	00112623          	sw	ra,12(sp)
      3c:	00050413          	mv	s0,a0
      40:	00002097          	auipc	ra,0x2
      44:	08c080e7          	jalr	140(ra) # 20cc <display_framebuffer>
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

00000070 <sd_mount_and_scan>:
      70:	ec010113          	addi	sp,sp,-320
      74:	13512223          	sw	s5,292(sp)
      78:	00006ab7          	lui	s5,0x6
      7c:	12812c23          	sw	s0,312(sp)
      80:	d44aa403          	lw	s0,-700(s5) # 5d44 <sd_mounted>
      84:	12112e23          	sw	ra,316(sp)
      88:	12912a23          	sw	s1,308(sp)
      8c:	13212823          	sw	s2,304(sp)
      90:	13312623          	sw	s3,300(sp)
      94:	13412423          	sw	s4,296(sp)
      98:	13612023          	sw	s6,288(sp)
      9c:	0a041a63          	bnez	s0,150 <sd_mount_and_scan+0xe0>
      a0:	00000513          	li	a0,0
      a4:	00000097          	auipc	ra,0x0
      a8:	f8c080e7          	jalr	-116(ra) # 30 <fb_clear>
      ac:	00000593          	li	a1,0
      b0:	00000513          	li	a0,0
      b4:	00002097          	auipc	ra,0x2
      b8:	024080e7          	jalr	36(ra) # 20d8 <display_set_cursor>
      bc:	0ff00593          	li	a1,255
      c0:	00000513          	li	a0,0
      c4:	00002097          	auipc	ra,0x2
      c8:	028080e7          	jalr	40(ra) # 20ec <display_set_front_back_color>
      cc:	00006537          	lui	a0,0x6
      d0:	8c850513          	addi	a0,a0,-1848 # 58c8 <LEDS+0x4>
      d4:	00002097          	auipc	ra,0x2
      d8:	2dc080e7          	jalr	732(ra) # 23b0 <printf>
      dc:	00000593          	li	a1,0
      e0:	0ff00513          	li	a0,255
      e4:	00002097          	auipc	ra,0x2
      e8:	008080e7          	jalr	8(ra) # 20ec <display_set_front_back_color>
      ec:	00006537          	lui	a0,0x6
      f0:	8e450513          	addi	a0,a0,-1820 # 58e4 <LEDS+0x20>
      f4:	00002097          	auipc	ra,0x2
      f8:	2bc080e7          	jalr	700(ra) # 23b0 <printf>
      fc:	00002097          	auipc	ra,0x2
     100:	9cc080e7          	jalr	-1588(ra) # 1ac8 <sdcard_init>
     104:	00003097          	auipc	ra,0x3
     108:	8b4080e7          	jalr	-1868(ra) # 29b8 <fl_init>
     10c:	000067b7          	lui	a5,0x6
     110:	8c47a483          	lw	s1,-1852(a5) # 58c4 <LEDS>
     114:	000067b7          	lui	a5,0x6
     118:	8b47ab03          	lw	s6,-1868(a5) # 58b4 <BUTTONS>
     11c:	000029b7          	lui	s3,0x2
     120:	00002937          	lui	s2,0x2
     124:	00000a13          	li	s4,0
     128:	ce498993          	addi	s3,s3,-796 # 1ce4 <sdcard_writesector>
     12c:	c9090913          	addi	s2,s2,-880 # 1c90 <sdcard_readsector>
     130:	00098593          	mv	a1,s3
     134:	00090513          	mv	a0,s2
     138:	00003097          	auipc	ra,0x3
     13c:	6e8080e7          	jalr	1768(ra) # 3820 <fl_attach_media>
     140:	06051863          	bnez	a0,1b0 <sd_mount_and_scan+0x140>
     144:	00100793          	li	a5,1
     148:	0004a023          	sw	zero,0(s1)
     14c:	d4faa223          	sw	a5,-700(s5)
     150:	00006537          	lui	a0,0x6
     154:	00006ab7          	lui	s5,0x6
     158:	00410593          	addi	a1,sp,4
     15c:	8f850513          	addi	a0,a0,-1800 # 58f8 <LEDS+0x34>
     160:	d40aa423          	sw	zero,-696(s5) # 5d48 <sd_n_files>
     164:	00004097          	auipc	ra,0x4
     168:	cd4080e7          	jalr	-812(ra) # 3e38 <fl_opendir>
     16c:	02050e63          	beqz	a0,1a8 <sd_mount_and_scan+0x138>
     170:	01010413          	addi	s0,sp,16
     174:	00b00913          	li	s2,11
     178:	02e00493          	li	s1,46
     17c:	00400993          	li	s3,4
     180:	00040593          	mv	a1,s0
     184:	00410513          	addi	a0,sp,4
     188:	00004097          	auipc	ra,0x4
     18c:	37c080e7          	jalr	892(ra) # 4504 <fl_readdir>
     190:	00051663          	bnez	a0,19c <sd_mount_and_scan+0x12c>
     194:	d48aa783          	lw	a5,-696(s5)
     198:	04f95e63          	bge	s2,a5,1f4 <sd_mount_and_scan+0x184>
     19c:	00410513          	addi	a0,sp,4
     1a0:	00003097          	auipc	ra,0x3
     1a4:	880080e7          	jalr	-1920(ra) # 2a20 <fl_closedir>
     1a8:	00100413          	li	s0,1
     1ac:	01c0006f          	j	1c8 <sd_mount_and_scan+0x158>
     1b0:	001a0a13          	addi	s4,s4,1
     1b4:	0144a023          	sw	s4,0(s1)
     1b8:	000b2783          	lw	a5,0(s6)
     1bc:	0047f793          	andi	a5,a5,4
     1c0:	f60788e3          	beqz	a5,130 <sd_mount_and_scan+0xc0>
     1c4:	0004a023          	sw	zero,0(s1)
     1c8:	13c12083          	lw	ra,316(sp)
     1cc:	00040513          	mv	a0,s0
     1d0:	13812403          	lw	s0,312(sp)
     1d4:	13412483          	lw	s1,308(sp)
     1d8:	13012903          	lw	s2,304(sp)
     1dc:	12c12983          	lw	s3,300(sp)
     1e0:	12812a03          	lw	s4,296(sp)
     1e4:	12412a83          	lw	s5,292(sp)
     1e8:	12012b03          	lw	s6,288(sp)
     1ec:	14010113          	addi	sp,sp,320
     1f0:	00008067          	ret
     1f4:	11414783          	lbu	a5,276(sp)
     1f8:	f80794e3          	bnez	a5,180 <sd_mount_and_scan+0x110>
     1fc:	01014783          	lbu	a5,16(sp)
     200:	f89780e3          	beq	a5,s1,180 <sd_mount_and_scan+0x110>
     204:	00040513          	mv	a0,s0
     208:	00002097          	auipc	ra,0x2
     20c:	bd8080e7          	jalr	-1064(ra) # 1de0 <strlen>
     210:	f6a9f8e3          	bgeu	s3,a0,180 <sd_mount_and_scan+0x110>
     214:	ffc50693          	addi	a3,a0,-4
     218:	00d406b3          	add	a3,s0,a3
     21c:	0006c783          	lbu	a5,0(a3)
     220:	f69790e3          	bne	a5,s1,180 <sd_mount_and_scan+0x110>
     224:	0016c703          	lbu	a4,1(a3)
     228:	01900613          	li	a2,25
     22c:	fbf70793          	addi	a5,a4,-65 # 3fbf <_open_file+0xbf>
     230:	0ff7f793          	zext.b	a5,a5
     234:	00f66663          	bltu	a2,a5,240 <sd_mount_and_scan+0x1d0>
     238:	02070713          	addi	a4,a4,32
     23c:	0ff77713          	zext.b	a4,a4
     240:	0026c783          	lbu	a5,2(a3)
     244:	01900593          	li	a1,25
     248:	fbf78613          	addi	a2,a5,-65
     24c:	0ff67613          	zext.b	a2,a2
     250:	00c5e663          	bltu	a1,a2,25c <sd_mount_and_scan+0x1ec>
     254:	02078793          	addi	a5,a5,32
     258:	0ff7f793          	zext.b	a5,a5
     25c:	0036c683          	lbu	a3,3(a3)
     260:	01900593          	li	a1,25
     264:	fbf68613          	addi	a2,a3,-65
     268:	0ff67613          	zext.b	a2,a2
     26c:	00c5e663          	bltu	a1,a2,278 <sd_mount_and_scan+0x208>
     270:	02068693          	addi	a3,a3,32
     274:	0ff6f693          	zext.b	a3,a3
     278:	f9f78793          	addi	a5,a5,-97
     27c:	f8e70713          	addi	a4,a4,-114
     280:	00f037b3          	snez	a5,a5
     284:	00e03733          	snez	a4,a4
     288:	00e7e7b3          	or	a5,a5,a4
     28c:	ee079ae3          	bnez	a5,180 <sd_mount_and_scan+0x110>
     290:	f8968693          	addi	a3,a3,-119
     294:	ee0696e3          	bnez	a3,180 <sd_mount_and_scan+0x110>
     298:	00700793          	li	a5,7
     29c:	02f51a63          	bne	a0,a5,2d0 <sd_mount_and_scan+0x260>
     2a0:	01014783          	lbu	a5,16(sp)
     2a4:	04900713          	li	a4,73
     2a8:	0df7f793          	andi	a5,a5,223
     2ac:	02e79263          	bne	a5,a4,2d0 <sd_mount_and_scan+0x260>
     2b0:	01114783          	lbu	a5,17(sp)
     2b4:	04d00713          	li	a4,77
     2b8:	0df7f793          	andi	a5,a5,223
     2bc:	00e79a63          	bne	a5,a4,2d0 <sd_mount_and_scan+0x260>
     2c0:	01214783          	lbu	a5,18(sp)
     2c4:	04700713          	li	a4,71
     2c8:	0df7f793          	andi	a5,a5,223
     2cc:	eae78ae3          	beq	a5,a4,180 <sd_mount_and_scan+0x110>
     2d0:	d48aa503          	lw	a0,-696(s5)
     2d4:	00006a37          	lui	s4,0x6
     2d8:	fa8a0a13          	addi	s4,s4,-88 # 5fa8 <sd_files>
     2dc:	00551513          	slli	a0,a0,0x5
     2e0:	00aa0533          	add	a0,s4,a0
     2e4:	01f00613          	li	a2,31
     2e8:	00040593          	mv	a1,s0
     2ec:	00002097          	auipc	ra,0x2
     2f0:	b54080e7          	jalr	-1196(ra) # 1e40 <strncpy>
     2f4:	d48aa783          	lw	a5,-696(s5)
     2f8:	00579713          	slli	a4,a5,0x5
     2fc:	00ea0a33          	add	s4,s4,a4
     300:	00006737          	lui	a4,0x6
     304:	00279693          	slli	a3,a5,0x2
     308:	f7870713          	addi	a4,a4,-136 # 5f78 <sd_sizes>
     30c:	00d70733          	add	a4,a4,a3
     310:	11c12683          	lw	a3,284(sp)
     314:	00178793          	addi	a5,a5,1
     318:	000a0fa3          	sb	zero,31(s4)
     31c:	00d72023          	sw	a3,0(a4)
     320:	d4faa423          	sw	a5,-696(s5)
     324:	e5dff06f          	j	180 <sd_mount_and_scan+0x110>

00000328 <clear_audio>:
     328:	000067b7          	lui	a5,0x6
     32c:	8a87a783          	lw	a5,-1880(a5) # 58a8 <AUDIO>
     330:	0007a683          	lw	a3,0(a5)
     334:	0007a703          	lw	a4,0(a5)
     338:	fee68ee3          	beq	a3,a4,334 <clear_audio+0xc>
     33c:	00200693          	li	a3,2
     340:	20000513          	li	a0,512
     344:	00100593          	li	a1,1
     348:	0007a603          	lw	a2,0(a5)
     34c:	00000713          	li	a4,0
     350:	00e60833          	add	a6,a2,a4
     354:	00080023          	sb	zero,0(a6)
     358:	00170713          	addi	a4,a4,1
     35c:	fea71ae3          	bne	a4,a0,350 <clear_audio+0x28>
     360:	0007a703          	lw	a4,0(a5)
     364:	fee60ee3          	beq	a2,a4,360 <clear_audio+0x38>
     368:	00b69463          	bne	a3,a1,370 <clear_audio+0x48>
     36c:	00008067          	ret
     370:	00100693          	li	a3,1
     374:	fd5ff06f          	j	348 <clear_audio+0x20>

00000378 <run_audio_player>:
     378:	f3010113          	addi	sp,sp,-208
     37c:	0c112623          	sw	ra,204(sp)
     380:	0c812423          	sw	s0,200(sp)
     384:	0c912223          	sw	s1,196(sp)
     388:	0d212023          	sw	s2,192(sp)
     38c:	0b312e23          	sw	s3,188(sp)
     390:	0b412c23          	sw	s4,184(sp)
     394:	0b512a23          	sw	s5,180(sp)
     398:	0b612823          	sw	s6,176(sp)
     39c:	0b712623          	sw	s7,172(sp)
     3a0:	0b812423          	sw	s8,168(sp)
     3a4:	0b912223          	sw	s9,164(sp)
     3a8:	0ba12023          	sw	s10,160(sp)
     3ac:	09b12e23          	sw	s11,156(sp)
     3b0:	00000097          	auipc	ra,0x0
     3b4:	cc0080e7          	jalr	-832(ra) # 70 <sd_mount_and_scan>
     3b8:	7a050e63          	beqz	a0,b74 <run_audio_player+0x7fc>
     3bc:	000067b7          	lui	a5,0x6
     3c0:	00006a37          	lui	s4,0x6
     3c4:	8b47a483          	lw	s1,-1868(a5) # 58b4 <BUTTONS>
     3c8:	d48a2783          	lw	a5,-696(s4) # 5d48 <sd_n_files>
     3cc:	00006c37          	lui	s8,0x6
     3d0:	0c079063          	bnez	a5,490 <run_audio_player+0x118>
     3d4:	00000513          	li	a0,0
     3d8:	00000097          	auipc	ra,0x0
     3dc:	c58080e7          	jalr	-936(ra) # 30 <fb_clear>
     3e0:	00000593          	li	a1,0
     3e4:	00000513          	li	a0,0
     3e8:	00002097          	auipc	ra,0x2
     3ec:	cf0080e7          	jalr	-784(ra) # 20d8 <display_set_cursor>
     3f0:	0ff00593          	li	a1,255
     3f4:	00000513          	li	a0,0
     3f8:	00002097          	auipc	ra,0x2
     3fc:	cf4080e7          	jalr	-780(ra) # 20ec <display_set_front_back_color>
     400:	8c8c0513          	addi	a0,s8,-1848 # 58c8 <LEDS+0x4>
     404:	00002097          	auipc	ra,0x2
     408:	fac080e7          	jalr	-84(ra) # 23b0 <printf>
     40c:	00000593          	li	a1,0
     410:	0ff00513          	li	a0,255
     414:	00002097          	auipc	ra,0x2
     418:	cd8080e7          	jalr	-808(ra) # 20ec <display_set_front_back_color>
     41c:	00006537          	lui	a0,0x6
     420:	8fc50513          	addi	a0,a0,-1796 # 58fc <LEDS+0x38>
     424:	00002097          	auipc	ra,0x2
     428:	f8c080e7          	jalr	-116(ra) # 23b0 <printf>
     42c:	00006537          	lui	a0,0x6
     430:	92450513          	addi	a0,a0,-1756 # 5924 <LEDS+0x60>
     434:	00002097          	auipc	ra,0x2
     438:	f7c080e7          	jalr	-132(ra) # 23b0 <printf>
     43c:	0004a783          	lw	a5,0(s1)
     440:	0047f793          	andi	a5,a5,4
     444:	fe078ce3          	beqz	a5,43c <run_audio_player+0xc4>
     448:	0c812403          	lw	s0,200(sp)
     44c:	0cc12083          	lw	ra,204(sp)
     450:	0c412483          	lw	s1,196(sp)
     454:	0c012903          	lw	s2,192(sp)
     458:	0bc12983          	lw	s3,188(sp)
     45c:	0b812a03          	lw	s4,184(sp)
     460:	0b412a83          	lw	s5,180(sp)
     464:	0b012b03          	lw	s6,176(sp)
     468:	0ac12b83          	lw	s7,172(sp)
     46c:	0a812c03          	lw	s8,168(sp)
     470:	0a412c83          	lw	s9,164(sp)
     474:	0a012d03          	lw	s10,160(sp)
     478:	09c12d83          	lw	s11,156(sp)
     47c:	003d1537          	lui	a0,0x3d1
     480:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     484:	0d010113          	addi	sp,sp,208
     488:	00000317          	auipc	t1,0x0
     48c:	b9430067          	jr	-1132(t1) # 1c <pause>
     490:	00050b13          	mv	s6,a0
     494:	00000513          	li	a0,0
     498:	00000097          	auipc	ra,0x0
     49c:	b98080e7          	jalr	-1128(ra) # 30 <fb_clear>
     4a0:	000067b7          	lui	a5,0x6
     4a4:	93c78793          	addi	a5,a5,-1732 # 593c <LEDS+0x78>
     4a8:	02f12023          	sw	a5,32(sp)
     4ac:	000067b7          	lui	a5,0x6
     4b0:	8b07a783          	lw	a5,-1872(a5) # 58b0 <SNDGEN>
     4b4:	00000a93          	li	s5,0
     4b8:	00000413          	li	s0,0
     4bc:	00f12623          	sw	a5,12(sp)
     4c0:	000067b7          	lui	a5,0x6
     4c4:	8a87a983          	lw	s3,-1880(a5) # 58a8 <AUDIO>
     4c8:	000067b7          	lui	a5,0x6
     4cc:	8c47a783          	lw	a5,-1852(a5) # 58c4 <LEDS>
     4d0:	02f12223          	sw	a5,36(sp)
     4d4:	00000593          	li	a1,0
     4d8:	00000513          	li	a0,0
     4dc:	00002097          	auipc	ra,0x2
     4e0:	bfc080e7          	jalr	-1028(ra) # 20d8 <display_set_cursor>
     4e4:	0ffaf593          	zext.b	a1,s5
     4e8:	07f58513          	addi	a0,a1,127
     4ec:	0ff57513          	zext.b	a0,a0
     4f0:	00002097          	auipc	ra,0x2
     4f4:	bfc080e7          	jalr	-1028(ra) # 20ec <display_set_front_back_color>
     4f8:	00006937          	lui	s2,0x6
     4fc:	8c8c0513          	addi	a0,s8,-1848
     500:	fa890913          	addi	s2,s2,-88 # 5fa8 <sd_files>
     504:	00002097          	auipc	ra,0x2
     508:	eac080e7          	jalr	-340(ra) # 23b0 <printf>
     50c:	00000c93          	li	s9,0
     510:	00090b93          	mv	s7,s2
     514:	d48a2783          	lw	a5,-696(s4)
     518:	08fcc463          	blt	s9,a5,5a0 <run_audio_player+0x228>
     51c:	07000593          	li	a1,112
     520:	00000513          	li	a0,0
     524:	00002097          	auipc	ra,0x2
     528:	bb4080e7          	jalr	-1100(ra) # 20d8 <display_set_cursor>
     52c:	00000593          	li	a1,0
     530:	0b400513          	li	a0,180
     534:	00002097          	auipc	ra,0x2
     538:	bb8080e7          	jalr	-1096(ra) # 20ec <display_set_front_back_color>
     53c:	00006537          	lui	a0,0x6
     540:	94450513          	addi	a0,a0,-1724 # 5944 <LEDS+0x80>
     544:	00002097          	auipc	ra,0x2
     548:	e6c080e7          	jalr	-404(ra) # 23b0 <printf>
     54c:	0016e537          	lui	a0,0x16e
     550:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
     554:	00000097          	auipc	ra,0x0
     558:	ac8080e7          	jalr	-1336(ra) # 1c <pause>
     55c:	0004a783          	lw	a5,0(s1)
     560:	0107f713          	andi	a4,a5,16
     564:	06070e63          	beqz	a4,5e0 <run_audio_player+0x268>
     568:	d48a2583          	lw	a1,-696(s4)
     56c:	00140513          	addi	a0,s0,1
     570:	00002097          	auipc	ra,0x2
     574:	800080e7          	jalr	-2048(ra) # 1d70 <__modsi3>
     578:	00050413          	mv	s0,a0
     57c:	00100793          	li	a5,1
     580:	00c12703          	lw	a4,12(sp)
     584:	002dc537          	lui	a0,0x2dc
     588:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     58c:	00f72023          	sw	a5,0(a4)
     590:	00000097          	auipc	ra,0x0
     594:	a8c080e7          	jalr	-1396(ra) # 1c <pause>
     598:	007a8a93          	addi	s5,s5,7
     59c:	f39ff06f          	j	4d4 <run_audio_player+0x15c>
     5a0:	03941a63          	bne	s0,s9,5d4 <run_audio_player+0x25c>
     5a4:	0ff00593          	li	a1,255
     5a8:	00000513          	li	a0,0
     5ac:	00002097          	auipc	ra,0x2
     5b0:	b40080e7          	jalr	-1216(ra) # 20ec <display_set_front_back_color>
     5b4:	02012503          	lw	a0,32(sp)
     5b8:	00090613          	mv	a2,s2
     5bc:	000c8593          	mv	a1,s9
     5c0:	00002097          	auipc	ra,0x2
     5c4:	df0080e7          	jalr	-528(ra) # 23b0 <printf>
     5c8:	001c8c93          	addi	s9,s9,1
     5cc:	02090913          	addi	s2,s2,32
     5d0:	f45ff06f          	j	514 <run_audio_player+0x19c>
     5d4:	00000593          	li	a1,0
     5d8:	0ff00513          	li	a0,255
     5dc:	fd1ff06f          	j	5ac <run_audio_player+0x234>
     5e0:	0087f913          	andi	s2,a5,8
     5e4:	02090263          	beqz	s2,608 <run_audio_player+0x290>
     5e8:	d48a2583          	lw	a1,-696(s4)
     5ec:	fff40513          	addi	a0,s0,-1
     5f0:	00b50533          	add	a0,a0,a1
     5f4:	00001097          	auipc	ra,0x1
     5f8:	77c080e7          	jalr	1916(ra) # 1d70 <__modsi3>
     5fc:	00050413          	mv	s0,a0
     600:	00300793          	li	a5,3
     604:	f7dff06f          	j	580 <run_audio_player+0x208>
     608:	0027f713          	andi	a4,a5,2
     60c:	54070863          	beqz	a4,b5c <run_audio_player+0x7e4>
     610:	002dc537          	lui	a0,0x2dc
     614:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     618:	00000097          	auipc	ra,0x0
     61c:	a04080e7          	jalr	-1532(ra) # 1c <pause>
     620:	00541793          	slli	a5,s0,0x5
     624:	00fb8bb3          	add	s7,s7,a5
     628:	02000613          	li	a2,32
     62c:	000b8593          	mv	a1,s7
     630:	02f00d13          	li	s10,47
     634:	04510513          	addi	a0,sp,69
     638:	05a10223          	sb	s10,68(sp)
     63c:	00006cb7          	lui	s9,0x6
     640:	00002097          	auipc	ra,0x2
     644:	800080e7          	jalr	-2048(ra) # 1e40 <strncpy>
     648:	960c8593          	addi	a1,s9,-1696 # 5960 <LEDS+0x9c>
     64c:	04410513          	addi	a0,sp,68
     650:	060102a3          	sb	zero,101(sp)
     654:	00005097          	auipc	ra,0x5
     658:	e44080e7          	jalr	-444(ra) # 5498 <fl_fopen>
     65c:	00a12823          	sw	a0,16(sp)
     660:	06051063          	bnez	a0,6c0 <run_audio_player+0x348>
     664:	00000097          	auipc	ra,0x0
     668:	9cc080e7          	jalr	-1588(ra) # 30 <fb_clear>
     66c:	02800593          	li	a1,40
     670:	00000513          	li	a0,0
     674:	00002097          	auipc	ra,0x2
     678:	a64080e7          	jalr	-1436(ra) # 20d8 <display_set_cursor>
     67c:	00000593          	li	a1,0
     680:	0ff00513          	li	a0,255
     684:	00002097          	auipc	ra,0x2
     688:	a68080e7          	jalr	-1432(ra) # 20ec <display_set_front_back_color>
     68c:	00006537          	lui	a0,0x6
     690:	000b8593          	mv	a1,s7
     694:	96450513          	addi	a0,a0,-1692 # 5964 <LEDS+0xa0>
     698:	00002097          	auipc	ra,0x2
     69c:	d18080e7          	jalr	-744(ra) # 23b0 <printf>
     6a0:	017d8537          	lui	a0,0x17d8
     6a4:	84050513          	addi	a0,a0,-1984 # 17d7840 <__stacktop+0x17c7840>
     6a8:	00000097          	auipc	ra,0x0
     6ac:	974080e7          	jalr	-1676(ra) # 1c <pause>
     6b0:	00000513          	li	a0,0
     6b4:	00000097          	auipc	ra,0x0
     6b8:	97c080e7          	jalr	-1668(ra) # 30 <fb_clear>
     6bc:	eddff06f          	j	598 <run_audio_player+0x220>
     6c0:	01f00613          	li	a2,31
     6c4:	000b8593          	mv	a1,s7
     6c8:	06910513          	addi	a0,sp,105
     6cc:	07a11423          	sh	s10,104(sp)
     6d0:	00001097          	auipc	ra,0x1
     6d4:	770080e7          	jalr	1904(ra) # 1e40 <strncpy>
     6d8:	000065b7          	lui	a1,0x6
     6dc:	97c58593          	addi	a1,a1,-1668 # 597c <LEDS+0xb8>
     6e0:	06810513          	addi	a0,sp,104
     6e4:	08010423          	sb	zero,136(sp)
     6e8:	00001097          	auipc	ra,0x1
     6ec:	77c080e7          	jalr	1916(ra) # 1e64 <strcat>
     6f0:	960c8593          	addi	a1,s9,-1696
     6f4:	06810513          	addi	a0,sp,104
     6f8:	00005097          	auipc	ra,0x5
     6fc:	da0080e7          	jalr	-608(ra) # 5498 <fl_fopen>
     700:	00050c93          	mv	s9,a0
     704:	14051063          	bnez	a0,844 <run_audio_player+0x4cc>
     708:	00000097          	auipc	ra,0x0
     70c:	928080e7          	jalr	-1752(ra) # 30 <fb_clear>
     710:	00000593          	li	a1,0
     714:	00000513          	li	a0,0
     718:	00002097          	auipc	ra,0x2
     71c:	9c0080e7          	jalr	-1600(ra) # 20d8 <display_set_cursor>
     720:	0ff00593          	li	a1,255
     724:	00000513          	li	a0,0
     728:	00002097          	auipc	ra,0x2
     72c:	9c4080e7          	jalr	-1596(ra) # 20ec <display_set_front_back_color>
     730:	00006537          	lui	a0,0x6
     734:	98450513          	addi	a0,a0,-1660 # 5984 <LEDS+0xc0>
     738:	00002097          	auipc	ra,0x2
     73c:	c78080e7          	jalr	-904(ra) # 23b0 <printf>
     740:	00000593          	li	a1,0
     744:	0ff00513          	li	a0,255
     748:	00002097          	auipc	ra,0x2
     74c:	9a4080e7          	jalr	-1628(ra) # 20ec <display_set_front_back_color>
     750:	00006537          	lui	a0,0x6
     754:	000b8593          	mv	a1,s7
     758:	9a050513          	addi	a0,a0,-1632 # 59a0 <LEDS+0xdc>
     75c:	00002097          	auipc	ra,0x2
     760:	c54080e7          	jalr	-940(ra) # 23b0 <printf>
     764:	06800593          	li	a1,104
     768:	00000513          	li	a0,0
     76c:	00002097          	auipc	ra,0x2
     770:	96c080e7          	jalr	-1684(ra) # 20d8 <display_set_cursor>
     774:	0ff00593          	li	a1,255
     778:	00000513          	li	a0,0
     77c:	00002097          	auipc	ra,0x2
     780:	970080e7          	jalr	-1680(ra) # 20ec <display_set_front_back_color>
     784:	00006cb7          	lui	s9,0x6
     788:	9acc8513          	addi	a0,s9,-1620 # 59ac <LEDS+0xe8>
     78c:	00002097          	auipc	ra,0x2
     790:	c24080e7          	jalr	-988(ra) # 23b0 <printf>
     794:	07400593          	li	a1,116
     798:	00000513          	li	a0,0
     79c:	00002097          	auipc	ra,0x2
     7a0:	93c080e7          	jalr	-1732(ra) # 20d8 <display_set_cursor>
     7a4:	00000593          	li	a1,0
     7a8:	0c800513          	li	a0,200
     7ac:	00002097          	auipc	ra,0x2
     7b0:	940080e7          	jalr	-1728(ra) # 20ec <display_set_front_back_color>
     7b4:	00006537          	lui	a0,0x6
     7b8:	9c850513          	addi	a0,a0,-1592 # 59c8 <LEDS+0x104>
     7bc:	00002097          	auipc	ra,0x2
     7c0:	bf4080e7          	jalr	-1036(ra) # 23b0 <printf>
     7c4:	000067b7          	lui	a5,0x6
     7c8:	00241713          	slli	a4,s0,0x2
     7cc:	f7878793          	addi	a5,a5,-136 # 5f78 <sd_sizes>
     7d0:	00e787b3          	add	a5,a5,a4
     7d4:	0007a503          	lw	a0,0(a5)
     7d8:	000025b7          	lui	a1,0x2
     7dc:	f4058593          	addi	a1,a1,-192 # 1f40 <oled_init_mode+0x90>
     7e0:	00001097          	auipc	ra,0x1
     7e4:	514080e7          	jalr	1300(ra) # 1cf4 <__udivsi3>
     7e8:	0009a703          	lw	a4,0(s3)
     7ec:	00a12a23          	sw	a0,20(sp)
     7f0:	0009a783          	lw	a5,0(s3)
     7f4:	fef70ee3          	beq	a4,a5,7f0 <run_audio_player+0x478>
     7f8:	00000b93          	li	s7,0
     7fc:	00000d13          	li	s10,0
     800:	10090c63          	beqz	s2,918 <run_audio_player+0x5a0>
     804:	0004a783          	lw	a5,0(s1)
     808:	0047f793          	andi	a5,a5,4
     80c:	0a078e63          	beqz	a5,8c8 <run_audio_player+0x550>
     810:	00000097          	auipc	ra,0x0
     814:	b18080e7          	jalr	-1256(ra) # 328 <clear_audio>
     818:	02412783          	lw	a5,36(sp)
     81c:	01012503          	lw	a0,16(sp)
     820:	0007a023          	sw	zero,0(a5)
     824:	00004097          	auipc	ra,0x4
     828:	594080e7          	jalr	1428(ra) # 4db8 <fl_fclose>
     82c:	0004a783          	lw	a5,0(s1)
     830:	0047f793          	andi	a5,a5,4
     834:	fe079ce3          	bnez	a5,82c <run_audio_player+0x4b4>
     838:	002dc537          	lui	a0,0x2dc
     83c:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     840:	e69ff06f          	j	6a8 <run_audio_player+0x330>
     844:	00002097          	auipc	ra,0x2
     848:	888080e7          	jalr	-1912(ra) # 20cc <display_framebuffer>
     84c:	00006737          	lui	a4,0x6
     850:	00a12a23          	sw	a0,20(sp)
     854:	00000d13          	li	s10,0
     858:	d7870d93          	addi	s11,a4,-648 # 5d78 <io_buf>
     85c:	00004bb7          	lui	s7,0x4
     860:	000c8693          	mv	a3,s9
     864:	20000613          	li	a2,512
     868:	00100593          	li	a1,1
     86c:	000d8513          	mv	a0,s11
     870:	00004097          	auipc	ra,0x4
     874:	624080e7          	jalr	1572(ra) # 4e94 <fl_fread>
     878:	00a04a63          	bgtz	a0,88c <run_audio_player+0x514>
     87c:	000c8513          	mv	a0,s9
     880:	00004097          	auipc	ra,0x4
     884:	538080e7          	jalr	1336(ra) # 4db8 <fl_fclose>
     888:	eddff06f          	j	764 <run_audio_player+0x3ec>
     88c:	000d0793          	mv	a5,s10
     890:	000d8693          	mv	a3,s11
     894:	01a50533          	add	a0,a0,s10
     898:	01412703          	lw	a4,20(sp)
     89c:	0006c583          	lbu	a1,0(a3)
     8a0:	00f70633          	add	a2,a4,a5
     8a4:	00b60023          	sb	a1,0(a2)
     8a8:	00178793          	addi	a5,a5,1
     8ac:	00a79863          	bne	a5,a0,8bc <run_audio_player+0x544>
     8b0:	00050d13          	mv	s10,a0
     8b4:	fb7546e3          	blt	a0,s7,860 <run_audio_player+0x4e8>
     8b8:	fc5ff06f          	j	87c <run_audio_player+0x504>
     8bc:	00168693          	addi	a3,a3,1
     8c0:	fd779ce3          	bne	a5,s7,898 <run_audio_player+0x520>
     8c4:	fedff06f          	j	8b0 <run_audio_player+0x538>
     8c8:	0004a783          	lw	a5,0(s1)
     8cc:	0027f793          	andi	a5,a5,2
     8d0:	f2078ae3          	beqz	a5,804 <run_audio_player+0x48c>
     8d4:	06800593          	li	a1,104
     8d8:	00000513          	li	a0,0
     8dc:	00001097          	auipc	ra,0x1
     8e0:	7fc080e7          	jalr	2044(ra) # 20d8 <display_set_cursor>
     8e4:	00000513          	li	a0,0
     8e8:	0ff00593          	li	a1,255
     8ec:	00002097          	auipc	ra,0x2
     8f0:	800080e7          	jalr	-2048(ra) # 20ec <display_set_front_back_color>
     8f4:	9acc8513          	addi	a0,s9,-1620
     8f8:	00002097          	auipc	ra,0x2
     8fc:	ab8080e7          	jalr	-1352(ra) # 23b0 <printf>
     900:	0004a903          	lw	s2,0(s1)
     904:	00297913          	andi	s2,s2,2
     908:	fe091ce3          	bnez	s2,900 <run_audio_player+0x588>
     90c:	0009a703          	lw	a4,0(s3)
     910:	0009a783          	lw	a5,0(s3)
     914:	fef70ee3          	beq	a4,a5,910 <run_audio_player+0x598>
     918:	01012683          	lw	a3,16(sp)
     91c:	00006837          	lui	a6,0x6
     920:	20000613          	li	a2,512
     924:	00100593          	li	a1,1
     928:	d7880513          	addi	a0,a6,-648 # 5d78 <io_buf>
     92c:	00004097          	auipc	ra,0x4
     930:	568080e7          	jalr	1384(ra) # 4e94 <fl_fread>
     934:	00050d93          	mv	s11,a0
     938:	eca05ce3          	blez	a0,810 <run_audio_player+0x498>
     93c:	0009a303          	lw	t1,0(s3)
     940:	00006837          	lui	a6,0x6
     944:	00ad0d33          	add	s10,s10,a0
     948:	00000793          	li	a5,0
     94c:	00000713          	li	a4,0
     950:	d7880813          	addi	a6,a6,-648 # 5d78 <io_buf>
     954:	08000513          	li	a0,128
     958:	20000593          	li	a1,512
     95c:	00000613          	li	a2,0
     960:	01b75663          	bge	a4,s11,96c <run_audio_player+0x5f4>
     964:	010706b3          	add	a3,a4,a6
     968:	0006c603          	lbu	a2,0(a3)
     96c:	006706b3          	add	a3,a4,t1
     970:	00c68023          	sb	a2,0(a3)
     974:	f8060693          	addi	a3,a2,-128
     978:	0006d463          	bgez	a3,980 <run_audio_player+0x608>
     97c:	40c506b3          	sub	a3,a0,a2
     980:	00d7d463          	bge	a5,a3,988 <run_audio_player+0x610>
     984:	00068793          	mv	a5,a3
     988:	00170713          	addi	a4,a4,1
     98c:	fcb718e3          	bne	a4,a1,95c <run_audio_player+0x5e4>
     990:	00878793          	addi	a5,a5,8
     994:	4047d793          	srai	a5,a5,0x4
     998:	00800713          	li	a4,8
     99c:	12f74a63          	blt	a4,a5,ad0 <run_audio_player+0x758>
     9a0:	00078863          	beqz	a5,9b0 <run_audio_player+0x638>
     9a4:	00100713          	li	a4,1
     9a8:	00f717b3          	sll	a5,a4,a5
     9ac:	fff78793          	addi	a5,a5,-1
     9b0:	00006737          	lui	a4,0x6
     9b4:	8c472703          	lw	a4,-1852(a4) # 58c4 <LEDS>
     9b8:	001b8b93          	addi	s7,s7,1 # 4001 <_open_file+0x101>
     9bc:	00f72023          	sw	a5,0(a4)
     9c0:	00e12e23          	sw	a4,28(sp)
     9c4:	003bf793          	andi	a5,s7,3
     9c8:	0e079c63          	bnez	a5,ac0 <run_audio_player+0x748>
     9cc:	000025b7          	lui	a1,0x2
     9d0:	f4058593          	addi	a1,a1,-192 # 1f40 <oled_init_mode+0x90>
     9d4:	000d0513          	mv	a0,s10
     9d8:	02612e23          	sw	t1,60(sp)
     9dc:	00001097          	auipc	ra,0x1
     9e0:	318080e7          	jalr	792(ra) # 1cf4 <__udivsi3>
     9e4:	00a12c23          	sw	a0,24(sp)
     9e8:	06800593          	li	a1,104
     9ec:	05000513          	li	a0,80
     9f0:	00001097          	auipc	ra,0x1
     9f4:	6e8080e7          	jalr	1768(ra) # 20d8 <display_set_cursor>
     9f8:	0ff00593          	li	a1,255
     9fc:	00000513          	li	a0,0
     a00:	00001097          	auipc	ra,0x1
     a04:	6ec080e7          	jalr	1772(ra) # 20ec <display_set_front_back_color>
     a08:	01412503          	lw	a0,20(sp)
     a0c:	00a00593          	li	a1,10
     a10:	00001097          	auipc	ra,0x1
     a14:	360080e7          	jalr	864(ra) # 1d70 <__modsi3>
     a18:	02a12c23          	sw	a0,56(sp)
     a1c:	01412503          	lw	a0,20(sp)
     a20:	03c00593          	li	a1,60
     a24:	00001097          	auipc	ra,0x1
     a28:	34c080e7          	jalr	844(ra) # 1d70 <__modsi3>
     a2c:	00a00593          	li	a1,10
     a30:	00001097          	auipc	ra,0x1
     a34:	2bc080e7          	jalr	700(ra) # 1cec <__divsi3>
     a38:	02a12a23          	sw	a0,52(sp)
     a3c:	01412503          	lw	a0,20(sp)
     a40:	03c00593          	li	a1,60
     a44:	00001097          	auipc	ra,0x1
     a48:	2a8080e7          	jalr	680(ra) # 1cec <__divsi3>
     a4c:	02a12823          	sw	a0,48(sp)
     a50:	01812503          	lw	a0,24(sp)
     a54:	00a00593          	li	a1,10
     a58:	00001097          	auipc	ra,0x1
     a5c:	318080e7          	jalr	792(ra) # 1d70 <__modsi3>
     a60:	02a12623          	sw	a0,44(sp)
     a64:	01812503          	lw	a0,24(sp)
     a68:	03c00593          	li	a1,60
     a6c:	00001097          	auipc	ra,0x1
     a70:	304080e7          	jalr	772(ra) # 1d70 <__modsi3>
     a74:	00a00593          	li	a1,10
     a78:	00001097          	auipc	ra,0x1
     a7c:	274080e7          	jalr	628(ra) # 1cec <__divsi3>
     a80:	02a12423          	sw	a0,40(sp)
     a84:	01812503          	lw	a0,24(sp)
     a88:	03c00593          	li	a1,60
     a8c:	00001097          	auipc	ra,0x1
     a90:	260080e7          	jalr	608(ra) # 1cec <__divsi3>
     a94:	03812803          	lw	a6,56(sp)
     a98:	03412783          	lw	a5,52(sp)
     a9c:	03012703          	lw	a4,48(sp)
     aa0:	02c12683          	lw	a3,44(sp)
     aa4:	02812603          	lw	a2,40(sp)
     aa8:	00050593          	mv	a1,a0
     aac:	00006537          	lui	a0,0x6
     ab0:	9e450513          	addi	a0,a0,-1564 # 59e4 <LEDS+0x120>
     ab4:	00002097          	auipc	ra,0x2
     ab8:	8fc080e7          	jalr	-1796(ra) # 23b0 <printf>
     abc:	03c12303          	lw	t1,60(sp)
     ac0:	0009a783          	lw	a5,0(s3)
     ac4:	00f30a63          	beq	t1,a5,ad8 <run_audio_player+0x760>
     ac8:	00000793          	li	a5,0
     acc:	0740006f          	j	b40 <run_audio_player+0x7c8>
     ad0:	00070793          	mv	a5,a4
     ad4:	ed1ff06f          	j	9a4 <run_audio_player+0x62c>
     ad8:	0004a783          	lw	a5,0(s1)
     adc:	0047f793          	andi	a5,a5,4
     ae0:	06079a63          	bnez	a5,b54 <run_audio_player+0x7dc>
     ae4:	0004a783          	lw	a5,0(s1)
     ae8:	0027f793          	andi	a5,a5,2
     aec:	fc078ae3          	beqz	a5,ac0 <run_audio_player+0x748>
     af0:	00000097          	auipc	ra,0x0
     af4:	838080e7          	jalr	-1992(ra) # 328 <clear_audio>
     af8:	01c12783          	lw	a5,28(sp)
     afc:	06800593          	li	a1,104
     b00:	00000513          	li	a0,0
     b04:	0007a023          	sw	zero,0(a5)
     b08:	00001097          	auipc	ra,0x1
     b0c:	5d0080e7          	jalr	1488(ra) # 20d8 <display_set_cursor>
     b10:	00000513          	li	a0,0
     b14:	0ff00593          	li	a1,255
     b18:	00001097          	auipc	ra,0x1
     b1c:	5d4080e7          	jalr	1492(ra) # 20ec <display_set_front_back_color>
     b20:	00006537          	lui	a0,0x6
     b24:	9f450513          	addi	a0,a0,-1548 # 59f4 <LEDS+0x130>
     b28:	00002097          	auipc	ra,0x2
     b2c:	888080e7          	jalr	-1912(ra) # 23b0 <printf>
     b30:	0004a783          	lw	a5,0(s1)
     b34:	0027f793          	andi	a5,a5,2
     b38:	fe079ce3          	bnez	a5,b30 <run_audio_player+0x7b8>
     b3c:	000b0913          	mv	s2,s6
     b40:	200da893          	slti	a7,s11,512
     b44:	cc0896e3          	bnez	a7,810 <run_audio_player+0x498>
     b48:	0017f793          	andi	a5,a5,1
     b4c:	ca078ae3          	beqz	a5,800 <run_audio_player+0x488>
     b50:	cc1ff06f          	j	810 <run_audio_player+0x498>
     b54:	000b0793          	mv	a5,s6
     b58:	fe9ff06f          	j	b40 <run_audio_player+0x7c8>
     b5c:	0047f793          	andi	a5,a5,4
     b60:	a2078ce3          	beqz	a5,598 <run_audio_player+0x220>
     b64:	00c12703          	lw	a4,12(sp)
     b68:	00100793          	li	a5,1
     b6c:	00f72023          	sw	a5,0(a4)
     b70:	8d9ff06f          	j	448 <run_audio_player+0xd0>
     b74:	0cc12083          	lw	ra,204(sp)
     b78:	0c812403          	lw	s0,200(sp)
     b7c:	0c412483          	lw	s1,196(sp)
     b80:	0c012903          	lw	s2,192(sp)
     b84:	0bc12983          	lw	s3,188(sp)
     b88:	0b812a03          	lw	s4,184(sp)
     b8c:	0b412a83          	lw	s5,180(sp)
     b90:	0b012b03          	lw	s6,176(sp)
     b94:	0ac12b83          	lw	s7,172(sp)
     b98:	0a812c03          	lw	s8,168(sp)
     b9c:	0a412c83          	lw	s9,164(sp)
     ba0:	0a012d03          	lw	s10,160(sp)
     ba4:	09c12d83          	lw	s11,156(sp)
     ba8:	0d010113          	addi	sp,sp,208
     bac:	00008067          	ret

00000bb0 <run_menu>:
     bb0:	fc010113          	addi	sp,sp,-64
     bb4:	00000513          	li	a0,0
     bb8:	02812c23          	sw	s0,56(sp)
     bbc:	02912a23          	sw	s1,52(sp)
     bc0:	03212823          	sw	s2,48(sp)
     bc4:	03612023          	sw	s6,32(sp)
     bc8:	01712e23          	sw	s7,28(sp)
     bcc:	01812c23          	sw	s8,24(sp)
     bd0:	01912a23          	sw	s9,20(sp)
     bd4:	01a12823          	sw	s10,16(sp)
     bd8:	01b12623          	sw	s11,12(sp)
     bdc:	02112e23          	sw	ra,60(sp)
     be0:	03312623          	sw	s3,44(sp)
     be4:	03412423          	sw	s4,40(sp)
     be8:	03512223          	sw	s5,36(sp)
     bec:	fffff097          	auipc	ra,0xfffff
     bf0:	444080e7          	jalr	1092(ra) # 30 <fb_clear>
     bf4:	000067b7          	lui	a5,0x6
     bf8:	8c47a783          	lw	a5,-1852(a5) # 58c4 <LEDS>
     bfc:	00000913          	li	s2,0
     c00:	00000413          	li	s0,0
     c04:	0007a023          	sw	zero,0(a5)
     c08:	000067b7          	lui	a5,0x6
     c0c:	a1078c13          	addi	s8,a5,-1520 # 5a10 <LEDS+0x14c>
     c10:	000067b7          	lui	a5,0x6
     c14:	93c78b93          	addi	s7,a5,-1732 # 593c <LEDS+0x78>
     c18:	000067b7          	lui	a5,0x6
     c1c:	a2c78c93          	addi	s9,a5,-1492 # 5a2c <LEDS+0x168>
     c20:	000067b7          	lui	a5,0x6
     c24:	a4078d13          	addi	s10,a5,-1472 # 5a40 <LEDS+0x17c>
     c28:	000067b7          	lui	a5,0x6
     c2c:	a5478d93          	addi	s11,a5,-1452 # 5a54 <LEDS+0x190>
     c30:	000067b7          	lui	a5,0x6
     c34:	8b47ab03          	lw	s6,-1868(a5) # 58b4 <BUTTONS>
     c38:	000067b7          	lui	a5,0x6
     c3c:	8b07a483          	lw	s1,-1872(a5) # 58b0 <SNDGEN>
     c40:	00000593          	li	a1,0
     c44:	00000513          	li	a0,0
     c48:	00001097          	auipc	ra,0x1
     c4c:	490080e7          	jalr	1168(ra) # 20d8 <display_set_cursor>
     c50:	0ff97593          	zext.b	a1,s2
     c54:	07f58513          	addi	a0,a1,127
     c58:	0ff57513          	zext.b	a0,a0
     c5c:	00001097          	auipc	ra,0x1
     c60:	490080e7          	jalr	1168(ra) # 20ec <display_set_front_back_color>
     c64:	000c0513          	mv	a0,s8
     c68:	00006a37          	lui	s4,0x6
     c6c:	00001097          	auipc	ra,0x1
     c70:	744080e7          	jalr	1860(ra) # 23b0 <printf>
     c74:	d34a0a13          	addi	s4,s4,-716 # 5d34 <menu_items>
     c78:	00000993          	li	s3,0
     c7c:	00400a93          	li	s5,4
     c80:	0d341c63          	bne	s0,s3,d58 <run_menu+0x1a8>
     c84:	0ff00593          	li	a1,255
     c88:	00000513          	li	a0,0
     c8c:	00001097          	auipc	ra,0x1
     c90:	460080e7          	jalr	1120(ra) # 20ec <display_set_front_back_color>
     c94:	000a2603          	lw	a2,0(s4)
     c98:	00098593          	mv	a1,s3
     c9c:	000b8513          	mv	a0,s7
     ca0:	00198993          	addi	s3,s3,1
     ca4:	00001097          	auipc	ra,0x1
     ca8:	70c080e7          	jalr	1804(ra) # 23b0 <printf>
     cac:	004a0a13          	addi	s4,s4,4
     cb0:	fd5998e3          	bne	s3,s5,c80 <run_menu+0xd0>
     cb4:	06800593          	li	a1,104
     cb8:	00000513          	li	a0,0
     cbc:	00001097          	auipc	ra,0x1
     cc0:	41c080e7          	jalr	1052(ra) # 20d8 <display_set_cursor>
     cc4:	00000593          	li	a1,0
     cc8:	0b400513          	li	a0,180
     ccc:	00001097          	auipc	ra,0x1
     cd0:	420080e7          	jalr	1056(ra) # 20ec <display_set_front_back_color>
     cd4:	000c8513          	mv	a0,s9
     cd8:	00001097          	auipc	ra,0x1
     cdc:	6d8080e7          	jalr	1752(ra) # 23b0 <printf>
     ce0:	000d0513          	mv	a0,s10
     ce4:	00001097          	auipc	ra,0x1
     ce8:	6cc080e7          	jalr	1740(ra) # 23b0 <printf>
     cec:	000d8513          	mv	a0,s11
     cf0:	00001097          	auipc	ra,0x1
     cf4:	6c0080e7          	jalr	1728(ra) # 23b0 <printf>
     cf8:	0016e537          	lui	a0,0x16e
     cfc:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
     d00:	fffff097          	auipc	ra,0xfffff
     d04:	31c080e7          	jalr	796(ra) # 1c <pause>
     d08:	000b2783          	lw	a5,0(s6)
     d0c:	0107f713          	andi	a4,a5,16
     d10:	04070a63          	beqz	a4,d64 <run_menu+0x1b4>
     d14:	800007b7          	lui	a5,0x80000
     d18:	00140513          	addi	a0,s0,1
     d1c:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
     d20:	00f57533          	and	a0,a0,a5
     d24:	00055863          	bgez	a0,d34 <run_menu+0x184>
     d28:	fff50513          	addi	a0,a0,-1
     d2c:	ffc56513          	ori	a0,a0,-4
     d30:	00150513          	addi	a0,a0,1
     d34:	00050413          	mv	s0,a0
     d38:	00100793          	li	a5,1
     d3c:	002dc537          	lui	a0,0x2dc
     d40:	00f4a023          	sw	a5,0(s1)
     d44:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     d48:	fffff097          	auipc	ra,0xfffff
     d4c:	2d4080e7          	jalr	724(ra) # 1c <pause>
     d50:	00790913          	addi	s2,s2,7
     d54:	eedff06f          	j	c40 <run_menu+0x90>
     d58:	00000593          	li	a1,0
     d5c:	0ff00513          	li	a0,255
     d60:	f2dff06f          	j	c8c <run_menu+0xdc>
     d64:	0087f713          	andi	a4,a5,8
     d68:	02070863          	beqz	a4,d98 <run_menu+0x1e8>
     d6c:	800007b7          	lui	a5,0x80000
     d70:	00340513          	addi	a0,s0,3
     d74:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
     d78:	00f57533          	and	a0,a0,a5
     d7c:	00055863          	bgez	a0,d8c <run_menu+0x1dc>
     d80:	fff50513          	addi	a0,a0,-1
     d84:	ffc56513          	ori	a0,a0,-4
     d88:	00150513          	addi	a0,a0,1
     d8c:	00050413          	mv	s0,a0
     d90:	00300793          	li	a5,3
     d94:	fa9ff06f          	j	d3c <run_menu+0x18c>
     d98:	0027f793          	andi	a5,a5,2
     d9c:	fa078ae3          	beqz	a5,d50 <run_menu+0x1a0>
     da0:	00200793          	li	a5,2
     da4:	003d1537          	lui	a0,0x3d1
     da8:	00f4a023          	sw	a5,0(s1)
     dac:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     db0:	fffff097          	auipc	ra,0xfffff
     db4:	26c080e7          	jalr	620(ra) # 1c <pause>
     db8:	03c12083          	lw	ra,60(sp)
     dbc:	00040513          	mv	a0,s0
     dc0:	03812403          	lw	s0,56(sp)
     dc4:	03412483          	lw	s1,52(sp)
     dc8:	03012903          	lw	s2,48(sp)
     dcc:	02c12983          	lw	s3,44(sp)
     dd0:	02812a03          	lw	s4,40(sp)
     dd4:	02412a83          	lw	s5,36(sp)
     dd8:	02012b03          	lw	s6,32(sp)
     ddc:	01c12b83          	lw	s7,28(sp)
     de0:	01812c03          	lw	s8,24(sp)
     de4:	01412c83          	lw	s9,20(sp)
     de8:	01012d03          	lw	s10,16(sp)
     dec:	00c12d83          	lw	s11,12(sp)
     df0:	04010113          	addi	sp,sp,64
     df4:	00008067          	ret

00000df8 <run_dvd_game>:
     df8:	fb010113          	addi	sp,sp,-80
     dfc:	04112623          	sw	ra,76(sp)
     e00:	03412c23          	sw	s4,56(sp)
     e04:	04812423          	sw	s0,72(sp)
     e08:	04912223          	sw	s1,68(sp)
     e0c:	05212023          	sw	s2,64(sp)
     e10:	03312e23          	sw	s3,60(sp)
     e14:	03512a23          	sw	s5,52(sp)
     e18:	03612823          	sw	s6,48(sp)
     e1c:	03712623          	sw	s7,44(sp)
     e20:	03812423          	sw	s8,40(sp)
     e24:	03912223          	sw	s9,36(sp)
     e28:	03a12023          	sw	s10,32(sp)
     e2c:	01b12e23          	sw	s11,28(sp)
     e30:	00a12623          	sw	a0,12(sp)
     e34:	00001097          	auipc	ra,0x1
     e38:	298080e7          	jalr	664(ra) # 20cc <display_framebuffer>
     e3c:	00050a13          	mv	s4,a0
     e40:	00000593          	li	a1,0
     e44:	0ff00513          	li	a0,255
     e48:	00001097          	auipc	ra,0x1
     e4c:	2a4080e7          	jalr	676(ra) # 20ec <display_set_front_back_color>
     e50:	000046b7          	lui	a3,0x4
     e54:	00000793          	li	a5,0
     e58:	00da06b3          	add	a3,s4,a3
     e5c:	08000513          	li	a0,128
     e60:	00fa0733          	add	a4,s4,a5
     e64:	00078593          	mv	a1,a5
     e68:	00f68633          	add	a2,a3,a5
     e6c:	00b70023          	sb	a1,0(a4)
     e70:	08070713          	addi	a4,a4,128
     e74:	fec71ce3          	bne	a4,a2,e6c <run_dvd_game+0x74>
     e78:	00178793          	addi	a5,a5,1
     e7c:	fea792e3          	bne	a5,a0,e60 <run_dvd_game+0x68>
     e80:	000067b7          	lui	a5,0x6
     e84:	8c47a783          	lw	a5,-1852(a5) # 58c4 <LEDS>
     e88:	00200913          	li	s2,2
     e8c:	00000a93          	li	s5,0
     e90:	00078c93          	mv	s9,a5
     e94:	0007a023          	sw	zero,0(a5)
     e98:	000067b7          	lui	a5,0x6
     e9c:	a6878d93          	addi	s11,a5,-1432 # 5a68 <LEDS+0x1a4>
     ea0:	000067b7          	lui	a5,0x6
     ea4:	a7c78793          	addi	a5,a5,-1412 # 5a7c <LEDS+0x1b8>
     ea8:	00f12423          	sw	a5,8(sp)
     eac:	000067b7          	lui	a5,0x6
     eb0:	8b47ad03          	lw	s10,-1868(a5) # 58b4 <BUTTONS>
     eb4:	000067b7          	lui	a5,0x6
     eb8:	8b07ab03          	lw	s6,-1872(a5) # 58b0 <SNDGEN>
     ebc:	00800413          	li	s0,8
     ec0:	00000493          	li	s1,0
     ec4:	00090993          	mv	s3,s2
     ec8:	04300b93          	li	s7,67
     ecc:	00100c13          	li	s8,1
     ed0:	00000593          	li	a1,0
     ed4:	00000513          	li	a0,0
     ed8:	00001097          	auipc	ra,0x1
     edc:	200080e7          	jalr	512(ra) # 20d8 <display_set_cursor>
     ee0:	000a8593          	mv	a1,s5
     ee4:	000d8513          	mv	a0,s11
     ee8:	00001097          	auipc	ra,0x1
     eec:	4c8080e7          	jalr	1224(ra) # 23b0 <printf>
     ef0:	00040593          	mv	a1,s0
     ef4:	00048513          	mv	a0,s1
     ef8:	00001097          	auipc	ra,0x1
     efc:	1e0080e7          	jalr	480(ra) # 20d8 <display_set_cursor>
     f00:	00812503          	lw	a0,8(sp)
     f04:	00001097          	auipc	ra,0x1
     f08:	4ac080e7          	jalr	1196(ra) # 23b0 <printf>
     f0c:	00c12503          	lw	a0,12(sp)
     f10:	fffff097          	auipc	ra,0xfffff
     f14:	10c080e7          	jalr	268(ra) # 1c <pause>
     f18:	000d2783          	lw	a5,0(s10)
     f1c:	0047f793          	andi	a5,a5,4
     f20:	06079c63          	bnez	a5,f98 <run_dvd_game+0x1a0>
     f24:	00840893          	addi	a7,s0,8
     f28:	00040713          	mv	a4,s0
     f2c:	03c48813          	addi	a6,s1,60
     f30:	00048693          	mv	a3,s1
     f34:	00ea0533          	add	a0,s4,a4
     f38:	00070593          	mv	a1,a4
     f3c:	00769613          	slli	a2,a3,0x7
     f40:	00a60633          	add	a2,a2,a0
     f44:	00b60023          	sb	a1,0(a2)
     f48:	00168693          	addi	a3,a3,1 # 4001 <_open_file+0x101>
     f4c:	fed818e3          	bne	a6,a3,f3c <run_dvd_game+0x144>
     f50:	00170713          	addi	a4,a4,1
     f54:	fd171ee3          	bne	a4,a7,f30 <run_dvd_game+0x138>
     f58:	013484b3          	add	s1,s1,s3
     f5c:	089bda63          	bge	s7,s1,ff0 <run_dvd_game+0x1f8>
     f60:	413009b3          	neg	s3,s3
     f64:	00100793          	li	a5,1
     f68:	04400493          	li	s1,68
     f6c:	01240433          	add	s0,s0,s2
     f70:	07700713          	li	a4,119
     f74:	08875863          	bge	a4,s0,1004 <run_dvd_game+0x20c>
     f78:	41200933          	neg	s2,s2
     f7c:	07800413          	li	s0,120
     f80:	08078c63          	beqz	a5,1018 <run_dvd_game+0x220>
     f84:	001a8a93          	addi	s5,s5,1
     f88:	015ca023          	sw	s5,0(s9)
     f8c:	00200793          	li	a5,2
     f90:	00fb2023          	sw	a5,0(s6)
     f94:	f3dff06f          	j	ed0 <run_dvd_game+0xd8>
     f98:	000067b7          	lui	a5,0x6
     f9c:	8b07a783          	lw	a5,-1872(a5) # 58b0 <SNDGEN>
     fa0:	04812403          	lw	s0,72(sp)
     fa4:	04c12083          	lw	ra,76(sp)
     fa8:	04412483          	lw	s1,68(sp)
     fac:	04012903          	lw	s2,64(sp)
     fb0:	03c12983          	lw	s3,60(sp)
     fb4:	03812a03          	lw	s4,56(sp)
     fb8:	03412a83          	lw	s5,52(sp)
     fbc:	03012b03          	lw	s6,48(sp)
     fc0:	02c12b83          	lw	s7,44(sp)
     fc4:	02812c03          	lw	s8,40(sp)
     fc8:	02412c83          	lw	s9,36(sp)
     fcc:	02012d03          	lw	s10,32(sp)
     fd0:	01c12d83          	lw	s11,28(sp)
     fd4:	00100713          	li	a4,1
     fd8:	00e7a023          	sw	a4,0(a5)
     fdc:	003d1537          	lui	a0,0x3d1
     fe0:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     fe4:	05010113          	addi	sp,sp,80
     fe8:	fffff317          	auipc	t1,0xfffff
     fec:	03430067          	jr	52(t1) # 1c <pause>
     ff0:	f6904ee3          	bgtz	s1,f6c <run_dvd_game+0x174>
     ff4:	413009b3          	neg	s3,s3
     ff8:	00000493          	li	s1,0
     ffc:	00100793          	li	a5,1
    1000:	f6dff06f          	j	f6c <run_dvd_game+0x174>
    1004:	00800713          	li	a4,8
    1008:	00874c63          	blt	a4,s0,1020 <run_dvd_game+0x228>
    100c:	41200933          	neg	s2,s2
    1010:	00070413          	mv	s0,a4
    1014:	f6dff06f          	j	f80 <run_dvd_game+0x188>
    1018:	00300793          	li	a5,3
    101c:	f75ff06f          	j	f90 <run_dvd_game+0x198>
    1020:	ea0788e3          	beqz	a5,ed0 <run_dvd_game+0xd8>
    1024:	018b2023          	sw	s8,0(s6)
    1028:	ea9ff06f          	j	ed0 <run_dvd_game+0xd8>

0000102c <main>:
    102c:	000027b7          	lui	a5,0x2
    1030:	fe010113          	addi	sp,sp,-32
    1034:	10078793          	addi	a5,a5,256 # 2100 <display_putchar>
    1038:	00006737          	lui	a4,0x6
    103c:	d4f72e23          	sw	a5,-676(a4) # 5d5c <f_putchar>
    1040:	00112e23          	sw	ra,28(sp)
    1044:	00812c23          	sw	s0,24(sp)
    1048:	00912a23          	sw	s1,20(sp)
    104c:	01212823          	sw	s2,16(sp)
    1050:	01312623          	sw	s3,12(sp)
    1054:	00001097          	auipc	ra,0x1
    1058:	f58080e7          	jalr	-168(ra) # 1fac <oled_init>
    105c:	00001097          	auipc	ra,0x1
    1060:	f5c080e7          	jalr	-164(ra) # 1fb8 <oled_fullscreen>
    1064:	00000513          	li	a0,0
    1068:	00001097          	auipc	ra,0x1
    106c:	fe8080e7          	jalr	-24(ra) # 2050 <oled_clear>
    1070:	fffff097          	auipc	ra,0xfffff
    1074:	2b8080e7          	jalr	696(ra) # 328 <clear_audio>
    1078:	000067b7          	lui	a5,0x6
    107c:	8b07a983          	lw	s3,-1872(a5) # 58b0 <SNDGEN>
    1080:	00100493          	li	s1,1
    1084:	00200413          	li	s0,2
    1088:	00300913          	li	s2,3
    108c:	00000097          	auipc	ra,0x0
    1090:	b24080e7          	jalr	-1244(ra) # bb0 <run_menu>
    1094:	00051863          	bnez	a0,10a4 <main+0x78>
    1098:	fffff097          	auipc	ra,0xfffff
    109c:	2e0080e7          	jalr	736(ra) # 378 <run_audio_player>
    10a0:	fedff06f          	j	108c <main+0x60>
    10a4:	00951c63          	bne	a0,s1,10bc <main+0x90>
    10a8:	0007a537          	lui	a0,0x7a
    10ac:	12050513          	addi	a0,a0,288 # 7a120 <__stacktop+0x6a120>
    10b0:	00000097          	auipc	ra,0x0
    10b4:	d48080e7          	jalr	-696(ra) # df8 <run_dvd_game>
    10b8:	fd5ff06f          	j	108c <main+0x60>
    10bc:	00851863          	bne	a0,s0,10cc <main+0xa0>
    10c0:	00031537          	lui	a0,0x31
    10c4:	d4050513          	addi	a0,a0,-704 # 30d40 <__stacktop+0x20d40>
    10c8:	fe9ff06f          	j	10b0 <main+0x84>
    10cc:	fd2510e3          	bne	a0,s2,108c <main+0x60>
    10d0:	007a1537          	lui	a0,0x7a1
    10d4:	0089a023          	sw	s0,0(s3)
    10d8:	20050513          	addi	a0,a0,512 # 7a1200 <__stacktop+0x791200>
    10dc:	fffff097          	auipc	ra,0xfffff
    10e0:	f40080e7          	jalr	-192(ra) # 1c <pause>
    10e4:	fa9ff06f          	j	108c <main+0x60>

000010e8 <sdcard_ponder>:
    10e8:	fe010113          	addi	sp,sp,-32
    10ec:	00112e23          	sw	ra,28(sp)
    10f0:	00812c23          	sw	s0,24(sp)
    10f4:	02010413          	addi	s0,sp,32
    10f8:	fe042623          	sw	zero,-20(s0)
    10fc:	fe042423          	sw	zero,-24(s0)
    1100:	0380006f          	j	1138 <sdcard_ponder+0x50>
    1104:	000067b7          	lui	a5,0x6
    1108:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    110c:	fec42703          	lw	a4,-20(s0)
    1110:	00676713          	ori	a4,a4,6
    1114:	00e7a023          	sw	a4,0(a5)
    1118:	00100713          	li	a4,1
    111c:	fec42783          	lw	a5,-20(s0)
    1120:	40f707b3          	sub	a5,a4,a5
    1124:	fef42623          	sw	a5,-20(s0)
    1128:	00000013          	nop
    112c:	fe842783          	lw	a5,-24(s0)
    1130:	00178793          	addi	a5,a5,1
    1134:	fef42423          	sw	a5,-24(s0)
    1138:	fe842703          	lw	a4,-24(s0)
    113c:	00f00793          	li	a5,15
    1140:	fce7d2e3          	bge	a5,a4,1104 <sdcard_ponder+0x1c>
    1144:	00000013          	nop
    1148:	00000013          	nop
    114c:	01c12083          	lw	ra,28(sp)
    1150:	01812403          	lw	s0,24(sp)
    1154:	02010113          	addi	sp,sp,32
    1158:	00008067          	ret

0000115c <sdcard_send>:
    115c:	fd010113          	addi	sp,sp,-48
    1160:	02112623          	sw	ra,44(sp)
    1164:	02812423          	sw	s0,40(sp)
    1168:	03010413          	addi	s0,sp,48
    116c:	fca42e23          	sw	a0,-36(s0)
    1170:	fe042623          	sw	zero,-20(s0)
    1174:	fe042423          	sw	zero,-24(s0)
    1178:	fdc42783          	lw	a5,-36(s0)
    117c:	fef42223          	sw	a5,-28(s0)
    1180:	fe442783          	lw	a5,-28(s0)
    1184:	4077d793          	srai	a5,a5,0x7
    1188:	0017f793          	andi	a5,a5,1
    118c:	fef42423          	sw	a5,-24(s0)
    1190:	fec42783          	lw	a5,-20(s0)
    1194:	fe442703          	lw	a4,-28(s0)
    1198:	00f717b3          	sll	a5,a4,a5
    119c:	fef42223          	sw	a5,-28(s0)
    11a0:	fe842783          	lw	a5,-24(s0)
    11a4:	00179693          	slli	a3,a5,0x1
    11a8:	000067b7          	lui	a5,0x6
    11ac:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    11b0:	fec42703          	lw	a4,-20(s0)
    11b4:	00e6e733          	or	a4,a3,a4
    11b8:	00e7a023          	sw	a4,0(a5)
    11bc:	00100713          	li	a4,1
    11c0:	fec42783          	lw	a5,-20(s0)
    11c4:	40f707b3          	sub	a5,a4,a5
    11c8:	fef42623          	sw	a5,-20(s0)
    11cc:	fe442783          	lw	a5,-28(s0)
    11d0:	4077d793          	srai	a5,a5,0x7
    11d4:	0017f793          	andi	a5,a5,1
    11d8:	fef42423          	sw	a5,-24(s0)
    11dc:	fec42783          	lw	a5,-20(s0)
    11e0:	fe442703          	lw	a4,-28(s0)
    11e4:	00f717b3          	sll	a5,a4,a5
    11e8:	fef42223          	sw	a5,-28(s0)
    11ec:	fe842783          	lw	a5,-24(s0)
    11f0:	00179693          	slli	a3,a5,0x1
    11f4:	000067b7          	lui	a5,0x6
    11f8:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    11fc:	fec42703          	lw	a4,-20(s0)
    1200:	00e6e733          	or	a4,a3,a4
    1204:	00e7a023          	sw	a4,0(a5)
    1208:	00100713          	li	a4,1
    120c:	fec42783          	lw	a5,-20(s0)
    1210:	40f707b3          	sub	a5,a4,a5
    1214:	fef42623          	sw	a5,-20(s0)
    1218:	fe442783          	lw	a5,-28(s0)
    121c:	4077d793          	srai	a5,a5,0x7
    1220:	0017f793          	andi	a5,a5,1
    1224:	fef42423          	sw	a5,-24(s0)
    1228:	fec42783          	lw	a5,-20(s0)
    122c:	fe442703          	lw	a4,-28(s0)
    1230:	00f717b3          	sll	a5,a4,a5
    1234:	fef42223          	sw	a5,-28(s0)
    1238:	fe842783          	lw	a5,-24(s0)
    123c:	00179693          	slli	a3,a5,0x1
    1240:	000067b7          	lui	a5,0x6
    1244:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1248:	fec42703          	lw	a4,-20(s0)
    124c:	00e6e733          	or	a4,a3,a4
    1250:	00e7a023          	sw	a4,0(a5)
    1254:	00100713          	li	a4,1
    1258:	fec42783          	lw	a5,-20(s0)
    125c:	40f707b3          	sub	a5,a4,a5
    1260:	fef42623          	sw	a5,-20(s0)
    1264:	fe442783          	lw	a5,-28(s0)
    1268:	4077d793          	srai	a5,a5,0x7
    126c:	0017f793          	andi	a5,a5,1
    1270:	fef42423          	sw	a5,-24(s0)
    1274:	fec42783          	lw	a5,-20(s0)
    1278:	fe442703          	lw	a4,-28(s0)
    127c:	00f717b3          	sll	a5,a4,a5
    1280:	fef42223          	sw	a5,-28(s0)
    1284:	fe842783          	lw	a5,-24(s0)
    1288:	00179693          	slli	a3,a5,0x1
    128c:	000067b7          	lui	a5,0x6
    1290:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1294:	fec42703          	lw	a4,-20(s0)
    1298:	00e6e733          	or	a4,a3,a4
    129c:	00e7a023          	sw	a4,0(a5)
    12a0:	00100713          	li	a4,1
    12a4:	fec42783          	lw	a5,-20(s0)
    12a8:	40f707b3          	sub	a5,a4,a5
    12ac:	fef42623          	sw	a5,-20(s0)
    12b0:	fe442783          	lw	a5,-28(s0)
    12b4:	4077d793          	srai	a5,a5,0x7
    12b8:	0017f793          	andi	a5,a5,1
    12bc:	fef42423          	sw	a5,-24(s0)
    12c0:	fec42783          	lw	a5,-20(s0)
    12c4:	fe442703          	lw	a4,-28(s0)
    12c8:	00f717b3          	sll	a5,a4,a5
    12cc:	fef42223          	sw	a5,-28(s0)
    12d0:	fe842783          	lw	a5,-24(s0)
    12d4:	00179693          	slli	a3,a5,0x1
    12d8:	000067b7          	lui	a5,0x6
    12dc:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    12e0:	fec42703          	lw	a4,-20(s0)
    12e4:	00e6e733          	or	a4,a3,a4
    12e8:	00e7a023          	sw	a4,0(a5)
    12ec:	00100713          	li	a4,1
    12f0:	fec42783          	lw	a5,-20(s0)
    12f4:	40f707b3          	sub	a5,a4,a5
    12f8:	fef42623          	sw	a5,-20(s0)
    12fc:	fe442783          	lw	a5,-28(s0)
    1300:	4077d793          	srai	a5,a5,0x7
    1304:	0017f793          	andi	a5,a5,1
    1308:	fef42423          	sw	a5,-24(s0)
    130c:	fec42783          	lw	a5,-20(s0)
    1310:	fe442703          	lw	a4,-28(s0)
    1314:	00f717b3          	sll	a5,a4,a5
    1318:	fef42223          	sw	a5,-28(s0)
    131c:	fe842783          	lw	a5,-24(s0)
    1320:	00179693          	slli	a3,a5,0x1
    1324:	000067b7          	lui	a5,0x6
    1328:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    132c:	fec42703          	lw	a4,-20(s0)
    1330:	00e6e733          	or	a4,a3,a4
    1334:	00e7a023          	sw	a4,0(a5)
    1338:	00100713          	li	a4,1
    133c:	fec42783          	lw	a5,-20(s0)
    1340:	40f707b3          	sub	a5,a4,a5
    1344:	fef42623          	sw	a5,-20(s0)
    1348:	fe442783          	lw	a5,-28(s0)
    134c:	4077d793          	srai	a5,a5,0x7
    1350:	0017f793          	andi	a5,a5,1
    1354:	fef42423          	sw	a5,-24(s0)
    1358:	fec42783          	lw	a5,-20(s0)
    135c:	fe442703          	lw	a4,-28(s0)
    1360:	00f717b3          	sll	a5,a4,a5
    1364:	fef42223          	sw	a5,-28(s0)
    1368:	fe842783          	lw	a5,-24(s0)
    136c:	00179693          	slli	a3,a5,0x1
    1370:	000067b7          	lui	a5,0x6
    1374:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1378:	fec42703          	lw	a4,-20(s0)
    137c:	00e6e733          	or	a4,a3,a4
    1380:	00e7a023          	sw	a4,0(a5)
    1384:	00100713          	li	a4,1
    1388:	fec42783          	lw	a5,-20(s0)
    138c:	40f707b3          	sub	a5,a4,a5
    1390:	fef42623          	sw	a5,-20(s0)
    1394:	fe442783          	lw	a5,-28(s0)
    1398:	4077d793          	srai	a5,a5,0x7
    139c:	0017f793          	andi	a5,a5,1
    13a0:	fef42423          	sw	a5,-24(s0)
    13a4:	fec42783          	lw	a5,-20(s0)
    13a8:	fe442703          	lw	a4,-28(s0)
    13ac:	00f717b3          	sll	a5,a4,a5
    13b0:	fef42223          	sw	a5,-28(s0)
    13b4:	fe842783          	lw	a5,-24(s0)
    13b8:	00179693          	slli	a3,a5,0x1
    13bc:	000067b7          	lui	a5,0x6
    13c0:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    13c4:	fec42703          	lw	a4,-20(s0)
    13c8:	00e6e733          	or	a4,a3,a4
    13cc:	00e7a023          	sw	a4,0(a5)
    13d0:	00100713          	li	a4,1
    13d4:	fec42783          	lw	a5,-20(s0)
    13d8:	40f707b3          	sub	a5,a4,a5
    13dc:	fef42623          	sw	a5,-20(s0)
    13e0:	fe442783          	lw	a5,-28(s0)
    13e4:	4077d793          	srai	a5,a5,0x7
    13e8:	0017f793          	andi	a5,a5,1
    13ec:	fef42423          	sw	a5,-24(s0)
    13f0:	fec42783          	lw	a5,-20(s0)
    13f4:	fe442703          	lw	a4,-28(s0)
    13f8:	00f717b3          	sll	a5,a4,a5
    13fc:	fef42223          	sw	a5,-28(s0)
    1400:	fe842783          	lw	a5,-24(s0)
    1404:	00179693          	slli	a3,a5,0x1
    1408:	000067b7          	lui	a5,0x6
    140c:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1410:	fec42703          	lw	a4,-20(s0)
    1414:	00e6e733          	or	a4,a3,a4
    1418:	00e7a023          	sw	a4,0(a5)
    141c:	00100713          	li	a4,1
    1420:	fec42783          	lw	a5,-20(s0)
    1424:	40f707b3          	sub	a5,a4,a5
    1428:	fef42623          	sw	a5,-20(s0)
    142c:	fe442783          	lw	a5,-28(s0)
    1430:	4077d793          	srai	a5,a5,0x7
    1434:	0017f793          	andi	a5,a5,1
    1438:	fef42423          	sw	a5,-24(s0)
    143c:	fec42783          	lw	a5,-20(s0)
    1440:	fe442703          	lw	a4,-28(s0)
    1444:	00f717b3          	sll	a5,a4,a5
    1448:	fef42223          	sw	a5,-28(s0)
    144c:	fe842783          	lw	a5,-24(s0)
    1450:	00179693          	slli	a3,a5,0x1
    1454:	000067b7          	lui	a5,0x6
    1458:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    145c:	fec42703          	lw	a4,-20(s0)
    1460:	00e6e733          	or	a4,a3,a4
    1464:	00e7a023          	sw	a4,0(a5)
    1468:	00100713          	li	a4,1
    146c:	fec42783          	lw	a5,-20(s0)
    1470:	40f707b3          	sub	a5,a4,a5
    1474:	fef42623          	sw	a5,-20(s0)
    1478:	fe442783          	lw	a5,-28(s0)
    147c:	4077d793          	srai	a5,a5,0x7
    1480:	0017f793          	andi	a5,a5,1
    1484:	fef42423          	sw	a5,-24(s0)
    1488:	fec42783          	lw	a5,-20(s0)
    148c:	fe442703          	lw	a4,-28(s0)
    1490:	00f717b3          	sll	a5,a4,a5
    1494:	fef42223          	sw	a5,-28(s0)
    1498:	fe842783          	lw	a5,-24(s0)
    149c:	00179693          	slli	a3,a5,0x1
    14a0:	000067b7          	lui	a5,0x6
    14a4:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    14a8:	fec42703          	lw	a4,-20(s0)
    14ac:	00e6e733          	or	a4,a3,a4
    14b0:	00e7a023          	sw	a4,0(a5)
    14b4:	00100713          	li	a4,1
    14b8:	fec42783          	lw	a5,-20(s0)
    14bc:	40f707b3          	sub	a5,a4,a5
    14c0:	fef42623          	sw	a5,-20(s0)
    14c4:	fe442783          	lw	a5,-28(s0)
    14c8:	4077d793          	srai	a5,a5,0x7
    14cc:	0017f793          	andi	a5,a5,1
    14d0:	fef42423          	sw	a5,-24(s0)
    14d4:	fec42783          	lw	a5,-20(s0)
    14d8:	fe442703          	lw	a4,-28(s0)
    14dc:	00f717b3          	sll	a5,a4,a5
    14e0:	fef42223          	sw	a5,-28(s0)
    14e4:	fe842783          	lw	a5,-24(s0)
    14e8:	00179693          	slli	a3,a5,0x1
    14ec:	000067b7          	lui	a5,0x6
    14f0:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    14f4:	fec42703          	lw	a4,-20(s0)
    14f8:	00e6e733          	or	a4,a3,a4
    14fc:	00e7a023          	sw	a4,0(a5)
    1500:	00100713          	li	a4,1
    1504:	fec42783          	lw	a5,-20(s0)
    1508:	40f707b3          	sub	a5,a4,a5
    150c:	fef42623          	sw	a5,-20(s0)
    1510:	fe442783          	lw	a5,-28(s0)
    1514:	4077d793          	srai	a5,a5,0x7
    1518:	0017f793          	andi	a5,a5,1
    151c:	fef42423          	sw	a5,-24(s0)
    1520:	fec42783          	lw	a5,-20(s0)
    1524:	fe442703          	lw	a4,-28(s0)
    1528:	00f717b3          	sll	a5,a4,a5
    152c:	fef42223          	sw	a5,-28(s0)
    1530:	fe842783          	lw	a5,-24(s0)
    1534:	00179693          	slli	a3,a5,0x1
    1538:	000067b7          	lui	a5,0x6
    153c:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1540:	fec42703          	lw	a4,-20(s0)
    1544:	00e6e733          	or	a4,a3,a4
    1548:	00e7a023          	sw	a4,0(a5)
    154c:	00100713          	li	a4,1
    1550:	fec42783          	lw	a5,-20(s0)
    1554:	40f707b3          	sub	a5,a4,a5
    1558:	fef42623          	sw	a5,-20(s0)
    155c:	fe442783          	lw	a5,-28(s0)
    1560:	4077d793          	srai	a5,a5,0x7
    1564:	0017f793          	andi	a5,a5,1
    1568:	fef42423          	sw	a5,-24(s0)
    156c:	fec42783          	lw	a5,-20(s0)
    1570:	fe442703          	lw	a4,-28(s0)
    1574:	00f717b3          	sll	a5,a4,a5
    1578:	fef42223          	sw	a5,-28(s0)
    157c:	fe842783          	lw	a5,-24(s0)
    1580:	00179693          	slli	a3,a5,0x1
    1584:	000067b7          	lui	a5,0x6
    1588:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    158c:	fec42703          	lw	a4,-20(s0)
    1590:	00e6e733          	or	a4,a3,a4
    1594:	00e7a023          	sw	a4,0(a5)
    1598:	00100713          	li	a4,1
    159c:	fec42783          	lw	a5,-20(s0)
    15a0:	40f707b3          	sub	a5,a4,a5
    15a4:	fef42623          	sw	a5,-20(s0)
    15a8:	fe442783          	lw	a5,-28(s0)
    15ac:	4077d793          	srai	a5,a5,0x7
    15b0:	0017f793          	andi	a5,a5,1
    15b4:	fef42423          	sw	a5,-24(s0)
    15b8:	fec42783          	lw	a5,-20(s0)
    15bc:	fe442703          	lw	a4,-28(s0)
    15c0:	00f717b3          	sll	a5,a4,a5
    15c4:	fef42223          	sw	a5,-28(s0)
    15c8:	fe842783          	lw	a5,-24(s0)
    15cc:	00179693          	slli	a3,a5,0x1
    15d0:	000067b7          	lui	a5,0x6
    15d4:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    15d8:	fec42703          	lw	a4,-20(s0)
    15dc:	00e6e733          	or	a4,a3,a4
    15e0:	00e7a023          	sw	a4,0(a5)
    15e4:	00100713          	li	a4,1
    15e8:	fec42783          	lw	a5,-20(s0)
    15ec:	40f707b3          	sub	a5,a4,a5
    15f0:	fef42623          	sw	a5,-20(s0)
    15f4:	fe442783          	lw	a5,-28(s0)
    15f8:	4077d793          	srai	a5,a5,0x7
    15fc:	0017f793          	andi	a5,a5,1
    1600:	fef42423          	sw	a5,-24(s0)
    1604:	fec42783          	lw	a5,-20(s0)
    1608:	fe442703          	lw	a4,-28(s0)
    160c:	00f717b3          	sll	a5,a4,a5
    1610:	fef42223          	sw	a5,-28(s0)
    1614:	fe842783          	lw	a5,-24(s0)
    1618:	00179693          	slli	a3,a5,0x1
    161c:	000067b7          	lui	a5,0x6
    1620:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1624:	fec42703          	lw	a4,-20(s0)
    1628:	00e6e733          	or	a4,a3,a4
    162c:	00e7a023          	sw	a4,0(a5)
    1630:	00100713          	li	a4,1
    1634:	fec42783          	lw	a5,-20(s0)
    1638:	40f707b3          	sub	a5,a4,a5
    163c:	fef42623          	sw	a5,-20(s0)
    1640:	000067b7          	lui	a5,0x6
    1644:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1648:	00200713          	li	a4,2
    164c:	00e7a023          	sw	a4,0(a5)
    1650:	000067b7          	lui	a5,0x6
    1654:	d4c7a783          	lw	a5,-692(a5) # 5d4c <sdcard_while_loading_callback>
    1658:	000780e7          	jalr	a5
    165c:	00000013          	nop
    1660:	02c12083          	lw	ra,44(sp)
    1664:	02812403          	lw	s0,40(sp)
    1668:	03010113          	addi	sp,sp,48
    166c:	00008067          	ret

00001670 <sdcard_read>:
    1670:	fc010113          	addi	sp,sp,-64
    1674:	02112e23          	sw	ra,60(sp)
    1678:	02812c23          	sw	s0,56(sp)
    167c:	04010413          	addi	s0,sp,64
    1680:	00050793          	mv	a5,a0
    1684:	00058713          	mv	a4,a1
    1688:	fcf407a3          	sb	a5,-49(s0)
    168c:	00070793          	mv	a5,a4
    1690:	fcf40723          	sb	a5,-50(s0)
    1694:	fce44783          	lbu	a5,-50(s0)
    1698:	fef42223          	sw	a5,-28(s0)
    169c:	fcf44783          	lbu	a5,-49(s0)
    16a0:	fef42023          	sw	a5,-32(s0)
    16a4:	fe042623          	sw	zero,-20(s0)
    16a8:	0ff00793          	li	a5,255
    16ac:	fef42423          	sw	a5,-24(s0)
    16b0:	0600006f          	j	1710 <sdcard_read+0xa0>
    16b4:	000067b7          	lui	a5,0x6
    16b8:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    16bc:	00300713          	li	a4,3
    16c0:	00e7a023          	sw	a4,0(a5)
    16c4:	fec42783          	lw	a5,-20(s0)
    16c8:	00178793          	addi	a5,a5,1
    16cc:	fef42623          	sw	a5,-20(s0)
    16d0:	000067b7          	lui	a5,0x6
    16d4:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    16d8:	00200713          	li	a4,2
    16dc:	00e7a023          	sw	a4,0(a5)
    16e0:	000067b7          	lui	a5,0x6
    16e4:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    16e8:	0007a783          	lw	a5,0(a5)
    16ec:	fcf42e23          	sw	a5,-36(s0)
    16f0:	fe842783          	lw	a5,-24(s0)
    16f4:	00179793          	slli	a5,a5,0x1
    16f8:	fdc42703          	lw	a4,-36(s0)
    16fc:	00f767b3          	or	a5,a4,a5
    1700:	fef42423          	sw	a5,-24(s0)
    1704:	000067b7          	lui	a5,0x6
    1708:	d4c7a783          	lw	a5,-692(a5) # 5d4c <sdcard_while_loading_callback>
    170c:	000780e7          	jalr	a5
    1710:	fe442783          	lw	a5,-28(s0)
    1714:	00078e63          	beqz	a5,1730 <sdcard_read+0xc0>
    1718:	fe042783          	lw	a5,-32(s0)
    171c:	fff78793          	addi	a5,a5,-1
    1720:	fe842703          	lw	a4,-24(s0)
    1724:	40f757b3          	sra	a5,a4,a5
    1728:	0017f793          	andi	a5,a5,1
    172c:	f80794e3          	bnez	a5,16b4 <sdcard_read+0x44>
    1730:	fe442783          	lw	a5,-28(s0)
    1734:	00079863          	bnez	a5,1744 <sdcard_read+0xd4>
    1738:	fec42703          	lw	a4,-20(s0)
    173c:	fe042783          	lw	a5,-32(s0)
    1740:	f6f74ae3          	blt	a4,a5,16b4 <sdcard_read+0x44>
    1744:	fe842783          	lw	a5,-24(s0)
    1748:	0ff7f793          	zext.b	a5,a5
    174c:	00078513          	mv	a0,a5
    1750:	03c12083          	lw	ra,60(sp)
    1754:	03812403          	lw	s0,56(sp)
    1758:	04010113          	addi	sp,sp,64
    175c:	00008067          	ret

00001760 <sdcard_get>:
    1760:	fd010113          	addi	sp,sp,-48
    1764:	02112623          	sw	ra,44(sp)
    1768:	02812423          	sw	s0,40(sp)
    176c:	03010413          	addi	s0,sp,48
    1770:	00050793          	mv	a5,a0
    1774:	00058713          	mv	a4,a1
    1778:	fcf40fa3          	sb	a5,-33(s0)
    177c:	00070793          	mv	a5,a4
    1780:	fcf40f23          	sb	a5,-34(s0)
    1784:	00000097          	auipc	ra,0x0
    1788:	4e4080e7          	jalr	1252(ra) # 1c68 <sdcard_select>
    178c:	fde44703          	lbu	a4,-34(s0)
    1790:	fdf44783          	lbu	a5,-33(s0)
    1794:	00070593          	mv	a1,a4
    1798:	00078513          	mv	a0,a5
    179c:	00000097          	auipc	ra,0x0
    17a0:	ed4080e7          	jalr	-300(ra) # 1670 <sdcard_read>
    17a4:	00050793          	mv	a5,a0
    17a8:	fef407a3          	sb	a5,-17(s0)
    17ac:	00100793          	li	a5,1
    17b0:	fef42423          	sw	a5,-24(s0)
    17b4:	0280006f          	j	17dc <sdcard_get+0x7c>
    17b8:	00000593          	li	a1,0
    17bc:	00800513          	li	a0,8
    17c0:	00000097          	auipc	ra,0x0
    17c4:	eb0080e7          	jalr	-336(ra) # 1670 <sdcard_read>
    17c8:	00050793          	mv	a5,a0
    17cc:	fef407a3          	sb	a5,-17(s0)
    17d0:	fe842783          	lw	a5,-24(s0)
    17d4:	00178793          	addi	a5,a5,1
    17d8:	fef42423          	sw	a5,-24(s0)
    17dc:	fdf44783          	lbu	a5,-33(s0)
    17e0:	0037d793          	srli	a5,a5,0x3
    17e4:	0ff7f793          	zext.b	a5,a5
    17e8:	00078713          	mv	a4,a5
    17ec:	fe842783          	lw	a5,-24(s0)
    17f0:	fce7c4e3          	blt	a5,a4,17b8 <sdcard_get+0x58>
    17f4:	00000097          	auipc	ra,0x0
    17f8:	488080e7          	jalr	1160(ra) # 1c7c <sdcard_unselect>
    17fc:	fef44783          	lbu	a5,-17(s0)
    1800:	00078513          	mv	a0,a5
    1804:	02c12083          	lw	ra,44(sp)
    1808:	02812403          	lw	s0,40(sp)
    180c:	03010113          	addi	sp,sp,48
    1810:	00008067          	ret

00001814 <sdcard_cmd>:
    1814:	fd010113          	addi	sp,sp,-48
    1818:	02112623          	sw	ra,44(sp)
    181c:	02812423          	sw	s0,40(sp)
    1820:	03010413          	addi	s0,sp,48
    1824:	fca42e23          	sw	a0,-36(s0)
    1828:	00000097          	auipc	ra,0x0
    182c:	440080e7          	jalr	1088(ra) # 1c68 <sdcard_select>
    1830:	fe042623          	sw	zero,-20(s0)
    1834:	02c0006f          	j	1860 <sdcard_cmd+0x4c>
    1838:	fec42783          	lw	a5,-20(s0)
    183c:	fdc42703          	lw	a4,-36(s0)
    1840:	00f707b3          	add	a5,a4,a5
    1844:	0007c783          	lbu	a5,0(a5)
    1848:	00078513          	mv	a0,a5
    184c:	00000097          	auipc	ra,0x0
    1850:	910080e7          	jalr	-1776(ra) # 115c <sdcard_send>
    1854:	fec42783          	lw	a5,-20(s0)
    1858:	00178793          	addi	a5,a5,1
    185c:	fef42623          	sw	a5,-20(s0)
    1860:	fec42703          	lw	a4,-20(s0)
    1864:	00500793          	li	a5,5
    1868:	fce7d8e3          	bge	a5,a4,1838 <sdcard_cmd+0x24>
    186c:	00000097          	auipc	ra,0x0
    1870:	410080e7          	jalr	1040(ra) # 1c7c <sdcard_unselect>
    1874:	00000013          	nop
    1878:	02c12083          	lw	ra,44(sp)
    187c:	02812403          	lw	s0,40(sp)
    1880:	03010113          	addi	sp,sp,48
    1884:	00008067          	ret

00001888 <sdcard_start_sector>:
    1888:	fe010113          	addi	sp,sp,-32
    188c:	00112e23          	sw	ra,28(sp)
    1890:	00812c23          	sw	s0,24(sp)
    1894:	02010413          	addi	s0,sp,32
    1898:	fea42623          	sw	a0,-20(s0)
    189c:	00000097          	auipc	ra,0x0
    18a0:	3cc080e7          	jalr	972(ra) # 1c68 <sdcard_select>
    18a4:	05100793          	li	a5,81
    18a8:	00078513          	mv	a0,a5
    18ac:	00000097          	auipc	ra,0x0
    18b0:	8b0080e7          	jalr	-1872(ra) # 115c <sdcard_send>
    18b4:	fec42783          	lw	a5,-20(s0)
    18b8:	0187d793          	srli	a5,a5,0x18
    18bc:	00078513          	mv	a0,a5
    18c0:	00000097          	auipc	ra,0x0
    18c4:	89c080e7          	jalr	-1892(ra) # 115c <sdcard_send>
    18c8:	fec42783          	lw	a5,-20(s0)
    18cc:	4107d793          	srai	a5,a5,0x10
    18d0:	0ff7f793          	zext.b	a5,a5
    18d4:	00078513          	mv	a0,a5
    18d8:	00000097          	auipc	ra,0x0
    18dc:	884080e7          	jalr	-1916(ra) # 115c <sdcard_send>
    18e0:	fec42783          	lw	a5,-20(s0)
    18e4:	4087d793          	srai	a5,a5,0x8
    18e8:	0ff7f793          	zext.b	a5,a5
    18ec:	00078513          	mv	a0,a5
    18f0:	00000097          	auipc	ra,0x0
    18f4:	86c080e7          	jalr	-1940(ra) # 115c <sdcard_send>
    18f8:	fec42783          	lw	a5,-20(s0)
    18fc:	0ff7f793          	zext.b	a5,a5
    1900:	00078513          	mv	a0,a5
    1904:	00000097          	auipc	ra,0x0
    1908:	858080e7          	jalr	-1960(ra) # 115c <sdcard_send>
    190c:	05500793          	li	a5,85
    1910:	00078513          	mv	a0,a5
    1914:	00000097          	auipc	ra,0x0
    1918:	848080e7          	jalr	-1976(ra) # 115c <sdcard_send>
    191c:	00000097          	auipc	ra,0x0
    1920:	360080e7          	jalr	864(ra) # 1c7c <sdcard_unselect>
    1924:	fffff097          	auipc	ra,0xfffff
    1928:	7c4080e7          	jalr	1988(ra) # 10e8 <sdcard_ponder>
    192c:	00100593          	li	a1,1
    1930:	00800513          	li	a0,8
    1934:	00000097          	auipc	ra,0x0
    1938:	e2c080e7          	jalr	-468(ra) # 1760 <sdcard_get>
    193c:	00050793          	mv	a5,a0
    1940:	00078513          	mv	a0,a5
    1944:	01c12083          	lw	ra,28(sp)
    1948:	01812403          	lw	s0,24(sp)
    194c:	02010113          	addi	sp,sp,32
    1950:	00008067          	ret

00001954 <sdcard_read_sector>:
    1954:	fd010113          	addi	sp,sp,-48
    1958:	02112623          	sw	ra,44(sp)
    195c:	02812423          	sw	s0,40(sp)
    1960:	03010413          	addi	s0,sp,48
    1964:	fca42e23          	sw	a0,-36(s0)
    1968:	fcb42c23          	sw	a1,-40(s0)
    196c:	fdc42503          	lw	a0,-36(s0)
    1970:	00000097          	auipc	ra,0x0
    1974:	f18080e7          	jalr	-232(ra) # 1888 <sdcard_start_sector>
    1978:	00050793          	mv	a5,a0
    197c:	fef405a3          	sb	a5,-21(s0)
    1980:	feb44783          	lbu	a5,-21(s0)
    1984:	00078663          	beqz	a5,1990 <sdcard_read_sector+0x3c>
    1988:	fd842783          	lw	a5,-40(s0)
    198c:	08c0006f          	j	1a18 <sdcard_read_sector+0xc4>
    1990:	00100593          	li	a1,1
    1994:	00100513          	li	a0,1
    1998:	00000097          	auipc	ra,0x0
    199c:	dc8080e7          	jalr	-568(ra) # 1760 <sdcard_get>
    19a0:	fe042623          	sw	zero,-20(s0)
    19a4:	03c0006f          	j	19e0 <sdcard_read_sector+0x8c>
    19a8:	00000593          	li	a1,0
    19ac:	00800513          	li	a0,8
    19b0:	00000097          	auipc	ra,0x0
    19b4:	db0080e7          	jalr	-592(ra) # 1760 <sdcard_get>
    19b8:	00050793          	mv	a5,a0
    19bc:	fef401a3          	sb	a5,-29(s0)
    19c0:	fd842783          	lw	a5,-40(s0)
    19c4:	00178713          	addi	a4,a5,1
    19c8:	fce42c23          	sw	a4,-40(s0)
    19cc:	fe344703          	lbu	a4,-29(s0)
    19d0:	00e78023          	sb	a4,0(a5)
    19d4:	fec42783          	lw	a5,-20(s0)
    19d8:	00178793          	addi	a5,a5,1
    19dc:	fef42623          	sw	a5,-20(s0)
    19e0:	fec42703          	lw	a4,-20(s0)
    19e4:	1ff00793          	li	a5,511
    19e8:	fce7d0e3          	bge	a5,a4,19a8 <sdcard_read_sector+0x54>
    19ec:	00000593          	li	a1,0
    19f0:	01000513          	li	a0,16
    19f4:	00000097          	auipc	ra,0x0
    19f8:	d6c080e7          	jalr	-660(ra) # 1760 <sdcard_get>
    19fc:	00050793          	mv	a5,a0
    1a00:	fef42223          	sw	a5,-28(s0)
    1a04:	00000097          	auipc	ra,0x0
    1a08:	278080e7          	jalr	632(ra) # 1c7c <sdcard_unselect>
    1a0c:	fffff097          	auipc	ra,0xfffff
    1a10:	6dc080e7          	jalr	1756(ra) # 10e8 <sdcard_ponder>
    1a14:	fd842783          	lw	a5,-40(s0)
    1a18:	00078513          	mv	a0,a5
    1a1c:	02c12083          	lw	ra,44(sp)
    1a20:	02812403          	lw	s0,40(sp)
    1a24:	03010113          	addi	sp,sp,48
    1a28:	00008067          	ret

00001a2c <sdcard_preinit>:
    1a2c:	fe010113          	addi	sp,sp,-32
    1a30:	00112e23          	sw	ra,28(sp)
    1a34:	00812c23          	sw	s0,24(sp)
    1a38:	02010413          	addi	s0,sp,32
    1a3c:	000067b7          	lui	a5,0x6
    1a40:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1a44:	00600713          	li	a4,6
    1a48:	00e7a023          	sw	a4,0(a5)
    1a4c:	013137b7          	lui	a5,0x1313
    1a50:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    1a54:	00000097          	auipc	ra,0x0
    1a58:	1fc080e7          	jalr	508(ra) # 1c50 <pause>
    1a5c:	fe042623          	sw	zero,-20(s0)
    1a60:	fe042423          	sw	zero,-24(s0)
    1a64:	0340006f          	j	1a98 <sdcard_preinit+0x6c>
    1a68:	000067b7          	lui	a5,0x6
    1a6c:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1a70:	fec42703          	lw	a4,-20(s0)
    1a74:	00676713          	ori	a4,a4,6
    1a78:	00e7a023          	sw	a4,0(a5)
    1a7c:	00100713          	li	a4,1
    1a80:	fec42783          	lw	a5,-20(s0)
    1a84:	40f707b3          	sub	a5,a4,a5
    1a88:	fef42623          	sw	a5,-20(s0)
    1a8c:	fe842783          	lw	a5,-24(s0)
    1a90:	00178793          	addi	a5,a5,1
    1a94:	fef42423          	sw	a5,-24(s0)
    1a98:	fe842703          	lw	a4,-24(s0)
    1a9c:	09f00793          	li	a5,159
    1aa0:	fce7d4e3          	bge	a5,a4,1a68 <sdcard_preinit+0x3c>
    1aa4:	000067b7          	lui	a5,0x6
    1aa8:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1aac:	00600713          	li	a4,6
    1ab0:	00e7a023          	sw	a4,0(a5)
    1ab4:	00000013          	nop
    1ab8:	01c12083          	lw	ra,28(sp)
    1abc:	01812403          	lw	s0,24(sp)
    1ac0:	02010113          	addi	sp,sp,32
    1ac4:	00008067          	ret

00001ac8 <sdcard_init>:
    1ac8:	fe010113          	addi	sp,sp,-32
    1acc:	00112e23          	sw	ra,28(sp)
    1ad0:	00812c23          	sw	s0,24(sp)
    1ad4:	02010413          	addi	s0,sp,32
    1ad8:	000067b7          	lui	a5,0x6
    1adc:	00002737          	lui	a4,0x2
    1ae0:	c6470713          	addi	a4,a4,-924 # 1c64 <sdcard_idle>
    1ae4:	d4e7a623          	sw	a4,-692(a5) # 5d4c <sdcard_while_loading_callback>
    1ae8:	00000097          	auipc	ra,0x0
    1aec:	f44080e7          	jalr	-188(ra) # 1a2c <sdcard_preinit>
    1af0:	000067b7          	lui	a5,0x6
    1af4:	8a078513          	addi	a0,a5,-1888 # 58a0 <cmd0>
    1af8:	00000097          	auipc	ra,0x0
    1afc:	d1c080e7          	jalr	-740(ra) # 1814 <sdcard_cmd>
    1b00:	00100593          	li	a1,1
    1b04:	00800513          	li	a0,8
    1b08:	00000097          	auipc	ra,0x0
    1b0c:	c58080e7          	jalr	-936(ra) # 1760 <sdcard_get>
    1b10:	00050793          	mv	a5,a0
    1b14:	fef407a3          	sb	a5,-17(s0)
    1b18:	fffff097          	auipc	ra,0xfffff
    1b1c:	5d0080e7          	jalr	1488(ra) # 10e8 <sdcard_ponder>
    1b20:	fef44703          	lbu	a4,-17(s0)
    1b24:	0ff00793          	li	a5,255
    1b28:	00f71c63          	bne	a4,a5,1b40 <sdcard_init+0x78>
    1b2c:	013137b7          	lui	a5,0x1313
    1b30:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    1b34:	00000097          	auipc	ra,0x0
    1b38:	11c080e7          	jalr	284(ra) # 1c50 <pause>
    1b3c:	fadff06f          	j	1ae8 <sdcard_init+0x20>
    1b40:	00000013          	nop
    1b44:	000067b7          	lui	a5,0x6
    1b48:	89878513          	addi	a0,a5,-1896 # 5898 <cmd8>
    1b4c:	00000097          	auipc	ra,0x0
    1b50:	cc8080e7          	jalr	-824(ra) # 1814 <sdcard_cmd>
    1b54:	00100593          	li	a1,1
    1b58:	02800513          	li	a0,40
    1b5c:	00000097          	auipc	ra,0x0
    1b60:	c04080e7          	jalr	-1020(ra) # 1760 <sdcard_get>
    1b64:	00050793          	mv	a5,a0
    1b68:	fef407a3          	sb	a5,-17(s0)
    1b6c:	fffff097          	auipc	ra,0xfffff
    1b70:	57c080e7          	jalr	1404(ra) # 10e8 <sdcard_ponder>
    1b74:	000067b7          	lui	a5,0x6
    1b78:	89078513          	addi	a0,a5,-1904 # 5890 <cmd55>
    1b7c:	00000097          	auipc	ra,0x0
    1b80:	c98080e7          	jalr	-872(ra) # 1814 <sdcard_cmd>
    1b84:	00100593          	li	a1,1
    1b88:	00800513          	li	a0,8
    1b8c:	00000097          	auipc	ra,0x0
    1b90:	bd4080e7          	jalr	-1068(ra) # 1760 <sdcard_get>
    1b94:	00050793          	mv	a5,a0
    1b98:	fef407a3          	sb	a5,-17(s0)
    1b9c:	fffff097          	auipc	ra,0xfffff
    1ba0:	54c080e7          	jalr	1356(ra) # 10e8 <sdcard_ponder>
    1ba4:	000067b7          	lui	a5,0x6
    1ba8:	88878513          	addi	a0,a5,-1912 # 5888 <acmd41>
    1bac:	00000097          	auipc	ra,0x0
    1bb0:	c68080e7          	jalr	-920(ra) # 1814 <sdcard_cmd>
    1bb4:	00100593          	li	a1,1
    1bb8:	00800513          	li	a0,8
    1bbc:	00000097          	auipc	ra,0x0
    1bc0:	ba4080e7          	jalr	-1116(ra) # 1760 <sdcard_get>
    1bc4:	00050793          	mv	a5,a0
    1bc8:	fef407a3          	sb	a5,-17(s0)
    1bcc:	fffff097          	auipc	ra,0xfffff
    1bd0:	51c080e7          	jalr	1308(ra) # 10e8 <sdcard_ponder>
    1bd4:	fef44783          	lbu	a5,-17(s0)
    1bd8:	02078863          	beqz	a5,1c08 <sdcard_init+0x140>
    1bdc:	00000097          	auipc	ra,0x0
    1be0:	0a0080e7          	jalr	160(ra) # 1c7c <sdcard_unselect>
    1be4:	fffff097          	auipc	ra,0xfffff
    1be8:	504080e7          	jalr	1284(ra) # 10e8 <sdcard_ponder>
    1bec:	001e87b7          	lui	a5,0x1e8
    1bf0:	48078513          	addi	a0,a5,1152 # 1e8480 <__stacktop+0x1d8480>
    1bf4:	00000097          	auipc	ra,0x0
    1bf8:	05c080e7          	jalr	92(ra) # 1c50 <pause>
    1bfc:	00000097          	auipc	ra,0x0
    1c00:	06c080e7          	jalr	108(ra) # 1c68 <sdcard_select>
    1c04:	f71ff06f          	j	1b74 <sdcard_init+0xac>
    1c08:	00000013          	nop
    1c0c:	000067b7          	lui	a5,0x6
    1c10:	88078513          	addi	a0,a5,-1920 # 5880 <cmd16>
    1c14:	00000097          	auipc	ra,0x0
    1c18:	c00080e7          	jalr	-1024(ra) # 1814 <sdcard_cmd>
    1c1c:	00100593          	li	a1,1
    1c20:	00800513          	li	a0,8
    1c24:	00000097          	auipc	ra,0x0
    1c28:	b3c080e7          	jalr	-1220(ra) # 1760 <sdcard_get>
    1c2c:	00050793          	mv	a5,a0
    1c30:	fef407a3          	sb	a5,-17(s0)
    1c34:	fffff097          	auipc	ra,0xfffff
    1c38:	4b4080e7          	jalr	1204(ra) # 10e8 <sdcard_ponder>
    1c3c:	00000013          	nop
    1c40:	01c12083          	lw	ra,28(sp)
    1c44:	01812403          	lw	s0,24(sp)
    1c48:	02010113          	addi	sp,sp,32
    1c4c:	00008067          	ret

00001c50 <pause>:
    1c50:	c0002773          	rdcycle	a4
    1c54:	c00027f3          	rdcycle	a5
    1c58:	40e787b3          	sub	a5,a5,a4
    1c5c:	fea7ece3          	bltu	a5,a0,1c54 <pause+0x4>
    1c60:	00008067          	ret

00001c64 <sdcard_idle>:
    1c64:	00008067          	ret

00001c68 <sdcard_select>:
    1c68:	000067b7          	lui	a5,0x6
    1c6c:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1c70:	00200713          	li	a4,2
    1c74:	00e7a023          	sw	a4,0(a5)
    1c78:	00008067          	ret

00001c7c <sdcard_unselect>:
    1c7c:	000067b7          	lui	a5,0x6
    1c80:	8b87a783          	lw	a5,-1864(a5) # 58b8 <SDCARD>
    1c84:	00600713          	li	a4,6
    1c88:	00e7a023          	sw	a4,0(a5)
    1c8c:	00008067          	ret

00001c90 <sdcard_readsector>:
    1c90:	04060663          	beqz	a2,1cdc <sdcard_readsector+0x4c>
    1c94:	ff010113          	addi	sp,sp,-16
    1c98:	00912423          	sw	s1,8(sp)
    1c9c:	01212223          	sw	s2,4(sp)
    1ca0:	00112623          	sw	ra,12(sp)
    1ca4:	00050493          	mv	s1,a0
    1ca8:	00a60933          	add	s2,a2,a0
    1cac:	00048513          	mv	a0,s1
    1cb0:	00000097          	auipc	ra,0x0
    1cb4:	ca4080e7          	jalr	-860(ra) # 1954 <sdcard_read_sector>
    1cb8:	00148493          	addi	s1,s1,1
    1cbc:	00050593          	mv	a1,a0
    1cc0:	ff2496e3          	bne	s1,s2,1cac <sdcard_readsector+0x1c>
    1cc4:	00c12083          	lw	ra,12(sp)
    1cc8:	00812483          	lw	s1,8(sp)
    1ccc:	00412903          	lw	s2,4(sp)
    1cd0:	00100513          	li	a0,1
    1cd4:	01010113          	addi	sp,sp,16
    1cd8:	00008067          	ret
    1cdc:	00000513          	li	a0,0
    1ce0:	00008067          	ret

00001ce4 <sdcard_writesector>:
    1ce4:	00000513          	li	a0,0
    1ce8:	00008067          	ret

00001cec <__divsi3>:
    1cec:	06054063          	bltz	a0,1d4c <__umodsi3+0x10>
    1cf0:	0605c663          	bltz	a1,1d5c <__umodsi3+0x20>

00001cf4 <__udivsi3>:
    1cf4:	00058613          	mv	a2,a1
    1cf8:	00050593          	mv	a1,a0
    1cfc:	fff00513          	li	a0,-1
    1d00:	02060c63          	beqz	a2,1d38 <__udivsi3+0x44>
    1d04:	00100693          	li	a3,1
    1d08:	00b67a63          	bgeu	a2,a1,1d1c <__udivsi3+0x28>
    1d0c:	00c05863          	blez	a2,1d1c <__udivsi3+0x28>
    1d10:	00161613          	slli	a2,a2,0x1
    1d14:	00169693          	slli	a3,a3,0x1
    1d18:	feb66ae3          	bltu	a2,a1,1d0c <__udivsi3+0x18>
    1d1c:	00000513          	li	a0,0
    1d20:	00c5e663          	bltu	a1,a2,1d2c <__udivsi3+0x38>
    1d24:	40c585b3          	sub	a1,a1,a2
    1d28:	00d56533          	or	a0,a0,a3
    1d2c:	0016d693          	srli	a3,a3,0x1
    1d30:	00165613          	srli	a2,a2,0x1
    1d34:	fe0696e3          	bnez	a3,1d20 <__udivsi3+0x2c>
    1d38:	00008067          	ret

00001d3c <__umodsi3>:
    1d3c:	00008293          	mv	t0,ra
    1d40:	fb5ff0ef          	jal	1cf4 <__udivsi3>
    1d44:	00058513          	mv	a0,a1
    1d48:	00028067          	jr	t0
    1d4c:	40a00533          	neg	a0,a0
    1d50:	0005d863          	bgez	a1,1d60 <__umodsi3+0x24>
    1d54:	40b005b3          	neg	a1,a1
    1d58:	f95ff06f          	j	1cec <__divsi3>
    1d5c:	40b005b3          	neg	a1,a1
    1d60:	00008293          	mv	t0,ra
    1d64:	f89ff0ef          	jal	1cec <__divsi3>
    1d68:	40a00533          	neg	a0,a0
    1d6c:	00028067          	jr	t0

00001d70 <__modsi3>:
    1d70:	00008293          	mv	t0,ra
    1d74:	0005ca63          	bltz	a1,1d88 <__modsi3+0x18>
    1d78:	00054c63          	bltz	a0,1d90 <__modsi3+0x20>
    1d7c:	f79ff0ef          	jal	1cf4 <__udivsi3>
    1d80:	00058513          	mv	a0,a1
    1d84:	00028067          	jr	t0
    1d88:	40b005b3          	neg	a1,a1
    1d8c:	fe0558e3          	bgez	a0,1d7c <__modsi3+0xc>
    1d90:	40a00533          	neg	a0,a0
    1d94:	f61ff0ef          	jal	1cf4 <__udivsi3>
    1d98:	40b00533          	neg	a0,a1
    1d9c:	00028067          	jr	t0

00001da0 <memset>:
    1da0:	00c50633          	add	a2,a0,a2
    1da4:	00050793          	mv	a5,a0
    1da8:	00c79463          	bne	a5,a2,1db0 <memset+0x10>
    1dac:	00008067          	ret
    1db0:	00178793          	addi	a5,a5,1
    1db4:	feb78fa3          	sb	a1,-1(a5)
    1db8:	ff1ff06f          	j	1da8 <memset+0x8>

00001dbc <memcpy>:
    1dbc:	00000793          	li	a5,0
    1dc0:	00c79463          	bne	a5,a2,1dc8 <memcpy+0xc>
    1dc4:	00008067          	ret
    1dc8:	00f58733          	add	a4,a1,a5
    1dcc:	00074683          	lbu	a3,0(a4)
    1dd0:	00f50733          	add	a4,a0,a5
    1dd4:	00178793          	addi	a5,a5,1
    1dd8:	00d70023          	sb	a3,0(a4)
    1ddc:	fe5ff06f          	j	1dc0 <memcpy+0x4>

00001de0 <strlen>:
    1de0:	00000793          	li	a5,0
    1de4:	00f50733          	add	a4,a0,a5
    1de8:	00074703          	lbu	a4,0(a4)
    1dec:	00071663          	bnez	a4,1df8 <strlen+0x18>
    1df0:	00078513          	mv	a0,a5
    1df4:	00008067          	ret
    1df8:	00178793          	addi	a5,a5,1
    1dfc:	fe9ff06f          	j	1de4 <strlen+0x4>

00001e00 <strncmp>:
    1e00:	00000793          	li	a5,0
    1e04:	00c79663          	bne	a5,a2,1e10 <strncmp+0x10>
    1e08:	00000513          	li	a0,0
    1e0c:	00008067          	ret
    1e10:	00f50733          	add	a4,a0,a5
    1e14:	00074683          	lbu	a3,0(a4)
    1e18:	00f58733          	add	a4,a1,a5
    1e1c:	00074703          	lbu	a4,0(a4)
    1e20:	00e6e863          	bltu	a3,a4,1e30 <strncmp+0x30>
    1e24:	00d76a63          	bltu	a4,a3,1e38 <strncmp+0x38>
    1e28:	00178793          	addi	a5,a5,1
    1e2c:	fd9ff06f          	j	1e04 <strncmp+0x4>
    1e30:	fff00513          	li	a0,-1
    1e34:	00008067          	ret
    1e38:	00100513          	li	a0,1
    1e3c:	00008067          	ret

00001e40 <strncpy>:
    1e40:	00000793          	li	a5,0
    1e44:	00c79463          	bne	a5,a2,1e4c <strncpy+0xc>
    1e48:	00008067          	ret
    1e4c:	00f58733          	add	a4,a1,a5
    1e50:	00074683          	lbu	a3,0(a4)
    1e54:	00f50733          	add	a4,a0,a5
    1e58:	00178793          	addi	a5,a5,1
    1e5c:	00d70023          	sb	a3,0(a4)
    1e60:	fe5ff06f          	j	1e44 <strncpy+0x4>

00001e64 <strcat>:
    1e64:	00050793          	mv	a5,a0
    1e68:	0007c683          	lbu	a3,0(a5)
    1e6c:	00078713          	mv	a4,a5
    1e70:	00178793          	addi	a5,a5,1
    1e74:	fe069ae3          	bnez	a3,1e68 <strcat+0x4>
    1e78:	0005c783          	lbu	a5,0(a1)
    1e7c:	00158593          	addi	a1,a1,1
    1e80:	00170713          	addi	a4,a4,1
    1e84:	fef70fa3          	sb	a5,-1(a4)
    1e88:	fe0798e3          	bnez	a5,1e78 <strcat+0x14>
    1e8c:	00008067          	ret

00001e90 <oled_wait>:
    1e90:	00000013          	nop
    1e94:	00000013          	nop
    1e98:	00000013          	nop
    1e9c:	00000013          	nop
    1ea0:	00000013          	nop
    1ea4:	00000013          	nop
    1ea8:	00000013          	nop
    1eac:	00008067          	ret

00001eb0 <oled_init_mode>:
    1eb0:	000067b7          	lui	a5,0x6
    1eb4:	8bc7a703          	lw	a4,-1860(a5) # 58bc <OLED_RST>
    1eb8:	fe010113          	addi	sp,sp,-32
    1ebc:	00112e23          	sw	ra,28(sp)
    1ec0:	00812c23          	sw	s0,24(sp)
    1ec4:	00072023          	sw	zero,0(a4)
    1ec8:	00040737          	lui	a4,0x40
    1ecc:	00000013          	nop
    1ed0:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    1ed4:	fe071ce3          	bnez	a4,1ecc <oled_init_mode+0x1c>
    1ed8:	8bc7a703          	lw	a4,-1860(a5)
    1edc:	00100693          	li	a3,1
    1ee0:	00d72023          	sw	a3,0(a4)
    1ee4:	00040737          	lui	a4,0x40
    1ee8:	00000013          	nop
    1eec:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    1ef0:	fe071ce3          	bnez	a4,1ee8 <oled_init_mode+0x38>
    1ef4:	8bc7a783          	lw	a5,-1860(a5)
    1ef8:	0007a023          	sw	zero,0(a5)
    1efc:	000407b7          	lui	a5,0x40
    1f00:	00000013          	nop
    1f04:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    1f08:	fe079ce3          	bnez	a5,1f00 <oled_init_mode+0x50>
    1f0c:	00006737          	lui	a4,0x6
    1f10:	8c072783          	lw	a5,-1856(a4) # 58c0 <OLED>
    1f14:	2af00693          	li	a3,687
    1f18:	00d7a023          	sw	a3,0(a5)
    1f1c:	000407b7          	lui	a5,0x40
    1f20:	00000013          	nop
    1f24:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    1f28:	fe079ce3          	bnez	a5,1f20 <oled_init_mode+0x70>
    1f2c:	8c072403          	lw	s0,-1856(a4)
    1f30:	2a000793          	li	a5,672
    1f34:	00a12623          	sw	a0,12(sp)
    1f38:	00f42023          	sw	a5,0(s0)
    1f3c:	00000097          	auipc	ra,0x0
    1f40:	f54080e7          	jalr	-172(ra) # 1e90 <oled_wait>
    1f44:	00c12503          	lw	a0,12(sp)
    1f48:	4a000793          	li	a5,1184
    1f4c:	00050463          	beqz	a0,1f54 <oled_init_mode+0xa4>
    1f50:	42000793          	li	a5,1056
    1f54:	00f42023          	sw	a5,0(s0)
    1f58:	00000097          	auipc	ra,0x0
    1f5c:	f38080e7          	jalr	-200(ra) # 1e90 <oled_wait>
    1f60:	2fd00793          	li	a5,765
    1f64:	00f42023          	sw	a5,0(s0)
    1f68:	00000097          	auipc	ra,0x0
    1f6c:	f28080e7          	jalr	-216(ra) # 1e90 <oled_wait>
    1f70:	4b100793          	li	a5,1201
    1f74:	00f42023          	sw	a5,0(s0)
    1f78:	00000097          	auipc	ra,0x0
    1f7c:	f18080e7          	jalr	-232(ra) # 1e90 <oled_wait>
    1f80:	2a200793          	li	a5,674
    1f84:	00f42023          	sw	a5,0(s0)
    1f88:	00000097          	auipc	ra,0x0
    1f8c:	f08080e7          	jalr	-248(ra) # 1e90 <oled_wait>
    1f90:	40000793          	li	a5,1024
    1f94:	00f42023          	sw	a5,0(s0)
    1f98:	01812403          	lw	s0,24(sp)
    1f9c:	01c12083          	lw	ra,28(sp)
    1fa0:	02010113          	addi	sp,sp,32
    1fa4:	00000317          	auipc	t1,0x0
    1fa8:	eec30067          	jr	-276(t1) # 1e90 <oled_wait>

00001fac <oled_init>:
    1fac:	00000513          	li	a0,0
    1fb0:	00000317          	auipc	t1,0x0
    1fb4:	f0030067          	jr	-256(t1) # 1eb0 <oled_init_mode>

00001fb8 <oled_fullscreen>:
    1fb8:	ff010113          	addi	sp,sp,-16
    1fbc:	000067b7          	lui	a5,0x6
    1fc0:	00812423          	sw	s0,8(sp)
    1fc4:	8c07a403          	lw	s0,-1856(a5) # 58c0 <OLED>
    1fc8:	00112623          	sw	ra,12(sp)
    1fcc:	00912223          	sw	s1,4(sp)
    1fd0:	01212023          	sw	s2,0(sp)
    1fd4:	21500793          	li	a5,533
    1fd8:	00f42023          	sw	a5,0(s0)
    1fdc:	40000913          	li	s2,1024
    1fe0:	00000097          	auipc	ra,0x0
    1fe4:	eb0080e7          	jalr	-336(ra) # 1e90 <oled_wait>
    1fe8:	47f00493          	li	s1,1151
    1fec:	01242023          	sw	s2,0(s0)
    1ff0:	00000097          	auipc	ra,0x0
    1ff4:	ea0080e7          	jalr	-352(ra) # 1e90 <oled_wait>
    1ff8:	00942023          	sw	s1,0(s0)
    1ffc:	00000097          	auipc	ra,0x0
    2000:	e94080e7          	jalr	-364(ra) # 1e90 <oled_wait>
    2004:	27500793          	li	a5,629
    2008:	00f42023          	sw	a5,0(s0)
    200c:	00000097          	auipc	ra,0x0
    2010:	e84080e7          	jalr	-380(ra) # 1e90 <oled_wait>
    2014:	01242023          	sw	s2,0(s0)
    2018:	00000097          	auipc	ra,0x0
    201c:	e78080e7          	jalr	-392(ra) # 1e90 <oled_wait>
    2020:	00942023          	sw	s1,0(s0)
    2024:	00000097          	auipc	ra,0x0
    2028:	e6c080e7          	jalr	-404(ra) # 1e90 <oled_wait>
    202c:	25c00793          	li	a5,604
    2030:	00f42023          	sw	a5,0(s0)
    2034:	00812403          	lw	s0,8(sp)
    2038:	00c12083          	lw	ra,12(sp)
    203c:	00412483          	lw	s1,4(sp)
    2040:	00012903          	lw	s2,0(sp)
    2044:	01010113          	addi	sp,sp,16
    2048:	00000317          	auipc	t1,0x0
    204c:	e4830067          	jr	-440(t1) # 1e90 <oled_wait>

00002050 <oled_clear>:
    2050:	fe010113          	addi	sp,sp,-32
    2054:	000067b7          	lui	a5,0x6
    2058:	01312623          	sw	s3,12(sp)
    205c:	8c07a983          	lw	s3,-1856(a5) # 58c0 <OLED>
    2060:	00812c23          	sw	s0,24(sp)
    2064:	01212823          	sw	s2,16(sp)
    2068:	00112e23          	sw	ra,28(sp)
    206c:	00912a23          	sw	s1,20(sp)
    2070:	08000913          	li	s2,128
    2074:	40056413          	ori	s0,a0,1024
    2078:	08000493          	li	s1,128
    207c:	0089a023          	sw	s0,0(s3)
    2080:	00000097          	auipc	ra,0x0
    2084:	e10080e7          	jalr	-496(ra) # 1e90 <oled_wait>
    2088:	0089a023          	sw	s0,0(s3)
    208c:	00000097          	auipc	ra,0x0
    2090:	e04080e7          	jalr	-508(ra) # 1e90 <oled_wait>
    2094:	fff48493          	addi	s1,s1,-1
    2098:	0089a023          	sw	s0,0(s3)
    209c:	00000097          	auipc	ra,0x0
    20a0:	df4080e7          	jalr	-524(ra) # 1e90 <oled_wait>
    20a4:	fc049ce3          	bnez	s1,207c <oled_clear+0x2c>
    20a8:	fff90913          	addi	s2,s2,-1
    20ac:	fc0916e3          	bnez	s2,2078 <oled_clear+0x28>
    20b0:	01c12083          	lw	ra,28(sp)
    20b4:	01812403          	lw	s0,24(sp)
    20b8:	01412483          	lw	s1,20(sp)
    20bc:	01012903          	lw	s2,16(sp)
    20c0:	00c12983          	lw	s3,12(sp)
    20c4:	02010113          	addi	sp,sp,32
    20c8:	00008067          	ret

000020cc <display_framebuffer>:
    20cc:	000067b7          	lui	a5,0x6
    20d0:	8ac7a503          	lw	a0,-1876(a5) # 58ac <DISPLAY>
    20d4:	00008067          	ret

000020d8 <display_set_cursor>:
    20d8:	000067b7          	lui	a5,0x6
    20dc:	d4a7ac23          	sw	a0,-680(a5) # 5d58 <cursor_x>
    20e0:	000067b7          	lui	a5,0x6
    20e4:	d4b7aa23          	sw	a1,-684(a5) # 5d54 <cursor_y>
    20e8:	00008067          	ret

000020ec <display_set_front_back_color>:
    20ec:	000067b7          	lui	a5,0x6
    20f0:	d4a788a3          	sb	a0,-687(a5) # 5d51 <front_color>
    20f4:	000067b7          	lui	a5,0x6
    20f8:	d4b78823          	sb	a1,-688(a5) # 5d50 <back_color>
    20fc:	00008067          	ret

00002100 <display_putchar>:
    2100:	00a00793          	li	a5,10
    2104:	00006737          	lui	a4,0x6
    2108:	02f51663          	bne	a0,a5,2134 <display_putchar+0x34>
    210c:	d4072c23          	sw	zero,-680(a4) # 5d58 <cursor_x>
    2110:	00006737          	lui	a4,0x6
    2114:	d5472783          	lw	a5,-684(a4) # 5d54 <cursor_y>
    2118:	00878793          	addi	a5,a5,8
    211c:	d4f72a23          	sw	a5,-684(a4)
    2120:	07f00713          	li	a4,127
    2124:	00f75663          	bge	a4,a5,2130 <display_putchar+0x30>
    2128:	000067b7          	lui	a5,0x6
    212c:	d407aa23          	sw	zero,-684(a5) # 5d54 <cursor_y>
    2130:	00008067          	ret
    2134:	ff010113          	addi	sp,sp,-16
    2138:	00812623          	sw	s0,12(sp)
    213c:	01f00793          	li	a5,31
    2140:	0ca7d263          	bge	a5,a0,2204 <display_putchar+0x104>
    2144:	00006e37          	lui	t3,0x6
    2148:	d54e2783          	lw	a5,-684(t3) # 5d54 <cursor_y>
    214c:	07800693          	li	a3,120
    2150:	00800593          	li	a1,8
    2154:	00f6d663          	bge	a3,a5,2160 <display_putchar+0x60>
    2158:	08000593          	li	a1,128
    215c:	40f585b3          	sub	a1,a1,a5
    2160:	d5872783          	lw	a5,-680(a4)
    2164:	07b00693          	li	a3,123
    2168:	00500813          	li	a6,5
    216c:	00f6d663          	bge	a3,a5,2178 <display_putchar+0x78>
    2170:	08000813          	li	a6,128
    2174:	40f80833          	sub	a6,a6,a5
    2178:	000067b7          	lui	a5,0x6
    217c:	8ac7a283          	lw	t0,-1876(a5) # 58ac <DISPLAY>
    2180:	000066b7          	lui	a3,0x6
    2184:	00251793          	slli	a5,a0,0x2
    2188:	b2068693          	addi	a3,a3,-1248 # 5b20 <font>
    218c:	00a787b3          	add	a5,a5,a0
    2190:	00d78533          	add	a0,a5,a3
    2194:	00100f93          	li	t6,1
    2198:	00000693          	li	a3,0
    219c:	000063b7          	lui	t2,0x6
    21a0:	00006437          	lui	s0,0x6
    21a4:	06b6d063          	bge	a3,a1,2204 <display_putchar+0x104>
    21a8:	00df9f33          	sll	t5,t6,a3
    21ac:	00050893          	mv	a7,a0
    21b0:	00000613          	li	a2,0
    21b4:	03c0006f          	j	21f0 <display_putchar+0xf0>
    21b8:	f608c783          	lbu	a5,-160(a7)
    21bc:	01e7f7b3          	and	a5,a5,t5
    21c0:	02078e63          	beqz	a5,21fc <display_putchar+0xfc>
    21c4:	d5144e83          	lbu	t4,-687(s0) # 5d51 <front_color>
    21c8:	d5872783          	lw	a5,-680(a4)
    21cc:	d54e2303          	lw	t1,-684(t3)
    21d0:	00188893          	addi	a7,a7,1
    21d4:	00f607b3          	add	a5,a2,a5
    21d8:	00779793          	slli	a5,a5,0x7
    21dc:	00668333          	add	t1,a3,t1
    21e0:	006787b3          	add	a5,a5,t1
    21e4:	00f287b3          	add	a5,t0,a5
    21e8:	01d78023          	sb	t4,0(a5)
    21ec:	00160613          	addi	a2,a2,1
    21f0:	fd0644e3          	blt	a2,a6,21b8 <display_putchar+0xb8>
    21f4:	00168693          	addi	a3,a3,1
    21f8:	fadff06f          	j	21a4 <display_putchar+0xa4>
    21fc:	d503ce83          	lbu	t4,-688(t2) # 5d50 <back_color>
    2200:	fc9ff06f          	j	21c8 <display_putchar+0xc8>
    2204:	d5872783          	lw	a5,-680(a4)
    2208:	07f00693          	li	a3,127
    220c:	00578793          	addi	a5,a5,5
    2210:	00f6c663          	blt	a3,a5,221c <display_putchar+0x11c>
    2214:	d4f72c23          	sw	a5,-680(a4)
    2218:	0240006f          	j	223c <display_putchar+0x13c>
    221c:	d4072c23          	sw	zero,-680(a4)
    2220:	00006737          	lui	a4,0x6
    2224:	d5472783          	lw	a5,-684(a4) # 5d54 <cursor_y>
    2228:	00878793          	addi	a5,a5,8
    222c:	d4f72a23          	sw	a5,-684(a4)
    2230:	00f6d663          	bge	a3,a5,223c <display_putchar+0x13c>
    2234:	000067b7          	lui	a5,0x6
    2238:	d407aa23          	sw	zero,-684(a5) # 5d54 <cursor_y>
    223c:	00c12403          	lw	s0,12(sp)
    2240:	01010113          	addi	sp,sp,16
    2244:	00008067          	ret

00002248 <print_string>:
    2248:	ff010113          	addi	sp,sp,-16
    224c:	00812423          	sw	s0,8(sp)
    2250:	00912223          	sw	s1,4(sp)
    2254:	00112623          	sw	ra,12(sp)
    2258:	00050413          	mv	s0,a0
    225c:	000064b7          	lui	s1,0x6
    2260:	00044503          	lbu	a0,0(s0)
    2264:	00051c63          	bnez	a0,227c <print_string+0x34>
    2268:	00c12083          	lw	ra,12(sp)
    226c:	00812403          	lw	s0,8(sp)
    2270:	00412483          	lw	s1,4(sp)
    2274:	01010113          	addi	sp,sp,16
    2278:	00008067          	ret
    227c:	d5c4a783          	lw	a5,-676(s1) # 5d5c <f_putchar>
    2280:	00140413          	addi	s0,s0,1
    2284:	000780e7          	jalr	a5
    2288:	fd9ff06f          	j	2260 <print_string+0x18>

0000228c <print_dec>:
    228c:	ef010113          	addi	sp,sp,-272
    2290:	10812423          	sw	s0,264(sp)
    2294:	10912223          	sw	s1,260(sp)
    2298:	10112623          	sw	ra,268(sp)
    229c:	11212023          	sw	s2,256(sp)
    22a0:	00050413          	mv	s0,a0
    22a4:	000064b7          	lui	s1,0x6
    22a8:	08045063          	bgez	s0,2328 <print_dec+0x9c>
    22ac:	d5c4a783          	lw	a5,-676(s1) # 5d5c <f_putchar>
    22b0:	02d00513          	li	a0,45
    22b4:	40800433          	neg	s0,s0
    22b8:	000780e7          	jalr	a5
    22bc:	fedff06f          	j	22a8 <print_dec+0x1c>
    22c0:	00040513          	mv	a0,s0
    22c4:	00a00593          	li	a1,10
    22c8:	00000097          	auipc	ra,0x0
    22cc:	a24080e7          	jalr	-1500(ra) # 1cec <__divsi3>
    22d0:	00251793          	slli	a5,a0,0x2
    22d4:	00f507b3          	add	a5,a0,a5
    22d8:	00179793          	slli	a5,a5,0x1
    22dc:	40f40433          	sub	s0,s0,a5
    22e0:	00148493          	addi	s1,s1,1
    22e4:	fe848fa3          	sb	s0,-1(s1)
    22e8:	00050413          	mv	s0,a0
    22ec:	fc041ae3          	bnez	s0,22c0 <print_dec+0x34>
    22f0:	fd2488e3          	beq	s1,s2,22c0 <print_dec+0x34>
    22f4:	00006437          	lui	s0,0x6
    22f8:	fff4c503          	lbu	a0,-1(s1)
    22fc:	d5c42783          	lw	a5,-676(s0) # 5d5c <f_putchar>
    2300:	fff48493          	addi	s1,s1,-1
    2304:	03050513          	addi	a0,a0,48
    2308:	000780e7          	jalr	a5
    230c:	ff2496e3          	bne	s1,s2,22f8 <print_dec+0x6c>
    2310:	10c12083          	lw	ra,268(sp)
    2314:	10812403          	lw	s0,264(sp)
    2318:	10412483          	lw	s1,260(sp)
    231c:	10012903          	lw	s2,256(sp)
    2320:	11010113          	addi	sp,sp,272
    2324:	00008067          	ret
    2328:	00010493          	mv	s1,sp
    232c:	00010913          	mv	s2,sp
    2330:	fbdff06f          	j	22ec <print_dec+0x60>

00002334 <print_hex_digits>:
    2334:	fe010113          	addi	sp,sp,-32
    2338:	00812c23          	sw	s0,24(sp)
    233c:	00912a23          	sw	s1,20(sp)
    2340:	fff58413          	addi	s0,a1,-1
    2344:	000064b7          	lui	s1,0x6
    2348:	01212823          	sw	s2,16(sp)
    234c:	01312623          	sw	s3,12(sp)
    2350:	00112e23          	sw	ra,28(sp)
    2354:	00050993          	mv	s3,a0
    2358:	00241413          	slli	s0,s0,0x2
    235c:	ad848493          	addi	s1,s1,-1320 # 5ad8 <LEDS+0x214>
    2360:	00006937          	lui	s2,0x6
    2364:	02045063          	bgez	s0,2384 <print_hex_digits+0x50>
    2368:	01c12083          	lw	ra,28(sp)
    236c:	01812403          	lw	s0,24(sp)
    2370:	01412483          	lw	s1,20(sp)
    2374:	01012903          	lw	s2,16(sp)
    2378:	00c12983          	lw	s3,12(sp)
    237c:	02010113          	addi	sp,sp,32
    2380:	00008067          	ret
    2384:	0089d7b3          	srl	a5,s3,s0
    2388:	00f7f793          	andi	a5,a5,15
    238c:	00f487b3          	add	a5,s1,a5
    2390:	d5c92703          	lw	a4,-676(s2) # 5d5c <f_putchar>
    2394:	0007c503          	lbu	a0,0(a5)
    2398:	ffc40413          	addi	s0,s0,-4
    239c:	000700e7          	jalr	a4
    23a0:	fc5ff06f          	j	2364 <print_hex_digits+0x30>

000023a4 <print_hex>:
    23a4:	00800593          	li	a1,8
    23a8:	00000317          	auipc	t1,0x0
    23ac:	f8c30067          	jr	-116(t1) # 2334 <print_hex_digits>

000023b0 <printf>:
    23b0:	fb010113          	addi	sp,sp,-80
    23b4:	04f12223          	sw	a5,68(sp)
    23b8:	03410793          	addi	a5,sp,52
    23bc:	02812423          	sw	s0,40(sp)
    23c0:	02912223          	sw	s1,36(sp)
    23c4:	03212023          	sw	s2,32(sp)
    23c8:	01312e23          	sw	s3,28(sp)
    23cc:	01412c23          	sw	s4,24(sp)
    23d0:	01512a23          	sw	s5,20(sp)
    23d4:	02112623          	sw	ra,44(sp)
    23d8:	01612823          	sw	s6,16(sp)
    23dc:	00050413          	mv	s0,a0
    23e0:	02b12a23          	sw	a1,52(sp)
    23e4:	02c12c23          	sw	a2,56(sp)
    23e8:	02d12e23          	sw	a3,60(sp)
    23ec:	04e12023          	sw	a4,64(sp)
    23f0:	05012423          	sw	a6,72(sp)
    23f4:	05112623          	sw	a7,76(sp)
    23f8:	00f12623          	sw	a5,12(sp)
    23fc:	02500913          	li	s2,37
    2400:	000069b7          	lui	s3,0x6
    2404:	06400493          	li	s1,100
    2408:	07300a13          	li	s4,115
    240c:	06200a93          	li	s5,98
    2410:	00044503          	lbu	a0,0(s0)
    2414:	02051663          	bnez	a0,2440 <printf+0x90>
    2418:	02c12083          	lw	ra,44(sp)
    241c:	02812403          	lw	s0,40(sp)
    2420:	02412483          	lw	s1,36(sp)
    2424:	02012903          	lw	s2,32(sp)
    2428:	01c12983          	lw	s3,28(sp)
    242c:	01812a03          	lw	s4,24(sp)
    2430:	01412a83          	lw	s5,20(sp)
    2434:	01012b03          	lw	s6,16(sp)
    2438:	05010113          	addi	sp,sp,80
    243c:	00008067          	ret
    2440:	0d251c63          	bne	a0,s2,2518 <printf+0x168>
    2444:	00144503          	lbu	a0,1(s0)
    2448:	00140b13          	addi	s6,s0,1
    244c:	08950863          	beq	a0,s1,24dc <printf+0x12c>
    2450:	02a4e063          	bltu	s1,a0,2470 <printf+0xc0>
    2454:	07550463          	beq	a0,s5,24bc <printf+0x10c>
    2458:	06300793          	li	a5,99
    245c:	08f50e63          	beq	a0,a5,24f8 <printf+0x148>
    2460:	000067b7          	lui	a5,0x6
    2464:	d5c7a783          	lw	a5,-676(a5) # 5d5c <f_putchar>
    2468:	000780e7          	jalr	a5
    246c:	0440006f          	j	24b0 <printf+0x100>
    2470:	03450463          	beq	a0,s4,2498 <printf+0xe8>
    2474:	07800793          	li	a5,120
    2478:	fef514e3          	bne	a0,a5,2460 <printf+0xb0>
    247c:	00c12783          	lw	a5,12(sp)
    2480:	0007a503          	lw	a0,0(a5)
    2484:	00478713          	addi	a4,a5,4
    2488:	00e12623          	sw	a4,12(sp)
    248c:	00000097          	auipc	ra,0x0
    2490:	f18080e7          	jalr	-232(ra) # 23a4 <print_hex>
    2494:	01c0006f          	j	24b0 <printf+0x100>
    2498:	00c12783          	lw	a5,12(sp)
    249c:	0007a503          	lw	a0,0(a5)
    24a0:	00478713          	addi	a4,a5,4
    24a4:	00e12623          	sw	a4,12(sp)
    24a8:	00000097          	auipc	ra,0x0
    24ac:	da0080e7          	jalr	-608(ra) # 2248 <print_string>
    24b0:	000b0413          	mv	s0,s6
    24b4:	00140413          	addi	s0,s0,1
    24b8:	f59ff06f          	j	2410 <printf+0x60>
    24bc:	00c12783          	lw	a5,12(sp)
    24c0:	00200593          	li	a1,2
    24c4:	0007a503          	lw	a0,0(a5)
    24c8:	00478713          	addi	a4,a5,4
    24cc:	00e12623          	sw	a4,12(sp)
    24d0:	00000097          	auipc	ra,0x0
    24d4:	e64080e7          	jalr	-412(ra) # 2334 <print_hex_digits>
    24d8:	fd9ff06f          	j	24b0 <printf+0x100>
    24dc:	00c12783          	lw	a5,12(sp)
    24e0:	0007a503          	lw	a0,0(a5)
    24e4:	00478713          	addi	a4,a5,4
    24e8:	00e12623          	sw	a4,12(sp)
    24ec:	00000097          	auipc	ra,0x0
    24f0:	da0080e7          	jalr	-608(ra) # 228c <print_dec>
    24f4:	fbdff06f          	j	24b0 <printf+0x100>
    24f8:	000067b7          	lui	a5,0x6
    24fc:	d5c7a703          	lw	a4,-676(a5) # 5d5c <f_putchar>
    2500:	00c12783          	lw	a5,12(sp)
    2504:	0007a503          	lw	a0,0(a5)
    2508:	00478693          	addi	a3,a5,4
    250c:	00d12623          	sw	a3,12(sp)
    2510:	000700e7          	jalr	a4
    2514:	f9dff06f          	j	24b0 <printf+0x100>
    2518:	d5c9a783          	lw	a5,-676(s3) # 5d5c <f_putchar>
    251c:	000780e7          	jalr	a5
    2520:	f95ff06f          	j	24b4 <printf+0x104>

00002524 <__mulsi3>:
    2524:	00050793          	mv	a5,a0
    2528:	00000513          	li	a0,0
    252c:	00079463          	bnez	a5,2534 <__mulsi3+0x10>
    2530:	00008067          	ret
    2534:	01f79693          	slli	a3,a5,0x1f
    2538:	41f6d713          	srai	a4,a3,0x1f
    253c:	00b77733          	and	a4,a4,a1
    2540:	00e50533          	add	a0,a0,a4
    2544:	0017d793          	srli	a5,a5,0x1
    2548:	00159593          	slli	a1,a1,0x1
    254c:	fe1ff06f          	j	252c <__mulsi3+0x8>

00002550 <fat_list_insert_last>:
    2550:	00452783          	lw	a5,4(a0)
    2554:	04079263          	bnez	a5,2598 <fat_list_insert_last+0x48>
    2558:	00052783          	lw	a5,0(a0)
    255c:	00079c63          	bnez	a5,2574 <fat_list_insert_last+0x24>
    2560:	00b52023          	sw	a1,0(a0)
    2564:	00b52223          	sw	a1,4(a0)
    2568:	0005a023          	sw	zero,0(a1)
    256c:	0005a223          	sw	zero,4(a1)
    2570:	00008067          	ret
    2574:	0007a703          	lw	a4,0(a5)
    2578:	00f5a223          	sw	a5,4(a1)
    257c:	00e5a023          	sw	a4,0(a1)
    2580:	00071863          	bnez	a4,2590 <fat_list_insert_last+0x40>
    2584:	00b52023          	sw	a1,0(a0)
    2588:	00b7a023          	sw	a1,0(a5)
    258c:	00008067          	ret
    2590:	00b72223          	sw	a1,4(a4)
    2594:	ff5ff06f          	j	2588 <fat_list_insert_last+0x38>
    2598:	0047a703          	lw	a4,4(a5)
    259c:	00f5a023          	sw	a5,0(a1)
    25a0:	00e5a223          	sw	a4,4(a1)
    25a4:	00071863          	bnez	a4,25b4 <fat_list_insert_last+0x64>
    25a8:	00b52223          	sw	a1,4(a0)
    25ac:	00b7a223          	sw	a1,4(a5)
    25b0:	00008067          	ret
    25b4:	00b72023          	sw	a1,0(a4)
    25b8:	ff5ff06f          	j	25ac <fat_list_insert_last+0x5c>

000025bc <FileString_StrCmpNoCase>:
    25bc:	00050e93          	mv	t4,a0
    25c0:	00000793          	li	a5,0
    25c4:	01900e13          	li	t3,25
    25c8:	00c79663          	bne	a5,a2,25d4 <FileString_StrCmpNoCase+0x18>
    25cc:	00000513          	li	a0,0
    25d0:	00008067          	ret
    25d4:	00fe8733          	add	a4,t4,a5
    25d8:	00074803          	lbu	a6,0(a4)
    25dc:	00f58733          	add	a4,a1,a5
    25e0:	00074883          	lbu	a7,0(a4)
    25e4:	fbf80713          	addi	a4,a6,-65
    25e8:	0ff77713          	zext.b	a4,a4
    25ec:	00080693          	mv	a3,a6
    25f0:	00ee6663          	bltu	t3,a4,25fc <FileString_StrCmpNoCase+0x40>
    25f4:	02080693          	addi	a3,a6,32
    25f8:	0ff6f693          	zext.b	a3,a3
    25fc:	fbf88313          	addi	t1,a7,-65
    2600:	0ff37313          	zext.b	t1,t1
    2604:	00088713          	mv	a4,a7
    2608:	006e6663          	bltu	t3,t1,2614 <FileString_StrCmpNoCase+0x58>
    260c:	02088713          	addi	a4,a7,32
    2610:	0ff77713          	zext.b	a4,a4
    2614:	40e68533          	sub	a0,a3,a4
    2618:	00e69863          	bne	a3,a4,2628 <FileString_StrCmpNoCase+0x6c>
    261c:	00178793          	addi	a5,a5,1
    2620:	00088463          	beqz	a7,2628 <FileString_StrCmpNoCase+0x6c>
    2624:	fa0812e3          	bnez	a6,25c8 <FileString_StrCmpNoCase+0xc>
    2628:	00008067          	ret

0000262c <FileString_GetExtension>:
    262c:	00050793          	mv	a5,a0
    2630:	fff00713          	li	a4,-1
    2634:	02e00613          	li	a2,46
    2638:	0007c683          	lbu	a3,0(a5)
    263c:	00069663          	bnez	a3,2648 <FileString_GetExtension+0x1c>
    2640:	00070513          	mv	a0,a4
    2644:	00008067          	ret
    2648:	00c69463          	bne	a3,a2,2650 <FileString_GetExtension+0x24>
    264c:	40a78733          	sub	a4,a5,a0
    2650:	00178793          	addi	a5,a5,1
    2654:	fe5ff06f          	j	2638 <FileString_GetExtension+0xc>

00002658 <fatfs_fat_writeback>:
    2658:	00059e63          	bnez	a1,2674 <fatfs_fat_writeback+0x1c>
    265c:	00000513          	li	a0,0
    2660:	00008067          	ret
    2664:	00000513          	li	a0,0
    2668:	01c12083          	lw	ra,28(sp)
    266c:	02010113          	addi	sp,sp,32
    2670:	00008067          	ret
    2674:	2045a783          	lw	a5,516(a1)
    2678:	04078e63          	beqz	a5,26d4 <fatfs_fat_writeback+0x7c>
    267c:	03852683          	lw	a3,56(a0)
    2680:	00050793          	mv	a5,a0
    2684:	04068663          	beqz	a3,26d0 <fatfs_fat_writeback+0x78>
    2688:	0147a703          	lw	a4,20(a5)
    268c:	2005a503          	lw	a0,512(a1)
    2690:	0207a803          	lw	a6,32(a5)
    2694:	00100613          	li	a2,1
    2698:	fe010113          	addi	sp,sp,-32
    269c:	40e607b3          	sub	a5,a2,a4
    26a0:	00112e23          	sw	ra,28(sp)
    26a4:	00a787b3          	add	a5,a5,a0
    26a8:	00f87663          	bgeu	a6,a5,26b4 <fatfs_fat_writeback+0x5c>
    26ac:	01070733          	add	a4,a4,a6
    26b0:	40a70633          	sub	a2,a4,a0
    26b4:	00b12623          	sw	a1,12(sp)
    26b8:	000680e7          	jalr	a3
    26bc:	fa0504e3          	beqz	a0,2664 <fatfs_fat_writeback+0xc>
    26c0:	00c12583          	lw	a1,12(sp)
    26c4:	00100513          	li	a0,1
    26c8:	2005a223          	sw	zero,516(a1)
    26cc:	f9dff06f          	j	2668 <fatfs_fat_writeback+0x10>
    26d0:	2005a223          	sw	zero,516(a1)
    26d4:	00100513          	li	a0,1
    26d8:	00008067          	ret

000026dc <fatfs_fat_read_sector>:
    26dc:	fe010113          	addi	sp,sp,-32
    26e0:	01212823          	sw	s2,16(sp)
    26e4:	25452903          	lw	s2,596(a0)
    26e8:	00812c23          	sw	s0,24(sp)
    26ec:	00112e23          	sw	ra,28(sp)
    26f0:	00912a23          	sw	s1,20(sp)
    26f4:	01312623          	sw	s3,12(sp)
    26f8:	00000413          	li	s0,0
    26fc:	04091463          	bnez	s2,2744 <fatfs_fat_read_sector+0x68>
    2700:	25452783          	lw	a5,596(a0)
    2704:	00058493          	mv	s1,a1
    2708:	00050993          	mv	s3,a0
    270c:	20f42623          	sw	a5,524(s0)
    2710:	20442783          	lw	a5,516(s0)
    2714:	24852a23          	sw	s0,596(a0)
    2718:	08079863          	bnez	a5,27a8 <fatfs_fat_read_sector+0xcc>
    271c:	0349a783          	lw	a5,52(s3)
    2720:	20942023          	sw	s1,512(s0)
    2724:	00100613          	li	a2,1
    2728:	00040593          	mv	a1,s0
    272c:	00048513          	mv	a0,s1
    2730:	000780e7          	jalr	a5
    2734:	08051463          	bnez	a0,27bc <fatfs_fat_read_sector+0xe0>
    2738:	fff00793          	li	a5,-1
    273c:	20f42023          	sw	a5,512(s0)
    2740:	0480006f          	j	2788 <fatfs_fat_read_sector+0xac>
    2744:	20092783          	lw	a5,512(s2)
    2748:	00f5e663          	bltu	a1,a5,2754 <fatfs_fat_read_sector+0x78>
    274c:	00178713          	addi	a4,a5,1
    2750:	02e5e463          	bltu	a1,a4,2778 <fatfs_fat_read_sector+0x9c>
    2754:	20c92783          	lw	a5,524(s2)
    2758:	00079663          	bnez	a5,2764 <fatfs_fat_read_sector+0x88>
    275c:	00040a63          	beqz	s0,2770 <fatfs_fat_read_sector+0x94>
    2760:	20042623          	sw	zero,524(s0)
    2764:	00090413          	mv	s0,s2
    2768:	20c92903          	lw	s2,524(s2)
    276c:	f91ff06f          	j	26fc <fatfs_fat_read_sector+0x20>
    2770:	24052a23          	sw	zero,596(a0)
    2774:	ff1ff06f          	j	2764 <fatfs_fat_read_sector+0x88>
    2778:	40f585b3          	sub	a1,a1,a5
    277c:	00959593          	slli	a1,a1,0x9
    2780:	00b905b3          	add	a1,s2,a1
    2784:	20b92423          	sw	a1,520(s2)
    2788:	01c12083          	lw	ra,28(sp)
    278c:	01812403          	lw	s0,24(sp)
    2790:	01412483          	lw	s1,20(sp)
    2794:	00c12983          	lw	s3,12(sp)
    2798:	00090513          	mv	a0,s2
    279c:	01012903          	lw	s2,16(sp)
    27a0:	02010113          	addi	sp,sp,32
    27a4:	00008067          	ret
    27a8:	00040593          	mv	a1,s0
    27ac:	00000097          	auipc	ra,0x0
    27b0:	eac080e7          	jalr	-340(ra) # 2658 <fatfs_fat_writeback>
    27b4:	f60514e3          	bnez	a0,271c <fatfs_fat_read_sector+0x40>
    27b8:	fd1ff06f          	j	2788 <fatfs_fat_read_sector+0xac>
    27bc:	20842423          	sw	s0,520(s0)
    27c0:	00040913          	mv	s2,s0
    27c4:	fc5ff06f          	j	2788 <fatfs_fat_read_sector+0xac>

000027c8 <_allocate_file>:
    27c8:	000067b7          	lui	a5,0x6
    27cc:	d6078793          	addi	a5,a5,-672 # 5d60 <_free_file_list>
    27d0:	0007a583          	lw	a1,0(a5)
    27d4:	06058263          	beqz	a1,2838 <_allocate_file+0x70>
    27d8:	0005a703          	lw	a4,0(a1)
    27dc:	fe010113          	addi	sp,sp,-32
    27e0:	00112e23          	sw	ra,28(sp)
    27e4:	0045a683          	lw	a3,4(a1)
    27e8:	04071063          	bnez	a4,2828 <_allocate_file+0x60>
    27ec:	00d7a023          	sw	a3,0(a5)
    27f0:	0045a683          	lw	a3,4(a1)
    27f4:	02069e63          	bnez	a3,2830 <_allocate_file+0x68>
    27f8:	00e7a223          	sw	a4,4(a5)
    27fc:	00006537          	lui	a0,0x6
    2800:	d6850513          	addi	a0,a0,-664 # 5d68 <_open_file_list>
    2804:	00b12623          	sw	a1,12(sp)
    2808:	00000097          	auipc	ra,0x0
    280c:	d48080e7          	jalr	-696(ra) # 2550 <fat_list_insert_last>
    2810:	00c12583          	lw	a1,12(sp)
    2814:	01c12083          	lw	ra,28(sp)
    2818:	bc458593          	addi	a1,a1,-1084
    281c:	00058513          	mv	a0,a1
    2820:	02010113          	addi	sp,sp,32
    2824:	00008067          	ret
    2828:	00d72223          	sw	a3,4(a4)
    282c:	fc5ff06f          	j	27f0 <_allocate_file+0x28>
    2830:	00e6a023          	sw	a4,0(a3)
    2834:	fc9ff06f          	j	27fc <_allocate_file+0x34>
    2838:	00058513          	mv	a0,a1
    283c:	00008067          	ret

00002840 <_free_file>:
    2840:	43c52783          	lw	a5,1084(a0)
    2844:	44052703          	lw	a4,1088(a0)
    2848:	43c50593          	addi	a1,a0,1084
    284c:	02079663          	bnez	a5,2878 <_free_file+0x38>
    2850:	000066b7          	lui	a3,0x6
    2854:	d6e6a423          	sw	a4,-664(a3) # 5d68 <_open_file_list>
    2858:	44052703          	lw	a4,1088(a0)
    285c:	02071263          	bnez	a4,2880 <_free_file+0x40>
    2860:	00006737          	lui	a4,0x6
    2864:	d6f72623          	sw	a5,-660(a4) # 5d6c <_open_file_list+0x4>
    2868:	00006537          	lui	a0,0x6
    286c:	d6050513          	addi	a0,a0,-672 # 5d60 <_free_file_list>
    2870:	00000317          	auipc	t1,0x0
    2874:	ce030067          	jr	-800(t1) # 2550 <fat_list_insert_last>
    2878:	00e7a223          	sw	a4,4(a5)
    287c:	fddff06f          	j	2858 <_free_file+0x18>
    2880:	00f72023          	sw	a5,0(a4)
    2884:	fe5ff06f          	j	2868 <_free_file+0x28>

00002888 <fatfs_lba_of_cluster>:
    2888:	ff010113          	addi	sp,sp,-16
    288c:	00812423          	sw	s0,8(sp)
    2890:	00112623          	sw	ra,12(sp)
    2894:	00050413          	mv	s0,a0
    2898:	ffe58513          	addi	a0,a1,-2
    289c:	00044583          	lbu	a1,0(s0)
    28a0:	00000097          	auipc	ra,0x0
    28a4:	c84080e7          	jalr	-892(ra) # 2524 <__mulsi3>
    28a8:	00442783          	lw	a5,4(s0)
    28ac:	00f50533          	add	a0,a0,a5
    28b0:	03042783          	lw	a5,48(s0)
    28b4:	00079863          	bnez	a5,28c4 <fatfs_lba_of_cluster+0x3c>
    28b8:	02845783          	lhu	a5,40(s0)
    28bc:	4047d793          	srai	a5,a5,0x4
    28c0:	00f50533          	add	a0,a0,a5
    28c4:	00c12083          	lw	ra,12(sp)
    28c8:	00812403          	lw	s0,8(sp)
    28cc:	01010113          	addi	sp,sp,16
    28d0:	00008067          	ret

000028d4 <fatfs_sector_read>:
    28d4:	03452783          	lw	a5,52(a0)
    28d8:	00058713          	mv	a4,a1
    28dc:	00070513          	mv	a0,a4
    28e0:	00060593          	mv	a1,a2
    28e4:	00068613          	mv	a2,a3
    28e8:	00078067          	jr	a5

000028ec <fatfs_sector_write>:
    28ec:	03852783          	lw	a5,56(a0)
    28f0:	00058713          	mv	a4,a1
    28f4:	00070513          	mv	a0,a4
    28f8:	00060593          	mv	a1,a2
    28fc:	00068613          	mv	a2,a3
    2900:	00078067          	jr	a5

00002904 <fatfs_write_sector>:
    2904:	03852703          	lw	a4,56(a0)
    2908:	0a070463          	beqz	a4,29b0 <fatfs_write_sector+0xac>
    290c:	03052883          	lw	a7,48(a0)
    2910:	00050793          	mv	a5,a0
    2914:	0115e833          	or	a6,a1,a7
    2918:	02081e63          	bnez	a6,2954 <fatfs_write_sector+0x50>
    291c:	01052583          	lw	a1,16(a0)
    2920:	08b67863          	bgeu	a2,a1,29b0 <fatfs_write_sector+0xac>
    2924:	01c52503          	lw	a0,28(a0)
    2928:	00c7a583          	lw	a1,12(a5)
    292c:	00b50533          	add	a0,a0,a1
    2930:	00c50533          	add	a0,a0,a2
    2934:	00068863          	beqz	a3,2944 <fatfs_write_sector+0x40>
    2938:	00100613          	li	a2,1
    293c:	00068593          	mv	a1,a3
    2940:	00070067          	jr	a4
    2944:	24a7a223          	sw	a0,580(a5)
    2948:	00100613          	li	a2,1
    294c:	04478593          	addi	a1,a5,68
    2950:	ff1ff06f          	j	2940 <fatfs_write_sector+0x3c>
    2954:	fe010113          	addi	sp,sp,-32
    2958:	00e12623          	sw	a4,12(sp)
    295c:	00d12423          	sw	a3,8(sp)
    2960:	00c12223          	sw	a2,4(sp)
    2964:	00112e23          	sw	ra,28(sp)
    2968:	00a12023          	sw	a0,0(sp)
    296c:	00000097          	auipc	ra,0x0
    2970:	f1c080e7          	jalr	-228(ra) # 2888 <fatfs_lba_of_cluster>
    2974:	00412603          	lw	a2,4(sp)
    2978:	00812683          	lw	a3,8(sp)
    297c:	00012783          	lw	a5,0(sp)
    2980:	00c12703          	lw	a4,12(sp)
    2984:	00a60533          	add	a0,a2,a0
    2988:	00068c63          	beqz	a3,29a0 <fatfs_write_sector+0x9c>
    298c:	00100613          	li	a2,1
    2990:	00068593          	mv	a1,a3
    2994:	01c12083          	lw	ra,28(sp)
    2998:	02010113          	addi	sp,sp,32
    299c:	fa5ff06f          	j	2940 <fatfs_write_sector+0x3c>
    29a0:	24a7a223          	sw	a0,580(a5)
    29a4:	00100613          	li	a2,1
    29a8:	04478593          	addi	a1,a5,68
    29ac:	fe9ff06f          	j	2994 <fatfs_write_sector+0x90>
    29b0:	00000513          	li	a0,0
    29b4:	00008067          	ret

000029b8 <fl_init>:
    29b8:	ff010113          	addi	sp,sp,-16
    29bc:	00006537          	lui	a0,0x6
    29c0:	000067b7          	lui	a5,0x6
    29c4:	000075b7          	lui	a1,0x7
    29c8:	00112623          	sw	ra,12(sp)
    29cc:	d6050513          	addi	a0,a0,-672 # 5d60 <_free_file_list>
    29d0:	d6878793          	addi	a5,a5,-664 # 5d68 <_open_file_list>
    29d4:	9cc58593          	addi	a1,a1,-1588 # 69cc <_files+0x43c>
    29d8:	00052223          	sw	zero,4(a0)
    29dc:	00052023          	sw	zero,0(a0)
    29e0:	0007a223          	sw	zero,4(a5)
    29e4:	0007a023          	sw	zero,0(a5)
    29e8:	00000097          	auipc	ra,0x0
    29ec:	b68080e7          	jalr	-1176(ra) # 2550 <fat_list_insert_last>
    29f0:	000067b7          	lui	a5,0x6
    29f4:	000075b7          	lui	a1,0x7
    29f8:	d6078513          	addi	a0,a5,-672 # 5d60 <_free_file_list>
    29fc:	e1058593          	addi	a1,a1,-496 # 6e10 <_files+0x880>
    2a00:	00000097          	auipc	ra,0x0
    2a04:	b50080e7          	jalr	-1200(ra) # 2550 <fat_list_insert_last>
    2a08:	00c12083          	lw	ra,12(sp)
    2a0c:	000067b7          	lui	a5,0x6
    2a10:	00100713          	li	a4,1
    2a14:	d6e7aa23          	sw	a4,-652(a5) # 5d74 <_filelib_init>
    2a18:	01010113          	addi	sp,sp,16
    2a1c:	00008067          	ret

00002a20 <fl_closedir>:
    2a20:	00000513          	li	a0,0
    2a24:	00008067          	ret

00002a28 <fatfs_lfn_cache_entry>:
    2a28:	0005c783          	lbu	a5,0(a1)
    2a2c:	01300693          	li	a3,19
    2a30:	01f7f793          	andi	a5,a5,31
    2a34:	fff78713          	addi	a4,a5,-1
    2a38:	0ff77613          	zext.b	a2,a4
    2a3c:	0ac6ea63          	bltu	a3,a2,2af0 <fatfs_lfn_cache_entry+0xc8>
    2a40:	10554683          	lbu	a3,261(a0)
    2a44:	00069463          	bnez	a3,2a4c <fatfs_lfn_cache_entry+0x24>
    2a48:	10f502a3          	sb	a5,261(a0)
    2a4c:	00171793          	slli	a5,a4,0x1
    2a50:	00e787b3          	add	a5,a5,a4
    2a54:	0015c683          	lbu	a3,1(a1)
    2a58:	00279793          	slli	a5,a5,0x2
    2a5c:	00e787b3          	add	a5,a5,a4
    2a60:	00f50533          	add	a0,a0,a5
    2a64:	00d50023          	sb	a3,0(a0)
    2a68:	0035c783          	lbu	a5,3(a1)
    2a6c:	0ff00713          	li	a4,255
    2a70:	02000693          	li	a3,32
    2a74:	00f500a3          	sb	a5,1(a0)
    2a78:	0055c783          	lbu	a5,5(a1)
    2a7c:	00f50123          	sb	a5,2(a0)
    2a80:	0075c783          	lbu	a5,7(a1)
    2a84:	00f501a3          	sb	a5,3(a0)
    2a88:	0095c783          	lbu	a5,9(a1)
    2a8c:	00f50223          	sb	a5,4(a0)
    2a90:	00e5c783          	lbu	a5,14(a1)
    2a94:	00f502a3          	sb	a5,5(a0)
    2a98:	0105c783          	lbu	a5,16(a1)
    2a9c:	00f50323          	sb	a5,6(a0)
    2aa0:	0125c783          	lbu	a5,18(a1)
    2aa4:	00f503a3          	sb	a5,7(a0)
    2aa8:	0145c783          	lbu	a5,20(a1)
    2aac:	00f50423          	sb	a5,8(a0)
    2ab0:	0165c783          	lbu	a5,22(a1)
    2ab4:	00f504a3          	sb	a5,9(a0)
    2ab8:	0185c783          	lbu	a5,24(a1)
    2abc:	00f50523          	sb	a5,10(a0)
    2ac0:	01c5c783          	lbu	a5,28(a1)
    2ac4:	00f505a3          	sb	a5,11(a0)
    2ac8:	01e5c783          	lbu	a5,30(a1)
    2acc:	00f50623          	sb	a5,12(a0)
    2ad0:	00d00793          	li	a5,13
    2ad4:	00054603          	lbu	a2,0(a0)
    2ad8:	00e61463          	bne	a2,a4,2ae0 <fatfs_lfn_cache_entry+0xb8>
    2adc:	00d50023          	sb	a3,0(a0)
    2ae0:	fff78793          	addi	a5,a5,-1
    2ae4:	0ff7f793          	zext.b	a5,a5
    2ae8:	00150513          	addi	a0,a0,1
    2aec:	fe0794e3          	bnez	a5,2ad4 <fatfs_lfn_cache_entry+0xac>
    2af0:	00008067          	ret

00002af4 <fatfs_lfn_cache_get>:
    2af4:	10554703          	lbu	a4,261(a0)
    2af8:	01400793          	li	a5,20
    2afc:	00f71663          	bne	a4,a5,2b08 <fatfs_lfn_cache_get+0x14>
    2b00:	10050223          	sb	zero,260(a0)
    2b04:	00008067          	ret
    2b08:	02070063          	beqz	a4,2b28 <fatfs_lfn_cache_get+0x34>
    2b0c:	00171793          	slli	a5,a4,0x1
    2b10:	00e787b3          	add	a5,a5,a4
    2b14:	00279793          	slli	a5,a5,0x2
    2b18:	00e787b3          	add	a5,a5,a4
    2b1c:	00f507b3          	add	a5,a0,a5
    2b20:	00078023          	sb	zero,0(a5)
    2b24:	00008067          	ret
    2b28:	00050023          	sb	zero,0(a0)
    2b2c:	00008067          	ret

00002b30 <fatfs_entry_lfn_text>:
    2b30:	00b54503          	lbu	a0,11(a0)
    2b34:	00f57513          	andi	a0,a0,15
    2b38:	ff150513          	addi	a0,a0,-15
    2b3c:	00153513          	seqz	a0,a0
    2b40:	00008067          	ret

00002b44 <fatfs_entry_lfn_invalid>:
    2b44:	00054783          	lbu	a5,0(a0)
    2b48:	f1b78713          	addi	a4,a5,-229
    2b4c:	02070263          	beqz	a4,2b70 <fatfs_entry_lfn_invalid+0x2c>
    2b50:	02078063          	beqz	a5,2b70 <fatfs_entry_lfn_invalid+0x2c>
    2b54:	00b54783          	lbu	a5,11(a0)
    2b58:	00800713          	li	a4,8
    2b5c:	00100513          	li	a0,1
    2b60:	00e78a63          	beq	a5,a4,2b74 <fatfs_entry_lfn_invalid+0x30>
    2b64:	0067f793          	andi	a5,a5,6
    2b68:	00f03533          	snez	a0,a5
    2b6c:	00008067          	ret
    2b70:	00100513          	li	a0,1
    2b74:	00008067          	ret

00002b78 <fatfs_entry_lfn_exists>:
    2b78:	00b5c783          	lbu	a5,11(a1)
    2b7c:	00f00713          	li	a4,15
    2b80:	04e78063          	beq	a5,a4,2bc0 <fatfs_entry_lfn_exists+0x48>
    2b84:	0005c683          	lbu	a3,0(a1)
    2b88:	f1b68713          	addi	a4,a3,-229
    2b8c:	00e03733          	snez	a4,a4
    2b90:	00d036b3          	snez	a3,a3
    2b94:	00d77733          	and	a4,a4,a3
    2b98:	02070463          	beqz	a4,2bc0 <fatfs_entry_lfn_exists+0x48>
    2b9c:	ff878713          	addi	a4,a5,-8
    2ba0:	02070063          	beqz	a4,2bc0 <fatfs_entry_lfn_exists+0x48>
    2ba4:	0067f713          	andi	a4,a5,6
    2ba8:	00000793          	li	a5,0
    2bac:	00071663          	bnez	a4,2bb8 <fatfs_entry_lfn_exists+0x40>
    2bb0:	10554783          	lbu	a5,261(a0)
    2bb4:	00f037b3          	snez	a5,a5
    2bb8:	00078513          	mv	a0,a5
    2bbc:	00008067          	ret
    2bc0:	00000793          	li	a5,0
    2bc4:	ff5ff06f          	j	2bb8 <fatfs_entry_lfn_exists+0x40>

00002bc8 <fatfs_entry_sfn_only>:
    2bc8:	00b54783          	lbu	a5,11(a0)
    2bcc:	00f00713          	li	a4,15
    2bd0:	02e78863          	beq	a5,a4,2c00 <fatfs_entry_sfn_only+0x38>
    2bd4:	00054683          	lbu	a3,0(a0)
    2bd8:	f1b68713          	addi	a4,a3,-229
    2bdc:	00e03733          	snez	a4,a4
    2be0:	00d036b3          	snez	a3,a3
    2be4:	00d77733          	and	a4,a4,a3
    2be8:	00070c63          	beqz	a4,2c00 <fatfs_entry_sfn_only+0x38>
    2bec:	ff878713          	addi	a4,a5,-8
    2bf0:	00070863          	beqz	a4,2c00 <fatfs_entry_sfn_only+0x38>
    2bf4:	0067f513          	andi	a0,a5,6
    2bf8:	00153513          	seqz	a0,a0
    2bfc:	00008067          	ret
    2c00:	00000513          	li	a0,0
    2c04:	00008067          	ret

00002c08 <fatfs_entry_is_dir>:
    2c08:	00b54503          	lbu	a0,11(a0)
    2c0c:	00455513          	srli	a0,a0,0x4
    2c10:	00157513          	andi	a0,a0,1
    2c14:	00008067          	ret

00002c18 <fatfs_lfn_entries_required>:
    2c18:	ff010113          	addi	sp,sp,-16
    2c1c:	00112623          	sw	ra,12(sp)
    2c20:	fffff097          	auipc	ra,0xfffff
    2c24:	1c0080e7          	jalr	448(ra) # 1de0 <strlen>
    2c28:	00050a63          	beqz	a0,2c3c <fatfs_lfn_entries_required+0x24>
    2c2c:	00d00593          	li	a1,13
    2c30:	00c50513          	addi	a0,a0,12
    2c34:	fffff097          	auipc	ra,0xfffff
    2c38:	0b8080e7          	jalr	184(ra) # 1cec <__divsi3>
    2c3c:	00c12083          	lw	ra,12(sp)
    2c40:	01010113          	addi	sp,sp,16
    2c44:	00008067          	ret

00002c48 <fatfs_filename_to_lfn>:
    2c48:	f9010113          	addi	sp,sp,-112
    2c4c:	06812423          	sw	s0,104(sp)
    2c50:	00058413          	mv	s0,a1
    2c54:	000065b7          	lui	a1,0x6
    2c58:	d0058593          	addi	a1,a1,-768 # 5d00 <font+0x1e0>
    2c5c:	06912223          	sw	s1,100(sp)
    2c60:	05312e23          	sw	s3,92(sp)
    2c64:	00060493          	mv	s1,a2
    2c68:	00050993          	mv	s3,a0
    2c6c:	03400613          	li	a2,52
    2c70:	01c10513          	addi	a0,sp,28
    2c74:	00d12623          	sw	a3,12(sp)
    2c78:	06112623          	sw	ra,108(sp)
    2c7c:	07212023          	sw	s2,96(sp)
    2c80:	05412c23          	sw	s4,88(sp)
    2c84:	fffff097          	auipc	ra,0xfffff
    2c88:	138080e7          	jalr	312(ra) # 1dbc <memcpy>
    2c8c:	00098513          	mv	a0,s3
    2c90:	fffff097          	auipc	ra,0xfffff
    2c94:	150080e7          	jalr	336(ra) # 1de0 <strlen>
    2c98:	00050913          	mv	s2,a0
    2c9c:	00098513          	mv	a0,s3
    2ca0:	00000097          	auipc	ra,0x0
    2ca4:	f78080e7          	jalr	-136(ra) # 2c18 <fatfs_lfn_entries_required>
    2ca8:	00050a13          	mv	s4,a0
    2cac:	02000613          	li	a2,32
    2cb0:	00000593          	li	a1,0
    2cb4:	00040513          	mv	a0,s0
    2cb8:	fffff097          	auipc	ra,0xfffff
    2cbc:	0e8080e7          	jalr	232(ra) # 1da0 <memset>
    2cc0:	fffa0713          	addi	a4,s4,-1
    2cc4:	00c12683          	lw	a3,12(sp)
    2cc8:	00148793          	addi	a5,s1,1
    2ccc:	00971463          	bne	a4,s1,2cd4 <fatfs_filename_to_lfn+0x8c>
    2cd0:	0407e793          	ori	a5,a5,64
    2cd4:	00149613          	slli	a2,s1,0x1
    2cd8:	00960633          	add	a2,a2,s1
    2cdc:	00f40023          	sb	a5,0(s0)
    2ce0:	00261613          	slli	a2,a2,0x2
    2ce4:	00f00793          	li	a5,15
    2ce8:	00f405a3          	sb	a5,11(s0)
    2cec:	00d406a3          	sb	a3,13(s0)
    2cf0:	01c10793          	addi	a5,sp,28
    2cf4:	00960633          	add	a2,a2,s1
    2cf8:	fff00693          	li	a3,-1
    2cfc:	0007a703          	lw	a4,0(a5)
    2d00:	00e40733          	add	a4,s0,a4
    2d04:	05265063          	bge	a2,s2,2d44 <fatfs_filename_to_lfn+0xfc>
    2d08:	00c985b3          	add	a1,s3,a2
    2d0c:	0005c583          	lbu	a1,0(a1)
    2d10:	00b70023          	sb	a1,0(a4)
    2d14:	00478793          	addi	a5,a5,4
    2d18:	05010713          	addi	a4,sp,80
    2d1c:	00160613          	addi	a2,a2,1
    2d20:	fce79ee3          	bne	a5,a4,2cfc <fatfs_filename_to_lfn+0xb4>
    2d24:	06c12083          	lw	ra,108(sp)
    2d28:	06812403          	lw	s0,104(sp)
    2d2c:	06412483          	lw	s1,100(sp)
    2d30:	06012903          	lw	s2,96(sp)
    2d34:	05c12983          	lw	s3,92(sp)
    2d38:	05812a03          	lw	s4,88(sp)
    2d3c:	07010113          	addi	sp,sp,112
    2d40:	00008067          	ret
    2d44:	01261663          	bne	a2,s2,2d50 <fatfs_filename_to_lfn+0x108>
    2d48:	00070023          	sb	zero,0(a4)
    2d4c:	fc9ff06f          	j	2d14 <fatfs_filename_to_lfn+0xcc>
    2d50:	00d70023          	sb	a3,0(a4)
    2d54:	00d700a3          	sb	a3,1(a4)
    2d58:	fbdff06f          	j	2d14 <fatfs_filename_to_lfn+0xcc>

00002d5c <fatfs_sfn_create_entry>:
    2d5c:	00000793          	li	a5,0
    2d60:	00b00813          	li	a6,11
    2d64:	00f508b3          	add	a7,a0,a5
    2d68:	0008c303          	lbu	t1,0(a7)
    2d6c:	00f688b3          	add	a7,a3,a5
    2d70:	00178793          	addi	a5,a5,1
    2d74:	00688023          	sb	t1,0(a7)
    2d78:	ff0796e3          	bne	a5,a6,2d64 <fatfs_sfn_create_entry+0x8>
    2d7c:	00e03733          	snez	a4,a4
    2d80:	40e00733          	neg	a4,a4
    2d84:	02000793          	li	a5,32
    2d88:	ff077713          	andi	a4,a4,-16
    2d8c:	00f70733          	add	a4,a4,a5
    2d90:	00f68823          	sb	a5,16(a3)
    2d94:	00f68923          	sb	a5,18(a3)
    2d98:	00f68c23          	sb	a5,24(a3)
    2d9c:	01065793          	srli	a5,a2,0x10
    2da0:	00f68a23          	sb	a5,20(a3)
    2da4:	01865793          	srli	a5,a2,0x18
    2da8:	00f68aa3          	sb	a5,21(a3)
    2dac:	0085d793          	srli	a5,a1,0x8
    2db0:	00c68d23          	sb	a2,26(a3)
    2db4:	00b68e23          	sb	a1,28(a3)
    2db8:	00865613          	srli	a2,a2,0x8
    2dbc:	00f68ea3          	sb	a5,29(a3)
    2dc0:	0105d793          	srli	a5,a1,0x10
    2dc4:	0185d593          	srli	a1,a1,0x18
    2dc8:	000686a3          	sb	zero,13(a3)
    2dcc:	00068723          	sb	zero,14(a3)
    2dd0:	000687a3          	sb	zero,15(a3)
    2dd4:	000688a3          	sb	zero,17(a3)
    2dd8:	000689a3          	sb	zero,19(a3)
    2ddc:	00068b23          	sb	zero,22(a3)
    2de0:	00068ba3          	sb	zero,23(a3)
    2de4:	00068ca3          	sb	zero,25(a3)
    2de8:	00e685a3          	sb	a4,11(a3)
    2dec:	00068623          	sb	zero,12(a3)
    2df0:	00c68da3          	sb	a2,27(a3)
    2df4:	00f68f23          	sb	a5,30(a3)
    2df8:	00b68fa3          	sb	a1,31(a3)
    2dfc:	00008067          	ret

00002e00 <fatfs_lfn_create_sfn>:
    2e00:	fd010113          	addi	sp,sp,-48
    2e04:	02912223          	sw	s1,36(sp)
    2e08:	00050493          	mv	s1,a0
    2e0c:	00058513          	mv	a0,a1
    2e10:	02812423          	sw	s0,40(sp)
    2e14:	01312e23          	sw	s3,28(sp)
    2e18:	00058413          	mv	s0,a1
    2e1c:	02112623          	sw	ra,44(sp)
    2e20:	03212023          	sw	s2,32(sp)
    2e24:	fffff097          	auipc	ra,0xfffff
    2e28:	fbc080e7          	jalr	-68(ra) # 1de0 <strlen>
    2e2c:	00044783          	lbu	a5,0(s0)
    2e30:	02e00993          	li	s3,46
    2e34:	15378063          	beq	a5,s3,2f74 <fatfs_lfn_create_sfn+0x174>
    2e38:	00b00613          	li	a2,11
    2e3c:	02000593          	li	a1,32
    2e40:	00050913          	mv	s2,a0
    2e44:	00048513          	mv	a0,s1
    2e48:	fffff097          	auipc	ra,0xfffff
    2e4c:	f58080e7          	jalr	-168(ra) # 1da0 <memset>
    2e50:	00300613          	li	a2,3
    2e54:	02000593          	li	a1,32
    2e58:	00c10513          	addi	a0,sp,12
    2e5c:	fffff097          	auipc	ra,0xfffff
    2e60:	f44080e7          	jalr	-188(ra) # 1da0 <memset>
    2e64:	fff00793          	li	a5,-1
    2e68:	00000713          	li	a4,0
    2e6c:	0d274263          	blt	a4,s2,2f30 <fatfs_lfn_create_sfn+0x130>
    2e70:	fff00713          	li	a4,-1
    2e74:	0ee78863          	beq	a5,a4,2f64 <fatfs_lfn_create_sfn+0x164>
    2e78:	00178713          	addi	a4,a5,1
    2e7c:	00c10693          	addi	a3,sp,12
    2e80:	00478613          	addi	a2,a5,4
    2e84:	0ce61263          	bne	a2,a4,2f48 <fatfs_lfn_create_sfn+0x148>
    2e88:	00000613          	li	a2,0
    2e8c:	00000693          	li	a3,0
    2e90:	01900813          	li	a6,25
    2e94:	00800893          	li	a7,8
    2e98:	02f6de63          	bge	a3,a5,2ed4 <fatfs_lfn_create_sfn+0xd4>
    2e9c:	00d40733          	add	a4,s0,a3
    2ea0:	00074703          	lbu	a4,0(a4)
    2ea4:	fe070513          	addi	a0,a4,-32
    2ea8:	0c050263          	beqz	a0,2f6c <fatfs_lfn_create_sfn+0x16c>
    2eac:	fd270593          	addi	a1,a4,-46
    2eb0:	0a058e63          	beqz	a1,2f6c <fatfs_lfn_create_sfn+0x16c>
    2eb4:	f9f70593          	addi	a1,a4,-97
    2eb8:	0ff5f593          	zext.b	a1,a1
    2ebc:	00c48333          	add	t1,s1,a2
    2ec0:	00160613          	addi	a2,a2,1
    2ec4:	00b86463          	bltu	a6,a1,2ecc <fatfs_lfn_create_sfn+0xcc>
    2ec8:	0ff57713          	zext.b	a4,a0
    2ecc:	00e30023          	sb	a4,0(t1)
    2ed0:	09161e63          	bne	a2,a7,2f6c <fatfs_lfn_create_sfn+0x16c>
    2ed4:	00c10793          	addi	a5,sp,12
    2ed8:	00800693          	li	a3,8
    2edc:	01900513          	li	a0,25
    2ee0:	00b00593          	li	a1,11
    2ee4:	0007c703          	lbu	a4,0(a5)
    2ee8:	f9f70613          	addi	a2,a4,-97
    2eec:	0ff67613          	zext.b	a2,a2
    2ef0:	00c56663          	bltu	a0,a2,2efc <fatfs_lfn_create_sfn+0xfc>
    2ef4:	fe070713          	addi	a4,a4,-32
    2ef8:	0ff77713          	zext.b	a4,a4
    2efc:	00d48633          	add	a2,s1,a3
    2f00:	00e60023          	sb	a4,0(a2)
    2f04:	00168693          	addi	a3,a3,1
    2f08:	00178793          	addi	a5,a5,1
    2f0c:	fcb69ce3          	bne	a3,a1,2ee4 <fatfs_lfn_create_sfn+0xe4>
    2f10:	00100513          	li	a0,1
    2f14:	02c12083          	lw	ra,44(sp)
    2f18:	02812403          	lw	s0,40(sp)
    2f1c:	02412483          	lw	s1,36(sp)
    2f20:	02012903          	lw	s2,32(sp)
    2f24:	01c12983          	lw	s3,28(sp)
    2f28:	03010113          	addi	sp,sp,48
    2f2c:	00008067          	ret
    2f30:	00e406b3          	add	a3,s0,a4
    2f34:	0006c683          	lbu	a3,0(a3)
    2f38:	01369463          	bne	a3,s3,2f40 <fatfs_lfn_create_sfn+0x140>
    2f3c:	00070793          	mv	a5,a4
    2f40:	00170713          	addi	a4,a4,1
    2f44:	f29ff06f          	j	2e6c <fatfs_lfn_create_sfn+0x6c>
    2f48:	01275863          	bge	a4,s2,2f58 <fatfs_lfn_create_sfn+0x158>
    2f4c:	00e405b3          	add	a1,s0,a4
    2f50:	0005c583          	lbu	a1,0(a1)
    2f54:	00b68023          	sb	a1,0(a3)
    2f58:	00170713          	addi	a4,a4,1
    2f5c:	00168693          	addi	a3,a3,1
    2f60:	f25ff06f          	j	2e84 <fatfs_lfn_create_sfn+0x84>
    2f64:	00090793          	mv	a5,s2
    2f68:	f21ff06f          	j	2e88 <fatfs_lfn_create_sfn+0x88>
    2f6c:	00168693          	addi	a3,a3,1
    2f70:	f29ff06f          	j	2e98 <fatfs_lfn_create_sfn+0x98>
    2f74:	00000513          	li	a0,0
    2f78:	f9dff06f          	j	2f14 <fatfs_lfn_create_sfn+0x114>

00002f7c <fatfs_lfn_generate_tail>:
    2f7c:	000187b7          	lui	a5,0x18
    2f80:	69f78793          	addi	a5,a5,1695 # 1869f <__stacktop+0x869f>
    2f84:	16c7e463          	bltu	a5,a2,30ec <fatfs_lfn_generate_tail+0x170>
    2f88:	fa010113          	addi	sp,sp,-96
    2f8c:	04812c23          	sw	s0,88(sp)
    2f90:	04912a23          	sw	s1,84(sp)
    2f94:	03712e23          	sw	s7,60(sp)
    2f98:	00060413          	mv	s0,a2
    2f9c:	00058b93          	mv	s7,a1
    2fa0:	00c00613          	li	a2,12
    2fa4:	00000593          	li	a1,0
    2fa8:	00050493          	mv	s1,a0
    2fac:	00410513          	addi	a0,sp,4
    2fb0:	04112e23          	sw	ra,92(sp)
    2fb4:	05312623          	sw	s3,76(sp)
    2fb8:	05412423          	sw	s4,72(sp)
    2fbc:	05612023          	sw	s6,64(sp)
    2fc0:	05212823          	sw	s2,80(sp)
    2fc4:	05512223          	sw	s5,68(sp)
    2fc8:	fffff097          	auipc	ra,0xfffff
    2fcc:	dd8080e7          	jalr	-552(ra) # 1da0 <memset>
    2fd0:	000065b7          	lui	a1,0x6
    2fd4:	07e00793          	li	a5,126
    2fd8:	01100613          	li	a2,17
    2fdc:	ad858593          	addi	a1,a1,-1320 # 5ad8 <LEDS+0x214>
    2fe0:	01c10513          	addi	a0,sp,28
    2fe4:	01010993          	addi	s3,sp,16
    2fe8:	00f10223          	sb	a5,4(sp)
    2fec:	00098a13          	mv	s4,s3
    2ff0:	fffff097          	auipc	ra,0xfffff
    2ff4:	dcc080e7          	jalr	-564(ra) # 1dbc <memcpy>
    2ff8:	00900b13          	li	s6,9
    2ffc:	00a00593          	li	a1,10
    3000:	00040513          	mv	a0,s0
    3004:	fffff097          	auipc	ra,0xfffff
    3008:	d38080e7          	jalr	-712(ra) # 1d3c <__umodsi3>
    300c:	03050793          	addi	a5,a0,48
    3010:	00278533          	add	a0,a5,sp
    3014:	fec54783          	lbu	a5,-20(a0)
    3018:	00098913          	mv	s2,s3
    301c:	00040513          	mv	a0,s0
    3020:	00a00593          	li	a1,10
    3024:	00f98023          	sb	a5,0(s3)
    3028:	00040a93          	mv	s5,s0
    302c:	fffff097          	auipc	ra,0xfffff
    3030:	cc8080e7          	jalr	-824(ra) # 1cf4 <__udivsi3>
    3034:	00198993          	addi	s3,s3,1
    3038:	00050413          	mv	s0,a0
    303c:	fd5b60e3          	bltu	s6,s5,2ffc <fatfs_lfn_generate_tail+0x80>
    3040:	00098023          	sb	zero,0(s3)
    3044:	00410713          	addi	a4,sp,4
    3048:	00090793          	mv	a5,s2
    304c:	0947f663          	bgeu	a5,s4,30d8 <fatfs_lfn_generate_tail+0x15c>
    3050:	00f10713          	addi	a4,sp,15
    3054:	00000793          	li	a5,0
    3058:	00e96663          	bltu	s2,a4,3064 <fatfs_lfn_generate_tail+0xe8>
    305c:	41490933          	sub	s2,s2,s4
    3060:	00190793          	addi	a5,s2,1
    3064:	03078793          	addi	a5,a5,48
    3068:	002787b3          	add	a5,a5,sp
    306c:	000b8593          	mv	a1,s7
    3070:	fc078aa3          	sb	zero,-43(a5)
    3074:	00b00613          	li	a2,11
    3078:	00048513          	mv	a0,s1
    307c:	fffff097          	auipc	ra,0xfffff
    3080:	d40080e7          	jalr	-704(ra) # 1dbc <memcpy>
    3084:	00410513          	addi	a0,sp,4
    3088:	fffff097          	auipc	ra,0xfffff
    308c:	d58080e7          	jalr	-680(ra) # 1de0 <strlen>
    3090:	40a484b3          	sub	s1,s1,a0
    3094:	00050613          	mv	a2,a0
    3098:	00410593          	addi	a1,sp,4
    309c:	00848513          	addi	a0,s1,8
    30a0:	fffff097          	auipc	ra,0xfffff
    30a4:	d1c080e7          	jalr	-740(ra) # 1dbc <memcpy>
    30a8:	05c12083          	lw	ra,92(sp)
    30ac:	05812403          	lw	s0,88(sp)
    30b0:	05412483          	lw	s1,84(sp)
    30b4:	05012903          	lw	s2,80(sp)
    30b8:	04c12983          	lw	s3,76(sp)
    30bc:	04812a03          	lw	s4,72(sp)
    30c0:	04412a83          	lw	s5,68(sp)
    30c4:	04012b03          	lw	s6,64(sp)
    30c8:	03c12b83          	lw	s7,60(sp)
    30cc:	00100513          	li	a0,1
    30d0:	06010113          	addi	sp,sp,96
    30d4:	00008067          	ret
    30d8:	0007c683          	lbu	a3,0(a5)
    30dc:	00170713          	addi	a4,a4,1
    30e0:	fff78793          	addi	a5,a5,-1
    30e4:	00d70023          	sb	a3,0(a4)
    30e8:	f65ff06f          	j	304c <fatfs_lfn_generate_tail+0xd0>
    30ec:	00000513          	li	a0,0
    30f0:	00008067          	ret

000030f4 <fatfs_total_path_levels>:
    30f4:	fff00793          	li	a5,-1
    30f8:	06050263          	beqz	a0,315c <fatfs_total_path_levels+0x68>
    30fc:	00054703          	lbu	a4,0(a0)
    3100:	02f00793          	li	a5,47
    3104:	00f71863          	bne	a4,a5,3114 <fatfs_total_path_levels+0x20>
    3108:	00150513          	addi	a0,a0,1
    310c:	00000793          	li	a5,0
    3110:	0400006f          	j	3150 <fatfs_total_path_levels+0x5c>
    3114:	00154703          	lbu	a4,1(a0)
    3118:	03a00793          	li	a5,58
    311c:	00f70a63          	beq	a4,a5,3130 <fatfs_total_path_levels+0x3c>
    3120:	00254683          	lbu	a3,2(a0)
    3124:	05c00713          	li	a4,92
    3128:	fff00793          	li	a5,-1
    312c:	02e69863          	bne	a3,a4,315c <fatfs_total_path_levels+0x68>
    3130:	00350513          	addi	a0,a0,3
    3134:	05c00713          	li	a4,92
    3138:	fd5ff06f          	j	310c <fatfs_total_path_levels+0x18>
    313c:	00150513          	addi	a0,a0,1
    3140:	00e68663          	beq	a3,a4,314c <fatfs_total_path_levels+0x58>
    3144:	00054683          	lbu	a3,0(a0)
    3148:	fe069ae3          	bnez	a3,313c <fatfs_total_path_levels+0x48>
    314c:	00178793          	addi	a5,a5,1
    3150:	00054683          	lbu	a3,0(a0)
    3154:	fe0698e3          	bnez	a3,3144 <fatfs_total_path_levels+0x50>
    3158:	fff78793          	addi	a5,a5,-1
    315c:	00078513          	mv	a0,a5
    3160:	00008067          	ret

00003164 <fatfs_get_substring>:
    3164:	0cd05e63          	blez	a3,3240 <fatfs_get_substring+0xdc>
    3168:	0c050c63          	beqz	a0,3240 <fatfs_get_substring+0xdc>
    316c:	fe010113          	addi	sp,sp,-32
    3170:	00812c23          	sw	s0,24(sp)
    3174:	00112e23          	sw	ra,28(sp)
    3178:	00912a23          	sw	s1,20(sp)
    317c:	00054483          	lbu	s1,0(a0)
    3180:	02f00793          	li	a5,47
    3184:	00150413          	addi	s0,a0,1
    3188:	02f48463          	beq	s1,a5,31b0 <fatfs_get_substring+0x4c>
    318c:	00154703          	lbu	a4,1(a0)
    3190:	03a00793          	li	a5,58
    3194:	00f70a63          	beq	a4,a5,31a8 <fatfs_get_substring+0x44>
    3198:	00254803          	lbu	a6,2(a0)
    319c:	05c00713          	li	a4,92
    31a0:	fff00793          	li	a5,-1
    31a4:	04e81c63          	bne	a6,a4,31fc <fatfs_get_substring+0x98>
    31a8:	00350413          	addi	s0,a0,3
    31ac:	05c00493          	li	s1,92
    31b0:	00040513          	mv	a0,s0
    31b4:	00d12623          	sw	a3,12(sp)
    31b8:	00c12423          	sw	a2,8(sp)
    31bc:	00b12223          	sw	a1,4(sp)
    31c0:	fffff097          	auipc	ra,0xfffff
    31c4:	c20080e7          	jalr	-992(ra) # 1de0 <strlen>
    31c8:	00c12683          	lw	a3,12(sp)
    31cc:	00412583          	lw	a1,4(sp)
    31d0:	00812603          	lw	a2,8(sp)
    31d4:	00000713          	li	a4,0
    31d8:	00000813          	li	a6,0
    31dc:	00000793          	li	a5,0
    31e0:	fff68693          	addi	a3,a3,-1
    31e4:	00e608b3          	add	a7,a2,a4
    31e8:	02a7c663          	blt	a5,a0,3214 <fatfs_get_substring+0xb0>
    31ec:	00088023          	sb	zero,0(a7)
    31f0:	00064783          	lbu	a5,0(a2)
    31f4:	0017b793          	seqz	a5,a5
    31f8:	40f007b3          	neg	a5,a5
    31fc:	01c12083          	lw	ra,28(sp)
    3200:	01812403          	lw	s0,24(sp)
    3204:	01412483          	lw	s1,20(sp)
    3208:	00078513          	mv	a0,a5
    320c:	02010113          	addi	sp,sp,32
    3210:	00008067          	ret
    3214:	00f40333          	add	t1,s0,a5
    3218:	00034303          	lbu	t1,0(t1)
    321c:	00931863          	bne	t1,s1,322c <fatfs_get_substring+0xc8>
    3220:	00180813          	addi	a6,a6,1
    3224:	00178793          	addi	a5,a5,1
    3228:	fbdff06f          	j	31e4 <fatfs_get_substring+0x80>
    322c:	feb81ce3          	bne	a6,a1,3224 <fatfs_get_substring+0xc0>
    3230:	fed75ae3          	bge	a4,a3,3224 <fatfs_get_substring+0xc0>
    3234:	00170713          	addi	a4,a4,1
    3238:	00688023          	sb	t1,0(a7)
    323c:	fe9ff06f          	j	3224 <fatfs_get_substring+0xc0>
    3240:	fff00793          	li	a5,-1
    3244:	00078513          	mv	a0,a5
    3248:	00008067          	ret

0000324c <fatfs_split_path>:
    324c:	fd010113          	addi	sp,sp,-48
    3250:	02912223          	sw	s1,36(sp)
    3254:	03212023          	sw	s2,32(sp)
    3258:	01312e23          	sw	s3,28(sp)
    325c:	01412c23          	sw	s4,24(sp)
    3260:	02112623          	sw	ra,44(sp)
    3264:	02812423          	sw	s0,40(sp)
    3268:	01512a23          	sw	s5,20(sp)
    326c:	00050993          	mv	s3,a0
    3270:	00058493          	mv	s1,a1
    3274:	00060913          	mv	s2,a2
    3278:	00068a13          	mv	s4,a3
    327c:	00e12623          	sw	a4,12(sp)
    3280:	00000097          	auipc	ra,0x0
    3284:	e74080e7          	jalr	-396(ra) # 30f4 <fatfs_total_path_levels>
    3288:	fff00793          	li	a5,-1
    328c:	02f51863          	bne	a0,a5,32bc <fatfs_split_path+0x70>
    3290:	fff00413          	li	s0,-1
    3294:	02c12083          	lw	ra,44(sp)
    3298:	00040513          	mv	a0,s0
    329c:	02812403          	lw	s0,40(sp)
    32a0:	02412483          	lw	s1,36(sp)
    32a4:	02012903          	lw	s2,32(sp)
    32a8:	01c12983          	lw	s3,28(sp)
    32ac:	01812a03          	lw	s4,24(sp)
    32b0:	01412a83          	lw	s5,20(sp)
    32b4:	03010113          	addi	sp,sp,48
    32b8:	00008067          	ret
    32bc:	00c12683          	lw	a3,12(sp)
    32c0:	00050593          	mv	a1,a0
    32c4:	00a12623          	sw	a0,12(sp)
    32c8:	000a0613          	mv	a2,s4
    32cc:	00098513          	mv	a0,s3
    32d0:	00000097          	auipc	ra,0x0
    32d4:	e94080e7          	jalr	-364(ra) # 3164 <fatfs_get_substring>
    32d8:	00050413          	mv	s0,a0
    32dc:	fa051ae3          	bnez	a0,3290 <fatfs_split_path+0x44>
    32e0:	00c12583          	lw	a1,12(sp)
    32e4:	00059663          	bnez	a1,32f0 <fatfs_split_path+0xa4>
    32e8:	00048023          	sb	zero,0(s1)
    32ec:	fa9ff06f          	j	3294 <fatfs_split_path+0x48>
    32f0:	00098513          	mv	a0,s3
    32f4:	fffff097          	auipc	ra,0xfffff
    32f8:	aec080e7          	jalr	-1300(ra) # 1de0 <strlen>
    32fc:	00050a93          	mv	s5,a0
    3300:	000a0513          	mv	a0,s4
    3304:	fffff097          	auipc	ra,0xfffff
    3308:	adc080e7          	jalr	-1316(ra) # 1de0 <strlen>
    330c:	40aa8633          	sub	a2,s5,a0
    3310:	00c95463          	bge	s2,a2,3318 <fatfs_split_path+0xcc>
    3314:	00090613          	mv	a2,s2
    3318:	00048513          	mv	a0,s1
    331c:	00098593          	mv	a1,s3
    3320:	00c12623          	sw	a2,12(sp)
    3324:	fffff097          	auipc	ra,0xfffff
    3328:	a98080e7          	jalr	-1384(ra) # 1dbc <memcpy>
    332c:	00c12603          	lw	a2,12(sp)
    3330:	00c484b3          	add	s1,s1,a2
    3334:	fe048fa3          	sb	zero,-1(s1)
    3338:	f5dff06f          	j	3294 <fatfs_split_path+0x48>

0000333c <fatfs_compare_names>:
    333c:	fd010113          	addi	sp,sp,-48
    3340:	02112623          	sw	ra,44(sp)
    3344:	03212023          	sw	s2,32(sp)
    3348:	01312e23          	sw	s3,28(sp)
    334c:	01412c23          	sw	s4,24(sp)
    3350:	01512a23          	sw	s5,20(sp)
    3354:	00058a13          	mv	s4,a1
    3358:	02812423          	sw	s0,40(sp)
    335c:	02912223          	sw	s1,36(sp)
    3360:	01612823          	sw	s6,16(sp)
    3364:	01712623          	sw	s7,12(sp)
    3368:	01812423          	sw	s8,8(sp)
    336c:	00050a93          	mv	s5,a0
    3370:	fffff097          	auipc	ra,0xfffff
    3374:	2bc080e7          	jalr	700(ra) # 262c <FileString_GetExtension>
    3378:	00050993          	mv	s3,a0
    337c:	000a0513          	mv	a0,s4
    3380:	fffff097          	auipc	ra,0xfffff
    3384:	2ac080e7          	jalr	684(ra) # 262c <FileString_GetExtension>
    3388:	fff00793          	li	a5,-1
    338c:	00050913          	mv	s2,a0
    3390:	02f99e63          	bne	s3,a5,33cc <fatfs_compare_names+0x90>
    3394:	0f350063          	beq	a0,s3,3474 <fatfs_compare_names+0x138>
    3398:	00000513          	li	a0,0
    339c:	02c12083          	lw	ra,44(sp)
    33a0:	02812403          	lw	s0,40(sp)
    33a4:	02412483          	lw	s1,36(sp)
    33a8:	02012903          	lw	s2,32(sp)
    33ac:	01c12983          	lw	s3,28(sp)
    33b0:	01812a03          	lw	s4,24(sp)
    33b4:	01412a83          	lw	s5,20(sp)
    33b8:	01012b03          	lw	s6,16(sp)
    33bc:	00c12b83          	lw	s7,12(sp)
    33c0:	00812c03          	lw	s8,8(sp)
    33c4:	03010113          	addi	sp,sp,48
    33c8:	00008067          	ret
    33cc:	fcf506e3          	beq	a0,a5,3398 <fatfs_compare_names+0x5c>
    33d0:	00198793          	addi	a5,s3,1
    33d4:	00fa8b33          	add	s6,s5,a5
    33d8:	00050413          	mv	s0,a0
    33dc:	00150793          	addi	a5,a0,1
    33e0:	000b0513          	mv	a0,s6
    33e4:	00fa0bb3          	add	s7,s4,a5
    33e8:	fffff097          	auipc	ra,0xfffff
    33ec:	9f8080e7          	jalr	-1544(ra) # 1de0 <strlen>
    33f0:	00050c13          	mv	s8,a0
    33f4:	000b8513          	mv	a0,s7
    33f8:	00098493          	mv	s1,s3
    33fc:	fffff097          	auipc	ra,0xfffff
    3400:	9e4080e7          	jalr	-1564(ra) # 1de0 <strlen>
    3404:	f8ac1ae3          	bne	s8,a0,3398 <fatfs_compare_names+0x5c>
    3408:	000b0513          	mv	a0,s6
    340c:	fffff097          	auipc	ra,0xfffff
    3410:	9d4080e7          	jalr	-1580(ra) # 1de0 <strlen>
    3414:	00050613          	mv	a2,a0
    3418:	000b8593          	mv	a1,s7
    341c:	000b0513          	mv	a0,s6
    3420:	fffff097          	auipc	ra,0xfffff
    3424:	19c080e7          	jalr	412(ra) # 25bc <FileString_StrCmpNoCase>
    3428:	f60518e3          	bnez	a0,3398 <fatfs_compare_names+0x5c>
    342c:	fff48793          	addi	a5,s1,-1
    3430:	00fa87b3          	add	a5,s5,a5
    3434:	41378733          	sub	a4,a5,s3
    3438:	02000693          	li	a3,32
    343c:	06e79263          	bne	a5,a4,34a0 <fatfs_compare_names+0x164>
    3440:	fff40793          	addi	a5,s0,-1
    3444:	00fa07b3          	add	a5,s4,a5
    3448:	41278733          	sub	a4,a5,s2
    344c:	02000693          	li	a3,32
    3450:	06e79263          	bne	a5,a4,34b4 <fatfs_compare_names+0x178>
    3454:	f53912e3          	bne	s2,s3,3398 <fatfs_compare_names+0x5c>
    3458:	00090613          	mv	a2,s2
    345c:	000a0593          	mv	a1,s4
    3460:	000a8513          	mv	a0,s5
    3464:	fffff097          	auipc	ra,0xfffff
    3468:	158080e7          	jalr	344(ra) # 25bc <FileString_StrCmpNoCase>
    346c:	00153513          	seqz	a0,a0
    3470:	f2dff06f          	j	339c <fatfs_compare_names+0x60>
    3474:	000a8513          	mv	a0,s5
    3478:	fffff097          	auipc	ra,0xfffff
    347c:	968080e7          	jalr	-1688(ra) # 1de0 <strlen>
    3480:	00050493          	mv	s1,a0
    3484:	00050993          	mv	s3,a0
    3488:	000a0513          	mv	a0,s4
    348c:	fffff097          	auipc	ra,0xfffff
    3490:	954080e7          	jalr	-1708(ra) # 1de0 <strlen>
    3494:	00050413          	mv	s0,a0
    3498:	00050913          	mv	s2,a0
    349c:	f91ff06f          	j	342c <fatfs_compare_names+0xf0>
    34a0:	0007c603          	lbu	a2,0(a5)
    34a4:	f8d61ee3          	bne	a2,a3,3440 <fatfs_compare_names+0x104>
    34a8:	415789b3          	sub	s3,a5,s5
    34ac:	fff78793          	addi	a5,a5,-1
    34b0:	f8dff06f          	j	343c <fatfs_compare_names+0x100>
    34b4:	0007c603          	lbu	a2,0(a5)
    34b8:	f8d61ee3          	bne	a2,a3,3454 <fatfs_compare_names+0x118>
    34bc:	41478933          	sub	s2,a5,s4
    34c0:	fff78793          	addi	a5,a5,-1
    34c4:	f8dff06f          	j	3450 <fatfs_compare_names+0x114>

000034c8 <_check_file_open>:
    34c8:	fe010113          	addi	sp,sp,-32
    34cc:	000067b7          	lui	a5,0x6
    34d0:	00812c23          	sw	s0,24(sp)
    34d4:	d687a403          	lw	s0,-664(a5) # 5d68 <_open_file_list>
    34d8:	00912a23          	sw	s1,20(sp)
    34dc:	00112e23          	sw	ra,28(sp)
    34e0:	01212823          	sw	s2,16(sp)
    34e4:	01312623          	sw	s3,12(sp)
    34e8:	00050493          	mv	s1,a0
    34ec:	00041663          	bnez	s0,34f8 <_check_file_open+0x30>
    34f0:	00000513          	li	a0,0
    34f4:	03c0006f          	j	3530 <_check_file_open+0x68>
    34f8:	bc440793          	addi	a5,s0,-1084
    34fc:	00f49663          	bne	s1,a5,3508 <_check_file_open+0x40>
    3500:	00442403          	lw	s0,4(s0)
    3504:	fe9ff06f          	j	34ec <_check_file_open+0x24>
    3508:	01448593          	addi	a1,s1,20
    350c:	bd840513          	addi	a0,s0,-1064
    3510:	00000097          	auipc	ra,0x0
    3514:	e2c080e7          	jalr	-468(ra) # 333c <fatfs_compare_names>
    3518:	fe0504e3          	beqz	a0,3500 <_check_file_open+0x38>
    351c:	11848593          	addi	a1,s1,280
    3520:	cdc40513          	addi	a0,s0,-804
    3524:	00000097          	auipc	ra,0x0
    3528:	e18080e7          	jalr	-488(ra) # 333c <fatfs_compare_names>
    352c:	fc050ae3          	beqz	a0,3500 <_check_file_open+0x38>
    3530:	01c12083          	lw	ra,28(sp)
    3534:	01812403          	lw	s0,24(sp)
    3538:	01412483          	lw	s1,20(sp)
    353c:	01012903          	lw	s2,16(sp)
    3540:	00c12983          	lw	s3,12(sp)
    3544:	02010113          	addi	sp,sp,32
    3548:	00008067          	ret

0000354c <fatfs_get_sfn_display_name>:
    354c:	00000713          	li	a4,0
    3550:	02000613          	li	a2,32
    3554:	01900813          	li	a6,25
    3558:	0005c783          	lbu	a5,0(a1)
    355c:	00078663          	beqz	a5,3568 <fatfs_get_sfn_display_name+0x1c>
    3560:	ff470693          	addi	a3,a4,-12
    3564:	00069863          	bnez	a3,3574 <fatfs_get_sfn_display_name+0x28>
    3568:	00050023          	sb	zero,0(a0)
    356c:	00100513          	li	a0,1
    3570:	00008067          	ret
    3574:	00158593          	addi	a1,a1,1
    3578:	fec780e3          	beq	a5,a2,3558 <fatfs_get_sfn_display_name+0xc>
    357c:	fbf78693          	addi	a3,a5,-65
    3580:	0ff6f693          	zext.b	a3,a3
    3584:	00d86663          	bltu	a6,a3,3590 <fatfs_get_sfn_display_name+0x44>
    3588:	02078793          	addi	a5,a5,32
    358c:	0ff7f793          	zext.b	a5,a5
    3590:	00f50023          	sb	a5,0(a0)
    3594:	00170713          	addi	a4,a4,1
    3598:	00150513          	addi	a0,a0,1
    359c:	fbdff06f          	j	3558 <fatfs_get_sfn_display_name+0xc>

000035a0 <fatfs_fat_init>:
    35a0:	ff010113          	addi	sp,sp,-16
    35a4:	00812423          	sw	s0,8(sp)
    35a8:	00912223          	sw	s1,4(sp)
    35ac:	00112623          	sw	ra,12(sp)
    35b0:	fff00793          	li	a5,-1
    35b4:	25850493          	addi	s1,a0,600
    35b8:	00050413          	mv	s0,a0
    35bc:	44f52c23          	sw	a5,1112(a0)
    35c0:	24052a23          	sw	zero,596(a0)
    35c4:	44052e23          	sw	zero,1116(a0)
    35c8:	20000613          	li	a2,512
    35cc:	00048513          	mv	a0,s1
    35d0:	00000593          	li	a1,0
    35d4:	ffffe097          	auipc	ra,0xffffe
    35d8:	7cc080e7          	jalr	1996(ra) # 1da0 <memset>
    35dc:	25442783          	lw	a5,596(s0)
    35e0:	00c12083          	lw	ra,12(sp)
    35e4:	24942a23          	sw	s1,596(s0)
    35e8:	46042023          	sw	zero,1120(s0)
    35ec:	46f42223          	sw	a5,1124(s0)
    35f0:	00812403          	lw	s0,8(sp)
    35f4:	00412483          	lw	s1,4(sp)
    35f8:	01010113          	addi	sp,sp,16
    35fc:	00008067          	ret

00003600 <fatfs_init>:
    3600:	fd010113          	addi	sp,sp,-48
    3604:	02812423          	sw	s0,40(sp)
    3608:	02112623          	sw	ra,44(sp)
    360c:	02912223          	sw	s1,36(sp)
    3610:	03212023          	sw	s2,32(sp)
    3614:	01312e23          	sw	s3,28(sp)
    3618:	fff00793          	li	a5,-1
    361c:	24f52223          	sw	a5,580(a0)
    3620:	24052423          	sw	zero,584(a0)
    3624:	02052223          	sw	zero,36(a0)
    3628:	00050413          	mv	s0,a0
    362c:	00000097          	auipc	ra,0x0
    3630:	f74080e7          	jalr	-140(ra) # 35a0 <fatfs_fat_init>
    3634:	03442783          	lw	a5,52(s0)
    3638:	02079463          	bnez	a5,3660 <fatfs_init+0x60>
    363c:	fff00713          	li	a4,-1
    3640:	02c12083          	lw	ra,44(sp)
    3644:	02812403          	lw	s0,40(sp)
    3648:	02412483          	lw	s1,36(sp)
    364c:	02012903          	lw	s2,32(sp)
    3650:	01c12983          	lw	s3,28(sp)
    3654:	00070513          	mv	a0,a4
    3658:	03010113          	addi	sp,sp,48
    365c:	00008067          	ret
    3660:	04440593          	addi	a1,s0,68
    3664:	00100613          	li	a2,1
    3668:	00000513          	li	a0,0
    366c:	00b12623          	sw	a1,12(sp)
    3670:	000780e7          	jalr	a5
    3674:	fc0504e3          	beqz	a0,363c <fatfs_init+0x3c>
    3678:	24244703          	lbu	a4,578(s0)
    367c:	05500793          	li	a5,85
    3680:	00c12583          	lw	a1,12(sp)
    3684:	00f70663          	beq	a4,a5,3690 <fatfs_init+0x90>
    3688:	ffd00713          	li	a4,-3
    368c:	fb5ff06f          	j	3640 <fatfs_init+0x40>
    3690:	24344703          	lbu	a4,579(s0)
    3694:	0aa00793          	li	a5,170
    3698:	fef718e3          	bne	a4,a5,3688 <fatfs_init+0x88>
    369c:	20644783          	lbu	a5,518(s0)
    36a0:	00600713          	li	a4,6
    36a4:	02f76463          	bltu	a4,a5,36cc <fatfs_init+0xcc>
    36a8:	00400713          	li	a4,4
    36ac:	00f76663          	bltu	a4,a5,36b8 <fatfs_init+0xb8>
    36b0:	00000513          	li	a0,0
    36b4:	02078663          	beqz	a5,36e0 <fatfs_init+0xe0>
    36b8:	20c45503          	lhu	a0,524(s0)
    36bc:	20a45783          	lhu	a5,522(s0)
    36c0:	01051513          	slli	a0,a0,0x10
    36c4:	00f56533          	or	a0,a0,a5
    36c8:	0180006f          	j	36e0 <fatfs_init+0xe0>
    36cc:	00c00713          	li	a4,12
    36d0:	12f76663          	bltu	a4,a5,37fc <fatfs_init+0x1fc>
    36d4:	00a00713          	li	a4,10
    36d8:	00000513          	li	a0,0
    36dc:	fcf76ee3          	bltu	a4,a5,36b8 <fatfs_init+0xb8>
    36e0:	03442783          	lw	a5,52(s0)
    36e4:	00a42e23          	sw	a0,28(s0)
    36e8:	00100613          	li	a2,1
    36ec:	000780e7          	jalr	a5
    36f0:	f40506e3          	beqz	a0,363c <fatfs_init+0x3c>
    36f4:	05044783          	lbu	a5,80(s0)
    36f8:	04f44703          	lbu	a4,79(s0)
    36fc:	20000693          	li	a3,512
    3700:	00879793          	slli	a5,a5,0x8
    3704:	00e7e7b3          	or	a5,a5,a4
    3708:	ffe00713          	li	a4,-2
    370c:	f2d79ae3          	bne	a5,a3,3640 <fatfs_init+0x40>
    3710:	05644483          	lbu	s1,86(s0)
    3714:	05544783          	lbu	a5,85(s0)
    3718:	05144983          	lbu	s3,81(s0)
    371c:	00849493          	slli	s1,s1,0x8
    3720:	05a45583          	lhu	a1,90(s0)
    3724:	00f4e4b3          	or	s1,s1,a5
    3728:	01340023          	sb	s3,0(s0)
    372c:	02941423          	sh	s1,40(s0)
    3730:	05245903          	lhu	s2,82(s0)
    3734:	05444503          	lbu	a0,84(s0)
    3738:	00059463          	bnez	a1,3740 <fatfs_init+0x140>
    373c:	06842583          	lw	a1,104(s0)
    3740:	07042783          	lw	a5,112(s0)
    3744:	02b42023          	sw	a1,32(s0)
    3748:	00549493          	slli	s1,s1,0x5
    374c:	00f42423          	sw	a5,8(s0)
    3750:	07445783          	lhu	a5,116(s0)
    3754:	1ff48493          	addi	s1,s1,511
    3758:	4094d493          	srai	s1,s1,0x9
    375c:	00f41c23          	sh	a5,24(s0)
    3760:	fffff097          	auipc	ra,0xfffff
    3764:	dc4080e7          	jalr	-572(ra) # 2524 <__mulsi3>
    3768:	00a907b3          	add	a5,s2,a0
    376c:	00f42623          	sw	a5,12(s0)
    3770:	01c42783          	lw	a5,28(s0)
    3774:	24245703          	lhu	a4,578(s0)
    3778:	00942823          	sw	s1,16(s0)
    377c:	00f907b3          	add	a5,s2,a5
    3780:	00f42a23          	sw	a5,20(s0)
    3784:	00f507b3          	add	a5,a0,a5
    3788:	00f42223          	sw	a5,4(s0)
    378c:	0000b7b7          	lui	a5,0xb
    3790:	a5578793          	addi	a5,a5,-1451 # aa55 <_files+0x44c5>
    3794:	eef71ae3          	bne	a4,a5,3688 <fatfs_init+0x88>
    3798:	05844783          	lbu	a5,88(s0)
    379c:	05744703          	lbu	a4,87(s0)
    37a0:	00879793          	slli	a5,a5,0x8
    37a4:	00e7e7b3          	or	a5,a5,a4
    37a8:	00079463          	bnez	a5,37b0 <fatfs_init+0x1b0>
    37ac:	06442783          	lw	a5,100(s0)
    37b0:	ffb00713          	li	a4,-5
    37b4:	e80986e3          	beqz	s3,3640 <fatfs_init+0x40>
    37b8:	00990933          	add	s2,s2,s1
    37bc:	00a90533          	add	a0,s2,a0
    37c0:	40a78533          	sub	a0,a5,a0
    37c4:	00098593          	mv	a1,s3
    37c8:	ffffe097          	auipc	ra,0xffffe
    37cc:	52c080e7          	jalr	1324(ra) # 1cf4 <__udivsi3>
    37d0:	000017b7          	lui	a5,0x1
    37d4:	ff478793          	addi	a5,a5,-12 # ff4 <run_dvd_game+0x1fc>
    37d8:	ffb00713          	li	a4,-5
    37dc:	e6a7f2e3          	bgeu	a5,a0,3640 <fatfs_init+0x40>
    37e0:	000107b7          	lui	a5,0x10
    37e4:	ff478793          	addi	a5,a5,-12 # fff4 <_files+0x9a64>
    37e8:	02a7e663          	bltu	a5,a0,3814 <fatfs_init+0x214>
    37ec:	00042423          	sw	zero,8(s0)
    37f0:	02042823          	sw	zero,48(s0)
    37f4:	00000713          	li	a4,0
    37f8:	e49ff06f          	j	3640 <fatfs_init+0x40>
    37fc:	ff278793          	addi	a5,a5,-14
    3800:	0ff7f793          	zext.b	a5,a5
    3804:	00100713          	li	a4,1
    3808:	00000513          	li	a0,0
    380c:	eaf776e3          	bgeu	a4,a5,36b8 <fatfs_init+0xb8>
    3810:	ed1ff06f          	j	36e0 <fatfs_init+0xe0>
    3814:	00100793          	li	a5,1
    3818:	02f42823          	sw	a5,48(s0)
    381c:	fd9ff06f          	j	37f4 <fatfs_init+0x1f4>

00003820 <fl_attach_media>:
    3820:	000067b7          	lui	a5,0x6
    3824:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    3828:	fe010113          	addi	sp,sp,-32
    382c:	00812c23          	sw	s0,24(sp)
    3830:	00112e23          	sw	ra,28(sp)
    3834:	00050413          	mv	s0,a0
    3838:	00079a63          	bnez	a5,384c <fl_attach_media+0x2c>
    383c:	00b12623          	sw	a1,12(sp)
    3840:	fffff097          	auipc	ra,0xfffff
    3844:	178080e7          	jalr	376(ra) # 29b8 <fl_init>
    3848:	00c12583          	lw	a1,12(sp)
    384c:	000067b7          	lui	a5,0x6
    3850:	12878513          	addi	a0,a5,296 # 6128 <_fs>
    3854:	02b52c23          	sw	a1,56(a0)
    3858:	02852a23          	sw	s0,52(a0)
    385c:	00000097          	auipc	ra,0x0
    3860:	da4080e7          	jalr	-604(ra) # 3600 <fatfs_init>
    3864:	00050593          	mv	a1,a0
    3868:	02050863          	beqz	a0,3898 <fl_attach_media+0x78>
    386c:	00a12623          	sw	a0,12(sp)
    3870:	00006537          	lui	a0,0x6
    3874:	aec50513          	addi	a0,a0,-1300 # 5aec <LEDS+0x228>
    3878:	fffff097          	auipc	ra,0xfffff
    387c:	b38080e7          	jalr	-1224(ra) # 23b0 <printf>
    3880:	00c12583          	lw	a1,12(sp)
    3884:	01c12083          	lw	ra,28(sp)
    3888:	01812403          	lw	s0,24(sp)
    388c:	00058513          	mv	a0,a1
    3890:	02010113          	addi	sp,sp,32
    3894:	00008067          	ret
    3898:	000067b7          	lui	a5,0x6
    389c:	00100713          	li	a4,1
    38a0:	d6e7a823          	sw	a4,-656(a5) # 5d70 <_filelib_valid>
    38a4:	fe1ff06f          	j	3884 <fl_attach_media+0x64>

000038a8 <fatfs_fat_purge>:
    38a8:	25452583          	lw	a1,596(a0)
    38ac:	fe010113          	addi	sp,sp,-32
    38b0:	00812c23          	sw	s0,24(sp)
    38b4:	00112e23          	sw	ra,28(sp)
    38b8:	00050413          	mv	s0,a0
    38bc:	00059663          	bnez	a1,38c8 <fatfs_fat_purge+0x20>
    38c0:	00100513          	li	a0,1
    38c4:	02c0006f          	j	38f0 <fatfs_fat_purge+0x48>
    38c8:	2045a783          	lw	a5,516(a1)
    38cc:	00079663          	bnez	a5,38d8 <fatfs_fat_purge+0x30>
    38d0:	20c5a583          	lw	a1,524(a1)
    38d4:	fe9ff06f          	j	38bc <fatfs_fat_purge+0x14>
    38d8:	00040513          	mv	a0,s0
    38dc:	00b12623          	sw	a1,12(sp)
    38e0:	fffff097          	auipc	ra,0xfffff
    38e4:	d78080e7          	jalr	-648(ra) # 2658 <fatfs_fat_writeback>
    38e8:	00c12583          	lw	a1,12(sp)
    38ec:	fe0512e3          	bnez	a0,38d0 <fatfs_fat_purge+0x28>
    38f0:	01c12083          	lw	ra,28(sp)
    38f4:	01812403          	lw	s0,24(sp)
    38f8:	02010113          	addi	sp,sp,32
    38fc:	00008067          	ret

00003900 <fatfs_find_next_cluster>:
    3900:	ff010113          	addi	sp,sp,-16
    3904:	00812423          	sw	s0,8(sp)
    3908:	01212023          	sw	s2,0(sp)
    390c:	00112623          	sw	ra,12(sp)
    3910:	00912223          	sw	s1,4(sp)
    3914:	00050913          	mv	s2,a0
    3918:	00200413          	li	s0,2
    391c:	00058463          	beqz	a1,3924 <fatfs_find_next_cluster+0x24>
    3920:	00058413          	mv	s0,a1
    3924:	03092783          	lw	a5,48(s2)
    3928:	00745493          	srli	s1,s0,0x7
    392c:	00079463          	bnez	a5,3934 <fatfs_find_next_cluster+0x34>
    3930:	00845493          	srli	s1,s0,0x8
    3934:	01492583          	lw	a1,20(s2)
    3938:	00090513          	mv	a0,s2
    393c:	00b485b3          	add	a1,s1,a1
    3940:	fffff097          	auipc	ra,0xfffff
    3944:	d9c080e7          	jalr	-612(ra) # 26dc <fatfs_fat_read_sector>
    3948:	00050793          	mv	a5,a0
    394c:	fff00513          	li	a0,-1
    3950:	04078863          	beqz	a5,39a0 <fatfs_find_next_cluster+0xa0>
    3954:	03092703          	lw	a4,48(s2)
    3958:	2087a783          	lw	a5,520(a5)
    395c:	04071e63          	bnez	a4,39b8 <fatfs_find_next_cluster+0xb8>
    3960:	00849493          	slli	s1,s1,0x8
    3964:	40940433          	sub	s0,s0,s1
    3968:	00141413          	slli	s0,s0,0x1
    396c:	01041413          	slli	s0,s0,0x10
    3970:	01045413          	srli	s0,s0,0x10
    3974:	008787b3          	add	a5,a5,s0
    3978:	0017c503          	lbu	a0,1(a5)
    397c:	0007c783          	lbu	a5,0(a5)
    3980:	00851513          	slli	a0,a0,0x8
    3984:	00f50533          	add	a0,a0,a5
    3988:	ffff07b7          	lui	a5,0xffff0
    398c:	00878793          	addi	a5,a5,8 # ffff0008 <__stacktop+0xfffe0008>
    3990:	00f507b3          	add	a5,a0,a5
    3994:	00700713          	li	a4,7
    3998:	00f76463          	bltu	a4,a5,39a0 <fatfs_find_next_cluster+0xa0>
    399c:	fff00513          	li	a0,-1
    39a0:	00c12083          	lw	ra,12(sp)
    39a4:	00812403          	lw	s0,8(sp)
    39a8:	00412483          	lw	s1,4(sp)
    39ac:	00012903          	lw	s2,0(sp)
    39b0:	01010113          	addi	sp,sp,16
    39b4:	00008067          	ret
    39b8:	00749493          	slli	s1,s1,0x7
    39bc:	40940433          	sub	s0,s0,s1
    39c0:	00241413          	slli	s0,s0,0x2
    39c4:	01041413          	slli	s0,s0,0x10
    39c8:	01045413          	srli	s0,s0,0x10
    39cc:	008787b3          	add	a5,a5,s0
    39d0:	0037c503          	lbu	a0,3(a5)
    39d4:	0027c703          	lbu	a4,2(a5)
    39d8:	01851513          	slli	a0,a0,0x18
    39dc:	01071713          	slli	a4,a4,0x10
    39e0:	00e50533          	add	a0,a0,a4
    39e4:	0007c703          	lbu	a4,0(a5)
    39e8:	0017c783          	lbu	a5,1(a5)
    39ec:	00e50533          	add	a0,a0,a4
    39f0:	00879793          	slli	a5,a5,0x8
    39f4:	00f50533          	add	a0,a0,a5
    39f8:	00451513          	slli	a0,a0,0x4
    39fc:	00455513          	srli	a0,a0,0x4
    3a00:	f00007b7          	lui	a5,0xf0000
    3a04:	f89ff06f          	j	398c <fatfs_find_next_cluster+0x8c>

00003a08 <fatfs_sector_reader>:
    3a08:	03052783          	lw	a5,48(a0)
    3a0c:	fe010113          	addi	sp,sp,-32
    3a10:	00812c23          	sw	s0,24(sp)
    3a14:	01212823          	sw	s2,16(sp)
    3a18:	01512223          	sw	s5,4(sp)
    3a1c:	00112e23          	sw	ra,28(sp)
    3a20:	00912a23          	sw	s1,20(sp)
    3a24:	01312623          	sw	s3,12(sp)
    3a28:	01412423          	sw	s4,8(sp)
    3a2c:	01612023          	sw	s6,0(sp)
    3a30:	00f5e7b3          	or	a5,a1,a5
    3a34:	00050413          	mv	s0,a0
    3a38:	00060913          	mv	s2,a2
    3a3c:	00068a93          	mv	s5,a3
    3a40:	08079063          	bnez	a5,3ac0 <fatfs_sector_reader+0xb8>
    3a44:	01052783          	lw	a5,16(a0)
    3a48:	02f66863          	bltu	a2,a5,3a78 <fatfs_sector_reader+0x70>
    3a4c:	00000513          	li	a0,0
    3a50:	01c12083          	lw	ra,28(sp)
    3a54:	01812403          	lw	s0,24(sp)
    3a58:	01412483          	lw	s1,20(sp)
    3a5c:	01012903          	lw	s2,16(sp)
    3a60:	00c12983          	lw	s3,12(sp)
    3a64:	00812a03          	lw	s4,8(sp)
    3a68:	00412a83          	lw	s5,4(sp)
    3a6c:	00012b03          	lw	s6,0(sp)
    3a70:	02010113          	addi	sp,sp,32
    3a74:	00008067          	ret
    3a78:	01c52503          	lw	a0,28(a0)
    3a7c:	00c42783          	lw	a5,12(s0)
    3a80:	00f50533          	add	a0,a0,a5
    3a84:	01250533          	add	a0,a0,s2
    3a88:	0a0a8663          	beqz	s5,3b34 <fatfs_sector_reader+0x12c>
    3a8c:	03442783          	lw	a5,52(s0)
    3a90:	00100613          	li	a2,1
    3a94:	000a8593          	mv	a1,s5
    3a98:	01812403          	lw	s0,24(sp)
    3a9c:	01c12083          	lw	ra,28(sp)
    3aa0:	01412483          	lw	s1,20(sp)
    3aa4:	01012903          	lw	s2,16(sp)
    3aa8:	00c12983          	lw	s3,12(sp)
    3aac:	00812a03          	lw	s4,8(sp)
    3ab0:	00412a83          	lw	s5,4(sp)
    3ab4:	00012b03          	lw	s6,0(sp)
    3ab8:	02010113          	addi	sp,sp,32
    3abc:	00078067          	jr	a5 # f0000000 <__stacktop+0xefff0000>
    3ac0:	00054783          	lbu	a5,0(a0)
    3ac4:	00058493          	mv	s1,a1
    3ac8:	00060513          	mv	a0,a2
    3acc:	00078593          	mv	a1,a5
    3ad0:	00078a13          	mv	s4,a5
    3ad4:	ffffe097          	auipc	ra,0xffffe
    3ad8:	220080e7          	jalr	544(ra) # 1cf4 <__udivsi3>
    3adc:	00050b13          	mv	s6,a0
    3ae0:	00000993          	li	s3,0
    3ae4:	03699a63          	bne	s3,s6,3b18 <fatfs_sector_reader+0x110>
    3ae8:	fff00793          	li	a5,-1
    3aec:	f6f480e3          	beq	s1,a5,3a4c <fatfs_sector_reader+0x44>
    3af0:	000a0593          	mv	a1,s4
    3af4:	00090513          	mv	a0,s2
    3af8:	ffffe097          	auipc	ra,0xffffe
    3afc:	244080e7          	jalr	580(ra) # 1d3c <__umodsi3>
    3b00:	00050913          	mv	s2,a0
    3b04:	00048593          	mv	a1,s1
    3b08:	00040513          	mv	a0,s0
    3b0c:	fffff097          	auipc	ra,0xfffff
    3b10:	d7c080e7          	jalr	-644(ra) # 2888 <fatfs_lba_of_cluster>
    3b14:	f71ff06f          	j	3a84 <fatfs_sector_reader+0x7c>
    3b18:	00048593          	mv	a1,s1
    3b1c:	00040513          	mv	a0,s0
    3b20:	00000097          	auipc	ra,0x0
    3b24:	de0080e7          	jalr	-544(ra) # 3900 <fatfs_find_next_cluster>
    3b28:	00050493          	mv	s1,a0
    3b2c:	00198993          	addi	s3,s3,1
    3b30:	fb5ff06f          	j	3ae4 <fatfs_sector_reader+0xdc>
    3b34:	24442783          	lw	a5,580(s0)
    3b38:	00a78c63          	beq	a5,a0,3b50 <fatfs_sector_reader+0x148>
    3b3c:	03442783          	lw	a5,52(s0)
    3b40:	24a42223          	sw	a0,580(s0)
    3b44:	00100613          	li	a2,1
    3b48:	04440593          	addi	a1,s0,68
    3b4c:	f4dff06f          	j	3a98 <fatfs_sector_reader+0x90>
    3b50:	00100513          	li	a0,1
    3b54:	efdff06f          	j	3a50 <fatfs_sector_reader+0x48>

00003b58 <fatfs_get_file_entry>:
    3b58:	eb010113          	addi	sp,sp,-336
    3b5c:	14812423          	sw	s0,328(sp)
    3b60:	14912223          	sw	s1,324(sp)
    3b64:	13312e23          	sw	s3,316(sp)
    3b68:	13712623          	sw	s7,300(sp)
    3b6c:	13812423          	sw	s8,296(sp)
    3b70:	13912223          	sw	s9,292(sp)
    3b74:	14112623          	sw	ra,332(sp)
    3b78:	15212023          	sw	s2,320(sp)
    3b7c:	13412c23          	sw	s4,312(sp)
    3b80:	13512a23          	sw	s5,308(sp)
    3b84:	13612823          	sw	s6,304(sp)
    3b88:	00050993          	mv	s3,a0
    3b8c:	00058c93          	mv	s9,a1
    3b90:	00060b93          	mv	s7,a2
    3b94:	00068c13          	mv	s8,a3
    3b98:	10010ea3          	sb	zero,285(sp)
    3b9c:	01810413          	addi	s0,sp,24
    3ba0:	11c10493          	addi	s1,sp,284
    3ba4:	00040513          	mv	a0,s0
    3ba8:	00d00613          	li	a2,13
    3bac:	00000593          	li	a1,0
    3bb0:	00d40413          	addi	s0,s0,13
    3bb4:	ffffe097          	auipc	ra,0xffffe
    3bb8:	1ec080e7          	jalr	492(ra) # 1da0 <memset>
    3bbc:	fe9414e3          	bne	s0,s1,3ba4 <fatfs_get_file_entry+0x4c>
    3bc0:	00000493          	li	s1,0
    3bc4:	24498a13          	addi	s4,s3,580
    3bc8:	00810913          	addi	s2,sp,8
    3bcc:	00800a93          	li	s5,8
    3bd0:	02e00b13          	li	s6,46
    3bd4:	00000693          	li	a3,0
    3bd8:	00048613          	mv	a2,s1
    3bdc:	000c8593          	mv	a1,s9
    3be0:	00098513          	mv	a0,s3
    3be4:	00000097          	auipc	ra,0x0
    3be8:	e24080e7          	jalr	-476(ra) # 3a08 <fatfs_sector_reader>
    3bec:	08050c63          	beqz	a0,3c84 <fatfs_get_file_entry+0x12c>
    3bf0:	00148493          	addi	s1,s1,1
    3bf4:	04498413          	addi	s0,s3,68
    3bf8:	00040513          	mv	a0,s0
    3bfc:	fffff097          	auipc	ra,0xfffff
    3c00:	f34080e7          	jalr	-204(ra) # 2b30 <fatfs_entry_lfn_text>
    3c04:	02050063          	beqz	a0,3c24 <fatfs_get_file_entry+0xcc>
    3c08:	00040593          	mv	a1,s0
    3c0c:	01810513          	addi	a0,sp,24
    3c10:	fffff097          	auipc	ra,0xfffff
    3c14:	e18080e7          	jalr	-488(ra) # 2a28 <fatfs_lfn_cache_entry>
    3c18:	02040413          	addi	s0,s0,32
    3c1c:	fd441ee3          	bne	s0,s4,3bf8 <fatfs_get_file_entry+0xa0>
    3c20:	fb5ff06f          	j	3bd4 <fatfs_get_file_entry+0x7c>
    3c24:	00040513          	mv	a0,s0
    3c28:	fffff097          	auipc	ra,0xfffff
    3c2c:	f1c080e7          	jalr	-228(ra) # 2b44 <fatfs_entry_lfn_invalid>
    3c30:	00050663          	beqz	a0,3c3c <fatfs_get_file_entry+0xe4>
    3c34:	10010ea3          	sb	zero,285(sp)
    3c38:	fe1ff06f          	j	3c18 <fatfs_get_file_entry+0xc0>
    3c3c:	00040593          	mv	a1,s0
    3c40:	01810513          	addi	a0,sp,24
    3c44:	fffff097          	auipc	ra,0xfffff
    3c48:	f34080e7          	jalr	-204(ra) # 2b78 <fatfs_entry_lfn_exists>
    3c4c:	06050663          	beqz	a0,3cb8 <fatfs_get_file_entry+0x160>
    3c50:	01810513          	addi	a0,sp,24
    3c54:	fffff097          	auipc	ra,0xfffff
    3c58:	ea0080e7          	jalr	-352(ra) # 2af4 <fatfs_lfn_cache_get>
    3c5c:	000b8593          	mv	a1,s7
    3c60:	fffff097          	auipc	ra,0xfffff
    3c64:	6dc080e7          	jalr	1756(ra) # 333c <fatfs_compare_names>
    3c68:	fc0506e3          	beqz	a0,3c34 <fatfs_get_file_entry+0xdc>
    3c6c:	02000613          	li	a2,32
    3c70:	00040593          	mv	a1,s0
    3c74:	000c0513          	mv	a0,s8
    3c78:	ffffe097          	auipc	ra,0xffffe
    3c7c:	144080e7          	jalr	324(ra) # 1dbc <memcpy>
    3c80:	00100513          	li	a0,1
    3c84:	14c12083          	lw	ra,332(sp)
    3c88:	14812403          	lw	s0,328(sp)
    3c8c:	14412483          	lw	s1,324(sp)
    3c90:	14012903          	lw	s2,320(sp)
    3c94:	13c12983          	lw	s3,316(sp)
    3c98:	13812a03          	lw	s4,312(sp)
    3c9c:	13412a83          	lw	s5,308(sp)
    3ca0:	13012b03          	lw	s6,304(sp)
    3ca4:	12c12b83          	lw	s7,300(sp)
    3ca8:	12812c03          	lw	s8,296(sp)
    3cac:	12412c83          	lw	s9,292(sp)
    3cb0:	15010113          	addi	sp,sp,336
    3cb4:	00008067          	ret
    3cb8:	00040513          	mv	a0,s0
    3cbc:	fffff097          	auipc	ra,0xfffff
    3cc0:	f0c080e7          	jalr	-244(ra) # 2bc8 <fatfs_entry_sfn_only>
    3cc4:	f4050ae3          	beqz	a0,3c18 <fatfs_get_file_entry+0xc0>
    3cc8:	00d00613          	li	a2,13
    3ccc:	00000593          	li	a1,0
    3cd0:	00090513          	mv	a0,s2
    3cd4:	ffffe097          	auipc	ra,0xffffe
    3cd8:	0cc080e7          	jalr	204(ra) # 1da0 <memset>
    3cdc:	00000793          	li	a5,0
    3ce0:	00f406b3          	add	a3,s0,a5
    3ce4:	0006c683          	lbu	a3,0(a3)
    3ce8:	00f90733          	add	a4,s2,a5
    3cec:	00178793          	addi	a5,a5,1
    3cf0:	00d70023          	sb	a3,0(a4)
    3cf4:	ff5796e3          	bne	a5,s5,3ce0 <fatfs_get_file_entry+0x188>
    3cf8:	00844703          	lbu	a4,8(s0)
    3cfc:	00944783          	lbu	a5,9(s0)
    3d00:	00a44683          	lbu	a3,10(s0)
    3d04:	00e108a3          	sb	a4,17(sp)
    3d08:	00f10923          	sb	a5,18(sp)
    3d0c:	fe070713          	addi	a4,a4,-32
    3d10:	fe078793          	addi	a5,a5,-32
    3d14:	00f037b3          	snez	a5,a5
    3d18:	00e03733          	snez	a4,a4
    3d1c:	00d109a3          	sb	a3,19(sp)
    3d20:	00e7e7b3          	or	a5,a5,a4
    3d24:	00079863          	bnez	a5,3d34 <fatfs_get_file_entry+0x1dc>
    3d28:	fe068693          	addi	a3,a3,-32
    3d2c:	02000793          	li	a5,32
    3d30:	00068a63          	beqz	a3,3d44 <fatfs_get_file_entry+0x1ec>
    3d34:	00814703          	lbu	a4,8(sp)
    3d38:	02e00793          	li	a5,46
    3d3c:	01671463          	bne	a4,s6,3d44 <fatfs_get_file_entry+0x1ec>
    3d40:	02000793          	li	a5,32
    3d44:	00f10823          	sb	a5,16(sp)
    3d48:	000b8593          	mv	a1,s7
    3d4c:	00090513          	mv	a0,s2
    3d50:	f11ff06f          	j	3c60 <fatfs_get_file_entry+0x108>

00003d54 <_open_directory>:
    3d54:	eb010113          	addi	sp,sp,-336
    3d58:	15212023          	sw	s2,320(sp)
    3d5c:	00006937          	lui	s2,0x6
    3d60:	12890913          	addi	s2,s2,296 # 6128 <_fs>
    3d64:	14812423          	sw	s0,328(sp)
    3d68:	00892403          	lw	s0,8(s2)
    3d6c:	14912223          	sw	s1,324(sp)
    3d70:	13312e23          	sw	s3,316(sp)
    3d74:	13412c23          	sw	s4,312(sp)
    3d78:	13512a23          	sw	s5,308(sp)
    3d7c:	13612823          	sw	s6,304(sp)
    3d80:	14112623          	sw	ra,332(sp)
    3d84:	00050a13          	mv	s4,a0
    3d88:	00058a93          	mv	s5,a1
    3d8c:	fffff097          	auipc	ra,0xfffff
    3d90:	368080e7          	jalr	872(ra) # 30f4 <fatfs_total_path_levels>
    3d94:	00050b13          	mv	s6,a0
    3d98:	00000493          	li	s1,0
    3d9c:	fff00993          	li	s3,-1
    3da0:	009b5863          	bge	s6,s1,3db0 <_open_directory+0x5c>
    3da4:	008aa023          	sw	s0,0(s5)
    3da8:	00100513          	li	a0,1
    3dac:	0240006f          	j	3dd0 <_open_directory+0x7c>
    3db0:	10400693          	li	a3,260
    3db4:	02c10613          	addi	a2,sp,44
    3db8:	00048593          	mv	a1,s1
    3dbc:	000a0513          	mv	a0,s4
    3dc0:	fffff097          	auipc	ra,0xfffff
    3dc4:	3a4080e7          	jalr	932(ra) # 3164 <fatfs_get_substring>
    3dc8:	03351863          	bne	a0,s3,3df8 <_open_directory+0xa4>
    3dcc:	00000513          	li	a0,0
    3dd0:	14c12083          	lw	ra,332(sp)
    3dd4:	14812403          	lw	s0,328(sp)
    3dd8:	14412483          	lw	s1,324(sp)
    3ddc:	14012903          	lw	s2,320(sp)
    3de0:	13c12983          	lw	s3,316(sp)
    3de4:	13812a03          	lw	s4,312(sp)
    3de8:	13412a83          	lw	s5,308(sp)
    3dec:	13012b03          	lw	s6,304(sp)
    3df0:	15010113          	addi	sp,sp,336
    3df4:	00008067          	ret
    3df8:	00c10693          	addi	a3,sp,12
    3dfc:	02c10613          	addi	a2,sp,44
    3e00:	00040593          	mv	a1,s0
    3e04:	00090513          	mv	a0,s2
    3e08:	00000097          	auipc	ra,0x0
    3e0c:	d50080e7          	jalr	-688(ra) # 3b58 <fatfs_get_file_entry>
    3e10:	fa050ee3          	beqz	a0,3dcc <_open_directory+0x78>
    3e14:	01714783          	lbu	a5,23(sp)
    3e18:	0107f793          	andi	a5,a5,16
    3e1c:	fa0788e3          	beqz	a5,3dcc <_open_directory+0x78>
    3e20:	02015403          	lhu	s0,32(sp)
    3e24:	02615783          	lhu	a5,38(sp)
    3e28:	00148493          	addi	s1,s1,1
    3e2c:	01041413          	slli	s0,s0,0x10
    3e30:	00f40433          	add	s0,s0,a5
    3e34:	f6dff06f          	j	3da0 <_open_directory+0x4c>

00003e38 <fl_opendir>:
    3e38:	fe010113          	addi	sp,sp,-32
    3e3c:	fff00793          	li	a5,-1
    3e40:	00f12623          	sw	a5,12(sp)
    3e44:	000067b7          	lui	a5,0x6
    3e48:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    3e4c:	00812c23          	sw	s0,24(sp)
    3e50:	01212823          	sw	s2,16(sp)
    3e54:	00112e23          	sw	ra,28(sp)
    3e58:	00912a23          	sw	s1,20(sp)
    3e5c:	00050913          	mv	s2,a0
    3e60:	00058413          	mv	s0,a1
    3e64:	00079663          	bnez	a5,3e70 <fl_opendir+0x38>
    3e68:	fffff097          	auipc	ra,0xfffff
    3e6c:	b50080e7          	jalr	-1200(ra) # 29b8 <fl_init>
    3e70:	000064b7          	lui	s1,0x6
    3e74:	12848493          	addi	s1,s1,296 # 6128 <_fs>
    3e78:	03c4a783          	lw	a5,60(s1)
    3e7c:	00078463          	beqz	a5,3e84 <fl_opendir+0x4c>
    3e80:	000780e7          	jalr	a5
    3e84:	00090513          	mv	a0,s2
    3e88:	fffff097          	auipc	ra,0xfffff
    3e8c:	26c080e7          	jalr	620(ra) # 30f4 <fatfs_total_path_levels>
    3e90:	fff00793          	li	a5,-1
    3e94:	02f51063          	bne	a0,a5,3eb4 <fl_opendir+0x7c>
    3e98:	0084a783          	lw	a5,8(s1)
    3e9c:	00f12623          	sw	a5,12(sp)
    3ea0:	00c12783          	lw	a5,12(sp)
    3ea4:	00042023          	sw	zero,0(s0)
    3ea8:	00040423          	sb	zero,8(s0)
    3eac:	00f42223          	sw	a5,4(s0)
    3eb0:	0180006f          	j	3ec8 <fl_opendir+0x90>
    3eb4:	00c10593          	addi	a1,sp,12
    3eb8:	00090513          	mv	a0,s2
    3ebc:	00000097          	auipc	ra,0x0
    3ec0:	e98080e7          	jalr	-360(ra) # 3d54 <_open_directory>
    3ec4:	fc051ee3          	bnez	a0,3ea0 <fl_opendir+0x68>
    3ec8:	0404a783          	lw	a5,64(s1)
    3ecc:	00078463          	beqz	a5,3ed4 <fl_opendir+0x9c>
    3ed0:	000780e7          	jalr	a5
    3ed4:	00c12703          	lw	a4,12(sp)
    3ed8:	fff00793          	li	a5,-1
    3edc:	00f71463          	bne	a4,a5,3ee4 <fl_opendir+0xac>
    3ee0:	00000413          	li	s0,0
    3ee4:	01c12083          	lw	ra,28(sp)
    3ee8:	00040513          	mv	a0,s0
    3eec:	01812403          	lw	s0,24(sp)
    3ef0:	01412483          	lw	s1,20(sp)
    3ef4:	01012903          	lw	s2,16(sp)
    3ef8:	02010113          	addi	sp,sp,32
    3efc:	00008067          	ret

00003f00 <_open_file>:
    3f00:	fc010113          	addi	sp,sp,-64
    3f04:	03312623          	sw	s3,44(sp)
    3f08:	02112e23          	sw	ra,60(sp)
    3f0c:	02812c23          	sw	s0,56(sp)
    3f10:	02912a23          	sw	s1,52(sp)
    3f14:	03212823          	sw	s2,48(sp)
    3f18:	00050993          	mv	s3,a0
    3f1c:	fffff097          	auipc	ra,0xfffff
    3f20:	8ac080e7          	jalr	-1876(ra) # 27c8 <_allocate_file>
    3f24:	06050463          	beqz	a0,3f8c <_open_file+0x8c>
    3f28:	01450913          	addi	s2,a0,20
    3f2c:	00050413          	mv	s0,a0
    3f30:	10400613          	li	a2,260
    3f34:	00000593          	li	a1,0
    3f38:	00090513          	mv	a0,s2
    3f3c:	ffffe097          	auipc	ra,0xffffe
    3f40:	e64080e7          	jalr	-412(ra) # 1da0 <memset>
    3f44:	11840493          	addi	s1,s0,280
    3f48:	10400613          	li	a2,260
    3f4c:	00000593          	li	a1,0
    3f50:	00048513          	mv	a0,s1
    3f54:	ffffe097          	auipc	ra,0xffffe
    3f58:	e4c080e7          	jalr	-436(ra) # 1da0 <memset>
    3f5c:	10400713          	li	a4,260
    3f60:	00048693          	mv	a3,s1
    3f64:	00070613          	mv	a2,a4
    3f68:	00090593          	mv	a1,s2
    3f6c:	00098513          	mv	a0,s3
    3f70:	fffff097          	auipc	ra,0xfffff
    3f74:	2dc080e7          	jalr	732(ra) # 324c <fatfs_split_path>
    3f78:	fff00793          	li	a5,-1
    3f7c:	02f51a63          	bne	a0,a5,3fb0 <_open_file+0xb0>
    3f80:	00040513          	mv	a0,s0
    3f84:	fffff097          	auipc	ra,0xfffff
    3f88:	8bc080e7          	jalr	-1860(ra) # 2840 <_free_file>
    3f8c:	00000413          	li	s0,0
    3f90:	03c12083          	lw	ra,60(sp)
    3f94:	00040513          	mv	a0,s0
    3f98:	03812403          	lw	s0,56(sp)
    3f9c:	03412483          	lw	s1,52(sp)
    3fa0:	03012903          	lw	s2,48(sp)
    3fa4:	02c12983          	lw	s3,44(sp)
    3fa8:	04010113          	addi	sp,sp,64
    3fac:	00008067          	ret
    3fb0:	00040513          	mv	a0,s0
    3fb4:	fffff097          	auipc	ra,0xfffff
    3fb8:	514080e7          	jalr	1300(ra) # 34c8 <_check_file_open>
    3fbc:	fc0512e3          	bnez	a0,3f80 <_open_file+0x80>
    3fc0:	01444783          	lbu	a5,20(s0)
    3fc4:	08079c63          	bnez	a5,405c <_open_file+0x15c>
    3fc8:	000067b7          	lui	a5,0x6
    3fcc:	1307a783          	lw	a5,304(a5) # 6130 <_fs+0x8>
    3fd0:	00f42023          	sw	a5,0(s0)
    3fd4:	00042583          	lw	a1,0(s0)
    3fd8:	00048613          	mv	a2,s1
    3fdc:	000064b7          	lui	s1,0x6
    3fe0:	00010693          	mv	a3,sp
    3fe4:	12848513          	addi	a0,s1,296 # 6128 <_fs>
    3fe8:	00000097          	auipc	ra,0x0
    3fec:	b70080e7          	jalr	-1168(ra) # 3b58 <fatfs_get_file_entry>
    3ff0:	f80508e3          	beqz	a0,3f80 <_open_file+0x80>
    3ff4:	00b14783          	lbu	a5,11(sp)
    3ff8:	0207f793          	andi	a5,a5,32
    3ffc:	f80782e3          	beqz	a5,3f80 <_open_file+0x80>
    4000:	00b00613          	li	a2,11
    4004:	00010593          	mv	a1,sp
    4008:	21c40513          	addi	a0,s0,540
    400c:	ffffe097          	auipc	ra,0xffffe
    4010:	db0080e7          	jalr	-592(ra) # 1dbc <memcpy>
    4014:	01c12783          	lw	a5,28(sp)
    4018:	01a15703          	lhu	a4,26(sp)
    401c:	00042423          	sw	zero,8(s0)
    4020:	00f42623          	sw	a5,12(s0)
    4024:	01415783          	lhu	a5,20(sp)
    4028:	42042a23          	sw	zero,1076(s0)
    402c:	00042823          	sw	zero,16(s0)
    4030:	01079793          	slli	a5,a5,0x10
    4034:	00e787b3          	add	a5,a5,a4
    4038:	00f42223          	sw	a5,4(s0)
    403c:	fff00793          	li	a5,-1
    4040:	42f42823          	sw	a5,1072(s0)
    4044:	22f42423          	sw	a5,552(s0)
    4048:	22f42623          	sw	a5,556(s0)
    404c:	12848513          	addi	a0,s1,296
    4050:	00000097          	auipc	ra,0x0
    4054:	858080e7          	jalr	-1960(ra) # 38a8 <fatfs_fat_purge>
    4058:	f39ff06f          	j	3f90 <_open_file+0x90>
    405c:	00040593          	mv	a1,s0
    4060:	00090513          	mv	a0,s2
    4064:	00000097          	auipc	ra,0x0
    4068:	cf0080e7          	jalr	-784(ra) # 3d54 <_open_directory>
    406c:	f60514e3          	bnez	a0,3fd4 <_open_file+0xd4>
    4070:	f11ff06f          	j	3f80 <_open_file+0x80>

00004074 <fatfs_sfn_exists>:
    4074:	fe010113          	addi	sp,sp,-32
    4078:	01212823          	sw	s2,16(sp)
    407c:	01312623          	sw	s3,12(sp)
    4080:	01412423          	sw	s4,8(sp)
    4084:	01512223          	sw	s5,4(sp)
    4088:	01612023          	sw	s6,0(sp)
    408c:	00112e23          	sw	ra,28(sp)
    4090:	00812c23          	sw	s0,24(sp)
    4094:	00912a23          	sw	s1,20(sp)
    4098:	00050993          	mv	s3,a0
    409c:	00058a93          	mv	s5,a1
    40a0:	00060b13          	mv	s6,a2
    40a4:	00000913          	li	s2,0
    40a8:	24450a13          	addi	s4,a0,580
    40ac:	00000693          	li	a3,0
    40b0:	00090613          	mv	a2,s2
    40b4:	000a8593          	mv	a1,s5
    40b8:	00098513          	mv	a0,s3
    40bc:	00000097          	auipc	ra,0x0
    40c0:	94c080e7          	jalr	-1716(ra) # 3a08 <fatfs_sector_reader>
    40c4:	00050413          	mv	s0,a0
    40c8:	06050263          	beqz	a0,412c <fatfs_sfn_exists+0xb8>
    40cc:	00190913          	addi	s2,s2,1
    40d0:	04498493          	addi	s1,s3,68
    40d4:	00048513          	mv	a0,s1
    40d8:	fffff097          	auipc	ra,0xfffff
    40dc:	a58080e7          	jalr	-1448(ra) # 2b30 <fatfs_entry_lfn_text>
    40e0:	00050863          	beqz	a0,40f0 <fatfs_sfn_exists+0x7c>
    40e4:	02048493          	addi	s1,s1,32
    40e8:	ff4496e3          	bne	s1,s4,40d4 <fatfs_sfn_exists+0x60>
    40ec:	fc1ff06f          	j	40ac <fatfs_sfn_exists+0x38>
    40f0:	00048513          	mv	a0,s1
    40f4:	fffff097          	auipc	ra,0xfffff
    40f8:	a50080e7          	jalr	-1456(ra) # 2b44 <fatfs_entry_lfn_invalid>
    40fc:	fe0514e3          	bnez	a0,40e4 <fatfs_sfn_exists+0x70>
    4100:	00048513          	mv	a0,s1
    4104:	fffff097          	auipc	ra,0xfffff
    4108:	ac4080e7          	jalr	-1340(ra) # 2bc8 <fatfs_entry_sfn_only>
    410c:	00050413          	mv	s0,a0
    4110:	fc050ae3          	beqz	a0,40e4 <fatfs_sfn_exists+0x70>
    4114:	00b00613          	li	a2,11
    4118:	000b0593          	mv	a1,s6
    411c:	00048513          	mv	a0,s1
    4120:	ffffe097          	auipc	ra,0xffffe
    4124:	ce0080e7          	jalr	-800(ra) # 1e00 <strncmp>
    4128:	fa051ee3          	bnez	a0,40e4 <fatfs_sfn_exists+0x70>
    412c:	01c12083          	lw	ra,28(sp)
    4130:	00040513          	mv	a0,s0
    4134:	01812403          	lw	s0,24(sp)
    4138:	01412483          	lw	s1,20(sp)
    413c:	01012903          	lw	s2,16(sp)
    4140:	00c12983          	lw	s3,12(sp)
    4144:	00812a03          	lw	s4,8(sp)
    4148:	00412a83          	lw	s5,4(sp)
    414c:	00012b03          	lw	s6,0(sp)
    4150:	02010113          	addi	sp,sp,32
    4154:	00008067          	ret

00004158 <fatfs_update_file_length>:
    4158:	03852783          	lw	a5,56(a0)
    415c:	14078e63          	beqz	a5,42b8 <fatfs_update_file_length+0x160>
    4160:	fd010113          	addi	sp,sp,-48
    4164:	02912223          	sw	s1,36(sp)
    4168:	03212023          	sw	s2,32(sp)
    416c:	01312e23          	sw	s3,28(sp)
    4170:	01412c23          	sw	s4,24(sp)
    4174:	01612823          	sw	s6,16(sp)
    4178:	01712623          	sw	s7,12(sp)
    417c:	02112623          	sw	ra,44(sp)
    4180:	02812423          	sw	s0,40(sp)
    4184:	01512a23          	sw	s5,20(sp)
    4188:	00068913          	mv	s2,a3
    418c:	00060b93          	mv	s7,a2
    4190:	00058b13          	mv	s6,a1
    4194:	00050493          	mv	s1,a0
    4198:	00000993          	li	s3,0
    419c:	24450a13          	addi	s4,a0,580
    41a0:	00000693          	li	a3,0
    41a4:	00098613          	mv	a2,s3
    41a8:	000b0593          	mv	a1,s6
    41ac:	00048513          	mv	a0,s1
    41b0:	00000097          	auipc	ra,0x0
    41b4:	858080e7          	jalr	-1960(ra) # 3a08 <fatfs_sector_reader>
    41b8:	0c050863          	beqz	a0,4288 <fatfs_update_file_length+0x130>
    41bc:	04448413          	addi	s0,s1,68
    41c0:	00198993          	addi	s3,s3,1
    41c4:	00040a93          	mv	s5,s0
    41c8:	00040513          	mv	a0,s0
    41cc:	fffff097          	auipc	ra,0xfffff
    41d0:	964080e7          	jalr	-1692(ra) # 2b30 <fatfs_entry_lfn_text>
    41d4:	0a051463          	bnez	a0,427c <fatfs_update_file_length+0x124>
    41d8:	00040513          	mv	a0,s0
    41dc:	fffff097          	auipc	ra,0xfffff
    41e0:	968080e7          	jalr	-1688(ra) # 2b44 <fatfs_entry_lfn_invalid>
    41e4:	08051c63          	bnez	a0,427c <fatfs_update_file_length+0x124>
    41e8:	00040513          	mv	a0,s0
    41ec:	fffff097          	auipc	ra,0xfffff
    41f0:	9dc080e7          	jalr	-1572(ra) # 2bc8 <fatfs_entry_sfn_only>
    41f4:	08050463          	beqz	a0,427c <fatfs_update_file_length+0x124>
    41f8:	00b00613          	li	a2,11
    41fc:	000b8593          	mv	a1,s7
    4200:	00040513          	mv	a0,s0
    4204:	ffffe097          	auipc	ra,0xffffe
    4208:	bfc080e7          	jalr	-1028(ra) # 1e00 <strncmp>
    420c:	06051863          	bnez	a0,427c <fatfs_update_file_length+0x124>
    4210:	00895793          	srli	a5,s2,0x8
    4214:	01240e23          	sb	s2,28(s0)
    4218:	00f40ea3          	sb	a5,29(s0)
    421c:	01095793          	srli	a5,s2,0x10
    4220:	01895913          	srli	s2,s2,0x18
    4224:	00f40f23          	sb	a5,30(s0)
    4228:	01240fa3          	sb	s2,31(s0)
    422c:	00040593          	mv	a1,s0
    4230:	02000613          	li	a2,32
    4234:	00040513          	mv	a0,s0
    4238:	ffffe097          	auipc	ra,0xffffe
    423c:	b84080e7          	jalr	-1148(ra) # 1dbc <memcpy>
    4240:	02812403          	lw	s0,40(sp)
    4244:	0384a783          	lw	a5,56(s1)
    4248:	2444a503          	lw	a0,580(s1)
    424c:	02c12083          	lw	ra,44(sp)
    4250:	02412483          	lw	s1,36(sp)
    4254:	02012903          	lw	s2,32(sp)
    4258:	01c12983          	lw	s3,28(sp)
    425c:	01812a03          	lw	s4,24(sp)
    4260:	01012b03          	lw	s6,16(sp)
    4264:	00c12b83          	lw	s7,12(sp)
    4268:	000a8593          	mv	a1,s5
    426c:	01412a83          	lw	s5,20(sp)
    4270:	00100613          	li	a2,1
    4274:	03010113          	addi	sp,sp,48
    4278:	00078067          	jr	a5
    427c:	02040413          	addi	s0,s0,32
    4280:	f54414e3          	bne	s0,s4,41c8 <fatfs_update_file_length+0x70>
    4284:	f1dff06f          	j	41a0 <fatfs_update_file_length+0x48>
    4288:	02c12083          	lw	ra,44(sp)
    428c:	02812403          	lw	s0,40(sp)
    4290:	02412483          	lw	s1,36(sp)
    4294:	02012903          	lw	s2,32(sp)
    4298:	01c12983          	lw	s3,28(sp)
    429c:	01812a03          	lw	s4,24(sp)
    42a0:	01412a83          	lw	s5,20(sp)
    42a4:	01012b03          	lw	s6,16(sp)
    42a8:	00c12b83          	lw	s7,12(sp)
    42ac:	00000513          	li	a0,0
    42b0:	03010113          	addi	sp,sp,48
    42b4:	00008067          	ret
    42b8:	00000513          	li	a0,0
    42bc:	00008067          	ret

000042c0 <fatfs_list_directory_next>:
    42c0:	ec010113          	addi	sp,sp,-320
    42c4:	13212823          	sw	s2,304(sp)
    42c8:	13312623          	sw	s3,300(sp)
    42cc:	13412423          	sw	s4,296(sp)
    42d0:	13512223          	sw	s5,292(sp)
    42d4:	13612023          	sw	s6,288(sp)
    42d8:	12112e23          	sw	ra,316(sp)
    42dc:	12812c23          	sw	s0,312(sp)
    42e0:	12912a23          	sw	s1,308(sp)
    42e4:	00050a13          	mv	s4,a0
    42e8:	00058913          	mv	s2,a1
    42ec:	00060993          	mv	s3,a2
    42f0:	10010ea3          	sb	zero,285(sp)
    42f4:	04450a93          	addi	s5,a0,68
    42f8:	00f00b13          	li	s6,15
    42fc:	00092603          	lw	a2,0(s2)
    4300:	00492583          	lw	a1,4(s2)
    4304:	00000693          	li	a3,0
    4308:	000a0513          	mv	a0,s4
    430c:	fffff097          	auipc	ra,0xfffff
    4310:	6fc080e7          	jalr	1788(ra) # 3a08 <fatfs_sector_reader>
    4314:	10050c63          	beqz	a0,442c <fatfs_list_directory_next+0x16c>
    4318:	00894483          	lbu	s1,8(s2)
    431c:	00549413          	slli	s0,s1,0x5
    4320:	008a8433          	add	s0,s5,s0
    4324:	009b7c63          	bgeu	s6,s1,433c <fatfs_list_directory_next+0x7c>
    4328:	00092783          	lw	a5,0(s2)
    432c:	00090423          	sb	zero,8(s2)
    4330:	00178793          	addi	a5,a5,1
    4334:	00f92023          	sw	a5,0(s2)
    4338:	fc5ff06f          	j	42fc <fatfs_list_directory_next+0x3c>
    433c:	00040513          	mv	a0,s0
    4340:	ffffe097          	auipc	ra,0xffffe
    4344:	7f0080e7          	jalr	2032(ra) # 2b30 <fatfs_entry_lfn_text>
    4348:	02050263          	beqz	a0,436c <fatfs_list_directory_next+0xac>
    434c:	00040593          	mv	a1,s0
    4350:	01810513          	addi	a0,sp,24
    4354:	ffffe097          	auipc	ra,0xffffe
    4358:	6d4080e7          	jalr	1748(ra) # 2a28 <fatfs_lfn_cache_entry>
    435c:	00148493          	addi	s1,s1,1
    4360:	0ff4f493          	zext.b	s1,s1
    4364:	02040413          	addi	s0,s0,32
    4368:	fbdff06f          	j	4324 <fatfs_list_directory_next+0x64>
    436c:	00040513          	mv	a0,s0
    4370:	ffffe097          	auipc	ra,0xffffe
    4374:	7d4080e7          	jalr	2004(ra) # 2b44 <fatfs_entry_lfn_invalid>
    4378:	00050663          	beqz	a0,4384 <fatfs_list_directory_next+0xc4>
    437c:	10010ea3          	sb	zero,285(sp)
    4380:	fddff06f          	j	435c <fatfs_list_directory_next+0x9c>
    4384:	00040593          	mv	a1,s0
    4388:	01810513          	addi	a0,sp,24
    438c:	ffffe097          	auipc	ra,0xffffe
    4390:	7ec080e7          	jalr	2028(ra) # 2b78 <fatfs_entry_lfn_exists>
    4394:	0c050063          	beqz	a0,4454 <fatfs_list_directory_next+0x194>
    4398:	01810513          	addi	a0,sp,24
    439c:	ffffe097          	auipc	ra,0xffffe
    43a0:	758080e7          	jalr	1880(ra) # 2af4 <fatfs_lfn_cache_get>
    43a4:	00050593          	mv	a1,a0
    43a8:	10300613          	li	a2,259
    43ac:	00098513          	mv	a0,s3
    43b0:	ffffe097          	auipc	ra,0xffffe
    43b4:	a90080e7          	jalr	-1392(ra) # 1e40 <strncpy>
    43b8:	00040513          	mv	a0,s0
    43bc:	fffff097          	auipc	ra,0xfffff
    43c0:	84c080e7          	jalr	-1972(ra) # 2c08 <fatfs_entry_is_dir>
    43c4:	10a98223          	sb	a0,260(s3)
    43c8:	01d44783          	lbu	a5,29(s0)
    43cc:	01c44703          	lbu	a4,28(s0)
    43d0:	00148493          	addi	s1,s1,1
    43d4:	00879793          	slli	a5,a5,0x8
    43d8:	00e7e7b3          	or	a5,a5,a4
    43dc:	01e44703          	lbu	a4,30(s0)
    43e0:	00100513          	li	a0,1
    43e4:	01071713          	slli	a4,a4,0x10
    43e8:	00f76733          	or	a4,a4,a5
    43ec:	01f44783          	lbu	a5,31(s0)
    43f0:	01879793          	slli	a5,a5,0x18
    43f4:	00e7e7b3          	or	a5,a5,a4
    43f8:	10f9a623          	sw	a5,268(s3)
    43fc:	01544783          	lbu	a5,21(s0)
    4400:	01444703          	lbu	a4,20(s0)
    4404:	01a44683          	lbu	a3,26(s0)
    4408:	00879793          	slli	a5,a5,0x8
    440c:	00e7e7b3          	or	a5,a5,a4
    4410:	01b44703          	lbu	a4,27(s0)
    4414:	01079793          	slli	a5,a5,0x10
    4418:	00871713          	slli	a4,a4,0x8
    441c:	00d76733          	or	a4,a4,a3
    4420:	00e7e7b3          	or	a5,a5,a4
    4424:	10f9a423          	sw	a5,264(s3)
    4428:	00990423          	sb	s1,8(s2)
    442c:	13c12083          	lw	ra,316(sp)
    4430:	13812403          	lw	s0,312(sp)
    4434:	13412483          	lw	s1,308(sp)
    4438:	13012903          	lw	s2,304(sp)
    443c:	12c12983          	lw	s3,300(sp)
    4440:	12812a03          	lw	s4,296(sp)
    4444:	12412a83          	lw	s5,292(sp)
    4448:	12012b03          	lw	s6,288(sp)
    444c:	14010113          	addi	sp,sp,320
    4450:	00008067          	ret
    4454:	00040513          	mv	a0,s0
    4458:	ffffe097          	auipc	ra,0xffffe
    445c:	770080e7          	jalr	1904(ra) # 2bc8 <fatfs_entry_sfn_only>
    4460:	ee050ee3          	beqz	a0,435c <fatfs_list_directory_next+0x9c>
    4464:	00810a13          	addi	s4,sp,8
    4468:	00d00613          	li	a2,13
    446c:	00000593          	li	a1,0
    4470:	000a0513          	mv	a0,s4
    4474:	10010ea3          	sb	zero,285(sp)
    4478:	ffffe097          	auipc	ra,0xffffe
    447c:	928080e7          	jalr	-1752(ra) # 1da0 <memset>
    4480:	00000793          	li	a5,0
    4484:	00800713          	li	a4,8
    4488:	00f40633          	add	a2,s0,a5
    448c:	00064603          	lbu	a2,0(a2)
    4490:	00fa06b3          	add	a3,s4,a5
    4494:	00178793          	addi	a5,a5,1
    4498:	00c68023          	sb	a2,0(a3)
    449c:	fee796e3          	bne	a5,a4,4488 <fatfs_list_directory_next+0x1c8>
    44a0:	00844783          	lbu	a5,8(s0)
    44a4:	00944703          	lbu	a4,9(s0)
    44a8:	00a44683          	lbu	a3,10(s0)
    44ac:	00f108a3          	sb	a5,17(sp)
    44b0:	00e10923          	sb	a4,18(sp)
    44b4:	fe078793          	addi	a5,a5,-32
    44b8:	fe070713          	addi	a4,a4,-32
    44bc:	00f037b3          	snez	a5,a5
    44c0:	00e03733          	snez	a4,a4
    44c4:	00d109a3          	sb	a3,19(sp)
    44c8:	00e7e7b3          	or	a5,a5,a4
    44cc:	00079863          	bnez	a5,44dc <fatfs_list_directory_next+0x21c>
    44d0:	fe068693          	addi	a3,a3,-32
    44d4:	02000793          	li	a5,32
    44d8:	00068a63          	beqz	a3,44ec <fatfs_list_directory_next+0x22c>
    44dc:	00814703          	lbu	a4,8(sp)
    44e0:	02e00793          	li	a5,46
    44e4:	00f71463          	bne	a4,a5,44ec <fatfs_list_directory_next+0x22c>
    44e8:	02000793          	li	a5,32
    44ec:	000a0593          	mv	a1,s4
    44f0:	00098513          	mv	a0,s3
    44f4:	00f10823          	sb	a5,16(sp)
    44f8:	fffff097          	auipc	ra,0xfffff
    44fc:	054080e7          	jalr	84(ra) # 354c <fatfs_get_sfn_display_name>
    4500:	eb9ff06f          	j	43b8 <fatfs_list_directory_next+0xf8>

00004504 <fl_readdir>:
    4504:	000067b7          	lui	a5,0x6
    4508:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    450c:	fd010113          	addi	sp,sp,-48
    4510:	03212023          	sw	s2,32(sp)
    4514:	01312e23          	sw	s3,28(sp)
    4518:	02112623          	sw	ra,44(sp)
    451c:	02812423          	sw	s0,40(sp)
    4520:	02912223          	sw	s1,36(sp)
    4524:	00050913          	mv	s2,a0
    4528:	00058993          	mv	s3,a1
    452c:	00079663          	bnez	a5,4538 <fl_readdir+0x34>
    4530:	ffffe097          	auipc	ra,0xffffe
    4534:	488080e7          	jalr	1160(ra) # 29b8 <fl_init>
    4538:	000064b7          	lui	s1,0x6
    453c:	12848413          	addi	s0,s1,296 # 6128 <_fs>
    4540:	03c42783          	lw	a5,60(s0)
    4544:	00078463          	beqz	a5,454c <fl_readdir+0x48>
    4548:	000780e7          	jalr	a5
    454c:	00098613          	mv	a2,s3
    4550:	00090593          	mv	a1,s2
    4554:	12848513          	addi	a0,s1,296
    4558:	00000097          	auipc	ra,0x0
    455c:	d68080e7          	jalr	-664(ra) # 42c0 <fatfs_list_directory_next>
    4560:	04042783          	lw	a5,64(s0)
    4564:	00078863          	beqz	a5,4574 <fl_readdir+0x70>
    4568:	00a12623          	sw	a0,12(sp)
    456c:	000780e7          	jalr	a5
    4570:	00c12503          	lw	a0,12(sp)
    4574:	02c12083          	lw	ra,44(sp)
    4578:	02812403          	lw	s0,40(sp)
    457c:	00154513          	xori	a0,a0,1
    4580:	02412483          	lw	s1,36(sp)
    4584:	02012903          	lw	s2,32(sp)
    4588:	01c12983          	lw	s3,28(sp)
    458c:	40a00533          	neg	a0,a0
    4590:	03010113          	addi	sp,sp,48
    4594:	00008067          	ret

00004598 <_read_sectors>:
    4598:	fd010113          	addi	sp,sp,-48
    459c:	01512a23          	sw	s5,20(sp)
    45a0:	00006ab7          	lui	s5,0x6
    45a4:	01312e23          	sw	s3,28(sp)
    45a8:	128ac983          	lbu	s3,296(s5) # 6128 <_fs>
    45ac:	01612823          	sw	s6,16(sp)
    45b0:	00058b13          	mv	s6,a1
    45b4:	02912223          	sw	s1,36(sp)
    45b8:	00098593          	mv	a1,s3
    45bc:	00050493          	mv	s1,a0
    45c0:	000b0513          	mv	a0,s6
    45c4:	02112623          	sw	ra,44(sp)
    45c8:	02812423          	sw	s0,40(sp)
    45cc:	01412c23          	sw	s4,24(sp)
    45d0:	00068413          	mv	s0,a3
    45d4:	01712623          	sw	s7,12(sp)
    45d8:	01812423          	sw	s8,8(sp)
    45dc:	03212023          	sw	s2,32(sp)
    45e0:	00060c13          	mv	s8,a2
    45e4:	ffffd097          	auipc	ra,0xffffd
    45e8:	710080e7          	jalr	1808(ra) # 1cf4 <__udivsi3>
    45ec:	00050a13          	mv	s4,a0
    45f0:	00098593          	mv	a1,s3
    45f4:	000b0513          	mv	a0,s6
    45f8:	ffffd097          	auipc	ra,0xffffd
    45fc:	744080e7          	jalr	1860(ra) # 1d3c <__umodsi3>
    4600:	00a407b3          	add	a5,s0,a0
    4604:	00050b93          	mv	s7,a0
    4608:	00f9fe63          	bgeu	s3,a5,4624 <_read_sectors+0x8c>
    460c:	000a0593          	mv	a1,s4
    4610:	00098513          	mv	a0,s3
    4614:	ffffe097          	auipc	ra,0xffffe
    4618:	f10080e7          	jalr	-240(ra) # 2524 <__mulsi3>
    461c:	416987b3          	sub	a5,s3,s6
    4620:	00f50433          	add	s0,a0,a5
    4624:	2284a903          	lw	s2,552(s1)
    4628:	07491863          	bne	s2,s4,4698 <_read_sectors+0x100>
    462c:	22c4a583          	lw	a1,556(s1)
    4630:	fff00793          	li	a5,-1
    4634:	02f58663          	beq	a1,a5,4660 <_read_sectors+0xc8>
    4638:	128a8513          	addi	a0,s5,296
    463c:	ffffe097          	auipc	ra,0xffffe
    4640:	24c080e7          	jalr	588(ra) # 2888 <fatfs_lba_of_cluster>
    4644:	017505b3          	add	a1,a0,s7
    4648:	00040693          	mv	a3,s0
    464c:	000c0613          	mv	a2,s8
    4650:	128a8513          	addi	a0,s5,296
    4654:	ffffe097          	auipc	ra,0xffffe
    4658:	280080e7          	jalr	640(ra) # 28d4 <fatfs_sector_read>
    465c:	00051463          	bnez	a0,4664 <_read_sectors+0xcc>
    4660:	00000413          	li	s0,0
    4664:	02c12083          	lw	ra,44(sp)
    4668:	00040513          	mv	a0,s0
    466c:	02812403          	lw	s0,40(sp)
    4670:	02412483          	lw	s1,36(sp)
    4674:	02012903          	lw	s2,32(sp)
    4678:	01c12983          	lw	s3,28(sp)
    467c:	01812a03          	lw	s4,24(sp)
    4680:	01412a83          	lw	s5,20(sp)
    4684:	01012b03          	lw	s6,16(sp)
    4688:	00c12b83          	lw	s7,12(sp)
    468c:	00812c03          	lw	s8,8(sp)
    4690:	03010113          	addi	sp,sp,48
    4694:	00008067          	ret
    4698:	033b6463          	bltu	s6,s3,46c0 <_read_sectors+0x128>
    469c:	00190793          	addi	a5,s2,1
    46a0:	03479063          	bne	a5,s4,46c0 <_read_sectors+0x128>
    46a4:	22c4a583          	lw	a1,556(s1)
    46a8:	03496263          	bltu	s2,s4,46cc <_read_sectors+0x134>
    46ac:	fff00793          	li	a5,-1
    46b0:	faf588e3          	beq	a1,a5,4660 <_read_sectors+0xc8>
    46b4:	22b4a623          	sw	a1,556(s1)
    46b8:	2344a423          	sw	s4,552(s1)
    46bc:	f7dff06f          	j	4638 <_read_sectors+0xa0>
    46c0:	0044a583          	lw	a1,4(s1)
    46c4:	00000913          	li	s2,0
    46c8:	fe1ff06f          	j	46a8 <_read_sectors+0x110>
    46cc:	128a8513          	addi	a0,s5,296
    46d0:	fffff097          	auipc	ra,0xfffff
    46d4:	230080e7          	jalr	560(ra) # 3900 <fatfs_find_next_cluster>
    46d8:	00050593          	mv	a1,a0
    46dc:	00190913          	addi	s2,s2,1
    46e0:	fc9ff06f          	j	46a8 <_read_sectors+0x110>

000046e4 <fatfs_set_fs_info_next_free_cluster>:
    46e4:	03052783          	lw	a5,48(a0)
    46e8:	0a078463          	beqz	a5,4790 <fatfs_set_fs_info_next_free_cluster+0xac>
    46ec:	fe010113          	addi	sp,sp,-32
    46f0:	01c52783          	lw	a5,28(a0)
    46f4:	00912a23          	sw	s1,20(sp)
    46f8:	00058493          	mv	s1,a1
    46fc:	01855583          	lhu	a1,24(a0)
    4700:	00812c23          	sw	s0,24(sp)
    4704:	00112e23          	sw	ra,28(sp)
    4708:	00f585b3          	add	a1,a1,a5
    470c:	00050413          	mv	s0,a0
    4710:	ffffe097          	auipc	ra,0xffffe
    4714:	fcc080e7          	jalr	-52(ra) # 26dc <fatfs_fat_read_sector>
    4718:	00050593          	mv	a1,a0
    471c:	06050063          	beqz	a0,477c <fatfs_set_fs_info_next_free_cluster+0x98>
    4720:	20852783          	lw	a5,520(a0)
    4724:	0084d713          	srli	a4,s1,0x8
    4728:	00100613          	li	a2,1
    472c:	1e978623          	sb	s1,492(a5)
    4730:	20852783          	lw	a5,520(a0)
    4734:	1ee786a3          	sb	a4,493(a5)
    4738:	20852783          	lw	a5,520(a0)
    473c:	0104d713          	srli	a4,s1,0x10
    4740:	1ee78723          	sb	a4,494(a5)
    4744:	20852783          	lw	a5,520(a0)
    4748:	0184d713          	srli	a4,s1,0x18
    474c:	1ee787a3          	sb	a4,495(a5)
    4750:	03842783          	lw	a5,56(s0)
    4754:	20c52223          	sw	a2,516(a0)
    4758:	02942223          	sw	s1,36(s0)
    475c:	00078a63          	beqz	a5,4770 <fatfs_set_fs_info_next_free_cluster+0x8c>
    4760:	20052503          	lw	a0,512(a0)
    4764:	00b12623          	sw	a1,12(sp)
    4768:	000780e7          	jalr	a5
    476c:	00c12583          	lw	a1,12(sp)
    4770:	fff00793          	li	a5,-1
    4774:	20f5a023          	sw	a5,512(a1)
    4778:	2005a223          	sw	zero,516(a1)
    477c:	01c12083          	lw	ra,28(sp)
    4780:	01812403          	lw	s0,24(sp)
    4784:	01412483          	lw	s1,20(sp)
    4788:	02010113          	addi	sp,sp,32
    478c:	00008067          	ret
    4790:	00008067          	ret

00004794 <fatfs_find_blank_cluster>:
    4794:	fd010113          	addi	sp,sp,-48
    4798:	01312e23          	sw	s3,28(sp)
    479c:	100009b7          	lui	s3,0x10000
    47a0:	02912223          	sw	s1,36(sp)
    47a4:	03212023          	sw	s2,32(sp)
    47a8:	02112623          	sw	ra,44(sp)
    47ac:	02812423          	sw	s0,40(sp)
    47b0:	00050913          	mv	s2,a0
    47b4:	00058493          	mv	s1,a1
    47b8:	fff98993          	addi	s3,s3,-1 # fffffff <__stacktop+0xffeffff>
    47bc:	03092783          	lw	a5,48(s2)
    47c0:	0074d413          	srli	s0,s1,0x7
    47c4:	00079463          	bnez	a5,47cc <fatfs_find_blank_cluster+0x38>
    47c8:	0084d413          	srli	s0,s1,0x8
    47cc:	02092783          	lw	a5,32(s2)
    47d0:	0cf47863          	bgeu	s0,a5,48a0 <fatfs_find_blank_cluster+0x10c>
    47d4:	01492583          	lw	a1,20(s2)
    47d8:	00090513          	mv	a0,s2
    47dc:	00c12623          	sw	a2,12(sp)
    47e0:	00b405b3          	add	a1,s0,a1
    47e4:	ffffe097          	auipc	ra,0xffffe
    47e8:	ef8080e7          	jalr	-264(ra) # 26dc <fatfs_fat_read_sector>
    47ec:	0a050a63          	beqz	a0,48a0 <fatfs_find_blank_cluster+0x10c>
    47f0:	03092783          	lw	a5,48(s2)
    47f4:	20852703          	lw	a4,520(a0)
    47f8:	00c12603          	lw	a2,12(sp)
    47fc:	04079a63          	bnez	a5,4850 <fatfs_find_blank_cluster+0xbc>
    4800:	00841413          	slli	s0,s0,0x8
    4804:	40848433          	sub	s0,s1,s0
    4808:	00141413          	slli	s0,s0,0x1
    480c:	01041413          	slli	s0,s0,0x10
    4810:	01045413          	srli	s0,s0,0x10
    4814:	00870733          	add	a4,a4,s0
    4818:	00174783          	lbu	a5,1(a4)
    481c:	00074703          	lbu	a4,0(a4)
    4820:	00879793          	slli	a5,a5,0x8
    4824:	00e787b3          	add	a5,a5,a4
    4828:	06079863          	bnez	a5,4898 <fatfs_find_blank_cluster+0x104>
    482c:	00962023          	sw	s1,0(a2)
    4830:	00100513          	li	a0,1
    4834:	02c12083          	lw	ra,44(sp)
    4838:	02812403          	lw	s0,40(sp)
    483c:	02412483          	lw	s1,36(sp)
    4840:	02012903          	lw	s2,32(sp)
    4844:	01c12983          	lw	s3,28(sp)
    4848:	03010113          	addi	sp,sp,48
    484c:	00008067          	ret
    4850:	00741413          	slli	s0,s0,0x7
    4854:	40848433          	sub	s0,s1,s0
    4858:	00241413          	slli	s0,s0,0x2
    485c:	01041413          	slli	s0,s0,0x10
    4860:	01045413          	srli	s0,s0,0x10
    4864:	00870733          	add	a4,a4,s0
    4868:	00374783          	lbu	a5,3(a4)
    486c:	00274683          	lbu	a3,2(a4)
    4870:	01879793          	slli	a5,a5,0x18
    4874:	01069693          	slli	a3,a3,0x10
    4878:	00d787b3          	add	a5,a5,a3
    487c:	00074683          	lbu	a3,0(a4)
    4880:	00174703          	lbu	a4,1(a4)
    4884:	00d787b3          	add	a5,a5,a3
    4888:	00871713          	slli	a4,a4,0x8
    488c:	00e787b3          	add	a5,a5,a4
    4890:	0137f7b3          	and	a5,a5,s3
    4894:	f95ff06f          	j	4828 <fatfs_find_blank_cluster+0x94>
    4898:	00148493          	addi	s1,s1,1
    489c:	f21ff06f          	j	47bc <fatfs_find_blank_cluster+0x28>
    48a0:	00000513          	li	a0,0
    48a4:	f91ff06f          	j	4834 <fatfs_find_blank_cluster+0xa0>

000048a8 <fatfs_fat_set_cluster>:
    48a8:	03052783          	lw	a5,48(a0)
    48ac:	fe010113          	addi	sp,sp,-32
    48b0:	00812c23          	sw	s0,24(sp)
    48b4:	00912a23          	sw	s1,20(sp)
    48b8:	01212823          	sw	s2,16(sp)
    48bc:	00112e23          	sw	ra,28(sp)
    48c0:	00050913          	mv	s2,a0
    48c4:	00058413          	mv	s0,a1
    48c8:	0085d493          	srli	s1,a1,0x8
    48cc:	00078463          	beqz	a5,48d4 <fatfs_fat_set_cluster+0x2c>
    48d0:	0075d493          	srli	s1,a1,0x7
    48d4:	01492583          	lw	a1,20(s2)
    48d8:	00090513          	mv	a0,s2
    48dc:	00c12623          	sw	a2,12(sp)
    48e0:	00b485b3          	add	a1,s1,a1
    48e4:	ffffe097          	auipc	ra,0xffffe
    48e8:	df8080e7          	jalr	-520(ra) # 26dc <fatfs_fat_read_sector>
    48ec:	00050793          	mv	a5,a0
    48f0:	00000513          	li	a0,0
    48f4:	04078663          	beqz	a5,4940 <fatfs_fat_set_cluster+0x98>
    48f8:	03092683          	lw	a3,48(s2)
    48fc:	2087a703          	lw	a4,520(a5)
    4900:	00c12603          	lw	a2,12(sp)
    4904:	04069a63          	bnez	a3,4958 <fatfs_fat_set_cluster+0xb0>
    4908:	00849493          	slli	s1,s1,0x8
    490c:	40940433          	sub	s0,s0,s1
    4910:	00141413          	slli	s0,s0,0x1
    4914:	01041413          	slli	s0,s0,0x10
    4918:	01045413          	srli	s0,s0,0x10
    491c:	00870733          	add	a4,a4,s0
    4920:	00c70023          	sb	a2,0(a4)
    4924:	2087a703          	lw	a4,520(a5)
    4928:	00865613          	srli	a2,a2,0x8
    492c:	00870733          	add	a4,a4,s0
    4930:	00c700a3          	sb	a2,1(a4)
    4934:	00100713          	li	a4,1
    4938:	20e7a223          	sw	a4,516(a5)
    493c:	00100513          	li	a0,1
    4940:	01c12083          	lw	ra,28(sp)
    4944:	01812403          	lw	s0,24(sp)
    4948:	01412483          	lw	s1,20(sp)
    494c:	01012903          	lw	s2,16(sp)
    4950:	02010113          	addi	sp,sp,32
    4954:	00008067          	ret
    4958:	00749493          	slli	s1,s1,0x7
    495c:	40940433          	sub	s0,s0,s1
    4960:	00241413          	slli	s0,s0,0x2
    4964:	01041413          	slli	s0,s0,0x10
    4968:	01045413          	srli	s0,s0,0x10
    496c:	00870733          	add	a4,a4,s0
    4970:	00c70023          	sb	a2,0(a4)
    4974:	2087a703          	lw	a4,520(a5)
    4978:	00865693          	srli	a3,a2,0x8
    497c:	00870733          	add	a4,a4,s0
    4980:	00d700a3          	sb	a3,1(a4)
    4984:	2087a703          	lw	a4,520(a5)
    4988:	01065693          	srli	a3,a2,0x10
    498c:	01865613          	srli	a2,a2,0x18
    4990:	00870733          	add	a4,a4,s0
    4994:	00d70123          	sb	a3,2(a4)
    4998:	2087a703          	lw	a4,520(a5)
    499c:	00870733          	add	a4,a4,s0
    49a0:	00c701a3          	sb	a2,3(a4)
    49a4:	f91ff06f          	j	4934 <fatfs_fat_set_cluster+0x8c>

000049a8 <fatfs_free_cluster_chain>:
    49a8:	fe010113          	addi	sp,sp,-32
    49ac:	00812c23          	sw	s0,24(sp)
    49b0:	00912a23          	sw	s1,20(sp)
    49b4:	00112e23          	sw	ra,28(sp)
    49b8:	01212823          	sw	s2,16(sp)
    49bc:	00050493          	mv	s1,a0
    49c0:	ffd00413          	li	s0,-3
    49c4:	fff58793          	addi	a5,a1,-1
    49c8:	02f47063          	bgeu	s0,a5,49e8 <fatfs_free_cluster_chain+0x40>
    49cc:	01c12083          	lw	ra,28(sp)
    49d0:	01812403          	lw	s0,24(sp)
    49d4:	01412483          	lw	s1,20(sp)
    49d8:	01012903          	lw	s2,16(sp)
    49dc:	00100513          	li	a0,1
    49e0:	02010113          	addi	sp,sp,32
    49e4:	00008067          	ret
    49e8:	00048513          	mv	a0,s1
    49ec:	00b12623          	sw	a1,12(sp)
    49f0:	fffff097          	auipc	ra,0xfffff
    49f4:	f10080e7          	jalr	-240(ra) # 3900 <fatfs_find_next_cluster>
    49f8:	00c12583          	lw	a1,12(sp)
    49fc:	00050913          	mv	s2,a0
    4a00:	00000613          	li	a2,0
    4a04:	00048513          	mv	a0,s1
    4a08:	00000097          	auipc	ra,0x0
    4a0c:	ea0080e7          	jalr	-352(ra) # 48a8 <fatfs_fat_set_cluster>
    4a10:	00090593          	mv	a1,s2
    4a14:	fb1ff06f          	j	49c4 <fatfs_free_cluster_chain+0x1c>

00004a18 <fatfs_fat_add_cluster_to_chain>:
    4a18:	fd010113          	addi	sp,sp,-48
    4a1c:	02912223          	sw	s1,36(sp)
    4a20:	02112623          	sw	ra,44(sp)
    4a24:	02812423          	sw	s0,40(sp)
    4a28:	03212023          	sw	s2,32(sp)
    4a2c:	01312e23          	sw	s3,28(sp)
    4a30:	fff00493          	li	s1,-1
    4a34:	02959263          	bne	a1,s1,4a58 <fatfs_fat_add_cluster_to_chain+0x40>
    4a38:	00000513          	li	a0,0
    4a3c:	02c12083          	lw	ra,44(sp)
    4a40:	02812403          	lw	s0,40(sp)
    4a44:	02412483          	lw	s1,36(sp)
    4a48:	02012903          	lw	s2,32(sp)
    4a4c:	01c12983          	lw	s3,28(sp)
    4a50:	03010113          	addi	sp,sp,48
    4a54:	00008067          	ret
    4a58:	00050913          	mv	s2,a0
    4a5c:	00058413          	mv	s0,a1
    4a60:	00060993          	mv	s3,a2
    4a64:	00040593          	mv	a1,s0
    4a68:	00090513          	mv	a0,s2
    4a6c:	00812623          	sw	s0,12(sp)
    4a70:	fffff097          	auipc	ra,0xfffff
    4a74:	e90080e7          	jalr	-368(ra) # 3900 <fatfs_find_next_cluster>
    4a78:	00050413          	mv	s0,a0
    4a7c:	fa050ee3          	beqz	a0,4a38 <fatfs_fat_add_cluster_to_chain+0x20>
    4a80:	00c12583          	lw	a1,12(sp)
    4a84:	fe9510e3          	bne	a0,s1,4a64 <fatfs_fat_add_cluster_to_chain+0x4c>
    4a88:	00098613          	mv	a2,s3
    4a8c:	00090513          	mv	a0,s2
    4a90:	00000097          	auipc	ra,0x0
    4a94:	e18080e7          	jalr	-488(ra) # 48a8 <fatfs_fat_set_cluster>
    4a98:	00040613          	mv	a2,s0
    4a9c:	00098593          	mv	a1,s3
    4aa0:	00090513          	mv	a0,s2
    4aa4:	00000097          	auipc	ra,0x0
    4aa8:	e04080e7          	jalr	-508(ra) # 48a8 <fatfs_fat_set_cluster>
    4aac:	00100513          	li	a0,1
    4ab0:	f8dff06f          	j	4a3c <fatfs_fat_add_cluster_to_chain+0x24>

00004ab4 <fatfs_add_free_space>:
    4ab4:	02452783          	lw	a5,36(a0)
    4ab8:	fd010113          	addi	sp,sp,-48
    4abc:	02812423          	sw	s0,40(sp)
    4ac0:	01312e23          	sw	s3,28(sp)
    4ac4:	01412c23          	sw	s4,24(sp)
    4ac8:	0005a983          	lw	s3,0(a1)
    4acc:	01512a23          	sw	s5,20(sp)
    4ad0:	00058a13          	mv	s4,a1
    4ad4:	02112623          	sw	ra,44(sp)
    4ad8:	02912223          	sw	s1,36(sp)
    4adc:	03212023          	sw	s2,32(sp)
    4ae0:	fff00593          	li	a1,-1
    4ae4:	00050413          	mv	s0,a0
    4ae8:	00060a93          	mv	s5,a2
    4aec:	00b78663          	beq	a5,a1,4af8 <fatfs_add_free_space+0x44>
    4af0:	00000097          	auipc	ra,0x0
    4af4:	bf4080e7          	jalr	-1036(ra) # 46e4 <fatfs_set_fs_info_next_free_cluster>
    4af8:	00000493          	li	s1,0
    4afc:	03549663          	bne	s1,s5,4b28 <fatfs_add_free_space+0x74>
    4b00:	00100513          	li	a0,1
    4b04:	02c12083          	lw	ra,44(sp)
    4b08:	02812403          	lw	s0,40(sp)
    4b0c:	02412483          	lw	s1,36(sp)
    4b10:	02012903          	lw	s2,32(sp)
    4b14:	01c12983          	lw	s3,28(sp)
    4b18:	01812a03          	lw	s4,24(sp)
    4b1c:	01412a83          	lw	s5,20(sp)
    4b20:	03010113          	addi	sp,sp,48
    4b24:	00008067          	ret
    4b28:	00842583          	lw	a1,8(s0)
    4b2c:	00c10613          	addi	a2,sp,12
    4b30:	00040513          	mv	a0,s0
    4b34:	00000097          	auipc	ra,0x0
    4b38:	c60080e7          	jalr	-928(ra) # 4794 <fatfs_find_blank_cluster>
    4b3c:	fc0504e3          	beqz	a0,4b04 <fatfs_add_free_space+0x50>
    4b40:	00c12903          	lw	s2,12(sp)
    4b44:	00098593          	mv	a1,s3
    4b48:	00040513          	mv	a0,s0
    4b4c:	00090613          	mv	a2,s2
    4b50:	00000097          	auipc	ra,0x0
    4b54:	d58080e7          	jalr	-680(ra) # 48a8 <fatfs_fat_set_cluster>
    4b58:	fff00613          	li	a2,-1
    4b5c:	00090593          	mv	a1,s2
    4b60:	00040513          	mv	a0,s0
    4b64:	00000097          	auipc	ra,0x0
    4b68:	d44080e7          	jalr	-700(ra) # 48a8 <fatfs_fat_set_cluster>
    4b6c:	00049463          	bnez	s1,4b74 <fatfs_add_free_space+0xc0>
    4b70:	012a2023          	sw	s2,0(s4)
    4b74:	00148493          	addi	s1,s1,1
    4b78:	00090993          	mv	s3,s2
    4b7c:	f81ff06f          	j	4afc <fatfs_add_free_space+0x48>

00004b80 <_write_sectors>:
    4b80:	fb010113          	addi	sp,sp,-80
    4b84:	03512a23          	sw	s5,52(sp)
    4b88:	00006ab7          	lui	s5,0x6
    4b8c:	04112623          	sw	ra,76(sp)
    4b90:	04812423          	sw	s0,72(sp)
    4b94:	04912223          	sw	s1,68(sp)
    4b98:	03412c23          	sw	s4,56(sp)
    4b9c:	03612823          	sw	s6,48(sp)
    4ba0:	03712623          	sw	s7,44(sp)
    4ba4:	03812423          	sw	s8,40(sp)
    4ba8:	03912223          	sw	s9,36(sp)
    4bac:	03a12023          	sw	s10,32(sp)
    4bb0:	05212023          	sw	s2,64(sp)
    4bb4:	03312e23          	sw	s3,60(sp)
    4bb8:	128a8b93          	addi	s7,s5,296 # 6128 <_fs>
    4bbc:	000bc983          	lbu	s3,0(s7)
    4bc0:	00058b13          	mv	s6,a1
    4bc4:	fff00793          	li	a5,-1
    4bc8:	00098593          	mv	a1,s3
    4bcc:	00050493          	mv	s1,a0
    4bd0:	000b0513          	mv	a0,s6
    4bd4:	00068c13          	mv	s8,a3
    4bd8:	00f12e23          	sw	a5,28(sp)
    4bdc:	00060d13          	mv	s10,a2
    4be0:	ffffd097          	auipc	ra,0xffffd
    4be4:	114080e7          	jalr	276(ra) # 1cf4 <__udivsi3>
    4be8:	00050a13          	mv	s4,a0
    4bec:	00098593          	mv	a1,s3
    4bf0:	000b0513          	mv	a0,s6
    4bf4:	ffffd097          	auipc	ra,0xffffd
    4bf8:	148080e7          	jalr	328(ra) # 1d3c <__umodsi3>
    4bfc:	00ac07b3          	add	a5,s8,a0
    4c00:	00050c93          	mv	s9,a0
    4c04:	000c0413          	mv	s0,s8
    4c08:	00f9fe63          	bgeu	s3,a5,4c24 <_write_sectors+0xa4>
    4c0c:	000a0593          	mv	a1,s4
    4c10:	00098513          	mv	a0,s3
    4c14:	ffffe097          	auipc	ra,0xffffe
    4c18:	910080e7          	jalr	-1776(ra) # 2524 <__mulsi3>
    4c1c:	416987b3          	sub	a5,s3,s6
    4c20:	00f50433          	add	s0,a0,a5
    4c24:	2284a903          	lw	s2,552(s1)
    4c28:	03491a63          	bne	s2,s4,4c5c <_write_sectors+0xdc>
    4c2c:	22c4a583          	lw	a1,556(s1)
    4c30:	128a8513          	addi	a0,s5,296
    4c34:	ffffe097          	auipc	ra,0xffffe
    4c38:	c54080e7          	jalr	-940(ra) # 2888 <fatfs_lba_of_cluster>
    4c3c:	019505b3          	add	a1,a0,s9
    4c40:	00040693          	mv	a3,s0
    4c44:	000d0613          	mv	a2,s10
    4c48:	128a8513          	addi	a0,s5,296
    4c4c:	ffffe097          	auipc	ra,0xffffe
    4c50:	ca0080e7          	jalr	-864(ra) # 28ec <fatfs_sector_write>
    4c54:	04050a63          	beqz	a0,4ca8 <_write_sectors+0x128>
    4c58:	0540006f          	j	4cac <_write_sectors+0x12c>
    4c5c:	093b6663          	bltu	s6,s3,4ce8 <_write_sectors+0x168>
    4c60:	00190793          	addi	a5,s2,1
    4c64:	09479263          	bne	a5,s4,4ce8 <_write_sectors+0x168>
    4c68:	22c4a583          	lw	a1,556(s1)
    4c6c:	fff00b13          	li	s6,-1
    4c70:	09496263          	bltu	s2,s4,4cf4 <_write_sectors+0x174>
    4c74:	fff00793          	li	a5,-1
    4c78:	0af59463          	bne	a1,a5,4d20 <_write_sectors+0x1a0>
    4c7c:	000bc583          	lbu	a1,0(s7)
    4c80:	fff58513          	addi	a0,a1,-1
    4c84:	01850533          	add	a0,a0,s8
    4c88:	ffffd097          	auipc	ra,0xffffd
    4c8c:	06c080e7          	jalr	108(ra) # 1cf4 <__udivsi3>
    4c90:	00050613          	mv	a2,a0
    4c94:	01c10593          	addi	a1,sp,28
    4c98:	000b8513          	mv	a0,s7
    4c9c:	00000097          	auipc	ra,0x0
    4ca0:	e18080e7          	jalr	-488(ra) # 4ab4 <fatfs_add_free_space>
    4ca4:	06051c63          	bnez	a0,4d1c <_write_sectors+0x19c>
    4ca8:	00000413          	li	s0,0
    4cac:	04c12083          	lw	ra,76(sp)
    4cb0:	00040513          	mv	a0,s0
    4cb4:	04812403          	lw	s0,72(sp)
    4cb8:	04412483          	lw	s1,68(sp)
    4cbc:	04012903          	lw	s2,64(sp)
    4cc0:	03c12983          	lw	s3,60(sp)
    4cc4:	03812a03          	lw	s4,56(sp)
    4cc8:	03412a83          	lw	s5,52(sp)
    4ccc:	03012b03          	lw	s6,48(sp)
    4cd0:	02c12b83          	lw	s7,44(sp)
    4cd4:	02812c03          	lw	s8,40(sp)
    4cd8:	02412c83          	lw	s9,36(sp)
    4cdc:	02012d03          	lw	s10,32(sp)
    4ce0:	05010113          	addi	sp,sp,80
    4ce4:	00008067          	ret
    4ce8:	0044a583          	lw	a1,4(s1)
    4cec:	00000913          	li	s2,0
    4cf0:	f7dff06f          	j	4c6c <_write_sectors+0xec>
    4cf4:	128a8513          	addi	a0,s5,296
    4cf8:	00b12623          	sw	a1,12(sp)
    4cfc:	fffff097          	auipc	ra,0xfffff
    4d00:	c04080e7          	jalr	-1020(ra) # 3900 <fatfs_find_next_cluster>
    4d04:	00c12583          	lw	a1,12(sp)
    4d08:	00b12e23          	sw	a1,28(sp)
    4d0c:	f76508e3          	beq	a0,s6,4c7c <_write_sectors+0xfc>
    4d10:	00190913          	addi	s2,s2,1
    4d14:	00050593          	mv	a1,a0
    4d18:	f59ff06f          	j	4c70 <_write_sectors+0xf0>
    4d1c:	01c12583          	lw	a1,28(sp)
    4d20:	22b4a623          	sw	a1,556(s1)
    4d24:	2344a423          	sw	s4,552(s1)
    4d28:	f09ff06f          	j	4c30 <_write_sectors+0xb0>

00004d2c <fl_fflush>:
    4d2c:	000067b7          	lui	a5,0x6
    4d30:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    4d34:	ff010113          	addi	sp,sp,-16
    4d38:	00812423          	sw	s0,8(sp)
    4d3c:	00112623          	sw	ra,12(sp)
    4d40:	00912223          	sw	s1,4(sp)
    4d44:	00050413          	mv	s0,a0
    4d48:	00079663          	bnez	a5,4d54 <fl_fflush+0x28>
    4d4c:	ffffe097          	auipc	ra,0xffffe
    4d50:	c6c080e7          	jalr	-916(ra) # 29b8 <fl_init>
    4d54:	04040663          	beqz	s0,4da0 <fl_fflush+0x74>
    4d58:	000064b7          	lui	s1,0x6
    4d5c:	12848493          	addi	s1,s1,296 # 6128 <_fs>
    4d60:	03c4a783          	lw	a5,60(s1)
    4d64:	00078463          	beqz	a5,4d6c <fl_fflush+0x40>
    4d68:	000780e7          	jalr	a5
    4d6c:	43442783          	lw	a5,1076(s0)
    4d70:	02078263          	beqz	a5,4d94 <fl_fflush+0x68>
    4d74:	43042583          	lw	a1,1072(s0)
    4d78:	00100693          	li	a3,1
    4d7c:	23040613          	addi	a2,s0,560
    4d80:	00040513          	mv	a0,s0
    4d84:	00000097          	auipc	ra,0x0
    4d88:	dfc080e7          	jalr	-516(ra) # 4b80 <_write_sectors>
    4d8c:	00050463          	beqz	a0,4d94 <fl_fflush+0x68>
    4d90:	42042a23          	sw	zero,1076(s0)
    4d94:	0404a783          	lw	a5,64(s1)
    4d98:	00078463          	beqz	a5,4da0 <fl_fflush+0x74>
    4d9c:	000780e7          	jalr	a5
    4da0:	00c12083          	lw	ra,12(sp)
    4da4:	00812403          	lw	s0,8(sp)
    4da8:	00412483          	lw	s1,4(sp)
    4dac:	00000513          	li	a0,0
    4db0:	01010113          	addi	sp,sp,16
    4db4:	00008067          	ret

00004db8 <fl_fclose>:
    4db8:	000067b7          	lui	a5,0x6
    4dbc:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    4dc0:	ff010113          	addi	sp,sp,-16
    4dc4:	00812423          	sw	s0,8(sp)
    4dc8:	00112623          	sw	ra,12(sp)
    4dcc:	00912223          	sw	s1,4(sp)
    4dd0:	01212023          	sw	s2,0(sp)
    4dd4:	00050413          	mv	s0,a0
    4dd8:	00079663          	bnez	a5,4de4 <fl_fclose+0x2c>
    4ddc:	ffffe097          	auipc	ra,0xffffe
    4de0:	bdc080e7          	jalr	-1060(ra) # 29b8 <fl_init>
    4de4:	08040c63          	beqz	s0,4e7c <fl_fclose+0xc4>
    4de8:	000064b7          	lui	s1,0x6
    4dec:	12848913          	addi	s2,s1,296 # 6128 <_fs>
    4df0:	03c92783          	lw	a5,60(s2)
    4df4:	00078463          	beqz	a5,4dfc <fl_fclose+0x44>
    4df8:	000780e7          	jalr	a5
    4dfc:	00040513          	mv	a0,s0
    4e00:	00000097          	auipc	ra,0x0
    4e04:	f2c080e7          	jalr	-212(ra) # 4d2c <fl_fflush>
    4e08:	01042783          	lw	a5,16(s0)
    4e0c:	00078e63          	beqz	a5,4e28 <fl_fclose+0x70>
    4e10:	00c42683          	lw	a3,12(s0)
    4e14:	00042583          	lw	a1,0(s0)
    4e18:	21c40613          	addi	a2,s0,540
    4e1c:	12848513          	addi	a0,s1,296
    4e20:	fffff097          	auipc	ra,0xfffff
    4e24:	338080e7          	jalr	824(ra) # 4158 <fatfs_update_file_length>
    4e28:	fff00793          	li	a5,-1
    4e2c:	42f42823          	sw	a5,1072(s0)
    4e30:	00040513          	mv	a0,s0
    4e34:	00042423          	sw	zero,8(s0)
    4e38:	00042623          	sw	zero,12(s0)
    4e3c:	00042223          	sw	zero,4(s0)
    4e40:	42042a23          	sw	zero,1076(s0)
    4e44:	00042823          	sw	zero,16(s0)
    4e48:	ffffe097          	auipc	ra,0xffffe
    4e4c:	9f8080e7          	jalr	-1544(ra) # 2840 <_free_file>
    4e50:	12848513          	addi	a0,s1,296
    4e54:	fffff097          	auipc	ra,0xfffff
    4e58:	a54080e7          	jalr	-1452(ra) # 38a8 <fatfs_fat_purge>
    4e5c:	04092783          	lw	a5,64(s2)
    4e60:	00078e63          	beqz	a5,4e7c <fl_fclose+0xc4>
    4e64:	00812403          	lw	s0,8(sp)
    4e68:	00c12083          	lw	ra,12(sp)
    4e6c:	00412483          	lw	s1,4(sp)
    4e70:	00012903          	lw	s2,0(sp)
    4e74:	01010113          	addi	sp,sp,16
    4e78:	00078067          	jr	a5
    4e7c:	00c12083          	lw	ra,12(sp)
    4e80:	00812403          	lw	s0,8(sp)
    4e84:	00412483          	lw	s1,4(sp)
    4e88:	00012903          	lw	s2,0(sp)
    4e8c:	01010113          	addi	sp,sp,16
    4e90:	00008067          	ret

00004e94 <fl_fread>:
    4e94:	000067b7          	lui	a5,0x6
    4e98:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    4e9c:	fc010113          	addi	sp,sp,-64
    4ea0:	02812c23          	sw	s0,56(sp)
    4ea4:	03512223          	sw	s5,36(sp)
    4ea8:	02112e23          	sw	ra,60(sp)
    4eac:	02912a23          	sw	s1,52(sp)
    4eb0:	03212823          	sw	s2,48(sp)
    4eb4:	03312623          	sw	s3,44(sp)
    4eb8:	03412423          	sw	s4,40(sp)
    4ebc:	03612023          	sw	s6,32(sp)
    4ec0:	01712e23          	sw	s7,28(sp)
    4ec4:	01812c23          	sw	s8,24(sp)
    4ec8:	01912a23          	sw	s9,20(sp)
    4ecc:	00050a93          	mv	s5,a0
    4ed0:	00068413          	mv	s0,a3
    4ed4:	00058513          	mv	a0,a1
    4ed8:	00079e63          	bnez	a5,4ef4 <fl_fread+0x60>
    4edc:	00c12623          	sw	a2,12(sp)
    4ee0:	00b12423          	sw	a1,8(sp)
    4ee4:	ffffe097          	auipc	ra,0xffffe
    4ee8:	ad4080e7          	jalr	-1324(ra) # 29b8 <fl_init>
    4eec:	00c12603          	lw	a2,12(sp)
    4ef0:	00812503          	lw	a0,8(sp)
    4ef4:	14040e63          	beqz	s0,5050 <fl_fread+0x1bc>
    4ef8:	140a8c63          	beqz	s5,5050 <fl_fread+0x1bc>
    4efc:	43844783          	lbu	a5,1080(s0)
    4f00:	fff00493          	li	s1,-1
    4f04:	0017f793          	andi	a5,a5,1
    4f08:	04078863          	beqz	a5,4f58 <fl_fread+0xc4>
    4f0c:	00060593          	mv	a1,a2
    4f10:	ffffd097          	auipc	ra,0xffffd
    4f14:	614080e7          	jalr	1556(ra) # 2524 <__mulsi3>
    4f18:	00050493          	mv	s1,a0
    4f1c:	02050e63          	beqz	a0,4f58 <fl_fread+0xc4>
    4f20:	00842583          	lw	a1,8(s0)
    4f24:	00c42783          	lw	a5,12(s0)
    4f28:	12f5f463          	bgeu	a1,a5,5050 <fl_fread+0x1bc>
    4f2c:	00b50733          	add	a4,a0,a1
    4f30:	00e7f463          	bgeu	a5,a4,4f38 <fl_fread+0xa4>
    4f34:	40b784b3          	sub	s1,a5,a1
    4f38:	0095da13          	srli	s4,a1,0x9
    4f3c:	1ff5f913          	andi	s2,a1,511
    4f40:	00000993          	li	s3,0
    4f44:	23040b13          	addi	s6,s0,560
    4f48:	20000b93          	li	s7,512
    4f4c:	1ff00c13          	li	s8,511
    4f50:	0499c063          	blt	s3,s1,4f90 <fl_fread+0xfc>
    4f54:	00098493          	mv	s1,s3
    4f58:	03c12083          	lw	ra,60(sp)
    4f5c:	03812403          	lw	s0,56(sp)
    4f60:	03012903          	lw	s2,48(sp)
    4f64:	02c12983          	lw	s3,44(sp)
    4f68:	02812a03          	lw	s4,40(sp)
    4f6c:	02412a83          	lw	s5,36(sp)
    4f70:	02012b03          	lw	s6,32(sp)
    4f74:	01c12b83          	lw	s7,28(sp)
    4f78:	01812c03          	lw	s8,24(sp)
    4f7c:	01412c83          	lw	s9,20(sp)
    4f80:	00048513          	mv	a0,s1
    4f84:	03412483          	lw	s1,52(sp)
    4f88:	04010113          	addi	sp,sp,64
    4f8c:	00008067          	ret
    4f90:	04091663          	bnez	s2,4fdc <fl_fread+0x148>
    4f94:	413486b3          	sub	a3,s1,s3
    4f98:	04dc5263          	bge	s8,a3,4fdc <fl_fread+0x148>
    4f9c:	4096d693          	srai	a3,a3,0x9
    4fa0:	013a8633          	add	a2,s5,s3
    4fa4:	000a0593          	mv	a1,s4
    4fa8:	00040513          	mv	a0,s0
    4fac:	fffff097          	auipc	ra,0xfffff
    4fb0:	5ec080e7          	jalr	1516(ra) # 4598 <_read_sectors>
    4fb4:	fa0500e3          	beqz	a0,4f54 <fl_fread+0xc0>
    4fb8:	00951c93          	slli	s9,a0,0x9
    4fbc:	000c8613          	mv	a2,s9
    4fc0:	00aa0a33          	add	s4,s4,a0
    4fc4:	00842783          	lw	a5,8(s0)
    4fc8:	00c989b3          	add	s3,s3,a2
    4fcc:	00000913          	li	s2,0
    4fd0:	019787b3          	add	a5,a5,s9
    4fd4:	00f42423          	sw	a5,8(s0)
    4fd8:	f79ff06f          	j	4f50 <fl_fread+0xbc>
    4fdc:	43042783          	lw	a5,1072(s0)
    4fe0:	03478e63          	beq	a5,s4,501c <fl_fread+0x188>
    4fe4:	43442783          	lw	a5,1076(s0)
    4fe8:	00078863          	beqz	a5,4ff8 <fl_fread+0x164>
    4fec:	00040513          	mv	a0,s0
    4ff0:	00000097          	auipc	ra,0x0
    4ff4:	d3c080e7          	jalr	-708(ra) # 4d2c <fl_fflush>
    4ff8:	00100693          	li	a3,1
    4ffc:	000b0613          	mv	a2,s6
    5000:	000a0593          	mv	a1,s4
    5004:	00040513          	mv	a0,s0
    5008:	fffff097          	auipc	ra,0xfffff
    500c:	590080e7          	jalr	1424(ra) # 4598 <_read_sectors>
    5010:	f40502e3          	beqz	a0,4f54 <fl_fread+0xc0>
    5014:	43442823          	sw	s4,1072(s0)
    5018:	42042a23          	sw	zero,1076(s0)
    501c:	412b87b3          	sub	a5,s7,s2
    5020:	41348633          	sub	a2,s1,s3
    5024:	00c7d463          	bge	a5,a2,502c <fl_fread+0x198>
    5028:	00078613          	mv	a2,a5
    502c:	012b05b3          	add	a1,s6,s2
    5030:	013a8533          	add	a0,s5,s3
    5034:	00060c93          	mv	s9,a2
    5038:	00c12423          	sw	a2,8(sp)
    503c:	ffffd097          	auipc	ra,0xffffd
    5040:	d80080e7          	jalr	-640(ra) # 1dbc <memcpy>
    5044:	00812603          	lw	a2,8(sp)
    5048:	001a0a13          	addi	s4,s4,1
    504c:	f79ff06f          	j	4fc4 <fl_fread+0x130>
    5050:	fff00493          	li	s1,-1
    5054:	f05ff06f          	j	4f58 <fl_fread+0xc4>

00005058 <fatfs_allocate_free_space>:
    5058:	fd010113          	addi	sp,sp,-48
    505c:	02112623          	sw	ra,44(sp)
    5060:	02812423          	sw	s0,40(sp)
    5064:	02912223          	sw	s1,36(sp)
    5068:	03212023          	sw	s2,32(sp)
    506c:	01312e23          	sw	s3,28(sp)
    5070:	01412c23          	sw	s4,24(sp)
    5074:	01512a23          	sw	s5,20(sp)
    5078:	02069863          	bnez	a3,50a8 <fatfs_allocate_free_space+0x50>
    507c:	00000413          	li	s0,0
    5080:	02c12083          	lw	ra,44(sp)
    5084:	00040513          	mv	a0,s0
    5088:	02812403          	lw	s0,40(sp)
    508c:	02412483          	lw	s1,36(sp)
    5090:	02012903          	lw	s2,32(sp)
    5094:	01c12983          	lw	s3,28(sp)
    5098:	01812a03          	lw	s4,24(sp)
    509c:	01412a83          	lw	s5,20(sp)
    50a0:	03010113          	addi	sp,sp,48
    50a4:	00008067          	ret
    50a8:	02452783          	lw	a5,36(a0)
    50ac:	00058a13          	mv	s4,a1
    50b0:	fff00593          	li	a1,-1
    50b4:	00050493          	mv	s1,a0
    50b8:	00068913          	mv	s2,a3
    50bc:	00060993          	mv	s3,a2
    50c0:	00b78663          	beq	a5,a1,50cc <fatfs_allocate_free_space+0x74>
    50c4:	fffff097          	auipc	ra,0xfffff
    50c8:	620080e7          	jalr	1568(ra) # 46e4 <fatfs_set_fs_info_next_free_cluster>
    50cc:	0004c783          	lbu	a5,0(s1)
    50d0:	00090513          	mv	a0,s2
    50d4:	00979a93          	slli	s5,a5,0x9
    50d8:	000a8593          	mv	a1,s5
    50dc:	ffffd097          	auipc	ra,0xffffd
    50e0:	c18080e7          	jalr	-1000(ra) # 1cf4 <__udivsi3>
    50e4:	00050413          	mv	s0,a0
    50e8:	00050593          	mv	a1,a0
    50ec:	000a8513          	mv	a0,s5
    50f0:	ffffd097          	auipc	ra,0xffffd
    50f4:	434080e7          	jalr	1076(ra) # 2524 <__mulsi3>
    50f8:	41250533          	sub	a0,a0,s2
    50fc:	00a03533          	snez	a0,a0
    5100:	00a40933          	add	s2,s0,a0
    5104:	040a0463          	beqz	s4,514c <fatfs_allocate_free_space+0xf4>
    5108:	0084a583          	lw	a1,8(s1)
    510c:	00c10613          	addi	a2,sp,12
    5110:	00048513          	mv	a0,s1
    5114:	fffff097          	auipc	ra,0xfffff
    5118:	680080e7          	jalr	1664(ra) # 4794 <fatfs_find_blank_cluster>
    511c:	00050413          	mv	s0,a0
    5120:	f4050ee3          	beqz	a0,507c <fatfs_allocate_free_space+0x24>
    5124:	00100793          	li	a5,1
    5128:	02f91663          	bne	s2,a5,5154 <fatfs_allocate_free_space+0xfc>
    512c:	00c12903          	lw	s2,12(sp)
    5130:	fff00613          	li	a2,-1
    5134:	00048513          	mv	a0,s1
    5138:	00090593          	mv	a1,s2
    513c:	fffff097          	auipc	ra,0xfffff
    5140:	76c080e7          	jalr	1900(ra) # 48a8 <fatfs_fat_set_cluster>
    5144:	0129a023          	sw	s2,0(s3)
    5148:	f39ff06f          	j	5080 <fatfs_allocate_free_space+0x28>
    514c:	0009a783          	lw	a5,0(s3)
    5150:	00f12623          	sw	a5,12(sp)
    5154:	00090613          	mv	a2,s2
    5158:	00c10593          	addi	a1,sp,12
    515c:	00048513          	mv	a0,s1
    5160:	00000097          	auipc	ra,0x0
    5164:	954080e7          	jalr	-1708(ra) # 4ab4 <fatfs_add_free_space>
    5168:	00050413          	mv	s0,a0
    516c:	f15ff06f          	j	5080 <fatfs_allocate_free_space+0x28>

00005170 <fatfs_add_file_entry>:
    5170:	03852883          	lw	a7,56(a0)
    5174:	30088e63          	beqz	a7,5490 <fatfs_add_file_entry+0x320>
    5178:	f8010113          	addi	sp,sp,-128
    517c:	06812c23          	sw	s0,120(sp)
    5180:	00050413          	mv	s0,a0
    5184:	00060513          	mv	a0,a2
    5188:	06912a23          	sw	s1,116(sp)
    518c:	07512223          	sw	s5,100(sp)
    5190:	00f12c23          	sw	a5,24(sp)
    5194:	00e12a23          	sw	a4,20(sp)
    5198:	06112e23          	sw	ra,124(sp)
    519c:	07212823          	sw	s2,112(sp)
    51a0:	07312623          	sw	s3,108(sp)
    51a4:	07412423          	sw	s4,104(sp)
    51a8:	07612023          	sw	s6,96(sp)
    51ac:	05712e23          	sw	s7,92(sp)
    51b0:	05812c23          	sw	s8,88(sp)
    51b4:	05912a23          	sw	s9,84(sp)
    51b8:	05a12823          	sw	s10,80(sp)
    51bc:	05b12623          	sw	s11,76(sp)
    51c0:	01012e23          	sw	a6,28(sp)
    51c4:	00068a93          	mv	s5,a3
    51c8:	00c12823          	sw	a2,16(sp)
    51cc:	00b12423          	sw	a1,8(sp)
    51d0:	ffffe097          	auipc	ra,0xffffe
    51d4:	a48080e7          	jalr	-1464(ra) # 2c18 <fatfs_lfn_entries_required>
    51d8:	00150713          	addi	a4,a0,1
    51dc:	00100793          	li	a5,1
    51e0:	00050493          	mv	s1,a0
    51e4:	2ae7f263          	bgeu	a5,a4,5488 <fatfs_add_file_entry+0x318>
    51e8:	00000a13          	li	s4,0
    51ec:	00000993          	li	s3,0
    51f0:	00000913          	li	s2,0
    51f4:	00000c93          	li	s9,0
    51f8:	00000b13          	li	s6,0
    51fc:	01000c13          	li	s8,16
    5200:	00812583          	lw	a1,8(sp)
    5204:	00000693          	li	a3,0
    5208:	000b0613          	mv	a2,s6
    520c:	00040513          	mv	a0,s0
    5210:	000b0b93          	mv	s7,s6
    5214:	ffffe097          	auipc	ra,0xffffe
    5218:	7f4080e7          	jalr	2036(ra) # 3a08 <fatfs_sector_reader>
    521c:	18050463          	beqz	a0,53a4 <fatfs_add_file_entry+0x234>
    5220:	001b0b13          	addi	s6,s6,1
    5224:	04440793          	addi	a5,s0,68
    5228:	000c8d13          	mv	s10,s9
    522c:	00000d93          	li	s11,0
    5230:	00078513          	mv	a0,a5
    5234:	00f12623          	sw	a5,12(sp)
    5238:	ffffe097          	auipc	ra,0xffffe
    523c:	8f8080e7          	jalr	-1800(ra) # 2b30 <fatfs_entry_lfn_text>
    5240:	00c12783          	lw	a5,12(sp)
    5244:	00050c93          	mv	s9,a0
    5248:	02050c63          	beqz	a0,5280 <fatfs_add_file_entry+0x110>
    524c:	020d0463          	beqz	s10,5274 <fatfs_add_file_entry+0x104>
    5250:	00090c93          	mv	s9,s2
    5254:	000c8913          	mv	s2,s9
    5258:	001d0c93          	addi	s9,s10,1
    525c:	001d8d93          	addi	s11,s11,1
    5260:	0ffdfd93          	zext.b	s11,s11
    5264:	02078793          	addi	a5,a5,32
    5268:	f98d8ce3          	beq	s11,s8,5200 <fatfs_add_file_entry+0x90>
    526c:	000c8d13          	mv	s10,s9
    5270:	fc1ff06f          	j	5230 <fatfs_add_file_entry+0xc0>
    5274:	000d8a13          	mv	s4,s11
    5278:	000b8993          	mv	s3,s7
    527c:	fd9ff06f          	j	5254 <fatfs_add_file_entry+0xe4>
    5280:	0007c683          	lbu	a3,0(a5)
    5284:	0e500713          	li	a4,229
    5288:	10e69863          	bne	a3,a4,5398 <fatfs_add_file_entry+0x228>
    528c:	000d1863          	bnez	s10,529c <fatfs_add_file_entry+0x12c>
    5290:	000d8a13          	mv	s4,s11
    5294:	000b8993          	mv	s3,s7
    5298:	00100913          	li	s2,1
    529c:	fa9d4ee3          	blt	s10,s1,5258 <fatfs_add_file_entry+0xe8>
    52a0:	00ba8693          	addi	a3,s5,11
    52a4:	000a8713          	mv	a4,s5
    52a8:	00000913          	li	s2,0
    52ac:	00074603          	lbu	a2,0(a4)
    52b0:	00195793          	srli	a5,s2,0x1
    52b4:	00791913          	slli	s2,s2,0x7
    52b8:	012787b3          	add	a5,a5,s2
    52bc:	00170713          	addi	a4,a4,1
    52c0:	00c787b3          	add	a5,a5,a2
    52c4:	0ff7f913          	zext.b	s2,a5
    52c8:	fed712e3          	bne	a4,a3,52ac <fatfs_add_file_entry+0x13c>
    52cc:	00098b13          	mv	s6,s3
    52d0:	00000d13          	li	s10,0
    52d4:	01000b93          	li	s7,16
    52d8:	00812583          	lw	a1,8(sp)
    52dc:	00000693          	li	a3,0
    52e0:	000b0613          	mv	a2,s6
    52e4:	00040513          	mv	a0,s0
    52e8:	ffffe097          	auipc	ra,0xffffe
    52ec:	720080e7          	jalr	1824(ra) # 3a08 <fatfs_sector_reader>
    52f0:	18050c63          	beqz	a0,5488 <fatfs_add_file_entry+0x318>
    52f4:	04440c93          	addi	s9,s0,68
    52f8:	413b0db3          	sub	s11,s6,s3
    52fc:	00000793          	li	a5,0
    5300:	00000c13          	li	s8,0
    5304:	01912623          	sw	s9,12(sp)
    5308:	000d1663          	bnez	s10,5314 <fatfs_add_file_entry+0x1a4>
    530c:	154c1863          	bne	s8,s4,545c <fatfs_add_file_entry+0x2ec>
    5310:	140d9663          	bnez	s11,545c <fatfs_add_file_entry+0x2ec>
    5314:	12049263          	bnez	s1,5438 <fatfs_add_file_entry+0x2c8>
    5318:	01c12703          	lw	a4,28(sp)
    531c:	01412603          	lw	a2,20(sp)
    5320:	01812583          	lw	a1,24(sp)
    5324:	02010693          	addi	a3,sp,32
    5328:	000a8513          	mv	a0,s5
    532c:	ffffe097          	auipc	ra,0xffffe
    5330:	a30080e7          	jalr	-1488(ra) # 2d5c <fatfs_sfn_create_entry>
    5334:	02000613          	li	a2,32
    5338:	00c105b3          	add	a1,sp,a2
    533c:	000c8513          	mv	a0,s9
    5340:	ffffd097          	auipc	ra,0xffffd
    5344:	a7c080e7          	jalr	-1412(ra) # 1dbc <memcpy>
    5348:	03842783          	lw	a5,56(s0)
    534c:	00c12583          	lw	a1,12(sp)
    5350:	24442503          	lw	a0,580(s0)
    5354:	00100613          	li	a2,1
    5358:	000780e7          	jalr	a5
    535c:	07c12083          	lw	ra,124(sp)
    5360:	07812403          	lw	s0,120(sp)
    5364:	07412483          	lw	s1,116(sp)
    5368:	07012903          	lw	s2,112(sp)
    536c:	06c12983          	lw	s3,108(sp)
    5370:	06812a03          	lw	s4,104(sp)
    5374:	06412a83          	lw	s5,100(sp)
    5378:	06012b03          	lw	s6,96(sp)
    537c:	05c12b83          	lw	s7,92(sp)
    5380:	05812c03          	lw	s8,88(sp)
    5384:	05412c83          	lw	s9,84(sp)
    5388:	05012d03          	lw	s10,80(sp)
    538c:	04c12d83          	lw	s11,76(sp)
    5390:	08010113          	addi	sp,sp,128
    5394:	00008067          	ret
    5398:	ee068ae3          	beqz	a3,528c <fatfs_add_file_entry+0x11c>
    539c:	00000913          	li	s2,0
    53a0:	ebdff06f          	j	525c <fatfs_add_file_entry+0xec>
    53a4:	00842583          	lw	a1,8(s0)
    53a8:	02010613          	addi	a2,sp,32
    53ac:	00040513          	mv	a0,s0
    53b0:	fffff097          	auipc	ra,0xfffff
    53b4:	3e4080e7          	jalr	996(ra) # 4794 <fatfs_find_blank_cluster>
    53b8:	0c050863          	beqz	a0,5488 <fatfs_add_file_entry+0x318>
    53bc:	02012b83          	lw	s7,32(sp)
    53c0:	00812583          	lw	a1,8(sp)
    53c4:	00040513          	mv	a0,s0
    53c8:	000b8613          	mv	a2,s7
    53cc:	fffff097          	auipc	ra,0xfffff
    53d0:	64c080e7          	jalr	1612(ra) # 4a18 <fatfs_fat_add_cluster_to_chain>
    53d4:	0a050a63          	beqz	a0,5488 <fatfs_add_file_entry+0x318>
    53d8:	20000613          	li	a2,512
    53dc:	00000593          	li	a1,0
    53e0:	04440513          	addi	a0,s0,68
    53e4:	ffffd097          	auipc	ra,0xffffd
    53e8:	9bc080e7          	jalr	-1604(ra) # 1da0 <memset>
    53ec:	00000c13          	li	s8,0
    53f0:	00044783          	lbu	a5,0(s0)
    53f4:	00fc6a63          	bltu	s8,a5,5408 <fatfs_add_file_entry+0x298>
    53f8:	ea0914e3          	bnez	s2,52a0 <fatfs_add_file_entry+0x130>
    53fc:	000b0993          	mv	s3,s6
    5400:	00000a13          	li	s4,0
    5404:	e9dff06f          	j	52a0 <fatfs_add_file_entry+0x130>
    5408:	00000693          	li	a3,0
    540c:	000c0613          	mv	a2,s8
    5410:	000b8593          	mv	a1,s7
    5414:	00040513          	mv	a0,s0
    5418:	ffffd097          	auipc	ra,0xffffd
    541c:	4ec080e7          	jalr	1260(ra) # 2904 <fatfs_write_sector>
    5420:	06050463          	beqz	a0,5488 <fatfs_add_file_entry+0x318>
    5424:	001c0c13          	addi	s8,s8,1
    5428:	0ffc7c13          	zext.b	s8,s8
    542c:	fc5ff06f          	j	53f0 <fatfs_add_file_entry+0x280>
    5430:	001b0b13          	addi	s6,s6,1
    5434:	ea5ff06f          	j	52d8 <fatfs_add_file_entry+0x168>
    5438:	01012503          	lw	a0,16(sp)
    543c:	fff48493          	addi	s1,s1,-1
    5440:	00090693          	mv	a3,s2
    5444:	00048613          	mv	a2,s1
    5448:	000c8593          	mv	a1,s9
    544c:	ffffd097          	auipc	ra,0xffffd
    5450:	7fc080e7          	jalr	2044(ra) # 2c48 <fatfs_filename_to_lfn>
    5454:	00100d13          	li	s10,1
    5458:	000d0793          	mv	a5,s10
    545c:	001c0c13          	addi	s8,s8,1
    5460:	0ffc7c13          	zext.b	s8,s8
    5464:	020c8c93          	addi	s9,s9,32
    5468:	eb7c10e3          	bne	s8,s7,5308 <fatfs_add_file_entry+0x198>
    546c:	fc0782e3          	beqz	a5,5430 <fatfs_add_file_entry+0x2c0>
    5470:	03842783          	lw	a5,56(s0)
    5474:	00c12583          	lw	a1,12(sp)
    5478:	24442503          	lw	a0,580(s0)
    547c:	00100613          	li	a2,1
    5480:	000780e7          	jalr	a5
    5484:	fa0516e3          	bnez	a0,5430 <fatfs_add_file_entry+0x2c0>
    5488:	00000513          	li	a0,0
    548c:	ed1ff06f          	j	535c <fatfs_add_file_entry+0x1ec>
    5490:	00000513          	li	a0,0
    5494:	00008067          	ret

00005498 <fl_fopen>:
    5498:	000067b7          	lui	a5,0x6
    549c:	d747a783          	lw	a5,-652(a5) # 5d74 <_filelib_init>
    54a0:	fa010113          	addi	sp,sp,-96
    54a4:	05212823          	sw	s2,80(sp)
    54a8:	03a12823          	sw	s10,48(sp)
    54ac:	04112e23          	sw	ra,92(sp)
    54b0:	04812c23          	sw	s0,88(sp)
    54b4:	04912a23          	sw	s1,84(sp)
    54b8:	05312623          	sw	s3,76(sp)
    54bc:	05412423          	sw	s4,72(sp)
    54c0:	05512223          	sw	s5,68(sp)
    54c4:	05612023          	sw	s6,64(sp)
    54c8:	03712e23          	sw	s7,60(sp)
    54cc:	03812c23          	sw	s8,56(sp)
    54d0:	03912a23          	sw	s9,52(sp)
    54d4:	00050d13          	mv	s10,a0
    54d8:	00058913          	mv	s2,a1
    54dc:	00079663          	bnez	a5,54e8 <fl_fopen+0x50>
    54e0:	ffffd097          	auipc	ra,0xffffd
    54e4:	4d8080e7          	jalr	1240(ra) # 29b8 <fl_init>
    54e8:	000067b7          	lui	a5,0x6
    54ec:	d707a783          	lw	a5,-656(a5) # 5d70 <_filelib_valid>
    54f0:	00193713          	seqz	a4,s2
    54f4:	0017b793          	seqz	a5,a5
    54f8:	00e7e7b3          	or	a5,a5,a4
    54fc:	36079e63          	bnez	a5,5878 <fl_fopen+0x3e0>
    5500:	360d0c63          	beqz	s10,5878 <fl_fopen+0x3e0>
    5504:	00000493          	li	s1,0
    5508:	00000413          	li	s0,0
    550c:	05700993          	li	s3,87
    5510:	07200a13          	li	s4,114
    5514:	07700b13          	li	s6,119
    5518:	06100b93          	li	s7,97
    551c:	06200c13          	li	s8,98
    5520:	04100a93          	li	s5,65
    5524:	04200c93          	li	s9,66
    5528:	00090513          	mv	a0,s2
    552c:	ffffd097          	auipc	ra,0xffffd
    5530:	8b4080e7          	jalr	-1868(ra) # 1de0 <strlen>
    5534:	10a44a63          	blt	s0,a0,5648 <fl_fopen+0x1b0>
    5538:	000069b7          	lui	s3,0x6
    553c:	12898a13          	addi	s4,s3,296 # 6128 <_fs>
    5540:	038a2783          	lw	a5,56(s4)
    5544:	00079463          	bnez	a5,554c <fl_fopen+0xb4>
    5548:	fd94f493          	andi	s1,s1,-39
    554c:	03ca2783          	lw	a5,60(s4)
    5550:	00078463          	beqz	a5,5558 <fl_fopen+0xc0>
    5554:	000780e7          	jalr	a5
    5558:	0014f793          	andi	a5,s1,1
    555c:	18079263          	bnez	a5,56e0 <fl_fopen+0x248>
    5560:	0204f793          	andi	a5,s1,32
    5564:	08078c63          	beqz	a5,55fc <fl_fopen+0x164>
    5568:	038a2783          	lw	a5,56(s4)
    556c:	06078a63          	beqz	a5,55e0 <fl_fopen+0x148>
    5570:	ffffd097          	auipc	ra,0xffffd
    5574:	258080e7          	jalr	600(ra) # 27c8 <_allocate_file>
    5578:	00050413          	mv	s0,a0
    557c:	06050263          	beqz	a0,55e0 <fl_fopen+0x148>
    5580:	01450a93          	addi	s5,a0,20
    5584:	10400613          	li	a2,260
    5588:	00000593          	li	a1,0
    558c:	000a8513          	mv	a0,s5
    5590:	ffffd097          	auipc	ra,0xffffd
    5594:	810080e7          	jalr	-2032(ra) # 1da0 <memset>
    5598:	11840b13          	addi	s6,s0,280
    559c:	10400613          	li	a2,260
    55a0:	00000593          	li	a1,0
    55a4:	000b0513          	mv	a0,s6
    55a8:	ffffc097          	auipc	ra,0xffffc
    55ac:	7f8080e7          	jalr	2040(ra) # 1da0 <memset>
    55b0:	10400713          	li	a4,260
    55b4:	000b0693          	mv	a3,s6
    55b8:	00070613          	mv	a2,a4
    55bc:	000a8593          	mv	a1,s5
    55c0:	000d0513          	mv	a0,s10
    55c4:	ffffe097          	auipc	ra,0xffffe
    55c8:	c88080e7          	jalr	-888(ra) # 324c <fatfs_split_path>
    55cc:	fff00793          	li	a5,-1
    55d0:	12f51663          	bne	a0,a5,56fc <fl_fopen+0x264>
    55d4:	00040513          	mv	a0,s0
    55d8:	ffffd097          	auipc	ra,0xffffd
    55dc:	268080e7          	jalr	616(ra) # 2840 <_free_file>
    55e0:	00000413          	li	s0,0
    55e4:	0214f793          	andi	a5,s1,33
    55e8:	02000713          	li	a4,32
    55ec:	28e79263          	bne	a5,a4,5870 <fl_fopen+0x3d8>
    55f0:	10041263          	bnez	s0,56f4 <fl_fopen+0x25c>
    55f4:	0064f793          	andi	a5,s1,6
    55f8:	26079463          	bnez	a5,5860 <fl_fopen+0x3c8>
    55fc:	00000413          	li	s0,0
    5600:	040a2783          	lw	a5,64(s4)
    5604:	00078463          	beqz	a5,560c <fl_fopen+0x174>
    5608:	000780e7          	jalr	a5
    560c:	05c12083          	lw	ra,92(sp)
    5610:	00040513          	mv	a0,s0
    5614:	05812403          	lw	s0,88(sp)
    5618:	05412483          	lw	s1,84(sp)
    561c:	05012903          	lw	s2,80(sp)
    5620:	04c12983          	lw	s3,76(sp)
    5624:	04812a03          	lw	s4,72(sp)
    5628:	04412a83          	lw	s5,68(sp)
    562c:	04012b03          	lw	s6,64(sp)
    5630:	03c12b83          	lw	s7,60(sp)
    5634:	03812c03          	lw	s8,56(sp)
    5638:	03412c83          	lw	s9,52(sp)
    563c:	03012d03          	lw	s10,48(sp)
    5640:	06010113          	addi	sp,sp,96
    5644:	00008067          	ret
    5648:	008907b3          	add	a5,s2,s0
    564c:	0007c783          	lbu	a5,0(a5)
    5650:	05378863          	beq	a5,s3,56a0 <fl_fopen+0x208>
    5654:	02f9e863          	bltu	s3,a5,5684 <fl_fopen+0x1ec>
    5658:	05578863          	beq	a5,s5,56a8 <fl_fopen+0x210>
    565c:	00faea63          	bltu	s5,a5,5670 <fl_fopen+0x1d8>
    5660:	02b00713          	li	a4,43
    5664:	04e78663          	beq	a5,a4,56b0 <fl_fopen+0x218>
    5668:	00140413          	addi	s0,s0,1
    566c:	ebdff06f          	j	5528 <fl_fopen+0x90>
    5670:	03978263          	beq	a5,s9,5694 <fl_fopen+0x1fc>
    5674:	05200713          	li	a4,82
    5678:	fee798e3          	bne	a5,a4,5668 <fl_fopen+0x1d0>
    567c:	0014e493          	ori	s1,s1,1
    5680:	fe9ff06f          	j	5668 <fl_fopen+0x1d0>
    5684:	ff478ce3          	beq	a5,s4,567c <fl_fopen+0x1e4>
    5688:	00fa6a63          	bltu	s4,a5,569c <fl_fopen+0x204>
    568c:	01778e63          	beq	a5,s7,56a8 <fl_fopen+0x210>
    5690:	fd879ce3          	bne	a5,s8,5668 <fl_fopen+0x1d0>
    5694:	0084e493          	ori	s1,s1,8
    5698:	fd1ff06f          	j	5668 <fl_fopen+0x1d0>
    569c:	fd6796e3          	bne	a5,s6,5668 <fl_fopen+0x1d0>
    56a0:	0324e493          	ori	s1,s1,50
    56a4:	fc5ff06f          	j	5668 <fl_fopen+0x1d0>
    56a8:	0264e493          	ori	s1,s1,38
    56ac:	fbdff06f          	j	5668 <fl_fopen+0x1d0>
    56b0:	0014f793          	andi	a5,s1,1
    56b4:	00078663          	beqz	a5,56c0 <fl_fopen+0x228>
    56b8:	0024e493          	ori	s1,s1,2
    56bc:	fadff06f          	j	5668 <fl_fopen+0x1d0>
    56c0:	0024f793          	andi	a5,s1,2
    56c4:	00078663          	beqz	a5,56d0 <fl_fopen+0x238>
    56c8:	0314e493          	ori	s1,s1,49
    56cc:	f9dff06f          	j	5668 <fl_fopen+0x1d0>
    56d0:	0044f793          	andi	a5,s1,4
    56d4:	f8078ae3          	beqz	a5,5668 <fl_fopen+0x1d0>
    56d8:	0274e493          	ori	s1,s1,39
    56dc:	f8dff06f          	j	5668 <fl_fopen+0x1d0>
    56e0:	000d0513          	mv	a0,s10
    56e4:	fffff097          	auipc	ra,0xfffff
    56e8:	81c080e7          	jalr	-2020(ra) # 3f00 <_open_file>
    56ec:	00050413          	mv	s0,a0
    56f0:	e60508e3          	beqz	a0,5560 <fl_fopen+0xc8>
    56f4:	42940c23          	sb	s1,1080(s0)
    56f8:	f09ff06f          	j	5600 <fl_fopen+0x168>
    56fc:	00040513          	mv	a0,s0
    5700:	ffffe097          	auipc	ra,0xffffe
    5704:	dc8080e7          	jalr	-568(ra) # 34c8 <_check_file_open>
    5708:	00050913          	mv	s2,a0
    570c:	ec0514e3          	bnez	a0,55d4 <fl_fopen+0x13c>
    5710:	01444783          	lbu	a5,20(s0)
    5714:	0e079663          	bnez	a5,5800 <fl_fopen+0x368>
    5718:	008a2783          	lw	a5,8(s4)
    571c:	00f42023          	sw	a5,0(s0)
    5720:	00042583          	lw	a1,0(s0)
    5724:	01010693          	addi	a3,sp,16
    5728:	000b0613          	mv	a2,s6
    572c:	12898513          	addi	a0,s3,296
    5730:	ffffe097          	auipc	ra,0xffffe
    5734:	428080e7          	jalr	1064(ra) # 3b58 <fatfs_get_file_entry>
    5738:	00100693          	li	a3,1
    573c:	e8d50ce3          	beq	a0,a3,55d4 <fl_fopen+0x13c>
    5740:	00042223          	sw	zero,4(s0)
    5744:	00440613          	addi	a2,s0,4
    5748:	00068593          	mv	a1,a3
    574c:	12898513          	addi	a0,s3,296
    5750:	00000097          	auipc	ra,0x0
    5754:	908080e7          	jalr	-1784(ra) # 5058 <fatfs_allocate_free_space>
    5758:	e6050ee3          	beqz	a0,55d4 <fl_fopen+0x13c>
    575c:	00002ab7          	lui	s5,0x2
    5760:	21c40b93          	addi	s7,s0,540
    5764:	12898c13          	addi	s8,s3,296
    5768:	70fa8a93          	addi	s5,s5,1807 # 270f <fatfs_fat_read_sector+0x33>
    576c:	000b0593          	mv	a1,s6
    5770:	00410513          	addi	a0,sp,4
    5774:	ffffd097          	auipc	ra,0xffffd
    5778:	68c080e7          	jalr	1676(ra) # 2e00 <fatfs_lfn_create_sfn>
    577c:	08090e63          	beqz	s2,5818 <fl_fopen+0x380>
    5780:	00090613          	mv	a2,s2
    5784:	00410593          	addi	a1,sp,4
    5788:	000b8513          	mv	a0,s7
    578c:	ffffd097          	auipc	ra,0xffffd
    5790:	7f0080e7          	jalr	2032(ra) # 2f7c <fatfs_lfn_generate_tail>
    5794:	00042583          	lw	a1,0(s0)
    5798:	000b8613          	mv	a2,s7
    579c:	000c0513          	mv	a0,s8
    57a0:	fffff097          	auipc	ra,0xfffff
    57a4:	8d4080e7          	jalr	-1836(ra) # 4074 <fatfs_sfn_exists>
    57a8:	00050663          	beqz	a0,57b4 <fl_fopen+0x31c>
    57ac:	00190913          	addi	s2,s2,1
    57b0:	fb591ee3          	bne	s2,s5,576c <fl_fopen+0x2d4>
    57b4:	00442703          	lw	a4,4(s0)
    57b8:	000027b7          	lui	a5,0x2
    57bc:	70f78793          	addi	a5,a5,1807 # 270f <fatfs_fat_read_sector+0x33>
    57c0:	00070593          	mv	a1,a4
    57c4:	02f90663          	beq	s2,a5,57f0 <fl_fopen+0x358>
    57c8:	00042583          	lw	a1,0(s0)
    57cc:	00000813          	li	a6,0
    57d0:	00000793          	li	a5,0
    57d4:	000b8693          	mv	a3,s7
    57d8:	000b0613          	mv	a2,s6
    57dc:	12898513          	addi	a0,s3,296
    57e0:	00000097          	auipc	ra,0x0
    57e4:	990080e7          	jalr	-1648(ra) # 5170 <fatfs_add_file_entry>
    57e8:	04051463          	bnez	a0,5830 <fl_fopen+0x398>
    57ec:	00442583          	lw	a1,4(s0)
    57f0:	12898513          	addi	a0,s3,296
    57f4:	fffff097          	auipc	ra,0xfffff
    57f8:	1b4080e7          	jalr	436(ra) # 49a8 <fatfs_free_cluster_chain>
    57fc:	dd9ff06f          	j	55d4 <fl_fopen+0x13c>
    5800:	00040593          	mv	a1,s0
    5804:	000a8513          	mv	a0,s5
    5808:	ffffe097          	auipc	ra,0xffffe
    580c:	54c080e7          	jalr	1356(ra) # 3d54 <_open_directory>
    5810:	f00518e3          	bnez	a0,5720 <fl_fopen+0x288>
    5814:	dc1ff06f          	j	55d4 <fl_fopen+0x13c>
    5818:	00b00613          	li	a2,11
    581c:	00410593          	addi	a1,sp,4
    5820:	000b8513          	mv	a0,s7
    5824:	ffffc097          	auipc	ra,0xffffc
    5828:	598080e7          	jalr	1432(ra) # 1dbc <memcpy>
    582c:	f69ff06f          	j	5794 <fl_fopen+0x2fc>
    5830:	fff00793          	li	a5,-1
    5834:	00042623          	sw	zero,12(s0)
    5838:	00042423          	sw	zero,8(s0)
    583c:	42f42823          	sw	a5,1072(s0)
    5840:	42042a23          	sw	zero,1076(s0)
    5844:	00042823          	sw	zero,16(s0)
    5848:	22f42423          	sw	a5,552(s0)
    584c:	22f42623          	sw	a5,556(s0)
    5850:	12898513          	addi	a0,s3,296
    5854:	ffffe097          	auipc	ra,0xffffe
    5858:	054080e7          	jalr	84(ra) # 38a8 <fatfs_fat_purge>
    585c:	d89ff06f          	j	55e4 <fl_fopen+0x14c>
    5860:	000d0513          	mv	a0,s10
    5864:	ffffe097          	auipc	ra,0xffffe
    5868:	69c080e7          	jalr	1692(ra) # 3f00 <_open_file>
    586c:	00050413          	mv	s0,a0
    5870:	e80412e3          	bnez	s0,56f4 <fl_fopen+0x25c>
    5874:	d89ff06f          	j	55fc <fl_fopen+0x164>
    5878:	00000413          	li	s0,0
    587c:	d91ff06f          	j	560c <fl_fopen+0x174>

00005880 <cmd16>:
    5880:	02000050 00001500                       P.......

00005888 <acmd41>:
    5888:	00004069 00000100                       i@......

00005890 <cmd55>:
    5890:	00000077 00000100                       w.......

00005898 <cmd8>:
    5898:	01000048 000087aa                       H.......

000058a0 <cmd0>:
    58a0:	00000040 00009500                       @.......

000058a8 <AUDIO>:
    58a8:	00018000                                ....

000058ac <DISPLAY>:
    58ac:	00014000                                .@..

000058b0 <SNDGEN>:
    58b0:	00010200                                ....

000058b4 <BUTTONS>:
    58b4:	00010100                                ....

000058b8 <SDCARD>:
    58b8:	00010080                                ....

000058bc <OLED_RST>:
    58bc:	00010010                                ....

000058c0 <OLED>:
    58c0:	00010008                                ....

000058c4 <LEDS>:
    58c4:	00010004 20202020 3d3d3d3d 5541203d     ....    ===== AU
    58d4:	204f4944 3d3d3d3d 2020203d 000a0a20     DIO =====    ...
    58e4:	74696e49 72616320 53206574 2e2e2e44     Init carte SD...
    58f4:	0000000a 0000002f 75637541 6966206e     ..../...Aucun fi
    5904:	65696863 722e2072 740a7761 76756f72     chier .raw.trouv
    5914:	75732065 616c2072 2e445320 00000a0a     e sur la SD.....
    5924:	45524946 203a2032 6f746572 6d207275     FIRE2 : retour m
    5934:	0a756e65 00000000 203e6425 000a7325     enu.....%d> %s..
    5944:	4c3a3146 20657269 32462020 6e654d3a     F1:Lire   F2:Men
    5954:	20202075 20202020 00000000 00006272     u       ....rb..
    5964:	65727245 6f207275 72657675 65727574     Erreur ouverture
    5974:	73250a3a 0000000a 676d692e 00000000     :.%s.....img....
    5984:	20202020 203d3d3d 5443454c 20455255         === LECTURE 
    5994:	203d3d3d 20202020 000a0a20 74736950     ===      ...Pist
    59a4:	250a3a65 000a0a73 45203e20 4f43204e     e:.%s... > EN CO
    59b4:	20535255 20202020 20202020 20202020     URS             
    59c4:	00000000 503a3146 65737561 46202020     ....F1:Pause   F
    59d4:	74533a32 2020706f 20202020 00000000     2:Stop      ....
    59e4:	253a6425 2f642564 253a6425 00642564     %d:%d%d/%d:%d%d.
    59f4:	207c7c20 53554150 20202045 20202020      || PAUSE       
    5a04:	20202020 20202020 00000000 20202020             ....    
    5a14:	3d3d3d20 4d203d3d 20554e45 3d3d3d3d      ===== MENU ====
    5a24:	2020203d 000a0a20 442f5055 204e574f     =    ...UP/DOWN 
    5a34:	6863203a 6973696f 00000a72 45524946     : choisir...FIRE
    5a44:	20202031 616c203a 7265636e 0000000a     1   : lancer....
    5a54:	45524946 20202032 7571203a 65747469     FIRE2   : quitte
    5a64:	00000a72 6e696f43 74612073 6e696574     r...Coins attein
    5a74:	3a207374 00642520 6c6c6548 6f77206f     ts : %d.Hello wo
    5a84:	21646c72 00000000 7463654c 20727565     rld!....Lecteur 
    5a94:	69647541 5328206f 00002944 20445644     Audio (SD)..DVD 
    5aa4:	6e756f42 28206563 6d726f6e 00296c61     Bounce (normal).
    5ab4:	20445644 6e756f42 28206563 69706172     DVD Bounce (rapi
    5ac4:	00296564 74736554 6e6f7320 696f6320     de).Test son coi
    5ad4:	0000006e 33323130 37363534 42413938     n...0123456789AB
    5ae4:	46454443 00000000 5f544146 203a5346     CDEF....FAT_FS: 
    5af4:	6f727245 6f632072 20646c75 20746f6e     Error could not 
    5b04:	64616f6c 54414620 74656420 736c6961     load FAT details
    5b14:	64252820 0a0d2129 00000000               (%d)!......

00005b20 <font>:
    5b20:	00000000 00002f00 00030000 14000003     ...../..........
    5b30:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
    5b40:	03003415 00000000 0000211e 001e2100     .4.......!...!..
    5b50:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
    5b60:	00080800 00200000 20000000 02040810     ...... .... ....
    5b70:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
    5b80:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
    5b90:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
    5ba0:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
    5bb0:	00141400 0a110000 01000004 0007052d     ............-...
    5bc0:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
    5bd0:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
    5be0:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
    5bf0:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
    5c00:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
    5c10:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
    5c20:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
    5c30:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
    5c40:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
    5c50:	003f2102 01020000 20000201 00000020     .!?........  ...
    5c60:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
    5c70:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
    5c80:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
    5c90:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
    5ca0:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
    5cb0:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    5cc0:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    5cd0:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    5ce0:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    5cf0:	043f2100 02010000 00000102 00000000     .!?.............
    5d00:	00000001 00000003 00000005 00000007     ................
    5d10:	00000009 0000000e 00000010 00000012     ................
    5d20:	00000014 00000016 00000018 0000001c     ................
    5d30:	0000001e                                ....

00005d34 <menu_items>:
    5d34:	00005a8c 00005aa0 00005ab4 00005ac8     .Z...Z...Z...Z..

00005d44 <sd_mounted>:
    5d44:	00000000                                ....

00005d48 <sd_n_files>:
    5d48:	00000000                                ....

00005d4c <sdcard_while_loading_callback>:
    5d4c:	00000000                                ....

00005d50 <back_color>:
	...

00005d51 <front_color>:
    5d51:	                                         ...

00005d54 <cursor_y>:
    5d54:	00000000                                ....

00005d58 <cursor_x>:
    5d58:	00000000                                ....

00005d5c <f_putchar>:
    5d5c:	00000000                                ....

00005d60 <_free_file_list>:
	...

00005d68 <_open_file_list>:
	...

00005d70 <_filelib_valid>:
    5d70:	00000000                                ....

00005d74 <_filelib_init>:
    5d74:	00000000                                ....
