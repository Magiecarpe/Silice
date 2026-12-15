
code.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
       0:	00010137          	lui	sp,0x10
       4:	00000097          	auipc	ra,0x0
       8:	3d8080e7          	jalr	984(ra) # 3dc <main>
       c:	00000317          	auipc	t1,0x0
      10:	00830067          	jr	8(t1) # 14 <exit>

00000014 <exit>:
      14:	00000000          	.word	0x00000000
      18:	00008067          	ret

0000001c <draw_btn_box>:
      1c:	fd010113          	addi	sp,sp,-48 # ffd0 <_files+0x3ea4>
      20:	02812423          	sw	s0,40(sp)
      24:	01312e23          	sw	s3,28(sp)
      28:	02112623          	sw	ra,44(sp)
      2c:	02912223          	sw	s1,36(sp)
      30:	03212023          	sw	s2,32(sp)
      34:	00060993          	mv	s3,a2
      38:	00068413          	mv	s0,a3
      3c:	08068663          	beqz	a3,c8 <draw_btn_box+0xac>
      40:	01c00493          	li	s1,28
      44:	00000913          	li	s2,0
      48:	00048713          	mv	a4,s1
      4c:	00d00693          	li	a3,13
      50:	01600613          	li	a2,22
      54:	00b12623          	sw	a1,12(sp)
      58:	00a12423          	sw	a0,8(sp)
      5c:	00001097          	auipc	ra,0x1
      60:	df4080e7          	jalr	-524(ra) # e50 <gfx_rect>
      64:	00143713          	seqz	a4,s0
      68:	00c12583          	lw	a1,12(sp)
      6c:	00812503          	lw	a0,8(sp)
      70:	40e00733          	neg	a4,a4
      74:	f6e77713          	andi	a4,a4,-146
      78:	0ff70713          	addi	a4,a4,255
      7c:	00d00693          	li	a3,13
      80:	01600613          	li	a2,22
      84:	00001097          	auipc	ra,0x1
      88:	e7c080e7          	jalr	-388(ra) # f00 <gfx_box>
      8c:	00c12583          	lw	a1,12(sp)
      90:	00812503          	lw	a0,8(sp)
      94:	02812403          	lw	s0,40(sp)
      98:	02c12083          	lw	ra,44(sp)
      9c:	00098713          	mv	a4,s3
      a0:	00048693          	mv	a3,s1
      a4:	01c12983          	lw	s3,28(sp)
      a8:	02412483          	lw	s1,36(sp)
      ac:	00090613          	mv	a2,s2
      b0:	02012903          	lw	s2,32(sp)
      b4:	00358593          	addi	a1,a1,3
      b8:	00450513          	addi	a0,a0,4
      bc:	03010113          	addi	sp,sp,48
      c0:	00001317          	auipc	t1,0x1
      c4:	05c30067          	jr	92(t1) # 111c <gfx_text>
      c8:	02500493          	li	s1,37
      cc:	0ff00913          	li	s2,255
      d0:	f79ff06f          	j	48 <draw_btn_box+0x2c>

000000d4 <draw_menu_item>:
      d4:	fd010113          	addi	sp,sp,-48
      d8:	02812423          	sw	s0,40(sp)
      dc:	00151413          	slli	s0,a0,0x1
      e0:	03212023          	sw	s2,32(sp)
      e4:	00a40933          	add	s2,s0,a0
      e8:	00291913          	slli	s2,s2,0x2
      ec:	01312e23          	sw	s3,28(sp)
      f0:	01412c23          	sw	s4,24(sp)
      f4:	00058993          	mv	s3,a1
      f8:	00a90933          	add	s2,s2,a0
      fc:	02112623          	sw	ra,44(sp)
     100:	02912223          	sw	s1,36(sp)
     104:	01512a23          	sw	s5,20(sp)
     108:	01612823          	sw	s6,16(sp)
     10c:	00050a13          	mv	s4,a0
     110:	01590593          	addi	a1,s2,21
     114:	12098a63          	beqz	s3,248 <draw_menu_item+0x174>
     118:	01f00493          	li	s1,31
     11c:	00000a93          	li	s5,0
     120:	00048713          	mv	a4,s1
     124:	00c00693          	li	a3,12
     128:	07800613          	li	a2,120
     12c:	00400513          	li	a0,4
     130:	00b12623          	sw	a1,12(sp)
     134:	00001097          	auipc	ra,0x1
     138:	d1c080e7          	jalr	-740(ra) # e50 <gfx_rect>
     13c:	00c12583          	lw	a1,12(sp)
     140:	00098e63          	beqz	s3,15c <draw_menu_item+0x88>
     144:	0ff00713          	li	a4,255
     148:	00c00693          	li	a3,12
     14c:	07800613          	li	a2,120
     150:	00400513          	li	a0,4
     154:	00001097          	auipc	ra,0x1
     158:	dac080e7          	jalr	-596(ra) # f00 <gfx_box>
     15c:	01790b13          	addi	s6,s2,23
     160:	000b0593          	mv	a1,s6
     164:	00800513          	li	a0,8
     168:	00007097          	auipc	ra,0x7
     16c:	dcc080e7          	jalr	-564(ra) # 6f34 <display_set_cursor>
     170:	01440433          	add	s0,s0,s4
     174:	0000b937          	lui	s2,0xb
     178:	00048593          	mv	a1,s1
     17c:	000a8513          	mv	a0,s5
     180:	00241413          	slli	s0,s0,0x2
     184:	ccc90913          	addi	s2,s2,-820 # accc <s_menu>
     188:	00007097          	auipc	ra,0x7
     18c:	dc0080e7          	jalr	-576(ra) # 6f48 <display_set_front_back_color>
     190:	00890933          	add	s2,s2,s0
     194:	00492583          	lw	a1,4(s2)
     198:	0000a537          	lui	a0,0xa
     19c:	75050513          	addi	a0,a0,1872 # a750 <LEDS+0x14>
     1a0:	00007097          	auipc	ra,0x7
     1a4:	06c080e7          	jalr	108(ra) # 720c <printf>
     1a8:	0019b413          	seqz	s0,s3
     1ac:	000b0593          	mv	a1,s6
     1b0:	05400513          	li	a0,84
     1b4:	40800433          	neg	s0,s0
     1b8:	00007097          	auipc	ra,0x7
     1bc:	d7c080e7          	jalr	-644(ra) # 6f34 <display_set_cursor>
     1c0:	0fb47a13          	andi	s4,s0,251
     1c4:	001a0513          	addi	a0,s4,1
     1c8:	00048593          	mv	a1,s1
     1cc:	00007097          	auipc	ra,0x7
     1d0:	d7c080e7          	jalr	-644(ra) # 6f48 <display_set_front_back_color>
     1d4:	00092503          	lw	a0,0(s2)
     1d8:	00100793          	li	a5,1
     1dc:	08f51263          	bne	a0,a5,260 <draw_menu_item+0x18c>
     1e0:	00099e63          	bnez	s3,1fc <draw_menu_item+0x128>
     1e4:	00001097          	auipc	ra,0x1
     1e8:	7f4080e7          	jalr	2036(ra) # 19d8 <storage_is_mounted>
     1ec:	00153513          	seqz	a0,a0
     1f0:	40a00533          	neg	a0,a0
     1f4:	0d457513          	andi	a0,a0,212
     1f8:	01c50513          	addi	a0,a0,28
     1fc:	00048593          	mv	a1,s1
     200:	00007097          	auipc	ra,0x7
     204:	d48080e7          	jalr	-696(ra) # 6f48 <display_set_front_back_color>
     208:	00001097          	auipc	ra,0x1
     20c:	7d0080e7          	jalr	2000(ra) # 19d8 <storage_is_mounted>
     210:	04050263          	beqz	a0,254 <draw_menu_item+0x180>
     214:	0000a537          	lui	a0,0xa
     218:	74050513          	addi	a0,a0,1856 # a740 <LEDS+0x4>
     21c:	02812403          	lw	s0,40(sp)
     220:	02c12083          	lw	ra,44(sp)
     224:	02412483          	lw	s1,36(sp)
     228:	02012903          	lw	s2,32(sp)
     22c:	01c12983          	lw	s3,28(sp)
     230:	01812a03          	lw	s4,24(sp)
     234:	01412a83          	lw	s5,20(sp)
     238:	01012b03          	lw	s6,16(sp)
     23c:	03010113          	addi	sp,sp,48
     240:	00007317          	auipc	t1,0x7
     244:	fcc30067          	jr	-52(t1) # 720c <printf>
     248:	00000493          	li	s1,0
     24c:	0ff00a93          	li	s5,255
     250:	ed1ff06f          	j	120 <draw_menu_item+0x4c>
     254:	0000a537          	lui	a0,0xa
     258:	74850513          	addi	a0,a0,1864 # a748 <LEDS+0xc>
     25c:	fc1ff06f          	j	21c <draw_menu_item+0x148>
     260:	00200793          	li	a5,2
     264:	04f51263          	bne	a0,a5,2a8 <draw_menu_item+0x1d4>
     268:	0000b7b7          	lui	a5,0xb
     26c:	01c7a583          	lw	a1,28(a5) # b01c <s_save+0x4>
     270:	0ab05063          	blez	a1,310 <draw_menu_item+0x23c>
     274:	0000a537          	lui	a0,0xa
     278:	75450513          	addi	a0,a0,1876 # a754 <LEDS+0x18>
     27c:	02812403          	lw	s0,40(sp)
     280:	02c12083          	lw	ra,44(sp)
     284:	02412483          	lw	s1,36(sp)
     288:	02012903          	lw	s2,32(sp)
     28c:	01c12983          	lw	s3,28(sp)
     290:	01812a03          	lw	s4,24(sp)
     294:	01412a83          	lw	s5,20(sp)
     298:	01012b03          	lw	s6,16(sp)
     29c:	03010113          	addi	sp,sp,48
     2a0:	00007317          	auipc	t1,0x7
     2a4:	f6c30067          	jr	-148(t1) # 720c <printf>
     2a8:	00300793          	li	a5,3
     2ac:	00f51e63          	bne	a0,a5,2c8 <draw_menu_item+0x1f4>
     2b0:	0000b7b7          	lui	a5,0xb
     2b4:	0207a583          	lw	a1,32(a5) # b020 <s_save+0x8>
     2b8:	04b05c63          	blez	a1,310 <draw_menu_item+0x23c>
     2bc:	0000a537          	lui	a0,0xa
     2c0:	75c50513          	addi	a0,a0,1884 # a75c <LEDS+0x20>
     2c4:	fb9ff06f          	j	27c <draw_menu_item+0x1a8>
     2c8:	00400793          	li	a5,4
     2cc:	00f51e63          	bne	a0,a5,2e8 <draw_menu_item+0x214>
     2d0:	0000b7b7          	lui	a5,0xb
     2d4:	0247a583          	lw	a1,36(a5) # b024 <s_save+0xc>
     2d8:	02b05c63          	blez	a1,310 <draw_menu_item+0x23c>
     2dc:	0000a537          	lui	a0,0xa
     2e0:	76050513          	addi	a0,a0,1888 # a760 <LEDS+0x24>
     2e4:	f99ff06f          	j	27c <draw_menu_item+0x1a8>
     2e8:	00500793          	li	a5,5
     2ec:	02f51263          	bne	a0,a5,310 <draw_menu_item+0x23c>
     2f0:	0e247513          	andi	a0,s0,226
     2f4:	00150513          	addi	a0,a0,1
     2f8:	00048593          	mv	a1,s1
     2fc:	00007097          	auipc	ra,0x7
     300:	c4c080e7          	jalr	-948(ra) # 6f48 <display_set_front_back_color>
     304:	0000a537          	lui	a0,0xa
     308:	76850513          	addi	a0,a0,1896 # a768 <LEDS+0x2c>
     30c:	f11ff06f          	j	21c <draw_menu_item+0x148>
     310:	02c12083          	lw	ra,44(sp)
     314:	02812403          	lw	s0,40(sp)
     318:	02412483          	lw	s1,36(sp)
     31c:	02012903          	lw	s2,32(sp)
     320:	01c12983          	lw	s3,28(sp)
     324:	01812a03          	lw	s4,24(sp)
     328:	01412a83          	lw	s5,20(sp)
     32c:	01012b03          	lw	s6,16(sp)
     330:	03010113          	addi	sp,sp,48
     334:	00008067          	ret

00000338 <draw_menu_hint>:
     338:	ff010113          	addi	sp,sp,-16
     33c:	00812423          	sw	s0,8(sp)
     340:	00100713          	li	a4,1
     344:	00050413          	mv	s0,a0
     348:	01a00693          	li	a3,26
     34c:	08000613          	li	a2,128
     350:	06600593          	li	a1,102
     354:	00000513          	li	a0,0
     358:	00112623          	sw	ra,12(sp)
     35c:	00001097          	auipc	ra,0x1
     360:	af4080e7          	jalr	-1292(ra) # e50 <gfx_rect>
     364:	00e00693          	li	a3,14
     368:	08000613          	li	a2,128
     36c:	06600593          	li	a1,102
     370:	00000513          	li	a0,0
     374:	00001097          	auipc	ra,0x1
     378:	9d4080e7          	jalr	-1580(ra) # d48 <gfx_hline>
     37c:	00141793          	slli	a5,s0,0x1
     380:	008787b3          	add	a5,a5,s0
     384:	0000b537          	lui	a0,0xb
     388:	00279793          	slli	a5,a5,0x2
     38c:	ccc50513          	addi	a0,a0,-820 # accc <s_menu>
     390:	00f50533          	add	a0,a0,a5
     394:	00852703          	lw	a4,8(a0)
     398:	00100693          	li	a3,1
     39c:	01f00613          	li	a2,31
     3a0:	06a00593          	li	a1,106
     3a4:	00400513          	li	a0,4
     3a8:	00001097          	auipc	ra,0x1
     3ac:	d74080e7          	jalr	-652(ra) # 111c <gfx_text>
     3b0:	00812403          	lw	s0,8(sp)
     3b4:	00c12083          	lw	ra,12(sp)
     3b8:	0000a737          	lui	a4,0xa
     3bc:	77070713          	addi	a4,a4,1904 # a770 <LEDS+0x34>
     3c0:	00100693          	li	a3,1
     3c4:	0b600613          	li	a2,182
     3c8:	07500593          	li	a1,117
     3cc:	00400513          	li	a0,4
     3d0:	01010113          	addi	sp,sp,16
     3d4:	00001317          	auipc	t1,0x1
     3d8:	d4830067          	jr	-696(t1) # 111c <gfx_text>

000003dc <main>:
     3dc:	000077b7          	lui	a5,0x7
     3e0:	fb010113          	addi	sp,sp,-80
     3e4:	0000b737          	lui	a4,0xb
     3e8:	f5c78793          	addi	a5,a5,-164 # 6f5c <display_putchar>
     3ec:	04112623          	sw	ra,76(sp)
     3f0:	fef72e23          	sw	a5,-4(a4) # affc <f_putchar>
     3f4:	04812423          	sw	s0,72(sp)
     3f8:	04912223          	sw	s1,68(sp)
     3fc:	05212023          	sw	s2,64(sp)
     400:	03312e23          	sw	s3,60(sp)
     404:	03412c23          	sw	s4,56(sp)
     408:	03512a23          	sw	s5,52(sp)
     40c:	03612823          	sw	s6,48(sp)
     410:	03712623          	sw	s7,44(sp)
     414:	03812423          	sw	s8,40(sp)
     418:	03912223          	sw	s9,36(sp)
     41c:	03a12023          	sw	s10,32(sp)
     420:	01b12e23          	sw	s11,28(sp)
     424:	00007097          	auipc	ra,0x7
     428:	9e4080e7          	jalr	-1564(ra) # 6e08 <oled_init>
     42c:	00007097          	auipc	ra,0x7
     430:	9e8080e7          	jalr	-1560(ra) # 6e14 <oled_fullscreen>
     434:	00000513          	li	a0,0
     438:	00007097          	auipc	ra,0x7
     43c:	a74080e7          	jalr	-1420(ra) # 6eac <oled_clear>
     440:	00002097          	auipc	ra,0x2
     444:	30c080e7          	jalr	780(ra) # 274c <player_clear_audio>
     448:	c0002573          	rdcycle	a0
     44c:	0000b4b7          	lui	s1,0xb
     450:	00001097          	auipc	ra,0x1
     454:	d64080e7          	jalr	-668(ra) # 11b4 <rng_mix>
     458:	01848513          	addi	a0,s1,24 # b018 <s_save>
     45c:	00002097          	auipc	ra,0x2
     460:	8c8080e7          	jalr	-1848(ra) # 1d24 <storage_init_defaults>
     464:	00000613          	li	a2,0
     468:	00000593          	li	a1,0
     46c:	00000513          	li	a0,0
     470:	00001097          	auipc	ra,0x1
     474:	f14080e7          	jalr	-236(ra) # 1384 <hw_fx_set_base>
     478:	00100613          	li	a2,1
     47c:	00000593          	li	a1,0
     480:	00200513          	li	a0,2
     484:	00001097          	auipc	ra,0x1
     488:	ff8080e7          	jalr	-8(ra) # 147c <hw_dsp_apply>
     48c:	00100513          	li	a0,1
     490:	00001097          	auipc	ra,0x1
     494:	820080e7          	jalr	-2016(ra) # cb0 <gfx_clear>
     498:	07800693          	li	a3,120
     49c:	00400593          	li	a1,4
     4a0:	00068613          	mv	a2,a3
     4a4:	00058513          	mv	a0,a1
     4a8:	01f00713          	li	a4,31
     4ac:	00001097          	auipc	ra,0x1
     4b0:	a54080e7          	jalr	-1452(ra) # f00 <gfx_box>
     4b4:	0000a737          	lui	a4,0xa
     4b8:	7a470713          	addi	a4,a4,1956 # a7a4 <LEDS+0x68>
     4bc:	00100693          	li	a3,1
     4c0:	0fc00613          	li	a2,252
     4c4:	02200593          	li	a1,34
     4c8:	01800513          	li	a0,24
     4cc:	00001097          	auipc	ra,0x1
     4d0:	c50080e7          	jalr	-944(ra) # 111c <gfx_text>
     4d4:	0000a737          	lui	a4,0xa
     4d8:	7b470713          	addi	a4,a4,1972 # a7b4 <LEDS+0x78>
     4dc:	00100693          	li	a3,1
     4e0:	01f00613          	li	a2,31
     4e4:	03000593          	li	a1,48
     4e8:	01600513          	li	a0,22
     4ec:	00001097          	auipc	ra,0x1
     4f0:	c30080e7          	jalr	-976(ra) # 111c <gfx_text>
     4f4:	0000a737          	lui	a4,0xa
     4f8:	7c470713          	addi	a4,a4,1988 # a7c4 <LEDS+0x88>
     4fc:	00100693          	li	a3,1
     500:	01c00613          	li	a2,28
     504:	04800593          	li	a1,72
     508:	01200513          	li	a0,18
     50c:	00001097          	auipc	ra,0x1
     510:	c10080e7          	jalr	-1008(ra) # 111c <gfx_text>
     514:	000117b7          	lui	a5,0x11
     518:	0007a783          	lw	a5,0(a5) # 11000 <__stacktop+0x1000>
     51c:	1c078063          	beqz	a5,6dc <main+0x300>
     520:	0000a737          	lui	a4,0xa
     524:	78470713          	addi	a4,a4,1924 # a784 <LEDS+0x48>
     528:	00100693          	li	a3,1
     52c:	0b600613          	li	a2,182
     530:	05600593          	li	a1,86
     534:	01600513          	li	a0,22
     538:	00001097          	auipc	ra,0x1
     53c:	be4080e7          	jalr	-1052(ra) # 111c <gfx_text>
     540:	c00026f3          	rdcycle	a3
     544:	0007a7b7          	lui	a5,0x7a
     548:	11f78793          	addi	a5,a5,287 # 7a11f <__stacktop+0x6a11f>
     54c:	c0002773          	rdcycle	a4
     550:	40d70733          	sub	a4,a4,a3
     554:	fee7fce3          	bgeu	a5,a4,54c <main+0x170>
     558:	0000a7b7          	lui	a5,0xa
     55c:	0000aab7          	lui	s5,0xa
     560:	73c7aa03          	lw	s4,1852(a5) # a73c <LEDS>
     564:	728aa983          	lw	s3,1832(s5) # a728 <SNDGEN>
     568:	07e00513          	li	a0,126
     56c:	00001097          	auipc	ra,0x1
     570:	2ec080e7          	jalr	748(ra) # 1858 <input_wait_release>
     574:	00001097          	auipc	ra,0x1
     578:	eec080e7          	jalr	-276(ra) # 1460 <hw_fx_clear_shake>
     57c:	00000513          	li	a0,0
     580:	00000097          	auipc	ra,0x0
     584:	730080e7          	jalr	1840(ra) # cb0 <gfx_clear>
     588:	000a2023          	sw	zero,0(s4)
     58c:	c0002cf3          	rdcycle	s9
     590:	01f00713          	li	a4,31
     594:	01000693          	li	a3,16
     598:	08000613          	li	a2,128
     59c:	00000593          	li	a1,0
     5a0:	00000513          	li	a0,0
     5a4:	00001097          	auipc	ra,0x1
     5a8:	8ac080e7          	jalr	-1876(ra) # e50 <gfx_rect>
     5ac:	0000ad37          	lui	s10,0xa
     5b0:	7d4d0713          	addi	a4,s10,2004 # a7d4 <LEDS+0x98>
     5b4:	01f00693          	li	a3,31
     5b8:	00000613          	li	a2,0
     5bc:	00400593          	li	a1,4
     5c0:	00e00513          	li	a0,14
     5c4:	00001097          	auipc	ra,0x1
     5c8:	b58080e7          	jalr	-1192(ra) # 111c <gfx_text>
     5cc:	00000413          	li	s0,0
     5d0:	00600913          	li	s2,6
     5d4:	00143593          	seqz	a1,s0
     5d8:	00040513          	mv	a0,s0
     5dc:	00140413          	addi	s0,s0,1
     5e0:	00000097          	auipc	ra,0x0
     5e4:	af4080e7          	jalr	-1292(ra) # d4 <draw_menu_item>
     5e8:	ff2416e3          	bne	s0,s2,5d4 <main+0x1f8>
     5ec:	00000513          	li	a0,0
     5f0:	00062bb7          	lui	s7,0x62
     5f4:	0000ac37          	lui	s8,0xa
     5f8:	00000097          	auipc	ra,0x0
     5fc:	d40080e7          	jalr	-704(ra) # 338 <draw_menu_hint>
     600:	00000b13          	li	s6,0
     604:	00000913          	li	s2,0
     608:	a7fb8b93          	addi	s7,s7,-1409 # 61a7f <__stacktop+0x51a7f>
     60c:	6e8c0c13          	addi	s8,s8,1768 # a6e8 <s_banner_cols>
     610:	00001097          	auipc	ra,0x1
     614:	f90080e7          	jalr	-112(ra) # 15a0 <input_update>
     618:	c00027f3          	rdcycle	a5
     61c:	419787b3          	sub	a5,a5,s9
     620:	04fbfe63          	bgeu	s7,a5,67c <main+0x2a0>
     624:	c0002cf3          	rdcycle	s9
     628:	00600593          	li	a1,6
     62c:	001b0513          	addi	a0,s6,1
     630:	00006097          	auipc	ra,0x6
     634:	59c080e7          	jalr	1436(ra) # 6bcc <__modsi3>
     638:	00ac07b3          	add	a5,s8,a0
     63c:	0007c403          	lbu	s0,0(a5)
     640:	01000693          	li	a3,16
     644:	08000613          	li	a2,128
     648:	00040713          	mv	a4,s0
     64c:	00000593          	li	a1,0
     650:	00050b13          	mv	s6,a0
     654:	00000513          	li	a0,0
     658:	00000097          	auipc	ra,0x0
     65c:	7f8080e7          	jalr	2040(ra) # e50 <gfx_rect>
     660:	7d4d0713          	addi	a4,s10,2004
     664:	00040693          	mv	a3,s0
     668:	00000613          	li	a2,0
     66c:	00400593          	li	a1,4
     670:	00e00513          	li	a0,14
     674:	00001097          	auipc	ra,0x1
     678:	aa8080e7          	jalr	-1368(ra) # 111c <gfx_text>
     67c:	01000513          	li	a0,16
     680:	00001097          	auipc	ra,0x1
     684:	0f8080e7          	jalr	248(ra) # 1778 <input_pressed>
     688:	06050063          	beqz	a0,6e8 <main+0x30c>
     68c:	00600593          	li	a1,6
     690:	00190513          	addi	a0,s2,1
     694:	00006097          	auipc	ra,0x6
     698:	538080e7          	jalr	1336(ra) # 6bcc <__modsi3>
     69c:	00050413          	mv	s0,a0
     6a0:	00000593          	li	a1,0
     6a4:	00090513          	mv	a0,s2
     6a8:	00000097          	auipc	ra,0x0
     6ac:	a2c080e7          	jalr	-1492(ra) # d4 <draw_menu_item>
     6b0:	00100593          	li	a1,1
     6b4:	00040513          	mv	a0,s0
     6b8:	00000097          	auipc	ra,0x0
     6bc:	a1c080e7          	jalr	-1508(ra) # d4 <draw_menu_item>
     6c0:	00040513          	mv	a0,s0
     6c4:	00000097          	auipc	ra,0x0
     6c8:	c74080e7          	jalr	-908(ra) # 338 <draw_menu_hint>
     6cc:	00100793          	li	a5,1
     6d0:	00f9a023          	sw	a5,0(s3)
     6d4:	00040913          	mv	s2,s0
     6d8:	f39ff06f          	j	610 <main+0x234>
     6dc:	0000a737          	lui	a4,0xa
     6e0:	79470713          	addi	a4,a4,1940 # a794 <LEDS+0x58>
     6e4:	e45ff06f          	j	528 <main+0x14c>
     6e8:	00800513          	li	a0,8
     6ec:	00001097          	auipc	ra,0x1
     6f0:	08c080e7          	jalr	140(ra) # 1778 <input_pressed>
     6f4:	00050413          	mv	s0,a0
     6f8:	04050663          	beqz	a0,744 <main+0x368>
     6fc:	00600593          	li	a1,6
     700:	00590513          	addi	a0,s2,5
     704:	00006097          	auipc	ra,0x6
     708:	4c8080e7          	jalr	1224(ra) # 6bcc <__modsi3>
     70c:	00050413          	mv	s0,a0
     710:	00000593          	li	a1,0
     714:	00090513          	mv	a0,s2
     718:	00000097          	auipc	ra,0x0
     71c:	9bc080e7          	jalr	-1604(ra) # d4 <draw_menu_item>
     720:	00100593          	li	a1,1
     724:	00040513          	mv	a0,s0
     728:	00000097          	auipc	ra,0x0
     72c:	9ac080e7          	jalr	-1620(ra) # d4 <draw_menu_item>
     730:	00040513          	mv	a0,s0
     734:	00000097          	auipc	ra,0x0
     738:	c04080e7          	jalr	-1020(ra) # 338 <draw_menu_hint>
     73c:	00300793          	li	a5,3
     740:	f91ff06f          	j	6d0 <main+0x2f4>
     744:	00200513          	li	a0,2
     748:	00001097          	auipc	ra,0x1
     74c:	030080e7          	jalr	48(ra) # 1778 <input_pressed>
     750:	ec0500e3          	beqz	a0,610 <main+0x234>
     754:	00200b13          	li	s6,2
     758:	0169a023          	sw	s6,0(s3)
     75c:	000b0513          	mv	a0,s6
     760:	00001097          	auipc	ra,0x1
     764:	0f8080e7          	jalr	248(ra) # 1858 <input_wait_release>
     768:	00191713          	slli	a4,s2,0x1
     76c:	01270733          	add	a4,a4,s2
     770:	0000b7b7          	lui	a5,0xb
     774:	00271713          	slli	a4,a4,0x2
     778:	ccc78793          	addi	a5,a5,-820 # accc <s_menu>
     77c:	00e787b3          	add	a5,a5,a4
     780:	0007a903          	lw	s2,0(a5)
     784:	00100793          	li	a5,1
     788:	2ef91c63          	bne	s2,a5,a80 <main+0x6a4>
     78c:	00001097          	auipc	ra,0x1
     790:	24c080e7          	jalr	588(ra) # 19d8 <storage_is_mounted>
     794:	08051063          	bnez	a0,814 <main+0x438>
     798:	00000097          	auipc	ra,0x0
     79c:	518080e7          	jalr	1304(ra) # cb0 <gfx_clear>
     7a0:	00e00713          	li	a4,14
     7a4:	01000693          	li	a3,16
     7a8:	08000613          	li	a2,128
     7ac:	00000593          	li	a1,0
     7b0:	00000513          	li	a0,0
     7b4:	00000097          	auipc	ra,0x0
     7b8:	69c080e7          	jalr	1692(ra) # e50 <gfx_rect>
     7bc:	00e00693          	li	a3,14
     7c0:	0000a737          	lui	a4,0xa
     7c4:	00068513          	mv	a0,a3
     7c8:	7e870713          	addi	a4,a4,2024 # a7e8 <LEDS+0xac>
     7cc:	0ff00613          	li	a2,255
     7d0:	00400593          	li	a1,4
     7d4:	00001097          	auipc	ra,0x1
     7d8:	948080e7          	jalr	-1720(ra) # 111c <gfx_text>
     7dc:	0000a737          	lui	a4,0xa
     7e0:	7f870713          	addi	a4,a4,2040 # a7f8 <LEDS+0xbc>
     7e4:	00000693          	li	a3,0
     7e8:	01f00613          	li	a2,31
     7ec:	03000593          	li	a1,48
     7f0:	00c00513          	li	a0,12
     7f4:	00001097          	auipc	ra,0x1
     7f8:	928080e7          	jalr	-1752(ra) # 111c <gfx_text>
     7fc:	00001097          	auipc	ra,0x1
     800:	144080e7          	jalr	324(ra) # 1940 <storage_mount>
     804:	00050863          	beqz	a0,814 <main+0x438>
     808:	01848513          	addi	a0,s1,24
     80c:	00001097          	auipc	ra,0x1
     810:	540080e7          	jalr	1344(ra) # 1d4c <storage_load_config>
     814:	01848513          	addi	a0,s1,24
     818:	00002097          	auipc	ra,0x2
     81c:	fb4080e7          	jalr	-76(ra) # 27cc <run_audio_player>
     820:	00050863          	beqz	a0,830 <main+0x454>
     824:	01848513          	addi	a0,s1,24
     828:	00001097          	auipc	ra,0x1
     82c:	6b8080e7          	jalr	1720(ra) # 1ee0 <storage_write_save>
     830:	00600793          	li	a5,6
     834:	d2f91ae3          	bne	s2,a5,568 <main+0x18c>
     838:	07e00513          	li	a0,126
     83c:	00001097          	auipc	ra,0x1
     840:	01c080e7          	jalr	28(ra) # 1858 <input_wait_release>
     844:	00000513          	li	a0,0
     848:	00000097          	auipc	ra,0x0
     84c:	468080e7          	jalr	1128(ra) # cb0 <gfx_clear>
     850:	00100713          	li	a4,1
     854:	00e00693          	li	a3,14
     858:	08000613          	li	a2,128
     85c:	00000593          	li	a1,0
     860:	00000513          	li	a0,0
     864:	00000097          	auipc	ra,0x0
     868:	5ec080e7          	jalr	1516(ra) # e50 <gfx_rect>
     86c:	0000b737          	lui	a4,0xb
     870:	80c70713          	addi	a4,a4,-2036 # a80c <LEDS+0xd0>
     874:	00100693          	li	a3,1
     878:	0fc00613          	li	a2,252
     87c:	00300593          	li	a1,3
     880:	01000513          	li	a0,16
     884:	00001097          	auipc	ra,0x1
     888:	898080e7          	jalr	-1896(ra) # 111c <gfx_text>
     88c:	00c10513          	addi	a0,sp,12
     890:	00012623          	sw	zero,12(sp)
     894:	00001097          	auipc	ra,0x1
     898:	2bc080e7          	jalr	700(ra) # 1b50 <storage_stats>
     89c:	01100593          	li	a1,17
     8a0:	00050913          	mv	s2,a0
     8a4:	00400513          	li	a0,4
     8a8:	00006097          	auipc	ra,0x6
     8ac:	68c080e7          	jalr	1676(ra) # 6f34 <display_set_cursor>
     8b0:	00001097          	auipc	ra,0x1
     8b4:	128080e7          	jalr	296(ra) # 19d8 <storage_is_mounted>
     8b8:	00000593          	li	a1,0
     8bc:	24050263          	beqz	a0,b00 <main+0x724>
     8c0:	01c00513          	li	a0,28
     8c4:	00006097          	auipc	ra,0x6
     8c8:	684080e7          	jalr	1668(ra) # 6f48 <display_set_front_back_color>
     8cc:	00c12603          	lw	a2,12(sp)
     8d0:	0000b537          	lui	a0,0xb
     8d4:	00090593          	mv	a1,s2
     8d8:	00a65613          	srli	a2,a2,0xa
     8dc:	81c50513          	addi	a0,a0,-2020 # a81c <LEDS+0xe0>
     8e0:	00007097          	auipc	ra,0x7
     8e4:	92c080e7          	jalr	-1748(ra) # 720c <printf>
     8e8:	07700b13          	li	s6,119
     8ec:	00f00593          	li	a1,15
     8f0:	00040513          	mv	a0,s0
     8f4:	00006097          	auipc	ra,0x6
     8f8:	254080e7          	jalr	596(ra) # 6b48 <__divsi3>
     8fc:	00551693          	slli	a3,a0,0x5
     900:	0e06f693          	andi	a3,a3,224
     904:	00500613          	li	a2,5
     908:	00440513          	addi	a0,s0,4
     90c:	01c00593          	li	a1,28
     910:	00000097          	auipc	ra,0x0
     914:	4bc080e7          	jalr	1212(ra) # dcc <gfx_vline>
     918:	00f00593          	li	a1,15
     91c:	408b0533          	sub	a0,s6,s0
     920:	00006097          	auipc	ra,0x6
     924:	228080e7          	jalr	552(ra) # 6b48 <__divsi3>
     928:	00251693          	slli	a3,a0,0x2
     92c:	0fc6f693          	andi	a3,a3,252
     930:	00500613          	li	a2,5
     934:	00440513          	addi	a0,s0,4
     938:	02100593          	li	a1,33
     93c:	00000097          	auipc	ra,0x0
     940:	490080e7          	jalr	1168(ra) # dcc <gfx_vline>
     944:	01e00593          	li	a1,30
     948:	00040513          	mv	a0,s0
     94c:	00006097          	auipc	ra,0x6
     950:	1fc080e7          	jalr	508(ra) # 6b48 <__divsi3>
     954:	0ff57693          	zext.b	a3,a0
     958:	00500613          	li	a2,5
     95c:	00440513          	addi	a0,s0,4
     960:	02600593          	li	a1,38
     964:	00000097          	auipc	ra,0x0
     968:	468080e7          	jalr	1128(ra) # dcc <gfx_vline>
     96c:	00140413          	addi	s0,s0,1
     970:	07800793          	li	a5,120
     974:	f6f41ce3          	bne	s0,a5,8ec <main+0x510>
     978:	02f00593          	li	a1,47
     97c:	00400513          	li	a0,4
     980:	00006097          	auipc	ra,0x6
     984:	5b4080e7          	jalr	1460(ra) # 6f34 <display_set_cursor>
     988:	00000593          	li	a1,0
     98c:	0fc00513          	li	a0,252
     990:	00006097          	auipc	ra,0x6
     994:	5b8080e7          	jalr	1464(ra) # 6f48 <display_set_front_back_color>
     998:	01848793          	addi	a5,s1,24
     99c:	00c7a683          	lw	a3,12(a5)
     9a0:	0087a603          	lw	a2,8(a5)
     9a4:	0047a583          	lw	a1,4(a5)
     9a8:	0000b537          	lui	a0,0xb
     9ac:	83850513          	addi	a0,a0,-1992 # a838 <LEDS+0xfc>
     9b0:	00007097          	auipc	ra,0x7
     9b4:	85c080e7          	jalr	-1956(ra) # 720c <printf>
     9b8:	0000b737          	lui	a4,0xb
     9bc:	84c70713          	addi	a4,a4,-1972 # a84c <LEDS+0x110>
     9c0:	00000693          	li	a3,0
     9c4:	0b600613          	li	a2,182
     9c8:	03a00593          	li	a1,58
     9cc:	00400513          	li	a0,4
     9d0:	00000097          	auipc	ra,0x0
     9d4:	74c080e7          	jalr	1868(ra) # 111c <gfx_text>
     9d8:	0000b737          	lui	a4,0xb
     9dc:	85870713          	addi	a4,a4,-1960 # a858 <LEDS+0x11c>
     9e0:	00000693          	li	a3,0
     9e4:	01f00613          	li	a2,31
     9e8:	06c00593          	li	a1,108
     9ec:	00400513          	li	a0,4
     9f0:	00000097          	auipc	ra,0x0
     9f4:	72c080e7          	jalr	1836(ra) # 111c <gfx_text>
     9f8:	0000b737          	lui	a4,0xb
     9fc:	86c70713          	addi	a4,a4,-1940 # a86c <LEDS+0x130>
     a00:	00000693          	li	a3,0
     a04:	0f000613          	li	a2,240
     a08:	07600593          	li	a1,118
     a0c:	00400513          	li	a0,4
     a10:	00000097          	auipc	ra,0x0
     a14:	70c080e7          	jalr	1804(ra) # 111c <gfx_text>
     a18:	c0002bf3          	rdcycle	s7
     a1c:	0000a7b7          	lui	a5,0xa
     a20:	728aad03          	lw	s10,1832(s5)
     a24:	72c7ad83          	lw	s11,1836(a5) # a72c <BUTTONS>
     a28:	0000bb37          	lui	s6,0xb
     a2c:	00100913          	li	s2,1
     a30:	fff00c93          	li	s9,-1
     a34:	87cb0b13          	addi	s6,s6,-1924 # a87c <LEDS+0x140>
     a38:	00001097          	auipc	ra,0x1
     a3c:	b68080e7          	jalr	-1176(ra) # 15a0 <input_update>
     a40:	00400513          	li	a0,4
     a44:	00001097          	auipc	ra,0x1
     a48:	d20080e7          	jalr	-736(ra) # 1764 <input_held>
     a4c:	0e050063          	beqz	a0,b2c <main+0x750>
     a50:	00400513          	li	a0,4
     a54:	00001097          	auipc	ra,0x1
     a58:	d4c080e7          	jalr	-692(ra) # 17a0 <input_held_ms>
     a5c:	28900793          	li	a5,649
     a60:	0ca7f663          	bgeu	a5,a0,b2c <main+0x750>
     a64:	00100793          	li	a5,1
     a68:	00f9a023          	sw	a5,0(s3)
     a6c:	000a2023          	sw	zero,0(s4)
     a70:	00400513          	li	a0,4
     a74:	00001097          	auipc	ra,0x1
     a78:	de4080e7          	jalr	-540(ra) # 1858 <input_wait_release>
     a7c:	aedff06f          	j	568 <main+0x18c>
     a80:	03691863          	bne	s2,s6,ab0 <main+0x6d4>
     a84:	01848413          	addi	s0,s1,24
     a88:	00442503          	lw	a0,4(s0)
     a8c:	00004097          	auipc	ra,0x4
     a90:	bc4080e7          	jalr	-1084(ra) # 4650 <run_game_snake>
     a94:	00442783          	lw	a5,4(s0)
     a98:	aca7d8e3          	bge	a5,a0,568 <main+0x18c>
     a9c:	00a42223          	sw	a0,4(s0)
     aa0:	00040513          	mv	a0,s0
     aa4:	00001097          	auipc	ra,0x1
     aa8:	43c080e7          	jalr	1084(ra) # 1ee0 <storage_write_save>
     aac:	abdff06f          	j	568 <main+0x18c>
     ab0:	00300793          	li	a5,3
     ab4:	1ef91063          	bne	s2,a5,c94 <main+0x8b8>
     ab8:	01848413          	addi	s0,s1,24
     abc:	00842503          	lw	a0,8(s0)
     ac0:	00005097          	auipc	ra,0x5
     ac4:	a8c080e7          	jalr	-1396(ra) # 554c <run_game_mines>
     ac8:	aaa050e3          	blez	a0,568 <main+0x18c>
     acc:	00842783          	lw	a5,8(s0)
     ad0:	00078463          	beqz	a5,ad8 <main+0x6fc>
     ad4:	a8f55ae3          	bge	a0,a5,568 <main+0x18c>
     ad8:	00a42423          	sw	a0,8(s0)
     adc:	fc5ff06f          	j	aa0 <main+0x6c4>
     ae0:	01848413          	addi	s0,s1,24
     ae4:	00c42503          	lw	a0,12(s0)
     ae8:	00003097          	auipc	ra,0x3
     aec:	3d8080e7          	jalr	984(ra) # 3ec0 <run_game_dvd>
     af0:	00c42783          	lw	a5,12(s0)
     af4:	a6a7dae3          	bge	a5,a0,568 <main+0x18c>
     af8:	00a42623          	sw	a0,12(s0)
     afc:	fa5ff06f          	j	aa0 <main+0x6c4>
     b00:	0f000513          	li	a0,240
     b04:	00006097          	auipc	ra,0x6
     b08:	444080e7          	jalr	1092(ra) # 6f48 <display_set_front_back_color>
     b0c:	0000b537          	lui	a0,0xb
     b10:	82850513          	addi	a0,a0,-2008 # a828 <LEDS+0xec>
     b14:	00006097          	auipc	ra,0x6
     b18:	6f8080e7          	jalr	1784(ra) # 720c <printf>
     b1c:	dcdff06f          	j	8e8 <main+0x50c>
     b20:	00100913          	li	s2,1
     b24:	000c0c93          	mv	s9,s8
     b28:	f11ff06f          	j	a38 <main+0x65c>
     b2c:	00200513          	li	a0,2
     b30:	00001097          	auipc	ra,0x1
     b34:	c48080e7          	jalr	-952(ra) # 1778 <input_pressed>
     b38:	00050663          	beqz	a0,b44 <main+0x768>
     b3c:	00200793          	li	a5,2
     b40:	00f9a023          	sw	a5,0(s3)
     b44:	02000513          	li	a0,32
     b48:	00001097          	auipc	ra,0x1
     b4c:	c30080e7          	jalr	-976(ra) # 1778 <input_pressed>
     b50:	10050e63          	beqz	a0,c6c <main+0x890>
     b54:	00100793          	li	a5,1
     b58:	00fd2023          	sw	a5,0(s10)
     b5c:	04000513          	li	a0,64
     b60:	00001097          	auipc	ra,0x1
     b64:	c18080e7          	jalr	-1000(ra) # 1778 <input_pressed>
     b68:	10050c63          	beqz	a0,c80 <main+0x8a4>
     b6c:	00300793          	li	a5,3
     b70:	00fd2023          	sw	a5,0(s10)
     b74:	000da403          	lw	s0,0(s11)
     b78:	07e47c13          	andi	s8,s0,126
     b7c:	0d9c0063          	beq	s8,s9,c3c <main+0x860>
     b80:	00345693          	srli	a3,s0,0x3
     b84:	0016f693          	andi	a3,a3,1
     b88:	000b0613          	mv	a2,s6
     b8c:	04500593          	li	a1,69
     b90:	01c00513          	li	a0,28
     b94:	fffff097          	auipc	ra,0xfffff
     b98:	488080e7          	jalr	1160(ra) # 1c <draw_btn_box>
     b9c:	00545693          	srli	a3,s0,0x5
     ba0:	0000b637          	lui	a2,0xb
     ba4:	0016f693          	andi	a3,a3,1
     ba8:	88060613          	addi	a2,a2,-1920 # a880 <LEDS+0x144>
     bac:	05400593          	li	a1,84
     bb0:	00400513          	li	a0,4
     bb4:	fffff097          	auipc	ra,0xfffff
     bb8:	468080e7          	jalr	1128(ra) # 1c <draw_btn_box>
     bbc:	00445693          	srli	a3,s0,0x4
     bc0:	0000b637          	lui	a2,0xb
     bc4:	0016f693          	andi	a3,a3,1
     bc8:	88460613          	addi	a2,a2,-1916 # a884 <LEDS+0x148>
     bcc:	05400593          	li	a1,84
     bd0:	01c00513          	li	a0,28
     bd4:	fffff097          	auipc	ra,0xfffff
     bd8:	448080e7          	jalr	1096(ra) # 1c <draw_btn_box>
     bdc:	00645693          	srli	a3,s0,0x6
     be0:	0000b637          	lui	a2,0xb
     be4:	0016f693          	andi	a3,a3,1
     be8:	88860613          	addi	a2,a2,-1912 # a888 <LEDS+0x14c>
     bec:	05400593          	li	a1,84
     bf0:	03400513          	li	a0,52
     bf4:	fffff097          	auipc	ra,0xfffff
     bf8:	428080e7          	jalr	1064(ra) # 1c <draw_btn_box>
     bfc:	00145693          	srli	a3,s0,0x1
     c00:	0000b637          	lui	a2,0xb
     c04:	0016f693          	andi	a3,a3,1
     c08:	88c60613          	addi	a2,a2,-1908 # a88c <LEDS+0x150>
     c0c:	04500593          	li	a1,69
     c10:	05400513          	li	a0,84
     c14:	fffff097          	auipc	ra,0xfffff
     c18:	408080e7          	jalr	1032(ra) # 1c <draw_btn_box>
     c1c:	00245693          	srli	a3,s0,0x2
     c20:	0000b637          	lui	a2,0xb
     c24:	05400593          	li	a1,84
     c28:	0016f693          	andi	a3,a3,1
     c2c:	89060613          	addi	a2,a2,-1904 # a890 <LEDS+0x154>
     c30:	00058513          	mv	a0,a1
     c34:	fffff097          	auipc	ra,0xfffff
     c38:	3e8080e7          	jalr	1000(ra) # 1c <draw_btn_box>
     c3c:	c0002773          	rdcycle	a4
     c40:	0001d7b7          	lui	a5,0x1d
     c44:	41770733          	sub	a4,a4,s7
     c48:	4bf78793          	addi	a5,a5,1215 # 1d4bf <__stacktop+0xd4bf>
     c4c:	ece7fce3          	bgeu	a5,a4,b24 <main+0x748>
     c50:	c0002bf3          	rdcycle	s7
     c54:	08000793          	li	a5,128
     c58:	012a2023          	sw	s2,0(s4)
     c5c:	ecf902e3          	beq	s2,a5,b20 <main+0x744>
     c60:	00191913          	slli	s2,s2,0x1
     c64:	0ff97913          	zext.b	s2,s2
     c68:	ebdff06f          	j	b24 <main+0x748>
     c6c:	01000513          	li	a0,16
     c70:	00001097          	auipc	ra,0x1
     c74:	b08080e7          	jalr	-1272(ra) # 1778 <input_pressed>
     c78:	ec051ee3          	bnez	a0,b54 <main+0x778>
     c7c:	ee1ff06f          	j	b5c <main+0x780>
     c80:	00800513          	li	a0,8
     c84:	00001097          	auipc	ra,0x1
     c88:	af4080e7          	jalr	-1292(ra) # 1778 <input_pressed>
     c8c:	ee0510e3          	bnez	a0,b6c <main+0x790>
     c90:	ee5ff06f          	j	b74 <main+0x798>
     c94:	00400793          	li	a5,4
     c98:	e4f904e3          	beq	s2,a5,ae0 <main+0x704>
     c9c:	00500793          	li	a5,5
     ca0:	b8f918e3          	bne	s2,a5,830 <main+0x454>
     ca4:	00003097          	auipc	ra,0x3
     ca8:	ae0080e7          	jalr	-1312(ra) # 3784 <run_hw_lab>
     cac:	8bdff06f          	j	568 <main+0x18c>

00000cb0 <gfx_clear>:
     cb0:	ff010113          	addi	sp,sp,-16
     cb4:	00812423          	sw	s0,8(sp)
     cb8:	00112623          	sw	ra,12(sp)
     cbc:	00050413          	mv	s0,a0
     cc0:	00006097          	auipc	ra,0x6
     cc4:	268080e7          	jalr	616(ra) # 6f28 <display_framebuffer>
     cc8:	00000793          	li	a5,0
     ccc:	00004737          	lui	a4,0x4
     cd0:	00f506b3          	add	a3,a0,a5
     cd4:	00868023          	sb	s0,0(a3)
     cd8:	00178793          	addi	a5,a5,1
     cdc:	fee79ae3          	bne	a5,a4,cd0 <gfx_clear+0x20>
     ce0:	00c12083          	lw	ra,12(sp)
     ce4:	00812403          	lw	s0,8(sp)
     ce8:	01010113          	addi	sp,sp,16
     cec:	00008067          	ret

00000cf0 <gfx_pixel>:
     cf0:	00b56733          	or	a4,a0,a1
     cf4:	07f00793          	li	a5,127
     cf8:	04e7e663          	bltu	a5,a4,d44 <gfx_pixel+0x54>
     cfc:	fe010113          	addi	sp,sp,-32
     d00:	00812c23          	sw	s0,24(sp)
     d04:	00112e23          	sw	ra,28(sp)
     d08:	00c12623          	sw	a2,12(sp)
     d0c:	00b12423          	sw	a1,8(sp)
     d10:	00050413          	mv	s0,a0
     d14:	00006097          	auipc	ra,0x6
     d18:	214080e7          	jalr	532(ra) # 6f28 <display_framebuffer>
     d1c:	00812583          	lw	a1,8(sp)
     d20:	00c12603          	lw	a2,12(sp)
     d24:	00741413          	slli	s0,s0,0x7
     d28:	00b405b3          	add	a1,s0,a1
     d2c:	00b50533          	add	a0,a0,a1
     d30:	00c50023          	sb	a2,0(a0)
     d34:	01c12083          	lw	ra,28(sp)
     d38:	01812403          	lw	s0,24(sp)
     d3c:	02010113          	addi	sp,sp,32
     d40:	00008067          	ret
     d44:	00008067          	ret

00000d48 <gfx_hline>:
     d48:	08c05063          	blez	a2,dc8 <gfx_hline+0x80>
     d4c:	0805b793          	sltiu	a5,a1,128
     d50:	06078c63          	beqz	a5,dc8 <gfx_hline+0x80>
     d54:	fe010113          	addi	sp,sp,-32
     d58:	00812c23          	sw	s0,24(sp)
     d5c:	fff54413          	not	s0,a0
     d60:	00912a23          	sw	s1,20(sp)
     d64:	41f45413          	srai	s0,s0,0x1f
     d68:	00112e23          	sw	ra,28(sp)
     d6c:	00a604b3          	add	s1,a2,a0
     d70:	08000793          	li	a5,128
     d74:	00857433          	and	s0,a0,s0
     d78:	0097d463          	bge	a5,s1,d80 <gfx_hline+0x38>
     d7c:	00078493          	mv	s1,a5
     d80:	00d12623          	sw	a3,12(sp)
     d84:	00b12423          	sw	a1,8(sp)
     d88:	00006097          	auipc	ra,0x6
     d8c:	1a0080e7          	jalr	416(ra) # 6f28 <display_framebuffer>
     d90:	00812583          	lw	a1,8(sp)
     d94:	00c12683          	lw	a3,12(sp)
     d98:	00b50533          	add	a0,a0,a1
     d9c:	00944c63          	blt	s0,s1,db4 <gfx_hline+0x6c>
     da0:	01c12083          	lw	ra,28(sp)
     da4:	01812403          	lw	s0,24(sp)
     da8:	01412483          	lw	s1,20(sp)
     dac:	02010113          	addi	sp,sp,32
     db0:	00008067          	ret
     db4:	00741793          	slli	a5,s0,0x7
     db8:	00f507b3          	add	a5,a0,a5
     dbc:	00d78023          	sb	a3,0(a5)
     dc0:	00140413          	addi	s0,s0,1
     dc4:	fd9ff06f          	j	d9c <gfx_hline+0x54>
     dc8:	00008067          	ret

00000dcc <gfx_vline>:
     dcc:	08c05063          	blez	a2,e4c <gfx_vline+0x80>
     dd0:	08053793          	sltiu	a5,a0,128
     dd4:	06078c63          	beqz	a5,e4c <gfx_vline+0x80>
     dd8:	fe010113          	addi	sp,sp,-32
     ddc:	00812c23          	sw	s0,24(sp)
     de0:	fff5c413          	not	s0,a1
     de4:	00912a23          	sw	s1,20(sp)
     de8:	41f45413          	srai	s0,s0,0x1f
     dec:	00112e23          	sw	ra,28(sp)
     df0:	01212823          	sw	s2,16(sp)
     df4:	00b604b3          	add	s1,a2,a1
     df8:	08000793          	li	a5,128
     dfc:	0085f433          	and	s0,a1,s0
     e00:	0097d463          	bge	a5,s1,e08 <gfx_vline+0x3c>
     e04:	00078493          	mv	s1,a5
     e08:	00d12623          	sw	a3,12(sp)
     e0c:	00751913          	slli	s2,a0,0x7
     e10:	00006097          	auipc	ra,0x6
     e14:	118080e7          	jalr	280(ra) # 6f28 <display_framebuffer>
     e18:	00c12683          	lw	a3,12(sp)
     e1c:	01250533          	add	a0,a0,s2
     e20:	00944e63          	blt	s0,s1,e3c <gfx_vline+0x70>
     e24:	01c12083          	lw	ra,28(sp)
     e28:	01812403          	lw	s0,24(sp)
     e2c:	01412483          	lw	s1,20(sp)
     e30:	01012903          	lw	s2,16(sp)
     e34:	02010113          	addi	sp,sp,32
     e38:	00008067          	ret
     e3c:	008507b3          	add	a5,a0,s0
     e40:	00d78023          	sb	a3,0(a5)
     e44:	00140413          	addi	s0,s0,1
     e48:	fd9ff06f          	j	e20 <gfx_vline+0x54>
     e4c:	00008067          	ret

00000e50 <gfx_rect>:
     e50:	0ad05663          	blez	a3,efc <gfx_rect+0xac>
     e54:	0ac05463          	blez	a2,efc <gfx_rect+0xac>
     e58:	fd010113          	addi	sp,sp,-48
     e5c:	02812423          	sw	s0,40(sp)
     e60:	01312e23          	sw	s3,28(sp)
     e64:	fff54413          	not	s0,a0
     e68:	fff5c993          	not	s3,a1
     e6c:	02912223          	sw	s1,36(sp)
     e70:	41f45413          	srai	s0,s0,0x1f
     e74:	41f9d993          	srai	s3,s3,0x1f
     e78:	02112623          	sw	ra,44(sp)
     e7c:	03212023          	sw	s2,32(sp)
     e80:	00a604b3          	add	s1,a2,a0
     e84:	08000793          	li	a5,128
     e88:	00857433          	and	s0,a0,s0
     e8c:	0135f9b3          	and	s3,a1,s3
     e90:	0097d463          	bge	a5,s1,e98 <gfx_rect+0x48>
     e94:	00078493          	mv	s1,a5
     e98:	00b68933          	add	s2,a3,a1
     e9c:	0127d463          	bge	a5,s2,ea4 <gfx_rect+0x54>
     ea0:	08000913          	li	s2,128
     ea4:	00e12623          	sw	a4,12(sp)
     ea8:	00006097          	auipc	ra,0x6
     eac:	080080e7          	jalr	128(ra) # 6f28 <display_framebuffer>
     eb0:	00c12703          	lw	a4,12(sp)
     eb4:	02944063          	blt	s0,s1,ed4 <gfx_rect+0x84>
     eb8:	02c12083          	lw	ra,44(sp)
     ebc:	02812403          	lw	s0,40(sp)
     ec0:	02412483          	lw	s1,36(sp)
     ec4:	02012903          	lw	s2,32(sp)
     ec8:	01c12983          	lw	s3,28(sp)
     ecc:	03010113          	addi	sp,sp,48
     ed0:	00008067          	ret
     ed4:	00741693          	slli	a3,s0,0x7
     ed8:	00d506b3          	add	a3,a0,a3
     edc:	00098793          	mv	a5,s3
     ee0:	0127c663          	blt	a5,s2,eec <gfx_rect+0x9c>
     ee4:	00140413          	addi	s0,s0,1
     ee8:	fcdff06f          	j	eb4 <gfx_rect+0x64>
     eec:	00d78633          	add	a2,a5,a3
     ef0:	00e60023          	sb	a4,0(a2)
     ef4:	00178793          	addi	a5,a5,1
     ef8:	fe9ff06f          	j	ee0 <gfx_rect+0x90>
     efc:	00008067          	ret

00000f00 <gfx_box>:
     f00:	0cd05863          	blez	a3,fd0 <gfx_box+0xd0>
     f04:	fe010113          	addi	sp,sp,-32
     f08:	00812c23          	sw	s0,24(sp)
     f0c:	00112e23          	sw	ra,28(sp)
     f10:	00912a23          	sw	s1,20(sp)
     f14:	01212823          	sw	s2,16(sp)
     f18:	01312623          	sw	s3,12(sp)
     f1c:	01412423          	sw	s4,8(sp)
     f20:	00060413          	mv	s0,a2
     f24:	08c05663          	blez	a2,fb0 <gfx_box+0xb0>
     f28:	00068493          	mv	s1,a3
     f2c:	00070693          	mv	a3,a4
     f30:	00070a13          	mv	s4,a4
     f34:	00050993          	mv	s3,a0
     f38:	00058913          	mv	s2,a1
     f3c:	00000097          	auipc	ra,0x0
     f40:	e0c080e7          	jalr	-500(ra) # d48 <gfx_hline>
     f44:	012485b3          	add	a1,s1,s2
     f48:	000a0693          	mv	a3,s4
     f4c:	00040613          	mv	a2,s0
     f50:	00098513          	mv	a0,s3
     f54:	fff58593          	addi	a1,a1,-1
     f58:	00000097          	auipc	ra,0x0
     f5c:	df0080e7          	jalr	-528(ra) # d48 <gfx_hline>
     f60:	000a0693          	mv	a3,s4
     f64:	00048613          	mv	a2,s1
     f68:	00090593          	mv	a1,s2
     f6c:	00098513          	mv	a0,s3
     f70:	00000097          	auipc	ra,0x0
     f74:	e5c080e7          	jalr	-420(ra) # dcc <gfx_vline>
     f78:	01340533          	add	a0,s0,s3
     f7c:	01812403          	lw	s0,24(sp)
     f80:	01c12083          	lw	ra,28(sp)
     f84:	00c12983          	lw	s3,12(sp)
     f88:	000a0693          	mv	a3,s4
     f8c:	00048613          	mv	a2,s1
     f90:	00812a03          	lw	s4,8(sp)
     f94:	01412483          	lw	s1,20(sp)
     f98:	00090593          	mv	a1,s2
     f9c:	01012903          	lw	s2,16(sp)
     fa0:	fff50513          	addi	a0,a0,-1
     fa4:	02010113          	addi	sp,sp,32
     fa8:	00000317          	auipc	t1,0x0
     fac:	e2430067          	jr	-476(t1) # dcc <gfx_vline>
     fb0:	01c12083          	lw	ra,28(sp)
     fb4:	01812403          	lw	s0,24(sp)
     fb8:	01412483          	lw	s1,20(sp)
     fbc:	01012903          	lw	s2,16(sp)
     fc0:	00c12983          	lw	s3,12(sp)
     fc4:	00812a03          	lw	s4,8(sp)
     fc8:	02010113          	addi	sp,sp,32
     fcc:	00008067          	ret
     fd0:	00008067          	ret

00000fd4 <gfx_bar>:
     fd4:	10d05263          	blez	a3,10d8 <gfx_bar+0x104>
     fd8:	10c05063          	blez	a2,10d8 <gfx_bar+0x104>
     fdc:	fd010113          	addi	sp,sp,-48
     fe0:	02812423          	sw	s0,40(sp)
     fe4:	02912223          	sw	s1,36(sp)
     fe8:	03212023          	sw	s2,32(sp)
     fec:	01312e23          	sw	s3,28(sp)
     ff0:	01412c23          	sw	s4,24(sp)
     ff4:	00070313          	mv	t1,a4
     ff8:	02112623          	sw	ra,44(sp)
     ffc:	00088a13          	mv	s4,a7
    1000:	00080713          	mv	a4,a6
    1004:	00078413          	mv	s0,a5
    1008:	00060493          	mv	s1,a2
    100c:	00058993          	mv	s3,a1
    1010:	00050913          	mv	s2,a0
    1014:	08605e63          	blez	t1,10b0 <gfx_bar+0xdc>
    1018:	08f05c63          	blez	a5,10b0 <gfx_bar+0xdc>
    101c:	08f35663          	bge	t1,a5,10a8 <gfx_bar+0xd4>
    1020:	00030593          	mv	a1,t1
    1024:	00060513          	mv	a0,a2
    1028:	00d12423          	sw	a3,8(sp)
    102c:	01012623          	sw	a6,12(sp)
    1030:	00006097          	auipc	ra,0x6
    1034:	350080e7          	jalr	848(ra) # 7380 <__mulsi3>
    1038:	00040593          	mv	a1,s0
    103c:	00006097          	auipc	ra,0x6
    1040:	b0c080e7          	jalr	-1268(ra) # 6b48 <__divsi3>
    1044:	00812683          	lw	a3,8(sp)
    1048:	00c12703          	lw	a4,12(sp)
    104c:	00050413          	mv	s0,a0
    1050:	02050263          	beqz	a0,1074 <gfx_bar+0xa0>
    1054:	00040613          	mv	a2,s0
    1058:	00098593          	mv	a1,s3
    105c:	00090513          	mv	a0,s2
    1060:	00d12423          	sw	a3,8(sp)
    1064:	00000097          	auipc	ra,0x0
    1068:	dec080e7          	jalr	-532(ra) # e50 <gfx_rect>
    106c:	00812683          	lw	a3,8(sp)
    1070:	04945463          	bge	s0,s1,10b8 <gfx_bar+0xe4>
    1074:	40848633          	sub	a2,s1,s0
    1078:	00890533          	add	a0,s2,s0
    107c:	02812403          	lw	s0,40(sp)
    1080:	02c12083          	lw	ra,44(sp)
    1084:	02412483          	lw	s1,36(sp)
    1088:	02012903          	lw	s2,32(sp)
    108c:	000a0713          	mv	a4,s4
    1090:	00098593          	mv	a1,s3
    1094:	01812a03          	lw	s4,24(sp)
    1098:	01c12983          	lw	s3,28(sp)
    109c:	03010113          	addi	sp,sp,48
    10a0:	00000317          	auipc	t1,0x0
    10a4:	db030067          	jr	-592(t1) # e50 <gfx_rect>
    10a8:	00060413          	mv	s0,a2
    10ac:	fa9ff06f          	j	1054 <gfx_bar+0x80>
    10b0:	00000413          	li	s0,0
    10b4:	fc1ff06f          	j	1074 <gfx_bar+0xa0>
    10b8:	02c12083          	lw	ra,44(sp)
    10bc:	02812403          	lw	s0,40(sp)
    10c0:	02412483          	lw	s1,36(sp)
    10c4:	02012903          	lw	s2,32(sp)
    10c8:	01c12983          	lw	s3,28(sp)
    10cc:	01812a03          	lw	s4,24(sp)
    10d0:	03010113          	addi	sp,sp,48
    10d4:	00008067          	ret
    10d8:	00008067          	ret

000010dc <gfx_char>:
    10dc:	fe010113          	addi	sp,sp,-32
    10e0:	00112e23          	sw	ra,28(sp)
    10e4:	00c12623          	sw	a2,12(sp)
    10e8:	00d12423          	sw	a3,8(sp)
    10ec:	00e12223          	sw	a4,4(sp)
    10f0:	00006097          	auipc	ra,0x6
    10f4:	e44080e7          	jalr	-444(ra) # 6f34 <display_set_cursor>
    10f8:	00c12503          	lw	a0,12(sp)
    10fc:	00812583          	lw	a1,8(sp)
    1100:	00006097          	auipc	ra,0x6
    1104:	e48080e7          	jalr	-440(ra) # 6f48 <display_set_front_back_color>
    1108:	00412503          	lw	a0,4(sp)
    110c:	01c12083          	lw	ra,28(sp)
    1110:	02010113          	addi	sp,sp,32
    1114:	00006317          	auipc	t1,0x6
    1118:	e4830067          	jr	-440(t1) # 6f5c <display_putchar>

0000111c <gfx_text>:
    111c:	fe010113          	addi	sp,sp,-32
    1120:	00812c23          	sw	s0,24(sp)
    1124:	00112e23          	sw	ra,28(sp)
    1128:	00c12623          	sw	a2,12(sp)
    112c:	00d12423          	sw	a3,8(sp)
    1130:	00070413          	mv	s0,a4
    1134:	00006097          	auipc	ra,0x6
    1138:	e00080e7          	jalr	-512(ra) # 6f34 <display_set_cursor>
    113c:	00812583          	lw	a1,8(sp)
    1140:	00c12503          	lw	a0,12(sp)
    1144:	00006097          	auipc	ra,0x6
    1148:	e04080e7          	jalr	-508(ra) # 6f48 <display_set_front_back_color>
    114c:	00044503          	lbu	a0,0(s0)
    1150:	00051a63          	bnez	a0,1164 <gfx_text+0x48>
    1154:	01c12083          	lw	ra,28(sp)
    1158:	01812403          	lw	s0,24(sp)
    115c:	02010113          	addi	sp,sp,32
    1160:	00008067          	ret
    1164:	00006097          	auipc	ra,0x6
    1168:	df8080e7          	jalr	-520(ra) # 6f5c <display_putchar>
    116c:	00140413          	addi	s0,s0,1
    1170:	fddff06f          	j	114c <gfx_text+0x30>

00001174 <fx_push_base>:
    1174:	0000b7b7          	lui	a5,0xb
    1178:	0000b737          	lui	a4,0xb
    117c:	fcc7a783          	lw	a5,-52(a5) # afcc <s_fx_invert>
    1180:	fd072703          	lw	a4,-48(a4) # afd0 <s_fx_dim>
    1184:	00279793          	slli	a5,a5,0x2
    1188:	00371713          	slli	a4,a4,0x3
    118c:	01877713          	andi	a4,a4,24
    1190:	0047f793          	andi	a5,a5,4
    1194:	00e7e7b3          	or	a5,a5,a4
    1198:	0000b737          	lui	a4,0xb
    119c:	fd472703          	lw	a4,-44(a4) # afd4 <s_fx_filter>
    11a0:	00377713          	andi	a4,a4,3
    11a4:	00e7e7b3          	or	a5,a5,a4
    11a8:	00011737          	lui	a4,0x11
    11ac:	80f72023          	sw	a5,-2048(a4) # 10800 <__stacktop+0x800>
    11b0:	00008067          	ret

000011b4 <rng_mix>:
    11b4:	0000a737          	lui	a4,0xa
    11b8:	9e3787b7          	lui	a5,0x9e378
    11bc:	6e472683          	lw	a3,1764(a4) # a6e4 <s_rng_state>
    11c0:	9b978793          	addi	a5,a5,-1607 # 9e3779b9 <__stacktop+0x9e3679b9>
    11c4:	00f50533          	add	a0,a0,a5
    11c8:	a34137b7          	lui	a5,0xa3413
    11cc:	16c78793          	addi	a5,a5,364 # a341316c <__stacktop+0xa340316c>
    11d0:	00d50463          	beq	a0,a3,11d8 <rng_mix+0x24>
    11d4:	00d547b3          	xor	a5,a0,a3
    11d8:	6ef72223          	sw	a5,1764(a4)
    11dc:	00008067          	ret

000011e0 <rng_next>:
    11e0:	000117b7          	lui	a5,0x11
    11e4:	0007a503          	lw	a0,0(a5) # 11000 <__stacktop+0x1000>
    11e8:	02051a63          	bnez	a0,121c <rng_next+0x3c>
    11ec:	0000a737          	lui	a4,0xa
    11f0:	6e472783          	lw	a5,1764(a4) # a6e4 <s_rng_state>
    11f4:	1357a537          	lui	a0,0x1357a
    11f8:	bdf50513          	addi	a0,a0,-1057 # 13579bdf <__stacktop+0x13569bdf>
    11fc:	00d79693          	slli	a3,a5,0xd
    1200:	00d7c7b3          	xor	a5,a5,a3
    1204:	0117d693          	srli	a3,a5,0x11
    1208:	00d7c7b3          	xor	a5,a5,a3
    120c:	00579693          	slli	a3,a5,0x5
    1210:	00d78463          	beq	a5,a3,1218 <rng_next+0x38>
    1214:	00d7c533          	xor	a0,a5,a3
    1218:	6ea72223          	sw	a0,1764(a4)
    121c:	00008067          	ret

00001220 <fx_update_shake.part.0>:
    1220:	ff010113          	addi	sp,sp,-16
    1224:	00112623          	sw	ra,12(sp)
    1228:	00812423          	sw	s0,8(sp)
    122c:	00912223          	sw	s1,4(sp)
    1230:	c00024f3          	rdcycle	s1
    1234:	0000b7b7          	lui	a5,0xb
    1238:	fc07a403          	lw	s0,-64(a5) # afc0 <s_shake_start>
    123c:	3e800593          	li	a1,1000
    1240:	40848433          	sub	s0,s1,s0
    1244:	00040513          	mv	a0,s0
    1248:	00006097          	auipc	ra,0x6
    124c:	908080e7          	jalr	-1784(ra) # 6b50 <__udivsi3>
    1250:	0000b7b7          	lui	a5,0xb
    1254:	fbc7a783          	lw	a5,-68(a5) # afbc <s_shake_dur_ms>
    1258:	02f56263          	bltu	a0,a5,127c <fx_update_shake.part.0+0x5c>
    125c:	00812403          	lw	s0,8(sp)
    1260:	00c12083          	lw	ra,12(sp)
    1264:	00412483          	lw	s1,4(sp)
    1268:	0000b7b7          	lui	a5,0xb
    126c:	fc07a423          	sw	zero,-56(a5) # afc8 <s_shake_active>
    1270:	01010113          	addi	sp,sp,16
    1274:	00000317          	auipc	t1,0x0
    1278:	f0030067          	jr	-256(t1) # 1174 <fx_push_base>
    127c:	0000b6b7          	lui	a3,0xb
    1280:	fb86a703          	lw	a4,-72(a3) # afb8 <s_shake_step>
    1284:	000077b7          	lui	a5,0x7
    1288:	52f78793          	addi	a5,a5,1327 # 752f <fatfs_fat_writeback+0x7b>
    128c:	40e48733          	sub	a4,s1,a4
    1290:	0ae7f263          	bgeu	a5,a4,1334 <fx_update_shake.part.0+0x114>
    1294:	fa96ac23          	sw	s1,-72(a3)
    1298:	00000097          	auipc	ra,0x0
    129c:	f48080e7          	jalr	-184(ra) # 11e0 <rng_next>
    12a0:	00050493          	mv	s1,a0
    12a4:	00000097          	auipc	ra,0x0
    12a8:	f3c080e7          	jalr	-196(ra) # 11e0 <rng_next>
    12ac:	0000b7b7          	lui	a5,0xb
    12b0:	00014737          	lui	a4,0x14
    12b4:	fc47a783          	lw	a5,-60(a5) # afc4 <s_shake_flash>
    12b8:	88070713          	addi	a4,a4,-1920 # 13880 <__stacktop+0x3880>
    12bc:	00e43433          	sltu	s0,s0,a4
    12c0:	0000b737          	lui	a4,0xb
    12c4:	fcc72703          	lw	a4,-52(a4) # afcc <s_fx_invert>
    12c8:	00f037b3          	snez	a5,a5
    12cc:	0087f7b3          	and	a5,a5,s0
    12d0:	00e7c7b3          	xor	a5,a5,a4
    12d4:	0000b737          	lui	a4,0xb
    12d8:	fd072703          	lw	a4,-48(a4) # afd0 <s_fx_dim>
    12dc:	0000b6b7          	lui	a3,0xb
    12e0:	fd46a683          	lw	a3,-44(a3) # afd4 <s_fx_filter>
    12e4:	00371713          	slli	a4,a4,0x3
    12e8:	00279793          	slli	a5,a5,0x2
    12ec:	01877713          	andi	a4,a4,24
    12f0:	0036f693          	andi	a3,a3,3
    12f4:	00d76733          	or	a4,a4,a3
    12f8:	0047f793          	andi	a5,a5,4
    12fc:	00e7e7b3          	or	a5,a5,a4
    1300:	0074f713          	andi	a4,s1,7
    1304:	ffd70713          	addi	a4,a4,-3
    1308:	07f77713          	andi	a4,a4,127
    130c:	00571713          	slli	a4,a4,0x5
    1310:	00e7e7b3          	or	a5,a5,a4
    1314:	00355713          	srli	a4,a0,0x3
    1318:	00777713          	andi	a4,a4,7
    131c:	ffd70713          	addi	a4,a4,-3
    1320:	07f77713          	andi	a4,a4,127
    1324:	00c71713          	slli	a4,a4,0xc
    1328:	00e7e7b3          	or	a5,a5,a4
    132c:	00011737          	lui	a4,0x11
    1330:	80f72023          	sw	a5,-2048(a4) # 10800 <__stacktop+0x800>
    1334:	00c12083          	lw	ra,12(sp)
    1338:	00812403          	lw	s0,8(sp)
    133c:	00412483          	lw	s1,4(sp)
    1340:	01010113          	addi	sp,sp,16
    1344:	00008067          	ret

00001348 <rng_range>:
    1348:	00100793          	li	a5,1
    134c:	02a7d863          	bge	a5,a0,137c <rng_range+0x34>
    1350:	fe010113          	addi	sp,sp,-32
    1354:	00112e23          	sw	ra,28(sp)
    1358:	00a12623          	sw	a0,12(sp)
    135c:	00000097          	auipc	ra,0x0
    1360:	e84080e7          	jalr	-380(ra) # 11e0 <rng_next>
    1364:	00c12583          	lw	a1,12(sp)
    1368:	00006097          	auipc	ra,0x6
    136c:	830080e7          	jalr	-2000(ra) # 6b98 <__umodsi3>
    1370:	01c12083          	lw	ra,28(sp)
    1374:	02010113          	addi	sp,sp,32
    1378:	00008067          	ret
    137c:	00000513          	li	a0,0
    1380:	00008067          	ret

00001384 <hw_fx_set_base>:
    1384:	0000b7b7          	lui	a5,0xb
    1388:	00357513          	andi	a0,a0,3
    138c:	fca7aa23          	sw	a0,-44(a5) # afd4 <s_fx_filter>
    1390:	0035f593          	andi	a1,a1,3
    1394:	0000b7b7          	lui	a5,0xb
    1398:	fcb7a823          	sw	a1,-48(a5) # afd0 <s_fx_dim>
    139c:	00167613          	andi	a2,a2,1
    13a0:	0000b7b7          	lui	a5,0xb
    13a4:	fcc7a623          	sw	a2,-52(a5) # afcc <s_fx_invert>
    13a8:	0000b7b7          	lui	a5,0xb
    13ac:	fc07a423          	sw	zero,-56(a5) # afc8 <s_shake_active>
    13b0:	00000317          	auipc	t1,0x0
    13b4:	dc430067          	jr	-572(t1) # 1174 <fx_push_base>

000013b8 <hw_fx_get_filter>:
    13b8:	0000b7b7          	lui	a5,0xb
    13bc:	fd47a503          	lw	a0,-44(a5) # afd4 <s_fx_filter>
    13c0:	00008067          	ret

000013c4 <hw_fx_get_dim>:
    13c4:	0000b7b7          	lui	a5,0xb
    13c8:	fd07a503          	lw	a0,-48(a5) # afd0 <s_fx_dim>
    13cc:	00008067          	ret

000013d0 <hw_fx_get_invert>:
    13d0:	0000b7b7          	lui	a5,0xb
    13d4:	fcc7a503          	lw	a0,-52(a5) # afcc <s_fx_invert>
    13d8:	00008067          	ret

000013dc <hw_fx_shake>:
    13dc:	0000b7b7          	lui	a5,0xb
    13e0:	00100713          	li	a4,1
    13e4:	fce7a423          	sw	a4,-56(a5) # afc8 <s_shake_active>
    13e8:	00b035b3          	snez	a1,a1
    13ec:	0000b7b7          	lui	a5,0xb
    13f0:	fcb7a223          	sw	a1,-60(a5) # afc4 <s_shake_flash>
    13f4:	c00027f3          	rdcycle	a5
    13f8:	0000b737          	lui	a4,0xb
    13fc:	fcf72023          	sw	a5,-64(a4) # afc0 <s_shake_start>
    1400:	0000b737          	lui	a4,0xb
    1404:	faa72e23          	sw	a0,-68(a4) # afbc <s_shake_dur_ms>
    1408:	0000b737          	lui	a4,0xb
    140c:	faf72c23          	sw	a5,-72(a4) # afb8 <s_shake_step>
    1410:	0000b7b7          	lui	a5,0xb
    1414:	fcc7a783          	lw	a5,-52(a5) # afcc <s_fx_invert>
    1418:	0000b737          	lui	a4,0xb
    141c:	fd472703          	lw	a4,-44(a4) # afd4 <s_fx_filter>
    1420:	00f5c7b3          	xor	a5,a1,a5
    1424:	00279793          	slli	a5,a5,0x2
    1428:	00377713          	andi	a4,a4,3
    142c:	0047f793          	andi	a5,a5,4
    1430:	00e7e7b3          	or	a5,a5,a4
    1434:	0000b737          	lui	a4,0xb
    1438:	fd072703          	lw	a4,-48(a4) # afd0 <s_fx_dim>
    143c:	00371713          	slli	a4,a4,0x3
    1440:	01877713          	andi	a4,a4,24
    1444:	00e7e7b3          	or	a5,a5,a4
    1448:	0007d737          	lui	a4,0x7d
    144c:	06070713          	addi	a4,a4,96 # 7d060 <__stacktop+0x6d060>
    1450:	00e7e7b3          	or	a5,a5,a4
    1454:	00011737          	lui	a4,0x11
    1458:	80f72023          	sw	a5,-2048(a4) # 10800 <__stacktop+0x800>
    145c:	00008067          	ret

00001460 <hw_fx_clear_shake>:
    1460:	0000b7b7          	lui	a5,0xb
    1464:	fc87a703          	lw	a4,-56(a5) # afc8 <s_shake_active>
    1468:	00070863          	beqz	a4,1478 <hw_fx_clear_shake+0x18>
    146c:	fc07a423          	sw	zero,-56(a5)
    1470:	00000317          	auipc	t1,0x0
    1474:	d0430067          	jr	-764(t1) # 1174 <fx_push_base>
    1478:	00008067          	ret

0000147c <hw_dsp_apply>:
    147c:	00200793          	li	a5,2
    1480:	00050713          	mv	a4,a0
    1484:	00a7f663          	bgeu	a5,a0,1490 <hw_dsp_apply+0x14>
    1488:	00078713          	mv	a4,a5
    148c:	00078513          	mv	a0,a5
    1490:	00300793          	li	a5,3
    1494:	06c7d063          	bge	a5,a2,14f4 <hw_dsp_apply+0x78>
    1498:	00078613          	mv	a2,a5
    149c:	0000a7b7          	lui	a5,0xa
    14a0:	6ea7a023          	sw	a0,1760(a5) # a6e0 <s_dac_mode>
    14a4:	00b035b3          	snez	a1,a1
    14a8:	0000b7b7          	lui	a5,0xb
    14ac:	fab7aa23          	sw	a1,-76(a5) # afb4 <s_echo_en>
    14b0:	0000a7b7          	lui	a5,0xa
    14b4:	6cc7ae23          	sw	a2,1756(a5) # a6dc <s_pitch_idx>
    14b8:	0000b7b7          	lui	a5,0xb
    14bc:	00261613          	slli	a2,a2,0x2
    14c0:	d1478793          	addi	a5,a5,-748 # ad14 <s_pitch_periods>
    14c4:	00c787b3          	add	a5,a5,a2
    14c8:	0007a783          	lw	a5,0(a5)
    14cc:	000406b7          	lui	a3,0x40
    14d0:	ff068693          	addi	a3,a3,-16 # 3fff0 <__stacktop+0x2fff0>
    14d4:	00479793          	slli	a5,a5,0x4
    14d8:	00d7f7b3          	and	a5,a5,a3
    14dc:	00259593          	slli	a1,a1,0x2
    14e0:	00b7e7b3          	or	a5,a5,a1
    14e4:	00e7e7b3          	or	a5,a5,a4
    14e8:	00010737          	lui	a4,0x10
    14ec:	40f72023          	sw	a5,1024(a4) # 10400 <__stacktop+0x400>
    14f0:	00008067          	ret
    14f4:	fff64793          	not	a5,a2
    14f8:	41f7d793          	srai	a5,a5,0x1f
    14fc:	00f67633          	and	a2,a2,a5
    1500:	f9dff06f          	j	149c <hw_dsp_apply+0x20>

00001504 <hw_dsp_get_dac>:
    1504:	0000a7b7          	lui	a5,0xa
    1508:	6e07a503          	lw	a0,1760(a5) # a6e0 <s_dac_mode>
    150c:	00008067          	ret

00001510 <hw_dsp_get_echo>:
    1510:	0000b7b7          	lui	a5,0xb
    1514:	fb47a503          	lw	a0,-76(a5) # afb4 <s_echo_en>
    1518:	00008067          	ret

0000151c <hw_dsp_get_pitch>:
    151c:	0000a7b7          	lui	a5,0xa
    1520:	6dc7a503          	lw	a0,1756(a5) # a6dc <s_pitch_idx>
    1524:	00008067          	ret

00001528 <input_reset>:
    1528:	c00025f3          	rdcycle	a1
    152c:	0000a7b7          	lui	a5,0xa
    1530:	72c7a783          	lw	a5,1836(a5) # a72c <BUTTONS>
    1534:	0000b737          	lui	a4,0xb
    1538:	0000b637          	lui	a2,0xb
    153c:	0007a783          	lw	a5,0(a5)
    1540:	0000b6b7          	lui	a3,0xb
    1544:	06860613          	addi	a2,a2,104 # b068 <s_change_tm>
    1548:	07e7f793          	andi	a5,a5,126
    154c:	fef72223          	sw	a5,-28(a4) # afe4 <s_raw_prev>
    1550:	0000b737          	lui	a4,0xb
    1554:	fef72023          	sw	a5,-32(a4) # afe0 <s_stable>
    1558:	0000b7b7          	lui	a5,0xb
    155c:	fc07ae23          	sw	zero,-36(a5) # afdc <s_pressed>
    1560:	0000b737          	lui	a4,0xb
    1564:	0000b7b7          	lui	a5,0xb
    1568:	fc07ac23          	sw	zero,-40(a5) # afd8 <s_released>
    156c:	04c68693          	addi	a3,a3,76 # b04c <s_down_tm>
    1570:	00000793          	li	a5,0
    1574:	03070713          	addi	a4,a4,48 # b030 <s_rel_dur>
    1578:	01c00513          	li	a0,28
    157c:	00c78833          	add	a6,a5,a2
    1580:	00b82023          	sw	a1,0(a6)
    1584:	00d78833          	add	a6,a5,a3
    1588:	00b82023          	sw	a1,0(a6)
    158c:	00e78833          	add	a6,a5,a4
    1590:	00082023          	sw	zero,0(a6)
    1594:	00478793          	addi	a5,a5,4
    1598:	fea792e3          	bne	a5,a0,157c <input_reset+0x54>
    159c:	00008067          	ret

000015a0 <input_update>:
    15a0:	fc010113          	addi	sp,sp,-64
    15a4:	02112e23          	sw	ra,60(sp)
    15a8:	02812c23          	sw	s0,56(sp)
    15ac:	02912a23          	sw	s1,52(sp)
    15b0:	03212823          	sw	s2,48(sp)
    15b4:	03312623          	sw	s3,44(sp)
    15b8:	03412423          	sw	s4,40(sp)
    15bc:	03512223          	sw	s5,36(sp)
    15c0:	03612023          	sw	s6,32(sp)
    15c4:	01712e23          	sw	s7,28(sp)
    15c8:	01812c23          	sw	s8,24(sp)
    15cc:	01912a23          	sw	s9,20(sp)
    15d0:	01a12823          	sw	s10,16(sp)
    15d4:	01b12623          	sw	s11,12(sp)
    15d8:	c0002a73          	rdcycle	s4
    15dc:	0000a7b7          	lui	a5,0xa
    15e0:	72c7a783          	lw	a5,1836(a5) # a72c <BUTTONS>
    15e4:	0000bcb7          	lui	s9,0xb
    15e8:	0000bd37          	lui	s10,0xb
    15ec:	0007aa83          	lw	s5,0(a5)
    15f0:	0000b937          	lui	s2,0xb
    15f4:	0000b4b7          	lui	s1,0xb
    15f8:	0000b9b7          	lui	s3,0xb
    15fc:	00100413          	li	s0,1
    1600:	00005b37          	lui	s6,0x5
    1604:	07eafa93          	andi	s5,s5,126
    1608:	fc0cae23          	sw	zero,-36(s9) # afdc <s_pressed>
    160c:	fc0d2c23          	sw	zero,-40(s10) # afd8 <s_released>
    1610:	06890913          	addi	s2,s2,104 # b068 <s_change_tm>
    1614:	04c48493          	addi	s1,s1,76 # b04c <s_down_tm>
    1618:	03098993          	addi	s3,s3,48 # b030 <s_rel_dur>
    161c:	00040c13          	mv	s8,s0
    1620:	0000bbb7          	lui	s7,0xb
    1624:	e1fb0b13          	addi	s6,s6,-481 # 4e1f <run_game_snake+0x7cf>
    1628:	0000bdb7          	lui	s11,0xb
    162c:	fe4ba703          	lw	a4,-28(s7) # afe4 <s_raw_prev>
    1630:	008c17b3          	sll	a5,s8,s0
    1634:	00faf6b3          	and	a3,s5,a5
    1638:	00e7f733          	and	a4,a5,a4
    163c:	06e68863          	beq	a3,a4,16ac <input_update+0x10c>
    1640:	01492223          	sw	s4,4(s2)
    1644:	00140413          	addi	s0,s0,1
    1648:	00700793          	li	a5,7
    164c:	00490913          	addi	s2,s2,4
    1650:	00448493          	addi	s1,s1,4
    1654:	00498993          	addi	s3,s3,4
    1658:	fcf41ae3          	bne	s0,a5,162c <input_update+0x8c>
    165c:	0000b7b7          	lui	a5,0xb
    1660:	fc87a783          	lw	a5,-56(a5) # afc8 <s_shake_active>
    1664:	ff5ba223          	sw	s5,-28(s7)
    1668:	0c078063          	beqz	a5,1728 <input_update+0x188>
    166c:	03812403          	lw	s0,56(sp)
    1670:	03c12083          	lw	ra,60(sp)
    1674:	03412483          	lw	s1,52(sp)
    1678:	03012903          	lw	s2,48(sp)
    167c:	02c12983          	lw	s3,44(sp)
    1680:	02812a03          	lw	s4,40(sp)
    1684:	02412a83          	lw	s5,36(sp)
    1688:	02012b03          	lw	s6,32(sp)
    168c:	01c12b83          	lw	s7,28(sp)
    1690:	01812c03          	lw	s8,24(sp)
    1694:	01412c83          	lw	s9,20(sp)
    1698:	01012d03          	lw	s10,16(sp)
    169c:	00c12d83          	lw	s11,12(sp)
    16a0:	04010113          	addi	sp,sp,64
    16a4:	00000317          	auipc	t1,0x0
    16a8:	b7c30067          	jr	-1156(t1) # 1220 <fx_update_shake.part.0>
    16ac:	00492703          	lw	a4,4(s2)
    16b0:	40ea0733          	sub	a4,s4,a4
    16b4:	f8eb78e3          	bgeu	s6,a4,1644 <input_update+0xa4>
    16b8:	fe0da703          	lw	a4,-32(s11) # afe0 <s_stable>
    16bc:	00f775b3          	and	a1,a4,a5
    16c0:	f8b682e3          	beq	a3,a1,1644 <input_update+0xa4>
    16c4:	02068863          	beqz	a3,16f4 <input_update+0x154>
    16c8:	00f76733          	or	a4,a4,a5
    16cc:	feeda023          	sw	a4,-32(s11)
    16d0:	fdcca703          	lw	a4,-36(s9)
    16d4:	01041513          	slli	a0,s0,0x10
    16d8:	0144a223          	sw	s4,4(s1)
    16dc:	00f767b3          	or	a5,a4,a5
    16e0:	01454533          	xor	a0,a0,s4
    16e4:	fcfcae23          	sw	a5,-36(s9)
    16e8:	00000097          	auipc	ra,0x0
    16ec:	acc080e7          	jalr	-1332(ra) # 11b4 <rng_mix>
    16f0:	f55ff06f          	j	1644 <input_update+0xa4>
    16f4:	fff7c693          	not	a3,a5
    16f8:	00e6f733          	and	a4,a3,a4
    16fc:	feeda023          	sw	a4,-32(s11)
    1700:	0044a503          	lw	a0,4(s1)
    1704:	fd8d2703          	lw	a4,-40(s10)
    1708:	3e800593          	li	a1,1000
    170c:	40aa0533          	sub	a0,s4,a0
    1710:	00f767b3          	or	a5,a4,a5
    1714:	fcfd2c23          	sw	a5,-40(s10)
    1718:	00005097          	auipc	ra,0x5
    171c:	438080e7          	jalr	1080(ra) # 6b50 <__udivsi3>
    1720:	00a9a223          	sw	a0,4(s3)
    1724:	f21ff06f          	j	1644 <input_update+0xa4>
    1728:	03c12083          	lw	ra,60(sp)
    172c:	03812403          	lw	s0,56(sp)
    1730:	03412483          	lw	s1,52(sp)
    1734:	03012903          	lw	s2,48(sp)
    1738:	02c12983          	lw	s3,44(sp)
    173c:	02812a03          	lw	s4,40(sp)
    1740:	02412a83          	lw	s5,36(sp)
    1744:	02012b03          	lw	s6,32(sp)
    1748:	01c12b83          	lw	s7,28(sp)
    174c:	01812c03          	lw	s8,24(sp)
    1750:	01412c83          	lw	s9,20(sp)
    1754:	01012d03          	lw	s10,16(sp)
    1758:	00c12d83          	lw	s11,12(sp)
    175c:	04010113          	addi	sp,sp,64
    1760:	00008067          	ret

00001764 <input_held>:
    1764:	0000b7b7          	lui	a5,0xb
    1768:	fe07a783          	lw	a5,-32(a5) # afe0 <s_stable>
    176c:	00f57533          	and	a0,a0,a5
    1770:	00a03533          	snez	a0,a0
    1774:	00008067          	ret

00001778 <input_pressed>:
    1778:	0000b7b7          	lui	a5,0xb
    177c:	fdc7a783          	lw	a5,-36(a5) # afdc <s_pressed>
    1780:	00f57533          	and	a0,a0,a5
    1784:	00a03533          	snez	a0,a0
    1788:	00008067          	ret

0000178c <input_released>:
    178c:	0000b7b7          	lui	a5,0xb
    1790:	fd87a783          	lw	a5,-40(a5) # afd8 <s_released>
    1794:	00f57533          	and	a0,a0,a5
    1798:	00a03533          	snez	a0,a0
    179c:	00008067          	ret

000017a0 <input_held_ms>:
    17a0:	00100793          	li	a5,1
    17a4:	00700693          	li	a3,7
    17a8:	40f55733          	sra	a4,a0,a5
    17ac:	00177713          	andi	a4,a4,1
    17b0:	04071863          	bnez	a4,1800 <input_held_ms+0x60>
    17b4:	00178793          	addi	a5,a5,1
    17b8:	fed798e3          	bne	a5,a3,17a8 <input_held_ms+0x8>
    17bc:	00000513          	li	a0,0
    17c0:	00008067          	ret
    17c4:	ff010113          	addi	sp,sp,-16
    17c8:	00112623          	sw	ra,12(sp)
    17cc:	c0002573          	rdcycle	a0
    17d0:	0000b737          	lui	a4,0xb
    17d4:	04c70713          	addi	a4,a4,76 # b04c <s_down_tm>
    17d8:	00279793          	slli	a5,a5,0x2
    17dc:	00f707b3          	add	a5,a4,a5
    17e0:	0007a783          	lw	a5,0(a5)
    17e4:	3e800593          	li	a1,1000
    17e8:	40f50533          	sub	a0,a0,a5
    17ec:	00005097          	auipc	ra,0x5
    17f0:	364080e7          	jalr	868(ra) # 6b50 <__udivsi3>
    17f4:	00c12083          	lw	ra,12(sp)
    17f8:	01010113          	addi	sp,sp,16
    17fc:	00008067          	ret
    1800:	0000b737          	lui	a4,0xb
    1804:	fe072703          	lw	a4,-32(a4) # afe0 <s_stable>
    1808:	00000513          	li	a0,0
    180c:	40f75733          	sra	a4,a4,a5
    1810:	00177713          	andi	a4,a4,1
    1814:	fa0718e3          	bnez	a4,17c4 <input_held_ms+0x24>
    1818:	00008067          	ret

0000181c <input_last_release_ms>:
    181c:	00100793          	li	a5,1
    1820:	00700693          	li	a3,7
    1824:	40f55733          	sra	a4,a0,a5
    1828:	00177713          	andi	a4,a4,1
    182c:	00071a63          	bnez	a4,1840 <input_last_release_ms+0x24>
    1830:	00178793          	addi	a5,a5,1
    1834:	fed798e3          	bne	a5,a3,1824 <input_last_release_ms+0x8>
    1838:	00000513          	li	a0,0
    183c:	00008067          	ret
    1840:	0000b737          	lui	a4,0xb
    1844:	03070713          	addi	a4,a4,48 # b030 <s_rel_dur>
    1848:	00279793          	slli	a5,a5,0x2
    184c:	00f707b3          	add	a5,a4,a5
    1850:	0007a503          	lw	a0,0(a5)
    1854:	00008067          	ret

00001858 <input_wait_release>:
    1858:	fd010113          	addi	sp,sp,-48
    185c:	02112623          	sw	ra,44(sp)
    1860:	02812423          	sw	s0,40(sp)
    1864:	02912223          	sw	s1,36(sp)
    1868:	03212023          	sw	s2,32(sp)
    186c:	01312e23          	sw	s3,28(sp)
    1870:	c00024f3          	rdcycle	s1
    1874:	0000a7b7          	lui	a5,0xa
    1878:	72c7a983          	lw	s3,1836(a5) # a72c <BUTTONS>
    187c:	00006437          	lui	s0,0x6
    1880:	0000b937          	lui	s2,0xb
    1884:	1a740413          	addi	s0,s0,423 # 61a7 <sdcard_send+0x1ef>
    1888:	fc892783          	lw	a5,-56(s2) # afc8 <s_shake_active>
    188c:	00078a63          	beqz	a5,18a0 <input_wait_release+0x48>
    1890:	00a12623          	sw	a0,12(sp)
    1894:	00000097          	auipc	ra,0x0
    1898:	98c080e7          	jalr	-1652(ra) # 1220 <fx_update_shake.part.0>
    189c:	00c12503          	lw	a0,12(sp)
    18a0:	0009a783          	lw	a5,0(s3)
    18a4:	00a7f7b3          	and	a5,a5,a0
    18a8:	00078663          	beqz	a5,18b4 <input_wait_release+0x5c>
    18ac:	c00024f3          	rdcycle	s1
    18b0:	fd9ff06f          	j	1888 <input_wait_release+0x30>
    18b4:	c00027f3          	rdcycle	a5
    18b8:	409787b3          	sub	a5,a5,s1
    18bc:	fcf476e3          	bgeu	s0,a5,1888 <input_wait_release+0x30>
    18c0:	02812403          	lw	s0,40(sp)
    18c4:	02c12083          	lw	ra,44(sp)
    18c8:	02412483          	lw	s1,36(sp)
    18cc:	02012903          	lw	s2,32(sp)
    18d0:	01c12983          	lw	s3,28(sp)
    18d4:	03010113          	addi	sp,sp,48
    18d8:	00000317          	auipc	t1,0x0
    18dc:	c5030067          	jr	-944(t1) # 1528 <input_reset>

000018e0 <str_eq_ci>:
    18e0:	01900613          	li	a2,25
    18e4:	00054703          	lbu	a4,0(a0)
    18e8:	04070663          	beqz	a4,1934 <str_eq_ci+0x54>
    18ec:	0005c783          	lbu	a5,0(a1)
    18f0:	00079663          	bnez	a5,18fc <str_eq_ci+0x1c>
    18f4:	00000513          	li	a0,0
    18f8:	00008067          	ret
    18fc:	fbf70693          	addi	a3,a4,-65
    1900:	0ff6f693          	zext.b	a3,a3
    1904:	00d66663          	bltu	a2,a3,1910 <str_eq_ci+0x30>
    1908:	02070713          	addi	a4,a4,32
    190c:	0ff77713          	zext.b	a4,a4
    1910:	fbf78693          	addi	a3,a5,-65
    1914:	0ff6f693          	zext.b	a3,a3
    1918:	00d66663          	bltu	a2,a3,1924 <str_eq_ci+0x44>
    191c:	02078793          	addi	a5,a5,32
    1920:	0ff7f793          	zext.b	a5,a5
    1924:	fce798e3          	bne	a5,a4,18f4 <str_eq_ci+0x14>
    1928:	00150513          	addi	a0,a0,1
    192c:	00158593          	addi	a1,a1,1
    1930:	fb5ff06f          	j	18e4 <str_eq_ci+0x4>
    1934:	0005c503          	lbu	a0,0(a1)
    1938:	00153513          	seqz	a0,a0
    193c:	00008067          	ret

00001940 <storage_mount>:
    1940:	fe010113          	addi	sp,sp,-32
    1944:	01212823          	sw	s2,16(sp)
    1948:	0000b937          	lui	s2,0xb
    194c:	00812c23          	sw	s0,24(sp)
    1950:	fe892403          	lw	s0,-24(s2) # afe8 <s_mounted>
    1954:	00112e23          	sw	ra,28(sp)
    1958:	00912a23          	sw	s1,20(sp)
    195c:	01312623          	sw	s3,12(sp)
    1960:	04041463          	bnez	s0,19a8 <storage_mount+0x68>
    1964:	00005097          	auipc	ra,0x5
    1968:	fc0080e7          	jalr	-64(ra) # 6924 <sdcard_init>
    196c:	00006097          	auipc	ra,0x6
    1970:	ea8080e7          	jalr	-344(ra) # 7814 <fl_init>
    1974:	000075b7          	lui	a1,0x7
    1978:	000077b7          	lui	a5,0x7
    197c:	00c00493          	li	s1,12
    1980:	b4058593          	addi	a1,a1,-1216 # 6b40 <sdcard_writesector>
    1984:	aec78993          	addi	s3,a5,-1300 # 6aec <sdcard_readsector>
    1988:	00098513          	mv	a0,s3
    198c:	00007097          	auipc	ra,0x7
    1990:	cf0080e7          	jalr	-784(ra) # 867c <fl_attach_media>
    1994:	000077b7          	lui	a5,0x7
    1998:	b4078593          	addi	a1,a5,-1216 # 6b40 <sdcard_writesector>
    199c:	02051863          	bnez	a0,19cc <storage_mount+0x8c>
    19a0:	00100793          	li	a5,1
    19a4:	fef92423          	sw	a5,-24(s2)
    19a8:	00100413          	li	s0,1
    19ac:	01c12083          	lw	ra,28(sp)
    19b0:	00040513          	mv	a0,s0
    19b4:	01812403          	lw	s0,24(sp)
    19b8:	01412483          	lw	s1,20(sp)
    19bc:	01012903          	lw	s2,16(sp)
    19c0:	00c12983          	lw	s3,12(sp)
    19c4:	02010113          	addi	sp,sp,32
    19c8:	00008067          	ret
    19cc:	fff48493          	addi	s1,s1,-1
    19d0:	fa049ce3          	bnez	s1,1988 <storage_mount+0x48>
    19d4:	fd9ff06f          	j	19ac <storage_mount+0x6c>

000019d8 <storage_is_mounted>:
    19d8:	0000b7b7          	lui	a5,0xb
    19dc:	fe87a503          	lw	a0,-24(a5) # afe8 <s_mounted>
    19e0:	00008067          	ret

000019e4 <storage_scan_tracks>:
    19e4:	0000b7b7          	lui	a5,0xb
    19e8:	fe87a783          	lw	a5,-24(a5) # afe8 <s_mounted>
    19ec:	eb010113          	addi	sp,sp,-336
    19f0:	13612823          	sw	s6,304(sp)
    19f4:	13712623          	sw	s7,300(sp)
    19f8:	14112623          	sw	ra,332(sp)
    19fc:	14812423          	sw	s0,328(sp)
    1a00:	14912223          	sw	s1,324(sp)
    1a04:	15212023          	sw	s2,320(sp)
    1a08:	13312e23          	sw	s3,316(sp)
    1a0c:	13412c23          	sw	s4,312(sp)
    1a10:	13512a23          	sw	s5,308(sp)
    1a14:	00050b13          	mv	s6,a0
    1a18:	00058b93          	mv	s7,a1
    1a1c:	06078063          	beqz	a5,1a7c <storage_scan_tracks+0x98>
    1a20:	0000b537          	lui	a0,0xb
    1a24:	00410593          	addi	a1,sp,4
    1a28:	97050513          	addi	a0,a0,-1680 # a970 <LEDS+0x234>
    1a2c:	00007097          	auipc	ra,0x7
    1a30:	268080e7          	jalr	616(ra) # 8c94 <fl_opendir>
    1a34:	00000493          	li	s1,0
    1a38:	04050863          	beqz	a0,1a88 <storage_scan_tracks+0xa4>
    1a3c:	0000b7b7          	lui	a5,0xb
    1a40:	97478a13          	addi	s4,a5,-1676 # a974 <LEDS+0x238>
    1a44:	0000b7b7          	lui	a5,0xb
    1a48:	01010913          	addi	s2,sp,16
    1a4c:	02e00993          	li	s3,46
    1a50:	97c78a93          	addi	s5,a5,-1668 # a97c <LEDS+0x240>
    1a54:	00090593          	mv	a1,s2
    1a58:	00410513          	addi	a0,sp,4
    1a5c:	00008097          	auipc	ra,0x8
    1a60:	904080e7          	jalr	-1788(ra) # 9360 <fl_readdir>
    1a64:	00051463          	bnez	a0,1a6c <storage_scan_tracks+0x88>
    1a68:	0574ca63          	blt	s1,s7,1abc <storage_scan_tracks+0xd8>
    1a6c:	00410513          	addi	a0,sp,4
    1a70:	00006097          	auipc	ra,0x6
    1a74:	e0c080e7          	jalr	-500(ra) # 787c <fl_closedir>
    1a78:	0140006f          	j	1a8c <storage_scan_tracks+0xa8>
    1a7c:	00000097          	auipc	ra,0x0
    1a80:	ec4080e7          	jalr	-316(ra) # 1940 <storage_mount>
    1a84:	f8051ee3          	bnez	a0,1a20 <storage_scan_tracks+0x3c>
    1a88:	00000493          	li	s1,0
    1a8c:	14c12083          	lw	ra,332(sp)
    1a90:	14812403          	lw	s0,328(sp)
    1a94:	14012903          	lw	s2,320(sp)
    1a98:	13c12983          	lw	s3,316(sp)
    1a9c:	13812a03          	lw	s4,312(sp)
    1aa0:	13412a83          	lw	s5,308(sp)
    1aa4:	13012b03          	lw	s6,304(sp)
    1aa8:	12c12b83          	lw	s7,300(sp)
    1aac:	00048513          	mv	a0,s1
    1ab0:	14412483          	lw	s1,324(sp)
    1ab4:	15010113          	addi	sp,sp,336
    1ab8:	00008067          	ret
    1abc:	11414783          	lbu	a5,276(sp)
    1ac0:	f8079ae3          	bnez	a5,1a54 <storage_scan_tracks+0x70>
    1ac4:	01014783          	lbu	a5,16(sp)
    1ac8:	f93786e3          	beq	a5,s3,1a54 <storage_scan_tracks+0x70>
    1acc:	00090513          	mv	a0,s2
    1ad0:	00005097          	auipc	ra,0x5
    1ad4:	16c080e7          	jalr	364(ra) # 6c3c <strlen>
    1ad8:	00050413          	mv	s0,a0
    1adc:	000a0513          	mv	a0,s4
    1ae0:	00005097          	auipc	ra,0x5
    1ae4:	15c080e7          	jalr	348(ra) # 6c3c <strlen>
    1ae8:	f6a466e3          	bltu	s0,a0,1a54 <storage_scan_tracks+0x70>
    1aec:	40a40533          	sub	a0,s0,a0
    1af0:	000a0593          	mv	a1,s4
    1af4:	00a90533          	add	a0,s2,a0
    1af8:	00000097          	auipc	ra,0x0
    1afc:	de8080e7          	jalr	-536(ra) # 18e0 <str_eq_ci>
    1b00:	f4050ae3          	beqz	a0,1a54 <storage_scan_tracks+0x70>
    1b04:	000a8593          	mv	a1,s5
    1b08:	00090513          	mv	a0,s2
    1b0c:	00000097          	auipc	ra,0x0
    1b10:	dd4080e7          	jalr	-556(ra) # 18e0 <str_eq_ci>
    1b14:	f40510e3          	bnez	a0,1a54 <storage_scan_tracks+0x70>
    1b18:	00349413          	slli	s0,s1,0x3
    1b1c:	00940433          	add	s0,s0,s1
    1b20:	00241413          	slli	s0,s0,0x2
    1b24:	008b0433          	add	s0,s6,s0
    1b28:	01f00613          	li	a2,31
    1b2c:	00090593          	mv	a1,s2
    1b30:	00040513          	mv	a0,s0
    1b34:	00005097          	auipc	ra,0x5
    1b38:	168080e7          	jalr	360(ra) # 6c9c <strncpy>
    1b3c:	11c12783          	lw	a5,284(sp)
    1b40:	00040fa3          	sb	zero,31(s0)
    1b44:	00148493          	addi	s1,s1,1
    1b48:	02f42023          	sw	a5,32(s0)
    1b4c:	f09ff06f          	j	1a54 <storage_scan_tracks+0x70>

00001b50 <storage_stats>:
    1b50:	ec010113          	addi	sp,sp,-320
    1b54:	0000b7b7          	lui	a5,0xb
    1b58:	12812c23          	sw	s0,312(sp)
    1b5c:	fe87a403          	lw	s0,-24(a5) # afe8 <s_mounted>
    1b60:	12912a23          	sw	s1,308(sp)
    1b64:	13212823          	sw	s2,304(sp)
    1b68:	12112e23          	sw	ra,316(sp)
    1b6c:	13312623          	sw	s3,300(sp)
    1b70:	00050913          	mv	s2,a0
    1b74:	00000493          	li	s1,0
    1b78:	02040263          	beqz	s0,1b9c <storage_stats+0x4c>
    1b7c:	0000b537          	lui	a0,0xb
    1b80:	00410593          	addi	a1,sp,4
    1b84:	97050513          	addi	a0,a0,-1680 # a970 <LEDS+0x234>
    1b88:	00007097          	auipc	ra,0x7
    1b8c:	10c080e7          	jalr	268(ra) # 8c94 <fl_opendir>
    1b90:	00000413          	li	s0,0
    1b94:	02e00993          	li	s3,46
    1b98:	04051463          	bnez	a0,1be0 <storage_stats+0x90>
    1b9c:	00090463          	beqz	s2,1ba4 <storage_stats+0x54>
    1ba0:	00992023          	sw	s1,0(s2)
    1ba4:	13c12083          	lw	ra,316(sp)
    1ba8:	00040513          	mv	a0,s0
    1bac:	13812403          	lw	s0,312(sp)
    1bb0:	13412483          	lw	s1,308(sp)
    1bb4:	13012903          	lw	s2,304(sp)
    1bb8:	12c12983          	lw	s3,300(sp)
    1bbc:	14010113          	addi	sp,sp,320
    1bc0:	00008067          	ret
    1bc4:	11414783          	lbu	a5,276(sp)
    1bc8:	00079c63          	bnez	a5,1be0 <storage_stats+0x90>
    1bcc:	01014783          	lbu	a5,16(sp)
    1bd0:	01378863          	beq	a5,s3,1be0 <storage_stats+0x90>
    1bd4:	11c12783          	lw	a5,284(sp)
    1bd8:	00140413          	addi	s0,s0,1
    1bdc:	00f484b3          	add	s1,s1,a5
    1be0:	01010593          	addi	a1,sp,16
    1be4:	00410513          	addi	a0,sp,4
    1be8:	00007097          	auipc	ra,0x7
    1bec:	778080e7          	jalr	1912(ra) # 9360 <fl_readdir>
    1bf0:	fc050ae3          	beqz	a0,1bc4 <storage_stats+0x74>
    1bf4:	00410513          	addi	a0,sp,4
    1bf8:	00006097          	auipc	ra,0x6
    1bfc:	c84080e7          	jalr	-892(ra) # 787c <fl_closedir>
    1c00:	f9dff06f          	j	1b9c <storage_stats+0x4c>

00001c04 <storage_load_cover>:
    1c04:	0000b7b7          	lui	a5,0xb
    1c08:	fe87a783          	lw	a5,-24(a5) # afe8 <s_mounted>
    1c0c:	00079663          	bnez	a5,1c18 <storage_load_cover+0x14>
    1c10:	00000513          	li	a0,0
    1c14:	00008067          	ret
    1c18:	fa010113          	addi	sp,sp,-96
    1c1c:	02f00793          	li	a5,47
    1c20:	00050593          	mv	a1,a0
    1c24:	01f00613          	li	a2,31
    1c28:	01910513          	addi	a0,sp,25
    1c2c:	04112e23          	sw	ra,92(sp)
    1c30:	00f11c23          	sh	a5,24(sp)
    1c34:	05212823          	sw	s2,80(sp)
    1c38:	04812c23          	sw	s0,88(sp)
    1c3c:	04912a23          	sw	s1,84(sp)
    1c40:	05312623          	sw	s3,76(sp)
    1c44:	00005097          	auipc	ra,0x5
    1c48:	058080e7          	jalr	88(ra) # 6c9c <strncpy>
    1c4c:	0000b5b7          	lui	a1,0xb
    1c50:	98458593          	addi	a1,a1,-1660 # a984 <LEDS+0x248>
    1c54:	01810513          	addi	a0,sp,24
    1c58:	02010c23          	sb	zero,56(sp)
    1c5c:	00005097          	auipc	ra,0x5
    1c60:	064080e7          	jalr	100(ra) # 6cc0 <strcat>
    1c64:	0000b5b7          	lui	a1,0xb
    1c68:	98c58593          	addi	a1,a1,-1652 # a98c <LEDS+0x250>
    1c6c:	01810513          	addi	a0,sp,24
    1c70:	00008097          	auipc	ra,0x8
    1c74:	684080e7          	jalr	1668(ra) # a2f4 <fl_fopen>
    1c78:	00050913          	mv	s2,a0
    1c7c:	00000513          	li	a0,0
    1c80:	04090a63          	beqz	s2,1cd4 <storage_load_cover+0xd0>
    1c84:	00005097          	auipc	ra,0x5
    1c88:	2a4080e7          	jalr	676(ra) # 6f28 <display_framebuffer>
    1c8c:	0000b437          	lui	s0,0xb
    1c90:	00050993          	mv	s3,a0
    1c94:	00000793          	li	a5,0
    1c98:	08440413          	addi	s0,s0,132 # b084 <s_io_buf>
    1c9c:	000044b7          	lui	s1,0x4
    1ca0:	00090693          	mv	a3,s2
    1ca4:	20000613          	li	a2,512
    1ca8:	00100593          	li	a1,1
    1cac:	00040513          	mv	a0,s0
    1cb0:	00f12623          	sw	a5,12(sp)
    1cb4:	00008097          	auipc	ra,0x8
    1cb8:	03c080e7          	jalr	60(ra) # 9cf0 <fl_fread>
    1cbc:	00c12783          	lw	a5,12(sp)
    1cc0:	02a04863          	bgtz	a0,1cf0 <storage_load_cover+0xec>
    1cc4:	00090513          	mv	a0,s2
    1cc8:	00008097          	auipc	ra,0x8
    1ccc:	f4c080e7          	jalr	-180(ra) # 9c14 <fl_fclose>
    1cd0:	00100513          	li	a0,1
    1cd4:	05c12083          	lw	ra,92(sp)
    1cd8:	05812403          	lw	s0,88(sp)
    1cdc:	05412483          	lw	s1,84(sp)
    1ce0:	05012903          	lw	s2,80(sp)
    1ce4:	04c12983          	lw	s3,76(sp)
    1ce8:	06010113          	addi	sp,sp,96
    1cec:	00008067          	ret
    1cf0:	00040713          	mv	a4,s0
    1cf4:	00f50533          	add	a0,a0,a5
    1cf8:	00074603          	lbu	a2,0(a4)
    1cfc:	00f986b3          	add	a3,s3,a5
    1d00:	00178793          	addi	a5,a5,1
    1d04:	00c68023          	sb	a2,0(a3)
    1d08:	00a79863          	bne	a5,a0,1d18 <storage_load_cover+0x114>
    1d0c:	00050793          	mv	a5,a0
    1d10:	f89548e3          	blt	a0,s1,1ca0 <storage_load_cover+0x9c>
    1d14:	fb1ff06f          	j	1cc4 <storage_load_cover+0xc0>
    1d18:	00170713          	addi	a4,a4,1
    1d1c:	fc979ee3          	bne	a5,s1,1cf8 <storage_load_cover+0xf4>
    1d20:	fedff06f          	j	1d0c <storage_load_cover+0x108>

00001d24 <storage_init_defaults>:
    1d24:	554c67b7          	lui	a5,0x554c6
    1d28:	83178793          	addi	a5,a5,-1999 # 554c5831 <__stacktop+0x554b5831>
    1d2c:	00f52023          	sw	a5,0(a0)
    1d30:	00800793          	li	a5,8
    1d34:	00052223          	sw	zero,4(a0)
    1d38:	00052423          	sw	zero,8(a0)
    1d3c:	00052623          	sw	zero,12(a0)
    1d40:	00f52823          	sw	a5,16(a0)
    1d44:	00052a23          	sw	zero,20(a0)
    1d48:	00008067          	ret

00001d4c <storage_load_config>:
    1d4c:	0000b7b7          	lui	a5,0xb
    1d50:	fe87a783          	lw	a5,-24(a5) # afe8 <s_mounted>
    1d54:	fe010113          	addi	sp,sp,-32
    1d58:	00112e23          	sw	ra,28(sp)
    1d5c:	00812c23          	sw	s0,24(sp)
    1d60:	00912a23          	sw	s1,20(sp)
    1d64:	01212823          	sw	s2,16(sp)
    1d68:	01312623          	sw	s3,12(sp)
    1d6c:	01412423          	sw	s4,8(sp)
    1d70:	01512223          	sw	s5,4(sp)
    1d74:	01612023          	sw	s6,0(sp)
    1d78:	16078063          	beqz	a5,1ed8 <storage_load_config+0x18c>
    1d7c:	00050493          	mv	s1,a0
    1d80:	0000b5b7          	lui	a1,0xb
    1d84:	0000b537          	lui	a0,0xb
    1d88:	98c58593          	addi	a1,a1,-1652 # a98c <LEDS+0x250>
    1d8c:	99050513          	addi	a0,a0,-1648 # a990 <LEDS+0x254>
    1d90:	00008097          	auipc	ra,0x8
    1d94:	564080e7          	jalr	1380(ra) # a2f4 <fl_fopen>
    1d98:	00050993          	mv	s3,a0
    1d9c:	12050e63          	beqz	a0,1ed8 <storage_load_config+0x18c>
    1da0:	0000b437          	lui	s0,0xb
    1da4:	00050693          	mv	a3,a0
    1da8:	1ff00613          	li	a2,511
    1dac:	00100593          	li	a1,1
    1db0:	08440513          	addi	a0,s0,132 # b084 <s_io_buf>
    1db4:	00008097          	auipc	ra,0x8
    1db8:	f3c080e7          	jalr	-196(ra) # 9cf0 <fl_fread>
    1dbc:	00050913          	mv	s2,a0
    1dc0:	00098513          	mv	a0,s3
    1dc4:	00008097          	auipc	ra,0x8
    1dc8:	e50080e7          	jalr	-432(ra) # 9c14 <fl_fclose>
    1dcc:	11205663          	blez	s2,1ed8 <storage_load_config+0x18c>
    1dd0:	0000b7b7          	lui	a5,0xb
    1dd4:	08440413          	addi	s0,s0,132
    1dd8:	01240933          	add	s2,s0,s2
    1ddc:	008009b7          	lui	s3,0x800
    1de0:	99c78a93          	addi	s5,a5,-1636 # a99c <LEDS+0x260>
    1de4:	0000b7b7          	lui	a5,0xb
    1de8:	00090023          	sb	zero,0(s2)
    1dec:	01700a13          	li	s4,23
    1df0:	00000913          	li	s2,0
    1df4:	01398993          	addi	s3,s3,19 # 800013 <__stacktop+0x7f0013>
    1df8:	9a478b13          	addi	s6,a5,-1628 # a9a4 <LEDS+0x268>
    1dfc:	00044783          	lbu	a5,0(s0)
    1e00:	00079663          	bnez	a5,1e0c <storage_load_config+0xc0>
    1e04:	0740006f          	j	1e78 <storage_load_config+0x12c>
    1e08:	00140413          	addi	s0,s0,1
    1e0c:	00044703          	lbu	a4,0(s0)
    1e10:	ff770793          	addi	a5,a4,-9
    1e14:	0ff7f793          	zext.b	a5,a5
    1e18:	04fa6e63          	bltu	s4,a5,1e74 <storage_load_config+0x128>
    1e1c:	00f9d7b3          	srl	a5,s3,a5
    1e20:	0017f793          	andi	a5,a5,1
    1e24:	fe0792e3          	bnez	a5,1e08 <storage_load_config+0xbc>
    1e28:	00400613          	li	a2,4
    1e2c:	000a8593          	mv	a1,s5
    1e30:	00040513          	mv	a0,s0
    1e34:	00005097          	auipc	ra,0x5
    1e38:	e28080e7          	jalr	-472(ra) # 6c5c <strncmp>
    1e3c:	06051463          	bnez	a0,1ea4 <storage_load_config+0x158>
    1e40:	00444783          	lbu	a5,4(s0)
    1e44:	00800713          	li	a4,8
    1e48:	fd078793          	addi	a5,a5,-48
    1e4c:	0ff7f693          	zext.b	a3,a5
    1e50:	04d76a63          	bltu	a4,a3,1ea4 <storage_load_config+0x158>
    1e54:	00f4a823          	sw	a5,16(s1) # 4010 <run_game_dvd+0x150>
    1e58:	00100913          	li	s2,1
    1e5c:	00044783          	lbu	a5,0(s0)
    1e60:	f8078ee3          	beqz	a5,1dfc <storage_load_config+0xb0>
    1e64:	ff678793          	addi	a5,a5,-10
    1e68:	f8078ae3          	beqz	a5,1dfc <storage_load_config+0xb0>
    1e6c:	00140413          	addi	s0,s0,1
    1e70:	fedff06f          	j	1e5c <storage_load_config+0x110>
    1e74:	fa071ae3          	bnez	a4,1e28 <storage_load_config+0xdc>
    1e78:	01c12083          	lw	ra,28(sp)
    1e7c:	01812403          	lw	s0,24(sp)
    1e80:	01412483          	lw	s1,20(sp)
    1e84:	00c12983          	lw	s3,12(sp)
    1e88:	00812a03          	lw	s4,8(sp)
    1e8c:	00412a83          	lw	s5,4(sp)
    1e90:	00012b03          	lw	s6,0(sp)
    1e94:	00090513          	mv	a0,s2
    1e98:	01012903          	lw	s2,16(sp)
    1e9c:	02010113          	addi	sp,sp,32
    1ea0:	00008067          	ret
    1ea4:	00500613          	li	a2,5
    1ea8:	000b0593          	mv	a1,s6
    1eac:	00040513          	mv	a0,s0
    1eb0:	00005097          	auipc	ra,0x5
    1eb4:	dac080e7          	jalr	-596(ra) # 6c5c <strncmp>
    1eb8:	fa0512e3          	bnez	a0,1e5c <storage_load_config+0x110>
    1ebc:	00544783          	lbu	a5,5(s0)
    1ec0:	00100713          	li	a4,1
    1ec4:	fd078793          	addi	a5,a5,-48
    1ec8:	0ff7f693          	zext.b	a3,a5
    1ecc:	f8d768e3          	bltu	a4,a3,1e5c <storage_load_config+0x110>
    1ed0:	00f4aa23          	sw	a5,20(s1)
    1ed4:	f85ff06f          	j	1e58 <storage_load_config+0x10c>
    1ed8:	00000913          	li	s2,0
    1edc:	f9dff06f          	j	1e78 <storage_load_config+0x12c>

00001ee0 <storage_write_save>:
    1ee0:	00000513          	li	a0,0
    1ee4:	00008067          	ret

00001ee8 <draw_vu_meter>:
    1ee8:	00451793          	slli	a5,a0,0x4
    1eec:	ff010113          	addi	sp,sp,-16
    1ef0:	40a787b3          	sub	a5,a5,a0
    1ef4:	00004737          	lui	a4,0x4
    1ef8:	00912223          	sw	s1,4(sp)
    1efc:	00112623          	sw	ra,12(sp)
    1f00:	00812423          	sw	s0,8(sp)
    1f04:	00379793          	slli	a5,a5,0x3
    1f08:	c7f70713          	addi	a4,a4,-897 # 3c7f <run_hw_lab+0x4fb>
    1f0c:	00050493          	mv	s1,a0
    1f10:	06f74e63          	blt	a4,a5,1f8c <draw_vu_meter+0xa4>
    1f14:	41f7d413          	srai	s0,a5,0x1f
    1f18:	07f47413          	andi	s0,s0,127
    1f1c:	00f40433          	add	s0,s0,a5
    1f20:	07f00713          	li	a4,127
    1f24:	40745413          	srai	s0,s0,0x7
    1f28:	06f74463          	blt	a4,a5,1f90 <draw_vu_meter+0xa8>
    1f2c:	07800613          	li	a2,120
    1f30:	02500713          	li	a4,37
    1f34:	00500693          	li	a3,5
    1f38:	40860633          	sub	a2,a2,s0
    1f3c:	06500593          	li	a1,101
    1f40:	00440513          	addi	a0,s0,4
    1f44:	fffff097          	auipc	ra,0xfffff
    1f48:	f0c080e7          	jalr	-244(ra) # e50 <gfx_rect>
    1f4c:	00848513          	addi	a0,s1,8
    1f50:	40455513          	srai	a0,a0,0x4
    1f54:	00800793          	li	a5,8
    1f58:	0ca7c263          	blt	a5,a0,201c <draw_vu_meter+0x134>
    1f5c:	00050863          	beqz	a0,1f6c <draw_vu_meter+0x84>
    1f60:	00100793          	li	a5,1
    1f64:	00a79533          	sll	a0,a5,a0
    1f68:	fff50513          	addi	a0,a0,-1
    1f6c:	0000a7b7          	lui	a5,0xa
    1f70:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    1f74:	00c12083          	lw	ra,12(sp)
    1f78:	00812403          	lw	s0,8(sp)
    1f7c:	00a7a023          	sw	a0,0(a5)
    1f80:	00412483          	lw	s1,4(sp)
    1f84:	01010113          	addi	sp,sp,16
    1f88:	00008067          	ret
    1f8c:	07800413          	li	s0,120
    1f90:	04800793          	li	a5,72
    1f94:	00040613          	mv	a2,s0
    1f98:	0087d463          	bge	a5,s0,1fa0 <draw_vu_meter+0xb8>
    1f9c:	00078613          	mv	a2,a5
    1fa0:	01c00713          	li	a4,28
    1fa4:	00500693          	li	a3,5
    1fa8:	06500593          	li	a1,101
    1fac:	00400513          	li	a0,4
    1fb0:	fffff097          	auipc	ra,0xfffff
    1fb4:	ea0080e7          	jalr	-352(ra) # e50 <gfx_rect>
    1fb8:	04800793          	li	a5,72
    1fbc:	f687d8e3          	bge	a5,s0,1f2c <draw_vu_meter+0x44>
    1fc0:	06600793          	li	a5,102
    1fc4:	00040613          	mv	a2,s0
    1fc8:	0087d463          	bge	a5,s0,1fd0 <draw_vu_meter+0xe8>
    1fcc:	00078613          	mv	a2,a5
    1fd0:	0fc00713          	li	a4,252
    1fd4:	00500693          	li	a3,5
    1fd8:	fb860613          	addi	a2,a2,-72
    1fdc:	06500593          	li	a1,101
    1fe0:	04c00513          	li	a0,76
    1fe4:	fffff097          	auipc	ra,0xfffff
    1fe8:	e6c080e7          	jalr	-404(ra) # e50 <gfx_rect>
    1fec:	06600793          	li	a5,102
    1ff0:	f287dee3          	bge	a5,s0,1f2c <draw_vu_meter+0x44>
    1ff4:	0e000713          	li	a4,224
    1ff8:	00500693          	li	a3,5
    1ffc:	f9a40613          	addi	a2,s0,-102
    2000:	06500593          	li	a1,101
    2004:	06a00513          	li	a0,106
    2008:	fffff097          	auipc	ra,0xfffff
    200c:	e48080e7          	jalr	-440(ra) # e50 <gfx_rect>
    2010:	07800793          	li	a5,120
    2014:	f0f41ce3          	bne	s0,a5,1f2c <draw_vu_meter+0x44>
    2018:	f35ff06f          	j	1f4c <draw_vu_meter+0x64>
    201c:	00078513          	mv	a0,a5
    2020:	f41ff06f          	j	1f60 <draw_vu_meter+0x78>

00002024 <format_short_name>:
    2024:	fe010113          	addi	sp,sp,-32
    2028:	00812c23          	sw	s0,24(sp)
    202c:	00b12623          	sw	a1,12(sp)
    2030:	00c12423          	sw	a2,8(sp)
    2034:	00112e23          	sw	ra,28(sp)
    2038:	00050413          	mv	s0,a0
    203c:	00005097          	auipc	ra,0x5
    2040:	c00080e7          	jalr	-1024(ra) # 6c3c <strlen>
    2044:	00400793          	li	a5,4
    2048:	00812603          	lw	a2,8(sp)
    204c:	00c12583          	lw	a1,12(sp)
    2050:	00a7dc63          	bge	a5,a0,2068 <format_short_name+0x44>
    2054:	00a407b3          	add	a5,s0,a0
    2058:	ffc7c703          	lbu	a4,-4(a5)
    205c:	02e00793          	li	a5,46
    2060:	00f71463          	bne	a4,a5,2068 <format_short_name+0x44>
    2064:	ffc50513          	addi	a0,a0,-4
    2068:	00a65463          	bge	a2,a0,2070 <format_short_name+0x4c>
    206c:	00060513          	mv	a0,a2
    2070:	00000793          	li	a5,0
    2074:	00a7ce63          	blt	a5,a0,2090 <format_short_name+0x6c>
    2078:	00a585b3          	add	a1,a1,a0
    207c:	00058023          	sb	zero,0(a1)
    2080:	01c12083          	lw	ra,28(sp)
    2084:	01812403          	lw	s0,24(sp)
    2088:	02010113          	addi	sp,sp,32
    208c:	00008067          	ret
    2090:	00f40733          	add	a4,s0,a5
    2094:	00074683          	lbu	a3,0(a4)
    2098:	00f58733          	add	a4,a1,a5
    209c:	00178793          	addi	a5,a5,1
    20a0:	00d70023          	sb	a3,0(a4)
    20a4:	fd1ff06f          	j	2074 <format_short_name+0x50>

000020a8 <draw_progress>:
    20a8:	fd010113          	addi	sp,sp,-48
    20ac:	02912223          	sw	s1,36(sp)
    20b0:	03212023          	sw	s2,32(sp)
    20b4:	02112623          	sw	ra,44(sp)
    20b8:	02812423          	sw	s0,40(sp)
    20bc:	01312e23          	sw	s3,28(sp)
    20c0:	01412c23          	sw	s4,24(sp)
    20c4:	01512a23          	sw	s5,20(sp)
    20c8:	01612823          	sw	s6,16(sp)
    20cc:	00050493          	mv	s1,a0
    20d0:	00058913          	mv	s2,a1
    20d4:	00000713          	li	a4,0
    20d8:	02058463          	beqz	a1,2100 <draw_progress+0x58>
    20dc:	0085d593          	srli	a1,a1,0x8
    20e0:	02058063          	beqz	a1,2100 <draw_progress+0x58>
    20e4:	00855793          	srli	a5,a0,0x8
    20e8:	00479513          	slli	a0,a5,0x4
    20ec:	40f50533          	sub	a0,a0,a5
    20f0:	00351513          	slli	a0,a0,0x3
    20f4:	00005097          	auipc	ra,0x5
    20f8:	a5c080e7          	jalr	-1444(ra) # 6b50 <__udivsi3>
    20fc:	00050713          	mv	a4,a0
    2100:	07800793          	li	a5,120
    2104:	00078613          	mv	a2,a5
    2108:	02500893          	li	a7,37
    210c:	01f00813          	li	a6,31
    2110:	00500693          	li	a3,5
    2114:	06d00593          	li	a1,109
    2118:	00400513          	li	a0,4
    211c:	fffff097          	auipc	ra,0xfffff
    2120:	eb8080e7          	jalr	-328(ra) # fd4 <gfx_bar>
    2124:	000025b7          	lui	a1,0x2
    2128:	f4058593          	addi	a1,a1,-192 # 1f40 <draw_vu_meter+0x58>
    212c:	00048513          	mv	a0,s1
    2130:	00005097          	auipc	ra,0x5
    2134:	a20080e7          	jalr	-1504(ra) # 6b50 <__udivsi3>
    2138:	000025b7          	lui	a1,0x2
    213c:	00050993          	mv	s3,a0
    2140:	f4058593          	addi	a1,a1,-192 # 1f40 <draw_vu_meter+0x58>
    2144:	00090513          	mv	a0,s2
    2148:	00005097          	auipc	ra,0x5
    214c:	a08080e7          	jalr	-1528(ra) # 6b50 <__udivsi3>
    2150:	00050a13          	mv	s4,a0
    2154:	03c00593          	li	a1,60
    2158:	00098513          	mv	a0,s3
    215c:	00005097          	auipc	ra,0x5
    2160:	a70080e7          	jalr	-1424(ra) # 6bcc <__modsi3>
    2164:	00050a93          	mv	s5,a0
    2168:	03c00593          	li	a1,60
    216c:	000a0513          	mv	a0,s4
    2170:	00005097          	auipc	ra,0x5
    2174:	a5c080e7          	jalr	-1444(ra) # 6bcc <__modsi3>
    2178:	02dc77b7          	lui	a5,0x2dc7
    217c:	bff78793          	addi	a5,a5,-1025 # 2dc6bff <__stacktop+0x2db6bff>
    2180:	00050b13          	mv	s6,a0
    2184:	06300413          	li	s0,99
    2188:	0097ec63          	bltu	a5,s1,21a0 <draw_progress+0xf8>
    218c:	03c00593          	li	a1,60
    2190:	00098513          	mv	a0,s3
    2194:	00005097          	auipc	ra,0x5
    2198:	9b4080e7          	jalr	-1612(ra) # 6b48 <__divsi3>
    219c:	00050413          	mv	s0,a0
    21a0:	02dc77b7          	lui	a5,0x2dc7
    21a4:	bff78793          	addi	a5,a5,-1025 # 2dc6bff <__stacktop+0x2db6bff>
    21a8:	06300493          	li	s1,99
    21ac:	0127ec63          	bltu	a5,s2,21c4 <draw_progress+0x11c>
    21b0:	03c00593          	li	a1,60
    21b4:	000a0513          	mv	a0,s4
    21b8:	00005097          	auipc	ra,0x5
    21bc:	990080e7          	jalr	-1648(ra) # 6b48 <__divsi3>
    21c0:	00050493          	mv	s1,a0
    21c4:	00000713          	li	a4,0
    21c8:	00900693          	li	a3,9
    21cc:	04400613          	li	a2,68
    21d0:	07500593          	li	a1,117
    21d4:	00300513          	li	a0,3
    21d8:	fffff097          	auipc	ra,0xfffff
    21dc:	c78080e7          	jalr	-904(ra) # e50 <gfx_rect>
    21e0:	07600593          	li	a1,118
    21e4:	00300513          	li	a0,3
    21e8:	00005097          	auipc	ra,0x5
    21ec:	d4c080e7          	jalr	-692(ra) # 6f34 <display_set_cursor>
    21f0:	00000593          	li	a1,0
    21f4:	01f00513          	li	a0,31
    21f8:	00005097          	auipc	ra,0x5
    21fc:	d50080e7          	jalr	-688(ra) # 6f48 <display_set_front_back_color>
    2200:	00a00593          	li	a1,10
    2204:	000b0513          	mv	a0,s6
    2208:	00005097          	auipc	ra,0x5
    220c:	9c4080e7          	jalr	-1596(ra) # 6bcc <__modsi3>
    2210:	00a12623          	sw	a0,12(sp)
    2214:	00a00593          	li	a1,10
    2218:	000b0513          	mv	a0,s6
    221c:	00005097          	auipc	ra,0x5
    2220:	92c080e7          	jalr	-1748(ra) # 6b48 <__divsi3>
    2224:	00a12423          	sw	a0,8(sp)
    2228:	00a00593          	li	a1,10
    222c:	000a8513          	mv	a0,s5
    2230:	00005097          	auipc	ra,0x5
    2234:	99c080e7          	jalr	-1636(ra) # 6bcc <__modsi3>
    2238:	00a12223          	sw	a0,4(sp)
    223c:	00a00593          	li	a1,10
    2240:	000a8513          	mv	a0,s5
    2244:	00005097          	auipc	ra,0x5
    2248:	904080e7          	jalr	-1788(ra) # 6b48 <__divsi3>
    224c:	00040593          	mv	a1,s0
    2250:	02812403          	lw	s0,40(sp)
    2254:	00c12803          	lw	a6,12(sp)
    2258:	00812783          	lw	a5,8(sp)
    225c:	00412683          	lw	a3,4(sp)
    2260:	02c12083          	lw	ra,44(sp)
    2264:	02012903          	lw	s2,32(sp)
    2268:	01c12983          	lw	s3,28(sp)
    226c:	01812a03          	lw	s4,24(sp)
    2270:	01412a83          	lw	s5,20(sp)
    2274:	01012b03          	lw	s6,16(sp)
    2278:	00048713          	mv	a4,s1
    227c:	02412483          	lw	s1,36(sp)
    2280:	00050613          	mv	a2,a0
    2284:	0000b537          	lui	a0,0xb
    2288:	9ac50513          	addi	a0,a0,-1620 # a9ac <LEDS+0x270>
    228c:	03010113          	addi	sp,sp,48
    2290:	00005317          	auipc	t1,0x5
    2294:	f7c30067          	jr	-132(t1) # 720c <printf>

00002298 <draw_player_status>:
    2298:	ff010113          	addi	sp,sp,-16
    229c:	00000713          	li	a4,0
    22a0:	00900693          	li	a3,9
    22a4:	00812423          	sw	s0,8(sp)
    22a8:	00912223          	sw	s1,4(sp)
    22ac:	01212023          	sw	s2,0(sp)
    22b0:	00050413          	mv	s0,a0
    22b4:	00058913          	mv	s2,a1
    22b8:	04200513          	li	a0,66
    22bc:	05a00593          	li	a1,90
    22c0:	00060493          	mv	s1,a2
    22c4:	03e00613          	li	a2,62
    22c8:	00112623          	sw	ra,12(sp)
    22cc:	fffff097          	auipc	ra,0xfffff
    22d0:	b84080e7          	jalr	-1148(ra) # e50 <gfx_rect>
    22d4:	05b00593          	li	a1,91
    22d8:	04300513          	li	a0,67
    22dc:	00005097          	auipc	ra,0x5
    22e0:	c58080e7          	jalr	-936(ra) # 6f34 <display_set_cursor>
    22e4:	00000593          	li	a1,0
    22e8:	0fc00513          	li	a0,252
    22ec:	00005097          	auipc	ra,0x5
    22f0:	c5c080e7          	jalr	-932(ra) # 6f48 <display_set_front_back_color>
    22f4:	0000b537          	lui	a0,0xb
    22f8:	00040593          	mv	a1,s0
    22fc:	9d050513          	addi	a0,a0,-1584 # a9d0 <LEDS+0x294>
    2300:	00005097          	auipc	ra,0x5
    2304:	f0c080e7          	jalr	-244(ra) # 720c <printf>
    2308:	05b00593          	li	a1,91
    230c:	05100513          	li	a0,81
    2310:	00005097          	auipc	ra,0x5
    2314:	c24080e7          	jalr	-988(ra) # 6f34 <display_set_cursor>
    2318:	00000593          	li	a1,0
    231c:	01f00513          	li	a0,31
    2320:	00005097          	auipc	ra,0x5
    2324:	c28080e7          	jalr	-984(ra) # 6f48 <display_set_front_back_color>
    2328:	fffff097          	auipc	ra,0xfffff
    232c:	1dc080e7          	jalr	476(ra) # 1504 <hw_dsp_get_dac>
    2330:	0a050863          	beqz	a0,23e0 <draw_player_status+0x148>
    2334:	00100793          	li	a5,1
    2338:	0af50a63          	beq	a0,a5,23ec <draw_player_status+0x154>
    233c:	0000b5b7          	lui	a1,0xb
    2340:	9c058593          	addi	a1,a1,-1600 # a9c0 <LEDS+0x284>
    2344:	0000a437          	lui	s0,0xa
    2348:	75040513          	addi	a0,s0,1872 # a750 <LEDS+0x14>
    234c:	00005097          	auipc	ra,0x5
    2350:	ec0080e7          	jalr	-320(ra) # 720c <printf>
    2354:	05b00593          	li	a1,91
    2358:	06000513          	li	a0,96
    235c:	00005097          	auipc	ra,0x5
    2360:	bd8080e7          	jalr	-1064(ra) # 6f34 <display_set_cursor>
    2364:	00000593          	li	a1,0
    2368:	08090863          	beqz	s2,23f8 <draw_player_status+0x160>
    236c:	0f000513          	li	a0,240
    2370:	00005097          	auipc	ra,0x5
    2374:	bd8080e7          	jalr	-1064(ra) # 6f48 <display_set_front_back_color>
    2378:	0000b537          	lui	a0,0xb
    237c:	9d450513          	addi	a0,a0,-1580 # a9d4 <LEDS+0x298>
    2380:	00005097          	auipc	ra,0x5
    2384:	e8c080e7          	jalr	-372(ra) # 720c <printf>
    2388:	05b00593          	li	a1,91
    238c:	07000513          	li	a0,112
    2390:	00005097          	auipc	ra,0x5
    2394:	ba4080e7          	jalr	-1116(ra) # 6f34 <display_set_cursor>
    2398:	0014b513          	seqz	a0,s1
    239c:	40a00533          	neg	a0,a0
    23a0:	f2b57513          	andi	a0,a0,-213
    23a4:	00000593          	li	a1,0
    23a8:	0e350513          	addi	a0,a0,227
    23ac:	00005097          	auipc	ra,0x5
    23b0:	b9c080e7          	jalr	-1124(ra) # 6f48 <display_set_front_back_color>
    23b4:	04048e63          	beqz	s1,2410 <draw_player_status+0x178>
    23b8:	0000b5b7          	lui	a1,0xb
    23bc:	9c858593          	addi	a1,a1,-1592 # a9c8 <LEDS+0x28c>
    23c0:	75040513          	addi	a0,s0,1872
    23c4:	00812403          	lw	s0,8(sp)
    23c8:	00c12083          	lw	ra,12(sp)
    23cc:	00412483          	lw	s1,4(sp)
    23d0:	00012903          	lw	s2,0(sp)
    23d4:	01010113          	addi	sp,sp,16
    23d8:	00005317          	auipc	t1,0x5
    23dc:	e3430067          	jr	-460(t1) # 720c <printf>
    23e0:	0000b5b7          	lui	a1,0xb
    23e4:	9bc58593          	addi	a1,a1,-1604 # a9bc <LEDS+0x280>
    23e8:	f5dff06f          	j	2344 <draw_player_status+0xac>
    23ec:	0000b5b7          	lui	a1,0xb
    23f0:	9c458593          	addi	a1,a1,-1596 # a9c4 <LEDS+0x288>
    23f4:	f51ff06f          	j	2344 <draw_player_status+0xac>
    23f8:	01c00513          	li	a0,28
    23fc:	00005097          	auipc	ra,0x5
    2400:	b4c080e7          	jalr	-1204(ra) # 6f48 <display_set_front_back_color>
    2404:	0000b537          	lui	a0,0xb
    2408:	9d850513          	addi	a0,a0,-1576 # a9d8 <LEDS+0x29c>
    240c:	f75ff06f          	j	2380 <draw_player_status+0xe8>
    2410:	0000b5b7          	lui	a1,0xb
    2414:	9cc58593          	addi	a1,a1,-1588 # a9cc <LEDS+0x290>
    2418:	fa9ff06f          	j	23c0 <draw_player_status+0x128>

0000241c <draw_browser>:
    241c:	f9010113          	addi	sp,sp,-112
    2420:	05812423          	sw	s8,72(sp)
    2424:	00050c13          	mv	s8,a0
    2428:	00000513          	li	a0,0
    242c:	06112623          	sw	ra,108(sp)
    2430:	06812423          	sw	s0,104(sp)
    2434:	05312e23          	sw	s3,92(sp)
    2438:	05412c23          	sw	s4,88(sp)
    243c:	00058993          	mv	s3,a1
    2440:	00068a13          	mv	s4,a3
    2444:	00060413          	mv	s0,a2
    2448:	06912223          	sw	s1,100(sp)
    244c:	07212023          	sw	s2,96(sp)
    2450:	05512a23          	sw	s5,84(sp)
    2454:	05612823          	sw	s6,80(sp)
    2458:	05712623          	sw	s7,76(sp)
    245c:	05912223          	sw	s9,68(sp)
    2460:	05a12023          	sw	s10,64(sp)
    2464:	03b12e23          	sw	s11,60(sp)
    2468:	fffff097          	auipc	ra,0xfffff
    246c:	848080e7          	jalr	-1976(ra) # cb0 <gfx_clear>
    2470:	00e00713          	li	a4,14
    2474:	01000693          	li	a3,16
    2478:	08000613          	li	a2,128
    247c:	00000593          	li	a1,0
    2480:	00000513          	li	a0,0
    2484:	fffff097          	auipc	ra,0xfffff
    2488:	9cc080e7          	jalr	-1588(ra) # e50 <gfx_rect>
    248c:	00400593          	li	a1,4
    2490:	00058513          	mv	a0,a1
    2494:	00005097          	auipc	ra,0x5
    2498:	aa0080e7          	jalr	-1376(ra) # 6f34 <display_set_cursor>
    249c:	00e00593          	li	a1,14
    24a0:	0ff00513          	li	a0,255
    24a4:	00005097          	auipc	ra,0x5
    24a8:	aa4080e7          	jalr	-1372(ra) # 6f48 <display_set_front_back_color>
    24ac:	0000b537          	lui	a0,0xb
    24b0:	000c0593          	mv	a1,s8
    24b4:	9e450513          	addi	a0,a0,-1564 # a9e4 <LEDS+0x2a8>
    24b8:	00005097          	auipc	ra,0x5
    24bc:	d54080e7          	jalr	-684(ra) # 720c <printf>
    24c0:	00400593          	li	a1,4
    24c4:	05600513          	li	a0,86
    24c8:	00005097          	auipc	ra,0x5
    24cc:	a6c080e7          	jalr	-1428(ra) # 6f34 <display_set_cursor>
    24d0:	00e00593          	li	a1,14
    24d4:	0fc00513          	li	a0,252
    24d8:	00005097          	auipc	ra,0x5
    24dc:	a70080e7          	jalr	-1424(ra) # 6f48 <display_set_front_back_color>
    24e0:	014a2783          	lw	a5,20(s4)
    24e4:	24078863          	beqz	a5,2734 <draw_browser+0x318>
    24e8:	0000b5b7          	lui	a1,0xb
    24ec:	9dc58593          	addi	a1,a1,-1572 # a9dc <LEDS+0x2a0>
    24f0:	0000b537          	lui	a0,0xb
    24f4:	9f050513          	addi	a0,a0,-1552 # a9f0 <LEDS+0x2b4>
    24f8:	00005097          	auipc	ra,0x5
    24fc:	d14080e7          	jalr	-748(ra) # 720c <printf>
    2500:	00341493          	slli	s1,s0,0x3
    2504:	008484b3          	add	s1,s1,s0
    2508:	0000b7b7          	lui	a5,0xb
    250c:	48478793          	addi	a5,a5,1156 # b484 <s_tracks>
    2510:	00249493          	slli	s1,s1,0x2
    2514:	00f484b3          	add	s1,s1,a5
    2518:	0000b7b7          	lui	a5,0xb
    251c:	01600913          	li	s2,22
    2520:	9b478d13          	addi	s10,a5,-1612 # a9b4 <LEDS+0x278>
    2524:	15845463          	bge	s0,s8,266c <draw_browser+0x250>
    2528:	ffe90593          	addi	a1,s2,-2
    252c:	20899a63          	bne	s3,s0,2740 <draw_browser+0x324>
    2530:	01f00b13          	li	s6,31
    2534:	00000a93          	li	s5,0
    2538:	000b0713          	mv	a4,s6
    253c:	00c00693          	li	a3,12
    2540:	07c00613          	li	a2,124
    2544:	00200513          	li	a0,2
    2548:	00b12623          	sw	a1,12(sp)
    254c:	fffff097          	auipc	ra,0xfffff
    2550:	904080e7          	jalr	-1788(ra) # e50 <gfx_rect>
    2554:	00c12583          	lw	a1,12(sp)
    2558:	00899e63          	bne	s3,s0,2574 <draw_browser+0x158>
    255c:	0ff00713          	li	a4,255
    2560:	00c00693          	li	a3,12
    2564:	07c00613          	li	a2,124
    2568:	00200513          	li	a0,2
    256c:	fffff097          	auipc	ra,0xfffff
    2570:	994080e7          	jalr	-1644(ra) # f00 <gfx_box>
    2574:	00f00613          	li	a2,15
    2578:	01c10593          	addi	a1,sp,28
    257c:	00048513          	mv	a0,s1
    2580:	00000097          	auipc	ra,0x0
    2584:	aa4080e7          	jalr	-1372(ra) # 2024 <format_short_name>
    2588:	000a8613          	mv	a2,s5
    258c:	01c10713          	addi	a4,sp,28
    2590:	000b0693          	mv	a3,s6
    2594:	00090593          	mv	a1,s2
    2598:	00500513          	li	a0,5
    259c:	fffff097          	auipc	ra,0xfffff
    25a0:	b80080e7          	jalr	-1152(ra) # 111c <gfx_text>
    25a4:	0204ab83          	lw	s7,32(s1)
    25a8:	000025b7          	lui	a1,0x2
    25ac:	f4058593          	addi	a1,a1,-192 # 1f40 <draw_vu_meter+0x58>
    25b0:	000b8513          	mv	a0,s7
    25b4:	00004097          	auipc	ra,0x4
    25b8:	59c080e7          	jalr	1436(ra) # 6b50 <__udivsi3>
    25bc:	03c00593          	li	a1,60
    25c0:	00050d93          	mv	s11,a0
    25c4:	00004097          	auipc	ra,0x4
    25c8:	608080e7          	jalr	1544(ra) # 6bcc <__modsi3>
    25cc:	02dc77b7          	lui	a5,0x2dc7
    25d0:	bff78793          	addi	a5,a5,-1025 # 2dc6bff <__stacktop+0x2db6bff>
    25d4:	00050c93          	mv	s9,a0
    25d8:	06300a93          	li	s5,99
    25dc:	0177ec63          	bltu	a5,s7,25f4 <draw_browser+0x1d8>
    25e0:	03c00593          	li	a1,60
    25e4:	000d8513          	mv	a0,s11
    25e8:	00004097          	auipc	ra,0x4
    25ec:	560080e7          	jalr	1376(ra) # 6b48 <__divsi3>
    25f0:	00050a93          	mv	s5,a0
    25f4:	06000513          	li	a0,96
    25f8:	00090593          	mv	a1,s2
    25fc:	00005097          	auipc	ra,0x5
    2600:	938080e7          	jalr	-1736(ra) # 6f34 <display_set_cursor>
    2604:	0fc00513          	li	a0,252
    2608:	00899463          	bne	s3,s0,2610 <draw_browser+0x1f4>
    260c:	00100513          	li	a0,1
    2610:	000b0593          	mv	a1,s6
    2614:	00005097          	auipc	ra,0x5
    2618:	934080e7          	jalr	-1740(ra) # 6f48 <display_set_front_back_color>
    261c:	00a00593          	li	a1,10
    2620:	000c8513          	mv	a0,s9
    2624:	00004097          	auipc	ra,0x4
    2628:	5a8080e7          	jalr	1448(ra) # 6bcc <__modsi3>
    262c:	00a12623          	sw	a0,12(sp)
    2630:	00a00593          	li	a1,10
    2634:	000c8513          	mv	a0,s9
    2638:	00004097          	auipc	ra,0x4
    263c:	510080e7          	jalr	1296(ra) # 6b48 <__divsi3>
    2640:	00c12683          	lw	a3,12(sp)
    2644:	00050613          	mv	a2,a0
    2648:	000a8593          	mv	a1,s5
    264c:	000d0513          	mv	a0,s10
    2650:	00005097          	auipc	ra,0x5
    2654:	bbc080e7          	jalr	-1092(ra) # 720c <printf>
    2658:	00d90913          	addi	s2,s2,13
    265c:	06400793          	li	a5,100
    2660:	00140413          	addi	s0,s0,1
    2664:	02448493          	addi	s1,s1,36
    2668:	eaf91ee3          	bne	s2,a5,2524 <draw_browser+0x108>
    266c:	00100713          	li	a4,1
    2670:	01a00693          	li	a3,26
    2674:	08000613          	li	a2,128
    2678:	06600593          	li	a1,102
    267c:	00000513          	li	a0,0
    2680:	ffffe097          	auipc	ra,0xffffe
    2684:	7d0080e7          	jalr	2000(ra) # e50 <gfx_rect>
    2688:	00e00693          	li	a3,14
    268c:	08000613          	li	a2,128
    2690:	06600593          	li	a1,102
    2694:	00000513          	li	a0,0
    2698:	ffffe097          	auipc	ra,0xffffe
    269c:	6b0080e7          	jalr	1712(ra) # d48 <gfx_hline>
    26a0:	06900593          	li	a1,105
    26a4:	00400513          	li	a0,4
    26a8:	00005097          	auipc	ra,0x5
    26ac:	88c080e7          	jalr	-1908(ra) # 6f34 <display_set_cursor>
    26b0:	00100593          	li	a1,1
    26b4:	01f00513          	li	a0,31
    26b8:	00005097          	auipc	ra,0x5
    26bc:	890080e7          	jalr	-1904(ra) # 6f48 <display_set_front_back_color>
    26c0:	010a2683          	lw	a3,16(s4)
    26c4:	0000b537          	lui	a0,0xb
    26c8:	000c0613          	mv	a2,s8
    26cc:	00198593          	addi	a1,s3,1
    26d0:	9f850513          	addi	a0,a0,-1544 # a9f8 <LEDS+0x2bc>
    26d4:	00005097          	auipc	ra,0x5
    26d8:	b38080e7          	jalr	-1224(ra) # 720c <printf>
    26dc:	06812403          	lw	s0,104(sp)
    26e0:	06c12083          	lw	ra,108(sp)
    26e4:	06412483          	lw	s1,100(sp)
    26e8:	06012903          	lw	s2,96(sp)
    26ec:	05c12983          	lw	s3,92(sp)
    26f0:	05812a03          	lw	s4,88(sp)
    26f4:	05412a83          	lw	s5,84(sp)
    26f8:	05012b03          	lw	s6,80(sp)
    26fc:	04c12b83          	lw	s7,76(sp)
    2700:	04812c03          	lw	s8,72(sp)
    2704:	04412c83          	lw	s9,68(sp)
    2708:	04012d03          	lw	s10,64(sp)
    270c:	03c12d83          	lw	s11,60(sp)
    2710:	0000b737          	lui	a4,0xb
    2714:	a1070713          	addi	a4,a4,-1520 # aa10 <LEDS+0x2d4>
    2718:	00100693          	li	a3,1
    271c:	0b600613          	li	a2,182
    2720:	07400593          	li	a1,116
    2724:	00400513          	li	a0,4
    2728:	07010113          	addi	sp,sp,112
    272c:	fffff317          	auipc	t1,0xfffff
    2730:	9f030067          	jr	-1552(t1) # 111c <gfx_text>
    2734:	0000b5b7          	lui	a1,0xb
    2738:	9e058593          	addi	a1,a1,-1568 # a9e0 <LEDS+0x2a4>
    273c:	db5ff06f          	j	24f0 <draw_browser+0xd4>
    2740:	00000b13          	li	s6,0
    2744:	0ff00a93          	li	s5,255
    2748:	df1ff06f          	j	2538 <draw_browser+0x11c>

0000274c <player_clear_audio>:
    274c:	c00025f3          	rdcycle	a1
    2750:	0000a7b7          	lui	a5,0xa
    2754:	7207a783          	lw	a5,1824(a5) # a720 <AUDIO>
    2758:	00025737          	lui	a4,0x25
    275c:	9ef70713          	addi	a4,a4,-1553 # 249ef <__stacktop+0x149ef>
    2760:	0007a603          	lw	a2,0(a5)
    2764:	0007a683          	lw	a3,0(a5)
    2768:	00d61863          	bne	a2,a3,2778 <player_clear_audio+0x2c>
    276c:	c00026f3          	rdcycle	a3
    2770:	40b686b3          	sub	a3,a3,a1
    2774:	fed778e3          	bgeu	a4,a3,2764 <player_clear_audio+0x18>
    2778:	00025637          	lui	a2,0x25
    277c:	00200693          	li	a3,2
    2780:	20000813          	li	a6,512
    2784:	9ef60613          	addi	a2,a2,-1553 # 249ef <__stacktop+0x149ef>
    2788:	00100513          	li	a0,1
    278c:	0007a583          	lw	a1,0(a5)
    2790:	00000713          	li	a4,0
    2794:	00e588b3          	add	a7,a1,a4
    2798:	00088023          	sb	zero,0(a7)
    279c:	00170713          	addi	a4,a4,1
    27a0:	ff071ae3          	bne	a4,a6,2794 <player_clear_audio+0x48>
    27a4:	c00028f3          	rdcycle	a7
    27a8:	0007a703          	lw	a4,0(a5)
    27ac:	00e59863          	bne	a1,a4,27bc <player_clear_audio+0x70>
    27b0:	c0002773          	rdcycle	a4
    27b4:	41170733          	sub	a4,a4,a7
    27b8:	fee678e3          	bgeu	a2,a4,27a8 <player_clear_audio+0x5c>
    27bc:	00a69463          	bne	a3,a0,27c4 <player_clear_audio+0x78>
    27c0:	00008067          	ret
    27c4:	00100693          	li	a3,1
    27c8:	fc5ff06f          	j	278c <player_clear_audio+0x40>

000027cc <run_audio_player>:
    27cc:	f6010113          	addi	sp,sp,-160
    27d0:	08912a23          	sw	s1,148(sp)
    27d4:	00050493          	mv	s1,a0
    27d8:	07e00513          	li	a0,126
    27dc:	08812c23          	sw	s0,152(sp)
    27e0:	09212823          	sw	s2,144(sp)
    27e4:	09512223          	sw	s5,132(sp)
    27e8:	09612023          	sw	s6,128(sp)
    27ec:	08112e23          	sw	ra,156(sp)
    27f0:	09312623          	sw	s3,140(sp)
    27f4:	09412423          	sw	s4,136(sp)
    27f8:	07712e23          	sw	s7,124(sp)
    27fc:	07812c23          	sw	s8,120(sp)
    2800:	07912a23          	sw	s9,116(sp)
    2804:	07a12823          	sw	s10,112(sp)
    2808:	07b12623          	sw	s11,108(sp)
    280c:	fffff097          	auipc	ra,0xfffff
    2810:	04c080e7          	jalr	76(ra) # 1858 <input_wait_release>
    2814:	0000a7b7          	lui	a5,0xa
    2818:	7287ab03          	lw	s6,1832(a5) # a728 <SNDGEN>
    281c:	0000a937          	lui	s2,0xa
    2820:	0000b437          	lui	s0,0xb
    2824:	a2440413          	addi	s0,s0,-1500 # aa24 <LEDS+0x2e8>
    2828:	7e890a93          	addi	s5,s2,2024 # a7e8 <LEDS+0xac>
    282c:	00000513          	li	a0,0
    2830:	ffffe097          	auipc	ra,0xffffe
    2834:	480080e7          	jalr	1152(ra) # cb0 <gfx_clear>
    2838:	00e00713          	li	a4,14
    283c:	01000693          	li	a3,16
    2840:	08000613          	li	a2,128
    2844:	00000593          	li	a1,0
    2848:	00000513          	li	a0,0
    284c:	ffffe097          	auipc	ra,0xffffe
    2850:	604080e7          	jalr	1540(ra) # e50 <gfx_rect>
    2854:	00e00693          	li	a3,14
    2858:	00068513          	mv	a0,a3
    285c:	7e890713          	addi	a4,s2,2024
    2860:	0ff00613          	li	a2,255
    2864:	00400593          	li	a1,4
    2868:	fffff097          	auipc	ra,0xfffff
    286c:	8b4080e7          	jalr	-1868(ra) # 111c <gfx_text>
    2870:	00040713          	mv	a4,s0
    2874:	00000693          	li	a3,0
    2878:	01f00613          	li	a2,31
    287c:	03000593          	li	a1,48
    2880:	00c00513          	li	a0,12
    2884:	fffff097          	auipc	ra,0xfffff
    2888:	898080e7          	jalr	-1896(ra) # 111c <gfx_text>
    288c:	0000b7b7          	lui	a5,0xb
    2890:	01800593          	li	a1,24
    2894:	48478513          	addi	a0,a5,1156 # b484 <s_tracks>
    2898:	fffff097          	auipc	ra,0xfffff
    289c:	14c080e7          	jalr	332(ra) # 19e4 <storage_scan_tracks>
    28a0:	00a12023          	sw	a0,0(sp)
    28a4:	fffff097          	auipc	ra,0xfffff
    28a8:	134080e7          	jalr	308(ra) # 19d8 <storage_is_mounted>
    28ac:	00050663          	beqz	a0,28b8 <run_audio_player+0xec>
    28b0:	00012783          	lw	a5,0(sp)
    28b4:	1c079663          	bnez	a5,2a80 <run_audio_player+0x2b4>
    28b8:	00000513          	li	a0,0
    28bc:	ffffe097          	auipc	ra,0xffffe
    28c0:	3f4080e7          	jalr	1012(ra) # cb0 <gfx_clear>
    28c4:	08000713          	li	a4,128
    28c8:	00070613          	mv	a2,a4
    28cc:	01000693          	li	a3,16
    28d0:	00000593          	li	a1,0
    28d4:	00000513          	li	a0,0
    28d8:	ffffe097          	auipc	ra,0xffffe
    28dc:	578080e7          	jalr	1400(ra) # e50 <gfx_rect>
    28e0:	000a8713          	mv	a4,s5
    28e4:	08000693          	li	a3,128
    28e8:	0ff00613          	li	a2,255
    28ec:	00400593          	li	a1,4
    28f0:	00e00513          	li	a0,14
    28f4:	fffff097          	auipc	ra,0xfffff
    28f8:	828080e7          	jalr	-2008(ra) # 111c <gfx_text>
    28fc:	0e000713          	li	a4,224
    2900:	03800693          	li	a3,56
    2904:	07400613          	li	a2,116
    2908:	01c00593          	li	a1,28
    290c:	00600513          	li	a0,6
    2910:	ffffe097          	auipc	ra,0xffffe
    2914:	5f0080e7          	jalr	1520(ra) # f00 <gfx_box>
    2918:	fffff097          	auipc	ra,0xfffff
    291c:	0c0080e7          	jalr	192(ra) # 19d8 <storage_is_mounted>
    2920:	0a051c63          	bnez	a0,29d8 <run_audio_player+0x20c>
    2924:	0000b737          	lui	a4,0xb
    2928:	a3870713          	addi	a4,a4,-1480 # aa38 <LEDS+0x2fc>
    292c:	00000693          	li	a3,0
    2930:	0fc00613          	li	a2,252
    2934:	02800593          	li	a1,40
    2938:	00e00513          	li	a0,14
    293c:	ffffe097          	auipc	ra,0xffffe
    2940:	7e0080e7          	jalr	2016(ra) # 111c <gfx_text>
    2944:	0000b737          	lui	a4,0xb
    2948:	a4c70713          	addi	a4,a4,-1460 # aa4c <LEDS+0x310>
    294c:	00000693          	li	a3,0
    2950:	0b600613          	li	a2,182
    2954:	03600593          	li	a1,54
    2958:	00e00513          	li	a0,14
    295c:	ffffe097          	auipc	ra,0xffffe
    2960:	7c0080e7          	jalr	1984(ra) # 111c <gfx_text>
    2964:	0000b737          	lui	a4,0xb
    2968:	a8470713          	addi	a4,a4,-1404 # aa84 <LEDS+0x348>
    296c:	00000693          	li	a3,0
    2970:	01f00613          	li	a2,31
    2974:	06400593          	li	a1,100
    2978:	00e00513          	li	a0,14
    297c:	ffffe097          	auipc	ra,0xffffe
    2980:	7a0080e7          	jalr	1952(ra) # 111c <gfx_text>
    2984:	0000b737          	lui	a4,0xb
    2988:	a9870713          	addi	a4,a4,-1384 # aa98 <LEDS+0x35c>
    298c:	00000693          	li	a3,0
    2990:	0b600613          	li	a2,182
    2994:	07000593          	li	a1,112
    2998:	00e00513          	li	a0,14
    299c:	ffffe097          	auipc	ra,0xffffe
    29a0:	780080e7          	jalr	1920(ra) # 111c <gfx_text>
    29a4:	fffff097          	auipc	ra,0xfffff
    29a8:	bfc080e7          	jalr	-1028(ra) # 15a0 <input_update>
    29ac:	00200513          	li	a0,2
    29b0:	fffff097          	auipc	ra,0xfffff
    29b4:	dc8080e7          	jalr	-568(ra) # 1778 <input_pressed>
    29b8:	00050a13          	mv	s4,a0
    29bc:	04050c63          	beqz	a0,2a14 <run_audio_player+0x248>
    29c0:	00300793          	li	a5,3
    29c4:	00fb2023          	sw	a5,0(s6)
    29c8:	00200513          	li	a0,2
    29cc:	fffff097          	auipc	ra,0xfffff
    29d0:	e8c080e7          	jalr	-372(ra) # 1858 <input_wait_release>
    29d4:	e59ff06f          	j	282c <run_audio_player+0x60>
    29d8:	0000b737          	lui	a4,0xb
    29dc:	a6070713          	addi	a4,a4,-1440 # aa60 <LEDS+0x324>
    29e0:	00000693          	li	a3,0
    29e4:	0fc00613          	li	a2,252
    29e8:	02800593          	li	a1,40
    29ec:	00c00513          	li	a0,12
    29f0:	ffffe097          	auipc	ra,0xffffe
    29f4:	72c080e7          	jalr	1836(ra) # 111c <gfx_text>
    29f8:	0000b737          	lui	a4,0xb
    29fc:	a7470713          	addi	a4,a4,-1420 # aa74 <LEDS+0x338>
    2a00:	00000693          	li	a3,0
    2a04:	0b600613          	li	a2,182
    2a08:	03600593          	li	a1,54
    2a0c:	00c00513          	li	a0,12
    2a10:	f4dff06f          	j	295c <run_audio_player+0x190>
    2a14:	00400513          	li	a0,4
    2a18:	fffff097          	auipc	ra,0xfffff
    2a1c:	d60080e7          	jalr	-672(ra) # 1778 <input_pressed>
    2a20:	f80502e3          	beqz	a0,29a4 <run_audio_player+0x1d8>
    2a24:	0000a7b7          	lui	a5,0xa
    2a28:	7287a783          	lw	a5,1832(a5) # a728 <SNDGEN>
    2a2c:	00100713          	li	a4,1
    2a30:	00400513          	li	a0,4
    2a34:	00e7a023          	sw	a4,0(a5)
    2a38:	fffff097          	auipc	ra,0xfffff
    2a3c:	e20080e7          	jalr	-480(ra) # 1858 <input_wait_release>
    2a40:	09c12083          	lw	ra,156(sp)
    2a44:	09812403          	lw	s0,152(sp)
    2a48:	09412483          	lw	s1,148(sp)
    2a4c:	09012903          	lw	s2,144(sp)
    2a50:	08c12983          	lw	s3,140(sp)
    2a54:	08412a83          	lw	s5,132(sp)
    2a58:	08012b03          	lw	s6,128(sp)
    2a5c:	07c12b83          	lw	s7,124(sp)
    2a60:	07812c03          	lw	s8,120(sp)
    2a64:	07412c83          	lw	s9,116(sp)
    2a68:	07012d03          	lw	s10,112(sp)
    2a6c:	06c12d83          	lw	s11,108(sp)
    2a70:	000a0513          	mv	a0,s4
    2a74:	08812a03          	lw	s4,136(sp)
    2a78:	0a010113          	addi	sp,sp,160
    2a7c:	00008067          	ret
    2a80:	00012503          	lw	a0,0(sp)
    2a84:	00048693          	mv	a3,s1
    2a88:	00000613          	li	a2,0
    2a8c:	00000593          	li	a1,0
    2a90:	00000097          	auipc	ra,0x0
    2a94:	98c080e7          	jalr	-1652(ra) # 241c <draw_browser>
    2a98:	0000a7b7          	lui	a5,0xa
    2a9c:	7287a783          	lw	a5,1832(a5) # a728 <SNDGEN>
    2aa0:	00000a13          	li	s4,0
    2aa4:	00000913          	li	s2,0
    2aa8:	00000413          	li	s0,0
    2aac:	00f12a23          	sw	a5,20(sp)
    2ab0:	fffff097          	auipc	ra,0xfffff
    2ab4:	af0080e7          	jalr	-1296(ra) # 15a0 <input_update>
    2ab8:	00400513          	li	a0,4
    2abc:	fffff097          	auipc	ra,0xfffff
    2ac0:	cbc080e7          	jalr	-836(ra) # 1778 <input_pressed>
    2ac4:	f60510e3          	bnez	a0,2a24 <run_audio_player+0x258>
    2ac8:	01000513          	li	a0,16
    2acc:	fffff097          	auipc	ra,0xfffff
    2ad0:	cac080e7          	jalr	-852(ra) # 1778 <input_pressed>
    2ad4:	04050a63          	beqz	a0,2b28 <run_audio_player+0x35c>
    2ad8:	00012583          	lw	a1,0(sp)
    2adc:	00140513          	addi	a0,s0,1
    2ae0:	00004097          	auipc	ra,0x4
    2ae4:	0ec080e7          	jalr	236(ra) # 6bcc <__modsi3>
    2ae8:	00050413          	mv	s0,a0
    2aec:	01255463          	bge	a0,s2,2af4 <run_audio_player+0x328>
    2af0:	00050913          	mv	s2,a0
    2af4:	00590793          	addi	a5,s2,5
    2af8:	0087d463          	bge	a5,s0,2b00 <run_audio_player+0x334>
    2afc:	ffb40913          	addi	s2,s0,-5
    2b00:	00100793          	li	a5,1
    2b04:	01412703          	lw	a4,20(sp)
    2b08:	00f72023          	sw	a5,0(a4)
    2b0c:	00012503          	lw	a0,0(sp)
    2b10:	00048693          	mv	a3,s1
    2b14:	00090613          	mv	a2,s2
    2b18:	00040593          	mv	a1,s0
    2b1c:	00000097          	auipc	ra,0x0
    2b20:	900080e7          	jalr	-1792(ra) # 241c <draw_browser>
    2b24:	f8dff06f          	j	2ab0 <run_audio_player+0x2e4>
    2b28:	00800513          	li	a0,8
    2b2c:	fffff097          	auipc	ra,0xfffff
    2b30:	c4c080e7          	jalr	-948(ra) # 1778 <input_pressed>
    2b34:	02050e63          	beqz	a0,2b70 <run_audio_player+0x3a4>
    2b38:	00012783          	lw	a5,0(sp)
    2b3c:	00f40533          	add	a0,s0,a5
    2b40:	00078593          	mv	a1,a5
    2b44:	fff50513          	addi	a0,a0,-1
    2b48:	00004097          	auipc	ra,0x4
    2b4c:	084080e7          	jalr	132(ra) # 6bcc <__modsi3>
    2b50:	00050413          	mv	s0,a0
    2b54:	01255463          	bge	a0,s2,2b5c <run_audio_player+0x390>
    2b58:	00050913          	mv	s2,a0
    2b5c:	00590793          	addi	a5,s2,5
    2b60:	0087d463          	bge	a5,s0,2b68 <run_audio_player+0x39c>
    2b64:	ffb40913          	addi	s2,s0,-5
    2b68:	00300793          	li	a5,3
    2b6c:	f99ff06f          	j	2b04 <run_audio_player+0x338>
    2b70:	02000513          	li	a0,32
    2b74:	fffff097          	auipc	ra,0xfffff
    2b78:	c04080e7          	jalr	-1020(ra) # 1778 <input_pressed>
    2b7c:	04050063          	beqz	a0,2bbc <run_audio_player+0x3f0>
    2b80:	0144a783          	lw	a5,20(s1)
    2b84:	00012503          	lw	a0,0(sp)
    2b88:	00300713          	li	a4,3
    2b8c:	0017b793          	seqz	a5,a5
    2b90:	00f4aa23          	sw	a5,20(s1)
    2b94:	0000a7b7          	lui	a5,0xa
    2b98:	7287a783          	lw	a5,1832(a5) # a728 <SNDGEN>
    2b9c:	00048693          	mv	a3,s1
    2ba0:	00090613          	mv	a2,s2
    2ba4:	00e7a023          	sw	a4,0(a5)
    2ba8:	00040593          	mv	a1,s0
    2bac:	00000097          	auipc	ra,0x0
    2bb0:	870080e7          	jalr	-1936(ra) # 241c <draw_browser>
    2bb4:	00100a13          	li	s4,1
    2bb8:	ef9ff06f          	j	2ab0 <run_audio_player+0x2e4>
    2bbc:	04000513          	li	a0,64
    2bc0:	fffff097          	auipc	ra,0xfffff
    2bc4:	bb8080e7          	jalr	-1096(ra) # 1778 <input_pressed>
    2bc8:	fa051ce3          	bnez	a0,2b80 <run_audio_player+0x3b4>
    2bcc:	00200513          	li	a0,2
    2bd0:	fffff097          	auipc	ra,0xfffff
    2bd4:	ba8080e7          	jalr	-1112(ra) # 1778 <input_pressed>
    2bd8:	ec050ce3          	beqz	a0,2ab0 <run_audio_player+0x2e4>
    2bdc:	00200513          	li	a0,2
    2be0:	fffff097          	auipc	ra,0xfffff
    2be4:	c78080e7          	jalr	-904(ra) # 1858 <input_wait_release>
    2be8:	0000a7b7          	lui	a5,0xa
    2bec:	7207ad83          	lw	s11,1824(a5) # a720 <AUDIO>
    2bf0:	0000a7b7          	lui	a5,0xa
    2bf4:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    2bf8:	00f12c23          	sw	a5,24(sp)
    2bfc:	02f00793          	li	a5,47
    2c00:	02f10e23          	sb	a5,60(sp)
    2c04:	00341793          	slli	a5,s0,0x3
    2c08:	00f12823          	sw	a5,16(sp)
    2c0c:	00878ab3          	add	s5,a5,s0
    2c10:	0000b7b7          	lui	a5,0xb
    2c14:	48478793          	addi	a5,a5,1156 # b484 <s_tracks>
    2c18:	002a9a93          	slli	s5,s5,0x2
    2c1c:	00fa8ab3          	add	s5,s5,a5
    2c20:	02000613          	li	a2,32
    2c24:	000a8593          	mv	a1,s5
    2c28:	03d10513          	addi	a0,sp,61
    2c2c:	00004097          	auipc	ra,0x4
    2c30:	070080e7          	jalr	112(ra) # 6c9c <strncpy>
    2c34:	0000b5b7          	lui	a1,0xb
    2c38:	98c58593          	addi	a1,a1,-1652 # a98c <LEDS+0x250>
    2c3c:	03c10513          	addi	a0,sp,60
    2c40:	04010ea3          	sb	zero,93(sp)
    2c44:	00007097          	auipc	ra,0x7
    2c48:	6b0080e7          	jalr	1712(ra) # a2f4 <fl_fopen>
    2c4c:	00a12423          	sw	a0,8(sp)
    2c50:	04051463          	bnez	a0,2c98 <run_audio_player+0x4cc>
    2c54:	ffffe097          	auipc	ra,0xffffe
    2c58:	05c080e7          	jalr	92(ra) # cb0 <gfx_clear>
    2c5c:	0000b737          	lui	a4,0xb
    2c60:	aa870713          	addi	a4,a4,-1368 # aaa8 <LEDS+0x36c>
    2c64:	00000693          	li	a3,0
    2c68:	0e000613          	li	a2,224
    2c6c:	03400593          	li	a1,52
    2c70:	00a00513          	li	a0,10
    2c74:	ffffe097          	auipc	ra,0xffffe
    2c78:	4a8080e7          	jalr	1192(ra) # 111c <gfx_text>
    2c7c:	c00026f3          	rdcycle	a3
    2c80:	013137b7          	lui	a5,0x1313
    2c84:	cff78793          	addi	a5,a5,-769 # 1312cff <__stacktop+0x1302cff>
    2c88:	c0002773          	rdcycle	a4
    2c8c:	40d70733          	sub	a4,a4,a3
    2c90:	fee7fce3          	bgeu	a5,a4,2c88 <run_audio_player+0x4bc>
    2c94:	e79ff06f          	j	2b0c <run_audio_player+0x340>
    2c98:	000a8513          	mv	a0,s5
    2c9c:	00d00613          	li	a2,13
    2ca0:	02c10593          	addi	a1,sp,44
    2ca4:	fffff097          	auipc	ra,0xfffff
    2ca8:	380080e7          	jalr	896(ra) # 2024 <format_short_name>
    2cac:	000a8513          	mv	a0,s5
    2cb0:	fffff097          	auipc	ra,0xfffff
    2cb4:	f54080e7          	jalr	-172(ra) # 1c04 <storage_load_cover>
    2cb8:	18051063          	bnez	a0,2e38 <run_audio_player+0x66c>
    2cbc:	00100713          	li	a4,1
    2cc0:	05800693          	li	a3,88
    2cc4:	08000613          	li	a2,128
    2cc8:	00000593          	li	a1,0
    2ccc:	ffffe097          	auipc	ra,0xffffe
    2cd0:	184080e7          	jalr	388(ra) # e50 <gfx_rect>
    2cd4:	00100713          	li	a4,1
    2cd8:	00e00693          	li	a3,14
    2cdc:	08000613          	li	a2,128
    2ce0:	00000593          	li	a1,0
    2ce4:	00000513          	li	a0,0
    2ce8:	ffffe097          	auipc	ra,0xffffe
    2cec:	168080e7          	jalr	360(ra) # e50 <gfx_rect>
    2cf0:	00e00693          	li	a3,14
    2cf4:	00068593          	mv	a1,a3
    2cf8:	08000613          	li	a2,128
    2cfc:	00000513          	li	a0,0
    2d00:	ffffe097          	auipc	ra,0xffffe
    2d04:	048080e7          	jalr	72(ra) # d48 <gfx_hline>
    2d08:	02c10713          	addi	a4,sp,44
    2d0c:	00100693          	li	a3,1
    2d10:	0fc00613          	li	a2,252
    2d14:	00300593          	li	a1,3
    2d18:	00600513          	li	a0,6
    2d1c:	ffffe097          	auipc	ra,0xffffe
    2d20:	400080e7          	jalr	1024(ra) # 111c <gfx_text>
    2d24:	fe200a93          	li	s5,-30
    2d28:	00900c13          	li	s8,9
    2d2c:	06400c93          	li	s9,100
    2d30:	01c00d13          	li	s10,28
    2d34:	000a8593          	mv	a1,s5
    2d38:	000a8513          	mv	a0,s5
    2d3c:	00004097          	auipc	ra,0x4
    2d40:	644080e7          	jalr	1604(ra) # 7380 <__mulsi3>
    2d44:	033a8793          	addi	a5,s5,51
    2d48:	00050b13          	mv	s6,a0
    2d4c:	fe200993          	li	s3,-30
    2d50:	38400b93          	li	s7,900
    2d54:	00f12223          	sw	a5,4(sp)
    2d58:	00098593          	mv	a1,s3
    2d5c:	00098513          	mv	a0,s3
    2d60:	00004097          	auipc	ra,0x4
    2d64:	620080e7          	jalr	1568(ra) # 7380 <__mulsi3>
    2d68:	01650533          	add	a0,a0,s6
    2d6c:	04abc463          	blt	s7,a0,2db4 <run_audio_player+0x5e8>
    2d70:	00000613          	li	a2,0
    2d74:	02ac5863          	bge	s8,a0,2da4 <run_audio_player+0x5d8>
    2d78:	0f000613          	li	a2,240
    2d7c:	02acd463          	bge	s9,a0,2da4 <run_audio_player+0x5d8>
    2d80:	f2350713          	addi	a4,a0,-221
    2d84:	06d00613          	li	a2,109
    2d88:	00ed7e63          	bgeu	s10,a4,2da4 <run_audio_player+0x5d8>
    2d8c:	e4750713          	addi	a4,a0,-441
    2d90:	02600693          	li	a3,38
    2d94:	00e6f863          	bgeu	a3,a4,2da4 <run_audio_player+0x5d8>
    2d98:	d4350513          	addi	a0,a0,-701
    2d9c:	00a6f463          	bgeu	a3,a0,2da4 <run_audio_player+0x5d8>
    2da0:	02500613          	li	a2,37
    2da4:	00412583          	lw	a1,4(sp)
    2da8:	04098513          	addi	a0,s3,64
    2dac:	ffffe097          	auipc	ra,0xffffe
    2db0:	f44080e7          	jalr	-188(ra) # cf0 <gfx_pixel>
    2db4:	00198993          	addi	s3,s3,1
    2db8:	01f00713          	li	a4,31
    2dbc:	f8e99ee3          	bne	s3,a4,2d58 <run_audio_player+0x58c>
    2dc0:	001a8a93          	addi	s5,s5,1
    2dc4:	f73a98e3          	bne	s5,s3,2d34 <run_audio_player+0x568>
    2dc8:	00e00713          	li	a4,14
    2dcc:	01200693          	li	a3,18
    2dd0:	00600613          	li	a2,6
    2dd4:	03c00593          	li	a1,60
    2dd8:	00800513          	li	a0,8
    2ddc:	ffffe097          	auipc	ra,0xffffe
    2de0:	074080e7          	jalr	116(ra) # e50 <gfx_rect>
    2de4:	000a8713          	mv	a4,s5
    2de8:	01e00693          	li	a3,30
    2dec:	00600613          	li	a2,6
    2df0:	03000593          	li	a1,48
    2df4:	01000513          	li	a0,16
    2df8:	ffffe097          	auipc	ra,0xffffe
    2dfc:	058080e7          	jalr	88(ra) # e50 <gfx_rect>
    2e00:	000a8713          	mv	a4,s5
    2e04:	01e00693          	li	a3,30
    2e08:	00600613          	li	a2,6
    2e0c:	03000593          	li	a1,48
    2e10:	06a00513          	li	a0,106
    2e14:	ffffe097          	auipc	ra,0xffffe
    2e18:	03c080e7          	jalr	60(ra) # e50 <gfx_rect>
    2e1c:	00e00713          	li	a4,14
    2e20:	01200693          	li	a3,18
    2e24:	00600613          	li	a2,6
    2e28:	03c00593          	li	a1,60
    2e2c:	07200513          	li	a0,114
    2e30:	ffffe097          	auipc	ra,0xffffe
    2e34:	020080e7          	jalr	32(ra) # e50 <gfx_rect>
    2e38:	00000713          	li	a4,0
    2e3c:	02800693          	li	a3,40
    2e40:	08000613          	li	a2,128
    2e44:	05800593          	li	a1,88
    2e48:	00000513          	li	a0,0
    2e4c:	ffffe097          	auipc	ra,0xffffe
    2e50:	004080e7          	jalr	4(ra) # e50 <gfx_rect>
    2e54:	01f00693          	li	a3,31
    2e58:	08000613          	li	a2,128
    2e5c:	05800593          	li	a1,88
    2e60:	00000513          	li	a0,0
    2e64:	ffffe097          	auipc	ra,0xffffe
    2e68:	ee4080e7          	jalr	-284(ra) # d48 <gfx_hline>
    2e6c:	02c10713          	addi	a4,sp,44
    2e70:	00000693          	li	a3,0
    2e74:	0ff00613          	li	a2,255
    2e78:	05b00593          	li	a1,91
    2e7c:	00300513          	li	a0,3
    2e80:	ffffe097          	auipc	ra,0xffffe
    2e84:	29c080e7          	jalr	668(ra) # 111c <gfx_text>
    2e88:	0000b737          	lui	a4,0xb
    2e8c:	00000693          	li	a3,0
    2e90:	abc70713          	addi	a4,a4,-1348 # aabc <LEDS+0x380>
    2e94:	0b600613          	li	a2,182
    2e98:	07600593          	li	a1,118
    2e9c:	04a00513          	li	a0,74
    2ea0:	ffffe097          	auipc	ra,0xffffe
    2ea4:	27c080e7          	jalr	636(ra) # 111c <gfx_text>
    2ea8:	0144a603          	lw	a2,20(s1)
    2eac:	0104a503          	lw	a0,16(s1)
    2eb0:	00000593          	li	a1,0
    2eb4:	fffff097          	auipc	ra,0xfffff
    2eb8:	3e4080e7          	jalr	996(ra) # 2298 <draw_player_status>
    2ebc:	00000513          	li	a0,0
    2ec0:	fffff097          	auipc	ra,0xfffff
    2ec4:	028080e7          	jalr	40(ra) # 1ee8 <draw_vu_meter>
    2ec8:	01012783          	lw	a5,16(sp)
    2ecc:	0000b737          	lui	a4,0xb
    2ed0:	48470713          	addi	a4,a4,1156 # b484 <s_tracks>
    2ed4:	008787b3          	add	a5,a5,s0
    2ed8:	00279793          	slli	a5,a5,0x2
    2edc:	00f707b3          	add	a5,a4,a5
    2ee0:	0207a583          	lw	a1,32(a5)
    2ee4:	00000513          	li	a0,0
    2ee8:	fffff097          	auipc	ra,0xfffff
    2eec:	1c0080e7          	jalr	448(ra) # 20a8 <draw_progress>
    2ef0:	07e00513          	li	a0,126
    2ef4:	fffff097          	auipc	ra,0xfffff
    2ef8:	964080e7          	jalr	-1692(ra) # 1858 <input_wait_release>
    2efc:	000da703          	lw	a4,0(s11)
    2f00:	000da783          	lw	a5,0(s11)
    2f04:	fef70ee3          	beq	a4,a5,2f00 <run_audio_player+0x734>
    2f08:	00000b93          	li	s7,0
    2f0c:	00000993          	li	s3,0
    2f10:	00000a93          	li	s5,0
    2f14:	00012223          	sw	zero,4(sp)
    2f18:	080a9a63          	bnez	s5,2fac <run_audio_player+0x7e0>
    2f1c:	00812683          	lw	a3,8(sp)
    2f20:	0000bd37          	lui	s10,0xb
    2f24:	20000613          	li	a2,512
    2f28:	00100593          	li	a1,1
    2f2c:	284d0513          	addi	a0,s10,644 # b284 <s_abuf>
    2f30:	00007097          	auipc	ra,0x7
    2f34:	dc0080e7          	jalr	-576(ra) # 9cf0 <fl_fread>
    2f38:	00050b13          	mv	s6,a0
    2f3c:	1ea04063          	bgtz	a0,311c <run_audio_player+0x950>
    2f40:	0144ab03          	lw	s6,20(s1)
    2f44:	001b3b13          	seqz	s6,s6
    2f48:	41600b33          	neg	s6,s6
    2f4c:	ffeb7b13          	andi	s6,s6,-2
    2f50:	003b0b13          	addi	s6,s6,3
    2f54:	fffff097          	auipc	ra,0xfffff
    2f58:	7f8080e7          	jalr	2040(ra) # 274c <player_clear_audio>
    2f5c:	01812783          	lw	a5,24(sp)
    2f60:	00812503          	lw	a0,8(sp)
    2f64:	0007a023          	sw	zero,0(a5)
    2f68:	00007097          	auipc	ra,0x7
    2f6c:	cac080e7          	jalr	-852(ra) # 9c14 <fl_fclose>
    2f70:	b80b0ee3          	beqz	s6,2b0c <run_audio_player+0x340>
    2f74:	00100793          	li	a5,1
    2f78:	42fb1863          	bne	s6,a5,33a8 <run_audio_player+0xbdc>
    2f7c:	00012583          	lw	a1,0(sp)
    2f80:	00f40533          	add	a0,s0,a5
    2f84:	00004097          	auipc	ra,0x4
    2f88:	c48080e7          	jalr	-952(ra) # 6bcc <__modsi3>
    2f8c:	00050413          	mv	s0,a0
    2f90:	01245463          	bge	s0,s2,2f98 <run_audio_player+0x7cc>
    2f94:	00040913          	mv	s2,s0
    2f98:	00590793          	addi	a5,s2,5
    2f9c:	c687d0e3          	bge	a5,s0,2bfc <run_audio_player+0x430>
    2fa0:	ffb40913          	addi	s2,s0,-5
    2fa4:	c59ff06f          	j	2bfc <run_audio_player+0x430>
    2fa8:	00000b93          	li	s7,0
    2fac:	ffffe097          	auipc	ra,0xffffe
    2fb0:	5f4080e7          	jalr	1524(ra) # 15a0 <input_update>
    2fb4:	00200513          	li	a0,2
    2fb8:	ffffe097          	auipc	ra,0xffffe
    2fbc:	7ac080e7          	jalr	1964(ra) # 1764 <input_held>
    2fc0:	08050263          	beqz	a0,3044 <run_audio_player+0x878>
    2fc4:	01fb9713          	slli	a4,s7,0x1f
    2fc8:	01f75793          	srli	a5,a4,0x1f
    2fcc:	06079c63          	bnez	a5,3044 <run_audio_player+0x878>
    2fd0:	00200513          	li	a0,2
    2fd4:	ffffe097          	auipc	ra,0xffffe
    2fd8:	7cc080e7          	jalr	1996(ra) # 17a0 <input_held_ms>
    2fdc:	1c100793          	li	a5,449
    2fe0:	06a7f263          	bgeu	a5,a0,3044 <run_audio_player+0x878>
    2fe4:	ffffe097          	auipc	ra,0xffffe
    2fe8:	520080e7          	jalr	1312(ra) # 1504 <hw_dsp_get_dac>
    2fec:	00050b93          	mv	s7,a0
    2ff0:	ffffe097          	auipc	ra,0xffffe
    2ff4:	520080e7          	jalr	1312(ra) # 1510 <hw_dsp_get_echo>
    2ff8:	00050b13          	mv	s6,a0
    2ffc:	ffffe097          	auipc	ra,0xffffe
    3000:	520080e7          	jalr	1312(ra) # 151c <hw_dsp_get_pitch>
    3004:	00a12623          	sw	a0,12(sp)
    3008:	00300593          	li	a1,3
    300c:	001b8513          	addi	a0,s7,1
    3010:	00004097          	auipc	ra,0x4
    3014:	bbc080e7          	jalr	-1092(ra) # 6bcc <__modsi3>
    3018:	00c12603          	lw	a2,12(sp)
    301c:	000b0593          	mv	a1,s6
    3020:	000a8b93          	mv	s7,s5
    3024:	ffffe097          	auipc	ra,0xffffe
    3028:	458080e7          	jalr	1112(ra) # 147c <hw_dsp_apply>
    302c:	0144a603          	lw	a2,20(s1)
    3030:	0104a503          	lw	a0,16(s1)
    3034:	00100593          	li	a1,1
    3038:	fffff097          	auipc	ra,0xfffff
    303c:	260080e7          	jalr	608(ra) # 2298 <draw_player_status>
    3040:	f6dff06f          	j	2fac <run_audio_player+0x7e0>
    3044:	00200513          	li	a0,2
    3048:	ffffe097          	auipc	ra,0xffffe
    304c:	744080e7          	jalr	1860(ra) # 178c <input_released>
    3050:	00050b13          	mv	s6,a0
    3054:	02050e63          	beqz	a0,3090 <run_audio_player+0x8c4>
    3058:	00100793          	li	a5,1
    305c:	f4fb86e3          	beq	s7,a5,2fa8 <run_audio_player+0x7dc>
    3060:	0144a603          	lw	a2,20(s1)
    3064:	0104a503          	lw	a0,16(s1)
    3068:	00000593          	li	a1,0
    306c:	fffff097          	auipc	ra,0xfffff
    3070:	22c080e7          	jalr	556(ra) # 2298 <draw_player_status>
    3074:	000da703          	lw	a4,0(s11)
    3078:	000da783          	lw	a5,0(s11)
    307c:	fef70ee3          	beq	a4,a5,3078 <run_audio_player+0x8ac>
    3080:	000b8c93          	mv	s9,s7
    3084:	000b8a93          	mv	s5,s7
    3088:	000c8b93          	mv	s7,s9
    308c:	e8dff06f          	j	2f18 <run_audio_player+0x74c>
    3090:	00400513          	li	a0,4
    3094:	ffffe097          	auipc	ra,0xffffe
    3098:	6e4080e7          	jalr	1764(ra) # 1778 <input_pressed>
    309c:	ea051ce3          	bnez	a0,2f54 <run_audio_player+0x788>
    30a0:	04000513          	li	a0,64
    30a4:	ffffe097          	auipc	ra,0xffffe
    30a8:	6d4080e7          	jalr	1748(ra) # 1778 <input_pressed>
    30ac:	30051e63          	bnez	a0,33c8 <run_audio_player+0xbfc>
    30b0:	02000513          	li	a0,32
    30b4:	ffffe097          	auipc	ra,0xffffe
    30b8:	6c4080e7          	jalr	1732(ra) # 1778 <input_pressed>
    30bc:	2e051263          	bnez	a0,33a0 <run_audio_player+0xbd4>
    30c0:	00800513          	li	a0,8
    30c4:	ffffe097          	auipc	ra,0xffffe
    30c8:	6b4080e7          	jalr	1716(ra) # 1778 <input_pressed>
    30cc:	02050863          	beqz	a0,30fc <run_audio_player+0x930>
    30d0:	0104a503          	lw	a0,16(s1)
    30d4:	00700793          	li	a5,7
    30d8:	02a7c263          	blt	a5,a0,30fc <run_audio_player+0x930>
    30dc:	00150513          	addi	a0,a0,1
    30e0:	0144a603          	lw	a2,20(s1)
    30e4:	00a4a823          	sw	a0,16(s1)
    30e8:	00100593          	li	a1,1
    30ec:	fffff097          	auipc	ra,0xfffff
    30f0:	1ac080e7          	jalr	428(ra) # 2298 <draw_player_status>
    30f4:	000a8a13          	mv	s4,s5
    30f8:	eb5ff06f          	j	2fac <run_audio_player+0x7e0>
    30fc:	01000513          	li	a0,16
    3100:	ffffe097          	auipc	ra,0xffffe
    3104:	678080e7          	jalr	1656(ra) # 1778 <input_pressed>
    3108:	ea0502e3          	beqz	a0,2fac <run_audio_player+0x7e0>
    310c:	0104a503          	lw	a0,16(s1)
    3110:	e8a05ee3          	blez	a0,2fac <run_audio_player+0x7e0>
    3114:	fff50513          	addi	a0,a0,-1
    3118:	fc9ff06f          	j	30e0 <run_audio_player+0x914>
    311c:	00412783          	lw	a5,4(sp)
    3120:	0104ac03          	lw	s8,16(s1)
    3124:	00000693          	li	a3,0
    3128:	00a787b3          	add	a5,a5,a0
    312c:	00f12223          	sw	a5,4(sp)
    3130:	000da783          	lw	a5,0(s11)
    3134:	00000c93          	li	s9,0
    3138:	284d0d13          	addi	s10,s10,644
    313c:	00f12623          	sw	a5,12(sp)
    3140:	00800813          	li	a6,8
    3144:	20000613          	li	a2,512
    3148:	08000513          	li	a0,128
    314c:	016cd663          	bge	s9,s6,3158 <run_audio_player+0x98c>
    3150:	01ac87b3          	add	a5,s9,s10
    3154:	0007c503          	lbu	a0,0(a5)
    3158:	f8050593          	addi	a1,a0,-128
    315c:	41f5d713          	srai	a4,a1,0x1f
    3160:	00b747b3          	xor	a5,a4,a1
    3164:	40e787b3          	sub	a5,a5,a4
    3168:	00f6d463          	bge	a3,a5,3170 <run_audio_player+0x9a4>
    316c:	00078693          	mv	a3,a5
    3170:	0a0c0c63          	beqz	s8,3228 <run_audio_player+0xa5c>
    3174:	030c0463          	beq	s8,a6,319c <run_audio_player+0x9d0>
    3178:	000c0513          	mv	a0,s8
    317c:	00d12e23          	sw	a3,28(sp)
    3180:	00004097          	auipc	ra,0x4
    3184:	200080e7          	jalr	512(ra) # 7380 <__mulsi3>
    3188:	01c12683          	lw	a3,28(sp)
    318c:	40355513          	srai	a0,a0,0x3
    3190:	f8050513          	addi	a0,a0,-128
    3194:	20000613          	li	a2,512
    3198:	00800813          	li	a6,8
    319c:	00c12783          	lw	a5,12(sp)
    31a0:	019787b3          	add	a5,a5,s9
    31a4:	00a78023          	sb	a0,0(a5)
    31a8:	001c8c93          	addi	s9,s9,1
    31ac:	f8cc9ee3          	bne	s9,a2,3148 <run_audio_player+0x97c>
    31b0:	000c0c63          	beqz	s8,31c8 <run_audio_player+0x9fc>
    31b4:	000c0513          	mv	a0,s8
    31b8:	00068593          	mv	a1,a3
    31bc:	00004097          	auipc	ra,0x4
    31c0:	1c4080e7          	jalr	452(ra) # 7380 <__mulsi3>
    31c4:	40355c13          	srai	s8,a0,0x3
    31c8:	000c0513          	mv	a0,s8
    31cc:	fffff097          	auipc	ra,0xfffff
    31d0:	d1c080e7          	jalr	-740(ra) # 1ee8 <draw_vu_meter>
    31d4:	00198993          	addi	s3,s3,1
    31d8:	0039f793          	andi	a5,s3,3
    31dc:	02079663          	bnez	a5,3208 <run_audio_player+0xa3c>
    31e0:	01012783          	lw	a5,16(sp)
    31e4:	0000b737          	lui	a4,0xb
    31e8:	48470713          	addi	a4,a4,1156 # b484 <s_tracks>
    31ec:	008787b3          	add	a5,a5,s0
    31f0:	00279793          	slli	a5,a5,0x2
    31f4:	00f707b3          	add	a5,a4,a5
    31f8:	0207a583          	lw	a1,32(a5)
    31fc:	00412503          	lw	a0,4(sp)
    3200:	fffff097          	auipc	ra,0xfffff
    3204:	ea8080e7          	jalr	-344(ra) # 20a8 <draw_progress>
    3208:	000b8c93          	mv	s9,s7
    320c:	1c100c13          	li	s8,449
    3210:	00100b93          	li	s7,1
    3214:	000da783          	lw	a5,0(s11)
    3218:	00c12703          	lw	a4,12(sp)
    321c:	00f70a63          	beq	a4,a5,3230 <run_audio_player+0xa64>
    3220:	00000b93          	li	s7,0
    3224:	1480006f          	j	336c <run_audio_player+0xba0>
    3228:	00000513          	li	a0,0
    322c:	f71ff06f          	j	319c <run_audio_player+0x9d0>
    3230:	ffffe097          	auipc	ra,0xffffe
    3234:	370080e7          	jalr	880(ra) # 15a0 <input_update>
    3238:	00400513          	li	a0,4
    323c:	ffffe097          	auipc	ra,0xffffe
    3240:	53c080e7          	jalr	1340(ra) # 1778 <input_pressed>
    3244:	18051263          	bnez	a0,33c8 <run_audio_player+0xbfc>
    3248:	04000513          	li	a0,64
    324c:	ffffe097          	auipc	ra,0xffffe
    3250:	52c080e7          	jalr	1324(ra) # 1778 <input_pressed>
    3254:	16051863          	bnez	a0,33c4 <run_audio_player+0xbf8>
    3258:	02000513          	li	a0,32
    325c:	ffffe097          	auipc	ra,0xffffe
    3260:	51c080e7          	jalr	1308(ra) # 1778 <input_pressed>
    3264:	16051663          	bnez	a0,33d0 <run_audio_player+0xc04>
    3268:	00200513          	li	a0,2
    326c:	ffffe097          	auipc	ra,0xffffe
    3270:	4f8080e7          	jalr	1272(ra) # 1764 <input_held>
    3274:	0a050c63          	beqz	a0,332c <run_audio_player+0xb60>
    3278:	01fc9713          	slli	a4,s9,0x1f
    327c:	01f75793          	srli	a5,a4,0x1f
    3280:	0a079663          	bnez	a5,332c <run_audio_player+0xb60>
    3284:	00200513          	li	a0,2
    3288:	ffffe097          	auipc	ra,0xffffe
    328c:	518080e7          	jalr	1304(ra) # 17a0 <input_held_ms>
    3290:	08ac7e63          	bgeu	s8,a0,332c <run_audio_player+0xb60>
    3294:	ffffe097          	auipc	ra,0xffffe
    3298:	270080e7          	jalr	624(ra) # 1504 <hw_dsp_get_dac>
    329c:	00050d13          	mv	s10,a0
    32a0:	ffffe097          	auipc	ra,0xffffe
    32a4:	270080e7          	jalr	624(ra) # 1510 <hw_dsp_get_echo>
    32a8:	00050c93          	mv	s9,a0
    32ac:	ffffe097          	auipc	ra,0xffffe
    32b0:	270080e7          	jalr	624(ra) # 151c <hw_dsp_get_pitch>
    32b4:	00a12e23          	sw	a0,28(sp)
    32b8:	00300593          	li	a1,3
    32bc:	001d0513          	addi	a0,s10,1
    32c0:	00004097          	auipc	ra,0x4
    32c4:	90c080e7          	jalr	-1780(ra) # 6bcc <__modsi3>
    32c8:	01c12603          	lw	a2,28(sp)
    32cc:	000c8593          	mv	a1,s9
    32d0:	00100c93          	li	s9,1
    32d4:	ffffe097          	auipc	ra,0xffffe
    32d8:	1a8080e7          	jalr	424(ra) # 147c <hw_dsp_apply>
    32dc:	0144a603          	lw	a2,20(s1)
    32e0:	0104a503          	lw	a0,16(s1)
    32e4:	00000593          	li	a1,0
    32e8:	fffff097          	auipc	ra,0xfffff
    32ec:	fb0080e7          	jalr	-80(ra) # 2298 <draw_player_status>
    32f0:	00800513          	li	a0,8
    32f4:	ffffe097          	auipc	ra,0xffffe
    32f8:	484080e7          	jalr	1156(ra) # 1778 <input_pressed>
    32fc:	08050263          	beqz	a0,3380 <run_audio_player+0xbb4>
    3300:	0104a503          	lw	a0,16(s1)
    3304:	00700793          	li	a5,7
    3308:	06a7cc63          	blt	a5,a0,3380 <run_audio_player+0xbb4>
    330c:	00150513          	addi	a0,a0,1
    3310:	0144a603          	lw	a2,20(s1)
    3314:	00a4a823          	sw	a0,16(s1)
    3318:	00000593          	li	a1,0
    331c:	fffff097          	auipc	ra,0xfffff
    3320:	f7c080e7          	jalr	-132(ra) # 2298 <draw_player_status>
    3324:	00100a13          	li	s4,1
    3328:	eedff06f          	j	3214 <run_audio_player+0xa48>
    332c:	00200513          	li	a0,2
    3330:	ffffe097          	auipc	ra,0xffffe
    3334:	45c080e7          	jalr	1116(ra) # 178c <input_released>
    3338:	fa050ce3          	beqz	a0,32f0 <run_audio_player+0xb24>
    333c:	037c8e63          	beq	s9,s7,3378 <run_audio_player+0xbac>
    3340:	fffff097          	auipc	ra,0xfffff
    3344:	40c080e7          	jalr	1036(ra) # 274c <player_clear_audio>
    3348:	00000513          	li	a0,0
    334c:	fffff097          	auipc	ra,0xfffff
    3350:	b9c080e7          	jalr	-1124(ra) # 1ee8 <draw_vu_meter>
    3354:	0144a603          	lw	a2,20(s1)
    3358:	0104a503          	lw	a0,16(s1)
    335c:	00100593          	li	a1,1
    3360:	00100b93          	li	s7,1
    3364:	fffff097          	auipc	ra,0xfffff
    3368:	f34080e7          	jalr	-204(ra) # 2298 <draw_player_status>
    336c:	1ff00793          	li	a5,511
    3370:	d167cae3          	blt	a5,s6,3084 <run_audio_player+0x8b8>
    3374:	bcdff06f          	j	2f40 <run_audio_player+0x774>
    3378:	00000c93          	li	s9,0
    337c:	f75ff06f          	j	32f0 <run_audio_player+0xb24>
    3380:	01000513          	li	a0,16
    3384:	ffffe097          	auipc	ra,0xffffe
    3388:	3f4080e7          	jalr	1012(ra) # 1778 <input_pressed>
    338c:	e80504e3          	beqz	a0,3214 <run_audio_player+0xa48>
    3390:	0104a503          	lw	a0,16(s1)
    3394:	e8a050e3          	blez	a0,3214 <run_audio_player+0xa48>
    3398:	fff50513          	addi	a0,a0,-1
    339c:	f75ff06f          	j	3310 <run_audio_player+0xb44>
    33a0:	00200b13          	li	s6,2
    33a4:	bb1ff06f          	j	2f54 <run_audio_player+0x788>
    33a8:	00200793          	li	a5,2
    33ac:	befb12e3          	bne	s6,a5,2f90 <run_audio_player+0x7c4>
    33b0:	00012783          	lw	a5,0(sp)
    33b4:	00f40533          	add	a0,s0,a5
    33b8:	00078593          	mv	a1,a5
    33bc:	fff50513          	addi	a0,a0,-1
    33c0:	bc5ff06f          	j	2f84 <run_audio_player+0x7b8>
    33c4:	00100a93          	li	s5,1
    33c8:	000a8b13          	mv	s6,s5
    33cc:	b89ff06f          	j	2f54 <run_audio_player+0x788>
    33d0:	00200a93          	li	s5,2
    33d4:	ff5ff06f          	j	33c8 <run_audio_player+0xbfc>

000033d8 <snd_mid>:
    33d8:	0000a7b7          	lui	a5,0xa
    33dc:	7287a783          	lw	a5,1832(a5) # a728 <SNDGEN>
    33e0:	00300713          	li	a4,3
    33e4:	00e7a023          	sw	a4,0(a5)
    33e8:	00008067          	ret

000033ec <draw_lab_row>:
    33ec:	fd010113          	addi	sp,sp,-48
    33f0:	03212023          	sw	s2,32(sp)
    33f4:	00151913          	slli	s2,a0,0x1
    33f8:	00a90933          	add	s2,s2,a0
    33fc:	01312e23          	sw	s3,28(sp)
    3400:	01512a23          	sw	s5,20(sp)
    3404:	01612823          	sw	s6,16(sp)
    3408:	00058a93          	mv	s5,a1
    340c:	00291913          	slli	s2,s2,0x2
    3410:	02112623          	sw	ra,44(sp)
    3414:	02812423          	sw	s0,40(sp)
    3418:	02912223          	sw	s1,36(sp)
    341c:	01412c23          	sw	s4,24(sp)
    3420:	00050993          	mv	s3,a0
    3424:	00060b13          	mv	s6,a2
    3428:	01290593          	addi	a1,s2,18
    342c:	080a8863          	beqz	s5,34bc <draw_lab_row+0xd0>
    3430:	00000a13          	li	s4,0
    3434:	01f00413          	li	s0,31
    3438:	00100493          	li	s1,1
    343c:	00040713          	mv	a4,s0
    3440:	00b00693          	li	a3,11
    3444:	07c00613          	li	a2,124
    3448:	00200513          	li	a0,2
    344c:	00b12623          	sw	a1,12(sp)
    3450:	ffffe097          	auipc	ra,0xffffe
    3454:	a00080e7          	jalr	-1536(ra) # e50 <gfx_rect>
    3458:	00c12583          	lw	a1,12(sp)
    345c:	000a8e63          	beqz	s5,3478 <draw_lab_row+0x8c>
    3460:	0ff00713          	li	a4,255
    3464:	00b00693          	li	a3,11
    3468:	07c00613          	li	a2,124
    346c:	00200513          	li	a0,2
    3470:	ffffe097          	auipc	ra,0xffffe
    3474:	a90080e7          	jalr	-1392(ra) # f00 <gfx_box>
    3478:	01490913          	addi	s2,s2,20
    347c:	00090593          	mv	a1,s2
    3480:	00500513          	li	a0,5
    3484:	00004097          	auipc	ra,0x4
    3488:	ab0080e7          	jalr	-1360(ra) # 6f34 <display_set_cursor>
    348c:	00040593          	mv	a1,s0
    3490:	000a0513          	mv	a0,s4
    3494:	00004097          	auipc	ra,0x4
    3498:	ab4080e7          	jalr	-1356(ra) # 6f48 <display_set_front_back_color>
    349c:	00500793          	li	a5,5
    34a0:	2937ee63          	bltu	a5,s3,373c <draw_lab_row+0x350>
    34a4:	0000b7b7          	lui	a5,0xb
    34a8:	d2478793          	addi	a5,a5,-732 # ad24 <s_pitch_periods+0x10>
    34ac:	00299993          	slli	s3,s3,0x2
    34b0:	00f989b3          	add	s3,s3,a5
    34b4:	0009a783          	lw	a5,0(s3)
    34b8:	00078067          	jr	a5
    34bc:	0ff00a13          	li	s4,255
    34c0:	00000413          	li	s0,0
    34c4:	0fc00493          	li	s1,252
    34c8:	f75ff06f          	j	343c <draw_lab_row+0x50>
    34cc:	0000b537          	lui	a0,0xb
    34d0:	ad850513          	addi	a0,a0,-1320 # aad8 <LEDS+0x39c>
    34d4:	00004097          	auipc	ra,0x4
    34d8:	d38080e7          	jalr	-712(ra) # 720c <printf>
    34dc:	01400593          	li	a1,20
    34e0:	04a00513          	li	a0,74
    34e4:	00004097          	auipc	ra,0x4
    34e8:	a50080e7          	jalr	-1456(ra) # 6f34 <display_set_cursor>
    34ec:	00040593          	mv	a1,s0
    34f0:	00048513          	mv	a0,s1
    34f4:	00004097          	auipc	ra,0x4
    34f8:	a54080e7          	jalr	-1452(ra) # 6f48 <display_set_front_back_color>
    34fc:	ffffe097          	auipc	ra,0xffffe
    3500:	008080e7          	jalr	8(ra) # 1504 <hw_dsp_get_dac>
    3504:	0000b7b7          	lui	a5,0xb
    3508:	00251513          	slli	a0,a0,0x2
    350c:	d8878793          	addi	a5,a5,-632 # ad88 <s_dac_names>
    3510:	00a787b3          	add	a5,a5,a0
    3514:	0007a583          	lw	a1,0(a5)
    3518:	0480006f          	j	3560 <draw_lab_row+0x174>
    351c:	0000b537          	lui	a0,0xb
    3520:	ae450513          	addi	a0,a0,-1308 # aae4 <LEDS+0x3a8>
    3524:	00004097          	auipc	ra,0x4
    3528:	ce8080e7          	jalr	-792(ra) # 720c <printf>
    352c:	02000593          	li	a1,32
    3530:	04a00513          	li	a0,74
    3534:	00004097          	auipc	ra,0x4
    3538:	a00080e7          	jalr	-1536(ra) # 6f34 <display_set_cursor>
    353c:	00040593          	mv	a1,s0
    3540:	00048513          	mv	a0,s1
    3544:	00004097          	auipc	ra,0x4
    3548:	a04080e7          	jalr	-1532(ra) # 6f48 <display_set_front_back_color>
    354c:	ffffe097          	auipc	ra,0xffffe
    3550:	fc4080e7          	jalr	-60(ra) # 1510 <hw_dsp_get_echo>
    3554:	04050063          	beqz	a0,3594 <draw_lab_row+0x1a8>
    3558:	0000b5b7          	lui	a1,0xb
    355c:	ac858593          	addi	a1,a1,-1336 # aac8 <LEDS+0x38c>
    3560:	0000a537          	lui	a0,0xa
    3564:	75050513          	addi	a0,a0,1872 # a750 <LEDS+0x14>
    3568:	02812403          	lw	s0,40(sp)
    356c:	02c12083          	lw	ra,44(sp)
    3570:	02412483          	lw	s1,36(sp)
    3574:	02012903          	lw	s2,32(sp)
    3578:	01c12983          	lw	s3,28(sp)
    357c:	01812a03          	lw	s4,24(sp)
    3580:	01412a83          	lw	s5,20(sp)
    3584:	01012b03          	lw	s6,16(sp)
    3588:	03010113          	addi	sp,sp,48
    358c:	00004317          	auipc	t1,0x4
    3590:	c8030067          	jr	-896(t1) # 720c <printf>
    3594:	0000b5b7          	lui	a1,0xb
    3598:	acc58593          	addi	a1,a1,-1332 # aacc <LEDS+0x390>
    359c:	fc5ff06f          	j	3560 <draw_lab_row+0x174>
    35a0:	0000b537          	lui	a0,0xb
    35a4:	af050513          	addi	a0,a0,-1296 # aaf0 <LEDS+0x3b4>
    35a8:	00004097          	auipc	ra,0x4
    35ac:	c64080e7          	jalr	-924(ra) # 720c <printf>
    35b0:	02c00593          	li	a1,44
    35b4:	04a00513          	li	a0,74
    35b8:	00004097          	auipc	ra,0x4
    35bc:	97c080e7          	jalr	-1668(ra) # 6f34 <display_set_cursor>
    35c0:	00040593          	mv	a1,s0
    35c4:	00048513          	mv	a0,s1
    35c8:	00004097          	auipc	ra,0x4
    35cc:	980080e7          	jalr	-1664(ra) # 6f48 <display_set_front_back_color>
    35d0:	ffffe097          	auipc	ra,0xffffe
    35d4:	f4c080e7          	jalr	-180(ra) # 151c <hw_dsp_get_pitch>
    35d8:	0000b7b7          	lui	a5,0xb
    35dc:	00251513          	slli	a0,a0,0x2
    35e0:	d7878793          	addi	a5,a5,-648 # ad78 <s_pitch_names>
    35e4:	f2dff06f          	j	3510 <draw_lab_row+0x124>
    35e8:	0000b537          	lui	a0,0xb
    35ec:	afc50513          	addi	a0,a0,-1284 # aafc <LEDS+0x3c0>
    35f0:	00004097          	auipc	ra,0x4
    35f4:	c1c080e7          	jalr	-996(ra) # 720c <printf>
    35f8:	03800593          	li	a1,56
    35fc:	04a00513          	li	a0,74
    3600:	00004097          	auipc	ra,0x4
    3604:	934080e7          	jalr	-1740(ra) # 6f34 <display_set_cursor>
    3608:	00040593          	mv	a1,s0
    360c:	00048513          	mv	a0,s1
    3610:	00004097          	auipc	ra,0x4
    3614:	938080e7          	jalr	-1736(ra) # 6f48 <display_set_front_back_color>
    3618:	ffffe097          	auipc	ra,0xffffe
    361c:	da0080e7          	jalr	-608(ra) # 13b8 <hw_fx_get_filter>
    3620:	0000b7b7          	lui	a5,0xb
    3624:	00251513          	slli	a0,a0,0x2
    3628:	d6878793          	addi	a5,a5,-664 # ad68 <s_filter_names>
    362c:	ee5ff06f          	j	3510 <draw_lab_row+0x124>
    3630:	0000b537          	lui	a0,0xb
    3634:	b0450513          	addi	a0,a0,-1276 # ab04 <LEDS+0x3c8>
    3638:	00004097          	auipc	ra,0x4
    363c:	bd4080e7          	jalr	-1068(ra) # 720c <printf>
    3640:	04400593          	li	a1,68
    3644:	04600513          	li	a0,70
    3648:	00004097          	auipc	ra,0x4
    364c:	8ec080e7          	jalr	-1812(ra) # 6f34 <display_set_cursor>
    3650:	00040593          	mv	a1,s0
    3654:	00048513          	mv	a0,s1
    3658:	00004097          	auipc	ra,0x4
    365c:	8f0080e7          	jalr	-1808(ra) # 6f48 <display_set_front_back_color>
    3660:	ffffe097          	auipc	ra,0xffffe
    3664:	d64080e7          	jalr	-668(ra) # 13c4 <hw_fx_get_dim>
    3668:	0000b7b7          	lui	a5,0xb
    366c:	00251513          	slli	a0,a0,0x2
    3670:	d5878793          	addi	a5,a5,-680 # ad58 <s_dim_names>
    3674:	00a787b3          	add	a5,a5,a0
    3678:	0007a583          	lw	a1,0(a5)
    367c:	00b12623          	sw	a1,12(sp)
    3680:	ffffe097          	auipc	ra,0xffffe
    3684:	d50080e7          	jalr	-688(ra) # 13d0 <hw_fx_get_invert>
    3688:	00c12583          	lw	a1,12(sp)
    368c:	04050063          	beqz	a0,36cc <draw_lab_row+0x2e0>
    3690:	0000b637          	lui	a2,0xb
    3694:	ad060613          	addi	a2,a2,-1328 # aad0 <LEDS+0x394>
    3698:	02812403          	lw	s0,40(sp)
    369c:	02c12083          	lw	ra,44(sp)
    36a0:	02412483          	lw	s1,36(sp)
    36a4:	02012903          	lw	s2,32(sp)
    36a8:	01c12983          	lw	s3,28(sp)
    36ac:	01812a03          	lw	s4,24(sp)
    36b0:	01412a83          	lw	s5,20(sp)
    36b4:	01012b03          	lw	s6,16(sp)
    36b8:	0000b537          	lui	a0,0xb
    36bc:	b0c50513          	addi	a0,a0,-1268 # ab0c <LEDS+0x3d0>
    36c0:	03010113          	addi	sp,sp,48
    36c4:	00004317          	auipc	t1,0x4
    36c8:	b4830067          	jr	-1208(t1) # 720c <printf>
    36cc:	0000b637          	lui	a2,0xb
    36d0:	ad460613          	addi	a2,a2,-1324 # aad4 <LEDS+0x398>
    36d4:	fc5ff06f          	j	3698 <draw_lab_row+0x2ac>
    36d8:	0000b537          	lui	a0,0xb
    36dc:	b1450513          	addi	a0,a0,-1260 # ab14 <LEDS+0x3d8>
    36e0:	00004097          	auipc	ra,0x4
    36e4:	b2c080e7          	jalr	-1236(ra) # 720c <printf>
    36e8:	05000593          	li	a1,80
    36ec:	04400513          	li	a0,68
    36f0:	00004097          	auipc	ra,0x4
    36f4:	844080e7          	jalr	-1980(ra) # 6f34 <display_set_cursor>
    36f8:	00048513          	mv	a0,s1
    36fc:	00040593          	mv	a1,s0
    3700:	00004097          	auipc	ra,0x4
    3704:	848080e7          	jalr	-1976(ra) # 6f48 <display_set_front_back_color>
    3708:	02812403          	lw	s0,40(sp)
    370c:	02c12083          	lw	ra,44(sp)
    3710:	02412483          	lw	s1,36(sp)
    3714:	02012903          	lw	s2,32(sp)
    3718:	01c12983          	lw	s3,28(sp)
    371c:	01812a03          	lw	s4,24(sp)
    3720:	01412a83          	lw	s5,20(sp)
    3724:	01012b03          	lw	s6,16(sp)
    3728:	0000b537          	lui	a0,0xb
    372c:	b2050513          	addi	a0,a0,-1248 # ab20 <LEDS+0x3e4>
    3730:	03010113          	addi	sp,sp,48
    3734:	00004317          	auipc	t1,0x4
    3738:	ad830067          	jr	-1320(t1) # 720c <printf>
    373c:	0000b537          	lui	a0,0xb
    3740:	b2850513          	addi	a0,a0,-1240 # ab28 <LEDS+0x3ec>
    3744:	00004097          	auipc	ra,0x4
    3748:	ac8080e7          	jalr	-1336(ra) # 720c <printf>
    374c:	00090593          	mv	a1,s2
    3750:	03800513          	li	a0,56
    3754:	00003097          	auipc	ra,0x3
    3758:	7e0080e7          	jalr	2016(ra) # 6f34 <display_set_cursor>
    375c:	000b1463          	bnez	s6,3764 <draw_lab_row+0x378>
    3760:	0f000493          	li	s1,240
    3764:	00040593          	mv	a1,s0
    3768:	00048513          	mv	a0,s1
    376c:	00003097          	auipc	ra,0x3
    3770:	7dc080e7          	jalr	2012(ra) # 6f48 <display_set_front_back_color>
    3774:	0000b537          	lui	a0,0xb
    3778:	000b0593          	mv	a1,s6
    377c:	b3050513          	addi	a0,a0,-1232 # ab30 <LEDS+0x3f4>
    3780:	de9ff06f          	j	3568 <draw_lab_row+0x17c>

00003784 <run_hw_lab>:
    3784:	fc010113          	addi	sp,sp,-64
    3788:	07e00513          	li	a0,126
    378c:	02112e23          	sw	ra,60(sp)
    3790:	03212823          	sw	s2,48(sp)
    3794:	01712e23          	sw	s7,28(sp)
    3798:	02812c23          	sw	s0,56(sp)
    379c:	02912a23          	sw	s1,52(sp)
    37a0:	03312623          	sw	s3,44(sp)
    37a4:	03412423          	sw	s4,40(sp)
    37a8:	03512223          	sw	s5,36(sp)
    37ac:	03612023          	sw	s6,32(sp)
    37b0:	01812c23          	sw	s8,24(sp)
    37b4:	ffffe097          	auipc	ra,0xffffe
    37b8:	0a4080e7          	jalr	164(ra) # 1858 <input_wait_release>
    37bc:	00000513          	li	a0,0
    37c0:	ffffd097          	auipc	ra,0xffffd
    37c4:	4f0080e7          	jalr	1264(ra) # cb0 <gfx_clear>
    37c8:	0000a7b7          	lui	a5,0xa
    37cc:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    37d0:	0e300713          	li	a4,227
    37d4:	00f00693          	li	a3,15
    37d8:	0007a023          	sw	zero,0(a5)
    37dc:	08000613          	li	a2,128
    37e0:	00000593          	li	a1,0
    37e4:	00000513          	li	a0,0
    37e8:	00078b93          	mv	s7,a5
    37ec:	ffffd097          	auipc	ra,0xffffd
    37f0:	664080e7          	jalr	1636(ra) # e50 <gfx_rect>
    37f4:	0000b737          	lui	a4,0xb
    37f8:	b3470713          	addi	a4,a4,-1228 # ab34 <LEDS+0x3f8>
    37fc:	0e300693          	li	a3,227
    3800:	0ff00613          	li	a2,255
    3804:	00400593          	li	a1,4
    3808:	00e00513          	li	a0,14
    380c:	ffffe097          	auipc	ra,0xffffe
    3810:	910080e7          	jalr	-1776(ra) # 111c <gfx_text>
    3814:	0e000713          	li	a4,224
    3818:	00500693          	li	a3,5
    381c:	01800613          	li	a2,24
    3820:	06800593          	li	a1,104
    3824:	00400513          	li	a0,4
    3828:	ffffd097          	auipc	ra,0xffffd
    382c:	628080e7          	jalr	1576(ra) # e50 <gfx_rect>
    3830:	01c00713          	li	a4,28
    3834:	00070513          	mv	a0,a4
    3838:	00500693          	li	a3,5
    383c:	01800613          	li	a2,24
    3840:	06800593          	li	a1,104
    3844:	ffffd097          	auipc	ra,0xffffd
    3848:	60c080e7          	jalr	1548(ra) # e50 <gfx_rect>
    384c:	00300713          	li	a4,3
    3850:	00500693          	li	a3,5
    3854:	01800613          	li	a2,24
    3858:	06800593          	li	a1,104
    385c:	03400513          	li	a0,52
    3860:	ffffd097          	auipc	ra,0xffffd
    3864:	5f0080e7          	jalr	1520(ra) # e50 <gfx_rect>
    3868:	0fc00713          	li	a4,252
    386c:	00500693          	li	a3,5
    3870:	01800613          	li	a2,24
    3874:	06800593          	li	a1,104
    3878:	04c00513          	li	a0,76
    387c:	ffffd097          	auipc	ra,0xffffd
    3880:	5d4080e7          	jalr	1492(ra) # e50 <gfx_rect>
    3884:	01f00713          	li	a4,31
    3888:	00500693          	li	a3,5
    388c:	01800613          	li	a2,24
    3890:	06800593          	li	a1,104
    3894:	06400513          	li	a0,100
    3898:	ffffd097          	auipc	ra,0xffffd
    389c:	5b8080e7          	jalr	1464(ra) # e50 <gfx_rect>
    38a0:	00100713          	li	a4,1
    38a4:	01100693          	li	a3,17
    38a8:	08000613          	li	a2,128
    38ac:	06f00593          	li	a1,111
    38b0:	00000513          	li	a0,0
    38b4:	ffffd097          	auipc	ra,0xffffd
    38b8:	59c080e7          	jalr	1436(ra) # e50 <gfx_rect>
    38bc:	0e300693          	li	a3,227
    38c0:	08000613          	li	a2,128
    38c4:	06f00593          	li	a1,111
    38c8:	00000513          	li	a0,0
    38cc:	ffffd097          	auipc	ra,0xffffd
    38d0:	47c080e7          	jalr	1148(ra) # d48 <gfx_hline>
    38d4:	0000b737          	lui	a4,0xb
    38d8:	b4470713          	addi	a4,a4,-1212 # ab44 <LEDS+0x408>
    38dc:	00100693          	li	a3,1
    38e0:	0b600613          	li	a2,182
    38e4:	07400593          	li	a1,116
    38e8:	00300513          	li	a0,3
    38ec:	ffffe097          	auipc	ra,0xffffe
    38f0:	830080e7          	jalr	-2000(ra) # 111c <gfx_text>
    38f4:	000117b7          	lui	a5,0x11
    38f8:	0007a903          	lw	s2,0(a5) # 11000 <__stacktop+0x1000>
    38fc:	c0002af3          	rdcycle	s5
    3900:	00000413          	li	s0,0
    3904:	00700493          	li	s1,7
    3908:	00143593          	seqz	a1,s0
    390c:	00040513          	mv	a0,s0
    3910:	00090613          	mv	a2,s2
    3914:	00140413          	addi	s0,s0,1
    3918:	00000097          	auipc	ra,0x0
    391c:	ad4080e7          	jalr	-1324(ra) # 33ec <draw_lab_row>
    3920:	fe9414e3          	bne	s0,s1,3908 <run_hw_lab+0x184>
    3924:	0000a7b7          	lui	a5,0xa
    3928:	7287a983          	lw	s3,1832(a5) # a728 <SNDGEN>
    392c:	0000ba37          	lui	s4,0xb
    3930:	00000493          	li	s1,0
    3934:	d3ca0a13          	addi	s4,s4,-708 # ad3c <s_pitch_periods+0x28>
    3938:	ffffe097          	auipc	ra,0xffffe
    393c:	c68080e7          	jalr	-920(ra) # 15a0 <input_update>
    3940:	00400513          	li	a0,4
    3944:	ffffe097          	auipc	ra,0xffffe
    3948:	e34080e7          	jalr	-460(ra) # 1778 <input_pressed>
    394c:	04050663          	beqz	a0,3998 <run_hw_lab+0x214>
    3950:	00100793          	li	a5,1
    3954:	00f9a023          	sw	a5,0(s3)
    3958:	ffffe097          	auipc	ra,0xffffe
    395c:	b08080e7          	jalr	-1272(ra) # 1460 <hw_fx_clear_shake>
    3960:	03812403          	lw	s0,56(sp)
    3964:	03c12083          	lw	ra,60(sp)
    3968:	03412483          	lw	s1,52(sp)
    396c:	03012903          	lw	s2,48(sp)
    3970:	02c12983          	lw	s3,44(sp)
    3974:	02812a03          	lw	s4,40(sp)
    3978:	02412a83          	lw	s5,36(sp)
    397c:	02012b03          	lw	s6,32(sp)
    3980:	01c12b83          	lw	s7,28(sp)
    3984:	01812c03          	lw	s8,24(sp)
    3988:	00400513          	li	a0,4
    398c:	04010113          	addi	sp,sp,64
    3990:	ffffe317          	auipc	t1,0xffffe
    3994:	ec830067          	jr	-312(t1) # 1858 <input_wait_release>
    3998:	01000513          	li	a0,16
    399c:	ffffe097          	auipc	ra,0xffffe
    39a0:	ddc080e7          	jalr	-548(ra) # 1778 <input_pressed>
    39a4:	08050463          	beqz	a0,3a2c <run_hw_lab+0x2a8>
    39a8:	00700593          	li	a1,7
    39ac:	00148513          	addi	a0,s1,1
    39b0:	00003097          	auipc	ra,0x3
    39b4:	21c080e7          	jalr	540(ra) # 6bcc <__modsi3>
    39b8:	00050413          	mv	s0,a0
    39bc:	00090613          	mv	a2,s2
    39c0:	00000593          	li	a1,0
    39c4:	00048513          	mv	a0,s1
    39c8:	00000097          	auipc	ra,0x0
    39cc:	a24080e7          	jalr	-1500(ra) # 33ec <draw_lab_row>
    39d0:	00090613          	mv	a2,s2
    39d4:	00100593          	li	a1,1
    39d8:	00040513          	mv	a0,s0
    39dc:	00000097          	auipc	ra,0x0
    39e0:	a10080e7          	jalr	-1520(ra) # 33ec <draw_lab_row>
    39e4:	00100793          	li	a5,1
    39e8:	00f9a023          	sw	a5,0(s3)
    39ec:	00040493          	mv	s1,s0
    39f0:	c0002773          	rdcycle	a4
    39f4:	000257b7          	lui	a5,0x25
    39f8:	41570733          	sub	a4,a4,s5
    39fc:	9ef78793          	addi	a5,a5,-1553 # 249ef <__stacktop+0x149ef>
    3a00:	f2e7fce3          	bgeu	a5,a4,3938 <run_hw_lab+0x1b4>
    3a04:	c0002af3          	rdcycle	s5
    3a08:	000117b7          	lui	a5,0x11
    3a0c:	0007a903          	lw	s2,0(a5) # 11000 <__stacktop+0x1000>
    3a10:	ffa48593          	addi	a1,s1,-6
    3a14:	0015b593          	seqz	a1,a1
    3a18:	00090613          	mv	a2,s2
    3a1c:	00600513          	li	a0,6
    3a20:	00000097          	auipc	ra,0x0
    3a24:	9cc080e7          	jalr	-1588(ra) # 33ec <draw_lab_row>
    3a28:	f11ff06f          	j	3938 <run_hw_lab+0x1b4>
    3a2c:	00800513          	li	a0,8
    3a30:	ffffe097          	auipc	ra,0xffffe
    3a34:	d48080e7          	jalr	-696(ra) # 1778 <input_pressed>
    3a38:	04050663          	beqz	a0,3a84 <run_hw_lab+0x300>
    3a3c:	00700593          	li	a1,7
    3a40:	00648513          	addi	a0,s1,6
    3a44:	00003097          	auipc	ra,0x3
    3a48:	188080e7          	jalr	392(ra) # 6bcc <__modsi3>
    3a4c:	00050413          	mv	s0,a0
    3a50:	00090613          	mv	a2,s2
    3a54:	00048513          	mv	a0,s1
    3a58:	00000593          	li	a1,0
    3a5c:	00000097          	auipc	ra,0x0
    3a60:	990080e7          	jalr	-1648(ra) # 33ec <draw_lab_row>
    3a64:	00090613          	mv	a2,s2
    3a68:	00100593          	li	a1,1
    3a6c:	00040513          	mv	a0,s0
    3a70:	00000097          	auipc	ra,0x0
    3a74:	97c080e7          	jalr	-1668(ra) # 33ec <draw_lab_row>
    3a78:	00000097          	auipc	ra,0x0
    3a7c:	960080e7          	jalr	-1696(ra) # 33d8 <snd_mid>
    3a80:	f6dff06f          	j	39ec <run_hw_lab+0x268>
    3a84:	02000513          	li	a0,32
    3a88:	ffffe097          	auipc	ra,0xffffe
    3a8c:	cf0080e7          	jalr	-784(ra) # 1778 <input_pressed>
    3a90:	04050463          	beqz	a0,3ad8 <run_hw_lab+0x354>
    3a94:	02000513          	li	a0,32
    3a98:	ffffe097          	auipc	ra,0xffffe
    3a9c:	ce0080e7          	jalr	-800(ra) # 1778 <input_pressed>
    3aa0:	00153413          	seqz	s0,a0
    3aa4:	00200513          	li	a0,2
    3aa8:	ffffe097          	auipc	ra,0xffffe
    3aac:	cd0080e7          	jalr	-816(ra) # 1778 <input_pressed>
    3ab0:	00141413          	slli	s0,s0,0x1
    3ab4:	00600793          	li	a5,6
    3ab8:	fff40413          	addi	s0,s0,-1
    3abc:	0497f063          	bgeu	a5,s1,3afc <run_hw_lab+0x378>
    3ac0:	00090613          	mv	a2,s2
    3ac4:	00100593          	li	a1,1
    3ac8:	00048513          	mv	a0,s1
    3acc:	00000097          	auipc	ra,0x0
    3ad0:	920080e7          	jalr	-1760(ra) # 33ec <draw_lab_row>
    3ad4:	f1dff06f          	j	39f0 <run_hw_lab+0x26c>
    3ad8:	04000513          	li	a0,64
    3adc:	ffffe097          	auipc	ra,0xffffe
    3ae0:	c9c080e7          	jalr	-868(ra) # 1778 <input_pressed>
    3ae4:	fa0518e3          	bnez	a0,3a94 <run_hw_lab+0x310>
    3ae8:	00200513          	li	a0,2
    3aec:	ffffe097          	auipc	ra,0xffffe
    3af0:	c8c080e7          	jalr	-884(ra) # 1778 <input_pressed>
    3af4:	fa0510e3          	bnez	a0,3a94 <run_hw_lab+0x310>
    3af8:	ef9ff06f          	j	39f0 <run_hw_lab+0x26c>
    3afc:	00249793          	slli	a5,s1,0x2
    3b00:	014787b3          	add	a5,a5,s4
    3b04:	0007a783          	lw	a5,0(a5)
    3b08:	00078067          	jr	a5
    3b0c:	ffffe097          	auipc	ra,0xffffe
    3b10:	9f8080e7          	jalr	-1544(ra) # 1504 <hw_dsp_get_dac>
    3b14:	00140413          	addi	s0,s0,1
    3b18:	00050b13          	mv	s6,a0
    3b1c:	00143413          	seqz	s0,s0
    3b20:	ffffe097          	auipc	ra,0xffffe
    3b24:	9f0080e7          	jalr	-1552(ra) # 1510 <hw_dsp_get_echo>
    3b28:	00050c13          	mv	s8,a0
    3b2c:	00140413          	addi	s0,s0,1
    3b30:	ffffe097          	auipc	ra,0xffffe
    3b34:	9ec080e7          	jalr	-1556(ra) # 151c <hw_dsp_get_pitch>
    3b38:	00a12623          	sw	a0,12(sp)
    3b3c:	00300593          	li	a1,3
    3b40:	008b0533          	add	a0,s6,s0
    3b44:	00003097          	auipc	ra,0x3
    3b48:	088080e7          	jalr	136(ra) # 6bcc <__modsi3>
    3b4c:	00c12603          	lw	a2,12(sp)
    3b50:	000c0593          	mv	a1,s8
    3b54:	ffffe097          	auipc	ra,0xffffe
    3b58:	928080e7          	jalr	-1752(ra) # 147c <hw_dsp_apply>
    3b5c:	911277b7          	lui	a5,0x91127
    3b60:	ef978793          	addi	a5,a5,-263 # 91126ef9 <__stacktop+0x91116ef9>
    3b64:	00f9a023          	sw	a5,0(s3)
    3b68:	f59ff06f          	j	3ac0 <run_hw_lab+0x33c>
    3b6c:	ffffe097          	auipc	ra,0xffffe
    3b70:	998080e7          	jalr	-1640(ra) # 1504 <hw_dsp_get_dac>
    3b74:	00050413          	mv	s0,a0
    3b78:	ffffe097          	auipc	ra,0xffffe
    3b7c:	998080e7          	jalr	-1640(ra) # 1510 <hw_dsp_get_echo>
    3b80:	00050b13          	mv	s6,a0
    3b84:	ffffe097          	auipc	ra,0xffffe
    3b88:	998080e7          	jalr	-1640(ra) # 151c <hw_dsp_get_pitch>
    3b8c:	00050613          	mv	a2,a0
    3b90:	001b3593          	seqz	a1,s6
    3b94:	00040513          	mv	a0,s0
    3b98:	ffffe097          	auipc	ra,0xffffe
    3b9c:	8e4080e7          	jalr	-1820(ra) # 147c <hw_dsp_apply>
    3ba0:	00000097          	auipc	ra,0x0
    3ba4:	838080e7          	jalr	-1992(ra) # 33d8 <snd_mid>
    3ba8:	f19ff06f          	j	3ac0 <run_hw_lab+0x33c>
    3bac:	ffffe097          	auipc	ra,0xffffe
    3bb0:	970080e7          	jalr	-1680(ra) # 151c <hw_dsp_get_pitch>
    3bb4:	fff00793          	li	a5,-1
    3bb8:	00050c13          	mv	s8,a0
    3bbc:	00100b13          	li	s6,1
    3bc0:	00f41463          	bne	s0,a5,3bc8 <run_hw_lab+0x444>
    3bc4:	00300b13          	li	s6,3
    3bc8:	ffffe097          	auipc	ra,0xffffe
    3bcc:	93c080e7          	jalr	-1732(ra) # 1504 <hw_dsp_get_dac>
    3bd0:	00050413          	mv	s0,a0
    3bd4:	ffffe097          	auipc	ra,0xffffe
    3bd8:	93c080e7          	jalr	-1732(ra) # 1510 <hw_dsp_get_echo>
    3bdc:	800007b7          	lui	a5,0x80000
    3be0:	016c0633          	add	a2,s8,s6
    3be4:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
    3be8:	00f67633          	and	a2,a2,a5
    3bec:	00050593          	mv	a1,a0
    3bf0:	fa0652e3          	bgez	a2,3b94 <run_hw_lab+0x410>
    3bf4:	fff60613          	addi	a2,a2,-1
    3bf8:	ffc66613          	ori	a2,a2,-4
    3bfc:	00160613          	addi	a2,a2,1
    3c00:	f95ff06f          	j	3b94 <run_hw_lab+0x410>
    3c04:	ffffd097          	auipc	ra,0xffffd
    3c08:	7b4080e7          	jalr	1972(ra) # 13b8 <hw_fx_get_filter>
    3c0c:	fff00793          	li	a5,-1
    3c10:	00050c13          	mv	s8,a0
    3c14:	00100b13          	li	s6,1
    3c18:	00f41463          	bne	s0,a5,3c20 <run_hw_lab+0x49c>
    3c1c:	00048b13          	mv	s6,s1
    3c20:	ffffd097          	auipc	ra,0xffffd
    3c24:	7a4080e7          	jalr	1956(ra) # 13c4 <hw_fx_get_dim>
    3c28:	00a12623          	sw	a0,12(sp)
    3c2c:	ffffd097          	auipc	ra,0xffffd
    3c30:	7a4080e7          	jalr	1956(ra) # 13d0 <hw_fx_get_invert>
    3c34:	80000737          	lui	a4,0x80000
    3c38:	016c07b3          	add	a5,s8,s6
    3c3c:	00370713          	addi	a4,a4,3 # 80000003 <__stacktop+0x7fff0003>
    3c40:	00050613          	mv	a2,a0
    3c44:	00e7f533          	and	a0,a5,a4
    3c48:	00c12583          	lw	a1,12(sp)
    3c4c:	00055863          	bgez	a0,3c5c <run_hw_lab+0x4d8>
    3c50:	fff50513          	addi	a0,a0,-1
    3c54:	ffc56513          	ori	a0,a0,-4
    3c58:	00150513          	addi	a0,a0,1
    3c5c:	ffffd097          	auipc	ra,0xffffd
    3c60:	728080e7          	jalr	1832(ra) # 1384 <hw_fx_set_base>
    3c64:	f3dff06f          	j	3ba0 <run_hw_lab+0x41c>
    3c68:	02050a63          	beqz	a0,3c9c <run_hw_lab+0x518>
    3c6c:	ffffd097          	auipc	ra,0xffffd
    3c70:	74c080e7          	jalr	1868(ra) # 13b8 <hw_fx_get_filter>
    3c74:	00050413          	mv	s0,a0
    3c78:	ffffd097          	auipc	ra,0xffffd
    3c7c:	74c080e7          	jalr	1868(ra) # 13c4 <hw_fx_get_dim>
    3c80:	00a12623          	sw	a0,12(sp)
    3c84:	ffffd097          	auipc	ra,0xffffd
    3c88:	74c080e7          	jalr	1868(ra) # 13d0 <hw_fx_get_invert>
    3c8c:	00c12583          	lw	a1,12(sp)
    3c90:	00153613          	seqz	a2,a0
    3c94:	00040513          	mv	a0,s0
    3c98:	fc5ff06f          	j	3c5c <run_hw_lab+0x4d8>
    3c9c:	ffffd097          	auipc	ra,0xffffd
    3ca0:	728080e7          	jalr	1832(ra) # 13c4 <hw_fx_get_dim>
    3ca4:	fff00793          	li	a5,-1
    3ca8:	00050c13          	mv	s8,a0
    3cac:	00100b13          	li	s6,1
    3cb0:	00f41463          	bne	s0,a5,3cb8 <run_hw_lab+0x534>
    3cb4:	00300b13          	li	s6,3
    3cb8:	ffffd097          	auipc	ra,0xffffd
    3cbc:	700080e7          	jalr	1792(ra) # 13b8 <hw_fx_get_filter>
    3cc0:	00050413          	mv	s0,a0
    3cc4:	ffffd097          	auipc	ra,0xffffd
    3cc8:	70c080e7          	jalr	1804(ra) # 13d0 <hw_fx_get_invert>
    3ccc:	800007b7          	lui	a5,0x80000
    3cd0:	016c05b3          	add	a1,s8,s6
    3cd4:	00378793          	addi	a5,a5,3 # 80000003 <__stacktop+0x7fff0003>
    3cd8:	00f5f5b3          	and	a1,a1,a5
    3cdc:	00050613          	mv	a2,a0
    3ce0:	fa05dae3          	bgez	a1,3c94 <run_hw_lab+0x510>
    3ce4:	fff58593          	addi	a1,a1,-1
    3ce8:	ffc5e593          	ori	a1,a1,-4
    3cec:	00158593          	addi	a1,a1,1
    3cf0:	fa5ff06f          	j	3c94 <run_hw_lab+0x510>
    3cf4:	02050263          	beqz	a0,3d18 <run_hw_lab+0x594>
    3cf8:	922a07b7          	lui	a5,0x922a0
    3cfc:	64078793          	addi	a5,a5,1600 # 922a0640 <__stacktop+0x92290640>
    3d00:	00f9a023          	sw	a5,0(s3)
    3d04:	00100593          	li	a1,1
    3d08:	14000513          	li	a0,320
    3d0c:	ffffd097          	auipc	ra,0xffffd
    3d10:	6d0080e7          	jalr	1744(ra) # 13dc <hw_fx_shake>
    3d14:	dadff06f          	j	3ac0 <run_hw_lab+0x33c>
    3d18:	fff00793          	li	a5,-1
    3d1c:	00f41663          	bne	s0,a5,3d28 <run_hw_lab+0x5a4>
    3d20:	941677b7          	lui	a5,0x94167
    3d24:	e3dff06f          	j	3b60 <run_hw_lab+0x3dc>
    3d28:	981657b7          	lui	a5,0x98165
    3d2c:	a1878793          	addi	a5,a5,-1512 # 98164a18 <__stacktop+0x98154a18>
    3d30:	e35ff06f          	j	3b64 <run_hw_lab+0x3e0>
    3d34:	000117b7          	lui	a5,0x11
    3d38:	0007a903          	lw	s2,0(a5) # 11000 <__stacktop+0x1000>
    3d3c:	0ff97793          	zext.b	a5,s2
    3d40:	00fba023          	sw	a5,0(s7)
    3d44:	e5dff06f          	j	3ba0 <run_hw_lab+0x41c>

00003d48 <dvd_draw_bg_rect>:
    3d48:	fe010113          	addi	sp,sp,-32
    3d4c:	00812c23          	sw	s0,24(sp)
    3d50:	00b12623          	sw	a1,12(sp)
    3d54:	00050413          	mv	s0,a0
    3d58:	00c12423          	sw	a2,8(sp)
    3d5c:	00d12223          	sw	a3,4(sp)
    3d60:	00112e23          	sw	ra,28(sp)
    3d64:	00003097          	auipc	ra,0x3
    3d68:	1c4080e7          	jalr	452(ra) # 6f28 <display_framebuffer>
    3d6c:	00c12583          	lw	a1,12(sp)
    3d70:	00812603          	lw	a2,8(sp)
    3d74:	fff44813          	not	a6,s0
    3d78:	41f85813          	srai	a6,a6,0x1f
    3d7c:	fff5c793          	not	a5,a1
    3d80:	01047833          	and	a6,s0,a6
    3d84:	41f7d793          	srai	a5,a5,0x1f
    3d88:	00c40433          	add	s0,s0,a2
    3d8c:	08000713          	li	a4,128
    3d90:	00412683          	lw	a3,4(sp)
    3d94:	00f5f7b3          	and	a5,a1,a5
    3d98:	00875463          	bge	a4,s0,3da0 <dvd_draw_bg_rect+0x58>
    3d9c:	00070413          	mv	s0,a4
    3da0:	00d585b3          	add	a1,a1,a3
    3da4:	00b75463          	bge	a4,a1,3dac <dvd_draw_bg_rect+0x64>
    3da8:	08000593          	li	a1,128
    3dac:	00700893          	li	a7,7
    3db0:	00b7ca63          	blt	a5,a1,3dc4 <dvd_draw_bg_rect+0x7c>
    3db4:	01c12083          	lw	ra,28(sp)
    3db8:	01812403          	lw	s0,24(sp)
    3dbc:	02010113          	addi	sp,sp,32
    3dc0:	00008067          	ret
    3dc4:	00100713          	li	a4,1
    3dc8:	00f8da63          	bge	a7,a5,3ddc <dvd_draw_bg_rect+0x94>
    3dcc:	ff878713          	addi	a4,a5,-8
    3dd0:	40575713          	srai	a4,a4,0x5
    3dd4:	00271693          	slli	a3,a4,0x2
    3dd8:	00d70733          	add	a4,a4,a3
    3ddc:	00080693          	mv	a3,a6
    3de0:	00f50333          	add	t1,a0,a5
    3de4:	0086c663          	blt	a3,s0,3df0 <dvd_draw_bg_rect+0xa8>
    3de8:	00178793          	addi	a5,a5,1
    3dec:	fc5ff06f          	j	3db0 <dvd_draw_bg_rect+0x68>
    3df0:	00769613          	slli	a2,a3,0x7
    3df4:	00c30633          	add	a2,t1,a2
    3df8:	00e60023          	sb	a4,0(a2)
    3dfc:	00168693          	addi	a3,a3,1
    3e00:	fe5ff06f          	j	3de4 <dvd_draw_bg_rect+0x9c>

00003e04 <dvd_draw_hud>:
    3e04:	ff010113          	addi	sp,sp,-16
    3e08:	00812423          	sw	s0,8(sp)
    3e0c:	00912223          	sw	s1,4(sp)
    3e10:	01212023          	sw	s2,0(sp)
    3e14:	00100713          	li	a4,1
    3e18:	00800693          	li	a3,8
    3e1c:	00050413          	mv	s0,a0
    3e20:	00058493          	mv	s1,a1
    3e24:	00060913          	mv	s2,a2
    3e28:	00000593          	li	a1,0
    3e2c:	08000613          	li	a2,128
    3e30:	00000513          	li	a0,0
    3e34:	00112623          	sw	ra,12(sp)
    3e38:	ffffd097          	auipc	ra,0xffffd
    3e3c:	018080e7          	jalr	24(ra) # e50 <gfx_rect>
    3e40:	00000593          	li	a1,0
    3e44:	00200513          	li	a0,2
    3e48:	00003097          	auipc	ra,0x3
    3e4c:	0ec080e7          	jalr	236(ra) # 6f34 <display_set_cursor>
    3e50:	00100593          	li	a1,1
    3e54:	0fc00513          	li	a0,252
    3e58:	00003097          	auipc	ra,0x3
    3e5c:	0f0080e7          	jalr	240(ra) # 6f48 <display_set_front_back_color>
    3e60:	0000b537          	lui	a0,0xb
    3e64:	00048613          	mv	a2,s1
    3e68:	00040593          	mv	a1,s0
    3e6c:	bc450513          	addi	a0,a0,-1084 # abc4 <LEDS+0x488>
    3e70:	00003097          	auipc	ra,0x3
    3e74:	39c080e7          	jalr	924(ra) # 720c <printf>
    3e78:	00000593          	li	a1,0
    3e7c:	06000513          	li	a0,96
    3e80:	00003097          	auipc	ra,0x3
    3e84:	0b4080e7          	jalr	180(ra) # 6f34 <display_set_cursor>
    3e88:	00100593          	li	a1,1
    3e8c:	01f00513          	li	a0,31
    3e90:	00003097          	auipc	ra,0x3
    3e94:	0b8080e7          	jalr	184(ra) # 6f48 <display_set_front_back_color>
    3e98:	00812403          	lw	s0,8(sp)
    3e9c:	00c12083          	lw	ra,12(sp)
    3ea0:	00412483          	lw	s1,4(sp)
    3ea4:	00090593          	mv	a1,s2
    3ea8:	00012903          	lw	s2,0(sp)
    3eac:	0000b537          	lui	a0,0xb
    3eb0:	bd450513          	addi	a0,a0,-1068 # abd4 <LEDS+0x498>
    3eb4:	01010113          	addi	sp,sp,16
    3eb8:	00003317          	auipc	t1,0x3
    3ebc:	35430067          	jr	852(t1) # 720c <printf>

00003ec0 <run_game_dvd>:
    3ec0:	fa010113          	addi	sp,sp,-96
    3ec4:	00a12623          	sw	a0,12(sp)
    3ec8:	07e00513          	li	a0,126
    3ecc:	04112e23          	sw	ra,92(sp)
    3ed0:	03a12823          	sw	s10,48(sp)
    3ed4:	04812c23          	sw	s0,88(sp)
    3ed8:	04912a23          	sw	s1,84(sp)
    3edc:	05212823          	sw	s2,80(sp)
    3ee0:	05312623          	sw	s3,76(sp)
    3ee4:	05412423          	sw	s4,72(sp)
    3ee8:	05512223          	sw	s5,68(sp)
    3eec:	05612023          	sw	s6,64(sp)
    3ef0:	03712e23          	sw	s7,60(sp)
    3ef4:	03812c23          	sw	s8,56(sp)
    3ef8:	03912a23          	sw	s9,52(sp)
    3efc:	03b12623          	sw	s11,44(sp)
    3f00:	ffffe097          	auipc	ra,0xffffe
    3f04:	958080e7          	jalr	-1704(ra) # 1858 <input_wait_release>
    3f08:	08000693          	li	a3,128
    3f0c:	00068613          	mv	a2,a3
    3f10:	00000593          	li	a1,0
    3f14:	00000513          	li	a0,0
    3f18:	00000097          	auipc	ra,0x0
    3f1c:	e30080e7          	jalr	-464(ra) # 3d48 <dvd_draw_bg_rect>
    3f20:	0000a7b7          	lui	a5,0xa
    3f24:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    3f28:	00c12583          	lw	a1,12(sp)
    3f2c:	01400613          	li	a2,20
    3f30:	0007a023          	sw	zero,0(a5)
    3f34:	00000513          	li	a0,0
    3f38:	00f12823          	sw	a5,16(sp)
    3f3c:	0000bd37          	lui	s10,0xb
    3f40:	00000097          	auipc	ra,0x0
    3f44:	ec4080e7          	jalr	-316(ra) # 3e04 <dvd_draw_hud>
    3f48:	bdcd0713          	addi	a4,s10,-1060 # abdc <LEDS+0x4a0>
    3f4c:	00000693          	li	a3,0
    3f50:	01f00613          	li	a2,31
    3f54:	00800593          	li	a1,8
    3f58:	00000513          	li	a0,0
    3f5c:	ffffd097          	auipc	ra,0xffffd
    3f60:	1c0080e7          	jalr	448(ra) # 111c <gfx_text>
    3f64:	c0002df3          	rdcycle	s11
    3f68:	0000a7b7          	lui	a5,0xa
    3f6c:	7287aa83          	lw	s5,1832(a5) # a728 <SNDGEN>
    3f70:	0000b7b7          	lui	a5,0xb
    3f74:	bec78793          	addi	a5,a5,-1044 # abec <LEDS+0x4b0>
    3f78:	00f12a23          	sw	a5,20(sp)
    3f7c:	0000a7b7          	lui	a5,0xa
    3f80:	00200b93          	li	s7,2
    3f84:	6f078793          	addi	a5,a5,1776 # a6f0 <s_dvd_colors>
    3f88:	00000c93          	li	s9,0
    3f8c:	01400413          	li	s0,20
    3f90:	00000b13          	li	s6,0
    3f94:	00000a13          	li	s4,0
    3f98:	00800993          	li	s3,8
    3f9c:	00000493          	li	s1,0
    3fa0:	000b8c13          	mv	s8,s7
    3fa4:	00f12c23          	sw	a5,24(sp)
    3fa8:	ffffd097          	auipc	ra,0xffffd
    3fac:	5f8080e7          	jalr	1528(ra) # 15a0 <input_update>
    3fb0:	00400513          	li	a0,4
    3fb4:	ffffd097          	auipc	ra,0xffffd
    3fb8:	7c4080e7          	jalr	1988(ra) # 1778 <input_pressed>
    3fbc:	2a051c63          	bnez	a0,4274 <run_game_dvd+0x3b4>
    3fc0:	00200513          	li	a0,2
    3fc4:	ffffd097          	auipc	ra,0xffffd
    3fc8:	7b4080e7          	jalr	1972(ra) # 1778 <input_pressed>
    3fcc:	06050663          	beqz	a0,4038 <run_game_dvd+0x178>
    3fd0:	00300793          	li	a5,3
    3fd4:	00faa023          	sw	a5,0(s5)
    3fd8:	00100913          	li	s2,1
    3fdc:	192c8c63          	beq	s9,s2,4174 <run_game_dvd+0x2b4>
    3fe0:	00000713          	li	a4,0
    3fe4:	01000693          	li	a3,16
    3fe8:	03400613          	li	a2,52
    3fec:	03800593          	li	a1,56
    3ff0:	02600513          	li	a0,38
    3ff4:	ffffd097          	auipc	ra,0xffffd
    3ff8:	e5c080e7          	jalr	-420(ra) # e50 <gfx_rect>
    3ffc:	0fc00713          	li	a4,252
    4000:	01000693          	li	a3,16
    4004:	03400613          	li	a2,52
    4008:	03800593          	li	a1,56
    400c:	02600513          	li	a0,38
    4010:	ffffd097          	auipc	ra,0xffffd
    4014:	ef0080e7          	jalr	-272(ra) # f00 <gfx_box>
    4018:	01412703          	lw	a4,20(sp)
    401c:	00000693          	li	a3,0
    4020:	0fc00613          	li	a2,252
    4024:	03c00593          	li	a1,60
    4028:	03200513          	li	a0,50
    402c:	ffffd097          	auipc	ra,0xffffd
    4030:	0f0080e7          	jalr	240(ra) # 111c <gfx_text>
    4034:	00090c93          	mv	s9,s2
    4038:	00800513          	li	a0,8
    403c:	ffffd097          	auipc	ra,0xffffd
    4040:	73c080e7          	jalr	1852(ra) # 1778 <input_pressed>
    4044:	16050e63          	beqz	a0,41c0 <run_game_dvd+0x300>
    4048:	00942793          	slti	a5,s0,9
    404c:	16079a63          	bnez	a5,41c0 <run_game_dvd+0x300>
    4050:	ffc40413          	addi	s0,s0,-4
    4054:	00300793          	li	a5,3
    4058:	00c12583          	lw	a1,12(sp)
    405c:	00faa023          	sw	a5,0(s5)
    4060:	00040613          	mv	a2,s0
    4064:	000a0513          	mv	a0,s4
    4068:	00000097          	auipc	ra,0x0
    406c:	d9c080e7          	jalr	-612(ra) # 3e04 <dvd_draw_hud>
    4070:	f20c9ce3          	bnez	s9,3fa8 <run_game_dvd+0xe8>
    4074:	c0002773          	rdcycle	a4
    4078:	00541793          	slli	a5,s0,0x5
    407c:	408787b3          	sub	a5,a5,s0
    4080:	00279793          	slli	a5,a5,0x2
    4084:	008787b3          	add	a5,a5,s0
    4088:	41b70733          	sub	a4,a4,s11
    408c:	00379793          	slli	a5,a5,0x3
    4090:	f0f76ce3          	bltu	a4,a5,3fa8 <run_game_dvd+0xe8>
    4094:	c0002df3          	rdcycle	s11
    4098:	00800693          	li	a3,8
    409c:	00048513          	mv	a0,s1
    40a0:	03c00613          	li	a2,60
    40a4:	00098593          	mv	a1,s3
    40a8:	00000097          	auipc	ra,0x0
    40ac:	ca0080e7          	jalr	-864(ra) # 3d48 <dvd_draw_bg_rect>
    40b0:	018484b3          	add	s1,s1,s8
    40b4:	04300793          	li	a5,67
    40b8:	1297d663          	bge	a5,s1,41e4 <run_game_dvd+0x324>
    40bc:	41800c33          	neg	s8,s8
    40c0:	00100913          	li	s2,1
    40c4:	04400493          	li	s1,68
    40c8:	017989b3          	add	s3,s3,s7
    40cc:	07700713          	li	a4,119
    40d0:	13375663          	bge	a4,s3,41fc <run_game_dvd+0x33c>
    40d4:	41700bb3          	neg	s7,s7
    40d8:	00100713          	li	a4,1
    40dc:	07800993          	li	s3,120
    40e0:	001b0513          	addi	a0,s6,1
    40e4:	00600593          	li	a1,6
    40e8:	00e12e23          	sw	a4,28(sp)
    40ec:	00003097          	auipc	ra,0x3
    40f0:	ae0080e7          	jalr	-1312(ra) # 6bcc <__modsi3>
    40f4:	01c12703          	lw	a4,28(sp)
    40f8:	00050b13          	mv	s6,a0
    40fc:	16090263          	beqz	s2,4260 <run_game_dvd+0x3a0>
    4100:	12070063          	beqz	a4,4220 <run_game_dvd+0x360>
    4104:	00c12783          	lw	a5,12(sp)
    4108:	001a0a13          	addi	s4,s4,1
    410c:	0147d463          	bge	a5,s4,4114 <run_game_dvd+0x254>
    4110:	01412623          	sw	s4,12(sp)
    4114:	01012783          	lw	a5,16(sp)
    4118:	00100593          	li	a1,1
    411c:	0a000513          	li	a0,160
    4120:	0147a023          	sw	s4,0(a5)
    4124:	912057b7          	lui	a5,0x91205
    4128:	a1878793          	addi	a5,a5,-1512 # 91204a18 <__stacktop+0x911f4a18>
    412c:	00faa023          	sw	a5,0(s5)
    4130:	ffffd097          	auipc	ra,0xffffd
    4134:	2ac080e7          	jalr	684(ra) # 13dc <hw_fx_shake>
    4138:	00c12583          	lw	a1,12(sp)
    413c:	00040613          	mv	a2,s0
    4140:	000a0513          	mv	a0,s4
    4144:	00000097          	auipc	ra,0x0
    4148:	cc0080e7          	jalr	-832(ra) # 3e04 <dvd_draw_hud>
    414c:	01812783          	lw	a5,24(sp)
    4150:	bdcd0713          	addi	a4,s10,-1060
    4154:	00000693          	li	a3,0
    4158:	016787b3          	add	a5,a5,s6
    415c:	0007c603          	lbu	a2,0(a5)
    4160:	00098593          	mv	a1,s3
    4164:	00048513          	mv	a0,s1
    4168:	ffffd097          	auipc	ra,0xffffd
    416c:	fb4080e7          	jalr	-76(ra) # 111c <gfx_text>
    4170:	e39ff06f          	j	3fa8 <run_game_dvd+0xe8>
    4174:	01000693          	li	a3,16
    4178:	03400613          	li	a2,52
    417c:	03800593          	li	a1,56
    4180:	02600513          	li	a0,38
    4184:	00000097          	auipc	ra,0x0
    4188:	bc4080e7          	jalr	-1084(ra) # 3d48 <dvd_draw_bg_rect>
    418c:	0000a7b7          	lui	a5,0xa
    4190:	6f078793          	addi	a5,a5,1776 # a6f0 <s_dvd_colors>
    4194:	016787b3          	add	a5,a5,s6
    4198:	0007c603          	lbu	a2,0(a5)
    419c:	bdcd0713          	addi	a4,s10,-1060
    41a0:	00000693          	li	a3,0
    41a4:	00098593          	mv	a1,s3
    41a8:	00048513          	mv	a0,s1
    41ac:	ffffd097          	auipc	ra,0xffffd
    41b0:	f70080e7          	jalr	-144(ra) # 111c <gfx_text>
    41b4:	c0002df3          	rdcycle	s11
    41b8:	00000c93          	li	s9,0
    41bc:	e7dff06f          	j	4038 <run_game_dvd+0x178>
    41c0:	01000513          	li	a0,16
    41c4:	ffffd097          	auipc	ra,0xffffd
    41c8:	5b4080e7          	jalr	1460(ra) # 1778 <input_pressed>
    41cc:	03c42793          	slti	a5,s0,60
    41d0:	ea0780e3          	beqz	a5,4070 <run_game_dvd+0x1b0>
    41d4:	e8050ee3          	beqz	a0,4070 <run_game_dvd+0x1b0>
    41d8:	00440413          	addi	s0,s0,4
    41dc:	00100793          	li	a5,1
    41e0:	e79ff06f          	j	4058 <run_game_dvd+0x198>
    41e4:	00000913          	li	s2,0
    41e8:	ee9040e3          	bgtz	s1,40c8 <run_game_dvd+0x208>
    41ec:	41800c33          	neg	s8,s8
    41f0:	00000493          	li	s1,0
    41f4:	00100913          	li	s2,1
    41f8:	ed1ff06f          	j	40c8 <run_game_dvd+0x208>
    41fc:	00800693          	li	a3,8
    4200:	0136ca63          	blt	a3,s3,4214 <run_game_dvd+0x354>
    4204:	41700bb3          	neg	s7,s7
    4208:	00100713          	li	a4,1
    420c:	00068993          	mv	s3,a3
    4210:	ed1ff06f          	j	40e0 <run_game_dvd+0x220>
    4214:	f2090ce3          	beqz	s2,414c <run_game_dvd+0x28c>
    4218:	00000713          	li	a4,0
    421c:	ec5ff06f          	j	40e0 <run_game_dvd+0x220>
    4220:	18800593          	li	a1,392
    4224:	00048663          	beqz	s1,4230 <run_game_dvd+0x370>
    4228:	00200913          	li	s2,2
    422c:	1b800593          	li	a1,440
    4230:	00bec537          	lui	a0,0xbec
    4234:	c2050513          	addi	a0,a0,-992 # bebc20 <__stacktop+0xbdbc20>
    4238:	00003097          	auipc	ra,0x3
    423c:	910080e7          	jalr	-1776(ra) # 6b48 <__divsi3>
    4240:	00060737          	lui	a4,0x60
    4244:	01a91793          	slli	a5,s2,0x1a
    4248:	00e56533          	or	a0,a0,a4
    424c:	00f56533          	or	a0,a0,a5
    4250:	900007b7          	lui	a5,0x90000
    4254:	00f56533          	or	a0,a0,a5
    4258:	00aaa023          	sw	a0,0(s5)
    425c:	ef1ff06f          	j	414c <run_game_dvd+0x28c>
    4260:	ee0706e3          	beqz	a4,414c <run_game_dvd+0x28c>
    4264:	900667b7          	lui	a5,0x90066
    4268:	d5c78793          	addi	a5,a5,-676 # 90065d5c <__stacktop+0x90055d5c>
    426c:	00faa023          	sw	a5,0(s5)
    4270:	eddff06f          	j	414c <run_game_dvd+0x28c>
    4274:	00100793          	li	a5,1
    4278:	00faa023          	sw	a5,0(s5)
    427c:	00400513          	li	a0,4
    4280:	ffffd097          	auipc	ra,0xffffd
    4284:	5d8080e7          	jalr	1496(ra) # 1858 <input_wait_release>
    4288:	ffffd097          	auipc	ra,0xffffd
    428c:	1d8080e7          	jalr	472(ra) # 1460 <hw_fx_clear_shake>
    4290:	05c12083          	lw	ra,92(sp)
    4294:	05812403          	lw	s0,88(sp)
    4298:	00c12503          	lw	a0,12(sp)
    429c:	05412483          	lw	s1,84(sp)
    42a0:	05012903          	lw	s2,80(sp)
    42a4:	04c12983          	lw	s3,76(sp)
    42a8:	04812a03          	lw	s4,72(sp)
    42ac:	04412a83          	lw	s5,68(sp)
    42b0:	04012b03          	lw	s6,64(sp)
    42b4:	03c12b83          	lw	s7,60(sp)
    42b8:	03812c03          	lw	s8,56(sp)
    42bc:	03412c83          	lw	s9,52(sp)
    42c0:	03012d03          	lw	s10,48(sp)
    42c4:	02c12d83          	lw	s11,44(sp)
    42c8:	06010113          	addi	sp,sp,96
    42cc:	00008067          	ret

000042d0 <draw_empty_cell>:
    42d0:	00b50733          	add	a4,a0,a1
    42d4:	00271713          	slli	a4,a4,0x2
    42d8:	00158593          	addi	a1,a1,1
    42dc:	00800693          	li	a3,8
    42e0:	00477713          	andi	a4,a4,4
    42e4:	00068613          	mv	a2,a3
    42e8:	00359593          	slli	a1,a1,0x3
    42ec:	00351513          	slli	a0,a0,0x3
    42f0:	ffffd317          	auipc	t1,0xffffd
    42f4:	b6030067          	jr	-1184(t1) # e50 <gfx_rect>

000042f8 <draw_snake_body>:
    42f8:	ff010113          	addi	sp,sp,-16
    42fc:	00812423          	sw	s0,8(sp)
    4300:	00b50733          	add	a4,a0,a1
    4304:	00158413          	addi	s0,a1,1
    4308:	00912223          	sw	s1,4(sp)
    430c:	00341413          	slli	s0,s0,0x3
    4310:	00351493          	slli	s1,a0,0x3
    4314:	00800693          	li	a3,8
    4318:	00271713          	slli	a4,a4,0x2
    431c:	01212023          	sw	s2,0(sp)
    4320:	00040593          	mv	a1,s0
    4324:	00060913          	mv	s2,a2
    4328:	00048513          	mv	a0,s1
    432c:	00068613          	mv	a2,a3
    4330:	00477713          	andi	a4,a4,4
    4334:	00112623          	sw	ra,12(sp)
    4338:	ffffd097          	auipc	ra,0xffffd
    433c:	b18080e7          	jalr	-1256(ra) # e50 <gfx_rect>
    4340:	00140593          	addi	a1,s0,1
    4344:	00812403          	lw	s0,8(sp)
    4348:	00c12083          	lw	ra,12(sp)
    434c:	00090713          	mv	a4,s2
    4350:	00148513          	addi	a0,s1,1
    4354:	00012903          	lw	s2,0(sp)
    4358:	00412483          	lw	s1,4(sp)
    435c:	00600693          	li	a3,6
    4360:	00068613          	mv	a2,a3
    4364:	01010113          	addi	sp,sp,16
    4368:	ffffd317          	auipc	t1,0xffffd
    436c:	ae830067          	jr	-1304(t1) # e50 <gfx_rect>

00004370 <draw_hud>:
    4370:	ff010113          	addi	sp,sp,-16
    4374:	00100713          	li	a4,1
    4378:	00800693          	li	a3,8
    437c:	08000613          	li	a2,128
    4380:	00812423          	sw	s0,8(sp)
    4384:	00912223          	sw	s1,4(sp)
    4388:	00050413          	mv	s0,a0
    438c:	00058493          	mv	s1,a1
    4390:	00000513          	li	a0,0
    4394:	00000593          	li	a1,0
    4398:	00112623          	sw	ra,12(sp)
    439c:	ffffd097          	auipc	ra,0xffffd
    43a0:	ab4080e7          	jalr	-1356(ra) # e50 <gfx_rect>
    43a4:	00000593          	li	a1,0
    43a8:	00200513          	li	a0,2
    43ac:	00003097          	auipc	ra,0x3
    43b0:	b88080e7          	jalr	-1144(ra) # 6f34 <display_set_cursor>
    43b4:	00100593          	li	a1,1
    43b8:	01c00513          	li	a0,28
    43bc:	00003097          	auipc	ra,0x3
    43c0:	b8c080e7          	jalr	-1140(ra) # 6f48 <display_set_front_back_color>
    43c4:	0000b537          	lui	a0,0xb
    43c8:	bf450513          	addi	a0,a0,-1036 # abf4 <LEDS+0x4b8>
    43cc:	00003097          	auipc	ra,0x3
    43d0:	e40080e7          	jalr	-448(ra) # 720c <printf>
    43d4:	00000593          	li	a1,0
    43d8:	02400513          	li	a0,36
    43dc:	00003097          	auipc	ra,0x3
    43e0:	b58080e7          	jalr	-1192(ra) # 6f34 <display_set_cursor>
    43e4:	00100593          	li	a1,1
    43e8:	0ff00513          	li	a0,255
    43ec:	00003097          	auipc	ra,0x3
    43f0:	b5c080e7          	jalr	-1188(ra) # 6f48 <display_set_front_back_color>
    43f4:	0000b537          	lui	a0,0xb
    43f8:	00040593          	mv	a1,s0
    43fc:	bfc50513          	addi	a0,a0,-1028 # abfc <LEDS+0x4c0>
    4400:	00003097          	auipc	ra,0x3
    4404:	e0c080e7          	jalr	-500(ra) # 720c <printf>
    4408:	00000593          	li	a1,0
    440c:	04c00513          	li	a0,76
    4410:	00003097          	auipc	ra,0x3
    4414:	b24080e7          	jalr	-1244(ra) # 6f34 <display_set_cursor>
    4418:	00100593          	li	a1,1
    441c:	0fc00513          	li	a0,252
    4420:	00003097          	auipc	ra,0x3
    4424:	b28080e7          	jalr	-1240(ra) # 6f48 <display_set_front_back_color>
    4428:	00812403          	lw	s0,8(sp)
    442c:	00c12083          	lw	ra,12(sp)
    4430:	00048593          	mv	a1,s1
    4434:	00412483          	lw	s1,4(sp)
    4438:	0000b537          	lui	a0,0xb
    443c:	c0450513          	addi	a0,a0,-1020 # ac04 <LEDS+0x4c8>
    4440:	01010113          	addi	sp,sp,16
    4444:	00003317          	auipc	t1,0x3
    4448:	dc830067          	jr	-568(t1) # 720c <printf>

0000444c <draw_snake_head>:
    444c:	fe010113          	addi	sp,sp,-32
    4450:	00158593          	addi	a1,a1,1
    4454:	00812c23          	sw	s0,24(sp)
    4458:	00912a23          	sw	s1,20(sp)
    445c:	00600693          	li	a3,6
    4460:	00351493          	slli	s1,a0,0x3
    4464:	00359413          	slli	s0,a1,0x3
    4468:	01212823          	sw	s2,16(sp)
    446c:	0fc00713          	li	a4,252
    4470:	00060913          	mv	s2,a2
    4474:	00140593          	addi	a1,s0,1
    4478:	00068613          	mv	a2,a3
    447c:	00148513          	addi	a0,s1,1
    4480:	00112e23          	sw	ra,28(sp)
    4484:	ffffd097          	auipc	ra,0xffffd
    4488:	9cc080e7          	jalr	-1588(ra) # e50 <gfx_rect>
    448c:	00300793          	li	a5,3
    4490:	04f91263          	bne	s2,a5,44d4 <draw_snake_head+0x88>
    4494:	00548513          	addi	a0,s1,5
    4498:	00000613          	li	a2,0
    449c:	00240593          	addi	a1,s0,2
    44a0:	00a12623          	sw	a0,12(sp)
    44a4:	ffffd097          	auipc	ra,0xffffd
    44a8:	84c080e7          	jalr	-1972(ra) # cf0 <gfx_pixel>
    44ac:	00c12503          	lw	a0,12(sp)
    44b0:	00000613          	li	a2,0
    44b4:	00540593          	addi	a1,s0,5
    44b8:	01812403          	lw	s0,24(sp)
    44bc:	01c12083          	lw	ra,28(sp)
    44c0:	01412483          	lw	s1,20(sp)
    44c4:	01012903          	lw	s2,16(sp)
    44c8:	02010113          	addi	sp,sp,32
    44cc:	ffffd317          	auipc	t1,0xffffd
    44d0:	82430067          	jr	-2012(t1) # cf0 <gfx_pixel>
    44d4:	00200793          	li	a5,2
    44d8:	00248513          	addi	a0,s1,2
    44dc:	00f91863          	bne	s2,a5,44ec <draw_snake_head+0xa0>
    44e0:	00000613          	li	a2,0
    44e4:	00f405b3          	add	a1,s0,a5
    44e8:	fb9ff06f          	j	44a0 <draw_snake_head+0x54>
    44ec:	00548493          	addi	s1,s1,5
    44f0:	00240593          	addi	a1,s0,2
    44f4:	00090463          	beqz	s2,44fc <draw_snake_head+0xb0>
    44f8:	00540593          	addi	a1,s0,5
    44fc:	00000613          	li	a2,0
    4500:	00b12623          	sw	a1,12(sp)
    4504:	ffffc097          	auipc	ra,0xffffc
    4508:	7ec080e7          	jalr	2028(ra) # cf0 <gfx_pixel>
    450c:	00c12583          	lw	a1,12(sp)
    4510:	00000613          	li	a2,0
    4514:	00048513          	mv	a0,s1
    4518:	fa1ff06f          	j	44b8 <draw_snake_head+0x6c>

0000451c <draw_apple>:
    451c:	ff010113          	addi	sp,sp,-16
    4520:	00812423          	sw	s0,8(sp)
    4524:	00912223          	sw	s1,4(sp)
    4528:	00158413          	addi	s0,a1,1
    452c:	00351493          	slli	s1,a0,0x3
    4530:	00b50533          	add	a0,a0,a1
    4534:	00341413          	slli	s0,s0,0x3
    4538:	00800693          	li	a3,8
    453c:	00251713          	slli	a4,a0,0x2
    4540:	00068613          	mv	a2,a3
    4544:	00040593          	mv	a1,s0
    4548:	00048513          	mv	a0,s1
    454c:	00477713          	andi	a4,a4,4
    4550:	00112623          	sw	ra,12(sp)
    4554:	ffffd097          	auipc	ra,0xffffd
    4558:	8fc080e7          	jalr	-1796(ra) # e50 <gfx_rect>
    455c:	00240593          	addi	a1,s0,2
    4560:	00248513          	addi	a0,s1,2
    4564:	0e000713          	li	a4,224
    4568:	00500693          	li	a3,5
    456c:	00400613          	li	a2,4
    4570:	ffffd097          	auipc	ra,0xffffd
    4574:	8e0080e7          	jalr	-1824(ra) # e50 <gfx_rect>
    4578:	00300693          	li	a3,3
    457c:	00d405b3          	add	a1,s0,a3
    4580:	00148513          	addi	a0,s1,1
    4584:	00600613          	li	a2,6
    4588:	0e000713          	li	a4,224
    458c:	ffffd097          	auipc	ra,0xffffd
    4590:	8c4080e7          	jalr	-1852(ra) # e50 <gfx_rect>
    4594:	00140593          	addi	a1,s0,1
    4598:	00812403          	lw	s0,8(sp)
    459c:	00c12083          	lw	ra,12(sp)
    45a0:	00448513          	addi	a0,s1,4
    45a4:	00412483          	lw	s1,4(sp)
    45a8:	01c00613          	li	a2,28
    45ac:	01010113          	addi	sp,sp,16
    45b0:	ffffc317          	auipc	t1,0xffffc
    45b4:	74030067          	jr	1856(t1) # cf0 <gfx_pixel>

000045b8 <place_apple>:
    45b8:	0ef00793          	li	a5,239
    45bc:	08a7c663          	blt	a5,a0,4648 <place_apple+0x90>
    45c0:	0f000793          	li	a5,240
    45c4:	fe010113          	addi	sp,sp,-32
    45c8:	40a78533          	sub	a0,a5,a0
    45cc:	00c12623          	sw	a2,12(sp)
    45d0:	00b12423          	sw	a1,8(sp)
    45d4:	00112e23          	sw	ra,28(sp)
    45d8:	ffffd097          	auipc	ra,0xffffd
    45dc:	d70080e7          	jalr	-656(ra) # 1348 <rng_range>
    45e0:	00812583          	lw	a1,8(sp)
    45e4:	00c12603          	lw	a2,12(sp)
    45e8:	0000b737          	lui	a4,0xb
    45ec:	7e470713          	addi	a4,a4,2020 # b7e4 <s_occ>
    45f0:	00000693          	li	a3,0
    45f4:	01000813          	li	a6,16
    45f8:	00f00893          	li	a7,15
    45fc:	00000793          	li	a5,0
    4600:	00f70333          	add	t1,a4,a5
    4604:	00034303          	lbu	t1,0(t1)
    4608:	02031263          	bnez	t1,462c <place_apple+0x74>
    460c:	00051e63          	bnez	a0,4628 <place_apple+0x70>
    4610:	00f5a023          	sw	a5,0(a1)
    4614:	00d62023          	sw	a3,0(a2)
    4618:	00100513          	li	a0,1
    461c:	01c12083          	lw	ra,28(sp)
    4620:	02010113          	addi	sp,sp,32
    4624:	00008067          	ret
    4628:	fff50513          	addi	a0,a0,-1
    462c:	00178793          	addi	a5,a5,1
    4630:	fd0798e3          	bne	a5,a6,4600 <place_apple+0x48>
    4634:	00168693          	addi	a3,a3,1
    4638:	01070713          	addi	a4,a4,16
    463c:	fd1690e3          	bne	a3,a7,45fc <place_apple+0x44>
    4640:	00000513          	li	a0,0
    4644:	fd9ff06f          	j	461c <place_apple+0x64>
    4648:	00000513          	li	a0,0
    464c:	00008067          	ret

00004650 <run_game_snake>:
    4650:	f9010113          	addi	sp,sp,-112
    4654:	06812423          	sw	s0,104(sp)
    4658:	00050413          	mv	s0,a0
    465c:	07e00513          	li	a0,126
    4660:	05612823          	sw	s6,80(sp)
    4664:	05812423          	sw	s8,72(sp)
    4668:	06112623          	sw	ra,108(sp)
    466c:	06912223          	sw	s1,100(sp)
    4670:	07212023          	sw	s2,96(sp)
    4674:	05312e23          	sw	s3,92(sp)
    4678:	05412c23          	sw	s4,88(sp)
    467c:	05512a23          	sw	s5,84(sp)
    4680:	05712623          	sw	s7,76(sp)
    4684:	05912223          	sw	s9,68(sp)
    4688:	05a12023          	sw	s10,64(sp)
    468c:	03b12e23          	sw	s11,60(sp)
    4690:	ffffd097          	auipc	ra,0xffffd
    4694:	1c8080e7          	jalr	456(ra) # 1858 <input_wait_release>
    4698:	0000c7b7          	lui	a5,0xc
    469c:	9c478c13          	addi	s8,a5,-1596 # b9c4 <s_qx>
    46a0:	0000a7b7          	lui	a5,0xa
    46a4:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    46a8:	00812423          	sw	s0,8(sp)
    46ac:	00f12a23          	sw	a5,20(sp)
    46b0:	0000a7b7          	lui	a5,0xa
    46b4:	7287ab03          	lw	s6,1832(a5) # a728 <SNDGEN>
    46b8:	0000b437          	lui	s0,0xb
    46bc:	7e440413          	addi	s0,s0,2020 # b7e4 <s_occ>
    46c0:	00000913          	li	s2,0
    46c4:	00040d93          	mv	s11,s0
    46c8:	01000993          	li	s3,16
    46cc:	00f00a13          	li	s4,15
    46d0:	00000493          	li	s1,0
    46d4:	009407b3          	add	a5,s0,s1
    46d8:	00048513          	mv	a0,s1
    46dc:	00078023          	sb	zero,0(a5)
    46e0:	00090593          	mv	a1,s2
    46e4:	00148493          	addi	s1,s1,1
    46e8:	00000097          	auipc	ra,0x0
    46ec:	be8080e7          	jalr	-1048(ra) # 42d0 <draw_empty_cell>
    46f0:	ff3492e3          	bne	s1,s3,46d4 <run_game_snake+0x84>
    46f4:	00190913          	addi	s2,s2,1
    46f8:	01040413          	addi	s0,s0,16
    46fc:	fd491ae3          	bne	s2,s4,46d0 <run_game_snake+0x80>
    4700:	0000c737          	lui	a4,0xc
    4704:	70600793          	li	a5,1798
    4708:	9cf71223          	sh	a5,-1596(a4) # b9c4 <s_qx>
    470c:	00800793          	li	a5,8
    4710:	00fc0123          	sb	a5,2(s8)
    4714:	0000ca37          	lui	s4,0xc
    4718:	70700793          	li	a5,1799
    471c:	00700413          	li	s0,7
    4720:	8cfa1a23          	sh	a5,-1836(s4) # b8d4 <s_qy>
    4724:	10100793          	li	a5,257
    4728:	06fd9b23          	sh	a5,118(s11)
    472c:	00040593          	mv	a1,s0
    4730:	00100793          	li	a5,1
    4734:	8d4a0a13          	addi	s4,s4,-1836
    4738:	00c00613          	li	a2,12
    473c:	00600513          	li	a0,6
    4740:	06fd8c23          	sb	a5,120(s11)
    4744:	008a0123          	sb	s0,2(s4)
    4748:	00000097          	auipc	ra,0x0
    474c:	bb0080e7          	jalr	-1104(ra) # 42f8 <draw_snake_body>
    4750:	00040593          	mv	a1,s0
    4754:	00040513          	mv	a0,s0
    4758:	01c00613          	li	a2,28
    475c:	00000097          	auipc	ra,0x0
    4760:	b9c080e7          	jalr	-1124(ra) # 42f8 <draw_snake_body>
    4764:	00040593          	mv	a1,s0
    4768:	00300613          	li	a2,3
    476c:	00800513          	li	a0,8
    4770:	00000097          	auipc	ra,0x0
    4774:	cdc080e7          	jalr	-804(ra) # 444c <draw_snake_head>
    4778:	00c00793          	li	a5,12
    477c:	02c10613          	addi	a2,sp,44
    4780:	02810593          	addi	a1,sp,40
    4784:	00300513          	li	a0,3
    4788:	02f12423          	sw	a5,40(sp)
    478c:	02812623          	sw	s0,44(sp)
    4790:	00000097          	auipc	ra,0x0
    4794:	e28080e7          	jalr	-472(ra) # 45b8 <place_apple>
    4798:	02c12583          	lw	a1,44(sp)
    479c:	02812503          	lw	a0,40(sp)
    47a0:	00000097          	auipc	ra,0x0
    47a4:	d7c080e7          	jalr	-644(ra) # 451c <draw_apple>
    47a8:	00812583          	lw	a1,8(sp)
    47ac:	00000513          	li	a0,0
    47b0:	00000097          	auipc	ra,0x0
    47b4:	bc0080e7          	jalr	-1088(ra) # 4370 <draw_hud>
    47b8:	01412783          	lw	a5,20(sp)
    47bc:	0007a023          	sw	zero,0(a5)
    47c0:	c00027f3          	rdcycle	a5
    47c4:	00f12623          	sw	a5,12(sp)
    47c8:	0000b7b7          	lui	a5,0xb
    47cc:	00300913          	li	s2,3
    47d0:	bec78793          	addi	a5,a5,-1044 # abec <LEDS+0x4b0>
    47d4:	00000c93          	li	s9,0
    47d8:	00000993          	li	s3,0
    47dc:	00090413          	mv	s0,s2
    47e0:	00090d13          	mv	s10,s2
    47e4:	00000a93          	li	s5,0
    47e8:	00200493          	li	s1,2
    47ec:	00f12c23          	sw	a5,24(sp)
    47f0:	ffffd097          	auipc	ra,0xffffd
    47f4:	db0080e7          	jalr	-592(ra) # 15a0 <input_update>
    47f8:	00400513          	li	a0,4
    47fc:	ffffd097          	auipc	ra,0xffffd
    4800:	f7c080e7          	jalr	-132(ra) # 1778 <input_pressed>
    4804:	00050b93          	mv	s7,a0
    4808:	06050063          	beqz	a0,4868 <run_game_snake+0x218>
    480c:	00100793          	li	a5,1
    4810:	00fb2023          	sw	a5,0(s6)
    4814:	ffffd097          	auipc	ra,0xffffd
    4818:	c4c080e7          	jalr	-948(ra) # 1460 <hw_fx_clear_shake>
    481c:	00400513          	li	a0,4
    4820:	ffffd097          	auipc	ra,0xffffd
    4824:	038080e7          	jalr	56(ra) # 1858 <input_wait_release>
    4828:	06c12083          	lw	ra,108(sp)
    482c:	06812403          	lw	s0,104(sp)
    4830:	00812503          	lw	a0,8(sp)
    4834:	06412483          	lw	s1,100(sp)
    4838:	06012903          	lw	s2,96(sp)
    483c:	05c12983          	lw	s3,92(sp)
    4840:	05812a03          	lw	s4,88(sp)
    4844:	05412a83          	lw	s5,84(sp)
    4848:	05012b03          	lw	s6,80(sp)
    484c:	04c12b83          	lw	s7,76(sp)
    4850:	04812c03          	lw	s8,72(sp)
    4854:	04412c83          	lw	s9,68(sp)
    4858:	04012d03          	lw	s10,64(sp)
    485c:	03c12d83          	lw	s11,60(sp)
    4860:	07010113          	addi	sp,sp,112
    4864:	00008067          	ret
    4868:	00200513          	li	a0,2
    486c:	ffffd097          	auipc	ra,0xffffd
    4870:	f0c080e7          	jalr	-244(ra) # 1778 <input_pressed>
    4874:	18050c63          	beqz	a0,4a0c <run_game_snake+0x3bc>
    4878:	00300793          	li	a5,3
    487c:	00fb2023          	sw	a5,0(s6)
    4880:	00100793          	li	a5,1
    4884:	06fc8263          	beq	s9,a5,48e8 <run_game_snake+0x298>
    4888:	00000713          	li	a4,0
    488c:	01000693          	li	a3,16
    4890:	03400613          	li	a2,52
    4894:	03800593          	li	a1,56
    4898:	02600513          	li	a0,38
    489c:	ffffc097          	auipc	ra,0xffffc
    48a0:	5b4080e7          	jalr	1460(ra) # e50 <gfx_rect>
    48a4:	0fc00713          	li	a4,252
    48a8:	01000693          	li	a3,16
    48ac:	03400613          	li	a2,52
    48b0:	03800593          	li	a1,56
    48b4:	02600513          	li	a0,38
    48b8:	ffffc097          	auipc	ra,0xffffc
    48bc:	648080e7          	jalr	1608(ra) # f00 <gfx_box>
    48c0:	01812703          	lw	a4,24(sp)
    48c4:	00000693          	li	a3,0
    48c8:	0fc00613          	li	a2,252
    48cc:	03c00593          	li	a1,60
    48d0:	03200513          	li	a0,50
    48d4:	ffffd097          	auipc	ra,0xffffd
    48d8:	848080e7          	jalr	-1976(ra) # 111c <gfx_text>
    48dc:	00100b93          	li	s7,1
    48e0:	000b8c93          	mv	s9,s7
    48e4:	f0dff06f          	j	47f0 <run_game_snake+0x1a0>
    48e8:	00600593          	li	a1,6
    48ec:	00400c93          	li	s9,4
    48f0:	000c8513          	mv	a0,s9
    48f4:	00b12623          	sw	a1,12(sp)
    48f8:	00000097          	auipc	ra,0x0
    48fc:	9d8080e7          	jalr	-1576(ra) # 42d0 <draw_empty_cell>
    4900:	001c8c93          	addi	s9,s9,1
    4904:	00c00793          	li	a5,12
    4908:	00c12583          	lw	a1,12(sp)
    490c:	00900713          	li	a4,9
    4910:	fefc90e3          	bne	s9,a5,48f0 <run_game_snake+0x2a0>
    4914:	00158593          	addi	a1,a1,1
    4918:	fce59ae3          	bne	a1,a4,48ec <run_game_snake+0x29c>
    491c:	fffd0713          	addi	a4,s10,-1
    4920:	00000c93          	li	s9,0
    4924:	000a8793          	mv	a5,s5
    4928:	00e12623          	sw	a4,12(sp)
    492c:	0480006f          	j	4974 <run_game_snake+0x324>
    4930:	00c12703          	lw	a4,12(sp)
    4934:	00fc06b3          	add	a3,s8,a5
    4938:	0006c503          	lbu	a0,0(a3)
    493c:	00f12823          	sw	a5,16(sp)
    4940:	00fa06b3          	add	a3,s4,a5
    4944:	0006c583          	lbu	a1,0(a3)
    4948:	0b971663          	bne	a4,s9,49f4 <run_game_snake+0x3a4>
    494c:	00040613          	mv	a2,s0
    4950:	00000097          	auipc	ra,0x0
    4954:	afc080e7          	jalr	-1284(ra) # 444c <draw_snake_head>
    4958:	01012783          	lw	a5,16(sp)
    495c:	0f000593          	li	a1,240
    4960:	001c8c93          	addi	s9,s9,1
    4964:	00178513          	addi	a0,a5,1
    4968:	00002097          	auipc	ra,0x2
    496c:	264080e7          	jalr	612(ra) # 6bcc <__modsi3>
    4970:	00050793          	mv	a5,a0
    4974:	fbaccee3          	blt	s9,s10,4930 <run_game_snake+0x2e0>
    4978:	02c12583          	lw	a1,44(sp)
    497c:	02812503          	lw	a0,40(sp)
    4980:	00000097          	auipc	ra,0x0
    4984:	b9c080e7          	jalr	-1124(ra) # 451c <draw_apple>
    4988:	c00027f3          	rdcycle	a5
    498c:	00f12623          	sw	a5,12(sp)
    4990:	00800513          	li	a0,8
    4994:	ffffd097          	auipc	ra,0xffffd
    4998:	de4080e7          	jalr	-540(ra) # 1778 <input_pressed>
    499c:	00000793          	li	a5,0
    49a0:	02051e63          	bnez	a0,49dc <run_game_snake+0x38c>
    49a4:	01000513          	li	a0,16
    49a8:	ffffd097          	auipc	ra,0xffffd
    49ac:	dd0080e7          	jalr	-560(ra) # 1778 <input_pressed>
    49b0:	1a051263          	bnez	a0,4b54 <run_game_snake+0x504>
    49b4:	02000513          	li	a0,32
    49b8:	ffffd097          	auipc	ra,0xffffd
    49bc:	dc0080e7          	jalr	-576(ra) # 1778 <input_pressed>
    49c0:	00200793          	li	a5,2
    49c4:	00051c63          	bnez	a0,49dc <run_game_snake+0x38c>
    49c8:	04000513          	li	a0,64
    49cc:	ffffd097          	auipc	ra,0xffffd
    49d0:	dac080e7          	jalr	-596(ra) # 1778 <input_pressed>
    49d4:	1a050263          	beqz	a0,4b78 <run_game_snake+0x528>
    49d8:	00300793          	li	a5,3
    49dc:	00040863          	beqz	s0,49ec <run_game_snake+0x39c>
    49e0:	00100713          	li	a4,1
    49e4:	18e41263          	bne	s0,a4,4b68 <run_game_snake+0x518>
    49e8:	18078863          	beqz	a5,4b78 <run_game_snake+0x528>
    49ec:	00078913          	mv	s2,a5
    49f0:	1880006f          	j	4b78 <run_game_snake+0x528>
    49f4:	01903633          	snez	a2,s9
    49f8:	00461613          	slli	a2,a2,0x4
    49fc:	00c60613          	addi	a2,a2,12
    4a00:	00000097          	auipc	ra,0x0
    4a04:	8f8080e7          	jalr	-1800(ra) # 42f8 <draw_snake_body>
    4a08:	f51ff06f          	j	4958 <run_game_snake+0x308>
    4a0c:	f80c82e3          	beqz	s9,4990 <run_game_snake+0x340>
    4a10:	000c8b93          	mv	s7,s9
    4a14:	ecdff06f          	j	48e0 <run_game_snake+0x290>
    4a18:	ffd40713          	addi	a4,s0,-3
    4a1c:	fc0718e3          	bnez	a4,49ec <run_game_snake+0x39c>
    4a20:	ffe78713          	addi	a4,a5,-2
    4a24:	14070a63          	beqz	a4,4b78 <run_game_snake+0x528>
    4a28:	fc5ff06f          	j	49ec <run_game_snake+0x39c>
    4a2c:	00100713          	li	a4,1
    4a30:	00e91663          	bne	s2,a4,4a3c <run_game_snake+0x3ec>
    4a34:	00e787b3          	add	a5,a5,a4
    4a38:	19c0006f          	j	4bd4 <run_game_snake+0x584>
    4a3c:	00200713          	li	a4,2
    4a40:	00e91663          	bne	s2,a4,4a4c <run_game_snake+0x3fc>
    4a44:	fff40413          	addi	s0,s0,-1
    4a48:	18c0006f          	j	4bd4 <run_game_snake+0x584>
    4a4c:	00140413          	addi	s0,s0,1
    4a50:	1840006f          	j	4bd4 <run_game_snake+0x584>
    4a54:	01912823          	sw	s9,16(sp)
    4a58:	01312423          	sw	s3,8(sp)
    4a5c:	2a80006f          	j	4d04 <run_game_snake+0x6b4>
    4a60:	00a12e23          	sw	a0,28(sp)
    4a64:	02c12583          	lw	a1,44(sp)
    4a68:	02812503          	lw	a0,40(sp)
    4a6c:	00000097          	auipc	ra,0x0
    4a70:	ab0080e7          	jalr	-1360(ra) # 451c <draw_apple>
    4a74:	00400713          	li	a4,4
    4a78:	01c12783          	lw	a5,28(sp)
    4a7c:	00875863          	bge	a4,s0,4a8c <run_game_snake+0x43c>
    4a80:	00b42413          	slti	s0,s0,11
    4a84:	00143513          	seqz	a0,s0
    4a88:	00151793          	slli	a5,a0,0x1
    4a8c:	01a79413          	slli	s0,a5,0x1a
    4a90:	01012783          	lw	a5,16(sp)
    4a94:	02078863          	beqz	a5,4ac4 <run_game_snake+0x474>
    4a98:	00500593          	li	a1,5
    4a9c:	00098513          	mv	a0,s3
    4aa0:	00002097          	auipc	ra,0x2
    4aa4:	12c080e7          	jalr	300(ra) # 6bcc <__modsi3>
    4aa8:	00051e63          	bnez	a0,4ac4 <run_game_snake+0x474>
    4aac:	911c57b7          	lui	a5,0x911c5
    4ab0:	a1878793          	addi	a5,a5,-1512 # 911c4a18 <__stacktop+0x911b4a18>
    4ab4:	00f467b3          	or	a5,s0,a5
    4ab8:	00fb2023          	sw	a5,0(s6)
    4abc:	00090413          	mv	s0,s2
    4ac0:	e21ff06f          	j	48e0 <run_game_snake+0x290>
    4ac4:	0079f793          	andi	a5,s3,7
    4ac8:	00379593          	slli	a1,a5,0x3
    4acc:	40f585b3          	sub	a1,a1,a5
    4ad0:	00359593          	slli	a1,a1,0x3
    4ad4:	40f585b3          	sub	a1,a1,a5
    4ad8:	00bec537          	lui	a0,0xbec
    4adc:	1b858593          	addi	a1,a1,440
    4ae0:	c2050513          	addi	a0,a0,-992 # bebc20 <__stacktop+0xbdbc20>
    4ae4:	00002097          	auipc	ra,0x2
    4ae8:	064080e7          	jalr	100(ra) # 6b48 <__divsi3>
    4aec:	000907b7          	lui	a5,0x90
    4af0:	00f56533          	or	a0,a0,a5
    4af4:	00856533          	or	a0,a0,s0
    4af8:	900007b7          	lui	a5,0x90000
    4afc:	00f56533          	or	a0,a0,a5
    4b00:	00ab2023          	sw	a0,0(s6)
    4b04:	fb9ff06f          	j	4abc <run_game_snake+0x46c>
    4b08:	00000b93          	li	s7,0
    4b0c:	fb1ff06f          	j	4abc <run_game_snake+0x46c>
    4b10:	932397b7          	lui	a5,0x93239
    4b14:	3f678793          	addi	a5,a5,1014 # 932393f6 <__stacktop+0x932293f6>
    4b18:	00fb2023          	sw	a5,0(s6)
    4b1c:	00100593          	li	a1,1
    4b20:	0dc00513          	li	a0,220
    4b24:	ffffd097          	auipc	ra,0xffffd
    4b28:	8b8080e7          	jalr	-1864(ra) # 13dc <hw_fx_shake>
    4b2c:	00000c93          	li	s9,0
    4b30:	22c0006f          	j	4d5c <run_game_snake+0x70c>
    4b34:	0000b737          	lui	a4,0xb
    4b38:	c1870713          	addi	a4,a4,-1000 # ac18 <LEDS+0x4dc>
    4b3c:	2700006f          	j	4dac <run_game_snake+0x75c>
    4b40:	00400513          	li	a0,4
    4b44:	ffffd097          	auipc	ra,0xffffd
    4b48:	c34080e7          	jalr	-972(ra) # 1778 <input_pressed>
    4b4c:	2e050e63          	beqz	a0,4e48 <run_game_snake+0x7f8>
    4b50:	cbdff06f          	j	480c <run_game_snake+0x1bc>
    4b54:	02040263          	beqz	s0,4b78 <run_game_snake+0x528>
    4b58:	00100713          	li	a4,1
    4b5c:	00040793          	mv	a5,s0
    4b60:	e8e406e3          	beq	s0,a4,49ec <run_game_snake+0x39c>
    4b64:	00070793          	mv	a5,a4
    4b68:	00200713          	li	a4,2
    4b6c:	eae416e3          	bne	s0,a4,4a18 <run_game_snake+0x3c8>
    4b70:	00300713          	li	a4,3
    4b74:	e6e79ce3          	bne	a5,a4,49ec <run_game_snake+0x39c>
    4b78:	00299793          	slli	a5,s3,0x2
    4b7c:	06400693          	li	a3,100
    4b80:	04600713          	li	a4,70
    4b84:	00f6c663          	blt	a3,a5,4b90 <run_game_snake+0x540>
    4b88:	0aa00713          	li	a4,170
    4b8c:	40f70733          	sub	a4,a4,a5
    4b90:	c00026f3          	rdcycle	a3
    4b94:	00c12783          	lw	a5,12(sp)
    4b98:	40f686b3          	sub	a3,a3,a5
    4b9c:	00571793          	slli	a5,a4,0x5
    4ba0:	40e787b3          	sub	a5,a5,a4
    4ba4:	00279793          	slli	a5,a5,0x2
    4ba8:	00e787b3          	add	a5,a5,a4
    4bac:	00379793          	slli	a5,a5,0x3
    4bb0:	d2f6e8e3          	bltu	a3,a5,48e0 <run_game_snake+0x290>
    4bb4:	c00027f3          	rdcycle	a5
    4bb8:	00f12623          	sw	a5,12(sp)
    4bbc:	009c07b3          	add	a5,s8,s1
    4bc0:	0007c403          	lbu	s0,0(a5)
    4bc4:	009a07b3          	add	a5,s4,s1
    4bc8:	0007c783          	lbu	a5,0(a5)
    4bcc:	e60910e3          	bnez	s2,4a2c <run_game_snake+0x3dc>
    4bd0:	fff78793          	addi	a5,a5,-1
    4bd4:	00f7a713          	slti	a4,a5,15
    4bd8:	00178693          	addi	a3,a5,1
    4bdc:	00173713          	seqz	a4,a4
    4be0:	0016b693          	seqz	a3,a3
    4be4:	00d76733          	or	a4,a4,a3
    4be8:	f20714e3          	bnez	a4,4b10 <run_game_snake+0x4c0>
    4bec:	01043713          	sltiu	a4,s0,16
    4bf0:	f20700e3          	beqz	a4,4b10 <run_game_snake+0x4c0>
    4bf4:	02812703          	lw	a4,40(sp)
    4bf8:	00871863          	bne	a4,s0,4c08 <run_game_snake+0x5b8>
    4bfc:	02c12703          	lw	a4,44(sp)
    4c00:	00100c93          	li	s9,1
    4c04:	06f70463          	beq	a4,a5,4c6c <run_game_snake+0x61c>
    4c08:	015c0733          	add	a4,s8,s5
    4c0c:	00074503          	lbu	a0,0(a4)
    4c10:	015a0733          	add	a4,s4,s5
    4c14:	00074583          	lbu	a1,0(a4)
    4c18:	00f12823          	sw	a5,16(sp)
    4c1c:	00000c93          	li	s9,0
    4c20:	00459713          	slli	a4,a1,0x4
    4c24:	00ed8733          	add	a4,s11,a4
    4c28:	00a70733          	add	a4,a4,a0
    4c2c:	00070023          	sb	zero,0(a4)
    4c30:	fffff097          	auipc	ra,0xfffff
    4c34:	6a0080e7          	jalr	1696(ra) # 42d0 <draw_empty_cell>
    4c38:	0f000593          	li	a1,240
    4c3c:	001a8513          	addi	a0,s5,1
    4c40:	00002097          	auipc	ra,0x2
    4c44:	f8c080e7          	jalr	-116(ra) # 6bcc <__modsi3>
    4c48:	00aa06b3          	add	a3,s4,a0
    4c4c:	00ac0733          	add	a4,s8,a0
    4c50:	0006c583          	lbu	a1,0(a3)
    4c54:	00050a93          	mv	s5,a0
    4c58:	00074503          	lbu	a0,0(a4)
    4c5c:	00c00613          	li	a2,12
    4c60:	fffff097          	auipc	ra,0xfffff
    4c64:	698080e7          	jalr	1688(ra) # 42f8 <draw_snake_body>
    4c68:	01012783          	lw	a5,16(sp)
    4c6c:	00479713          	slli	a4,a5,0x4
    4c70:	00ed8733          	add	a4,s11,a4
    4c74:	00870733          	add	a4,a4,s0
    4c78:	00074683          	lbu	a3,0(a4)
    4c7c:	e8069ae3          	bnez	a3,4b10 <run_game_snake+0x4c0>
    4c80:	009c06b3          	add	a3,s8,s1
    4c84:	009a05b3          	add	a1,s4,s1
    4c88:	0006c503          	lbu	a0,0(a3)
    4c8c:	0005c583          	lbu	a1,0(a1)
    4c90:	01c00613          	li	a2,28
    4c94:	00e12823          	sw	a4,16(sp)
    4c98:	00f12e23          	sw	a5,28(sp)
    4c9c:	fffff097          	auipc	ra,0xfffff
    4ca0:	65c080e7          	jalr	1628(ra) # 42f8 <draw_snake_body>
    4ca4:	0f000593          	li	a1,240
    4ca8:	00148513          	addi	a0,s1,1
    4cac:	00002097          	auipc	ra,0x2
    4cb0:	f20080e7          	jalr	-224(ra) # 6bcc <__modsi3>
    4cb4:	01c12783          	lw	a5,28(sp)
    4cb8:	00ac06b3          	add	a3,s8,a0
    4cbc:	01012703          	lw	a4,16(sp)
    4cc0:	00868023          	sb	s0,0(a3)
    4cc4:	00aa06b3          	add	a3,s4,a0
    4cc8:	00050493          	mv	s1,a0
    4ccc:	00f68023          	sb	a5,0(a3)
    4cd0:	00090613          	mv	a2,s2
    4cd4:	00100693          	li	a3,1
    4cd8:	00078593          	mv	a1,a5
    4cdc:	00040513          	mv	a0,s0
    4ce0:	00d70023          	sb	a3,0(a4)
    4ce4:	fffff097          	auipc	ra,0xfffff
    4ce8:	768080e7          	jalr	1896(ra) # 444c <draw_snake_head>
    4cec:	e00c8ee3          	beqz	s9,4b08 <run_game_snake+0x4b8>
    4cf0:	00812783          	lw	a5,8(sp)
    4cf4:	00198993          	addi	s3,s3,1
    4cf8:	001d0d13          	addi	s10,s10,1
    4cfc:	d537cce3          	blt	a5,s3,4a54 <run_game_snake+0x404>
    4d00:	00012823          	sw	zero,16(sp)
    4d04:	00812583          	lw	a1,8(sp)
    4d08:	00098513          	mv	a0,s3
    4d0c:	fffff097          	auipc	ra,0xfffff
    4d10:	664080e7          	jalr	1636(ra) # 4370 <draw_hud>
    4d14:	00800793          	li	a5,8
    4d18:	00098713          	mv	a4,s3
    4d1c:	0137d463          	bge	a5,s3,4d24 <run_game_snake+0x6d4>
    4d20:	00078713          	mv	a4,a5
    4d24:	00100793          	li	a5,1
    4d28:	00e797b3          	sll	a5,a5,a4
    4d2c:	01412703          	lw	a4,20(sp)
    4d30:	fff78793          	addi	a5,a5,-1
    4d34:	02c10613          	addi	a2,sp,44
    4d38:	00f72023          	sw	a5,0(a4)
    4d3c:	02810593          	addi	a1,sp,40
    4d40:	000d0513          	mv	a0,s10
    4d44:	00000097          	auipc	ra,0x0
    4d48:	874080e7          	jalr	-1932(ra) # 45b8 <place_apple>
    4d4c:	d0051ae3          	bnez	a0,4a60 <run_game_snake+0x410>
    4d50:	912d57b7          	lui	a5,0x912d5
    4d54:	32e78793          	addi	a5,a5,814 # 912d532e <__stacktop+0x912c532e>
    4d58:	00fb2023          	sw	a5,0(s6)
    4d5c:	fffc8413          	addi	s0,s9,-1
    4d60:	00000713          	li	a4,0
    4d64:	03800693          	li	a3,56
    4d68:	06400613          	li	a2,100
    4d6c:	02600593          	li	a1,38
    4d70:	00e00513          	li	a0,14
    4d74:	fe447413          	andi	s0,s0,-28
    4d78:	ffffc097          	auipc	ra,0xffffc
    4d7c:	0d8080e7          	jalr	216(ra) # e50 <gfx_rect>
    4d80:	0fc40413          	addi	s0,s0,252
    4d84:	00040713          	mv	a4,s0
    4d88:	03800693          	li	a3,56
    4d8c:	06400613          	li	a2,100
    4d90:	02600593          	li	a1,38
    4d94:	00e00513          	li	a0,14
    4d98:	ffffc097          	auipc	ra,0xffffc
    4d9c:	168080e7          	jalr	360(ra) # f00 <gfx_box>
    4da0:	d80c8ae3          	beqz	s9,4b34 <run_game_snake+0x4e4>
    4da4:	0000b737          	lui	a4,0xb
    4da8:	c0c70713          	addi	a4,a4,-1012 # ac0c <LEDS+0x4d0>
    4dac:	00000693          	li	a3,0
    4db0:	00040613          	mv	a2,s0
    4db4:	02c00593          	li	a1,44
    4db8:	02200513          	li	a0,34
    4dbc:	ffffc097          	auipc	ra,0xffffc
    4dc0:	360080e7          	jalr	864(ra) # 111c <gfx_text>
    4dc4:	03a00593          	li	a1,58
    4dc8:	01800513          	li	a0,24
    4dcc:	00002097          	auipc	ra,0x2
    4dd0:	168080e7          	jalr	360(ra) # 6f34 <display_set_cursor>
    4dd4:	00000593          	li	a1,0
    4dd8:	0ff00513          	li	a0,255
    4ddc:	00002097          	auipc	ra,0x2
    4de0:	16c080e7          	jalr	364(ra) # 6f48 <display_set_front_back_color>
    4de4:	00812603          	lw	a2,8(sp)
    4de8:	0000b537          	lui	a0,0xb
    4dec:	00098593          	mv	a1,s3
    4df0:	c2450513          	addi	a0,a0,-988 # ac24 <LEDS+0x4e8>
    4df4:	00002097          	auipc	ra,0x2
    4df8:	418080e7          	jalr	1048(ra) # 720c <printf>
    4dfc:	0000b737          	lui	a4,0xb
    4e00:	c3470713          	addi	a4,a4,-972 # ac34 <LEDS+0x4f8>
    4e04:	00000693          	li	a3,0
    4e08:	01f00613          	li	a2,31
    4e0c:	04800593          	li	a1,72
    4e10:	01600513          	li	a0,22
    4e14:	ffffc097          	auipc	ra,0xffffc
    4e18:	308080e7          	jalr	776(ra) # 111c <gfx_text>
    4e1c:	0000b737          	lui	a4,0xb
    4e20:	01600513          	li	a0,22
    4e24:	c4470713          	addi	a4,a4,-956 # ac44 <LEDS+0x508>
    4e28:	00000693          	li	a3,0
    4e2c:	0b600613          	li	a2,182
    4e30:	05200593          	li	a1,82
    4e34:	ffffc097          	auipc	ra,0xffffc
    4e38:	2e8080e7          	jalr	744(ra) # 111c <gfx_text>
    4e3c:	07e00513          	li	a0,126
    4e40:	ffffd097          	auipc	ra,0xffffd
    4e44:	a18080e7          	jalr	-1512(ra) # 1858 <input_wait_release>
    4e48:	ffffc097          	auipc	ra,0xffffc
    4e4c:	758080e7          	jalr	1880(ra) # 15a0 <input_update>
    4e50:	00200513          	li	a0,2
    4e54:	ffffd097          	auipc	ra,0xffffd
    4e58:	924080e7          	jalr	-1756(ra) # 1778 <input_pressed>
    4e5c:	ce0502e3          	beqz	a0,4b40 <run_game_snake+0x4f0>
    4e60:	00200513          	li	a0,2
    4e64:	00ab2023          	sw	a0,0(s6)
    4e68:	ffffd097          	auipc	ra,0xffffd
    4e6c:	9f0080e7          	jalr	-1552(ra) # 1858 <input_wait_release>
    4e70:	849ff06f          	j	46b8 <run_game_snake+0x68>

00004e74 <draw_cell>:
    4e74:	fd010113          	addi	sp,sp,-48
    4e78:	01312e23          	sw	s3,28(sp)
    4e7c:	00159993          	slli	s3,a1,0x1
    4e80:	01812423          	sw	s8,8(sp)
    4e84:	00b989b3          	add	s3,s3,a1
    4e88:	00068c13          	mv	s8,a3
    4e8c:	0000c6b7          	lui	a3,0xc
    4e90:	00299993          	slli	s3,s3,0x2
    4e94:	c4068693          	addi	a3,a3,-960 # bc40 <s_grid>
    4e98:	013686b3          	add	a3,a3,s3
    4e9c:	02812423          	sw	s0,40(sp)
    4ea0:	02912223          	sw	s1,36(sp)
    4ea4:	01512a23          	sw	s5,20(sp)
    4ea8:	01612823          	sw	s6,16(sp)
    4eac:	01712623          	sw	s7,12(sp)
    4eb0:	00a686b3          	add	a3,a3,a0
    4eb4:	02112623          	sw	ra,44(sp)
    4eb8:	03212023          	sw	s2,32(sp)
    4ebc:	01412c23          	sw	s4,24(sp)
    4ec0:	0006c903          	lbu	s2,0(a3)
    4ec4:	00251413          	slli	s0,a0,0x2
    4ec8:	00259493          	slli	s1,a1,0x2
    4ecc:	00a40433          	add	s0,s0,a0
    4ed0:	00b484b3          	add	s1,s1,a1
    4ed4:	00141413          	slli	s0,s0,0x1
    4ed8:	00149493          	slli	s1,s1,0x1
    4edc:	00297693          	andi	a3,s2,2
    4ee0:	00060b93          	mv	s7,a2
    4ee4:	00440a93          	addi	s5,s0,4
    4ee8:	01048b13          	addi	s6,s1,16
    4eec:	1a068263          	beqz	a3,5090 <draw_cell+0x21c>
    4ef0:	00197913          	andi	s2,s2,1
    4ef4:	00050a13          	mv	s4,a0
    4ef8:	10090c63          	beqz	s2,5010 <draw_cell+0x19c>
    4efc:	10f59663          	bne	a1,a5,5008 <draw_cell+0x194>
    4f00:	10e51463          	bne	a0,a4,5008 <draw_cell+0x194>
    4f04:	0e000713          	li	a4,224
    4f08:	00a00693          	li	a3,10
    4f0c:	00068613          	mv	a2,a3
    4f10:	000b0593          	mv	a1,s6
    4f14:	000a8513          	mv	a0,s5
    4f18:	ffffc097          	auipc	ra,0xffffc
    4f1c:	f38080e7          	jalr	-200(ra) # e50 <gfx_rect>
    4f20:	00a00693          	li	a3,10
    4f24:	00068613          	mv	a2,a3
    4f28:	00000713          	li	a4,0
    4f2c:	000b0593          	mv	a1,s6
    4f30:	000a8513          	mv	a0,s5
    4f34:	ffffc097          	auipc	ra,0xffffc
    4f38:	fcc080e7          	jalr	-52(ra) # f00 <gfx_box>
    4f3c:	00400693          	li	a3,4
    4f40:	00068613          	mv	a2,a3
    4f44:	00000713          	li	a4,0
    4f48:	01348593          	addi	a1,s1,19
    4f4c:	00740513          	addi	a0,s0,7
    4f50:	ffffc097          	auipc	ra,0xffffc
    4f54:	f00080e7          	jalr	-256(ra) # e50 <gfx_rect>
    4f58:	00000613          	li	a2,0
    4f5c:	01248593          	addi	a1,s1,18
    4f60:	00840513          	addi	a0,s0,8
    4f64:	ffffc097          	auipc	ra,0xffffc
    4f68:	d8c080e7          	jalr	-628(ra) # cf0 <gfx_pixel>
    4f6c:	00000613          	li	a2,0
    4f70:	01748593          	addi	a1,s1,23
    4f74:	00940513          	addi	a0,s0,9
    4f78:	ffffc097          	auipc	ra,0xffffc
    4f7c:	d78080e7          	jalr	-648(ra) # cf0 <gfx_pixel>
    4f80:	00000613          	li	a2,0
    4f84:	01448593          	addi	a1,s1,20
    4f88:	00640513          	addi	a0,s0,6
    4f8c:	ffffc097          	auipc	ra,0xffffc
    4f90:	d64080e7          	jalr	-668(ra) # cf0 <gfx_pixel>
    4f94:	00000613          	li	a2,0
    4f98:	01548593          	addi	a1,s1,21
    4f9c:	00b40513          	addi	a0,s0,11
    4fa0:	ffffc097          	auipc	ra,0xffffc
    4fa4:	d50080e7          	jalr	-688(ra) # cf0 <gfx_pixel>
    4fa8:	0ff00613          	li	a2,255
    4fac:	01448593          	addi	a1,s1,20
    4fb0:	00840513          	addi	a0,s0,8
    4fb4:	ffffc097          	auipc	ra,0xffffc
    4fb8:	d3c080e7          	jalr	-708(ra) # cf0 <gfx_pixel>
    4fbc:	1c0b8863          	beqz	s7,518c <draw_cell+0x318>
    4fc0:	02812403          	lw	s0,40(sp)
    4fc4:	02c12083          	lw	ra,44(sp)
    4fc8:	02412483          	lw	s1,36(sp)
    4fcc:	02012903          	lw	s2,32(sp)
    4fd0:	01c12983          	lw	s3,28(sp)
    4fd4:	01812a03          	lw	s4,24(sp)
    4fd8:	00c12b83          	lw	s7,12(sp)
    4fdc:	00812c03          	lw	s8,8(sp)
    4fe0:	000b0593          	mv	a1,s6
    4fe4:	000a8513          	mv	a0,s5
    4fe8:	01012b03          	lw	s6,16(sp)
    4fec:	01412a83          	lw	s5,20(sp)
    4ff0:	00a00693          	li	a3,10
    4ff4:	0fc00713          	li	a4,252
    4ff8:	00068613          	mv	a2,a3
    4ffc:	03010113          	addi	sp,sp,48
    5000:	ffffc317          	auipc	t1,0xffffc
    5004:	f0030067          	jr	-256(t1) # f00 <gfx_box>
    5008:	08000713          	li	a4,128
    500c:	efdff06f          	j	4f08 <draw_cell+0x94>
    5010:	00a00693          	li	a3,10
    5014:	00068613          	mv	a2,a3
    5018:	00100713          	li	a4,1
    501c:	000b0593          	mv	a1,s6
    5020:	000a8513          	mv	a0,s5
    5024:	ffffc097          	auipc	ra,0xffffc
    5028:	e2c080e7          	jalr	-468(ra) # e50 <gfx_rect>
    502c:	00a00693          	li	a3,10
    5030:	00068613          	mv	a2,a3
    5034:	000a8513          	mv	a0,s5
    5038:	00000713          	li	a4,0
    503c:	000b0593          	mv	a1,s6
    5040:	ffffc097          	auipc	ra,0xffffc
    5044:	ec0080e7          	jalr	-320(ra) # f00 <gfx_box>
    5048:	0000c537          	lui	a0,0xc
    504c:	bbc50513          	addi	a0,a0,-1092 # bbbc <s_adj>
    5050:	01350533          	add	a0,a0,s3
    5054:	01450533          	add	a0,a0,s4
    5058:	00054683          	lbu	a3,0(a0)
    505c:	f60680e3          	beqz	a3,4fbc <draw_cell+0x148>
    5060:	0000b7b7          	lui	a5,0xb
    5064:	d9478793          	addi	a5,a5,-620 # ad94 <s_num_colors>
    5068:	00d787b3          	add	a5,a5,a3
    506c:	0007c603          	lbu	a2,0(a5)
    5070:	03068713          	addi	a4,a3,48
    5074:	0ff77713          	zext.b	a4,a4
    5078:	00100693          	li	a3,1
    507c:	01148593          	addi	a1,s1,17
    5080:	00740513          	addi	a0,s0,7
    5084:	ffffc097          	auipc	ra,0xffffc
    5088:	058080e7          	jalr	88(ra) # 10dc <gfx_char>
    508c:	f31ff06f          	j	4fbc <draw_cell+0x148>
    5090:	00a00693          	li	a3,10
    5094:	06d00713          	li	a4,109
    5098:	00068613          	mv	a2,a3
    509c:	000b0593          	mv	a1,s6
    50a0:	000a8513          	mv	a0,s5
    50a4:	ffffc097          	auipc	ra,0xffffc
    50a8:	dac080e7          	jalr	-596(ra) # e50 <gfx_rect>
    50ac:	0b600693          	li	a3,182
    50b0:	00900613          	li	a2,9
    50b4:	000b0593          	mv	a1,s6
    50b8:	000a8513          	mv	a0,s5
    50bc:	ffffc097          	auipc	ra,0xffffc
    50c0:	c8c080e7          	jalr	-884(ra) # d48 <gfx_hline>
    50c4:	0b600693          	li	a3,182
    50c8:	00900613          	li	a2,9
    50cc:	000b0593          	mv	a1,s6
    50d0:	000a8513          	mv	a0,s5
    50d4:	ffffc097          	auipc	ra,0xffffc
    50d8:	cf8080e7          	jalr	-776(ra) # dcc <gfx_vline>
    50dc:	02500693          	li	a3,37
    50e0:	00a00613          	li	a2,10
    50e4:	01948593          	addi	a1,s1,25
    50e8:	000a8513          	mv	a0,s5
    50ec:	ffffc097          	auipc	ra,0xffffc
    50f0:	c5c080e7          	jalr	-932(ra) # d48 <gfx_hline>
    50f4:	02500693          	li	a3,37
    50f8:	00a00613          	li	a2,10
    50fc:	000b0593          	mv	a1,s6
    5100:	00d40513          	addi	a0,s0,13
    5104:	ffffc097          	auipc	ra,0xffffc
    5108:	cc8080e7          	jalr	-824(ra) # dcc <gfx_vline>
    510c:	00497793          	andi	a5,s2,4
    5110:	ea0786e3          	beqz	a5,4fbc <draw_cell+0x148>
    5114:	00740993          	addi	s3,s0,7
    5118:	020c0263          	beqz	s8,513c <draw_cell+0x2c8>
    511c:	00197913          	andi	s2,s2,1
    5120:	00091e63          	bnez	s2,513c <draw_cell+0x2c8>
    5124:	05800713          	li	a4,88
    5128:	06d00693          	li	a3,109
    512c:	0fc00613          	li	a2,252
    5130:	01148593          	addi	a1,s1,17
    5134:	00098513          	mv	a0,s3
    5138:	f4dff06f          	j	5084 <draw_cell+0x210>
    513c:	01248593          	addi	a1,s1,18
    5140:	00940513          	addi	a0,s0,9
    5144:	00000693          	li	a3,0
    5148:	00600613          	li	a2,6
    514c:	ffffc097          	auipc	ra,0xffffc
    5150:	c80080e7          	jalr	-896(ra) # dcc <gfx_vline>
    5154:	01748593          	addi	a1,s1,23
    5158:	00098513          	mv	a0,s3
    515c:	00000693          	li	a3,0
    5160:	00500613          	li	a2,5
    5164:	ffffc097          	auipc	ra,0xffffc
    5168:	be4080e7          	jalr	-1052(ra) # d48 <gfx_hline>
    516c:	00300693          	li	a3,3
    5170:	0e000713          	li	a4,224
    5174:	00068613          	mv	a2,a3
    5178:	01248593          	addi	a1,s1,18
    517c:	00640513          	addi	a0,s0,6
    5180:	ffffc097          	auipc	ra,0xffffc
    5184:	cd0080e7          	jalr	-816(ra) # e50 <gfx_rect>
    5188:	e35ff06f          	j	4fbc <draw_cell+0x148>
    518c:	02c12083          	lw	ra,44(sp)
    5190:	02812403          	lw	s0,40(sp)
    5194:	02412483          	lw	s1,36(sp)
    5198:	02012903          	lw	s2,32(sp)
    519c:	01c12983          	lw	s3,28(sp)
    51a0:	01812a03          	lw	s4,24(sp)
    51a4:	01412a83          	lw	s5,20(sp)
    51a8:	01012b03          	lw	s6,16(sp)
    51ac:	00c12b83          	lw	s7,12(sp)
    51b0:	00812c03          	lw	s8,8(sp)
    51b4:	03010113          	addi	sp,sp,48
    51b8:	00008067          	ret

000051bc <reveal_cell>:
    51bc:	fc010113          	addi	sp,sp,-64
    51c0:	00159893          	slli	a7,a1,0x1
    51c4:	03212823          	sw	s2,48(sp)
    51c8:	00b888b3          	add	a7,a7,a1
    51cc:	0000c937          	lui	s2,0xc
    51d0:	c4090913          	addi	s2,s2,-960 # bc40 <s_grid>
    51d4:	00289893          	slli	a7,a7,0x2
    51d8:	011908b3          	add	a7,s2,a7
    51dc:	02112e23          	sw	ra,60(sp)
    51e0:	02812c23          	sw	s0,56(sp)
    51e4:	02912a23          	sw	s1,52(sp)
    51e8:	03312623          	sw	s3,44(sp)
    51ec:	03412423          	sw	s4,40(sp)
    51f0:	03512223          	sw	s5,36(sp)
    51f4:	03612023          	sw	s6,32(sp)
    51f8:	01712e23          	sw	s7,28(sp)
    51fc:	01812c23          	sw	s8,24(sp)
    5200:	01912a23          	sw	s9,20(sp)
    5204:	00a888b3          	add	a7,a7,a0
    5208:	0008c303          	lbu	t1,0(a7)
    520c:	00637e13          	andi	t3,t1,6
    5210:	020e0e63          	beqz	t3,524c <reveal_cell+0x90>
    5214:	00000513          	li	a0,0
    5218:	03c12083          	lw	ra,60(sp)
    521c:	03812403          	lw	s0,56(sp)
    5220:	03412483          	lw	s1,52(sp)
    5224:	03012903          	lw	s2,48(sp)
    5228:	02c12983          	lw	s3,44(sp)
    522c:	02812a03          	lw	s4,40(sp)
    5230:	02412a83          	lw	s5,36(sp)
    5234:	02012b03          	lw	s6,32(sp)
    5238:	01c12b83          	lw	s7,28(sp)
    523c:	01812c03          	lw	s8,24(sp)
    5240:	01412c83          	lw	s9,20(sp)
    5244:	04010113          	addi	sp,sp,64
    5248:	00008067          	ret
    524c:	00236e13          	ori	t3,t1,2
    5250:	00137313          	andi	t1,t1,1
    5254:	00030c63          	beqz	t1,526c <reveal_cell+0xb0>
    5258:	01c88023          	sb	t3,0(a7)
    525c:	00a7a023          	sw	a0,0(a5)
    5260:	00b82023          	sw	a1,0(a6)
    5264:	fff00513          	li	a0,-1
    5268:	fb1ff06f          	j	5218 <reveal_cell+0x5c>
    526c:	01c88023          	sb	t3,0(a7)
    5270:	00062783          	lw	a5,0(a2)
    5274:	0000ca37          	lui	s4,0xc
    5278:	0000cbb7          	lui	s7,0xc
    527c:	00178793          	addi	a5,a5,1
    5280:	00f62023          	sw	a5,0(a2)
    5284:	b38a0a13          	addi	s4,s4,-1224 # bb38 <s_bfsx>
    5288:	ab4b8b93          	addi	s7,s7,-1356 # bab4 <s_bfsy>
    528c:	0000cc37          	lui	s8,0xc
    5290:	00070b13          	mv	s6,a4
    5294:	00068a93          	mv	s5,a3
    5298:	00060413          	mv	s0,a2
    529c:	00aa0023          	sb	a0,0(s4)
    52a0:	00bb8023          	sb	a1,0(s7)
    52a4:	00100993          	li	s3,1
    52a8:	00000493          	li	s1,0
    52ac:	bbcc0c13          	addi	s8,s8,-1092 # bbbc <s_adj>
    52b0:	00200c93          	li	s9,2
    52b4:	009a07b3          	add	a5,s4,s1
    52b8:	0007c503          	lbu	a0,0(a5)
    52bc:	009b87b3          	add	a5,s7,s1
    52c0:	0007c583          	lbu	a1,0(a5)
    52c4:	41550833          	sub	a6,a0,s5
    52c8:	fff00793          	li	a5,-1
    52cc:	41658633          	sub	a2,a1,s6
    52d0:	00183813          	seqz	a6,a6
    52d4:	00163613          	seqz	a2,a2
    52d8:	00078713          	mv	a4,a5
    52dc:	00000693          	li	a3,0
    52e0:	00c87633          	and	a2,a6,a2
    52e4:	00b12623          	sw	a1,12(sp)
    52e8:	00a12423          	sw	a0,8(sp)
    52ec:	00000097          	auipc	ra,0x0
    52f0:	b88080e7          	jalr	-1144(ra) # 4e74 <draw_cell>
    52f4:	00c12583          	lw	a1,12(sp)
    52f8:	00812503          	lw	a0,8(sp)
    52fc:	00148493          	addi	s1,s1,1
    5300:	00159793          	slli	a5,a1,0x1
    5304:	00b787b3          	add	a5,a5,a1
    5308:	00279793          	slli	a5,a5,0x2
    530c:	00fc07b3          	add	a5,s8,a5
    5310:	00a787b3          	add	a5,a5,a0
    5314:	0007c783          	lbu	a5,0(a5)
    5318:	08079c63          	bnez	a5,53b0 <reveal_cell+0x1f4>
    531c:	fff58593          	addi	a1,a1,-1
    5320:	fff00713          	li	a4,-1
    5324:	00a90e33          	add	t3,s2,a0
    5328:	00158893          	addi	a7,a1,1
    532c:	00b5a793          	slti	a5,a1,11
    5330:	01103633          	snez	a2,a7
    5334:	00f67633          	and	a2,a2,a5
    5338:	00159793          	slli	a5,a1,0x1
    533c:	00b787b3          	add	a5,a5,a1
    5340:	00279793          	slli	a5,a5,0x2
    5344:	00fe07b3          	add	a5,t3,a5
    5348:	fff00813          	li	a6,-1
    534c:	010766b3          	or	a3,a4,a6
    5350:	04068463          	beqz	a3,5398 <reveal_cell+0x1dc>
    5354:	00a80333          	add	t1,a6,a0
    5358:	00c33693          	sltiu	a3,t1,12
    535c:	02068e63          	beqz	a3,5398 <reveal_cell+0x1dc>
    5360:	02060c63          	beqz	a2,5398 <reveal_cell+0x1dc>
    5364:	fff7c683          	lbu	a3,-1(a5)
    5368:	0076fe93          	andi	t4,a3,7
    536c:	020e9663          	bnez	t4,5398 <reveal_cell+0x1dc>
    5370:	0026e693          	ori	a3,a3,2
    5374:	fed78fa3          	sb	a3,-1(a5)
    5378:	00042683          	lw	a3,0(s0)
    537c:	00168693          	addi	a3,a3,1
    5380:	00d42023          	sw	a3,0(s0)
    5384:	013a06b3          	add	a3,s4,s3
    5388:	00668023          	sb	t1,0(a3)
    538c:	013b86b3          	add	a3,s7,s3
    5390:	00b68023          	sb	a1,0(a3)
    5394:	00198993          	addi	s3,s3,1
    5398:	00180813          	addi	a6,a6,1
    539c:	00178793          	addi	a5,a5,1
    53a0:	fb9816e3          	bne	a6,s9,534c <reveal_cell+0x190>
    53a4:	00170713          	addi	a4,a4,1
    53a8:	00088593          	mv	a1,a7
    53ac:	f7971ee3          	bne	a4,s9,5328 <reveal_cell+0x16c>
    53b0:	f134c2e3          	blt	s1,s3,52b4 <reveal_cell+0xf8>
    53b4:	e61ff06f          	j	5214 <reveal_cell+0x58>

000053b8 <draw_hud>:
    53b8:	fe010113          	addi	sp,sp,-32
    53bc:	00100713          	li	a4,1
    53c0:	00812c23          	sw	s0,24(sp)
    53c4:	00912a23          	sw	s1,20(sp)
    53c8:	01212823          	sw	s2,16(sp)
    53cc:	00f00693          	li	a3,15
    53d0:	00050913          	mv	s2,a0
    53d4:	00058493          	mv	s1,a1
    53d8:	00000513          	li	a0,0
    53dc:	00000593          	li	a1,0
    53e0:	00060413          	mv	s0,a2
    53e4:	08000613          	li	a2,128
    53e8:	00112e23          	sw	ra,28(sp)
    53ec:	ffffc097          	auipc	ra,0xffffc
    53f0:	a64080e7          	jalr	-1436(ra) # e50 <gfx_rect>
    53f4:	00e00693          	li	a3,14
    53f8:	08000613          	li	a2,128
    53fc:	00f00593          	li	a1,15
    5400:	00000513          	li	a0,0
    5404:	ffffc097          	auipc	ra,0xffffc
    5408:	944080e7          	jalr	-1724(ra) # d48 <gfx_hline>
    540c:	00400593          	li	a1,4
    5410:	00300513          	li	a0,3
    5414:	00002097          	auipc	ra,0x2
    5418:	b20080e7          	jalr	-1248(ra) # 6f34 <display_set_cursor>
    541c:	fff94513          	not	a0,s2
    5420:	41f55513          	srai	a0,a0,0x1f
    5424:	01057513          	andi	a0,a0,16
    5428:	00100593          	li	a1,1
    542c:	0e050513          	addi	a0,a0,224
    5430:	00002097          	auipc	ra,0x2
    5434:	b18080e7          	jalr	-1256(ra) # 6f48 <display_set_front_back_color>
    5438:	0000b537          	lui	a0,0xb
    543c:	00090593          	mv	a1,s2
    5440:	c5050513          	addi	a0,a0,-944 # ac50 <LEDS+0x514>
    5444:	00002097          	auipc	ra,0x2
    5448:	dc8080e7          	jalr	-568(ra) # 720c <printf>
    544c:	00100693          	li	a3,1
    5450:	0cd41663          	bne	s0,a3,551c <draw_hud+0x164>
    5454:	0000b737          	lui	a4,0xb
    5458:	c5870713          	addi	a4,a4,-936 # ac58 <LEDS+0x51c>
    545c:	0fc00613          	li	a2,252
    5460:	00400593          	li	a1,4
    5464:	02c00513          	li	a0,44
    5468:	ffffc097          	auipc	ra,0xffffc
    546c:	cb4080e7          	jalr	-844(ra) # 111c <gfx_text>
    5470:	03c00593          	li	a1,60
    5474:	00048513          	mv	a0,s1
    5478:	00001097          	auipc	ra,0x1
    547c:	754080e7          	jalr	1876(ra) # 6bcc <__modsi3>
    5480:	000017b7          	lui	a5,0x1
    5484:	76f78793          	addi	a5,a5,1903 # 176f <input_held+0xb>
    5488:	00050913          	mv	s2,a0
    548c:	06300413          	li	s0,99
    5490:	0097cc63          	blt	a5,s1,54a8 <draw_hud+0xf0>
    5494:	03c00593          	li	a1,60
    5498:	00048513          	mv	a0,s1
    549c:	00001097          	auipc	ra,0x1
    54a0:	6ac080e7          	jalr	1708(ra) # 6b48 <__divsi3>
    54a4:	00050413          	mv	s0,a0
    54a8:	00400593          	li	a1,4
    54ac:	05000513          	li	a0,80
    54b0:	00002097          	auipc	ra,0x2
    54b4:	a84080e7          	jalr	-1404(ra) # 6f34 <display_set_cursor>
    54b8:	00100593          	li	a1,1
    54bc:	0ff00513          	li	a0,255
    54c0:	00002097          	auipc	ra,0x2
    54c4:	a88080e7          	jalr	-1400(ra) # 6f48 <display_set_front_back_color>
    54c8:	00a00593          	li	a1,10
    54cc:	00090513          	mv	a0,s2
    54d0:	00001097          	auipc	ra,0x1
    54d4:	6fc080e7          	jalr	1788(ra) # 6bcc <__modsi3>
    54d8:	00a12623          	sw	a0,12(sp)
    54dc:	00a00593          	li	a1,10
    54e0:	00090513          	mv	a0,s2
    54e4:	00001097          	auipc	ra,0x1
    54e8:	664080e7          	jalr	1636(ra) # 6b48 <__divsi3>
    54ec:	00040593          	mv	a1,s0
    54f0:	01812403          	lw	s0,24(sp)
    54f4:	00c12683          	lw	a3,12(sp)
    54f8:	01c12083          	lw	ra,28(sp)
    54fc:	01412483          	lw	s1,20(sp)
    5500:	01012903          	lw	s2,16(sp)
    5504:	00050613          	mv	a2,a0
    5508:	0000b537          	lui	a0,0xb
    550c:	9b450513          	addi	a0,a0,-1612 # a9b4 <LEDS+0x278>
    5510:	02010113          	addi	sp,sp,32
    5514:	00002317          	auipc	t1,0x2
    5518:	cf830067          	jr	-776(t1) # 720c <printf>
    551c:	fff00793          	li	a5,-1
    5520:	00f41a63          	bne	s0,a5,5534 <draw_hud+0x17c>
    5524:	0000b737          	lui	a4,0xb
    5528:	c6070713          	addi	a4,a4,-928 # ac60 <LEDS+0x524>
    552c:	0e000613          	li	a2,224
    5530:	f31ff06f          	j	5460 <draw_hud+0xa8>
    5534:	0000b737          	lui	a4,0xb
    5538:	c6870713          	addi	a4,a4,-920 # ac68 <LEDS+0x52c>
    553c:	01c00613          	li	a2,28
    5540:	00400593          	li	a1,4
    5544:	02a00513          	li	a0,42
    5548:	f21ff06f          	j	5468 <draw_hud+0xb0>

0000554c <run_game_mines>:
    554c:	f9010113          	addi	sp,sp,-112
    5550:	05812423          	sw	s8,72(sp)
    5554:	00050c13          	mv	s8,a0
    5558:	07e00513          	li	a0,126
    555c:	05612823          	sw	s6,80(sp)
    5560:	06112623          	sw	ra,108(sp)
    5564:	06812423          	sw	s0,104(sp)
    5568:	06912223          	sw	s1,100(sp)
    556c:	07212023          	sw	s2,96(sp)
    5570:	05312e23          	sw	s3,92(sp)
    5574:	05412c23          	sw	s4,88(sp)
    5578:	05512a23          	sw	s5,84(sp)
    557c:	05712623          	sw	s7,76(sp)
    5580:	05912223          	sw	s9,68(sp)
    5584:	05a12023          	sw	s10,64(sp)
    5588:	03b12e23          	sw	s11,60(sp)
    558c:	ffffc097          	auipc	ra,0xffffc
    5590:	2cc080e7          	jalr	716(ra) # 1858 <input_wait_release>
    5594:	0000c7b7          	lui	a5,0xc
    5598:	bbc78793          	addi	a5,a5,-1092 # bbbc <s_adj>
    559c:	00f12223          	sw	a5,4(sp)
    55a0:	0000a7b7          	lui	a5,0xa
    55a4:	73c7a783          	lw	a5,1852(a5) # a73c <LEDS>
    55a8:	00f12023          	sw	a5,0(sp)
    55ac:	0000a7b7          	lui	a5,0xa
    55b0:	7287ab03          	lw	s6,1832(a5) # a728 <SNDGEN>
    55b4:	00000513          	li	a0,0
    55b8:	ffffb097          	auipc	ra,0xffffb
    55bc:	6f8080e7          	jalr	1784(ra) # cb0 <gfx_clear>
    55c0:	00000793          	li	a5,0
    55c4:	0000c5b7          	lui	a1,0xc
    55c8:	00c00513          	li	a0,12
    55cc:	08400813          	li	a6,132
    55d0:	00412683          	lw	a3,4(sp)
    55d4:	00000713          	li	a4,0
    55d8:	00d78633          	add	a2,a5,a3
    55dc:	c4058a13          	addi	s4,a1,-960 # bc40 <s_grid>
    55e0:	014786b3          	add	a3,a5,s4
    55e4:	00e686b3          	add	a3,a3,a4
    55e8:	00068023          	sb	zero,0(a3)
    55ec:	00e606b3          	add	a3,a2,a4
    55f0:	00068023          	sb	zero,0(a3)
    55f4:	00170713          	addi	a4,a4,1
    55f8:	fea712e3          	bne	a4,a0,55dc <run_game_mines+0x90>
    55fc:	00c78793          	addi	a5,a5,12
    5600:	fd0798e3          	bne	a5,a6,55d0 <run_game_mines+0x84>
    5604:	fff00793          	li	a5,-1
    5608:	02012223          	sw	zero,36(sp)
    560c:	02f12423          	sw	a5,40(sp)
    5610:	02f12623          	sw	a5,44(sp)
    5614:	c0002df3          	rdcycle	s11
    5618:	c0002cf3          	rdcycle	s9
    561c:	00000493          	li	s1,0
    5620:	00c00993          	li	s3,12
    5624:	00b00a93          	li	s5,11
    5628:	ffb48913          	addi	s2,s1,-5
    562c:	00193913          	seqz	s2,s2
    5630:	00000413          	li	s0,0
    5634:	ffa40613          	addi	a2,s0,-6
    5638:	fff00793          	li	a5,-1
    563c:	00163613          	seqz	a2,a2
    5640:	00040513          	mv	a0,s0
    5644:	00078713          	mv	a4,a5
    5648:	00000693          	li	a3,0
    564c:	00c97633          	and	a2,s2,a2
    5650:	00048593          	mv	a1,s1
    5654:	00140413          	addi	s0,s0,1
    5658:	00000097          	auipc	ra,0x0
    565c:	81c080e7          	jalr	-2020(ra) # 4e74 <draw_cell>
    5660:	fd341ae3          	bne	s0,s3,5634 <run_game_mines+0xe8>
    5664:	00148493          	addi	s1,s1,1
    5668:	fd5490e3          	bne	s1,s5,5628 <run_game_mines+0xdc>
    566c:	00000613          	li	a2,0
    5670:	00000593          	li	a1,0
    5674:	01000513          	li	a0,16
    5678:	00000097          	auipc	ra,0x0
    567c:	d40080e7          	jalr	-704(ra) # 53b8 <draw_hud>
    5680:	00012783          	lw	a5,0(sp)
    5684:	00000d13          	li	s10,0
    5688:	00000a93          	li	s5,0
    568c:	0007a023          	sw	zero,0(a5)
    5690:	fff00793          	li	a5,-1
    5694:	00f12423          	sw	a5,8(sp)
    5698:	fffff7b7          	lui	a5,0xfffff
    569c:	ffe78793          	addi	a5,a5,-2 # ffffeffe <__stacktop+0xfffeeffe>
    56a0:	00000993          	li	s3,0
    56a4:	00000b93          	li	s7,0
    56a8:	00100913          	li	s2,1
    56ac:	00500493          	li	s1,5
    56b0:	00600413          	li	s0,6
    56b4:	00f12623          	sw	a5,12(sp)
    56b8:	ffffc097          	auipc	ra,0xffffc
    56bc:	ee8080e7          	jalr	-280(ra) # 15a0 <input_update>
    56c0:	00400513          	li	a0,4
    56c4:	ffffc097          	auipc	ra,0xffffc
    56c8:	0a0080e7          	jalr	160(ra) # 1764 <input_held>
    56cc:	06050a63          	beqz	a0,5740 <run_game_mines+0x1f4>
    56d0:	00400513          	li	a0,4
    56d4:	ffffc097          	auipc	ra,0xffffc
    56d8:	0cc080e7          	jalr	204(ra) # 17a0 <input_held_ms>
    56dc:	28900793          	li	a5,649
    56e0:	06a7f063          	bgeu	a5,a0,5740 <run_game_mines+0x1f4>
    56e4:	0000a7b7          	lui	a5,0xa
    56e8:	7287a783          	lw	a5,1832(a5) # a728 <SNDGEN>
    56ec:	00100713          	li	a4,1
    56f0:	00e7a023          	sw	a4,0(a5)
    56f4:	00400513          	li	a0,4
    56f8:	ffffc097          	auipc	ra,0xffffc
    56fc:	160080e7          	jalr	352(ra) # 1858 <input_wait_release>
    5700:	06c12083          	lw	ra,108(sp)
    5704:	06812403          	lw	s0,104(sp)
    5708:	06412483          	lw	s1,100(sp)
    570c:	06012903          	lw	s2,96(sp)
    5710:	05c12983          	lw	s3,92(sp)
    5714:	05812a03          	lw	s4,88(sp)
    5718:	05412a83          	lw	s5,84(sp)
    571c:	05012b03          	lw	s6,80(sp)
    5720:	04c12b83          	lw	s7,76(sp)
    5724:	04412c83          	lw	s9,68(sp)
    5728:	04012d03          	lw	s10,64(sp)
    572c:	03c12d83          	lw	s11,60(sp)
    5730:	000c0513          	mv	a0,s8
    5734:	04812c03          	lw	s8,72(sp)
    5738:	07010113          	addi	sp,sp,112
    573c:	00008067          	ret
    5740:	00400513          	li	a0,4
    5744:	ffffc097          	auipc	ra,0xffffc
    5748:	048080e7          	jalr	72(ra) # 178c <input_released>
    574c:	08050a63          	beqz	a0,57e0 <run_game_mines+0x294>
    5750:	00400513          	li	a0,4
    5754:	ffffc097          	auipc	ra,0xffffc
    5758:	0c8080e7          	jalr	200(ra) # 181c <input_last_release_ms>
    575c:	28900793          	li	a5,649
    5760:	08a7e063          	bltu	a5,a0,57e0 <run_game_mines+0x294>
    5764:	00149793          	slli	a5,s1,0x1
    5768:	009787b3          	add	a5,a5,s1
    576c:	00279793          	slli	a5,a5,0x2
    5770:	00fa07b3          	add	a5,s4,a5
    5774:	008787b3          	add	a5,a5,s0
    5778:	0007c703          	lbu	a4,0(a5)
    577c:	00277693          	andi	a3,a4,2
    5780:	06069063          	bnez	a3,57e0 <run_game_mines+0x294>
    5784:	00477693          	andi	a3,a4,4
    5788:	18068463          	beqz	a3,5910 <run_game_mines+0x3c4>
    578c:	ffb77713          	andi	a4,a4,-5
    5790:	00e78023          	sb	a4,0(a5)
    5794:	fffb8b93          	addi	s7,s7,-1
    5798:	00100793          	li	a5,1
    579c:	00fb2023          	sw	a5,0(s6)
    57a0:	fff00793          	li	a5,-1
    57a4:	00078713          	mv	a4,a5
    57a8:	00000693          	li	a3,0
    57ac:	00100613          	li	a2,1
    57b0:	00048593          	mv	a1,s1
    57b4:	00040513          	mv	a0,s0
    57b8:	fffff097          	auipc	ra,0xfffff
    57bc:	6bc080e7          	jalr	1724(ra) # 4e74 <draw_cell>
    57c0:	01000513          	li	a0,16
    57c4:	00000613          	li	a2,0
    57c8:	00098593          	mv	a1,s3
    57cc:	41750533          	sub	a0,a0,s7
    57d0:	00000097          	auipc	ra,0x0
    57d4:	be8080e7          	jalr	-1048(ra) # 53b8 <draw_hud>
    57d8:	00012783          	lw	a5,0(sp)
    57dc:	0177a023          	sw	s7,0(a5)
    57e0:	00800513          	li	a0,8
    57e4:	ffffc097          	auipc	ra,0xffffc
    57e8:	f94080e7          	jalr	-108(ra) # 1778 <input_pressed>
    57ec:	12050c63          	beqz	a0,5924 <run_game_mines+0x3d8>
    57f0:	c0002cf3          	rdcycle	s9
    57f4:	00000d13          	li	s10,0
    57f8:	00b00593          	li	a1,11
    57fc:	00a48513          	addi	a0,s1,10
    5800:	00001097          	auipc	ra,0x1
    5804:	3cc080e7          	jalr	972(ra) # 6bcc <__modsi3>
    5808:	00050893          	mv	a7,a0
    580c:	00040813          	mv	a6,s0
    5810:	00800a93          	li	s5,8
    5814:	fff00793          	li	a5,-1
    5818:	00078713          	mv	a4,a5
    581c:	00048593          	mv	a1,s1
    5820:	00040513          	mv	a0,s0
    5824:	00000693          	li	a3,0
    5828:	00000613          	li	a2,0
    582c:	01112a23          	sw	a7,20(sp)
    5830:	01012823          	sw	a6,16(sp)
    5834:	fffff097          	auipc	ra,0xfffff
    5838:	640080e7          	jalr	1600(ra) # 4e74 <draw_cell>
    583c:	01412583          	lw	a1,20(sp)
    5840:	01012503          	lw	a0,16(sp)
    5844:	fff00793          	li	a5,-1
    5848:	00078713          	mv	a4,a5
    584c:	00000693          	li	a3,0
    5850:	00100613          	li	a2,1
    5854:	fffff097          	auipc	ra,0xfffff
    5858:	620080e7          	jalr	1568(ra) # 4e74 <draw_cell>
    585c:	01412483          	lw	s1,20(sp)
    5860:	01012403          	lw	s0,16(sp)
    5864:	00200513          	li	a0,2
    5868:	ffffc097          	auipc	ra,0xffffc
    586c:	f10080e7          	jalr	-240(ra) # 1778 <input_pressed>
    5870:	60050263          	beqz	a0,5e74 <run_game_mines+0x928>
    5874:	28090c63          	beqz	s2,5b0c <run_game_mines+0x5c0>
    5878:	00000993          	li	s3,0
    587c:	01000d93          	li	s11,16
    5880:	00c00513          	li	a0,12
    5884:	ffffc097          	auipc	ra,0xffffc
    5888:	ac4080e7          	jalr	-1340(ra) # 1348 <rng_range>
    588c:	00a12823          	sw	a0,16(sp)
    5890:	00b00513          	li	a0,11
    5894:	ffffc097          	auipc	ra,0xffffc
    5898:	ab4080e7          	jalr	-1356(ra) # 1348 <rng_range>
    589c:	01012703          	lw	a4,16(sp)
    58a0:	408707b3          	sub	a5,a4,s0
    58a4:	00178793          	addi	a5,a5,1
    58a8:	0037b793          	sltiu	a5,a5,3
    58ac:	00078a63          	beqz	a5,58c0 <run_game_mines+0x374>
    58b0:	409507b3          	sub	a5,a0,s1
    58b4:	00178793          	addi	a5,a5,1
    58b8:	0037b793          	sltiu	a5,a5,3
    58bc:	fc0792e3          	bnez	a5,5880 <run_game_mines+0x334>
    58c0:	00151793          	slli	a5,a0,0x1
    58c4:	00a78533          	add	a0,a5,a0
    58c8:	00251513          	slli	a0,a0,0x2
    58cc:	00aa0533          	add	a0,s4,a0
    58d0:	00e50533          	add	a0,a0,a4
    58d4:	00054783          	lbu	a5,0(a0)
    58d8:	0017f713          	andi	a4,a5,1
    58dc:	fa0712e3          	bnez	a4,5880 <run_game_mines+0x334>
    58e0:	0017e793          	ori	a5,a5,1
    58e4:	00f50023          	sb	a5,0(a0)
    58e8:	00198993          	addi	s3,s3,1
    58ec:	f9b99ae3          	bne	s3,s11,5880 <run_game_mines+0x334>
    58f0:	00412803          	lw	a6,4(sp)
    58f4:	00000593          	li	a1,0
    58f8:	00200e13          	li	t3,2
    58fc:	ff4a0e93          	addi	t4,s4,-12
    5900:	00c00f13          	li	t5,12
    5904:	00b00f93          	li	t6,11
    5908:	00000693          	li	a3,0
    590c:	1d80006f          	j	5ae4 <run_game_mines+0x598>
    5910:	00476713          	ori	a4,a4,4
    5914:	00e78023          	sb	a4,0(a5)
    5918:	001b8b93          	addi	s7,s7,1
    591c:	00300793          	li	a5,3
    5920:	e7dff06f          	j	579c <run_game_mines+0x250>
    5924:	00a12823          	sw	a0,16(sp)
    5928:	01000513          	li	a0,16
    592c:	ffffc097          	auipc	ra,0xffffc
    5930:	e4c080e7          	jalr	-436(ra) # 1778 <input_pressed>
    5934:	02050a63          	beqz	a0,5968 <run_game_mines+0x41c>
    5938:	c0002cf3          	rdcycle	s9
    593c:	01012783          	lw	a5,16(sp)
    5940:	00b00593          	li	a1,11
    5944:	00148513          	addi	a0,s1,1
    5948:	00f12823          	sw	a5,16(sp)
    594c:	00001097          	auipc	ra,0x1
    5950:	280080e7          	jalr	640(ra) # 6bcc <__modsi3>
    5954:	00050893          	mv	a7,a0
    5958:	01012d03          	lw	s10,16(sp)
    595c:	00040813          	mv	a6,s0
    5960:	01000a93          	li	s5,16
    5964:	eb1ff06f          	j	5814 <run_game_mines+0x2c8>
    5968:	00a12823          	sw	a0,16(sp)
    596c:	02000513          	li	a0,32
    5970:	ffffc097          	auipc	ra,0xffffc
    5974:	e08080e7          	jalr	-504(ra) # 1778 <input_pressed>
    5978:	02050a63          	beqz	a0,59ac <run_game_mines+0x460>
    597c:	c0002cf3          	rdcycle	s9
    5980:	01012703          	lw	a4,16(sp)
    5984:	00c00593          	li	a1,12
    5988:	00b40513          	addi	a0,s0,11
    598c:	00e12823          	sw	a4,16(sp)
    5990:	00001097          	auipc	ra,0x1
    5994:	23c080e7          	jalr	572(ra) # 6bcc <__modsi3>
    5998:	00050813          	mv	a6,a0
    599c:	01012d03          	lw	s10,16(sp)
    59a0:	00048893          	mv	a7,s1
    59a4:	02000a93          	li	s5,32
    59a8:	e6dff06f          	j	5814 <run_game_mines+0x2c8>
    59ac:	00a12823          	sw	a0,16(sp)
    59b0:	04000513          	li	a0,64
    59b4:	ffffc097          	auipc	ra,0xffffc
    59b8:	dc4080e7          	jalr	-572(ra) # 1778 <input_pressed>
    59bc:	02050a63          	beqz	a0,59f0 <run_game_mines+0x4a4>
    59c0:	c0002cf3          	rdcycle	s9
    59c4:	01012783          	lw	a5,16(sp)
    59c8:	00c00593          	li	a1,12
    59cc:	00140513          	addi	a0,s0,1
    59d0:	00f12823          	sw	a5,16(sp)
    59d4:	00001097          	auipc	ra,0x1
    59d8:	1f8080e7          	jalr	504(ra) # 6bcc <__modsi3>
    59dc:	00050813          	mv	a6,a0
    59e0:	01012d03          	lw	s10,16(sp)
    59e4:	00048893          	mv	a7,s1
    59e8:	04000a93          	li	s5,64
    59ec:	e29ff06f          	j	5814 <run_game_mines+0x2c8>
    59f0:	e60a8ae3          	beqz	s5,5864 <run_game_mines+0x318>
    59f4:	000a8513          	mv	a0,s5
    59f8:	ffffc097          	auipc	ra,0xffffc
    59fc:	d6c080e7          	jalr	-660(ra) # 1764 <input_held>
    5a00:	06050463          	beqz	a0,5a68 <run_game_mines+0x51c>
    5a04:	001d3713          	seqz	a4,s10
    5a08:	40e00733          	neg	a4,a4
    5a0c:	09177713          	andi	a4,a4,145
    5a10:	c00026f3          	rdcycle	a3
    5a14:	0003d7b7          	lui	a5,0x3d
    5a18:	419686b3          	sub	a3,a3,s9
    5a1c:	09078793          	addi	a5,a5,144 # 3d090 <__stacktop+0x2d090>
    5a20:	00071663          	bnez	a4,5a2c <run_game_mines+0x4e0>
    5a24:	0001a7b7          	lui	a5,0x1a
    5a28:	a2878793          	addi	a5,a5,-1496 # 19a28 <__stacktop+0x9a28>
    5a2c:	e2f6ece3          	bltu	a3,a5,5864 <run_game_mines+0x318>
    5a30:	c0002cf3          	rdcycle	s9
    5a34:	00800793          	li	a5,8
    5a38:	00fa9663          	bne	s5,a5,5a44 <run_game_mines+0x4f8>
    5a3c:	00100d13          	li	s10,1
    5a40:	db9ff06f          	j	57f8 <run_game_mines+0x2ac>
    5a44:	01000793          	li	a5,16
    5a48:	00fa9663          	bne	s5,a5,5a54 <run_game_mines+0x508>
    5a4c:	00100793          	li	a5,1
    5a50:	ef1ff06f          	j	5940 <run_game_mines+0x3f4>
    5a54:	02000713          	li	a4,32
    5a58:	00100793          	li	a5,1
    5a5c:	f6ea96e3          	bne	s5,a4,59c8 <run_game_mines+0x47c>
    5a60:	00078713          	mv	a4,a5
    5a64:	f21ff06f          	j	5984 <run_game_mines+0x438>
    5a68:	00000a93          	li	s5,0
    5a6c:	df9ff06f          	j	5864 <run_game_mines+0x318>
    5a70:	00a767b3          	or	a5,a4,a0
    5a74:	00079463          	bnez	a5,5a7c <run_game_mines+0x530>
    5a78:	00090713          	mv	a4,s2
    5a7c:	00d707b3          	add	a5,a4,a3
    5a80:	00c7b793          	sltiu	a5,a5,12
    5a84:	02078463          	beqz	a5,5aac <run_game_mines+0x560>
    5a88:	02030263          	beqz	t1,5aac <run_game_mines+0x560>
    5a8c:	00161793          	slli	a5,a2,0x1
    5a90:	00c787b3          	add	a5,a5,a2
    5a94:	00279793          	slli	a5,a5,0x2
    5a98:	00f287b3          	add	a5,t0,a5
    5a9c:	00e787b3          	add	a5,a5,a4
    5aa0:	0007c783          	lbu	a5,0(a5)
    5aa4:	0017f793          	andi	a5,a5,1
    5aa8:	00f888b3          	add	a7,a7,a5
    5aac:	00170713          	addi	a4,a4,1
    5ab0:	fdc710e3          	bne	a4,t3,5a70 <run_game_mines+0x524>
    5ab4:	00150513          	addi	a0,a0,1
    5ab8:	00160613          	addi	a2,a2,1
    5abc:	00e50c63          	beq	a0,a4,5ad4 <run_game_mines+0x588>
    5ac0:	00c12783          	lw	a5,12(sp)
    5ac4:	fff00713          	li	a4,-1
    5ac8:	40c7d333          	sra	t1,a5,a2
    5acc:	00137313          	andi	t1,t1,1
    5ad0:	fa1ff06f          	j	5a70 <run_game_mines+0x524>
    5ad4:	00d807b3          	add	a5,a6,a3
    5ad8:	01178023          	sb	a7,0(a5)
    5adc:	00168693          	addi	a3,a3,1
    5ae0:	01e68c63          	beq	a3,t5,5af8 <run_game_mines+0x5ac>
    5ae4:	00058613          	mv	a2,a1
    5ae8:	00000893          	li	a7,0
    5aec:	fff00513          	li	a0,-1
    5af0:	00de82b3          	add	t0,t4,a3
    5af4:	fcdff06f          	j	5ac0 <run_game_mines+0x574>
    5af8:	00158593          	addi	a1,a1,1
    5afc:	00c80813          	addi	a6,a6,12
    5b00:	e1f594e3          	bne	a1,t6,5908 <run_game_mines+0x3bc>
    5b04:	c0002df3          	rdcycle	s11
    5b08:	00000993          	li	s3,0
    5b0c:	00149793          	slli	a5,s1,0x1
    5b10:	009787b3          	add	a5,a5,s1
    5b14:	00279793          	slli	a5,a5,0x2
    5b18:	00fa0733          	add	a4,s4,a5
    5b1c:	00870733          	add	a4,a4,s0
    5b20:	00074703          	lbu	a4,0(a4)
    5b24:	00277693          	andi	a3,a4,2
    5b28:	06069c63          	bnez	a3,5ba0 <run_game_mines+0x654>
    5b2c:	00477713          	andi	a4,a4,4
    5b30:	06071063          	bnez	a4,5b90 <run_game_mines+0x644>
    5b34:	02810793          	addi	a5,sp,40
    5b38:	02c10813          	addi	a6,sp,44
    5b3c:	00048713          	mv	a4,s1
    5b40:	00040693          	mv	a3,s0
    5b44:	02410613          	addi	a2,sp,36
    5b48:	00048593          	mv	a1,s1
    5b4c:	00040513          	mv	a0,s0
    5b50:	fffff097          	auipc	ra,0xfffff
    5b54:	66c080e7          	jalr	1644(ra) # 51bc <reveal_cell>
    5b58:	fff00793          	li	a5,-1
    5b5c:	00050913          	mv	s2,a0
    5b60:	12f50063          	beq	a0,a5,5c80 <run_game_mines+0x734>
    5b64:	00300713          	li	a4,3
    5b68:	00100793          	li	a5,1
    5b6c:	00875863          	bge	a4,s0,5b7c <run_game_mines+0x630>
    5b70:	00842793          	slti	a5,s0,8
    5b74:	0017b793          	seqz	a5,a5
    5b78:	00179793          	slli	a5,a5,0x1
    5b7c:	90055737          	lui	a4,0x90055
    5b80:	01a79793          	slli	a5,a5,0x1a
    5b84:	32e70713          	addi	a4,a4,814 # 9005532e <__stacktop+0x9004532e>
    5b88:	00e7e7b3          	or	a5,a5,a4
    5b8c:	00fb2023          	sw	a5,0(s6)
    5b90:	02412903          	lw	s2,36(sp)
    5b94:	07492913          	slti	s2,s2,116
    5b98:	00193913          	seqz	s2,s2
    5b9c:	0e40006f          	j	5c80 <run_game_mines+0x734>
    5ba0:	00412703          	lw	a4,4(sp)
    5ba4:	00f707b3          	add	a5,a4,a5
    5ba8:	008787b3          	add	a5,a5,s0
    5bac:	0007c503          	lbu	a0,0(a5)
    5bb0:	fe0500e3          	beqz	a0,5b90 <run_game_mines+0x644>
    5bb4:	fff48693          	addi	a3,s1,-1
    5bb8:	fff00613          	li	a2,-1
    5bbc:	00000593          	li	a1,0
    5bc0:	00200893          	li	a7,2
    5bc4:	01440333          	add	t1,s0,s4
    5bc8:	00b6b813          	sltiu	a6,a3,11
    5bcc:	fff00713          	li	a4,-1
    5bd0:	00e667b3          	or	a5,a2,a4
    5bd4:	00079463          	bnez	a5,5bdc <run_game_mines+0x690>
    5bd8:	00100713          	li	a4,1
    5bdc:	00e407b3          	add	a5,s0,a4
    5be0:	00c7b793          	sltiu	a5,a5,12
    5be4:	02078663          	beqz	a5,5c10 <run_game_mines+0x6c4>
    5be8:	02080463          	beqz	a6,5c10 <run_game_mines+0x6c4>
    5bec:	00169793          	slli	a5,a3,0x1
    5bf0:	00d787b3          	add	a5,a5,a3
    5bf4:	00279793          	slli	a5,a5,0x2
    5bf8:	006787b3          	add	a5,a5,t1
    5bfc:	00e787b3          	add	a5,a5,a4
    5c00:	0007c783          	lbu	a5,0(a5)
    5c04:	0047f793          	andi	a5,a5,4
    5c08:	00f037b3          	snez	a5,a5
    5c0c:	00f585b3          	add	a1,a1,a5
    5c10:	00170713          	addi	a4,a4,1
    5c14:	fb171ee3          	bne	a4,a7,5bd0 <run_game_mines+0x684>
    5c18:	00160613          	addi	a2,a2,1
    5c1c:	00168693          	addi	a3,a3,1
    5c20:	fae614e3          	bne	a2,a4,5bc8 <run_game_mines+0x67c>
    5c24:	f6b516e3          	bne	a0,a1,5b90 <run_game_mines+0x644>
    5c28:	fff00893          	li	a7,-1
    5c2c:	00000313          	li	t1,0
    5c30:	00200e13          	li	t3,2
    5c34:	009885b3          	add	a1,a7,s1
    5c38:	00b5be93          	sltiu	t4,a1,11
    5c3c:	fff00913          	li	s2,-1
    5c40:	0128e7b3          	or	a5,a7,s2
    5c44:	00079463          	bnez	a5,5c4c <run_game_mines+0x700>
    5c48:	00100913          	li	s2,1
    5c4c:	01240533          	add	a0,s0,s2
    5c50:	00c53793          	sltiu	a5,a0,12
    5c54:	00078463          	beqz	a5,5c5c <run_game_mines+0x710>
    5c58:	1a0e9c63          	bnez	t4,5e10 <run_game_mines+0x8c4>
    5c5c:	00000793          	li	a5,0
    5c60:	00190913          	addi	s2,s2,1
    5c64:	01c90463          	beq	s2,t3,5c6c <run_game_mines+0x720>
    5c68:	fc078ce3          	beqz	a5,5c40 <run_game_mines+0x6f4>
    5c6c:	00188893          	addi	a7,a7,1
    5c70:	1fc88a63          	beq	a7,t3,5e64 <run_game_mines+0x918>
    5c74:	fc0780e3          	beqz	a5,5c34 <run_game_mines+0x6e8>
    5c78:	fff00913          	li	s2,-1
    5c7c:	f0030ae3          	beqz	t1,5b90 <run_game_mines+0x644>
    5c80:	c0002773          	rdcycle	a4
    5c84:	000f47b7          	lui	a5,0xf4
    5c88:	41b70733          	sub	a4,a4,s11
    5c8c:	23f78793          	addi	a5,a5,575 # f423f <__stacktop+0xe423f>
    5c90:	02e7fc63          	bgeu	a5,a4,5cc8 <run_game_mines+0x77c>
    5c94:	000f47b7          	lui	a5,0xf4
    5c98:	24078793          	addi	a5,a5,576 # f4240 <__stacktop+0xe4240>
    5c9c:	00fd8db3          	add	s11,s11,a5
    5ca0:	00812783          	lw	a5,8(sp)
    5ca4:	00198993          	addi	s3,s3,1
    5ca8:	00f98e63          	beq	s3,a5,5cc4 <run_game_mines+0x778>
    5cac:	01000513          	li	a0,16
    5cb0:	00000613          	li	a2,0
    5cb4:	00098593          	mv	a1,s3
    5cb8:	41750533          	sub	a0,a0,s7
    5cbc:	fffff097          	auipc	ra,0xfffff
    5cc0:	6fc080e7          	jalr	1788(ra) # 53b8 <draw_hud>
    5cc4:	01312423          	sw	s3,8(sp)
    5cc8:	9e0908e3          	beqz	s2,56b8 <run_game_mines+0x16c>
    5ccc:	fff00793          	li	a5,-1
    5cd0:	1af91663          	bne	s2,a5,5e7c <run_game_mines+0x930>
    5cd4:	923007b7          	lui	a5,0x92300
    5cd8:	70878793          	addi	a5,a5,1800 # 92300708 <__stacktop+0x922f0708>
    5cdc:	00fb2023          	sw	a5,0(s6)
    5ce0:	00100593          	li	a1,1
    5ce4:	16800513          	li	a0,360
    5ce8:	ffffb097          	auipc	ra,0xffffb
    5cec:	6f4080e7          	jalr	1780(ra) # 13dc <hw_fx_shake>
    5cf0:	00012703          	lw	a4,0(sp)
    5cf4:	0aa00793          	li	a5,170
    5cf8:	00000a93          	li	s5,0
    5cfc:	00f72023          	sw	a5,0(a4)
    5d00:	00c00c93          	li	s9,12
    5d04:	00b00d13          	li	s10,11
    5d08:	000a0493          	mv	s1,s4
    5d0c:	00000413          	li	s0,0
    5d10:	0004c783          	lbu	a5,0(s1)
    5d14:	0017f713          	andi	a4,a5,1
    5d18:	00070663          	beqz	a4,5d24 <run_game_mines+0x7d8>
    5d1c:	0027e793          	ori	a5,a5,2
    5d20:	00f48023          	sb	a5,0(s1)
    5d24:	02c12783          	lw	a5,44(sp)
    5d28:	02812703          	lw	a4,40(sp)
    5d2c:	00040513          	mv	a0,s0
    5d30:	00100693          	li	a3,1
    5d34:	00000613          	li	a2,0
    5d38:	000a8593          	mv	a1,s5
    5d3c:	00140413          	addi	s0,s0,1
    5d40:	fffff097          	auipc	ra,0xfffff
    5d44:	134080e7          	jalr	308(ra) # 4e74 <draw_cell>
    5d48:	00148493          	addi	s1,s1,1
    5d4c:	fd9412e3          	bne	s0,s9,5d10 <run_game_mines+0x7c4>
    5d50:	001a8a93          	addi	s5,s5,1
    5d54:	00ca0a13          	addi	s4,s4,12
    5d58:	fbaa98e3          	bne	s5,s10,5d08 <run_game_mines+0x7bc>
    5d5c:	01000513          	li	a0,16
    5d60:	fff00613          	li	a2,-1
    5d64:	00098593          	mv	a1,s3
    5d68:	41750533          	sub	a0,a0,s7
    5d6c:	fffff097          	auipc	ra,0xfffff
    5d70:	64c080e7          	jalr	1612(ra) # 53b8 <draw_hud>
    5d74:	07e00513          	li	a0,126
    5d78:	ffffc097          	auipc	ra,0xffffc
    5d7c:	ae0080e7          	jalr	-1312(ra) # 1858 <input_wait_release>
    5d80:	00000713          	li	a4,0
    5d84:	01200693          	li	a3,18
    5d88:	07000613          	li	a2,112
    5d8c:	06c00593          	li	a1,108
    5d90:	00800513          	li	a0,8
    5d94:	ffffb097          	auipc	ra,0xffffb
    5d98:	0bc080e7          	jalr	188(ra) # e50 <gfx_rect>
    5d9c:	00100793          	li	a5,1
    5da0:	0e000713          	li	a4,224
    5da4:	00f91463          	bne	s2,a5,5dac <run_game_mines+0x860>
    5da8:	0fc00713          	li	a4,252
    5dac:	01200693          	li	a3,18
    5db0:	07000613          	li	a2,112
    5db4:	06c00593          	li	a1,108
    5db8:	00800513          	li	a0,8
    5dbc:	ffffb097          	auipc	ra,0xffffb
    5dc0:	144080e7          	jalr	324(ra) # f00 <gfx_box>
    5dc4:	0000b737          	lui	a4,0xb
    5dc8:	c7070713          	addi	a4,a4,-912 # ac70 <LEDS+0x534>
    5dcc:	00000693          	li	a3,0
    5dd0:	01f00613          	li	a2,31
    5dd4:	07100593          	li	a1,113
    5dd8:	00d00513          	li	a0,13
    5ddc:	ffffb097          	auipc	ra,0xffffb
    5de0:	340080e7          	jalr	832(ra) # 111c <gfx_text>
    5de4:	ffffb097          	auipc	ra,0xffffb
    5de8:	7bc080e7          	jalr	1980(ra) # 15a0 <input_update>
    5dec:	00200513          	li	a0,2
    5df0:	ffffc097          	auipc	ra,0xffffc
    5df4:	988080e7          	jalr	-1656(ra) # 1778 <input_pressed>
    5df8:	12050463          	beqz	a0,5f20 <run_game_mines+0x9d4>
    5dfc:	00200513          	li	a0,2
    5e00:	00ab2023          	sw	a0,0(s6)
    5e04:	ffffc097          	auipc	ra,0xffffc
    5e08:	a54080e7          	jalr	-1452(ra) # 1858 <input_wait_release>
    5e0c:	fa8ff06f          	j	55b4 <run_game_mines+0x68>
    5e10:	02810793          	addi	a5,sp,40
    5e14:	02c10813          	addi	a6,sp,44
    5e18:	00048713          	mv	a4,s1
    5e1c:	00040693          	mv	a3,s0
    5e20:	02410613          	addi	a2,sp,36
    5e24:	01d12e23          	sw	t4,28(sp)
    5e28:	01112c23          	sw	a7,24(sp)
    5e2c:	00612a23          	sw	t1,20(sp)
    5e30:	00b12823          	sw	a1,16(sp)
    5e34:	fffff097          	auipc	ra,0xfffff
    5e38:	388080e7          	jalr	904(ra) # 51bc <reveal_cell>
    5e3c:	fff00793          	li	a5,-1
    5e40:	01012583          	lw	a1,16(sp)
    5e44:	01412303          	lw	t1,20(sp)
    5e48:	01812883          	lw	a7,24(sp)
    5e4c:	01c12e83          	lw	t4,28(sp)
    5e50:	00200e13          	li	t3,2
    5e54:	e0f514e3          	bne	a0,a5,5c5c <run_game_mines+0x710>
    5e58:	00050313          	mv	t1,a0
    5e5c:	00100793          	li	a5,1
    5e60:	e01ff06f          	j	5c60 <run_game_mines+0x714>
    5e64:	e0079ae3          	bnez	a5,5c78 <run_game_mines+0x72c>
    5e68:	00300793          	li	a5,3
    5e6c:	00fb2023          	sw	a5,0(s6)
    5e70:	e09ff06f          	j	5c78 <run_game_mines+0x72c>
    5e74:	840912e3          	bnez	s2,56b8 <run_game_mines+0x16c>
    5e78:	e09ff06f          	j	5c80 <run_game_mines+0x734>
    5e7c:	00012703          	lw	a4,0(sp)
    5e80:	912d57b7          	lui	a5,0x912d5
    5e84:	a1878793          	addi	a5,a5,-1512 # 912d4a18 <__stacktop+0x912c4a18>
    5e88:	00fb2023          	sw	a5,0(s6)
    5e8c:	0ff00793          	li	a5,255
    5e90:	00f72023          	sw	a5,0(a4)
    5e94:	000c0463          	beqz	s8,5e9c <run_game_mines+0x950>
    5e98:	0189d863          	bge	s3,s8,5ea8 <run_game_mines+0x95c>
    5e9c:	00098c13          	mv	s8,s3
    5ea0:	01304463          	bgtz	s3,5ea8 <run_game_mines+0x95c>
    5ea4:	00100c13          	li	s8,1
    5ea8:	00000a93          	li	s5,0
    5eac:	00c00b93          	li	s7,12
    5eb0:	00b00c93          	li	s9,11
    5eb4:	000a0493          	mv	s1,s4
    5eb8:	00000413          	li	s0,0
    5ebc:	0004c783          	lbu	a5,0(s1)
    5ec0:	0017f713          	andi	a4,a5,1
    5ec4:	02070a63          	beqz	a4,5ef8 <run_game_mines+0x9ac>
    5ec8:	0047f713          	andi	a4,a5,4
    5ecc:	02071663          	bnez	a4,5ef8 <run_game_mines+0x9ac>
    5ed0:	0047e793          	ori	a5,a5,4
    5ed4:	00f48023          	sb	a5,0(s1)
    5ed8:	fff00793          	li	a5,-1
    5edc:	00078713          	mv	a4,a5
    5ee0:	00000693          	li	a3,0
    5ee4:	00000613          	li	a2,0
    5ee8:	000a8593          	mv	a1,s5
    5eec:	00040513          	mv	a0,s0
    5ef0:	fffff097          	auipc	ra,0xfffff
    5ef4:	f84080e7          	jalr	-124(ra) # 4e74 <draw_cell>
    5ef8:	00140413          	addi	s0,s0,1
    5efc:	00148493          	addi	s1,s1,1
    5f00:	fb741ee3          	bne	s0,s7,5ebc <run_game_mines+0x970>
    5f04:	001a8a93          	addi	s5,s5,1
    5f08:	00ca0a13          	addi	s4,s4,12
    5f0c:	fb9a94e3          	bne	s5,s9,5eb4 <run_game_mines+0x968>
    5f10:	00100613          	li	a2,1
    5f14:	00098593          	mv	a1,s3
    5f18:	00000513          	li	a0,0
    5f1c:	e51ff06f          	j	5d6c <run_game_mines+0x820>
    5f20:	00400513          	li	a0,4
    5f24:	ffffc097          	auipc	ra,0xffffc
    5f28:	854080e7          	jalr	-1964(ra) # 1778 <input_pressed>
    5f2c:	ea050ce3          	beqz	a0,5de4 <run_game_mines+0x898>
    5f30:	00100793          	li	a5,1
    5f34:	00fb2023          	sw	a5,0(s6)
    5f38:	ffffb097          	auipc	ra,0xffffb
    5f3c:	528080e7          	jalr	1320(ra) # 1460 <hw_fx_clear_shake>
    5f40:	fb4ff06f          	j	56f4 <run_game_mines+0x1a8>

00005f44 <sdcard_ponder>:
    5f44:	fe010113          	addi	sp,sp,-32
    5f48:	00112e23          	sw	ra,28(sp)
    5f4c:	00812c23          	sw	s0,24(sp)
    5f50:	02010413          	addi	s0,sp,32
    5f54:	fe042623          	sw	zero,-20(s0)
    5f58:	fe042423          	sw	zero,-24(s0)
    5f5c:	0380006f          	j	5f94 <sdcard_ponder+0x50>
    5f60:	0000a7b7          	lui	a5,0xa
    5f64:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    5f68:	fec42703          	lw	a4,-20(s0)
    5f6c:	00676713          	ori	a4,a4,6
    5f70:	00e7a023          	sw	a4,0(a5)
    5f74:	00100713          	li	a4,1
    5f78:	fec42783          	lw	a5,-20(s0)
    5f7c:	40f707b3          	sub	a5,a4,a5
    5f80:	fef42623          	sw	a5,-20(s0)
    5f84:	00000013          	nop
    5f88:	fe842783          	lw	a5,-24(s0)
    5f8c:	00178793          	addi	a5,a5,1
    5f90:	fef42423          	sw	a5,-24(s0)
    5f94:	fe842703          	lw	a4,-24(s0)
    5f98:	00f00793          	li	a5,15
    5f9c:	fce7d2e3          	bge	a5,a4,5f60 <sdcard_ponder+0x1c>
    5fa0:	00000013          	nop
    5fa4:	00000013          	nop
    5fa8:	01c12083          	lw	ra,28(sp)
    5fac:	01812403          	lw	s0,24(sp)
    5fb0:	02010113          	addi	sp,sp,32
    5fb4:	00008067          	ret

00005fb8 <sdcard_send>:
    5fb8:	fd010113          	addi	sp,sp,-48
    5fbc:	02112623          	sw	ra,44(sp)
    5fc0:	02812423          	sw	s0,40(sp)
    5fc4:	03010413          	addi	s0,sp,48
    5fc8:	fca42e23          	sw	a0,-36(s0)
    5fcc:	fe042623          	sw	zero,-20(s0)
    5fd0:	fe042423          	sw	zero,-24(s0)
    5fd4:	fdc42783          	lw	a5,-36(s0)
    5fd8:	fef42223          	sw	a5,-28(s0)
    5fdc:	fe442783          	lw	a5,-28(s0)
    5fe0:	4077d793          	srai	a5,a5,0x7
    5fe4:	0017f793          	andi	a5,a5,1
    5fe8:	fef42423          	sw	a5,-24(s0)
    5fec:	fec42783          	lw	a5,-20(s0)
    5ff0:	fe442703          	lw	a4,-28(s0)
    5ff4:	00f717b3          	sll	a5,a4,a5
    5ff8:	fef42223          	sw	a5,-28(s0)
    5ffc:	fe842783          	lw	a5,-24(s0)
    6000:	00179693          	slli	a3,a5,0x1
    6004:	0000a7b7          	lui	a5,0xa
    6008:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    600c:	fec42703          	lw	a4,-20(s0)
    6010:	00e6e733          	or	a4,a3,a4
    6014:	00e7a023          	sw	a4,0(a5)
    6018:	00100713          	li	a4,1
    601c:	fec42783          	lw	a5,-20(s0)
    6020:	40f707b3          	sub	a5,a4,a5
    6024:	fef42623          	sw	a5,-20(s0)
    6028:	fe442783          	lw	a5,-28(s0)
    602c:	4077d793          	srai	a5,a5,0x7
    6030:	0017f793          	andi	a5,a5,1
    6034:	fef42423          	sw	a5,-24(s0)
    6038:	fec42783          	lw	a5,-20(s0)
    603c:	fe442703          	lw	a4,-28(s0)
    6040:	00f717b3          	sll	a5,a4,a5
    6044:	fef42223          	sw	a5,-28(s0)
    6048:	fe842783          	lw	a5,-24(s0)
    604c:	00179693          	slli	a3,a5,0x1
    6050:	0000a7b7          	lui	a5,0xa
    6054:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6058:	fec42703          	lw	a4,-20(s0)
    605c:	00e6e733          	or	a4,a3,a4
    6060:	00e7a023          	sw	a4,0(a5)
    6064:	00100713          	li	a4,1
    6068:	fec42783          	lw	a5,-20(s0)
    606c:	40f707b3          	sub	a5,a4,a5
    6070:	fef42623          	sw	a5,-20(s0)
    6074:	fe442783          	lw	a5,-28(s0)
    6078:	4077d793          	srai	a5,a5,0x7
    607c:	0017f793          	andi	a5,a5,1
    6080:	fef42423          	sw	a5,-24(s0)
    6084:	fec42783          	lw	a5,-20(s0)
    6088:	fe442703          	lw	a4,-28(s0)
    608c:	00f717b3          	sll	a5,a4,a5
    6090:	fef42223          	sw	a5,-28(s0)
    6094:	fe842783          	lw	a5,-24(s0)
    6098:	00179693          	slli	a3,a5,0x1
    609c:	0000a7b7          	lui	a5,0xa
    60a0:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    60a4:	fec42703          	lw	a4,-20(s0)
    60a8:	00e6e733          	or	a4,a3,a4
    60ac:	00e7a023          	sw	a4,0(a5)
    60b0:	00100713          	li	a4,1
    60b4:	fec42783          	lw	a5,-20(s0)
    60b8:	40f707b3          	sub	a5,a4,a5
    60bc:	fef42623          	sw	a5,-20(s0)
    60c0:	fe442783          	lw	a5,-28(s0)
    60c4:	4077d793          	srai	a5,a5,0x7
    60c8:	0017f793          	andi	a5,a5,1
    60cc:	fef42423          	sw	a5,-24(s0)
    60d0:	fec42783          	lw	a5,-20(s0)
    60d4:	fe442703          	lw	a4,-28(s0)
    60d8:	00f717b3          	sll	a5,a4,a5
    60dc:	fef42223          	sw	a5,-28(s0)
    60e0:	fe842783          	lw	a5,-24(s0)
    60e4:	00179693          	slli	a3,a5,0x1
    60e8:	0000a7b7          	lui	a5,0xa
    60ec:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    60f0:	fec42703          	lw	a4,-20(s0)
    60f4:	00e6e733          	or	a4,a3,a4
    60f8:	00e7a023          	sw	a4,0(a5)
    60fc:	00100713          	li	a4,1
    6100:	fec42783          	lw	a5,-20(s0)
    6104:	40f707b3          	sub	a5,a4,a5
    6108:	fef42623          	sw	a5,-20(s0)
    610c:	fe442783          	lw	a5,-28(s0)
    6110:	4077d793          	srai	a5,a5,0x7
    6114:	0017f793          	andi	a5,a5,1
    6118:	fef42423          	sw	a5,-24(s0)
    611c:	fec42783          	lw	a5,-20(s0)
    6120:	fe442703          	lw	a4,-28(s0)
    6124:	00f717b3          	sll	a5,a4,a5
    6128:	fef42223          	sw	a5,-28(s0)
    612c:	fe842783          	lw	a5,-24(s0)
    6130:	00179693          	slli	a3,a5,0x1
    6134:	0000a7b7          	lui	a5,0xa
    6138:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    613c:	fec42703          	lw	a4,-20(s0)
    6140:	00e6e733          	or	a4,a3,a4
    6144:	00e7a023          	sw	a4,0(a5)
    6148:	00100713          	li	a4,1
    614c:	fec42783          	lw	a5,-20(s0)
    6150:	40f707b3          	sub	a5,a4,a5
    6154:	fef42623          	sw	a5,-20(s0)
    6158:	fe442783          	lw	a5,-28(s0)
    615c:	4077d793          	srai	a5,a5,0x7
    6160:	0017f793          	andi	a5,a5,1
    6164:	fef42423          	sw	a5,-24(s0)
    6168:	fec42783          	lw	a5,-20(s0)
    616c:	fe442703          	lw	a4,-28(s0)
    6170:	00f717b3          	sll	a5,a4,a5
    6174:	fef42223          	sw	a5,-28(s0)
    6178:	fe842783          	lw	a5,-24(s0)
    617c:	00179693          	slli	a3,a5,0x1
    6180:	0000a7b7          	lui	a5,0xa
    6184:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6188:	fec42703          	lw	a4,-20(s0)
    618c:	00e6e733          	or	a4,a3,a4
    6190:	00e7a023          	sw	a4,0(a5)
    6194:	00100713          	li	a4,1
    6198:	fec42783          	lw	a5,-20(s0)
    619c:	40f707b3          	sub	a5,a4,a5
    61a0:	fef42623          	sw	a5,-20(s0)
    61a4:	fe442783          	lw	a5,-28(s0)
    61a8:	4077d793          	srai	a5,a5,0x7
    61ac:	0017f793          	andi	a5,a5,1
    61b0:	fef42423          	sw	a5,-24(s0)
    61b4:	fec42783          	lw	a5,-20(s0)
    61b8:	fe442703          	lw	a4,-28(s0)
    61bc:	00f717b3          	sll	a5,a4,a5
    61c0:	fef42223          	sw	a5,-28(s0)
    61c4:	fe842783          	lw	a5,-24(s0)
    61c8:	00179693          	slli	a3,a5,0x1
    61cc:	0000a7b7          	lui	a5,0xa
    61d0:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    61d4:	fec42703          	lw	a4,-20(s0)
    61d8:	00e6e733          	or	a4,a3,a4
    61dc:	00e7a023          	sw	a4,0(a5)
    61e0:	00100713          	li	a4,1
    61e4:	fec42783          	lw	a5,-20(s0)
    61e8:	40f707b3          	sub	a5,a4,a5
    61ec:	fef42623          	sw	a5,-20(s0)
    61f0:	fe442783          	lw	a5,-28(s0)
    61f4:	4077d793          	srai	a5,a5,0x7
    61f8:	0017f793          	andi	a5,a5,1
    61fc:	fef42423          	sw	a5,-24(s0)
    6200:	fec42783          	lw	a5,-20(s0)
    6204:	fe442703          	lw	a4,-28(s0)
    6208:	00f717b3          	sll	a5,a4,a5
    620c:	fef42223          	sw	a5,-28(s0)
    6210:	fe842783          	lw	a5,-24(s0)
    6214:	00179693          	slli	a3,a5,0x1
    6218:	0000a7b7          	lui	a5,0xa
    621c:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6220:	fec42703          	lw	a4,-20(s0)
    6224:	00e6e733          	or	a4,a3,a4
    6228:	00e7a023          	sw	a4,0(a5)
    622c:	00100713          	li	a4,1
    6230:	fec42783          	lw	a5,-20(s0)
    6234:	40f707b3          	sub	a5,a4,a5
    6238:	fef42623          	sw	a5,-20(s0)
    623c:	fe442783          	lw	a5,-28(s0)
    6240:	4077d793          	srai	a5,a5,0x7
    6244:	0017f793          	andi	a5,a5,1
    6248:	fef42423          	sw	a5,-24(s0)
    624c:	fec42783          	lw	a5,-20(s0)
    6250:	fe442703          	lw	a4,-28(s0)
    6254:	00f717b3          	sll	a5,a4,a5
    6258:	fef42223          	sw	a5,-28(s0)
    625c:	fe842783          	lw	a5,-24(s0)
    6260:	00179693          	slli	a3,a5,0x1
    6264:	0000a7b7          	lui	a5,0xa
    6268:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    626c:	fec42703          	lw	a4,-20(s0)
    6270:	00e6e733          	or	a4,a3,a4
    6274:	00e7a023          	sw	a4,0(a5)
    6278:	00100713          	li	a4,1
    627c:	fec42783          	lw	a5,-20(s0)
    6280:	40f707b3          	sub	a5,a4,a5
    6284:	fef42623          	sw	a5,-20(s0)
    6288:	fe442783          	lw	a5,-28(s0)
    628c:	4077d793          	srai	a5,a5,0x7
    6290:	0017f793          	andi	a5,a5,1
    6294:	fef42423          	sw	a5,-24(s0)
    6298:	fec42783          	lw	a5,-20(s0)
    629c:	fe442703          	lw	a4,-28(s0)
    62a0:	00f717b3          	sll	a5,a4,a5
    62a4:	fef42223          	sw	a5,-28(s0)
    62a8:	fe842783          	lw	a5,-24(s0)
    62ac:	00179693          	slli	a3,a5,0x1
    62b0:	0000a7b7          	lui	a5,0xa
    62b4:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    62b8:	fec42703          	lw	a4,-20(s0)
    62bc:	00e6e733          	or	a4,a3,a4
    62c0:	00e7a023          	sw	a4,0(a5)
    62c4:	00100713          	li	a4,1
    62c8:	fec42783          	lw	a5,-20(s0)
    62cc:	40f707b3          	sub	a5,a4,a5
    62d0:	fef42623          	sw	a5,-20(s0)
    62d4:	fe442783          	lw	a5,-28(s0)
    62d8:	4077d793          	srai	a5,a5,0x7
    62dc:	0017f793          	andi	a5,a5,1
    62e0:	fef42423          	sw	a5,-24(s0)
    62e4:	fec42783          	lw	a5,-20(s0)
    62e8:	fe442703          	lw	a4,-28(s0)
    62ec:	00f717b3          	sll	a5,a4,a5
    62f0:	fef42223          	sw	a5,-28(s0)
    62f4:	fe842783          	lw	a5,-24(s0)
    62f8:	00179693          	slli	a3,a5,0x1
    62fc:	0000a7b7          	lui	a5,0xa
    6300:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6304:	fec42703          	lw	a4,-20(s0)
    6308:	00e6e733          	or	a4,a3,a4
    630c:	00e7a023          	sw	a4,0(a5)
    6310:	00100713          	li	a4,1
    6314:	fec42783          	lw	a5,-20(s0)
    6318:	40f707b3          	sub	a5,a4,a5
    631c:	fef42623          	sw	a5,-20(s0)
    6320:	fe442783          	lw	a5,-28(s0)
    6324:	4077d793          	srai	a5,a5,0x7
    6328:	0017f793          	andi	a5,a5,1
    632c:	fef42423          	sw	a5,-24(s0)
    6330:	fec42783          	lw	a5,-20(s0)
    6334:	fe442703          	lw	a4,-28(s0)
    6338:	00f717b3          	sll	a5,a4,a5
    633c:	fef42223          	sw	a5,-28(s0)
    6340:	fe842783          	lw	a5,-24(s0)
    6344:	00179693          	slli	a3,a5,0x1
    6348:	0000a7b7          	lui	a5,0xa
    634c:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6350:	fec42703          	lw	a4,-20(s0)
    6354:	00e6e733          	or	a4,a3,a4
    6358:	00e7a023          	sw	a4,0(a5)
    635c:	00100713          	li	a4,1
    6360:	fec42783          	lw	a5,-20(s0)
    6364:	40f707b3          	sub	a5,a4,a5
    6368:	fef42623          	sw	a5,-20(s0)
    636c:	fe442783          	lw	a5,-28(s0)
    6370:	4077d793          	srai	a5,a5,0x7
    6374:	0017f793          	andi	a5,a5,1
    6378:	fef42423          	sw	a5,-24(s0)
    637c:	fec42783          	lw	a5,-20(s0)
    6380:	fe442703          	lw	a4,-28(s0)
    6384:	00f717b3          	sll	a5,a4,a5
    6388:	fef42223          	sw	a5,-28(s0)
    638c:	fe842783          	lw	a5,-24(s0)
    6390:	00179693          	slli	a3,a5,0x1
    6394:	0000a7b7          	lui	a5,0xa
    6398:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    639c:	fec42703          	lw	a4,-20(s0)
    63a0:	00e6e733          	or	a4,a3,a4
    63a4:	00e7a023          	sw	a4,0(a5)
    63a8:	00100713          	li	a4,1
    63ac:	fec42783          	lw	a5,-20(s0)
    63b0:	40f707b3          	sub	a5,a4,a5
    63b4:	fef42623          	sw	a5,-20(s0)
    63b8:	fe442783          	lw	a5,-28(s0)
    63bc:	4077d793          	srai	a5,a5,0x7
    63c0:	0017f793          	andi	a5,a5,1
    63c4:	fef42423          	sw	a5,-24(s0)
    63c8:	fec42783          	lw	a5,-20(s0)
    63cc:	fe442703          	lw	a4,-28(s0)
    63d0:	00f717b3          	sll	a5,a4,a5
    63d4:	fef42223          	sw	a5,-28(s0)
    63d8:	fe842783          	lw	a5,-24(s0)
    63dc:	00179693          	slli	a3,a5,0x1
    63e0:	0000a7b7          	lui	a5,0xa
    63e4:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    63e8:	fec42703          	lw	a4,-20(s0)
    63ec:	00e6e733          	or	a4,a3,a4
    63f0:	00e7a023          	sw	a4,0(a5)
    63f4:	00100713          	li	a4,1
    63f8:	fec42783          	lw	a5,-20(s0)
    63fc:	40f707b3          	sub	a5,a4,a5
    6400:	fef42623          	sw	a5,-20(s0)
    6404:	fe442783          	lw	a5,-28(s0)
    6408:	4077d793          	srai	a5,a5,0x7
    640c:	0017f793          	andi	a5,a5,1
    6410:	fef42423          	sw	a5,-24(s0)
    6414:	fec42783          	lw	a5,-20(s0)
    6418:	fe442703          	lw	a4,-28(s0)
    641c:	00f717b3          	sll	a5,a4,a5
    6420:	fef42223          	sw	a5,-28(s0)
    6424:	fe842783          	lw	a5,-24(s0)
    6428:	00179693          	slli	a3,a5,0x1
    642c:	0000a7b7          	lui	a5,0xa
    6430:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6434:	fec42703          	lw	a4,-20(s0)
    6438:	00e6e733          	or	a4,a3,a4
    643c:	00e7a023          	sw	a4,0(a5)
    6440:	00100713          	li	a4,1
    6444:	fec42783          	lw	a5,-20(s0)
    6448:	40f707b3          	sub	a5,a4,a5
    644c:	fef42623          	sw	a5,-20(s0)
    6450:	fe442783          	lw	a5,-28(s0)
    6454:	4077d793          	srai	a5,a5,0x7
    6458:	0017f793          	andi	a5,a5,1
    645c:	fef42423          	sw	a5,-24(s0)
    6460:	fec42783          	lw	a5,-20(s0)
    6464:	fe442703          	lw	a4,-28(s0)
    6468:	00f717b3          	sll	a5,a4,a5
    646c:	fef42223          	sw	a5,-28(s0)
    6470:	fe842783          	lw	a5,-24(s0)
    6474:	00179693          	slli	a3,a5,0x1
    6478:	0000a7b7          	lui	a5,0xa
    647c:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6480:	fec42703          	lw	a4,-20(s0)
    6484:	00e6e733          	or	a4,a3,a4
    6488:	00e7a023          	sw	a4,0(a5)
    648c:	00100713          	li	a4,1
    6490:	fec42783          	lw	a5,-20(s0)
    6494:	40f707b3          	sub	a5,a4,a5
    6498:	fef42623          	sw	a5,-20(s0)
    649c:	0000a7b7          	lui	a5,0xa
    64a0:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    64a4:	00200713          	li	a4,2
    64a8:	00e7a023          	sw	a4,0(a5)
    64ac:	0000b7b7          	lui	a5,0xb
    64b0:	fec7a783          	lw	a5,-20(a5) # afec <sdcard_while_loading_callback>
    64b4:	000780e7          	jalr	a5
    64b8:	00000013          	nop
    64bc:	02c12083          	lw	ra,44(sp)
    64c0:	02812403          	lw	s0,40(sp)
    64c4:	03010113          	addi	sp,sp,48
    64c8:	00008067          	ret

000064cc <sdcard_read>:
    64cc:	fc010113          	addi	sp,sp,-64
    64d0:	02112e23          	sw	ra,60(sp)
    64d4:	02812c23          	sw	s0,56(sp)
    64d8:	04010413          	addi	s0,sp,64
    64dc:	00050793          	mv	a5,a0
    64e0:	00058713          	mv	a4,a1
    64e4:	fcf407a3          	sb	a5,-49(s0)
    64e8:	00070793          	mv	a5,a4
    64ec:	fcf40723          	sb	a5,-50(s0)
    64f0:	fce44783          	lbu	a5,-50(s0)
    64f4:	fef42223          	sw	a5,-28(s0)
    64f8:	fcf44783          	lbu	a5,-49(s0)
    64fc:	fef42023          	sw	a5,-32(s0)
    6500:	fe042623          	sw	zero,-20(s0)
    6504:	0ff00793          	li	a5,255
    6508:	fef42423          	sw	a5,-24(s0)
    650c:	0600006f          	j	656c <sdcard_read+0xa0>
    6510:	0000a7b7          	lui	a5,0xa
    6514:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6518:	00300713          	li	a4,3
    651c:	00e7a023          	sw	a4,0(a5)
    6520:	fec42783          	lw	a5,-20(s0)
    6524:	00178793          	addi	a5,a5,1
    6528:	fef42623          	sw	a5,-20(s0)
    652c:	0000a7b7          	lui	a5,0xa
    6530:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6534:	00200713          	li	a4,2
    6538:	00e7a023          	sw	a4,0(a5)
    653c:	0000a7b7          	lui	a5,0xa
    6540:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6544:	0007a783          	lw	a5,0(a5)
    6548:	fcf42e23          	sw	a5,-36(s0)
    654c:	fe842783          	lw	a5,-24(s0)
    6550:	00179793          	slli	a5,a5,0x1
    6554:	fdc42703          	lw	a4,-36(s0)
    6558:	00f767b3          	or	a5,a4,a5
    655c:	fef42423          	sw	a5,-24(s0)
    6560:	0000b7b7          	lui	a5,0xb
    6564:	fec7a783          	lw	a5,-20(a5) # afec <sdcard_while_loading_callback>
    6568:	000780e7          	jalr	a5
    656c:	fe442783          	lw	a5,-28(s0)
    6570:	00078e63          	beqz	a5,658c <sdcard_read+0xc0>
    6574:	fe042783          	lw	a5,-32(s0)
    6578:	fff78793          	addi	a5,a5,-1
    657c:	fe842703          	lw	a4,-24(s0)
    6580:	40f757b3          	sra	a5,a4,a5
    6584:	0017f793          	andi	a5,a5,1
    6588:	f80794e3          	bnez	a5,6510 <sdcard_read+0x44>
    658c:	fe442783          	lw	a5,-28(s0)
    6590:	00079863          	bnez	a5,65a0 <sdcard_read+0xd4>
    6594:	fec42703          	lw	a4,-20(s0)
    6598:	fe042783          	lw	a5,-32(s0)
    659c:	f6f74ae3          	blt	a4,a5,6510 <sdcard_read+0x44>
    65a0:	fe842783          	lw	a5,-24(s0)
    65a4:	0ff7f793          	zext.b	a5,a5
    65a8:	00078513          	mv	a0,a5
    65ac:	03c12083          	lw	ra,60(sp)
    65b0:	03812403          	lw	s0,56(sp)
    65b4:	04010113          	addi	sp,sp,64
    65b8:	00008067          	ret

000065bc <sdcard_get>:
    65bc:	fd010113          	addi	sp,sp,-48
    65c0:	02112623          	sw	ra,44(sp)
    65c4:	02812423          	sw	s0,40(sp)
    65c8:	03010413          	addi	s0,sp,48
    65cc:	00050793          	mv	a5,a0
    65d0:	00058713          	mv	a4,a1
    65d4:	fcf40fa3          	sb	a5,-33(s0)
    65d8:	00070793          	mv	a5,a4
    65dc:	fcf40f23          	sb	a5,-34(s0)
    65e0:	00000097          	auipc	ra,0x0
    65e4:	4e4080e7          	jalr	1252(ra) # 6ac4 <sdcard_select>
    65e8:	fde44703          	lbu	a4,-34(s0)
    65ec:	fdf44783          	lbu	a5,-33(s0)
    65f0:	00070593          	mv	a1,a4
    65f4:	00078513          	mv	a0,a5
    65f8:	00000097          	auipc	ra,0x0
    65fc:	ed4080e7          	jalr	-300(ra) # 64cc <sdcard_read>
    6600:	00050793          	mv	a5,a0
    6604:	fef407a3          	sb	a5,-17(s0)
    6608:	00100793          	li	a5,1
    660c:	fef42423          	sw	a5,-24(s0)
    6610:	0280006f          	j	6638 <sdcard_get+0x7c>
    6614:	00000593          	li	a1,0
    6618:	00800513          	li	a0,8
    661c:	00000097          	auipc	ra,0x0
    6620:	eb0080e7          	jalr	-336(ra) # 64cc <sdcard_read>
    6624:	00050793          	mv	a5,a0
    6628:	fef407a3          	sb	a5,-17(s0)
    662c:	fe842783          	lw	a5,-24(s0)
    6630:	00178793          	addi	a5,a5,1
    6634:	fef42423          	sw	a5,-24(s0)
    6638:	fdf44783          	lbu	a5,-33(s0)
    663c:	0037d793          	srli	a5,a5,0x3
    6640:	0ff7f793          	zext.b	a5,a5
    6644:	00078713          	mv	a4,a5
    6648:	fe842783          	lw	a5,-24(s0)
    664c:	fce7c4e3          	blt	a5,a4,6614 <sdcard_get+0x58>
    6650:	00000097          	auipc	ra,0x0
    6654:	488080e7          	jalr	1160(ra) # 6ad8 <sdcard_unselect>
    6658:	fef44783          	lbu	a5,-17(s0)
    665c:	00078513          	mv	a0,a5
    6660:	02c12083          	lw	ra,44(sp)
    6664:	02812403          	lw	s0,40(sp)
    6668:	03010113          	addi	sp,sp,48
    666c:	00008067          	ret

00006670 <sdcard_cmd>:
    6670:	fd010113          	addi	sp,sp,-48
    6674:	02112623          	sw	ra,44(sp)
    6678:	02812423          	sw	s0,40(sp)
    667c:	03010413          	addi	s0,sp,48
    6680:	fca42e23          	sw	a0,-36(s0)
    6684:	00000097          	auipc	ra,0x0
    6688:	440080e7          	jalr	1088(ra) # 6ac4 <sdcard_select>
    668c:	fe042623          	sw	zero,-20(s0)
    6690:	02c0006f          	j	66bc <sdcard_cmd+0x4c>
    6694:	fec42783          	lw	a5,-20(s0)
    6698:	fdc42703          	lw	a4,-36(s0)
    669c:	00f707b3          	add	a5,a4,a5
    66a0:	0007c783          	lbu	a5,0(a5)
    66a4:	00078513          	mv	a0,a5
    66a8:	00000097          	auipc	ra,0x0
    66ac:	910080e7          	jalr	-1776(ra) # 5fb8 <sdcard_send>
    66b0:	fec42783          	lw	a5,-20(s0)
    66b4:	00178793          	addi	a5,a5,1
    66b8:	fef42623          	sw	a5,-20(s0)
    66bc:	fec42703          	lw	a4,-20(s0)
    66c0:	00500793          	li	a5,5
    66c4:	fce7d8e3          	bge	a5,a4,6694 <sdcard_cmd+0x24>
    66c8:	00000097          	auipc	ra,0x0
    66cc:	410080e7          	jalr	1040(ra) # 6ad8 <sdcard_unselect>
    66d0:	00000013          	nop
    66d4:	02c12083          	lw	ra,44(sp)
    66d8:	02812403          	lw	s0,40(sp)
    66dc:	03010113          	addi	sp,sp,48
    66e0:	00008067          	ret

000066e4 <sdcard_start_sector>:
    66e4:	fe010113          	addi	sp,sp,-32
    66e8:	00112e23          	sw	ra,28(sp)
    66ec:	00812c23          	sw	s0,24(sp)
    66f0:	02010413          	addi	s0,sp,32
    66f4:	fea42623          	sw	a0,-20(s0)
    66f8:	00000097          	auipc	ra,0x0
    66fc:	3cc080e7          	jalr	972(ra) # 6ac4 <sdcard_select>
    6700:	05100793          	li	a5,81
    6704:	00078513          	mv	a0,a5
    6708:	00000097          	auipc	ra,0x0
    670c:	8b0080e7          	jalr	-1872(ra) # 5fb8 <sdcard_send>
    6710:	fec42783          	lw	a5,-20(s0)
    6714:	0187d793          	srli	a5,a5,0x18
    6718:	00078513          	mv	a0,a5
    671c:	00000097          	auipc	ra,0x0
    6720:	89c080e7          	jalr	-1892(ra) # 5fb8 <sdcard_send>
    6724:	fec42783          	lw	a5,-20(s0)
    6728:	4107d793          	srai	a5,a5,0x10
    672c:	0ff7f793          	zext.b	a5,a5
    6730:	00078513          	mv	a0,a5
    6734:	00000097          	auipc	ra,0x0
    6738:	884080e7          	jalr	-1916(ra) # 5fb8 <sdcard_send>
    673c:	fec42783          	lw	a5,-20(s0)
    6740:	4087d793          	srai	a5,a5,0x8
    6744:	0ff7f793          	zext.b	a5,a5
    6748:	00078513          	mv	a0,a5
    674c:	00000097          	auipc	ra,0x0
    6750:	86c080e7          	jalr	-1940(ra) # 5fb8 <sdcard_send>
    6754:	fec42783          	lw	a5,-20(s0)
    6758:	0ff7f793          	zext.b	a5,a5
    675c:	00078513          	mv	a0,a5
    6760:	00000097          	auipc	ra,0x0
    6764:	858080e7          	jalr	-1960(ra) # 5fb8 <sdcard_send>
    6768:	05500793          	li	a5,85
    676c:	00078513          	mv	a0,a5
    6770:	00000097          	auipc	ra,0x0
    6774:	848080e7          	jalr	-1976(ra) # 5fb8 <sdcard_send>
    6778:	00000097          	auipc	ra,0x0
    677c:	360080e7          	jalr	864(ra) # 6ad8 <sdcard_unselect>
    6780:	fffff097          	auipc	ra,0xfffff
    6784:	7c4080e7          	jalr	1988(ra) # 5f44 <sdcard_ponder>
    6788:	00100593          	li	a1,1
    678c:	00800513          	li	a0,8
    6790:	00000097          	auipc	ra,0x0
    6794:	e2c080e7          	jalr	-468(ra) # 65bc <sdcard_get>
    6798:	00050793          	mv	a5,a0
    679c:	00078513          	mv	a0,a5
    67a0:	01c12083          	lw	ra,28(sp)
    67a4:	01812403          	lw	s0,24(sp)
    67a8:	02010113          	addi	sp,sp,32
    67ac:	00008067          	ret

000067b0 <sdcard_read_sector>:
    67b0:	fd010113          	addi	sp,sp,-48
    67b4:	02112623          	sw	ra,44(sp)
    67b8:	02812423          	sw	s0,40(sp)
    67bc:	03010413          	addi	s0,sp,48
    67c0:	fca42e23          	sw	a0,-36(s0)
    67c4:	fcb42c23          	sw	a1,-40(s0)
    67c8:	fdc42503          	lw	a0,-36(s0)
    67cc:	00000097          	auipc	ra,0x0
    67d0:	f18080e7          	jalr	-232(ra) # 66e4 <sdcard_start_sector>
    67d4:	00050793          	mv	a5,a0
    67d8:	fef405a3          	sb	a5,-21(s0)
    67dc:	feb44783          	lbu	a5,-21(s0)
    67e0:	00078663          	beqz	a5,67ec <sdcard_read_sector+0x3c>
    67e4:	fd842783          	lw	a5,-40(s0)
    67e8:	08c0006f          	j	6874 <sdcard_read_sector+0xc4>
    67ec:	00100593          	li	a1,1
    67f0:	00100513          	li	a0,1
    67f4:	00000097          	auipc	ra,0x0
    67f8:	dc8080e7          	jalr	-568(ra) # 65bc <sdcard_get>
    67fc:	fe042623          	sw	zero,-20(s0)
    6800:	03c0006f          	j	683c <sdcard_read_sector+0x8c>
    6804:	00000593          	li	a1,0
    6808:	00800513          	li	a0,8
    680c:	00000097          	auipc	ra,0x0
    6810:	db0080e7          	jalr	-592(ra) # 65bc <sdcard_get>
    6814:	00050793          	mv	a5,a0
    6818:	fef401a3          	sb	a5,-29(s0)
    681c:	fd842783          	lw	a5,-40(s0)
    6820:	00178713          	addi	a4,a5,1
    6824:	fce42c23          	sw	a4,-40(s0)
    6828:	fe344703          	lbu	a4,-29(s0)
    682c:	00e78023          	sb	a4,0(a5)
    6830:	fec42783          	lw	a5,-20(s0)
    6834:	00178793          	addi	a5,a5,1
    6838:	fef42623          	sw	a5,-20(s0)
    683c:	fec42703          	lw	a4,-20(s0)
    6840:	1ff00793          	li	a5,511
    6844:	fce7d0e3          	bge	a5,a4,6804 <sdcard_read_sector+0x54>
    6848:	00000593          	li	a1,0
    684c:	01000513          	li	a0,16
    6850:	00000097          	auipc	ra,0x0
    6854:	d6c080e7          	jalr	-660(ra) # 65bc <sdcard_get>
    6858:	00050793          	mv	a5,a0
    685c:	fef42223          	sw	a5,-28(s0)
    6860:	00000097          	auipc	ra,0x0
    6864:	278080e7          	jalr	632(ra) # 6ad8 <sdcard_unselect>
    6868:	fffff097          	auipc	ra,0xfffff
    686c:	6dc080e7          	jalr	1756(ra) # 5f44 <sdcard_ponder>
    6870:	fd842783          	lw	a5,-40(s0)
    6874:	00078513          	mv	a0,a5
    6878:	02c12083          	lw	ra,44(sp)
    687c:	02812403          	lw	s0,40(sp)
    6880:	03010113          	addi	sp,sp,48
    6884:	00008067          	ret

00006888 <sdcard_preinit>:
    6888:	fe010113          	addi	sp,sp,-32
    688c:	00112e23          	sw	ra,28(sp)
    6890:	00812c23          	sw	s0,24(sp)
    6894:	02010413          	addi	s0,sp,32
    6898:	0000a7b7          	lui	a5,0xa
    689c:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    68a0:	00600713          	li	a4,6
    68a4:	00e7a023          	sw	a4,0(a5)
    68a8:	013137b7          	lui	a5,0x1313
    68ac:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    68b0:	00000097          	auipc	ra,0x0
    68b4:	1fc080e7          	jalr	508(ra) # 6aac <pause>
    68b8:	fe042623          	sw	zero,-20(s0)
    68bc:	fe042423          	sw	zero,-24(s0)
    68c0:	0340006f          	j	68f4 <sdcard_preinit+0x6c>
    68c4:	0000a7b7          	lui	a5,0xa
    68c8:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    68cc:	fec42703          	lw	a4,-20(s0)
    68d0:	00676713          	ori	a4,a4,6
    68d4:	00e7a023          	sw	a4,0(a5)
    68d8:	00100713          	li	a4,1
    68dc:	fec42783          	lw	a5,-20(s0)
    68e0:	40f707b3          	sub	a5,a4,a5
    68e4:	fef42623          	sw	a5,-20(s0)
    68e8:	fe842783          	lw	a5,-24(s0)
    68ec:	00178793          	addi	a5,a5,1
    68f0:	fef42423          	sw	a5,-24(s0)
    68f4:	fe842703          	lw	a4,-24(s0)
    68f8:	09f00793          	li	a5,159
    68fc:	fce7d4e3          	bge	a5,a4,68c4 <sdcard_preinit+0x3c>
    6900:	0000a7b7          	lui	a5,0xa
    6904:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6908:	00600713          	li	a4,6
    690c:	00e7a023          	sw	a4,0(a5)
    6910:	00000013          	nop
    6914:	01c12083          	lw	ra,28(sp)
    6918:	01812403          	lw	s0,24(sp)
    691c:	02010113          	addi	sp,sp,32
    6920:	00008067          	ret

00006924 <sdcard_init>:
    6924:	fe010113          	addi	sp,sp,-32
    6928:	00112e23          	sw	ra,28(sp)
    692c:	00812c23          	sw	s0,24(sp)
    6930:	02010413          	addi	s0,sp,32
    6934:	0000b7b7          	lui	a5,0xb
    6938:	00007737          	lui	a4,0x7
    693c:	ac070713          	addi	a4,a4,-1344 # 6ac0 <sdcard_idle>
    6940:	fee7a623          	sw	a4,-20(a5) # afec <sdcard_while_loading_callback>
    6944:	00000097          	auipc	ra,0x0
    6948:	f44080e7          	jalr	-188(ra) # 6888 <sdcard_preinit>
    694c:	0000a7b7          	lui	a5,0xa
    6950:	71878513          	addi	a0,a5,1816 # a718 <cmd0>
    6954:	00000097          	auipc	ra,0x0
    6958:	d1c080e7          	jalr	-740(ra) # 6670 <sdcard_cmd>
    695c:	00100593          	li	a1,1
    6960:	00800513          	li	a0,8
    6964:	00000097          	auipc	ra,0x0
    6968:	c58080e7          	jalr	-936(ra) # 65bc <sdcard_get>
    696c:	00050793          	mv	a5,a0
    6970:	fef407a3          	sb	a5,-17(s0)
    6974:	fffff097          	auipc	ra,0xfffff
    6978:	5d0080e7          	jalr	1488(ra) # 5f44 <sdcard_ponder>
    697c:	fef44703          	lbu	a4,-17(s0)
    6980:	0ff00793          	li	a5,255
    6984:	00f71c63          	bne	a4,a5,699c <sdcard_init+0x78>
    6988:	013137b7          	lui	a5,0x1313
    698c:	d0078513          	addi	a0,a5,-768 # 1312d00 <__stacktop+0x1302d00>
    6990:	00000097          	auipc	ra,0x0
    6994:	11c080e7          	jalr	284(ra) # 6aac <pause>
    6998:	fadff06f          	j	6944 <sdcard_init+0x20>
    699c:	00000013          	nop
    69a0:	0000a7b7          	lui	a5,0xa
    69a4:	71078513          	addi	a0,a5,1808 # a710 <cmd8>
    69a8:	00000097          	auipc	ra,0x0
    69ac:	cc8080e7          	jalr	-824(ra) # 6670 <sdcard_cmd>
    69b0:	00100593          	li	a1,1
    69b4:	02800513          	li	a0,40
    69b8:	00000097          	auipc	ra,0x0
    69bc:	c04080e7          	jalr	-1020(ra) # 65bc <sdcard_get>
    69c0:	00050793          	mv	a5,a0
    69c4:	fef407a3          	sb	a5,-17(s0)
    69c8:	fffff097          	auipc	ra,0xfffff
    69cc:	57c080e7          	jalr	1404(ra) # 5f44 <sdcard_ponder>
    69d0:	0000a7b7          	lui	a5,0xa
    69d4:	70878513          	addi	a0,a5,1800 # a708 <cmd55>
    69d8:	00000097          	auipc	ra,0x0
    69dc:	c98080e7          	jalr	-872(ra) # 6670 <sdcard_cmd>
    69e0:	00100593          	li	a1,1
    69e4:	00800513          	li	a0,8
    69e8:	00000097          	auipc	ra,0x0
    69ec:	bd4080e7          	jalr	-1068(ra) # 65bc <sdcard_get>
    69f0:	00050793          	mv	a5,a0
    69f4:	fef407a3          	sb	a5,-17(s0)
    69f8:	fffff097          	auipc	ra,0xfffff
    69fc:	54c080e7          	jalr	1356(ra) # 5f44 <sdcard_ponder>
    6a00:	0000a7b7          	lui	a5,0xa
    6a04:	70078513          	addi	a0,a5,1792 # a700 <acmd41>
    6a08:	00000097          	auipc	ra,0x0
    6a0c:	c68080e7          	jalr	-920(ra) # 6670 <sdcard_cmd>
    6a10:	00100593          	li	a1,1
    6a14:	00800513          	li	a0,8
    6a18:	00000097          	auipc	ra,0x0
    6a1c:	ba4080e7          	jalr	-1116(ra) # 65bc <sdcard_get>
    6a20:	00050793          	mv	a5,a0
    6a24:	fef407a3          	sb	a5,-17(s0)
    6a28:	fffff097          	auipc	ra,0xfffff
    6a2c:	51c080e7          	jalr	1308(ra) # 5f44 <sdcard_ponder>
    6a30:	fef44783          	lbu	a5,-17(s0)
    6a34:	02078863          	beqz	a5,6a64 <sdcard_init+0x140>
    6a38:	00000097          	auipc	ra,0x0
    6a3c:	0a0080e7          	jalr	160(ra) # 6ad8 <sdcard_unselect>
    6a40:	fffff097          	auipc	ra,0xfffff
    6a44:	504080e7          	jalr	1284(ra) # 5f44 <sdcard_ponder>
    6a48:	001e87b7          	lui	a5,0x1e8
    6a4c:	48078513          	addi	a0,a5,1152 # 1e8480 <__stacktop+0x1d8480>
    6a50:	00000097          	auipc	ra,0x0
    6a54:	05c080e7          	jalr	92(ra) # 6aac <pause>
    6a58:	00000097          	auipc	ra,0x0
    6a5c:	06c080e7          	jalr	108(ra) # 6ac4 <sdcard_select>
    6a60:	f71ff06f          	j	69d0 <sdcard_init+0xac>
    6a64:	00000013          	nop
    6a68:	0000a7b7          	lui	a5,0xa
    6a6c:	6f878513          	addi	a0,a5,1784 # a6f8 <cmd16>
    6a70:	00000097          	auipc	ra,0x0
    6a74:	c00080e7          	jalr	-1024(ra) # 6670 <sdcard_cmd>
    6a78:	00100593          	li	a1,1
    6a7c:	00800513          	li	a0,8
    6a80:	00000097          	auipc	ra,0x0
    6a84:	b3c080e7          	jalr	-1220(ra) # 65bc <sdcard_get>
    6a88:	00050793          	mv	a5,a0
    6a8c:	fef407a3          	sb	a5,-17(s0)
    6a90:	fffff097          	auipc	ra,0xfffff
    6a94:	4b4080e7          	jalr	1204(ra) # 5f44 <sdcard_ponder>
    6a98:	00000013          	nop
    6a9c:	01c12083          	lw	ra,28(sp)
    6aa0:	01812403          	lw	s0,24(sp)
    6aa4:	02010113          	addi	sp,sp,32
    6aa8:	00008067          	ret

00006aac <pause>:
    6aac:	c0002773          	rdcycle	a4
    6ab0:	c00027f3          	rdcycle	a5
    6ab4:	40e787b3          	sub	a5,a5,a4
    6ab8:	fea7ece3          	bltu	a5,a0,6ab0 <pause+0x4>
    6abc:	00008067          	ret

00006ac0 <sdcard_idle>:
    6ac0:	00008067          	ret

00006ac4 <sdcard_select>:
    6ac4:	0000a7b7          	lui	a5,0xa
    6ac8:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6acc:	00200713          	li	a4,2
    6ad0:	00e7a023          	sw	a4,0(a5)
    6ad4:	00008067          	ret

00006ad8 <sdcard_unselect>:
    6ad8:	0000a7b7          	lui	a5,0xa
    6adc:	7307a783          	lw	a5,1840(a5) # a730 <SDCARD>
    6ae0:	00600713          	li	a4,6
    6ae4:	00e7a023          	sw	a4,0(a5)
    6ae8:	00008067          	ret

00006aec <sdcard_readsector>:
    6aec:	04060663          	beqz	a2,6b38 <sdcard_readsector+0x4c>
    6af0:	ff010113          	addi	sp,sp,-16
    6af4:	00912423          	sw	s1,8(sp)
    6af8:	01212223          	sw	s2,4(sp)
    6afc:	00112623          	sw	ra,12(sp)
    6b00:	00050493          	mv	s1,a0
    6b04:	00a60933          	add	s2,a2,a0
    6b08:	00048513          	mv	a0,s1
    6b0c:	00000097          	auipc	ra,0x0
    6b10:	ca4080e7          	jalr	-860(ra) # 67b0 <sdcard_read_sector>
    6b14:	00148493          	addi	s1,s1,1
    6b18:	00050593          	mv	a1,a0
    6b1c:	ff2496e3          	bne	s1,s2,6b08 <sdcard_readsector+0x1c>
    6b20:	00c12083          	lw	ra,12(sp)
    6b24:	00812483          	lw	s1,8(sp)
    6b28:	00412903          	lw	s2,4(sp)
    6b2c:	00100513          	li	a0,1
    6b30:	01010113          	addi	sp,sp,16
    6b34:	00008067          	ret
    6b38:	00000513          	li	a0,0
    6b3c:	00008067          	ret

00006b40 <sdcard_writesector>:
    6b40:	00000513          	li	a0,0
    6b44:	00008067          	ret

00006b48 <__divsi3>:
    6b48:	06054063          	bltz	a0,6ba8 <__umodsi3+0x10>
    6b4c:	0605c663          	bltz	a1,6bb8 <__umodsi3+0x20>

00006b50 <__udivsi3>:
    6b50:	00058613          	mv	a2,a1
    6b54:	00050593          	mv	a1,a0
    6b58:	fff00513          	li	a0,-1
    6b5c:	02060c63          	beqz	a2,6b94 <__udivsi3+0x44>
    6b60:	00100693          	li	a3,1
    6b64:	00b67a63          	bgeu	a2,a1,6b78 <__udivsi3+0x28>
    6b68:	00c05863          	blez	a2,6b78 <__udivsi3+0x28>
    6b6c:	00161613          	slli	a2,a2,0x1
    6b70:	00169693          	slli	a3,a3,0x1
    6b74:	feb66ae3          	bltu	a2,a1,6b68 <__udivsi3+0x18>
    6b78:	00000513          	li	a0,0
    6b7c:	00c5e663          	bltu	a1,a2,6b88 <__udivsi3+0x38>
    6b80:	40c585b3          	sub	a1,a1,a2
    6b84:	00d56533          	or	a0,a0,a3
    6b88:	0016d693          	srli	a3,a3,0x1
    6b8c:	00165613          	srli	a2,a2,0x1
    6b90:	fe0696e3          	bnez	a3,6b7c <__udivsi3+0x2c>
    6b94:	00008067          	ret

00006b98 <__umodsi3>:
    6b98:	00008293          	mv	t0,ra
    6b9c:	fb5ff0ef          	jal	6b50 <__udivsi3>
    6ba0:	00058513          	mv	a0,a1
    6ba4:	00028067          	jr	t0
    6ba8:	40a00533          	neg	a0,a0
    6bac:	0005d863          	bgez	a1,6bbc <__umodsi3+0x24>
    6bb0:	40b005b3          	neg	a1,a1
    6bb4:	f95ff06f          	j	6b48 <__divsi3>
    6bb8:	40b005b3          	neg	a1,a1
    6bbc:	00008293          	mv	t0,ra
    6bc0:	f89ff0ef          	jal	6b48 <__divsi3>
    6bc4:	40a00533          	neg	a0,a0
    6bc8:	00028067          	jr	t0

00006bcc <__modsi3>:
    6bcc:	00008293          	mv	t0,ra
    6bd0:	0005ca63          	bltz	a1,6be4 <__modsi3+0x18>
    6bd4:	00054c63          	bltz	a0,6bec <__modsi3+0x20>
    6bd8:	f79ff0ef          	jal	6b50 <__udivsi3>
    6bdc:	00058513          	mv	a0,a1
    6be0:	00028067          	jr	t0
    6be4:	40b005b3          	neg	a1,a1
    6be8:	fe0558e3          	bgez	a0,6bd8 <__modsi3+0xc>
    6bec:	40a00533          	neg	a0,a0
    6bf0:	f61ff0ef          	jal	6b50 <__udivsi3>
    6bf4:	40b00533          	neg	a0,a1
    6bf8:	00028067          	jr	t0

00006bfc <memset>:
    6bfc:	00c50633          	add	a2,a0,a2
    6c00:	00050793          	mv	a5,a0
    6c04:	00c79463          	bne	a5,a2,6c0c <memset+0x10>
    6c08:	00008067          	ret
    6c0c:	00178793          	addi	a5,a5,1
    6c10:	feb78fa3          	sb	a1,-1(a5)
    6c14:	ff1ff06f          	j	6c04 <memset+0x8>

00006c18 <memcpy>:
    6c18:	00000793          	li	a5,0
    6c1c:	00c79463          	bne	a5,a2,6c24 <memcpy+0xc>
    6c20:	00008067          	ret
    6c24:	00f58733          	add	a4,a1,a5
    6c28:	00074683          	lbu	a3,0(a4)
    6c2c:	00f50733          	add	a4,a0,a5
    6c30:	00178793          	addi	a5,a5,1
    6c34:	00d70023          	sb	a3,0(a4)
    6c38:	fe5ff06f          	j	6c1c <memcpy+0x4>

00006c3c <strlen>:
    6c3c:	00000793          	li	a5,0
    6c40:	00f50733          	add	a4,a0,a5
    6c44:	00074703          	lbu	a4,0(a4)
    6c48:	00071663          	bnez	a4,6c54 <strlen+0x18>
    6c4c:	00078513          	mv	a0,a5
    6c50:	00008067          	ret
    6c54:	00178793          	addi	a5,a5,1
    6c58:	fe9ff06f          	j	6c40 <strlen+0x4>

00006c5c <strncmp>:
    6c5c:	00000793          	li	a5,0
    6c60:	00c79663          	bne	a5,a2,6c6c <strncmp+0x10>
    6c64:	00000513          	li	a0,0
    6c68:	00008067          	ret
    6c6c:	00f50733          	add	a4,a0,a5
    6c70:	00074683          	lbu	a3,0(a4)
    6c74:	00f58733          	add	a4,a1,a5
    6c78:	00074703          	lbu	a4,0(a4)
    6c7c:	00e6e863          	bltu	a3,a4,6c8c <strncmp+0x30>
    6c80:	00d76a63          	bltu	a4,a3,6c94 <strncmp+0x38>
    6c84:	00178793          	addi	a5,a5,1
    6c88:	fd9ff06f          	j	6c60 <strncmp+0x4>
    6c8c:	fff00513          	li	a0,-1
    6c90:	00008067          	ret
    6c94:	00100513          	li	a0,1
    6c98:	00008067          	ret

00006c9c <strncpy>:
    6c9c:	00000793          	li	a5,0
    6ca0:	00c79463          	bne	a5,a2,6ca8 <strncpy+0xc>
    6ca4:	00008067          	ret
    6ca8:	00f58733          	add	a4,a1,a5
    6cac:	00074683          	lbu	a3,0(a4)
    6cb0:	00f50733          	add	a4,a0,a5
    6cb4:	00178793          	addi	a5,a5,1
    6cb8:	00d70023          	sb	a3,0(a4)
    6cbc:	fe5ff06f          	j	6ca0 <strncpy+0x4>

00006cc0 <strcat>:
    6cc0:	00050793          	mv	a5,a0
    6cc4:	0007c683          	lbu	a3,0(a5)
    6cc8:	00078713          	mv	a4,a5
    6ccc:	00178793          	addi	a5,a5,1
    6cd0:	fe069ae3          	bnez	a3,6cc4 <strcat+0x4>
    6cd4:	0005c783          	lbu	a5,0(a1)
    6cd8:	00158593          	addi	a1,a1,1
    6cdc:	00170713          	addi	a4,a4,1
    6ce0:	fef70fa3          	sb	a5,-1(a4)
    6ce4:	fe0798e3          	bnez	a5,6cd4 <strcat+0x14>
    6ce8:	00008067          	ret

00006cec <oled_wait>:
    6cec:	00000013          	nop
    6cf0:	00000013          	nop
    6cf4:	00000013          	nop
    6cf8:	00000013          	nop
    6cfc:	00000013          	nop
    6d00:	00000013          	nop
    6d04:	00000013          	nop
    6d08:	00008067          	ret

00006d0c <oled_init_mode>:
    6d0c:	0000a7b7          	lui	a5,0xa
    6d10:	7347a703          	lw	a4,1844(a5) # a734 <OLED_RST>
    6d14:	fe010113          	addi	sp,sp,-32
    6d18:	00112e23          	sw	ra,28(sp)
    6d1c:	00812c23          	sw	s0,24(sp)
    6d20:	00072023          	sw	zero,0(a4)
    6d24:	01000713          	li	a4,16
    6d28:	00000013          	nop
    6d2c:	fff70713          	addi	a4,a4,-1
    6d30:	fe071ce3          	bnez	a4,6d28 <oled_init_mode+0x1c>
    6d34:	7347a703          	lw	a4,1844(a5)
    6d38:	00100693          	li	a3,1
    6d3c:	00d72023          	sw	a3,0(a4)
    6d40:	01000713          	li	a4,16
    6d44:	00000013          	nop
    6d48:	fff70713          	addi	a4,a4,-1
    6d4c:	fe071ce3          	bnez	a4,6d44 <oled_init_mode+0x38>
    6d50:	7347a783          	lw	a5,1844(a5)
    6d54:	0007a023          	sw	zero,0(a5)
    6d58:	01000793          	li	a5,16
    6d5c:	00000013          	nop
    6d60:	fff78793          	addi	a5,a5,-1
    6d64:	fe079ce3          	bnez	a5,6d5c <oled_init_mode+0x50>
    6d68:	0000a737          	lui	a4,0xa
    6d6c:	73872783          	lw	a5,1848(a4) # a738 <OLED>
    6d70:	2af00693          	li	a3,687
    6d74:	00d7a023          	sw	a3,0(a5)
    6d78:	01000793          	li	a5,16
    6d7c:	00000013          	nop
    6d80:	fff78793          	addi	a5,a5,-1
    6d84:	fe079ce3          	bnez	a5,6d7c <oled_init_mode+0x70>
    6d88:	73872403          	lw	s0,1848(a4)
    6d8c:	2a000793          	li	a5,672
    6d90:	00a12623          	sw	a0,12(sp)
    6d94:	00f42023          	sw	a5,0(s0)
    6d98:	00000097          	auipc	ra,0x0
    6d9c:	f54080e7          	jalr	-172(ra) # 6cec <oled_wait>
    6da0:	00c12503          	lw	a0,12(sp)
    6da4:	4a000793          	li	a5,1184
    6da8:	00050463          	beqz	a0,6db0 <oled_init_mode+0xa4>
    6dac:	42000793          	li	a5,1056
    6db0:	00f42023          	sw	a5,0(s0)
    6db4:	00000097          	auipc	ra,0x0
    6db8:	f38080e7          	jalr	-200(ra) # 6cec <oled_wait>
    6dbc:	2fd00793          	li	a5,765
    6dc0:	00f42023          	sw	a5,0(s0)
    6dc4:	00000097          	auipc	ra,0x0
    6dc8:	f28080e7          	jalr	-216(ra) # 6cec <oled_wait>
    6dcc:	4b100793          	li	a5,1201
    6dd0:	00f42023          	sw	a5,0(s0)
    6dd4:	00000097          	auipc	ra,0x0
    6dd8:	f18080e7          	jalr	-232(ra) # 6cec <oled_wait>
    6ddc:	2a200793          	li	a5,674
    6de0:	00f42023          	sw	a5,0(s0)
    6de4:	00000097          	auipc	ra,0x0
    6de8:	f08080e7          	jalr	-248(ra) # 6cec <oled_wait>
    6dec:	40000793          	li	a5,1024
    6df0:	00f42023          	sw	a5,0(s0)
    6df4:	01812403          	lw	s0,24(sp)
    6df8:	01c12083          	lw	ra,28(sp)
    6dfc:	02010113          	addi	sp,sp,32
    6e00:	00000317          	auipc	t1,0x0
    6e04:	eec30067          	jr	-276(t1) # 6cec <oled_wait>

00006e08 <oled_init>:
    6e08:	00000513          	li	a0,0
    6e0c:	00000317          	auipc	t1,0x0
    6e10:	f0030067          	jr	-256(t1) # 6d0c <oled_init_mode>

00006e14 <oled_fullscreen>:
    6e14:	ff010113          	addi	sp,sp,-16
    6e18:	0000a7b7          	lui	a5,0xa
    6e1c:	00812423          	sw	s0,8(sp)
    6e20:	7387a403          	lw	s0,1848(a5) # a738 <OLED>
    6e24:	00112623          	sw	ra,12(sp)
    6e28:	00912223          	sw	s1,4(sp)
    6e2c:	01212023          	sw	s2,0(sp)
    6e30:	21500793          	li	a5,533
    6e34:	00f42023          	sw	a5,0(s0)
    6e38:	40000913          	li	s2,1024
    6e3c:	00000097          	auipc	ra,0x0
    6e40:	eb0080e7          	jalr	-336(ra) # 6cec <oled_wait>
    6e44:	47f00493          	li	s1,1151
    6e48:	01242023          	sw	s2,0(s0)
    6e4c:	00000097          	auipc	ra,0x0
    6e50:	ea0080e7          	jalr	-352(ra) # 6cec <oled_wait>
    6e54:	00942023          	sw	s1,0(s0)
    6e58:	00000097          	auipc	ra,0x0
    6e5c:	e94080e7          	jalr	-364(ra) # 6cec <oled_wait>
    6e60:	27500793          	li	a5,629
    6e64:	00f42023          	sw	a5,0(s0)
    6e68:	00000097          	auipc	ra,0x0
    6e6c:	e84080e7          	jalr	-380(ra) # 6cec <oled_wait>
    6e70:	01242023          	sw	s2,0(s0)
    6e74:	00000097          	auipc	ra,0x0
    6e78:	e78080e7          	jalr	-392(ra) # 6cec <oled_wait>
    6e7c:	00942023          	sw	s1,0(s0)
    6e80:	00000097          	auipc	ra,0x0
    6e84:	e6c080e7          	jalr	-404(ra) # 6cec <oled_wait>
    6e88:	25c00793          	li	a5,604
    6e8c:	00f42023          	sw	a5,0(s0)
    6e90:	00812403          	lw	s0,8(sp)
    6e94:	00c12083          	lw	ra,12(sp)
    6e98:	00412483          	lw	s1,4(sp)
    6e9c:	00012903          	lw	s2,0(sp)
    6ea0:	01010113          	addi	sp,sp,16
    6ea4:	00000317          	auipc	t1,0x0
    6ea8:	e4830067          	jr	-440(t1) # 6cec <oled_wait>

00006eac <oled_clear>:
    6eac:	fe010113          	addi	sp,sp,-32
    6eb0:	0000a7b7          	lui	a5,0xa
    6eb4:	01312623          	sw	s3,12(sp)
    6eb8:	7387a983          	lw	s3,1848(a5) # a738 <OLED>
    6ebc:	00812c23          	sw	s0,24(sp)
    6ec0:	01212823          	sw	s2,16(sp)
    6ec4:	00112e23          	sw	ra,28(sp)
    6ec8:	00912a23          	sw	s1,20(sp)
    6ecc:	08000913          	li	s2,128
    6ed0:	40056413          	ori	s0,a0,1024
    6ed4:	08000493          	li	s1,128
    6ed8:	0089a023          	sw	s0,0(s3)
    6edc:	00000097          	auipc	ra,0x0
    6ee0:	e10080e7          	jalr	-496(ra) # 6cec <oled_wait>
    6ee4:	0089a023          	sw	s0,0(s3)
    6ee8:	00000097          	auipc	ra,0x0
    6eec:	e04080e7          	jalr	-508(ra) # 6cec <oled_wait>
    6ef0:	fff48493          	addi	s1,s1,-1
    6ef4:	0089a023          	sw	s0,0(s3)
    6ef8:	00000097          	auipc	ra,0x0
    6efc:	df4080e7          	jalr	-524(ra) # 6cec <oled_wait>
    6f00:	fc049ce3          	bnez	s1,6ed8 <oled_clear+0x2c>
    6f04:	fff90913          	addi	s2,s2,-1
    6f08:	fc0916e3          	bnez	s2,6ed4 <oled_clear+0x28>
    6f0c:	01c12083          	lw	ra,28(sp)
    6f10:	01812403          	lw	s0,24(sp)
    6f14:	01412483          	lw	s1,20(sp)
    6f18:	01012903          	lw	s2,16(sp)
    6f1c:	00c12983          	lw	s3,12(sp)
    6f20:	02010113          	addi	sp,sp,32
    6f24:	00008067          	ret

00006f28 <display_framebuffer>:
    6f28:	0000a7b7          	lui	a5,0xa
    6f2c:	7247a503          	lw	a0,1828(a5) # a724 <DISPLAY>
    6f30:	00008067          	ret

00006f34 <display_set_cursor>:
    6f34:	0000b7b7          	lui	a5,0xb
    6f38:	fea7ac23          	sw	a0,-8(a5) # aff8 <cursor_x>
    6f3c:	0000b7b7          	lui	a5,0xb
    6f40:	feb7aa23          	sw	a1,-12(a5) # aff4 <cursor_y>
    6f44:	00008067          	ret

00006f48 <display_set_front_back_color>:
    6f48:	0000b7b7          	lui	a5,0xb
    6f4c:	fea788a3          	sb	a0,-15(a5) # aff1 <front_color>
    6f50:	0000b7b7          	lui	a5,0xb
    6f54:	feb78823          	sb	a1,-16(a5) # aff0 <back_color>
    6f58:	00008067          	ret

00006f5c <display_putchar>:
    6f5c:	00a00793          	li	a5,10
    6f60:	0000b737          	lui	a4,0xb
    6f64:	02f51663          	bne	a0,a5,6f90 <display_putchar+0x34>
    6f68:	fe072c23          	sw	zero,-8(a4) # aff8 <cursor_x>
    6f6c:	0000b737          	lui	a4,0xb
    6f70:	ff472783          	lw	a5,-12(a4) # aff4 <cursor_y>
    6f74:	00878793          	addi	a5,a5,8
    6f78:	fef72a23          	sw	a5,-12(a4)
    6f7c:	07f00713          	li	a4,127
    6f80:	00f75663          	bge	a4,a5,6f8c <display_putchar+0x30>
    6f84:	0000b7b7          	lui	a5,0xb
    6f88:	fe07aa23          	sw	zero,-12(a5) # aff4 <cursor_y>
    6f8c:	00008067          	ret
    6f90:	ff010113          	addi	sp,sp,-16
    6f94:	00812623          	sw	s0,12(sp)
    6f98:	01f00793          	li	a5,31
    6f9c:	0ca7d263          	bge	a5,a0,7060 <display_putchar+0x104>
    6fa0:	0000be37          	lui	t3,0xb
    6fa4:	ff4e2783          	lw	a5,-12(t3) # aff4 <cursor_y>
    6fa8:	07800693          	li	a3,120
    6fac:	00800593          	li	a1,8
    6fb0:	00f6d663          	bge	a3,a5,6fbc <display_putchar+0x60>
    6fb4:	08000593          	li	a1,128
    6fb8:	40f585b3          	sub	a1,a1,a5
    6fbc:	ff872783          	lw	a5,-8(a4)
    6fc0:	07b00693          	li	a3,123
    6fc4:	00500813          	li	a6,5
    6fc8:	00f6d663          	bge	a3,a5,6fd4 <display_putchar+0x78>
    6fcc:	08000813          	li	a6,128
    6fd0:	40f80833          	sub	a6,a6,a5
    6fd4:	0000a7b7          	lui	a5,0xa
    6fd8:	7247a283          	lw	t0,1828(a5) # a724 <DISPLAY>
    6fdc:	0000b6b7          	lui	a3,0xb
    6fe0:	00251793          	slli	a5,a0,0x2
    6fe4:	da068693          	addi	a3,a3,-608 # ada0 <font>
    6fe8:	00a787b3          	add	a5,a5,a0
    6fec:	00d78533          	add	a0,a5,a3
    6ff0:	00100f93          	li	t6,1
    6ff4:	00000693          	li	a3,0
    6ff8:	0000b3b7          	lui	t2,0xb
    6ffc:	0000b437          	lui	s0,0xb
    7000:	06b6d063          	bge	a3,a1,7060 <display_putchar+0x104>
    7004:	00df9f33          	sll	t5,t6,a3
    7008:	00050893          	mv	a7,a0
    700c:	00000613          	li	a2,0
    7010:	03c0006f          	j	704c <display_putchar+0xf0>
    7014:	f608c783          	lbu	a5,-160(a7)
    7018:	01e7f7b3          	and	a5,a5,t5
    701c:	02078e63          	beqz	a5,7058 <display_putchar+0xfc>
    7020:	ff144e83          	lbu	t4,-15(s0) # aff1 <front_color>
    7024:	ff872783          	lw	a5,-8(a4)
    7028:	ff4e2303          	lw	t1,-12(t3)
    702c:	00188893          	addi	a7,a7,1
    7030:	00f607b3          	add	a5,a2,a5
    7034:	00779793          	slli	a5,a5,0x7
    7038:	00668333          	add	t1,a3,t1
    703c:	006787b3          	add	a5,a5,t1
    7040:	00f287b3          	add	a5,t0,a5
    7044:	01d78023          	sb	t4,0(a5)
    7048:	00160613          	addi	a2,a2,1
    704c:	fd0644e3          	blt	a2,a6,7014 <display_putchar+0xb8>
    7050:	00168693          	addi	a3,a3,1
    7054:	fadff06f          	j	7000 <display_putchar+0xa4>
    7058:	ff03ce83          	lbu	t4,-16(t2) # aff0 <back_color>
    705c:	fc9ff06f          	j	7024 <display_putchar+0xc8>
    7060:	ff872783          	lw	a5,-8(a4)
    7064:	07f00693          	li	a3,127
    7068:	00578793          	addi	a5,a5,5
    706c:	00f6c663          	blt	a3,a5,7078 <display_putchar+0x11c>
    7070:	fef72c23          	sw	a5,-8(a4)
    7074:	0240006f          	j	7098 <display_putchar+0x13c>
    7078:	fe072c23          	sw	zero,-8(a4)
    707c:	0000b737          	lui	a4,0xb
    7080:	ff472783          	lw	a5,-12(a4) # aff4 <cursor_y>
    7084:	00878793          	addi	a5,a5,8
    7088:	fef72a23          	sw	a5,-12(a4)
    708c:	00f6d663          	bge	a3,a5,7098 <display_putchar+0x13c>
    7090:	0000b7b7          	lui	a5,0xb
    7094:	fe07aa23          	sw	zero,-12(a5) # aff4 <cursor_y>
    7098:	00c12403          	lw	s0,12(sp)
    709c:	01010113          	addi	sp,sp,16
    70a0:	00008067          	ret

000070a4 <print_string>:
    70a4:	ff010113          	addi	sp,sp,-16
    70a8:	00812423          	sw	s0,8(sp)
    70ac:	00912223          	sw	s1,4(sp)
    70b0:	00112623          	sw	ra,12(sp)
    70b4:	00050413          	mv	s0,a0
    70b8:	0000b4b7          	lui	s1,0xb
    70bc:	00044503          	lbu	a0,0(s0)
    70c0:	00051c63          	bnez	a0,70d8 <print_string+0x34>
    70c4:	00c12083          	lw	ra,12(sp)
    70c8:	00812403          	lw	s0,8(sp)
    70cc:	00412483          	lw	s1,4(sp)
    70d0:	01010113          	addi	sp,sp,16
    70d4:	00008067          	ret
    70d8:	ffc4a783          	lw	a5,-4(s1) # affc <f_putchar>
    70dc:	00140413          	addi	s0,s0,1
    70e0:	000780e7          	jalr	a5
    70e4:	fd9ff06f          	j	70bc <print_string+0x18>

000070e8 <print_dec>:
    70e8:	ef010113          	addi	sp,sp,-272
    70ec:	10812423          	sw	s0,264(sp)
    70f0:	10912223          	sw	s1,260(sp)
    70f4:	10112623          	sw	ra,268(sp)
    70f8:	11212023          	sw	s2,256(sp)
    70fc:	00050413          	mv	s0,a0
    7100:	0000b4b7          	lui	s1,0xb
    7104:	08045063          	bgez	s0,7184 <print_dec+0x9c>
    7108:	ffc4a783          	lw	a5,-4(s1) # affc <f_putchar>
    710c:	02d00513          	li	a0,45
    7110:	40800433          	neg	s0,s0
    7114:	000780e7          	jalr	a5
    7118:	fedff06f          	j	7104 <print_dec+0x1c>
    711c:	00040513          	mv	a0,s0
    7120:	00a00593          	li	a1,10
    7124:	00000097          	auipc	ra,0x0
    7128:	a24080e7          	jalr	-1500(ra) # 6b48 <__divsi3>
    712c:	00251793          	slli	a5,a0,0x2
    7130:	00f507b3          	add	a5,a0,a5
    7134:	00179793          	slli	a5,a5,0x1
    7138:	40f40433          	sub	s0,s0,a5
    713c:	00148493          	addi	s1,s1,1
    7140:	fe848fa3          	sb	s0,-1(s1)
    7144:	00050413          	mv	s0,a0
    7148:	fc041ae3          	bnez	s0,711c <print_dec+0x34>
    714c:	fd2488e3          	beq	s1,s2,711c <print_dec+0x34>
    7150:	0000b437          	lui	s0,0xb
    7154:	fff4c503          	lbu	a0,-1(s1)
    7158:	ffc42783          	lw	a5,-4(s0) # affc <f_putchar>
    715c:	fff48493          	addi	s1,s1,-1
    7160:	03050513          	addi	a0,a0,48
    7164:	000780e7          	jalr	a5
    7168:	ff2496e3          	bne	s1,s2,7154 <print_dec+0x6c>
    716c:	10c12083          	lw	ra,268(sp)
    7170:	10812403          	lw	s0,264(sp)
    7174:	10412483          	lw	s1,260(sp)
    7178:	10012903          	lw	s2,256(sp)
    717c:	11010113          	addi	sp,sp,272
    7180:	00008067          	ret
    7184:	00010493          	mv	s1,sp
    7188:	00010913          	mv	s2,sp
    718c:	fbdff06f          	j	7148 <print_dec+0x60>

00007190 <print_hex_digits>:
    7190:	fe010113          	addi	sp,sp,-32
    7194:	00812c23          	sw	s0,24(sp)
    7198:	00912a23          	sw	s1,20(sp)
    719c:	fff58413          	addi	s0,a1,-1
    71a0:	0000b4b7          	lui	s1,0xb
    71a4:	01212823          	sw	s2,16(sp)
    71a8:	01312623          	sw	s3,12(sp)
    71ac:	00112e23          	sw	ra,28(sp)
    71b0:	00050993          	mv	s3,a0
    71b4:	00241413          	slli	s0,s0,0x2
    71b8:	c8448493          	addi	s1,s1,-892 # ac84 <LEDS+0x548>
    71bc:	0000b937          	lui	s2,0xb
    71c0:	02045063          	bgez	s0,71e0 <print_hex_digits+0x50>
    71c4:	01c12083          	lw	ra,28(sp)
    71c8:	01812403          	lw	s0,24(sp)
    71cc:	01412483          	lw	s1,20(sp)
    71d0:	01012903          	lw	s2,16(sp)
    71d4:	00c12983          	lw	s3,12(sp)
    71d8:	02010113          	addi	sp,sp,32
    71dc:	00008067          	ret
    71e0:	0089d7b3          	srl	a5,s3,s0
    71e4:	00f7f793          	andi	a5,a5,15
    71e8:	00f487b3          	add	a5,s1,a5
    71ec:	ffc92703          	lw	a4,-4(s2) # affc <f_putchar>
    71f0:	0007c503          	lbu	a0,0(a5)
    71f4:	ffc40413          	addi	s0,s0,-4
    71f8:	000700e7          	jalr	a4
    71fc:	fc5ff06f          	j	71c0 <print_hex_digits+0x30>

00007200 <print_hex>:
    7200:	00800593          	li	a1,8
    7204:	00000317          	auipc	t1,0x0
    7208:	f8c30067          	jr	-116(t1) # 7190 <print_hex_digits>

0000720c <printf>:
    720c:	fb010113          	addi	sp,sp,-80
    7210:	04f12223          	sw	a5,68(sp)
    7214:	03410793          	addi	a5,sp,52
    7218:	02812423          	sw	s0,40(sp)
    721c:	02912223          	sw	s1,36(sp)
    7220:	03212023          	sw	s2,32(sp)
    7224:	01312e23          	sw	s3,28(sp)
    7228:	01412c23          	sw	s4,24(sp)
    722c:	01512a23          	sw	s5,20(sp)
    7230:	02112623          	sw	ra,44(sp)
    7234:	01612823          	sw	s6,16(sp)
    7238:	00050413          	mv	s0,a0
    723c:	02b12a23          	sw	a1,52(sp)
    7240:	02c12c23          	sw	a2,56(sp)
    7244:	02d12e23          	sw	a3,60(sp)
    7248:	04e12023          	sw	a4,64(sp)
    724c:	05012423          	sw	a6,72(sp)
    7250:	05112623          	sw	a7,76(sp)
    7254:	00f12623          	sw	a5,12(sp)
    7258:	02500913          	li	s2,37
    725c:	0000b9b7          	lui	s3,0xb
    7260:	06400493          	li	s1,100
    7264:	07300a13          	li	s4,115
    7268:	06200a93          	li	s5,98
    726c:	00044503          	lbu	a0,0(s0)
    7270:	02051663          	bnez	a0,729c <printf+0x90>
    7274:	02c12083          	lw	ra,44(sp)
    7278:	02812403          	lw	s0,40(sp)
    727c:	02412483          	lw	s1,36(sp)
    7280:	02012903          	lw	s2,32(sp)
    7284:	01c12983          	lw	s3,28(sp)
    7288:	01812a03          	lw	s4,24(sp)
    728c:	01412a83          	lw	s5,20(sp)
    7290:	01012b03          	lw	s6,16(sp)
    7294:	05010113          	addi	sp,sp,80
    7298:	00008067          	ret
    729c:	0d251c63          	bne	a0,s2,7374 <printf+0x168>
    72a0:	00144503          	lbu	a0,1(s0)
    72a4:	00140b13          	addi	s6,s0,1
    72a8:	08950863          	beq	a0,s1,7338 <printf+0x12c>
    72ac:	02a4e063          	bltu	s1,a0,72cc <printf+0xc0>
    72b0:	07550463          	beq	a0,s5,7318 <printf+0x10c>
    72b4:	06300793          	li	a5,99
    72b8:	08f50e63          	beq	a0,a5,7354 <printf+0x148>
    72bc:	0000b7b7          	lui	a5,0xb
    72c0:	ffc7a783          	lw	a5,-4(a5) # affc <f_putchar>
    72c4:	000780e7          	jalr	a5
    72c8:	0440006f          	j	730c <printf+0x100>
    72cc:	03450463          	beq	a0,s4,72f4 <printf+0xe8>
    72d0:	07800793          	li	a5,120
    72d4:	fef514e3          	bne	a0,a5,72bc <printf+0xb0>
    72d8:	00c12783          	lw	a5,12(sp)
    72dc:	0007a503          	lw	a0,0(a5)
    72e0:	00478713          	addi	a4,a5,4
    72e4:	00e12623          	sw	a4,12(sp)
    72e8:	00000097          	auipc	ra,0x0
    72ec:	f18080e7          	jalr	-232(ra) # 7200 <print_hex>
    72f0:	01c0006f          	j	730c <printf+0x100>
    72f4:	00c12783          	lw	a5,12(sp)
    72f8:	0007a503          	lw	a0,0(a5)
    72fc:	00478713          	addi	a4,a5,4
    7300:	00e12623          	sw	a4,12(sp)
    7304:	00000097          	auipc	ra,0x0
    7308:	da0080e7          	jalr	-608(ra) # 70a4 <print_string>
    730c:	000b0413          	mv	s0,s6
    7310:	00140413          	addi	s0,s0,1
    7314:	f59ff06f          	j	726c <printf+0x60>
    7318:	00c12783          	lw	a5,12(sp)
    731c:	00200593          	li	a1,2
    7320:	0007a503          	lw	a0,0(a5)
    7324:	00478713          	addi	a4,a5,4
    7328:	00e12623          	sw	a4,12(sp)
    732c:	00000097          	auipc	ra,0x0
    7330:	e64080e7          	jalr	-412(ra) # 7190 <print_hex_digits>
    7334:	fd9ff06f          	j	730c <printf+0x100>
    7338:	00c12783          	lw	a5,12(sp)
    733c:	0007a503          	lw	a0,0(a5)
    7340:	00478713          	addi	a4,a5,4
    7344:	00e12623          	sw	a4,12(sp)
    7348:	00000097          	auipc	ra,0x0
    734c:	da0080e7          	jalr	-608(ra) # 70e8 <print_dec>
    7350:	fbdff06f          	j	730c <printf+0x100>
    7354:	0000b7b7          	lui	a5,0xb
    7358:	ffc7a703          	lw	a4,-4(a5) # affc <f_putchar>
    735c:	00c12783          	lw	a5,12(sp)
    7360:	0007a503          	lw	a0,0(a5)
    7364:	00478693          	addi	a3,a5,4
    7368:	00d12623          	sw	a3,12(sp)
    736c:	000700e7          	jalr	a4
    7370:	f9dff06f          	j	730c <printf+0x100>
    7374:	ffc9a783          	lw	a5,-4(s3) # affc <f_putchar>
    7378:	000780e7          	jalr	a5
    737c:	f95ff06f          	j	7310 <printf+0x104>

00007380 <__mulsi3>:
    7380:	00050793          	mv	a5,a0
    7384:	00000513          	li	a0,0
    7388:	00079463          	bnez	a5,7390 <__mulsi3+0x10>
    738c:	00008067          	ret
    7390:	01f79693          	slli	a3,a5,0x1f
    7394:	41f6d713          	srai	a4,a3,0x1f
    7398:	00b77733          	and	a4,a4,a1
    739c:	00e50533          	add	a0,a0,a4
    73a0:	0017d793          	srli	a5,a5,0x1
    73a4:	00159593          	slli	a1,a1,0x1
    73a8:	fe1ff06f          	j	7388 <__mulsi3+0x8>

000073ac <fat_list_insert_last>:
    73ac:	00452783          	lw	a5,4(a0)
    73b0:	04079263          	bnez	a5,73f4 <fat_list_insert_last+0x48>
    73b4:	00052783          	lw	a5,0(a0)
    73b8:	00079c63          	bnez	a5,73d0 <fat_list_insert_last+0x24>
    73bc:	00b52023          	sw	a1,0(a0)
    73c0:	00b52223          	sw	a1,4(a0)
    73c4:	0005a023          	sw	zero,0(a1)
    73c8:	0005a223          	sw	zero,4(a1)
    73cc:	00008067          	ret
    73d0:	0007a703          	lw	a4,0(a5)
    73d4:	00f5a223          	sw	a5,4(a1)
    73d8:	00e5a023          	sw	a4,0(a1)
    73dc:	00071863          	bnez	a4,73ec <fat_list_insert_last+0x40>
    73e0:	00b52023          	sw	a1,0(a0)
    73e4:	00b7a023          	sw	a1,0(a5)
    73e8:	00008067          	ret
    73ec:	00b72223          	sw	a1,4(a4)
    73f0:	ff5ff06f          	j	73e4 <fat_list_insert_last+0x38>
    73f4:	0047a703          	lw	a4,4(a5)
    73f8:	00f5a023          	sw	a5,0(a1)
    73fc:	00e5a223          	sw	a4,4(a1)
    7400:	00071863          	bnez	a4,7410 <fat_list_insert_last+0x64>
    7404:	00b52223          	sw	a1,4(a0)
    7408:	00b7a223          	sw	a1,4(a5)
    740c:	00008067          	ret
    7410:	00b72023          	sw	a1,0(a4)
    7414:	ff5ff06f          	j	7408 <fat_list_insert_last+0x5c>

00007418 <FileString_StrCmpNoCase>:
    7418:	00050e93          	mv	t4,a0
    741c:	00000793          	li	a5,0
    7420:	01900e13          	li	t3,25
    7424:	00c79663          	bne	a5,a2,7430 <FileString_StrCmpNoCase+0x18>
    7428:	00000513          	li	a0,0
    742c:	00008067          	ret
    7430:	00fe8733          	add	a4,t4,a5
    7434:	00074803          	lbu	a6,0(a4)
    7438:	00f58733          	add	a4,a1,a5
    743c:	00074883          	lbu	a7,0(a4)
    7440:	fbf80713          	addi	a4,a6,-65
    7444:	0ff77713          	zext.b	a4,a4
    7448:	00080693          	mv	a3,a6
    744c:	00ee6663          	bltu	t3,a4,7458 <FileString_StrCmpNoCase+0x40>
    7450:	02080693          	addi	a3,a6,32
    7454:	0ff6f693          	zext.b	a3,a3
    7458:	fbf88313          	addi	t1,a7,-65
    745c:	0ff37313          	zext.b	t1,t1
    7460:	00088713          	mv	a4,a7
    7464:	006e6663          	bltu	t3,t1,7470 <FileString_StrCmpNoCase+0x58>
    7468:	02088713          	addi	a4,a7,32
    746c:	0ff77713          	zext.b	a4,a4
    7470:	40e68533          	sub	a0,a3,a4
    7474:	00e69863          	bne	a3,a4,7484 <FileString_StrCmpNoCase+0x6c>
    7478:	00178793          	addi	a5,a5,1
    747c:	00088463          	beqz	a7,7484 <FileString_StrCmpNoCase+0x6c>
    7480:	fa0812e3          	bnez	a6,7424 <FileString_StrCmpNoCase+0xc>
    7484:	00008067          	ret

00007488 <FileString_GetExtension>:
    7488:	00050793          	mv	a5,a0
    748c:	fff00713          	li	a4,-1
    7490:	02e00613          	li	a2,46
    7494:	0007c683          	lbu	a3,0(a5)
    7498:	00069663          	bnez	a3,74a4 <FileString_GetExtension+0x1c>
    749c:	00070513          	mv	a0,a4
    74a0:	00008067          	ret
    74a4:	00c69463          	bne	a3,a2,74ac <FileString_GetExtension+0x24>
    74a8:	40a78733          	sub	a4,a5,a0
    74ac:	00178793          	addi	a5,a5,1
    74b0:	fe5ff06f          	j	7494 <FileString_GetExtension+0xc>

000074b4 <fatfs_fat_writeback>:
    74b4:	00059e63          	bnez	a1,74d0 <fatfs_fat_writeback+0x1c>
    74b8:	00000513          	li	a0,0
    74bc:	00008067          	ret
    74c0:	00000513          	li	a0,0
    74c4:	01c12083          	lw	ra,28(sp)
    74c8:	02010113          	addi	sp,sp,32
    74cc:	00008067          	ret
    74d0:	2045a783          	lw	a5,516(a1)
    74d4:	04078e63          	beqz	a5,7530 <fatfs_fat_writeback+0x7c>
    74d8:	03852683          	lw	a3,56(a0)
    74dc:	00050793          	mv	a5,a0
    74e0:	04068663          	beqz	a3,752c <fatfs_fat_writeback+0x78>
    74e4:	0147a703          	lw	a4,20(a5)
    74e8:	2005a503          	lw	a0,512(a1)
    74ec:	0207a803          	lw	a6,32(a5)
    74f0:	00100613          	li	a2,1
    74f4:	fe010113          	addi	sp,sp,-32
    74f8:	40e607b3          	sub	a5,a2,a4
    74fc:	00112e23          	sw	ra,28(sp)
    7500:	00a787b3          	add	a5,a5,a0
    7504:	00f87663          	bgeu	a6,a5,7510 <fatfs_fat_writeback+0x5c>
    7508:	01070733          	add	a4,a4,a6
    750c:	40a70633          	sub	a2,a4,a0
    7510:	00b12623          	sw	a1,12(sp)
    7514:	000680e7          	jalr	a3
    7518:	fa0504e3          	beqz	a0,74c0 <fatfs_fat_writeback+0xc>
    751c:	00c12583          	lw	a1,12(sp)
    7520:	00100513          	li	a0,1
    7524:	2005a223          	sw	zero,516(a1)
    7528:	f9dff06f          	j	74c4 <fatfs_fat_writeback+0x10>
    752c:	2005a223          	sw	zero,516(a1)
    7530:	00100513          	li	a0,1
    7534:	00008067          	ret

00007538 <fatfs_fat_read_sector>:
    7538:	fe010113          	addi	sp,sp,-32
    753c:	01212823          	sw	s2,16(sp)
    7540:	25452903          	lw	s2,596(a0)
    7544:	00812c23          	sw	s0,24(sp)
    7548:	00112e23          	sw	ra,28(sp)
    754c:	00912a23          	sw	s1,20(sp)
    7550:	01312623          	sw	s3,12(sp)
    7554:	00000413          	li	s0,0
    7558:	04091463          	bnez	s2,75a0 <fatfs_fat_read_sector+0x68>
    755c:	25452783          	lw	a5,596(a0)
    7560:	00058493          	mv	s1,a1
    7564:	00050993          	mv	s3,a0
    7568:	20f42623          	sw	a5,524(s0)
    756c:	20442783          	lw	a5,516(s0)
    7570:	24852a23          	sw	s0,596(a0)
    7574:	08079863          	bnez	a5,7604 <fatfs_fat_read_sector+0xcc>
    7578:	0349a783          	lw	a5,52(s3)
    757c:	20942023          	sw	s1,512(s0)
    7580:	00100613          	li	a2,1
    7584:	00040593          	mv	a1,s0
    7588:	00048513          	mv	a0,s1
    758c:	000780e7          	jalr	a5
    7590:	08051463          	bnez	a0,7618 <fatfs_fat_read_sector+0xe0>
    7594:	fff00793          	li	a5,-1
    7598:	20f42023          	sw	a5,512(s0)
    759c:	0480006f          	j	75e4 <fatfs_fat_read_sector+0xac>
    75a0:	20092783          	lw	a5,512(s2)
    75a4:	00f5e663          	bltu	a1,a5,75b0 <fatfs_fat_read_sector+0x78>
    75a8:	00178713          	addi	a4,a5,1
    75ac:	02e5e463          	bltu	a1,a4,75d4 <fatfs_fat_read_sector+0x9c>
    75b0:	20c92783          	lw	a5,524(s2)
    75b4:	00079663          	bnez	a5,75c0 <fatfs_fat_read_sector+0x88>
    75b8:	00040a63          	beqz	s0,75cc <fatfs_fat_read_sector+0x94>
    75bc:	20042623          	sw	zero,524(s0)
    75c0:	00090413          	mv	s0,s2
    75c4:	20c92903          	lw	s2,524(s2)
    75c8:	f91ff06f          	j	7558 <fatfs_fat_read_sector+0x20>
    75cc:	24052a23          	sw	zero,596(a0)
    75d0:	ff1ff06f          	j	75c0 <fatfs_fat_read_sector+0x88>
    75d4:	40f585b3          	sub	a1,a1,a5
    75d8:	00959593          	slli	a1,a1,0x9
    75dc:	00b905b3          	add	a1,s2,a1
    75e0:	20b92423          	sw	a1,520(s2)
    75e4:	01c12083          	lw	ra,28(sp)
    75e8:	01812403          	lw	s0,24(sp)
    75ec:	01412483          	lw	s1,20(sp)
    75f0:	00c12983          	lw	s3,12(sp)
    75f4:	00090513          	mv	a0,s2
    75f8:	01012903          	lw	s2,16(sp)
    75fc:	02010113          	addi	sp,sp,32
    7600:	00008067          	ret
    7604:	00040593          	mv	a1,s0
    7608:	00000097          	auipc	ra,0x0
    760c:	eac080e7          	jalr	-340(ra) # 74b4 <fatfs_fat_writeback>
    7610:	f60514e3          	bnez	a0,7578 <fatfs_fat_read_sector+0x40>
    7614:	fd1ff06f          	j	75e4 <fatfs_fat_read_sector+0xac>
    7618:	20842423          	sw	s0,520(s0)
    761c:	00040913          	mv	s2,s0
    7620:	fc5ff06f          	j	75e4 <fatfs_fat_read_sector+0xac>

00007624 <_allocate_file>:
    7624:	0000b7b7          	lui	a5,0xb
    7628:	00078793          	mv	a5,a5
    762c:	0007a583          	lw	a1,0(a5) # b000 <_free_file_list>
    7630:	06058263          	beqz	a1,7694 <_allocate_file+0x70>
    7634:	0005a703          	lw	a4,0(a1)
    7638:	fe010113          	addi	sp,sp,-32
    763c:	00112e23          	sw	ra,28(sp)
    7640:	0045a683          	lw	a3,4(a1)
    7644:	04071063          	bnez	a4,7684 <_allocate_file+0x60>
    7648:	00d7a023          	sw	a3,0(a5)
    764c:	0045a683          	lw	a3,4(a1)
    7650:	02069e63          	bnez	a3,768c <_allocate_file+0x68>
    7654:	00e7a223          	sw	a4,4(a5)
    7658:	0000b537          	lui	a0,0xb
    765c:	00850513          	addi	a0,a0,8 # b008 <_open_file_list>
    7660:	00b12623          	sw	a1,12(sp)
    7664:	00000097          	auipc	ra,0x0
    7668:	d48080e7          	jalr	-696(ra) # 73ac <fat_list_insert_last>
    766c:	00c12583          	lw	a1,12(sp)
    7670:	01c12083          	lw	ra,28(sp)
    7674:	bc458593          	addi	a1,a1,-1084
    7678:	00058513          	mv	a0,a1
    767c:	02010113          	addi	sp,sp,32
    7680:	00008067          	ret
    7684:	00d72223          	sw	a3,4(a4)
    7688:	fc5ff06f          	j	764c <_allocate_file+0x28>
    768c:	00e6a023          	sw	a4,0(a3)
    7690:	fc9ff06f          	j	7658 <_allocate_file+0x34>
    7694:	00058513          	mv	a0,a1
    7698:	00008067          	ret

0000769c <_free_file>:
    769c:	43c52783          	lw	a5,1084(a0)
    76a0:	44052703          	lw	a4,1088(a0)
    76a4:	43c50593          	addi	a1,a0,1084
    76a8:	02079663          	bnez	a5,76d4 <_free_file+0x38>
    76ac:	0000b6b7          	lui	a3,0xb
    76b0:	00e6a423          	sw	a4,8(a3) # b008 <_open_file_list>
    76b4:	44052703          	lw	a4,1088(a0)
    76b8:	02071263          	bnez	a4,76dc <_free_file+0x40>
    76bc:	0000b737          	lui	a4,0xb
    76c0:	00f72623          	sw	a5,12(a4) # b00c <_open_file_list+0x4>
    76c4:	0000b537          	lui	a0,0xb
    76c8:	00050513          	mv	a0,a0
    76cc:	00000317          	auipc	t1,0x0
    76d0:	ce030067          	jr	-800(t1) # 73ac <fat_list_insert_last>
    76d4:	00e7a223          	sw	a4,4(a5)
    76d8:	fddff06f          	j	76b4 <_free_file+0x18>
    76dc:	00f72023          	sw	a5,0(a4)
    76e0:	fe5ff06f          	j	76c4 <_free_file+0x28>

000076e4 <fatfs_lba_of_cluster>:
    76e4:	ff010113          	addi	sp,sp,-16
    76e8:	00812423          	sw	s0,8(sp)
    76ec:	00112623          	sw	ra,12(sp)
    76f0:	00050413          	mv	s0,a0
    76f4:	ffe58513          	addi	a0,a1,-2
    76f8:	00044583          	lbu	a1,0(s0)
    76fc:	00000097          	auipc	ra,0x0
    7700:	c84080e7          	jalr	-892(ra) # 7380 <__mulsi3>
    7704:	00442783          	lw	a5,4(s0)
    7708:	00f50533          	add	a0,a0,a5
    770c:	03042783          	lw	a5,48(s0)
    7710:	00079863          	bnez	a5,7720 <fatfs_lba_of_cluster+0x3c>
    7714:	02845783          	lhu	a5,40(s0)
    7718:	4047d793          	srai	a5,a5,0x4
    771c:	00f50533          	add	a0,a0,a5
    7720:	00c12083          	lw	ra,12(sp)
    7724:	00812403          	lw	s0,8(sp)
    7728:	01010113          	addi	sp,sp,16
    772c:	00008067          	ret

00007730 <fatfs_sector_read>:
    7730:	03452783          	lw	a5,52(a0) # b034 <s_rel_dur+0x4>
    7734:	00058713          	mv	a4,a1
    7738:	00070513          	mv	a0,a4
    773c:	00060593          	mv	a1,a2
    7740:	00068613          	mv	a2,a3
    7744:	00078067          	jr	a5

00007748 <fatfs_sector_write>:
    7748:	03852783          	lw	a5,56(a0)
    774c:	00058713          	mv	a4,a1
    7750:	00070513          	mv	a0,a4
    7754:	00060593          	mv	a1,a2
    7758:	00068613          	mv	a2,a3
    775c:	00078067          	jr	a5

00007760 <fatfs_write_sector>:
    7760:	03852703          	lw	a4,56(a0)
    7764:	0a070463          	beqz	a4,780c <fatfs_write_sector+0xac>
    7768:	03052883          	lw	a7,48(a0)
    776c:	00050793          	mv	a5,a0
    7770:	0115e833          	or	a6,a1,a7
    7774:	02081e63          	bnez	a6,77b0 <fatfs_write_sector+0x50>
    7778:	01052583          	lw	a1,16(a0)
    777c:	08b67863          	bgeu	a2,a1,780c <fatfs_write_sector+0xac>
    7780:	01c52503          	lw	a0,28(a0)
    7784:	00c7a583          	lw	a1,12(a5)
    7788:	00b50533          	add	a0,a0,a1
    778c:	00c50533          	add	a0,a0,a2
    7790:	00068863          	beqz	a3,77a0 <fatfs_write_sector+0x40>
    7794:	00100613          	li	a2,1
    7798:	00068593          	mv	a1,a3
    779c:	00070067          	jr	a4
    77a0:	24a7a223          	sw	a0,580(a5)
    77a4:	00100613          	li	a2,1
    77a8:	04478593          	addi	a1,a5,68
    77ac:	ff1ff06f          	j	779c <fatfs_write_sector+0x3c>
    77b0:	fe010113          	addi	sp,sp,-32
    77b4:	00e12623          	sw	a4,12(sp)
    77b8:	00d12423          	sw	a3,8(sp)
    77bc:	00c12223          	sw	a2,4(sp)
    77c0:	00112e23          	sw	ra,28(sp)
    77c4:	00a12023          	sw	a0,0(sp)
    77c8:	00000097          	auipc	ra,0x0
    77cc:	f1c080e7          	jalr	-228(ra) # 76e4 <fatfs_lba_of_cluster>
    77d0:	00412603          	lw	a2,4(sp)
    77d4:	00812683          	lw	a3,8(sp)
    77d8:	00012783          	lw	a5,0(sp)
    77dc:	00c12703          	lw	a4,12(sp)
    77e0:	00a60533          	add	a0,a2,a0
    77e4:	00068c63          	beqz	a3,77fc <fatfs_write_sector+0x9c>
    77e8:	00100613          	li	a2,1
    77ec:	00068593          	mv	a1,a3
    77f0:	01c12083          	lw	ra,28(sp)
    77f4:	02010113          	addi	sp,sp,32
    77f8:	fa5ff06f          	j	779c <fatfs_write_sector+0x3c>
    77fc:	24a7a223          	sw	a0,580(a5)
    7800:	00100613          	li	a2,1
    7804:	04478593          	addi	a1,a5,68
    7808:	fe9ff06f          	j	77f0 <fatfs_write_sector+0x90>
    780c:	00000513          	li	a0,0
    7810:	00008067          	ret

00007814 <fl_init>:
    7814:	ff010113          	addi	sp,sp,-16
    7818:	0000b537          	lui	a0,0xb
    781c:	0000b7b7          	lui	a5,0xb
    7820:	0000c5b7          	lui	a1,0xc
    7824:	00112623          	sw	ra,12(sp)
    7828:	00050513          	mv	a0,a0
    782c:	00878793          	addi	a5,a5,8 # b008 <_open_file_list>
    7830:	56858593          	addi	a1,a1,1384 # c568 <_files+0x43c>
    7834:	00052223          	sw	zero,4(a0) # b004 <_free_file_list+0x4>
    7838:	00052023          	sw	zero,0(a0)
    783c:	0007a223          	sw	zero,4(a5)
    7840:	0007a023          	sw	zero,0(a5)
    7844:	00000097          	auipc	ra,0x0
    7848:	b68080e7          	jalr	-1176(ra) # 73ac <fat_list_insert_last>
    784c:	0000b7b7          	lui	a5,0xb
    7850:	0000d5b7          	lui	a1,0xd
    7854:	00078513          	mv	a0,a5
    7858:	9ac58593          	addi	a1,a1,-1620 # c9ac <_files+0x880>
    785c:	00000097          	auipc	ra,0x0
    7860:	b50080e7          	jalr	-1200(ra) # 73ac <fat_list_insert_last>
    7864:	00c12083          	lw	ra,12(sp)
    7868:	0000b7b7          	lui	a5,0xb
    786c:	00100713          	li	a4,1
    7870:	00e7aa23          	sw	a4,20(a5) # b014 <_filelib_init>
    7874:	01010113          	addi	sp,sp,16
    7878:	00008067          	ret

0000787c <fl_closedir>:
    787c:	00000513          	li	a0,0
    7880:	00008067          	ret

00007884 <fatfs_lfn_cache_entry>:
    7884:	0005c783          	lbu	a5,0(a1)
    7888:	01300693          	li	a3,19
    788c:	01f7f793          	andi	a5,a5,31
    7890:	fff78713          	addi	a4,a5,-1
    7894:	0ff77613          	zext.b	a2,a4
    7898:	0ac6ea63          	bltu	a3,a2,794c <fatfs_lfn_cache_entry+0xc8>
    789c:	10554683          	lbu	a3,261(a0)
    78a0:	00069463          	bnez	a3,78a8 <fatfs_lfn_cache_entry+0x24>
    78a4:	10f502a3          	sb	a5,261(a0)
    78a8:	00171793          	slli	a5,a4,0x1
    78ac:	00e787b3          	add	a5,a5,a4
    78b0:	0015c683          	lbu	a3,1(a1)
    78b4:	00279793          	slli	a5,a5,0x2
    78b8:	00e787b3          	add	a5,a5,a4
    78bc:	00f50533          	add	a0,a0,a5
    78c0:	00d50023          	sb	a3,0(a0)
    78c4:	0035c783          	lbu	a5,3(a1)
    78c8:	0ff00713          	li	a4,255
    78cc:	02000693          	li	a3,32
    78d0:	00f500a3          	sb	a5,1(a0)
    78d4:	0055c783          	lbu	a5,5(a1)
    78d8:	00f50123          	sb	a5,2(a0)
    78dc:	0075c783          	lbu	a5,7(a1)
    78e0:	00f501a3          	sb	a5,3(a0)
    78e4:	0095c783          	lbu	a5,9(a1)
    78e8:	00f50223          	sb	a5,4(a0)
    78ec:	00e5c783          	lbu	a5,14(a1)
    78f0:	00f502a3          	sb	a5,5(a0)
    78f4:	0105c783          	lbu	a5,16(a1)
    78f8:	00f50323          	sb	a5,6(a0)
    78fc:	0125c783          	lbu	a5,18(a1)
    7900:	00f503a3          	sb	a5,7(a0)
    7904:	0145c783          	lbu	a5,20(a1)
    7908:	00f50423          	sb	a5,8(a0)
    790c:	0165c783          	lbu	a5,22(a1)
    7910:	00f504a3          	sb	a5,9(a0)
    7914:	0185c783          	lbu	a5,24(a1)
    7918:	00f50523          	sb	a5,10(a0)
    791c:	01c5c783          	lbu	a5,28(a1)
    7920:	00f505a3          	sb	a5,11(a0)
    7924:	01e5c783          	lbu	a5,30(a1)
    7928:	00f50623          	sb	a5,12(a0)
    792c:	00d00793          	li	a5,13
    7930:	00054603          	lbu	a2,0(a0)
    7934:	00e61463          	bne	a2,a4,793c <fatfs_lfn_cache_entry+0xb8>
    7938:	00d50023          	sb	a3,0(a0)
    793c:	fff78793          	addi	a5,a5,-1
    7940:	0ff7f793          	zext.b	a5,a5
    7944:	00150513          	addi	a0,a0,1
    7948:	fe0794e3          	bnez	a5,7930 <fatfs_lfn_cache_entry+0xac>
    794c:	00008067          	ret

00007950 <fatfs_lfn_cache_get>:
    7950:	10554703          	lbu	a4,261(a0)
    7954:	01400793          	li	a5,20
    7958:	00f71663          	bne	a4,a5,7964 <fatfs_lfn_cache_get+0x14>
    795c:	10050223          	sb	zero,260(a0)
    7960:	00008067          	ret
    7964:	02070063          	beqz	a4,7984 <fatfs_lfn_cache_get+0x34>
    7968:	00171793          	slli	a5,a4,0x1
    796c:	00e787b3          	add	a5,a5,a4
    7970:	00279793          	slli	a5,a5,0x2
    7974:	00e787b3          	add	a5,a5,a4
    7978:	00f507b3          	add	a5,a0,a5
    797c:	00078023          	sb	zero,0(a5)
    7980:	00008067          	ret
    7984:	00050023          	sb	zero,0(a0)
    7988:	00008067          	ret

0000798c <fatfs_entry_lfn_text>:
    798c:	00b54503          	lbu	a0,11(a0)
    7990:	00f57513          	andi	a0,a0,15
    7994:	ff150513          	addi	a0,a0,-15
    7998:	00153513          	seqz	a0,a0
    799c:	00008067          	ret

000079a0 <fatfs_entry_lfn_invalid>:
    79a0:	00054783          	lbu	a5,0(a0)
    79a4:	f1b78713          	addi	a4,a5,-229
    79a8:	02070263          	beqz	a4,79cc <fatfs_entry_lfn_invalid+0x2c>
    79ac:	02078063          	beqz	a5,79cc <fatfs_entry_lfn_invalid+0x2c>
    79b0:	00b54783          	lbu	a5,11(a0)
    79b4:	00800713          	li	a4,8
    79b8:	00100513          	li	a0,1
    79bc:	00e78a63          	beq	a5,a4,79d0 <fatfs_entry_lfn_invalid+0x30>
    79c0:	0067f793          	andi	a5,a5,6
    79c4:	00f03533          	snez	a0,a5
    79c8:	00008067          	ret
    79cc:	00100513          	li	a0,1
    79d0:	00008067          	ret

000079d4 <fatfs_entry_lfn_exists>:
    79d4:	00b5c783          	lbu	a5,11(a1)
    79d8:	00f00713          	li	a4,15
    79dc:	04e78063          	beq	a5,a4,7a1c <fatfs_entry_lfn_exists+0x48>
    79e0:	0005c683          	lbu	a3,0(a1)
    79e4:	f1b68713          	addi	a4,a3,-229
    79e8:	00e03733          	snez	a4,a4
    79ec:	00d036b3          	snez	a3,a3
    79f0:	00d77733          	and	a4,a4,a3
    79f4:	02070463          	beqz	a4,7a1c <fatfs_entry_lfn_exists+0x48>
    79f8:	ff878713          	addi	a4,a5,-8
    79fc:	02070063          	beqz	a4,7a1c <fatfs_entry_lfn_exists+0x48>
    7a00:	0067f713          	andi	a4,a5,6
    7a04:	00000793          	li	a5,0
    7a08:	00071663          	bnez	a4,7a14 <fatfs_entry_lfn_exists+0x40>
    7a0c:	10554783          	lbu	a5,261(a0)
    7a10:	00f037b3          	snez	a5,a5
    7a14:	00078513          	mv	a0,a5
    7a18:	00008067          	ret
    7a1c:	00000793          	li	a5,0
    7a20:	ff5ff06f          	j	7a14 <fatfs_entry_lfn_exists+0x40>

00007a24 <fatfs_entry_sfn_only>:
    7a24:	00b54783          	lbu	a5,11(a0)
    7a28:	00f00713          	li	a4,15
    7a2c:	02e78863          	beq	a5,a4,7a5c <fatfs_entry_sfn_only+0x38>
    7a30:	00054683          	lbu	a3,0(a0)
    7a34:	f1b68713          	addi	a4,a3,-229
    7a38:	00e03733          	snez	a4,a4
    7a3c:	00d036b3          	snez	a3,a3
    7a40:	00d77733          	and	a4,a4,a3
    7a44:	00070c63          	beqz	a4,7a5c <fatfs_entry_sfn_only+0x38>
    7a48:	ff878713          	addi	a4,a5,-8
    7a4c:	00070863          	beqz	a4,7a5c <fatfs_entry_sfn_only+0x38>
    7a50:	0067f513          	andi	a0,a5,6
    7a54:	00153513          	seqz	a0,a0
    7a58:	00008067          	ret
    7a5c:	00000513          	li	a0,0
    7a60:	00008067          	ret

00007a64 <fatfs_entry_is_dir>:
    7a64:	00b54503          	lbu	a0,11(a0)
    7a68:	00455513          	srli	a0,a0,0x4
    7a6c:	00157513          	andi	a0,a0,1
    7a70:	00008067          	ret

00007a74 <fatfs_lfn_entries_required>:
    7a74:	ff010113          	addi	sp,sp,-16
    7a78:	00112623          	sw	ra,12(sp)
    7a7c:	fffff097          	auipc	ra,0xfffff
    7a80:	1c0080e7          	jalr	448(ra) # 6c3c <strlen>
    7a84:	00050a63          	beqz	a0,7a98 <fatfs_lfn_entries_required+0x24>
    7a88:	00d00593          	li	a1,13
    7a8c:	00c50513          	addi	a0,a0,12
    7a90:	fffff097          	auipc	ra,0xfffff
    7a94:	0b8080e7          	jalr	184(ra) # 6b48 <__divsi3>
    7a98:	00c12083          	lw	ra,12(sp)
    7a9c:	01010113          	addi	sp,sp,16
    7aa0:	00008067          	ret

00007aa4 <fatfs_filename_to_lfn>:
    7aa4:	f9010113          	addi	sp,sp,-112
    7aa8:	06812423          	sw	s0,104(sp)
    7aac:	00058413          	mv	s0,a1
    7ab0:	0000b5b7          	lui	a1,0xb
    7ab4:	f8058593          	addi	a1,a1,-128 # af80 <font+0x1e0>
    7ab8:	06912223          	sw	s1,100(sp)
    7abc:	05312e23          	sw	s3,92(sp)
    7ac0:	00060493          	mv	s1,a2
    7ac4:	00050993          	mv	s3,a0
    7ac8:	03400613          	li	a2,52
    7acc:	01c10513          	addi	a0,sp,28
    7ad0:	00d12623          	sw	a3,12(sp)
    7ad4:	06112623          	sw	ra,108(sp)
    7ad8:	07212023          	sw	s2,96(sp)
    7adc:	05412c23          	sw	s4,88(sp)
    7ae0:	fffff097          	auipc	ra,0xfffff
    7ae4:	138080e7          	jalr	312(ra) # 6c18 <memcpy>
    7ae8:	00098513          	mv	a0,s3
    7aec:	fffff097          	auipc	ra,0xfffff
    7af0:	150080e7          	jalr	336(ra) # 6c3c <strlen>
    7af4:	00050913          	mv	s2,a0
    7af8:	00098513          	mv	a0,s3
    7afc:	00000097          	auipc	ra,0x0
    7b00:	f78080e7          	jalr	-136(ra) # 7a74 <fatfs_lfn_entries_required>
    7b04:	00050a13          	mv	s4,a0
    7b08:	02000613          	li	a2,32
    7b0c:	00000593          	li	a1,0
    7b10:	00040513          	mv	a0,s0
    7b14:	fffff097          	auipc	ra,0xfffff
    7b18:	0e8080e7          	jalr	232(ra) # 6bfc <memset>
    7b1c:	fffa0713          	addi	a4,s4,-1
    7b20:	00c12683          	lw	a3,12(sp)
    7b24:	00148793          	addi	a5,s1,1
    7b28:	00971463          	bne	a4,s1,7b30 <fatfs_filename_to_lfn+0x8c>
    7b2c:	0407e793          	ori	a5,a5,64
    7b30:	00149613          	slli	a2,s1,0x1
    7b34:	00960633          	add	a2,a2,s1
    7b38:	00f40023          	sb	a5,0(s0)
    7b3c:	00261613          	slli	a2,a2,0x2
    7b40:	00f00793          	li	a5,15
    7b44:	00f405a3          	sb	a5,11(s0)
    7b48:	00d406a3          	sb	a3,13(s0)
    7b4c:	01c10793          	addi	a5,sp,28
    7b50:	00960633          	add	a2,a2,s1
    7b54:	fff00693          	li	a3,-1
    7b58:	0007a703          	lw	a4,0(a5)
    7b5c:	00e40733          	add	a4,s0,a4
    7b60:	05265063          	bge	a2,s2,7ba0 <fatfs_filename_to_lfn+0xfc>
    7b64:	00c985b3          	add	a1,s3,a2
    7b68:	0005c583          	lbu	a1,0(a1)
    7b6c:	00b70023          	sb	a1,0(a4)
    7b70:	00478793          	addi	a5,a5,4
    7b74:	05010713          	addi	a4,sp,80
    7b78:	00160613          	addi	a2,a2,1
    7b7c:	fce79ee3          	bne	a5,a4,7b58 <fatfs_filename_to_lfn+0xb4>
    7b80:	06c12083          	lw	ra,108(sp)
    7b84:	06812403          	lw	s0,104(sp)
    7b88:	06412483          	lw	s1,100(sp)
    7b8c:	06012903          	lw	s2,96(sp)
    7b90:	05c12983          	lw	s3,92(sp)
    7b94:	05812a03          	lw	s4,88(sp)
    7b98:	07010113          	addi	sp,sp,112
    7b9c:	00008067          	ret
    7ba0:	01261663          	bne	a2,s2,7bac <fatfs_filename_to_lfn+0x108>
    7ba4:	00070023          	sb	zero,0(a4)
    7ba8:	fc9ff06f          	j	7b70 <fatfs_filename_to_lfn+0xcc>
    7bac:	00d70023          	sb	a3,0(a4)
    7bb0:	00d700a3          	sb	a3,1(a4)
    7bb4:	fbdff06f          	j	7b70 <fatfs_filename_to_lfn+0xcc>

00007bb8 <fatfs_sfn_create_entry>:
    7bb8:	00000793          	li	a5,0
    7bbc:	00b00813          	li	a6,11
    7bc0:	00f508b3          	add	a7,a0,a5
    7bc4:	0008c303          	lbu	t1,0(a7)
    7bc8:	00f688b3          	add	a7,a3,a5
    7bcc:	00178793          	addi	a5,a5,1
    7bd0:	00688023          	sb	t1,0(a7)
    7bd4:	ff0796e3          	bne	a5,a6,7bc0 <fatfs_sfn_create_entry+0x8>
    7bd8:	00e03733          	snez	a4,a4
    7bdc:	40e00733          	neg	a4,a4
    7be0:	02000793          	li	a5,32
    7be4:	ff077713          	andi	a4,a4,-16
    7be8:	00f70733          	add	a4,a4,a5
    7bec:	00f68823          	sb	a5,16(a3)
    7bf0:	00f68923          	sb	a5,18(a3)
    7bf4:	00f68c23          	sb	a5,24(a3)
    7bf8:	01065793          	srli	a5,a2,0x10
    7bfc:	00f68a23          	sb	a5,20(a3)
    7c00:	01865793          	srli	a5,a2,0x18
    7c04:	00f68aa3          	sb	a5,21(a3)
    7c08:	0085d793          	srli	a5,a1,0x8
    7c0c:	00c68d23          	sb	a2,26(a3)
    7c10:	00b68e23          	sb	a1,28(a3)
    7c14:	00865613          	srli	a2,a2,0x8
    7c18:	00f68ea3          	sb	a5,29(a3)
    7c1c:	0105d793          	srli	a5,a1,0x10
    7c20:	0185d593          	srli	a1,a1,0x18
    7c24:	000686a3          	sb	zero,13(a3)
    7c28:	00068723          	sb	zero,14(a3)
    7c2c:	000687a3          	sb	zero,15(a3)
    7c30:	000688a3          	sb	zero,17(a3)
    7c34:	000689a3          	sb	zero,19(a3)
    7c38:	00068b23          	sb	zero,22(a3)
    7c3c:	00068ba3          	sb	zero,23(a3)
    7c40:	00068ca3          	sb	zero,25(a3)
    7c44:	00e685a3          	sb	a4,11(a3)
    7c48:	00068623          	sb	zero,12(a3)
    7c4c:	00c68da3          	sb	a2,27(a3)
    7c50:	00f68f23          	sb	a5,30(a3)
    7c54:	00b68fa3          	sb	a1,31(a3)
    7c58:	00008067          	ret

00007c5c <fatfs_lfn_create_sfn>:
    7c5c:	fd010113          	addi	sp,sp,-48
    7c60:	02912223          	sw	s1,36(sp)
    7c64:	00050493          	mv	s1,a0
    7c68:	00058513          	mv	a0,a1
    7c6c:	02812423          	sw	s0,40(sp)
    7c70:	01312e23          	sw	s3,28(sp)
    7c74:	00058413          	mv	s0,a1
    7c78:	02112623          	sw	ra,44(sp)
    7c7c:	03212023          	sw	s2,32(sp)
    7c80:	fffff097          	auipc	ra,0xfffff
    7c84:	fbc080e7          	jalr	-68(ra) # 6c3c <strlen>
    7c88:	00044783          	lbu	a5,0(s0)
    7c8c:	02e00993          	li	s3,46
    7c90:	15378063          	beq	a5,s3,7dd0 <fatfs_lfn_create_sfn+0x174>
    7c94:	00b00613          	li	a2,11
    7c98:	02000593          	li	a1,32
    7c9c:	00050913          	mv	s2,a0
    7ca0:	00048513          	mv	a0,s1
    7ca4:	fffff097          	auipc	ra,0xfffff
    7ca8:	f58080e7          	jalr	-168(ra) # 6bfc <memset>
    7cac:	00300613          	li	a2,3
    7cb0:	02000593          	li	a1,32
    7cb4:	00c10513          	addi	a0,sp,12
    7cb8:	fffff097          	auipc	ra,0xfffff
    7cbc:	f44080e7          	jalr	-188(ra) # 6bfc <memset>
    7cc0:	fff00793          	li	a5,-1
    7cc4:	00000713          	li	a4,0
    7cc8:	0d274263          	blt	a4,s2,7d8c <fatfs_lfn_create_sfn+0x130>
    7ccc:	fff00713          	li	a4,-1
    7cd0:	0ee78863          	beq	a5,a4,7dc0 <fatfs_lfn_create_sfn+0x164>
    7cd4:	00178713          	addi	a4,a5,1
    7cd8:	00c10693          	addi	a3,sp,12
    7cdc:	00478613          	addi	a2,a5,4
    7ce0:	0ce61263          	bne	a2,a4,7da4 <fatfs_lfn_create_sfn+0x148>
    7ce4:	00000613          	li	a2,0
    7ce8:	00000693          	li	a3,0
    7cec:	01900813          	li	a6,25
    7cf0:	00800893          	li	a7,8
    7cf4:	02f6de63          	bge	a3,a5,7d30 <fatfs_lfn_create_sfn+0xd4>
    7cf8:	00d40733          	add	a4,s0,a3
    7cfc:	00074703          	lbu	a4,0(a4)
    7d00:	fe070513          	addi	a0,a4,-32
    7d04:	0c050263          	beqz	a0,7dc8 <fatfs_lfn_create_sfn+0x16c>
    7d08:	fd270593          	addi	a1,a4,-46
    7d0c:	0a058e63          	beqz	a1,7dc8 <fatfs_lfn_create_sfn+0x16c>
    7d10:	f9f70593          	addi	a1,a4,-97
    7d14:	0ff5f593          	zext.b	a1,a1
    7d18:	00c48333          	add	t1,s1,a2
    7d1c:	00160613          	addi	a2,a2,1
    7d20:	00b86463          	bltu	a6,a1,7d28 <fatfs_lfn_create_sfn+0xcc>
    7d24:	0ff57713          	zext.b	a4,a0
    7d28:	00e30023          	sb	a4,0(t1)
    7d2c:	09161e63          	bne	a2,a7,7dc8 <fatfs_lfn_create_sfn+0x16c>
    7d30:	00c10793          	addi	a5,sp,12
    7d34:	00800693          	li	a3,8
    7d38:	01900513          	li	a0,25
    7d3c:	00b00593          	li	a1,11
    7d40:	0007c703          	lbu	a4,0(a5)
    7d44:	f9f70613          	addi	a2,a4,-97
    7d48:	0ff67613          	zext.b	a2,a2
    7d4c:	00c56663          	bltu	a0,a2,7d58 <fatfs_lfn_create_sfn+0xfc>
    7d50:	fe070713          	addi	a4,a4,-32
    7d54:	0ff77713          	zext.b	a4,a4
    7d58:	00d48633          	add	a2,s1,a3
    7d5c:	00e60023          	sb	a4,0(a2)
    7d60:	00168693          	addi	a3,a3,1
    7d64:	00178793          	addi	a5,a5,1
    7d68:	fcb69ce3          	bne	a3,a1,7d40 <fatfs_lfn_create_sfn+0xe4>
    7d6c:	00100513          	li	a0,1
    7d70:	02c12083          	lw	ra,44(sp)
    7d74:	02812403          	lw	s0,40(sp)
    7d78:	02412483          	lw	s1,36(sp)
    7d7c:	02012903          	lw	s2,32(sp)
    7d80:	01c12983          	lw	s3,28(sp)
    7d84:	03010113          	addi	sp,sp,48
    7d88:	00008067          	ret
    7d8c:	00e406b3          	add	a3,s0,a4
    7d90:	0006c683          	lbu	a3,0(a3)
    7d94:	01369463          	bne	a3,s3,7d9c <fatfs_lfn_create_sfn+0x140>
    7d98:	00070793          	mv	a5,a4
    7d9c:	00170713          	addi	a4,a4,1
    7da0:	f29ff06f          	j	7cc8 <fatfs_lfn_create_sfn+0x6c>
    7da4:	01275863          	bge	a4,s2,7db4 <fatfs_lfn_create_sfn+0x158>
    7da8:	00e405b3          	add	a1,s0,a4
    7dac:	0005c583          	lbu	a1,0(a1)
    7db0:	00b68023          	sb	a1,0(a3)
    7db4:	00170713          	addi	a4,a4,1
    7db8:	00168693          	addi	a3,a3,1
    7dbc:	f25ff06f          	j	7ce0 <fatfs_lfn_create_sfn+0x84>
    7dc0:	00090793          	mv	a5,s2
    7dc4:	f21ff06f          	j	7ce4 <fatfs_lfn_create_sfn+0x88>
    7dc8:	00168693          	addi	a3,a3,1
    7dcc:	f29ff06f          	j	7cf4 <fatfs_lfn_create_sfn+0x98>
    7dd0:	00000513          	li	a0,0
    7dd4:	f9dff06f          	j	7d70 <fatfs_lfn_create_sfn+0x114>

00007dd8 <fatfs_lfn_generate_tail>:
    7dd8:	000187b7          	lui	a5,0x18
    7ddc:	69f78793          	addi	a5,a5,1695 # 1869f <__stacktop+0x869f>
    7de0:	16c7e463          	bltu	a5,a2,7f48 <fatfs_lfn_generate_tail+0x170>
    7de4:	fa010113          	addi	sp,sp,-96
    7de8:	04812c23          	sw	s0,88(sp)
    7dec:	04912a23          	sw	s1,84(sp)
    7df0:	03712e23          	sw	s7,60(sp)
    7df4:	00060413          	mv	s0,a2
    7df8:	00058b93          	mv	s7,a1
    7dfc:	00c00613          	li	a2,12
    7e00:	00000593          	li	a1,0
    7e04:	00050493          	mv	s1,a0
    7e08:	00410513          	addi	a0,sp,4
    7e0c:	04112e23          	sw	ra,92(sp)
    7e10:	05312623          	sw	s3,76(sp)
    7e14:	05412423          	sw	s4,72(sp)
    7e18:	05612023          	sw	s6,64(sp)
    7e1c:	05212823          	sw	s2,80(sp)
    7e20:	05512223          	sw	s5,68(sp)
    7e24:	fffff097          	auipc	ra,0xfffff
    7e28:	dd8080e7          	jalr	-552(ra) # 6bfc <memset>
    7e2c:	0000b5b7          	lui	a1,0xb
    7e30:	07e00793          	li	a5,126
    7e34:	01100613          	li	a2,17
    7e38:	c8458593          	addi	a1,a1,-892 # ac84 <LEDS+0x548>
    7e3c:	01c10513          	addi	a0,sp,28
    7e40:	01010993          	addi	s3,sp,16
    7e44:	00f10223          	sb	a5,4(sp)
    7e48:	00098a13          	mv	s4,s3
    7e4c:	fffff097          	auipc	ra,0xfffff
    7e50:	dcc080e7          	jalr	-564(ra) # 6c18 <memcpy>
    7e54:	00900b13          	li	s6,9
    7e58:	00a00593          	li	a1,10
    7e5c:	00040513          	mv	a0,s0
    7e60:	fffff097          	auipc	ra,0xfffff
    7e64:	d38080e7          	jalr	-712(ra) # 6b98 <__umodsi3>
    7e68:	03050793          	addi	a5,a0,48
    7e6c:	00278533          	add	a0,a5,sp
    7e70:	fec54783          	lbu	a5,-20(a0)
    7e74:	00098913          	mv	s2,s3
    7e78:	00040513          	mv	a0,s0
    7e7c:	00a00593          	li	a1,10
    7e80:	00f98023          	sb	a5,0(s3)
    7e84:	00040a93          	mv	s5,s0
    7e88:	fffff097          	auipc	ra,0xfffff
    7e8c:	cc8080e7          	jalr	-824(ra) # 6b50 <__udivsi3>
    7e90:	00198993          	addi	s3,s3,1
    7e94:	00050413          	mv	s0,a0
    7e98:	fd5b60e3          	bltu	s6,s5,7e58 <fatfs_lfn_generate_tail+0x80>
    7e9c:	00098023          	sb	zero,0(s3)
    7ea0:	00410713          	addi	a4,sp,4
    7ea4:	00090793          	mv	a5,s2
    7ea8:	0947f663          	bgeu	a5,s4,7f34 <fatfs_lfn_generate_tail+0x15c>
    7eac:	00f10713          	addi	a4,sp,15
    7eb0:	00000793          	li	a5,0
    7eb4:	00e96663          	bltu	s2,a4,7ec0 <fatfs_lfn_generate_tail+0xe8>
    7eb8:	41490933          	sub	s2,s2,s4
    7ebc:	00190793          	addi	a5,s2,1
    7ec0:	03078793          	addi	a5,a5,48
    7ec4:	002787b3          	add	a5,a5,sp
    7ec8:	000b8593          	mv	a1,s7
    7ecc:	fc078aa3          	sb	zero,-43(a5)
    7ed0:	00b00613          	li	a2,11
    7ed4:	00048513          	mv	a0,s1
    7ed8:	fffff097          	auipc	ra,0xfffff
    7edc:	d40080e7          	jalr	-704(ra) # 6c18 <memcpy>
    7ee0:	00410513          	addi	a0,sp,4
    7ee4:	fffff097          	auipc	ra,0xfffff
    7ee8:	d58080e7          	jalr	-680(ra) # 6c3c <strlen>
    7eec:	40a484b3          	sub	s1,s1,a0
    7ef0:	00050613          	mv	a2,a0
    7ef4:	00410593          	addi	a1,sp,4
    7ef8:	00848513          	addi	a0,s1,8
    7efc:	fffff097          	auipc	ra,0xfffff
    7f00:	d1c080e7          	jalr	-740(ra) # 6c18 <memcpy>
    7f04:	05c12083          	lw	ra,92(sp)
    7f08:	05812403          	lw	s0,88(sp)
    7f0c:	05412483          	lw	s1,84(sp)
    7f10:	05012903          	lw	s2,80(sp)
    7f14:	04c12983          	lw	s3,76(sp)
    7f18:	04812a03          	lw	s4,72(sp)
    7f1c:	04412a83          	lw	s5,68(sp)
    7f20:	04012b03          	lw	s6,64(sp)
    7f24:	03c12b83          	lw	s7,60(sp)
    7f28:	00100513          	li	a0,1
    7f2c:	06010113          	addi	sp,sp,96
    7f30:	00008067          	ret
    7f34:	0007c683          	lbu	a3,0(a5)
    7f38:	00170713          	addi	a4,a4,1
    7f3c:	fff78793          	addi	a5,a5,-1
    7f40:	00d70023          	sb	a3,0(a4)
    7f44:	f65ff06f          	j	7ea8 <fatfs_lfn_generate_tail+0xd0>
    7f48:	00000513          	li	a0,0
    7f4c:	00008067          	ret

00007f50 <fatfs_total_path_levels>:
    7f50:	fff00793          	li	a5,-1
    7f54:	06050263          	beqz	a0,7fb8 <fatfs_total_path_levels+0x68>
    7f58:	00054703          	lbu	a4,0(a0)
    7f5c:	02f00793          	li	a5,47
    7f60:	00f71863          	bne	a4,a5,7f70 <fatfs_total_path_levels+0x20>
    7f64:	00150513          	addi	a0,a0,1
    7f68:	00000793          	li	a5,0
    7f6c:	0400006f          	j	7fac <fatfs_total_path_levels+0x5c>
    7f70:	00154703          	lbu	a4,1(a0)
    7f74:	03a00793          	li	a5,58
    7f78:	00f70a63          	beq	a4,a5,7f8c <fatfs_total_path_levels+0x3c>
    7f7c:	00254683          	lbu	a3,2(a0)
    7f80:	05c00713          	li	a4,92
    7f84:	fff00793          	li	a5,-1
    7f88:	02e69863          	bne	a3,a4,7fb8 <fatfs_total_path_levels+0x68>
    7f8c:	00350513          	addi	a0,a0,3
    7f90:	05c00713          	li	a4,92
    7f94:	fd5ff06f          	j	7f68 <fatfs_total_path_levels+0x18>
    7f98:	00150513          	addi	a0,a0,1
    7f9c:	00e68663          	beq	a3,a4,7fa8 <fatfs_total_path_levels+0x58>
    7fa0:	00054683          	lbu	a3,0(a0)
    7fa4:	fe069ae3          	bnez	a3,7f98 <fatfs_total_path_levels+0x48>
    7fa8:	00178793          	addi	a5,a5,1
    7fac:	00054683          	lbu	a3,0(a0)
    7fb0:	fe0698e3          	bnez	a3,7fa0 <fatfs_total_path_levels+0x50>
    7fb4:	fff78793          	addi	a5,a5,-1
    7fb8:	00078513          	mv	a0,a5
    7fbc:	00008067          	ret

00007fc0 <fatfs_get_substring>:
    7fc0:	0cd05e63          	blez	a3,809c <fatfs_get_substring+0xdc>
    7fc4:	0c050c63          	beqz	a0,809c <fatfs_get_substring+0xdc>
    7fc8:	fe010113          	addi	sp,sp,-32
    7fcc:	00812c23          	sw	s0,24(sp)
    7fd0:	00112e23          	sw	ra,28(sp)
    7fd4:	00912a23          	sw	s1,20(sp)
    7fd8:	00054483          	lbu	s1,0(a0)
    7fdc:	02f00793          	li	a5,47
    7fe0:	00150413          	addi	s0,a0,1
    7fe4:	02f48463          	beq	s1,a5,800c <fatfs_get_substring+0x4c>
    7fe8:	00154703          	lbu	a4,1(a0)
    7fec:	03a00793          	li	a5,58
    7ff0:	00f70a63          	beq	a4,a5,8004 <fatfs_get_substring+0x44>
    7ff4:	00254803          	lbu	a6,2(a0)
    7ff8:	05c00713          	li	a4,92
    7ffc:	fff00793          	li	a5,-1
    8000:	04e81c63          	bne	a6,a4,8058 <fatfs_get_substring+0x98>
    8004:	00350413          	addi	s0,a0,3
    8008:	05c00493          	li	s1,92
    800c:	00040513          	mv	a0,s0
    8010:	00d12623          	sw	a3,12(sp)
    8014:	00c12423          	sw	a2,8(sp)
    8018:	00b12223          	sw	a1,4(sp)
    801c:	fffff097          	auipc	ra,0xfffff
    8020:	c20080e7          	jalr	-992(ra) # 6c3c <strlen>
    8024:	00c12683          	lw	a3,12(sp)
    8028:	00412583          	lw	a1,4(sp)
    802c:	00812603          	lw	a2,8(sp)
    8030:	00000713          	li	a4,0
    8034:	00000813          	li	a6,0
    8038:	00000793          	li	a5,0
    803c:	fff68693          	addi	a3,a3,-1
    8040:	00e608b3          	add	a7,a2,a4
    8044:	02a7c663          	blt	a5,a0,8070 <fatfs_get_substring+0xb0>
    8048:	00088023          	sb	zero,0(a7)
    804c:	00064783          	lbu	a5,0(a2)
    8050:	0017b793          	seqz	a5,a5
    8054:	40f007b3          	neg	a5,a5
    8058:	01c12083          	lw	ra,28(sp)
    805c:	01812403          	lw	s0,24(sp)
    8060:	01412483          	lw	s1,20(sp)
    8064:	00078513          	mv	a0,a5
    8068:	02010113          	addi	sp,sp,32
    806c:	00008067          	ret
    8070:	00f40333          	add	t1,s0,a5
    8074:	00034303          	lbu	t1,0(t1)
    8078:	00931863          	bne	t1,s1,8088 <fatfs_get_substring+0xc8>
    807c:	00180813          	addi	a6,a6,1
    8080:	00178793          	addi	a5,a5,1
    8084:	fbdff06f          	j	8040 <fatfs_get_substring+0x80>
    8088:	feb81ce3          	bne	a6,a1,8080 <fatfs_get_substring+0xc0>
    808c:	fed75ae3          	bge	a4,a3,8080 <fatfs_get_substring+0xc0>
    8090:	00170713          	addi	a4,a4,1
    8094:	00688023          	sb	t1,0(a7)
    8098:	fe9ff06f          	j	8080 <fatfs_get_substring+0xc0>
    809c:	fff00793          	li	a5,-1
    80a0:	00078513          	mv	a0,a5
    80a4:	00008067          	ret

000080a8 <fatfs_split_path>:
    80a8:	fd010113          	addi	sp,sp,-48
    80ac:	02912223          	sw	s1,36(sp)
    80b0:	03212023          	sw	s2,32(sp)
    80b4:	01312e23          	sw	s3,28(sp)
    80b8:	01412c23          	sw	s4,24(sp)
    80bc:	02112623          	sw	ra,44(sp)
    80c0:	02812423          	sw	s0,40(sp)
    80c4:	01512a23          	sw	s5,20(sp)
    80c8:	00050993          	mv	s3,a0
    80cc:	00058493          	mv	s1,a1
    80d0:	00060913          	mv	s2,a2
    80d4:	00068a13          	mv	s4,a3
    80d8:	00e12623          	sw	a4,12(sp)
    80dc:	00000097          	auipc	ra,0x0
    80e0:	e74080e7          	jalr	-396(ra) # 7f50 <fatfs_total_path_levels>
    80e4:	fff00793          	li	a5,-1
    80e8:	02f51863          	bne	a0,a5,8118 <fatfs_split_path+0x70>
    80ec:	fff00413          	li	s0,-1
    80f0:	02c12083          	lw	ra,44(sp)
    80f4:	00040513          	mv	a0,s0
    80f8:	02812403          	lw	s0,40(sp)
    80fc:	02412483          	lw	s1,36(sp)
    8100:	02012903          	lw	s2,32(sp)
    8104:	01c12983          	lw	s3,28(sp)
    8108:	01812a03          	lw	s4,24(sp)
    810c:	01412a83          	lw	s5,20(sp)
    8110:	03010113          	addi	sp,sp,48
    8114:	00008067          	ret
    8118:	00c12683          	lw	a3,12(sp)
    811c:	00050593          	mv	a1,a0
    8120:	00a12623          	sw	a0,12(sp)
    8124:	000a0613          	mv	a2,s4
    8128:	00098513          	mv	a0,s3
    812c:	00000097          	auipc	ra,0x0
    8130:	e94080e7          	jalr	-364(ra) # 7fc0 <fatfs_get_substring>
    8134:	00050413          	mv	s0,a0
    8138:	fa051ae3          	bnez	a0,80ec <fatfs_split_path+0x44>
    813c:	00c12583          	lw	a1,12(sp)
    8140:	00059663          	bnez	a1,814c <fatfs_split_path+0xa4>
    8144:	00048023          	sb	zero,0(s1)
    8148:	fa9ff06f          	j	80f0 <fatfs_split_path+0x48>
    814c:	00098513          	mv	a0,s3
    8150:	fffff097          	auipc	ra,0xfffff
    8154:	aec080e7          	jalr	-1300(ra) # 6c3c <strlen>
    8158:	00050a93          	mv	s5,a0
    815c:	000a0513          	mv	a0,s4
    8160:	fffff097          	auipc	ra,0xfffff
    8164:	adc080e7          	jalr	-1316(ra) # 6c3c <strlen>
    8168:	40aa8633          	sub	a2,s5,a0
    816c:	00c95463          	bge	s2,a2,8174 <fatfs_split_path+0xcc>
    8170:	00090613          	mv	a2,s2
    8174:	00048513          	mv	a0,s1
    8178:	00098593          	mv	a1,s3
    817c:	00c12623          	sw	a2,12(sp)
    8180:	fffff097          	auipc	ra,0xfffff
    8184:	a98080e7          	jalr	-1384(ra) # 6c18 <memcpy>
    8188:	00c12603          	lw	a2,12(sp)
    818c:	00c484b3          	add	s1,s1,a2
    8190:	fe048fa3          	sb	zero,-1(s1)
    8194:	f5dff06f          	j	80f0 <fatfs_split_path+0x48>

00008198 <fatfs_compare_names>:
    8198:	fd010113          	addi	sp,sp,-48
    819c:	02112623          	sw	ra,44(sp)
    81a0:	03212023          	sw	s2,32(sp)
    81a4:	01312e23          	sw	s3,28(sp)
    81a8:	01412c23          	sw	s4,24(sp)
    81ac:	01512a23          	sw	s5,20(sp)
    81b0:	00058a13          	mv	s4,a1
    81b4:	02812423          	sw	s0,40(sp)
    81b8:	02912223          	sw	s1,36(sp)
    81bc:	01612823          	sw	s6,16(sp)
    81c0:	01712623          	sw	s7,12(sp)
    81c4:	01812423          	sw	s8,8(sp)
    81c8:	00050a93          	mv	s5,a0
    81cc:	fffff097          	auipc	ra,0xfffff
    81d0:	2bc080e7          	jalr	700(ra) # 7488 <FileString_GetExtension>
    81d4:	00050993          	mv	s3,a0
    81d8:	000a0513          	mv	a0,s4
    81dc:	fffff097          	auipc	ra,0xfffff
    81e0:	2ac080e7          	jalr	684(ra) # 7488 <FileString_GetExtension>
    81e4:	fff00793          	li	a5,-1
    81e8:	00050913          	mv	s2,a0
    81ec:	02f99e63          	bne	s3,a5,8228 <fatfs_compare_names+0x90>
    81f0:	0f350063          	beq	a0,s3,82d0 <fatfs_compare_names+0x138>
    81f4:	00000513          	li	a0,0
    81f8:	02c12083          	lw	ra,44(sp)
    81fc:	02812403          	lw	s0,40(sp)
    8200:	02412483          	lw	s1,36(sp)
    8204:	02012903          	lw	s2,32(sp)
    8208:	01c12983          	lw	s3,28(sp)
    820c:	01812a03          	lw	s4,24(sp)
    8210:	01412a83          	lw	s5,20(sp)
    8214:	01012b03          	lw	s6,16(sp)
    8218:	00c12b83          	lw	s7,12(sp)
    821c:	00812c03          	lw	s8,8(sp)
    8220:	03010113          	addi	sp,sp,48
    8224:	00008067          	ret
    8228:	fcf506e3          	beq	a0,a5,81f4 <fatfs_compare_names+0x5c>
    822c:	00198793          	addi	a5,s3,1
    8230:	00fa8b33          	add	s6,s5,a5
    8234:	00050413          	mv	s0,a0
    8238:	00150793          	addi	a5,a0,1
    823c:	000b0513          	mv	a0,s6
    8240:	00fa0bb3          	add	s7,s4,a5
    8244:	fffff097          	auipc	ra,0xfffff
    8248:	9f8080e7          	jalr	-1544(ra) # 6c3c <strlen>
    824c:	00050c13          	mv	s8,a0
    8250:	000b8513          	mv	a0,s7
    8254:	00098493          	mv	s1,s3
    8258:	fffff097          	auipc	ra,0xfffff
    825c:	9e4080e7          	jalr	-1564(ra) # 6c3c <strlen>
    8260:	f8ac1ae3          	bne	s8,a0,81f4 <fatfs_compare_names+0x5c>
    8264:	000b0513          	mv	a0,s6
    8268:	fffff097          	auipc	ra,0xfffff
    826c:	9d4080e7          	jalr	-1580(ra) # 6c3c <strlen>
    8270:	00050613          	mv	a2,a0
    8274:	000b8593          	mv	a1,s7
    8278:	000b0513          	mv	a0,s6
    827c:	fffff097          	auipc	ra,0xfffff
    8280:	19c080e7          	jalr	412(ra) # 7418 <FileString_StrCmpNoCase>
    8284:	f60518e3          	bnez	a0,81f4 <fatfs_compare_names+0x5c>
    8288:	fff48793          	addi	a5,s1,-1
    828c:	00fa87b3          	add	a5,s5,a5
    8290:	41378733          	sub	a4,a5,s3
    8294:	02000693          	li	a3,32
    8298:	06e79263          	bne	a5,a4,82fc <fatfs_compare_names+0x164>
    829c:	fff40793          	addi	a5,s0,-1
    82a0:	00fa07b3          	add	a5,s4,a5
    82a4:	41278733          	sub	a4,a5,s2
    82a8:	02000693          	li	a3,32
    82ac:	06e79263          	bne	a5,a4,8310 <fatfs_compare_names+0x178>
    82b0:	f53912e3          	bne	s2,s3,81f4 <fatfs_compare_names+0x5c>
    82b4:	00090613          	mv	a2,s2
    82b8:	000a0593          	mv	a1,s4
    82bc:	000a8513          	mv	a0,s5
    82c0:	fffff097          	auipc	ra,0xfffff
    82c4:	158080e7          	jalr	344(ra) # 7418 <FileString_StrCmpNoCase>
    82c8:	00153513          	seqz	a0,a0
    82cc:	f2dff06f          	j	81f8 <fatfs_compare_names+0x60>
    82d0:	000a8513          	mv	a0,s5
    82d4:	fffff097          	auipc	ra,0xfffff
    82d8:	968080e7          	jalr	-1688(ra) # 6c3c <strlen>
    82dc:	00050493          	mv	s1,a0
    82e0:	00050993          	mv	s3,a0
    82e4:	000a0513          	mv	a0,s4
    82e8:	fffff097          	auipc	ra,0xfffff
    82ec:	954080e7          	jalr	-1708(ra) # 6c3c <strlen>
    82f0:	00050413          	mv	s0,a0
    82f4:	00050913          	mv	s2,a0
    82f8:	f91ff06f          	j	8288 <fatfs_compare_names+0xf0>
    82fc:	0007c603          	lbu	a2,0(a5)
    8300:	f8d61ee3          	bne	a2,a3,829c <fatfs_compare_names+0x104>
    8304:	415789b3          	sub	s3,a5,s5
    8308:	fff78793          	addi	a5,a5,-1
    830c:	f8dff06f          	j	8298 <fatfs_compare_names+0x100>
    8310:	0007c603          	lbu	a2,0(a5)
    8314:	f8d61ee3          	bne	a2,a3,82b0 <fatfs_compare_names+0x118>
    8318:	41478933          	sub	s2,a5,s4
    831c:	fff78793          	addi	a5,a5,-1
    8320:	f8dff06f          	j	82ac <fatfs_compare_names+0x114>

00008324 <_check_file_open>:
    8324:	fe010113          	addi	sp,sp,-32
    8328:	0000b7b7          	lui	a5,0xb
    832c:	00812c23          	sw	s0,24(sp)
    8330:	0087a403          	lw	s0,8(a5) # b008 <_open_file_list>
    8334:	00912a23          	sw	s1,20(sp)
    8338:	00112e23          	sw	ra,28(sp)
    833c:	01212823          	sw	s2,16(sp)
    8340:	01312623          	sw	s3,12(sp)
    8344:	00050493          	mv	s1,a0
    8348:	00041663          	bnez	s0,8354 <_check_file_open+0x30>
    834c:	00000513          	li	a0,0
    8350:	03c0006f          	j	838c <_check_file_open+0x68>
    8354:	bc440793          	addi	a5,s0,-1084
    8358:	00f49663          	bne	s1,a5,8364 <_check_file_open+0x40>
    835c:	00442403          	lw	s0,4(s0)
    8360:	fe9ff06f          	j	8348 <_check_file_open+0x24>
    8364:	01448593          	addi	a1,s1,20
    8368:	bd840513          	addi	a0,s0,-1064
    836c:	00000097          	auipc	ra,0x0
    8370:	e2c080e7          	jalr	-468(ra) # 8198 <fatfs_compare_names>
    8374:	fe0504e3          	beqz	a0,835c <_check_file_open+0x38>
    8378:	11848593          	addi	a1,s1,280
    837c:	cdc40513          	addi	a0,s0,-804
    8380:	00000097          	auipc	ra,0x0
    8384:	e18080e7          	jalr	-488(ra) # 8198 <fatfs_compare_names>
    8388:	fc050ae3          	beqz	a0,835c <_check_file_open+0x38>
    838c:	01c12083          	lw	ra,28(sp)
    8390:	01812403          	lw	s0,24(sp)
    8394:	01412483          	lw	s1,20(sp)
    8398:	01012903          	lw	s2,16(sp)
    839c:	00c12983          	lw	s3,12(sp)
    83a0:	02010113          	addi	sp,sp,32
    83a4:	00008067          	ret

000083a8 <fatfs_get_sfn_display_name>:
    83a8:	00000713          	li	a4,0
    83ac:	02000613          	li	a2,32
    83b0:	01900813          	li	a6,25
    83b4:	0005c783          	lbu	a5,0(a1)
    83b8:	00078663          	beqz	a5,83c4 <fatfs_get_sfn_display_name+0x1c>
    83bc:	ff470693          	addi	a3,a4,-12
    83c0:	00069863          	bnez	a3,83d0 <fatfs_get_sfn_display_name+0x28>
    83c4:	00050023          	sb	zero,0(a0)
    83c8:	00100513          	li	a0,1
    83cc:	00008067          	ret
    83d0:	00158593          	addi	a1,a1,1
    83d4:	fec780e3          	beq	a5,a2,83b4 <fatfs_get_sfn_display_name+0xc>
    83d8:	fbf78693          	addi	a3,a5,-65
    83dc:	0ff6f693          	zext.b	a3,a3
    83e0:	00d86663          	bltu	a6,a3,83ec <fatfs_get_sfn_display_name+0x44>
    83e4:	02078793          	addi	a5,a5,32
    83e8:	0ff7f793          	zext.b	a5,a5
    83ec:	00f50023          	sb	a5,0(a0)
    83f0:	00170713          	addi	a4,a4,1
    83f4:	00150513          	addi	a0,a0,1
    83f8:	fbdff06f          	j	83b4 <fatfs_get_sfn_display_name+0xc>

000083fc <fatfs_fat_init>:
    83fc:	ff010113          	addi	sp,sp,-16
    8400:	00812423          	sw	s0,8(sp)
    8404:	00912223          	sw	s1,4(sp)
    8408:	00112623          	sw	ra,12(sp)
    840c:	fff00793          	li	a5,-1
    8410:	25850493          	addi	s1,a0,600
    8414:	00050413          	mv	s0,a0
    8418:	44f52c23          	sw	a5,1112(a0)
    841c:	24052a23          	sw	zero,596(a0)
    8420:	44052e23          	sw	zero,1116(a0)
    8424:	20000613          	li	a2,512
    8428:	00048513          	mv	a0,s1
    842c:	00000593          	li	a1,0
    8430:	ffffe097          	auipc	ra,0xffffe
    8434:	7cc080e7          	jalr	1996(ra) # 6bfc <memset>
    8438:	25442783          	lw	a5,596(s0)
    843c:	00c12083          	lw	ra,12(sp)
    8440:	24942a23          	sw	s1,596(s0)
    8444:	46042023          	sw	zero,1120(s0)
    8448:	46f42223          	sw	a5,1124(s0)
    844c:	00812403          	lw	s0,8(sp)
    8450:	00412483          	lw	s1,4(sp)
    8454:	01010113          	addi	sp,sp,16
    8458:	00008067          	ret

0000845c <fatfs_init>:
    845c:	fd010113          	addi	sp,sp,-48
    8460:	02812423          	sw	s0,40(sp)
    8464:	02112623          	sw	ra,44(sp)
    8468:	02912223          	sw	s1,36(sp)
    846c:	03212023          	sw	s2,32(sp)
    8470:	01312e23          	sw	s3,28(sp)
    8474:	fff00793          	li	a5,-1
    8478:	24f52223          	sw	a5,580(a0)
    847c:	24052423          	sw	zero,584(a0)
    8480:	02052223          	sw	zero,36(a0)
    8484:	00050413          	mv	s0,a0
    8488:	00000097          	auipc	ra,0x0
    848c:	f74080e7          	jalr	-140(ra) # 83fc <fatfs_fat_init>
    8490:	03442783          	lw	a5,52(s0)
    8494:	02079463          	bnez	a5,84bc <fatfs_init+0x60>
    8498:	fff00713          	li	a4,-1
    849c:	02c12083          	lw	ra,44(sp)
    84a0:	02812403          	lw	s0,40(sp)
    84a4:	02412483          	lw	s1,36(sp)
    84a8:	02012903          	lw	s2,32(sp)
    84ac:	01c12983          	lw	s3,28(sp)
    84b0:	00070513          	mv	a0,a4
    84b4:	03010113          	addi	sp,sp,48
    84b8:	00008067          	ret
    84bc:	04440593          	addi	a1,s0,68
    84c0:	00100613          	li	a2,1
    84c4:	00000513          	li	a0,0
    84c8:	00b12623          	sw	a1,12(sp)
    84cc:	000780e7          	jalr	a5
    84d0:	fc0504e3          	beqz	a0,8498 <fatfs_init+0x3c>
    84d4:	24244703          	lbu	a4,578(s0)
    84d8:	05500793          	li	a5,85
    84dc:	00c12583          	lw	a1,12(sp)
    84e0:	00f70663          	beq	a4,a5,84ec <fatfs_init+0x90>
    84e4:	ffd00713          	li	a4,-3
    84e8:	fb5ff06f          	j	849c <fatfs_init+0x40>
    84ec:	24344703          	lbu	a4,579(s0)
    84f0:	0aa00793          	li	a5,170
    84f4:	fef718e3          	bne	a4,a5,84e4 <fatfs_init+0x88>
    84f8:	20644783          	lbu	a5,518(s0)
    84fc:	00600713          	li	a4,6
    8500:	02f76463          	bltu	a4,a5,8528 <fatfs_init+0xcc>
    8504:	00400713          	li	a4,4
    8508:	00f76663          	bltu	a4,a5,8514 <fatfs_init+0xb8>
    850c:	00000513          	li	a0,0
    8510:	02078663          	beqz	a5,853c <fatfs_init+0xe0>
    8514:	20c45503          	lhu	a0,524(s0)
    8518:	20a45783          	lhu	a5,522(s0)
    851c:	01051513          	slli	a0,a0,0x10
    8520:	00f56533          	or	a0,a0,a5
    8524:	0180006f          	j	853c <fatfs_init+0xe0>
    8528:	00c00713          	li	a4,12
    852c:	12f76663          	bltu	a4,a5,8658 <fatfs_init+0x1fc>
    8530:	00a00713          	li	a4,10
    8534:	00000513          	li	a0,0
    8538:	fcf76ee3          	bltu	a4,a5,8514 <fatfs_init+0xb8>
    853c:	03442783          	lw	a5,52(s0)
    8540:	00a42e23          	sw	a0,28(s0)
    8544:	00100613          	li	a2,1
    8548:	000780e7          	jalr	a5
    854c:	f40506e3          	beqz	a0,8498 <fatfs_init+0x3c>
    8550:	05044783          	lbu	a5,80(s0)
    8554:	04f44703          	lbu	a4,79(s0)
    8558:	20000693          	li	a3,512
    855c:	00879793          	slli	a5,a5,0x8
    8560:	00e7e7b3          	or	a5,a5,a4
    8564:	ffe00713          	li	a4,-2
    8568:	f2d79ae3          	bne	a5,a3,849c <fatfs_init+0x40>
    856c:	05644483          	lbu	s1,86(s0)
    8570:	05544783          	lbu	a5,85(s0)
    8574:	05144983          	lbu	s3,81(s0)
    8578:	00849493          	slli	s1,s1,0x8
    857c:	05a45583          	lhu	a1,90(s0)
    8580:	00f4e4b3          	or	s1,s1,a5
    8584:	01340023          	sb	s3,0(s0)
    8588:	02941423          	sh	s1,40(s0)
    858c:	05245903          	lhu	s2,82(s0)
    8590:	05444503          	lbu	a0,84(s0)
    8594:	00059463          	bnez	a1,859c <fatfs_init+0x140>
    8598:	06842583          	lw	a1,104(s0)
    859c:	07042783          	lw	a5,112(s0)
    85a0:	02b42023          	sw	a1,32(s0)
    85a4:	00549493          	slli	s1,s1,0x5
    85a8:	00f42423          	sw	a5,8(s0)
    85ac:	07445783          	lhu	a5,116(s0)
    85b0:	1ff48493          	addi	s1,s1,511
    85b4:	4094d493          	srai	s1,s1,0x9
    85b8:	00f41c23          	sh	a5,24(s0)
    85bc:	fffff097          	auipc	ra,0xfffff
    85c0:	dc4080e7          	jalr	-572(ra) # 7380 <__mulsi3>
    85c4:	00a907b3          	add	a5,s2,a0
    85c8:	00f42623          	sw	a5,12(s0)
    85cc:	01c42783          	lw	a5,28(s0)
    85d0:	24245703          	lhu	a4,578(s0)
    85d4:	00942823          	sw	s1,16(s0)
    85d8:	00f907b3          	add	a5,s2,a5
    85dc:	00f42a23          	sw	a5,20(s0)
    85e0:	00f507b3          	add	a5,a0,a5
    85e4:	00f42223          	sw	a5,4(s0)
    85e8:	0000b7b7          	lui	a5,0xb
    85ec:	a5578793          	addi	a5,a5,-1451 # aa55 <LEDS+0x319>
    85f0:	eef71ae3          	bne	a4,a5,84e4 <fatfs_init+0x88>
    85f4:	05844783          	lbu	a5,88(s0)
    85f8:	05744703          	lbu	a4,87(s0)
    85fc:	00879793          	slli	a5,a5,0x8
    8600:	00e7e7b3          	or	a5,a5,a4
    8604:	00079463          	bnez	a5,860c <fatfs_init+0x1b0>
    8608:	06442783          	lw	a5,100(s0)
    860c:	ffb00713          	li	a4,-5
    8610:	e80986e3          	beqz	s3,849c <fatfs_init+0x40>
    8614:	00990933          	add	s2,s2,s1
    8618:	00a90533          	add	a0,s2,a0
    861c:	40a78533          	sub	a0,a5,a0
    8620:	00098593          	mv	a1,s3
    8624:	ffffe097          	auipc	ra,0xffffe
    8628:	52c080e7          	jalr	1324(ra) # 6b50 <__udivsi3>
    862c:	000017b7          	lui	a5,0x1
    8630:	ff478793          	addi	a5,a5,-12 # ff4 <gfx_bar+0x20>
    8634:	ffb00713          	li	a4,-5
    8638:	e6a7f2e3          	bgeu	a5,a0,849c <fatfs_init+0x40>
    863c:	000107b7          	lui	a5,0x10
    8640:	ff478793          	addi	a5,a5,-12 # fff4 <_files+0x3ec8>
    8644:	02a7e663          	bltu	a5,a0,8670 <fatfs_init+0x214>
    8648:	00042423          	sw	zero,8(s0)
    864c:	02042823          	sw	zero,48(s0)
    8650:	00000713          	li	a4,0
    8654:	e49ff06f          	j	849c <fatfs_init+0x40>
    8658:	ff278793          	addi	a5,a5,-14
    865c:	0ff7f793          	zext.b	a5,a5
    8660:	00100713          	li	a4,1
    8664:	00000513          	li	a0,0
    8668:	eaf776e3          	bgeu	a4,a5,8514 <fatfs_init+0xb8>
    866c:	ed1ff06f          	j	853c <fatfs_init+0xe0>
    8670:	00100793          	li	a5,1
    8674:	02f42823          	sw	a5,48(s0)
    8678:	fd9ff06f          	j	8650 <fatfs_init+0x1f4>

0000867c <fl_attach_media>:
    867c:	0000b7b7          	lui	a5,0xb
    8680:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    8684:	fe010113          	addi	sp,sp,-32
    8688:	00812c23          	sw	s0,24(sp)
    868c:	00112e23          	sw	ra,28(sp)
    8690:	00050413          	mv	s0,a0
    8694:	00079a63          	bnez	a5,86a8 <fl_attach_media+0x2c>
    8698:	00b12623          	sw	a1,12(sp)
    869c:	fffff097          	auipc	ra,0xfffff
    86a0:	178080e7          	jalr	376(ra) # 7814 <fl_init>
    86a4:	00c12583          	lw	a1,12(sp)
    86a8:	0000c7b7          	lui	a5,0xc
    86ac:	cc478513          	addi	a0,a5,-828 # bcc4 <_fs>
    86b0:	02b52c23          	sw	a1,56(a0)
    86b4:	02852a23          	sw	s0,52(a0)
    86b8:	00000097          	auipc	ra,0x0
    86bc:	da4080e7          	jalr	-604(ra) # 845c <fatfs_init>
    86c0:	00050593          	mv	a1,a0
    86c4:	02050863          	beqz	a0,86f4 <fl_attach_media+0x78>
    86c8:	00a12623          	sw	a0,12(sp)
    86cc:	0000b537          	lui	a0,0xb
    86d0:	c9850513          	addi	a0,a0,-872 # ac98 <LEDS+0x55c>
    86d4:	fffff097          	auipc	ra,0xfffff
    86d8:	b38080e7          	jalr	-1224(ra) # 720c <printf>
    86dc:	00c12583          	lw	a1,12(sp)
    86e0:	01c12083          	lw	ra,28(sp)
    86e4:	01812403          	lw	s0,24(sp)
    86e8:	00058513          	mv	a0,a1
    86ec:	02010113          	addi	sp,sp,32
    86f0:	00008067          	ret
    86f4:	0000b7b7          	lui	a5,0xb
    86f8:	00100713          	li	a4,1
    86fc:	00e7a823          	sw	a4,16(a5) # b010 <_filelib_valid>
    8700:	fe1ff06f          	j	86e0 <fl_attach_media+0x64>

00008704 <fatfs_fat_purge>:
    8704:	25452583          	lw	a1,596(a0)
    8708:	fe010113          	addi	sp,sp,-32
    870c:	00812c23          	sw	s0,24(sp)
    8710:	00112e23          	sw	ra,28(sp)
    8714:	00050413          	mv	s0,a0
    8718:	00059663          	bnez	a1,8724 <fatfs_fat_purge+0x20>
    871c:	00100513          	li	a0,1
    8720:	02c0006f          	j	874c <fatfs_fat_purge+0x48>
    8724:	2045a783          	lw	a5,516(a1)
    8728:	00079663          	bnez	a5,8734 <fatfs_fat_purge+0x30>
    872c:	20c5a583          	lw	a1,524(a1)
    8730:	fe9ff06f          	j	8718 <fatfs_fat_purge+0x14>
    8734:	00040513          	mv	a0,s0
    8738:	00b12623          	sw	a1,12(sp)
    873c:	fffff097          	auipc	ra,0xfffff
    8740:	d78080e7          	jalr	-648(ra) # 74b4 <fatfs_fat_writeback>
    8744:	00c12583          	lw	a1,12(sp)
    8748:	fe0512e3          	bnez	a0,872c <fatfs_fat_purge+0x28>
    874c:	01c12083          	lw	ra,28(sp)
    8750:	01812403          	lw	s0,24(sp)
    8754:	02010113          	addi	sp,sp,32
    8758:	00008067          	ret

0000875c <fatfs_find_next_cluster>:
    875c:	ff010113          	addi	sp,sp,-16
    8760:	00812423          	sw	s0,8(sp)
    8764:	01212023          	sw	s2,0(sp)
    8768:	00112623          	sw	ra,12(sp)
    876c:	00912223          	sw	s1,4(sp)
    8770:	00050913          	mv	s2,a0
    8774:	00200413          	li	s0,2
    8778:	00058463          	beqz	a1,8780 <fatfs_find_next_cluster+0x24>
    877c:	00058413          	mv	s0,a1
    8780:	03092783          	lw	a5,48(s2)
    8784:	00745493          	srli	s1,s0,0x7
    8788:	00079463          	bnez	a5,8790 <fatfs_find_next_cluster+0x34>
    878c:	00845493          	srli	s1,s0,0x8
    8790:	01492583          	lw	a1,20(s2)
    8794:	00090513          	mv	a0,s2
    8798:	00b485b3          	add	a1,s1,a1
    879c:	fffff097          	auipc	ra,0xfffff
    87a0:	d9c080e7          	jalr	-612(ra) # 7538 <fatfs_fat_read_sector>
    87a4:	00050793          	mv	a5,a0
    87a8:	fff00513          	li	a0,-1
    87ac:	04078863          	beqz	a5,87fc <fatfs_find_next_cluster+0xa0>
    87b0:	03092703          	lw	a4,48(s2)
    87b4:	2087a783          	lw	a5,520(a5)
    87b8:	04071e63          	bnez	a4,8814 <fatfs_find_next_cluster+0xb8>
    87bc:	00849493          	slli	s1,s1,0x8
    87c0:	40940433          	sub	s0,s0,s1
    87c4:	00141413          	slli	s0,s0,0x1
    87c8:	01041413          	slli	s0,s0,0x10
    87cc:	01045413          	srli	s0,s0,0x10
    87d0:	008787b3          	add	a5,a5,s0
    87d4:	0017c503          	lbu	a0,1(a5)
    87d8:	0007c783          	lbu	a5,0(a5)
    87dc:	00851513          	slli	a0,a0,0x8
    87e0:	00f50533          	add	a0,a0,a5
    87e4:	ffff07b7          	lui	a5,0xffff0
    87e8:	00878793          	addi	a5,a5,8 # ffff0008 <__stacktop+0xfffe0008>
    87ec:	00f507b3          	add	a5,a0,a5
    87f0:	00700713          	li	a4,7
    87f4:	00f76463          	bltu	a4,a5,87fc <fatfs_find_next_cluster+0xa0>
    87f8:	fff00513          	li	a0,-1
    87fc:	00c12083          	lw	ra,12(sp)
    8800:	00812403          	lw	s0,8(sp)
    8804:	00412483          	lw	s1,4(sp)
    8808:	00012903          	lw	s2,0(sp)
    880c:	01010113          	addi	sp,sp,16
    8810:	00008067          	ret
    8814:	00749493          	slli	s1,s1,0x7
    8818:	40940433          	sub	s0,s0,s1
    881c:	00241413          	slli	s0,s0,0x2
    8820:	01041413          	slli	s0,s0,0x10
    8824:	01045413          	srli	s0,s0,0x10
    8828:	008787b3          	add	a5,a5,s0
    882c:	0037c503          	lbu	a0,3(a5)
    8830:	0027c703          	lbu	a4,2(a5)
    8834:	01851513          	slli	a0,a0,0x18
    8838:	01071713          	slli	a4,a4,0x10
    883c:	00e50533          	add	a0,a0,a4
    8840:	0007c703          	lbu	a4,0(a5)
    8844:	0017c783          	lbu	a5,1(a5)
    8848:	00e50533          	add	a0,a0,a4
    884c:	00879793          	slli	a5,a5,0x8
    8850:	00f50533          	add	a0,a0,a5
    8854:	00451513          	slli	a0,a0,0x4
    8858:	00455513          	srli	a0,a0,0x4
    885c:	f00007b7          	lui	a5,0xf0000
    8860:	f89ff06f          	j	87e8 <fatfs_find_next_cluster+0x8c>

00008864 <fatfs_sector_reader>:
    8864:	03052783          	lw	a5,48(a0)
    8868:	fe010113          	addi	sp,sp,-32
    886c:	00812c23          	sw	s0,24(sp)
    8870:	01212823          	sw	s2,16(sp)
    8874:	01512223          	sw	s5,4(sp)
    8878:	00112e23          	sw	ra,28(sp)
    887c:	00912a23          	sw	s1,20(sp)
    8880:	01312623          	sw	s3,12(sp)
    8884:	01412423          	sw	s4,8(sp)
    8888:	01612023          	sw	s6,0(sp)
    888c:	00f5e7b3          	or	a5,a1,a5
    8890:	00050413          	mv	s0,a0
    8894:	00060913          	mv	s2,a2
    8898:	00068a93          	mv	s5,a3
    889c:	08079063          	bnez	a5,891c <fatfs_sector_reader+0xb8>
    88a0:	01052783          	lw	a5,16(a0)
    88a4:	02f66863          	bltu	a2,a5,88d4 <fatfs_sector_reader+0x70>
    88a8:	00000513          	li	a0,0
    88ac:	01c12083          	lw	ra,28(sp)
    88b0:	01812403          	lw	s0,24(sp)
    88b4:	01412483          	lw	s1,20(sp)
    88b8:	01012903          	lw	s2,16(sp)
    88bc:	00c12983          	lw	s3,12(sp)
    88c0:	00812a03          	lw	s4,8(sp)
    88c4:	00412a83          	lw	s5,4(sp)
    88c8:	00012b03          	lw	s6,0(sp)
    88cc:	02010113          	addi	sp,sp,32
    88d0:	00008067          	ret
    88d4:	01c52503          	lw	a0,28(a0)
    88d8:	00c42783          	lw	a5,12(s0)
    88dc:	00f50533          	add	a0,a0,a5
    88e0:	01250533          	add	a0,a0,s2
    88e4:	0a0a8663          	beqz	s5,8990 <fatfs_sector_reader+0x12c>
    88e8:	03442783          	lw	a5,52(s0)
    88ec:	00100613          	li	a2,1
    88f0:	000a8593          	mv	a1,s5
    88f4:	01812403          	lw	s0,24(sp)
    88f8:	01c12083          	lw	ra,28(sp)
    88fc:	01412483          	lw	s1,20(sp)
    8900:	01012903          	lw	s2,16(sp)
    8904:	00c12983          	lw	s3,12(sp)
    8908:	00812a03          	lw	s4,8(sp)
    890c:	00412a83          	lw	s5,4(sp)
    8910:	00012b03          	lw	s6,0(sp)
    8914:	02010113          	addi	sp,sp,32
    8918:	00078067          	jr	a5 # f0000000 <__stacktop+0xefff0000>
    891c:	00054783          	lbu	a5,0(a0)
    8920:	00058493          	mv	s1,a1
    8924:	00060513          	mv	a0,a2
    8928:	00078593          	mv	a1,a5
    892c:	00078a13          	mv	s4,a5
    8930:	ffffe097          	auipc	ra,0xffffe
    8934:	220080e7          	jalr	544(ra) # 6b50 <__udivsi3>
    8938:	00050b13          	mv	s6,a0
    893c:	00000993          	li	s3,0
    8940:	03699a63          	bne	s3,s6,8974 <fatfs_sector_reader+0x110>
    8944:	fff00793          	li	a5,-1
    8948:	f6f480e3          	beq	s1,a5,88a8 <fatfs_sector_reader+0x44>
    894c:	000a0593          	mv	a1,s4
    8950:	00090513          	mv	a0,s2
    8954:	ffffe097          	auipc	ra,0xffffe
    8958:	244080e7          	jalr	580(ra) # 6b98 <__umodsi3>
    895c:	00050913          	mv	s2,a0
    8960:	00048593          	mv	a1,s1
    8964:	00040513          	mv	a0,s0
    8968:	fffff097          	auipc	ra,0xfffff
    896c:	d7c080e7          	jalr	-644(ra) # 76e4 <fatfs_lba_of_cluster>
    8970:	f71ff06f          	j	88e0 <fatfs_sector_reader+0x7c>
    8974:	00048593          	mv	a1,s1
    8978:	00040513          	mv	a0,s0
    897c:	00000097          	auipc	ra,0x0
    8980:	de0080e7          	jalr	-544(ra) # 875c <fatfs_find_next_cluster>
    8984:	00050493          	mv	s1,a0
    8988:	00198993          	addi	s3,s3,1
    898c:	fb5ff06f          	j	8940 <fatfs_sector_reader+0xdc>
    8990:	24442783          	lw	a5,580(s0)
    8994:	00a78c63          	beq	a5,a0,89ac <fatfs_sector_reader+0x148>
    8998:	03442783          	lw	a5,52(s0)
    899c:	24a42223          	sw	a0,580(s0)
    89a0:	00100613          	li	a2,1
    89a4:	04440593          	addi	a1,s0,68
    89a8:	f4dff06f          	j	88f4 <fatfs_sector_reader+0x90>
    89ac:	00100513          	li	a0,1
    89b0:	efdff06f          	j	88ac <fatfs_sector_reader+0x48>

000089b4 <fatfs_get_file_entry>:
    89b4:	eb010113          	addi	sp,sp,-336
    89b8:	14812423          	sw	s0,328(sp)
    89bc:	14912223          	sw	s1,324(sp)
    89c0:	13312e23          	sw	s3,316(sp)
    89c4:	13712623          	sw	s7,300(sp)
    89c8:	13812423          	sw	s8,296(sp)
    89cc:	13912223          	sw	s9,292(sp)
    89d0:	14112623          	sw	ra,332(sp)
    89d4:	15212023          	sw	s2,320(sp)
    89d8:	13412c23          	sw	s4,312(sp)
    89dc:	13512a23          	sw	s5,308(sp)
    89e0:	13612823          	sw	s6,304(sp)
    89e4:	00050993          	mv	s3,a0
    89e8:	00058c93          	mv	s9,a1
    89ec:	00060b93          	mv	s7,a2
    89f0:	00068c13          	mv	s8,a3
    89f4:	10010ea3          	sb	zero,285(sp)
    89f8:	01810413          	addi	s0,sp,24
    89fc:	11c10493          	addi	s1,sp,284
    8a00:	00040513          	mv	a0,s0
    8a04:	00d00613          	li	a2,13
    8a08:	00000593          	li	a1,0
    8a0c:	00d40413          	addi	s0,s0,13
    8a10:	ffffe097          	auipc	ra,0xffffe
    8a14:	1ec080e7          	jalr	492(ra) # 6bfc <memset>
    8a18:	fe9414e3          	bne	s0,s1,8a00 <fatfs_get_file_entry+0x4c>
    8a1c:	00000493          	li	s1,0
    8a20:	24498a13          	addi	s4,s3,580
    8a24:	00810913          	addi	s2,sp,8
    8a28:	00800a93          	li	s5,8
    8a2c:	02e00b13          	li	s6,46
    8a30:	00000693          	li	a3,0
    8a34:	00048613          	mv	a2,s1
    8a38:	000c8593          	mv	a1,s9
    8a3c:	00098513          	mv	a0,s3
    8a40:	00000097          	auipc	ra,0x0
    8a44:	e24080e7          	jalr	-476(ra) # 8864 <fatfs_sector_reader>
    8a48:	08050c63          	beqz	a0,8ae0 <fatfs_get_file_entry+0x12c>
    8a4c:	00148493          	addi	s1,s1,1
    8a50:	04498413          	addi	s0,s3,68
    8a54:	00040513          	mv	a0,s0
    8a58:	fffff097          	auipc	ra,0xfffff
    8a5c:	f34080e7          	jalr	-204(ra) # 798c <fatfs_entry_lfn_text>
    8a60:	02050063          	beqz	a0,8a80 <fatfs_get_file_entry+0xcc>
    8a64:	00040593          	mv	a1,s0
    8a68:	01810513          	addi	a0,sp,24
    8a6c:	fffff097          	auipc	ra,0xfffff
    8a70:	e18080e7          	jalr	-488(ra) # 7884 <fatfs_lfn_cache_entry>
    8a74:	02040413          	addi	s0,s0,32
    8a78:	fd441ee3          	bne	s0,s4,8a54 <fatfs_get_file_entry+0xa0>
    8a7c:	fb5ff06f          	j	8a30 <fatfs_get_file_entry+0x7c>
    8a80:	00040513          	mv	a0,s0
    8a84:	fffff097          	auipc	ra,0xfffff
    8a88:	f1c080e7          	jalr	-228(ra) # 79a0 <fatfs_entry_lfn_invalid>
    8a8c:	00050663          	beqz	a0,8a98 <fatfs_get_file_entry+0xe4>
    8a90:	10010ea3          	sb	zero,285(sp)
    8a94:	fe1ff06f          	j	8a74 <fatfs_get_file_entry+0xc0>
    8a98:	00040593          	mv	a1,s0
    8a9c:	01810513          	addi	a0,sp,24
    8aa0:	fffff097          	auipc	ra,0xfffff
    8aa4:	f34080e7          	jalr	-204(ra) # 79d4 <fatfs_entry_lfn_exists>
    8aa8:	06050663          	beqz	a0,8b14 <fatfs_get_file_entry+0x160>
    8aac:	01810513          	addi	a0,sp,24
    8ab0:	fffff097          	auipc	ra,0xfffff
    8ab4:	ea0080e7          	jalr	-352(ra) # 7950 <fatfs_lfn_cache_get>
    8ab8:	000b8593          	mv	a1,s7
    8abc:	fffff097          	auipc	ra,0xfffff
    8ac0:	6dc080e7          	jalr	1756(ra) # 8198 <fatfs_compare_names>
    8ac4:	fc0506e3          	beqz	a0,8a90 <fatfs_get_file_entry+0xdc>
    8ac8:	02000613          	li	a2,32
    8acc:	00040593          	mv	a1,s0
    8ad0:	000c0513          	mv	a0,s8
    8ad4:	ffffe097          	auipc	ra,0xffffe
    8ad8:	144080e7          	jalr	324(ra) # 6c18 <memcpy>
    8adc:	00100513          	li	a0,1
    8ae0:	14c12083          	lw	ra,332(sp)
    8ae4:	14812403          	lw	s0,328(sp)
    8ae8:	14412483          	lw	s1,324(sp)
    8aec:	14012903          	lw	s2,320(sp)
    8af0:	13c12983          	lw	s3,316(sp)
    8af4:	13812a03          	lw	s4,312(sp)
    8af8:	13412a83          	lw	s5,308(sp)
    8afc:	13012b03          	lw	s6,304(sp)
    8b00:	12c12b83          	lw	s7,300(sp)
    8b04:	12812c03          	lw	s8,296(sp)
    8b08:	12412c83          	lw	s9,292(sp)
    8b0c:	15010113          	addi	sp,sp,336
    8b10:	00008067          	ret
    8b14:	00040513          	mv	a0,s0
    8b18:	fffff097          	auipc	ra,0xfffff
    8b1c:	f0c080e7          	jalr	-244(ra) # 7a24 <fatfs_entry_sfn_only>
    8b20:	f4050ae3          	beqz	a0,8a74 <fatfs_get_file_entry+0xc0>
    8b24:	00d00613          	li	a2,13
    8b28:	00000593          	li	a1,0
    8b2c:	00090513          	mv	a0,s2
    8b30:	ffffe097          	auipc	ra,0xffffe
    8b34:	0cc080e7          	jalr	204(ra) # 6bfc <memset>
    8b38:	00000793          	li	a5,0
    8b3c:	00f406b3          	add	a3,s0,a5
    8b40:	0006c683          	lbu	a3,0(a3)
    8b44:	00f90733          	add	a4,s2,a5
    8b48:	00178793          	addi	a5,a5,1
    8b4c:	00d70023          	sb	a3,0(a4)
    8b50:	ff5796e3          	bne	a5,s5,8b3c <fatfs_get_file_entry+0x188>
    8b54:	00844703          	lbu	a4,8(s0)
    8b58:	00944783          	lbu	a5,9(s0)
    8b5c:	00a44683          	lbu	a3,10(s0)
    8b60:	00e108a3          	sb	a4,17(sp)
    8b64:	00f10923          	sb	a5,18(sp)
    8b68:	fe070713          	addi	a4,a4,-32
    8b6c:	fe078793          	addi	a5,a5,-32
    8b70:	00f037b3          	snez	a5,a5
    8b74:	00e03733          	snez	a4,a4
    8b78:	00d109a3          	sb	a3,19(sp)
    8b7c:	00e7e7b3          	or	a5,a5,a4
    8b80:	00079863          	bnez	a5,8b90 <fatfs_get_file_entry+0x1dc>
    8b84:	fe068693          	addi	a3,a3,-32
    8b88:	02000793          	li	a5,32
    8b8c:	00068a63          	beqz	a3,8ba0 <fatfs_get_file_entry+0x1ec>
    8b90:	00814703          	lbu	a4,8(sp)
    8b94:	02e00793          	li	a5,46
    8b98:	01671463          	bne	a4,s6,8ba0 <fatfs_get_file_entry+0x1ec>
    8b9c:	02000793          	li	a5,32
    8ba0:	00f10823          	sb	a5,16(sp)
    8ba4:	000b8593          	mv	a1,s7
    8ba8:	00090513          	mv	a0,s2
    8bac:	f11ff06f          	j	8abc <fatfs_get_file_entry+0x108>

00008bb0 <_open_directory>:
    8bb0:	eb010113          	addi	sp,sp,-336
    8bb4:	15212023          	sw	s2,320(sp)
    8bb8:	0000c937          	lui	s2,0xc
    8bbc:	cc490913          	addi	s2,s2,-828 # bcc4 <_fs>
    8bc0:	14812423          	sw	s0,328(sp)
    8bc4:	00892403          	lw	s0,8(s2)
    8bc8:	14912223          	sw	s1,324(sp)
    8bcc:	13312e23          	sw	s3,316(sp)
    8bd0:	13412c23          	sw	s4,312(sp)
    8bd4:	13512a23          	sw	s5,308(sp)
    8bd8:	13612823          	sw	s6,304(sp)
    8bdc:	14112623          	sw	ra,332(sp)
    8be0:	00050a13          	mv	s4,a0
    8be4:	00058a93          	mv	s5,a1
    8be8:	fffff097          	auipc	ra,0xfffff
    8bec:	368080e7          	jalr	872(ra) # 7f50 <fatfs_total_path_levels>
    8bf0:	00050b13          	mv	s6,a0
    8bf4:	00000493          	li	s1,0
    8bf8:	fff00993          	li	s3,-1
    8bfc:	009b5863          	bge	s6,s1,8c0c <_open_directory+0x5c>
    8c00:	008aa023          	sw	s0,0(s5)
    8c04:	00100513          	li	a0,1
    8c08:	0240006f          	j	8c2c <_open_directory+0x7c>
    8c0c:	10400693          	li	a3,260
    8c10:	02c10613          	addi	a2,sp,44
    8c14:	00048593          	mv	a1,s1
    8c18:	000a0513          	mv	a0,s4
    8c1c:	fffff097          	auipc	ra,0xfffff
    8c20:	3a4080e7          	jalr	932(ra) # 7fc0 <fatfs_get_substring>
    8c24:	03351863          	bne	a0,s3,8c54 <_open_directory+0xa4>
    8c28:	00000513          	li	a0,0
    8c2c:	14c12083          	lw	ra,332(sp)
    8c30:	14812403          	lw	s0,328(sp)
    8c34:	14412483          	lw	s1,324(sp)
    8c38:	14012903          	lw	s2,320(sp)
    8c3c:	13c12983          	lw	s3,316(sp)
    8c40:	13812a03          	lw	s4,312(sp)
    8c44:	13412a83          	lw	s5,308(sp)
    8c48:	13012b03          	lw	s6,304(sp)
    8c4c:	15010113          	addi	sp,sp,336
    8c50:	00008067          	ret
    8c54:	00c10693          	addi	a3,sp,12
    8c58:	02c10613          	addi	a2,sp,44
    8c5c:	00040593          	mv	a1,s0
    8c60:	00090513          	mv	a0,s2
    8c64:	00000097          	auipc	ra,0x0
    8c68:	d50080e7          	jalr	-688(ra) # 89b4 <fatfs_get_file_entry>
    8c6c:	fa050ee3          	beqz	a0,8c28 <_open_directory+0x78>
    8c70:	01714783          	lbu	a5,23(sp)
    8c74:	0107f793          	andi	a5,a5,16
    8c78:	fa0788e3          	beqz	a5,8c28 <_open_directory+0x78>
    8c7c:	02015403          	lhu	s0,32(sp)
    8c80:	02615783          	lhu	a5,38(sp)
    8c84:	00148493          	addi	s1,s1,1
    8c88:	01041413          	slli	s0,s0,0x10
    8c8c:	00f40433          	add	s0,s0,a5
    8c90:	f6dff06f          	j	8bfc <_open_directory+0x4c>

00008c94 <fl_opendir>:
    8c94:	fe010113          	addi	sp,sp,-32
    8c98:	fff00793          	li	a5,-1
    8c9c:	00f12623          	sw	a5,12(sp)
    8ca0:	0000b7b7          	lui	a5,0xb
    8ca4:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    8ca8:	00812c23          	sw	s0,24(sp)
    8cac:	01212823          	sw	s2,16(sp)
    8cb0:	00112e23          	sw	ra,28(sp)
    8cb4:	00912a23          	sw	s1,20(sp)
    8cb8:	00050913          	mv	s2,a0
    8cbc:	00058413          	mv	s0,a1
    8cc0:	00079663          	bnez	a5,8ccc <fl_opendir+0x38>
    8cc4:	fffff097          	auipc	ra,0xfffff
    8cc8:	b50080e7          	jalr	-1200(ra) # 7814 <fl_init>
    8ccc:	0000c4b7          	lui	s1,0xc
    8cd0:	cc448493          	addi	s1,s1,-828 # bcc4 <_fs>
    8cd4:	03c4a783          	lw	a5,60(s1)
    8cd8:	00078463          	beqz	a5,8ce0 <fl_opendir+0x4c>
    8cdc:	000780e7          	jalr	a5
    8ce0:	00090513          	mv	a0,s2
    8ce4:	fffff097          	auipc	ra,0xfffff
    8ce8:	26c080e7          	jalr	620(ra) # 7f50 <fatfs_total_path_levels>
    8cec:	fff00793          	li	a5,-1
    8cf0:	02f51063          	bne	a0,a5,8d10 <fl_opendir+0x7c>
    8cf4:	0084a783          	lw	a5,8(s1)
    8cf8:	00f12623          	sw	a5,12(sp)
    8cfc:	00c12783          	lw	a5,12(sp)
    8d00:	00042023          	sw	zero,0(s0)
    8d04:	00040423          	sb	zero,8(s0)
    8d08:	00f42223          	sw	a5,4(s0)
    8d0c:	0180006f          	j	8d24 <fl_opendir+0x90>
    8d10:	00c10593          	addi	a1,sp,12
    8d14:	00090513          	mv	a0,s2
    8d18:	00000097          	auipc	ra,0x0
    8d1c:	e98080e7          	jalr	-360(ra) # 8bb0 <_open_directory>
    8d20:	fc051ee3          	bnez	a0,8cfc <fl_opendir+0x68>
    8d24:	0404a783          	lw	a5,64(s1)
    8d28:	00078463          	beqz	a5,8d30 <fl_opendir+0x9c>
    8d2c:	000780e7          	jalr	a5
    8d30:	00c12703          	lw	a4,12(sp)
    8d34:	fff00793          	li	a5,-1
    8d38:	00f71463          	bne	a4,a5,8d40 <fl_opendir+0xac>
    8d3c:	00000413          	li	s0,0
    8d40:	01c12083          	lw	ra,28(sp)
    8d44:	00040513          	mv	a0,s0
    8d48:	01812403          	lw	s0,24(sp)
    8d4c:	01412483          	lw	s1,20(sp)
    8d50:	01012903          	lw	s2,16(sp)
    8d54:	02010113          	addi	sp,sp,32
    8d58:	00008067          	ret

00008d5c <_open_file>:
    8d5c:	fc010113          	addi	sp,sp,-64
    8d60:	03312623          	sw	s3,44(sp)
    8d64:	02112e23          	sw	ra,60(sp)
    8d68:	02812c23          	sw	s0,56(sp)
    8d6c:	02912a23          	sw	s1,52(sp)
    8d70:	03212823          	sw	s2,48(sp)
    8d74:	00050993          	mv	s3,a0
    8d78:	fffff097          	auipc	ra,0xfffff
    8d7c:	8ac080e7          	jalr	-1876(ra) # 7624 <_allocate_file>
    8d80:	06050463          	beqz	a0,8de8 <_open_file+0x8c>
    8d84:	01450913          	addi	s2,a0,20
    8d88:	00050413          	mv	s0,a0
    8d8c:	10400613          	li	a2,260
    8d90:	00000593          	li	a1,0
    8d94:	00090513          	mv	a0,s2
    8d98:	ffffe097          	auipc	ra,0xffffe
    8d9c:	e64080e7          	jalr	-412(ra) # 6bfc <memset>
    8da0:	11840493          	addi	s1,s0,280
    8da4:	10400613          	li	a2,260
    8da8:	00000593          	li	a1,0
    8dac:	00048513          	mv	a0,s1
    8db0:	ffffe097          	auipc	ra,0xffffe
    8db4:	e4c080e7          	jalr	-436(ra) # 6bfc <memset>
    8db8:	10400713          	li	a4,260
    8dbc:	00048693          	mv	a3,s1
    8dc0:	00070613          	mv	a2,a4
    8dc4:	00090593          	mv	a1,s2
    8dc8:	00098513          	mv	a0,s3
    8dcc:	fffff097          	auipc	ra,0xfffff
    8dd0:	2dc080e7          	jalr	732(ra) # 80a8 <fatfs_split_path>
    8dd4:	fff00793          	li	a5,-1
    8dd8:	02f51a63          	bne	a0,a5,8e0c <_open_file+0xb0>
    8ddc:	00040513          	mv	a0,s0
    8de0:	fffff097          	auipc	ra,0xfffff
    8de4:	8bc080e7          	jalr	-1860(ra) # 769c <_free_file>
    8de8:	00000413          	li	s0,0
    8dec:	03c12083          	lw	ra,60(sp)
    8df0:	00040513          	mv	a0,s0
    8df4:	03812403          	lw	s0,56(sp)
    8df8:	03412483          	lw	s1,52(sp)
    8dfc:	03012903          	lw	s2,48(sp)
    8e00:	02c12983          	lw	s3,44(sp)
    8e04:	04010113          	addi	sp,sp,64
    8e08:	00008067          	ret
    8e0c:	00040513          	mv	a0,s0
    8e10:	fffff097          	auipc	ra,0xfffff
    8e14:	514080e7          	jalr	1300(ra) # 8324 <_check_file_open>
    8e18:	fc0512e3          	bnez	a0,8ddc <_open_file+0x80>
    8e1c:	01444783          	lbu	a5,20(s0)
    8e20:	08079c63          	bnez	a5,8eb8 <_open_file+0x15c>
    8e24:	0000c7b7          	lui	a5,0xc
    8e28:	ccc7a783          	lw	a5,-820(a5) # bccc <_fs+0x8>
    8e2c:	00f42023          	sw	a5,0(s0)
    8e30:	00042583          	lw	a1,0(s0)
    8e34:	00048613          	mv	a2,s1
    8e38:	0000c4b7          	lui	s1,0xc
    8e3c:	00010693          	mv	a3,sp
    8e40:	cc448513          	addi	a0,s1,-828 # bcc4 <_fs>
    8e44:	00000097          	auipc	ra,0x0
    8e48:	b70080e7          	jalr	-1168(ra) # 89b4 <fatfs_get_file_entry>
    8e4c:	f80508e3          	beqz	a0,8ddc <_open_file+0x80>
    8e50:	00b14783          	lbu	a5,11(sp)
    8e54:	0207f793          	andi	a5,a5,32
    8e58:	f80782e3          	beqz	a5,8ddc <_open_file+0x80>
    8e5c:	00b00613          	li	a2,11
    8e60:	00010593          	mv	a1,sp
    8e64:	21c40513          	addi	a0,s0,540
    8e68:	ffffe097          	auipc	ra,0xffffe
    8e6c:	db0080e7          	jalr	-592(ra) # 6c18 <memcpy>
    8e70:	01c12783          	lw	a5,28(sp)
    8e74:	01a15703          	lhu	a4,26(sp)
    8e78:	00042423          	sw	zero,8(s0)
    8e7c:	00f42623          	sw	a5,12(s0)
    8e80:	01415783          	lhu	a5,20(sp)
    8e84:	42042a23          	sw	zero,1076(s0)
    8e88:	00042823          	sw	zero,16(s0)
    8e8c:	01079793          	slli	a5,a5,0x10
    8e90:	00e787b3          	add	a5,a5,a4
    8e94:	00f42223          	sw	a5,4(s0)
    8e98:	fff00793          	li	a5,-1
    8e9c:	42f42823          	sw	a5,1072(s0)
    8ea0:	22f42423          	sw	a5,552(s0)
    8ea4:	22f42623          	sw	a5,556(s0)
    8ea8:	cc448513          	addi	a0,s1,-828
    8eac:	00000097          	auipc	ra,0x0
    8eb0:	858080e7          	jalr	-1960(ra) # 8704 <fatfs_fat_purge>
    8eb4:	f39ff06f          	j	8dec <_open_file+0x90>
    8eb8:	00040593          	mv	a1,s0
    8ebc:	00090513          	mv	a0,s2
    8ec0:	00000097          	auipc	ra,0x0
    8ec4:	cf0080e7          	jalr	-784(ra) # 8bb0 <_open_directory>
    8ec8:	f60514e3          	bnez	a0,8e30 <_open_file+0xd4>
    8ecc:	f11ff06f          	j	8ddc <_open_file+0x80>

00008ed0 <fatfs_sfn_exists>:
    8ed0:	fe010113          	addi	sp,sp,-32
    8ed4:	01212823          	sw	s2,16(sp)
    8ed8:	01312623          	sw	s3,12(sp)
    8edc:	01412423          	sw	s4,8(sp)
    8ee0:	01512223          	sw	s5,4(sp)
    8ee4:	01612023          	sw	s6,0(sp)
    8ee8:	00112e23          	sw	ra,28(sp)
    8eec:	00812c23          	sw	s0,24(sp)
    8ef0:	00912a23          	sw	s1,20(sp)
    8ef4:	00050993          	mv	s3,a0
    8ef8:	00058a93          	mv	s5,a1
    8efc:	00060b13          	mv	s6,a2
    8f00:	00000913          	li	s2,0
    8f04:	24450a13          	addi	s4,a0,580
    8f08:	00000693          	li	a3,0
    8f0c:	00090613          	mv	a2,s2
    8f10:	000a8593          	mv	a1,s5
    8f14:	00098513          	mv	a0,s3
    8f18:	00000097          	auipc	ra,0x0
    8f1c:	94c080e7          	jalr	-1716(ra) # 8864 <fatfs_sector_reader>
    8f20:	00050413          	mv	s0,a0
    8f24:	06050263          	beqz	a0,8f88 <fatfs_sfn_exists+0xb8>
    8f28:	00190913          	addi	s2,s2,1
    8f2c:	04498493          	addi	s1,s3,68
    8f30:	00048513          	mv	a0,s1
    8f34:	fffff097          	auipc	ra,0xfffff
    8f38:	a58080e7          	jalr	-1448(ra) # 798c <fatfs_entry_lfn_text>
    8f3c:	00050863          	beqz	a0,8f4c <fatfs_sfn_exists+0x7c>
    8f40:	02048493          	addi	s1,s1,32
    8f44:	ff4496e3          	bne	s1,s4,8f30 <fatfs_sfn_exists+0x60>
    8f48:	fc1ff06f          	j	8f08 <fatfs_sfn_exists+0x38>
    8f4c:	00048513          	mv	a0,s1
    8f50:	fffff097          	auipc	ra,0xfffff
    8f54:	a50080e7          	jalr	-1456(ra) # 79a0 <fatfs_entry_lfn_invalid>
    8f58:	fe0514e3          	bnez	a0,8f40 <fatfs_sfn_exists+0x70>
    8f5c:	00048513          	mv	a0,s1
    8f60:	fffff097          	auipc	ra,0xfffff
    8f64:	ac4080e7          	jalr	-1340(ra) # 7a24 <fatfs_entry_sfn_only>
    8f68:	00050413          	mv	s0,a0
    8f6c:	fc050ae3          	beqz	a0,8f40 <fatfs_sfn_exists+0x70>
    8f70:	00b00613          	li	a2,11
    8f74:	000b0593          	mv	a1,s6
    8f78:	00048513          	mv	a0,s1
    8f7c:	ffffe097          	auipc	ra,0xffffe
    8f80:	ce0080e7          	jalr	-800(ra) # 6c5c <strncmp>
    8f84:	fa051ee3          	bnez	a0,8f40 <fatfs_sfn_exists+0x70>
    8f88:	01c12083          	lw	ra,28(sp)
    8f8c:	00040513          	mv	a0,s0
    8f90:	01812403          	lw	s0,24(sp)
    8f94:	01412483          	lw	s1,20(sp)
    8f98:	01012903          	lw	s2,16(sp)
    8f9c:	00c12983          	lw	s3,12(sp)
    8fa0:	00812a03          	lw	s4,8(sp)
    8fa4:	00412a83          	lw	s5,4(sp)
    8fa8:	00012b03          	lw	s6,0(sp)
    8fac:	02010113          	addi	sp,sp,32
    8fb0:	00008067          	ret

00008fb4 <fatfs_update_file_length>:
    8fb4:	03852783          	lw	a5,56(a0)
    8fb8:	14078e63          	beqz	a5,9114 <fatfs_update_file_length+0x160>
    8fbc:	fd010113          	addi	sp,sp,-48
    8fc0:	02912223          	sw	s1,36(sp)
    8fc4:	03212023          	sw	s2,32(sp)
    8fc8:	01312e23          	sw	s3,28(sp)
    8fcc:	01412c23          	sw	s4,24(sp)
    8fd0:	01612823          	sw	s6,16(sp)
    8fd4:	01712623          	sw	s7,12(sp)
    8fd8:	02112623          	sw	ra,44(sp)
    8fdc:	02812423          	sw	s0,40(sp)
    8fe0:	01512a23          	sw	s5,20(sp)
    8fe4:	00068913          	mv	s2,a3
    8fe8:	00060b93          	mv	s7,a2
    8fec:	00058b13          	mv	s6,a1
    8ff0:	00050493          	mv	s1,a0
    8ff4:	00000993          	li	s3,0
    8ff8:	24450a13          	addi	s4,a0,580
    8ffc:	00000693          	li	a3,0
    9000:	00098613          	mv	a2,s3
    9004:	000b0593          	mv	a1,s6
    9008:	00048513          	mv	a0,s1
    900c:	00000097          	auipc	ra,0x0
    9010:	858080e7          	jalr	-1960(ra) # 8864 <fatfs_sector_reader>
    9014:	0c050863          	beqz	a0,90e4 <fatfs_update_file_length+0x130>
    9018:	04448413          	addi	s0,s1,68
    901c:	00198993          	addi	s3,s3,1
    9020:	00040a93          	mv	s5,s0
    9024:	00040513          	mv	a0,s0
    9028:	fffff097          	auipc	ra,0xfffff
    902c:	964080e7          	jalr	-1692(ra) # 798c <fatfs_entry_lfn_text>
    9030:	0a051463          	bnez	a0,90d8 <fatfs_update_file_length+0x124>
    9034:	00040513          	mv	a0,s0
    9038:	fffff097          	auipc	ra,0xfffff
    903c:	968080e7          	jalr	-1688(ra) # 79a0 <fatfs_entry_lfn_invalid>
    9040:	08051c63          	bnez	a0,90d8 <fatfs_update_file_length+0x124>
    9044:	00040513          	mv	a0,s0
    9048:	fffff097          	auipc	ra,0xfffff
    904c:	9dc080e7          	jalr	-1572(ra) # 7a24 <fatfs_entry_sfn_only>
    9050:	08050463          	beqz	a0,90d8 <fatfs_update_file_length+0x124>
    9054:	00b00613          	li	a2,11
    9058:	000b8593          	mv	a1,s7
    905c:	00040513          	mv	a0,s0
    9060:	ffffe097          	auipc	ra,0xffffe
    9064:	bfc080e7          	jalr	-1028(ra) # 6c5c <strncmp>
    9068:	06051863          	bnez	a0,90d8 <fatfs_update_file_length+0x124>
    906c:	00895793          	srli	a5,s2,0x8
    9070:	01240e23          	sb	s2,28(s0)
    9074:	00f40ea3          	sb	a5,29(s0)
    9078:	01095793          	srli	a5,s2,0x10
    907c:	01895913          	srli	s2,s2,0x18
    9080:	00f40f23          	sb	a5,30(s0)
    9084:	01240fa3          	sb	s2,31(s0)
    9088:	00040593          	mv	a1,s0
    908c:	02000613          	li	a2,32
    9090:	00040513          	mv	a0,s0
    9094:	ffffe097          	auipc	ra,0xffffe
    9098:	b84080e7          	jalr	-1148(ra) # 6c18 <memcpy>
    909c:	02812403          	lw	s0,40(sp)
    90a0:	0384a783          	lw	a5,56(s1)
    90a4:	2444a503          	lw	a0,580(s1)
    90a8:	02c12083          	lw	ra,44(sp)
    90ac:	02412483          	lw	s1,36(sp)
    90b0:	02012903          	lw	s2,32(sp)
    90b4:	01c12983          	lw	s3,28(sp)
    90b8:	01812a03          	lw	s4,24(sp)
    90bc:	01012b03          	lw	s6,16(sp)
    90c0:	00c12b83          	lw	s7,12(sp)
    90c4:	000a8593          	mv	a1,s5
    90c8:	01412a83          	lw	s5,20(sp)
    90cc:	00100613          	li	a2,1
    90d0:	03010113          	addi	sp,sp,48
    90d4:	00078067          	jr	a5
    90d8:	02040413          	addi	s0,s0,32
    90dc:	f54414e3          	bne	s0,s4,9024 <fatfs_update_file_length+0x70>
    90e0:	f1dff06f          	j	8ffc <fatfs_update_file_length+0x48>
    90e4:	02c12083          	lw	ra,44(sp)
    90e8:	02812403          	lw	s0,40(sp)
    90ec:	02412483          	lw	s1,36(sp)
    90f0:	02012903          	lw	s2,32(sp)
    90f4:	01c12983          	lw	s3,28(sp)
    90f8:	01812a03          	lw	s4,24(sp)
    90fc:	01412a83          	lw	s5,20(sp)
    9100:	01012b03          	lw	s6,16(sp)
    9104:	00c12b83          	lw	s7,12(sp)
    9108:	00000513          	li	a0,0
    910c:	03010113          	addi	sp,sp,48
    9110:	00008067          	ret
    9114:	00000513          	li	a0,0
    9118:	00008067          	ret

0000911c <fatfs_list_directory_next>:
    911c:	ec010113          	addi	sp,sp,-320
    9120:	13212823          	sw	s2,304(sp)
    9124:	13312623          	sw	s3,300(sp)
    9128:	13412423          	sw	s4,296(sp)
    912c:	13512223          	sw	s5,292(sp)
    9130:	13612023          	sw	s6,288(sp)
    9134:	12112e23          	sw	ra,316(sp)
    9138:	12812c23          	sw	s0,312(sp)
    913c:	12912a23          	sw	s1,308(sp)
    9140:	00050a13          	mv	s4,a0
    9144:	00058913          	mv	s2,a1
    9148:	00060993          	mv	s3,a2
    914c:	10010ea3          	sb	zero,285(sp)
    9150:	04450a93          	addi	s5,a0,68
    9154:	00f00b13          	li	s6,15
    9158:	00092603          	lw	a2,0(s2)
    915c:	00492583          	lw	a1,4(s2)
    9160:	00000693          	li	a3,0
    9164:	000a0513          	mv	a0,s4
    9168:	fffff097          	auipc	ra,0xfffff
    916c:	6fc080e7          	jalr	1788(ra) # 8864 <fatfs_sector_reader>
    9170:	10050c63          	beqz	a0,9288 <fatfs_list_directory_next+0x16c>
    9174:	00894483          	lbu	s1,8(s2)
    9178:	00549413          	slli	s0,s1,0x5
    917c:	008a8433          	add	s0,s5,s0
    9180:	009b7c63          	bgeu	s6,s1,9198 <fatfs_list_directory_next+0x7c>
    9184:	00092783          	lw	a5,0(s2)
    9188:	00090423          	sb	zero,8(s2)
    918c:	00178793          	addi	a5,a5,1
    9190:	00f92023          	sw	a5,0(s2)
    9194:	fc5ff06f          	j	9158 <fatfs_list_directory_next+0x3c>
    9198:	00040513          	mv	a0,s0
    919c:	ffffe097          	auipc	ra,0xffffe
    91a0:	7f0080e7          	jalr	2032(ra) # 798c <fatfs_entry_lfn_text>
    91a4:	02050263          	beqz	a0,91c8 <fatfs_list_directory_next+0xac>
    91a8:	00040593          	mv	a1,s0
    91ac:	01810513          	addi	a0,sp,24
    91b0:	ffffe097          	auipc	ra,0xffffe
    91b4:	6d4080e7          	jalr	1748(ra) # 7884 <fatfs_lfn_cache_entry>
    91b8:	00148493          	addi	s1,s1,1
    91bc:	0ff4f493          	zext.b	s1,s1
    91c0:	02040413          	addi	s0,s0,32
    91c4:	fbdff06f          	j	9180 <fatfs_list_directory_next+0x64>
    91c8:	00040513          	mv	a0,s0
    91cc:	ffffe097          	auipc	ra,0xffffe
    91d0:	7d4080e7          	jalr	2004(ra) # 79a0 <fatfs_entry_lfn_invalid>
    91d4:	00050663          	beqz	a0,91e0 <fatfs_list_directory_next+0xc4>
    91d8:	10010ea3          	sb	zero,285(sp)
    91dc:	fddff06f          	j	91b8 <fatfs_list_directory_next+0x9c>
    91e0:	00040593          	mv	a1,s0
    91e4:	01810513          	addi	a0,sp,24
    91e8:	ffffe097          	auipc	ra,0xffffe
    91ec:	7ec080e7          	jalr	2028(ra) # 79d4 <fatfs_entry_lfn_exists>
    91f0:	0c050063          	beqz	a0,92b0 <fatfs_list_directory_next+0x194>
    91f4:	01810513          	addi	a0,sp,24
    91f8:	ffffe097          	auipc	ra,0xffffe
    91fc:	758080e7          	jalr	1880(ra) # 7950 <fatfs_lfn_cache_get>
    9200:	00050593          	mv	a1,a0
    9204:	10300613          	li	a2,259
    9208:	00098513          	mv	a0,s3
    920c:	ffffe097          	auipc	ra,0xffffe
    9210:	a90080e7          	jalr	-1392(ra) # 6c9c <strncpy>
    9214:	00040513          	mv	a0,s0
    9218:	fffff097          	auipc	ra,0xfffff
    921c:	84c080e7          	jalr	-1972(ra) # 7a64 <fatfs_entry_is_dir>
    9220:	10a98223          	sb	a0,260(s3)
    9224:	01d44783          	lbu	a5,29(s0)
    9228:	01c44703          	lbu	a4,28(s0)
    922c:	00148493          	addi	s1,s1,1
    9230:	00879793          	slli	a5,a5,0x8
    9234:	00e7e7b3          	or	a5,a5,a4
    9238:	01e44703          	lbu	a4,30(s0)
    923c:	00100513          	li	a0,1
    9240:	01071713          	slli	a4,a4,0x10
    9244:	00f76733          	or	a4,a4,a5
    9248:	01f44783          	lbu	a5,31(s0)
    924c:	01879793          	slli	a5,a5,0x18
    9250:	00e7e7b3          	or	a5,a5,a4
    9254:	10f9a623          	sw	a5,268(s3)
    9258:	01544783          	lbu	a5,21(s0)
    925c:	01444703          	lbu	a4,20(s0)
    9260:	01a44683          	lbu	a3,26(s0)
    9264:	00879793          	slli	a5,a5,0x8
    9268:	00e7e7b3          	or	a5,a5,a4
    926c:	01b44703          	lbu	a4,27(s0)
    9270:	01079793          	slli	a5,a5,0x10
    9274:	00871713          	slli	a4,a4,0x8
    9278:	00d76733          	or	a4,a4,a3
    927c:	00e7e7b3          	or	a5,a5,a4
    9280:	10f9a423          	sw	a5,264(s3)
    9284:	00990423          	sb	s1,8(s2)
    9288:	13c12083          	lw	ra,316(sp)
    928c:	13812403          	lw	s0,312(sp)
    9290:	13412483          	lw	s1,308(sp)
    9294:	13012903          	lw	s2,304(sp)
    9298:	12c12983          	lw	s3,300(sp)
    929c:	12812a03          	lw	s4,296(sp)
    92a0:	12412a83          	lw	s5,292(sp)
    92a4:	12012b03          	lw	s6,288(sp)
    92a8:	14010113          	addi	sp,sp,320
    92ac:	00008067          	ret
    92b0:	00040513          	mv	a0,s0
    92b4:	ffffe097          	auipc	ra,0xffffe
    92b8:	770080e7          	jalr	1904(ra) # 7a24 <fatfs_entry_sfn_only>
    92bc:	ee050ee3          	beqz	a0,91b8 <fatfs_list_directory_next+0x9c>
    92c0:	00810a13          	addi	s4,sp,8
    92c4:	00d00613          	li	a2,13
    92c8:	00000593          	li	a1,0
    92cc:	000a0513          	mv	a0,s4
    92d0:	10010ea3          	sb	zero,285(sp)
    92d4:	ffffe097          	auipc	ra,0xffffe
    92d8:	928080e7          	jalr	-1752(ra) # 6bfc <memset>
    92dc:	00000793          	li	a5,0
    92e0:	00800713          	li	a4,8
    92e4:	00f40633          	add	a2,s0,a5
    92e8:	00064603          	lbu	a2,0(a2)
    92ec:	00fa06b3          	add	a3,s4,a5
    92f0:	00178793          	addi	a5,a5,1
    92f4:	00c68023          	sb	a2,0(a3)
    92f8:	fee796e3          	bne	a5,a4,92e4 <fatfs_list_directory_next+0x1c8>
    92fc:	00844783          	lbu	a5,8(s0)
    9300:	00944703          	lbu	a4,9(s0)
    9304:	00a44683          	lbu	a3,10(s0)
    9308:	00f108a3          	sb	a5,17(sp)
    930c:	00e10923          	sb	a4,18(sp)
    9310:	fe078793          	addi	a5,a5,-32
    9314:	fe070713          	addi	a4,a4,-32
    9318:	00f037b3          	snez	a5,a5
    931c:	00e03733          	snez	a4,a4
    9320:	00d109a3          	sb	a3,19(sp)
    9324:	00e7e7b3          	or	a5,a5,a4
    9328:	00079863          	bnez	a5,9338 <fatfs_list_directory_next+0x21c>
    932c:	fe068693          	addi	a3,a3,-32
    9330:	02000793          	li	a5,32
    9334:	00068a63          	beqz	a3,9348 <fatfs_list_directory_next+0x22c>
    9338:	00814703          	lbu	a4,8(sp)
    933c:	02e00793          	li	a5,46
    9340:	00f71463          	bne	a4,a5,9348 <fatfs_list_directory_next+0x22c>
    9344:	02000793          	li	a5,32
    9348:	000a0593          	mv	a1,s4
    934c:	00098513          	mv	a0,s3
    9350:	00f10823          	sb	a5,16(sp)
    9354:	fffff097          	auipc	ra,0xfffff
    9358:	054080e7          	jalr	84(ra) # 83a8 <fatfs_get_sfn_display_name>
    935c:	eb9ff06f          	j	9214 <fatfs_list_directory_next+0xf8>

00009360 <fl_readdir>:
    9360:	0000b7b7          	lui	a5,0xb
    9364:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    9368:	fd010113          	addi	sp,sp,-48
    936c:	03212023          	sw	s2,32(sp)
    9370:	01312e23          	sw	s3,28(sp)
    9374:	02112623          	sw	ra,44(sp)
    9378:	02812423          	sw	s0,40(sp)
    937c:	02912223          	sw	s1,36(sp)
    9380:	00050913          	mv	s2,a0
    9384:	00058993          	mv	s3,a1
    9388:	00079663          	bnez	a5,9394 <fl_readdir+0x34>
    938c:	ffffe097          	auipc	ra,0xffffe
    9390:	488080e7          	jalr	1160(ra) # 7814 <fl_init>
    9394:	0000c4b7          	lui	s1,0xc
    9398:	cc448413          	addi	s0,s1,-828 # bcc4 <_fs>
    939c:	03c42783          	lw	a5,60(s0)
    93a0:	00078463          	beqz	a5,93a8 <fl_readdir+0x48>
    93a4:	000780e7          	jalr	a5
    93a8:	00098613          	mv	a2,s3
    93ac:	00090593          	mv	a1,s2
    93b0:	cc448513          	addi	a0,s1,-828
    93b4:	00000097          	auipc	ra,0x0
    93b8:	d68080e7          	jalr	-664(ra) # 911c <fatfs_list_directory_next>
    93bc:	04042783          	lw	a5,64(s0)
    93c0:	00078863          	beqz	a5,93d0 <fl_readdir+0x70>
    93c4:	00a12623          	sw	a0,12(sp)
    93c8:	000780e7          	jalr	a5
    93cc:	00c12503          	lw	a0,12(sp)
    93d0:	02c12083          	lw	ra,44(sp)
    93d4:	02812403          	lw	s0,40(sp)
    93d8:	00154513          	xori	a0,a0,1
    93dc:	02412483          	lw	s1,36(sp)
    93e0:	02012903          	lw	s2,32(sp)
    93e4:	01c12983          	lw	s3,28(sp)
    93e8:	40a00533          	neg	a0,a0
    93ec:	03010113          	addi	sp,sp,48
    93f0:	00008067          	ret

000093f4 <_read_sectors>:
    93f4:	fd010113          	addi	sp,sp,-48
    93f8:	01512a23          	sw	s5,20(sp)
    93fc:	0000cab7          	lui	s5,0xc
    9400:	01312e23          	sw	s3,28(sp)
    9404:	cc4ac983          	lbu	s3,-828(s5) # bcc4 <_fs>
    9408:	01612823          	sw	s6,16(sp)
    940c:	00058b13          	mv	s6,a1
    9410:	02912223          	sw	s1,36(sp)
    9414:	00098593          	mv	a1,s3
    9418:	00050493          	mv	s1,a0
    941c:	000b0513          	mv	a0,s6
    9420:	02112623          	sw	ra,44(sp)
    9424:	02812423          	sw	s0,40(sp)
    9428:	01412c23          	sw	s4,24(sp)
    942c:	00068413          	mv	s0,a3
    9430:	01712623          	sw	s7,12(sp)
    9434:	01812423          	sw	s8,8(sp)
    9438:	03212023          	sw	s2,32(sp)
    943c:	00060c13          	mv	s8,a2
    9440:	ffffd097          	auipc	ra,0xffffd
    9444:	710080e7          	jalr	1808(ra) # 6b50 <__udivsi3>
    9448:	00050a13          	mv	s4,a0
    944c:	00098593          	mv	a1,s3
    9450:	000b0513          	mv	a0,s6
    9454:	ffffd097          	auipc	ra,0xffffd
    9458:	744080e7          	jalr	1860(ra) # 6b98 <__umodsi3>
    945c:	00a407b3          	add	a5,s0,a0
    9460:	00050b93          	mv	s7,a0
    9464:	00f9fe63          	bgeu	s3,a5,9480 <_read_sectors+0x8c>
    9468:	000a0593          	mv	a1,s4
    946c:	00098513          	mv	a0,s3
    9470:	ffffe097          	auipc	ra,0xffffe
    9474:	f10080e7          	jalr	-240(ra) # 7380 <__mulsi3>
    9478:	416987b3          	sub	a5,s3,s6
    947c:	00f50433          	add	s0,a0,a5
    9480:	2284a903          	lw	s2,552(s1)
    9484:	07491863          	bne	s2,s4,94f4 <_read_sectors+0x100>
    9488:	22c4a583          	lw	a1,556(s1)
    948c:	fff00793          	li	a5,-1
    9490:	02f58663          	beq	a1,a5,94bc <_read_sectors+0xc8>
    9494:	cc4a8513          	addi	a0,s5,-828
    9498:	ffffe097          	auipc	ra,0xffffe
    949c:	24c080e7          	jalr	588(ra) # 76e4 <fatfs_lba_of_cluster>
    94a0:	017505b3          	add	a1,a0,s7
    94a4:	00040693          	mv	a3,s0
    94a8:	000c0613          	mv	a2,s8
    94ac:	cc4a8513          	addi	a0,s5,-828
    94b0:	ffffe097          	auipc	ra,0xffffe
    94b4:	280080e7          	jalr	640(ra) # 7730 <fatfs_sector_read>
    94b8:	00051463          	bnez	a0,94c0 <_read_sectors+0xcc>
    94bc:	00000413          	li	s0,0
    94c0:	02c12083          	lw	ra,44(sp)
    94c4:	00040513          	mv	a0,s0
    94c8:	02812403          	lw	s0,40(sp)
    94cc:	02412483          	lw	s1,36(sp)
    94d0:	02012903          	lw	s2,32(sp)
    94d4:	01c12983          	lw	s3,28(sp)
    94d8:	01812a03          	lw	s4,24(sp)
    94dc:	01412a83          	lw	s5,20(sp)
    94e0:	01012b03          	lw	s6,16(sp)
    94e4:	00c12b83          	lw	s7,12(sp)
    94e8:	00812c03          	lw	s8,8(sp)
    94ec:	03010113          	addi	sp,sp,48
    94f0:	00008067          	ret
    94f4:	033b6463          	bltu	s6,s3,951c <_read_sectors+0x128>
    94f8:	00190793          	addi	a5,s2,1
    94fc:	03479063          	bne	a5,s4,951c <_read_sectors+0x128>
    9500:	22c4a583          	lw	a1,556(s1)
    9504:	03496263          	bltu	s2,s4,9528 <_read_sectors+0x134>
    9508:	fff00793          	li	a5,-1
    950c:	faf588e3          	beq	a1,a5,94bc <_read_sectors+0xc8>
    9510:	22b4a623          	sw	a1,556(s1)
    9514:	2344a423          	sw	s4,552(s1)
    9518:	f7dff06f          	j	9494 <_read_sectors+0xa0>
    951c:	0044a583          	lw	a1,4(s1)
    9520:	00000913          	li	s2,0
    9524:	fe1ff06f          	j	9504 <_read_sectors+0x110>
    9528:	cc4a8513          	addi	a0,s5,-828
    952c:	fffff097          	auipc	ra,0xfffff
    9530:	230080e7          	jalr	560(ra) # 875c <fatfs_find_next_cluster>
    9534:	00050593          	mv	a1,a0
    9538:	00190913          	addi	s2,s2,1
    953c:	fc9ff06f          	j	9504 <_read_sectors+0x110>

00009540 <fatfs_set_fs_info_next_free_cluster>:
    9540:	03052783          	lw	a5,48(a0)
    9544:	0a078463          	beqz	a5,95ec <fatfs_set_fs_info_next_free_cluster+0xac>
    9548:	fe010113          	addi	sp,sp,-32
    954c:	01c52783          	lw	a5,28(a0)
    9550:	00912a23          	sw	s1,20(sp)
    9554:	00058493          	mv	s1,a1
    9558:	01855583          	lhu	a1,24(a0)
    955c:	00812c23          	sw	s0,24(sp)
    9560:	00112e23          	sw	ra,28(sp)
    9564:	00f585b3          	add	a1,a1,a5
    9568:	00050413          	mv	s0,a0
    956c:	ffffe097          	auipc	ra,0xffffe
    9570:	fcc080e7          	jalr	-52(ra) # 7538 <fatfs_fat_read_sector>
    9574:	00050593          	mv	a1,a0
    9578:	06050063          	beqz	a0,95d8 <fatfs_set_fs_info_next_free_cluster+0x98>
    957c:	20852783          	lw	a5,520(a0)
    9580:	0084d713          	srli	a4,s1,0x8
    9584:	00100613          	li	a2,1
    9588:	1e978623          	sb	s1,492(a5)
    958c:	20852783          	lw	a5,520(a0)
    9590:	1ee786a3          	sb	a4,493(a5)
    9594:	20852783          	lw	a5,520(a0)
    9598:	0104d713          	srli	a4,s1,0x10
    959c:	1ee78723          	sb	a4,494(a5)
    95a0:	20852783          	lw	a5,520(a0)
    95a4:	0184d713          	srli	a4,s1,0x18
    95a8:	1ee787a3          	sb	a4,495(a5)
    95ac:	03842783          	lw	a5,56(s0)
    95b0:	20c52223          	sw	a2,516(a0)
    95b4:	02942223          	sw	s1,36(s0)
    95b8:	00078a63          	beqz	a5,95cc <fatfs_set_fs_info_next_free_cluster+0x8c>
    95bc:	20052503          	lw	a0,512(a0)
    95c0:	00b12623          	sw	a1,12(sp)
    95c4:	000780e7          	jalr	a5
    95c8:	00c12583          	lw	a1,12(sp)
    95cc:	fff00793          	li	a5,-1
    95d0:	20f5a023          	sw	a5,512(a1)
    95d4:	2005a223          	sw	zero,516(a1)
    95d8:	01c12083          	lw	ra,28(sp)
    95dc:	01812403          	lw	s0,24(sp)
    95e0:	01412483          	lw	s1,20(sp)
    95e4:	02010113          	addi	sp,sp,32
    95e8:	00008067          	ret
    95ec:	00008067          	ret

000095f0 <fatfs_find_blank_cluster>:
    95f0:	fd010113          	addi	sp,sp,-48
    95f4:	01312e23          	sw	s3,28(sp)
    95f8:	100009b7          	lui	s3,0x10000
    95fc:	02912223          	sw	s1,36(sp)
    9600:	03212023          	sw	s2,32(sp)
    9604:	02112623          	sw	ra,44(sp)
    9608:	02812423          	sw	s0,40(sp)
    960c:	00050913          	mv	s2,a0
    9610:	00058493          	mv	s1,a1
    9614:	fff98993          	addi	s3,s3,-1 # fffffff <__stacktop+0xffeffff>
    9618:	03092783          	lw	a5,48(s2)
    961c:	0074d413          	srli	s0,s1,0x7
    9620:	00079463          	bnez	a5,9628 <fatfs_find_blank_cluster+0x38>
    9624:	0084d413          	srli	s0,s1,0x8
    9628:	02092783          	lw	a5,32(s2)
    962c:	0cf47863          	bgeu	s0,a5,96fc <fatfs_find_blank_cluster+0x10c>
    9630:	01492583          	lw	a1,20(s2)
    9634:	00090513          	mv	a0,s2
    9638:	00c12623          	sw	a2,12(sp)
    963c:	00b405b3          	add	a1,s0,a1
    9640:	ffffe097          	auipc	ra,0xffffe
    9644:	ef8080e7          	jalr	-264(ra) # 7538 <fatfs_fat_read_sector>
    9648:	0a050a63          	beqz	a0,96fc <fatfs_find_blank_cluster+0x10c>
    964c:	03092783          	lw	a5,48(s2)
    9650:	20852703          	lw	a4,520(a0)
    9654:	00c12603          	lw	a2,12(sp)
    9658:	04079a63          	bnez	a5,96ac <fatfs_find_blank_cluster+0xbc>
    965c:	00841413          	slli	s0,s0,0x8
    9660:	40848433          	sub	s0,s1,s0
    9664:	00141413          	slli	s0,s0,0x1
    9668:	01041413          	slli	s0,s0,0x10
    966c:	01045413          	srli	s0,s0,0x10
    9670:	00870733          	add	a4,a4,s0
    9674:	00174783          	lbu	a5,1(a4)
    9678:	00074703          	lbu	a4,0(a4)
    967c:	00879793          	slli	a5,a5,0x8
    9680:	00e787b3          	add	a5,a5,a4
    9684:	06079863          	bnez	a5,96f4 <fatfs_find_blank_cluster+0x104>
    9688:	00962023          	sw	s1,0(a2)
    968c:	00100513          	li	a0,1
    9690:	02c12083          	lw	ra,44(sp)
    9694:	02812403          	lw	s0,40(sp)
    9698:	02412483          	lw	s1,36(sp)
    969c:	02012903          	lw	s2,32(sp)
    96a0:	01c12983          	lw	s3,28(sp)
    96a4:	03010113          	addi	sp,sp,48
    96a8:	00008067          	ret
    96ac:	00741413          	slli	s0,s0,0x7
    96b0:	40848433          	sub	s0,s1,s0
    96b4:	00241413          	slli	s0,s0,0x2
    96b8:	01041413          	slli	s0,s0,0x10
    96bc:	01045413          	srli	s0,s0,0x10
    96c0:	00870733          	add	a4,a4,s0
    96c4:	00374783          	lbu	a5,3(a4)
    96c8:	00274683          	lbu	a3,2(a4)
    96cc:	01879793          	slli	a5,a5,0x18
    96d0:	01069693          	slli	a3,a3,0x10
    96d4:	00d787b3          	add	a5,a5,a3
    96d8:	00074683          	lbu	a3,0(a4)
    96dc:	00174703          	lbu	a4,1(a4)
    96e0:	00d787b3          	add	a5,a5,a3
    96e4:	00871713          	slli	a4,a4,0x8
    96e8:	00e787b3          	add	a5,a5,a4
    96ec:	0137f7b3          	and	a5,a5,s3
    96f0:	f95ff06f          	j	9684 <fatfs_find_blank_cluster+0x94>
    96f4:	00148493          	addi	s1,s1,1
    96f8:	f21ff06f          	j	9618 <fatfs_find_blank_cluster+0x28>
    96fc:	00000513          	li	a0,0
    9700:	f91ff06f          	j	9690 <fatfs_find_blank_cluster+0xa0>

00009704 <fatfs_fat_set_cluster>:
    9704:	03052783          	lw	a5,48(a0)
    9708:	fe010113          	addi	sp,sp,-32
    970c:	00812c23          	sw	s0,24(sp)
    9710:	00912a23          	sw	s1,20(sp)
    9714:	01212823          	sw	s2,16(sp)
    9718:	00112e23          	sw	ra,28(sp)
    971c:	00050913          	mv	s2,a0
    9720:	00058413          	mv	s0,a1
    9724:	0085d493          	srli	s1,a1,0x8
    9728:	00078463          	beqz	a5,9730 <fatfs_fat_set_cluster+0x2c>
    972c:	0075d493          	srli	s1,a1,0x7
    9730:	01492583          	lw	a1,20(s2)
    9734:	00090513          	mv	a0,s2
    9738:	00c12623          	sw	a2,12(sp)
    973c:	00b485b3          	add	a1,s1,a1
    9740:	ffffe097          	auipc	ra,0xffffe
    9744:	df8080e7          	jalr	-520(ra) # 7538 <fatfs_fat_read_sector>
    9748:	00050793          	mv	a5,a0
    974c:	00000513          	li	a0,0
    9750:	04078663          	beqz	a5,979c <fatfs_fat_set_cluster+0x98>
    9754:	03092683          	lw	a3,48(s2)
    9758:	2087a703          	lw	a4,520(a5)
    975c:	00c12603          	lw	a2,12(sp)
    9760:	04069a63          	bnez	a3,97b4 <fatfs_fat_set_cluster+0xb0>
    9764:	00849493          	slli	s1,s1,0x8
    9768:	40940433          	sub	s0,s0,s1
    976c:	00141413          	slli	s0,s0,0x1
    9770:	01041413          	slli	s0,s0,0x10
    9774:	01045413          	srli	s0,s0,0x10
    9778:	00870733          	add	a4,a4,s0
    977c:	00c70023          	sb	a2,0(a4)
    9780:	2087a703          	lw	a4,520(a5)
    9784:	00865613          	srli	a2,a2,0x8
    9788:	00870733          	add	a4,a4,s0
    978c:	00c700a3          	sb	a2,1(a4)
    9790:	00100713          	li	a4,1
    9794:	20e7a223          	sw	a4,516(a5)
    9798:	00100513          	li	a0,1
    979c:	01c12083          	lw	ra,28(sp)
    97a0:	01812403          	lw	s0,24(sp)
    97a4:	01412483          	lw	s1,20(sp)
    97a8:	01012903          	lw	s2,16(sp)
    97ac:	02010113          	addi	sp,sp,32
    97b0:	00008067          	ret
    97b4:	00749493          	slli	s1,s1,0x7
    97b8:	40940433          	sub	s0,s0,s1
    97bc:	00241413          	slli	s0,s0,0x2
    97c0:	01041413          	slli	s0,s0,0x10
    97c4:	01045413          	srli	s0,s0,0x10
    97c8:	00870733          	add	a4,a4,s0
    97cc:	00c70023          	sb	a2,0(a4)
    97d0:	2087a703          	lw	a4,520(a5)
    97d4:	00865693          	srli	a3,a2,0x8
    97d8:	00870733          	add	a4,a4,s0
    97dc:	00d700a3          	sb	a3,1(a4)
    97e0:	2087a703          	lw	a4,520(a5)
    97e4:	01065693          	srli	a3,a2,0x10
    97e8:	01865613          	srli	a2,a2,0x18
    97ec:	00870733          	add	a4,a4,s0
    97f0:	00d70123          	sb	a3,2(a4)
    97f4:	2087a703          	lw	a4,520(a5)
    97f8:	00870733          	add	a4,a4,s0
    97fc:	00c701a3          	sb	a2,3(a4)
    9800:	f91ff06f          	j	9790 <fatfs_fat_set_cluster+0x8c>

00009804 <fatfs_free_cluster_chain>:
    9804:	fe010113          	addi	sp,sp,-32
    9808:	00812c23          	sw	s0,24(sp)
    980c:	00912a23          	sw	s1,20(sp)
    9810:	00112e23          	sw	ra,28(sp)
    9814:	01212823          	sw	s2,16(sp)
    9818:	00050493          	mv	s1,a0
    981c:	ffd00413          	li	s0,-3
    9820:	fff58793          	addi	a5,a1,-1
    9824:	02f47063          	bgeu	s0,a5,9844 <fatfs_free_cluster_chain+0x40>
    9828:	01c12083          	lw	ra,28(sp)
    982c:	01812403          	lw	s0,24(sp)
    9830:	01412483          	lw	s1,20(sp)
    9834:	01012903          	lw	s2,16(sp)
    9838:	00100513          	li	a0,1
    983c:	02010113          	addi	sp,sp,32
    9840:	00008067          	ret
    9844:	00048513          	mv	a0,s1
    9848:	00b12623          	sw	a1,12(sp)
    984c:	fffff097          	auipc	ra,0xfffff
    9850:	f10080e7          	jalr	-240(ra) # 875c <fatfs_find_next_cluster>
    9854:	00c12583          	lw	a1,12(sp)
    9858:	00050913          	mv	s2,a0
    985c:	00000613          	li	a2,0
    9860:	00048513          	mv	a0,s1
    9864:	00000097          	auipc	ra,0x0
    9868:	ea0080e7          	jalr	-352(ra) # 9704 <fatfs_fat_set_cluster>
    986c:	00090593          	mv	a1,s2
    9870:	fb1ff06f          	j	9820 <fatfs_free_cluster_chain+0x1c>

00009874 <fatfs_fat_add_cluster_to_chain>:
    9874:	fd010113          	addi	sp,sp,-48
    9878:	02912223          	sw	s1,36(sp)
    987c:	02112623          	sw	ra,44(sp)
    9880:	02812423          	sw	s0,40(sp)
    9884:	03212023          	sw	s2,32(sp)
    9888:	01312e23          	sw	s3,28(sp)
    988c:	fff00493          	li	s1,-1
    9890:	02959263          	bne	a1,s1,98b4 <fatfs_fat_add_cluster_to_chain+0x40>
    9894:	00000513          	li	a0,0
    9898:	02c12083          	lw	ra,44(sp)
    989c:	02812403          	lw	s0,40(sp)
    98a0:	02412483          	lw	s1,36(sp)
    98a4:	02012903          	lw	s2,32(sp)
    98a8:	01c12983          	lw	s3,28(sp)
    98ac:	03010113          	addi	sp,sp,48
    98b0:	00008067          	ret
    98b4:	00050913          	mv	s2,a0
    98b8:	00058413          	mv	s0,a1
    98bc:	00060993          	mv	s3,a2
    98c0:	00040593          	mv	a1,s0
    98c4:	00090513          	mv	a0,s2
    98c8:	00812623          	sw	s0,12(sp)
    98cc:	fffff097          	auipc	ra,0xfffff
    98d0:	e90080e7          	jalr	-368(ra) # 875c <fatfs_find_next_cluster>
    98d4:	00050413          	mv	s0,a0
    98d8:	fa050ee3          	beqz	a0,9894 <fatfs_fat_add_cluster_to_chain+0x20>
    98dc:	00c12583          	lw	a1,12(sp)
    98e0:	fe9510e3          	bne	a0,s1,98c0 <fatfs_fat_add_cluster_to_chain+0x4c>
    98e4:	00098613          	mv	a2,s3
    98e8:	00090513          	mv	a0,s2
    98ec:	00000097          	auipc	ra,0x0
    98f0:	e18080e7          	jalr	-488(ra) # 9704 <fatfs_fat_set_cluster>
    98f4:	00040613          	mv	a2,s0
    98f8:	00098593          	mv	a1,s3
    98fc:	00090513          	mv	a0,s2
    9900:	00000097          	auipc	ra,0x0
    9904:	e04080e7          	jalr	-508(ra) # 9704 <fatfs_fat_set_cluster>
    9908:	00100513          	li	a0,1
    990c:	f8dff06f          	j	9898 <fatfs_fat_add_cluster_to_chain+0x24>

00009910 <fatfs_add_free_space>:
    9910:	02452783          	lw	a5,36(a0)
    9914:	fd010113          	addi	sp,sp,-48
    9918:	02812423          	sw	s0,40(sp)
    991c:	01312e23          	sw	s3,28(sp)
    9920:	01412c23          	sw	s4,24(sp)
    9924:	0005a983          	lw	s3,0(a1)
    9928:	01512a23          	sw	s5,20(sp)
    992c:	00058a13          	mv	s4,a1
    9930:	02112623          	sw	ra,44(sp)
    9934:	02912223          	sw	s1,36(sp)
    9938:	03212023          	sw	s2,32(sp)
    993c:	fff00593          	li	a1,-1
    9940:	00050413          	mv	s0,a0
    9944:	00060a93          	mv	s5,a2
    9948:	00b78663          	beq	a5,a1,9954 <fatfs_add_free_space+0x44>
    994c:	00000097          	auipc	ra,0x0
    9950:	bf4080e7          	jalr	-1036(ra) # 9540 <fatfs_set_fs_info_next_free_cluster>
    9954:	00000493          	li	s1,0
    9958:	03549663          	bne	s1,s5,9984 <fatfs_add_free_space+0x74>
    995c:	00100513          	li	a0,1
    9960:	02c12083          	lw	ra,44(sp)
    9964:	02812403          	lw	s0,40(sp)
    9968:	02412483          	lw	s1,36(sp)
    996c:	02012903          	lw	s2,32(sp)
    9970:	01c12983          	lw	s3,28(sp)
    9974:	01812a03          	lw	s4,24(sp)
    9978:	01412a83          	lw	s5,20(sp)
    997c:	03010113          	addi	sp,sp,48
    9980:	00008067          	ret
    9984:	00842583          	lw	a1,8(s0)
    9988:	00c10613          	addi	a2,sp,12
    998c:	00040513          	mv	a0,s0
    9990:	00000097          	auipc	ra,0x0
    9994:	c60080e7          	jalr	-928(ra) # 95f0 <fatfs_find_blank_cluster>
    9998:	fc0504e3          	beqz	a0,9960 <fatfs_add_free_space+0x50>
    999c:	00c12903          	lw	s2,12(sp)
    99a0:	00098593          	mv	a1,s3
    99a4:	00040513          	mv	a0,s0
    99a8:	00090613          	mv	a2,s2
    99ac:	00000097          	auipc	ra,0x0
    99b0:	d58080e7          	jalr	-680(ra) # 9704 <fatfs_fat_set_cluster>
    99b4:	fff00613          	li	a2,-1
    99b8:	00090593          	mv	a1,s2
    99bc:	00040513          	mv	a0,s0
    99c0:	00000097          	auipc	ra,0x0
    99c4:	d44080e7          	jalr	-700(ra) # 9704 <fatfs_fat_set_cluster>
    99c8:	00049463          	bnez	s1,99d0 <fatfs_add_free_space+0xc0>
    99cc:	012a2023          	sw	s2,0(s4)
    99d0:	00148493          	addi	s1,s1,1
    99d4:	00090993          	mv	s3,s2
    99d8:	f81ff06f          	j	9958 <fatfs_add_free_space+0x48>

000099dc <_write_sectors>:
    99dc:	fb010113          	addi	sp,sp,-80
    99e0:	03512a23          	sw	s5,52(sp)
    99e4:	0000cab7          	lui	s5,0xc
    99e8:	04112623          	sw	ra,76(sp)
    99ec:	04812423          	sw	s0,72(sp)
    99f0:	04912223          	sw	s1,68(sp)
    99f4:	03412c23          	sw	s4,56(sp)
    99f8:	03612823          	sw	s6,48(sp)
    99fc:	03712623          	sw	s7,44(sp)
    9a00:	03812423          	sw	s8,40(sp)
    9a04:	03912223          	sw	s9,36(sp)
    9a08:	03a12023          	sw	s10,32(sp)
    9a0c:	05212023          	sw	s2,64(sp)
    9a10:	03312e23          	sw	s3,60(sp)
    9a14:	cc4a8b93          	addi	s7,s5,-828 # bcc4 <_fs>
    9a18:	000bc983          	lbu	s3,0(s7)
    9a1c:	00058b13          	mv	s6,a1
    9a20:	fff00793          	li	a5,-1
    9a24:	00098593          	mv	a1,s3
    9a28:	00050493          	mv	s1,a0
    9a2c:	000b0513          	mv	a0,s6
    9a30:	00068c13          	mv	s8,a3
    9a34:	00f12e23          	sw	a5,28(sp)
    9a38:	00060d13          	mv	s10,a2
    9a3c:	ffffd097          	auipc	ra,0xffffd
    9a40:	114080e7          	jalr	276(ra) # 6b50 <__udivsi3>
    9a44:	00050a13          	mv	s4,a0
    9a48:	00098593          	mv	a1,s3
    9a4c:	000b0513          	mv	a0,s6
    9a50:	ffffd097          	auipc	ra,0xffffd
    9a54:	148080e7          	jalr	328(ra) # 6b98 <__umodsi3>
    9a58:	00ac07b3          	add	a5,s8,a0
    9a5c:	00050c93          	mv	s9,a0
    9a60:	000c0413          	mv	s0,s8
    9a64:	00f9fe63          	bgeu	s3,a5,9a80 <_write_sectors+0xa4>
    9a68:	000a0593          	mv	a1,s4
    9a6c:	00098513          	mv	a0,s3
    9a70:	ffffe097          	auipc	ra,0xffffe
    9a74:	910080e7          	jalr	-1776(ra) # 7380 <__mulsi3>
    9a78:	416987b3          	sub	a5,s3,s6
    9a7c:	00f50433          	add	s0,a0,a5
    9a80:	2284a903          	lw	s2,552(s1)
    9a84:	03491a63          	bne	s2,s4,9ab8 <_write_sectors+0xdc>
    9a88:	22c4a583          	lw	a1,556(s1)
    9a8c:	cc4a8513          	addi	a0,s5,-828
    9a90:	ffffe097          	auipc	ra,0xffffe
    9a94:	c54080e7          	jalr	-940(ra) # 76e4 <fatfs_lba_of_cluster>
    9a98:	019505b3          	add	a1,a0,s9
    9a9c:	00040693          	mv	a3,s0
    9aa0:	000d0613          	mv	a2,s10
    9aa4:	cc4a8513          	addi	a0,s5,-828
    9aa8:	ffffe097          	auipc	ra,0xffffe
    9aac:	ca0080e7          	jalr	-864(ra) # 7748 <fatfs_sector_write>
    9ab0:	04050a63          	beqz	a0,9b04 <_write_sectors+0x128>
    9ab4:	0540006f          	j	9b08 <_write_sectors+0x12c>
    9ab8:	093b6663          	bltu	s6,s3,9b44 <_write_sectors+0x168>
    9abc:	00190793          	addi	a5,s2,1
    9ac0:	09479263          	bne	a5,s4,9b44 <_write_sectors+0x168>
    9ac4:	22c4a583          	lw	a1,556(s1)
    9ac8:	fff00b13          	li	s6,-1
    9acc:	09496263          	bltu	s2,s4,9b50 <_write_sectors+0x174>
    9ad0:	fff00793          	li	a5,-1
    9ad4:	0af59463          	bne	a1,a5,9b7c <_write_sectors+0x1a0>
    9ad8:	000bc583          	lbu	a1,0(s7)
    9adc:	fff58513          	addi	a0,a1,-1
    9ae0:	01850533          	add	a0,a0,s8
    9ae4:	ffffd097          	auipc	ra,0xffffd
    9ae8:	06c080e7          	jalr	108(ra) # 6b50 <__udivsi3>
    9aec:	00050613          	mv	a2,a0
    9af0:	01c10593          	addi	a1,sp,28
    9af4:	000b8513          	mv	a0,s7
    9af8:	00000097          	auipc	ra,0x0
    9afc:	e18080e7          	jalr	-488(ra) # 9910 <fatfs_add_free_space>
    9b00:	06051c63          	bnez	a0,9b78 <_write_sectors+0x19c>
    9b04:	00000413          	li	s0,0
    9b08:	04c12083          	lw	ra,76(sp)
    9b0c:	00040513          	mv	a0,s0
    9b10:	04812403          	lw	s0,72(sp)
    9b14:	04412483          	lw	s1,68(sp)
    9b18:	04012903          	lw	s2,64(sp)
    9b1c:	03c12983          	lw	s3,60(sp)
    9b20:	03812a03          	lw	s4,56(sp)
    9b24:	03412a83          	lw	s5,52(sp)
    9b28:	03012b03          	lw	s6,48(sp)
    9b2c:	02c12b83          	lw	s7,44(sp)
    9b30:	02812c03          	lw	s8,40(sp)
    9b34:	02412c83          	lw	s9,36(sp)
    9b38:	02012d03          	lw	s10,32(sp)
    9b3c:	05010113          	addi	sp,sp,80
    9b40:	00008067          	ret
    9b44:	0044a583          	lw	a1,4(s1)
    9b48:	00000913          	li	s2,0
    9b4c:	f7dff06f          	j	9ac8 <_write_sectors+0xec>
    9b50:	cc4a8513          	addi	a0,s5,-828
    9b54:	00b12623          	sw	a1,12(sp)
    9b58:	fffff097          	auipc	ra,0xfffff
    9b5c:	c04080e7          	jalr	-1020(ra) # 875c <fatfs_find_next_cluster>
    9b60:	00c12583          	lw	a1,12(sp)
    9b64:	00b12e23          	sw	a1,28(sp)
    9b68:	f76508e3          	beq	a0,s6,9ad8 <_write_sectors+0xfc>
    9b6c:	00190913          	addi	s2,s2,1
    9b70:	00050593          	mv	a1,a0
    9b74:	f59ff06f          	j	9acc <_write_sectors+0xf0>
    9b78:	01c12583          	lw	a1,28(sp)
    9b7c:	22b4a623          	sw	a1,556(s1)
    9b80:	2344a423          	sw	s4,552(s1)
    9b84:	f09ff06f          	j	9a8c <_write_sectors+0xb0>

00009b88 <fl_fflush>:
    9b88:	0000b7b7          	lui	a5,0xb
    9b8c:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    9b90:	ff010113          	addi	sp,sp,-16
    9b94:	00812423          	sw	s0,8(sp)
    9b98:	00112623          	sw	ra,12(sp)
    9b9c:	00912223          	sw	s1,4(sp)
    9ba0:	00050413          	mv	s0,a0
    9ba4:	00079663          	bnez	a5,9bb0 <fl_fflush+0x28>
    9ba8:	ffffe097          	auipc	ra,0xffffe
    9bac:	c6c080e7          	jalr	-916(ra) # 7814 <fl_init>
    9bb0:	04040663          	beqz	s0,9bfc <fl_fflush+0x74>
    9bb4:	0000c4b7          	lui	s1,0xc
    9bb8:	cc448493          	addi	s1,s1,-828 # bcc4 <_fs>
    9bbc:	03c4a783          	lw	a5,60(s1)
    9bc0:	00078463          	beqz	a5,9bc8 <fl_fflush+0x40>
    9bc4:	000780e7          	jalr	a5
    9bc8:	43442783          	lw	a5,1076(s0)
    9bcc:	02078263          	beqz	a5,9bf0 <fl_fflush+0x68>
    9bd0:	43042583          	lw	a1,1072(s0)
    9bd4:	00100693          	li	a3,1
    9bd8:	23040613          	addi	a2,s0,560
    9bdc:	00040513          	mv	a0,s0
    9be0:	00000097          	auipc	ra,0x0
    9be4:	dfc080e7          	jalr	-516(ra) # 99dc <_write_sectors>
    9be8:	00050463          	beqz	a0,9bf0 <fl_fflush+0x68>
    9bec:	42042a23          	sw	zero,1076(s0)
    9bf0:	0404a783          	lw	a5,64(s1)
    9bf4:	00078463          	beqz	a5,9bfc <fl_fflush+0x74>
    9bf8:	000780e7          	jalr	a5
    9bfc:	00c12083          	lw	ra,12(sp)
    9c00:	00812403          	lw	s0,8(sp)
    9c04:	00412483          	lw	s1,4(sp)
    9c08:	00000513          	li	a0,0
    9c0c:	01010113          	addi	sp,sp,16
    9c10:	00008067          	ret

00009c14 <fl_fclose>:
    9c14:	0000b7b7          	lui	a5,0xb
    9c18:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    9c1c:	ff010113          	addi	sp,sp,-16
    9c20:	00812423          	sw	s0,8(sp)
    9c24:	00112623          	sw	ra,12(sp)
    9c28:	00912223          	sw	s1,4(sp)
    9c2c:	01212023          	sw	s2,0(sp)
    9c30:	00050413          	mv	s0,a0
    9c34:	00079663          	bnez	a5,9c40 <fl_fclose+0x2c>
    9c38:	ffffe097          	auipc	ra,0xffffe
    9c3c:	bdc080e7          	jalr	-1060(ra) # 7814 <fl_init>
    9c40:	08040c63          	beqz	s0,9cd8 <fl_fclose+0xc4>
    9c44:	0000c4b7          	lui	s1,0xc
    9c48:	cc448913          	addi	s2,s1,-828 # bcc4 <_fs>
    9c4c:	03c92783          	lw	a5,60(s2)
    9c50:	00078463          	beqz	a5,9c58 <fl_fclose+0x44>
    9c54:	000780e7          	jalr	a5
    9c58:	00040513          	mv	a0,s0
    9c5c:	00000097          	auipc	ra,0x0
    9c60:	f2c080e7          	jalr	-212(ra) # 9b88 <fl_fflush>
    9c64:	01042783          	lw	a5,16(s0)
    9c68:	00078e63          	beqz	a5,9c84 <fl_fclose+0x70>
    9c6c:	00c42683          	lw	a3,12(s0)
    9c70:	00042583          	lw	a1,0(s0)
    9c74:	21c40613          	addi	a2,s0,540
    9c78:	cc448513          	addi	a0,s1,-828
    9c7c:	fffff097          	auipc	ra,0xfffff
    9c80:	338080e7          	jalr	824(ra) # 8fb4 <fatfs_update_file_length>
    9c84:	fff00793          	li	a5,-1
    9c88:	42f42823          	sw	a5,1072(s0)
    9c8c:	00040513          	mv	a0,s0
    9c90:	00042423          	sw	zero,8(s0)
    9c94:	00042623          	sw	zero,12(s0)
    9c98:	00042223          	sw	zero,4(s0)
    9c9c:	42042a23          	sw	zero,1076(s0)
    9ca0:	00042823          	sw	zero,16(s0)
    9ca4:	ffffe097          	auipc	ra,0xffffe
    9ca8:	9f8080e7          	jalr	-1544(ra) # 769c <_free_file>
    9cac:	cc448513          	addi	a0,s1,-828
    9cb0:	fffff097          	auipc	ra,0xfffff
    9cb4:	a54080e7          	jalr	-1452(ra) # 8704 <fatfs_fat_purge>
    9cb8:	04092783          	lw	a5,64(s2)
    9cbc:	00078e63          	beqz	a5,9cd8 <fl_fclose+0xc4>
    9cc0:	00812403          	lw	s0,8(sp)
    9cc4:	00c12083          	lw	ra,12(sp)
    9cc8:	00412483          	lw	s1,4(sp)
    9ccc:	00012903          	lw	s2,0(sp)
    9cd0:	01010113          	addi	sp,sp,16
    9cd4:	00078067          	jr	a5
    9cd8:	00c12083          	lw	ra,12(sp)
    9cdc:	00812403          	lw	s0,8(sp)
    9ce0:	00412483          	lw	s1,4(sp)
    9ce4:	00012903          	lw	s2,0(sp)
    9ce8:	01010113          	addi	sp,sp,16
    9cec:	00008067          	ret

00009cf0 <fl_fread>:
    9cf0:	0000b7b7          	lui	a5,0xb
    9cf4:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    9cf8:	fc010113          	addi	sp,sp,-64
    9cfc:	02812c23          	sw	s0,56(sp)
    9d00:	03512223          	sw	s5,36(sp)
    9d04:	02112e23          	sw	ra,60(sp)
    9d08:	02912a23          	sw	s1,52(sp)
    9d0c:	03212823          	sw	s2,48(sp)
    9d10:	03312623          	sw	s3,44(sp)
    9d14:	03412423          	sw	s4,40(sp)
    9d18:	03612023          	sw	s6,32(sp)
    9d1c:	01712e23          	sw	s7,28(sp)
    9d20:	01812c23          	sw	s8,24(sp)
    9d24:	01912a23          	sw	s9,20(sp)
    9d28:	00050a93          	mv	s5,a0
    9d2c:	00068413          	mv	s0,a3
    9d30:	00058513          	mv	a0,a1
    9d34:	00079e63          	bnez	a5,9d50 <fl_fread+0x60>
    9d38:	00c12623          	sw	a2,12(sp)
    9d3c:	00b12423          	sw	a1,8(sp)
    9d40:	ffffe097          	auipc	ra,0xffffe
    9d44:	ad4080e7          	jalr	-1324(ra) # 7814 <fl_init>
    9d48:	00c12603          	lw	a2,12(sp)
    9d4c:	00812503          	lw	a0,8(sp)
    9d50:	14040e63          	beqz	s0,9eac <fl_fread+0x1bc>
    9d54:	140a8c63          	beqz	s5,9eac <fl_fread+0x1bc>
    9d58:	43844783          	lbu	a5,1080(s0)
    9d5c:	fff00493          	li	s1,-1
    9d60:	0017f793          	andi	a5,a5,1
    9d64:	04078863          	beqz	a5,9db4 <fl_fread+0xc4>
    9d68:	00060593          	mv	a1,a2
    9d6c:	ffffd097          	auipc	ra,0xffffd
    9d70:	614080e7          	jalr	1556(ra) # 7380 <__mulsi3>
    9d74:	00050493          	mv	s1,a0
    9d78:	02050e63          	beqz	a0,9db4 <fl_fread+0xc4>
    9d7c:	00842583          	lw	a1,8(s0)
    9d80:	00c42783          	lw	a5,12(s0)
    9d84:	12f5f463          	bgeu	a1,a5,9eac <fl_fread+0x1bc>
    9d88:	00b50733          	add	a4,a0,a1
    9d8c:	00e7f463          	bgeu	a5,a4,9d94 <fl_fread+0xa4>
    9d90:	40b784b3          	sub	s1,a5,a1
    9d94:	0095da13          	srli	s4,a1,0x9
    9d98:	1ff5f913          	andi	s2,a1,511
    9d9c:	00000993          	li	s3,0
    9da0:	23040b13          	addi	s6,s0,560
    9da4:	20000b93          	li	s7,512
    9da8:	1ff00c13          	li	s8,511
    9dac:	0499c063          	blt	s3,s1,9dec <fl_fread+0xfc>
    9db0:	00098493          	mv	s1,s3
    9db4:	03c12083          	lw	ra,60(sp)
    9db8:	03812403          	lw	s0,56(sp)
    9dbc:	03012903          	lw	s2,48(sp)
    9dc0:	02c12983          	lw	s3,44(sp)
    9dc4:	02812a03          	lw	s4,40(sp)
    9dc8:	02412a83          	lw	s5,36(sp)
    9dcc:	02012b03          	lw	s6,32(sp)
    9dd0:	01c12b83          	lw	s7,28(sp)
    9dd4:	01812c03          	lw	s8,24(sp)
    9dd8:	01412c83          	lw	s9,20(sp)
    9ddc:	00048513          	mv	a0,s1
    9de0:	03412483          	lw	s1,52(sp)
    9de4:	04010113          	addi	sp,sp,64
    9de8:	00008067          	ret
    9dec:	04091663          	bnez	s2,9e38 <fl_fread+0x148>
    9df0:	413486b3          	sub	a3,s1,s3
    9df4:	04dc5263          	bge	s8,a3,9e38 <fl_fread+0x148>
    9df8:	4096d693          	srai	a3,a3,0x9
    9dfc:	013a8633          	add	a2,s5,s3
    9e00:	000a0593          	mv	a1,s4
    9e04:	00040513          	mv	a0,s0
    9e08:	fffff097          	auipc	ra,0xfffff
    9e0c:	5ec080e7          	jalr	1516(ra) # 93f4 <_read_sectors>
    9e10:	fa0500e3          	beqz	a0,9db0 <fl_fread+0xc0>
    9e14:	00951c93          	slli	s9,a0,0x9
    9e18:	000c8613          	mv	a2,s9
    9e1c:	00aa0a33          	add	s4,s4,a0
    9e20:	00842783          	lw	a5,8(s0)
    9e24:	00c989b3          	add	s3,s3,a2
    9e28:	00000913          	li	s2,0
    9e2c:	019787b3          	add	a5,a5,s9
    9e30:	00f42423          	sw	a5,8(s0)
    9e34:	f79ff06f          	j	9dac <fl_fread+0xbc>
    9e38:	43042783          	lw	a5,1072(s0)
    9e3c:	03478e63          	beq	a5,s4,9e78 <fl_fread+0x188>
    9e40:	43442783          	lw	a5,1076(s0)
    9e44:	00078863          	beqz	a5,9e54 <fl_fread+0x164>
    9e48:	00040513          	mv	a0,s0
    9e4c:	00000097          	auipc	ra,0x0
    9e50:	d3c080e7          	jalr	-708(ra) # 9b88 <fl_fflush>
    9e54:	00100693          	li	a3,1
    9e58:	000b0613          	mv	a2,s6
    9e5c:	000a0593          	mv	a1,s4
    9e60:	00040513          	mv	a0,s0
    9e64:	fffff097          	auipc	ra,0xfffff
    9e68:	590080e7          	jalr	1424(ra) # 93f4 <_read_sectors>
    9e6c:	f40502e3          	beqz	a0,9db0 <fl_fread+0xc0>
    9e70:	43442823          	sw	s4,1072(s0)
    9e74:	42042a23          	sw	zero,1076(s0)
    9e78:	412b87b3          	sub	a5,s7,s2
    9e7c:	41348633          	sub	a2,s1,s3
    9e80:	00c7d463          	bge	a5,a2,9e88 <fl_fread+0x198>
    9e84:	00078613          	mv	a2,a5
    9e88:	012b05b3          	add	a1,s6,s2
    9e8c:	013a8533          	add	a0,s5,s3
    9e90:	00060c93          	mv	s9,a2
    9e94:	00c12423          	sw	a2,8(sp)
    9e98:	ffffd097          	auipc	ra,0xffffd
    9e9c:	d80080e7          	jalr	-640(ra) # 6c18 <memcpy>
    9ea0:	00812603          	lw	a2,8(sp)
    9ea4:	001a0a13          	addi	s4,s4,1
    9ea8:	f79ff06f          	j	9e20 <fl_fread+0x130>
    9eac:	fff00493          	li	s1,-1
    9eb0:	f05ff06f          	j	9db4 <fl_fread+0xc4>

00009eb4 <fatfs_allocate_free_space>:
    9eb4:	fd010113          	addi	sp,sp,-48
    9eb8:	02112623          	sw	ra,44(sp)
    9ebc:	02812423          	sw	s0,40(sp)
    9ec0:	02912223          	sw	s1,36(sp)
    9ec4:	03212023          	sw	s2,32(sp)
    9ec8:	01312e23          	sw	s3,28(sp)
    9ecc:	01412c23          	sw	s4,24(sp)
    9ed0:	01512a23          	sw	s5,20(sp)
    9ed4:	02069863          	bnez	a3,9f04 <fatfs_allocate_free_space+0x50>
    9ed8:	00000413          	li	s0,0
    9edc:	02c12083          	lw	ra,44(sp)
    9ee0:	00040513          	mv	a0,s0
    9ee4:	02812403          	lw	s0,40(sp)
    9ee8:	02412483          	lw	s1,36(sp)
    9eec:	02012903          	lw	s2,32(sp)
    9ef0:	01c12983          	lw	s3,28(sp)
    9ef4:	01812a03          	lw	s4,24(sp)
    9ef8:	01412a83          	lw	s5,20(sp)
    9efc:	03010113          	addi	sp,sp,48
    9f00:	00008067          	ret
    9f04:	02452783          	lw	a5,36(a0)
    9f08:	00058a13          	mv	s4,a1
    9f0c:	fff00593          	li	a1,-1
    9f10:	00050493          	mv	s1,a0
    9f14:	00068913          	mv	s2,a3
    9f18:	00060993          	mv	s3,a2
    9f1c:	00b78663          	beq	a5,a1,9f28 <fatfs_allocate_free_space+0x74>
    9f20:	fffff097          	auipc	ra,0xfffff
    9f24:	620080e7          	jalr	1568(ra) # 9540 <fatfs_set_fs_info_next_free_cluster>
    9f28:	0004c783          	lbu	a5,0(s1)
    9f2c:	00090513          	mv	a0,s2
    9f30:	00979a93          	slli	s5,a5,0x9
    9f34:	000a8593          	mv	a1,s5
    9f38:	ffffd097          	auipc	ra,0xffffd
    9f3c:	c18080e7          	jalr	-1000(ra) # 6b50 <__udivsi3>
    9f40:	00050413          	mv	s0,a0
    9f44:	00050593          	mv	a1,a0
    9f48:	000a8513          	mv	a0,s5
    9f4c:	ffffd097          	auipc	ra,0xffffd
    9f50:	434080e7          	jalr	1076(ra) # 7380 <__mulsi3>
    9f54:	41250533          	sub	a0,a0,s2
    9f58:	00a03533          	snez	a0,a0
    9f5c:	00a40933          	add	s2,s0,a0
    9f60:	040a0463          	beqz	s4,9fa8 <fatfs_allocate_free_space+0xf4>
    9f64:	0084a583          	lw	a1,8(s1)
    9f68:	00c10613          	addi	a2,sp,12
    9f6c:	00048513          	mv	a0,s1
    9f70:	fffff097          	auipc	ra,0xfffff
    9f74:	680080e7          	jalr	1664(ra) # 95f0 <fatfs_find_blank_cluster>
    9f78:	00050413          	mv	s0,a0
    9f7c:	f4050ee3          	beqz	a0,9ed8 <fatfs_allocate_free_space+0x24>
    9f80:	00100793          	li	a5,1
    9f84:	02f91663          	bne	s2,a5,9fb0 <fatfs_allocate_free_space+0xfc>
    9f88:	00c12903          	lw	s2,12(sp)
    9f8c:	fff00613          	li	a2,-1
    9f90:	00048513          	mv	a0,s1
    9f94:	00090593          	mv	a1,s2
    9f98:	fffff097          	auipc	ra,0xfffff
    9f9c:	76c080e7          	jalr	1900(ra) # 9704 <fatfs_fat_set_cluster>
    9fa0:	0129a023          	sw	s2,0(s3)
    9fa4:	f39ff06f          	j	9edc <fatfs_allocate_free_space+0x28>
    9fa8:	0009a783          	lw	a5,0(s3)
    9fac:	00f12623          	sw	a5,12(sp)
    9fb0:	00090613          	mv	a2,s2
    9fb4:	00c10593          	addi	a1,sp,12
    9fb8:	00048513          	mv	a0,s1
    9fbc:	00000097          	auipc	ra,0x0
    9fc0:	954080e7          	jalr	-1708(ra) # 9910 <fatfs_add_free_space>
    9fc4:	00050413          	mv	s0,a0
    9fc8:	f15ff06f          	j	9edc <fatfs_allocate_free_space+0x28>

00009fcc <fatfs_add_file_entry>:
    9fcc:	03852883          	lw	a7,56(a0)
    9fd0:	30088e63          	beqz	a7,a2ec <fatfs_add_file_entry+0x320>
    9fd4:	f8010113          	addi	sp,sp,-128
    9fd8:	06812c23          	sw	s0,120(sp)
    9fdc:	00050413          	mv	s0,a0
    9fe0:	00060513          	mv	a0,a2
    9fe4:	06912a23          	sw	s1,116(sp)
    9fe8:	07512223          	sw	s5,100(sp)
    9fec:	00f12c23          	sw	a5,24(sp)
    9ff0:	00e12a23          	sw	a4,20(sp)
    9ff4:	06112e23          	sw	ra,124(sp)
    9ff8:	07212823          	sw	s2,112(sp)
    9ffc:	07312623          	sw	s3,108(sp)
    a000:	07412423          	sw	s4,104(sp)
    a004:	07612023          	sw	s6,96(sp)
    a008:	05712e23          	sw	s7,92(sp)
    a00c:	05812c23          	sw	s8,88(sp)
    a010:	05912a23          	sw	s9,84(sp)
    a014:	05a12823          	sw	s10,80(sp)
    a018:	05b12623          	sw	s11,76(sp)
    a01c:	01012e23          	sw	a6,28(sp)
    a020:	00068a93          	mv	s5,a3
    a024:	00c12823          	sw	a2,16(sp)
    a028:	00b12423          	sw	a1,8(sp)
    a02c:	ffffe097          	auipc	ra,0xffffe
    a030:	a48080e7          	jalr	-1464(ra) # 7a74 <fatfs_lfn_entries_required>
    a034:	00150713          	addi	a4,a0,1
    a038:	00100793          	li	a5,1
    a03c:	00050493          	mv	s1,a0
    a040:	2ae7f263          	bgeu	a5,a4,a2e4 <fatfs_add_file_entry+0x318>
    a044:	00000a13          	li	s4,0
    a048:	00000993          	li	s3,0
    a04c:	00000913          	li	s2,0
    a050:	00000c93          	li	s9,0
    a054:	00000b13          	li	s6,0
    a058:	01000c13          	li	s8,16
    a05c:	00812583          	lw	a1,8(sp)
    a060:	00000693          	li	a3,0
    a064:	000b0613          	mv	a2,s6
    a068:	00040513          	mv	a0,s0
    a06c:	000b0b93          	mv	s7,s6
    a070:	ffffe097          	auipc	ra,0xffffe
    a074:	7f4080e7          	jalr	2036(ra) # 8864 <fatfs_sector_reader>
    a078:	18050463          	beqz	a0,a200 <fatfs_add_file_entry+0x234>
    a07c:	001b0b13          	addi	s6,s6,1
    a080:	04440793          	addi	a5,s0,68
    a084:	000c8d13          	mv	s10,s9
    a088:	00000d93          	li	s11,0
    a08c:	00078513          	mv	a0,a5
    a090:	00f12623          	sw	a5,12(sp)
    a094:	ffffe097          	auipc	ra,0xffffe
    a098:	8f8080e7          	jalr	-1800(ra) # 798c <fatfs_entry_lfn_text>
    a09c:	00c12783          	lw	a5,12(sp)
    a0a0:	00050c93          	mv	s9,a0
    a0a4:	02050c63          	beqz	a0,a0dc <fatfs_add_file_entry+0x110>
    a0a8:	020d0463          	beqz	s10,a0d0 <fatfs_add_file_entry+0x104>
    a0ac:	00090c93          	mv	s9,s2
    a0b0:	000c8913          	mv	s2,s9
    a0b4:	001d0c93          	addi	s9,s10,1
    a0b8:	001d8d93          	addi	s11,s11,1
    a0bc:	0ffdfd93          	zext.b	s11,s11
    a0c0:	02078793          	addi	a5,a5,32
    a0c4:	f98d8ce3          	beq	s11,s8,a05c <fatfs_add_file_entry+0x90>
    a0c8:	000c8d13          	mv	s10,s9
    a0cc:	fc1ff06f          	j	a08c <fatfs_add_file_entry+0xc0>
    a0d0:	000d8a13          	mv	s4,s11
    a0d4:	000b8993          	mv	s3,s7
    a0d8:	fd9ff06f          	j	a0b0 <fatfs_add_file_entry+0xe4>
    a0dc:	0007c683          	lbu	a3,0(a5)
    a0e0:	0e500713          	li	a4,229
    a0e4:	10e69863          	bne	a3,a4,a1f4 <fatfs_add_file_entry+0x228>
    a0e8:	000d1863          	bnez	s10,a0f8 <fatfs_add_file_entry+0x12c>
    a0ec:	000d8a13          	mv	s4,s11
    a0f0:	000b8993          	mv	s3,s7
    a0f4:	00100913          	li	s2,1
    a0f8:	fa9d4ee3          	blt	s10,s1,a0b4 <fatfs_add_file_entry+0xe8>
    a0fc:	00ba8693          	addi	a3,s5,11
    a100:	000a8713          	mv	a4,s5
    a104:	00000913          	li	s2,0
    a108:	00074603          	lbu	a2,0(a4)
    a10c:	00195793          	srli	a5,s2,0x1
    a110:	00791913          	slli	s2,s2,0x7
    a114:	012787b3          	add	a5,a5,s2
    a118:	00170713          	addi	a4,a4,1
    a11c:	00c787b3          	add	a5,a5,a2
    a120:	0ff7f913          	zext.b	s2,a5
    a124:	fed712e3          	bne	a4,a3,a108 <fatfs_add_file_entry+0x13c>
    a128:	00098b13          	mv	s6,s3
    a12c:	00000d13          	li	s10,0
    a130:	01000b93          	li	s7,16
    a134:	00812583          	lw	a1,8(sp)
    a138:	00000693          	li	a3,0
    a13c:	000b0613          	mv	a2,s6
    a140:	00040513          	mv	a0,s0
    a144:	ffffe097          	auipc	ra,0xffffe
    a148:	720080e7          	jalr	1824(ra) # 8864 <fatfs_sector_reader>
    a14c:	18050c63          	beqz	a0,a2e4 <fatfs_add_file_entry+0x318>
    a150:	04440c93          	addi	s9,s0,68
    a154:	413b0db3          	sub	s11,s6,s3
    a158:	00000793          	li	a5,0
    a15c:	00000c13          	li	s8,0
    a160:	01912623          	sw	s9,12(sp)
    a164:	000d1663          	bnez	s10,a170 <fatfs_add_file_entry+0x1a4>
    a168:	154c1863          	bne	s8,s4,a2b8 <fatfs_add_file_entry+0x2ec>
    a16c:	140d9663          	bnez	s11,a2b8 <fatfs_add_file_entry+0x2ec>
    a170:	12049263          	bnez	s1,a294 <fatfs_add_file_entry+0x2c8>
    a174:	01c12703          	lw	a4,28(sp)
    a178:	01412603          	lw	a2,20(sp)
    a17c:	01812583          	lw	a1,24(sp)
    a180:	02010693          	addi	a3,sp,32
    a184:	000a8513          	mv	a0,s5
    a188:	ffffe097          	auipc	ra,0xffffe
    a18c:	a30080e7          	jalr	-1488(ra) # 7bb8 <fatfs_sfn_create_entry>
    a190:	02000613          	li	a2,32
    a194:	00c105b3          	add	a1,sp,a2
    a198:	000c8513          	mv	a0,s9
    a19c:	ffffd097          	auipc	ra,0xffffd
    a1a0:	a7c080e7          	jalr	-1412(ra) # 6c18 <memcpy>
    a1a4:	03842783          	lw	a5,56(s0)
    a1a8:	00c12583          	lw	a1,12(sp)
    a1ac:	24442503          	lw	a0,580(s0)
    a1b0:	00100613          	li	a2,1
    a1b4:	000780e7          	jalr	a5
    a1b8:	07c12083          	lw	ra,124(sp)
    a1bc:	07812403          	lw	s0,120(sp)
    a1c0:	07412483          	lw	s1,116(sp)
    a1c4:	07012903          	lw	s2,112(sp)
    a1c8:	06c12983          	lw	s3,108(sp)
    a1cc:	06812a03          	lw	s4,104(sp)
    a1d0:	06412a83          	lw	s5,100(sp)
    a1d4:	06012b03          	lw	s6,96(sp)
    a1d8:	05c12b83          	lw	s7,92(sp)
    a1dc:	05812c03          	lw	s8,88(sp)
    a1e0:	05412c83          	lw	s9,84(sp)
    a1e4:	05012d03          	lw	s10,80(sp)
    a1e8:	04c12d83          	lw	s11,76(sp)
    a1ec:	08010113          	addi	sp,sp,128
    a1f0:	00008067          	ret
    a1f4:	ee068ae3          	beqz	a3,a0e8 <fatfs_add_file_entry+0x11c>
    a1f8:	00000913          	li	s2,0
    a1fc:	ebdff06f          	j	a0b8 <fatfs_add_file_entry+0xec>
    a200:	00842583          	lw	a1,8(s0)
    a204:	02010613          	addi	a2,sp,32
    a208:	00040513          	mv	a0,s0
    a20c:	fffff097          	auipc	ra,0xfffff
    a210:	3e4080e7          	jalr	996(ra) # 95f0 <fatfs_find_blank_cluster>
    a214:	0c050863          	beqz	a0,a2e4 <fatfs_add_file_entry+0x318>
    a218:	02012b83          	lw	s7,32(sp)
    a21c:	00812583          	lw	a1,8(sp)
    a220:	00040513          	mv	a0,s0
    a224:	000b8613          	mv	a2,s7
    a228:	fffff097          	auipc	ra,0xfffff
    a22c:	64c080e7          	jalr	1612(ra) # 9874 <fatfs_fat_add_cluster_to_chain>
    a230:	0a050a63          	beqz	a0,a2e4 <fatfs_add_file_entry+0x318>
    a234:	20000613          	li	a2,512
    a238:	00000593          	li	a1,0
    a23c:	04440513          	addi	a0,s0,68
    a240:	ffffd097          	auipc	ra,0xffffd
    a244:	9bc080e7          	jalr	-1604(ra) # 6bfc <memset>
    a248:	00000c13          	li	s8,0
    a24c:	00044783          	lbu	a5,0(s0)
    a250:	00fc6a63          	bltu	s8,a5,a264 <fatfs_add_file_entry+0x298>
    a254:	ea0914e3          	bnez	s2,a0fc <fatfs_add_file_entry+0x130>
    a258:	000b0993          	mv	s3,s6
    a25c:	00000a13          	li	s4,0
    a260:	e9dff06f          	j	a0fc <fatfs_add_file_entry+0x130>
    a264:	00000693          	li	a3,0
    a268:	000c0613          	mv	a2,s8
    a26c:	000b8593          	mv	a1,s7
    a270:	00040513          	mv	a0,s0
    a274:	ffffd097          	auipc	ra,0xffffd
    a278:	4ec080e7          	jalr	1260(ra) # 7760 <fatfs_write_sector>
    a27c:	06050463          	beqz	a0,a2e4 <fatfs_add_file_entry+0x318>
    a280:	001c0c13          	addi	s8,s8,1
    a284:	0ffc7c13          	zext.b	s8,s8
    a288:	fc5ff06f          	j	a24c <fatfs_add_file_entry+0x280>
    a28c:	001b0b13          	addi	s6,s6,1
    a290:	ea5ff06f          	j	a134 <fatfs_add_file_entry+0x168>
    a294:	01012503          	lw	a0,16(sp)
    a298:	fff48493          	addi	s1,s1,-1
    a29c:	00090693          	mv	a3,s2
    a2a0:	00048613          	mv	a2,s1
    a2a4:	000c8593          	mv	a1,s9
    a2a8:	ffffd097          	auipc	ra,0xffffd
    a2ac:	7fc080e7          	jalr	2044(ra) # 7aa4 <fatfs_filename_to_lfn>
    a2b0:	00100d13          	li	s10,1
    a2b4:	000d0793          	mv	a5,s10
    a2b8:	001c0c13          	addi	s8,s8,1
    a2bc:	0ffc7c13          	zext.b	s8,s8
    a2c0:	020c8c93          	addi	s9,s9,32
    a2c4:	eb7c10e3          	bne	s8,s7,a164 <fatfs_add_file_entry+0x198>
    a2c8:	fc0782e3          	beqz	a5,a28c <fatfs_add_file_entry+0x2c0>
    a2cc:	03842783          	lw	a5,56(s0)
    a2d0:	00c12583          	lw	a1,12(sp)
    a2d4:	24442503          	lw	a0,580(s0)
    a2d8:	00100613          	li	a2,1
    a2dc:	000780e7          	jalr	a5
    a2e0:	fa0516e3          	bnez	a0,a28c <fatfs_add_file_entry+0x2c0>
    a2e4:	00000513          	li	a0,0
    a2e8:	ed1ff06f          	j	a1b8 <fatfs_add_file_entry+0x1ec>
    a2ec:	00000513          	li	a0,0
    a2f0:	00008067          	ret

0000a2f4 <fl_fopen>:
    a2f4:	0000b7b7          	lui	a5,0xb
    a2f8:	0147a783          	lw	a5,20(a5) # b014 <_filelib_init>
    a2fc:	fa010113          	addi	sp,sp,-96
    a300:	05212823          	sw	s2,80(sp)
    a304:	03a12823          	sw	s10,48(sp)
    a308:	04112e23          	sw	ra,92(sp)
    a30c:	04812c23          	sw	s0,88(sp)
    a310:	04912a23          	sw	s1,84(sp)
    a314:	05312623          	sw	s3,76(sp)
    a318:	05412423          	sw	s4,72(sp)
    a31c:	05512223          	sw	s5,68(sp)
    a320:	05612023          	sw	s6,64(sp)
    a324:	03712e23          	sw	s7,60(sp)
    a328:	03812c23          	sw	s8,56(sp)
    a32c:	03912a23          	sw	s9,52(sp)
    a330:	00050d13          	mv	s10,a0
    a334:	00058913          	mv	s2,a1
    a338:	00079663          	bnez	a5,a344 <fl_fopen+0x50>
    a33c:	ffffd097          	auipc	ra,0xffffd
    a340:	4d8080e7          	jalr	1240(ra) # 7814 <fl_init>
    a344:	0000b7b7          	lui	a5,0xb
    a348:	0107a783          	lw	a5,16(a5) # b010 <_filelib_valid>
    a34c:	00193713          	seqz	a4,s2
    a350:	0017b793          	seqz	a5,a5
    a354:	00e7e7b3          	or	a5,a5,a4
    a358:	36079e63          	bnez	a5,a6d4 <fl_fopen+0x3e0>
    a35c:	360d0c63          	beqz	s10,a6d4 <fl_fopen+0x3e0>
    a360:	00000493          	li	s1,0
    a364:	00000413          	li	s0,0
    a368:	05700993          	li	s3,87
    a36c:	07200a13          	li	s4,114
    a370:	07700b13          	li	s6,119
    a374:	06100b93          	li	s7,97
    a378:	06200c13          	li	s8,98
    a37c:	04100a93          	li	s5,65
    a380:	04200c93          	li	s9,66
    a384:	00090513          	mv	a0,s2
    a388:	ffffd097          	auipc	ra,0xffffd
    a38c:	8b4080e7          	jalr	-1868(ra) # 6c3c <strlen>
    a390:	10a44a63          	blt	s0,a0,a4a4 <fl_fopen+0x1b0>
    a394:	0000c9b7          	lui	s3,0xc
    a398:	cc498a13          	addi	s4,s3,-828 # bcc4 <_fs>
    a39c:	038a2783          	lw	a5,56(s4)
    a3a0:	00079463          	bnez	a5,a3a8 <fl_fopen+0xb4>
    a3a4:	fd94f493          	andi	s1,s1,-39
    a3a8:	03ca2783          	lw	a5,60(s4)
    a3ac:	00078463          	beqz	a5,a3b4 <fl_fopen+0xc0>
    a3b0:	000780e7          	jalr	a5
    a3b4:	0014f793          	andi	a5,s1,1
    a3b8:	18079263          	bnez	a5,a53c <fl_fopen+0x248>
    a3bc:	0204f793          	andi	a5,s1,32
    a3c0:	08078c63          	beqz	a5,a458 <fl_fopen+0x164>
    a3c4:	038a2783          	lw	a5,56(s4)
    a3c8:	06078a63          	beqz	a5,a43c <fl_fopen+0x148>
    a3cc:	ffffd097          	auipc	ra,0xffffd
    a3d0:	258080e7          	jalr	600(ra) # 7624 <_allocate_file>
    a3d4:	00050413          	mv	s0,a0
    a3d8:	06050263          	beqz	a0,a43c <fl_fopen+0x148>
    a3dc:	01450a93          	addi	s5,a0,20
    a3e0:	10400613          	li	a2,260
    a3e4:	00000593          	li	a1,0
    a3e8:	000a8513          	mv	a0,s5
    a3ec:	ffffd097          	auipc	ra,0xffffd
    a3f0:	810080e7          	jalr	-2032(ra) # 6bfc <memset>
    a3f4:	11840b13          	addi	s6,s0,280
    a3f8:	10400613          	li	a2,260
    a3fc:	00000593          	li	a1,0
    a400:	000b0513          	mv	a0,s6
    a404:	ffffc097          	auipc	ra,0xffffc
    a408:	7f8080e7          	jalr	2040(ra) # 6bfc <memset>
    a40c:	10400713          	li	a4,260
    a410:	000b0693          	mv	a3,s6
    a414:	00070613          	mv	a2,a4
    a418:	000a8593          	mv	a1,s5
    a41c:	000d0513          	mv	a0,s10
    a420:	ffffe097          	auipc	ra,0xffffe
    a424:	c88080e7          	jalr	-888(ra) # 80a8 <fatfs_split_path>
    a428:	fff00793          	li	a5,-1
    a42c:	12f51663          	bne	a0,a5,a558 <fl_fopen+0x264>
    a430:	00040513          	mv	a0,s0
    a434:	ffffd097          	auipc	ra,0xffffd
    a438:	268080e7          	jalr	616(ra) # 769c <_free_file>
    a43c:	00000413          	li	s0,0
    a440:	0214f793          	andi	a5,s1,33
    a444:	02000713          	li	a4,32
    a448:	28e79263          	bne	a5,a4,a6cc <fl_fopen+0x3d8>
    a44c:	10041263          	bnez	s0,a550 <fl_fopen+0x25c>
    a450:	0064f793          	andi	a5,s1,6
    a454:	26079463          	bnez	a5,a6bc <fl_fopen+0x3c8>
    a458:	00000413          	li	s0,0
    a45c:	040a2783          	lw	a5,64(s4)
    a460:	00078463          	beqz	a5,a468 <fl_fopen+0x174>
    a464:	000780e7          	jalr	a5
    a468:	05c12083          	lw	ra,92(sp)
    a46c:	00040513          	mv	a0,s0
    a470:	05812403          	lw	s0,88(sp)
    a474:	05412483          	lw	s1,84(sp)
    a478:	05012903          	lw	s2,80(sp)
    a47c:	04c12983          	lw	s3,76(sp)
    a480:	04812a03          	lw	s4,72(sp)
    a484:	04412a83          	lw	s5,68(sp)
    a488:	04012b03          	lw	s6,64(sp)
    a48c:	03c12b83          	lw	s7,60(sp)
    a490:	03812c03          	lw	s8,56(sp)
    a494:	03412c83          	lw	s9,52(sp)
    a498:	03012d03          	lw	s10,48(sp)
    a49c:	06010113          	addi	sp,sp,96
    a4a0:	00008067          	ret
    a4a4:	008907b3          	add	a5,s2,s0
    a4a8:	0007c783          	lbu	a5,0(a5)
    a4ac:	05378863          	beq	a5,s3,a4fc <fl_fopen+0x208>
    a4b0:	02f9e863          	bltu	s3,a5,a4e0 <fl_fopen+0x1ec>
    a4b4:	05578863          	beq	a5,s5,a504 <fl_fopen+0x210>
    a4b8:	00faea63          	bltu	s5,a5,a4cc <fl_fopen+0x1d8>
    a4bc:	02b00713          	li	a4,43
    a4c0:	04e78663          	beq	a5,a4,a50c <fl_fopen+0x218>
    a4c4:	00140413          	addi	s0,s0,1
    a4c8:	ebdff06f          	j	a384 <fl_fopen+0x90>
    a4cc:	03978263          	beq	a5,s9,a4f0 <fl_fopen+0x1fc>
    a4d0:	05200713          	li	a4,82
    a4d4:	fee798e3          	bne	a5,a4,a4c4 <fl_fopen+0x1d0>
    a4d8:	0014e493          	ori	s1,s1,1
    a4dc:	fe9ff06f          	j	a4c4 <fl_fopen+0x1d0>
    a4e0:	ff478ce3          	beq	a5,s4,a4d8 <fl_fopen+0x1e4>
    a4e4:	00fa6a63          	bltu	s4,a5,a4f8 <fl_fopen+0x204>
    a4e8:	01778e63          	beq	a5,s7,a504 <fl_fopen+0x210>
    a4ec:	fd879ce3          	bne	a5,s8,a4c4 <fl_fopen+0x1d0>
    a4f0:	0084e493          	ori	s1,s1,8
    a4f4:	fd1ff06f          	j	a4c4 <fl_fopen+0x1d0>
    a4f8:	fd6796e3          	bne	a5,s6,a4c4 <fl_fopen+0x1d0>
    a4fc:	0324e493          	ori	s1,s1,50
    a500:	fc5ff06f          	j	a4c4 <fl_fopen+0x1d0>
    a504:	0264e493          	ori	s1,s1,38
    a508:	fbdff06f          	j	a4c4 <fl_fopen+0x1d0>
    a50c:	0014f793          	andi	a5,s1,1
    a510:	00078663          	beqz	a5,a51c <fl_fopen+0x228>
    a514:	0024e493          	ori	s1,s1,2
    a518:	fadff06f          	j	a4c4 <fl_fopen+0x1d0>
    a51c:	0024f793          	andi	a5,s1,2
    a520:	00078663          	beqz	a5,a52c <fl_fopen+0x238>
    a524:	0314e493          	ori	s1,s1,49
    a528:	f9dff06f          	j	a4c4 <fl_fopen+0x1d0>
    a52c:	0044f793          	andi	a5,s1,4
    a530:	f8078ae3          	beqz	a5,a4c4 <fl_fopen+0x1d0>
    a534:	0274e493          	ori	s1,s1,39
    a538:	f8dff06f          	j	a4c4 <fl_fopen+0x1d0>
    a53c:	000d0513          	mv	a0,s10
    a540:	fffff097          	auipc	ra,0xfffff
    a544:	81c080e7          	jalr	-2020(ra) # 8d5c <_open_file>
    a548:	00050413          	mv	s0,a0
    a54c:	e60508e3          	beqz	a0,a3bc <fl_fopen+0xc8>
    a550:	42940c23          	sb	s1,1080(s0)
    a554:	f09ff06f          	j	a45c <fl_fopen+0x168>
    a558:	00040513          	mv	a0,s0
    a55c:	ffffe097          	auipc	ra,0xffffe
    a560:	dc8080e7          	jalr	-568(ra) # 8324 <_check_file_open>
    a564:	00050913          	mv	s2,a0
    a568:	ec0514e3          	bnez	a0,a430 <fl_fopen+0x13c>
    a56c:	01444783          	lbu	a5,20(s0)
    a570:	0e079663          	bnez	a5,a65c <fl_fopen+0x368>
    a574:	008a2783          	lw	a5,8(s4)
    a578:	00f42023          	sw	a5,0(s0)
    a57c:	00042583          	lw	a1,0(s0)
    a580:	01010693          	addi	a3,sp,16
    a584:	000b0613          	mv	a2,s6
    a588:	cc498513          	addi	a0,s3,-828
    a58c:	ffffe097          	auipc	ra,0xffffe
    a590:	428080e7          	jalr	1064(ra) # 89b4 <fatfs_get_file_entry>
    a594:	00100693          	li	a3,1
    a598:	e8d50ce3          	beq	a0,a3,a430 <fl_fopen+0x13c>
    a59c:	00042223          	sw	zero,4(s0)
    a5a0:	00440613          	addi	a2,s0,4
    a5a4:	00068593          	mv	a1,a3
    a5a8:	cc498513          	addi	a0,s3,-828
    a5ac:	00000097          	auipc	ra,0x0
    a5b0:	908080e7          	jalr	-1784(ra) # 9eb4 <fatfs_allocate_free_space>
    a5b4:	e6050ee3          	beqz	a0,a430 <fl_fopen+0x13c>
    a5b8:	00002ab7          	lui	s5,0x2
    a5bc:	21c40b93          	addi	s7,s0,540
    a5c0:	cc498c13          	addi	s8,s3,-828
    a5c4:	70fa8a93          	addi	s5,s5,1807 # 270f <draw_browser+0x2f3>
    a5c8:	000b0593          	mv	a1,s6
    a5cc:	00410513          	addi	a0,sp,4
    a5d0:	ffffd097          	auipc	ra,0xffffd
    a5d4:	68c080e7          	jalr	1676(ra) # 7c5c <fatfs_lfn_create_sfn>
    a5d8:	08090e63          	beqz	s2,a674 <fl_fopen+0x380>
    a5dc:	00090613          	mv	a2,s2
    a5e0:	00410593          	addi	a1,sp,4
    a5e4:	000b8513          	mv	a0,s7
    a5e8:	ffffd097          	auipc	ra,0xffffd
    a5ec:	7f0080e7          	jalr	2032(ra) # 7dd8 <fatfs_lfn_generate_tail>
    a5f0:	00042583          	lw	a1,0(s0)
    a5f4:	000b8613          	mv	a2,s7
    a5f8:	000c0513          	mv	a0,s8
    a5fc:	fffff097          	auipc	ra,0xfffff
    a600:	8d4080e7          	jalr	-1836(ra) # 8ed0 <fatfs_sfn_exists>
    a604:	00050663          	beqz	a0,a610 <fl_fopen+0x31c>
    a608:	00190913          	addi	s2,s2,1
    a60c:	fb591ee3          	bne	s2,s5,a5c8 <fl_fopen+0x2d4>
    a610:	00442703          	lw	a4,4(s0)
    a614:	000027b7          	lui	a5,0x2
    a618:	70f78793          	addi	a5,a5,1807 # 270f <draw_browser+0x2f3>
    a61c:	00070593          	mv	a1,a4
    a620:	02f90663          	beq	s2,a5,a64c <fl_fopen+0x358>
    a624:	00042583          	lw	a1,0(s0)
    a628:	00000813          	li	a6,0
    a62c:	00000793          	li	a5,0
    a630:	000b8693          	mv	a3,s7
    a634:	000b0613          	mv	a2,s6
    a638:	cc498513          	addi	a0,s3,-828
    a63c:	00000097          	auipc	ra,0x0
    a640:	990080e7          	jalr	-1648(ra) # 9fcc <fatfs_add_file_entry>
    a644:	04051463          	bnez	a0,a68c <fl_fopen+0x398>
    a648:	00442583          	lw	a1,4(s0)
    a64c:	cc498513          	addi	a0,s3,-828
    a650:	fffff097          	auipc	ra,0xfffff
    a654:	1b4080e7          	jalr	436(ra) # 9804 <fatfs_free_cluster_chain>
    a658:	dd9ff06f          	j	a430 <fl_fopen+0x13c>
    a65c:	00040593          	mv	a1,s0
    a660:	000a8513          	mv	a0,s5
    a664:	ffffe097          	auipc	ra,0xffffe
    a668:	54c080e7          	jalr	1356(ra) # 8bb0 <_open_directory>
    a66c:	f00518e3          	bnez	a0,a57c <fl_fopen+0x288>
    a670:	dc1ff06f          	j	a430 <fl_fopen+0x13c>
    a674:	00b00613          	li	a2,11
    a678:	00410593          	addi	a1,sp,4
    a67c:	000b8513          	mv	a0,s7
    a680:	ffffc097          	auipc	ra,0xffffc
    a684:	598080e7          	jalr	1432(ra) # 6c18 <memcpy>
    a688:	f69ff06f          	j	a5f0 <fl_fopen+0x2fc>
    a68c:	fff00793          	li	a5,-1
    a690:	00042623          	sw	zero,12(s0)
    a694:	00042423          	sw	zero,8(s0)
    a698:	42f42823          	sw	a5,1072(s0)
    a69c:	42042a23          	sw	zero,1076(s0)
    a6a0:	00042823          	sw	zero,16(s0)
    a6a4:	22f42423          	sw	a5,552(s0)
    a6a8:	22f42623          	sw	a5,556(s0)
    a6ac:	cc498513          	addi	a0,s3,-828
    a6b0:	ffffe097          	auipc	ra,0xffffe
    a6b4:	054080e7          	jalr	84(ra) # 8704 <fatfs_fat_purge>
    a6b8:	d89ff06f          	j	a440 <fl_fopen+0x14c>
    a6bc:	000d0513          	mv	a0,s10
    a6c0:	ffffe097          	auipc	ra,0xffffe
    a6c4:	69c080e7          	jalr	1692(ra) # 8d5c <_open_file>
    a6c8:	00050413          	mv	s0,a0
    a6cc:	e80412e3          	bnez	s0,a550 <fl_fopen+0x25c>
    a6d0:	d89ff06f          	j	a458 <fl_fopen+0x164>
    a6d4:	00000413          	li	s0,0
    a6d8:	d91ff06f          	j	a468 <fl_fopen+0x174>

0000a6dc <s_pitch_idx>:
    a6dc:	00000001                                ....

0000a6e0 <s_dac_mode>:
    a6e0:	00000002                                ....

0000a6e4 <s_rng_state>:
    a6e4:	a341316c                                l1A.

0000a6e8 <s_banner_cols>:
    a6e8:	1ce3fc1f 0000e0f0                       ........

0000a6f0 <s_dvd_colors>:
    a6f0:	1ce3fc1f 0000e0f0                       ........

0000a6f8 <cmd16>:
    a6f8:	02000050 00001500                       P.......

0000a700 <acmd41>:
    a700:	00004069 00000100                       i@......

0000a708 <cmd55>:
    a708:	00000077 00000100                       w.......

0000a710 <cmd8>:
    a710:	01000048 000087aa                       H.......

0000a718 <cmd0>:
    a718:	00000040 00009500                       @.......

0000a720 <AUDIO>:
    a720:	00018000                                ....

0000a724 <DISPLAY>:
    a724:	00014000                                .@..

0000a728 <SNDGEN>:
    a728:	00010200                                ....

0000a72c <BUTTONS>:
    a72c:	00010100                                ....

0000a730 <SDCARD>:
    a730:	00010080                                ....

0000a734 <OLED_RST>:
    a734:	00010010                                ....

0000a738 <OLED>:
    a738:	00010008                                ....

0000a73c <LEDS>:
    a73c:	00010004 5d44535b 00000000 5d2d2d5b     ....[SD]....[--]
    a74c:	00000000 00007325 253a6948 00000064     ....%s..Hi:%d...
    a75c:	00736425 64253a52 00000000 5d57485b     %ds.R:%d....[HW]
    a76c:	00000000 442f5055 68433a4e 2078696f     ....UP/DN:Choix 
    a77c:	3a314620 00004b4f 4e525748 41203a47      F1:OK..HWRNG: A
    a78c:	46495443 00000000 3a474e52 474f4c20     CTIF....RNG: LOG
    a79c:	45494349 0000004c 33584c55 4f432053     ICIEL...ULX3S CO
    a7ac:	4c4f534e 00000045 41572026 50204556     NSOLE...& WAVE P
    a7bc:	4559414c 00000052 33424752 2b203233     LAYER...RGB332 +
    a7cc:	50534420 00574820 203d3d3d 33584c55      DSP HW.=== ULX3
    a7dc:	534f2053 3d3d3d20 00000000 5443454c     S OS ===....LECT
    a7ec:	20525545 49445541 0000004f 746e6f4d     EUR AUDIO...Mont
    a7fc:	20656761 74726163 44532065 002e2e2e     age carte SD....
    a80c:	54534554 53595320 454d4554 00000000     TEST SYSTEME....
    a81c:	253a4453 25206664 006f4b64 203a4453     SD:%df %dKo.SD: 
    a82c:	206e6f6e 746e6f6d 00006565 253a6e53     non montee..Sn:%
    a83c:	694d2064 7364253a 3a764420 00006425     d Mi:%ds Dv:%d..
    a84c:	74756f42 3a736e6f 00000000 4a3a3146     Boutons:....F1:J
    a85c:	6c676e69 2f552065 694d3a52 00000064     ingle U/R:Mid...
    a86c:	6c203246 3a676e6f 6e654d20 00000075     F2 long: Menu...
    a87c:	00005055 0000544c 00004e44 00005452     UP..LT..DN..RT..
    a88c:	00003146 00003246 7463654c 20727565     F1..F2..Lecteur 
    a89c:	69647541 0000006f 2e204453 20776172     Audio...SD .raw 
    a8ac:	4144202b 202b2043 00005556 6b616e53     + DAC + VU..Snak
    a8bc:	00000065 63656c46 20736568 503a3146     e...Fleches F1:P
    a8cc:	3a324620 74697551 00000000 696d6544      F2:Quit....Demi
    a8dc:	7275656e 00000000 4f3a3146 46207675     neur....F1:Ouv F
    a8ec:	72443a32 4c2f7061 3a676e6f 00000051     2:Drap/Long:Q...
    a8fc:	20445644 6e756f42 00006563 3a442f55     DVD Bounce..U/D:
    a90c:	20746956 503a3146 3a324620 74697551     Vit F1:P F2:Quit
    a91c:	00000000 6f62614c 74614d20 65697265     ....Labo Materie
    a92c:	0000006c 2f434144 6f686345 6c69462f     l...DAC/Echo/Fil
    a93c:	73657274 474e522f 00000000 74736554     tres/RNG....Test
    a94c:	73795320 656d6574 00000000 2f204453      Systeme....SD /
    a95c:	42475220 42202f20 20736e74 6f53202f      RGB / Btns / So
    a96c:	0000006e 0000002f 7761722e 00000000     n.../....raw....
    a97c:	2e676d69 00776172 676d692e 00000000     img.raw..img....
    a98c:	00006272 6e6f632f 2e676966 00747874     rb../config.txt.
    a99c:	3d4c4f56 00000000 504f4f4c 0000003d     VOL=....LOOP=...
    a9ac:	253a6425 2f642564 253a6425 00642564     %d:%d%d/%d:%d%d.
    a9bc:	00006234 00004453 00005750 00003152     4b..SD..PW..R1..
    a9cc:	00005153 00642556 00007c7c 0000203e     SQ..V%d.||..> ..
    a9dc:	00504552 00514553 49445541 2528204f     REP.SEQ.AUDIO (%
    a9ec:	00002964 5d73255b 00000000 74736950     d)..[%s]....Pist
    a9fc:	64252065 2064252f 6f562020 64253a6c     e %d/%d   Vol:%d
    aa0c:	00000000 503a3146 2079616c 3a522f4c     ....F1:Play L/R:
    aa1c:	4620644d 00513a32 7463654c 20657275     Md F2:Q.Lecture 
    aa2c:	74726163 44532065 002e2e2e 74726143     carte SD....Cart
    aa3c:	44532065 73626120 65746e65 00000000     e SD absente....
    aa4c:	65736e49 207a6572 33544146 44532032     Inserez FAT32 SD
    aa5c:	00000000 75637541 722e206e 74207761     ....Aucun .raw t
    aa6c:	76756f72 00000065 69706f43 2a207a65     rouve...Copiez *
    aa7c:	7761722e 00002f20 45524946 203a2031     .raw /..FIRE1 : 
    aa8c:	73656552 65796173 00000072 45524946     Reessayer...FIRE
    aa9c:	203a2032 756e654d 00000000 65727245     2 : Menu....Erre
    aaac:	6f207275 72657675 65727574 00000021     ur ouverture!...
    aabc:	503a3146 3a324620 00000051 00004e4f     F1:P F2:Q...ON..
    aacc:	0046464f 00564e49 004d524e 20434144     OFF.INV.NRM.DAC 
    aadc:	65646f4d 00000000 6f686345 6d343620     Mode....Echo 64m
    aaec:	00000073 63746950 57482068 00000000     s...Pitch HW....
    aafc:	746c6946 00006572 2f6d754c 00766e49     Filtre..Lum/Inv.
    ab0c:	25207325 00000073 746e7953 68532f68     %s %s...Synth/Sh
    ab1c:	0000006b 31462f4c 0000522f 4e525748     k...L/F1/R..HWRN
    ab2c:	00000047 00007825 4f42414c 54414d20     G...%x..LABO MAT
    ab3c:	45495245 0000004c 3a522f4c 206c6156     ERIEL...L/R:Val 
    ab4c:	543a3146 20747365 513a3246 00000000     F1:Test F2:Q....
    ab5c:	25303031 00000000 00253035 00253532     100%....50%.25%.
    ab6c:	00253231 33424752 00003233 73697247     12%.RGB332..Gris
    ab7c:	00000000 69706553 00000061 656d6147     ....Sepia...Game
    ab8c:	00796f42 35372e30 00000078 30302e31     Boy.0.75x...1.00
    ab9c:	00000078 35322e31 00000078 30352e31     x...1.25x...1.50
    abac:	00000078 69622d34 00000074 004d5750     x...4-bit...PWM.
    abbc:	6d676953 00004461 6e696f43 64253a73     SigmaD..Coins:%d
    abcc:	63655220 0064253a 736d6425 00000000      Rec:%d.%dms....
    abdc:	6c6c6548 6f77206f 21646c72 00000000     Hello world!....
    abec:	53554150 00000045 4b414e53 00000045     PAUSE...SNAKE...
    abfc:	64253a53 00000000 253a4948 00000064     S:%d....HI:%d...
    ac0c:	54434956 4552494f 00002120 454d4147     VICTOIRE !..GAME
    ac1c:	45564f20 00000052 726f6353 64253a65      OVER...Score:%d
    ac2c:	69482020 0064253a 45524946 52203a31       Hi:%d.FIRE1: R
    ac3c:	756f6a65 00007265 45524946 4d203a32     ejouer..FIRE2: M
    ac4c:	00756e65 64253a4d 00000000 214e4957     enu.M:%d....WIN!
    ac5c:	00000000 4d4f4f42 00000000 454e494d     ....BOOM....MINE
    ac6c:	00000000 523a3146 756f6a65 46207265     ....F1:Rejouer F
    ac7c:	654d3a32 0000756e 33323130 37363534     2:Menu..01234567
    ac8c:	42413938 46454443 00000000 5f544146     89ABCDEF....FAT_
    ac9c:	203a5346 6f727245 6f632072 20646c75     FS: Error could 
    acac:	20746f6e 64616f6c 54414620 74656420     not load FAT det
    acbc:	736c6961 64252820 0a0d2129 00000000     ails (%d)!......

0000accc <s_menu>:
    accc:	00000001 0000a894 0000a8a4 00000002     ................
    acdc:	0000a8b8 0000a8c0 00000003 0000a8d8     ................
    acec:	0000a8e4 00000004 0000a8fc 0000a908     ................
    acfc:	00000005 0000a920 0000a930 00000006     .... ...0.......
    ad0c:	0000a948 0000a958                       H...X...

0000ad14 <s_pitch_periods>:
    ad14:	00001046 00000c34 000009c3 00000822     F...4......."...
    ad24:	000034cc 0000351c 000035a0 000035e8     .4...5...5...5..
    ad34:	00003630 000036d8 00003b0c 00003b6c     06...6...;..l;..
    ad44:	00003bac 00003c04 00003c68 00003cf4     .;...<..h<...<..
    ad54:	00003d34                                4=..

0000ad58 <s_dim_names>:
    ad58:	0000ab5c 0000ab64 0000ab68 0000ab6c     \...d...h...l...

0000ad68 <s_filter_names>:
    ad68:	0000ab70 0000ab78 0000ab80 0000ab88     p...x...........

0000ad78 <s_pitch_names>:
    ad78:	0000ab90 0000ab98 0000aba0 0000aba8     ................

0000ad88 <s_dac_names>:
    ad88:	0000abb0 0000abb8 0000abbc              ............

0000ad94 <s_num_colors>:
    ad94:	e01c1f00 fffcf0e3 000000b6              ............

0000ada0 <font>:
    ada0:	00000000 00002f00 00030000 14000003     ...../..........
    adb0:	143e143e 3a2b6a2e 08122600 171c3224     >.>..j+:.&..$2..
    adc0:	03003415 00000000 0000211e 001e2100     .4.......!...!..
    add0:	08220000 0822081c 0000081c 00002040     .."...".....@ ..
    ade0:	00080800 00200000 20000000 02040810     ...... .... ....
    adf0:	3f21213f 003f0100 253d0000 25002725     ?!!?..?...=%%'.%
    ae00:	003f2525 3f040407 25252700 253f003d     %%?....?.'%%=.?%
    ae10:	01003d25 00030539 3f25253f 25252700     %=..9...?%%?.'%%
    ae20:	0028003f 40000000 00000028 00110a04     ?.(....@(.......
    ae30:	00141400 0a110000 01000004 0007052d     ............-...
    ae40:	253d213f 09093f1f 253f003f 3f003c27     ?!=%.?..?.?%'<.?
    ae50:	00212121 1e21213f 25253f00 053f0025     !!!.?!!..?%%%.?.
    ae60:	3f000505 003d2521 3f04043f 213f2100     ...?!%=.?..?.!?!
    ae70:	20380000 3f013f21 003b0404 2020203f     ..8 !?.?..;.?   
    ae80:	3f013f00 023f3f01 3f003f04 003f2121     .?.?.??..?.?!!?.
    ae90:	0f09093f 31213f00 093f003f 27002f39     ?....?!1?.?.9/.'
    aea0:	003d2525 013f0101 20203f01 100f003f     %%=...?..?  ?...
    aeb0:	3f001f30 3f203f20 3b04043b 38080f00     0..? ? ?;..;...8
    aec0:	2931000f 3f002325 00000021 04081020     ..1)%#.?!... ...
    aed0:	003f2102 01020000 20000201 00000020     .!?........  ...
    aee0:	00000201 24243800 243f003c 3c003c24     .....8$$<.?$$<.<
    aef0:	00242424 3f24243c 2c2c3c00 3f04002c     $$$.<$$?.<,,,..?
    af00:	bc000005 00fca4a4 3c04043f 00003d00     ........?..<.=..
    af10:	fd800000 3f000000 00340808 0000003f     .......?..4.?...
    af20:	3c043c00 043c3c04 3c003c04 003c2424     .<.<.<<..<.<$$<.
    af30:	3c2424fc 24243c00 083c00fc 2c000004     .$$<.<$$..<....,
    af40:	003c2c2c 00243f04 20203c00 100c003c     ,,<..?$..<  <...
    af50:	3c001c30 3c203c20 34080834 a0a0bc00     0..< < <4..4....
    af60:	342400fc 0400242c 0000213f 0000003f     ..$4,$..?!..?...
    af70:	043f2100 02010000 00000102 00000000     .!?.............
    af80:	00000001 00000003 00000005 00000007     ................
    af90:	00000009 0000000e 00000010 00000012     ................
    afa0:	00000014 00000016 00000018 0000001c     ................
    afb0:	0000001e                                ....

0000afb4 <s_echo_en>:
    afb4:	00000000                                ....

0000afb8 <s_shake_step>:
    afb8:	00000000                                ....

0000afbc <s_shake_dur_ms>:
    afbc:	00000000                                ....

0000afc0 <s_shake_start>:
    afc0:	00000000                                ....

0000afc4 <s_shake_flash>:
    afc4:	00000000                                ....

0000afc8 <s_shake_active>:
    afc8:	00000000                                ....

0000afcc <s_fx_invert>:
    afcc:	00000000                                ....

0000afd0 <s_fx_dim>:
    afd0:	00000000                                ....

0000afd4 <s_fx_filter>:
    afd4:	00000000                                ....

0000afd8 <s_released>:
    afd8:	00000000                                ....

0000afdc <s_pressed>:
    afdc:	00000000                                ....

0000afe0 <s_stable>:
    afe0:	00000000                                ....

0000afe4 <s_raw_prev>:
    afe4:	00000000                                ....

0000afe8 <s_mounted>:
    afe8:	00000000                                ....

0000afec <sdcard_while_loading_callback>:
    afec:	00000000                                ....

0000aff0 <back_color>:
	...

0000aff1 <front_color>:
    aff1:	                                         ...

0000aff4 <cursor_y>:
    aff4:	00000000                                ....

0000aff8 <cursor_x>:
    aff8:	00000000                                ....

0000affc <f_putchar>:
    affc:	00000000                                ....

0000b000 <_free_file_list>:
	...

0000b008 <_open_file_list>:
	...

0000b010 <_filelib_valid>:
    b010:	00000000                                ....

0000b014 <_filelib_init>:
    b014:	00000000                                ....
