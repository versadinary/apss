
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
  48:	1e0000ef          	jal	228 <main>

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
 15c:	0680006f          	j	1c4 <gpio_init_pins+0x7c>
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
 194:	fc042a23          	sw	zero,-44(s0)
 198:	fc042c23          	sw	zero,-40(s0)
 19c:	00100793          	li	a5,1
 1a0:	fef42223          	sw	a5,-28(s0)
 1a4:	00100793          	li	a5,1
 1a8:	fef42423          	sw	a5,-24(s0)
 1ac:	fd040793          	add	a5,s0,-48
 1b0:	00078513          	mv	a0,a5
 1b4:	174000ef          	jal	328 <hal_gpio_init_pin>
 1b8:	fec42783          	lw	a5,-20(s0)
 1bc:	00178793          	add	a5,a5,1
 1c0:	fef42623          	sw	a5,-20(s0)
 1c4:	fec42703          	lw	a4,-20(s0)
 1c8:	00600793          	li	a5,6
 1cc:	f8e7dae3          	bge	a5,a4,160 <gpio_init_pins+0x18>
 1d0:	00000013          	nop
 1d4:	00000013          	nop
 1d8:	02c12083          	lw	ra,44(sp)
 1dc:	02812403          	lw	s0,40(sp)
 1e0:	03010113          	add	sp,sp,48
 1e4:	00008067          	ret

000001e8 <delay>:
 1e8:	fe010113          	add	sp,sp,-32
 1ec:	00812e23          	sw	s0,28(sp)
 1f0:	02010413          	add	s0,sp,32
 1f4:	fe042623          	sw	zero,-20(s0)
 1f8:	0100006f          	j	208 <delay+0x20>
 1fc:	fec42783          	lw	a5,-20(s0)
 200:	00178793          	add	a5,a5,1
 204:	fef42623          	sw	a5,-20(s0)
 208:	fec42703          	lw	a4,-20(s0)
 20c:	0f900793          	li	a5,249
 210:	fee7d6e3          	bge	a5,a4,1fc <delay+0x14>
 214:	00000013          	nop
 218:	00000013          	nop
 21c:	01c12403          	lw	s0,28(sp)
 220:	02010113          	add	sp,sp,32
 224:	00008067          	ret

00000228 <main>:
 228:	ff010113          	add	sp,sp,-16
 22c:	00112623          	sw	ra,12(sp)
 230:	00812423          	sw	s0,8(sp)
 234:	01010413          	add	s0,sp,16
 238:	f11ff0ef          	jal	148 <gpio_init_pins>
 23c:	02002783          	lw	a5,32(zero) # 20 <led_ptr>
 240:	04002703          	lw	a4,64(zero) # 40 <_main_call>
 244:	00e7a023          	sw	a4,0(a5)
 248:	ff5ff06f          	j	23c <main+0x14>

0000024c <get_bit_status>:
 24c:	fd010113          	add	sp,sp,-48
 250:	02812623          	sw	s0,44(sp)
 254:	03010413          	add	s0,sp,48
 258:	fca42e23          	sw	a0,-36(s0)
 25c:	fcb42c23          	sw	a1,-40(s0)
 260:	fdc42783          	lw	a5,-36(s0)
 264:	0007a703          	lw	a4,0(a5)
 268:	fd842783          	lw	a5,-40(s0)
 26c:	00100693          	li	a3,1
 270:	00f697b3          	sll	a5,a3,a5
 274:	00f777b3          	and	a5,a4,a5
 278:	fef42623          	sw	a5,-20(s0)
 27c:	fec42783          	lw	a5,-20(s0)
 280:	00078513          	mv	a0,a5
 284:	02c12403          	lw	s0,44(sp)
 288:	03010113          	add	sp,sp,48
 28c:	00008067          	ret

00000290 <change_bit32>:
 290:	fd010113          	add	sp,sp,-48
 294:	02112623          	sw	ra,44(sp)
 298:	02812423          	sw	s0,40(sp)
 29c:	03010413          	add	s0,sp,48
 2a0:	fca42e23          	sw	a0,-36(s0)
 2a4:	fcb42c23          	sw	a1,-40(s0)
 2a8:	00060793          	mv	a5,a2
 2ac:	fcf40ba3          	sb	a5,-41(s0)
 2b0:	fd744783          	lbu	a5,-41(s0)
 2b4:	02078463          	beqz	a5,2dc <change_bit32+0x4c>
 2b8:	fdc42783          	lw	a5,-36(s0)
 2bc:	0007a703          	lw	a4,0(a5)
 2c0:	fd842783          	lw	a5,-40(s0)
 2c4:	00100693          	li	a3,1
 2c8:	00f697b3          	sll	a5,a3,a5
 2cc:	00f76733          	or	a4,a4,a5
 2d0:	fdc42783          	lw	a5,-36(s0)
 2d4:	00e7a023          	sw	a4,0(a5)
 2d8:	03c0006f          	j	314 <change_bit32+0x84>
 2dc:	fd842583          	lw	a1,-40(s0)
 2e0:	fdc42503          	lw	a0,-36(s0)
 2e4:	f69ff0ef          	jal	24c <get_bit_status>
 2e8:	fea42623          	sw	a0,-20(s0)
 2ec:	fec42783          	lw	a5,-20(s0)
 2f0:	02078263          	beqz	a5,314 <change_bit32+0x84>
 2f4:	fdc42783          	lw	a5,-36(s0)
 2f8:	0007a703          	lw	a4,0(a5)
 2fc:	fd842783          	lw	a5,-40(s0)
 300:	00100693          	li	a3,1
 304:	00f697b3          	sll	a5,a3,a5
 308:	00f74733          	xor	a4,a4,a5
 30c:	fdc42783          	lw	a5,-36(s0)
 310:	00e7a023          	sw	a4,0(a5)
 314:	00000013          	nop
 318:	02c12083          	lw	ra,44(sp)
 31c:	02812403          	lw	s0,40(sp)
 320:	03010113          	add	sp,sp,48
 324:	00008067          	ret

00000328 <hal_gpio_init_pin>:
 328:	fe010113          	add	sp,sp,-32
 32c:	00112e23          	sw	ra,28(sp)
 330:	00812c23          	sw	s0,24(sp)
 334:	02010413          	add	s0,sp,32
 338:	fea42623          	sw	a0,-20(s0)
 33c:	fec42783          	lw	a5,-20(s0)
 340:	0047a703          	lw	a4,4(a5)
 344:	00100793          	li	a5,1
 348:	02f71463          	bne	a4,a5,370 <hal_gpio_init_pin+0x48>
 34c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 350:	00078713          	mv	a4,a5
 354:	fec42783          	lw	a5,-20(s0)
 358:	0007a783          	lw	a5,0(a5)
 35c:	00100613          	li	a2,1
 360:	00078593          	mv	a1,a5
 364:	00070513          	mv	a0,a4
 368:	f29ff0ef          	jal	290 <change_bit32>
 36c:	0300006f          	j	39c <hal_gpio_init_pin+0x74>
 370:	fec42783          	lw	a5,-20(s0)
 374:	0047a783          	lw	a5,4(a5)
 378:	02079263          	bnez	a5,39c <hal_gpio_init_pin+0x74>
 37c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 380:	00078713          	mv	a4,a5
 384:	fec42783          	lw	a5,-20(s0)
 388:	0007a783          	lw	a5,0(a5)
 38c:	00000613          	li	a2,0
 390:	00078593          	mv	a1,a5
 394:	00070513          	mv	a0,a4
 398:	ef9ff0ef          	jal	290 <change_bit32>
 39c:	fec42783          	lw	a5,-20(s0)
 3a0:	0087a783          	lw	a5,8(a5)
 3a4:	02079463          	bnez	a5,3cc <hal_gpio_init_pin+0xa4>
 3a8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 3ac:	00478713          	add	a4,a5,4
 3b0:	fec42783          	lw	a5,-20(s0)
 3b4:	0007a783          	lw	a5,0(a5)
 3b8:	00100613          	li	a2,1
 3bc:	00078593          	mv	a1,a5
 3c0:	00070513          	mv	a0,a4
 3c4:	ecdff0ef          	jal	290 <change_bit32>
 3c8:	0340006f          	j	3fc <hal_gpio_init_pin+0xd4>
 3cc:	fec42783          	lw	a5,-20(s0)
 3d0:	0087a703          	lw	a4,8(a5)
 3d4:	00100793          	li	a5,1
 3d8:	02f71263          	bne	a4,a5,3fc <hal_gpio_init_pin+0xd4>
 3dc:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 3e0:	00478713          	add	a4,a5,4
 3e4:	fec42783          	lw	a5,-20(s0)
 3e8:	0007a783          	lw	a5,0(a5)
 3ec:	00000613          	li	a2,0
 3f0:	00078593          	mv	a1,a5
 3f4:	00070513          	mv	a0,a4
 3f8:	e99ff0ef          	jal	290 <change_bit32>
 3fc:	fec42783          	lw	a5,-20(s0)
 400:	0147a703          	lw	a4,20(a5)
 404:	00100793          	li	a5,1
 408:	02f71463          	bne	a4,a5,430 <hal_gpio_init_pin+0x108>
 40c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 410:	01878713          	add	a4,a5,24
 414:	fec42783          	lw	a5,-20(s0)
 418:	0007a783          	lw	a5,0(a5)
 41c:	00100613          	li	a2,1
 420:	00078593          	mv	a1,a5
 424:	00070513          	mv	a0,a4
 428:	e69ff0ef          	jal	290 <change_bit32>
 42c:	0300006f          	j	45c <hal_gpio_init_pin+0x134>
 430:	fec42783          	lw	a5,-20(s0)
 434:	0147a783          	lw	a5,20(a5)
 438:	02079263          	bnez	a5,45c <hal_gpio_init_pin+0x134>
 43c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 440:	01878713          	add	a4,a5,24
 444:	fec42783          	lw	a5,-20(s0)
 448:	0007a783          	lw	a5,0(a5)
 44c:	00000613          	li	a2,0
 450:	00078593          	mv	a1,a5
 454:	00070513          	mv	a0,a4
 458:	e39ff0ef          	jal	290 <change_bit32>
 45c:	fec42783          	lw	a5,-20(s0)
 460:	0147a783          	lw	a5,20(a5)
 464:	32078263          	beqz	a5,788 <_stack_ptr+0x208>
 468:	fec42783          	lw	a5,-20(s0)
 46c:	0007a703          	lw	a4,0(a5)
 470:	00f00793          	li	a5,15
 474:	16e7ee63          	bltu	a5,a4,5f0 <_stack_ptr+0x70>
 478:	fec42783          	lw	a5,-20(s0)
 47c:	0187a783          	lw	a5,24(a5)
 480:	00300713          	li	a4,3
 484:	10e78e63          	beq	a5,a4,5a0 <_stack_ptr+0x20>
 488:	00300713          	li	a4,3
 48c:	2ef76e63          	bltu	a4,a5,788 <_stack_ptr+0x208>
 490:	00200713          	li	a4,2
 494:	0ae78e63          	beq	a5,a4,550 <hal_gpio_init_pin+0x228>
 498:	00200713          	li	a4,2
 49c:	2ef76663          	bltu	a4,a5,788 <_stack_ptr+0x208>
 4a0:	00078863          	beqz	a5,4b0 <hal_gpio_init_pin+0x188>
 4a4:	00100713          	li	a4,1
 4a8:	04e78c63          	beq	a5,a4,500 <hal_gpio_init_pin+0x1d8>
 4ac:	2dc0006f          	j	788 <_stack_ptr+0x208>
 4b0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 4b4:	01c78713          	add	a4,a5,28
 4b8:	fec42783          	lw	a5,-20(s0)
 4bc:	0007a783          	lw	a5,0(a5)
 4c0:	00179793          	sll	a5,a5,0x1
 4c4:	00178793          	add	a5,a5,1
 4c8:	00000613          	li	a2,0
 4cc:	00078593          	mv	a1,a5
 4d0:	00070513          	mv	a0,a4
 4d4:	dbdff0ef          	jal	290 <change_bit32>
 4d8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 4dc:	01c78713          	add	a4,a5,28
 4e0:	fec42783          	lw	a5,-20(s0)
 4e4:	0007a783          	lw	a5,0(a5)
 4e8:	00179793          	sll	a5,a5,0x1
 4ec:	00000613          	li	a2,0
 4f0:	00078593          	mv	a1,a5
 4f4:	00070513          	mv	a0,a4
 4f8:	d99ff0ef          	jal	290 <change_bit32>
 4fc:	28c0006f          	j	788 <_stack_ptr+0x208>
 500:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 504:	01c78713          	add	a4,a5,28
 508:	fec42783          	lw	a5,-20(s0)
 50c:	0007a783          	lw	a5,0(a5)
 510:	00179793          	sll	a5,a5,0x1
 514:	00178793          	add	a5,a5,1
 518:	00000613          	li	a2,0
 51c:	00078593          	mv	a1,a5
 520:	00070513          	mv	a0,a4
 524:	d6dff0ef          	jal	290 <change_bit32>
 528:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 52c:	01c78713          	add	a4,a5,28
 530:	fec42783          	lw	a5,-20(s0)
 534:	0007a783          	lw	a5,0(a5)
 538:	00179793          	sll	a5,a5,0x1
 53c:	00100613          	li	a2,1
 540:	00078593          	mv	a1,a5
 544:	00070513          	mv	a0,a4
 548:	d49ff0ef          	jal	290 <change_bit32>
 54c:	23c0006f          	j	788 <_stack_ptr+0x208>
 550:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 554:	01c78713          	add	a4,a5,28
 558:	fec42783          	lw	a5,-20(s0)
 55c:	0007a783          	lw	a5,0(a5)
 560:	00179793          	sll	a5,a5,0x1
 564:	00178793          	add	a5,a5,1
 568:	00100613          	li	a2,1
 56c:	00078593          	mv	a1,a5
 570:	00070513          	mv	a0,a4
 574:	d1dff0ef          	jal	290 <change_bit32>
 578:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 57c:	01c78713          	add	a4,a5,28
 580:	fec42783          	lw	a5,-20(s0)
 584:	0007a783          	lw	a5,0(a5)
 588:	00179793          	sll	a5,a5,0x1
 58c:	00000613          	li	a2,0
 590:	00078593          	mv	a1,a5
 594:	00070513          	mv	a0,a4
 598:	cf9ff0ef          	jal	290 <change_bit32>
 59c:	1ec0006f          	j	788 <_stack_ptr+0x208>
 5a0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 5a4:	01c78713          	add	a4,a5,28
 5a8:	fec42783          	lw	a5,-20(s0)
 5ac:	0007a783          	lw	a5,0(a5)
 5b0:	00179793          	sll	a5,a5,0x1
 5b4:	00178793          	add	a5,a5,1
 5b8:	00100613          	li	a2,1
 5bc:	00078593          	mv	a1,a5
 5c0:	00070513          	mv	a0,a4
 5c4:	ccdff0ef          	jal	290 <change_bit32>
 5c8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 5cc:	01c78713          	add	a4,a5,28
 5d0:	fec42783          	lw	a5,-20(s0)
 5d4:	0007a783          	lw	a5,0(a5)
 5d8:	00179793          	sll	a5,a5,0x1
 5dc:	00100613          	li	a2,1
 5e0:	00078593          	mv	a1,a5
 5e4:	00070513          	mv	a0,a4
 5e8:	ca9ff0ef          	jal	290 <change_bit32>
 5ec:	19c0006f          	j	788 <_stack_ptr+0x208>
 5f0:	fec42783          	lw	a5,-20(s0)
 5f4:	0007a703          	lw	a4,0(a5)
 5f8:	00f00793          	li	a5,15
 5fc:	18e7f663          	bgeu	a5,a4,788 <_stack_ptr+0x208>
 600:	fec42783          	lw	a5,-20(s0)
 604:	0007a703          	lw	a4,0(a5)
 608:	01f00793          	li	a5,31
 60c:	16e7ee63          	bltu	a5,a4,788 <_stack_ptr+0x208>
 610:	fec42783          	lw	a5,-20(s0)
 614:	0187a783          	lw	a5,24(a5)
 618:	00300713          	li	a4,3
 61c:	10e78e63          	beq	a5,a4,738 <_stack_ptr+0x1b8>
 620:	00300713          	li	a4,3
 624:	16f76263          	bltu	a4,a5,788 <_stack_ptr+0x208>
 628:	00200713          	li	a4,2
 62c:	0ae78e63          	beq	a5,a4,6e8 <_stack_ptr+0x168>
 630:	00200713          	li	a4,2
 634:	14f76a63          	bltu	a4,a5,788 <_stack_ptr+0x208>
 638:	00078863          	beqz	a5,648 <_stack_ptr+0xc8>
 63c:	00100713          	li	a4,1
 640:	04e78c63          	beq	a5,a4,698 <_stack_ptr+0x118>
 644:	1440006f          	j	788 <_stack_ptr+0x208>
 648:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 64c:	02078713          	add	a4,a5,32
 650:	fec42783          	lw	a5,-20(s0)
 654:	0007a783          	lw	a5,0(a5)
 658:	00179793          	sll	a5,a5,0x1
 65c:	00178793          	add	a5,a5,1
 660:	00000613          	li	a2,0
 664:	00078593          	mv	a1,a5
 668:	00070513          	mv	a0,a4
 66c:	c25ff0ef          	jal	290 <change_bit32>
 670:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 674:	02078713          	add	a4,a5,32
 678:	fec42783          	lw	a5,-20(s0)
 67c:	0007a783          	lw	a5,0(a5)
 680:	00179793          	sll	a5,a5,0x1
 684:	00000613          	li	a2,0
 688:	00078593          	mv	a1,a5
 68c:	00070513          	mv	a0,a4
 690:	c01ff0ef          	jal	290 <change_bit32>
 694:	0f40006f          	j	788 <_stack_ptr+0x208>
 698:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 69c:	02078713          	add	a4,a5,32
 6a0:	fec42783          	lw	a5,-20(s0)
 6a4:	0007a783          	lw	a5,0(a5)
 6a8:	00179793          	sll	a5,a5,0x1
 6ac:	00178793          	add	a5,a5,1
 6b0:	00000613          	li	a2,0
 6b4:	00078593          	mv	a1,a5
 6b8:	00070513          	mv	a0,a4
 6bc:	bd5ff0ef          	jal	290 <change_bit32>
 6c0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 6c4:	02078713          	add	a4,a5,32
 6c8:	fec42783          	lw	a5,-20(s0)
 6cc:	0007a783          	lw	a5,0(a5)
 6d0:	00179793          	sll	a5,a5,0x1
 6d4:	00100613          	li	a2,1
 6d8:	00078593          	mv	a1,a5
 6dc:	00070513          	mv	a0,a4
 6e0:	bb1ff0ef          	jal	290 <change_bit32>
 6e4:	0a40006f          	j	788 <_stack_ptr+0x208>
 6e8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 6ec:	02078713          	add	a4,a5,32
 6f0:	fec42783          	lw	a5,-20(s0)
 6f4:	0007a783          	lw	a5,0(a5)
 6f8:	00179793          	sll	a5,a5,0x1
 6fc:	00178793          	add	a5,a5,1
 700:	00100613          	li	a2,1
 704:	00078593          	mv	a1,a5
 708:	00070513          	mv	a0,a4
 70c:	b85ff0ef          	jal	290 <change_bit32>
 710:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 714:	02078713          	add	a4,a5,32
 718:	fec42783          	lw	a5,-20(s0)
 71c:	0007a783          	lw	a5,0(a5)
 720:	00179793          	sll	a5,a5,0x1
 724:	00000613          	li	a2,0
 728:	00078593          	mv	a1,a5
 72c:	00070513          	mv	a0,a4
 730:	b61ff0ef          	jal	290 <change_bit32>
 734:	0540006f          	j	788 <_stack_ptr+0x208>
 738:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 73c:	02078713          	add	a4,a5,32
 740:	fec42783          	lw	a5,-20(s0)
 744:	0007a783          	lw	a5,0(a5)
 748:	00179793          	sll	a5,a5,0x1
 74c:	00178793          	add	a5,a5,1
 750:	00100613          	li	a2,1
 754:	00078593          	mv	a1,a5
 758:	00070513          	mv	a0,a4
 75c:	b35ff0ef          	jal	290 <change_bit32>
 760:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 764:	02078713          	add	a4,a5,32
 768:	fec42783          	lw	a5,-20(s0)
 76c:	0007a783          	lw	a5,0(a5)
 770:	00179793          	sll	a5,a5,0x1
 774:	00100613          	li	a2,1
 778:	00078593          	mv	a1,a5
 77c:	00070513          	mv	a0,a4
 780:	b11ff0ef          	jal	290 <change_bit32>
 784:	00000013          	nop
 788:	00000013          	nop
 78c:	01c12083          	lw	ra,28(sp)
 790:	01812403          	lw	s0,24(sp)
 794:	02010113          	add	sp,sp,32
 798:	00008067          	ret

0000079c <hal_gpio_reset_pin>:
 79c:	fc010113          	add	sp,sp,-64
 7a0:	02112e23          	sw	ra,60(sp)
 7a4:	02812c23          	sw	s0,56(sp)
 7a8:	04010413          	add	s0,sp,64
 7ac:	fca42623          	sw	a0,-52(s0)
 7b0:	fc042a23          	sw	zero,-44(s0)
 7b4:	fc042c23          	sw	zero,-40(s0)
 7b8:	fc042e23          	sw	zero,-36(s0)
 7bc:	fe042023          	sw	zero,-32(s0)
 7c0:	fe042223          	sw	zero,-28(s0)
 7c4:	fe042423          	sw	zero,-24(s0)
 7c8:	fe042623          	sw	zero,-20(s0)
 7cc:	fcc42783          	lw	a5,-52(s0)
 7d0:	fcf42a23          	sw	a5,-44(s0)
 7d4:	fd440793          	add	a5,s0,-44
 7d8:	00078513          	mv	a0,a5
 7dc:	b4dff0ef          	jal	328 <hal_gpio_init_pin>
 7e0:	00000013          	nop
 7e4:	03c12083          	lw	ra,60(sp)
 7e8:	03812403          	lw	s0,56(sp)
 7ec:	04010113          	add	sp,sp,64
 7f0:	00008067          	ret

000007f4 <hal_gpio_reset_controller>:
 7f4:	ff010113          	add	sp,sp,-16
 7f8:	00812623          	sw	s0,12(sp)
 7fc:	01010413          	add	s0,sp,16
 800:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 804:	0007a023          	sw	zero,0(a5)
 808:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 80c:	0007a223          	sw	zero,4(a5)
 810:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 814:	0007a623          	sw	zero,12(a5)
 818:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 81c:	0007a823          	sw	zero,16(a5)
 820:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 824:	0007aa23          	sw	zero,20(a5)
 828:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 82c:	0007ac23          	sw	zero,24(a5)
 830:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 834:	0007ae23          	sw	zero,28(a5)
 838:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 83c:	0207a023          	sw	zero,32(a5)
 840:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 844:	0207a423          	sw	zero,40(a5)
 848:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 84c:	0207a623          	sw	zero,44(a5)
 850:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 854:	0207a823          	sw	zero,48(a5)
 858:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 85c:	0207aa23          	sw	zero,52(a5)
 860:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 864:	0207ac23          	sw	zero,56(a5)
 868:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 86c:	0207ae23          	sw	zero,60(a5)
 870:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 874:	0407a223          	sw	zero,68(a5)
 878:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 87c:	0407a423          	sw	zero,72(a5)
 880:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 884:	0407a623          	sw	zero,76(a5)
 888:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 88c:	0407a823          	sw	zero,80(a5)
 890:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 894:	0407aa23          	sw	zero,84(a5)
 898:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 89c:	0407ac23          	sw	zero,88(a5)
 8a0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8a4:	0607a023          	sw	zero,96(a5)
 8a8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8ac:	0607a223          	sw	zero,100(a5)
 8b0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8b4:	0607a423          	sw	zero,104(a5)
 8b8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8bc:	0607a623          	sw	zero,108(a5)
 8c0:	00000013          	nop
 8c4:	00c12403          	lw	s0,12(sp)
 8c8:	01010113          	add	sp,sp,16
 8cc:	00008067          	ret

000008d0 <hal_gpio_output_set>:
 8d0:	fe010113          	add	sp,sp,-32
 8d4:	00812e23          	sw	s0,28(sp)
 8d8:	02010413          	add	s0,sp,32
 8dc:	fea42623          	sw	a0,-20(s0)
 8e0:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 8e4:	fec42703          	lw	a4,-20(s0)
 8e8:	00e7a623          	sw	a4,12(a5)
 8ec:	00000013          	nop
 8f0:	01c12403          	lw	s0,28(sp)
 8f4:	02010113          	add	sp,sp,32
 8f8:	00008067          	ret

000008fc <hal_gpio_read_output_pins>:
 8fc:	fe010113          	add	sp,sp,-32
 900:	00812e23          	sw	s0,28(sp)
 904:	02010413          	add	s0,sp,32
 908:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 90c:	00c7a783          	lw	a5,12(a5)
 910:	fef42623          	sw	a5,-20(s0)
 914:	fec42783          	lw	a5,-20(s0)
 918:	00078513          	mv	a0,a5
 91c:	01c12403          	lw	s0,28(sp)
 920:	02010113          	add	sp,sp,32
 924:	00008067          	ret

00000928 <hal_gpio_read_output_pin>:
 928:	fd010113          	add	sp,sp,-48
 92c:	02112623          	sw	ra,44(sp)
 930:	02812423          	sw	s0,40(sp)
 934:	03010413          	add	s0,sp,48
 938:	fca42e23          	sw	a0,-36(s0)
 93c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 940:	00c78793          	add	a5,a5,12
 944:	fdc42583          	lw	a1,-36(s0)
 948:	00078513          	mv	a0,a5
 94c:	901ff0ef          	jal	24c <get_bit_status>
 950:	fea42623          	sw	a0,-20(s0)
 954:	fec42783          	lw	a5,-20(s0)
 958:	00f037b3          	snez	a5,a5
 95c:	0ff7f793          	zext.b	a5,a5
 960:	00078513          	mv	a0,a5
 964:	02c12083          	lw	ra,44(sp)
 968:	02812403          	lw	s0,40(sp)
 96c:	03010113          	add	sp,sp,48
 970:	00008067          	ret

00000974 <hal_gpio_set_pin>:
 974:	fe010113          	add	sp,sp,-32
 978:	00812e23          	sw	s0,28(sp)
 97c:	02010413          	add	s0,sp,32
 980:	fea42623          	sw	a0,-20(s0)
 984:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 988:	fec42703          	lw	a4,-20(s0)
 98c:	00100693          	li	a3,1
 990:	00e69733          	sll	a4,a3,a4
 994:	00e7a823          	sw	a4,16(a5)
 998:	00000013          	nop
 99c:	01c12403          	lw	s0,28(sp)
 9a0:	02010113          	add	sp,sp,32
 9a4:	00008067          	ret

000009a8 <hal_gpio_clear_pin>:
 9a8:	fe010113          	add	sp,sp,-32
 9ac:	00812e23          	sw	s0,28(sp)
 9b0:	02010413          	add	s0,sp,32
 9b4:	fea42623          	sw	a0,-20(s0)
 9b8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 9bc:	fec42703          	lw	a4,-20(s0)
 9c0:	00100693          	li	a3,1
 9c4:	00e69733          	sll	a4,a3,a4
 9c8:	00e7aa23          	sw	a4,20(a5)
 9cc:	00000013          	nop
 9d0:	01c12403          	lw	s0,28(sp)
 9d4:	02010113          	add	sp,sp,32
 9d8:	00008067          	ret

000009dc <hal_gpio_read_input_pins>:
 9dc:	fe010113          	add	sp,sp,-32
 9e0:	00812e23          	sw	s0,28(sp)
 9e4:	02010413          	add	s0,sp,32
 9e8:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 9ec:	0087a783          	lw	a5,8(a5)
 9f0:	fef42623          	sw	a5,-20(s0)
 9f4:	fec42783          	lw	a5,-20(s0)
 9f8:	00078513          	mv	a0,a5
 9fc:	01c12403          	lw	s0,28(sp)
 a00:	02010113          	add	sp,sp,32
 a04:	00008067          	ret

00000a08 <hal_gpio_read_input_pin>:
 a08:	fd010113          	add	sp,sp,-48
 a0c:	02112623          	sw	ra,44(sp)
 a10:	02812423          	sw	s0,40(sp)
 a14:	03010413          	add	s0,sp,48
 a18:	fca42e23          	sw	a0,-36(s0)
 a1c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 a20:	00878793          	add	a5,a5,8
 a24:	fdc42583          	lw	a1,-36(s0)
 a28:	00078513          	mv	a0,a5
 a2c:	821ff0ef          	jal	24c <get_bit_status>
 a30:	fea42623          	sw	a0,-20(s0)
 a34:	fec42783          	lw	a5,-20(s0)
 a38:	00f037b3          	snez	a5,a5
 a3c:	0ff7f793          	zext.b	a5,a5
 a40:	00078513          	mv	a0,a5
 a44:	02c12083          	lw	ra,44(sp)
 a48:	02812403          	lw	s0,40(sp)
 a4c:	03010113          	add	sp,sp,48
 a50:	00008067          	ret

00000a54 <hal_gpio_write_pin>:
 a54:	fe010113          	add	sp,sp,-32
 a58:	00112e23          	sw	ra,28(sp)
 a5c:	00812c23          	sw	s0,24(sp)
 a60:	02010413          	add	s0,sp,32
 a64:	fea42623          	sw	a0,-20(s0)
 a68:	feb42423          	sw	a1,-24(s0)
 a6c:	fe842783          	lw	a5,-24(s0)
 a70:	00079863          	bnez	a5,a80 <hal_gpio_write_pin+0x2c>
 a74:	fec42503          	lw	a0,-20(s0)
 a78:	f31ff0ef          	jal	9a8 <hal_gpio_clear_pin>
 a7c:	0180006f          	j	a94 <hal_gpio_write_pin+0x40>
 a80:	fe842703          	lw	a4,-24(s0)
 a84:	00100793          	li	a5,1
 a88:	00f71663          	bne	a4,a5,a94 <hal_gpio_write_pin+0x40>
 a8c:	fec42503          	lw	a0,-20(s0)
 a90:	ee5ff0ef          	jal	974 <hal_gpio_set_pin>
 a94:	00000013          	nop
 a98:	01c12083          	lw	ra,28(sp)
 a9c:	01812403          	lw	s0,24(sp)
 aa0:	02010113          	add	sp,sp,32
 aa4:	00008067          	ret

00000aa8 <hal_gpio_toggle_pin>:
 aa8:	fe010113          	add	sp,sp,-32
 aac:	00112e23          	sw	ra,28(sp)
 ab0:	00812c23          	sw	s0,24(sp)
 ab4:	02010413          	add	s0,sp,32
 ab8:	fea42623          	sw	a0,-20(s0)
 abc:	fec42503          	lw	a0,-20(s0)
 ac0:	e69ff0ef          	jal	928 <hal_gpio_read_output_pin>
 ac4:	00050713          	mv	a4,a0
 ac8:	00100793          	li	a5,1
 acc:	00f71a63          	bne	a4,a5,ae0 <hal_gpio_toggle_pin+0x38>
 ad0:	00000593          	li	a1,0
 ad4:	fec42503          	lw	a0,-20(s0)
 ad8:	f7dff0ef          	jal	a54 <hal_gpio_write_pin>
 adc:	0100006f          	j	aec <hal_gpio_toggle_pin+0x44>
 ae0:	00100593          	li	a1,1
 ae4:	fec42503          	lw	a0,-20(s0)
 ae8:	f6dff0ef          	jal	a54 <hal_gpio_write_pin>
 aec:	00000013          	nop
 af0:	01c12083          	lw	ra,28(sp)
 af4:	01812403          	lw	s0,24(sp)
 af8:	02010113          	add	sp,sp,32
 afc:	00008067          	ret

00000b00 <read_interruption_status>:
 b00:	fe010113          	add	sp,sp,-32
 b04:	00812e23          	sw	s0,28(sp)
 b08:	02010413          	add	s0,sp,32
 b0c:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 b10:	0247a783          	lw	a5,36(a5)
 b14:	fef42623          	sw	a5,-20(s0)
 b18:	fec42783          	lw	a5,-20(s0)
 b1c:	00078513          	mv	a0,a5
 b20:	01c12403          	lw	s0,28(sp)
 b24:	02010113          	add	sp,sp,32
 b28:	00008067          	ret

00000b2c <read_interruption_status_pin>:
 b2c:	fd010113          	add	sp,sp,-48
 b30:	02112623          	sw	ra,44(sp)
 b34:	02812423          	sw	s0,40(sp)
 b38:	03010413          	add	s0,sp,48
 b3c:	fca42e23          	sw	a0,-36(s0)
 b40:	03802783          	lw	a5,56(zero) # 38 <gpio_ptr>
 b44:	02478793          	add	a5,a5,36
 b48:	fdc42583          	lw	a1,-36(s0)
 b4c:	00078513          	mv	a0,a5
 b50:	efcff0ef          	jal	24c <get_bit_status>
 b54:	fea42623          	sw	a0,-20(s0)
 b58:	fdc42783          	lw	a5,-36(s0)
 b5c:	fec42703          	lw	a4,-20(s0)
 b60:	00f757b3          	srl	a5,a4,a5
 b64:	fef42623          	sw	a5,-20(s0)
 b68:	fec42783          	lw	a5,-20(s0)
 b6c:	00078513          	mv	a0,a5
 b70:	02c12083          	lw	ra,44(sp)
 b74:	02812403          	lw	s0,40(sp)
 b78:	03010113          	add	sp,sp,48
 b7c:	00008067          	ret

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
  1e:	32727363          	bgeu	tp,t2,344 <hal_gpio_init_pin+0x1c>
  22:	3070                	.insn	2, 0x3070
  24:	0800                	.insn	2, 0x0800
  26:	0a01                	.insn	2, 0x0a01
  28:	Address 0x28 is out of bounds.

