
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00001197          	auipc	gp,0x1
   4:	80018193          	add	gp,gp,-2048 # 800 <_gbl_ptr>
   8:	58000113          	li	sp,1408
   c:	04000293          	li	t0,64
  10:	04400313          	li	t1,68

00000014 <_bss_init_loop>:
  14:	00534863          	blt	t1,t0,24 <_irq_config>
  18:	0002a023          	sw	zero,0(t0)
  1c:	00428293          	add	t0,t0,4
  20:	ff5ff06f          	j	14 <_bss_init_loop>

00000024 <_irq_config>:
  24:	05000293          	li	t0,80
  28:	fff00313          	li	t1,-1
  2c:	00000397          	auipc	t2,0x0
  30:	7d438393          	add	t2,t2,2004 # 800 <_gbl_ptr>
  34:	30529073          	csrw	mtvec,t0
  38:	34039073          	csrw	mscratch,t2
  3c:	30431073          	csrw	mie,t1

00000040 <_main_call>:
  40:	00000513          	li	a0,0
  44:	00000593          	li	a1,0
  48:	1d8000ef          	jal	220 <main>

0000004c <_endless_loop>:
  4c:	0000006f          	j	4c <_endless_loop>

00000050 <_int_handler>:
  50:	34011173          	csrrw	sp,mscratch,sp
  54:	fb010113          	add	sp,sp,-80
  58:	00112223          	sw	ra,4(sp)
  5c:	58000093          	li	ra,1408
  60:	fe1146e3          	blt	sp,ra,4c <_endless_loop>
  64:	00512623          	sw	t0,12(sp)
  68:	00612823          	sw	t1,16(sp)
  6c:	00712a23          	sw	t2,20(sp)
  70:	00a12c23          	sw	a0,24(sp)
  74:	00b12e23          	sw	a1,28(sp)
  78:	02c12023          	sw	a2,32(sp)
  7c:	02d12223          	sw	a3,36(sp)
  80:	02e12423          	sw	a4,40(sp)
  84:	02f12623          	sw	a5,44(sp)
  88:	03012823          	sw	a6,48(sp)
  8c:	03112a23          	sw	a7,52(sp)
  90:	03c12c23          	sw	t3,56(sp)
  94:	03d12e23          	sw	t4,60(sp)
  98:	05e12023          	sw	t5,64(sp)
  9c:	05f12223          	sw	t6,68(sp)
  a0:	340022f3          	csrr	t0,mscratch
  a4:	34102373          	csrr	t1,mepc
  a8:	34202573          	csrr	a0,mcause
  ac:	00512423          	sw	t0,8(sp)
  b0:	04612423          	sw	t1,72(sp)
  b4:	04a12623          	sw	a0,76(sp)
  b8:	068000ef          	jal	120 <int_handler>
  bc:	00010513          	mv	a0,sp
  c0:	04852303          	lw	t1,72(a0)
  c4:	04c52383          	lw	t2,76(a0)
  c8:	05010113          	add	sp,sp,80
  cc:	34011073          	csrw	mscratch,sp
  d0:	34131073          	csrw	mepc,t1
  d4:	34239073          	csrw	mcause,t2
  d8:	00452083          	lw	ra,4(a0)
  dc:	00852103          	lw	sp,8(a0)
  e0:	00c52283          	lw	t0,12(a0)
  e4:	01052303          	lw	t1,16(a0)
  e8:	01452383          	lw	t2,20(a0)
  ec:	01c52583          	lw	a1,28(a0)
  f0:	02052603          	lw	a2,32(a0)
  f4:	02452683          	lw	a3,36(a0)
  f8:	02852703          	lw	a4,40(a0)
  fc:	02c52783          	lw	a5,44(a0)
 100:	03052803          	lw	a6,48(a0)
 104:	03452883          	lw	a7,52(a0)
 108:	03852e03          	lw	t3,56(a0)
 10c:	03c52e83          	lw	t4,60(a0)
 110:	04052f03          	lw	t5,64(a0)
 114:	04452f83          	lw	t6,68(a0)
 118:	01852503          	lw	a0,24(a0)
 11c:	30200073          	mret

00000120 <int_handler>:
 120:	ff010113          	add	sp,sp,-16
 124:	00812623          	sw	s0,12(sp)
 128:	01010413          	add	s0,sp,16
 12c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 130:	0247a703          	lw	a4,36(a5)
 134:	04e02023          	sw	a4,64(zero) # 40 <_main_call>
 138:	00000013          	nop
 13c:	00c12403          	lw	s0,12(sp)
 140:	01010113          	add	sp,sp,16
 144:	00008067          	ret

00000148 <gpio_init_pins>:
 148:	fd010113          	add	sp,sp,-48
 14c:	02112623          	sw	ra,44(sp)
 150:	02812423          	sw	s0,40(sp)
 154:	03010413          	add	s0,sp,48
 158:	fe042623          	sw	zero,-20(s0)
 15c:	0600006f          	j	1bc <gpio_init_pins+0x74>
 160:	fc042823          	sw	zero,-48(s0)
 164:	fc042a23          	sw	zero,-44(s0)
 168:	fc042c23          	sw	zero,-40(s0)
 16c:	fc042e23          	sw	zero,-36(s0)
 170:	fe042023          	sw	zero,-32(s0)
 174:	fe042223          	sw	zero,-28(s0)
 178:	fe042423          	sw	zero,-24(s0)
 17c:	00000713          	li	a4,0
 180:	fec42783          	lw	a5,-20(s0)
 184:	00279793          	sll	a5,a5,0x2
 188:	00f707b3          	add	a5,a4,a5
 18c:	0007a783          	lw	a5,0(a5)
 190:	fcf42823          	sw	a5,-48(s0)
 194:	00100793          	li	a5,1
 198:	fcf42a23          	sw	a5,-44(s0)
 19c:	fc042c23          	sw	zero,-40(s0)
 1a0:	fe042223          	sw	zero,-28(s0)
 1a4:	fd040793          	add	a5,s0,-48
 1a8:	00078513          	mv	a0,a5
 1ac:	1a8000ef          	jal	354 <hal_gpio_init_pin>
 1b0:	fec42783          	lw	a5,-20(s0)
 1b4:	00178793          	add	a5,a5,1
 1b8:	fef42623          	sw	a5,-20(s0)
 1bc:	fec42703          	lw	a4,-20(s0)
 1c0:	00600793          	li	a5,6
 1c4:	f8e7dee3          	bge	a5,a4,160 <gpio_init_pins+0x18>
 1c8:	00000013          	nop
 1cc:	00000013          	nop
 1d0:	02c12083          	lw	ra,44(sp)
 1d4:	02812403          	lw	s0,40(sp)
 1d8:	03010113          	add	sp,sp,48
 1dc:	00008067          	ret

000001e0 <delay>:
 1e0:	fe010113          	add	sp,sp,-32
 1e4:	00812e23          	sw	s0,28(sp)
 1e8:	02010413          	add	s0,sp,32
 1ec:	fe042623          	sw	zero,-20(s0)
 1f0:	0100006f          	j	200 <delay+0x20>
 1f4:	fec42783          	lw	a5,-20(s0)
 1f8:	00178793          	add	a5,a5,1
 1fc:	fef42623          	sw	a5,-20(s0)
 200:	fec42703          	lw	a4,-20(s0)
 204:	0f900793          	li	a5,249
 208:	fee7d6e3          	bge	a5,a4,1f4 <delay+0x14>
 20c:	00000013          	nop
 210:	00000013          	nop
 214:	01c12403          	lw	s0,28(sp)
 218:	02010113          	add	sp,sp,32
 21c:	00008067          	ret

00000220 <main>:
 220:	fe010113          	add	sp,sp,-32
 224:	00112e23          	sw	ra,28(sp)
 228:	00812c23          	sw	s0,24(sp)
 22c:	02010413          	add	s0,sp,32
 230:	f19ff0ef          	jal	148 <gpio_init_pins>
 234:	fe042623          	sw	zero,-20(s0)
 238:	02c0006f          	j	264 <main+0x44>
 23c:	00000713          	li	a4,0
 240:	fec42783          	lw	a5,-20(s0)
 244:	00279793          	sll	a5,a5,0x2
 248:	00f707b3          	add	a5,a4,a5
 24c:	0007a783          	lw	a5,0(a5)
 250:	00078513          	mv	a0,a5
 254:	081000ef          	jal	ad4 <hal_gpio_toggle_pin>
 258:	fec42783          	lw	a5,-20(s0)
 25c:	00178793          	add	a5,a5,1
 260:	fef42623          	sw	a5,-20(s0)
 264:	fec42703          	lw	a4,-20(s0)
 268:	00600793          	li	a5,6
 26c:	fce7d8e3          	bge	a5,a4,23c <main+0x1c>
 270:	f71ff0ef          	jal	1e0 <delay>
 274:	fc1ff06f          	j	234 <main+0x14>

00000278 <get_bit_status>:
 278:	fd010113          	add	sp,sp,-48
 27c:	02812623          	sw	s0,44(sp)
 280:	03010413          	add	s0,sp,48
 284:	fca42e23          	sw	a0,-36(s0)
 288:	fcb42c23          	sw	a1,-40(s0)
 28c:	fdc42783          	lw	a5,-36(s0)
 290:	0007a703          	lw	a4,0(a5)
 294:	fd842783          	lw	a5,-40(s0)
 298:	00100693          	li	a3,1
 29c:	00f697b3          	sll	a5,a3,a5
 2a0:	00f777b3          	and	a5,a4,a5
 2a4:	fef42623          	sw	a5,-20(s0)
 2a8:	fec42783          	lw	a5,-20(s0)
 2ac:	00078513          	mv	a0,a5
 2b0:	02c12403          	lw	s0,44(sp)
 2b4:	03010113          	add	sp,sp,48
 2b8:	00008067          	ret

000002bc <change_bit32>:
 2bc:	fd010113          	add	sp,sp,-48
 2c0:	02112623          	sw	ra,44(sp)
 2c4:	02812423          	sw	s0,40(sp)
 2c8:	03010413          	add	s0,sp,48
 2cc:	fca42e23          	sw	a0,-36(s0)
 2d0:	fcb42c23          	sw	a1,-40(s0)
 2d4:	00060793          	mv	a5,a2
 2d8:	fcf40ba3          	sb	a5,-41(s0)
 2dc:	fd744783          	lbu	a5,-41(s0)
 2e0:	02078463          	beqz	a5,308 <change_bit32+0x4c>
 2e4:	fdc42783          	lw	a5,-36(s0)
 2e8:	0007a703          	lw	a4,0(a5)
 2ec:	fd842783          	lw	a5,-40(s0)
 2f0:	00100693          	li	a3,1
 2f4:	00f697b3          	sll	a5,a3,a5
 2f8:	00f76733          	or	a4,a4,a5
 2fc:	fdc42783          	lw	a5,-36(s0)
 300:	00e7a023          	sw	a4,0(a5)
 304:	03c0006f          	j	340 <change_bit32+0x84>
 308:	fd842583          	lw	a1,-40(s0)
 30c:	fdc42503          	lw	a0,-36(s0)
 310:	f69ff0ef          	jal	278 <get_bit_status>
 314:	fea42623          	sw	a0,-20(s0)
 318:	fec42783          	lw	a5,-20(s0)
 31c:	02078263          	beqz	a5,340 <change_bit32+0x84>
 320:	fdc42783          	lw	a5,-36(s0)
 324:	0007a703          	lw	a4,0(a5)
 328:	fd842783          	lw	a5,-40(s0)
 32c:	00100693          	li	a3,1
 330:	00f697b3          	sll	a5,a3,a5
 334:	00f74733          	xor	a4,a4,a5
 338:	fdc42783          	lw	a5,-36(s0)
 33c:	00e7a023          	sw	a4,0(a5)
 340:	00000013          	nop
 344:	02c12083          	lw	ra,44(sp)
 348:	02812403          	lw	s0,40(sp)
 34c:	03010113          	add	sp,sp,48
 350:	00008067          	ret

00000354 <hal_gpio_init_pin>:
 354:	fe010113          	add	sp,sp,-32
 358:	00112e23          	sw	ra,28(sp)
 35c:	00812c23          	sw	s0,24(sp)
 360:	02010413          	add	s0,sp,32
 364:	fea42623          	sw	a0,-20(s0)
 368:	fec42783          	lw	a5,-20(s0)
 36c:	0047a703          	lw	a4,4(a5)
 370:	00100793          	li	a5,1
 374:	02f71463          	bne	a4,a5,39c <hal_gpio_init_pin+0x48>
 378:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 37c:	00078713          	mv	a4,a5
 380:	fec42783          	lw	a5,-20(s0)
 384:	0007a783          	lw	a5,0(a5)
 388:	00100613          	li	a2,1
 38c:	00078593          	mv	a1,a5
 390:	00070513          	mv	a0,a4
 394:	f29ff0ef          	jal	2bc <change_bit32>
 398:	0300006f          	j	3c8 <hal_gpio_init_pin+0x74>
 39c:	fec42783          	lw	a5,-20(s0)
 3a0:	0047a783          	lw	a5,4(a5)
 3a4:	02079263          	bnez	a5,3c8 <hal_gpio_init_pin+0x74>
 3a8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 3ac:	00078713          	mv	a4,a5
 3b0:	fec42783          	lw	a5,-20(s0)
 3b4:	0007a783          	lw	a5,0(a5)
 3b8:	00000613          	li	a2,0
 3bc:	00078593          	mv	a1,a5
 3c0:	00070513          	mv	a0,a4
 3c4:	ef9ff0ef          	jal	2bc <change_bit32>
 3c8:	fec42783          	lw	a5,-20(s0)
 3cc:	0087a783          	lw	a5,8(a5)
 3d0:	02079463          	bnez	a5,3f8 <hal_gpio_init_pin+0xa4>
 3d4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 3d8:	00478713          	add	a4,a5,4
 3dc:	fec42783          	lw	a5,-20(s0)
 3e0:	0007a783          	lw	a5,0(a5)
 3e4:	00100613          	li	a2,1
 3e8:	00078593          	mv	a1,a5
 3ec:	00070513          	mv	a0,a4
 3f0:	ecdff0ef          	jal	2bc <change_bit32>
 3f4:	0340006f          	j	428 <hal_gpio_init_pin+0xd4>
 3f8:	fec42783          	lw	a5,-20(s0)
 3fc:	0087a703          	lw	a4,8(a5)
 400:	00100793          	li	a5,1
 404:	02f71263          	bne	a4,a5,428 <hal_gpio_init_pin+0xd4>
 408:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 40c:	00478713          	add	a4,a5,4
 410:	fec42783          	lw	a5,-20(s0)
 414:	0007a783          	lw	a5,0(a5)
 418:	00000613          	li	a2,0
 41c:	00078593          	mv	a1,a5
 420:	00070513          	mv	a0,a4
 424:	e99ff0ef          	jal	2bc <change_bit32>
 428:	fec42783          	lw	a5,-20(s0)
 42c:	0147a703          	lw	a4,20(a5)
 430:	00100793          	li	a5,1
 434:	02f71463          	bne	a4,a5,45c <hal_gpio_init_pin+0x108>
 438:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 43c:	01878713          	add	a4,a5,24
 440:	fec42783          	lw	a5,-20(s0)
 444:	0007a783          	lw	a5,0(a5)
 448:	00100613          	li	a2,1
 44c:	00078593          	mv	a1,a5
 450:	00070513          	mv	a0,a4
 454:	e69ff0ef          	jal	2bc <change_bit32>
 458:	0300006f          	j	488 <hal_gpio_init_pin+0x134>
 45c:	fec42783          	lw	a5,-20(s0)
 460:	0147a783          	lw	a5,20(a5)
 464:	02079263          	bnez	a5,488 <hal_gpio_init_pin+0x134>
 468:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 46c:	01878713          	add	a4,a5,24
 470:	fec42783          	lw	a5,-20(s0)
 474:	0007a783          	lw	a5,0(a5)
 478:	00000613          	li	a2,0
 47c:	00078593          	mv	a1,a5
 480:	00070513          	mv	a0,a4
 484:	e39ff0ef          	jal	2bc <change_bit32>
 488:	fec42783          	lw	a5,-20(s0)
 48c:	0147a783          	lw	a5,20(a5)
 490:	32078263          	beqz	a5,7b4 <_stack_ptr+0x234>
 494:	fec42783          	lw	a5,-20(s0)
 498:	0007a703          	lw	a4,0(a5)
 49c:	00f00793          	li	a5,15
 4a0:	16e7ee63          	bltu	a5,a4,61c <_stack_ptr+0x9c>
 4a4:	fec42783          	lw	a5,-20(s0)
 4a8:	0187a783          	lw	a5,24(a5)
 4ac:	00300713          	li	a4,3
 4b0:	10e78e63          	beq	a5,a4,5cc <_stack_ptr+0x4c>
 4b4:	00300713          	li	a4,3
 4b8:	2ef76e63          	bltu	a4,a5,7b4 <_stack_ptr+0x234>
 4bc:	00200713          	li	a4,2
 4c0:	0ae78e63          	beq	a5,a4,57c <hal_gpio_init_pin+0x228>
 4c4:	00200713          	li	a4,2
 4c8:	2ef76663          	bltu	a4,a5,7b4 <_stack_ptr+0x234>
 4cc:	00078863          	beqz	a5,4dc <hal_gpio_init_pin+0x188>
 4d0:	00100713          	li	a4,1
 4d4:	04e78c63          	beq	a5,a4,52c <hal_gpio_init_pin+0x1d8>
 4d8:	2dc0006f          	j	7b4 <_stack_ptr+0x234>
 4dc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 4e0:	01c78713          	add	a4,a5,28
 4e4:	fec42783          	lw	a5,-20(s0)
 4e8:	0007a783          	lw	a5,0(a5)
 4ec:	00179793          	sll	a5,a5,0x1
 4f0:	00178793          	add	a5,a5,1
 4f4:	00000613          	li	a2,0
 4f8:	00078593          	mv	a1,a5
 4fc:	00070513          	mv	a0,a4
 500:	dbdff0ef          	jal	2bc <change_bit32>
 504:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 508:	01c78713          	add	a4,a5,28
 50c:	fec42783          	lw	a5,-20(s0)
 510:	0007a783          	lw	a5,0(a5)
 514:	00179793          	sll	a5,a5,0x1
 518:	00000613          	li	a2,0
 51c:	00078593          	mv	a1,a5
 520:	00070513          	mv	a0,a4
 524:	d99ff0ef          	jal	2bc <change_bit32>
 528:	28c0006f          	j	7b4 <_stack_ptr+0x234>
 52c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 530:	01c78713          	add	a4,a5,28
 534:	fec42783          	lw	a5,-20(s0)
 538:	0007a783          	lw	a5,0(a5)
 53c:	00179793          	sll	a5,a5,0x1
 540:	00178793          	add	a5,a5,1
 544:	00000613          	li	a2,0
 548:	00078593          	mv	a1,a5
 54c:	00070513          	mv	a0,a4
 550:	d6dff0ef          	jal	2bc <change_bit32>
 554:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 558:	01c78713          	add	a4,a5,28
 55c:	fec42783          	lw	a5,-20(s0)
 560:	0007a783          	lw	a5,0(a5)
 564:	00179793          	sll	a5,a5,0x1
 568:	00100613          	li	a2,1
 56c:	00078593          	mv	a1,a5
 570:	00070513          	mv	a0,a4
 574:	d49ff0ef          	jal	2bc <change_bit32>
 578:	23c0006f          	j	7b4 <_stack_ptr+0x234>
 57c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 580:	01c78713          	add	a4,a5,28
 584:	fec42783          	lw	a5,-20(s0)
 588:	0007a783          	lw	a5,0(a5)
 58c:	00179793          	sll	a5,a5,0x1
 590:	00178793          	add	a5,a5,1
 594:	00100613          	li	a2,1
 598:	00078593          	mv	a1,a5
 59c:	00070513          	mv	a0,a4
 5a0:	d1dff0ef          	jal	2bc <change_bit32>
 5a4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 5a8:	01c78713          	add	a4,a5,28
 5ac:	fec42783          	lw	a5,-20(s0)
 5b0:	0007a783          	lw	a5,0(a5)
 5b4:	00179793          	sll	a5,a5,0x1
 5b8:	00000613          	li	a2,0
 5bc:	00078593          	mv	a1,a5
 5c0:	00070513          	mv	a0,a4
 5c4:	cf9ff0ef          	jal	2bc <change_bit32>
 5c8:	1ec0006f          	j	7b4 <_stack_ptr+0x234>
 5cc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 5d0:	01c78713          	add	a4,a5,28
 5d4:	fec42783          	lw	a5,-20(s0)
 5d8:	0007a783          	lw	a5,0(a5)
 5dc:	00179793          	sll	a5,a5,0x1
 5e0:	00178793          	add	a5,a5,1
 5e4:	00100613          	li	a2,1
 5e8:	00078593          	mv	a1,a5
 5ec:	00070513          	mv	a0,a4
 5f0:	ccdff0ef          	jal	2bc <change_bit32>
 5f4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 5f8:	01c78713          	add	a4,a5,28
 5fc:	fec42783          	lw	a5,-20(s0)
 600:	0007a783          	lw	a5,0(a5)
 604:	00179793          	sll	a5,a5,0x1
 608:	00100613          	li	a2,1
 60c:	00078593          	mv	a1,a5
 610:	00070513          	mv	a0,a4
 614:	ca9ff0ef          	jal	2bc <change_bit32>
 618:	19c0006f          	j	7b4 <_stack_ptr+0x234>
 61c:	fec42783          	lw	a5,-20(s0)
 620:	0007a703          	lw	a4,0(a5)
 624:	00f00793          	li	a5,15
 628:	18e7f663          	bgeu	a5,a4,7b4 <_stack_ptr+0x234>
 62c:	fec42783          	lw	a5,-20(s0)
 630:	0007a703          	lw	a4,0(a5)
 634:	01f00793          	li	a5,31
 638:	16e7ee63          	bltu	a5,a4,7b4 <_stack_ptr+0x234>
 63c:	fec42783          	lw	a5,-20(s0)
 640:	0187a783          	lw	a5,24(a5)
 644:	00300713          	li	a4,3
 648:	10e78e63          	beq	a5,a4,764 <_stack_ptr+0x1e4>
 64c:	00300713          	li	a4,3
 650:	16f76263          	bltu	a4,a5,7b4 <_stack_ptr+0x234>
 654:	00200713          	li	a4,2
 658:	0ae78e63          	beq	a5,a4,714 <_stack_ptr+0x194>
 65c:	00200713          	li	a4,2
 660:	14f76a63          	bltu	a4,a5,7b4 <_stack_ptr+0x234>
 664:	00078863          	beqz	a5,674 <_stack_ptr+0xf4>
 668:	00100713          	li	a4,1
 66c:	04e78c63          	beq	a5,a4,6c4 <_stack_ptr+0x144>
 670:	1440006f          	j	7b4 <_stack_ptr+0x234>
 674:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 678:	02078713          	add	a4,a5,32
 67c:	fec42783          	lw	a5,-20(s0)
 680:	0007a783          	lw	a5,0(a5)
 684:	00179793          	sll	a5,a5,0x1
 688:	00178793          	add	a5,a5,1
 68c:	00000613          	li	a2,0
 690:	00078593          	mv	a1,a5
 694:	00070513          	mv	a0,a4
 698:	c25ff0ef          	jal	2bc <change_bit32>
 69c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 6a0:	02078713          	add	a4,a5,32
 6a4:	fec42783          	lw	a5,-20(s0)
 6a8:	0007a783          	lw	a5,0(a5)
 6ac:	00179793          	sll	a5,a5,0x1
 6b0:	00000613          	li	a2,0
 6b4:	00078593          	mv	a1,a5
 6b8:	00070513          	mv	a0,a4
 6bc:	c01ff0ef          	jal	2bc <change_bit32>
 6c0:	0f40006f          	j	7b4 <_stack_ptr+0x234>
 6c4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 6c8:	02078713          	add	a4,a5,32
 6cc:	fec42783          	lw	a5,-20(s0)
 6d0:	0007a783          	lw	a5,0(a5)
 6d4:	00179793          	sll	a5,a5,0x1
 6d8:	00178793          	add	a5,a5,1
 6dc:	00000613          	li	a2,0
 6e0:	00078593          	mv	a1,a5
 6e4:	00070513          	mv	a0,a4
 6e8:	bd5ff0ef          	jal	2bc <change_bit32>
 6ec:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 6f0:	02078713          	add	a4,a5,32
 6f4:	fec42783          	lw	a5,-20(s0)
 6f8:	0007a783          	lw	a5,0(a5)
 6fc:	00179793          	sll	a5,a5,0x1
 700:	00100613          	li	a2,1
 704:	00078593          	mv	a1,a5
 708:	00070513          	mv	a0,a4
 70c:	bb1ff0ef          	jal	2bc <change_bit32>
 710:	0a40006f          	j	7b4 <_stack_ptr+0x234>
 714:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 718:	02078713          	add	a4,a5,32
 71c:	fec42783          	lw	a5,-20(s0)
 720:	0007a783          	lw	a5,0(a5)
 724:	00179793          	sll	a5,a5,0x1
 728:	00178793          	add	a5,a5,1
 72c:	00100613          	li	a2,1
 730:	00078593          	mv	a1,a5
 734:	00070513          	mv	a0,a4
 738:	b85ff0ef          	jal	2bc <change_bit32>
 73c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 740:	02078713          	add	a4,a5,32
 744:	fec42783          	lw	a5,-20(s0)
 748:	0007a783          	lw	a5,0(a5)
 74c:	00179793          	sll	a5,a5,0x1
 750:	00000613          	li	a2,0
 754:	00078593          	mv	a1,a5
 758:	00070513          	mv	a0,a4
 75c:	b61ff0ef          	jal	2bc <change_bit32>
 760:	0540006f          	j	7b4 <_stack_ptr+0x234>
 764:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 768:	02078713          	add	a4,a5,32
 76c:	fec42783          	lw	a5,-20(s0)
 770:	0007a783          	lw	a5,0(a5)
 774:	00179793          	sll	a5,a5,0x1
 778:	00178793          	add	a5,a5,1
 77c:	00100613          	li	a2,1
 780:	00078593          	mv	a1,a5
 784:	00070513          	mv	a0,a4
 788:	b35ff0ef          	jal	2bc <change_bit32>
 78c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 790:	02078713          	add	a4,a5,32
 794:	fec42783          	lw	a5,-20(s0)
 798:	0007a783          	lw	a5,0(a5)
 79c:	00179793          	sll	a5,a5,0x1
 7a0:	00100613          	li	a2,1
 7a4:	00078593          	mv	a1,a5
 7a8:	00070513          	mv	a0,a4
 7ac:	b11ff0ef          	jal	2bc <change_bit32>
 7b0:	00000013          	nop
 7b4:	00000013          	nop
 7b8:	01c12083          	lw	ra,28(sp)
 7bc:	01812403          	lw	s0,24(sp)
 7c0:	02010113          	add	sp,sp,32
 7c4:	00008067          	ret

000007c8 <hal_gpio_reset_pin>:
 7c8:	fc010113          	add	sp,sp,-64
 7cc:	02112e23          	sw	ra,60(sp)
 7d0:	02812c23          	sw	s0,56(sp)
 7d4:	04010413          	add	s0,sp,64
 7d8:	fca42623          	sw	a0,-52(s0)
 7dc:	fc042a23          	sw	zero,-44(s0)
 7e0:	fc042c23          	sw	zero,-40(s0)
 7e4:	fc042e23          	sw	zero,-36(s0)
 7e8:	fe042023          	sw	zero,-32(s0)
 7ec:	fe042223          	sw	zero,-28(s0)
 7f0:	fe042423          	sw	zero,-24(s0)
 7f4:	fe042623          	sw	zero,-20(s0)
 7f8:	fcc42783          	lw	a5,-52(s0)
 7fc:	fcf42a23          	sw	a5,-44(s0)
 800:	fd440793          	add	a5,s0,-44
 804:	00078513          	mv	a0,a5
 808:	b4dff0ef          	jal	354 <hal_gpio_init_pin>
 80c:	00000013          	nop
 810:	03c12083          	lw	ra,60(sp)
 814:	03812403          	lw	s0,56(sp)
 818:	04010113          	add	sp,sp,64
 81c:	00008067          	ret

00000820 <hal_gpio_reset_controller>:
 820:	ff010113          	add	sp,sp,-16
 824:	00812623          	sw	s0,12(sp)
 828:	01010413          	add	s0,sp,16
 82c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 830:	0007a023          	sw	zero,0(a5)
 834:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 838:	0007a223          	sw	zero,4(a5)
 83c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 840:	0007a623          	sw	zero,12(a5)
 844:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 848:	0007a823          	sw	zero,16(a5)
 84c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 850:	0007aa23          	sw	zero,20(a5)
 854:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 858:	0007ac23          	sw	zero,24(a5)
 85c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 860:	0007ae23          	sw	zero,28(a5)
 864:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 868:	0207a023          	sw	zero,32(a5)
 86c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 870:	0207a423          	sw	zero,40(a5)
 874:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 878:	0207a623          	sw	zero,44(a5)
 87c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 880:	0207a823          	sw	zero,48(a5)
 884:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 888:	0207aa23          	sw	zero,52(a5)
 88c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 890:	0207ac23          	sw	zero,56(a5)
 894:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 898:	0207ae23          	sw	zero,60(a5)
 89c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8a0:	0407a223          	sw	zero,68(a5)
 8a4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8a8:	0407a423          	sw	zero,72(a5)
 8ac:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8b0:	0407a623          	sw	zero,76(a5)
 8b4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8b8:	0407a823          	sw	zero,80(a5)
 8bc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8c0:	0407aa23          	sw	zero,84(a5)
 8c4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8c8:	0407ac23          	sw	zero,88(a5)
 8cc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8d0:	0607a023          	sw	zero,96(a5)
 8d4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8d8:	0607a223          	sw	zero,100(a5)
 8dc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8e0:	0607a423          	sw	zero,104(a5)
 8e4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8e8:	0607a623          	sw	zero,108(a5)
 8ec:	00000013          	nop
 8f0:	00c12403          	lw	s0,12(sp)
 8f4:	01010113          	add	sp,sp,16
 8f8:	00008067          	ret

000008fc <hal_gpio_output_set>:
 8fc:	fe010113          	add	sp,sp,-32
 900:	00812e23          	sw	s0,28(sp)
 904:	02010413          	add	s0,sp,32
 908:	fea42623          	sw	a0,-20(s0)
 90c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 910:	fec42703          	lw	a4,-20(s0)
 914:	00e7a623          	sw	a4,12(a5)
 918:	00000013          	nop
 91c:	01c12403          	lw	s0,28(sp)
 920:	02010113          	add	sp,sp,32
 924:	00008067          	ret

00000928 <hal_gpio_read_output>:
 928:	fe010113          	add	sp,sp,-32
 92c:	00812e23          	sw	s0,28(sp)
 930:	02010413          	add	s0,sp,32
 934:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 938:	00c7a783          	lw	a5,12(a5)
 93c:	fef42623          	sw	a5,-20(s0)
 940:	fec42783          	lw	a5,-20(s0)
 944:	00078513          	mv	a0,a5
 948:	01c12403          	lw	s0,28(sp)
 94c:	02010113          	add	sp,sp,32
 950:	00008067          	ret

00000954 <hal_gpio_read_output_pin>:
 954:	fd010113          	add	sp,sp,-48
 958:	02112623          	sw	ra,44(sp)
 95c:	02812423          	sw	s0,40(sp)
 960:	03010413          	add	s0,sp,48
 964:	fca42e23          	sw	a0,-36(s0)
 968:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 96c:	00c78793          	add	a5,a5,12
 970:	fdc42583          	lw	a1,-36(s0)
 974:	00078513          	mv	a0,a5
 978:	901ff0ef          	jal	278 <get_bit_status>
 97c:	fea42623          	sw	a0,-20(s0)
 980:	fec42783          	lw	a5,-20(s0)
 984:	00f037b3          	snez	a5,a5
 988:	0ff7f793          	zext.b	a5,a5
 98c:	00078513          	mv	a0,a5
 990:	02c12083          	lw	ra,44(sp)
 994:	02812403          	lw	s0,40(sp)
 998:	03010113          	add	sp,sp,48
 99c:	00008067          	ret

000009a0 <hal_gpio_set_pin>:
 9a0:	fe010113          	add	sp,sp,-32
 9a4:	00812e23          	sw	s0,28(sp)
 9a8:	02010413          	add	s0,sp,32
 9ac:	fea42623          	sw	a0,-20(s0)
 9b0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 9b4:	fec42703          	lw	a4,-20(s0)
 9b8:	00100693          	li	a3,1
 9bc:	00e69733          	sll	a4,a3,a4
 9c0:	00e7a823          	sw	a4,16(a5)
 9c4:	00000013          	nop
 9c8:	01c12403          	lw	s0,28(sp)
 9cc:	02010113          	add	sp,sp,32
 9d0:	00008067          	ret

000009d4 <hal_gpio_clear_pin>:
 9d4:	fe010113          	add	sp,sp,-32
 9d8:	00812e23          	sw	s0,28(sp)
 9dc:	02010413          	add	s0,sp,32
 9e0:	fea42623          	sw	a0,-20(s0)
 9e4:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 9e8:	fec42703          	lw	a4,-20(s0)
 9ec:	00100693          	li	a3,1
 9f0:	00e69733          	sll	a4,a3,a4
 9f4:	00e7aa23          	sw	a4,20(a5)
 9f8:	00000013          	nop
 9fc:	01c12403          	lw	s0,28(sp)
 a00:	02010113          	add	sp,sp,32
 a04:	00008067          	ret

00000a08 <hal_gpio_read_pins>:
 a08:	fe010113          	add	sp,sp,-32
 a0c:	00812e23          	sw	s0,28(sp)
 a10:	02010413          	add	s0,sp,32
 a14:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 a18:	0087a783          	lw	a5,8(a5)
 a1c:	fef42623          	sw	a5,-20(s0)
 a20:	fec42783          	lw	a5,-20(s0)
 a24:	00078513          	mv	a0,a5
 a28:	01c12403          	lw	s0,28(sp)
 a2c:	02010113          	add	sp,sp,32
 a30:	00008067          	ret

00000a34 <hal_gpio_read_pin>:
 a34:	fd010113          	add	sp,sp,-48
 a38:	02112623          	sw	ra,44(sp)
 a3c:	02812423          	sw	s0,40(sp)
 a40:	03010413          	add	s0,sp,48
 a44:	fca42e23          	sw	a0,-36(s0)
 a48:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 a4c:	00878793          	add	a5,a5,8
 a50:	fdc42583          	lw	a1,-36(s0)
 a54:	00078513          	mv	a0,a5
 a58:	821ff0ef          	jal	278 <get_bit_status>
 a5c:	fea42623          	sw	a0,-20(s0)
 a60:	fec42783          	lw	a5,-20(s0)
 a64:	00f037b3          	snez	a5,a5
 a68:	0ff7f793          	zext.b	a5,a5
 a6c:	00078513          	mv	a0,a5
 a70:	02c12083          	lw	ra,44(sp)
 a74:	02812403          	lw	s0,40(sp)
 a78:	03010113          	add	sp,sp,48
 a7c:	00008067          	ret

00000a80 <hal_gpio_write_pin>:
 a80:	fe010113          	add	sp,sp,-32
 a84:	00112e23          	sw	ra,28(sp)
 a88:	00812c23          	sw	s0,24(sp)
 a8c:	02010413          	add	s0,sp,32
 a90:	fea42623          	sw	a0,-20(s0)
 a94:	feb42423          	sw	a1,-24(s0)
 a98:	fe842783          	lw	a5,-24(s0)
 a9c:	00079863          	bnez	a5,aac <hal_gpio_write_pin+0x2c>
 aa0:	fec42503          	lw	a0,-20(s0)
 aa4:	f31ff0ef          	jal	9d4 <hal_gpio_clear_pin>
 aa8:	0180006f          	j	ac0 <hal_gpio_write_pin+0x40>
 aac:	fe842703          	lw	a4,-24(s0)
 ab0:	00100793          	li	a5,1
 ab4:	00f71663          	bne	a4,a5,ac0 <hal_gpio_write_pin+0x40>
 ab8:	fec42503          	lw	a0,-20(s0)
 abc:	ee5ff0ef          	jal	9a0 <hal_gpio_set_pin>
 ac0:	00000013          	nop
 ac4:	01c12083          	lw	ra,28(sp)
 ac8:	01812403          	lw	s0,24(sp)
 acc:	02010113          	add	sp,sp,32
 ad0:	00008067          	ret

00000ad4 <hal_gpio_toggle_pin>:
 ad4:	fe010113          	add	sp,sp,-32
 ad8:	00112e23          	sw	ra,28(sp)
 adc:	00812c23          	sw	s0,24(sp)
 ae0:	02010413          	add	s0,sp,32
 ae4:	fea42623          	sw	a0,-20(s0)
 ae8:	fec42503          	lw	a0,-20(s0)
 aec:	e69ff0ef          	jal	954 <hal_gpio_read_output_pin>
 af0:	00050713          	mv	a4,a0
 af4:	00100793          	li	a5,1
 af8:	00f71a63          	bne	a4,a5,b0c <hal_gpio_toggle_pin+0x38>
 afc:	00000593          	li	a1,0
 b00:	fec42503          	lw	a0,-20(s0)
 b04:	f7dff0ef          	jal	a80 <hal_gpio_write_pin>
 b08:	0100006f          	j	b18 <hal_gpio_toggle_pin+0x44>
 b0c:	00100593          	li	a1,1
 b10:	fec42503          	lw	a0,-20(s0)
 b14:	f6dff0ef          	jal	a80 <hal_gpio_write_pin>
 b18:	00000013          	nop
 b1c:	01c12083          	lw	ra,28(sp)
 b20:	01812403          	lw	s0,24(sp)
 b24:	02010113          	add	sp,sp,32
 b28:	00008067          	ret

Disassembly of section .data:

00000000 <GPIO_pins>:
   0:	0001                	.insn	2, 0x0001
   2:	0000                	.insn	2, 0x
   4:	00000003          	lb	zero,0(zero) # 0 <GPIO_pins>
   8:	0005                	.insn	2, 0x0005
   a:	0000                	.insn	2, 0x
   c:	0006                	.insn	2, 0x0006
   e:	0000                	.insn	2, 0x
  10:	00000007          	.insn	4, 0x0007
  14:	0009                	.insn	2, 0x0009
  16:	0000                	.insn	2, 0x
  18:	0000000b          	.insn	4, 0x000b

0000001c <sw_ptr>:
  1c:	0000                	.insn	2, 0x
  1e:	0100                	.insn	2, 0x0100

00000020 <led_ptr>:
  20:	0000                	.insn	2, 0x
  22:	0200                	.insn	2, 0x0200

00000024 <ps2_ptr>:
  24:	0000                	.insn	2, 0x
  26:	0300                	.insn	2, 0x0300

00000028 <hex_ptr>:
  28:	0000                	.insn	2, 0x
  2a:	0400                	.insn	2, 0x0400

0000002c <rx_ptr>:
  2c:	0000                	.insn	2, 0x
  2e:	0500                	.insn	2, 0x0500

00000030 <tx_ptr>:
  30:	0000                	.insn	2, 0x
  32:	0600                	.insn	2, 0x0600

00000034 <timer_ptr>:
  34:	0000                	.insn	2, 0x
  36:	0800                	.insn	2, 0x0800

00000038 <gpio_ptr>:
  38:	0000                	.insn	2, 0x
  3a:	0900                	.insn	2, 0x0900

0000003c <collider_ptr>:
  3c:	0000                	.insn	2, 0x
  3e:	ff00                	.insn	2, 0xff00

Disassembly of section .comment:

00000000 <.comment>:
   0:	3a434347          	.insn	4, 0x3a434347
   4:	2820                	.insn	2, 0x2820
   6:	5078                	.insn	2, 0x5078
   8:	6361                	.insn	2, 0x6361
   a:	4e47206b          	.insn	4, 0x4e47206b
   e:	2055                	.insn	2, 0x2055
  10:	4952                	.insn	2, 0x4952
  12:	562d4353          	.insn	4, 0x562d4353
  16:	4520                	.insn	2, 0x4520
  18:	626d                	.insn	2, 0x626d
  1a:	6465                	.insn	2, 0x6465
  1c:	6564                	.insn	2, 0x6564
  1e:	2064                	.insn	2, 0x2064
  20:	20434347          	.insn	4, 0x20434347
  24:	3878                	.insn	2, 0x3878
  26:	5f36                	.insn	2, 0x5f36
  28:	3436                	.insn	2, 0x3436
  2a:	2029                	.insn	2, 0x2029
  2c:	3331                	.insn	2, 0x3331
  2e:	322e                	.insn	2, 0x322e
  30:	302e                	.insn	2, 0x302e
	...

Disassembly of section .riscv.attributes:

00000000 <.riscv.attributes>:
   0:	2841                	.insn	2, 0x2841
   2:	0000                	.insn	2, 0x
   4:	7200                	.insn	2, 0x7200
   6:	7369                	.insn	2, 0x7369
   8:	01007663          	bgeu	zero,a6,14 <_bss_init_loop>
   c:	001e                	.insn	2, 0x001e
   e:	0000                	.insn	2, 0x
  10:	1004                	.insn	2, 0x1004
  12:	7205                	.insn	2, 0x7205
  14:	3376                	.insn	2, 0x3376
  16:	6932                	.insn	2, 0x6932
  18:	7032                	.insn	2, 0x7032
  1a:	5f31                	.insn	2, 0x5f31
  1c:	697a                	.insn	2, 0x697a
  1e:	32727363          	bgeu	tp,t2,344 <change_bit32+0x88>
  22:	3070                	.insn	2, 0x3070
  24:	0800                	.insn	2, 0x0800
  26:	0a01                	.insn	2, 0x0a01
  28:	Address 0x28 is out of bounds.

