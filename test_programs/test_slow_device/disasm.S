
result.elf:     file format elf32-littleriscv


Disassembly of section .text:

00000000 <_start>:
   0:	00001197          	auipc	gp,0x1
   4:	80018193          	add	gp,gp,-2048 # 800 <_gbl_ptr>
   8:	58000113          	li	sp,1408
   c:	00000293          	li	t0,0
  10:	00400313          	li	t1,4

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
  48:	3b0000ef          	jal	3f8 <main>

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

0000013c <delay>:
 13c:	fd010113          	add	sp,sp,-48
 140:	02812623          	sw	s0,44(sp)
 144:	03010413          	add	s0,sp,48
 148:	fca42e23          	sw	a0,-36(s0)
 14c:	fe042623          	sw	zero,-20(s0)
 150:	0100006f          	j	160 <delay+0x24>
 154:	fec42783          	lw	a5,-20(s0)
 158:	00178793          	add	a5,a5,1
 15c:	fef42623          	sw	a5,-20(s0)
 160:	fec42783          	lw	a5,-20(s0)
 164:	fdc42703          	lw	a4,-36(s0)
 168:	fee7c6e3          	blt	a5,a4,154 <delay+0x18>
 16c:	00000013          	nop
 170:	00000013          	nop
 174:	02c12403          	lw	s0,44(sp)
 178:	03010113          	add	sp,sp,48
 17c:	00008067          	ret

00000180 <sequential_write_delay>:
 180:	ff010113          	add	sp,sp,-16
 184:	00112623          	sw	ra,12(sp)
 188:	00812423          	sw	s0,8(sp)
 18c:	01010413          	add	s0,sp,16
 190:	100007b7          	lui	a5,0x10000
 194:	01200713          	li	a4,18
 198:	00e7a023          	sw	a4,0(a5) # 10000000 <_gbl_ptr+0xffff800>
 19c:	0fa00513          	li	a0,250
 1a0:	f9dff0ef          	jal	13c <delay>
 1a4:	100007b7          	lui	a5,0x10000
 1a8:	03400713          	li	a4,52
 1ac:	00e7a223          	sw	a4,4(a5) # 10000004 <_gbl_ptr+0xffff804>
 1b0:	0fa00513          	li	a0,250
 1b4:	f89ff0ef          	jal	13c <delay>
 1b8:	100007b7          	lui	a5,0x10000
 1bc:	05600713          	li	a4,86
 1c0:	00e7a423          	sw	a4,8(a5) # 10000008 <_gbl_ptr+0xffff808>
 1c4:	0fa00513          	li	a0,250
 1c8:	f75ff0ef          	jal	13c <delay>
 1cc:	100007b7          	lui	a5,0x10000
 1d0:	07800713          	li	a4,120
 1d4:	00e7a623          	sw	a4,12(a5) # 1000000c <_gbl_ptr+0xffff80c>
 1d8:	0fa00513          	li	a0,250
 1dc:	f61ff0ef          	jal	13c <delay>
 1e0:	100007b7          	lui	a5,0x10000
 1e4:	09a00713          	li	a4,154
 1e8:	00e7a823          	sw	a4,16(a5) # 10000010 <_gbl_ptr+0xffff810>
 1ec:	0fa00513          	li	a0,250
 1f0:	f4dff0ef          	jal	13c <delay>
 1f4:	100007b7          	lui	a5,0x10000
 1f8:	0bc00713          	li	a4,188
 1fc:	00e7aa23          	sw	a4,20(a5) # 10000014 <_gbl_ptr+0xffff814>
 200:	0fa00513          	li	a0,250
 204:	f39ff0ef          	jal	13c <delay>
 208:	100007b7          	lui	a5,0x10000
 20c:	0de00713          	li	a4,222
 210:	00e7ac23          	sw	a4,24(a5) # 10000018 <_gbl_ptr+0xffff818>
 214:	0fa00513          	li	a0,250
 218:	f25ff0ef          	jal	13c <delay>
 21c:	100007b7          	lui	a5,0x10000
 220:	0ff00713          	li	a4,255
 224:	00e7ae23          	sw	a4,28(a5) # 1000001c <_gbl_ptr+0xffff81c>
 228:	00000013          	nop
 22c:	00c12083          	lw	ra,12(sp)
 230:	00812403          	lw	s0,8(sp)
 234:	01010113          	add	sp,sp,16
 238:	00008067          	ret

0000023c <sequential_read_delay>:
 23c:	ff010113          	add	sp,sp,-16
 240:	00112623          	sw	ra,12(sp)
 244:	00812423          	sw	s0,8(sp)
 248:	01010413          	add	s0,sp,16
 24c:	100007b7          	lui	a5,0x10000
 250:	0007a703          	lw	a4,0(a5) # 10000000 <_gbl_ptr+0xffff800>
 254:	00e02023          	sw	a4,0(zero) # 0 <_start>
 258:	0fa00513          	li	a0,250
 25c:	ee1ff0ef          	jal	13c <delay>
 260:	100007b7          	lui	a5,0x10000
 264:	0047a703          	lw	a4,4(a5) # 10000004 <_gbl_ptr+0xffff804>
 268:	00e02023          	sw	a4,0(zero) # 0 <_start>
 26c:	0fa00513          	li	a0,250
 270:	ecdff0ef          	jal	13c <delay>
 274:	100007b7          	lui	a5,0x10000
 278:	0087a703          	lw	a4,8(a5) # 10000008 <_gbl_ptr+0xffff808>
 27c:	00e02023          	sw	a4,0(zero) # 0 <_start>
 280:	0fa00513          	li	a0,250
 284:	eb9ff0ef          	jal	13c <delay>
 288:	100007b7          	lui	a5,0x10000
 28c:	00c7a703          	lw	a4,12(a5) # 1000000c <_gbl_ptr+0xffff80c>
 290:	00e02023          	sw	a4,0(zero) # 0 <_start>
 294:	0fa00513          	li	a0,250
 298:	ea5ff0ef          	jal	13c <delay>
 29c:	100007b7          	lui	a5,0x10000
 2a0:	0107a703          	lw	a4,16(a5) # 10000010 <_gbl_ptr+0xffff810>
 2a4:	00e02023          	sw	a4,0(zero) # 0 <_start>
 2a8:	0fa00513          	li	a0,250
 2ac:	e91ff0ef          	jal	13c <delay>
 2b0:	100007b7          	lui	a5,0x10000
 2b4:	0147a703          	lw	a4,20(a5) # 10000014 <_gbl_ptr+0xffff814>
 2b8:	00e02023          	sw	a4,0(zero) # 0 <_start>
 2bc:	0fa00513          	li	a0,250
 2c0:	e7dff0ef          	jal	13c <delay>
 2c4:	100007b7          	lui	a5,0x10000
 2c8:	0187a703          	lw	a4,24(a5) # 10000018 <_gbl_ptr+0xffff818>
 2cc:	00e02023          	sw	a4,0(zero) # 0 <_start>
 2d0:	0fa00513          	li	a0,250
 2d4:	e69ff0ef          	jal	13c <delay>
 2d8:	100007b7          	lui	a5,0x10000
 2dc:	01c7a703          	lw	a4,28(a5) # 1000001c <_gbl_ptr+0xffff81c>
 2e0:	00e02023          	sw	a4,0(zero) # 0 <_start>
 2e4:	0fa00513          	li	a0,250
 2e8:	e55ff0ef          	jal	13c <delay>
 2ec:	00000013          	nop
 2f0:	00c12083          	lw	ra,12(sp)
 2f4:	00812403          	lw	s0,8(sp)
 2f8:	01010113          	add	sp,sp,16
 2fc:	00008067          	ret

00000300 <sequential_write_nodelay>:
 300:	ff010113          	add	sp,sp,-16
 304:	00812623          	sw	s0,12(sp)
 308:	01010413          	add	s0,sp,16
 30c:	100007b7          	lui	a5,0x10000
 310:	01200713          	li	a4,18
 314:	00e7a023          	sw	a4,0(a5) # 10000000 <_gbl_ptr+0xffff800>
 318:	100007b7          	lui	a5,0x10000
 31c:	03400713          	li	a4,52
 320:	00e7a223          	sw	a4,4(a5) # 10000004 <_gbl_ptr+0xffff804>
 324:	100007b7          	lui	a5,0x10000
 328:	05600713          	li	a4,86
 32c:	00e7a423          	sw	a4,8(a5) # 10000008 <_gbl_ptr+0xffff808>
 330:	100007b7          	lui	a5,0x10000
 334:	07800713          	li	a4,120
 338:	00e7a623          	sw	a4,12(a5) # 1000000c <_gbl_ptr+0xffff80c>
 33c:	100007b7          	lui	a5,0x10000
 340:	09a00713          	li	a4,154
 344:	00e7a823          	sw	a4,16(a5) # 10000010 <_gbl_ptr+0xffff810>
 348:	100007b7          	lui	a5,0x10000
 34c:	0bc00713          	li	a4,188
 350:	00e7aa23          	sw	a4,20(a5) # 10000014 <_gbl_ptr+0xffff814>
 354:	100007b7          	lui	a5,0x10000
 358:	0de00713          	li	a4,222
 35c:	00e7ac23          	sw	a4,24(a5) # 10000018 <_gbl_ptr+0xffff818>
 360:	100007b7          	lui	a5,0x10000
 364:	0ff00713          	li	a4,255
 368:	00e7ae23          	sw	a4,28(a5) # 1000001c <_gbl_ptr+0xffff81c>
 36c:	00000013          	nop
 370:	00c12403          	lw	s0,12(sp)
 374:	01010113          	add	sp,sp,16
 378:	00008067          	ret

0000037c <sequential_read_nodelay>:
 37c:	ff010113          	add	sp,sp,-16
 380:	00812623          	sw	s0,12(sp)
 384:	01010413          	add	s0,sp,16
 388:	100007b7          	lui	a5,0x10000
 38c:	0007a703          	lw	a4,0(a5) # 10000000 <_gbl_ptr+0xffff800>
 390:	00e02023          	sw	a4,0(zero) # 0 <_start>
 394:	100007b7          	lui	a5,0x10000
 398:	0047a703          	lw	a4,4(a5) # 10000004 <_gbl_ptr+0xffff804>
 39c:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3a0:	100007b7          	lui	a5,0x10000
 3a4:	0087a703          	lw	a4,8(a5) # 10000008 <_gbl_ptr+0xffff808>
 3a8:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3ac:	100007b7          	lui	a5,0x10000
 3b0:	00c7a703          	lw	a4,12(a5) # 1000000c <_gbl_ptr+0xffff80c>
 3b4:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3b8:	100007b7          	lui	a5,0x10000
 3bc:	0107a703          	lw	a4,16(a5) # 10000010 <_gbl_ptr+0xffff810>
 3c0:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3c4:	100007b7          	lui	a5,0x10000
 3c8:	0147a703          	lw	a4,20(a5) # 10000014 <_gbl_ptr+0xffff814>
 3cc:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3d0:	100007b7          	lui	a5,0x10000
 3d4:	0187a703          	lw	a4,24(a5) # 10000018 <_gbl_ptr+0xffff818>
 3d8:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3dc:	100007b7          	lui	a5,0x10000
 3e0:	01c7a703          	lw	a4,28(a5) # 1000001c <_gbl_ptr+0xffff81c>
 3e4:	00e02023          	sw	a4,0(zero) # 0 <_start>
 3e8:	00000013          	nop
 3ec:	00c12403          	lw	s0,12(sp)
 3f0:	01010113          	add	sp,sp,16
 3f4:	00008067          	ret

000003f8 <main>:
 3f8:	ff010113          	add	sp,sp,-16
 3fc:	00112623          	sw	ra,12(sp)
 400:	00812423          	sw	s0,8(sp)
 404:	01010413          	add	s0,sp,16
 408:	ef9ff0ef          	jal	300 <sequential_write_nodelay>
 40c:	3e800513          	li	a0,1000
 410:	d2dff0ef          	jal	13c <delay>
 414:	f69ff0ef          	jal	37c <sequential_read_nodelay>
 418:	00000793          	li	a5,0
 41c:	00078513          	mv	a0,a5
 420:	00c12083          	lw	ra,12(sp)
 424:	00812403          	lw	s0,8(sp)
 428:	01010113          	add	sp,sp,16
 42c:	00008067          	ret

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
  1e:	32727363          	bgeu	tp,t2,344 <sequential_write_nodelay+0x44>
  22:	3070                	.insn	2, 0x3070
  24:	0800                	.insn	2, 0x0800
  26:	0a01                	.insn	2, 0x0a01
  28:	Address 0x28 is out of bounds.

