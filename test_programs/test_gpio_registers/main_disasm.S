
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
  48:	134000ef          	jal	17c <main>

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
 13c:	fe010113          	add	sp,sp,-32
 140:	00812e23          	sw	s0,28(sp)
 144:	02010413          	add	s0,sp,32
 148:	fe042623          	sw	zero,-20(s0)
 14c:	0100006f          	j	15c <delay+0x20>
 150:	fec42783          	lw	a5,-20(s0)
 154:	00178793          	add	a5,a5,1
 158:	fef42623          	sw	a5,-20(s0)
 15c:	fec42703          	lw	a4,-20(s0)
 160:	1f300793          	li	a5,499
 164:	fee7d6e3          	bge	a5,a4,150 <delay+0x14>
 168:	00000013          	nop
 16c:	00000013          	nop
 170:	01c12403          	lw	s0,28(sp)
 174:	02010113          	add	sp,sp,32
 178:	00008067          	ret

0000017c <main>:
 17c:	fe010113          	add	sp,sp,-32
 180:	00112e23          	sw	ra,28(sp)
 184:	00812c23          	sw	s0,24(sp)
 188:	02010413          	add	s0,sp,32
 18c:	fe042623          	sw	zero,-20(s0)
 190:	0380006f          	j	1c8 <main+0x4c>
 194:	00100793          	li	a5,1
 198:	fef42223          	sw	a5,-28(s0)
 19c:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 1a0:	0047a683          	lw	a3,4(a5)
 1a4:	fec42783          	lw	a5,-20(s0)
 1a8:	fe442703          	lw	a4,-28(s0)
 1ac:	00f71733          	sll	a4,a4,a5
 1b0:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 1b4:	00e6e733          	or	a4,a3,a4
 1b8:	00e7a223          	sw	a4,4(a5)
 1bc:	fec42783          	lw	a5,-20(s0)
 1c0:	00178793          	add	a5,a5,1
 1c4:	fef42623          	sw	a5,-20(s0)
 1c8:	fec42703          	lw	a4,-20(s0)
 1cc:	01f00793          	li	a5,31
 1d0:	fce7d2e3          	bge	a5,a4,194 <main+0x18>
 1d4:	f69ff0ef          	jal	13c <delay>
 1d8:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 1dc:	0047a783          	lw	a5,4(a5)
 1e0:	fef42423          	sw	a5,-24(s0)
 1e4:	01c02783          	lw	a5,28(zero) # 1c <gpio_ptr>
 1e8:	0007a783          	lw	a5,0(a5)
 1ec:	fef42423          	sw	a5,-24(s0)
 1f0:	f4dff0ef          	jal	13c <delay>
 1f4:	00000013          	nop
 1f8:	01c12083          	lw	ra,28(sp)
 1fc:	01812403          	lw	s0,24(sp)
 200:	02010113          	add	sp,sp,32
 204:	00008067          	ret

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
  1e:	32727363          	bgeu	tp,t2,344 <_stack_size+0xc4>
  22:	3070                	.insn	2, 0x3070
  24:	0800                	.insn	2, 0x0800
  26:	0a01                	.insn	2, 0x0a01
  28:	Address 0x28 is out of bounds.

