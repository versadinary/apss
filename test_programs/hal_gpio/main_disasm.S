
main.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00001197          	auipc	gp,0x1
   4:	80018193          	add	gp,gp,-2048 # 800 <_gbl_ptr>
   8:	58000113          	li	sp,1408
   c:	02400293          	li	t0,36
  10:	02400313          	li	t1,36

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
  48:	1a4000ef          	jal	1ec <main>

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
 12c:	00000013          	nop
 130:	00c12403          	lw	s0,12(sp)
 134:	01010113          	add	sp,sp,16
 138:	00008067          	ret

0000013c <gpio_init_pin5>:
 13c:	fd010113          	add	sp,sp,-48
 140:	02112623          	sw	ra,44(sp)
 144:	02812423          	sw	s0,40(sp)
 148:	03010413          	add	s0,sp,48
 14c:	fc042a23          	sw	zero,-44(s0)
 150:	fc042c23          	sw	zero,-40(s0)
 154:	fc042e23          	sw	zero,-36(s0)
 158:	fe042023          	sw	zero,-32(s0)
 15c:	fe042223          	sw	zero,-28(s0)
 160:	fe042423          	sw	zero,-24(s0)
 164:	fe042623          	sw	zero,-20(s0)
 168:	00500793          	li	a5,5
 16c:	fcf42a23          	sw	a5,-44(s0)
 170:	00100793          	li	a5,1
 174:	fcf42c23          	sw	a5,-40(s0)
 178:	fc042e23          	sw	zero,-36(s0)
 17c:	00100793          	li	a5,1
 180:	fef42423          	sw	a5,-24(s0)
 184:	00100793          	li	a5,1
 188:	fef42623          	sw	a5,-20(s0)
 18c:	fd440793          	add	a5,s0,-44
 190:	00078513          	mv	a0,a5
 194:	15c000ef          	jal	2f0 <HAL_GPIO_init_pin>
 198:	00000013          	nop
 19c:	02c12083          	lw	ra,44(sp)
 1a0:	02812403          	lw	s0,40(sp)
 1a4:	03010113          	add	sp,sp,48
 1a8:	00008067          	ret

000001ac <delay>:
 1ac:	fe010113          	add	sp,sp,-32
 1b0:	00812e23          	sw	s0,28(sp)
 1b4:	02010413          	add	s0,sp,32
 1b8:	fe042623          	sw	zero,-20(s0)
 1bc:	0100006f          	j	1cc <delay+0x20>
 1c0:	fec42783          	lw	a5,-20(s0)
 1c4:	00178793          	add	a5,a5,1
 1c8:	fef42623          	sw	a5,-20(s0)
 1cc:	fec42703          	lw	a4,-20(s0)
 1d0:	1f300793          	li	a5,499
 1d4:	fee7d6e3          	bge	a5,a4,1c0 <delay+0x14>
 1d8:	00000013          	nop
 1dc:	00000013          	nop
 1e0:	01c12403          	lw	s0,28(sp)
 1e4:	02010113          	add	sp,sp,32
 1e8:	00008067          	ret

000001ec <main>:
 1ec:	ff010113          	add	sp,sp,-16
 1f0:	00112623          	sw	ra,12(sp)
 1f4:	00812423          	sw	s0,8(sp)
 1f8:	01010413          	add	s0,sp,16
 1fc:	f41ff0ef          	jal	13c <gpio_init_pin5>
 200:	00000013          	nop
 204:	00c12083          	lw	ra,12(sp)
 208:	00812403          	lw	s0,8(sp)
 20c:	01010113          	add	sp,sp,16
 210:	00008067          	ret

00000214 <get_bit_status>:
 214:	fd010113          	add	sp,sp,-48
 218:	02812623          	sw	s0,44(sp)
 21c:	03010413          	add	s0,sp,48
 220:	fca42e23          	sw	a0,-36(s0)
 224:	fcb42c23          	sw	a1,-40(s0)
 228:	fdc42783          	lw	a5,-36(s0)
 22c:	0007a703          	lw	a4,0(a5)
 230:	fd842783          	lw	a5,-40(s0)
 234:	00100693          	li	a3,1
 238:	00f697b3          	sll	a5,a3,a5
 23c:	00f777b3          	and	a5,a4,a5
 240:	fef42623          	sw	a5,-20(s0)
 244:	fec42783          	lw	a5,-20(s0)
 248:	00078513          	mv	a0,a5
 24c:	02c12403          	lw	s0,44(sp)
 250:	03010113          	add	sp,sp,48
 254:	00008067          	ret

00000258 <change_bit32>:
 258:	fd010113          	add	sp,sp,-48
 25c:	02112623          	sw	ra,44(sp)
 260:	02812423          	sw	s0,40(sp)
 264:	03010413          	add	s0,sp,48
 268:	fca42e23          	sw	a0,-36(s0)
 26c:	fcb42c23          	sw	a1,-40(s0)
 270:	00060793          	mv	a5,a2
 274:	fcf40ba3          	sb	a5,-41(s0)
 278:	fd744783          	lbu	a5,-41(s0)
 27c:	02078463          	beqz	a5,2a4 <_stack_size+0x24>
 280:	fdc42783          	lw	a5,-36(s0)
 284:	0007a703          	lw	a4,0(a5)
 288:	fd842783          	lw	a5,-40(s0)
 28c:	00100693          	li	a3,1
 290:	00f697b3          	sll	a5,a3,a5
 294:	00f76733          	or	a4,a4,a5
 298:	fdc42783          	lw	a5,-36(s0)
 29c:	00e7a023          	sw	a4,0(a5)
 2a0:	03c0006f          	j	2dc <_stack_size+0x5c>
 2a4:	fd842583          	lw	a1,-40(s0)
 2a8:	fdc42503          	lw	a0,-36(s0)
 2ac:	f69ff0ef          	jal	214 <get_bit_status>
 2b0:	fea42623          	sw	a0,-20(s0)
 2b4:	fec42783          	lw	a5,-20(s0)
 2b8:	02078263          	beqz	a5,2dc <_stack_size+0x5c>
 2bc:	fdc42783          	lw	a5,-36(s0)
 2c0:	0007a703          	lw	a4,0(a5)
 2c4:	fd842783          	lw	a5,-40(s0)
 2c8:	00100693          	li	a3,1
 2cc:	00f697b3          	sll	a5,a3,a5
 2d0:	00f74733          	xor	a4,a4,a5
 2d4:	fdc42783          	lw	a5,-36(s0)
 2d8:	00e7a023          	sw	a4,0(a5)
 2dc:	00000013          	nop
 2e0:	02c12083          	lw	ra,44(sp)
 2e4:	02812403          	lw	s0,40(sp)
 2e8:	03010113          	add	sp,sp,48
 2ec:	00008067          	ret

000002f0 <HAL_GPIO_init_pin>:
 2f0:	fe010113          	add	sp,sp,-32
 2f4:	00112e23          	sw	ra,28(sp)
 2f8:	00812c23          	sw	s0,24(sp)
 2fc:	02010413          	add	s0,sp,32
 300:	fea42623          	sw	a0,-20(s0)
 304:	fec42783          	lw	a5,-20(s0)
 308:	0047a703          	lw	a4,4(a5)
 30c:	00100793          	li	a5,1
 310:	02f71463          	bne	a4,a5,338 <HAL_GPIO_init_pin+0x48>
 314:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 318:	00078713          	mv	a4,a5
 31c:	fec42783          	lw	a5,-20(s0)
 320:	0007a783          	lw	a5,0(a5)
 324:	00100613          	li	a2,1
 328:	00078593          	mv	a1,a5
 32c:	00070513          	mv	a0,a4
 330:	f29ff0ef          	jal	258 <change_bit32>
 334:	0300006f          	j	364 <HAL_GPIO_init_pin+0x74>
 338:	fec42783          	lw	a5,-20(s0)
 33c:	0047a783          	lw	a5,4(a5)
 340:	02079263          	bnez	a5,364 <HAL_GPIO_init_pin+0x74>
 344:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 348:	00078713          	mv	a4,a5
 34c:	fec42783          	lw	a5,-20(s0)
 350:	0007a783          	lw	a5,0(a5)
 354:	00000613          	li	a2,0
 358:	00078593          	mv	a1,a5
 35c:	00070513          	mv	a0,a4
 360:	ef9ff0ef          	jal	258 <change_bit32>
 364:	fec42783          	lw	a5,-20(s0)
 368:	0087a783          	lw	a5,8(a5)
 36c:	02079463          	bnez	a5,394 <HAL_GPIO_init_pin+0xa4>
 370:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 374:	00478713          	add	a4,a5,4
 378:	fec42783          	lw	a5,-20(s0)
 37c:	0007a783          	lw	a5,0(a5)
 380:	00100613          	li	a2,1
 384:	00078593          	mv	a1,a5
 388:	00070513          	mv	a0,a4
 38c:	ecdff0ef          	jal	258 <change_bit32>
 390:	0340006f          	j	3c4 <HAL_GPIO_init_pin+0xd4>
 394:	fec42783          	lw	a5,-20(s0)
 398:	0087a703          	lw	a4,8(a5)
 39c:	00100793          	li	a5,1
 3a0:	02f71263          	bne	a4,a5,3c4 <HAL_GPIO_init_pin+0xd4>
 3a4:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 3a8:	00478713          	add	a4,a5,4
 3ac:	fec42783          	lw	a5,-20(s0)
 3b0:	0007a783          	lw	a5,0(a5)
 3b4:	00000613          	li	a2,0
 3b8:	00078593          	mv	a1,a5
 3bc:	00070513          	mv	a0,a4
 3c0:	e99ff0ef          	jal	258 <change_bit32>
 3c4:	fec42783          	lw	a5,-20(s0)
 3c8:	0147a703          	lw	a4,20(a5)
 3cc:	00100793          	li	a5,1
 3d0:	02f71463          	bne	a4,a5,3f8 <HAL_GPIO_init_pin+0x108>
 3d4:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 3d8:	01878713          	add	a4,a5,24
 3dc:	fec42783          	lw	a5,-20(s0)
 3e0:	0007a783          	lw	a5,0(a5)
 3e4:	00100613          	li	a2,1
 3e8:	00078593          	mv	a1,a5
 3ec:	00070513          	mv	a0,a4
 3f0:	e69ff0ef          	jal	258 <change_bit32>
 3f4:	0300006f          	j	424 <HAL_GPIO_init_pin+0x134>
 3f8:	fec42783          	lw	a5,-20(s0)
 3fc:	0147a783          	lw	a5,20(a5)
 400:	02079263          	bnez	a5,424 <HAL_GPIO_init_pin+0x134>
 404:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 408:	01878713          	add	a4,a5,24
 40c:	fec42783          	lw	a5,-20(s0)
 410:	0007a783          	lw	a5,0(a5)
 414:	00000613          	li	a2,0
 418:	00078593          	mv	a1,a5
 41c:	00070513          	mv	a0,a4
 420:	e39ff0ef          	jal	258 <change_bit32>
 424:	fec42783          	lw	a5,-20(s0)
 428:	0147a783          	lw	a5,20(a5)
 42c:	32078263          	beqz	a5,750 <_stack_ptr+0x1d0>
 430:	fec42783          	lw	a5,-20(s0)
 434:	0007a703          	lw	a4,0(a5)
 438:	00f00793          	li	a5,15
 43c:	16e7ee63          	bltu	a5,a4,5b8 <_stack_ptr+0x38>
 440:	fec42783          	lw	a5,-20(s0)
 444:	0187a783          	lw	a5,24(a5)
 448:	00300713          	li	a4,3
 44c:	10e78e63          	beq	a5,a4,568 <HAL_GPIO_init_pin+0x278>
 450:	00300713          	li	a4,3
 454:	2ef76e63          	bltu	a4,a5,750 <_stack_ptr+0x1d0>
 458:	00200713          	li	a4,2
 45c:	0ae78e63          	beq	a5,a4,518 <HAL_GPIO_init_pin+0x228>
 460:	00200713          	li	a4,2
 464:	2ef76663          	bltu	a4,a5,750 <_stack_ptr+0x1d0>
 468:	00078863          	beqz	a5,478 <HAL_GPIO_init_pin+0x188>
 46c:	00100713          	li	a4,1
 470:	04e78c63          	beq	a5,a4,4c8 <HAL_GPIO_init_pin+0x1d8>
 474:	2dc0006f          	j	750 <_stack_ptr+0x1d0>
 478:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 47c:	01c78713          	add	a4,a5,28
 480:	fec42783          	lw	a5,-20(s0)
 484:	0007a783          	lw	a5,0(a5)
 488:	00179793          	sll	a5,a5,0x1
 48c:	00178793          	add	a5,a5,1
 490:	00000613          	li	a2,0
 494:	00078593          	mv	a1,a5
 498:	00070513          	mv	a0,a4
 49c:	dbdff0ef          	jal	258 <change_bit32>
 4a0:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 4a4:	01c78713          	add	a4,a5,28
 4a8:	fec42783          	lw	a5,-20(s0)
 4ac:	0007a783          	lw	a5,0(a5)
 4b0:	00179793          	sll	a5,a5,0x1
 4b4:	00000613          	li	a2,0
 4b8:	00078593          	mv	a1,a5
 4bc:	00070513          	mv	a0,a4
 4c0:	d99ff0ef          	jal	258 <change_bit32>
 4c4:	28c0006f          	j	750 <_stack_ptr+0x1d0>
 4c8:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 4cc:	01c78713          	add	a4,a5,28
 4d0:	fec42783          	lw	a5,-20(s0)
 4d4:	0007a783          	lw	a5,0(a5)
 4d8:	00179793          	sll	a5,a5,0x1
 4dc:	00178793          	add	a5,a5,1
 4e0:	00000613          	li	a2,0
 4e4:	00078593          	mv	a1,a5
 4e8:	00070513          	mv	a0,a4
 4ec:	d6dff0ef          	jal	258 <change_bit32>
 4f0:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 4f4:	01c78713          	add	a4,a5,28
 4f8:	fec42783          	lw	a5,-20(s0)
 4fc:	0007a783          	lw	a5,0(a5)
 500:	00179793          	sll	a5,a5,0x1
 504:	00100613          	li	a2,1
 508:	00078593          	mv	a1,a5
 50c:	00070513          	mv	a0,a4
 510:	d49ff0ef          	jal	258 <change_bit32>
 514:	23c0006f          	j	750 <_stack_ptr+0x1d0>
 518:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 51c:	01c78713          	add	a4,a5,28
 520:	fec42783          	lw	a5,-20(s0)
 524:	0007a783          	lw	a5,0(a5)
 528:	00179793          	sll	a5,a5,0x1
 52c:	00178793          	add	a5,a5,1
 530:	00100613          	li	a2,1
 534:	00078593          	mv	a1,a5
 538:	00070513          	mv	a0,a4
 53c:	d1dff0ef          	jal	258 <change_bit32>
 540:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 544:	01c78713          	add	a4,a5,28
 548:	fec42783          	lw	a5,-20(s0)
 54c:	0007a783          	lw	a5,0(a5)
 550:	00179793          	sll	a5,a5,0x1
 554:	00000613          	li	a2,0
 558:	00078593          	mv	a1,a5
 55c:	00070513          	mv	a0,a4
 560:	cf9ff0ef          	jal	258 <change_bit32>
 564:	1ec0006f          	j	750 <_stack_ptr+0x1d0>
 568:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 56c:	01c78713          	add	a4,a5,28
 570:	fec42783          	lw	a5,-20(s0)
 574:	0007a783          	lw	a5,0(a5)
 578:	00179793          	sll	a5,a5,0x1
 57c:	00178793          	add	a5,a5,1
 580:	00100613          	li	a2,1
 584:	00078593          	mv	a1,a5
 588:	00070513          	mv	a0,a4
 58c:	ccdff0ef          	jal	258 <change_bit32>
 590:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 594:	01c78713          	add	a4,a5,28
 598:	fec42783          	lw	a5,-20(s0)
 59c:	0007a783          	lw	a5,0(a5)
 5a0:	00179793          	sll	a5,a5,0x1
 5a4:	00100613          	li	a2,1
 5a8:	00078593          	mv	a1,a5
 5ac:	00070513          	mv	a0,a4
 5b0:	ca9ff0ef          	jal	258 <change_bit32>
 5b4:	19c0006f          	j	750 <_stack_ptr+0x1d0>
 5b8:	fec42783          	lw	a5,-20(s0)
 5bc:	0007a703          	lw	a4,0(a5)
 5c0:	00f00793          	li	a5,15
 5c4:	18e7f663          	bgeu	a5,a4,750 <_stack_ptr+0x1d0>
 5c8:	fec42783          	lw	a5,-20(s0)
 5cc:	0007a703          	lw	a4,0(a5)
 5d0:	01f00793          	li	a5,31
 5d4:	16e7ee63          	bltu	a5,a4,750 <_stack_ptr+0x1d0>
 5d8:	fec42783          	lw	a5,-20(s0)
 5dc:	0187a783          	lw	a5,24(a5)
 5e0:	00300713          	li	a4,3
 5e4:	10e78e63          	beq	a5,a4,700 <_stack_ptr+0x180>
 5e8:	00300713          	li	a4,3
 5ec:	16f76263          	bltu	a4,a5,750 <_stack_ptr+0x1d0>
 5f0:	00200713          	li	a4,2
 5f4:	0ae78e63          	beq	a5,a4,6b0 <_stack_ptr+0x130>
 5f8:	00200713          	li	a4,2
 5fc:	14f76a63          	bltu	a4,a5,750 <_stack_ptr+0x1d0>
 600:	00078863          	beqz	a5,610 <_stack_ptr+0x90>
 604:	00100713          	li	a4,1
 608:	04e78c63          	beq	a5,a4,660 <_stack_ptr+0xe0>
 60c:	1440006f          	j	750 <_stack_ptr+0x1d0>
 610:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 614:	02078713          	add	a4,a5,32
 618:	fec42783          	lw	a5,-20(s0)
 61c:	0007a783          	lw	a5,0(a5)
 620:	00179793          	sll	a5,a5,0x1
 624:	00178793          	add	a5,a5,1
 628:	00000613          	li	a2,0
 62c:	00078593          	mv	a1,a5
 630:	00070513          	mv	a0,a4
 634:	c25ff0ef          	jal	258 <change_bit32>
 638:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 63c:	02078713          	add	a4,a5,32
 640:	fec42783          	lw	a5,-20(s0)
 644:	0007a783          	lw	a5,0(a5)
 648:	00179793          	sll	a5,a5,0x1
 64c:	00000613          	li	a2,0
 650:	00078593          	mv	a1,a5
 654:	00070513          	mv	a0,a4
 658:	c01ff0ef          	jal	258 <change_bit32>
 65c:	0f40006f          	j	750 <_stack_ptr+0x1d0>
 660:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 664:	02078713          	add	a4,a5,32
 668:	fec42783          	lw	a5,-20(s0)
 66c:	0007a783          	lw	a5,0(a5)
 670:	00179793          	sll	a5,a5,0x1
 674:	00178793          	add	a5,a5,1
 678:	00000613          	li	a2,0
 67c:	00078593          	mv	a1,a5
 680:	00070513          	mv	a0,a4
 684:	bd5ff0ef          	jal	258 <change_bit32>
 688:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 68c:	02078713          	add	a4,a5,32
 690:	fec42783          	lw	a5,-20(s0)
 694:	0007a783          	lw	a5,0(a5)
 698:	00179793          	sll	a5,a5,0x1
 69c:	00100613          	li	a2,1
 6a0:	00078593          	mv	a1,a5
 6a4:	00070513          	mv	a0,a4
 6a8:	bb1ff0ef          	jal	258 <change_bit32>
 6ac:	0a40006f          	j	750 <_stack_ptr+0x1d0>
 6b0:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 6b4:	02078713          	add	a4,a5,32
 6b8:	fec42783          	lw	a5,-20(s0)
 6bc:	0007a783          	lw	a5,0(a5)
 6c0:	00179793          	sll	a5,a5,0x1
 6c4:	00178793          	add	a5,a5,1
 6c8:	00100613          	li	a2,1
 6cc:	00078593          	mv	a1,a5
 6d0:	00070513          	mv	a0,a4
 6d4:	b85ff0ef          	jal	258 <change_bit32>
 6d8:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 6dc:	02078713          	add	a4,a5,32
 6e0:	fec42783          	lw	a5,-20(s0)
 6e4:	0007a783          	lw	a5,0(a5)
 6e8:	00179793          	sll	a5,a5,0x1
 6ec:	00000613          	li	a2,0
 6f0:	00078593          	mv	a1,a5
 6f4:	00070513          	mv	a0,a4
 6f8:	b61ff0ef          	jal	258 <change_bit32>
 6fc:	0540006f          	j	750 <_stack_ptr+0x1d0>
 700:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 704:	02078713          	add	a4,a5,32
 708:	fec42783          	lw	a5,-20(s0)
 70c:	0007a783          	lw	a5,0(a5)
 710:	00179793          	sll	a5,a5,0x1
 714:	00178793          	add	a5,a5,1
 718:	00100613          	li	a2,1
 71c:	00078593          	mv	a1,a5
 720:	00070513          	mv	a0,a4
 724:	b35ff0ef          	jal	258 <change_bit32>
 728:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 72c:	02078713          	add	a4,a5,32
 730:	fec42783          	lw	a5,-20(s0)
 734:	0007a783          	lw	a5,0(a5)
 738:	00179793          	sll	a5,a5,0x1
 73c:	00100613          	li	a2,1
 740:	00078593          	mv	a1,a5
 744:	00070513          	mv	a0,a4
 748:	b11ff0ef          	jal	258 <change_bit32>
 74c:	00000013          	nop
 750:	00000013          	nop
 754:	01c12083          	lw	ra,28(sp)
 758:	01812403          	lw	s0,24(sp)
 75c:	02010113          	add	sp,sp,32
 760:	00008067          	ret

Disassembly of section .data:

00000000 <sw_ptr>:
   0:	0000                	.insn	2, 0x
   2:	0100                	.insn	2, 0x0100

00000004 <led_ptr>:
   4:	0000                	.insn	2, 0x
   6:	0200                	.insn	2, 0x0200

00000008 <ps2_ptr>:
   8:	0000                	.insn	2, 0x
   a:	0300                	.insn	2, 0x0300

0000000c <hex_ptr>:
   c:	0000                	.insn	2, 0x
   e:	0400                	.insn	2, 0x0400

00000010 <rx_ptr>:
  10:	0000                	.insn	2, 0x
  12:	0500                	.insn	2, 0x0500

00000014 <tx_ptr>:
  14:	0000                	.insn	2, 0x
  16:	0600                	.insn	2, 0x0600

00000018 <timer_ptr>:
  18:	0000                	.insn	2, 0x
  1a:	0800                	.insn	2, 0x0800

0000001c <gpio_ptr>:
  1c:	0000                	.insn	2, 0x
  1e:	0900                	.insn	2, 0x0900

00000020 <collider_ptr>:
  20:	0000                	.insn	2, 0x
  22:	ff00                	.insn	2, 0xff00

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
   8:	01007663          	bgeu	zero,a6,14 <tx_ptr>
   c:	001e                	.insn	2, 0x001e
   e:	0000                	.insn	2, 0x
  10:	1004                	.insn	2, 0x1004
  12:	7205                	.insn	2, 0x7205
  14:	3376                	.insn	2, 0x3376
  16:	6932                	.insn	2, 0x6932
  18:	7032                	.insn	2, 0x7032
  1a:	5f31                	.insn	2, 0x5f31
  1c:	697a                	.insn	2, 0x697a
  1e:	32727363          	bgeu	tp,t2,344 <HAL_GPIO_init_pin+0x54>
  22:	3070                	.insn	2, 0x3070
  24:	0800                	.insn	2, 0x0800
  26:	0a01                	.insn	2, 0x0a01
  28:	Address 0x28 is out of bounds.

