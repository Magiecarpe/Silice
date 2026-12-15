
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	00010137          	lui	sp,0x10
       4:	00001097          	auipc	ra,0x1
       8:	648080e7          	jalr	1608(ra) # 164c <main>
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

00000030 <join_path>:
      30:	00054783          	lbu	a5,0(a0)
      34:	02f00713          	li	a4,47
      38:	fde68693          	addi	a3,a3,-34
      3c:	00e79663          	bne	a5,a4,48 <join_path+0x18>
      40:	00154703          	lbu	a4,1(a0)
      44:	04070063          	beqz	a4,84 <join_path+0x54>
      48:	00d03733          	snez	a4,a3
      4c:	40e00733          	neg	a4,a4
      50:	02677713          	andi	a4,a4,38
      54:	02070713          	addi	a4,a4,32
      58:	00000793          	li	a5,0
      5c:	00f508b3          	add	a7,a0,a5
      60:	0008c303          	lbu	t1,0(a7)
      64:	00078813          	mv	a6,a5
      68:	00f608b3          	add	a7,a2,a5
      6c:	06030063          	beqz	t1,cc <join_path+0x9c>
      70:	04e7c863          	blt	a5,a4,c0 <join_path+0x90>
      74:	fff8c503          	lbu	a0,-1(a7)
      78:	02f00713          	li	a4,47
      7c:	04e51a63          	bne	a0,a4,d0 <join_path+0xa0>
      80:	00c0006f          	j	8c <join_path+0x5c>
      84:	00f60023          	sb	a5,0(a2)
      88:	00100813          	li	a6,1
      8c:	00d037b3          	snez	a5,a3
      90:	40f007b3          	neg	a5,a5
      94:	0267f793          	andi	a5,a5,38
      98:	02178793          	addi	a5,a5,33
      9c:	00080713          	mv	a4,a6
      a0:	410706b3          	sub	a3,a4,a6
      a4:	00d586b3          	add	a3,a1,a3
      a8:	0006c503          	lbu	a0,0(a3)
      ac:	00e606b3          	add	a3,a2,a4
      b0:	00050463          	beqz	a0,b8 <join_path+0x88>
      b4:	02f74663          	blt	a4,a5,e0 <join_path+0xb0>
      b8:	00068023          	sb	zero,0(a3)
      bc:	00008067          	ret
      c0:	00688023          	sb	t1,0(a7)
      c4:	00178793          	addi	a5,a5,1
      c8:	f95ff06f          	j	5c <join_path+0x2c>
      cc:	fa0794e3          	bnez	a5,74 <join_path+0x44>
      d0:	00178813          	addi	a6,a5,1
      d4:	02f00793          	li	a5,47
      d8:	00f88023          	sb	a5,0(a7)
      dc:	fb1ff06f          	j	8c <join_path+0x5c>
      e0:	00a68023          	sb	a0,0(a3)
      e4:	00170713          	addi	a4,a4,1
      e8:	fb9ff06f          	j	a0 <join_path+0x70>

000000ec <is_raw_audio>:
      ec:	ff010113          	addi	sp,sp,-16 # fff0 <_files+0x9048>
      f0:	00812423          	sw	s0,8(sp)
      f4:	00112623          	sw	ra,12(sp)
      f8:	00050413          	mv	s0,a0
      fc:	00002097          	auipc	ra,0x2
     100:	304080e7          	jalr	772(ra) # 2400 <strlen>
     104:	00400793          	li	a5,4
     108:	0ea7f063          	bgeu	a5,a0,1e8 <is_raw_audio+0xfc>
     10c:	ffc50693          	addi	a3,a0,-4
     110:	00d406b3          	add	a3,s0,a3
     114:	0006c603          	lbu	a2,0(a3)
     118:	02e00713          	li	a4,46
     11c:	00000793          	li	a5,0
     120:	0ae61a63          	bne	a2,a4,1d4 <is_raw_audio+0xe8>
     124:	0016c703          	lbu	a4,1(a3)
     128:	01900613          	li	a2,25
     12c:	fbf70793          	addi	a5,a4,-65
     130:	0ff7f793          	zext.b	a5,a5
     134:	00f66663          	bltu	a2,a5,140 <is_raw_audio+0x54>
     138:	02070713          	addi	a4,a4,32
     13c:	0ff77713          	zext.b	a4,a4
     140:	0026c783          	lbu	a5,2(a3)
     144:	01900593          	li	a1,25
     148:	fbf78613          	addi	a2,a5,-65
     14c:	0ff67613          	zext.b	a2,a2
     150:	00c5e663          	bltu	a1,a2,15c <is_raw_audio+0x70>
     154:	02078793          	addi	a5,a5,32
     158:	0ff7f793          	zext.b	a5,a5
     15c:	0036c683          	lbu	a3,3(a3)
     160:	01900593          	li	a1,25
     164:	fbf68613          	addi	a2,a3,-65
     168:	0ff67613          	zext.b	a2,a2
     16c:	00c5e663          	bltu	a1,a2,178 <is_raw_audio+0x8c>
     170:	02068693          	addi	a3,a3,32
     174:	0ff6f693          	zext.b	a3,a3
     178:	f9f78793          	addi	a5,a5,-97
     17c:	f8e70713          	addi	a4,a4,-114
     180:	00f037b3          	snez	a5,a5
     184:	00e03733          	snez	a4,a4
     188:	00e7e7b3          	or	a5,a5,a4
     18c:	04079e63          	bnez	a5,1e8 <is_raw_audio+0xfc>
     190:	f8968693          	addi	a3,a3,-119
     194:	04069a63          	bnez	a3,1e8 <is_raw_audio+0xfc>
     198:	00700713          	li	a4,7
     19c:	00100793          	li	a5,1
     1a0:	02e51a63          	bne	a0,a4,1d4 <is_raw_audio+0xe8>
     1a4:	00044703          	lbu	a4,0(s0)
     1a8:	04900693          	li	a3,73
     1ac:	0df77713          	andi	a4,a4,223
     1b0:	02d71263          	bne	a4,a3,1d4 <is_raw_audio+0xe8>
     1b4:	00144703          	lbu	a4,1(s0)
     1b8:	04d00693          	li	a3,77
     1bc:	0df77713          	andi	a4,a4,223
     1c0:	00d71a63          	bne	a4,a3,1d4 <is_raw_audio+0xe8>
     1c4:	00244783          	lbu	a5,2(s0)
     1c8:	0df7f793          	andi	a5,a5,223
     1cc:	fb978793          	addi	a5,a5,-71
     1d0:	00f037b3          	snez	a5,a5
     1d4:	00c12083          	lw	ra,12(sp)
     1d8:	00812403          	lw	s0,8(sp)
     1dc:	00078513          	mv	a0,a5
     1e0:	01010113          	addi	sp,sp,16
     1e4:	00008067          	ret
     1e8:	00000793          	li	a5,0
     1ec:	fe9ff06f          	j	1d4 <is_raw_audio+0xe8>

000001f0 <sd_scan_tracks>:
     1f0:	ec010113          	addi	sp,sp,-320
     1f4:	12912a23          	sw	s1,308(sp)
     1f8:	00410593          	addi	a1,sp,4
     1fc:	000064b7          	lui	s1,0x6
     200:	12112e23          	sw	ra,316(sp)
     204:	12812c23          	sw	s0,312(sp)
     208:	13212823          	sw	s2,304(sp)
     20c:	13312623          	sw	s3,300(sp)
     210:	4404a223          	sw	zero,1092(s1) # 6444 <sd_n_tracks>
     214:	00004097          	auipc	ra,0x4
     218:	264080e7          	jalr	612(ra) # 4478 <fl_opendir>
     21c:	02050663          	beqz	a0,248 <sd_scan_tracks+0x58>
     220:	00b00913          	li	s2,11
     224:	02e00993          	li	s3,46
     228:	01010593          	addi	a1,sp,16
     22c:	00410513          	addi	a0,sp,4
     230:	00005097          	auipc	ra,0x5
     234:	914080e7          	jalr	-1772(ra) # 4b44 <fl_readdir>
     238:	02050663          	beqz	a0,264 <sd_scan_tracks+0x74>
     23c:	00410513          	addi	a0,sp,4
     240:	00003097          	auipc	ra,0x3
     244:	e20080e7          	jalr	-480(ra) # 3060 <fl_closedir>
     248:	13c12083          	lw	ra,316(sp)
     24c:	13812403          	lw	s0,312(sp)
     250:	13412483          	lw	s1,308(sp)
     254:	13012903          	lw	s2,304(sp)
     258:	12c12983          	lw	s3,300(sp)
     25c:	14010113          	addi	sp,sp,320
     260:	00008067          	ret
     264:	4444a783          	lw	a5,1092(s1)
     268:	fcf94ae3          	blt	s2,a5,23c <sd_scan_tracks+0x4c>
     26c:	11414783          	lbu	a5,276(sp)
     270:	fa079ce3          	bnez	a5,228 <sd_scan_tracks+0x38>
     274:	01014783          	lbu	a5,16(sp)
     278:	fb3788e3          	beq	a5,s3,228 <sd_scan_tracks+0x38>
     27c:	01010513          	addi	a0,sp,16
     280:	00000097          	auipc	ra,0x0
     284:	e6c080e7          	jalr	-404(ra) # ec <is_raw_audio>
     288:	fa0500e3          	beqz	a0,228 <sd_scan_tracks+0x38>
     28c:	4444a503          	lw	a0,1092(s1)
     290:	00006437          	lui	s0,0x6
     294:	6a840413          	addi	s0,s0,1704 # 66a8 <sd_tracks>
     298:	00551513          	slli	a0,a0,0x5
     29c:	00a40533          	add	a0,s0,a0
     2a0:	01f00613          	li	a2,31
     2a4:	01010593          	addi	a1,sp,16
     2a8:	00002097          	auipc	ra,0x2
     2ac:	1b8080e7          	jalr	440(ra) # 2460 <strncpy>
     2b0:	4444a783          	lw	a5,1092(s1)
     2b4:	00579713          	slli	a4,a5,0x5
     2b8:	00e40433          	add	s0,s0,a4
     2bc:	00006737          	lui	a4,0x6
     2c0:	00279693          	slli	a3,a5,0x2
     2c4:	67870713          	addi	a4,a4,1656 # 6678 <sd_track_sizes>
     2c8:	00d70733          	add	a4,a4,a3
     2cc:	11c12683          	lw	a3,284(sp)
     2d0:	00178793          	addi	a5,a5,1
     2d4:	00040fa3          	sb	zero,31(s0)
     2d8:	00d72023          	sw	a3,0(a4)
     2dc:	44f4a223          	sw	a5,1092(s1)
     2e0:	f49ff06f          	j	228 <sd_scan_tracks+0x38>

000002e4 <try_load_image>:
     2e4:	000065b7          	lui	a1,0x6
     2e8:	fd010113          	addi	sp,sp,-48
     2ec:	f0c58593          	addi	a1,a1,-244 # 5f0c <LEDS+0x4>
     2f0:	02112623          	sw	ra,44(sp)
     2f4:	02812423          	sw	s0,40(sp)
     2f8:	02912223          	sw	s1,36(sp)
     2fc:	03212023          	sw	s2,32(sp)
     300:	01312e23          	sw	s3,28(sp)
     304:	00005097          	auipc	ra,0x5
     308:	7d4080e7          	jalr	2004(ra) # 5ad8 <fl_fopen>
     30c:	0a050463          	beqz	a0,3b4 <try_load_image+0xd0>
     310:	00050913          	mv	s2,a0
     314:	00006437          	lui	s0,0x6
     318:	00002097          	auipc	ra,0x2
     31c:	3f4080e7          	jalr	1012(ra) # 270c <display_framebuffer>
     320:	00050993          	mv	s3,a0
     324:	00000793          	li	a5,0
     328:	47840413          	addi	s0,s0,1144 # 6478 <io_buf>
     32c:	000044b7          	lui	s1,0x4
     330:	00090693          	mv	a3,s2
     334:	20000613          	li	a2,512
     338:	00100593          	li	a1,1
     33c:	00040513          	mv	a0,s0
     340:	00f12623          	sw	a5,12(sp)
     344:	00005097          	auipc	ra,0x5
     348:	190080e7          	jalr	400(ra) # 54d4 <fl_fread>
     34c:	00c12783          	lw	a5,12(sp)
     350:	02a04863          	bgtz	a0,380 <try_load_image+0x9c>
     354:	00090513          	mv	a0,s2
     358:	00005097          	auipc	ra,0x5
     35c:	0a0080e7          	jalr	160(ra) # 53f8 <fl_fclose>
     360:	00100513          	li	a0,1
     364:	02c12083          	lw	ra,44(sp)
     368:	02812403          	lw	s0,40(sp)
     36c:	02412483          	lw	s1,36(sp)
     370:	02012903          	lw	s2,32(sp)
     374:	01c12983          	lw	s3,28(sp)
     378:	03010113          	addi	sp,sp,48
     37c:	00008067          	ret
     380:	00040713          	mv	a4,s0
     384:	00f50533          	add	a0,a0,a5
     388:	00074603          	lbu	a2,0(a4)
     38c:	00f986b3          	add	a3,s3,a5
     390:	00178793          	addi	a5,a5,1
     394:	00c68023          	sb	a2,0(a3)
     398:	00a79863          	bne	a5,a0,3a8 <try_load_image+0xc4>
     39c:	00050793          	mv	a5,a0
     3a0:	f89548e3          	blt	a0,s1,330 <try_load_image+0x4c>
     3a4:	fb1ff06f          	j	354 <try_load_image+0x70>
     3a8:	00170713          	addi	a4,a4,1
     3ac:	fc979ee3          	bne	a5,s1,388 <try_load_image+0xa4>
     3b0:	fedff06f          	j	39c <try_load_image+0xb8>
     3b4:	00000513          	li	a0,0
     3b8:	fadff06f          	j	364 <try_load_image+0x80>

000003bc <fb_clear>:
     3bc:	ff010113          	addi	sp,sp,-16
     3c0:	00812423          	sw	s0,8(sp)
     3c4:	00112623          	sw	ra,12(sp)
     3c8:	00050413          	mv	s0,a0
     3cc:	00002097          	auipc	ra,0x2
     3d0:	340080e7          	jalr	832(ra) # 270c <display_framebuffer>
     3d4:	00000793          	li	a5,0
     3d8:	00004737          	lui	a4,0x4
     3dc:	00f506b3          	add	a3,a0,a5
     3e0:	00868023          	sb	s0,0(a3)
     3e4:	00178793          	addi	a5,a5,1
     3e8:	fee79ae3          	bne	a5,a4,3dc <fb_clear+0x20>
     3ec:	00c12083          	lw	ra,12(sp)
     3f0:	00812403          	lw	s0,8(sp)
     3f4:	01010113          	addi	sp,sp,16
     3f8:	00008067          	ret

000003fc <sd_mount_and_scan_albums>:
     3fc:	eb010113          	addi	sp,sp,-336
     400:	13312e23          	sw	s3,316(sp)
     404:	000069b7          	lui	s3,0x6
     408:	14812423          	sw	s0,328(sp)
     40c:	4409a403          	lw	s0,1088(s3) # 6440 <sd_mounted>
     410:	14112623          	sw	ra,332(sp)
     414:	14912223          	sw	s1,324(sp)
     418:	15212023          	sw	s2,320(sp)
     41c:	13412c23          	sw	s4,312(sp)
     420:	13512a23          	sw	s5,308(sp)
     424:	13612823          	sw	s6,304(sp)
     428:	13712623          	sw	s7,300(sp)
     42c:	0a041263          	bnez	s0,4d0 <sd_mount_and_scan_albums+0xd4>
     430:	00000513          	li	a0,0
     434:	00000097          	auipc	ra,0x0
     438:	f88080e7          	jalr	-120(ra) # 3bc <fb_clear>
     43c:	00000593          	li	a1,0
     440:	00000513          	li	a0,0
     444:	00002097          	auipc	ra,0x2
     448:	2d4080e7          	jalr	724(ra) # 2718 <display_set_cursor>
     44c:	0ff00593          	li	a1,255
     450:	00000513          	li	a0,0
     454:	00002097          	auipc	ra,0x2
     458:	2d8080e7          	jalr	728(ra) # 272c <display_set_front_back_color>
     45c:	00006537          	lui	a0,0x6
     460:	f1050513          	addi	a0,a0,-240 # 5f10 <LEDS+0x8>
     464:	00002097          	auipc	ra,0x2
     468:	58c080e7          	jalr	1420(ra) # 29f0 <printf>
     46c:	00000593          	li	a1,0
     470:	0ff00513          	li	a0,255
     474:	00002097          	auipc	ra,0x2
     478:	2b8080e7          	jalr	696(ra) # 272c <display_set_front_back_color>
     47c:	00006537          	lui	a0,0x6
     480:	f2c50513          	addi	a0,a0,-212 # 5f2c <LEDS+0x24>
     484:	00002097          	auipc	ra,0x2
     488:	56c080e7          	jalr	1388(ra) # 29f0 <printf>
     48c:	00002097          	auipc	ra,0x2
     490:	c5c080e7          	jalr	-932(ra) # 20e8 <sdcard_init>
     494:	00003097          	auipc	ra,0x3
     498:	b64080e7          	jalr	-1180(ra) # 2ff8 <fl_init>
     49c:	000067b7          	lui	a5,0x6
     4a0:	ef87aa03          	lw	s4,-264(a5) # 5ef8 <BUTTONS>
     4a4:	00002937          	lui	s2,0x2
     4a8:	000024b7          	lui	s1,0x2
     4ac:	30490913          	addi	s2,s2,772 # 2304 <sdcard_writesector>
     4b0:	2b048493          	addi	s1,s1,688 # 22b0 <sdcard_readsector>
     4b4:	00090593          	mv	a1,s2
     4b8:	00048513          	mv	a0,s1
     4bc:	00004097          	auipc	ra,0x4
     4c0:	9a4080e7          	jalr	-1628(ra) # 3e60 <fl_attach_media>
     4c4:	0c051863          	bnez	a0,594 <sd_mount_and_scan_albums+0x198>
     4c8:	00100793          	li	a5,1
     4cc:	44f9a023          	sw	a5,1088(s3)
     4d0:	000069b7          	lui	s3,0x6
     4d4:	00006437          	lui	s0,0x6
     4d8:	00410593          	addi	a1,sp,4
     4dc:	f4098513          	addi	a0,s3,-192 # 5f40 <LEDS+0x38>
     4e0:	44042423          	sw	zero,1096(s0) # 6448 <sd_n_albums>
     4e4:	00004097          	auipc	ra,0x4
     4e8:	f94080e7          	jalr	-108(ra) # 4478 <fl_opendir>
     4ec:	00000a13          	li	s4,0
     4f0:	08050e63          	beqz	a0,58c <sd_mount_and_scan_albums+0x190>
     4f4:	000067b7          	lui	a5,0x6
     4f8:	f4478b13          	addi	s6,a5,-188 # 5f44 <LEDS+0x3c>
     4fc:	000067b7          	lui	a5,0x6
     500:	02e00a93          	li	s5,46
     504:	f5478b93          	addi	s7,a5,-172 # 5f54 <LEDS+0x4c>
     508:	01010593          	addi	a1,sp,16
     50c:	00410513          	addi	a0,sp,4
     510:	00004097          	auipc	ra,0x4
     514:	634080e7          	jalr	1588(ra) # 4b44 <fl_readdir>
     518:	0a050c63          	beqz	a0,5d0 <sd_mount_and_scan_albums+0x1d4>
     51c:	00410513          	addi	a0,sp,4
     520:	00003097          	auipc	ra,0x3
     524:	b40080e7          	jalr	-1216(ra) # 3060 <fl_closedir>
     528:	060a0263          	beqz	s4,58c <sd_mount_and_scan_albums+0x190>
     52c:	44842503          	lw	a0,1096(s0)
     530:	00b00793          	li	a5,11
     534:	04a7cc63          	blt	a5,a0,58c <sd_mount_and_scan_albums+0x190>
     538:	000077b7          	lui	a5,0x7
     53c:	9c078793          	addi	a5,a5,-1600 # 69c0 <sd_albums>
     540:	00551513          	slli	a0,a0,0x5
     544:	000065b7          	lui	a1,0x6
     548:	f5c58593          	addi	a1,a1,-164 # 5f5c <LEDS+0x54>
     54c:	00a78533          	add	a0,a5,a0
     550:	00002097          	auipc	ra,0x2
     554:	f34080e7          	jalr	-204(ra) # 2484 <strcpy>
     558:	44842703          	lw	a4,1096(s0)
     55c:	00007537          	lui	a0,0x7
     560:	82850513          	addi	a0,a0,-2008 # 6828 <sd_album_paths>
     564:	00471793          	slli	a5,a4,0x4
     568:	00e787b3          	add	a5,a5,a4
     56c:	00179793          	slli	a5,a5,0x1
     570:	00f50533          	add	a0,a0,a5
     574:	f4098593          	addi	a1,s3,-192
     578:	00002097          	auipc	ra,0x2
     57c:	f0c080e7          	jalr	-244(ra) # 2484 <strcpy>
     580:	44842783          	lw	a5,1096(s0)
     584:	00178793          	addi	a5,a5,1
     588:	44f42423          	sw	a5,1096(s0)
     58c:	00100413          	li	s0,1
     590:	0100006f          	j	5a0 <sd_mount_and_scan_albums+0x1a4>
     594:	000a2783          	lw	a5,0(s4)
     598:	0047f793          	andi	a5,a5,4
     59c:	f0078ce3          	beqz	a5,4b4 <sd_mount_and_scan_albums+0xb8>
     5a0:	14c12083          	lw	ra,332(sp)
     5a4:	00040513          	mv	a0,s0
     5a8:	14812403          	lw	s0,328(sp)
     5ac:	14412483          	lw	s1,324(sp)
     5b0:	14012903          	lw	s2,320(sp)
     5b4:	13c12983          	lw	s3,316(sp)
     5b8:	13812a03          	lw	s4,312(sp)
     5bc:	13412a83          	lw	s5,308(sp)
     5c0:	13012b03          	lw	s6,304(sp)
     5c4:	12c12b83          	lw	s7,300(sp)
     5c8:	15010113          	addi	sp,sp,336
     5cc:	00008067          	ret
     5d0:	01014783          	lbu	a5,16(sp)
     5d4:	f3578ae3          	beq	a5,s5,508 <sd_mount_and_scan_albums+0x10c>
     5d8:	11414783          	lbu	a5,276(sp)
     5dc:	0a078263          	beqz	a5,680 <sd_mount_and_scan_albums+0x284>
     5e0:	00d00613          	li	a2,13
     5e4:	000b0593          	mv	a1,s6
     5e8:	01010513          	addi	a0,sp,16
     5ec:	00002097          	auipc	ra,0x2
     5f0:	e34080e7          	jalr	-460(ra) # 2420 <strncmp>
     5f4:	f0050ae3          	beqz	a0,508 <sd_mount_and_scan_albums+0x10c>
     5f8:	00700613          	li	a2,7
     5fc:	000b8593          	mv	a1,s7
     600:	01010513          	addi	a0,sp,16
     604:	00002097          	auipc	ra,0x2
     608:	e1c080e7          	jalr	-484(ra) # 2420 <strncmp>
     60c:	ee050ee3          	beqz	a0,508 <sd_mount_and_scan_albums+0x10c>
     610:	44842503          	lw	a0,1096(s0)
     614:	00a00793          	li	a5,10
     618:	eea7c8e3          	blt	a5,a0,508 <sd_mount_and_scan_albums+0x10c>
     61c:	000074b7          	lui	s1,0x7
     620:	9c048493          	addi	s1,s1,-1600 # 69c0 <sd_albums>
     624:	00551513          	slli	a0,a0,0x5
     628:	01f00613          	li	a2,31
     62c:	01010593          	addi	a1,sp,16
     630:	00a48533          	add	a0,s1,a0
     634:	00002097          	auipc	ra,0x2
     638:	e2c080e7          	jalr	-468(ra) # 2460 <strncpy>
     63c:	44842903          	lw	s2,1096(s0)
     640:	00007637          	lui	a2,0x7
     644:	82860613          	addi	a2,a2,-2008 # 6828 <sd_album_paths>
     648:	00591793          	slli	a5,s2,0x5
     64c:	00f485b3          	add	a1,s1,a5
     650:	00491793          	slli	a5,s2,0x4
     654:	012787b3          	add	a5,a5,s2
     658:	00179793          	slli	a5,a5,0x1
     65c:	02200693          	li	a3,34
     660:	00f60633          	add	a2,a2,a5
     664:	f4098513          	addi	a0,s3,-192
     668:	00190913          	addi	s2,s2,1
     66c:	00058fa3          	sb	zero,31(a1)
     670:	00000097          	auipc	ra,0x0
     674:	9c0080e7          	jalr	-1600(ra) # 30 <join_path>
     678:	45242423          	sw	s2,1096(s0)
     67c:	e8dff06f          	j	508 <sd_mount_and_scan_albums+0x10c>
     680:	01010513          	addi	a0,sp,16
     684:	00000097          	auipc	ra,0x0
     688:	a68080e7          	jalr	-1432(ra) # ec <is_raw_audio>
     68c:	00aa6a33          	or	s4,s4,a0
     690:	e79ff06f          	j	508 <sd_mount_and_scan_albums+0x10c>

00000694 <clear_audio>:
     694:	000067b7          	lui	a5,0x6
     698:	ee87a783          	lw	a5,-280(a5) # 5ee8 <AUDIO>
     69c:	0007a683          	lw	a3,0(a5)
     6a0:	0007a703          	lw	a4,0(a5)
     6a4:	fee68ee3          	beq	a3,a4,6a0 <clear_audio+0xc>
     6a8:	00200693          	li	a3,2
     6ac:	20000513          	li	a0,512
     6b0:	00100593          	li	a1,1
     6b4:	0007a603          	lw	a2,0(a5)
     6b8:	00000713          	li	a4,0
     6bc:	00e60833          	add	a6,a2,a4
     6c0:	00080023          	sb	zero,0(a6)
     6c4:	00170713          	addi	a4,a4,1 # 4001 <fatfs_find_next_cluster+0xc1>
     6c8:	fea71ae3          	bne	a4,a0,6bc <clear_audio+0x28>
     6cc:	0007a703          	lw	a4,0(a5)
     6d0:	fee60ee3          	beq	a2,a4,6cc <clear_audio+0x38>
     6d4:	00b69463          	bne	a3,a1,6dc <clear_audio+0x48>
     6d8:	00008067          	ret
     6dc:	00100693          	li	a3,1
     6e0:	fd5ff06f          	j	6b4 <clear_audio+0x20>

000006e4 <run_audio_player>:
     6e4:	ec010113          	addi	sp,sp,-320
     6e8:	12112e23          	sw	ra,316(sp)
     6ec:	12812c23          	sw	s0,312(sp)
     6f0:	12912a23          	sw	s1,308(sp)
     6f4:	13212823          	sw	s2,304(sp)
     6f8:	13312623          	sw	s3,300(sp)
     6fc:	13412423          	sw	s4,296(sp)
     700:	13512223          	sw	s5,292(sp)
     704:	13612023          	sw	s6,288(sp)
     708:	11712e23          	sw	s7,284(sp)
     70c:	11812c23          	sw	s8,280(sp)
     710:	11912a23          	sw	s9,276(sp)
     714:	11a12823          	sw	s10,272(sp)
     718:	11b12623          	sw	s11,268(sp)
     71c:	00000097          	auipc	ra,0x0
     720:	ce0080e7          	jalr	-800(ra) # 3fc <sd_mount_and_scan_albums>
     724:	00a12c23          	sw	a0,24(sp)
     728:	240502e3          	beqz	a0,116c <run_audio_player+0xa88>
     72c:	000067b7          	lui	a5,0x6
     730:	00006ab7          	lui	s5,0x6
     734:	ef87a983          	lw	s3,-264(a5) # 5ef8 <BUTTONS>
     738:	448aa783          	lw	a5,1096(s5) # 6448 <sd_n_albums>
     73c:	00000513          	li	a0,0
     740:	0c079863          	bnez	a5,810 <run_audio_player+0x12c>
     744:	00000097          	auipc	ra,0x0
     748:	c78080e7          	jalr	-904(ra) # 3bc <fb_clear>
     74c:	00000593          	li	a1,0
     750:	00000513          	li	a0,0
     754:	00002097          	auipc	ra,0x2
     758:	fc4080e7          	jalr	-60(ra) # 2718 <display_set_cursor>
     75c:	0ff00593          	li	a1,255
     760:	00000513          	li	a0,0
     764:	00002097          	auipc	ra,0x2
     768:	fc8080e7          	jalr	-56(ra) # 272c <display_set_front_back_color>
     76c:	000067b7          	lui	a5,0x6
     770:	f1078513          	addi	a0,a5,-240 # 5f10 <LEDS+0x8>
     774:	00002097          	auipc	ra,0x2
     778:	27c080e7          	jalr	636(ra) # 29f0 <printf>
     77c:	00000593          	li	a1,0
     780:	0ff00513          	li	a0,255
     784:	00002097          	auipc	ra,0x2
     788:	fa8080e7          	jalr	-88(ra) # 272c <display_set_front_back_color>
     78c:	00006537          	lui	a0,0x6
     790:	f6850513          	addi	a0,a0,-152 # 5f68 <LEDS+0x60>
     794:	00002097          	auipc	ra,0x2
     798:	25c080e7          	jalr	604(ra) # 29f0 <printf>
     79c:	00006537          	lui	a0,0x6
     7a0:	f9050513          	addi	a0,a0,-112 # 5f90 <LEDS+0x88>
     7a4:	00002097          	auipc	ra,0x2
     7a8:	24c080e7          	jalr	588(ra) # 29f0 <printf>
     7ac:	0009a783          	lw	a5,0(s3)
     7b0:	0047f793          	andi	a5,a5,4
     7b4:	fe078ce3          	beqz	a5,7ac <run_audio_player+0xc8>
     7b8:	000067b7          	lui	a5,0x6
     7bc:	ef47a783          	lw	a5,-268(a5) # 5ef4 <SNDGEN>
     7c0:	00100713          	li	a4,1
     7c4:	00e7a023          	sw	a4,0(a5)
     7c8:	13812403          	lw	s0,312(sp)
     7cc:	13c12083          	lw	ra,316(sp)
     7d0:	13412483          	lw	s1,308(sp)
     7d4:	13012903          	lw	s2,304(sp)
     7d8:	12c12983          	lw	s3,300(sp)
     7dc:	12812a03          	lw	s4,296(sp)
     7e0:	12412a83          	lw	s5,292(sp)
     7e4:	12012b03          	lw	s6,288(sp)
     7e8:	11c12b83          	lw	s7,284(sp)
     7ec:	11812c03          	lw	s8,280(sp)
     7f0:	11412c83          	lw	s9,276(sp)
     7f4:	11012d03          	lw	s10,272(sp)
     7f8:	10c12d83          	lw	s11,268(sp)
     7fc:	003d1537          	lui	a0,0x3d1
     800:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     804:	14010113          	addi	sp,sp,320
     808:	00000317          	auipc	t1,0x0
     80c:	81430067          	jr	-2028(t1) # 1c <pause>
     810:	00000097          	auipc	ra,0x0
     814:	bac080e7          	jalr	-1108(ra) # 3bc <fb_clear>
     818:	000067b7          	lui	a5,0x6
     81c:	ef07ad83          	lw	s11,-272(a5) # 5ef0 <LIGHTSHOW>
     820:	000067b7          	lui	a5,0x6
     824:	ef47a483          	lw	s1,-268(a5) # 5ef4 <SNDGEN>
     828:	000067b7          	lui	a5,0x6
     82c:	ee87ab83          	lw	s7,-280(a5) # 5ee8 <AUDIO>
     830:	00000c93          	li	s9,0
     834:	00000413          	li	s0,0
     838:	00000593          	li	a1,0
     83c:	00000513          	li	a0,0
     840:	00002097          	auipc	ra,0x2
     844:	ed8080e7          	jalr	-296(ra) # 2718 <display_set_cursor>
     848:	0ffcf593          	zext.b	a1,s9
     84c:	07f58513          	addi	a0,a1,127
     850:	0ff57513          	zext.b	a0,a0
     854:	00002097          	auipc	ra,0x2
     858:	ed8080e7          	jalr	-296(ra) # 272c <display_set_front_back_color>
     85c:	007c8c93          	addi	s9,s9,7
     860:	0ffcf793          	zext.b	a5,s9
     864:	08000713          	li	a4,128
     868:	0af75e63          	bge	a4,a5,924 <run_audio_player+0x240>
     86c:	10000713          	li	a4,256
     870:	40f707b3          	sub	a5,a4,a5
     874:	00fda023          	sw	a5,0(s11)
     878:	00007937          	lui	s2,0x7
     87c:	000067b7          	lui	a5,0x6
     880:	f1078513          	addi	a0,a5,-240 # 5f10 <LEDS+0x8>
     884:	9c090913          	addi	s2,s2,-1600 # 69c0 <sd_albums>
     888:	00006b37          	lui	s6,0x6
     88c:	00002097          	auipc	ra,0x2
     890:	164080e7          	jalr	356(ra) # 29f0 <printf>
     894:	00000a13          	li	s4,0
     898:	00090c13          	mv	s8,s2
     89c:	fa8b0b13          	addi	s6,s6,-88 # 5fa8 <LEDS+0xa0>
     8a0:	448aa783          	lw	a5,1096(s5)
     8a4:	08fa4663          	blt	s4,a5,930 <run_audio_player+0x24c>
     8a8:	07000593          	li	a1,112
     8ac:	00000513          	li	a0,0
     8b0:	00002097          	auipc	ra,0x2
     8b4:	e68080e7          	jalr	-408(ra) # 2718 <display_set_cursor>
     8b8:	00000593          	li	a1,0
     8bc:	0b400513          	li	a0,180
     8c0:	00002097          	auipc	ra,0x2
     8c4:	e6c080e7          	jalr	-404(ra) # 272c <display_set_front_back_color>
     8c8:	00006537          	lui	a0,0x6
     8cc:	fb050513          	addi	a0,a0,-80 # 5fb0 <LEDS+0xa8>
     8d0:	00002097          	auipc	ra,0x2
     8d4:	120080e7          	jalr	288(ra) # 29f0 <printf>
     8d8:	0016e537          	lui	a0,0x16e
     8dc:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
     8e0:	fffff097          	auipc	ra,0xfffff
     8e4:	73c080e7          	jalr	1852(ra) # 1c <pause>
     8e8:	0009a783          	lw	a5,0(s3)
     8ec:	0107f713          	andi	a4,a5,16
     8f0:	08070063          	beqz	a4,970 <run_audio_player+0x28c>
     8f4:	448aa583          	lw	a1,1096(s5)
     8f8:	00140513          	addi	a0,s0,1
     8fc:	00002097          	auipc	ra,0x2
     900:	a94080e7          	jalr	-1388(ra) # 2390 <__modsi3>
     904:	00050413          	mv	s0,a0
     908:	00100793          	li	a5,1
     90c:	002dc537          	lui	a0,0x2dc
     910:	00f4a023          	sw	a5,0(s1)
     914:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     918:	fffff097          	auipc	ra,0xfffff
     91c:	704080e7          	jalr	1796(ra) # 1c <pause>
     920:	f19ff06f          	j	838 <run_audio_player+0x154>
     924:	f4f048e3          	bgtz	a5,874 <run_audio_player+0x190>
     928:	00100793          	li	a5,1
     92c:	f49ff06f          	j	874 <run_audio_player+0x190>
     930:	03441a63          	bne	s0,s4,964 <run_audio_player+0x280>
     934:	0ff00593          	li	a1,255
     938:	00000513          	li	a0,0
     93c:	00002097          	auipc	ra,0x2
     940:	df0080e7          	jalr	-528(ra) # 272c <display_set_front_back_color>
     944:	00090613          	mv	a2,s2
     948:	000a0593          	mv	a1,s4
     94c:	000b0513          	mv	a0,s6
     950:	00002097          	auipc	ra,0x2
     954:	0a0080e7          	jalr	160(ra) # 29f0 <printf>
     958:	001a0a13          	addi	s4,s4,1
     95c:	02090913          	addi	s2,s2,32
     960:	f41ff06f          	j	8a0 <run_audio_player+0x1bc>
     964:	00000593          	li	a1,0
     968:	0ff00513          	li	a0,255
     96c:	fd1ff06f          	j	93c <run_audio_player+0x258>
     970:	0087f713          	andi	a4,a5,8
     974:	02070263          	beqz	a4,998 <run_audio_player+0x2b4>
     978:	448aa583          	lw	a1,1096(s5)
     97c:	fff40513          	addi	a0,s0,-1
     980:	00b50533          	add	a0,a0,a1
     984:	00002097          	auipc	ra,0x2
     988:	a0c080e7          	jalr	-1524(ra) # 2390 <__modsi3>
     98c:	00050413          	mv	s0,a0
     990:	00300793          	li	a5,3
     994:	f79ff06f          	j	90c <run_audio_player+0x228>
     998:	0027f713          	andi	a4,a5,2
     99c:	7a070e63          	beqz	a4,1158 <run_audio_player+0xa74>
     9a0:	00200793          	li	a5,2
     9a4:	002dc537          	lui	a0,0x2dc
     9a8:	00f4a023          	sw	a5,0(s1)
     9ac:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     9b0:	fffff097          	auipc	ra,0xfffff
     9b4:	66c080e7          	jalr	1644(ra) # 1c <pause>
     9b8:	00441793          	slli	a5,s0,0x4
     9bc:	008787b3          	add	a5,a5,s0
     9c0:	00007737          	lui	a4,0x7
     9c4:	82870713          	addi	a4,a4,-2008 # 6828 <sd_album_paths>
     9c8:	00179793          	slli	a5,a5,0x1
     9cc:	00e787b3          	add	a5,a5,a4
     9d0:	00078513          	mv	a0,a5
     9d4:	00f12023          	sw	a5,0(sp)
     9d8:	00000097          	auipc	ra,0x0
     9dc:	818080e7          	jalr	-2024(ra) # 1f0 <sd_scan_tracks>
     9e0:	00541793          	slli	a5,s0,0x5
     9e4:	00fc07b3          	add	a5,s8,a5
     9e8:	00f12423          	sw	a5,8(sp)
     9ec:	000067b7          	lui	a5,0x6
     9f0:	4447a783          	lw	a5,1092(a5) # 6444 <sd_n_tracks>
     9f4:	00000513          	li	a0,0
     9f8:	0a079263          	bnez	a5,a9c <run_audio_player+0x3b8>
     9fc:	00000097          	auipc	ra,0x0
     a00:	9c0080e7          	jalr	-1600(ra) # 3bc <fb_clear>
     a04:	00000593          	li	a1,0
     a08:	00000513          	li	a0,0
     a0c:	00002097          	auipc	ra,0x2
     a10:	d0c080e7          	jalr	-756(ra) # 2718 <display_set_cursor>
     a14:	0ff00593          	li	a1,255
     a18:	00000513          	li	a0,0
     a1c:	00002097          	auipc	ra,0x2
     a20:	d10080e7          	jalr	-752(ra) # 272c <display_set_front_back_color>
     a24:	00812583          	lw	a1,8(sp)
     a28:	00006537          	lui	a0,0x6
     a2c:	fcc50513          	addi	a0,a0,-52 # 5fcc <LEDS+0xc4>
     a30:	00002097          	auipc	ra,0x2
     a34:	fc0080e7          	jalr	-64(ra) # 29f0 <printf>
     a38:	00000593          	li	a1,0
     a3c:	0ff00513          	li	a0,255
     a40:	00002097          	auipc	ra,0x2
     a44:	cec080e7          	jalr	-788(ra) # 272c <display_set_front_back_color>
     a48:	00006537          	lui	a0,0x6
     a4c:	fd850513          	addi	a0,a0,-40 # 5fd8 <LEDS+0xd0>
     a50:	00002097          	auipc	ra,0x2
     a54:	fa0080e7          	jalr	-96(ra) # 29f0 <printf>
     a58:	00006537          	lui	a0,0x6
     a5c:	00050513          	mv	a0,a0
     a60:	00002097          	auipc	ra,0x2
     a64:	f90080e7          	jalr	-112(ra) # 29f0 <printf>
     a68:	0009a783          	lw	a5,0(s3)
     a6c:	0047f793          	andi	a5,a5,4
     a70:	fe078ce3          	beqz	a5,a68 <run_audio_player+0x384>
     a74:	00100793          	li	a5,1
     a78:	003d1537          	lui	a0,0x3d1
     a7c:	00f4a023          	sw	a5,0(s1)
     a80:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
     a84:	fffff097          	auipc	ra,0xfffff
     a88:	598080e7          	jalr	1432(ra) # 1c <pause>
     a8c:	00000513          	li	a0,0
     a90:	00000097          	auipc	ra,0x0
     a94:	92c080e7          	jalr	-1748(ra) # 3bc <fb_clear>
     a98:	da1ff06f          	j	838 <run_audio_player+0x154>
     a9c:	00000097          	auipc	ra,0x0
     aa0:	920080e7          	jalr	-1760(ra) # 3bc <fb_clear>
     aa4:	000067b7          	lui	a5,0x6
     aa8:	fcc78793          	addi	a5,a5,-52 # 5fcc <LEDS+0xc4>
     aac:	02f12023          	sw	a5,32(sp)
     ab0:	000067b7          	lui	a5,0x6
     ab4:	fa878793          	addi	a5,a5,-88 # 5fa8 <LEDS+0xa0>
     ab8:	00f12e23          	sw	a5,28(sp)
     abc:	000067b7          	lui	a5,0x6
     ac0:	01878793          	addi	a5,a5,24 # 6018 <LEDS+0x110>
     ac4:	00000b13          	li	s6,0
     ac8:	00000913          	li	s2,0
     acc:	02f12223          	sw	a5,36(sp)
     ad0:	00000593          	li	a1,0
     ad4:	00000513          	li	a0,0
     ad8:	00002097          	auipc	ra,0x2
     adc:	c40080e7          	jalr	-960(ra) # 2718 <display_set_cursor>
     ae0:	0ffb7593          	zext.b	a1,s6
     ae4:	07f58513          	addi	a0,a1,127
     ae8:	0ff57513          	zext.b	a0,a0
     aec:	00002097          	auipc	ra,0x2
     af0:	c40080e7          	jalr	-960(ra) # 272c <display_set_front_back_color>
     af4:	007b0b13          	addi	s6,s6,7
     af8:	0ffb7793          	zext.b	a5,s6
     afc:	08000713          	li	a4,128
     b00:	0af75863          	bge	a4,a5,bb0 <run_audio_player+0x4cc>
     b04:	10000713          	li	a4,256
     b08:	40f707b3          	sub	a5,a4,a5
     b0c:	00812583          	lw	a1,8(sp)
     b10:	02012503          	lw	a0,32(sp)
     b14:	00fda023          	sw	a5,0(s11)
     b18:	00006a37          	lui	s4,0x6
     b1c:	00002097          	auipc	ra,0x2
     b20:	ed4080e7          	jalr	-300(ra) # 29f0 <printf>
     b24:	6a8a0a13          	addi	s4,s4,1704 # 66a8 <sd_tracks>
     b28:	00000d13          	li	s10,0
     b2c:	00006c37          	lui	s8,0x6
     b30:	444c2783          	lw	a5,1092(s8) # 6444 <sd_n_tracks>
     b34:	08fd4463          	blt	s10,a5,bbc <run_audio_player+0x4d8>
     b38:	07000593          	li	a1,112
     b3c:	00000513          	li	a0,0
     b40:	00002097          	auipc	ra,0x2
     b44:	bd8080e7          	jalr	-1064(ra) # 2718 <display_set_cursor>
     b48:	00000593          	li	a1,0
     b4c:	0b400513          	li	a0,180
     b50:	00002097          	auipc	ra,0x2
     b54:	bdc080e7          	jalr	-1060(ra) # 272c <display_set_front_back_color>
     b58:	02412503          	lw	a0,36(sp)
     b5c:	00002097          	auipc	ra,0x2
     b60:	e94080e7          	jalr	-364(ra) # 29f0 <printf>
     b64:	0016e537          	lui	a0,0x16e
     b68:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
     b6c:	fffff097          	auipc	ra,0xfffff
     b70:	4b0080e7          	jalr	1200(ra) # 1c <pause>
     b74:	0009a783          	lw	a5,0(s3)
     b78:	0107f713          	andi	a4,a5,16
     b7c:	08070063          	beqz	a4,bfc <run_audio_player+0x518>
     b80:	444c2583          	lw	a1,1092(s8)
     b84:	00190513          	addi	a0,s2,1
     b88:	00002097          	auipc	ra,0x2
     b8c:	808080e7          	jalr	-2040(ra) # 2390 <__modsi3>
     b90:	00050913          	mv	s2,a0
     b94:	00100793          	li	a5,1
     b98:	002dc537          	lui	a0,0x2dc
     b9c:	00f4a023          	sw	a5,0(s1)
     ba0:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     ba4:	fffff097          	auipc	ra,0xfffff
     ba8:	478080e7          	jalr	1144(ra) # 1c <pause>
     bac:	f25ff06f          	j	ad0 <run_audio_player+0x3ec>
     bb0:	f4f04ee3          	bgtz	a5,b0c <run_audio_player+0x428>
     bb4:	00100793          	li	a5,1
     bb8:	f55ff06f          	j	b0c <run_audio_player+0x428>
     bbc:	03a91a63          	bne	s2,s10,bf0 <run_audio_player+0x50c>
     bc0:	0ff00593          	li	a1,255
     bc4:	00000513          	li	a0,0
     bc8:	00002097          	auipc	ra,0x2
     bcc:	b64080e7          	jalr	-1180(ra) # 272c <display_set_front_back_color>
     bd0:	01c12503          	lw	a0,28(sp)
     bd4:	000a0613          	mv	a2,s4
     bd8:	000d0593          	mv	a1,s10
     bdc:	00002097          	auipc	ra,0x2
     be0:	e14080e7          	jalr	-492(ra) # 29f0 <printf>
     be4:	001d0d13          	addi	s10,s10,1
     be8:	020a0a13          	addi	s4,s4,32
     bec:	f45ff06f          	j	b30 <run_audio_player+0x44c>
     bf0:	00000593          	li	a1,0
     bf4:	0ff00513          	li	a0,255
     bf8:	fd1ff06f          	j	bc8 <run_audio_player+0x4e4>
     bfc:	0087fa13          	andi	s4,a5,8
     c00:	020a0263          	beqz	s4,c24 <run_audio_player+0x540>
     c04:	444c2583          	lw	a1,1092(s8)
     c08:	fff90513          	addi	a0,s2,-1
     c0c:	00b50533          	add	a0,a0,a1
     c10:	00001097          	auipc	ra,0x1
     c14:	780080e7          	jalr	1920(ra) # 2390 <__modsi3>
     c18:	00050913          	mv	s2,a0
     c1c:	00300793          	li	a5,3
     c20:	f79ff06f          	j	b98 <run_audio_player+0x4b4>
     c24:	0027f713          	andi	a4,a5,2
     c28:	52070263          	beqz	a4,114c <run_audio_player+0xa68>
     c2c:	00200793          	li	a5,2
     c30:	002dc537          	lui	a0,0x2dc
     c34:	00f4a023          	sw	a5,0(s1)
     c38:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     c3c:	fffff097          	auipc	ra,0xfffff
     c40:	3e0080e7          	jalr	992(ra) # 1c <pause>
     c44:	000067b7          	lui	a5,0x6
     c48:	6a878793          	addi	a5,a5,1704 # 66a8 <sd_tracks>
     c4c:	00012503          	lw	a0,0(sp)
     c50:	00591c13          	slli	s8,s2,0x5
     c54:	01878c33          	add	s8,a5,s8
     c58:	04800693          	li	a3,72
     c5c:	07010613          	addi	a2,sp,112
     c60:	000c0593          	mv	a1,s8
     c64:	fffff097          	auipc	ra,0xfffff
     c68:	3cc080e7          	jalr	972(ra) # 30 <join_path>
     c6c:	000065b7          	lui	a1,0x6
     c70:	f0c58593          	addi	a1,a1,-244 # 5f0c <LEDS+0x4>
     c74:	07010513          	addi	a0,sp,112
     c78:	00005097          	auipc	ra,0x5
     c7c:	e60080e7          	jalr	-416(ra) # 5ad8 <fl_fopen>
     c80:	00a12623          	sw	a0,12(sp)
     c84:	06051063          	bnez	a0,ce4 <run_audio_player+0x600>
     c88:	fffff097          	auipc	ra,0xfffff
     c8c:	734080e7          	jalr	1844(ra) # 3bc <fb_clear>
     c90:	02800593          	li	a1,40
     c94:	00000513          	li	a0,0
     c98:	00002097          	auipc	ra,0x2
     c9c:	a80080e7          	jalr	-1408(ra) # 2718 <display_set_cursor>
     ca0:	00000593          	li	a1,0
     ca4:	0ff00513          	li	a0,255
     ca8:	00002097          	auipc	ra,0x2
     cac:	a84080e7          	jalr	-1404(ra) # 272c <display_set_front_back_color>
     cb0:	00006537          	lui	a0,0x6
     cb4:	000c0593          	mv	a1,s8
     cb8:	03450513          	addi	a0,a0,52 # 6034 <LEDS+0x12c>
     cbc:	00002097          	auipc	ra,0x2
     cc0:	d34080e7          	jalr	-716(ra) # 29f0 <printf>
     cc4:	017d8537          	lui	a0,0x17d8
     cc8:	84050513          	addi	a0,a0,-1984 # 17d7840 <__stacktop+0x17c7840>
     ccc:	fffff097          	auipc	ra,0xfffff
     cd0:	350080e7          	jalr	848(ra) # 1c <pause>
     cd4:	00000513          	li	a0,0
     cd8:	fffff097          	auipc	ra,0xfffff
     cdc:	6e4080e7          	jalr	1764(ra) # 3bc <fb_clear>
     ce0:	df1ff06f          	j	ad0 <run_audio_player+0x3ec>
     ce4:	01f00613          	li	a2,31
     ce8:	000c0593          	mv	a1,s8
     cec:	04810513          	addi	a0,sp,72
     cf0:	00001097          	auipc	ra,0x1
     cf4:	770080e7          	jalr	1904(ra) # 2460 <strncpy>
     cf8:	000065b7          	lui	a1,0x6
     cfc:	04c58593          	addi	a1,a1,76 # 604c <LEDS+0x144>
     d00:	04810513          	addi	a0,sp,72
     d04:	060103a3          	sb	zero,103(sp)
     d08:	00001097          	auipc	ra,0x1
     d0c:	79c080e7          	jalr	1948(ra) # 24a4 <strcat>
     d10:	00012503          	lw	a0,0(sp)
     d14:	04800693          	li	a3,72
     d18:	0b810613          	addi	a2,sp,184
     d1c:	00d105b3          	add	a1,sp,a3
     d20:	fffff097          	auipc	ra,0xfffff
     d24:	310080e7          	jalr	784(ra) # 30 <join_path>
     d28:	0b810513          	addi	a0,sp,184
     d2c:	fffff097          	auipc	ra,0xfffff
     d30:	5b8080e7          	jalr	1464(ra) # 2e4 <try_load_image>
     d34:	0e051063          	bnez	a0,e14 <run_audio_player+0x730>
     d38:	00012503          	lw	a0,0(sp)
     d3c:	000065b7          	lui	a1,0x6
     d40:	04800693          	li	a3,72
     d44:	0b810613          	addi	a2,sp,184
     d48:	05458593          	addi	a1,a1,84 # 6054 <LEDS+0x14c>
     d4c:	fffff097          	auipc	ra,0xfffff
     d50:	2e4080e7          	jalr	740(ra) # 30 <join_path>
     d54:	0b810513          	addi	a0,sp,184
     d58:	fffff097          	auipc	ra,0xfffff
     d5c:	58c080e7          	jalr	1420(ra) # 2e4 <try_load_image>
     d60:	0a051a63          	bnez	a0,e14 <run_audio_player+0x730>
     d64:	00012503          	lw	a0,0(sp)
     d68:	000065b7          	lui	a1,0x6
     d6c:	04800693          	li	a3,72
     d70:	0b810613          	addi	a2,sp,184
     d74:	06058593          	addi	a1,a1,96 # 6060 <LEDS+0x158>
     d78:	fffff097          	auipc	ra,0xfffff
     d7c:	2b8080e7          	jalr	696(ra) # 30 <join_path>
     d80:	0b810513          	addi	a0,sp,184
     d84:	fffff097          	auipc	ra,0xfffff
     d88:	560080e7          	jalr	1376(ra) # 2e4 <try_load_image>
     d8c:	08051463          	bnez	a0,e14 <run_audio_player+0x730>
     d90:	00006537          	lui	a0,0x6
     d94:	06850513          	addi	a0,a0,104 # 6068 <LEDS+0x160>
     d98:	fffff097          	auipc	ra,0xfffff
     d9c:	54c080e7          	jalr	1356(ra) # 2e4 <try_load_image>
     da0:	06051a63          	bnez	a0,e14 <run_audio_player+0x730>
     da4:	fffff097          	auipc	ra,0xfffff
     da8:	618080e7          	jalr	1560(ra) # 3bc <fb_clear>
     dac:	00000593          	li	a1,0
     db0:	00000513          	li	a0,0
     db4:	00002097          	auipc	ra,0x2
     db8:	964080e7          	jalr	-1692(ra) # 2718 <display_set_cursor>
     dbc:	0ff00593          	li	a1,255
     dc0:	00000513          	li	a0,0
     dc4:	00002097          	auipc	ra,0x2
     dc8:	968080e7          	jalr	-1688(ra) # 272c <display_set_front_back_color>
     dcc:	00006537          	lui	a0,0x6
     dd0:	07450513          	addi	a0,a0,116 # 6074 <LEDS+0x16c>
     dd4:	00002097          	auipc	ra,0x2
     dd8:	c1c080e7          	jalr	-996(ra) # 29f0 <printf>
     ddc:	00000593          	li	a1,0
     de0:	0ff00513          	li	a0,255
     de4:	00002097          	auipc	ra,0x2
     de8:	948080e7          	jalr	-1720(ra) # 272c <display_set_front_back_color>
     dec:	00812583          	lw	a1,8(sp)
     df0:	00006537          	lui	a0,0x6
     df4:	09050513          	addi	a0,a0,144 # 6090 <LEDS+0x188>
     df8:	00002097          	auipc	ra,0x2
     dfc:	bf8080e7          	jalr	-1032(ra) # 29f0 <printf>
     e00:	00006537          	lui	a0,0x6
     e04:	000c0593          	mv	a1,s8
     e08:	09c50513          	addi	a0,a0,156 # 609c <LEDS+0x194>
     e0c:	00002097          	auipc	ra,0x2
     e10:	be4080e7          	jalr	-1052(ra) # 29f0 <printf>
     e14:	06800593          	li	a1,104
     e18:	00000513          	li	a0,0
     e1c:	00002097          	auipc	ra,0x2
     e20:	8fc080e7          	jalr	-1796(ra) # 2718 <display_set_cursor>
     e24:	0ff00593          	li	a1,255
     e28:	00000513          	li	a0,0
     e2c:	00002097          	auipc	ra,0x2
     e30:	900080e7          	jalr	-1792(ra) # 272c <display_set_front_back_color>
     e34:	00006537          	lui	a0,0x6
     e38:	0a850513          	addi	a0,a0,168 # 60a8 <LEDS+0x1a0>
     e3c:	00002097          	auipc	ra,0x2
     e40:	bb4080e7          	jalr	-1100(ra) # 29f0 <printf>
     e44:	07400593          	li	a1,116
     e48:	00000513          	li	a0,0
     e4c:	00002097          	auipc	ra,0x2
     e50:	8cc080e7          	jalr	-1844(ra) # 2718 <display_set_cursor>
     e54:	00000593          	li	a1,0
     e58:	0c800513          	li	a0,200
     e5c:	00002097          	auipc	ra,0x2
     e60:	8d0080e7          	jalr	-1840(ra) # 272c <display_set_front_back_color>
     e64:	00006537          	lui	a0,0x6
     e68:	0c450513          	addi	a0,a0,196 # 60c4 <LEDS+0x1bc>
     e6c:	00002097          	auipc	ra,0x2
     e70:	b84080e7          	jalr	-1148(ra) # 29f0 <printf>
     e74:	0ff00793          	li	a5,255
     e78:	00fda023          	sw	a5,0(s11)
     e7c:	000067b7          	lui	a5,0x6
     e80:	00291713          	slli	a4,s2,0x2
     e84:	67878793          	addi	a5,a5,1656 # 6678 <sd_track_sizes>
     e88:	00e787b3          	add	a5,a5,a4
     e8c:	0007a503          	lw	a0,0(a5)
     e90:	000025b7          	lui	a1,0x2
     e94:	f4058593          	addi	a1,a1,-192 # 1f40 <sdcard_start_sector+0x98>
     e98:	00001097          	auipc	ra,0x1
     e9c:	47c080e7          	jalr	1148(ra) # 2314 <__udivsi3>
     ea0:	000ba703          	lw	a4,0(s7)
     ea4:	00a12823          	sw	a0,16(sp)
     ea8:	000ba783          	lw	a5,0(s7)
     eac:	fef70ee3          	beq	a4,a5,ea8 <run_audio_player+0x7c4>
     eb0:	00000c13          	li	s8,0
     eb4:	00012223          	sw	zero,4(sp)
     eb8:	0a0a0663          	beqz	s4,f64 <run_audio_player+0x880>
     ebc:	0009a783          	lw	a5,0(s3)
     ec0:	0047f793          	andi	a5,a5,4
     ec4:	02078e63          	beqz	a5,f00 <run_audio_player+0x81c>
     ec8:	00100793          	li	a5,1
     ecc:	00f4a023          	sw	a5,0(s1)
     ed0:	fffff097          	auipc	ra,0xfffff
     ed4:	7c4080e7          	jalr	1988(ra) # 694 <clear_audio>
     ed8:	00c12503          	lw	a0,12(sp)
     edc:	000da023          	sw	zero,0(s11)
     ee0:	00004097          	auipc	ra,0x4
     ee4:	518080e7          	jalr	1304(ra) # 53f8 <fl_fclose>
     ee8:	0009a783          	lw	a5,0(s3)
     eec:	0047f793          	andi	a5,a5,4
     ef0:	fe079ce3          	bnez	a5,ee8 <run_audio_player+0x804>
     ef4:	002dc537          	lui	a0,0x2dc
     ef8:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
     efc:	dd1ff06f          	j	ccc <run_audio_player+0x5e8>
     f00:	0009a783          	lw	a5,0(s3)
     f04:	0027f793          	andi	a5,a5,2
     f08:	fa078ae3          	beqz	a5,ebc <run_audio_player+0x7d8>
     f0c:	00300793          	li	a5,3
     f10:	00f4a023          	sw	a5,0(s1)
     f14:	0ff00a13          	li	s4,255
     f18:	06800593          	li	a1,104
     f1c:	00000513          	li	a0,0
     f20:	014da023          	sw	s4,0(s11)
     f24:	00001097          	auipc	ra,0x1
     f28:	7f4080e7          	jalr	2036(ra) # 2718 <display_set_cursor>
     f2c:	00000513          	li	a0,0
     f30:	000a0593          	mv	a1,s4
     f34:	00001097          	auipc	ra,0x1
     f38:	7f8080e7          	jalr	2040(ra) # 272c <display_set_front_back_color>
     f3c:	00006537          	lui	a0,0x6
     f40:	0a850513          	addi	a0,a0,168 # 60a8 <LEDS+0x1a0>
     f44:	00002097          	auipc	ra,0x2
     f48:	aac080e7          	jalr	-1364(ra) # 29f0 <printf>
     f4c:	0009aa03          	lw	s4,0(s3)
     f50:	002a7a13          	andi	s4,s4,2
     f54:	fe0a1ce3          	bnez	s4,f4c <run_audio_player+0x868>
     f58:	000ba703          	lw	a4,0(s7)
     f5c:	000ba783          	lw	a5,0(s7)
     f60:	fef70ee3          	beq	a4,a5,f5c <run_audio_player+0x878>
     f64:	00c12683          	lw	a3,12(sp)
     f68:	000067b7          	lui	a5,0x6
     f6c:	20000613          	li	a2,512
     f70:	00100593          	li	a1,1
     f74:	47878513          	addi	a0,a5,1144 # 6478 <io_buf>
     f78:	00004097          	auipc	ra,0x4
     f7c:	55c080e7          	jalr	1372(ra) # 54d4 <fl_fread>
     f80:	00050d13          	mv	s10,a0
     f84:	f4a056e3          	blez	a0,ed0 <run_audio_player+0x7ec>
     f88:	00412783          	lw	a5,4(sp)
     f8c:	000ba303          	lw	t1,0(s7)
     f90:	20000693          	li	a3,512
     f94:	00a787b3          	add	a5,a5,a0
     f98:	00f12223          	sw	a5,4(sp)
     f9c:	00000793          	li	a5,0
     fa0:	00000713          	li	a4,0
     fa4:	01a7da63          	bge	a5,s10,fb8 <run_audio_player+0x8d4>
     fa8:	00006737          	lui	a4,0x6
     fac:	47870713          	addi	a4,a4,1144 # 6478 <io_buf>
     fb0:	00e78733          	add	a4,a5,a4
     fb4:	00074703          	lbu	a4,0(a4)
     fb8:	00678633          	add	a2,a5,t1
     fbc:	00e60023          	sb	a4,0(a2)
     fc0:	00178793          	addi	a5,a5,1
     fc4:	fcd79ee3          	bne	a5,a3,fa0 <run_audio_player+0x8bc>
     fc8:	001c0c13          	addi	s8,s8,1
     fcc:	003c7793          	andi	a5,s8,3
     fd0:	0e079c63          	bnez	a5,10c8 <run_audio_player+0x9e4>
     fd4:	00412503          	lw	a0,4(sp)
     fd8:	000025b7          	lui	a1,0x2
     fdc:	f4058593          	addi	a1,a1,-192 # 1f40 <sdcard_start_sector+0x98>
     fe0:	02612e23          	sw	t1,60(sp)
     fe4:	00001097          	auipc	ra,0x1
     fe8:	330080e7          	jalr	816(ra) # 2314 <__udivsi3>
     fec:	00a12a23          	sw	a0,20(sp)
     ff0:	06800593          	li	a1,104
     ff4:	04b00513          	li	a0,75
     ff8:	00001097          	auipc	ra,0x1
     ffc:	720080e7          	jalr	1824(ra) # 2718 <display_set_cursor>
    1000:	0ff00593          	li	a1,255
    1004:	00000513          	li	a0,0
    1008:	00001097          	auipc	ra,0x1
    100c:	724080e7          	jalr	1828(ra) # 272c <display_set_front_back_color>
    1010:	01012503          	lw	a0,16(sp)
    1014:	00a00593          	li	a1,10
    1018:	00001097          	auipc	ra,0x1
    101c:	378080e7          	jalr	888(ra) # 2390 <__modsi3>
    1020:	02a12c23          	sw	a0,56(sp)
    1024:	01012503          	lw	a0,16(sp)
    1028:	03c00593          	li	a1,60
    102c:	00001097          	auipc	ra,0x1
    1030:	364080e7          	jalr	868(ra) # 2390 <__modsi3>
    1034:	00a00593          	li	a1,10
    1038:	00001097          	auipc	ra,0x1
    103c:	2d4080e7          	jalr	724(ra) # 230c <__divsi3>
    1040:	02a12a23          	sw	a0,52(sp)
    1044:	01012503          	lw	a0,16(sp)
    1048:	03c00593          	li	a1,60
    104c:	00001097          	auipc	ra,0x1
    1050:	2c0080e7          	jalr	704(ra) # 230c <__divsi3>
    1054:	02a12823          	sw	a0,48(sp)
    1058:	01412503          	lw	a0,20(sp)
    105c:	00a00593          	li	a1,10
    1060:	00001097          	auipc	ra,0x1
    1064:	330080e7          	jalr	816(ra) # 2390 <__modsi3>
    1068:	02a12623          	sw	a0,44(sp)
    106c:	01412503          	lw	a0,20(sp)
    1070:	03c00593          	li	a1,60
    1074:	00001097          	auipc	ra,0x1
    1078:	31c080e7          	jalr	796(ra) # 2390 <__modsi3>
    107c:	00a00593          	li	a1,10
    1080:	00001097          	auipc	ra,0x1
    1084:	28c080e7          	jalr	652(ra) # 230c <__divsi3>
    1088:	02a12423          	sw	a0,40(sp)
    108c:	01412503          	lw	a0,20(sp)
    1090:	03c00593          	li	a1,60
    1094:	00001097          	auipc	ra,0x1
    1098:	278080e7          	jalr	632(ra) # 230c <__divsi3>
    109c:	03812803          	lw	a6,56(sp)
    10a0:	03412783          	lw	a5,52(sp)
    10a4:	03012703          	lw	a4,48(sp)
    10a8:	02c12683          	lw	a3,44(sp)
    10ac:	02812603          	lw	a2,40(sp)
    10b0:	00050593          	mv	a1,a0
    10b4:	00006537          	lui	a0,0x6
    10b8:	0e050513          	addi	a0,a0,224 # 60e0 <LEDS+0x1d8>
    10bc:	00002097          	auipc	ra,0x2
    10c0:	934080e7          	jalr	-1740(ra) # 29f0 <printf>
    10c4:	03c12303          	lw	t1,60(sp)
    10c8:	000ba783          	lw	a5,0(s7)
    10cc:	06f31a63          	bne	t1,a5,1140 <run_audio_player+0xa5c>
    10d0:	0009a783          	lw	a5,0(s3)
    10d4:	0047f793          	andi	a5,a5,4
    10d8:	de0798e3          	bnez	a5,ec8 <run_audio_player+0x7e4>
    10dc:	0009a783          	lw	a5,0(s3)
    10e0:	0027f793          	andi	a5,a5,2
    10e4:	fe0782e3          	beqz	a5,10c8 <run_audio_player+0x9e4>
    10e8:	fffff097          	auipc	ra,0xfffff
    10ec:	5ac080e7          	jalr	1452(ra) # 694 <clear_audio>
    10f0:	00300793          	li	a5,3
    10f4:	00f4a023          	sw	a5,0(s1)
    10f8:	02800793          	li	a5,40
    10fc:	00fda023          	sw	a5,0(s11)
    1100:	06800593          	li	a1,104
    1104:	00000513          	li	a0,0
    1108:	00001097          	auipc	ra,0x1
    110c:	610080e7          	jalr	1552(ra) # 2718 <display_set_cursor>
    1110:	00000513          	li	a0,0
    1114:	0ff00593          	li	a1,255
    1118:	00001097          	auipc	ra,0x1
    111c:	614080e7          	jalr	1556(ra) # 272c <display_set_front_back_color>
    1120:	00006537          	lui	a0,0x6
    1124:	0f050513          	addi	a0,a0,240 # 60f0 <LEDS+0x1e8>
    1128:	00002097          	auipc	ra,0x2
    112c:	8c8080e7          	jalr	-1848(ra) # 29f0 <printf>
    1130:	0009a783          	lw	a5,0(s3)
    1134:	0027f793          	andi	a5,a5,2
    1138:	fe079ce3          	bnez	a5,1130 <run_audio_player+0xa4c>
    113c:	01812a03          	lw	s4,24(sp)
    1140:	1ff00793          	li	a5,511
    1144:	d7a7cae3          	blt	a5,s10,eb8 <run_audio_player+0x7d4>
    1148:	d89ff06f          	j	ed0 <run_audio_player+0x7ec>
    114c:	0047f793          	andi	a5,a5,4
    1150:	980780e3          	beqz	a5,ad0 <run_audio_player+0x3ec>
    1154:	921ff06f          	j	a74 <run_audio_player+0x390>
    1158:	0047f793          	andi	a5,a5,4
    115c:	ec078e63          	beqz	a5,838 <run_audio_player+0x154>
    1160:	00100793          	li	a5,1
    1164:	00f4a023          	sw	a5,0(s1)
    1168:	e60ff06f          	j	7c8 <run_audio_player+0xe4>
    116c:	13c12083          	lw	ra,316(sp)
    1170:	13812403          	lw	s0,312(sp)
    1174:	13412483          	lw	s1,308(sp)
    1178:	13012903          	lw	s2,304(sp)
    117c:	12c12983          	lw	s3,300(sp)
    1180:	12812a03          	lw	s4,296(sp)
    1184:	12412a83          	lw	s5,292(sp)
    1188:	12012b03          	lw	s6,288(sp)
    118c:	11c12b83          	lw	s7,284(sp)
    1190:	11812c03          	lw	s8,280(sp)
    1194:	11412c83          	lw	s9,276(sp)
    1198:	11012d03          	lw	s10,272(sp)
    119c:	10c12d83          	lw	s11,268(sp)
    11a0:	14010113          	addi	sp,sp,320
    11a4:	00008067          	ret

000011a8 <run_menu>:
    11a8:	fc010113          	addi	sp,sp,-64
    11ac:	00000513          	li	a0,0
    11b0:	02812c23          	sw	s0,56(sp)
    11b4:	02912a23          	sw	s1,52(sp)
    11b8:	03212823          	sw	s2,48(sp)
    11bc:	03612023          	sw	s6,32(sp)
    11c0:	01712e23          	sw	s7,28(sp)
    11c4:	01812c23          	sw	s8,24(sp)
    11c8:	01912a23          	sw	s9,20(sp)
    11cc:	01a12823          	sw	s10,16(sp)
    11d0:	01b12623          	sw	s11,12(sp)
    11d4:	02112e23          	sw	ra,60(sp)
    11d8:	03312623          	sw	s3,44(sp)
    11dc:	03412423          	sw	s4,40(sp)
    11e0:	03512223          	sw	s5,36(sp)
    11e4:	fffff097          	auipc	ra,0xfffff
    11e8:	1d8080e7          	jalr	472(ra) # 3bc <fb_clear>
    11ec:	000067b7          	lui	a5,0x6
    11f0:	ef07ab03          	lw	s6,-272(a5) # 5ef0 <LIGHTSHOW>
    11f4:	000067b7          	lui	a5,0x6
    11f8:	10c78c93          	addi	s9,a5,268 # 610c <LEDS+0x204>
    11fc:	000067b7          	lui	a5,0x6
    1200:	fa878c13          	addi	s8,a5,-88 # 5fa8 <LEDS+0xa0>
    1204:	000067b7          	lui	a5,0x6
    1208:	12878d13          	addi	s10,a5,296 # 6128 <LEDS+0x220>
    120c:	000067b7          	lui	a5,0x6
    1210:	13c78d93          	addi	s11,a5,316 # 613c <LEDS+0x234>
    1214:	000067b7          	lui	a5,0x6
    1218:	ef87ab83          	lw	s7,-264(a5) # 5ef8 <BUTTONS>
    121c:	000067b7          	lui	a5,0x6
    1220:	ef47a903          	lw	s2,-268(a5) # 5ef4 <SNDGEN>
    1224:	00000493          	li	s1,0
    1228:	00000413          	li	s0,0
    122c:	00000593          	li	a1,0
    1230:	00000513          	li	a0,0
    1234:	00001097          	auipc	ra,0x1
    1238:	4e4080e7          	jalr	1252(ra) # 2718 <display_set_cursor>
    123c:	0ff4f593          	zext.b	a1,s1
    1240:	07f58513          	addi	a0,a1,127
    1244:	0ff57513          	zext.b	a0,a0
    1248:	00001097          	auipc	ra,0x1
    124c:	4e4080e7          	jalr	1252(ra) # 272c <display_set_front_back_color>
    1250:	00748493          	addi	s1,s1,7
    1254:	0ff4f793          	zext.b	a5,s1
    1258:	08000713          	li	a4,128
    125c:	10f75263          	bge	a4,a5,1360 <run_menu+0x1b8>
    1260:	10000713          	li	a4,256
    1264:	40f707b3          	sub	a5,a4,a5
    1268:	00fb2023          	sw	a5,0(s6)
    126c:	000c8513          	mv	a0,s9
    1270:	00006a37          	lui	s4,0x6
    1274:	00001097          	auipc	ra,0x1
    1278:	77c080e7          	jalr	1916(ra) # 29f0 <printf>
    127c:	430a0a13          	addi	s4,s4,1072 # 6430 <menu_items>
    1280:	00000993          	li	s3,0
    1284:	00400a93          	li	s5,4
    1288:	0f341263          	bne	s0,s3,136c <run_menu+0x1c4>
    128c:	0ff00593          	li	a1,255
    1290:	00000513          	li	a0,0
    1294:	00001097          	auipc	ra,0x1
    1298:	498080e7          	jalr	1176(ra) # 272c <display_set_front_back_color>
    129c:	000a2603          	lw	a2,0(s4)
    12a0:	00098593          	mv	a1,s3
    12a4:	000c0513          	mv	a0,s8
    12a8:	00198993          	addi	s3,s3,1
    12ac:	00001097          	auipc	ra,0x1
    12b0:	744080e7          	jalr	1860(ra) # 29f0 <printf>
    12b4:	004a0a13          	addi	s4,s4,4
    12b8:	fd5998e3          	bne	s3,s5,1288 <run_menu+0xe0>
    12bc:	06800593          	li	a1,104
    12c0:	00000513          	li	a0,0
    12c4:	00001097          	auipc	ra,0x1
    12c8:	454080e7          	jalr	1108(ra) # 2718 <display_set_cursor>
    12cc:	00000593          	li	a1,0
    12d0:	0b400513          	li	a0,180
    12d4:	00001097          	auipc	ra,0x1
    12d8:	458080e7          	jalr	1112(ra) # 272c <display_set_front_back_color>
    12dc:	000d0513          	mv	a0,s10
    12e0:	00001097          	auipc	ra,0x1
    12e4:	710080e7          	jalr	1808(ra) # 29f0 <printf>
    12e8:	000d8513          	mv	a0,s11
    12ec:	00001097          	auipc	ra,0x1
    12f0:	704080e7          	jalr	1796(ra) # 29f0 <printf>
    12f4:	00006537          	lui	a0,0x6
    12f8:	15050513          	addi	a0,a0,336 # 6150 <LEDS+0x248>
    12fc:	00001097          	auipc	ra,0x1
    1300:	6f4080e7          	jalr	1780(ra) # 29f0 <printf>
    1304:	0016e537          	lui	a0,0x16e
    1308:	36050513          	addi	a0,a0,864 # 16e360 <__stacktop+0x15e360>
    130c:	fffff097          	auipc	ra,0xfffff
    1310:	d10080e7          	jalr	-752(ra) # 1c <pause>
    1314:	000ba783          	lw	a5,0(s7)
    1318:	0107f713          	andi	a4,a5,16
    131c:	04070e63          	beqz	a4,1378 <run_menu+0x1d0>
    1320:	800007b7          	lui	a5,0x80000
    1324:	00140513          	addi	a0,s0,1
    1328:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
    132c:	00f57533          	and	a0,a0,a5
    1330:	00055863          	bgez	a0,1340 <run_menu+0x198>
    1334:	fff50513          	addi	a0,a0,-1
    1338:	ffc56513          	ori	a0,a0,-4
    133c:	00150513          	addi	a0,a0,1
    1340:	00050413          	mv	s0,a0
    1344:	00100793          	li	a5,1
    1348:	002dc537          	lui	a0,0x2dc
    134c:	00f92023          	sw	a5,0(s2)
    1350:	6c050513          	addi	a0,a0,1728 # 2dc6c0 <__stacktop+0x2cc6c0>
    1354:	fffff097          	auipc	ra,0xfffff
    1358:	cc8080e7          	jalr	-824(ra) # 1c <pause>
    135c:	ed1ff06f          	j	122c <run_menu+0x84>
    1360:	f0f044e3          	bgtz	a5,1268 <run_menu+0xc0>
    1364:	00100793          	li	a5,1
    1368:	f01ff06f          	j	1268 <run_menu+0xc0>
    136c:	00000593          	li	a1,0
    1370:	0ff00513          	li	a0,255
    1374:	f21ff06f          	j	1294 <run_menu+0xec>
    1378:	0087f713          	andi	a4,a5,8
    137c:	02070863          	beqz	a4,13ac <run_menu+0x204>
    1380:	800007b7          	lui	a5,0x80000
    1384:	00340513          	addi	a0,s0,3
    1388:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
    138c:	00f57533          	and	a0,a0,a5
    1390:	00055863          	bgez	a0,13a0 <run_menu+0x1f8>
    1394:	fff50513          	addi	a0,a0,-1
    1398:	ffc56513          	ori	a0,a0,-4
    139c:	00150513          	addi	a0,a0,1
    13a0:	00050413          	mv	s0,a0
    13a4:	00300793          	li	a5,3
    13a8:	fa1ff06f          	j	1348 <run_menu+0x1a0>
    13ac:	0027f793          	andi	a5,a5,2
    13b0:	e6078ee3          	beqz	a5,122c <run_menu+0x84>
    13b4:	00200793          	li	a5,2
    13b8:	003d1537          	lui	a0,0x3d1
    13bc:	00f92023          	sw	a5,0(s2)
    13c0:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
    13c4:	fffff097          	auipc	ra,0xfffff
    13c8:	c58080e7          	jalr	-936(ra) # 1c <pause>
    13cc:	03c12083          	lw	ra,60(sp)
    13d0:	00040513          	mv	a0,s0
    13d4:	03812403          	lw	s0,56(sp)
    13d8:	03412483          	lw	s1,52(sp)
    13dc:	03012903          	lw	s2,48(sp)
    13e0:	02c12983          	lw	s3,44(sp)
    13e4:	02812a03          	lw	s4,40(sp)
    13e8:	02412a83          	lw	s5,36(sp)
    13ec:	02012b03          	lw	s6,32(sp)
    13f0:	01c12b83          	lw	s7,28(sp)
    13f4:	01812c03          	lw	s8,24(sp)
    13f8:	01412c83          	lw	s9,20(sp)
    13fc:	01012d03          	lw	s10,16(sp)
    1400:	00c12d83          	lw	s11,12(sp)
    1404:	04010113          	addi	sp,sp,64
    1408:	00008067          	ret

0000140c <run_dvd_game>:
    140c:	fb010113          	addi	sp,sp,-80
    1410:	04112623          	sw	ra,76(sp)
    1414:	03412c23          	sw	s4,56(sp)
    1418:	04812423          	sw	s0,72(sp)
    141c:	04912223          	sw	s1,68(sp)
    1420:	05212023          	sw	s2,64(sp)
    1424:	03312e23          	sw	s3,60(sp)
    1428:	03512a23          	sw	s5,52(sp)
    142c:	03612823          	sw	s6,48(sp)
    1430:	03712623          	sw	s7,44(sp)
    1434:	03812423          	sw	s8,40(sp)
    1438:	03912223          	sw	s9,36(sp)
    143c:	03a12023          	sw	s10,32(sp)
    1440:	01b12e23          	sw	s11,28(sp)
    1444:	00a12623          	sw	a0,12(sp)
    1448:	00001097          	auipc	ra,0x1
    144c:	2c4080e7          	jalr	708(ra) # 270c <display_framebuffer>
    1450:	00050a13          	mv	s4,a0
    1454:	00000593          	li	a1,0
    1458:	0ff00513          	li	a0,255
    145c:	00001097          	auipc	ra,0x1
    1460:	2d0080e7          	jalr	720(ra) # 272c <display_set_front_back_color>
    1464:	000046b7          	lui	a3,0x4
    1468:	00000793          	li	a5,0
    146c:	00da06b3          	add	a3,s4,a3
    1470:	08000513          	li	a0,128
    1474:	00fa0733          	add	a4,s4,a5
    1478:	00078593          	mv	a1,a5
    147c:	00f68633          	add	a2,a3,a5
    1480:	00b70023          	sb	a1,0(a4)
    1484:	08070713          	addi	a4,a4,128
    1488:	fec71ce3          	bne	a4,a2,1480 <run_dvd_game+0x74>
    148c:	00178793          	addi	a5,a5,1
    1490:	fea792e3          	bne	a5,a0,1474 <run_dvd_game+0x68>
    1494:	000067b7          	lui	a5,0x6
    1498:	ef07a783          	lw	a5,-272(a5) # 5ef0 <LIGHTSHOW>
    149c:	00200913          	li	s2,2
    14a0:	00000a93          	li	s5,0
    14a4:	0007a023          	sw	zero,0(a5)
    14a8:	000067b7          	lui	a5,0x6
    14ac:	f087a783          	lw	a5,-248(a5) # 5f08 <LEDS>
    14b0:	00800413          	li	s0,8
    14b4:	00000493          	li	s1,0
    14b8:	00078c93          	mv	s9,a5
    14bc:	0007a023          	sw	zero,0(a5)
    14c0:	000067b7          	lui	a5,0x6
    14c4:	16478d93          	addi	s11,a5,356 # 6164 <LEDS+0x25c>
    14c8:	000067b7          	lui	a5,0x6
    14cc:	17878793          	addi	a5,a5,376 # 6178 <LEDS+0x270>
    14d0:	00f12423          	sw	a5,8(sp)
    14d4:	000067b7          	lui	a5,0x6
    14d8:	ef87ad03          	lw	s10,-264(a5) # 5ef8 <BUTTONS>
    14dc:	000067b7          	lui	a5,0x6
    14e0:	ef47ab03          	lw	s6,-268(a5) # 5ef4 <SNDGEN>
    14e4:	00090993          	mv	s3,s2
    14e8:	04300b93          	li	s7,67
    14ec:	00100c13          	li	s8,1
    14f0:	00000593          	li	a1,0
    14f4:	00000513          	li	a0,0
    14f8:	00001097          	auipc	ra,0x1
    14fc:	220080e7          	jalr	544(ra) # 2718 <display_set_cursor>
    1500:	000a8593          	mv	a1,s5
    1504:	000d8513          	mv	a0,s11
    1508:	00001097          	auipc	ra,0x1
    150c:	4e8080e7          	jalr	1256(ra) # 29f0 <printf>
    1510:	00040593          	mv	a1,s0
    1514:	00048513          	mv	a0,s1
    1518:	00001097          	auipc	ra,0x1
    151c:	200080e7          	jalr	512(ra) # 2718 <display_set_cursor>
    1520:	00812503          	lw	a0,8(sp)
    1524:	00001097          	auipc	ra,0x1
    1528:	4cc080e7          	jalr	1228(ra) # 29f0 <printf>
    152c:	00c12503          	lw	a0,12(sp)
    1530:	fffff097          	auipc	ra,0xfffff
    1534:	aec080e7          	jalr	-1300(ra) # 1c <pause>
    1538:	000d2783          	lw	a5,0(s10)
    153c:	0047f793          	andi	a5,a5,4
    1540:	06079c63          	bnez	a5,15b8 <run_dvd_game+0x1ac>
    1544:	00840893          	addi	a7,s0,8
    1548:	00040713          	mv	a4,s0
    154c:	03c48813          	addi	a6,s1,60
    1550:	00048693          	mv	a3,s1
    1554:	00ea0533          	add	a0,s4,a4
    1558:	00070593          	mv	a1,a4
    155c:	00769613          	slli	a2,a3,0x7
    1560:	00a60633          	add	a2,a2,a0
    1564:	00b60023          	sb	a1,0(a2)
    1568:	00168693          	addi	a3,a3,1 # 4001 <fatfs_find_next_cluster+0xc1>
    156c:	fed818e3          	bne	a6,a3,155c <run_dvd_game+0x150>
    1570:	00170713          	addi	a4,a4,1
    1574:	fd171ee3          	bne	a4,a7,1550 <run_dvd_game+0x144>
    1578:	013484b3          	add	s1,s1,s3
    157c:	089bda63          	bge	s7,s1,1610 <run_dvd_game+0x204>
    1580:	413009b3          	neg	s3,s3
    1584:	00100793          	li	a5,1
    1588:	04400493          	li	s1,68
    158c:	01240433          	add	s0,s0,s2
    1590:	07700713          	li	a4,119
    1594:	08875863          	bge	a4,s0,1624 <run_dvd_game+0x218>
    1598:	41200933          	neg	s2,s2
    159c:	07800413          	li	s0,120
    15a0:	08078c63          	beqz	a5,1638 <run_dvd_game+0x22c>
    15a4:	001a8a93          	addi	s5,s5,1
    15a8:	015ca023          	sw	s5,0(s9)
    15ac:	00200793          	li	a5,2
    15b0:	00fb2023          	sw	a5,0(s6)
    15b4:	f3dff06f          	j	14f0 <run_dvd_game+0xe4>
    15b8:	000067b7          	lui	a5,0x6
    15bc:	ef47a783          	lw	a5,-268(a5) # 5ef4 <SNDGEN>
    15c0:	04812403          	lw	s0,72(sp)
    15c4:	04c12083          	lw	ra,76(sp)
    15c8:	04412483          	lw	s1,68(sp)
    15cc:	04012903          	lw	s2,64(sp)
    15d0:	03c12983          	lw	s3,60(sp)
    15d4:	03812a03          	lw	s4,56(sp)
    15d8:	03412a83          	lw	s5,52(sp)
    15dc:	03012b03          	lw	s6,48(sp)
    15e0:	02c12b83          	lw	s7,44(sp)
    15e4:	02812c03          	lw	s8,40(sp)
    15e8:	02412c83          	lw	s9,36(sp)
    15ec:	02012d03          	lw	s10,32(sp)
    15f0:	01c12d83          	lw	s11,28(sp)
    15f4:	00100713          	li	a4,1
    15f8:	00e7a023          	sw	a4,0(a5)
    15fc:	003d1537          	lui	a0,0x3d1
    1600:	90050513          	addi	a0,a0,-1792 # 3d0900 <__stacktop+0x3c0900>
    1604:	05010113          	addi	sp,sp,80
    1608:	fffff317          	auipc	t1,0xfffff
    160c:	a1430067          	jr	-1516(t1) # 1c <pause>
    1610:	f6904ee3          	bgtz	s1,158c <run_dvd_game+0x180>
    1614:	413009b3          	neg	s3,s3
    1618:	00000493          	li	s1,0
    161c:	00100793          	li	a5,1
    1620:	f6dff06f          	j	158c <run_dvd_game+0x180>
    1624:	00800713          	li	a4,8
    1628:	00874c63          	blt	a4,s0,1640 <run_dvd_game+0x234>
    162c:	41200933          	neg	s2,s2
    1630:	00070413          	mv	s0,a4
    1634:	f6dff06f          	j	15a0 <run_dvd_game+0x194>
    1638:	00300793          	li	a5,3
    163c:	f75ff06f          	j	15b0 <run_dvd_game+0x1a4>
    1640:	ea0788e3          	beqz	a5,14f0 <run_dvd_game+0xe4>
    1644:	018b2023          	sw	s8,0(s6)
    1648:	ea9ff06f          	j	14f0 <run_dvd_game+0xe4>

0000164c <main>:
    164c:	000027b7          	lui	a5,0x2
    1650:	fe010113          	addi	sp,sp,-32
    1654:	74078793          	addi	a5,a5,1856 # 2740 <display_putchar>
    1658:	00006737          	lui	a4,0x6
    165c:	44f72e23          	sw	a5,1116(a4) # 645c <f_putchar>
    1660:	00112e23          	sw	ra,28(sp)
    1664:	00812c23          	sw	s0,24(sp)
    1668:	00912a23          	sw	s1,20(sp)
    166c:	01212823          	sw	s2,16(sp)
    1670:	01312623          	sw	s3,12(sp)
    1674:	00001097          	auipc	ra,0x1
    1678:	f78080e7          	jalr	-136(ra) # 25ec <oled_init>
    167c:	00001097          	auipc	ra,0x1
    1680:	f7c080e7          	jalr	-132(ra) # 25f8 <oled_fullscreen>
    1684:	00000513          	li	a0,0
    1688:	00001097          	auipc	ra,0x1
    168c:	008080e7          	jalr	8(ra) # 2690 <oled_clear>
    1690:	fffff097          	auipc	ra,0xfffff
    1694:	004080e7          	jalr	4(ra) # 694 <clear_audio>
    1698:	000067b7          	lui	a5,0x6
    169c:	ef47a983          	lw	s3,-268(a5) # 5ef4 <SNDGEN>
    16a0:	00100493          	li	s1,1
    16a4:	00200413          	li	s0,2
    16a8:	00300913          	li	s2,3
    16ac:	00000097          	auipc	ra,0x0
    16b0:	afc080e7          	jalr	-1284(ra) # 11a8 <run_menu>
    16b4:	00051863          	bnez	a0,16c4 <main+0x78>
    16b8:	fffff097          	auipc	ra,0xfffff
    16bc:	02c080e7          	jalr	44(ra) # 6e4 <run_audio_player>
    16c0:	fedff06f          	j	16ac <main+0x60>
    16c4:	00951c63          	bne	a0,s1,16dc <main+0x90>
    16c8:	0007a537          	lui	a0,0x7a
    16cc:	12050513          	addi	a0,a0,288 # 7a120 <__stacktop+0x6a120>
    16d0:	00000097          	auipc	ra,0x0
    16d4:	d3c080e7          	jalr	-708(ra) # 140c <run_dvd_game>
    16d8:	fd5ff06f          	j	16ac <main+0x60>
    16dc:	00851863          	bne	a0,s0,16ec <main+0xa0>
    16e0:	00031537          	lui	a0,0x31
    16e4:	d4050513          	addi	a0,a0,-704 # 30d40 <__stacktop+0x20d40>
    16e8:	fe9ff06f          	j	16d0 <main+0x84>
    16ec:	fd2510e3          	bne	a0,s2,16ac <main+0x60>
    16f0:	007a1537          	lui	a0,0x7a1
    16f4:	0089a023          	sw	s0,0(s3)
    16f8:	20050513          	addi	a0,a0,512 # 7a1200 <__stacktop+0x791200>
    16fc:	fffff097          	auipc	ra,0xfffff
    1700:	920080e7          	jalr	-1760(ra) # 1c <pause>
    1704:	fa9ff06f          	j	16ac <main+0x60>

00001708 <sdcard_ponder>:
    1708:	fe010113          	addi	sp,sp,-32
    170c:	00112e23          	sw	ra,28(sp)
    1710:	00812c23          	sw	s0,24(sp)
    1714:	02010413          	addi	s0,sp,32
    1718:	fe042623          	sw	zero,-20(s0)
    171c:	fe042423          	sw	zero,-24(s0)
    1720:	0380006f          	j	1758 <sdcard_ponder+0x50>
    1724:	000067b7          	lui	a5,0x6
    1728:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    172c:	fec42703          	lw	a4,-20(s0)
    1730:	00676713          	ori	a4,a4,6
    1734:	00e7a023          	sw	a4,0(a5)
    1738:	00100713          	li	a4,1
    173c:	fec42783          	lw	a5,-20(s0)
    1740:	40f707b3          	sub	a5,a4,a5
    1744:	fef42623          	sw	a5,-20(s0)
    1748:	00000013          	nop
    174c:	fe842783          	lw	a5,-24(s0)
    1750:	00178793          	addi	a5,a5,1
    1754:	fef42423          	sw	a5,-24(s0)
    1758:	fe842703          	lw	a4,-24(s0)
    175c:	00f00793          	li	a5,15
    1760:	fce7d2e3          	bge	a5,a4,1724 <sdcard_ponder+0x1c>
    1764:	00000013          	nop
    1768:	00000013          	nop
    176c:	01c12083          	lw	ra,28(sp)
    1770:	01812403          	lw	s0,24(sp)
    1774:	02010113          	addi	sp,sp,32
    1778:	00008067          	ret

0000177c <sdcard_send>:
    177c:	fd010113          	addi	sp,sp,-48
    1780:	02112623          	sw	ra,44(sp)
    1784:	02812423          	sw	s0,40(sp)
    1788:	03010413          	addi	s0,sp,48
    178c:	fca42e23          	sw	a0,-36(s0)
    1790:	fe042623          	sw	zero,-20(s0)
    1794:	fe042423          	sw	zero,-24(s0)
    1798:	fdc42783          	lw	a5,-36(s0)
    179c:	fef42223          	sw	a5,-28(s0)
    17a0:	fe442783          	lw	a5,-28(s0)
    17a4:	4077d793          	srai	a5,a5,0x7
    17a8:	0017f793          	andi	a5,a5,1
    17ac:	fef42423          	sw	a5,-24(s0)
    17b0:	fec42783          	lw	a5,-20(s0)
    17b4:	fe442703          	lw	a4,-28(s0)
    17b8:	00f717b3          	sll	a5,a4,a5
    17bc:	fef42223          	sw	a5,-28(s0)
    17c0:	fe842783          	lw	a5,-24(s0)
    17c4:	00179693          	slli	a3,a5,0x1
    17c8:	000067b7          	lui	a5,0x6
    17cc:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    17d0:	fec42703          	lw	a4,-20(s0)
    17d4:	00e6e733          	or	a4,a3,a4
    17d8:	00e7a023          	sw	a4,0(a5)
    17dc:	00100713          	li	a4,1
    17e0:	fec42783          	lw	a5,-20(s0)
    17e4:	40f707b3          	sub	a5,a4,a5
    17e8:	fef42623          	sw	a5,-20(s0)
    17ec:	fe442783          	lw	a5,-28(s0)
    17f0:	4077d793          	srai	a5,a5,0x7
    17f4:	0017f793          	andi	a5,a5,1
    17f8:	fef42423          	sw	a5,-24(s0)
    17fc:	fec42783          	lw	a5,-20(s0)
    1800:	fe442703          	lw	a4,-28(s0)
    1804:	00f717b3          	sll	a5,a4,a5
    1808:	fef42223          	sw	a5,-28(s0)
    180c:	fe842783          	lw	a5,-24(s0)
    1810:	00179693          	slli	a3,a5,0x1
    1814:	000067b7          	lui	a5,0x6
    1818:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    181c:	fec42703          	lw	a4,-20(s0)
    1820:	00e6e733          	or	a4,a3,a4
    1824:	00e7a023          	sw	a4,0(a5)
    1828:	00100713          	li	a4,1
    182c:	fec42783          	lw	a5,-20(s0)
    1830:	40f707b3          	sub	a5,a4,a5
    1834:	fef42623          	sw	a5,-20(s0)
    1838:	fe442783          	lw	a5,-28(s0)
    183c:	4077d793          	srai	a5,a5,0x7
    1840:	0017f793          	andi	a5,a5,1
    1844:	fef42423          	sw	a5,-24(s0)
    1848:	fec42783          	lw	a5,-20(s0)
    184c:	fe442703          	lw	a4,-28(s0)
    1850:	00f717b3          	sll	a5,a4,a5
    1854:	fef42223          	sw	a5,-28(s0)
    1858:	fe842783          	lw	a5,-24(s0)
    185c:	00179693          	slli	a3,a5,0x1
    1860:	000067b7          	lui	a5,0x6
    1864:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1868:	fec42703          	lw	a4,-20(s0)
    186c:	00e6e733          	or	a4,a3,a4
    1870:	00e7a023          	sw	a4,0(a5)
    1874:	00100713          	li	a4,1
    1878:	fec42783          	lw	a5,-20(s0)
    187c:	40f707b3          	sub	a5,a4,a5
    1880:	fef42623          	sw	a5,-20(s0)
    1884:	fe442783          	lw	a5,-28(s0)
    1888:	4077d793          	srai	a5,a5,0x7
    188c:	0017f793          	andi	a5,a5,1
    1890:	fef42423          	sw	a5,-24(s0)
    1894:	fec42783          	lw	a5,-20(s0)
    1898:	fe442703          	lw	a4,-28(s0)
    189c:	00f717b3          	sll	a5,a4,a5
    18a0:	fef42223          	sw	a5,-28(s0)
    18a4:	fe842783          	lw	a5,-24(s0)
    18a8:	00179693          	slli	a3,a5,0x1
    18ac:	000067b7          	lui	a5,0x6
    18b0:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    18b4:	fec42703          	lw	a4,-20(s0)
    18b8:	00e6e733          	or	a4,a3,a4
    18bc:	00e7a023          	sw	a4,0(a5)
    18c0:	00100713          	li	a4,1
    18c4:	fec42783          	lw	a5,-20(s0)
    18c8:	40f707b3          	sub	a5,a4,a5
    18cc:	fef42623          	sw	a5,-20(s0)
    18d0:	fe442783          	lw	a5,-28(s0)
    18d4:	4077d793          	srai	a5,a5,0x7
    18d8:	0017f793          	andi	a5,a5,1
    18dc:	fef42423          	sw	a5,-24(s0)
    18e0:	fec42783          	lw	a5,-20(s0)
    18e4:	fe442703          	lw	a4,-28(s0)
    18e8:	00f717b3          	sll	a5,a4,a5
    18ec:	fef42223          	sw	a5,-28(s0)
    18f0:	fe842783          	lw	a5,-24(s0)
    18f4:	00179693          	slli	a3,a5,0x1
    18f8:	000067b7          	lui	a5,0x6
    18fc:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1900:	fec42703          	lw	a4,-20(s0)
    1904:	00e6e733          	or	a4,a3,a4
    1908:	00e7a023          	sw	a4,0(a5)
    190c:	00100713          	li	a4,1
    1910:	fec42783          	lw	a5,-20(s0)
    1914:	40f707b3          	sub	a5,a4,a5
    1918:	fef42623          	sw	a5,-20(s0)
    191c:	fe442783          	lw	a5,-28(s0)
    1920:	4077d793          	srai	a5,a5,0x7
    1924:	0017f793          	andi	a5,a5,1
    1928:	fef42423          	sw	a5,-24(s0)
    192c:	fec42783          	lw	a5,-20(s0)
    1930:	fe442703          	lw	a4,-28(s0)
    1934:	00f717b3          	sll	a5,a4,a5
    1938:	fef42223          	sw	a5,-28(s0)
    193c:	fe842783          	lw	a5,-24(s0)
    1940:	00179693          	slli	a3,a5,0x1
    1944:	000067b7          	lui	a5,0x6
    1948:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    194c:	fec42703          	lw	a4,-20(s0)
    1950:	00e6e733          	or	a4,a3,a4
    1954:	00e7a023          	sw	a4,0(a5)
    1958:	00100713          	li	a4,1
    195c:	fec42783          	lw	a5,-20(s0)
    1960:	40f707b3          	sub	a5,a4,a5
    1964:	fef42623          	sw	a5,-20(s0)
    1968:	fe442783          	lw	a5,-28(s0)
    196c:	4077d793          	srai	a5,a5,0x7
    1970:	0017f793          	andi	a5,a5,1
    1974:	fef42423          	sw	a5,-24(s0)
    1978:	fec42783          	lw	a5,-20(s0)
    197c:	fe442703          	lw	a4,-28(s0)
    1980:	00f717b3          	sll	a5,a4,a5
    1984:	fef42223          	sw	a5,-28(s0)
    1988:	fe842783          	lw	a5,-24(s0)
    198c:	00179693          	slli	a3,a5,0x1
    1990:	000067b7          	lui	a5,0x6
    1994:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1998:	fec42703          	lw	a4,-20(s0)
    199c:	00e6e733          	or	a4,a3,a4
    19a0:	00e7a023          	sw	a4,0(a5)
    19a4:	00100713          	li	a4,1
    19a8:	fec42783          	lw	a5,-20(s0)
    19ac:	40f707b3          	sub	a5,a4,a5
    19b0:	fef42623          	sw	a5,-20(s0)
    19b4:	fe442783          	lw	a5,-28(s0)
    19b8:	4077d793          	srai	a5,a5,0x7
    19bc:	0017f793          	andi	a5,a5,1
    19c0:	fef42423          	sw	a5,-24(s0)
    19c4:	fec42783          	lw	a5,-20(s0)
    19c8:	fe442703          	lw	a4,-28(s0)
    19cc:	00f717b3          	sll	a5,a4,a5
    19d0:	fef42223          	sw	a5,-28(s0)
    19d4:	fe842783          	lw	a5,-24(s0)
    19d8:	00179693          	slli	a3,a5,0x1
    19dc:	000067b7          	lui	a5,0x6
    19e0:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    19e4:	fec42703          	lw	a4,-20(s0)
    19e8:	00e6e733          	or	a4,a3,a4
    19ec:	00e7a023          	sw	a4,0(a5)
    19f0:	00100713          	li	a4,1
    19f4:	fec42783          	lw	a5,-20(s0)
    19f8:	40f707b3          	sub	a5,a4,a5
    19fc:	fef42623          	sw	a5,-20(s0)
    1a00:	fe442783          	lw	a5,-28(s0)
    1a04:	4077d793          	srai	a5,a5,0x7
    1a08:	0017f793          	andi	a5,a5,1
    1a0c:	fef42423          	sw	a5,-24(s0)
    1a10:	fec42783          	lw	a5,-20(s0)
    1a14:	fe442703          	lw	a4,-28(s0)
    1a18:	00f717b3          	sll	a5,a4,a5
    1a1c:	fef42223          	sw	a5,-28(s0)
    1a20:	fe842783          	lw	a5,-24(s0)
    1a24:	00179693          	slli	a3,a5,0x1
    1a28:	000067b7          	lui	a5,0x6
    1a2c:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1a30:	fec42703          	lw	a4,-20(s0)
    1a34:	00e6e733          	or	a4,a3,a4
    1a38:	00e7a023          	sw	a4,0(a5)
    1a3c:	00100713          	li	a4,1
    1a40:	fec42783          	lw	a5,-20(s0)
    1a44:	40f707b3          	sub	a5,a4,a5
    1a48:	fef42623          	sw	a5,-20(s0)
    1a4c:	fe442783          	lw	a5,-28(s0)
    1a50:	4077d793          	srai	a5,a5,0x7
    1a54:	0017f793          	andi	a5,a5,1
    1a58:	fef42423          	sw	a5,-24(s0)
    1a5c:	fec42783          	lw	a5,-20(s0)
    1a60:	fe442703          	lw	a4,-28(s0)
    1a64:	00f717b3          	sll	a5,a4,a5
    1a68:	fef42223          	sw	a5,-28(s0)
    1a6c:	fe842783          	lw	a5,-24(s0)
    1a70:	00179693          	slli	a3,a5,0x1
    1a74:	000067b7          	lui	a5,0x6
    1a78:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1a7c:	fec42703          	lw	a4,-20(s0)
    1a80:	00e6e733          	or	a4,a3,a4
    1a84:	00e7a023          	sw	a4,0(a5)
    1a88:	00100713          	li	a4,1
    1a8c:	fec42783          	lw	a5,-20(s0)
    1a90:	40f707b3          	sub	a5,a4,a5
    1a94:	fef42623          	sw	a5,-20(s0)
    1a98:	fe442783          	lw	a5,-28(s0)
    1a9c:	4077d793          	srai	a5,a5,0x7
    1aa0:	0017f793          	andi	a5,a5,1
    1aa4:	fef42423          	sw	a5,-24(s0)
    1aa8:	fec42783          	lw	a5,-20(s0)
    1aac:	fe442703          	lw	a4,-28(s0)
    1ab0:	00f717b3          	sll	a5,a4,a5
    1ab4:	fef42223          	sw	a5,-28(s0)
    1ab8:	fe842783          	lw	a5,-24(s0)
    1abc:	00179693          	slli	a3,a5,0x1
    1ac0:	000067b7          	lui	a5,0x6
    1ac4:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1ac8:	fec42703          	lw	a4,-20(s0)
    1acc:	00e6e733          	or	a4,a3,a4
    1ad0:	00e7a023          	sw	a4,0(a5)
    1ad4:	00100713          	li	a4,1
    1ad8:	fec42783          	lw	a5,-20(s0)
    1adc:	40f707b3          	sub	a5,a4,a5
    1ae0:	fef42623          	sw	a5,-20(s0)
    1ae4:	fe442783          	lw	a5,-28(s0)
    1ae8:	4077d793          	srai	a5,a5,0x7
    1aec:	0017f793          	andi	a5,a5,1
    1af0:	fef42423          	sw	a5,-24(s0)
    1af4:	fec42783          	lw	a5,-20(s0)
    1af8:	fe442703          	lw	a4,-28(s0)
    1afc:	00f717b3          	sll	a5,a4,a5
    1b00:	fef42223          	sw	a5,-28(s0)
    1b04:	fe842783          	lw	a5,-24(s0)
    1b08:	00179693          	slli	a3,a5,0x1
    1b0c:	000067b7          	lui	a5,0x6
    1b10:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1b14:	fec42703          	lw	a4,-20(s0)
    1b18:	00e6e733          	or	a4,a3,a4
    1b1c:	00e7a023          	sw	a4,0(a5)
    1b20:	00100713          	li	a4,1
    1b24:	fec42783          	lw	a5,-20(s0)
    1b28:	40f707b3          	sub	a5,a4,a5
    1b2c:	fef42623          	sw	a5,-20(s0)
    1b30:	fe442783          	lw	a5,-28(s0)
    1b34:	4077d793          	srai	a5,a5,0x7
    1b38:	0017f793          	andi	a5,a5,1
    1b3c:	fef42423          	sw	a5,-24(s0)
    1b40:	fec42783          	lw	a5,-20(s0)
    1b44:	fe442703          	lw	a4,-28(s0)
    1b48:	00f717b3          	sll	a5,a4,a5
    1b4c:	fef42223          	sw	a5,-28(s0)
    1b50:	fe842783          	lw	a5,-24(s0)
    1b54:	00179693          	slli	a3,a5,0x1
    1b58:	000067b7          	lui	a5,0x6
    1b5c:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1b60:	fec42703          	lw	a4,-20(s0)
    1b64:	00e6e733          	or	a4,a3,a4
    1b68:	00e7a023          	sw	a4,0(a5)
    1b6c:	00100713          	li	a4,1
    1b70:	fec42783          	lw	a5,-20(s0)
    1b74:	40f707b3          	sub	a5,a4,a5
    1b78:	fef42623          	sw	a5,-20(s0)
    1b7c:	fe442783          	lw	a5,-28(s0)
    1b80:	4077d793          	srai	a5,a5,0x7
    1b84:	0017f793          	andi	a5,a5,1
    1b88:	fef42423          	sw	a5,-24(s0)
    1b8c:	fec42783          	lw	a5,-20(s0)
    1b90:	fe442703          	lw	a4,-28(s0)
    1b94:	00f717b3          	sll	a5,a4,a5
    1b98:	fef42223          	sw	a5,-28(s0)
    1b9c:	fe842783          	lw	a5,-24(s0)
    1ba0:	00179693          	slli	a3,a5,0x1
    1ba4:	000067b7          	lui	a5,0x6
    1ba8:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1bac:	fec42703          	lw	a4,-20(s0)
    1bb0:	00e6e733          	or	a4,a3,a4
    1bb4:	00e7a023          	sw	a4,0(a5)
    1bb8:	00100713          	li	a4,1
    1bbc:	fec42783          	lw	a5,-20(s0)
    1bc0:	40f707b3          	sub	a5,a4,a5
    1bc4:	fef42623          	sw	a5,-20(s0)
    1bc8:	fe442783          	lw	a5,-28(s0)
    1bcc:	4077d793          	srai	a5,a5,0x7
    1bd0:	0017f793          	andi	a5,a5,1
    1bd4:	fef42423          	sw	a5,-24(s0)
    1bd8:	fec42783          	lw	a5,-20(s0)
    1bdc:	fe442703          	lw	a4,-28(s0)
    1be0:	00f717b3          	sll	a5,a4,a5
    1be4:	fef42223          	sw	a5,-28(s0)
    1be8:	fe842783          	lw	a5,-24(s0)
    1bec:	00179693          	slli	a3,a5,0x1
    1bf0:	000067b7          	lui	a5,0x6
    1bf4:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1bf8:	fec42703          	lw	a4,-20(s0)
    1bfc:	00e6e733          	or	a4,a3,a4
    1c00:	00e7a023          	sw	a4,0(a5)
    1c04:	00100713          	li	a4,1
    1c08:	fec42783          	lw	a5,-20(s0)
    1c0c:	40f707b3          	sub	a5,a4,a5
    1c10:	fef42623          	sw	a5,-20(s0)
    1c14:	fe442783          	lw	a5,-28(s0)
    1c18:	4077d793          	srai	a5,a5,0x7
    1c1c:	0017f793          	andi	a5,a5,1
    1c20:	fef42423          	sw	a5,-24(s0)
    1c24:	fec42783          	lw	a5,-20(s0)
    1c28:	fe442703          	lw	a4,-28(s0)
    1c2c:	00f717b3          	sll	a5,a4,a5
    1c30:	fef42223          	sw	a5,-28(s0)
    1c34:	fe842783          	lw	a5,-24(s0)
    1c38:	00179693          	slli	a3,a5,0x1
    1c3c:	000067b7          	lui	a5,0x6
    1c40:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1c44:	fec42703          	lw	a4,-20(s0)
    1c48:	00e6e733          	or	a4,a3,a4
    1c4c:	00e7a023          	sw	a4,0(a5)
    1c50:	00100713          	li	a4,1
    1c54:	fec42783          	lw	a5,-20(s0)
    1c58:	40f707b3          	sub	a5,a4,a5
    1c5c:	fef42623          	sw	a5,-20(s0)
    1c60:	000067b7          	lui	a5,0x6
    1c64:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1c68:	00200713          	li	a4,2
    1c6c:	00e7a023          	sw	a4,0(a5)
    1c70:	000067b7          	lui	a5,0x6
    1c74:	44c7a783          	lw	a5,1100(a5) # 644c <sdcard_while_loading_callback>
    1c78:	000780e7          	jalr	a5
    1c7c:	00000013          	nop
    1c80:	02c12083          	lw	ra,44(sp)
    1c84:	02812403          	lw	s0,40(sp)
    1c88:	03010113          	addi	sp,sp,48
    1c8c:	00008067          	ret

00001c90 <sdcard_read>:
    1c90:	fc010113          	addi	sp,sp,-64
    1c94:	02112e23          	sw	ra,60(sp)
    1c98:	02812c23          	sw	s0,56(sp)
    1c9c:	04010413          	addi	s0,sp,64
    1ca0:	00050793          	mv	a5,a0
    1ca4:	00058713          	mv	a4,a1
    1ca8:	fcf407a3          	sb	a5,-49(s0)
    1cac:	00070793          	mv	a5,a4
    1cb0:	fcf40723          	sb	a5,-50(s0)
    1cb4:	fce44783          	lbu	a5,-50(s0)
    1cb8:	fef42223          	sw	a5,-28(s0)
    1cbc:	fcf44783          	lbu	a5,-49(s0)
    1cc0:	fef42023          	sw	a5,-32(s0)
    1cc4:	fe042623          	sw	zero,-20(s0)
    1cc8:	0ff00793          	li	a5,255
    1ccc:	fef42423          	sw	a5,-24(s0)
    1cd0:	0600006f          	j	1d30 <sdcard_read+0xa0>
    1cd4:	000067b7          	lui	a5,0x6
    1cd8:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1cdc:	00300713          	li	a4,3
    1ce0:	00e7a023          	sw	a4,0(a5)
    1ce4:	fec42783          	lw	a5,-20(s0)
    1ce8:	00178793          	addi	a5,a5,1
    1cec:	fef42623          	sw	a5,-20(s0)
    1cf0:	000067b7          	lui	a5,0x6
    1cf4:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1cf8:	00200713          	li	a4,2
    1cfc:	00e7a023          	sw	a4,0(a5)
    1d00:	000067b7          	lui	a5,0x6
    1d04:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    1d08:	0007a783          	lw	a5,0(a5)
    1d0c:	fcf42e23          	sw	a5,-36(s0)
    1d10:	fe842783          	lw	a5,-24(s0)
    1d14:	00179793          	slli	a5,a5,0x1
    1d18:	fdc42703          	lw	a4,-36(s0)
    1d1c:	00f767b3          	or	a5,a4,a5
    1d20:	fef42423          	sw	a5,-24(s0)
    1d24:	000067b7          	lui	a5,0x6
    1d28:	44c7a783          	lw	a5,1100(a5) # 644c <sdcard_while_loading_callback>
    1d2c:	000780e7          	jalr	a5
    1d30:	fe442783          	lw	a5,-28(s0)
    1d34:	00078e63          	beqz	a5,1d50 <sdcard_read+0xc0>
    1d38:	fe042783          	lw	a5,-32(s0)
    1d3c:	fff78793          	addi	a5,a5,-1
    1d40:	fe842703          	lw	a4,-24(s0)
    1d44:	40f757b3          	sra	a5,a4,a5
    1d48:	0017f793          	andi	a5,a5,1
    1d4c:	f80794e3          	bnez	a5,1cd4 <sdcard_read+0x44>
    1d50:	fe442783          	lw	a5,-28(s0)
    1d54:	00079863          	bnez	a5,1d64 <sdcard_read+0xd4>
    1d58:	fec42703          	lw	a4,-20(s0)
    1d5c:	fe042783          	lw	a5,-32(s0)
    1d60:	f6f74ae3          	blt	a4,a5,1cd4 <sdcard_read+0x44>
    1d64:	fe842783          	lw	a5,-24(s0)
    1d68:	0ff7f793          	zext.b	a5,a5
    1d6c:	00078513          	mv	a0,a5
    1d70:	03c12083          	lw	ra,60(sp)
    1d74:	03812403          	lw	s0,56(sp)
    1d78:	04010113          	addi	sp,sp,64
    1d7c:	00008067          	ret

00001d80 <sdcard_get>:
    1d80:	fd010113          	addi	sp,sp,-48
    1d84:	02112623          	sw	ra,44(sp)
    1d88:	02812423          	sw	s0,40(sp)
    1d8c:	03010413          	addi	s0,sp,48
    1d90:	00050793          	mv	a5,a0
    1d94:	00058713          	mv	a4,a1
    1d98:	fcf40fa3          	sb	a5,-33(s0)
    1d9c:	00070793          	mv	a5,a4
    1da0:	fcf40f23          	sb	a5,-34(s0)
    1da4:	00000097          	auipc	ra,0x0
    1da8:	4e4080e7          	jalr	1252(ra) # 2288 <sdcard_select>
    1dac:	fde44703          	lbu	a4,-34(s0)
    1db0:	fdf44783          	lbu	a5,-33(s0)
    1db4:	00070593          	mv	a1,a4
    1db8:	00078513          	mv	a0,a5
    1dbc:	00000097          	auipc	ra,0x0
    1dc0:	ed4080e7          	jalr	-300(ra) # 1c90 <sdcard_read>
    1dc4:	00050793          	mv	a5,a0
    1dc8:	fef407a3          	sb	a5,-17(s0)
    1dcc:	00100793          	li	a5,1
    1dd0:	fef42423          	sw	a5,-24(s0)
    1dd4:	0280006f          	j	1dfc <sdcard_get+0x7c>
    1dd8:	00000593          	li	a1,0
    1ddc:	00800513          	li	a0,8
    1de0:	00000097          	auipc	ra,0x0
    1de4:	eb0080e7          	jalr	-336(ra) # 1c90 <sdcard_read>
    1de8:	00050793          	mv	a5,a0
    1dec:	fef407a3          	sb	a5,-17(s0)
    1df0:	fe842783          	lw	a5,-24(s0)
    1df4:	00178793          	addi	a5,a5,1
    1df8:	fef42423          	sw	a5,-24(s0)
    1dfc:	fdf44783          	lbu	a5,-33(s0)
    1e00:	0037d793          	srli	a5,a5,0x3
    1e04:	0ff7f793          	zext.b	a5,a5
    1e08:	00078713          	mv	a4,a5
    1e0c:	fe842783          	lw	a5,-24(s0)
    1e10:	fce7c4e3          	blt	a5,a4,1dd8 <sdcard_get+0x58>
    1e14:	00000097          	auipc	ra,0x0
    1e18:	488080e7          	jalr	1160(ra) # 229c <sdcard_unselect>
    1e1c:	fef44783          	lbu	a5,-17(s0)
    1e20:	00078513          	mv	a0,a5
    1e24:	02c12083          	lw	ra,44(sp)
    1e28:	02812403          	lw	s0,40(sp)
    1e2c:	03010113          	addi	sp,sp,48
    1e30:	00008067          	ret

00001e34 <sdcard_cmd>:
    1e34:	fd010113          	addi	sp,sp,-48
    1e38:	02112623          	sw	ra,44(sp)
    1e3c:	02812423          	sw	s0,40(sp)
    1e40:	03010413          	addi	s0,sp,48
    1e44:	fca42e23          	sw	a0,-36(s0)
    1e48:	00000097          	auipc	ra,0x0
    1e4c:	440080e7          	jalr	1088(ra) # 2288 <sdcard_select>
    1e50:	fe042623          	sw	zero,-20(s0)
    1e54:	02c0006f          	j	1e80 <sdcard_cmd+0x4c>
    1e58:	fec42783          	lw	a5,-20(s0)
    1e5c:	fdc42703          	lw	a4,-36(s0)
    1e60:	00f707b3          	add	a5,a4,a5
    1e64:	0007c783          	lbu	a5,0(a5)
    1e68:	00078513          	mv	a0,a5
    1e6c:	00000097          	auipc	ra,0x0
    1e70:	910080e7          	jalr	-1776(ra) # 177c <sdcard_send>
    1e74:	fec42783          	lw	a5,-20(s0)
    1e78:	00178793          	addi	a5,a5,1
    1e7c:	fef42623          	sw	a5,-20(s0)
    1e80:	fec42703          	lw	a4,-20(s0)
    1e84:	00500793          	li	a5,5
    1e88:	fce7d8e3          	bge	a5,a4,1e58 <sdcard_cmd+0x24>
    1e8c:	00000097          	auipc	ra,0x0
    1e90:	410080e7          	jalr	1040(ra) # 229c <sdcard_unselect>
    1e94:	00000013          	nop
    1e98:	02c12083          	lw	ra,44(sp)
    1e9c:	02812403          	lw	s0,40(sp)
    1ea0:	03010113          	addi	sp,sp,48
    1ea4:	00008067          	ret

00001ea8 <sdcard_start_sector>:
    1ea8:	fe010113          	addi	sp,sp,-32
    1eac:	00112e23          	sw	ra,28(sp)
    1eb0:	00812c23          	sw	s0,24(sp)
    1eb4:	02010413          	addi	s0,sp,32
    1eb8:	fea42623          	sw	a0,-20(s0)
    1ebc:	00000097          	auipc	ra,0x0
    1ec0:	3cc080e7          	jalr	972(ra) # 2288 <sdcard_select>
    1ec4:	05100793          	li	a5,81
    1ec8:	00078513          	mv	a0,a5
    1ecc:	00000097          	auipc	ra,0x0
    1ed0:	8b0080e7          	jalr	-1872(ra) # 177c <sdcard_send>
    1ed4:	fec42783          	lw	a5,-20(s0)
    1ed8:	0187d793          	srli	a5,a5,0x18
    1edc:	00078513          	mv	a0,a5
    1ee0:	00000097          	auipc	ra,0x0
    1ee4:	89c080e7          	jalr	-1892(ra) # 177c <sdcard_send>
    1ee8:	fec42783          	lw	a5,-20(s0)
    1eec:	4107d793          	srai	a5,a5,0x10
    1ef0:	0ff7f793          	zext.b	a5,a5
    1ef4:	00078513          	mv	a0,a5
    1ef8:	00000097          	auipc	ra,0x0
    1efc:	884080e7          	jalr	-1916(ra) # 177c <sdcard_send>
    1f00:	fec42783          	lw	a5,-20(s0)
    1f04:	4087d793          	srai	a5,a5,0x8
    1f08:	0ff7f793          	zext.b	a5,a5
    1f0c:	00078513          	mv	a0,a5
    1f10:	00000097          	auipc	ra,0x0
    1f14:	86c080e7          	jalr	-1940(ra) # 177c <sdcard_send>
    1f18:	fec42783          	lw	a5,-20(s0)
    1f1c:	0ff7f793          	zext.b	a5,a5
    1f20:	00078513          	mv	a0,a5
    1f24:	00000097          	auipc	ra,0x0
    1f28:	858080e7          	jalr	-1960(ra) # 177c <sdcard_send>
    1f2c:	05500793          	li	a5,85
    1f30:	00078513          	mv	a0,a5
    1f34:	00000097          	auipc	ra,0x0
    1f38:	848080e7          	jalr	-1976(ra) # 177c <sdcard_send>
    1f3c:	00000097          	auipc	ra,0x0
    1f40:	360080e7          	jalr	864(ra) # 229c <sdcard_unselect>
    1f44:	fffff097          	auipc	ra,0xfffff
    1f48:	7c4080e7          	jalr	1988(ra) # 1708 <sdcard_ponder>
    1f4c:	00100593          	li	a1,1
    1f50:	00800513          	li	a0,8
    1f54:	00000097          	auipc	ra,0x0
    1f58:	e2c080e7          	jalr	-468(ra) # 1d80 <sdcard_get>
    1f5c:	00050793          	mv	a5,a0
    1f60:	00078513          	mv	a0,a5
    1f64:	01c12083          	lw	ra,28(sp)
    1f68:	01812403          	lw	s0,24(sp)
    1f6c:	02010113          	addi	sp,sp,32
    1f70:	00008067          	ret

00001f74 <sdcard_read_sector>:
    1f74:	fd010113          	addi	sp,sp,-48
    1f78:	02112623          	sw	ra,44(sp)
    1f7c:	02812423          	sw	s0,40(sp)
    1f80:	03010413          	addi	s0,sp,48
    1f84:	fca42e23          	sw	a0,-36(s0)
    1f88:	fcb42c23          	sw	a1,-40(s0)
    1f8c:	fdc42503          	lw	a0,-36(s0)
    1f90:	00000097          	auipc	ra,0x0
    1f94:	f18080e7          	jalr	-232(ra) # 1ea8 <sdcard_start_sector>
    1f98:	00050793          	mv	a5,a0
    1f9c:	fef405a3          	sb	a5,-21(s0)
    1fa0:	feb44783          	lbu	a5,-21(s0)
    1fa4:	00078663          	beqz	a5,1fb0 <sdcard_read_sector+0x3c>
    1fa8:	fd842783          	lw	a5,-40(s0)
    1fac:	08c0006f          	j	2038 <sdcard_read_sector+0xc4>
    1fb0:	00100593          	li	a1,1
    1fb4:	00100513          	li	a0,1
    1fb8:	00000097          	auipc	ra,0x0
    1fbc:	dc8080e7          	jalr	-568(ra) # 1d80 <sdcard_get>
    1fc0:	fe042623          	sw	zero,-20(s0)
    1fc4:	03c0006f          	j	2000 <sdcard_read_sector+0x8c>
    1fc8:	00000593          	li	a1,0
    1fcc:	00800513          	li	a0,8
    1fd0:	00000097          	auipc	ra,0x0
    1fd4:	db0080e7          	jalr	-592(ra) # 1d80 <sdcard_get>
    1fd8:	00050793          	mv	a5,a0
    1fdc:	fef401a3          	sb	a5,-29(s0)
    1fe0:	fd842783          	lw	a5,-40(s0)
    1fe4:	00178713          	addi	a4,a5,1
    1fe8:	fce42c23          	sw	a4,-40(s0)
    1fec:	fe344703          	lbu	a4,-29(s0)
    1ff0:	00e78023          	sb	a4,0(a5)
    1ff4:	fec42783          	lw	a5,-20(s0)
    1ff8:	00178793          	addi	a5,a5,1
    1ffc:	fef42623          	sw	a5,-20(s0)
    2000:	fec42703          	lw	a4,-20(s0)
    2004:	1ff00793          	li	a5,511
    2008:	fce7d0e3          	bge	a5,a4,1fc8 <sdcard_read_sector+0x54>
    200c:	00000593          	li	a1,0
    2010:	01000513          	li	a0,16
    2014:	00000097          	auipc	ra,0x0
    2018:	d6c080e7          	jalr	-660(ra) # 1d80 <sdcard_get>
    201c:	00050793          	mv	a5,a0
    2020:	fef42223          	sw	a5,-28(s0)
    2024:	00000097          	auipc	ra,0x0
    2028:	278080e7          	jalr	632(ra) # 229c <sdcard_unselect>
    202c:	fffff097          	auipc	ra,0xfffff
    2030:	6dc080e7          	jalr	1756(ra) # 1708 <sdcard_ponder>
    2034:	fd842783          	lw	a5,-40(s0)
    2038:	00078513          	mv	a0,a5
    203c:	02c12083          	lw	ra,44(sp)
    2040:	02812403          	lw	s0,40(sp)
    2044:	03010113          	addi	sp,sp,48
    2048:	00008067          	ret

0000204c <sdcard_preinit>:
    204c:	fe010113          	addi	sp,sp,-32
    2050:	00112e23          	sw	ra,28(sp)
    2054:	00812c23          	sw	s0,24(sp)
    2058:	02010413          	addi	s0,sp,32
    205c:	000067b7          	lui	a5,0x6
    2060:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    2064:	00600713          	li	a4,6
    2068:	00e7a023          	sw	a4,0(a5)
    206c:	013137b7          	lui	a5,0x1313
    2070:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    2074:	00000097          	auipc	ra,0x0
    2078:	1fc080e7          	jalr	508(ra) # 2270 <pause>
    207c:	fe042623          	sw	zero,-20(s0)
    2080:	fe042423          	sw	zero,-24(s0)
    2084:	0340006f          	j	20b8 <sdcard_preinit+0x6c>
    2088:	000067b7          	lui	a5,0x6
    208c:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    2090:	fec42703          	lw	a4,-20(s0)
    2094:	00676713          	ori	a4,a4,6
    2098:	00e7a023          	sw	a4,0(a5)
    209c:	00100713          	li	a4,1
    20a0:	fec42783          	lw	a5,-20(s0)
    20a4:	40f707b3          	sub	a5,a4,a5
    20a8:	fef42623          	sw	a5,-20(s0)
    20ac:	fe842783          	lw	a5,-24(s0)
    20b0:	00178793          	addi	a5,a5,1
    20b4:	fef42423          	sw	a5,-24(s0)
    20b8:	fe842703          	lw	a4,-24(s0)
    20bc:	09f00793          	li	a5,159
    20c0:	fce7d4e3          	bge	a5,a4,2088 <sdcard_preinit+0x3c>
    20c4:	000067b7          	lui	a5,0x6
    20c8:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    20cc:	00600713          	li	a4,6
    20d0:	00e7a023          	sw	a4,0(a5)
    20d4:	00000013          	nop
    20d8:	01c12083          	lw	ra,28(sp)
    20dc:	01812403          	lw	s0,24(sp)
    20e0:	02010113          	addi	sp,sp,32
    20e4:	00008067          	ret

000020e8 <sdcard_init>:
    20e8:	fe010113          	addi	sp,sp,-32
    20ec:	00112e23          	sw	ra,28(sp)
    20f0:	00812c23          	sw	s0,24(sp)
    20f4:	02010413          	addi	s0,sp,32
    20f8:	000067b7          	lui	a5,0x6
    20fc:	00002737          	lui	a4,0x2
    2100:	28470713          	addi	a4,a4,644 # 2284 <sdcard_idle>
    2104:	44e7a623          	sw	a4,1100(a5) # 644c <sdcard_while_loading_callback>
    2108:	00000097          	auipc	ra,0x0
    210c:	f44080e7          	jalr	-188(ra) # 204c <sdcard_preinit>
    2110:	000067b7          	lui	a5,0x6
    2114:	ee078513          	addi	a0,a5,-288 # 5ee0 <cmd0>
    2118:	00000097          	auipc	ra,0x0
    211c:	d1c080e7          	jalr	-740(ra) # 1e34 <sdcard_cmd>
    2120:	00100593          	li	a1,1
    2124:	00800513          	li	a0,8
    2128:	00000097          	auipc	ra,0x0
    212c:	c58080e7          	jalr	-936(ra) # 1d80 <sdcard_get>
    2130:	00050793          	mv	a5,a0
    2134:	fef407a3          	sb	a5,-17(s0)
    2138:	fffff097          	auipc	ra,0xfffff
    213c:	5d0080e7          	jalr	1488(ra) # 1708 <sdcard_ponder>
    2140:	fef44703          	lbu	a4,-17(s0)
    2144:	0ff00793          	li	a5,255
    2148:	00f71c63          	bne	a4,a5,2160 <sdcard_init+0x78>
    214c:	013137b7          	lui	a5,0x1313
    2150:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    2154:	00000097          	auipc	ra,0x0
    2158:	11c080e7          	jalr	284(ra) # 2270 <pause>
    215c:	fadff06f          	j	2108 <sdcard_init+0x20>
    2160:	00000013          	nop
    2164:	000067b7          	lui	a5,0x6
    2168:	ed878513          	addi	a0,a5,-296 # 5ed8 <cmd8>
    216c:	00000097          	auipc	ra,0x0
    2170:	cc8080e7          	jalr	-824(ra) # 1e34 <sdcard_cmd>
    2174:	00100593          	li	a1,1
    2178:	02800513          	li	a0,40
    217c:	00000097          	auipc	ra,0x0
    2180:	c04080e7          	jalr	-1020(ra) # 1d80 <sdcard_get>
    2184:	00050793          	mv	a5,a0
    2188:	fef407a3          	sb	a5,-17(s0)
    218c:	fffff097          	auipc	ra,0xfffff
    2190:	57c080e7          	jalr	1404(ra) # 1708 <sdcard_ponder>
    2194:	000067b7          	lui	a5,0x6
    2198:	ed078513          	addi	a0,a5,-304 # 5ed0 <cmd55>
    219c:	00000097          	auipc	ra,0x0
    21a0:	c98080e7          	jalr	-872(ra) # 1e34 <sdcard_cmd>
    21a4:	00100593          	li	a1,1
    21a8:	00800513          	li	a0,8
    21ac:	00000097          	auipc	ra,0x0
    21b0:	bd4080e7          	jalr	-1068(ra) # 1d80 <sdcard_get>
    21b4:	00050793          	mv	a5,a0
    21b8:	fef407a3          	sb	a5,-17(s0)
    21bc:	fffff097          	auipc	ra,0xfffff
    21c0:	54c080e7          	jalr	1356(ra) # 1708 <sdcard_ponder>
    21c4:	000067b7          	lui	a5,0x6
    21c8:	ec878513          	addi	a0,a5,-312 # 5ec8 <acmd41>
    21cc:	00000097          	auipc	ra,0x0
    21d0:	c68080e7          	jalr	-920(ra) # 1e34 <sdcard_cmd>
    21d4:	00100593          	li	a1,1
    21d8:	00800513          	li	a0,8
    21dc:	00000097          	auipc	ra,0x0
    21e0:	ba4080e7          	jalr	-1116(ra) # 1d80 <sdcard_get>
    21e4:	00050793          	mv	a5,a0
    21e8:	fef407a3          	sb	a5,-17(s0)
    21ec:	fffff097          	auipc	ra,0xfffff
    21f0:	51c080e7          	jalr	1308(ra) # 1708 <sdcard_ponder>
    21f4:	fef44783          	lbu	a5,-17(s0)
    21f8:	02078863          	beqz	a5,2228 <sdcard_init+0x140>
    21fc:	00000097          	auipc	ra,0x0
    2200:	0a0080e7          	jalr	160(ra) # 229c <sdcard_unselect>
    2204:	fffff097          	auipc	ra,0xfffff
    2208:	504080e7          	jalr	1284(ra) # 1708 <sdcard_ponder>
    220c:	001e87b7          	lui	a5,0x1e8
    2210:	48078513          	addi	a0,a5,1152 # 1e8480 <__stacktop+0x1d8480>
    2214:	00000097          	auipc	ra,0x0
    2218:	05c080e7          	jalr	92(ra) # 2270 <pause>
    221c:	00000097          	auipc	ra,0x0
    2220:	06c080e7          	jalr	108(ra) # 2288 <sdcard_select>
    2224:	f71ff06f          	j	2194 <sdcard_init+0xac>
    2228:	00000013          	nop
    222c:	000067b7          	lui	a5,0x6
    2230:	ec078513          	addi	a0,a5,-320 # 5ec0 <cmd16>
    2234:	00000097          	auipc	ra,0x0
    2238:	c00080e7          	jalr	-1024(ra) # 1e34 <sdcard_cmd>
    223c:	00100593          	li	a1,1
    2240:	00800513          	li	a0,8
    2244:	00000097          	auipc	ra,0x0
    2248:	b3c080e7          	jalr	-1220(ra) # 1d80 <sdcard_get>
    224c:	00050793          	mv	a5,a0
    2250:	fef407a3          	sb	a5,-17(s0)
    2254:	fffff097          	auipc	ra,0xfffff
    2258:	4b4080e7          	jalr	1204(ra) # 1708 <sdcard_ponder>
    225c:	00000013          	nop
    2260:	01c12083          	lw	ra,28(sp)
    2264:	01812403          	lw	s0,24(sp)
    2268:	02010113          	addi	sp,sp,32
    226c:	00008067          	ret

00002270 <pause>:
    2270:	c0002773          	rdcycle	a4
    2274:	c00027f3          	rdcycle	a5
    2278:	40e787b3          	sub	a5,a5,a4
    227c:	fea7ece3          	bltu	a5,a0,2274 <pause+0x4>
    2280:	00008067          	ret

00002284 <sdcard_idle>:
    2284:	00008067          	ret

00002288 <sdcard_select>:
    2288:	000067b7          	lui	a5,0x6
    228c:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    2290:	00200713          	li	a4,2
    2294:	00e7a023          	sw	a4,0(a5)
    2298:	00008067          	ret

0000229c <sdcard_unselect>:
    229c:	000067b7          	lui	a5,0x6
    22a0:	efc7a783          	lw	a5,-260(a5) # 5efc <SDCARD>
    22a4:	00600713          	li	a4,6
    22a8:	00e7a023          	sw	a4,0(a5)
    22ac:	00008067          	ret

000022b0 <sdcard_readsector>:
    22b0:	04060663          	beqz	a2,22fc <sdcard_readsector+0x4c>
    22b4:	ff010113          	addi	sp,sp,-16
    22b8:	00912423          	sw	s1,8(sp)
    22bc:	01212223          	sw	s2,4(sp)
    22c0:	00112623          	sw	ra,12(sp)
    22c4:	00050493          	mv	s1,a0
    22c8:	00a60933          	add	s2,a2,a0
    22cc:	00048513          	mv	a0,s1
    22d0:	00000097          	auipc	ra,0x0
    22d4:	ca4080e7          	jalr	-860(ra) # 1f74 <sdcard_read_sector>
    22d8:	00148493          	addi	s1,s1,1
    22dc:	00050593          	mv	a1,a0
    22e0:	ff2496e3          	bne	s1,s2,22cc <sdcard_readsector+0x1c>
    22e4:	00c12083          	lw	ra,12(sp)
    22e8:	00812483          	lw	s1,8(sp)
    22ec:	00412903          	lw	s2,4(sp)
    22f0:	00100513          	li	a0,1
    22f4:	01010113          	addi	sp,sp,16
    22f8:	00008067          	ret
    22fc:	00000513          	li	a0,0
    2300:	00008067          	ret

00002304 <sdcard_writesector>:
    2304:	00000513          	li	a0,0
    2308:	00008067          	ret

0000230c <__divsi3>:
    230c:	06054063          	bltz	a0,236c <__umodsi3+0x10>
    2310:	0605c663          	bltz	a1,237c <__umodsi3+0x20>

00002314 <__udivsi3>:
    2314:	00058613          	mv	a2,a1
    2318:	00050593          	mv	a1,a0
    231c:	fff00513          	li	a0,-1
    2320:	02060c63          	beqz	a2,2358 <__udivsi3+0x44>
    2324:	00100693          	li	a3,1
    2328:	00b67a63          	bgeu	a2,a1,233c <__udivsi3+0x28>
    232c:	00c05863          	blez	a2,233c <__udivsi3+0x28>
    2330:	00161613          	slli	a2,a2,0x1
    2334:	00169693          	slli	a3,a3,0x1
    2338:	feb66ae3          	bltu	a2,a1,232c <__udivsi3+0x18>
    233c:	00000513          	li	a0,0
    2340:	00c5e663          	bltu	a1,a2,234c <__udivsi3+0x38>
    2344:	40c585b3          	sub	a1,a1,a2
    2348:	00d56533          	or	a0,a0,a3
    234c:	0016d693          	srli	a3,a3,0x1
    2350:	00165613          	srli	a2,a2,0x1
    2354:	fe0696e3          	bnez	a3,2340 <__udivsi3+0x2c>
    2358:	00008067          	ret

0000235c <__umodsi3>:
    235c:	00008293          	mv	t0,ra
    2360:	fb5ff0ef          	jal	2314 <__udivsi3>
    2364:	00058513          	mv	a0,a1
    2368:	00028067          	jr	t0
    236c:	40a00533          	neg	a0,a0
    2370:	0005d863          	bgez	a1,2380 <__umodsi3+0x24>
    2374:	40b005b3          	neg	a1,a1
    2378:	f95ff06f          	j	230c <__divsi3>
    237c:	40b005b3          	neg	a1,a1
    2380:	00008293          	mv	t0,ra
    2384:	f89ff0ef          	jal	230c <__divsi3>
    2388:	40a00533          	neg	a0,a0
    238c:	00028067          	jr	t0

00002390 <__modsi3>:
    2390:	00008293          	mv	t0,ra
    2394:	0005ca63          	bltz	a1,23a8 <__modsi3+0x18>
    2398:	00054c63          	bltz	a0,23b0 <__modsi3+0x20>
    239c:	f79ff0ef          	jal	2314 <__udivsi3>
    23a0:	00058513          	mv	a0,a1
    23a4:	00028067          	jr	t0
    23a8:	40b005b3          	neg	a1,a1
    23ac:	fe0558e3          	bgez	a0,239c <__modsi3+0xc>
    23b0:	40a00533          	neg	a0,a0
    23b4:	f61ff0ef          	jal	2314 <__udivsi3>
    23b8:	40b00533          	neg	a0,a1
    23bc:	00028067          	jr	t0

000023c0 <memset>:
    23c0:	00c50633          	add	a2,a0,a2
    23c4:	00050793          	mv	a5,a0
    23c8:	00c79463          	bne	a5,a2,23d0 <memset+0x10>
    23cc:	00008067          	ret
    23d0:	00178793          	addi	a5,a5,1
    23d4:	feb78fa3          	sb	a1,-1(a5)
    23d8:	ff1ff06f          	j	23c8 <memset+0x8>

000023dc <memcpy>:
    23dc:	00000793          	li	a5,0
    23e0:	00c79463          	bne	a5,a2,23e8 <memcpy+0xc>
    23e4:	00008067          	ret
    23e8:	00f58733          	add	a4,a1,a5
    23ec:	00074683          	lbu	a3,0(a4)
    23f0:	00f50733          	add	a4,a0,a5
    23f4:	00178793          	addi	a5,a5,1
    23f8:	00d70023          	sb	a3,0(a4)
    23fc:	fe5ff06f          	j	23e0 <memcpy+0x4>

00002400 <strlen>:
    2400:	00000793          	li	a5,0
    2404:	00f50733          	add	a4,a0,a5
    2408:	00074703          	lbu	a4,0(a4)
    240c:	00071663          	bnez	a4,2418 <strlen+0x18>
    2410:	00078513          	mv	a0,a5
    2414:	00008067          	ret
    2418:	00178793          	addi	a5,a5,1
    241c:	fe9ff06f          	j	2404 <strlen+0x4>

00002420 <strncmp>:
    2420:	00000793          	li	a5,0
    2424:	00c79663          	bne	a5,a2,2430 <strncmp+0x10>
    2428:	00000513          	li	a0,0
    242c:	00008067          	ret
    2430:	00f50733          	add	a4,a0,a5
    2434:	00074683          	lbu	a3,0(a4)
    2438:	00f58733          	add	a4,a1,a5
    243c:	00074703          	lbu	a4,0(a4)
    2440:	00e6e863          	bltu	a3,a4,2450 <strncmp+0x30>
    2444:	00d76a63          	bltu	a4,a3,2458 <strncmp+0x38>
    2448:	00178793          	addi	a5,a5,1
    244c:	fd9ff06f          	j	2424 <strncmp+0x4>
    2450:	fff00513          	li	a0,-1
    2454:	00008067          	ret
    2458:	00100513          	li	a0,1
    245c:	00008067          	ret

00002460 <strncpy>:
    2460:	00000793          	li	a5,0
    2464:	00c79463          	bne	a5,a2,246c <strncpy+0xc>
    2468:	00008067          	ret
    246c:	00f58733          	add	a4,a1,a5
    2470:	00074683          	lbu	a3,0(a4)
    2474:	00f50733          	add	a4,a0,a5
    2478:	00178793          	addi	a5,a5,1
    247c:	00d70023          	sb	a3,0(a4)
    2480:	fe5ff06f          	j	2464 <strncpy+0x4>

00002484 <strcpy>:
    2484:	0005c783          	lbu	a5,0(a1)
    2488:	00079663          	bnez	a5,2494 <strcpy+0x10>
    248c:	00050023          	sb	zero,0(a0)
    2490:	00008067          	ret
    2494:	00150513          	addi	a0,a0,1
    2498:	00158593          	addi	a1,a1,1
    249c:	fef50fa3          	sb	a5,-1(a0)
    24a0:	fe5ff06f          	j	2484 <strcpy>

000024a4 <strcat>:
    24a4:	00050793          	mv	a5,a0
    24a8:	0007c683          	lbu	a3,0(a5)
    24ac:	00078713          	mv	a4,a5
    24b0:	00178793          	addi	a5,a5,1
    24b4:	fe069ae3          	bnez	a3,24a8 <strcat+0x4>
    24b8:	0005c783          	lbu	a5,0(a1)
    24bc:	00158593          	addi	a1,a1,1
    24c0:	00170713          	addi	a4,a4,1
    24c4:	fef70fa3          	sb	a5,-1(a4)
    24c8:	fe0798e3          	bnez	a5,24b8 <strcat+0x14>
    24cc:	00008067          	ret

000024d0 <oled_wait>:
    24d0:	00000013          	nop
    24d4:	00000013          	nop
    24d8:	00000013          	nop
    24dc:	00000013          	nop
    24e0:	00000013          	nop
    24e4:	00000013          	nop
    24e8:	00000013          	nop
    24ec:	00008067          	ret

000024f0 <oled_init_mode>:
    24f0:	000067b7          	lui	a5,0x6
    24f4:	f007a703          	lw	a4,-256(a5) # 5f00 <OLED_RST>
    24f8:	fe010113          	addi	sp,sp,-32
    24fc:	00112e23          	sw	ra,28(sp)
    2500:	00812c23          	sw	s0,24(sp)
    2504:	00072023          	sw	zero,0(a4)
    2508:	00040737          	lui	a4,0x40
    250c:	00000013          	nop
    2510:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    2514:	fe071ce3          	bnez	a4,250c <oled_init_mode+0x1c>
    2518:	f007a703          	lw	a4,-256(a5)
    251c:	00100693          	li	a3,1
    2520:	00d72023          	sw	a3,0(a4)
    2524:	00040737          	lui	a4,0x40
    2528:	00000013          	nop
    252c:	fff70713          	addi	a4,a4,-1 # 3ffff <__stacktop+0x2ffff>
    2530:	fe071ce3          	bnez	a4,2528 <oled_init_mode+0x38>
    2534:	f007a783          	lw	a5,-256(a5)
    2538:	0007a023          	sw	zero,0(a5)
    253c:	000407b7          	lui	a5,0x40
    2540:	00000013          	nop
    2544:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    2548:	fe079ce3          	bnez	a5,2540 <oled_init_mode+0x50>
    254c:	00006737          	lui	a4,0x6
    2550:	f0472783          	lw	a5,-252(a4) # 5f04 <OLED>
    2554:	2af00693          	li	a3,687
    2558:	00d7a023          	sw	a3,0(a5)
    255c:	000407b7          	lui	a5,0x40
    2560:	00000013          	nop
    2564:	fff78793          	addi	a5,a5,-1 # 3ffff <__stacktop+0x2ffff>
    2568:	fe079ce3          	bnez	a5,2560 <oled_init_mode+0x70>
    256c:	f0472403          	lw	s0,-252(a4)
    2570:	2a000793          	li	a5,672
    2574:	00a12623          	sw	a0,12(sp)
    2578:	00f42023          	sw	a5,0(s0)
    257c:	00000097          	auipc	ra,0x0
    2580:	f54080e7          	jalr	-172(ra) # 24d0 <oled_wait>
    2584:	00c12503          	lw	a0,12(sp)
    2588:	4a000793          	li	a5,1184
    258c:	00050463          	beqz	a0,2594 <oled_init_mode+0xa4>
    2590:	42000793          	li	a5,1056
    2594:	00f42023          	sw	a5,0(s0)
    2598:	00000097          	auipc	ra,0x0
    259c:	f38080e7          	jalr	-200(ra) # 24d0 <oled_wait>
    25a0:	2fd00793          	li	a5,765
    25a4:	00f42023          	sw	a5,0(s0)
    25a8:	00000097          	auipc	ra,0x0
    25ac:	f28080e7          	jalr	-216(ra) # 24d0 <oled_wait>
    25b0:	4b100793          	li	a5,1201
    25b4:	00f42023          	sw	a5,0(s0)
    25b8:	00000097          	auipc	ra,0x0
    25bc:	f18080e7          	jalr	-232(ra) # 24d0 <oled_wait>
    25c0:	2a200793          	li	a5,674
    25c4:	00f42023          	sw	a5,0(s0)
    25c8:	00000097          	auipc	ra,0x0
    25cc:	f08080e7          	jalr	-248(ra) # 24d0 <oled_wait>
    25d0:	40000793          	li	a5,1024
    25d4:	00f42023          	sw	a5,0(s0)
    25d8:	01812403          	lw	s0,24(sp)
    25dc:	01c12083          	lw	ra,28(sp)
    25e0:	02010113          	addi	sp,sp,32
    25e4:	00000317          	auipc	t1,0x0
    25e8:	eec30067          	jr	-276(t1) # 24d0 <oled_wait>

000025ec <oled_init>:
    25ec:	00000513          	li	a0,0
    25f0:	00000317          	auipc	t1,0x0
    25f4:	f0030067          	jr	-256(t1) # 24f0 <oled_init_mode>

000025f8 <oled_fullscreen>:
    25f8:	ff010113          	addi	sp,sp,-16
    25fc:	000067b7          	lui	a5,0x6
    2600:	00812423          	sw	s0,8(sp)
    2604:	f047a403          	lw	s0,-252(a5) # 5f04 <OLED>
    2608:	00112623          	sw	ra,12(sp)
    260c:	00912223          	sw	s1,4(sp)
    2610:	01212023          	sw	s2,0(sp)
    2614:	21500793          	li	a5,533
    2618:	00f42023          	sw	a5,0(s0)
    261c:	40000913          	li	s2,1024
    2620:	00000097          	auipc	ra,0x0
    2624:	eb0080e7          	jalr	-336(ra) # 24d0 <oled_wait>
    2628:	47f00493          	li	s1,1151
    262c:	01242023          	sw	s2,0(s0)
    2630:	00000097          	auipc	ra,0x0
    2634:	ea0080e7          	jalr	-352(ra) # 24d0 <oled_wait>
    2638:	00942023          	sw	s1,0(s0)
    263c:	00000097          	auipc	ra,0x0
    2640:	e94080e7          	jalr	-364(ra) # 24d0 <oled_wait>
    2644:	27500793          	li	a5,629
    2648:	00f42023          	sw	a5,0(s0)
    264c:	00000097          	auipc	ra,0x0
    2650:	e84080e7          	jalr	-380(ra) # 24d0 <oled_wait>
    2654:	01242023          	sw	s2,0(s0)
    2658:	00000097          	auipc	ra,0x0
    265c:	e78080e7          	jalr	-392(ra) # 24d0 <oled_wait>
    2660:	00942023          	sw	s1,0(s0)
    2664:	00000097          	auipc	ra,0x0
    2668:	e6c080e7          	jalr	-404(ra) # 24d0 <oled_wait>
    266c:	25c00793          	li	a5,604
    2670:	00f42023          	sw	a5,0(s0)
    2674:	00812403          	lw	s0,8(sp)
    2678:	00c12083          	lw	ra,12(sp)
    267c:	00412483          	lw	s1,4(sp)
    2680:	00012903          	lw	s2,0(sp)
    2684:	01010113          	addi	sp,sp,16
    2688:	00000317          	auipc	t1,0x0
    268c:	e4830067          	jr	-440(t1) # 24d0 <oled_wait>

00002690 <oled_clear>:
    2690:	fe010113          	addi	sp,sp,-32
    2694:	000067b7          	lui	a5,0x6
    2698:	01312623          	sw	s3,12(sp)
    269c:	f047a983          	lw	s3,-252(a5) # 5f04 <OLED>
    26a0:	00812c23          	sw	s0,24(sp)
    26a4:	01212823          	sw	s2,16(sp)
    26a8:	00112e23          	sw	ra,28(sp)
    26ac:	00912a23          	sw	s1,20(sp)
    26b0:	08000913          	li	s2,128
    26b4:	40056413          	ori	s0,a0,1024
    26b8:	08000493          	li	s1,128
    26bc:	0089a023          	sw	s0,0(s3)
    26c0:	00000097          	auipc	ra,0x0
    26c4:	e10080e7          	jalr	-496(ra) # 24d0 <oled_wait>
    26c8:	0089a023          	sw	s0,0(s3)
    26cc:	00000097          	auipc	ra,0x0
    26d0:	e04080e7          	jalr	-508(ra) # 24d0 <oled_wait>
    26d4:	fff48493          	addi	s1,s1,-1
    26d8:	0089a023          	sw	s0,0(s3)
    26dc:	00000097          	auipc	ra,0x0
    26e0:	df4080e7          	jalr	-524(ra) # 24d0 <oled_wait>
    26e4:	fc049ce3          	bnez	s1,26bc <oled_clear+0x2c>
    26e8:	fff90913          	addi	s2,s2,-1
    26ec:	fc0916e3          	bnez	s2,26b8 <oled_clear+0x28>
    26f0:	01c12083          	lw	ra,28(sp)
    26f4:	01812403          	lw	s0,24(sp)
    26f8:	01412483          	lw	s1,20(sp)
    26fc:	01012903          	lw	s2,16(sp)
    2700:	00c12983          	lw	s3,12(sp)
    2704:	02010113          	addi	sp,sp,32
    2708:	00008067          	ret

0000270c <display_framebuffer>:
    270c:	000067b7          	lui	a5,0x6
    2710:	eec7a503          	lw	a0,-276(a5) # 5eec <DISPLAY>
    2714:	00008067          	ret

00002718 <display_set_cursor>:
    2718:	000067b7          	lui	a5,0x6
    271c:	44a7ac23          	sw	a0,1112(a5) # 6458 <cursor_x>
    2720:	000067b7          	lui	a5,0x6
    2724:	44b7aa23          	sw	a1,1108(a5) # 6454 <cursor_y>
    2728:	00008067          	ret

0000272c <display_set_front_back_color>:
    272c:	000067b7          	lui	a5,0x6
    2730:	44a788a3          	sb	a0,1105(a5) # 6451 <front_color>
    2734:	000067b7          	lui	a5,0x6
    2738:	44b78823          	sb	a1,1104(a5) # 6450 <back_color>
    273c:	00008067          	ret

00002740 <display_putchar>:
    2740:	00a00793          	li	a5,10
    2744:	00006737          	lui	a4,0x6
    2748:	02f51663          	bne	a0,a5,2774 <display_putchar+0x34>
    274c:	44072c23          	sw	zero,1112(a4) # 6458 <cursor_x>
    2750:	00006737          	lui	a4,0x6
    2754:	45472783          	lw	a5,1108(a4) # 6454 <cursor_y>
    2758:	00878793          	addi	a5,a5,8
    275c:	44f72a23          	sw	a5,1108(a4)
    2760:	07f00713          	li	a4,127
    2764:	00f75663          	bge	a4,a5,2770 <display_putchar+0x30>
    2768:	000067b7          	lui	a5,0x6
    276c:	4407aa23          	sw	zero,1108(a5) # 6454 <cursor_y>
    2770:	00008067          	ret
    2774:	ff010113          	addi	sp,sp,-16
    2778:	00812623          	sw	s0,12(sp)
    277c:	01f00793          	li	a5,31
    2780:	0ca7d263          	bge	a5,a0,2844 <display_putchar+0x104>
    2784:	00006e37          	lui	t3,0x6
    2788:	454e2783          	lw	a5,1108(t3) # 6454 <cursor_y>
    278c:	07800693          	li	a3,120
    2790:	00800593          	li	a1,8
    2794:	00f6d663          	bge	a3,a5,27a0 <display_putchar+0x60>
    2798:	08000593          	li	a1,128
    279c:	40f585b3          	sub	a1,a1,a5
    27a0:	45872783          	lw	a5,1112(a4)
    27a4:	07b00693          	li	a3,123
    27a8:	00500813          	li	a6,5
    27ac:	00f6d663          	bge	a3,a5,27b8 <display_putchar+0x78>
    27b0:	08000813          	li	a6,128
    27b4:	40f80833          	sub	a6,a6,a5
    27b8:	000067b7          	lui	a5,0x6
    27bc:	eec7a283          	lw	t0,-276(a5) # 5eec <DISPLAY>
    27c0:	000066b7          	lui	a3,0x6
    27c4:	00251793          	slli	a5,a0,0x2
    27c8:	21c68693          	addi	a3,a3,540 # 621c <font>
    27cc:	00a787b3          	add	a5,a5,a0
    27d0:	00d78533          	add	a0,a5,a3
    27d4:	00100f93          	li	t6,1
    27d8:	00000693          	li	a3,0
    27dc:	000063b7          	lui	t2,0x6
    27e0:	00006437          	lui	s0,0x6
    27e4:	06b6d063          	bge	a3,a1,2844 <display_putchar+0x104>
    27e8:	00df9f33          	sll	t5,t6,a3
    27ec:	00050893          	mv	a7,a0
    27f0:	00000613          	li	a2,0
    27f4:	03c0006f          	j	2830 <display_putchar+0xf0>
    27f8:	f608c783          	lbu	a5,-160(a7)
    27fc:	01e7f7b3          	and	a5,a5,t5
    2800:	02078e63          	beqz	a5,283c <display_putchar+0xfc>
    2804:	45144e83          	lbu	t4,1105(s0) # 6451 <front_color>
    2808:	45872783          	lw	a5,1112(a4)
    280c:	454e2303          	lw	t1,1108(t3)
    2810:	00188893          	addi	a7,a7,1
    2814:	00f607b3          	add	a5,a2,a5
    2818:	00779793          	slli	a5,a5,0x7
    281c:	00668333          	add	t1,a3,t1
    2820:	006787b3          	add	a5,a5,t1
    2824:	00f287b3          	add	a5,t0,a5
    2828:	01d78023          	sb	t4,0(a5)
    282c:	00160613          	addi	a2,a2,1
    2830:	fd0644e3          	blt	a2,a6,27f8 <display_putchar+0xb8>
    2834:	00168693          	addi	a3,a3,1
    2838:	fadff06f          	j	27e4 <display_putchar+0xa4>
    283c:	4503ce83          	lbu	t4,1104(t2) # 6450 <back_color>
    2840:	fc9ff06f          	j	2808 <display_putchar+0xc8>
    2844:	45872783          	lw	a5,1112(a4)
    2848:	07f00693          	li	a3,127
    284c:	00578793          	addi	a5,a5,5
    2850:	00f6c663          	blt	a3,a5,285c <display_putchar+0x11c>
    2854:	44f72c23          	sw	a5,1112(a4)
    2858:	0240006f          	j	287c <display_putchar+0x13c>
    285c:	44072c23          	sw	zero,1112(a4)
    2860:	00006737          	lui	a4,0x6
    2864:	45472783          	lw	a5,1108(a4) # 6454 <cursor_y>
    2868:	00878793          	addi	a5,a5,8
    286c:	44f72a23          	sw	a5,1108(a4)
    2870:	00f6d663          	bge	a3,a5,287c <display_putchar+0x13c>
    2874:	000067b7          	lui	a5,0x6
    2878:	4407aa23          	sw	zero,1108(a5) # 6454 <cursor_y>
    287c:	00c12403          	lw	s0,12(sp)
    2880:	01010113          	addi	sp,sp,16
    2884:	00008067          	ret

00002888 <print_string>:
    2888:	ff010113          	addi	sp,sp,-16
    288c:	00812423          	sw	s0,8(sp)
    2890:	00912223          	sw	s1,4(sp)
    2894:	00112623          	sw	ra,12(sp)
    2898:	00050413          	mv	s0,a0
    289c:	000064b7          	lui	s1,0x6
    28a0:	00044503          	lbu	a0,0(s0)
    28a4:	00051c63          	bnez	a0,28bc <print_string+0x34>
    28a8:	00c12083          	lw	ra,12(sp)
    28ac:	00812403          	lw	s0,8(sp)
    28b0:	00412483          	lw	s1,4(sp)
    28b4:	01010113          	addi	sp,sp,16
    28b8:	00008067          	ret
    28bc:	45c4a783          	lw	a5,1116(s1) # 645c <f_putchar>
    28c0:	00140413          	addi	s0,s0,1
    28c4:	000780e7          	jalr	a5
    28c8:	fd9ff06f          	j	28a0 <print_string+0x18>

000028cc <print_dec>:
    28cc:	ef010113          	addi	sp,sp,-272
    28d0:	10812423          	sw	s0,264(sp)
    28d4:	10912223          	sw	s1,260(sp)
    28d8:	10112623          	sw	ra,268(sp)
    28dc:	11212023          	sw	s2,256(sp)
    28e0:	00050413          	mv	s0,a0
    28e4:	000064b7          	lui	s1,0x6
    28e8:	08045063          	bgez	s0,2968 <print_dec+0x9c>
    28ec:	45c4a783          	lw	a5,1116(s1) # 645c <f_putchar>
    28f0:	02d00513          	li	a0,45
    28f4:	40800433          	neg	s0,s0
    28f8:	000780e7          	jalr	a5
    28fc:	fedff06f          	j	28e8 <print_dec+0x1c>
    2900:	00040513          	mv	a0,s0
    2904:	00a00593          	li	a1,10
    2908:	00000097          	auipc	ra,0x0
    290c:	a04080e7          	jalr	-1532(ra) # 230c <__divsi3>
    2910:	00251793          	slli	a5,a0,0x2
    2914:	00f507b3          	add	a5,a0,a5
    2918:	00179793          	slli	a5,a5,0x1
    291c:	40f40433          	sub	s0,s0,a5
    2920:	00148493          	addi	s1,s1,1
    2924:	fe848fa3          	sb	s0,-1(s1)
    2928:	00050413          	mv	s0,a0
    292c:	fc041ae3          	bnez	s0,2900 <print_dec+0x34>
    2930:	fd2488e3          	beq	s1,s2,2900 <print_dec+0x34>
    2934:	00006437          	lui	s0,0x6
    2938:	fff4c503          	lbu	a0,-1(s1)
    293c:	45c42783          	lw	a5,1116(s0) # 645c <f_putchar>
    2940:	fff48493          	addi	s1,s1,-1
    2944:	03050513          	addi	a0,a0,48
    2948:	000780e7          	jalr	a5
    294c:	ff2496e3          	bne	s1,s2,2938 <print_dec+0x6c>
    2950:	10c12083          	lw	ra,268(sp)
    2954:	10812403          	lw	s0,264(sp)
    2958:	10412483          	lw	s1,260(sp)
    295c:	10012903          	lw	s2,256(sp)
    2960:	11010113          	addi	sp,sp,272
    2964:	00008067          	ret
    2968:	00010493          	mv	s1,sp
    296c:	00010913          	mv	s2,sp
    2970:	fbdff06f          	j	292c <print_dec+0x60>

00002974 <print_hex_digits>:
    2974:	fe010113          	addi	sp,sp,-32
    2978:	00812c23          	sw	s0,24(sp)
    297c:	00912a23          	sw	s1,20(sp)
    2980:	fff58413          	addi	s0,a1,-1
    2984:	000064b7          	lui	s1,0x6
    2988:	01212823          	sw	s2,16(sp)
    298c:	01312623          	sw	s3,12(sp)
    2990:	00112e23          	sw	ra,28(sp)
    2994:	00050993          	mv	s3,a0
    2998:	00241413          	slli	s0,s0,0x2
    299c:	1d448493          	addi	s1,s1,468 # 61d4 <LEDS+0x2cc>
    29a0:	00006937          	lui	s2,0x6
    29a4:	02045063          	bgez	s0,29c4 <print_hex_digits+0x50>
    29a8:	01c12083          	lw	ra,28(sp)
    29ac:	01812403          	lw	s0,24(sp)
    29b0:	01412483          	lw	s1,20(sp)
    29b4:	01012903          	lw	s2,16(sp)
    29b8:	00c12983          	lw	s3,12(sp)
    29bc:	02010113          	addi	sp,sp,32
    29c0:	00008067          	ret
    29c4:	0089d7b3          	srl	a5,s3,s0
    29c8:	00f7f793          	andi	a5,a5,15
    29cc:	00f487b3          	add	a5,s1,a5
    29d0:	45c92703          	lw	a4,1116(s2) # 645c <f_putchar>
    29d4:	0007c503          	lbu	a0,0(a5)
    29d8:	ffc40413          	addi	s0,s0,-4
    29dc:	000700e7          	jalr	a4
    29e0:	fc5ff06f          	j	29a4 <print_hex_digits+0x30>

000029e4 <print_hex>:
    29e4:	00800593          	li	a1,8
    29e8:	00000317          	auipc	t1,0x0
    29ec:	f8c30067          	jr	-116(t1) # 2974 <print_hex_digits>

000029f0 <printf>:
    29f0:	fb010113          	addi	sp,sp,-80
    29f4:	04f12223          	sw	a5,68(sp)
    29f8:	03410793          	addi	a5,sp,52
    29fc:	02812423          	sw	s0,40(sp)
    2a00:	02912223          	sw	s1,36(sp)
    2a04:	03212023          	sw	s2,32(sp)
    2a08:	01312e23          	sw	s3,28(sp)
    2a0c:	01412c23          	sw	s4,24(sp)
    2a10:	01512a23          	sw	s5,20(sp)
    2a14:	02112623          	sw	ra,44(sp)
    2a18:	01612823          	sw	s6,16(sp)
    2a1c:	00050413          	mv	s0,a0
    2a20:	02b12a23          	sw	a1,52(sp)
    2a24:	02c12c23          	sw	a2,56(sp)
    2a28:	02d12e23          	sw	a3,60(sp)
    2a2c:	04e12023          	sw	a4,64(sp)
    2a30:	05012423          	sw	a6,72(sp)
    2a34:	05112623          	sw	a7,76(sp)
    2a38:	00f12623          	sw	a5,12(sp)
    2a3c:	02500913          	li	s2,37
    2a40:	000069b7          	lui	s3,0x6
    2a44:	06400493          	li	s1,100
    2a48:	07300a13          	li	s4,115
    2a4c:	06200a93          	li	s5,98
    2a50:	00044503          	lbu	a0,0(s0)
    2a54:	02051663          	bnez	a0,2a80 <printf+0x90>
    2a58:	02c12083          	lw	ra,44(sp)
    2a5c:	02812403          	lw	s0,40(sp)
    2a60:	02412483          	lw	s1,36(sp)
    2a64:	02012903          	lw	s2,32(sp)
    2a68:	01c12983          	lw	s3,28(sp)
    2a6c:	01812a03          	lw	s4,24(sp)
    2a70:	01412a83          	lw	s5,20(sp)
    2a74:	01012b03          	lw	s6,16(sp)
    2a78:	05010113          	addi	sp,sp,80
    2a7c:	00008067          	ret
    2a80:	0d251c63          	bne	a0,s2,2b58 <printf+0x168>
    2a84:	00144503          	lbu	a0,1(s0)
    2a88:	00140b13          	addi	s6,s0,1
    2a8c:	08950863          	beq	a0,s1,2b1c <printf+0x12c>
    2a90:	02a4e063          	bltu	s1,a0,2ab0 <printf+0xc0>
    2a94:	07550463          	beq	a0,s5,2afc <printf+0x10c>
    2a98:	06300793          	li	a5,99
    2a9c:	08f50e63          	beq	a0,a5,2b38 <printf+0x148>
    2aa0:	000067b7          	lui	a5,0x6
    2aa4:	45c7a783          	lw	a5,1116(a5) # 645c <f_putchar>
    2aa8:	000780e7          	jalr	a5
    2aac:	0440006f          	j	2af0 <printf+0x100>
    2ab0:	03450463          	beq	a0,s4,2ad8 <printf+0xe8>
    2ab4:	07800793          	li	a5,120
    2ab8:	fef514e3          	bne	a0,a5,2aa0 <printf+0xb0>
    2abc:	00c12783          	lw	a5,12(sp)
    2ac0:	0007a503          	lw	a0,0(a5)
    2ac4:	00478713          	addi	a4,a5,4
    2ac8:	00e12623          	sw	a4,12(sp)
    2acc:	00000097          	auipc	ra,0x0
    2ad0:	f18080e7          	jalr	-232(ra) # 29e4 <print_hex>
    2ad4:	01c0006f          	j	2af0 <printf+0x100>
    2ad8:	00c12783          	lw	a5,12(sp)
    2adc:	0007a503          	lw	a0,0(a5)
    2ae0:	00478713          	addi	a4,a5,4
    2ae4:	00e12623          	sw	a4,12(sp)
    2ae8:	00000097          	auipc	ra,0x0
    2aec:	da0080e7          	jalr	-608(ra) # 2888 <print_string>
    2af0:	000b0413          	mv	s0,s6
    2af4:	00140413          	addi	s0,s0,1
    2af8:	f59ff06f          	j	2a50 <printf+0x60>
    2afc:	00c12783          	lw	a5,12(sp)
    2b00:	00200593          	li	a1,2
    2b04:	0007a503          	lw	a0,0(a5)
    2b08:	00478713          	addi	a4,a5,4
    2b0c:	00e12623          	sw	a4,12(sp)
    2b10:	00000097          	auipc	ra,0x0
    2b14:	e64080e7          	jalr	-412(ra) # 2974 <print_hex_digits>
    2b18:	fd9ff06f          	j	2af0 <printf+0x100>
    2b1c:	00c12783          	lw	a5,12(sp)
    2b20:	0007a503          	lw	a0,0(a5)
    2b24:	00478713          	addi	a4,a5,4
    2b28:	00e12623          	sw	a4,12(sp)
    2b2c:	00000097          	auipc	ra,0x0
    2b30:	da0080e7          	jalr	-608(ra) # 28cc <print_dec>
    2b34:	fbdff06f          	j	2af0 <printf+0x100>
    2b38:	000067b7          	lui	a5,0x6
    2b3c:	45c7a703          	lw	a4,1116(a5) # 645c <f_putchar>
    2b40:	00c12783          	lw	a5,12(sp)
    2b44:	0007a503          	lw	a0,0(a5)
    2b48:	00478693          	addi	a3,a5,4
    2b4c:	00d12623          	sw	a3,12(sp)
    2b50:	000700e7          	jalr	a4
    2b54:	f9dff06f          	j	2af0 <printf+0x100>
    2b58:	45c9a783          	lw	a5,1116(s3) # 645c <f_putchar>
    2b5c:	000780e7          	jalr	a5
    2b60:	f95ff06f          	j	2af4 <printf+0x104>

00002b64 <__mulsi3>:
    2b64:	00050793          	mv	a5,a0
    2b68:	00000513          	li	a0,0
    2b6c:	00079463          	bnez	a5,2b74 <__mulsi3+0x10>
    2b70:	00008067          	ret
    2b74:	01f79693          	slli	a3,a5,0x1f
    2b78:	41f6d713          	srai	a4,a3,0x1f
    2b7c:	00b77733          	and	a4,a4,a1
    2b80:	00e50533          	add	a0,a0,a4
    2b84:	0017d793          	srli	a5,a5,0x1
    2b88:	00159593          	slli	a1,a1,0x1
    2b8c:	fe1ff06f          	j	2b6c <__mulsi3+0x8>

00002b90 <fat_list_insert_last>:
    2b90:	00452783          	lw	a5,4(a0)
    2b94:	04079263          	bnez	a5,2bd8 <fat_list_insert_last+0x48>
    2b98:	00052783          	lw	a5,0(a0)
    2b9c:	00079c63          	bnez	a5,2bb4 <fat_list_insert_last+0x24>
    2ba0:	00b52023          	sw	a1,0(a0)
    2ba4:	00b52223          	sw	a1,4(a0)
    2ba8:	0005a023          	sw	zero,0(a1)
    2bac:	0005a223          	sw	zero,4(a1)
    2bb0:	00008067          	ret
    2bb4:	0007a703          	lw	a4,0(a5)
    2bb8:	00f5a223          	sw	a5,4(a1)
    2bbc:	00e5a023          	sw	a4,0(a1)
    2bc0:	00071863          	bnez	a4,2bd0 <fat_list_insert_last+0x40>
    2bc4:	00b52023          	sw	a1,0(a0)
    2bc8:	00b7a023          	sw	a1,0(a5)
    2bcc:	00008067          	ret
    2bd0:	00b72223          	sw	a1,4(a4)
    2bd4:	ff5ff06f          	j	2bc8 <fat_list_insert_last+0x38>
    2bd8:	0047a703          	lw	a4,4(a5)
    2bdc:	00f5a023          	sw	a5,0(a1)
    2be0:	00e5a223          	sw	a4,4(a1)
    2be4:	00071863          	bnez	a4,2bf4 <fat_list_insert_last+0x64>
    2be8:	00b52223          	sw	a1,4(a0)
    2bec:	00b7a223          	sw	a1,4(a5)
    2bf0:	00008067          	ret
    2bf4:	00b72023          	sw	a1,0(a4)
    2bf8:	ff5ff06f          	j	2bec <fat_list_insert_last+0x5c>

00002bfc <FileString_StrCmpNoCase>:
    2bfc:	00050e93          	mv	t4,a0
    2c00:	00000793          	li	a5,0
    2c04:	01900e13          	li	t3,25
    2c08:	00c79663          	bne	a5,a2,2c14 <FileString_StrCmpNoCase+0x18>
    2c0c:	00000513          	li	a0,0
    2c10:	00008067          	ret
    2c14:	00fe8733          	add	a4,t4,a5
    2c18:	00074803          	lbu	a6,0(a4)
    2c1c:	00f58733          	add	a4,a1,a5
    2c20:	00074883          	lbu	a7,0(a4)
    2c24:	fbf80713          	addi	a4,a6,-65
    2c28:	0ff77713          	zext.b	a4,a4
    2c2c:	00080693          	mv	a3,a6
    2c30:	00ee6663          	bltu	t3,a4,2c3c <FileString_StrCmpNoCase+0x40>
    2c34:	02080693          	addi	a3,a6,32
    2c38:	0ff6f693          	zext.b	a3,a3
    2c3c:	fbf88313          	addi	t1,a7,-65
    2c40:	0ff37313          	zext.b	t1,t1
    2c44:	00088713          	mv	a4,a7
    2c48:	006e6663          	bltu	t3,t1,2c54 <FileString_StrCmpNoCase+0x58>
    2c4c:	02088713          	addi	a4,a7,32
    2c50:	0ff77713          	zext.b	a4,a4
    2c54:	40e68533          	sub	a0,a3,a4
    2c58:	00e69863          	bne	a3,a4,2c68 <FileString_StrCmpNoCase+0x6c>
    2c5c:	00178793          	addi	a5,a5,1
    2c60:	00088463          	beqz	a7,2c68 <FileString_StrCmpNoCase+0x6c>
    2c64:	fa0812e3          	bnez	a6,2c08 <FileString_StrCmpNoCase+0xc>
    2c68:	00008067          	ret

00002c6c <FileString_GetExtension>:
    2c6c:	00050793          	mv	a5,a0
    2c70:	fff00713          	li	a4,-1
    2c74:	02e00613          	li	a2,46
    2c78:	0007c683          	lbu	a3,0(a5)
    2c7c:	00069663          	bnez	a3,2c88 <FileString_GetExtension+0x1c>
    2c80:	00070513          	mv	a0,a4
    2c84:	00008067          	ret
    2c88:	00c69463          	bne	a3,a2,2c90 <FileString_GetExtension+0x24>
    2c8c:	40a78733          	sub	a4,a5,a0
    2c90:	00178793          	addi	a5,a5,1
    2c94:	fe5ff06f          	j	2c78 <FileString_GetExtension+0xc>

00002c98 <fatfs_fat_writeback>:
    2c98:	00059e63          	bnez	a1,2cb4 <fatfs_fat_writeback+0x1c>
    2c9c:	00000513          	li	a0,0
    2ca0:	00008067          	ret
    2ca4:	00000513          	li	a0,0
    2ca8:	01c12083          	lw	ra,28(sp)
    2cac:	02010113          	addi	sp,sp,32
    2cb0:	00008067          	ret
    2cb4:	2045a783          	lw	a5,516(a1)
    2cb8:	04078e63          	beqz	a5,2d14 <fatfs_fat_writeback+0x7c>
    2cbc:	03852683          	lw	a3,56(a0)
    2cc0:	00050793          	mv	a5,a0
    2cc4:	04068663          	beqz	a3,2d10 <fatfs_fat_writeback+0x78>
    2cc8:	0147a703          	lw	a4,20(a5)
    2ccc:	2005a503          	lw	a0,512(a1)
    2cd0:	0207a803          	lw	a6,32(a5)
    2cd4:	00100613          	li	a2,1
    2cd8:	fe010113          	addi	sp,sp,-32
    2cdc:	40e607b3          	sub	a5,a2,a4
    2ce0:	00112e23          	sw	ra,28(sp)
    2ce4:	00a787b3          	add	a5,a5,a0
    2ce8:	00f87663          	bgeu	a6,a5,2cf4 <fatfs_fat_writeback+0x5c>
    2cec:	01070733          	add	a4,a4,a6
    2cf0:	40a70633          	sub	a2,a4,a0
    2cf4:	00b12623          	sw	a1,12(sp)
    2cf8:	000680e7          	jalr	a3
    2cfc:	fa0504e3          	beqz	a0,2ca4 <fatfs_fat_writeback+0xc>
    2d00:	00c12583          	lw	a1,12(sp)
    2d04:	00100513          	li	a0,1
    2d08:	2005a223          	sw	zero,516(a1)
    2d0c:	f9dff06f          	j	2ca8 <fatfs_fat_writeback+0x10>
    2d10:	2005a223          	sw	zero,516(a1)
    2d14:	00100513          	li	a0,1
    2d18:	00008067          	ret

00002d1c <fatfs_fat_read_sector>:
    2d1c:	fe010113          	addi	sp,sp,-32
    2d20:	01212823          	sw	s2,16(sp)
    2d24:	25452903          	lw	s2,596(a0)
    2d28:	00812c23          	sw	s0,24(sp)
    2d2c:	00112e23          	sw	ra,28(sp)
    2d30:	00912a23          	sw	s1,20(sp)
    2d34:	01312623          	sw	s3,12(sp)
    2d38:	00000413          	li	s0,0
    2d3c:	04091463          	bnez	s2,2d84 <fatfs_fat_read_sector+0x68>
    2d40:	25452783          	lw	a5,596(a0)
    2d44:	00058493          	mv	s1,a1
    2d48:	00050993          	mv	s3,a0
    2d4c:	20f42623          	sw	a5,524(s0)
    2d50:	20442783          	lw	a5,516(s0)
    2d54:	24852a23          	sw	s0,596(a0)
    2d58:	08079863          	bnez	a5,2de8 <fatfs_fat_read_sector+0xcc>
    2d5c:	0349a783          	lw	a5,52(s3)
    2d60:	20942023          	sw	s1,512(s0)
    2d64:	00100613          	li	a2,1
    2d68:	00040593          	mv	a1,s0
    2d6c:	00048513          	mv	a0,s1
    2d70:	000780e7          	jalr	a5
    2d74:	08051463          	bnez	a0,2dfc <fatfs_fat_read_sector+0xe0>
    2d78:	fff00793          	li	a5,-1
    2d7c:	20f42023          	sw	a5,512(s0)
    2d80:	0480006f          	j	2dc8 <fatfs_fat_read_sector+0xac>
    2d84:	20092783          	lw	a5,512(s2)
    2d88:	00f5e663          	bltu	a1,a5,2d94 <fatfs_fat_read_sector+0x78>
    2d8c:	00178713          	addi	a4,a5,1
    2d90:	02e5e463          	bltu	a1,a4,2db8 <fatfs_fat_read_sector+0x9c>
    2d94:	20c92783          	lw	a5,524(s2)
    2d98:	00079663          	bnez	a5,2da4 <fatfs_fat_read_sector+0x88>
    2d9c:	00040a63          	beqz	s0,2db0 <fatfs_fat_read_sector+0x94>
    2da0:	20042623          	sw	zero,524(s0)
    2da4:	00090413          	mv	s0,s2
    2da8:	20c92903          	lw	s2,524(s2)
    2dac:	f91ff06f          	j	2d3c <fatfs_fat_read_sector+0x20>
    2db0:	24052a23          	sw	zero,596(a0)
    2db4:	ff1ff06f          	j	2da4 <fatfs_fat_read_sector+0x88>
    2db8:	40f585b3          	sub	a1,a1,a5
    2dbc:	00959593          	slli	a1,a1,0x9
    2dc0:	00b905b3          	add	a1,s2,a1
    2dc4:	20b92423          	sw	a1,520(s2)
    2dc8:	01c12083          	lw	ra,28(sp)
    2dcc:	01812403          	lw	s0,24(sp)
    2dd0:	01412483          	lw	s1,20(sp)
    2dd4:	00c12983          	lw	s3,12(sp)
    2dd8:	00090513          	mv	a0,s2
    2ddc:	01012903          	lw	s2,16(sp)
    2de0:	02010113          	addi	sp,sp,32
    2de4:	00008067          	ret
    2de8:	00040593          	mv	a1,s0
    2dec:	00000097          	auipc	ra,0x0
    2df0:	eac080e7          	jalr	-340(ra) # 2c98 <fatfs_fat_writeback>
    2df4:	f60514e3          	bnez	a0,2d5c <fatfs_fat_read_sector+0x40>
    2df8:	fd1ff06f          	j	2dc8 <fatfs_fat_read_sector+0xac>
    2dfc:	20842423          	sw	s0,520(s0)
    2e00:	00040913          	mv	s2,s0
    2e04:	fc5ff06f          	j	2dc8 <fatfs_fat_read_sector+0xac>

00002e08 <_allocate_file>:
    2e08:	000067b7          	lui	a5,0x6
    2e0c:	46078793          	addi	a5,a5,1120 # 6460 <_free_file_list>
    2e10:	0007a583          	lw	a1,0(a5)
    2e14:	06058263          	beqz	a1,2e78 <_allocate_file+0x70>
    2e18:	0005a703          	lw	a4,0(a1)
    2e1c:	fe010113          	addi	sp,sp,-32
    2e20:	00112e23          	sw	ra,28(sp)
    2e24:	0045a683          	lw	a3,4(a1)
    2e28:	04071063          	bnez	a4,2e68 <_allocate_file+0x60>
    2e2c:	00d7a023          	sw	a3,0(a5)
    2e30:	0045a683          	lw	a3,4(a1)
    2e34:	02069e63          	bnez	a3,2e70 <_allocate_file+0x68>
    2e38:	00e7a223          	sw	a4,4(a5)
    2e3c:	00006537          	lui	a0,0x6
    2e40:	46850513          	addi	a0,a0,1128 # 6468 <_open_file_list>
    2e44:	00b12623          	sw	a1,12(sp)
    2e48:	00000097          	auipc	ra,0x0
    2e4c:	d48080e7          	jalr	-696(ra) # 2b90 <fat_list_insert_last>
    2e50:	00c12583          	lw	a1,12(sp)
    2e54:	01c12083          	lw	ra,28(sp)
    2e58:	bc458593          	addi	a1,a1,-1084
    2e5c:	00058513          	mv	a0,a1
    2e60:	02010113          	addi	sp,sp,32
    2e64:	00008067          	ret
    2e68:	00d72223          	sw	a3,4(a4)
    2e6c:	fc5ff06f          	j	2e30 <_allocate_file+0x28>
    2e70:	00e6a023          	sw	a4,0(a3)
    2e74:	fc9ff06f          	j	2e3c <_allocate_file+0x34>
    2e78:	00058513          	mv	a0,a1
    2e7c:	00008067          	ret

00002e80 <_free_file>:
    2e80:	43c52783          	lw	a5,1084(a0)
    2e84:	44052703          	lw	a4,1088(a0)
    2e88:	43c50593          	addi	a1,a0,1084
    2e8c:	02079663          	bnez	a5,2eb8 <_free_file+0x38>
    2e90:	000066b7          	lui	a3,0x6
    2e94:	46e6a423          	sw	a4,1128(a3) # 6468 <_open_file_list>
    2e98:	44052703          	lw	a4,1088(a0)
    2e9c:	02071263          	bnez	a4,2ec0 <_free_file+0x40>
    2ea0:	00006737          	lui	a4,0x6
    2ea4:	46f72623          	sw	a5,1132(a4) # 646c <_open_file_list+0x4>
    2ea8:	00006537          	lui	a0,0x6
    2eac:	46050513          	addi	a0,a0,1120 # 6460 <_free_file_list>
    2eb0:	00000317          	auipc	t1,0x0
    2eb4:	ce030067          	jr	-800(t1) # 2b90 <fat_list_insert_last>
    2eb8:	00e7a223          	sw	a4,4(a5)
    2ebc:	fddff06f          	j	2e98 <_free_file+0x18>
    2ec0:	00f72023          	sw	a5,0(a4)
    2ec4:	fe5ff06f          	j	2ea8 <_free_file+0x28>

00002ec8 <fatfs_lba_of_cluster>:
    2ec8:	ff010113          	addi	sp,sp,-16
    2ecc:	00812423          	sw	s0,8(sp)
    2ed0:	00112623          	sw	ra,12(sp)
    2ed4:	00050413          	mv	s0,a0
    2ed8:	ffe58513          	addi	a0,a1,-2
    2edc:	00044583          	lbu	a1,0(s0)
    2ee0:	00000097          	auipc	ra,0x0
    2ee4:	c84080e7          	jalr	-892(ra) # 2b64 <__mulsi3>
    2ee8:	00442783          	lw	a5,4(s0)
    2eec:	00f50533          	add	a0,a0,a5
    2ef0:	03042783          	lw	a5,48(s0)
    2ef4:	00079863          	bnez	a5,2f04 <fatfs_lba_of_cluster+0x3c>
    2ef8:	02845783          	lhu	a5,40(s0)
    2efc:	4047d793          	srai	a5,a5,0x4
    2f00:	00f50533          	add	a0,a0,a5
    2f04:	00c12083          	lw	ra,12(sp)
    2f08:	00812403          	lw	s0,8(sp)
    2f0c:	01010113          	addi	sp,sp,16
    2f10:	00008067          	ret

00002f14 <fatfs_sector_read>:
    2f14:	03452783          	lw	a5,52(a0)
    2f18:	00058713          	mv	a4,a1
    2f1c:	00070513          	mv	a0,a4
    2f20:	00060593          	mv	a1,a2
    2f24:	00068613          	mv	a2,a3
    2f28:	00078067          	jr	a5

00002f2c <fatfs_sector_write>:
    2f2c:	03852783          	lw	a5,56(a0)
    2f30:	00058713          	mv	a4,a1
    2f34:	00070513          	mv	a0,a4
    2f38:	00060593          	mv	a1,a2
    2f3c:	00068613          	mv	a2,a3
    2f40:	00078067          	jr	a5

00002f44 <fatfs_write_sector>:
    2f44:	03852703          	lw	a4,56(a0)
    2f48:	0a070463          	beqz	a4,2ff0 <fatfs_write_sector+0xac>
    2f4c:	03052883          	lw	a7,48(a0)
    2f50:	00050793          	mv	a5,a0
    2f54:	0115e833          	or	a6,a1,a7
    2f58:	02081e63          	bnez	a6,2f94 <fatfs_write_sector+0x50>
    2f5c:	01052583          	lw	a1,16(a0)
    2f60:	08b67863          	bgeu	a2,a1,2ff0 <fatfs_write_sector+0xac>
    2f64:	01c52503          	lw	a0,28(a0)
    2f68:	00c7a583          	lw	a1,12(a5)
    2f6c:	00b50533          	add	a0,a0,a1
    2f70:	00c50533          	add	a0,a0,a2
    2f74:	00068863          	beqz	a3,2f84 <fatfs_write_sector+0x40>
    2f78:	00100613          	li	a2,1
    2f7c:	00068593          	mv	a1,a3
    2f80:	00070067          	jr	a4
    2f84:	24a7a223          	sw	a0,580(a5)
    2f88:	00100613          	li	a2,1
    2f8c:	04478593          	addi	a1,a5,68
    2f90:	ff1ff06f          	j	2f80 <fatfs_write_sector+0x3c>
    2f94:	fe010113          	addi	sp,sp,-32
    2f98:	00e12623          	sw	a4,12(sp)
    2f9c:	00d12423          	sw	a3,8(sp)
    2fa0:	00c12223          	sw	a2,4(sp)
    2fa4:	00112e23          	sw	ra,28(sp)
    2fa8:	00a12023          	sw	a0,0(sp)
    2fac:	00000097          	auipc	ra,0x0
    2fb0:	f1c080e7          	jalr	-228(ra) # 2ec8 <fatfs_lba_of_cluster>
    2fb4:	00412603          	lw	a2,4(sp)
    2fb8:	00812683          	lw	a3,8(sp)
    2fbc:	00012783          	lw	a5,0(sp)
    2fc0:	00c12703          	lw	a4,12(sp)
    2fc4:	00a60533          	add	a0,a2,a0
    2fc8:	00068c63          	beqz	a3,2fe0 <fatfs_write_sector+0x9c>
    2fcc:	00100613          	li	a2,1
    2fd0:	00068593          	mv	a1,a3
    2fd4:	01c12083          	lw	ra,28(sp)
    2fd8:	02010113          	addi	sp,sp,32
    2fdc:	fa5ff06f          	j	2f80 <fatfs_write_sector+0x3c>
    2fe0:	24a7a223          	sw	a0,580(a5)
    2fe4:	00100613          	li	a2,1
    2fe8:	04478593          	addi	a1,a5,68
    2fec:	fe9ff06f          	j	2fd4 <fatfs_write_sector+0x90>
    2ff0:	00000513          	li	a0,0
    2ff4:	00008067          	ret

00002ff8 <fl_init>:
    2ff8:	ff010113          	addi	sp,sp,-16
    2ffc:	00006537          	lui	a0,0x6
    3000:	000067b7          	lui	a5,0x6
    3004:	000075b7          	lui	a1,0x7
    3008:	00112623          	sw	ra,12(sp)
    300c:	46050513          	addi	a0,a0,1120 # 6460 <_free_file_list>
    3010:	46878793          	addi	a5,a5,1128 # 6468 <_open_file_list>
    3014:	3e458593          	addi	a1,a1,996 # 73e4 <_files+0x43c>
    3018:	00052223          	sw	zero,4(a0)
    301c:	00052023          	sw	zero,0(a0)
    3020:	0007a223          	sw	zero,4(a5)
    3024:	0007a023          	sw	zero,0(a5)
    3028:	00000097          	auipc	ra,0x0
    302c:	b68080e7          	jalr	-1176(ra) # 2b90 <fat_list_insert_last>
    3030:	000067b7          	lui	a5,0x6
    3034:	000085b7          	lui	a1,0x8
    3038:	46078513          	addi	a0,a5,1120 # 6460 <_free_file_list>
    303c:	82858593          	addi	a1,a1,-2008 # 7828 <_files+0x880>
    3040:	00000097          	auipc	ra,0x0
    3044:	b50080e7          	jalr	-1200(ra) # 2b90 <fat_list_insert_last>
    3048:	00c12083          	lw	ra,12(sp)
    304c:	000067b7          	lui	a5,0x6
    3050:	00100713          	li	a4,1
    3054:	46e7aa23          	sw	a4,1140(a5) # 6474 <_filelib_init>
    3058:	01010113          	addi	sp,sp,16
    305c:	00008067          	ret

00003060 <fl_closedir>:
    3060:	00000513          	li	a0,0
    3064:	00008067          	ret

00003068 <fatfs_lfn_cache_entry>:
    3068:	0005c783          	lbu	a5,0(a1)
    306c:	01300693          	li	a3,19
    3070:	01f7f793          	andi	a5,a5,31
    3074:	fff78713          	addi	a4,a5,-1
    3078:	0ff77613          	zext.b	a2,a4
    307c:	0ac6ea63          	bltu	a3,a2,3130 <fatfs_lfn_cache_entry+0xc8>
    3080:	10554683          	lbu	a3,261(a0)
    3084:	00069463          	bnez	a3,308c <fatfs_lfn_cache_entry+0x24>
    3088:	10f502a3          	sb	a5,261(a0)
    308c:	00171793          	slli	a5,a4,0x1
    3090:	00e787b3          	add	a5,a5,a4
    3094:	0015c683          	lbu	a3,1(a1)
    3098:	00279793          	slli	a5,a5,0x2
    309c:	00e787b3          	add	a5,a5,a4
    30a0:	00f50533          	add	a0,a0,a5
    30a4:	00d50023          	sb	a3,0(a0)
    30a8:	0035c783          	lbu	a5,3(a1)
    30ac:	0ff00713          	li	a4,255
    30b0:	02000693          	li	a3,32
    30b4:	00f500a3          	sb	a5,1(a0)
    30b8:	0055c783          	lbu	a5,5(a1)
    30bc:	00f50123          	sb	a5,2(a0)
    30c0:	0075c783          	lbu	a5,7(a1)
    30c4:	00f501a3          	sb	a5,3(a0)
    30c8:	0095c783          	lbu	a5,9(a1)
    30cc:	00f50223          	sb	a5,4(a0)
    30d0:	00e5c783          	lbu	a5,14(a1)
    30d4:	00f502a3          	sb	a5,5(a0)
    30d8:	0105c783          	lbu	a5,16(a1)
    30dc:	00f50323          	sb	a5,6(a0)
    30e0:	0125c783          	lbu	a5,18(a1)
    30e4:	00f503a3          	sb	a5,7(a0)
    30e8:	0145c783          	lbu	a5,20(a1)
    30ec:	00f50423          	sb	a5,8(a0)
    30f0:	0165c783          	lbu	a5,22(a1)
    30f4:	00f504a3          	sb	a5,9(a0)
    30f8:	0185c783          	lbu	a5,24(a1)
    30fc:	00f50523          	sb	a5,10(a0)
    3100:	01c5c783          	lbu	a5,28(a1)
    3104:	00f505a3          	sb	a5,11(a0)
    3108:	01e5c783          	lbu	a5,30(a1)
    310c:	00f50623          	sb	a5,12(a0)
    3110:	00d00793          	li	a5,13
    3114:	00054603          	lbu	a2,0(a0)
    3118:	00e61463          	bne	a2,a4,3120 <fatfs_lfn_cache_entry+0xb8>
    311c:	00d50023          	sb	a3,0(a0)
    3120:	fff78793          	addi	a5,a5,-1
    3124:	0ff7f793          	zext.b	a5,a5
    3128:	00150513          	addi	a0,a0,1
    312c:	fe0794e3          	bnez	a5,3114 <fatfs_lfn_cache_entry+0xac>
    3130:	00008067          	ret

00003134 <fatfs_lfn_cache_get>:
    3134:	10554703          	lbu	a4,261(a0)
    3138:	01400793          	li	a5,20
    313c:	00f71663          	bne	a4,a5,3148 <fatfs_lfn_cache_get+0x14>
    3140:	10050223          	sb	zero,260(a0)
    3144:	00008067          	ret
    3148:	02070063          	beqz	a4,3168 <fatfs_lfn_cache_get+0x34>
    314c:	00171793          	slli	a5,a4,0x1
    3150:	00e787b3          	add	a5,a5,a4
    3154:	00279793          	slli	a5,a5,0x2
    3158:	00e787b3          	add	a5,a5,a4
    315c:	00f507b3          	add	a5,a0,a5
    3160:	00078023          	sb	zero,0(a5)
    3164:	00008067          	ret
    3168:	00050023          	sb	zero,0(a0)
    316c:	00008067          	ret

00003170 <fatfs_entry_lfn_text>:
    3170:	00b54503          	lbu	a0,11(a0)
    3174:	00f57513          	andi	a0,a0,15
    3178:	ff150513          	addi	a0,a0,-15
    317c:	00153513          	seqz	a0,a0
    3180:	00008067          	ret

00003184 <fatfs_entry_lfn_invalid>:
    3184:	00054783          	lbu	a5,0(a0)
    3188:	f1b78713          	addi	a4,a5,-229
    318c:	02070263          	beqz	a4,31b0 <fatfs_entry_lfn_invalid+0x2c>
    3190:	02078063          	beqz	a5,31b0 <fatfs_entry_lfn_invalid+0x2c>
    3194:	00b54783          	lbu	a5,11(a0)
    3198:	00800713          	li	a4,8
    319c:	00100513          	li	a0,1
    31a0:	00e78a63          	beq	a5,a4,31b4 <fatfs_entry_lfn_invalid+0x30>
    31a4:	0067f793          	andi	a5,a5,6
    31a8:	00f03533          	snez	a0,a5
    31ac:	00008067          	ret
    31b0:	00100513          	li	a0,1
    31b4:	00008067          	ret

000031b8 <fatfs_entry_lfn_exists>:
    31b8:	00b5c783          	lbu	a5,11(a1)
    31bc:	00f00713          	li	a4,15
    31c0:	04e78063          	beq	a5,a4,3200 <fatfs_entry_lfn_exists+0x48>
    31c4:	0005c683          	lbu	a3,0(a1)
    31c8:	f1b68713          	addi	a4,a3,-229
    31cc:	00e03733          	snez	a4,a4
    31d0:	00d036b3          	snez	a3,a3
    31d4:	00d77733          	and	a4,a4,a3
    31d8:	02070463          	beqz	a4,3200 <fatfs_entry_lfn_exists+0x48>
    31dc:	ff878713          	addi	a4,a5,-8
    31e0:	02070063          	beqz	a4,3200 <fatfs_entry_lfn_exists+0x48>
    31e4:	0067f713          	andi	a4,a5,6
    31e8:	00000793          	li	a5,0
    31ec:	00071663          	bnez	a4,31f8 <fatfs_entry_lfn_exists+0x40>
    31f0:	10554783          	lbu	a5,261(a0)
    31f4:	00f037b3          	snez	a5,a5
    31f8:	00078513          	mv	a0,a5
    31fc:	00008067          	ret
    3200:	00000793          	li	a5,0
    3204:	ff5ff06f          	j	31f8 <fatfs_entry_lfn_exists+0x40>

00003208 <fatfs_entry_sfn_only>:
    3208:	00b54783          	lbu	a5,11(a0)
    320c:	00f00713          	li	a4,15
    3210:	02e78863          	beq	a5,a4,3240 <fatfs_entry_sfn_only+0x38>
    3214:	00054683          	lbu	a3,0(a0)
    3218:	f1b68713          	addi	a4,a3,-229
    321c:	00e03733          	snez	a4,a4
    3220:	00d036b3          	snez	a3,a3
    3224:	00d77733          	and	a4,a4,a3
    3228:	00070c63          	beqz	a4,3240 <fatfs_entry_sfn_only+0x38>
    322c:	ff878713          	addi	a4,a5,-8
    3230:	00070863          	beqz	a4,3240 <fatfs_entry_sfn_only+0x38>
    3234:	0067f513          	andi	a0,a5,6
    3238:	00153513          	seqz	a0,a0
    323c:	00008067          	ret
    3240:	00000513          	li	a0,0
    3244:	00008067          	ret

00003248 <fatfs_entry_is_dir>:
    3248:	00b54503          	lbu	a0,11(a0)
    324c:	00455513          	srli	a0,a0,0x4
    3250:	00157513          	andi	a0,a0,1
    3254:	00008067          	ret

00003258 <fatfs_lfn_entries_required>:
    3258:	ff010113          	addi	sp,sp,-16
    325c:	00112623          	sw	ra,12(sp)
    3260:	fffff097          	auipc	ra,0xfffff
    3264:	1a0080e7          	jalr	416(ra) # 2400 <strlen>
    3268:	00050a63          	beqz	a0,327c <fatfs_lfn_entries_required+0x24>
    326c:	00d00593          	li	a1,13
    3270:	00c50513          	addi	a0,a0,12
    3274:	fffff097          	auipc	ra,0xfffff
    3278:	098080e7          	jalr	152(ra) # 230c <__divsi3>
    327c:	00c12083          	lw	ra,12(sp)
    3280:	01010113          	addi	sp,sp,16
    3284:	00008067          	ret

00003288 <fatfs_filename_to_lfn>:
    3288:	f9010113          	addi	sp,sp,-112
    328c:	06812423          	sw	s0,104(sp)
    3290:	00058413          	mv	s0,a1
    3294:	000065b7          	lui	a1,0x6
    3298:	3fc58593          	addi	a1,a1,1020 # 63fc <font+0x1e0>
    329c:	06912223          	sw	s1,100(sp)
    32a0:	05312e23          	sw	s3,92(sp)
    32a4:	00060493          	mv	s1,a2
    32a8:	00050993          	mv	s3,a0
    32ac:	03400613          	li	a2,52
    32b0:	01c10513          	addi	a0,sp,28
    32b4:	00d12623          	sw	a3,12(sp)
    32b8:	06112623          	sw	ra,108(sp)
    32bc:	07212023          	sw	s2,96(sp)
    32c0:	05412c23          	sw	s4,88(sp)
    32c4:	fffff097          	auipc	ra,0xfffff
    32c8:	118080e7          	jalr	280(ra) # 23dc <memcpy>
    32cc:	00098513          	mv	a0,s3
    32d0:	fffff097          	auipc	ra,0xfffff
    32d4:	130080e7          	jalr	304(ra) # 2400 <strlen>
    32d8:	00050913          	mv	s2,a0
    32dc:	00098513          	mv	a0,s3
    32e0:	00000097          	auipc	ra,0x0
    32e4:	f78080e7          	jalr	-136(ra) # 3258 <fatfs_lfn_entries_required>
    32e8:	00050a13          	mv	s4,a0
    32ec:	02000613          	li	a2,32
    32f0:	00000593          	li	a1,0
    32f4:	00040513          	mv	a0,s0
    32f8:	fffff097          	auipc	ra,0xfffff
    32fc:	0c8080e7          	jalr	200(ra) # 23c0 <memset>
    3300:	fffa0713          	addi	a4,s4,-1
    3304:	00c12683          	lw	a3,12(sp)
    3308:	00148793          	addi	a5,s1,1
    330c:	00971463          	bne	a4,s1,3314 <fatfs_filename_to_lfn+0x8c>
    3310:	0407e793          	ori	a5,a5,64
    3314:	00149613          	slli	a2,s1,0x1
    3318:	00960633          	add	a2,a2,s1
    331c:	00f40023          	sb	a5,0(s0)
    3320:	00261613          	slli	a2,a2,0x2
    3324:	00f00793          	li	a5,15
    3328:	00f405a3          	sb	a5,11(s0)
    332c:	00d406a3          	sb	a3,13(s0)
    3330:	01c10793          	addi	a5,sp,28
    3334:	00960633          	add	a2,a2,s1
    3338:	fff00693          	li	a3,-1
    333c:	0007a703          	lw	a4,0(a5)
    3340:	00e40733          	add	a4,s0,a4
    3344:	05265063          	bge	a2,s2,3384 <fatfs_filename_to_lfn+0xfc>
    3348:	00c985b3          	add	a1,s3,a2
    334c:	0005c583          	lbu	a1,0(a1)
    3350:	00b70023          	sb	a1,0(a4)
    3354:	00478793          	addi	a5,a5,4
    3358:	05010713          	addi	a4,sp,80
    335c:	00160613          	addi	a2,a2,1
    3360:	fce79ee3          	bne	a5,a4,333c <fatfs_filename_to_lfn+0xb4>
    3364:	06c12083          	lw	ra,108(sp)
    3368:	06812403          	lw	s0,104(sp)
    336c:	06412483          	lw	s1,100(sp)
    3370:	06012903          	lw	s2,96(sp)
    3374:	05c12983          	lw	s3,92(sp)
    3378:	05812a03          	lw	s4,88(sp)
    337c:	07010113          	addi	sp,sp,112
    3380:	00008067          	ret
    3384:	01261663          	bne	a2,s2,3390 <fatfs_filename_to_lfn+0x108>
    3388:	00070023          	sb	zero,0(a4)
    338c:	fc9ff06f          	j	3354 <fatfs_filename_to_lfn+0xcc>
    3390:	00d70023          	sb	a3,0(a4)
    3394:	00d700a3          	sb	a3,1(a4)
    3398:	fbdff06f          	j	3354 <fatfs_filename_to_lfn+0xcc>

0000339c <fatfs_sfn_create_entry>:
    339c:	00000793          	li	a5,0
    33a0:	00b00813          	li	a6,11
    33a4:	00f508b3          	add	a7,a0,a5
    33a8:	0008c303          	lbu	t1,0(a7)
    33ac:	00f688b3          	add	a7,a3,a5
    33b0:	00178793          	addi	a5,a5,1
    33b4:	00688023          	sb	t1,0(a7)
    33b8:	ff0796e3          	bne	a5,a6,33a4 <fatfs_sfn_create_entry+0x8>
    33bc:	00e03733          	snez	a4,a4
    33c0:	40e00733          	neg	a4,a4
    33c4:	02000793          	li	a5,32
    33c8:	ff077713          	andi	a4,a4,-16
    33cc:	00f70733          	add	a4,a4,a5
    33d0:	00f68823          	sb	a5,16(a3)
    33d4:	00f68923          	sb	a5,18(a3)
    33d8:	00f68c23          	sb	a5,24(a3)
    33dc:	01065793          	srli	a5,a2,0x10
    33e0:	00f68a23          	sb	a5,20(a3)
    33e4:	01865793          	srli	a5,a2,0x18
    33e8:	00f68aa3          	sb	a5,21(a3)
    33ec:	0085d793          	srli	a5,a1,0x8
    33f0:	00c68d23          	sb	a2,26(a3)
    33f4:	00b68e23          	sb	a1,28(a3)
    33f8:	00865613          	srli	a2,a2,0x8
    33fc:	00f68ea3          	sb	a5,29(a3)
    3400:	0105d793          	srli	a5,a1,0x10
    3404:	0185d593          	srli	a1,a1,0x18
    3408:	000686a3          	sb	zero,13(a3)
    340c:	00068723          	sb	zero,14(a3)
    3410:	000687a3          	sb	zero,15(a3)
    3414:	000688a3          	sb	zero,17(a3)
    3418:	000689a3          	sb	zero,19(a3)
    341c:	00068b23          	sb	zero,22(a3)
    3420:	00068ba3          	sb	zero,23(a3)
    3424:	00068ca3          	sb	zero,25(a3)
    3428:	00e685a3          	sb	a4,11(a3)
    342c:	00068623          	sb	zero,12(a3)
    3430:	00c68da3          	sb	a2,27(a3)
    3434:	00f68f23          	sb	a5,30(a3)
    3438:	00b68fa3          	sb	a1,31(a3)
    343c:	00008067          	ret

00003440 <fatfs_lfn_create_sfn>:
    3440:	fd010113          	addi	sp,sp,-48
    3444:	02912223          	sw	s1,36(sp)
    3448:	00050493          	mv	s1,a0
    344c:	00058513          	mv	a0,a1
    3450:	02812423          	sw	s0,40(sp)
    3454:	01312e23          	sw	s3,28(sp)
    3458:	00058413          	mv	s0,a1
    345c:	02112623          	sw	ra,44(sp)
    3460:	03212023          	sw	s2,32(sp)
    3464:	fffff097          	auipc	ra,0xfffff
    3468:	f9c080e7          	jalr	-100(ra) # 2400 <strlen>
    346c:	00044783          	lbu	a5,0(s0)
    3470:	02e00993          	li	s3,46
    3474:	15378063          	beq	a5,s3,35b4 <fatfs_lfn_create_sfn+0x174>
    3478:	00b00613          	li	a2,11
    347c:	02000593          	li	a1,32
    3480:	00050913          	mv	s2,a0
    3484:	00048513          	mv	a0,s1
    3488:	fffff097          	auipc	ra,0xfffff
    348c:	f38080e7          	jalr	-200(ra) # 23c0 <memset>
    3490:	00300613          	li	a2,3
    3494:	02000593          	li	a1,32
    3498:	00c10513          	addi	a0,sp,12
    349c:	fffff097          	auipc	ra,0xfffff
    34a0:	f24080e7          	jalr	-220(ra) # 23c0 <memset>
    34a4:	fff00793          	li	a5,-1
    34a8:	00000713          	li	a4,0
    34ac:	0d274263          	blt	a4,s2,3570 <fatfs_lfn_create_sfn+0x130>
    34b0:	fff00713          	li	a4,-1
    34b4:	0ee78863          	beq	a5,a4,35a4 <fatfs_lfn_create_sfn+0x164>
    34b8:	00178713          	addi	a4,a5,1
    34bc:	00c10693          	addi	a3,sp,12
    34c0:	00478613          	addi	a2,a5,4
    34c4:	0ce61263          	bne	a2,a4,3588 <fatfs_lfn_create_sfn+0x148>
    34c8:	00000613          	li	a2,0
    34cc:	00000693          	li	a3,0
    34d0:	01900813          	li	a6,25
    34d4:	00800893          	li	a7,8
    34d8:	02f6de63          	bge	a3,a5,3514 <fatfs_lfn_create_sfn+0xd4>
    34dc:	00d40733          	add	a4,s0,a3
    34e0:	00074703          	lbu	a4,0(a4)
    34e4:	fe070513          	addi	a0,a4,-32
    34e8:	0c050263          	beqz	a0,35ac <fatfs_lfn_create_sfn+0x16c>
    34ec:	fd270593          	addi	a1,a4,-46
    34f0:	0a058e63          	beqz	a1,35ac <fatfs_lfn_create_sfn+0x16c>
    34f4:	f9f70593          	addi	a1,a4,-97
    34f8:	0ff5f593          	zext.b	a1,a1
    34fc:	00c48333          	add	t1,s1,a2
    3500:	00160613          	addi	a2,a2,1
    3504:	00b86463          	bltu	a6,a1,350c <fatfs_lfn_create_sfn+0xcc>
    3508:	0ff57713          	zext.b	a4,a0
    350c:	00e30023          	sb	a4,0(t1)
    3510:	09161e63          	bne	a2,a7,35ac <fatfs_lfn_create_sfn+0x16c>
    3514:	00c10793          	addi	a5,sp,12
    3518:	00800693          	li	a3,8
    351c:	01900513          	li	a0,25
    3520:	00b00593          	li	a1,11
    3524:	0007c703          	lbu	a4,0(a5)
    3528:	f9f70613          	addi	a2,a4,-97
    352c:	0ff67613          	zext.b	a2,a2
    3530:	00c56663          	bltu	a0,a2,353c <fatfs_lfn_create_sfn+0xfc>
    3534:	fe070713          	addi	a4,a4,-32
    3538:	0ff77713          	zext.b	a4,a4
    353c:	00d48633          	add	a2,s1,a3
    3540:	00e60023          	sb	a4,0(a2)
    3544:	00168693          	addi	a3,a3,1
    3548:	00178793          	addi	a5,a5,1
    354c:	fcb69ce3          	bne	a3,a1,3524 <fatfs_lfn_create_sfn+0xe4>
    3550:	00100513          	li	a0,1
    3554:	02c12083          	lw	ra,44(sp)
    3558:	02812403          	lw	s0,40(sp)
    355c:	02412483          	lw	s1,36(sp)
    3560:	02012903          	lw	s2,32(sp)
    3564:	01c12983          	lw	s3,28(sp)
    3568:	03010113          	addi	sp,sp,48
    356c:	00008067          	ret
    3570:	00e406b3          	add	a3,s0,a4
    3574:	0006c683          	lbu	a3,0(a3)
    3578:	01369463          	bne	a3,s3,3580 <fatfs_lfn_create_sfn+0x140>
    357c:	00070793          	mv	a5,a4
    3580:	00170713          	addi	a4,a4,1
    3584:	f29ff06f          	j	34ac <fatfs_lfn_create_sfn+0x6c>
    3588:	01275863          	bge	a4,s2,3598 <fatfs_lfn_create_sfn+0x158>
    358c:	00e405b3          	add	a1,s0,a4
    3590:	0005c583          	lbu	a1,0(a1)
    3594:	00b68023          	sb	a1,0(a3)
    3598:	00170713          	addi	a4,a4,1
    359c:	00168693          	addi	a3,a3,1
    35a0:	f25ff06f          	j	34c4 <fatfs_lfn_create_sfn+0x84>
    35a4:	00090793          	mv	a5,s2
    35a8:	f21ff06f          	j	34c8 <fatfs_lfn_create_sfn+0x88>
    35ac:	00168693          	addi	a3,a3,1
    35b0:	f29ff06f          	j	34d8 <fatfs_lfn_create_sfn+0x98>
    35b4:	00000513          	li	a0,0
    35b8:	f9dff06f          	j	3554 <fatfs_lfn_create_sfn+0x114>

000035bc <fatfs_lfn_generate_tail>:
    35bc:	000187b7          	lui	a5,0x18
    35c0:	69f78793          	addi	a5,a5,1695 # 1869f <__stacktop+0x869f>
    35c4:	16c7e463          	bltu	a5,a2,372c <fatfs_lfn_generate_tail+0x170>
    35c8:	fa010113          	addi	sp,sp,-96
    35cc:	04812c23          	sw	s0,88(sp)
    35d0:	04912a23          	sw	s1,84(sp)
    35d4:	03712e23          	sw	s7,60(sp)
    35d8:	00060413          	mv	s0,a2
    35dc:	00058b93          	mv	s7,a1
    35e0:	00c00613          	li	a2,12
    35e4:	00000593          	li	a1,0
    35e8:	00050493          	mv	s1,a0
    35ec:	00410513          	addi	a0,sp,4
    35f0:	04112e23          	sw	ra,92(sp)
    35f4:	05312623          	sw	s3,76(sp)
    35f8:	05412423          	sw	s4,72(sp)
    35fc:	05612023          	sw	s6,64(sp)
    3600:	05212823          	sw	s2,80(sp)
    3604:	05512223          	sw	s5,68(sp)
    3608:	fffff097          	auipc	ra,0xfffff
    360c:	db8080e7          	jalr	-584(ra) # 23c0 <memset>
    3610:	000065b7          	lui	a1,0x6
    3614:	07e00793          	li	a5,126
    3618:	01100613          	li	a2,17
    361c:	1d458593          	addi	a1,a1,468 # 61d4 <LEDS+0x2cc>
    3620:	01c10513          	addi	a0,sp,28
    3624:	01010993          	addi	s3,sp,16
    3628:	00f10223          	sb	a5,4(sp)
    362c:	00098a13          	mv	s4,s3
    3630:	fffff097          	auipc	ra,0xfffff
    3634:	dac080e7          	jalr	-596(ra) # 23dc <memcpy>
    3638:	00900b13          	li	s6,9
    363c:	00a00593          	li	a1,10
    3640:	00040513          	mv	a0,s0
    3644:	fffff097          	auipc	ra,0xfffff
    3648:	d18080e7          	jalr	-744(ra) # 235c <__umodsi3>
    364c:	03050793          	addi	a5,a0,48
    3650:	00278533          	add	a0,a5,sp
    3654:	fec54783          	lbu	a5,-20(a0)
    3658:	00098913          	mv	s2,s3
    365c:	00040513          	mv	a0,s0
    3660:	00a00593          	li	a1,10
    3664:	00f98023          	sb	a5,0(s3)
    3668:	00040a93          	mv	s5,s0
    366c:	fffff097          	auipc	ra,0xfffff
    3670:	ca8080e7          	jalr	-856(ra) # 2314 <__udivsi3>
    3674:	00198993          	addi	s3,s3,1
    3678:	00050413          	mv	s0,a0
    367c:	fd5b60e3          	bltu	s6,s5,363c <fatfs_lfn_generate_tail+0x80>
    3680:	00098023          	sb	zero,0(s3)
    3684:	00410713          	addi	a4,sp,4
    3688:	00090793          	mv	a5,s2
    368c:	0947f663          	bgeu	a5,s4,3718 <fatfs_lfn_generate_tail+0x15c>
    3690:	00f10713          	addi	a4,sp,15
    3694:	00000793          	li	a5,0
    3698:	00e96663          	bltu	s2,a4,36a4 <fatfs_lfn_generate_tail+0xe8>
    369c:	41490933          	sub	s2,s2,s4
    36a0:	00190793          	addi	a5,s2,1
    36a4:	03078793          	addi	a5,a5,48
    36a8:	002787b3          	add	a5,a5,sp
    36ac:	000b8593          	mv	a1,s7
    36b0:	fc078aa3          	sb	zero,-43(a5)
    36b4:	00b00613          	li	a2,11
    36b8:	00048513          	mv	a0,s1
    36bc:	fffff097          	auipc	ra,0xfffff
    36c0:	d20080e7          	jalr	-736(ra) # 23dc <memcpy>
    36c4:	00410513          	addi	a0,sp,4
    36c8:	fffff097          	auipc	ra,0xfffff
    36cc:	d38080e7          	jalr	-712(ra) # 2400 <strlen>
    36d0:	40a484b3          	sub	s1,s1,a0
    36d4:	00050613          	mv	a2,a0
    36d8:	00410593          	addi	a1,sp,4
    36dc:	00848513          	addi	a0,s1,8
    36e0:	fffff097          	auipc	ra,0xfffff
    36e4:	cfc080e7          	jalr	-772(ra) # 23dc <memcpy>
    36e8:	05c12083          	lw	ra,92(sp)
    36ec:	05812403          	lw	s0,88(sp)
    36f0:	05412483          	lw	s1,84(sp)
    36f4:	05012903          	lw	s2,80(sp)
    36f8:	04c12983          	lw	s3,76(sp)
    36fc:	04812a03          	lw	s4,72(sp)
    3700:	04412a83          	lw	s5,68(sp)
    3704:	04012b03          	lw	s6,64(sp)
    3708:	03c12b83          	lw	s7,60(sp)
    370c:	00100513          	li	a0,1
    3710:	06010113          	addi	sp,sp,96
    3714:	00008067          	ret
    3718:	0007c683          	lbu	a3,0(a5)
    371c:	00170713          	addi	a4,a4,1
    3720:	fff78793          	addi	a5,a5,-1
    3724:	00d70023          	sb	a3,0(a4)
    3728:	f65ff06f          	j	368c <fatfs_lfn_generate_tail+0xd0>
    372c:	00000513          	li	a0,0
    3730:	00008067          	ret

00003734 <fatfs_total_path_levels>:
    3734:	fff00793          	li	a5,-1
    3738:	06050263          	beqz	a0,379c <fatfs_total_path_levels+0x68>
    373c:	00054703          	lbu	a4,0(a0)
    3740:	02f00793          	li	a5,47
    3744:	00f71863          	bne	a4,a5,3754 <fatfs_total_path_levels+0x20>
    3748:	00150513          	addi	a0,a0,1
    374c:	00000793          	li	a5,0
    3750:	0400006f          	j	3790 <fatfs_total_path_levels+0x5c>
    3754:	00154703          	lbu	a4,1(a0)
    3758:	03a00793          	li	a5,58
    375c:	00f70a63          	beq	a4,a5,3770 <fatfs_total_path_levels+0x3c>
    3760:	00254683          	lbu	a3,2(a0)
    3764:	05c00713          	li	a4,92
    3768:	fff00793          	li	a5,-1
    376c:	02e69863          	bne	a3,a4,379c <fatfs_total_path_levels+0x68>
    3770:	00350513          	addi	a0,a0,3
    3774:	05c00713          	li	a4,92
    3778:	fd5ff06f          	j	374c <fatfs_total_path_levels+0x18>
    377c:	00150513          	addi	a0,a0,1
    3780:	00e68663          	beq	a3,a4,378c <fatfs_total_path_levels+0x58>
    3784:	00054683          	lbu	a3,0(a0)
    3788:	fe069ae3          	bnez	a3,377c <fatfs_total_path_levels+0x48>
    378c:	00178793          	addi	a5,a5,1
    3790:	00054683          	lbu	a3,0(a0)
    3794:	fe0698e3          	bnez	a3,3784 <fatfs_total_path_levels+0x50>
    3798:	fff78793          	addi	a5,a5,-1
    379c:	00078513          	mv	a0,a5
    37a0:	00008067          	ret

000037a4 <fatfs_get_substring>:
    37a4:	0cd05e63          	blez	a3,3880 <fatfs_get_substring+0xdc>
    37a8:	0c050c63          	beqz	a0,3880 <fatfs_get_substring+0xdc>
    37ac:	fe010113          	addi	sp,sp,-32
    37b0:	00812c23          	sw	s0,24(sp)
    37b4:	00112e23          	sw	ra,28(sp)
    37b8:	00912a23          	sw	s1,20(sp)
    37bc:	00054483          	lbu	s1,0(a0)
    37c0:	02f00793          	li	a5,47
    37c4:	00150413          	addi	s0,a0,1
    37c8:	02f48463          	beq	s1,a5,37f0 <fatfs_get_substring+0x4c>
    37cc:	00154703          	lbu	a4,1(a0)
    37d0:	03a00793          	li	a5,58
    37d4:	00f70a63          	beq	a4,a5,37e8 <fatfs_get_substring+0x44>
    37d8:	00254803          	lbu	a6,2(a0)
    37dc:	05c00713          	li	a4,92
    37e0:	fff00793          	li	a5,-1
    37e4:	04e81c63          	bne	a6,a4,383c <fatfs_get_substring+0x98>
    37e8:	00350413          	addi	s0,a0,3
    37ec:	05c00493          	li	s1,92
    37f0:	00040513          	mv	a0,s0
    37f4:	00d12623          	sw	a3,12(sp)
    37f8:	00c12423          	sw	a2,8(sp)
    37fc:	00b12223          	sw	a1,4(sp)
    3800:	fffff097          	auipc	ra,0xfffff
    3804:	c00080e7          	jalr	-1024(ra) # 2400 <strlen>
    3808:	00c12683          	lw	a3,12(sp)
    380c:	00412583          	lw	a1,4(sp)
    3810:	00812603          	lw	a2,8(sp)
    3814:	00000713          	li	a4,0
    3818:	00000813          	li	a6,0
    381c:	00000793          	li	a5,0
    3820:	fff68693          	addi	a3,a3,-1
    3824:	00e608b3          	add	a7,a2,a4
    3828:	02a7c663          	blt	a5,a0,3854 <fatfs_get_substring+0xb0>
    382c:	00088023          	sb	zero,0(a7)
    3830:	00064783          	lbu	a5,0(a2)
    3834:	0017b793          	seqz	a5,a5
    3838:	40f007b3          	neg	a5,a5
    383c:	01c12083          	lw	ra,28(sp)
    3840:	01812403          	lw	s0,24(sp)
    3844:	01412483          	lw	s1,20(sp)
    3848:	00078513          	mv	a0,a5
    384c:	02010113          	addi	sp,sp,32
    3850:	00008067          	ret
    3854:	00f40333          	add	t1,s0,a5
    3858:	00034303          	lbu	t1,0(t1)
    385c:	00931863          	bne	t1,s1,386c <fatfs_get_substring+0xc8>
    3860:	00180813          	addi	a6,a6,1
    3864:	00178793          	addi	a5,a5,1
    3868:	fbdff06f          	j	3824 <fatfs_get_substring+0x80>
    386c:	feb81ce3          	bne	a6,a1,3864 <fatfs_get_substring+0xc0>
    3870:	fed75ae3          	bge	a4,a3,3864 <fatfs_get_substring+0xc0>
    3874:	00170713          	addi	a4,a4,1
    3878:	00688023          	sb	t1,0(a7)
    387c:	fe9ff06f          	j	3864 <fatfs_get_substring+0xc0>
    3880:	fff00793          	li	a5,-1
    3884:	00078513          	mv	a0,a5
    3888:	00008067          	ret

0000388c <fatfs_split_path>:
    388c:	fd010113          	addi	sp,sp,-48
    3890:	02912223          	sw	s1,36(sp)
    3894:	03212023          	sw	s2,32(sp)
    3898:	01312e23          	sw	s3,28(sp)
    389c:	01412c23          	sw	s4,24(sp)
    38a0:	02112623          	sw	ra,44(sp)
    38a4:	02812423          	sw	s0,40(sp)
    38a8:	01512a23          	sw	s5,20(sp)
    38ac:	00050993          	mv	s3,a0
    38b0:	00058493          	mv	s1,a1
    38b4:	00060913          	mv	s2,a2
    38b8:	00068a13          	mv	s4,a3
    38bc:	00e12623          	sw	a4,12(sp)
    38c0:	00000097          	auipc	ra,0x0
    38c4:	e74080e7          	jalr	-396(ra) # 3734 <fatfs_total_path_levels>
    38c8:	fff00793          	li	a5,-1
    38cc:	02f51863          	bne	a0,a5,38fc <fatfs_split_path+0x70>
    38d0:	fff00413          	li	s0,-1
    38d4:	02c12083          	lw	ra,44(sp)
    38d8:	00040513          	mv	a0,s0
    38dc:	02812403          	lw	s0,40(sp)
    38e0:	02412483          	lw	s1,36(sp)
    38e4:	02012903          	lw	s2,32(sp)
    38e8:	01c12983          	lw	s3,28(sp)
    38ec:	01812a03          	lw	s4,24(sp)
    38f0:	01412a83          	lw	s5,20(sp)
    38f4:	03010113          	addi	sp,sp,48
    38f8:	00008067          	ret
    38fc:	00c12683          	lw	a3,12(sp)
    3900:	00050593          	mv	a1,a0
    3904:	00a12623          	sw	a0,12(sp)
    3908:	000a0613          	mv	a2,s4
    390c:	00098513          	mv	a0,s3
    3910:	00000097          	auipc	ra,0x0
    3914:	e94080e7          	jalr	-364(ra) # 37a4 <fatfs_get_substring>
    3918:	00050413          	mv	s0,a0
    391c:	fa051ae3          	bnez	a0,38d0 <fatfs_split_path+0x44>
    3920:	00c12583          	lw	a1,12(sp)
    3924:	00059663          	bnez	a1,3930 <fatfs_split_path+0xa4>
    3928:	00048023          	sb	zero,0(s1)
    392c:	fa9ff06f          	j	38d4 <fatfs_split_path+0x48>
    3930:	00098513          	mv	a0,s3
    3934:	fffff097          	auipc	ra,0xfffff
    3938:	acc080e7          	jalr	-1332(ra) # 2400 <strlen>
    393c:	00050a93          	mv	s5,a0
    3940:	000a0513          	mv	a0,s4
    3944:	fffff097          	auipc	ra,0xfffff
    3948:	abc080e7          	jalr	-1348(ra) # 2400 <strlen>
    394c:	40aa8633          	sub	a2,s5,a0
    3950:	00c95463          	bge	s2,a2,3958 <fatfs_split_path+0xcc>
    3954:	00090613          	mv	a2,s2
    3958:	00048513          	mv	a0,s1
    395c:	00098593          	mv	a1,s3
    3960:	00c12623          	sw	a2,12(sp)
    3964:	fffff097          	auipc	ra,0xfffff
    3968:	a78080e7          	jalr	-1416(ra) # 23dc <memcpy>
    396c:	00c12603          	lw	a2,12(sp)
    3970:	00c484b3          	add	s1,s1,a2
    3974:	fe048fa3          	sb	zero,-1(s1)
    3978:	f5dff06f          	j	38d4 <fatfs_split_path+0x48>

0000397c <fatfs_compare_names>:
    397c:	fd010113          	addi	sp,sp,-48
    3980:	02112623          	sw	ra,44(sp)
    3984:	03212023          	sw	s2,32(sp)
    3988:	01312e23          	sw	s3,28(sp)
    398c:	01412c23          	sw	s4,24(sp)
    3990:	01512a23          	sw	s5,20(sp)
    3994:	00058a13          	mv	s4,a1
    3998:	02812423          	sw	s0,40(sp)
    399c:	02912223          	sw	s1,36(sp)
    39a0:	01612823          	sw	s6,16(sp)
    39a4:	01712623          	sw	s7,12(sp)
    39a8:	01812423          	sw	s8,8(sp)
    39ac:	00050a93          	mv	s5,a0
    39b0:	fffff097          	auipc	ra,0xfffff
    39b4:	2bc080e7          	jalr	700(ra) # 2c6c <FileString_GetExtension>
    39b8:	00050993          	mv	s3,a0
    39bc:	000a0513          	mv	a0,s4
    39c0:	fffff097          	auipc	ra,0xfffff
    39c4:	2ac080e7          	jalr	684(ra) # 2c6c <FileString_GetExtension>
    39c8:	fff00793          	li	a5,-1
    39cc:	00050913          	mv	s2,a0
    39d0:	02f99e63          	bne	s3,a5,3a0c <fatfs_compare_names+0x90>
    39d4:	0f350063          	beq	a0,s3,3ab4 <fatfs_compare_names+0x138>
    39d8:	00000513          	li	a0,0
    39dc:	02c12083          	lw	ra,44(sp)
    39e0:	02812403          	lw	s0,40(sp)
    39e4:	02412483          	lw	s1,36(sp)
    39e8:	02012903          	lw	s2,32(sp)
    39ec:	01c12983          	lw	s3,28(sp)
    39f0:	01812a03          	lw	s4,24(sp)
    39f4:	01412a83          	lw	s5,20(sp)
    39f8:	01012b03          	lw	s6,16(sp)
    39fc:	00c12b83          	lw	s7,12(sp)
    3a00:	00812c03          	lw	s8,8(sp)
    3a04:	03010113          	addi	sp,sp,48
    3a08:	00008067          	ret
    3a0c:	fcf506e3          	beq	a0,a5,39d8 <fatfs_compare_names+0x5c>
    3a10:	00198793          	addi	a5,s3,1
    3a14:	00fa8b33          	add	s6,s5,a5
    3a18:	00050413          	mv	s0,a0
    3a1c:	00150793          	addi	a5,a0,1
    3a20:	000b0513          	mv	a0,s6
    3a24:	00fa0bb3          	add	s7,s4,a5
    3a28:	fffff097          	auipc	ra,0xfffff
    3a2c:	9d8080e7          	jalr	-1576(ra) # 2400 <strlen>
    3a30:	00050c13          	mv	s8,a0
    3a34:	000b8513          	mv	a0,s7
    3a38:	00098493          	mv	s1,s3
    3a3c:	fffff097          	auipc	ra,0xfffff
    3a40:	9c4080e7          	jalr	-1596(ra) # 2400 <strlen>
    3a44:	f8ac1ae3          	bne	s8,a0,39d8 <fatfs_compare_names+0x5c>
    3a48:	000b0513          	mv	a0,s6
    3a4c:	fffff097          	auipc	ra,0xfffff
    3a50:	9b4080e7          	jalr	-1612(ra) # 2400 <strlen>
    3a54:	00050613          	mv	a2,a0
    3a58:	000b8593          	mv	a1,s7
    3a5c:	000b0513          	mv	a0,s6
    3a60:	fffff097          	auipc	ra,0xfffff
    3a64:	19c080e7          	jalr	412(ra) # 2bfc <FileString_StrCmpNoCase>
    3a68:	f60518e3          	bnez	a0,39d8 <fatfs_compare_names+0x5c>
    3a6c:	fff48793          	addi	a5,s1,-1
    3a70:	00fa87b3          	add	a5,s5,a5
    3a74:	41378733          	sub	a4,a5,s3
    3a78:	02000693          	li	a3,32
    3a7c:	06e79263          	bne	a5,a4,3ae0 <fatfs_compare_names+0x164>
    3a80:	fff40793          	addi	a5,s0,-1
    3a84:	00fa07b3          	add	a5,s4,a5
    3a88:	41278733          	sub	a4,a5,s2
    3a8c:	02000693          	li	a3,32
    3a90:	06e79263          	bne	a5,a4,3af4 <fatfs_compare_names+0x178>
    3a94:	f53912e3          	bne	s2,s3,39d8 <fatfs_compare_names+0x5c>
    3a98:	00090613          	mv	a2,s2
    3a9c:	000a0593          	mv	a1,s4
    3aa0:	000a8513          	mv	a0,s5
    3aa4:	fffff097          	auipc	ra,0xfffff
    3aa8:	158080e7          	jalr	344(ra) # 2bfc <FileString_StrCmpNoCase>
    3aac:	00153513          	seqz	a0,a0
    3ab0:	f2dff06f          	j	39dc <fatfs_compare_names+0x60>
    3ab4:	000a8513          	mv	a0,s5
    3ab8:	fffff097          	auipc	ra,0xfffff
    3abc:	948080e7          	jalr	-1720(ra) # 2400 <strlen>
    3ac0:	00050493          	mv	s1,a0
    3ac4:	00050993          	mv	s3,a0
    3ac8:	000a0513          	mv	a0,s4
    3acc:	fffff097          	auipc	ra,0xfffff
    3ad0:	934080e7          	jalr	-1740(ra) # 2400 <strlen>
    3ad4:	00050413          	mv	s0,a0
    3ad8:	00050913          	mv	s2,a0
    3adc:	f91ff06f          	j	3a6c <fatfs_compare_names+0xf0>
    3ae0:	0007c603          	lbu	a2,0(a5)
    3ae4:	f8d61ee3          	bne	a2,a3,3a80 <fatfs_compare_names+0x104>
    3ae8:	415789b3          	sub	s3,a5,s5
    3aec:	fff78793          	addi	a5,a5,-1
    3af0:	f8dff06f          	j	3a7c <fatfs_compare_names+0x100>
    3af4:	0007c603          	lbu	a2,0(a5)
    3af8:	f8d61ee3          	bne	a2,a3,3a94 <fatfs_compare_names+0x118>
    3afc:	41478933          	sub	s2,a5,s4
    3b00:	fff78793          	addi	a5,a5,-1
    3b04:	f8dff06f          	j	3a90 <fatfs_compare_names+0x114>

00003b08 <_check_file_open>:
    3b08:	fe010113          	addi	sp,sp,-32
    3b0c:	000067b7          	lui	a5,0x6
    3b10:	00812c23          	sw	s0,24(sp)
    3b14:	4687a403          	lw	s0,1128(a5) # 6468 <_open_file_list>
    3b18:	00912a23          	sw	s1,20(sp)
    3b1c:	00112e23          	sw	ra,28(sp)
    3b20:	01212823          	sw	s2,16(sp)
    3b24:	01312623          	sw	s3,12(sp)
    3b28:	00050493          	mv	s1,a0
    3b2c:	00041663          	bnez	s0,3b38 <_check_file_open+0x30>
    3b30:	00000513          	li	a0,0
    3b34:	03c0006f          	j	3b70 <_check_file_open+0x68>
    3b38:	bc440793          	addi	a5,s0,-1084
    3b3c:	00f49663          	bne	s1,a5,3b48 <_check_file_open+0x40>
    3b40:	00442403          	lw	s0,4(s0)
    3b44:	fe9ff06f          	j	3b2c <_check_file_open+0x24>
    3b48:	01448593          	addi	a1,s1,20
    3b4c:	bd840513          	addi	a0,s0,-1064
    3b50:	00000097          	auipc	ra,0x0
    3b54:	e2c080e7          	jalr	-468(ra) # 397c <fatfs_compare_names>
    3b58:	fe0504e3          	beqz	a0,3b40 <_check_file_open+0x38>
    3b5c:	11848593          	addi	a1,s1,280
    3b60:	cdc40513          	addi	a0,s0,-804
    3b64:	00000097          	auipc	ra,0x0
    3b68:	e18080e7          	jalr	-488(ra) # 397c <fatfs_compare_names>
    3b6c:	fc050ae3          	beqz	a0,3b40 <_check_file_open+0x38>
    3b70:	01c12083          	lw	ra,28(sp)
    3b74:	01812403          	lw	s0,24(sp)
    3b78:	01412483          	lw	s1,20(sp)
    3b7c:	01012903          	lw	s2,16(sp)
    3b80:	00c12983          	lw	s3,12(sp)
    3b84:	02010113          	addi	sp,sp,32
    3b88:	00008067          	ret

00003b8c <fatfs_get_sfn_display_name>:
    3b8c:	00000713          	li	a4,0
    3b90:	02000613          	li	a2,32
    3b94:	01900813          	li	a6,25
    3b98:	0005c783          	lbu	a5,0(a1)
    3b9c:	00078663          	beqz	a5,3ba8 <fatfs_get_sfn_display_name+0x1c>
    3ba0:	ff470693          	addi	a3,a4,-12
    3ba4:	00069863          	bnez	a3,3bb4 <fatfs_get_sfn_display_name+0x28>
    3ba8:	00050023          	sb	zero,0(a0)
    3bac:	00100513          	li	a0,1
    3bb0:	00008067          	ret
    3bb4:	00158593          	addi	a1,a1,1
    3bb8:	fec780e3          	beq	a5,a2,3b98 <fatfs_get_sfn_display_name+0xc>
    3bbc:	fbf78693          	addi	a3,a5,-65
    3bc0:	0ff6f693          	zext.b	a3,a3
    3bc4:	00d86663          	bltu	a6,a3,3bd0 <fatfs_get_sfn_display_name+0x44>
    3bc8:	02078793          	addi	a5,a5,32
    3bcc:	0ff7f793          	zext.b	a5,a5
    3bd0:	00f50023          	sb	a5,0(a0)
    3bd4:	00170713          	addi	a4,a4,1
    3bd8:	00150513          	addi	a0,a0,1
    3bdc:	fbdff06f          	j	3b98 <fatfs_get_sfn_display_name+0xc>

00003be0 <fatfs_fat_init>:
    3be0:	ff010113          	addi	sp,sp,-16
    3be4:	00812423          	sw	s0,8(sp)
    3be8:	00912223          	sw	s1,4(sp)
    3bec:	00112623          	sw	ra,12(sp)
    3bf0:	fff00793          	li	a5,-1
    3bf4:	25850493          	addi	s1,a0,600
    3bf8:	00050413          	mv	s0,a0
    3bfc:	44f52c23          	sw	a5,1112(a0)
    3c00:	24052a23          	sw	zero,596(a0)
    3c04:	44052e23          	sw	zero,1116(a0)
    3c08:	20000613          	li	a2,512
    3c0c:	00048513          	mv	a0,s1
    3c10:	00000593          	li	a1,0
    3c14:	ffffe097          	auipc	ra,0xffffe
    3c18:	7ac080e7          	jalr	1964(ra) # 23c0 <memset>
    3c1c:	25442783          	lw	a5,596(s0)
    3c20:	00c12083          	lw	ra,12(sp)
    3c24:	24942a23          	sw	s1,596(s0)
    3c28:	46042023          	sw	zero,1120(s0)
    3c2c:	46f42223          	sw	a5,1124(s0)
    3c30:	00812403          	lw	s0,8(sp)
    3c34:	00412483          	lw	s1,4(sp)
    3c38:	01010113          	addi	sp,sp,16
    3c3c:	00008067          	ret

00003c40 <fatfs_init>:
    3c40:	fd010113          	addi	sp,sp,-48
    3c44:	02812423          	sw	s0,40(sp)
    3c48:	02112623          	sw	ra,44(sp)
    3c4c:	02912223          	sw	s1,36(sp)
    3c50:	03212023          	sw	s2,32(sp)
    3c54:	01312e23          	sw	s3,28(sp)
    3c58:	fff00793          	li	a5,-1
    3c5c:	24f52223          	sw	a5,580(a0)
    3c60:	24052423          	sw	zero,584(a0)
    3c64:	02052223          	sw	zero,36(a0)
    3c68:	00050413          	mv	s0,a0
    3c6c:	00000097          	auipc	ra,0x0
    3c70:	f74080e7          	jalr	-140(ra) # 3be0 <fatfs_fat_init>
    3c74:	03442783          	lw	a5,52(s0)
    3c78:	02079463          	bnez	a5,3ca0 <fatfs_init+0x60>
    3c7c:	fff00713          	li	a4,-1
    3c80:	02c12083          	lw	ra,44(sp)
    3c84:	02812403          	lw	s0,40(sp)
    3c88:	02412483          	lw	s1,36(sp)
    3c8c:	02012903          	lw	s2,32(sp)
    3c90:	01c12983          	lw	s3,28(sp)
    3c94:	00070513          	mv	a0,a4
    3c98:	03010113          	addi	sp,sp,48
    3c9c:	00008067          	ret
    3ca0:	04440593          	addi	a1,s0,68
    3ca4:	00100613          	li	a2,1
    3ca8:	00000513          	li	a0,0
    3cac:	00b12623          	sw	a1,12(sp)
    3cb0:	000780e7          	jalr	a5
    3cb4:	fc0504e3          	beqz	a0,3c7c <fatfs_init+0x3c>
    3cb8:	24244703          	lbu	a4,578(s0)
    3cbc:	05500793          	li	a5,85
    3cc0:	00c12583          	lw	a1,12(sp)
    3cc4:	00f70663          	beq	a4,a5,3cd0 <fatfs_init+0x90>
    3cc8:	ffd00713          	li	a4,-3
    3ccc:	fb5ff06f          	j	3c80 <fatfs_init+0x40>
    3cd0:	24344703          	lbu	a4,579(s0)
    3cd4:	0aa00793          	li	a5,170
    3cd8:	fef718e3          	bne	a4,a5,3cc8 <fatfs_init+0x88>
    3cdc:	20644783          	lbu	a5,518(s0)
    3ce0:	00600713          	li	a4,6
    3ce4:	02f76463          	bltu	a4,a5,3d0c <fatfs_init+0xcc>
    3ce8:	00400713          	li	a4,4
    3cec:	00f76663          	bltu	a4,a5,3cf8 <fatfs_init+0xb8>
    3cf0:	00000513          	li	a0,0
    3cf4:	02078663          	beqz	a5,3d20 <fatfs_init+0xe0>
    3cf8:	20c45503          	lhu	a0,524(s0)
    3cfc:	20a45783          	lhu	a5,522(s0)
    3d00:	01051513          	slli	a0,a0,0x10
    3d04:	00f56533          	or	a0,a0,a5
    3d08:	0180006f          	j	3d20 <fatfs_init+0xe0>
    3d0c:	00c00713          	li	a4,12
    3d10:	12f76663          	bltu	a4,a5,3e3c <fatfs_init+0x1fc>
    3d14:	00a00713          	li	a4,10
    3d18:	00000513          	li	a0,0
    3d1c:	fcf76ee3          	bltu	a4,a5,3cf8 <fatfs_init+0xb8>
    3d20:	03442783          	lw	a5,52(s0)
    3d24:	00a42e23          	sw	a0,28(s0)
    3d28:	00100613          	li	a2,1
    3d2c:	000780e7          	jalr	a5
    3d30:	f40506e3          	beqz	a0,3c7c <fatfs_init+0x3c>
    3d34:	05044783          	lbu	a5,80(s0)
    3d38:	04f44703          	lbu	a4,79(s0)
    3d3c:	20000693          	li	a3,512
    3d40:	00879793          	slli	a5,a5,0x8
    3d44:	00e7e7b3          	or	a5,a5,a4
    3d48:	ffe00713          	li	a4,-2
    3d4c:	f2d79ae3          	bne	a5,a3,3c80 <fatfs_init+0x40>
    3d50:	05644483          	lbu	s1,86(s0)
    3d54:	05544783          	lbu	a5,85(s0)
    3d58:	05144983          	lbu	s3,81(s0)
    3d5c:	00849493          	slli	s1,s1,0x8
    3d60:	05a45583          	lhu	a1,90(s0)
    3d64:	00f4e4b3          	or	s1,s1,a5
    3d68:	01340023          	sb	s3,0(s0)
    3d6c:	02941423          	sh	s1,40(s0)
    3d70:	05245903          	lhu	s2,82(s0)
    3d74:	05444503          	lbu	a0,84(s0)
    3d78:	00059463          	bnez	a1,3d80 <fatfs_init+0x140>
    3d7c:	06842583          	lw	a1,104(s0)
    3d80:	07042783          	lw	a5,112(s0)
    3d84:	02b42023          	sw	a1,32(s0)
    3d88:	00549493          	slli	s1,s1,0x5
    3d8c:	00f42423          	sw	a5,8(s0)
    3d90:	07445783          	lhu	a5,116(s0)
    3d94:	1ff48493          	addi	s1,s1,511
    3d98:	4094d493          	srai	s1,s1,0x9
    3d9c:	00f41c23          	sh	a5,24(s0)
    3da0:	fffff097          	auipc	ra,0xfffff
    3da4:	dc4080e7          	jalr	-572(ra) # 2b64 <__mulsi3>
    3da8:	00a907b3          	add	a5,s2,a0
    3dac:	00f42623          	sw	a5,12(s0)
    3db0:	01c42783          	lw	a5,28(s0)
    3db4:	24245703          	lhu	a4,578(s0)
    3db8:	00942823          	sw	s1,16(s0)
    3dbc:	00f907b3          	add	a5,s2,a5
    3dc0:	00f42a23          	sw	a5,20(s0)
    3dc4:	00f507b3          	add	a5,a0,a5
    3dc8:	00f42223          	sw	a5,4(s0)
    3dcc:	0000b7b7          	lui	a5,0xb
    3dd0:	a5578793          	addi	a5,a5,-1451 # aa55 <_files+0x3aad>
    3dd4:	eef71ae3          	bne	a4,a5,3cc8 <fatfs_init+0x88>
    3dd8:	05844783          	lbu	a5,88(s0)
    3ddc:	05744703          	lbu	a4,87(s0)
    3de0:	00879793          	slli	a5,a5,0x8
    3de4:	00e7e7b3          	or	a5,a5,a4
    3de8:	00079463          	bnez	a5,3df0 <fatfs_init+0x1b0>
    3dec:	06442783          	lw	a5,100(s0)
    3df0:	ffb00713          	li	a4,-5
    3df4:	e80986e3          	beqz	s3,3c80 <fatfs_init+0x40>
    3df8:	00990933          	add	s2,s2,s1
    3dfc:	00a90533          	add	a0,s2,a0
    3e00:	40a78533          	sub	a0,a5,a0
    3e04:	00098593          	mv	a1,s3
    3e08:	ffffe097          	auipc	ra,0xffffe
    3e0c:	50c080e7          	jalr	1292(ra) # 2314 <__udivsi3>
    3e10:	000017b7          	lui	a5,0x1
    3e14:	ff478793          	addi	a5,a5,-12 # ff4 <run_audio_player+0x910>
    3e18:	ffb00713          	li	a4,-5
    3e1c:	e6a7f2e3          	bgeu	a5,a0,3c80 <fatfs_init+0x40>
    3e20:	000107b7          	lui	a5,0x10
    3e24:	ff478793          	addi	a5,a5,-12 # fff4 <_files+0x904c>
    3e28:	02a7e663          	bltu	a5,a0,3e54 <fatfs_init+0x214>
    3e2c:	00042423          	sw	zero,8(s0)
    3e30:	02042823          	sw	zero,48(s0)
    3e34:	00000713          	li	a4,0
    3e38:	e49ff06f          	j	3c80 <fatfs_init+0x40>
    3e3c:	ff278793          	addi	a5,a5,-14
    3e40:	0ff7f793          	zext.b	a5,a5
    3e44:	00100713          	li	a4,1
    3e48:	00000513          	li	a0,0
    3e4c:	eaf776e3          	bgeu	a4,a5,3cf8 <fatfs_init+0xb8>
    3e50:	ed1ff06f          	j	3d20 <fatfs_init+0xe0>
    3e54:	00100793          	li	a5,1
    3e58:	02f42823          	sw	a5,48(s0)
    3e5c:	fd9ff06f          	j	3e34 <fatfs_init+0x1f4>

00003e60 <fl_attach_media>:
    3e60:	000067b7          	lui	a5,0x6
    3e64:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    3e68:	fe010113          	addi	sp,sp,-32
    3e6c:	00812c23          	sw	s0,24(sp)
    3e70:	00112e23          	sw	ra,28(sp)
    3e74:	00050413          	mv	s0,a0
    3e78:	00079a63          	bnez	a5,3e8c <fl_attach_media+0x2c>
    3e7c:	00b12623          	sw	a1,12(sp)
    3e80:	fffff097          	auipc	ra,0xfffff
    3e84:	178080e7          	jalr	376(ra) # 2ff8 <fl_init>
    3e88:	00c12583          	lw	a1,12(sp)
    3e8c:	000077b7          	lui	a5,0x7
    3e90:	b4078513          	addi	a0,a5,-1216 # 6b40 <_fs>
    3e94:	02b52c23          	sw	a1,56(a0)
    3e98:	02852a23          	sw	s0,52(a0)
    3e9c:	00000097          	auipc	ra,0x0
    3ea0:	da4080e7          	jalr	-604(ra) # 3c40 <fatfs_init>
    3ea4:	00050593          	mv	a1,a0
    3ea8:	02050863          	beqz	a0,3ed8 <fl_attach_media+0x78>
    3eac:	00a12623          	sw	a0,12(sp)
    3eb0:	00006537          	lui	a0,0x6
    3eb4:	1e850513          	addi	a0,a0,488 # 61e8 <LEDS+0x2e0>
    3eb8:	fffff097          	auipc	ra,0xfffff
    3ebc:	b38080e7          	jalr	-1224(ra) # 29f0 <printf>
    3ec0:	00c12583          	lw	a1,12(sp)
    3ec4:	01c12083          	lw	ra,28(sp)
    3ec8:	01812403          	lw	s0,24(sp)
    3ecc:	00058513          	mv	a0,a1
    3ed0:	02010113          	addi	sp,sp,32
    3ed4:	00008067          	ret
    3ed8:	000067b7          	lui	a5,0x6
    3edc:	00100713          	li	a4,1
    3ee0:	46e7a823          	sw	a4,1136(a5) # 6470 <_filelib_valid>
    3ee4:	fe1ff06f          	j	3ec4 <fl_attach_media+0x64>

00003ee8 <fatfs_fat_purge>:
    3ee8:	25452583          	lw	a1,596(a0)
    3eec:	fe010113          	addi	sp,sp,-32
    3ef0:	00812c23          	sw	s0,24(sp)
    3ef4:	00112e23          	sw	ra,28(sp)
    3ef8:	00050413          	mv	s0,a0
    3efc:	00059663          	bnez	a1,3f08 <fatfs_fat_purge+0x20>
    3f00:	00100513          	li	a0,1
    3f04:	02c0006f          	j	3f30 <fatfs_fat_purge+0x48>
    3f08:	2045a783          	lw	a5,516(a1)
    3f0c:	00079663          	bnez	a5,3f18 <fatfs_fat_purge+0x30>
    3f10:	20c5a583          	lw	a1,524(a1)
    3f14:	fe9ff06f          	j	3efc <fatfs_fat_purge+0x14>
    3f18:	00040513          	mv	a0,s0
    3f1c:	00b12623          	sw	a1,12(sp)
    3f20:	fffff097          	auipc	ra,0xfffff
    3f24:	d78080e7          	jalr	-648(ra) # 2c98 <fatfs_fat_writeback>
    3f28:	00c12583          	lw	a1,12(sp)
    3f2c:	fe0512e3          	bnez	a0,3f10 <fatfs_fat_purge+0x28>
    3f30:	01c12083          	lw	ra,28(sp)
    3f34:	01812403          	lw	s0,24(sp)
    3f38:	02010113          	addi	sp,sp,32
    3f3c:	00008067          	ret

00003f40 <fatfs_find_next_cluster>:
    3f40:	ff010113          	addi	sp,sp,-16
    3f44:	00812423          	sw	s0,8(sp)
    3f48:	01212023          	sw	s2,0(sp)
    3f4c:	00112623          	sw	ra,12(sp)
    3f50:	00912223          	sw	s1,4(sp)
    3f54:	00050913          	mv	s2,a0
    3f58:	00200413          	li	s0,2
    3f5c:	00058463          	beqz	a1,3f64 <fatfs_find_next_cluster+0x24>
    3f60:	00058413          	mv	s0,a1
    3f64:	03092783          	lw	a5,48(s2)
    3f68:	00745493          	srli	s1,s0,0x7
    3f6c:	00079463          	bnez	a5,3f74 <fatfs_find_next_cluster+0x34>
    3f70:	00845493          	srli	s1,s0,0x8
    3f74:	01492583          	lw	a1,20(s2)
    3f78:	00090513          	mv	a0,s2
    3f7c:	00b485b3          	add	a1,s1,a1
    3f80:	fffff097          	auipc	ra,0xfffff
    3f84:	d9c080e7          	jalr	-612(ra) # 2d1c <fatfs_fat_read_sector>
    3f88:	00050793          	mv	a5,a0
    3f8c:	fff00513          	li	a0,-1
    3f90:	04078863          	beqz	a5,3fe0 <fatfs_find_next_cluster+0xa0>
    3f94:	03092703          	lw	a4,48(s2)
    3f98:	2087a783          	lw	a5,520(a5)
    3f9c:	04071e63          	bnez	a4,3ff8 <fatfs_find_next_cluster+0xb8>
    3fa0:	00849493          	slli	s1,s1,0x8
    3fa4:	40940433          	sub	s0,s0,s1
    3fa8:	00141413          	slli	s0,s0,0x1
    3fac:	01041413          	slli	s0,s0,0x10
    3fb0:	01045413          	srli	s0,s0,0x10
    3fb4:	008787b3          	add	a5,a5,s0
    3fb8:	0017c503          	lbu	a0,1(a5)
    3fbc:	0007c783          	lbu	a5,0(a5)
    3fc0:	00851513          	slli	a0,a0,0x8
    3fc4:	00f50533          	add	a0,a0,a5
    3fc8:	ffff07b7          	lui	a5,0xffff0
    3fcc:	00878793          	addi	a5,a5,8 # ffff0008 <__stacktop+0xfffe0008>
    3fd0:	00f507b3          	add	a5,a0,a5
    3fd4:	00700713          	li	a4,7
    3fd8:	00f76463          	bltu	a4,a5,3fe0 <fatfs_find_next_cluster+0xa0>
    3fdc:	fff00513          	li	a0,-1
    3fe0:	00c12083          	lw	ra,12(sp)
    3fe4:	00812403          	lw	s0,8(sp)
    3fe8:	00412483          	lw	s1,4(sp)
    3fec:	00012903          	lw	s2,0(sp)
    3ff0:	01010113          	addi	sp,sp,16
    3ff4:	00008067          	ret
    3ff8:	00749493          	slli	s1,s1,0x7
    3ffc:	40940433          	sub	s0,s0,s1
    4000:	00241413          	slli	s0,s0,0x2
    4004:	01041413          	slli	s0,s0,0x10
    4008:	01045413          	srli	s0,s0,0x10
    400c:	008787b3          	add	a5,a5,s0
    4010:	0037c503          	lbu	a0,3(a5)
    4014:	0027c703          	lbu	a4,2(a5)
    4018:	01851513          	slli	a0,a0,0x18
    401c:	01071713          	slli	a4,a4,0x10
    4020:	00e50533          	add	a0,a0,a4
    4024:	0007c703          	lbu	a4,0(a5)
    4028:	0017c783          	lbu	a5,1(a5)
    402c:	00e50533          	add	a0,a0,a4
    4030:	00879793          	slli	a5,a5,0x8
    4034:	00f50533          	add	a0,a0,a5
    4038:	00451513          	slli	a0,a0,0x4
    403c:	00455513          	srli	a0,a0,0x4
    4040:	f00007b7          	lui	a5,0xf0000
    4044:	f89ff06f          	j	3fcc <fatfs_find_next_cluster+0x8c>

00004048 <fatfs_sector_reader>:
    4048:	03052783          	lw	a5,48(a0)
    404c:	fe010113          	addi	sp,sp,-32
    4050:	00812c23          	sw	s0,24(sp)
    4054:	01212823          	sw	s2,16(sp)
    4058:	01512223          	sw	s5,4(sp)
    405c:	00112e23          	sw	ra,28(sp)
    4060:	00912a23          	sw	s1,20(sp)
    4064:	01312623          	sw	s3,12(sp)
    4068:	01412423          	sw	s4,8(sp)
    406c:	01612023          	sw	s6,0(sp)
    4070:	00f5e7b3          	or	a5,a1,a5
    4074:	00050413          	mv	s0,a0
    4078:	00060913          	mv	s2,a2
    407c:	00068a93          	mv	s5,a3
    4080:	08079063          	bnez	a5,4100 <fatfs_sector_reader+0xb8>
    4084:	01052783          	lw	a5,16(a0)
    4088:	02f66863          	bltu	a2,a5,40b8 <fatfs_sector_reader+0x70>
    408c:	00000513          	li	a0,0
    4090:	01c12083          	lw	ra,28(sp)
    4094:	01812403          	lw	s0,24(sp)
    4098:	01412483          	lw	s1,20(sp)
    409c:	01012903          	lw	s2,16(sp)
    40a0:	00c12983          	lw	s3,12(sp)
    40a4:	00812a03          	lw	s4,8(sp)
    40a8:	00412a83          	lw	s5,4(sp)
    40ac:	00012b03          	lw	s6,0(sp)
    40b0:	02010113          	addi	sp,sp,32
    40b4:	00008067          	ret
    40b8:	01c52503          	lw	a0,28(a0)
    40bc:	00c42783          	lw	a5,12(s0)
    40c0:	00f50533          	add	a0,a0,a5
    40c4:	01250533          	add	a0,a0,s2
    40c8:	0a0a8663          	beqz	s5,4174 <fatfs_sector_reader+0x12c>
    40cc:	03442783          	lw	a5,52(s0)
    40d0:	00100613          	li	a2,1
    40d4:	000a8593          	mv	a1,s5
    40d8:	01812403          	lw	s0,24(sp)
    40dc:	01c12083          	lw	ra,28(sp)
    40e0:	01412483          	lw	s1,20(sp)
    40e4:	01012903          	lw	s2,16(sp)
    40e8:	00c12983          	lw	s3,12(sp)
    40ec:	00812a03          	lw	s4,8(sp)
    40f0:	00412a83          	lw	s5,4(sp)
    40f4:	00012b03          	lw	s6,0(sp)
    40f8:	02010113          	addi	sp,sp,32
    40fc:	00078067          	jr	a5 # f0000000 <__stacktop+0xefff0000>
    4100:	00054783          	lbu	a5,0(a0)
    4104:	00058493          	mv	s1,a1
    4108:	00060513          	mv	a0,a2
    410c:	00078593          	mv	a1,a5
    4110:	00078a13          	mv	s4,a5
    4114:	ffffe097          	auipc	ra,0xffffe
    4118:	200080e7          	jalr	512(ra) # 2314 <__udivsi3>
    411c:	00050b13          	mv	s6,a0
    4120:	00000993          	li	s3,0
    4124:	03699a63          	bne	s3,s6,4158 <fatfs_sector_reader+0x110>
    4128:	fff00793          	li	a5,-1
    412c:	f6f480e3          	beq	s1,a5,408c <fatfs_sector_reader+0x44>
    4130:	000a0593          	mv	a1,s4
    4134:	00090513          	mv	a0,s2
    4138:	ffffe097          	auipc	ra,0xffffe
    413c:	224080e7          	jalr	548(ra) # 235c <__umodsi3>
    4140:	00050913          	mv	s2,a0
    4144:	00048593          	mv	a1,s1
    4148:	00040513          	mv	a0,s0
    414c:	fffff097          	auipc	ra,0xfffff
    4150:	d7c080e7          	jalr	-644(ra) # 2ec8 <fatfs_lba_of_cluster>
    4154:	f71ff06f          	j	40c4 <fatfs_sector_reader+0x7c>
    4158:	00048593          	mv	a1,s1
    415c:	00040513          	mv	a0,s0
    4160:	00000097          	auipc	ra,0x0
    4164:	de0080e7          	jalr	-544(ra) # 3f40 <fatfs_find_next_cluster>
    4168:	00050493          	mv	s1,a0
    416c:	00198993          	addi	s3,s3,1
    4170:	fb5ff06f          	j	4124 <fatfs_sector_reader+0xdc>
    4174:	24442783          	lw	a5,580(s0)
    4178:	00a78c63          	beq	a5,a0,4190 <fatfs_sector_reader+0x148>
    417c:	03442783          	lw	a5,52(s0)
    4180:	24a42223          	sw	a0,580(s0)
    4184:	00100613          	li	a2,1
    4188:	04440593          	addi	a1,s0,68
    418c:	f4dff06f          	j	40d8 <fatfs_sector_reader+0x90>
    4190:	00100513          	li	a0,1
    4194:	efdff06f          	j	4090 <fatfs_sector_reader+0x48>

00004198 <fatfs_get_file_entry>:
    4198:	eb010113          	addi	sp,sp,-336
    419c:	14812423          	sw	s0,328(sp)
    41a0:	14912223          	sw	s1,324(sp)
    41a4:	13312e23          	sw	s3,316(sp)
    41a8:	13712623          	sw	s7,300(sp)
    41ac:	13812423          	sw	s8,296(sp)
    41b0:	13912223          	sw	s9,292(sp)
    41b4:	14112623          	sw	ra,332(sp)
    41b8:	15212023          	sw	s2,320(sp)
    41bc:	13412c23          	sw	s4,312(sp)
    41c0:	13512a23          	sw	s5,308(sp)
    41c4:	13612823          	sw	s6,304(sp)
    41c8:	00050993          	mv	s3,a0
    41cc:	00058c93          	mv	s9,a1
    41d0:	00060b93          	mv	s7,a2
    41d4:	00068c13          	mv	s8,a3
    41d8:	10010ea3          	sb	zero,285(sp)
    41dc:	01810413          	addi	s0,sp,24
    41e0:	11c10493          	addi	s1,sp,284
    41e4:	00040513          	mv	a0,s0
    41e8:	00d00613          	li	a2,13
    41ec:	00000593          	li	a1,0
    41f0:	00d40413          	addi	s0,s0,13
    41f4:	ffffe097          	auipc	ra,0xffffe
    41f8:	1cc080e7          	jalr	460(ra) # 23c0 <memset>
    41fc:	fe9414e3          	bne	s0,s1,41e4 <fatfs_get_file_entry+0x4c>
    4200:	00000493          	li	s1,0
    4204:	24498a13          	addi	s4,s3,580
    4208:	00810913          	addi	s2,sp,8
    420c:	00800a93          	li	s5,8
    4210:	02e00b13          	li	s6,46
    4214:	00000693          	li	a3,0
    4218:	00048613          	mv	a2,s1
    421c:	000c8593          	mv	a1,s9
    4220:	00098513          	mv	a0,s3
    4224:	00000097          	auipc	ra,0x0
    4228:	e24080e7          	jalr	-476(ra) # 4048 <fatfs_sector_reader>
    422c:	08050c63          	beqz	a0,42c4 <fatfs_get_file_entry+0x12c>
    4230:	00148493          	addi	s1,s1,1
    4234:	04498413          	addi	s0,s3,68
    4238:	00040513          	mv	a0,s0
    423c:	fffff097          	auipc	ra,0xfffff
    4240:	f34080e7          	jalr	-204(ra) # 3170 <fatfs_entry_lfn_text>
    4244:	02050063          	beqz	a0,4264 <fatfs_get_file_entry+0xcc>
    4248:	00040593          	mv	a1,s0
    424c:	01810513          	addi	a0,sp,24
    4250:	fffff097          	auipc	ra,0xfffff
    4254:	e18080e7          	jalr	-488(ra) # 3068 <fatfs_lfn_cache_entry>
    4258:	02040413          	addi	s0,s0,32
    425c:	fd441ee3          	bne	s0,s4,4238 <fatfs_get_file_entry+0xa0>
    4260:	fb5ff06f          	j	4214 <fatfs_get_file_entry+0x7c>
    4264:	00040513          	mv	a0,s0
    4268:	fffff097          	auipc	ra,0xfffff
    426c:	f1c080e7          	jalr	-228(ra) # 3184 <fatfs_entry_lfn_invalid>
    4270:	00050663          	beqz	a0,427c <fatfs_get_file_entry+0xe4>
    4274:	10010ea3          	sb	zero,285(sp)
    4278:	fe1ff06f          	j	4258 <fatfs_get_file_entry+0xc0>
    427c:	00040593          	mv	a1,s0
    4280:	01810513          	addi	a0,sp,24
    4284:	fffff097          	auipc	ra,0xfffff
    4288:	f34080e7          	jalr	-204(ra) # 31b8 <fatfs_entry_lfn_exists>
    428c:	06050663          	beqz	a0,42f8 <fatfs_get_file_entry+0x160>
    4290:	01810513          	addi	a0,sp,24
    4294:	fffff097          	auipc	ra,0xfffff
    4298:	ea0080e7          	jalr	-352(ra) # 3134 <fatfs_lfn_cache_get>
    429c:	000b8593          	mv	a1,s7
    42a0:	fffff097          	auipc	ra,0xfffff
    42a4:	6dc080e7          	jalr	1756(ra) # 397c <fatfs_compare_names>
    42a8:	fc0506e3          	beqz	a0,4274 <fatfs_get_file_entry+0xdc>
    42ac:	02000613          	li	a2,32
    42b0:	00040593          	mv	a1,s0
    42b4:	000c0513          	mv	a0,s8
    42b8:	ffffe097          	auipc	ra,0xffffe
    42bc:	124080e7          	jalr	292(ra) # 23dc <memcpy>
    42c0:	00100513          	li	a0,1
    42c4:	14c12083          	lw	ra,332(sp)
    42c8:	14812403          	lw	s0,328(sp)
    42cc:	14412483          	lw	s1,324(sp)
    42d0:	14012903          	lw	s2,320(sp)
    42d4:	13c12983          	lw	s3,316(sp)
    42d8:	13812a03          	lw	s4,312(sp)
    42dc:	13412a83          	lw	s5,308(sp)
    42e0:	13012b03          	lw	s6,304(sp)
    42e4:	12c12b83          	lw	s7,300(sp)
    42e8:	12812c03          	lw	s8,296(sp)
    42ec:	12412c83          	lw	s9,292(sp)
    42f0:	15010113          	addi	sp,sp,336
    42f4:	00008067          	ret
    42f8:	00040513          	mv	a0,s0
    42fc:	fffff097          	auipc	ra,0xfffff
    4300:	f0c080e7          	jalr	-244(ra) # 3208 <fatfs_entry_sfn_only>
    4304:	f4050ae3          	beqz	a0,4258 <fatfs_get_file_entry+0xc0>
    4308:	00d00613          	li	a2,13
    430c:	00000593          	li	a1,0
    4310:	00090513          	mv	a0,s2
    4314:	ffffe097          	auipc	ra,0xffffe
    4318:	0ac080e7          	jalr	172(ra) # 23c0 <memset>
    431c:	00000793          	li	a5,0
    4320:	00f406b3          	add	a3,s0,a5
    4324:	0006c683          	lbu	a3,0(a3)
    4328:	00f90733          	add	a4,s2,a5
    432c:	00178793          	addi	a5,a5,1
    4330:	00d70023          	sb	a3,0(a4)
    4334:	ff5796e3          	bne	a5,s5,4320 <fatfs_get_file_entry+0x188>
    4338:	00844703          	lbu	a4,8(s0)
    433c:	00944783          	lbu	a5,9(s0)
    4340:	00a44683          	lbu	a3,10(s0)
    4344:	00e108a3          	sb	a4,17(sp)
    4348:	00f10923          	sb	a5,18(sp)
    434c:	fe070713          	addi	a4,a4,-32
    4350:	fe078793          	addi	a5,a5,-32
    4354:	00f037b3          	snez	a5,a5
    4358:	00e03733          	snez	a4,a4
    435c:	00d109a3          	sb	a3,19(sp)
    4360:	00e7e7b3          	or	a5,a5,a4
    4364:	00079863          	bnez	a5,4374 <fatfs_get_file_entry+0x1dc>
    4368:	fe068693          	addi	a3,a3,-32
    436c:	02000793          	li	a5,32
    4370:	00068a63          	beqz	a3,4384 <fatfs_get_file_entry+0x1ec>
    4374:	00814703          	lbu	a4,8(sp)
    4378:	02e00793          	li	a5,46
    437c:	01671463          	bne	a4,s6,4384 <fatfs_get_file_entry+0x1ec>
    4380:	02000793          	li	a5,32
    4384:	00f10823          	sb	a5,16(sp)
    4388:	000b8593          	mv	a1,s7
    438c:	00090513          	mv	a0,s2
    4390:	f11ff06f          	j	42a0 <fatfs_get_file_entry+0x108>

00004394 <_open_directory>:
    4394:	eb010113          	addi	sp,sp,-336
    4398:	15212023          	sw	s2,320(sp)
    439c:	00007937          	lui	s2,0x7
    43a0:	b4090913          	addi	s2,s2,-1216 # 6b40 <_fs>
    43a4:	14812423          	sw	s0,328(sp)
    43a8:	00892403          	lw	s0,8(s2)
    43ac:	14912223          	sw	s1,324(sp)
    43b0:	13312e23          	sw	s3,316(sp)
    43b4:	13412c23          	sw	s4,312(sp)
    43b8:	13512a23          	sw	s5,308(sp)
    43bc:	13612823          	sw	s6,304(sp)
    43c0:	14112623          	sw	ra,332(sp)
    43c4:	00050a13          	mv	s4,a0
    43c8:	00058a93          	mv	s5,a1
    43cc:	fffff097          	auipc	ra,0xfffff
    43d0:	368080e7          	jalr	872(ra) # 3734 <fatfs_total_path_levels>
    43d4:	00050b13          	mv	s6,a0
    43d8:	00000493          	li	s1,0
    43dc:	fff00993          	li	s3,-1
    43e0:	009b5863          	bge	s6,s1,43f0 <_open_directory+0x5c>
    43e4:	008aa023          	sw	s0,0(s5)
    43e8:	00100513          	li	a0,1
    43ec:	0240006f          	j	4410 <_open_directory+0x7c>
    43f0:	10400693          	li	a3,260
    43f4:	02c10613          	addi	a2,sp,44
    43f8:	00048593          	mv	a1,s1
    43fc:	000a0513          	mv	a0,s4
    4400:	fffff097          	auipc	ra,0xfffff
    4404:	3a4080e7          	jalr	932(ra) # 37a4 <fatfs_get_substring>
    4408:	03351863          	bne	a0,s3,4438 <_open_directory+0xa4>
    440c:	00000513          	li	a0,0
    4410:	14c12083          	lw	ra,332(sp)
    4414:	14812403          	lw	s0,328(sp)
    4418:	14412483          	lw	s1,324(sp)
    441c:	14012903          	lw	s2,320(sp)
    4420:	13c12983          	lw	s3,316(sp)
    4424:	13812a03          	lw	s4,312(sp)
    4428:	13412a83          	lw	s5,308(sp)
    442c:	13012b03          	lw	s6,304(sp)
    4430:	15010113          	addi	sp,sp,336
    4434:	00008067          	ret
    4438:	00c10693          	addi	a3,sp,12
    443c:	02c10613          	addi	a2,sp,44
    4440:	00040593          	mv	a1,s0
    4444:	00090513          	mv	a0,s2
    4448:	00000097          	auipc	ra,0x0
    444c:	d50080e7          	jalr	-688(ra) # 4198 <fatfs_get_file_entry>
    4450:	fa050ee3          	beqz	a0,440c <_open_directory+0x78>
    4454:	01714783          	lbu	a5,23(sp)
    4458:	0107f793          	andi	a5,a5,16
    445c:	fa0788e3          	beqz	a5,440c <_open_directory+0x78>
    4460:	02015403          	lhu	s0,32(sp)
    4464:	02615783          	lhu	a5,38(sp)
    4468:	00148493          	addi	s1,s1,1
    446c:	01041413          	slli	s0,s0,0x10
    4470:	00f40433          	add	s0,s0,a5
    4474:	f6dff06f          	j	43e0 <_open_directory+0x4c>

00004478 <fl_opendir>:
    4478:	fe010113          	addi	sp,sp,-32
    447c:	fff00793          	li	a5,-1
    4480:	00f12623          	sw	a5,12(sp)
    4484:	000067b7          	lui	a5,0x6
    4488:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    448c:	00812c23          	sw	s0,24(sp)
    4490:	01212823          	sw	s2,16(sp)
    4494:	00112e23          	sw	ra,28(sp)
    4498:	00912a23          	sw	s1,20(sp)
    449c:	00050913          	mv	s2,a0
    44a0:	00058413          	mv	s0,a1
    44a4:	00079663          	bnez	a5,44b0 <fl_opendir+0x38>
    44a8:	fffff097          	auipc	ra,0xfffff
    44ac:	b50080e7          	jalr	-1200(ra) # 2ff8 <fl_init>
    44b0:	000074b7          	lui	s1,0x7
    44b4:	b4048493          	addi	s1,s1,-1216 # 6b40 <_fs>
    44b8:	03c4a783          	lw	a5,60(s1)
    44bc:	00078463          	beqz	a5,44c4 <fl_opendir+0x4c>
    44c0:	000780e7          	jalr	a5
    44c4:	00090513          	mv	a0,s2
    44c8:	fffff097          	auipc	ra,0xfffff
    44cc:	26c080e7          	jalr	620(ra) # 3734 <fatfs_total_path_levels>
    44d0:	fff00793          	li	a5,-1
    44d4:	02f51063          	bne	a0,a5,44f4 <fl_opendir+0x7c>
    44d8:	0084a783          	lw	a5,8(s1)
    44dc:	00f12623          	sw	a5,12(sp)
    44e0:	00c12783          	lw	a5,12(sp)
    44e4:	00042023          	sw	zero,0(s0)
    44e8:	00040423          	sb	zero,8(s0)
    44ec:	00f42223          	sw	a5,4(s0)
    44f0:	0180006f          	j	4508 <fl_opendir+0x90>
    44f4:	00c10593          	addi	a1,sp,12
    44f8:	00090513          	mv	a0,s2
    44fc:	00000097          	auipc	ra,0x0
    4500:	e98080e7          	jalr	-360(ra) # 4394 <_open_directory>
    4504:	fc051ee3          	bnez	a0,44e0 <fl_opendir+0x68>
    4508:	0404a783          	lw	a5,64(s1)
    450c:	00078463          	beqz	a5,4514 <fl_opendir+0x9c>
    4510:	000780e7          	jalr	a5
    4514:	00c12703          	lw	a4,12(sp)
    4518:	fff00793          	li	a5,-1
    451c:	00f71463          	bne	a4,a5,4524 <fl_opendir+0xac>
    4520:	00000413          	li	s0,0
    4524:	01c12083          	lw	ra,28(sp)
    4528:	00040513          	mv	a0,s0
    452c:	01812403          	lw	s0,24(sp)
    4530:	01412483          	lw	s1,20(sp)
    4534:	01012903          	lw	s2,16(sp)
    4538:	02010113          	addi	sp,sp,32
    453c:	00008067          	ret

00004540 <_open_file>:
    4540:	fc010113          	addi	sp,sp,-64
    4544:	03312623          	sw	s3,44(sp)
    4548:	02112e23          	sw	ra,60(sp)
    454c:	02812c23          	sw	s0,56(sp)
    4550:	02912a23          	sw	s1,52(sp)
    4554:	03212823          	sw	s2,48(sp)
    4558:	00050993          	mv	s3,a0
    455c:	fffff097          	auipc	ra,0xfffff
    4560:	8ac080e7          	jalr	-1876(ra) # 2e08 <_allocate_file>
    4564:	06050463          	beqz	a0,45cc <_open_file+0x8c>
    4568:	01450913          	addi	s2,a0,20
    456c:	00050413          	mv	s0,a0
    4570:	10400613          	li	a2,260
    4574:	00000593          	li	a1,0
    4578:	00090513          	mv	a0,s2
    457c:	ffffe097          	auipc	ra,0xffffe
    4580:	e44080e7          	jalr	-444(ra) # 23c0 <memset>
    4584:	11840493          	addi	s1,s0,280
    4588:	10400613          	li	a2,260
    458c:	00000593          	li	a1,0
    4590:	00048513          	mv	a0,s1
    4594:	ffffe097          	auipc	ra,0xffffe
    4598:	e2c080e7          	jalr	-468(ra) # 23c0 <memset>
    459c:	10400713          	li	a4,260
    45a0:	00048693          	mv	a3,s1
    45a4:	00070613          	mv	a2,a4
    45a8:	00090593          	mv	a1,s2
    45ac:	00098513          	mv	a0,s3
    45b0:	fffff097          	auipc	ra,0xfffff
    45b4:	2dc080e7          	jalr	732(ra) # 388c <fatfs_split_path>
    45b8:	fff00793          	li	a5,-1
    45bc:	02f51a63          	bne	a0,a5,45f0 <_open_file+0xb0>
    45c0:	00040513          	mv	a0,s0
    45c4:	fffff097          	auipc	ra,0xfffff
    45c8:	8bc080e7          	jalr	-1860(ra) # 2e80 <_free_file>
    45cc:	00000413          	li	s0,0
    45d0:	03c12083          	lw	ra,60(sp)
    45d4:	00040513          	mv	a0,s0
    45d8:	03812403          	lw	s0,56(sp)
    45dc:	03412483          	lw	s1,52(sp)
    45e0:	03012903          	lw	s2,48(sp)
    45e4:	02c12983          	lw	s3,44(sp)
    45e8:	04010113          	addi	sp,sp,64
    45ec:	00008067          	ret
    45f0:	00040513          	mv	a0,s0
    45f4:	fffff097          	auipc	ra,0xfffff
    45f8:	514080e7          	jalr	1300(ra) # 3b08 <_check_file_open>
    45fc:	fc0512e3          	bnez	a0,45c0 <_open_file+0x80>
    4600:	01444783          	lbu	a5,20(s0)
    4604:	08079c63          	bnez	a5,469c <_open_file+0x15c>
    4608:	000077b7          	lui	a5,0x7
    460c:	b487a783          	lw	a5,-1208(a5) # 6b48 <_fs+0x8>
    4610:	00f42023          	sw	a5,0(s0)
    4614:	00042583          	lw	a1,0(s0)
    4618:	00048613          	mv	a2,s1
    461c:	000074b7          	lui	s1,0x7
    4620:	00010693          	mv	a3,sp
    4624:	b4048513          	addi	a0,s1,-1216 # 6b40 <_fs>
    4628:	00000097          	auipc	ra,0x0
    462c:	b70080e7          	jalr	-1168(ra) # 4198 <fatfs_get_file_entry>
    4630:	f80508e3          	beqz	a0,45c0 <_open_file+0x80>
    4634:	00b14783          	lbu	a5,11(sp)
    4638:	0207f793          	andi	a5,a5,32
    463c:	f80782e3          	beqz	a5,45c0 <_open_file+0x80>
    4640:	00b00613          	li	a2,11
    4644:	00010593          	mv	a1,sp
    4648:	21c40513          	addi	a0,s0,540
    464c:	ffffe097          	auipc	ra,0xffffe
    4650:	d90080e7          	jalr	-624(ra) # 23dc <memcpy>
    4654:	01c12783          	lw	a5,28(sp)
    4658:	01a15703          	lhu	a4,26(sp)
    465c:	00042423          	sw	zero,8(s0)
    4660:	00f42623          	sw	a5,12(s0)
    4664:	01415783          	lhu	a5,20(sp)
    4668:	42042a23          	sw	zero,1076(s0)
    466c:	00042823          	sw	zero,16(s0)
    4670:	01079793          	slli	a5,a5,0x10
    4674:	00e787b3          	add	a5,a5,a4
    4678:	00f42223          	sw	a5,4(s0)
    467c:	fff00793          	li	a5,-1
    4680:	42f42823          	sw	a5,1072(s0)
    4684:	22f42423          	sw	a5,552(s0)
    4688:	22f42623          	sw	a5,556(s0)
    468c:	b4048513          	addi	a0,s1,-1216
    4690:	00000097          	auipc	ra,0x0
    4694:	858080e7          	jalr	-1960(ra) # 3ee8 <fatfs_fat_purge>
    4698:	f39ff06f          	j	45d0 <_open_file+0x90>
    469c:	00040593          	mv	a1,s0
    46a0:	00090513          	mv	a0,s2
    46a4:	00000097          	auipc	ra,0x0
    46a8:	cf0080e7          	jalr	-784(ra) # 4394 <_open_directory>
    46ac:	f60514e3          	bnez	a0,4614 <_open_file+0xd4>
    46b0:	f11ff06f          	j	45c0 <_open_file+0x80>

000046b4 <fatfs_sfn_exists>:
    46b4:	fe010113          	addi	sp,sp,-32
    46b8:	01212823          	sw	s2,16(sp)
    46bc:	01312623          	sw	s3,12(sp)
    46c0:	01412423          	sw	s4,8(sp)
    46c4:	01512223          	sw	s5,4(sp)
    46c8:	01612023          	sw	s6,0(sp)
    46cc:	00112e23          	sw	ra,28(sp)
    46d0:	00812c23          	sw	s0,24(sp)
    46d4:	00912a23          	sw	s1,20(sp)
    46d8:	00050993          	mv	s3,a0
    46dc:	00058a93          	mv	s5,a1
    46e0:	00060b13          	mv	s6,a2
    46e4:	00000913          	li	s2,0
    46e8:	24450a13          	addi	s4,a0,580
    46ec:	00000693          	li	a3,0
    46f0:	00090613          	mv	a2,s2
    46f4:	000a8593          	mv	a1,s5
    46f8:	00098513          	mv	a0,s3
    46fc:	00000097          	auipc	ra,0x0
    4700:	94c080e7          	jalr	-1716(ra) # 4048 <fatfs_sector_reader>
    4704:	00050413          	mv	s0,a0
    4708:	06050263          	beqz	a0,476c <fatfs_sfn_exists+0xb8>
    470c:	00190913          	addi	s2,s2,1
    4710:	04498493          	addi	s1,s3,68
    4714:	00048513          	mv	a0,s1
    4718:	fffff097          	auipc	ra,0xfffff
    471c:	a58080e7          	jalr	-1448(ra) # 3170 <fatfs_entry_lfn_text>
    4720:	00050863          	beqz	a0,4730 <fatfs_sfn_exists+0x7c>
    4724:	02048493          	addi	s1,s1,32
    4728:	ff4496e3          	bne	s1,s4,4714 <fatfs_sfn_exists+0x60>
    472c:	fc1ff06f          	j	46ec <fatfs_sfn_exists+0x38>
    4730:	00048513          	mv	a0,s1
    4734:	fffff097          	auipc	ra,0xfffff
    4738:	a50080e7          	jalr	-1456(ra) # 3184 <fatfs_entry_lfn_invalid>
    473c:	fe0514e3          	bnez	a0,4724 <fatfs_sfn_exists+0x70>
    4740:	00048513          	mv	a0,s1
    4744:	fffff097          	auipc	ra,0xfffff
    4748:	ac4080e7          	jalr	-1340(ra) # 3208 <fatfs_entry_sfn_only>
    474c:	00050413          	mv	s0,a0
    4750:	fc050ae3          	beqz	a0,4724 <fatfs_sfn_exists+0x70>
    4754:	00b00613          	li	a2,11
    4758:	000b0593          	mv	a1,s6
    475c:	00048513          	mv	a0,s1
    4760:	ffffe097          	auipc	ra,0xffffe
    4764:	cc0080e7          	jalr	-832(ra) # 2420 <strncmp>
    4768:	fa051ee3          	bnez	a0,4724 <fatfs_sfn_exists+0x70>
    476c:	01c12083          	lw	ra,28(sp)
    4770:	00040513          	mv	a0,s0
    4774:	01812403          	lw	s0,24(sp)
    4778:	01412483          	lw	s1,20(sp)
    477c:	01012903          	lw	s2,16(sp)
    4780:	00c12983          	lw	s3,12(sp)
    4784:	00812a03          	lw	s4,8(sp)
    4788:	00412a83          	lw	s5,4(sp)
    478c:	00012b03          	lw	s6,0(sp)
    4790:	02010113          	addi	sp,sp,32
    4794:	00008067          	ret

00004798 <fatfs_update_file_length>:
    4798:	03852783          	lw	a5,56(a0)
    479c:	14078e63          	beqz	a5,48f8 <fatfs_update_file_length+0x160>
    47a0:	fd010113          	addi	sp,sp,-48
    47a4:	02912223          	sw	s1,36(sp)
    47a8:	03212023          	sw	s2,32(sp)
    47ac:	01312e23          	sw	s3,28(sp)
    47b0:	01412c23          	sw	s4,24(sp)
    47b4:	01612823          	sw	s6,16(sp)
    47b8:	01712623          	sw	s7,12(sp)
    47bc:	02112623          	sw	ra,44(sp)
    47c0:	02812423          	sw	s0,40(sp)
    47c4:	01512a23          	sw	s5,20(sp)
    47c8:	00068913          	mv	s2,a3
    47cc:	00060b93          	mv	s7,a2
    47d0:	00058b13          	mv	s6,a1
    47d4:	00050493          	mv	s1,a0
    47d8:	00000993          	li	s3,0
    47dc:	24450a13          	addi	s4,a0,580
    47e0:	00000693          	li	a3,0
    47e4:	00098613          	mv	a2,s3
    47e8:	000b0593          	mv	a1,s6
    47ec:	00048513          	mv	a0,s1
    47f0:	00000097          	auipc	ra,0x0
    47f4:	858080e7          	jalr	-1960(ra) # 4048 <fatfs_sector_reader>
    47f8:	0c050863          	beqz	a0,48c8 <fatfs_update_file_length+0x130>
    47fc:	04448413          	addi	s0,s1,68
    4800:	00198993          	addi	s3,s3,1
    4804:	00040a93          	mv	s5,s0
    4808:	00040513          	mv	a0,s0
    480c:	fffff097          	auipc	ra,0xfffff
    4810:	964080e7          	jalr	-1692(ra) # 3170 <fatfs_entry_lfn_text>
    4814:	0a051463          	bnez	a0,48bc <fatfs_update_file_length+0x124>
    4818:	00040513          	mv	a0,s0
    481c:	fffff097          	auipc	ra,0xfffff
    4820:	968080e7          	jalr	-1688(ra) # 3184 <fatfs_entry_lfn_invalid>
    4824:	08051c63          	bnez	a0,48bc <fatfs_update_file_length+0x124>
    4828:	00040513          	mv	a0,s0
    482c:	fffff097          	auipc	ra,0xfffff
    4830:	9dc080e7          	jalr	-1572(ra) # 3208 <fatfs_entry_sfn_only>
    4834:	08050463          	beqz	a0,48bc <fatfs_update_file_length+0x124>
    4838:	00b00613          	li	a2,11
    483c:	000b8593          	mv	a1,s7
    4840:	00040513          	mv	a0,s0
    4844:	ffffe097          	auipc	ra,0xffffe
    4848:	bdc080e7          	jalr	-1060(ra) # 2420 <strncmp>
    484c:	06051863          	bnez	a0,48bc <fatfs_update_file_length+0x124>
    4850:	00895793          	srli	a5,s2,0x8
    4854:	01240e23          	sb	s2,28(s0)
    4858:	00f40ea3          	sb	a5,29(s0)
    485c:	01095793          	srli	a5,s2,0x10
    4860:	01895913          	srli	s2,s2,0x18
    4864:	00f40f23          	sb	a5,30(s0)
    4868:	01240fa3          	sb	s2,31(s0)
    486c:	00040593          	mv	a1,s0
    4870:	02000613          	li	a2,32
    4874:	00040513          	mv	a0,s0
    4878:	ffffe097          	auipc	ra,0xffffe
    487c:	b64080e7          	jalr	-1180(ra) # 23dc <memcpy>
    4880:	02812403          	lw	s0,40(sp)
    4884:	0384a783          	lw	a5,56(s1)
    4888:	2444a503          	lw	a0,580(s1)
    488c:	02c12083          	lw	ra,44(sp)
    4890:	02412483          	lw	s1,36(sp)
    4894:	02012903          	lw	s2,32(sp)
    4898:	01c12983          	lw	s3,28(sp)
    489c:	01812a03          	lw	s4,24(sp)
    48a0:	01012b03          	lw	s6,16(sp)
    48a4:	00c12b83          	lw	s7,12(sp)
    48a8:	000a8593          	mv	a1,s5
    48ac:	01412a83          	lw	s5,20(sp)
    48b0:	00100613          	li	a2,1
    48b4:	03010113          	addi	sp,sp,48
    48b8:	00078067          	jr	a5
    48bc:	02040413          	addi	s0,s0,32
    48c0:	f54414e3          	bne	s0,s4,4808 <fatfs_update_file_length+0x70>
    48c4:	f1dff06f          	j	47e0 <fatfs_update_file_length+0x48>
    48c8:	02c12083          	lw	ra,44(sp)
    48cc:	02812403          	lw	s0,40(sp)
    48d0:	02412483          	lw	s1,36(sp)
    48d4:	02012903          	lw	s2,32(sp)
    48d8:	01c12983          	lw	s3,28(sp)
    48dc:	01812a03          	lw	s4,24(sp)
    48e0:	01412a83          	lw	s5,20(sp)
    48e4:	01012b03          	lw	s6,16(sp)
    48e8:	00c12b83          	lw	s7,12(sp)
    48ec:	00000513          	li	a0,0
    48f0:	03010113          	addi	sp,sp,48
    48f4:	00008067          	ret
    48f8:	00000513          	li	a0,0
    48fc:	00008067          	ret

00004900 <fatfs_list_directory_next>:
    4900:	ec010113          	addi	sp,sp,-320
    4904:	13212823          	sw	s2,304(sp)
    4908:	13312623          	sw	s3,300(sp)
    490c:	13412423          	sw	s4,296(sp)
    4910:	13512223          	sw	s5,292(sp)
    4914:	13612023          	sw	s6,288(sp)
    4918:	12112e23          	sw	ra,316(sp)
    491c:	12812c23          	sw	s0,312(sp)
    4920:	12912a23          	sw	s1,308(sp)
    4924:	00050a13          	mv	s4,a0
    4928:	00058913          	mv	s2,a1
    492c:	00060993          	mv	s3,a2
    4930:	10010ea3          	sb	zero,285(sp)
    4934:	04450a93          	addi	s5,a0,68
    4938:	00f00b13          	li	s6,15
    493c:	00092603          	lw	a2,0(s2)
    4940:	00492583          	lw	a1,4(s2)
    4944:	00000693          	li	a3,0
    4948:	000a0513          	mv	a0,s4
    494c:	fffff097          	auipc	ra,0xfffff
    4950:	6fc080e7          	jalr	1788(ra) # 4048 <fatfs_sector_reader>
    4954:	10050c63          	beqz	a0,4a6c <fatfs_list_directory_next+0x16c>
    4958:	00894483          	lbu	s1,8(s2)
    495c:	00549413          	slli	s0,s1,0x5
    4960:	008a8433          	add	s0,s5,s0
    4964:	009b7c63          	bgeu	s6,s1,497c <fatfs_list_directory_next+0x7c>
    4968:	00092783          	lw	a5,0(s2)
    496c:	00090423          	sb	zero,8(s2)
    4970:	00178793          	addi	a5,a5,1
    4974:	00f92023          	sw	a5,0(s2)
    4978:	fc5ff06f          	j	493c <fatfs_list_directory_next+0x3c>
    497c:	00040513          	mv	a0,s0
    4980:	ffffe097          	auipc	ra,0xffffe
    4984:	7f0080e7          	jalr	2032(ra) # 3170 <fatfs_entry_lfn_text>
    4988:	02050263          	beqz	a0,49ac <fatfs_list_directory_next+0xac>
    498c:	00040593          	mv	a1,s0
    4990:	01810513          	addi	a0,sp,24
    4994:	ffffe097          	auipc	ra,0xffffe
    4998:	6d4080e7          	jalr	1748(ra) # 3068 <fatfs_lfn_cache_entry>
    499c:	00148493          	addi	s1,s1,1
    49a0:	0ff4f493          	zext.b	s1,s1
    49a4:	02040413          	addi	s0,s0,32
    49a8:	fbdff06f          	j	4964 <fatfs_list_directory_next+0x64>
    49ac:	00040513          	mv	a0,s0
    49b0:	ffffe097          	auipc	ra,0xffffe
    49b4:	7d4080e7          	jalr	2004(ra) # 3184 <fatfs_entry_lfn_invalid>
    49b8:	00050663          	beqz	a0,49c4 <fatfs_list_directory_next+0xc4>
    49bc:	10010ea3          	sb	zero,285(sp)
    49c0:	fddff06f          	j	499c <fatfs_list_directory_next+0x9c>
    49c4:	00040593          	mv	a1,s0
    49c8:	01810513          	addi	a0,sp,24
    49cc:	ffffe097          	auipc	ra,0xffffe
    49d0:	7ec080e7          	jalr	2028(ra) # 31b8 <fatfs_entry_lfn_exists>
    49d4:	0c050063          	beqz	a0,4a94 <fatfs_list_directory_next+0x194>
    49d8:	01810513          	addi	a0,sp,24
    49dc:	ffffe097          	auipc	ra,0xffffe
    49e0:	758080e7          	jalr	1880(ra) # 3134 <fatfs_lfn_cache_get>
    49e4:	00050593          	mv	a1,a0
    49e8:	10300613          	li	a2,259
    49ec:	00098513          	mv	a0,s3
    49f0:	ffffe097          	auipc	ra,0xffffe
    49f4:	a70080e7          	jalr	-1424(ra) # 2460 <strncpy>
    49f8:	00040513          	mv	a0,s0
    49fc:	fffff097          	auipc	ra,0xfffff
    4a00:	84c080e7          	jalr	-1972(ra) # 3248 <fatfs_entry_is_dir>
    4a04:	10a98223          	sb	a0,260(s3)
    4a08:	01d44783          	lbu	a5,29(s0)
    4a0c:	01c44703          	lbu	a4,28(s0)
    4a10:	00148493          	addi	s1,s1,1
    4a14:	00879793          	slli	a5,a5,0x8
    4a18:	00e7e7b3          	or	a5,a5,a4
    4a1c:	01e44703          	lbu	a4,30(s0)
    4a20:	00100513          	li	a0,1
    4a24:	01071713          	slli	a4,a4,0x10
    4a28:	00f76733          	or	a4,a4,a5
    4a2c:	01f44783          	lbu	a5,31(s0)
    4a30:	01879793          	slli	a5,a5,0x18
    4a34:	00e7e7b3          	or	a5,a5,a4
    4a38:	10f9a623          	sw	a5,268(s3)
    4a3c:	01544783          	lbu	a5,21(s0)
    4a40:	01444703          	lbu	a4,20(s0)
    4a44:	01a44683          	lbu	a3,26(s0)
    4a48:	00879793          	slli	a5,a5,0x8
    4a4c:	00e7e7b3          	or	a5,a5,a4
    4a50:	01b44703          	lbu	a4,27(s0)
    4a54:	01079793          	slli	a5,a5,0x10
    4a58:	00871713          	slli	a4,a4,0x8
    4a5c:	00d76733          	or	a4,a4,a3
    4a60:	00e7e7b3          	or	a5,a5,a4
    4a64:	10f9a423          	sw	a5,264(s3)
    4a68:	00990423          	sb	s1,8(s2)
    4a6c:	13c12083          	lw	ra,316(sp)
    4a70:	13812403          	lw	s0,312(sp)
    4a74:	13412483          	lw	s1,308(sp)
    4a78:	13012903          	lw	s2,304(sp)
    4a7c:	12c12983          	lw	s3,300(sp)
    4a80:	12812a03          	lw	s4,296(sp)
    4a84:	12412a83          	lw	s5,292(sp)
    4a88:	12012b03          	lw	s6,288(sp)
    4a8c:	14010113          	addi	sp,sp,320
    4a90:	00008067          	ret
    4a94:	00040513          	mv	a0,s0
    4a98:	ffffe097          	auipc	ra,0xffffe
    4a9c:	770080e7          	jalr	1904(ra) # 3208 <fatfs_entry_sfn_only>
    4aa0:	ee050ee3          	beqz	a0,499c <fatfs_list_directory_next+0x9c>
    4aa4:	00810a13          	addi	s4,sp,8
    4aa8:	00d00613          	li	a2,13
    4aac:	00000593          	li	a1,0
    4ab0:	000a0513          	mv	a0,s4
    4ab4:	10010ea3          	sb	zero,285(sp)
    4ab8:	ffffe097          	auipc	ra,0xffffe
    4abc:	908080e7          	jalr	-1784(ra) # 23c0 <memset>
    4ac0:	00000793          	li	a5,0
    4ac4:	00800713          	li	a4,8
    4ac8:	00f40633          	add	a2,s0,a5
    4acc:	00064603          	lbu	a2,0(a2)
    4ad0:	00fa06b3          	add	a3,s4,a5
    4ad4:	00178793          	addi	a5,a5,1
    4ad8:	00c68023          	sb	a2,0(a3)
    4adc:	fee796e3          	bne	a5,a4,4ac8 <fatfs_list_directory_next+0x1c8>
    4ae0:	00844783          	lbu	a5,8(s0)
    4ae4:	00944703          	lbu	a4,9(s0)
    4ae8:	00a44683          	lbu	a3,10(s0)
    4aec:	00f108a3          	sb	a5,17(sp)
    4af0:	00e10923          	sb	a4,18(sp)
    4af4:	fe078793          	addi	a5,a5,-32
    4af8:	fe070713          	addi	a4,a4,-32
    4afc:	00f037b3          	snez	a5,a5
    4b00:	00e03733          	snez	a4,a4
    4b04:	00d109a3          	sb	a3,19(sp)
    4b08:	00e7e7b3          	or	a5,a5,a4
    4b0c:	00079863          	bnez	a5,4b1c <fatfs_list_directory_next+0x21c>
    4b10:	fe068693          	addi	a3,a3,-32
    4b14:	02000793          	li	a5,32
    4b18:	00068a63          	beqz	a3,4b2c <fatfs_list_directory_next+0x22c>
    4b1c:	00814703          	lbu	a4,8(sp)
    4b20:	02e00793          	li	a5,46
    4b24:	00f71463          	bne	a4,a5,4b2c <fatfs_list_directory_next+0x22c>
    4b28:	02000793          	li	a5,32
    4b2c:	000a0593          	mv	a1,s4
    4b30:	00098513          	mv	a0,s3
    4b34:	00f10823          	sb	a5,16(sp)
    4b38:	fffff097          	auipc	ra,0xfffff
    4b3c:	054080e7          	jalr	84(ra) # 3b8c <fatfs_get_sfn_display_name>
    4b40:	eb9ff06f          	j	49f8 <fatfs_list_directory_next+0xf8>

00004b44 <fl_readdir>:
    4b44:	000067b7          	lui	a5,0x6
    4b48:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    4b4c:	fd010113          	addi	sp,sp,-48
    4b50:	03212023          	sw	s2,32(sp)
    4b54:	01312e23          	sw	s3,28(sp)
    4b58:	02112623          	sw	ra,44(sp)
    4b5c:	02812423          	sw	s0,40(sp)
    4b60:	02912223          	sw	s1,36(sp)
    4b64:	00050913          	mv	s2,a0
    4b68:	00058993          	mv	s3,a1
    4b6c:	00079663          	bnez	a5,4b78 <fl_readdir+0x34>
    4b70:	ffffe097          	auipc	ra,0xffffe
    4b74:	488080e7          	jalr	1160(ra) # 2ff8 <fl_init>
    4b78:	000074b7          	lui	s1,0x7
    4b7c:	b4048413          	addi	s0,s1,-1216 # 6b40 <_fs>
    4b80:	03c42783          	lw	a5,60(s0)
    4b84:	00078463          	beqz	a5,4b8c <fl_readdir+0x48>
    4b88:	000780e7          	jalr	a5
    4b8c:	00098613          	mv	a2,s3
    4b90:	00090593          	mv	a1,s2
    4b94:	b4048513          	addi	a0,s1,-1216
    4b98:	00000097          	auipc	ra,0x0
    4b9c:	d68080e7          	jalr	-664(ra) # 4900 <fatfs_list_directory_next>
    4ba0:	04042783          	lw	a5,64(s0)
    4ba4:	00078863          	beqz	a5,4bb4 <fl_readdir+0x70>
    4ba8:	00a12623          	sw	a0,12(sp)
    4bac:	000780e7          	jalr	a5
    4bb0:	00c12503          	lw	a0,12(sp)
    4bb4:	02c12083          	lw	ra,44(sp)
    4bb8:	02812403          	lw	s0,40(sp)
    4bbc:	00154513          	xori	a0,a0,1
    4bc0:	02412483          	lw	s1,36(sp)
    4bc4:	02012903          	lw	s2,32(sp)
    4bc8:	01c12983          	lw	s3,28(sp)
    4bcc:	40a00533          	neg	a0,a0
    4bd0:	03010113          	addi	sp,sp,48
    4bd4:	00008067          	ret

00004bd8 <_read_sectors>:
    4bd8:	fd010113          	addi	sp,sp,-48
    4bdc:	01512a23          	sw	s5,20(sp)
    4be0:	00007ab7          	lui	s5,0x7
    4be4:	01312e23          	sw	s3,28(sp)
    4be8:	b40ac983          	lbu	s3,-1216(s5) # 6b40 <_fs>
    4bec:	01612823          	sw	s6,16(sp)
    4bf0:	00058b13          	mv	s6,a1
    4bf4:	02912223          	sw	s1,36(sp)
    4bf8:	00098593          	mv	a1,s3
    4bfc:	00050493          	mv	s1,a0
    4c00:	000b0513          	mv	a0,s6
    4c04:	02112623          	sw	ra,44(sp)
    4c08:	02812423          	sw	s0,40(sp)
    4c0c:	01412c23          	sw	s4,24(sp)
    4c10:	00068413          	mv	s0,a3
    4c14:	01712623          	sw	s7,12(sp)
    4c18:	01812423          	sw	s8,8(sp)
    4c1c:	03212023          	sw	s2,32(sp)
    4c20:	00060c13          	mv	s8,a2
    4c24:	ffffd097          	auipc	ra,0xffffd
    4c28:	6f0080e7          	jalr	1776(ra) # 2314 <__udivsi3>
    4c2c:	00050a13          	mv	s4,a0
    4c30:	00098593          	mv	a1,s3
    4c34:	000b0513          	mv	a0,s6
    4c38:	ffffd097          	auipc	ra,0xffffd
    4c3c:	724080e7          	jalr	1828(ra) # 235c <__umodsi3>
    4c40:	00a407b3          	add	a5,s0,a0
    4c44:	00050b93          	mv	s7,a0
    4c48:	00f9fe63          	bgeu	s3,a5,4c64 <_read_sectors+0x8c>
    4c4c:	000a0593          	mv	a1,s4
    4c50:	00098513          	mv	a0,s3
    4c54:	ffffe097          	auipc	ra,0xffffe
    4c58:	f10080e7          	jalr	-240(ra) # 2b64 <__mulsi3>
    4c5c:	416987b3          	sub	a5,s3,s6
    4c60:	00f50433          	add	s0,a0,a5
    4c64:	2284a903          	lw	s2,552(s1)
    4c68:	07491863          	bne	s2,s4,4cd8 <_read_sectors+0x100>
    4c6c:	22c4a583          	lw	a1,556(s1)
    4c70:	fff00793          	li	a5,-1
    4c74:	02f58663          	beq	a1,a5,4ca0 <_read_sectors+0xc8>
    4c78:	b40a8513          	addi	a0,s5,-1216
    4c7c:	ffffe097          	auipc	ra,0xffffe
    4c80:	24c080e7          	jalr	588(ra) # 2ec8 <fatfs_lba_of_cluster>
    4c84:	017505b3          	add	a1,a0,s7
    4c88:	00040693          	mv	a3,s0
    4c8c:	000c0613          	mv	a2,s8
    4c90:	b40a8513          	addi	a0,s5,-1216
    4c94:	ffffe097          	auipc	ra,0xffffe
    4c98:	280080e7          	jalr	640(ra) # 2f14 <fatfs_sector_read>
    4c9c:	00051463          	bnez	a0,4ca4 <_read_sectors+0xcc>
    4ca0:	00000413          	li	s0,0
    4ca4:	02c12083          	lw	ra,44(sp)
    4ca8:	00040513          	mv	a0,s0
    4cac:	02812403          	lw	s0,40(sp)
    4cb0:	02412483          	lw	s1,36(sp)
    4cb4:	02012903          	lw	s2,32(sp)
    4cb8:	01c12983          	lw	s3,28(sp)
    4cbc:	01812a03          	lw	s4,24(sp)
    4cc0:	01412a83          	lw	s5,20(sp)
    4cc4:	01012b03          	lw	s6,16(sp)
    4cc8:	00c12b83          	lw	s7,12(sp)
    4ccc:	00812c03          	lw	s8,8(sp)
    4cd0:	03010113          	addi	sp,sp,48
    4cd4:	00008067          	ret
    4cd8:	033b6463          	bltu	s6,s3,4d00 <_read_sectors+0x128>
    4cdc:	00190793          	addi	a5,s2,1
    4ce0:	03479063          	bne	a5,s4,4d00 <_read_sectors+0x128>
    4ce4:	22c4a583          	lw	a1,556(s1)
    4ce8:	03496263          	bltu	s2,s4,4d0c <_read_sectors+0x134>
    4cec:	fff00793          	li	a5,-1
    4cf0:	faf588e3          	beq	a1,a5,4ca0 <_read_sectors+0xc8>
    4cf4:	22b4a623          	sw	a1,556(s1)
    4cf8:	2344a423          	sw	s4,552(s1)
    4cfc:	f7dff06f          	j	4c78 <_read_sectors+0xa0>
    4d00:	0044a583          	lw	a1,4(s1)
    4d04:	00000913          	li	s2,0
    4d08:	fe1ff06f          	j	4ce8 <_read_sectors+0x110>
    4d0c:	b40a8513          	addi	a0,s5,-1216
    4d10:	fffff097          	auipc	ra,0xfffff
    4d14:	230080e7          	jalr	560(ra) # 3f40 <fatfs_find_next_cluster>
    4d18:	00050593          	mv	a1,a0
    4d1c:	00190913          	addi	s2,s2,1
    4d20:	fc9ff06f          	j	4ce8 <_read_sectors+0x110>

00004d24 <fatfs_set_fs_info_next_free_cluster>:
    4d24:	03052783          	lw	a5,48(a0)
    4d28:	0a078463          	beqz	a5,4dd0 <fatfs_set_fs_info_next_free_cluster+0xac>
    4d2c:	fe010113          	addi	sp,sp,-32
    4d30:	01c52783          	lw	a5,28(a0)
    4d34:	00912a23          	sw	s1,20(sp)
    4d38:	00058493          	mv	s1,a1
    4d3c:	01855583          	lhu	a1,24(a0)
    4d40:	00812c23          	sw	s0,24(sp)
    4d44:	00112e23          	sw	ra,28(sp)
    4d48:	00f585b3          	add	a1,a1,a5
    4d4c:	00050413          	mv	s0,a0
    4d50:	ffffe097          	auipc	ra,0xffffe
    4d54:	fcc080e7          	jalr	-52(ra) # 2d1c <fatfs_fat_read_sector>
    4d58:	00050593          	mv	a1,a0
    4d5c:	06050063          	beqz	a0,4dbc <fatfs_set_fs_info_next_free_cluster+0x98>
    4d60:	20852783          	lw	a5,520(a0)
    4d64:	0084d713          	srli	a4,s1,0x8
    4d68:	00100613          	li	a2,1
    4d6c:	1e978623          	sb	s1,492(a5)
    4d70:	20852783          	lw	a5,520(a0)
    4d74:	1ee786a3          	sb	a4,493(a5)
    4d78:	20852783          	lw	a5,520(a0)
    4d7c:	0104d713          	srli	a4,s1,0x10
    4d80:	1ee78723          	sb	a4,494(a5)
    4d84:	20852783          	lw	a5,520(a0)
    4d88:	0184d713          	srli	a4,s1,0x18
    4d8c:	1ee787a3          	sb	a4,495(a5)
    4d90:	03842783          	lw	a5,56(s0)
    4d94:	20c52223          	sw	a2,516(a0)
    4d98:	02942223          	sw	s1,36(s0)
    4d9c:	00078a63          	beqz	a5,4db0 <fatfs_set_fs_info_next_free_cluster+0x8c>
    4da0:	20052503          	lw	a0,512(a0)
    4da4:	00b12623          	sw	a1,12(sp)
    4da8:	000780e7          	jalr	a5
    4dac:	00c12583          	lw	a1,12(sp)
    4db0:	fff00793          	li	a5,-1
    4db4:	20f5a023          	sw	a5,512(a1)
    4db8:	2005a223          	sw	zero,516(a1)
    4dbc:	01c12083          	lw	ra,28(sp)
    4dc0:	01812403          	lw	s0,24(sp)
    4dc4:	01412483          	lw	s1,20(sp)
    4dc8:	02010113          	addi	sp,sp,32
    4dcc:	00008067          	ret
    4dd0:	00008067          	ret

00004dd4 <fatfs_find_blank_cluster>:
    4dd4:	fd010113          	addi	sp,sp,-48
    4dd8:	01312e23          	sw	s3,28(sp)
    4ddc:	100009b7          	lui	s3,0x10000
    4de0:	02912223          	sw	s1,36(sp)
    4de4:	03212023          	sw	s2,32(sp)
    4de8:	02112623          	sw	ra,44(sp)
    4dec:	02812423          	sw	s0,40(sp)
    4df0:	00050913          	mv	s2,a0
    4df4:	00058493          	mv	s1,a1
    4df8:	fff98993          	addi	s3,s3,-1 # fffffff <__stacktop+0xffeffff>
    4dfc:	03092783          	lw	a5,48(s2)
    4e00:	0074d413          	srli	s0,s1,0x7
    4e04:	00079463          	bnez	a5,4e0c <fatfs_find_blank_cluster+0x38>
    4e08:	0084d413          	srli	s0,s1,0x8
    4e0c:	02092783          	lw	a5,32(s2)
    4e10:	0cf47863          	bgeu	s0,a5,4ee0 <fatfs_find_blank_cluster+0x10c>
    4e14:	01492583          	lw	a1,20(s2)
    4e18:	00090513          	mv	a0,s2
    4e1c:	00c12623          	sw	a2,12(sp)
    4e20:	00b405b3          	add	a1,s0,a1
    4e24:	ffffe097          	auipc	ra,0xffffe
    4e28:	ef8080e7          	jalr	-264(ra) # 2d1c <fatfs_fat_read_sector>
    4e2c:	0a050a63          	beqz	a0,4ee0 <fatfs_find_blank_cluster+0x10c>
    4e30:	03092783          	lw	a5,48(s2)
    4e34:	20852703          	lw	a4,520(a0)
    4e38:	00c12603          	lw	a2,12(sp)
    4e3c:	04079a63          	bnez	a5,4e90 <fatfs_find_blank_cluster+0xbc>
    4e40:	00841413          	slli	s0,s0,0x8
    4e44:	40848433          	sub	s0,s1,s0
    4e48:	00141413          	slli	s0,s0,0x1
    4e4c:	01041413          	slli	s0,s0,0x10
    4e50:	01045413          	srli	s0,s0,0x10
    4e54:	00870733          	add	a4,a4,s0
    4e58:	00174783          	lbu	a5,1(a4)
    4e5c:	00074703          	lbu	a4,0(a4)
    4e60:	00879793          	slli	a5,a5,0x8
    4e64:	00e787b3          	add	a5,a5,a4
    4e68:	06079863          	bnez	a5,4ed8 <fatfs_find_blank_cluster+0x104>
    4e6c:	00962023          	sw	s1,0(a2)
    4e70:	00100513          	li	a0,1
    4e74:	02c12083          	lw	ra,44(sp)
    4e78:	02812403          	lw	s0,40(sp)
    4e7c:	02412483          	lw	s1,36(sp)
    4e80:	02012903          	lw	s2,32(sp)
    4e84:	01c12983          	lw	s3,28(sp)
    4e88:	03010113          	addi	sp,sp,48
    4e8c:	00008067          	ret
    4e90:	00741413          	slli	s0,s0,0x7
    4e94:	40848433          	sub	s0,s1,s0
    4e98:	00241413          	slli	s0,s0,0x2
    4e9c:	01041413          	slli	s0,s0,0x10
    4ea0:	01045413          	srli	s0,s0,0x10
    4ea4:	00870733          	add	a4,a4,s0
    4ea8:	00374783          	lbu	a5,3(a4)
    4eac:	00274683          	lbu	a3,2(a4)
    4eb0:	01879793          	slli	a5,a5,0x18
    4eb4:	01069693          	slli	a3,a3,0x10
    4eb8:	00d787b3          	add	a5,a5,a3
    4ebc:	00074683          	lbu	a3,0(a4)
    4ec0:	00174703          	lbu	a4,1(a4)
    4ec4:	00d787b3          	add	a5,a5,a3
    4ec8:	00871713          	slli	a4,a4,0x8
    4ecc:	00e787b3          	add	a5,a5,a4
    4ed0:	0137f7b3          	and	a5,a5,s3
    4ed4:	f95ff06f          	j	4e68 <fatfs_find_blank_cluster+0x94>
    4ed8:	00148493          	addi	s1,s1,1
    4edc:	f21ff06f          	j	4dfc <fatfs_find_blank_cluster+0x28>
    4ee0:	00000513          	li	a0,0
    4ee4:	f91ff06f          	j	4e74 <fatfs_find_blank_cluster+0xa0>

00004ee8 <fatfs_fat_set_cluster>:
    4ee8:	03052783          	lw	a5,48(a0)
    4eec:	fe010113          	addi	sp,sp,-32
    4ef0:	00812c23          	sw	s0,24(sp)
    4ef4:	00912a23          	sw	s1,20(sp)
    4ef8:	01212823          	sw	s2,16(sp)
    4efc:	00112e23          	sw	ra,28(sp)
    4f00:	00050913          	mv	s2,a0
    4f04:	00058413          	mv	s0,a1
    4f08:	0085d493          	srli	s1,a1,0x8
    4f0c:	00078463          	beqz	a5,4f14 <fatfs_fat_set_cluster+0x2c>
    4f10:	0075d493          	srli	s1,a1,0x7
    4f14:	01492583          	lw	a1,20(s2)
    4f18:	00090513          	mv	a0,s2
    4f1c:	00c12623          	sw	a2,12(sp)
    4f20:	00b485b3          	add	a1,s1,a1
    4f24:	ffffe097          	auipc	ra,0xffffe
    4f28:	df8080e7          	jalr	-520(ra) # 2d1c <fatfs_fat_read_sector>
    4f2c:	00050793          	mv	a5,a0
    4f30:	00000513          	li	a0,0
    4f34:	04078663          	beqz	a5,4f80 <fatfs_fat_set_cluster+0x98>
    4f38:	03092683          	lw	a3,48(s2)
    4f3c:	2087a703          	lw	a4,520(a5)
    4f40:	00c12603          	lw	a2,12(sp)
    4f44:	04069a63          	bnez	a3,4f98 <fatfs_fat_set_cluster+0xb0>
    4f48:	00849493          	slli	s1,s1,0x8
    4f4c:	40940433          	sub	s0,s0,s1
    4f50:	00141413          	slli	s0,s0,0x1
    4f54:	01041413          	slli	s0,s0,0x10
    4f58:	01045413          	srli	s0,s0,0x10
    4f5c:	00870733          	add	a4,a4,s0
    4f60:	00c70023          	sb	a2,0(a4)
    4f64:	2087a703          	lw	a4,520(a5)
    4f68:	00865613          	srli	a2,a2,0x8
    4f6c:	00870733          	add	a4,a4,s0
    4f70:	00c700a3          	sb	a2,1(a4)
    4f74:	00100713          	li	a4,1
    4f78:	20e7a223          	sw	a4,516(a5)
    4f7c:	00100513          	li	a0,1
    4f80:	01c12083          	lw	ra,28(sp)
    4f84:	01812403          	lw	s0,24(sp)
    4f88:	01412483          	lw	s1,20(sp)
    4f8c:	01012903          	lw	s2,16(sp)
    4f90:	02010113          	addi	sp,sp,32
    4f94:	00008067          	ret
    4f98:	00749493          	slli	s1,s1,0x7
    4f9c:	40940433          	sub	s0,s0,s1
    4fa0:	00241413          	slli	s0,s0,0x2
    4fa4:	01041413          	slli	s0,s0,0x10
    4fa8:	01045413          	srli	s0,s0,0x10
    4fac:	00870733          	add	a4,a4,s0
    4fb0:	00c70023          	sb	a2,0(a4)
    4fb4:	2087a703          	lw	a4,520(a5)
    4fb8:	00865693          	srli	a3,a2,0x8
    4fbc:	00870733          	add	a4,a4,s0
    4fc0:	00d700a3          	sb	a3,1(a4)
    4fc4:	2087a703          	lw	a4,520(a5)
    4fc8:	01065693          	srli	a3,a2,0x10
    4fcc:	01865613          	srli	a2,a2,0x18
    4fd0:	00870733          	add	a4,a4,s0
    4fd4:	00d70123          	sb	a3,2(a4)
    4fd8:	2087a703          	lw	a4,520(a5)
    4fdc:	00870733          	add	a4,a4,s0
    4fe0:	00c701a3          	sb	a2,3(a4)
    4fe4:	f91ff06f          	j	4f74 <fatfs_fat_set_cluster+0x8c>

00004fe8 <fatfs_free_cluster_chain>:
    4fe8:	fe010113          	addi	sp,sp,-32
    4fec:	00812c23          	sw	s0,24(sp)
    4ff0:	00912a23          	sw	s1,20(sp)
    4ff4:	00112e23          	sw	ra,28(sp)
    4ff8:	01212823          	sw	s2,16(sp)
    4ffc:	00050493          	mv	s1,a0
    5000:	ffd00413          	li	s0,-3
    5004:	fff58793          	addi	a5,a1,-1
    5008:	02f47063          	bgeu	s0,a5,5028 <fatfs_free_cluster_chain+0x40>
    500c:	01c12083          	lw	ra,28(sp)
    5010:	01812403          	lw	s0,24(sp)
    5014:	01412483          	lw	s1,20(sp)
    5018:	01012903          	lw	s2,16(sp)
    501c:	00100513          	li	a0,1
    5020:	02010113          	addi	sp,sp,32
    5024:	00008067          	ret
    5028:	00048513          	mv	a0,s1
    502c:	00b12623          	sw	a1,12(sp)
    5030:	fffff097          	auipc	ra,0xfffff
    5034:	f10080e7          	jalr	-240(ra) # 3f40 <fatfs_find_next_cluster>
    5038:	00c12583          	lw	a1,12(sp)
    503c:	00050913          	mv	s2,a0
    5040:	00000613          	li	a2,0
    5044:	00048513          	mv	a0,s1
    5048:	00000097          	auipc	ra,0x0
    504c:	ea0080e7          	jalr	-352(ra) # 4ee8 <fatfs_fat_set_cluster>
    5050:	00090593          	mv	a1,s2
    5054:	fb1ff06f          	j	5004 <fatfs_free_cluster_chain+0x1c>

00005058 <fatfs_fat_add_cluster_to_chain>:
    5058:	fd010113          	addi	sp,sp,-48
    505c:	02912223          	sw	s1,36(sp)
    5060:	02112623          	sw	ra,44(sp)
    5064:	02812423          	sw	s0,40(sp)
    5068:	03212023          	sw	s2,32(sp)
    506c:	01312e23          	sw	s3,28(sp)
    5070:	fff00493          	li	s1,-1
    5074:	02959263          	bne	a1,s1,5098 <fatfs_fat_add_cluster_to_chain+0x40>
    5078:	00000513          	li	a0,0
    507c:	02c12083          	lw	ra,44(sp)
    5080:	02812403          	lw	s0,40(sp)
    5084:	02412483          	lw	s1,36(sp)
    5088:	02012903          	lw	s2,32(sp)
    508c:	01c12983          	lw	s3,28(sp)
    5090:	03010113          	addi	sp,sp,48
    5094:	00008067          	ret
    5098:	00050913          	mv	s2,a0
    509c:	00058413          	mv	s0,a1
    50a0:	00060993          	mv	s3,a2
    50a4:	00040593          	mv	a1,s0
    50a8:	00090513          	mv	a0,s2
    50ac:	00812623          	sw	s0,12(sp)
    50b0:	fffff097          	auipc	ra,0xfffff
    50b4:	e90080e7          	jalr	-368(ra) # 3f40 <fatfs_find_next_cluster>
    50b8:	00050413          	mv	s0,a0
    50bc:	fa050ee3          	beqz	a0,5078 <fatfs_fat_add_cluster_to_chain+0x20>
    50c0:	00c12583          	lw	a1,12(sp)
    50c4:	fe9510e3          	bne	a0,s1,50a4 <fatfs_fat_add_cluster_to_chain+0x4c>
    50c8:	00098613          	mv	a2,s3
    50cc:	00090513          	mv	a0,s2
    50d0:	00000097          	auipc	ra,0x0
    50d4:	e18080e7          	jalr	-488(ra) # 4ee8 <fatfs_fat_set_cluster>
    50d8:	00040613          	mv	a2,s0
    50dc:	00098593          	mv	a1,s3
    50e0:	00090513          	mv	a0,s2
    50e4:	00000097          	auipc	ra,0x0
    50e8:	e04080e7          	jalr	-508(ra) # 4ee8 <fatfs_fat_set_cluster>
    50ec:	00100513          	li	a0,1
    50f0:	f8dff06f          	j	507c <fatfs_fat_add_cluster_to_chain+0x24>

000050f4 <fatfs_add_free_space>:
    50f4:	02452783          	lw	a5,36(a0)
    50f8:	fd010113          	addi	sp,sp,-48
    50fc:	02812423          	sw	s0,40(sp)
    5100:	01312e23          	sw	s3,28(sp)
    5104:	01412c23          	sw	s4,24(sp)
    5108:	0005a983          	lw	s3,0(a1)
    510c:	01512a23          	sw	s5,20(sp)
    5110:	00058a13          	mv	s4,a1
    5114:	02112623          	sw	ra,44(sp)
    5118:	02912223          	sw	s1,36(sp)
    511c:	03212023          	sw	s2,32(sp)
    5120:	fff00593          	li	a1,-1
    5124:	00050413          	mv	s0,a0
    5128:	00060a93          	mv	s5,a2
    512c:	00b78663          	beq	a5,a1,5138 <fatfs_add_free_space+0x44>
    5130:	00000097          	auipc	ra,0x0
    5134:	bf4080e7          	jalr	-1036(ra) # 4d24 <fatfs_set_fs_info_next_free_cluster>
    5138:	00000493          	li	s1,0
    513c:	03549663          	bne	s1,s5,5168 <fatfs_add_free_space+0x74>
    5140:	00100513          	li	a0,1
    5144:	02c12083          	lw	ra,44(sp)
    5148:	02812403          	lw	s0,40(sp)
    514c:	02412483          	lw	s1,36(sp)
    5150:	02012903          	lw	s2,32(sp)
    5154:	01c12983          	lw	s3,28(sp)
    5158:	01812a03          	lw	s4,24(sp)
    515c:	01412a83          	lw	s5,20(sp)
    5160:	03010113          	addi	sp,sp,48
    5164:	00008067          	ret
    5168:	00842583          	lw	a1,8(s0)
    516c:	00c10613          	addi	a2,sp,12
    5170:	00040513          	mv	a0,s0
    5174:	00000097          	auipc	ra,0x0
    5178:	c60080e7          	jalr	-928(ra) # 4dd4 <fatfs_find_blank_cluster>
    517c:	fc0504e3          	beqz	a0,5144 <fatfs_add_free_space+0x50>
    5180:	00c12903          	lw	s2,12(sp)
    5184:	00098593          	mv	a1,s3
    5188:	00040513          	mv	a0,s0
    518c:	00090613          	mv	a2,s2
    5190:	00000097          	auipc	ra,0x0
    5194:	d58080e7          	jalr	-680(ra) # 4ee8 <fatfs_fat_set_cluster>
    5198:	fff00613          	li	a2,-1
    519c:	00090593          	mv	a1,s2
    51a0:	00040513          	mv	a0,s0
    51a4:	00000097          	auipc	ra,0x0
    51a8:	d44080e7          	jalr	-700(ra) # 4ee8 <fatfs_fat_set_cluster>
    51ac:	00049463          	bnez	s1,51b4 <fatfs_add_free_space+0xc0>
    51b0:	012a2023          	sw	s2,0(s4)
    51b4:	00148493          	addi	s1,s1,1
    51b8:	00090993          	mv	s3,s2
    51bc:	f81ff06f          	j	513c <fatfs_add_free_space+0x48>

000051c0 <_write_sectors>:
    51c0:	fb010113          	addi	sp,sp,-80
    51c4:	03512a23          	sw	s5,52(sp)
    51c8:	00007ab7          	lui	s5,0x7
    51cc:	04112623          	sw	ra,76(sp)
    51d0:	04812423          	sw	s0,72(sp)
    51d4:	04912223          	sw	s1,68(sp)
    51d8:	03412c23          	sw	s4,56(sp)
    51dc:	03612823          	sw	s6,48(sp)
    51e0:	03712623          	sw	s7,44(sp)
    51e4:	03812423          	sw	s8,40(sp)
    51e8:	03912223          	sw	s9,36(sp)
    51ec:	03a12023          	sw	s10,32(sp)
    51f0:	05212023          	sw	s2,64(sp)
    51f4:	03312e23          	sw	s3,60(sp)
    51f8:	b40a8b93          	addi	s7,s5,-1216 # 6b40 <_fs>
    51fc:	000bc983          	lbu	s3,0(s7)
    5200:	00058b13          	mv	s6,a1
    5204:	fff00793          	li	a5,-1
    5208:	00098593          	mv	a1,s3
    520c:	00050493          	mv	s1,a0
    5210:	000b0513          	mv	a0,s6
    5214:	00068c13          	mv	s8,a3
    5218:	00f12e23          	sw	a5,28(sp)
    521c:	00060d13          	mv	s10,a2
    5220:	ffffd097          	auipc	ra,0xffffd
    5224:	0f4080e7          	jalr	244(ra) # 2314 <__udivsi3>
    5228:	00050a13          	mv	s4,a0
    522c:	00098593          	mv	a1,s3
    5230:	000b0513          	mv	a0,s6
    5234:	ffffd097          	auipc	ra,0xffffd
    5238:	128080e7          	jalr	296(ra) # 235c <__umodsi3>
    523c:	00ac07b3          	add	a5,s8,a0
    5240:	00050c93          	mv	s9,a0
    5244:	000c0413          	mv	s0,s8
    5248:	00f9fe63          	bgeu	s3,a5,5264 <_write_sectors+0xa4>
    524c:	000a0593          	mv	a1,s4
    5250:	00098513          	mv	a0,s3
    5254:	ffffe097          	auipc	ra,0xffffe
    5258:	910080e7          	jalr	-1776(ra) # 2b64 <__mulsi3>
    525c:	416987b3          	sub	a5,s3,s6
    5260:	00f50433          	add	s0,a0,a5
    5264:	2284a903          	lw	s2,552(s1)
    5268:	03491a63          	bne	s2,s4,529c <_write_sectors+0xdc>
    526c:	22c4a583          	lw	a1,556(s1)
    5270:	b40a8513          	addi	a0,s5,-1216
    5274:	ffffe097          	auipc	ra,0xffffe
    5278:	c54080e7          	jalr	-940(ra) # 2ec8 <fatfs_lba_of_cluster>
    527c:	019505b3          	add	a1,a0,s9
    5280:	00040693          	mv	a3,s0
    5284:	000d0613          	mv	a2,s10
    5288:	b40a8513          	addi	a0,s5,-1216
    528c:	ffffe097          	auipc	ra,0xffffe
    5290:	ca0080e7          	jalr	-864(ra) # 2f2c <fatfs_sector_write>
    5294:	04050a63          	beqz	a0,52e8 <_write_sectors+0x128>
    5298:	0540006f          	j	52ec <_write_sectors+0x12c>
    529c:	093b6663          	bltu	s6,s3,5328 <_write_sectors+0x168>
    52a0:	00190793          	addi	a5,s2,1
    52a4:	09479263          	bne	a5,s4,5328 <_write_sectors+0x168>
    52a8:	22c4a583          	lw	a1,556(s1)
    52ac:	fff00b13          	li	s6,-1
    52b0:	09496263          	bltu	s2,s4,5334 <_write_sectors+0x174>
    52b4:	fff00793          	li	a5,-1
    52b8:	0af59463          	bne	a1,a5,5360 <_write_sectors+0x1a0>
    52bc:	000bc583          	lbu	a1,0(s7)
    52c0:	fff58513          	addi	a0,a1,-1
    52c4:	01850533          	add	a0,a0,s8
    52c8:	ffffd097          	auipc	ra,0xffffd
    52cc:	04c080e7          	jalr	76(ra) # 2314 <__udivsi3>
    52d0:	00050613          	mv	a2,a0
    52d4:	01c10593          	addi	a1,sp,28
    52d8:	000b8513          	mv	a0,s7
    52dc:	00000097          	auipc	ra,0x0
    52e0:	e18080e7          	jalr	-488(ra) # 50f4 <fatfs_add_free_space>
    52e4:	06051c63          	bnez	a0,535c <_write_sectors+0x19c>
    52e8:	00000413          	li	s0,0
    52ec:	04c12083          	lw	ra,76(sp)
    52f0:	00040513          	mv	a0,s0
    52f4:	04812403          	lw	s0,72(sp)
    52f8:	04412483          	lw	s1,68(sp)
    52fc:	04012903          	lw	s2,64(sp)
    5300:	03c12983          	lw	s3,60(sp)
    5304:	03812a03          	lw	s4,56(sp)
    5308:	03412a83          	lw	s5,52(sp)
    530c:	03012b03          	lw	s6,48(sp)
    5310:	02c12b83          	lw	s7,44(sp)
    5314:	02812c03          	lw	s8,40(sp)
    5318:	02412c83          	lw	s9,36(sp)
    531c:	02012d03          	lw	s10,32(sp)
    5320:	05010113          	addi	sp,sp,80
    5324:	00008067          	ret
    5328:	0044a583          	lw	a1,4(s1)
    532c:	00000913          	li	s2,0
    5330:	f7dff06f          	j	52ac <_write_sectors+0xec>
    5334:	b40a8513          	addi	a0,s5,-1216
    5338:	00b12623          	sw	a1,12(sp)
    533c:	fffff097          	auipc	ra,0xfffff
    5340:	c04080e7          	jalr	-1020(ra) # 3f40 <fatfs_find_next_cluster>
    5344:	00c12583          	lw	a1,12(sp)
    5348:	00b12e23          	sw	a1,28(sp)
    534c:	f76508e3          	beq	a0,s6,52bc <_write_sectors+0xfc>
    5350:	00190913          	addi	s2,s2,1
    5354:	00050593          	mv	a1,a0
    5358:	f59ff06f          	j	52b0 <_write_sectors+0xf0>
    535c:	01c12583          	lw	a1,28(sp)
    5360:	22b4a623          	sw	a1,556(s1)
    5364:	2344a423          	sw	s4,552(s1)
    5368:	f09ff06f          	j	5270 <_write_sectors+0xb0>

0000536c <fl_fflush>:
    536c:	000067b7          	lui	a5,0x6
    5370:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    5374:	ff010113          	addi	sp,sp,-16
    5378:	00812423          	sw	s0,8(sp)
    537c:	00112623          	sw	ra,12(sp)
    5380:	00912223          	sw	s1,4(sp)
    5384:	00050413          	mv	s0,a0
    5388:	00079663          	bnez	a5,5394 <fl_fflush+0x28>
    538c:	ffffe097          	auipc	ra,0xffffe
    5390:	c6c080e7          	jalr	-916(ra) # 2ff8 <fl_init>
    5394:	04040663          	beqz	s0,53e0 <fl_fflush+0x74>
    5398:	000074b7          	lui	s1,0x7
    539c:	b4048493          	addi	s1,s1,-1216 # 6b40 <_fs>
    53a0:	03c4a783          	lw	a5,60(s1)
    53a4:	00078463          	beqz	a5,53ac <fl_fflush+0x40>
    53a8:	000780e7          	jalr	a5
    53ac:	43442783          	lw	a5,1076(s0)
    53b0:	02078263          	beqz	a5,53d4 <fl_fflush+0x68>
    53b4:	43042583          	lw	a1,1072(s0)
    53b8:	00100693          	li	a3,1
    53bc:	23040613          	addi	a2,s0,560
    53c0:	00040513          	mv	a0,s0
    53c4:	00000097          	auipc	ra,0x0
    53c8:	dfc080e7          	jalr	-516(ra) # 51c0 <_write_sectors>
    53cc:	00050463          	beqz	a0,53d4 <fl_fflush+0x68>
    53d0:	42042a23          	sw	zero,1076(s0)
    53d4:	0404a783          	lw	a5,64(s1)
    53d8:	00078463          	beqz	a5,53e0 <fl_fflush+0x74>
    53dc:	000780e7          	jalr	a5
    53e0:	00c12083          	lw	ra,12(sp)
    53e4:	00812403          	lw	s0,8(sp)
    53e8:	00412483          	lw	s1,4(sp)
    53ec:	00000513          	li	a0,0
    53f0:	01010113          	addi	sp,sp,16
    53f4:	00008067          	ret

000053f8 <fl_fclose>:
    53f8:	000067b7          	lui	a5,0x6
    53fc:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    5400:	ff010113          	addi	sp,sp,-16
    5404:	00812423          	sw	s0,8(sp)
    5408:	00112623          	sw	ra,12(sp)
    540c:	00912223          	sw	s1,4(sp)
    5410:	01212023          	sw	s2,0(sp)
    5414:	00050413          	mv	s0,a0
    5418:	00079663          	bnez	a5,5424 <fl_fclose+0x2c>
    541c:	ffffe097          	auipc	ra,0xffffe
    5420:	bdc080e7          	jalr	-1060(ra) # 2ff8 <fl_init>
    5424:	08040c63          	beqz	s0,54bc <fl_fclose+0xc4>
    5428:	000074b7          	lui	s1,0x7
    542c:	b4048913          	addi	s2,s1,-1216 # 6b40 <_fs>
    5430:	03c92783          	lw	a5,60(s2)
    5434:	00078463          	beqz	a5,543c <fl_fclose+0x44>
    5438:	000780e7          	jalr	a5
    543c:	00040513          	mv	a0,s0
    5440:	00000097          	auipc	ra,0x0
    5444:	f2c080e7          	jalr	-212(ra) # 536c <fl_fflush>
    5448:	01042783          	lw	a5,16(s0)
    544c:	00078e63          	beqz	a5,5468 <fl_fclose+0x70>
    5450:	00c42683          	lw	a3,12(s0)
    5454:	00042583          	lw	a1,0(s0)
    5458:	21c40613          	addi	a2,s0,540
    545c:	b4048513          	addi	a0,s1,-1216
    5460:	fffff097          	auipc	ra,0xfffff
    5464:	338080e7          	jalr	824(ra) # 4798 <fatfs_update_file_length>
    5468:	fff00793          	li	a5,-1
    546c:	42f42823          	sw	a5,1072(s0)
    5470:	00040513          	mv	a0,s0
    5474:	00042423          	sw	zero,8(s0)
    5478:	00042623          	sw	zero,12(s0)
    547c:	00042223          	sw	zero,4(s0)
    5480:	42042a23          	sw	zero,1076(s0)
    5484:	00042823          	sw	zero,16(s0)
    5488:	ffffe097          	auipc	ra,0xffffe
    548c:	9f8080e7          	jalr	-1544(ra) # 2e80 <_free_file>
    5490:	b4048513          	addi	a0,s1,-1216
    5494:	fffff097          	auipc	ra,0xfffff
    5498:	a54080e7          	jalr	-1452(ra) # 3ee8 <fatfs_fat_purge>
    549c:	04092783          	lw	a5,64(s2)
    54a0:	00078e63          	beqz	a5,54bc <fl_fclose+0xc4>
    54a4:	00812403          	lw	s0,8(sp)
    54a8:	00c12083          	lw	ra,12(sp)
    54ac:	00412483          	lw	s1,4(sp)
    54b0:	00012903          	lw	s2,0(sp)
    54b4:	01010113          	addi	sp,sp,16
    54b8:	00078067          	jr	a5
    54bc:	00c12083          	lw	ra,12(sp)
    54c0:	00812403          	lw	s0,8(sp)
    54c4:	00412483          	lw	s1,4(sp)
    54c8:	00012903          	lw	s2,0(sp)
    54cc:	01010113          	addi	sp,sp,16
    54d0:	00008067          	ret

000054d4 <fl_fread>:
    54d4:	000067b7          	lui	a5,0x6
    54d8:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    54dc:	fc010113          	addi	sp,sp,-64
    54e0:	02812c23          	sw	s0,56(sp)
    54e4:	03512223          	sw	s5,36(sp)
    54e8:	02112e23          	sw	ra,60(sp)
    54ec:	02912a23          	sw	s1,52(sp)
    54f0:	03212823          	sw	s2,48(sp)
    54f4:	03312623          	sw	s3,44(sp)
    54f8:	03412423          	sw	s4,40(sp)
    54fc:	03612023          	sw	s6,32(sp)
    5500:	01712e23          	sw	s7,28(sp)
    5504:	01812c23          	sw	s8,24(sp)
    5508:	01912a23          	sw	s9,20(sp)
    550c:	00050a93          	mv	s5,a0
    5510:	00068413          	mv	s0,a3
    5514:	00058513          	mv	a0,a1
    5518:	00079e63          	bnez	a5,5534 <fl_fread+0x60>
    551c:	00c12623          	sw	a2,12(sp)
    5520:	00b12423          	sw	a1,8(sp)
    5524:	ffffe097          	auipc	ra,0xffffe
    5528:	ad4080e7          	jalr	-1324(ra) # 2ff8 <fl_init>
    552c:	00c12603          	lw	a2,12(sp)
    5530:	00812503          	lw	a0,8(sp)
    5534:	14040e63          	beqz	s0,5690 <fl_fread+0x1bc>
    5538:	140a8c63          	beqz	s5,5690 <fl_fread+0x1bc>
    553c:	43844783          	lbu	a5,1080(s0)
    5540:	fff00493          	li	s1,-1
    5544:	0017f793          	andi	a5,a5,1
    5548:	04078863          	beqz	a5,5598 <fl_fread+0xc4>
    554c:	00060593          	mv	a1,a2
    5550:	ffffd097          	auipc	ra,0xffffd
    5554:	614080e7          	jalr	1556(ra) # 2b64 <__mulsi3>
    5558:	00050493          	mv	s1,a0
    555c:	02050e63          	beqz	a0,5598 <fl_fread+0xc4>
    5560:	00842583          	lw	a1,8(s0)
    5564:	00c42783          	lw	a5,12(s0)
    5568:	12f5f463          	bgeu	a1,a5,5690 <fl_fread+0x1bc>
    556c:	00b50733          	add	a4,a0,a1
    5570:	00e7f463          	bgeu	a5,a4,5578 <fl_fread+0xa4>
    5574:	40b784b3          	sub	s1,a5,a1
    5578:	0095da13          	srli	s4,a1,0x9
    557c:	1ff5f913          	andi	s2,a1,511
    5580:	00000993          	li	s3,0
    5584:	23040b13          	addi	s6,s0,560
    5588:	20000b93          	li	s7,512
    558c:	1ff00c13          	li	s8,511
    5590:	0499c063          	blt	s3,s1,55d0 <fl_fread+0xfc>
    5594:	00098493          	mv	s1,s3
    5598:	03c12083          	lw	ra,60(sp)
    559c:	03812403          	lw	s0,56(sp)
    55a0:	03012903          	lw	s2,48(sp)
    55a4:	02c12983          	lw	s3,44(sp)
    55a8:	02812a03          	lw	s4,40(sp)
    55ac:	02412a83          	lw	s5,36(sp)
    55b0:	02012b03          	lw	s6,32(sp)
    55b4:	01c12b83          	lw	s7,28(sp)
    55b8:	01812c03          	lw	s8,24(sp)
    55bc:	01412c83          	lw	s9,20(sp)
    55c0:	00048513          	mv	a0,s1
    55c4:	03412483          	lw	s1,52(sp)
    55c8:	04010113          	addi	sp,sp,64
    55cc:	00008067          	ret
    55d0:	04091663          	bnez	s2,561c <fl_fread+0x148>
    55d4:	413486b3          	sub	a3,s1,s3
    55d8:	04dc5263          	bge	s8,a3,561c <fl_fread+0x148>
    55dc:	4096d693          	srai	a3,a3,0x9
    55e0:	013a8633          	add	a2,s5,s3
    55e4:	000a0593          	mv	a1,s4
    55e8:	00040513          	mv	a0,s0
    55ec:	fffff097          	auipc	ra,0xfffff
    55f0:	5ec080e7          	jalr	1516(ra) # 4bd8 <_read_sectors>
    55f4:	fa0500e3          	beqz	a0,5594 <fl_fread+0xc0>
    55f8:	00951c93          	slli	s9,a0,0x9
    55fc:	000c8613          	mv	a2,s9
    5600:	00aa0a33          	add	s4,s4,a0
    5604:	00842783          	lw	a5,8(s0)
    5608:	00c989b3          	add	s3,s3,a2
    560c:	00000913          	li	s2,0
    5610:	019787b3          	add	a5,a5,s9
    5614:	00f42423          	sw	a5,8(s0)
    5618:	f79ff06f          	j	5590 <fl_fread+0xbc>
    561c:	43042783          	lw	a5,1072(s0)
    5620:	03478e63          	beq	a5,s4,565c <fl_fread+0x188>
    5624:	43442783          	lw	a5,1076(s0)
    5628:	00078863          	beqz	a5,5638 <fl_fread+0x164>
    562c:	00040513          	mv	a0,s0
    5630:	00000097          	auipc	ra,0x0
    5634:	d3c080e7          	jalr	-708(ra) # 536c <fl_fflush>
    5638:	00100693          	li	a3,1
    563c:	000b0613          	mv	a2,s6
    5640:	000a0593          	mv	a1,s4
    5644:	00040513          	mv	a0,s0
    5648:	fffff097          	auipc	ra,0xfffff
    564c:	590080e7          	jalr	1424(ra) # 4bd8 <_read_sectors>
    5650:	f40502e3          	beqz	a0,5594 <fl_fread+0xc0>
    5654:	43442823          	sw	s4,1072(s0)
    5658:	42042a23          	sw	zero,1076(s0)
    565c:	412b87b3          	sub	a5,s7,s2
    5660:	41348633          	sub	a2,s1,s3
    5664:	00c7d463          	bge	a5,a2,566c <fl_fread+0x198>
    5668:	00078613          	mv	a2,a5
    566c:	012b05b3          	add	a1,s6,s2
    5670:	013a8533          	add	a0,s5,s3
    5674:	00060c93          	mv	s9,a2
    5678:	00c12423          	sw	a2,8(sp)
    567c:	ffffd097          	auipc	ra,0xffffd
    5680:	d60080e7          	jalr	-672(ra) # 23dc <memcpy>
    5684:	00812603          	lw	a2,8(sp)
    5688:	001a0a13          	addi	s4,s4,1
    568c:	f79ff06f          	j	5604 <fl_fread+0x130>
    5690:	fff00493          	li	s1,-1
    5694:	f05ff06f          	j	5598 <fl_fread+0xc4>

00005698 <fatfs_allocate_free_space>:
    5698:	fd010113          	addi	sp,sp,-48
    569c:	02112623          	sw	ra,44(sp)
    56a0:	02812423          	sw	s0,40(sp)
    56a4:	02912223          	sw	s1,36(sp)
    56a8:	03212023          	sw	s2,32(sp)
    56ac:	01312e23          	sw	s3,28(sp)
    56b0:	01412c23          	sw	s4,24(sp)
    56b4:	01512a23          	sw	s5,20(sp)
    56b8:	02069863          	bnez	a3,56e8 <fatfs_allocate_free_space+0x50>
    56bc:	00000413          	li	s0,0
    56c0:	02c12083          	lw	ra,44(sp)
    56c4:	00040513          	mv	a0,s0
    56c8:	02812403          	lw	s0,40(sp)
    56cc:	02412483          	lw	s1,36(sp)
    56d0:	02012903          	lw	s2,32(sp)
    56d4:	01c12983          	lw	s3,28(sp)
    56d8:	01812a03          	lw	s4,24(sp)
    56dc:	01412a83          	lw	s5,20(sp)
    56e0:	03010113          	addi	sp,sp,48
    56e4:	00008067          	ret
    56e8:	02452783          	lw	a5,36(a0)
    56ec:	00058a13          	mv	s4,a1
    56f0:	fff00593          	li	a1,-1
    56f4:	00050493          	mv	s1,a0
    56f8:	00068913          	mv	s2,a3
    56fc:	00060993          	mv	s3,a2
    5700:	00b78663          	beq	a5,a1,570c <fatfs_allocate_free_space+0x74>
    5704:	fffff097          	auipc	ra,0xfffff
    5708:	620080e7          	jalr	1568(ra) # 4d24 <fatfs_set_fs_info_next_free_cluster>
    570c:	0004c783          	lbu	a5,0(s1)
    5710:	00090513          	mv	a0,s2
    5714:	00979a93          	slli	s5,a5,0x9
    5718:	000a8593          	mv	a1,s5
    571c:	ffffd097          	auipc	ra,0xffffd
    5720:	bf8080e7          	jalr	-1032(ra) # 2314 <__udivsi3>
    5724:	00050413          	mv	s0,a0
    5728:	00050593          	mv	a1,a0
    572c:	000a8513          	mv	a0,s5
    5730:	ffffd097          	auipc	ra,0xffffd
    5734:	434080e7          	jalr	1076(ra) # 2b64 <__mulsi3>
    5738:	41250533          	sub	a0,a0,s2
    573c:	00a03533          	snez	a0,a0
    5740:	00a40933          	add	s2,s0,a0
    5744:	040a0463          	beqz	s4,578c <fatfs_allocate_free_space+0xf4>
    5748:	0084a583          	lw	a1,8(s1)
    574c:	00c10613          	addi	a2,sp,12
    5750:	00048513          	mv	a0,s1
    5754:	fffff097          	auipc	ra,0xfffff
    5758:	680080e7          	jalr	1664(ra) # 4dd4 <fatfs_find_blank_cluster>
    575c:	00050413          	mv	s0,a0
    5760:	f4050ee3          	beqz	a0,56bc <fatfs_allocate_free_space+0x24>
    5764:	00100793          	li	a5,1
    5768:	02f91663          	bne	s2,a5,5794 <fatfs_allocate_free_space+0xfc>
    576c:	00c12903          	lw	s2,12(sp)
    5770:	fff00613          	li	a2,-1
    5774:	00048513          	mv	a0,s1
    5778:	00090593          	mv	a1,s2
    577c:	fffff097          	auipc	ra,0xfffff
    5780:	76c080e7          	jalr	1900(ra) # 4ee8 <fatfs_fat_set_cluster>
    5784:	0129a023          	sw	s2,0(s3)
    5788:	f39ff06f          	j	56c0 <fatfs_allocate_free_space+0x28>
    578c:	0009a783          	lw	a5,0(s3)
    5790:	00f12623          	sw	a5,12(sp)
    5794:	00090613          	mv	a2,s2
    5798:	00c10593          	addi	a1,sp,12
    579c:	00048513          	mv	a0,s1
    57a0:	00000097          	auipc	ra,0x0
    57a4:	954080e7          	jalr	-1708(ra) # 50f4 <fatfs_add_free_space>
    57a8:	00050413          	mv	s0,a0
    57ac:	f15ff06f          	j	56c0 <fatfs_allocate_free_space+0x28>

000057b0 <fatfs_add_file_entry>:
    57b0:	03852883          	lw	a7,56(a0)
    57b4:	30088e63          	beqz	a7,5ad0 <fatfs_add_file_entry+0x320>
    57b8:	f8010113          	addi	sp,sp,-128
    57bc:	06812c23          	sw	s0,120(sp)
    57c0:	00050413          	mv	s0,a0
    57c4:	00060513          	mv	a0,a2
    57c8:	06912a23          	sw	s1,116(sp)
    57cc:	07512223          	sw	s5,100(sp)
    57d0:	00f12c23          	sw	a5,24(sp)
    57d4:	00e12a23          	sw	a4,20(sp)
    57d8:	06112e23          	sw	ra,124(sp)
    57dc:	07212823          	sw	s2,112(sp)
    57e0:	07312623          	sw	s3,108(sp)
    57e4:	07412423          	sw	s4,104(sp)
    57e8:	07612023          	sw	s6,96(sp)
    57ec:	05712e23          	sw	s7,92(sp)
    57f0:	05812c23          	sw	s8,88(sp)
    57f4:	05912a23          	sw	s9,84(sp)
    57f8:	05a12823          	sw	s10,80(sp)
    57fc:	05b12623          	sw	s11,76(sp)
    5800:	01012e23          	sw	a6,28(sp)
    5804:	00068a93          	mv	s5,a3
    5808:	00c12823          	sw	a2,16(sp)
    580c:	00b12423          	sw	a1,8(sp)
    5810:	ffffe097          	auipc	ra,0xffffe
    5814:	a48080e7          	jalr	-1464(ra) # 3258 <fatfs_lfn_entries_required>
    5818:	00150713          	addi	a4,a0,1
    581c:	00100793          	li	a5,1
    5820:	00050493          	mv	s1,a0
    5824:	2ae7f263          	bgeu	a5,a4,5ac8 <fatfs_add_file_entry+0x318>
    5828:	00000a13          	li	s4,0
    582c:	00000993          	li	s3,0
    5830:	00000913          	li	s2,0
    5834:	00000c93          	li	s9,0
    5838:	00000b13          	li	s6,0
    583c:	01000c13          	li	s8,16
    5840:	00812583          	lw	a1,8(sp)
    5844:	00000693          	li	a3,0
    5848:	000b0613          	mv	a2,s6
    584c:	00040513          	mv	a0,s0
    5850:	000b0b93          	mv	s7,s6
    5854:	ffffe097          	auipc	ra,0xffffe
    5858:	7f4080e7          	jalr	2036(ra) # 4048 <fatfs_sector_reader>
    585c:	18050463          	beqz	a0,59e4 <fatfs_add_file_entry+0x234>
    5860:	001b0b13          	addi	s6,s6,1
    5864:	04440793          	addi	a5,s0,68
    5868:	000c8d13          	mv	s10,s9
    586c:	00000d93          	li	s11,0
    5870:	00078513          	mv	a0,a5
    5874:	00f12623          	sw	a5,12(sp)
    5878:	ffffe097          	auipc	ra,0xffffe
    587c:	8f8080e7          	jalr	-1800(ra) # 3170 <fatfs_entry_lfn_text>
    5880:	00c12783          	lw	a5,12(sp)
    5884:	00050c93          	mv	s9,a0
    5888:	02050c63          	beqz	a0,58c0 <fatfs_add_file_entry+0x110>
    588c:	020d0463          	beqz	s10,58b4 <fatfs_add_file_entry+0x104>
    5890:	00090c93          	mv	s9,s2
    5894:	000c8913          	mv	s2,s9
    5898:	001d0c93          	addi	s9,s10,1
    589c:	001d8d93          	addi	s11,s11,1
    58a0:	0ffdfd93          	zext.b	s11,s11
    58a4:	02078793          	addi	a5,a5,32
    58a8:	f98d8ce3          	beq	s11,s8,5840 <fatfs_add_file_entry+0x90>
    58ac:	000c8d13          	mv	s10,s9
    58b0:	fc1ff06f          	j	5870 <fatfs_add_file_entry+0xc0>
    58b4:	000d8a13          	mv	s4,s11
    58b8:	000b8993          	mv	s3,s7
    58bc:	fd9ff06f          	j	5894 <fatfs_add_file_entry+0xe4>
    58c0:	0007c683          	lbu	a3,0(a5)
    58c4:	0e500713          	li	a4,229
    58c8:	10e69863          	bne	a3,a4,59d8 <fatfs_add_file_entry+0x228>
    58cc:	000d1863          	bnez	s10,58dc <fatfs_add_file_entry+0x12c>
    58d0:	000d8a13          	mv	s4,s11
    58d4:	000b8993          	mv	s3,s7
    58d8:	00100913          	li	s2,1
    58dc:	fa9d4ee3          	blt	s10,s1,5898 <fatfs_add_file_entry+0xe8>
    58e0:	00ba8693          	addi	a3,s5,11
    58e4:	000a8713          	mv	a4,s5
    58e8:	00000913          	li	s2,0
    58ec:	00074603          	lbu	a2,0(a4)
    58f0:	00195793          	srli	a5,s2,0x1
    58f4:	00791913          	slli	s2,s2,0x7
    58f8:	012787b3          	add	a5,a5,s2
    58fc:	00170713          	addi	a4,a4,1
    5900:	00c787b3          	add	a5,a5,a2
    5904:	0ff7f913          	zext.b	s2,a5
    5908:	fed712e3          	bne	a4,a3,58ec <fatfs_add_file_entry+0x13c>
    590c:	00098b13          	mv	s6,s3
    5910:	00000d13          	li	s10,0
    5914:	01000b93          	li	s7,16
    5918:	00812583          	lw	a1,8(sp)
    591c:	00000693          	li	a3,0
    5920:	000b0613          	mv	a2,s6
    5924:	00040513          	mv	a0,s0
    5928:	ffffe097          	auipc	ra,0xffffe
    592c:	720080e7          	jalr	1824(ra) # 4048 <fatfs_sector_reader>
    5930:	18050c63          	beqz	a0,5ac8 <fatfs_add_file_entry+0x318>
    5934:	04440c93          	addi	s9,s0,68
    5938:	413b0db3          	sub	s11,s6,s3
    593c:	00000793          	li	a5,0
    5940:	00000c13          	li	s8,0
    5944:	01912623          	sw	s9,12(sp)
    5948:	000d1663          	bnez	s10,5954 <fatfs_add_file_entry+0x1a4>
    594c:	154c1863          	bne	s8,s4,5a9c <fatfs_add_file_entry+0x2ec>
    5950:	140d9663          	bnez	s11,5a9c <fatfs_add_file_entry+0x2ec>
    5954:	12049263          	bnez	s1,5a78 <fatfs_add_file_entry+0x2c8>
    5958:	01c12703          	lw	a4,28(sp)
    595c:	01412603          	lw	a2,20(sp)
    5960:	01812583          	lw	a1,24(sp)
    5964:	02010693          	addi	a3,sp,32
    5968:	000a8513          	mv	a0,s5
    596c:	ffffe097          	auipc	ra,0xffffe
    5970:	a30080e7          	jalr	-1488(ra) # 339c <fatfs_sfn_create_entry>
    5974:	02000613          	li	a2,32
    5978:	00c105b3          	add	a1,sp,a2
    597c:	000c8513          	mv	a0,s9
    5980:	ffffd097          	auipc	ra,0xffffd
    5984:	a5c080e7          	jalr	-1444(ra) # 23dc <memcpy>
    5988:	03842783          	lw	a5,56(s0)
    598c:	00c12583          	lw	a1,12(sp)
    5990:	24442503          	lw	a0,580(s0)
    5994:	00100613          	li	a2,1
    5998:	000780e7          	jalr	a5
    599c:	07c12083          	lw	ra,124(sp)
    59a0:	07812403          	lw	s0,120(sp)
    59a4:	07412483          	lw	s1,116(sp)
    59a8:	07012903          	lw	s2,112(sp)
    59ac:	06c12983          	lw	s3,108(sp)
    59b0:	06812a03          	lw	s4,104(sp)
    59b4:	06412a83          	lw	s5,100(sp)
    59b8:	06012b03          	lw	s6,96(sp)
    59bc:	05c12b83          	lw	s7,92(sp)
    59c0:	05812c03          	lw	s8,88(sp)
    59c4:	05412c83          	lw	s9,84(sp)
    59c8:	05012d03          	lw	s10,80(sp)
    59cc:	04c12d83          	lw	s11,76(sp)
    59d0:	08010113          	addi	sp,sp,128
    59d4:	00008067          	ret
    59d8:	ee068ae3          	beqz	a3,58cc <fatfs_add_file_entry+0x11c>
    59dc:	00000913          	li	s2,0
    59e0:	ebdff06f          	j	589c <fatfs_add_file_entry+0xec>
    59e4:	00842583          	lw	a1,8(s0)
    59e8:	02010613          	addi	a2,sp,32
    59ec:	00040513          	mv	a0,s0
    59f0:	fffff097          	auipc	ra,0xfffff
    59f4:	3e4080e7          	jalr	996(ra) # 4dd4 <fatfs_find_blank_cluster>
    59f8:	0c050863          	beqz	a0,5ac8 <fatfs_add_file_entry+0x318>
    59fc:	02012b83          	lw	s7,32(sp)
    5a00:	00812583          	lw	a1,8(sp)
    5a04:	00040513          	mv	a0,s0
    5a08:	000b8613          	mv	a2,s7
    5a0c:	fffff097          	auipc	ra,0xfffff
    5a10:	64c080e7          	jalr	1612(ra) # 5058 <fatfs_fat_add_cluster_to_chain>
    5a14:	0a050a63          	beqz	a0,5ac8 <fatfs_add_file_entry+0x318>
    5a18:	20000613          	li	a2,512
    5a1c:	00000593          	li	a1,0
    5a20:	04440513          	addi	a0,s0,68
    5a24:	ffffd097          	auipc	ra,0xffffd
    5a28:	99c080e7          	jalr	-1636(ra) # 23c0 <memset>
    5a2c:	00000c13          	li	s8,0
    5a30:	00044783          	lbu	a5,0(s0)
    5a34:	00fc6a63          	bltu	s8,a5,5a48 <fatfs_add_file_entry+0x298>
    5a38:	ea0914e3          	bnez	s2,58e0 <fatfs_add_file_entry+0x130>
    5a3c:	000b0993          	mv	s3,s6
    5a40:	00000a13          	li	s4,0
    5a44:	e9dff06f          	j	58e0 <fatfs_add_file_entry+0x130>
    5a48:	00000693          	li	a3,0
    5a4c:	000c0613          	mv	a2,s8
    5a50:	000b8593          	mv	a1,s7
    5a54:	00040513          	mv	a0,s0
    5a58:	ffffd097          	auipc	ra,0xffffd
    5a5c:	4ec080e7          	jalr	1260(ra) # 2f44 <fatfs_write_sector>
    5a60:	06050463          	beqz	a0,5ac8 <fatfs_add_file_entry+0x318>
    5a64:	001c0c13          	addi	s8,s8,1
    5a68:	0ffc7c13          	zext.b	s8,s8
    5a6c:	fc5ff06f          	j	5a30 <fatfs_add_file_entry+0x280>
    5a70:	001b0b13          	addi	s6,s6,1
    5a74:	ea5ff06f          	j	5918 <fatfs_add_file_entry+0x168>
    5a78:	01012503          	lw	a0,16(sp)
    5a7c:	fff48493          	addi	s1,s1,-1
    5a80:	00090693          	mv	a3,s2
    5a84:	00048613          	mv	a2,s1
    5a88:	000c8593          	mv	a1,s9
    5a8c:	ffffd097          	auipc	ra,0xffffd
    5a90:	7fc080e7          	jalr	2044(ra) # 3288 <fatfs_filename_to_lfn>
    5a94:	00100d13          	li	s10,1
    5a98:	000d0793          	mv	a5,s10
    5a9c:	001c0c13          	addi	s8,s8,1
    5aa0:	0ffc7c13          	zext.b	s8,s8
    5aa4:	020c8c93          	addi	s9,s9,32
    5aa8:	eb7c10e3          	bne	s8,s7,5948 <fatfs_add_file_entry+0x198>
    5aac:	fc0782e3          	beqz	a5,5a70 <fatfs_add_file_entry+0x2c0>
    5ab0:	03842783          	lw	a5,56(s0)
    5ab4:	00c12583          	lw	a1,12(sp)
    5ab8:	24442503          	lw	a0,580(s0)
    5abc:	00100613          	li	a2,1
    5ac0:	000780e7          	jalr	a5
    5ac4:	fa0516e3          	bnez	a0,5a70 <fatfs_add_file_entry+0x2c0>
    5ac8:	00000513          	li	a0,0
    5acc:	ed1ff06f          	j	599c <fatfs_add_file_entry+0x1ec>
    5ad0:	00000513          	li	a0,0
    5ad4:	00008067          	ret

00005ad8 <fl_fopen>:
    5ad8:	000067b7          	lui	a5,0x6
    5adc:	4747a783          	lw	a5,1140(a5) # 6474 <_filelib_init>
    5ae0:	fa010113          	addi	sp,sp,-96
    5ae4:	05212823          	sw	s2,80(sp)
    5ae8:	03a12823          	sw	s10,48(sp)
    5aec:	04112e23          	sw	ra,92(sp)
    5af0:	04812c23          	sw	s0,88(sp)
    5af4:	04912a23          	sw	s1,84(sp)
    5af8:	05312623          	sw	s3,76(sp)
    5afc:	05412423          	sw	s4,72(sp)
    5b00:	05512223          	sw	s5,68(sp)
    5b04:	05612023          	sw	s6,64(sp)
    5b08:	03712e23          	sw	s7,60(sp)
    5b0c:	03812c23          	sw	s8,56(sp)
    5b10:	03912a23          	sw	s9,52(sp)
    5b14:	00050d13          	mv	s10,a0
    5b18:	00058913          	mv	s2,a1
    5b1c:	00079663          	bnez	a5,5b28 <fl_fopen+0x50>
    5b20:	ffffd097          	auipc	ra,0xffffd
    5b24:	4d8080e7          	jalr	1240(ra) # 2ff8 <fl_init>
    5b28:	000067b7          	lui	a5,0x6
    5b2c:	4707a783          	lw	a5,1136(a5) # 6470 <_filelib_valid>
    5b30:	00193713          	seqz	a4,s2
    5b34:	0017b793          	seqz	a5,a5
    5b38:	00e7e7b3          	or	a5,a5,a4
    5b3c:	36079e63          	bnez	a5,5eb8 <fl_fopen+0x3e0>
    5b40:	360d0c63          	beqz	s10,5eb8 <fl_fopen+0x3e0>
    5b44:	00000493          	li	s1,0
    5b48:	00000413          	li	s0,0
    5b4c:	05700993          	li	s3,87
    5b50:	07200a13          	li	s4,114
    5b54:	07700b13          	li	s6,119
    5b58:	06100b93          	li	s7,97
    5b5c:	06200c13          	li	s8,98
    5b60:	04100a93          	li	s5,65
    5b64:	04200c93          	li	s9,66
    5b68:	00090513          	mv	a0,s2
    5b6c:	ffffd097          	auipc	ra,0xffffd
    5b70:	894080e7          	jalr	-1900(ra) # 2400 <strlen>
    5b74:	10a44a63          	blt	s0,a0,5c88 <fl_fopen+0x1b0>
    5b78:	000079b7          	lui	s3,0x7
    5b7c:	b4098a13          	addi	s4,s3,-1216 # 6b40 <_fs>
    5b80:	038a2783          	lw	a5,56(s4)
    5b84:	00079463          	bnez	a5,5b8c <fl_fopen+0xb4>
    5b88:	fd94f493          	andi	s1,s1,-39
    5b8c:	03ca2783          	lw	a5,60(s4)
    5b90:	00078463          	beqz	a5,5b98 <fl_fopen+0xc0>
    5b94:	000780e7          	jalr	a5
    5b98:	0014f793          	andi	a5,s1,1
    5b9c:	18079263          	bnez	a5,5d20 <fl_fopen+0x248>
    5ba0:	0204f793          	andi	a5,s1,32
    5ba4:	08078c63          	beqz	a5,5c3c <fl_fopen+0x164>
    5ba8:	038a2783          	lw	a5,56(s4)
    5bac:	06078a63          	beqz	a5,5c20 <fl_fopen+0x148>
    5bb0:	ffffd097          	auipc	ra,0xffffd
    5bb4:	258080e7          	jalr	600(ra) # 2e08 <_allocate_file>
    5bb8:	00050413          	mv	s0,a0
    5bbc:	06050263          	beqz	a0,5c20 <fl_fopen+0x148>
    5bc0:	01450a93          	addi	s5,a0,20
    5bc4:	10400613          	li	a2,260
    5bc8:	00000593          	li	a1,0
    5bcc:	000a8513          	mv	a0,s5
    5bd0:	ffffc097          	auipc	ra,0xffffc
    5bd4:	7f0080e7          	jalr	2032(ra) # 23c0 <memset>
    5bd8:	11840b13          	addi	s6,s0,280
    5bdc:	10400613          	li	a2,260
    5be0:	00000593          	li	a1,0
    5be4:	000b0513          	mv	a0,s6
    5be8:	ffffc097          	auipc	ra,0xffffc
    5bec:	7d8080e7          	jalr	2008(ra) # 23c0 <memset>
    5bf0:	10400713          	li	a4,260
    5bf4:	000b0693          	mv	a3,s6
    5bf8:	00070613          	mv	a2,a4
    5bfc:	000a8593          	mv	a1,s5
    5c00:	000d0513          	mv	a0,s10
    5c04:	ffffe097          	auipc	ra,0xffffe
    5c08:	c88080e7          	jalr	-888(ra) # 388c <fatfs_split_path>
    5c0c:	fff00793          	li	a5,-1
    5c10:	12f51663          	bne	a0,a5,5d3c <fl_fopen+0x264>
    5c14:	00040513          	mv	a0,s0
    5c18:	ffffd097          	auipc	ra,0xffffd
    5c1c:	268080e7          	jalr	616(ra) # 2e80 <_free_file>
    5c20:	00000413          	li	s0,0
    5c24:	0214f793          	andi	a5,s1,33
    5c28:	02000713          	li	a4,32
    5c2c:	28e79263          	bne	a5,a4,5eb0 <fl_fopen+0x3d8>
    5c30:	10041263          	bnez	s0,5d34 <fl_fopen+0x25c>
    5c34:	0064f793          	andi	a5,s1,6
    5c38:	26079463          	bnez	a5,5ea0 <fl_fopen+0x3c8>
    5c3c:	00000413          	li	s0,0
    5c40:	040a2783          	lw	a5,64(s4)
    5c44:	00078463          	beqz	a5,5c4c <fl_fopen+0x174>
    5c48:	000780e7          	jalr	a5
    5c4c:	05c12083          	lw	ra,92(sp)
    5c50:	00040513          	mv	a0,s0
    5c54:	05812403          	lw	s0,88(sp)
    5c58:	05412483          	lw	s1,84(sp)
    5c5c:	05012903          	lw	s2,80(sp)
    5c60:	04c12983          	lw	s3,76(sp)
    5c64:	04812a03          	lw	s4,72(sp)
    5c68:	04412a83          	lw	s5,68(sp)
    5c6c:	04012b03          	lw	s6,64(sp)
    5c70:	03c12b83          	lw	s7,60(sp)
    5c74:	03812c03          	lw	s8,56(sp)
    5c78:	03412c83          	lw	s9,52(sp)
    5c7c:	03012d03          	lw	s10,48(sp)
    5c80:	06010113          	addi	sp,sp,96
    5c84:	00008067          	ret
    5c88:	008907b3          	add	a5,s2,s0
    5c8c:	0007c783          	lbu	a5,0(a5)
    5c90:	05378863          	beq	a5,s3,5ce0 <fl_fopen+0x208>
    5c94:	02f9e863          	bltu	s3,a5,5cc4 <fl_fopen+0x1ec>
    5c98:	05578863          	beq	a5,s5,5ce8 <fl_fopen+0x210>
    5c9c:	00faea63          	bltu	s5,a5,5cb0 <fl_fopen+0x1d8>
    5ca0:	02b00713          	li	a4,43
    5ca4:	04e78663          	beq	a5,a4,5cf0 <fl_fopen+0x218>
    5ca8:	00140413          	addi	s0,s0,1
    5cac:	ebdff06f          	j	5b68 <fl_fopen+0x90>
    5cb0:	03978263          	beq	a5,s9,5cd4 <fl_fopen+0x1fc>
    5cb4:	05200713          	li	a4,82
    5cb8:	fee798e3          	bne	a5,a4,5ca8 <fl_fopen+0x1d0>
    5cbc:	0014e493          	ori	s1,s1,1
    5cc0:	fe9ff06f          	j	5ca8 <fl_fopen+0x1d0>
    5cc4:	ff478ce3          	beq	a5,s4,5cbc <fl_fopen+0x1e4>
    5cc8:	00fa6a63          	bltu	s4,a5,5cdc <fl_fopen+0x204>
    5ccc:	01778e63          	beq	a5,s7,5ce8 <fl_fopen+0x210>
    5cd0:	fd879ce3          	bne	a5,s8,5ca8 <fl_fopen+0x1d0>
    5cd4:	0084e493          	ori	s1,s1,8
    5cd8:	fd1ff06f          	j	5ca8 <fl_fopen+0x1d0>
    5cdc:	fd6796e3          	bne	a5,s6,5ca8 <fl_fopen+0x1d0>
    5ce0:	0324e493          	ori	s1,s1,50
    5ce4:	fc5ff06f          	j	5ca8 <fl_fopen+0x1d0>
    5ce8:	0264e493          	ori	s1,s1,38
    5cec:	fbdff06f          	j	5ca8 <fl_fopen+0x1d0>
    5cf0:	0014f793          	andi	a5,s1,1
    5cf4:	00078663          	beqz	a5,5d00 <fl_fopen+0x228>
    5cf8:	0024e493          	ori	s1,s1,2
    5cfc:	fadff06f          	j	5ca8 <fl_fopen+0x1d0>
    5d00:	0024f793          	andi	a5,s1,2
    5d04:	00078663          	beqz	a5,5d10 <fl_fopen+0x238>
    5d08:	0314e493          	ori	s1,s1,49
    5d0c:	f9dff06f          	j	5ca8 <fl_fopen+0x1d0>
    5d10:	0044f793          	andi	a5,s1,4
    5d14:	f8078ae3          	beqz	a5,5ca8 <fl_fopen+0x1d0>
    5d18:	0274e493          	ori	s1,s1,39
    5d1c:	f8dff06f          	j	5ca8 <fl_fopen+0x1d0>
    5d20:	000d0513          	mv	a0,s10
    5d24:	fffff097          	auipc	ra,0xfffff
    5d28:	81c080e7          	jalr	-2020(ra) # 4540 <_open_file>
    5d2c:	00050413          	mv	s0,a0
    5d30:	e60508e3          	beqz	a0,5ba0 <fl_fopen+0xc8>
    5d34:	42940c23          	sb	s1,1080(s0)
    5d38:	f09ff06f          	j	5c40 <fl_fopen+0x168>
    5d3c:	00040513          	mv	a0,s0
    5d40:	ffffe097          	auipc	ra,0xffffe
    5d44:	dc8080e7          	jalr	-568(ra) # 3b08 <_check_file_open>
    5d48:	00050913          	mv	s2,a0
    5d4c:	ec0514e3          	bnez	a0,5c14 <fl_fopen+0x13c>
    5d50:	01444783          	lbu	a5,20(s0)
    5d54:	0e079663          	bnez	a5,5e40 <fl_fopen+0x368>
    5d58:	008a2783          	lw	a5,8(s4)
    5d5c:	00f42023          	sw	a5,0(s0)
    5d60:	00042583          	lw	a1,0(s0)
    5d64:	01010693          	addi	a3,sp,16
    5d68:	000b0613          	mv	a2,s6
    5d6c:	b4098513          	addi	a0,s3,-1216
    5d70:	ffffe097          	auipc	ra,0xffffe
    5d74:	428080e7          	jalr	1064(ra) # 4198 <fatfs_get_file_entry>
    5d78:	00100693          	li	a3,1
    5d7c:	e8d50ce3          	beq	a0,a3,5c14 <fl_fopen+0x13c>
    5d80:	00042223          	sw	zero,4(s0)
    5d84:	00440613          	addi	a2,s0,4
    5d88:	00068593          	mv	a1,a3
    5d8c:	b4098513          	addi	a0,s3,-1216
    5d90:	00000097          	auipc	ra,0x0
    5d94:	908080e7          	jalr	-1784(ra) # 5698 <fatfs_allocate_free_space>
    5d98:	e6050ee3          	beqz	a0,5c14 <fl_fopen+0x13c>
    5d9c:	00002ab7          	lui	s5,0x2
    5da0:	21c40b93          	addi	s7,s0,540
    5da4:	b4098c13          	addi	s8,s3,-1216
    5da8:	70fa8a93          	addi	s5,s5,1807 # 270f <display_framebuffer+0x3>
    5dac:	000b0593          	mv	a1,s6
    5db0:	00410513          	addi	a0,sp,4
    5db4:	ffffd097          	auipc	ra,0xffffd
    5db8:	68c080e7          	jalr	1676(ra) # 3440 <fatfs_lfn_create_sfn>
    5dbc:	08090e63          	beqz	s2,5e58 <fl_fopen+0x380>
    5dc0:	00090613          	mv	a2,s2
    5dc4:	00410593          	addi	a1,sp,4
    5dc8:	000b8513          	mv	a0,s7
    5dcc:	ffffd097          	auipc	ra,0xffffd
    5dd0:	7f0080e7          	jalr	2032(ra) # 35bc <fatfs_lfn_generate_tail>
    5dd4:	00042583          	lw	a1,0(s0)
    5dd8:	000b8613          	mv	a2,s7
    5ddc:	000c0513          	mv	a0,s8
    5de0:	fffff097          	auipc	ra,0xfffff
    5de4:	8d4080e7          	jalr	-1836(ra) # 46b4 <fatfs_sfn_exists>
    5de8:	00050663          	beqz	a0,5df4 <fl_fopen+0x31c>
    5dec:	00190913          	addi	s2,s2,1
    5df0:	fb591ee3          	bne	s2,s5,5dac <fl_fopen+0x2d4>
    5df4:	00442703          	lw	a4,4(s0)
    5df8:	000027b7          	lui	a5,0x2
    5dfc:	70f78793          	addi	a5,a5,1807 # 270f <display_framebuffer+0x3>
    5e00:	00070593          	mv	a1,a4
    5e04:	02f90663          	beq	s2,a5,5e30 <fl_fopen+0x358>
    5e08:	00042583          	lw	a1,0(s0)
    5e0c:	00000813          	li	a6,0
    5e10:	00000793          	li	a5,0
    5e14:	000b8693          	mv	a3,s7
    5e18:	000b0613          	mv	a2,s6
    5e1c:	b4098513          	addi	a0,s3,-1216
    5e20:	00000097          	auipc	ra,0x0
    5e24:	990080e7          	jalr	-1648(ra) # 57b0 <fatfs_add_file_entry>
    5e28:	04051463          	bnez	a0,5e70 <fl_fopen+0x398>
    5e2c:	00442583          	lw	a1,4(s0)
    5e30:	b4098513          	addi	a0,s3,-1216
    5e34:	fffff097          	auipc	ra,0xfffff
    5e38:	1b4080e7          	jalr	436(ra) # 4fe8 <fatfs_free_cluster_chain>
    5e3c:	dd9ff06f          	j	5c14 <fl_fopen+0x13c>
    5e40:	00040593          	mv	a1,s0
    5e44:	000a8513          	mv	a0,s5
    5e48:	ffffe097          	auipc	ra,0xffffe
    5e4c:	54c080e7          	jalr	1356(ra) # 4394 <_open_directory>
    5e50:	f00518e3          	bnez	a0,5d60 <fl_fopen+0x288>
    5e54:	dc1ff06f          	j	5c14 <fl_fopen+0x13c>
    5e58:	00b00613          	li	a2,11
    5e5c:	00410593          	addi	a1,sp,4
    5e60:	000b8513          	mv	a0,s7
    5e64:	ffffc097          	auipc	ra,0xffffc
    5e68:	578080e7          	jalr	1400(ra) # 23dc <memcpy>
    5e6c:	f69ff06f          	j	5dd4 <fl_fopen+0x2fc>
    5e70:	fff00793          	li	a5,-1
    5e74:	00042623          	sw	zero,12(s0)
    5e78:	00042423          	sw	zero,8(s0)
    5e7c:	42f42823          	sw	a5,1072(s0)
    5e80:	42042a23          	sw	zero,1076(s0)
    5e84:	00042823          	sw	zero,16(s0)
    5e88:	22f42423          	sw	a5,552(s0)
    5e8c:	22f42623          	sw	a5,556(s0)
    5e90:	b4098513          	addi	a0,s3,-1216
    5e94:	ffffe097          	auipc	ra,0xffffe
    5e98:	054080e7          	jalr	84(ra) # 3ee8 <fatfs_fat_purge>
    5e9c:	d89ff06f          	j	5c24 <fl_fopen+0x14c>
    5ea0:	000d0513          	mv	a0,s10
    5ea4:	ffffe097          	auipc	ra,0xffffe
    5ea8:	69c080e7          	jalr	1692(ra) # 4540 <_open_file>
    5eac:	00050413          	mv	s0,a0
    5eb0:	e80412e3          	bnez	s0,5d34 <fl_fopen+0x25c>
    5eb4:	d89ff06f          	j	5c3c <fl_fopen+0x164>
    5eb8:	00000413          	li	s0,0
    5ebc:	d91ff06f          	j	5c4c <fl_fopen+0x174>

00005ec0 <cmd16>:
    5ec0:	02000050 00001500                       P.......

00005ec8 <acmd41>:
    5ec8:	00004069 00000100                       i@......

00005ed0 <cmd55>:
    5ed0:	00000077 00000100                       w.......

00005ed8 <cmd8>:
    5ed8:	01000048 000087aa                       H.......

00005ee0 <cmd0>:
    5ee0:	00000040 00009500                       @.......

00005ee8 <AUDIO>:
    5ee8:	00018000                                ....

00005eec <DISPLAY>:
    5eec:	00014000                                .@..

00005ef0 <LIGHTSHOW>:
    5ef0:	00010400                                ....

00005ef4 <SNDGEN>:
    5ef4:	00010200                                ....

00005ef8 <BUTTONS>:
    5ef8:	00010100                                ....

00005efc <SDCARD>:
    5efc:	00010080                                ....

00005f00 <OLED_RST>:
    5f00:	00010010                                ....

00005f04 <OLED>:
    5f04:	00010008                                ....

00005f08 <LEDS>:
    5f08:	00010004 00006272 20202020 3d3d3d3d     ....rb..    ====
    5f18:	424c4120 20534d55 3d3d3d3d 20202020      ALBUMS ====    
    5f28:	000a0a20 74696e49 72616320 53206574      ...Init carte S
    5f38:	2e2e2e44 0000000a 0000002f 74737953     D......./...Syst
    5f48:	56206d65 6d756c6f 00000065 54535953     em Volume...SYST
    5f58:	007e4d45 6361525b 20656e69 00005d2f     EM~.[Racine /]..
    5f68:	75637541 6c61206e 206d7562 2e20696e     Aucun album ni .
    5f78:	0a776172 756f7274 73206576 6c207275     raw.trouve sur l
    5f88:	44532061 000a0a2e 45524946 203a2032     a SD....FIRE2 : 
    5f98:	6f746572 6d207275 0a756e65 00000000     retour menu.....
    5fa8:	203e6425 000a7325 4f3a3146 69727675     %d> %s..F1:Ouvri
    5fb8:	46202072 654d3a32 2020756e 20202020     r  F2:Menu      
    5fc8:	00000000 25203d3d 3d3d2073 00000a0a     ....== %s ==....
    5fd8:	75637541 6966206e 65696863 722e2072     Aucun fichier .r
    5fe8:	640a7761 20736e61 20746563 75626c61     aw.dans cet albu
    5ff8:	0a0a2e6d 00000000 45524946 203a2032     m.......FIRE2 : 
    6008:	6f746572 61207275 6d75626c 00000a73     retour albums...
    6018:	4c3a3146 20657269 3a324620 75626c41     F1:Lire  F2:Albu
    6028:	2020736d 20202020 00000000 65727245     ms      ....Erre
    6038:	6f207275 72657675 65727574 73250a3a     ur ouverture:.%s
    6048:	0000000a 676d692e 00000000 65766f63     .....img....cove
    6058:	6d692e72 00000067 2e676d69 00776172     r.img...img.raw.
    6068:	676d692f 7761722e 00000000 20202020     /img.raw....    
    6078:	203d3d3d 5443454c 20455255 203d3d3d     === LECTURE === 
    6088:	20202020 000a0a20 75626c41 250a3a6d          ...Album:.%
    6098:	000a0a73 74736950 250a3a65 00000a73     s...Piste:.%s...
    60a8:	50203e20 2059414c 20202020 20202020      > PLAY         
    60b8:	20202020 20202020 00000000 503a3146             ....F1:P
    60c8:	65737561 46202020 74533a32 2020706f     ause   F2:Stop  
    60d8:	20202020 00000000 253a6425 2f642564         ....%d:%d%d/
    60e8:	253a6425 00642564 207c7c20 53554150     %d:%d%d. || PAUS
    60f8:	20202045 20202020 20202020 20202020     E               
    6108:	00000000 20202020 3d3d3d20 4d203d3d     ....     ===== M
    6118:	20554e45 3d3d3d3d 2020203d 000a0a20     ENU =====    ...
    6128:	442f5055 204e574f 6863203a 6973696f     UP/DOWN : choisi
    6138:	00000a72 45524946 20202031 616c203a     r...FIRE1   : la
    6148:	7265636e 0000000a 45524946 20202032     ncer....FIRE2   
    6158:	7571203a 65747469 00000a72 6e696f43     : quitter...Coin
    6168:	74612073 6e696574 3a207374 00642520     s atteints : %d.
    6178:	6c6c6548 6f77206f 21646c72 00000000     Hello world!....
    6188:	7463654c 20727565 69647541 5328206f     Lecteur Audio (S
    6198:	00002944 20445644 6e756f42 28206563     D)..DVD Bounce (
    61a8:	6d726f6e 00296c61 20445644 6e756f42     normal).DVD Boun
    61b8:	28206563 69706172 00296564 74736554     ce (rapide).Test
    61c8:	6e6f7320 696f6320 0000006e 33323130      son coin...0123
    61d8:	37363534 42413938 46454443 00000000     456789ABCDEF....
    61e8:	5f544146 203a5346 6f727245 6f632072     FAT_FS: Error co
    61f8:	20646c75 20746f6e 64616f6c 54414620     uld not load FAT
    6208:	74656420 736c6961 64252820 0a0d2129      details (%d)!..
    6218:	00000000                                ....

0000621c <font>:
    621c:	00000000 00002f00 00030000 14000003     ...../..........
    622c:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
    623c:	03003415 00000000 0000211e 001e2100     .4.......!...!..
    624c:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
    625c:	00080800 00200000 20000000 02040810     ...... .... ....
    626c:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
    627c:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
    628c:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
    629c:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
    62ac:	00141400 0a110000 01000004 0007052d     ............-...
    62bc:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
    62cc:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
    62dc:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
    62ec:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
    62fc:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
    630c:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
    631c:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
    632c:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
    633c:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
    634c:	003f2102 01020000 20000201 00000020     .!?........  ...
    635c:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
    636c:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
    637c:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
    638c:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
    639c:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
    63ac:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    63bc:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    63cc:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    63dc:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    63ec:	043f2100 02010000 00000102 00000000     .!?.............
    63fc:	00000001 00000003 00000005 00000007     ................
    640c:	00000009 0000000e 00000010 00000012     ................
    641c:	00000014 00000016 00000018 0000001c     ................
    642c:	0000001e                                ....

00006430 <menu_items>:
    6430:	00006188 0000619c 000061b0 000061c4     .a...a...a...a..

00006440 <sd_mounted>:
    6440:	00000000                                ....

00006444 <sd_n_tracks>:
    6444:	00000000                                ....

00006448 <sd_n_albums>:
    6448:	00000000                                ....

0000644c <sdcard_while_loading_callback>:
    644c:	00000000                                ....

00006450 <back_color>:
	...

00006451 <front_color>:
    6451:	                                         ...

00006454 <cursor_y>:
    6454:	00000000                                ....

00006458 <cursor_x>:
    6458:	00000000                                ....

0000645c <f_putchar>:
    645c:	00000000                                ....

00006460 <_free_file_list>:
	...

00006468 <_open_file_list>:
	...

00006470 <_filelib_valid>:
    6470:	00000000                                ....

00006474 <_filelib_init>:
    6474:	00000000                                ....
