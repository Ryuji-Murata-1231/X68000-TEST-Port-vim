
build/obj/ex_docmd-O2.o:     file format elf32-m68k


Disassembly of section .text.ex_ni:

00000000 <ex_ni>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	4aa8 001c      	tstl %a0@(28)
   8:	6608           	bnes 12 <ex_ni+0x12>
   a:	217c 0000 0000 	movel #0,%a0@(104)
  10:	0068 
  12:	4e75           	rts

Disassembly of section .text.get_bad_name:

00000000 <get_bad_name>:
   0:	202f 0008      	movel %sp@(8),%d0
   4:	7202           	moveq #2,%d1
   6:	b280           	cmpl %d0,%d1
   8:	6510           	bcss 1a <get_bad_name+0x1a>
   a:	d080           	addl %d0,%d0
   c:	d080           	addl %d0,%d0
   e:	41f9 0000 0000 	lea 0 <get_bad_name>,%a0
  14:	2030 0800      	movel %a0@(0,%d0:l),%d0
  18:	4e75           	rts
  1a:	7000           	moveq #0,%d0
  1c:	4e75           	rts

Disassembly of section .text.get_argopt_name:

00000000 <get_argopt_name>:
   0:	202f 0008      	movel %sp@(8),%d0
   4:	7205           	moveq #5,%d1
   6:	b280           	cmpl %d0,%d1
   8:	6510           	bcss 1a <get_argopt_name+0x1a>
   a:	d080           	addl %d0,%d0
   c:	d080           	addl %d0,%d0
   e:	41f9 0000 0000 	lea 0 <get_argopt_name>,%a0
  14:	2030 0800      	movel %a0@(0,%d0:l),%d0
  18:	4e75           	rts
  1a:	7000           	moveq #0,%d0
  1c:	4e75           	rts

Disassembly of section .text.ex_nogui:

00000000 <ex_nogui>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	217c 0000 0000 	movel #0,%a0@(104)
   a:	0068 
   c:	4e75           	rts

Disassembly of section .text.checkforcmd_opt:

00000000 <checkforcmd_opt>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	226f 000c      	moveal %sp@(12),%a1
   a:	1211           	moveb %a1@,%d1
   c:	6760           	beqs 6e <checkforcmd_opt+0x6e>
   e:	2453           	moveal %a3@,%a2
  10:	7000           	moveq #0,%d0
  12:	2040           	moveal %d0,%a0
  14:	b232 0800      	cmpb %a2@(0,%d0:l),%d1
  18:	660a           	bnes 24 <checkforcmd_opt+0x24>
  1a:	5280           	addql #1,%d0
  1c:	2040           	moveal %d0,%a0
  1e:	1231 0800      	moveb %a1@(0,%d0:l),%d1
  22:	66ee           	bnes 12 <checkforcmd_opt+0x12>
  24:	b0af 0010      	cmpl %sp@(16),%d0
  28:	6d3e           	blts 68 <checkforcmd_opt+0x68>
  2a:	d1d3           	addal %a3@,%a0
  2c:	1210           	moveb %a0@,%d1
  2e:	1001           	moveb %d1,%d0
  30:	0200 ffdf      	andib #-33,%d0
  34:	0600 ffbf      	addib #-65,%d0
  38:	0c00 0019      	cmpib #25,%d0
  3c:	632a           	blss 68 <checkforcmd_opt+0x68>
  3e:	0c01 005f      	cmpib #95,%d1
  42:	6724           	beqs 68 <checkforcmd_opt+0x68>
  44:	4aaf 0014      	tstl %sp@(20)
  48:	670c           	beqs 56 <checkforcmd_opt+0x56>
  4a:	0c01 0028      	cmpib #40,%d1
  4e:	6718           	beqs 68 <checkforcmd_opt+0x68>
  50:	0c01 002e      	cmpib #46,%d1
  54:	6712           	beqs 68 <checkforcmd_opt+0x68>
  56:	2f08           	movel %a0,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <checkforcmd_opt>
  5e:	2680           	movel %d0,%a3@
  60:	588f           	addql #4,%sp
  62:	7001           	moveq #1,%d0
  64:	265f           	moveal %sp@+,%a3
  66:	4e75           	rts
  68:	7000           	moveq #0,%d0
  6a:	265f           	moveal %sp@+,%a3
  6c:	4e75           	rts
  6e:	7000           	moveq #0,%d0
  70:	91c8           	subal %a0,%a0
  72:	60b0           	bras 24 <checkforcmd_opt+0x24>

Disassembly of section .text.get_flags:

00000000 <get_flags>:
   0:	48e7 001c      	moveml %a3-%a5,%sp@-
   4:	266f 0010      	moveal %sp@(16),%a3
   8:	2053           	moveal %a3@,%a0
   a:	49f9 0000 0000 	lea 0 <get_flags>,%a4
  10:	4bf9 0000 0000 	lea 0 <get_flags>,%a5
  16:	7000           	moveq #0,%d0
  18:	1010           	moveb %a0@,%d0
  1a:	2f00           	movel %d0,%sp@-
  1c:	4879 0000 0000 	pea 0 <get_flags>
  22:	4e94           	jsr %a4@
  24:	508f           	addql #8,%sp
  26:	4a80           	tstl %d0
  28:	673c           	beqs 66 <get_flags+0x66>
  2a:	2053           	moveal %a3@,%a0
  2c:	1210           	moveb %a0@,%d1
  2e:	202b 0034      	movel %a3@(52),%d0
  32:	0c01 006c      	cmpib #108,%d1
  36:	6734           	beqs 6c <get_flags+0x6c>
  38:	0c01 0070      	cmpib #112,%d1
  3c:	6744           	beqs 82 <get_flags+0x82>
  3e:	7202           	moveq #2,%d1
  40:	8081           	orl %d1,%d0
  42:	2740 0034      	movel %d0,%a3@(52)
  46:	4868 0001      	pea %a0@(1)
  4a:	4e95           	jsr %a5@
  4c:	2040           	moveal %d0,%a0
  4e:	2680           	movel %d0,%a3@
  50:	588f           	addql #4,%sp
  52:	7000           	moveq #0,%d0
  54:	1010           	moveb %a0@,%d0
  56:	2f00           	movel %d0,%sp@-
  58:	4879 0000 0000 	pea 0 <get_flags>
  5e:	4e94           	jsr %a4@
  60:	508f           	addql #8,%sp
  62:	4a80           	tstl %d0
  64:	66c4           	bnes 2a <get_flags+0x2a>
  66:	4cdf 3800      	moveml %sp@+,%a3-%a5
  6a:	4e75           	rts
  6c:	7201           	moveq #1,%d1
  6e:	8081           	orl %d1,%d0
  70:	2740 0034      	movel %d0,%a3@(52)
  74:	4868 0001      	pea %a0@(1)
  78:	4e95           	jsr %a5@
  7a:	2040           	moveal %d0,%a0
  7c:	2680           	movel %d0,%a3@
  7e:	588f           	addql #4,%sp
  80:	60d0           	bras 52 <get_flags+0x52>
  82:	7204           	moveq #4,%d1
  84:	8081           	orl %d1,%d0
  86:	2740 0034      	movel %d0,%a3@(52)
  8a:	4868 0001      	pea %a0@(1)
  8e:	4e95           	jsr %a5@
  90:	2040           	moveal %d0,%a0
  92:	2680           	movel %d0,%a3@
  94:	588f           	addql #4,%sp
  96:	60ba           	bras 52 <get_flags+0x52>

Disassembly of section .text.ex_submagic:

00000000 <ex_submagic>:
   0:	2f03           	movel %d3,%sp@-
   2:	206f 0008      	moveal %sp@(8),%a0
   6:	2639 0000 0000 	movel 0 <ex_submagic>,%d3
   c:	0ca8 0000 01b6 	cmpil #438,%a0@(20)
  12:	0014 
  14:	671c           	beqs 32 <ex_submagic+0x32>
  16:	7002           	moveq #2,%d0
  18:	23c0 0000 0000 	movel %d0,0 <ex_submagic>
  1e:	2f08           	movel %a0,%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_submagic>
  26:	23c3 0000 0000 	movel %d3,0 <ex_submagic>
  2c:	588f           	addql #4,%sp
  2e:	261f           	movel %sp@+,%d3
  30:	4e75           	rts
  32:	7001           	moveq #1,%d0
  34:	23c0 0000 0000 	movel %d0,0 <ex_submagic>
  3a:	2f08           	movel %a0,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <ex_submagic>
  42:	23c3 0000 0000 	movel %d3,0 <ex_submagic>
  48:	588f           	addql #4,%sp
  4a:	261f           	movel %sp@+,%d3
  4c:	4e75           	rts

Disassembly of section .text.ex_X:

00000000 <ex_X>:
   0:	4eb9 0000 0000 	jsr 0 <ex_X>
   6:	4878 0001      	pea 1 <ex_X+0x1>
   a:	4878 0001      	pea 1 <ex_X+0x1>
   e:	4eb9 0000 0000 	jsr 0 <ex_X>
  14:	508f           	addql #8,%sp
  16:	4e75           	rts

Disassembly of section .text.ex_bang:

00000000 <ex_bang>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	4878 0001      	pea 1 <ex_bang+0x1>
   8:	4878 0001      	pea 1 <ex_bang+0x1>
   c:	2f28 0020      	movel %a0@(32),%sp@-
  10:	2f08           	movel %a0,%sp@-
  12:	2f28 0024      	movel %a0@(36),%sp@-
  16:	4eb9 0000 0000 	jsr 0 <ex_bang>
  1c:	4fef 0014      	lea %sp@(20),%sp
  20:	4e75           	rts

Disassembly of section .text.ex_wundo:

00000000 <ex_wundo>:
   0:	4fef ffe0      	lea %sp@(-32),%sp
   4:	2f0c           	movel %a4,%sp@-
   6:	2f0b           	movel %a3,%sp@-
   8:	266f 002c      	moveal %sp@(44),%a3
   c:	49ef 0008      	lea %sp@(8),%a4
  10:	2f0c           	movel %a4,%sp@-
  12:	4eb9 0000 0000 	jsr 0 <ex_wundo>
  18:	2f0c           	movel %a4,%sp@-
  1a:	2f39 0000 0000 	movel 0 <ex_wundo>,%sp@-
  20:	2f2b 0020      	movel %a3@(32),%sp@-
  24:	2f13           	movel %a3@,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <ex_wundo>
  2c:	4fef 0014      	lea %sp@(20),%sp
  30:	265f           	moveal %sp@+,%a3
  32:	285f           	moveal %sp@+,%a4
  34:	4fef 0020      	lea %sp@(32),%sp
  38:	4e75           	rts

Disassembly of section .text.ex_winpos:

00000000 <ex_winpos>:
   0:	598f           	subql #4,%sp
   2:	48e7 1018      	moveml %d3/%a3-%a4,%sp@-
   6:	206f 0014      	moveal %sp@(20),%a0
   a:	2050           	moveal %a0@,%a0
   c:	2f48 000c      	movel %a0,%sp@(12)
  10:	4a10           	tstb %a0@
  12:	6616           	bnes 2a <ex_winpos+0x2a>
  14:	4879 0000 0000 	pea 0 <ex_winpos>
  1a:	4eb9 0000 0000 	jsr 0 <ex_winpos>
  20:	588f           	addql #4,%sp
  22:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  26:	588f           	addql #4,%sp
  28:	4e75           	rts
  2a:	760c           	moveq #12,%d3
  2c:	d68f           	addl %sp,%d3
  2e:	2f03           	movel %d3,%sp@-
  30:	49f9 0000 0000 	lea 0 <ex_winpos>,%a4
  36:	4e94           	jsr %a4@
  38:	2f2f 0010      	movel %sp@(16),%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <ex_winpos>
  42:	2640           	moveal %d0,%a3
  44:	2f40 0014      	movel %d0,%sp@(20)
  48:	2f03           	movel %d3,%sp@-
  4a:	4e94           	jsr %a4@
  4c:	4fef 000c      	lea %sp@(12),%sp
  50:	4a13           	tstb %a3@
  52:	6708           	beqs 5c <ex_winpos+0x5c>
  54:	206f 000c      	moveal %sp@(12),%a0
  58:	4a10           	tstb %a0@
  5a:	67c6           	beqs 22 <ex_winpos+0x22>
  5c:	4879 0000 0000 	pea 0 <ex_winpos>
  62:	4eb9 0000 0000 	jsr 0 <ex_winpos>
  68:	588f           	addql #4,%sp
  6a:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  6e:	588f           	addql #4,%sp
  70:	4e75           	rts

Disassembly of section .text.ex_winsize:

00000000 <ex_winsize>:
   0:	598f           	subql #4,%sp
   2:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   6:	206f 0018      	moveal %sp@(24),%a0
   a:	2050           	moveal %a0@,%a0
   c:	2f48 0010      	movel %a0,%sp@(16)
  10:	7000           	moveq #0,%d0
  12:	1010           	moveb %a0@,%d0
  14:	43f9 0000 0000 	lea 0 <ex_winsize>,%a1
  1a:	0831 0002 0800 	btst #2,%a1@(0,%d0:l)
  20:	6764           	beqs 86 <ex_winsize+0x86>
  22:	7810           	moveq #16,%d4
  24:	d88f           	addl %sp,%d4
  26:	2f04           	movel %d4,%sp@-
  28:	49f9 0000 0000 	lea 0 <ex_winsize>,%a4
  2e:	4e94           	jsr %a4@
  30:	2600           	movel %d0,%d3
  32:	2f2f 0014      	movel %sp@(20),%sp@-
  36:	4eb9 0000 0000 	jsr 0 <ex_winsize>
  3c:	2640           	moveal %d0,%a3
  3e:	2f40 0018      	movel %d0,%sp@(24)
  42:	2f04           	movel %d4,%sp@-
  44:	4e94           	jsr %a4@
  46:	4fef 000c      	lea %sp@(12),%sp
  4a:	4a13           	tstb %a3@
  4c:	6708           	beqs 56 <ex_winsize+0x56>
  4e:	206f 0010      	moveal %sp@(16),%a0
  52:	4a10           	tstb %a0@
  54:	6716           	beqs 6c <ex_winsize+0x6c>
  56:	4879 0000 0000 	pea 0 <ex_winsize>
  5c:	4eb9 0000 0000 	jsr 0 <ex_winsize>
  62:	588f           	addql #4,%sp
  64:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  68:	588f           	addql #4,%sp
  6a:	4e75           	rts
  6c:	4878 0001      	pea 1 <ex_winsize+0x1>
  70:	2f00           	movel %d0,%sp@-
  72:	2f03           	movel %d3,%sp@-
  74:	4eb9 0000 0000 	jsr 0 <ex_winsize>
  7a:	4fef 000c      	lea %sp@(12),%sp
  7e:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  82:	588f           	addql #4,%sp
  84:	4e75           	rts
  86:	2f08           	movel %a0,%sp@-
  88:	4879 0000 0000 	pea 0 <ex_winsize>
  8e:	4eb9 0000 0000 	jsr 0 <ex_winsize>
  94:	508f           	addql #8,%sp
  96:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  9a:	588f           	addql #4,%sp
  9c:	4e75           	rts

Disassembly of section .text.ex_later:

00000000 <ex_later>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	2f0b           	movel %a3,%sp@-
   6:	266e 0008      	moveal %fp@(8),%a3
   a:	2053           	moveal %a3@,%a0
   c:	2d48 fffc      	movel %a0,%fp@(-4)
  10:	1010           	moveb %a0@,%d0
  12:	672c           	beqs 40 <ex_later+0x40>
  14:	0280 0000 00ff 	andil #255,%d0
  1a:	43f9 0000 0000 	lea 0 <ex_later>,%a1
  20:	0831 0002 0800 	btst #2,%a1@(0,%d0:l)
  26:	6658           	bnes 80 <ex_later+0x80>
  28:	2f08           	movel %a0,%sp@-
  2a:	4879 0000 0000 	pea 0 <ex_later>
  30:	4eb9 0000 0000 	jsr 0 <ex_later>
  36:	508f           	addql #8,%sp
  38:	266e fff8      	moveal %fp@(-8),%a3
  3c:	4e5e           	unlk %fp
  3e:	4e75           	rts
  40:	91c8           	subal %a0,%a0
  42:	7200           	moveq #0,%d1
  44:	7001           	moveq #1,%d0
  46:	0cab 0000 008c 	cmpil #140,%a3@(20)
  4c:	0014 
  4e:	671a           	beqs 6a <ex_later+0x6a>
  50:	42a7           	clrl %sp@-
  52:	2f08           	movel %a0,%sp@-
  54:	2f01           	movel %d1,%sp@-
  56:	2f00           	movel %d0,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <ex_later>
  5e:	4fef 0010      	lea %sp@(16),%sp
  62:	266e fff8      	moveal %fp@(-8),%a3
  66:	4e5e           	unlk %fp
  68:	4e75           	rts
  6a:	4480           	negl %d0
  6c:	42a7           	clrl %sp@-
  6e:	2f08           	movel %a0,%sp@-
  70:	2f01           	movel %d1,%sp@-
  72:	2f00           	movel %d0,%sp@-
  74:	4eb9 0000 0000 	jsr 0 <ex_later>
  7a:	4fef 0010      	lea %sp@(16),%sp
  7e:	60e2           	bras 62 <ex_later+0x62>
  80:	486e fffc      	pea %fp@(-4)
  84:	4eb9 0000 0000 	jsr 0 <ex_later>
  8a:	206e fffc      	moveal %fp@(-4),%a0
  8e:	1410           	moveb %a0@,%d2
  90:	588f           	addql #4,%sp
  92:	1202           	moveb %d2,%d1
  94:	0601 ff9c      	addib #-100,%d1
  98:	0c01 000f      	cmpib #15,%d1
  9c:	6230           	bhis ce <ex_later+0xce>
  9e:	0281 0000 00ff 	andil #255,%d1
  a4:	d281           	addl %d1,%d1
  a6:	323b 1806      	movew %pc@(ae <ex_later+0xae>,%d1:l),%d1
  aa:	4efb 1002      	jmp %pc@(ae <ex_later+0xae>,%d1:w)
  ae:	00bc           	.short 0x00bc
  b0:	0020 00a0      	orib #-96,%a0@-
  b4:	0020 007c      	orib #124,%a0@-
  b8:	0020 0020      	orib #32,%a0@-
  bc:	0020 0020      	orib #32,%a0@-
  c0:	0058 0020      	oriw #32,%a0@+
  c4:	0020 0020      	orib #32,%a0@-
  c8:	0020 0020      	orib #32,%a0@-
  cc:	0040 91c8      	oriw #-28216,%d0
  d0:	7200           	moveq #0,%d1
  d2:	4a02           	tstb %d2
  d4:	6700 ff70      	beqw 46 <ex_later+0x46>
  d8:	2053           	moveal %a3@,%a0
  da:	2f08           	movel %a0,%sp@-
  dc:	4879 0000 0000 	pea 0 <ex_later>
  e2:	4eb9 0000 0000 	jsr 0 <ex_later>
  e8:	508f           	addql #8,%sp
  ea:	6000 ff4c      	braw 38 <ex_later+0x38>
  ee:	43e8 0001      	lea %a0@(1),%a1
  f2:	2d49 fffc      	movel %a1,%fp@(-4)
  f6:	1428 0001      	moveb %a0@(1),%d2
  fa:	91c8           	subal %a0,%a0
  fc:	7201           	moveq #1,%d1
  fe:	4a02           	tstb %d2
 100:	6700 ff44      	beqw 46 <ex_later+0x46>
 104:	60d2           	bras d8 <ex_later+0xd8>
 106:	43e8 0001      	lea %a0@(1),%a1
 10a:	2d49 fffc      	movel %a1,%fp@(-4)
 10e:	2200           	movel %d0,%d1
 110:	e989           	lsll #4,%d1
 112:	9280           	subl %d0,%d1
 114:	2001           	movel %d1,%d0
 116:	d081           	addl %d1,%d0
 118:	d080           	addl %d0,%d0
 11a:	1428 0001      	moveb %a0@(1),%d2
 11e:	91c8           	subal %a0,%a0
 120:	7201           	moveq #1,%d1
 122:	4a02           	tstb %d2
 124:	6700 ff20      	beqw 46 <ex_later+0x46>
 128:	60ae           	bras d8 <ex_later+0xd8>
 12a:	43e8 0001      	lea %a0@(1),%a1
 12e:	2d49 fffc      	movel %a1,%fp@(-4)
 132:	2200           	movel %d0,%d1
 134:	e789           	lsll #3,%d1
 136:	9280           	subl %d0,%d1
 138:	eb89           	lsll #5,%d1
 13a:	d081           	addl %d1,%d0
 13c:	e988           	lsll #4,%d0
 13e:	1428 0001      	moveb %a0@(1),%d2
 142:	91c8           	subal %a0,%a0
 144:	7201           	moveq #1,%d1
 146:	4a02           	tstb %d2
 148:	6700 fefc      	beqw 46 <ex_later+0x46>
 14c:	608a           	bras d8 <ex_later+0xd8>
 14e:	43e8 0001      	lea %a0@(1),%a1
 152:	2d49 fffc      	movel %a1,%fp@(-4)
 156:	1428 0001      	moveb %a0@(1),%d2
 15a:	307c 0001      	moveaw #1,%a0
 15e:	7200           	moveq #0,%d1
 160:	4a02           	tstb %d2
 162:	6700 fee2      	beqw 46 <ex_later+0x46>
 166:	6000 ff70      	braw d8 <ex_later+0xd8>
 16a:	43e8 0001      	lea %a0@(1),%a1
 16e:	2d49 fffc      	movel %a1,%fp@(-4)
 172:	2200           	movel %d0,%d1
 174:	d280           	addl %d0,%d1
 176:	d081           	addl %d1,%d0
 178:	2200           	movel %d0,%d1
 17a:	e989           	lsll #4,%d1
 17c:	9280           	subl %d0,%d1
 17e:	2001           	movel %d1,%d0
 180:	e988           	lsll #4,%d0
 182:	9081           	subl %d1,%d0
 184:	ef88           	lsll #7,%d0
 186:	1428 0001      	moveb %a0@(1),%d2
 18a:	91c8           	subal %a0,%a0
 18c:	7201           	moveq #1,%d1
 18e:	4a02           	tstb %d2
 190:	6700 feb4      	beqw 46 <ex_later+0x46>
 194:	6000 ff42      	braw d8 <ex_later+0xd8>

Disassembly of section .text.ex_wrongmodifier:

00000000 <ex_wrongmodifier>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2f2b 0008      	movel %a3@(8),%sp@-
   a:	4879 0000 0000 	pea 0 <ex_wrongmodifier>
  10:	4878 01e0      	pea 1e0 <ex_wrongmodifier+0x1e0>
  14:	4879 0000 0000 	pea 0 <ex_wrongmodifier>
  1a:	4eb9 0000 0000 	jsr 0 <ex_wrongmodifier>
  20:	277c 0000 0000 	movel #0,%a3@(104)
  26:	0068 
  28:	4fef 0010      	lea %sp@(16),%sp
  2c:	265f           	moveal %sp@+,%a3
  2e:	4e75           	rts

Disassembly of section .text.ex_redrawtabpanel:

00000000 <ex_redrawtabpanel>:
   0:	2f04           	movel %d4,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	2839 0000 0000 	movel 0 <ex_redrawtabpanel>,%d4
   a:	42b9 0000 0000 	clrl 0 <ex_redrawtabpanel>
  10:	2639 0000 0000 	movel 0 <ex_redrawtabpanel>,%d3
  16:	42b9 0000 0000 	clrl 0 <ex_redrawtabpanel>
  1c:	4879 0000 0000 	pea 0 <ex_redrawtabpanel>
  22:	4eb9 0000 0000 	jsr 0 <ex_redrawtabpanel>
  28:	23c4 0000 0000 	movel %d4,0 <ex_redrawtabpanel>
  2e:	23c3 0000 0000 	movel %d3,0 <ex_redrawtabpanel>
  34:	588f           	addql #4,%sp
  36:	261f           	movel %sp@+,%d3
  38:	281f           	movel %sp@+,%d4
  3a:	4ef9 0000 0000 	jmp 0 <ex_redrawtabpanel>

Disassembly of section .text.ex_tabs:

00000000 <ex_tabs>:
   0:	598f           	subql #4,%sp
   2:	48e7 1f1e      	moveml %d3-%d7/%a3-%fp,%sp@-
   6:	4eb9 0000 0000 	jsr 0 <ex_tabs>
   c:	7001           	moveq #1,%d0
   e:	23c0 0000 0000 	movel %d0,0 <ex_tabs>
  14:	2c39 0000 0000 	movel 0 <ex_tabs>,%d6
  1a:	7601           	moveq #1,%d3
  1c:	4a86           	tstl %d6
  1e:	6700 0130      	beqw 150 <ex_tabs+0x150>
  22:	283c 0000 0000 	movel #0,%d4
  28:	4bf9 0000 0000 	lea 0 <ex_tabs>,%a5
  2e:	2039 0000 0000 	movel 0 <ex_tabs>,%d0
  34:	6600 011a      	bnew 150 <ex_tabs+0x150>
  38:	4878 000a      	pea a <ex_tabs+0xa>
  3c:	49f9 0000 0000 	lea 0 <ex_tabs>,%a4
  42:	4e94           	jsr %a4@
  44:	2003           	movel %d3,%d0
  46:	5280           	addql #1,%d0
  48:	2f40 0028      	movel %d0,%sp@(40)
  4c:	2f03           	movel %d3,%sp@-
  4e:	4879 0000 0000 	pea 0 <ex_tabs>
  54:	4878 0401      	pea 401 <ex_tabs+0x401>
  58:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
  5e:	4eb9 0000 0000 	jsr 0 <ex_tabs>
  64:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
  6a:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
  70:	4eb9 0000 0000 	jsr 0 <ex_tabs>
  76:	4df9 0000 0000 	lea 0 <ex_tabs>,%fp
  7c:	4e96           	jsr %fp@
  7e:	263c 0000 0000 	movel #0,%d3
  84:	2043           	moveal %d3,%a0
  86:	4e90           	jsr %a0@
  88:	4fef 001c      	lea %sp@(28),%sp
  8c:	bcb9 0000 0000 	cmpl 0 <ex_tabs>,%d6
  92:	6700 0126      	beqw 1ba <ex_tabs+0x1ba>
  96:	2046           	moveal %d6,%a0
  98:	2668 0010      	moveal %a0@(16),%a3
  9c:	b6fc 0000      	cmpaw #0,%a3
  a0:	6700 009a      	beqw 13c <ex_tabs+0x13c>
  a4:	2e3c 0000 0000 	movel #0,%d7
  aa:	2a3c 0000 0000 	movel #0,%d5
  b0:	2039 0000 0000 	movel 0 <ex_tabs>,%d0
  b6:	6600 0084      	bnew 13c <ex_tabs+0x13c>
  ba:	4878 000a      	pea a <ex_tabs+0xa>
  be:	4e94           	jsr %a4@
  c0:	588f           	addql #4,%sp
  c2:	b7f9 0000 0000 	cmpal 0 <ex_tabs>,%a3
  c8:	6700 00ea      	beqw 1b4 <ex_tabs+0x1b4>
  cc:	7020           	moveq #32,%d0
  ce:	2f00           	movel %d0,%sp@-
  d0:	4e94           	jsr %a4@
  d2:	4878 0020      	pea 20 <ex_tabs+0x20>
  d6:	4e94           	jsr %a4@
  d8:	2f2b 0004      	movel %a3@(4),%sp@-
  dc:	2044           	moveal %d4,%a0
  de:	4e90           	jsr %a0@
  e0:	4fef 000c      	lea %sp@(12),%sp
  e4:	4a80           	tstl %d0
  e6:	6770           	beqs 158 <ex_tabs+0x158>
  e8:	702b           	moveq #43,%d0
  ea:	2f00           	movel %d0,%sp@-
  ec:	4e94           	jsr %a4@
  ee:	4878 0020      	pea 20 <ex_tabs+0x20>
  f2:	4e94           	jsr %a4@
  f4:	2f2b 0004      	movel %a3@(4),%sp@-
  f8:	4e95           	jsr %a5@
  fa:	4fef 000c      	lea %sp@(12),%sp
  fe:	4a80           	tstl %d0
 100:	6770           	beqs 172 <ex_tabs+0x172>
 102:	2f2b 0004      	movel %a3@(4),%sp@-
 106:	4e95           	jsr %a5@
 108:	4878 0400      	pea 400 <ex_tabs+0x400>
 10c:	2f00           	movel %d0,%sp@-
 10e:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
 114:	2045           	moveal %d5,%a0
 116:	4e90           	jsr %a0@
 118:	4fef 0010      	lea %sp@(16),%sp
 11c:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
 122:	4eb9 0000 0000 	jsr 0 <ex_tabs>
 128:	4e96           	jsr %fp@
 12a:	2043           	moveal %d3,%a0
 12c:	4e90           	jsr %a0@
 12e:	266b 000c      	moveal %a3@(12),%a3
 132:	588f           	addql #4,%sp
 134:	b6fc 0000      	cmpaw #0,%a3
 138:	6600 ff76      	bnew b0 <ex_tabs+0xb0>
 13c:	2046           	moveal %d6,%a0
 13e:	2c10           	movel %a0@,%d6
 140:	670e           	beqs 150 <ex_tabs+0x150>
 142:	262f 0024      	movel %sp@(36),%d3
 146:	2039 0000 0000 	movel 0 <ex_tabs>,%d0
 14c:	6700 feea      	beqw 38 <ex_tabs+0x38>
 150:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
 154:	588f           	addql #4,%sp
 156:	4e75           	rts
 158:	7020           	moveq #32,%d0
 15a:	2f00           	movel %d0,%sp@-
 15c:	4e94           	jsr %a4@
 15e:	4878 0020      	pea 20 <ex_tabs+0x20>
 162:	4e94           	jsr %a4@
 164:	2f2b 0004      	movel %a3@(4),%sp@-
 168:	4e95           	jsr %a5@
 16a:	4fef 000c      	lea %sp@(12),%sp
 16e:	4a80           	tstl %d0
 170:	6690           	bnes 102 <ex_tabs+0x102>
 172:	206b 0004      	moveal %a3@(4),%a0
 176:	4878 0001      	pea 1 <ex_tabs+0x1>
 17a:	4878 0401      	pea 401 <ex_tabs+0x401>
 17e:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
 184:	2f28 0064      	movel %a0@(100),%sp@-
 188:	2f08           	movel %a0,%sp@-
 18a:	2047           	moveal %d7,%a0
 18c:	4e90           	jsr %a0@
 18e:	4fef 0014      	lea %sp@(20),%sp
 192:	2f39 0000 0000 	movel 0 <ex_tabs>,%sp@-
 198:	4eb9 0000 0000 	jsr 0 <ex_tabs>
 19e:	4e96           	jsr %fp@
 1a0:	2043           	moveal %d3,%a0
 1a2:	4e90           	jsr %a0@
 1a4:	266b 000c      	moveal %a3@(12),%a3
 1a8:	588f           	addql #4,%sp
 1aa:	b6fc 0000      	cmpaw #0,%a3
 1ae:	6600 ff00      	bnew b0 <ex_tabs+0xb0>
 1b2:	6088           	bras 13c <ex_tabs+0x13c>
 1b4:	703e           	moveq #62,%d0
 1b6:	6000 ff16      	braw ce <ex_tabs+0xce>
 1ba:	2679 0000 0000 	moveal 0 <ex_tabs>,%a3
 1c0:	6000 feda      	braw 9c <ex_tabs+0x9c>

Disassembly of section .text.get_tabpage_arg:

00000000 <get_tabpage_arg>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	48e7 181c      	moveml %d3-%d4/%a3-%a5,%sp@-
   8:	286e 0008      	moveal %fp@(8),%a4
   c:	262c 0014      	movel %a4@(20),%d3
  10:	2a54           	moveal %a4@,%a5
  12:	bafc 0000      	cmpaw #0,%a5
  16:	6700 0090      	beqw a8 <get_tabpage_arg+0xa8>
  1a:	4a15           	tstb %a5@
  1c:	6700 008a      	beqw a8 <get_tabpage_arg+0xa8>
  20:	2d4d fffc      	movel %a5,%fp@(-4)
  24:	1015           	moveb %a5@,%d0
  26:	0c00 002d      	cmpib #45,%d0
  2a:	6700 027e      	beqw 2aa <get_tabpage_arg+0x2aa>
  2e:	0c00 002b      	cmpib #43,%d0
  32:	6700 011c      	beqw 150 <get_tabpage_arg+0x150>
  36:	486e fffc      	pea %fp@(-4)
  3a:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
  40:	2800           	movel %d0,%d4
  42:	206e fffc      	moveal %fp@(-4),%a0
  46:	7200           	moveq #0,%d1
  48:	1210           	moveb %a0@,%d1
  4a:	367c ffdc      	moveaw #-36,%a3
  4e:	d7c1           	addal %d1,%a3
  50:	7024           	moveq #36,%d0
  52:	b081           	cmpl %d1,%d0
  54:	6608           	bnes 5e <get_tabpage_arg+0x5e>
  56:	7400           	moveq #0,%d2
  58:	1428 0001      	moveb %a0@(1),%d2
  5c:	2642           	moveal %d2,%a3
  5e:	588f           	addql #4,%sp
  60:	b6fc 0000      	cmpaw #0,%a3
  64:	6600 0274      	bnew 2da <get_tabpage_arg+0x2da>
  68:	2079 0000 0000 	moveal 0 <get_tabpage_arg>,%a0
  6e:	2248           	moveal %a0,%a1
  70:	b0fc 0000      	cmpaw #0,%a0
  74:	6700 0168      	beqw 1de <get_tabpage_arg+0x1de>
  78:	528b           	addql #1,%a3
  7a:	2251           	moveal %a1@,%a1
  7c:	b2fc 0000      	cmpaw #0,%a1
  80:	66f6           	bnes 78 <get_tabpage_arg+0x78>
  82:	b0fc 0000      	cmpaw #0,%a0
  86:	6700 0160      	beqw 1e8 <get_tabpage_arg+0x1e8>
  8a:	7000           	moveq #0,%d0
  8c:	5280           	addql #1,%d0
  8e:	2050           	moveal %a0@,%a0
  90:	b0fc 0000      	cmpaw #0,%a0
  94:	66f6           	bnes 8c <get_tabpage_arg+0x8c>
  96:	b08b           	cmpl %a3,%d0
  98:	6d00 014e      	bltw 1e8 <get_tabpage_arg+0x1e8>
  9c:	200b           	movel %a3,%d0
  9e:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
  a4:	4e5e           	unlk %fp
  a6:	4e75           	rts
  a8:	4aac 0024      	tstl %a4@(36)
  ac:	6f28           	bles d6 <get_tabpage_arg+0xd6>
  ae:	266c 002c      	moveal %a4@(44),%a3
  b2:	0c83 0000 01e7 	cmpil #487,%d3
  b8:	6700 018e      	beqw 248 <get_tabpage_arg+0x248>
  bc:	b6fc 0000      	cmpaw #0,%a3
  c0:	66da           	bnes 9c <get_tabpage_arg+0x9c>
  c2:	297c 0000 0000 	movel #0,%a4@(104)
  c8:	0068 
  ca:	200b           	movel %a3,%d0
  cc:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
  d2:	4e5e           	unlk %fp
  d4:	4e75           	rts
  d6:	0c83 0000 01e7 	cmpil #487,%d3
  dc:	6748           	beqs 126 <get_tabpage_arg+0x126>
  de:	0c83 0000 01e9 	cmpil #489,%d3
  e4:	6600 01de      	bnew 2c4 <get_tabpage_arg+0x2c4>
  e8:	2f39 0000 0000 	movel 0 <get_tabpage_arg>,%sp@-
  ee:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
  f4:	2640           	moveal %d0,%a3
  f6:	528b           	addql #1,%a3
  f8:	2079 0000 0000 	moveal 0 <get_tabpage_arg>,%a0
  fe:	588f           	addql #4,%sp
 100:	7000           	moveq #0,%d0
 102:	b0fc 0000      	cmpaw #0,%a0
 106:	670a           	beqs 112 <get_tabpage_arg+0x112>
 108:	5280           	addql #1,%d0
 10a:	2050           	moveal %a0@,%a0
 10c:	b0fc 0000      	cmpaw #0,%a0
 110:	66f6           	bnes 108 <get_tabpage_arg+0x108>
 112:	b08b           	cmpl %a3,%d0
 114:	6c86           	bges 9c <get_tabpage_arg+0x9c>
 116:	367c 0001      	moveaw #1,%a3
 11a:	200b           	movel %a3,%d0
 11c:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
 122:	4e5e           	unlk %fp
 124:	4e75           	rts
 126:	2079 0000 0000 	moveal 0 <get_tabpage_arg>,%a0
 12c:	97cb           	subal %a3,%a3
 12e:	b0fc 0000      	cmpaw #0,%a0
 132:	6700 ff68      	beqw 9c <get_tabpage_arg+0x9c>
 136:	528b           	addql #1,%a3
 138:	2050           	moveal %a0@,%a0
 13a:	b0fc 0000      	cmpaw #0,%a0
 13e:	6700 ff5c      	beqw 9c <get_tabpage_arg+0x9c>
 142:	528b           	addql #1,%a3
 144:	2050           	moveal %a0@,%a0
 146:	b0fc 0000      	cmpaw #0,%a0
 14a:	66ea           	bnes 136 <get_tabpage_arg+0x136>
 14c:	6000 ff4e      	braw 9c <get_tabpage_arg+0x9c>
 150:	528d           	addql #1,%a5
 152:	2d4d fffc      	movel %a5,%fp@(-4)
 156:	486e fffc      	pea %fp@(-4)
 15a:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 160:	2640           	moveal %d0,%a3
 162:	588f           	addql #4,%sp
 164:	7801           	moveq #1,%d4
 166:	1015           	moveb %a5@,%d0
 168:	6700 01d6      	beqw 340 <get_tabpage_arg+0x340>
 16c:	206e fffc      	moveal %fp@(-4),%a0
 170:	bbc8           	cmpal %a0,%a5
 172:	6700 00a4      	beqw 218 <get_tabpage_arg+0x218>
 176:	0c00 002d      	cmpib #45,%d0
 17a:	6700 009c      	beqw 218 <get_tabpage_arg+0x218>
 17e:	4a10           	tstb %a0@
 180:	6600 0096      	bnew 218 <get_tabpage_arg+0x218>
 184:	b6fc 0000      	cmpaw #0,%a3
 188:	6700 008e      	beqw 218 <get_tabpage_arg+0x218>
 18c:	2f0b           	movel %a3,%sp@-
 18e:	2f04           	movel %d4,%sp@-
 190:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 196:	508f           	addql #8,%sp
 198:	2640           	moveal %d0,%a3
 19a:	2f39 0000 0000 	movel 0 <get_tabpage_arg>,%sp@-
 1a0:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 1a6:	d7c0           	addal %d0,%a3
 1a8:	588f           	addql #4,%sp
 1aa:	0c83 0000 01e7 	cmpil #487,%d3
 1b0:	6700 01aa      	beqw 35c <get_tabpage_arg+0x35c>
 1b4:	0c83 0000 01e7 	cmpil #487,%d3
 1ba:	56c0           	sne %d0
 1bc:	4880           	extw %d0
 1be:	48c0           	extl %d0
 1c0:	4480           	negl %d0
 1c2:	b08b           	cmpl %a3,%d0
 1c4:	6e22           	bgts 1e8 <get_tabpage_arg+0x1e8>
 1c6:	2079 0000 0000 	moveal 0 <get_tabpage_arg>,%a0
 1cc:	b0fc 0000      	cmpaw #0,%a0
 1d0:	6600 feb8      	bnew 8a <get_tabpage_arg+0x8a>
 1d4:	7000           	moveq #0,%d0
 1d6:	b08b           	cmpl %a3,%d0
 1d8:	6c00 fec2      	bgew 9c <get_tabpage_arg+0x9c>
 1dc:	600a           	bras 1e8 <get_tabpage_arg+0x1e8>
 1de:	0c83 0000 01e7 	cmpil #487,%d3
 1e4:	6700 feb6      	beqw 9c <get_tabpage_arg+0x9c>
 1e8:	2f14           	movel %a4@,%sp@-
 1ea:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 1f0:	4878 01e0      	pea 1e0 <get_tabpage_arg+0x1e0>
 1f4:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 1fa:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 200:	297c 0000 0000 	movel #0,%a4@(104)
 206:	0068 
 208:	4fef 0010      	lea %sp@(16),%sp
 20c:	200b           	movel %a3,%d0
 20e:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
 214:	4e5e           	unlk %fp
 216:	4e75           	rts
 218:	2f14           	movel %a4@,%sp@-
 21a:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 220:	4878 01e0      	pea 1e0 <get_tabpage_arg+0x1e0>
 224:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 22a:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 230:	4fef 0010      	lea %sp@(16),%sp
 234:	297c 0000 0000 	movel #0,%a4@(104)
 23a:	0068 
 23c:	200b           	movel %a3,%d0
 23e:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
 244:	4e5e           	unlk %fp
 246:	4e75           	rts
 248:	226c 0008      	moveal %a4@(8),%a1
 24c:	41e9 ffff      	lea %a1@(-1),%a0
 250:	246c 000c      	moveal %a4@(12),%a2
 254:	2212           	movel %a2@,%d1
 256:	1029 ffff      	moveb %a1@(-1),%d0
 25a:	b1c1           	cmpal %d1,%a0
 25c:	632e           	blss 28c <get_tabpage_arg+0x28c>
 25e:	1010           	moveb %a0@,%d0
 260:	0c00 0020      	cmpib #32,%d0
 264:	6716           	beqs 27c <get_tabpage_arg+0x27c>
 266:	0c00 0009      	cmpib #9,%d0
 26a:	6710           	beqs 27c <get_tabpage_arg+0x27c>
 26c:	7400           	moveq #0,%d2
 26e:	1400           	moveb %d0,%d2
 270:	2242           	moveal %d2,%a1
 272:	43e9 ffd0      	lea %a1@(-48),%a1
 276:	7409           	moveq #9,%d2
 278:	b489           	cmpl %a1,%d2
 27a:	6510           	bcss 28c <get_tabpage_arg+0x28c>
 27c:	2008           	movel %a0,%d0
 27e:	5380           	subql #1,%d0
 280:	b081           	cmpl %d1,%d0
 282:	6704           	beqs 288 <get_tabpage_arg+0x288>
 284:	2040           	moveal %d0,%a0
 286:	60d6           	bras 25e <get_tabpage_arg+0x25e>
 288:	1028 ffff      	moveb %a0@(-1),%d0
 28c:	0c00 002d      	cmpib #45,%d0
 290:	6600 fe0a      	bnew 9c <get_tabpage_arg+0x9c>
 294:	538b           	subql #1,%a3
 296:	b6fc 0000      	cmpaw #0,%a3
 29a:	6d00 fe26      	bltw c2 <get_tabpage_arg+0xc2>
 29e:	200b           	movel %a3,%d0
 2a0:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
 2a6:	4e5e           	unlk %fp
 2a8:	4e75           	rts
 2aa:	528d           	addql #1,%a5
 2ac:	2d4d fffc      	movel %a5,%fp@(-4)
 2b0:	486e fffc      	pea %fp@(-4)
 2b4:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 2ba:	2640           	moveal %d0,%a3
 2bc:	588f           	addql #4,%sp
 2be:	78ff           	moveq #-1,%d4
 2c0:	6000 fea4      	braw 166 <get_tabpage_arg+0x166>
 2c4:	2d79 0000 0000 	movel 0 <get_tabpage_arg>,%fp@(8)
 2ca:	0008 
 2cc:	4cee 3818 ffe8 	moveml %fp@(-24),%d3-%d4/%a3-%a5
 2d2:	4e5e           	unlk %fp
 2d4:	4ef9 0000 0000 	jmp 0 <get_tabpage_arg>
 2da:	7023           	moveq #35,%d0
 2dc:	b081           	cmpl %d1,%d0
 2de:	6630           	bnes 310 <get_tabpage_arg+0x310>
 2e0:	4a28 0001      	tstb %a0@(1)
 2e4:	662a           	bnes 310 <get_tabpage_arg+0x310>
 2e6:	2f39 0000 0000 	movel 0 <get_tabpage_arg>,%sp@-
 2ec:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 2f2:	2640           	moveal %d0,%a3
 2f4:	588f           	addql #4,%sp
 2f6:	4a80           	tstl %d0
 2f8:	6700 0098      	beqw 392 <get_tabpage_arg+0x392>
 2fc:	2f39 0000 0000 	movel 0 <get_tabpage_arg>,%sp@-
 302:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 308:	2640           	moveal %d0,%a3
 30a:	588f           	addql #4,%sp
 30c:	6000 fea6      	braw 1b4 <get_tabpage_arg+0x1b4>
 310:	b1cd           	cmpal %a5,%a0
 312:	6754           	beqs 368 <get_tabpage_arg+0x368>
 314:	0c15 002d      	cmpib #45,%a5@
 318:	674e           	beqs 368 <get_tabpage_arg+0x368>
 31a:	4a10           	tstb %a0@
 31c:	664a           	bnes 368 <get_tabpage_arg+0x368>
 31e:	2079 0000 0000 	moveal 0 <get_tabpage_arg>,%a0
 324:	7200           	moveq #0,%d1
 326:	b0fc 0000      	cmpaw #0,%a0
 32a:	670a           	beqs 336 <get_tabpage_arg+0x336>
 32c:	5281           	addql #1,%d1
 32e:	2050           	moveal %a0@,%a0
 330:	b0fc 0000      	cmpaw #0,%a0
 334:	66f6           	bnes 32c <get_tabpage_arg+0x32c>
 336:	b284           	cmpl %d4,%d1
 338:	6d2e           	blts 368 <get_tabpage_arg+0x368>
 33a:	2644           	moveal %d4,%a3
 33c:	6000 fe76      	braw 1b4 <get_tabpage_arg+0x1b4>
 340:	2644           	moveal %d4,%a3
 342:	2f39 0000 0000 	movel 0 <get_tabpage_arg>,%sp@-
 348:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 34e:	d7c0           	addal %d0,%a3
 350:	588f           	addql #4,%sp
 352:	0c83 0000 01e7 	cmpil #487,%d3
 358:	6600 fe5a      	bnew 1b4 <get_tabpage_arg+0x1b4>
 35c:	5284           	addql #1,%d4
 35e:	6600 fe54      	bnew 1b4 <get_tabpage_arg+0x1b4>
 362:	538b           	subql #1,%a3
 364:	6000 fe4e      	braw 1b4 <get_tabpage_arg+0x1b4>
 368:	2f14           	movel %a4@,%sp@-
 36a:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 370:	4878 01e0      	pea 1e0 <get_tabpage_arg+0x1e0>
 374:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 37a:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 380:	4fef 0010      	lea %sp@(16),%sp
 384:	2644           	moveal %d4,%a3
 386:	297c 0000 0000 	movel #0,%a4@(104)
 38c:	0068 
 38e:	6000 feac      	braw 23c <get_tabpage_arg+0x23c>
 392:	2f14           	movel %a4@,%sp@-
 394:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 39a:	4878 01e0      	pea 1e0 <get_tabpage_arg+0x1e0>
 39e:	4879 0000 0000 	pea 0 <get_tabpage_arg>
 3a4:	4eb9 0000 0000 	jsr 0 <get_tabpage_arg>
 3aa:	4fef 0010      	lea %sp@(16),%sp
 3ae:	297c 0000 0000 	movel #0,%a4@(104)
 3b4:	0068 
 3b6:	6000 fe84      	braw 23c <get_tabpage_arg+0x23c>

Disassembly of section .text.ex_tabmove:

00000000 <ex_tabmove>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2f0b           	movel %a3,%sp@-
   8:	4eb9 0000 0000 	jsr 0 <ex_tabmove>
   e:	588f           	addql #4,%sp
  10:	4aab 0068      	tstl %a3@(104)
  14:	6704           	beqs 1a <ex_tabmove+0x1a>
  16:	265f           	moveal %sp@+,%a3
  18:	4e75           	rts
  1a:	2f40 0008      	movel %d0,%sp@(8)
  1e:	265f           	moveal %sp@+,%a3
  20:	4ef9 0000 0000 	jmp 0 <ex_tabmove>

Disassembly of section .text.ex_syncbind:

00000000 <ex_syncbind>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	48e7 1e1c      	moveml %d3-%d6/%a3-%a5,%sp@-
   8:	2a79 0000 0000 	moveal 0 <ex_syncbind>,%a5
   e:	2a39 0000 0000 	movel 0 <ex_syncbind>,%d5
  14:	2c2d 001c      	movel %a5@(28),%d6
  18:	4eb9 0000 0000 	jsr 0 <ex_syncbind>
  1e:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  24:	4aa8 03ea      	tstl %a0@(1002)
  28:	6600 0122      	bnew 14c <ex_syncbind+0x14c>
  2c:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  32:	7601           	moveq #1,%d3
  34:	23c8 0000 0000 	movel %a0,0 <ex_syncbind>
  3a:	672a           	beqs 66 <ex_syncbind+0x66>
  3c:	49f9 0000 0000 	lea 0 <ex_syncbind>,%a4
  42:	47f9 0000 0000 	lea 0 <ex_syncbind>,%a3
  48:	283c 0000 0000 	movel #0,%d4
  4e:	4aa8 03ea      	tstl %a0@(1002)
  52:	6630           	bnes 84 <ex_syncbind+0x84>
  54:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  5a:	2068 000c      	moveal %a0@(12),%a0
  5e:	23c8 0000 0000 	movel %a0,0 <ex_syncbind>
  64:	66e8           	bnes 4e <ex_syncbind+0x4e>
  66:	23cd 0000 0000 	movel %a5,0 <ex_syncbind>
  6c:	23c5 0000 0000 	movel %d5,0 <ex_syncbind>
  72:	4aad 03ea      	tstl %a5@(1002)
  76:	6600 008e      	bnew 106 <ex_syncbind+0x106>
  7a:	4cee 3878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a5
  80:	4e5e           	unlk %fp
  82:	4e75           	rts
  84:	23e8 0004 0000 	movel %a0@(4),0 <ex_syncbind>
  8a:	0000 
  8c:	2228 00c4      	movel %a0@(196),%d1
  90:	2003           	movel %d3,%d0
  92:	9081           	subl %d1,%d0
  94:	4a80           	tstl %d0
  96:	6f3e           	bles d6 <ex_syncbind+0xd6>
  98:	4878 0001      	pea 1 <ex_syncbind+0x1>
  9c:	2f00           	movel %d0,%sp@-
  9e:	4eb9 0000 0000 	jsr 0 <ex_syncbind>
  a4:	508f           	addql #8,%sp
  a6:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  ac:	2143 0b48      	movel %d3,%a0@(2888)
  b0:	4878 000a      	pea a <ex_syncbind+0xa>
  b4:	4e94           	jsr %a4@
  b6:	4e93           	jsr %a3@
  b8:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  be:	117c 0001 02f4 	moveb #1,%a0@(756)
  c4:	588f           	addql #4,%sp
  c6:	2068 000c      	moveal %a0@(12),%a0
  ca:	23c8 0000 0000 	movel %a0,0 <ex_syncbind>
  d0:	6600 ff7c      	bnew 4e <ex_syncbind+0x4e>
  d4:	6090           	bras 66 <ex_syncbind+0x66>
  d6:	4878 0001      	pea 1 <ex_syncbind+0x1>
  da:	9283           	subl %d3,%d1
  dc:	2f01           	movel %d1,%sp@-
  de:	2044           	moveal %d4,%a0
  e0:	4e90           	jsr %a0@
  e2:	508f           	addql #8,%sp
  e4:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  ea:	2143 0b48      	movel %d3,%a0@(2888)
  ee:	4878 000a      	pea a <ex_syncbind+0xa>
  f2:	4e94           	jsr %a4@
  f4:	4e93           	jsr %a3@
  f6:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
  fc:	117c 0001 02f4 	moveb #1,%a0@(756)
 102:	588f           	addql #4,%sp
 104:	60c0           	bras c6 <ex_syncbind+0xc6>
 106:	7001           	moveq #1,%d0
 108:	23c0 0000 0000 	movel %d0,0 <ex_syncbind>
 10e:	4eb9 0000 0000 	jsr 0 <ex_syncbind>
 114:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
 11a:	bca8 001c      	cmpl %a0@(28),%d6
 11e:	6700 ff5a      	beqw 7a <ex_syncbind+0x7a>
 122:	3d7c 0f00 fffe 	movew #3840,%fp@(-2)
 128:	42a7           	clrl %sp@-
 12a:	4878 0001      	pea 1 <ex_syncbind+0x1>
 12e:	42a7           	clrl %sp@-
 130:	4878 ffff      	pea ffffffff <ex_syncbind+0xffffffff>
 134:	486e fffe      	pea %fp@(-2)
 138:	4eb9 0000 0000 	jsr 0 <ex_syncbind>
 13e:	4fef 0014      	lea %sp@(20),%sp
 142:	4cee 3878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a5
 148:	4e5e           	unlk %fp
 14a:	4e75           	rts
 14c:	2628 00c4      	movel %a0@(196),%d3
 150:	2679 0000 0000 	moveal 0 <ex_syncbind>,%a3
 156:	b6fc 0000      	cmpaw #0,%a3
 15a:	6700 ff0a      	beqw 66 <ex_syncbind+0x66>
 15e:	49f9 0000 0000 	lea 0 <ex_syncbind>,%a4
 164:	4aab 03ea      	tstl %a3@(1002)
 168:	6718           	beqs 182 <ex_syncbind+0x182>
 16a:	206b 0004      	moveal %a3@(4),%a0
 16e:	b0fc 0000      	cmpaw #0,%a0
 172:	670e           	beqs 182 <ex_syncbind+0x182>
 174:	2810           	movel %a0@,%d4
 176:	4e94           	jsr %a4@
 178:	2204           	movel %d4,%d1
 17a:	9280           	subl %d0,%d1
 17c:	b283           	cmpl %d3,%d1
 17e:	6c02           	bges 182 <ex_syncbind+0x182>
 180:	2601           	movel %d1,%d3
 182:	266b 000c      	moveal %a3@(12),%a3
 186:	b6fc 0000      	cmpaw #0,%a3
 18a:	66d8           	bnes 164 <ex_syncbind+0x164>
 18c:	2079 0000 0000 	moveal 0 <ex_syncbind>,%a0
 192:	4a83           	tstl %d3
 194:	6e00 fe9e      	bgtw 34 <ex_syncbind+0x34>
 198:	7601           	moveq #1,%d3
 19a:	6000 fe98      	braw 34 <ex_syncbind+0x34>

Disassembly of section .text.ex_stopinsert:

00000000 <ex_stopinsert>:
   0:	42b9 0000 0000 	clrl 0 <ex_stopinsert>
   6:	7001           	moveq #1,%d0
   8:	23c0 0000 0000 	movel %d0,0 <ex_stopinsert>
   e:	4ab9 0000 0000 	tstl 0 <ex_stopinsert>
  14:	6606           	bnes 1c <ex_stopinsert+0x1c>
  16:	4ef9 0000 0000 	jmp 0 <ex_stopinsert>
  1c:	42a7           	clrl %sp@-
  1e:	4878 9e03      	pea ffff9e03 <ex_stopinsert+0xffff9e03>
  22:	4eb9 0000 0000 	jsr 0 <ex_stopinsert>
  28:	508f           	addql #8,%sp
  2a:	4ef9 0000 0000 	jmp 0 <ex_stopinsert>

Disassembly of section .text.ex_startinsert:

00000000 <ex_startinsert>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2079 0000 0000 	moveal 0 <ex_startinsert>,%a0
   c:	2028 12a0      	movel %a0@(4768),%d0
  10:	80b9 0000 0000 	orl 0 <ex_startinsert>,%d0
  16:	6700 00ae      	beqw c6 <ex_startinsert+0xc6>
  1a:	4aab 0020      	tstl %a3@(32)
  1e:	6718           	beqs 38 <ex_startinsert+0x38>
  20:	2079 0000 0000 	moveal 0 <ex_startinsert>,%a0
  26:	4aa8 001c      	tstl %a0@(28)
  2a:	6606           	bnes 32 <ex_startinsert+0x32>
  2c:	7001           	moveq #1,%d0
  2e:	2140 001c      	movel %d0,%a0@(28)
  32:	4eb9 0000 0000 	jsr 0 <ex_startinsert>
  38:	0839 0004 0000 	btst #4,0 <ex_startinsert>
  3e:	0000 
  40:	6636           	bnes 78 <ex_startinsert+0x78>
  42:	202b 0014      	movel %a3@(20),%d0
  46:	222b 0020      	movel %a3@(32),%d1
  4a:	0c80 0000 01cc 	cmpil #460,%d0
  50:	672a           	beqs 7c <ex_startinsert+0x7c>
  52:	0c80 0000 01ce 	cmpil #462,%d0
  58:	6754           	beqs ae <ex_startinsert+0xae>
  5a:	7056           	moveq #86,%d0
  5c:	23c0 0000 0000 	movel %d0,0 <ex_startinsert>
  62:	4a81           	tstl %d1
  64:	660a           	bnes 70 <ex_startinsert+0x70>
  66:	2079 0000 0000 	moveal 0 <ex_startinsert>,%a0
  6c:	42a8 0028      	clrl %a0@(40)
  70:	4ab9 0000 0000 	tstl 0 <ex_startinsert>
  76:	661c           	bnes 94 <ex_startinsert+0x94>
  78:	265f           	moveal %sp@+,%a3
  7a:	4e75           	rts
  7c:	4a81           	tstl %d1
  7e:	661c           	bnes 9c <ex_startinsert+0x9c>
  80:	7069           	moveq #105,%d0
  82:	23c0 0000 0000 	movel %d0,0 <ex_startinsert>
  88:	2079 0000 0000 	moveal 0 <ex_startinsert>,%a0
  8e:	42a8 0028      	clrl %a0@(40)
  92:	60dc           	bras 70 <ex_startinsert+0x70>
  94:	265f           	moveal %sp@+,%a3
  96:	4ef9 0000 0000 	jmp 0 <ex_startinsert>
  9c:	7061           	moveq #97,%d0
  9e:	23c0 0000 0000 	movel %d0,0 <ex_startinsert>
  a4:	4ab9 0000 0000 	tstl 0 <ex_startinsert>
  aa:	67cc           	beqs 78 <ex_startinsert+0x78>
  ac:	60e6           	bras 94 <ex_startinsert+0x94>
  ae:	7052           	moveq #82,%d0
  b0:	23c0 0000 0000 	movel %d0,0 <ex_startinsert>
  b6:	4a81           	tstl %d1
  b8:	66b6           	bnes 70 <ex_startinsert+0x70>
  ba:	2079 0000 0000 	moveal 0 <ex_startinsert>,%a0
  c0:	42a8 0028      	clrl %a0@(40)
  c4:	60aa           	bras 70 <ex_startinsert+0x70>
  c6:	2f7c 0000 0000 	movel #0,%sp@(8)
  cc:	0008 
  ce:	265f           	moveal %sp@+,%a3
  d0:	4ef9 0000 0000 	jmp 0 <ex_startinsert>

Disassembly of section .text.ex_stag:

00000000 <ex_stag>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	70ff           	moveq #-1,%d0
   6:	23c0 0000 0000 	movel %d0,0 <ex_stag>
   c:	23f9 0000 0000 	movel 0 <ex_stag>,0 <ex_stag>
  12:	0000 0000 
  16:	23f9 0000 0000 	movel 0 <ex_stag>,0 <ex_stag>
  1c:	0000 0000 
  20:	2228 0014      	movel %a0@(20),%d1
  24:	2001           	movel %d1,%d0
  26:	d081           	addl %d1,%d0
  28:	d080           	addl %d0,%d0
  2a:	d081           	addl %d1,%d0
  2c:	d080           	addl %d0,%d0
  2e:	d080           	addl %d0,%d0
  30:	43f9 0000 0000 	lea 0 <ex_stag>,%a1
  36:	2471 0800      	moveal %a1@(0,%d0:l),%a2
  3a:	102a 0002      	moveb %a2@(2),%d0
  3e:	0600 ffb2      	addib #-78,%d0
  42:	0c00 0025      	cmpib #37,%d0
  46:	624e           	bhis 96 <ex_stag+0x96>
  48:	0280 0000 00ff 	andil #255,%d0
  4e:	43f9 0000 0000 	lea 0 <ex_stag>,%a1
  54:	1031 0800      	moveb %a1@(0,%d0:l),%d0
  58:	4880           	extw %d0
  5a:	3240           	moveaw %d0,%a1
  5c:	0c2a 006c 0001 	cmpib #108,%a2@(1)
  62:	673e           	beqs a2 <ex_stag+0xa2>
  64:	2228 0020      	movel %a0@(32),%d1
  68:	4aa8 0024      	tstl %a0@(36)
  6c:	6f42           	bles b0 <ex_stag+0xb0>
  6e:	2028 002c      	movel %a0@(44),%d0
  72:	4878 0001      	pea 1 <ex_stag+0x1>
  76:	2f01           	movel %d1,%sp@-
  78:	2f00           	movel %d0,%sp@-
  7a:	2f09           	movel %a1,%sp@-
  7c:	2f10           	movel %a0@,%sp@-
  7e:	4eb9 0000 0000 	jsr 0 <ex_stag>
  84:	42b9 0000 0000 	clrl 0 <ex_stag>
  8a:	42b9 0000 0000 	clrl 0 <ex_stag>
  90:	4fef 0014      	lea %sp@(20),%sp
  94:	4e75           	rts
  96:	327c 0001      	moveaw #1,%a1
  9a:	0c2a 006c 0001 	cmpib #108,%a2@(1)
  a0:	66c2           	bnes 64 <ex_stag+0x64>
  a2:	327c 000b      	moveaw #11,%a1
  a6:	2228 0020      	movel %a0@(32),%d1
  aa:	4aa8 0024      	tstl %a0@(36)
  ae:	6ebe           	bgts 6e <ex_stag+0x6e>
  b0:	7001           	moveq #1,%d0
  b2:	4878 0001      	pea 1 <ex_stag+0x1>
  b6:	2f01           	movel %d1,%sp@-
  b8:	2f00           	movel %d0,%sp@-
  ba:	2f09           	movel %a1,%sp@-
  bc:	2f10           	movel %a0@,%sp@-
  be:	4eb9 0000 0000 	jsr 0 <ex_stag>
  c4:	42b9 0000 0000 	clrl 0 <ex_stag>
  ca:	42b9 0000 0000 	clrl 0 <ex_stag>
  d0:	4fef 0014      	lea %sp@(20),%sp
  d4:	4e75           	rts

Disassembly of section .text.ex_shell:

00000000 <ex_shell>:
   0:	42a7           	clrl %sp@-
   2:	42a7           	clrl %sp@-
   4:	4eb9 0000 0000 	jsr 0 <ex_shell>
   a:	508f           	addql #8,%sp
   c:	4e75           	rts

Disassembly of section .text.ex_behave:

00000000 <ex_behave>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	206f 000c      	moveal %sp@(12),%a0
   8:	2650           	moveal %a0@,%a3
   a:	4879 0000 0000 	pea 0 <ex_behave>
  10:	2f0b           	movel %a3,%sp@-
  12:	49f9 0000 0000 	lea 0 <ex_behave>,%a4
  18:	4e94           	jsr %a4@
  1a:	508f           	addql #8,%sp
  1c:	4a80           	tstl %d0
  1e:	676e           	beqs 8e <ex_behave+0x8e>
  20:	4879 0000 0000 	pea 0 <ex_behave>
  26:	2f0b           	movel %a3,%sp@-
  28:	4e94           	jsr %a4@
  2a:	508f           	addql #8,%sp
  2c:	4a80           	tstl %d0
  2e:	6600 00ba      	bnew ea <ex_behave+0xea>
  32:	42a7           	clrl %sp@-
  34:	4879 0000 0000 	pea 0 <ex_behave>
  3a:	42a7           	clrl %sp@-
  3c:	4879 0000 0000 	pea 0 <ex_behave>
  42:	47f9 0000 0000 	lea 0 <ex_behave>,%a3
  48:	4e93           	jsr %a3@
  4a:	42a7           	clrl %sp@-
  4c:	4879 0000 0000 	pea 0 <ex_behave>
  52:	42a7           	clrl %sp@-
  54:	4879 0000 0000 	pea 0 <ex_behave>
  5a:	4e93           	jsr %a3@
  5c:	4fef 001c      	lea %sp@(28),%sp
  60:	4297           	clrl %sp@
  62:	4879 0000 0000 	pea 0 <ex_behave>
  68:	42a7           	clrl %sp@-
  6a:	4879 0000 0000 	pea 0 <ex_behave>
  70:	4e93           	jsr %a3@
  72:	42a7           	clrl %sp@-
  74:	4879 0000 0000 	pea 0 <ex_behave>
  7a:	42a7           	clrl %sp@-
  7c:	4879 0000 0000 	pea 0 <ex_behave>
  82:	4e93           	jsr %a3@
  84:	4fef 0020      	lea %sp@(32),%sp
  88:	265f           	moveal %sp@+,%a3
  8a:	285f           	moveal %sp@+,%a4
  8c:	4e75           	rts
  8e:	42a7           	clrl %sp@-
  90:	4879 0000 0000 	pea 0 <ex_behave>
  96:	42a7           	clrl %sp@-
  98:	4879 0000 0000 	pea 0 <ex_behave>
  9e:	47f9 0000 0000 	lea 0 <ex_behave>,%a3
  a4:	4e93           	jsr %a3@
  a6:	42a7           	clrl %sp@-
  a8:	4879 0000 0000 	pea 0 <ex_behave>
  ae:	42a7           	clrl %sp@-
  b0:	4879 0000 0000 	pea 0 <ex_behave>
  b6:	4e93           	jsr %a3@
  b8:	4fef 001c      	lea %sp@(28),%sp
  bc:	4297           	clrl %sp@
  be:	4879 0000 0000 	pea 0 <ex_behave>
  c4:	42a7           	clrl %sp@-
  c6:	4879 0000 0000 	pea 0 <ex_behave>
  cc:	4e93           	jsr %a3@
  ce:	42a7           	clrl %sp@-
  d0:	4879 0000 0000 	pea 0 <ex_behave>
  d6:	42a7           	clrl %sp@-
  d8:	4879 0000 0000 	pea 0 <ex_behave>
  de:	4e93           	jsr %a3@
  e0:	4fef 0020      	lea %sp@(32),%sp
  e4:	265f           	moveal %sp@+,%a3
  e6:	285f           	moveal %sp@+,%a4
  e8:	4e75           	rts
  ea:	2f0b           	movel %a3,%sp@-
  ec:	4879 0000 0000 	pea 0 <ex_behave>
  f2:	4eb9 0000 0000 	jsr 0 <ex_behave>
  f8:	508f           	addql #8,%sp
  fa:	265f           	moveal %sp@+,%a3
  fc:	285f           	moveal %sp@+,%a4
  fe:	4e75           	rts

Disassembly of section .text.ex_rundo:

00000000 <ex_rundo>:
   0:	4fef ffe0      	lea %sp@(-32),%sp
   4:	2f0b           	movel %a3,%sp@-
   6:	47ef 0004      	lea %sp@(4),%a3
   a:	2f0b           	movel %a3,%sp@-
   c:	4eb9 0000 0000 	jsr 0 <ex_rundo>
  12:	42a7           	clrl %sp@-
  14:	2f0b           	movel %a3,%sp@-
  16:	206f 0034      	moveal %sp@(52),%a0
  1a:	2f10           	movel %a0@,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <ex_rundo>
  22:	4fef 0010      	lea %sp@(16),%sp
  26:	265f           	moveal %sp@+,%a3
  28:	4fef 0020      	lea %sp@(32),%sp
  2c:	4e75           	rts

Disassembly of section .text.ex_resize:

00000000 <ex_resize>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	286f 000c      	moveal %sp@(12),%a4
   8:	2679 0000 0000 	moveal 0 <ex_resize>,%a3
   e:	4aac 0024      	tstl %a4@(36)
  12:	6f1c           	bles 30 <ex_resize+0x30>
  14:	202c 002c      	movel %a4@(44),%d0
  18:	2079 0000 0000 	moveal 0 <ex_resize>,%a0
  1e:	2648           	moveal %a0,%a3
  20:	2068 000c      	moveal %a0@(12),%a0
  24:	b0fc 0000      	cmpaw #0,%a0
  28:	6706           	beqs 30 <ex_resize+0x30>
  2a:	5380           	subql #1,%d0
  2c:	4a80           	tstl %d0
  2e:	6eee           	bgts 1e <ex_resize+0x1e>
  30:	2f14           	movel %a4@,%sp@-
  32:	4eb9 0000 0000 	jsr 0 <ex_resize>
  38:	588f           	addql #4,%sp
  3a:	2054           	moveal %a4@,%a0
  3c:	1210           	moveb %a0@,%d1
  3e:	0839 0001 0000 	btst #1,0 <ex_resize>
  44:	0000 
  46:	672c           	beqs 74 <ex_resize+0x74>
  48:	0c01 002d      	cmpib #45,%d1
  4c:	6764           	beqs b2 <ex_resize+0xb2>
  4e:	0c01 002b      	cmpib #43,%d1
  52:	675e           	beqs b2 <ex_resize+0xb2>
  54:	4a80           	tstl %d0
  56:	660a           	bnes 62 <ex_resize+0x62>
  58:	4a01           	tstb %d1
  5a:	6606           	bnes 62 <ex_resize+0x62>
  5c:	203c 0000 270f 	movel #9999,%d0
  62:	2f0b           	movel %a3,%sp@-
  64:	2f00           	movel %d0,%sp@-
  66:	4eb9 0000 0000 	jsr 0 <ex_resize>
  6c:	508f           	addql #8,%sp
  6e:	265f           	moveal %sp@+,%a3
  70:	285f           	moveal %sp@+,%a4
  72:	4e75           	rts
  74:	0c01 002d      	cmpib #45,%d1
  78:	6726           	beqs a0 <ex_resize+0xa0>
  7a:	0c01 002b      	cmpib #43,%d1
  7e:	6720           	beqs a0 <ex_resize+0xa0>
  80:	4a80           	tstl %d0
  82:	660a           	bnes 8e <ex_resize+0x8e>
  84:	4a01           	tstb %d1
  86:	6606           	bnes 8e <ex_resize+0x8e>
  88:	203c 0000 270f 	movel #9999,%d0
  8e:	2f0b           	movel %a3,%sp@-
  90:	2f00           	movel %d0,%sp@-
  92:	4eb9 0000 0000 	jsr 0 <ex_resize>
  98:	508f           	addql #8,%sp
  9a:	265f           	moveal %sp@+,%a3
  9c:	285f           	moveal %sp@+,%a4
  9e:	4e75           	rts
  a0:	d0ab 0104      	addl %a3@(260),%d0
  a4:	2f0b           	movel %a3,%sp@-
  a6:	2f00           	movel %d0,%sp@-
  a8:	4eb9 0000 0000 	jsr 0 <ex_resize>
  ae:	508f           	addql #8,%sp
  b0:	60e8           	bras 9a <ex_resize+0x9a>
  b2:	d0ab 0124      	addl %a3@(292),%d0
  b6:	2f0b           	movel %a3,%sp@-
  b8:	2f00           	movel %d0,%sp@-
  ba:	4eb9 0000 0000 	jsr 0 <ex_resize>
  c0:	508f           	addql #8,%sp
  c2:	60aa           	bras 6e <ex_resize+0x6e>

Disassembly of section .text.ex_redrawtabline:

00000000 <ex_redrawtabline>:
   0:	2f04           	movel %d4,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	2839 0000 0000 	movel 0 <ex_redrawtabline>,%d4
   a:	42b9 0000 0000 	clrl 0 <ex_redrawtabline>
  10:	2639 0000 0000 	movel 0 <ex_redrawtabline>,%d3
  16:	42b9 0000 0000 	clrl 0 <ex_redrawtabline>
  1c:	4eb9 0000 0000 	jsr 0 <ex_redrawtabline>
  22:	23c4 0000 0000 	movel %d4,0 <ex_redrawtabline>
  28:	23c3 0000 0000 	movel %d3,0 <ex_redrawtabline>
  2e:	261f           	movel %sp@+,%d3
  30:	281f           	movel %sp@+,%d4
  32:	4ef9 0000 0000 	jmp 0 <ex_redrawtabline>

Disassembly of section .text.ex_redrawstatus:

00000000 <ex_redrawstatus>:
   0:	2f04           	movel %d4,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	206f 000c      	moveal %sp@(12),%a0
   8:	4aa8 0020      	tstl %a0@(32)
   c:	6700 00a0      	beqw ae <ex_redrawstatus+0xae>
  10:	4eb9 0000 0000 	jsr 0 <ex_redrawstatus>
  16:	7001           	moveq #1,%d0
  18:	23c0 0000 0000 	movel %d0,0 <ex_redrawstatus>
  1e:	7008           	moveq #8,%d0
  20:	c0b9 0000 0000 	andl 0 <ex_redrawstatus>,%d0
  26:	4ab9 0000 0000 	tstl 0 <ex_redrawstatus>
  2c:	6748           	beqs 76 <ex_redrawstatus+0x76>
  2e:	4a80           	tstl %d0
  30:	6600 0086      	bnew b8 <ex_redrawstatus+0xb8>
  34:	2839 0000 0000 	movel 0 <ex_redrawstatus>,%d4
  3a:	42b9 0000 0000 	clrl 0 <ex_redrawstatus>
  40:	2639 0000 0000 	movel 0 <ex_redrawstatus>,%d3
  46:	42b9 0000 0000 	clrl 0 <ex_redrawstatus>
  4c:	2039 0000 0000 	movel 0 <ex_redrawstatus>,%d0
  52:	6702           	beqs 56 <ex_redrawstatus+0x56>
  54:	7014           	moveq #20,%d0
  56:	2f00           	movel %d0,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <ex_redrawstatus>
  5e:	588f           	addql #4,%sp
  60:	23c4 0000 0000 	movel %d4,0 <ex_redrawstatus>
  66:	23c3 0000 0000 	movel %d3,0 <ex_redrawstatus>
  6c:	261f           	movel %sp@+,%d3
  6e:	281f           	movel %sp@+,%d4
  70:	4ef9 0000 0000 	jmp 0 <ex_redrawstatus>
  76:	2839 0000 0000 	movel 0 <ex_redrawstatus>,%d4
  7c:	42b9 0000 0000 	clrl 0 <ex_redrawstatus>
  82:	2639 0000 0000 	movel 0 <ex_redrawstatus>,%d3
  88:	42b9 0000 0000 	clrl 0 <ex_redrawstatus>
  8e:	4a80           	tstl %d0
  90:	67ba           	beqs 4c <ex_redrawstatus+0x4c>
  92:	4eb9 0000 0000 	jsr 0 <ex_redrawstatus>
  98:	23c4 0000 0000 	movel %d4,0 <ex_redrawstatus>
  9e:	23c3 0000 0000 	movel %d3,0 <ex_redrawstatus>
  a4:	261f           	movel %sp@+,%d3
  a6:	281f           	movel %sp@+,%d4
  a8:	4ef9 0000 0000 	jmp 0 <ex_redrawstatus>
  ae:	4eb9 0000 0000 	jsr 0 <ex_redrawstatus>
  b4:	6000 ff60      	braw 16 <ex_redrawstatus+0x16>
  b8:	261f           	movel %sp@+,%d3
  ba:	281f           	movel %sp@+,%d4
  bc:	4e75           	rts

Disassembly of section .text.ex_redo:

00000000 <ex_redo>:
   0:	7001           	moveq #1,%d0
   2:	2f40 0004      	movel %d0,%sp@(4)
   6:	4ef9 0000 0000 	jmp 0 <ex_redo>

Disassembly of section .text.ex_recover:

00000000 <ex_recover>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	7001           	moveq #1,%d0
   8:	23c0 0000 0000 	movel %d0,0 <ex_recover>
   e:	4ab9 0000 0000 	tstl 0 <ex_recover>
  14:	6748           	beqs 5e <ex_recover+0x5e>
  16:	7203           	moveq #3,%d1
  18:	4aab 0020      	tstl %a3@(32)
  1c:	56c0           	sne %d0
  1e:	4880           	extw %d0
  20:	48c0           	extl %d0
  22:	4480           	negl %d0
  24:	d080           	addl %d0,%d0
  26:	d080           	addl %d0,%d0
  28:	8081           	orl %d1,%d0
  2a:	7210           	moveq #16,%d1
  2c:	8280           	orl %d0,%d1
  2e:	2f01           	movel %d1,%sp@-
  30:	2f39 0000 0000 	movel 0 <ex_recover>,%sp@-
  36:	4eb9 0000 0000 	jsr 0 <ex_recover>
  3c:	508f           	addql #8,%sp
  3e:	4a80           	tstl %d0
  40:	6612           	bnes 54 <ex_recover+0x54>
  42:	2053           	moveal %a3@,%a0
  44:	4a10           	tstb %a0@
  46:	661a           	bnes 62 <ex_recover+0x62>
  48:	4878 0001      	pea 1 <ex_recover+0x1>
  4c:	4eb9 0000 0000 	jsr 0 <ex_recover>
  52:	588f           	addql #4,%sp
  54:	42b9 0000 0000 	clrl 0 <ex_recover>
  5a:	265f           	moveal %sp@+,%a3
  5c:	4e75           	rts
  5e:	7202           	moveq #2,%d1
  60:	60b6           	bras 18 <ex_recover+0x18>
  62:	4878 0001      	pea 1 <ex_recover+0x1>
  66:	42a7           	clrl %sp@-
  68:	2f08           	movel %a0,%sp@-
  6a:	2f39 0000 0000 	movel 0 <ex_recover>,%sp@-
  70:	4eb9 0000 0000 	jsr 0 <ex_recover>
  76:	4fef 0010      	lea %sp@(16),%sp
  7a:	5380           	subql #1,%d0
  7c:	67ca           	beqs 48 <ex_recover+0x48>
  7e:	42b9 0000 0000 	clrl 0 <ex_recover>
  84:	265f           	moveal %sp@+,%a3
  86:	4e75           	rts

Disassembly of section .text.ex_read:

00000000 <ex_read>:
   0:	48e7 1810      	moveml %d3-%d4/%a3,%sp@-
   4:	266f 0010      	moveal %sp@(16),%a3
   8:	2079 0000 0000 	moveal 0 <ex_read>,%a0
   e:	2628 0014      	movel %a0@(20),%d3
  12:	4aab 0044      	tstl %a3@(68)
  16:	662e           	bnes 46 <ex_read+0x46>
  18:	206b 002c      	moveal %a3@(44),%a0
  1c:	4868 0001      	pea %a0@(1)
  20:	2f08           	movel %a0,%sp@-
  22:	4eb9 0000 0000 	jsr 0 <ex_read>
  28:	508f           	addql #8,%sp
  2a:	4a80           	tstl %d0
  2c:	6712           	beqs 40 <ex_read+0x40>
  2e:	2053           	moveal %a3@,%a0
  30:	4a10           	tstb %a0@
  32:	6630           	bnes 64 <ex_read+0x64>
  34:	4eb9 0000 0000 	jsr 0 <ex_read>
  3a:	4a80           	tstl %d0
  3c:	6600 011a      	bnew 158 <ex_read+0x158>
  40:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  44:	4e75           	rts
  46:	4878 0001      	pea 1 <ex_read+0x1>
  4a:	42a7           	clrl %sp@-
  4c:	42a7           	clrl %sp@-
  4e:	2f0b           	movel %a3,%sp@-
  50:	4878 0001      	pea 1 <ex_read+0x1>
  54:	4eb9 0000 0000 	jsr 0 <ex_read>
  5a:	4fef 0014      	lea %sp@(20),%sp
  5e:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  62:	4e75           	rts
  64:	4878 0061      	pea 61 <ex_read+0x61>
  68:	2f39 0000 0000 	movel 0 <ex_read>,%sp@-
  6e:	4eb9 0000 0000 	jsr 0 <ex_read>
  74:	508f           	addql #8,%sp
  76:	4a80           	tstl %d0
  78:	6714           	beqs 8e <ex_read+0x8e>
  7a:	2013           	movel %a3@,%d0
  7c:	4878 0001      	pea 1 <ex_read+0x1>
  80:	2f00           	movel %d0,%sp@-
  82:	2f00           	movel %d0,%sp@-
  84:	4eb9 0000 0000 	jsr 0 <ex_read>
  8a:	4fef 000c      	lea %sp@(12),%sp
  8e:	42a7           	clrl %sp@-
  90:	2f0b           	movel %a3,%sp@-
  92:	2f3c 7fff ffff 	movel #2147483647,%sp@-
  98:	42a7           	clrl %sp@-
  9a:	2f2b 002c      	movel %a3@(44),%sp@-
  9e:	42a7           	clrl %sp@-
  a0:	2f13           	movel %a3@,%sp@-
  a2:	4eb9 0000 0000 	jsr 0 <ex_read>
  a8:	4fef 001c      	lea %sp@(28),%sp
  ac:	5380           	subql #1,%d0
  ae:	6600 0086      	bnew 136 <ex_read+0x136>
  b2:	7801           	moveq #1,%d4
  b4:	c883           	andl %d3,%d4
  b6:	0803 0000      	btst #0,%d3
  ba:	676a           	beqs 126 <ex_read+0x126>
  bc:	4ab9 0000 0000 	tstl 0 <ex_read>
  c2:	6762           	beqs 126 <ex_read+0x126>
  c4:	4aab 002c      	tstl %a3@(44)
  c8:	6608           	bnes d2 <ex_read+0xd2>
  ca:	2079 0000 0000 	moveal 0 <ex_read>,%a0
  d0:	2810           	movel %a0@,%d4
  d2:	2f04           	movel %d4,%sp@-
  d4:	4eb9 0000 0000 	jsr 0 <ex_read>
  da:	588f           	addql #4,%sp
  dc:	2040           	moveal %d0,%a0
  de:	4a10           	tstb %a0@
  e0:	6644           	bnes 126 <ex_read+0x126>
  e2:	4878 0001      	pea 1 <ex_read+0x1>
  e6:	2f04           	movel %d4,%sp@-
  e8:	4eb9 0000 0000 	jsr 0 <ex_read>
  ee:	508f           	addql #8,%sp
  f0:	5380           	subql #1,%d0
  f2:	6632           	bnes 126 <ex_read+0x126>
  f4:	2f04           	movel %d4,%sp@-
  f6:	4eb9 0000 0000 	jsr 0 <ex_read>
  fc:	2079 0000 0000 	moveal 0 <ex_read>,%a0
 102:	2028 001c      	movel %a0@(28),%d0
 106:	588f           	addql #4,%sp
 108:	7201           	moveq #1,%d1
 10a:	b280           	cmpl %d0,%d1
 10c:	6c0a           	bges 118 <ex_read+0x118>
 10e:	b880           	cmpl %d0,%d4
 110:	6e06           	bgts 118 <ex_read+0x118>
 112:	5380           	subql #1,%d0
 114:	2140 001c      	movel %d0,%a0@(28)
 118:	4878 0001      	pea 1 <ex_read+0x1>
 11c:	2f04           	movel %d4,%sp@-
 11e:	4eb9 0000 0000 	jsr 0 <ex_read>
 124:	508f           	addql #8,%sp
 126:	700a           	moveq #10,%d0
 128:	2f40 0010      	movel %d0,%sp@(16)
 12c:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
 130:	4ef9 0000 0000 	jmp 0 <ex_read>
 136:	4eb9 0000 0000 	jsr 0 <ex_read>
 13c:	4a80           	tstl %d0
 13e:	6600 ff00      	bnew 40 <ex_read+0x40>
 142:	2f13           	movel %a3@,%sp@-
 144:	4879 0000 0000 	pea 0 <ex_read>
 14a:	4eb9 0000 0000 	jsr 0 <ex_read>
 150:	508f           	addql #8,%sp
 152:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
 156:	4e75           	rts
 158:	2079 0000 0000 	moveal 0 <ex_read>,%a0
 15e:	42a7           	clrl %sp@-
 160:	2f0b           	movel %a3,%sp@-
 162:	2f3c 7fff ffff 	movel #2147483647,%sp@-
 168:	42a7           	clrl %sp@-
 16a:	2f2b 002c      	movel %a3@(44),%sp@-
 16e:	2f28 0064      	movel %a0@(100),%sp@-
 172:	2f28 005c      	movel %a0@(92),%sp@-
 176:	4eb9 0000 0000 	jsr 0 <ex_read>
 17c:	4fef 001c      	lea %sp@(28),%sp
 180:	5380           	subql #1,%d0
 182:	6700 ff2e      	beqw b2 <ex_read+0xb2>
 186:	60ae           	bras 136 <ex_read+0x136>

Disassembly of section .text.ex_cquit:

00000000 <ex_cquit>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	4aa8 0024      	tstl %a0@(36)
   8:	6f0e           	bles 18 <ex_cquit+0x18>
   a:	2028 002c      	movel %a0@(44),%d0
   e:	2f40 0004      	movel %d0,%sp@(4)
  12:	4ef9 0000 0000 	jmp 0 <ex_cquit>
  18:	7001           	moveq #1,%d0
  1a:	2f40 0004      	movel %d0,%sp@(4)
  1e:	4ef9 0000 0000 	jmp 0 <ex_cquit>

Disassembly of section .text.ex_put:

00000000 <ex_put>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	202b 002c      	movel %a3@(44),%d0
   a:	660a           	bnes 16 <ex_put+0x16>
   c:	7001           	moveq #1,%d0
   e:	2740 002c      	movel %d0,%a3@(44)
  12:	2740 0020      	movel %d0,%a3@(32)
  16:	2079 0000 0000 	moveal 0 <ex_put>,%a0
  1c:	2140 001c      	movel %d0,%a0@(28)
  20:	4eb9 0000 0000 	jsr 0 <ex_put>
  26:	4aab 0020      	tstl %a3@(32)
  2a:	6720           	beqs 4c <ex_put+0x4c>
  2c:	70ff           	moveq #-1,%d0
  2e:	4878 000c      	pea c <ex_put+0xc>
  32:	4878 0001      	pea 1 <ex_put+0x1>
  36:	2f00           	movel %d0,%sp@-
  38:	42a7           	clrl %sp@-
  3a:	2f2b 004c      	movel %a3@(76),%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_put>
  44:	4fef 0014      	lea %sp@(20),%sp
  48:	265f           	moveal %sp@+,%a3
  4a:	4e75           	rts
  4c:	7001           	moveq #1,%d0
  4e:	4878 000c      	pea c <ex_put+0xc>
  52:	4878 0001      	pea 1 <ex_put+0x1>
  56:	2f00           	movel %d0,%sp@-
  58:	42a7           	clrl %sp@-
  5a:	2f2b 004c      	movel %a3@(76),%sp@-
  5e:	4eb9 0000 0000 	jsr 0 <ex_put>
  64:	4fef 0014      	lea %sp@(20),%sp
  68:	265f           	moveal %sp@+,%a3
  6a:	4e75           	rts

Disassembly of section .text.ex_iput:

00000000 <ex_iput>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	202b 002c      	movel %a3@(44),%d0
   a:	660a           	bnes 16 <ex_iput+0x16>
   c:	7001           	moveq #1,%d0
   e:	2740 002c      	movel %d0,%a3@(44)
  12:	2740 0020      	movel %d0,%a3@(32)
  16:	2079 0000 0000 	moveal 0 <ex_iput>,%a0
  1c:	2140 001c      	movel %d0,%a0@(28)
  20:	4eb9 0000 0000 	jsr 0 <ex_iput>
  26:	4aab 0020      	tstl %a3@(32)
  2a:	6720           	beqs 4c <ex_iput+0x4c>
  2c:	70ff           	moveq #-1,%d0
  2e:	4878 000d      	pea d <ex_iput+0xd>
  32:	4878 0001      	pea 1 <ex_iput+0x1>
  36:	2f00           	movel %d0,%sp@-
  38:	42a7           	clrl %sp@-
  3a:	2f2b 004c      	movel %a3@(76),%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_iput>
  44:	4fef 0014      	lea %sp@(20),%sp
  48:	265f           	moveal %sp@+,%a3
  4a:	4e75           	rts
  4c:	7001           	moveq #1,%d0
  4e:	4878 000d      	pea d <ex_iput+0xd>
  52:	4878 0001      	pea 1 <ex_iput+0x1>
  56:	2f00           	movel %d0,%sp@-
  58:	42a7           	clrl %sp@-
  5a:	2f2b 004c      	movel %a3@(76),%sp@-
  5e:	4eb9 0000 0000 	jsr 0 <ex_iput>
  64:	4fef 0014      	lea %sp@(20),%sp
  68:	265f           	moveal %sp@+,%a3
  6a:	4e75           	rts

Disassembly of section .text.ex_preserve:

00000000 <ex_preserve>:
   0:	2079 0000 0000 	moveal 0 <ex_preserve>,%a0
   6:	0068 0100 0052 	oriw #256,%a0@(82)
   c:	4878 0001      	pea 1 <ex_preserve+0x1>
  10:	2f08           	movel %a0,%sp@-
  12:	4eb9 0000 0000 	jsr 0 <ex_preserve>
  18:	508f           	addql #8,%sp
  1a:	4e75           	rts

Disassembly of section .text.ex_popup:

00000000 <ex_popup>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2f28 0020      	movel %a0@(32),%sp@-
   8:	2f10           	movel %a0@,%sp@-
   a:	4eb9 0000 0000 	jsr 0 <ex_popup>
  10:	508f           	addql #8,%sp
  12:	4e75           	rts

Disassembly of section .text.back_to_current_window:

00000000 <back_to_current_window>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	b7f9 0000 0000 	cmpal 0 <back_to_current_window>,%a3
   c:	6714           	beqs 22 <back_to_current_window+0x22>
   e:	2f0b           	movel %a3,%sp@-
  10:	4eb9 0000 0000 	jsr 0 <back_to_current_window>
  16:	588f           	addql #4,%sp
  18:	4a80           	tstl %d0
  1a:	6632           	bnes 4e <back_to_current_window+0x4e>
  1c:	2679 0000 0000 	moveal 0 <back_to_current_window>,%a3
  22:	4aab 014e      	tstl %a3@(334)
  26:	660a           	bnes 32 <back_to_current_window+0x32>
  28:	42b9 0000 0000 	clrl 0 <back_to_current_window>
  2e:	265f           	moveal %sp@+,%a3
  30:	4e75           	rts
  32:	4878 0001      	pea 1 <back_to_current_window+0x1>
  36:	2f39 0000 0000 	movel 0 <back_to_current_window>,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <back_to_current_window>
  42:	508f           	addql #8,%sp
  44:	42b9 0000 0000 	clrl 0 <back_to_current_window>
  4a:	265f           	moveal %sp@+,%a3
  4c:	4e75           	rts
  4e:	4eb9 0000 0000 	jsr 0 <back_to_current_window>
  54:	4878 000a      	pea a <back_to_current_window+0xa>
  58:	4eb9 0000 0000 	jsr 0 <back_to_current_window>
  5e:	4878 0001      	pea 1 <back_to_current_window+0x1>
  62:	2f0b           	movel %a3,%sp@-
  64:	4eb9 0000 0000 	jsr 0 <back_to_current_window>
  6a:	4fef 000c      	lea %sp@(12),%sp
  6e:	42b9 0000 0000 	clrl 0 <back_to_current_window>
  74:	265f           	moveal %sp@+,%a3
  76:	4e75           	rts

Disassembly of section .text.ex_win_close:

00000000 <ex_win_close>:
   0:	4fef fff4      	lea %sp@(-12),%sp
   4:	48e7 1c1e      	moveml %d3-%d5/%a3-%fp,%sp@-
   8:	2a2f 002c      	movel %sp@(44),%d5
   c:	266f 0030      	moveal %sp@(48),%a3
  10:	282f 0034      	movel %sp@(52),%d4
  14:	286b 0004      	moveal %a3@(4),%a4
  18:	2f0b           	movel %a3,%sp@-
  1a:	4eb9 0000 0000 	jsr 0 <ex_win_close>
  20:	588f           	addql #4,%sp
  22:	4a80           	tstl %d0
  24:	6666           	bnes 8c <ex_win_close+0x8c>
  26:	4878 0052      	pea 52 <ex_win_close+0x52>
  2a:	4eb9 0000 0000 	jsr 0 <ex_win_close>
  30:	2600           	movel %d0,%d3
  32:	588f           	addql #4,%sp
  34:	670a           	beqs 40 <ex_win_close+0x40>
  36:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
  3a:	4fef 000c      	lea %sp@(12),%sp
  3e:	4e75           	rts
  40:	2f0c           	movel %a4,%sp@-
  42:	4df9 0000 0000 	lea 0 <ex_win_close>,%fp
  48:	4e96           	jsr %fp@
  4a:	588f           	addql #4,%sp
  4c:	4a80           	tstl %d0
  4e:	6708           	beqs 58 <ex_win_close+0x58>
  50:	7001           	moveq #1,%d0
  52:	b0ac 004c      	cmpl %a4@(76),%d0
  56:	6c70           	bges c8 <ex_win_close+0xc8>
  58:	4bf9 0000 0000 	lea 0 <ex_win_close>,%a5
  5e:	4a84           	tstl %d4
  60:	6740           	beqs a2 <ex_win_close+0xa2>
  62:	2f0c           	movel %a4,%sp@-
  64:	4e95           	jsr %a5@
  66:	588f           	addql #4,%sp
  68:	4a80           	tstl %d0
  6a:	57c3           	seq %d3
  6c:	4883           	extw %d3
  6e:	48c3           	extl %d3
  70:	4483           	negl %d3
  72:	2f44 0034      	movel %d4,%sp@(52)
  76:	2f43 0030      	movel %d3,%sp@(48)
  7a:	2f4b 002c      	movel %a3,%sp@(44)
  7e:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
  82:	4fef 000c      	lea %sp@(12),%sp
  86:	4ef9 0000 0000 	jmp 0 <ex_win_close>
  8c:	2f7c 0000 0000 	movel #0,%sp@(44)
  92:	002c 
  94:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
  98:	4fef 000c      	lea %sp@(12),%sp
  9c:	4ef9 0000 0000 	jmp 0 <ex_win_close>
  a2:	2f0c           	movel %a4,%sp@-
  a4:	4e95           	jsr %a5@
  a6:	588f           	addql #4,%sp
  a8:	4a80           	tstl %d0
  aa:	57c3           	seq %d3
  ac:	4883           	extw %d3
  ae:	48c3           	extl %d3
  b0:	4483           	negl %d3
  b2:	2f43 0030      	movel %d3,%sp@(48)
  b6:	2f4b 002c      	movel %a3,%sp@(44)
  ba:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
  be:	4fef 000c      	lea %sp@(12),%sp
  c2:	4ef9 0000 0000 	jmp 0 <ex_win_close>
  c8:	2f0c           	movel %a4,%sp@-
  ca:	4bf9 0000 0000 	lea 0 <ex_win_close>,%a5
  d0:	4e95           	jsr %a5@
  d2:	8085           	orl %d5,%d0
  d4:	588f           	addql #4,%sp
  d6:	665a           	bnes 132 <ex_win_close+0x132>
  d8:	707f           	moveq #127,%d0
  da:	4600           	notb %d0
  dc:	c0b9 0000 0000 	andl 0 <ex_win_close>,%d0
  e2:	80b9 0000 0000 	orl 0 <ex_win_close>,%d0
  e8:	6768           	beqs 152 <ex_win_close+0x152>
  ea:	4ab9 0000 0000 	tstl 0 <ex_win_close>
  f0:	6760           	beqs 152 <ex_win_close+0x152>
  f2:	2f0c           	movel %a4,%sp@-
  f4:	7620           	moveq #32,%d3
  f6:	d68f           	addl %sp,%d3
  f8:	2f03           	movel %d3,%sp@-
  fa:	4eb9 0000 0000 	jsr 0 <ex_win_close>
 100:	42a7           	clrl %sp@-
 102:	2f0c           	movel %a4,%sp@-
 104:	4eb9 0000 0000 	jsr 0 <ex_win_close>
 10a:	2f03           	movel %d3,%sp@-
 10c:	4eb9 0000 0000 	jsr 0 <ex_win_close>
 112:	4fef 0014      	lea %sp@(20),%sp
 116:	4a80           	tstl %d0
 118:	6700 ff44      	beqw 5e <ex_win_close+0x5e>
 11c:	2f0c           	movel %a4,%sp@-
 11e:	4e96           	jsr %fp@
 120:	588f           	addql #4,%sp
 122:	4a80           	tstl %d0
 124:	6600 ff10      	bnew 36 <ex_win_close+0x36>
 128:	4a84           	tstl %d4
 12a:	6600 ff36      	bnew 62 <ex_win_close+0x62>
 12e:	6000 ff72      	braw a2 <ex_win_close+0xa2>
 132:	4a84           	tstl %d4
 134:	6700 ff7c      	beqw b2 <ex_win_close+0xb2>
 138:	2f44 0034      	movel %d4,%sp@(52)
 13c:	2f43 0030      	movel %d3,%sp@(48)
 140:	2f4b 002c      	movel %a3,%sp@(44)
 144:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
 148:	4fef 000c      	lea %sp@(12),%sp
 14c:	4ef9 0000 0000 	jmp 0 <ex_win_close>
 152:	4cdf 7838      	moveml %sp@+,%d3-%d5/%a3-%fp
 156:	4fef 000c      	lea %sp@(12),%sp
 15a:	4ef9 0000 0000 	jmp 0 <ex_win_close>

Disassembly of section .text.ex_pclose:

00000000 <ex_pclose>:
   0:	226f 0004      	moveal %sp@(4),%a1
   4:	2079 0000 0000 	moveal 0 <ex_pclose>,%a0
   a:	b0fc 0000      	cmpaw #0,%a0
   e:	6710           	beqs 20 <ex_pclose+0x20>
  10:	4aa8 03b2      	tstl %a0@(946)
  14:	6610           	bnes 26 <ex_pclose+0x26>
  16:	2068 000c      	moveal %a0@(12),%a0
  1a:	b0fc 0000      	cmpaw #0,%a0
  1e:	66f0           	bnes 10 <ex_pclose+0x10>
  20:	4ef9 0000 0000 	jmp 0 <ex_pclose>
  26:	42a7           	clrl %sp@-
  28:	2f08           	movel %a0,%sp@-
  2a:	2f29 0020      	movel %a1@(32),%sp@-
  2e:	4eb9 0000 0000 	jsr 0 <ex_pclose>
  34:	4fef 000c      	lea %sp@(12),%sp
  38:	4e75           	rts

Disassembly of section .text.ex_print:

00000000 <ex_print>:
   0:	48e7 001e      	moveml %a3-%fp,%sp@-
   4:	266f 0014      	moveal %sp@(20),%a3
   8:	2079 0000 0000 	moveal 0 <ex_print>,%a0
   e:	0828 0000 0017 	btst #0,%a0@(23)
  14:	6600 00a0      	bnew b6 <ex_print+0xb6>
  18:	2039 0000 0000 	movel 0 <ex_print>,%d0
  1e:	49f9 0000 0000 	lea 0 <ex_print>,%a4
  24:	6654           	bnes 7a <ex_print+0x7a>
  26:	4df9 0000 0000 	lea 0 <ex_print>,%fp
  2c:	4bf9 0000 0000 	lea 0 <ex_print>,%a5
  32:	222b 0014      	movel %a3@(20),%d1
  36:	202b 0034      	movel %a3@(52),%d0
  3a:	7401           	moveq #1,%d2
  3c:	0c81 0000 00e5 	cmpil #229,%d1
  42:	676a           	beqs ae <ex_print+0xae>
  44:	c480           	andl %d0,%d2
  46:	0c81 0000 0147 	cmpil #327,%d1
  4c:	6658           	bnes a6 <ex_print+0xa6>
  4e:	7001           	moveq #1,%d0
  50:	2f02           	movel %d2,%sp@-
  52:	2f00           	movel %d0,%sp@-
  54:	2f2b 0028      	movel %a3@(40),%sp@-
  58:	4e94           	jsr %a4@
  5a:	202b 0028      	movel %a3@(40),%d0
  5e:	5280           	addql #1,%d0
  60:	2740 0028      	movel %d0,%a3@(40)
  64:	4fef 000c      	lea %sp@(12),%sp
  68:	b0ab 002c      	cmpl %a3@(44),%d0
  6c:	6e0c           	bgts 7a <ex_print+0x7a>
  6e:	4e96           	jsr %fp@
  70:	4e95           	jsr %a5@
  72:	2039 0000 0000 	movel 0 <ex_print>,%d0
  78:	67b8           	beqs 32 <ex_print+0x32>
  7a:	4eb9 0000 0000 	jsr 0 <ex_print>
  80:	2079 0000 0000 	moveal 0 <ex_print>,%a0
  86:	216b 002c 001c 	movel %a3@(44),%a0@(28)
  8c:	4878 0006      	pea 6 <ex_print+0x6>
  90:	4eb9 0000 0000 	jsr 0 <ex_print>
  96:	588f           	addql #4,%sp
  98:	7001           	moveq #1,%d0
  9a:	23c0 0000 0000 	movel %d0,0 <ex_print>
  a0:	4cdf 7800      	moveml %sp@+,%a3-%fp
  a4:	4e75           	rts
  a6:	0c81 0000 0249 	cmpil #585,%d1
  ac:	67a0           	beqs 4e <ex_print+0x4e>
  ae:	e288           	lsrl #1,%d0
  b0:	7201           	moveq #1,%d1
  b2:	c081           	andl %d1,%d0
  b4:	609a           	bras 50 <ex_print+0x50>
  b6:	4879 0000 0000 	pea 0 <ex_print>
  bc:	4eb9 0000 0000 	jsr 0 <ex_print>
  c2:	588f           	addql #4,%sp
  c4:	7001           	moveq #1,%d0
  c6:	23c0 0000 0000 	movel %d0,0 <ex_print>
  cc:	4cdf 7800      	moveml %sp@+,%a3-%fp
  d0:	4e75           	rts

Disassembly of section .text.ex_highlight:

00000000 <ex_highlight>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2053           	moveal %a3@,%a0
   8:	4a10           	tstb %a0@
   a:	660c           	bnes 18 <ex_highlight+0x18>
   c:	226b 0008      	moveal %a3@(8),%a1
  10:	0c29 0021 0002 	cmpib #33,%a1@(2)
  16:	6716           	beqs 2e <ex_highlight+0x2e>
  18:	42a7           	clrl %sp@-
  1a:	2f2b 0020      	movel %a3@(32),%sp@-
  1e:	2f08           	movel %a0,%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_highlight>
  26:	4fef 000c      	lea %sp@(12),%sp
  2a:	265f           	moveal %sp@+,%a3
  2c:	4e75           	rts
  2e:	4879 0000 0000 	pea 0 <ex_highlight>
  34:	4eb9 0000 0000 	jsr 0 <ex_highlight>
  3a:	2053           	moveal %a3@,%a0
  3c:	588f           	addql #4,%sp
  3e:	42a7           	clrl %sp@-
  40:	2f2b 0020      	movel %a3@(32),%sp@-
  44:	2f08           	movel %a0,%sp@-
  46:	4eb9 0000 0000 	jsr 0 <ex_highlight>
  4c:	4fef 000c      	lea %sp@(12),%sp
  50:	265f           	moveal %sp@+,%a3
  52:	4e75           	rts

Disassembly of section .text.ex_goto:

00000000 <ex_goto>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2f68 002c 0004 	movel %a0@(44),%sp@(4)
   a:	4ef9 0000 0000 	jmp 0 <ex_goto>

Disassembly of section .text.ex_folddo:

00000000 <ex_folddo>:
   0:	48e7 101c      	moveml %d3/%a3-%a5,%sp@-
   4:	266f 0014      	moveal %sp@(20),%a3
   8:	4eb9 0000 0000 	jsr 0 <ex_folddo>
   e:	262b 0028      	movel %a3@(40),%d3
  12:	b6ab 002c      	cmpl %a3@(44),%d3
  16:	6e34           	bgts 4c <ex_folddo+0x4c>
  18:	49f9 0000 0000 	lea 0 <ex_folddo>,%a4
  1e:	4bf9 0000 0000 	lea 0 <ex_folddo>,%a5
  24:	42a7           	clrl %sp@-
  26:	42a7           	clrl %sp@-
  28:	2f03           	movel %d3,%sp@-
  2a:	4e94           	jsr %a4@
  2c:	4fef 000c      	lea %sp@(12),%sp
  30:	0cab 0000 00b5 	cmpil #181,%a3@(20)
  36:	0014 
  38:	57c1           	seq %d1
  3a:	4881           	extw %d1
  3c:	48c1           	extl %d1
  3e:	4481           	negl %d1
  40:	b280           	cmpl %d0,%d1
  42:	6722           	beqs 66 <ex_folddo+0x66>
  44:	5283           	addql #1,%d3
  46:	b6ab 002c      	cmpl %a3@(44),%d3
  4a:	6fd8           	bles 24 <ex_folddo+0x24>
  4c:	2f13           	movel %a3@,%sp@-
  4e:	4eb9 0000 0000 	jsr 0 <ex_folddo>
  54:	4eb9 0000 0000 	jsr 0 <ex_folddo>
  5a:	588f           	addql #4,%sp
  5c:	4cdf 3808      	moveml %sp@+,%d3/%a3-%a5
  60:	4ef9 0000 0000 	jmp 0 <ex_folddo>
  66:	2f03           	movel %d3,%sp@-
  68:	4e95           	jsr %a5@
  6a:	588f           	addql #4,%sp
  6c:	5283           	addql #1,%d3
  6e:	b6ab 002c      	cmpl %a3@(44),%d3
  72:	6fb0           	bles 24 <ex_folddo+0x24>
  74:	60d6           	bras 4c <ex_folddo+0x4c>

Disassembly of section .text.ex_foldopen:

00000000 <ex_foldopen>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	42a7           	clrl %sp@-
   6:	2f28 0020      	movel %a0@(32),%sp@-
   a:	0ca8 0000 00b6 	cmpil #182,%a0@(20)
  10:	0014 
  12:	57c0           	seq %d0
  14:	4880           	extw %d0
  16:	48c0           	extl %d0
  18:	4480           	negl %d0
  1a:	2f00           	movel %d0,%sp@-
  1c:	2f28 002c      	movel %a0@(44),%sp@-
  20:	2f28 0028      	movel %a0@(40),%sp@-
  24:	4eb9 0000 0000 	jsr 0 <ex_foldopen>
  2a:	4fef 0014      	lea %sp@(20),%sp
  2e:	4e75           	rts

Disassembly of section .text.call_findfunc:

00000000 <call_findfunc>:
   0:	4e56 ffc8      	linkw %fp,#-56
   4:	48e7 1e18      	moveml %d3-%d6/%a3-%a4,%sp@-
   8:	47f9 0000 0000 	lea 0 <call_findfunc>,%a3
   e:	2c13           	movel %a3@,%d6
  10:	2a39 0000 0000 	movel 0 <call_findfunc>,%d5
  16:	2839 0000 0000 	movel 0 <call_findfunc>,%d4
  1c:	2639 0000 0000 	movel 0 <call_findfunc>,%d3
  22:	7007           	moveq #7,%d0
  24:	2d40 ffd6      	movel %d0,%fp@(-42)
  28:	2d6e 0008 ffdc 	movel %fp@(8),%fp@(-36)
  2e:	7203           	moveq #3,%d1
  30:	2d41 ffe4      	movel %d1,%fp@(-28)
  34:	2d6e 000c ffee 	movel %fp@(12),%fp@(-18)
  3a:	5bc0           	smi %d0
  3c:	4880           	extw %d0
  3e:	48c0           	extl %d0
  40:	2d40 ffea      	movel %d0,%fp@(-22)
  44:	42ae fff2      	clrl %fp@(-14)
  48:	52b9 0000 0000 	addql #1,0 <call_findfunc>
  4e:	4879 0000 0000 	pea 0 <call_findfunc>
  54:	4eb9 0000 0000 	jsr 0 <call_findfunc>
  5a:	2040           	moveal %d0,%a0
  5c:	588f           	addql #4,%sp
  5e:	4a80           	tstl %d0
  60:	6714           	beqs 76 <call_findfunc+0x76>
  62:	2698           	movel %a0@+,%a3@
  64:	23d8 0000 0000 	movel %a0@+,0 <call_findfunc>
  6a:	23d8 0000 0000 	movel %a0@+,0 <call_findfunc>
  70:	23d0 0000 0000 	movel %a0@,0 <call_findfunc>
  76:	2079 0000 0000 	moveal 0 <call_findfunc>,%a0
  7c:	2268 1214      	moveal %a0@(4628),%a1
  80:	4a11           	tstb %a1@
  82:	676e           	beqs f2 <call_findfunc+0xf2>
  84:	41e8 1218      	lea %a0@(4632),%a0
  88:	486e ffd6      	pea %fp@(-42)
  8c:	4878 0002      	pea 2 <call_findfunc+0x2>
  90:	49ee ffc8      	lea %fp@(-56),%a4
  94:	2f0c           	movel %a4,%sp@-
  96:	4878 ffff      	pea ffffffff <call_findfunc+0xffffffff>
  9a:	2f08           	movel %a0,%sp@-
  9c:	4eb9 0000 0000 	jsr 0 <call_findfunc>
  a2:	2686           	movel %d6,%a3@
  a4:	23c5 0000 0000 	movel %d5,0 <call_findfunc>
  aa:	23c4 0000 0000 	movel %d4,0 <call_findfunc>
  b0:	23c3 0000 0000 	movel %d3,0 <call_findfunc>
  b6:	53b9 0000 0000 	subql #1,0 <call_findfunc>
  bc:	4fef 0014      	lea %sp@(20),%sp
  c0:	5380           	subql #1,%d0
  c2:	6670           	bnes 134 <call_findfunc+0x134>
  c4:	700b           	moveq #11,%d0
  c6:	b0ae ffc8      	cmpl %fp@(-56),%d0
  ca:	6776           	beqs 142 <call_findfunc+0x142>
  cc:	4879 0000 0000 	pea 0 <call_findfunc>
  d2:	4eb9 0000 0000 	jsr 0 <call_findfunc>
  d8:	588f           	addql #4,%sp
  da:	7600           	moveq #0,%d3
  dc:	2f0c           	movel %a4,%sp@-
  de:	4eb9 0000 0000 	jsr 0 <call_findfunc>
  e4:	588f           	addql #4,%sp
  e6:	2003           	movel %d3,%d0
  e8:	4cee 1878 ffb0 	moveml %fp@(-80),%d3-%d6/%a3-%a4
  ee:	4e5e           	unlk %fp
  f0:	4e75           	rts
  f2:	41f9 0000 0000 	lea 0 <call_findfunc>,%a0
  f8:	486e ffd6      	pea %fp@(-42)
  fc:	4878 0002      	pea 2 <call_findfunc+0x2>
 100:	49ee ffc8      	lea %fp@(-56),%a4
 104:	2f0c           	movel %a4,%sp@-
 106:	4878 ffff      	pea ffffffff <call_findfunc+0xffffffff>
 10a:	2f08           	movel %a0,%sp@-
 10c:	4eb9 0000 0000 	jsr 0 <call_findfunc>
 112:	2686           	movel %d6,%a3@
 114:	23c5 0000 0000 	movel %d5,0 <call_findfunc>
 11a:	23c4 0000 0000 	movel %d4,0 <call_findfunc>
 120:	23c3 0000 0000 	movel %d3,0 <call_findfunc>
 126:	53b9 0000 0000 	subql #1,0 <call_findfunc>
 12c:	4fef 0014      	lea %sp@(20),%sp
 130:	5380           	subql #1,%d0
 132:	6790           	beqs c4 <call_findfunc+0xc4>
 134:	7600           	moveq #0,%d3
 136:	2003           	movel %d3,%d0
 138:	4cee 1878 ffb0 	moveml %fp@(-80),%d3-%d6/%a3-%a4
 13e:	4e5e           	unlk %fp
 140:	4e75           	rts
 142:	4eb9 0000 0000 	jsr 0 <call_findfunc>
 148:	2f00           	movel %d0,%sp@-
 14a:	42a7           	clrl %sp@-
 14c:	42a7           	clrl %sp@-
 14e:	2f2e ffce      	movel %fp@(-50),%sp@-
 152:	4eb9 0000 0000 	jsr 0 <call_findfunc>
 158:	2600           	movel %d0,%d3
 15a:	4fef 0010      	lea %sp@(16),%sp
 15e:	2f0c           	movel %a4,%sp@-
 160:	4eb9 0000 0000 	jsr 0 <call_findfunc>
 166:	588f           	addql #4,%sp
 168:	6000 ff7c      	braw e6 <call_findfunc+0xe6>

Disassembly of section .text.findfunc_find_file:

00000000 <findfunc_find_file>:
   0:	598f           	subql #4,%sp
   2:	48e7 1c18      	moveml %d3-%d5/%a3-%a4,%sp@-
   6:	282f 001c      	movel %sp@(28),%d4
   a:	286f 0024      	moveal %sp@(36),%a4
   e:	2644           	moveal %d4,%a3
  10:	d7ef 0020      	addal %sp@(32),%a3
  14:	1a13           	moveb %a3@,%d5
  16:	4213           	clrb %a3@
  18:	42a7           	clrl %sp@-
  1a:	2f04           	movel %d4,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  22:	2600           	movel %d0,%d3
  24:	2f00           	movel %d0,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  2c:	4fef 000c      	lea %sp@(12),%sp
  30:	4a80           	tstl %d0
  32:	6778           	beqs ac <findfunc_find_file+0xac>
  34:	b9c0           	cmpal %d0,%a4
  36:	6e00 0088      	bgtw c0 <findfunc_find_file+0xc0>
  3a:	486c ffff      	pea %a4@(-1)
  3e:	2f03           	movel %d3,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  46:	2040           	moveal %d0,%a0
  48:	508f           	addql #8,%sp
  4a:	4a80           	tstl %d0
  4c:	676e           	beqs bc <findfunc_find_file+0xbc>
  4e:	2028 0008      	movel %a0@(8),%d0
  52:	7207           	moveq #7,%d1
  54:	b280           	cmpl %d0,%d1
  56:	6742           	beqs 9a <findfunc_find_file+0x9a>
  58:	720c           	moveq #12,%d1
  5a:	b280           	cmpl %d0,%d1
  5c:	665e           	bnes bc <findfunc_find_file+0xbc>
  5e:	2028 000e      	movel %a0@(14),%d0
  62:	6758           	beqs bc <findfunc_find_file+0xbc>
  64:	4878 0001      	pea 1 <findfunc_find_file+0x1>
  68:	4879 0000 0000 	pea 0 <findfunc_find_file>
  6e:	2f00           	movel %d0,%sp@-
  70:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  76:	4fef 000c      	lea %sp@(12),%sp
  7a:	4a83           	tstl %d3
  7c:	6712           	beqs 90 <findfunc_find_file+0x90>
  7e:	2f03           	movel %d3,%sp@-
  80:	2f40 0018      	movel %d0,%sp@(24)
  84:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  8a:	588f           	addql #4,%sp
  8c:	202f 0014      	movel %sp@(20),%d0
  90:	1685           	moveb %d5,%a3@
  92:	4cdf 1838      	moveml %sp@+,%d3-%d5/%a3-%a4
  96:	588f           	addql #4,%sp
  98:	4e75           	rts
  9a:	2028 000e      	movel %a0@(14),%d0
  9e:	671c           	beqs bc <findfunc_find_file+0xbc>
  a0:	2f00           	movel %d0,%sp@-
  a2:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  a8:	588f           	addql #4,%sp
  aa:	60ce           	bras 7a <findfunc_find_file+0x7a>
  ac:	2f04           	movel %d4,%sp@-
  ae:	4879 0000 0000 	pea 0 <findfunc_find_file>
  b4:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  ba:	508f           	addql #8,%sp
  bc:	7000           	moveq #0,%d0
  be:	60ba           	bras 7a <findfunc_find_file+0x7a>
  c0:	2f04           	movel %d4,%sp@-
  c2:	4879 0000 0000 	pea 0 <findfunc_find_file>
  c8:	4eb9 0000 0000 	jsr 0 <findfunc_find_file>
  ce:	508f           	addql #8,%sp
  d0:	7000           	moveq #0,%d0
  d2:	60a6           	bras 7a <findfunc_find_file+0x7a>

Disassembly of section .text.ex_filetype:

00000000 <ex_filetype>:
   0:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   4:	206f 0014      	moveal %sp@(20),%a0
   8:	2650           	moveal %a0@,%a3
   a:	4a13           	tstb %a3@
   c:	6700 01d8      	beqw 1e6 <ex_filetype+0x1e6>
  10:	7800           	moveq #0,%d4
  12:	7600           	moveq #0,%d3
  14:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
  1a:	4878 0006      	pea 6 <ex_filetype+0x6>
  1e:	4879 0000 0000 	pea 0 <ex_filetype>
  24:	2f0b           	movel %a3,%sp@-
  26:	4e94           	jsr %a4@
  28:	4fef 000c      	lea %sp@(12),%sp
  2c:	4a80           	tstl %d0
  2e:	6700 00e8      	beqw 118 <ex_filetype+0x118>
  32:	4878 0006      	pea 6 <ex_filetype+0x6>
  36:	4879 0000 0000 	pea 0 <ex_filetype>
  3c:	2f0b           	movel %a3,%sp@-
  3e:	4e94           	jsr %a4@
  40:	4fef 000c      	lea %sp@(12),%sp
  44:	4a80           	tstl %d0
  46:	6700 00e4      	beqw 12c <ex_filetype+0x12c>
  4a:	0c13 006f      	cmpib #111,%a3@
  4e:	660a           	bnes 5a <ex_filetype+0x5a>
  50:	0c2b 006e 0001 	cmpib #110,%a3@(1)
  56:	6700 009e      	beqw f6 <ex_filetype+0xf6>
  5a:	4879 0000 0000 	pea 0 <ex_filetype>
  60:	2f0b           	movel %a3,%sp@-
  62:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
  68:	4e94           	jsr %a4@
  6a:	508f           	addql #8,%sp
  6c:	4a80           	tstl %d0
  6e:	6648           	bnes b8 <ex_filetype+0xb8>
  70:	1013           	moveb %a3@,%d0
  72:	0c00 006f      	cmpib #111,%d0
  76:	6708           	beqs 80 <ex_filetype+0x80>
  78:	4ab9 0000 0000 	tstl 0 <ex_filetype>
  7e:	662a           	bnes aa <ex_filetype+0xaa>
  80:	4878 0001      	pea 1 <ex_filetype+0x1>
  84:	4879 0000 0000 	pea 0 <ex_filetype>
  8a:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
  90:	4e94           	jsr %a4@
  92:	7001           	moveq #1,%d0
  94:	23c0 0000 0000 	movel %d0,0 <ex_filetype>
  9a:	508f           	addql #8,%sp
  9c:	4a83           	tstl %d3
  9e:	6600 00c4      	bnew 164 <ex_filetype+0x164>
  a2:	4a84           	tstl %d4
  a4:	6600 00da      	bnew 180 <ex_filetype+0x180>
  a8:	1013           	moveb %a3@,%d0
  aa:	0c00 0064      	cmpib #100,%d0
  ae:	6700 0090      	beqw 140 <ex_filetype+0x140>
  b2:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  b6:	4e75           	rts
  b8:	4879 0000 0000 	pea 0 <ex_filetype>
  be:	2f0b           	movel %a3,%sp@-
  c0:	4e94           	jsr %a4@
  c2:	508f           	addql #8,%sp
  c4:	4a80           	tstl %d0
  c6:	6600 0160      	bnew 228 <ex_filetype+0x228>
  ca:	4a83           	tstl %d3
  cc:	6600 00d4      	bnew 1a2 <ex_filetype+0x1a2>
  d0:	4a84           	tstl %d4
  d2:	6700 00f4      	beqw 1c8 <ex_filetype+0x1c8>
  d6:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
  dc:	4878 0001      	pea 1 <ex_filetype+0x1>
  e0:	4879 0000 0000 	pea 0 <ex_filetype>
  e6:	4e94           	jsr %a4@
  e8:	42b9 0000 0000 	clrl 0 <ex_filetype>
  ee:	508f           	addql #8,%sp
  f0:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  f4:	4e75           	rts
  f6:	4a2b 0002      	tstb %a3@(2)
  fa:	6700 ff74      	beqw 70 <ex_filetype+0x70>
  fe:	4879 0000 0000 	pea 0 <ex_filetype>
 104:	2f0b           	movel %a3,%sp@-
 106:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
 10c:	4e94           	jsr %a4@
 10e:	508f           	addql #8,%sp
 110:	4a80           	tstl %d0
 112:	66a4           	bnes b8 <ex_filetype+0xb8>
 114:	6000 ff5a      	braw 70 <ex_filetype+0x70>
 118:	486b 0006      	pea %a3@(6)
 11c:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 122:	2640           	moveal %d0,%a3
 124:	588f           	addql #4,%sp
 126:	7601           	moveq #1,%d3
 128:	6000 fef0      	braw 1a <ex_filetype+0x1a>
 12c:	486b 0006      	pea %a3@(6)
 130:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 136:	2640           	moveal %d0,%a3
 138:	588f           	addql #4,%sp
 13a:	7801           	moveq #1,%d4
 13c:	6000 fedc      	braw 1a <ex_filetype+0x1a>
 140:	42a7           	clrl %sp@-
 142:	4878 0001      	pea 1 <ex_filetype+0x1>
 146:	4879 0000 0000 	pea 0 <ex_filetype>
 14c:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 152:	4fef 000c      	lea %sp@(12),%sp
 156:	42af 0014      	clrl %sp@(20)
 15a:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
 15e:	4ef9 0000 0000 	jmp 0 <ex_filetype>
 164:	4878 0001      	pea 1 <ex_filetype+0x1>
 168:	4879 0000 0000 	pea 0 <ex_filetype>
 16e:	4e94           	jsr %a4@
 170:	7001           	moveq #1,%d0
 172:	23c0 0000 0000 	movel %d0,0 <ex_filetype>
 178:	508f           	addql #8,%sp
 17a:	4a84           	tstl %d4
 17c:	6700 ff2a      	beqw a8 <ex_filetype+0xa8>
 180:	4878 0001      	pea 1 <ex_filetype+0x1>
 184:	4879 0000 0000 	pea 0 <ex_filetype>
 18a:	4e94           	jsr %a4@
 18c:	7001           	moveq #1,%d0
 18e:	23c0 0000 0000 	movel %d0,0 <ex_filetype>
 194:	1013           	moveb %a3@,%d0
 196:	508f           	addql #8,%sp
 198:	0c00 0064      	cmpib #100,%d0
 19c:	6600 ff14      	bnew b2 <ex_filetype+0xb2>
 1a0:	609e           	bras 140 <ex_filetype+0x140>
 1a2:	4878 0001      	pea 1 <ex_filetype+0x1>
 1a6:	4879 0000 0000 	pea 0 <ex_filetype>
 1ac:	49f9 0000 0000 	lea 0 <ex_filetype>,%a4
 1b2:	4e94           	jsr %a4@
 1b4:	42b9 0000 0000 	clrl 0 <ex_filetype>
 1ba:	508f           	addql #8,%sp
 1bc:	4a84           	tstl %d4
 1be:	6600 ff1c      	bnew dc <ex_filetype+0xdc>
 1c2:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
 1c6:	4e75           	rts
 1c8:	4878 0001      	pea 1 <ex_filetype+0x1>
 1cc:	4879 0000 0000 	pea 0 <ex_filetype>
 1d2:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 1d8:	42b9 0000 0000 	clrl 0 <ex_filetype>
 1de:	508f           	addql #8,%sp
 1e0:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
 1e4:	4e75           	rts
 1e6:	2039 0000 0000 	movel 0 <ex_filetype>,%d0
 1ec:	4ab9 0000 0000 	tstl 0 <ex_filetype>
 1f2:	674a           	beqs 23e <ex_filetype+0x23e>
 1f4:	4a80           	tstl %d0
 1f6:	6700 00a0      	beqw 298 <ex_filetype+0x298>
 1fa:	223c 0000 0000 	movel #0,%d1
 200:	4ab9 0000 0000 	tstl 0 <ex_filetype>
 206:	6768           	beqs 270 <ex_filetype+0x270>
 208:	2001           	movel %d1,%d0
 20a:	2041           	moveal %d1,%a0
 20c:	2f01           	movel %d1,%sp@-
 20e:	2f00           	movel %d0,%sp@-
 210:	2f08           	movel %a0,%sp@-
 212:	4879 0000 0000 	pea 0 <ex_filetype>
 218:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 21e:	4fef 0010      	lea %sp@(16),%sp
 222:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
 226:	4e75           	rts
 228:	2f0b           	movel %a3,%sp@-
 22a:	4879 0000 0000 	pea 0 <ex_filetype>
 230:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 236:	508f           	addql #8,%sp
 238:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
 23c:	4e75           	rts
 23e:	223c 0000 0000 	movel #0,%d1
 244:	4ab9 0000 0000 	tstl 0 <ex_filetype>
 24a:	6724           	beqs 270 <ex_filetype+0x270>
 24c:	4a80           	tstl %d0
 24e:	6778           	beqs 2c8 <ex_filetype+0x2c8>
 250:	203c 0000 0000 	movel #0,%d0
 256:	2040           	moveal %d0,%a0
 258:	2f01           	movel %d1,%sp@-
 25a:	2f00           	movel %d0,%sp@-
 25c:	2f08           	movel %a0,%sp@-
 25e:	4879 0000 0000 	pea 0 <ex_filetype>
 264:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 26a:	4fef 0010      	lea %sp@(16),%sp
 26e:	60b2           	bras 222 <ex_filetype+0x222>
 270:	4a80           	tstl %d0
 272:	6732           	beqs 2a6 <ex_filetype+0x2a6>
 274:	203c 0000 0000 	movel #0,%d0
 27a:	41f9 0000 0000 	lea 0 <ex_filetype>,%a0
 280:	2f01           	movel %d1,%sp@-
 282:	2f00           	movel %d0,%sp@-
 284:	2f08           	movel %a0,%sp@-
 286:	4879 0000 0000 	pea 0 <ex_filetype>
 28c:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 292:	4fef 0010      	lea %sp@(16),%sp
 296:	608a           	bras 222 <ex_filetype+0x222>
 298:	223c 0000 0000 	movel #0,%d1
 29e:	4ab9 0000 0000 	tstl 0 <ex_filetype>
 2a4:	6622           	bnes 2c8 <ex_filetype+0x2c8>
 2a6:	203c 0000 0000 	movel #0,%d0
 2ac:	2040           	moveal %d0,%a0
 2ae:	2f01           	movel %d1,%sp@-
 2b0:	2f00           	movel %d0,%sp@-
 2b2:	2f08           	movel %a0,%sp@-
 2b4:	4879 0000 0000 	pea 0 <ex_filetype>
 2ba:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 2c0:	4fef 0010      	lea %sp@(16),%sp
 2c4:	6000 ff5c      	braw 222 <ex_filetype+0x222>
 2c8:	203c 0000 0000 	movel #0,%d0
 2ce:	41f9 0000 0000 	lea 0 <ex_filetype>,%a0
 2d4:	2f01           	movel %d1,%sp@-
 2d6:	2f00           	movel %d0,%sp@-
 2d8:	2f08           	movel %a0,%sp@-
 2da:	4879 0000 0000 	pea 0 <ex_filetype>
 2e0:	4eb9 0000 0000 	jsr 0 <ex_filetype>
 2e6:	4fef 0010      	lea %sp@(16),%sp
 2ea:	6000 ff36      	braw 222 <ex_filetype+0x222>

Disassembly of section .text.check_more:

00000000 <check_more>:
   0:	4fef fc18      	lea %sp@(-1000),%sp
   4:	2f04           	movel %d4,%sp@-
   6:	2f03           	movel %d3,%sp@-
   8:	2079 0000 0000 	moveal 0 <check_more>,%a0
   e:	2268 0318      	moveal %a0@(792),%a1
  12:	2611           	movel %a1@,%d3
  14:	2828 031c      	movel %a0@(796),%d4
  18:	4aaf 03f8      	tstl %sp@(1016)
  1c:	670e           	beqs 2c <check_more+0x2c>
  1e:	7601           	moveq #1,%d3
  20:	2003           	movel %d3,%d0
  22:	261f           	movel %sp@+,%d3
  24:	281f           	movel %sp@+,%d4
  26:	4fef 03e8      	lea %sp@(1000),%sp
  2a:	4e75           	rts
  2c:	4eb9 0000 0000 	jsr 0 <check_more>
  32:	4a80           	tstl %d0
  34:	67e8           	beqs 1e <check_more+0x1e>
  36:	2079 0000 0000 	moveal 0 <check_more>,%a0
  3c:	2068 0318      	moveal %a0@(792),%a0
  40:	7001           	moveq #1,%d0
  42:	b090           	cmpl %a0@,%d0
  44:	6cd8           	bges 1e <check_more+0x1e>
  46:	9684           	subl %d4,%d3
  48:	2003           	movel %d3,%d0
  4a:	5380           	subql #1,%d0
  4c:	2639 0000 0000 	movel 0 <check_more>,%d3
  52:	4a80           	tstl %d0
  54:	6fc8           	bles 1e <check_more+0x1e>
  56:	86b9 0000 0000 	orl 0 <check_more>,%d3
  5c:	66c0           	bnes 1e <check_more+0x1e>
  5e:	4aaf 03f4      	tstl %sp@(1012)
  62:	67bc           	beqs 20 <check_more+0x20>
  64:	727f           	moveq #127,%d1
  66:	4601           	notb %d1
  68:	c2b9 0000 0000 	andl 0 <check_more>,%d1
  6e:	82b9 0000 0000 	orl 0 <check_more>,%d1
  74:	6700 009c      	beqw 112 <check_more+0x112>
  78:	2079 0000 0000 	moveal 0 <check_more>,%a0
  7e:	4aa8 0064      	tstl %a0@(100)
  82:	6700 008e      	beqw 112 <check_more+0x112>
  86:	223c 0000 0000 	movel #0,%d1
  8c:	7401           	moveq #1,%d2
  8e:	b480           	cmpl %d0,%d2
  90:	6742           	beqs d4 <check_more+0xd4>
  92:	2f00           	movel %d0,%sp@-
  94:	2f01           	movel %d1,%sp@-
  96:	4878 03e8      	pea 3e8 <check_more+0x3e8>
  9a:	7614           	moveq #20,%d3
  9c:	d68f           	addl %sp,%d3
  9e:	2f03           	movel %d3,%sp@-
  a0:	4eb9 0000 0000 	jsr 0 <check_more>
  a6:	4878 0001      	pea 1 <check_more+0x1>
  aa:	2f03           	movel %d3,%sp@-
  ac:	42a7           	clrl %sp@-
  ae:	4878 0004      	pea 4 <check_more+0x4>
  b2:	4eb9 0000 0000 	jsr 0 <check_more>
  b8:	4fef 0020      	lea %sp@(32),%sp
  bc:	7202           	moveq #2,%d1
  be:	b280           	cmpl %d0,%d1
  c0:	57c3           	seq %d3
  c2:	4883           	extw %d3
  c4:	48c3           	extl %d3
  c6:	4483           	negl %d3
  c8:	2003           	movel %d3,%d0
  ca:	261f           	movel %sp@+,%d3
  cc:	281f           	movel %sp@+,%d4
  ce:	4fef 03e8      	lea %sp@(1000),%sp
  d2:	4e75           	rts
  d4:	223c 0000 0000 	movel #0,%d1
  da:	2f00           	movel %d0,%sp@-
  dc:	2f01           	movel %d1,%sp@-
  de:	4878 03e8      	pea 3e8 <check_more+0x3e8>
  e2:	7614           	moveq #20,%d3
  e4:	d68f           	addl %sp,%d3
  e6:	2f03           	movel %d3,%sp@-
  e8:	4eb9 0000 0000 	jsr 0 <check_more>
  ee:	4878 0001      	pea 1 <check_more+0x1>
  f2:	2f03           	movel %d3,%sp@-
  f4:	42a7           	clrl %sp@-
  f6:	4878 0004      	pea 4 <check_more+0x4>
  fa:	4eb9 0000 0000 	jsr 0 <check_more>
 100:	4fef 0020      	lea %sp@(32),%sp
 104:	7202           	moveq #2,%d1
 106:	b280           	cmpl %d0,%d1
 108:	57c3           	seq %d3
 10a:	4883           	extw %d3
 10c:	48c3           	extl %d3
 10e:	4483           	negl %d3
 110:	60b6           	bras c8 <check_more+0xc8>
 112:	7401           	moveq #1,%d2
 114:	223c 0000 0000 	movel #0,%d1
 11a:	b480           	cmpl %d0,%d2
 11c:	6706           	beqs 124 <check_more+0x124>
 11e:	223c 0000 0000 	movel #0,%d1
 124:	2f00           	movel %d0,%sp@-
 126:	2f01           	movel %d1,%sp@-
 128:	4eb9 0000 0000 	jsr 0 <check_more>
 12e:	7002           	moveq #2,%d0
 130:	23c0 0000 0000 	movel %d0,0 <check_more>
 136:	508f           	addql #8,%sp
 138:	2003           	movel %d3,%d0
 13a:	261f           	movel %sp@+,%d3
 13c:	281f           	movel %sp@+,%d4
 13e:	4fef 03e8      	lea %sp@(1000),%sp
 142:	4e75           	rts

Disassembly of section .text.ex_checkpath:

00000000 <ex_checkpath>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2028 0020      	movel %a0@(32),%d0
   8:	6730           	beqs 3a <ex_checkpath+0x3a>
   a:	7204           	moveq #4,%d1
   c:	42a7           	clrl %sp@-
   e:	2f00           	movel %d0,%sp@-
  10:	2f3c 7fff ffff 	movel #2147483647,%sp@-
  16:	4878 0001      	pea 1 <ex_checkpath+0x1>
  1a:	2f01           	movel %d1,%sp@-
  1c:	4878 0001      	pea 1 <ex_checkpath+0x1>
  20:	4878 0003      	pea 3 <ex_checkpath+0x3>
  24:	42a7           	clrl %sp@-
  26:	42a7           	clrl %sp@-
  28:	42a7           	clrl %sp@-
  2a:	42a7           	clrl %sp@-
  2c:	42a7           	clrl %sp@-
  2e:	4eb9 0000 0000 	jsr 0 <ex_checkpath>
  34:	4fef 0030      	lea %sp@(48),%sp
  38:	4e75           	rts
  3a:	7201           	moveq #1,%d1
  3c:	42a7           	clrl %sp@-
  3e:	2f00           	movel %d0,%sp@-
  40:	2f3c 7fff ffff 	movel #2147483647,%sp@-
  46:	4878 0001      	pea 1 <ex_checkpath+0x1>
  4a:	2f01           	movel %d1,%sp@-
  4c:	4878 0001      	pea 1 <ex_checkpath+0x1>
  50:	4878 0003      	pea 3 <ex_checkpath+0x3>
  54:	42a7           	clrl %sp@-
  56:	42a7           	clrl %sp@-
  58:	42a7           	clrl %sp@-
  5a:	42a7           	clrl %sp@-
  5c:	42a7           	clrl %sp@-
  5e:	4eb9 0000 0000 	jsr 0 <ex_checkpath>
  64:	4fef 0030      	lea %sp@(48),%sp
  68:	4e75           	rts

Disassembly of section .text.default_address:

00000000 <default_address>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	700a           	moveq #10,%d0
   6:	b0a8 0030      	cmpl %a0@(48),%d0
   a:	6500 00d2      	bcsw de <default_address+0xde>
   e:	2028 0030      	movel %a0@(48),%d0
  12:	d080           	addl %d0,%d0
  14:	303b 0806      	movew %pc@(1c <default_address+0x1c>,%d0:l),%d0
  18:	4efb 0002      	jmp %pc@(1c <default_address+0x1c>,%d0:w)
  1c:	001a 0040      	orib #64,%a2@+
  20:	006a 0034 0034 	oriw #52,%a2@(52)
  26:	0096 0016 0082 	oril #1441922,%fp@
  2c:	008c           	.short 0x008c
  2e:	0016 001a      	orib #26,%fp@
  32:	7001           	moveq #1,%d0
  34:	4e75           	rts
  36:	2079 0000 0000 	moveal 0 <default_address>,%a0
  3c:	2210           	movel %a0@,%d1
  3e:	2079 0000 0000 	moveal 0 <default_address>,%a0
  44:	2028 001c      	movel %a0@(28),%d0
  48:	b280           	cmpl %d0,%d1
  4a:	6ce8           	bges 34 <default_address+0x34>
  4c:	2001           	movel %d1,%d0
  4e:	4e75           	rts
  50:	2079 0000 0000 	moveal 0 <default_address>,%a0
  56:	2028 006e      	movel %a0@(110),%d0
  5a:	4e75           	rts
  5c:	2239 0000 0000 	movel 0 <default_address>,%d1
  62:	2079 0000 0000 	moveal 0 <default_address>,%a0
  68:	b0fc 0000      	cmpaw #0,%a0
  6c:	6770           	beqs de <default_address+0xde>
  6e:	7001           	moveq #1,%d0
  70:	b1c1           	cmpal %d1,%a0
  72:	67c0           	beqs 34 <default_address+0x34>
  74:	2068 000c      	moveal %a0@(12),%a0
  78:	b0fc 0000      	cmpaw #0,%a0
  7c:	67b6           	beqs 34 <default_address+0x34>
  7e:	5280           	addql #1,%d0
  80:	b1c1           	cmpal %d1,%a0
  82:	66f0           	bnes 74 <default_address+0x74>
  84:	4e75           	rts
  86:	2079 0000 0000 	moveal 0 <default_address>,%a0
  8c:	2268 0318      	moveal %a0@(792),%a1
  90:	2228 031c      	movel %a0@(796),%d1
  94:	5281           	addql #1,%d1
  96:	2011           	movel %a1@,%d0
  98:	b280           	cmpl %d0,%d1
  9a:	6db0           	blts 4c <default_address+0x4c>
  9c:	4e75           	rts
  9e:	2f48 0004      	movel %a0,%sp@(4)
  a2:	4ef9 0000 0000 	jmp 0 <default_address>
  a8:	2f48 0004      	movel %a0,%sp@(4)
  ac:	4ef9 0000 0000 	jmp 0 <default_address>
  b2:	2239 0000 0000 	movel 0 <default_address>,%d1
  b8:	2079 0000 0000 	moveal 0 <default_address>,%a0
  be:	b0fc 0000      	cmpaw #0,%a0
  c2:	671a           	beqs de <default_address+0xde>
  c4:	7001           	moveq #1,%d0
  c6:	b1c1           	cmpal %d1,%a0
  c8:	6700 ff6a      	beqw 34 <default_address+0x34>
  cc:	2050           	moveal %a0@,%a0
  ce:	b0fc 0000      	cmpaw #0,%a0
  d2:	6700 ff60      	beqw 34 <default_address+0x34>
  d6:	5280           	addql #1,%d0
  d8:	b1c1           	cmpal %d1,%a0
  da:	66f0           	bnes cc <default_address+0xcc>
  dc:	4e75           	rts
  de:	7000           	moveq #0,%d0
  e0:	4e75           	rts

Disassembly of section .text.invalid_range:

00000000 <invalid_range>:
   0:	48e7 1810      	moveml %d3-%d4/%a3,%sp@-
   4:	266f 0010      	moveal %sp@(16),%a3
   8:	202b 0028      	movel %a3@(40),%d0
   c:	6b56           	bmis 64 <invalid_range+0x64>
   e:	262b 002c      	movel %a3@(44),%d3
  12:	6b50           	bmis 64 <invalid_range+0x64>
  14:	b680           	cmpl %d0,%d3
  16:	6d4c           	blts 64 <invalid_range+0x64>
  18:	7401           	moveq #1,%d2
  1a:	c4ab 0018      	andl %a3@(24),%d2
  1e:	6776           	beqs 96 <invalid_range+0x96>
  20:	7208           	moveq #8,%d1
  22:	b2ab 0030      	cmpl %a3@(48),%d1
  26:	656e           	bcss 96 <invalid_range+0x96>
  28:	222b 0030      	movel %a3@(48),%d1
  2c:	d281           	addl %d1,%d1
  2e:	323b 1806      	movew %pc@(36 <invalid_range+0x36>,%d1:l),%d1
  32:	4efb 1002      	jmp %pc@(36 <invalid_range+0x36>,%d1:w)
  36:	003a           	.short 0x003a
  38:	007e           	.short 0x007e
  3a:	00a6 00c8 00e8 	oril #13107432,%fp@-
  40:	0012 0060      	orib #96,%a2@
  44:	0104           	btst %d0,%d4
  46:	0068 2079 0000 	oriw #8313,%a0@(0)
  4c:	0000 7000      	orib #0,%d0
  50:	b0fc 0000      	cmpaw #0,%a0
  54:	670a           	beqs 60 <invalid_range+0x60>
  56:	5280           	addql #1,%d0
  58:	2050           	moveal %a0@,%a0
  5a:	b0fc 0000      	cmpaw #0,%a0
  5e:	66f6           	bnes 56 <invalid_range+0x56>
  60:	b083           	cmpl %d3,%d0
  62:	6c32           	bges 96 <invalid_range+0x96>
  64:	203c 0000 0000 	movel #0,%d0
  6a:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  6e:	4e75           	rts
  70:	2079 0000 0000 	moveal 0 <invalid_range>,%a0
  76:	2210           	movel %a0@,%d1
  78:	202b 0014      	movel %a3@(20),%d0
  7c:	787c           	moveq #124,%d4
  7e:	b880           	cmpl %d0,%d4
  80:	670e           	beqs 90 <invalid_range+0x90>
  82:	747f           	moveq #127,%d2
  84:	b480           	cmpl %d0,%d2
  86:	57c0           	seq %d0
  88:	4880           	extw %d0
  8a:	48c0           	extl %d0
  8c:	2400           	movel %d0,%d2
  8e:	4482           	negl %d2
  90:	d481           	addl %d1,%d2
  92:	b483           	cmpl %d3,%d2
  94:	6dce           	blts 64 <invalid_range+0x64>
  96:	7000           	moveq #0,%d0
  98:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  9c:	4e75           	rts
  9e:	4a83           	tstl %d3
  a0:	66f4           	bnes 96 <invalid_range+0x96>
  a2:	4aab 0024      	tstl %a3@(36)
  a6:	66bc           	bnes 64 <invalid_range+0x64>
  a8:	203c 0000 0000 	movel #0,%d0
  ae:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  b2:	4e75           	rts
  b4:	2079 0000 0000 	moveal 0 <invalid_range>,%a0
  ba:	7000           	moveq #0,%d0
  bc:	b0fc 0000      	cmpaw #0,%a0
  c0:	679e           	beqs 60 <invalid_range+0x60>
  c2:	5280           	addql #1,%d0
  c4:	2068 000c      	moveal %a0@(12),%a0
  c8:	b0fc 0000      	cmpaw #0,%a0
  cc:	6792           	beqs 60 <invalid_range+0x60>
  ce:	5280           	addql #1,%d0
  d0:	2068 000c      	moveal %a0@(12),%a0
  d4:	b0fc 0000      	cmpaw #0,%a0
  d8:	66e8           	bnes c2 <invalid_range+0xc2>
  da:	6084           	bras 60 <invalid_range+0x60>
  dc:	2079 0000 0000 	moveal 0 <invalid_range>,%a0
  e2:	2068 0318      	moveal %a0@(792),%a0
  e6:	2210           	movel %a0@,%d1
  e8:	57c0           	seq %d0
  ea:	4880           	extw %d0
  ec:	3040           	moveaw %d0,%a0
  ee:	9288           	subl %a0,%d1
  f0:	b283           	cmpl %d3,%d1
  f2:	6ca2           	bges 96 <invalid_range+0x96>
  f4:	203c 0000 0000 	movel #0,%d0
  fa:	6000 ff6e      	braw 6a <invalid_range+0x6a>
  fe:	2079 0000 0000 	moveal 0 <invalid_range>,%a0
 104:	4aa8 0004      	tstl %a0@(4)
 108:	665a           	bnes 164 <invalid_range+0x164>
 10a:	2068 0044      	moveal %a0@(68),%a0
 10e:	b0fc 0000      	cmpaw #0,%a0
 112:	66f0           	bnes 104 <invalid_range+0x104>
 114:	203c 0000 0000 	movel #0,%d0
 11a:	6000 ff4e      	braw 6a <invalid_range+0x6a>
 11e:	4a80           	tstl %d0
 120:	6700 ff42      	beqw 64 <invalid_range+0x64>
 124:	4eb9 0000 0000 	jsr 0 <invalid_range>
 12a:	b083           	cmpl %d3,%d0
 12c:	6c00 ff68      	bgew 96 <invalid_range+0x96>
 130:	203c 0000 0000 	movel #0,%d0
 136:	6000 ff32      	braw 6a <invalid_range+0x6a>
 13a:	7801           	moveq #1,%d4
 13c:	b883           	cmpl %d3,%d4
 13e:	6700 ff56      	beqw 96 <invalid_range+0x96>
 142:	2f0b           	movel %a3,%sp@-
 144:	4eb9 0000 0000 	jsr 0 <invalid_range>
 14a:	588f           	addql #4,%sp
 14c:	b083           	cmpl %d3,%d0
 14e:	6d00 ff14      	bltw 64 <invalid_range+0x64>
 152:	4aab 002c      	tstl %a3@(44)
 156:	6c00 ff3e      	bgew 96 <invalid_range+0x96>
 15a:	203c 0000 0000 	movel #0,%d0
 160:	6000 ff08      	braw 6a <invalid_range+0x6a>
 164:	b0a8 006e      	cmpl %a0@(110),%d0
 168:	6d00 fefa      	bltw 64 <invalid_range+0x64>
 16c:	2079 0000 0000 	moveal 0 <invalid_range>,%a0
 172:	4aa8 0004      	tstl %a0@(4)
 176:	6614           	bnes 18c <invalid_range+0x18c>
 178:	2068 0048      	moveal %a0@(72),%a0
 17c:	b0fc 0000      	cmpaw #0,%a0
 180:	66f0           	bnes 172 <invalid_range+0x172>
 182:	203c 0000 0000 	movel #0,%d0
 188:	6000 fee0      	braw 6a <invalid_range+0x6a>
 18c:	b6a8 006e      	cmpl %a0@(110),%d3
 190:	6f00 ff04      	blew 96 <invalid_range+0x96>
 194:	203c 0000 0000 	movel #0,%d0
 19a:	6000 fece      	braw 6a <invalid_range+0x6a>

Disassembly of section .text.repl_cmdline:

00000000 <repl_cmdline>:
   0:	48e7 1f1e      	moveml %d3-%d7/%a3-%fp,%sp@-
   4:	286f 0028      	moveal %sp@(40),%a4
   8:	262f 002c      	movel %sp@(44),%d3
   c:	2c2f 0034      	movel %sp@(52),%d6
  10:	2c6f 0038      	moveal %sp@(56),%fp
  14:	2f06           	movel %d6,%sp@-
  16:	2e3c 0000 0000 	movel #0,%d7
  1c:	2047           	moveal %d7,%a0
  1e:	4e90           	jsr %a0@
  20:	2a40           	moveal %d0,%a5
  22:	2a03           	movel %d3,%d5
  24:	daaf 0034      	addl %sp@(52),%d5
  28:	2e85           	movel %d5,%sp@
  2a:	2047           	moveal %d7,%a0
  2c:	4e90           	jsr %a0@
  2e:	588f           	addql #4,%sp
  30:	2800           	movel %d0,%d4
  32:	2043           	moveal %d3,%a0
  34:	91d6           	subal %fp@,%a0
  36:	47f5 8803      	lea %a5@(3,%a0:l),%a3
  3a:	d7c0           	addal %d0,%a3
  3c:	202c 0004      	movel %a4@(4),%d0
  40:	670a           	beqs 4c <repl_cmdline+0x4c>
  42:	2f00           	movel %d0,%sp@-
  44:	2047           	moveal %d7,%a0
  46:	4e90           	jsr %a0@
  48:	588f           	addql #4,%sp
  4a:	d7c0           	addal %d0,%a3
  4c:	2f0b           	movel %a3,%sp@-
  4e:	4eb9 0000 0000 	jsr 0 <repl_cmdline>
  54:	2640           	moveal %d0,%a3
  56:	588f           	addql #4,%sp
  58:	4a80           	tstl %d0
  5a:	6700 0094      	beqw f0 <repl_cmdline+0xf0>
  5e:	2016           	movel %fp@,%d0
  60:	9680           	subl %d0,%d3
  62:	2f03           	movel %d3,%sp@-
  64:	2f00           	movel %d0,%sp@-
  66:	2f0b           	movel %a3,%sp@-
  68:	2e3c 0000 0000 	movel #0,%d7
  6e:	2047           	moveal %d7,%a0
  70:	4e90           	jsr %a0@
  72:	2f0d           	movel %a5,%sp@-
  74:	2f06           	movel %d6,%sp@-
  76:	4873 3800      	pea %a3@(0,%d3:l)
  7a:	2047           	moveal %d7,%a0
  7c:	4e90           	jsr %a0@
  7e:	dbc3           	addal %d3,%a5
  80:	260b           	movel %a3,%d3
  82:	d68d           	addl %a5,%d3
  84:	2f05           	movel %d5,%sp@-
  86:	2f03           	movel %d3,%sp@-
  88:	2a3c 0000 0000 	movel #0,%d5
  8e:	2045           	moveal %d5,%a0
  90:	4e90           	jsr %a0@
  92:	202c 0004      	movel %a4@(4),%d0
  96:	4fef 0020      	lea %sp@(32),%sp
  9a:	6716           	beqs b2 <repl_cmdline+0xb2>
  9c:	41f5 4801      	lea %a5@(1,%d4:l),%a0
  a0:	280b           	movel %a3,%d4
  a2:	d888           	addl %a0,%d4
  a4:	2f00           	movel %d0,%sp@-
  a6:	2f04           	movel %d4,%sp@-
  a8:	2045           	moveal %d5,%a0
  aa:	4e90           	jsr %a0@
  ac:	2944 0004      	movel %d4,%a4@(4)
  b0:	508f           	addql #8,%sp
  b2:	202c 0008      	movel %a4@(8),%d0
  b6:	9096           	subl %fp@,%d0
  b8:	d08b           	addl %a3,%d0
  ba:	2940 0008      	movel %d0,%a4@(8)
  be:	2014           	movel %a4@,%d0
  c0:	9096           	subl %fp@,%d0
  c2:	d08b           	addl %a3,%d0
  c4:	2880           	movel %d0,%a4@
  c6:	202c 0038      	movel %a4@(56),%d0
  ca:	6710           	beqs dc <repl_cmdline+0xdc>
  cc:	0c80 0000 0000 	cmpil #0,%d0
  d2:	6708           	beqs dc <repl_cmdline+0xdc>
  d4:	9096           	subl %fp@,%d0
  d6:	d08b           	addl %a3,%d0
  d8:	2940 0038      	movel %d0,%a4@(56)
  dc:	2f16           	movel %fp@,%sp@-
  de:	4eb9 0000 0000 	jsr 0 <repl_cmdline>
  e4:	2c8b           	movel %a3,%fp@
  e6:	588f           	addql #4,%sp
  e8:	2003           	movel %d3,%d0
  ea:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
  ee:	4e75           	rts
  f0:	7600           	moveq #0,%d3
  f2:	2003           	movel %d3,%d0
  f4:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
  f8:	4e75           	rts

Disassembly of section .text.append_command:

00000000 <append_command>:
   0:	518f           	subql #8,%sp
   2:	48e7 1e10      	moveml %d3-%d6/%a3,%sp@-
   6:	2639 0000 0000 	movel 0 <append_command>,%d3
   c:	2f03           	movel %d3,%sp@-
   e:	47f9 0000 0000 	lea 0 <append_command>,%a3
  14:	4e93           	jsr %a3@
  16:	588f           	addql #4,%sp
  18:	2f6f 0020 0014 	movel %sp@(32),%sp@(20)
  1e:	0c80 0000 039d 	cmpil #925,%d0
  24:	6338           	blss 5e <append_command+0x5e>
  26:	2003           	movel %d3,%d0
  28:	0680 0000 039d 	addil #925,%d0
  2e:	2f40 0018      	movel %d0,%sp@(24)
  32:	2f00           	movel %d0,%sp@-
  34:	2f03           	movel %d3,%sp@-
  36:	2079 0000 0000 	moveal 0 <append_command>,%a0
  3c:	4e90           	jsr %a0@
  3e:	206f 0020      	moveal %sp@(32),%a0
  42:	91c0           	subal %d0,%a0
  44:	2f48 0020      	movel %a0,%sp@(32)
  48:	10fc 002e      	moveb #46,%a0@+
  4c:	10fc 002e      	moveb #46,%a0@+
  50:	10fc 002e      	moveb #46,%a0@+
  54:	4210           	clrb %a0@
  56:	2639 0000 0000 	movel 0 <append_command>,%d3
  5c:	508f           	addql #8,%sp
  5e:	2f03           	movel %d3,%sp@-
  60:	4e93           	jsr %a3@
  62:	2043           	moveal %d3,%a0
  64:	d1c0           	addal %d0,%a0
  66:	10fc 003a      	moveb #58,%a0@+
  6a:	10fc 0020      	moveb #32,%a0@+
  6e:	4210           	clrb %a0@
  70:	2c39 0000 0000 	movel 0 <append_command>,%d6
  76:	2e86           	movel %d6,%sp@
  78:	4e93           	jsr %a3@
  7a:	588f           	addql #4,%sp
  7c:	2046           	moveal %d6,%a0
  7e:	d1c0           	addal %d0,%a0
  80:	2f48 0018      	movel %a0,%sp@(24)
  84:	226f 0014      	moveal %sp@(20),%a1
  88:	1011           	moveb %a1@,%d0
  8a:	6700 008a      	beqw 116 <append_command+0x116>
  8e:	7818           	moveq #24,%d4
  90:	d88f           	addl %sp,%d4
  92:	7614           	moveq #20,%d3
  94:	d68f           	addl %sp,%d3
  96:	47f9 0000 0000 	lea 0 <append_command>,%a3
  9c:	2a08           	movel %a0,%d5
  9e:	9a86           	subl %d6,%d5
  a0:	0c85 0000 03fb 	cmpil #1019,%d5
  a6:	6e6e           	bgts 116 <append_command+0x116>
  a8:	4ab9 0000 0000 	tstl 0 <append_command>
  ae:	6700 009e      	beqw 14e <append_command+0x14e>
  b2:	0c00 ffc2      	cmpib #-62,%d0
  b6:	6768           	beqs 120 <append_command+0x120>
  b8:	2f09           	movel %a1,%sp@-
  ba:	2079 0000 0000 	moveal 0 <append_command>,%a0
  c0:	4e90           	jsr %a0@
  c2:	d085           	addl %d5,%d0
  c4:	588f           	addql #4,%sp
  c6:	0c80 0000 03ff 	cmpil #1023,%d0
  cc:	6e00 00be      	bgtw 18c <append_command+0x18c>
  d0:	4ab9 0000 0000 	tstl 0 <append_command>
  d6:	6600 00a4      	bnew 17c <append_command+0x17c>
  da:	222f 0014      	movel %sp@(20),%d1
  de:	2001           	movel %d1,%d0
  e0:	5280           	addql #1,%d0
  e2:	2f40 0014      	movel %d0,%sp@(20)
  e6:	202f 0018      	movel %sp@(24),%d0
  ea:	2400           	movel %d0,%d2
  ec:	5282           	addql #1,%d2
  ee:	2f42 0018      	movel %d2,%sp@(24)
  f2:	2040           	moveal %d0,%a0
  f4:	2241           	moveal %d1,%a1
  f6:	1091           	moveb %a1@,%a0@
  f8:	206f 0018      	moveal %sp@(24),%a0
  fc:	226f 0014      	moveal %sp@(20),%a1
 100:	1011           	moveb %a1@,%d0
 102:	6712           	beqs 116 <append_command+0x116>
 104:	2c39 0000 0000 	movel 0 <append_command>,%d6
 10a:	2a08           	movel %a0,%d5
 10c:	9a86           	subl %d6,%d5
 10e:	0c85 0000 03fb 	cmpil #1019,%d5
 114:	6f92           	bles a8 <append_command+0xa8>
 116:	4210           	clrb %a0@
 118:	4cdf 0878      	moveml %sp@+,%d3-%d6/%a3
 11c:	508f           	addql #8,%sp
 11e:	4e75           	rts
 120:	0c29 ffa0 0001 	cmpib #-96,%a1@(1)
 126:	6690           	bnes b8 <append_command+0xb8>
 128:	7002           	moveq #2,%d0
 12a:	d089           	addl %a1,%d0
 12c:	2f40 0014      	movel %d0,%sp@(20)
 130:	10fc 003c      	moveb #60,%a0@+
 134:	10fc 0061      	moveb #97,%a0@+
 138:	10fc 0030      	moveb #48,%a0@+
 13c:	10fc 003e      	moveb #62,%a0@+
 140:	4210           	clrb %a0@
 142:	206f 0018      	moveal %sp@(24),%a0
 146:	5888           	addql #4,%a0
 148:	2f48 0018      	movel %a0,%sp@(24)
 14c:	60ae           	bras fc <append_command+0xfc>
 14e:	0c00 ffa0      	cmpib #-96,%d0
 152:	6600 ff64      	bnew b8 <append_command+0xb8>
 156:	7001           	moveq #1,%d0
 158:	d089           	addl %a1,%d0
 15a:	2f40 0014      	movel %d0,%sp@(20)
 15e:	10fc 003c      	moveb #60,%a0@+
 162:	10fc 0061      	moveb #97,%a0@+
 166:	10fc 0030      	moveb #48,%a0@+
 16a:	10fc 003e      	moveb #62,%a0@+
 16e:	4210           	clrb %a0@
 170:	206f 0018      	moveal %sp@(24),%a0
 174:	5888           	addql #4,%a0
 176:	2f48 0018      	movel %a0,%sp@(24)
 17a:	6080           	bras fc <append_command+0xfc>
 17c:	2f04           	movel %d4,%sp@-
 17e:	2f03           	movel %d3,%sp@-
 180:	4e93           	jsr %a3@
 182:	206f 0020      	moveal %sp@(32),%a0
 186:	508f           	addql #8,%sp
 188:	6000 ff72      	braw fc <append_command+0xfc>
 18c:	206f 0018      	moveal %sp@(24),%a0
 190:	4210           	clrb %a0@
 192:	4cdf 0878      	moveml %sp@+,%d3-%d6/%a3
 196:	508f           	addql #8,%sp
 198:	4e75           	rts

Disassembly of section .text.skip_grep_pat:

00000000 <skip_grep_pat>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	286f 000c      	moveal %sp@(12),%a4
   8:	2654           	moveal %a4@,%a3
   a:	4a13           	tstb %a3@
   c:	6744           	beqs 52 <skip_grep_pat+0x52>
   e:	202c 0014      	movel %a4@(20),%d0
  12:	2200           	movel %d0,%d1
  14:	0681 ffff fde1 	addil #-543,%d1
  1a:	7401           	moveq #1,%d2
  1c:	b481           	cmpl %d1,%d2
  1e:	641c           	bccs 3c <skip_grep_pat+0x3c>
  20:	2200           	movel %d0,%d1
  22:	0681 ffff fee0 	addil #-288,%d1
  28:	7401           	moveq #1,%d2
  2a:	b481           	cmpl %d1,%d2
  2c:	640e           	bccs 3c <skip_grep_pat+0x3c>
  2e:	2f00           	movel %d0,%sp@-
  30:	4eb9 0000 0000 	jsr 0 <skip_grep_pat>
  36:	588f           	addql #4,%sp
  38:	4a80           	tstl %d0
  3a:	6716           	beqs 52 <skip_grep_pat+0x52>
  3c:	42a7           	clrl %sp@-
  3e:	42a7           	clrl %sp@-
  40:	2f0b           	movel %a3,%sp@-
  42:	4eb9 0000 0000 	jsr 0 <skip_grep_pat>
  48:	2640           	moveal %d0,%a3
  4a:	4fef 000c      	lea %sp@(12),%sp
  4e:	4a80           	tstl %d0
  50:	6708           	beqs 5a <skip_grep_pat+0x5a>
  52:	200b           	movel %a3,%d0
  54:	265f           	moveal %sp@+,%a3
  56:	285f           	moveal %sp@+,%a4
  58:	4e75           	rts
  5a:	2654           	moveal %a4@,%a3
  5c:	200b           	movel %a3,%d0
  5e:	265f           	moveal %sp@+,%a3
  60:	285f           	moveal %sp@+,%a4
  62:	4e75           	rts

Disassembly of section .text.ex_nohlsearch:

00000000 <ex_nohlsearch>:
   0:	7001           	moveq #1,%d0
   2:	23c0 0000 0000 	movel %d0,0 <ex_nohlsearch>
   8:	42a7           	clrl %sp@-
   a:	42a7           	clrl %sp@-
   c:	4878 0038      	pea 38 <ex_nohlsearch+0x38>
  10:	4eb9 0000 0000 	jsr 0 <ex_nohlsearch>
  16:	4fef 000c      	lea %sp@(12),%sp
  1a:	7023           	moveq #35,%d0
  1c:	2f40 0004      	movel %d0,%sp@(4)
  20:	4ef9 0000 0000 	jmp 0 <ex_nohlsearch>

Disassembly of section .text.one_letter_cmd.part.0:

00000000 <one_letter_cmd.part.0>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	1010           	moveb %a0@,%d0
   6:	0c00 006b      	cmpib #107,%d0
   a:	6744           	beqs 50 <one_letter_cmd.part.0+0x50>
   c:	0c00 0073      	cmpib #115,%d0
  10:	6704           	beqs 16 <one_letter_cmd.part.0+0x16>
  12:	7000           	moveq #0,%d0
  14:	4e75           	rts
  16:	1028 0001      	moveb %a0@(1),%d0
  1a:	0c00 0063      	cmpib #99,%d0
  1e:	675a           	beqs 7a <one_letter_cmd.part.0+0x7a>
  20:	0c00 0067      	cmpib #103,%d0
  24:	671c           	beqs 42 <one_letter_cmd.part.0+0x42>
  26:	0c00 0069      	cmpib #105,%d0
  2a:	6700 0082      	beqw ae <one_letter_cmd.part.0+0xae>
  2e:	0c00 0049      	cmpib #73,%d0
  32:	670e           	beqs 42 <one_letter_cmd.part.0+0x42>
  34:	0c00 0072      	cmpib #114,%d0
  38:	66d8           	bnes 12 <one_letter_cmd.part.0+0x12>
  3a:	0c28 0065 0002 	cmpib #101,%a0@(2)
  40:	67d0           	beqs 12 <one_letter_cmd.part.0+0x12>
  42:	206f 0008      	moveal %sp@(8),%a0
  46:	20bc 0000 0197 	movel #407,%a0@
  4c:	7001           	moveq #1,%d0
  4e:	4e75           	rts
  50:	0c28 0065 0001 	cmpib #101,%a0@(1)
  56:	670e           	beqs 66 <one_letter_cmd.part.0+0x66>
  58:	206f 0008      	moveal %sp@(8),%a0
  5c:	20bc 0000 00e0 	movel #224,%a0@
  62:	7001           	moveq #1,%d0
  64:	60e8           	bras 4e <one_letter_cmd.part.0+0x4e>
  66:	0c28 0065 0002 	cmpib #101,%a0@(2)
  6c:	67a4           	beqs 12 <one_letter_cmd.part.0+0x12>
  6e:	206f 0008      	moveal %sp@(8),%a0
  72:	20bc 0000 00e0 	movel #224,%a0@
  78:	60e8           	bras 62 <one_letter_cmd.part.0+0x62>
  7a:	1028 0002      	moveb %a0@(2),%d0
  7e:	67c2           	beqs 42 <one_letter_cmd.part.0+0x42>
  80:	0600 ff8e      	addib #-114,%d0
  84:	0c00 0001      	cmpib #1,%d0
  88:	6388           	blss 12 <one_letter_cmd.part.0+0x12>
  8a:	1028 0003      	moveb %a0@(3),%d0
  8e:	67b2           	beqs 42 <one_letter_cmd.part.0+0x42>
  90:	0c00 0069      	cmpib #105,%d0
  94:	6700 ff7c      	beqw 12 <one_letter_cmd.part.0+0x12>
  98:	0c28 0070 0004 	cmpib #112,%a0@(4)
  9e:	6700 ff72      	beqw 12 <one_letter_cmd.part.0+0x12>
  a2:	206f 0008      	moveal %sp@(8),%a0
  a6:	20bc 0000 0197 	movel #407,%a0@
  ac:	609e           	bras 4c <one_letter_cmd.part.0+0x4c>
  ae:	1028 0002      	moveb %a0@(2),%d0
  b2:	1200           	moveb %d0,%d1
  b4:	0601 ff94      	addib #-108,%d1
  b8:	0c01 0001      	cmpib #1,%d1
  bc:	6300 ff54      	blsw 12 <one_letter_cmd.part.0+0x12>
  c0:	0c00 0067      	cmpib #103,%d0
  c4:	6700 ff4c      	beqw 12 <one_letter_cmd.part.0+0x12>
  c8:	206f 0008      	moveal %sp@(8),%a0
  cc:	20bc 0000 0197 	movel #407,%a0@
  d2:	6000 ff78      	braw 4c <one_letter_cmd.part.0+0x4c>

Disassembly of section .text.ex_swapname:

00000000 <ex_swapname>:
   0:	2079 0000 0000 	moveal 0 <ex_swapname>,%a0
   6:	2068 0004      	moveal %a0@(4),%a0
   a:	b0fc 0000      	cmpaw #0,%a0
   e:	670e           	beqs 1e <ex_swapname+0x1e>
  10:	2010           	movel %a0@,%d0
  12:	670a           	beqs 1e <ex_swapname+0x1e>
  14:	2f40 0004      	movel %d0,%sp@(4)
  18:	4ef9 0000 0000 	jmp 0 <ex_swapname>
  1e:	2f7c 0000 0000 	movel #0,%sp@(4)
  24:	0004 
  26:	4ef9 0000 0000 	jmp 0 <ex_swapname>

Disassembly of section .text.store_loop_line:

00000000 <store_loop_line>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	4878 0001      	pea 1 <store_loop_line+0x1>
   c:	2f0b           	movel %a3,%sp@-
   e:	4eb9 0000 0000 	jsr 0 <store_loop_line>
  14:	508f           	addql #8,%sp
  16:	4a80           	tstl %d0
  18:	6606           	bnes 20 <store_loop_line+0x20>
  1a:	261f           	movel %sp@+,%d3
  1c:	265f           	moveal %sp@+,%a3
  1e:	4e75           	rts
  20:	2013           	movel %a3@,%d0
  22:	e788           	lsll #3,%d0
  24:	262b 0010      	movel %a3@(16),%d3
  28:	d680           	addl %d0,%d3
  2a:	2f2f 0010      	movel %sp@(16),%sp@-
  2e:	4eb9 0000 0000 	jsr 0 <store_loop_line>
  34:	2043           	moveal %d3,%a0
  36:	2080           	movel %d0,%a0@
  38:	2213           	movel %a3@,%d1
  3a:	206b 0010      	moveal %a3@(16),%a0
  3e:	2401           	movel %d1,%d2
  40:	e78a           	lsll #3,%d2
  42:	2039 0000 0000 	movel 0 <store_loop_line>,%d0
  48:	0680 07ff ffff 	addil #134217727,%d0
  4e:	eb88           	lsll #5,%d0
  50:	2279 0000 0000 	moveal 0 <store_loop_line>,%a1
  56:	21b1 0800 2804 	movel %a1@(0,%d0:l),%a0@(4,%d2:l)
  5c:	5281           	addql #1,%d1
  5e:	2681           	movel %d1,%a3@
  60:	588f           	addql #4,%sp
  62:	7001           	moveq #1,%d0
  64:	261f           	movel %sp@+,%d3
  66:	265f           	moveal %sp@+,%a3
  68:	4e75           	rts

Disassembly of section .text.get_loop_line:

00000000 <get_loop_line>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	222f 000c      	movel %sp@(12),%d1
   8:	266f 0010      	moveal %sp@(16),%a3
   c:	226f 0014      	moveal %sp@(20),%a1
  10:	242f 0018      	movel %sp@(24),%d2
  14:	202b 0004      	movel %a3@(4),%d0
  18:	5280           	addql #1,%d0
  1a:	2053           	moveal %a3@,%a0
  1c:	b090           	cmpl %a0@,%d0
  1e:	6d48           	blts 68 <get_loop_line+0x68>
  20:	4aab 0008      	tstl %a3@(8)
  24:	6638           	bnes 5e <get_loop_line+0x5e>
  26:	206b 000c      	moveal %a3@(12),%a0
  2a:	b0fc 0000      	cmpaw #0,%a0
  2e:	677e           	beqs ae <get_loop_line+0xae>
  30:	2f02           	movel %d2,%sp@-
  32:	2f09           	movel %a1,%sp@-
  34:	2f2b 0010      	movel %a3@(16),%sp@-
  38:	2f01           	movel %d1,%sp@-
  3a:	4e90           	jsr %a0@
  3c:	2600           	movel %d0,%d3
  3e:	4fef 0010      	lea %sp@(16),%sp
  42:	4a83           	tstl %d3
  44:	6718           	beqs 5e <get_loop_line+0x5e>
  46:	2f03           	movel %d3,%sp@-
  48:	2f13           	movel %a3@,%sp@-
  4a:	4eb9 0000 0000 	jsr 0 <get_loop_line>
  50:	508f           	addql #8,%sp
  52:	5380           	subql #1,%d0
  54:	674c           	beqs a2 <get_loop_line+0xa2>
  56:	2003           	movel %d3,%d0
  58:	261f           	movel %sp@+,%d3
  5a:	265f           	moveal %sp@+,%a3
  5c:	4e75           	rts
  5e:	7600           	moveq #0,%d3
  60:	2003           	movel %d3,%d0
  62:	261f           	movel %sp@+,%d3
  64:	265f           	moveal %sp@+,%a3
  66:	4e75           	rts
  68:	42b9 0000 0000 	clrl 0 <get_loop_line>
  6e:	2740 0004      	movel %d0,%a3@(4)
  72:	e788           	lsll #3,%d0
  74:	2068 0010      	moveal %a0@(16),%a0
  78:	d1c0           	addal %d0,%a0
  7a:	2039 0000 0000 	movel 0 <get_loop_line>,%d0
  80:	0680 07ff ffff 	addil #134217727,%d0
  86:	eb88           	lsll #5,%d0
  88:	2279 0000 0000 	moveal 0 <get_loop_line>,%a1
  8e:	23a8 0004 0800 	movel %a0@(4),%a1@(0,%d0:l)
  94:	2f50 000c      	movel %a0@,%sp@(12)
  98:	261f           	movel %sp@+,%d3
  9a:	265f           	moveal %sp@+,%a3
  9c:	4ef9 0000 0000 	jmp 0 <get_loop_line>
  a2:	52ab 0004      	addql #1,%a3@(4)
  a6:	2003           	movel %d3,%d0
  a8:	261f           	movel %sp@+,%d3
  aa:	265f           	moveal %sp@+,%a3
  ac:	4e75           	rts
  ae:	42a7           	clrl %sp@-
  b0:	2f09           	movel %a1,%sp@-
  b2:	42a7           	clrl %sp@-
  b4:	2f01           	movel %d1,%sp@-
  b6:	4eb9 0000 0000 	jsr 0 <get_loop_line>
  bc:	2600           	movel %d0,%d3
  be:	4fef 0010      	lea %sp@(16),%sp
  c2:	6000 ff7e      	braw 42 <get_loop_line+0x42>

Disassembly of section .text.ex_script_ni:

00000000 <ex_script_ni>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	4aa8 001c      	tstl %a0@(28)
   8:	660a           	bnes 14 <ex_script_ni+0x14>
   a:	217c 0000 0000 	movel #0,%a0@(104)
  10:	0068 
  12:	4e75           	rts
  14:	2f10           	movel %a0@,%sp@-
  16:	2f08           	movel %a0,%sp@-
  18:	4eb9 0000 0000 	jsr 0 <ex_script_ni>
  1e:	508f           	addql #8,%sp
  20:	2f40 0004      	movel %d0,%sp@(4)
  24:	4ef9 0000 0000 	jmp 0 <ex_script_ni>

Disassembly of section .text.ex_setfiletype:

00000000 <ex_setfiletype>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	286f 000c      	moveal %sp@(12),%a4
   8:	2079 0000 0000 	moveal 0 <ex_setfiletype>,%a0
   e:	4a28 0b7e      	tstb %a0@(2942)
  12:	6646           	bnes 5a <ex_setfiletype+0x5a>
  14:	2654           	moveal %a4@,%a3
  16:	4878 0009      	pea 9 <ex_setfiletype+0x9>
  1a:	4879 0000 0000 	pea 0 <ex_setfiletype>
  20:	2f0b           	movel %a3,%sp@-
  22:	4eb9 0000 0000 	jsr 0 <ex_setfiletype>
  28:	4fef 000c      	lea %sp@(12),%sp
  2c:	4a80           	tstl %d0
  2e:	6604           	bnes 34 <ex_setfiletype+0x34>
  30:	47eb 0009      	lea %a3@(9),%a3
  34:	4878 0004      	pea 4 <ex_setfiletype+0x4>
  38:	2f0b           	movel %a3,%sp@-
  3a:	42a7           	clrl %sp@-
  3c:	4879 0000 0000 	pea 0 <ex_setfiletype>
  42:	4eb9 0000 0000 	jsr 0 <ex_setfiletype>
  48:	4fef 0010      	lea %sp@(16),%sp
  4c:	b7d4           	cmpal %a4@,%a3
  4e:	670a           	beqs 5a <ex_setfiletype+0x5a>
  50:	2079 0000 0000 	moveal 0 <ex_setfiletype>,%a0
  56:	4228 0b7e      	clrb %a0@(2942)
  5a:	265f           	moveal %sp@+,%a3
  5c:	285f           	moveal %sp@+,%a4
  5e:	4e75           	rts

Disassembly of section .text.ex_pwd:

00000000 <ex_pwd>:
   0:	4878 0400      	pea 400 <ex_pwd+0x400>
   4:	2f39 0000 0000 	movel 0 <ex_pwd>,%sp@-
   a:	4eb9 0000 0000 	jsr 0 <ex_pwd>
  10:	508f           	addql #8,%sp
  12:	5380           	subql #1,%d0
  14:	670e           	beqs 24 <ex_pwd+0x24>
  16:	2f7c 0000 0000 	movel #0,%sp@(4)
  1c:	0004 
  1e:	4ef9 0000 0000 	jmp 0 <ex_pwd>
  24:	2f39 0000 0000 	movel 0 <ex_pwd>,%sp@-
  2a:	4eb9 0000 0000 	jsr 0 <ex_pwd>
  30:	588f           	addql #4,%sp
  32:	4ab9 0000 0000 	tstl 0 <ex_pwd>
  38:	6e0e           	bgts 48 <ex_pwd+0x48>
  3a:	2f79 0000 0000 	movel 0 <ex_pwd>,%sp@(4)
  40:	0004 
  42:	4ef9 0000 0000 	jmp 0 <ex_pwd>
  48:	2039 0000 0000 	movel 0 <ex_pwd>,%d0
  4e:	671a           	beqs 6a <ex_pwd+0x6a>
  50:	2f39 0000 0000 	movel 0 <ex_pwd>,%sp@-
  56:	2f00           	movel %d0,%sp@-
  58:	4879 0000 0000 	pea 0 <ex_pwd>
  5e:	4eb9 0000 0000 	jsr 0 <ex_pwd>
  64:	4fef 000c      	lea %sp@(12),%sp
  68:	4e75           	rts
  6a:	2079 0000 0000 	moveal 0 <ex_pwd>,%a0
  70:	4aa8 0322      	tstl %a0@(802)
  74:	6720           	beqs 96 <ex_pwd+0x96>
  76:	203c 0000 0000 	movel #0,%d0
  7c:	2f39 0000 0000 	movel 0 <ex_pwd>,%sp@-
  82:	2f00           	movel %d0,%sp@-
  84:	4879 0000 0000 	pea 0 <ex_pwd>
  8a:	4eb9 0000 0000 	jsr 0 <ex_pwd>
  90:	4fef 000c      	lea %sp@(12),%sp
  94:	4e75           	rts
  96:	2079 0000 0000 	moveal 0 <ex_pwd>,%a0
  9c:	203c 0000 0000 	movel #0,%d0
  a2:	4aa8 0030      	tstl %a0@(48)
  a6:	67a8           	beqs 50 <ex_pwd+0x50>
  a8:	203c 0000 0000 	movel #0,%d0
  ae:	2f39 0000 0000 	movel 0 <ex_pwd>,%sp@-
  b4:	2f00           	movel %d0,%sp@-
  b6:	4879 0000 0000 	pea 0 <ex_pwd>
  bc:	4eb9 0000 0000 	jsr 0 <ex_pwd>
  c2:	4fef 000c      	lea %sp@(12),%sp
  c6:	4e75           	rts

Disassembly of section .text.ex_hide:

00000000 <ex_hide>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4aab 001c      	tstl %a3@(28)
   a:	6704           	beqs 10 <ex_hide+0x10>
   c:	265f           	moveal %sp@+,%a3
   e:	4e75           	rts
  10:	4878 00c6      	pea c6 <ex_hide+0xc6>
  14:	4eb9 0000 0000 	jsr 0 <ex_hide>
  1a:	588f           	addql #4,%sp
  1c:	4a80           	tstl %d0
  1e:	66ec           	bnes c <ex_hide+0xc>
  20:	4aab 0024      	tstl %a3@(36)
  24:	6736           	beqs 5c <ex_hide+0x5c>
  26:	2079 0000 0000 	moveal 0 <ex_hide>,%a0
  2c:	b0fc 0000      	cmpaw #0,%a0
  30:	6714           	beqs 46 <ex_hide+0x46>
  32:	222b 002c      	movel %a3@(44),%d1
  36:	5280           	addql #1,%d0
  38:	b280           	cmpl %d0,%d1
  3a:	6710           	beqs 4c <ex_hide+0x4c>
  3c:	2068 000c      	moveal %a0@(12),%a0
  40:	b0fc 0000      	cmpaw #0,%a0
  44:	66f0           	bnes 36 <ex_hide+0x36>
  46:	2079 0000 0000 	moveal 0 <ex_hide>,%a0
  4c:	42a7           	clrl %sp@-
  4e:	2f08           	movel %a0,%sp@-
  50:	4eb9 0000 0000 	jsr 0 <ex_hide>
  56:	508f           	addql #8,%sp
  58:	265f           	moveal %sp@+,%a3
  5a:	4e75           	rts
  5c:	42a7           	clrl %sp@-
  5e:	2f39 0000 0000 	movel 0 <ex_hide>,%sp@-
  64:	4eb9 0000 0000 	jsr 0 <ex_hide>
  6a:	508f           	addql #8,%sp
  6c:	265f           	moveal %sp@+,%a3
  6e:	4e75           	rts

Disassembly of section .text.ex_close:

00000000 <ex_close>:
   0:	4ab9 0000 0000 	tstl 0 <ex_close>
   6:	670a           	beqs 12 <ex_close+0x12>
   8:	7003           	moveq #3,%d0
   a:	23c0 0000 0000 	movel %d0,0 <ex_close>
  10:	4e75           	rts
  12:	4eb9 0000 0000 	jsr 0 <ex_close>
  18:	4a80           	tstl %d0
  1a:	66f4           	bnes 10 <ex_close+0x10>
  1c:	4eb9 0000 0000 	jsr 0 <ex_close>
  22:	4a80           	tstl %d0
  24:	66ea           	bnes 10 <ex_close+0x10>
  26:	206f 0004      	moveal %sp@(4),%a0
  2a:	4aa8 0024      	tstl %a0@(36)
  2e:	6742           	beqs 72 <ex_close+0x72>
  30:	2079 0000 0000 	moveal 0 <ex_close>,%a0
  36:	b0fc 0000      	cmpaw #0,%a0
  3a:	6718           	beqs 54 <ex_close+0x54>
  3c:	226f 0004      	moveal %sp@(4),%a1
  40:	2229 002c      	movel %a1@(44),%d1
  44:	5280           	addql #1,%d0
  46:	b280           	cmpl %d0,%d1
  48:	6710           	beqs 5a <ex_close+0x5a>
  4a:	2068 000c      	moveal %a0@(12),%a0
  4e:	b0fc 0000      	cmpaw #0,%a0
  52:	66f0           	bnes 44 <ex_close+0x44>
  54:	2079 0000 0000 	moveal 0 <ex_close>,%a0
  5a:	42a7           	clrl %sp@-
  5c:	2f08           	movel %a0,%sp@-
  5e:	206f 000c      	moveal %sp@(12),%a0
  62:	2f28 0020      	movel %a0@(32),%sp@-
  66:	4eb9 0000 0000 	jsr 0 <ex_close>
  6c:	4fef 000c      	lea %sp@(12),%sp
  70:	4e75           	rts
  72:	42a7           	clrl %sp@-
  74:	2f39 0000 0000 	movel 0 <ex_close>,%sp@-
  7a:	2f28 0020      	movel %a0@(32),%sp@-
  7e:	4eb9 0000 0000 	jsr 0 <ex_close>
  84:	4fef 000c      	lea %sp@(12),%sp
  88:	4e75           	rts

Disassembly of section .text.ex_only:

00000000 <ex_only>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4878 014f      	pea 14f <ex_only+0x14f>
   a:	4eb9 0000 0000 	jsr 0 <ex_only>
  10:	588f           	addql #4,%sp
  12:	4a80           	tstl %d0
  14:	663e           	bnes 54 <ex_only+0x54>
  16:	4aab 0024      	tstl %a3@(36)
  1a:	6f28           	bles 44 <ex_only+0x44>
  1c:	202b 002c      	movel %a3@(44),%d0
  20:	2079 0000 0000 	moveal 0 <ex_only>,%a0
  26:	5380           	subql #1,%d0
  28:	4a80           	tstl %d0
  2a:	6f0e           	bles 3a <ex_only+0x3a>
  2c:	2228 000c      	movel %a0@(12),%d1
  30:	6708           	beqs 3a <ex_only+0x3a>
  32:	2041           	moveal %d1,%a0
  34:	5380           	subql #1,%d0
  36:	4a80           	tstl %d0
  38:	6ef2           	bgts 2c <ex_only+0x2c>
  3a:	2f08           	movel %a0,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <ex_only>
  42:	588f           	addql #4,%sp
  44:	2f2b 0020      	movel %a3@(32),%sp@-
  48:	4878 0001      	pea 1 <ex_only+0x1>
  4c:	4eb9 0000 0000 	jsr 0 <ex_only>
  52:	508f           	addql #8,%sp
  54:	265f           	moveal %sp@+,%a3
  56:	4e75           	rts

Disassembly of section .text.ex_mode:

00000000 <ex_mode>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2050           	moveal %a0@,%a0
   6:	4a10           	tstb %a0@
   8:	6606           	bnes 10 <ex_mode+0x10>
   a:	4ef9 0000 0000 	jmp 0 <ex_mode>
  10:	2f7c 0000 0000 	movel #0,%sp@(4)
  16:	0004 
  18:	4ef9 0000 0000 	jmp 0 <ex_mode>

Disassembly of section .text.ex_mark:

00000000 <ex_mark>:
   0:	48e7 1c10      	moveml %d3-%d5/%a3,%sp@-
   4:	266f 0014      	moveal %sp@(20),%a3
   8:	42a7           	clrl %sp@-
   a:	2f0b           	movel %a3,%sp@-
   c:	4eb9 0000 0000 	jsr 0 <ex_mark>
  12:	508f           	addql #8,%sp
  14:	4a80           	tstl %d0
  16:	6756           	beqs 6e <ex_mark+0x6e>
  18:	2053           	moveal %a3@,%a0
  1a:	4a10           	tstb %a0@
  1c:	6778           	beqs 96 <ex_mark+0x96>
  1e:	4a28 0001      	tstb %a0@(1)
  22:	6600 0084      	bnew a8 <ex_mark+0xa8>
  26:	2079 0000 0000 	moveal 0 <ex_mark>,%a0
  2c:	2a28 001c      	movel %a0@(28),%d5
  30:	2828 0020      	movel %a0@(32),%d4
  34:	2628 0024      	movel %a0@(36),%d3
  38:	216b 002c 001c 	movel %a3@(44),%a0@(28)
  3e:	4878 0005      	pea 5 <ex_mark+0x5>
  42:	4eb9 0000 0000 	jsr 0 <ex_mark>
  48:	2053           	moveal %a3@,%a0
  4a:	7000           	moveq #0,%d0
  4c:	1010           	moveb %a0@,%d0
  4e:	2f00           	movel %d0,%sp@-
  50:	4eb9 0000 0000 	jsr 0 <ex_mark>
  56:	508f           	addql #8,%sp
  58:	4a80           	tstl %d0
  5a:	6718           	beqs 74 <ex_mark+0x74>
  5c:	2079 0000 0000 	moveal 0 <ex_mark>,%a0
  62:	2145 001c      	movel %d5,%a0@(28)
  66:	2144 0020      	movel %d4,%a0@(32)
  6a:	2143 0024      	movel %d3,%a0@(36)
  6e:	4cdf 0838      	moveml %sp@+,%d3-%d5/%a3
  72:	4e75           	rts
  74:	4879 0000 0000 	pea 0 <ex_mark>
  7a:	4eb9 0000 0000 	jsr 0 <ex_mark>
  80:	588f           	addql #4,%sp
  82:	2079 0000 0000 	moveal 0 <ex_mark>,%a0
  88:	2145 001c      	movel %d5,%a0@(28)
  8c:	2144 0020      	movel %d4,%a0@(32)
  90:	2143 0024      	movel %d3,%a0@(36)
  94:	60d8           	bras 6e <ex_mark+0x6e>
  96:	2f7c 0000 0000 	movel #0,%sp@(20)
  9c:	0014 
  9e:	4cdf 0838      	moveml %sp@+,%d3-%d5/%a3
  a2:	4ef9 0000 0000 	jmp 0 <ex_mark>
  a8:	2f08           	movel %a0,%sp@-
  aa:	4879 0000 0000 	pea 0 <ex_mark>
  b0:	4eb9 0000 0000 	jsr 0 <ex_mark>
  b6:	508f           	addql #8,%sp
  b8:	4cdf 0838      	moveml %sp@+,%d3-%d5/%a3
  bc:	4e75           	rts

Disassembly of section .text.ex_doautocmd:

00000000 <ex_doautocmd>:
   0:	4e56 fff8      	linkw %fp,#-8
   4:	2f03           	movel %d3,%sp@-
   6:	206e 0008      	moveal %fp@(8),%a0
   a:	2d50 fff8      	movel %a0@,%fp@(-8)
   e:	486e fff8      	pea %fp@(-8)
  12:	4eb9 0000 0000 	jsr 0 <ex_doautocmd>
  18:	2600           	movel %d0,%d3
  1a:	486e fffc      	pea %fp@(-4)
  1e:	4878 0001      	pea 1 <ex_doautocmd+0x1>
  22:	2f2e fff8      	movel %fp@(-8),%sp@-
  26:	4eb9 0000 0000 	jsr 0 <ex_doautocmd>
  2c:	4fef 0010      	lea %sp@(16),%sp
  30:	4a83           	tstl %d3
  32:	6706           	beqs 3a <ex_doautocmd+0x3a>
  34:	4aae fffc      	tstl %fp@(-4)
  38:	6608           	bnes 42 <ex_doautocmd+0x42>
  3a:	262e fff4      	movel %fp@(-12),%d3
  3e:	4e5e           	unlk %fp
  40:	4e75           	rts
  42:	42a7           	clrl %sp@-
  44:	4eb9 0000 0000 	jsr 0 <ex_doautocmd>
  4a:	588f           	addql #4,%sp
  4c:	262e fff4      	movel %fp@(-12),%d3
  50:	4e5e           	unlk %fp
  52:	4e75           	rts

Disassembly of section .text.ex_colorscheme:

00000000 <ex_colorscheme>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	2053           	moveal %a3@,%a0
   a:	4a10           	tstb %a0@
   c:	6656           	bnes 64 <ex_colorscheme+0x64>
   e:	4879 0000 0000 	pea 0 <ex_colorscheme>
  14:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  1a:	2600           	movel %d0,%d3
  1c:	588f           	addql #4,%sp
  1e:	6758           	beqs 78 <ex_colorscheme+0x78>
  20:	52b9 0000 0000 	addql #1,0 <ex_colorscheme>
  26:	42a7           	clrl %sp@-
  28:	42a7           	clrl %sp@-
  2a:	2f00           	movel %d0,%sp@-
  2c:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  32:	2640           	moveal %d0,%a3
  34:	53b9 0000 0000 	subql #1,0 <ex_colorscheme>
  3a:	2f03           	movel %d3,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  42:	4fef 0010      	lea %sp@(16),%sp
  46:	b6fc 0000      	cmpaw #0,%a3
  4a:	672c           	beqs 78 <ex_colorscheme+0x78>
  4c:	2f0b           	movel %a3,%sp@-
  4e:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  54:	588f           	addql #4,%sp
  56:	2f4b 000c      	movel %a3,%sp@(12)
  5a:	261f           	movel %sp@+,%d3
  5c:	265f           	moveal %sp@+,%a3
  5e:	4ef9 0000 0000 	jmp 0 <ex_colorscheme>
  64:	2f08           	movel %a0,%sp@-
  66:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  6c:	588f           	addql #4,%sp
  6e:	4a80           	tstl %d0
  70:	6718           	beqs 8a <ex_colorscheme+0x8a>
  72:	261f           	movel %sp@+,%d3
  74:	265f           	moveal %sp@+,%a3
  76:	4e75           	rts
  78:	2f7c 0000 0000 	movel #0,%sp@(12)
  7e:	000c 
  80:	261f           	movel %sp@+,%d3
  82:	265f           	moveal %sp@+,%a3
  84:	4ef9 0000 0000 	jmp 0 <ex_colorscheme>
  8a:	2f13           	movel %a3@,%sp@-
  8c:	4879 0000 0000 	pea 0 <ex_colorscheme>
  92:	4eb9 0000 0000 	jsr 0 <ex_colorscheme>
  98:	508f           	addql #8,%sp
  9a:	261f           	movel %sp@+,%d3
  9c:	265f           	moveal %sp@+,%a3
  9e:	4e75           	rts

Disassembly of section .text.ex_bunload:

00000000 <ex_bunload>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	4878 0001      	pea 1 <ex_bunload+0x1>
   c:	4eb9 0000 0000 	jsr 0 <ex_bunload>
  12:	588f           	addql #4,%sp
  14:	4a80           	tstl %d0
  16:	663e           	bnes 56 <ex_bunload+0x56>
  18:	246b 0020      	moveal %a3@(32),%a2
  1c:	242b 002c      	movel %a3@(44),%d2
  20:	226b 0028      	moveal %a3@(40),%a1
  24:	206b 0024      	moveal %a3@(36),%a0
  28:	2213           	movel %a3@,%d1
  2a:	202b 0014      	movel %a3@(20),%d0
  2e:	761a           	moveq #26,%d3
  30:	b680           	cmpl %d0,%d3
  32:	6728           	beqs 5c <ex_bunload+0x5c>
  34:	762c           	moveq #44,%d3
  36:	b680           	cmpl %d0,%d3
  38:	6740           	beqs 7a <ex_bunload+0x7a>
  3a:	7002           	moveq #2,%d0
  3c:	2f0a           	movel %a2,%sp@-
  3e:	2f02           	movel %d2,%sp@-
  40:	2f09           	movel %a1,%sp@-
  42:	2f08           	movel %a0,%sp@-
  44:	2f01           	movel %d1,%sp@-
  46:	2f00           	movel %d0,%sp@-
  48:	4eb9 0000 0000 	jsr 0 <ex_bunload>
  4e:	2740 0068      	movel %d0,%a3@(104)
  52:	4fef 0018      	lea %sp@(24),%sp
  56:	261f           	movel %sp@+,%d3
  58:	265f           	moveal %sp@+,%a3
  5a:	4e75           	rts
  5c:	7003           	moveq #3,%d0
  5e:	2f0a           	movel %a2,%sp@-
  60:	2f02           	movel %d2,%sp@-
  62:	2f09           	movel %a1,%sp@-
  64:	2f08           	movel %a0,%sp@-
  66:	2f01           	movel %d1,%sp@-
  68:	2f00           	movel %d0,%sp@-
  6a:	4eb9 0000 0000 	jsr 0 <ex_bunload>
  70:	2740 0068      	movel %d0,%a3@(104)
  74:	4fef 0018      	lea %sp@(24),%sp
  78:	60dc           	bras 56 <ex_bunload+0x56>
  7a:	7004           	moveq #4,%d0
  7c:	2f0a           	movel %a2,%sp@-
  7e:	2f02           	movel %d2,%sp@-
  80:	2f09           	movel %a1,%sp@-
  82:	2f08           	movel %a0,%sp@-
  84:	2f01           	movel %d1,%sp@-
  86:	2f00           	movel %d0,%sp@-
  88:	4eb9 0000 0000 	jsr 0 <ex_bunload>
  8e:	2740 0068      	movel %d0,%a3@(104)
  92:	4fef 0018      	lea %sp@(24),%sp
  96:	60be           	bras 56 <ex_bunload+0x56>

Disassembly of section .text.ex_autocmd:

00000000 <ex_autocmd>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	4aa8 001c      	tstl %a0@(28)
   8:	6636           	bnes 40 <ex_autocmd+0x40>
   a:	4ab9 0000 0000 	tstl 0 <ex_autocmd>
  10:	661c           	bnes 2e <ex_autocmd+0x2e>
  12:	2228 0020      	movel %a0@(32),%d1
  16:	2010           	movel %a0@,%d0
  18:	7412           	moveq #18,%d2
  1a:	b4a8 0014      	cmpl %a0@(20),%d2
  1e:	672a           	beqs 4a <ex_autocmd+0x4a>
  20:	2f01           	movel %d1,%sp@-
  22:	2f00           	movel %d0,%sp@-
  24:	4eb9 0000 0000 	jsr 0 <ex_autocmd>
  2a:	508f           	addql #8,%sp
  2c:	4e75           	rts
  2e:	7002           	moveq #2,%d0
  30:	23c0 0000 0000 	movel %d0,0 <ex_autocmd>
  36:	217c 0000 0000 	movel #0,%a0@(104)
  3c:	0068 
  3e:	4e75           	rts
  40:	2f48 0004      	movel %a0,%sp@(4)
  44:	4ef9 0000 0000 	jmp 0 <ex_autocmd>
  4a:	2f01           	movel %d1,%sp@-
  4c:	2f00           	movel %d0,%sp@-
  4e:	2f08           	movel %a0,%sp@-
  50:	4eb9 0000 0000 	jsr 0 <ex_autocmd>
  56:	4fef 000c      	lea %sp@(12),%sp
  5a:	4e75           	rts

Disassembly of section .text.ex_tabnext:

00000000 <ex_tabnext>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	2f0c           	movel %a4,%sp@-
   6:	2f0b           	movel %a3,%sp@-
   8:	266e 0008      	moveal %fp@(8),%a3
   c:	42a7           	clrl %sp@-
   e:	4eb9 0000 0000 	jsr 0 <ex_tabnext>
  14:	588f           	addql #4,%sp
  16:	4a80           	tstl %d0
  18:	6654           	bnes 6e <ex_tabnext+0x6e>
  1a:	202b 0014      	movel %a3@(20),%d0
  1e:	0c80 0000 01ed 	cmpil #493,%d0
  24:	6e30           	bgts 56 <ex_tabnext+0x56>
  26:	0c80 0000 01eb 	cmpil #491,%d0
  2c:	6e62           	bgts 90 <ex_tabnext+0x90>
  2e:	0c80 0000 01e6 	cmpil #486,%d0
  34:	6744           	beqs 7a <ex_tabnext+0x7a>
  36:	0c80 0000 01e8 	cmpil #488,%d0
  3c:	6620           	bnes 5e <ex_tabnext+0x5e>
  3e:	2d7c 0000 270f 	movel #9999,%fp@(8)
  44:	0008 
  46:	266e fff4      	moveal %fp@(-12),%a3
  4a:	286e fff8      	moveal %fp@(-8),%a4
  4e:	4e5e           	unlk %fp
  50:	4ef9 0000 0000 	jmp 0 <ex_tabnext>
  56:	0c80 0000 01ee 	cmpil #494,%d0
  5c:	671c           	beqs 7a <ex_tabnext+0x7a>
  5e:	2f0b           	movel %a3,%sp@-
  60:	4eb9 0000 0000 	jsr 0 <ex_tabnext>
  66:	588f           	addql #4,%sp
  68:	4aab 0068      	tstl %a3@(104)
  6c:	670e           	beqs 7c <ex_tabnext+0x7c>
  6e:	266e fff4      	moveal %fp@(-12),%a3
  72:	286e fff8      	moveal %fp@(-8),%a4
  76:	4e5e           	unlk %fp
  78:	4e75           	rts
  7a:	7001           	moveq #1,%d0
  7c:	2d40 0008      	movel %d0,%fp@(8)
  80:	266e fff4      	moveal %fp@(-12),%a3
  84:	286e fff8      	moveal %fp@(-8),%a4
  88:	4e5e           	unlk %fp
  8a:	4ef9 0000 0000 	jmp 0 <ex_tabnext>
  90:	2853           	moveal %a3@,%a4
  92:	b8fc 0000      	cmpaw #0,%a4
  96:	6704           	beqs 9c <ex_tabnext+0x9c>
  98:	4a14           	tstb %a4@
  9a:	661c           	bnes b8 <ex_tabnext+0xb8>
  9c:	4aab 0024      	tstl %a3@(36)
  a0:	670e           	beqs b0 <ex_tabnext+0xb0>
  a2:	202b 002c      	movel %a3@(44),%d0
  a6:	6f66           	bles 10e <ex_tabnext+0x10e>
  a8:	4480           	negl %d0
  aa:	2d40 0008      	movel %d0,%fp@(8)
  ae:	60d0           	bras 80 <ex_tabnext+0x80>
  b0:	70ff           	moveq #-1,%d0
  b2:	2d40 0008      	movel %d0,%fp@(8)
  b6:	60c8           	bras 80 <ex_tabnext+0x80>
  b8:	2d4c fffc      	movel %a4,%fp@(-4)
  bc:	486e fffc      	pea %fp@(-4)
  c0:	4eb9 0000 0000 	jsr 0 <ex_tabnext>
  c6:	206e fffc      	moveal %fp@(-4),%a0
  ca:	588f           	addql #4,%sp
  cc:	b1cc           	cmpal %a4,%a0
  ce:	670e           	beqs de <ex_tabnext+0xde>
  d0:	0c14 002d      	cmpib #45,%a4@
  d4:	6708           	beqs de <ex_tabnext+0xde>
  d6:	4a10           	tstb %a0@
  d8:	6604           	bnes de <ex_tabnext+0xde>
  da:	4a80           	tstl %d0
  dc:	66ca           	bnes a8 <ex_tabnext+0xa8>
  de:	2f13           	movel %a3@,%sp@-
  e0:	4879 0000 0000 	pea 0 <ex_tabnext>
  e6:	4878 01e0      	pea 1e0 <ex_tabnext+0x1e0>
  ea:	4879 0000 0000 	pea 0 <ex_tabnext>
  f0:	4eb9 0000 0000 	jsr 0 <ex_tabnext>
  f6:	277c 0000 0000 	movel #0,%a3@(104)
  fc:	0068 
  fe:	4fef 0010      	lea %sp@(16),%sp
 102:	266e fff4      	moveal %fp@(-12),%a3
 106:	286e fff8      	moveal %fp@(-8),%a4
 10a:	4e5e           	unlk %fp
 10c:	4e75           	rts
 10e:	277c 0000 0000 	movel #0,%a3@(104)
 114:	0068 
 116:	266e fff4      	moveal %fp@(-12),%a3
 11a:	286e fff8      	moveal %fp@(-8),%a4
 11e:	4e5e           	unlk %fp
 120:	4e75           	rts

Disassembly of section .text.ex_stop:

00000000 <ex_stop>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	4eb9 0000 0000 	jsr 0 <ex_stop>
   a:	4a80           	tstl %d0
   c:	6600 009c      	bnew aa <ex_stop+0xaa>
  10:	206f 000c      	moveal %sp@(12),%a0
  14:	4aa8 0020      	tstl %a0@(32)
  18:	6700 0096      	beqw b0 <ex_stop+0xb0>
  1c:	42a7           	clrl %sp@-
  1e:	42a7           	clrl %sp@-
  20:	42a7           	clrl %sp@-
  22:	42a7           	clrl %sp@-
  24:	4878 0077      	pea 77 <ex_stop+0x77>
  28:	47f9 0000 0000 	lea 0 <ex_stop>,%a3
  2e:	4e93           	jsr %a3@
  30:	2f39 0000 0000 	movel 0 <ex_stop>,%sp@-
  36:	2039 0000 0000 	movel 0 <ex_stop>,%d0
  3c:	5380           	subql #1,%d0
  3e:	2f00           	movel %d0,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <ex_stop>
  46:	4878 000a      	pea a <ex_stop+0xa>
  4a:	4eb9 0000 0000 	jsr 0 <ex_stop>
  50:	4fef 0020      	lea %sp@(32),%sp
  54:	49f9 0000 0000 	lea 0 <ex_stop>,%a4
  5a:	4e94           	jsr %a4@
  5c:	4eb9 0000 0000 	jsr 0 <ex_stop>
  62:	4e94           	jsr %a4@
  64:	4878 0003      	pea 3 <ex_stop+0x3>
  68:	4eb9 0000 0000 	jsr 0 <ex_stop>
  6e:	4eb9 0000 0000 	jsr 0 <ex_stop>
  74:	4eb9 0000 0000 	jsr 0 <ex_stop>
  7a:	4eb9 0000 0000 	jsr 0 <ex_stop>
  80:	4eb9 0000 0000 	jsr 0 <ex_stop>
  86:	4eb9 0000 0000 	jsr 0 <ex_stop>
  8c:	4eb9 0000 0000 	jsr 0 <ex_stop>
  92:	4eb9 0000 0000 	jsr 0 <ex_stop>
  98:	42a7           	clrl %sp@-
  9a:	42a7           	clrl %sp@-
  9c:	42a7           	clrl %sp@-
  9e:	42a7           	clrl %sp@-
  a0:	4878 0076      	pea 76 <ex_stop+0x76>
  a4:	4e93           	jsr %a3@
  a6:	4fef 0018      	lea %sp@(24),%sp
  aa:	265f           	moveal %sp@+,%a3
  ac:	285f           	moveal %sp@+,%a4
  ae:	4e75           	rts
  b0:	4eb9 0000 0000 	jsr 0 <ex_stop>
  b6:	42a7           	clrl %sp@-
  b8:	42a7           	clrl %sp@-
  ba:	42a7           	clrl %sp@-
  bc:	42a7           	clrl %sp@-
  be:	4878 0077      	pea 77 <ex_stop+0x77>
  c2:	47f9 0000 0000 	lea 0 <ex_stop>,%a3
  c8:	4e93           	jsr %a3@
  ca:	2f39 0000 0000 	movel 0 <ex_stop>,%sp@-
  d0:	2039 0000 0000 	movel 0 <ex_stop>,%d0
  d6:	5380           	subql #1,%d0
  d8:	2f00           	movel %d0,%sp@-
  da:	4eb9 0000 0000 	jsr 0 <ex_stop>
  e0:	4878 000a      	pea a <ex_stop+0xa>
  e4:	4eb9 0000 0000 	jsr 0 <ex_stop>
  ea:	4fef 0020      	lea %sp@(32),%sp
  ee:	49f9 0000 0000 	lea 0 <ex_stop>,%a4
  f4:	4e94           	jsr %a4@
  f6:	4eb9 0000 0000 	jsr 0 <ex_stop>
  fc:	4e94           	jsr %a4@
  fe:	4878 0003      	pea 3 <ex_stop+0x3>
 102:	4eb9 0000 0000 	jsr 0 <ex_stop>
 108:	4eb9 0000 0000 	jsr 0 <ex_stop>
 10e:	4eb9 0000 0000 	jsr 0 <ex_stop>
 114:	4eb9 0000 0000 	jsr 0 <ex_stop>
 11a:	4eb9 0000 0000 	jsr 0 <ex_stop>
 120:	4eb9 0000 0000 	jsr 0 <ex_stop>
 126:	4eb9 0000 0000 	jsr 0 <ex_stop>
 12c:	4eb9 0000 0000 	jsr 0 <ex_stop>
 132:	42a7           	clrl %sp@-
 134:	42a7           	clrl %sp@-
 136:	42a7           	clrl %sp@-
 138:	42a7           	clrl %sp@-
 13a:	4878 0076      	pea 76 <ex_stop+0x76>
 13e:	4e93           	jsr %a3@
 140:	4fef 0018      	lea %sp@(24),%sp
 144:	6000 ff64      	braw aa <ex_stop+0xaa>

Disassembly of section .text.ex_digraphs:

00000000 <ex_digraphs>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2250           	moveal %a0@,%a1
   6:	4a11           	tstb %a1@
   8:	670a           	beqs 14 <ex_digraphs+0x14>
   a:	2f49 0004      	movel %a1,%sp@(4)
   e:	4ef9 0000 0000 	jmp 0 <ex_digraphs>
  14:	2f68 0020 0004 	movel %a0@(32),%sp@(4)
  1a:	4ef9 0000 0000 	jmp 0 <ex_digraphs>

Disassembly of section .text.ex_fold:

00000000 <ex_fold>:
   0:	4878 0001      	pea 1 <ex_fold+0x1>
   4:	4eb9 0000 0000 	jsr 0 <ex_fold>
   a:	588f           	addql #4,%sp
   c:	4a80           	tstl %d0
   e:	6602           	bnes 12 <ex_fold+0x12>
  10:	4e75           	rts
  12:	206f 0004      	moveal %sp@(4),%a0
  16:	2f28 002c      	movel %a0@(44),%sp@-
  1a:	2f28 0028      	movel %a0@(40),%sp@-
  1e:	4eb9 0000 0000 	jsr 0 <ex_fold>
  24:	508f           	addql #8,%sp
  26:	4e75           	rts

Disassembly of section .text.ex_undo:

00000000 <ex_undo>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	7001           	moveq #1,%d0
   6:	b0a8 0024      	cmpl %a0@(36),%d0
   a:	670c           	beqs 18 <ex_undo+0x18>
   c:	7001           	moveq #1,%d0
   e:	2f40 0004      	movel %d0,%sp@(4)
  12:	4ef9 0000 0000 	jmp 0 <ex_undo>
  18:	4878 0001      	pea 1 <ex_undo+0x1>
  1c:	42a7           	clrl %sp@-
  1e:	42a7           	clrl %sp@-
  20:	2f28 002c      	movel %a0@(44),%sp@-
  24:	4eb9 0000 0000 	jsr 0 <ex_undo>
  2a:	4fef 0010      	lea %sp@(16),%sp
  2e:	4e75           	rts

Disassembly of section .text.ex_tag:

00000000 <ex_tag>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2228 0014      	movel %a0@(20),%d1
   8:	2001           	movel %d1,%d0
   a:	d081           	addl %d1,%d0
   c:	d080           	addl %d0,%d0
   e:	d081           	addl %d1,%d0
  10:	d080           	addl %d0,%d0
  12:	d080           	addl %d0,%d0
  14:	43f9 0000 0000 	lea 0 <ex_tag>,%a1
  1a:	2471 0800      	moveal %a1@(0,%d0:l),%a2
  1e:	102a 0001      	moveb %a2@(1),%d0
  22:	0600 ffb2      	addib #-78,%d0
  26:	0c00 0025      	cmpib #37,%d0
  2a:	6240           	bhis 6c <ex_tag+0x6c>
  2c:	0280 0000 00ff 	andil #255,%d0
  32:	43f9 0000 0000 	lea 0 <ex_tag>,%a1
  38:	1031 0800      	moveb %a1@(0,%d0:l),%d0
  3c:	4880           	extw %d0
  3e:	3240           	moveaw %d0,%a1
  40:	0c12 006c      	cmpib #108,%a2@
  44:	6730           	beqs 76 <ex_tag+0x76>
  46:	2228 0020      	movel %a0@(32),%d1
  4a:	4aa8 0024      	tstl %a0@(36)
  4e:	6f34           	bles 84 <ex_tag+0x84>
  50:	2028 002c      	movel %a0@(44),%d0
  54:	4878 0001      	pea 1 <ex_tag+0x1>
  58:	2f01           	movel %d1,%sp@-
  5a:	2f00           	movel %d0,%sp@-
  5c:	2f09           	movel %a1,%sp@-
  5e:	2f10           	movel %a0@,%sp@-
  60:	4eb9 0000 0000 	jsr 0 <ex_tag>
  66:	4fef 0014      	lea %sp@(20),%sp
  6a:	4e75           	rts
  6c:	327c 0001      	moveaw #1,%a1
  70:	0c12 006c      	cmpib #108,%a2@
  74:	66d0           	bnes 46 <ex_tag+0x46>
  76:	327c 000b      	moveaw #11,%a1
  7a:	2228 0020      	movel %a0@(32),%d1
  7e:	4aa8 0024      	tstl %a0@(36)
  82:	6ecc           	bgts 50 <ex_tag+0x50>
  84:	7001           	moveq #1,%d0
  86:	4878 0001      	pea 1 <ex_tag+0x1>
  8a:	2f01           	movel %d1,%sp@-
  8c:	2f00           	movel %d0,%sp@-
  8e:	2f09           	movel %a1,%sp@-
  90:	2f10           	movel %a0@,%sp@-
  92:	4eb9 0000 0000 	jsr 0 <ex_tag>
  98:	4fef 0014      	lea %sp@(20),%sp
  9c:	4e75           	rts

Disassembly of section .text.ex_ptag:

00000000 <ex_ptag>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	23f9 0000 0000 	movel 0 <ex_ptag>,0 <ex_ptag>
   a:	0000 0000 
   e:	2228 0014      	movel %a0@(20),%d1
  12:	2001           	movel %d1,%d0
  14:	d081           	addl %d1,%d0
  16:	d080           	addl %d0,%d0
  18:	d081           	addl %d1,%d0
  1a:	d080           	addl %d0,%d0
  1c:	d080           	addl %d0,%d0
  1e:	43f9 0000 0000 	lea 0 <ex_ptag>,%a1
  24:	2471 0800      	moveal %a1@(0,%d0:l),%a2
  28:	102a 0002      	moveb %a2@(2),%d0
  2c:	0600 ffb2      	addib #-78,%d0
  30:	0c00 0025      	cmpib #37,%d0
  34:	6242           	bhis 78 <ex_ptag+0x78>
  36:	0280 0000 00ff 	andil #255,%d0
  3c:	43f9 0000 0000 	lea 0 <ex_ptag>,%a1
  42:	1031 0800      	moveb %a1@(0,%d0:l),%d0
  46:	4880           	extw %d0
  48:	3240           	moveaw %d0,%a1
  4a:	0c2a 006c 0001 	cmpib #108,%a2@(1)
  50:	6732           	beqs 84 <ex_ptag+0x84>
  52:	2228 0020      	movel %a0@(32),%d1
  56:	4aa8 0024      	tstl %a0@(36)
  5a:	6f36           	bles 92 <ex_ptag+0x92>
  5c:	2028 002c      	movel %a0@(44),%d0
  60:	4878 0001      	pea 1 <ex_ptag+0x1>
  64:	2f01           	movel %d1,%sp@-
  66:	2f00           	movel %d0,%sp@-
  68:	2f09           	movel %a1,%sp@-
  6a:	2f10           	movel %a0@,%sp@-
  6c:	4eb9 0000 0000 	jsr 0 <ex_ptag>
  72:	4fef 0014      	lea %sp@(20),%sp
  76:	4e75           	rts
  78:	327c 0001      	moveaw #1,%a1
  7c:	0c2a 006c 0001 	cmpib #108,%a2@(1)
  82:	66ce           	bnes 52 <ex_ptag+0x52>
  84:	327c 000b      	moveaw #11,%a1
  88:	2228 0020      	movel %a0@(32),%d1
  8c:	4aa8 0024      	tstl %a0@(36)
  90:	6eca           	bgts 5c <ex_ptag+0x5c>
  92:	7001           	moveq #1,%d0
  94:	4878 0001      	pea 1 <ex_ptag+0x1>
  98:	2f01           	movel %d1,%sp@-
  9a:	2f00           	movel %d0,%sp@-
  9c:	2f09           	movel %a1,%sp@-
  9e:	2f10           	movel %a0@,%sp@-
  a0:	4eb9 0000 0000 	jsr 0 <ex_ptag>
  a6:	4fef 0014      	lea %sp@(20),%sp
  aa:	4e75           	rts

Disassembly of section .text.ex_join:

00000000 <ex_join>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	226b 0028      	moveal %a3@(40),%a1
   a:	2079 0000 0000 	moveal 0 <ex_join>,%a0
  10:	2149 001c      	movel %a1,%a0@(28)
  14:	202b 002c      	movel %a3@(44),%d0
  18:	b089           	cmpl %a1,%d0
  1a:	661a           	bnes 36 <ex_join+0x36>
  1c:	7001           	moveq #1,%d0
  1e:	b0ab 0024      	cmpl %a3@(36),%d0
  22:	6d4e           	blts 72 <ex_join+0x72>
  24:	2079 0000 0000 	moveal 0 <ex_join>,%a0
  2a:	b3d0           	cmpal %a0@,%a1
  2c:	6774           	beqs a2 <ex_join+0xa2>
  2e:	2009           	movel %a1,%d0
  30:	5280           	addql #1,%d0
  32:	2740 002c      	movel %d0,%a3@(44)
  36:	4878 0001      	pea 1 <ex_join+0x1>
  3a:	4878 0001      	pea 1 <ex_join+0x1>
  3e:	4878 0001      	pea 1 <ex_join+0x1>
  42:	4aab 0020      	tstl %a3@(32)
  46:	57c1           	seq %d1
  48:	4881           	extw %d1
  4a:	48c1           	extl %d1
  4c:	4481           	negl %d1
  4e:	2f01           	movel %d1,%sp@-
  50:	2040           	moveal %d0,%a0
  52:	91c9           	subal %a1,%a0
  54:	4868 0001      	pea %a0@(1)
  58:	4eb9 0000 0000 	jsr 0 <ex_join>
  5e:	4878 0005      	pea 5 <ex_join+0x5>
  62:	4eb9 0000 0000 	jsr 0 <ex_join>
  68:	202b 0034      	movel %a3@(52),%d0
  6c:	4fef 0018      	lea %sp@(24),%sp
  70:	6604           	bnes 76 <ex_join+0x76>
  72:	265f           	moveal %sp@+,%a3
  74:	4e75           	rts
  76:	7201           	moveq #1,%d1
  78:	c280           	andl %d0,%d1
  7a:	2f01           	movel %d1,%sp@-
  7c:	7202           	moveq #2,%d1
  7e:	c280           	andl %d0,%d1
  80:	2f01           	movel %d1,%sp@-
  82:	2079 0000 0000 	moveal 0 <ex_join>,%a0
  88:	2f28 001c      	movel %a0@(28),%sp@-
  8c:	4eb9 0000 0000 	jsr 0 <ex_join>
  92:	7001           	moveq #1,%d0
  94:	23c0 0000 0000 	movel %d0,0 <ex_join>
  9a:	4fef 000c      	lea %sp@(12),%sp
  9e:	265f           	moveal %sp@+,%a3
  a0:	4e75           	rts
  a2:	265f           	moveal %sp@+,%a3
  a4:	4ef9 0000 0000 	jmp 0 <ex_join>

Disassembly of section .text.ex_operators:

00000000 <ex_operators>:
   0:	4fef ff9c      	lea %sp@(-100),%sp
   4:	2f0b           	movel %a3,%sp@-
   6:	266f 006c      	moveal %sp@(108),%a3
   a:	486f 0004      	pea %sp@(4)
   e:	4eb9 0000 0000 	jsr 0 <ex_operators>
  14:	2f6b 004c 000c 	movel %a3@(76),%sp@(12)
  1a:	222b 0028      	movel %a3@(40),%d1
  1e:	2f41 0024      	movel %d1,%sp@(36)
  22:	202b 002c      	movel %a3@(44),%d0
  26:	2f40 0030      	movel %d0,%sp@(48)
  2a:	9081           	subl %d1,%d0
  2c:	5280           	addql #1,%d0
  2e:	2f40 0048      	movel %d0,%sp@(72)
  32:	7001           	moveq #1,%d0
  34:	2f40 0010      	movel %d0,%sp@(16)
  38:	42b9 0000 0000 	clrl 0 <ex_operators>
  3e:	588f           	addql #4,%sp
  40:	0cab 0000 0246 	cmpil #582,%a3@(20)
  46:	0014 
  48:	666a           	bnes b4 <ex_operators+0xb4>
  4a:	4ab9 0000 0000 	tstl 0 <ex_operators>
  50:	6600 0088      	bnew da <ex_operators+0xda>
  54:	7202           	moveq #2,%d1
  56:	2f41 0004      	movel %d1,%sp@(4)
  5a:	4878 0001      	pea 1 <ex_operators+0x1>
  5e:	42a7           	clrl %sp@-
  60:	486f 000c      	pea %sp@(12)
  64:	4eb9 0000 0000 	jsr 0 <ex_operators>
  6a:	4fef 000c      	lea %sp@(12),%sp
  6e:	7002           	moveq #2,%d0
  70:	23c0 0000 0000 	movel %d0,0 <ex_operators>
  76:	202b 0034      	movel %a3@(52),%d0
  7a:	6608           	bnes 84 <ex_operators+0x84>
  7c:	265f           	moveal %sp@+,%a3
  7e:	4fef 0064      	lea %sp@(100),%sp
  82:	4e75           	rts
  84:	7201           	moveq #1,%d1
  86:	c280           	andl %d0,%d1
  88:	2f01           	movel %d1,%sp@-
  8a:	7202           	moveq #2,%d1
  8c:	c280           	andl %d0,%d1
  8e:	2f01           	movel %d1,%sp@-
  90:	2079 0000 0000 	moveal 0 <ex_operators>,%a0
  96:	2f28 001c      	movel %a0@(28),%sp@-
  9a:	4eb9 0000 0000 	jsr 0 <ex_operators>
  a0:	7001           	moveq #1,%d0
  a2:	23c0 0000 0000 	movel %d0,0 <ex_operators>
  a8:	4fef 000c      	lea %sp@(12),%sp
  ac:	265f           	moveal %sp@+,%a3
  ae:	4fef 0064      	lea %sp@(100),%sp
  b2:	4e75           	rts
  b4:	4eb9 0000 0000 	jsr 0 <ex_operators>
  ba:	2079 0000 0000 	moveal 0 <ex_operators>,%a0
  c0:	216b 0028 001c 	movel %a3@(40),%a0@(28)
  c6:	4878 0006      	pea 6 <ex_operators+0x6>
  ca:	4eb9 0000 0000 	jsr 0 <ex_operators>
  d0:	588f           	addql #4,%sp
  d2:	4ab9 0000 0000 	tstl 0 <ex_operators>
  d8:	6706           	beqs e0 <ex_operators+0xe0>
  da:	4eb9 0000 0000 	jsr 0 <ex_operators>
  e0:	202b 0014      	movel %a3@(20),%d0
  e4:	7271           	moveq #113,%d1
  e6:	b280           	cmpl %d0,%d1
  e8:	6740           	beqs 12a <ex_operators+0x12a>
  ea:	0c80 0000 0246 	cmpil #582,%d0
  f0:	6700 ff62      	beqw 54 <ex_operators+0x54>
  f4:	0c80 0000 024e 	cmpil #590,%d0
  fa:	6754           	beqs 150 <ex_operators+0x150>
  fc:	7004           	moveq #4,%d0
  fe:	2f40 0004      	movel %d0,%sp@(4)
 102:	2f2b 0048      	movel %a3@(72),%sp@-
 106:	42a7           	clrl %sp@-
 108:	486f 000c      	pea %sp@(12)
 10c:	4eb9 0000 0000 	jsr 0 <ex_operators>
 112:	4fef 000c      	lea %sp@(12),%sp
 116:	7002           	moveq #2,%d0
 118:	23c0 0000 0000 	movel %d0,0 <ex_operators>
 11e:	202b 0034      	movel %a3@(52),%d0
 122:	6700 ff58      	beqw 7c <ex_operators+0x7c>
 126:	6000 ff5c      	braw 84 <ex_operators+0x84>
 12a:	7001           	moveq #1,%d0
 12c:	2f40 0004      	movel %d0,%sp@(4)
 130:	486f 0004      	pea %sp@(4)
 134:	4eb9 0000 0000 	jsr 0 <ex_operators>
 13a:	588f           	addql #4,%sp
 13c:	7002           	moveq #2,%d0
 13e:	23c0 0000 0000 	movel %d0,0 <ex_operators>
 144:	202b 0034      	movel %a3@(52),%d0
 148:	6700 ff32      	beqw 7c <ex_operators+0x7c>
 14c:	6000 ff36      	braw 84 <ex_operators+0x84>
 150:	7005           	moveq #5,%d0
 152:	2f40 0004      	movel %d0,%sp@(4)
 156:	2f2b 0048      	movel %a3@(72),%sp@-
 15a:	42a7           	clrl %sp@-
 15c:	486f 000c      	pea %sp@(12)
 160:	4eb9 0000 0000 	jsr 0 <ex_operators>
 166:	4fef 000c      	lea %sp@(12),%sp
 16a:	60aa           	bras 116 <ex_operators+0x116>

Disassembly of section .text.handle_did_throw:

00000000 <handle_did_throw>:
   0:	48e7 101e      	moveml %d3/%a3-%fp,%sp@-
   4:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
   a:	2010           	movel %a0@,%d0
   c:	6700 011a      	beqw 128 <handle_did_throw+0x128>
  10:	5380           	subql #1,%d0
  12:	6600 00b8      	bnew cc <handle_did_throw+0xcc>
  16:	2868 0008      	moveal %a0@(8),%a4
  1a:	42a8 0008      	clrl %a0@(8)
  1e:	2f28 0010      	movel %a0@(16),%sp@-
  22:	2f28 000c      	movel %a0@(12),%sp@-
  26:	4878 0005      	pea 5 <handle_did_throw+0x5>
  2a:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
  30:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
  36:	42a8 000c      	clrl %a0@(12)
  3a:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
  40:	4fef 000c      	lea %sp@(12),%sp
  44:	4ab9 0000 0000 	tstl 0 <handle_did_throw>
  4a:	660e           	bnes 5a <handle_did_throw+0x5a>
  4c:	7201           	moveq #1,%d1
  4e:	23c1 0000 0000 	movel %d1,0 <handle_did_throw>
  54:	23c1 0000 0000 	movel %d1,0 <handle_did_throw>
  5a:	b8fc 0000      	cmpaw #0,%a4
  5e:	6700 009c      	beqw fc <handle_did_throw+0xfc>
  62:	2639 0000 0000 	movel 0 <handle_did_throw>,%d3
  68:	4df9 0000 0000 	lea 0 <handle_did_throw>,%fp
  6e:	4bf9 0000 0000 	lea 0 <handle_did_throw>,%a5
  74:	264c           	moveal %a4,%a3
  76:	2854           	moveal %a4@,%a4
  78:	23eb 0014 0000 	movel %a3@(20),0 <handle_did_throw>
  7e:	0000 
  80:	2f2b 0004      	movel %a3@(4),%sp@-
  84:	4e96           	jsr %fp@
  86:	2f2b 0004      	movel %a3@(4),%sp@-
  8a:	4e95           	jsr %a5@
  8c:	2f2b 000c      	movel %a3@(12),%sp@-
  90:	4e95           	jsr %a5@
  92:	2f0b           	movel %a3,%sp@-
  94:	4e95           	jsr %a5@
  96:	23c3 0000 0000 	movel %d3,0 <handle_did_throw>
  9c:	4fef 0010      	lea %sp@(16),%sp
  a0:	b8fc 0000      	cmpaw #0,%a4
  a4:	66ce           	bnes 74 <handle_did_throw+0x74>
  a6:	2039 0000 0000 	movel 0 <handle_did_throw>,%d0
  ac:	0680 07ff ffff 	addil #134217727,%d0
  b2:	eb88           	lsll #5,%d0
  b4:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
  ba:	2f30 0804      	movel %a0@(4,%d0:l),%sp@-
  be:	4e95           	jsr %a5@
  c0:	588f           	addql #4,%sp
  c2:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  c6:	4ef9 0000 0000 	jmp 0 <handle_did_throw>
  cc:	2f28 0010      	movel %a0@(16),%sp@-
  d0:	2f28 000c      	movel %a0@(12),%sp@-
  d4:	4878 0005      	pea 5 <handle_did_throw+0x5>
  d8:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
  de:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
  e4:	42a8 000c      	clrl %a0@(12)
  e8:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
  ee:	4fef 000c      	lea %sp@(12),%sp
  f2:	4ab9 0000 0000 	tstl 0 <handle_did_throw>
  f8:	6700 00e0      	beqw 1da <handle_did_throw+0x1da>
  fc:	4bf9 0000 0000 	lea 0 <handle_did_throw>,%a5
 102:	2039 0000 0000 	movel 0 <handle_did_throw>,%d0
 108:	0680 07ff ffff 	addil #134217727,%d0
 10e:	eb88           	lsll #5,%d0
 110:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
 116:	2f30 0804      	movel %a0@(4,%d0:l),%sp@-
 11a:	4e95           	jsr %a5@
 11c:	588f           	addql #4,%sp
 11e:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
 122:	4ef9 0000 0000 	jmp 0 <handle_did_throw>
 128:	2f28 0004      	movel %a0@(4),%sp@-
 12c:	4879 0000 0000 	pea 0 <handle_did_throw>
 132:	4878 0401      	pea 401 <handle_did_throw+0x401>
 136:	2f39 0000 0000 	movel 0 <handle_did_throw>,%sp@-
 13c:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
 142:	2f39 0000 0000 	movel 0 <handle_did_throw>,%sp@-
 148:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
 14e:	2600           	movel %d0,%d3
 150:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
 156:	2f28 0010      	movel %a0@(16),%sp@-
 15a:	2f28 000c      	movel %a0@(12),%sp@-
 15e:	4878 0005      	pea 5 <handle_did_throw+0x5>
 162:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
 168:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
 16e:	42a8 000c      	clrl %a0@(12)
 172:	4fef 0020      	lea %sp@(32),%sp
 176:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
 17c:	4ab9 0000 0000 	tstl 0 <handle_did_throw>
 182:	6740           	beqs 1c4 <handle_did_throw+0x1c4>
 184:	4a83           	tstl %d3
 186:	6700 ff74      	beqw fc <handle_did_throw+0xfc>
 18a:	2f03           	movel %d3,%sp@-
 18c:	4eb9 0000 0000 	jsr 0 <handle_did_throw>
 192:	2f03           	movel %d3,%sp@-
 194:	4bf9 0000 0000 	lea 0 <handle_did_throw>,%a5
 19a:	4e95           	jsr %a5@
 19c:	508f           	addql #8,%sp
 19e:	2039 0000 0000 	movel 0 <handle_did_throw>,%d0
 1a4:	0680 07ff ffff 	addil #134217727,%d0
 1aa:	eb88           	lsll #5,%d0
 1ac:	2079 0000 0000 	moveal 0 <handle_did_throw>,%a0
 1b2:	2f30 0804      	movel %a0@(4,%d0:l),%sp@-
 1b6:	4e95           	jsr %a5@
 1b8:	588f           	addql #4,%sp
 1ba:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
 1be:	4ef9 0000 0000 	jmp 0 <handle_did_throw>
 1c4:	7001           	moveq #1,%d0
 1c6:	23c0 0000 0000 	movel %d0,0 <handle_did_throw>
 1cc:	23c0 0000 0000 	movel %d0,0 <handle_did_throw>
 1d2:	4a83           	tstl %d3
 1d4:	66b4           	bnes 18a <handle_did_throw+0x18a>
 1d6:	6000 ff24      	braw fc <handle_did_throw+0xfc>
 1da:	7001           	moveq #1,%d0
 1dc:	23c0 0000 0000 	movel %d0,0 <handle_did_throw>
 1e2:	23c0 0000 0000 	movel %d0,0 <handle_did_throw>
 1e8:	4bf9 0000 0000 	lea 0 <handle_did_throw>,%a5
 1ee:	6000 ff12      	braw 102 <handle_did_throw+0x102>

Disassembly of section .text.getline_equal:

00000000 <getline_equal>:
   0:	202f 0004      	movel %sp@(4),%d0
   4:	206f 0008      	moveal %sp@(8),%a0
   8:	0c80 0000 0000 	cmpil #0,%d0
   e:	6610           	bnes 20 <getline_equal+0x20>
  10:	2028 000c      	movel %a0@(12),%d0
  14:	2068 0010      	moveal %a0@(16),%a0
  18:	0c80 0000 0000 	cmpil #0,%d0
  1e:	67f0           	beqs 10 <getline_equal+0x10>
  20:	b0af 000c      	cmpl %sp@(12),%d0
  24:	57c0           	seq %d0
  26:	4880           	extw %d0
  28:	48c0           	extl %d0
  2a:	4480           	negl %d0
  2c:	4e75           	rts

Disassembly of section .text.getline_cookie:

00000000 <getline_cookie>:
   0:	206f 0008      	moveal %sp@(8),%a0
   4:	0caf 0000 0000 	cmpil #0,%sp@(4)
   a:	0004 
   c:	6610           	bnes 1e <getline_cookie+0x1e>
   e:	2028 000c      	movel %a0@(12),%d0
  12:	2068 0010      	moveal %a0@(16),%a0
  16:	0c80 0000 0000 	cmpil #0,%d0
  1c:	67f0           	beqs e <getline_cookie+0xe>
  1e:	2008           	movel %a0,%d0
  20:	4e75           	rts

Disassembly of section .text.getline_peek:

00000000 <getline_peek>:
   0:	202f 0004      	movel %sp@(4),%d0
   4:	206f 0008      	moveal %sp@(8),%a0
   8:	0c80 0000 0000 	cmpil #0,%d0
   e:	661c           	bnes 2c <getline_peek+0x2c>
  10:	2250           	moveal %a0@,%a1
  12:	2028 0004      	movel %a0@(4),%d0
  16:	5280           	addql #1,%d0
  18:	b091           	cmpl %a1@,%d0
  1a:	6d1c           	blts 38 <getline_peek+0x38>
  1c:	2028 000c      	movel %a0@(12),%d0
  20:	2068 0010      	moveal %a0@(16),%a0
  24:	0c80 0000 0000 	cmpil #0,%d0
  2a:	67e4           	beqs 10 <getline_peek+0x10>
  2c:	0c80 0000 0000 	cmpil #0,%d0
  32:	6710           	beqs 44 <getline_peek+0x44>
  34:	7000           	moveq #0,%d0
  36:	4e75           	rts
  38:	2069 0010      	moveal %a1@(16),%a0
  3c:	e788           	lsll #3,%d0
  3e:	2030 0800      	movel %a0@(0,%d0:l),%d0
  42:	4e75           	rts
  44:	2f48 0004      	movel %a0,%sp@(4)
  48:	4ef9 0000 0000 	jmp 0 <getline_peek>

Disassembly of section .text.ex_errmsg:

00000000 <ex_errmsg>:
   0:	2f2f 0008      	movel %sp@(8),%sp@-
   4:	2f2f 0008      	movel %sp@(8),%sp@-
   8:	4878 01e0      	pea 1e0 <ex_errmsg+0x1e0>
   c:	4879 0000 0000 	pea 0 <ex_errmsg>
  12:	4eb9 0000 0000 	jsr 0 <ex_errmsg>
  18:	4fef 0010      	lea %sp@(16),%sp
  1c:	203c 0000 0000 	movel #0,%d0
  22:	4e75           	rts

Disassembly of section .text.ex_range_without_command:

00000000 <ex_range_without_command>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	206b 0008      	moveal %a3@(8),%a0
   a:	0c10 007c      	cmpib #124,%a0@
   e:	674e           	beqs 5e <ex_range_without_command+0x5e>
  10:	4ab9 0000 0000 	tstl 0 <ex_range_without_command>
  16:	663e           	bnes 56 <ex_range_without_command+0x56>
  18:	4aab 0024      	tstl %a3@(36)
  1c:	6732           	beqs 50 <ex_range_without_command+0x50>
  1e:	202b 002c      	movel %a3@(44),%d0
  22:	2079 0000 0000 	moveal 0 <ex_range_without_command>,%a0
  28:	b090           	cmpl %a0@,%d0
  2a:	6e00 009a      	bgtw c6 <ex_range_without_command+0xc6>
  2e:	4a80           	tstl %d0
  30:	6d00 00b0      	bltw e2 <ex_range_without_command+0xe2>
  34:	2079 0000 0000 	moveal 0 <ex_range_without_command>,%a0
  3a:	4a80           	tstl %d0
  3c:	6602           	bnes 40 <ex_range_without_command+0x40>
  3e:	7001           	moveq #1,%d0
  40:	2140 001c      	movel %d0,%a0@(28)
  44:	4878 0006      	pea 6 <ex_range_without_command+0x6>
  48:	4eb9 0000 0000 	jsr 0 <ex_range_without_command>
  4e:	588f           	addql #4,%sp
  50:	7000           	moveq #0,%d0
  52:	265f           	moveal %sp@+,%a3
  54:	4e75           	rts
  56:	b1fc 0000 0000 	cmpal #0,%a0
  5c:	67ba           	beqs 18 <ex_range_without_command+0x18>
  5e:	2039 0000 0000 	movel 0 <ex_range_without_command>,%d0
  64:	0cb9 000f 423f 	cmpil #999999,0 <ex_range_without_command>
  6a:	0000 0000 
  6e:	6706           	beqs 76 <ex_range_without_command+0x76>
  70:	0800 000e      	btst #14,%d0
  74:	6704           	beqs 7a <ex_range_without_command+0x7a>
  76:	4a40           	tstw %d0
  78:	6a9e           	bpls 18 <ex_range_without_command+0x18>
  7a:	277c 0000 0156 	movel #342,%a3@(20)
  80:	0014 
  82:	277c 0000 0501 	movel #1281,%a3@(24)
  88:	0018 
  8a:	2f0b           	movel %a3,%sp@-
  8c:	4eb9 0000 0000 	jsr 0 <ex_range_without_command>
  92:	588f           	addql #4,%sp
  94:	4a80           	tstl %d0
  96:	66ba           	bnes 52 <ex_range_without_command+0x52>
  98:	082b 0004 001a 	btst #4,%a3@(26)
  9e:	6618           	bnes b8 <ex_range_without_command+0xb8>
  a0:	4aab 0028      	tstl %a3@(40)
  a4:	6606           	bnes ac <ex_range_without_command+0xac>
  a6:	7001           	moveq #1,%d0
  a8:	2740 0028      	movel %d0,%a3@(40)
  ac:	4aab 002c      	tstl %a3@(44)
  b0:	6606           	bnes b8 <ex_range_without_command+0xb8>
  b2:	7001           	moveq #1,%d0
  b4:	2740 002c      	movel %d0,%a3@(44)
  b8:	2f0b           	movel %a3,%sp@-
  ba:	4eb9 0000 0000 	jsr 0 <ex_range_without_command>
  c0:	588f           	addql #4,%sp
  c2:	7000           	moveq #0,%d0
  c4:	608c           	bras 52 <ex_range_without_command+0x52>
  c6:	4878 002d      	pea 2d <ex_range_without_command+0x2d>
  ca:	2f39 0000 0000 	movel 0 <ex_range_without_command>,%sp@-
  d0:	4eb9 0000 0000 	jsr 0 <ex_range_without_command>
  d6:	508f           	addql #8,%sp
  d8:	4a80           	tstl %d0
  da:	6710           	beqs ec <ex_range_without_command+0xec>
  dc:	70ff           	moveq #-1,%d0
  de:	2740 002c      	movel %d0,%a3@(44)
  e2:	203c 0000 0000 	movel #0,%d0
  e8:	265f           	moveal %sp@+,%a3
  ea:	4e75           	rts
  ec:	2079 0000 0000 	moveal 0 <ex_range_without_command>,%a0
  f2:	2010           	movel %a0@,%d0
  f4:	2740 002c      	movel %d0,%a3@(44)
  f8:	6000 ff34      	braw 2e <ex_range_without_command+0x2e>

Disassembly of section .text.checkforcmd:

00000000 <checkforcmd>:
   0:	42a7           	clrl %sp@-
   2:	2f2f 0010      	movel %sp@(16),%sp@-
   6:	2f2f 0010      	movel %sp@(16),%sp@-
   a:	2f2f 0010      	movel %sp@(16),%sp@-
   e:	4eb9 0000 0000 	jsr 0 <checkforcmd>
  14:	4fef 0010      	lea %sp@(16),%sp
  18:	4e75           	rts

Disassembly of section .text.checkforcmd_noparen:

00000000 <checkforcmd_noparen>:
   0:	4878 0001      	pea 1 <checkforcmd_noparen+0x1>
   4:	2f2f 0010      	movel %sp@(16),%sp@-
   8:	2f2f 0010      	movel %sp@(16),%sp@-
   c:	2f2f 0010      	movel %sp@(16),%sp@-
  10:	4eb9 0000 0000 	jsr 0 <checkforcmd_noparen>
  16:	4fef 0010      	lea %sp@(16),%sp
  1a:	4e75           	rts

Disassembly of section .text.has_cmdmod:

00000000 <has_cmdmod>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2010           	movel %a0@,%d0
   6:	6710           	beqs 18 <has_cmdmod+0x18>
   8:	4aaf 0008      	tstl %sp@(8)
   c:	6604           	bnes 12 <has_cmdmod+0x12>
   e:	7001           	moveq #1,%d0
  10:	4e75           	rts
  12:	72f1           	moveq #-15,%d1
  14:	c081           	andl %d1,%d0
  16:	66f6           	bnes e <has_cmdmod+0xe>
  18:	4aa8 0004      	tstl %a0@(4)
  1c:	66f0           	bnes e <has_cmdmod+0xe>
  1e:	4aa8 006c      	tstl %a0@(108)
  22:	6eea           	bgts e <has_cmdmod+0xe>
  24:	4aa8 0008      	tstl %a0@(8)
  28:	66e4           	bnes e <has_cmdmod+0xe>
  2a:	4aa8 000c      	tstl %a0@(12)
  2e:	56c0           	sne %d0
  30:	4880           	extw %d0
  32:	48c0           	extl %d0
  34:	4480           	negl %d0
  36:	4e75           	rts

Disassembly of section .text.cmdmod_error:

00000000 <cmdmod_error>:
   0:	2239 0000 0000 	movel 0 <cmdmod_error>,%d1
   6:	0cb9 000f 423f 	cmpil #999999,0 <cmdmod_error>
   c:	0000 0000 
  10:	672a           	beqs 3c <cmdmod_error+0x3c>
  12:	2001           	movel %d1,%d0
  14:	0280 0000 4000 	andil #16384,%d0
  1a:	0801 000e      	btst #14,%d1
  1e:	671a           	beqs 3a <cmdmod_error+0x3a>
  20:	4a41           	tstw %d1
  22:	6b1c           	bmis 40 <cmdmod_error+0x40>
  24:	4aaf 0004      	tstl %sp@(4)
  28:	664e           	bnes 78 <cmdmod_error+0x78>
  2a:	4879 0000 0000 	pea 0 <cmdmod_error>
  30:	4eb9 0000 0000 	jsr 0 <cmdmod_error>
  36:	588f           	addql #4,%sp
  38:	7001           	moveq #1,%d0
  3a:	4e75           	rts
  3c:	4a41           	tstw %d1
  3e:	6a04           	bpls 44 <cmdmod_error+0x44>
  40:	7000           	moveq #0,%d0
  42:	4e75           	rts
  44:	4a81           	tstl %d1
  46:	66dc           	bnes 24 <cmdmod_error+0x24>
  48:	4ab9 0000 0000 	tstl 0 <cmdmod_error>
  4e:	6eda           	bgts 2a <cmdmod_error+0x2a>
  50:	2039 0000 0000 	movel 0 <cmdmod_error>,%d0
  56:	80b9 0000 0000 	orl 0 <cmdmod_error>,%d0
  5c:	66cc           	bnes 2a <cmdmod_error+0x2a>
  5e:	4ab9 0000 0000 	tstl 0 <cmdmod_error>
  64:	67d4           	beqs 3a <cmdmod_error+0x3a>
  66:	4879 0000 0000 	pea 0 <cmdmod_error>
  6c:	4eb9 0000 0000 	jsr 0 <cmdmod_error>
  72:	588f           	addql #4,%sp
  74:	7001           	moveq #1,%d0
  76:	60c2           	bras 3a <cmdmod_error+0x3a>
  78:	70f1           	moveq #-15,%d0
  7a:	c280           	andl %d0,%d1
  7c:	67ca           	beqs 48 <cmdmod_error+0x48>
  7e:	4879 0000 0000 	pea 0 <cmdmod_error>
  84:	4eb9 0000 0000 	jsr 0 <cmdmod_error>
  8a:	588f           	addql #4,%sp
  8c:	7001           	moveq #1,%d0
  8e:	60aa           	bras 3a <cmdmod_error+0x3a>

Disassembly of section .text.apply_cmdmod:

00000000 <apply_cmdmod>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2013           	movel %a3@,%d0
   8:	0800 0000      	btst #0,%d0
   c:	6706           	beqs 14 <apply_cmdmod+0x14>
   e:	4aab 0074      	tstl %a3@(116)
  12:	6778           	beqs 8c <apply_cmdmod+0x8c>
  14:	222b 006c      	movel %a3@(108),%d1
  18:	6f1a           	bles 34 <apply_cmdmod+0x34>
  1a:	4aab 0078      	tstl %a3@(120)
  1e:	660c           	bnes 2c <apply_cmdmod+0x2c>
  20:	2439 0000 0000 	movel 0 <apply_cmdmod>,%d2
  26:	5282           	addql #1,%d2
  28:	2742 0078      	movel %d2,%a3@(120)
  2c:	5381           	subql #1,%d1
  2e:	23c1 0000 0000 	movel %d1,0 <apply_cmdmod>
  34:	720a           	moveq #10,%d1
  36:	c280           	andl %d0,%d1
  38:	6732           	beqs 6c <apply_cmdmod+0x6c>
  3a:	4aab 007c      	tstl %a3@(124)
  3e:	6614           	bnes 54 <apply_cmdmod+0x54>
  40:	2239 0000 0000 	movel 0 <apply_cmdmod>,%d1
  46:	5281           	addql #1,%d1
  48:	2741 007c      	movel %d1,%a3@(124)
  4c:	2779 0000 0000 	movel 0 <apply_cmdmod>,%a3@(128)
  52:	0080 
  54:	0800 0001      	btst #1,%d0
  58:	6706           	beqs 60 <apply_cmdmod+0x60>
  5a:	52b9 0000 0000 	addql #1,0 <apply_cmdmod>
  60:	0800 0003      	btst #3,%d0
  64:	6706           	beqs 6c <apply_cmdmod+0x6c>
  66:	42b9 0000 0000 	clrl 0 <apply_cmdmod>
  6c:	0800 0002      	btst #2,%d0
  70:	670a           	beqs 7c <apply_cmdmod+0x7c>
  72:	52b9 0000 0000 	addql #1,0 <apply_cmdmod>
  78:	52ab 0084      	addql #1,%a3@(132)
  7c:	0800 0004      	btst #4,%d0
  80:	6706           	beqs 88 <apply_cmdmod+0x88>
  82:	4aab 0070      	tstl %a3@(112)
  86:	6714           	beqs 9c <apply_cmdmod+0x9c>
  88:	265f           	moveal %sp@+,%a3
  8a:	4e75           	rts
  8c:	52b9 0000 0000 	addql #1,0 <apply_cmdmod>
  92:	7201           	moveq #1,%d1
  94:	2741 0074      	movel %d1,%a3@(116)
  98:	6000 ff7a      	braw 14 <apply_cmdmod+0x14>
  9c:	2f39 0000 0000 	movel 0 <apply_cmdmod>,%sp@-
  a2:	4eb9 0000 0000 	jsr 0 <apply_cmdmod>
  a8:	2740 0070      	movel %d0,%a3@(112)
  ac:	4878 fffa      	pea fffffffa <apply_cmdmod+0xfffffffa>
  b0:	4878 0001      	pea 1 <apply_cmdmod+0x1>
  b4:	4879 0000 0000 	pea 0 <apply_cmdmod>
  ba:	4878 ffff      	pea ffffffff <apply_cmdmod+0xffffffff>
  be:	4879 0000 0000 	pea 0 <apply_cmdmod>
  c4:	4eb9 0000 0000 	jsr 0 <apply_cmdmod>
  ca:	4fef 0018      	lea %sp@(24),%sp
  ce:	265f           	moveal %sp@+,%a3
  d0:	4e75           	rts

Disassembly of section .text.undo_cmdmod:

00000000 <undo_cmdmod>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	202b 0078      	movel %a3@(120),%d0
   a:	6f0c           	bles 18 <undo_cmdmod+0x18>
   c:	5380           	subql #1,%d0
   e:	23c0 0000 0000 	movel %d0,0 <undo_cmdmod>
  14:	42ab 0078      	clrl %a3@(120)
  18:	4aab 0074      	tstl %a3@(116)
  1c:	670a           	beqs 28 <undo_cmdmod+0x28>
  1e:	53b9 0000 0000 	subql #1,0 <undo_cmdmod>
  24:	42ab 0074      	clrl %a3@(116)
  28:	202b 0070      	movel %a3@(112),%d0
  2c:	672c           	beqs 5a <undo_cmdmod+0x5a>
  2e:	4878 fffa      	pea fffffffa <undo_cmdmod+0xfffffffa>
  32:	4878 0001      	pea 1 <undo_cmdmod+0x1>
  36:	2f00           	movel %d0,%sp@-
  38:	4878 ffff      	pea ffffffff <undo_cmdmod+0xffffffff>
  3c:	4879 0000 0000 	pea 0 <undo_cmdmod>
  42:	4eb9 0000 0000 	jsr 0 <undo_cmdmod>
  48:	2f2b 0070      	movel %a3@(112),%sp@-
  4c:	4eb9 0000 0000 	jsr 0 <undo_cmdmod>
  52:	42ab 0070      	clrl %a3@(112)
  56:	4fef 0018      	lea %sp@(24),%sp
  5a:	2f2b 000c      	movel %a3@(12),%sp@-
  5e:	4eb9 0000 0000 	jsr 0 <undo_cmdmod>
  64:	202b 007c      	movel %a3@(124),%d0
  68:	588f           	addql #4,%sp
  6a:	6f48           	bles b4 <undo_cmdmod+0xb4>
  6c:	4ab9 0000 0000 	tstl 0 <undo_cmdmod>
  72:	6644           	bnes b8 <undo_cmdmod+0xb8>
  74:	5380           	subql #1,%d0
  76:	23c0 0000 0000 	movel %d0,0 <undo_cmdmod>
  7c:	202b 0084      	movel %a3@(132),%d0
  80:	91b9 0000 0000 	subl %d0,0 <undo_cmdmod>
  86:	2039 0000 0000 	movel 0 <undo_cmdmod>,%d0
  8c:	6b3c           	bmis ca <undo_cmdmod+0xca>
  8e:	23c0 0000 0000 	movel %d0,0 <undo_cmdmod>
  94:	23eb 0080 0000 	movel %a3@(128),0 <undo_cmdmod>
  9a:	0000 
  9c:	4eb9 0000 0000 	jsr 0 <undo_cmdmod>
  a2:	4a80           	tstl %d0
  a4:	6706           	beqs ac <undo_cmdmod+0xac>
  a6:	42b9 0000 0000 	clrl 0 <undo_cmdmod>
  ac:	42ab 007c      	clrl %a3@(124)
  b0:	42ab 0084      	clrl %a3@(132)
  b4:	265f           	moveal %sp@+,%a3
  b6:	4e75           	rts
  b8:	b0b9 0000 0000 	cmpl 0 <undo_cmdmod>,%d0
  be:	6ebc           	bgts 7c <undo_cmdmod+0x7c>
  c0:	5380           	subql #1,%d0
  c2:	23c0 0000 0000 	movel %d0,0 <undo_cmdmod>
  c8:	60b2           	bras 7c <undo_cmdmod+0x7c>
  ca:	7000           	moveq #0,%d0
  cc:	60c0           	bras 8e <undo_cmdmod+0x8e>

Disassembly of section .text.skip_option_env_lead:

00000000 <skip_option_env_lead>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	1010           	moveb %a0@,%d0
   6:	0c00 0026      	cmpib #38,%d0
   a:	670a           	beqs 16 <skip_option_env_lead+0x16>
   c:	0c00 0024      	cmpib #36,%d0
  10:	6714           	beqs 26 <skip_option_env_lead+0x26>
  12:	2008           	movel %a0,%d0
  14:	4e75           	rts
  16:	1028 0001      	moveb %a0@(1),%d0
  1a:	0c00 006c      	cmpib #108,%d0
  1e:	670c           	beqs 2c <skip_option_env_lead+0x2c>
  20:	0c00 0067      	cmpib #103,%d0
  24:	6706           	beqs 2c <skip_option_env_lead+0x2c>
  26:	2008           	movel %a0,%d0
  28:	5280           	addql #1,%d0
  2a:	4e75           	rts
  2c:	0c28 003a 0002 	cmpib #58,%a0@(2)
  32:	66f2           	bnes 26 <skip_option_env_lead+0x26>
  34:	2008           	movel %a0,%d0
  36:	5680           	addql #3,%d0
  38:	4e75           	rts

Disassembly of section .text.number_method:

00000000 <number_method>:
   0:	2f03           	movel %d3,%sp@-
   2:	262f 0008      	movel %sp@(8),%d3
   6:	2f03           	movel %d3,%sp@-
   8:	4eb9 0000 0000 	jsr 0 <number_method>
   e:	588f           	addql #4,%sp
  10:	b083           	cmpl %d3,%d0
  12:	6206           	bhis 1a <number_method+0x1a>
  14:	7000           	moveq #0,%d0
  16:	261f           	movel %sp@+,%d3
  18:	4e75           	rts
  1a:	2f00           	movel %d0,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <number_method>
  22:	2040           	moveal %d0,%a0
  24:	588f           	addql #4,%sp
  26:	0c10 002d      	cmpib #45,%a0@
  2a:	66e8           	bnes 14 <number_method+0x14>
  2c:	0c28 003e 0001 	cmpib #62,%a0@(1)
  32:	57c0           	seq %d0
  34:	4880           	extw %d0
  36:	48c0           	extl %d0
  38:	4480           	negl %d0
  3a:	261f           	movel %sp@+,%d3
  3c:	4e75           	rts

Disassembly of section .text.modifier_len:

00000000 <modifier_len>:
   0:	48e7 181c      	moveml %d3-%d4/%a3-%a5,%sp@-
   4:	2a6f 0018      	moveal %sp@(24),%a5
   8:	1815           	moveb %a5@,%d4
   a:	7600           	moveq #0,%d3
   c:	1604           	moveb %d4,%d3
   e:	307c ffd0      	moveaw #-48,%a0
  12:	d1c3           	addal %d3,%a0
  14:	7009           	moveq #9,%d0
  16:	b088           	cmpl %a0,%d0
  18:	6470           	bccs 8a <modifier_len+0x8a>
  1a:	264d           	moveal %a5,%a3
  1c:	49f9 0000 0000 	lea 0 <modifier_len>,%a4
  22:	7060           	moveq #96,%d0
  24:	b083           	cmpl %d3,%d0
  26:	6c4a           	bges 72 <modifier_len+0x72>
  28:	45f9 0000 0000 	lea 0 <modifier_len>,%a2
  2e:	1004           	moveb %d4,%d0
  30:	93c9           	subal %a1,%a1
  32:	7400           	moveq #0,%d2
  34:	1400           	moveb %d0,%d2
  36:	1232 9800      	moveb %a2@(0,%a1:l),%d1
  3a:	4881           	extw %d1
  3c:	3041           	moveaw %d1,%a0
  3e:	b1c2           	cmpal %d2,%a0
  40:	6638           	bnes 7a <modifier_len+0x7a>
  42:	5289           	addql #1,%a1
  44:	1033 9800      	moveb %a3@(0,%a1:l),%d0
  48:	66e8           	bnes 32 <modifier_len+0x32>
  4a:	b3ec 0004      	cmpal %a4@(4),%a1
  4e:	6d0a           	blts 5a <modifier_len+0x5a>
  50:	bbcb           	cmpal %a3,%a5
  52:	6756           	beqs aa <modifier_len+0xaa>
  54:	4aac 0008      	tstl %a4@(8)
  58:	6650           	bnes aa <modifier_len+0xaa>
  5a:	49ec 000c      	lea %a4@(12),%a4
  5e:	b9fc 0000 0000 	cmpal #0,%a4
  64:	670c           	beqs 72 <modifier_len+0x72>
  66:	2454           	moveal %a4@,%a2
  68:	1012           	moveb %a2@,%d0
  6a:	4880           	extw %d0
  6c:	3040           	moveaw %d0,%a0
  6e:	b688           	cmpl %a0,%d3
  70:	6cbc           	bges 2e <modifier_len+0x2e>
  72:	7000           	moveq #0,%d0
  74:	4cdf 3818      	moveml %sp@+,%d3-%d4/%a3-%a5
  78:	4e75           	rts
  7a:	0200 ffdf      	andib #-33,%d0
  7e:	0600 ffbf      	addib #-65,%d0
  82:	0c00 0019      	cmpib #25,%d0
  86:	63d2           	blss 5a <modifier_len+0x5a>
  88:	60c0           	bras 4a <modifier_len+0x4a>
  8a:	486d 0001      	pea %a5@(1)
  8e:	4eb9 0000 0000 	jsr 0 <modifier_len>
  94:	2f00           	movel %d0,%sp@-
  96:	4eb9 0000 0000 	jsr 0 <modifier_len>
  9c:	2640           	moveal %d0,%a3
  9e:	1813           	moveb %a3@,%d4
  a0:	508f           	addql #8,%sp
  a2:	7600           	moveq #0,%d3
  a4:	1604           	moveb %d4,%d3
  a6:	6000 ff74      	braw 1c <modifier_len+0x1c>
  aa:	200b           	movel %a3,%d0
  ac:	908d           	subl %a5,%d0
  ae:	d089           	addl %a1,%d0
  b0:	4cdf 3818      	moveml %sp@+,%d3-%d4/%a3-%a5
  b4:	4e75           	rts

Disassembly of section .text.ex_command_attrs:

00000000 <ex_command_attrs>:
   0:	4fef ffbc      	lea %sp@(-68),%sp
   4:	48e7 1b18      	moveml %d3-%d4/%d6-%d7/%a3-%a4,%sp@-
   8:	282f 0060      	movel %sp@(96),%d4
   c:	262f 0064      	movel %sp@(100),%d3
  10:	0803 0002      	btst #2,%d3
  14:	6700 00fe      	beqw 114 <ex_command_attrs+0x114>
  18:	707f           	moveq #127,%d0
  1a:	4600           	notb %d0
  1c:	c083           	andl %d3,%d0
  1e:	0803 0004      	btst #4,%d3
  22:	6600 01f2      	bnew 216 <ex_command_attrs+0x216>
  26:	4a80           	tstl %d0
  28:	6700 020e      	beqw 238 <ex_command_attrs+0x238>
  2c:	203c 0000 0000 	movel #0,%d0
  32:	2f00           	movel %d0,%sp@-
  34:	4879 0000 0000 	pea 0 <ex_command_attrs>
  3a:	2f04           	movel %d4,%sp@-
  3c:	47f9 0000 0000 	lea 0 <ex_command_attrs>,%a3
  42:	4e93           	jsr %a3@
  44:	2203           	movel %d3,%d1
  46:	0281 0000 0400 	andil #1024,%d1
  4c:	4fef 000c      	lea %sp@(12),%sp
  50:	0803 0000      	btst #0,%d3
  54:	6700 00ea      	beqw 140 <ex_command_attrs+0x140>
  58:	0803 0005      	btst #5,%d3
  5c:	6700 00f0      	beqw 14e <ex_command_attrs+0x14e>
  60:	203c 0000 0000 	movel #0,%d0
  66:	4a81           	tstl %d1
  68:	6600 00f8      	bnew 162 <ex_command_attrs+0x162>
  6c:	7cff           	moveq #-1,%d6
  6e:	7eff           	moveq #-1,%d7
  70:	2f00           	movel %d0,%sp@-
  72:	4879 0000 0000 	pea 0 <ex_command_attrs>
  78:	2f04           	movel %d4,%sp@-
  7a:	4e93           	jsr %a3@
  7c:	2f07           	movel %d7,%sp@-
  7e:	2f06           	movel %d6,%sp@-
  80:	4879 0000 0000 	pea 0 <ex_command_attrs>
  86:	2f04           	movel %d4,%sp@-
  88:	4eb9 0000 0000 	jsr 0 <ex_command_attrs>
  8e:	2403           	movel %d3,%d2
  90:	e28a           	lsrl #1,%d2
  92:	4280           	clrl %d0
  94:	4281           	clrl %d1
  96:	7201           	moveq #1,%d1
  98:	c282           	andl %d2,%d1
  9a:	2f01           	movel %d1,%sp@-
  9c:	2f00           	movel %d0,%sp@-
  9e:	4879 0000 0000 	pea 0 <ex_command_attrs>
  a4:	2f04           	movel %d4,%sp@-
  a6:	49f9 0000 0000 	lea 0 <ex_command_attrs>,%a4
  ac:	4e94           	jsr %a4@
  ae:	4fef 002c      	lea %sp@(44),%sp
  b2:	2403           	movel %d3,%d2
  b4:	e08a           	lsrl #8,%d2
  b6:	4280           	clrl %d0
  b8:	4281           	clrl %d1
  ba:	7201           	moveq #1,%d1
  bc:	c282           	andl %d2,%d1
  be:	2f01           	movel %d1,%sp@-
  c0:	2f00           	movel %d0,%sp@-
  c2:	4879 0000 0000 	pea 0 <ex_command_attrs>
  c8:	2f04           	movel %d4,%sp@-
  ca:	4e94           	jsr %a4@
  cc:	7009           	moveq #9,%d0
  ce:	e0ab           	lsrl %d0,%d3
  d0:	4280           	clrl %d0
  d2:	4281           	clrl %d1
  d4:	7201           	moveq #1,%d1
  d6:	c283           	andl %d3,%d1
  d8:	2f01           	movel %d1,%sp@-
  da:	2f00           	movel %d0,%sp@-
  dc:	4879 0000 0000 	pea 0 <ex_command_attrs>
  e2:	2f04           	movel %d4,%sp@-
  e4:	4e94           	jsr %a4@
  e6:	4fef 0020      	lea %sp@(32),%sp
  ea:	202f 0068      	movel %sp@(104),%d0
  ee:	d080           	addl %d0,%d0
  f0:	d080           	addl %d0,%d0
  f2:	41f9 0000 0000 	lea 0 <ex_command_attrs>,%a0
  f8:	2f30 0800      	movel %a0@(0,%d0:l),%sp@-
  fc:	4879 0000 0000 	pea 0 <ex_command_attrs>
 102:	2f04           	movel %d4,%sp@-
 104:	4e93           	jsr %a3@
 106:	4fef 000c      	lea %sp@(12),%sp
 10a:	4cdf 18d8      	moveml %sp@+,%d3-%d4/%d6-%d7/%a3-%a4
 10e:	4fef 0044      	lea %sp@(68),%sp
 112:	4e75           	rts
 114:	203c 0000 0000 	movel #0,%d0
 11a:	2f00           	movel %d0,%sp@-
 11c:	4879 0000 0000 	pea 0 <ex_command_attrs>
 122:	2f04           	movel %d4,%sp@-
 124:	47f9 0000 0000 	lea 0 <ex_command_attrs>,%a3
 12a:	4e93           	jsr %a3@
 12c:	2203           	movel %d3,%d1
 12e:	0281 0000 0400 	andil #1024,%d1
 134:	4fef 000c      	lea %sp@(12),%sp
 138:	0803 0000      	btst #0,%d3
 13c:	6600 ff1a      	bnew 58 <ex_command_attrs+0x58>
 140:	203c 0000 0000 	movel #0,%d0
 146:	4a81           	tstl %d1
 148:	6700 ff22      	beqw 6c <ex_command_attrs+0x6c>
 14c:	6014           	bras 162 <ex_command_attrs+0x162>
 14e:	203c 0000 0000 	movel #0,%d0
 154:	4aaf 006c      	tstl %sp@(108)
 158:	6d00 ff0c      	bltw 66 <ex_command_attrs+0x66>
 15c:	4a81           	tstl %d1
 15e:	6700 00f6      	beqw 256 <ex_command_attrs+0x256>
 162:	2c2f 006c      	movel %sp@(108),%d6
 166:	6b00 00c2      	bmiw 22a <ex_command_attrs+0x22a>
 16a:	2e06           	movel %d6,%d7
 16c:	5bc6           	smi %d6
 16e:	4886           	extw %d6
 170:	48c6           	extl %d6
 172:	2f00           	movel %d0,%sp@-
 174:	4879 0000 0000 	pea 0 <ex_command_attrs>
 17a:	2f04           	movel %d4,%sp@-
 17c:	4e93           	jsr %a3@
 17e:	2f07           	movel %d7,%sp@-
 180:	2f06           	movel %d6,%sp@-
 182:	4879 0000 0000 	pea 0 <ex_command_attrs>
 188:	2f04           	movel %d4,%sp@-
 18a:	4eb9 0000 0000 	jsr 0 <ex_command_attrs>
 190:	2403           	movel %d3,%d2
 192:	e28a           	lsrl #1,%d2
 194:	4280           	clrl %d0
 196:	4281           	clrl %d1
 198:	7201           	moveq #1,%d1
 19a:	c282           	andl %d2,%d1
 19c:	2f01           	movel %d1,%sp@-
 19e:	2f00           	movel %d0,%sp@-
 1a0:	4879 0000 0000 	pea 0 <ex_command_attrs>
 1a6:	2f04           	movel %d4,%sp@-
 1a8:	49f9 0000 0000 	lea 0 <ex_command_attrs>,%a4
 1ae:	4e94           	jsr %a4@
 1b0:	4fef 002c      	lea %sp@(44),%sp
 1b4:	2403           	movel %d3,%d2
 1b6:	e08a           	lsrl #8,%d2
 1b8:	4280           	clrl %d0
 1ba:	4281           	clrl %d1
 1bc:	7201           	moveq #1,%d1
 1be:	c282           	andl %d2,%d1
 1c0:	2f01           	movel %d1,%sp@-
 1c2:	2f00           	movel %d0,%sp@-
 1c4:	4879 0000 0000 	pea 0 <ex_command_attrs>
 1ca:	2f04           	movel %d4,%sp@-
 1cc:	4e94           	jsr %a4@
 1ce:	7009           	moveq #9,%d0
 1d0:	e0ab           	lsrl %d0,%d3
 1d2:	4280           	clrl %d0
 1d4:	4281           	clrl %d1
 1d6:	7201           	moveq #1,%d1
 1d8:	c283           	andl %d3,%d1
 1da:	2f01           	movel %d1,%sp@-
 1dc:	2f00           	movel %d0,%sp@-
 1de:	4879 0000 0000 	pea 0 <ex_command_attrs>
 1e4:	2f04           	movel %d4,%sp@-
 1e6:	4e94           	jsr %a4@
 1e8:	4fef 0020      	lea %sp@(32),%sp
 1ec:	202f 0068      	movel %sp@(104),%d0
 1f0:	d080           	addl %d0,%d0
 1f2:	d080           	addl %d0,%d0
 1f4:	41f9 0000 0000 	lea 0 <ex_command_attrs>,%a0
 1fa:	2f30 0800      	movel %a0@(0,%d0:l),%sp@-
 1fe:	4879 0000 0000 	pea 0 <ex_command_attrs>
 204:	2f04           	movel %d4,%sp@-
 206:	4e93           	jsr %a3@
 208:	4fef 000c      	lea %sp@(12),%sp
 20c:	4cdf 18d8      	moveml %sp@+,%d3-%d4/%d6-%d7/%a3-%a4
 210:	4fef 0044      	lea %sp@(68),%sp
 214:	4e75           	rts
 216:	4a80           	tstl %d0
 218:	6728           	beqs 242 <ex_command_attrs+0x242>
 21a:	0803 001e      	btst #30,%d3
 21e:	672c           	beqs 24c <ex_command_attrs+0x24c>
 220:	203c 0000 0000 	movel #0,%d0
 226:	6000 fe0a      	braw 32 <ex_command_attrs+0x32>
 22a:	7c00           	moveq #0,%d6
 22c:	2e06           	movel %d6,%d7
 22e:	5bc6           	smi %d6
 230:	4886           	extw %d6
 232:	48c6           	extl %d6
 234:	6000 ff3c      	braw 172 <ex_command_attrs+0x172>
 238:	203c 0000 0000 	movel #0,%d0
 23e:	6000 fdf2      	braw 32 <ex_command_attrs+0x32>
 242:	203c 0000 0000 	movel #0,%d0
 248:	6000 fde8      	braw 32 <ex_command_attrs+0x32>
 24c:	203c 0000 0000 	movel #0,%d0
 252:	6000 fdde      	braw 32 <ex_command_attrs+0x32>
 256:	2f2f 006c      	movel %sp@(108),%sp@-
 25a:	4879 0000 0000 	pea 0 <ex_command_attrs>
 260:	4878 0041      	pea 41 <ex_command_attrs+0x41>
 264:	49ef 0027      	lea %sp@(39),%a4
 268:	2f0c           	movel %a4,%sp@-
 26a:	4eb9 0000 0000 	jsr 0 <ex_command_attrs>
 270:	4fef 0010      	lea %sp@(16),%sp
 274:	7cff           	moveq #-1,%d6
 276:	7eff           	moveq #-1,%d7
 278:	200c           	movel %a4,%d0
 27a:	2f00           	movel %d0,%sp@-
 27c:	4879 0000 0000 	pea 0 <ex_command_attrs>
 282:	2f04           	movel %d4,%sp@-
 284:	4e93           	jsr %a3@
 286:	2f07           	movel %d7,%sp@-
 288:	2f06           	movel %d6,%sp@-
 28a:	4879 0000 0000 	pea 0 <ex_command_attrs>
 290:	2f04           	movel %d4,%sp@-
 292:	4eb9 0000 0000 	jsr 0 <ex_command_attrs>
 298:	2403           	movel %d3,%d2
 29a:	e28a           	lsrl #1,%d2
 29c:	4280           	clrl %d0
 29e:	4281           	clrl %d1
 2a0:	7201           	moveq #1,%d1
 2a2:	c282           	andl %d2,%d1
 2a4:	2f01           	movel %d1,%sp@-
 2a6:	2f00           	movel %d0,%sp@-
 2a8:	4879 0000 0000 	pea 0 <ex_command_attrs>
 2ae:	2f04           	movel %d4,%sp@-
 2b0:	49f9 0000 0000 	lea 0 <ex_command_attrs>,%a4
 2b6:	4e94           	jsr %a4@
 2b8:	4fef 002c      	lea %sp@(44),%sp
 2bc:	2403           	movel %d3,%d2
 2be:	e08a           	lsrl #8,%d2
 2c0:	4280           	clrl %d0
 2c2:	4281           	clrl %d1
 2c4:	7201           	moveq #1,%d1
 2c6:	c282           	andl %d2,%d1
 2c8:	2f01           	movel %d1,%sp@-
 2ca:	2f00           	movel %d0,%sp@-
 2cc:	4879 0000 0000 	pea 0 <ex_command_attrs>
 2d2:	2f04           	movel %d4,%sp@-
 2d4:	4e94           	jsr %a4@
 2d6:	7009           	moveq #9,%d0
 2d8:	e0ab           	lsrl %d0,%d3
 2da:	4280           	clrl %d0
 2dc:	4281           	clrl %d1
 2de:	7201           	moveq #1,%d1
 2e0:	c283           	andl %d3,%d1
 2e2:	2f01           	movel %d1,%sp@-
 2e4:	2f00           	movel %d0,%sp@-
 2e6:	4879 0000 0000 	pea 0 <ex_command_attrs>
 2ec:	2f04           	movel %d4,%sp@-
 2ee:	4e94           	jsr %a4@
 2f0:	4fef 0020      	lea %sp@(32),%sp
 2f4:	202f 0068      	movel %sp@(104),%d0
 2f8:	d080           	addl %d0,%d0
 2fa:	d080           	addl %d0,%d0
 2fc:	41f9 0000 0000 	lea 0 <ex_command_attrs>,%a0
 302:	2f30 0800      	movel %a0@(0,%d0:l),%sp@-
 306:	4879 0000 0000 	pea 0 <ex_command_attrs>
 30c:	2f04           	movel %d4,%sp@-
 30e:	4e93           	jsr %a3@
 310:	4fef 000c      	lea %sp@(12),%sp
 314:	4cdf 18d8      	moveml %sp@+,%d3-%d4/%d6-%d7/%a3-%a4
 318:	4fef 0044      	lea %sp@(68),%sp
 31c:	4e75           	rts

Disassembly of section .text.excmd_get_cmdidx:

00000000 <excmd_get_cmdidx>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	48e7 1c18      	moveml %d3-%d5/%a3-%a4,%sp@-
   8:	282e 0008      	movel %fp@(8),%d4
   c:	2a2e 000c      	movel %fp@(12),%d5
  10:	2039 0000 0000 	movel 0 <excmd_get_cmdidx>,%d0
  16:	0cb9 000f 423f 	cmpil #999999,0 <excmd_get_cmdidx>
  1c:	0000 0000 
  20:	6706           	beqs 28 <excmd_get_cmdidx+0x28>
  22:	0800 000e      	btst #14,%d0
  26:	6744           	beqs 6c <excmd_get_cmdidx+0x6c>
  28:	4a40           	tstw %d0
  2a:	6b40           	bmis 6c <excmd_get_cmdidx+0x6c>
  2c:	42ae fffc      	clrl %fp@(-4)
  30:	47f9 0000 0000 	lea 0 <excmd_get_cmdidx>,%a3
  36:	7600           	moveq #0,%d3
  38:	49f9 0000 0000 	lea 0 <excmd_get_cmdidx>,%a4
  3e:	2f05           	movel %d5,%sp@-
  40:	2f04           	movel %d4,%sp@-
  42:	2f13           	movel %a3@,%sp@-
  44:	4e94           	jsr %a4@
  46:	4fef 000c      	lea %sp@(12),%sp
  4a:	4a80           	tstl %d0
  4c:	6730           	beqs 7e <excmd_get_cmdidx+0x7e>
  4e:	5283           	addql #1,%d3
  50:	2d43 fffc      	movel %d3,%fp@(-4)
  54:	47eb 0014      	lea %a3@(20),%a3
  58:	0c83 0000 0258 	cmpil #600,%d3
  5e:	66de           	bnes 3e <excmd_get_cmdidx+0x3e>
  60:	2003           	movel %d3,%d0
  62:	4cee 1838 ffe8 	moveml %fp@(-24),%d3-%d5/%a3-%a4
  68:	4e5e           	unlk %fp
  6a:	4e75           	rts
  6c:	486e fffc      	pea %fp@(-4)
  70:	2f04           	movel %d4,%sp@-
  72:	4eb9 0000 0000 	jsr 0 <excmd_get_cmdidx>
  78:	508f           	addql #8,%sp
  7a:	4a80           	tstl %d0
  7c:	67ae           	beqs 2c <excmd_get_cmdidx+0x2c>
  7e:	262e fffc      	movel %fp@(-4),%d3
  82:	2003           	movel %d3,%d0
  84:	4cee 1838 ffe8 	moveml %fp@(-24),%d3-%d5/%a3-%a4
  8a:	4e5e           	unlk %fp
  8c:	4e75           	rts

Disassembly of section .text.excmd_get_argt:

00000000 <excmd_get_argt>:
   0:	222f 0004      	movel %sp@(4),%d1
   4:	2001           	movel %d1,%d0
   6:	d081           	addl %d1,%d0
   8:	d080           	addl %d0,%d0
   a:	d081           	addl %d1,%d0
   c:	d080           	addl %d0,%d0
   e:	d080           	addl %d0,%d0
  10:	2040           	moveal %d0,%a0
  12:	d1fc 0000 0000 	addal #0,%a0
  18:	2010           	movel %a0@,%d0
  1a:	4e75           	rts

Disassembly of section .text.skip_range:

00000000 <skip_range>:
   0:	48e7 1e1e      	moveml %d3-%d6/%a3-%fp,%sp@-
   4:	266f 0024      	moveal %sp@(36),%a3
   8:	2a2f 0028      	movel %sp@(40),%d5
   c:	2a6f 002c      	moveal %sp@(44),%a5
  10:	1213           	moveb %a3@,%d1
  12:	2c4b           	moveal %a3,%fp
  14:	49f9 0000 0000 	lea 0 <skip_range>,%a4
  1a:	283c 0000 0000 	movel #0,%d4
  20:	2c3c 0000 0000 	movel #0,%d6
  26:	263c 0200 0201 	movel #33554945,%d3
  2c:	0281 0000 00ff 	andil #255,%d1
  32:	2f01           	movel %d1,%sp@-
  34:	4879 0000 0000 	pea 0 <skip_range>
  3a:	4e94           	jsr %a4@
  3c:	508f           	addql #8,%sp
  3e:	4a80           	tstl %d0
  40:	6742           	beqs 84 <skip_range+0x84>
  42:	1216           	moveb %fp@,%d1
  44:	0c01 005c      	cmpib #92,%d1
  48:	6700 00a0      	beqw ea <skip_range+0xea>
  4c:	0c01 0027      	cmpib #39,%d1
  50:	6700 00c0      	beqw 112 <skip_range+0x112>
  54:	1001           	moveb %d1,%d0
  56:	0200 ffef      	andib #-17,%d0
  5a:	0c00 002f      	cmpib #47,%d0
  5e:	6758           	beqs b8 <skip_range+0xb8>
  60:	4a01           	tstb %d1
  62:	67c8           	beqs 2c <skip_range+0x2c>
  64:	204e           	moveal %fp,%a0
  66:	4de8 0001      	lea %a0@(1),%fp
  6a:	1228 0001      	moveb %a0@(1),%d1
  6e:	0281 0000 00ff 	andil #255,%d1
  74:	2f01           	movel %d1,%sp@-
  76:	4879 0000 0000 	pea 0 <skip_range>
  7c:	4e94           	jsr %a4@
  7e:	508f           	addql #8,%sp
  80:	4a80           	tstl %d0
  82:	66be           	bnes 42 <skip_range+0x42>
  84:	1016           	moveb %fp@,%d0
  86:	0c00 003a      	cmpib #58,%d0
  8a:	6618           	bnes a4 <skip_range+0xa4>
  8c:	47f9 0000 0000 	lea 0 <skip_range>,%a3
  92:	486e 0001      	pea %fp@(1)
  96:	4e93           	jsr %a3@
  98:	2c40           	moveal %d0,%fp
  9a:	1016           	moveb %fp@,%d0
  9c:	588f           	addql #4,%sp
  9e:	0c00 003a      	cmpib #58,%d0
  a2:	67ee           	beqs 92 <skip_range+0x92>
  a4:	4a85           	tstl %d5
  a6:	6708           	beqs b0 <skip_range+0xb0>
  a8:	0c00 002a      	cmpib #42,%d0
  ac:	6700 00ca      	beqw 178 <skip_range+0x178>
  b0:	200e           	movel %fp,%d0
  b2:	4cdf 7878      	moveml %sp@+,%d3-%d6/%a3-%fp
  b6:	4e75           	rts
  b8:	2044           	moveal %d4,%a0
  ba:	4e90           	jsr %a0@
  bc:	7200           	moveq #0,%d1
  be:	121e           	moveb %fp@+,%d1
  c0:	2f00           	movel %d0,%sp@-
  c2:	2f01           	movel %d1,%sp@-
  c4:	2f0e           	movel %fp,%sp@-
  c6:	2046           	moveal %d6,%a0
  c8:	4e90           	jsr %a0@
  ca:	2040           	moveal %d0,%a0
  cc:	1210           	moveb %a0@,%d1
  ce:	4fef 000c      	lea %sp@(12),%sp
  d2:	6692           	bnes 66 <skip_range+0x66>
  d4:	bafc 0000      	cmpaw #0,%a5
  d8:	6700 0098      	beqw 172 <skip_range+0x172>
  dc:	4295           	clrl %a5@
  de:	1210           	moveb %a0@,%d1
  e0:	2c40           	moveal %d0,%fp
  e2:	6700 ff48      	beqw 2c <skip_range+0x2c>
  e6:	6000 ff7c      	braw 64 <skip_range+0x64>
  ea:	102e 0001      	moveb %fp@(1),%d0
  ee:	0600 ffda      	addib #-38,%d0
  f2:	0c00 0019      	cmpib #25,%d0
  f6:	62b8           	bhis b0 <skip_range+0xb0>
  f8:	0280 0000 00ff 	andil #255,%d0
  fe:	0103           	btst %d0,%d3
 100:	67ae           	beqs b0 <skip_range+0xb0>
 102:	41ee 0001      	lea %fp@(1),%a0
 106:	4de8 0001      	lea %a0@(1),%fp
 10a:	1228 0001      	moveb %a0@(1),%d1
 10e:	6000 ff5e      	braw 6e <skip_range+0x6e>
 112:	b7ce           	cmpal %fp,%a3
 114:	643a           	bccs 150 <skip_range+0x150>
 116:	204e           	moveal %fp,%a0
 118:	1020           	moveb %a0@-,%d0
 11a:	0c00 0020      	cmpib #32,%d0
 11e:	6706           	beqs 126 <skip_range+0x126>
 120:	0c00 0009      	cmpib #9,%d0
 124:	6604           	bnes 12a <skip_range+0x12a>
 126:	b1cb           	cmpal %a3,%a0
 128:	66ee           	bnes 118 <skip_range+0x118>
 12a:	1010           	moveb %a0@,%d0
 12c:	0c00 0009      	cmpib #9,%d0
 130:	671e           	beqs 150 <skip_range+0x150>
 132:	0600 ffe0      	addib #-32,%d0
 136:	0c00 001b      	cmpib #27,%d0
 13a:	6200 ff74      	bhiw b0 <skip_range+0xb0>
 13e:	0280 0000 00ff 	andil #255,%d0
 144:	223c 0800 1001 	movel #134221825,%d1
 14a:	0101           	btst %d0,%d1
 14c:	6700 ff62      	beqw b0 <skip_range+0xb0>
 150:	41ee 0001      	lea %fp@(1),%a0
 154:	122e 0001      	moveb %fp@(1),%d1
 158:	6600 ff0c      	bnew 66 <skip_range+0x66>
 15c:	bafc 0000      	cmpaw #0,%a5
 160:	6710           	beqs 172 <skip_range+0x172>
 162:	4295           	clrl %a5@
 164:	122e 0001      	moveb %fp@(1),%d1
 168:	2c48           	moveal %a0,%fp
 16a:	6700 fec0      	beqw 2c <skip_range+0x2c>
 16e:	6000 fef4      	braw 64 <skip_range+0x64>
 172:	2c48           	moveal %a0,%fp
 174:	6000 feb6      	braw 2c <skip_range+0x2c>
 178:	4878 002a      	pea 2a <skip_range+0x2a>
 17c:	2f39 0000 0000 	movel 0 <skip_range>,%sp@-
 182:	4e94           	jsr %a4@
 184:	508f           	addql #8,%sp
 186:	4a80           	tstl %d0
 188:	6600 ff26      	bnew b0 <skip_range+0xb0>
 18c:	528e           	addql #1,%fp
 18e:	2f4e 0024      	movel %fp,%sp@(36)
 192:	4cdf 7878      	moveml %sp@+,%d3-%d6/%a3-%fp
 196:	4ef9 0000 0000 	jmp 0 <skip_range>

Disassembly of section .text.get_address:

00000000 <get_address>:
   0:	4e56 ffec      	linkw %fp,#-20
   4:	48e7 1f1c      	moveml %d3-%d7/%a3-%a5,%sp@-
   8:	2a6e 000c      	moveal %fp@(12),%a5
   c:	2c2e 0010      	movel %fp@(16),%d6
  10:	2f15           	movel %a5@,%sp@-
  12:	47f9 0000 0000 	lea 0 <get_address>,%a3
  18:	4e93           	jsr %a3@
  1a:	2040           	moveal %d0,%a0
  1c:	2d40 ffec      	movel %d0,%fp@(-20)
  20:	2d7c 7fff ffff 	movel #2147483647,%fp@(-16)
  26:	fff0 
  28:	1010           	moveb %a0@,%d0
  2a:	588f           	addql #4,%sp
  2c:	0c00 003f      	cmpib #63,%d0
  30:	6200 0750      	bhiw 782 <get_address+0x782>
  34:	0c00 0023      	cmpib #35,%d0
  38:	6300 00d6      	blsw 110 <get_address+0x110>
  3c:	1200           	moveb %d0,%d1
  3e:	0601 ffdc      	addib #-36,%d1
  42:	0c01 001b      	cmpib #27,%d1
  46:	6200 039c      	bhiw 3e4 <get_address+0x3e4>
  4a:	0281 0000 00ff 	andil #255,%d1
  50:	d281           	addl %d1,%d1
  52:	323b 1806      	movew %pc@(5a <get_address+0x5a>,%d1:l),%d1
  56:	4efb 1002      	jmp %pc@(5a <get_address+0x5a>,%d1:w)
  5a:	06f6           	.short 0x06f6
  5c:	038a 038a      	movepw %d1,%a2@(906)
  60:	0676 038a 038a 	addiw #906,@(0,%d0:w:2)@(38a)
  66:	038a 
  68:	038a 038a      	movepw %d1,%a2@(906)
  6c:	038a 0644      	movepw %d1,%a2@(1604)
  70:	0566           	bchg %d2,%fp@-
  72:	038a 038a      	movepw %d1,%a2@(906)
  76:	038a 038a      	movepw %d1,%a2@(906)
  7a:	038a 038a      	movepw %d1,%a2@(906)
  7e:	038a 038a      	movepw %d1,%a2@(906)
  82:	038a 038a      	movepw %d1,%a2@(906)
  86:	038a 038a      	movepw %d1,%a2@(906)
  8a:	038a 038a      	movepw %d1,%a2@(906)
  8e:	038a 0566      	movepw %d1,%a2@(1382)
  92:	7201           	moveq #1,%d1
  94:	4aae 0014      	tstl %fp@(20)
  98:	666e           	bnes 108 <get_address+0x108>
  9a:	2279 0000 0000 	moveal 0 <get_address>,%a1
  a0:	2d69 001c fff4 	movel %a1@(28),%fp@(-12)
  a6:	203c 7fff ffff 	movel #2147483647,%d0
  ac:	0c28 003f 0001 	cmpib #63,%a0@(1)
  b2:	6700 07fe      	beqw 8b2 <get_address+0x8b2>
  b6:	2d40 fff8      	movel %d0,%fp@(-8)
  ba:	42ae fffc      	clrl %fp@(-4)
  be:	0c28 003f 0001 	cmpib #63,%a0@(1)
  c4:	6700 09c8      	beqw a8e <get_address+0xa8e>
  c8:	7001           	moveq #1,%d0
  ca:	42a7           	clrl %sp@-
  cc:	2f01           	movel %d1,%sp@-
  ce:	4878 000c      	pea c <get_address+0xc>
  d2:	4878 0001      	pea 1 <get_address+0x1>
  d6:	42a7           	clrl %sp@-
  d8:	4879 0000 0000 	pea 0 <get_address>
  de:	2f00           	movel %d0,%sp@-
  e0:	42a7           	clrl %sp@-
  e2:	486e fff4      	pea %fp@(-12)
  e6:	2f39 0000 0000 	movel 0 <get_address>,%sp@-
  ec:	2f09           	movel %a1,%sp@-
  ee:	4eb9 0000 0000 	jsr 0 <get_address>
  f4:	4fef 002c      	lea %sp@(44),%sp
  f8:	4a80           	tstl %d0
  fa:	6700 015e      	beqw 25a <get_address+0x25a>
  fe:	2d6e fff4 fff0 	movel %fp@(-12),%fp@(-16)
 104:	202e ffec      	movel %fp@(-20),%d0
 108:	2040           	moveal %d0,%a0
 10a:	5288           	addql #1,%a0
 10c:	2d48 ffec      	movel %a0,%fp@(-20)
 110:	2a06           	movel %d6,%d5
 112:	da85           	addl %d5,%d5
 114:	2606           	movel %d6,%d3
 116:	5783           	subql #3,%d3
 118:	49ee ffec      	lea %fp@(-20),%a4
 11c:	2f08           	movel %a0,%sp@-
 11e:	4e93           	jsr %a3@
 120:	2040           	moveal %d0,%a0
 122:	2d40 ffec      	movel %d0,%fp@(-20)
 126:	1010           	moveb %a0@,%d0
 128:	1200           	moveb %d0,%d1
 12a:	0601 ffd5      	addib #-43,%d1
 12e:	588f           	addql #4,%sp
 130:	0c01 000e      	cmpib #14,%d1
 134:	6200 0290      	bhiw 3c6 <get_address+0x3c6>
 138:	0281 0000 00ff 	andil #255,%d1
 13e:	243c 0000 7fe5 	movel #32741,%d2
 144:	0302           	btst %d1,%d2
 146:	6700 027e      	beqw 3c6 <get_address+0x3c6>
 14a:	0cae 7fff ffff 	cmpil #2147483647,%fp@(-16)
 150:	fff0 
 152:	6700 0118      	beqw 26c <get_address+0x26c>
 156:	0280 0000 00ff 	andil #255,%d0
 15c:	327c ffd0      	moveaw #-48,%a1
 160:	d3c0           	addal %d0,%a1
 162:	7009           	moveq #9,%d0
 164:	b089           	cmpl %a1,%d0
 166:	6500 00ba      	bcsw 222 <get_address+0x222>
 16a:	782b           	moveq #43,%d4
 16c:	2f0c           	movel %a4,%sp@-
 16e:	4eb9 0000 0000 	jsr 0 <get_address>
 174:	2e00           	movel %d0,%d7
 176:	588f           	addql #4,%sp
 178:	0c80 7fff ffff 	cmpil #2147483647,%d0
 17e:	6700 042c      	beqw 5ac <get_address+0x5ac>
 182:	7006           	moveq #6,%d0
 184:	b086           	cmpl %d6,%d0
 186:	6700 00c4      	beqw 24c <get_address+0x24c>
 18a:	202e fff0      	movel %fp@(-16),%d0
 18e:	7201           	moveq #1,%d1
 190:	b283           	cmpl %d3,%d1
 192:	6400 0288      	bccw 41c <get_address+0x41c>
 196:	722d           	moveq #45,%d1
 198:	4a86           	tstl %d6
 19a:	6600 036e      	bnew 50a <get_address+0x50a>
 19e:	b284           	cmpl %d4,%d1
 1a0:	6700 03d8      	beqw 57a <get_address+0x57a>
 1a4:	722b           	moveq #43,%d1
 1a6:	b284           	cmpl %d4,%d1
 1a8:	6700 00ea      	beqw 294 <get_address+0x294>
 1ac:	4a80           	tstl %d0
 1ae:	6d0e           	blts 1be <get_address+0x1be>
 1b0:	223c 7fff ffff 	movel #2147483647,%d1
 1b6:	9280           	subl %d0,%d1
 1b8:	b287           	cmpl %d7,%d1
 1ba:	6f00 03f0      	blew 5ac <get_address+0x5ac>
 1be:	de80           	addl %d0,%d7
 1c0:	2d47 fff0      	movel %d7,%fp@(-16)
 1c4:	2f2e ffec      	movel %fp@(-20),%sp@-
 1c8:	4e93           	jsr %a3@
 1ca:	2040           	moveal %d0,%a0
 1cc:	2d40 ffec      	movel %d0,%fp@(-20)
 1d0:	1010           	moveb %a0@,%d0
 1d2:	1200           	moveb %d0,%d1
 1d4:	0601 ffd5      	addib #-43,%d1
 1d8:	588f           	addql #4,%sp
 1da:	0c01 000e      	cmpib #14,%d1
 1de:	6200 01e6      	bhiw 3c6 <get_address+0x3c6>
 1e2:	0281 0000 00ff 	andil #255,%d1
 1e8:	243c 0000 7fe5 	movel #32741,%d2
 1ee:	0302           	btst %d1,%d2
 1f0:	6700 01d4      	beqw 3c6 <get_address+0x3c6>
 1f4:	0cae 7fff ffff 	cmpil #2147483647,%fp@(-16)
 1fa:	fff0 
 1fc:	6600 ff58      	bnew 156 <get_address+0x156>
 200:	2279 0000 0000 	moveal 0 <get_address>,%a1
 206:	2d69 001c fff0 	movel %a1@(28),%fp@(-16)
 20c:	1010           	moveb %a0@,%d0
 20e:	0280 0000 00ff 	andil #255,%d0
 214:	327c ffd0      	moveaw #-48,%a1
 218:	d3c0           	addal %d0,%a1
 21a:	7009           	moveq #9,%d0
 21c:	b089           	cmpl %a1,%d0
 21e:	6400 ff4a      	bccw 16a <get_address+0x16a>
 222:	43e8 0001      	lea %a0@(1),%a1
 226:	2d49 ffec      	movel %a1,%fp@(-20)
 22a:	7800           	moveq #0,%d4
 22c:	1810           	moveb %a0@,%d4
 22e:	7000           	moveq #0,%d0
 230:	1028 0001      	moveb %a0@(1),%d0
 234:	2040           	moveal %d0,%a0
 236:	41e8 ffd0      	lea %a0@(-48),%a0
 23a:	7e01           	moveq #1,%d7
 23c:	7209           	moveq #9,%d1
 23e:	b288           	cmpl %a0,%d1
 240:	6400 ff2a      	bccw 16c <get_address+0x16c>
 244:	7006           	moveq #6,%d0
 246:	b086           	cmpl %d6,%d0
 248:	6600 ff40      	bnew 18a <get_address+0x18a>
 24c:	4879 0000 0000 	pea 0 <get_address>
 252:	4eb9 0000 0000 	jsr 0 <get_address>
 258:	588f           	addql #4,%sp
 25a:	91c8           	subal %a0,%a0
 25c:	2a88           	movel %a0,%a5@
 25e:	202e fff0      	movel %fp@(-16),%d0
 262:	4cee 38f8 ffcc 	moveml %fp@(-52),%d3-%d7/%a3-%a5
 268:	4e5e           	unlk %fp
 26a:	4e75           	rts
 26c:	720b           	moveq #11,%d1
 26e:	b286           	cmpl %d6,%d1
 270:	6500 fee4      	bcsw 156 <get_address+0x156>
 274:	303b 5806      	movew %pc@(27c <get_address+0x27c>,%d5:l),%d0
 278:	4efb 0002      	jmp %pc@(27c <get_address+0x27c>,%d0:w)
 27c:	ff84           	.short 0xff84		// DOS _VERIFYG
 27e:	006e 0058 022c 	oriw #88,%fp@(556)
 284:	022c 00e2 00d6 	andib #-30,%a4@(214)
 28a:	00bc           	.short 0x00bc
 28c:	00a2 004e ff84 	oril #5177220,%a2@-
 292:	004e           	.short 0x004e
 294:	7201           	moveq #1,%d1
 296:	b2ae 0020      	cmpl %fp@(32),%d1
 29a:	6c00 ff10      	bgew 1ac <get_address+0x1ac>
 29e:	486e fff0      	pea %fp@(-16)
 2a2:	42a7           	clrl %sp@-
 2a4:	2f00           	movel %d0,%sp@-
 2a6:	4eb9 0000 0000 	jsr 0 <get_address>
 2ac:	202e fff0      	movel %fp@(-16),%d0
 2b0:	4fef 000c      	lea %sp@(12),%sp
 2b4:	6b00 ff08      	bmiw 1be <get_address+0x1be>
 2b8:	223c 7fff ffff 	movel #2147483647,%d1
 2be:	9280           	subl %d0,%d1
 2c0:	b287           	cmpl %d7,%d1
 2c2:	6e00 fefa      	bgtw 1be <get_address+0x1be>
 2c6:	6000 02e4      	braw 5ac <get_address+0x5ac>
 2ca:	42ae fff0      	clrl %fp@(-16)
 2ce:	1010           	moveb %a0@,%d0
 2d0:	6000 fe84      	braw 156 <get_address+0x156>
 2d4:	2279 0000 0000 	moveal 0 <get_address>,%a1
 2da:	2029 031c      	movel %a1@(796),%d0
 2de:	5280           	addql #1,%d0
 2e0:	2d40 fff0      	movel %d0,%fp@(-16)
 2e4:	1010           	moveb %a0@,%d0
 2e6:	6000 fe6e      	braw 156 <get_address+0x156>
 2ea:	2239 0000 0000 	movel 0 <get_address>,%d1
 2f0:	2279 0000 0000 	moveal 0 <get_address>,%a1
 2f6:	b2fc 0000      	cmpaw #0,%a1
 2fa:	6700 0564      	beqw 860 <get_address+0x860>
 2fe:	7001           	moveq #1,%d0
 300:	b3c1           	cmpal %d1,%a1
 302:	67dc           	beqs 2e0 <get_address+0x2e0>
 304:	2269 000c      	moveal %a1@(12),%a1
 308:	b2fc 0000      	cmpaw #0,%a1
 30c:	67d2           	beqs 2e0 <get_address+0x2e0>
 30e:	5280           	addql #1,%d0
 310:	b3c1           	cmpal %d1,%a1
 312:	66f0           	bnes 304 <get_address+0x304>
 314:	2d40 fff0      	movel %d0,%fp@(-16)
 318:	1010           	moveb %a0@,%d0
 31a:	6000 fe3a      	braw 156 <get_address+0x156>
 31e:	2f2e 0008      	movel %fp@(8),%sp@-
 322:	4eb9 0000 0000 	jsr 0 <get_address>
 328:	2d40 fff0      	movel %d0,%fp@(-16)
 32c:	206e ffec      	moveal %fp@(-20),%a0
 330:	1010           	moveb %a0@,%d0
 332:	588f           	addql #4,%sp
 334:	6000 fe20      	braw 156 <get_address+0x156>
 338:	2f2e 0008      	movel %fp@(8),%sp@-
 33c:	4eb9 0000 0000 	jsr 0 <get_address>
 342:	2d40 fff0      	movel %d0,%fp@(-16)
 346:	206e ffec      	moveal %fp@(-20),%a0
 34a:	1010           	moveb %a0@,%d0
 34c:	588f           	addql #4,%sp
 34e:	6000 fe06      	braw 156 <get_address+0x156>
 352:	7201           	moveq #1,%d1
 354:	2d41 fff0      	movel %d1,%fp@(-16)
 358:	1010           	moveb %a0@,%d0
 35a:	6000 fdfa      	braw 156 <get_address+0x156>
 35e:	2239 0000 0000 	movel 0 <get_address>,%d1
 364:	2279 0000 0000 	moveal 0 <get_address>,%a1
 36a:	b2fc 0000      	cmpaw #0,%a1
 36e:	6700 04f0      	beqw 860 <get_address+0x860>
 372:	7001           	moveq #1,%d0
 374:	b3c1           	cmpal %d1,%a1
 376:	6700 ff68      	beqw 2e0 <get_address+0x2e0>
 37a:	2251           	moveal %a1@,%a1
 37c:	b2fc 0000      	cmpaw #0,%a1
 380:	6700 ff5e      	beqw 2e0 <get_address+0x2e0>
 384:	5280           	addql #1,%d0
 386:	b3c1           	cmpal %d1,%a1
 388:	66f0           	bnes 37a <get_address+0x37a>
 38a:	2d40 fff0      	movel %d0,%fp@(-16)
 38e:	1010           	moveb %a0@,%d0
 390:	6000 fdc4      	braw 156 <get_address+0x156>
 394:	486e fff0      	pea %fp@(-16)
 398:	42a7           	clrl %sp@-
 39a:	2f00           	movel %d0,%sp@-
 39c:	4eb9 0000 0000 	jsr 0 <get_address>
 3a2:	9fae fff0      	subl %d7,%fp@(-16)
 3a6:	2f2e ffec      	movel %fp@(-20),%sp@-
 3aa:	4e93           	jsr %a3@
 3ac:	2040           	moveal %d0,%a0
 3ae:	2d40 ffec      	movel %d0,%fp@(-20)
 3b2:	1010           	moveb %a0@,%d0
 3b4:	1200           	moveb %d0,%d1
 3b6:	0601 ffd5      	addib #-43,%d1
 3ba:	4fef 0010      	lea %sp@(16),%sp
 3be:	0c01 000e      	cmpib #14,%d1
 3c2:	6300 fe1e      	blsw 1e2 <get_address+0x1e2>
 3c6:	1200           	moveb %d0,%d1
 3c8:	0201 ffef      	andib #-17,%d1
 3cc:	0c01 002f      	cmpib #47,%d1
 3d0:	6700 fc6a      	beqw 3c <get_address+0x3c>
 3d4:	2a88           	movel %a0,%a5@
 3d6:	202e fff0      	movel %fp@(-16),%d0
 3da:	4cee 38f8 ffcc 	moveml %fp@(-52),%d3-%d7/%a3-%a5
 3e0:	4e5e           	unlk %fp
 3e2:	4e75           	rts
 3e4:	0280 0000 00ff 	andil #255,%d0
 3ea:	327c ffd0      	moveaw #-48,%a1
 3ee:	d3c0           	addal %d0,%a1
 3f0:	7209           	moveq #9,%d1
 3f2:	b289           	cmpl %a1,%d1
 3f4:	6500 fd1a      	bcsw 110 <get_address+0x110>
 3f8:	486e ffec      	pea %fp@(-20)
 3fc:	4eb9 0000 0000 	jsr 0 <get_address>
 402:	2d40 fff0      	movel %d0,%fp@(-16)
 406:	206e ffec      	moveal %fp@(-20),%a0
 40a:	588f           	addql #4,%sp
 40c:	2a06           	movel %d6,%d5
 40e:	da85           	addl %d5,%d5
 410:	2606           	movel %d6,%d3
 412:	5783           	subql #3,%d3
 414:	49ee ffec      	lea %fp@(-20),%a4
 418:	6000 fd02      	braw 11c <get_address+0x11c>
 41c:	722d           	moveq #45,%d1
 41e:	b284           	cmpl %d4,%d1
 420:	6700 00d2      	beqw 4f4 <get_address+0x4f4>
 424:	2079 0000 0000 	moveal 0 <get_address>,%a0
 42a:	2248           	moveal %a0,%a1
 42c:	2068 0044      	moveal %a0@(68),%a0
 430:	b0fc 0000      	cmpaw #0,%a0
 434:	6706           	beqs 43c <get_address+0x43c>
 436:	b0a9 006e      	cmpl %a1@(110),%d0
 43a:	6eee           	bgts 42a <get_address+0x42a>
 43c:	2207           	movel %d7,%d1
 43e:	671e           	beqs 45e <get_address+0x45e>
 440:	4a87           	tstl %d7
 442:	6d00 00bc      	bltw 500 <get_address+0x500>
 446:	5381           	subql #1,%d1
 448:	2069 0044      	moveal %a1@(68),%a0
 44c:	b0fc 0000      	cmpaw #0,%a0
 450:	670c           	beqs 45e <get_address+0x45e>
 452:	7003           	moveq #3,%d0
 454:	b086           	cmpl %d6,%d0
 456:	6762           	beqs 4ba <get_address+0x4ba>
 458:	2248           	moveal %a0,%a1
 45a:	4a81           	tstl %d1
 45c:	66e2           	bnes 440 <get_address+0x440>
 45e:	7203           	moveq #3,%d1
 460:	b286           	cmpl %d6,%d1
 462:	6700 00ca      	beqw 52e <get_address+0x52e>
 466:	2d69 006e fff0 	movel %a1@(110),%fp@(-16)
 46c:	2f2e ffec      	movel %fp@(-20),%sp@-
 470:	4e93           	jsr %a3@
 472:	2040           	moveal %d0,%a0
 474:	2d40 ffec      	movel %d0,%fp@(-20)
 478:	1010           	moveb %a0@,%d0
 47a:	1200           	moveb %d0,%d1
 47c:	0601 ffd5      	addib #-43,%d1
 480:	588f           	addql #4,%sp
 482:	0c01 000e      	cmpib #14,%d1
 486:	6200 ff3e      	bhiw 3c6 <get_address+0x3c6>
 48a:	0281 0000 00ff 	andil #255,%d1
 490:	243c 0000 7fe5 	movel #32741,%d2
 496:	0302           	btst %d1,%d2
 498:	6700 ff2c      	beqw 3c6 <get_address+0x3c6>
 49c:	0cae 7fff ffff 	cmpil #2147483647,%fp@(-16)
 4a2:	fff0 
 4a4:	6600 fcb0      	bnew 156 <get_address+0x156>
 4a8:	2279 0000 0000 	moveal 0 <get_address>,%a1
 4ae:	2d69 006e fff0 	movel %a1@(110),%fp@(-16)
 4b4:	1010           	moveb %a0@,%d0
 4b6:	6000 fc9e      	braw 156 <get_address+0x156>
 4ba:	4aa8 0004      	tstl %a0@(4)
 4be:	6698           	bnes 458 <get_address+0x458>
 4c0:	4a87           	tstl %d7
 4c2:	6d16           	blts 4da <get_address+0x4da>
 4c4:	2248           	moveal %a0,%a1
 4c6:	2068 0044      	moveal %a0@(68),%a0
 4ca:	b0fc 0000      	cmpaw #0,%a0
 4ce:	678a           	beqs 45a <get_address+0x45a>
 4d0:	4aa8 0004      	tstl %a0@(4)
 4d4:	67ee           	beqs 4c4 <get_address+0x4c4>
 4d6:	2248           	moveal %a0,%a1
 4d8:	6080           	bras 45a <get_address+0x45a>
 4da:	2248           	moveal %a0,%a1
 4dc:	2068 0048      	moveal %a0@(72),%a0
 4e0:	b0fc 0000      	cmpaw #0,%a0
 4e4:	6700 ff74      	beqw 45a <get_address+0x45a>
 4e8:	4aa8 0004      	tstl %a0@(4)
 4ec:	67ec           	beqs 4da <get_address+0x4da>
 4ee:	2248           	moveal %a0,%a1
 4f0:	6000 ff68      	braw 45a <get_address+0x45a>
 4f4:	4487           	negl %d7
 4f6:	2079 0000 0000 	moveal 0 <get_address>,%a0
 4fc:	6000 ff2c      	braw 42a <get_address+0x42a>
 500:	5281           	addql #1,%d1
 502:	2069 0048      	moveal %a1@(72),%a0
 506:	6000 ff44      	braw 44c <get_address+0x44c>
 50a:	b284           	cmpl %d4,%d1
 50c:	675e           	beqs 56c <get_address+0x56c>
 50e:	4a80           	tstl %d0
 510:	6d0e           	blts 520 <get_address+0x520>
 512:	223c 7fff ffff 	movel #2147483647,%d1
 518:	9280           	subl %d0,%d1
 51a:	be81           	cmpl %d1,%d7
 51c:	6c00 008e      	bgew 5ac <get_address+0x5ac>
 520:	d087           	addl %d7,%d0
 522:	2d40 fff0      	movel %d0,%fp@(-16)
 526:	206e ffec      	moveal %fp@(-20),%a0
 52a:	6000 fbf0      	braw 11c <get_address+0x11c>
 52e:	4aa9 0004      	tstl %a1@(4)
 532:	6616           	bnes 54a <get_address+0x54a>
 534:	4a87           	tstl %d7
 536:	6d1e           	blts 556 <get_address+0x556>
 538:	2049           	moveal %a1,%a0
 53a:	2269 0048      	moveal %a1@(72),%a1
 53e:	b2fc 0000      	cmpaw #0,%a1
 542:	6708           	beqs 54c <get_address+0x54c>
 544:	4aa9 0004      	tstl %a1@(4)
 548:	67ee           	beqs 538 <get_address+0x538>
 54a:	2049           	moveal %a1,%a0
 54c:	2d68 006e fff0 	movel %a0@(110),%fp@(-16)
 552:	6000 ff18      	braw 46c <get_address+0x46c>
 556:	2049           	moveal %a1,%a0
 558:	2269 0044      	moveal %a1@(68),%a1
 55c:	b2fc 0000      	cmpaw #0,%a1
 560:	67ea           	beqs 54c <get_address+0x54c>
 562:	4aa9 0004      	tstl %a1@(4)
 566:	67ee           	beqs 556 <get_address+0x556>
 568:	2049           	moveal %a1,%a0
 56a:	60e0           	bras 54c <get_address+0x54c>
 56c:	9087           	subl %d7,%d0
 56e:	2d40 fff0      	movel %d0,%fp@(-16)
 572:	206e ffec      	moveal %fp@(-20),%a0
 576:	6000 fba4      	braw 11c <get_address+0x11c>
 57a:	7201           	moveq #1,%d1
 57c:	b2ae 0020      	cmpl %fp@(32),%d1
 580:	6d00 fe12      	bltw 394 <get_address+0x394>
 584:	9087           	subl %d7,%d0
 586:	2d40 fff0      	movel %d0,%fp@(-16)
 58a:	2f2e ffec      	movel %fp@(-20),%sp@-
 58e:	4e93           	jsr %a3@
 590:	2040           	moveal %d0,%a0
 592:	2d40 ffec      	movel %d0,%fp@(-20)
 596:	1010           	moveb %a0@,%d0
 598:	1200           	moveb %d0,%d1
 59a:	0601 ffd5      	addib #-43,%d1
 59e:	588f           	addql #4,%sp
 5a0:	0c01 000e      	cmpib #14,%d1
 5a4:	6300 fc3c      	blsw 1e2 <get_address+0x1e2>
 5a8:	6000 fe1c      	braw 3c6 <get_address+0x3c6>
 5ac:	4879 0000 0000 	pea 0 <get_address>
 5b2:	4eb9 0000 0000 	jsr 0 <get_address>
 5b8:	588f           	addql #4,%sp
 5ba:	91c8           	subal %a0,%a0
 5bc:	6000 fc9e      	braw 25c <get_address+0x25c>
 5c0:	2a08           	movel %a0,%d5
 5c2:	5285           	addql #1,%d5
 5c4:	2d45 ffec      	movel %d5,%fp@(-20)
 5c8:	1e10           	moveb %a0@,%d7
 5ca:	7600           	moveq #0,%d3
 5cc:	1607           	moveb %d7,%d3
 5ce:	4a86           	tstl %d6
 5d0:	6600 023c      	bnew 80e <get_address+0x80e>
 5d4:	4aae 0014      	tstl %fp@(20)
 5d8:	6600 0200      	bnew 7da <get_address+0x7da>
 5dc:	2079 0000 0000 	moveal 0 <get_address>,%a0
 5e2:	2d68 001c fff4 	movel %a0@(28),%fp@(-12)
 5e8:	2d68 0020 fff8 	movel %a0@(32),%fp@(-8)
 5ee:	2d68 0024 fffc 	movel %a0@(36),%fp@(-4)
 5f4:	222e fff0      	movel %fp@(-16),%d1
 5f8:	2001           	movel %d1,%d0
 5fa:	5380           	subql #1,%d0
 5fc:	0c80 7fff fffd 	cmpil #2147483645,%d0
 602:	6212           	bhis 616 <get_address+0x616>
 604:	2279 0000 0000 	moveal 0 <get_address>,%a1
 60a:	2011           	movel %a1@,%d0
 60c:	b280           	cmpl %d0,%d1
 60e:	6d00 0262      	bltw 872 <get_address+0x872>
 612:	2140 001c      	movel %d0,%a0@(28)
 616:	722f           	moveq #47,%d1
 618:	b283           	cmpl %d3,%d1
 61a:	6700 0230      	beqw 84c <get_address+0x84c>
 61e:	7000           	moveq #0,%d0
 620:	2140 0020      	movel %d0,%a0@(32)
 624:	42b9 0000 0000 	clrl 0 <get_address>
 62a:	2e3c 0000 0400 	movel #1024,%d7
 630:	4aae 0018      	tstl %fp@(24)
 634:	6602           	bnes 638 <get_address+0x638>
 636:	7e2c           	moveq #44,%d7
 638:	2f05           	movel %d5,%sp@-
 63a:	4eb9 0000 0000 	jsr 0 <get_address>
 640:	4297           	clrl %sp@
 642:	2f07           	movel %d7,%sp@-
 644:	4878 0001      	pea 1 <get_address+0x1>
 648:	2f00           	movel %d0,%sp@-
 64a:	2f05           	movel %d5,%sp@-
 64c:	2f03           	movel %d3,%sp@-
 64e:	2f03           	movel %d3,%sp@-
 650:	42a7           	clrl %sp@-
 652:	4eb9 0000 0000 	jsr 0 <get_address>
 658:	4fef 0020      	lea %sp@(32),%sp
 65c:	2079 0000 0000 	moveal 0 <get_address>,%a0
 662:	4a80           	tstl %d0
 664:	6700 0438      	beqw a9e <get_address+0xa9e>
 668:	2d68 001c fff0 	movel %a0@(28),%fp@(-16)
 66e:	216e fff4 001c 	movel %fp@(-12),%a0@(28)
 674:	216e fff8 0020 	movel %fp@(-8),%a0@(32)
 67a:	216e fffc 0024 	movel %fp@(-4),%a0@(36)
 680:	206e ffec      	moveal %fp@(-20),%a0
 684:	d1f9 0000 0000 	addal 0 <get_address>,%a0
 68a:	2d48 ffec      	movel %a0,%fp@(-20)
 68e:	2a06           	movel %d6,%d5
 690:	da85           	addl %d5,%d5
 692:	2606           	movel %d6,%d3
 694:	5783           	subql #3,%d3
 696:	49ee ffec      	lea %fp@(-20),%a4
 69a:	6000 fa80      	braw 11c <get_address+0x11c>
 69e:	5288           	addql #1,%a0
 6a0:	2d48 ffec      	movel %a0,%fp@(-20)
 6a4:	700b           	moveq #11,%d0
 6a6:	b086           	cmpl %d6,%d0
 6a8:	6500 fa66      	bcsw 110 <get_address+0x110>
 6ac:	2006           	movel %d6,%d0
 6ae:	d080           	addl %d0,%d0
 6b0:	303b 0806      	movew %pc@(6b8 <get_address+0x6b8>,%d0:l),%d0
 6b4:	4efb 0002      	jmp %pc@(6b8 <get_address+0x6b8>,%d0:w)
 6b8:	0178 0382      	bchg %d0,382 <get_address+0x382>
 6bc:	03b6 01c4      	bclr %d1,@(0)@(0)
 6c0:	01c4           	bset %d0,%d4
 6c2:	021e 0156      	andib #86,%fp@+
 6c6:	02b0 035e 0156 	andil #56492374,%a0@(15643e8)
 6cc:	0178 0156 43e8 
 6d2:	0001 2d49      	orib #73,%d1
 6d6:	ffec           	.short 0xffec
 6d8:	1228 0001      	moveb %a0@(1),%d1
 6dc:	6700 fb7c      	beqw 25a <get_address+0x25a>
 6e0:	4a86           	tstl %d6
 6e2:	6600 012a      	bnew 80e <get_address+0x80e>
 6e6:	4aae 0014      	tstl %fp@(20)
 6ea:	6600 00d8      	bnew 7c4 <get_address+0x7c4>
 6ee:	4aae 001c      	tstl %fp@(28)
 6f2:	6700 0178      	beqw 86c <get_address+0x86c>
 6f6:	4a28 0002      	tstb %a0@(2)
 6fa:	57c0           	seq %d0
 6fc:	4880           	extw %d0
 6fe:	48c0           	extl %d0
 700:	4480           	negl %d0
 702:	2f00           	movel %d0,%sp@-
 704:	0281 0000 00ff 	andil #255,%d1
 70a:	2f01           	movel %d1,%sp@-
 70c:	4eb9 0000 0000 	jsr 0 <get_address>
 712:	2840           	moveal %d0,%a4
 714:	206e ffec      	moveal %fp@(-20),%a0
 718:	5288           	addql #1,%a0
 71a:	2d48 ffec      	movel %a0,%fp@(-20)
 71e:	508f           	addql #8,%sp
 720:	72ff           	moveq #-1,%d1
 722:	b280           	cmpl %d0,%d1
 724:	6700 010a      	beqw 830 <get_address+0x830>
 728:	2f00           	movel %d0,%sp@-
 72a:	4eb9 0000 0000 	jsr 0 <get_address>
 730:	588f           	addql #4,%sp
 732:	4a80           	tstl %d0
 734:	6700 fb24      	beqw 25a <get_address+0x25a>
 738:	2d54 fff0      	movel %a4@,%fp@(-16)
 73c:	206e ffec      	moveal %fp@(-20),%a0
 740:	2a06           	movel %d6,%d5
 742:	da85           	addl %d5,%d5
 744:	2606           	movel %d6,%d3
 746:	5783           	subql #3,%d3
 748:	49ee ffec      	lea %fp@(-20),%a4
 74c:	6000 f9ce      	braw 11c <get_address+0x11c>
 750:	5288           	addql #1,%a0
 752:	2d48 ffec      	movel %a0,%fp@(-20)
 756:	720b           	moveq #11,%d1
 758:	b286           	cmpl %d6,%d1
 75a:	6500 f9b4      	bcsw 110 <get_address+0x110>
 75e:	2006           	movel %d6,%d0
 760:	d080           	addl %d0,%d0
 762:	303b 0806      	movew %pc@(76a <get_address+0x76a>,%d0:l),%d0
 766:	4efb 0002      	jmp %pc@(76a <get_address+0x76a>,%d0:w)
 76a:	012e 027e      	btst %d0,%fp@(638)
 76e:	014e 01a8      	movepl %fp@(424),%d0
 772:	01be           	.short 0x01be
 774:	01da           	bset %d0,%a2@+
 776:	00a4 0250 0222 	oril #38797858,%a4@-
 77c:	00a4 012e 00a4 	oril #19792036,%a4@-
 782:	0c00 005c      	cmpib #92,%d0
 786:	6600 f988      	bnew 110 <get_address+0x110>
 78a:	2008           	movel %a0,%d0
 78c:	5280           	addql #1,%d0
 78e:	2d40 ffec      	movel %d0,%fp@(-20)
 792:	4a86           	tstl %d6
 794:	6678           	bnes 80e <get_address+0x80e>
 796:	1228 0001      	moveb %a0@(1),%d1
 79a:	1401           	moveb %d1,%d2
 79c:	0202 ffef      	andib #-17,%d2
 7a0:	0c02 002f      	cmpib #47,%d2
 7a4:	6700 0084      	beqw 82a <get_address+0x82a>
 7a8:	0c01 0026      	cmpib #38,%d1
 7ac:	6700 f8e4      	beqw 92 <get_address+0x92>
 7b0:	4879 0000 0000 	pea 0 <get_address>
 7b6:	4eb9 0000 0000 	jsr 0 <get_address>
 7bc:	588f           	addql #4,%sp
 7be:	91c8           	subal %a0,%a0
 7c0:	6000 fa9a      	braw 25c <get_address+0x25c>
 7c4:	5488           	addql #2,%a0
 7c6:	2d48 ffec      	movel %a0,%fp@(-20)
 7ca:	2a06           	movel %d6,%d5
 7cc:	da85           	addl %d5,%d5
 7ce:	2606           	movel %d6,%d3
 7d0:	5783           	subql #3,%d3
 7d2:	49ee ffec      	lea %fp@(-20),%a4
 7d6:	6000 f944      	braw 11c <get_address+0x11c>
 7da:	4eb9 0000 0000 	jsr 0 <get_address>
 7e0:	2f00           	movel %d0,%sp@-
 7e2:	2f03           	movel %d3,%sp@-
 7e4:	2f2e ffec      	movel %fp@(-20),%sp@-
 7e8:	4eb9 0000 0000 	jsr 0 <get_address>
 7ee:	2040           	moveal %d0,%a0
 7f0:	2d40 ffec      	movel %d0,%fp@(-20)
 7f4:	4fef 000c      	lea %sp@(12),%sp
 7f8:	be10           	cmpb %a0@,%d7
 7fa:	6700 f90e      	beqw 10a <get_address+0x10a>
 7fe:	2a06           	movel %d6,%d5
 800:	da85           	addl %d5,%d5
 802:	2606           	movel %d6,%d3
 804:	5783           	subql #3,%d3
 806:	49ee ffec      	lea %fp@(-20),%a4
 80a:	6000 f910      	braw 11c <get_address+0x11c>
 80e:	700b           	moveq #11,%d0
 810:	b086           	cmpl %d6,%d0
 812:	6600 fa38      	bnew 24c <get_address+0x24c>
 816:	4879 0000 0000 	pea 0 <get_address>
 81c:	4eb9 0000 0000 	jsr 0 <get_address>
 822:	588f           	addql #4,%sp
 824:	91c8           	subal %a0,%a0
 826:	6000 fa34      	braw 25c <get_address+0x25c>
 82a:	7200           	moveq #0,%d1
 82c:	6000 f866      	braw 94 <get_address+0x94>
 830:	2279 0000 0000 	moveal 0 <get_address>,%a1
 836:	2d69 001c fff0 	movel %a1@(28),%fp@(-16)
 83c:	2a06           	movel %d6,%d5
 83e:	da85           	addl %d5,%d5
 840:	2606           	movel %d6,%d3
 842:	5783           	subql #3,%d3
 844:	49ee ffec      	lea %fp@(-20),%a4
 848:	6000 f8d2      	braw 11c <get_address+0x11c>
 84c:	203c 7fff ffff 	movel #2147483647,%d0
 852:	4aa8 001c      	tstl %a0@(28)
 856:	6e00 fdc8      	bgtw 620 <get_address+0x620>
 85a:	7000           	moveq #0,%d0
 85c:	6000 fdc2      	braw 620 <get_address+0x620>
 860:	7000           	moveq #0,%d0
 862:	2d40 fff0      	movel %d0,%fp@(-16)
 866:	1010           	moveb %a0@,%d0
 868:	6000 f8ec      	braw 156 <get_address+0x156>
 86c:	7000           	moveq #0,%d0
 86e:	6000 fe92      	braw 702 <get_address+0x702>
 872:	2001           	movel %d1,%d0
 874:	2140 001c      	movel %d0,%a0@(28)
 878:	6000 fd9c      	braw 616 <get_address+0x616>
 87c:	2279 0000 0000 	moveal 0 <get_address>,%a1
 882:	2d69 006e fff0 	movel %a1@(110),%fp@(-16)
 888:	2a06           	movel %d6,%d5
 88a:	da85           	addl %d5,%d5
 88c:	2606           	movel %d6,%d3
 88e:	5783           	subql #3,%d3
 890:	49ee ffec      	lea %fp@(-20),%a4
 894:	6000 f886      	braw 11c <get_address+0x11c>
 898:	2279 0000 0000 	moveal 0 <get_address>,%a1
 89e:	2d51 fff0      	movel %a1@,%fp@(-16)
 8a2:	2a06           	movel %d6,%d5
 8a4:	da85           	addl %d5,%d5
 8a6:	2606           	movel %d6,%d3
 8a8:	5783           	subql #3,%d3
 8aa:	49ee ffec      	lea %fp@(-20),%a4
 8ae:	6000 f86c      	braw 11c <get_address+0x11c>
 8b2:	7000           	moveq #0,%d0
 8b4:	6000 f800      	braw b6 <get_address+0xb6>
 8b8:	2279 0000 0000 	moveal 0 <get_address>,%a1
 8be:	2269 0318      	moveal %a1@(792),%a1
 8c2:	2d51 fff0      	movel %a1@,%fp@(-16)
 8c6:	2a06           	movel %d6,%d5
 8c8:	da85           	addl %d5,%d5
 8ca:	2606           	movel %d6,%d3
 8cc:	5783           	subql #3,%d3
 8ce:	49ee ffec      	lea %fp@(-20),%a4
 8d2:	6000 f848      	braw 11c <get_address+0x11c>
 8d6:	2239 0000 0000 	movel 0 <get_address>,%d1
 8dc:	2279 0000 0000 	moveal 0 <get_address>,%a1
 8e2:	b2fc 0000      	cmpaw #0,%a1
 8e6:	6700 01ac      	beqw a94 <get_address+0xa94>
 8ea:	7001           	moveq #1,%d0
 8ec:	b3c1           	cmpal %d1,%a1
 8ee:	670e           	beqs 8fe <get_address+0x8fe>
 8f0:	2251           	moveal %a1@,%a1
 8f2:	b2fc 0000      	cmpaw #0,%a1
 8f6:	6706           	beqs 8fe <get_address+0x8fe>
 8f8:	5280           	addql #1,%d0
 8fa:	b3c1           	cmpal %d1,%a1
 8fc:	66f2           	bnes 8f0 <get_address+0x8f0>
 8fe:	2d40 fff0      	movel %d0,%fp@(-16)
 902:	2a06           	movel %d6,%d5
 904:	da85           	addl %d5,%d5
 906:	2606           	movel %d6,%d3
 908:	5783           	subql #3,%d3
 90a:	49ee ffec      	lea %fp@(-20),%a4
 90e:	6000 f80c      	braw 11c <get_address+0x11c>
 912:	2279 0000 0000 	moveal 0 <get_address>,%a1
 918:	4aa9 0004      	tstl %a1@(4)
 91c:	6610           	bnes 92e <get_address+0x92e>
 91e:	2029 0048      	movel %a1@(72),%d0
 922:	670a           	beqs 92e <get_address+0x92e>
 924:	2240           	moveal %d0,%a1
 926:	60f0           	bras 918 <get_address+0x918>
 928:	2279 0000 0000 	moveal 0 <get_address>,%a1
 92e:	2d69 006e fff0 	movel %a1@(110),%fp@(-16)
 934:	2a06           	movel %d6,%d5
 936:	da85           	addl %d5,%d5
 938:	2606           	movel %d6,%d3
 93a:	5783           	subql #3,%d3
 93c:	49ee ffec      	lea %fp@(-20),%a4
 940:	6000 f7da      	braw 11c <get_address+0x11c>
 944:	2279 0000 0000 	moveal 0 <get_address>,%a1
 94a:	7000           	moveq #0,%d0
 94c:	b2fc 0000      	cmpaw #0,%a1
 950:	67ac           	beqs 8fe <get_address+0x8fe>
 952:	5280           	addql #1,%d0
 954:	2251           	moveal %a1@,%a1
 956:	b2fc 0000      	cmpaw #0,%a1
 95a:	67a2           	beqs 8fe <get_address+0x8fe>
 95c:	5280           	addql #1,%d0
 95e:	2251           	moveal %a1@,%a1
 960:	b2fc 0000      	cmpaw #0,%a1
 964:	66ec           	bnes 952 <get_address+0x952>
 966:	6096           	bras 8fe <get_address+0x8fe>
 968:	2f2e 0008      	movel %fp@(8),%sp@-
 96c:	4eb9 0000 0000 	jsr 0 <get_address>
 972:	2d40 fff0      	movel %d0,%fp@(-16)
 976:	206e ffec      	moveal %fp@(-20),%a0
 97a:	588f           	addql #4,%sp
 97c:	2a06           	movel %d6,%d5
 97e:	da85           	addl %d5,%d5
 980:	2606           	movel %d6,%d3
 982:	5783           	subql #3,%d3
 984:	49ee ffec      	lea %fp@(-20),%a4
 988:	6000 f792      	braw 11c <get_address+0x11c>
 98c:	2f2e 0008      	movel %fp@(8),%sp@-
 990:	4eb9 0000 0000 	jsr 0 <get_address>
 996:	2d40 fff0      	movel %d0,%fp@(-16)
 99a:	588f           	addql #4,%sp
 99c:	6600 fd9e      	bnew 73c <get_address+0x73c>
 9a0:	7201           	moveq #1,%d1
 9a2:	2d41 fff0      	movel %d1,%fp@(-16)
 9a6:	206e ffec      	moveal %fp@(-20),%a0
 9aa:	2a06           	movel %d6,%d5
 9ac:	da85           	addl %d5,%d5
 9ae:	2606           	movel %d6,%d3
 9b0:	5783           	subql #3,%d3
 9b2:	49ee ffec      	lea %fp@(-20),%a4
 9b6:	6000 f764      	braw 11c <get_address+0x11c>
 9ba:	2f2e 0008      	movel %fp@(8),%sp@-
 9be:	4eb9 0000 0000 	jsr 0 <get_address>
 9c4:	2d40 fff0      	movel %d0,%fp@(-16)
 9c8:	588f           	addql #4,%sp
 9ca:	6600 fd70      	bnew 73c <get_address+0x73c>
 9ce:	7001           	moveq #1,%d0
 9d0:	2d40 fff0      	movel %d0,%fp@(-16)
 9d4:	206e ffec      	moveal %fp@(-20),%a0
 9d8:	2a06           	movel %d6,%d5
 9da:	da85           	addl %d5,%d5
 9dc:	2606           	movel %d6,%d3
 9de:	5783           	subql #3,%d3
 9e0:	49ee ffec      	lea %fp@(-20),%a4
 9e4:	6000 f736      	braw 11c <get_address+0x11c>
 9e8:	2279 0000 0000 	moveal 0 <get_address>,%a1
 9ee:	7000           	moveq #0,%d0
 9f0:	b2fc 0000      	cmpaw #0,%a1
 9f4:	6700 ff08      	beqw 8fe <get_address+0x8fe>
 9f8:	5280           	addql #1,%d0
 9fa:	2269 000c      	moveal %a1@(12),%a1
 9fe:	b2fc 0000      	cmpaw #0,%a1
 a02:	6700 fefa      	beqw 8fe <get_address+0x8fe>
 a06:	5280           	addql #1,%d0
 a08:	2269 000c      	moveal %a1@(12),%a1
 a0c:	b2fc 0000      	cmpaw #0,%a1
 a10:	66e6           	bnes 9f8 <get_address+0x9f8>
 a12:	6000 feea      	braw 8fe <get_address+0x8fe>
 a16:	2f2e 0008      	movel %fp@(8),%sp@-
 a1a:	4eb9 0000 0000 	jsr 0 <get_address>
 a20:	2d40 fff0      	movel %d0,%fp@(-16)
 a24:	206e ffec      	moveal %fp@(-20),%a0
 a28:	588f           	addql #4,%sp
 a2a:	2a06           	movel %d6,%d5
 a2c:	da85           	addl %d5,%d5
 a2e:	2606           	movel %d6,%d3
 a30:	5783           	subql #3,%d3
 a32:	49ee ffec      	lea %fp@(-20),%a4
 a36:	6000 f6e4      	braw 11c <get_address+0x11c>
 a3a:	2239 0000 0000 	movel 0 <get_address>,%d1
 a40:	2279 0000 0000 	moveal 0 <get_address>,%a1
 a46:	b2fc 0000      	cmpaw #0,%a1
 a4a:	6748           	beqs a94 <get_address+0xa94>
 a4c:	7001           	moveq #1,%d0
 a4e:	b3c1           	cmpal %d1,%a1
 a50:	6700 feac      	beqw 8fe <get_address+0x8fe>
 a54:	2269 000c      	moveal %a1@(12),%a1
 a58:	b2fc 0000      	cmpaw #0,%a1
 a5c:	6700 fea0      	beqw 8fe <get_address+0x8fe>
 a60:	5280           	addql #1,%d0
 a62:	b3c1           	cmpal %d1,%a1
 a64:	66ee           	bnes a54 <get_address+0xa54>
 a66:	2d40 fff0      	movel %d0,%fp@(-16)
 a6a:	6000 fe96      	braw 902 <get_address+0x902>
 a6e:	2279 0000 0000 	moveal 0 <get_address>,%a1
 a74:	2229 031c      	movel %a1@(796),%d1
 a78:	5281           	addql #1,%d1
 a7a:	2d41 fff0      	movel %d1,%fp@(-16)
 a7e:	2a06           	movel %d6,%d5
 a80:	da85           	addl %d5,%d5
 a82:	2606           	movel %d6,%d3
 a84:	5783           	subql #3,%d3
 a86:	49ee ffec      	lea %fp@(-20),%a4
 a8a:	6000 f690      	braw 11c <get_address+0x11c>
 a8e:	70ff           	moveq #-1,%d0
 a90:	6000 f638      	braw ca <get_address+0xca>
 a94:	7000           	moveq #0,%d0
 a96:	2d40 fff0      	movel %d0,%fp@(-16)
 a9a:	6000 fe66      	braw 902 <get_address+0x902>
 a9e:	216e fff4 001c 	movel %fp@(-12),%a0@(28)
 aa4:	216e fff8 0020 	movel %fp@(-8),%a0@(32)
 aaa:	216e fffc 0024 	movel %fp@(-4),%a0@(36)
 ab0:	91c8           	subal %a0,%a0
 ab2:	6000 f7a8      	braw 25c <get_address+0x25c>

Disassembly of section .text.parse_cmd_address:

00000000 <parse_cmd_address>:
   0:	518f           	subql #8,%sp
   2:	48e7 1f1e      	moveml %d3-%d7/%a3-%fp,%sp@-
   6:	2c6f 0030      	moveal %sp@(48),%fp
   a:	2c2f 0038      	movel %sp@(56),%d6
   e:	7e00           	moveq #0,%d7
  10:	7601           	moveq #1,%d3
  12:	4bf9 0000 0000 	lea 0 <parse_cmd_address>,%a5
  18:	49f9 0000 0000 	lea 0 <parse_cmd_address>,%a4
  1e:	2a0e           	movel %fp,%d5
  20:	5085           	addql #8,%d5
  22:	47f9 0000 0000 	lea 0 <parse_cmd_address>,%a3
  28:	2d6e 002c 0028 	movel %fp@(44),%fp@(40)
  2e:	2f0e           	movel %fp,%sp@-
  30:	4e95           	jsr %a5@
  32:	2d40 002c      	movel %d0,%fp@(44)
  36:	2f2e 0008      	movel %fp@(8),%sp@-
  3a:	4e94           	jsr %a4@
  3c:	2d40 0008      	movel %d0,%fp@(8)
  40:	2803           	movel %d3,%d4
  42:	5284           	addql #1,%d4
  44:	2f03           	movel %d3,%sp@-
  46:	4aae 0024      	tstl %fp@(36)
  4a:	57c0           	seq %d0
  4c:	4880           	extw %d0
  4e:	48c0           	extl %d0
  50:	4480           	negl %d0
  52:	2f00           	movel %d0,%sp@-
  54:	2f06           	movel %d6,%sp@-
  56:	2f2e 001c      	movel %fp@(28),%sp@-
  5a:	2f2e 0030      	movel %fp@(48),%sp@-
  5e:	2f05           	movel %d5,%sp@-
  60:	2f0e           	movel %fp,%sp@-
  62:	4e93           	jsr %a3@
  64:	2600           	movel %d0,%d3
  66:	226e 0008      	moveal %fp@(8),%a1
  6a:	4fef 0024      	lea %sp@(36),%sp
  6e:	b2fc 0000      	cmpaw #0,%a1
  72:	677e           	beqs f2 <parse_cmd_address+0xf2>
  74:	0c80 7fff ffff 	cmpil #2147483647,%d0
  7a:	6700 0086      	beqw 102 <parse_cmd_address+0x102>
  7e:	2d40 002c      	movel %d0,%fp@(44)
  82:	202e 0024      	movel %fp@(36),%d0
  86:	5280           	addql #1,%d0
  88:	2d40 0024      	movel %d0,%fp@(36)
  8c:	1411           	moveb %a1@,%d2
  8e:	0c02 003b      	cmpib #59,%d2
  92:	6700 00ae      	beqw 142 <parse_cmd_address+0x142>
  96:	0c02 002c      	cmpib #44,%d2
  9a:	6600 019a      	bnew 236 <parse_cmd_address+0x236>
  9e:	5289           	addql #1,%a1
  a0:	2d49 0008      	movel %a1,%fp@(8)
  a4:	2604           	movel %d4,%d3
  a6:	2d6e 002c 0028 	movel %fp@(44),%fp@(40)
  ac:	2f0e           	movel %fp,%sp@-
  ae:	4e95           	jsr %a5@
  b0:	2d40 002c      	movel %d0,%fp@(44)
  b4:	2f2e 0008      	movel %fp@(8),%sp@-
  b8:	4e94           	jsr %a4@
  ba:	2d40 0008      	movel %d0,%fp@(8)
  be:	2803           	movel %d3,%d4
  c0:	5284           	addql #1,%d4
  c2:	2f03           	movel %d3,%sp@-
  c4:	4aae 0024      	tstl %fp@(36)
  c8:	57c0           	seq %d0
  ca:	4880           	extw %d0
  cc:	48c0           	extl %d0
  ce:	4480           	negl %d0
  d0:	2f00           	movel %d0,%sp@-
  d2:	2f06           	movel %d6,%sp@-
  d4:	2f2e 001c      	movel %fp@(28),%sp@-
  d8:	2f2e 0030      	movel %fp@(48),%sp@-
  dc:	2f05           	movel %d5,%sp@-
  de:	2f0e           	movel %fp,%sp@-
  e0:	4e93           	jsr %a3@
  e2:	2600           	movel %d0,%d3
  e4:	226e 0008      	moveal %fp@(8),%a1
  e8:	4fef 0024      	lea %sp@(36),%sp
  ec:	b2fc 0000      	cmpaw #0,%a1
  f0:	6682           	bnes 74 <parse_cmd_address+0x74>
  f2:	7000           	moveq #0,%d0
  f4:	4a87           	tstl %d7
  f6:	6600 0128      	bnew 220 <parse_cmd_address+0x220>
  fa:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
  fe:	508f           	addql #8,%sp
 100:	4e75           	rts
 102:	1011           	moveb %a1@,%d0
 104:	0c00 0025      	cmpib #37,%d0
 108:	676a           	beqs 174 <parse_cmd_address+0x174>
 10a:	0c00 002a      	cmpib #42,%d0
 10e:	6600 ff72      	bnew 82 <parse_cmd_address+0x82>
 112:	4878 002a      	pea 2a <parse_cmd_address+0x2a>
 116:	2f39 0000 0000 	movel 0 <parse_cmd_address>,%sp@-
 11c:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 122:	508f           	addql #8,%sp
 124:	4a80           	tstl %d0
 126:	6700 01d2      	beqw 2fa <parse_cmd_address+0x2fa>
 12a:	202e 0024      	movel %fp@(36),%d0
 12e:	226e 0008      	moveal %fp@(8),%a1
 132:	5280           	addql #1,%d0
 134:	2d40 0024      	movel %d0,%fp@(36)
 138:	1411           	moveb %a1@,%d2
 13a:	0c02 003b      	cmpib #59,%d2
 13e:	6600 ff56      	bnew 96 <parse_cmd_address+0x96>
 142:	4aae 001c      	tstl %fp@(28)
 146:	6600 ff56      	bnew 9e <parse_cmd_address+0x9e>
 14a:	202e 002c      	movel %fp@(44),%d0
 14e:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 154:	2140 001c      	movel %d0,%a0@(28)
 158:	6f00 0084      	blew 1de <parse_cmd_address+0x1de>
 15c:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 162:	226e 0008      	moveal %fp@(8),%a1
 166:	7e01           	moveq #1,%d7
 168:	5289           	addql #1,%a1
 16a:	2d49 0008      	movel %a1,%fp@(8)
 16e:	2604           	movel %d4,%d3
 170:	6000 ff34      	braw a6 <parse_cmd_address+0xa6>
 174:	5289           	addql #1,%a1
 176:	2d49 0008      	movel %a1,%fp@(8)
 17a:	202e 0030      	movel %fp@(48),%d0
 17e:	720a           	moveq #10,%d1
 180:	b280           	cmpl %d0,%d1
 182:	6550           	bcss 1d4 <parse_cmd_address+0x1d4>
 184:	2400           	movel %d0,%d2
 186:	d482           	addl %d2,%d2
 188:	307b 2806      	moveaw %pc@(190 <parse_cmd_address+0x190>,%d2:l),%a0
 18c:	4efb 8002      	jmp %pc@(190 <parse_cmd_address+0x190>,%a0:w)
 190:	0076 0016 011e 	oriw #22,%fp@(0)@(d8,%d0:w)
 196:	00d8 
 198:	00b6 0016 0066 	oril #1441894,%fp@(0)
 19e:	0140 
 1a0:	0066 0066      	oriw #102,%fp@-
 1a4:	0076 4aae 0014 	oriw #19118,%fp@(14,%d0:w)
 1aa:	6c4a           	bges 1f6 <parse_cmd_address+0x1f6>
 1ac:	7201           	moveq #1,%d1
 1ae:	2d41 0028      	movel %d1,%fp@(40)
 1b2:	b280           	cmpl %d0,%d1
 1b4:	6700 01d4      	beqw 38a <parse_cmd_address+0x38a>
 1b8:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 1be:	7000           	moveq #0,%d0
 1c0:	b0fc 0000      	cmpaw #0,%a0
 1c4:	670a           	beqs 1d0 <parse_cmd_address+0x1d0>
 1c6:	5280           	addql #1,%d0
 1c8:	2050           	moveal %a0@,%a0
 1ca:	b0fc 0000      	cmpaw #0,%a0
 1ce:	66f6           	bnes 1c6 <parse_cmd_address+0x1c6>
 1d0:	2d40 002c      	movel %d0,%fp@(44)
 1d4:	202e 0024      	movel %fp@(36),%d0
 1d8:	5280           	addql #1,%d0
 1da:	6000 feaa      	braw 86 <parse_cmd_address+0x86>
 1de:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 1e4:	226e 0008      	moveal %fp@(8),%a1
 1e8:	7e01           	moveq #1,%d7
 1ea:	5289           	addql #1,%a1
 1ec:	2d49 0008      	movel %a1,%fp@(8)
 1f0:	2604           	movel %d4,%d3
 1f2:	6000 feb2      	braw a6 <parse_cmd_address+0xa6>
 1f6:	206f 0034      	moveal %sp@(52),%a0
 1fa:	20bc 0000 0000 	movel #0,%a0@
 200:	7000           	moveq #0,%d0
 202:	6000 fef0      	braw f4 <parse_cmd_address+0xf4>
 206:	7001           	moveq #1,%d0
 208:	2d40 0028      	movel %d0,%fp@(40)
 20c:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 212:	2d50 002c      	movel %a0@,%fp@(44)
 216:	202e 0024      	movel %fp@(36),%d0
 21a:	5280           	addql #1,%d0
 21c:	6000 fe68      	braw 86 <parse_cmd_address+0x86>
 220:	2f40 0028      	movel %d0,%sp@(40)
 224:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 22a:	202f 0028      	movel %sp@(40),%d0
 22e:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
 232:	508f           	addql #8,%sp
 234:	4e75           	rts
 236:	5380           	subql #1,%d0
 238:	6700 017e      	beqw 3b8 <parse_cmd_address+0x3b8>
 23c:	7001           	moveq #1,%d0
 23e:	4a87           	tstl %d7
 240:	6700 feb8      	beqw fa <parse_cmd_address+0xfa>
 244:	60da           	bras 220 <parse_cmd_address+0x220>
 246:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 24c:	2d68 006e 0028 	movel %a0@(110),%fp@(40)
 252:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 258:	2d68 006e 002c 	movel %a0@(110),%fp@(44)
 25e:	202e 0024      	movel %fp@(36),%d0
 262:	5280           	addql #1,%d0
 264:	6000 fe20      	braw 86 <parse_cmd_address+0x86>
 268:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 26e:	2448           	moveal %a0,%a2
 270:	2068 0044      	moveal %a0@(68),%a0
 274:	b0fc 0000      	cmpaw #0,%a0
 278:	6706           	beqs 280 <parse_cmd_address+0x280>
 27a:	4aaa 0004      	tstl %a2@(4)
 27e:	67ee           	beqs 26e <parse_cmd_address+0x26e>
 280:	2d6a 006e 0028 	movel %a2@(110),%fp@(40)
 286:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 28c:	2448           	moveal %a0,%a2
 28e:	2068 0048      	moveal %a0@(72),%a0
 292:	b0fc 0000      	cmpaw #0,%a0
 296:	6706           	beqs 29e <parse_cmd_address+0x29e>
 298:	4aaa 0004      	tstl %a2@(4)
 29c:	67ee           	beqs 28c <parse_cmd_address+0x28c>
 29e:	2d6a 006e 002c 	movel %a2@(110),%fp@(44)
 2a4:	202e 0024      	movel %fp@(36),%d0
 2a8:	5280           	addql #1,%d0
 2aa:	6000 fdda      	braw 86 <parse_cmd_address+0x86>
 2ae:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 2b4:	2068 0318      	moveal %a0@(792),%a0
 2b8:	2010           	movel %a0@,%d0
 2ba:	6600 00c0      	bnew 37c <parse_cmd_address+0x37c>
 2be:	42ae 002c      	clrl %fp@(44)
 2c2:	42ae 0028      	clrl %fp@(40)
 2c6:	202e 0024      	movel %fp@(36),%d0
 2ca:	5280           	addql #1,%d0
 2cc:	6000 fdb8      	braw 86 <parse_cmd_address+0x86>
 2d0:	7001           	moveq #1,%d0
 2d2:	2d40 0028      	movel %d0,%fp@(40)
 2d6:	2f0e           	movel %fp,%sp@-
 2d8:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 2de:	2d40 002c      	movel %d0,%fp@(44)
 2e2:	588f           	addql #4,%sp
 2e4:	6606           	bnes 2ec <parse_cmd_address+0x2ec>
 2e6:	7201           	moveq #1,%d1
 2e8:	2d41 002c      	movel %d1,%fp@(44)
 2ec:	226e 0008      	moveal %fp@(8),%a1
 2f0:	202e 0024      	movel %fp@(36),%d0
 2f4:	5280           	addql #1,%d0
 2f6:	6000 fd8e      	braw 86 <parse_cmd_address+0x86>
 2fa:	4aae 0030      	tstl %fp@(48)
 2fe:	6600 fef6      	bnew 1f6 <parse_cmd_address+0x1f6>
 302:	226e 0008      	moveal %fp@(8),%a1
 306:	5289           	addql #1,%a1
 308:	2d49 0008      	movel %a1,%fp@(8)
 30c:	4aae 001c      	tstl %fp@(28)
 310:	6600 fd70      	bnew 82 <parse_cmd_address+0x82>
 314:	42a7           	clrl %sp@-
 316:	4878 003c      	pea 3c <parse_cmd_address+0x3c>
 31a:	43f9 0000 0000 	lea 0 <parse_cmd_address>,%a1
 320:	2f49 0030      	movel %a1,%sp@(48)
 324:	4e91           	jsr %a1@
 326:	2f00           	movel %d0,%sp@-
 328:	2f40 0030      	movel %d0,%sp@(48)
 32c:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 332:	4fef 000c      	lea %sp@(12),%sp
 336:	206f 0024      	moveal %sp@(36),%a0
 33a:	226f 0028      	moveal %sp@(40),%a1
 33e:	4a80           	tstl %d0
 340:	6700 fdb0      	beqw f2 <parse_cmd_address+0xf2>
 344:	2d50 0028      	movel %a0@,%fp@(40)
 348:	42a7           	clrl %sp@-
 34a:	4878 003e      	pea 3e <parse_cmd_address+0x3e>
 34e:	4e91           	jsr %a1@
 350:	2f00           	movel %d0,%sp@-
 352:	2f40 0030      	movel %d0,%sp@(48)
 356:	4eb9 0000 0000 	jsr 0 <parse_cmd_address>
 35c:	4fef 000c      	lea %sp@(12),%sp
 360:	206f 0024      	moveal %sp@(36),%a0
 364:	4a80           	tstl %d0
 366:	6700 fd8a      	beqw f2 <parse_cmd_address+0xf2>
 36a:	2d50 002c      	movel %a0@,%fp@(44)
 36e:	202e 0024      	movel %fp@(36),%d0
 372:	5280           	addql #1,%d0
 374:	226e 0008      	moveal %fp@(8),%a1
 378:	6000 fd0c      	braw 86 <parse_cmd_address+0x86>
 37c:	7201           	moveq #1,%d1
 37e:	2d41 0028      	movel %d1,%fp@(40)
 382:	2d40 002c      	movel %d0,%fp@(44)
 386:	6000 fe4c      	braw 1d4 <parse_cmd_address+0x1d4>
 38a:	2079 0000 0000 	moveal 0 <parse_cmd_address>,%a0
 390:	7000           	moveq #0,%d0
 392:	b0fc 0000      	cmpaw #0,%a0
 396:	6700 fe38      	beqw 1d0 <parse_cmd_address+0x1d0>
 39a:	5280           	addql #1,%d0
 39c:	2068 000c      	moveal %a0@(12),%a0
 3a0:	b0fc 0000      	cmpaw #0,%a0
 3a4:	6700 fe2a      	beqw 1d0 <parse_cmd_address+0x1d0>
 3a8:	5280           	addql #1,%d0
 3aa:	2068 000c      	moveal %a0@(12),%a0
 3ae:	b0fc 0000      	cmpaw #0,%a0
 3b2:	66e6           	bnes 39a <parse_cmd_address+0x39a>
 3b4:	6000 fe1a      	braw 1d0 <parse_cmd_address+0x1d0>
 3b8:	2d6e 002c 0028 	movel %fp@(44),%fp@(40)
 3be:	0c83 7fff ffff 	cmpil #2147483647,%d3
 3c4:	6600 fe76      	bnew 23c <parse_cmd_address+0x23c>
 3c8:	42ae 0024      	clrl %fp@(36)
 3cc:	7001           	moveq #1,%d0
 3ce:	6000 fe6e      	braw 23e <parse_cmd_address+0x23e>

Disassembly of section .text.ex_copymove:

00000000 <ex_copymove>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	42a7           	clrl %sp@-
   a:	2f0b           	movel %a3,%sp@-
   c:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  12:	508f           	addql #8,%sp
  14:	4a80           	tstl %d0
  16:	6606           	bnes 1e <ex_copymove+0x1e>
  18:	261f           	movel %sp@+,%d3
  1a:	265f           	moveal %sp@+,%a3
  1c:	4e75           	rts
  1e:	4878 0001      	pea 1 <ex_copymove+0x1>
  22:	42a7           	clrl %sp@-
  24:	42a7           	clrl %sp@-
  26:	42a7           	clrl %sp@-
  28:	2f2b 0030      	movel %a3@(48),%sp@-
  2c:	2f0b           	movel %a3,%sp@-
  2e:	2f0b           	movel %a3,%sp@-
  30:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  36:	2600           	movel %d0,%d3
  38:	4fef 001c      	lea %sp@(28),%sp
  3c:	4a93           	tstl %a3@
  3e:	6700 00a2      	beqw e2 <ex_copymove+0xe2>
  42:	2f0b           	movel %a3,%sp@-
  44:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  4a:	2053           	moveal %a3@,%a0
  4c:	588f           	addql #4,%sp
  4e:	4a10           	tstb %a0@
  50:	6600 00b4      	bnew 106 <ex_copymove+0x106>
  54:	0c83 7fff fffe 	cmpil #2147483646,%d3
  5a:	6274           	bhis d0 <ex_copymove+0xd0>
  5c:	2079 0000 0000 	moveal 0 <ex_copymove>,%a0
  62:	b690           	cmpl %a0@,%d3
  64:	6e6a           	bgts d0 <ex_copymove+0xd0>
  66:	222b 002c      	movel %a3@(44),%d1
  6a:	202b 0028      	movel %a3@(40),%d0
  6e:	0cab 0000 0124 	cmpil #292,%a3@(20)
  74:	0014 
  76:	6774           	beqs ec <ex_copymove+0xec>
  78:	2f03           	movel %d3,%sp@-
  7a:	2f01           	movel %d1,%sp@-
  7c:	2f00           	movel %d0,%sp@-
  7e:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  84:	4fef 000c      	lea %sp@(12),%sp
  88:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  8e:	4878 0006      	pea 6 <ex_copymove+0x6>
  92:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  98:	202b 0034      	movel %a3@(52),%d0
  9c:	588f           	addql #4,%sp
  9e:	6700 ff78      	beqw 18 <ex_copymove+0x18>
  a2:	7201           	moveq #1,%d1
  a4:	c280           	andl %d0,%d1
  a6:	2f01           	movel %d1,%sp@-
  a8:	7202           	moveq #2,%d1
  aa:	c280           	andl %d0,%d1
  ac:	2f01           	movel %d1,%sp@-
  ae:	2079 0000 0000 	moveal 0 <ex_copymove>,%a0
  b4:	2f28 001c      	movel %a0@(28),%sp@-
  b8:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  be:	7001           	moveq #1,%d0
  c0:	23c0 0000 0000 	movel %d0,0 <ex_copymove>
  c6:	4fef 000c      	lea %sp@(12),%sp
  ca:	261f           	movel %sp@+,%d3
  cc:	265f           	moveal %sp@+,%a3
  ce:	4e75           	rts
  d0:	2f7c 0000 0000 	movel #0,%sp@(12)
  d6:	000c 
  d8:	261f           	movel %sp@+,%d3
  da:	265f           	moveal %sp@+,%a3
  dc:	4ef9 0000 0000 	jmp 0 <ex_copymove>
  e2:	42ab 0004      	clrl %a3@(4)
  e6:	261f           	movel %sp@+,%d3
  e8:	265f           	moveal %sp@+,%a3
  ea:	4e75           	rts
  ec:	2f03           	movel %d3,%sp@-
  ee:	2f01           	movel %d1,%sp@-
  f0:	2f00           	movel %d0,%sp@-
  f2:	4eb9 0000 0000 	jsr 0 <ex_copymove>
  f8:	4fef 000c      	lea %sp@(12),%sp
  fc:	4a80           	tstl %d0
  fe:	6688           	bnes 88 <ex_copymove+0x88>
 100:	261f           	movel %sp@+,%d3
 102:	265f           	moveal %sp@+,%a3
 104:	4e75           	rts
 106:	2f08           	movel %a0,%sp@-
 108:	4879 0000 0000 	pea 0 <ex_copymove>
 10e:	4eb9 0000 0000 	jsr 0 <ex_copymove>
 114:	508f           	addql #8,%sp
 116:	261f           	movel %sp@+,%d3
 118:	265f           	moveal %sp@+,%a3
 11a:	4e75           	rts

Disassembly of section .text.skip_cmd_arg:

00000000 <skip_cmd_arg>:
   0:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   4:	266f 0014      	moveal %sp@(20),%a3
   8:	282f 0018      	movel %sp@(24),%d4
   c:	1013           	moveb %a3@,%d0
   e:	49f9 0000 0000 	lea 0 <skip_cmd_arg>,%a4
  14:	672c           	beqs 42 <skip_cmd_arg+0x42>
  16:	0280 0000 00ff 	andil #255,%d0
  1c:	2f00           	movel %d0,%sp@-
  1e:	4e94           	jsr %a4@
  20:	588f           	addql #4,%sp
  22:	4a80           	tstl %d0
  24:	661c           	bnes 42 <skip_cmd_arg+0x42>
  26:	0c13 005c      	cmpib #92,%a3@
  2a:	671e           	beqs 4a <skip_cmd_arg+0x4a>
  2c:	260b           	movel %a3,%d3
  2e:	2f03           	movel %d3,%sp@-
  30:	2079 0000 0000 	moveal 0 <skip_cmd_arg>,%a0
  36:	4e90           	jsr %a0@
  38:	2643           	moveal %d3,%a3
  3a:	d7c0           	addal %d0,%a3
  3c:	1013           	moveb %a3@,%d0
  3e:	588f           	addql #4,%sp
  40:	66d4           	bnes 16 <skip_cmd_arg+0x16>
  42:	200b           	movel %a3,%d0
  44:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  48:	4e75           	rts
  4a:	4a2b 0001      	tstb %a3@(1)
  4e:	67dc           	beqs 2c <skip_cmd_arg+0x2c>
  50:	260b           	movel %a3,%d3
  52:	5283           	addql #1,%d3
  54:	4a84           	tstl %d4
  56:	67d6           	beqs 2e <skip_cmd_arg+0x2e>
  58:	2f03           	movel %d3,%sp@-
  5a:	4eb9 0000 0000 	jsr 0 <skip_cmd_arg>
  60:	588f           	addql #4,%sp
  62:	2040           	moveal %d0,%a0
  64:	4868 0001      	pea %a0@(1)
  68:	2f03           	movel %d3,%sp@-
  6a:	2f0b           	movel %a3,%sp@-
  6c:	4eb9 0000 0000 	jsr 0 <skip_cmd_arg>
  72:	4fef 000c      	lea %sp@(12),%sp
  76:	260b           	movel %a3,%d3
  78:	60b4           	bras 2e <skip_cmd_arg+0x2e>

Disassembly of section .text.get_bad_opt:

00000000 <get_bad_opt>:
   0:	2f0c           	movel %a4,%sp@-
   2:	2f0b           	movel %a3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	4879 0000 0000 	pea 0 <get_bad_opt>
   e:	2f0b           	movel %a3,%sp@-
  10:	49f9 0000 0000 	lea 0 <get_bad_opt>,%a4
  16:	4e94           	jsr %a4@
  18:	508f           	addql #8,%sp
  1a:	4a80           	tstl %d0
  1c:	6612           	bnes 30 <get_bad_opt+0x30>
  1e:	70ff           	moveq #-1,%d0
  20:	206f 0010      	moveal %sp@(16),%a0
  24:	2140 0060      	movel %d0,%a0@(96)
  28:	7001           	moveq #1,%d0
  2a:	265f           	moveal %sp@+,%a3
  2c:	285f           	moveal %sp@+,%a4
  2e:	4e75           	rts
  30:	4879 0000 0000 	pea 0 <get_bad_opt>
  36:	2f0b           	movel %a3,%sp@-
  38:	4e94           	jsr %a4@
  3a:	508f           	addql #8,%sp
  3c:	4a80           	tstl %d0
  3e:	660e           	bnes 4e <get_bad_opt+0x4e>
  40:	70fe           	moveq #-2,%d0
  42:	206f 0010      	moveal %sp@(16),%a0
  46:	2140 0060      	movel %d0,%a0@(96)
  4a:	7001           	moveq #1,%d0
  4c:	60dc           	bras 2a <get_bad_opt+0x2a>
  4e:	7000           	moveq #0,%d0
  50:	1013           	moveb %a3@,%d0
  52:	41f9 0000 0000 	lea 0 <get_bad_opt>,%a0
  58:	0c30 0001 0800 	cmpib #1,%a0@(0,%d0:l)
  5e:	6612           	bnes 72 <get_bad_opt+0x72>
  60:	4a2b 0001      	tstb %a3@(1)
  64:	660c           	bnes 72 <get_bad_opt+0x72>
  66:	206f 0010      	moveal %sp@(16),%a0
  6a:	2140 0060      	movel %d0,%a0@(96)
  6e:	7001           	moveq #1,%d0
  70:	60b8           	bras 2a <get_bad_opt+0x2a>
  72:	7000           	moveq #0,%d0
  74:	265f           	moveal %sp@+,%a3
  76:	285f           	moveal %sp@+,%a4
  78:	4e75           	rts

Disassembly of section .text.expand_argopt:

00000000 <expand_argopt>:
   0:	48e7 001e      	moveml %a3-%fp,%sp@-
   4:	266f 0018      	moveal %sp@(24),%a3
   8:	2853           	moveal %a3@,%a4
   a:	202b 0050      	movel %a3@(80),%d0
   e:	b08c           	cmpl %a4,%d0
  10:	6408           	bccs 1a <expand_argopt+0x1a>
  12:	0c2c 003d ffff 	cmpib #61,%a4@(-1)
  18:	6778           	beqs 92 <expand_argopt+0x92>
  1a:	7002           	moveq #2,%d0
  1c:	b0ab 0008      	cmpl %a3@(8),%d0
  20:	6646           	bnes 68 <expand_argopt+0x68>
  22:	0c14 0066      	cmpib #102,%a4@
  26:	6640           	bnes 68 <expand_argopt+0x68>
  28:	0c2c 0066 0001 	cmpib #102,%a4@(1)
  2e:	6638           	bnes 68 <expand_argopt+0x68>
  30:	4878 0004      	pea 4 <expand_argopt+0x4>
  34:	4eb9 0000 0000 	jsr 0 <expand_argopt>
  3a:	2640           	moveal %d0,%a3
  3c:	206f 0024      	moveal %sp@(36),%a0
  40:	2080           	movel %d0,%a0@
  42:	588f           	addql #4,%sp
  44:	6700 0116      	beqw 15c <expand_argopt+0x15c>
  48:	7001           	moveq #1,%d0
  4a:	206f 0024      	moveal %sp@(36),%a0
  4e:	2080           	movel %d0,%a0@
  50:	4879 0000 0000 	pea 0 <expand_argopt>
  56:	4eb9 0000 0000 	jsr 0 <expand_argopt>
  5c:	2680           	movel %d0,%a3@
  5e:	588f           	addql #4,%sp
  60:	7001           	moveq #1,%d0
  62:	4cdf 7800      	moveml %sp@+,%a3-%fp
  66:	4e75           	rts
  68:	42a7           	clrl %sp@-
  6a:	4879 0000 0000 	pea 0 <expand_argopt>
  70:	2f2f 002c      	movel %sp@(44),%sp@-
  74:	2f2f 002c      	movel %sp@(44),%sp@-
  78:	2f2f 002c      	movel %sp@(44),%sp@-
  7c:	2f0b           	movel %a3,%sp@-
  7e:	2f2f 002c      	movel %sp@(44),%sp@-
  82:	4eb9 0000 0000 	jsr 0 <expand_argopt>
  88:	4fef 001c      	lea %sp@(28),%sp
  8c:	4cdf 7800      	moveml %sp@+,%a3-%fp
  90:	4e75           	rts
  92:	220c           	movel %a4,%d1
  94:	5381           	subql #1,%d1
  96:	9280           	subl %d0,%d1
  98:	7001           	moveq #1,%d0
  9a:	b081           	cmpl %d1,%d0
  9c:	6c00 00be      	bgew 15c <expand_argopt+0x15c>
  a0:	41ec fffd      	lea %a4@(-3),%a0
  a4:	0c10 0066      	cmpib #102,%a0@
  a8:	6630           	bnes da <expand_argopt+0xda>
  aa:	203c 0000 0000 	movel #0,%d0
  b0:	0c2c 0066 fffe 	cmpib #102,%a4@(-2)
  b6:	6622           	bnes da <expand_argopt+0xda>
  b8:	42a7           	clrl %sp@-
  ba:	2f00           	movel %d0,%sp@-
  bc:	2f2f 002c      	movel %sp@(44),%sp@-
  c0:	2f2f 002c      	movel %sp@(44),%sp@-
  c4:	2f2f 002c      	movel %sp@(44),%sp@-
  c8:	2f0b           	movel %a3,%sp@-
  ca:	2f2f 002c      	movel %sp@(44),%sp@-
  ce:	4eb9 0000 0000 	jsr 0 <expand_argopt>
  d4:	4fef 001c      	lea %sp@(28),%sp
  d8:	60b2           	bras 8c <expand_argopt+0x8c>
  da:	7009           	moveq #9,%d0
  dc:	b081           	cmpl %d1,%d0
  de:	6c00 0092      	bgew 172 <expand_argopt+0x172>
  e2:	4878 000a      	pea a <expand_argopt+0xa>
  e6:	4879 0000 0000 	pea 0 <expand_argopt>
  ec:	486c fff5      	pea %a4@(-11)
  f0:	4df9 0000 0000 	lea 0 <expand_argopt>,%fp
  f6:	4e96           	jsr %fp@
  f8:	4fef 000c      	lea %sp@(12),%sp
  fc:	4a80           	tstl %d0
  fe:	6764           	beqs 164 <expand_argopt+0x164>
 100:	4bec fffc      	lea %a4@(-4),%a5
 104:	0c15 0065      	cmpib #101,%a5@
 108:	6616           	bnes 120 <expand_argopt+0x120>
 10a:	0c2d 006e 0001 	cmpib #110,%a5@(1)
 110:	660e           	bnes 120 <expand_argopt+0x120>
 112:	203c 0000 0000 	movel #0,%d0
 118:	0c2d 0063 0002 	cmpib #99,%a5@(2)
 11e:	6798           	beqs b8 <expand_argopt+0xb8>
 120:	4878 0008      	pea 8 <expand_argopt+0x8>
 124:	4879 0000 0000 	pea 0 <expand_argopt>
 12a:	486c fff7      	pea %a4@(-9)
 12e:	4e96           	jsr %fp@
 130:	4fef 000c      	lea %sp@(12),%sp
 134:	4a80           	tstl %d0
 136:	675a           	beqs 192 <expand_argopt+0x192>
 138:	0c15 0062      	cmpib #98,%a5@
 13c:	661e           	bnes 15c <expand_argopt+0x15c>
 13e:	0c2d 0061 0001 	cmpib #97,%a5@(1)
 144:	6616           	bnes 15c <expand_argopt+0x15c>
 146:	0c2d 0064 0002 	cmpib #100,%a5@(2)
 14c:	660e           	bnes 15c <expand_argopt+0x15c>
 14e:	203c 0000 0000 	movel #0,%d0
 154:	42a7           	clrl %sp@-
 156:	2f00           	movel %d0,%sp@-
 158:	6000 ff62      	braw bc <expand_argopt+0xbc>
 15c:	7000           	moveq #0,%d0
 15e:	4cdf 7800      	moveml %sp@+,%a3-%fp
 162:	4e75           	rts
 164:	203c 0000 0000 	movel #0,%d0
 16a:	42a7           	clrl %sp@-
 16c:	2f00           	movel %d0,%sp@-
 16e:	6000 ff4c      	braw bc <expand_argopt+0xbc>
 172:	7002           	moveq #2,%d0
 174:	b081           	cmpl %d1,%d0
 176:	67e4           	beqs 15c <expand_argopt+0x15c>
 178:	4bec fffc      	lea %a4@(-4),%a5
 17c:	0c15 0065      	cmpib #101,%a5@
 180:	661e           	bnes 1a0 <expand_argopt+0x1a0>
 182:	0c2d 006e 0001 	cmpib #110,%a5@(1)
 188:	6616           	bnes 1a0 <expand_argopt+0x1a0>
 18a:	0c2d 0063 0002 	cmpib #99,%a5@(2)
 190:	660e           	bnes 1a0 <expand_argopt+0x1a0>
 192:	203c 0000 0000 	movel #0,%d0
 198:	42a7           	clrl %sp@-
 19a:	2f00           	movel %d0,%sp@-
 19c:	6000 ff1e      	braw bc <expand_argopt+0xbc>
 1a0:	7007           	moveq #7,%d0
 1a2:	b081           	cmpl %d1,%d0
 1a4:	6c92           	bges 138 <expand_argopt+0x138>
 1a6:	4df9 0000 0000 	lea 0 <expand_argopt>,%fp
 1ac:	4878 0008      	pea 8 <expand_argopt+0x8>
 1b0:	4879 0000 0000 	pea 0 <expand_argopt>
 1b6:	486c fff7      	pea %a4@(-9)
 1ba:	4e96           	jsr %fp@
 1bc:	4fef 000c      	lea %sp@(12),%sp
 1c0:	4a80           	tstl %d0
 1c2:	6600 ff74      	bnew 138 <expand_argopt+0x138>
 1c6:	60ca           	bras 192 <expand_argopt+0x192>

Disassembly of section .text.ends_excmd:

00000000 <ends_excmd>:
   0:	202f 0004      	movel %sp@(4),%d0
   4:	2239 0000 0000 	movel 0 <ends_excmd>,%d1
   a:	0cb9 000f 423f 	cmpil #999999,0 <ends_excmd>
  10:	0000 0000 
  14:	6706           	beqs 1c <ends_excmd+0x1c>
  16:	0801 000e      	btst #14,%d1
  1a:	6722           	beqs 3e <ends_excmd+0x3e>
  1c:	4a41           	tstw %d1
  1e:	6b1e           	bmis 3e <ends_excmd+0x3e>
  20:	7223           	moveq #35,%d1
  22:	4a80           	tstl %d0
  24:	671e           	beqs 44 <ends_excmd+0x44>
  26:	747c           	moveq #124,%d2
  28:	b480           	cmpl %d0,%d2
  2a:	6718           	beqs 44 <ends_excmd+0x44>
  2c:	b081           	cmpl %d1,%d0
  2e:	6714           	beqs 44 <ends_excmd+0x44>
  30:	720a           	moveq #10,%d1
  32:	b280           	cmpl %d0,%d1
  34:	57c0           	seq %d0
  36:	4880           	extw %d0
  38:	48c0           	extl %d0
  3a:	4480           	negl %d0
  3c:	4e75           	rts
  3e:	7222           	moveq #34,%d1
  40:	4a80           	tstl %d0
  42:	66e2           	bnes 26 <ends_excmd+0x26>
  44:	7001           	moveq #1,%d0
  46:	4e75           	rts

Disassembly of section .text.find_ex_command:

00000000 <find_ex_command>:
   0:	4e56 ffec      	linkw %fp,#-20
   4:	48e7 1e1c      	moveml %d3-%d6/%a3-%a5,%sp@-
   8:	2a6e 0008      	moveal %fp@(8),%a5
   c:	2239 0000 0000 	movel 0 <find_ex_command>,%d1
  12:	41f9 0000 0000 	lea 0 <find_ex_command>,%a0
  18:	2010           	movel %a0@,%d0
  1a:	0c81 000f 423f 	cmpil #999999,%d1
  20:	6700 0144      	beqw 166 <find_ex_command+0x166>
  24:	2600           	movel %d0,%d3
  26:	0283 0000 4000 	andil #16384,%d3
  2c:	0800 000e      	btst #14,%d0
  30:	6600 0134      	bnew 166 <find_ex_command+0x166>
  34:	266d 0008      	moveal %a5@(8),%a3
  38:	4aae 0010      	tstl %fp@(16)
  3c:	6700 086c      	beqw 8aa <find_ex_command+0x8aa>
  40:	2d4b fff4      	movel %a3,%fp@(-12)
  44:	1013           	moveb %a3@,%d0
  46:	0c00 0026      	cmpib #38,%d0
  4a:	6700 0312      	beqw 35e <find_ex_command+0x35e>
  4e:	0c00 0024      	cmpib #36,%d0
  52:	6700 031e      	beqw 372 <find_ex_command+0x372>
  56:	0280 0000 00ff 	andil #255,%d0
  5c:	2f00           	movel %d0,%sp@-
  5e:	4879 0000 0000 	pea 0 <find_ex_command>
  64:	283c 0000 0000 	movel #0,%d4
  6a:	2244           	moveal %d4,%a1
  6c:	4e91           	jsr %a1@
  6e:	508f           	addql #8,%sp
  70:	4a80           	tstl %d0
  72:	6700 0320      	beqw 394 <find_ex_command+0x394>
  76:	266d 0008      	moveal %a5@(8),%a3
  7a:	1013           	moveb %a3@,%d0
  7c:	0c00 0026      	cmpib #38,%d0
  80:	6700 07bc      	beqw 83e <find_ex_command+0x83e>
  84:	0c00 0024      	cmpib #36,%d0
  88:	6700 0700      	beqw 78a <find_ex_command+0x78a>
  8c:	0c00 0040      	cmpib #64,%d0
  90:	6700 0520      	beqw 5b2 <find_ex_command+0x5b2>
  94:	206e fff4      	moveal %fp@(-12),%a0
  98:	4a83           	tstl %d3
  9a:	6708           	beqs a4 <find_ex_command+0xa4>
  9c:	0c10 003c      	cmpib #60,%a0@
  a0:	6700 057c      	beqw 61e <find_ex_command+0x61e>
  a4:	2f08           	movel %a0,%sp@-
  a6:	2a3c 0000 0000 	movel #0,%d5
  ac:	2245           	moveal %d5,%a1
  ae:	4e91           	jsr %a1@
  b0:	206e fff4      	moveal %fp@(-12),%a0
  b4:	1210           	moveb %a0@,%d1
  b6:	588f           	addql #4,%sp
  b8:	266d 0008      	moveal %a5@(8),%a3
  bc:	0c01 0028      	cmpib #40,%d1
  c0:	6700 04d4      	beqw 596 <find_ex_command+0x596>
  c4:	b7c8           	cmpal %a0,%a3
  c6:	6700 07f2      	beqw 8ba <find_ex_command+0x8ba>
  ca:	2240           	moveal %d0,%a1
  cc:	0c11 002d      	cmpib #45,%a1@
  d0:	6700 04ba      	beqw 58c <find_ex_command+0x58c>
  d4:	0c01 005b      	cmpib #91,%d1
  d8:	6700 0728      	beqw 802 <find_ex_command+0x802>
  dc:	0c01 002e      	cmpib #46,%d1
  e0:	6700 09a4      	beqw a86 <find_ex_command+0xa86>
  e4:	0c13 0067      	cmpib #103,%a3@
  e8:	660a           	bnes f4 <find_ex_command+0xf4>
  ea:	0c2b 003a 0001 	cmpib #58,%a3@(1)
  f0:	6700 0706      	beqw 7f8 <find_ex_command+0x7f8>
  f4:	0c13 005b      	cmpib #91,%a3@
  f8:	6700 0664      	beqw 75e <find_ex_command+0x75e>
  fc:	2f08           	movel %a0,%sp@-
  fe:	2245           	moveal %d5,%a1
 100:	4e91           	jsr %a1@
 102:	486e fffc      	pea %fp@(-4)
 106:	2f00           	movel %d0,%sp@-
 108:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 10e:	2c00           	movel %d0,%d6
 110:	4fef 000c      	lea %sp@(12),%sp
 114:	6f00 09ea      	blew b00 <find_ex_command+0xb00>
 118:	206e fff4      	moveal %fp@(-12),%a0
 11c:	266d 0008      	moveal %a5@(8),%a3
 120:	2208           	movel %a0,%d1
 122:	928b           	subl %a3,%d1
 124:	7002           	moveq #2,%d0
 126:	b081           	cmpl %d1,%d0
 128:	6c08           	bges 132 <find_ex_command+0x132>
 12a:	0c2b 003a 0001 	cmpib #58,%a3@(1)
 130:	6720           	beqs 152 <find_ex_command+0x152>
 132:	1013           	moveb %a3@,%d0
 134:	0600 ffdc      	addib #-36,%d0
 138:	0c00 001c      	cmpib #28,%d0
 13c:	6200 099e      	bhiw adc <find_ex_command+0xadc>
 140:	0280 0000 00ff 	andil #255,%d0
 146:	243c 1000 0005 	movel #268435461,%d2
 14c:	0102           	btst %d0,%d2
 14e:	6700 098c      	beqw adc <find_ex_command+0xadc>
 152:	2b7c 0000 0219 	movel #537,%a5@(20)
 158:	0014 
 15a:	200b           	movel %a3,%d0
 15c:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 162:	4e5e           	unlk %fp
 164:	4e75           	rts
 166:	0280 0000 8000 	andil #32768,%d0
 16c:	57c0           	seq %d0
 16e:	4880           	extw %d0
 170:	48c0           	extl %d0
 172:	2600           	movel %d0,%d3
 174:	4483           	negl %d3
 176:	266d 0008      	moveal %a5@(8),%a3
 17a:	2d4b fff4      	movel %a3,%fp@(-12)
 17e:	4aae 0010      	tstl %fp@(16)
 182:	6600 fec0      	bnew 44 <find_ex_command+0x44>
 186:	2d4b fff4      	movel %a3,%fp@(-12)
 18a:	41f9 0000 0000 	lea 0 <find_ex_command>,%a0
 190:	2010           	movel %a0@,%d0
 192:	0c81 000f 423f 	cmpil #999999,%d1
 198:	6708           	beqs 1a2 <find_ex_command+0x1a2>
 19a:	0800 000e      	btst #14,%d0
 19e:	6700 027a      	beqw 41a <find_ex_command+0x41a>
 1a2:	4a40           	tstw %d0
 1a4:	6b00 0274      	bmiw 41a <find_ex_command+0x41a>
 1a8:	1013           	moveb %a3@,%d0
 1aa:	1200           	moveb %d0,%d1
 1ac:	0201 ffdf      	andib #-33,%d1
 1b0:	1401           	moveb %d1,%d2
 1b2:	0602 ffbf      	addib #-65,%d2
 1b6:	284b           	moveal %a3,%a4
 1b8:	0c02 0019      	cmpib #25,%d2
 1bc:	621a           	bhis 1d8 <find_ex_command+0x1d8>
 1be:	528c           	addql #1,%a4
 1c0:	2d4c fff4      	movel %a4,%fp@(-12)
 1c4:	1014           	moveb %a4@,%d0
 1c6:	1200           	moveb %d0,%d1
 1c8:	0201 ffdf      	andib #-33,%d1
 1cc:	1401           	moveb %d1,%d2
 1ce:	0602 ffbf      	addib #-65,%d2
 1d2:	0c02 0019      	cmpib #25,%d2
 1d6:	63e6           	blss 1be <find_ex_command+0x1be>
 1d8:	0c13 0070      	cmpib #112,%a3@
 1dc:	6700 0366      	beqw 544 <find_ex_command+0x544>
 1e0:	0c00 0039      	cmpib #57,%d0
 1e4:	6700 0452      	beqw 638 <find_ex_command+0x638>
 1e8:	b9cb           	cmpal %a3,%a4
 1ea:	6700 0942      	beqw b2e <find_ex_command+0xb2e>
 1ee:	99cb           	subal %a3,%a4
 1f0:	1013           	moveb %a3@,%d0
 1f2:	4a83           	tstl %d3
 1f4:	6608           	bnes 1fe <find_ex_command+0x1fe>
 1f6:	0c00 0064      	cmpib #100,%d0
 1fa:	6700 0968      	beqw b64 <find_ex_command+0xb64>
 1fe:	0280 0000 00ff 	andil #255,%d0
 204:	2040           	moveal %d0,%a0
 206:	43e8 ff9f      	lea %a0@(-97),%a1
 20a:	7019           	moveq #25,%d0
 20c:	b089           	cmpl %a1,%d0
 20e:	6400 070c      	bccw 91c <find_ex_command+0x91c>
 212:	41e8 ffbf      	lea %a0@(-65),%a0
 216:	7219           	moveq #25,%d1
 218:	b288           	cmpl %a0,%d1
 21a:	6500 080c      	bcsw a28 <find_ex_command+0xa28>
 21e:	2b7c 0000 0253 	movel #595,%a5@(20)
 224:	0014 
 226:	283c 0000 0253 	movel #595,%d4
 22c:	2004           	movel %d4,%d0
 22e:	d084           	addl %d4,%d0
 230:	d080           	addl %d0,%d0
 232:	d084           	addl %d4,%d0
 234:	d080           	addl %d0,%d0
 236:	d080           	addl %d0,%d0
 238:	2040           	moveal %d0,%a0
 23a:	d1fc 0000 0000 	addal #0,%a0
 240:	2d48 ffec      	movel %a0,%fp@(-20)
 244:	2c3c 0000 0000 	movel #0,%d6
 24a:	226e ffec      	moveal %fp@(-20),%a1
 24e:	2a11           	movel %a1@,%d5
 250:	2f0c           	movel %a4,%sp@-
 252:	2f0b           	movel %a3,%sp@-
 254:	2f05           	movel %d5,%sp@-
 256:	2046           	moveal %d6,%a0
 258:	4e90           	jsr %a0@
 25a:	4fef 000c      	lea %sp@(12),%sp
 25e:	4a80           	tstl %d0
 260:	6700 0472      	beqw 6d4 <find_ex_command+0x6d4>
 264:	5284           	addql #1,%d4
 266:	2b44 0014      	movel %d4,%a5@(20)
 26a:	7014           	moveq #20,%d0
 26c:	d1ae ffec      	addl %d0,%fp@(-20)
 270:	0c84 0000 0258 	cmpil #600,%d4
 276:	66d2           	bnes 24a <find_ex_command+0x24a>
 278:	4878 0005      	pea 5 <find_ex_command+0x5>
 27c:	2f0b           	movel %a3,%sp@-
 27e:	4879 0000 0000 	pea 0 <find_ex_command>
 284:	2046           	moveal %d6,%a0
 286:	4e90           	jsr %a0@
 288:	508f           	addql #8,%sp
 28a:	2e80           	movel %d0,%sp@
 28c:	4879 0000 0000 	pea 0 <find_ex_command>
 292:	4878 0097      	pea 97 <find_ex_command+0x97>
 296:	2f0b           	movel %a3,%sp@-
 298:	2f0c           	movel %a4,%sp@-
 29a:	4878 0258      	pea 258 <find_ex_command+0x258>
 29e:	4879 0000 0000 	pea 0 <find_ex_command>
 2a4:	2079 0000 0000 	moveal 0 <find_ex_command>,%a0
 2aa:	2f28 000c      	movel %a0@(12),%sp@-
 2ae:	47f9 0000 0000 	lea 0 <find_ex_command>,%a3
 2b4:	4e93           	jsr %a3@
 2b6:	4fef 0020      	lea %sp@(32),%sp
 2ba:	7800           	moveq #0,%d4
 2bc:	206d 0008      	moveal %a5@(8),%a0
 2c0:	1030 4800      	moveb %a0@(0,%d4:l),%d0
 2c4:	2079 0000 0000 	moveal 0 <find_ex_command>,%a0
 2ca:	2228 000c      	movel %a0@(12),%d1
 2ce:	4a00           	tstb %d0
 2d0:	6724           	beqs 2f6 <find_ex_command+0x2f6>
 2d2:	0280 0000 00ff 	andil #255,%d0
 2d8:	2f00           	movel %d0,%sp@-
 2da:	4879 0000 0000 	pea 0 <find_ex_command>
 2e0:	2f01           	movel %d1,%sp@-
 2e2:	4e93           	jsr %a3@
 2e4:	5284           	addql #1,%d4
 2e6:	4fef 000c      	lea %sp@(12),%sp
 2ea:	7014           	moveq #20,%d0
 2ec:	b084           	cmpl %d4,%d0
 2ee:	66cc           	bnes 2bc <find_ex_command+0x2bc>
 2f0:	2079 0000 0000 	moveal 0 <find_ex_command>,%a0
 2f6:	2f28 000c      	movel %a0@(12),%sp@-
 2fa:	4878 000a      	pea a <find_ex_command+0xa>
 2fe:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 304:	508f           	addql #8,%sp
 306:	4a83           	tstl %d3
 308:	6700 088a      	beqw b94 <find_ex_command+0xb94>
 30c:	282d 0014      	movel %a5@(20),%d4
 310:	0c84 0000 0258 	cmpil #600,%d4
 316:	6600 06d8      	bnew 9f0 <find_ex_command+0x9f0>
 31a:	266e fff4      	moveal %fp@(-12),%a3
 31e:	206d 0008      	moveal %a5@(8),%a0
 322:	1010           	moveb %a0@,%d0
 324:	0600 ffbf      	addib #-65,%d0
 328:	0c00 0019      	cmpib #25,%d0
 32c:	6200 03e0      	bhiw 70e <find_ex_command+0x70e>
 330:	224b           	moveal %a3,%a1
 332:	101b           	moveb %a3@+,%d0
 334:	1200           	moveb %d0,%d1
 336:	0201 ffdf      	andib #-33,%d1
 33a:	0601 ffbf      	addib #-65,%d1
 33e:	0c01 0019      	cmpib #25,%d1
 342:	6314           	blss 358 <find_ex_command+0x358>
 344:	0280 0000 00ff 	andil #255,%d0
 34a:	307c ffd0      	moveaw #-48,%a0
 34e:	d1c0           	addal %d0,%a0
 350:	7209           	moveq #9,%d1
 352:	b288           	cmpl %a0,%d1
 354:	6500 06b2      	bcsw a08 <find_ex_command+0xa08>
 358:	2d4b fff4      	movel %a3,%fp@(-12)
 35c:	60d2           	bras 330 <find_ex_command+0x330>
 35e:	122b 0001      	moveb %a3@(1),%d1
 362:	0c01 006c      	cmpib #108,%d1
 366:	6700 0214      	beqw 57c <find_ex_command+0x57c>
 36a:	0c01 0067      	cmpib #103,%d1
 36e:	6700 020c      	beqw 57c <find_ex_command+0x57c>
 372:	528b           	addql #1,%a3
 374:	0280 0000 00ff 	andil #255,%d0
 37a:	2f00           	movel %d0,%sp@-
 37c:	4879 0000 0000 	pea 0 <find_ex_command>
 382:	283c 0000 0000 	movel #0,%d4
 388:	2244           	moveal %d4,%a1
 38a:	4e91           	jsr %a1@
 38c:	508f           	addql #8,%sp
 38e:	4a80           	tstl %d0
 390:	6600 fce4      	bnew 76 <find_ex_command+0x76>
 394:	2f0b           	movel %a3,%sp@-
 396:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 39c:	2040           	moveal %d0,%a0
 39e:	2d40 fff4      	movel %d0,%fp@(-12)
 3a2:	266d 0008      	moveal %a5@(8),%a3
 3a6:	588f           	addql #4,%sp
 3a8:	b7c0           	cmpal %d0,%a3
 3aa:	6400 0620      	bccw 9cc <find_ex_command+0x9cc>
 3ae:	4a10           	tstb %a0@
 3b0:	6600 fcc8      	bnew 7a <find_ex_command+0x7a>
 3b4:	2f0b           	movel %a3,%sp@-
 3b6:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 3bc:	588f           	addql #4,%sp
 3be:	b7c0           	cmpal %d0,%a3
 3c0:	6500 0696      	bcsw a58 <find_ex_command+0xa58>
 3c4:	206e fff4      	moveal %fp@(-12),%a0
 3c8:	7000           	moveq #0,%d0
 3ca:	1010           	moveb %a0@,%d0
 3cc:	2f00           	movel %d0,%sp@-
 3ce:	4879 0000 0000 	pea 0 <find_ex_command>
 3d4:	2044           	moveal %d4,%a0
 3d6:	4e90           	jsr %a0@
 3d8:	508f           	addql #8,%sp
 3da:	206e fff4      	moveal %fp@(-12),%a0
 3de:	4a80           	tstl %d0
 3e0:	670a           	beqs 3ec <find_ex_command+0x3ec>
 3e2:	0c28 003a 0001 	cmpib #58,%a0@(1)
 3e8:	6700 0390      	beqw 77a <find_ex_command+0x77a>
 3ec:	266d 0008      	moveal %a5@(8),%a3
 3f0:	b1cb           	cmpal %a3,%a0
 3f2:	6200 085c      	bhiw c50 <find_ex_command+0xc50>
 3f6:	6700 0884      	beqw c7c <find_ex_command+0xc7c>
 3fa:	2239 0000 0000 	movel 0 <find_ex_command>,%d1
 400:	2d4b fff4      	movel %a3,%fp@(-12)
 404:	41f9 0000 0000 	lea 0 <find_ex_command>,%a0
 40a:	2010           	movel %a0@,%d0
 40c:	0c81 000f 423f 	cmpil #999999,%d1
 412:	6600 fd86      	bnew 19a <find_ex_command+0x19a>
 416:	6000 fd8a      	braw 1a2 <find_ex_command+0x1a2>
 41a:	486d 0014      	pea %a5@(20)
 41e:	2f0b           	movel %a3,%sp@-
 420:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 426:	508f           	addql #8,%sp
 428:	4a80           	tstl %d0
 42a:	6700 fd7c      	beqw 1a8 <find_ex_command+0x1a8>
 42e:	528b           	addql #1,%a3
 430:	2d4b fff4      	movel %a3,%fp@(-12)
 434:	4aae 000c      	tstl %fp@(12)
 438:	6708           	beqs 442 <find_ex_command+0x442>
 43a:	7001           	moveq #1,%d0
 43c:	206e 000c      	moveal %fp@(12),%a0
 440:	2080           	movel %d0,%a0@
 442:	202d 0014      	movel %a5@(20),%d0
 446:	0c80 0000 00ad 	cmpil #173,%d0
 44c:	6700 0384      	beqw 7d2 <find_ex_command+0x7d2>
 450:	0c80 0000 00c8 	cmpil #200,%d0
 456:	6600 0a04      	bnew e5c <find_ex_command+0xe5c>
 45a:	220b           	movel %a3,%d1
 45c:	92ad 0008      	subl %a5@(8),%d1
 460:	5581           	subql #2,%d1
 462:	6700 02b8      	beqw 71c <find_ex_command+0x71c>
 466:	4a83           	tstl %d3
 468:	6700 fcf0      	beqw 15a <find_ex_command+0x15a>
 46c:	1213           	moveb %a3@,%d1
 46e:	0c01 000a      	cmpib #10,%d1
 472:	6200 0230      	bhiw 6a4 <find_ex_command+0x6a4>
 476:	0c01 0008      	cmpib #8,%d1
 47a:	6200 fcde      	bhiw 15a <find_ex_command+0x15a>
 47e:	4a01           	tstb %d1
 480:	6700 0238      	beqw 6ba <find_ex_command+0x6ba>
 484:	4a80           	tstl %d0
 486:	6d00 0940      	bltw dc8 <find_ex_command+0xdc8>
 48a:	2040           	moveal %d0,%a0
 48c:	d1c0           	addal %d0,%a0
 48e:	d1c8           	addal %a0,%a0
 490:	d1c0           	addal %d0,%a0
 492:	d1c8           	addal %a0,%a0
 494:	d1c8           	addal %a0,%a0
 496:	d1fc 0000 0000 	addal #0,%a0
 49c:	0810 0001      	btst #1,%a0@
 4a0:	6600 0218      	bnew 6ba <find_ex_command+0x6ba>
 4a4:	0c01 005f      	cmpib #95,%d1
 4a8:	6600 091e      	bnew dc8 <find_ex_command+0xdc8>
 4ac:	2b7c 0000 0258 	movel #600,%a5@(20)
 4b2:	0014 
 4b4:	266e fff4      	moveal %fp@(-12),%a3
 4b8:	226d 0008      	moveal %a5@(8),%a1
 4bc:	1011           	moveb %a1@,%d0
 4be:	1200           	moveb %d0,%d1
 4c0:	0601 ff9f      	addib #-97,%d1
 4c4:	0c01 0019      	cmpib #25,%d1
 4c8:	6200 fc90      	bhiw 15a <find_ex_command+0x15a>
 4cc:	0280 0000 00ff 	andil #255,%d0
 4d2:	307c ff9f      	moveaw #-97,%a0
 4d6:	d1c0           	addal %d0,%a0
 4d8:	7400           	moveq #0,%d2
 4da:	1429 0001      	moveb %a1@(1),%d2
 4de:	2208           	movel %a0,%d1
 4e0:	d288           	addl %a0,%d1
 4e2:	2001           	movel %d1,%d0
 4e4:	d088           	addl %a0,%d0
 4e6:	d080           	addl %d0,%d0
 4e8:	d080           	addl %d0,%d0
 4ea:	d1c0           	addal %d0,%a0
 4ec:	d1c8           	addal %a0,%a0
 4ee:	d1fc 0000 0000 	addal #0,%a0
 4f4:	7000           	moveq #0,%d0
 4f6:	1030 289f      	moveb %a0@(ffffffffffffff9f,%d2:l),%d0
 4fa:	2f00           	movel %d0,%sp@-
 4fc:	41f9 0000 0000 	lea 0 <find_ex_command>,%a0
 502:	3030 1800      	movew %a0@(0,%d1:l),%d0
 506:	2f00           	movel %d0,%sp@-
 508:	2f2e 0010      	movel %fp@(16),%sp@-
 50c:	2f03           	movel %d3,%sp@-
 50e:	2f0c           	movel %a4,%sp@-
 510:	200b           	movel %a3,%d0
 512:	9089           	subl %a1,%d0
 514:	2f00           	movel %d0,%sp@-
 516:	2f0b           	movel %a3,%sp@-
 518:	2f09           	movel %a1,%sp@-
 51a:	4879 0000 0000 	pea 0 <find_ex_command>
 520:	2079 0000 0000 	moveal 0 <find_ex_command>,%a0
 526:	2f28 000c      	movel %a0@(12),%sp@-
 52a:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 530:	266e fff4      	moveal %fp@(-12),%a3
 534:	4fef 0028      	lea %sp@(40),%sp
 538:	200b           	movel %a3,%d0
 53a:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 540:	4e5e           	unlk %fp
 542:	4e75           	rts
 544:	0c2b 0079 0001 	cmpib #121,%a3@(1)
 54a:	6600 fc94      	bnew 1e0 <find_ex_command+0x1e0>
 54e:	0601 ffbf      	addib #-65,%d1
 552:	0c01 0019      	cmpib #25,%d1
 556:	6314           	blss 56c <find_ex_command+0x56c>
 558:	0280 0000 00ff 	andil #255,%d0
 55e:	307c ffd0      	moveaw #-48,%a0
 562:	d1c0           	addal %d0,%a0
 564:	7009           	moveq #9,%d0
 566:	b088           	cmpl %a0,%d0
 568:	6500 fc7e      	bcsw 1e8 <find_ex_command+0x1e8>
 56c:	528c           	addql #1,%a4
 56e:	2d4c fff4      	movel %a4,%fp@(-12)
 572:	1014           	moveb %a4@,%d0
 574:	1200           	moveb %d0,%d1
 576:	0201 ffdf      	andib #-33,%d1
 57a:	60d2           	bras 54e <find_ex_command+0x54e>
 57c:	0c2b 003a 0002 	cmpib #58,%a3@(2)
 582:	6600 fdee      	bnew 372 <find_ex_command+0x372>
 586:	568b           	addql #3,%a3
 588:	6000 facc      	braw 56 <find_ex_command+0x56>
 58c:	0c29 003e 0001 	cmpib #62,%a1@(1)
 592:	6600 fb40      	bnew d4 <find_ex_command+0xd4>
 596:	0c13 007b      	cmpib #123,%a3@
 59a:	6700 018c      	beqw 728 <find_ex_command+0x728>
 59e:	2b7c 0000 00a2 	movel #162,%a5@(20)
 5a4:	0014 
 5a6:	200b           	movel %a3,%d0
 5a8:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 5ae:	4e5e           	unlk %fp
 5b0:	4e75           	rts
 5b2:	42a7           	clrl %sp@-
 5b4:	7000           	moveq #0,%d0
 5b6:	102b 0001      	moveb %a3@(1),%d0
 5ba:	2f00           	movel %d0,%sp@-
 5bc:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 5c2:	508f           	addql #8,%sp
 5c4:	266d 0008      	moveal %a5@(8),%a3
 5c8:	4a80           	tstl %d0
 5ca:	6700 0502      	beqw ace <find_ex_command+0xace>
 5ce:	1213           	moveb %a3@,%d1
 5d0:	0c01 0026      	cmpib #38,%d1
 5d4:	6700 0268      	beqw 83e <find_ex_command+0x83e>
 5d8:	200b           	movel %a3,%d0
 5da:	5480           	addql #2,%d0
 5dc:	0c01 0024      	cmpib #36,%d1
 5e0:	6700 01bc      	beqw 79e <find_ex_command+0x79e>
 5e4:	2d40 fff4      	movel %d0,%fp@(-12)
 5e8:	2f00           	movel %d0,%sp@-
 5ea:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 5f0:	2040           	moveal %d0,%a0
 5f2:	7000           	moveq #0,%d0
 5f4:	1010           	moveb %a0@,%d0
 5f6:	2f00           	movel %d0,%sp@-
 5f8:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 5fe:	508f           	addql #8,%sp
 600:	4a80           	tstl %d0
 602:	6700 fa90      	beqw 94 <find_ex_command+0x94>
 606:	2b7c 0000 00a2 	movel #162,%a5@(20)
 60c:	0014 
 60e:	266d 0008      	moveal %a5@(8),%a3
 612:	200b           	movel %a3,%d0
 614:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 61a:	4e5e           	unlk %fp
 61c:	4e75           	rts
 61e:	486e fff4      	pea %fp@(-12)
 622:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 628:	588f           	addql #4,%sp
 62a:	4a80           	tstl %d0
 62c:	6700 05b2      	beqw be0 <find_ex_command+0xbe0>
 630:	206e fff4      	moveal %fp@(-12),%a0
 634:	6000 fa6e      	braw a4 <find_ex_command+0xa4>
 638:	4878 0004      	pea 4 <find_ex_command+0x4>
 63c:	2f0b           	movel %a3,%sp@-
 63e:	4879 0000 0000 	pea 0 <find_ex_command>
 644:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 64a:	4fef 000c      	lea %sp@(12),%sp
 64e:	4a80           	tstl %d0
 650:	6600 fb96      	bnew 1e8 <find_ex_command+0x1e8>
 654:	220c           	movel %a4,%d1
 656:	5281           	addql #1,%d1
 658:	2d41 fff4      	movel %d1,%fp@(-12)
 65c:	102c 0001      	moveb %a4@(1),%d0
 660:	0200 ffdf      	andib #-33,%d0
 664:	0600 ffbf      	addib #-65,%d0
 668:	2841           	moveal %d1,%a4
 66a:	0c00 0019      	cmpib #25,%d0
 66e:	6200 fb78      	bhiw 1e8 <find_ex_command+0x1e8>
 672:	528c           	addql #1,%a4
 674:	2d4c fff4      	movel %a4,%fp@(-12)
 678:	1014           	moveb %a4@,%d0
 67a:	0200 ffdf      	andib #-33,%d0
 67e:	0600 ffbf      	addib #-65,%d0
 682:	0c00 0019      	cmpib #25,%d0
 686:	6200 fb60      	bhiw 1e8 <find_ex_command+0x1e8>
 68a:	528c           	addql #1,%a4
 68c:	2d4c fff4      	movel %a4,%fp@(-12)
 690:	1014           	moveb %a4@,%d0
 692:	0200 ffdf      	andib #-33,%d0
 696:	0600 ffbf      	addib #-65,%d0
 69a:	0c00 0019      	cmpib #25,%d0
 69e:	63d2           	blss 672 <find_ex_command+0x672>
 6a0:	6000 fb46      	braw 1e8 <find_ex_command+0x1e8>
 6a4:	0c01 0020      	cmpib #32,%d1
 6a8:	6700 fab0      	beqw 15a <find_ex_command+0x15a>
 6ac:	0c01 0021      	cmpib #33,%d1
 6b0:	6708           	beqs 6ba <find_ex_command+0x6ba>
 6b2:	0c01 007c      	cmpib #124,%d1
 6b6:	6600 0780      	bnew e38 <find_ex_command+0xe38>
 6ba:	266e fff4      	moveal %fp@(-12),%a3
 6be:	0c80 0000 0258 	cmpil #600,%d0
 6c4:	6700 fdf2      	beqw 4b8 <find_ex_command+0x4b8>
 6c8:	200b           	movel %a3,%d0
 6ca:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 6d0:	4e5e           	unlk %fp
 6d2:	4e75           	rts
 6d4:	4aae 000c      	tstl %fp@(12)
 6d8:	6708           	beqs 6e2 <find_ex_command+0x6e2>
 6da:	4a34 5800      	tstb %a4@(0,%d5:l)
 6de:	6700 0478      	beqw b58 <find_ex_command+0xb58>
 6e2:	282d 0014      	movel %a5@(20),%d4
 6e6:	0c84 0000 0258 	cmpil #600,%d4
 6ec:	6700 fb8a      	beqw 278 <find_ex_command+0x278>
 6f0:	4a83           	tstl %d3
 6f2:	6600 02fc      	bnew 9f0 <find_ex_command+0x9f0>
 6f6:	0c84 0000 024b 	cmpil #587,%d4
 6fc:	6700 04a2      	beqw ba0 <find_ex_command+0xba0>
 700:	266e fff4      	moveal %fp@(-12),%a3
 704:	0c84 0000 0254 	cmpil #596,%d4
 70a:	6700 fc12      	beqw 31e <find_ex_command+0x31e>
 70e:	b6fc 0000      	cmpaw #0,%a3
 712:	6708           	beqs 71c <find_ex_command+0x71c>
 714:	b7ed 0008      	cmpal %a5@(8),%a3
 718:	6600 fd28      	bnew 442 <find_ex_command+0x442>
 71c:	2b7c 0000 0258 	movel #600,%a5@(20)
 722:	0014 
 724:	6000 fd92      	braw 4b8 <find_ex_command+0x4b8>
 728:	486b 0001      	pea %a3@(1)
 72c:	2045           	moveal %d5,%a0
 72e:	4e90           	jsr %a0@
 730:	2240           	moveal %d0,%a1
 732:	7000           	moveq #0,%d0
 734:	1011           	moveb %a1@,%d0
 736:	2f00           	movel %d0,%sp@-
 738:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 73e:	508f           	addql #8,%sp
 740:	4a80           	tstl %d0
 742:	6736           	beqs 77a <find_ex_command+0x77a>
 744:	2b7c 0000 0250 	movel #592,%a5@(20)
 74a:	0014 
 74c:	266d 0008      	moveal %a5@(8),%a3
 750:	528b           	addql #1,%a3
 752:	200b           	movel %a3,%d0
 754:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 75a:	4e5e           	unlk %fp
 75c:	4e75           	rts
 75e:	2f0b           	movel %a3,%sp@-
 760:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 766:	2d40 fff4      	movel %d0,%fp@(-12)
 76a:	588f           	addql #4,%sp
 76c:	b0ad 0008      	cmpl %a5@(8),%d0
 770:	6700 0540      	beqw cb2 <find_ex_command+0xcb2>
 774:	4a80           	tstl %d0
 776:	6600 0544      	bnew cbc <find_ex_command+0xcbc>
 77a:	266d 0008      	moveal %a5@(8),%a3
 77e:	2b7c 0000 00a2 	movel #162,%a5@(20)
 784:	0014 
 786:	6000 fe1e      	braw 5a6 <find_ex_command+0x5a6>
 78a:	102b 0001      	moveb %a3@(1),%d0
 78e:	0c00 0027      	cmpib #39,%d0
 792:	6700 f900      	beqw 94 <find_ex_command+0x94>
 796:	0c00 0022      	cmpib #34,%d0
 79a:	6700 f8f8      	beqw 94 <find_ex_command+0x94>
 79e:	42a7           	clrl %sp@-
 7a0:	486b 0001      	pea %a3@(1)
 7a4:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 7aa:	508f           	addql #8,%sp
 7ac:	2d40 fff4      	movel %d0,%fp@(-12)
 7b0:	2f00           	movel %d0,%sp@-
 7b2:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 7b8:	2040           	moveal %d0,%a0
 7ba:	7000           	moveq #0,%d0
 7bc:	1010           	moveb %a0@,%d0
 7be:	2f00           	movel %d0,%sp@-
 7c0:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 7c6:	508f           	addql #8,%sp
 7c8:	4a80           	tstl %d0
 7ca:	6700 f8c8      	beqw 94 <find_ex_command+0x94>
 7ce:	6000 fe36      	braw 606 <find_ex_command+0x606>
 7d2:	220b           	movel %a3,%d1
 7d4:	92ad 0008      	subl %a5@(8),%d1
 7d8:	5981           	subql #4,%d1
 7da:	6600 fc8a      	bnew 466 <find_ex_command+0x466>
 7de:	4a83           	tstl %d3
 7e0:	6600 06a8      	bnew e8a <find_ex_command+0xe8a>
 7e4:	2b7c 0000 00ae 	movel #174,%a5@(20)
 7ea:	0014 
 7ec:	200b           	movel %a3,%d0
 7ee:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 7f4:	4e5e           	unlk %fp
 7f6:	4e75           	rts
 7f8:	0c2b 005b 0002 	cmpib #91,%a3@(2)
 7fe:	6600 f8f4      	bnew f4 <find_ex_command+0xf4>
 802:	2d4b fffc      	movel %a3,%fp@(-4)
 806:	2b7c 0000 00a2 	movel #162,%a5@(20)
 80c:	0014 
 80e:	52b9 0000 0000 	addql #1,0 <find_ex_command>
 814:	42a7           	clrl %sp@-
 816:	486e fffc      	pea %fp@(-4)
 81a:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 820:	508f           	addql #8,%sp
 822:	5380           	subql #1,%d0
 824:	6700 03d2      	beqw bf8 <find_ex_command+0xbf8>
 828:	53b9 0000 0000 	subql #1,0 <find_ex_command>
 82e:	266d 0008      	moveal %a5@(8),%a3
 832:	200b           	movel %a3,%d0
 834:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 83a:	4e5e           	unlk %fp
 83c:	4e75           	rts
 83e:	41eb 0001      	lea %a3@(1),%a0
 842:	2d48 fff4      	movel %a0,%fp@(-12)
 846:	7000           	moveq #0,%d0
 848:	1010           	moveb %a0@,%d0
 84a:	726c           	moveq #108,%d1
 84c:	b280           	cmpl %d0,%d1
 84e:	6642           	bnes 892 <find_ex_command+0x892>
 850:	0c28 003a 0001 	cmpib #58,%a0@(1)
 856:	663a           	bnes 892 <find_ex_command+0x892>
 858:	41eb 0003      	lea %a3@(3),%a0
 85c:	2d48 fff4      	movel %a0,%fp@(-12)
 860:	42a7           	clrl %sp@-
 862:	2f08           	movel %a0,%sp@-
 864:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 86a:	508f           	addql #8,%sp
 86c:	2d40 fff4      	movel %d0,%fp@(-12)
 870:	2f00           	movel %d0,%sp@-
 872:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 878:	2040           	moveal %d0,%a0
 87a:	7000           	moveq #0,%d0
 87c:	1010           	moveb %a0@,%d0
 87e:	2f00           	movel %d0,%sp@-
 880:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 886:	508f           	addql #8,%sp
 888:	4a80           	tstl %d0
 88a:	6700 f808      	beqw 94 <find_ex_command+0x94>
 88e:	6000 fd76      	braw 606 <find_ex_command+0x606>
 892:	7467           	moveq #103,%d2
 894:	b480           	cmpl %d0,%d2
 896:	66c8           	bnes 860 <find_ex_command+0x860>
 898:	0c28 003a 0001 	cmpib #58,%a0@(1)
 89e:	66c0           	bnes 860 <find_ex_command+0x860>
 8a0:	41eb 0003      	lea %a3@(3),%a0
 8a4:	2d48 fff4      	movel %a0,%fp@(-12)
 8a8:	60b6           	bras 860 <find_ex_command+0x860>
 8aa:	2d4b fff4      	movel %a3,%fp@(-12)
 8ae:	0800 000e      	btst #14,%d0
 8b2:	6700 fb66      	beqw 41a <find_ex_command+0x41a>
 8b6:	6000 f8ea      	braw 1a2 <find_ex_command+0x1a2>
 8ba:	0c01 007b      	cmpib #123,%d1
 8be:	6700 fe68      	beqw 728 <find_ex_command+0x728>
 8c2:	0c01 0027      	cmpib #39,%d1
 8c6:	6700 fcd6      	beqw 59e <find_ex_command+0x59e>
 8ca:	0c01 0022      	cmpib #34,%d1
 8ce:	6700 fcce      	beqw 59e <find_ex_command+0x59e>
 8d2:	1028 0001      	moveb %a0@(1),%d0
 8d6:	0c01 0024      	cmpib #36,%d1
 8da:	6700 05fe      	beqw eda <find_ex_command+0xeda>
 8de:	0c01 0030      	cmpib #48,%d1
 8e2:	6700 04ae      	beqw d92 <find_ex_command+0xd92>
 8e6:	0c00 003a      	cmpib #58,%d0
 8ea:	6600 f7f8      	bnew e4 <find_ex_command+0xe4>
 8ee:	2b7c 0000 00a2 	movel #162,%a5@(20)
 8f4:	0014 
 8f6:	6000 fcae      	braw 5a6 <find_ex_command+0x5a6>
 8fa:	5280           	addql #1,%d0
 8fc:	b08c           	cmpl %a4,%d0
 8fe:	6700 0284      	beqw b84 <find_ex_command+0xb84>
 902:	1433 0800      	moveb %a3@(0,%d0:l),%d2
 906:	0c02 006c      	cmpib #108,%d2
 90a:	67ee           	beqs 8fa <find_ex_command+0x8fa>
 90c:	0c02 0070      	cmpib #112,%d2
 910:	67e8           	beqs 8fa <find_ex_command+0x8fa>
 912:	307c 0064      	moveaw #100,%a0
 916:	b08c           	cmpl %a4,%d0
 918:	6700 026a      	beqw b84 <find_ex_command+0xb84>
 91c:	41e8 ff9f      	lea %a0@(-97),%a0
 920:	2008           	movel %a0,%d0
 922:	d088           	addl %a0,%d0
 924:	43f9 0000 0000 	lea 0 <find_ex_command>,%a1
 92a:	7800           	moveq #0,%d4
 92c:	3831 0800      	movew %a1@(0,%d0:l),%d4
 930:	7201           	moveq #1,%d1
 932:	b28c           	cmpl %a4,%d1
 934:	6732           	beqs 968 <find_ex_command+0x968>
 936:	7400           	moveq #0,%d2
 938:	142b 0001      	moveb %a3@(1),%d2
 93c:	2242           	moveal %d2,%a1
 93e:	2b44 0014      	movel %d4,%a5@(20)
 942:	45e9 ff9f      	lea %a1@(-97),%a2
 946:	7019           	moveq #25,%d0
 948:	b08a           	cmpl %a2,%d0
 94a:	6520           	bcss 96c <find_ex_command+0x96c>
 94c:	2008           	movel %a0,%d0
 94e:	d088           	addl %a0,%d0
 950:	d088           	addl %a0,%d0
 952:	d080           	addl %d0,%d0
 954:	d080           	addl %d0,%d0
 956:	d1c0           	addal %d0,%a0
 958:	d1c8           	addal %a0,%a0
 95a:	d1fc 0000 0000 	addal #0,%a0
 960:	7000           	moveq #0,%d0
 962:	1031 889f      	moveb %a1@(ffffffffffffff9f,%a0:l),%d0
 966:	d880           	addl %d0,%d4
 968:	2b44 0014      	movel %d4,%a5@(20)
 96c:	0c84 0000 0257 	cmpil #599,%d4
 972:	6f00 f8b8      	blew 22c <find_ex_command+0x22c>
 976:	2c3c 0000 0000 	movel #0,%d6
 97c:	0c84 0000 0258 	cmpil #600,%d4
 982:	6700 f8f4      	beqw 278 <find_ex_command+0x278>
 986:	4a83           	tstl %d3
 988:	6700 fd76      	beqw 700 <find_ex_command+0x700>
 98c:	0c84 0000 0254 	cmpil #596,%d4
 992:	6764           	beqs 9f8 <find_ex_command+0x9f8>
 994:	2004           	movel %d4,%d0
 996:	d084           	addl %d4,%d0
 998:	d080           	addl %d0,%d0
 99a:	d880           	addl %d0,%d4
 99c:	d884           	addl %d4,%d4
 99e:	d884           	addl %d4,%d4
 9a0:	2044           	moveal %d4,%a0
 9a2:	d1fc 0000 0000 	addal #0,%a0
 9a8:	0828 0004 000c 	btst #4,%a0@(12)
 9ae:	6708           	beqs 9b8 <find_ex_command+0x9b8>
 9b0:	b9e8 0004      	cmpal %a0@(4),%a4
 9b4:	6d00 05de      	bltw f94 <find_ex_command+0xf94>
 9b8:	0cad 0000 024b 	cmpil #587,%a5@(20)
 9be:	0014 
 9c0:	6700 01de      	beqw ba0 <find_ex_command+0xba0>
 9c4:	266e fff4      	moveal %fp@(-12),%a3
 9c8:	6000 fd44      	braw 70e <find_ex_command+0x70e>
 9cc:	0c10 0030      	cmpib #48,%a0@
 9d0:	6600 f9e2      	bnew 3b4 <find_ex_command+0x3b4>
 9d4:	0c28 007a 0001 	cmpib #122,%a0@(1)
 9da:	6700 f69e      	beqw 7a <find_ex_command+0x7a>
 9de:	2f0b           	movel %a3,%sp@-
 9e0:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 9e6:	588f           	addql #4,%sp
 9e8:	b7c0           	cmpal %d0,%a3
 9ea:	6400 f9d8      	bccw 3c4 <find_ex_command+0x3c4>
 9ee:	6068           	bras a58 <find_ex_command+0xa58>
 9f0:	0c84 0000 0133 	cmpil #307,%d4
 9f6:	6694           	bnes 98c <find_ex_command+0x98c>
 9f8:	2b7c 0000 0258 	movel #600,%a5@(20)
 9fe:	0014 
 a00:	266e fff4      	moveal %fp@(-12),%a3
 a04:	6000 f918      	braw 31e <find_ex_command+0x31e>
 a08:	42a7           	clrl %sp@-
 a0a:	42a7           	clrl %sp@-
 a0c:	2f2e 000c      	movel %fp@(12),%sp@-
 a10:	2f09           	movel %a1,%sp@-
 a12:	2f0d           	movel %a5,%sp@-
 a14:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 a1a:	2640           	moveal %d0,%a3
 a1c:	2d40 fff4      	movel %d0,%fp@(-12)
 a20:	4fef 0014      	lea %sp@(20),%sp
 a24:	6000 fce8      	braw 70e <find_ex_command+0x70e>
 a28:	2b7c 0000 0248 	movel #584,%a5@(20)
 a2e:	0014 
 a30:	283c 0000 0248 	movel #584,%d4
 a36:	2004           	movel %d4,%d0
 a38:	d084           	addl %d4,%d0
 a3a:	d080           	addl %d0,%d0
 a3c:	d084           	addl %d4,%d0
 a3e:	d080           	addl %d0,%d0
 a40:	d080           	addl %d0,%d0
 a42:	2040           	moveal %d0,%a0
 a44:	d1fc 0000 0000 	addal #0,%a0
 a4a:	2d48 ffec      	movel %a0,%fp@(-20)
 a4e:	2c3c 0000 0000 	movel #0,%d6
 a54:	6000 f7f4      	braw 24a <find_ex_command+0x24a>
 a58:	2f00           	movel %d0,%sp@-
 a5a:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 a60:	2040           	moveal %d0,%a0
 a62:	588f           	addql #4,%sp
 a64:	0c10 002d      	cmpib #45,%a0@
 a68:	6600 f95a      	bnew 3c4 <find_ex_command+0x3c4>
 a6c:	0c28 003e 0001 	cmpib #62,%a0@(1)
 a72:	6600 f950      	bnew 3c4 <find_ex_command+0x3c4>
 a76:	2b7c 0000 00a2 	movel #162,%a5@(20)
 a7c:	0014 
 a7e:	266d 0008      	moveal %a5@(8),%a3
 a82:	6000 fb8e      	braw 612 <find_ex_command+0x612>
 a86:	1228 0001      	moveb %a0@(1),%d1
 a8a:	1001           	moveb %d1,%d0
 a8c:	0200 ffdf      	andib #-33,%d0
 a90:	0600 ffbf      	addib #-65,%d0
 a94:	0c00 0019      	cmpib #25,%d0
 a98:	6300 fd68      	blsw 802 <find_ex_command+0x802>
 a9c:	0c01 005f      	cmpib #95,%d1
 aa0:	6600 f642      	bnew e4 <find_ex_command+0xe4>
 aa4:	2d4b fffc      	movel %a3,%fp@(-4)
 aa8:	2b7c 0000 00a2 	movel #162,%a5@(20)
 aae:	0014 
 ab0:	52b9 0000 0000 	addql #1,0 <find_ex_command>
 ab6:	42a7           	clrl %sp@-
 ab8:	486e fffc      	pea %fp@(-4)
 abc:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 ac2:	508f           	addql #8,%sp
 ac4:	5380           	subql #1,%d0
 ac6:	6600 fd60      	bnew 828 <find_ex_command+0x828>
 aca:	6000 012c      	braw bf8 <find_ex_command+0xbf8>
 ace:	0c2b 0040 0001 	cmpib #64,%a3@(1)
 ad4:	6600 f5be      	bnew 94 <find_ex_command+0x94>
 ad8:	6000 faf4      	braw 5ce <find_ex_command+0x5ce>
 adc:	4aad 001c      	tstl %a5@(28)
 ae0:	6600 0250      	bnew d32 <find_ex_command+0xd32>
 ae4:	2f2e 0014      	movel %fp@(20),%sp@-
 ae8:	4878 0001      	pea 1 <find_ex_command+0x1>
 aec:	2f01           	movel %d1,%sp@-
 aee:	2f0b           	movel %a3,%sp@-
 af0:	206e 0010      	moveal %fp@(16),%a0
 af4:	4e90           	jsr %a0@
 af6:	4fef 0010      	lea %sp@(16),%sp
 afa:	5380           	subql #1,%d0
 afc:	6700 02ba      	beqw db8 <find_ex_command+0xdb8>
 b00:	266d 0008      	moveal %a5@(8),%a3
 b04:	0c2b 003a 0001 	cmpib #58,%a3@(1)
 b0a:	6600 f8a8      	bnew 3b4 <find_ex_command+0x3b4>
 b0e:	206e fff4      	moveal %fp@(-12),%a0
 b12:	0c10 003a      	cmpib #58,%a0@
 b16:	6700 f63a      	beqw 152 <find_ex_command+0x152>
 b1a:	2f0b           	movel %a3,%sp@-
 b1c:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 b22:	588f           	addql #4,%sp
 b24:	b7c0           	cmpal %d0,%a3
 b26:	6400 f89c      	bccw 3c4 <find_ex_command+0x3c4>
 b2a:	6000 ff2c      	braw a58 <find_ex_command+0xa58>
 b2e:	7000           	moveq #0,%d0
 b30:	1013           	moveb %a3@,%d0
 b32:	2f00           	movel %d0,%sp@-
 b34:	4879 0000 0000 	pea 0 <find_ex_command>
 b3a:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 b40:	508f           	addql #8,%sp
 b42:	286e fff4      	moveal %fp@(-12),%a4
 b46:	4a80           	tstl %d0
 b48:	6706           	beqs b50 <find_ex_command+0xb50>
 b4a:	528c           	addql #1,%a4
 b4c:	2d4c fff4      	movel %a4,%fp@(-12)
 b50:	266d 0008      	moveal %a5@(8),%a3
 b54:	6000 f698      	braw 1ee <find_ex_command+0x1ee>
 b58:	7001           	moveq #1,%d0
 b5a:	206e 000c      	moveal %fp@(12),%a0
 b5e:	2080           	movel %d0,%a0@
 b60:	6000 fb80      	braw 6e2 <find_ex_command+0x6e2>
 b64:	b8fc 0000      	cmpaw #0,%a4
 b68:	6f00 03e0      	blew f4a <find_ex_command+0xf4a>
 b6c:	41f9 0000 0000 	lea 0 <find_ex_command>,%a0
 b72:	7200           	moveq #0,%d1
 b74:	1433 1800      	moveb %a3@(0,%d1:l),%d2
 b78:	b418           	cmpb %a0@+,%d2
 b7a:	6600 02f8      	bnew e74 <find_ex_command+0xe74>
 b7e:	5281           	addql #1,%d1
 b80:	b28c           	cmpl %a4,%d1
 b82:	66f0           	bnes b74 <find_ex_command+0xb74>
 b84:	41f3 1800      	lea %a3@(0,%d1:l),%a0
 b88:	2d48 fff4      	movel %a0,%fp@(-12)
 b8c:	1013           	moveb %a3@,%d0
 b8e:	2841           	moveal %d1,%a4
 b90:	6000 f66c      	braw 1fe <find_ex_command+0x1fe>
 b94:	282d 0014      	movel %a5@(20),%d4
 b98:	0c84 0000 024b 	cmpil #587,%d4
 b9e:	661c           	bnes bbc <find_ex_command+0xbbc>
 ba0:	4878 002a      	pea 2a <find_ex_command+0x2a>
 ba4:	2f39 0000 0000 	movel 0 <find_ex_command>,%sp@-
 baa:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 bb0:	508f           	addql #8,%sp
 bb2:	4a80           	tstl %d0
 bb4:	6700 030a      	beqw ec0 <find_ex_command+0xec0>
 bb8:	282d 0014      	movel %a5@(20),%d4
 bbc:	266e fff4      	moveal %fp@(-12),%a3
 bc0:	0c84 0000 0258 	cmpil #600,%d4
 bc6:	6600 fb3c      	bnew 704 <find_ex_command+0x704>
 bca:	206d 0008      	moveal %a5@(8),%a0
 bce:	1010           	moveb %a0@,%d0
 bd0:	0600 ffbf      	addib #-65,%d0
 bd4:	0c00 0019      	cmpib #25,%d0
 bd8:	6200 fb34      	bhiw 70e <find_ex_command+0x70e>
 bdc:	6000 f752      	braw 330 <find_ex_command+0x330>
 be0:	2b7c 0000 0258 	movel #600,%a5@(20)
 be6:	0014 
 be8:	266e fff4      	moveal %fp@(-12),%a3
 bec:	200b           	movel %a3,%d0
 bee:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 bf4:	4e5e           	unlk %fp
 bf6:	4e75           	rts
 bf8:	2f2e fffc      	movel %fp@(-4),%sp@-
 bfc:	2045           	moveal %d5,%a0
 bfe:	4e90           	jsr %a0@
 c00:	2040           	moveal %d0,%a0
 c02:	2d40 fffc      	movel %d0,%fp@(-4)
 c06:	1010           	moveb %a0@,%d0
 c08:	588f           	addql #4,%sp
 c0a:	0c00 003d      	cmpib #61,%d0
 c0e:	672a           	beqs c3a <find_ex_command+0xc3a>
 c10:	4a00           	tstb %d0
 c12:	6700 fc14      	beqw 828 <find_ex_command+0x828>
 c16:	1228 0001      	moveb %a0@(1),%d1
 c1a:	0c01 003d      	cmpib #61,%d1
 c1e:	671a           	beqs c3a <find_ex_command+0xc3a>
 c20:	0c00 002e      	cmpib #46,%d0
 c24:	6600 fc02      	bnew 828 <find_ex_command+0x828>
 c28:	0c01 002e      	cmpib #46,%d1
 c2c:	6600 fbfa      	bnew 828 <find_ex_command+0x828>
 c30:	0c28 003d 0002 	cmpib #61,%a0@(2)
 c36:	6600 fbf0      	bnew 828 <find_ex_command+0x828>
 c3a:	2b7c 0000 0219 	movel #537,%a5@(20)
 c40:	0014 
 c42:	53b9 0000 0000 	subql #1,0 <find_ex_command>
 c48:	266d 0008      	moveal %a5@(8),%a3
 c4c:	6000 fbe4      	braw 832 <find_ex_command+0x832>
 c50:	2f08           	movel %a0,%sp@-
 c52:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 c58:	2240           	moveal %d0,%a1
 c5a:	7000           	moveq #0,%d0
 c5c:	1011           	moveb %a1@,%d0
 c5e:	2f00           	movel %d0,%sp@-
 c60:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 c66:	508f           	addql #8,%sp
 c68:	4a80           	tstl %d0
 c6a:	6600 028a      	bnew ef6 <find_ex_command+0xef6>
 c6e:	266d 0008      	moveal %a5@(8),%a3
 c72:	206e fff4      	moveal %fp@(-12),%a0
 c76:	b1cb           	cmpal %a3,%a0
 c78:	6600 f780      	bnew 3fa <find_ex_command+0x3fa>
 c7c:	1013           	moveb %a3@,%d0
 c7e:	6700 f77a      	beqw 3fa <find_ex_command+0x3fa>
 c82:	b02b 0001      	cmpb %a3@(1),%d0
 c86:	6600 f772      	bnew 3fa <find_ex_command+0x3fa>
 c8a:	0c00 002b      	cmpib #43,%d0
 c8e:	6700 02e2      	beqw f72 <find_ex_command+0xf72>
 c92:	0c00 002d      	cmpib #45,%d0
 c96:	6600 f762      	bnew 3fa <find_ex_command+0x3fa>
 c9a:	203c 0000 0257 	movel #599,%d0
 ca0:	2b40 0014      	movel %d0,%a5@(20)
 ca4:	548b           	addql #2,%a3
 ca6:	200b           	movel %a3,%d0
 ca8:	4cee 3878 ffd0 	moveml %fp@(-48),%d3-%d6/%a3-%a5
 cae:	4e5e           	unlk %fp
 cb0:	4e75           	rts
 cb2:	2240           	moveal %d0,%a1
 cb4:	0c11 005b      	cmpib #91,%a1@
 cb8:	6700 014e      	beqw e08 <find_ex_command+0xe08>
 cbc:	2f00           	movel %d0,%sp@-
 cbe:	2045           	moveal %d5,%a0
 cc0:	4e90           	jsr %a0@
 cc2:	2240           	moveal %d0,%a1
 cc4:	7000           	moveq #0,%d0
 cc6:	1011           	moveb %a1@,%d0
 cc8:	2f00           	movel %d0,%sp@-
 cca:	4879 0000 0000 	pea 0 <find_ex_command>
 cd0:	2d49 fff0      	movel %a1,%fp@(-16)
 cd4:	2044           	moveal %d4,%a0
 cd6:	4e90           	jsr %a0@
 cd8:	4fef 000c      	lea %sp@(12),%sp
 cdc:	226e fff0      	moveal %fp@(-16),%a1
 ce0:	4a80           	tstl %d0
 ce2:	670a           	beqs cee <find_ex_command+0xcee>
 ce4:	0c11 002e      	cmpib #46,%a1@
 ce8:	6700 00bc      	beqw da6 <find_ex_command+0xda6>
 cec:	5289           	addql #1,%a1
 cee:	206e fff4      	moveal %fp@(-12),%a0
 cf2:	266d 0008      	moveal %a5@(8),%a3
 cf6:	b0fc 0000      	cmpaw #0,%a0
 cfa:	6700 f8a2      	beqw 59e <find_ex_command+0x59e>
 cfe:	b7c8           	cmpal %a0,%a3
 d00:	6700 f89c      	beqw 59e <find_ex_command+0x59e>
 d04:	0c11 003d      	cmpib #61,%a1@
 d08:	6600 f894      	bnew 59e <find_ex_command+0x59e>
 d0c:	b7c8           	cmpal %a0,%a3
 d0e:	6500 f442      	bcsw 152 <find_ex_command+0x152>
 d12:	2f08           	movel %a0,%sp@-
 d14:	2245           	moveal %d5,%a1
 d16:	4e91           	jsr %a1@
 d18:	486e fffc      	pea %fp@(-4)
 d1c:	2f00           	movel %d0,%sp@-
 d1e:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 d24:	2c00           	movel %d0,%d6
 d26:	4fef 000c      	lea %sp@(12),%sp
 d2a:	6e00 f3ec      	bgtw 118 <find_ex_command+0x118>
 d2e:	6000 fdd0      	braw b00 <find_ex_command+0xb00>
 d32:	2f08           	movel %a0,%sp@-
 d34:	2045           	moveal %d5,%a0
 d36:	4e90           	jsr %a0@
 d38:	588f           	addql #4,%sp
 d3a:	2240           	moveal %d0,%a1
 d3c:	0c31 0020 6800 	cmpib #32,%a1@(0,%d6:l)
 d42:	6774           	beqs db8 <find_ex_command+0xdb8>
 d44:	2f2e fff4      	movel %fp@(-12),%sp@-
 d48:	2045           	moveal %d5,%a0
 d4a:	4e90           	jsr %a0@
 d4c:	588f           	addql #4,%sp
 d4e:	2240           	moveal %d0,%a1
 d50:	0c31 0009 6800 	cmpib #9,%a1@(0,%d6:l)
 d56:	6760           	beqs db8 <find_ex_command+0xdb8>
 d58:	2f2e fff4      	movel %fp@(-12),%sp@-
 d5c:	2045           	moveal %d5,%a0
 d5e:	4e90           	jsr %a0@
 d60:	588f           	addql #4,%sp
 d62:	2240           	moveal %d0,%a1
 d64:	4a31 6800      	tstb %a1@(0,%d6:l)
 d68:	674e           	beqs db8 <find_ex_command+0xdb8>
 d6a:	266d 0008      	moveal %a5@(8),%a3
 d6e:	222e fff4      	movel %fp@(-12),%d1
 d72:	928b           	subl %a3,%d1
 d74:	2f2e 0014      	movel %fp@(20),%sp@-
 d78:	4878 0001      	pea 1 <find_ex_command+0x1>
 d7c:	2f01           	movel %d1,%sp@-
 d7e:	2f0b           	movel %a3,%sp@-
 d80:	206e 0010      	moveal %fp@(16),%a0
 d84:	4e90           	jsr %a0@
 d86:	4fef 0010      	lea %sp@(16),%sp
 d8a:	5380           	subql #1,%d0
 d8c:	6600 fd72      	bnew b00 <find_ex_command+0xb00>
 d90:	6026           	bras db8 <find_ex_command+0xdb8>
 d92:	0c00 007a      	cmpib #122,%d0
 d96:	6700 f806      	beqw 59e <find_ex_command+0x59e>
 d9a:	0c00 003a      	cmpib #58,%d0
 d9e:	6600 f344      	bnew e4 <find_ex_command+0xe4>
 da2:	6000 fb4a      	braw 8ee <find_ex_command+0x8ee>
 da6:	0c29 002e 0001 	cmpib #46,%a1@(1)
 dac:	6600 ff3e      	bnew cec <find_ex_command+0xcec>
 db0:	5289           	addql #1,%a1
 db2:	5289           	addql #1,%a1
 db4:	6000 ff38      	braw cee <find_ex_command+0xcee>
 db8:	266d 0008      	moveal %a5@(8),%a3
 dbc:	2b7c 0000 0219 	movel #537,%a5@(20)
 dc2:	0014 
 dc4:	6000 f394      	braw 15a <find_ex_command+0x15a>
 dc8:	202d 0008      	movel %a5@(8),%d0
 dcc:	97c0           	subal %d0,%a3
 dce:	2f0b           	movel %a3,%sp@-
 dd0:	2f00           	movel %d0,%sp@-
 dd2:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 dd8:	2800           	movel %d0,%d4
 dda:	2f2d 0008      	movel %a5@(8),%sp@-
 dde:	2f00           	movel %d0,%sp@-
 de0:	4879 0000 0000 	pea 0 <find_ex_command>
 de6:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 dec:	2f04           	movel %d4,%sp@-
 dee:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 df4:	4fef 0018      	lea %sp@(24),%sp
 df8:	2b7c 0000 0258 	movel #600,%a5@(20)
 dfe:	0014 
 e00:	266e fff4      	moveal %fp@(-12),%a3
 e04:	6000 f6b2      	braw 4b8 <find_ex_command+0x4b8>
 e08:	42ae fff8      	clrl %fp@(-8)
 e0c:	42ae fffc      	clrl %fp@(-4)
 e10:	4878 0001      	pea 1 <find_ex_command+0x1>
 e14:	486e fffc      	pea %fp@(-4)
 e18:	486e fff8      	pea %fp@(-8)
 e1c:	4878 0001      	pea 1 <find_ex_command+0x1>
 e20:	2f00           	movel %d0,%sp@-
 e22:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 e28:	2d40 fff4      	movel %d0,%fp@(-12)
 e2c:	4fef 0014      	lea %sp@(20),%sp
 e30:	6700 f948      	beqw 77a <find_ex_command+0x77a>
 e34:	6000 fe86      	braw cbc <find_ex_command+0xcbc>
 e38:	4a80           	tstl %d0
 e3a:	6d00 f668      	bltw 4a4 <find_ex_command+0x4a4>
 e3e:	2040           	moveal %d0,%a0
 e40:	d1c0           	addal %d0,%a0
 e42:	d1c8           	addal %a0,%a0
 e44:	d1c0           	addal %d0,%a0
 e46:	d1c8           	addal %a0,%a0
 e48:	d1c8           	addal %a0,%a0
 e4a:	d1fc 0000 0000 	addal #0,%a0
 e50:	0810 0001      	btst #1,%a0@
 e54:	6700 f64e      	beqw 4a4 <find_ex_command+0x4a4>
 e58:	6000 f860      	braw 6ba <find_ex_command+0x6ba>
 e5c:	0c80 0000 0257 	cmpil #599,%d0
 e62:	6f00 f602      	blew 466 <find_ex_command+0x466>
 e66:	0c80 0000 0258 	cmpil #600,%d0
 e6c:	6600 f85a      	bnew 6c8 <find_ex_command+0x6c8>
 e70:	6000 f646      	braw 4b8 <find_ex_command+0x4b8>
 e74:	2001           	movel %d1,%d0
 e76:	b28c           	cmpl %a4,%d1
 e78:	6d00 fa88      	bltw 902 <find_ex_command+0x902>
 e7c:	307c 0064      	moveaw #100,%a0
 e80:	b08c           	cmpl %a4,%d0
 e82:	6600 fa98      	bnew 91c <find_ex_command+0x91c>
 e86:	6000 fcfc      	braw b84 <find_ex_command+0xb84>
 e8a:	1213           	moveb %a3@,%d1
 e8c:	0c01 000a      	cmpib #10,%d1
 e90:	6200 f812      	bhiw 6a4 <find_ex_command+0x6a4>
 e94:	0c01 0008      	cmpib #8,%d1
 e98:	6200 f2c0      	bhiw 15a <find_ex_command+0x15a>
 e9c:	4a01           	tstb %d1
 e9e:	6700 f81a      	beqw 6ba <find_ex_command+0x6ba>
 ea2:	2040           	moveal %d0,%a0
 ea4:	d1c0           	addal %d0,%a0
 ea6:	d1c8           	addal %a0,%a0
 ea8:	d1c0           	addal %d0,%a0
 eaa:	d1c8           	addal %a0,%a0
 eac:	d1c8           	addal %a0,%a0
 eae:	d1fc 0000 0000 	addal #0,%a0
 eb4:	0810 0001      	btst #1,%a0@
 eb8:	6700 f5ea      	beqw 4a4 <find_ex_command+0x4a4>
 ebc:	6000 f7fc      	braw 6ba <find_ex_command+0x6ba>
 ec0:	266d 0008      	moveal %a5@(8),%a3
 ec4:	2d4b fff4      	movel %a3,%fp@(-12)
 ec8:	282d 0014      	movel %a5@(20),%d4
 ecc:	0c84 0000 0258 	cmpil #600,%d4
 ed2:	6700 fcf6      	beqw bca <find_ex_command+0xbca>
 ed6:	6000 f82c      	braw 704 <find_ex_command+0x704>
 eda:	0c00 0027      	cmpib #39,%d0
 ede:	6700 f6be      	beqw 59e <find_ex_command+0x59e>
 ee2:	0c00 0022      	cmpib #34,%d0
 ee6:	6700 f6b6      	beqw 59e <find_ex_command+0x59e>
 eea:	0c00 003a      	cmpib #58,%d0
 eee:	6600 f1f4      	bnew e4 <find_ex_command+0xe4>
 ef2:	6000 f9fa      	braw 8ee <find_ex_command+0x8ee>
 ef6:	202d 0008      	movel %a5@(8),%d0
 efa:	2f2e 0014      	movel %fp@(20),%sp@-
 efe:	4878 0001      	pea 1 <find_ex_command+0x1>
 f02:	222e fff4      	movel %fp@(-12),%d1
 f06:	9280           	subl %d0,%d1
 f08:	2f01           	movel %d1,%sp@-
 f0a:	2f00           	movel %d0,%sp@-
 f0c:	206e 0010      	moveal %fp@(16),%a0
 f10:	4e90           	jsr %a0@
 f12:	4fef 0010      	lea %sp@(16),%sp
 f16:	7201           	moveq #1,%d1
 f18:	266d 0008      	moveal %a5@(8),%a3
 f1c:	b280           	cmpl %d0,%d1
 f1e:	6700 f67e      	beqw 59e <find_ex_command+0x59e>
 f22:	1013           	moveb %a3@,%d0
 f24:	0200 ffdf      	andib #-33,%d0
 f28:	0600 ffbf      	addib #-65,%d0
 f2c:	0c00 0019      	cmpib #25,%d0
 f30:	620a           	bhis f3c <find_ex_command+0xf3c>
 f32:	0c2b 003a 0001 	cmpib #58,%a3@(1)
 f38:	6700 f664      	beqw 59e <find_ex_command+0x59e>
 f3c:	206e fff4      	moveal %fp@(-12),%a0
 f40:	b1cb           	cmpal %a3,%a0
 f42:	6600 f4b6      	bnew 3fa <find_ex_command+0x3fa>
 f46:	6000 fd34      	braw c7c <find_ex_command+0xc7c>
 f4a:	b8fc 0000      	cmpaw #0,%a4
 f4e:	6732           	beqs f82 <find_ex_command+0xf82>
 f50:	7871           	moveq #113,%d4
 f52:	307c 0003      	moveaw #3,%a0
 f56:	7400           	moveq #0,%d2
 f58:	142b 0001      	moveb %a3@(1),%d2
 f5c:	2242           	moveal %d2,%a1
 f5e:	2b44 0014      	movel %d4,%a5@(20)
 f62:	45e9 ff9f      	lea %a1@(-97),%a2
 f66:	7019           	moveq #25,%d0
 f68:	b08a           	cmpl %a2,%d0
 f6a:	6400 f9e0      	bccw 94c <find_ex_command+0x94c>
 f6e:	6000 f9fc      	braw 96c <find_ex_command+0x96c>
 f72:	203c 0000 0256 	movel #598,%d0
 f78:	2b40 0014      	movel %d0,%a5@(20)
 f7c:	548b           	addql #2,%a3
 f7e:	6000 fd26      	braw ca6 <find_ex_command+0xca6>
 f82:	7200           	moveq #0,%d1
 f84:	41f3 1800      	lea %a3@(0,%d1:l),%a0
 f88:	2d48 fff4      	movel %a0,%fp@(-12)
 f8c:	1013           	moveb %a3@,%d0
 f8e:	2841           	moveal %d1,%a4
 f90:	6000 f26c      	braw 1fe <find_ex_command+0x1fe>
 f94:	2f2d 0008      	movel %a5@(8),%sp@-
 f98:	4879 0000 0000 	pea 0 <find_ex_command>
 f9e:	4eb9 0000 0000 	jsr 0 <find_ex_command>
 fa4:	508f           	addql #8,%sp
 fa6:	2b7c 0000 0258 	movel #600,%a5@(20)
 fac:	0014 
 fae:	6000 fa50      	braw a00 <find_ex_command+0xa00>

Disassembly of section .text.cmd_exists:

00000000 <cmd_exists>:
   0:	4e56 ff80      	linkw %fp,#-128
   4:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   8:	266e 0008      	moveal %fp@(8),%a3
   c:	42ae ff80      	clrl %fp@(-128)
  10:	1813           	moveb %a3@,%d4
  12:	49f9 0000 0000 	lea 0 <cmd_exists>,%a4
  18:	244c           	moveal %a4,%a2
  1a:	7600           	moveq #0,%d3
  1c:	4a04           	tstb %d4
  1e:	6700 00be      	beqw de <cmd_exists+0xde>
  22:	2252           	moveal %a2@,%a1
  24:	1004           	moveb %d4,%d0
  26:	7200           	moveq #0,%d1
  28:	0280 0000 00ff 	andil #255,%d0
  2e:	1431 1800      	moveb %a1@(0,%d1:l),%d2
  32:	4882           	extw %d2
  34:	3042           	moveaw %d2,%a0
  36:	b1c0           	cmpal %d0,%a0
  38:	6600 00d0      	bnew 10a <cmd_exists+0x10a>
  3c:	5281           	addql #1,%d1
  3e:	2041           	moveal %d1,%a0
  40:	1033 1800      	moveb %a3@(0,%d1:l),%d0
  44:	66e2           	bnes 28 <cmd_exists+0x28>
  46:	b2aa 0004      	cmpl %a2@(4),%d1
  4a:	6c00 009e      	bgew ea <cmd_exists+0xea>
  4e:	5283           	addql #1,%d3
  50:	45ea 000c      	lea %a2@(12),%a2
  54:	701a           	moveq #26,%d0
  56:	b083           	cmpl %d3,%d0
  58:	66c2           	bnes 1c <cmd_exists+0x1c>
  5a:	0604 ffce      	addib #-50,%d4
  5e:	200b           	movel %a3,%d0
  60:	0c04 0001      	cmpib #1,%d4
  64:	6300 00bc      	blsw 122 <cmd_exists+0x122>
  68:	2d40 ff8c      	movel %d0,%fp@(-116)
  6c:	42ae ff98      	clrl %fp@(-104)
  70:	42ae ffb8      	clrl %fp@(-72)
  74:	42a7           	clrl %sp@-
  76:	42a7           	clrl %sp@-
  78:	486e ff80      	pea %fp@(-128)
  7c:	486e ff84      	pea %fp@(-124)
  80:	4eb9 0000 0000 	jsr 0 <cmd_exists>
  86:	2600           	movel %d0,%d3
  88:	4fef 0010      	lea %sp@(16),%sp
  8c:	6700 00cc      	beqw 15a <cmd_exists+0x15a>
  90:	7000           	moveq #0,%d0
  92:	1013           	moveb %a3@,%d0
  94:	2f00           	movel %d0,%sp@-
  96:	4eb9 0000 0000 	jsr 0 <cmd_exists>
  9c:	588f           	addql #4,%sp
  9e:	4a80           	tstl %d0
  a0:	670c           	beqs ae <cmd_exists+0xae>
  a2:	0cae 0000 012a 	cmpil #298,%fp@(-104)
  a8:	ff98 
  aa:	6600 00a2      	bnew 14e <cmd_exists+0x14e>
  ae:	2f03           	movel %d3,%sp@-
  b0:	4eb9 0000 0000 	jsr 0 <cmd_exists>
  b6:	588f           	addql #4,%sp
  b8:	2040           	moveal %d0,%a0
  ba:	4a10           	tstb %a0@
  bc:	6600 0090      	bnew 14e <cmd_exists+0x14e>
  c0:	0cae 0000 0258 	cmpil #600,%fp@(-104)
  c6:	ff98 
  c8:	6700 0084      	beqw 14e <cmd_exists+0x14e>
  cc:	4aae ff80      	tstl %fp@(-128)
  d0:	662c           	bnes fe <cmd_exists+0xfe>
  d2:	7001           	moveq #1,%d0
  d4:	4cee 1818 ff70 	moveml %fp@(-144),%d3-%d4/%a3-%a4
  da:	4e5e           	unlk %fp
  dc:	4e75           	rts
  de:	7200           	moveq #0,%d1
  e0:	91c8           	subal %a0,%a0
  e2:	b2aa 0004      	cmpl %a2@(4),%d1
  e6:	6d00 ff66      	bltw 4e <cmd_exists+0x4e>
  ea:	2003           	movel %d3,%d0
  ec:	d083           	addl %d3,%d0
  ee:	d083           	addl %d3,%d0
  f0:	d080           	addl %d0,%d0
  f2:	d080           	addl %d0,%d0
  f4:	2274 0800      	moveal %a4@(0,%d0:l),%a1
  f8:	4a31 8800      	tstb %a1@(0,%a0:l)
  fc:	66d4           	bnes d2 <cmd_exists+0xd2>
  fe:	7002           	moveq #2,%d0
 100:	4cee 1818 ff70 	moveml %fp@(-144),%d3-%d4/%a3-%a4
 106:	4e5e           	unlk %fp
 108:	4e75           	rts
 10a:	5283           	addql #1,%d3
 10c:	45ea 000c      	lea %a2@(12),%a2
 110:	701a           	moveq #26,%d0
 112:	b083           	cmpl %d3,%d0
 114:	6700 ff44      	beqw 5a <cmd_exists+0x5a>
 118:	2252           	moveal %a2@,%a1
 11a:	1004           	moveb %d4,%d0
 11c:	7200           	moveq #0,%d1
 11e:	6000 ff08      	braw 28 <cmd_exists+0x28>
 122:	5280           	addql #1,%d0
 124:	2d40 ff8c      	movel %d0,%fp@(-116)
 128:	42ae ff98      	clrl %fp@(-104)
 12c:	42ae ffb8      	clrl %fp@(-72)
 130:	42a7           	clrl %sp@-
 132:	42a7           	clrl %sp@-
 134:	486e ff80      	pea %fp@(-128)
 138:	486e ff84      	pea %fp@(-124)
 13c:	4eb9 0000 0000 	jsr 0 <cmd_exists>
 142:	2600           	movel %d0,%d3
 144:	4fef 0010      	lea %sp@(16),%sp
 148:	6600 ff46      	bnew 90 <cmd_exists+0x90>
 14c:	600c           	bras 15a <cmd_exists+0x15a>
 14e:	7000           	moveq #0,%d0
 150:	4cee 1818 ff70 	moveml %fp@(-144),%d3-%d4/%a3-%a4
 156:	4e5e           	unlk %fp
 158:	4e75           	rts
 15a:	7003           	moveq #3,%d0
 15c:	4cee 1818 ff70 	moveml %fp@(-144),%d3-%d4/%a3-%a4
 162:	4e5e           	unlk %fp
 164:	4e75           	rts

Disassembly of section .text.ex_command_info:

00000000 <ex_command_info>:
   0:	4fef ff84      	lea %sp@(-124),%sp
   4:	48e7 1c1c      	moveml %d3-%d5/%a3-%a5,%sp@-
   8:	266f 0098      	moveal %sp@(152),%a3
   c:	202f 009c      	movel %sp@(156),%d0
  10:	49f9 0000 0000 	lea 0 <ex_command_info>,%a4
  16:	2614           	movel %a4@,%d3
  18:	72ff           	moveq #-1,%d1
  1a:	b280           	cmpl %d0,%d1
  1c:	671a           	beqs 38 <ex_command_info+0x38>
  1e:	2403           	movel %d3,%d2
  20:	0242 3fff      	andiw #16383,%d2
  24:	223c 0000 8000 	movel #32768,%d1
  2a:	4a80           	tstl %d0
  2c:	6706           	beqs 34 <ex_command_info+0x34>
  2e:	223c 0000 4000 	movel #16384,%d1
  34:	8481           	orl %d1,%d2
  36:	2882           	movel %d2,%a4@
  38:	1a13           	moveb %a3@,%d5
  3a:	4bf9 0000 0000 	lea 0 <ex_command_info>,%a5
  40:	244d           	moveal %a5,%a2
  42:	7800           	moveq #0,%d4
  44:	4a05           	tstb %d5
  46:	6700 0098      	beqw e0 <ex_command_info+0xe0>
  4a:	2252           	moveal %a2@,%a1
  4c:	1005           	moveb %d5,%d0
  4e:	7200           	moveq #0,%d1
  50:	0280 0000 00ff 	andil #255,%d0
  56:	1431 1800      	moveb %a1@(0,%d1:l),%d2
  5a:	4882           	extw %d2
  5c:	3042           	moveaw %d2,%a0
  5e:	b1c0           	cmpal %d0,%a0
  60:	6600 00a4      	bnew 106 <ex_command_info+0x106>
  64:	5281           	addql #1,%d1
  66:	1033 1800      	moveb %a3@(0,%d1:l),%d0
  6a:	66e4           	bnes 50 <ex_command_info+0x50>
  6c:	b2aa 0004      	cmpl %a2@(4),%d1
  70:	6c76           	bges e8 <ex_command_info+0xe8>
  72:	5284           	addql #1,%d4
  74:	45ea 000c      	lea %a2@(12),%a2
  78:	701a           	moveq #26,%d0
  7a:	b084           	cmpl %d4,%d0
  7c:	66c6           	bnes 44 <ex_command_info+0x44>
  7e:	0605 ffce      	addib #-50,%d5
  82:	200b           	movel %a3,%d0
  84:	0c05 0001      	cmpib #1,%d5
  88:	6300 0094      	blsw 11e <ex_command_info+0x11e>
  8c:	2f40 0020      	movel %d0,%sp@(32)
  90:	42af 002c      	clrl %sp@(44)
  94:	42af 004c      	clrl %sp@(76)
  98:	42af 003c      	clrl %sp@(60)
  9c:	52b9 0000 0000 	addql #1,0 <ex_command_info>
  a2:	42a7           	clrl %sp@-
  a4:	42a7           	clrl %sp@-
  a6:	42a7           	clrl %sp@-
  a8:	486f 0024      	pea %sp@(36)
  ac:	4eb9 0000 0000 	jsr 0 <ex_command_info>
  b2:	2800           	movel %d0,%d4
  b4:	4fef 0010      	lea %sp@(16),%sp
  b8:	670a           	beqs c4 <ex_command_info+0xc4>
  ba:	0caf 0000 0258 	cmpil #600,%sp@(44)
  c0:	002c 
  c2:	6660           	bnes 124 <ex_command_info+0x124>
  c4:	2039 0000 0000 	movel 0 <ex_command_info>,%d0
  ca:	5380           	subql #1,%d0
  cc:	23c0 0000 0000 	movel %d0,0 <ex_command_info>
  d2:	7000           	moveq #0,%d0
  d4:	2883           	movel %d3,%a4@
  d6:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
  da:	4fef 007c      	lea %sp@(124),%sp
  de:	4e75           	rts
  e0:	7200           	moveq #0,%d1
  e2:	b2aa 0004      	cmpl %a2@(4),%d1
  e6:	6d8a           	blts 72 <ex_command_info+0x72>
  e8:	2004           	movel %d4,%d0
  ea:	d084           	addl %d4,%d0
  ec:	d084           	addl %d4,%d0
  ee:	d080           	addl %d0,%d0
  f0:	d080           	addl %d0,%d0
  f2:	2675 0800      	moveal %a5@(0,%d0:l),%a3
  f6:	1a13           	moveb %a3@,%d5
  f8:	0605 ffce      	addib #-50,%d5
  fc:	200b           	movel %a3,%d0
  fe:	0c05 0001      	cmpib #1,%d5
 102:	6288           	bhis 8c <ex_command_info+0x8c>
 104:	6018           	bras 11e <ex_command_info+0x11e>
 106:	5284           	addql #1,%d4
 108:	45ea 000c      	lea %a2@(12),%a2
 10c:	701a           	moveq #26,%d0
 10e:	b084           	cmpl %d4,%d0
 110:	6700 ff6c      	beqw 7e <ex_command_info+0x7e>
 114:	2252           	moveal %a2@,%a1
 116:	1005           	moveb %d5,%d0
 118:	7200           	moveq #0,%d1
 11a:	6000 ff34      	braw 50 <ex_command_info+0x50>
 11e:	5280           	addql #1,%d0
 120:	6000 ff6a      	braw 8c <ex_command_info+0x8c>
 124:	7000           	moveq #0,%d0
 126:	1013           	moveb %a3@,%d0
 128:	2f00           	movel %d0,%sp@-
 12a:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 130:	588f           	addql #4,%sp
 132:	4a80           	tstl %d0
 134:	670a           	beqs 140 <ex_command_info+0x140>
 136:	0caf 0000 012a 	cmpil #298,%sp@(44)
 13c:	002c 
 13e:	6684           	bnes c4 <ex_command_info+0xc4>
 140:	2f04           	movel %d4,%sp@-
 142:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 148:	588f           	addql #4,%sp
 14a:	2040           	moveal %d0,%a0
 14c:	4a10           	tstb %a0@
 14e:	6600 ff74      	bnew c4 <ex_command_info+0xc4>
 152:	4878 0001      	pea 1 <ex_command_info+0x1>
 156:	486f 001c      	pea %sp@(28)
 15a:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 160:	508f           	addql #8,%sp
 162:	4a80           	tstl %d0
 164:	6700 ff5e      	beqw c4 <ex_command_info+0xc4>
 168:	53b9 0000 0000 	subql #1,0 <ex_command_info>
 16e:	206f 002c      	moveal %sp@(44),%a0
 172:	b0fc 0000      	cmpaw #0,%a0
 176:	6d00 0130      	bltw 2a8 <ex_command_info+0x2a8>
 17a:	47f9 0000 0000 	lea 0 <ex_command_info>,%a3
 180:	2008           	movel %a0,%d0
 182:	d088           	addl %a0,%d0
 184:	2200           	movel %d0,%d1
 186:	d280           	addl %d0,%d1
 188:	d288           	addl %a0,%d1
 18a:	d281           	addl %d1,%d1
 18c:	d281           	addl %d1,%d1
 18e:	2233 1808      	movel %a3@(8,%d1:l),%d1
 192:	0c81 0000 0000 	cmpil #0,%d1
 198:	6700 012e      	beqw 2c8 <ex_command_info+0x2c8>
 19c:	0c81 0000 0000 	cmpil #0,%d1
 1a2:	56c4           	sne %d4
 1a4:	1a04           	moveb %d4,%d5
 1a6:	4885           	extw %d5
 1a8:	48c5           	extl %d5
 1aa:	2805           	movel %d5,%d4
 1ac:	5bc4           	smi %d4
 1ae:	4485           	negl %d5
 1b0:	4084           	negxl %d4
 1b2:	d080           	addl %d0,%d0
 1b4:	d088           	addl %a0,%d0
 1b6:	d080           	addl %d0,%d0
 1b8:	d080           	addl %d0,%d0
 1ba:	2f33 0800      	movel %a3@(0,%d0:l),%sp@-
 1be:	4879 0000 0000 	pea 0 <ex_command_info>
 1c4:	2f2f 00a8      	movel %sp@(168),%sp@-
 1c8:	4bf9 0000 0000 	lea 0 <ex_command_info>,%a5
 1ce:	4e95           	jsr %a5@
 1d0:	222f 0038      	movel %sp@(56),%d1
 1d4:	2001           	movel %d1,%d0
 1d6:	d081           	addl %d1,%d0
 1d8:	d080           	addl %d0,%d0
 1da:	d081           	addl %d1,%d0
 1dc:	d080           	addl %d0,%d0
 1de:	d080           	addl %d0,%d0
 1e0:	4fef 000c      	lea %sp@(12),%sp
 1e4:	223c 0000 0000 	movel #0,%d1
 1ea:	0cb3 0000 0000 	cmpil #0,%a3@(8,%d0:l)
 1f0:	0808 
 1f2:	675c           	beqs 250 <ex_command_info+0x250>
 1f4:	2f01           	movel %d1,%sp@-
 1f6:	4879 0000 0000 	pea 0 <ex_command_info>
 1fc:	2f2f 00a8      	movel %sp@(168),%sp@-
 200:	4e95           	jsr %a5@
 202:	2f05           	movel %d5,%sp@-
 204:	2f04           	movel %d4,%sp@-
 206:	4879 0000 0000 	pea 0 <ex_command_info>
 20c:	2f2f 00b8      	movel %sp@(184),%sp@-
 210:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 216:	222f 0048      	movel %sp@(72),%d1
 21a:	4878 ffff      	pea ffffffff <ex_command_info+0xffffffff>
 21e:	2001           	movel %d1,%d0
 220:	d081           	addl %d1,%d0
 222:	d080           	addl %d0,%d0
 224:	d081           	addl %d1,%d0
 226:	d080           	addl %d0,%d0
 228:	d080           	addl %d0,%d0
 22a:	d7c0           	addal %d0,%a3
 22c:	2f2b 0010      	movel %a3@(16),%sp@-
 230:	2f2b 000c      	movel %a3@(12),%sp@-
 234:	2f2f 00c8      	movel %sp@(200),%sp@-
 238:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 23e:	4fef 002c      	lea %sp@(44),%sp
 242:	7001           	moveq #1,%d0
 244:	2883           	movel %d3,%a4@
 246:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
 24a:	4fef 007c      	lea %sp@(124),%sp
 24e:	4e75           	rts
 250:	223c 0000 0000 	movel #0,%d1
 256:	2f01           	movel %d1,%sp@-
 258:	4879 0000 0000 	pea 0 <ex_command_info>
 25e:	2f2f 00a8      	movel %sp@(168),%sp@-
 262:	4e95           	jsr %a5@
 264:	2f05           	movel %d5,%sp@-
 266:	2f04           	movel %d4,%sp@-
 268:	4879 0000 0000 	pea 0 <ex_command_info>
 26e:	2f2f 00b8      	movel %sp@(184),%sp@-
 272:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 278:	222f 0048      	movel %sp@(72),%d1
 27c:	4878 ffff      	pea ffffffff <ex_command_info+0xffffffff>
 280:	2001           	movel %d1,%d0
 282:	d081           	addl %d1,%d0
 284:	d080           	addl %d0,%d0
 286:	d081           	addl %d1,%d0
 288:	d080           	addl %d0,%d0
 28a:	d080           	addl %d0,%d0
 28c:	d7c0           	addal %d0,%a3
 28e:	2f2b 0010      	movel %a3@(16),%sp@-
 292:	2f2b 000c      	movel %a3@(12),%sp@-
 296:	2f2f 00c8      	movel %sp@(200),%sp@-
 29a:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 2a0:	4fef 002c      	lea %sp@(44),%sp
 2a4:	7001           	moveq #1,%d0
 2a6:	609c           	bras 244 <ex_command_info+0x244>
 2a8:	2f2f 00a0      	movel %sp@(160),%sp@-
 2ac:	2f08           	movel %a0,%sp@-
 2ae:	2f2f 0084      	movel %sp@(132),%sp@-
 2b2:	4eb9 0000 0000 	jsr 0 <ex_command_info>
 2b8:	4fef 000c      	lea %sp@(12),%sp
 2bc:	2883           	movel %d3,%a4@
 2be:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
 2c2:	4fef 007c      	lea %sp@(124),%sp
 2c6:	4e75           	rts
 2c8:	4284           	clrl %d4
 2ca:	4285           	clrl %d5
 2cc:	d080           	addl %d0,%d0
 2ce:	d088           	addl %a0,%d0
 2d0:	d080           	addl %d0,%d0
 2d2:	d080           	addl %d0,%d0
 2d4:	2f33 0800      	movel %a3@(0,%d0:l),%sp@-
 2d8:	4879 0000 0000 	pea 0 <ex_command_info>
 2de:	2f2f 00a8      	movel %sp@(168),%sp@-
 2e2:	4bf9 0000 0000 	lea 0 <ex_command_info>,%a5
 2e8:	4e95           	jsr %a5@
 2ea:	222f 0038      	movel %sp@(56),%d1
 2ee:	2001           	movel %d1,%d0
 2f0:	d081           	addl %d1,%d0
 2f2:	d080           	addl %d0,%d0
 2f4:	d081           	addl %d1,%d0
 2f6:	d080           	addl %d0,%d0
 2f8:	d080           	addl %d0,%d0
 2fa:	4fef 000c      	lea %sp@(12),%sp
 2fe:	223c 0000 0000 	movel #0,%d1
 304:	0cb3 0000 0000 	cmpil #0,%a3@(8,%d0:l)
 30a:	0808 
 30c:	6600 fee6      	bnew 1f4 <ex_command_info+0x1f4>
 310:	6000 ff3e      	braw 250 <ex_command_info+0x250>

Disassembly of section .text.f_fullcommand:

00000000 <f_fullcommand>:
   0:	4fef ff84      	lea %sp@(-124),%sp
   4:	48e7 181e      	moveml %d3-%d4/%a3-%fp,%sp@-
   8:	2a6f 0098      	moveal %sp@(152),%a5
   c:	286f 009c      	moveal %sp@(156),%a4
  10:	4df9 0000 0000 	lea 0 <f_fullcommand>,%fp
  16:	2816           	movel %fp@,%d4
  18:	0cb9 000f 423f 	cmpil #999999,0 <f_fullcommand>
  1e:	0000 0000 
  22:	6710           	beqs 34 <f_fullcommand+0x34>
  24:	2604           	movel %d4,%d3
  26:	0283 0000 4000 	andil #16384,%d3
  2c:	0804 000e      	btst #14,%d4
  30:	6700 0106      	beqw 138 <f_fullcommand+0x138>
  34:	2004           	movel %d4,%d0
  36:	0280 0000 8000 	andil #32768,%d0
  3c:	57c3           	seq %d3
  3e:	4883           	extw %d3
  40:	48c3           	extl %d3
  42:	4483           	negl %d3
  44:	7207           	moveq #7,%d1
  46:	2881           	movel %d1,%a4@
  48:	42ac 0006      	clrl %a4@(6)
  4c:	4a80           	tstl %d0
  4e:	6626           	bnes 76 <f_fullcommand+0x76>
  50:	42a7           	clrl %sp@-
  52:	2f0d           	movel %a5,%sp@-
  54:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
  5a:	508f           	addql #8,%sp
  5c:	4a80           	tstl %d0
  5e:	6700 00ce      	beqw 12e <f_fullcommand+0x12e>
  62:	4878 0001      	pea 1 <f_fullcommand+0x1>
  66:	2f0d           	movel %a5,%sp@-
  68:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
  6e:	508f           	addql #8,%sp
  70:	4a80           	tstl %d0
  72:	6700 00ba      	beqw 12e <f_fullcommand+0x12e>
  76:	2f0d           	movel %a5,%sp@-
  78:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
  7e:	2640           	moveal %d0,%a3
  80:	588f           	addql #4,%sp
  82:	4a80           	tstl %d0
  84:	6700 00a8      	beqw 12e <f_fullcommand+0x12e>
  88:	4aad 000e      	tstl %a5@(14)
  8c:	6600 00ec      	bnew 17a <f_fullcommand+0x17a>
  90:	0c13 003a      	cmpib #58,%a3@
  94:	6608           	bnes 9e <f_fullcommand+0x9e>
  96:	528b           	addql #1,%a3
  98:	0c13 003a      	cmpib #58,%a3@
  9c:	67f8           	beqs 96 <f_fullcommand+0x96>
  9e:	42a7           	clrl %sp@-
  a0:	4878 0001      	pea 1 <f_fullcommand+0x1>
  a4:	2f0b           	movel %a3,%sp@-
  a6:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
  ac:	2040           	moveal %d0,%a0
  ae:	1010           	moveb %a0@,%d0
  b0:	0600 ffce      	addib #-50,%d0
  b4:	4fef 000c      	lea %sp@(12),%sp
  b8:	0c00 0001      	cmpib #1,%d0
  bc:	6300 0086      	blsw 144 <f_fullcommand+0x144>
  c0:	2f48 0020      	movel %a0,%sp@(32)
  c4:	42af 002c      	clrl %sp@(44)
  c8:	42af 003c      	clrl %sp@(60)
  cc:	52b9 0000 0000 	addql #1,0 <f_fullcommand>
  d2:	42a7           	clrl %sp@-
  d4:	42a7           	clrl %sp@-
  d6:	42a7           	clrl %sp@-
  d8:	486f 0024      	pea %sp@(36)
  dc:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
  e2:	53b9 0000 0000 	subql #1,0 <f_fullcommand>
  e8:	4fef 0010      	lea %sp@(16),%sp
  ec:	4a80           	tstl %d0
  ee:	673c           	beqs 12c <f_fullcommand+0x12c>
  f0:	222f 002c      	movel %sp@(44),%d1
  f4:	0c81 0000 0258 	cmpil #600,%d1
  fa:	6730           	beqs 12c <f_fullcommand+0x12c>
  fc:	4a83           	tstl %d3
  fe:	6600 00ae      	bnew 1ae <f_fullcommand+0x1ae>
 102:	4a81           	tstl %d1
 104:	6d00 00c6      	bltw 1cc <f_fullcommand+0x1cc>
 108:	2001           	movel %d1,%d0
 10a:	d081           	addl %d1,%d0
 10c:	d080           	addl %d0,%d0
 10e:	d081           	addl %d1,%d0
 110:	d080           	addl %d0,%d0
 112:	d080           	addl %d0,%d0
 114:	41f9 0000 0000 	lea 0 <f_fullcommand>,%a0
 11a:	2030 0800      	movel %a0@(0,%d0:l),%d0
 11e:	2f00           	movel %d0,%sp@-
 120:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 126:	2940 0006      	movel %d0,%a4@(6)
 12a:	588f           	addql #4,%sp
 12c:	2c84           	movel %d4,%fp@
 12e:	4cdf 7818      	moveml %sp@+,%d3-%d4/%a3-%fp
 132:	4fef 007c      	lea %sp@(124),%sp
 136:	4e75           	rts
 138:	7007           	moveq #7,%d0
 13a:	2880           	movel %d0,%a4@
 13c:	42ac 0006      	clrl %a4@(6)
 140:	6000 ff34      	braw 76 <f_fullcommand+0x76>
 144:	5288           	addql #1,%a0
 146:	2f48 0020      	movel %a0,%sp@(32)
 14a:	42af 002c      	clrl %sp@(44)
 14e:	42af 003c      	clrl %sp@(60)
 152:	52b9 0000 0000 	addql #1,0 <f_fullcommand>
 158:	42a7           	clrl %sp@-
 15a:	42a7           	clrl %sp@-
 15c:	42a7           	clrl %sp@-
 15e:	486f 0024      	pea %sp@(36)
 162:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 168:	53b9 0000 0000 	subql #1,0 <f_fullcommand>
 16e:	4fef 0010      	lea %sp@(16),%sp
 172:	4a80           	tstl %d0
 174:	6600 ff7a      	bnew f0 <f_fullcommand+0xf0>
 178:	60b2           	bras 12c <f_fullcommand+0x12c>
 17a:	486d 000e      	pea %a5@(14)
 17e:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 184:	2601           	movel %d1,%d3
 186:	2216           	movel %fp@,%d1
 188:	0241 3fff      	andiw #16383,%d1
 18c:	588f           	addql #4,%sp
 18e:	203c 0000 8000 	movel #32768,%d0
 194:	4a83           	tstl %d3
 196:	6706           	beqs 19e <f_fullcommand+0x19e>
 198:	203c 0000 4000 	movel #16384,%d0
 19e:	8280           	orl %d0,%d1
 1a0:	2c81           	movel %d1,%fp@
 1a2:	0c13 003a      	cmpib #58,%a3@
 1a6:	6700 feee      	beqw 96 <f_fullcommand+0x96>
 1aa:	6000 fef2      	braw 9e <f_fullcommand+0x9e>
 1ae:	4878 0001      	pea 1 <f_fullcommand+0x1>
 1b2:	486f 001c      	pea %sp@(28)
 1b6:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 1bc:	508f           	addql #8,%sp
 1be:	4a80           	tstl %d0
 1c0:	6700 ff6a      	beqw 12c <f_fullcommand+0x12c>
 1c4:	222f 002c      	movel %sp@(44),%d1
 1c8:	6000 ff38      	braw 102 <f_fullcommand+0x102>
 1cc:	2f01           	movel %d1,%sp@-
 1ce:	2f2f 0080      	movel %sp@(128),%sp@-
 1d2:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 1d8:	508f           	addql #8,%sp
 1da:	2f00           	movel %d0,%sp@-
 1dc:	4eb9 0000 0000 	jsr 0 <f_fullcommand>
 1e2:	2940 0006      	movel %d0,%a4@(6)
 1e6:	588f           	addql #4,%sp
 1e8:	6000 ff42      	braw 12c <f_fullcommand+0x12c>

Disassembly of section .text.ends_excmd2:

00000000 <ends_excmd2>:
   0:	206f 0008      	moveal %sp@(8),%a0
   4:	7200           	moveq #0,%d1
   6:	1210           	moveb %a0@,%d1
   8:	4a81           	tstl %d1
   a:	6738           	beqs 44 <ends_excmd2+0x44>
   c:	707c           	moveq #124,%d0
   e:	b081           	cmpl %d1,%d0
  10:	6732           	beqs 44 <ends_excmd2+0x44>
  12:	740a           	moveq #10,%d2
  14:	b481           	cmpl %d1,%d2
  16:	672c           	beqs 44 <ends_excmd2+0x44>
  18:	2439 0000 0000 	movel 0 <ends_excmd2>,%d2
  1e:	0cb9 000f 423f 	cmpil #999999,0 <ends_excmd2>
  24:	0000 0000 
  28:	6706           	beqs 30 <ends_excmd2+0x30>
  2a:	0802 000e      	btst #14,%d2
  2e:	6718           	beqs 48 <ends_excmd2+0x48>
  30:	2002           	movel %d2,%d0
  32:	0280 0000 8000 	andil #32768,%d0
  38:	4a42           	tstw %d2
  3a:	6b0c           	bmis 48 <ends_excmd2+0x48>
  3c:	7423           	moveq #35,%d2
  3e:	b481           	cmpl %d1,%d2
  40:	6716           	beqs 58 <ends_excmd2+0x58>
  42:	4e75           	rts
  44:	7001           	moveq #1,%d0
  46:	4e75           	rts
  48:	7022           	moveq #34,%d0
  4a:	b081           	cmpl %d1,%d0
  4c:	57c1           	seq %d1
  4e:	4881           	extw %d1
  50:	3001           	movew %d1,%d0
  52:	48c0           	extl %d0
  54:	4480           	negl %d0
  56:	4e75           	rts
  58:	0c28 007b 0001 	cmpib #123,%a0@(1)
  5e:	671e           	beqs 7e <ends_excmd2+0x7e>
  60:	b1ef 0004      	cmpal %sp@(4),%a0
  64:	67de           	beqs 44 <ends_excmd2+0x44>
  66:	1028 ffff      	moveb %a0@(-1),%d0
  6a:	0c00 0020      	cmpib #32,%d0
  6e:	67d4           	beqs 44 <ends_excmd2+0x44>
  70:	0c00 0009      	cmpib #9,%d0
  74:	57c0           	seq %d0
  76:	4880           	extw %d0
  78:	48c0           	extl %d0
  7a:	4480           	negl %d0
  7c:	4e75           	rts
  7e:	0c28 007b 0002 	cmpib #123,%a0@(2)
  84:	67da           	beqs 60 <ends_excmd2+0x60>
  86:	4e75           	rts

Disassembly of section .text.find_cmd_block_start:

00000000 <find_cmd_block_start>:
   0:	598f           	subql #4,%sp
   2:	48e7 181e      	moveml %d3-%d4/%a3-%fp,%sp@-
   6:	2f2f 0020      	movel %sp@(32),%sp@-
   a:	47f9 0000 0000 	lea 0 <find_cmd_block_start>,%a3
  10:	4e93           	jsr %a3@
  12:	2c40           	moveal %d0,%fp
  14:	588f           	addql #4,%sp
  16:	283c 0000 0000 	movel #0,%d4
  1c:	7618           	moveq #24,%d3
  1e:	d68f           	addl %sp,%d3
  20:	4bf9 0000 0000 	lea 0 <find_cmd_block_start>,%a5
  26:	49f9 0000 0000 	lea 0 <find_cmd_block_start>,%a4
  2c:	2f4e 0018      	movel %fp,%sp@(24)
  30:	0c16 007b      	cmpib #123,%fp@
  34:	6746           	beqs 7c <find_cmd_block_start+0x7c>
  36:	4878 0001      	pea 1 <find_cmd_block_start+0x1>
  3a:	4878 0002      	pea 2 <find_cmd_block_start+0x2>
  3e:	4879 0000 0000 	pea 0 <find_cmd_block_start>
  44:	2f03           	movel %d3,%sp@-
  46:	4e95           	jsr %a5@
  48:	4fef 0010      	lea %sp@(16),%sp
  4c:	4a80           	tstl %d0
  4e:	6766           	beqs b6 <find_cmd_block_start+0xb6>
  50:	206f 0018      	moveal %sp@(24),%a0
  54:	0c10 0021      	cmpib #33,%a0@
  58:	6742           	beqs 9c <find_cmd_block_start+0x9c>
  5a:	2f08           	movel %a0,%sp@-
  5c:	4eb9 0000 0000 	jsr 0 <find_cmd_block_start>
  62:	588f           	addql #4,%sp
  64:	4a80           	tstl %d0
  66:	6700 00e0      	beqw 148 <find_cmd_block_start+0x148>
  6a:	2f00           	movel %d0,%sp@-
  6c:	4e93           	jsr %a3@
  6e:	2c40           	moveal %d0,%fp
  70:	588f           	addql #4,%sp
  72:	2f4e 0018      	movel %fp,%sp@(24)
  76:	0c16 007b      	cmpib #123,%fp@
  7a:	66ba           	bnes 36 <find_cmd_block_start+0x36>
  7c:	486e 0001      	pea %fp@(1)
  80:	4e93           	jsr %a3@
  82:	2f00           	movel %d0,%sp@-
  84:	2f0e           	movel %fp,%sp@-
  86:	2044           	moveal %d4,%a0
  88:	4e90           	jsr %a0@
  8a:	4fef 000c      	lea %sp@(12),%sp
  8e:	4a80           	tstl %d0
  90:	67a4           	beqs 36 <find_cmd_block_start+0x36>
  92:	200e           	movel %fp,%d0
  94:	4cdf 7818      	moveml %sp@+,%d3-%d4/%a3-%fp
  98:	588f           	addql #4,%sp
  9a:	4e75           	rts
  9c:	4868 0001      	pea %a0@(1)
  a0:	4e93           	jsr %a3@
  a2:	2040           	moveal %d0,%a0
  a4:	2f40 001c      	movel %d0,%sp@(28)
  a8:	588f           	addql #4,%sp
  aa:	2f08           	movel %a0,%sp@-
  ac:	4eb9 0000 0000 	jsr 0 <find_cmd_block_start>
  b2:	588f           	addql #4,%sp
  b4:	60ae           	bras 64 <find_cmd_block_start+0x64>
  b6:	4878 0001      	pea 1 <find_cmd_block_start+0x1>
  ba:	4878 0003      	pea 3 <find_cmd_block_start+0x3>
  be:	4879 0000 0000 	pea 0 <find_cmd_block_start>
  c4:	2f03           	movel %d3,%sp@-
  c6:	4e95           	jsr %a5@
  c8:	4fef 0010      	lea %sp@(16),%sp
  cc:	4a80           	tstl %d0
  ce:	6778           	beqs 148 <find_cmd_block_start+0x148>
  d0:	206f 0018      	moveal %sp@(24),%a0
  d4:	1010           	moveb %a0@,%d0
  d6:	0c00 0021      	cmpib #33,%d0
  da:	675a           	beqs 136 <find_cmd_block_start+0x136>
  dc:	0c00 002d      	cmpib #45,%d0
  e0:	6614           	bnes f6 <find_cmd_block_start+0xf6>
  e2:	2f08           	movel %a0,%sp@-
  e4:	4e94           	jsr %a4@
  e6:	2f00           	movel %d0,%sp@-
  e8:	4e93           	jsr %a3@
  ea:	2040           	moveal %d0,%a0
  ec:	1010           	moveb %a0@,%d0
  ee:	508f           	addql #8,%sp
  f0:	0c00 002d      	cmpib #45,%d0
  f4:	67ec           	beqs e2 <find_cmd_block_start+0xe2>
  f6:	0200 ffdf      	andib #-33,%d0
  fa:	0600 ffbf      	addib #-65,%d0
  fe:	0c00 0019      	cmpib #25,%d0
 102:	6244           	bhis 148 <find_cmd_block_start+0x148>
 104:	2408           	movel %a0,%d2
 106:	1218           	moveb %a0@+,%d1
 108:	1001           	moveb %d1,%d0
 10a:	0200 ffdf      	andib #-33,%d0
 10e:	0600 ffbf      	addib #-65,%d0
 112:	0c00 0019      	cmpib #25,%d0
 116:	63ec           	blss 104 <find_cmd_block_start+0x104>
 118:	7000           	moveq #0,%d0
 11a:	1001           	moveb %d1,%d0
 11c:	2240           	moveal %d0,%a1
 11e:	43e9 ffd0      	lea %a1@(-48),%a1
 122:	7009           	moveq #9,%d0
 124:	b089           	cmpl %a1,%d0
 126:	64dc           	bccs 104 <find_cmd_block_start+0x104>
 128:	4a01           	tstb %d1
 12a:	671c           	beqs 148 <find_cmd_block_start+0x148>
 12c:	2f02           	movel %d2,%sp@-
 12e:	4e93           	jsr %a3@
 130:	588f           	addql #4,%sp
 132:	6000 ff30      	braw 64 <find_cmd_block_start+0x64>
 136:	4868 0001      	pea %a0@(1)
 13a:	4e93           	jsr %a3@
 13c:	2040           	moveal %d0,%a0
 13e:	2f40 001c      	movel %d0,%sp@(28)
 142:	1010           	moveb %a0@,%d0
 144:	588f           	addql #4,%sp
 146:	6094           	bras dc <find_cmd_block_start+0xdc>
 148:	9dce           	subal %fp,%fp
 14a:	200e           	movel %fp,%d0
 14c:	4cdf 7818      	moveml %sp@+,%d3-%d4/%a3-%fp
 150:	588f           	addql #4,%sp
 152:	4e75           	rts

Disassembly of section .text.parse_command_modifiers:

00000000 <parse_command_modifiers>:
   0:	4e56 ffd8      	linkw %fp,#-40
   4:	48e7 1f1c      	moveml %d3-%d7/%a3-%a5,%sp@-
   8:	266e 0008      	moveal %fp@(8),%a3
   c:	2d6b 0008 ffec 	movel %a3@(8),%fp@(-20)
  12:	263c 0000 0000 	movel #0,%d3
  18:	2043           	moveal %d3,%a0
  1a:	2010           	movel %a0@,%d0
  1c:	0cb9 000f 423f 	cmpil #999999,0 <parse_command_modifiers>
  22:	0000 0000 
  26:	6700 0106      	beqw 12e <parse_command_modifiers+0x12e>
  2a:	2800           	movel %d0,%d4
  2c:	0284 0000 4000 	andil #16384,%d4
  32:	0800 000e      	btst #14,%d0
  36:	6600 00f6      	bnew 12e <parse_command_modifiers+0x12e>
  3a:	4878 0084      	pea 84 <parse_command_modifiers+0x84>
  3e:	42a7           	clrl %sp@-
  40:	226e 0010      	moveal %fp@(16),%a1
  44:	4869 0004      	pea %a1@(4)
  48:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
  4e:	206e 0010      	moveal %fp@(16),%a0
  52:	20b9 0000 0000 	movel 0 <parse_command_modifiers>,%a0@
  58:	206b 0008      	moveal %a3@(8),%a0
  5c:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
  60:	4879 0000 0000 	pea 0 <parse_command_modifiers>
  66:	2f08           	movel %a0,%sp@-
  68:	2d48 ffdc      	movel %a0,%fp@(-36)
  6c:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
  72:	4fef 0018      	lea %sp@(24),%sp
  76:	206e ffdc      	moveal %fp@(-36),%a0
  7a:	4a80           	tstl %d0
  7c:	6600 0106      	bnew 184 <parse_command_modifiers+0x184>
  80:	5a88           	addql #5,%a0
  82:	2748 0008      	movel %a0,%a3@(8)
  86:	2d48 ffe4      	movel %a0,%fp@(-28)
  8a:	7001           	moveq #1,%d0
  8c:	2d40 ffe8      	movel %d0,%fp@(-24)
  90:	42ae ffe0      	clrl %fp@(-32)
  94:	2a3c 0000 0000 	movel #0,%d5
  9a:	4bf9 0000 0000 	lea 0 <parse_command_modifiers>,%a5
  a0:	2c3c 0000 0000 	movel #0,%d6
  a6:	2d48 ffd8      	movel %a0,%fp@(-40)
  aa:	206e ffd8      	moveal %fp@(-40),%a0
  ae:	1210           	moveb %a0@,%d1
  b0:	0c01 0020      	cmpib #32,%d1
  b4:	6700 0282      	beqw 338 <parse_command_modifiers+0x338>
  b8:	0c01 0009      	cmpib #9,%d1
  bc:	6700 027a      	beqw 338 <parse_command_modifiers+0x338>
  c0:	0c01 003a      	cmpib #58,%d1
  c4:	6700 026c      	beqw 332 <parse_command_modifiers+0x332>
  c8:	4a01           	tstb %d1
  ca:	6600 00de      	bnew 1aa <parse_command_modifiers+0x1aa>
  ce:	4ab9 0000 0000 	tstl 0 <parse_command_modifiers>
  d4:	6600 02ea      	bnew 3c0 <parse_command_modifiers+0x3c0>
  d8:	0cb9 000f 423f 	cmpil #999999,0 <parse_command_modifiers>
  de:	0000 0000 
  e2:	670c           	beqs f0 <parse_command_modifiers+0xf0>
  e4:	2043           	moveal %d3,%a0
  e6:	2010           	movel %a0@,%d0
  e8:	0800 000e      	btst #14,%d0
  ec:	6600 00d4      	bnew 1c2 <parse_command_modifiers+0x1c2>
  f0:	4aae 0014      	tstl %fp@(20)
  f4:	662c           	bnes 122 <parse_command_modifiers+0x122>
  f6:	7001           	moveq #1,%d0
  f8:	23c0 0000 0000 	movel %d0,0 <parse_command_modifiers>
  fe:	4a84           	tstl %d4
 100:	6720           	beqs 122 <parse_command_modifiers+0x122>
 102:	206e 0010      	moveal %fp@(16),%a0
 106:	4a90           	tstl %a0@
 108:	660e           	bnes 118 <parse_command_modifiers+0x118>
 10a:	4aa8 0004      	tstl %a0@(4)
 10e:	6608           	bnes 118 <parse_command_modifiers+0x118>
 110:	4aa8 006c      	tstl %a0@(108)
 114:	6f00 0b1c      	blew c32 <parse_command_modifiers+0xc32>
 118:	226e 000c      	moveal %fp@(12),%a1
 11c:	22bc 0000 0000 	movel #0,%a1@
 122:	7000           	moveq #0,%d0
 124:	4cee 38f8 ffb8 	moveml %fp@(-72),%d3-%d7/%a3-%a5
 12a:	4e5e           	unlk %fp
 12c:	4e75           	rts
 12e:	0280 0000 8000 	andil #32768,%d0
 134:	57c0           	seq %d0
 136:	4880           	extw %d0
 138:	48c0           	extl %d0
 13a:	2800           	movel %d0,%d4
 13c:	4484           	negl %d4
 13e:	4878 0084      	pea 84 <parse_command_modifiers+0x84>
 142:	42a7           	clrl %sp@-
 144:	226e 0010      	moveal %fp@(16),%a1
 148:	4869 0004      	pea %a1@(4)
 14c:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 152:	206e 0010      	moveal %fp@(16),%a0
 156:	20b9 0000 0000 	movel 0 <parse_command_modifiers>,%a0@
 15c:	206b 0008      	moveal %a3@(8),%a0
 160:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 164:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 16a:	2f08           	movel %a0,%sp@-
 16c:	2d48 ffdc      	movel %a0,%fp@(-36)
 170:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 176:	4fef 0018      	lea %sp@(24),%sp
 17a:	206e ffdc      	moveal %fp@(-36),%a0
 17e:	4a80           	tstl %d0
 180:	6700 fefe      	beqw 80 <parse_command_modifiers+0x80>
 184:	42ae ffe8      	clrl %fp@(-24)
 188:	42ae ffe4      	clrl %fp@(-28)
 18c:	42ae ffe0      	clrl %fp@(-32)
 190:	2a3c 0000 0000 	movel #0,%d5
 196:	4bf9 0000 0000 	lea 0 <parse_command_modifiers>,%a5
 19c:	2c3c 0000 0000 	movel #0,%d6
 1a2:	2d48 ffd8      	movel %a0,%fp@(-40)
 1a6:	6000 ff02      	braw aa <parse_command_modifiers+0xaa>
 1aa:	2243           	moveal %d3,%a1
 1ac:	2011           	movel %a1@,%d0
 1ae:	0cb9 000f 423f 	cmpil #999999,0 <parse_command_modifiers>
 1b4:	0000 0000 
 1b8:	6708           	beqs 1c2 <parse_command_modifiers+0x1c2>
 1ba:	0800 000e      	btst #14,%d0
 1be:	6700 0186      	beqw 346 <parse_command_modifiers+0x346>
 1c2:	4a40           	tstw %d0
 1c4:	6b00 0180      	bmiw 346 <parse_command_modifiers+0x346>
 1c8:	0c01 0023      	cmpib #35,%d1
 1cc:	6700 0294      	beqw 462 <parse_command_modifiers+0x462>
 1d0:	0c01 000a      	cmpib #10,%d1
 1d4:	6700 0ace      	beqw ca4 <parse_command_modifiers+0xca4>
 1d8:	4a01           	tstb %d1
 1da:	6700 ff14      	beqw f0 <parse_command_modifiers+0xf0>
 1de:	42a7           	clrl %sp@-
 1e0:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 1e4:	2f2e ffd8      	movel %fp@(-40),%sp@-
 1e8:	2045           	moveal %d5,%a0
 1ea:	4e90           	jsr %a0@
 1ec:	2840           	moveal %d0,%a4
 1ee:	2d40 fff0      	movel %d0,%fp@(-16)
 1f2:	4fef 000c      	lea %sp@(12),%sp
 1f6:	4a84           	tstl %d4
 1f8:	664c           	bnes 246 <parse_command_modifiers+0x246>
 1fa:	1014           	moveb %a4@,%d0
 1fc:	0600 ff9f      	addib #-97,%d0
 200:	0c00 0015      	cmpib #21,%d0
 204:	6200 008c      	bhiw 292 <parse_command_modifiers+0x292>
 208:	0280 0000 00ff 	andil #255,%d0
 20e:	d080           	addl %d0,%d0
 210:	2240           	moveal %d0,%a1
 212:	3031 6800      	movew %a1@(0,%d6:l),%d0
 216:	4efb 0002      	jmp %pc@(21a <parse_command_modifiers+0x21a>,%d0:w)
 21a:	02b6 02ec 035e 	andil #49021790,%fp@(78,%d0:w)
 220:	0078 
 222:	0078 0400 0078 	oriw #1024,78 <parse_command_modifiers+0x78>
 228:	0594           	bclr %d2,%a4@
 22a:	0078 0078 0522 	oriw #120,522 <parse_command_modifiers+0x522>
 230:	055c           	bchg %d2,%a4@+
 232:	0078 04b4 0078 	oriw #1204,78 <parse_command_modifiers+0x78>
 238:	0078 0078 04ec 	oriw #120,4ec <parse_command_modifiers+0x4ec>
 23e:	0618 0650      	addib #80,%a0@+
 242:	0394           	bclr %d1,%a4@
 244:	03c8 2d6b      	movepl %d1,%a0@(11627)
 248:	0008           	.short 0x0008
 24a:	ffd8           	.short 0xffd8
 24c:	206e ffd8      	moveal %fp@(-40),%a0
 250:	1010           	moveb %a0@,%d0
 252:	0200 ffdf      	andib #-33,%d0
 256:	0600 ffbf      	addib #-65,%d0
 25a:	0c00 0019      	cmpib #25,%d0
 25e:	6300 009c      	blsw 2fc <parse_command_modifiers+0x2fc>
 262:	2f2e ffd8      	movel %fp@(-40),%sp@-
 266:	4e95           	jsr %a5@
 268:	2040           	moveal %d0,%a0
 26a:	1010           	moveb %a0@,%d0
 26c:	588f           	addql #4,%sp
 26e:	0c00 002e      	cmpib #46,%d0
 272:	671e           	beqs 292 <parse_command_modifiers+0x292>
 274:	0c00 003d      	cmpib #61,%d0
 278:	6718           	beqs 292 <parse_command_modifiers+0x292>
 27a:	4a00           	tstb %d0
 27c:	6708           	beqs 286 <parse_command_modifiers+0x286>
 27e:	0c28 003d 0001 	cmpib #61,%a0@(1)
 284:	670c           	beqs 292 <parse_command_modifiers+0x292>
 286:	206e ffd8      	moveal %fp@(-40),%a0
 28a:	0c10 005b      	cmpib #91,%a0@
 28e:	6600 ff6a      	bnew 1fa <parse_command_modifiers+0x1fa>
 292:	4aae ffe8      	tstl %fp@(-24)
 296:	6758           	beqs 2f0 <parse_command_modifiers+0x2f0>
 298:	202b 0008      	movel %a3@(8),%d0
 29c:	b0ae ffe4      	cmpl %fp@(-28),%d0
 2a0:	6300 0222      	blsw 4c4 <parse_command_modifiers+0x4c4>
 2a4:	90ae ffe4      	subl %fp@(-28),%d0
 2a8:	2f00           	movel %d0,%sp@-
 2aa:	2f2e ffe4      	movel %fp@(-28),%sp@-
 2ae:	206e ffe4      	moveal %fp@(-28),%a0
 2b2:	4868 fffb      	pea %a0@(-5)
 2b6:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 2bc:	206b 0008      	moveal %a3@(8),%a0
 2c0:	43e8 fffb      	lea %a0@(-5),%a1
 2c4:	2749 0008      	movel %a1,%a3@(8)
 2c8:	117c 003a fffa 	moveb #58,%a0@(-6)
 2ce:	117c 0027 fffb 	moveb #39,%a0@(-5)
 2d4:	117c 003c fffc 	moveb #60,%a0@(-4)
 2da:	117c 002c fffd 	moveb #44,%a0@(-3)
 2e0:	117c 0027 fffe 	moveb #39,%a0@(-2)
 2e6:	117c 003e ffff 	moveb #62,%a0@(-1)
 2ec:	4fef 000c      	lea %sp@(12),%sp
 2f0:	7001           	moveq #1,%d0
 2f2:	4cee 38f8 ffb8 	moveml %fp@(-72),%d3-%d7/%a3-%a5
 2f8:	4e5e           	unlk %fp
 2fa:	4e75           	rts
 2fc:	52ae ffd8      	addql #1,%fp@(-40)
 300:	226e ffd8      	moveal %fp@(-40),%a1
 304:	1011           	moveb %a1@,%d0
 306:	0200 ffdf      	andib #-33,%d0
 30a:	0600 ffbf      	addib #-65,%d0
 30e:	0c00 0019      	cmpib #25,%d0
 312:	6200 ff4e      	bhiw 262 <parse_command_modifiers+0x262>
 316:	52ae ffd8      	addql #1,%fp@(-40)
 31a:	226e ffd8      	moveal %fp@(-40),%a1
 31e:	1011           	moveb %a1@,%d0
 320:	0200 ffdf      	andib #-33,%d0
 324:	0600 ffbf      	addib #-65,%d0
 328:	0c00 0019      	cmpib #25,%d0
 32c:	63ce           	blss 2fc <parse_command_modifiers+0x2fc>
 32e:	6000 ff32      	braw 262 <parse_command_modifiers+0x262>
 332:	7001           	moveq #1,%d0
 334:	2d40 ffe0      	movel %d0,%fp@(-32)
 338:	52ae ffd8      	addql #1,%fp@(-40)
 33c:	276e ffd8 0008 	movel %fp@(-40),%a3@(8)
 342:	6000 fd66      	braw aa <parse_command_modifiers+0xaa>
 346:	0c01 0022      	cmpib #34,%d1
 34a:	6600 fe84      	bnew 1d0 <parse_command_modifiers+0x1d0>
 34e:	206e ffd8      	moveal %fp@(-40),%a0
 352:	4878 000a      	pea a <parse_command_modifiers+0xa>
 356:	2f08           	movel %a0,%sp@-
 358:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 35e:	508f           	addql #8,%sp
 360:	4a80           	tstl %d0
 362:	6702           	beqs 366 <parse_command_modifiers+0x366>
 364:	5280           	addql #1,%d0
 366:	2740 0004      	movel %d0,%a3@(4)
 36a:	4a84           	tstl %d4
 36c:	6700 fdb4      	beqw 122 <parse_command_modifiers+0x122>
 370:	206e 0010      	moveal %fp@(16),%a0
 374:	4a90           	tstl %a0@
 376:	660e           	bnes 386 <parse_command_modifiers+0x386>
 378:	4aa8 0004      	tstl %a0@(4)
 37c:	6608           	bnes 386 <parse_command_modifiers+0x386>
 37e:	4aa8 006c      	tstl %a0@(108)
 382:	6f00 0890      	blew c14 <parse_command_modifiers+0xc14>
 386:	226e 000c      	moveal %fp@(12),%a1
 38a:	22bc 0000 0000 	movel #0,%a1@
 390:	206b 0008      	moveal %a3@(8),%a0
 394:	0c10 0023      	cmpib #35,%a0@
 398:	6600 fd88      	bnew 122 <parse_command_modifiers+0x122>
 39c:	0c28 007b 0001 	cmpib #123,%a0@(1)
 3a2:	6600 fd7e      	bnew 122 <parse_command_modifiers+0x122>
 3a6:	0c28 007b 0002 	cmpib #123,%a0@(2)
 3ac:	6700 fd74      	beqw 122 <parse_command_modifiers+0x122>
 3b0:	206e 000c      	moveal %fp@(12),%a0
 3b4:	20bc 0000 0000 	movel #0,%a0@
 3ba:	7000           	moveq #0,%d0
 3bc:	6000 fd66      	braw 124 <parse_command_modifiers+0x124>
 3c0:	246b 0070      	moveal %a3@(112),%a2
 3c4:	202b 006c      	movel %a3@(108),%d0
 3c8:	0c80 0000 0000 	cmpil #0,%d0
 3ce:	6600 08e4      	bnew cb4 <parse_command_modifiers+0xcb4>
 3d2:	224a           	moveal %a2,%a1
 3d4:	2029 000c      	movel %a1@(12),%d0
 3d8:	2269 0010      	moveal %a1@(16),%a1
 3dc:	0c80 0000 0000 	cmpil #0,%d0
 3e2:	67f0           	beqs 3d4 <parse_command_modifiers+0x3d4>
 3e4:	0c80 0000 0000 	cmpil #0,%d0
 3ea:	6600 00a0      	bnew 48c <parse_command_modifiers+0x48c>
 3ee:	2479 0000 0000 	moveal 0 <parse_command_modifiers>,%a2
 3f4:	2279 0000 0000 	moveal 0 <parse_command_modifiers>,%a1
 3fa:	246a 001c      	moveal %a2@(28),%a2
 3fe:	b5d1           	cmpal %a1@,%a2
 400:	6c00 fcd6      	bgew d8 <parse_command_modifiers+0xd8>
 404:	206e ffd8      	moveal %fp@(-40),%a0
 408:	4aae 0014      	tstl %fp@(20)
 40c:	6600 07f0      	bnew bfe <parse_command_modifiers+0xbfe>
 410:	7001           	moveq #1,%d0
 412:	23c0 0000 0000 	movel %d0,0 <parse_command_modifiers>
 418:	4aae ffe8      	tstl %fp@(-24)
 41c:	6700 07e8      	beqw c06 <parse_command_modifiers+0xc06>
 420:	b1ee ffe4      	cmpal %fp@(-28),%a0
 424:	6300 082a      	blsw c50 <parse_command_modifiers+0xc50>
 428:	2f2e ffe4      	movel %fp@(-28),%sp@-
 42c:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 432:	2600           	movel %d0,%d3
 434:	2e80           	movel %d0,%sp@
 436:	2f2e ffe4      	movel %fp@(-28),%sp@-
 43a:	2f2e ffec      	movel %fp@(-20),%sp@-
 43e:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 444:	206e ffec      	moveal %fp@(-20),%a0
 448:	d1c3           	addal %d3,%a0
 44a:	10fc 0020      	moveb #32,%a0@+
 44e:	10fc 002a      	moveb #42,%a0@+
 452:	10fc 002b      	moveb #43,%a0@+
 456:	4210           	clrb %a0@
 458:	4fef 000c      	lea %sp@(12),%sp
 45c:	7001           	moveq #1,%d0
 45e:	6000 fe92      	braw 2f2 <parse_command_modifiers+0x2f2>
 462:	4aae ffe0      	tstl %fp@(-32)
 466:	6700 fee6      	beqw 34e <parse_command_modifiers+0x34e>
 46a:	42a7           	clrl %sp@-
 46c:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 470:	2f2e ffd8      	movel %fp@(-40),%sp@-
 474:	2045           	moveal %d5,%a0
 476:	4e90           	jsr %a0@
 478:	2840           	moveal %d0,%a4
 47a:	2d40 fff0      	movel %d0,%fp@(-16)
 47e:	4fef 000c      	lea %sp@(12),%sp
 482:	4a84           	tstl %d4
 484:	6700 fd74      	beqw 1fa <parse_command_modifiers+0x1fa>
 488:	6000 fdbc      	braw 246 <parse_command_modifiers+0x246>
 48c:	202a 000c      	movel %a2@(12),%d0
 490:	246a 0010      	moveal %a2@(16),%a2
 494:	0c80 0000 0000 	cmpil #0,%d0
 49a:	67f0           	beqs 48c <parse_command_modifiers+0x48c>
 49c:	0c80 0000 0000 	cmpil #0,%d0
 4a2:	6700 ff4a      	beqw 3ee <parse_command_modifiers+0x3ee>
 4a6:	0cb9 000f 423f 	cmpil #999999,0 <parse_command_modifiers>
 4ac:	0000 0000 
 4b0:	6700 fc3e      	beqw f0 <parse_command_modifiers+0xf0>
 4b4:	2243           	moveal %d3,%a1
 4b6:	2011           	movel %a1@,%d0
 4b8:	0800 000e      	btst #14,%d0
 4bc:	6600 fd04      	bnew 1c2 <parse_command_modifiers+0x1c2>
 4c0:	6000 fc2e      	braw f0 <parse_command_modifiers+0xf0>
 4c4:	276e ffec 0008 	movel %fp@(-20),%a3@(8)
 4ca:	7001           	moveq #1,%d0
 4cc:	6000 fe24      	braw 2f2 <parse_command_modifiers+0x2f2>
 4d0:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 4d4:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 4d8:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 4de:	486b 0008      	pea %a3@(8)
 4e2:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 4e8:	4fef 0010      	lea %sp@(16),%sp
 4ec:	4a80           	tstl %d0
 4ee:	6700 fda2      	beqw 292 <parse_command_modifiers+0x292>
 4f2:	226e 0010      	moveal %fp@(16),%a1
 4f6:	0069 0080 0006 	oriw #128,%a1@(6)
 4fc:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 502:	6000 fba6      	braw aa <parse_command_modifiers+0xaa>
 506:	2e0b           	movel %a3,%d7
 508:	5087           	addql #8,%d7
 50a:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 50e:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 512:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 518:	2f07           	movel %d7,%sp@-
 51a:	49f9 0000 0000 	lea 0 <parse_command_modifiers>,%a4
 520:	4e94           	jsr %a4@
 522:	4fef 0010      	lea %sp@(16),%sp
 526:	4a80           	tstl %d0
 528:	6600 01fe      	bnew 728 <parse_command_modifiers+0x728>
 52c:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 530:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 534:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 53a:	2f07           	movel %d7,%sp@-
 53c:	4e94           	jsr %a4@
 53e:	4fef 0010      	lea %sp@(16),%sp
 542:	4a80           	tstl %d0
 544:	6600 05e2      	bnew b28 <parse_command_modifiers+0xb28>
 548:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 54c:	4878 0002      	pea 2 <parse_command_modifiers+0x2>
 550:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 556:	2f07           	movel %d7,%sp@-
 558:	4e94           	jsr %a4@
 55a:	4fef 0010      	lea %sp@(16),%sp
 55e:	4a80           	tstl %d0
 560:	6700 fd30      	beqw 292 <parse_command_modifiers+0x292>
 564:	7010           	moveq #16,%d0
 566:	206e 0010      	moveal %fp@(16),%a0
 56a:	81a8 0004      	orl %d0,%a0@(4)
 56e:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 574:	6000 fb34      	braw aa <parse_command_modifiers+0xaa>
 578:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 57c:	4878 0004      	pea 4 <parse_command_modifiers+0x4>
 580:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 586:	486b 0008      	pea %a3@(8)
 58a:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 590:	4fef 0010      	lea %sp@(16),%sp
 594:	4a80           	tstl %d0
 596:	6700 fcfa      	beqw 292 <parse_command_modifiers+0x292>
 59a:	226e 0010      	moveal %fp@(16),%a1
 59e:	0069 0080 0002 	oriw #128,%a1@(2)
 5a4:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 5aa:	6000 fafe      	braw aa <parse_command_modifiers+0xaa>
 5ae:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 5b2:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 5b6:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 5bc:	486b 0008      	pea %a3@(8)
 5c0:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 5c6:	4fef 0010      	lea %sp@(16),%sp
 5ca:	4a80           	tstl %d0
 5cc:	6700 fcc4      	beqw 292 <parse_command_modifiers+0x292>
 5d0:	7008           	moveq #8,%d0
 5d2:	206e 0010      	moveal %fp@(16),%a0
 5d6:	8190           	orl %d0,%a0@
 5d8:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 5de:	6000 faca      	braw aa <parse_command_modifiers+0xaa>
 5e2:	2e0b           	movel %a3,%d7
 5e4:	5087           	addql #8,%d7
 5e6:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 5ea:	4878 0004      	pea 4 <parse_command_modifiers+0x4>
 5ee:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 5f4:	2f07           	movel %d7,%sp@-
 5f6:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 5fc:	4fef 0010      	lea %sp@(16),%sp
 600:	4a80           	tstl %d0
 602:	6700 0334      	beqw 938 <parse_command_modifiers+0x938>
 606:	7002           	moveq #2,%d0
 608:	206e 0010      	moveal %fp@(16),%a0
 60c:	81a8 0004      	orl %d0,%a0@(4)
 610:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 616:	6000 fa92      	braw aa <parse_command_modifiers+0xaa>
 61a:	42ae fff8      	clrl %fp@(-8)
 61e:	42ae fffc      	clrl %fp@(-4)
 622:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 626:	4878 0004      	pea 4 <parse_command_modifiers+0x4>
 62a:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 630:	486e fff0      	pea %fp@(-16)
 634:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 63a:	4fef 0010      	lea %sp@(16),%sp
 63e:	4a80           	tstl %d0
 640:	6700 fc50      	beqw 292 <parse_command_modifiers+0x292>
 644:	286e fff0      	moveal %fp@(-16),%a4
 648:	1e14           	moveb %a4@,%d7
 64a:	6700 fc46      	beqw 292 <parse_command_modifiers+0x292>
 64e:	7000           	moveq #0,%d0
 650:	1007           	moveb %d7,%d0
 652:	2f00           	movel %d0,%sp@-
 654:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 65a:	588f           	addql #4,%sp
 65c:	4a80           	tstl %d0
 65e:	6700 0422      	beqw a82 <parse_command_modifiers+0xa82>
 662:	4a84           	tstl %d4
 664:	6700 fc2c      	beqw 292 <parse_command_modifiers+0x292>
 668:	102c 0001      	moveb %a4@(1),%d0
 66c:	0c00 0020      	cmpib #32,%d0
 670:	6700 fc20      	beqw 292 <parse_command_modifiers+0x292>
 674:	0c00 0009      	cmpib #9,%d0
 678:	6700 fc18      	beqw 292 <parse_command_modifiers+0x292>
 67c:	0c07 0021      	cmpib #33,%d7
 680:	6700 053a      	beqw bbc <parse_command_modifiers+0xbbc>
 684:	102c ffff      	moveb %a4@(-1),%d0
 688:	0c00 0020      	cmpib #32,%d0
 68c:	6708           	beqs 696 <parse_command_modifiers+0x696>
 68e:	0c00 0009      	cmpib #9,%d0
 692:	6600 fbfe      	bnew 292 <parse_command_modifiers+0x292>
 696:	4aae 0014      	tstl %fp@(20)
 69a:	6700 0404      	beqw aa0 <parse_command_modifiers+0xaa0>
 69e:	42a7           	clrl %sp@-
 6a0:	42a7           	clrl %sp@-
 6a2:	2f0c           	movel %a4,%sp@-
 6a4:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 6aa:	2d40 ffd8      	movel %d0,%fp@(-40)
 6ae:	2d40 fff0      	movel %d0,%fp@(-16)
 6b2:	4fef 000c      	lea %sp@(12),%sp
 6b6:	6700 fbda      	beqw 292 <parse_command_modifiers+0x292>
 6ba:	206e ffd8      	moveal %fp@(-40),%a0
 6be:	4a10           	tstb %a0@
 6c0:	6700 fbd0      	beqw 292 <parse_command_modifiers+0x292>
 6c4:	276e ffd8 0008 	movel %fp@(-40),%a3@(8)
 6ca:	6000 f9de      	braw aa <parse_command_modifiers+0xaa>
 6ce:	2e0b           	movel %a3,%d7
 6d0:	5087           	addql #8,%d7
 6d2:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 6d6:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 6da:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 6e0:	2f07           	movel %d7,%sp@-
 6e2:	49f9 0000 0000 	lea 0 <parse_command_modifiers>,%a4
 6e8:	4e94           	jsr %a4@
 6ea:	4fef 0010      	lea %sp@(16),%sp
 6ee:	4a80           	tstl %d0
 6f0:	6700 0216      	beqw 908 <parse_command_modifiers+0x908>
 6f4:	7010           	moveq #16,%d0
 6f6:	206e 0010      	moveal %fp@(16),%a0
 6fa:	8190           	orl %d0,%a0@
 6fc:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 702:	6000 f9a6      	braw aa <parse_command_modifiers+0xaa>
 706:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 70a:	4878 0006      	pea 6 <parse_command_modifiers+0x6>
 70e:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 714:	486b 0008      	pea %a3@(8)
 718:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 71e:	4fef 0010      	lea %sp@(16),%sp
 722:	4a80           	tstl %d0
 724:	6700 fb6c      	beqw 292 <parse_command_modifiers+0x292>
 728:	7040           	moveq #64,%d0
 72a:	206e 0010      	moveal %fp@(16),%a0
 72e:	81a8 0004      	orl %d0,%a0@(4)
 732:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 738:	6000 f970      	braw aa <parse_command_modifiers+0xaa>
 73c:	2e0b           	movel %a3,%d7
 73e:	5087           	addql #8,%d7
 740:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 744:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 748:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 74e:	2f07           	movel %d7,%sp@-
 750:	49f9 0000 0000 	lea 0 <parse_command_modifiers>,%a4
 756:	4e94           	jsr %a4@
 758:	4fef 0010      	lea %sp@(16),%sp
 75c:	4a80           	tstl %d0
 75e:	6700 026c      	beqw 9cc <parse_command_modifiers+0x9cc>
 762:	206e 0010      	moveal %fp@(16),%a0
 766:	0068 0200 0002 	oriw #512,%a0@(2)
 76c:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 772:	6000 f936      	braw aa <parse_command_modifiers+0xaa>
 776:	2e0b           	movel %a3,%d7
 778:	5087           	addql #8,%d7
 77a:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 77e:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 782:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 788:	2f07           	movel %d7,%sp@-
 78a:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 790:	4fef 0010      	lea %sp@(16),%sp
 794:	4a80           	tstl %d0
 796:	6700 01ea      	beqw 982 <parse_command_modifiers+0x982>
 79a:	226e 0010      	moveal %fp@(16),%a1
 79e:	0069 0800 0002 	oriw #2048,%a1@(2)
 7a4:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 7aa:	6000 f8fe      	braw aa <parse_command_modifiers+0xaa>
 7ae:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 7b2:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 7b6:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 7bc:	486b 0008      	pea %a3@(8)
 7c0:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 7c6:	4fef 0010      	lea %sp@(16),%sp
 7ca:	4a80           	tstl %d0
 7cc:	6600 0490      	bnew c5e <parse_command_modifiers+0xc5e>
 7d0:	b9eb 0008      	cmpal %a3@(8),%a4
 7d4:	6600 fabc      	bnew 292 <parse_command_modifiers+0x292>
 7d8:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 7dc:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 7e0:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 7e6:	486e fff0      	pea %fp@(-16)
 7ea:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 7f0:	4fef 0010      	lea %sp@(16),%sp
 7f4:	4a80           	tstl %d0
 7f6:	6700 fa9a      	beqw 292 <parse_command_modifiers+0x292>
 7fa:	2d6e fff0 ffd8 	movel %fp@(-16),%fp@(-40)
 800:	226e ffd8      	moveal %fp@(-40),%a1
 804:	1011           	moveb %a1@,%d0
 806:	6700 fa8a      	beqw 292 <parse_command_modifiers+0x292>
 80a:	0280 0000 00ff 	andil #255,%d0
 810:	2f00           	movel %d0,%sp@-
 812:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 818:	588f           	addql #4,%sp
 81a:	4a80           	tstl %d0
 81c:	6600 fa74      	bnew 292 <parse_command_modifiers+0x292>
 820:	276e ffd8 0008 	movel %fp@(-40),%a3@(8)
 826:	7020           	moveq #32,%d0
 828:	206e 0010      	moveal %fp@(16),%a0
 82c:	8190           	orl %d0,%a0@
 82e:	6000 f87a      	braw aa <parse_command_modifiers+0xaa>
 832:	2e0b           	movel %a3,%d7
 834:	5087           	addql #8,%d7
 836:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 83a:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 83e:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 844:	2f07           	movel %d7,%sp@-
 846:	49f9 0000 0000 	lea 0 <parse_command_modifiers>,%a4
 84c:	4e94           	jsr %a4@
 84e:	4fef 0010      	lea %sp@(16),%sp
 852:	4a80           	tstl %d0
 854:	6700 01c2      	beqw a18 <parse_command_modifiers+0xa18>
 858:	7001           	moveq #1,%d0
 85a:	206e 0010      	moveal %fp@(16),%a0
 85e:	8190           	orl %d0,%a0@
 860:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 866:	6000 f842      	braw aa <parse_command_modifiers+0xaa>
 86a:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 86e:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 872:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 878:	486e fff0      	pea %fp@(-16)
 87c:	49f9 0000 0000 	lea 0 <parse_command_modifiers>,%a4
 882:	4e94           	jsr %a4@
 884:	4fef 0010      	lea %sp@(16),%sp
 888:	4a80           	tstl %d0
 88a:	6700 03e6      	beqw c72 <parse_command_modifiers+0xc72>
 88e:	4aae 0014      	tstl %fp@(20)
 892:	6664           	bnes 8f8 <parse_command_modifiers+0x8f8>
 894:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 898:	42a7           	clrl %sp@-
 89a:	42a7           	clrl %sp@-
 89c:	2f2b 001c      	movel %a3@(28),%sp@-
 8a0:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 8a4:	486b 0008      	pea %a3@(8)
 8a8:	2f0b           	movel %a3,%sp@-
 8aa:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 8b0:	4fef 001c      	lea %sp@(28),%sp
 8b4:	0c80 7fff ffff 	cmpil #2147483647,%d0
 8ba:	6700 0474      	beqw d30 <parse_command_modifiers+0xd30>
 8be:	4a80           	tstl %d0
 8c0:	6d1c           	blts 8de <parse_command_modifiers+0x8de>
 8c2:	2079 0000 0000 	moveal 0 <parse_command_modifiers>,%a0
 8c8:	7200           	moveq #0,%d1
 8ca:	b0fc 0000      	cmpaw #0,%a0
 8ce:	670a           	beqs 8da <parse_command_modifiers+0x8da>
 8d0:	5281           	addql #1,%d1
 8d2:	2050           	moveal %a0@,%a0
 8d4:	b0fc 0000      	cmpaw #0,%a0
 8d8:	66f6           	bnes 8d0 <parse_command_modifiers+0x8d0>
 8da:	b280           	cmpl %d0,%d1
 8dc:	6c10           	bges 8ee <parse_command_modifiers+0x8ee>
 8de:	206e 000c      	moveal %fp@(12),%a0
 8e2:	20bc 0000 0000 	movel #0,%a0@
 8e8:	7000           	moveq #0,%d0
 8ea:	6000 f838      	braw 124 <parse_command_modifiers+0x124>
 8ee:	5280           	addql #1,%d0
 8f0:	226e 0010      	moveal %fp@(16),%a1
 8f4:	2340 0008      	movel %d0,%a1@(8)
 8f8:	2d6e fff0 ffd8 	movel %fp@(-16),%fp@(-40)
 8fe:	276e ffd8 0008 	movel %fp@(-40),%a3@(8)
 904:	6000 f7a4      	braw aa <parse_command_modifiers+0xaa>
 908:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 90c:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 910:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 916:	2f07           	movel %d7,%sp@-
 918:	4e94           	jsr %a4@
 91a:	4fef 0010      	lea %sp@(16),%sp
 91e:	4a80           	tstl %d0
 920:	6700 f970      	beqw 292 <parse_command_modifiers+0x292>
 924:	226e 0010      	moveal %fp@(16),%a1
 928:	0069 2000 0002 	oriw #8192,%a1@(2)
 92e:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 934:	6000 f774      	braw aa <parse_command_modifiers+0xaa>
 938:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 93c:	4878 0004      	pea 4 <parse_command_modifiers+0x4>
 940:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 946:	2f07           	movel %d7,%sp@-
 948:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 94e:	4fef 0010      	lea %sp@(16),%sp
 952:	4a80           	tstl %d0
 954:	6700 01e4      	beqw b3a <parse_command_modifiers+0xb3a>
 958:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 95e:	2f2e ffd8      	movel %fp@(-40),%sp@-
 962:	2f0c           	movel %a4,%sp@-
 964:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 96a:	508f           	addql #8,%sp
 96c:	4a80           	tstl %d0
 96e:	6700 0368      	beqw cd8 <parse_command_modifiers+0xcd8>
 972:	226e 000c      	moveal %fp@(12),%a1
 976:	22bc 0000 0000 	movel #0,%a1@
 97c:	7000           	moveq #0,%d0
 97e:	6000 f7a4      	braw 124 <parse_command_modifiers+0x124>
 982:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 986:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 98a:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 990:	2f07           	movel %d7,%sp@-
 992:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 998:	4fef 0010      	lea %sp@(16),%sp
 99c:	4a80           	tstl %d0
 99e:	6700 01e8      	beqw b88 <parse_command_modifiers+0xb88>
 9a2:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 9a8:	2f2e ffd8      	movel %fp@(-40),%sp@-
 9ac:	2f0c           	movel %a4,%sp@-
 9ae:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 9b4:	508f           	addql #8,%sp
 9b6:	4a80           	tstl %d0
 9b8:	6700 0332      	beqw cec <parse_command_modifiers+0xcec>
 9bc:	206e 000c      	moveal %fp@(12),%a0
 9c0:	20bc 0000 0000 	movel #0,%a0@
 9c6:	7000           	moveq #0,%d0
 9c8:	6000 f75a      	braw 124 <parse_command_modifiers+0x124>
 9cc:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 9d0:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 9d4:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 9da:	2f07           	movel %d7,%sp@-
 9dc:	4e94           	jsr %a4@
 9de:	4fef 0010      	lea %sp@(16),%sp
 9e2:	4a80           	tstl %d0
 9e4:	6600 012e      	bnew b14 <parse_command_modifiers+0xb14>
 9e8:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 9ec:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 9f0:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 9f6:	2f07           	movel %d7,%sp@-
 9f8:	4e94           	jsr %a4@
 9fa:	4fef 0010      	lea %sp@(16),%sp
 9fe:	4a80           	tstl %d0
 a00:	6700 02fe      	beqw d00 <parse_command_modifiers+0xd00>
 a04:	206e 0010      	moveal %fp@(16),%a0
 a08:	0068 1000 0002 	oriw #4096,%a0@(2)
 a0e:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 a14:	6000 f694      	braw aa <parse_command_modifiers+0xaa>
 a18:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 a1c:	4878 0003      	pea 3 <parse_command_modifiers+0x3>
 a20:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 a26:	2f07           	movel %d7,%sp@-
 a28:	4e94           	jsr %a4@
 a2a:	4fef 0010      	lea %sp@(16),%sp
 a2e:	4a80           	tstl %d0
 a30:	6700 f860      	beqw 292 <parse_command_modifiers+0x292>
 a34:	7002           	moveq #2,%d0
 a36:	206e 0010      	moveal %fp@(16),%a0
 a3a:	8190           	orl %d0,%a0@
 a3c:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 a42:	226e ffd8      	moveal %fp@(-40),%a1
 a46:	0c11 0021      	cmpib #33,%a1@
 a4a:	6600 f65e      	bnew aa <parse_command_modifiers+0xaa>
 a4e:	1029 ffff      	moveb %a1@(-1),%d0
 a52:	0c00 0020      	cmpib #32,%d0
 a56:	6700 f652      	beqw aa <parse_command_modifiers+0xaa>
 a5a:	0c00 0009      	cmpib #9,%d0
 a5e:	6700 f64a      	beqw aa <parse_command_modifiers+0xaa>
 a62:	4869 0001      	pea %a1@(1)
 a66:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 a6c:	2d40 ffd8      	movel %d0,%fp@(-40)
 a70:	2740 0008      	movel %d0,%a3@(8)
 a74:	7004           	moveq #4,%d0
 a76:	206e 0010      	moveal %fp@(16),%a0
 a7a:	8190           	orl %d0,%a0@
 a7c:	588f           	addql #4,%sp
 a7e:	6000 f62a      	braw aa <parse_command_modifiers+0xaa>
 a82:	0c07 0021      	cmpib #33,%d7
 a86:	6700 0134      	beqw bbc <parse_command_modifiers+0xbbc>
 a8a:	4a84           	tstl %d4
 a8c:	6700 fc08      	beqw 696 <parse_command_modifiers+0x696>
 a90:	102c ffff      	moveb %a4@(-1),%d0
 a94:	0c00 0020      	cmpib #32,%d0
 a98:	6600 fbf4      	bnew 68e <parse_command_modifiers+0x68e>
 a9c:	6000 fbf8      	braw 696 <parse_command_modifiers+0x696>
 aa0:	486e fffc      	pea %fp@(-4)
 aa4:	486e fff8      	pea %fp@(-8)
 aa8:	42a7           	clrl %sp@-
 aaa:	486e fff4      	pea %fp@(-12)
 aae:	2f0c           	movel %a4,%sp@-
 ab0:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 ab6:	2d40 ffd8      	movel %d0,%fp@(-40)
 aba:	2d40 fff0      	movel %d0,%fp@(-16)
 abe:	4fef 0014      	lea %sp@(20),%sp
 ac2:	6700 f7ce      	beqw 292 <parse_command_modifiers+0x292>
 ac6:	2240           	moveal %d0,%a1
 ac8:	4a11           	tstb %a1@
 aca:	6700 f7c6      	beqw 292 <parse_command_modifiers+0x292>
 ace:	226e 0010      	moveal %fp@(16),%a1
 ad2:	2f29 000c      	movel %a1@(12),%sp@-
 ad6:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 adc:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 ae0:	2f2e fff4      	movel %fp@(-12),%sp@-
 ae4:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 aea:	206e 0010      	moveal %fp@(16),%a0
 aee:	2140 000c      	movel %d0,%a0@(12)
 af2:	4fef 000c      	lea %sp@(12),%sp
 af6:	6700 f79a      	beqw 292 <parse_command_modifiers+0x292>
 afa:	226e fff8      	moveal %fp@(-8),%a1
 afe:	b2fc 0000      	cmpaw #0,%a1
 b02:	6700 fbc0      	beqw 6c4 <parse_command_modifiers+0x6c4>
 b06:	12ae ffff      	moveb %fp@(-1),%a1@
 b0a:	276e ffd8 0008 	movel %fp@(-40),%a3@(8)
 b10:	6000 f598      	braw aa <parse_command_modifiers+0xaa>
 b14:	226e 0010      	moveal %fp@(16),%a1
 b18:	0069 0100 0002 	oriw #256,%a1@(2)
 b1e:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 b24:	6000 f584      	braw aa <parse_command_modifiers+0xaa>
 b28:	7040           	moveq #64,%d0
 b2a:	206e 0010      	moveal %fp@(16),%a0
 b2e:	8190           	orl %d0,%a0@
 b30:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 b36:	6000 f572      	braw aa <parse_command_modifiers+0xaa>
 b3a:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 b3e:	4878 0004      	pea 4 <parse_command_modifiers+0x4>
 b42:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 b48:	486e fff0      	pea %fp@(-16)
 b4c:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 b52:	4fef 0010      	lea %sp@(16),%sp
 b56:	4a80           	tstl %d0
 b58:	6700 f738      	beqw 292 <parse_command_modifiers+0x292>
 b5c:	206b 0008      	moveal %a3@(8),%a0
 b60:	7000           	moveq #0,%d0
 b62:	1010           	moveb %a0@,%d0
 b64:	2f00           	movel %d0,%sp@-
 b66:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 b6c:	588f           	addql #4,%sp
 b6e:	4a80           	tstl %d0
 b70:	6600 01e0      	bnew d52 <parse_command_modifiers+0xd52>
 b74:	7002           	moveq #2,%d0
 b76:	226e 0010      	moveal %fp@(16),%a1
 b7a:	2340 006c      	movel %d0,%a1@(108)
 b7e:	2d6e fff0 ffd8 	movel %fp@(-16),%fp@(-40)
 b84:	6000 fd78      	braw 8fe <parse_command_modifiers+0x8fe>
 b88:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 b8c:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 b90:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 b96:	2f07           	movel %d7,%sp@-
 b98:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 b9e:	4fef 0010      	lea %sp@(16),%sp
 ba2:	4a80           	tstl %d0
 ba4:	6700 f6ec      	beqw 292 <parse_command_modifiers+0x292>
 ba8:	206e 0010      	moveal %fp@(16),%a0
 bac:	0068 0080 0006 	oriw #128,%a0@(6)
 bb2:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 bb8:	6000 f4f0      	braw aa <parse_command_modifiers+0xaa>
 bbc:	7001           	moveq #1,%d0
 bbe:	206e 0010      	moveal %fp@(16),%a0
 bc2:	2140 0068      	movel %d0,%a0@(104)
 bc6:	486c 0001      	pea %a4@(1)
 bca:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 bd0:	2840           	moveal %d0,%a4
 bd2:	2d40 fff0      	movel %d0,%fp@(-16)
 bd6:	1014           	moveb %a4@,%d0
 bd8:	588f           	addql #4,%sp
 bda:	6700 f6b6      	beqw 292 <parse_command_modifiers+0x292>
 bde:	0280 0000 00ff 	andil #255,%d0
 be4:	2f00           	movel %d0,%sp@-
 be6:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 bec:	588f           	addql #4,%sp
 bee:	4a80           	tstl %d0
 bf0:	6600 f6a0      	bnew 292 <parse_command_modifiers+0x292>
 bf4:	4a84           	tstl %d4
 bf6:	6700 fa9e      	beqw 696 <parse_command_modifiers+0x696>
 bfa:	6000 fe94      	braw a90 <parse_command_modifiers+0xa90>
 bfe:	4aae ffe8      	tstl %fp@(-24)
 c02:	6600 f81c      	bnew 420 <parse_command_modifiers+0x420>
 c06:	277c 0000 0000 	movel #0,%a3@(8)
 c0c:	0008 
 c0e:	7001           	moveq #1,%d0
 c10:	6000 f6e0      	braw 2f2 <parse_command_modifiers+0x2f2>
 c14:	4aa8 0008      	tstl %a0@(8)
 c18:	6600 f76c      	bnew 386 <parse_command_modifiers+0x386>
 c1c:	4aa8 000c      	tstl %a0@(12)
 c20:	6700 f76e      	beqw 390 <parse_command_modifiers+0x390>
 c24:	226e 000c      	moveal %fp@(12),%a1
 c28:	22bc 0000 0000 	movel #0,%a1@
 c2e:	6000 f760      	braw 390 <parse_command_modifiers+0x390>
 c32:	4aa8 0008      	tstl %a0@(8)
 c36:	6600 f4e0      	bnew 118 <parse_command_modifiers+0x118>
 c3a:	4aa8 000c      	tstl %a0@(12)
 c3e:	6700 f4e2      	beqw 122 <parse_command_modifiers+0x122>
 c42:	226e 000c      	moveal %fp@(12),%a1
 c46:	22bc 0000 0000 	movel #0,%a1@
 c4c:	6000 f4d4      	braw 122 <parse_command_modifiers+0x122>
 c50:	277c 0000 0000 	movel #0,%a3@(8)
 c56:	0008 
 c58:	7001           	moveq #1,%d0
 c5a:	6000 f696      	braw 2f2 <parse_command_modifiers+0x2f2>
 c5e:	7004           	moveq #4,%d0
 c60:	206e 0010      	moveal %fp@(16),%a0
 c64:	81a8 0004      	orl %d0,%a0@(4)
 c68:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 c6e:	6000 f43a      	braw aa <parse_command_modifiers+0xaa>
 c72:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 c76:	4878 0002      	pea 2 <parse_command_modifiers+0x2>
 c7a:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 c80:	486b 0008      	pea %a3@(8)
 c84:	4e94           	jsr %a4@
 c86:	4fef 0010      	lea %sp@(16),%sp
 c8a:	4a80           	tstl %d0
 c8c:	6700 f604      	beqw 292 <parse_command_modifiers+0x292>
 c90:	7008           	moveq #8,%d0
 c92:	206e 0010      	moveal %fp@(16),%a0
 c96:	81a8 0004      	orl %d0,%a0@(4)
 c9a:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 ca0:	6000 f408      	braw aa <parse_command_modifiers+0xaa>
 ca4:	206e ffd8      	moveal %fp@(-40),%a0
 ca8:	5288           	addql #1,%a0
 caa:	2748 0004      	movel %a0,%a3@(4)
 cae:	7000           	moveq #0,%d0
 cb0:	6000 f472      	braw 124 <parse_command_modifiers+0x124>
 cb4:	0c80 0000 0000 	cmpil #0,%d0
 cba:	6600 f7e0      	bnew 49c <parse_command_modifiers+0x49c>
 cbe:	2479 0000 0000 	moveal 0 <parse_command_modifiers>,%a2
 cc4:	2279 0000 0000 	moveal 0 <parse_command_modifiers>,%a1
 cca:	246a 001c      	moveal %a2@(28),%a2
 cce:	b5d1           	cmpal %a1@,%a2
 cd0:	6c00 f406      	bgew d8 <parse_command_modifiers+0xd8>
 cd4:	6000 f72e      	braw 404 <parse_command_modifiers+0x404>
 cd8:	206e 0010      	moveal %fp@(16),%a0
 cdc:	2010           	movel %a0@,%d0
 cde:	0240 7fff      	andiw #32767,%d0
 ce2:	0040 4000      	oriw #16384,%d0
 ce6:	2080           	movel %d0,%a0@
 ce8:	6000 f3c0      	braw aa <parse_command_modifiers+0xaa>
 cec:	226e 0010      	moveal %fp@(16),%a1
 cf0:	2011           	movel %a1@,%d0
 cf2:	0240 bfff      	andiw #-16385,%d0
 cf6:	0040 8000      	oriw #-32768,%d0
 cfa:	2280           	movel %d0,%a1@
 cfc:	6000 f3ac      	braw aa <parse_command_modifiers+0xaa>
 d00:	4878 0001      	pea 1 <parse_command_modifiers+0x1>
 d04:	4878 0005      	pea 5 <parse_command_modifiers+0x5>
 d08:	4879 0000 0000 	pea 0 <parse_command_modifiers>
 d0e:	2f07           	movel %d7,%sp@-
 d10:	4e94           	jsr %a4@
 d12:	4fef 0010      	lea %sp@(16),%sp
 d16:	4a80           	tstl %d0
 d18:	6700 f578      	beqw 292 <parse_command_modifiers+0x292>
 d1c:	226e 0010      	moveal %fp@(16),%a1
 d20:	0069 0400 0002 	oriw #1024,%a1@(2)
 d26:	2d6b 0008 ffd8 	movel %a3@(8),%fp@(-40)
 d2c:	6000 f37c      	braw aa <parse_command_modifiers+0xaa>
 d30:	2f39 0000 0000 	movel 0 <parse_command_modifiers>,%sp@-
 d36:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 d3c:	5280           	addql #1,%d0
 d3e:	226e 0010      	moveal %fp@(16),%a1
 d42:	2340 0008      	movel %d0,%a1@(8)
 d46:	588f           	addql #4,%sp
 d48:	2d6e fff0 ffd8 	movel %fp@(-16),%fp@(-40)
 d4e:	6000 fbae      	braw 8fe <parse_command_modifiers+0x8fe>
 d52:	2f2b 0008      	movel %a3@(8),%sp@-
 d56:	4eb9 0000 0000 	jsr 0 <parse_command_modifiers>
 d5c:	5280           	addql #1,%d0
 d5e:	588f           	addql #4,%sp
 d60:	226e 0010      	moveal %fp@(16),%a1
 d64:	2340 006c      	movel %d0,%a1@(108)
 d68:	6000 fe14      	braw b7e <parse_command_modifiers+0xb7e>

Disassembly of section .text.find_nextcmd:

00000000 <find_nextcmd>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	1210           	moveb %a0@,%d1
   6:	0c01 007c      	cmpib #124,%d1
   a:	6714           	beqs 20 <find_nextcmd+0x20>
   c:	0c01 000a      	cmpib #10,%d1
  10:	670e           	beqs 20 <find_nextcmd+0x20>
  12:	4a01           	tstb %d1
  14:	6710           	beqs 26 <find_nextcmd+0x26>
  16:	5288           	addql #1,%a0
  18:	1210           	moveb %a0@,%d1
  1a:	0c01 007c      	cmpib #124,%d1
  1e:	66ec           	bnes c <find_nextcmd+0xc>
  20:	2008           	movel %a0,%d0
  22:	5280           	addql #1,%d0
  24:	4e75           	rts
  26:	7000           	moveq #0,%d0
  28:	4e75           	rts

Disassembly of section .text.check_nextcmd:

00000000 <check_nextcmd>:
   0:	2f2f 0004      	movel %sp@(4),%sp@-
   4:	4eb9 0000 0000 	jsr 0 <check_nextcmd>
   a:	2040           	moveal %d0,%a0
   c:	1010           	moveb %a0@,%d0
   e:	588f           	addql #4,%sp
  10:	0c00 007c      	cmpib #124,%d0
  14:	6706           	beqs 1c <check_nextcmd+0x1c>
  16:	0c00 000a      	cmpib #10,%d0
  1a:	6606           	bnes 22 <check_nextcmd+0x22>
  1c:	2008           	movel %a0,%d0
  1e:	5280           	addql #1,%d0
  20:	4e75           	rts
  22:	7000           	moveq #0,%d0
  24:	4e75           	rts

Disassembly of section .text.set_nextcmd:

00000000 <set_nextcmd>:
   0:	48e7 101c      	moveml %d3/%a3-%a5,%sp@-
   4:	2a6f 0014      	moveal %sp@(20),%a5
   8:	262f 0018      	movel %sp@(24),%d3
   c:	2f03           	movel %d3,%sp@-
   e:	49f9 0000 0000 	lea 0 <set_nextcmd>,%a4
  14:	4e94           	jsr %a4@
  16:	2640           	moveal %d0,%a3
  18:	588f           	addql #4,%sp
  1a:	2039 0000 0000 	movel 0 <set_nextcmd>,%d0
  20:	0cb9 000f 423f 	cmpil #999999,0 <set_nextcmd>
  26:	0000 0000 
  2a:	6738           	beqs 64 <set_nextcmd+0x64>
  2c:	0800 000e      	btst #14,%d0
  30:	6632           	bnes 64 <set_nextcmd+0x64>
  32:	2f0b           	movel %a3,%sp@-
  34:	4e94           	jsr %a4@
  36:	2040           	moveal %d0,%a0
  38:	1010           	moveb %a0@,%d0
  3a:	588f           	addql #4,%sp
  3c:	0c00 007c      	cmpib #124,%d0
  40:	6706           	beqs 48 <set_nextcmd+0x48>
  42:	0c00 000a      	cmpib #10,%d0
  46:	663c           	bnes 84 <set_nextcmd+0x84>
  48:	4aad 0004      	tstl %a5@(4)
  4c:	6746           	beqs 94 <set_nextcmd+0x94>
  4e:	2f43 0018      	movel %d3,%sp@(24)
  52:	2f7c 0000 0000 	movel #0,%sp@(20)
  58:	0014 
  5a:	4cdf 3808      	moveml %sp@+,%d3/%a3-%a5
  5e:	4ef9 0000 0000 	jmp 0 <set_nextcmd>
  64:	4a40           	tstw %d0
  66:	6bca           	bmis 32 <set_nextcmd+0x32>
  68:	0c13 0023      	cmpib #35,%a3@
  6c:	66c4           	bnes 32 <set_nextcmd+0x32>
  6e:	4878 000a      	pea a <set_nextcmd+0xa>
  72:	2f0b           	movel %a3,%sp@-
  74:	4eb9 0000 0000 	jsr 0 <set_nextcmd>
  7a:	508f           	addql #8,%sp
  7c:	4a80           	tstl %d0
  7e:	67b2           	beqs 32 <set_nextcmd+0x32>
  80:	2640           	moveal %d0,%a3
  82:	60ae           	bras 32 <set_nextcmd+0x32>
  84:	206d 0004      	moveal %a5@(4),%a0
  88:	b0fc 0000      	cmpaw #0,%a0
  8c:	6708           	beqs 96 <set_nextcmd+0x96>
  8e:	4cdf 3808      	moveml %sp@+,%d3/%a3-%a5
  92:	4e75           	rts
  94:	5288           	addql #1,%a0
  96:	2b48 0004      	movel %a0,%a5@(4)
  9a:	4cdf 3808      	moveml %sp@+,%d3/%a3-%a5
  9e:	4e75           	rts

Disassembly of section .text.ex_wincmd:

00000000 <ex_wincmd>:
   0:	48e7 1810      	moveml %d3-%d4/%a3,%sp@-
   4:	266f 0010      	moveal %sp@(16),%a3
   8:	2053           	moveal %a3@,%a0
   a:	1010           	moveb %a0@,%d0
   c:	0c00 0067      	cmpib #103,%d0
  10:	6700 00a6      	beqw b8 <ex_wincmd+0xb8>
  14:	0c00 0007      	cmpib #7,%d0
  18:	6700 009e      	beqw b8 <ex_wincmd+0xb8>
  1c:	2608           	movel %a0,%d3
  1e:	5283           	addql #1,%d3
  20:	7800           	moveq #0,%d4
  22:	2f03           	movel %d3,%sp@-
  24:	2f0b           	movel %a3,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <ex_wincmd>
  2c:	2f03           	movel %d3,%sp@-
  2e:	4eb9 0000 0000 	jsr 0 <ex_wincmd>
  34:	2040           	moveal %d0,%a0
  36:	1010           	moveb %a0@,%d0
  38:	4fef 000c      	lea %sp@(12),%sp
  3c:	672e           	beqs 6c <ex_wincmd+0x6c>
  3e:	0280 0000 00ff 	andil #255,%d0
  44:	2239 0000 0000 	movel 0 <ex_wincmd>,%d1
  4a:	0cb9 000f 423f 	cmpil #999999,0 <ex_wincmd>
  50:	0000 0000 
  54:	6706           	beqs 5c <ex_wincmd+0x5c>
  56:	0801 000e      	btst #14,%d1
  5a:	6770           	beqs cc <ex_wincmd+0xcc>
  5c:	4a41           	tstw %d1
  5e:	6b6c           	bmis cc <ex_wincmd+0xcc>
  60:	7223           	moveq #35,%d1
  62:	b280           	cmpl %d0,%d1
  64:	6706           	beqs 6c <ex_wincmd+0x6c>
  66:	4aab 0004      	tstl %a3@(4)
  6a:	6764           	beqs d0 <ex_wincmd+0xd0>
  6c:	202b 001c      	movel %a3@(28),%d0
  70:	6640           	bnes b2 <ex_wincmd+0xb2>
  72:	23f9 0000 0000 	movel 0 <ex_wincmd>,0 <ex_wincmd>
  78:	0000 0000 
  7c:	23f9 0000 0000 	movel 0 <ex_wincmd>,0 <ex_wincmd>
  82:	0000 0000 
  86:	4aab 0024      	tstl %a3@(36)
  8a:	6f04           	bles 90 <ex_wincmd+0x90>
  8c:	202b 002c      	movel %a3@(44),%d0
  90:	2f04           	movel %d4,%sp@-
  92:	2f00           	movel %d0,%sp@-
  94:	2053           	moveal %a3@,%a0
  96:	7000           	moveq #0,%d0
  98:	1010           	moveb %a0@,%d0
  9a:	2f00           	movel %d0,%sp@-
  9c:	4eb9 0000 0000 	jsr 0 <ex_wincmd>
  a2:	42b9 0000 0000 	clrl 0 <ex_wincmd>
  a8:	42b9 0000 0000 	clrl 0 <ex_wincmd>
  ae:	4fef 000c      	lea %sp@(12),%sp
  b2:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  b6:	4e75           	rts
  b8:	1828 0001      	moveb %a0@(1),%d4
  bc:	6712           	beqs d0 <ex_wincmd+0xd0>
  be:	0284 0000 00ff 	andil #255,%d4
  c4:	2608           	movel %a0,%d3
  c6:	5483           	addql #2,%d3
  c8:	6000 ff58      	braw 22 <ex_wincmd+0x22>
  cc:	7222           	moveq #34,%d1
  ce:	6092           	bras 62 <ex_wincmd+0x62>
  d0:	2f7c 0000 0000 	movel #0,%sp@(16)
  d6:	0010 
  d8:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  dc:	4ef9 0000 0000 	jmp 0 <ex_wincmd>

Disassembly of section .text.ex_findpat:

00000000 <ex_findpat>:
   0:	48e7 1f1c      	moveml %d3-%d7/%a3-%a5,%sp@-
   4:	266f 0024      	moveal %sp@(36),%a3
   8:	222b 0014      	movel %a3@(20),%d1
   c:	2001           	movel %d1,%d0
   e:	d081           	addl %d1,%d0
  10:	d080           	addl %d0,%d0
  12:	d081           	addl %d1,%d0
  14:	d080           	addl %d0,%d0
  16:	d080           	addl %d0,%d0
  18:	41f9 0000 0000 	lea 0 <ex_findpat>,%a0
  1e:	2070 0800      	moveal %a0@(0,%d0:l),%a0
  22:	1028 0002      	moveb %a0@(2),%d0
  26:	0c00 0069      	cmpib #105,%d0
  2a:	6700 00fa      	beqw 126 <ex_findpat+0x126>
  2e:	0c00 0075      	cmpib #117,%d0
  32:	6700 0094      	beqw c8 <ex_findpat+0xc8>
  36:	0c00 0065      	cmpib #101,%d0
  3a:	6600 00f0      	bnew 12c <ex_findpat+0x12c>
  3e:	0c10 0070      	cmpib #112,%a0@
  42:	6700 0084      	beqw c8 <ex_findpat+0xc8>
  46:	7a01           	moveq #1,%d5
  48:	2053           	moveal %a3@,%a0
  4a:	7000           	moveq #0,%d0
  4c:	1010           	moveb %a0@,%d0
  4e:	2f00           	movel %d0,%sp@-
  50:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  56:	588f           	addql #4,%sp
  58:	4a80           	tstl %d0
  5a:	6600 0082      	bnew de <ex_findpat+0xde>
  5e:	2053           	moveal %a3@,%a0
  60:	7801           	moveq #1,%d4
  62:	0c10 002f      	cmpib #47,%a0@
  66:	6700 0096      	beqw fe <ex_findpat+0xfe>
  6a:	7c01           	moveq #1,%d6
  6c:	4aab 001c      	tstl %a3@(28)
  70:	6650           	bnes c2 <ex_findpat+0xc2>
  72:	262b 0020      	movel %a3@(32),%d3
  76:	2a6b 002c      	moveal %a3@(44),%a5
  7a:	286b 0028      	moveal %a3@(40),%a4
  7e:	206b 0008      	moveal %a3@(8),%a0
  82:	0c10 0064      	cmpib #100,%a0@
  86:	6700 00f2      	beqw 17a <ex_findpat+0x17a>
  8a:	7e01           	moveq #1,%d7
  8c:	2653           	moveal %a3@,%a3
  8e:	2f0b           	movel %a3,%sp@-
  90:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  96:	4297           	clrl %sp@
  98:	2f03           	movel %d3,%sp@-
  9a:	2f0d           	movel %a5,%sp@-
  9c:	2f0c           	movel %a4,%sp@-
  9e:	2f05           	movel %d5,%sp@-
  a0:	2f04           	movel %d4,%sp@-
  a2:	2f07           	movel %d7,%sp@-
  a4:	4a83           	tstl %d3
  a6:	57c3           	seq %d3
  a8:	4883           	extw %d3
  aa:	48c3           	extl %d3
  ac:	4483           	negl %d3
  ae:	2f03           	movel %d3,%sp@-
  b0:	2f06           	movel %d6,%sp@-
  b2:	2f00           	movel %d0,%sp@-
  b4:	42a7           	clrl %sp@-
  b6:	2f0b           	movel %a3,%sp@-
  b8:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  be:	4fef 0030      	lea %sp@(48),%sp
  c2:	4cdf 38f8      	moveml %sp@+,%d3-%d7/%a3-%a5
  c6:	4e75           	rts
  c8:	7a02           	moveq #2,%d5
  ca:	2053           	moveal %a3@,%a0
  cc:	7000           	moveq #0,%d0
  ce:	1010           	moveb %a0@,%d0
  d0:	2f00           	movel %d0,%sp@-
  d2:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  d8:	588f           	addql #4,%sp
  da:	4a80           	tstl %d0
  dc:	6780           	beqs 5e <ex_findpat+0x5e>
  de:	2f0b           	movel %a3,%sp@-
  e0:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  e6:	2800           	movel %d0,%d4
  e8:	2f13           	movel %a3@,%sp@-
  ea:	4eb9 0000 0000 	jsr 0 <ex_findpat>
  f0:	2040           	moveal %d0,%a0
  f2:	2680           	movel %d0,%a3@
  f4:	508f           	addql #8,%sp
  f6:	0c10 002f      	cmpib #47,%a0@
  fa:	6600 ff6e      	bnew 6a <ex_findpat+0x6a>
  fe:	5288           	addql #1,%a0
 100:	2688           	movel %a0,%a3@
 102:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 108:	2f00           	movel %d0,%sp@-
 10a:	4878 002f      	pea 2f <ex_findpat+0x2f>
 10e:	2f13           	movel %a3@,%sp@-
 110:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 116:	2040           	moveal %d0,%a0
 118:	4fef 000c      	lea %sp@(12),%sp
 11c:	4a10           	tstb %a0@
 11e:	6612           	bnes 132 <ex_findpat+0x132>
 120:	7c00           	moveq #0,%d6
 122:	6000 ff48      	braw 6c <ex_findpat+0x6c>
 126:	7a04           	moveq #4,%d5
 128:	6000 ff1e      	braw 48 <ex_findpat+0x48>
 12c:	7a03           	moveq #3,%d5
 12e:	6000 ff18      	braw 48 <ex_findpat+0x48>
 132:	4218           	clrb %a0@+
 134:	2f08           	movel %a0,%sp@-
 136:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 13c:	2600           	movel %d0,%d3
 13e:	2f00           	movel %d0,%sp@-
 140:	2f13           	movel %a3@,%sp@-
 142:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 148:	4fef 000c      	lea %sp@(12),%sp
 14c:	4a80           	tstl %d0
 14e:	6666           	bnes 1b6 <ex_findpat+0x1b6>
 150:	2f03           	movel %d3,%sp@-
 152:	4879 0000 0000 	pea 0 <ex_findpat>
 158:	4878 01e0      	pea 1e0 <ex_findpat+0x1e0>
 15c:	4879 0000 0000 	pea 0 <ex_findpat>
 162:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 168:	277c 0000 0000 	movel #0,%a3@(104)
 16e:	0068 
 170:	4fef 0010      	lea %sp@(16),%sp
 174:	7c00           	moveq #0,%d6
 176:	6000 fef4      	braw 6c <ex_findpat+0x6c>
 17a:	7e02           	moveq #2,%d7
 17c:	2653           	moveal %a3@,%a3
 17e:	2f0b           	movel %a3,%sp@-
 180:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 186:	4297           	clrl %sp@
 188:	2f03           	movel %d3,%sp@-
 18a:	2f0d           	movel %a5,%sp@-
 18c:	2f0c           	movel %a4,%sp@-
 18e:	2f05           	movel %d5,%sp@-
 190:	2f04           	movel %d4,%sp@-
 192:	2f07           	movel %d7,%sp@-
 194:	4a83           	tstl %d3
 196:	57c3           	seq %d3
 198:	4883           	extw %d3
 19a:	48c3           	extl %d3
 19c:	4483           	negl %d3
 19e:	2f03           	movel %d3,%sp@-
 1a0:	2f06           	movel %d6,%sp@-
 1a2:	2f00           	movel %d0,%sp@-
 1a4:	42a7           	clrl %sp@-
 1a6:	2f0b           	movel %a3,%sp@-
 1a8:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 1ae:	4fef 0030      	lea %sp@(48),%sp
 1b2:	6000 ff0e      	braw c2 <ex_findpat+0xc2>
 1b6:	2f03           	movel %d3,%sp@-
 1b8:	2f0b           	movel %a3,%sp@-
 1ba:	4eb9 0000 0000 	jsr 0 <ex_findpat>
 1c0:	508f           	addql #8,%sp
 1c2:	7c00           	moveq #0,%d6
 1c4:	6000 fea6      	braw 6c <ex_findpat+0x6c>

Disassembly of section .text.ex_psearch:

00000000 <ex_psearch>:
   0:	23f9 0000 0000 	movel 0 <ex_psearch>,0 <ex_psearch>
   6:	0000 0000 
   a:	2f2f 0004      	movel %sp@(4),%sp@-
   e:	4eb9 0000 0000 	jsr 0 <ex_psearch>
  14:	42b9 0000 0000 	clrl 0 <ex_psearch>
  1a:	588f           	addql #4,%sp
  1c:	4e75           	rts

Disassembly of section .text.separate_nextcmd:

00000000 <separate_nextcmd>:
   0:	4e56 fffc      	linkw %fp,#-4
   4:	48e7 1e1c      	moveml %d3-%d6/%a3-%a5,%sp@-
   8:	2a6e 0008      	moveal %fp@(8),%a5
   c:	262e 000c      	movel %fp@(12),%d3
  10:	2039 0000 0000 	movel 0 <separate_nextcmd>,%d0
  16:	0cb9 000f 423f 	cmpil #999999,0 <separate_nextcmd>
  1c:	0000 0000 
  20:	6700 00e2      	beqw 104 <separate_nextcmd+0x104>
  24:	2800           	movel %d0,%d4
  26:	0284 0000 4000 	andil #16384,%d4
  2c:	0800 000e      	btst #14,%d0
  30:	6600 00d2      	bnew 104 <separate_nextcmd+0x104>
  34:	2f0d           	movel %a5,%sp@-
  36:	4eb9 0000 0000 	jsr 0 <separate_nextcmd>
  3c:	2640           	moveal %d0,%a3
  3e:	2d40 fffc      	movel %d0,%fp@(-4)
  42:	1013           	moveb %a3@,%d0
  44:	588f           	addql #4,%sp
  46:	6700 00a8      	beqw f0 <separate_nextcmd+0xf0>
  4a:	2c3c 0000 0000 	movel #0,%d6
  50:	2a3c 0000 0000 	movel #0,%d5
  56:	0c00 0016      	cmpib #22,%d0
  5a:	6700 012e      	beqw 18a <separate_nextcmd+0x18a>
  5e:	0c00 0060      	cmpib #96,%d0
  62:	6700 00f8      	beqw 15c <separate_nextcmd+0x15c>
  66:	0c00 0022      	cmpib #34,%d0
  6a:	6600 0180      	bnew 1ec <separate_nextcmd+0x1ec>
  6e:	4a84           	tstl %d4
  70:	6600 00f4      	bnew 166 <separate_nextcmd+0x166>
  74:	082d 0003 001a 	btst #3,%a5@(26)
  7a:	6600 00ea      	bnew 166 <separate_nextcmd+0x166>
  7e:	202d 0014      	movel %a5@(20),%d0
  82:	72fb           	moveq #-5,%d1
  84:	c280           	andl %d0,%d1
  86:	0c81 0000 024b 	cmpil #587,%d1
  8c:	6700 01fc      	beqw 28a <separate_nextcmd+0x28a>
  90:	0c80 0000 0185 	cmpil #389,%d0
  96:	660a           	bnes a2 <separate_nextcmd+0xa2>
  98:	2015           	movel %a5@,%d0
  9a:	5280           	addql #1,%d0
  9c:	b08b           	cmpl %a3,%d0
  9e:	6700 022a      	beqw 2ca <separate_nextcmd+0x2ca>
  a2:	4878 0062      	pea 62 <separate_nextcmd+0x62>
  a6:	2f39 0000 0000 	movel 0 <separate_nextcmd>,%sp@-
  ac:	4eb9 0000 0000 	jsr 0 <separate_nextcmd>
  b2:	508f           	addql #8,%sp
  b4:	286e fffc      	moveal %fp@(-4),%a4
  b8:	4a80           	tstl %d0
  ba:	670a           	beqs c6 <separate_nextcmd+0xc6>
  bc:	082d 0005 001a 	btst #5,%a5@(26)
  c2:	6600 01e8      	bnew 2ac <separate_nextcmd+0x2ac>
  c6:	0c2c 005c ffff 	cmpib #92,%a4@(-1)
  cc:	6600 01de      	bnew 2ac <separate_nextcmd+0x2ac>
  d0:	4a83           	tstl %d3
  d2:	6744           	beqs 118 <separate_nextcmd+0x118>
  d4:	2f0c           	movel %a4,%sp@-
  d6:	2079 0000 0000 	moveal 0 <separate_nextcmd>,%a0
  dc:	4e90           	jsr %a0@
  de:	266e fffc      	moveal %fp@(-4),%a3
  e2:	d7c0           	addal %d0,%a3
  e4:	2d4b fffc      	movel %a3,%fp@(-4)
  e8:	1013           	moveb %a3@,%d0
  ea:	588f           	addql #4,%sp
  ec:	6600 ff68      	bnew 56 <separate_nextcmd+0x56>
  f0:	082d 0003 001a 	btst #3,%a5@(26)
  f6:	6700 01a0      	beqw 298 <separate_nextcmd+0x298>
  fa:	4cee 3878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a5
 100:	4e5e           	unlk %fp
 102:	4e75           	rts
 104:	0280 0000 8000 	andil #32768,%d0
 10a:	57c0           	seq %d0
 10c:	4880           	extw %d0
 10e:	48c0           	extl %d0
 110:	2800           	movel %d0,%d4
 112:	4484           	negl %d4
 114:	6000 ff1e      	braw 34 <separate_nextcmd+0x34>
 118:	2f0c           	movel %a4,%sp@-
 11a:	2046           	moveal %d6,%a0
 11c:	4e90           	jsr %a0@
 11e:	588f           	addql #4,%sp
 120:	2040           	moveal %d0,%a0
 122:	4868 0001      	pea %a0@(1)
 126:	2f0c           	movel %a4,%sp@-
 128:	486c ffff      	pea %a4@(-1)
 12c:	2045           	moveal %d5,%a0
 12e:	4e90           	jsr %a0@
 130:	286e fffc      	moveal %fp@(-4),%a4
 134:	538c           	subql #1,%a4
 136:	2d4c fffc      	movel %a4,%fp@(-4)
 13a:	4fef 000c      	lea %sp@(12),%sp
 13e:	2f0c           	movel %a4,%sp@-
 140:	2079 0000 0000 	moveal 0 <separate_nextcmd>,%a0
 146:	4e90           	jsr %a0@
 148:	266e fffc      	moveal %fp@(-4),%a3
 14c:	d7c0           	addal %d0,%a3
 14e:	2d4b fffc      	movel %a3,%fp@(-4)
 152:	1013           	moveb %a3@,%d0
 154:	588f           	addql #4,%sp
 156:	6600 fefe      	bnew 56 <separate_nextcmd+0x56>
 15a:	6094           	bras f0 <separate_nextcmd+0xf0>
 15c:	0c2b 003d 0001 	cmpib #61,%a3@(1)
 162:	6700 00ea      	beqw 24e <separate_nextcmd+0x24e>
 166:	286e fffc      	moveal %fp@(-4),%a4
 16a:	2f0c           	movel %a4,%sp@-
 16c:	2079 0000 0000 	moveal 0 <separate_nextcmd>,%a0
 172:	4e90           	jsr %a0@
 174:	266e fffc      	moveal %fp@(-4),%a3
 178:	d7c0           	addal %d0,%a3
 17a:	2d4b fffc      	movel %a3,%fp@(-4)
 17e:	1013           	moveb %a3@,%d0
 180:	588f           	addql #4,%sp
 182:	6600 fed2      	bnew 56 <separate_nextcmd+0x56>
 186:	6000 ff68      	braw f0 <separate_nextcmd+0xf0>
 18a:	49eb 0001      	lea %a3@(1),%a4
 18e:	202d 0018      	movel %a5@(24),%d0
 192:	0280 0000 2008 	andil #8200,%d0
 198:	8083           	orl %d3,%d0
 19a:	6644           	bnes 1e0 <separate_nextcmd+0x1e0>
 19c:	2f0c           	movel %a4,%sp@-
 19e:	2046           	moveal %d6,%a0
 1a0:	4e90           	jsr %a0@
 1a2:	588f           	addql #4,%sp
 1a4:	2040           	moveal %d0,%a0
 1a6:	4868 0001      	pea %a0@(1)
 1aa:	2f0c           	movel %a4,%sp@-
 1ac:	2f0b           	movel %a3,%sp@-
 1ae:	2045           	moveal %d5,%a0
 1b0:	4e90           	jsr %a0@
 1b2:	286e fffc      	moveal %fp@(-4),%a4
 1b6:	4fef 000c      	lea %sp@(12),%sp
 1ba:	4a14           	tstb %a4@
 1bc:	6700 ff32      	beqw f0 <separate_nextcmd+0xf0>
 1c0:	2f0c           	movel %a4,%sp@-
 1c2:	2079 0000 0000 	moveal 0 <separate_nextcmd>,%a0
 1c8:	4e90           	jsr %a0@
 1ca:	266e fffc      	moveal %fp@(-4),%a3
 1ce:	d7c0           	addal %d0,%a3
 1d0:	2d4b fffc      	movel %a3,%fp@(-4)
 1d4:	1013           	moveb %a3@,%d0
 1d6:	588f           	addql #4,%sp
 1d8:	6600 fe7c      	bnew 56 <separate_nextcmd+0x56>
 1dc:	6000 ff12      	braw f0 <separate_nextcmd+0xf0>
 1e0:	2d4c fffc      	movel %a4,%fp@(-4)
 1e4:	4a14           	tstb %a4@
 1e6:	66d8           	bnes 1c0 <separate_nextcmd+0x1c0>
 1e8:	6000 ff06      	braw f0 <separate_nextcmd+0xf0>
 1ec:	0c00 0023      	cmpib #35,%d0
 1f0:	6634           	bnes 226 <separate_nextcmd+0x226>
 1f2:	4a84           	tstl %d4
 1f4:	6700 ff70      	beqw 166 <separate_nextcmd+0x166>
 1f8:	082d 0003 001a 	btst #3,%a5@(26)
 1fe:	6600 ff66      	bnew 166 <separate_nextcmd+0x166>
 202:	b7ed 0008      	cmpal %a5@(8),%a3
 206:	6300 ff5e      	blsw 166 <separate_nextcmd+0x166>
 20a:	102b ffff      	moveb %a3@(-1),%d0
 20e:	0c00 0020      	cmpib #32,%d0
 212:	6700 fe8e      	beqw a2 <separate_nextcmd+0xa2>
 216:	0c00 0009      	cmpib #9,%d0
 21a:	6700 fe86      	beqw a2 <separate_nextcmd+0xa2>
 21e:	286e fffc      	moveal %fp@(-4),%a4
 222:	6000 ff46      	braw 16a <separate_nextcmd+0x16a>
 226:	0c00 007c      	cmpib #124,%d0
 22a:	664e           	bnes 27a <separate_nextcmd+0x27a>
 22c:	202d 0014      	movel %a5@(20),%d0
 230:	6700 ff34      	beqw 166 <separate_nextcmd+0x166>
 234:	722d           	moveq #45,%d1
 236:	b280           	cmpl %d0,%d1
 238:	6700 ff2c      	beqw 166 <separate_nextcmd+0x166>
 23c:	0c80 0000 00c9 	cmpil #201,%d0
 242:	6600 fe5e      	bnew a2 <separate_nextcmd+0xa2>
 246:	286e fffc      	moveal %fp@(-4),%a4
 24a:	6000 ff1e      	braw 16a <separate_nextcmd+0x16a>
 24e:	082d 0003 001b 	btst #3,%a5@(27)
 254:	6700 ff10      	beqw 166 <separate_nextcmd+0x166>
 258:	548b           	addql #2,%a3
 25a:	2d4b fffc      	movel %a3,%fp@(-4)
 25e:	42a7           	clrl %sp@-
 260:	486e fffc      	pea %fp@(-4)
 264:	4eb9 0000 0000 	jsr 0 <separate_nextcmd>
 26a:	286e fffc      	moveal %fp@(-4),%a4
 26e:	508f           	addql #8,%sp
 270:	4a14           	tstb %a4@
 272:	6600 ff4c      	bnew 1c0 <separate_nextcmd+0x1c0>
 276:	6000 fe78      	braw f0 <separate_nextcmd+0xf0>
 27a:	0c00 000a      	cmpib #10,%d0
 27e:	6700 fe22      	beqw a2 <separate_nextcmd+0xa2>
 282:	286e fffc      	moveal %fp@(-4),%a4
 286:	6000 fee2      	braw 16a <separate_nextcmd+0x16a>
 28a:	b7d5           	cmpal %a5@,%a3
 28c:	6600 fe14      	bnew a2 <separate_nextcmd+0xa2>
 290:	286e fffc      	moveal %fp@(-4),%a4
 294:	6000 fed4      	braw 16a <separate_nextcmd+0x16a>
 298:	2f15           	movel %a5@,%sp@-
 29a:	4eb9 0000 0000 	jsr 0 <separate_nextcmd>
 2a0:	588f           	addql #4,%sp
 2a2:	4cee 3878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a5
 2a8:	4e5e           	unlk %fp
 2aa:	4e75           	rts
 2ac:	2f0c           	movel %a4,%sp@-
 2ae:	2f0d           	movel %a5,%sp@-
 2b0:	4eb9 0000 0000 	jsr 0 <separate_nextcmd>
 2b6:	206e fffc      	moveal %fp@(-4),%a0
 2ba:	4210           	clrb %a0@
 2bc:	508f           	addql #8,%sp
 2be:	082d 0003 001a 	btst #3,%a5@(26)
 2c4:	6600 fe34      	bnew fa <separate_nextcmd+0xfa>
 2c8:	60ce           	bras 298 <separate_nextcmd+0x298>
 2ca:	0c2b 0040 ffff 	cmpib #64,%a3@(-1)
 2d0:	6600 fdd0      	bnew a2 <separate_nextcmd+0xa2>
 2d4:	286e fffc      	moveal %fp@(-4),%a4
 2d8:	6000 fe90      	braw 16a <separate_nextcmd+0x16a>

Disassembly of section .text.get_command_name:

00000000 <get_command_name>:
   0:	222f 0008      	movel %sp@(8),%d1
   4:	0c81 0000 0257 	cmpil #599,%d1
   a:	6e30           	bgts 3c <get_command_name+0x3c>
   c:	2001           	movel %d1,%d0
   e:	d081           	addl %d1,%d0
  10:	d080           	addl %d0,%d0
  12:	d081           	addl %d1,%d0
  14:	d080           	addl %d0,%d0
  16:	d080           	addl %d0,%d0
  18:	41f9 0000 0000 	lea 0 <get_command_name>,%a0
  1e:	2030 0800      	movel %a0@(0,%d0:l),%d0
  22:	2040           	moveal %d0,%a0
  24:	1210           	moveb %a0@,%d1
  26:	0c01 007b      	cmpib #123,%d1
  2a:	6708           	beqs 34 <get_command_name+0x34>
  2c:	0c01 007d      	cmpib #125,%d1
  30:	6702           	beqs 34 <get_command_name+0x34>
  32:	4e75           	rts
  34:	203c 0000 0000 	movel #0,%d0
  3a:	4e75           	rts
  3c:	2f41 0004      	movel %d1,%sp@(4)
  40:	4ef9 0000 0000 	jmp 0 <get_command_name>

Disassembly of section .text.not_exiting:

00000000 <not_exiting>:
   0:	23ef 0004 0000 	movel %sp@(4),0 <not_exiting>
   6:	0000 
   8:	7002           	moveq #2,%d0
   a:	2f40 0004      	movel %d0,%sp@(4)
   e:	4ef9 0000 0000 	jmp 0 <not_exiting>

Disassembly of section .text.before_quit_autocmds:

00000000 <before_quit_autocmds>:
   0:	48e7 101e      	moveml %d3/%a3-%fp,%sp@-
   4:	266f 0018      	moveal %sp@(24),%a3
   8:	2f2b 0004      	movel %a3@(4),%sp@-
   c:	42a7           	clrl %sp@-
   e:	42a7           	clrl %sp@-
  10:	42a7           	clrl %sp@-
  12:	4878 004e      	pea 4e <before_quit_autocmds+0x4e>
  16:	4bf9 0000 0000 	lea 0 <before_quit_autocmds>,%a5
  1c:	4e95           	jsr %a5@
  1e:	2f0b           	movel %a3,%sp@-
  20:	49f9 0000 0000 	lea 0 <before_quit_autocmds>,%a4
  26:	4e94           	jsr %a4@
  28:	4fef 0018      	lea %sp@(24),%sp
  2c:	4a80           	tstl %d0
  2e:	660a           	bnes 3a <before_quit_autocmds+0x3a>
  30:	7601           	moveq #1,%d3
  32:	2003           	movel %d3,%d0
  34:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  38:	4e75           	rts
  3a:	4df9 0000 0000 	lea 0 <before_quit_autocmds>,%fp
  40:	4e96           	jsr %fp@
  42:	2600           	movel %d0,%d3
  44:	66ea           	bnes 30 <before_quit_autocmds+0x30>
  46:	206b 0004      	moveal %a3@(4),%a0
  4a:	7001           	moveq #1,%d0
  4c:	b0a8 004c      	cmpl %a0@(76),%d0
  50:	6770           	beqs c2 <before_quit_autocmds+0xc2>
  52:	4aaf 001c      	tstl %sp@(28)
  56:	6746           	beqs 9e <before_quit_autocmds+0x9e>
  58:	2f39 0000 0000 	movel 0 <before_quit_autocmds>,%sp@-
  5e:	42a7           	clrl %sp@-
  60:	42a7           	clrl %sp@-
  62:	42a7           	clrl %sp@-
  64:	4878 002b      	pea 2b <before_quit_autocmds+0x2b>
  68:	4e95           	jsr %a5@
  6a:	2f0b           	movel %a3,%sp@-
  6c:	4e94           	jsr %a4@
  6e:	4fef 0018      	lea %sp@(24),%sp
  72:	4a80           	tstl %d0
  74:	67ba           	beqs 30 <before_quit_autocmds+0x30>
  76:	4e96           	jsr %fp@
  78:	4a80           	tstl %d0
  7a:	66b4           	bnes 30 <before_quit_autocmds+0x30>
  7c:	2079 0000 0000 	moveal 0 <before_quit_autocmds>,%a0
  82:	7001           	moveq #1,%d0
  84:	b0a8 004c      	cmpl %a0@(76),%d0
  88:	66a8           	bnes 32 <before_quit_autocmds+0x32>
  8a:	4aa8 0054      	tstl %a0@(84)
  8e:	5ec3           	sgt %d3
  90:	4883           	extw %d3
  92:	48c3           	extl %d3
  94:	4483           	negl %d3
  96:	2003           	movel %d3,%d0
  98:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  9c:	4e75           	rts
  9e:	2f2f 0020      	movel %sp@(32),%sp@-
  a2:	42a7           	clrl %sp@-
  a4:	4eb9 0000 0000 	jsr 0 <before_quit_autocmds>
  aa:	508f           	addql #8,%sp
  ac:	5380           	subql #1,%d0
  ae:	6682           	bnes 32 <before_quit_autocmds+0x32>
  b0:	4eb9 0000 0000 	jsr 0 <before_quit_autocmds>
  b6:	4a80           	tstl %d0
  b8:	669e           	bnes 58 <before_quit_autocmds+0x58>
  ba:	2003           	movel %d3,%d0
  bc:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  c0:	4e75           	rts
  c2:	4aa8 0054      	tstl %a0@(84)
  c6:	6e00 ff68      	bgtw 30 <before_quit_autocmds+0x30>
  ca:	4aaf 001c      	tstl %sp@(28)
  ce:	67ce           	beqs 9e <before_quit_autocmds+0x9e>
  d0:	6086           	bras 58 <before_quit_autocmds+0x58>

Disassembly of section .text.ex_exit:

00000000 <ex_exit>:
   0:	48e7 1018      	moveml %d3/%a3-%a4,%sp@-
   4:	266f 0010      	moveal %sp@(16),%a3
   8:	42a7           	clrl %sp@-
   a:	2f0b           	movel %a3,%sp@-
   c:	4eb9 0000 0000 	jsr 0 <ex_exit>
  12:	508f           	addql #8,%sp
  14:	4a80           	tstl %d0
  16:	6710           	beqs 28 <ex_exit+0x28>
  18:	4ab9 0000 0000 	tstl 0 <ex_exit>
  1e:	670e           	beqs 2e <ex_exit+0x2e>
  20:	7003           	moveq #3,%d0
  22:	23c0 0000 0000 	movel %d0,0 <ex_exit>
  28:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  2c:	4e75           	rts
  2e:	4eb9 0000 0000 	jsr 0 <ex_exit>
  34:	4a80           	tstl %d0
  36:	6600 00e6      	bnew 11e <ex_exit+0x11e>
  3a:	2639 0000 0000 	movel 0 <ex_exit>,%d3
  40:	2f2b 0020      	movel %a3@(32),%sp@-
  44:	42a7           	clrl %sp@-
  46:	49f9 0000 0000 	lea 0 <ex_exit>,%a4
  4c:	4e94           	jsr %a4@
  4e:	508f           	addql #8,%sp
  50:	5380           	subql #1,%d0
  52:	6700 00d4      	beqw 128 <ex_exit+0x128>
  56:	0cab 0000 0238 	cmpil #568,%a3@(20)
  5c:	0014 
  5e:	670a           	beqs 6a <ex_exit+0x6a>
  60:	4eb9 0000 0000 	jsr 0 <ex_exit>
  66:	4a80           	tstl %d0
  68:	6724           	beqs 8e <ex_exit+0x8e>
  6a:	2f0b           	movel %a3,%sp@-
  6c:	4eb9 0000 0000 	jsr 0 <ex_exit>
  72:	588f           	addql #4,%sp
  74:	4a80           	tstl %d0
  76:	6616           	bnes 8e <ex_exit+0x8e>
  78:	23c3 0000 0000 	movel %d3,0 <ex_exit>
  7e:	7202           	moveq #2,%d1
  80:	2f41 0010      	movel %d1,%sp@(16)
  84:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  88:	4ef9 0000 0000 	jmp 0 <ex_exit>
  8e:	2f2b 0020      	movel %a3@(32),%sp@-
  92:	42a7           	clrl %sp@-
  94:	2f39 0000 0000 	movel 0 <ex_exit>,%sp@-
  9a:	4eb9 0000 0000 	jsr 0 <ex_exit>
  a0:	4fef 000c      	lea %sp@(12),%sp
  a4:	4a80           	tstl %d0
  a6:	66d0           	bnes 78 <ex_exit+0x78>
  a8:	2f2b 0020      	movel %a3@(32),%sp@-
  ac:	4878 0001      	pea 1 <ex_exit+0x1>
  b0:	4e94           	jsr %a4@
  b2:	508f           	addql #8,%sp
  b4:	4a80           	tstl %d0
  b6:	67c0           	beqs 78 <ex_exit+0x78>
  b8:	49f9 0000 0000 	lea 0 <ex_exit>,%a4
  be:	4e94           	jsr %a4@
  c0:	4a80           	tstl %d0
  c2:	6712           	beqs d6 <ex_exit+0xd6>
  c4:	42a7           	clrl %sp@-
  c6:	2f2b 0020      	movel %a3@(32),%sp@-
  ca:	4eb9 0000 0000 	jsr 0 <ex_exit>
  d0:	508f           	addql #8,%sp
  d2:	4a80           	tstl %d0
  d4:	66a2           	bnes 78 <ex_exit+0x78>
  d6:	4e94           	jsr %a4@
  d8:	4a80           	tstl %d0
  da:	6670           	bnes 14c <ex_exit+0x14c>
  dc:	23c3 0000 0000 	movel %d3,0 <ex_exit>
  e2:	4878 0002      	pea 2 <ex_exit+0x2>
  e6:	4eb9 0000 0000 	jsr 0 <ex_exit>
  ec:	2079 0000 0000 	moveal 0 <ex_exit>,%a0
  f2:	2f28 0004      	movel %a0@(4),%sp@-
  f6:	4eb9 0000 0000 	jsr 0 <ex_exit>
  fc:	4a80           	tstl %d0
  fe:	57c0           	seq %d0
 100:	4880           	extw %d0
 102:	48c0           	extl %d0
 104:	4480           	negl %d0
 106:	2f00           	movel %d0,%sp@-
 108:	2f39 0000 0000 	movel 0 <ex_exit>,%sp@-
 10e:	4eb9 0000 0000 	jsr 0 <ex_exit>
 114:	4fef 0010      	lea %sp@(16),%sp
 118:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
 11c:	4e75           	rts
 11e:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
 122:	4ef9 0000 0000 	jmp 0 <ex_exit>
 128:	4eb9 0000 0000 	jsr 0 <ex_exit>
 12e:	4a80           	tstl %d0
 130:	6700 ff24      	beqw 56 <ex_exit+0x56>
 134:	7001           	moveq #1,%d0
 136:	23c0 0000 0000 	movel %d0,0 <ex_exit>
 13c:	0cab 0000 0238 	cmpil #568,%a3@(20)
 142:	0014 
 144:	6600 ff1a      	bnew 60 <ex_exit+0x60>
 148:	6000 ff20      	braw 6a <ex_exit+0x6a>
 14c:	42a7           	clrl %sp@-
 14e:	4eb9 0000 0000 	jsr 0 <ex_exit>
 154:	588f           	addql #4,%sp
 156:	23c3 0000 0000 	movel %d3,0 <ex_exit>
 15c:	4878 0002      	pea 2 <ex_exit+0x2>
 160:	4eb9 0000 0000 	jsr 0 <ex_exit>
 166:	2079 0000 0000 	moveal 0 <ex_exit>,%a0
 16c:	2f28 0004      	movel %a0@(4),%sp@-
 170:	4eb9 0000 0000 	jsr 0 <ex_exit>
 176:	4a80           	tstl %d0
 178:	57c0           	seq %d0
 17a:	4880           	extw %d0
 17c:	48c0           	extl %d0
 17e:	4480           	negl %d0
 180:	2f00           	movel %d0,%sp@-
 182:	2f39 0000 0000 	movel 0 <ex_exit>,%sp@-
 188:	4eb9 0000 0000 	jsr 0 <ex_exit>
 18e:	4fef 0010      	lea %sp@(16),%sp
 192:	6084           	bras 118 <ex_exit+0x118>

Disassembly of section .text.ex_quit:

00000000 <ex_quit>:
   0:	48e7 101e      	moveml %d3/%a3-%fp,%sp@-
   4:	286f 0018      	moveal %sp@(24),%a4
   8:	4ab9 0000 0000 	tstl 0 <ex_quit>
   e:	670e           	beqs 1e <ex_quit+0x1e>
  10:	7003           	moveq #3,%d0
  12:	23c0 0000 0000 	movel %d0,0 <ex_quit>
  18:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  1c:	4e75           	rts
  1e:	4eb9 0000 0000 	jsr 0 <ex_quit>
  24:	4a80           	tstl %d0
  26:	6600 015a      	bnew 182 <ex_quit+0x182>
  2a:	4aac 0024      	tstl %a4@(36)
  2e:	6f00 013c      	blew 16c <ex_quit+0x16c>
  32:	202c 002c      	movel %a4@(44),%d0
  36:	2079 0000 0000 	moveal 0 <ex_quit>,%a0
  3c:	2648           	moveal %a0,%a3
  3e:	2068 000c      	moveal %a0@(12),%a0
  42:	b0fc 0000      	cmpaw #0,%a0
  46:	6706           	beqs 4e <ex_quit+0x4e>
  48:	5380           	subql #1,%d0
  4a:	4a80           	tstl %d0
  4c:	6eee           	bgts 3c <ex_quit+0x3c>
  4e:	4eb9 0000 0000 	jsr 0 <ex_quit>
  54:	4a80           	tstl %d0
  56:	66c0           	bnes 18 <ex_quit+0x18>
  58:	2f2c 0020      	movel %a4@(32),%sp@-
  5c:	42a7           	clrl %sp@-
  5e:	2f0b           	movel %a3,%sp@-
  60:	4eb9 0000 0000 	jsr 0 <ex_quit>
  66:	4fef 000c      	lea %sp@(12),%sp
  6a:	4a80           	tstl %d0
  6c:	66aa           	bnes 18 <ex_quit+0x18>
  6e:	2639 0000 0000 	movel 0 <ex_quit>,%d3
  74:	2f2c 0020      	movel %a4@(32),%sp@-
  78:	42a7           	clrl %sp@-
  7a:	4bf9 0000 0000 	lea 0 <ex_quit>,%a5
  80:	4e95           	jsr %a5@
  82:	508f           	addql #8,%sp
  84:	5380           	subql #1,%d0
  86:	6700 0104      	beqw 18c <ex_quit+0x18c>
  8a:	2f2b 0004      	movel %a3@(4),%sp@-
  8e:	4df9 0000 0000 	lea 0 <ex_quit>,%fp
  94:	4e96           	jsr %fp@
  96:	588f           	addql #4,%sp
  98:	4a80           	tstl %d0
  9a:	664c           	bnes e8 <ex_quit+0xe8>
  9c:	4aac 0020      	tstl %a4@(32)
  a0:	56c0           	sne %d0
  a2:	4880           	extw %d0
  a4:	48c0           	extl %d0
  a6:	4480           	negl %d0
  a8:	d080           	addl %d0,%d0
  aa:	d080           	addl %d0,%d0
  ac:	4ab9 0000 0000 	tstl 0 <ex_quit>
  b2:	56c1           	sne %d1
  b4:	4881           	extw %d1
  b6:	48c1           	extl %d1
  b8:	4481           	negl %d1
  ba:	8081           	orl %d1,%d0
  bc:	7210           	moveq #16,%d1
  be:	8280           	orl %d0,%d1
  c0:	2f01           	movel %d1,%sp@-
  c2:	2f2b 0004      	movel %a3@(4),%sp@-
  c6:	4eb9 0000 0000 	jsr 0 <ex_quit>
  cc:	508f           	addql #8,%sp
  ce:	4a80           	tstl %d0
  d0:	6716           	beqs e8 <ex_quit+0xe8>
  d2:	23c3 0000 0000 	movel %d3,0 <ex_quit>
  d8:	7002           	moveq #2,%d0
  da:	2f40 0018      	movel %d0,%sp@(24)
  de:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  e2:	4ef9 0000 0000 	jmp 0 <ex_quit>
  e8:	2f2c 0020      	movel %a4@(32),%sp@-
  ec:	4878 0001      	pea 1 <ex_quit+0x1>
  f0:	4e95           	jsr %a5@
  f2:	508f           	addql #8,%sp
  f4:	4a80           	tstl %d0
  f6:	67da           	beqs d2 <ex_quit+0xd2>
  f8:	4bf9 0000 0000 	lea 0 <ex_quit>,%a5
  fe:	4e95           	jsr %a5@
 100:	4a80           	tstl %d0
 102:	6714           	beqs 118 <ex_quit+0x118>
 104:	4878 0001      	pea 1 <ex_quit+0x1>
 108:	2f2c 0020      	movel %a4@(32),%sp@-
 10c:	4eb9 0000 0000 	jsr 0 <ex_quit>
 112:	508f           	addql #8,%sp
 114:	4a80           	tstl %d0
 116:	66ba           	bnes d2 <ex_quit+0xd2>
 118:	4e95           	jsr %a5@
 11a:	4a80           	tstl %d0
 11c:	6714           	beqs 132 <ex_quit+0x132>
 11e:	2239 0000 0000 	movel 0 <ex_quit>,%d1
 124:	b2b9 0000 0000 	cmpl 0 <ex_quit>,%d1
 12a:	6778           	beqs 1a4 <ex_quit+0x1a4>
 12c:	4aac 0024      	tstl %a4@(36)
 130:	6772           	beqs 1a4 <ex_quit+0x1a4>
 132:	23c3 0000 0000 	movel %d3,0 <ex_quit>
 138:	4878 0002      	pea 2 <ex_quit+0x2>
 13c:	4eb9 0000 0000 	jsr 0 <ex_quit>
 142:	2f2b 0004      	movel %a3@(4),%sp@-
 146:	4e96           	jsr %fp@
 148:	508f           	addql #8,%sp
 14a:	4a80           	tstl %d0
 14c:	6762           	beqs 1b0 <ex_quit+0x1b0>
 14e:	4aac 0020      	tstl %a4@(32)
 152:	56c0           	sne %d0
 154:	4880           	extw %d0
 156:	48c0           	extl %d0
 158:	4480           	negl %d0
 15a:	2f00           	movel %d0,%sp@-
 15c:	2f0b           	movel %a3,%sp@-
 15e:	4eb9 0000 0000 	jsr 0 <ex_quit>
 164:	508f           	addql #8,%sp
 166:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
 16a:	4e75           	rts
 16c:	2679 0000 0000 	moveal 0 <ex_quit>,%a3
 172:	4eb9 0000 0000 	jsr 0 <ex_quit>
 178:	4a80           	tstl %d0
 17a:	6600 fe9c      	bnew 18 <ex_quit+0x18>
 17e:	6000 fed8      	braw 58 <ex_quit+0x58>
 182:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
 186:	4ef9 0000 0000 	jmp 0 <ex_quit>
 18c:	4eb9 0000 0000 	jsr 0 <ex_quit>
 192:	4a80           	tstl %d0
 194:	6700 fef4      	beqw 8a <ex_quit+0x8a>
 198:	7001           	moveq #1,%d0
 19a:	23c0 0000 0000 	movel %d0,0 <ex_quit>
 1a0:	6000 fee8      	braw 8a <ex_quit+0x8a>
 1a4:	42a7           	clrl %sp@-
 1a6:	4eb9 0000 0000 	jsr 0 <ex_quit>
 1ac:	588f           	addql #4,%sp
 1ae:	6082           	bras 132 <ex_quit+0x132>
 1b0:	7001           	moveq #1,%d0
 1b2:	2f00           	movel %d0,%sp@-
 1b4:	2f0b           	movel %a3,%sp@-
 1b6:	4eb9 0000 0000 	jsr 0 <ex_quit>
 1bc:	508f           	addql #8,%sp
 1be:	60a6           	bras 166 <ex_quit+0x166>

Disassembly of section .text.before_quit_all:

00000000 <before_quit_all>:
   0:	4ab9 0000 0000 	tstl 0 <before_quit_all>
   6:	6726           	beqs 2e <before_quit_all+0x2e>
   8:	206f 0004      	moveal %sp@(4),%a0
   c:	4aa8 0020      	tstl %a0@(32)
  10:	670e           	beqs 20 <before_quit_all+0x20>
  12:	23fc ffff c603 	movel #-14845,0 <before_quit_all>
  18:	0000 0000 
  1c:	7000           	moveq #0,%d0
  1e:	4e75           	rts
  20:	23fc ffff c503 	movel #-15101,0 <before_quit_all>
  26:	0000 0000 
  2a:	7000           	moveq #0,%d0
  2c:	60f0           	bras 1e <before_quit_all+0x1e>
  2e:	4eb9 0000 0000 	jsr 0 <before_quit_all>
  34:	4a80           	tstl %d0
  36:	6628           	bnes 60 <before_quit_all+0x60>
  38:	206f 0004      	moveal %sp@(4),%a0
  3c:	2f28 0020      	movel %a0@(32),%sp@-
  40:	4878 0001      	pea 1 <before_quit_all+0x1>
  44:	2f39 0000 0000 	movel 0 <before_quit_all>,%sp@-
  4a:	4eb9 0000 0000 	jsr 0 <before_quit_all>
  50:	4fef 000c      	lea %sp@(12),%sp
  54:	4a80           	tstl %d0
  56:	57c0           	seq %d0
  58:	4880           	extw %d0
  5a:	48c0           	extl %d0
  5c:	4480           	negl %d0
  5e:	4e75           	rts
  60:	4eb9 0000 0000 	jsr 0 <before_quit_all>
  66:	7000           	moveq #0,%d0
  68:	60b4           	bras 1e <before_quit_all+0x1e>

Disassembly of section .text.ex_quit_all:

00000000 <ex_quit_all>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	2039 0000 0000 	movel 0 <ex_quit_all>,%d0
   e:	0680 07ff ffff 	addil #134217727,%d0
  14:	eb88           	lsll #5,%d0
  16:	2079 0000 0000 	moveal 0 <ex_quit_all>,%a0
  1c:	d1c0           	addal %d0,%a0
  1e:	2f28 0004      	movel %a0@(4),%sp@-
  22:	2f10           	movel %a0@,%sp@-
  24:	2f2b 0008      	movel %a3@(8),%sp@-
  28:	4879 0000 0000 	pea 0 <ex_quit_all>
  2e:	2079 0000 0000 	moveal 0 <ex_quit_all>,%a0
  34:	2f28 000c      	movel %a0@(12),%sp@-
  38:	4eb9 0000 0000 	jsr 0 <ex_quit_all>
  3e:	2f0b           	movel %a3,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <ex_quit_all>
  46:	4fef 0018      	lea %sp@(24),%sp
  4a:	4a80           	tstl %d0
  4c:	6750           	beqs 9e <ex_quit_all+0x9e>
  4e:	2639 0000 0000 	movel 0 <ex_quit_all>,%d3
  54:	7001           	moveq #1,%d0
  56:	23c0 0000 0000 	movel %d0,0 <ex_quit_all>
  5c:	4aab 0020      	tstl %a3@(32)
  60:	6720           	beqs 82 <ex_quit_all+0x82>
  62:	42a7           	clrl %sp@-
  64:	4eb9 0000 0000 	jsr 0 <ex_quit_all>
  6a:	588f           	addql #4,%sp
  6c:	23c3 0000 0000 	movel %d3,0 <ex_quit_all>
  72:	7002           	moveq #2,%d0
  74:	2f40 000c      	movel %d0,%sp@(12)
  78:	261f           	movel %sp@+,%d3
  7a:	265f           	moveal %sp@+,%a3
  7c:	4ef9 0000 0000 	jmp 0 <ex_quit_all>
  82:	42a7           	clrl %sp@-
  84:	42a7           	clrl %sp@-
  86:	4eb9 0000 0000 	jsr 0 <ex_quit_all>
  8c:	508f           	addql #8,%sp
  8e:	4a80           	tstl %d0
  90:	66da           	bnes 6c <ex_quit_all+0x6c>
  92:	42a7           	clrl %sp@-
  94:	4eb9 0000 0000 	jsr 0 <ex_quit_all>
  9a:	588f           	addql #4,%sp
  9c:	60ce           	bras 6c <ex_quit_all+0x6c>
  9e:	261f           	movel %sp@+,%d3
  a0:	265f           	moveal %sp@+,%a3
  a2:	4e75           	rts

Disassembly of section .text.tabpage_close:

00000000 <tabpage_close>:
   0:	2f0b           	movel %a3,%sp@-
   2:	4878 01e2      	pea 1e2 <tabpage_close+0x1e2>
   6:	4eb9 0000 0000 	jsr 0 <tabpage_close>
   c:	588f           	addql #4,%sp
   e:	4a80           	tstl %d0
  10:	6704           	beqs 16 <tabpage_close+0x16>
  12:	265f           	moveal %sp@+,%a3
  14:	4e75           	rts
  16:	2f39 0000 0000 	movel 0 <tabpage_close>,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <tabpage_close>
  22:	2679 0000 0000 	moveal 0 <tabpage_close>,%a3
  28:	7001           	moveq #1,%d0
  2a:	2740 002c      	movel %d0,%a3@(44)
  2e:	588f           	addql #4,%sp
  30:	2039 0000 0000 	movel 0 <tabpage_close>,%d0
  36:	b0b9 0000 0000 	cmpl 0 <tabpage_close>,%d0
  3c:	672e           	beqs 6c <tabpage_close+0x6c>
  3e:	2f2f 0008      	movel %sp@(8),%sp@-
  42:	4878 0001      	pea 1 <tabpage_close+0x1>
  46:	4eb9 0000 0000 	jsr 0 <tabpage_close>
  4c:	508f           	addql #8,%sp
  4e:	2039 0000 0000 	movel 0 <tabpage_close>,%d0
  54:	b0b9 0000 0000 	cmpl 0 <tabpage_close>,%d0
  5a:	6710           	beqs 6c <tabpage_close+0x6c>
  5c:	b7f9 0000 0000 	cmpal 0 <tabpage_close>,%a3
  62:	66ae           	bnes 12 <tabpage_close+0x12>
  64:	42ab 002c      	clrl %a3@(44)
  68:	265f           	moveal %sp@+,%a3
  6a:	4e75           	rts
  6c:	42a7           	clrl %sp@-
  6e:	2f39 0000 0000 	movel 0 <tabpage_close>,%sp@-
  74:	2f2f 0010      	movel %sp@(16),%sp@-
  78:	4eb9 0000 0000 	jsr 0 <tabpage_close>
  7e:	4fef 000c      	lea %sp@(12),%sp
  82:	b7f9 0000 0000 	cmpal 0 <tabpage_close>,%a3
  88:	6688           	bnes 12 <tabpage_close+0x12>
  8a:	60d8           	bras 64 <tabpage_close+0x64>

Disassembly of section .text.tabpage_close_other:

00000000 <tabpage_close_other>:
   0:	48e7 1c1c      	moveml %d3-%d5/%a3-%a5,%sp@-
   4:	266f 001c      	moveal %sp@(28),%a3
   8:	2a2f 0020      	movel %sp@(32),%d5
   c:	4878 0258      	pea 258 <tabpage_close_other+0x258>
  10:	4eb9 0000 0000 	jsr 0 <tabpage_close_other>
  16:	2600           	movel %d0,%d3
  18:	588f           	addql #4,%sp
  1a:	6706           	beqs 22 <tabpage_close_other+0x22>
  1c:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
  20:	4e75           	rts
  22:	2f0b           	movel %a3,%sp@-
  24:	4eb9 0000 0000 	jsr 0 <tabpage_close_other>
  2a:	7001           	moveq #1,%d0
  2c:	2740 002c      	movel %d0,%a3@(44)
  30:	588f           	addql #4,%sp
  32:	4bf9 0000 0000 	lea 0 <tabpage_close_other>,%a5
  38:	49f9 0000 0000 	lea 0 <tabpage_close_other>,%a4
  3e:	5283           	addql #1,%d3
  40:	0c83 0000 03e8 	cmpil #1000,%d3
  46:	671e           	beqs 66 <tabpage_close_other+0x66>
  48:	282b 0010      	movel %a3@(16),%d4
  4c:	2f0b           	movel %a3,%sp@-
  4e:	2f04           	movel %d4,%sp@-
  50:	2f05           	movel %d5,%sp@-
  52:	4e95           	jsr %a5@
  54:	2f0b           	movel %a3,%sp@-
  56:	4e94           	jsr %a4@
  58:	4fef 0010      	lea %sp@(16),%sp
  5c:	4a80           	tstl %d0
  5e:	6710           	beqs 70 <tabpage_close_other+0x70>
  60:	b8ab 0010      	cmpl %a3@(16),%d4
  64:	66d8           	bnes 3e <tabpage_close_other+0x3e>
  66:	42ab 002c      	clrl %a3@(44)
  6a:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
  6e:	4e75           	rts
  70:	2f39 0000 0000 	movel 0 <tabpage_close_other>,%sp@-
  76:	42a7           	clrl %sp@-
  78:	42a7           	clrl %sp@-
  7a:	42a7           	clrl %sp@-
  7c:	4878 0060      	pea 60 <tabpage_close_other+0x60>
  80:	4eb9 0000 0000 	jsr 0 <tabpage_close_other>
  86:	4fef 0014      	lea %sp@(20),%sp
  8a:	4cdf 3838      	moveml %sp@+,%d3-%d5/%a3-%a5
  8e:	4e75           	rts

Disassembly of section .text.ex_tabonly:

00000000 <ex_tabonly>:
   0:	48e7 101e      	moveml %d3/%a3-%fp,%sp@-
   4:	286f 0018      	moveal %sp@(24),%a4
   8:	4ab9 0000 0000 	tstl 0 <ex_tabonly>
   e:	6600 0084      	bnew 94 <ex_tabonly+0x94>
  12:	2079 0000 0000 	moveal 0 <ex_tabonly>,%a0
  18:	4a90           	tstl %a0@
  1a:	6700 00a6      	beqw c2 <ex_tabonly+0xc2>
  1e:	4878 01eb      	pea 1eb <ex_tabonly+0x1eb>
  22:	4eb9 0000 0000 	jsr 0 <ex_tabonly>
  28:	588f           	addql #4,%sp
  2a:	4a80           	tstl %d0
  2c:	6706           	beqs 34 <ex_tabonly+0x34>
  2e:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  32:	4e75           	rts
  34:	2f0c           	movel %a4,%sp@-
  36:	4eb9 0000 0000 	jsr 0 <ex_tabonly>
  3c:	588f           	addql #4,%sp
  3e:	4aac 0068      	tstl %a4@(104)
  42:	66ea           	bnes 2e <ex_tabonly+0x2e>
  44:	2f00           	movel %d0,%sp@-
  46:	4eb9 0000 0000 	jsr 0 <ex_tabonly>
  4c:	2079 0000 0000 	moveal 0 <ex_tabonly>,%a0
  52:	588f           	addql #4,%sp
  54:	b0fc 0000      	cmpaw #0,%a0
  58:	677a           	beqs d4 <ex_tabonly+0xd4>
  5a:	263c 0000 03e8 	movel #1000,%d3
  60:	4df9 0000 0000 	lea 0 <ex_tabonly>,%fp
  66:	4bf9 0000 0000 	lea 0 <ex_tabonly>,%a5
  6c:	2039 0000 0000 	movel 0 <ex_tabonly>,%d0
  72:	2648           	moveal %a0,%a3
  74:	b0ab 0004      	cmpl %a3@(4),%d0
  78:	662a           	bnes a4 <ex_tabonly+0xa4>
  7a:	2653           	moveal %a3@,%a3
  7c:	b6fc 0000      	cmpaw #0,%a3
  80:	66f2           	bnes 74 <ex_tabonly+0x74>
  82:	4a90           	tstl %a0@
  84:	67a8           	beqs 2e <ex_tabonly+0x2e>
  86:	5383           	subql #1,%d3
  88:	67a4           	beqs 2e <ex_tabonly+0x2e>
  8a:	2039 0000 0000 	movel 0 <ex_tabonly>,%d0
  90:	2648           	moveal %a0,%a3
  92:	60e0           	bras 74 <ex_tabonly+0x74>
  94:	23fc ffff ca03 	movel #-13821,0 <ex_tabonly>
  9a:	0000 0000 
  9e:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  a2:	4e75           	rts
  a4:	2f2c 0020      	movel %a4@(32),%sp@-
  a8:	2f0b           	movel %a3,%sp@-
  aa:	4e96           	jsr %fp@
  ac:	2f0b           	movel %a3,%sp@-
  ae:	4e95           	jsr %a5@
  b0:	4fef 000c      	lea %sp@(12),%sp
  b4:	4a80           	tstl %d0
  b6:	6600 ff76      	bnew 2e <ex_tabonly+0x2e>
  ba:	2079 0000 0000 	moveal 0 <ex_tabonly>,%a0
  c0:	60c0           	bras 82 <ex_tabonly+0x82>
  c2:	2f7c 0000 0000 	movel #0,%sp@(24)
  c8:	0018 
  ca:	4cdf 7808      	moveml %sp@+,%d3/%a3-%fp
  ce:	4ef9 0000 0000 	jmp 0 <ex_tabonly>
  d4:	4ab8 0000      	tstl 0 <ex_tabonly>
  d8:	6700 ff54      	beqw 2e <ex_tabonly+0x2e>
  dc:	263c 0000 03e7 	movel #999,%d3
  e2:	4df9 0000 0000 	lea 0 <ex_tabonly>,%fp
  e8:	4bf9 0000 0000 	lea 0 <ex_tabonly>,%a5
  ee:	6000 ff7c      	braw 6c <ex_tabonly+0x6c>

Disassembly of section .text.ex_tabclose:

00000000 <ex_tabclose>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4ab9 0000 0000 	tstl 0 <ex_tabclose>
   c:	6656           	bnes 64 <ex_tabclose+0x64>
   e:	2079 0000 0000 	moveal 0 <ex_tabclose>,%a0
  14:	4a90           	tstl %a0@
  16:	675a           	beqs 72 <ex_tabclose+0x72>
  18:	4878 01e2      	pea 1e2 <ex_tabclose+0x1e2>
  1c:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  22:	588f           	addql #4,%sp
  24:	4a80           	tstl %d0
  26:	6704           	beqs 2c <ex_tabclose+0x2c>
  28:	265f           	moveal %sp@+,%a3
  2a:	4e75           	rts
  2c:	2f0b           	movel %a3,%sp@-
  2e:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  34:	588f           	addql #4,%sp
  36:	4aab 0068      	tstl %a3@(104)
  3a:	66ec           	bnes 28 <ex_tabclose+0x28>
  3c:	2f00           	movel %d0,%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  44:	588f           	addql #4,%sp
  46:	4a80           	tstl %d0
  48:	675a           	beqs a4 <ex_tabclose+0xa4>
  4a:	b0b9 0000 0000 	cmpl 0 <ex_tabclose>,%d0
  50:	6730           	beqs 82 <ex_tabclose+0x82>
  52:	2f2b 0020      	movel %a3@(32),%sp@-
  56:	2f00           	movel %d0,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  5e:	508f           	addql #8,%sp
  60:	265f           	moveal %sp@+,%a3
  62:	4e75           	rts
  64:	23fc ffff ca03 	movel #-13821,0 <ex_tabclose>
  6a:	0000 0000 
  6e:	265f           	moveal %sp@+,%a3
  70:	4e75           	rts
  72:	2f7c 0000 0000 	movel #0,%sp@(8)
  78:	0008 
  7a:	265f           	moveal %sp@+,%a3
  7c:	4ef9 0000 0000 	jmp 0 <ex_tabclose>
  82:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  88:	4a80           	tstl %d0
  8a:	669c           	bnes 28 <ex_tabclose+0x28>
  8c:	4eb9 0000 0000 	jsr 0 <ex_tabclose>
  92:	4a80           	tstl %d0
  94:	6692           	bnes 28 <ex_tabclose+0x28>
  96:	2f6b 0020 0008 	movel %a3@(32),%sp@(8)
  9c:	265f           	moveal %sp@+,%a3
  9e:	4ef9 0000 0000 	jmp 0 <ex_tabclose>
  a4:	265f           	moveal %sp@+,%a3
  a6:	4ef9 0000 0000 	jmp 0 <ex_tabclose>

Disassembly of section .text.expand_findfunc:

00000000 <expand_findfunc>:
   0:	48e7 1018      	moveml %d3/%a3-%a4,%sp@-
   4:	266f 0018      	moveal %sp@(24),%a3
   8:	286f 001c      	moveal %sp@(28),%a4
   c:	4294           	clrl %a4@
   e:	4293           	clrl %a3@
  10:	4878 0001      	pea 1 <expand_findfunc+0x1>
  14:	2f2f 0018      	movel %sp@(24),%sp@-
  18:	4eb9 0000 0000 	jsr 0 <expand_findfunc>
  1e:	2600           	movel %d0,%d3
  20:	508f           	addql #8,%sp
  22:	673c           	beqs 60 <expand_findfunc+0x60>
  24:	2f00           	movel %d0,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <expand_findfunc>
  2c:	588f           	addql #4,%sp
  2e:	4a80           	tstl %d0
  30:	6724           	beqs 56 <expand_findfunc+0x56>
  32:	2f2f 0010      	movel %sp@(16),%sp@-
  36:	2f0c           	movel %a4,%sp@-
  38:	2f0b           	movel %a3,%sp@-
  3a:	2f03           	movel %d3,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <expand_findfunc>
  42:	2f03           	movel %d3,%sp@-
  44:	4eb9 0000 0000 	jsr 0 <expand_findfunc>
  4a:	4fef 0014      	lea %sp@(20),%sp
  4e:	7001           	moveq #1,%d0
  50:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  54:	4e75           	rts
  56:	2f03           	movel %d3,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <expand_findfunc>
  5e:	588f           	addql #4,%sp
  60:	7000           	moveq #0,%d0
  62:	4cdf 1808      	moveml %sp@+,%d3/%a3-%a4
  66:	4e75           	rts

Disassembly of section .text.did_set_findfunc:

00000000 <did_set_findfunc>:
   0:	2f0b           	movel %a3,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	266f 000c      	moveal %sp@(12),%a3
   8:	082b 0002 000b 	btst #2,%a3@(11)
   e:	6728           	beqs 38 <did_set_findfunc+0x38>
  10:	2079 0000 0000 	moveal 0 <did_set_findfunc>,%a0
  16:	4868 1218      	pea %a0@(4632)
  1a:	2f28 1214      	movel %a0@(4628),%sp@-
  1e:	4eb9 0000 0000 	jsr 0 <did_set_findfunc>
  24:	2600           	movel %d0,%d3
  26:	508f           	addql #8,%sp
  28:	203c 0000 0000 	movel #0,%d0
  2e:	4a83           	tstl %d3
  30:	6644           	bnes 76 <did_set_findfunc+0x76>
  32:	261f           	movel %sp@+,%d3
  34:	265f           	moveal %sp@+,%a3
  36:	4e75           	rts
  38:	4879 0000 0000 	pea 0 <did_set_findfunc>
  3e:	2f39 0000 0000 	movel 0 <did_set_findfunc>,%sp@-
  44:	4eb9 0000 0000 	jsr 0 <did_set_findfunc>
  4a:	2600           	movel %d0,%d3
  4c:	508f           	addql #8,%sp
  4e:	082b 0001 000b 	btst #1,%a3@(11)
  54:	66d2           	bnes 28 <did_set_findfunc+0x28>
  56:	2039 0000 0000 	movel 0 <did_set_findfunc>,%d0
  5c:	0680 0000 1218 	addil #4632,%d0
  62:	2f00           	movel %d0,%sp@-
  64:	4eb9 0000 0000 	jsr 0 <did_set_findfunc>
  6a:	588f           	addql #4,%sp
  6c:	203c 0000 0000 	movel #0,%d0
  72:	4a83           	tstl %d3
  74:	67bc           	beqs 32 <did_set_findfunc+0x32>
  76:	2653           	moveal %a3@,%a3
  78:	2f13           	movel %a3@,%sp@-
  7a:	4eb9 0000 0000 	jsr 0 <did_set_findfunc>
  80:	2600           	movel %d0,%d3
  82:	588f           	addql #4,%sp
  84:	670c           	beqs 92 <did_set_findfunc+0x92>
  86:	2f13           	movel %a3@,%sp@-
  88:	4eb9 0000 0000 	jsr 0 <did_set_findfunc>
  8e:	2683           	movel %d3,%a3@
  90:	588f           	addql #4,%sp
  92:	7000           	moveq #0,%d0
  94:	261f           	movel %sp@+,%d3
  96:	265f           	moveal %sp@+,%a3
  98:	4e75           	rts

Disassembly of section .text.set_ref_in_findfunc:

00000000 <set_ref_in_findfunc>:
   0:	2f2f 0004      	movel %sp@(4),%sp@-
   4:	4879 0000 0000 	pea 0 <set_ref_in_findfunc>
   a:	4eb9 0000 0000 	jsr 0 <set_ref_in_findfunc>
  10:	508f           	addql #8,%sp
  12:	4e75           	rts

Disassembly of section .text.post_chdir:

00000000 <post_chdir>:
   0:	48e7 1810      	moveml %d3-%d4/%a3,%sp@-
   4:	262f 0010      	movel %sp@(16),%d3
   8:	282f 0014      	movel %sp@(20),%d4
   c:	7002           	moveq #2,%d0
   e:	b083           	cmpl %d3,%d0
  10:	6600 00d2      	bnew e4 <post_chdir+0xe4>
  14:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
  1a:	2f28 0322      	movel %a0@(802),%sp@-
  1e:	4eb9 0000 0000 	jsr 0 <post_chdir>
  24:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
  2a:	42a8 0322      	clrl %a0@(802)
  2e:	2028 0326      	movel %a0@(806),%d0
  32:	588f           	addql #4,%sp
  34:	4ab9 0000 0000 	tstl 0 <post_chdir>
  3a:	6778           	beqs b4 <post_chdir+0xb4>
  3c:	4878 0400      	pea 400 <post_chdir+0x400>
  40:	2f39 0000 0000 	movel 0 <post_chdir>,%sp@-
  46:	4eb9 0000 0000 	jsr 0 <post_chdir>
  4c:	508f           	addql #8,%sp
  4e:	7201           	moveq #1,%d1
  50:	b280           	cmpl %d0,%d1
  52:	673e           	beqs 92 <post_chdir+0x92>
  54:	42b9 0000 0000 	clrl 0 <post_chdir>
  5a:	4878 007e      	pea 7e <post_chdir+0x7e>
  5e:	2f39 0000 0000 	movel 0 <post_chdir>,%sp@-
  64:	4eb9 0000 0000 	jsr 0 <post_chdir>
  6a:	508f           	addql #8,%sp
  6c:	4a80           	tstl %d0
  6e:	6712           	beqs 82 <post_chdir+0x82>
  70:	4a84           	tstl %d4
  72:	670e           	beqs 82 <post_chdir+0x82>
  74:	2f44 0010      	movel %d4,%sp@(16)
  78:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  7c:	4ef9 0000 0000 	jmp 0 <post_chdir>
  82:	7001           	moveq #1,%d0
  84:	2f40 0010      	movel %d0,%sp@(16)
  88:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  8c:	4ef9 0000 0000 	jmp 0 <post_chdir>
  92:	2039 0000 0000 	movel 0 <post_chdir>,%d0
  98:	b283           	cmpl %d3,%d1
  9a:	6700 00ae      	beqw 14a <post_chdir+0x14a>
  9e:	2679 0000 0000 	moveal 0 <post_chdir>,%a3
  a4:	2f00           	movel %d0,%sp@-
  a6:	4eb9 0000 0000 	jsr 0 <post_chdir>
  ac:	2740 0322      	movel %d0,%a3@(802)
  b0:	588f           	addql #4,%sp
  b2:	60a0           	bras 54 <post_chdir+0x54>
  b4:	4a80           	tstl %d0
  b6:	6784           	beqs 3c <post_chdir+0x3c>
  b8:	2f00           	movel %d0,%sp@-
  ba:	4eb9 0000 0000 	jsr 0 <post_chdir>
  c0:	23c0 0000 0000 	movel %d0,0 <post_chdir>
  c6:	588f           	addql #4,%sp
  c8:	4878 0400      	pea 400 <post_chdir+0x400>
  cc:	2f39 0000 0000 	movel 0 <post_chdir>,%sp@-
  d2:	4eb9 0000 0000 	jsr 0 <post_chdir>
  d8:	508f           	addql #8,%sp
  da:	7201           	moveq #1,%d1
  dc:	b280           	cmpl %d0,%d1
  de:	6600 ff74      	bnew 54 <post_chdir+0x54>
  e2:	60ae           	bras 92 <post_chdir+0x92>
  e4:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
  ea:	2f28 0030      	movel %a0@(48),%sp@-
  ee:	47f9 0000 0000 	lea 0 <post_chdir>,%a3
  f4:	4e93           	jsr %a3@
  f6:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
  fc:	42a8 0030      	clrl %a0@(48)
 100:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
 106:	2f28 0322      	movel %a0@(802),%sp@-
 10a:	4e93           	jsr %a3@
 10c:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
 112:	42a8 0322      	clrl %a0@(802)
 116:	508f           	addql #8,%sp
 118:	4a83           	tstl %d3
 11a:	6614           	bnes 130 <post_chdir+0x130>
 11c:	2f39 0000 0000 	movel 0 <post_chdir>,%sp@-
 122:	4e93           	jsr %a3@
 124:	42b9 0000 0000 	clrl 0 <post_chdir>
 12a:	588f           	addql #4,%sp
 12c:	6000 ff26      	braw 54 <post_chdir+0x54>
 130:	7201           	moveq #1,%d1
 132:	b283           	cmpl %d3,%d1
 134:	672c           	beqs 162 <post_chdir+0x162>
 136:	2039 0000 0000 	movel 0 <post_chdir>,%d0
 13c:	4ab9 0000 0000 	tstl 0 <post_chdir>
 142:	6600 fef8      	bnew 3c <post_chdir+0x3c>
 146:	6000 ff6c      	braw b4 <post_chdir+0xb4>
 14a:	2679 0000 0000 	moveal 0 <post_chdir>,%a3
 150:	2f00           	movel %d0,%sp@-
 152:	4eb9 0000 0000 	jsr 0 <post_chdir>
 158:	2740 0030      	movel %d0,%a3@(48)
 15c:	588f           	addql #4,%sp
 15e:	6000 fef4      	braw 54 <post_chdir+0x54>
 162:	2079 0000 0000 	moveal 0 <post_chdir>,%a0
 168:	2028 0034      	movel %a0@(52),%d0
 16c:	4ab9 0000 0000 	tstl 0 <post_chdir>
 172:	6600 fec8      	bnew 3c <post_chdir+0x3c>
 176:	6000 ff3c      	braw b4 <post_chdir+0xb4>

Disassembly of section .text.trigger_DirChangedPre:

00000000 <trigger_DirChangedPre>:
   0:	4fef ff5c      	lea %sp@(-164),%sp
   4:	2f04           	movel %d4,%sp@-
   6:	2f03           	movel %d3,%sp@-
   8:	282f 00b4      	movel %sp@(180),%d4
   c:	486f 0008      	pea %sp@(8)
  10:	4eb9 0000 0000 	jsr 0 <trigger_DirChangedPre>
  16:	2600           	movel %d0,%d3
  18:	2f04           	movel %d4,%sp@-
  1a:	4879 0000 0000 	pea 0 <trigger_DirChangedPre>
  20:	2f00           	movel %d0,%sp@-
  22:	4eb9 0000 0000 	jsr 0 <trigger_DirChangedPre>
  28:	2f03           	movel %d3,%sp@-
  2a:	4eb9 0000 0000 	jsr 0 <trigger_DirChangedPre>
  30:	2f39 0000 0000 	movel 0 <trigger_DirChangedPre>,%sp@-
  36:	42a7           	clrl %sp@-
  38:	2f04           	movel %d4,%sp@-
  3a:	2f2f 00d0      	movel %sp@(208),%sp@-
  3e:	4878 0029      	pea 29 <trigger_DirChangedPre+0x29>
  42:	4eb9 0000 0000 	jsr 0 <trigger_DirChangedPre>
  48:	4fef 0028      	lea %sp@(40),%sp
  4c:	486f 0008      	pea %sp@(8)
  50:	2f03           	movel %d3,%sp@-
  52:	4eb9 0000 0000 	jsr 0 <trigger_DirChangedPre>
  58:	508f           	addql #8,%sp
  5a:	261f           	movel %sp@+,%d3
  5c:	281f           	movel %sp@+,%d4
  5e:	4fef 00a4      	lea %sp@(164),%sp
  62:	4e75           	rts

Disassembly of section .text.changedir_func:

00000000 <changedir_func>:
   0:	48e7 1e10      	moveml %d3-%d6/%a3,%sp@-
   4:	266f 0018      	moveal %sp@(24),%a3
   8:	b6fc 0000      	cmpaw #0,%a3
   c:	670a           	beqs 18 <changedir_func+0x18>
   e:	4eb9 0000 0000 	jsr 0 <changedir_func>
  14:	4a80           	tstl %d0
  16:	6708           	beqs 20 <changedir_func+0x20>
  18:	7000           	moveq #0,%d0
  1a:	4cdf 0878      	moveml %sp@+,%d3-%d6/%a3
  1e:	4e75           	rts
  20:	4878 002e      	pea 2e <changedir_func+0x2e>
  24:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
  2a:	4eb9 0000 0000 	jsr 0 <changedir_func>
  30:	508f           	addql #8,%sp
  32:	4a80           	tstl %d0
  34:	6712           	beqs 48 <changedir_func+0x48>
  36:	4eb9 0000 0000 	jsr 0 <changedir_func>
  3c:	4a80           	tstl %d0
  3e:	6708           	beqs 48 <changedir_func+0x48>
  40:	4aaf 001c      	tstl %sp@(28)
  44:	6700 0200      	beqw 246 <changedir_func+0x246>
  48:	0c13 002d      	cmpib #45,%a3@
  4c:	6628           	bnes 76 <changedir_func+0x76>
  4e:	4a2b 0001      	tstb %a3@(1)
  52:	6622           	bnes 76 <changedir_func+0x76>
  54:	7002           	moveq #2,%d0
  56:	b0af 0020      	cmpl %sp@(32),%d0
  5a:	6700 0236      	beqw 292 <changedir_func+0x292>
  5e:	7201           	moveq #1,%d1
  60:	b2af 0020      	cmpl %sp@(32),%d1
  64:	6700 025e      	beqw 2c4 <changedir_func+0x2c4>
  68:	2679 0000 0000 	moveal 0 <changedir_func>,%a3
  6e:	b6fc 0000      	cmpaw #0,%a3
  72:	6700 019a      	beqw 20e <changedir_func+0x20e>
  76:	4878 0400      	pea 400 <changedir_func+0x400>
  7a:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
  80:	4eb9 0000 0000 	jsr 0 <changedir_func>
  86:	508f           	addql #8,%sp
  88:	5380           	subql #1,%d0
  8a:	6700 0112      	beqw 19e <changedir_func+0x19e>
  8e:	4a13           	tstb %a3@
  90:	6770           	beqs 102 <changedir_func+0x102>
  92:	7600           	moveq #0,%d3
  94:	7002           	moveq #2,%d0
  96:	b0af 0020      	cmpl %sp@(32),%d0
  9a:	6700 00b4      	beqw 150 <changedir_func+0x150>
  9e:	7201           	moveq #1,%d1
  a0:	b2af 0020      	cmpl %sp@(32),%d1
  a4:	6700 01b4      	beqw 25a <changedir_func+0x25a>
  a8:	2f0b           	movel %a3,%sp@-
  aa:	4879 0000 0000 	pea 0 <changedir_func>
  b0:	4eb9 0000 0000 	jsr 0 <changedir_func>
  b6:	2f0b           	movel %a3,%sp@-
  b8:	4eb9 0000 0000 	jsr 0 <changedir_func>
  be:	4fef 000c      	lea %sp@(12),%sp
  c2:	4a80           	tstl %d0
  c4:	6600 01e2      	bnew 2a8 <changedir_func+0x2a8>
  c8:	7801           	moveq #1,%d4
  ca:	2c3c 0000 0000 	movel #0,%d6
  d0:	2a39 0000 0000 	movel 0 <changedir_func>,%d5
  d6:	41f9 0000 0000 	lea 0 <changedir_func>,%a0
  dc:	2083           	movel %d3,%a0@
  de:	2f03           	movel %d3,%sp@-
  e0:	2f2f 0024      	movel %sp@(36),%sp@-
  e4:	4eb9 0000 0000 	jsr 0 <changedir_func>
  ea:	508f           	addql #8,%sp
  ec:	4a84           	tstl %d4
  ee:	6638           	bnes 128 <changedir_func+0x128>
  f0:	2f05           	movel %d5,%sp@-
  f2:	4eb9 0000 0000 	jsr 0 <changedir_func>
  f8:	588f           	addql #4,%sp
  fa:	7001           	moveq #1,%d0
  fc:	4cdf 0878      	moveml %sp@+,%d3-%d6/%a3
 100:	4e75           	rts
 102:	4878 0400      	pea 400 <changedir_func+0x400>
 106:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
 10c:	4879 0000 0000 	pea 0 <changedir_func>
 112:	4eb9 0000 0000 	jsr 0 <changedir_func>
 118:	2679 0000 0000 	moveal 0 <changedir_func>,%a3
 11e:	4fef 000c      	lea %sp@(12),%sp
 122:	7600           	moveq #0,%d3
 124:	6000 ff6e      	braw 94 <changedir_func+0x94>
 128:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
 12e:	42a7           	clrl %sp@-
 130:	2f0b           	movel %a3,%sp@-
 132:	2f06           	movel %d6,%sp@-
 134:	4878 0028      	pea 28 <changedir_func+0x28>
 138:	4eb9 0000 0000 	jsr 0 <changedir_func>
 13e:	4fef 0014      	lea %sp@(20),%sp
 142:	2f05           	movel %d5,%sp@-
 144:	4eb9 0000 0000 	jsr 0 <changedir_func>
 14a:	588f           	addql #4,%sp
 14c:	7001           	moveq #1,%d0
 14e:	60ac           	bras fc <changedir_func+0xfc>
 150:	2f0b           	movel %a3,%sp@-
 152:	4879 0000 0000 	pea 0 <changedir_func>
 158:	4eb9 0000 0000 	jsr 0 <changedir_func>
 15e:	2f0b           	movel %a3,%sp@-
 160:	4eb9 0000 0000 	jsr 0 <changedir_func>
 166:	4fef 000c      	lea %sp@(12),%sp
 16a:	4a80           	tstl %d0
 16c:	6600 013a      	bnew 2a8 <changedir_func+0x2a8>
 170:	7801           	moveq #1,%d4
 172:	2c3c 0000 0000 	movel #0,%d6
 178:	2279 0000 0000 	moveal 0 <changedir_func>,%a1
 17e:	41e9 0326      	lea %a1@(806),%a0
 182:	2a29 0326      	movel %a1@(806),%d5
 186:	2083           	movel %d3,%a0@
 188:	2f03           	movel %d3,%sp@-
 18a:	2f2f 0024      	movel %sp@(36),%sp@-
 18e:	4eb9 0000 0000 	jsr 0 <changedir_func>
 194:	508f           	addql #8,%sp
 196:	4a84           	tstl %d4
 198:	6700 ff56      	beqw f0 <changedir_func+0xf0>
 19c:	608a           	bras 128 <changedir_func+0x128>
 19e:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
 1a4:	4eb9 0000 0000 	jsr 0 <changedir_func>
 1aa:	2600           	movel %d0,%d3
 1ac:	588f           	addql #4,%sp
 1ae:	4a13           	tstb %a3@
 1b0:	6770           	beqs 222 <changedir_func+0x222>
 1b2:	4a83           	tstl %d3
 1b4:	6700 fede      	beqw 94 <changedir_func+0x94>
 1b8:	4878 ffff      	pea ffffffff <changedir_func+0xffffffff>
 1bc:	2f0b           	movel %a3,%sp@-
 1be:	2f03           	movel %d3,%sp@-
 1c0:	4eb9 0000 0000 	jsr 0 <changedir_func>
 1c6:	2800           	movel %d0,%d4
 1c8:	4fef 000c      	lea %sp@(12),%sp
 1cc:	6600 fec6      	bnew 94 <changedir_func+0x94>
 1d0:	7002           	moveq #2,%d0
 1d2:	b0af 0020      	cmpl %sp@(32),%d0
 1d6:	6700 0102      	beqw 2da <changedir_func+0x2da>
 1da:	7201           	moveq #1,%d1
 1dc:	7c00           	moveq #0,%d6
 1de:	b2af 0020      	cmpl %sp@(32),%d1
 1e2:	6600 feec      	bnew d0 <changedir_func+0xd0>
 1e6:	2279 0000 0000 	moveal 0 <changedir_func>,%a1
 1ec:	41e9 0034      	lea %a1@(52),%a0
 1f0:	2a29 0034      	movel %a1@(52),%d5
 1f4:	2083           	movel %d3,%a0@
 1f6:	2f03           	movel %d3,%sp@-
 1f8:	2f2f 0024      	movel %sp@(36),%sp@-
 1fc:	4eb9 0000 0000 	jsr 0 <changedir_func>
 202:	508f           	addql #8,%sp
 204:	4a84           	tstl %d4
 206:	6700 fee8      	beqw f0 <changedir_func+0xf0>
 20a:	6000 ff1c      	braw 128 <changedir_func+0x128>
 20e:	4879 0000 0000 	pea 0 <changedir_func>
 214:	4eb9 0000 0000 	jsr 0 <changedir_func>
 21a:	588f           	addql #4,%sp
 21c:	7000           	moveq #0,%d0
 21e:	6000 fdfa      	braw 1a <changedir_func+0x1a>
 222:	4878 0400      	pea 400 <changedir_func+0x400>
 226:	2f39 0000 0000 	movel 0 <changedir_func>,%sp@-
 22c:	4879 0000 0000 	pea 0 <changedir_func>
 232:	4eb9 0000 0000 	jsr 0 <changedir_func>
 238:	2679 0000 0000 	moveal 0 <changedir_func>,%a3
 23e:	4fef 000c      	lea %sp@(12),%sp
 242:	6000 ff6e      	braw 1b2 <changedir_func+0x1b2>
 246:	4879 0000 0000 	pea 0 <changedir_func>
 24c:	4eb9 0000 0000 	jsr 0 <changedir_func>
 252:	588f           	addql #4,%sp
 254:	7000           	moveq #0,%d0
 256:	6000 fdc2      	braw 1a <changedir_func+0x1a>
 25a:	2f0b           	movel %a3,%sp@-
 25c:	4879 0000 0000 	pea 0 <changedir_func>
 262:	4eb9 0000 0000 	jsr 0 <changedir_func>
 268:	2f0b           	movel %a3,%sp@-
 26a:	4eb9 0000 0000 	jsr 0 <changedir_func>
 270:	4fef 000c      	lea %sp@(12),%sp
 274:	4a80           	tstl %d0
 276:	6630           	bnes 2a8 <changedir_func+0x2a8>
 278:	7801           	moveq #1,%d4
 27a:	2c3c 0000 0000 	movel #0,%d6
 280:	2279 0000 0000 	moveal 0 <changedir_func>,%a1
 286:	41e9 0034      	lea %a1@(52),%a0
 28a:	2a29 0034      	movel %a1@(52),%d5
 28e:	6000 ff64      	braw 1f4 <changedir_func+0x1f4>
 292:	2079 0000 0000 	moveal 0 <changedir_func>,%a0
 298:	2668 0326      	moveal %a0@(806),%a3
 29c:	b6fc 0000      	cmpaw #0,%a3
 2a0:	6600 fdd4      	bnew 76 <changedir_func+0x76>
 2a4:	6000 ff68      	braw 20e <changedir_func+0x20e>
 2a8:	4879 0000 0000 	pea 0 <changedir_func>
 2ae:	4eb9 0000 0000 	jsr 0 <changedir_func>
 2b4:	2f03           	movel %d3,%sp@-
 2b6:	4eb9 0000 0000 	jsr 0 <changedir_func>
 2bc:	508f           	addql #8,%sp
 2be:	7000           	moveq #0,%d0
 2c0:	6000 fd58      	braw 1a <changedir_func+0x1a>
 2c4:	2079 0000 0000 	moveal 0 <changedir_func>,%a0
 2ca:	2668 0034      	moveal %a0@(52),%a3
 2ce:	b6fc 0000      	cmpaw #0,%a3
 2d2:	6600 fda2      	bnew 76 <changedir_func+0x76>
 2d6:	6000 ff36      	braw 20e <changedir_func+0x20e>
 2da:	7c00           	moveq #0,%d6
 2dc:	2279 0000 0000 	moveal 0 <changedir_func>,%a1
 2e2:	41e9 0326      	lea %a1@(806),%a0
 2e6:	2a29 0326      	movel %a1@(806),%d5
 2ea:	6000 fe9a      	braw 186 <changedir_func+0x186>

Disassembly of section .text.ex_cd:

00000000 <ex_cd>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2213           	movel %a3@,%d1
   8:	202b 0014      	movel %a3@(20),%d0
   c:	2040           	moveal %d0,%a0
   e:	41e8 ff0c      	lea %a0@(-244),%a0
  12:	7401           	moveq #1,%d2
  14:	b488           	cmpl %a0,%d2
  16:	6448           	bccs 60 <ex_cd+0x60>
  18:	0680 ffff fe10 	addil #-496,%d0
  1e:	b480           	cmpl %d0,%d2
  20:	54c0           	scc %d0
  22:	4880           	extw %d0
  24:	48c0           	extl %d0
  26:	4480           	negl %d0
  28:	2f00           	movel %d0,%sp@-
  2a:	2f2b 0020      	movel %a3@(32),%sp@-
  2e:	2f01           	movel %d1,%sp@-
  30:	4eb9 0000 0000 	jsr 0 <ex_cd>
  36:	4fef 000c      	lea %sp@(12),%sp
  3a:	4a80           	tstl %d0
  3c:	671e           	beqs 5c <ex_cd+0x5c>
  3e:	4ab9 0000 0000 	tstl 0 <ex_cd>
  44:	660a           	bnes 50 <ex_cd+0x50>
  46:	7004           	moveq #4,%d0
  48:	b0b9 0000 0000 	cmpl 0 <ex_cd>,%d0
  4e:	6c0c           	bges 5c <ex_cd+0x5c>
  50:	2f4b 0008      	movel %a3,%sp@(8)
  54:	265f           	moveal %sp@+,%a3
  56:	4ef9 0000 0000 	jmp 0 <ex_cd>
  5c:	265f           	moveal %sp@+,%a3
  5e:	4e75           	rts
  60:	7002           	moveq #2,%d0
  62:	60c4           	bras 28 <ex_cd+0x28>

Disassembly of section .text.do_sleep:

00000000 <do_sleep>:
   0:	48e7 1f18      	moveml %d3-%d7/%a3-%a4,%sp@-
   4:	2a2f 0020      	movel %sp@(32),%d5
   8:	2e2f 0024      	movel %sp@(36),%d7
   c:	676a           	beqs 78 <do_sleep+0x78>
   e:	4eb9 0000 0000 	jsr 0 <do_sleep>
  14:	42a7           	clrl %sp@-
  16:	42a7           	clrl %sp@-
  18:	4eb9 0000 0000 	jsr 0 <do_sleep>
  1e:	2839 0000 0000 	movel 0 <do_sleep>,%d4
  24:	508f           	addql #8,%sp
  26:	663e           	bnes 66 <do_sleep+0x66>
  28:	4a85           	tstl %d5
  2a:	6f3a           	bles 66 <do_sleep+0x66>
  2c:	49f9 0000 0000 	lea 0 <do_sleep>,%a4
  32:	47f9 0000 0000 	lea 0 <do_sleep>,%a3
  38:	2c3c 0000 03e8 	movel #1000,%d6
  3e:	2605           	movel %d5,%d3
  40:	9684           	subl %d4,%d3
  42:	0c83 0000 03e8 	cmpil #1000,%d3
  48:	6f02           	bles 4c <do_sleep+0x4c>
  4a:	2606           	movel %d6,%d3
  4c:	4878 0001      	pea 1 <do_sleep+0x1>
  50:	2f03           	movel %d3,%sp@-
  52:	4e94           	jsr %a4@
  54:	4e93           	jsr %a3@
  56:	d883           	addl %d3,%d4
  58:	2039 0000 0000 	movel 0 <do_sleep>,%d0
  5e:	508f           	addql #8,%sp
  60:	6604           	bnes 66 <do_sleep+0x66>
  62:	b885           	cmpl %d5,%d4
  64:	6dd8           	blts 3e <do_sleep+0x3e>
  66:	2039 0000 0000 	movel 0 <do_sleep>,%d0
  6c:	6612           	bnes 80 <do_sleep+0x80>
  6e:	4a87           	tstl %d7
  70:	6618           	bnes 8a <do_sleep+0x8a>
  72:	4cdf 18f8      	moveml %sp@+,%d3-%d7/%a3-%a4
  76:	4e75           	rts
  78:	4eb9 0000 0000 	jsr 0 <do_sleep>
  7e:	6094           	bras 14 <do_sleep+0x14>
  80:	4eb9 0000 0000 	jsr 0 <do_sleep>
  86:	4a87           	tstl %d7
  88:	67e8           	beqs 72 <do_sleep+0x72>
  8a:	4cdf 18f8      	moveml %sp@+,%d3-%d7/%a3-%a4
  8e:	4ef9 0000 0000 	jmp 0 <do_sleep>

Disassembly of section .text.ex_sleep:

00000000 <ex_sleep>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4eb9 0000 0000 	jsr 0 <ex_sleep>
   c:	4a80           	tstl %d0
   e:	671a           	beqs 2a <ex_sleep+0x2a>
  10:	2079 0000 0000 	moveal 0 <ex_sleep>,%a0
  16:	2028 0100      	movel %a0@(256),%d0
  1a:	d0a8 0332      	addl %a0@(818),%d0
  1e:	d0a8 02b6      	addl %a0@(694),%d0
  22:	90b9 0000 0000 	subl 0 <ex_sleep>,%d0
  28:	6a40           	bpls 6a <ex_sleep+0x6a>
  2a:	202b 002c      	movel %a3@(44),%d0
  2e:	2053           	moveal %a3@,%a0
  30:	1210           	moveb %a0@,%d1
  32:	6718           	beqs 4c <ex_sleep+0x4c>
  34:	0c01 006d      	cmpib #109,%d1
  38:	6646           	bnes 80 <ex_sleep+0x80>
  3a:	2f2b 0020      	movel %a3@(32),%sp@-
  3e:	2f00           	movel %d0,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <ex_sleep>
  46:	508f           	addql #8,%sp
  48:	265f           	moveal %sp@+,%a3
  4a:	4e75           	rts
  4c:	2200           	movel %d0,%d1
  4e:	eb89           	lsll #5,%d1
  50:	9280           	subl %d0,%d1
  52:	d281           	addl %d1,%d1
  54:	d281           	addl %d1,%d1
  56:	d081           	addl %d1,%d0
  58:	e788           	lsll #3,%d0
  5a:	2f2b 0020      	movel %a3@(32),%sp@-
  5e:	2f00           	movel %d0,%sp@-
  60:	4eb9 0000 0000 	jsr 0 <ex_sleep>
  66:	508f           	addql #8,%sp
  68:	60de           	bras 48 <ex_sleep+0x48>
  6a:	2228 0120      	movel %a0@(288),%d1
  6e:	d2a8 02ba      	addl %a0@(698),%d1
  72:	2f01           	movel %d1,%sp@-
  74:	2f00           	movel %d0,%sp@-
  76:	4eb9 0000 0000 	jsr 0 <ex_sleep>
  7c:	508f           	addql #8,%sp
  7e:	60aa           	bras 2a <ex_sleep+0x2a>
  80:	2f08           	movel %a0,%sp@-
  82:	4879 0000 0000 	pea 0 <ex_sleep>
  88:	4eb9 0000 0000 	jsr 0 <ex_sleep>
  8e:	508f           	addql #8,%sp
  90:	265f           	moveal %sp@+,%a3
  92:	4e75           	rts

Disassembly of section .text.ex_may_print:

00000000 <ex_may_print>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2028 0034      	movel %a0@(52),%d0
   8:	6602           	bnes c <ex_may_print+0xc>
   a:	4e75           	rts
   c:	7201           	moveq #1,%d1
   e:	c280           	andl %d0,%d1
  10:	2f01           	movel %d1,%sp@-
  12:	7202           	moveq #2,%d1
  14:	c280           	andl %d0,%d1
  16:	2f01           	movel %d1,%sp@-
  18:	2079 0000 0000 	moveal 0 <ex_may_print>,%a0
  1e:	2f28 001c      	movel %a0@(28),%sp@-
  22:	4eb9 0000 0000 	jsr 0 <ex_may_print>
  28:	7001           	moveq #1,%d0
  2a:	23c0 0000 0000 	movel %d0,0 <ex_may_print>
  30:	4fef 000c      	lea %sp@(12),%sp
  34:	4e75           	rts

Disassembly of section .text.unlikely.ex_equal:

00000000 <ex_equal>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2f2b 002c      	movel %a3@(44),%sp@-
   a:	4879 0000 0000 	pea 0 <ex_equal>
  10:	4eb9 0000 0000 	jsr 0 <ex_equal>
  16:	508f           	addql #8,%sp
  18:	2f4b 0008      	movel %a3,%sp@(8)
  1c:	265f           	moveal %sp@+,%a3
  1e:	4ef9 0000 0000 	jmp 0 <ex_equal>

Disassembly of section .text.redraw_cmd:

00000000 <redraw_cmd>:
   0:	48e7 1c00      	moveml %d3-%d5,%sp@-
   4:	2a2f 0010      	movel %sp@(16),%d5
   8:	2839 0000 0000 	movel 0 <redraw_cmd>,%d4
   e:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  14:	2639 0000 0000 	movel 0 <redraw_cmd>,%d3
  1a:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  20:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  26:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  2c:	4a85           	tstl %d5
  2e:	6660           	bnes 90 <redraw_cmd+0x90>
  30:	2039 0000 0000 	movel 0 <redraw_cmd>,%d0
  36:	6702           	beqs 3a <redraw_cmd+0x3a>
  38:	7014           	moveq #20,%d0
  3a:	2f00           	movel %d0,%sp@-
  3c:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  42:	588f           	addql #4,%sp
  44:	0839 0003 0000 	btst #3,0 <redraw_cmd>
  4a:	0000 
  4c:	6700 00a0      	beqw ee <redraw_cmd+0xee>
  50:	4ab9 0000 0000 	tstl 0 <redraw_cmd>
  56:	6660           	bnes b8 <redraw_cmd+0xb8>
  58:	23c4 0000 0000 	movel %d4,0 <redraw_cmd>
  5e:	23c3 0000 0000 	movel %d3,0 <redraw_cmd>
  64:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  6a:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  70:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  76:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  7c:	0839 0003 0000 	btst #3,0 <redraw_cmd>
  82:	0000 
  84:	6622           	bnes a8 <redraw_cmd+0xa8>
  86:	4cdf 0038      	moveml %sp@+,%d3-%d5
  8a:	4ef9 0000 0000 	jmp 0 <redraw_cmd>
  90:	7032           	moveq #50,%d0
  92:	2f00           	movel %d0,%sp@-
  94:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  9a:	588f           	addql #4,%sp
  9c:	0839 0003 0000 	btst #3,0 <redraw_cmd>
  a2:	0000 
  a4:	66aa           	bnes 50 <redraw_cmd+0x50>
  a6:	6046           	bras ee <redraw_cmd+0xee>
  a8:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  ae:	4cdf 0038      	moveml %sp@+,%d3-%d5
  b2:	4ef9 0000 0000 	jmp 0 <redraw_cmd>
  b8:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  be:	23c4 0000 0000 	movel %d4,0 <redraw_cmd>
  c4:	23c3 0000 0000 	movel %d3,0 <redraw_cmd>
  ca:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  d0:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  d6:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  dc:	42b9 0000 0000 	clrl 0 <redraw_cmd>
  e2:	0839 0003 0000 	btst #3,0 <redraw_cmd>
  e8:	0000 
  ea:	679a           	beqs 86 <redraw_cmd+0x86>
  ec:	60ba           	bras a8 <redraw_cmd+0xa8>
  ee:	4eb9 0000 0000 	jsr 0 <redraw_cmd>
  f4:	4ab9 0000 0000 	tstl 0 <redraw_cmd>
  fa:	6700 ff5c      	beqw 58 <redraw_cmd+0x58>
  fe:	60b8           	bras b8 <redraw_cmd+0xb8>

Disassembly of section .text.ex_redraw:

00000000 <ex_redraw>:
   0:	206f 0004      	moveal %sp@(4),%a0
   4:	2f68 0020 0004 	movel %a0@(32),%sp@(4)
   a:	4ef9 0000 0000 	jmp 0 <ex_redraw>

Disassembly of section .text.vim_mkdir_emsg:

00000000 <vim_mkdir_emsg>:
   0:	2f2f 0008      	movel %sp@(8),%sp@-
   4:	2f2f 0008      	movel %sp@(8),%sp@-
   8:	4eb9 0000 0000 	jsr 0 <vim_mkdir_emsg>
   e:	2200           	movel %d0,%d1
  10:	508f           	addql #8,%sp
  12:	7001           	moveq #1,%d0
  14:	4a81           	tstl %d1
  16:	6602           	bnes 1a <vim_mkdir_emsg+0x1a>
  18:	4e75           	rts
  1a:	2f2f 0004      	movel %sp@(4),%sp@-
  1e:	4879 0000 0000 	pea 0 <vim_mkdir_emsg>
  24:	4eb9 0000 0000 	jsr 0 <vim_mkdir_emsg>
  2a:	508f           	addql #8,%sp
  2c:	7000           	moveq #0,%d0
  2e:	4e75           	rts

Disassembly of section .text.open_exfile:

00000000 <open_exfile>:
   0:	48e7 1810      	moveml %d3-%d4/%a3,%sp@-
   4:	282f 0010      	movel %sp@(16),%d4
   8:	266f 0018      	moveal %sp@(24),%a3
   c:	2f04           	movel %d4,%sp@-
   e:	4eb9 0000 0000 	jsr 0 <open_exfile>
  14:	588f           	addql #4,%sp
  16:	4a80           	tstl %d0
  18:	664c           	bnes 66 <open_exfile+0x66>
  1a:	4aaf 0014      	tstl %sp@(20)
  1e:	6606           	bnes 26 <open_exfile+0x26>
  20:	0c13 0061      	cmpib #97,%a3@
  24:	6618           	bnes 3e <open_exfile+0x3e>
  26:	2f0b           	movel %a3,%sp@-
  28:	2f04           	movel %d4,%sp@-
  2a:	4eb9 0000 0000 	jsr 0 <open_exfile>
  30:	2600           	movel %d0,%d3
  32:	508f           	addql #8,%sp
  34:	6744           	beqs 7a <open_exfile+0x7a>
  36:	2003           	movel %d3,%d0
  38:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  3c:	4e75           	rts
  3e:	2f04           	movel %d4,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <open_exfile>
  46:	588f           	addql #4,%sp
  48:	4a80           	tstl %d0
  4a:	67da           	beqs 26 <open_exfile+0x26>
  4c:	2f04           	movel %d4,%sp@-
  4e:	4879 0000 0000 	pea 0 <open_exfile>
  54:	4eb9 0000 0000 	jsr 0 <open_exfile>
  5a:	508f           	addql #8,%sp
  5c:	7600           	moveq #0,%d3
  5e:	2003           	movel %d3,%d0
  60:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  64:	4e75           	rts
  66:	2f04           	movel %d4,%sp@-
  68:	4879 0000 0000 	pea 0 <open_exfile>
  6e:	4eb9 0000 0000 	jsr 0 <open_exfile>
  74:	508f           	addql #8,%sp
  76:	7600           	moveq #0,%d3
  78:	60e4           	bras 5e <open_exfile+0x5e>
  7a:	2f04           	movel %d4,%sp@-
  7c:	4879 0000 0000 	pea 0 <open_exfile>
  82:	4eb9 0000 0000 	jsr 0 <open_exfile>
  88:	508f           	addql #8,%sp
  8a:	2003           	movel %d3,%d0
  8c:	4cdf 0818      	moveml %sp@+,%d3-%d4/%a3
  90:	4e75           	rts

Disassembly of section .text.ex_redir:

00000000 <ex_redir>:
   0:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   4:	286f 0014      	moveal %sp@(20),%a4
   8:	2654           	moveal %a4@,%a3
   a:	2639 0000 0000 	movel 0 <ex_redir>,%d3
  10:	6600 00dc      	bnew ee <ex_redir+0xee>
  14:	4879 0000 0000 	pea 0 <ex_redir>
  1a:	2f0b           	movel %a3,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <ex_redir>
  22:	508f           	addql #8,%sp
  24:	4a80           	tstl %d0
  26:	6700 008e      	beqw b6 <ex_redir+0xb6>
  2a:	1013           	moveb %a3@,%d0
  2c:	0c00 003e      	cmpib #62,%d0
  30:	6700 00ce      	beqw 100 <ex_redir+0x100>
  34:	0c00 0040      	cmpib #64,%d0
  38:	6700 01dc      	beqw 216 <ex_redir+0x216>
  3c:	0c00 003d      	cmpib #61,%d0
  40:	6600 030c      	bnew 34e <ex_redir+0x34e>
  44:	0c2b 003e 0001 	cmpib #62,%a3@(1)
  4a:	6600 0302      	bnew 34e <ex_redir+0x34e>
  4e:	2039 0000 0000 	movel 0 <ex_redir>,%d0
  54:	6710           	beqs 66 <ex_redir+0x66>
  56:	2f00           	movel %d0,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <ex_redir>
  5e:	42b9 0000 0000 	clrl 0 <ex_redir>
  64:	588f           	addql #4,%sp
  66:	42b9 0000 0000 	clrl 0 <ex_redir>
  6c:	4ab9 0000 0000 	tstl 0 <ex_redir>
  72:	6600 0160      	bnew 1d4 <ex_redir+0x1d4>
  76:	0c2b 003e 0002 	cmpib #62,%a3@(2)
  7c:	6700 0132      	beqw 1b0 <ex_redir+0x1b0>
  80:	548b           	addql #2,%a3
  82:	2f0b           	movel %a3,%sp@-
  84:	4eb9 0000 0000 	jsr 0 <ex_redir>
  8a:	2f03           	movel %d3,%sp@-
  8c:	2f00           	movel %d0,%sp@-
  8e:	4eb9 0000 0000 	jsr 0 <ex_redir>
  94:	4fef 000c      	lea %sp@(12),%sp
  98:	7201           	moveq #1,%d1
  9a:	b280           	cmpl %d0,%d1
  9c:	6700 0100      	beqw 19e <ex_redir+0x19e>
  a0:	4ab9 0000 0000 	tstl 0 <ex_redir>
  a6:	6700 00d8      	beqw 180 <ex_redir+0x180>
  aa:	42b9 0000 0000 	clrl 0 <ex_redir>
  b0:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  b4:	4e75           	rts
  b6:	2039 0000 0000 	movel 0 <ex_redir>,%d0
  bc:	6710           	beqs ce <ex_redir+0xce>
  be:	2f00           	movel %d0,%sp@-
  c0:	4eb9 0000 0000 	jsr 0 <ex_redir>
  c6:	42b9 0000 0000 	clrl 0 <ex_redir>
  cc:	588f           	addql #4,%sp
  ce:	42b9 0000 0000 	clrl 0 <ex_redir>
  d4:	4ab9 0000 0000 	tstl 0 <ex_redir>
  da:	6600 0110      	bnew 1ec <ex_redir+0x1ec>
  de:	4ab9 0000 0000 	tstl 0 <ex_redir>
  e4:	67ca           	beqs b0 <ex_redir+0xb0>
  e6:	42b9 0000 0000 	clrl 0 <ex_redir>
  ec:	60c2           	bras b0 <ex_redir+0xb0>
  ee:	2f7c 0000 0000 	movel #0,%sp@(20)
  f4:	0014 
  f6:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  fa:	4ef9 0000 0000 	jmp 0 <ex_redir>
 100:	0c2b 003e 0001 	cmpib #62,%a3@(1)
 106:	6700 01c2      	beqw 2ca <ex_redir+0x2ca>
 10a:	528b           	addql #1,%a3
 10c:	283c 0000 0000 	movel #0,%d4
 112:	2f0b           	movel %a3,%sp@-
 114:	4eb9 0000 0000 	jsr 0 <ex_redir>
 11a:	2600           	movel %d0,%d3
 11c:	2039 0000 0000 	movel 0 <ex_redir>,%d0
 122:	588f           	addql #4,%sp
 124:	6710           	beqs 136 <ex_redir+0x136>
 126:	2f00           	movel %d0,%sp@-
 128:	4eb9 0000 0000 	jsr 0 <ex_redir>
 12e:	42b9 0000 0000 	clrl 0 <ex_redir>
 134:	588f           	addql #4,%sp
 136:	42b9 0000 0000 	clrl 0 <ex_redir>
 13c:	4ab9 0000 0000 	tstl 0 <ex_redir>
 142:	6600 00c2      	bnew 206 <ex_redir+0x206>
 146:	2f03           	movel %d3,%sp@-
 148:	4eb9 0000 0000 	jsr 0 <ex_redir>
 14e:	2600           	movel %d0,%d3
 150:	588f           	addql #4,%sp
 152:	6700 ff5c      	beqw b0 <ex_redir+0xb0>
 156:	2f04           	movel %d4,%sp@-
 158:	2f2c 0020      	movel %a4@(32),%sp@-
 15c:	2f00           	movel %d0,%sp@-
 15e:	4eb9 0000 0000 	jsr 0 <ex_redir>
 164:	23c0 0000 0000 	movel %d0,0 <ex_redir>
 16a:	2f03           	movel %d3,%sp@-
 16c:	4eb9 0000 0000 	jsr 0 <ex_redir>
 172:	4fef 0010      	lea %sp@(16),%sp
 176:	4ab9 0000 0000 	tstl 0 <ex_redir>
 17c:	6600 ff2c      	bnew aa <ex_redir+0xaa>
 180:	4ab9 0000 0000 	tstl 0 <ex_redir>
 186:	6600 ff22      	bnew aa <ex_redir+0xaa>
 18a:	4ab9 0000 0000 	tstl 0 <ex_redir>
 190:	6700 ff1e      	beqw b0 <ex_redir+0xb0>
 194:	42b9 0000 0000 	clrl 0 <ex_redir>
 19a:	6000 ff14      	braw b0 <ex_redir+0xb0>
 19e:	23c1 0000 0000 	movel %d1,0 <ex_redir>
 1a4:	4ab9 0000 0000 	tstl 0 <ex_redir>
 1aa:	6600 fefe      	bnew aa <ex_redir+0xaa>
 1ae:	60d0           	bras 180 <ex_redir+0x180>
 1b0:	568b           	addql #3,%a3
 1b2:	7601           	moveq #1,%d3
 1b4:	2f0b           	movel %a3,%sp@-
 1b6:	4eb9 0000 0000 	jsr 0 <ex_redir>
 1bc:	2f03           	movel %d3,%sp@-
 1be:	2f00           	movel %d0,%sp@-
 1c0:	4eb9 0000 0000 	jsr 0 <ex_redir>
 1c6:	4fef 000c      	lea %sp@(12),%sp
 1ca:	7201           	moveq #1,%d1
 1cc:	b280           	cmpl %d0,%d1
 1ce:	6600 fed0      	bnew a0 <ex_redir+0xa0>
 1d2:	60ca           	bras 19e <ex_redir+0x19e>
 1d4:	4eb9 0000 0000 	jsr 0 <ex_redir>
 1da:	42b9 0000 0000 	clrl 0 <ex_redir>
 1e0:	0c2b 003e 0002 	cmpib #62,%a3@(2)
 1e6:	6600 fe98      	bnew 80 <ex_redir+0x80>
 1ea:	60c4           	bras 1b0 <ex_redir+0x1b0>
 1ec:	4eb9 0000 0000 	jsr 0 <ex_redir>
 1f2:	42b9 0000 0000 	clrl 0 <ex_redir>
 1f8:	4ab9 0000 0000 	tstl 0 <ex_redir>
 1fe:	6600 feaa      	bnew aa <ex_redir+0xaa>
 202:	6000 ff7c      	braw 180 <ex_redir+0x180>
 206:	4eb9 0000 0000 	jsr 0 <ex_redir>
 20c:	42b9 0000 0000 	clrl 0 <ex_redir>
 212:	6000 ff32      	braw 146 <ex_redir+0x146>
 216:	2039 0000 0000 	movel 0 <ex_redir>,%d0
 21c:	6710           	beqs 22e <ex_redir+0x22e>
 21e:	2f00           	movel %d0,%sp@-
 220:	4eb9 0000 0000 	jsr 0 <ex_redir>
 226:	42b9 0000 0000 	clrl 0 <ex_redir>
 22c:	588f           	addql #4,%sp
 22e:	42b9 0000 0000 	clrl 0 <ex_redir>
 234:	4ab9 0000 0000 	tstl 0 <ex_redir>
 23a:	6600 00b4      	bnew 2f0 <ex_redir+0x2f0>
 23e:	102b 0001      	moveb %a3@(1),%d0
 242:	1200           	moveb %d0,%d1
 244:	0201 ffdf      	andib #-33,%d1
 248:	0601 ffbf      	addib #-65,%d1
 24c:	0c01 0019      	cmpib #25,%d1
 250:	6200 0084      	bhiw 2d6 <ex_redir+0x2d6>
 254:	0280 0000 00ff 	andil #255,%d0
 25a:	23c0 0000 0000 	movel %d0,0 <ex_redir>
 260:	122b 0002      	moveb %a3@(2),%d1
 264:	0c01 003e      	cmpib #62,%d1
 268:	6700 00aa      	beqw 314 <ex_redir+0x314>
 26c:	548b           	addql #2,%a3
 26e:	4a01           	tstb %d1
 270:	6634           	bnes 2a6 <ex_redir+0x2a6>
 272:	41f9 0000 0000 	lea 0 <ex_redir>,%a0
 278:	1230 0800      	moveb %a0@(0,%d0:l),%d1
 27c:	0201 0003      	andib #3,%d1
 280:	0c01 0001      	cmpib #1,%d1
 284:	6700 fe1a      	beqw a0 <ex_redir+0xa0>
 288:	42a7           	clrl %sp@-
 28a:	4878 ffff      	pea ffffffff <ex_redir+0xffffffff>
 28e:	4879 0000 0000 	pea 0 <ex_redir>
 294:	2f00           	movel %d0,%sp@-
 296:	4eb9 0000 0000 	jsr 0 <ex_redir>
 29c:	1013           	moveb %a3@,%d0
 29e:	4fef 0010      	lea %sp@(16),%sp
 2a2:	6700 fdfc      	beqw a0 <ex_redir+0xa0>
 2a6:	42b9 0000 0000 	clrl 0 <ex_redir>
 2ac:	2f14           	movel %a4@,%sp@-
 2ae:	4879 0000 0000 	pea 0 <ex_redir>
 2b4:	4eb9 0000 0000 	jsr 0 <ex_redir>
 2ba:	508f           	addql #8,%sp
 2bc:	4ab9 0000 0000 	tstl 0 <ex_redir>
 2c2:	6600 fde6      	bnew aa <ex_redir+0xaa>
 2c6:	6000 feb8      	braw 180 <ex_redir+0x180>
 2ca:	548b           	addql #2,%a3
 2cc:	283c 0000 0000 	movel #0,%d4
 2d2:	6000 fe3e      	braw 112 <ex_redir+0x112>
 2d6:	7204           	moveq #4,%d1
 2d8:	b2b9 0000 0000 	cmpl 0 <ex_redir>,%d1
 2de:	674a           	beqs 32a <ex_redir+0x32a>
 2e0:	0c00 0022      	cmpib #34,%d0
 2e4:	6700 ff6e      	beqw 254 <ex_redir+0x254>
 2e8:	4a00           	tstb %d0
 2ea:	6700 fdb4      	beqw a0 <ex_redir+0xa0>
 2ee:	60b6           	bras 2a6 <ex_redir+0x2a6>
 2f0:	4eb9 0000 0000 	jsr 0 <ex_redir>
 2f6:	42b9 0000 0000 	clrl 0 <ex_redir>
 2fc:	102b 0001      	moveb %a3@(1),%d0
 300:	1200           	moveb %d0,%d1
 302:	0201 ffdf      	andib #-33,%d1
 306:	0601 ffbf      	addib #-65,%d1
 30a:	0c01 0019      	cmpib #25,%d1
 30e:	6300 ff44      	blsw 254 <ex_redir+0x254>
 312:	60c2           	bras 2d6 <ex_redir+0x2d6>
 314:	122b 0003      	moveb %a3@(3),%d1
 318:	0c01 003e      	cmpib #62,%d1
 31c:	6724           	beqs 342 <ex_redir+0x342>
 31e:	568b           	addql #3,%a3
 320:	4a01           	tstb %d1
 322:	6700 ff4e      	beqw 272 <ex_redir+0x272>
 326:	6000 ff7e      	braw 2a6 <ex_redir+0x2a6>
 32a:	1200           	moveb %d0,%d1
 32c:	0601 ffd6      	addib #-42,%d1
 330:	0c01 0001      	cmpib #1,%d1
 334:	6300 ff1e      	blsw 254 <ex_redir+0x254>
 338:	0c00 0022      	cmpib #34,%d0
 33c:	66aa           	bnes 2e8 <ex_redir+0x2e8>
 33e:	6000 ff14      	braw 254 <ex_redir+0x254>
 342:	102b 0004      	moveb %a3@(4),%d0
 346:	6700 fd58      	beqw a0 <ex_redir+0xa0>
 34a:	6000 ff5a      	braw 2a6 <ex_redir+0x2a6>
 34e:	2f0b           	movel %a3,%sp@-
 350:	4879 0000 0000 	pea 0 <ex_redir>
 356:	4eb9 0000 0000 	jsr 0 <ex_redir>
 35c:	508f           	addql #8,%sp
 35e:	4ab9 0000 0000 	tstl 0 <ex_redir>
 364:	6600 fd44      	bnew aa <ex_redir+0xaa>
 368:	6000 fe16      	braw 180 <ex_redir+0x180>

Disassembly of section .text.update_topline_cursor:

00000000 <update_topline_cursor>:
   0:	4eb9 0000 0000 	jsr 0 <update_topline_cursor>
   6:	4eb9 0000 0000 	jsr 0 <update_topline_cursor>
   c:	2079 0000 0000 	moveal 0 <update_topline_cursor>,%a0
  12:	4aa8 03f6      	tstl %a0@(1014)
  16:	6706           	beqs 1e <update_topline_cursor+0x1e>
  18:	4ef9 0000 0000 	jmp 0 <update_topline_cursor>
  1e:	4eb9 0000 0000 	jsr 0 <update_topline_cursor>
  24:	4ef9 0000 0000 	jmp 0 <update_topline_cursor>

Disassembly of section .text.save_current_state:

00000000 <save_current_state>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	26b9 0000 0000 	movel 0 <save_current_state>,%a3@
   c:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(4)
  12:	0004 
  14:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(8)
  1a:	0008 
  1c:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(12)
  22:	000c 
  24:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(16)
  2a:	0010 
  2c:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(20)
  32:	0014 
  34:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(24)
  3a:	0018 
  3c:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(28)
  42:	001c 
  44:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(32)
  4a:	0020 
  4c:	42b9 0000 0000 	clrl 0 <save_current_state>
  52:	42b9 0000 0000 	clrl 0 <save_current_state>
  58:	42b9 0000 0000 	clrl 0 <save_current_state>
  5e:	2779 0000 0000 	movel 0 <save_current_state>,%a3@(36)
  64:	0024 
  66:	7001           	moveq #1,%d0
  68:	23c0 0000 0000 	movel %d0,0 <save_current_state>
  6e:	486b 0028      	pea %a3@(40)
  72:	4eb9 0000 0000 	jsr 0 <save_current_state>
  78:	588f           	addql #4,%sp
  7a:	202b 004c      	movel %a3@(76),%d0
  7e:	265f           	moveal %sp@+,%a3
  80:	4e75           	rts

Disassembly of section .text.restore_current_state:

00000000 <restore_current_state>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	42a7           	clrl %sp@-
   8:	486b 0028      	pea %a3@(40)
   c:	4eb9 0000 0000 	jsr 0 <restore_current_state>
  12:	23d3 0000 0000 	movel %a3@,0 <restore_current_state>
  18:	23eb 0004 0000 	movel %a3@(4),0 <restore_current_state>
  1e:	0000 
  20:	23eb 0010 0000 	movel %a3@(16),0 <restore_current_state>
  26:	0000 
  28:	23eb 0014 0000 	movel %a3@(20),0 <restore_current_state>
  2e:	0000 
  30:	23eb 0018 0000 	movel %a3@(24),0 <restore_current_state>
  36:	0000 
  38:	23eb 001c 0000 	movel %a3@(28),0 <restore_current_state>
  3e:	0000 
  40:	23eb 0020 0000 	movel %a3@(32),0 <restore_current_state>
  46:	0000 
  48:	202b 0008      	movel %a3@(8),%d0
  4c:	81b9 0000 0000 	orl %d0,0 <restore_current_state>
  52:	23eb 0024 0000 	movel %a3@(36),0 <restore_current_state>
  58:	0000 
  5a:	23eb 000c 0000 	movel %a3@(12),0 <restore_current_state>
  60:	0000 
  62:	508f           	addql #8,%sp
  64:	265f           	moveal %sp@+,%a3
  66:	4ef9 0000 0000 	jmp 0 <restore_current_state>

Disassembly of section .text.exec_normal:

00000000 <exec_normal>:
   0:	4fef ff9c      	lea %sp@(-100),%sp
   4:	48e7 1e1e      	moveml %d3-%d6/%a3-%fp,%sp@-
   8:	262f 0088      	movel %sp@(136),%d3
   c:	282f 008c      	movel %sp@(140),%d4
  10:	49ef 0020      	lea %sp@(32),%a4
  14:	2f0c           	movel %a4,%sp@-
  16:	4eb9 0000 0000 	jsr 0 <exec_normal>
  1c:	42b9 0000 0000 	clrl 0 <exec_normal>
  22:	588f           	addql #4,%sp
  24:	47f9 0000 0000 	lea 0 <exec_normal>,%a3
  2a:	2a3c 0000 0000 	movel #0,%d5
  30:	2c3c 0000 0000 	movel #0,%d6
  36:	4df9 0000 0000 	lea 0 <exec_normal>,%fp
  3c:	4bf9 0000 0000 	lea 0 <exec_normal>,%a5
  42:	4e93           	jsr %a3@
  44:	4a80           	tstl %d0
  46:	670c           	beqs 54 <exec_normal+0x54>
  48:	4a83           	tstl %d3
  4a:	6752           	beqs 9e <exec_normal+0x9e>
  4c:	4ab9 0000 0000 	tstl 0 <exec_normal>
  52:	6f52           	bles a6 <exec_normal+0xa6>
  54:	2039 0000 0000 	movel 0 <exec_normal>,%d0
  5a:	665a           	bnes b6 <exec_normal+0xb6>
  5c:	4e96           	jsr %fp@
  5e:	4e95           	jsr %a5@
  60:	2079 0000 0000 	moveal 0 <exec_normal>,%a0
  66:	4aa8 03f6      	tstl %a0@(1014)
  6a:	6716           	beqs 82 <exec_normal+0x82>
  6c:	4eb9 0000 0000 	jsr 0 <exec_normal>
  72:	4878 0001      	pea 1 <exec_normal+0x1>
  76:	2f0c           	movel %a4,%sp@-
  78:	4eb9 0000 0000 	jsr 0 <exec_normal>
  7e:	508f           	addql #8,%sp
  80:	60c0           	bras 42 <exec_normal+0x42>
  82:	4eb9 0000 0000 	jsr 0 <exec_normal>
  88:	4eb9 0000 0000 	jsr 0 <exec_normal>
  8e:	4878 0001      	pea 1 <exec_normal+0x1>
  92:	2f0c           	movel %a4,%sp@-
  94:	4eb9 0000 0000 	jsr 0 <exec_normal>
  9a:	508f           	addql #8,%sp
  9c:	60a4           	bras 42 <exec_normal+0x42>
  9e:	2046           	moveal %d6,%a0
  a0:	4e90           	jsr %a0@
  a2:	4a80           	tstl %d0
  a4:	67a6           	beqs 4c <exec_normal+0x4c>
  a6:	4a84           	tstl %d4
  a8:	670c           	beqs b6 <exec_normal+0xb6>
  aa:	2045           	moveal %d5,%a0
  ac:	4e90           	jsr %a0@
  ae:	4a80           	tstl %d0
  b0:	6704           	beqs b6 <exec_normal+0xb6>
  b2:	5780           	subql #3,%d0
  b4:	669e           	bnes 54 <exec_normal+0x54>
  b6:	4cdf 7878      	moveml %sp@+,%d3-%d6/%a3-%fp
  ba:	4fef 0064      	lea %sp@(100),%sp
  be:	4e75           	rts

Disassembly of section .text.exec_normal_cmd:

00000000 <exec_normal_cmd>:
   0:	2f2f 000c      	movel %sp@(12),%sp@-
   4:	4878 0001      	pea 1 <exec_normal_cmd+0x1>
   8:	42a7           	clrl %sp@-
   a:	2f2f 0014      	movel %sp@(20),%sp@-
   e:	2f2f 0014      	movel %sp@(20),%sp@-
  12:	4eb9 0000 0000 	jsr 0 <exec_normal_cmd>
  18:	4fef 0014      	lea %sp@(20),%sp
  1c:	42af 000c      	clrl %sp@(12)
  20:	42af 0008      	clrl %sp@(8)
  24:	42af 0004      	clrl %sp@(4)
  28:	4ef9 0000 0000 	jmp 0 <exec_normal_cmd>

Disassembly of section .text.ex_normal:

00000000 <ex_normal>:
   0:	4fef ff70      	lea %sp@(-144),%sp
   4:	48e7 001e      	moveml %a3-%fp,%sp@-
   8:	2a6f 00a4      	moveal %sp@(164),%a5
   c:	4ab9 0000 0000 	tstl 0 <ex_normal>
  12:	6e00 018a      	bgtw 19e <ex_normal+0x19e>
  16:	2039 0000 0000 	movel 0 <ex_normal>,%d0
  1c:	b0b9 0000 0000 	cmpl 0 <ex_normal>,%d0
  22:	6c00 026c      	bgew 290 <ex_normal+0x290>
  26:	4ab9 0000 0000 	tstl 0 <ex_normal>
  2c:	6700 015e      	beqw 18c <ex_normal+0x18c>
  30:	2655           	moveal %a5@,%a3
  32:	99cc           	subal %a4,%a4
  34:	4a13           	tstb %a3@
  36:	6740           	beqs 78 <ex_normal+0x78>
  38:	2f0b           	movel %a3,%sp@-
  3a:	2079 0000 0000 	moveal 0 <ex_normal>,%a0
  40:	4e90           	jsr %a0@
  42:	588f           	addql #4,%sp
  44:	7201           	moveq #1,%d1
  46:	b280           	cmpl %d0,%d1
  48:	6c00 016a      	bgew 1b4 <ex_normal+0x1b4>
  4c:	41f3 08ff      	lea %a3@(ffffffffffffffff,%d0:l),%a0
  50:	528b           	addql #1,%a3
  52:	0c13 ff80      	cmpib #-128,%a3@
  56:	6700 013a      	beqw 192 <ex_normal+0x192>
  5a:	b1cb           	cmpal %a3,%a0
  5c:	66f2           	bnes 50 <ex_normal+0x50>
  5e:	47e8 0001      	lea %a0@(1),%a3
  62:	4a28 0001      	tstb %a0@(1)
  66:	66d0           	bnes 38 <ex_normal+0x38>
  68:	b8fc 0000      	cmpaw #0,%a4
  6c:	6e00 0194      	bgtw 202 <ex_normal+0x202>
  70:	2039 0000 0000 	movel 0 <ex_normal>,%d0
  76:	99cc           	subal %a4,%a4
  78:	5280           	addql #1,%d0
  7a:	23c0 0000 0000 	movel %d0,0 <ex_normal>
  80:	486f 0010      	pea %sp@(16)
  84:	4eb9 0000 0000 	jsr 0 <ex_normal>
  8a:	588f           	addql #4,%sp
  8c:	4a80           	tstl %d0
  8e:	6700 00ae      	beqw 13e <ex_normal+0x13e>
  92:	47f9 0000 0000 	lea 0 <ex_normal>,%a3
  98:	4df9 0000 0000 	lea 0 <ex_normal>,%fp
  9e:	4aad 0024      	tstl %a5@(36)
  a2:	6644           	bnes e8 <ex_normal+0xe8>
  a4:	4aad 0020      	tstl %a5@(32)
  a8:	56c1           	sne %d1
  aa:	4881           	extw %d1
  ac:	48c1           	extl %d1
  ae:	b8fc 0000      	cmpaw #0,%a4
  b2:	6768           	beqs 11c <ex_normal+0x11c>
  b4:	200c           	movel %a4,%d0
  b6:	42a7           	clrl %sp@-
  b8:	4878 0001      	pea 1 <ex_normal+0x1>
  bc:	42a7           	clrl %sp@-
  be:	2f01           	movel %d1,%sp@-
  c0:	2f00           	movel %d0,%sp@-
  c2:	4e93           	jsr %a3@
  c4:	42a7           	clrl %sp@-
  c6:	42a7           	clrl %sp@-
  c8:	42a7           	clrl %sp@-
  ca:	4e96           	jsr %fp@
  cc:	4fef 0020      	lea %sp@(32),%sp
  d0:	4aad 0024      	tstl %a5@(36)
  d4:	6f68           	bles 13e <ex_normal+0x13e>
  d6:	202d 002c      	movel %a5@(44),%d0
  da:	b0ad 0028      	cmpl %a5@(40),%d0
  de:	6d5e           	blts 13e <ex_normal+0x13e>
  e0:	2039 0000 0000 	movel 0 <ex_normal>,%d0
  e6:	6656           	bnes 13e <ex_normal+0x13e>
  e8:	202d 0028      	movel %a5@(40),%d0
  ec:	2200           	movel %d0,%d1
  ee:	5281           	addql #1,%d1
  f0:	2b41 0028      	movel %d1,%a5@(40)
  f4:	2079 0000 0000 	moveal 0 <ex_normal>,%a0
  fa:	2140 001c      	movel %d0,%a0@(28)
  fe:	42a8 0020      	clrl %a0@(32)
 102:	2f08           	movel %a0,%sp@-
 104:	4eb9 0000 0000 	jsr 0 <ex_normal>
 10a:	588f           	addql #4,%sp
 10c:	4aad 0020      	tstl %a5@(32)
 110:	56c1           	sne %d1
 112:	4881           	extw %d1
 114:	48c1           	extl %d1
 116:	b8fc 0000      	cmpaw #0,%a4
 11a:	6698           	bnes b4 <ex_normal+0xb4>
 11c:	2015           	movel %a5@,%d0
 11e:	42a7           	clrl %sp@-
 120:	4878 0001      	pea 1 <ex_normal+0x1>
 124:	42a7           	clrl %sp@-
 126:	2f01           	movel %d1,%sp@-
 128:	2f00           	movel %d0,%sp@-
 12a:	4e93           	jsr %a3@
 12c:	42a7           	clrl %sp@-
 12e:	42a7           	clrl %sp@-
 130:	42a7           	clrl %sp@-
 132:	4e96           	jsr %fp@
 134:	4fef 0020      	lea %sp@(32),%sp
 138:	4aad 0024      	tstl %a5@(36)
 13c:	6e98           	bgts d6 <ex_normal+0xd6>
 13e:	4eb9 0000 0000 	jsr 0 <ex_normal>
 144:	4eb9 0000 0000 	jsr 0 <ex_normal>
 14a:	2079 0000 0000 	moveal 0 <ex_normal>,%a0
 150:	4aa8 03f6      	tstl %a0@(1014)
 154:	6770           	beqs 1c6 <ex_normal+0x1c6>
 156:	4eb9 0000 0000 	jsr 0 <ex_normal>
 15c:	486f 0010      	pea %sp@(16)
 160:	4eb9 0000 0000 	jsr 0 <ex_normal>
 166:	53b9 0000 0000 	subql #1,0 <ex_normal>
 16c:	4eb9 0000 0000 	jsr 0 <ex_normal>
 172:	4eb9 0000 0000 	jsr 0 <ex_normal>
 178:	2f0c           	movel %a4,%sp@-
 17a:	4eb9 0000 0000 	jsr 0 <ex_normal>
 180:	508f           	addql #8,%sp
 182:	4cdf 7800      	moveml %sp@+,%a3-%fp
 186:	4fef 0090      	lea %sp@(144),%sp
 18a:	4e75           	rts
 18c:	99cc           	subal %a4,%a4
 18e:	6000 fee8      	braw 78 <ex_normal+0x78>
 192:	548c           	addql #2,%a4
 194:	b1cb           	cmpal %a3,%a0
 196:	6600 feb8      	bnew 50 <ex_normal+0x50>
 19a:	6000 fec2      	braw 5e <ex_normal+0x5e>
 19e:	2f7c 0000 0000 	movel #0,%sp@(164)
 1a4:	00a4 
 1a6:	4cdf 7800      	moveml %sp@+,%a3-%fp
 1aa:	4fef 0090      	lea %sp@(144),%sp
 1ae:	4ef9 0000 0000 	jmp 0 <ex_normal>
 1b4:	204b           	moveal %a3,%a0
 1b6:	47e8 0001      	lea %a0@(1),%a3
 1ba:	4a28 0001      	tstb %a0@(1)
 1be:	6600 fe78      	bnew 38 <ex_normal+0x38>
 1c2:	6000 fea4      	braw 68 <ex_normal+0x68>
 1c6:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1cc:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1d2:	486f 0010      	pea %sp@(16)
 1d6:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1dc:	53b9 0000 0000 	subql #1,0 <ex_normal>
 1e2:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1e8:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1ee:	2f0c           	movel %a4,%sp@-
 1f0:	4eb9 0000 0000 	jsr 0 <ex_normal>
 1f6:	508f           	addql #8,%sp
 1f8:	4cdf 7800      	moveml %sp@+,%a3-%fp
 1fc:	4fef 0090      	lea %sp@(144),%sp
 200:	4e75           	rts
 202:	2f15           	movel %a5@,%sp@-
 204:	4eb9 0000 0000 	jsr 0 <ex_normal>
 20a:	588f           	addql #4,%sp
 20c:	4874 0801      	pea %a4@(1,%d0:l)
 210:	4eb9 0000 0000 	jsr 0 <ex_normal>
 216:	2840           	moveal %d0,%a4
 218:	588f           	addql #4,%sp
 21a:	4a80           	tstl %d0
 21c:	6750           	beqs 26e <ex_normal+0x26e>
 21e:	2655           	moveal %a5@,%a3
 220:	1013           	moveb %a3@,%d0
 222:	7200           	moveq #0,%d1
 224:	4a00           	tstb %d0
 226:	6746           	beqs 26e <ex_normal+0x26e>
 228:	2c41           	moveal %d1,%fp
 22a:	528e           	addql #1,%fp
 22c:	1980 1800      	moveb %d0,%a4@(0,%d1:l)
 230:	2f0b           	movel %a3,%sp@-
 232:	2079 0000 0000 	moveal 0 <ex_normal>,%a0
 238:	4e90           	jsr %a0@
 23a:	588f           	addql #4,%sp
 23c:	7201           	moveq #1,%d1
 23e:	b280           	cmpl %d0,%d1
 240:	6c64           	bges 2a6 <ex_normal+0x2a6>
 242:	43f3 08ff      	lea %a3@(ffffffffffffffff,%d0:l),%a1
 246:	220e           	movel %fp,%d1
 248:	528b           	addql #1,%a3
 24a:	2041           	moveal %d1,%a0
 24c:	5288           	addql #1,%a0
 24e:	1013           	moveb %a3@,%d0
 250:	1980 1800      	moveb %d0,%a4@(0,%d1:l)
 254:	0c00 ff80      	cmpib #-128,%d0
 258:	671e           	beqs 278 <ex_normal+0x278>
 25a:	2208           	movel %a0,%d1
 25c:	b3cb           	cmpal %a3,%a1
 25e:	66e8           	bnes 248 <ex_normal+0x248>
 260:	4234 1800      	clrb %a4@(0,%d1:l)
 264:	47e9 0001      	lea %a1@(1),%a3
 268:	1029 0001      	moveb %a1@(1),%d0
 26c:	66ba           	bnes 228 <ex_normal+0x228>
 26e:	2039 0000 0000 	movel 0 <ex_normal>,%d0
 274:	6000 fe02      	braw 78 <ex_normal+0x78>
 278:	19bc fffe 8800 	moveb #-2,%a4@(0,%a0:l)
 27e:	2001           	movel %d1,%d0
 280:	5480           	addql #2,%d0
 282:	19bc 0058 0800 	moveb #88,%a4@(0,%d0:l)
 288:	5681           	addql #3,%d1
 28a:	b3cb           	cmpal %a3,%a1
 28c:	66ba           	bnes 248 <ex_normal+0x248>
 28e:	60d0           	bras 260 <ex_normal+0x260>
 290:	2f7c 0000 0000 	movel #0,%sp@(164)
 296:	00a4 
 298:	4cdf 7800      	moveml %sp@+,%a3-%fp
 29c:	4fef 0090      	lea %sp@(144),%sp
 2a0:	4ef9 0000 0000 	jmp 0 <ex_normal>
 2a6:	220e           	movel %fp,%d1
 2a8:	224b           	moveal %a3,%a1
 2aa:	4234 1800      	clrb %a4@(0,%d1:l)
 2ae:	47e9 0001      	lea %a1@(1),%a3
 2b2:	1029 0001      	moveb %a1@(1),%d0
 2b6:	6600 ff70      	bnew 228 <ex_normal+0x228>
 2ba:	60b2           	bras 26e <ex_normal+0x26e>

Disassembly of section .text.find_cmdline_var:

00000000 <find_cmdline_var>:
   0:	4e56 fff4      	linkw %fp,#-12
   4:	206e 0008      	moveal %fp@(8),%a0
   8:	1010           	moveb %a0@,%d0
   a:	0c00 0025      	cmpib #37,%d0
   e:	6766           	beqs 76 <find_cmdline_var+0x76>
  10:	0c00 003c      	cmpib #60,%d0
  14:	6718           	beqs 2e <find_cmdline_var+0x2e>
  16:	0c00 0023      	cmpib #35,%d0
  1a:	6706           	beqs 22 <find_cmdline_var+0x22>
  1c:	70ff           	moveq #-1,%d0
  1e:	4e5e           	unlk %fp
  20:	4e75           	rts
  22:	7001           	moveq #1,%d0
  24:	206e 000c      	moveal %fp@(12),%a0
  28:	2080           	movel %d0,%a0@
  2a:	4e5e           	unlk %fp
  2c:	4e75           	rts
  2e:	42ae fff4      	clrl %fp@(-12)
  32:	5288           	addql #1,%a0
  34:	2d48 fff8      	movel %a0,%fp@(-8)
  38:	42ae fffc      	clrl %fp@(-4)
  3c:	4879 0000 0000 	pea 0 <find_cmdline_var>
  42:	4878 000c      	pea c <find_cmdline_var+0xc>
  46:	4878 000d      	pea d <find_cmdline_var+0xd>
  4a:	4879 0000 0000 	pea 0 <find_cmdline_var>
  50:	486e fff4      	pea %fp@(-12)
  54:	4eb9 0000 0000 	jsr 0 <find_cmdline_var>
  5a:	2040           	moveal %d0,%a0
  5c:	4fef 0014      	lea %sp@(20),%sp
  60:	4a80           	tstl %d0
  62:	67b8           	beqs 1c <find_cmdline_var+0x1c>
  64:	2028 0008      	movel %a0@(8),%d0
  68:	5280           	addql #1,%d0
  6a:	226e 000c      	moveal %fp@(12),%a1
  6e:	2280           	movel %d0,%a1@
  70:	2010           	movel %a0@,%d0
  72:	4e5e           	unlk %fp
  74:	4e75           	rts
  76:	7001           	moveq #1,%d0
  78:	206e 000c      	moveal %fp@(12),%a0
  7c:	2080           	movel %d0,%a0@
  7e:	7000           	moveq #0,%d0
  80:	4e5e           	unlk %fp
  82:	4e75           	rts

Disassembly of section .text.eval_vars:

00000000 <eval_vars>:
   0:	4e56 ffd0      	linkw %fp,#-48
   4:	48e7 1e1c      	moveml %d3-%d6/%a3-%a5,%sp@-
   8:	286e 0008      	moveal %fp@(8),%a4
   c:	266e 0018      	moveal %fp@(24),%a3
  10:	2a6e 001c      	moveal %fp@(28),%a5
  14:	2d7c 0000 0000 	movel #0,%fp@(-42)
  1a:	ffd6 
  1c:	42ae ffda      	clrl %fp@(-38)
  20:	4293           	clrl %a3@
  22:	bafc 0000      	cmpaw #0,%a5
  26:	6702           	beqs 2a <eval_vars+0x2a>
  28:	4295           	clrl %a5@
  2a:	2f2e 0010      	movel %fp@(16),%sp@-
  2e:	2f0c           	movel %a4,%sp@-
  30:	4eb9 0000 0000 	jsr 0 <eval_vars>
  36:	508f           	addql #8,%sp
  38:	4a80           	tstl %d0
  3a:	6d00 0142      	bltw 17e <eval_vars+0x17e>
  3e:	b9ee 000c      	cmpal %fp@(12),%a4
  42:	630a           	blss 4e <eval_vars+0x4e>
  44:	0c2c 005c ffff 	cmpib #92,%a4@(-1)
  4a:	6700 04fa      	beqw 546 <eval_vars+0x546>
  4e:	2200           	movel %d0,%d1
  50:	5581           	subql #2,%d1
  52:	7402           	moveq #2,%d2
  54:	b481           	cmpl %d1,%d2
  56:	654e           	bcss a6 <eval_vars+0xa6>
  58:	b480           	cmpl %d0,%d2
  5a:	6700 0108      	beqw 164 <eval_vars+0x164>
  5e:	5980           	subql #4,%d0
  60:	6774           	beqs d6 <eval_vars+0xd6>
  62:	7002           	moveq #2,%d0
  64:	2f00           	movel %d0,%sp@-
  66:	486e ffd6      	pea %fp@(-42)
  6a:	4eb9 0000 0000 	jsr 0 <eval_vars>
  70:	2d40 ffde      	movel %d0,%fp@(-34)
  74:	508f           	addql #8,%sp
  76:	6700 00da      	beqw 152 <eval_vars+0x152>
  7a:	2f00           	movel %d0,%sp@-
  7c:	2f2e ffd6      	movel %fp@(-42),%sp@-
  80:	4eb9 0000 0000 	jsr 0 <eval_vars>
  86:	508f           	addql #8,%sp
  88:	2d40 ffd6      	movel %d0,%fp@(-42)
  8c:	2f2e ffda      	movel %fp@(-38),%sp@-
  90:	4eb9 0000 0000 	jsr 0 <eval_vars>
  96:	202e ffd6      	movel %fp@(-42),%d0
  9a:	588f           	addql #4,%sp
  9c:	4cee 3878 ffb4 	moveml %fp@(-76),%d3-%d6/%a3-%a5
  a2:	4e5e           	unlk %fp
  a4:	4e75           	rts
  a6:	740e           	moveq #14,%d2
  a8:	b480           	cmpl %d0,%d2
  aa:	6500 00de      	bcsw 18a <eval_vars+0x18a>
  ae:	d080           	addl %d0,%d0
  b0:	303b 0806      	movew %pc@(b8 <eval_vars+0xb8>,%d0:l),%d0
  b4:	4efb 0002      	jmp %pc@(b8 <eval_vars+0xb8>,%d0:w)
  b8:	0154           	bchg %d0,%a4@
  ba:	0444 00d2      	subiw #210,%d4
  be:	00d2           	.short 0x00d2
  c0:	00d2           	.short 0x00d2
  c2:	0468 0370 0392 	subiw #880,%a0@(914)
  c8:	034e 0036      	movepl %fp@(54),%d1
  cc:	029e 02ea 0334 	andil #48890676,%fp@+
  d2:	03e2           	bset %d1,%a2@-
  d4:	040e           	.short 0x040e
  d6:	7007           	moveq #7,%d0
  d8:	2f00           	movel %d0,%sp@-
  da:	486e ffd6      	pea %fp@(-42)
  de:	4eb9 0000 0000 	jsr 0 <eval_vars>
  e4:	2d40 ffde      	movel %d0,%fp@(-34)
  e8:	508f           	addql #8,%sp
  ea:	668e           	bnes 7a <eval_vars+0x7a>
  ec:	6064           	bras 152 <eval_vars+0x152>
  ee:	4878 0003      	pea 3 <eval_vars+0x3>
  f2:	4eb9 0000 0000 	jsr 0 <eval_vars>
  f8:	2600           	movel %d0,%d3
  fa:	2d40 ffd6      	movel %d0,%fp@(-42)
  fe:	588f           	addql #4,%sp
 100:	6700 057c      	beqw 67e <eval_vars+0x67e>
 104:	2d43 ffda      	movel %d3,%fp@(-38)
 108:	2f03           	movel %d3,%sp@-
 10a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 110:	588f           	addql #4,%sp
 112:	7c00           	moveq #0,%d6
 114:	7a03           	moveq #3,%d5
 116:	2d40 ffde      	movel %d0,%fp@(-34)
 11a:	206e 0010      	moveal %fp@(16),%a0
 11e:	2810           	movel %a0@,%d4
 120:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 126:	6700 01d2      	beqw 2fa <eval_vars+0x2fa>
 12a:	486e ffde      	pea %fp@(-34)
 12e:	486e ffda      	pea %fp@(-38)
 132:	486e ffd6      	pea %fp@(-42)
 136:	2f2e 0010      	movel %fp@(16),%sp@-
 13a:	2f06           	movel %d6,%sp@-
 13c:	2f0c           	movel %a4,%sp@-
 13e:	4eb9 0000 0000 	jsr 0 <eval_vars>
 144:	8a80           	orl %d0,%d5
 146:	4fef 0018      	lea %sp@(24),%sp
 14a:	4aae ffd6      	tstl %fp@(-42)
 14e:	6600 0088      	bnew 1d8 <eval_vars+0x1d8>
 152:	26bc 0000 0000 	movel #0,%a3@
 158:	7000           	moveq #0,%d0
 15a:	4cee 3878 ffb4 	moveml %fp@(-76),%d3-%d6/%a3-%a5
 160:	4e5e           	unlk %fp
 162:	4e75           	rts
 164:	7003           	moveq #3,%d0
 166:	2f00           	movel %d0,%sp@-
 168:	486e ffd6      	pea %fp@(-42)
 16c:	4eb9 0000 0000 	jsr 0 <eval_vars>
 172:	2d40 ffde      	movel %d0,%fp@(-34)
 176:	508f           	addql #8,%sp
 178:	6600 ff00      	bnew 7a <eval_vars+0x7a>
 17c:	60d4           	bras 152 <eval_vars+0x152>
 17e:	7001           	moveq #1,%d0
 180:	206e 0010      	moveal %fp@(16),%a0
 184:	2080           	movel %d0,%a0@
 186:	7000           	moveq #0,%d0
 188:	60d0           	bras 15a <eval_vars+0x15a>
 18a:	262e ffd6      	movel %fp@(-42),%d3
 18e:	2f03           	movel %d3,%sp@-
 190:	4eb9 0000 0000 	jsr 0 <eval_vars>
 196:	588f           	addql #4,%sp
 198:	2d40 ffde      	movel %d0,%fp@(-34)
 19c:	226e 0010      	moveal %fp@(16),%a1
 1a0:	2811           	movel %a1@,%d4
 1a2:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 1a8:	6700 014e      	beqw 2f8 <eval_vars+0x2f8>
 1ac:	7c00           	moveq #0,%d6
 1ae:	7a03           	moveq #3,%d5
 1b0:	486e ffde      	pea %fp@(-34)
 1b4:	486e ffda      	pea %fp@(-38)
 1b8:	486e ffd6      	pea %fp@(-42)
 1bc:	2f2e 0010      	movel %fp@(16),%sp@-
 1c0:	2f06           	movel %d6,%sp@-
 1c2:	2f0c           	movel %a4,%sp@-
 1c4:	4eb9 0000 0000 	jsr 0 <eval_vars>
 1ca:	8a80           	orl %d0,%d5
 1cc:	4fef 0018      	lea %sp@(24),%sp
 1d0:	4aae ffd6      	tstl %fp@(-42)
 1d4:	6700 ff7c      	beqw 152 <eval_vars+0x152>
 1d8:	202e ffde      	movel %fp@(-34),%d0
 1dc:	6700 015e      	beqw 33c <eval_vars+0x33c>
 1e0:	5785           	subql #3,%d5
 1e2:	6700 fe96      	beqw 7a <eval_vars+0x7a>
 1e6:	4aae 0020      	tstl %fp@(32)
 1ea:	6706           	beqs 1f2 <eval_vars+0x1f2>
 1ec:	26bc 0000 0000 	movel #0,%a3@
 1f2:	7000           	moveq #0,%d0
 1f4:	2d40 ffd6      	movel %d0,%fp@(-42)
 1f8:	2f2e ffda      	movel %fp@(-38),%sp@-
 1fc:	4eb9 0000 0000 	jsr 0 <eval_vars>
 202:	202e ffd6      	movel %fp@(-42),%d0
 206:	588f           	addql #4,%sp
 208:	6000 fe92      	braw 9c <eval_vars+0x9c>
 20c:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 212:	0cb9 000f 423f 	cmpil #999999,0 <eval_vars>
 218:	0000 0000 
 21c:	6708           	beqs 226 <eval_vars+0x226>
 21e:	0800 000e      	btst #14,%d0
 222:	6700 034e      	beqw 572 <eval_vars+0x572>
 226:	4a40           	tstw %d0
 228:	6b00 0348      	bmiw 572 <eval_vars+0x572>
 22c:	0c2c 0025 0001 	cmpib #37,%a4@(1)
 232:	6600 033e      	bnew 572 <eval_vars+0x572>
 236:	0c2c 0025 0002 	cmpib #37,%a4@(2)
 23c:	6700 04d2      	beqw 710 <eval_vars+0x710>
 240:	7a03           	moveq #3,%d5
 242:	7801           	moveq #1,%d4
 244:	5284           	addql #1,%d4
 246:	4bf4 4800      	lea %a4@(0,%d4:l),%a5
 24a:	2d4d ffd2      	movel %a5,%fp@(-46)
 24e:	0c15 003c      	cmpib #60,%a5@
 252:	6700 03a4      	beqw 5f8 <eval_vars+0x5f8>
 256:	486e ffd2      	pea %fp@(-46)
 25a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 260:	2600           	movel %d0,%d3
 262:	222e ffd2      	movel %fp@(-46),%d1
 266:	200c           	movel %a4,%d0
 268:	d085           	addl %d5,%d0
 26a:	588f           	addql #4,%sp
 26c:	b081           	cmpl %d1,%d0
 26e:	6700 03ac      	beqw 61c <eval_vars+0x61c>
 272:	928c           	subl %a4,%d1
 274:	226e 0010      	moveal %fp@(16),%a1
 278:	2281           	movel %d1,%a1@
 27a:	0c15 003c      	cmpib #60,%a5@
 27e:	6700 0338      	beqw 5b8 <eval_vars+0x5b8>
 282:	2f03           	movel %d3,%sp@-
 284:	4eb9 0000 0000 	jsr 0 <eval_vars>
 28a:	588f           	addql #4,%sp
 28c:	4a80           	tstl %d0
 28e:	6700 0474      	beqw 704 <eval_vars+0x704>
 292:	4aae 0014      	tstl %fp@(20)
 296:	6708           	beqs 2a0 <eval_vars+0x2a0>
 298:	72ff           	moveq #-1,%d1
 29a:	206e 0014      	moveal %fp@(20),%a0
 29e:	2081           	movel %d1,%a0@
 2a0:	2240           	moveal %d0,%a1
 2a2:	2629 0064      	movel %a1@(100),%d3
 2a6:	6700 02d8      	beqw 580 <eval_vars+0x580>
 2aa:	2d43 ffd6      	movel %d3,%fp@(-42)
 2ae:	2043           	moveal %d3,%a0
 2b0:	7000           	moveq #0,%d0
 2b2:	1010           	moveb %a0@,%d0
 2b4:	307c ff82      	moveaw #-126,%a0
 2b8:	d1c0           	addal %d0,%a0
 2ba:	727e           	moveq #126,%d1
 2bc:	b280           	cmpl %d0,%d1
 2be:	660a           	bnes 2ca <eval_vars+0x2ca>
 2c0:	2243           	moveal %d3,%a1
 2c2:	7400           	moveq #0,%d2
 2c4:	1429 0001      	moveb %a1@(1),%d2
 2c8:	2042           	moveal %d2,%a0
 2ca:	b0fc 0000      	cmpaw #0,%a0
 2ce:	57c6           	seq %d6
 2d0:	4886           	extw %d6
 2d2:	48c6           	extl %d6
 2d4:	4486           	negl %d6
 2d6:	2f03           	movel %d3,%sp@-
 2d8:	4eb9 0000 0000 	jsr 0 <eval_vars>
 2de:	588f           	addql #4,%sp
 2e0:	7a03           	moveq #3,%d5
 2e2:	2d40 ffde      	movel %d0,%fp@(-34)
 2e6:	206e 0010      	moveal %fp@(16),%a0
 2ea:	2810           	movel %a0@,%d4
 2ec:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 2f2:	6706           	beqs 2fa <eval_vars+0x2fa>
 2f4:	6000 fe34      	braw 12a <eval_vars+0x12a>
 2f8:	7a03           	moveq #3,%d5
 2fa:	5284           	addql #1,%d4
 2fc:	206e 0010      	moveal %fp@(16),%a0
 300:	2084           	movel %d4,%a0@
 302:	4878 002e      	pea 2e <eval_vars+0x2e>
 306:	2f03           	movel %d3,%sp@-
 308:	4eb9 0000 0000 	jsr 0 <eval_vars>
 30e:	2d40 ffd2      	movel %d0,%fp@(-46)
 312:	508f           	addql #8,%sp
 314:	6700 fec2      	beqw 1d8 <eval_vars+0x1d8>
 318:	2f2e ffd6      	movel %fp@(-42),%sp@-
 31c:	4eb9 0000 0000 	jsr 0 <eval_vars>
 322:	222e ffd2      	movel %fp@(-46),%d1
 326:	588f           	addql #4,%sp
 328:	b081           	cmpl %d1,%d0
 32a:	6200 feac      	bhiw 1d8 <eval_vars+0x1d8>
 32e:	2001           	movel %d1,%d0
 330:	90ae ffd6      	subl %fp@(-42),%d0
 334:	2d40 ffde      	movel %d0,%fp@(-34)
 338:	6600 fea6      	bnew 1e0 <eval_vars+0x1e0>
 33c:	4aae 0020      	tstl %fp@(32)
 340:	6700 feb0      	beqw 1f2 <eval_vars+0x1f2>
 344:	5785           	subql #3,%d5
 346:	6600 fea4      	bnew 1ec <eval_vars+0x1ec>
 34a:	26bc 0000 0000 	movel #0,%a3@
 350:	7000           	moveq #0,%d0
 352:	6000 fea0      	braw 1f4 <eval_vars+0x1f4>
 356:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 35c:	2d40 ffd6      	movel %d0,%fp@(-42)
 360:	6700 0310      	beqw 672 <eval_vars+0x672>
 364:	4ab9 0000 0000 	tstl 0 <eval_vars>
 36a:	6700 02d2      	beqw 63e <eval_vars+0x63e>
 36e:	2f00           	movel %d0,%sp@-
 370:	4eb9 0000 0000 	jsr 0 <eval_vars>
 376:	2600           	movel %d0,%d3
 378:	2d40 ffd6      	movel %d0,%fp@(-42)
 37c:	2f00           	movel %d0,%sp@-
 37e:	4eb9 0000 0000 	jsr 0 <eval_vars>
 384:	508f           	addql #8,%sp
 386:	7c00           	moveq #0,%d6
 388:	7a03           	moveq #3,%d5
 38a:	2d40 ffde      	movel %d0,%fp@(-34)
 38e:	206e 0010      	moveal %fp@(16),%a0
 392:	2810           	movel %a0@,%d4
 394:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 39a:	6700 ff5e      	beqw 2fa <eval_vars+0x2fa>
 39e:	6000 fd8a      	braw 12a <eval_vars+0x12a>
 3a2:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 3a8:	6f00 033e      	blew 6e8 <eval_vars+0x6e8>
 3ac:	2f00           	movel %d0,%sp@-
 3ae:	4879 0000 0000 	pea 0 <eval_vars>
 3b4:	76e2           	moveq #-30,%d3
 3b6:	d68e           	addl %fp,%d3
 3b8:	2f03           	movel %d3,%sp@-
 3ba:	4eb9 0000 0000 	jsr 0 <eval_vars>
 3c0:	2d43 ffd6      	movel %d3,%fp@(-42)
 3c4:	2f03           	movel %d3,%sp@-
 3c6:	4eb9 0000 0000 	jsr 0 <eval_vars>
 3cc:	4fef 0010      	lea %sp@(16),%sp
 3d0:	7c00           	moveq #0,%d6
 3d2:	7a03           	moveq #3,%d5
 3d4:	2d40 ffde      	movel %d0,%fp@(-34)
 3d8:	206e 0010      	moveal %fp@(16),%a0
 3dc:	2810           	movel %a0@,%d4
 3de:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 3e4:	6700 ff14      	beqw 2fa <eval_vars+0x2fa>
 3e8:	6000 fd40      	braw 12a <eval_vars+0x12a>
 3ec:	2639 0000 0000 	movel 0 <eval_vars>,%d3
 3f2:	2d43 ffd6      	movel %d3,%fp@(-42)
 3f6:	6600 fd10      	bnew 108 <eval_vars+0x108>
 3fa:	26bc 0000 0000 	movel #0,%a3@
 400:	7000           	moveq #0,%d0
 402:	6000 fd56      	braw 15a <eval_vars+0x15a>
 406:	4878 0002      	pea 2 <eval_vars+0x2>
 40a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 410:	2600           	movel %d0,%d3
 412:	2d40 ffd6      	movel %d0,%fp@(-42)
 416:	588f           	addql #4,%sp
 418:	6600 fcea      	bnew 104 <eval_vars+0x104>
 41c:	26bc 0000 0000 	movel #0,%a3@
 422:	7000           	moveq #0,%d0
 424:	6000 fd34      	braw 15a <eval_vars+0x15a>
 428:	4878 0001      	pea 1 <eval_vars+0x1>
 42c:	4eb9 0000 0000 	jsr 0 <eval_vars>
 432:	2600           	movel %d0,%d3
 434:	2d40 ffd6      	movel %d0,%fp@(-42)
 438:	588f           	addql #4,%sp
 43a:	6600 fcc8      	bnew 104 <eval_vars+0x104>
 43e:	26bc 0000 0000 	movel #0,%a3@
 444:	7000           	moveq #0,%d0
 446:	6000 fd12      	braw 15a <eval_vars+0x15a>
 44a:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 450:	0680 07ff ffff 	addil #134217727,%d0
 456:	eb88           	lsll #5,%d0
 458:	d0b9 0000 0000 	addl 0 <eval_vars>,%d0
 45e:	2040           	moveal %d0,%a0
 460:	4aa8 0004      	tstl %a0@(4)
 464:	6700 0146      	beqw 5ac <eval_vars+0x5ac>
 468:	2010           	movel %a0@,%d0
 46a:	6700 0140      	beqw 5ac <eval_vars+0x5ac>
 46e:	2f00           	movel %d0,%sp@-
 470:	4879 0000 0000 	pea 0 <eval_vars>
 476:	76e2           	moveq #-30,%d3
 478:	d68e           	addl %fp,%d3
 47a:	2f03           	movel %d3,%sp@-
 47c:	4eb9 0000 0000 	jsr 0 <eval_vars>
 482:	2d43 ffd6      	movel %d3,%fp@(-42)
 486:	2f03           	movel %d3,%sp@-
 488:	4eb9 0000 0000 	jsr 0 <eval_vars>
 48e:	4fef 0010      	lea %sp@(16),%sp
 492:	7c00           	moveq #0,%d6
 494:	7a03           	moveq #3,%d5
 496:	6000 ff3c      	braw 3d4 <eval_vars+0x3d4>
 49a:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 4a0:	0680 07ff ffff 	addil #134217727,%d0
 4a6:	eb88           	lsll #5,%d0
 4a8:	2079 0000 0000 	moveal 0 <eval_vars>,%a0
 4ae:	2030 0800      	movel %a0@(0,%d0:l),%d0
 4b2:	d0b9 0000 0000 	addl 0 <eval_vars>,%d0
 4b8:	66b4           	bnes 46e <eval_vars+0x46e>
 4ba:	26bc 0000 0000 	movel #0,%a3@
 4c0:	7000           	moveq #0,%d0
 4c2:	6000 fc96      	braw 15a <eval_vars+0x15a>
 4c6:	2039 0000 0000 	movel 0 <eval_vars>,%d0
 4cc:	6f00 020e      	blew 6dc <eval_vars+0x6dc>
 4d0:	2f00           	movel %d0,%sp@-
 4d2:	4879 0000 0000 	pea 0 <eval_vars>
 4d8:	76e2           	moveq #-30,%d3
 4da:	d68e           	addl %fp,%d3
 4dc:	2f03           	movel %d3,%sp@-
 4de:	4eb9 0000 0000 	jsr 0 <eval_vars>
 4e4:	2d43 ffd6      	movel %d3,%fp@(-42)
 4e8:	2f03           	movel %d3,%sp@-
 4ea:	4eb9 0000 0000 	jsr 0 <eval_vars>
 4f0:	4fef 0010      	lea %sp@(16),%sp
 4f4:	7c00           	moveq #0,%d6
 4f6:	7a03           	moveq #3,%d5
 4f8:	6000 feda      	braw 3d4 <eval_vars+0x3d4>
 4fc:	0c2c 0023 0001 	cmpib #35,%a4@(1)
 502:	6700 0186      	beqw 68a <eval_vars+0x68a>
 506:	7a02           	moveq #2,%d5
 508:	7800           	moveq #0,%d4
 50a:	5284           	addql #1,%d4
 50c:	4bf4 4800      	lea %a4@(0,%d4:l),%a5
 510:	2d4d ffd2      	movel %a5,%fp@(-46)
 514:	0c15 003c      	cmpib #60,%a5@
 518:	6600 fd3c      	bnew 256 <eval_vars+0x256>
 51c:	6000 00da      	braw 5f8 <eval_vars+0x5f8>
 520:	42a7           	clrl %sp@-
 522:	4878 0001      	pea 1 <eval_vars+0x1>
 526:	4878 0005      	pea 5 <eval_vars+0x5>
 52a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 530:	2600           	movel %d0,%d3
 532:	2d40 ffd6      	movel %d0,%fp@(-42)
 536:	4fef 000c      	lea %sp@(12),%sp
 53a:	6700 fc16      	beqw 152 <eval_vars+0x152>
 53e:	2d43 ffda      	movel %d3,%fp@(-38)
 542:	6000 fbc4      	braw 108 <eval_vars+0x108>
 546:	226e 0010      	moveal %fp@(16),%a1
 54a:	4291           	clrl %a1@
 54c:	2f0c           	movel %a4,%sp@-
 54e:	4eb9 0000 0000 	jsr 0 <eval_vars>
 554:	588f           	addql #4,%sp
 556:	2040           	moveal %d0,%a0
 558:	4868 0001      	pea %a0@(1)
 55c:	2f0c           	movel %a4,%sp@-
 55e:	486c ffff      	pea %a4@(-1)
 562:	4eb9 0000 0000 	jsr 0 <eval_vars>
 568:	4fef 000c      	lea %sp@(12),%sp
 56c:	7000           	moveq #0,%d0
 56e:	6000 fbea      	braw 15a <eval_vars+0x15a>
 572:	2079 0000 0000 	moveal 0 <eval_vars>,%a0
 578:	2628 0064      	movel %a0@(100),%d3
 57c:	6600 fd2c      	bnew 2aa <eval_vars+0x2aa>
 580:	2d7c 0000 0000 	movel #0,%fp@(-42)
 586:	ffd6 
 588:	7000           	moveq #0,%d0
 58a:	263c 0000 0000 	movel #0,%d3
 590:	7c00           	moveq #0,%d6
 592:	7a00           	moveq #0,%d5
 594:	2d40 ffde      	movel %d0,%fp@(-34)
 598:	206e 0010      	moveal %fp@(16),%a0
 59c:	2810           	movel %a0@,%d4
 59e:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 5a4:	6700 fd54      	beqw 2fa <eval_vars+0x2fa>
 5a8:	6000 fb80      	braw 12a <eval_vars+0x12a>
 5ac:	26bc 0000 0000 	movel #0,%a3@
 5b2:	7000           	moveq #0,%d0
 5b4:	6000 fba4      	braw 15a <eval_vars+0x15a>
 5b8:	4a83           	tstl %d3
 5ba:	6700 0138      	beqw 6f4 <eval_vars+0x6f4>
 5be:	ba81           	cmpl %d1,%d5
 5c0:	6200 0154      	bhiw 716 <eval_vars+0x716>
 5c4:	4878 0039      	pea 39 <eval_vars+0x39>
 5c8:	4eb9 0000 0000 	jsr 0 <eval_vars>
 5ce:	2f03           	movel %d3,%sp@-
 5d0:	2f00           	movel %d0,%sp@-
 5d2:	4eb9 0000 0000 	jsr 0 <eval_vars>
 5d8:	2600           	movel %d0,%d3
 5da:	2d40 ffd6      	movel %d0,%fp@(-42)
 5de:	4fef 000c      	lea %sp@(12),%sp
 5e2:	6700 fb6e      	beqw 152 <eval_vars+0x152>
 5e6:	2f03           	movel %d3,%sp@-
 5e8:	4eb9 0000 0000 	jsr 0 <eval_vars>
 5ee:	588f           	addql #4,%sp
 5f0:	7c00           	moveq #0,%d6
 5f2:	7a03           	moveq #3,%d5
 5f4:	6000 fb20      	braw 116 <eval_vars+0x116>
 5f8:	41ed 0001      	lea %a5@(1),%a0
 5fc:	2d48 ffd2      	movel %a0,%fp@(-46)
 600:	486e ffd2      	pea %fp@(-46)
 604:	4eb9 0000 0000 	jsr 0 <eval_vars>
 60a:	2600           	movel %d0,%d3
 60c:	222e ffd2      	movel %fp@(-46),%d1
 610:	200c           	movel %a4,%d0
 612:	d085           	addl %d5,%d0
 614:	588f           	addql #4,%sp
 616:	b081           	cmpl %d1,%d0
 618:	6600 fc58      	bnew 272 <eval_vars+0x272>
 61c:	0c15 002d      	cmpib #45,%a5@
 620:	6600 fc50      	bnew 272 <eval_vars+0x272>
 624:	5381           	subql #1,%d1
 626:	2d41 ffd2      	movel %d1,%fp@(-46)
 62a:	928c           	subl %a4,%d1
 62c:	226e 0010      	moveal %fp@(16),%a1
 630:	2281           	movel %d1,%a1@
 632:	0c15 003c      	cmpib #60,%a5@
 636:	6600 fc4a      	bnew 282 <eval_vars+0x282>
 63a:	6000 ff7c      	braw 5b8 <eval_vars+0x5b8>
 63e:	7201           	moveq #1,%d1
 640:	23c1 0000 0000 	movel %d1,0 <eval_vars>
 646:	42a7           	clrl %sp@-
 648:	2f00           	movel %d0,%sp@-
 64a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 650:	2d40 ffd6      	movel %d0,%fp@(-42)
 654:	2f39 0000 0000 	movel 0 <eval_vars>,%sp@-
 65a:	4eb9 0000 0000 	jsr 0 <eval_vars>
 660:	202e ffd6      	movel %fp@(-42),%d0
 664:	23c0 0000 0000 	movel %d0,0 <eval_vars>
 66a:	4fef 000c      	lea %sp@(12),%sp
 66e:	6600 fcfe      	bnew 36e <eval_vars+0x36e>
 672:	26bc 0000 0000 	movel #0,%a3@
 678:	7000           	moveq #0,%d0
 67a:	6000 fade      	braw 15a <eval_vars+0x15a>
 67e:	26bc 0000 0000 	movel #0,%a3@
 684:	7000           	moveq #0,%d0
 686:	6000 fad2      	braw 15a <eval_vars+0x15a>
 68a:	7802           	moveq #2,%d4
 68c:	4eb9 0000 0000 	jsr 0 <eval_vars>
 692:	2600           	movel %d0,%d3
 694:	2d40 ffd6      	movel %d0,%fp@(-42)
 698:	2d40 ffda      	movel %d0,%fp@(-38)
 69c:	206e 0010      	moveal %fp@(16),%a0
 6a0:	2084           	movel %d4,%a0@
 6a2:	bafc 0000      	cmpaw #0,%a5
 6a6:	6704           	beqs 6ac <eval_vars+0x6ac>
 6a8:	7001           	moveq #1,%d0
 6aa:	2a80           	movel %d0,%a5@
 6ac:	2f03           	movel %d3,%sp@-
 6ae:	4eb9 0000 0000 	jsr 0 <eval_vars>
 6b4:	588f           	addql #4,%sp
 6b6:	2d40 ffde      	movel %d0,%fp@(-34)
 6ba:	0c34 003c 4800 	cmpib #60,%a4@(0,%d4:l)
 6c0:	6700 fc36      	beqw 2f8 <eval_vars+0x2f8>
 6c4:	4a80           	tstl %d0
 6c6:	6600 f9b2      	bnew 7a <eval_vars+0x7a>
 6ca:	4aae 0020      	tstl %fp@(32)
 6ce:	6700 fb22      	beqw 1f2 <eval_vars+0x1f2>
 6d2:	26bc 0000 0000 	movel #0,%a3@
 6d8:	6000 fc76      	braw 350 <eval_vars+0x350>
 6dc:	26bc 0000 0000 	movel #0,%a3@
 6e2:	7000           	moveq #0,%d0
 6e4:	6000 fa74      	braw 15a <eval_vars+0x15a>
 6e8:	26bc 0000 0000 	movel #0,%a3@
 6ee:	7000           	moveq #0,%d0
 6f0:	6000 fa68      	braw 15a <eval_vars+0x15a>
 6f4:	b284           	cmpl %d4,%d1
 6f6:	6300 fb8a      	blsw 282 <eval_vars+0x282>
 6fa:	206e 0010      	moveal %fp@(16),%a0
 6fe:	2084           	movel %d4,%a0@
 700:	6000 fb80      	braw 282 <eval_vars+0x282>
 704:	26bc 0000 0000 	movel #0,%a3@
 70a:	7000           	moveq #0,%d0
 70c:	6000 fa4c      	braw 15a <eval_vars+0x15a>
 710:	7803           	moveq #3,%d4
 712:	6000 ff78      	braw 68c <eval_vars+0x68c>
 716:	2284           	movel %d4,%a1@
 718:	7000           	moveq #0,%d0
 71a:	6000 fa3e      	braw 15a <eval_vars+0x15a>

Disassembly of section .text.expand_filename:

00000000 <expand_filename>:
   0:	4e56 fe84      	linkw %fp,#-380
   4:	48e7 1f1c      	moveml %d3-%d7/%a3-%a5,%sp@-
   8:	286e 0008      	moveal %fp@(8),%a4
   c:	2e2e 000c      	movel %fp@(12),%d7
  10:	262e 0010      	movel %fp@(16),%d3
  14:	2f0c           	movel %a4,%sp@-
  16:	4eb9 0000 0000 	jsr 0 <expand_filename>
  1c:	2d40 fe94      	movel %d0,%fp@(-364)
  20:	2f00           	movel %d0,%sp@-
  22:	4eb9 0000 0000 	jsr 0 <expand_filename>
  28:	2d40 fe8c      	movel %d0,%fp@(-372)
  2c:	206e fe94      	moveal %fp@(-364),%a0
  30:	1010           	moveb %a0@,%d0
  32:	508f           	addql #8,%sp
  34:	6700 0130      	beqw 166 <expand_filename+0x166>
  38:	4bf9 0000 0000 	lea 0 <expand_filename>,%a5
  3e:	2c0e           	movel %fp,%d6
  40:	0686 ffff fe98 	addil #-360,%d6
  46:	7a3c           	moveq #60,%d5
  48:	da8c           	addl %a4,%d5
  4a:	280e           	movel %fp,%d4
  4c:	0684 ffff fe90 	addil #-368,%d4
  52:	0c00 0060      	cmpib #96,%d0
  56:	660a           	bnes 62 <expand_filename+0x62>
  58:	0c28 003d 0001 	cmpib #61,%a0@(1)
  5e:	6700 029a      	beqw 2fa <expand_filename+0x2fa>
  62:	0280 0000 00ff 	andil #255,%d0
  68:	2f00           	movel %d0,%sp@-
  6a:	4879 0000 0000 	pea 0 <expand_filename>
  70:	4e95           	jsr %a5@
  72:	508f           	addql #8,%sp
  74:	4a80           	tstl %d0
  76:	6700 02c0      	beqw 338 <expand_filename+0x338>
  7a:	4878 0001      	pea 1 <expand_filename+0x1>
  7e:	2f06           	movel %d6,%sp@-
  80:	2f03           	movel %d3,%sp@-
  82:	2f05           	movel %d5,%sp@-
  84:	2f04           	movel %d4,%sp@-
  86:	2f14           	movel %a4@,%sp@-
  88:	2f2e fe94      	movel %fp@(-364),%sp@-
  8c:	4eb9 0000 0000 	jsr 0 <expand_filename>
  92:	2d40 fe84      	movel %d0,%fp@(-380)
  96:	4fef 001c      	lea %sp@(28),%sp
  9a:	2043           	moveal %d3,%a0
  9c:	4a90           	tstl %a0@
  9e:	6600 024e      	bnew 2ee <expand_filename+0x2ee>
  a2:	4a80           	tstl %d0
  a4:	6700 02aa      	beqw 350 <expand_filename+0x350>
  a8:	4878 0024      	pea 24 <expand_filename+0x24>
  ac:	2f2e fe84      	movel %fp@(-380),%sp@-
  b0:	4e95           	jsr %a5@
  b2:	508f           	addql #8,%sp
  b4:	4a80           	tstl %d0
  b6:	6700 01a2      	beqw 25a <expand_filename+0x25a>
  ba:	2f2e fe84      	movel %fp@(-380),%sp@-
  be:	4eb9 0000 0000 	jsr 0 <expand_filename>
  c4:	2640           	moveal %d0,%a3
  c6:	2f2e fe84      	movel %fp@(-380),%sp@-
  ca:	2d7c 0000 0000 	movel #0,%fp@(-380)
  d0:	fe84 
  d2:	41f9 0000 0000 	lea 0 <expand_filename>,%a0
  d8:	4e90           	jsr %a0@
  da:	508f           	addql #8,%sp
  dc:	4aac 0044      	tstl %a4@(68)
  e0:	6600 019e      	bnew 280 <expand_filename+0x280>
  e4:	202c 0014      	movel %a4@(20),%d0
  e8:	4aae fe98      	tstl %fp@(-360)
  ec:	662e           	bnes 11c <expand_filename+0x11c>
  ee:	0c80 0000 010d 	cmpil #269,%d0
  f4:	673a           	beqs 130 <expand_filename+0x130>
  f6:	6e00 026e      	bgtw 366 <expand_filename+0x366>
  fa:	0c80 0000 00c4 	cmpil #196,%d0
 100:	672e           	beqs 130 <expand_filename+0x130>
 102:	2200           	movel %d0,%d1
 104:	0c80 0000 00c4 	cmpil #196,%d0
 10a:	6e00 02b6      	bgtw 3c2 <expand_filename+0x3c2>
 10e:	0681 ffff ff45 	addil #-187,%d1
 114:	7401           	moveq #1,%d2
 116:	b481           	cmpl %d1,%d2
 118:	6500 026a      	bcsw 384 <expand_filename+0x384>
 11c:	0c80 0000 0248 	cmpil #584,%d0
 122:	6700 015c      	beqw 280 <expand_filename+0x280>
 126:	0c80 0000 01f6 	cmpil #502,%d0
 12c:	6700 0152      	beqw 280 <expand_filename+0x280>
 130:	2f07           	movel %d7,%sp@-
 132:	2f0b           	movel %a3,%sp@-
 134:	2f2e fe90      	movel %fp@(-368),%sp@-
 138:	2f2e fe94      	movel %fp@(-364),%sp@-
 13c:	2f0c           	movel %a4,%sp@-
 13e:	4eb9 0000 0000 	jsr 0 <expand_filename>
 144:	2d40 fe94      	movel %d0,%fp@(-364)
 148:	2f0b           	movel %a3,%sp@-
 14a:	206e fe84      	moveal %fp@(-380),%a0
 14e:	4e90           	jsr %a0@
 150:	206e fe94      	moveal %fp@(-364),%a0
 154:	4fef 0018      	lea %sp@(24),%sp
 158:	b0fc 0000      	cmpaw #0,%a0
 15c:	6700 0190      	beqw 2ee <expand_filename+0x2ee>
 160:	1010           	moveb %a0@,%d0
 162:	6600 feee      	bnew 52 <expand_filename+0x52>
 166:	082c 0004 001b 	btst #4,%a4@(27)
 16c:	6700 00e0      	beqw 24e <expand_filename+0x24e>
 170:	4aac 0044      	tstl %a4@(68)
 174:	6600 00d8      	bnew 24e <expand_filename+0x24e>
 178:	4aae fe8c      	tstl %fp@(-372)
 17c:	6700 02c0      	beqw 43e <expand_filename+0x43e>
 180:	4878 0024      	pea 24 <expand_filename+0x24>
 184:	2f14           	movel %a4@,%sp@-
 186:	47f9 0000 0000 	lea 0 <expand_filename>,%a3
 18c:	4e93           	jsr %a3@
 18e:	508f           	addql #8,%sp
 190:	4a80           	tstl %d0
 192:	6700 0292      	beqw 426 <expand_filename+0x426>
 196:	42a7           	clrl %sp@-
 198:	4878 0001      	pea 1 <expand_filename+0x1>
 19c:	4879 0000 0000 	pea 0 <expand_filename>
 1a2:	4878 0400      	pea 400 <expand_filename+0x400>
 1a6:	2f39 0000 0000 	movel 0 <expand_filename>,%sp@-
 1ac:	2f14           	movel %a4@,%sp@-
 1ae:	4eb9 0000 0000 	jsr 0 <expand_filename>
 1b4:	2f39 0000 0000 	movel 0 <expand_filename>,%sp@-
 1ba:	4eb9 0000 0000 	jsr 0 <expand_filename>
 1c0:	2800           	movel %d0,%d4
 1c2:	2639 0000 0000 	movel 0 <expand_filename>,%d3
 1c8:	2d43 fe94      	movel %d3,%fp@(-364)
 1cc:	4fef 001c      	lea %sp@(28),%sp
 1d0:	6600 022e      	bnew 400 <expand_filename+0x400>
 1d4:	4a84           	tstl %d4
 1d6:	6700 0266      	beqw 43e <expand_filename+0x43e>
 1da:	260e           	movel %fp,%d3
 1dc:	0683 ffff fe9c 	addil #-356,%d3
 1e2:	2f03           	movel %d3,%sp@-
 1e4:	4eb9 0000 0000 	jsr 0 <expand_filename>
 1ea:	7002           	moveq #2,%d0
 1ec:	2d40 fea0      	movel %d0,%fp@(-352)
 1f0:	588f           	addql #4,%sp
 1f2:	203c 0000 0911 	movel #2321,%d0
 1f8:	4ab9 0000 0000 	tstl 0 <expand_filename>
 1fe:	6606           	bnes 206 <expand_filename+0x206>
 200:	203c 0000 0811 	movel #2065,%d0
 206:	4878 0002      	pea 2 <expand_filename+0x2>
 20a:	2f00           	movel %d0,%sp@-
 20c:	42a7           	clrl %sp@-
 20e:	2f14           	movel %a4@,%sp@-
 210:	2f03           	movel %d3,%sp@-
 212:	4eb9 0000 0000 	jsr 0 <expand_filename>
 218:	2600           	movel %d0,%d3
 21a:	2d40 fe94      	movel %d0,%fp@(-364)
 21e:	4fef 0014      	lea %sp@(20),%sp
 222:	6700 00ca      	beqw 2ee <expand_filename+0x2ee>
 226:	2814           	movel %a4@,%d4
 228:	2f04           	movel %d4,%sp@-
 22a:	4eb9 0000 0000 	jsr 0 <expand_filename>
 230:	2e87           	movel %d7,%sp@
 232:	2f03           	movel %d3,%sp@-
 234:	2f00           	movel %d0,%sp@-
 236:	2f04           	movel %d4,%sp@-
 238:	2f0c           	movel %a4,%sp@-
 23a:	4eb9 0000 0000 	jsr 0 <expand_filename>
 240:	2f2e fe94      	movel %fp@(-364),%sp@-
 244:	4eb9 0000 0000 	jsr 0 <expand_filename>
 24a:	4fef 0018      	lea %sp@(24),%sp
 24e:	7001           	moveq #1,%d0
 250:	4cee 38f8 fe64 	moveml %fp@(-412),%d3-%d7/%a3-%a5
 256:	4e5e           	unlk %fp
 258:	4e75           	rts
 25a:	4878 007e      	pea 7e <expand_filename+0x7e>
 25e:	2f2e fe84      	movel %fp@(-380),%sp@-
 262:	4e95           	jsr %a5@
 264:	508f           	addql #8,%sp
 266:	4a80           	tstl %d0
 268:	6600 fe50      	bnew ba <expand_filename+0xba>
 26c:	266e fe84      	moveal %fp@(-380),%a3
 270:	2d7c 0000 0000 	movel #0,%fp@(-380)
 276:	fe84 
 278:	4aac 0044      	tstl %a4@(68)
 27c:	6700 fe66      	beqw e4 <expand_filename+0xe4>
 280:	4878 0021      	pea 21 <expand_filename+0x21>
 284:	2f0b           	movel %a3,%sp@-
 286:	4eb9 0000 0000 	jsr 0 <expand_filename>
 28c:	508f           	addql #8,%sp
 28e:	4a80           	tstl %d0
 290:	6700 fe9e      	beqw 130 <expand_filename+0x130>
 294:	4879 0000 0000 	pea 0 <expand_filename>
 29a:	2f0b           	movel %a3,%sp@-
 29c:	4eb9 0000 0000 	jsr 0 <expand_filename>
 2a2:	508f           	addql #8,%sp
 2a4:	4a80           	tstl %d0
 2a6:	6700 fe88      	beqw 130 <expand_filename+0x130>
 2aa:	2f0b           	movel %a3,%sp@-
 2ac:	2d40 fe88      	movel %d0,%fp@(-376)
 2b0:	206e fe84      	moveal %fp@(-380),%a0
 2b4:	4e90           	jsr %a0@
 2b6:	588f           	addql #4,%sp
 2b8:	202e fe88      	movel %fp@(-376),%d0
 2bc:	2640           	moveal %d0,%a3
 2be:	2f07           	movel %d7,%sp@-
 2c0:	2f0b           	movel %a3,%sp@-
 2c2:	2f2e fe90      	movel %fp@(-368),%sp@-
 2c6:	2f2e fe94      	movel %fp@(-364),%sp@-
 2ca:	2f0c           	movel %a4,%sp@-
 2cc:	4eb9 0000 0000 	jsr 0 <expand_filename>
 2d2:	2d40 fe94      	movel %d0,%fp@(-364)
 2d6:	2f0b           	movel %a3,%sp@-
 2d8:	206e fe84      	moveal %fp@(-380),%a0
 2dc:	4e90           	jsr %a0@
 2de:	206e fe94      	moveal %fp@(-364),%a0
 2e2:	4fef 0018      	lea %sp@(24),%sp
 2e6:	b0fc 0000      	cmpaw #0,%a0
 2ea:	6600 fe74      	bnew 160 <expand_filename+0x160>
 2ee:	7000           	moveq #0,%d0
 2f0:	4cee 38f8 fe64 	moveml %fp@(-412),%d3-%d7/%a3-%a5
 2f6:	4e5e           	unlk %fp
 2f8:	4e75           	rts
 2fa:	5488           	addql #2,%a0
 2fc:	2d48 fe94      	movel %a0,%fp@(-364)
 300:	42a7           	clrl %sp@-
 302:	486e fe94      	pea %fp@(-364)
 306:	4eb9 0000 0000 	jsr 0 <expand_filename>
 30c:	226e fe94      	moveal %fp@(-364),%a1
 310:	1011           	moveb %a1@,%d0
 312:	508f           	addql #8,%sp
 314:	0c00 0060      	cmpib #96,%d0
 318:	6722           	beqs 33c <expand_filename+0x33c>
 31a:	4a00           	tstb %d0
 31c:	6700 fe48      	beqw 166 <expand_filename+0x166>
 320:	0280 0000 00ff 	andil #255,%d0
 326:	2f00           	movel %d0,%sp@-
 328:	4879 0000 0000 	pea 0 <expand_filename>
 32e:	4e95           	jsr %a5@
 330:	508f           	addql #8,%sp
 332:	4a80           	tstl %d0
 334:	6600 fd44      	bnew 7a <expand_filename+0x7a>
 338:	226e fe94      	moveal %fp@(-364),%a1
 33c:	41e9 0001      	lea %a1@(1),%a0
 340:	2d48 fe94      	movel %a0,%fp@(-364)
 344:	1029 0001      	moveb %a1@(1),%d0
 348:	6600 fd08      	bnew 52 <expand_filename+0x52>
 34c:	6000 fe18      	braw 166 <expand_filename+0x166>
 350:	206e fe94      	moveal %fp@(-364),%a0
 354:	d1ee fe90      	addal %fp@(-368),%a0
 358:	2d48 fe94      	movel %a0,%fp@(-364)
 35c:	1010           	moveb %a0@,%d0
 35e:	6600 fcf2      	bnew 52 <expand_filename+0x52>
 362:	6000 fe02      	braw 166 <expand_filename+0x166>
 366:	0c80 0000 01f6 	cmpil #502,%d0
 36c:	6700 ff12      	beqw 280 <expand_filename+0x280>
 370:	0c80 0000 0248 	cmpil #584,%d0
 376:	6700 ff08      	beqw 280 <expand_filename+0x280>
 37a:	0c80 0000 0126 	cmpil #294,%d0
 380:	6700 fdae      	beqw 130 <expand_filename+0x130>
 384:	1013           	moveb %a3@,%d0
 386:	6700 fda8      	beqw 130 <expand_filename+0x130>
 38a:	204b           	moveal %a3,%a0
 38c:	0280 0000 00ff 	andil #255,%d0
 392:	2f00           	movel %d0,%sp@-
 394:	4879 0000 0000 	pea 0 <expand_filename>
 39a:	2d48 fe88      	movel %a0,%fp@(-376)
 39e:	4e95           	jsr %a5@
 3a0:	508f           	addql #8,%sp
 3a2:	206e fe88      	moveal %fp@(-376),%a0
 3a6:	4a80           	tstl %d0
 3a8:	6628           	bnes 3d2 <expand_filename+0x3d2>
 3aa:	5288           	addql #1,%a0
 3ac:	1010           	moveb %a0@,%d0
 3ae:	66dc           	bnes 38c <expand_filename+0x38c>
 3b0:	222c 0044      	movel %a4@(68),%d1
 3b4:	4a81           	tstl %d1
 3b6:	6600 fec8      	bnew 280 <expand_filename+0x280>
 3ba:	202c 0014      	movel %a4@(20),%d0
 3be:	6000 fd5c      	braw 11c <expand_filename+0x11c>
 3c2:	0681 ffff fefc 	addil #-260,%d1
 3c8:	7401           	moveq #1,%d2
 3ca:	b481           	cmpl %d1,%d2
 3cc:	6400 fd4e      	bccw 11c <expand_filename+0x11c>
 3d0:	60b2           	bras 384 <expand_filename+0x384>
 3d2:	4879 0000 0000 	pea 0 <expand_filename>
 3d8:	2f0b           	movel %a3,%sp@-
 3da:	4eb9 0000 0000 	jsr 0 <expand_filename>
 3e0:	508f           	addql #8,%sp
 3e2:	4a80           	tstl %d0
 3e4:	67ca           	beqs 3b0 <expand_filename+0x3b0>
 3e6:	2f0b           	movel %a3,%sp@-
 3e8:	2d40 fe88      	movel %d0,%fp@(-376)
 3ec:	206e fe84      	moveal %fp@(-380),%a0
 3f0:	4e90           	jsr %a0@
 3f2:	222c 0044      	movel %a4@(68),%d1
 3f6:	588f           	addql #4,%sp
 3f8:	202e fe88      	movel %fp@(-376),%d0
 3fc:	2640           	moveal %d0,%a3
 3fe:	60b4           	bras 3b4 <expand_filename+0x3b4>
 400:	2a14           	movel %a4@,%d5
 402:	2f05           	movel %d5,%sp@-
 404:	4eb9 0000 0000 	jsr 0 <expand_filename>
 40a:	2e87           	movel %d7,%sp@
 40c:	2f03           	movel %d3,%sp@-
 40e:	2f00           	movel %d0,%sp@-
 410:	2f05           	movel %d5,%sp@-
 412:	2f0c           	movel %a4,%sp@-
 414:	4eb9 0000 0000 	jsr 0 <expand_filename>
 41a:	4fef 0014      	lea %sp@(20),%sp
 41e:	4a84           	tstl %d4
 420:	6600 fdb8      	bnew 1da <expand_filename+0x1da>
 424:	6018           	bras 43e <expand_filename+0x43e>
 426:	4878 007e      	pea 7e <expand_filename+0x7e>
 42a:	2f14           	movel %a4@,%sp@-
 42c:	4e93           	jsr %a3@
 42e:	508f           	addql #8,%sp
 430:	4a80           	tstl %d0
 432:	6600 fd62      	bnew 196 <expand_filename+0x196>
 436:	42ae fe94      	clrl %fp@(-364)
 43a:	6000 fd9e      	braw 1da <expand_filename+0x1da>
 43e:	2f14           	movel %a4@,%sp@-
 440:	4eb9 0000 0000 	jsr 0 <expand_filename>
 446:	588f           	addql #4,%sp
 448:	7001           	moveq #1,%d0
 44a:	6000 fe04      	braw 250 <expand_filename+0x250>

Disassembly of section .text.do_cmdline:

00000000 <do_cmdline>:
       0:	4e56 f998      	linkw %fp,#-1640
       4:	48e7 1f1c      	moveml %d3-%d7/%a3-%a5,%sp@-
       8:	262e 0008      	movel %fp@(8),%d3
       c:	2e2e 0010      	movel %fp@(16),%d7
      10:	42ae fa08      	clrl %fp@(-1528)
      14:	42ae fa0c      	clrl %fp@(-1524)
      18:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1592)
      1e:	f9c8 
      20:	41ee fa0c      	lea %fp@(-1524),%a0
      24:	23c8 0000 0000 	movel %a0,0 <do_cmdline>
      2a:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
      30:	0c80 0000 00c7 	cmpil #199,%d0
      36:	6f0a           	bles 42 <do_cmdline+0x42>
      38:	b0b9 0000 0000 	cmpl 0 <do_cmdline>,%d0
      3e:	6c00 0e5e      	bgew e9e <do_cmdline+0xe9e>
      42:	5280           	addql #1,%d0
      44:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
      4a:	4878 0490      	pea 490 <do_cmdline+0x490>
      4e:	42a7           	clrl %sp@-
      50:	486e fb70      	pea %fp@(-1168)
      54:	4eb9 0000 0000 	jsr 0 <do_cmdline>
      5a:	70ff           	moveq #-1,%d0
      5c:	2d40 ffee      	movel %d0,%fp@(-18)
      60:	4878 000a      	pea a <do_cmdline+0xa>
      64:	4878 0008      	pea 8 <do_cmdline+0x8>
      68:	486e fa18      	pea %fp@(-1512)
      6c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
      72:	4fef 0018      	lea %sp@(24),%sp
      76:	2a47           	moveal %d7,%a5
      78:	0cae 0000 0000 	cmpil #0,%fp@(12)
      7e:	000c 
      80:	6600 138e      	bnew 1410 <do_cmdline+0x1410>
      84:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
      8a:	202d 000c      	movel %a5@(12),%d0
      8e:	2a6d 0010      	moveal %a5@(16),%a5
      92:	0c80 0000 0000 	cmpil #0,%d0
      98:	67f0           	beqs 8a <do_cmdline+0x8a>
      9a:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
      a0:	2047           	moveal %d7,%a0
      a2:	2028 000c      	movel %a0@(12),%d0
      a6:	2068 0010      	moveal %a0@(16),%a0
      aa:	0c80 0000 0000 	cmpil #0,%d0
      b0:	67f0           	beqs a2 <do_cmdline+0xa2>
      b2:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
      b8:	0c80 0000 0000 	cmpil #0,%d0
      be:	6700 11f6      	beqw 12b6 <do_cmdline+0x12b6>
      c2:	2047           	moveal %d7,%a0
      c4:	2028 000c      	movel %a0@(12),%d0
      c8:	2068 0010      	moveal %a0@(16),%a0
      cc:	0c80 0000 0000 	cmpil #0,%d0
      d2:	67f0           	beqs c4 <do_cmdline+0xc4>
      d4:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
      da:	0c80 0000 0000 	cmpil #0,%d0
      e0:	6700 124e      	beqw 1330 <do_cmdline+0x1330>
      e4:	42ae f9c4      	clrl %fp@(-1596)
      e8:	42ae f9b4      	clrl %fp@(-1612)
      ec:	42ae f9d0      	clrl %fp@(-1584)
      f0:	4ab9 0000 0000 	tstl 0 <do_cmdline>
      f6:	660c           	bnes 104 <do_cmdline+0x104>
      f8:	42b9 0000 0000 	clrl 0 <do_cmdline>
      fe:	42b9 0000 0000 	clrl 0 <do_cmdline>
     104:	7210           	moveq #16,%d1
     106:	c2ae 0014      	andl %fp@(20),%d1
     10a:	2d41 f9e0      	movel %d1,%fp@(-1568)
     10e:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1620)
     114:	f9ac 
     116:	082e 0004 0017 	btst #4,%fp@(23)
     11c:	6700 0684      	beqw 7a2 <do_cmdline+0x7a2>
     120:	2d6e f9ac fa40 	movel %fp@(-1620),%fp@(-1472)
     126:	42b9 0000 0000 	clrl 0 <do_cmdline>
     12c:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1468)
     132:	fa44 
     134:	42b9 0000 0000 	clrl 0 <do_cmdline>
     13a:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1464)
     140:	fa48 
     142:	42b9 0000 0000 	clrl 0 <do_cmdline>
     148:	42a7           	clrl %sp@-
     14a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     150:	2d40 fa4c      	movel %d0,%fp@(-1460)
     154:	42a7           	clrl %sp@-
     156:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     15c:	2d40 fa50      	movel %d0,%fp@(-1456)
     160:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1452)
     166:	fa54 
     168:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     16e:	2d40 fa58      	movel %d0,%fp@(-1448)
     172:	7400           	moveq #0,%d2
     174:	23c2 0000 0000 	movel %d2,0 <do_cmdline>
     17a:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1444)
     180:	fa5c 
     182:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1440)
     188:	fa60 
     18a:	42b9 0000 0000 	clrl 0 <do_cmdline>
     190:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1436)
     196:	fa64 
     198:	42b9 0000 0000 	clrl 0 <do_cmdline>
     19e:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1432)
     1a4:	fa68 
     1a6:	42b9 0000 0000 	clrl 0 <do_cmdline>
     1ac:	508f           	addql #8,%sp
     1ae:	7000           	moveq #0,%d0
     1b0:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1620)
     1b6:	f9ac 
     1b8:	42b9 0000 0000 	clrl 0 <do_cmdline>
     1be:	d1b9 0000 0000 	addl %d0,0 <do_cmdline>
     1c4:	42b9 0000 0000 	clrl 0 <do_cmdline>
     1ca:	082e 0003 0017 	btst #3,%fp@(23)
     1d0:	6638           	bnes 20a <do_cmdline+0x20a>
     1d2:	0cae 0000 0000 	cmpil #0,%fp@(12)
     1d8:	000c 
     1da:	6600 1e84      	bnew 2060 <do_cmdline+0x2060>
     1de:	2047           	moveal %d7,%a0
     1e0:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     1e6:	2028 000c      	movel %a0@(12),%d0
     1ea:	2068 0010      	moveal %a0@(16),%a0
     1ee:	0c80 0000 0000 	cmpil #0,%d0
     1f4:	67f0           	beqs 1e6 <do_cmdline+0x1e6>
     1f6:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     1fc:	0c80 0000 0000 	cmpil #0,%d0
     202:	6706           	beqs 20a <do_cmdline+0x20a>
     204:	42b9 0000 0000 	clrl 0 <do_cmdline>
     20a:	42ae f9b8      	clrl %fp@(-1608)
     20e:	7c00           	moveq #0,%d6
     210:	42ae f9d4      	clrl %fp@(-1580)
     214:	7a00           	moveq #0,%d5
     216:	42ae f9d8      	clrl %fp@(-1576)
     21a:	42ae f9c0      	clrl %fp@(-1600)
     21e:	49f9 0000 0000 	lea 0 <do_cmdline>,%a4
     224:	7202           	moveq #2,%d1
     226:	c2ae 0014      	andl %fp@(20),%d1
     22a:	2d41 f9b0      	movel %d1,%fp@(-1616)
     22e:	2d4d f9cc      	movel %a5,%fp@(-1588)
     232:	2d6e 000c f998 	movel %fp@(12),%fp@(-1640)
     238:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
     23e:	f998 
     240:	6600 04a4      	bnew 6e6 <do_cmdline+0x6e6>
     244:	2047           	moveal %d7,%a0
     246:	2828 000c      	movel %a0@(12),%d4
     24a:	2068 0010      	moveal %a0@(16),%a0
     24e:	0c84 0000 0000 	cmpil #0,%d4
     254:	67f0           	beqs 246 <do_cmdline+0x246>
     256:	4a83           	tstl %d3
     258:	6700 0496      	beqw 6f0 <do_cmdline+0x6f0>
     25c:	4aae fff2      	tstl %fp@(-14)
     260:	6f08           	bles 26a <do_cmdline+0x26a>
     262:	bcae fa18      	cmpl %fp@(-1512),%d6
     266:	6d00 085c      	bltw ac4 <do_cmdline+0xac4>
     26a:	4aae fa08      	tstl %fp@(-1528)
     26e:	6700 0bfe      	beqw e6e <do_cmdline+0xe6e>
     272:	2d43 fa08      	movel %d3,%fp@(-1528)
     276:	4aae fff2      	tstl %fp@(-14)
     27a:	6f00 054a      	blew 7c6 <do_cmdline+0x7c6>
     27e:	41ee fa18      	lea %fp@(-1512),%a0
     282:	2d48 fa2c      	movel %a0,%fp@(-1492)
     286:	2d46 fa30      	movel %d6,%fp@(-1488)
     28a:	2d6e f998 fa38 	movel %fp@(-1640),%fp@(-1480)
     290:	2d47 fa3c      	movel %d7,%fp@(-1476)
     294:	222e fa18      	movel %fp@(-1512),%d1
     298:	bc81           	cmpl %d1,%d6
     29a:	5dc0           	slt %d0
     29c:	4880           	extw %d0
     29e:	48c0           	extl %d0
     2a0:	4480           	negl %d0
     2a2:	2d40 fa34      	movel %d0,%fp@(-1484)
     2a6:	bc81           	cmpl %d1,%d6
     2a8:	6700 0556      	beqw 800 <do_cmdline+0x800>
     2ac:	2d46 f9b8      	movel %d6,%fp@(-1608)
     2b0:	43ee fa2c      	lea %fp@(-1492),%a1
     2b4:	2d49 f9a8      	movel %a1,%fp@(-1624)
     2b8:	2a49           	moveal %a1,%a5
     2ba:	2d7c 0000 0000 	movel #0,%fp@(-1604)
     2c0:	f9bc 
     2c2:	42b9 0000 0000 	clrl 0 <do_cmdline>
     2c8:	202e f9b0      	movel %fp@(-1616),%d0
     2cc:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
     2d2:	8085           	orl %d5,%d0
     2d4:	6700 08b4      	beqw b8a <do_cmdline+0xb8a>
     2d8:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
     2de:	740e           	moveq #14,%d2
     2e0:	b481           	cmpl %d1,%d2
     2e2:	6c68           	bges 34c <do_cmdline+0x34c>
     2e4:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     2ea:	0680 07ff ffff 	addil #134217727,%d0
     2f0:	eb88           	lsll #5,%d0
     2f2:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
     2f8:	d1c0           	addal %d0,%a0
     2fa:	4aa8 0004      	tstl %a0@(4)
     2fe:	6700 08ca      	beqw bca <do_cmdline+0xbca>
     302:	282e fa08      	movel %fp@(-1528),%d4
     306:	2610           	movel %a0@,%d3
     308:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     30e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     314:	4a83           	tstl %d3
     316:	6600 33a0      	bnew 36b8 <do_cmdline+0x36b8>
     31a:	2f04           	movel %d4,%sp@-
     31c:	4879 0000 0000 	pea 0 <do_cmdline>
     322:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     328:	508f           	addql #8,%sp
     32a:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     330:	660e           	bnes 340 <do_cmdline+0x340>
     332:	4879 0000 0000 	pea 0 <do_cmdline>
     338:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     33e:	588f           	addql #4,%sp
     340:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     346:	53b9 0000 0000 	subql #1,0 <do_cmdline>
     34c:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     352:	42ae fa10      	clrl %fp@(-1520)
     356:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1564)
     35c:	f9e4 
     35e:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1560)
     364:	f9e8 
     366:	7201           	moveq #1,%d1
     368:	c2ae 0014      	andl %fp@(20),%d1
     36c:	2d41 f9f8      	movel %d1,%fp@(-1544)
     370:	280e           	movel %fp,%d4
     372:	0684 ffff fa6c 	addil #-1428,%d4
     378:	4878 007c      	pea 7c <do_cmdline+0x7c>
     37c:	42a7           	clrl %sp@-
     37e:	2f04           	movel %d4,%sp@-
     380:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     386:	7401           	moveq #1,%d2
     388:	2d42 fa94      	movel %d2,%fp@(-1388)
     38c:	2d42 fa98      	movel %d2,%fp@(-1384)
     390:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     396:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
     39c:	4fef 000c      	lea %sp@(12),%sp
     3a0:	6748           	beqs 3ea <do_cmdline+0x3ea>
     3a2:	0cae 0000 0000 	cmpil #0,%fp@(-1604)
     3a8:	f9bc 
     3aa:	6600 1d10      	bnew 20bc <do_cmdline+0x20bc>
     3ae:	204d           	moveal %a5,%a0
     3b0:	2028 000c      	movel %a0@(12),%d0
     3b4:	2068 0010      	moveal %a0@(16),%a0
     3b8:	0c80 0000 0000 	cmpil #0,%d0
     3be:	67f0           	beqs 3b0 <do_cmdline+0x3b0>
     3c0:	0c80 0000 0000 	cmpil #0,%d0
     3c6:	6722           	beqs 3ea <do_cmdline+0x3ea>
     3c8:	204d           	moveal %a5,%a0
     3ca:	2028 000c      	movel %a0@(12),%d0
     3ce:	2068 0010      	moveal %a0@(16),%a0
     3d2:	0c80 0000 0000 	cmpil #0,%d0
     3d8:	67f0           	beqs 3ca <do_cmdline+0x3ca>
     3da:	0c80 0000 0000 	cmpil #0,%d0
     3e0:	6708           	beqs 3ea <do_cmdline+0x3ea>
     3e2:	5381           	subql #1,%d1
     3e4:	23c1 0000 0000 	movel %d1,0 <do_cmdline>
     3ea:	4878 0088      	pea 88 <do_cmdline+0x88>
     3ee:	4879 0000 0000 	pea 0 <do_cmdline>
     3f4:	486e fae8      	pea %fp@(-1304)
     3f8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     3fe:	206e fa08      	moveal %fp@(-1528),%a0
     402:	4fef 000c      	lea %sp@(12),%sp
     406:	0c10 0023      	cmpib #35,%a0@
     40a:	660a           	bnes 416 <do_cmdline+0x416>
     40c:	0c28 0021 0001 	cmpib #33,%a0@(1)
     412:	6700 0ade      	beqw ef2 <do_cmdline+0xef2>
     416:	2d48 fa74      	movel %a0,%fp@(-1420)
     41a:	43ee fa08      	lea %fp@(-1528),%a1
     41e:	2d49 fa78      	movel %a1,%fp@(-1416)
     422:	2d6e f9bc fad8 	movel %fp@(-1604),%fp@(-1320)
     428:	2d4d fadc      	movel %a5,%fp@(-1316)
     42c:	45ee fb70      	lea %fp@(-1168),%a2
     430:	2d4a fae0      	movel %a2,%fp@(-1312)
     434:	2f08           	movel %a0,%sp@-
     436:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
     43c:	4e93           	jsr %a3@
     43e:	2040           	moveal %d0,%a0
     440:	1d50 f9fc      	moveb %a0@,%fp@(-1540)
     444:	42a7           	clrl %sp@-
     446:	4879 0000 0000 	pea 0 <do_cmdline>
     44c:	486e fa10      	pea %fp@(-1520)
     450:	2f04           	movel %d4,%sp@-
     452:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     458:	2600           	movel %d0,%d3
     45a:	4fef 0014      	lea %sp@(20),%sp
     45e:	6600 078e      	bnew bee <do_cmdline+0xbee>
     462:	206e fa10      	moveal %fp@(-1520),%a0
     466:	7200           	moveq #0,%d1
     468:	2d7c 0000 0000 	movel #0,%fp@(-1556)
     46e:	f9ec 
     470:	2279 0000 0000 	moveal 0 <do_cmdline>,%a1
     476:	4aa9 001c      	tstl %a1@(28)
     47a:	660a           	bnes 486 <do_cmdline+0x486>
     47c:	7401           	moveq #1,%d2
     47e:	2342 001c      	movel %d2,%a1@(28)
     482:	42a9 0020      	clrl %a1@(32)
     486:	b0fc 0000      	cmpaw #0,%a0
     48a:	6700 0a86      	beqw f12 <do_cmdline+0xf12>
     48e:	4a10           	tstb %a0@
     490:	6700 0a80      	beqw f12 <do_cmdline+0xf12>
     494:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     49a:	6600 0a76      	bnew f12 <do_cmdline+0xf12>
     49e:	4aae f9f8      	tstl %fp@(-1544)
     4a2:	6700 1102      	beqw 15a6 <do_cmdline+0x15a6>
     4a6:	4a81           	tstl %d1
     4a8:	6600 1106      	bnew 15b0 <do_cmdline+0x15b0>
     4ac:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     4b2:	b1c0           	cmpal %d0,%a0
     4b4:	6700 1c1a      	beqw 20d0 <do_cmdline+0x20d0>
     4b8:	2f08           	movel %a0,%sp@-
     4ba:	2f00           	movel %d0,%sp@-
     4bc:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     4c2:	2839 0000 0000 	movel 0 <do_cmdline>,%d4
     4c8:	508f           	addql #8,%sp
     4ca:	2f2e fa08      	movel %fp@(-1528),%sp@-
     4ce:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     4d4:	588f           	addql #4,%sp
     4d6:	2f04           	movel %d4,%sp@-
     4d8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     4de:	222e fa80      	movel %fp@(-1408),%d1
     4e2:	588f           	addql #4,%sp
     4e4:	0c81 0000 0258 	cmpil #600,%d1
     4ea:	6700 0a34      	beqw f20 <do_cmdline+0xf20>
     4ee:	4a81           	tstl %d1
     4f0:	6d00 0a2e      	bltw f20 <do_cmdline+0xf20>
     4f4:	2001           	movel %d1,%d0
     4f6:	d081           	addl %d1,%d0
     4f8:	d080           	addl %d0,%d0
     4fa:	d081           	addl %d1,%d0
     4fc:	d080           	addl %d0,%d0
     4fe:	d080           	addl %d0,%d0
     500:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
     506:	2030 0800      	movel %a0@(0,%d0:l),%d0
     50a:	2f00           	movel %d0,%sp@-
     50c:	486e fb70      	pea %fp@(-1168)
     510:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     516:	508f           	addql #8,%sp
     518:	4a83           	tstl %d3
     51a:	6600 0a1a      	bnew f36 <do_cmdline+0xf36>
     51e:	42b9 0000 0000 	clrl 0 <do_cmdline>
     524:	4879 0000 0000 	pea 0 <do_cmdline>
     52a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     530:	4878 0088      	pea 88 <do_cmdline+0x88>
     534:	486e fae8      	pea %fp@(-1304)
     538:	4879 0000 0000 	pea 0 <do_cmdline>
     53e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     544:	23ee f9e4 0000 	movel %fp@(-1564),0 <do_cmdline>
     54a:	0000 
     54c:	23ee f9e8 0000 	movel %fp@(-1560),0 <do_cmdline>
     552:	0000 
     554:	206e fa70      	moveal %fp@(-1424),%a0
     558:	4fef 0010      	lea %sp@(16),%sp
     55c:	b0fc 0000      	cmpaw #0,%a0
     560:	6708           	beqs 56a <do_cmdline+0x56a>
     562:	4a10           	tstb %a0@
     564:	6604           	bnes 56a <do_cmdline+0x56a>
     566:	42ae fa70      	clrl %fp@(-1424)
     56a:	53b9 0000 0000 	subql #1,0 <do_cmdline>
     570:	2f2e fa7c      	movel %fp@(-1412),%sp@-
     574:	4e94           	jsr %a4@
     576:	262e fa70      	movel %fp@(-1424),%d3
     57a:	53b9 0000 0000 	subql #1,0 <do_cmdline>
     580:	588f           	addql #4,%sp
     582:	bbee f9a8      	cmpal %fp@(-1624),%a5
     586:	6700 09be      	beqw f46 <do_cmdline+0xf46>
     58a:	282e fa08      	movel %fp@(-1528),%d4
     58e:	4a83           	tstl %d3
     590:	6700 0ee0      	beqw 1472 <do_cmdline+0x1472>
     594:	2f03           	movel %d3,%sp@-
     596:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     59c:	588f           	addql #4,%sp
     59e:	2040           	moveal %d0,%a0
     5a0:	4868 0001      	pea %a0@(1)
     5a4:	2f03           	movel %d3,%sp@-
     5a6:	2f04           	movel %d4,%sp@-
     5a8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     5ae:	262e fa08      	movel %fp@(-1528),%d3
     5b2:	4fef 000c      	lea %sp@(12),%sp
     5b6:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     5bc:	670a           	beqs 5c8 <do_cmdline+0x5c8>
     5be:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     5c4:	6700 0a22      	beqw fe8 <do_cmdline+0xfe8>
     5c8:	4aae fff2      	tstl %fp@(-14)
     5cc:	6f00 0a62      	blew 1030 <do_cmdline+0x1030>
     5d0:	5286           	addql #1,%d6
     5d2:	102e fffe      	moveb %fp@(-2),%d0
     5d6:	1200           	moveb %d0,%d1
     5d8:	0201 0006      	andib #6,%d1
     5dc:	6700 0d94      	beqw 1372 <do_cmdline+0x1372>
     5e0:	0200 fff9      	andib #-7,%d0
     5e4:	1d40 fffe      	moveb %d0,%fp@(-2)
     5e8:	206e ffee      	moveal %fp@(-18),%a0
     5ec:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     5f2:	6600 0a9a      	bnew 108e <do_cmdline+0x108e>
     5f6:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
     5fc:	82b9 0000 0000 	orl 0 <do_cmdline>,%d1
     602:	6600 0a8a      	bnew 108e <do_cmdline+0x108e>
     606:	b0fc 0000      	cmpaw #0,%a0
     60a:	6d00 0a8a      	bltw 1096 <do_cmdline+0x1096>
     60e:	43f0 8800      	lea %a0@(0,%a0:l),%a1
     612:	45f6 9800      	lea %fp@(0,%a1:l),%a2
     616:	322a fb70      	movew %a2@(-1168),%d1
     61a:	3401           	movew %d1,%d2
     61c:	0242 0018      	andiw #24,%d2
     620:	6700 0f5e      	beqw 1580 <do_cmdline+0x1580>
     624:	d3c9           	addal %a1,%a1
     626:	43f6 9800      	lea %fp@(0,%a1:l),%a1
     62a:	2829 fd96      	movel %a1@(-618),%d4
     62e:	6b00 0f50      	bmiw 1580 <do_cmdline+0x1580>
     632:	0801 0001      	btst #1,%d1
     636:	6700 0f48      	beqw 1580 <do_cmdline+0x1580>
     63a:	0000 0001      	orib #1,%d0
     63e:	1d40 fffe      	moveb %d0,%fp@(-2)
     642:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     648:	4aae f9b4      	tstl %fp@(-1612)
     64c:	6700 2854      	beqw 2ea2 <do_cmdline+0x2ea2>
     650:	b8ae fa18      	cmpl %fp@(-1512),%d4
     654:	6d00 2628      	bltw 2c7e <do_cmdline+0x2c7e>
     658:	2c04           	movel %d4,%d6
     65a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     660:	4a80           	tstl %d0
     662:	6600 0a46      	bnew 10aa <do_cmdline+0x10aa>
     666:	4aae fff2      	tstl %fp@(-14)
     66a:	660a           	bnes 676 <do_cmdline+0x676>
     66c:	202e fa18      	movel %fp@(-1512),%d0
     670:	6e00 0a74      	bgtw 10e6 <do_cmdline+0x10e6>
     674:	7c00           	moveq #0,%d6
     676:	102e fffe      	moveb %fp@(-2),%d0
     67a:	0800 0003      	btst #3,%d0
     67e:	6600 0bd6      	bnew 1256 <do_cmdline+0x1256>
     682:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
     688:	202e f9ac      	movel %fp@(-1620),%d0
     68c:	d0ae fff6      	addl %fp@(-10),%d0
     690:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
     696:	8081           	orl %d1,%d0
     698:	6610           	bnes 6aa <do_cmdline+0x6aa>
     69a:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     6a0:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
     6a6:	6700 0e62      	beqw 150a <do_cmdline+0x150a>
     6aa:	486e fb70      	pea %fp@(-1168)
     6ae:	206e f9ec      	moveal %fp@(-1556),%a0
     6b2:	4e90           	jsr %a0@
     6b4:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     6ba:	588f           	addql #4,%sp
     6bc:	6700 0a9a      	beqw 1158 <do_cmdline+0x1158>
     6c0:	4aae fff6      	tstl %fp@(-10)
     6c4:	6700 1abe      	beqw 2184 <do_cmdline+0x2184>
     6c8:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     6ce:	6600 0aa2      	bnew 1172 <do_cmdline+0x1172>
     6d2:	4a83           	tstl %d3
     6d4:	6700 0a5c      	beqw 1132 <do_cmdline+0x1132>
     6d8:	5285           	addql #1,%d5
     6da:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
     6e0:	f998 
     6e2:	6700 fb60      	beqw 244 <do_cmdline+0x244>
     6e6:	282e f998      	movel %fp@(-1640),%d4
     6ea:	4a83           	tstl %d3
     6ec:	6600 fb6e      	bnew 25c <do_cmdline+0x25c>
     6f0:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     6f6:	6600 046e      	bnew b66 <do_cmdline+0xb66>
     6fa:	4aae ffee      	tstl %fp@(-18)
     6fe:	6c00 0466      	bgew b66 <do_cmdline+0xb66>
     702:	0c84 0000 0000 	cmpil #0,%d4
     708:	6700 0844      	beqw f4e <do_cmdline+0xf4e>
     70c:	2439 0000 0000 	movel 0 <do_cmdline>,%d2
     712:	d5b9 0000 0000 	addl %d2,0 <do_cmdline>
     718:	42b9 0000 0000 	clrl 0 <do_cmdline>
     71e:	4aae fff2      	tstl %fp@(-14)
     722:	6f08           	bles 72c <do_cmdline+0x72c>
     724:	bcae fa18      	cmpl %fp@(-1512),%d6
     728:	6d00 039a      	bltw ac4 <do_cmdline+0xac4>
     72c:	7601           	moveq #1,%d3
     72e:	b685           	cmpl %d5,%d3
     730:	6700 0882      	beqw fb4 <do_cmdline+0xfb4>
     734:	4aae f998      	tstl %fp@(-1640)
     738:	6700 0f2a      	beqw 1664 <do_cmdline+0x1664>
     73c:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     742:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
     748:	0000 0000 
     74c:	6708           	beqs 756 <do_cmdline+0x756>
     74e:	0800 000e      	btst #14,%d0
     752:	6700 0426      	beqw b7a <do_cmdline+0xb7a>
     756:	4a40           	tstw %d0
     758:	6b00 0420      	bmiw b7a <do_cmdline+0xb7a>
     75c:	7202           	moveq #2,%d1
     75e:	202e ffee      	movel %fp@(-18),%d0
     762:	6b00 0420      	bmiw b84 <do_cmdline+0xb84>
     766:	5280           	addql #1,%d0
     768:	d080           	addl %d0,%d0
     76a:	2f01           	movel %d1,%sp@-
     76c:	2f00           	movel %d0,%sp@-
     76e:	2f07           	movel %d7,%sp@-
     770:	4878 003a      	pea 3a <do_cmdline+0x3a>
     774:	206e f998      	moveal %fp@(-1640),%a0
     778:	4e90           	jsr %a0@
     77a:	2600           	movel %d0,%d3
     77c:	4fef 0010      	lea %sp@(16),%sp
     780:	6700 0ee2      	beqw 1664 <do_cmdline+0x1664>
     784:	082e 0005 0017 	btst #5,%fp@(23)
     78a:	6600 0746      	bnew ed2 <do_cmdline+0xed2>
     78e:	7201           	moveq #1,%d1
     790:	2d41 f9c0      	movel %d1,%fp@(-1600)
     794:	2d43 fa08      	movel %d3,%fp@(-1528)
     798:	4aae fff2      	tstl %fp@(-14)
     79c:	6e00 fae0      	bgtw 27e <do_cmdline+0x27e>
     7a0:	6024           	bras 7c6 <do_cmdline+0x7c6>
     7a2:	41ee fa40      	lea %fp@(-1472),%a0
     7a6:	4298           	clrl %a0@+
     7a8:	4298           	clrl %a0@+
     7aa:	4298           	clrl %a0@+
     7ac:	4298           	clrl %a0@+
     7ae:	4298           	clrl %a0@+
     7b0:	4298           	clrl %a0@+
     7b2:	4298           	clrl %a0@+
     7b4:	4298           	clrl %a0@+
     7b6:	4298           	clrl %a0@+
     7b8:	4298           	clrl %a0@+
     7ba:	4290           	clrl %a0@
     7bc:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     7c2:	6000 f9f4      	braw 1b8 <do_cmdline+0x1b8>
     7c6:	2f03           	movel %d3,%sp@-
     7c8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     7ce:	588f           	addql #4,%sp
     7d0:	4a80           	tstl %d0
     7d2:	6600 faaa      	bnew 27e <do_cmdline+0x27e>
     7d6:	2a47           	moveal %d7,%a5
     7d8:	2d6e f998 f9bc 	movel %fp@(-1640),%fp@(-1604)
     7de:	45ee fa2c      	lea %fp@(-1492),%a2
     7e2:	2d4a f9a8      	movel %a2,%fp@(-1624)
     7e6:	42b9 0000 0000 	clrl 0 <do_cmdline>
     7ec:	202e f9b0      	movel %fp@(-1616),%d0
     7f0:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
     7f6:	8085           	orl %d5,%d0
     7f8:	6600 fade      	bnew 2d8 <do_cmdline+0x2d8>
     7fc:	6000 038c      	braw b8a <do_cmdline+0xb8a>
     800:	2f03           	movel %d3,%sp@-
     802:	486e fa18      	pea %fp@(-1512)
     806:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     80c:	508f           	addql #8,%sp
     80e:	4a80           	tstl %d0
     810:	6600 fa9a      	bnew 2ac <do_cmdline+0x2ac>
     814:	2a6e f9cc      	moveal %fp@(-1588),%a5
     818:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
     81e:	42ae f9c0      	clrl %fp@(-1600)
     822:	2f2e fa08      	movel %fp@(-1528),%sp@-
     826:	4e94           	jsr %a4@
     828:	42b9 0000 0000 	clrl 0 <do_cmdline>
     82e:	202e fa18      	movel %fp@(-1512),%d0
     832:	588f           	addql #4,%sp
     834:	6f26           	bles 85c <do_cmdline+0x85c>
     836:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     83c:	e788           	lsll #3,%d0
     83e:	206e fa28      	moveal %fp@(-1496),%a0
     842:	2f30 08f8      	movel %a0@(fffffffffffffff8,%d0:l),%sp@-
     846:	4e94           	jsr %a4@
     848:	202e fa18      	movel %fp@(-1512),%d0
     84c:	5380           	subql #1,%d0
     84e:	2d40 fa18      	movel %d0,%fp@(-1512)
     852:	588f           	addql #4,%sp
     854:	6ee6           	bgts 83c <do_cmdline+0x83c>
     856:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     85c:	486e fa18      	pea %fp@(-1512)
     860:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     866:	588f           	addql #4,%sp
     868:	4aae ffee      	tstl %fp@(-18)
     86c:	6d64           	blts 8d2 <do_cmdline+0x8d2>
     86e:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     874:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
     87a:	6700 0fb8      	beqw 1834 <do_cmdline+0x1834>
     87e:	78f2           	moveq #-14,%d4
     880:	d88e           	addl %fp,%d4
     882:	263c 0000 0000 	movel #0,%d3
     888:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
     88e:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     894:	4878 0001      	pea 1 <do_cmdline+0x1>
     898:	42a7           	clrl %sp@-
     89a:	486e fb70      	pea %fp@(-1168)
     89e:	4e93           	jsr %a3@
     8a0:	4fef 000c      	lea %sp@(12),%sp
     8a4:	4a80           	tstl %d0
     8a6:	6d02           	blts 8aa <do_cmdline+0x8aa>
     8a8:	5380           	subql #1,%d0
     8aa:	2f04           	movel %d4,%sp@-
     8ac:	4878 0018      	pea 18 <do_cmdline+0x18>
     8b0:	2f00           	movel %d0,%sp@-
     8b2:	486e fb70      	pea %fp@(-1168)
     8b6:	2043           	moveal %d3,%a0
     8b8:	4e90           	jsr %a0@
     8ba:	4fef 0010      	lea %sp@(16),%sp
     8be:	4aae ffee      	tstl %fp@(-18)
     8c2:	6cd0           	bges 894 <do_cmdline+0x894>
     8c4:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     8ca:	23ee f9ac 0000 	movel %fp@(-1620),0 <do_cmdline>
     8d0:	0000 
     8d2:	0cae 0000 0000 	cmpil #0,%fp@(12)
     8d8:	000c 
     8da:	6600 18a0      	bnew 217c <do_cmdline+0x217c>
     8de:	2047           	moveal %d7,%a0
     8e0:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     8e6:	2028 000c      	movel %a0@(12),%d0
     8ea:	2068 0010      	moveal %a0@(16),%a0
     8ee:	0c80 0000 0000 	cmpil #0,%d0
     8f4:	67f0           	beqs 8e6 <do_cmdline+0x8e6>
     8f6:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     8fc:	0c80 0000 0000 	cmpil #0,%d0
     902:	6700 17e0      	beqw 20e4 <do_cmdline+0x20e4>
     906:	7000           	moveq #0,%d0
     908:	2f00           	movel %d0,%sp@-
     90a:	486e fb70      	pea %fp@(-1168)
     90e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     914:	508f           	addql #8,%sp
     916:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     91c:	6600 1006      	bnew 1924 <do_cmdline+0x1924>
     920:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     926:	6700 182c      	beqw 2154 <do_cmdline+0x2154>
     92a:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     930:	6600 0fec      	bnew 191e <do_cmdline+0x191e>
     934:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     93a:	6600 11c4      	bnew 1b00 <do_cmdline+0x1b00>
     93e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     944:	670a           	beqs 950 <do_cmdline+0x950>
     946:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     94c:	6600 11b2      	bnew 1b00 <do_cmdline+0x1b00>
     950:	0cae 0000 0000 	cmpil #0,%fp@(12)
     956:	000c 
     958:	6600 105c      	bnew 19b6 <do_cmdline+0x19b6>
     95c:	2047           	moveal %d7,%a0
     95e:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     964:	2028 000c      	movel %a0@(12),%d0
     968:	2068 0010      	moveal %a0@(16),%a0
     96c:	0c80 0000 0000 	cmpil #0,%d0
     972:	67f0           	beqs 964 <do_cmdline+0x964>
     974:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     97a:	0c80 0000 0000 	cmpil #0,%d0
     980:	6700 10f6      	beqw 1a78 <do_cmdline+0x1a78>
     984:	2047           	moveal %d7,%a0
     986:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     98c:	2028 000c      	movel %a0@(12),%d0
     990:	2068 0010      	moveal %a0@(16),%a0
     994:	0c80 0000 0000 	cmpil #0,%d0
     99a:	67f0           	beqs 98c <do_cmdline+0x98c>
     99c:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     9a2:	0c80 0000 0000 	cmpil #0,%d0
     9a8:	6700 1100      	beqw 1aaa <do_cmdline+0x1aaa>
     9ac:	2047           	moveal %d7,%a0
     9ae:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     9b4:	2028 000c      	movel %a0@(12),%d0
     9b8:	2068 0010      	moveal %a0@(16),%a0
     9bc:	0c80 0000 0000 	cmpil #0,%d0
     9c2:	67f0           	beqs 9b4 <do_cmdline+0x9b4>
     9c4:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     9ca:	0c80 0000 0000 	cmpil #0,%d0
     9d0:	6700 101e      	beqw 19f0 <do_cmdline+0x19f0>
     9d4:	2047           	moveal %d7,%a0
     9d6:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
     9dc:	2028 000c      	movel %a0@(12),%d0
     9e0:	2068 0010      	moveal %a0@(16),%a0
     9e4:	0c80 0000 0000 	cmpil #0,%d0
     9ea:	67f0           	beqs 9dc <do_cmdline+0x9dc>
     9ec:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     9f2:	0c80 0000 0000 	cmpil #0,%d0
     9f8:	6700 16f4      	beqw 20ee <do_cmdline+0x20ee>
     9fc:	2047           	moveal %d7,%a0
     9fe:	2028 000c      	movel %a0@(12),%d0
     a02:	2068 0010      	moveal %a0@(16),%a0
     a06:	0c80 0000 0000 	cmpil #0,%d0
     a0c:	67f0           	beqs 9fe <do_cmdline+0x9fe>
     a0e:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
     a14:	0c80 0000 0000 	cmpil #0,%d0
     a1a:	6700 1000      	beqw 1a1c <do_cmdline+0x1a1c>
     a1e:	4aae f9e0      	tstl %fp@(-1568)
     a22:	6600 0f16      	bnew 193a <do_cmdline+0x193a>
     a26:	23ee f9c8 0000 	movel %fp@(-1592),0 <do_cmdline>
     a2c:	0000 
     a2e:	266e fffa      	moveal %fp@(-6),%a3
     a32:	b6fc 0000      	cmpaw #0,%a3
     a36:	6712           	beqs a4a <do_cmdline+0xa4a>
     a38:	200b           	movel %a3,%d0
     a3a:	266b 0004      	moveal %a3@(4),%a3
     a3e:	2f00           	movel %d0,%sp@-
     a40:	4e94           	jsr %a4@
     a42:	588f           	addql #4,%sp
     a44:	b6fc 0000      	cmpaw #0,%a3
     a48:	66ee           	bnes a38 <do_cmdline+0xa38>
     a4a:	4aae f9d4      	tstl %fp@(-1580)
     a4e:	675a           	beqs aaa <do_cmdline+0xaaa>
     a50:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     a56:	6f08           	bles a60 <do_cmdline+0xa60>
     a58:	5380           	subql #1,%d0
     a5a:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
     a60:	53b9 0000 0000 	subql #1,0 <do_cmdline>
     a66:	42b9 0000 0000 	clrl 0 <do_cmdline>
     a6c:	4aae f9c0      	tstl %fp@(-1600)
     a70:	6700 1072      	beqw 1ae4 <do_cmdline+0x1ae4>
     a74:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     a7a:	6712           	beqs a8e <do_cmdline+0xa8e>
     a7c:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     a82:	670a           	beqs a8e <do_cmdline+0xa8e>
     a84:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     a8a:	6700 1058      	beqw 1ae4 <do_cmdline+0x1ae4>
     a8e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     a94:	6714           	beqs aaa <do_cmdline+0xaaa>
     a96:	222e f9d8      	movel %fp@(-1576),%d1
     a9a:	83b9 0000 0000 	orl %d1,0 <do_cmdline>
     aa0:	42a7           	clrl %sp@-
     aa2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     aa8:	588f           	addql #4,%sp
     aaa:	42b9 0000 0000 	clrl 0 <do_cmdline>
     ab0:	53b9 0000 0000 	subql #1,0 <do_cmdline>
     ab6:	202e f9c0      	movel %fp@(-1600),%d0
     aba:	4cee 38f8 f978 	moveml %fp@(-1672),%d3-%d7/%a3-%a5
     ac0:	4e5e           	unlk %fp
     ac2:	4e75           	rts
     ac4:	2f2e fa08      	movel %fp@(-1528),%sp@-
     ac8:	4e94           	jsr %a4@
     aca:	42ae fa08      	clrl %fp@(-1528)
     ace:	588f           	addql #4,%sp
     ad0:	0c84 0000 0000 	cmpil #0,%d4
     ad6:	6700 04a4      	beqw f7c <do_cmdline+0xf7c>
     ada:	2f07           	movel %d7,%sp@-
     adc:	2f2e f998      	movel %fp@(-1640),%sp@-
     ae0:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     ae6:	508f           	addql #8,%sp
     ae8:	4a80           	tstl %d0
     aea:	6600 fd28      	bnew 814 <do_cmdline+0x814>
     aee:	2606           	movel %d6,%d3
     af0:	e78b           	lsll #3,%d3
     af2:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
     af8:	2013           	movel %a3@,%d0
     afa:	0680 07ff ffff 	addil #134217727,%d0
     b00:	eb88           	lsll #5,%d0
     b02:	d0b9 0000 0000 	addl 0 <do_cmdline>,%d0
     b08:	4aae f9b4      	tstl %fp@(-1612)
     b0c:	6700 048e      	beqw f9c <do_cmdline+0xf9c>
     b10:	4aae f9c4      	tstl %fp@(-1596)
     b14:	6710           	beqs b26 <do_cmdline+0xb26>
     b16:	206e f9c4      	moveal %fp@(-1596),%a0
     b1a:	2050           	moveal %a0@,%a0
     b1c:	b1f9 0000 0000 	cmpal 0 <do_cmdline>,%a0
     b22:	6600 09f0      	bnew 1514 <do_cmdline+0x1514>
     b26:	206e fa28      	moveal %fp@(-1496),%a0
     b2a:	d1c3           	addal %d3,%a0
     b2c:	2610           	movel %a0@,%d3
     b2e:	2228 0004      	movel %a0@(4),%d1
     b32:	2013           	movel %a3@,%d0
     b34:	0680 07ff ffff 	addil #134217727,%d0
     b3a:	eb88           	lsll #5,%d0
     b3c:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
     b42:	2181 0800      	movel %d1,%a0@(0,%d0:l)
     b46:	226e f9b4      	moveal %fp@(-1612),%a1
     b4a:	2011           	movel %a1@,%d0
     b4c:	6706           	beqs b54 <do_cmdline+0xb54>
     b4e:	b280           	cmpl %d0,%d1
     b50:	6c00 0a98      	bgew 15ea <do_cmdline+0x15ea>
     b54:	4a83           	tstl %d3
     b56:	6700 fbd4      	beqw 72c <do_cmdline+0x72c>
     b5a:	4aae fa08      	tstl %fp@(-1528)
     b5e:	6600 f712      	bnew 272 <do_cmdline+0x272>
     b62:	6000 030a      	braw e6e <do_cmdline+0xe6e>
     b66:	4aae fff2      	tstl %fp@(-14)
     b6a:	6f00 fbc0      	blew 72c <do_cmdline+0x72c>
     b6e:	bcae fa18      	cmpl %fp@(-1512),%d6
     b72:	6c00 fbb8      	bgew 72c <do_cmdline+0x72c>
     b76:	6000 ff4c      	braw ac4 <do_cmdline+0xac4>
     b7a:	7201           	moveq #1,%d1
     b7c:	202e ffee      	movel %fp@(-18),%d0
     b80:	6a00 fbe4      	bplw 766 <do_cmdline+0x766>
     b84:	7000           	moveq #0,%d0
     b86:	6000 fbe2      	braw 76a <do_cmdline+0x76a>
     b8a:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1576)
     b90:	f9d8 
     b92:	42b9 0000 0000 	clrl 0 <do_cmdline>
     b98:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     b9e:	7001           	moveq #1,%d0
     ba0:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
     ba6:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     bac:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     bb2:	7201           	moveq #1,%d1
     bb4:	2d41 f9d4      	movel %d1,%fp@(-1580)
     bb8:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
     bbe:	740e           	moveq #14,%d2
     bc0:	b481           	cmpl %d1,%d2
     bc2:	6c00 f788      	bgew 34c <do_cmdline+0x34c>
     bc6:	6000 f71c      	braw 2e4 <do_cmdline+0x2e4>
     bca:	760f           	moveq #15,%d3
     bcc:	b681           	cmpl %d1,%d3
     bce:	6700 f77c      	beqw 34c <do_cmdline+0x34c>
     bd2:	282e fa08      	movel %fp@(-1528),%d4
     bd6:	2610           	movel %a0@,%d3
     bd8:	52b9 0000 0000 	addql #1,0 <do_cmdline>
     bde:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     be4:	4a83           	tstl %d3
     be6:	6700 f732      	beqw 31a <do_cmdline+0x31a>
     bea:	6000 2acc      	braw 36b8 <do_cmdline+0x36b8>
     bee:	4879 0000 0000 	pea 0 <do_cmdline>
     bf4:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     bfa:	2d6e fa74 f9dc 	movel %fp@(-1420),%fp@(-1572)
     c00:	588f           	addql #4,%sp
     c02:	4ab9 0000 0000 	tstl 0 <do_cmdline>
     c08:	6600 043c      	bnew 1046 <do_cmdline+0x1046>
     c0c:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
     c12:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
     c18:	6600 042c      	bnew 1046 <do_cmdline+0x1046>
     c1c:	222e ffee      	movel %fp@(-18),%d1
     c20:	6b14           	bmis c36 <do_cmdline+0xc36>
     c22:	d281           	addl %d1,%d1
     c24:	41f6 1800      	lea %fp@(0,%d1:l),%a0
     c28:	3028 fb70      	movew %a0@(-1168),%d0
     c2c:	0a40 0002      	eoriw #2,%d0
     c30:	e248           	lsrw #1,%d0
     c32:	7201           	moveq #1,%d1
     c34:	c081           	andl %d1,%d0
     c36:	2d40 fa88      	movel %d0,%fp@(-1400)
     c3a:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
     c40:	2010           	movel %a0@,%d0
     c42:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
     c48:	0000 0000 
     c4c:	6708           	beqs c56 <do_cmdline+0xc56>
     c4e:	0800 000e      	btst #14,%d0
     c52:	6700 03f8      	beqw 104c <do_cmdline+0x104c>
     c56:	4a40           	tstw %d0
     c58:	6b00 03f2      	bmiw 104c <do_cmdline+0x104c>
     c5c:	7240           	moveq #64,%d1
     c5e:	c2ae 0014      	andl %fp@(20),%d1
     c62:	2d41 f9f4      	movel %d1,%fp@(-1548)
     c66:	082e 0006 0017 	btst #6,%fp@(23)
     c6c:	6600 056a      	bnew 11d8 <do_cmdline+0x11d8>
     c70:	222e fa08      	movel %fp@(-1528),%d1
     c74:	b2ae f9dc      	cmpl %fp@(-1572),%d1
     c78:	6230           	bhis caa <do_cmdline+0xcaa>
     c7a:	93c9           	subal %a1,%a1
     c7c:	206e f9dc      	moveal %fp@(-1572),%a0
     c80:	2408           	movel %a0,%d2
     c82:	1010           	moveb %a0@,%d0
     c84:	0c00 003a      	cmpib #58,%d0
     c88:	6700 054a      	beqw 11d4 <do_cmdline+0x11d4>
     c8c:	b488           	cmpl %a0,%d2
     c8e:	630c           	blss c9c <do_cmdline+0xc9c>
     c90:	0c00 0020      	cmpib #32,%d0
     c94:	6706           	beqs c9c <do_cmdline+0xc9c>
     c96:	0c00 0009      	cmpib #9,%d0
     c9a:	6606           	bnes ca2 <do_cmdline+0xca2>
     c9c:	5388           	subql #1,%a0
     c9e:	b288           	cmpl %a0,%d1
     ca0:	63e0           	blss c82 <do_cmdline+0xc82>
     ca2:	b2fc 0000      	cmpaw #0,%a1
     ca6:	6600 0530      	bnew 11d8 <do_cmdline+0x11d8>
     caa:	4878 0001      	pea 1 <do_cmdline+0x1>
     cae:	4878 0006      	pea 6 <do_cmdline+0x6>
     cb2:	4879 0000 0000 	pea 0 <do_cmdline>
     cb8:	2444           	moveal %d4,%a2
     cba:	486a 0008      	pea %a2@(8)
     cbe:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     cc4:	4fef 0010      	lea %sp@(16),%sp
     cc8:	4a80           	tstl %d0
     cca:	6708           	beqs cd4 <do_cmdline+0xcd4>
     ccc:	7601           	moveq #1,%d3
     cce:	23c3 0000 0000 	movel %d3,0 <do_cmdline>
     cd4:	202e f9dc      	movel %fp@(-1572),%d0
     cd8:	5280           	addql #1,%d0
     cda:	b0ae fa74      	cmpl %fp@(-1420),%d0
     cde:	6700 1388      	beqw 2068 <do_cmdline+0x2068>
     ce2:	42a7           	clrl %sp@-
     ce4:	4879 0000 0000 	pea 0 <do_cmdline>
     cea:	42a7           	clrl %sp@-
     cec:	2f04           	movel %d4,%sp@-
     cee:	2d7c 0000 0000 	movel #0,%fp@(-1536)
     cf4:	fa00 
     cf6:	43f9 0000 0000 	lea 0 <do_cmdline>,%a1
     cfc:	4e91           	jsr %a1@
     cfe:	2d40 f9f0      	movel %d0,%fp@(-1552)
     d02:	4fef 0010      	lea %sp@(16),%sp
     d06:	0cae 0000 0258 	cmpil #600,%fp@(-1408)
     d0c:	fa80 
     d0e:	6624           	bnes d34 <do_cmdline+0xd34>
     d10:	42a7           	clrl %sp@-
     d12:	4878 0001      	pea 1 <do_cmdline+0x1>
     d16:	2f2e fa74      	movel %fp@(-1420),%sp@-
     d1a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     d20:	222e fa74      	movel %fp@(-1420),%d1
     d24:	4fef 000c      	lea %sp@(12),%sp
     d28:	b081           	cmpl %d1,%d0
     d2a:	6308           	blss d34 <do_cmdline+0xd34>
     d2c:	262e fa88      	movel %fp@(-1400),%d3
     d30:	6700 2964      	beqw 3696 <do_cmdline+0x3696>
     d34:	2d6e f9dc fa74 	movel %fp@(-1572),%fp@(-1420)
     d3a:	2f04           	movel %d4,%sp@-
     d3c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     d42:	588f           	addql #4,%sp
     d44:	4aae fa88      	tstl %fp@(-1400)
     d48:	6700 06fc      	beqw 1446 <do_cmdline+0x1446>
     d4c:	2d7c 0000 0000 	movel #0,%fp@(-1556)
     d52:	f9ec 
     d54:	222e fa80      	movel %fp@(-1408),%d1
     d58:	6b6e           	bmis dc8 <do_cmdline+0xdc8>
     d5a:	0c81 0000 0258 	cmpil #600,%d1
     d60:	6700 1334      	beqw 2096 <do_cmdline+0x2096>
     d64:	2001           	movel %d1,%d0
     d66:	d081           	addl %d1,%d0
     d68:	d080           	addl %d0,%d0
     d6a:	d081           	addl %d1,%d0
     d6c:	d080           	addl %d0,%d0
     d6e:	d080           	addl %d0,%d0
     d70:	2040           	moveal %d0,%a0
     d72:	d1fc 0000 0000 	addal #0,%a0
     d78:	2d50 fa9c      	movel %a0@,%fp@(-1380)
     d7c:	0c81 0000 0232 	cmpil #562,%d1
     d82:	661e           	bnes da2 <do_cmdline+0xda2>
     d84:	4aae f9f0      	tstl %fp@(-1552)
     d88:	673e           	beqs dc8 <do_cmdline+0xdc8>
     d8a:	2f2e f9f0      	movel %fp@(-1552),%sp@-
     d8e:	4e93           	jsr %a3@
     d90:	2f04           	movel %d4,%sp@-
     d92:	2f00           	movel %d0,%sp@-
     d94:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     d9a:	222e fa80      	movel %fp@(-1408),%d1
     d9e:	4fef 000c      	lea %sp@(12),%sp
     da2:	703d           	moveq #61,%d0
     da4:	b081           	cmpl %d1,%d0
     da6:	6708           	beqs db0 <do_cmdline+0xdb0>
     da8:	0c81 0000 0108 	cmpil #264,%d1
     dae:	6618           	bnes dc8 <do_cmdline+0xdc8>
     db0:	2f39 0000 0000 	movel 0 <do_cmdline>,%sp@-
     db6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     dbc:	588f           	addql #4,%sp
     dbe:	4a80           	tstl %d0
     dc0:	6706           	beqs dc8 <do_cmdline+0xdc8>
     dc2:	720a           	moveq #10,%d1
     dc4:	2d41 fa9c      	movel %d1,%fp@(-1380)
     dc8:	4aae f9f4      	tstl %fp@(-1548)
     dcc:	6600 0656      	bnew 1424 <do_cmdline+0x1424>
     dd0:	2f04           	movel %d4,%sp@-
     dd2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     dd8:	2d40 fa98      	movel %d0,%fp@(-1384)
     ddc:	2d40 fa94      	movel %d0,%fp@(-1388)
     de0:	588f           	addql #4,%sp
     de2:	2f2e fa74      	movel %fp@(-1420),%sp@-
     de6:	4e93           	jsr %a3@
     de8:	2040           	moveal %d0,%a0
     dea:	2d40 fa74      	movel %d0,%fp@(-1420)
     dee:	1010           	moveb %a0@,%d0
     df0:	588f           	addql #4,%sp
     df2:	0c00 003a      	cmpib #58,%d0
     df6:	6616           	bnes e0e <do_cmdline+0xe0e>
     df8:	4868 0001      	pea %a0@(1)
     dfc:	4e93           	jsr %a3@
     dfe:	2040           	moveal %d0,%a0
     e00:	2d40 fa74      	movel %d0,%fp@(-1420)
     e04:	1010           	moveb %a0@,%d0
     e06:	588f           	addql #4,%sp
     e08:	0c00 003a      	cmpib #58,%d0
     e0c:	67ea           	beqs df8 <do_cmdline+0xdf8>
     e0e:	4a00           	tstb %d0
     e10:	6748           	beqs e5a <do_cmdline+0xe5a>
     e12:	43f9 0000 0000 	lea 0 <do_cmdline>,%a1
     e18:	2211           	movel %a1@,%d1
     e1a:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
     e20:	0000 0000 
     e24:	6708           	beqs e2e <do_cmdline+0xe2e>
     e26:	0801 000e      	btst #14,%d1
     e2a:	6700 079a      	beqw 15c6 <do_cmdline+0x15c6>
     e2e:	4a41           	tstw %d1
     e30:	6b00 0794      	bmiw 15c6 <do_cmdline+0x15c6>
     e34:	0c00 0023      	cmpib #35,%d0
     e38:	6700 09d4      	beqw 180e <do_cmdline+0x180e>
     e3c:	2f08           	movel %a0,%sp@-
     e3e:	4e93           	jsr %a3@
     e40:	2040           	moveal %d0,%a0
     e42:	1010           	moveb %a0@,%d0
     e44:	588f           	addql #4,%sp
     e46:	0c00 007c      	cmpib #124,%d0
     e4a:	6708           	beqs e54 <do_cmdline+0xe54>
     e4c:	0c00 000a      	cmpib #10,%d0
     e50:	6600 083e      	bnew 1690 <do_cmdline+0x1690>
     e54:	5288           	addql #1,%a0
     e56:	2d48 fa70      	movel %a0,%fp@(-1424)
     e5a:	262e fa88      	movel %fp@(-1400),%d3
     e5e:	6700 070a      	beqw 156a <do_cmdline+0x156a>
     e62:	206e fa10      	moveal %fp@(-1520),%a0
     e66:	7200           	moveq #0,%d1
     e68:	7600           	moveq #0,%d3
     e6a:	6000 f604      	braw 470 <do_cmdline+0x470>
     e6e:	2f03           	movel %d3,%sp@-
     e70:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     e76:	2600           	movel %d0,%d3
     e78:	588f           	addql #4,%sp
     e7a:	6600 f3f6      	bnew 272 <do_cmdline+0x272>
     e7e:	2a6e f9cc      	moveal %fp@(-1588),%a5
     e82:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
     e88:	4879 0000 0000 	pea 0 <do_cmdline>
     e8e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     e94:	588f           	addql #4,%sp
     e96:	42ae f9c0      	clrl %fp@(-1600)
     e9a:	6000 f986      	braw 822 <do_cmdline+0x822>
     e9e:	4879 0000 0000 	pea 0 <do_cmdline>
     ea4:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     eaa:	42a7           	clrl %sp@-
     eac:	42a7           	clrl %sp@-
     eae:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     eb4:	23ee f9c8 0000 	movel %fp@(-1592),0 <do_cmdline>
     eba:	0000 
     ebc:	4fef 000c      	lea %sp@(12),%sp
     ec0:	42ae f9c0      	clrl %fp@(-1600)
     ec4:	202e f9c0      	movel %fp@(-1600),%d0
     ec8:	4cee 38f8 f978 	moveml %fp@(-1672),%d3-%d7/%a3-%a5
     ece:	4e5e           	unlk %fp
     ed0:	4e75           	rts
     ed2:	2f39 0000 0000 	movel 0 <do_cmdline>,%sp@-
     ed8:	4e94           	jsr %a4@
     eda:	588f           	addql #4,%sp
     edc:	4a85           	tstl %d5
     ede:	6700 119c      	beqw 207c <do_cmdline+0x207c>
     ee2:	42b9 0000 0000 	clrl 0 <do_cmdline>
     ee8:	7201           	moveq #1,%d1
     eea:	2d41 f9c0      	movel %d1,%fp@(-1600)
     eee:	6000 f8a4      	braw 794 <do_cmdline+0x794>
     ef2:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
     ef8:	2628 001c      	movel %a0@(28),%d3
     efc:	6600 11a0      	bnew 209e <do_cmdline+0x209e>
     f00:	7401           	moveq #1,%d2
     f02:	2142 001c      	movel %d2,%a0@(28)
     f06:	42a8 0020      	clrl %a0@(32)
     f0a:	2d7c 0000 0000 	movel #0,%fp@(-1556)
     f10:	f9ec 
     f12:	222e fa80      	movel %fp@(-1408),%d1
     f16:	0c81 0000 0258 	cmpil #600,%d1
     f1c:	6600 f5d0      	bnew 4ee <do_cmdline+0x4ee>
     f20:	7000           	moveq #0,%d0
     f22:	2f00           	movel %d0,%sp@-
     f24:	486e fb70      	pea %fp@(-1168)
     f28:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     f2e:	508f           	addql #8,%sp
     f30:	4a83           	tstl %d3
     f32:	6700 f5ea      	beqw 51e <do_cmdline+0x51e>
     f36:	42a7           	clrl %sp@-
     f38:	42a7           	clrl %sp@-
     f3a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     f40:	508f           	addql #8,%sp
     f42:	6000 f5da      	braw 51e <do_cmdline+0x51e>
     f46:	2c2e fa30      	movel %fp@(-1488),%d6
     f4a:	6000 f63e      	braw 58a <do_cmdline+0x58a>
     f4e:	2f2e f9cc      	movel %fp@(-1588),%sp@-
     f52:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     f58:	588f           	addql #4,%sp
     f5a:	4a80           	tstl %d0
     f5c:	6700 f7ae      	beqw 70c <do_cmdline+0x70c>
     f60:	4aae fff2      	tstl %fp@(-14)
     f64:	6f00 f7c6      	blew 72c <do_cmdline+0x72c>
     f68:	bcae fa18      	cmpl %fp@(-1512),%d6
     f6c:	6c00 f7be      	bgew 72c <do_cmdline+0x72c>
     f70:	2f2e fa08      	movel %fp@(-1528),%sp@-
     f74:	4e94           	jsr %a4@
     f76:	42ae fa08      	clrl %fp@(-1528)
     f7a:	588f           	addql #4,%sp
     f7c:	2f2e f9cc      	movel %fp@(-1588),%sp@-
     f80:	4eb9 0000 0000 	jsr 0 <do_cmdline>
     f86:	588f           	addql #4,%sp
     f88:	4a80           	tstl %d0
     f8a:	6700 fb4e      	beqw ada <do_cmdline+0xada>
     f8e:	2a6e f9cc      	moveal %fp@(-1588),%a5
     f92:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
     f98:	6000 f884      	braw 81e <do_cmdline+0x81e>
     f9c:	206e fa28      	moveal %fp@(-1496),%a0
     fa0:	d1c3           	addal %d3,%a0
     fa2:	2610           	movel %a0@,%d3
     fa4:	2440           	moveal %d0,%a2
     fa6:	24a8 0004      	movel %a0@(4),%a2@
     faa:	4a83           	tstl %d3
     fac:	6600 fbac      	bnew b5a <do_cmdline+0xb5a>
     fb0:	6000 f77a      	braw 72c <do_cmdline+0x72c>
     fb4:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
     fba:	f998 
     fbc:	6600 1146      	bnew 2104 <do_cmdline+0x2104>
     fc0:	2047           	moveal %d7,%a0
     fc2:	2028 000c      	movel %a0@(12),%d0
     fc6:	2068 0010      	moveal %a0@(16),%a0
     fca:	0c80 0000 0000 	cmpil #0,%d0
     fd0:	67f0           	beqs fc2 <do_cmdline+0xfc2>
     fd2:	0c80 0000 0000 	cmpil #0,%d0
     fd8:	6600 f762      	bnew 73c <do_cmdline+0x73c>
     fdc:	7001           	moveq #1,%d0
     fde:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
     fe4:	6000 f756      	braw 73c <do_cmdline+0x73c>
     fe8:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
     fee:	f998 
     ff0:	6600 083a      	bnew 182c <do_cmdline+0x182c>
     ff4:	2047           	moveal %d7,%a0
     ff6:	2028 000c      	movel %a0@(12),%d0
     ffa:	2068 0010      	moveal %a0@(16),%a0
     ffe:	0c80 0000 0000 	cmpil #0,%d0
    1004:	67f0           	beqs ff6 <do_cmdline+0xff6>
    1006:	0c80 0000 0000 	cmpil #0,%d0
    100c:	6600 f5ba      	bnew 5c8 <do_cmdline+0x5c8>
    1010:	2f2e f9cc      	movel %fp@(-1588),%sp@-
    1014:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    101a:	588f           	addql #4,%sp
    101c:	4a80           	tstl %d0
    101e:	6600 f5a8      	bnew 5c8 <do_cmdline+0x5c8>
    1022:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1028:	4aae fff2      	tstl %fp@(-14)
    102c:	6e00 f5a2      	bgtw 5d0 <do_cmdline+0x5d0>
    1030:	4aae f9b4      	tstl %fp@(-1612)
    1034:	6700 f630      	beqw 666 <do_cmdline+0x666>
    1038:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    103e:	4a80           	tstl %d0
    1040:	6700 f624      	beqw 666 <do_cmdline+0x666>
    1044:	6064           	bras 10aa <do_cmdline+0x10aa>
    1046:	7001           	moveq #1,%d0
    1048:	6000 fbec      	braw c36 <do_cmdline+0xc36>
    104c:	42a7           	clrl %sp@-
    104e:	4878 0001      	pea 1 <do_cmdline+0x1>
    1052:	2f2e f9dc      	movel %fp@(-1572),%sp@-
    1056:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    105c:	2d40 fa74      	movel %d0,%fp@(-1420)
    1060:	4fef 000c      	lea %sp@(12),%sp
    1064:	42a7           	clrl %sp@-
    1066:	42a7           	clrl %sp@-
    1068:	42a7           	clrl %sp@-
    106a:	2f04           	movel %d4,%sp@-
    106c:	2d7c 0000 0000 	movel #0,%fp@(-1536)
    1072:	fa00 
    1074:	45f9 0000 0000 	lea 0 <do_cmdline>,%a2
    107a:	4e92           	jsr %a2@
    107c:	2d40 f9f0      	movel %d0,%fp@(-1552)
    1080:	4fef 0010      	lea %sp@(16),%sp
    1084:	7201           	moveq #1,%d1
    1086:	2d41 f9f4      	movel %d1,%fp@(-1548)
    108a:	6000 fca8      	braw d34 <do_cmdline+0xd34>
    108e:	b0fc 0000      	cmpaw #0,%a0
    1092:	6c00 04ec      	bgew 1580 <do_cmdline+0x1580>
    1096:	4aae f9b4      	tstl %fp@(-1612)
    109a:	6700 f5da      	beqw 676 <do_cmdline+0x676>
    109e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    10a4:	4a80           	tstl %d0
    10a6:	6700 f5be      	beqw 666 <do_cmdline+0x666>
    10aa:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    10b0:	0680 07ff ffff 	addil #134217727,%d0
    10b6:	eb88           	lsll #5,%d0
    10b8:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    10be:	2f30 0800      	movel %a0@(0,%d0:l),%sp@-
    10c2:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    10c6:	42a7           	clrl %sp@-
    10c8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    10ce:	206e f9b4      	moveal %fp@(-1612),%a0
    10d2:	2080           	movel %d0,%a0@
    10d4:	226e f9c4      	moveal %fp@(-1596),%a1
    10d8:	22b9 0000 0000 	movel 0 <do_cmdline>,%a1@
    10de:	4fef 000c      	lea %sp@(12),%sp
    10e2:	6000 f582      	braw 666 <do_cmdline+0x666>
    10e6:	226e fa28      	moveal %fp@(-1496),%a1
    10ea:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
    10f0:	0681 07ff ffff 	addil #134217727,%d1
    10f6:	eb89           	lsll #5,%d1
    10f8:	0680 1fff ffff 	addil #536870911,%d0
    10fe:	2400           	movel %d0,%d2
    1100:	e78a           	lsll #3,%d2
    1102:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    1108:	21b1 2804 1800 	movel %a1@(4,%d2:l),%a0@(0,%d1:l)
    110e:	e788           	lsll #3,%d0
    1110:	2f31 0800      	movel %a1@(0,%d0:l),%sp@-
    1114:	4e94           	jsr %a4@
    1116:	202e fa18      	movel %fp@(-1512),%d0
    111a:	5380           	subql #1,%d0
    111c:	2d40 fa18      	movel %d0,%fp@(-1512)
    1120:	588f           	addql #4,%sp
    1122:	6f00 f550      	blew 674 <do_cmdline+0x674>
    1126:	226e fa28      	moveal %fp@(-1496),%a1
    112a:	0680 1fff ffff 	addil #536870911,%d0
    1130:	60dc           	bras 110e <do_cmdline+0x110e>
    1132:	4aae ffee      	tstl %fp@(-18)
    1136:	6c00 f5a0      	bgew 6d8 <do_cmdline+0x6d8>
    113a:	082e 0002 0017 	btst #2,%fp@(23)
    1140:	6600 f596      	bnew 6d8 <do_cmdline+0x6d8>
    1144:	2a6e f9cc      	moveal %fp@(-1588),%a5
    1148:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
    114e:	7401           	moveq #1,%d2
    1150:	2d42 f9c0      	movel %d2,%fp@(-1600)
    1154:	6000 f6cc      	braw 822 <do_cmdline+0x822>
    1158:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    115e:	6700 028a      	beqw 13ea <do_cmdline+0x13ea>
    1162:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1168:	6700 0362      	beqw 14cc <do_cmdline+0x14cc>
    116c:	4aae fff6      	tstl %fp@(-10)
    1170:	67d2           	beqs 1144 <do_cmdline+0x1144>
    1172:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1178:	6700 f558      	beqw 6d2 <do_cmdline+0x6d2>
    117c:	4aae f9c0      	tstl %fp@(-1600)
    1180:	6700 f550      	beqw 6d2 <do_cmdline+0x6d2>
    1184:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    118a:	f998 
    118c:	6600 0fd0      	bnew 215e <do_cmdline+0x215e>
    1190:	2047           	moveal %d7,%a0
    1192:	2028 000c      	movel %a0@(12),%d0
    1196:	2068 0010      	moveal %a0@(16),%a0
    119a:	0c80 0000 0000 	cmpil #0,%d0
    11a0:	67f0           	beqs 1192 <do_cmdline+0x1192>
    11a2:	0c80 0000 0000 	cmpil #0,%d0
    11a8:	671c           	beqs 11c6 <do_cmdline+0x11c6>
    11aa:	2047           	moveal %d7,%a0
    11ac:	2028 000c      	movel %a0@(12),%d0
    11b0:	2068 0010      	moveal %a0@(16),%a0
    11b4:	0c80 0000 0000 	cmpil #0,%d0
    11ba:	67f0           	beqs 11ac <do_cmdline+0x11ac>
    11bc:	0c80 0000 0000 	cmpil #0,%d0
    11c2:	6600 f50e      	bnew 6d2 <do_cmdline+0x6d2>
    11c6:	2a6e f9cc      	moveal %fp@(-1588),%a5
    11ca:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
    11d0:	6000 f650      	braw 822 <do_cmdline+0x822>
    11d4:	b488           	cmpl %a0,%d2
    11d6:	636e           	blss 1246 <do_cmdline+0x1246>
    11d8:	42a7           	clrl %sp@-
    11da:	4878 0001      	pea 1 <do_cmdline+0x1>
    11de:	2f2e f9dc      	movel %fp@(-1572),%sp@-
    11e2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    11e8:	4fef 000c      	lea %sp@(12),%sp
    11ec:	2d40 fa74      	movel %d0,%fp@(-1420)
    11f0:	4878 0001      	pea 1 <do_cmdline+0x1>
    11f4:	4878 0006      	pea 6 <do_cmdline+0x6>
    11f8:	4879 0000 0000 	pea 0 <do_cmdline>
    11fe:	2044           	moveal %d4,%a0
    1200:	4868 0008      	pea %a0@(8)
    1204:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    120a:	4fef 0010      	lea %sp@(16),%sp
    120e:	4a80           	tstl %d0
    1210:	6700 fe52      	beqw 1064 <do_cmdline+0x1064>
    1214:	7401           	moveq #1,%d2
    1216:	23c2 0000 0000 	movel %d2,0 <do_cmdline>
    121c:	42a7           	clrl %sp@-
    121e:	42a7           	clrl %sp@-
    1220:	42a7           	clrl %sp@-
    1222:	2f04           	movel %d4,%sp@-
    1224:	2d7c 0000 0000 	movel #0,%fp@(-1536)
    122a:	fa00 
    122c:	45f9 0000 0000 	lea 0 <do_cmdline>,%a2
    1232:	4e92           	jsr %a2@
    1234:	2d40 f9f0      	movel %d0,%fp@(-1552)
    1238:	4fef 0010      	lea %sp@(16),%sp
    123c:	7201           	moveq #1,%d1
    123e:	2d41 f9f4      	movel %d1,%fp@(-1548)
    1242:	6000 faf0      	braw d34 <do_cmdline+0xd34>
    1246:	327c 0001      	moveaw #1,%a1
    124a:	5388           	subql #1,%a0
    124c:	b288           	cmpl %a0,%d1
    124e:	6300 fa32      	blsw c82 <do_cmdline+0xc82>
    1252:	6000 fa4e      	braw ca2 <do_cmdline+0xca2>
    1256:	0200 fff7      	andib #-9,%d0
    125a:	1d40 fffe      	moveb %d0,%fp@(-2)
    125e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1264:	6700 013a      	beqw 13a0 <do_cmdline+0x13a0>
    1268:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    126e:	2f00           	movel %d0,%sp@-
    1270:	204e           	moveal %fp,%a0
    1272:	d1ee ffee      	addal %fp@(-18),%a0
    1276:	1028 fbd4      	moveb %a0@(-1068),%d0
    127a:	0200 0007      	andib #7,%d0
    127e:	7207           	moveq #7,%d1
    1280:	c280           	andl %d0,%d1
    1282:	2f01           	movel %d1,%sp@-
    1284:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    128a:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1290:	7400           	moveq #0,%d2
    1292:	23c2 0000 0000 	movel %d2,0 <do_cmdline>
    1298:	42b9 0000 0000 	clrl 0 <do_cmdline>
    129e:	206e ffee      	moveal %fp@(-18),%a0
    12a2:	d1c8           	addal %a0,%a0
    12a4:	41f6 8800      	lea %fp@(0,%a0:l),%a0
    12a8:	0068 0202 fb70 	oriw #514,%a0@(-1168)
    12ae:	508f           	addql #8,%sp
    12b0:	7200           	moveq #0,%d1
    12b2:	6000 f3d4      	braw 688 <do_cmdline+0x688>
    12b6:	2f0d           	movel %a5,%sp@-
    12b8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    12be:	588f           	addql #4,%sp
    12c0:	b0b9 0000 0000 	cmpl 0 <do_cmdline>,%d0
    12c6:	6736           	beqs 12fe <do_cmdline+0x12fe>
    12c8:	2f0d           	movel %a5,%sp@-
    12ca:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    12d0:	2d40 f9d0      	movel %d0,%fp@(-1584)
    12d4:	2f0d           	movel %a5,%sp@-
    12d6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    12dc:	2d40 f9b4      	movel %d0,%fp@(-1612)
    12e0:	2f0d           	movel %a5,%sp@-
    12e2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    12e8:	2d40 f9c4      	movel %d0,%fp@(-1596)
    12ec:	4fef 000c      	lea %sp@(12),%sp
    12f0:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    12f6:	6600 ee0c      	bnew 104 <do_cmdline+0x104>
    12fa:	6000 edfc      	braw f8 <do_cmdline+0xf8>
    12fe:	5280           	addql #1,%d0
    1300:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    1306:	2f0d           	movel %a5,%sp@-
    1308:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    130e:	2d40 f9d0      	movel %d0,%fp@(-1584)
    1312:	2f0d           	movel %a5,%sp@-
    1314:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    131a:	2d40 f9b4      	movel %d0,%fp@(-1612)
    131e:	2f0d           	movel %a5,%sp@-
    1320:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1326:	2d40 f9c4      	movel %d0,%fp@(-1596)
    132a:	4fef 000c      	lea %sp@(12),%sp
    132e:	60c0           	bras 12f0 <do_cmdline+0x12f0>
    1330:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    1336:	0680 07ff ffff 	addil #134217727,%d0
    133c:	eb88           	lsll #5,%d0
    133e:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    1344:	2d70 0804 f9d0 	movel %a0@(4,%d0:l),%fp@(-1584)
    134a:	2f0d           	movel %a5,%sp@-
    134c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1352:	2d40 f9b4      	movel %d0,%fp@(-1612)
    1356:	2f0d           	movel %a5,%sp@-
    1358:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    135e:	2d40 f9c4      	movel %d0,%fp@(-1596)
    1362:	508f           	addql #8,%sp
    1364:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    136a:	6600 ed98      	bnew 104 <do_cmdline+0x104>
    136e:	6000 ed88      	braw f8 <do_cmdline+0xf8>
    1372:	0800 0000      	btst #0,%d0
    1376:	6700 fd1e      	beqw 1096 <do_cmdline+0x1096>
    137a:	0200 fffe      	andib #-2,%d0
    137e:	1d40 fffe      	moveb %d0,%fp@(-2)
    1382:	202e ffee      	movel %fp@(-18),%d0
    1386:	d080           	addl %d0,%d0
    1388:	d080           	addl %d0,%d0
    138a:	41f6 0800      	lea %fp@(0,%d0:l),%a0
    138e:	216e f9b8 fd96 	movel %fp@(-1608),%a0@(-618)
    1394:	4aae f9b4      	tstl %fp@(-1612)
    1398:	6600 fd04      	bnew 109e <do_cmdline+0x109e>
    139c:	6000 f2d8      	braw 676 <do_cmdline+0x676>
    13a0:	7000           	moveq #0,%d0
    13a2:	2f00           	movel %d0,%sp@-
    13a4:	204e           	moveal %fp,%a0
    13a6:	d1ee ffee      	addal %fp@(-18),%a0
    13aa:	1028 fbd4      	moveb %a0@(-1068),%d0
    13ae:	0200 0007      	andib #7,%d0
    13b2:	7207           	moveq #7,%d1
    13b4:	c280           	andl %d0,%d1
    13b6:	2f01           	movel %d1,%sp@-
    13b8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    13be:	42b9 0000 0000 	clrl 0 <do_cmdline>
    13c4:	7400           	moveq #0,%d2
    13c6:	23c2 0000 0000 	movel %d2,0 <do_cmdline>
    13cc:	42b9 0000 0000 	clrl 0 <do_cmdline>
    13d2:	206e ffee      	moveal %fp@(-18),%a0
    13d6:	d1c8           	addal %a0,%a0
    13d8:	41f6 8800      	lea %fp@(0,%a0:l),%a0
    13dc:	0068 0202 fb70 	oriw #514,%a0@(-1168)
    13e2:	508f           	addql #8,%sp
    13e4:	7200           	moveq #0,%d1
    13e6:	6000 f2a0      	braw 688 <do_cmdline+0x688>
    13ea:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    13f0:	6700 f2e0      	beqw 6d2 <do_cmdline+0x6d2>
    13f4:	4aae fff6      	tstl %fp@(-10)
    13f8:	6600 f2d8      	bnew 6d2 <do_cmdline+0x6d2>
    13fc:	2a6e f9cc      	moveal %fp@(-1588),%a5
    1400:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
    1406:	7601           	moveq #1,%d3
    1408:	2d43 f9c0      	movel %d3,%fp@(-1600)
    140c:	6000 f414      	braw 822 <do_cmdline+0x822>
    1410:	0cae 0000 0000 	cmpil #0,%fp@(12)
    1416:	000c 
    1418:	6700 fe9c      	beqw 12b6 <do_cmdline+0x12b6>
    141c:	202e 000c      	movel %fp@(12),%d0
    1420:	6000 ecb8      	braw da <do_cmdline+0xda>
    1424:	42a7           	clrl %sp@-
    1426:	486e fa10      	pea %fp@(-1520)
    142a:	2f04           	movel %d4,%sp@-
    142c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1432:	2600           	movel %d0,%d3
    1434:	4fef 000c      	lea %sp@(12),%sp
    1438:	6600 f9a8      	bnew de2 <do_cmdline+0xde2>
    143c:	206e fa10      	moveal %fp@(-1520),%a0
    1440:	7200           	moveq #0,%d1
    1442:	6000 f02c      	braw 470 <do_cmdline+0x470>
    1446:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    144c:	2d7c 0000 0000 	movel #0,%fp@(-1556)
    1452:	f9ec 
    1454:	4a80           	tstl %d0
    1456:	6700 f8fc      	beqw d54 <do_cmdline+0xd54>
    145a:	7401           	moveq #1,%d2
    145c:	2d42 fa88      	movel %d2,%fp@(-1400)
    1460:	486e fb70      	pea %fp@(-1168)
    1464:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    146a:	4e90           	jsr %a0@
    146c:	588f           	addql #4,%sp
    146e:	6000 f8e4      	braw d54 <do_cmdline+0xd54>
    1472:	2f04           	movel %d4,%sp@-
    1474:	4e94           	jsr %a4@
    1476:	42ae fa08      	clrl %fp@(-1528)
    147a:	588f           	addql #4,%sp
    147c:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    1482:	f998 
    1484:	6600 039e      	bnew 1824 <do_cmdline+0x1824>
    1488:	2047           	moveal %d7,%a0
    148a:	2028 000c      	movel %a0@(12),%d0
    148e:	2068 0010      	moveal %a0@(16),%a0
    1492:	0c80 0000 0000 	cmpil #0,%d0
    1498:	67f0           	beqs 148a <do_cmdline+0x148a>
    149a:	0c80 0000 0000 	cmpil #0,%d0
    14a0:	6600 f114      	bnew 5b6 <do_cmdline+0x5b6>
    14a4:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    14aa:	6700 f10a      	beqw 5b6 <do_cmdline+0x5b6>
    14ae:	2f39 0000 0000 	movel 0 <do_cmdline>,%sp@-
    14b4:	4e94           	jsr %a4@
    14b6:	23f9 0000 0000 	movel 0 <do_cmdline>,0 <do_cmdline>
    14bc:	0000 0000 
    14c0:	42b9 0000 0000 	clrl 0 <do_cmdline>
    14c6:	588f           	addql #4,%sp
    14c8:	6000 f0ec      	braw 5b6 <do_cmdline+0x5b6>
    14cc:	43f9 0000 0000 	lea 0 <do_cmdline>,%a1
    14d2:	2011           	movel %a1@,%d0
    14d4:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
    14da:	0000 0000 
    14de:	6700 00f8      	beqw 15d8 <do_cmdline+0x15d8>
    14e2:	0800 000e      	btst #14,%d0
    14e6:	6600 00f0      	bnew 15d8 <do_cmdline+0x15d8>
    14ea:	202e fff6      	movel %fp@(-10),%d0
    14ee:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    14f4:	6600 fc76      	bnew 116c <do_cmdline+0x116c>
    14f8:	4a80           	tstl %d0
    14fa:	6600 fc76      	bnew 1172 <do_cmdline+0x1172>
    14fe:	4aae f9c0      	tstl %fp@(-1600)
    1502:	6700 f1ce      	beqw 6d2 <do_cmdline+0x6d2>
    1506:	6000 fc7c      	braw 1184 <do_cmdline+0x1184>
    150a:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1510:	6000 f198      	braw 6aa <do_cmdline+0x6aa>
    1514:	2240           	moveal %d0,%a1
    1516:	2211           	movel %a1@,%d1
    1518:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    151e:	f998 
    1520:	6600 0bfa      	bnew 211c <do_cmdline+0x211c>
    1524:	2047           	moveal %d7,%a0
    1526:	2028 000c      	movel %a0@(12),%d0
    152a:	2068 0010      	moveal %a0@(16),%a0
    152e:	0c80 0000 0000 	cmpil #0,%d0
    1534:	67f0           	beqs 1526 <do_cmdline+0x1526>
    1536:	2f01           	movel %d1,%sp@-
    1538:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    153c:	0c80 0000 0000 	cmpil #0,%d0
    1542:	57c0           	seq %d0
    1544:	4880           	extw %d0
    1546:	48c0           	extl %d0
    1548:	4480           	negl %d0
    154a:	2f00           	movel %d0,%sp@-
    154c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1552:	246e f9b4      	moveal %fp@(-1612),%a2
    1556:	2480           	movel %d0,%a2@
    1558:	206e f9c4      	moveal %fp@(-1596),%a0
    155c:	20b9 0000 0000 	movel 0 <do_cmdline>,%a0@
    1562:	4fef 000c      	lea %sp@(12),%sp
    1566:	6000 f5be      	braw b26 <do_cmdline+0xb26>
    156a:	2f04           	movel %d4,%sp@-
    156c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1572:	2040           	moveal %d0,%a0
    1574:	2d40 fa10      	movel %d0,%fp@(-1520)
    1578:	588f           	addql #4,%sp
    157a:	7200           	moveq #0,%d1
    157c:	6000 eef2      	braw 470 <do_cmdline+0x470>
    1580:	486e fff2      	pea %fp@(-14)
    1584:	4878 0018      	pea 18 <do_cmdline+0x18>
    1588:	4868 ffff      	pea %a0@(-1)
    158c:	486e fb70      	pea %fp@(-1168)
    1590:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1596:	4fef 0010      	lea %sp@(16),%sp
    159a:	4aae f9b4      	tstl %fp@(-1612)
    159e:	6600 fa98      	bnew 1038 <do_cmdline+0x1038>
    15a2:	6000 f0c2      	braw 666 <do_cmdline+0x666>
    15a6:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    15ac:	6700 eef8      	beqw 4a6 <do_cmdline+0x4a6>
    15b0:	282e fa10      	movel %fp@(-1520),%d4
    15b4:	2f04           	movel %d4,%sp@-
    15b6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    15bc:	222e fa80      	movel %fp@(-1408),%d1
    15c0:	588f           	addql #4,%sp
    15c2:	6000 ef20      	braw 4e4 <do_cmdline+0x4e4>
    15c6:	0c00 0022      	cmpib #34,%d0
    15ca:	6600 f870      	bnew e3c <do_cmdline+0xe3c>
    15ce:	262e fa88      	movel %fp@(-1400),%d3
    15d2:	6600 f88e      	bnew e62 <do_cmdline+0xe62>
    15d6:	6092           	bras 156a <do_cmdline+0x156a>
    15d8:	4a40           	tstw %d0
    15da:	6b00 ff0e      	bmiw 14ea <do_cmdline+0x14ea>
    15de:	4aae fff6      	tstl %fp@(-10)
    15e2:	6600 fb8e      	bnew 1172 <do_cmdline+0x1172>
    15e6:	6000 fb5c      	braw 1144 <do_cmdline+0x1144>
    15ea:	2f01           	movel %d1,%sp@-
    15ec:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    15f0:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    15f6:	2013           	movel %a3@,%d0
    15f8:	0680 07ff ffff 	addil #134217727,%d0
    15fe:	eb88           	lsll #5,%d0
    1600:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    1606:	2230 0800      	movel %a0@(0,%d0:l),%d1
    160a:	508f           	addql #8,%sp
    160c:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    1612:	f998 
    1614:	6600 0f42      	bnew 2558 <do_cmdline+0x2558>
    1618:	2047           	moveal %d7,%a0
    161a:	2028 000c      	movel %a0@(12),%d0
    161e:	2068 0010      	moveal %a0@(16),%a0
    1622:	0c80 0000 0000 	cmpil #0,%d0
    1628:	67f0           	beqs 161a <do_cmdline+0x161a>
    162a:	2f01           	movel %d1,%sp@-
    162c:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    1630:	0c80 0000 0000 	cmpil #0,%d0
    1636:	57c0           	seq %d0
    1638:	4880           	extw %d0
    163a:	48c0           	extl %d0
    163c:	4480           	negl %d0
    163e:	2f00           	movel %d0,%sp@-
    1640:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1646:	226e f9b4      	moveal %fp@(-1612),%a1
    164a:	2280           	movel %d0,%a1@
    164c:	246e f9c4      	moveal %fp@(-1596),%a2
    1650:	24b9 0000 0000 	movel 0 <do_cmdline>,%a2@
    1656:	4fef 000c      	lea %sp@(12),%sp
    165a:	4a83           	tstl %d3
    165c:	6600 f4fc      	bnew b5a <do_cmdline+0xb5a>
    1660:	6000 f0ca      	braw 72c <do_cmdline+0x72c>
    1664:	2a6e f9cc      	moveal %fp@(-1588),%a5
    1668:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
    166e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1674:	6700 f1a8      	beqw 81e <do_cmdline+0x81e>
    1678:	082e 0002 0017 	btst #2,%fp@(23)
    167e:	6600 f19e      	bnew 81e <do_cmdline+0x81e>
    1682:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1688:	42ae f9c0      	clrl %fp@(-1600)
    168c:	6000 f194      	braw 822 <do_cmdline+0x822>
    1690:	42ae fa70      	clrl %fp@(-1424)
    1694:	4aae f9f0      	tstl %fp@(-1552)
    1698:	6700 0bfe      	beqw 2298 <do_cmdline+0x2298>
    169c:	206e fa80      	moveal %fp@(-1408),%a0
    16a0:	2008           	movel %a0,%d0
    16a2:	b0fc 0258      	cmpaw #600,%a0
    16a6:	6700 0af0      	beqw 2198 <do_cmdline+0x2198>
    16aa:	226e f9f0      	moveal %fp@(-1552),%a1
    16ae:	1211           	moveb %a1@,%d1
    16b0:	0c01 0021      	cmpib #33,%d1
    16b4:	6700 1010      	beqw 26c6 <do_cmdline+0x26c6>
    16b8:	226e fa88      	moveal %fp@(-1400),%a1
    16bc:	4a80           	tstl %d0
    16be:	6d00 10ba      	bltw 277a <do_cmdline+0x277a>
    16c2:	2040           	moveal %d0,%a0
    16c4:	d1c0           	addal %d0,%a0
    16c6:	d1c8           	addal %a0,%a0
    16c8:	d1c0           	addal %d0,%a0
    16ca:	d1c8           	addal %a0,%a0
    16cc:	d1c8           	addal %a0,%a0
    16ce:	d1fc 0000 0000 	addal #0,%a0
    16d4:	2428 0008      	movel %a0@(8),%d2
    16d8:	2068 000c      	moveal %a0@(12),%a0
    16dc:	0c82 0000 0000 	cmpil #0,%d2
    16e2:	6712           	beqs 16f6 <do_cmdline+0x16f6>
    16e4:	0c82 0000 0000 	cmpil #0,%d2
    16ea:	6600 1124      	bnew 2810 <do_cmdline+0x2810>
    16ee:	0c01 0021      	cmpib #33,%d1
    16f2:	6700 0418      	beqw 1b0c <do_cmdline+0x1b0c>
    16f6:	42ae fa8c      	clrl %fp@(-1396)
    16fa:	2d48 fa84      	movel %a0,%fp@(-1404)
    16fe:	7201           	moveq #1,%d1
    1700:	2d41 f9dc      	movel %d1,%fp@(-1572)
    1704:	b2fc 0000      	cmpaw #0,%a1
    1708:	6600 0444      	bnew 1b4e <do_cmdline+0x1b4e>
    170c:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1712:	670e           	beqs 1722 <do_cmdline+0x1722>
    1714:	262e fa84      	movel %fp@(-1404),%d3
    1718:	0283 0004 0000 	andil #262144,%d3
    171e:	6700 16da      	beqw 2dfa <do_cmdline+0x2dfa>
    1722:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1728:	670a           	beqs 1734 <do_cmdline+0x1734>
    172a:	082e 0006 fa85 	btst #6,%fp@(-1403)
    1730:	6600 1538      	bnew 2c6a <do_cmdline+0x2c6a>
    1734:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    173a:	2628 12a0      	movel %a0@(4768),%d3
    173e:	660a           	bnes 174a <do_cmdline+0x174a>
    1740:	082e 0004 fa85 	btst #4,%fp@(-1403)
    1746:	6600 1dc8      	bnew 3510 <do_cmdline+0x3510>
    174a:	4a80           	tstl %d0
    174c:	6d64           	blts 17b2 <do_cmdline+0x17b2>
    174e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1754:	670e           	beqs 1764 <do_cmdline+0x1764>
    1756:	262e fa84      	movel %fp@(-1404),%d3
    175a:	0283 0008 0000 	andil #524288,%d3
    1760:	6700 194a      	beqw 30ac <do_cmdline+0x30ac>
    1764:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    176a:	4a80           	tstl %d0
    176c:	670e           	beqs 177c <do_cmdline+0x177c>
    176e:	262e fa84      	movel %fp@(-1404),%d3
    1772:	0283 0100 0000 	andil #16777216,%d3
    1778:	6700 166e      	beqw 2de8 <do_cmdline+0x2de8>
    177c:	262e fa84      	movel %fp@(-1404),%d3
    1780:	0283 0108 0000 	andil #17301504,%d3
    1786:	662a           	bnes 17b2 <do_cmdline+0x17b2>
    1788:	202e fa80      	movel %fp@(-1408),%d0
    178c:	744c           	moveq #76,%d2
    178e:	b480           	cmpl %d0,%d2
    1790:	6720           	beqs 17b2 <do_cmdline+0x17b2>
    1792:	0c80 0000 008b 	cmpil #139,%d0
    1798:	6718           	beqs 17b2 <do_cmdline+0x17b2>
    179a:	0c80 0000 00a8 	cmpil #168,%d0
    17a0:	6710           	beqs 17b2 <do_cmdline+0x17b2>
    17a2:	4a80           	tstl %d0
    17a4:	6d0c           	blts 17b2 <do_cmdline+0x17b2>
    17a6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    17ac:	4a80           	tstl %d0
    17ae:	6600 fc8c      	bnew 143c <do_cmdline+0x143c>
    17b2:	242e fa84      	movel %fp@(-1404),%d2
    17b6:	2042           	moveal %d2,%a0
    17b8:	4aae f9dc      	tstl %fp@(-1572)
    17bc:	6600 0392      	bnew 1b50 <do_cmdline+0x1b50>
    17c0:	7601           	moveq #1,%d3
    17c2:	c682           	andl %d2,%d3
    17c4:	0802 0000      	btst #0,%d2
    17c8:	6608           	bnes 17d2 <do_cmdline+0x17d2>
    17ca:	4aae fa90      	tstl %fp@(-1392)
    17ce:	6e00 1a56      	bgtw 3226 <do_cmdline+0x3226>
    17d2:	0802 0001      	btst #1,%d2
    17d6:	6600 1056      	bnew 282e <do_cmdline+0x282e>
    17da:	4aae fa8c      	tstl %fp@(-1396)
    17de:	6700 1542      	beqw 2d22 <do_cmdline+0x2d22>
    17e2:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    17e8:	fa10 
    17ea:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    17f0:	7600           	moveq #0,%d3
    17f2:	2279 0000 0000 	moveal 0 <do_cmdline>,%a1
    17f8:	4aa9 001c      	tstl %a1@(28)
    17fc:	660a           	bnes 1808 <do_cmdline+0x1808>
    17fe:	7001           	moveq #1,%d0
    1800:	2340 001c      	movel %d0,%a1@(28)
    1804:	42a9 0020      	clrl %a1@(32)
    1808:	7200           	moveq #0,%d1
    180a:	6000 ec82      	braw 48e <do_cmdline+0x48e>
    180e:	0c2e 003a f9fc 	cmpib #58,%fp@(-1540)
    1814:	6700 f626      	beqw e3c <do_cmdline+0xe3c>
    1818:	262e fa88      	movel %fp@(-1400),%d3
    181c:	6600 f644      	bnew e62 <do_cmdline+0xe62>
    1820:	6000 fd48      	braw 156a <do_cmdline+0x156a>
    1824:	202e f998      	movel %fp@(-1640),%d0
    1828:	6000 fc70      	braw 149a <do_cmdline+0x149a>
    182c:	202e f998      	movel %fp@(-1640),%d0
    1830:	6000 f7d4      	braw 1006 <do_cmdline+0x1006>
    1834:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    183a:	4a80           	tstl %d0
    183c:	6600 f040      	bnew 87e <do_cmdline+0x87e>
    1840:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1846:	671c           	beqs 1864 <do_cmdline+0x1864>
    1848:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    184e:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
    1854:	0000 0000 
    1858:	6700 0d8a      	beqw 25e4 <do_cmdline+0x25e4>
    185c:	0800 000e      	btst #14,%d0
    1860:	6600 0d82      	bnew 25e4 <do_cmdline+0x25e4>
    1864:	2047           	moveal %d7,%a0
    1866:	0cae 0000 0000 	cmpil #0,%fp@(12)
    186c:	000c 
    186e:	6600 13ce      	bnew 2c3e <do_cmdline+0x2c3e>
    1872:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    1878:	2028 000c      	movel %a0@(12),%d0
    187c:	2068 0010      	moveal %a0@(16),%a0
    1880:	0c80 0000 0000 	cmpil #0,%d0
    1886:	67f0           	beqs 1878 <do_cmdline+0x1878>
    1888:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
    188e:	0c80 0000 0000 	cmpil #0,%d0
    1894:	6700 17f4      	beqw 308a <do_cmdline+0x308a>
    1898:	2047           	moveal %d7,%a0
    189a:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    18a0:	2028 000c      	movel %a0@(12),%d0
    18a4:	2068 0010      	moveal %a0@(16),%a0
    18a8:	0c80 0000 0000 	cmpil #0,%d0
    18ae:	67f0           	beqs 18a0 <do_cmdline+0x18a0>
    18b0:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
    18b6:	0c80 0000 0000 	cmpil #0,%d0
    18bc:	6600 efc0      	bnew 87e <do_cmdline+0x87e>
    18c0:	2f0d           	movel %a5,%sp@-
    18c2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    18c8:	588f           	addql #4,%sp
    18ca:	4a80           	tstl %d0
    18cc:	6600 efb0      	bnew 87e <do_cmdline+0x87e>
    18d0:	206e ffee      	moveal %fp@(-18),%a0
    18d4:	d1c8           	addal %a0,%a0
    18d6:	41f6 8800      	lea %fp@(0,%a0:l),%a0
    18da:	3028 fb70      	movew %a0@(-1168),%d0
    18de:	0800 0008      	btst #8,%d0
    18e2:	6600 1596      	bnew 2e7a <do_cmdline+0x2e7a>
    18e6:	0800 0003      	btst #3,%d0
    18ea:	6600 1566      	bnew 2e52 <do_cmdline+0x2e52>
    18ee:	0800 0004      	btst #4,%d0
    18f2:	6700 1536      	beqw 2e2a <do_cmdline+0x2e2a>
    18f6:	4879 0000 0000 	pea 0 <do_cmdline>
    18fc:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1902:	588f           	addql #4,%sp
    1904:	78f2           	moveq #-14,%d4
    1906:	d88e           	addl %fp,%d4
    1908:	263c 0000 0000 	movel #0,%d3
    190e:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
    1914:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    191a:	6000 ef78      	braw 894 <do_cmdline+0x894>
    191e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1924:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    192a:	6700 f024      	beqw 950 <do_cmdline+0x950>
    192e:	7201           	moveq #1,%d1
    1930:	23c1 0000 0000 	movel %d1,0 <do_cmdline>
    1936:	6000 f018      	braw 950 <do_cmdline+0x950>
    193a:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1940:	23ee fa40 0000 	movel %fp@(-1472),0 <do_cmdline>
    1946:	0000 
    1948:	23ee fa44 0000 	movel %fp@(-1468),0 <do_cmdline>
    194e:	0000 
    1950:	23ee fa48 0000 	movel %fp@(-1464),0 <do_cmdline>
    1956:	0000 
    1958:	2f2e fa4c      	movel %fp@(-1460),%sp@-
    195c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1962:	2f2e fa50      	movel %fp@(-1456),%sp@-
    1966:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    196c:	23ee fa54 0000 	movel %fp@(-1452),0 <do_cmdline>
    1972:	0000 
    1974:	23ee fa58 0000 	movel %fp@(-1448),0 <do_cmdline>
    197a:	0000 
    197c:	23ee fa5c 0000 	movel %fp@(-1444),0 <do_cmdline>
    1982:	0000 
    1984:	23ee fa60 0000 	movel %fp@(-1440),0 <do_cmdline>
    198a:	0000 
    198c:	23ee fa64 0000 	movel %fp@(-1436),0 <do_cmdline>
    1992:	0000 
    1994:	23ee fa68 0000 	movel %fp@(-1432),0 <do_cmdline>
    199a:	0000 
    199c:	508f           	addql #8,%sp
    199e:	23ee f9c8 0000 	movel %fp@(-1592),0 <do_cmdline>
    19a4:	0000 
    19a6:	266e fffa      	moveal %fp@(-6),%a3
    19aa:	b6fc 0000      	cmpaw #0,%a3
    19ae:	6600 f088      	bnew a38 <do_cmdline+0xa38>
    19b2:	6000 f096      	braw a4a <do_cmdline+0xa4a>
    19b6:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19bc:	000c 
    19be:	6700 00b8      	beqw 1a78 <do_cmdline+0x1a78>
    19c2:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19c8:	000c 
    19ca:	6700 efb8      	beqw 984 <do_cmdline+0x984>
    19ce:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19d4:	000c 
    19d6:	6700 00d2      	beqw 1aaa <do_cmdline+0x1aaa>
    19da:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19e0:	000c 
    19e2:	6700 efc8      	beqw 9ac <do_cmdline+0x9ac>
    19e6:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19ec:	000c 
    19ee:	6612           	bnes 1a02 <do_cmdline+0x1a02>
    19f0:	53b9 0000 0000 	subql #1,0 <do_cmdline>
    19f6:	0cae 0000 0000 	cmpil #0,%fp@(12)
    19fc:	000c 
    19fe:	6700 efd4      	beqw 9d4 <do_cmdline+0x9d4>
    1a02:	0cae 0000 0000 	cmpil #0,%fp@(12)
    1a08:	000c 
    1a0a:	6700 00b6      	beqw 1ac2 <do_cmdline+0x1ac2>
    1a0e:	202e 000c      	movel %fp@(12),%d0
    1a12:	0c80 0000 0000 	cmpil #0,%d0
    1a18:	6600 f004      	bnew a1e <do_cmdline+0xa1e>
    1a1c:	2639 0000 0000 	movel 0 <do_cmdline>,%d3
    1a22:	b6b9 0000 0000 	cmpl 0 <do_cmdline>,%d3
    1a28:	6c00 eff4      	bgew a1e <do_cmdline+0xa1e>
    1a2c:	0cae 0000 0000 	cmpil #0,%fp@(12)
    1a32:	000c 
    1a34:	661c           	bnes 1a52 <do_cmdline+0x1a52>
    1a36:	2047           	moveal %d7,%a0
    1a38:	2d68 000c f9a8 	movel %a0@(12),%fp@(-1624)
    1a3e:	2068 0010      	moveal %a0@(16),%a0
    1a42:	0cae 0000 0000 	cmpil #0,%fp@(-1624)
    1a48:	f9a8 
    1a4a:	67ec           	beqs 1a38 <do_cmdline+0x1a38>
    1a4c:	2d6e f9a8 000c 	movel %fp@(-1624),%fp@(12)
    1a52:	203c 0000 0000 	movel #0,%d0
    1a58:	0cae 0000 0000 	cmpil #0,%fp@(12)
    1a5e:	000c 
    1a60:	6770           	beqs 1ad2 <do_cmdline+0x1ad2>
    1a62:	2f00           	movel %d0,%sp@-
    1a64:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1a6a:	588f           	addql #4,%sp
    1a6c:	4aae f9e0      	tstl %fp@(-1568)
    1a70:	6700 efb4      	beqw a26 <do_cmdline+0xa26>
    1a74:	6000 fec4      	braw 193a <do_cmdline+0x193a>
    1a78:	2f0d           	movel %a5,%sp@-
    1a7a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1a80:	588f           	addql #4,%sp
    1a82:	b0b9 0000 0000 	cmpl 0 <do_cmdline>,%d0
    1a88:	6c00 ff38      	bgew 19c2 <do_cmdline+0x19c2>
    1a8c:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1a92:	6600 ef8a      	bnew a1e <do_cmdline+0xa1e>
    1a96:	7401           	moveq #1,%d2
    1a98:	23c2 0000 0000 	movel %d2,0 <do_cmdline>
    1a9e:	4aae f9e0      	tstl %fp@(-1568)
    1aa2:	6700 ef82      	beqw a26 <do_cmdline+0xa26>
    1aa6:	6000 fe92      	braw 193a <do_cmdline+0x193a>
    1aaa:	2f0d           	movel %a5,%sp@-
    1aac:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1ab2:	5280           	addql #1,%d0
    1ab4:	588f           	addql #4,%sp
    1ab6:	b0b9 0000 0000 	cmpl 0 <do_cmdline>,%d0
    1abc:	6dce           	blts 1a8c <do_cmdline+0x1a8c>
    1abe:	6000 ff1a      	braw 19da <do_cmdline+0x19da>
    1ac2:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
    1ac8:	b2b9 0000 0000 	cmpl 0 <do_cmdline>,%d1
    1ace:	6c00 ef4e      	bgew a1e <do_cmdline+0xa1e>
    1ad2:	203c 0000 0000 	movel #0,%d0
    1ad8:	2f00           	movel %d0,%sp@-
    1ada:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1ae0:	588f           	addql #4,%sp
    1ae2:	6088           	bras 1a6c <do_cmdline+0x1a6c>
    1ae4:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1aea:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1af0:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1af6:	53b9 0000 0000 	subql #1,0 <do_cmdline>
    1afc:	6000 efb8      	braw ab6 <do_cmdline+0xab6>
    1b00:	7001           	moveq #1,%d0
    1b02:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    1b08:	6000 ee46      	braw 950 <do_cmdline+0x950>
    1b0c:	7601           	moveq #1,%d3
    1b0e:	2d43 f9dc      	movel %d3,%fp@(-1572)
    1b12:	0c80 0000 0197 	cmpil #407,%d0
    1b18:	6712           	beqs 1b2c <do_cmdline+0x1b2c>
    1b1a:	0c80 0000 01b6 	cmpil #438,%d0
    1b20:	670a           	beqs 1b2c <do_cmdline+0x1b2c>
    1b22:	0c80 0000 01bb 	cmpil #443,%d0
    1b28:	6600 19f8      	bnew 3522 <do_cmdline+0x3522>
    1b2c:	7200           	moveq #0,%d1
    1b2e:	2d41 fa8c      	movel %d1,%fp@(-1396)
    1b32:	2d48 fa84      	movel %a0,%fp@(-1404)
    1b36:	4aae fa88      	tstl %fp@(-1400)
    1b3a:	6700 fbd0      	beqw 170c <do_cmdline+0x170c>
    1b3e:	4aae f9dc      	tstl %fp@(-1572)
    1b42:	660a           	bnes 1b4e <do_cmdline+0x1b4e>
    1b44:	2608           	movel %a0,%d3
    1b46:	0803 0001      	btst #1,%d3
    1b4a:	6700 fc8e      	beqw 17da <do_cmdline+0x17da>
    1b4e:	2408           	movel %a0,%d2
    1b50:	202e fa9c      	movel %fp@(-1380),%d0
    1b54:	760a           	moveq #10,%d3
    1b56:	b680           	cmpl %d0,%d3
    1b58:	6700 04f4      	beqw 204e <do_cmdline+0x204e>
    1b5c:	0802 000c      	btst #12,%d2
    1b60:	6618           	bnes 1b7a <do_cmdline+0x1b7a>
    1b62:	4aae fa94      	tstl %fp@(-1388)
    1b66:	6606           	bnes 1b6e <do_cmdline+0x1b6e>
    1b68:	7601           	moveq #1,%d3
    1b6a:	2d43 fa94      	movel %d3,%fp@(-1388)
    1b6e:	4aae fa98      	tstl %fp@(-1384)
    1b72:	6606           	bnes 1b7a <do_cmdline+0x1b7a>
    1b74:	7201           	moveq #1,%d1
    1b76:	2d41 fa98      	movel %d1,%fp@(-1384)
    1b7a:	0802 0006      	btst #6,%d2
    1b7e:	6608           	bnes 1b88 <do_cmdline+0x1b88>
    1b80:	7401           	moveq #1,%d2
    1b82:	b4ae fa90      	cmpl %fp@(-1392),%d2
    1b86:	6c32           	bges 1bba <do_cmdline+0x1bba>
    1b88:	80b9 0000 0000 	orl 0 <do_cmdline>,%d0
    1b8e:	662a           	bnes 1bba <do_cmdline+0x1bba>
    1b90:	42a7           	clrl %sp@-
    1b92:	2044           	moveal %d4,%a0
    1b94:	4868 0028      	pea %a0@(40)
    1b98:	2f2e fa94      	movel %fp@(-1388),%sp@-
    1b9c:	263c 0000 0000 	movel #0,%d3
    1ba2:	2243           	moveal %d3,%a1
    1ba4:	4e91           	jsr %a1@
    1ba6:	2444           	moveal %d4,%a2
    1ba8:	486a 002c      	pea %a2@(44)
    1bac:	42a7           	clrl %sp@-
    1bae:	2f2e fa98      	movel %fp@(-1384),%sp@-
    1bb2:	2043           	moveal %d3,%a0
    1bb4:	4e90           	jsr %a0@
    1bb6:	4fef 0018      	lea %sp@(24),%sp
    1bba:	202e fa80      	movel %fp@(-1408),%d0
    1bbe:	0c80 0000 0126 	cmpil #294,%d0
    1bc4:	6700 06ec      	beqw 22b2 <do_cmdline+0x22b2>
    1bc8:	0c80 0000 010d 	cmpil #269,%d0
    1bce:	6700 06e2      	beqw 22b2 <do_cmdline+0x22b2>
    1bd2:	2200           	movel %d0,%d1
    1bd4:	0681 ffff ff45 	addil #-187,%d1
    1bda:	7401           	moveq #1,%d2
    1bdc:	b481           	cmpl %d1,%d2
    1bde:	6400 06d2      	bccw 22b2 <do_cmdline+0x22b2>
    1be2:	2200           	movel %d0,%d1
    1be4:	0681 ffff fefc 	addil #-260,%d1
    1bea:	b481           	cmpl %d1,%d2
    1bec:	6400 06c4      	bccw 22b2 <do_cmdline+0x22b2>
    1bf0:	43f9 0000 0000 	lea 0 <do_cmdline>,%a1
    1bf6:	2011           	movel %a1@,%d0
    1bf8:	0cb9 000f 423f 	cmpil #999999,0 <do_cmdline>
    1bfe:	0000 0000 
    1c02:	6708           	beqs 1c0c <do_cmdline+0x1c0c>
    1c04:	0800 000e      	btst #14,%d0
    1c08:	6700 073e      	beqw 2348 <do_cmdline+0x2348>
    1c0c:	4a40           	tstw %d0
    1c0e:	6b00 0738      	bmiw 2348 <do_cmdline+0x2348>
    1c12:	0cae 0000 0248 	cmpil #584,%fp@(-1408)
    1c18:	fa80 
    1c1a:	6600 08c2      	bnew 24de <do_cmdline+0x24de>
    1c1e:	2d6e f9f0 fa6c 	movel %fp@(-1552),%fp@(-1428)
    1c24:	082e 0001 fa85 	btst #1,%fp@(-1403)
    1c2a:	6700 0094      	beqw 1cc0 <do_cmdline+0x1cc0>
    1c2e:	262e fa6c      	movel %fp@(-1428),%d3
    1c32:	2043           	moveal %d3,%a0
    1c34:	0c10 002b      	cmpib #43,%a0@
    1c38:	6600 0086      	bnew 1cc0 <do_cmdline+0x1cc0>
    1c3c:	260d           	movel %a5,%d3
    1c3e:	2d6e f998 f9f0 	movel %fp@(-1640),%fp@(-1552)
    1c44:	2a48           	moveal %a0,%a5
    1c46:	0c2d 002b 0001 	cmpib #43,%a5@(1)
    1c4c:	666a           	bnes 1cb8 <do_cmdline+0x1cb8>
    1c4e:	43ed 0002      	lea %a5@(2),%a1
    1c52:	2d49 f9f4      	movel %a1,%fp@(-1548)
    1c56:	2d49 fa14      	movel %a1,%fp@(-1516)
    1c5a:	0c11 0062      	cmpib #98,%a1@
    1c5e:	6600 0762      	bnew 23c2 <do_cmdline+0x23c2>
    1c62:	0c2d 0069 0003 	cmpib #105,%a5@(3)
    1c68:	6600 0758      	bnew 23c2 <do_cmdline+0x23c2>
    1c6c:	0c2d 006e 0004 	cmpib #110,%a5@(4)
    1c72:	6600 074e      	bnew 23c2 <do_cmdline+0x23c2>
    1c76:	0c2d 006e 0002 	cmpib #110,%a5@(2)
    1c7c:	6700 080a      	beqw 2488 <do_cmdline+0x2488>
    1c80:	7001           	moveq #1,%d0
    1c82:	2d40 fabc      	movel %d0,%fp@(-1348)
    1c86:	42a7           	clrl %sp@-
    1c88:	4878 0003      	pea 3 <do_cmdline+0x3>
    1c8c:	4879 0000 0000 	pea 0 <do_cmdline>
    1c92:	486e fa14      	pea %fp@(-1516)
    1c96:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1c9c:	4fef 0010      	lea %sp@(16),%sp
    1ca0:	4a80           	tstl %d0
    1ca2:	6600 0704      	bnew 23a8 <do_cmdline+0x23a8>
    1ca6:	4aae f9dc      	tstl %fp@(-1572)
    1caa:	6700 14d8      	beqw 3184 <do_cmdline+0x3184>
    1cae:	2a6e fa6c      	moveal %fp@(-1428),%a5
    1cb2:	0c15 002b      	cmpib #43,%a5@
    1cb6:	678e           	beqs 1c46 <do_cmdline+0x1c46>
    1cb8:	2a43           	moveal %d3,%a5
    1cba:	2d6e f9f0 f998 	movel %fp@(-1552),%fp@(-1640)
    1cc0:	206e fa80      	moveal %fp@(-1408),%a0
    1cc4:	b0fc 022d      	cmpaw #557,%a0
    1cc8:	6708           	beqs 1cd2 <do_cmdline+0x1cd2>
    1cca:	b0fc 0217      	cmpaw #535,%a0
    1cce:	6600 0832      	bnew 2502 <do_cmdline+0x2502>
    1cd2:	226e fa6c      	moveal %fp@(-1428),%a1
    1cd6:	1011           	moveb %a1@,%d0
    1cd8:	0c00 003e      	cmpib #62,%d0
    1cdc:	6700 13e0      	beqw 30be <do_cmdline+0x30be>
    1ce0:	0c00 0021      	cmpib #33,%d0
    1ce4:	6612           	bnes 1cf8 <do_cmdline+0x1cf8>
    1ce6:	b0fc 022d      	cmpaw #557,%a0
    1cea:	660c           	bnes 1cf8 <do_cmdline+0x1cf8>
    1cec:	5289           	addql #1,%a1
    1cee:	2d49 fa6c      	movel %a1,%fp@(-1428)
    1cf2:	7201           	moveq #1,%d1
    1cf4:	2d41 fab0      	movel %d1,%fp@(-1360)
    1cf8:	082e 0006 fa86 	btst #6,%fp@(-1402)
    1cfe:	6700 08a2      	beqw 25a2 <do_cmdline+0x25a2>
    1d02:	4aae fab0      	tstl %fp@(-1360)
    1d06:	6700 0888      	beqw 2590 <do_cmdline+0x2590>
    1d0a:	206e fa80      	moveal %fp@(-1408),%a0
    1d0e:	b0fc 0248      	cmpaw #584,%a0
    1d12:	6726           	beqs 1d3a <do_cmdline+0x1d3a>
    1d14:	b0fc 01f6      	cmpaw #502,%a0
    1d18:	6720           	beqs 1d3a <do_cmdline+0x1d3a>
    1d1a:	b0fc 00b9      	cmpaw #185,%a0
    1d1e:	671a           	beqs 1d3a <do_cmdline+0x1d3a>
    1d20:	b0fc 0218      	cmpaw #536,%a0
    1d24:	6714           	beqs 1d3a <do_cmdline+0x1d3a>
    1d26:	4aae fab0      	tstl %fp@(-1360)
    1d2a:	660e           	bnes 1d3a <do_cmdline+0x1d3a>
    1d2c:	2f04           	movel %d4,%sp@-
    1d2e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1d34:	588f           	addql #4,%sp
    1d36:	4a80           	tstl %d0
    1d38:	6748           	beqs 1d82 <do_cmdline+0x1d82>
    1d3a:	2d6e fa6c f9f0 	movel %fp@(-1428),%fp@(-1552)
    1d40:	206e f9f0      	moveal %fp@(-1552),%a0
    1d44:	1010           	moveb %a0@,%d0
    1d46:	673a           	beqs 1d82 <do_cmdline+0x1d82>
    1d48:	260d           	movel %a5,%d3
    1d4a:	2207           	movel %d7,%d1
    1d4c:	2e2e f998      	movel %fp@(-1640),%d7
    1d50:	2a6e f9f0      	moveal %fp@(-1552),%a5
    1d54:	528d           	addql #1,%a5
    1d56:	0c00 005c      	cmpib #92,%d0
    1d5a:	6700 0988      	beqw 26e4 <do_cmdline+0x26e4>
    1d5e:	0c00 000a      	cmpib #10,%d0
    1d62:	6600 09e4      	bnew 2748 <do_cmdline+0x2748>
    1d66:	082e 0003 fa84 	btst #3,%fp@(-1404)
    1d6c:	6700 0ee4      	beqw 2c52 <do_cmdline+0x2c52>
    1d70:	1015           	moveb %a5@,%d0
    1d72:	2d4d f9f0      	movel %a5,%fp@(-1552)
    1d76:	4a00           	tstb %d0
    1d78:	66d6           	bnes 1d50 <do_cmdline+0x1d50>
    1d7a:	2a43           	moveal %d3,%a5
    1d7c:	2d47 f998      	movel %d7,%fp@(-1640)
    1d80:	2e01           	movel %d1,%d7
    1d82:	42ae f9f0      	clrl %fp@(-1552)
    1d86:	082e 0005 fa87 	btst #5,%fp@(-1401)
    1d8c:	6708           	beqs 1d96 <do_cmdline+0x1d96>
    1d8e:	202e fa90      	movel %fp@(-1392),%d0
    1d92:	6700 1114      	beqw 2ea8 <do_cmdline+0x2ea8>
    1d96:	242e fa84      	movel %fp@(-1404),%d2
    1d9a:	0802 0009      	btst #9,%d2
    1d9e:	6700 0a18      	beqw 27b8 <do_cmdline+0x27b8>
    1da2:	206e fa6c      	moveal %fp@(-1428),%a0
    1da6:	1010           	moveb %a0@,%d0
    1da8:	6700 1134      	beqw 2ede <do_cmdline+0x2ede>
    1dac:	2202           	movel %d2,%d1
    1dae:	0281 0000 0400 	andil #1024,%d1
    1db4:	226e fa80      	moveal %fp@(-1408),%a1
    1db8:	b2fc 0000      	cmpaw #0,%a1
    1dbc:	6d00 139c      	bltw 315a <do_cmdline+0x315a>
    1dc0:	0280 0000 00ff 	andil #255,%d0
    1dc6:	4a81           	tstl %d1
    1dc8:	6700 09c4      	beqw 278e <do_cmdline+0x278e>
    1dcc:	347c ffd0      	moveaw #-48,%a2
    1dd0:	d5c0           	addal %d0,%a2
    1dd2:	7209           	moveq #9,%d1
    1dd4:	b28a           	cmpl %a2,%d1
    1dd6:	6500 09b6      	bcsw 278e <do_cmdline+0x278e>
    1dda:	7600           	moveq #0,%d3
    1ddc:	4a42           	tstw %d2
    1dde:	6a00 174c      	bplw 352c <do_cmdline+0x352c>
    1de2:	4868 0001      	pea %a0@(1)
    1de6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1dec:	2040           	moveal %d0,%a0
    1dee:	1010           	moveb %a0@,%d0
    1df0:	1200           	moveb %d0,%d1
    1df2:	0201 ffdf      	andib #-33,%d1
    1df6:	588f           	addql #4,%sp
    1df8:	6700 1732      	beqw 352c <do_cmdline+0x352c>
    1dfc:	0c00 0009      	cmpib #9,%d0
    1e00:	6700 172a      	beqw 352c <do_cmdline+0x352c>
    1e04:	082e 0005 fa85 	btst #5,%fp@(-1403)
    1e0a:	6600 0f08      	bnew 2d14 <do_cmdline+0x2d14>
    1e0e:	4aae f9dc      	tstl %fp@(-1572)
    1e12:	662c           	bnes 1e40 <do_cmdline+0x1e40>
    1e14:	202e fa84      	movel %fp@(-1404),%d0
    1e18:	0800 0002      	btst #2,%d0
    1e1c:	6600 0b8e      	bnew 29ac <do_cmdline+0x29ac>
    1e20:	206e fa6c      	moveal %fp@(-1428),%a0
    1e24:	1210           	moveb %a0@,%d1
    1e26:	6700 131a      	beqw 3142 <do_cmdline+0x3142>
    1e2a:	0c01 0022      	cmpib #34,%d1
    1e2e:	6710           	beqs 1e40 <do_cmdline+0x1e40>
    1e30:	0c01 007c      	cmpib #124,%d1
    1e34:	6600 12de      	bnew 3114 <do_cmdline+0x3114>
    1e38:	0800 0008      	btst #8,%d0
    1e3c:	6700 12d6      	beqw 3114 <do_cmdline+0x3114>
    1e40:	4aae fa88      	tstl %fp@(-1400)
    1e44:	6744           	beqs 1e8a <do_cmdline+0x1e8a>
    1e46:	206e fa80      	moveal %fp@(-1408),%a0
    1e4a:	b0fc 00e4      	cmpaw #228,%a0
    1e4e:	6e00 0be8      	bgtw 2a38 <do_cmdline+0x2a38>
    1e52:	b0fc 00e0      	cmpaw #224,%a0
    1e56:	6e32           	bgts 1e8a <do_cmdline+0x1e8a>
    1e58:	b0fc 0097      	cmpaw #151,%a0
    1e5c:	6e00 0b70      	bgtw 29ce <do_cmdline+0x29ce>
    1e60:	7278           	moveq #120,%d1
    1e62:	b288           	cmpl %a0,%d1
    1e64:	6d00 0bb6      	bltw 2a1c <do_cmdline+0x2a1c>
    1e68:	742d           	moveq #45,%d2
    1e6a:	b488           	cmpl %a0,%d2
    1e6c:	6d00 0b10      	bltw 297e <do_cmdline+0x297e>
    1e70:	7011           	moveq #17,%d0
    1e72:	b088           	cmpl %a0,%d0
    1e74:	6c00 0c54      	bgew 2aca <do_cmdline+0x2aca>
    1e78:	41e8 ffee      	lea %a0@(-18),%a0
    1e7c:	203c 0840 8401 	movel #138445825,%d0
    1e82:	2208           	movel %a0,%d1
    1e84:	0300           	btst %d1,%d0
    1e86:	6700 f5b4      	beqw 143c <do_cmdline+0x143c>
    1e8a:	082e 0003 fa87 	btst #3,%fp@(-1401)
    1e90:	6600 0b68      	bnew 29fa <do_cmdline+0x29fa>
    1e94:	242e fa84      	movel %fp@(-1404),%d2
    1e98:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1e9e:	6710           	beqs 1eb0 <do_cmdline+0x1eb0>
    1ea0:	2202           	movel %d2,%d1
    1ea2:	0281 2000 0000 	andil #536870912,%d1
    1ea8:	0802 001d      	btst #29,%d2
    1eac:	6700 0c58      	beqw 2b06 <do_cmdline+0x2b06>
    1eb0:	206e fa80      	moveal %fp@(-1408),%a0
    1eb4:	4a42           	tstw %d2
    1eb6:	6a00 00b6      	bplw 1f6e <do_cmdline+0x1f6e>
    1eba:	226e fa6c      	moveal %fp@(-1428),%a1
    1ebe:	4a11           	tstb %a1@
    1ec0:	6700 00ac      	beqw 1f6e <do_cmdline+0x1f6e>
    1ec4:	222e fa90      	movel %fp@(-1392),%d1
    1ec8:	6600 00a4      	bnew 1f6e <do_cmdline+0x1f6e>
    1ecc:	b0fc 0000      	cmpaw #0,%a0
    1ed0:	6d00 0a9e      	bltw 2970 <do_cmdline+0x2970>
    1ed4:	701a           	moveq #26,%d0
    1ed6:	b088           	cmpl %a0,%d0
    1ed8:	6700 0a7a      	beqw 2954 <do_cmdline+0x2954>
    1edc:	41e8 ffd5      	lea %a0@(-43),%a0
    1ee0:	7001           	moveq #1,%d0
    1ee2:	b088           	cmpl %a0,%d0
    1ee4:	6400 0a6e      	bccw 2954 <do_cmdline+0x2954>
    1ee8:	2f09           	movel %a1,%sp@-
    1eea:	2d41 f99c      	movel %d1,%fp@(-1636)
    1eee:	2d42 f9a0      	movel %d2,%fp@(-1632)
    1ef2:	2d49 f9a4      	movel %a1,%fp@(-1628)
    1ef6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1efc:	588f           	addql #4,%sp
    1efe:	226e f9a4      	moveal %fp@(-1628),%a1
    1f02:	45f1 0800      	lea %a1@(0,%d0:l),%a2
    1f06:	222e f99c      	movel %fp@(-1636),%d1
    1f0a:	242e f9a0      	movel %fp@(-1632),%d2
    1f0e:	204a           	moveal %a2,%a0
    1f10:	b5c9           	cmpal %a1,%a2
    1f12:	630e           	blss 1f22 <do_cmdline+0x1f22>
    1f14:	1022           	moveb %a2@-,%d0
    1f16:	0c00 0020      	cmpib #32,%d0
    1f1a:	67f2           	beqs 1f0e <do_cmdline+0x1f0e>
    1f1c:	0c00 0009      	cmpib #9,%d0
    1f20:	67ec           	beqs 1f0e <do_cmdline+0x1f0e>
    1f22:	42a7           	clrl %sp@-
    1f24:	42a7           	clrl %sp@-
    1f26:	4242           	clrw %d2
    1f28:	4842           	swap %d2
    1f2a:	7001           	moveq #1,%d0
    1f2c:	c082           	andl %d2,%d0
    1f2e:	2f00           	movel %d0,%sp@-
    1f30:	2f08           	movel %a0,%sp@-
    1f32:	2f2e fa6c      	movel %fp@(-1428),%sp@-
    1f36:	2d41 f99c      	movel %d1,%fp@(-1636)
    1f3a:	2d48 f9a4      	movel %a0,%fp@(-1628)
    1f3e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1f44:	2d40 fa98      	movel %d0,%fp@(-1384)
    1f48:	4fef 0014      	lea %sp@(20),%sp
    1f4c:	222e f99c      	movel %fp@(-1636),%d1
    1f50:	206e f9a4      	moveal %fp@(-1628),%a0
    1f54:	4a80           	tstl %d0
    1f56:	6d00 0abc      	bltw 2a14 <do_cmdline+0x2a14>
    1f5a:	7201           	moveq #1,%d1
    1f5c:	2d41 fa90      	movel %d1,%fp@(-1392)
    1f60:	2f08           	movel %a0,%sp@-
    1f62:	4e93           	jsr %a3@
    1f64:	2d40 fa6c      	movel %d0,%fp@(-1428)
    1f68:	588f           	addql #4,%sp
    1f6a:	206e fa80      	moveal %fp@(-1408),%a0
    1f6e:	b0fc 0207      	cmpaw #519,%a0
    1f72:	6700 09a6      	beqw 291a <do_cmdline+0x291a>
    1f76:	b0fc 0000      	cmpaw #0,%a0
    1f7a:	6d00 09f4      	bltw 2970 <do_cmdline+0x2970>
    1f7e:	2008           	movel %a0,%d0
    1f80:	d088           	addl %a0,%d0
    1f82:	d080           	addl %d0,%d0
    1f84:	d088           	addl %a0,%d0
    1f86:	d080           	addl %d0,%d0
    1f88:	d080           	addl %d0,%d0
    1f8a:	2040           	moveal %d0,%a0
    1f8c:	d1fc 0000 0000 	addal #0,%a0
    1f92:	2f04           	movel %d4,%sp@-
    1f94:	2050           	moveal %a0@,%a0
    1f96:	4e90           	jsr %a0@
    1f98:	202e fad4      	movel %fp@(-1324),%d0
    1f9c:	588f           	addql #4,%sp
    1f9e:	6704           	beqs 1fa4 <do_cmdline+0x1fa4>
    1fa0:	2d40 fa10      	movel %d0,%fp@(-1520)
    1fa4:	4aae f9f0      	tstl %fp@(-1552)
    1fa8:	6726           	beqs 1fd0 <do_cmdline+0x1fd0>
    1faa:	082e 0003 fa87 	btst #3,%fp@(-1401)
    1fb0:	661e           	bnes 1fd0 <do_cmdline+0x1fd0>
    1fb2:	202e fa70      	movel %fp@(-1424),%d0
    1fb6:	6718           	beqs 1fd0 <do_cmdline+0x1fd0>
    1fb8:	b0ae fa6c      	cmpl %fp@(-1428),%d0
    1fbc:	6512           	bcss 1fd0 <do_cmdline+0x1fd0>
    1fbe:	b0ae f9f0      	cmpl %fp@(-1552),%d0
    1fc2:	620c           	bhis 1fd0 <do_cmdline+0x1fd0>
    1fc4:	206e f9f0      	moveal %fp@(-1552),%a0
    1fc8:	4a10           	tstb %a0@
    1fca:	6604           	bnes 1fd0 <do_cmdline+0x1fd0>
    1fcc:	10bc 000a      	moveb #10,%a0@
    1fd0:	4aae fa88      	tstl %fp@(-1400)
    1fd4:	6616           	bnes 1fec <do_cmdline+0x1fec>
    1fd6:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    1fdc:	670e           	beqs 1fec <do_cmdline+0x1fec>
    1fde:	4aae fa10      	tstl %fp@(-1520)
    1fe2:	6700 0924      	beqw 2908 <do_cmdline+0x2908>
    1fe6:	42b9 0000 0000 	clrl 0 <do_cmdline>
    1fec:	2f04           	movel %d4,%sp@-
    1fee:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    1ff4:	588f           	addql #4,%sp
    1ff6:	4a80           	tstl %d0
    1ff8:	672a           	beqs 2024 <do_cmdline+0x2024>
    1ffa:	2239 0000 0000 	movel 0 <do_cmdline>,%d1
    2000:	6f22           	bles 2024 <do_cmdline+0x2024>
    2002:	0cae 0000 0097 	cmpil #151,%fp@(-1408)
    2008:	fa80 
    200a:	6718           	beqs 2024 <do_cmdline+0x2024>
    200c:	202e ffee      	movel %fp@(-18),%d0
    2010:	6b00 08e0      	bmiw 28f2 <do_cmdline+0x28f2>
    2014:	d080           	addl %d0,%d0
    2016:	41f6 0800      	lea %fp@(0,%d0:l),%a0
    201a:	0828 0001 fb71 	btst #1,%a0@(-1167)
    2020:	6600 08d0      	bnew 28f2 <do_cmdline+0x28f2>
    2024:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    202a:	6600 08aa      	bnew 28d6 <do_cmdline+0x28d6>
    202e:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    2034:	6600 0814      	bnew 284a <do_cmdline+0x284a>
    2038:	42b9 0000 0000 	clrl 0 <do_cmdline>
    203e:	42b9 0000 0000 	clrl 0 <do_cmdline>
    2044:	206e fa10      	moveal %fp@(-1520),%a0
    2048:	7200           	moveq #0,%d1
    204a:	6000 e424      	braw 470 <do_cmdline+0x470>
    204e:	4aae fa90      	tstl %fp@(-1392)
    2052:	6600 fb08      	bnew 1b5c <do_cmdline+0x1b5c>
    2056:	7201           	moveq #1,%d1
    2058:	2d41 fa98      	movel %d1,%fp@(-1384)
    205c:	6000 fafe      	braw 1b5c <do_cmdline+0x1b5c>
    2060:	202e 000c      	movel %fp@(12),%d0
    2064:	6000 e196      	braw 1fc <do_cmdline+0x1fc>
    2068:	206e f9dc      	moveal %fp@(-1572),%a0
    206c:	0c10 0024      	cmpib #36,%a0@
    2070:	6600 ec70      	bnew ce2 <do_cmdline+0xce2>
    2074:	2d48 fa74      	movel %a0,%fp@(-1420)
    2078:	6000 ec68      	braw ce2 <do_cmdline+0xce2>
    207c:	2f03           	movel %d3,%sp@-
    207e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2084:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    208a:	588f           	addql #4,%sp
    208c:	7201           	moveq #1,%d1
    208e:	2d41 f9c0      	movel %d1,%fp@(-1600)
    2092:	6000 e700      	braw 794 <do_cmdline+0x794>
    2096:	42ae fa9c      	clrl %fp@(-1380)
    209a:	6000 ed2c      	braw dc8 <do_cmdline+0xdc8>
    209e:	4879 0000 0000 	pea 0 <do_cmdline>
    20a4:	486e fb70      	pea %fp@(-1168)
    20a8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    20ae:	508f           	addql #8,%sp
    20b0:	2d7c 0000 0000 	movel #0,%fp@(-1556)
    20b6:	f9ec 
    20b8:	6000 e464      	braw 51e <do_cmdline+0x51e>
    20bc:	0cae 0000 0000 	cmpil #0,%fp@(-1604)
    20c2:	f9bc 
    20c4:	6700 e324      	beqw 3ea <do_cmdline+0x3ea>
    20c8:	202e f9bc      	movel %fp@(-1604),%d0
    20cc:	6000 e30c      	braw 3da <do_cmdline+0x3da>
    20d0:	282e fa10      	movel %fp@(-1520),%d4
    20d4:	2f2e fa08      	movel %fp@(-1528),%sp@-
    20d8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    20de:	588f           	addql #4,%sp
    20e0:	6000 e3f4      	braw 4d6 <do_cmdline+0x4d6>
    20e4:	203c 0000 0000 	movel #0,%d0
    20ea:	6000 e81c      	braw 908 <do_cmdline+0x908>
    20ee:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    20f4:	b0b9 0000 0000 	cmpl 0 <do_cmdline>,%d0
    20fa:	6c00 e922      	bgew a1e <do_cmdline+0xa1e>
    20fe:	2047           	moveal %d7,%a0
    2100:	6000 f936      	braw 1a38 <do_cmdline+0x1a38>
    2104:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    210a:	f998 
    210c:	6700 eece      	beqw fdc <do_cmdline+0xfdc>
    2110:	4aae f998      	tstl %fp@(-1640)
    2114:	6600 e626      	bnew 73c <do_cmdline+0x73c>
    2118:	6000 f54a      	braw 1664 <do_cmdline+0x1664>
    211c:	202e f998      	movel %fp@(-1640),%d0
    2120:	2f01           	movel %d1,%sp@-
    2122:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    2126:	0c80 0000 0000 	cmpil #0,%d0
    212c:	57c0           	seq %d0
    212e:	4880           	extw %d0
    2130:	48c0           	extl %d0
    2132:	4480           	negl %d0
    2134:	2f00           	movel %d0,%sp@-
    2136:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    213c:	246e f9b4      	moveal %fp@(-1612),%a2
    2140:	2480           	movel %d0,%a2@
    2142:	206e f9c4      	moveal %fp@(-1596),%a0
    2146:	20b9 0000 0000 	movel 0 <do_cmdline>,%a0@
    214c:	4fef 000c      	lea %sp@(12),%sp
    2150:	6000 e9d4      	braw b26 <do_cmdline+0xb26>
    2154:	42b9 0000 0000 	clrl 0 <do_cmdline>
    215a:	6000 e7d8      	braw 934 <do_cmdline+0x934>
    215e:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    2164:	f998 
    2166:	6700 f05e      	beqw 11c6 <do_cmdline+0x11c6>
    216a:	202e f998      	movel %fp@(-1640),%d0
    216e:	0c80 0000 0000 	cmpil #0,%d0
    2174:	6600 e55c      	bnew 6d2 <do_cmdline+0x6d2>
    2178:	6000 f04c      	braw 11c6 <do_cmdline+0x11c6>
    217c:	202e 000c      	movel %fp@(12),%d0
    2180:	6000 e77a      	braw 8fc <do_cmdline+0x8fc>
    2184:	2a6e f9cc      	moveal %fp@(-1588),%a5
    2188:	2d6e f998 000c 	movel %fp@(-1640),%fp@(12)
    218e:	7201           	moveq #1,%d1
    2190:	2d41 f9c0      	movel %d1,%fp@(-1600)
    2194:	6000 e68c      	braw 822 <do_cmdline+0x822>
    2198:	4aae fa88      	tstl %fp@(-1400)
    219c:	6600 051c      	bnew 26ba <do_cmdline+0x26ba>
    21a0:	226e fa74      	moveal %fp@(-1420),%a1
    21a4:	7000           	moveq #0,%d0
    21a6:	1011           	moveb %a1@,%d0
    21a8:	2440           	moveal %d0,%a2
    21aa:	45ea ffbf      	lea %a2@(-65),%a2
    21ae:	7219           	moveq #25,%d1
    21b0:	b28a           	cmpl %a2,%d1
    21b2:	646c           	bccs 2220 <do_cmdline+0x2220>
    21b4:	246e f9f0      	moveal %fp@(-1552),%a2
    21b8:	0c12 0021      	cmpib #33,%a2@
    21bc:	6600 0e46      	bnew 3004 <do_cmdline+0x3004>
    21c0:	2008           	movel %a0,%d0
    21c2:	0c29 0069 0001 	cmpib #105,%a1@(1)
    21c8:	6700 0bd8      	beqw 2da2 <do_cmdline+0x2da2>
    21cc:	0c80 0000 0258 	cmpil #600,%d0
    21d2:	6700 0e28      	beqw 2ffc <do_cmdline+0x2ffc>
    21d6:	4a80           	tstl %d0
    21d8:	6d00 0bd8      	bltw 2db2 <do_cmdline+0x2db2>
    21dc:	226e fa88      	moveal %fp@(-1400),%a1
    21e0:	7221           	moveq #33,%d1
    21e2:	2040           	moveal %d0,%a0
    21e4:	d1c0           	addal %d0,%a0
    21e6:	d1c8           	addal %a0,%a0
    21e8:	d1c0           	addal %d0,%a0
    21ea:	d1c8           	addal %a0,%a0
    21ec:	d1c8           	addal %a0,%a0
    21ee:	d1fc 0000 0000 	addal #0,%a0
    21f4:	2428 0008      	movel %a0@(8),%d2
    21f8:	2068 000c      	moveal %a0@(12),%a0
    21fc:	0c82 0000 0000 	cmpil #0,%d2
    2202:	6700 f4ea      	beqw 16ee <do_cmdline+0x16ee>
    2206:	0c82 0000 0000 	cmpil #0,%d2
    220c:	6700 f4e0      	beqw 16ee <do_cmdline+0x16ee>
    2210:	0c01 0021      	cmpib #33,%d1
    2214:	6600 05fa      	bnew 2810 <do_cmdline+0x2810>
    2218:	42ae f9dc      	clrl %fp@(-1572)
    221c:	6000 f8f4      	braw 1b12 <do_cmdline+0x1b12>
    2220:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2226:	4a80           	tstl %d0
    2228:	6700 052a      	beqw 2754 <do_cmdline+0x2754>
    222c:	222e fa74      	movel %fp@(-1420),%d1
    2230:	2241           	moveal %d1,%a1
    2232:	2409           	movel %a1,%d2
    2234:	1019           	moveb %a1@+,%d0
    2236:	1600           	moveb %d0,%d3
    2238:	0203 ffdf      	andib #-33,%d3
    223c:	0603 ffbf      	addib #-65,%d3
    2240:	0c03 0019      	cmpib #25,%d3
    2244:	63ec           	blss 2232 <do_cmdline+0x2232>
    2246:	0280 0000 00ff 	andil #255,%d0
    224c:	307c ffd0      	moveaw #-48,%a0
    2250:	d1c0           	addal %d0,%a0
    2252:	7609           	moveq #9,%d3
    2254:	b688           	cmpl %a0,%d3
    2256:	64da           	bccs 2232 <do_cmdline+0x2232>
    2258:	9481           	subl %d1,%d2
    225a:	2f02           	movel %d2,%sp@-
    225c:	2f01           	movel %d1,%sp@-
    225e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2264:	2600           	movel %d0,%d3
    2266:	42a7           	clrl %sp@-
    2268:	4878 0001      	pea 1 <do_cmdline+0x1>
    226c:	2f00           	movel %d0,%sp@-
    226e:	2f00           	movel %d0,%sp@-
    2270:	4878 001a      	pea 1a <do_cmdline+0x1a>
    2274:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    227a:	2f03           	movel %d3,%sp@-
    227c:	2d40 f9a4      	movel %d0,%fp@(-1628)
    2280:	4e94           	jsr %a4@
    2282:	4fef 0020      	lea %sp@(32),%sp
    2286:	202e f9a4      	movel %fp@(-1628),%d0
    228a:	6600 0f44      	bnew 31d0 <do_cmdline+0x31d0>
    228e:	2d6e fa74 f9f0 	movel %fp@(-1420),%fp@(-1552)
    2294:	6600 04be      	bnew 2754 <do_cmdline+0x2754>
    2298:	262e fa88      	movel %fp@(-1400),%d3
    229c:	6600 ebc4      	bnew e62 <do_cmdline+0xe62>
    22a0:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    22a6:	fa10 
    22a8:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    22ae:	6000 f542      	braw 17f2 <do_cmdline+0x17f2>
    22b2:	2f00           	movel %d0,%sp@-
    22b4:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    22ba:	2600           	movel %d0,%d3
    22bc:	588f           	addql #4,%sp
    22be:	6600 f930      	bnew 1bf0 <do_cmdline+0x1bf0>
    22c2:	202e fa80      	movel %fp@(-1408),%d0
    22c6:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    22cc:	2200           	movel %d0,%d1
    22ce:	0681 ffff ff45 	addil #-187,%d1
    22d4:	7401           	moveq #1,%d2
    22d6:	b481           	cmpl %d1,%d2
    22d8:	6400 02ee      	bccw 25c8 <do_cmdline+0x25c8>
    22dc:	0680 ffff fefc 	addil #-260,%d0
    22e2:	b480           	cmpl %d0,%d2
    22e4:	6400 02e2      	bccw 25c8 <do_cmdline+0x25c8>
    22e8:	2d68 1300 f9f4 	movel %a0@(4864),%fp@(-1548)
    22ee:	226e f9f4      	moveal %fp@(-1548),%a1
    22f2:	4a11           	tstb %a1@
    22f4:	6608           	bnes 22fe <do_cmdline+0x22fe>
    22f6:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1548)
    22fc:	f9f4 
    22fe:	2f2e f9f0      	movel %fp@(-1552),%sp@-
    2302:	4e93           	jsr %a3@
    2304:	2d40 f9fc      	movel %d0,%fp@(-1540)
    2308:	4879 0000 0000 	pea 0 <do_cmdline>
    230e:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    2312:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2318:	4fef 000c      	lea %sp@(12),%sp
    231c:	4a80           	tstl %d0
    231e:	6700 0f5a      	beqw 327a <do_cmdline+0x327a>
    2322:	7201           	moveq #1,%d1
    2324:	2d41 f9f0      	movel %d1,%fp@(-1552)
    2328:	4879 0000 0000 	pea 0 <do_cmdline>
    232e:	2040           	moveal %d0,%a0
    2330:	4868 0002      	pea %a0@(2)
    2334:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    233a:	508f           	addql #8,%sp
    233c:	4a80           	tstl %d0
    233e:	6700 02c4      	beqw 2604 <do_cmdline+0x2604>
    2342:	52ae f9f0      	addql #1,%fp@(-1552)
    2346:	60e0           	bras 2328 <do_cmdline+0x2328>
    2348:	7071           	moveq #113,%d0
    234a:	b0ae fa80      	cmpl %fp@(-1408),%d0
    234e:	6600 f8c2      	bnew 1c12 <do_cmdline+0x1c12>
    2352:	206e f9f0      	moveal %fp@(-1552),%a0
    2356:	263c 0000 0000 	movel #0,%d3
    235c:	2d48 f9f0      	movel %a0,%fp@(-1552)
    2360:	5288           	addql #1,%a0
    2362:	226e f9f0      	moveal %fp@(-1552),%a1
    2366:	7000           	moveq #0,%d0
    2368:	1011           	moveb %a1@,%d0
    236a:	2f00           	movel %d0,%sp@-
    236c:	4879 0000 0000 	pea 0 <do_cmdline>
    2372:	2d48 f9a4      	movel %a0,%fp@(-1628)
    2376:	2443           	moveal %d3,%a2
    2378:	4e92           	jsr %a2@
    237a:	508f           	addql #8,%sp
    237c:	206e f9a4      	moveal %fp@(-1628),%a0
    2380:	4a80           	tstl %d0
    2382:	6700 f88e      	beqw 1c12 <do_cmdline+0x1c12>
    2386:	1228 ffff      	moveb %a0@(-1),%d1
    238a:	202e faa0      	movel %fp@(-1376),%d0
    238e:	0c01 006c      	cmpib #108,%d1
    2392:	6700 0e18      	beqw 31ac <do_cmdline+0x31ac>
    2396:	0c01 0070      	cmpib #112,%d1
    239a:	6700 0e04      	beqw 31a0 <do_cmdline+0x31a0>
    239e:	7202           	moveq #2,%d1
    23a0:	8081           	orl %d1,%d0
    23a2:	2d40 faa0      	movel %d0,%fp@(-1376)
    23a6:	60b4           	bras 235c <do_cmdline+0x235c>
    23a8:	2f2e fa14      	movel %fp@(-1516),%sp@-
    23ac:	4e93           	jsr %a3@
    23ae:	2a40           	moveal %d0,%a5
    23b0:	2d40 fa6c      	movel %d0,%fp@(-1428)
    23b4:	588f           	addql #4,%sp
    23b6:	0c15 002b      	cmpib #43,%a5@
    23ba:	6700 f88a      	beqw 1c46 <do_cmdline+0x1c46>
    23be:	6000 f8f8      	braw 1cb8 <do_cmdline+0x1cb8>
    23c2:	4878 0005      	pea 5 <do_cmdline+0x5>
    23c6:	4879 0000 0000 	pea 0 <do_cmdline>
    23cc:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    23d0:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    23d6:	4fef 000c      	lea %sp@(12),%sp
    23da:	4a80           	tstl %d0
    23dc:	6700 f898      	beqw 1c76 <do_cmdline+0x1c76>
    23e0:	4878 0004      	pea 4 <do_cmdline+0x4>
    23e4:	4879 0000 0000 	pea 0 <do_cmdline>
    23ea:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    23ee:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    23f4:	4fef 000c      	lea %sp@(12),%sp
    23f8:	4a80           	tstl %d0
    23fa:	6700 0f42      	beqw 333e <do_cmdline+0x333e>
    23fe:	206e f9f4      	moveal %fp@(-1548),%a0
    2402:	0c10 0066      	cmpib #102,%a0@
    2406:	6600 00b0      	bnew 24b8 <do_cmdline+0x24b8>
    240a:	0c28 0066 0001 	cmpib #102,%a0@(1)
    2410:	6600 00a6      	bnew 24b8 <do_cmdline+0x24b8>
    2414:	588d           	addql #4,%a5
    2416:	2d4d fa14      	movel %a5,%fp@(-1516)
    241a:	0c15 003d      	cmpib #61,%a5@
    241e:	6600 f886      	bnew 1ca6 <do_cmdline+0x1ca6>
    2422:	528d           	addql #1,%a5
    2424:	240d           	movel %a5,%d2
    2426:	94ae fa74      	subl %fp@(-1420),%d2
    242a:	2d42 fac4      	movel %d2,%fp@(-1340)
    242e:	42a7           	clrl %sp@-
    2430:	2f0d           	movel %a5,%sp@-
    2432:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2438:	2a40           	moveal %d0,%a5
    243a:	2d40 fa14      	movel %d0,%fp@(-1516)
    243e:	2f00           	movel %d0,%sp@-
    2440:	4e93           	jsr %a3@
    2442:	2d40 fa6c      	movel %d0,%fp@(-1428)
    2446:	4215           	clrb %a5@
    2448:	202e fa74      	movel %fp@(-1420),%d0
    244c:	d0ae fac4      	addl %fp@(-1340),%d0
    2450:	2f00           	movel %d0,%sp@-
    2452:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2458:	4fef 0010      	lea %sp@(16),%sp
    245c:	4a80           	tstl %d0
    245e:	6700 f846      	beqw 1ca6 <do_cmdline+0x1ca6>
    2462:	206e fa74      	moveal %fp@(-1420),%a0
    2466:	202e fac4      	movel %fp@(-1340),%d0
    246a:	1030 0800      	moveb %a0@(0,%d0:l),%d0
    246e:	0280 0000 00ff 	andil #255,%d0
    2474:	2d40 fac4      	movel %d0,%fp@(-1340)
    2478:	2a6e fa6c      	moveal %fp@(-1428),%a5
    247c:	0c15 002b      	cmpib #43,%a5@
    2480:	6700 f7c4      	beqw 1c46 <do_cmdline+0x1c46>
    2484:	6000 f832      	braw 1cb8 <do_cmdline+0x1cb8>
    2488:	588d           	addql #4,%a5
    248a:	2d4d fa14      	movel %a5,%fp@(-1516)
    248e:	7002           	moveq #2,%d0
    2490:	2d40 fabc      	movel %d0,%fp@(-1348)
    2494:	42a7           	clrl %sp@-
    2496:	4878 0003      	pea 3 <do_cmdline+0x3>
    249a:	4879 0000 0000 	pea 0 <do_cmdline>
    24a0:	486e fa14      	pea %fp@(-1516)
    24a4:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    24aa:	4fef 0010      	lea %sp@(16),%sp
    24ae:	4a80           	tstl %d0
    24b0:	6700 f7f4      	beqw 1ca6 <do_cmdline+0x1ca6>
    24b4:	6000 fef2      	braw 23a8 <do_cmdline+0x23a8>
    24b8:	4878 000a      	pea a <do_cmdline+0xa>
    24bc:	4879 0000 0000 	pea 0 <do_cmdline>
    24c2:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    24c6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    24cc:	4fef 000c      	lea %sp@(12),%sp
    24d0:	4a80           	tstl %d0
    24d2:	6600 0e8a      	bnew 335e <do_cmdline+0x335e>
    24d6:	4bed 000c      	lea %a5@(12),%a5
    24da:	6000 ff3a      	braw 2416 <do_cmdline+0x2416>
    24de:	2f2e f9f0      	movel %fp@(-1552),%sp@-
    24e2:	4e93           	jsr %a3@
    24e4:	2240           	moveal %d0,%a1
    24e6:	2d40 fa6c      	movel %d0,%fp@(-1428)
    24ea:	588f           	addql #4,%sp
    24ec:	0cae 0000 00a8 	cmpil #168,%fp@(-1408)
    24f2:	fa80 
    24f4:	6600 f72e      	bnew 1c24 <do_cmdline+0x1c24>
    24f8:	307c 00a8      	moveaw #168,%a0
    24fc:	4a11           	tstb %a1@
    24fe:	6600 0e12      	bnew 3312 <do_cmdline+0x3312>
    2502:	b0fc 0182      	cmpaw #386,%a0
    2506:	6700 0bec      	beqw 30f4 <do_cmdline+0x30f4>
    250a:	2008           	movel %a0,%d0
    250c:	72fd           	moveq #-3,%d1
    250e:	c081           	andl %d1,%d0
    2510:	0c80 0000 024c 	cmpil #588,%d0
    2516:	6600 f7e0      	bnew 1cf8 <do_cmdline+0x1cf8>
    251a:	7401           	moveq #1,%d2
    251c:	2d42 fab4      	movel %d2,%fp@(-1356)
    2520:	206e fa6c      	moveal %fp@(-1428),%a0
    2524:	246e fa74      	moveal %fp@(-1420),%a2
    2528:	1610           	moveb %a0@,%d3
    252a:	b612           	cmpb %a2@,%d3
    252c:	6600 0bb6      	bnew 30e4 <do_cmdline+0x30e4>
    2530:	2008           	movel %a0,%d0
    2532:	5280           	addql #1,%d0
    2534:	2240           	moveal %d0,%a1
    2536:	2d40 fa6c      	movel %d0,%fp@(-1428)
    253a:	5280           	addql #1,%d0
    253c:	2200           	movel %d0,%d1
    253e:	9288           	subl %a0,%d1
    2540:	2d41 fab4      	movel %d1,%fp@(-1356)
    2544:	1411           	moveb %a1@,%d2
    2546:	b412           	cmpb %a2@,%d2
    2548:	67ea           	beqs 2534 <do_cmdline+0x2534>
    254a:	2f09           	movel %a1,%sp@-
    254c:	4e93           	jsr %a3@
    254e:	2d40 fa6c      	movel %d0,%fp@(-1428)
    2552:	588f           	addql #4,%sp
    2554:	6000 f7a2      	braw 1cf8 <do_cmdline+0x1cf8>
    2558:	202e f998      	movel %fp@(-1640),%d0
    255c:	2f01           	movel %d1,%sp@-
    255e:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    2562:	0c80 0000 0000 	cmpil #0,%d0
    2568:	57c0           	seq %d0
    256a:	4880           	extw %d0
    256c:	48c0           	extl %d0
    256e:	4480           	negl %d0
    2570:	2f00           	movel %d0,%sp@-
    2572:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2578:	226e f9b4      	moveal %fp@(-1612),%a1
    257c:	2280           	movel %d0,%a1@
    257e:	246e f9c4      	moveal %fp@(-1596),%a2
    2582:	24b9 0000 0000 	movel 0 <do_cmdline>,%a2@
    2588:	4fef 000c      	lea %sp@(12),%sp
    258c:	6000 f0cc      	braw 165a <do_cmdline+0x165a>
    2590:	206e fa6c      	moveal %fp@(-1428),%a0
    2594:	0c10 002b      	cmpib #43,%a0@
    2598:	6700 0e66      	beqw 3400 <do_cmdline+0x3400>
    259c:	7200           	moveq #0,%d1
    259e:	2d41 faa4      	movel %d1,%fp@(-1372)
    25a2:	082e 0000 fa86 	btst #0,%fp@(-1402)
    25a8:	6700 f760      	beqw 1d0a <do_cmdline+0x1d0a>
    25ac:	4aae fab0      	tstl %fp@(-1360)
    25b0:	6600 f758      	bnew 1d0a <do_cmdline+0x1d0a>
    25b4:	42a7           	clrl %sp@-
    25b6:	2f04           	movel %d4,%sp@-
    25b8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    25be:	508f           	addql #8,%sp
    25c0:	42ae f9f0      	clrl %fp@(-1552)
    25c4:	6000 f7c0      	braw 1d86 <do_cmdline+0x1d86>
    25c8:	2d68 12fc f9f4 	movel %a0@(4860),%fp@(-1548)
    25ce:	206e f9f4      	moveal %fp@(-1548),%a0
    25d2:	4a10           	tstb %a0@
    25d4:	6600 fd28      	bnew 22fe <do_cmdline+0x22fe>
    25d8:	2d79 0000 0000 	movel 0 <do_cmdline>,%fp@(-1548)
    25de:	f9f4 
    25e0:	6000 fd1c      	braw 22fe <do_cmdline+0x22fe>
    25e4:	4a40           	tstw %d0
    25e6:	6b00 f27c      	bmiw 1864 <do_cmdline+0x1864>
    25ea:	78f2           	moveq #-14,%d4
    25ec:	d88e           	addl %fp,%d4
    25ee:	263c 0000 0000 	movel #0,%d3
    25f4:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
    25fa:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    2600:	6000 e292      	braw 894 <do_cmdline+0x894>
    2604:	2f2e f9fc      	movel %fp@(-1540),%sp@-
    2608:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    260e:	2d48 f9a4      	movel %a0,%fp@(-1628)
    2612:	4e90           	jsr %a0@
    2614:	2d40 fa04      	movel %d0,%fp@(-1532)
    2618:	2eae f9f4      	movel %fp@(-1548),%sp@
    261c:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    2622:	4e90           	jsr %a0@
    2624:	2d40 fa00      	movel %d0,%fp@(-1536)
    2628:	2eae f9f0      	movel %fp@(-1552),%sp@
    262c:	226e fa04      	moveal %fp@(-1532),%a1
    2630:	4869 fffe      	pea %a1@(-2)
    2634:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    263a:	508f           	addql #8,%sp
    263c:	246e fa00      	moveal %fp@(-1536),%a2
    2640:	4872 0801      	pea %a2@(1,%d0:l)
    2644:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    264a:	2d40 f9f0      	movel %d0,%fp@(-1552)
    264e:	588f           	addql #4,%sp
    2650:	6700 edea      	beqw 143c <do_cmdline+0x143c>
    2654:	262e f9f0      	movel %fp@(-1552),%d3
    2658:	2d7c 0000 0000 	movel #0,%fp@(-1536)
    265e:	fa00 
    2660:	4879 0000 0000 	pea 0 <do_cmdline>
    2666:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    266a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2670:	508f           	addql #8,%sp
    2672:	2200           	movel %d0,%d1
    2674:	6700 0170      	beqw 27e6 <do_cmdline+0x27e6>
    2678:	2041           	moveal %d1,%a0
    267a:	91ee f9f4      	subal %fp@(-1548),%a0
    267e:	2f08           	movel %a0,%sp@-
    2680:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    2684:	2f03           	movel %d3,%sp@-
    2686:	2d41 f99c      	movel %d1,%fp@(-1636)
    268a:	2d48 f9a4      	movel %a0,%fp@(-1628)
    268e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2694:	206e f9a4      	moveal %fp@(-1628),%a0
    2698:	d688           	addl %a0,%d3
    269a:	2f2e f9fc      	movel %fp@(-1540),%sp@-
    269e:	2f03           	movel %d3,%sp@-
    26a0:	206e fa00      	moveal %fp@(-1536),%a0
    26a4:	4e90           	jsr %a0@
    26a6:	d6ae fa04      	addl %fp@(-1532),%d3
    26aa:	222e f99c      	movel %fp@(-1636),%d1
    26ae:	5481           	addql #2,%d1
    26b0:	2d41 f9f4      	movel %d1,%fp@(-1548)
    26b4:	4fef 0014      	lea %sp@(20),%sp
    26b8:	60a6           	bras 2660 <do_cmdline+0x2660>
    26ba:	226e f9f0      	moveal %fp@(-1552),%a1
    26be:	0c11 0021      	cmpib #33,%a1@
    26c2:	6600 e79e      	bnew e62 <do_cmdline+0xe62>
    26c6:	226e fa74      	moveal %fp@(-1420),%a1
    26ca:	2008           	movel %a0,%d0
    26cc:	0c29 0069 0001 	cmpib #105,%a1@(1)
    26d2:	6600 faf8      	bnew 21cc <do_cmdline+0x21cc>
    26d6:	6000 06ca      	braw 2da2 <do_cmdline+0x2da2>
    26da:	202e f9f0      	movel %fp@(-1552),%d0
    26de:	2d4d f9f0      	movel %a5,%fp@(-1552)
    26e2:	2a40           	moveal %d0,%a5
    26e4:	1015           	moveb %a5@,%d0
    26e6:	0c00 000a      	cmpib #10,%d0
    26ea:	6724           	beqs 2710 <do_cmdline+0x2710>
    26ec:	4a00           	tstb %d0
    26ee:	6700 f68a      	beqw 1d7a <do_cmdline+0x1d7a>
    26f2:	43ed 0001      	lea %a5@(1),%a1
    26f6:	2d49 f9f0      	movel %a1,%fp@(-1552)
    26fa:	0c00 005c      	cmpib #92,%d0
    26fe:	67da           	beqs 26da <do_cmdline+0x26da>
    2700:	246e f9f0      	moveal %fp@(-1552),%a2
    2704:	1012           	moveb %a2@,%d0
    2706:	4a00           	tstb %d0
    2708:	6600 f646      	bnew 1d50 <do_cmdline+0x1d50>
    270c:	6000 f66c      	braw 1d7a <do_cmdline+0x1d7a>
    2710:	2f0d           	movel %a5,%sp@-
    2712:	2d41 f99c      	movel %d1,%fp@(-1636)
    2716:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    271c:	588f           	addql #4,%sp
    271e:	2240           	moveal %d0,%a1
    2720:	4869 0001      	pea %a1@(1)
    2724:	2f0d           	movel %a5,%sp@-
    2726:	2f2e f9f0      	movel %fp@(-1552),%sp@-
    272a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2730:	1015           	moveb %a5@,%d0
    2732:	4fef 000c      	lea %sp@(12),%sp
    2736:	2d4d f9f0      	movel %a5,%fp@(-1552)
    273a:	222e f99c      	movel %fp@(-1636),%d1
    273e:	4a00           	tstb %d0
    2740:	6600 f60e      	bnew 1d50 <do_cmdline+0x1d50>
    2744:	6000 f634      	braw 1d7a <do_cmdline+0x1d7a>
    2748:	2d4d f9f0      	movel %a5,%fp@(-1552)
    274c:	246e f9f0      	moveal %fp@(-1552),%a2
    2750:	1012           	moveb %a2@,%d0
    2752:	60b2           	bras 2706 <do_cmdline+0x2706>
    2754:	226e f9f0      	moveal %fp@(-1552),%a1
    2758:	1211           	moveb %a1@,%d1
    275a:	0c01 0021      	cmpib #33,%d1
    275e:	6700 0a58      	beqw 31b8 <do_cmdline+0x31b8>
    2762:	202e fa80      	movel %fp@(-1408),%d0
    2766:	0c80 0000 0258 	cmpil #600,%d0
    276c:	6700 088e      	beqw 2ffc <do_cmdline+0x2ffc>
    2770:	226e fa88      	moveal %fp@(-1400),%a1
    2774:	4a80           	tstl %d0
    2776:	6c00 fa6a      	bgew 21e2 <do_cmdline+0x21e2>
    277a:	42ae fa8c      	clrl %fp@(-1396)
    277e:	b2fc 0000      	cmpaw #0,%a1
    2782:	6600 009c      	bnew 2820 <do_cmdline+0x2820>
    2786:	42ae f9dc      	clrl %fp@(-1572)
    278a:	6000 ef80      	braw 170c <do_cmdline+0x170c>
    278e:	b2fc 0171      	cmpaw #369,%a1
    2792:	6700 0de2      	beqw 3576 <do_cmdline+0x3576>
    2796:	b2fc 00d8      	cmpaw #216,%a1
    279a:	56c1           	sne %d1
    279c:	4881           	extw %d1
    279e:	48c1           	extl %d1
    27a0:	4481           	negl %d1
    27a2:	2f01           	movel %d1,%sp@-
    27a4:	2f00           	movel %d0,%sp@-
    27a6:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    27ac:	508f           	addql #8,%sp
    27ae:	4a80           	tstl %d0
    27b0:	6600 0dec      	bnew 359e <do_cmdline+0x359e>
    27b4:	242e fa84      	movel %fp@(-1404),%d2
    27b8:	7600           	moveq #0,%d3
    27ba:	0802 000a      	btst #10,%d2
    27be:	6700 f644      	beqw 1e04 <do_cmdline+0x1e04>
    27c2:	206e fa6c      	moveal %fp@(-1428),%a0
    27c6:	7200           	moveq #0,%d1
    27c8:	1210           	moveb %a0@,%d1
    27ca:	2241           	moveal %d1,%a1
    27cc:	43e9 ffd0      	lea %a1@(-48),%a1
    27d0:	7009           	moveq #9,%d0
    27d2:	b089           	cmpl %a1,%d0
    27d4:	6400 f606      	bccw 1ddc <do_cmdline+0x1ddc>
    27d8:	082e 0005 fa85 	btst #5,%fp@(-1403)
    27de:	6700 f62e      	beqw 1e0e <do_cmdline+0x1e0e>
    27e2:	6000 0530      	braw 2d14 <do_cmdline+0x2d14>
    27e6:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    27ea:	2f03           	movel %d3,%sp@-
    27ec:	226e fa00      	moveal %fp@(-1536),%a1
    27f0:	4e91           	jsr %a1@
    27f2:	508f           	addql #8,%sp
    27f4:	2f2e f9fc      	movel %fp@(-1540),%sp@-
    27f8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    27fe:	2f2e fa08      	movel %fp@(-1528),%sp@-
    2802:	4e94           	jsr %a4@
    2804:	2d6e f9f0 fa08 	movel %fp@(-1552),%fp@(-1528)
    280a:	508f           	addql #8,%sp
    280c:	6000 f3e2      	braw 1bf0 <do_cmdline+0x1bf0>
    2810:	42ae fa8c      	clrl %fp@(-1396)
    2814:	2d48 fa84      	movel %a0,%fp@(-1404)
    2818:	b2fc 0000      	cmpaw #0,%a1
    281c:	6700 ff68      	beqw 2786 <do_cmdline+0x2786>
    2820:	242e fa84      	movel %fp@(-1404),%d2
    2824:	2042           	moveal %d2,%a0
    2826:	0802 0001      	btst #1,%d2
    282a:	6700 04f6      	beqw 2d22 <do_cmdline+0x2d22>
    282e:	4aae fa88      	tstl %fp@(-1400)
    2832:	6700 04f6      	beqw 2d2a <do_cmdline+0x2d2a>
    2836:	42ae f9dc      	clrl %fp@(-1572)
    283a:	202e fa9c      	movel %fp@(-1380),%d0
    283e:	760a           	moveq #10,%d3
    2840:	b680           	cmpl %d0,%d3
    2842:	6600 f318      	bnew 1b5c <do_cmdline+0x1b5c>
    2846:	6000 f806      	braw 204e <do_cmdline+0x204e>
    284a:	2f0d           	movel %a5,%sp@-
    284c:	2f2e f9bc      	movel %fp@(-1604),%sp@-
    2850:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2856:	508f           	addql #8,%sp
    2858:	4a80           	tstl %d0
    285a:	665c           	bnes 28b8 <do_cmdline+0x28b8>
    285c:	204d           	moveal %a5,%a0
    285e:	0cae 0000 0000 	cmpil #0,%fp@(-1604)
    2864:	f9bc 
    2866:	6614           	bnes 287c <do_cmdline+0x287c>
    2868:	2d68 000c f9bc 	movel %a0@(12),%fp@(-1604)
    286e:	2068 0010      	moveal %a0@(16),%a0
    2872:	0cae 0000 0000 	cmpil #0,%fp@(-1604)
    2878:	f9bc 
    287a:	67ec           	beqs 2868 <do_cmdline+0x2868>
    287c:	0cae 0000 0000 	cmpil #0,%fp@(-1604)
    2882:	f9bc 
    2884:	6600 f7b2      	bnew 2038 <do_cmdline+0x2038>
    2888:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    288e:	4a80           	tstl %d0
    2890:	6700 f7a6      	beqw 2038 <do_cmdline+0x2038>
    2894:	42a7           	clrl %sp@-
    2896:	42a7           	clrl %sp@-
    2898:	4878 0001      	pea 1 <do_cmdline+0x1>
    289c:	2f04           	movel %d4,%sp@-
    289e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    28a4:	4fef 0010      	lea %sp@(16),%sp
    28a8:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28ae:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28b4:	6000 f78e      	braw 2044 <do_cmdline+0x2044>
    28b8:	4878 0001      	pea 1 <do_cmdline+0x1>
    28bc:	2f04           	movel %d4,%sp@-
    28be:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    28c4:	508f           	addql #8,%sp
    28c6:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28cc:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28d2:	6000 f770      	braw 2044 <do_cmdline+0x2044>
    28d6:	486e fb70      	pea %fp@(-1168)
    28da:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    28e0:	588f           	addql #4,%sp
    28e2:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28e8:	42b9 0000 0000 	clrl 0 <do_cmdline>
    28ee:	6000 f754      	braw 2044 <do_cmdline+0x2044>
    28f2:	e589           	lsll #2,%d1
    28f4:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    28fa:	2070 18fc      	moveal %a0@(fffffffffffffffc,%d1:l),%a0
    28fe:	7009           	moveq #9,%d0
    2900:	2140 010e      	movel %d0,%a0@(270)
    2904:	6000 f71e      	braw 2024 <do_cmdline+0x2024>
    2908:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    290e:	fa10 
    2910:	42b9 0000 0000 	clrl 0 <do_cmdline>
    2916:	6000 f6d4      	braw 1fec <do_cmdline+0x1fec>
    291a:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    2920:	6f00 f65c      	blew 1f7e <do_cmdline+0x1f7e>
    2924:	91b9 0000 0000 	subl %d0,0 <do_cmdline>
    292a:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    2930:	6b10           	bmis 2942 <do_cmdline+0x2942>
    2932:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    2938:	42b9 0000 0000 	clrl 0 <do_cmdline>
    293e:	6000 f63e      	braw 1f7e <do_cmdline+0x1f7e>
    2942:	7000           	moveq #0,%d0
    2944:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    294a:	42b9 0000 0000 	clrl 0 <do_cmdline>
    2950:	6000 f62c      	braw 1f7e <do_cmdline+0x1f7e>
    2954:	2f09           	movel %a1,%sp@-
    2956:	2d41 f99c      	movel %d1,%fp@(-1636)
    295a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2960:	2040           	moveal %d0,%a0
    2962:	588f           	addql #4,%sp
    2964:	242e fa84      	movel %fp@(-1404),%d2
    2968:	222e f99c      	movel %fp@(-1636),%d1
    296c:	6000 f5b4      	braw 1f22 <do_cmdline+0x1f22>
    2970:	2f04           	movel %d4,%sp@-
    2972:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2978:	588f           	addql #4,%sp
    297a:	6000 f628      	braw 1fa4 <do_cmdline+0x1fa4>
    297e:	7475           	moveq #117,%d2
    2980:	b488           	cmpl %a0,%d2
    2982:	6d00 eab8      	bltw 143c <do_cmdline+0x143c>
    2986:	705f           	moveq #95,%d0
    2988:	b088           	cmpl %a0,%d0
    298a:	6c00 015e      	bgew 2aea <do_cmdline+0x2aea>
    298e:	41e8 ffa0      	lea %a0@(-96),%a0
    2992:	203c 0020 0031 	movel #2097201,%d0
    2998:	2408           	movel %a0,%d2
    299a:	0500           	btst %d2,%d0
    299c:	6700 ea9e      	beqw 143c <do_cmdline+0x143c>
    29a0:	082e 0003 fa87 	btst #3,%fp@(-1401)
    29a6:	6700 f4ec      	beqw 1e94 <do_cmdline+0x1e94>
    29aa:	604e           	bras 29fa <do_cmdline+0x29fa>
    29ac:	4a00           	tstb %d0
    29ae:	6a00 f490      	bplw 1e40 <do_cmdline+0x1e40>
    29b2:	206e fa6c      	moveal %fp@(-1428),%a0
    29b6:	4a10           	tstb %a0@
    29b8:	6600 f486      	bnew 1e40 <do_cmdline+0x1e40>
    29bc:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    29c2:	fa10 
    29c4:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    29ca:	6000 ee26      	braw 17f2 <do_cmdline+0x17f2>
    29ce:	b0fc 00b8      	cmpaw #184,%a0
    29d2:	6e00 0150      	bgtw 2b24 <do_cmdline+0x2b24>
    29d6:	b0fc 009c      	cmpaw #156,%a0
    29da:	6f00 ea60      	blew 143c <do_cmdline+0x143c>
    29de:	41e8 ff63      	lea %a0@(-157),%a0
    29e2:	203c 0c03 40b7 	movel #201539767,%d0
    29e8:	2408           	movel %a0,%d2
    29ea:	0500           	btst %d2,%d0
    29ec:	6700 ea4e      	beqw 143c <do_cmdline+0x143c>
    29f0:	082e 0003 fa87 	btst #3,%fp@(-1401)
    29f6:	6700 f49c      	beqw 1e94 <do_cmdline+0x1e94>
    29fa:	486e fa10      	pea %fp@(-1520)
    29fe:	486e fa08      	pea %fp@(-1528)
    2a02:	2f04           	movel %d4,%sp@-
    2a04:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2a0a:	2200           	movel %d0,%d1
    2a0c:	4fef 000c      	lea %sp@(12),%sp
    2a10:	6600 f482      	bnew 1e94 <do_cmdline+0x1e94>
    2a14:	206e fa10      	moveal %fp@(-1520),%a0
    2a18:	6000 da56      	braw 470 <do_cmdline+0x470>
    2a1c:	41e8 ff87      	lea %a0@(-121),%a0
    2a20:	203c 5ab3 1801 	movel #1521686529,%d0
    2a26:	2208           	movel %a0,%d1
    2a28:	0300           	btst %d1,%d0
    2a2a:	6600 f45e      	bnew 1e8a <do_cmdline+0x1e8a>
    2a2e:	206e fa10      	moveal %fp@(-1520),%a0
    2a32:	7200           	moveq #0,%d1
    2a34:	6000 da3a      	braw 470 <do_cmdline+0x470>
    2a38:	b0fc 01bb      	cmpaw #443,%a0
    2a3c:	6e00 0140      	bgtw 2b7e <do_cmdline+0x2b7e>
    2a40:	b0fc 01b2      	cmpaw #434,%a0
    2a44:	6e00 011c      	bgtw 2b62 <do_cmdline+0x2b62>
    2a48:	b0fc 0177      	cmpaw #375,%a0
    2a4c:	6e00 0166      	bgtw 2bb4 <do_cmdline+0x2bb4>
    2a50:	b0fc 015a      	cmpaw #346,%a0
    2a54:	6e58           	bgts 2aae <do_cmdline+0x2aae>
    2a56:	b0fc 0145      	cmpaw #325,%a0
    2a5a:	6e00 e9e0      	bgtw 143c <do_cmdline+0x143c>
    2a5e:	b0fc 0129      	cmpaw #297,%a0
    2a62:	6f20           	bles 2a84 <do_cmdline+0x2a84>
    2a64:	41e8 fed6      	lea %a0@(-298),%a0
    2a68:	203c 0880 0401 	movel #142607361,%d0
    2a6e:	2408           	movel %a0,%d2
    2a70:	0500           	btst %d2,%d0
    2a72:	6700 e9c8      	beqw 143c <do_cmdline+0x143c>
    2a76:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2a7c:	6700 f416      	beqw 1e94 <do_cmdline+0x1e94>
    2a80:	6000 ff78      	braw 29fa <do_cmdline+0x29fa>
    2a84:	b0fc 0115      	cmpaw #277,%a0
    2a88:	6e00 0152      	bgtw 2bdc <do_cmdline+0x2bdc>
    2a8c:	b0fc 0112      	cmpaw #274,%a0
    2a90:	6e00 f3f8      	bgtw 1e8a <do_cmdline+0x1e8a>
    2a94:	41e8 ff06      	lea %a0@(-250),%a0
    2a98:	7401           	moveq #1,%d2
    2a9a:	b488           	cmpl %a0,%d2
    2a9c:	6500 e99e      	bcsw 143c <do_cmdline+0x143c>
    2aa0:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2aa6:	6700 f3ec      	beqw 1e94 <do_cmdline+0x1e94>
    2aaa:	6000 ff4e      	braw 29fa <do_cmdline+0x29fa>
    2aae:	41e8 fea5      	lea %a0@(-347),%a0
    2ab2:	203c 1200 1001 	movel #301993985,%d0
    2ab8:	2208           	movel %a0,%d1
    2aba:	0300           	btst %d1,%d0
    2abc:	6600 f3cc      	bnew 1e8a <do_cmdline+0x1e8a>
    2ac0:	206e fa10      	moveal %fp@(-1520),%a0
    2ac4:	7200           	moveq #0,%d1
    2ac6:	6000 d9a8      	braw 470 <do_cmdline+0x470>
    2aca:	b0fc 0000      	cmpaw #0,%a0
    2ace:	6700 f3ba      	beqw 1e8a <do_cmdline+0x1e8a>
    2ad2:	5788           	subql #3,%a0
    2ad4:	7201           	moveq #1,%d1
    2ad6:	b288           	cmpl %a0,%d1
    2ad8:	6500 e962      	bcsw 143c <do_cmdline+0x143c>
    2adc:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2ae2:	6700 f3b0      	beqw 1e94 <do_cmdline+0x1e94>
    2ae6:	6000 ff12      	braw 29fa <do_cmdline+0x29fa>
    2aea:	7238           	moveq #56,%d1
    2aec:	b288           	cmpl %a0,%d1
    2aee:	6d5c           	blts 2b4c <do_cmdline+0x2b4c>
    2af0:	7436           	moveq #54,%d2
    2af2:	b488           	cmpl %a0,%d2
    2af4:	6c00 e946      	bgew 143c <do_cmdline+0x143c>
    2af8:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2afe:	6700 f394      	beqw 1e94 <do_cmdline+0x1e94>
    2b02:	6000 fef6      	braw 29fa <do_cmdline+0x29fa>
    2b06:	4879 0000 0000 	pea 0 <do_cmdline>
    2b0c:	2d41 f99c      	movel %d1,%fp@(-1636)
    2b10:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2b16:	206e fa10      	moveal %fp@(-1520),%a0
    2b1a:	588f           	addql #4,%sp
    2b1c:	222e f99c      	movel %fp@(-1636),%d1
    2b20:	6000 d94e      	braw 470 <do_cmdline+0x470>
    2b24:	41e8 ff41      	lea %a0@(-191),%a0
    2b28:	721b           	moveq #27,%d1
    2b2a:	b288           	cmpl %a0,%d1
    2b2c:	6500 e90e      	bcsw 143c <do_cmdline+0x143c>
    2b30:	203c 0d00 e681 	movel #218162817,%d0
    2b36:	2208           	movel %a0,%d1
    2b38:	0300           	btst %d1,%d0
    2b3a:	6700 e900      	beqw 143c <do_cmdline+0x143c>
    2b3e:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2b44:	6700 f34e      	beqw 1e94 <do_cmdline+0x1e94>
    2b48:	6000 feb0      	braw 29fa <do_cmdline+0x29fa>
    2b4c:	7051           	moveq #81,%d0
    2b4e:	b088           	cmpl %a0,%d0
    2b50:	6600 e8ea      	bnew 143c <do_cmdline+0x143c>
    2b54:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2b5a:	6700 f338      	beqw 1e94 <do_cmdline+0x1e94>
    2b5e:	6000 fe9a      	braw 29fa <do_cmdline+0x29fa>
    2b62:	41e8 fe4d      	lea %a0@(-435),%a0
    2b66:	203c 0000 0109 	movel #265,%d0
    2b6c:	2208           	movel %a0,%d1
    2b6e:	0300           	btst %d1,%d0
    2b70:	6600 f318      	bnew 1e8a <do_cmdline+0x1e8a>
    2b74:	206e fa10      	moveal %fp@(-1520),%a0
    2b78:	7200           	moveq #0,%d1
    2b7a:	6000 d8f4      	braw 470 <do_cmdline+0x470>
    2b7e:	b0fc 0213      	cmpaw #531,%a0
    2b82:	6e00 008a      	bgtw 2c0e <do_cmdline+0x2c0e>
    2b86:	b0fc 01f7      	cmpaw #503,%a0
    2b8a:	6e66           	bgts 2bf2 <do_cmdline+0x2bf2>
    2b8c:	41e8 fe27      	lea %a0@(-473),%a0
    2b90:	7219           	moveq #25,%d1
    2b92:	b288           	cmpl %a0,%d1
    2b94:	6500 e8a6      	bcsw 143c <do_cmdline+0x143c>
    2b98:	203c 0200 0101 	movel #33554689,%d0
    2b9e:	2408           	movel %a0,%d2
    2ba0:	0500           	btst %d2,%d0
    2ba2:	6700 e898      	beqw 143c <do_cmdline+0x143c>
    2ba6:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2bac:	6700 f2e6      	beqw 1e94 <do_cmdline+0x1e94>
    2bb0:	6000 fe48      	braw 29fa <do_cmdline+0x29fa>
    2bb4:	41e8 fe87      	lea %a0@(-377),%a0
    2bb8:	701e           	moveq #30,%d0
    2bba:	b088           	cmpl %a0,%d0
    2bbc:	6500 e87e      	bcsw 143c <do_cmdline+0x143c>
    2bc0:	203c 4290 0001 	movel #1116733441,%d0
    2bc6:	2408           	movel %a0,%d2
    2bc8:	0500           	btst %d2,%d0
    2bca:	6700 e870      	beqw 143c <do_cmdline+0x143c>
    2bce:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2bd4:	6700 f2be      	beqw 1e94 <do_cmdline+0x1e94>
    2bd8:	6000 fe20      	braw 29fa <do_cmdline+0x29fa>
    2bdc:	b0fc 011d      	cmpaw #285,%a0
    2be0:	6600 e85a      	bnew 143c <do_cmdline+0x143c>
    2be4:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2bea:	6700 f2a8      	beqw 1e94 <do_cmdline+0x1e94>
    2bee:	6000 fe0a      	braw 29fa <do_cmdline+0x29fa>
    2bf2:	41e8 fe08      	lea %a0@(-504),%a0
    2bf6:	203c 0c00 9001 	movel #201363457,%d0
    2bfc:	2208           	movel %a0,%d1
    2bfe:	0300           	btst %d1,%d0
    2c00:	6600 f288      	bnew 1e8a <do_cmdline+0x1e8a>
    2c04:	206e fa10      	moveal %fp@(-1520),%a0
    2c08:	7200           	moveq #0,%d1
    2c0a:	6000 d864      	braw 470 <do_cmdline+0x470>
    2c0e:	b0fc 0232      	cmpaw #562,%a0
    2c12:	6e00 01f8      	bgtw 2e0c <do_cmdline+0x2e0c>
    2c16:	b0fc 0218      	cmpaw #536,%a0
    2c1a:	6f00 e820      	blew 143c <do_cmdline+0x143c>
    2c1e:	41e8 fde7      	lea %a0@(-537),%a0
    2c22:	203c 0280 000d 	movel #41943053,%d0
    2c28:	2408           	movel %a0,%d2
    2c2a:	0500           	btst %d2,%d0
    2c2c:	6700 e80e      	beqw 143c <do_cmdline+0x143c>
    2c30:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2c36:	6700 f25c      	beqw 1e94 <do_cmdline+0x1e94>
    2c3a:	6000 fdbe      	braw 29fa <do_cmdline+0x29fa>
    2c3e:	0cae 0000 0000 	cmpil #0,%fp@(12)
    2c44:	000c 
    2c46:	6700 02b8      	beqw 2f00 <do_cmdline+0x2f00>
    2c4a:	202e 000c      	movel %fp@(12),%d0
    2c4e:	6000 ec66      	braw 18b6 <do_cmdline+0x18b6>
    2c52:	200d           	movel %a5,%d0
    2c54:	2a43           	moveal %d3,%a5
    2c56:	2d47 f998      	movel %d7,%fp@(-1640)
    2c5a:	2e01           	movel %d1,%d7
    2c5c:	2d40 fa70      	movel %d0,%fp@(-1424)
    2c60:	206e f9f0      	moveal %fp@(-1552),%a0
    2c64:	4210           	clrb %a0@
    2c66:	6000 f11e      	braw 1d86 <do_cmdline+0x1d86>
    2c6a:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    2c70:	fa10 
    2c72:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    2c78:	7600           	moveq #0,%d3
    2c7a:	6000 eb76      	braw 17f2 <do_cmdline+0x17f2>
    2c7e:	206e fa28      	moveal %fp@(-1496),%a0
    2c82:	2004           	movel %d4,%d0
    2c84:	e788           	lsll #3,%d0
    2c86:	2230 0804      	movel %a0@(4,%d0:l),%d1
    2c8a:	5381           	subql #1,%d1
    2c8c:	0cae 0000 0000 	cmpil #0,%fp@(-1640)
    2c92:	f998 
    2c94:	6648           	bnes 2cde <do_cmdline+0x2cde>
    2c96:	2047           	moveal %d7,%a0
    2c98:	2028 000c      	movel %a0@(12),%d0
    2c9c:	2068 0010      	moveal %a0@(16),%a0
    2ca0:	0c80 0000 0000 	cmpil #0,%d0
    2ca6:	67f0           	beqs 2c98 <do_cmdline+0x2c98>
    2ca8:	2f01           	movel %d1,%sp@-
    2caa:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    2cae:	0c80 0000 0000 	cmpil #0,%d0
    2cb4:	57c0           	seq %d0
    2cb6:	4880           	extw %d0
    2cb8:	48c0           	extl %d0
    2cba:	4480           	negl %d0
    2cbc:	2f00           	movel %d0,%sp@-
    2cbe:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2cc4:	226e f9b4      	moveal %fp@(-1612),%a1
    2cc8:	2280           	movel %d0,%a1@
    2cca:	246e f9c4      	moveal %fp@(-1596),%a2
    2cce:	24b9 0000 0000 	movel 0 <do_cmdline>,%a2@
    2cd4:	4fef 000c      	lea %sp@(12),%sp
    2cd8:	2c04           	movel %d4,%d6
    2cda:	6000 d97e      	braw 65a <do_cmdline+0x65a>
    2cde:	202e f998      	movel %fp@(-1640),%d0
    2ce2:	2f01           	movel %d1,%sp@-
    2ce4:	2f2e f9d0      	movel %fp@(-1584),%sp@-
    2ce8:	0c80 0000 0000 	cmpil #0,%d0
    2cee:	57c0           	seq %d0
    2cf0:	4880           	extw %d0
    2cf2:	48c0           	extl %d0
    2cf4:	4480           	negl %d0
    2cf6:	2f00           	movel %d0,%sp@-
    2cf8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2cfe:	226e f9b4      	moveal %fp@(-1612),%a1
    2d02:	2280           	movel %d0,%a1@
    2d04:	246e f9c4      	moveal %fp@(-1596),%a2
    2d08:	24b9 0000 0000 	movel 0 <do_cmdline>,%a2@
    2d0e:	4fef 000c      	lea %sp@(12),%sp
    2d12:	60c4           	bras 2cd8 <do_cmdline+0x2cd8>
    2d14:	2f04           	movel %d4,%sp@-
    2d16:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2d1c:	588f           	addql #4,%sp
    2d1e:	6000 f0ee      	braw 1e0e <do_cmdline+0x1e0e>
    2d22:	4aae fa88      	tstl %fp@(-1400)
    2d26:	6600 00a8      	bnew 2dd0 <do_cmdline+0x2dd0>
    2d2a:	2608           	movel %a0,%d3
    2d2c:	0803 0000      	btst #0,%d3
    2d30:	6700 009e      	beqw 2dd0 <do_cmdline+0x2dd0>
    2d34:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    2d3a:	664e           	bnes 2d8a <do_cmdline+0x2d8a>
    2d3c:	206e fa94      	moveal %fp@(-1388),%a0
    2d40:	b1ee fa98      	cmpal %fp@(-1384),%a0
    2d44:	6f44           	bles 2d8a <do_cmdline+0x2d8a>
    2d46:	2639 0000 0000 	movel 0 <do_cmdline>,%d3
    2d4c:	662e           	bnes 2d7c <do_cmdline+0x2d7c>
    2d4e:	222e f9f8      	movel %fp@(-1544),%d1
    2d52:	82b9 0000 0000 	orl 0 <do_cmdline>,%d1
    2d58:	6600 0194      	bnew 2eee <do_cmdline+0x2eee>
    2d5c:	42a7           	clrl %sp@-
    2d5e:	4879 0000 0000 	pea 0 <do_cmdline>
    2d64:	2d41 f99c      	movel %d1,%fp@(-1636)
    2d68:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2d6e:	508f           	addql #8,%sp
    2d70:	222e f99c      	movel %fp@(-1636),%d1
    2d74:	7479           	moveq #121,%d2
    2d76:	b480           	cmpl %d0,%d2
    2d78:	6600 fc9a      	bnew 2a14 <do_cmdline+0x2a14>
    2d7c:	202e fa94      	movel %fp@(-1388),%d0
    2d80:	2d6e fa98 fa94 	movel %fp@(-1384),%fp@(-1388)
    2d86:	2d40 fa98      	movel %d0,%fp@(-1384)
    2d8a:	2f04           	movel %d4,%sp@-
    2d8c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2d92:	2040           	moveal %d0,%a0
    2d94:	2d40 fa10      	movel %d0,%fp@(-1520)
    2d98:	588f           	addql #4,%sp
    2d9a:	6734           	beqs 2dd0 <do_cmdline+0x2dd0>
    2d9c:	7600           	moveq #0,%d3
    2d9e:	6000 ea52      	braw 17f2 <do_cmdline+0x17f2>
    2da2:	0c11 004e      	cmpib #78,%a1@
    2da6:	6600 f424      	bnew 21cc <do_cmdline+0x21cc>
    2daa:	b0fc 0000      	cmpaw #0,%a0
    2dae:	6c00 057a      	bgew 332a <do_cmdline+0x332a>
    2db2:	52ae f9f0      	addql #1,%fp@(-1552)
    2db6:	7401           	moveq #1,%d2
    2db8:	2d42 fa8c      	movel %d2,%fp@(-1396)
    2dbc:	2d6e fa88 f9dc 	movel %fp@(-1400),%fp@(-1572)
    2dc2:	6700 e948      	beqw 170c <do_cmdline+0x170c>
    2dc6:	082e 0001 fa87 	btst #1,%fp@(-1401)
    2dcc:	6700 ea14      	beqw 17e2 <do_cmdline+0x17e2>
    2dd0:	42ae f9dc      	clrl %fp@(-1572)
    2dd4:	242e fa84      	movel %fp@(-1404),%d2
    2dd8:	202e fa9c      	movel %fp@(-1380),%d0
    2ddc:	760a           	moveq #10,%d3
    2dde:	b680           	cmpl %d0,%d3
    2de0:	6600 ed7a      	bnew 1b5c <do_cmdline+0x1b5c>
    2de4:	6000 f268      	braw 204e <do_cmdline+0x204e>
    2de8:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2dee:	2040           	moveal %d0,%a0
    2df0:	2d40 fa10      	movel %d0,%fp@(-1520)
    2df4:	7200           	moveq #0,%d1
    2df6:	6000 d678      	braw 470 <do_cmdline+0x470>
    2dfa:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    2e00:	fa10 
    2e02:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    2e08:	6000 e9e8      	braw 17f2 <do_cmdline+0x17f2>
    2e0c:	b0fc 024a      	cmpaw #586,%a0
    2e10:	6700 f078      	beqw 1e8a <do_cmdline+0x1e8a>
    2e14:	b0fc 0252      	cmpaw #594,%a0
    2e18:	6600 e622      	bnew 143c <do_cmdline+0x143c>
    2e1c:	082e 0003 fa87 	btst #3,%fp@(-1401)
    2e22:	6700 f070      	beqw 1e94 <do_cmdline+0x1e94>
    2e26:	6000 fbd2      	braw 29fa <do_cmdline+0x29fa>
    2e2a:	4879 0000 0000 	pea 0 <do_cmdline>
    2e30:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2e36:	588f           	addql #4,%sp
    2e38:	78f2           	moveq #-14,%d4
    2e3a:	d88e           	addl %fp,%d4
    2e3c:	263c 0000 0000 	movel #0,%d3
    2e42:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
    2e48:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    2e4e:	6000 da44      	braw 894 <do_cmdline+0x894>
    2e52:	4879 0000 0000 	pea 0 <do_cmdline>
    2e58:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2e5e:	588f           	addql #4,%sp
    2e60:	78f2           	moveq #-14,%d4
    2e62:	d88e           	addl %fp,%d4
    2e64:	263c 0000 0000 	movel #0,%d3
    2e6a:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
    2e70:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    2e76:	6000 da1c      	braw 894 <do_cmdline+0x894>
    2e7a:	4879 0000 0000 	pea 0 <do_cmdline>
    2e80:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2e86:	588f           	addql #4,%sp
    2e88:	78f2           	moveq #-14,%d4
    2e8a:	d88e           	addl %fp,%d4
    2e8c:	263c 0000 0000 	movel #0,%d3
    2e92:	47f9 0000 0000 	lea 0 <do_cmdline>,%a3
    2e98:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    2e9e:	6000 d9f4      	braw 894 <do_cmdline+0x894>
    2ea2:	2c04           	movel %d4,%d6
    2ea4:	6000 d7c0      	braw 666 <do_cmdline+0x666>
    2ea8:	7201           	moveq #1,%d1
    2eaa:	2d41 fa94      	movel %d1,%fp@(-1388)
    2eae:	740b           	moveq #11,%d2
    2eb0:	b4ae fa9c      	cmpl %fp@(-1380),%d2
    2eb4:	6500 eee0      	bcsw 1d96 <do_cmdline+0x1d96>
    2eb8:	222e fa9c      	movel %fp@(-1380),%d1
    2ebc:	d281           	addl %d1,%d1
    2ebe:	323b 1806      	movew %pc@(2ec6 <do_cmdline+0x2ec6>,%d1:l),%d1
    2ec2:	4efb 1002      	jmp %pc@(2ec6 <do_cmdline+0x2ec6>,%d1:w)
    2ec6:	00a6 0092 0078 	oril #9568376,%fp@-
    2ecc:	00e2           	.short 0x00e2
    2ece:	00c6           	.short 0x00c6
    2ed0:	0122           	btst %d0,%a2@-
    2ed2:	006e 0056 00b4 	oriw #86,%fp@(180)
    2ed8:	00b4 00a6 00b4 	oril #10879156,%a4@(0,%d7:w:8)
    2ede:	7600 
    2ee0:	082e 0005 fa85 	btst #5,%fp@(-1403)
    2ee6:	6700 ef26      	beqw 1e0e <do_cmdline+0x1e0e>
    2eea:	6000 fe28      	braw 2d14 <do_cmdline+0x2d14>
    2eee:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    2ef4:	fa10 
    2ef6:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    2efc:	6000 e8f4      	braw 17f2 <do_cmdline+0x17f2>
    2f00:	2f07           	movel %d7,%sp@-
    2f02:	2f2e 000c      	movel %fp@(12),%sp@-
    2f06:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2f0c:	508f           	addql #8,%sp
    2f0e:	4a80           	tstl %d0
    2f10:	6700 e9be      	beqw 18d0 <do_cmdline+0x18d0>
    2f14:	202e 000c      	movel %fp@(12),%d0
    2f18:	6000 e99c      	braw 18b6 <do_cmdline+0x18b6>
    2f1c:	2f04           	movel %d4,%sp@-
    2f1e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2f24:	588f           	addql #4,%sp
    2f26:	4a80           	tstl %d0
    2f28:	6602           	bnes 2f2c <do_cmdline+0x2f2c>
    2f2a:	7001           	moveq #1,%d0
    2f2c:	2d40 fa98      	movel %d0,%fp@(-1384)
    2f30:	6000 ee64      	braw 1d96 <do_cmdline+0x1d96>
    2f34:	7601           	moveq #1,%d3
    2f36:	2d43 fa98      	movel %d3,%fp@(-1384)
    2f3a:	6000 ee5a      	braw 1d96 <do_cmdline+0x1d96>
    2f3e:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2f44:	2068 0318      	moveal %a0@(792),%a0
    2f48:	2010           	movel %a0@,%d0
    2f4a:	66e0           	bnes 2f2c <do_cmdline+0x2f2c>
    2f4c:	42ae fa98      	clrl %fp@(-1384)
    2f50:	42ae fa94      	clrl %fp@(-1388)
    2f54:	6000 ee40      	braw 1d96 <do_cmdline+0x1d96>
    2f58:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2f5e:	b0fc 0000      	cmpaw #0,%a0
    2f62:	67c8           	beqs 2f2c <do_cmdline+0x2f2c>
    2f64:	5280           	addql #1,%d0
    2f66:	2068 000c      	moveal %a0@(12),%a0
    2f6a:	60f2           	bras 2f5e <do_cmdline+0x2f5e>
    2f6c:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2f72:	2d50 fa98      	movel %a0@,%fp@(-1384)
    2f76:	6000 ee1e      	braw 1d96 <do_cmdline+0x1d96>
    2f7a:	4879 0000 0000 	pea 0 <do_cmdline>
    2f80:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    2f86:	588f           	addql #4,%sp
    2f88:	6000 ee0c      	braw 1d96 <do_cmdline+0x1d96>
    2f8c:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2f92:	2d68 006e fa94 	movel %a0@(110),%fp@(-1388)
    2f98:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2f9e:	2d68 006e fa98 	movel %a0@(110),%fp@(-1384)
    2fa4:	6000 edf0      	braw 1d96 <do_cmdline+0x1d96>
    2fa8:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2fae:	2248           	moveal %a0,%a1
    2fb0:	2068 0044      	moveal %a0@(68),%a0
    2fb4:	b0fc 0000      	cmpaw #0,%a0
    2fb8:	6706           	beqs 2fc0 <do_cmdline+0x2fc0>
    2fba:	4aa9 0004      	tstl %a1@(4)
    2fbe:	67ee           	beqs 2fae <do_cmdline+0x2fae>
    2fc0:	2d69 006e fa94 	movel %a1@(110),%fp@(-1388)
    2fc6:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2fcc:	2248           	moveal %a0,%a1
    2fce:	2068 0048      	moveal %a0@(72),%a0
    2fd2:	b0fc 0000      	cmpaw #0,%a0
    2fd6:	6706           	beqs 2fde <do_cmdline+0x2fde>
    2fd8:	4aa9 0004      	tstl %a1@(4)
    2fdc:	67ee           	beqs 2fcc <do_cmdline+0x2fcc>
    2fde:	2d69 006e fa98 	movel %a1@(110),%fp@(-1384)
    2fe4:	6000 edb0      	braw 1d96 <do_cmdline+0x1d96>
    2fe8:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    2fee:	b0fc 0000      	cmpaw #0,%a0
    2ff2:	6700 ff38      	beqw 2f2c <do_cmdline+0x2f2c>
    2ff6:	5280           	addql #1,%d0
    2ff8:	2050           	moveal %a0@,%a0
    2ffa:	60f2           	bras 2fee <do_cmdline+0x2fee>
    2ffc:	4aae fa88      	tstl %fp@(-1400)
    3000:	6600 de60      	bnew e62 <do_cmdline+0xe62>
    3004:	2039 0000 0000 	movel 0 <do_cmdline>,%d0
    300a:	0680 07ff ffff 	addil #134217727,%d0
    3010:	eb88           	lsll #5,%d0
    3012:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    3018:	d1c0           	addal %d0,%a0
    301a:	2f28 0004      	movel %a0@(4),%sp@-
    301e:	2f10           	movel %a0@,%sp@-
    3020:	4878 0258      	pea 258 <do_cmdline+0x258>
    3024:	2f2e fa74      	movel %fp@(-1420),%sp@-
    3028:	4879 0000 0000 	pea 0 <do_cmdline>
    302e:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    3034:	2f28 000c      	movel %a0@(12),%sp@-
    3038:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    303e:	4879 0000 0000 	pea 0 <do_cmdline>
    3044:	2f39 0000 0000 	movel 0 <do_cmdline>,%sp@-
    304a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3050:	4fef 0020      	lea %sp@(32),%sp
    3054:	4aae f9f8      	tstl %fp@(-1544)
    3058:	6600 01b2      	bnew 320c <do_cmdline+0x320c>
    305c:	4aae f9dc      	tstl %fp@(-1572)
    3060:	6700 0198      	beqw 31fa <do_cmdline+0x31fa>
    3064:	2f2e f9dc      	movel %fp@(-1572),%sp@-
    3068:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    306e:	588f           	addql #4,%sp
    3070:	7201           	moveq #1,%d1
    3072:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    3078:	2d48 fa10      	movel %a0,%fp@(-1520)
    307c:	7001           	moveq #1,%d0
    307e:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    3084:	7600           	moveq #0,%d3
    3086:	6000 d3e8      	braw 470 <do_cmdline+0x470>
    308a:	2f07           	movel %d7,%sp@-
    308c:	4879 0000 0000 	pea 0 <do_cmdline>
    3092:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3098:	508f           	addql #8,%sp
    309a:	4a80           	tstl %d0
    309c:	6700 e832      	beqw 18d0 <do_cmdline+0x18d0>
    30a0:	2047           	moveal %d7,%a0
    30a2:	2d6e 000c f9a8 	movel %fp@(12),%fp@(-1624)
    30a8:	6000 e7f6      	braw 18a0 <do_cmdline+0x18a0>
    30ac:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    30b2:	fa10 
    30b4:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    30ba:	6000 e736      	braw 17f2 <do_cmdline+0x17f2>
    30be:	45e9 0001      	lea %a1@(1),%a2
    30c2:	2d4a fa6c      	movel %a2,%fp@(-1428)
    30c6:	0c29 003e 0001 	cmpib #62,%a1@(1)
    30cc:	6700 0192      	beqw 3260 <do_cmdline+0x3260>
    30d0:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    30d6:	fa10 
    30d8:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    30de:	7600           	moveq #0,%d3
    30e0:	6000 e710      	braw 17f2 <do_cmdline+0x17f2>
    30e4:	2248           	moveal %a0,%a1
    30e6:	2f09           	movel %a1,%sp@-
    30e8:	4e93           	jsr %a3@
    30ea:	2d40 fa6c      	movel %d0,%fp@(-1428)
    30ee:	588f           	addql #4,%sp
    30f0:	6000 ec06      	braw 1cf8 <do_cmdline+0x1cf8>
    30f4:	4aae fa8c      	tstl %fp@(-1396)
    30f8:	6700 013e      	beqw 3238 <do_cmdline+0x3238>
    30fc:	7401           	moveq #1,%d2
    30fe:	2d42 fab0      	movel %d2,%fp@(-1360)
    3102:	42ae fa8c      	clrl %fp@(-1396)
    3106:	082e 0006 fa86 	btst #6,%fp@(-1402)
    310c:	6600 ec18      	bnew 1d26 <do_cmdline+0x1d26>
    3110:	6000 f490      	braw 25a2 <do_cmdline+0x25a2>
    3114:	2f08           	movel %a0,%sp@-
    3116:	4879 0000 0000 	pea 0 <do_cmdline>
    311c:	4878 01e0      	pea 1e0 <do_cmdline+0x1e0>
    3120:	4879 0000 0000 	pea 0 <do_cmdline>
    3126:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    312c:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    3132:	fa10 
    3134:	4fef 0010      	lea %sp@(16),%sp
    3138:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    313e:	6000 e6b2      	braw 17f2 <do_cmdline+0x17f2>
    3142:	4a00           	tstb %d0
    3144:	6a00 ecfa      	bplw 1e40 <do_cmdline+0x1e40>
    3148:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    314e:	fa10 
    3150:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    3156:	6000 e69a      	braw 17f2 <do_cmdline+0x17f2>
    315a:	0c00 003d      	cmpib #61,%d0
    315e:	6700 fd7e      	beqw 2ede <do_cmdline+0x2ede>
    3162:	0280 0000 00ff 	andil #255,%d0
    3168:	4a81           	tstl %d1
    316a:	6700 f636      	beqw 27a2 <do_cmdline+0x27a2>
    316e:	327c ffd0      	moveaw #-48,%a1
    3172:	d3c0           	addal %d0,%a1
    3174:	7200           	moveq #0,%d1
    3176:	7609           	moveq #9,%d3
    3178:	b689           	cmpl %a1,%d3
    317a:	6500 f626      	bcsw 27a2 <do_cmdline+0x27a2>
    317e:	7600           	moveq #0,%d3
    3180:	6000 ec5a      	braw 1ddc <do_cmdline+0x1ddc>
    3184:	2a43           	moveal %d3,%a5
    3186:	2d6e f9f0 f998 	movel %fp@(-1552),%fp@(-1640)
    318c:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    3192:	fa10 
    3194:	7600           	moveq #0,%d3
    3196:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    319c:	6000 e654      	braw 17f2 <do_cmdline+0x17f2>
    31a0:	7404           	moveq #4,%d2
    31a2:	8082           	orl %d2,%d0
    31a4:	2d40 faa0      	movel %d0,%fp@(-1376)
    31a8:	6000 f1b2      	braw 235c <do_cmdline+0x235c>
    31ac:	7201           	moveq #1,%d1
    31ae:	8081           	orl %d1,%d0
    31b0:	2d40 faa0      	movel %d0,%fp@(-1376)
    31b4:	6000 f1a6      	braw 235c <do_cmdline+0x235c>
    31b8:	226e fa74      	moveal %fp@(-1420),%a1
    31bc:	206e fa80      	moveal %fp@(-1408),%a0
    31c0:	2008           	movel %a0,%d0
    31c2:	0c29 0069 0001 	cmpib #105,%a1@(1)
    31c8:	6600 f002      	bnew 21cc <do_cmdline+0x21cc>
    31cc:	6000 fbd4      	braw 2da2 <do_cmdline+0x2da2>
    31d0:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    31d6:	4a80           	tstl %d0
    31d8:	6600 f0b4      	bnew 228e <do_cmdline+0x228e>
    31dc:	42a7           	clrl %sp@-
    31de:	42a7           	clrl %sp@-
    31e0:	42a7           	clrl %sp@-
    31e2:	2f04           	movel %d4,%sp@-
    31e4:	206e fa00      	moveal %fp@(-1536),%a0
    31e8:	4e90           	jsr %a0@
    31ea:	2d40 f9f0      	movel %d0,%fp@(-1552)
    31ee:	4fef 0010      	lea %sp@(16),%sp
    31f2:	6700 f0a4      	beqw 2298 <do_cmdline+0x2298>
    31f6:	6000 f55c      	braw 2754 <do_cmdline+0x2754>
    31fa:	2f2e fa08      	movel %fp@(-1528),%sp@-
    31fe:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3204:	588f           	addql #4,%sp
    3206:	7201           	moveq #1,%d1
    3208:	6000 fe68      	braw 3072 <do_cmdline+0x3072>
    320c:	7200           	moveq #0,%d1
    320e:	2079 0000 0000 	moveal 0 <do_cmdline>,%a0
    3214:	2d48 fa10      	movel %a0,%fp@(-1520)
    3218:	7001           	moveq #1,%d0
    321a:	23c0 0000 0000 	movel %d0,0 <do_cmdline>
    3220:	7600           	moveq #0,%d3
    3222:	6000 d24c      	braw 470 <do_cmdline+0x470>
    3226:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    322c:	fa10 
    322e:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    3234:	6000 e5bc      	braw 17f2 <do_cmdline+0x17f2>
    3238:	202e fa6c      	movel %fp@(-1428),%d0
    323c:	2040           	moveal %d0,%a0
    323e:	0c10 0021      	cmpib #33,%a0@
    3242:	6600 eab4      	bnew 1cf8 <do_cmdline+0x1cf8>
    3246:	5280           	addql #1,%d0
    3248:	2d40 fa6c      	movel %d0,%fp@(-1428)
    324c:	7001           	moveq #1,%d0
    324e:	2d40 fab0      	movel %d0,%fp@(-1360)
    3252:	082e 0006 fa86 	btst #6,%fp@(-1402)
    3258:	6600 eacc      	bnew 1d26 <do_cmdline+0x1d26>
    325c:	6000 f344      	braw 25a2 <do_cmdline+0x25a2>
    3260:	4869 0002      	pea %a1@(2)
    3264:	4e93           	jsr %a3@
    3266:	2d40 fa6c      	movel %d0,%fp@(-1428)
    326a:	7001           	moveq #1,%d0
    326c:	2d40 faac      	movel %d0,%fp@(-1364)
    3270:	588f           	addql #4,%sp
    3272:	206e fa80      	moveal %fp@(-1408),%a0
    3276:	6000 f28a      	braw 2502 <do_cmdline+0x2502>
    327a:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    327e:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    3284:	2d48 f9a4      	movel %a0,%fp@(-1628)
    3288:	4e90           	jsr %a0@
    328a:	2d40 fa04      	movel %d0,%fp@(-1532)
    328e:	2eae f9fc      	movel %fp@(-1540),%sp@
    3292:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    3298:	4e90           	jsr %a0@
    329a:	588f           	addql #4,%sp
    329c:	246e fa04      	moveal %fp@(-1532),%a2
    32a0:	4872 0802      	pea %a2@(2,%d0:l)
    32a4:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    32aa:	2d40 f9f0      	movel %d0,%fp@(-1552)
    32ae:	588f           	addql #4,%sp
    32b0:	6700 e18a      	beqw 143c <do_cmdline+0x143c>
    32b4:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    32b8:	2f2e f9f0      	movel %fp@(-1552),%sp@-
    32bc:	2d7c 0000 0000 	movel #0,%fp@(-1536)
    32c2:	fa00 
    32c4:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    32ca:	4e90           	jsr %a0@
    32cc:	206e f9f0      	moveal %fp@(-1552),%a0
    32d0:	d1ee fa04      	addal %fp@(-1532),%a0
    32d4:	10bc 0020      	moveb #32,%a0@
    32d8:	4228 0001      	clrb %a0@(1)
    32dc:	2f2e f9fc      	movel %fp@(-1540),%sp@-
    32e0:	226e f9f0      	moveal %fp@(-1552),%a1
    32e4:	246e fa04      	moveal %fp@(-1532),%a2
    32e8:	4871 a801      	pea %a1@(1,%a2:l)
    32ec:	206e fa00      	moveal %fp@(-1536),%a0
    32f0:	4e90           	jsr %a0@
    32f2:	4fef 0010      	lea %sp@(16),%sp
    32f6:	2f2e f9fc      	movel %fp@(-1540),%sp@-
    32fa:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3300:	2f2e fa08      	movel %fp@(-1528),%sp@-
    3304:	4e94           	jsr %a4@
    3306:	2d6e f9f0 fa08 	movel %fp@(-1552),%fp@(-1528)
    330c:	508f           	addql #8,%sp
    330e:	6000 e8e0      	braw 1bf0 <do_cmdline+0x1bf0>
    3312:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3318:	4a80           	tstl %d0
    331a:	6700 e908      	beqw 1c24 <do_cmdline+0x1c24>
    331e:	206e fa10      	moveal %fp@(-1520),%a0
    3322:	7200           	moveq #0,%d1
    3324:	7600           	moveq #0,%d3
    3326:	6000 d148      	braw 470 <do_cmdline+0x470>
    332a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3330:	2040           	moveal %d0,%a0
    3332:	2d40 fa10      	movel %d0,%fp@(-1520)
    3336:	7200           	moveq #0,%d1
    3338:	7600           	moveq #0,%d3
    333a:	6000 d134      	braw 470 <do_cmdline+0x470>
    333e:	7001           	moveq #1,%d0
    3340:	2d40 fac0      	movel %d0,%fp@(-1344)
    3344:	486d 0006      	pea %a5@(6)
    3348:	4e93           	jsr %a3@
    334a:	2a40           	moveal %d0,%a5
    334c:	2d40 fa6c      	movel %d0,%fp@(-1428)
    3350:	588f           	addql #4,%sp
    3352:	0c15 002b      	cmpib #43,%a5@
    3356:	6700 e8ee      	beqw 1c46 <do_cmdline+0x1c46>
    335a:	6000 e95c      	braw 1cb8 <do_cmdline+0x1cb8>
    335e:	4878 0003      	pea 3 <do_cmdline+0x3>
    3362:	4879 0000 0000 	pea 0 <do_cmdline>
    3368:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    336c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3372:	4fef 000c      	lea %sp@(12),%sp
    3376:	4a80           	tstl %d0
    3378:	6600 00d4      	bnew 344e <do_cmdline+0x344e>
    337c:	4878 0008      	pea 8 <do_cmdline+0x8>
    3380:	4879 0000 0000 	pea 0 <do_cmdline>
    3386:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    338a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3390:	4fef 000c      	lea %sp@(12),%sp
    3394:	4a80           	tstl %d0
    3396:	6600 00b0      	bnew 3448 <do_cmdline+0x3448>
    339a:	4bed 000a      	lea %a5@(10),%a5
    339e:	2d4d fa14      	movel %a5,%fp@(-1516)
    33a2:	0c15 003d      	cmpib #61,%a5@
    33a6:	6600 e8fe      	bnew 1ca6 <do_cmdline+0x1ca6>
    33aa:	528d           	addql #1,%a5
    33ac:	220d           	movel %a5,%d1
    33ae:	92ae fa74      	subl %fp@(-1420),%d1
    33b2:	2d41 fac8      	movel %d1,%fp@(-1336)
    33b6:	42a7           	clrl %sp@-
    33b8:	2f0d           	movel %a5,%sp@-
    33ba:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    33c0:	2a40           	moveal %d0,%a5
    33c2:	2d40 fa14      	movel %d0,%fp@(-1516)
    33c6:	2f00           	movel %d0,%sp@-
    33c8:	4e93           	jsr %a3@
    33ca:	2d40 fa6c      	movel %d0,%fp@(-1428)
    33ce:	4215           	clrb %a5@
    33d0:	206e fa74      	moveal %fp@(-1420),%a0
    33d4:	d1ee fac8      	addal %fp@(-1336),%a0
    33d8:	1010           	moveb %a0@,%d0
    33da:	4fef 000c      	lea %sp@(12),%sp
    33de:	6700 e8ce      	beqw 1cae <do_cmdline+0x1cae>
    33e2:	1200           	moveb %d0,%d1
    33e4:	0601 ffbf      	addib #-65,%d1
    33e8:	0c01 0019      	cmpib #25,%d1
    33ec:	6204           	bhis 33f2 <do_cmdline+0x33f2>
    33ee:	0600 0020      	addib #32,%d0
    33f2:	10c0           	moveb %d0,%a0@+
    33f4:	1010           	moveb %a0@,%d0
    33f6:	66ea           	bnes 33e2 <do_cmdline+0x33e2>
    33f8:	2a6e fa6c      	moveal %fp@(-1428),%a5
    33fc:	6000 e8b4      	braw 1cb2 <do_cmdline+0x1cb2>
    3400:	2608           	movel %a0,%d3
    3402:	5283           	addql #1,%d3
    3404:	7000           	moveq #0,%d0
    3406:	1028 0001      	moveb %a0@(1),%d0
    340a:	2f00           	movel %d0,%sp@-
    340c:	2d48 f9a4      	movel %a0,%fp@(-1628)
    3410:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3416:	588f           	addql #4,%sp
    3418:	206e f9a4      	moveal %fp@(-1628),%a0
    341c:	223c 0000 0000 	movel #0,%d1
    3422:	4a80           	tstl %d0
    3424:	6608           	bnes 342e <do_cmdline+0x342e>
    3426:	4a28 0001      	tstb %a0@(1)
    342a:	6600 009a      	bnew 34c6 <do_cmdline+0x34c6>
    342e:	2f03           	movel %d3,%sp@-
    3430:	2d41 f99c      	movel %d1,%fp@(-1636)
    3434:	4e93           	jsr %a3@
    3436:	2d40 fa6c      	movel %d0,%fp@(-1428)
    343a:	588f           	addql #4,%sp
    343c:	222e f99c      	movel %fp@(-1636),%d1
    3440:	2d41 faa4      	movel %d1,%fp@(-1372)
    3444:	6000 f15c      	braw 25a2 <do_cmdline+0x25a2>
    3448:	5a8d           	addql #5,%a5
    344a:	6000 ff52      	braw 339e <do_cmdline+0x339e>
    344e:	4878 0003      	pea 3 <do_cmdline+0x3>
    3452:	4879 0000 0000 	pea 0 <do_cmdline>
    3458:	2f2e f9f4      	movel %fp@(-1548),%sp@-
    345c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3462:	4fef 000c      	lea %sp@(12),%sp
    3466:	4a80           	tstl %d0
    3468:	6600 e83c      	bnew 1ca6 <do_cmdline+0x1ca6>
    346c:	43ed 0005      	lea %a5@(5),%a1
    3470:	2d49 fa14      	movel %a1,%fp@(-1516)
    3474:	0c2d 003d 0005 	cmpib #61,%a5@(5)
    347a:	6600 e82a      	bnew 1ca6 <do_cmdline+0x1ca6>
    347e:	200d           	movel %a5,%d0
    3480:	5c80           	addql #6,%d0
    3482:	2200           	movel %d0,%d1
    3484:	92ae fa74      	subl %fp@(-1420),%d1
    3488:	2d41 f9f4      	movel %d1,%fp@(-1548)
    348c:	42a7           	clrl %sp@-
    348e:	2f00           	movel %d0,%sp@-
    3490:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3496:	2a40           	moveal %d0,%a5
    3498:	2f00           	movel %d0,%sp@-
    349a:	4e93           	jsr %a3@
    349c:	2d40 fa6c      	movel %d0,%fp@(-1428)
    34a0:	4215           	clrb %a5@
    34a2:	2f04           	movel %d4,%sp@-
    34a4:	242e f9f4      	movel %fp@(-1548),%d2
    34a8:	d4ae fa74      	addl %fp@(-1420),%d2
    34ac:	2f02           	movel %d2,%sp@-
    34ae:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    34b4:	4fef 0014      	lea %sp@(20),%sp
    34b8:	4a80           	tstl %d0
    34ba:	6700 e7ea      	beqw 1ca6 <do_cmdline+0x1ca6>
    34be:	2a6e fa6c      	moveal %fp@(-1428),%a5
    34c2:	6000 e7ee      	braw 1cb2 <do_cmdline+0x1cb2>
    34c6:	4878 0001      	pea 1 <do_cmdline+0x1>
    34ca:	2f03           	movel %d3,%sp@-
    34cc:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    34d2:	2040           	moveal %d0,%a0
    34d4:	508f           	addql #8,%sp
    34d6:	4a10           	tstb %a0@
    34d8:	671c           	beqs 34f6 <do_cmdline+0x34f6>
    34da:	4218           	clrb %a0@+
    34dc:	2203           	movel %d3,%d1
    34de:	2608           	movel %a0,%d3
    34e0:	2f03           	movel %d3,%sp@-
    34e2:	2d41 f99c      	movel %d1,%fp@(-1636)
    34e6:	4e93           	jsr %a3@
    34e8:	2d40 fa6c      	movel %d0,%fp@(-1428)
    34ec:	588f           	addql #4,%sp
    34ee:	222e f99c      	movel %fp@(-1636),%d1
    34f2:	6000 ff4c      	braw 3440 <do_cmdline+0x3440>
    34f6:	2203           	movel %d3,%d1
    34f8:	2600           	movel %d0,%d3
    34fa:	2f03           	movel %d3,%sp@-
    34fc:	2d41 f99c      	movel %d1,%fp@(-1636)
    3500:	4e93           	jsr %a3@
    3502:	2d40 fa6c      	movel %d0,%fp@(-1428)
    3506:	588f           	addql #4,%sp
    3508:	222e f99c      	movel %fp@(-1636),%d1
    350c:	6000 ff32      	braw 3440 <do_cmdline+0x3440>
    3510:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    3516:	fa10 
    3518:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    351e:	6000 e2d2      	braw 17f2 <do_cmdline+0x17f2>
    3522:	52ae f9f0      	addql #1,%fp@(-1552)
    3526:	7201           	moveq #1,%d1
    3528:	6000 e604      	braw 1b2e <do_cmdline+0x1b2e>
    352c:	2f04           	movel %d4,%sp@-
    352e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3534:	2f2e fa6c      	movel %fp@(-1428),%sp@-
    3538:	2d40 f9a4      	movel %d0,%fp@(-1628)
    353c:	4e93           	jsr %a3@
    353e:	2d40 fa6c      	movel %d0,%fp@(-1428)
    3542:	508f           	addql #8,%sp
    3544:	206e f9a4      	moveal %fp@(-1628),%a0
    3548:	b0fc 0000      	cmpaw #0,%a0
    354c:	6f2e           	bles 357c <do_cmdline+0x357c>
    354e:	222e fa90      	movel %fp@(-1392),%d1
    3552:	4aae fa9c      	tstl %fp@(-1380)
    3556:	677e           	beqs 35d6 <do_cmdline+0x35d6>
    3558:	2d48 fa98      	movel %a0,%fp@(-1384)
    355c:	4a81           	tstl %d1
    355e:	6600 e8a4      	bnew 1e04 <do_cmdline+0x1e04>
    3562:	7001           	moveq #1,%d0
    3564:	2d40 fa90      	movel %d0,%fp@(-1392)
    3568:	082e 0005 fa85 	btst #5,%fp@(-1403)
    356e:	6700 e89e      	beqw 1e0e <do_cmdline+0x1e0e>
    3572:	6000 f7a0      	braw 2d14 <do_cmdline+0x2d14>
    3576:	7200           	moveq #0,%d1
    3578:	6000 f228      	braw 27a2 <do_cmdline+0x27a2>
    357c:	202e fa84      	movel %fp@(-1404),%d0
    3580:	0280 0000 1000 	andil #4096,%d0
    3586:	80ae f9dc      	orl %fp@(-1572),%d0
    358a:	66c2           	bnes 354e <do_cmdline+0x354e>
    358c:	2d7c 0000 0000 	movel #0,%fp@(-1520)
    3592:	fa10 
    3594:	41f9 0000 0000 	lea 0 <do_cmdline>,%a0
    359a:	6000 e256      	braw 17f2 <do_cmdline+0x17f2>
    359e:	206e fa6c      	moveal %fp@(-1428),%a0
    35a2:	2008           	movel %a0,%d0
    35a4:	5280           	addql #1,%d0
    35a6:	2d40 fa6c      	movel %d0,%fp@(-1428)
    35aa:	7200           	moveq #0,%d1
    35ac:	1210           	moveb %a0@,%d1
    35ae:	2d41 fab8      	movel %d1,%fp@(-1352)
    35b2:	0c10 003d      	cmpib #61,%a0@
    35b6:	676a           	beqs 3622 <do_cmdline+0x3622>
    35b8:	7600           	moveq #0,%d3
    35ba:	2f2e fa6c      	movel %fp@(-1428),%sp@-
    35be:	4e93           	jsr %a3@
    35c0:	2d40 fa6c      	movel %d0,%fp@(-1428)
    35c4:	588f           	addql #4,%sp
    35c6:	242e fa84      	movel %fp@(-1404),%d2
    35ca:	0802 000a      	btst #10,%d2
    35ce:	6700 e834      	beqw 1e04 <do_cmdline+0x1e04>
    35d2:	6000 f1ee      	braw 27c2 <do_cmdline+0x27c2>
    35d6:	202e fa98      	movel %fp@(-1384),%d0
    35da:	43e8 ffff      	lea %a0@(-1),%a1
    35de:	243c 8000 0000 	movel #-2147483648,%d2
    35e4:	9488           	subl %a0,%d2
    35e6:	207c 7fff ffff 	moveal #2147483647,%a0
    35ec:	b480           	cmpl %d0,%d2
    35ee:	6f04           	bles 35f4 <do_cmdline+0x35f4>
    35f0:	41f1 0800      	lea %a1@(0,%d0:l),%a0
    35f4:	2d40 fa94      	movel %d0,%fp@(-1388)
    35f8:	2d48 fa98      	movel %a0,%fp@(-1384)
    35fc:	5281           	addql #1,%d1
    35fe:	2d41 fa90      	movel %d1,%fp@(-1392)
    3602:	2279 0000 0000 	moveal 0 <do_cmdline>,%a1
    3608:	2011           	movel %a1@,%d0
    360a:	b1c0           	cmpal %d0,%a0
    360c:	6f00 e7f6      	blew 1e04 <do_cmdline+0x1e04>
    3610:	2d40 fa98      	movel %d0,%fp@(-1384)
    3614:	082e 0005 fa85 	btst #5,%fp@(-1403)
    361a:	6700 e7f2      	beqw 1e0e <do_cmdline+0x1e0e>
    361e:	6000 f6f4      	braw 2d14 <do_cmdline+0x2d14>
    3622:	4a28 0001      	tstb %a0@(1)
    3626:	6790           	beqs 35b8 <do_cmdline+0x35b8>
    3628:	4aae fa88      	tstl %fp@(-1400)
    362c:	6732           	beqs 3660 <do_cmdline+0x3660>
    362e:	7600           	moveq #0,%d3
    3630:	222e fa6c      	movel %fp@(-1428),%d1
    3634:	2f01           	movel %d1,%sp@-
    3636:	2d41 f99c      	movel %d1,%fp@(-1636)
    363a:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3640:	588f           	addql #4,%sp
    3642:	222e f99c      	movel %fp@(-1636),%d1
    3646:	d280           	addl %d0,%d1
    3648:	2d41 fa6c      	movel %d1,%fp@(-1428)
    364c:	2f2e fa6c      	movel %fp@(-1428),%sp@-
    3650:	4e93           	jsr %a3@
    3652:	2d40 fa6c      	movel %d0,%fp@(-1428)
    3656:	588f           	addql #4,%sp
    3658:	242e fa84      	movel %fp@(-1404),%d2
    365c:	6000 ff6c      	braw 35ca <do_cmdline+0x35ca>
    3660:	2f00           	movel %d0,%sp@-
    3662:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3668:	2f04           	movel %d4,%sp@-
    366a:	2f00           	movel %d0,%sp@-
    366c:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3672:	4fef 000c      	lea %sp@(12),%sp
    3676:	7601           	moveq #1,%d3
    3678:	222e fa6c      	movel %fp@(-1428),%d1
    367c:	2f01           	movel %d1,%sp@-
    367e:	2d41 f99c      	movel %d1,%fp@(-1636)
    3682:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    3688:	588f           	addql #4,%sp
    368a:	222e f99c      	movel %fp@(-1636),%d1
    368e:	d280           	addl %d0,%d1
    3690:	2d41 fa6c      	movel %d1,%fp@(-1428)
    3694:	60b6           	bras 364c <do_cmdline+0x364c>
    3696:	2f01           	movel %d1,%sp@-
    3698:	4879 0000 0000 	pea 0 <do_cmdline>
    369e:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    36a4:	206e fa10      	moveal %fp@(-1520),%a0
    36a8:	508f           	addql #8,%sp
    36aa:	7200           	moveq #0,%d1
    36ac:	2d7c 0000 0000 	movel #0,%fp@(-1556)
    36b2:	f9ec 
    36b4:	6000 cdba      	braw 470 <do_cmdline+0x470>
    36b8:	2f04           	movel %d4,%sp@-
    36ba:	2f03           	movel %d3,%sp@-
    36bc:	4879 0000 0000 	pea 0 <do_cmdline>
    36c2:	4eb9 0000 0000 	jsr 0 <do_cmdline>
    36c8:	4fef 000c      	lea %sp@(12),%sp
    36cc:	4ab9 0000 0000 	tstl 0 <do_cmdline>
    36d2:	6700 cc5e      	beqw 332 <do_cmdline+0x332>
    36d6:	6000 cc68      	braw 340 <do_cmdline+0x340>

Disassembly of section .text.do_exmode:

00000000 <do_exmode>:
   0:	598f           	subql #4,%sp
   2:	48e7 1f1e      	moveml %d3-%d7/%a3-%fp,%sp@-
   6:	2a2f 002c      	movel %sp@(44),%d5
   a:	6626           	bnes 32 <do_exmode+0x32>
   c:	7001           	moveq #1,%d0
   e:	23c0 0000 0000 	movel %d0,0 <do_exmode>
  14:	7001           	moveq #1,%d0
  16:	23c0 0000 0000 	movel %d0,0 <do_exmode>
  1c:	4eb9 0000 0000 	jsr 0 <do_exmode>
  22:	4ab9 0000 0000 	tstl 0 <do_exmode>
  28:	6726           	beqs 50 <do_exmode+0x50>
  2a:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
  2e:	588f           	addql #4,%sp
  30:	4e75           	rts
  32:	7002           	moveq #2,%d0
  34:	23c0 0000 0000 	movel %d0,0 <do_exmode>
  3a:	7001           	moveq #1,%d0
  3c:	23c0 0000 0000 	movel %d0,0 <do_exmode>
  42:	4eb9 0000 0000 	jsr 0 <do_exmode>
  48:	4ab9 0000 0000 	tstl 0 <do_exmode>
  4e:	66da           	bnes 2a <do_exmode+0x2a>
  50:	2f79 0000 0000 	movel 0 <do_exmode>,%sp@(36)
  56:	0024 
  58:	52b9 0000 0000 	addql #1,0 <do_exmode>
  5e:	52b9 0000 0000 	addql #1,0 <do_exmode>
  64:	4879 0000 0000 	pea 0 <do_exmode>
  6a:	4eb9 0000 0000 	jsr 0 <do_exmode>
  70:	588f           	addql #4,%sp
  72:	4ab9 0000 0000 	tstl 0 <do_exmode>
  78:	6700 00ea      	beqw 164 <do_exmode+0x164>
  7c:	47f9 0000 0000 	lea 0 <do_exmode>,%a3
  82:	4df9 0000 0000 	lea 0 <do_exmode>,%fp
  88:	4bf9 0000 0000 	lea 0 <do_exmode>,%a5
  8e:	49f9 0000 0000 	lea 0 <do_exmode>,%a4
  94:	4ab9 0000 0000 	tstl 0 <do_exmode>
  9a:	6f0a           	bles a6 <do_exmode+0xa6>
  9c:	4ab9 0000 0000 	tstl 0 <do_exmode>
  a2:	6700 01ac      	beqw 250 <do_exmode+0x250>
  a6:	7401           	moveq #1,%d2
  a8:	23c2 0000 0000 	movel %d2,0 <do_exmode>
  ae:	42b9 0000 0000 	clrl 0 <do_exmode>
  b4:	42b9 0000 0000 	clrl 0 <do_exmode>
  ba:	42b9 0000 0000 	clrl 0 <do_exmode>
  c0:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
  c6:	2c28 0086      	movel %a0@(134),%d6
  ca:	2e28 008a      	movel %a0@(138),%d7
  ce:	2839 0000 0000 	movel 0 <do_exmode>,%d4
  d4:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
  da:	2628 001c      	movel %a0@(28),%d3
  de:	4a85           	tstl %d5
  e0:	6700 0102      	beqw 1e4 <do_exmode+0x1e4>
  e4:	23c4 0000 0000 	movel %d4,0 <do_exmode>
  ea:	42a7           	clrl %sp@-
  ec:	42a7           	clrl %sp@-
  ee:	4879 0000 0000 	pea 0 <do_exmode>
  f4:	42a7           	clrl %sp@-
  f6:	4e93           	jsr %a3@
  f8:	4fef 0010      	lea %sp@(16),%sp
  fc:	2239 0000 0000 	movel 0 <do_exmode>,%d1
 102:	5381           	subql #1,%d1
 104:	23c1 0000 0000 	movel %d1,0 <do_exmode>
 10a:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
 110:	2028 001c      	movel %a0@(28),%d0
 114:	b680           	cmpl %d0,%d3
 116:	6700 0084      	beqw 19c <do_exmode+0x19c>
 11a:	4ab9 0000 0000 	tstl 0 <do_exmode>
 120:	6638           	bnes 15a <do_exmode+0x15a>
 122:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
 128:	0828 0000 0017 	btst #0,%a0@(23)
 12e:	6600 00e8      	bnew 218 <do_exmode+0x218>
 132:	4ab9 0000 0000 	tstl 0 <do_exmode>
 138:	670c           	beqs 146 <do_exmode+0x146>
 13a:	b881           	cmpl %d1,%d4
 13c:	6700 00f2      	beqw 230 <do_exmode+0x230>
 140:	23c4 0000 0000 	movel %d4,0 <do_exmode>
 146:	42b9 0000 0000 	clrl 0 <do_exmode>
 14c:	42a7           	clrl %sp@-
 14e:	42a7           	clrl %sp@-
 150:	2f00           	movel %d0,%sp@-
 152:	4e95           	jsr %a5@
 154:	4e94           	jsr %a4@
 156:	4fef 000c      	lea %sp@(12),%sp
 15a:	4ab9 0000 0000 	tstl 0 <do_exmode>
 160:	6600 ff32      	bnew 94 <do_exmode+0x94>
 164:	2039 0000 0000 	movel 0 <do_exmode>,%d0
 16a:	6f08           	bles 174 <do_exmode+0x174>
 16c:	5380           	subql #1,%d0
 16e:	23c0 0000 0000 	movel %d0,0 <do_exmode>
 174:	53b9 0000 0000 	subql #1,0 <do_exmode>
 17a:	4878 0032      	pea 32 <do_exmode+0x32>
 17e:	4eb9 0000 0000 	jsr 0 <do_exmode>
 184:	42b9 0000 0000 	clrl 0 <do_exmode>
 18a:	23ef 0028 0000 	movel %sp@(40),0 <do_exmode>
 190:	0000 
 192:	588f           	addql #4,%sp
 194:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
 198:	588f           	addql #4,%sp
 19a:	4e75           	rts
 19c:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
 1a2:	2428 0086      	movel %a0@(134),%d2
 1a6:	2628 008a      	movel %a0@(138),%d3
 1aa:	9687           	subl %d7,%d3
 1ac:	9586           	subxl %d6,%d2
 1ae:	6600 ff6a      	bnew 11a <do_exmode+0x11a>
 1b2:	4ab9 0000 0000 	tstl 0 <do_exmode>
 1b8:	67a0           	beqs 15a <do_exmode+0x15a>
 1ba:	4ab9 0000 0000 	tstl 0 <do_exmode>
 1c0:	6698           	bnes 15a <do_exmode+0x15a>
 1c2:	0828 0000 0017 	btst #0,%a0@(23)
 1c8:	664e           	bnes 218 <do_exmode+0x218>
 1ca:	4879 0000 0000 	pea 0 <do_exmode>
 1d0:	4eb9 0000 0000 	jsr 0 <do_exmode>
 1d6:	588f           	addql #4,%sp
 1d8:	4ab9 0000 0000 	tstl 0 <do_exmode>
 1de:	6600 feb4      	bnew 94 <do_exmode+0x94>
 1e2:	6080           	bras 164 <do_exmode+0x164>
 1e4:	4878 0002      	pea 2 <do_exmode+0x2>
 1e8:	42a7           	clrl %sp@-
 1ea:	4879 0000 0000 	pea 0 <do_exmode>
 1f0:	42a7           	clrl %sp@-
 1f2:	4e93           	jsr %a3@
 1f4:	4fef 0010      	lea %sp@(16),%sp
 1f8:	2239 0000 0000 	movel 0 <do_exmode>,%d1
 1fe:	5381           	subql #1,%d1
 200:	23c1 0000 0000 	movel %d1,0 <do_exmode>
 206:	2079 0000 0000 	moveal 0 <do_exmode>,%a0
 20c:	2028 001c      	movel %a0@(28),%d0
 210:	b680           	cmpl %d0,%d3
 212:	6600 ff06      	bnew 11a <do_exmode+0x11a>
 216:	6084           	bras 19c <do_exmode+0x19c>
 218:	4879 0000 0000 	pea 0 <do_exmode>
 21e:	4e96           	jsr %fp@
 220:	588f           	addql #4,%sp
 222:	4ab9 0000 0000 	tstl 0 <do_exmode>
 228:	6600 fe6a      	bnew 94 <do_exmode+0x94>
 22c:	6000 ff36      	braw 164 <do_exmode+0x164>
 230:	5381           	subql #1,%d1
 232:	23c1 0000 0000 	movel %d1,0 <do_exmode>
 238:	42b9 0000 0000 	clrl 0 <do_exmode>
 23e:	42a7           	clrl %sp@-
 240:	42a7           	clrl %sp@-
 242:	2f00           	movel %d0,%sp@-
 244:	4e95           	jsr %a5@
 246:	4e94           	jsr %a4@
 248:	4fef 000c      	lea %sp@(12),%sp
 24c:	6000 ff0c      	braw 15a <do_exmode+0x15a>
 250:	42b9 0000 0000 	clrl 0 <do_exmode>
 256:	6000 ff0c      	braw 164 <do_exmode+0x164>

Disassembly of section .text.do_cmdline_cmd:

00000000 <do_cmdline_cmd>:
   0:	4878 000b      	pea b <do_cmdline_cmd+0xb>
   4:	42a7           	clrl %sp@-
   6:	42a7           	clrl %sp@-
   8:	2f2f 0010      	movel %sp@(16),%sp@-
   c:	4eb9 0000 0000 	jsr 0 <do_cmdline_cmd>
  12:	4fef 0010      	lea %sp@(16),%sp
  16:	4e75           	rts

Disassembly of section .text.ex_at:

00000000 <ex_at>:
   0:	48e7 1818      	moveml %d3-%d4/%a3-%a4,%sp@-
   4:	266f 0014      	moveal %sp@(20),%a3
   8:	2639 0000 0000 	movel 0 <ex_at>,%d3
   e:	2079 0000 0000 	moveal 0 <ex_at>,%a0
  14:	216b 002c 001c 	movel %a3@(44),%a0@(28)
  1a:	4eb9 0000 0000 	jsr 0 <ex_at>
  20:	2053           	moveal %a3@,%a0
  22:	7800           	moveq #0,%d4
  24:	1810           	moveb %a0@,%d4
  26:	4a84           	tstl %d4
  28:	6700 0096      	beqw c0 <ex_at+0xc0>
  2c:	702a           	moveq #42,%d0
  2e:	b084           	cmpl %d4,%d0
  30:	6700 0082      	beqw b4 <ex_at+0xb4>
  34:	4878 0065      	pea 65 <ex_at+0x65>
  38:	2f39 0000 0000 	movel 0 <ex_at>,%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_at>
  44:	4878 0001      	pea 1 <ex_at+0x1>
  48:	4a80           	tstl %d0
  4a:	56c0           	sne %d0
  4c:	4880           	extw %d0
  4e:	48c0           	extl %d0
  50:	4480           	negl %d0
  52:	2f00           	movel %d0,%sp@-
  54:	4878 0001      	pea 1 <ex_at+0x1>
  58:	2f04           	movel %d4,%sp@-
  5a:	4eb9 0000 0000 	jsr 0 <ex_at>
  60:	4fef 0018      	lea %sp@(24),%sp
  64:	4a80           	tstl %d0
  66:	6700 0090      	beqw f8 <ex_at+0xf8>
  6a:	2839 0000 0000 	movel 0 <ex_at>,%d4
  70:	7001           	moveq #1,%d0
  72:	23c0 0000 0000 	movel %d0,0 <ex_at>
  78:	47f9 0000 0000 	lea 0 <ex_at>,%a3
  7e:	49f9 0000 0000 	lea 0 <ex_at>,%a4
  84:	4e93           	jsr %a3@
  86:	4a80           	tstl %d0
  88:	6708           	beqs 92 <ex_at+0x92>
  8a:	b6b9 0000 0000 	cmpl 0 <ex_at>,%d3
  90:	6c16           	bges a8 <ex_at+0xa8>
  92:	4878 0003      	pea 3 <ex_at+0x3>
  96:	42a7           	clrl %sp@-
  98:	4879 0000 0000 	pea 0 <ex_at>
  9e:	42a7           	clrl %sp@-
  a0:	4e94           	jsr %a4@
  a2:	4fef 0010      	lea %sp@(16),%sp
  a6:	60dc           	bras 84 <ex_at+0x84>
  a8:	23c4 0000 0000 	movel %d4,0 <ex_at>
  ae:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  b2:	4e75           	rts
  b4:	206b 0008      	moveal %a3@(8),%a0
  b8:	0c10 002a      	cmpib #42,%a0@
  bc:	6600 ff76      	bnew 34 <ex_at+0x34>
  c0:	7840           	moveq #64,%d4
  c2:	4878 0065      	pea 65 <ex_at+0x65>
  c6:	2f39 0000 0000 	movel 0 <ex_at>,%sp@-
  cc:	4eb9 0000 0000 	jsr 0 <ex_at>
  d2:	4878 0001      	pea 1 <ex_at+0x1>
  d6:	4a80           	tstl %d0
  d8:	56c0           	sne %d0
  da:	4880           	extw %d0
  dc:	48c0           	extl %d0
  de:	4480           	negl %d0
  e0:	2f00           	movel %d0,%sp@-
  e2:	4878 0001      	pea 1 <ex_at+0x1>
  e6:	2f04           	movel %d4,%sp@-
  e8:	4eb9 0000 0000 	jsr 0 <ex_at>
  ee:	4fef 0018      	lea %sp@(24),%sp
  f2:	4a80           	tstl %d0
  f4:	6600 ff74      	bnew 6a <ex_at+0x6a>
  f8:	4cdf 1818      	moveml %sp@+,%d3-%d4/%a3-%a4
  fc:	4ef9 0000 0000 	jmp 0 <ex_at>

Disassembly of section .text.do_exedit:

00000000 <do_exedit>:
   0:	518f           	subql #8,%sp
   2:	48e7 181e      	moveml %d3-%d4/%a3-%fp,%sp@-
   6:	266f 0024      	moveal %sp@(36),%a3
   a:	2a6f 0028      	moveal %sp@(40),%a5
   e:	2639 0000 0000 	movel 0 <do_exedit>,%d3
  14:	0cab 0000 015d 	cmpil #349,%a3@(20)
  1a:	0014 
  1c:	6600 0178      	bnew 196 <do_exedit+0x196>
  20:	2053           	moveal %a3@,%a0
  22:	1210           	moveb %a0@,%d1
  24:	6600 025a      	bnew 280 <do_exedit+0x280>
  28:	2639 0000 0000 	movel 0 <do_exedit>,%d3
  2e:	206b 0014      	moveal %a3@(20),%a0
  32:	b0fc 021e      	cmpaw #542,%a0
  36:	6700 0266      	beqw 29e <do_exedit+0x29e>
  3a:	b0fc 01d7      	cmpaw #471,%a0
  3e:	6700 025e      	beqw 29e <do_exedit+0x29e>
  42:	b0fc 00a0      	cmpaw #160,%a0
  46:	6700 0444      	beqw 48c <do_exedit+0x48c>
  4a:	41e8 ffe8      	lea %a0@(-24),%a0
  4e:	7401           	moveq #1,%d2
  50:	b488           	cmpl %a0,%d2
  52:	6500 0252      	bcsw 2a6 <do_exedit+0x2a6>
  56:	bafc 0000      	cmpaw #0,%a5
  5a:	6700 0258      	beqw 2b4 <do_exedit+0x2b4>
  5e:	7800           	moveq #0,%d4
  60:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
  66:	4df9 0000 0000 	lea 0 <do_exedit>,%fp
  6c:	4e96           	jsr %fp@
  6e:	588f           	addql #4,%sp
  70:	4aab 0020      	tstl %a3@(32)
  74:	56c1           	sne %d1
  76:	4881           	extw %d1
  78:	48c1           	extl %d1
  7a:	4481           	negl %d1
  7c:	e789           	lsll #3,%d1
  7e:	4a80           	tstl %d0
  80:	56c0           	sne %d0
  82:	4880           	extw %d0
  84:	3040           	moveaw %d0,%a0
  86:	9288           	subl %a0,%d1
  88:	bafc 0000      	cmpaw #0,%a5
  8c:	56c0           	sne %d0
  8e:	4880           	extw %d0
  90:	48c0           	extl %d0
  92:	4480           	negl %d0
  94:	d080           	addl %d0,%d0
  96:	d080           	addl %d0,%d0
  98:	2841           	moveal %d1,%a4
  9a:	d9c0           	addal %d0,%a4
  9c:	222b 0014      	movel %a3@(20),%d1
  a0:	7018           	moveq #24,%d0
  a2:	b081           	cmpl %d1,%d0
  a4:	6700 025c      	beqw 302 <do_exedit+0x302>
  a8:	7419           	moveq #25,%d2
  aa:	b481           	cmpl %d1,%d2
  ac:	57c0           	seq %d0
  ae:	4880           	extw %d0
  b0:	48c0           	extl %d0
  b2:	eb88           	lsll #5,%d0
  b4:	99c0           	subal %d0,%a4
  b6:	202b 003c      	movel %a3@(60),%d0
  ba:	2053           	moveal %a3@,%a0
  bc:	4a10           	tstb %a0@
  be:	6700 0252      	beqw 312 <do_exedit+0x312>
  c2:	0c81 0000 00a0 	cmpil #160,%d1
  c8:	6700 0276      	beqw 340 <do_exedit+0x340>
  cc:	2053           	moveal %a3@,%a0
  ce:	2f04           	movel %d4,%sp@-
  d0:	2f0c           	movel %a4,%sp@-
  d2:	2f00           	movel %d0,%sp@-
  d4:	2f0b           	movel %a3,%sp@-
  d6:	42a7           	clrl %sp@-
  d8:	2f08           	movel %a0,%sp@-
  da:	42a7           	clrl %sp@-
  dc:	4eb9 0000 0000 	jsr 0 <do_exedit>
  e2:	2800           	movel %d0,%d4
  e4:	4fef 001c      	lea %sp@(28),%sp
  e8:	6600 0276      	bnew 360 <do_exedit+0x360>
  ec:	bafc 0000      	cmpaw #0,%a5
  f0:	6700 0388      	beqw 47a <do_exedit+0x47a>
  f4:	4eb9 0000 0000 	jsr 0 <do_exedit>
  fa:	4a80           	tstl %d0
  fc:	6710           	beqs 10e <do_exedit+0x10e>
  fe:	2079 0000 0000 	moveal 0 <do_exedit>,%a0
 104:	7001           	moveq #1,%d0
 106:	b0a8 004c      	cmpl %a0@(76),%d0
 10a:	6c00 03be      	bgew 4ca <do_exedit+0x4ca>
 10e:	49ef 0018      	lea %sp@(24),%a4
 112:	2f0c           	movel %a4,%sp@-
 114:	4eb9 0000 0000 	jsr 0 <do_exedit>
 11a:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
 120:	4e96           	jsr %fp@
 122:	508f           	addql #8,%sp
 124:	4a80           	tstl %d0
 126:	57c4           	seq %d4
 128:	4884           	extw %d4
 12a:	48c4           	extl %d4
 12c:	4484           	negl %d4
 12e:	2f04           	movel %d4,%sp@-
 130:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
 136:	4eb9 0000 0000 	jsr 0 <do_exedit>
 13c:	2f0c           	movel %a4,%sp@-
 13e:	4eb9 0000 0000 	jsr 0 <do_exedit>
 144:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 14a:	4fef 000c      	lea %sp@(12),%sp
 14e:	2053           	moveal %a3@,%a0
 150:	4a10           	tstb %a0@
 152:	6732           	beqs 186 <do_exedit+0x186>
 154:	bbf9 0000 0000 	cmpal 0 <do_exedit>,%a5
 15a:	672a           	beqs 186 <do_exedit+0x186>
 15c:	2f0d           	movel %a5,%sp@-
 15e:	4eb9 0000 0000 	jsr 0 <do_exedit>
 164:	588f           	addql #4,%sp
 166:	4a80           	tstl %d0
 168:	671c           	beqs 186 <do_exedit+0x186>
 16a:	2079 0000 0000 	moveal 0 <do_exedit>,%a0
 170:	b1ed 0004      	cmpal %a5@(4),%a0
 174:	6710           	beqs 186 <do_exedit+0x186>
 176:	0839 0000 0000 	btst #0,0 <do_exedit>
 17c:	0000 
 17e:	6606           	bnes 186 <do_exedit+0x186>
 180:	2b68 006e 0314 	movel %a0@(110),%a5@(788)
 186:	7001           	moveq #1,%d0
 188:	23c0 0000 0000 	movel %d0,0 <do_exedit>
 18e:	4cdf 7818      	moveml %sp@+,%d3-%d4/%a3-%fp
 192:	508f           	addql #8,%sp
 194:	4e75           	rts
 196:	42a7           	clrl %sp@-
 198:	4eb9 0000 0000 	jsr 0 <do_exedit>
 19e:	588f           	addql #4,%sp
 1a0:	4a80           	tstl %d0
 1a2:	66ea           	bnes 18e <do_exedit+0x18e>
 1a4:	202b 0014      	movel %a3@(20),%d0
 1a8:	2053           	moveal %a3@,%a0
 1aa:	4ab9 0000 0000 	tstl 0 <do_exedit>
 1b0:	6700 00bc      	beqw 26e <do_exedit+0x26e>
 1b4:	2200           	movel %d0,%d1
 1b6:	0681 ffff fde3 	addil #-541,%d1
 1bc:	7401           	moveq #1,%d2
 1be:	b481           	cmpl %d1,%d2
 1c0:	6500 00ac      	bcsw 26e <do_exedit+0x26e>
 1c4:	42b9 0000 0000 	clrl 0 <do_exedit>
 1ca:	42b9 0000 0000 	clrl 0 <do_exedit>
 1d0:	4a10           	tstb %a0@
 1d2:	6600 00ac      	bnew 280 <do_exedit+0x280>
 1d6:	4ab9 0000 0000 	tstl 0 <do_exedit>
 1dc:	67b0           	beqs 18e <do_exedit+0x18e>
 1de:	202b 0004      	movel %a3@(4),%d0
 1e2:	670e           	beqs 1f2 <do_exedit+0x1f2>
 1e4:	2f00           	movel %d0,%sp@-
 1e6:	4eb9 0000 0000 	jsr 0 <do_exedit>
 1ec:	42ab 0004      	clrl %a3@(4)
 1f0:	588f           	addql #4,%sp
 1f2:	5583           	subql #2,%d3
 1f4:	670c           	beqs 202 <do_exedit+0x202>
 1f6:	4878 0002      	pea 2 <do_exedit+0x2>
 1fa:	4eb9 0000 0000 	jsr 0 <do_exedit>
 200:	588f           	addql #4,%sp
 202:	2679 0000 0000 	moveal 0 <do_exedit>,%a3
 208:	42b9 0000 0000 	clrl 0 <do_exedit>
 20e:	2839 0000 0000 	movel 0 <do_exedit>,%d4
 214:	42b9 0000 0000 	clrl 0 <do_exedit>
 21a:	42b9 0000 0000 	clrl 0 <do_exedit>
 220:	2639 0000 0000 	movel 0 <do_exedit>,%d3
 226:	42b9 0000 0000 	clrl 0 <do_exedit>
 22c:	4878 0032      	pea 32 <do_exedit+0x32>
 230:	4eb9 0000 0000 	jsr 0 <do_exedit>
 236:	7401           	moveq #1,%d2
 238:	23c2 0000 0000 	movel %d2,0 <do_exedit>
 23e:	4878 0001      	pea 1 <do_exedit+0x1>
 242:	42a7           	clrl %sp@-
 244:	4eb9 0000 0000 	jsr 0 <do_exedit>
 24a:	42b9 0000 0000 	clrl 0 <do_exedit>
 250:	23cb 0000 0000 	movel %a3,0 <do_exedit>
 256:	23c4 0000 0000 	movel %d4,0 <do_exedit>
 25c:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 262:	4fef 000c      	lea %sp@(12),%sp
 266:	4cdf 7818      	moveml %sp@+,%d3-%d4/%a3-%fp
 26a:	508f           	addql #8,%sp
 26c:	4e75           	rts
 26e:	1210           	moveb %a0@,%d1
 270:	0c80 0000 013a 	cmpil #314,%d0
 276:	6600 0158      	bnew 3d0 <do_exedit+0x3d0>
 27a:	4a01           	tstb %d1
 27c:	6700 0114      	beqw 392 <do_exedit+0x392>
 280:	4eb9 0000 0000 	jsr 0 <do_exedit>
 286:	4a80           	tstl %d0
 288:	6600 ff04      	bnew 18e <do_exedit+0x18e>
 28c:	2639 0000 0000 	movel 0 <do_exedit>,%d3
 292:	206b 0014      	moveal %a3@(20),%a0
 296:	b0fc 021e      	cmpaw #542,%a0
 29a:	6600 fd9e      	bnew 3a <do_exedit+0x3a>
 29e:	7001           	moveq #1,%d0
 2a0:	23c0 0000 0000 	movel %d0,0 <do_exedit>
 2a6:	4eb9 0000 0000 	jsr 0 <do_exedit>
 2ac:	bafc 0000      	cmpaw #0,%a5
 2b0:	6600 fdac      	bnew 5e <do_exedit+0x5e>
 2b4:	2839 0000 0000 	movel 0 <do_exedit>,%d4
 2ba:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
 2c0:	4df9 0000 0000 	lea 0 <do_exedit>,%fp
 2c6:	4e96           	jsr %fp@
 2c8:	588f           	addql #4,%sp
 2ca:	4aab 0020      	tstl %a3@(32)
 2ce:	56c1           	sne %d1
 2d0:	4881           	extw %d1
 2d2:	48c1           	extl %d1
 2d4:	4481           	negl %d1
 2d6:	e789           	lsll #3,%d1
 2d8:	4a80           	tstl %d0
 2da:	56c0           	sne %d0
 2dc:	4880           	extw %d0
 2de:	3040           	moveaw %d0,%a0
 2e0:	9288           	subl %a0,%d1
 2e2:	bafc 0000      	cmpaw #0,%a5
 2e6:	56c0           	sne %d0
 2e8:	4880           	extw %d0
 2ea:	48c0           	extl %d0
 2ec:	4480           	negl %d0
 2ee:	d080           	addl %d0,%d0
 2f0:	d080           	addl %d0,%d0
 2f2:	2841           	moveal %d1,%a4
 2f4:	d9c0           	addal %d0,%a4
 2f6:	222b 0014      	movel %a3@(20),%d1
 2fa:	7018           	moveq #24,%d0
 2fc:	b081           	cmpl %d1,%d0
 2fe:	6600 fda8      	bnew a8 <do_exedit+0xa8>
 302:	49ec 0010      	lea %a4@(16),%a4
 306:	202b 003c      	movel %a3@(60),%d0
 30a:	2053           	moveal %a3@,%a0
 30c:	4a10           	tstb %a0@
 30e:	6600 fdbe      	bnew ce <do_exedit+0xce>
 312:	4a80           	tstl %d0
 314:	6600 fdac      	bnew c2 <do_exedit+0xc2>
 318:	4878 0067      	pea 67 <do_exedit+0x67>
 31c:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
 322:	4eb9 0000 0000 	jsr 0 <do_exedit>
 328:	508f           	addql #8,%sp
 32a:	4a80           	tstl %d0
 32c:	6700 0190      	beqw 4be <do_exedit+0x4be>
 330:	222b 0014      	movel %a3@(20),%d1
 334:	7001           	moveq #1,%d0
 336:	0c81 0000 00a0 	cmpil #160,%d1
 33c:	6600 fd8e      	bnew cc <do_exedit+0xcc>
 340:	91c8           	subal %a0,%a0
 342:	2f04           	movel %d4,%sp@-
 344:	2f0c           	movel %a4,%sp@-
 346:	2f00           	movel %d0,%sp@-
 348:	2f0b           	movel %a3,%sp@-
 34a:	42a7           	clrl %sp@-
 34c:	2f08           	movel %a0,%sp@-
 34e:	42a7           	clrl %sp@-
 350:	4eb9 0000 0000 	jsr 0 <do_exedit>
 356:	2800           	movel %d0,%d4
 358:	4fef 001c      	lea %sp@(28),%sp
 35c:	6700 fd8e      	beqw ec <do_exedit+0xec>
 360:	4ab9 0000 0000 	tstl 0 <do_exedit>
 366:	6710           	beqs 378 <do_exedit+0x378>
 368:	2079 0000 0000 	moveal 0 <do_exedit>,%a0
 36e:	7401           	moveq #1,%d2
 370:	b4a8 004c      	cmpl %a0@(76),%d2
 374:	6700 013a      	beqw 4b0 <do_exedit+0x4b0>
 378:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 37e:	bafc 0000      	cmpaw #0,%a5
 382:	6600 fdca      	bnew 14e <do_exedit+0x14e>
 386:	7001           	moveq #1,%d0
 388:	23c0 0000 0000 	movel %d0,0 <do_exedit>
 38e:	6000 fdfe      	braw 18e <do_exedit+0x18e>
 392:	4eb9 0000 0000 	jsr 0 <do_exedit>
 398:	bafc 0000      	cmpaw #0,%a5
 39c:	6700 00ae      	beqw 44c <do_exedit+0x44c>
 3a0:	7000           	moveq #0,%d0
 3a2:	4aab 0020      	tstl %a3@(32)
 3a6:	6700 00b2      	beqw 45a <do_exedit+0x45a>
 3aa:	7209           	moveq #9,%d1
 3ac:	2f00           	movel %d0,%sp@-
 3ae:	2f01           	movel %d1,%sp@-
 3b0:	4878 0001      	pea 1 <do_exedit+0x1>
 3b4:	2f0b           	movel %a3,%sp@-
 3b6:	42a7           	clrl %sp@-
 3b8:	42a7           	clrl %sp@-
 3ba:	42a7           	clrl %sp@-
 3bc:	4eb9 0000 0000 	jsr 0 <do_exedit>
 3c2:	4fef 001c      	lea %sp@(28),%sp
 3c6:	bafc 0000      	cmpaw #0,%a5
 3ca:	6600 fd82      	bnew 14e <do_exedit+0x14e>
 3ce:	60b6           	bras 386 <do_exedit+0x386>
 3d0:	0c80 0000 01ea 	cmpil #490,%d0
 3d6:	6700 fea2      	beqw 27a <do_exedit+0x27a>
 3da:	0c80 0000 01e4 	cmpil #484,%d0
 3e0:	6700 fe98      	beqw 27a <do_exedit+0x27a>
 3e4:	0c80 0000 0228 	cmpil #552,%d0
 3ea:	6700 fe8e      	beqw 27a <do_exedit+0x27a>
 3ee:	0c80 0000 01c0 	cmpil #448,%d0
 3f4:	6600 00a6      	bnew 49c <do_exedit+0x49c>
 3f8:	4a01           	tstb %d1
 3fa:	6600 fe84      	bnew 280 <do_exedit+0x280>
 3fe:	202b 0038      	movel %a3@(56),%d0
 402:	6714           	beqs 418 <do_exedit+0x418>
 404:	4878 004b      	pea 4b <do_exedit+0x4b>
 408:	42a7           	clrl %sp@-
 40a:	42a7           	clrl %sp@-
 40c:	2f00           	movel %d0,%sp@-
 40e:	4eb9 0000 0000 	jsr 0 <do_exedit>
 414:	4fef 0010      	lea %sp@(16),%sp
 418:	2079 0000 0000 	moveal 0 <do_exedit>,%a0
 41e:	1628 0320      	moveb %a0@(800),%d3
 422:	2f08           	movel %a0,%sp@-
 424:	4eb9 0000 0000 	jsr 0 <do_exedit>
 42a:	2079 0000 0000 	moveal 0 <do_exedit>,%a0
 430:	588f           	addql #4,%sp
 432:	b628 0320      	cmpb %a0@(800),%d3
 436:	6700 ff46      	beqw 37e <do_exedit+0x37e>
 43a:	4eb9 0000 0000 	jsr 0 <do_exedit>
 440:	bafc 0000      	cmpaw #0,%a5
 444:	6600 fd08      	bnew 14e <do_exedit+0x14e>
 448:	6000 ff3c      	braw 386 <do_exedit+0x386>
 44c:	2039 0000 0000 	movel 0 <do_exedit>,%d0
 452:	4aab 0020      	tstl %a3@(32)
 456:	6600 ff52      	bnew 3aa <do_exedit+0x3aa>
 45a:	7201           	moveq #1,%d1
 45c:	2f00           	movel %d0,%sp@-
 45e:	2f01           	movel %d1,%sp@-
 460:	4878 0001      	pea 1 <do_exedit+0x1>
 464:	2f0b           	movel %a3,%sp@-
 466:	42a7           	clrl %sp@-
 468:	42a7           	clrl %sp@-
 46a:	42a7           	clrl %sp@-
 46c:	4eb9 0000 0000 	jsr 0 <do_exedit>
 472:	4fef 001c      	lea %sp@(28),%sp
 476:	6000 ff4e      	braw 3c6 <do_exedit+0x3c6>
 47a:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 480:	7001           	moveq #1,%d0
 482:	23c0 0000 0000 	movel %d0,0 <do_exedit>
 488:	6000 fd04      	braw 18e <do_exedit+0x18e>
 48c:	42b9 0000 0000 	clrl 0 <do_exedit>
 492:	4eb9 0000 0000 	jsr 0 <do_exedit>
 498:	6000 fe12      	braw 2ac <do_exedit+0x2ac>
 49c:	0c80 0000 022a 	cmpil #554,%d0
 4a2:	6700 ff54      	beqw 3f8 <do_exedit+0x3f8>
 4a6:	4a01           	tstb %d1
 4a8:	6700 fb7e      	beqw 28 <do_exedit+0x28>
 4ac:	6000 fdd2      	braw 280 <do_exedit+0x280>
 4b0:	2142 12b0      	movel %d2,%a0@(4784)
 4b4:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 4ba:	6000 fec2      	braw 37e <do_exedit+0x37e>
 4be:	202b 003c      	movel %a3@(60),%d0
 4c2:	222b 0014      	movel %a3@(20),%d1
 4c6:	6000 fbfa      	braw c2 <do_exedit+0xc2>
 4ca:	2f08           	movel %a0,%sp@-
 4cc:	4e96           	jsr %fp@
 4ce:	588f           	addql #4,%sp
 4d0:	4a80           	tstl %d0
 4d2:	660a           	bnes 4de <do_exedit+0x4de>
 4d4:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 4da:	6000 fc72      	braw 14e <do_exedit+0x14e>
 4de:	49ef 0018      	lea %sp@(24),%a4
 4e2:	2f0c           	movel %a4,%sp@-
 4e4:	4eb9 0000 0000 	jsr 0 <do_exedit>
 4ea:	588f           	addql #4,%sp
 4ec:	2f04           	movel %d4,%sp@-
 4ee:	2f39 0000 0000 	movel 0 <do_exedit>,%sp@-
 4f4:	4eb9 0000 0000 	jsr 0 <do_exedit>
 4fa:	2f0c           	movel %a4,%sp@-
 4fc:	4eb9 0000 0000 	jsr 0 <do_exedit>
 502:	23c3 0000 0000 	movel %d3,0 <do_exedit>
 508:	4fef 000c      	lea %sp@(12),%sp
 50c:	6000 fc40      	braw 14e <do_exedit+0x14e>

Disassembly of section .text.ex_pedit:

00000000 <ex_pedit>:
   0:	2f04           	movel %d4,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	282f 000c      	movel %sp@(12),%d4
   8:	2639 0000 0000 	movel 0 <ex_pedit>,%d3
   e:	4878 0001      	pea 1 <ex_pedit+0x1>
  12:	4eb9 0000 0000 	jsr 0 <ex_pedit>
  18:	588f           	addql #4,%sp
  1a:	4a80           	tstl %d0
  1c:	671a           	beqs 38 <ex_pedit+0x38>
  1e:	42a7           	clrl %sp@-
  20:	2f04           	movel %d4,%sp@-
  22:	4eb9 0000 0000 	jsr 0 <ex_pedit>
  28:	508f           	addql #8,%sp
  2a:	2f43 000c      	movel %d3,%sp@(12)
  2e:	261f           	movel %sp@+,%d3
  30:	281f           	movel %sp@+,%d4
  32:	4ef9 0000 0000 	jmp 0 <ex_pedit>
  38:	23f9 0000 0000 	movel 0 <ex_pedit>,0 <ex_pedit>
  3e:	0000 0000 
  42:	42a7           	clrl %sp@-
  44:	4878 0001      	pea 1 <ex_pedit+0x1>
  48:	4878 0001      	pea 1 <ex_pedit+0x1>
  4c:	4eb9 0000 0000 	jsr 0 <ex_pedit>
  52:	4fef 000c      	lea %sp@(12),%sp
  56:	42a7           	clrl %sp@-
  58:	2f04           	movel %d4,%sp@-
  5a:	4eb9 0000 0000 	jsr 0 <ex_pedit>
  60:	508f           	addql #8,%sp
  62:	2f43 000c      	movel %d3,%sp@(12)
  66:	261f           	movel %sp@+,%d3
  68:	281f           	movel %sp@+,%d4
  6a:	4ef9 0000 0000 	jmp 0 <ex_pedit>

Disassembly of section .text.ex_open:

00000000 <ex_open>:
   0:	4e56 ffa4      	linkw %fp,#-92
   4:	48e7 1018      	moveml %d3/%a3-%a4,%sp@-
   8:	266e 0008      	moveal %fp@(8),%a3
   c:	42a7           	clrl %sp@-
   e:	2f0b           	movel %a3,%sp@-
  10:	4eb9 0000 0000 	jsr 0 <ex_open>
  16:	508f           	addql #8,%sp
  18:	4a80           	tstl %d0
  1a:	660a           	bnes 26 <ex_open+0x26>
  1c:	4cee 1808 ff98 	moveml %fp@(-104),%d3/%a3-%a4
  22:	4e5e           	unlk %fp
  24:	4e75           	rts
  26:	2079 0000 0000 	moveal 0 <ex_open>,%a0
  2c:	216b 002c 001c 	movel %a3@(44),%a0@(28)
  32:	4878 0006      	pea 6 <ex_open+0x6>
  36:	4eb9 0000 0000 	jsr 0 <ex_open>
  3c:	2053           	moveal %a3@,%a0
  3e:	588f           	addql #4,%sp
  40:	0c10 002f      	cmpib #47,%a0@
  44:	6724           	beqs 6a <ex_open+0x6a>
  46:	4eb9 0000 0000 	jsr 0 <ex_open>
  4c:	277c 0000 021d 	movel #541,%a3@(20)
  52:	0014 
  54:	42a7           	clrl %sp@-
  56:	2f0b           	movel %a3,%sp@-
  58:	4eb9 0000 0000 	jsr 0 <ex_open>
  5e:	508f           	addql #8,%sp
  60:	4cee 1808 ff98 	moveml %fp@(-104),%d3/%a3-%a4
  66:	4e5e           	unlk %fp
  68:	4e75           	rts
  6a:	5288           	addql #1,%a0
  6c:	2688           	movel %a0,%a3@
  6e:	49f9 0000 0000 	lea 0 <ex_open>,%a4
  74:	4e94           	jsr %a4@
  76:	2f00           	movel %d0,%sp@-
  78:	4878 002f      	pea 2f <ex_open+0x2f>
  7c:	2f13           	movel %a3@,%sp@-
  7e:	4eb9 0000 0000 	jsr 0 <ex_open>
  84:	2040           	moveal %d0,%a0
  86:	4210           	clrb %a0@
  88:	4e94           	jsr %a4@
  8a:	4a80           	tstl %d0
  8c:	56c0           	sne %d0
  8e:	4880           	extw %d0
  90:	48c0           	extl %d0
  92:	4480           	negl %d0
  94:	2f00           	movel %d0,%sp@-
  96:	2f13           	movel %a3@,%sp@-
  98:	4eb9 0000 0000 	jsr 0 <ex_open>
  9e:	2d40 ffa4      	movel %d0,%fp@(-92)
  a2:	4fef 0014      	lea %sp@(20),%sp
  a6:	6752           	beqs fa <ex_open+0xfa>
  a8:	4eb9 0000 0000 	jsr 0 <ex_open>
  ae:	2f00           	movel %d0,%sp@-
  b0:	4eb9 0000 0000 	jsr 0 <ex_open>
  b6:	2600           	movel %d0,%d3
  b8:	2d79 0000 0000 	movel 0 <ex_open>,%fp@(-4)
  be:	fffc 
  c0:	42a7           	clrl %sp@-
  c2:	2f00           	movel %d0,%sp@-
  c4:	486e ffa4      	pea %fp@(-92)
  c8:	4eb9 0000 0000 	jsr 0 <ex_open>
  ce:	4fef 0010      	lea %sp@(16),%sp
  d2:	4a80           	tstl %d0
  d4:	6752           	beqs 128 <ex_open+0x128>
  d6:	2079 0000 0000 	moveal 0 <ex_open>,%a0
  dc:	202e ffa8      	movel %fp@(-88),%d0
  e0:	9083           	subl %d3,%d0
  e2:	2140 0020      	movel %d0,%a0@(32)
  e6:	2f2e ffa4      	movel %fp@(-92),%sp@-
  ea:	4eb9 0000 0000 	jsr 0 <ex_open>
  f0:	2f03           	movel %d3,%sp@-
  f2:	4eb9 0000 0000 	jsr 0 <ex_open>
  f8:	508f           	addql #8,%sp
  fa:	2613           	movel %a3@,%d3
  fc:	2f03           	movel %d3,%sp@-
  fe:	4eb9 0000 0000 	jsr 0 <ex_open>
 104:	588f           	addql #4,%sp
 106:	d680           	addl %d0,%d3
 108:	2683           	movel %d3,%a3@
 10a:	4eb9 0000 0000 	jsr 0 <ex_open>
 110:	277c 0000 021d 	movel #541,%a3@(20)
 116:	0014 
 118:	42a7           	clrl %sp@-
 11a:	2f0b           	movel %a3,%sp@-
 11c:	4eb9 0000 0000 	jsr 0 <ex_open>
 122:	508f           	addql #8,%sp
 124:	6000 ff3a      	braw 60 <ex_open+0x60>
 128:	4879 0000 0000 	pea 0 <ex_open>
 12e:	4eb9 0000 0000 	jsr 0 <ex_open>
 134:	588f           	addql #4,%sp
 136:	2f2e ffa4      	movel %fp@(-92),%sp@-
 13a:	4eb9 0000 0000 	jsr 0 <ex_open>
 140:	2f03           	movel %d3,%sp@-
 142:	4eb9 0000 0000 	jsr 0 <ex_open>
 148:	508f           	addql #8,%sp
 14a:	60ae           	bras fa <ex_open+0xfa>

Disassembly of section .text.ex_find:

00000000 <ex_find>:
   0:	518f           	subql #8,%sp
   2:	48e7 1e1c      	moveml %d3-%d6/%a3-%a5,%sp@-
   6:	266f 0028      	moveal %sp@(40),%a3
   a:	2f2b 0020      	movel %a3@(32),%sp@-
   e:	4eb9 0000 0000 	jsr 0 <ex_find>
  14:	588f           	addql #4,%sp
  16:	4a80           	tstl %d0
  18:	6608           	bnes 22 <ex_find+0x22>
  1a:	4cdf 3878      	moveml %sp@+,%d3-%d6/%a3-%a5
  1e:	508f           	addql #8,%sp
  20:	4e75           	rts
  22:	42af 001c      	clrl %sp@(28)
  26:	42af 0020      	clrl %sp@(32)
  2a:	4eb9 0000 0000 	jsr 0 <ex_find>
  30:	2040           	moveal %d0,%a0
  32:	4a10           	tstb %a0@
  34:	676c           	beqs a2 <ex_find+0xa2>
  36:	4aab 0024      	tstl %a3@(36)
  3a:	6f46           	bles 82 <ex_find+0x82>
  3c:	282b 002c      	movel %a3@(44),%d4
  40:	2613           	movel %a3@,%d3
  42:	2f03           	movel %d3,%sp@-
  44:	4eb9 0000 0000 	jsr 0 <ex_find>
  4a:	2e84           	movel %d4,%sp@
  4c:	2f00           	movel %d0,%sp@-
  4e:	2f03           	movel %d3,%sp@-
  50:	4eb9 0000 0000 	jsr 0 <ex_find>
  56:	2600           	movel %d0,%d3
  58:	4fef 000c      	lea %sp@(12),%sp
  5c:	4a83           	tstl %d3
  5e:	67ba           	beqs 1a <ex_find+0x1a>
  60:	4bf9 0000 0000 	lea 0 <ex_find>,%a5
  66:	2683           	movel %d3,%a3@
  68:	42a7           	clrl %sp@-
  6a:	2f0b           	movel %a3,%sp@-
  6c:	4eb9 0000 0000 	jsr 0 <ex_find>
  72:	2f03           	movel %d3,%sp@-
  74:	4e95           	jsr %a5@
  76:	4fef 000c      	lea %sp@(12),%sp
  7a:	4cdf 3878      	moveml %sp@+,%d3-%d6/%a3-%a5
  7e:	508f           	addql #8,%sp
  80:	4e75           	rts
  82:	7801           	moveq #1,%d4
  84:	2613           	movel %a3@,%d3
  86:	2f03           	movel %d3,%sp@-
  88:	4eb9 0000 0000 	jsr 0 <ex_find>
  8e:	2e84           	movel %d4,%sp@
  90:	2f00           	movel %d0,%sp@-
  92:	2f03           	movel %d3,%sp@-
  94:	4eb9 0000 0000 	jsr 0 <ex_find>
  9a:	2600           	movel %d0,%d3
  9c:	4fef 000c      	lea %sp@(12),%sp
  a0:	60ba           	bras 5c <ex_find+0x5c>
  a2:	2613           	movel %a3@,%d3
  a4:	2f03           	movel %d3,%sp@-
  a6:	4eb9 0000 0000 	jsr 0 <ex_find>
  ac:	588f           	addql #4,%sp
  ae:	7c20           	moveq #32,%d6
  b0:	dc8f           	addl %sp,%d6
  b2:	2f06           	movel %d6,%sp@-
  b4:	7a20           	moveq #32,%d5
  b6:	da8f           	addl %sp,%d5
  b8:	2f05           	movel %d5,%sp@-
  ba:	2079 0000 0000 	moveal 0 <ex_find>,%a0
  c0:	2f28 005c      	movel %a0@(92),%sp@-
  c4:	4878 0001      	pea 1 <ex_find+0x1>
  c8:	4878 0001      	pea 1 <ex_find+0x1>
  cc:	2f00           	movel %d0,%sp@-
  ce:	2f03           	movel %d3,%sp@-
  d0:	49f9 0000 0000 	lea 0 <ex_find>,%a4
  d6:	4e94           	jsr %a4@
  d8:	2600           	movel %d0,%d3
  da:	4fef 001c      	lea %sp@(28),%sp
  de:	4aab 0024      	tstl %a3@(36)
  e2:	6f5a           	bles 13e <ex_find+0x13e>
  e4:	282b 002c      	movel %a3@(44),%d4
  e8:	4a80           	tstl %d0
  ea:	6772           	beqs 15e <ex_find+0x15e>
  ec:	5384           	subql #1,%d4
  ee:	4a84           	tstl %d4
  f0:	6f00 008e      	blew 180 <ex_find+0x180>
  f4:	4bf9 0000 0000 	lea 0 <ex_find>,%a5
  fa:	2f03           	movel %d3,%sp@-
  fc:	4e95           	jsr %a5@
  fe:	2f06           	movel %d6,%sp@-
 100:	2f05           	movel %d5,%sp@-
 102:	2079 0000 0000 	moveal 0 <ex_find>,%a0
 108:	2f28 005c      	movel %a0@(92),%sp@-
 10c:	42a7           	clrl %sp@-
 10e:	4878 0001      	pea 1 <ex_find+0x1>
 112:	42a7           	clrl %sp@-
 114:	42a7           	clrl %sp@-
 116:	4e94           	jsr %a4@
 118:	2600           	movel %d0,%d3
 11a:	4fef 0020      	lea %sp@(32),%sp
 11e:	6704           	beqs 124 <ex_find+0x124>
 120:	5384           	subql #1,%d4
 122:	66d6           	bnes fa <ex_find+0xfa>
 124:	2f2f 001c      	movel %sp@(28),%sp@-
 128:	4e95           	jsr %a5@
 12a:	42af 0020      	clrl %sp@(32)
 12e:	2f2f 0024      	movel %sp@(36),%sp@-
 132:	4eb9 0000 0000 	jsr 0 <ex_find>
 138:	508f           	addql #8,%sp
 13a:	6000 ff20      	braw 5c <ex_find+0x5c>
 13e:	4bf9 0000 0000 	lea 0 <ex_find>,%a5
 144:	2f2f 001c      	movel %sp@(28),%sp@-
 148:	4e95           	jsr %a5@
 14a:	42af 0020      	clrl %sp@(32)
 14e:	2f2f 0024      	movel %sp@(36),%sp@-
 152:	4eb9 0000 0000 	jsr 0 <ex_find>
 158:	508f           	addql #8,%sp
 15a:	6000 ff00      	braw 5c <ex_find+0x5c>
 15e:	2f2f 001c      	movel %sp@(28),%sp@-
 162:	4eb9 0000 0000 	jsr 0 <ex_find>
 168:	42af 0020      	clrl %sp@(32)
 16c:	2f2f 0024      	movel %sp@(36),%sp@-
 170:	4eb9 0000 0000 	jsr 0 <ex_find>
 176:	508f           	addql #8,%sp
 178:	4cdf 3878      	moveml %sp@+,%d3-%d6/%a3-%a5
 17c:	508f           	addql #8,%sp
 17e:	4e75           	rts
 180:	2f2f 001c      	movel %sp@(28),%sp@-
 184:	4bf9 0000 0000 	lea 0 <ex_find>,%a5
 18a:	4e95           	jsr %a5@
 18c:	42af 0020      	clrl %sp@(32)
 190:	2f2f 0024      	movel %sp@(36),%sp@-
 194:	4eb9 0000 0000 	jsr 0 <ex_find>
 19a:	508f           	addql #8,%sp
 19c:	2683           	movel %d3,%a3@
 19e:	42a7           	clrl %sp@-
 1a0:	2f0b           	movel %a3,%sp@-
 1a2:	4eb9 0000 0000 	jsr 0 <ex_find>
 1a8:	2f03           	movel %d3,%sp@-
 1aa:	4e95           	jsr %a5@
 1ac:	4fef 000c      	lea %sp@(12),%sp
 1b0:	6000 fec8      	braw 7a <ex_find+0x7a>

Disassembly of section .text.ex_edit:

00000000 <ex_edit>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	206b 0014      	moveal %a3@(20),%a0
   a:	b0fc 00a0      	cmpaw #160,%a0
   e:	6748           	beqs 58 <ex_edit+0x58>
  10:	2253           	moveal %a3@,%a1
  12:	41e8 ffe8      	lea %a0@(-24),%a0
  16:	7001           	moveq #1,%d0
  18:	b088           	cmpl %a0,%d0
  1a:	6510           	bcss 2c <ex_edit+0x2c>
  1c:	42a7           	clrl %sp@-
  1e:	2f0b           	movel %a3,%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_edit>
  26:	508f           	addql #8,%sp
  28:	265f           	moveal %sp@+,%a3
  2a:	4e75           	rts
  2c:	b2fc 0000      	cmpaw #0,%a1
  30:	6726           	beqs 58 <ex_edit+0x58>
  32:	4a11           	tstb %a1@
  34:	67e6           	beqs 1c <ex_edit+0x1c>
  36:	2079 0000 0000 	moveal 0 <ex_edit>,%a0
  3c:	2068 0060      	moveal %a0@(96),%a0
  40:	b0fc 0000      	cmpaw #0,%a0
  44:	6704           	beqs 4a <ex_edit+0x4a>
  46:	4a10           	tstb %a0@
  48:	662c           	bnes 76 <ex_edit+0x76>
  4a:	2f09           	movel %a1,%sp@-
  4c:	4eb9 0000 0000 	jsr 0 <ex_edit>
  52:	588f           	addql #4,%sp
  54:	4a80           	tstl %d0
  56:	67c4           	beqs 1c <ex_edit+0x1c>
  58:	2f2b 0020      	movel %a3@(32),%sp@-
  5c:	4eb9 0000 0000 	jsr 0 <ex_edit>
  62:	588f           	addql #4,%sp
  64:	4a80           	tstl %d0
  66:	67c0           	beqs 28 <ex_edit+0x28>
  68:	42a7           	clrl %sp@-
  6a:	2f0b           	movel %a3,%sp@-
  6c:	4eb9 0000 0000 	jsr 0 <ex_edit>
  72:	508f           	addql #8,%sp
  74:	60b2           	bras 28 <ex_edit+0x28>
  76:	2f08           	movel %a0,%sp@-
  78:	2f09           	movel %a1,%sp@-
  7a:	4eb9 0000 0000 	jsr 0 <ex_edit>
  80:	508f           	addql #8,%sp
  82:	4a80           	tstl %d0
  84:	66d2           	bnes 58 <ex_edit+0x58>
  86:	42a7           	clrl %sp@-
  88:	2f0b           	movel %a3,%sp@-
  8a:	4eb9 0000 0000 	jsr 0 <ex_edit>
  90:	508f           	addql #8,%sp
  92:	6094           	bras 28 <ex_edit+0x28>

Disassembly of section .text.ex_splitview:

00000000 <ex_splitview>:
   0:	4e56 fff8      	linkw %fp,#-8
   4:	48e7 1e18      	moveml %d3-%d6/%a3-%a4,%sp@-
   8:	266e 0008      	moveal %fp@(8),%a3
   c:	2879 0000 0000 	moveal 0 <ex_splitview>,%a4
  12:	202b 0014      	movel %a3@(20),%d0
  16:	2200           	movel %d0,%d1
  18:	0681 ffff fe1c 	addil #-484,%d1
  1e:	7401           	moveq #1,%d2
  20:	b481           	cmpl %d1,%d2
  22:	6400 0198      	bccw 1bc <ex_splitview+0x1bc>
  26:	0c80 0000 01ea 	cmpil #490,%d0
  2c:	57c3           	seq %d3
  2e:	4883           	extw %d3
  30:	48c3           	extl %d3
  32:	4483           	negl %d3
  34:	4878 0001      	pea 1 <ex_splitview+0x1>
  38:	4eb9 0000 0000 	jsr 0 <ex_splitview>
  3e:	2800           	movel %d0,%d4
  40:	588f           	addql #4,%sp
  42:	670a           	beqs 4e <ex_splitview+0x4e>
  44:	4cee 1878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a4
  4a:	4e5e           	unlk %fp
  4c:	4e75           	rts
  4e:	2f39 0000 0000 	movel 0 <ex_splitview>,%sp@-
  54:	4eb9 0000 0000 	jsr 0 <ex_splitview>
  5a:	588f           	addql #4,%sp
  5c:	4a80           	tstl %d0
  5e:	6700 0092      	beqw f2 <ex_splitview+0xf2>
  62:	202b 0014      	movel %a3@(20),%d0
  66:	4ab9 0000 0000 	tstl 0 <ex_splitview>
  6c:	6600 0088      	bnew f6 <ex_splitview+0xf6>
  70:	0c80 0000 01c0 	cmpil #448,%d0
  76:	6700 01de      	beqw 256 <ex_splitview+0x256>
  7a:	0c80 0000 022a 	cmpil #554,%d0
  80:	6674           	bnes f6 <ex_splitview+0xf6>
  82:	277c 0000 0228 	movel #552,%a3@(20)
  88:	0014 
  8a:	7a00           	moveq #0,%d5
  8c:	4a83           	tstl %d3
  8e:	6600 0132      	bnew 1c2 <ex_splitview+0x1c2>
  92:	206b 0008      	moveal %a3@(8),%a0
  96:	0c10 0076      	cmpib #118,%a0@
  9a:	57c1           	seq %d1
  9c:	4881           	extw %d1
  9e:	48c1           	extl %d1
  a0:	4481           	negl %d1
  a2:	d281           	addl %d1,%d1
  a4:	4aab 0024      	tstl %a3@(36)
  a8:	6f04           	bles ae <ex_splitview+0xae>
  aa:	282b 002c      	movel %a3@(44),%d4
  ae:	2f01           	movel %d1,%sp@-
  b0:	2f04           	movel %d4,%sp@-
  b2:	4eb9 0000 0000 	jsr 0 <ex_splitview>
  b8:	508f           	addql #8,%sp
  ba:	4a80           	tstl %d0
  bc:	6722           	beqs e0 <ex_splitview+0xe0>
  be:	2053           	moveal %a3@,%a0
  c0:	4a10           	tstb %a0@
  c2:	6700 01a0      	beqw 264 <ex_splitview+0x264>
  c6:	2079 0000 0000 	moveal 0 <ex_splitview>,%a0
  cc:	42a8 03ea      	clrl %a0@(1002)
  d0:	42a8 0406      	clrl %a0@(1030)
  d4:	2f0c           	movel %a4,%sp@-
  d6:	2f0b           	movel %a3,%sp@-
  d8:	4eb9 0000 0000 	jsr 0 <ex_splitview>
  de:	508f           	addql #8,%sp
  e0:	2d45 0008      	movel %d5,%fp@(8)
  e4:	4cee 1878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a4
  ea:	4e5e           	unlk %fp
  ec:	4ef9 0000 0000 	jmp 0 <ex_splitview>
  f2:	202b 0014      	movel %a3@(20),%d0
  f6:	0c80 0000 01ae 	cmpil #430,%d0
  fc:	6776           	beqs 174 <ex_splitview+0x174>
  fe:	0c80 0000 01e5 	cmpil #485,%d0
 104:	676e           	beqs 174 <ex_splitview+0x174>
 106:	7a00           	moveq #0,%d5
 108:	4a83           	tstl %d3
 10a:	6786           	beqs 92 <ex_splitview+0x92>
 10c:	2039 0000 0000 	movel 0 <ex_splitview>,%d0
 112:	6700 00ae      	beqw 1c2 <ex_splitview+0x1c2>
 116:	2f00           	movel %d0,%sp@-
 118:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 11e:	588f           	addql #4,%sp
 120:	4a80           	tstl %d0
 122:	67bc           	beqs e0 <ex_splitview+0xe0>
 124:	2f0c           	movel %a4,%sp@-
 126:	2f0b           	movel %a3,%sp@-
 128:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 12e:	508f           	addql #8,%sp
 130:	b9f9 0000 0000 	cmpal 0 <ex_splitview>,%a4
 136:	67a8           	beqs e0 <ex_splitview+0xe0>
 138:	2f0c           	movel %a4,%sp@-
 13a:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 140:	588f           	addql #4,%sp
 142:	4a80           	tstl %d0
 144:	679a           	beqs e0 <ex_splitview+0xe0>
 146:	2079 0000 0000 	moveal 0 <ex_splitview>,%a0
 14c:	b1ec 0004      	cmpal %a4@(4),%a0
 150:	678e           	beqs e0 <ex_splitview+0xe0>
 152:	0839 0000 0000 	btst #0,0 <ex_splitview>
 158:	0000 
 15a:	6684           	bnes e0 <ex_splitview+0xe0>
 15c:	2968 006e 0314 	movel %a0@(110),%a4@(788)
 162:	2d45 0008      	movel %d5,%fp@(8)
 166:	4cee 1878 ffe0 	moveml %fp@(-32),%d3-%d6/%a3-%a4
 16c:	4e5e           	unlk %fp
 16e:	4ef9 0000 0000 	jmp 0 <ex_splitview>
 174:	42ae fff8      	clrl %fp@(-8)
 178:	42ae fffc      	clrl %fp@(-4)
 17c:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 182:	2040           	moveal %d0,%a0
 184:	4a10           	tstb %a0@
 186:	675c           	beqs 1e4 <ex_splitview+0x1e4>
 188:	4aab 0024      	tstl %a3@(36)
 18c:	6f00 00a6      	blew 234 <ex_splitview+0x234>
 190:	2c2b 002c      	movel %a3@(44),%d6
 194:	2a13           	movel %a3@,%d5
 196:	2f05           	movel %d5,%sp@-
 198:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 19e:	2e86           	movel %d6,%sp@
 1a0:	2f00           	movel %d0,%sp@-
 1a2:	2f05           	movel %d5,%sp@-
 1a4:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 1aa:	2a00           	movel %d0,%d5
 1ac:	4fef 000c      	lea %sp@(12),%sp
 1b0:	4a85           	tstl %d5
 1b2:	6700 ff2c      	beqw e0 <ex_splitview+0xe0>
 1b6:	2685           	movel %d5,%a3@
 1b8:	6000 ff4e      	braw 108 <ex_splitview+0x108>
 1bc:	7601           	moveq #1,%d3
 1be:	6000 fe74      	braw 34 <ex_splitview+0x34>
 1c2:	202b 0024      	movel %a3@(36),%d0
 1c6:	6700 ff4e      	beqw 116 <ex_splitview+0x116>
 1ca:	202b 002c      	movel %a3@(44),%d0
 1ce:	5280           	addql #1,%d0
 1d0:	2f00           	movel %d0,%sp@-
 1d2:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 1d8:	588f           	addql #4,%sp
 1da:	4a80           	tstl %d0
 1dc:	6700 ff02      	beqw e0 <ex_splitview+0xe0>
 1e0:	6000 ff42      	braw 124 <ex_splitview+0x124>
 1e4:	2a13           	movel %a3@,%d5
 1e6:	2f05           	movel %d5,%sp@-
 1e8:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 1ee:	588f           	addql #4,%sp
 1f0:	486e fffc      	pea %fp@(-4)
 1f4:	486e fff8      	pea %fp@(-8)
 1f8:	2079 0000 0000 	moveal 0 <ex_splitview>,%a0
 1fe:	2f28 005c      	movel %a0@(92),%sp@-
 202:	4878 0001      	pea 1 <ex_splitview+0x1>
 206:	4878 0001      	pea 1 <ex_splitview+0x1>
 20a:	2f00           	movel %d0,%sp@-
 20c:	2f05           	movel %d5,%sp@-
 20e:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 214:	2a00           	movel %d0,%d5
 216:	2f2e fff8      	movel %fp@(-8),%sp@-
 21a:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 220:	4fef 001c      	lea %sp@(28),%sp
 224:	2eae fffc      	movel %fp@(-4),%sp@
 228:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 22e:	588f           	addql #4,%sp
 230:	6000 ff7e      	braw 1b0 <ex_splitview+0x1b0>
 234:	7c01           	moveq #1,%d6
 236:	2a13           	movel %a3@,%d5
 238:	2f05           	movel %d5,%sp@-
 23a:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 240:	2e86           	movel %d6,%sp@
 242:	2f00           	movel %d0,%sp@-
 244:	2f05           	movel %d5,%sp@-
 246:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 24c:	2a00           	movel %d0,%d5
 24e:	4fef 000c      	lea %sp@(12),%sp
 252:	6000 ff5c      	braw 1b0 <ex_splitview+0x1b0>
 256:	277c 0000 013a 	movel #314,%a3@(20)
 25c:	0014 
 25e:	7a00           	moveq #0,%d5
 260:	6000 fea6      	braw 108 <ex_splitview+0x108>
 264:	42a7           	clrl %sp@-
 266:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 26c:	588f           	addql #4,%sp
 26e:	2f0c           	movel %a4,%sp@-
 270:	2f0b           	movel %a3,%sp@-
 272:	4eb9 0000 0000 	jsr 0 <ex_splitview>
 278:	508f           	addql #8,%sp
 27a:	6000 fe64      	braw e0 <ex_splitview+0xe0>

Disassembly of section .text.tabpage_new:

00000000 <tabpage_new>:
   0:	4e56 ff84      	linkw %fp,#-124
   4:	4878 0078      	pea 78 <tabpage_new+0x78>
   8:	42a7           	clrl %sp@-
   a:	486e ff88      	pea %fp@(-120)
   e:	4eb9 0000 0000 	jsr 0 <tabpage_new>
  14:	2d7c 0000 01ea 	movel #490,%fp@(-104)
  1a:	ff98 
  1c:	2d7c 0000 0000 	movel #0,%fp@(-116)
  22:	ff8c 
  24:	2d7c 0000 0000 	movel #0,%fp@(-124)
  2a:	ff84 
  2c:	486e ff84      	pea %fp@(-124)
  30:	4eb9 0000 0000 	jsr 0 <tabpage_new>
  36:	4fef 0010      	lea %sp@(16),%sp
  3a:	4e5e           	unlk %fp
  3c:	4e75           	rts

Disassembly of section .text.ex_bmodified:

00000000 <ex_bmodified>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2f2b 002c      	movel %a3@(44),%sp@-
   a:	4878 0001      	pea 1 <ex_bmodified+0x1>
   e:	4878 0003      	pea 3 <ex_bmodified+0x3>
  12:	2f0b           	movel %a3,%sp@-
  14:	4eb9 0000 0000 	jsr 0 <ex_bmodified>
  1a:	202b 0038      	movel %a3@(56),%d0
  1e:	4fef 0010      	lea %sp@(16),%sp
  22:	6714           	beqs 38 <ex_bmodified+0x38>
  24:	4878 004b      	pea 4b <ex_bmodified+0x4b>
  28:	42a7           	clrl %sp@-
  2a:	42a7           	clrl %sp@-
  2c:	2f00           	movel %d0,%sp@-
  2e:	4eb9 0000 0000 	jsr 0 <ex_bmodified>
  34:	4fef 0010      	lea %sp@(16),%sp
  38:	265f           	moveal %sp@+,%a3
  3a:	4e75           	rts

Disassembly of section .text.ex_bprevious:

00000000 <ex_bprevious>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4878 0001      	pea 1 <ex_bprevious+0x1>
   a:	4eb9 0000 0000 	jsr 0 <ex_bprevious>
  10:	588f           	addql #4,%sp
  12:	4a80           	tstl %d0
  14:	6704           	beqs 1a <ex_bprevious+0x1a>
  16:	265f           	moveal %sp@+,%a3
  18:	4e75           	rts
  1a:	2f2b 002c      	movel %a3@(44),%sp@-
  1e:	4878 ffff      	pea ffffffff <ex_bprevious+0xffffffff>
  22:	42a7           	clrl %sp@-
  24:	2f0b           	movel %a3,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <ex_bprevious>
  2c:	202b 0038      	movel %a3@(56),%d0
  30:	4fef 0010      	lea %sp@(16),%sp
  34:	67e0           	beqs 16 <ex_bprevious+0x16>
  36:	4878 004b      	pea 4b <ex_bprevious+0x4b>
  3a:	42a7           	clrl %sp@-
  3c:	42a7           	clrl %sp@-
  3e:	2f00           	movel %d0,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <ex_bprevious>
  46:	4fef 0010      	lea %sp@(16),%sp
  4a:	265f           	moveal %sp@+,%a3
  4c:	4e75           	rts

Disassembly of section .text.ex_brewind:

00000000 <ex_brewind>:
   0:	4878 0001      	pea 1 <ex_brewind+0x1>
   4:	4eb9 0000 0000 	jsr 0 <ex_brewind>
   a:	588f           	addql #4,%sp
   c:	4a80           	tstl %d0
   e:	6702           	beqs 12 <ex_brewind+0x12>
  10:	4e75           	rts
  12:	42a7           	clrl %sp@-
  14:	4878 0001      	pea 1 <ex_brewind+0x1>
  18:	4878 0001      	pea 1 <ex_brewind+0x1>
  1c:	2f2f 0010      	movel %sp@(16),%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_brewind>
  26:	206f 0014      	moveal %sp@(20),%a0
  2a:	2028 0038      	movel %a0@(56),%d0
  2e:	4fef 0010      	lea %sp@(16),%sp
  32:	67dc           	beqs 10 <ex_brewind+0x10>
  34:	4878 004b      	pea 4b <ex_brewind+0x4b>
  38:	42a7           	clrl %sp@-
  3a:	42a7           	clrl %sp@-
  3c:	2f00           	movel %d0,%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_brewind>
  44:	4fef 0010      	lea %sp@(16),%sp
  48:	4e75           	rts

Disassembly of section .text.ex_blast:

00000000 <ex_blast>:
   0:	4878 0001      	pea 1 <ex_blast+0x1>
   4:	4eb9 0000 0000 	jsr 0 <ex_blast>
   a:	588f           	addql #4,%sp
   c:	4a80           	tstl %d0
   e:	6702           	beqs 12 <ex_blast+0x12>
  10:	4e75           	rts
  12:	42a7           	clrl %sp@-
  14:	4878 ffff      	pea ffffffff <ex_blast+0xffffffff>
  18:	4878 0002      	pea 2 <ex_blast+0x2>
  1c:	2f2f 0010      	movel %sp@(16),%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_blast>
  26:	206f 0014      	moveal %sp@(20),%a0
  2a:	2028 0038      	movel %a0@(56),%d0
  2e:	4fef 0010      	lea %sp@(16),%sp
  32:	67dc           	beqs 10 <ex_blast+0x10>
  34:	4878 004b      	pea 4b <ex_blast+0x4b>
  38:	42a7           	clrl %sp@-
  3a:	42a7           	clrl %sp@-
  3c:	2f00           	movel %d0,%sp@-
  3e:	4eb9 0000 0000 	jsr 0 <ex_blast>
  44:	4fef 0010      	lea %sp@(16),%sp
  48:	4e75           	rts

Disassembly of section .text.ex_bnext:

00000000 <ex_bnext>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	4878 0001      	pea 1 <ex_bnext+0x1>
   a:	4eb9 0000 0000 	jsr 0 <ex_bnext>
  10:	588f           	addql #4,%sp
  12:	4a80           	tstl %d0
  14:	6704           	beqs 1a <ex_bnext+0x1a>
  16:	265f           	moveal %sp@+,%a3
  18:	4e75           	rts
  1a:	2f2b 002c      	movel %a3@(44),%sp@-
  1e:	4878 0001      	pea 1 <ex_bnext+0x1>
  22:	42a7           	clrl %sp@-
  24:	2f0b           	movel %a3,%sp@-
  26:	4eb9 0000 0000 	jsr 0 <ex_bnext>
  2c:	202b 0038      	movel %a3@(56),%d0
  30:	4fef 0010      	lea %sp@(16),%sp
  34:	67e0           	beqs 16 <ex_bnext+0x16>
  36:	4878 004b      	pea 4b <ex_bnext+0x4b>
  3a:	42a7           	clrl %sp@-
  3c:	42a7           	clrl %sp@-
  3e:	2f00           	movel %d0,%sp@-
  40:	4eb9 0000 0000 	jsr 0 <ex_bnext>
  46:	4fef 0010      	lea %sp@(16),%sp
  4a:	265f           	moveal %sp@+,%a3
  4c:	4e75           	rts

Disassembly of section .text.do_exbuffer:

00000000 <do_exbuffer>:
   0:	2f0b           	movel %a3,%sp@-
   2:	266f 0008      	moveal %sp@(8),%a3
   6:	2053           	moveal %a3@,%a0
   8:	4a10           	tstb %a0@
   a:	6652           	bnes 5e <do_exbuffer+0x5e>
   c:	4aab 0024      	tstl %a3@(36)
  10:	6632           	bnes 44 <do_exbuffer+0x44>
  12:	42a7           	clrl %sp@-
  14:	4878 0001      	pea 1 <do_exbuffer+0x1>
  18:	42a7           	clrl %sp@-
  1a:	2f0b           	movel %a3,%sp@-
  1c:	4eb9 0000 0000 	jsr 0 <do_exbuffer>
  22:	4fef 0010      	lea %sp@(16),%sp
  26:	202b 0038      	movel %a3@(56),%d0
  2a:	6714           	beqs 40 <do_exbuffer+0x40>
  2c:	4878 004b      	pea 4b <do_exbuffer+0x4b>
  30:	42a7           	clrl %sp@-
  32:	42a7           	clrl %sp@-
  34:	2f00           	movel %d0,%sp@-
  36:	4eb9 0000 0000 	jsr 0 <do_exbuffer>
  3c:	4fef 0010      	lea %sp@(16),%sp
  40:	265f           	moveal %sp@+,%a3
  42:	4e75           	rts
  44:	2f2b 002c      	movel %a3@(44),%sp@-
  48:	4878 0001      	pea 1 <do_exbuffer+0x1>
  4c:	4878 0001      	pea 1 <do_exbuffer+0x1>
  50:	2f0b           	movel %a3,%sp@-
  52:	4eb9 0000 0000 	jsr 0 <do_exbuffer>
  58:	4fef 0010      	lea %sp@(16),%sp
  5c:	60c8           	bras 26 <do_exbuffer+0x26>
  5e:	2f08           	movel %a0,%sp@-
  60:	4879 0000 0000 	pea 0 <do_exbuffer>
  66:	4878 01e0      	pea 1e0 <do_exbuffer+0x1e0>
  6a:	4879 0000 0000 	pea 0 <do_exbuffer>
  70:	4eb9 0000 0000 	jsr 0 <do_exbuffer>
  76:	277c 0000 0000 	movel #0,%a3@(104)
  7c:	0068 
  7e:	4fef 0010      	lea %sp@(16),%sp
  82:	265f           	moveal %sp@+,%a3
  84:	4e75           	rts

Disassembly of section .text.ex_pbuffer:

00000000 <ex_pbuffer>:
   0:	2f04           	movel %d4,%sp@-
   2:	2f03           	movel %d3,%sp@-
   4:	282f 000c      	movel %sp@(12),%d4
   8:	2639 0000 0000 	movel 0 <ex_pbuffer>,%d3
   e:	4878 0001      	pea 1 <ex_pbuffer+0x1>
  12:	4eb9 0000 0000 	jsr 0 <ex_pbuffer>
  18:	588f           	addql #4,%sp
  1a:	4a80           	tstl %d0
  1c:	6718           	beqs 36 <ex_pbuffer+0x36>
  1e:	2f04           	movel %d4,%sp@-
  20:	4eb9 0000 0000 	jsr 0 <ex_pbuffer>
  26:	588f           	addql #4,%sp
  28:	2f43 000c      	movel %d3,%sp@(12)
  2c:	261f           	movel %sp@+,%d3
  2e:	281f           	movel %sp@+,%d4
  30:	4ef9 0000 0000 	jmp 0 <ex_pbuffer>
  36:	23f9 0000 0000 	movel 0 <ex_pbuffer>,0 <ex_pbuffer>
  3c:	0000 0000 
  40:	42a7           	clrl %sp@-
  42:	4878 0001      	pea 1 <ex_pbuffer+0x1>
  46:	4878 0001      	pea 1 <ex_pbuffer+0x1>
  4a:	4eb9 0000 0000 	jsr 0 <ex_pbuffer>
  50:	4fef 000c      	lea %sp@(12),%sp
  54:	2f04           	movel %d4,%sp@-
  56:	4eb9 0000 0000 	jsr 0 <ex_pbuffer>
  5c:	588f           	addql #4,%sp
  5e:	2f43 000c      	movel %d3,%sp@(12)
  62:	261f           	movel %sp@+,%d3
  64:	281f           	movel %sp@+,%d4
  66:	4ef9 0000 0000 	jmp 0 <ex_pbuffer>

Disassembly of section .text.ex_buffer:

00000000 <ex_buffer>:
   0:	2f03           	movel %d3,%sp@-
   2:	262f 0008      	movel %sp@(8),%d3
   6:	4878 0001      	pea 1 <ex_buffer+0x1>
   a:	4eb9 0000 0000 	jsr 0 <ex_buffer>
  10:	588f           	addql #4,%sp
  12:	4a80           	tstl %d0
  14:	6704           	beqs 1a <ex_buffer+0x1a>
  16:	261f           	movel %sp@+,%d3
  18:	4e75           	rts
  1a:	2f43 0008      	movel %d3,%sp@(8)
  1e:	261f           	movel %sp@+,%d3
  20:	4ef9 0000 0000 	jmp 0 <ex_buffer>

Disassembly of section .text.expand_sfile:

00000000 <expand_sfile>:
   0:	4fef fff4      	lea %sp@(-12),%sp
   4:	48e7 1f1e      	moveml %d3-%d7/%a3-%fp,%sp@-
   8:	262f 0034      	movel %sp@(52),%d3
   c:	2f03           	movel %d3,%sp@-
   e:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  14:	2840           	moveal %d0,%a4
  16:	2e80           	movel %d0,%sp@
  18:	2f03           	movel %d3,%sp@-
  1a:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  20:	2c40           	moveal %d0,%fp
  22:	508f           	addql #8,%sp
  24:	4a80           	tstl %d0
  26:	6700 0108      	beqw 130 <expand_sfile+0x130>
  2a:	2a00           	movel %d0,%d5
  2c:	4a16           	tstb %fp@
  2e:	6726           	beqs 56 <expand_sfile+0x56>
  30:	4bf9 0000 0000 	lea 0 <expand_sfile>,%a5
  36:	7e2c           	moveq #44,%d7
  38:	de8f           	addl %sp,%d7
  3a:	4878 0007      	pea 7 <expand_sfile+0x7>
  3e:	4879 0000 0000 	pea 0 <expand_sfile>
  44:	2f0e           	movel %fp,%sp@-
  46:	4e95           	jsr %a5@
  48:	4fef 000c      	lea %sp@(12),%sp
  4c:	4a80           	tstl %d0
  4e:	6712           	beqs 62 <expand_sfile+0x62>
  50:	528e           	addql #1,%fp
  52:	4a16           	tstb %fp@
  54:	66e4           	bnes 3a <expand_sfile+0x3a>
  56:	2005           	movel %d5,%d0
  58:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
  5c:	4fef 000c      	lea %sp@(12),%sp
  60:	4e75           	rts
  62:	4878 0001      	pea 1 <expand_sfile+0x1>
  66:	42a7           	clrl %sp@-
  68:	486f 0030      	pea %sp@(48)
  6c:	42a7           	clrl %sp@-
  6e:	2f07           	movel %d7,%sp@-
  70:	2f05           	movel %d5,%sp@-
  72:	2f0e           	movel %fp,%sp@-
  74:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  7a:	2600           	movel %d0,%d3
  7c:	226f 0044      	moveal %sp@(68),%a1
  80:	4fef 001c      	lea %sp@(28),%sp
  84:	b2fc 0000      	cmpaw #0,%a1
  88:	6600 0098      	bnew 122 <expand_sfile+0x122>
  8c:	2c2f 002c      	movel %sp@(44),%d6
  90:	4a80           	tstl %d0
  92:	6700 0082      	beqw 116 <expand_sfile+0x116>
  96:	2f00           	movel %d0,%sp@-
  98:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  9e:	588f           	addql #4,%sp
  a0:	2800           	movel %d0,%d4
  a2:	99c6           	subal %d6,%a4
  a4:	d9c0           	addal %d0,%a4
  a6:	486c 0001      	pea %a4@(1)
  aa:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  b0:	2640           	moveal %d0,%a3
  b2:	588f           	addql #4,%sp
  b4:	4a80           	tstl %d0
  b6:	6700 009c      	beqw 154 <expand_sfile+0x154>
  ba:	2c0e           	movel %fp,%d6
  bc:	9c85           	subl %d5,%d6
  be:	2f06           	movel %d6,%sp@-
  c0:	2f05           	movel %d5,%sp@-
  c2:	2f00           	movel %d0,%sp@-
  c4:	4eb9 0000 0000 	jsr 0 <expand_sfile>
  ca:	2f03           	movel %d3,%sp@-
  cc:	4873 6800      	pea %a3@(0,%d6:l)
  d0:	43f9 0000 0000 	lea 0 <expand_sfile>,%a1
  d6:	2f49 0038      	movel %a1,%sp@(56)
  da:	4e91           	jsr %a1@
  dc:	200e           	movel %fp,%d0
  de:	d0af 0040      	addl %sp@(64),%d0
  e2:	d886           	addl %d6,%d4
  e4:	4df3 4800      	lea %a3@(0,%d4:l),%fp
  e8:	2f00           	movel %d0,%sp@-
  ea:	2f0e           	movel %fp,%sp@-
  ec:	226f 0040      	moveal %sp@(64),%a1
  f0:	4e91           	jsr %a1@
  f2:	2f03           	movel %d3,%sp@-
  f4:	263c 0000 0000 	movel #0,%d3
  fa:	2043           	moveal %d3,%a0
  fc:	4e90           	jsr %a0@
  fe:	4fef 001c      	lea %sp@(28),%sp
 102:	2e85           	movel %d5,%sp@
 104:	2043           	moveal %d3,%a0
 106:	4e90           	jsr %a0@
 108:	588f           	addql #4,%sp
 10a:	2a0b           	movel %a3,%d5
 10c:	4a16           	tstb %fp@
 10e:	6600 ff2a      	bnew 3a <expand_sfile+0x3a>
 112:	6000 ff42      	braw 56 <expand_sfile+0x56>
 116:	ddc6           	addal %d6,%fp
 118:	4a16           	tstb %fp@
 11a:	6600 ff1e      	bnew 3a <expand_sfile+0x3a>
 11e:	6000 ff36      	braw 56 <expand_sfile+0x56>
 122:	4a11           	tstb %a1@
 124:	6618           	bnes 13e <expand_sfile+0x13e>
 126:	2f05           	movel %d5,%sp@-
 128:	4eb9 0000 0000 	jsr 0 <expand_sfile>
 12e:	588f           	addql #4,%sp
 130:	7a00           	moveq #0,%d5
 132:	2005           	movel %d5,%d0
 134:	4cdf 78f8      	moveml %sp@+,%d3-%d7/%a3-%fp
 138:	4fef 000c      	lea %sp@(12),%sp
 13c:	4e75           	rts
 13e:	2f09           	movel %a1,%sp@-
 140:	4eb9 0000 0000 	jsr 0 <expand_sfile>
 146:	588f           	addql #4,%sp
 148:	2f05           	movel %d5,%sp@-
 14a:	4eb9 0000 0000 	jsr 0 <expand_sfile>
 150:	588f           	addql #4,%sp
 152:	60dc           	bras 130 <expand_sfile+0x130>
 154:	2f03           	movel %d3,%sp@-
 156:	47f9 0000 0000 	lea 0 <expand_sfile>,%a3
 15c:	4e93           	jsr %a3@
 15e:	2f05           	movel %d5,%sp@-
 160:	4e93           	jsr %a3@
 162:	508f           	addql #8,%sp
 164:	7a00           	moveq #0,%d5
 166:	60ca           	bras 132 <expand_sfile+0x132>

Disassembly of section .text.dialog_msg:

00000000 <dialog_msg>:
   0:	202f 000c      	movel %sp@(12),%d0
   4:	671a           	beqs 20 <dialog_msg+0x20>
   6:	2f00           	movel %d0,%sp@-
   8:	2f2f 000c      	movel %sp@(12),%sp@-
   c:	4878 03e8      	pea 3e8 <dialog_msg+0x3e8>
  10:	2f2f 0010      	movel %sp@(16),%sp@-
  14:	4eb9 0000 0000 	jsr 0 <dialog_msg>
  1a:	4fef 0010      	lea %sp@(16),%sp
  1e:	4e75           	rts
  20:	203c 0000 0000 	movel #0,%d0
  26:	2f00           	movel %d0,%sp@-
  28:	2f2f 000c      	movel %sp@(12),%sp@-
  2c:	4878 03e8      	pea 3e8 <dialog_msg+0x3e8>
  30:	2f2f 0010      	movel %sp@(16),%sp@-
  34:	4eb9 0000 0000 	jsr 0 <dialog_msg>
  3a:	4fef 0010      	lea %sp@(16),%sp
  3e:	4e75           	rts

Disassembly of section .text.set_no_hlsearch:

00000000 <set_no_hlsearch>:
   0:	202f 0004      	movel %sp@(4),%d0
   4:	23c0 0000 0000 	movel %d0,0 <set_no_hlsearch>
   a:	662a           	bnes 36 <set_no_hlsearch+0x36>
   c:	4ab9 0000 0000 	tstl 0 <set_no_hlsearch>
  12:	56c0           	sne %d0
  14:	1200           	moveb %d0,%d1
  16:	4881           	extw %d1
  18:	48c1           	extl %d1
  1a:	2001           	movel %d1,%d0
  1c:	5bc0           	smi %d0
  1e:	4481           	negl %d1
  20:	4080           	negxl %d0
  22:	2f01           	movel %d1,%sp@-
  24:	2f00           	movel %d0,%sp@-
  26:	4878 0038      	pea 38 <set_no_hlsearch+0x38>
  2a:	4eb9 0000 0000 	jsr 0 <set_no_hlsearch>
  30:	4fef 000c      	lea %sp@(12),%sp
  34:	4e75           	rts
  36:	4280           	clrl %d0
  38:	4281           	clrl %d1
  3a:	2f01           	movel %d1,%sp@-
  3c:	2f00           	movel %d0,%sp@-
  3e:	4878 0038      	pea 38 <set_no_hlsearch+0x38>
  42:	4eb9 0000 0000 	jsr 0 <set_no_hlsearch>
  48:	4fef 000c      	lea %sp@(12),%sp
  4c:	4e75           	rts

Disassembly of section .text.is_loclist_cmd:

00000000 <is_loclist_cmd>:
   0:	222f 0004      	movel %sp@(4),%d1
   4:	0c81 0000 0257 	cmpil #599,%d1
   a:	6224           	bhis 30 <is_loclist_cmd+0x30>
   c:	2001           	movel %d1,%d0
   e:	d081           	addl %d1,%d0
  10:	d080           	addl %d0,%d0
  12:	d081           	addl %d1,%d0
  14:	d080           	addl %d0,%d0
  16:	d080           	addl %d0,%d0
  18:	41f9 0000 0000 	lea 0 <is_loclist_cmd>,%a0
  1e:	2070 0800      	moveal %a0@(0,%d0:l),%a0
  22:	0c10 006c      	cmpib #108,%a0@
  26:	57c0           	seq %d0
  28:	4880           	extw %d0
  2a:	48c0           	extl %d0
  2c:	4480           	negl %d0
  2e:	4e75           	rts
  30:	7000           	moveq #0,%d0
  32:	4e75           	rts

Disassembly of section .text.get_pressedreturn:

00000000 <get_pressedreturn>:
   0:	2039 0000 0000 	movel 0 <get_pressedreturn>,%d0
   6:	4e75           	rts

Disassembly of section .text.set_pressedreturn:

00000000 <set_pressedreturn>:
   0:	23ef 0004 0000 	movel %sp@(4),0 <set_pressedreturn>
   6:	0000 
   8:	4e75           	rts
