
1c102_demo.elf:     file format elf32-loongarch
1c102_demo.elf


Disassembly of section .text:

1c000000 <_start>:
_start():
1c000000:	0015000d 	move	$r13,$r0
1c000004:	50002000 	b	32(0x20) # 1c000024 <LoopCopyDataInit>

1c000008 <CopyDataInit>:
CopyDataInit():
1c000008:	143800ef 	lu12i.w	$r15,114695(0x1c007)
1c00000c:	0395b1ef 	ori	$r15,$r15,0x56c
1c000010:	001035f0 	add.w	$r16,$r15,$r13
1c000014:	2880020f 	ld.w	$r15,$r16,0
1c000018:	00103590 	add.w	$r16,$r12,$r13
1c00001c:	2980020f 	st.w	$r15,$r16,0
1c000020:	028011ad 	addi.w	$r13,$r13,4(0x4)

1c000024 <LoopCopyDataInit>:
LoopCopyDataInit():
1c000024:	1500002c 	lu12i.w	$r12,-524287(0x80001)
1c000028:	0380018c 	ori	$r12,$r12,0x0
1c00002c:	1500002f 	lu12i.w	$r15,-524287(0x80001)
1c000030:	038091ef 	ori	$r15,$r15,0x24
1c000034:	0010358e 	add.w	$r14,$r12,$r13
1c000038:	5fffd1cf 	bne	$r14,$r15,-48(0x3ffd0) # 1c000008 <CopyDataInit>
1c00003c:	1500000c 	lu12i.w	$r12,-524288(0x80000)
1c000040:	0380018c 	ori	$r12,$r12,0x0
1c000044:	1500000d 	lu12i.w	$r13,-524288(0x80000)
1c000048:	038af1ad 	ori	$r13,$r13,0x2bc
1c00004c:	580011ac 	beq	$r13,$r12,16(0x10) # 1c00005c <cpu_init_start>

1c000050 <LoopFillZerobss>:
LoopFillZerobss():
1c000050:	29800180 	st.w	$r0,$r12,0
1c000054:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c000058:	5ffff9ac 	bne	$r13,$r12,-8(0x3fff8) # 1c000050 <LoopFillZerobss>

1c00005c <cpu_init_start>:
cpu_init_start():
1c00005c:	1438002c 	lu12i.w	$r12,114689(0x1c001)
1c000060:	0400302c 	csrwr	$r12,0xc
1c000064:	0015000c 	move	$r12,$r0
1c000068:	0400102c 	csrwr	$r12,0x4
1c00006c:	1400002c 	lu12i.w	$r12,1(0x1)
1c000070:	03bffd8c 	ori	$r12,$r12,0xfff
1c000074:	0400118c 	csrxchg	$r12,$r12,0x4
1c000078:	15ffe3ec 	lu12i.w	$r12,-225(0xfff1f)
1c00007c:	03bffd8c 	ori	$r12,$r12,0xfff
1c000080:	0406442c 	csrwr	$r12,0x191
1c000084:	14eca06c 	lu12i.w	$r12,484611(0x76503)
1c000088:	0388418c 	ori	$r12,$r12,0x210
1c00008c:	0406402c 	csrwr	$r12,0x190
1c000090:	0380200c 	ori	$r12,$r0,0x8
1c000094:	04000180 	csrxchg	$r0,$r12,0x0
1c000098:	15000023 	lu12i.w	$r3,-524287(0x80001)
1c00009c:	03bdf063 	ori	$r3,$r3,0xf7c
1c0000a0:	54132400 	bl	4900(0x1324) # 1c0013c4 <bsp_init>
1c0000a4:	03400000 	andi	$r0,$r0,0x0
1c0000a8:	4c000020 	jirl	$r0,$r1,0

1c0000ac <cpu_wait>:
cpu_wait():
1c0000ac:	06488000 	idle	0x0
1c0000b0:	4c000020 	jirl	$r0,$r1,0
	...

1c000800 <m4_flash_4k>:
m4_flash_4k():
1c000800:	140007ec 	lu12i.w	$r12,63(0x3f)
1c000804:	03be018c 	ori	$r12,$r12,0xf80
1c000808:	157fcc0d 	lu12i.w	$r13,-262560(0xbfe60)
1c00080c:	0014b08c 	and	$r12,$r4,$r12
1c000810:	038061af 	ori	$r15,$r13,0x18
1c000814:	02804010 	addi.w	$r16,$r0,16(0x10)
1c000818:	1540000e 	lu12i.w	$r14,-393216(0xa0000)
1c00081c:	298001f0 	st.w	$r16,$r15,0
1c000820:	0015398e 	or	$r14,$r12,$r14
1c000824:	298001ae 	st.w	$r14,$r13,0
1c000828:	1480000f 	lu12i.w	$r15,262144(0x40000)
1c00082c:	14b54aae 	lu12i.w	$r14,371285(0x5aa55)
1c000830:	0396a9ce 	ori	$r14,$r14,0x5aa
1c000834:	298001af 	st.w	$r15,$r13,0
1c000838:	15c0000f 	lu12i.w	$r15,-131072(0xe0000)
1c00083c:	2980008e 	st.w	$r14,$r4,0
1c000840:	00153d8c 	or	$r12,$r12,$r15
1c000844:	298001ac 	st.w	$r12,$r13,0
1c000848:	4c000020 	jirl	$r0,$r1,0
	...

1c001000 <DEFAULT_INT_HANDLER>:
DEFAULT_INT_HANDLER():
1c001000:	0400c435 	csrwr	$r21,0x31
1c001004:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c001008:	29bff2ac 	st.w	$r12,$r21,-4(0xffc)
1c00100c:	29bfe2ad 	st.w	$r13,$r21,-8(0xff8)
1c001010:	29bfd2ae 	st.w	$r14,$r21,-12(0xff4)
1c001014:	29bfc2af 	st.w	$r15,$r21,-16(0xff0)
1c001018:	29bfb2b0 	st.w	$r16,$r21,-20(0xfec)
1c00101c:	29bfa2b1 	st.w	$r17,$r21,-24(0xfe8)
1c001020:	29bf92b2 	st.w	$r18,$r21,-28(0xfe4)
1c001024:	29bf82b3 	st.w	$r19,$r21,-32(0xfe0)
1c001028:	29bf72b4 	st.w	$r20,$r21,-36(0xfdc)
1c00102c:	29bed2a4 	st.w	$r4,$r21,-76(0xfb4)
1c001030:	29bec2a5 	st.w	$r5,$r21,-80(0xfb0)
1c001034:	29beb2a6 	st.w	$r6,$r21,-84(0xfac)
1c001038:	29bea2a7 	st.w	$r7,$r21,-88(0xfa8)
1c00103c:	29be92a8 	st.w	$r8,$r21,-92(0xfa4)
1c001040:	29be82a9 	st.w	$r9,$r21,-96(0xfa0)
1c001044:	29be72aa 	st.w	$r10,$r21,-100(0xf9c)
1c001048:	29be62ab 	st.w	$r11,$r21,-104(0xf98)
1c00104c:	29be52a1 	st.w	$r1,$r21,-108(0xf94)
1c001050:	29be42a3 	st.w	$r3,$r21,-112(0xf90)
1c001054:	0400140c 	csrrd	$r12,0x5
1c001058:	036ef18d 	andi	$r13,$r12,0xbbc
1c00105c:	400065a0 	beqz	$r13,100(0x64) # 1c0010c0 <exception_core_check>

1c001060 <exception_pmu>:
exception_pmu():
1c001060:	0340118d 	andi	$r13,$r12,0x4
1c001064:	44002da0 	bnez	$r13,44(0x2c) # 1c001090 <wake_label>
1c001068:	0340218d 	andi	$r13,$r12,0x8
1c00106c:	44002da0 	bnez	$r13,44(0x2c) # 1c001098 <touch_label>
1c001070:	0340418d 	andi	$r13,$r12,0x10
1c001074:	44002da0 	bnez	$r13,44(0x2c) # 1c0010a0 <uart2_label>
1c001078:	0340818d 	andi	$r13,$r12,0x20
1c00107c:	44002da0 	bnez	$r13,44(0x2c) # 1c0010a8 <bcc_label>
1c001080:	0342018d 	andi	$r13,$r12,0x80
1c001084:	44002da0 	bnez	$r13,44(0x2c) # 1c0010b0 <exint_label>
1c001088:	0360018d 	andi	$r13,$r12,0x800
1c00108c:	44002da0 	bnez	$r13,44(0x2c) # 1c0010b8 <timer_label>

1c001090 <wake_label>:
wake_label():
1c001090:	542f0c00 	bl	12044(0x2f0c) # 1c003f9c <TIMER_WAKE_INT>
1c001094:	50003c00 	b	60(0x3c) # 1c0010d0 <exception_exit>

1c001098 <touch_label>:
touch_label():
1c001098:	542f5400 	bl	12116(0x2f54) # 1c003fec <TOUCH>
1c00109c:	50003400 	b	52(0x34) # 1c0010d0 <exception_exit>

1c0010a0 <uart2_label>:
uart2_label():
1c0010a0:	542fe000 	bl	12256(0x2fe0) # 1c004080 <UART2_INT>
1c0010a4:	50002c00 	b	44(0x2c) # 1c0010d0 <exception_exit>

1c0010a8 <bcc_label>:
bcc_label():
1c0010a8:	54301400 	bl	12308(0x3014) # 1c0040bc <BAT_FAIL>
1c0010ac:	50002400 	b	36(0x24) # 1c0010d0 <exception_exit>

1c0010b0 <exint_label>:
exint_label():
1c0010b0:	542e3400 	bl	11828(0x2e34) # 1c003ee4 <ext_handler>
1c0010b4:	50001c00 	b	28(0x1c) # 1c0010d0 <exception_exit>

1c0010b8 <timer_label>:
timer_label():
1c0010b8:	54323c00 	bl	12860(0x323c) # 1c0042f4 <TIMER_HANDLER>
1c0010bc:	50001400 	b	20(0x14) # 1c0010d0 <exception_exit>

1c0010c0 <exception_core_check>:
exception_core_check():
1c0010c0:	0341018d 	andi	$r13,$r12,0x40
1c0010c4:	40000da0 	beqz	$r13,12(0xc) # 1c0010d0 <exception_exit>
1c0010c8:	5430cc00 	bl	12492(0x30cc) # 1c004194 <intc_handler>
1c0010cc:	50000400 	b	4(0x4) # 1c0010d0 <exception_exit>

1c0010d0 <exception_exit>:
exception_exit():
1c0010d0:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c0010d4:	28bff2ac 	ld.w	$r12,$r21,-4(0xffc)
1c0010d8:	28bfe2ad 	ld.w	$r13,$r21,-8(0xff8)
1c0010dc:	28bfd2ae 	ld.w	$r14,$r21,-12(0xff4)
1c0010e0:	28bfc2af 	ld.w	$r15,$r21,-16(0xff0)
1c0010e4:	28bfb2b0 	ld.w	$r16,$r21,-20(0xfec)
1c0010e8:	28bfa2b1 	ld.w	$r17,$r21,-24(0xfe8)
1c0010ec:	28bf92b2 	ld.w	$r18,$r21,-28(0xfe4)
1c0010f0:	28bf82b3 	ld.w	$r19,$r21,-32(0xfe0)
1c0010f4:	28bf72b4 	ld.w	$r20,$r21,-36(0xfdc)
1c0010f8:	28bed2a4 	ld.w	$r4,$r21,-76(0xfb4)
1c0010fc:	28bec2a5 	ld.w	$r5,$r21,-80(0xfb0)
1c001100:	28beb2a6 	ld.w	$r6,$r21,-84(0xfac)
1c001104:	28bea2a7 	ld.w	$r7,$r21,-88(0xfa8)
1c001108:	28be92a8 	ld.w	$r8,$r21,-92(0xfa4)
1c00110c:	28be82a9 	ld.w	$r9,$r21,-96(0xfa0)
1c001110:	28be72aa 	ld.w	$r10,$r21,-100(0xf9c)
1c001114:	28be62ab 	ld.w	$r11,$r21,-104(0xf98)
1c001118:	28be52a1 	ld.w	$r1,$r21,-108(0xf94)
1c00111c:	28be42a3 	ld.w	$r3,$r21,-112(0xf90)
1c001120:	0400c415 	csrrd	$r21,0x31
1c001124:	06483800 	ertn

1c001128 <serial_out>:
serial_out():
1c001128:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c00112c:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c001130:	03408108 	andi	$r8,$r8,0x20
1c001134:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c001128 <serial_out>
1c001138:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c00113c:	29000184 	st.b	$r4,$r12,0
1c001140:	4c000020 	jirl	$r0,$r1,0

1c001144 <outputaddr>:
outputaddr():
1c001144:	02bff063 	addi.w	$r3,$r3,-4(0xffc)
1c001148:	29800061 	st.w	$r1,$r3,0
1c00114c:	1cc80006 	pcaddu12i	$r6,409600(0x64000)
1c001150:	28bae0c6 	ld.w	$r6,$r6,-328(0xeb8)
1c001154:	15e0000d 	lu12i.w	$r13,-65536(0xf0000)
1c001158:	0380200e 	ori	$r14,$r0,0x8
1c00115c:	0380700f 	ori	$r15,$r0,0x1c
1c001160:	03800085 	ori	$r5,$r4,0x0
1c001164:	58002dc0 	beq	$r14,$r0,44(0x2c) # 1c001190 <outputaddr+0x4c>
1c001168:	0014b4ac 	and	$r12,$r5,$r13
1c00116c:	0017bd8c 	srl.w	$r12,$r12,$r15
1c001170:	0010198c 	add.w	$r12,$r12,$r6
1c001174:	2a000190 	ld.bu	$r16,$r12,0
1c001178:	03800204 	ori	$r4,$r16,0x0
1c00117c:	57ffafff 	bl	-84(0xfffffac) # 1c001128 <serial_out>
1c001180:	004491ad 	srli.w	$r13,$r13,0x4
1c001184:	02bff1ef 	addi.w	$r15,$r15,-4(0xffc)
1c001188:	02bffdce 	addi.w	$r14,$r14,-1(0xfff)
1c00118c:	53ffdbff 	b	-40(0xfffffd8) # 1c001164 <outputaddr+0x20>
1c001190:	03802804 	ori	$r4,$r0,0xa
1c001194:	57ff97ff 	bl	-108(0xfffff94) # 1c001128 <serial_out>
1c001198:	28800061 	ld.w	$r1,$r3,0
1c00119c:	02801063 	addi.w	$r3,$r3,4(0x4)
1c0011a0:	4c000020 	jirl	$r0,$r1,0

1c0011a4 <outputstring>:
outputstring():
1c0011a4:	00150089 	move	$r9,$r4
1c0011a8:	2a00012c 	ld.bu	$r12,$r9,0
1c0011ac:	58002580 	beq	$r12,$r0,36(0x24) # 1c0011d0 <outputstring+0x2c>
1c0011b0:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c0011b4:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c0011b8:	03408108 	andi	$r8,$r8,0x20
1c0011bc:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c0011b0 <outputstring+0xc>
1c0011c0:	157fd007 	lu12i.w	$r7,-262528(0xbfe80)
1c0011c4:	290000ec 	st.b	$r12,$r7,0
1c0011c8:	02800529 	addi.w	$r9,$r9,1(0x1)
1c0011cc:	53ffdfff 	b	-36(0xfffffdc) # 1c0011a8 <outputstring+0x4>
1c0011d0:	157fd008 	lu12i.w	$r8,-262528(0xbfe80)
1c0011d4:	2a001508 	ld.bu	$r8,$r8,5(0x5)
1c0011d8:	03410108 	andi	$r8,$r8,0x40
1c0011dc:	43fff51f 	beqz	$r8,-12(0x7ffff4) # 1c0011d0 <outputstring+0x2c>
1c0011e0:	4c000020 	jirl	$r0,$r1,0

1c0011e4 <cpu_sleep>:
cpu_sleep():
1c0011e4:	0400c435 	csrwr	$r21,0x31
1c0011e8:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c0011ec:	29bff2ac 	st.w	$r12,$r21,-4(0xffc)
1c0011f0:	29bfe2ad 	st.w	$r13,$r21,-8(0xff8)
1c0011f4:	29bfd2ae 	st.w	$r14,$r21,-12(0xff4)
1c0011f8:	29bfc2af 	st.w	$r15,$r21,-16(0xff0)
1c0011fc:	29bfb2b0 	st.w	$r16,$r21,-20(0xfec)
1c001200:	29bfa2b1 	st.w	$r17,$r21,-24(0xfe8)
1c001204:	29bf92b2 	st.w	$r18,$r21,-28(0xfe4)
1c001208:	29bf82b3 	st.w	$r19,$r21,-32(0xfe0)
1c00120c:	29bf72b4 	st.w	$r20,$r21,-36(0xfdc)
1c001210:	29bf62b7 	st.w	$r23,$r21,-40(0xfd8)
1c001214:	29bf52b8 	st.w	$r24,$r21,-44(0xfd4)
1c001218:	29bf42b9 	st.w	$r25,$r21,-48(0xfd0)
1c00121c:	29bf32ba 	st.w	$r26,$r21,-52(0xfcc)
1c001220:	29bf22bb 	st.w	$r27,$r21,-56(0xfc8)
1c001224:	29bf12bc 	st.w	$r28,$r21,-60(0xfc4)
1c001228:	29bf02bd 	st.w	$r29,$r21,-64(0xfc0)
1c00122c:	29bef2be 	st.w	$r30,$r21,-68(0xfbc)
1c001230:	29bee2bf 	st.w	$r31,$r21,-72(0xfb8)
1c001234:	29bed2a4 	st.w	$r4,$r21,-76(0xfb4)
1c001238:	29bec2a5 	st.w	$r5,$r21,-80(0xfb0)
1c00123c:	29beb2a6 	st.w	$r6,$r21,-84(0xfac)
1c001240:	29bea2a7 	st.w	$r7,$r21,-88(0xfa8)
1c001244:	29be92a8 	st.w	$r8,$r21,-92(0xfa4)
1c001248:	29be82a9 	st.w	$r9,$r21,-96(0xfa0)
1c00124c:	29be72aa 	st.w	$r10,$r21,-100(0xf9c)
1c001250:	29be62ab 	st.w	$r11,$r21,-104(0xf98)
1c001254:	29be52a1 	st.w	$r1,$r21,-108(0xf94)
1c001258:	29be42a3 	st.w	$r3,$r21,-112(0xf90)
1c00125c:	29be32a2 	st.w	$r2,$r21,-116(0xf8c)
1c001260:	29be22b6 	st.w	$r22,$r21,-120(0xf88)
1c001264:	028002ac 	addi.w	$r12,$r21,0
1c001268:	0400c415 	csrrd	$r21,0x31
1c00126c:	29be1195 	st.w	$r21,$r12,-124(0xf84)
1c001270:	38720000 	dbar	0x0
1c001274:	157fd60d 	lu12i.w	$r13,-262480(0xbfeb0)
1c001278:	2880f1ac 	ld.w	$r12,$r13,60(0x3c)
1c00127c:	0340058c 	andi	$r12,$r12,0x1
1c001280:	43fff99f 	beqz	$r12,-8(0x7ffff8) # 1c001278 <cpu_sleep+0x94>
1c001284:	2980f1ac 	st.w	$r12,$r13,60(0x3c)
1c001288:	06488000 	idle	0x0

1c00128c <wakeup_reset>:
wakeup_reset():
1c00128c:	1cc80004 	pcaddu12i	$r4,409600(0x64000)
1c001290:	28b62084 	ld.w	$r4,$r4,-632(0xd88)
1c001294:	57ff13ff 	bl	-240(0xfffff10) # 1c0011a4 <outputstring>
1c001298:	15000055 	lu12i.w	$r21,-524286(0x80002)
1c00129c:	28bff2ac 	ld.w	$r12,$r21,-4(0xffc)
1c0012a0:	28bfe2ad 	ld.w	$r13,$r21,-8(0xff8)
1c0012a4:	28bfd2ae 	ld.w	$r14,$r21,-12(0xff4)
1c0012a8:	28bfc2af 	ld.w	$r15,$r21,-16(0xff0)
1c0012ac:	28bfb2b0 	ld.w	$r16,$r21,-20(0xfec)
1c0012b0:	28bfa2b1 	ld.w	$r17,$r21,-24(0xfe8)
1c0012b4:	28bf92b2 	ld.w	$r18,$r21,-28(0xfe4)
1c0012b8:	28bf82b3 	ld.w	$r19,$r21,-32(0xfe0)
1c0012bc:	28bf72b4 	ld.w	$r20,$r21,-36(0xfdc)
1c0012c0:	28bf62b7 	ld.w	$r23,$r21,-40(0xfd8)
1c0012c4:	28bf52b8 	ld.w	$r24,$r21,-44(0xfd4)
1c0012c8:	28bf42b9 	ld.w	$r25,$r21,-48(0xfd0)
1c0012cc:	28bf32ba 	ld.w	$r26,$r21,-52(0xfcc)
1c0012d0:	28bf22bb 	ld.w	$r27,$r21,-56(0xfc8)
1c0012d4:	28bf12bc 	ld.w	$r28,$r21,-60(0xfc4)
1c0012d8:	28bf02bd 	ld.w	$r29,$r21,-64(0xfc0)
1c0012dc:	28bef2be 	ld.w	$r30,$r21,-68(0xfbc)
1c0012e0:	28bee2bf 	ld.w	$r31,$r21,-72(0xfb8)
1c0012e4:	28bed2a4 	ld.w	$r4,$r21,-76(0xfb4)
1c0012e8:	28bec2a5 	ld.w	$r5,$r21,-80(0xfb0)
1c0012ec:	28beb2a6 	ld.w	$r6,$r21,-84(0xfac)
1c0012f0:	28bea2a7 	ld.w	$r7,$r21,-88(0xfa8)
1c0012f4:	28be92a8 	ld.w	$r8,$r21,-92(0xfa4)
1c0012f8:	28be82a9 	ld.w	$r9,$r21,-96(0xfa0)
1c0012fc:	28be72aa 	ld.w	$r10,$r21,-100(0xf9c)
1c001300:	28be62ab 	ld.w	$r11,$r21,-104(0xf98)
1c001304:	28be52a1 	ld.w	$r1,$r21,-108(0xf94)
1c001308:	28be42a3 	ld.w	$r3,$r21,-112(0xf90)
1c00130c:	28be32a2 	ld.w	$r2,$r21,-116(0xf8c)
1c001310:	28be22b6 	ld.w	$r22,$r21,-120(0xf88)
1c001314:	28be12b5 	ld.w	$r21,$r21,-124(0xf84)
1c001318:	0400c42c 	csrwr	$r12,0x31
1c00131c:	0380100c 	ori	$r12,$r0,0x4
1c001320:	0400018c 	csrxchg	$r12,$r12,0x0
1c001324:	0400c40c 	csrrd	$r12,0x31
1c001328:	4c000020 	jirl	$r0,$r1,0

1c00132c <GPIOInit>:
GPIOInit():
1c00132c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c001330:	29803061 	st.w	$r1,$r3,12(0xc)
1c001334:	29802076 	st.w	$r22,$r3,8(0x8)
1c001338:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00133c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001340:	140001ec 	lu12i.w	$r12,15(0xf)
1c001344:	03bffd85 	ori	$r5,$r12,0xfff
1c001348:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00134c:	03804184 	ori	$r4,$r12,0x10
1c001350:	54017000 	bl	368(0x170) # 1c0014c0 <AFIO_RemapConfig>
1c001354:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001358:	140001ec 	lu12i.w	$r12,15(0xf)
1c00135c:	03bffd85 	ori	$r5,$r12,0xfff
1c001360:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001364:	03805184 	ori	$r4,$r12,0x14
1c001368:	54015800 	bl	344(0x158) # 1c0014c0 <AFIO_RemapConfig>
1c00136c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c001370:	140001ec 	lu12i.w	$r12,15(0xf)
1c001374:	03bcfd85 	ori	$r5,$r12,0xf3f
1c001378:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00137c:	03806184 	ori	$r4,$r12,0x18
1c001380:	54014000 	bl	320(0x140) # 1c0014c0 <AFIO_RemapConfig>
1c001384:	02800806 	addi.w	$r6,$r0,2(0x2)
1c001388:	02830005 	addi.w	$r5,$r0,192(0xc0)
1c00138c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001390:	03806184 	ori	$r4,$r12,0x18
1c001394:	54012c00 	bl	300(0x12c) # 1c0014c0 <AFIO_RemapConfig>
1c001398:	02800406 	addi.w	$r6,$r0,1(0x1)
1c00139c:	140001ec 	lu12i.w	$r12,15(0xf)
1c0013a0:	03bffd85 	ori	$r5,$r12,0xfff
1c0013a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0013a8:	03807184 	ori	$r4,$r12,0x1c
1c0013ac:	54011400 	bl	276(0x114) # 1c0014c0 <AFIO_RemapConfig>
1c0013b0:	03400000 	andi	$r0,$r0,0x0
1c0013b4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0013b8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0013bc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0013c0:	4c000020 	jirl	$r0,$r1,0

1c0013c4 <bsp_init>:
bsp_init():
1c0013c4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0013c8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0013cc:	29806076 	st.w	$r22,$r3,24(0x18)
1c0013d0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0013d4:	54169800 	bl	5784(0x1698) # 1c002a6c <DisableInt>
1c0013d8:	5415f800 	bl	5624(0x15f8) # 1c0029d0 <SystemClockInit>
1c0013dc:	57ff53ff 	bl	-176(0xfffff50) # 1c00132c <GPIOInit>
1c0013e0:	541cb800 	bl	7352(0x1cb8) # 1c003098 <WdgInit>
1c0013e4:	02802004 	addi.w	$r4,$r0,8(0x8)
1c0013e8:	541bf800 	bl	7160(0x1bf8) # 1c002fe0 <WDG_SetWatchDog>
1c0013ec:	1400038c 	lu12i.w	$r12,28(0x1c)
1c0013f0:	03880184 	ori	$r4,$r12,0x200
1c0013f4:	540fdc00 	bl	4060(0xfdc) # 1c0023d0 <Uart1_init>
1c0013f8:	54186800 	bl	6248(0x1868) # 1c002c60 <ls1x_logo>
1c0013fc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001400:	0380118c 	ori	$r12,$r12,0x4
1c001404:	2880018e 	ld.w	$r14,$r12,0
1c001408:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00140c:	0380118c 	ori	$r12,$r12,0x4
1c001410:	1404000d 	lu12i.w	$r13,8192(0x2000)
1c001414:	001535cd 	or	$r13,$r14,$r13
1c001418:	2980018d 	st.w	$r13,$r12,0
1c00141c:	54167400 	bl	5748(0x1674) # 1c002a90 <EnableInt>
1c001420:	54190800 	bl	6408(0x1908) # 1c002d28 <open_count>
1c001424:	02801804 	addi.w	$r4,$r0,6(0x6)
1c001428:	5416d000 	bl	5840(0x16d0) # 1c002af8 <Wake_Set>
1c00142c:	541c4000 	bl	7232(0x1c40) # 1c00306c <WDG_DogFeed>
1c001430:	54177400 	bl	6004(0x1774) # 1c002ba4 <PMU_GetRstRrc>
1c001434:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c001438:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00143c:	44003180 	bnez	$r12,48(0x30) # 1c00146c <bsp_init+0xa8>
1c001440:	1c000084 	pcaddu12i	$r4,4(0x4)
1c001444:	02927084 	addi.w	$r4,$r4,1180(0x49c)
1c001448:	54074c00 	bl	1868(0x74c) # 1c001b94 <myprintf>
1c00144c:	5417c400 	bl	6084(0x17c4) # 1c002c10 <PMU_GetBootSpiStatus>
1c001450:	0015008c 	move	$r12,$r4
1c001454:	40001180 	beqz	$r12,16(0x10) # 1c001464 <bsp_init+0xa0>
1c001458:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00145c:	02925084 	addi.w	$r4,$r4,1172(0x494)
1c001460:	54073400 	bl	1844(0x734) # 1c001b94 <myprintf>
1c001464:	543c3400 	bl	15412(0x3c34) # 1c005098 <main>
1c001468:	50004000 	b	64(0x40) # 1c0014a8 <bsp_init+0xe4>
1c00146c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001470:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001474:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c00148c <bsp_init+0xc8>
1c001478:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00147c:	02920084 	addi.w	$r4,$r4,1152(0x480)
1c001480:	54071400 	bl	1812(0x714) # 1c001b94 <myprintf>
1c001484:	543c1400 	bl	15380(0x3c14) # 1c005098 <main>
1c001488:	50002000 	b	32(0x20) # 1c0014a8 <bsp_init+0xe4>
1c00148c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001490:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c001494:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0014a8 <bsp_init+0xe4>
1c001498:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00149c:	0291c084 	addi.w	$r4,$r4,1136(0x470)
1c0014a0:	5406f400 	bl	1780(0x6f4) # 1c001b94 <myprintf>
1c0014a4:	57fd43ff 	bl	-704(0xffffd40) # 1c0011e4 <cpu_sleep>
1c0014a8:	0015000c 	move	$r12,$r0
1c0014ac:	00150184 	move	$r4,$r12
1c0014b0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0014b4:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0014b8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0014bc:	4c000020 	jirl	$r0,$r1,0

1c0014c0 <AFIO_RemapConfig>:
AFIO_RemapConfig():
1c0014c0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0014c4:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0014c8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0014cc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0014d0:	001500ac 	move	$r12,$r5
1c0014d4:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c0014d8:	297f6acc 	st.h	$r12,$r22,-38(0xfda)
1c0014dc:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0014e0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0014e4:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c0014e8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0014ec:	2880018c 	ld.w	$r12,$r12,0
1c0014f0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0014f4:	293faec0 	st.b	$r0,$r22,-21(0xfeb)
1c0014f8:	50006c00 	b	108(0x6c) # 1c001564 <AFIO_RemapConfig+0xa4>
1c0014fc:	2a7f6acd 	ld.hu	$r13,$r22,-38(0xfda)
1c001500:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c001504:	001831ac 	sra.w	$r12,$r13,$r12
1c001508:	0340058c 	andi	$r12,$r12,0x1
1c00150c:	40004d80 	beqz	$r12,76(0x4c) # 1c001558 <AFIO_RemapConfig+0x98>
1c001510:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c001514:	0040858c 	slli.w	$r12,$r12,0x1
1c001518:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00151c:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c001520:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001524:	001731ac 	sll.w	$r12,$r13,$r12
1c001528:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c00152c:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001530:	0014300c 	nor	$r12,$r0,$r12
1c001534:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001538:	0014b1ac 	and	$r12,$r13,$r12
1c00153c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001540:	28bf52cd 	ld.w	$r13,$r22,-44(0xfd4)
1c001544:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001548:	001731ac 	sll.w	$r12,$r13,$r12
1c00154c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001550:	001531ac 	or	$r12,$r13,$r12
1c001554:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001558:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c00155c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001560:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c001564:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c001568:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c00156c:	6fff918d 	bgeu	$r12,$r13,-112(0x3ff90) # 1c0014fc <AFIO_RemapConfig+0x3c>
1c001570:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001574:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001578:	2980018d 	st.w	$r13,$r12,0
1c00157c:	03400000 	andi	$r0,$r0,0x0
1c001580:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001584:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001588:	4c000020 	jirl	$r0,$r1,0

1c00158c <gpio_get_pin>:
gpio_get_pin():
1c00158c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c001590:	29807076 	st.w	$r22,$r3,28(0x1c)
1c001594:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001598:	0015008c 	move	$r12,$r4
1c00159c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0015a0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0015a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0015a8:	0382018c 	ori	$r12,$r12,0x80
1c0015ac:	001031ac 	add.w	$r12,$r13,$r12
1c0015b0:	29000180 	st.b	$r0,$r12,0
1c0015b4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0015b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0015bc:	0382018c 	ori	$r12,$r12,0x80
1c0015c0:	001031ac 	add.w	$r12,$r13,$r12
1c0015c4:	2a00018c 	ld.bu	$r12,$r12,0
1c0015c8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0015cc:	00150184 	move	$r4,$r12
1c0015d0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0015d4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0015d8:	4c000020 	jirl	$r0,$r1,0

1c0015dc <gpio_write_pin>:
gpio_write_pin():
1c0015dc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0015e0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0015e4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0015e8:	0015008c 	move	$r12,$r4
1c0015ec:	001500ad 	move	$r13,$r5
1c0015f0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0015f4:	001501ac 	move	$r12,$r13
1c0015f8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0015fc:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c001600:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001604:	5c0025ac 	bne	$r13,$r12,36(0x24) # 1c001628 <gpio_write_pin+0x4c>
1c001608:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00160c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001610:	0382018c 	ori	$r12,$r12,0x80
1c001614:	001031ac 	add.w	$r12,$r13,$r12
1c001618:	0015018d 	move	$r13,$r12
1c00161c:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c001620:	290001ac 	st.b	$r12,$r13,0
1c001624:	50002000 	b	32(0x20) # 1c001644 <gpio_write_pin+0x68>
1c001628:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00162c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001630:	0382018c 	ori	$r12,$r12,0x80
1c001634:	001031ac 	add.w	$r12,$r13,$r12
1c001638:	0015018d 	move	$r13,$r12
1c00163c:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c001640:	290001ac 	st.b	$r12,$r13,0
1c001644:	03400000 	andi	$r0,$r0,0x0
1c001648:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00164c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c001650:	4c000020 	jirl	$r0,$r1,0

1c001654 <gpio_pin_remap>:
gpio_pin_remap():
1c001654:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001658:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c00165c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001660:	0015008c 	move	$r12,$r4
1c001664:	001500ad 	move	$r13,$r5
1c001668:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c00166c:	001501ac 	move	$r12,$r13
1c001670:	293f7acc 	st.b	$r12,$r22,-34(0xfde)
1c001674:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001678:	0044918c 	srli.w	$r12,$r12,0x4
1c00167c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001680:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001684:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001688:	03403d8c 	andi	$r12,$r12,0xf
1c00168c:	0040858c 	slli.w	$r12,$r12,0x1
1c001690:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001694:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c001698:	0280fc0c 	addi.w	$r12,$r0,63(0x3f)
1c00169c:	6801b58d 	bltu	$r12,$r13,436(0x1b4) # 1c001850 <gpio_pin_remap+0x1fc>
1c0016a0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016a4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0016a8:	580089ac 	beq	$r13,$r12,136(0x88) # 1c001730 <gpio_pin_remap+0xdc>
1c0016ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0016b0:	40002180 	beqz	$r12,32(0x20) # 1c0016d0 <gpio_pin_remap+0x7c>
1c0016b4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016b8:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c0016bc:	5800d5ac 	beq	$r13,$r12,212(0xd4) # 1c001790 <gpio_pin_remap+0x13c>
1c0016c0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0016c4:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c0016c8:	580129ac 	beq	$r13,$r12,296(0x128) # 1c0017f0 <gpio_pin_remap+0x19c>
1c0016cc:	50018800 	b	392(0x188) # 1c001854 <gpio_pin_remap+0x200>
1c0016d0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0016d4:	0380418c 	ori	$r12,$r12,0x10
1c0016d8:	2880018d 	ld.w	$r13,$r12,0
1c0016dc:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c0016e0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0016e4:	001731cc 	sll.w	$r12,$r14,$r12
1c0016e8:	0014300c 	nor	$r12,$r0,$r12
1c0016ec:	0015018e 	move	$r14,$r12
1c0016f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0016f4:	0380418c 	ori	$r12,$r12,0x10
1c0016f8:	0014b9ad 	and	$r13,$r13,$r14
1c0016fc:	2980018d 	st.w	$r13,$r12,0
1c001700:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001704:	0380418c 	ori	$r12,$r12,0x10
1c001708:	2880018d 	ld.w	$r13,$r12,0
1c00170c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001710:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001714:	001731cc 	sll.w	$r12,$r14,$r12
1c001718:	0015018e 	move	$r14,$r12
1c00171c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001720:	0380418c 	ori	$r12,$r12,0x10
1c001724:	001539ad 	or	$r13,$r13,$r14
1c001728:	2980018d 	st.w	$r13,$r12,0
1c00172c:	50012800 	b	296(0x128) # 1c001854 <gpio_pin_remap+0x200>
1c001730:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001734:	0380518c 	ori	$r12,$r12,0x14
1c001738:	2880018d 	ld.w	$r13,$r12,0
1c00173c:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c001740:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001744:	001731cc 	sll.w	$r12,$r14,$r12
1c001748:	0014300c 	nor	$r12,$r0,$r12
1c00174c:	0015018e 	move	$r14,$r12
1c001750:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001754:	0380518c 	ori	$r12,$r12,0x14
1c001758:	0014b9ad 	and	$r13,$r13,$r14
1c00175c:	2980018d 	st.w	$r13,$r12,0
1c001760:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001764:	0380518c 	ori	$r12,$r12,0x14
1c001768:	2880018d 	ld.w	$r13,$r12,0
1c00176c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001770:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001774:	001731cc 	sll.w	$r12,$r14,$r12
1c001778:	0015018e 	move	$r14,$r12
1c00177c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001780:	0380518c 	ori	$r12,$r12,0x14
1c001784:	001539ad 	or	$r13,$r13,$r14
1c001788:	2980018d 	st.w	$r13,$r12,0
1c00178c:	5000c800 	b	200(0xc8) # 1c001854 <gpio_pin_remap+0x200>
1c001790:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001794:	0380618c 	ori	$r12,$r12,0x18
1c001798:	2880018d 	ld.w	$r13,$r12,0
1c00179c:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c0017a0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0017a4:	001731cc 	sll.w	$r12,$r14,$r12
1c0017a8:	0014300c 	nor	$r12,$r0,$r12
1c0017ac:	0015018e 	move	$r14,$r12
1c0017b0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017b4:	0380618c 	ori	$r12,$r12,0x18
1c0017b8:	0014b9ad 	and	$r13,$r13,$r14
1c0017bc:	2980018d 	st.w	$r13,$r12,0
1c0017c0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017c4:	0380618c 	ori	$r12,$r12,0x18
1c0017c8:	2880018d 	ld.w	$r13,$r12,0
1c0017cc:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c0017d0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0017d4:	001731cc 	sll.w	$r12,$r14,$r12
1c0017d8:	0015018e 	move	$r14,$r12
1c0017dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017e0:	0380618c 	ori	$r12,$r12,0x18
1c0017e4:	001539ad 	or	$r13,$r13,$r14
1c0017e8:	2980018d 	st.w	$r13,$r12,0
1c0017ec:	50006800 	b	104(0x68) # 1c001854 <gpio_pin_remap+0x200>
1c0017f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0017f4:	0380718c 	ori	$r12,$r12,0x1c
1c0017f8:	2880018d 	ld.w	$r13,$r12,0
1c0017fc:	02800c0e 	addi.w	$r14,$r0,3(0x3)
1c001800:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001804:	001731cc 	sll.w	$r12,$r14,$r12
1c001808:	0014300c 	nor	$r12,$r0,$r12
1c00180c:	0015018e 	move	$r14,$r12
1c001810:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001814:	0380718c 	ori	$r12,$r12,0x1c
1c001818:	0014b9ad 	and	$r13,$r13,$r14
1c00181c:	2980018d 	st.w	$r13,$r12,0
1c001820:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001824:	0380718c 	ori	$r12,$r12,0x1c
1c001828:	2880018d 	ld.w	$r13,$r12,0
1c00182c:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001830:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001834:	001731cc 	sll.w	$r12,$r14,$r12
1c001838:	0015018e 	move	$r14,$r12
1c00183c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001840:	0380718c 	ori	$r12,$r12,0x1c
1c001844:	001539ad 	or	$r13,$r13,$r14
1c001848:	2980018d 	st.w	$r13,$r12,0
1c00184c:	50000800 	b	8(0x8) # 1c001854 <gpio_pin_remap+0x200>
1c001850:	03400000 	andi	$r0,$r0,0x0
1c001854:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001858:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00185c:	4c000020 	jirl	$r0,$r1,0

1c001860 <gpio_set_direction>:
gpio_set_direction():
1c001860:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001864:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c001868:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00186c:	0015008c 	move	$r12,$r4
1c001870:	001500ad 	move	$r13,$r5
1c001874:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c001878:	001501ac 	move	$r12,$r13
1c00187c:	293f7acc 	st.b	$r12,$r22,-34(0xfde)
1c001880:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c001884:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001888:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c00188c:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c001890:	6800658d 	bltu	$r12,$r13,100(0x64) # 1c0018f4 <gpio_set_direction+0x94>
1c001894:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001898:	0381018c 	ori	$r12,$r12,0x40
1c00189c:	2880018d 	ld.w	$r13,$r12,0
1c0018a0:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c0018a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0018a8:	001731cc 	sll.w	$r12,$r14,$r12
1c0018ac:	0014300c 	nor	$r12,$r0,$r12
1c0018b0:	0015018e 	move	$r14,$r12
1c0018b4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018b8:	0381018c 	ori	$r12,$r12,0x40
1c0018bc:	0014b9ad 	and	$r13,$r13,$r14
1c0018c0:	2980018d 	st.w	$r13,$r12,0
1c0018c4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018c8:	0381018c 	ori	$r12,$r12,0x40
1c0018cc:	2880018d 	ld.w	$r13,$r12,0
1c0018d0:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c0018d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0018d8:	001731cc 	sll.w	$r12,$r14,$r12
1c0018dc:	0015018e 	move	$r14,$r12
1c0018e0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0018e4:	0381018c 	ori	$r12,$r12,0x40
1c0018e8:	001539ad 	or	$r13,$r13,$r14
1c0018ec:	2980018d 	st.w	$r13,$r12,0
1c0018f0:	50008c00 	b	140(0x8c) # 1c00197c <gpio_set_direction+0x11c>
1c0018f4:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c0018f8:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c0018fc:	6c007d8d 	bgeu	$r12,$r13,124(0x7c) # 1c001978 <gpio_set_direction+0x118>
1c001900:	2a3f7ecd 	ld.bu	$r13,$r22,-33(0xfdf)
1c001904:	0281000c 	addi.w	$r12,$r0,64(0x40)
1c001908:	6800718d 	bltu	$r12,$r13,112(0x70) # 1c001978 <gpio_set_direction+0x118>
1c00190c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001910:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c001914:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001918:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00191c:	0381418c 	ori	$r12,$r12,0x50
1c001920:	2880018d 	ld.w	$r13,$r12,0
1c001924:	0280040e 	addi.w	$r14,$r0,1(0x1)
1c001928:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00192c:	001731cc 	sll.w	$r12,$r14,$r12
1c001930:	0014300c 	nor	$r12,$r0,$r12
1c001934:	0015018e 	move	$r14,$r12
1c001938:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00193c:	0381418c 	ori	$r12,$r12,0x50
1c001940:	0014b9ad 	and	$r13,$r13,$r14
1c001944:	2980018d 	st.w	$r13,$r12,0
1c001948:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00194c:	0381418c 	ori	$r12,$r12,0x50
1c001950:	2880018d 	ld.w	$r13,$r12,0
1c001954:	2a3f7ace 	ld.bu	$r14,$r22,-34(0xfde)
1c001958:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00195c:	001731cc 	sll.w	$r12,$r14,$r12
1c001960:	0015018e 	move	$r14,$r12
1c001964:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001968:	0381418c 	ori	$r12,$r12,0x50
1c00196c:	001539ad 	or	$r13,$r13,$r14
1c001970:	2980018d 	st.w	$r13,$r12,0
1c001974:	50000800 	b	8(0x8) # 1c00197c <gpio_set_direction+0x11c>
1c001978:	03400000 	andi	$r0,$r0,0x0
1c00197c:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c001980:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001984:	4c000020 	jirl	$r0,$r1,0

1c001988 <myputchar>:
myputchar():
1c001988:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00198c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c001990:	29806076 	st.w	$r22,$r3,24(0x18)
1c001994:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001998:	0015008c 	move	$r12,$r4
1c00199c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0019a0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0019a4:	00150185 	move	$r5,$r12
1c0019a8:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c0019ac:	54098c00 	bl	2444(0x98c) # 1c002338 <UART_SendData>
1c0019b0:	03400000 	andi	$r0,$r0,0x0
1c0019b4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0019b8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0019bc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0019c0:	4c000020 	jirl	$r0,$r1,0

1c0019c4 <printbase>:
printbase():
1c0019c4:	02be4063 	addi.w	$r3,$r3,-112(0xf90)
1c0019c8:	2981b061 	st.w	$r1,$r3,108(0x6c)
1c0019cc:	2981a076 	st.w	$r22,$r3,104(0x68)
1c0019d0:	0281c076 	addi.w	$r22,$r3,112(0x70)
1c0019d4:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c0019d8:	29be62c5 	st.w	$r5,$r22,-104(0xf98)
1c0019dc:	29be52c6 	st.w	$r6,$r22,-108(0xf94)
1c0019e0:	29be42c7 	st.w	$r7,$r22,-112(0xf90)
1c0019e4:	28be42cc 	ld.w	$r12,$r22,-112(0xf90)
1c0019e8:	40002580 	beqz	$r12,36(0x24) # 1c001a0c <printbase+0x48>
1c0019ec:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c0019f0:	64001d80 	bge	$r12,$r0,28(0x1c) # 1c001a0c <printbase+0x48>
1c0019f4:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c0019f8:	0011300c 	sub.w	$r12,$r0,$r12
1c0019fc:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a00:	0280b404 	addi.w	$r4,$r0,45(0x2d)
1c001a04:	57ff87ff 	bl	-124(0xfffff84) # 1c001988 <myputchar>
1c001a08:	50000c00 	b	12(0xc) # 1c001a14 <printbase+0x50>
1c001a0c:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c001a10:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a14:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c001a18:	50005000 	b	80(0x50) # 1c001a68 <printbase+0xa4>
1c001a1c:	28be52cc 	ld.w	$r12,$r22,-108(0xf94)
1c001a20:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001a24:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c001a28:	5c000980 	bne	$r12,$r0,8(0x8) # 1c001a30 <printbase+0x6c>
1c001a2c:	002a0007 	break	0x7
1c001a30:	00005dcc 	ext.w.b	$r12,$r14
1c001a34:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001a38:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c001a3c:	001035cd 	add.w	$r13,$r14,$r13
1c001a40:	293ec1ac 	st.b	$r12,$r13,-80(0xfb0)
1c001a44:	28be52cd 	ld.w	$r13,$r22,-108(0xf94)
1c001a48:	28bf92ce 	ld.w	$r14,$r22,-28(0xfe4)
1c001a4c:	002135cc 	div.wu	$r12,$r14,$r13
1c001a50:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c001a58 <printbase+0x94>
1c001a54:	002a0007 	break	0x7
1c001a58:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001a5c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001a60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001a64:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001a68:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c001a6c:	47ffb19f 	bnez	$r12,-80(0x7fffb0) # 1c001a1c <printbase+0x58>
1c001a70:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c001a74:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001a78:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c001a7c:	001231ad 	slt	$r13,$r13,$r12
1c001a80:	0013b5ce 	masknez	$r14,$r14,$r13
1c001a84:	0013358c 	maskeqz	$r12,$r12,$r13
1c001a88:	001531cc 	or	$r12,$r14,$r12
1c001a8c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001a90:	50007400 	b	116(0x74) # 1c001b04 <printbase+0x140>
1c001a94:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c001a98:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001a9c:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c001ab8 <printbase+0xf4>
1c001aa0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001aa4:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c001aa8:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c001aac:	001031ac 	add.w	$r12,$r13,$r12
1c001ab0:	283ec18c 	ld.b	$r12,$r12,-80(0xfb0)
1c001ab4:	50000800 	b	8(0x8) # 1c001abc <printbase+0xf8>
1c001ab8:	0015000c 	move	$r12,$r0
1c001abc:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c001ac0:	28bf82cd 	ld.w	$r13,$r22,-32(0xfe0)
1c001ac4:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c001ac8:	6000198d 	blt	$r12,$r13,24(0x18) # 1c001ae0 <printbase+0x11c>
1c001acc:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001ad0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001ad4:	0280c18c 	addi.w	$r12,$r12,48(0x30)
1c001ad8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001adc:	50001400 	b	20(0x14) # 1c001af0 <printbase+0x12c>
1c001ae0:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c001ae4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001ae8:	02815d8c 	addi.w	$r12,$r12,87(0x57)
1c001aec:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001af0:	00150184 	move	$r4,$r12
1c001af4:	57fe97ff 	bl	-364(0xffffe94) # 1c001988 <myputchar>
1c001af8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001afc:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c001b00:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001b04:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001b08:	63ff8c0c 	blt	$r0,$r12,-116(0x3ff8c) # 1c001a94 <printbase+0xd0>
1c001b0c:	0015000c 	move	$r12,$r0
1c001b10:	00150184 	move	$r4,$r12
1c001b14:	2881b061 	ld.w	$r1,$r3,108(0x6c)
1c001b18:	2881a076 	ld.w	$r22,$r3,104(0x68)
1c001b1c:	0281c063 	addi.w	$r3,$r3,112(0x70)
1c001b20:	4c000020 	jirl	$r0,$r1,0

1c001b24 <puts>:
puts():
1c001b24:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001b28:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001b2c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c001b30:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001b34:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c001b38:	50003000 	b	48(0x30) # 1c001b68 <puts+0x44>
1c001b3c:	283fbecd 	ld.b	$r13,$r22,-17(0xfef)
1c001b40:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001b44:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c001b50 <puts+0x2c>
1c001b48:	02803404 	addi.w	$r4,$r0,13(0xd)
1c001b4c:	57fe3fff 	bl	-452(0xffffe3c) # 1c001988 <myputchar>
1c001b50:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c001b54:	00150184 	move	$r4,$r12
1c001b58:	57fe33ff 	bl	-464(0xffffe30) # 1c001988 <myputchar>
1c001b5c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001b60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001b64:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c001b68:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001b6c:	2a00018c 	ld.bu	$r12,$r12,0
1c001b70:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c001b74:	283fbecc 	ld.b	$r12,$r22,-17(0xfef)
1c001b78:	47ffc59f 	bnez	$r12,-60(0x7fffc4) # 1c001b3c <puts+0x18>
1c001b7c:	0015000c 	move	$r12,$r0
1c001b80:	00150184 	move	$r4,$r12
1c001b84:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001b88:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c001b8c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001b90:	4c000020 	jirl	$r0,$r1,0

1c001b94 <myprintf>:
myprintf():
1c001b94:	02be8063 	addi.w	$r3,$r3,-96(0xfa0)
1c001b98:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c001b9c:	2980e076 	st.w	$r22,$r3,56(0x38)
1c001ba0:	02810076 	addi.w	$r22,$r3,64(0x40)
1c001ba4:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c001ba8:	298012c5 	st.w	$r5,$r22,4(0x4)
1c001bac:	298022c6 	st.w	$r6,$r22,8(0x8)
1c001bb0:	298032c7 	st.w	$r7,$r22,12(0xc)
1c001bb4:	298042c8 	st.w	$r8,$r22,16(0x10)
1c001bb8:	298052c9 	st.w	$r9,$r22,20(0x14)
1c001bbc:	298062ca 	st.w	$r10,$r22,24(0x18)
1c001bc0:	298072cb 	st.w	$r11,$r22,28(0x1c)
1c001bc4:	028082cc 	addi.w	$r12,$r22,32(0x20)
1c001bc8:	02bf918c 	addi.w	$r12,$r12,-28(0xfe4)
1c001bcc:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c001bd0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001bd4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001bd8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c001bdc:	50033000 	b	816(0x330) # 1c001f0c <myprintf+0x378>
1c001be0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001be4:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001be8:	001031ac 	add.w	$r12,$r13,$r12
1c001bec:	2a00018c 	ld.bu	$r12,$r12,0
1c001bf0:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c001bf4:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c001bf8:	0280940c 	addi.w	$r12,$r0,37(0x25)
1c001bfc:	5c02e5ac 	bne	$r13,$r12,740(0x2e4) # 1c001ee0 <myprintf+0x34c>
1c001c00:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001c04:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001c08:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c0c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c10:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001c14:	001031ac 	add.w	$r12,$r13,$r12
1c001c18:	2800018c 	ld.b	$r12,$r12,0
1c001c1c:	02bf6d8c 	addi.w	$r12,$r12,-37(0xfdb)
1c001c20:	02814c0d 	addi.w	$r13,$r0,83(0x53)
1c001c24:	6802adac 	bltu	$r13,$r12,684(0x2ac) # 1c001ed0 <myprintf+0x33c>
1c001c28:	0040898d 	slli.w	$r13,$r12,0x2
1c001c2c:	1c00008c 	pcaddu12i	$r12,4(0x4)
1c001c30:	02b3a18c 	addi.w	$r12,$r12,-792(0xce8)
1c001c34:	001031ac 	add.w	$r12,$r13,$r12
1c001c38:	2880018c 	ld.w	$r12,$r12,0
1c001c3c:	4c000180 	jirl	$r0,$r12,0
1c001c40:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c44:	2880018c 	ld.w	$r12,$r12,0
1c001c48:	00150184 	move	$r4,$r12
1c001c4c:	57fedbff 	bl	-296(0xffffed8) # 1c001b24 <puts>
1c001c50:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c54:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001c58:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001c5c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c60:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c64:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001c68:	50029800 	b	664(0x298) # 1c001f00 <myprintf+0x36c>
1c001c6c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c70:	2880018c 	ld.w	$r12,$r12,0
1c001c74:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001c78:	00150184 	move	$r4,$r12
1c001c7c:	57fd0fff 	bl	-756(0xffffd0c) # 1c001988 <myputchar>
1c001c80:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001c84:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001c88:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001c8c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001c90:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001c94:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001c98:	50026800 	b	616(0x268) # 1c001f00 <myprintf+0x36c>
1c001c9c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001ca0:	2880018c 	ld.w	$r12,$r12,0
1c001ca4:	00150007 	move	$r7,$r0
1c001ca8:	02802806 	addi.w	$r6,$r0,10(0xa)
1c001cac:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001cb0:	00150184 	move	$r4,$r12
1c001cb4:	57fd13ff 	bl	-752(0xffffd10) # 1c0019c4 <printbase>
1c001cb8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cbc:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001cc0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001cc4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001cc8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001ccc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001cd0:	50023000 	b	560(0x230) # 1c001f00 <myprintf+0x36c>
1c001cd4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cd8:	2880018c 	ld.w	$r12,$r12,0
1c001cdc:	02800407 	addi.w	$r7,$r0,1(0x1)
1c001ce0:	02802806 	addi.w	$r6,$r0,10(0xa)
1c001ce4:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001ce8:	00150184 	move	$r4,$r12
1c001cec:	57fcdbff 	bl	-808(0xffffcd8) # 1c0019c4 <printbase>
1c001cf0:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001cf4:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001cf8:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001cfc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d00:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d04:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d08:	5001f800 	b	504(0x1f8) # 1c001f00 <myprintf+0x36c>
1c001d0c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d10:	2880018c 	ld.w	$r12,$r12,0
1c001d14:	00150007 	move	$r7,$r0
1c001d18:	02802006 	addi.w	$r6,$r0,8(0x8)
1c001d1c:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d20:	00150184 	move	$r4,$r12
1c001d24:	57fca3ff 	bl	-864(0xffffca0) # 1c0019c4 <printbase>
1c001d28:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d2c:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001d30:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001d34:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d38:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d3c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d40:	5001c000 	b	448(0x1c0) # 1c001f00 <myprintf+0x36c>
1c001d44:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d48:	2880018c 	ld.w	$r12,$r12,0
1c001d4c:	00150007 	move	$r7,$r0
1c001d50:	02800806 	addi.w	$r6,$r0,2(0x2)
1c001d54:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d58:	00150184 	move	$r4,$r12
1c001d5c:	57fc6bff 	bl	-920(0xffffc68) # 1c0019c4 <printbase>
1c001d60:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d64:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001d68:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001d6c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001d70:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001d74:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001d78:	50018800 	b	392(0x188) # 1c001f00 <myprintf+0x36c>
1c001d7c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d80:	2880018c 	ld.w	$r12,$r12,0
1c001d84:	00150007 	move	$r7,$r0
1c001d88:	02804006 	addi.w	$r6,$r0,16(0x10)
1c001d8c:	28bf92c5 	ld.w	$r5,$r22,-28(0xfe4)
1c001d90:	00150184 	move	$r4,$r12
1c001d94:	57fc33ff 	bl	-976(0xffffc30) # 1c0019c4 <printbase>
1c001d98:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c001d9c:	0280118c 	addi.w	$r12,$r12,4(0x4)
1c001da0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c001da4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001da8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001db0:	50015000 	b	336(0x150) # 1c001f00 <myprintf+0x36c>
1c001db4:	02809404 	addi.w	$r4,$r0,37(0x25)
1c001db8:	57fbd3ff 	bl	-1072(0xffffbd0) # 1c001988 <myputchar>
1c001dbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001dc0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dc4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001dc8:	50013800 	b	312(0x138) # 1c001f00 <myprintf+0x36c>
1c001dcc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001dd0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001dd4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001dd8:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c001ddc:	50003c00 	b	60(0x3c) # 1c001e18 <myprintf+0x284>
1c001de0:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001de4:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001de8:	001c31ad 	mul.w	$r13,$r13,$r12
1c001dec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001df0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001df4:	28bf32ce 	ld.w	$r14,$r22,-52(0xfcc)
1c001df8:	001031cc 	add.w	$r12,$r14,$r12
1c001dfc:	2800018c 	ld.b	$r12,$r12,0
1c001e00:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c001e04:	001031ac 	add.w	$r12,$r13,$r12
1c001e08:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001e0c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e10:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e14:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001e18:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e20:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001e24:	001031ac 	add.w	$r12,$r13,$r12
1c001e28:	2800018d 	ld.b	$r13,$r12,0
1c001e2c:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c001e30:	67fdd98d 	bge	$r12,$r13,-552(0x3fdd8) # 1c001c08 <myprintf+0x74>
1c001e34:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e38:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e3c:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001e40:	001031ac 	add.w	$r12,$r13,$r12
1c001e44:	2800018d 	ld.b	$r13,$r12,0
1c001e48:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c001e4c:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c001de0 <myprintf+0x24c>
1c001e50:	53fdbbff 	b	-584(0xffffdb8) # 1c001c08 <myprintf+0x74>
1c001e54:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c001e58:	50003c00 	b	60(0x3c) # 1c001e94 <myprintf+0x300>
1c001e5c:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c001e60:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001e64:	001c31ad 	mul.w	$r13,$r13,$r12
1c001e68:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e6c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e70:	28bf32ce 	ld.w	$r14,$r22,-52(0xfcc)
1c001e74:	001031cc 	add.w	$r12,$r14,$r12
1c001e78:	2800018c 	ld.b	$r12,$r12,0
1c001e7c:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c001e80:	001031ac 	add.w	$r12,$r13,$r12
1c001e84:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c001e88:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e8c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e90:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001e94:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001e98:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001e9c:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001ea0:	001031ac 	add.w	$r12,$r13,$r12
1c001ea4:	2800018d 	ld.b	$r13,$r12,0
1c001ea8:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c001eac:	67fd5d8d 	bge	$r12,$r13,-676(0x3fd5c) # 1c001c08 <myprintf+0x74>
1c001eb0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001eb4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001eb8:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001ebc:	001031ac 	add.w	$r12,$r13,$r12
1c001ec0:	2800018d 	ld.b	$r13,$r12,0
1c001ec4:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c001ec8:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c001e5c <myprintf+0x2c8>
1c001ecc:	53fd3fff 	b	-708(0xffffd3c) # 1c001c08 <myprintf+0x74>
1c001ed0:	02809404 	addi.w	$r4,$r0,37(0x25)
1c001ed4:	57fab7ff 	bl	-1356(0xffffab4) # 1c001988 <myputchar>
1c001ed8:	03400000 	andi	$r0,$r0,0x0
1c001edc:	50002400 	b	36(0x24) # 1c001f00 <myprintf+0x36c>
1c001ee0:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c001ee4:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c001ee8:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c001ef4 <myprintf+0x360>
1c001eec:	02803404 	addi.w	$r4,$r0,13(0xd)
1c001ef0:	57fa9bff 	bl	-1384(0xffffa98) # 1c001988 <myputchar>
1c001ef4:	2a3f8ecc 	ld.bu	$r12,$r22,-29(0xfe3)
1c001ef8:	00150184 	move	$r4,$r12
1c001efc:	57fa8fff 	bl	-1396(0xffffa8c) # 1c001988 <myputchar>
1c001f00:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f04:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001f08:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001f0c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f10:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c001f14:	001031ac 	add.w	$r12,$r13,$r12
1c001f18:	2800018c 	ld.b	$r12,$r12,0
1c001f1c:	47fcc59f 	bnez	$r12,-828(0x7ffcc4) # 1c001be0 <myprintf+0x4c>
1c001f20:	0015000c 	move	$r12,$r0
1c001f24:	00150184 	move	$r4,$r12
1c001f28:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c001f2c:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c001f30:	02818063 	addi.w	$r3,$r3,96(0x60)
1c001f34:	4c000020 	jirl	$r0,$r1,0

1c001f38 <UART_Init>:
UART_Init():
1c001f38:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001f3c:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c001f40:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001f44:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c001f48:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c001f4c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c001f50:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c001f54:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001f58:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c001f5c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001f60:	03403d8c 	andi	$r12,$r12,0xf
1c001f64:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c001f68:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001f6c:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c001f70:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c001f74:	0044918c 	srli.w	$r12,$r12,0x4
1c001f78:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c001f7c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c001f80:	40000d80 	beqz	$r12,12(0xc) # 1c001f8c <UART_Init+0x54>
1c001f84:	2a3f8ecc 	ld.bu	$r12,$r22,-29(0xfe3)
1c001f88:	44001980 	bnez	$r12,24(0x18) # 1c001fa0 <UART_Init+0x68>
1c001f8c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001f90:	0280e00d 	addi.w	$r13,$r0,56(0x38)
1c001f94:	2900118d 	st.b	$r13,$r12,4(0x4)
1c001f98:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c001f9c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c001fa0:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c001fa4:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c001fa8:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c001fc0 <UART_Init+0x88>
1c001fac:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001fb0:	02808c0d 	addi.w	$r13,$r0,35(0x23)
1c001fb4:	2900118d 	st.b	$r13,$r12,4(0x4)
1c001fb8:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c001fbc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c001fc0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c001fc4:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c001fc8:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c001fcc:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c001fd0:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c001fd4:	580011ac 	beq	$r13,$r12,16(0x10) # 1c001fe4 <UART_Init+0xac>
1c001fd8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c001fdc:	157fd10c 	lu12i.w	$r12,-262520(0xbfe88)
1c001fe0:	5c0061ac 	bne	$r13,$r12,96(0x60) # 1c002040 <UART_Init+0x108>
1c001fe4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c001fe8:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c001fec:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c001ff0:	2880018c 	ld.w	$r12,$r12,0
1c001ff4:	002131ae 	div.wu	$r14,$r13,$r12
1c001ff8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002000 <UART_Init+0xc8>
1c001ffc:	002a0007 	break	0x7
1c002000:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c002004:	002135cc 	div.wu	$r12,$r14,$r13
1c002008:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002010 <UART_Init+0xd8>
1c00200c:	002a0007 	break	0x7
1c002010:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002014:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002018:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c00201c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002020:	2880018e 	ld.w	$r14,$r12,0
1c002024:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002028:	001c31ce 	mul.w	$r14,$r14,$r12
1c00202c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c002030:	001c31cc 	mul.w	$r12,$r14,$r12
1c002034:	001131ac 	sub.w	$r12,$r13,$r12
1c002038:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00203c:	50005400 	b	84(0x54) # 1c002090 <UART_Init+0x158>
1c002040:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002044:	2880018c 	ld.w	$r12,$r12,0
1c002048:	1400010d 	lu12i.w	$r13,8(0x8)
1c00204c:	002131ae 	div.wu	$r14,$r13,$r12
1c002050:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002058 <UART_Init+0x120>
1c002054:	002a0007 	break	0x7
1c002058:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00205c:	002135cc 	div.wu	$r12,$r14,$r13
1c002060:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002068 <UART_Init+0x130>
1c002064:	002a0007 	break	0x7
1c002068:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00206c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002070:	2880018d 	ld.w	$r13,$r12,0
1c002074:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002078:	001c31ad 	mul.w	$r13,$r13,$r12
1c00207c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c002080:	001c31ac 	mul.w	$r12,$r13,$r12
1c002084:	1400010d 	lu12i.w	$r13,8(0x8)
1c002088:	001131ac 	sub.w	$r12,$r13,$r12
1c00208c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002090:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c002094:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c002098:	001c31ad 	mul.w	$r13,$r13,$r12
1c00209c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0020a0:	2880018c 	ld.w	$r12,$r12,0
1c0020a4:	002131ae 	div.wu	$r14,$r13,$r12
1c0020a8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c0020b0 <UART_Init+0x178>
1c0020ac:	002a0007 	break	0x7
1c0020b0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0020b4:	002135cc 	div.wu	$r12,$r14,$r13
1c0020b8:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c0020c0 <UART_Init+0x188>
1c0020bc:	002a0007 	break	0x7
1c0020c0:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c0020c4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0020c8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0020cc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0020d0:	02be000c 	addi.w	$r12,$r0,-128(0xf80)
1c0020d4:	001531ac 	or	$r12,$r13,$r12
1c0020d8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0020dc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0020e0:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0020e4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0020e8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0020ec:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0020f0:	2900018d 	st.b	$r13,$r12,0
1c0020f4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0020f8:	0044a18c 	srli.w	$r12,$r12,0x8
1c0020fc:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002100:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002104:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002108:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00210c:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002110:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002114:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002118:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00211c:	2900098d 	st.b	$r13,$r12,2(0x2)
1c002120:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002124:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002128:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00212c:	0341fd8c 	andi	$r12,$r12,0x7f
1c002130:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002134:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002138:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00213c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002140:	29000580 	st.b	$r0,$r12,1(0x1)
1c002144:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002148:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c00214c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002150:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002154:	2a00298c 	ld.bu	$r12,$r12,10(0xa)
1c002158:	001531ac 	or	$r12,$r13,$r12
1c00215c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002160:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002164:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002168:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00216c:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002170:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002174:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002178:	2a00358c 	ld.bu	$r12,$r12,13(0xd)
1c00217c:	001531ac 	or	$r12,$r13,$r12
1c002180:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002184:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002188:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00218c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002190:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002194:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002198:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00219c:	2a00398c 	ld.bu	$r12,$r12,14(0xe)
1c0021a0:	001531ac 	or	$r12,$r13,$r12
1c0021a4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0021a8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021ac:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0021b0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021b4:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0021b8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0021bc:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0021c0:	2a002d8c 	ld.bu	$r12,$r12,11(0xb)
1c0021c4:	001531ac 	or	$r12,$r13,$r12
1c0021c8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0021cc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021d0:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0021d4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021d8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0021dc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0021e0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0021e4:	2a003d8c 	ld.bu	$r12,$r12,15(0xf)
1c0021e8:	001531ac 	or	$r12,$r13,$r12
1c0021ec:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0021f0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021f4:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0021f8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0021fc:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002200:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002204:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002208:	2a00318c 	ld.bu	$r12,$r12,12(0xc)
1c00220c:	001531ac 	or	$r12,$r13,$r12
1c002210:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002214:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002218:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00221c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002220:	2a00018c 	ld.bu	$r12,$r12,0
1c002224:	03400000 	andi	$r0,$r0,0x0
1c002228:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c00222c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002230:	4c000020 	jirl	$r0,$r1,0

1c002234 <UART_StructInit>:
UART_StructInit():
1c002234:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002238:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00223c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002240:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002244:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002248:	1400038d 	lu12i.w	$r13,28(0x1c)
1c00224c:	038801ad 	ori	$r13,$r13,0x200
1c002250:	2980018d 	st.w	$r13,$r12,0
1c002254:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002258:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c00225c:	038801ad 	ori	$r13,$r13,0x200
1c002260:	2980118d 	st.w	$r13,$r12,4(0x4)
1c002264:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002268:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c00226c:	2900298d 	st.b	$r13,$r12,10(0xa)
1c002270:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002274:	29002d80 	st.b	$r0,$r12,11(0xb)
1c002278:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00227c:	29003580 	st.b	$r0,$r12,13(0xd)
1c002280:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002284:	29003180 	st.b	$r0,$r12,12(0xc)
1c002288:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00228c:	29003d80 	st.b	$r0,$r12,15(0xf)
1c002290:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002294:	29003980 	st.b	$r0,$r12,14(0xe)
1c002298:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00229c:	29402180 	st.h	$r0,$r12,8(0x8)
1c0022a0:	03400000 	andi	$r0,$r0,0x0
1c0022a4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0022a8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0022ac:	4c000020 	jirl	$r0,$r1,0

1c0022b0 <UART_ITConfig>:
UART_ITConfig():
1c0022b0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0022b4:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0022b8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0022bc:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0022c0:	001500ac 	move	$r12,$r5
1c0022c4:	29bf92c6 	st.w	$r6,$r22,-28(0xfe4)
1c0022c8:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c0022cc:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c0022d0:	40002980 	beqz	$r12,40(0x28) # 1c0022f8 <UART_ITConfig+0x48>
1c0022d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022d8:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c0022dc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0022e0:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c0022e4:	001531ac 	or	$r12,$r13,$r12
1c0022e8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0022ec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022f0:	2900058d 	st.b	$r13,$r12,1(0x1)
1c0022f4:	50003400 	b	52(0x34) # 1c002328 <UART_ITConfig+0x78>
1c0022f8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022fc:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c002300:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002304:	00005d8d 	ext.w.b	$r13,$r12
1c002308:	283faecc 	ld.b	$r12,$r22,-21(0xfeb)
1c00230c:	0014300c 	nor	$r12,$r0,$r12
1c002310:	00005d8c 	ext.w.b	$r12,$r12
1c002314:	0014b1ac 	and	$r12,$r13,$r12
1c002318:	00005d8c 	ext.w.b	$r12,$r12
1c00231c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002320:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002324:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002328:	03400000 	andi	$r0,$r0,0x0
1c00232c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002330:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002334:	4c000020 	jirl	$r0,$r1,0

1c002338 <UART_SendData>:
UART_SendData():
1c002338:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00233c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002340:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002344:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002348:	001500ac 	move	$r12,$r5
1c00234c:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c002350:	03400000 	andi	$r0,$r0,0x0
1c002354:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002358:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c00235c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002360:	0340818c 	andi	$r12,$r12,0x20
1c002364:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c002354 <UART_SendData+0x1c>
1c002368:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00236c:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c002370:	2900018d 	st.b	$r13,$r12,0
1c002374:	03400000 	andi	$r0,$r0,0x0
1c002378:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00237c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002380:	4c000020 	jirl	$r0,$r1,0

1c002384 <UART_ReceiveData>:
UART_ReceiveData():
1c002384:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002388:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c00238c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002390:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002394:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c002398:	03400000 	andi	$r0,$r0,0x0
1c00239c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0023a0:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c0023a4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0023a8:	0340058c 	andi	$r12,$r12,0x1
1c0023ac:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c00239c <UART_ReceiveData+0x18>
1c0023b0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0023b4:	2a00018c 	ld.bu	$r12,$r12,0
1c0023b8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0023bc:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0023c0:	00150184 	move	$r4,$r12
1c0023c4:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c0023c8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0023cc:	4c000020 	jirl	$r0,$r1,0

1c0023d0 <Uart1_init>:
Uart1_init():
1c0023d0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0023d4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0023d8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0023dc:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0023e0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0023e4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0023e8:	02802004 	addi.w	$r4,$r0,8(0x8)
1c0023ec:	57f26bff 	bl	-3480(0xffff268) # 1c001654 <gpio_pin_remap>
1c0023f0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0023f4:	02802404 	addi.w	$r4,$r0,9(0x9)
1c0023f8:	57f25fff 	bl	-3492(0xffff25c) # 1c001654 <gpio_pin_remap>
1c0023fc:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002400:	00150184 	move	$r4,$r12
1c002404:	57fe33ff 	bl	-464(0xffffe30) # 1c002234 <UART_StructInit>
1c002408:	1cc7ffec 	pcaddu12i	$r12,409599(0x63fff)
1c00240c:	28b0118c 	ld.w	$r12,$r12,-1020(0xc04)
1c002410:	2880018c 	ld.w	$r12,$r12,0
1c002414:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002418:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00241c:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c002420:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002424:	00150185 	move	$r5,$r12
1c002428:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c00242c:	57fb0fff 	bl	-1268(0xffffb0c) # 1c001f38 <UART_Init>
1c002430:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002434:	0380098c 	ori	$r12,$r12,0x2
1c002438:	2a00018c 	ld.bu	$r12,$r12,0
1c00243c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002440:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002444:	0380098c 	ori	$r12,$r12,0x2
1c002448:	038011ad 	ori	$r13,$r13,0x4
1c00244c:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002450:	2900018d 	st.b	$r13,$r12,0
1c002454:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002458:	2a00018c 	ld.bu	$r12,$r12,0
1c00245c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002460:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002464:	038011ad 	ori	$r13,$r13,0x4
1c002468:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c00246c:	2900018d 	st.b	$r13,$r12,0
1c002470:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002474:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002478:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c00247c:	57fe37ff 	bl	-460(0xffffe34) # 1c0022b0 <UART_ITConfig>
1c002480:	03400000 	andi	$r0,$r0,0x0
1c002484:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002488:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00248c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002490:	4c000020 	jirl	$r0,$r1,0

1c002494 <CLOCK_WaitForHSEStartUp>:
CLOCK_WaitForHSEStartUp():
1c002494:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002498:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00249c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0024a0:	1400006c 	lu12i.w	$r12,3(0x3)
1c0024a4:	03ba018c 	ori	$r12,$r12,0xe80
1c0024a8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0024ac:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0024b0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0024b4:	2880018d 	ld.w	$r13,$r12,0
1c0024b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0024bc:	038101ad 	ori	$r13,$r13,0x40
1c0024c0:	2980018d 	st.w	$r13,$r12,0
1c0024c4:	03400000 	andi	$r0,$r0,0x0
1c0024c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0024cc:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c0024d0:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c0024d4:	47fff59f 	bnez	$r12,-12(0x7ffff4) # 1c0024c8 <CLOCK_WaitForHSEStartUp+0x34>
1c0024d8:	50001c00 	b	28(0x1c) # 1c0024f4 <CLOCK_WaitForHSEStartUp+0x60>
1c0024dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0024e0:	2880018e 	ld.w	$r14,$r12,0
1c0024e4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0024e8:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c0024ec:	0014b5cd 	and	$r13,$r14,$r13
1c0024f0:	2980018d 	st.w	$r13,$r12,0
1c0024f4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0024f8:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c0024fc:	63ffe180 	blt	$r12,$r0,-32(0x3ffe0) # 1c0024dc <CLOCK_WaitForHSEStartUp+0x48>
1c002500:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002504:	2880018d 	ld.w	$r13,$r12,0
1c002508:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00250c:	038201ad 	ori	$r13,$r13,0x80
1c002510:	2980018d 	st.w	$r13,$r12,0
1c002514:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002518:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00251c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002520:	00150184 	move	$r4,$r12
1c002524:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002528:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00252c:	4c000020 	jirl	$r0,$r1,0

1c002530 <CLOCK_WaitForLSEStartUp>:
CLOCK_WaitForLSEStartUp():
1c002530:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002534:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002538:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00253c:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c002540:	50008800 	b	136(0x88) # 1c0025c8 <CLOCK_WaitForLSEStartUp+0x98>
1c002544:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002548:	2880018e 	ld.w	$r14,$r12,0
1c00254c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002550:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002554:	0014b5cd 	and	$r13,$r14,$r13
1c002558:	2980018d 	st.w	$r13,$r12,0
1c00255c:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c002560:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002564:	50001400 	b	20(0x14) # 1c002578 <CLOCK_WaitForLSEStartUp+0x48>
1c002568:	03400000 	andi	$r0,$r0,0x0
1c00256c:	03400000 	andi	$r0,$r0,0x0
1c002570:	03400000 	andi	$r0,$r0,0x0
1c002574:	03400000 	andi	$r0,$r0,0x0
1c002578:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00257c:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002580:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002584:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002568 <CLOCK_WaitForLSEStartUp+0x38>
1c002588:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00258c:	2880018d 	ld.w	$r13,$r12,0
1c002590:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002594:	038081ad 	ori	$r13,$r13,0x20
1c002598:	2980018d 	st.w	$r13,$r12,0
1c00259c:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c0025a0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0025a4:	50001400 	b	20(0x14) # 1c0025b8 <CLOCK_WaitForLSEStartUp+0x88>
1c0025a8:	03400000 	andi	$r0,$r0,0x0
1c0025ac:	03400000 	andi	$r0,$r0,0x0
1c0025b0:	03400000 	andi	$r0,$r0,0x0
1c0025b4:	03400000 	andi	$r0,$r0,0x0
1c0025b8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0025bc:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c0025c0:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c0025c4:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c0025a8 <CLOCK_WaitForLSEStartUp+0x78>
1c0025c8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0025cc:	0380118c 	ori	$r12,$r12,0x4
1c0025d0:	2880018d 	ld.w	$r13,$r12,0
1c0025d4:	1420000c 	lu12i.w	$r12,65536(0x10000)
1c0025d8:	0014b1ac 	and	$r12,$r13,$r12
1c0025dc:	43ff699f 	beqz	$r12,-152(0x7fff68) # 1c002544 <CLOCK_WaitForLSEStartUp+0x14>
1c0025e0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0025e4:	0380118c 	ori	$r12,$r12,0x4
1c0025e8:	2880018d 	ld.w	$r13,$r12,0
1c0025ec:	1440000c 	lu12i.w	$r12,131072(0x20000)
1c0025f0:	0014b1ac 	and	$r12,$r13,$r12
1c0025f4:	47ff519f 	bnez	$r12,-176(0x7fff50) # 1c002544 <CLOCK_WaitForLSEStartUp+0x14>
1c0025f8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0025fc:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002600:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002604:	00150184 	move	$r4,$r12
1c002608:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00260c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002610:	4c000020 	jirl	$r0,$r1,0

1c002614 <CLOCK_HSEConfig>:
CLOCK_HSEConfig():
1c002614:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002618:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00261c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002620:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002624:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002628:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00262c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002630:	2880018e 	ld.w	$r14,$r12,0
1c002634:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002638:	0014300d 	nor	$r13,$r0,$r12
1c00263c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002640:	0014b5cd 	and	$r13,$r14,$r13
1c002644:	2980018d 	st.w	$r13,$r12,0
1c002648:	1400002c 	lu12i.w	$r12,1(0x1)
1c00264c:	03b4bd8c 	ori	$r12,$r12,0xd2f
1c002650:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002654:	50001400 	b	20(0x14) # 1c002668 <CLOCK_HSEConfig+0x54>
1c002658:	03400000 	andi	$r0,$r0,0x0
1c00265c:	03400000 	andi	$r0,$r0,0x0
1c002660:	03400000 	andi	$r0,$r0,0x0
1c002664:	03400000 	andi	$r0,$r0,0x0
1c002668:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00266c:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002670:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c002674:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002658 <CLOCK_HSEConfig+0x44>
1c002678:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c00267c:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002680:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002690 <CLOCK_HSEConfig+0x7c>
1c002684:	57fe13ff 	bl	-496(0xffffe10) # 1c002494 <CLOCK_WaitForHSEStartUp>
1c002688:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00268c:	50002400 	b	36(0x24) # 1c0026b0 <CLOCK_HSEConfig+0x9c>
1c002690:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002694:	2880018e 	ld.w	$r14,$r12,0
1c002698:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00269c:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c0026a0:	0014b5cd 	and	$r13,$r14,$r13
1c0026a4:	2980018d 	st.w	$r13,$r12,0
1c0026a8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0026ac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0026b0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0026b4:	00150184 	move	$r4,$r12
1c0026b8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0026bc:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0026c0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0026c4:	4c000020 	jirl	$r0,$r1,0

1c0026c8 <CLOCK_LSEConfig>:
CLOCK_LSEConfig():
1c0026c8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0026cc:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0026d0:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0026d4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0026d8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0026dc:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0026e0:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c0026e4:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c0026e8:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c0026f8 <CLOCK_LSEConfig+0x30>
1c0026ec:	57fe47ff 	bl	-444(0xffffe44) # 1c002530 <CLOCK_WaitForLSEStartUp>
1c0026f0:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0026f4:	50002400 	b	36(0x24) # 1c002718 <CLOCK_LSEConfig+0x50>
1c0026f8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0026fc:	2880018e 	ld.w	$r14,$r12,0
1c002700:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002704:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002708:	0014b5cd 	and	$r13,$r14,$r13
1c00270c:	2980018d 	st.w	$r13,$r12,0
1c002710:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002714:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002718:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00271c:	00150184 	move	$r4,$r12
1c002720:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002724:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002728:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00272c:	4c000020 	jirl	$r0,$r1,0

1c002730 <CLOCK_StructInit>:
CLOCK_StructInit():
1c002730:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002734:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002738:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00273c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002740:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002744:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c002748:	2980018d 	st.w	$r13,$r12,0
1c00274c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002750:	0282000d 	addi.w	$r13,$r0,128(0x80)
1c002754:	2980118d 	st.w	$r13,$r12,4(0x4)
1c002758:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00275c:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c002760:	2980218d 	st.w	$r13,$r12,8(0x8)
1c002764:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002768:	29803180 	st.w	$r0,$r12,12(0xc)
1c00276c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002770:	29804180 	st.w	$r0,$r12,16(0x10)
1c002774:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002778:	29805180 	st.w	$r0,$r12,20(0x14)
1c00277c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002780:	29806180 	st.w	$r0,$r12,24(0x18)
1c002784:	03400000 	andi	$r0,$r0,0x0
1c002788:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00278c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002790:	4c000020 	jirl	$r0,$r1,0

1c002794 <CLOCK_Init>:
CLOCK_Init():
1c002794:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002798:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00279c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0027a0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0027a4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0027a8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0027ac:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027b0:	2880018e 	ld.w	$r14,$r12,0
1c0027b4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027b8:	02b3fc0d 	addi.w	$r13,$r0,-769(0xcff)
1c0027bc:	0014b5cd 	and	$r13,$r14,$r13
1c0027c0:	2980018d 	st.w	$r13,$r12,0
1c0027c4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027c8:	2880018e 	ld.w	$r14,$r12,0
1c0027cc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027d0:	2880418d 	ld.w	$r13,$r12,16(0x10)
1c0027d4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027d8:	001535cd 	or	$r13,$r14,$r13
1c0027dc:	2980018d 	st.w	$r13,$r12,0
1c0027e0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027e4:	2880018e 	ld.w	$r14,$r12,0
1c0027e8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027ec:	02bfbc0d 	addi.w	$r13,$r0,-17(0xfef)
1c0027f0:	0014b5cd 	and	$r13,$r14,$r13
1c0027f4:	2980018d 	st.w	$r13,$r12,0
1c0027f8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0027fc:	2880018e 	ld.w	$r14,$r12,0
1c002800:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002804:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c002808:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00280c:	001535cd 	or	$r13,$r14,$r13
1c002810:	2980018d 	st.w	$r13,$r12,0
1c002814:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002818:	2880018e 	ld.w	$r14,$r12,0
1c00281c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002820:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c002824:	039ffdad 	ori	$r13,$r13,0x7ff
1c002828:	0014b5cd 	and	$r13,$r14,$r13
1c00282c:	2980018d 	st.w	$r13,$r12,0
1c002830:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002834:	2880018e 	ld.w	$r14,$r12,0
1c002838:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00283c:	2880518d 	ld.w	$r13,$r12,20(0x14)
1c002840:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002844:	001535cd 	or	$r13,$r14,$r13
1c002848:	2980018d 	st.w	$r13,$r12,0
1c00284c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002850:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002854:	00150184 	move	$r4,$r12
1c002858:	57fdbfff 	bl	-580(0xffffdbc) # 1c002614 <CLOCK_HSEConfig>
1c00285c:	0015008d 	move	$r13,$r4
1c002860:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002864:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002870 <CLOCK_Init+0xdc>
1c002868:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00286c:	50015000 	b	336(0x150) # 1c0029bc <CLOCK_Init+0x228>
1c002870:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002874:	2880218c 	ld.w	$r12,$r12,8(0x8)
1c002878:	00150184 	move	$r4,$r12
1c00287c:	57fe4fff 	bl	-436(0xffffe4c) # 1c0026c8 <CLOCK_LSEConfig>
1c002880:	0015008d 	move	$r13,$r4
1c002884:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002888:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002894 <CLOCK_Init+0x100>
1c00288c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002890:	50012c00 	b	300(0x12c) # 1c0029bc <CLOCK_Init+0x228>
1c002894:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002898:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c00289c:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c0028a0:	5800fdac 	beq	$r13,$r12,252(0xfc) # 1c00299c <CLOCK_Init+0x208>
1c0028a4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0028a8:	2880518c 	ld.w	$r12,$r12,20(0x14)
1c0028ac:	4000a180 	beqz	$r12,160(0xa0) # 1c00294c <CLOCK_Init+0x1b8>
1c0028b0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0028b4:	2880018e 	ld.w	$r14,$r12,0
1c0028b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0028bc:	15efffed 	lu12i.w	$r13,-32769(0xf7fff)
1c0028c0:	03bffdad 	ori	$r13,$r13,0xfff
1c0028c4:	0014b5cd 	and	$r13,$r14,$r13
1c0028c8:	2980018d 	st.w	$r13,$r12,0
1c0028cc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0028d0:	2880018e 	ld.w	$r14,$r12,0
1c0028d4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0028d8:	2880618d 	ld.w	$r13,$r12,24(0x18)
1c0028dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0028e0:	001535cd 	or	$r13,$r14,$r13
1c0028e4:	2980018d 	st.w	$r13,$r12,0
1c0028e8:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c0028ec:	0386c18c 	ori	$r12,$r12,0x1b0
1c0028f0:	2880018c 	ld.w	$r12,$r12,0
1c0028f4:	40004180 	beqz	$r12,64(0x40) # 1c002934 <CLOCK_Init+0x1a0>
1c0028f8:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c0028fc:	0386c18c 	ori	$r12,$r12,0x1b0
1c002900:	2880018c 	ld.w	$r12,$r12,0
1c002904:	0040898e 	slli.w	$r14,$r12,0x2
1c002908:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c00290c:	002031cd 	div.w	$r13,$r14,$r12
1c002910:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002918 <CLOCK_Init+0x184>
1c002914:	002a0007 	break	0x7
1c002918:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c00291c:	001c31ac 	mul.w	$r12,$r13,$r12
1c002920:	0015018d 	move	$r13,$r12
1c002924:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002928:	029be18c 	addi.w	$r12,$r12,1784(0x6f8)
1c00292c:	2980018d 	st.w	$r13,$r12,0
1c002930:	50008000 	b	128(0x80) # 1c0029b0 <CLOCK_Init+0x21c>
1c002934:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002938:	029ba18c 	addi.w	$r12,$r12,1768(0x6e8)
1c00293c:	1401458d 	lu12i.w	$r13,2604(0xa2c)
1c002940:	038fe1ad 	ori	$r13,$r13,0x3f8
1c002944:	2980018d 	st.w	$r13,$r12,0
1c002948:	50006800 	b	104(0x68) # 1c0029b0 <CLOCK_Init+0x21c>
1c00294c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c002950:	0386c18c 	ori	$r12,$r12,0x1b0
1c002954:	2880018c 	ld.w	$r12,$r12,0
1c002958:	40002d80 	beqz	$r12,44(0x2c) # 1c002984 <CLOCK_Init+0x1f0>
1c00295c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c002960:	0386c18c 	ori	$r12,$r12,0x1b0
1c002964:	2880018d 	ld.w	$r13,$r12,0
1c002968:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c00296c:	001c31ac 	mul.w	$r12,$r13,$r12
1c002970:	0015018d 	move	$r13,$r12
1c002974:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002978:	029aa18c 	addi.w	$r12,$r12,1704(0x6a8)
1c00297c:	2980018d 	st.w	$r13,$r12,0
1c002980:	50003000 	b	48(0x30) # 1c0029b0 <CLOCK_Init+0x21c>
1c002984:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002988:	029a618c 	addi.w	$r12,$r12,1688(0x698)
1c00298c:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c002990:	038801ad 	ori	$r13,$r13,0x200
1c002994:	2980018d 	st.w	$r13,$r12,0
1c002998:	50001800 	b	24(0x18) # 1c0029b0 <CLOCK_Init+0x21c>
1c00299c:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0029a0:	029a018c 	addi.w	$r12,$r12,1664(0x680)
1c0029a4:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0029a8:	038801ad 	ori	$r13,$r13,0x200
1c0029ac:	2980018d 	st.w	$r13,$r12,0
1c0029b0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0029b4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0029b8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0029bc:	00150184 	move	$r4,$r12
1c0029c0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0029c4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0029c8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0029cc:	4c000020 	jirl	$r0,$r1,0

1c0029d0 <SystemClockInit>:
SystemClockInit():
1c0029d0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0029d4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0029d8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0029dc:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0029e0:	29bf52c0 	st.w	$r0,$r22,-44(0xfd4)
1c0029e4:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c0029e8:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c0029ec:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c0029f0:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0029f4:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0029f8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0029fc:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c002a00:	00150184 	move	$r4,$r12
1c002a04:	57fd2fff 	bl	-724(0xffffd2c) # 1c002730 <CLOCK_StructInit>
1c002a08:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c002a0c:	29bf52cc 	st.w	$r12,$r22,-44(0xfd4)
1c002a10:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002a14:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c002a18:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c002a1c:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c002a20:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c002a24:	0284000c 	addi.w	$r12,$r0,256(0x100)
1c002a28:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002a2c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002a30:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002a34:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c002a38:	00150184 	move	$r4,$r12
1c002a3c:	57fd5bff 	bl	-680(0xffffd58) # 1c002794 <CLOCK_Init>
1c002a40:	0015008d 	move	$r13,$r4
1c002a44:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002a48:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002a54 <SystemClockInit+0x84>
1c002a4c:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c002a50:	50000800 	b	8(0x8) # 1c002a58 <SystemClockInit+0x88>
1c002a54:	0015000c 	move	$r12,$r0
1c002a58:	00150184 	move	$r4,$r12
1c002a5c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002a60:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002a64:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002a68:	4c000020 	jirl	$r0,$r1,0

1c002a6c <DisableInt>:
DisableInt():
1c002a6c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002a70:	29803076 	st.w	$r22,$r3,12(0xc)
1c002a74:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002a78:	0380100c 	ori	$r12,$r0,0x4
1c002a7c:	04000180 	csrxchg	$r0,$r12,0x0
1c002a80:	03400000 	andi	$r0,$r0,0x0
1c002a84:	28803076 	ld.w	$r22,$r3,12(0xc)
1c002a88:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002a8c:	4c000020 	jirl	$r0,$r1,0

1c002a90 <EnableInt>:
EnableInt():
1c002a90:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002a94:	29803076 	st.w	$r22,$r3,12(0xc)
1c002a98:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002a9c:	0380100c 	ori	$r12,$r0,0x4
1c002aa0:	0400018c 	csrxchg	$r12,$r12,0x0
1c002aa4:	03400000 	andi	$r0,$r0,0x0
1c002aa8:	28803076 	ld.w	$r22,$r3,12(0xc)
1c002aac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002ab0:	4c000020 	jirl	$r0,$r1,0

1c002ab4 <Set_Timer_stop>:
Set_Timer_stop():
1c002ab4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002ab8:	29803076 	st.w	$r22,$r3,12(0xc)
1c002abc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002ac0:	04010420 	csrwr	$r0,0x41
1c002ac4:	03400000 	andi	$r0,$r0,0x0
1c002ac8:	28803076 	ld.w	$r22,$r3,12(0xc)
1c002acc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002ad0:	4c000020 	jirl	$r0,$r1,0

1c002ad4 <Set_Timer_clear>:
Set_Timer_clear():
1c002ad4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002ad8:	29803076 	st.w	$r22,$r3,12(0xc)
1c002adc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002ae0:	0380040c 	ori	$r12,$r0,0x1
1c002ae4:	0401102c 	csrwr	$r12,0x44
1c002ae8:	03400000 	andi	$r0,$r0,0x0
1c002aec:	28803076 	ld.w	$r22,$r3,12(0xc)
1c002af0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002af4:	4c000020 	jirl	$r0,$r1,0

1c002af8 <Wake_Set>:
Wake_Set():
1c002af8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002afc:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002b00:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002b04:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002b08:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002b0c:	40006980 	beqz	$r12,104(0x68) # 1c002b74 <Wake_Set+0x7c>
1c002b10:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002b14:	0040a18c 	slli.w	$r12,$r12,0x8
1c002b18:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002b1c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002b20:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b24:	0380218c 	ori	$r12,$r12,0x8
1c002b28:	2880018d 	ld.w	$r13,$r12,0
1c002b2c:	14001fec 	lu12i.w	$r12,255(0xff)
1c002b30:	03bffd8c 	ori	$r12,$r12,0xfff
1c002b34:	0014b1ac 	and	$r12,$r13,$r12
1c002b38:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002b3c:	001031ac 	add.w	$r12,$r13,$r12
1c002b40:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002b44:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b48:	0380318c 	ori	$r12,$r12,0xc
1c002b4c:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c002b50:	2980018d 	st.w	$r13,$r12,0
1c002b54:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b58:	0380118c 	ori	$r12,$r12,0x4
1c002b5c:	2880018d 	ld.w	$r13,$r12,0
1c002b60:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b64:	0380118c 	ori	$r12,$r12,0x4
1c002b68:	038601ad 	ori	$r13,$r13,0x180
1c002b6c:	2980018d 	st.w	$r13,$r12,0
1c002b70:	50002400 	b	36(0x24) # 1c002b94 <Wake_Set+0x9c>
1c002b74:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b78:	0380118c 	ori	$r12,$r12,0x4
1c002b7c:	2880018e 	ld.w	$r14,$r12,0
1c002b80:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002b84:	0380118c 	ori	$r12,$r12,0x4
1c002b88:	02b9fc0d 	addi.w	$r13,$r0,-385(0xe7f)
1c002b8c:	0014b5cd 	and	$r13,$r14,$r13
1c002b90:	2980018d 	st.w	$r13,$r12,0
1c002b94:	03400000 	andi	$r0,$r0,0x0
1c002b98:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002b9c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002ba0:	4c000020 	jirl	$r0,$r1,0

1c002ba4 <PMU_GetRstRrc>:
PMU_GetRstRrc():
1c002ba4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002ba8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002bac:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002bb0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002bb4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002bb8:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002bbc:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c002bc0:	0014b1ac 	and	$r12,$r13,$r12
1c002bc4:	44000d80 	bnez	$r12,12(0xc) # 1c002bd0 <PMU_GetRstRrc+0x2c>
1c002bc8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002bcc:	50003000 	b	48(0x30) # 1c002bfc <PMU_GetRstRrc+0x58>
1c002bd0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002bd4:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002bd8:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c002bdc:	0014b1ad 	and	$r13,$r13,$r12
1c002be0:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c002be4:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002bf4 <PMU_GetRstRrc+0x50>
1c002be8:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c002bec:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002bf0:	50000c00 	b	12(0xc) # 1c002bfc <PMU_GetRstRrc+0x58>
1c002bf4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002bf8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002bfc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002c00:	00150184 	move	$r4,$r12
1c002c04:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002c08:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002c0c:	4c000020 	jirl	$r0,$r1,0

1c002c10 <PMU_GetBootSpiStatus>:
PMU_GetBootSpiStatus():
1c002c10:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002c14:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002c18:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002c1c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002c20:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002c24:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002c28:	0380198c 	ori	$r12,$r12,0x6
1c002c2c:	2a00018c 	ld.bu	$r12,$r12,0
1c002c30:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002c34:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002c38:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002c3c:	0340058c 	andi	$r12,$r12,0x1
1c002c40:	40000d80 	beqz	$r12,12(0xc) # 1c002c4c <PMU_GetBootSpiStatus+0x3c>
1c002c44:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002c48:	50000800 	b	8(0x8) # 1c002c50 <PMU_GetBootSpiStatus+0x40>
1c002c4c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002c50:	00150184 	move	$r4,$r12
1c002c54:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002c58:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002c5c:	4c000020 	jirl	$r0,$r1,0

1c002c60 <ls1x_logo>:
ls1x_logo():
1c002c60:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002c64:	29803061 	st.w	$r1,$r3,12(0xc)
1c002c68:	29802076 	st.w	$r22,$r3,8(0x8)
1c002c6c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002c70:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002c74:	02b7d084 	addi.w	$r4,$r4,-524(0xdf4)
1c002c78:	57ef1fff 	bl	-4324(0xfffef1c) # 1c001b94 <myprintf>
1c002c7c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002c80:	02b7b084 	addi.w	$r4,$r4,-532(0xdec)
1c002c84:	57ef13ff 	bl	-4336(0xfffef10) # 1c001b94 <myprintf>
1c002c88:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002c8c:	02b91084 	addi.w	$r4,$r4,-444(0xe44)
1c002c90:	57ef07ff 	bl	-4348(0xfffef04) # 1c001b94 <myprintf>
1c002c94:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002c98:	02ba7084 	addi.w	$r4,$r4,-356(0xe9c)
1c002c9c:	57eefbff 	bl	-4360(0xfffeef8) # 1c001b94 <myprintf>
1c002ca0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002ca4:	02bbd084 	addi.w	$r4,$r4,-268(0xef4)
1c002ca8:	57eeefff 	bl	-4372(0xfffeeec) # 1c001b94 <myprintf>
1c002cac:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002cb0:	02bd3084 	addi.w	$r4,$r4,-180(0xf4c)
1c002cb4:	57eee3ff 	bl	-4384(0xfffeee0) # 1c001b94 <myprintf>
1c002cb8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002cbc:	02be9084 	addi.w	$r4,$r4,-92(0xfa4)
1c002cc0:	57eed7ff 	bl	-4396(0xfffeed4) # 1c001b94 <myprintf>
1c002cc4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002cc8:	02bff084 	addi.w	$r4,$r4,-4(0xffc)
1c002ccc:	57eecbff 	bl	-4408(0xfffeec8) # 1c001b94 <myprintf>
1c002cd0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002cd4:	02815084 	addi.w	$r4,$r4,84(0x54)
1c002cd8:	57eebfff 	bl	-4420(0xfffeebc) # 1c001b94 <myprintf>
1c002cdc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c002ce0:	0282b084 	addi.w	$r4,$r4,172(0xac)
1c002ce4:	57eeb3ff 	bl	-4432(0xfffeeb0) # 1c001b94 <myprintf>
1c002ce8:	03400000 	andi	$r0,$r0,0x0
1c002cec:	28803061 	ld.w	$r1,$r3,12(0xc)
1c002cf0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c002cf4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002cf8:	4c000020 	jirl	$r0,$r1,0

1c002cfc <get_count>:
get_count():
1c002cfc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002d00:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002d04:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002d08:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002d0c:	0000600c 	rdtimel.w	$r12,$r0
1c002d10:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002d14:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002d18:	00150184 	move	$r4,$r12
1c002d1c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002d20:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002d24:	4c000020 	jirl	$r0,$r1,0

1c002d28 <open_count>:
open_count():
1c002d28:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c002d2c:	29803076 	st.w	$r22,$r3,12(0xc)
1c002d30:	02804076 	addi.w	$r22,$r3,16(0x10)
1c002d34:	0380400c 	ori	$r12,$r0,0x10
1c002d38:	0402bd80 	csrxchg	$r0,$r12,0xaf
1c002d3c:	03400000 	andi	$r0,$r0,0x0
1c002d40:	28803076 	ld.w	$r22,$r3,12(0xc)
1c002d44:	02804063 	addi.w	$r3,$r3,16(0x10)
1c002d48:	4c000020 	jirl	$r0,$r1,0

1c002d4c <start_count>:
start_count():
1c002d4c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002d50:	29807061 	st.w	$r1,$r3,28(0x1c)
1c002d54:	29806076 	st.w	$r22,$r3,24(0x18)
1c002d58:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002d5c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002d60:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002d64:	29800180 	st.w	$r0,$r12,0
1c002d68:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002d6c:	29801180 	st.w	$r0,$r12,4(0x4)
1c002d70:	57ff8fff 	bl	-116(0xfffff8c) # 1c002cfc <get_count>
1c002d74:	0015008d 	move	$r13,$r4
1c002d78:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002d7c:	2980018d 	st.w	$r13,$r12,0
1c002d80:	03400000 	andi	$r0,$r0,0x0
1c002d84:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c002d88:	28806076 	ld.w	$r22,$r3,24(0x18)
1c002d8c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002d90:	4c000020 	jirl	$r0,$r1,0

1c002d94 <stop_count>:
stop_count():
1c002d94:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002d98:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002d9c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002da0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002da4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002da8:	57ff57ff 	bl	-172(0xfffff54) # 1c002cfc <get_count>
1c002dac:	0015008d 	move	$r13,$r4
1c002db0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002db4:	2980118d 	st.w	$r13,$r12,4(0x4)
1c002db8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002dbc:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002dc0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002dc4:	2880018c 	ld.w	$r12,$r12,0
1c002dc8:	68001dac 	bltu	$r13,$r12,28(0x1c) # 1c002de4 <stop_count+0x50>
1c002dcc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002dd0:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002dd4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002dd8:	2880018c 	ld.w	$r12,$r12,0
1c002ddc:	001131ac 	sub.w	$r12,$r13,$r12
1c002de0:	50002800 	b	40(0x28) # 1c002e08 <stop_count+0x74>
1c002de4:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c002de8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002dec:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002df0:	2880018c 	ld.w	$r12,$r12,0
1c002df4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002df8:	001131ad 	sub.w	$r13,$r13,$r12
1c002dfc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002e00:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002e04:	001031ac 	add.w	$r12,$r13,$r12
1c002e08:	00150184 	move	$r4,$r12
1c002e0c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002e10:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002e14:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002e18:	4c000020 	jirl	$r0,$r1,0

1c002e1c <delay_cycle>:
delay_cycle():
1c002e1c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002e20:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002e24:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002e28:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002e2c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002e30:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002e34:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c002e38:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002e3c:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c002e40:	00150184 	move	$r4,$r12
1c002e44:	57ff0bff 	bl	-248(0xfffff08) # 1c002d4c <start_count>
1c002e48:	50001400 	b	20(0x14) # 1c002e5c <delay_cycle+0x40>
1c002e4c:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c002e50:	00150184 	move	$r4,$r12
1c002e54:	57ff43ff 	bl	-192(0xfffff40) # 1c002d94 <stop_count>
1c002e58:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e5c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002e60:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002e64:	6bffe9ac 	bltu	$r13,$r12,-24(0x3ffe8) # 1c002e4c <delay_cycle+0x30>
1c002e68:	03400000 	andi	$r0,$r0,0x0
1c002e6c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002e70:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002e74:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002e78:	4c000020 	jirl	$r0,$r1,0

1c002e7c <delay_ms>:
delay_ms():
1c002e7c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002e80:	29807061 	st.w	$r1,$r3,28(0x1c)
1c002e84:	29806076 	st.w	$r22,$r3,24(0x18)
1c002e88:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002e8c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e90:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002e94:	1400002c 	lu12i.w	$r12,1(0x1)
1c002e98:	03bd018c 	ori	$r12,$r12,0xf40
1c002e9c:	001c31ac 	mul.w	$r12,$r13,$r12
1c002ea0:	00150184 	move	$r4,$r12
1c002ea4:	57ff7bff 	bl	-136(0xfffff78) # 1c002e1c <delay_cycle>
1c002ea8:	03400000 	andi	$r0,$r0,0x0
1c002eac:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c002eb0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c002eb4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002eb8:	4c000020 	jirl	$r0,$r1,0

1c002ebc <memset>:
memset():
1c002ebc:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002ec0:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002ec4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002ec8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002ecc:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c002ed0:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c002ed4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002ed8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002edc:	50001c00 	b	28(0x1c) # 1c002ef8 <memset+0x3c>
1c002ee0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ee4:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c002ee8:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002eec:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c002ef0:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002ef4:	2900018d 	st.b	$r13,$r12,0
1c002ef8:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c002efc:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002f00:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002f04:	47ffdd9f 	bnez	$r12,-36(0x7fffdc) # 1c002ee0 <memset+0x24>
1c002f08:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f0c:	00150184 	move	$r4,$r12
1c002f10:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002f14:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002f18:	4c000020 	jirl	$r0,$r1,0

1c002f1c <EXTI_ClearITPendingBit>:
EXTI_ClearITPendingBit():
1c002f1c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002f20:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002f24:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002f28:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002f2c:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c002f30:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002f34:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c002f38:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002f3c:	001531ad 	or	$r13,$r13,$r12
1c002f40:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002f44:	2980318d 	st.w	$r13,$r12,12(0xc)
1c002f48:	03400000 	andi	$r0,$r0,0x0
1c002f4c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002f50:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002f54:	4c000020 	jirl	$r0,$r1,0

1c002f58 <WDG_getOddValue>:
WDG_getOddValue():
1c002f58:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002f5c:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002f60:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002f64:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002f68:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002f6c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002f70:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002f74:	50003800 	b	56(0x38) # 1c002fac <WDG_getOddValue+0x54>
1c002f78:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c002f7c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002f80:	001731ac 	sll.w	$r12,$r13,$r12
1c002f84:	0015018d 	move	$r13,$r12
1c002f88:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f8c:	0014b1ac 	and	$r12,$r13,$r12
1c002f90:	40001180 	beqz	$r12,16(0x10) # 1c002fa0 <WDG_getOddValue+0x48>
1c002f94:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002f98:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002f9c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002fa0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002fa4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002fa8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002fac:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002fb0:	0280380c 	addi.w	$r12,$r0,14(0xe)
1c002fb4:	67ffc58d 	bge	$r12,$r13,-60(0x3ffc4) # 1c002f78 <WDG_getOddValue+0x20>
1c002fb8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002fbc:	0340058c 	andi	$r12,$r12,0x1
1c002fc0:	44000d80 	bnez	$r12,12(0xc) # 1c002fcc <WDG_getOddValue+0x74>
1c002fc4:	1400010c 	lu12i.w	$r12,8(0x8)
1c002fc8:	50000800 	b	8(0x8) # 1c002fd0 <WDG_getOddValue+0x78>
1c002fcc:	0015000c 	move	$r12,$r0
1c002fd0:	00150184 	move	$r4,$r12
1c002fd4:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002fd8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002fdc:	4c000020 	jirl	$r0,$r1,0

1c002fe0 <WDG_SetWatchDog>:
WDG_SetWatchDog():
1c002fe0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002fe4:	29807061 	st.w	$r1,$r3,28(0x1c)
1c002fe8:	29806076 	st.w	$r22,$r3,24(0x18)
1c002fec:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002ff0:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002ff4:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002ff8:	140000ec 	lu12i.w	$r12,7(0x7)
1c002ffc:	03bffd8c 	ori	$r12,$r12,0xfff
1c003000:	0014b1ac 	and	$r12,$r13,$r12
1c003004:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003008:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c00300c:	57ff4fff 	bl	-180(0xfffff4c) # 1c002f58 <WDG_getOddValue>
1c003010:	0015008c 	move	$r12,$r4
1c003014:	0015018d 	move	$r13,$r12
1c003018:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00301c:	0015358c 	or	$r12,$r12,$r13
1c003020:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003024:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003028:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c00302c:	0396a9ad 	ori	$r13,$r13,0x5aa
1c003030:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c003034:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003038:	0014300c 	nor	$r12,$r0,$r12
1c00303c:	0040c18c 	slli.w	$r12,$r12,0x10
1c003040:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003044:	001531ac 	or	$r12,$r13,$r12
1c003048:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00304c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003050:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003054:	2980c18d 	st.w	$r13,$r12,48(0x30)
1c003058:	03400000 	andi	$r0,$r0,0x0
1c00305c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003060:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003064:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003068:	4c000020 	jirl	$r0,$r1,0

1c00306c <WDG_DogFeed>:
WDG_DogFeed():
1c00306c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003070:	29803076 	st.w	$r22,$r3,12(0xc)
1c003074:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003078:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00307c:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c003080:	0396a9ad 	ori	$r13,$r13,0x5aa
1c003084:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c003088:	03400000 	andi	$r0,$r0,0x0
1c00308c:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003090:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003094:	4c000020 	jirl	$r0,$r1,0

1c003098 <WdgInit>:
WdgInit():
1c003098:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00309c:	29803061 	st.w	$r1,$r3,12(0xc)
1c0030a0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0030a4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0030a8:	150000ec 	lu12i.w	$r12,-524281(0x80007)
1c0030ac:	03bffd84 	ori	$r4,$r12,0xfff
1c0030b0:	57ff33ff 	bl	-208(0xfffff30) # 1c002fe0 <WDG_SetWatchDog>
1c0030b4:	03400000 	andi	$r0,$r0,0x0
1c0030b8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0030bc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0030c0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0030c4:	4c000020 	jirl	$r0,$r1,0

1c0030c8 <TOUCH_GetBaseVal>:
TOUCH_GetBaseVal():
1c0030c8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0030cc:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0030d0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0030d4:	0015008c 	move	$r12,$r4
1c0030d8:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c0030dc:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c0030e0:	0040898c 	slli.w	$r12,$r12,0x2
1c0030e4:	0015018d 	move	$r13,$r12
1c0030e8:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c0030ec:	0381018c 	ori	$r12,$r12,0x40
1c0030f0:	001031ac 	add.w	$r12,$r13,$r12
1c0030f4:	2880018c 	ld.w	$r12,$r12,0
1c0030f8:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c0030fc:	037ffd8c 	andi	$r12,$r12,0xfff
1c003100:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003104:	00150184 	move	$r4,$r12
1c003108:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00310c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003110:	4c000020 	jirl	$r0,$r1,0

1c003114 <TOUCH_GetCountValue>:
TOUCH_GetCountValue():
1c003114:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003118:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00311c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003120:	0015008c 	move	$r12,$r4
1c003124:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c003128:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c00312c:	0040898c 	slli.w	$r12,$r12,0x2
1c003130:	0015018d 	move	$r13,$r12
1c003134:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c003138:	0382018c 	ori	$r12,$r12,0x80
1c00313c:	001031ac 	add.w	$r12,$r13,$r12
1c003140:	2880018c 	ld.w	$r12,$r12,0
1c003144:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003148:	037ffd8c 	andi	$r12,$r12,0xfff
1c00314c:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003150:	00150184 	move	$r4,$r12
1c003154:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003158:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00315c:	4c000020 	jirl	$r0,$r1,0

1c003160 <Printf_KeyChannel>:
Printf_KeyChannel():
1c003160:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003164:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003168:	2980a076 	st.w	$r22,$r3,40(0x28)
1c00316c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003170:	0015008c 	move	$r12,$r4
1c003174:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c003178:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00317c:	50003400 	b	52(0x34) # 1c0031b0 <Printf_KeyChannel+0x50>
1c003180:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c003184:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003188:	001831ac 	sra.w	$r12,$r13,$r12
1c00318c:	0340058c 	andi	$r12,$r12,0x1
1c003190:	40001580 	beqz	$r12,20(0x14) # 1c0031a4 <Printf_KeyChannel+0x44>
1c003194:	28bfb2c5 	ld.w	$r5,$r22,-20(0xfec)
1c003198:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00319c:	02b15084 	addi.w	$r4,$r4,-940(0xc54)
1c0031a0:	57e9f7ff 	bl	-5644(0xfffe9f4) # 1c001b94 <myprintf>
1c0031a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0031a8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0031ac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0031b0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0031b4:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c0031b8:	6fffc98d 	bgeu	$r12,$r13,-56(0x3ffc8) # 1c003180 <Printf_KeyChannel+0x20>
1c0031bc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0031c0:	02b0d084 	addi.w	$r4,$r4,-972(0xc34)
1c0031c4:	57e9d3ff 	bl	-5680(0xfffe9d0) # 1c001b94 <myprintf>
1c0031c8:	03400000 	andi	$r0,$r0,0x0
1c0031cc:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0031d0:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0031d4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0031d8:	4c000020 	jirl	$r0,$r1,0

1c0031dc <Printf_KeyType>:
Printf_KeyType():
1c0031dc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0031e0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0031e4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0031e8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0031ec:	0015008c 	move	$r12,$r4
1c0031f0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0031f4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0031f8:	0340058c 	andi	$r12,$r12,0x1
1c0031fc:	40001180 	beqz	$r12,16(0x10) # 1c00320c <Printf_KeyType+0x30>
1c003200:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003204:	02afd084 	addi.w	$r4,$r4,-1036(0xbf4)
1c003208:	57e98fff 	bl	-5748(0xfffe98c) # 1c001b94 <myprintf>
1c00320c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003210:	0340098c 	andi	$r12,$r12,0x2
1c003214:	40001180 	beqz	$r12,16(0x10) # 1c003224 <Printf_KeyType+0x48>
1c003218:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00321c:	02af9084 	addi.w	$r4,$r4,-1052(0xbe4)
1c003220:	57e977ff 	bl	-5772(0xfffe974) # 1c001b94 <myprintf>
1c003224:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003228:	0340118c 	andi	$r12,$r12,0x4
1c00322c:	40001180 	beqz	$r12,16(0x10) # 1c00323c <Printf_KeyType+0x60>
1c003230:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003234:	02af5084 	addi.w	$r4,$r4,-1068(0xbd4)
1c003238:	57e95fff 	bl	-5796(0xfffe95c) # 1c001b94 <myprintf>
1c00323c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003240:	0340218c 	andi	$r12,$r12,0x8
1c003244:	40001180 	beqz	$r12,16(0x10) # 1c003254 <Printf_KeyType+0x78>
1c003248:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00324c:	02af2084 	addi.w	$r4,$r4,-1080(0xbc8)
1c003250:	57e947ff 	bl	-5820(0xfffe944) # 1c001b94 <myprintf>
1c003254:	03400000 	andi	$r0,$r0,0x0
1c003258:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c00325c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003260:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003264:	4c000020 	jirl	$r0,$r1,0

1c003268 <Printf_KeyVal>:
Printf_KeyVal():
1c003268:	02bd4063 	addi.w	$r3,$r3,-176(0xf50)
1c00326c:	2982b061 	st.w	$r1,$r3,172(0xac)
1c003270:	2982a076 	st.w	$r22,$r3,168(0xa8)
1c003274:	0282c076 	addi.w	$r22,$r3,176(0xb0)
1c003278:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00327c:	5000d800 	b	216(0xd8) # 1c003354 <Printf_KeyVal+0xec>
1c003280:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003284:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003288:	00150184 	move	$r4,$r12
1c00328c:	57fe8bff 	bl	-376(0xffffe88) # 1c003114 <TOUCH_GetCountValue>
1c003290:	0015008c 	move	$r12,$r4
1c003294:	0015018d 	move	$r13,$r12
1c003298:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00329c:	0040898c 	slli.w	$r12,$r12,0x2
1c0032a0:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c0032a4:	001031cc 	add.w	$r12,$r14,$r12
1c0032a8:	29bdb18d 	st.w	$r13,$r12,-148(0xf6c)
1c0032ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0032b0:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c0032b4:	00150184 	move	$r4,$r12
1c0032b8:	57fe13ff 	bl	-496(0xffffe10) # 1c0030c8 <TOUCH_GetBaseVal>
1c0032bc:	0015008c 	move	$r12,$r4
1c0032c0:	0015018d 	move	$r13,$r12
1c0032c4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0032c8:	0040898c 	slli.w	$r12,$r12,0x2
1c0032cc:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c0032d0:	001031cc 	add.w	$r12,$r14,$r12
1c0032d4:	29be718d 	st.w	$r13,$r12,-100(0xf9c)
1c0032d8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0032dc:	0040898c 	slli.w	$r12,$r12,0x2
1c0032e0:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c0032e4:	001031ac 	add.w	$r12,$r13,$r12
1c0032e8:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c0032ec:	40004980 	beqz	$r12,72(0x48) # 1c003334 <Printf_KeyVal+0xcc>
1c0032f0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0032f4:	0040898c 	slli.w	$r12,$r12,0x2
1c0032f8:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c0032fc:	001031ac 	add.w	$r12,$r13,$r12
1c003300:	28be718d 	ld.w	$r13,$r12,-100(0xf9c)
1c003304:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003308:	0040898c 	slli.w	$r12,$r12,0x2
1c00330c:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003310:	001031cc 	add.w	$r12,$r14,$r12
1c003314:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003318:	001131ad 	sub.w	$r13,$r13,$r12
1c00331c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003320:	0040898c 	slli.w	$r12,$r12,0x2
1c003324:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003328:	001031cc 	add.w	$r12,$r14,$r12
1c00332c:	29bf318d 	st.w	$r13,$r12,-52(0xfcc)
1c003330:	50001800 	b	24(0x18) # 1c003348 <Printf_KeyVal+0xe0>
1c003334:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003338:	0040898c 	slli.w	$r12,$r12,0x2
1c00333c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003340:	001031ac 	add.w	$r12,$r13,$r12
1c003344:	29bf3180 	st.w	$r0,$r12,-52(0xfcc)
1c003348:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00334c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003350:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003354:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003358:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c00335c:	67ff258d 	bge	$r12,$r13,-220(0x3ff24) # 1c003280 <Printf_KeyVal+0x18>
1c003360:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003364:	02aaf084 	addi.w	$r4,$r4,-1348(0xabc)
1c003368:	57e82fff 	bl	-6100(0xfffe82c) # 1c001b94 <myprintf>
1c00336c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003370:	02ab6084 	addi.w	$r4,$r4,-1320(0xad8)
1c003374:	57e823ff 	bl	-6112(0xfffe820) # 1c001b94 <myprintf>
1c003378:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00337c:	50003400 	b	52(0x34) # 1c0033b0 <Printf_KeyVal+0x148>
1c003380:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003384:	0040898c 	slli.w	$r12,$r12,0x2
1c003388:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c00338c:	001031ac 	add.w	$r12,$r13,$r12
1c003390:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003394:	00150185 	move	$r5,$r12
1c003398:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00339c:	02aad084 	addi.w	$r4,$r4,-1356(0xab4)
1c0033a0:	57e7f7ff 	bl	-6156(0xfffe7f4) # 1c001b94 <myprintf>
1c0033a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0033a8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0033ac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0033b0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0033b4:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c0033b8:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c003380 <Printf_KeyVal+0x118>
1c0033bc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0033c0:	02aa6084 	addi.w	$r4,$r4,-1384(0xa98)
1c0033c4:	57e7d3ff 	bl	-6192(0xfffe7d0) # 1c001b94 <myprintf>
1c0033c8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0033cc:	50003400 	b	52(0x34) # 1c003400 <Printf_KeyVal+0x198>
1c0033d0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0033d4:	0040898c 	slli.w	$r12,$r12,0x2
1c0033d8:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c0033dc:	001031ac 	add.w	$r12,$r13,$r12
1c0033e0:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c0033e4:	00150185 	move	$r5,$r12
1c0033e8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0033ec:	02a99084 	addi.w	$r4,$r4,-1436(0xa64)
1c0033f0:	57e7a7ff 	bl	-6236(0xfffe7a4) # 1c001b94 <myprintf>
1c0033f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0033f8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0033fc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003400:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003404:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003408:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c0033d0 <Printf_KeyVal+0x168>
1c00340c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003410:	02a95084 	addi.w	$r4,$r4,-1452(0xa54)
1c003414:	57e783ff 	bl	-6272(0xfffe780) # 1c001b94 <myprintf>
1c003418:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00341c:	50007400 	b	116(0x74) # 1c003490 <Printf_KeyVal+0x228>
1c003420:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003424:	0040898c 	slli.w	$r12,$r12,0x2
1c003428:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c00342c:	001031ac 	add.w	$r12,$r13,$r12
1c003430:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003434:	64002d80 	bge	$r12,$r0,44(0x2c) # 1c003460 <Printf_KeyVal+0x1f8>
1c003438:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00343c:	0040898c 	slli.w	$r12,$r12,0x2
1c003440:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003444:	001031ac 	add.w	$r12,$r13,$r12
1c003448:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c00344c:	00150185 	move	$r5,$r12
1c003450:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003454:	02a87084 	addi.w	$r4,$r4,-1508(0xa1c)
1c003458:	57e73fff 	bl	-6340(0xfffe73c) # 1c001b94 <myprintf>
1c00345c:	50002800 	b	40(0x28) # 1c003484 <Printf_KeyVal+0x21c>
1c003460:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003464:	0040898c 	slli.w	$r12,$r12,0x2
1c003468:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c00346c:	001031ac 	add.w	$r12,$r13,$r12
1c003470:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003474:	00150185 	move	$r5,$r12
1c003478:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00347c:	02a7f084 	addi.w	$r4,$r4,-1540(0x9fc)
1c003480:	57e717ff 	bl	-6380(0xfffe714) # 1c001b94 <myprintf>
1c003484:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003488:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00348c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003490:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003494:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003498:	67ff898d 	bge	$r12,$r13,-120(0x3ff88) # 1c003420 <Printf_KeyVal+0x1b8>
1c00349c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0034a0:	02a55084 	addi.w	$r4,$r4,-1708(0x954)
1c0034a4:	57e6f3ff 	bl	-6416(0xfffe6f0) # 1c001b94 <myprintf>
1c0034a8:	03400000 	andi	$r0,$r0,0x0
1c0034ac:	2882b061 	ld.w	$r1,$r3,172(0xac)
1c0034b0:	2882a076 	ld.w	$r22,$r3,168(0xa8)
1c0034b4:	0282c063 	addi.w	$r3,$r3,176(0xb0)
1c0034b8:	4c000020 	jirl	$r0,$r1,0

1c0034bc <TIM_GetITStatus>:
TIM_GetITStatus():
1c0034bc:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0034c0:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0034c4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0034c8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0034cc:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0034d0:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c0034d4:	2880018d 	ld.w	$r13,$r12,0
1c0034d8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0034dc:	0014b1ac 	and	$r12,$r13,$r12
1c0034e0:	40001180 	beqz	$r12,16(0x10) # 1c0034f0 <TIM_GetITStatus+0x34>
1c0034e4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0034e8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0034ec:	50000800 	b	8(0x8) # 1c0034f4 <TIM_GetITStatus+0x38>
1c0034f0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0034f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034f8:	00150184 	move	$r4,$r12
1c0034fc:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003500:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003504:	4c000020 	jirl	$r0,$r1,0

1c003508 <TIM_ClearIT>:
TIM_ClearIT():
1c003508:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00350c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003510:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003514:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003518:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c00351c:	2880018e 	ld.w	$r14,$r12,0
1c003520:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003524:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003528:	001535cd 	or	$r13,$r14,$r13
1c00352c:	2980018d 	st.w	$r13,$r12,0
1c003530:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003534:	03800d8c 	ori	$r12,$r12,0x3
1c003538:	2a00018c 	ld.bu	$r12,$r12,0
1c00353c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c003540:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003544:	03800d8c 	ori	$r12,$r12,0x3
1c003548:	038005ad 	ori	$r13,$r13,0x1
1c00354c:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c003550:	2900018d 	st.b	$r13,$r12,0
1c003554:	03400000 	andi	$r0,$r0,0x0
1c003558:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00355c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003560:	4c000020 	jirl	$r0,$r1,0

1c003564 <exti_gpioa0_irq_handler>:
exti_gpioa0_irq_handler():
1c003564:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003568:	29803061 	st.w	$r1,$r3,12(0xc)
1c00356c:	29802076 	st.w	$r22,$r3,8(0x8)
1c003570:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003574:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003578:	02a9f0c6 	addi.w	$r6,$r6,-1412(0xa7c)
1c00357c:	02804c05 	addi.w	$r5,$r0,19(0x13)
1c003580:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003584:	02a3f084 	addi.w	$r4,$r4,-1796(0x8fc)
1c003588:	57e60fff 	bl	-6644(0xfffe60c) # 1c001b94 <myprintf>
1c00358c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c003590:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003594:	03808184 	ori	$r4,$r12,0x20
1c003598:	57f987ff 	bl	-1660(0xffff984) # 1c002f1c <EXTI_ClearITPendingBit>
1c00359c:	03400000 	andi	$r0,$r0,0x0
1c0035a0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0035a4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0035a8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0035ac:	4c000020 	jirl	$r0,$r1,0

1c0035b0 <exti_gpioa1_irq_handler>:
exti_gpioa1_irq_handler():
1c0035b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0035b4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0035b8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0035bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0035c0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0035c4:	02a920c6 	addi.w	$r6,$r6,-1464(0xa48)
1c0035c8:	02806005 	addi.w	$r5,$r0,24(0x18)
1c0035cc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0035d0:	02a2c084 	addi.w	$r4,$r4,-1872(0x8b0)
1c0035d4:	57e5c3ff 	bl	-6720(0xfffe5c0) # 1c001b94 <myprintf>
1c0035d8:	02800805 	addi.w	$r5,$r0,2(0x2)
1c0035dc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0035e0:	03808184 	ori	$r4,$r12,0x20
1c0035e4:	57f93bff 	bl	-1736(0xffff938) # 1c002f1c <EXTI_ClearITPendingBit>
1c0035e8:	03400000 	andi	$r0,$r0,0x0
1c0035ec:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0035f0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0035f4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0035f8:	4c000020 	jirl	$r0,$r1,0

1c0035fc <exti_gpioa2_irq_handler>:
exti_gpioa2_irq_handler():
1c0035fc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003600:	29803061 	st.w	$r1,$r3,12(0xc)
1c003604:	29802076 	st.w	$r22,$r3,8(0x8)
1c003608:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00360c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003610:	02a850c6 	addi.w	$r6,$r6,-1516(0xa14)
1c003614:	02807405 	addi.w	$r5,$r0,29(0x1d)
1c003618:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00361c:	02a19084 	addi.w	$r4,$r4,-1948(0x864)
1c003620:	57e577ff 	bl	-6796(0xfffe574) # 1c001b94 <myprintf>
1c003624:	02801005 	addi.w	$r5,$r0,4(0x4)
1c003628:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00362c:	03808184 	ori	$r4,$r12,0x20
1c003630:	57f8efff 	bl	-1812(0xffff8ec) # 1c002f1c <EXTI_ClearITPendingBit>
1c003634:	03400000 	andi	$r0,$r0,0x0
1c003638:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00363c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003640:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003644:	4c000020 	jirl	$r0,$r1,0

1c003648 <exti_gpioa3_irq_handler>:
exti_gpioa3_irq_handler():
1c003648:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00364c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003650:	29802076 	st.w	$r22,$r3,8(0x8)
1c003654:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003658:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00365c:	02a780c6 	addi.w	$r6,$r6,-1568(0x9e0)
1c003660:	02808805 	addi.w	$r5,$r0,34(0x22)
1c003664:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003668:	02a06084 	addi.w	$r4,$r4,-2024(0x818)
1c00366c:	57e52bff 	bl	-6872(0xfffe528) # 1c001b94 <myprintf>
1c003670:	02802005 	addi.w	$r5,$r0,8(0x8)
1c003674:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003678:	03808184 	ori	$r4,$r12,0x20
1c00367c:	57f8a3ff 	bl	-1888(0xffff8a0) # 1c002f1c <EXTI_ClearITPendingBit>
1c003680:	03400000 	andi	$r0,$r0,0x0
1c003684:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003688:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00368c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003690:	4c000020 	jirl	$r0,$r1,0

1c003694 <exti_gpioa4_irq_handler>:
exti_gpioa4_irq_handler():
1c003694:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003698:	29803061 	st.w	$r1,$r3,12(0xc)
1c00369c:	29802076 	st.w	$r22,$r3,8(0x8)
1c0036a0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0036a4:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0036a8:	02a6b0c6 	addi.w	$r6,$r6,-1620(0x9ac)
1c0036ac:	02809c05 	addi.w	$r5,$r0,39(0x27)
1c0036b0:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0036b4:	029f3084 	addi.w	$r4,$r4,1996(0x7cc)
1c0036b8:	57e4dfff 	bl	-6948(0xfffe4dc) # 1c001b94 <myprintf>
1c0036bc:	02804005 	addi.w	$r5,$r0,16(0x10)
1c0036c0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0036c4:	03808184 	ori	$r4,$r12,0x20
1c0036c8:	57f857ff 	bl	-1964(0xffff854) # 1c002f1c <EXTI_ClearITPendingBit>
1c0036cc:	03400000 	andi	$r0,$r0,0x0
1c0036d0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0036d4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0036d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0036dc:	4c000020 	jirl	$r0,$r1,0

1c0036e0 <exti_gpioa5_irq_handler>:
exti_gpioa5_irq_handler():
1c0036e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0036e4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0036e8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0036ec:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0036f0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0036f4:	02a5e0c6 	addi.w	$r6,$r6,-1672(0x978)
1c0036f8:	0280b005 	addi.w	$r5,$r0,44(0x2c)
1c0036fc:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003700:	029e0084 	addi.w	$r4,$r4,1920(0x780)
1c003704:	57e493ff 	bl	-7024(0xfffe490) # 1c001b94 <myprintf>
1c003708:	02808005 	addi.w	$r5,$r0,32(0x20)
1c00370c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003710:	03808184 	ori	$r4,$r12,0x20
1c003714:	57f80bff 	bl	-2040(0xffff808) # 1c002f1c <EXTI_ClearITPendingBit>
1c003718:	03400000 	andi	$r0,$r0,0x0
1c00371c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003720:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003724:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003728:	4c000020 	jirl	$r0,$r1,0

1c00372c <exti_gpioa6_irq_handler>:
exti_gpioa6_irq_handler():
1c00372c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003730:	29803061 	st.w	$r1,$r3,12(0xc)
1c003734:	29802076 	st.w	$r22,$r3,8(0x8)
1c003738:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00373c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003740:	02a510c6 	addi.w	$r6,$r6,-1724(0x944)
1c003744:	0280c405 	addi.w	$r5,$r0,49(0x31)
1c003748:	1c000044 	pcaddu12i	$r4,2(0x2)
1c00374c:	029cd084 	addi.w	$r4,$r4,1844(0x734)
1c003750:	57e447ff 	bl	-7100(0xfffe444) # 1c001b94 <myprintf>
1c003754:	02810005 	addi.w	$r5,$r0,64(0x40)
1c003758:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00375c:	03808184 	ori	$r4,$r12,0x20
1c003760:	57f7bfff 	bl	-2116(0xffff7bc) # 1c002f1c <EXTI_ClearITPendingBit>
1c003764:	03400000 	andi	$r0,$r0,0x0
1c003768:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00376c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003770:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003774:	4c000020 	jirl	$r0,$r1,0

1c003778 <exti_gpioa7_irq_handler>:
exti_gpioa7_irq_handler():
1c003778:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00377c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003780:	29802076 	st.w	$r22,$r3,8(0x8)
1c003784:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003788:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00378c:	02a440c6 	addi.w	$r6,$r6,-1776(0x910)
1c003790:	0280d805 	addi.w	$r5,$r0,54(0x36)
1c003794:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003798:	029ba084 	addi.w	$r4,$r4,1768(0x6e8)
1c00379c:	57e3fbff 	bl	-7176(0xfffe3f8) # 1c001b94 <myprintf>
1c0037a0:	02820005 	addi.w	$r5,$r0,128(0x80)
1c0037a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0037a8:	03808184 	ori	$r4,$r12,0x20
1c0037ac:	57f773ff 	bl	-2192(0xffff770) # 1c002f1c <EXTI_ClearITPendingBit>
1c0037b0:	03400000 	andi	$r0,$r0,0x0
1c0037b4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0037b8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0037bc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0037c0:	4c000020 	jirl	$r0,$r1,0

1c0037c4 <exti_gpiob0_irq_handler>:
exti_gpiob0_irq_handler():
1c0037c4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0037c8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0037cc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0037d0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0037d4:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0037d8:	02a370c6 	addi.w	$r6,$r6,-1828(0x8dc)
1c0037dc:	0280ec05 	addi.w	$r5,$r0,59(0x3b)
1c0037e0:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0037e4:	029a7084 	addi.w	$r4,$r4,1692(0x69c)
1c0037e8:	57e3afff 	bl	-7252(0xfffe3ac) # 1c001b94 <myprintf>
1c0037ec:	02840005 	addi.w	$r5,$r0,256(0x100)
1c0037f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0037f4:	03808184 	ori	$r4,$r12,0x20
1c0037f8:	57f727ff 	bl	-2268(0xffff724) # 1c002f1c <EXTI_ClearITPendingBit>
1c0037fc:	03400000 	andi	$r0,$r0,0x0
1c003800:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003804:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003808:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00380c:	4c000020 	jirl	$r0,$r1,0

1c003810 <exti_gpiob1_irq_handler>:
exti_gpiob1_irq_handler():
1c003810:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003814:	29803061 	st.w	$r1,$r3,12(0xc)
1c003818:	29802076 	st.w	$r22,$r3,8(0x8)
1c00381c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003820:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003824:	02a2a0c6 	addi.w	$r6,$r6,-1880(0x8a8)
1c003828:	02810005 	addi.w	$r5,$r0,64(0x40)
1c00382c:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003830:	02994084 	addi.w	$r4,$r4,1616(0x650)
1c003834:	57e363ff 	bl	-7328(0xfffe360) # 1c001b94 <myprintf>
1c003838:	02880005 	addi.w	$r5,$r0,512(0x200)
1c00383c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003840:	03808184 	ori	$r4,$r12,0x20
1c003844:	57f6dbff 	bl	-2344(0xffff6d8) # 1c002f1c <EXTI_ClearITPendingBit>
1c003848:	03400000 	andi	$r0,$r0,0x0
1c00384c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003850:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003854:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003858:	4c000020 	jirl	$r0,$r1,0

1c00385c <exti_gpiob2_irq_handler>:
exti_gpiob2_irq_handler():
1c00385c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003860:	29803061 	st.w	$r1,$r3,12(0xc)
1c003864:	29802076 	st.w	$r22,$r3,8(0x8)
1c003868:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00386c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003870:	02a1d0c6 	addi.w	$r6,$r6,-1932(0x874)
1c003874:	02811405 	addi.w	$r5,$r0,69(0x45)
1c003878:	1c000044 	pcaddu12i	$r4,2(0x2)
1c00387c:	02981084 	addi.w	$r4,$r4,1540(0x604)
1c003880:	57e317ff 	bl	-7404(0xfffe314) # 1c001b94 <myprintf>
1c003884:	02900005 	addi.w	$r5,$r0,1024(0x400)
1c003888:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00388c:	03808184 	ori	$r4,$r12,0x20
1c003890:	57f68fff 	bl	-2420(0xffff68c) # 1c002f1c <EXTI_ClearITPendingBit>
1c003894:	03400000 	andi	$r0,$r0,0x0
1c003898:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00389c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0038a0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0038a4:	4c000020 	jirl	$r0,$r1,0

1c0038a8 <exti_gpiob3_irq_handler>:
exti_gpiob3_irq_handler():
1c0038a8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038ac:	29803061 	st.w	$r1,$r3,12(0xc)
1c0038b0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0038b4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0038b8:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0038bc:	02a100c6 	addi.w	$r6,$r6,-1984(0x840)
1c0038c0:	02812805 	addi.w	$r5,$r0,74(0x4a)
1c0038c4:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0038c8:	0296e084 	addi.w	$r4,$r4,1464(0x5b8)
1c0038cc:	57e2cbff 	bl	-7480(0xfffe2c8) # 1c001b94 <myprintf>
1c0038d0:	03a00005 	ori	$r5,$r0,0x800
1c0038d4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0038d8:	03808184 	ori	$r4,$r12,0x20
1c0038dc:	57f643ff 	bl	-2496(0xffff640) # 1c002f1c <EXTI_ClearITPendingBit>
1c0038e0:	03400000 	andi	$r0,$r0,0x0
1c0038e4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0038e8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0038ec:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0038f0:	4c000020 	jirl	$r0,$r1,0

1c0038f4 <exti_gpiob4_irq_handler>:
exti_gpiob4_irq_handler():
1c0038f4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038f8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0038fc:	29802076 	st.w	$r22,$r3,8(0x8)
1c003900:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003904:	1c000066 	pcaddu12i	$r6,3(0x3)
1c003908:	02a030c6 	addi.w	$r6,$r6,-2036(0x80c)
1c00390c:	02813c05 	addi.w	$r5,$r0,79(0x4f)
1c003910:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003914:	0295b084 	addi.w	$r4,$r4,1388(0x56c)
1c003918:	57e27fff 	bl	-7556(0xfffe27c) # 1c001b94 <myprintf>
1c00391c:	14000025 	lu12i.w	$r5,1(0x1)
1c003920:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003924:	03808184 	ori	$r4,$r12,0x20
1c003928:	57f5f7ff 	bl	-2572(0xffff5f4) # 1c002f1c <EXTI_ClearITPendingBit>
1c00392c:	03400000 	andi	$r0,$r0,0x0
1c003930:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003934:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003938:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00393c:	4c000020 	jirl	$r0,$r1,0

1c003940 <exti_gpiob5_irq_handler>:
exti_gpiob5_irq_handler():
1c003940:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003944:	29803061 	st.w	$r1,$r3,12(0xc)
1c003948:	29802076 	st.w	$r22,$r3,8(0x8)
1c00394c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003950:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003954:	029f60c6 	addi.w	$r6,$r6,2008(0x7d8)
1c003958:	02815005 	addi.w	$r5,$r0,84(0x54)
1c00395c:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003960:	02948084 	addi.w	$r4,$r4,1312(0x520)
1c003964:	57e233ff 	bl	-7632(0xfffe230) # 1c001b94 <myprintf>
1c003968:	14000045 	lu12i.w	$r5,2(0x2)
1c00396c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003970:	03808184 	ori	$r4,$r12,0x20
1c003974:	57f5abff 	bl	-2648(0xffff5a8) # 1c002f1c <EXTI_ClearITPendingBit>
1c003978:	03400000 	andi	$r0,$r0,0x0
1c00397c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003980:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003984:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003988:	4c000020 	jirl	$r0,$r1,0

1c00398c <exti_gpiob6_irq_handler>:
exti_gpiob6_irq_handler():
1c00398c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003990:	29803061 	st.w	$r1,$r3,12(0xc)
1c003994:	29802076 	st.w	$r22,$r3,8(0x8)
1c003998:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00399c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c0039a0:	029e90c6 	addi.w	$r6,$r6,1956(0x7a4)
1c0039a4:	02816405 	addi.w	$r5,$r0,89(0x59)
1c0039a8:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0039ac:	02935084 	addi.w	$r4,$r4,1236(0x4d4)
1c0039b0:	57e1e7ff 	bl	-7708(0xfffe1e4) # 1c001b94 <myprintf>
1c0039b4:	14000085 	lu12i.w	$r5,4(0x4)
1c0039b8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0039bc:	03808184 	ori	$r4,$r12,0x20
1c0039c0:	57f55fff 	bl	-2724(0xffff55c) # 1c002f1c <EXTI_ClearITPendingBit>
1c0039c4:	03400000 	andi	$r0,$r0,0x0
1c0039c8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0039cc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0039d0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0039d4:	4c000020 	jirl	$r0,$r1,0

1c0039d8 <exti_gpiob7_irq_handler>:
exti_gpiob7_irq_handler():
1c0039d8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0039dc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0039e0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0039e4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0039e8:	1c000046 	pcaddu12i	$r6,2(0x2)
1c0039ec:	029dc0c6 	addi.w	$r6,$r6,1904(0x770)
1c0039f0:	02817805 	addi.w	$r5,$r0,94(0x5e)
1c0039f4:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0039f8:	02922084 	addi.w	$r4,$r4,1160(0x488)
1c0039fc:	57e19bff 	bl	-7784(0xfffe198) # 1c001b94 <myprintf>
1c003a00:	14000105 	lu12i.w	$r5,8(0x8)
1c003a04:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003a08:	03808184 	ori	$r4,$r12,0x20
1c003a0c:	57f513ff 	bl	-2800(0xffff510) # 1c002f1c <EXTI_ClearITPendingBit>
1c003a10:	03400000 	andi	$r0,$r0,0x0
1c003a14:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003a18:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003a1c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003a20:	4c000020 	jirl	$r0,$r1,0

1c003a24 <exti_gpioc0_irq_handler>:
exti_gpioc0_irq_handler():
1c003a24:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003a28:	29803061 	st.w	$r1,$r3,12(0xc)
1c003a2c:	29802076 	st.w	$r22,$r3,8(0x8)
1c003a30:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003a34:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003a38:	029cf0c6 	addi.w	$r6,$r6,1852(0x73c)
1c003a3c:	02819005 	addi.w	$r5,$r0,100(0x64)
1c003a40:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003a44:	0290f084 	addi.w	$r4,$r4,1084(0x43c)
1c003a48:	57e14fff 	bl	-7860(0xfffe14c) # 1c001b94 <myprintf>
1c003a4c:	14000205 	lu12i.w	$r5,16(0x10)
1c003a50:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003a54:	03808184 	ori	$r4,$r12,0x20
1c003a58:	57f4c7ff 	bl	-2876(0xffff4c4) # 1c002f1c <EXTI_ClearITPendingBit>
1c003a5c:	03400000 	andi	$r0,$r0,0x0
1c003a60:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003a64:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003a68:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003a6c:	4c000020 	jirl	$r0,$r1,0

1c003a70 <exti_gpioc1_irq_handler>:
exti_gpioc1_irq_handler():
1c003a70:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003a74:	29803061 	st.w	$r1,$r3,12(0xc)
1c003a78:	29802076 	st.w	$r22,$r3,8(0x8)
1c003a7c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003a80:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003a84:	029c20c6 	addi.w	$r6,$r6,1800(0x708)
1c003a88:	0281a405 	addi.w	$r5,$r0,105(0x69)
1c003a8c:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003a90:	028fc084 	addi.w	$r4,$r4,1008(0x3f0)
1c003a94:	57e103ff 	bl	-7936(0xfffe100) # 1c001b94 <myprintf>
1c003a98:	14000405 	lu12i.w	$r5,32(0x20)
1c003a9c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003aa0:	03808184 	ori	$r4,$r12,0x20
1c003aa4:	57f47bff 	bl	-2952(0xffff478) # 1c002f1c <EXTI_ClearITPendingBit>
1c003aa8:	03400000 	andi	$r0,$r0,0x0
1c003aac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003ab0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003ab4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003ab8:	4c000020 	jirl	$r0,$r1,0

1c003abc <exti_gpioc2_irq_handler>:
exti_gpioc2_irq_handler():
1c003abc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003ac0:	29803061 	st.w	$r1,$r3,12(0xc)
1c003ac4:	29802076 	st.w	$r22,$r3,8(0x8)
1c003ac8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003acc:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003ad0:	029b50c6 	addi.w	$r6,$r6,1748(0x6d4)
1c003ad4:	0281b805 	addi.w	$r5,$r0,110(0x6e)
1c003ad8:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003adc:	028e9084 	addi.w	$r4,$r4,932(0x3a4)
1c003ae0:	57e0b7ff 	bl	-8012(0xfffe0b4) # 1c001b94 <myprintf>
1c003ae4:	14000805 	lu12i.w	$r5,64(0x40)
1c003ae8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003aec:	03808184 	ori	$r4,$r12,0x20
1c003af0:	57f42fff 	bl	-3028(0xffff42c) # 1c002f1c <EXTI_ClearITPendingBit>
1c003af4:	03400000 	andi	$r0,$r0,0x0
1c003af8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003afc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003b00:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003b04:	4c000020 	jirl	$r0,$r1,0

1c003b08 <exti_gpioc3_irq_handler>:
exti_gpioc3_irq_handler():
1c003b08:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003b0c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003b10:	29802076 	st.w	$r22,$r3,8(0x8)
1c003b14:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003b18:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003b1c:	029a80c6 	addi.w	$r6,$r6,1696(0x6a0)
1c003b20:	0281cc05 	addi.w	$r5,$r0,115(0x73)
1c003b24:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003b28:	028d6084 	addi.w	$r4,$r4,856(0x358)
1c003b2c:	57e06bff 	bl	-8088(0xfffe068) # 1c001b94 <myprintf>
1c003b30:	14001005 	lu12i.w	$r5,128(0x80)
1c003b34:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003b38:	03808184 	ori	$r4,$r12,0x20
1c003b3c:	57f3e3ff 	bl	-3104(0xffff3e0) # 1c002f1c <EXTI_ClearITPendingBit>
1c003b40:	03400000 	andi	$r0,$r0,0x0
1c003b44:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003b48:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003b4c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003b50:	4c000020 	jirl	$r0,$r1,0

1c003b54 <exti_gpioc4_irq_handler>:
exti_gpioc4_irq_handler():
1c003b54:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003b58:	29803061 	st.w	$r1,$r3,12(0xc)
1c003b5c:	29802076 	st.w	$r22,$r3,8(0x8)
1c003b60:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003b64:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003b68:	0299b0c6 	addi.w	$r6,$r6,1644(0x66c)
1c003b6c:	0281e005 	addi.w	$r5,$r0,120(0x78)
1c003b70:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003b74:	028c3084 	addi.w	$r4,$r4,780(0x30c)
1c003b78:	57e01fff 	bl	-8164(0xfffe01c) # 1c001b94 <myprintf>
1c003b7c:	14002005 	lu12i.w	$r5,256(0x100)
1c003b80:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003b84:	03808184 	ori	$r4,$r12,0x20
1c003b88:	57f397ff 	bl	-3180(0xffff394) # 1c002f1c <EXTI_ClearITPendingBit>
1c003b8c:	03400000 	andi	$r0,$r0,0x0
1c003b90:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003b94:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003b98:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003b9c:	4c000020 	jirl	$r0,$r1,0

1c003ba0 <exti_gpioc5_irq_handler>:
exti_gpioc5_irq_handler():
1c003ba0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003ba4:	29803061 	st.w	$r1,$r3,12(0xc)
1c003ba8:	29802076 	st.w	$r22,$r3,8(0x8)
1c003bac:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003bb0:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003bb4:	0298e0c6 	addi.w	$r6,$r6,1592(0x638)
1c003bb8:	0281f405 	addi.w	$r5,$r0,125(0x7d)
1c003bbc:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003bc0:	028b0084 	addi.w	$r4,$r4,704(0x2c0)
1c003bc4:	57dfd3ff 	bl	-8240(0xfffdfd0) # 1c001b94 <myprintf>
1c003bc8:	14004005 	lu12i.w	$r5,512(0x200)
1c003bcc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003bd0:	03808184 	ori	$r4,$r12,0x20
1c003bd4:	57f34bff 	bl	-3256(0xffff348) # 1c002f1c <EXTI_ClearITPendingBit>
1c003bd8:	03400000 	andi	$r0,$r0,0x0
1c003bdc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003be0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003be4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003be8:	4c000020 	jirl	$r0,$r1,0

1c003bec <exti_gpioc6_irq_handler>:
exti_gpioc6_irq_handler():
1c003bec:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003bf0:	29803061 	st.w	$r1,$r3,12(0xc)
1c003bf4:	29802076 	st.w	$r22,$r3,8(0x8)
1c003bf8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003bfc:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003c00:	029810c6 	addi.w	$r6,$r6,1540(0x604)
1c003c04:	02820805 	addi.w	$r5,$r0,130(0x82)
1c003c08:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003c0c:	0289d084 	addi.w	$r4,$r4,628(0x274)
1c003c10:	57df87ff 	bl	-8316(0xfffdf84) # 1c001b94 <myprintf>
1c003c14:	14008005 	lu12i.w	$r5,1024(0x400)
1c003c18:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003c1c:	03808184 	ori	$r4,$r12,0x20
1c003c20:	57f2ffff 	bl	-3332(0xffff2fc) # 1c002f1c <EXTI_ClearITPendingBit>
1c003c24:	03400000 	andi	$r0,$r0,0x0
1c003c28:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003c2c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003c30:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003c34:	4c000020 	jirl	$r0,$r1,0

1c003c38 <exti_gpioc7_irq_handler>:
exti_gpioc7_irq_handler():
1c003c38:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003c3c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003c40:	29802076 	st.w	$r22,$r3,8(0x8)
1c003c44:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003c48:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003c4c:	029740c6 	addi.w	$r6,$r6,1488(0x5d0)
1c003c50:	02821c05 	addi.w	$r5,$r0,135(0x87)
1c003c54:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003c58:	0288a084 	addi.w	$r4,$r4,552(0x228)
1c003c5c:	57df3bff 	bl	-8392(0xfffdf38) # 1c001b94 <myprintf>
1c003c60:	14010005 	lu12i.w	$r5,2048(0x800)
1c003c64:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003c68:	03808184 	ori	$r4,$r12,0x20
1c003c6c:	57f2b3ff 	bl	-3408(0xffff2b0) # 1c002f1c <EXTI_ClearITPendingBit>
1c003c70:	03400000 	andi	$r0,$r0,0x0
1c003c74:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003c78:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003c7c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003c80:	4c000020 	jirl	$r0,$r1,0

1c003c84 <exti_gpiod0_irq_handler>:
exti_gpiod0_irq_handler():
1c003c84:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003c88:	29803061 	st.w	$r1,$r3,12(0xc)
1c003c8c:	29802076 	st.w	$r22,$r3,8(0x8)
1c003c90:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003c94:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003c98:	029670c6 	addi.w	$r6,$r6,1436(0x59c)
1c003c9c:	02823005 	addi.w	$r5,$r0,140(0x8c)
1c003ca0:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003ca4:	02877084 	addi.w	$r4,$r4,476(0x1dc)
1c003ca8:	57deefff 	bl	-8468(0xfffdeec) # 1c001b94 <myprintf>
1c003cac:	14020005 	lu12i.w	$r5,4096(0x1000)
1c003cb0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003cb4:	03808184 	ori	$r4,$r12,0x20
1c003cb8:	57f267ff 	bl	-3484(0xffff264) # 1c002f1c <EXTI_ClearITPendingBit>
1c003cbc:	03400000 	andi	$r0,$r0,0x0
1c003cc0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003cc4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003cc8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003ccc:	4c000020 	jirl	$r0,$r1,0

1c003cd0 <exti_gpiod1_irq_handler>:
exti_gpiod1_irq_handler():
1c003cd0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003cd4:	29803061 	st.w	$r1,$r3,12(0xc)
1c003cd8:	29802076 	st.w	$r22,$r3,8(0x8)
1c003cdc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003ce0:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003ce4:	0295a0c6 	addi.w	$r6,$r6,1384(0x568)
1c003ce8:	02824405 	addi.w	$r5,$r0,145(0x91)
1c003cec:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003cf0:	02864084 	addi.w	$r4,$r4,400(0x190)
1c003cf4:	57dea3ff 	bl	-8544(0xfffdea0) # 1c001b94 <myprintf>
1c003cf8:	14040005 	lu12i.w	$r5,8192(0x2000)
1c003cfc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003d00:	03808184 	ori	$r4,$r12,0x20
1c003d04:	57f21bff 	bl	-3560(0xffff218) # 1c002f1c <EXTI_ClearITPendingBit>
1c003d08:	03400000 	andi	$r0,$r0,0x0
1c003d0c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003d10:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003d14:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003d18:	4c000020 	jirl	$r0,$r1,0

1c003d1c <exti_gpiod2_irq_handler>:
exti_gpiod2_irq_handler():
1c003d1c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003d20:	29803061 	st.w	$r1,$r3,12(0xc)
1c003d24:	29802076 	st.w	$r22,$r3,8(0x8)
1c003d28:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003d2c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003d30:	0294d0c6 	addi.w	$r6,$r6,1332(0x534)
1c003d34:	02825805 	addi.w	$r5,$r0,150(0x96)
1c003d38:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003d3c:	02851084 	addi.w	$r4,$r4,324(0x144)
1c003d40:	57de57ff 	bl	-8620(0xfffde54) # 1c001b94 <myprintf>
1c003d44:	14080005 	lu12i.w	$r5,16384(0x4000)
1c003d48:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003d4c:	03808184 	ori	$r4,$r12,0x20
1c003d50:	57f1cfff 	bl	-3636(0xffff1cc) # 1c002f1c <EXTI_ClearITPendingBit>
1c003d54:	03400000 	andi	$r0,$r0,0x0
1c003d58:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003d5c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003d60:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003d64:	4c000020 	jirl	$r0,$r1,0

1c003d68 <exti_gpiod3_irq_handler>:
exti_gpiod3_irq_handler():
1c003d68:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003d6c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003d70:	29802076 	st.w	$r22,$r3,8(0x8)
1c003d74:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003d78:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003d7c:	029400c6 	addi.w	$r6,$r6,1280(0x500)
1c003d80:	02826c05 	addi.w	$r5,$r0,155(0x9b)
1c003d84:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003d88:	0283e084 	addi.w	$r4,$r4,248(0xf8)
1c003d8c:	57de0bff 	bl	-8696(0xfffde08) # 1c001b94 <myprintf>
1c003d90:	14100005 	lu12i.w	$r5,32768(0x8000)
1c003d94:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003d98:	03808184 	ori	$r4,$r12,0x20
1c003d9c:	57f183ff 	bl	-3712(0xffff180) # 1c002f1c <EXTI_ClearITPendingBit>
1c003da0:	03400000 	andi	$r0,$r0,0x0
1c003da4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003da8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003dac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003db0:	4c000020 	jirl	$r0,$r1,0

1c003db4 <exti_gpiod4_irq_handler>:
exti_gpiod4_irq_handler():
1c003db4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003db8:	29803061 	st.w	$r1,$r3,12(0xc)
1c003dbc:	29802076 	st.w	$r22,$r3,8(0x8)
1c003dc0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003dc4:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003dc8:	029330c6 	addi.w	$r6,$r6,1228(0x4cc)
1c003dcc:	02828005 	addi.w	$r5,$r0,160(0xa0)
1c003dd0:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003dd4:	0282b084 	addi.w	$r4,$r4,172(0xac)
1c003dd8:	57ddbfff 	bl	-8772(0xfffddbc) # 1c001b94 <myprintf>
1c003ddc:	14200005 	lu12i.w	$r5,65536(0x10000)
1c003de0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003de4:	03808184 	ori	$r4,$r12,0x20
1c003de8:	57f137ff 	bl	-3788(0xffff134) # 1c002f1c <EXTI_ClearITPendingBit>
1c003dec:	03400000 	andi	$r0,$r0,0x0
1c003df0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003df4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003df8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003dfc:	4c000020 	jirl	$r0,$r1,0

1c003e00 <exti_gpiod5_irq_handler>:
exti_gpiod5_irq_handler():
1c003e00:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003e04:	29803061 	st.w	$r1,$r3,12(0xc)
1c003e08:	29802076 	st.w	$r22,$r3,8(0x8)
1c003e0c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003e10:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003e14:	029260c6 	addi.w	$r6,$r6,1176(0x498)
1c003e18:	02829805 	addi.w	$r5,$r0,166(0xa6)
1c003e1c:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003e20:	02818084 	addi.w	$r4,$r4,96(0x60)
1c003e24:	57dd73ff 	bl	-8848(0xfffdd70) # 1c001b94 <myprintf>
1c003e28:	14400005 	lu12i.w	$r5,131072(0x20000)
1c003e2c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003e30:	03808184 	ori	$r4,$r12,0x20
1c003e34:	57f0ebff 	bl	-3864(0xffff0e8) # 1c002f1c <EXTI_ClearITPendingBit>
1c003e38:	03400000 	andi	$r0,$r0,0x0
1c003e3c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003e40:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003e44:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003e48:	4c000020 	jirl	$r0,$r1,0

1c003e4c <exti_gpiod6_irq_handler>:
exti_gpiod6_irq_handler():
1c003e4c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003e50:	29803061 	st.w	$r1,$r3,12(0xc)
1c003e54:	29802076 	st.w	$r22,$r3,8(0x8)
1c003e58:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003e5c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003e60:	029190c6 	addi.w	$r6,$r6,1124(0x464)
1c003e64:	0282ac05 	addi.w	$r5,$r0,171(0xab)
1c003e68:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003e6c:	02805084 	addi.w	$r4,$r4,20(0x14)
1c003e70:	57dd27ff 	bl	-8924(0xfffdd24) # 1c001b94 <myprintf>
1c003e74:	14800005 	lu12i.w	$r5,262144(0x40000)
1c003e78:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003e7c:	03808184 	ori	$r4,$r12,0x20
1c003e80:	57f09fff 	bl	-3940(0xffff09c) # 1c002f1c <EXTI_ClearITPendingBit>
1c003e84:	03400000 	andi	$r0,$r0,0x0
1c003e88:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003e8c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003e90:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003e94:	4c000020 	jirl	$r0,$r1,0

1c003e98 <exti_gpiod7_irq_handler>:
exti_gpiod7_irq_handler():
1c003e98:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003e9c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003ea0:	29802076 	st.w	$r22,$r3,8(0x8)
1c003ea4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003ea8:	1c000046 	pcaddu12i	$r6,2(0x2)
1c003eac:	0290c0c6 	addi.w	$r6,$r6,1072(0x430)
1c003eb0:	0282c005 	addi.w	$r5,$r0,176(0xb0)
1c003eb4:	1c000044 	pcaddu12i	$r4,2(0x2)
1c003eb8:	02bf2084 	addi.w	$r4,$r4,-56(0xfc8)
1c003ebc:	57dcdbff 	bl	-9000(0xfffdcd8) # 1c001b94 <myprintf>
1c003ec0:	15000005 	lu12i.w	$r5,-524288(0x80000)
1c003ec4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003ec8:	03808184 	ori	$r4,$r12,0x20
1c003ecc:	57f053ff 	bl	-4016(0xffff050) # 1c002f1c <EXTI_ClearITPendingBit>
1c003ed0:	03400000 	andi	$r0,$r0,0x0
1c003ed4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003ed8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003edc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003ee0:	4c000020 	jirl	$r0,$r1,0

1c003ee4 <ext_handler>:
ext_handler():
1c003ee4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003ee8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003eec:	29806076 	st.w	$r22,$r3,24(0x18)
1c003ef0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003ef4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003ef8:	0380f18c 	ori	$r12,$r12,0x3c
1c003efc:	1402000d 	lu12i.w	$r13,4096(0x1000)
1c003f00:	2980018d 	st.w	$r13,$r12,0
1c003f04:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003f08:	0380818c 	ori	$r12,$r12,0x20
1c003f0c:	2880318c 	ld.w	$r12,$r12,12(0xc)
1c003f10:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c003f14:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003f18:	0380818c 	ori	$r12,$r12,0x20
1c003f1c:	2880018c 	ld.w	$r12,$r12,0
1c003f20:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c003f24:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c003f28:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c003f2c:	0014b1ac 	and	$r12,$r13,$r12
1c003f30:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c003f34:	03400000 	andi	$r0,$r0,0x0
1c003f38:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003f3c:	50004000 	b	64(0x40) # 1c003f7c <ext_handler+0x98>
1c003f40:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c003f44:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f48:	0017b1ac 	srl.w	$r12,$r13,$r12
1c003f4c:	0340058c 	andi	$r12,$r12,0x1
1c003f50:	40002180 	beqz	$r12,32(0x20) # 1c003f70 <ext_handler+0x8c>
1c003f54:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c003f58:	02bf61ad 	addi.w	$r13,$r13,-40(0xfd8)
1c003f5c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f60:	0040898c 	slli.w	$r12,$r12,0x2
1c003f64:	001031ac 	add.w	$r12,$r13,$r12
1c003f68:	2880018c 	ld.w	$r12,$r12,0
1c003f6c:	4c000181 	jirl	$r1,$r12,0
1c003f70:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003f74:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003f78:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003f7c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003f80:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c003f84:	6fffbd8d 	bgeu	$r12,$r13,-68(0x3ffbc) # 1c003f40 <ext_handler+0x5c>
1c003f88:	03400000 	andi	$r0,$r0,0x0
1c003f8c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003f90:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003f94:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003f98:	4c000020 	jirl	$r0,$r1,0

1c003f9c <TIMER_WAKE_INT>:
TIMER_WAKE_INT():
1c003f9c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003fa0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003fa4:	29806076 	st.w	$r22,$r3,24(0x18)
1c003fa8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003fac:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003fb0:	0380f18c 	ori	$r12,$r12,0x3c
1c003fb4:	1400020d 	lu12i.w	$r13,16(0x10)
1c003fb8:	2980018d 	st.w	$r13,$r12,0
1c003fbc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003fc0:	0380118c 	ori	$r12,$r12,0x4
1c003fc4:	2880018c 	ld.w	$r12,$r12,0
1c003fc8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003fcc:	57f0a3ff 	bl	-3936(0xffff0a0) # 1c00306c <WDG_DogFeed>
1c003fd0:	02801804 	addi.w	$r4,$r0,6(0x6)
1c003fd4:	57eb27ff 	bl	-5340(0xfffeb24) # 1c002af8 <Wake_Set>
1c003fd8:	03400000 	andi	$r0,$r0,0x0
1c003fdc:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003fe0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003fe4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003fe8:	4c000020 	jirl	$r0,$r1,0

1c003fec <TOUCH>:
TOUCH():
1c003fec:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003ff0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003ff4:	29806076 	st.w	$r22,$r3,24(0x18)
1c003ff8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003ffc:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004000:	0380118c 	ori	$r12,$r12,0x4
1c004004:	2880018c 	ld.w	$r12,$r12,0
1c004008:	0044c18c 	srli.w	$r12,$r12,0x10
1c00400c:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c004010:	037ffd8c 	andi	$r12,$r12,0xfff
1c004014:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c004018:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c00401c:	0380118c 	ori	$r12,$r12,0x4
1c004020:	2880018c 	ld.w	$r12,$r12,0
1c004024:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004028:	03403d8c 	andi	$r12,$r12,0xf
1c00402c:	293fb6cc 	st.b	$r12,$r22,-19(0xfed)
1c004030:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004034:	0380f18c 	ori	$r12,$r12,0x3c
1c004038:	1400040d 	lu12i.w	$r13,32(0x20)
1c00403c:	2980018d 	st.w	$r13,$r12,0
1c004040:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004044:	0380118c 	ori	$r12,$r12,0x4
1c004048:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c00404c:	2980018d 	st.w	$r13,$r12,0
1c004050:	2a3fb6cc 	ld.bu	$r12,$r22,-19(0xfed)
1c004054:	00150184 	move	$r4,$r12
1c004058:	57f187ff 	bl	-3708(0xffff184) # 1c0031dc <Printf_KeyType>
1c00405c:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c004060:	00150184 	move	$r4,$r12
1c004064:	57f0ffff 	bl	-3844(0xffff0fc) # 1c003160 <Printf_KeyChannel>
1c004068:	57f203ff 	bl	-3584(0xffff200) # 1c003268 <Printf_KeyVal>
1c00406c:	03400000 	andi	$r0,$r0,0x0
1c004070:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004074:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004078:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00407c:	4c000020 	jirl	$r0,$r1,0

1c004080 <UART2_INT>:
UART2_INT():
1c004080:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004084:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004088:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00408c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004090:	0380f18c 	ori	$r12,$r12,0x3c
1c004094:	1400080d 	lu12i.w	$r13,64(0x40)
1c004098:	2980018d 	st.w	$r13,$r12,0
1c00409c:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c0040a0:	0380098c 	ori	$r12,$r12,0x2
1c0040a4:	2a00018c 	ld.bu	$r12,$r12,0
1c0040a8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0040ac:	03400000 	andi	$r0,$r0,0x0
1c0040b0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0040b4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0040b8:	4c000020 	jirl	$r0,$r1,0

1c0040bc <BAT_FAIL>:
BAT_FAIL():
1c0040bc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0040c0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0040c4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0040c8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0040cc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0040d0:	0380118c 	ori	$r12,$r12,0x4
1c0040d4:	2880018c 	ld.w	$r12,$r12,0
1c0040d8:	0044cd8c 	srli.w	$r12,$r12,0x13
1c0040dc:	03407d8c 	andi	$r12,$r12,0x1f
1c0040e0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0040e4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0040e8:	0380118c 	ori	$r12,$r12,0x4
1c0040ec:	2880018e 	ld.w	$r14,$r12,0
1c0040f0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0040f4:	0380f18c 	ori	$r12,$r12,0x3c
1c0040f8:	1401f00d 	lu12i.w	$r13,3968(0xf80)
1c0040fc:	0014b5cd 	and	$r13,$r14,$r13
1c004100:	2980018d 	st.w	$r13,$r12,0
1c004104:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004108:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c00410c:	6800718d 	bltu	$r12,$r13,112(0x70) # 1c00417c <BAT_FAIL+0xc0>
1c004110:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004114:	0040898d 	slli.w	$r13,$r12,0x2
1c004118:	1c00004c 	pcaddu12i	$r12,2(0x2)
1c00411c:	02ba518c 	addi.w	$r12,$r12,-364(0xe94)
1c004120:	001031ac 	add.w	$r12,$r13,$r12
1c004124:	2880018c 	ld.w	$r12,$r12,0
1c004128:	4c000180 	jirl	$r0,$r12,0
1c00412c:	1c000044 	pcaddu12i	$r4,2(0x2)
1c004130:	02b65084 	addi.w	$r4,$r4,-620(0xd94)
1c004134:	57da63ff 	bl	-9632(0xfffda60) # 1c001b94 <myprintf>
1c004138:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00413c:	0380118c 	ori	$r12,$r12,0x4
1c004140:	29800180 	st.w	$r0,$r12,0
1c004144:	50003c00 	b	60(0x3c) # 1c004180 <BAT_FAIL+0xc4>
1c004148:	1c000044 	pcaddu12i	$r4,2(0x2)
1c00414c:	02b68084 	addi.w	$r4,$r4,-608(0xda0)
1c004150:	57da47ff 	bl	-9660(0xfffda44) # 1c001b94 <myprintf>
1c004154:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004158:	0380118c 	ori	$r12,$r12,0x4
1c00415c:	2880018e 	ld.w	$r14,$r12,0
1c004160:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004164:	0380118c 	ori	$r12,$r12,0x4
1c004168:	15fffeed 	lu12i.w	$r13,-9(0xffff7)
1c00416c:	03bffdad 	ori	$r13,$r13,0xfff
1c004170:	0014b5cd 	and	$r13,$r14,$r13
1c004174:	2980018d 	st.w	$r13,$r12,0
1c004178:	50000800 	b	8(0x8) # 1c004180 <BAT_FAIL+0xc4>
1c00417c:	03400000 	andi	$r0,$r0,0x0
1c004180:	03400000 	andi	$r0,$r0,0x0
1c004184:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004188:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00418c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004190:	4c000020 	jirl	$r0,$r1,0

1c004194 <intc_handler>:
intc_handler():
1c004194:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004198:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00419c:	29806076 	st.w	$r22,$r3,24(0x18)
1c0041a0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0041a4:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c0041a8:	0380158c 	ori	$r12,$r12,0x5
1c0041ac:	2a00018c 	ld.bu	$r12,$r12,0
1c0041b0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0041b4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0041b8:	0340058c 	andi	$r12,$r12,0x1
1c0041bc:	40001d80 	beqz	$r12,28(0x1c) # 1c0041d8 <intc_handler+0x44>
1c0041c0:	02840004 	addi.w	$r4,$r0,256(0x100)
1c0041c4:	57f2fbff 	bl	-3336(0xffff2f8) # 1c0034bc <TIM_GetITStatus>
1c0041c8:	0015008c 	move	$r12,$r4
1c0041cc:	40000d80 	beqz	$r12,12(0xc) # 1c0041d8 <intc_handler+0x44>
1c0041d0:	02840004 	addi.w	$r4,$r0,256(0x100)
1c0041d4:	57f337ff 	bl	-3276(0xffff334) # 1c003508 <TIM_ClearIT>
1c0041d8:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0041dc:	0340218c 	andi	$r12,$r12,0x8
1c0041e0:	4000f180 	beqz	$r12,240(0xf0) # 1c0042d0 <intc_handler+0x13c>
1c0041e4:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c0041e8:	0380098c 	ori	$r12,$r12,0x2
1c0041ec:	2a00018c 	ld.bu	$r12,$r12,0
1c0041f0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0041f4:	0340118c 	andi	$r12,$r12,0x4
1c0041f8:	4000d980 	beqz	$r12,216(0xd8) # 1c0042d0 <intc_handler+0x13c>
1c0041fc:	5000bc00 	b	188(0xbc) # 1c0042b8 <intc_handler+0x124>
1c004200:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c004204:	57e183ff 	bl	-7808(0xfffe180) # 1c002384 <UART_ReceiveData>
1c004208:	0015008c 	move	$r12,$r4
1c00420c:	0015018d 	move	$r13,$r12
1c004210:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004214:	02b7c18c 	addi.w	$r12,$r12,-528(0xdf0)
1c004218:	2900018d 	st.b	$r13,$r12,0
1c00421c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c004220:	1cc7ff85 	pcaddu12i	$r5,409596(0x63ffc)
1c004224:	02b780a5 	addi.w	$r5,$r5,-544(0xde0)
1c004228:	1cc7ffa4 	pcaddu12i	$r4,409597(0x63ffd)
1c00422c:	28b7a084 	ld.w	$r4,$r4,-536(0xde8)
1c004230:	54146c00 	bl	5228(0x146c) # 1c00569c <Queue_Wirte>
1c004234:	1cc7ffa4 	pcaddu12i	$r4,409597(0x63ffd)
1c004238:	28b77084 	ld.w	$r4,$r4,-548(0xddc)
1c00423c:	54134000 	bl	4928(0x1340) # 1c00557c <Queue_isEmpty>
1c004240:	0015008c 	move	$r12,$r4
1c004244:	44005180 	bnez	$r12,80(0x50) # 1c004294 <intc_handler+0x100>
1c004248:	1cc7ffa4 	pcaddu12i	$r4,409597(0x63ffd)
1c00424c:	28b72084 	ld.w	$r4,$r4,-568(0xdc8)
1c004250:	54137c00 	bl	4988(0x137c) # 1c0055cc <Queue_HadUse>
1c004254:	0015008c 	move	$r12,$r4
1c004258:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00425c:	1cc7ffac 	pcaddu12i	$r12,409597(0x63ffd)
1c004260:	28b6b18c 	ld.w	$r12,$r12,-596(0xdac)
1c004264:	2900018d 	st.b	$r13,$r12,0
1c004268:	1cc7ffac 	pcaddu12i	$r12,409597(0x63ffd)
1c00426c:	28b6818c 	ld.w	$r12,$r12,-608(0xda0)
1c004270:	2a00018c 	ld.bu	$r12,$r12,0
1c004274:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c004278:	00150186 	move	$r6,$r12
1c00427c:	1cc7ffa5 	pcaddu12i	$r5,409597(0x63ffd)
1c004280:	28b670a5 	ld.w	$r5,$r5,-612(0xd9c)
1c004284:	1cc7ffa4 	pcaddu12i	$r4,409597(0x63ffd)
1c004288:	28b63084 	ld.w	$r4,$r4,-628(0xd8c)
1c00428c:	5414ec00 	bl	5356(0x14ec) # 1c005778 <Queue_Read>
1c004290:	50001800 	b	24(0x18) # 1c0042a8 <intc_handler+0x114>
1c004294:	0284b006 	addi.w	$r6,$r0,300(0x12c)
1c004298:	00150005 	move	$r5,$r0
1c00429c:	1cc7ffa4 	pcaddu12i	$r4,409597(0x63ffd)
1c0042a0:	28b5f084 	ld.w	$r4,$r4,-644(0xd7c)
1c0042a4:	57ec1bff 	bl	-5096(0xfffec18) # 1c002ebc <memset>
1c0042a8:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c0042ac:	03800d8c 	ori	$r12,$r12,0x3
1c0042b0:	0280200d 	addi.w	$r13,$r0,8(0x8)
1c0042b4:	2900018d 	st.b	$r13,$r12,0
1c0042b8:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c0042bc:	0380158c 	ori	$r12,$r12,0x5
1c0042c0:	2a00018c 	ld.bu	$r12,$r12,0
1c0042c4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0042c8:	0340058c 	andi	$r12,$r12,0x1
1c0042cc:	47ff359f 	bnez	$r12,-204(0x7fff34) # 1c004200 <intc_handler+0x6c>
1c0042d0:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c0042d4:	03800d8c 	ori	$r12,$r12,0x3
1c0042d8:	02bffc0d 	addi.w	$r13,$r0,-1(0xfff)
1c0042dc:	2900018d 	st.b	$r13,$r12,0
1c0042e0:	03400000 	andi	$r0,$r0,0x0
1c0042e4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0042e8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0042ec:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0042f0:	4c000020 	jirl	$r0,$r1,0

1c0042f4 <TIMER_HANDLER>:
TIMER_HANDLER():
1c0042f4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0042f8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0042fc:	29802076 	st.w	$r22,$r3,8(0x8)
1c004300:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004304:	57e7d3ff 	bl	-6192(0xfffe7d0) # 1c002ad4 <Set_Timer_clear>
1c004308:	1c000044 	pcaddu12i	$r4,2(0x2)
1c00430c:	02b01084 	addi.w	$r4,$r4,-1020(0xc04)
1c004310:	57d887ff 	bl	-10108(0xfffd884) # 1c001b94 <myprintf>
1c004314:	57e7a3ff 	bl	-6240(0xfffe7a0) # 1c002ab4 <Set_Timer_stop>
1c004318:	03400000 	andi	$r0,$r0,0x0
1c00431c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004320:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004324:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004328:	4c000020 	jirl	$r0,$r1,0

1c00432c <IIC_Delay>:
IIC_Delay():
1c00432c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004330:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004334:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004338:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00433c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004340:	50001000 	b	16(0x10) # 1c004350 <IIC_Delay+0x24>
1c004344:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004348:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c00434c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004350:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004354:	47fff19f 	bnez	$r12,-16(0x7ffff0) # 1c004344 <IIC_Delay+0x18>
1c004358:	03400000 	andi	$r0,$r0,0x0
1c00435c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004360:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004364:	4c000020 	jirl	$r0,$r1,0

1c004368 <IIC_Init>:
IIC_Init():
1c004368:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00436c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004370:	29802076 	st.w	$r22,$r3,8(0x8)
1c004374:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004378:	00150005 	move	$r5,$r0
1c00437c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004380:	57d2d7ff 	bl	-11564(0xfffd2d4) # 1c001654 <gpio_pin_remap>
1c004384:	00150005 	move	$r5,$r0
1c004388:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c00438c:	57d2cbff 	bl	-11576(0xfffd2c8) # 1c001654 <gpio_pin_remap>
1c004390:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004394:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004398:	57d4cbff 	bl	-11064(0xfffd4c8) # 1c001860 <gpio_set_direction>
1c00439c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0043a0:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0043a4:	57d4bfff 	bl	-11076(0xfffd4bc) # 1c001860 <gpio_set_direction>
1c0043a8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0043ac:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0043b0:	57d22fff 	bl	-11732(0xfffd22c) # 1c0015dc <gpio_write_pin>
1c0043b4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0043b8:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0043bc:	57d223ff 	bl	-11744(0xfffd220) # 1c0015dc <gpio_write_pin>
1c0043c0:	03400000 	andi	$r0,$r0,0x0
1c0043c4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043c8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043cc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0043d0:	4c000020 	jirl	$r0,$r1,0

1c0043d4 <SDA_IN>:
SDA_IN():
1c0043d4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0043d8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0043dc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0043e0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0043e4:	00150005 	move	$r5,$r0
1c0043e8:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0043ec:	57d477ff 	bl	-11148(0xfffd474) # 1c001860 <gpio_set_direction>
1c0043f0:	03400000 	andi	$r0,$r0,0x0
1c0043f4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043f8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043fc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004400:	4c000020 	jirl	$r0,$r1,0

1c004404 <SDA_OUT>:
SDA_OUT():
1c004404:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004408:	29803061 	st.w	$r1,$r3,12(0xc)
1c00440c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004410:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004414:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004418:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00441c:	57d447ff 	bl	-11196(0xfffd444) # 1c001860 <gpio_set_direction>
1c004420:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004424:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004428:	57d1b7ff 	bl	-11852(0xfffd1b4) # 1c0015dc <gpio_write_pin>
1c00442c:	03400000 	andi	$r0,$r0,0x0
1c004430:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004434:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004438:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00443c:	4c000020 	jirl	$r0,$r1,0

1c004440 <IIC_Start>:
IIC_Start():
1c004440:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004444:	29803061 	st.w	$r1,$r3,12(0xc)
1c004448:	29802076 	st.w	$r22,$r3,8(0x8)
1c00444c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004450:	57ffb7ff 	bl	-76(0xfffffb4) # 1c004404 <SDA_OUT>
1c004454:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004458:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00445c:	57d183ff 	bl	-11904(0xfffd180) # 1c0015dc <gpio_write_pin>
1c004460:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004464:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004468:	57d177ff 	bl	-11916(0xfffd174) # 1c0015dc <gpio_write_pin>
1c00446c:	57fec3ff 	bl	-320(0xffffec0) # 1c00432c <IIC_Delay>
1c004470:	00150005 	move	$r5,$r0
1c004474:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004478:	57d167ff 	bl	-11932(0xfffd164) # 1c0015dc <gpio_write_pin>
1c00447c:	57feb3ff 	bl	-336(0xffffeb0) # 1c00432c <IIC_Delay>
1c004480:	00150005 	move	$r5,$r0
1c004484:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004488:	57d157ff 	bl	-11948(0xfffd154) # 1c0015dc <gpio_write_pin>
1c00448c:	03400000 	andi	$r0,$r0,0x0
1c004490:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004494:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004498:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00449c:	4c000020 	jirl	$r0,$r1,0

1c0044a0 <IIC_Stop>:
IIC_Stop():
1c0044a0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0044a4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0044a8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0044ac:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0044b0:	57ff57ff 	bl	-172(0xfffff54) # 1c004404 <SDA_OUT>
1c0044b4:	00150005 	move	$r5,$r0
1c0044b8:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0044bc:	57d123ff 	bl	-12000(0xfffd120) # 1c0015dc <gpio_write_pin>
1c0044c0:	00150005 	move	$r5,$r0
1c0044c4:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0044c8:	57d117ff 	bl	-12012(0xfffd114) # 1c0015dc <gpio_write_pin>
1c0044cc:	57fe63ff 	bl	-416(0xffffe60) # 1c00432c <IIC_Delay>
1c0044d0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0044d4:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0044d8:	57d107ff 	bl	-12028(0xfffd104) # 1c0015dc <gpio_write_pin>
1c0044dc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0044e0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0044e4:	57d0fbff 	bl	-12040(0xfffd0f8) # 1c0015dc <gpio_write_pin>
1c0044e8:	57fe47ff 	bl	-444(0xffffe44) # 1c00432c <IIC_Delay>
1c0044ec:	03400000 	andi	$r0,$r0,0x0
1c0044f0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0044f4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0044f8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0044fc:	4c000020 	jirl	$r0,$r1,0

1c004500 <IIC_Wait_Ack>:
IIC_Wait_Ack():
1c004500:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004504:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004508:	29806076 	st.w	$r22,$r3,24(0x18)
1c00450c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004510:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004514:	57fec3ff 	bl	-320(0xffffec0) # 1c0043d4 <SDA_IN>
1c004518:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00451c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004520:	57d0bfff 	bl	-12100(0xfffd0bc) # 1c0015dc <gpio_write_pin>
1c004524:	57fe0bff 	bl	-504(0xffffe08) # 1c00432c <IIC_Delay>
1c004528:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00452c:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004530:	57d0afff 	bl	-12116(0xfffd0ac) # 1c0015dc <gpio_write_pin>
1c004534:	57fdfbff 	bl	-520(0xffffdf8) # 1c00432c <IIC_Delay>
1c004538:	50002800 	b	40(0x28) # 1c004560 <IIC_Wait_Ack+0x60>
1c00453c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004540:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004544:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004548:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00454c:	0283e80c 	addi.w	$r12,$r0,250(0xfa)
1c004550:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c004560 <IIC_Wait_Ack+0x60>
1c004554:	57ff4fff 	bl	-180(0xfffff4c) # 1c0044a0 <IIC_Stop>
1c004558:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00455c:	50002400 	b	36(0x24) # 1c004580 <IIC_Wait_Ack+0x80>
1c004560:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004564:	57d02bff 	bl	-12248(0xfffd028) # 1c00158c <gpio_get_pin>
1c004568:	0015008c 	move	$r12,$r4
1c00456c:	47ffd19f 	bnez	$r12,-48(0x7fffd0) # 1c00453c <IIC_Wait_Ack+0x3c>
1c004570:	00150005 	move	$r5,$r0
1c004574:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004578:	57d067ff 	bl	-12188(0xfffd064) # 1c0015dc <gpio_write_pin>
1c00457c:	0015000c 	move	$r12,$r0
1c004580:	00150184 	move	$r4,$r12
1c004584:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004588:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00458c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004590:	4c000020 	jirl	$r0,$r1,0

1c004594 <IIC_Send_Byte>:
IIC_Send_Byte():
1c004594:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c004598:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00459c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0045a0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0045a4:	0015008c 	move	$r12,$r4
1c0045a8:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c0045ac:	57fe5bff 	bl	-424(0xffffe58) # 1c004404 <SDA_OUT>
1c0045b0:	00150005 	move	$r5,$r0
1c0045b4:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0045b8:	57d027ff 	bl	-12252(0xfffd024) # 1c0015dc <gpio_write_pin>
1c0045bc:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0045c0:	50006000 	b	96(0x60) # 1c004620 <IIC_Send_Byte+0x8c>
1c0045c4:	283f7ecc 	ld.b	$r12,$r22,-33(0xfdf)
1c0045c8:	64001580 	bge	$r12,$r0,20(0x14) # 1c0045dc <IIC_Send_Byte+0x48>
1c0045cc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0045d0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0045d4:	57d00bff 	bl	-12280(0xfffd008) # 1c0015dc <gpio_write_pin>
1c0045d8:	50001000 	b	16(0x10) # 1c0045e8 <IIC_Send_Byte+0x54>
1c0045dc:	00150005 	move	$r5,$r0
1c0045e0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0045e4:	57cffbff 	bl	-12296(0xfffcff8) # 1c0015dc <gpio_write_pin>
1c0045e8:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c0045ec:	0040858c 	slli.w	$r12,$r12,0x1
1c0045f0:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c0045f4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0045f8:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0045fc:	57cfe3ff 	bl	-12320(0xfffcfe0) # 1c0015dc <gpio_write_pin>
1c004600:	57fd2fff 	bl	-724(0xffffd2c) # 1c00432c <IIC_Delay>
1c004604:	00150005 	move	$r5,$r0
1c004608:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c00460c:	57cfd3ff 	bl	-12336(0xfffcfd0) # 1c0015dc <gpio_write_pin>
1c004610:	57fd1fff 	bl	-740(0xffffd1c) # 1c00432c <IIC_Delay>
1c004614:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004618:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00461c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004620:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c004624:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c004628:	6fff9d8d 	bgeu	$r12,$r13,-100(0x3ff9c) # 1c0045c4 <IIC_Send_Byte+0x30>
1c00462c:	03400000 	andi	$r0,$r0,0x0
1c004630:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c004634:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c004638:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00463c:	4c000020 	jirl	$r0,$r1,0

1c004640 <OLED_Hardware_Init>:
OLED_Hardware_Init():
1c004640:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004644:	29803061 	st.w	$r1,$r3,12(0xc)
1c004648:	29802076 	st.w	$r22,$r3,8(0x8)
1c00464c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004650:	57fd1bff 	bl	-744(0xffffd18) # 1c004368 <IIC_Init>
1c004654:	03400000 	andi	$r0,$r0,0x0
1c004658:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00465c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004660:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004664:	4c000020 	jirl	$r0,$r1,0

1c004668 <OLED_WR_Byte>:
OLED_WR_Byte():
1c004668:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00466c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004670:	29806076 	st.w	$r22,$r3,24(0x18)
1c004674:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004678:	0015008c 	move	$r12,$r4
1c00467c:	001500ad 	move	$r13,$r5
1c004680:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004684:	001501ac 	move	$r12,$r13
1c004688:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c00468c:	57fdb7ff 	bl	-588(0xffffdb4) # 1c004440 <IIC_Start>
1c004690:	0281e004 	addi.w	$r4,$r0,120(0x78)
1c004694:	57ff03ff 	bl	-256(0xfffff00) # 1c004594 <IIC_Send_Byte>
1c004698:	57fe6bff 	bl	-408(0xffffe68) # 1c004500 <IIC_Wait_Ack>
1c00469c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0046a0:	00150184 	move	$r4,$r12
1c0046a4:	57fef3ff 	bl	-272(0xffffef0) # 1c004594 <IIC_Send_Byte>
1c0046a8:	57fe5bff 	bl	-424(0xffffe58) # 1c004500 <IIC_Wait_Ack>
1c0046ac:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0046b0:	00150184 	move	$r4,$r12
1c0046b4:	57fee3ff 	bl	-288(0xffffee0) # 1c004594 <IIC_Send_Byte>
1c0046b8:	57fe4bff 	bl	-440(0xffffe48) # 1c004500 <IIC_Wait_Ack>
1c0046bc:	57fde7ff 	bl	-540(0xffffde4) # 1c0044a0 <IIC_Stop>
1c0046c0:	03400000 	andi	$r0,$r0,0x0
1c0046c4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0046c8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0046cc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0046d0:	4c000020 	jirl	$r0,$r1,0

1c0046d4 <OLED_Set_Pos>:
OLED_Set_Pos():
1c0046d4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0046d8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0046dc:	29806076 	st.w	$r22,$r3,24(0x18)
1c0046e0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0046e4:	0015008c 	move	$r12,$r4
1c0046e8:	001500ad 	move	$r13,$r5
1c0046ec:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0046f0:	001501ac 	move	$r12,$r13
1c0046f4:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0046f8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0046fc:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c004700:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004704:	00150005 	move	$r5,$r0
1c004708:	00150184 	move	$r4,$r12
1c00470c:	57ff5fff 	bl	-164(0xfffff5c) # 1c004668 <OLED_WR_Byte>
1c004710:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004714:	0044918c 	srli.w	$r12,$r12,0x4
1c004718:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00471c:	0380418c 	ori	$r12,$r12,0x10
1c004720:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004724:	00150005 	move	$r5,$r0
1c004728:	00150184 	move	$r4,$r12
1c00472c:	57ff3fff 	bl	-196(0xfffff3c) # 1c004668 <OLED_WR_Byte>
1c004730:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004734:	03403d8c 	andi	$r12,$r12,0xf
1c004738:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00473c:	00150005 	move	$r5,$r0
1c004740:	00150184 	move	$r4,$r12
1c004744:	57ff27ff 	bl	-220(0xfffff24) # 1c004668 <OLED_WR_Byte>
1c004748:	03400000 	andi	$r0,$r0,0x0
1c00474c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004750:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004754:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004758:	4c000020 	jirl	$r0,$r1,0

1c00475c <OLED_Clear>:
OLED_Clear():
1c00475c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004760:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004764:	29806076 	st.w	$r22,$r3,24(0x18)
1c004768:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00476c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004770:	50006800 	b	104(0x68) # 1c0047d8 <OLED_Clear+0x7c>
1c004774:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004778:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c00477c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004780:	00150005 	move	$r5,$r0
1c004784:	00150184 	move	$r4,$r12
1c004788:	57fee3ff 	bl	-288(0xffffee0) # 1c004668 <OLED_WR_Byte>
1c00478c:	00150005 	move	$r5,$r0
1c004790:	02800804 	addi.w	$r4,$r0,2(0x2)
1c004794:	57fed7ff 	bl	-300(0xffffed4) # 1c004668 <OLED_WR_Byte>
1c004798:	00150005 	move	$r5,$r0
1c00479c:	02804004 	addi.w	$r4,$r0,16(0x10)
1c0047a0:	57fecbff 	bl	-312(0xffffec8) # 1c004668 <OLED_WR_Byte>
1c0047a4:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c0047a8:	50001c00 	b	28(0x1c) # 1c0047c4 <OLED_Clear+0x68>
1c0047ac:	02810005 	addi.w	$r5,$r0,64(0x40)
1c0047b0:	00150004 	move	$r4,$r0
1c0047b4:	57feb7ff 	bl	-332(0xffffeb4) # 1c004668 <OLED_WR_Byte>
1c0047b8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0047bc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0047c0:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0047c4:	283fbacc 	ld.b	$r12,$r22,-18(0xfee)
1c0047c8:	67ffe580 	bge	$r12,$r0,-28(0x3ffe4) # 1c0047ac <OLED_Clear+0x50>
1c0047cc:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0047d0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0047d4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0047d8:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0047dc:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c0047e0:	6fff958d 	bgeu	$r12,$r13,-108(0x3ff94) # 1c004774 <OLED_Clear+0x18>
1c0047e4:	03400000 	andi	$r0,$r0,0x0
1c0047e8:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0047ec:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0047f0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0047f4:	4c000020 	jirl	$r0,$r1,0

1c0047f8 <OLED_Init>:
OLED_Init():
1c0047f8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0047fc:	29803061 	st.w	$r1,$r3,12(0xc)
1c004800:	29802076 	st.w	$r22,$r3,8(0x8)
1c004804:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004808:	57fe3bff 	bl	-456(0xffffe38) # 1c004640 <OLED_Hardware_Init>
1c00480c:	02819004 	addi.w	$r4,$r0,100(0x64)
1c004810:	57e66fff 	bl	-6548(0xfffe66c) # 1c002e7c <delay_ms>
1c004814:	57ff4bff 	bl	-184(0xfffff48) # 1c00475c <OLED_Clear>
1c004818:	00150005 	move	$r5,$r0
1c00481c:	00150004 	move	$r4,$r0
1c004820:	57feb7ff 	bl	-332(0xffffeb4) # 1c0046d4 <OLED_Set_Pos>
1c004824:	00150005 	move	$r5,$r0
1c004828:	0282b804 	addi.w	$r4,$r0,174(0xae)
1c00482c:	57fe3fff 	bl	-452(0xffffe3c) # 1c004668 <OLED_WR_Byte>
1c004830:	00150005 	move	$r5,$r0
1c004834:	00150004 	move	$r4,$r0
1c004838:	57fe33ff 	bl	-464(0xffffe30) # 1c004668 <OLED_WR_Byte>
1c00483c:	00150005 	move	$r5,$r0
1c004840:	02804004 	addi.w	$r4,$r0,16(0x10)
1c004844:	57fe27ff 	bl	-476(0xffffe24) # 1c004668 <OLED_WR_Byte>
1c004848:	00150005 	move	$r5,$r0
1c00484c:	02810004 	addi.w	$r4,$r0,64(0x40)
1c004850:	57fe1bff 	bl	-488(0xffffe18) # 1c004668 <OLED_WR_Byte>
1c004854:	00150005 	move	$r5,$r0
1c004858:	02820404 	addi.w	$r4,$r0,129(0x81)
1c00485c:	57fe0fff 	bl	-500(0xffffe0c) # 1c004668 <OLED_WR_Byte>
1c004860:	00150005 	move	$r5,$r0
1c004864:	02833c04 	addi.w	$r4,$r0,207(0xcf)
1c004868:	57fe03ff 	bl	-512(0xffffe00) # 1c004668 <OLED_WR_Byte>
1c00486c:	00150005 	move	$r5,$r0
1c004870:	02828404 	addi.w	$r4,$r0,161(0xa1)
1c004874:	57fdf7ff 	bl	-524(0xffffdf4) # 1c004668 <OLED_WR_Byte>
1c004878:	00150005 	move	$r5,$r0
1c00487c:	02832004 	addi.w	$r4,$r0,200(0xc8)
1c004880:	57fdebff 	bl	-536(0xffffde8) # 1c004668 <OLED_WR_Byte>
1c004884:	00150005 	move	$r5,$r0
1c004888:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c00488c:	57fddfff 	bl	-548(0xffffddc) # 1c004668 <OLED_WR_Byte>
1c004890:	00150005 	move	$r5,$r0
1c004894:	0282a004 	addi.w	$r4,$r0,168(0xa8)
1c004898:	57fdd3ff 	bl	-560(0xffffdd0) # 1c004668 <OLED_WR_Byte>
1c00489c:	00150005 	move	$r5,$r0
1c0048a0:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c0048a4:	57fdc7ff 	bl	-572(0xffffdc4) # 1c004668 <OLED_WR_Byte>
1c0048a8:	00150005 	move	$r5,$r0
1c0048ac:	02820404 	addi.w	$r4,$r0,129(0x81)
1c0048b0:	57fdbbff 	bl	-584(0xffffdb8) # 1c004668 <OLED_WR_Byte>
1c0048b4:	00150005 	move	$r5,$r0
1c0048b8:	0283fc04 	addi.w	$r4,$r0,255(0xff)
1c0048bc:	57fdafff 	bl	-596(0xffffdac) # 1c004668 <OLED_WR_Byte>
1c0048c0:	00150005 	move	$r5,$r0
1c0048c4:	02834c04 	addi.w	$r4,$r0,211(0xd3)
1c0048c8:	57fda3ff 	bl	-608(0xffffda0) # 1c004668 <OLED_WR_Byte>
1c0048cc:	00150005 	move	$r5,$r0
1c0048d0:	00150004 	move	$r4,$r0
1c0048d4:	57fd97ff 	bl	-620(0xffffd94) # 1c004668 <OLED_WR_Byte>
1c0048d8:	00150005 	move	$r5,$r0
1c0048dc:	02835404 	addi.w	$r4,$r0,213(0xd5)
1c0048e0:	57fd8bff 	bl	-632(0xffffd88) # 1c004668 <OLED_WR_Byte>
1c0048e4:	00150005 	move	$r5,$r0
1c0048e8:	02820004 	addi.w	$r4,$r0,128(0x80)
1c0048ec:	57fd7fff 	bl	-644(0xffffd7c) # 1c004668 <OLED_WR_Byte>
1c0048f0:	00150005 	move	$r5,$r0
1c0048f4:	02836404 	addi.w	$r4,$r0,217(0xd9)
1c0048f8:	57fd73ff 	bl	-656(0xffffd70) # 1c004668 <OLED_WR_Byte>
1c0048fc:	00150005 	move	$r5,$r0
1c004900:	0283c404 	addi.w	$r4,$r0,241(0xf1)
1c004904:	57fd67ff 	bl	-668(0xffffd64) # 1c004668 <OLED_WR_Byte>
1c004908:	00150005 	move	$r5,$r0
1c00490c:	02836804 	addi.w	$r4,$r0,218(0xda)
1c004910:	57fd5bff 	bl	-680(0xffffd58) # 1c004668 <OLED_WR_Byte>
1c004914:	00150005 	move	$r5,$r0
1c004918:	02804804 	addi.w	$r4,$r0,18(0x12)
1c00491c:	57fd4fff 	bl	-692(0xffffd4c) # 1c004668 <OLED_WR_Byte>
1c004920:	00150005 	move	$r5,$r0
1c004924:	02836c04 	addi.w	$r4,$r0,219(0xdb)
1c004928:	57fd43ff 	bl	-704(0xffffd40) # 1c004668 <OLED_WR_Byte>
1c00492c:	00150005 	move	$r5,$r0
1c004930:	02810004 	addi.w	$r4,$r0,64(0x40)
1c004934:	57fd37ff 	bl	-716(0xffffd34) # 1c004668 <OLED_WR_Byte>
1c004938:	00150005 	move	$r5,$r0
1c00493c:	02808004 	addi.w	$r4,$r0,32(0x20)
1c004940:	57fd2bff 	bl	-728(0xffffd28) # 1c004668 <OLED_WR_Byte>
1c004944:	00150005 	move	$r5,$r0
1c004948:	02800804 	addi.w	$r4,$r0,2(0x2)
1c00494c:	57fd1fff 	bl	-740(0xffffd1c) # 1c004668 <OLED_WR_Byte>
1c004950:	00150005 	move	$r5,$r0
1c004954:	02823404 	addi.w	$r4,$r0,141(0x8d)
1c004958:	57fd13ff 	bl	-752(0xffffd10) # 1c004668 <OLED_WR_Byte>
1c00495c:	00150005 	move	$r5,$r0
1c004960:	02805004 	addi.w	$r4,$r0,20(0x14)
1c004964:	57fd07ff 	bl	-764(0xffffd04) # 1c004668 <OLED_WR_Byte>
1c004968:	00150005 	move	$r5,$r0
1c00496c:	02829004 	addi.w	$r4,$r0,164(0xa4)
1c004970:	57fcfbff 	bl	-776(0xffffcf8) # 1c004668 <OLED_WR_Byte>
1c004974:	00150005 	move	$r5,$r0
1c004978:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c00497c:	57fcefff 	bl	-788(0xffffcec) # 1c004668 <OLED_WR_Byte>
1c004980:	00150005 	move	$r5,$r0
1c004984:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c004988:	57fce3ff 	bl	-800(0xffffce0) # 1c004668 <OLED_WR_Byte>
1c00498c:	00150005 	move	$r5,$r0
1c004990:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c004994:	57fcd7ff 	bl	-812(0xffffcd4) # 1c004668 <OLED_WR_Byte>
1c004998:	57fdc7ff 	bl	-572(0xffffdc4) # 1c00475c <OLED_Clear>
1c00499c:	00150005 	move	$r5,$r0
1c0049a0:	00150004 	move	$r4,$r0
1c0049a4:	57fd33ff 	bl	-720(0xffffd30) # 1c0046d4 <OLED_Set_Pos>
1c0049a8:	03400000 	andi	$r0,$r0,0x0
1c0049ac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0049b0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0049b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0049b8:	4c000020 	jirl	$r0,$r1,0

1c0049bc <OLED_ShowChar>:
OLED_ShowChar():
1c0049bc:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0049c0:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0049c4:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0049c8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0049cc:	0015008c 	move	$r12,$r4
1c0049d0:	001500af 	move	$r15,$r5
1c0049d4:	001500ce 	move	$r14,$r6
1c0049d8:	001500ed 	move	$r13,$r7
1c0049dc:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0049e0:	001501ec 	move	$r12,$r15
1c0049e4:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c0049e8:	001501cc 	move	$r12,$r14
1c0049ec:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c0049f0:	001501ac 	move	$r12,$r13
1c0049f4:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c0049f8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0049fc:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004a00:	2a3f6acd 	ld.bu	$r13,$r22,-38(0xfda)
1c004a04:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c004a08:	58000dac 	beq	$r13,$r12,12(0xc) # 1c004a14 <OLED_ShowChar+0x58>
1c004a0c:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c004a10:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c004a14:	2a3f6ecc 	ld.bu	$r12,$r22,-37(0xfdb)
1c004a18:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c004a1c:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c004a20:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004a24:	50009800 	b	152(0x98) # 1c004abc <OLED_ShowChar+0x100>
1c004a28:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004a2c:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c004a30:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004a34:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c004a38:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004a3c:	001031ac 	add.w	$r12,$r13,$r12
1c004a40:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004a44:	00150185 	move	$r5,$r12
1c004a48:	001501c4 	move	$r4,$r14
1c004a4c:	57fc8bff 	bl	-888(0xffffc88) # 1c0046d4 <OLED_Set_Pos>
1c004a50:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004a54:	50004800 	b	72(0x48) # 1c004a9c <OLED_ShowChar+0xe0>
1c004a58:	2a3f6ecd 	ld.bu	$r13,$r22,-37(0xfdb)
1c004a5c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004a60:	00408d8e 	slli.w	$r14,$r12,0x3
1c004a64:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004a68:	001031cc 	add.w	$r12,$r14,$r12
1c004a6c:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c004a70:	02a211ce 	addi.w	$r14,$r14,-1916(0x884)
1c004a74:	004091ad 	slli.w	$r13,$r13,0x4
1c004a78:	001035cd 	add.w	$r13,$r14,$r13
1c004a7c:	001031ac 	add.w	$r12,$r13,$r12
1c004a80:	2a00018c 	ld.bu	$r12,$r12,0
1c004a84:	02810005 	addi.w	$r5,$r0,64(0x40)
1c004a88:	00150184 	move	$r4,$r12
1c004a8c:	57fbdfff 	bl	-1060(0xffffbdc) # 1c004668 <OLED_WR_Byte>
1c004a90:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004a94:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004a98:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c004a9c:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c004aa0:	0044858c 	srli.w	$r12,$r12,0x1
1c004aa4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004aa8:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c004aac:	6bffadac 	bltu	$r13,$r12,-84(0x3ffac) # 1c004a58 <OLED_ShowChar+0x9c>
1c004ab0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004ab4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004ab8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004abc:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c004ac0:	00448d8c 	srli.w	$r12,$r12,0x3
1c004ac4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004ac8:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c004acc:	6bff5dac 	bltu	$r13,$r12,-164(0x3ff5c) # 1c004a28 <OLED_ShowChar+0x6c>
1c004ad0:	03400000 	andi	$r0,$r0,0x0
1c004ad4:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c004ad8:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c004adc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c004ae0:	4c000020 	jirl	$r0,$r1,0

1c004ae4 <OLED_DrawFont16>:
OLED_DrawFont16():
1c004ae4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c004ae8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c004aec:	2980a076 	st.w	$r22,$r3,40(0x28)
1c004af0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c004af4:	0015008c 	move	$r12,$r4
1c004af8:	001500ad 	move	$r13,$r5
1c004afc:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c004b00:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c004b04:	001501ac 	move	$r12,$r13
1c004b08:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004b0c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004b10:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004b14:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c004b18:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c004b1c:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c004b20:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c004b24:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c004b28:	50013800 	b	312(0x138) # 1c004c60 <OLED_DrawFont16+0x17c>
1c004b2c:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004b30:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004b34:	02b6c1ad 	addi.w	$r13,$r13,-592(0xdb0)
1c004b38:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004b3c:	001c31cc 	mul.w	$r12,$r14,$r12
1c004b40:	001031ac 	add.w	$r12,$r13,$r12
1c004b44:	2a00018d 	ld.bu	$r13,$r12,0
1c004b48:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004b4c:	2a00018c 	ld.bu	$r12,$r12,0
1c004b50:	5c0105ac 	bne	$r13,$r12,260(0x104) # 1c004c54 <OLED_DrawFont16+0x170>
1c004b54:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004b58:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004b5c:	02b621ad 	addi.w	$r13,$r13,-632(0xd88)
1c004b60:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004b64:	001c31cc 	mul.w	$r12,$r14,$r12
1c004b68:	001031ac 	add.w	$r12,$r13,$r12
1c004b6c:	2a00058d 	ld.bu	$r13,$r12,1(0x1)
1c004b70:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004b74:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004b78:	2a00018c 	ld.bu	$r12,$r12,0
1c004b7c:	5c00d9ac 	bne	$r13,$r12,216(0xd8) # 1c004c54 <OLED_DrawFont16+0x170>
1c004b80:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004b84:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004b88:	02b571ad 	addi.w	$r13,$r13,-676(0xd5c)
1c004b8c:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004b90:	001c31cc 	mul.w	$r12,$r14,$r12
1c004b94:	001031ac 	add.w	$r12,$r13,$r12
1c004b98:	2a00098d 	ld.bu	$r13,$r12,2(0x2)
1c004b9c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004ba0:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c004ba4:	2a00018c 	ld.bu	$r12,$r12,0
1c004ba8:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c004c54 <OLED_DrawFont16+0x170>
1c004bac:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004bb0:	50009400 	b	148(0x94) # 1c004c44 <OLED_DrawFont16+0x160>
1c004bb4:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004bb8:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c004bbc:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004bc0:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c004bc4:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004bc8:	001031ac 	add.w	$r12,$r13,$r12
1c004bcc:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004bd0:	00150185 	move	$r5,$r12
1c004bd4:	001501c4 	move	$r4,$r14
1c004bd8:	57faffff 	bl	-1284(0xffffafc) # 1c0046d4 <OLED_Set_Pos>
1c004bdc:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004be0:	50004c00 	b	76(0x4c) # 1c004c2c <OLED_DrawFont16+0x148>
1c004be4:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c004be8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004bec:	0040918d 	slli.w	$r13,$r12,0x4
1c004bf0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004bf4:	001031ad 	add.w	$r13,$r13,$r12
1c004bf8:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c004bfc:	02b3a1ce 	addi.w	$r14,$r14,-792(0xce8)
1c004c00:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004c04:	001c31ec 	mul.w	$r12,$r15,$r12
1c004c08:	001031cc 	add.w	$r12,$r14,$r12
1c004c0c:	0010358c 	add.w	$r12,$r12,$r13
1c004c10:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c004c14:	02810005 	addi.w	$r5,$r0,64(0x40)
1c004c18:	00150184 	move	$r4,$r12
1c004c1c:	57fa4fff 	bl	-1460(0xffffa4c) # 1c004668 <OLED_WR_Byte>
1c004c20:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004c24:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004c28:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004c2c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c004c30:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c004c34:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c004be4 <OLED_DrawFont16+0x100>
1c004c38:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004c3c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004c40:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c004c44:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c004c48:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004c4c:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c004bb4 <OLED_DrawFont16+0xd0>
1c004c50:	50001c00 	b	28(0x1c) # 1c004c6c <OLED_DrawFont16+0x188>
1c004c54:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c004c58:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004c5c:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c004c60:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c004c64:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c004c68:	6bfec5ac 	bltu	$r13,$r12,-316(0x3fec4) # 1c004b2c <OLED_DrawFont16+0x48>
1c004c6c:	03400000 	andi	$r0,$r0,0x0
1c004c70:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c004c74:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c004c78:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c004c7c:	4c000020 	jirl	$r0,$r1,0

1c004c80 <OLED_DrawFont32>:
OLED_DrawFont32():
1c004c80:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c004c84:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c004c88:	2980a076 	st.w	$r22,$r3,40(0x28)
1c004c8c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c004c90:	0015008c 	move	$r12,$r4
1c004c94:	001500ad 	move	$r13,$r5
1c004c98:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c004c9c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c004ca0:	001501ac 	move	$r12,$r13
1c004ca4:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004ca8:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004cac:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004cb0:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c004cb4:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c004cb8:	0280500c 	addi.w	$r12,$r0,20(0x14)
1c004cbc:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c004cc0:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c004cc4:	50014400 	b	324(0x144) # 1c004e08 <OLED_DrawFont32+0x188>
1c004cc8:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004ccc:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004cd0:	02b051ad 	addi.w	$r13,$r13,-1004(0xc14)
1c004cd4:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004cd8:	001c31cc 	mul.w	$r12,$r14,$r12
1c004cdc:	001031ac 	add.w	$r12,$r13,$r12
1c004ce0:	2a00018c 	ld.bu	$r12,$r12,0
1c004ce4:	0015018d 	move	$r13,$r12
1c004ce8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004cec:	2800018c 	ld.b	$r12,$r12,0
1c004cf0:	5c010dac 	bne	$r13,$r12,268(0x10c) # 1c004dfc <OLED_DrawFont32+0x17c>
1c004cf4:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004cf8:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004cfc:	02afa1ad 	addi.w	$r13,$r13,-1048(0xbe8)
1c004d00:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004d04:	001c31cc 	mul.w	$r12,$r14,$r12
1c004d08:	001031ac 	add.w	$r12,$r13,$r12
1c004d0c:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c004d10:	0015018d 	move	$r13,$r12
1c004d14:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004d18:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004d1c:	2800018c 	ld.b	$r12,$r12,0
1c004d20:	5c00ddac 	bne	$r13,$r12,220(0xdc) # 1c004dfc <OLED_DrawFont32+0x17c>
1c004d24:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c004d28:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c004d2c:	02aee1ad 	addi.w	$r13,$r13,-1096(0xbb8)
1c004d30:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c004d34:	001c31cc 	mul.w	$r12,$r14,$r12
1c004d38:	001031ac 	add.w	$r12,$r13,$r12
1c004d3c:	2a00098c 	ld.bu	$r12,$r12,2(0x2)
1c004d40:	0015018d 	move	$r13,$r12
1c004d44:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004d48:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004d4c:	2800018c 	ld.b	$r12,$r12,0
1c004d50:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c004dfc <OLED_DrawFont32+0x17c>
1c004d54:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c004d58:	50009400 	b	148(0x94) # 1c004dec <OLED_DrawFont32+0x16c>
1c004d5c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004d60:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c004d64:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004d68:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c004d6c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004d70:	001031ac 	add.w	$r12,$r13,$r12
1c004d74:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004d78:	00150185 	move	$r5,$r12
1c004d7c:	001501c4 	move	$r4,$r14
1c004d80:	57f957ff 	bl	-1708(0xffff954) # 1c0046d4 <OLED_Set_Pos>
1c004d84:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004d88:	50004c00 	b	76(0x4c) # 1c004dd4 <OLED_DrawFont32+0x154>
1c004d8c:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c004d90:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004d94:	0040958d 	slli.w	$r13,$r12,0x5
1c004d98:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004d9c:	001031ad 	add.w	$r13,$r13,$r12
1c004da0:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c004da4:	02b281ce 	addi.w	$r14,$r14,-864(0xca0)
1c004da8:	02820c0c 	addi.w	$r12,$r0,131(0x83)
1c004dac:	001c31ec 	mul.w	$r12,$r15,$r12
1c004db0:	001031cc 	add.w	$r12,$r14,$r12
1c004db4:	0010358c 	add.w	$r12,$r12,$r13
1c004db8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c004dbc:	02810005 	addi.w	$r5,$r0,64(0x40)
1c004dc0:	00150184 	move	$r4,$r12
1c004dc4:	57f8a7ff 	bl	-1884(0xffff8a4) # 1c004668 <OLED_WR_Byte>
1c004dc8:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004dcc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004dd0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004dd4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c004dd8:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c004ddc:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c004d8c <OLED_DrawFont32+0x10c>
1c004de0:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c004de4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004de8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c004dec:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c004df0:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c004df4:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c004d5c <OLED_DrawFont32+0xdc>
1c004df8:	50001c00 	b	28(0x1c) # 1c004e14 <OLED_DrawFont32+0x194>
1c004dfc:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c004e00:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004e04:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c004e08:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c004e0c:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c004e10:	6bfeb9ac 	bltu	$r13,$r12,-328(0x3feb8) # 1c004cc8 <OLED_DrawFont32+0x48>
1c004e14:	03400000 	andi	$r0,$r0,0x0
1c004e18:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c004e1c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c004e20:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c004e24:	4c000020 	jirl	$r0,$r1,0

1c004e28 <OLED_Show_Str>:
OLED_Show_Str():
1c004e28:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c004e2c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c004e30:	2980a076 	st.w	$r22,$r3,40(0x28)
1c004e34:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c004e38:	0015008c 	move	$r12,$r4
1c004e3c:	001500ae 	move	$r14,$r5
1c004e40:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c004e44:	001500ed 	move	$r13,$r7
1c004e48:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c004e4c:	001501cc 	move	$r12,$r14
1c004e50:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004e54:	001501ac 	move	$r12,$r13
1c004e58:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c004e5c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004e60:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c004e64:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c004e68:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c004e6c:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c004e70:	580209ac 	beq	$r13,$r12,520(0x208) # 1c005078 <OLED_Show_Str+0x250>
1c004e74:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c004e78:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c004e7c:	5001fc00 	b	508(0x1fc) # 1c005078 <OLED_Show_Str+0x250>
1c004e80:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004e84:	44012580 	bnez	$r12,292(0x124) # 1c004fa8 <OLED_Show_Str+0x180>
1c004e88:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c004e8c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004e90:	0044858c 	srli.w	$r12,$r12,0x1
1c004e94:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004e98:	0015018e 	move	$r14,$r12
1c004e9c:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c004ea0:	0011398c 	sub.w	$r12,$r12,$r14
1c004ea4:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c004ed0 <OLED_Show_Str+0xa8>
1c004ea8:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c004eac:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004eb0:	00448d8c 	srli.w	$r12,$r12,0x3
1c004eb4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004eb8:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c004ebc:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004ec0:	001031ac 	add.w	$r12,$r13,$r12
1c004ec4:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c004ec8:	03401d8c 	andi	$r12,$r12,0x7
1c004ecc:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004ed0:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c004ed4:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004ed8:	00448d8c 	srli.w	$r12,$r12,0x3
1c004edc:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004ee0:	0015018e 	move	$r14,$r12
1c004ee4:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c004ee8:	0011398c 	sub.w	$r12,$r12,$r14
1c004eec:	6400098d 	bge	$r12,$r13,8(0x8) # 1c004ef4 <OLED_Show_Str+0xcc>
1c004ef0:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c004ef4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004ef8:	2800018c 	ld.b	$r12,$r12,0
1c004efc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c004f00:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c004f04:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c004f14 <OLED_Show_Str+0xec>
1c004f08:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004f0c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004f10:	50016800 	b	360(0x168) # 1c005078 <OLED_Show_Str+0x250>
1c004f14:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004f18:	2800018d 	ld.b	$r13,$r12,0
1c004f1c:	0280340c 	addi.w	$r12,$r0,13(0xd)
1c004f20:	5c0031ac 	bne	$r13,$r12,48(0x30) # 1c004f50 <OLED_Show_Str+0x128>
1c004f24:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004f28:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c004f2c:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004f30:	001031ac 	add.w	$r12,$r13,$r12
1c004f34:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004f38:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c004f3c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c004f40:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004f44:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004f48:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c004f4c:	50004c00 	b	76(0x4c) # 1c004f98 <OLED_Show_Str+0x170>
1c004f50:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004f54:	2800018c 	ld.b	$r12,$r12,0
1c004f58:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c004f5c:	2a3f5ecf 	ld.bu	$r15,$r22,-41(0xfd7)
1c004f60:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c004f64:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004f68:	001501e7 	move	$r7,$r15
1c004f6c:	001501c6 	move	$r6,$r14
1c004f70:	001501a5 	move	$r5,$r13
1c004f74:	00150184 	move	$r4,$r12
1c004f78:	57fa47ff 	bl	-1468(0xffffa44) # 1c0049bc <OLED_ShowChar>
1c004f7c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004f80:	0044858c 	srli.w	$r12,$r12,0x1
1c004f84:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004f88:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c004f8c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c004f90:	001031ac 	add.w	$r12,$r13,$r12
1c004f94:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c004f98:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c004f9c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c004fa0:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c004fa4:	5000d400 	b	212(0xd4) # 1c005078 <OLED_Show_Str+0x250>
1c004fa8:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c004fac:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004fb0:	0282000e 	addi.w	$r14,$r0,128(0x80)
1c004fb4:	001131cc 	sub.w	$r12,$r14,$r12
1c004fb8:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c004fe4 <OLED_Show_Str+0x1bc>
1c004fbc:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c004fc0:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004fc4:	00448d8c 	srli.w	$r12,$r12,0x3
1c004fc8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004fcc:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c004fd0:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c004fd4:	001031ac 	add.w	$r12,$r13,$r12
1c004fd8:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c004fdc:	03401d8c 	andi	$r12,$r12,0x7
1c004fe0:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c004fe4:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c004fe8:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c004fec:	00448d8c 	srli.w	$r12,$r12,0x3
1c004ff0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004ff4:	0015018e 	move	$r14,$r12
1c004ff8:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c004ffc:	0011398c 	sub.w	$r12,$r12,$r14
1c005000:	6400098d 	bge	$r12,$r13,8(0x8) # 1c005008 <OLED_Show_Str+0x1e0>
1c005004:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c005008:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00500c:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c005010:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c005014:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c005034 <OLED_Show_Str+0x20c>
1c005018:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c00501c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005020:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c005024:	001501a5 	move	$r5,$r13
1c005028:	00150184 	move	$r4,$r12
1c00502c:	57fc57ff 	bl	-940(0xffffc54) # 1c004c80 <OLED_DrawFont32>
1c005030:	50002800 	b	40(0x28) # 1c005058 <OLED_Show_Str+0x230>
1c005034:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c005038:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c00503c:	5c001dac 	bne	$r13,$r12,28(0x1c) # 1c005058 <OLED_Show_Str+0x230>
1c005040:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c005044:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005048:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c00504c:	001501a5 	move	$r5,$r13
1c005050:	00150184 	move	$r4,$r12
1c005054:	57fa93ff 	bl	-1392(0xffffa90) # 1c004ae4 <OLED_DrawFont16>
1c005058:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00505c:	02800d8c 	addi.w	$r12,$r12,3(0x3)
1c005060:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c005064:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c005068:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00506c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005070:	001031ac 	add.w	$r12,$r13,$r12
1c005074:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005078:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00507c:	2800018c 	ld.b	$r12,$r12,0
1c005080:	47fe019f 	bnez	$r12,-512(0x7ffe00) # 1c004e80 <OLED_Show_Str+0x58>
1c005084:	03400000 	andi	$r0,$r0,0x0
1c005088:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c00508c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005090:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005094:	4c000020 	jirl	$r0,$r1,0

1c005098 <main>:
main():
1c005098:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00509c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0050a0:	29806076 	st.w	$r22,$r3,24(0x18)
1c0050a4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0050a8:	57f753ff 	bl	-2224(0xffff750) # 1c0047f8 <OLED_Init>
1c0050ac:	5407d800 	bl	2008(0x7d8) # 1c005884 <BEEP_Init>
1c0050b0:	5402ac00 	bl	684(0x2ac) # 1c00535c <LED_Init>
1c0050b4:	5402fc00 	bl	764(0x2fc) # 1c0053b0 <KEY_Init>
1c0050b8:	54049400 	bl	1172(0x494) # 1c00554c <FLAME_Init>
1c0050bc:	54079800 	bl	1944(0x798) # 1c005854 <VIBRATION_Init>
1c0050c0:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0050c4:	028ef084 	addi.w	$r4,$r4,956(0x3bc)
1c0050c8:	57cacfff 	bl	-13620(0xfffcacc) # 1c001b94 <myprintf>
1c0050cc:	54033800 	bl	824(0x338) # 1c005404 <KEY_Scan>
1c0050d0:	0015008c 	move	$r12,$r4
1c0050d4:	0015018d 	move	$r13,$r12
1c0050d8:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c0050dc:	02bca58c 	addi.w	$r12,$r12,-215(0xf29)
1c0050e0:	2900018d 	st.b	$r13,$r12,0
1c0050e4:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c0050e8:	02bc758c 	addi.w	$r12,$r12,-227(0xf1d)
1c0050ec:	2a00018c 	ld.bu	$r12,$r12,0
1c0050f0:	40002580 	beqz	$r12,36(0x24) # 1c005114 <main+0x7c>
1c0050f4:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c0050f8:	02bc358c 	addi.w	$r12,$r12,-243(0xf0d)
1c0050fc:	2a00018c 	ld.bu	$r12,$r12,0
1c005100:	0015018d 	move	$r13,$r12
1c005104:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c005108:	02bc018c 	addi.w	$r12,$r12,-256(0xf00)
1c00510c:	2980018d 	st.w	$r13,$r12,0
1c005110:	57f64fff 	bl	-2484(0xffff64c) # 1c00475c <OLED_Clear>
1c005114:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c005118:	57c477ff 	bl	-15244(0xfffc474) # 1c00158c <gpio_get_pin>
1c00511c:	0015008c 	move	$r12,$r4
1c005120:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005124:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c005128:	57c467ff 	bl	-15260(0xfffc464) # 1c00158c <gpio_get_pin>
1c00512c:	0015008c 	move	$r12,$r4
1c005130:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005134:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005138:	40001180 	beqz	$r12,16(0x10) # 1c005148 <main+0xb0>
1c00513c:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c005140:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005144:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c005158 <main+0xc0>
1c005148:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00514c:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c005150:	57c48fff 	bl	-15220(0xfffc48c) # 1c0015dc <gpio_write_pin>
1c005154:	50001000 	b	16(0x10) # 1c005164 <main+0xcc>
1c005158:	00150005 	move	$r5,$r0
1c00515c:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c005160:	57c47fff 	bl	-15236(0xfffc47c) # 1c0015dc <gpio_write_pin>
1c005164:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c005168:	02baf18c 	addi.w	$r12,$r12,-324(0xebc)
1c00516c:	2a00018c 	ld.bu	$r12,$r12,0
1c005170:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005174:	580039ac 	beq	$r13,$r12,56(0x38) # 1c0051ac <main+0x114>
1c005178:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00517c:	44001580 	bnez	$r12,20(0x14) # 1c005190 <main+0xf8>
1c005180:	1c000044 	pcaddu12i	$r4,2(0x2)
1c005184:	028cb084 	addi.w	$r4,$r4,812(0x32c)
1c005188:	57ca0fff 	bl	-13812(0xfffca0c) # 1c001b94 <myprintf>
1c00518c:	50001000 	b	16(0x10) # 1c00519c <main+0x104>
1c005190:	1c000044 	pcaddu12i	$r4,2(0x2)
1c005194:	028cc084 	addi.w	$r4,$r4,816(0x330)
1c005198:	57c9ffff 	bl	-13828(0xfffc9fc) # 1c001b94 <myprintf>
1c00519c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051a0:	02ba118c 	addi.w	$r12,$r12,-380(0xe84)
1c0051a4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0051a8:	2900018d 	st.b	$r13,$r12,0
1c0051ac:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051b0:	02b9d58c 	addi.w	$r12,$r12,-395(0xe75)
1c0051b4:	2a00018c 	ld.bu	$r12,$r12,0
1c0051b8:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c0051bc:	580039ac 	beq	$r13,$r12,56(0x38) # 1c0051f4 <main+0x15c>
1c0051c0:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0051c4:	40001580 	beqz	$r12,20(0x14) # 1c0051d8 <main+0x140>
1c0051c8:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0051cc:	028c3084 	addi.w	$r4,$r4,780(0x30c)
1c0051d0:	57c9c7ff 	bl	-13884(0xfffc9c4) # 1c001b94 <myprintf>
1c0051d4:	50001000 	b	16(0x10) # 1c0051e4 <main+0x14c>
1c0051d8:	1c000044 	pcaddu12i	$r4,2(0x2)
1c0051dc:	028c4084 	addi.w	$r4,$r4,784(0x310)
1c0051e0:	57c9b7ff 	bl	-13900(0xfffc9b4) # 1c001b94 <myprintf>
1c0051e4:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c0051e8:	02b8f58c 	addi.w	$r12,$r12,-451(0xe3d)
1c0051ec:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c0051f0:	2900018d 	st.b	$r13,$r12,0
1c0051f4:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c0051f8:	02b8418c 	addi.w	$r12,$r12,-496(0xe10)
1c0051fc:	2880018c 	ld.w	$r12,$r12,0
1c005200:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c005204:	5800118d 	beq	$r12,$r13,16(0x10) # 1c005214 <main+0x17c>
1c005208:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c00520c:	5800798d 	beq	$r12,$r13,120(0x78) # 1c005284 <main+0x1ec>
1c005210:	5000e400 	b	228(0xe4) # 1c0052f4 <main+0x25c>
1c005214:	02804007 	addi.w	$r7,$r0,16(0x10)
1c005218:	1c000046 	pcaddu12i	$r6,2(0x2)
1c00521c:	028b90c6 	addi.w	$r6,$r6,740(0x2e4)
1c005220:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005224:	02804004 	addi.w	$r4,$r0,16(0x10)
1c005228:	57fc03ff 	bl	-1024(0xffffc00) # 1c004e28 <OLED_Show_Str>
1c00522c:	02804007 	addi.w	$r7,$r0,16(0x10)
1c005230:	1c000046 	pcaddu12i	$r6,2(0x2)
1c005234:	028b70c6 	addi.w	$r6,$r6,732(0x2dc)
1c005238:	02801005 	addi.w	$r5,$r0,4(0x4)
1c00523c:	02807804 	addi.w	$r4,$r0,30(0x1e)
1c005240:	57fbebff 	bl	-1048(0xffffbe8) # 1c004e28 <OLED_Show_Str>
1c005244:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005248:	44002180 	bnez	$r12,32(0x20) # 1c005268 <main+0x1d0>
1c00524c:	02804007 	addi.w	$r7,$r0,16(0x10)
1c005250:	1c000046 	pcaddu12i	$r6,2(0x2)
1c005254:	028b10c6 	addi.w	$r6,$r6,708(0x2c4)
1c005258:	02801005 	addi.w	$r5,$r0,4(0x4)
1c00525c:	02811804 	addi.w	$r4,$r0,70(0x46)
1c005260:	57fbcbff 	bl	-1080(0xffffbc8) # 1c004e28 <OLED_Show_Str>
1c005264:	50009800 	b	152(0x98) # 1c0052fc <main+0x264>
1c005268:	02804007 	addi.w	$r7,$r0,16(0x10)
1c00526c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c005270:	028ac0c6 	addi.w	$r6,$r6,688(0x2b0)
1c005274:	02801005 	addi.w	$r5,$r0,4(0x4)
1c005278:	02811804 	addi.w	$r4,$r0,70(0x46)
1c00527c:	57fbafff 	bl	-1108(0xffffbac) # 1c004e28 <OLED_Show_Str>
1c005280:	50007c00 	b	124(0x7c) # 1c0052fc <main+0x264>
1c005284:	02804007 	addi.w	$r7,$r0,16(0x10)
1c005288:	1c000046 	pcaddu12i	$r6,2(0x2)
1c00528c:	028a70c6 	addi.w	$r6,$r6,668(0x29c)
1c005290:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005294:	02804004 	addi.w	$r4,$r0,16(0x10)
1c005298:	57fb93ff 	bl	-1136(0xffffb90) # 1c004e28 <OLED_Show_Str>
1c00529c:	02804007 	addi.w	$r7,$r0,16(0x10)
1c0052a0:	1c000046 	pcaddu12i	$r6,2(0x2)
1c0052a4:	0289b0c6 	addi.w	$r6,$r6,620(0x26c)
1c0052a8:	02801005 	addi.w	$r5,$r0,4(0x4)
1c0052ac:	02807804 	addi.w	$r4,$r0,30(0x1e)
1c0052b0:	57fb7bff 	bl	-1160(0xffffb78) # 1c004e28 <OLED_Show_Str>
1c0052b4:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0052b8:	40002180 	beqz	$r12,32(0x20) # 1c0052d8 <main+0x240>
1c0052bc:	02804007 	addi.w	$r7,$r0,16(0x10)
1c0052c0:	1c000046 	pcaddu12i	$r6,2(0x2)
1c0052c4:	0289c0c6 	addi.w	$r6,$r6,624(0x270)
1c0052c8:	02801005 	addi.w	$r5,$r0,4(0x4)
1c0052cc:	02814004 	addi.w	$r4,$r0,80(0x50)
1c0052d0:	57fb5bff 	bl	-1192(0xffffb58) # 1c004e28 <OLED_Show_Str>
1c0052d4:	50002800 	b	40(0x28) # 1c0052fc <main+0x264>
1c0052d8:	02804007 	addi.w	$r7,$r0,16(0x10)
1c0052dc:	1c000046 	pcaddu12i	$r6,2(0x2)
1c0052e0:	028970c6 	addi.w	$r6,$r6,604(0x25c)
1c0052e4:	02801005 	addi.w	$r5,$r0,4(0x4)
1c0052e8:	02814004 	addi.w	$r4,$r0,80(0x50)
1c0052ec:	57fb3fff 	bl	-1220(0xffffb3c) # 1c004e28 <OLED_Show_Str>
1c0052f0:	50000c00 	b	12(0xc) # 1c0052fc <main+0x264>
1c0052f4:	54001400 	bl	20(0x14) # 1c005308 <Show_Menu>
1c0052f8:	03400000 	andi	$r0,$r0,0x0
1c0052fc:	0280c804 	addi.w	$r4,$r0,50(0x32)
1c005300:	57db7fff 	bl	-9348(0xfffdb7c) # 1c002e7c <delay_ms>
1c005304:	53fdcbff 	b	-568(0xffffdc8) # 1c0050cc <main+0x34>

1c005308 <Show_Menu>:
Show_Menu():
1c005308:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00530c:	29803061 	st.w	$r1,$r3,12(0xc)
1c005310:	29802076 	st.w	$r22,$r3,8(0x8)
1c005314:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005318:	02804007 	addi.w	$r7,$r0,16(0x10)
1c00531c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c005320:	028890c6 	addi.w	$r6,$r6,548(0x224)
1c005324:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005328:	02802804 	addi.w	$r4,$r0,10(0xa)
1c00532c:	57faffff 	bl	-1284(0xffffafc) # 1c004e28 <OLED_Show_Str>
1c005330:	02804007 	addi.w	$r7,$r0,16(0x10)
1c005334:	1c000046 	pcaddu12i	$r6,2(0x2)
1c005338:	028890c6 	addi.w	$r6,$r6,548(0x224)
1c00533c:	02801005 	addi.w	$r5,$r0,4(0x4)
1c005340:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005344:	57fae7ff 	bl	-1308(0xffffae4) # 1c004e28 <OLED_Show_Str>
1c005348:	03400000 	andi	$r0,$r0,0x0
1c00534c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005350:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005354:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005358:	4c000020 	jirl	$r0,$r1,0

1c00535c <LED_Init>:
LED_Init():
1c00535c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005360:	29803061 	st.w	$r1,$r3,12(0xc)
1c005364:	29802076 	st.w	$r22,$r3,8(0x8)
1c005368:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00536c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005370:	02805004 	addi.w	$r4,$r0,20(0x14)
1c005374:	57c4efff 	bl	-15124(0xfffc4ec) # 1c001860 <gpio_set_direction>
1c005378:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00537c:	02807004 	addi.w	$r4,$r0,28(0x1c)
1c005380:	57c4e3ff 	bl	-15136(0xfffc4e0) # 1c001860 <gpio_set_direction>
1c005384:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005388:	02806c04 	addi.w	$r4,$r0,27(0x1b)
1c00538c:	57c4d7ff 	bl	-15148(0xfffc4d4) # 1c001860 <gpio_set_direction>
1c005390:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005394:	02806804 	addi.w	$r4,$r0,26(0x1a)
1c005398:	57c4cbff 	bl	-15160(0xfffc4c8) # 1c001860 <gpio_set_direction>
1c00539c:	03400000 	andi	$r0,$r0,0x0
1c0053a0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0053a4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0053a8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0053ac:	4c000020 	jirl	$r0,$r1,0

1c0053b0 <KEY_Init>:
KEY_Init():
1c0053b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0053b4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0053b8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0053bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0053c0:	00150005 	move	$r5,$r0
1c0053c4:	02805804 	addi.w	$r4,$r0,22(0x16)
1c0053c8:	57c49bff 	bl	-15208(0xfffc498) # 1c001860 <gpio_set_direction>
1c0053cc:	00150005 	move	$r5,$r0
1c0053d0:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c0053d4:	57c48fff 	bl	-15220(0xfffc48c) # 1c001860 <gpio_set_direction>
1c0053d8:	00150005 	move	$r5,$r0
1c0053dc:	02806004 	addi.w	$r4,$r0,24(0x18)
1c0053e0:	57c483ff 	bl	-15232(0xfffc480) # 1c001860 <gpio_set_direction>
1c0053e4:	00150005 	move	$r5,$r0
1c0053e8:	02806404 	addi.w	$r4,$r0,25(0x19)
1c0053ec:	57c477ff 	bl	-15244(0xfffc474) # 1c001860 <gpio_set_direction>
1c0053f0:	03400000 	andi	$r0,$r0,0x0
1c0053f4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0053f8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0053fc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005400:	4c000020 	jirl	$r0,$r1,0

1c005404 <KEY_Scan>:
KEY_Scan():
1c005404:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005408:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00540c:	29806076 	st.w	$r22,$r3,24(0x18)
1c005410:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005414:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005418:	02805804 	addi.w	$r4,$r0,22(0x16)
1c00541c:	57c173ff 	bl	-16016(0xfffc170) # 1c00158c <gpio_get_pin>
1c005420:	0015008c 	move	$r12,$r4
1c005424:	44003d80 	bnez	$r12,60(0x3c) # 1c005460 <KEY_Scan+0x5c>
1c005428:	02802804 	addi.w	$r4,$r0,10(0xa)
1c00542c:	57da53ff 	bl	-9648(0xfffda50) # 1c002e7c <delay_ms>
1c005430:	02805804 	addi.w	$r4,$r0,22(0x16)
1c005434:	57c15bff 	bl	-16040(0xfffc158) # 1c00158c <gpio_get_pin>
1c005438:	0015008c 	move	$r12,$r4
1c00543c:	44000d80 	bnez	$r12,12(0xc) # 1c005448 <KEY_Scan+0x44>
1c005440:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005444:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005448:	03400000 	andi	$r0,$r0,0x0
1c00544c:	02805804 	addi.w	$r4,$r0,22(0x16)
1c005450:	57c13fff 	bl	-16068(0xfffc13c) # 1c00158c <gpio_get_pin>
1c005454:	0015008c 	move	$r12,$r4
1c005458:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c00544c <KEY_Scan+0x48>
1c00545c:	5000d800 	b	216(0xd8) # 1c005534 <KEY_Scan+0x130>
1c005460:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c005464:	57c12bff 	bl	-16088(0xfffc128) # 1c00158c <gpio_get_pin>
1c005468:	0015008c 	move	$r12,$r4
1c00546c:	44003d80 	bnez	$r12,60(0x3c) # 1c0054a8 <KEY_Scan+0xa4>
1c005470:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005474:	57da0bff 	bl	-9720(0xfffda08) # 1c002e7c <delay_ms>
1c005478:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c00547c:	57c113ff 	bl	-16112(0xfffc110) # 1c00158c <gpio_get_pin>
1c005480:	0015008c 	move	$r12,$r4
1c005484:	44000d80 	bnez	$r12,12(0xc) # 1c005490 <KEY_Scan+0x8c>
1c005488:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c00548c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005490:	03400000 	andi	$r0,$r0,0x0
1c005494:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c005498:	57c0f7ff 	bl	-16140(0xfffc0f4) # 1c00158c <gpio_get_pin>
1c00549c:	0015008c 	move	$r12,$r4
1c0054a0:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c005494 <KEY_Scan+0x90>
1c0054a4:	50009000 	b	144(0x90) # 1c005534 <KEY_Scan+0x130>
1c0054a8:	02806004 	addi.w	$r4,$r0,24(0x18)
1c0054ac:	57c0e3ff 	bl	-16160(0xfffc0e0) # 1c00158c <gpio_get_pin>
1c0054b0:	0015008c 	move	$r12,$r4
1c0054b4:	44003d80 	bnez	$r12,60(0x3c) # 1c0054f0 <KEY_Scan+0xec>
1c0054b8:	02802804 	addi.w	$r4,$r0,10(0xa)
1c0054bc:	57d9c3ff 	bl	-9792(0xfffd9c0) # 1c002e7c <delay_ms>
1c0054c0:	02806004 	addi.w	$r4,$r0,24(0x18)
1c0054c4:	57c0cbff 	bl	-16184(0xfffc0c8) # 1c00158c <gpio_get_pin>
1c0054c8:	0015008c 	move	$r12,$r4
1c0054cc:	44000d80 	bnez	$r12,12(0xc) # 1c0054d8 <KEY_Scan+0xd4>
1c0054d0:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c0054d4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0054d8:	03400000 	andi	$r0,$r0,0x0
1c0054dc:	02806004 	addi.w	$r4,$r0,24(0x18)
1c0054e0:	57c0afff 	bl	-16212(0xfffc0ac) # 1c00158c <gpio_get_pin>
1c0054e4:	0015008c 	move	$r12,$r4
1c0054e8:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c0054dc <KEY_Scan+0xd8>
1c0054ec:	50004800 	b	72(0x48) # 1c005534 <KEY_Scan+0x130>
1c0054f0:	02806404 	addi.w	$r4,$r0,25(0x19)
1c0054f4:	57c09bff 	bl	-16232(0xfffc098) # 1c00158c <gpio_get_pin>
1c0054f8:	0015008c 	move	$r12,$r4
1c0054fc:	44003980 	bnez	$r12,56(0x38) # 1c005534 <KEY_Scan+0x130>
1c005500:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005504:	57d97bff 	bl	-9864(0xfffd978) # 1c002e7c <delay_ms>
1c005508:	02806404 	addi.w	$r4,$r0,25(0x19)
1c00550c:	57c083ff 	bl	-16256(0xfffc080) # 1c00158c <gpio_get_pin>
1c005510:	0015008c 	move	$r12,$r4
1c005514:	44000d80 	bnez	$r12,12(0xc) # 1c005520 <KEY_Scan+0x11c>
1c005518:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c00551c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005520:	03400000 	andi	$r0,$r0,0x0
1c005524:	02806404 	addi.w	$r4,$r0,25(0x19)
1c005528:	57c067ff 	bl	-16284(0xfffc064) # 1c00158c <gpio_get_pin>
1c00552c:	0015008c 	move	$r12,$r4
1c005530:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c005524 <KEY_Scan+0x120>
1c005534:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005538:	00150184 	move	$r4,$r12
1c00553c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005540:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005544:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005548:	4c000020 	jirl	$r0,$r1,0

1c00554c <FLAME_Init>:
FLAME_Init():
1c00554c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005550:	29803061 	st.w	$r1,$r3,12(0xc)
1c005554:	29802076 	st.w	$r22,$r3,8(0x8)
1c005558:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00555c:	00150005 	move	$r5,$r0
1c005560:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c005564:	57c2ffff 	bl	-15620(0xfffc2fc) # 1c001860 <gpio_set_direction>
1c005568:	03400000 	andi	$r0,$r0,0x0
1c00556c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005570:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005574:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005578:	4c000020 	jirl	$r0,$r1,0

1c00557c <Queue_isEmpty>:
Queue_isEmpty():
1c00557c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005580:	29807076 	st.w	$r22,$r3,28(0x1c)
1c005584:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005588:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00558c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005590:	44000d80 	bnez	$r12,12(0xc) # 1c00559c <Queue_isEmpty+0x20>
1c005594:	0015000c 	move	$r12,$r0
1c005598:	50002400 	b	36(0x24) # 1c0055bc <Queue_isEmpty+0x40>
1c00559c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0055a0:	2a40018d 	ld.hu	$r13,$r12,0
1c0055a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0055a8:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c0055ac:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c0055b8 <Queue_isEmpty+0x3c>
1c0055b0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0055b4:	50000800 	b	8(0x8) # 1c0055bc <Queue_isEmpty+0x40>
1c0055b8:	0015000c 	move	$r12,$r0
1c0055bc:	00150184 	move	$r4,$r12
1c0055c0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0055c4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0055c8:	4c000020 	jirl	$r0,$r1,0

1c0055cc <Queue_HadUse>:
Queue_HadUse():
1c0055cc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0055d0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0055d4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0055d8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0055dc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0055e0:	44000d80 	bnez	$r12,12(0xc) # 1c0055ec <Queue_HadUse+0x20>
1c0055e4:	0015000c 	move	$r12,$r0
1c0055e8:	50003800 	b	56(0x38) # 1c005620 <Queue_HadUse+0x54>
1c0055ec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0055f0:	2a40098d 	ld.hu	$r13,$r12,2(0x2)
1c0055f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0055f8:	2a40018c 	ld.hu	$r12,$r12,0
1c0055fc:	001131ac 	sub.w	$r12,$r13,$r12
1c005600:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c005604:	0284b18c 	addi.w	$r12,$r12,300(0x12c)
1c005608:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00560c:	0284b00c 	addi.w	$r12,$r0,300(0x12c)
1c005610:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c005614:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00561c <Queue_HadUse+0x50>
1c005618:	002a0007 	break	0x7
1c00561c:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c005620:	00150184 	move	$r4,$r12
1c005624:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c005628:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00562c:	4c000020 	jirl	$r0,$r1,0

1c005630 <Queue_NoUse>:
Queue_NoUse():
1c005630:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005634:	29807076 	st.w	$r22,$r3,28(0x1c)
1c005638:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00563c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c005640:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005644:	44000d80 	bnez	$r12,12(0xc) # 1c005650 <Queue_NoUse+0x20>
1c005648:	0015000c 	move	$r12,$r0
1c00564c:	50004000 	b	64(0x40) # 1c00568c <Queue_NoUse+0x5c>
1c005650:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005654:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c005658:	0015018d 	move	$r13,$r12
1c00565c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005660:	2a40018c 	ld.hu	$r12,$r12,0
1c005664:	001131ac 	sub.w	$r12,$r13,$r12
1c005668:	0284b18d 	addi.w	$r13,$r12,300(0x12c)
1c00566c:	0284b00c 	addi.w	$r12,$r0,300(0x12c)
1c005670:	0020b1ae 	mod.w	$r14,$r13,$r12
1c005674:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00567c <Queue_NoUse+0x4c>
1c005678:	002a0007 	break	0x7
1c00567c:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c005680:	0284ac0d 	addi.w	$r13,$r0,299(0x12b)
1c005684:	001131ac 	sub.w	$r12,$r13,$r12
1c005688:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c00568c:	00150184 	move	$r4,$r12
1c005690:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c005694:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005698:	4c000020 	jirl	$r0,$r1,0

1c00569c <Queue_Wirte>:
Queue_Wirte():
1c00569c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0056a0:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0056a4:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0056a8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0056ac:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0056b0:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0056b4:	001500cc 	move	$r12,$r6
1c0056b8:	297f5acc 	st.h	$r12,$r22,-42(0xfd6)
1c0056bc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0056c0:	44000d80 	bnez	$r12,12(0xc) # 1c0056cc <Queue_Wirte+0x30>
1c0056c4:	0015000c 	move	$r12,$r0
1c0056c8:	50009c00 	b	156(0x9c) # 1c005764 <Queue_Wirte+0xc8>
1c0056cc:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0056d0:	57ff63ff 	bl	-160(0xfffff60) # 1c005630 <Queue_NoUse>
1c0056d4:	0015008c 	move	$r12,$r4
1c0056d8:	0015018d 	move	$r13,$r12
1c0056dc:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c0056e0:	6c000dac 	bgeu	$r13,$r12,12(0xc) # 1c0056ec <Queue_Wirte+0x50>
1c0056e4:	0015000c 	move	$r12,$r0
1c0056e8:	50007c00 	b	124(0x7c) # 1c005764 <Queue_Wirte+0xc8>
1c0056ec:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0056f0:	50006400 	b	100(0x64) # 1c005754 <Queue_Wirte+0xb8>
1c0056f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0056f8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0056fc:	001031ac 	add.w	$r12,$r13,$r12
1c005700:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c005704:	2a4009ad 	ld.hu	$r13,$r13,2(0x2)
1c005708:	001501ae 	move	$r14,$r13
1c00570c:	2a00018d 	ld.bu	$r13,$r12,0
1c005710:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c005714:	0010398c 	add.w	$r12,$r12,$r14
1c005718:	2900118d 	st.b	$r13,$r12,4(0x4)
1c00571c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c005720:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c005724:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005728:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00572c:	0284b00c 	addi.w	$r12,$r0,300(0x12c)
1c005730:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c005734:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00573c <Queue_Wirte+0xa0>
1c005738:	002a0007 	break	0x7
1c00573c:	006f81cd 	bstrpick.w	$r13,$r14,0xf,0x0
1c005740:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c005744:	2940098d 	st.h	$r13,$r12,2(0x2)
1c005748:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00574c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005750:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c005754:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c005758:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00575c:	63ff99ac 	blt	$r13,$r12,-104(0x3ff98) # 1c0056f4 <Queue_Wirte+0x58>
1c005760:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005764:	00150184 	move	$r4,$r12
1c005768:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c00576c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005770:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005774:	4c000020 	jirl	$r0,$r1,0

1c005778 <Queue_Read>:
Queue_Read():
1c005778:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00577c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005780:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005784:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005788:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00578c:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c005790:	001500cc 	move	$r12,$r6
1c005794:	297f5acc 	st.h	$r12,$r22,-42(0xfd6)
1c005798:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00579c:	44000d80 	bnez	$r12,12(0xc) # 1c0057a8 <Queue_Read+0x30>
1c0057a0:	0015000c 	move	$r12,$r0
1c0057a4:	50009c00 	b	156(0x9c) # 1c005840 <Queue_Read+0xc8>
1c0057a8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0057ac:	57fe23ff 	bl	-480(0xffffe20) # 1c0055cc <Queue_HadUse>
1c0057b0:	0015008c 	move	$r12,$r4
1c0057b4:	0015018d 	move	$r13,$r12
1c0057b8:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c0057bc:	6c000dac 	bgeu	$r13,$r12,12(0xc) # 1c0057c8 <Queue_Read+0x50>
1c0057c0:	0015000c 	move	$r12,$r0
1c0057c4:	50007c00 	b	124(0x7c) # 1c005840 <Queue_Read+0xc8>
1c0057c8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0057cc:	50006400 	b	100(0x64) # 1c005830 <Queue_Read+0xb8>
1c0057d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0057d4:	2a40018c 	ld.hu	$r12,$r12,0
1c0057d8:	0015018e 	move	$r14,$r12
1c0057dc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0057e0:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0057e4:	001031ac 	add.w	$r12,$r13,$r12
1c0057e8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c0057ec:	001039ad 	add.w	$r13,$r13,$r14
1c0057f0:	2a0011ad 	ld.bu	$r13,$r13,4(0x4)
1c0057f4:	2900018d 	st.b	$r13,$r12,0
1c0057f8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0057fc:	2a40018c 	ld.hu	$r12,$r12,0
1c005800:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005804:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005808:	0284b00c 	addi.w	$r12,$r0,300(0x12c)
1c00580c:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c005810:	5c000980 	bne	$r12,$r0,8(0x8) # 1c005818 <Queue_Read+0xa0>
1c005814:	002a0007 	break	0x7
1c005818:	006f81cd 	bstrpick.w	$r13,$r14,0xf,0x0
1c00581c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c005820:	2940018d 	st.h	$r13,$r12,0
1c005824:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c005828:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00582c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c005830:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c005834:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c005838:	63ff99ac 	blt	$r13,$r12,-104(0x3ff98) # 1c0057d0 <Queue_Read+0x58>
1c00583c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005840:	00150184 	move	$r4,$r12
1c005844:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005848:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00584c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005850:	4c000020 	jirl	$r0,$r1,0

1c005854 <VIBRATION_Init>:
VIBRATION_Init():
1c005854:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005858:	29803061 	st.w	$r1,$r3,12(0xc)
1c00585c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005860:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005864:	00150005 	move	$r5,$r0
1c005868:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c00586c:	57bff7ff 	bl	-16396(0xfffbff4) # 1c001860 <gpio_set_direction>
1c005870:	03400000 	andi	$r0,$r0,0x0
1c005874:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005878:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00587c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005880:	4c000020 	jirl	$r0,$r1,0

1c005884 <BEEP_Init>:
BEEP_Init():
1c005884:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005888:	29803061 	st.w	$r1,$r3,12(0xc)
1c00588c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005890:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005894:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005898:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c00589c:	57bfc7ff 	bl	-16444(0xfffbfc4) # 1c001860 <gpio_set_direction>
1c0058a0:	03400000 	andi	$r0,$r0,0x0
1c0058a4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0058a8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0058ac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0058b0:	4c000020 	jirl	$r0,$r1,0

Disassembly of section .rodata:

1c0058c0 <msg_wakeup>:
msg_wakeup():
1c0058c0:	656b6177 	bge	$r11,$r23,93024(0x16b60) # 1c01c420 <_sidata+0x14eb4>
1c0058c4:	0a217075 	xvfmadd.d	$xr21,$xr3,$xr28,$xr2
	...

1c0058c9 <hexdecarr>:
hexdecarr():
1c0058c9:	33323130 	xvstelm.w	$xr16,$r9,-464(0x230),0x4
1c0058cd:	37363534 	0x37363534
1c0058d1:	62613938 	blt	$r9,$r24,-106184(0x26138) # 1bfeba09 <_start-0x145f7>
1c0058d5:	66656463 	bge	$r3,$r3,-105116(0x26564) # 1bfebe39 <_start-0x141c7>
1c0058d9:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0058dd:	79654b0a 	0x79654b0a
1c0058e1:	73657220 	vssrani.wu.d	$vr0,$vr17,0x1c
1c0058e5:	0d217465 	xvbitsel.v	$xr5,$xr3,$xr29,$xr2
1c0058e9:	0d00000a 	fsel	$f10,$f0,$f0,$fcc0
1c0058ed:	6970730a 	bltu	$r24,$r10,94320(0x17070) # 1c01c95d <_sidata+0x153f1>
1c0058f1:	6f6f6220 	bgeu	$r17,$r0,-37024(0x36f60) # 1bffc851 <_start-0x37af>
1c0058f5:	0d000074 	fsel	$f20,$f3,$f0,$fcc0
1c0058f9:	676f640a 	bge	$r0,$r10,-37020(0x36f64) # 1bffc85d <_start-0x37a3>
1c0058fd:	72616220 	0x72616220
1c005901:	0a0d216b 	0x0a0d216b
1c005905:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005909:	6b61770a 	bltu	$r24,$r10,-40588(0x36174) # 1bffba7d <_start-0x4583>
1c00590d:	21705565 	sc.w	$r5,$r11,28756(0x7054)
1c005911:	b4000a0d 	0xb4000a0d
1c005915:	d01c001d 	0xd01c001d
1c005919:	d01c001e 	0xd01c001e
1c00591d:	d01c001e 	0xd01c001e
1c005921:	d01c001e 	0xd01c001e
1c005925:	d01c001e 	0xd01c001e
1c005929:	d01c001e 	0xd01c001e
1c00592d:	d01c001e 	0xd01c001e
1c005931:	d01c001e 	0xd01c001e
1c005935:	d01c001e 	0xd01c001e
1c005939:	d01c001e 	0xd01c001e
1c00593d:	cc1c001e 	0xcc1c001e
1c005941:	541c001d 	bl	7609344(0x741c00) # 1c747541 <_sidata+0x73ffd5>
1c005945:	541c001e 	bl	7871488(0x781c00) # 1c787545 <_sidata+0x77ffd9>
1c005949:	541c001e 	bl	7871488(0x781c00) # 1c787549 <_sidata+0x77ffdd>
1c00594d:	541c001e 	bl	7871488(0x781c00) # 1c78754d <_sidata+0x77ffe1>
1c005951:	541c001e 	bl	7871488(0x781c00) # 1c787551 <_sidata+0x77ffe5>
1c005955:	541c001e 	bl	7871488(0x781c00) # 1c787555 <_sidata+0x77ffe9>
1c005959:	541c001e 	bl	7871488(0x781c00) # 1c787559 <_sidata+0x77ffed>
1c00595d:	541c001e 	bl	7871488(0x781c00) # 1c78755d <_sidata+0x77fff1>
1c005961:	541c001e 	bl	7871488(0x781c00) # 1c787561 <_sidata+0x77fff5>
1c005965:	d01c001e 	0xd01c001e
1c005969:	d01c001e 	0xd01c001e
1c00596d:	d01c001e 	0xd01c001e
1c005971:	d01c001e 	0xd01c001e
1c005975:	d01c001e 	0xd01c001e
1c005979:	d01c001e 	0xd01c001e
1c00597d:	d01c001e 	0xd01c001e
1c005981:	d01c001e 	0xd01c001e
1c005985:	d01c001e 	0xd01c001e
1c005989:	d01c001e 	0xd01c001e
1c00598d:	d01c001e 	0xd01c001e
1c005991:	d01c001e 	0xd01c001e
1c005995:	d01c001e 	0xd01c001e
1c005999:	d01c001e 	0xd01c001e
1c00599d:	d01c001e 	0xd01c001e
1c0059a1:	d01c001e 	0xd01c001e
1c0059a5:	d01c001e 	0xd01c001e
1c0059a9:	d01c001e 	0xd01c001e
1c0059ad:	d01c001e 	0xd01c001e
1c0059b1:	d01c001e 	0xd01c001e
1c0059b5:	d01c001e 	0xd01c001e
1c0059b9:	d01c001e 	0xd01c001e
1c0059bd:	d01c001e 	0xd01c001e
1c0059c1:	d01c001e 	0xd01c001e
1c0059c5:	d01c001e 	0xd01c001e
1c0059c9:	d01c001e 	0xd01c001e
1c0059cd:	d01c001e 	0xd01c001e
1c0059d1:	d01c001e 	0xd01c001e
1c0059d5:	d01c001e 	0xd01c001e
1c0059d9:	d01c001e 	0xd01c001e
1c0059dd:	d01c001e 	0xd01c001e
1c0059e1:	d01c001e 	0xd01c001e
1c0059e5:	d01c001e 	0xd01c001e
1c0059e9:	d01c001e 	0xd01c001e
1c0059ed:	d01c001e 	0xd01c001e
1c0059f1:	d01c001e 	0xd01c001e
1c0059f5:	d01c001e 	0xd01c001e
1c0059f9:	d01c001e 	0xd01c001e
1c0059fd:	d01c001e 	0xd01c001e
1c005a01:	d01c001e 	0xd01c001e
1c005a05:	441c001e 	bnez	$r0,-517120(0x781c00) # 1bf87605 <_start-0x789fb>
1c005a09:	6c1c001d 	bgeu	$r0,$r29,7168(0x1c00) # 1c007609 <_sidata+0x9d>
1c005a0d:	d41c001c 	0xd41c001c
1c005a11:	d01c001c 	0xd01c001c
1c005a15:	d01c001e 	0xd01c001e
1c005a19:	d01c001e 	0xd01c001e
1c005a1d:	d01c001e 	0xd01c001e
1c005a21:	d01c001e 	0xd01c001e
1c005a25:	d01c001e 	0xd01c001e
1c005a29:	d01c001e 	0xd01c001e
1c005a2d:	d01c001e 	0xd01c001e
1c005a31:	d01c001e 	0xd01c001e
1c005a35:	d01c001e 	0xd01c001e
1c005a39:	0c1c001e 	0x0c1c001e
1c005a3d:	7c1c001d 	0x7c1c001d
1c005a41:	d01c001d 	0xd01c001d
1c005a45:	d01c001e 	0xd01c001e
1c005a49:	401c001e 	beqz	$r0,-517120(0x781c00) # 1bf87649 <_start-0x789b7>
1c005a4d:	d01c001c 	0xd01c001c
1c005a51:	9c1c001e 	0x9c1c001e
1c005a55:	d01c001c 	0xd01c001c
1c005a59:	d01c001e 	0xd01c001e
1c005a5d:	7c1c001e 	0x7c1c001e
1c005a61:	0a1c001d 	xvfmadd.s	$xr29,$xr0,$xr0,$xr24
1c005a65:	7c000000 	0x7c000000
1c005a69:	7c7c7c7c 	0x7c7c7c7c
1c005a6d:	7c7c7c7c 	0x7c7c7c7c
1c005a71:	7c7c7c7c 	0x7c7c7c7c
1c005a75:	7c7c7c7c 	0x7c7c7c7c
1c005a79:	7c7c7c7c 	0x7c7c7c7c
1c005a7d:	7c7c7c7c 	0x7c7c7c7c
1c005a81:	7c7c7c7c 	0x7c7c7c7c
1c005a85:	7c7c7c7c 	0x7c7c7c7c
1c005a89:	7c7c7c7c 	0x7c7c7c7c
1c005a8d:	7c7c7c7c 	0x7c7c7c7c
1c005a91:	7c7c7c7c 	0x7c7c7c7c
1c005a95:	7c7c7c7c 	0x7c7c7c7c
1c005a99:	7c7c7c7c 	0x7c7c7c7c
1c005a9d:	7c7c7c7c 	0x7c7c7c7c
1c005aa1:	7c7c7c7c 	0x7c7c7c7c
1c005aa5:	7c7c7c7c 	0x7c7c7c7c
1c005aa9:	7c7c7c7c 	0x7c7c7c7c
1c005aad:	7c7c7c7c 	0x7c7c7c7c
1c005ab1:	7c7c7c7c 	0x7c7c7c7c
1c005ab5:	7c7c7c7c 	0x7c7c7c7c
1c005ab9:	7c7c7c7c 	0x7c7c7c7c
1c005abd:	7c7c7c7c 	0x7c7c7c7c
1c005ac1:	7c7c7c7c 	0x7c7c7c7c
1c005ac5:	7c7c7c7c 	0x7c7c7c7c
1c005ac9:	7c00000a 	0x7c00000a
1c005acd:	7c20207c 	0x7c20207c
1c005ad1:	7c7c7c7c 	0x7c7c7c7c
1c005ad5:	7c7c7c7c 	0x7c7c7c7c
1c005ad9:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005add:	7c202020 	0x7c202020
1c005ae1:	7c7c7c7c 	0x7c7c7c7c
1c005ae5:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005ae9:	7c202020 	0x7c202020
1c005aed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005af1:	7c7c2020 	0x7c7c2020
1c005af5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005af9:	7c7c7c20 	0x7c7c7c20
1c005afd:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005b01:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005b05:	7c7c7c7c 	0x7c7c7c7c
1c005b09:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005b0d:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005b11:	7c7c7c7c 	0x7c7c7c7c
1c005b15:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005b19:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005b1d:	7c7c7c7c 	0x7c7c7c7c
1c005b21:	7c202020 	0x7c202020
1c005b25:	7c7c7c7c 	0x7c7c7c7c
1c005b29:	7c7c2020 	0x7c7c2020
1c005b2d:	7c00000a 	0x7c00000a
1c005b31:	7c20207c 	0x7c20207c
1c005b35:	7c7c7c7c 	0x7c7c7c7c
1c005b39:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b3d:	7c7c2020 	0x7c7c2020
1c005b41:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005b45:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b49:	7c7c2020 	0x7c7c2020
1c005b4d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005b51:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b55:	7c202020 	0x7c202020
1c005b59:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b5d:	7c7c7c20 	0x7c7c7c20
1c005b61:	7c20207c 	0x7c20207c
1c005b65:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b69:	7c7c7c20 	0x7c7c7c20
1c005b6d:	7c202020 	0x7c202020
1c005b71:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b75:	7c7c7c20 	0x7c7c7c20
1c005b79:	7c202020 	0x7c202020
1c005b7d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005b81:	7c7c7c20 	0x7c7c7c20
1c005b85:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005b89:	7c7c7c7c 	0x7c7c7c7c
1c005b8d:	7c7c2020 	0x7c7c2020
1c005b91:	7c00000a 	0x7c00000a
1c005b95:	7c20207c 	0x7c20207c
1c005b99:	7c7c7c7c 	0x7c7c7c7c
1c005b9d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005ba1:	7c7c7c20 	0x7c7c7c20
1c005ba5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005ba9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005bad:	7c7c7c20 	0x7c7c7c20
1c005bb1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005bb5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005bb9:	20207c20 	ll.w	$r0,$r1,8316(0x207c)
1c005bbd:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005bc1:	7c7c7c20 	0x7c7c7c20
1c005bc5:	7c7c2020 	0x7c7c2020
1c005bc9:	7c7c7c7c 	0x7c7c7c7c
1c005bcd:	7c7c7c7c 	0x7c7c7c7c
1c005bd1:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005bd5:	7c7c7c20 	0x7c7c7c20
1c005bd9:	7c7c7c7c 	0x7c7c7c7c
1c005bdd:	7c7c2020 	0x7c7c2020
1c005be1:	7c7c7c7c 	0x7c7c7c7c
1c005be5:	7c7c7c20 	0x7c7c7c20
1c005be9:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c005bed:	7c7c7c20 	0x7c7c7c20
1c005bf1:	7c7c2020 	0x7c7c2020
1c005bf5:	7c00000a 	0x7c00000a
1c005bf9:	7c20207c 	0x7c20207c
1c005bfd:	7c7c7c7c 	0x7c7c7c7c
1c005c01:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c05:	7c7c7c20 	0x7c7c7c20
1c005c09:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c0d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c11:	7c7c7c20 	0x7c7c7c20
1c005c15:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c19:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c1d:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c005c21:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c005c25:	7c7c7c20 	0x7c7c7c20
1c005c29:	7c7c2020 	0x7c7c2020
1c005c2d:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005c31:	7c7c7c20 	0x7c7c7c20
1c005c35:	7c7c7c7c 	0x7c7c7c7c
1c005c39:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005c3d:	7c7c7c7c 	0x7c7c7c7c
1c005c41:	7c7c2020 	0x7c7c2020
1c005c45:	7c7c7c7c 	0x7c7c7c7c
1c005c49:	7c7c7c20 	0x7c7c7c20
1c005c4d:	7c7c2020 	0x7c7c2020
1c005c51:	7c7c2020 	0x7c7c2020
1c005c55:	7c7c2020 	0x7c7c2020
1c005c59:	7c00000a 	0x7c00000a
1c005c5d:	7c20207c 	0x7c20207c
1c005c61:	7c7c7c7c 	0x7c7c7c7c
1c005c65:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c69:	7c7c7c20 	0x7c7c7c20
1c005c6d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c71:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c75:	7c7c7c20 	0x7c7c7c20
1c005c79:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c7d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c81:	7c7c7c20 	0x7c7c7c20
1c005c85:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c005c89:	7c7c7c20 	0x7c7c7c20
1c005c8d:	7c7c2020 	0x7c7c2020
1c005c91:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005c95:	7c7c7c20 	0x7c7c7c20
1c005c99:	7c7c7c7c 	0x7c7c7c7c
1c005c9d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005ca1:	7c7c7c20 	0x7c7c7c20
1c005ca5:	7c7c2020 	0x7c7c2020
1c005ca9:	7c7c7c7c 	0x7c7c7c7c
1c005cad:	7c7c7c20 	0x7c7c7c20
1c005cb1:	7c7c2020 	0x7c7c2020
1c005cb5:	7c20207c 	0x7c20207c
1c005cb9:	7c7c2020 	0x7c7c2020
1c005cbd:	7c00000a 	0x7c00000a
1c005cc1:	7c20207c 	0x7c20207c
1c005cc5:	7c7c7c7c 	0x7c7c7c7c
1c005cc9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005ccd:	7c7c2020 	0x7c7c2020
1c005cd1:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005cd5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005cd9:	7c7c2020 	0x7c7c2020
1c005cdd:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005ce1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005ce5:	7c7c7c20 	0x7c7c7c20
1c005ce9:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005ced:	7c7c7c20 	0x7c7c7c20
1c005cf1:	7c202020 	0x7c202020
1c005cf5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005cf9:	7c7c7c20 	0x7c7c7c20
1c005cfd:	7c202020 	0x7c202020
1c005d01:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005d05:	7c7c7c7c 	0x7c7c7c7c
1c005d09:	7c202020 	0x7c202020
1c005d0d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005d11:	7c7c7c20 	0x7c7c7c20
1c005d15:	7c7c2020 	0x7c7c2020
1c005d19:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005d1d:	7c7c2020 	0x7c7c2020
1c005d21:	7c00000a 	0x7c00000a
1c005d25:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005d29:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005d2d:	7c7c7c7c 	0x7c7c7c7c
1c005d31:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005d35:	7c202020 	0x7c202020
1c005d39:	7c7c7c7c 	0x7c7c7c7c
1c005d3d:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005d41:	7c202020 	0x7c202020
1c005d45:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005d49:	7c7c7c20 	0x7c7c7c20
1c005d4d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c005d51:	7c7c7c20 	0x7c7c7c20
1c005d55:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005d59:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005d5d:	7c7c7c7c 	0x7c7c7c7c
1c005d61:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005d65:	7c202020 	0x7c202020
1c005d69:	7c7c7c7c 	0x7c7c7c7c
1c005d6d:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c005d71:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c005d75:	7c7c7c7c 	0x7c7c7c7c
1c005d79:	7c7c2020 	0x7c7c2020
1c005d7d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c005d81:	7c7c2020 	0x7c7c2020
1c005d85:	7c00000a 	0x7c00000a
1c005d89:	7c7c7c7c 	0x7c7c7c7c
1c005d8d:	7c7c7c7c 	0x7c7c7c7c
1c005d91:	7c7c7c7c 	0x7c7c7c7c
1c005d95:	7c7c7c7c 	0x7c7c7c7c
1c005d99:	7c7c7c7c 	0x7c7c7c7c
1c005d9d:	7c7c7c7c 	0x7c7c7c7c
1c005da1:	7c7c7c7c 	0x7c7c7c7c
1c005da5:	7c7c7c7c 	0x7c7c7c7c
1c005da9:	7c7c7c7c 	0x7c7c7c7c
1c005dad:	325b7c7c 	xvldrepl.h	$xr28,$r3,-578(0xdbe)
1c005db1:	20343230 	ll.w	$r16,$r17,13360(0x3430)
1c005db5:	4e4f4f4c 	jirl	$r12,$r26,-110772(0x24f4c)
1c005db9:	4e4f5347 	jirl	$r7,$r26,-110768(0x24f50)
1c005dbd:	7c7c7c5d 	0x7c7c7c5d
1c005dc1:	7c7c7c7c 	0x7c7c7c7c
1c005dc5:	7c7c7c7c 	0x7c7c7c7c
1c005dc9:	7c7c7c7c 	0x7c7c7c7c
1c005dcd:	7c7c7c7c 	0x7c7c7c7c
1c005dd1:	7c7c7c7c 	0x7c7c7c7c
1c005dd5:	7c7c7c7c 	0x7c7c7c7c
1c005dd9:	7c7c7c7c 	0x7c7c7c7c
1c005ddd:	7c7c7c7c 	0x7c7c7c7c
1c005de1:	7c7c7c7c 	0x7c7c7c7c
1c005de5:	7c7c7c7c 	0x7c7c7c7c
1c005de9:	0900000a 	0x0900000a
1c005ded:	0a006425 	0x0a006425
1c005df1:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005df5:	776f440a 	xvssrarni.du.q	$xr10,$xr0,0x51
1c005df9:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c005dfd:	0050550a 	0x0050550a
1c005e01:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005e05:	6c754d0a 	bgeu	$r8,$r10,30028(0x754c) # 1c00d351 <_sidata+0x5de5>
1c005e09:	776f4469 	xvssrarni.du.q	$xr9,$xr3,0x51
1c005e0d:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c005e11:	756f430a 	0x756f430a
1c005e15:	4f20746e 	jirl	$r14,$r3,-57228(0x32074)
1c005e19:	0d000056 	fsel	$f22,$f2,$f0,$fcc0
1c005e1d:	3030090a 	0x3030090a
1c005e21:	09313009 	0x09313009
1c005e25:	30093230 	0x30093230
1c005e29:	34300933 	0x34300933
1c005e2d:	09353009 	0x09353009
1c005e31:	30093630 	0x30093630
1c005e35:	38300937 	fldx.s	$f23,$r9,$r2
1c005e39:	09393009 	0x09393009
1c005e3d:	31093031 	0x31093031
1c005e41:	0d000031 	fsel	$f17,$f1,$f0,$fcc0
1c005e45:	746e630a 	0x746e630a
1c005e49:	09000000 	0x09000000
1c005e4d:	00643425 	bstrins.w	$r5,$r1,0x4,0xd
1c005e51:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005e55:	7361420a 	vssrani.w.d	$vr10,$vr16,0x10
1c005e59:	6c615665 	bgeu	$r19,$r5,24916(0x6154) # 1c00bfad <_sidata+0x4a41>
1c005e5d:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005e61:	6275530a 	blt	$r24,$r10,-101040(0x27550) # 1bfed3b1 <_start-0x12c4f>
1c005e65:	006c6156 	bstrins.w	$r22,$r10,0xc,0x18
1c005e69:	09000000 	0x09000000
1c005e6d:	00643225 	bstrins.w	$r5,$r17,0x4,0xc
1c005e71:	09000000 	0x09000000
1c005e75:	00643325 	bstrins.w	$r5,$r25,0x4,0xc
1c005e79:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c005e7d:	203c200a 	ll.w	$r10,$r0,15392(0x3c20)
1c005e81:	3a515249 	0x3a515249
1c005e85:	20642520 	ll.w	$r0,$r9,25636(0x6424)
1c005e89:	636e7566 	blt	$r11,$r6,-37260(0x36e74) # 1bffccfd <_start-0x3303>
1c005e8d:	2073253a 	ll.w	$r26,$r9,29476(0x7324)
1c005e91:	0d3e2020 	0x0d3e2020
1c005e95:	0a00000a 	0x0a00000a
1c005e99:	2e2e2e2e 	0x2e2e2e2e
1c005e9d:	2e2e2e2e 	0x2e2e2e2e
1c005ea1:	2e2e2e2e 	0x2e2e2e2e
1c005ea5:	464f532e 	bnez	$r25,3821392(0x3a4f50) # 1c3aadf5 <_sidata+0x3a3889>
1c005ea9:	4e495f54 	jirl	$r20,$r26,-112292(0x2495c)
1c005ead:	2e2e2e54 	0x2e2e2e54
1c005eb1:	2e2e2e2e 	0x2e2e2e2e
1c005eb5:	2e2e2e2e 	0x2e2e2e2e
1c005eb9:	0a2e2e2e 	xvfmadd.d	$xr14,$xr17,$xr11,$xr28
1c005ebd:	0d00000d 	fsel	$f13,$f0,$f0,$fcc0
1c005ec1:	2e2e2e0a 	0x2e2e2e0a
1c005ec5:	2e2e2e2e 	0x2e2e2e2e
1c005ec9:	2e2e2e2e 	0x2e2e2e2e
1c005ecd:	41422e2e 	beqz	$r17,3752492(0x39422c) # 1c39a0f9 <_sidata+0x392b8d>
1c005ed1:	41465f54 	beqz	$r26,-3062180(0x51465c) # 1bd1a52d <_start-0x2e5ad3>
1c005ed5:	2e2e4c49 	0x2e2e4c49
1c005ed9:	2e2e2e2e 	0x2e2e2e2e
1c005edd:	2e2e2e2e 	0x2e2e2e2e
1c005ee1:	2e2e2e2e 	0x2e2e2e2e
1c005ee5:	0d000a0d 	fsel	$f13,$f16,$f2,$fcc0
1c005ee9:	2e2e2e0a 	0x2e2e2e0a
1c005eed:	2e2e2e2e 	0x2e2e2e2e
1c005ef1:	2e2e2e2e 	0x2e2e2e2e
1c005ef5:	44412e2e 	bnez	$r17,3686700(0x38412c) # 1c38a021 <_sidata+0x382ab5>
1c005ef9:	2e2e2e43 	0x2e2e2e43
1c005efd:	2e2e2e2e 	0x2e2e2e2e
1c005f01:	2e2e2e2e 	0x2e2e2e2e
1c005f05:	0d2e2e2e 	xvbitsel.v	$xr14,$xr17,$xr11,$xr28
1c005f09:	4300000a 	beqz	$r0,2818048(0x2b0000) # 1c2b5f09 <_sidata+0x2ae99d>
1c005f0d:	2065726f 	ll.w	$r15,$r19,25968(0x6570)
1c005f11:	656d6954 	bge	$r10,$r20,93544(0x16d68) # 1c01cc79 <_sidata+0x1570d>
1c005f15:	6c632072 	bgeu	$r3,$r18,25376(0x6320) # 1c00c235 <_sidata+0x4cc9>
1c005f19:	20726165 	ll.w	$r5,$r11,29280(0x7260)
1c005f1d:	65746e69 	bge	$r19,$r9,95340(0x1746c) # 1c01d389 <_sidata+0x15e1d>
1c005f21:	70757272 	vmax.wu	$vr18,$vr19,$vr28
1c005f25:	0d2e2e74 	xvbitsel.v	$xr20,$xr19,$xr11,$xr28
1c005f29:	 	bge	$r0,$r10,0 # 1c005f29 <hexdecarr+0x660>

1c005f2c <Ext_IrqHandle>:
1c005f2c:	1c003564 	pcaddu12i	$r4,427(0x1ab)
1c005f30:	1c0035b0 	pcaddu12i	$r16,429(0x1ad)
1c005f34:	1c0035fc 	pcaddu12i	$r28,431(0x1af)
1c005f38:	1c003648 	pcaddu12i	$r8,434(0x1b2)
1c005f3c:	1c003694 	pcaddu12i	$r20,436(0x1b4)
1c005f40:	1c0036e0 	pcaddu12i	$r0,439(0x1b7)
1c005f44:	1c00372c 	pcaddu12i	$r12,441(0x1b9)
1c005f48:	1c003778 	pcaddu12i	$r24,443(0x1bb)
1c005f4c:	1c0037c4 	pcaddu12i	$r4,446(0x1be)
1c005f50:	1c003810 	pcaddu12i	$r16,448(0x1c0)
1c005f54:	1c00385c 	pcaddu12i	$r28,450(0x1c2)
1c005f58:	1c0038a8 	pcaddu12i	$r8,453(0x1c5)
1c005f5c:	1c0038f4 	pcaddu12i	$r20,455(0x1c7)
1c005f60:	1c003940 	pcaddu12i	$r0,458(0x1ca)
1c005f64:	1c00398c 	pcaddu12i	$r12,460(0x1cc)
1c005f68:	1c0039d8 	pcaddu12i	$r24,462(0x1ce)
1c005f6c:	1c003a24 	pcaddu12i	$r4,465(0x1d1)
1c005f70:	1c003a70 	pcaddu12i	$r16,467(0x1d3)
1c005f74:	1c003abc 	pcaddu12i	$r28,469(0x1d5)
1c005f78:	1c003b08 	pcaddu12i	$r8,472(0x1d8)
1c005f7c:	1c003b54 	pcaddu12i	$r20,474(0x1da)
1c005f80:	1c003ba0 	pcaddu12i	$r0,477(0x1dd)
1c005f84:	1c003bec 	pcaddu12i	$r12,479(0x1df)
1c005f88:	1c003c38 	pcaddu12i	$r24,481(0x1e1)
1c005f8c:	1c003c84 	pcaddu12i	$r4,484(0x1e4)
1c005f90:	1c003cd0 	pcaddu12i	$r16,486(0x1e6)
1c005f94:	1c003d1c 	pcaddu12i	$r28,488(0x1e8)
1c005f98:	1c003d68 	pcaddu12i	$r8,491(0x1eb)
1c005f9c:	1c003db4 	pcaddu12i	$r20,493(0x1ed)
1c005fa0:	1c003e00 	pcaddu12i	$r0,496(0x1f0)
1c005fa4:	1c003e4c 	pcaddu12i	$r12,498(0x1f2)
1c005fa8:	1c003e98 	pcaddu12i	$r24,500(0x1f4)
1c005fac:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fb0:	1c00412c 	pcaddu12i	$r12,521(0x209)
1c005fb4:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fb8:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fbc:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fc0:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fc4:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fc8:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fcc:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fd0:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fd4:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fd8:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fdc:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fe0:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fe4:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fe8:	1c00417c 	pcaddu12i	$r28,523(0x20b)
1c005fec:	1c004148 	pcaddu12i	$r8,522(0x20a)

1c005ff0 <__FUNCTION__.1650>:
1c005ff0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d468 <_sidata+0x15efc>
1c005ff4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d058 <_sidata+0x15aec>
1c005ff8:	5f30616f 	bne	$r11,$r15,-53152(0x33060) # 1bff9058 <_start-0x6fa8>
1c005ffc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd16c <_start-0x2e94>
1c006000:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ce60 <_sidata+0x58f4>
1c006004:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006008 <__FUNCTION__.1654>:
1c006008:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d480 <_sidata+0x15f14>
1c00600c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d070 <_sidata+0x15b04>
1c006010:	5f31616f 	bne	$r11,$r15,-52896(0x33160) # 1bff9170 <_start-0x6e90>
1c006014:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd184 <_start-0x2e7c>
1c006018:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ce78 <_sidata+0x590c>
1c00601c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006020 <__FUNCTION__.1658>:
1c006020:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d498 <_sidata+0x15f2c>
1c006024:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d088 <_sidata+0x15b1c>
1c006028:	5f32616f 	bne	$r11,$r15,-52640(0x33260) # 1bff9288 <_start-0x6d78>
1c00602c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd19c <_start-0x2e64>
1c006030:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ce90 <_sidata+0x5924>
1c006034:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006038 <__FUNCTION__.1662>:
1c006038:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d4b0 <_sidata+0x15f44>
1c00603c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d0a0 <_sidata+0x15b34>
1c006040:	5f33616f 	bne	$r11,$r15,-52384(0x33360) # 1bff93a0 <_start-0x6c60>
1c006044:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd1b4 <_start-0x2e4c>
1c006048:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cea8 <_sidata+0x593c>
1c00604c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006050 <__FUNCTION__.1666>:
1c006050:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d4c8 <_sidata+0x15f5c>
1c006054:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d0b8 <_sidata+0x15b4c>
1c006058:	5f34616f 	bne	$r11,$r15,-52128(0x33460) # 1bff94b8 <_start-0x6b48>
1c00605c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd1cc <_start-0x2e34>
1c006060:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cec0 <_sidata+0x5954>
1c006064:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006068 <__FUNCTION__.1670>:
1c006068:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d4e0 <_sidata+0x15f74>
1c00606c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d0d0 <_sidata+0x15b64>
1c006070:	5f35616f 	bne	$r11,$r15,-51872(0x33560) # 1bff95d0 <_start-0x6a30>
1c006074:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd1e4 <_start-0x2e1c>
1c006078:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ced8 <_sidata+0x596c>
1c00607c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006080 <__FUNCTION__.1674>:
1c006080:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d4f8 <_sidata+0x15f8c>
1c006084:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d0e8 <_sidata+0x15b7c>
1c006088:	5f36616f 	bne	$r11,$r15,-51616(0x33660) # 1bff96e8 <_start-0x6918>
1c00608c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd1fc <_start-0x2e04>
1c006090:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cef0 <_sidata+0x5984>
1c006094:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006098 <__FUNCTION__.1678>:
1c006098:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d510 <_sidata+0x15fa4>
1c00609c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d100 <_sidata+0x15b94>
1c0060a0:	5f37616f 	bne	$r11,$r15,-51360(0x33760) # 1bff9800 <_start-0x6800>
1c0060a4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd214 <_start-0x2dec>
1c0060a8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf08 <_sidata+0x599c>
1c0060ac:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0060b0 <__FUNCTION__.1682>:
1c0060b0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d528 <_sidata+0x15fbc>
1c0060b4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d118 <_sidata+0x15bac>
1c0060b8:	5f30626f 	bne	$r19,$r15,-53152(0x33060) # 1bff9118 <_start-0x6ee8>
1c0060bc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd22c <_start-0x2dd4>
1c0060c0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf20 <_sidata+0x59b4>
1c0060c4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0060c8 <__FUNCTION__.1686>:
1c0060c8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d540 <_sidata+0x15fd4>
1c0060cc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d130 <_sidata+0x15bc4>
1c0060d0:	5f31626f 	bne	$r19,$r15,-52896(0x33160) # 1bff9230 <_start-0x6dd0>
1c0060d4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd244 <_start-0x2dbc>
1c0060d8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf38 <_sidata+0x59cc>
1c0060dc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0060e0 <__FUNCTION__.1690>:
1c0060e0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d558 <_sidata+0x15fec>
1c0060e4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d148 <_sidata+0x15bdc>
1c0060e8:	5f32626f 	bne	$r19,$r15,-52640(0x33260) # 1bff9348 <_start-0x6cb8>
1c0060ec:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd25c <_start-0x2da4>
1c0060f0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf50 <_sidata+0x59e4>
1c0060f4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0060f8 <__FUNCTION__.1694>:
1c0060f8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d570 <_sidata+0x16004>
1c0060fc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d160 <_sidata+0x15bf4>
1c006100:	5f33626f 	bne	$r19,$r15,-52384(0x33360) # 1bff9460 <_start-0x6ba0>
1c006104:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd274 <_start-0x2d8c>
1c006108:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf68 <_sidata+0x59fc>
1c00610c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006110 <__FUNCTION__.1698>:
1c006110:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d588 <_sidata+0x1601c>
1c006114:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d178 <_sidata+0x15c0c>
1c006118:	5f34626f 	bne	$r19,$r15,-52128(0x33460) # 1bff9578 <_start-0x6a88>
1c00611c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd28c <_start-0x2d74>
1c006120:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf80 <_sidata+0x5a14>
1c006124:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006128 <__FUNCTION__.1702>:
1c006128:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d5a0 <_sidata+0x16034>
1c00612c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d190 <_sidata+0x15c24>
1c006130:	5f35626f 	bne	$r19,$r15,-51872(0x33560) # 1bff9690 <_start-0x6970>
1c006134:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd2a4 <_start-0x2d5c>
1c006138:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cf98 <_sidata+0x5a2c>
1c00613c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006140 <__FUNCTION__.1706>:
1c006140:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d5b8 <_sidata+0x1604c>
1c006144:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d1a8 <_sidata+0x15c3c>
1c006148:	5f36626f 	bne	$r19,$r15,-51616(0x33660) # 1bff97a8 <_start-0x6858>
1c00614c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd2bc <_start-0x2d44>
1c006150:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cfb0 <_sidata+0x5a44>
1c006154:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006158 <__FUNCTION__.1710>:
1c006158:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d5d0 <_sidata+0x16064>
1c00615c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d1c0 <_sidata+0x15c54>
1c006160:	5f37626f 	bne	$r19,$r15,-51360(0x33760) # 1bff98c0 <_start-0x6740>
1c006164:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd2d4 <_start-0x2d2c>
1c006168:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cfc8 <_sidata+0x5a5c>
1c00616c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006170 <__FUNCTION__.1714>:
1c006170:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d5e8 <_sidata+0x1607c>
1c006174:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d1d8 <_sidata+0x15c6c>
1c006178:	5f30636f 	bne	$r27,$r15,-53152(0x33060) # 1bff91d8 <_start-0x6e28>
1c00617c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd2ec <_start-0x2d14>
1c006180:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cfe0 <_sidata+0x5a74>
1c006184:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006188 <__FUNCTION__.1718>:
1c006188:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d600 <_sidata+0x16094>
1c00618c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d1f0 <_sidata+0x15c84>
1c006190:	5f31636f 	bne	$r27,$r15,-52896(0x33160) # 1bff92f0 <_start-0x6d10>
1c006194:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd304 <_start-0x2cfc>
1c006198:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00cff8 <_sidata+0x5a8c>
1c00619c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0061a0 <__FUNCTION__.1722>:
1c0061a0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d618 <_sidata+0x160ac>
1c0061a4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d208 <_sidata+0x15c9c>
1c0061a8:	5f32636f 	bne	$r27,$r15,-52640(0x33260) # 1bff9408 <_start-0x6bf8>
1c0061ac:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd31c <_start-0x2ce4>
1c0061b0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d010 <_sidata+0x5aa4>
1c0061b4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0061b8 <__FUNCTION__.1726>:
1c0061b8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d630 <_sidata+0x160c4>
1c0061bc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d220 <_sidata+0x15cb4>
1c0061c0:	5f33636f 	bne	$r27,$r15,-52384(0x33360) # 1bff9520 <_start-0x6ae0>
1c0061c4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd334 <_start-0x2ccc>
1c0061c8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d028 <_sidata+0x5abc>
1c0061cc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0061d0 <__FUNCTION__.1730>:
1c0061d0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d648 <_sidata+0x160dc>
1c0061d4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d238 <_sidata+0x15ccc>
1c0061d8:	5f34636f 	bne	$r27,$r15,-52128(0x33460) # 1bff9638 <_start-0x69c8>
1c0061dc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd34c <_start-0x2cb4>
1c0061e0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d040 <_sidata+0x5ad4>
1c0061e4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0061e8 <__FUNCTION__.1734>:
1c0061e8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d660 <_sidata+0x160f4>
1c0061ec:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d250 <_sidata+0x15ce4>
1c0061f0:	5f35636f 	bne	$r27,$r15,-51872(0x33560) # 1bff9750 <_start-0x68b0>
1c0061f4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd364 <_start-0x2c9c>
1c0061f8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d058 <_sidata+0x5aec>
1c0061fc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006200 <__FUNCTION__.1738>:
1c006200:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d678 <_sidata+0x1610c>
1c006204:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d268 <_sidata+0x15cfc>
1c006208:	5f36636f 	bne	$r27,$r15,-51616(0x33660) # 1bff9868 <_start-0x6798>
1c00620c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd37c <_start-0x2c84>
1c006210:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d070 <_sidata+0x5b04>
1c006214:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006218 <__FUNCTION__.1742>:
1c006218:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d690 <_sidata+0x16124>
1c00621c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d280 <_sidata+0x15d14>
1c006220:	5f37636f 	bne	$r27,$r15,-51360(0x33760) # 1bff9980 <_start-0x6680>
1c006224:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd394 <_start-0x2c6c>
1c006228:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d088 <_sidata+0x5b1c>
1c00622c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006230 <__FUNCTION__.1746>:
1c006230:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d6a8 <_sidata+0x1613c>
1c006234:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d298 <_sidata+0x15d2c>
1c006238:	5f30646f 	bne	$r3,$r15,-53148(0x33064) # 1bff929c <_start-0x6d64>
1c00623c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd3ac <_start-0x2c54>
1c006240:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d0a0 <_sidata+0x5b34>
1c006244:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006248 <__FUNCTION__.1750>:
1c006248:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d6c0 <_sidata+0x16154>
1c00624c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d2b0 <_sidata+0x15d44>
1c006250:	5f31646f 	bne	$r3,$r15,-52892(0x33164) # 1bff93b4 <_start-0x6c4c>
1c006254:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd3c4 <_start-0x2c3c>
1c006258:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d0b8 <_sidata+0x5b4c>
1c00625c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006260 <__FUNCTION__.1754>:
1c006260:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d6d8 <_sidata+0x1616c>
1c006264:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d2c8 <_sidata+0x15d5c>
1c006268:	5f32646f 	bne	$r3,$r15,-52636(0x33264) # 1bff94cc <_start-0x6b34>
1c00626c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd3dc <_start-0x2c24>
1c006270:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d0d0 <_sidata+0x5b64>
1c006274:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006278 <__FUNCTION__.1758>:
1c006278:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d6f0 <_sidata+0x16184>
1c00627c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d2e0 <_sidata+0x15d74>
1c006280:	5f33646f 	bne	$r3,$r15,-52380(0x33364) # 1bff95e4 <_start-0x6a1c>
1c006284:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd3f4 <_start-0x2c0c>
1c006288:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d0e8 <_sidata+0x5b7c>
1c00628c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c006290 <__FUNCTION__.1762>:
1c006290:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d708 <_sidata+0x1619c>
1c006294:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d2f8 <_sidata+0x15d8c>
1c006298:	5f34646f 	bne	$r3,$r15,-52124(0x33464) # 1bff96fc <_start-0x6904>
1c00629c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd40c <_start-0x2bf4>
1c0062a0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d100 <_sidata+0x5b94>
1c0062a4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0062a8 <__FUNCTION__.1766>:
1c0062a8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d720 <_sidata+0x161b4>
1c0062ac:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d310 <_sidata+0x15da4>
1c0062b0:	5f35646f 	bne	$r3,$r15,-51868(0x33564) # 1bff9814 <_start-0x67ec>
1c0062b4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd424 <_start-0x2bdc>
1c0062b8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d118 <_sidata+0x5bac>
1c0062bc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0062c0 <__FUNCTION__.1770>:
1c0062c0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d738 <_sidata+0x161cc>
1c0062c4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d328 <_sidata+0x15dbc>
1c0062c8:	5f36646f 	bne	$r3,$r15,-51612(0x33664) # 1bff992c <_start-0x66d4>
1c0062cc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd43c <_start-0x2bc4>
1c0062d0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d130 <_sidata+0x5bc4>
1c0062d4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0062d8 <__FUNCTION__.1774>:
1c0062d8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01d750 <_sidata+0x161e4>
1c0062dc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01d340 <_sidata+0x15dd4>
1c0062e0:	5f37646f 	bne	$r3,$r15,-51356(0x33764) # 1bff9a44 <_start-0x65bc>
1c0062e4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffd454 <_start-0x2bac>
1c0062e8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00d148 <_sidata+0x5bdc>
1c0062ec:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0062f0 <asc2_1608>:
	...
1c006300:	f8000000 	0xf8000000
1c006304:	00000000 	0x00000000
1c006308:	33000000 	0x33000000
1c00630c:	00000000 	0x00000000
1c006310:	020c1000 	slti	$r0,$r0,772(0x304)
1c006314:	00020c10 	0x00020c10
	...
1c006320:	78c04000 	0x78c04000
1c006324:	0078c040 	bstrpick.w	$r0,$r2,0x18,0x10
1c006328:	043f0400 	csrrd	$r0,0xfc1
1c00632c:	00043f04 	alsl.w	$r4,$r24,$r15,0x1
1c006330:	88887000 	0x88887000
1c006334:	003008fc 	0x003008fc
1c006338:	20201800 	ll.w	$r0,$r0,8216(0x2018)
1c00633c:	001e21ff 	mulh.d	$r31,$r15,$r8
1c006340:	80f008f0 	0x80f008f0
1c006344:	00001860 	cto.w	$r0,$r3
1c006348:	030c3100 	lu52i.d	$r0,$r8,780(0x30c)
1c00634c:	001e211e 	mulh.d	$r30,$r8,$r8
1c006350:	8808f000 	0x8808f000
1c006354:	00000070 	0x00000070
1c006358:	2c23211e 	vld	$vr30,$r8,-1848(0x8c8)
1c00635c:	10212719 	addu16i.d	$r25,$r24,2121(0x849)
1c006360:	000e1200 	bytepick.d	$r0,$r16,$r4,0x4
	...
1c006370:	e0000000 	0xe0000000
1c006374:	00020418 	0x00020418
1c006378:	07000000 	0x07000000
1c00637c:	00402018 	0x00402018
1c006380:	18040200 	pcaddi	$r0,8208(0x2010)
1c006384:	000000e0 	0x000000e0
1c006388:	18204000 	pcaddi	$r0,66048(0x10200)
1c00638c:	00000007 	0x00000007
1c006390:	f0804040 	0xf0804040
1c006394:	00404080 	0x00404080
1c006398:	0f010202 	0x0f010202
1c00639c:	00020201 	0x00020201
1c0063a0:	00000000 	0x00000000
1c0063a4:	000000e0 	0x000000e0
1c0063a8:	01010100 	fadd.d	$f0,$f8,$f0
1c0063ac:	0101010f 	fadd.d	$f15,$f8,$f0
	...
1c0063b8:	00709000 	bstrpick.w	$r0,$r0,0x10,0x4
	...
1c0063c8:	01010100 	fadd.d	$f0,$f8,$f0
1c0063cc:	00010101 	0x00010101
	...
1c0063d8:	00303000 	0x00303000
	...
1c0063e4:	000438c0 	alsl.w	$r0,$r6,$r14,0x1
1c0063e8:	07186000 	0x07186000
1c0063ec:	00000000 	0x00000000
1c0063f0:	0810e000 	fmadd.s	$f0,$f0,$f24,$f1
1c0063f4:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c0063f8:	20100f00 	ll.w	$r0,$r24,4108(0x100c)
1c0063fc:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c006400:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c006404:	000000f8 	0x000000f8
1c006408:	20200000 	ll.w	$r0,$r0,8192(0x2000)
1c00640c:	0020203f 	div.w	$r31,$r1,$r8
1c006410:	08087000 	0x08087000
1c006414:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c006418:	24283000 	ldptr.w	$r0,$r0,10288(0x2830)
1c00641c:	00302122 	0x00302122
1c006420:	08083000 	0x08083000
1c006424:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c006428:	21201800 	sc.w	$r0,$r0,8216(0x2018)
1c00642c:	001c2221 	mul.w	$r1,$r17,$r8
1c006430:	40800000 	beqz	$r0,32768(0x8000) # 1c00e430 <_sidata+0x6ec4>
1c006434:	0000f830 	0x0000f830
1c006438:	24050600 	ldptr.w	$r0,$r16,1284(0x504)
1c00643c:	24243f24 	ldptr.w	$r4,$r25,9276(0x243c)
1c006440:	8888f800 	0x8888f800
1c006444:	00080888 	bytepick.w	$r8,$r4,$r2,0x0
1c006448:	20201900 	ll.w	$r0,$r8,8216(0x2018)
1c00644c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c006450:	8810e000 	0x8810e000
1c006454:	00009088 	0x00009088
1c006458:	20110f00 	ll.w	$r0,$r24,4364(0x110c)
1c00645c:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c006460:	08081800 	0x08081800
1c006464:	00186888 	sra.w	$r8,$r4,$r26
1c006468:	3e000000 	0x3e000000
1c00646c:	00000001 	0x00000001
1c006470:	08887000 	0x08887000
1c006474:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c006478:	21221c00 	sc.w	$r0,$r0,8732(0x221c)
1c00647c:	001c2221 	mul.w	$r1,$r17,$r8
1c006480:	0808f000 	0x0808f000
1c006484:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c006488:	22120100 	ll.d	$r0,$r8,4608(0x1200)
1c00648c:	000f1122 	bytepick.d	$r2,$r9,$r4,0x6
1c006490:	c0000000 	0xc0000000
1c006494:	000000c0 	0x000000c0
1c006498:	30000000 	0x30000000
1c00649c:	00000030 	0x00000030
1c0064a0:	80000000 	0x80000000
1c0064a4:	00000000 	0x00000000
1c0064a8:	e0000000 	0xe0000000
1c0064ac:	00000000 	0x00000000
1c0064b0:	40800000 	beqz	$r0,32768(0x8000) # 1c00e4b0 <_sidata+0x6f44>
1c0064b4:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c0064b8:	04020100 	csrxchg	$r0,$r8,0x80
1c0064bc:	00201008 	div.w	$r8,$r0,$r4
1c0064c0:	40404000 	beqz	$r0,16448(0x4040) # 1c00a500 <_sidata+0x2f94>
1c0064c4:	00404040 	0x00404040
1c0064c8:	02020200 	slti	$r0,$r16,128(0x80)
1c0064cc:	00020202 	0x00020202
1c0064d0:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c0064d4:	00008040 	0x00008040
1c0064d8:	08102000 	fmadd.s	$f0,$f0,$f8,$f0
1c0064dc:	00010204 	0x00010204
1c0064e0:	08487000 	0x08487000
1c0064e4:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c0064e8:	30000000 	0x30000000
1c0064ec:	00000037 	0x00000037
1c0064f0:	28c830c0 	ld.d	$r0,$r6,524(0x20c)
1c0064f4:	00e010e8 	bstrpick.d	$r8,$r7,0x20,0x4
1c0064f8:	28271807 	ld.b	$r7,$r0,-1594(0x9c6)
1c0064fc:	0017282f 	sll.w	$r15,$r1,$r10
1c006500:	38c00000 	0x38c00000
1c006504:	000000e0 	0x000000e0
1c006508:	02233c20 	slti	$r0,$r1,-1841(0x8cf)
1c00650c:	20382702 	ll.w	$r2,$r24,14372(0x3824)
1c006510:	8888f808 	0x8888f808
1c006514:	00007088 	0x00007088
1c006518:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c00651c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c006520:	080830c0 	0x080830c0
1c006524:	00380808 	0x00380808
1c006528:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c00652c:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c006530:	0808f808 	0x0808f808
1c006534:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c006538:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c00653c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c006540:	8888f808 	0x8888f808
1c006544:	001008e8 	add.w	$r8,$r7,$r2
1c006548:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c00654c:	00182023 	sra.w	$r3,$r1,$r8
1c006550:	8888f808 	0x8888f808
1c006554:	001008e8 	add.w	$r8,$r7,$r2
1c006558:	00203f20 	div.w	$r0,$r25,$r15
1c00655c:	00000003 	0x00000003
1c006560:	080830c0 	0x080830c0
1c006564:	00003808 	revb.2w	$r8,$r0
1c006568:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c00656c:	00021e22 	0x00021e22
1c006570:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c006574:	08f80800 	0x08f80800
1c006578:	01213f20 	0x01213f20
1c00657c:	203f2101 	ll.w	$r1,$r8,16160(0x3f20)
1c006580:	f8080800 	0xf8080800
1c006584:	00000808 	0x00000808
1c006588:	3f202000 	0x3f202000
1c00658c:	00002020 	clo.d	$r0,$r1
1c006590:	08080000 	0x08080000
1c006594:	000808f8 	bytepick.w	$r24,$r7,$r2,0x0
1c006598:	808080c0 	0x808080c0
1c00659c:	0000007f 	0x0000007f
1c0065a0:	c088f808 	0xc088f808
1c0065a4:	00081828 	bytepick.w	$r8,$r1,$r6,0x0
1c0065a8:	01203f20 	0x01203f20
1c0065ac:	00203826 	div.w	$r6,$r1,$r14
1c0065b0:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c0065b4:	00000000 	0x00000000
1c0065b8:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c0065bc:	00302020 	0x00302020
1c0065c0:	00f8f808 	bstrpick.d	$r8,$r0,0x38,0x3e
1c0065c4:	0008f8f8 	bytepick.w	$r24,$r7,$r30,0x1
1c0065c8:	3e013f20 	0x3e013f20
1c0065cc:	00203f01 	div.w	$r1,$r24,$r15
1c0065d0:	c030f808 	0xc030f808
1c0065d4:	08f80800 	0x08f80800
1c0065d8:	00203f20 	div.w	$r0,$r25,$r15
1c0065dc:	003f1807 	0x003f1807
1c0065e0:	080810e0 	0x080810e0
1c0065e4:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c0065e8:	2020100f 	ll.w	$r15,$r0,8208(0x2010)
1c0065ec:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c0065f0:	0808f808 	0x0808f808
1c0065f4:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c0065f8:	01213f20 	0x01213f20
1c0065fc:	00000101 	0x00000101
1c006600:	080810e0 	0x080810e0
1c006604:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c006608:	2828100f 	ld.b	$r15,$r0,-1532(0xa04)
1c00660c:	004f5030 	0x004f5030
1c006610:	8888f808 	0x8888f808
1c006614:	00708888 	bstrpick.w	$r8,$r4,0x10,0x2
1c006618:	00203f20 	div.w	$r0,$r25,$r15
1c00661c:	20300c03 	ll.w	$r3,$r0,12300(0x300c)
1c006620:	08887000 	0x08887000
1c006624:	00380808 	0x00380808
1c006628:	21203800 	sc.w	$r0,$r0,8248(0x2038)
1c00662c:	001c2221 	mul.w	$r1,$r17,$r8
1c006630:	f8080818 	0xf8080818
1c006634:	00180808 	sra.w	$r8,$r0,$r2
1c006638:	3f200000 	0x3f200000
1c00663c:	00000020 	0x00000020
1c006640:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c006644:	08f80800 	0x08f80800
1c006648:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00664c:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c006650:	00887808 	bstrins.d	$r8,$r0,0x8,0x1e
1c006654:	0838c800 	0x0838c800
1c006658:	38070000 	0x38070000
1c00665c:	0000010e 	0x0000010e
1c006660:	f800f808 	0xf800f808
1c006664:	0008f800 	bytepick.w	$r0,$r0,$r30,0x1
1c006668:	013e0300 	0x013e0300
1c00666c:	0000033e 	0x0000033e
1c006670:	80681808 	0x80681808
1c006674:	08186880 	fmadd.s	$f0,$f4,$f26,$f16
1c006678:	032c3020 	lu52i.d	$r0,$r1,-1268(0xb0c)
1c00667c:	20302c03 	ll.w	$r3,$r0,12332(0x302c)
1c006680:	00c83808 	bstrpick.d	$r8,$r0,0x8,0xe
1c006684:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c006688:	3f200000 	0x3f200000
1c00668c:	00000020 	0x00000020
1c006690:	08080810 	0x08080810
1c006694:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c006698:	21263820 	sc.w	$r0,$r1,9784(0x2638)
1c00669c:	00182020 	sra.w	$r0,$r1,$r8
1c0066a0:	fe000000 	0xfe000000
1c0066a4:	00020202 	0x00020202
1c0066a8:	7f000000 	0x7f000000
1c0066ac:	00404040 	0x00404040
1c0066b0:	c0380400 	0xc0380400
1c0066b4:	00000000 	0x00000000
1c0066b8:	01000000 	0x01000000
1c0066bc:	00c03806 	bstrpick.d	$r6,$r0,0x0,0xe
1c0066c0:	02020200 	slti	$r0,$r16,128(0x80)
1c0066c4:	000000fe 	0x000000fe
1c0066c8:	40404000 	beqz	$r0,16448(0x4040) # 1c00a708 <_sidata+0x319c>
1c0066cc:	0000007f 	0x0000007f
1c0066d0:	02040000 	slti	$r0,$r0,256(0x100)
1c0066d4:	00000402 	0x00000402
	...
1c0066e8:	80808080 	0x80808080
1c0066ec:	80808080 	0x80808080
1c0066f0:	04020200 	csrxchg	$r0,$r16,0x80
	...
1c006700:	80800000 	0x80800000
1c006704:	00000080 	0x00000080
1c006708:	24241900 	ldptr.w	$r0,$r8,9240(0x2418)
1c00670c:	00203f12 	div.w	$r18,$r24,$r15
1c006710:	8000f010 	0x8000f010
1c006714:	00000080 	0x00000080
1c006718:	20113f00 	ll.w	$r0,$r24,4412(0x113c)
1c00671c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c006720:	80000000 	0x80000000
1c006724:	00008080 	0x00008080
1c006728:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00672c:	00112020 	sub.w	$r0,$r1,$r8
1c006730:	80800000 	0x80800000
1c006734:	00f09080 	bstrpick.d	$r0,$r4,0x30,0x24
1c006738:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00673c:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c006740:	80800000 	0x80800000
1c006744:	00008080 	0x00008080
1c006748:	24241f00 	ldptr.w	$r0,$r24,9244(0x241c)
1c00674c:	00172424 	sll.w	$r4,$r1,$r9
1c006750:	e0808000 	0xe0808000
1c006754:	00209090 	mod.w	$r16,$r4,$r4
1c006758:	3f202000 	0x3f202000
1c00675c:	00002020 	clo.d	$r0,$r1
1c006760:	80800000 	0x80800000
1c006764:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006768:	94946b00 	0x94946b00
1c00676c:	00609394 	bstrpick.w	$r20,$r28,0x0,0x4
1c006770:	8000f010 	0x8000f010
1c006774:	00008080 	0x00008080
1c006778:	00213f20 	div.wu	$r0,$r25,$r15
1c00677c:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c006780:	98988000 	0x98988000
1c006784:	00000000 	0x00000000
1c006788:	3f202000 	0x3f202000
1c00678c:	00002020 	clo.d	$r0,$r1
1c006790:	80000000 	0x80000000
1c006794:	00009898 	0x00009898
1c006798:	8080c000 	0x8080c000
1c00679c:	00007f80 	0x00007f80
1c0067a0:	0000f010 	0x0000f010
1c0067a4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0067a8:	06243f20 	cacop	0x0,$r25,-1777(0x90f)
1c0067ac:	00203029 	div.w	$r9,$r1,$r12
1c0067b0:	f8101000 	0xf8101000
1c0067b4:	00000000 	0x00000000
1c0067b8:	3f202000 	0x3f202000
1c0067bc:	00002020 	clo.d	$r0,$r1
1c0067c0:	80808080 	0x80808080
1c0067c4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0067c8:	00203f20 	div.w	$r0,$r25,$r15
1c0067cc:	3f00203f 	0x3f00203f
1c0067d0:	80008080 	0x80008080
1c0067d4:	00008080 	0x00008080
1c0067d8:	00213f20 	div.wu	$r0,$r25,$r15
1c0067dc:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c0067e0:	80800000 	0x80800000
1c0067e4:	00008080 	0x00008080
1c0067e8:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c0067ec:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c0067f0:	80008080 	0x80008080
1c0067f4:	00000080 	0x00000080
1c0067f8:	2091ff80 	ll.w	$r0,$r28,-28164(0x91fc)
1c0067fc:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c006800:	80000000 	0x80000000
1c006804:	00800080 	bstrins.d	$r0,$r4,0x0,0x0
1c006808:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00680c:	80ff9120 	0x80ff9120
1c006810:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006814:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006818:	213f2020 	sc.w	$r0,$r1,16160(0x3f20)
1c00681c:	00010020 	asrtle.d	$r1,$r0
1c006820:	80800000 	0x80800000
1c006824:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006828:	24243300 	ldptr.w	$r0,$r24,9264(0x2430)
1c00682c:	00192424 	srl.d	$r4,$r1,$r9
1c006830:	e0808000 	0xe0808000
1c006834:	00008080 	0x00008080
1c006838:	1f000000 	pcaddu18i	$r0,-524288(0x80000)
1c00683c:	00102020 	add.w	$r0,$r1,$r8
1c006840:	00008080 	0x00008080
1c006844:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c006848:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00684c:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c006850:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006854:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006858:	300c0300 	0x300c0300
1c00685c:	0000030c 	0x0000030c
1c006860:	80008080 	0x80008080
1c006864:	80800080 	0x80800080
1c006868:	0c300e01 	0x0c300e01
1c00686c:	01063807 	0x01063807
1c006870:	80808000 	0x80808000
1c006874:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c006878:	0e312000 	0x0e312000
1c00687c:	0020312e 	div.w	$r14,$r9,$r12
1c006880:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006884:	80808000 	0x80808000
1c006888:	78868100 	0x78868100
1c00688c:	00010618 	0x00010618
1c006890:	80808000 	0x80808000
1c006894:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c006898:	2c302100 	vld	$vr0,$r8,-1016(0xc08)
1c00689c:	00302122 	0x00302122
1c0068a0:	00000000 	0x00000000
1c0068a4:	0202fc00 	slti	$r0,$r0,191(0xbf)
1c0068a8:	00000000 	0x00000000
1c0068ac:	40403e01 	beqz	$r16,278588(0x4403c) # 1c04a8e8 <_sidata+0x4337c>
1c0068b0:	00000000 	0x00000000
1c0068b4:	000000ff 	0x000000ff
1c0068b8:	00000000 	0x00000000
1c0068bc:	000000ff 	0x000000ff
1c0068c0:	00fc0202 	bstrpick.d	$r2,$r16,0x3c,0x0
1c0068c4:	00000000 	0x00000000
1c0068c8:	013e4040 	0x013e4040
1c0068cc:	00000000 	0x00000000
1c0068d0:	02010200 	slti	$r0,$r16,64(0x40)
1c0068d4:	00020402 	0x00020402
	...

1c0068e0 <tfont16>:
1c0068e0:	109eaee5 	addu16i.d	$r5,$r23,10155(0x27ab)
1c0068e4:	1484040c 	lu12i.w	$r12,270368(0x42020)
1c0068e8:	f4060564 	0xf4060564
1c0068ec:	04040404 	csrrd	$r4,0x101
1c0068f0:	04000c14 	csrrd	$r20,0x3
1c0068f4:	47448484 	bnez	$r4,1262724(0x134484) # 1c13ad78 <_sidata+0x13380c>
1c0068f8:	070c1424 	0x070c1424
1c0068fc:	4424140c 	bnez	$r0,3154964(0x302414) # 1c308d10 <_sidata+0x3017a4>
1c006900:	e9000484 	0xe9000484
1c006904:	fa028caa 	0xfa028caa
1c006908:	80fe8282 	0x80fe8282
1c00690c:	4c502040 	jirl	$r0,$r2,20512(0x5020)
1c006910:	20504c43 	ll.w	$r3,$r2,20556(0x504c)
1c006914:	18080040 	pcaddi	$r0,16386(0x4002)
1c006918:	3f448448 	0x3f448448
1c00691c:	41584440 	beqz	$r2,88132(0x15844) # 1c01c160 <_sidata+0x14bf4>
1c006920:	4758604e 	bnez	$r2,3889248(0x3b5860) # 1c3bc180 <_sidata+0x3b4c14>
1c006924:	81e70040 	0x81e70040
1c006928:	c00000ab 	0xc00000ab
1c00692c:	00000038 	0x00000038
1c006930:	400000ff 	beqz	$r7,-262144(0x7c0000) # 1bfc6930 <_start-0x396d0>
1c006934:	00001820 	cto.w	$r0,$r1
1c006938:	40818000 	beqz	$r0,33152(0x8180) # 1c00eab8 <_sidata+0x754c>
1c00693c:	030c1020 	lu52i.d	$r0,$r1,772(0x304)
1c006940:	100c0300 	addu16i.d	$r0,$r24,768(0x300)
1c006944:	80804020 	0x80804020
1c006948:	b084e700 	0xb084e700
1c00694c:	ff007080 	0xff007080
1c006950:	90200810 	0x90200810
1c006954:	04448788 	csrxchg	$r8,$r28,0x1121
1c006958:	00808c94 	bstrins.d	$r20,$r4,0x0,0x23
1c00695c:	07186080 	0x07186080
1c006960:	ff003008 	0xff003008
1c006964:	40404444 	beqz	$r2,1065028(0x104044) # 1c10a9a8 <_sidata+0x10343c>
1c006968:	00ff4444 	bstrpick.d	$r4,$r2,0x3f,0x11
1c00696c:	00a097e6 	bstrins.d	$r6,$r31,0x20,0x25
1c006970:	42424240 	beqz	$r18,148032(0x24240) # 1c02abb0 <_sidata+0x23644>
1c006974:	c2427ec2 	0xc2427ec2
1c006978:	40424242 	beqz	$r18,541248(0x84240) # 1c08abb8 <_sidata+0x8364c>
1c00697c:	80000040 	0x80000040
1c006980:	0c102040 	fcmp.caf.s	$fcc0,$f2,$f8
1c006984:	3f000003 	0x3f000003
1c006988:	40404040 	beqz	$r2,16448(0x4040) # 1c00a9c8 <_sidata+0x345c>
1c00698c:	e7000070 	0xe7000070
1c006990:	0800b68a 	0x0800b68a
1c006994:	20ff0030 	ll.w	$r16,$r1,-256(0xff00)
1c006998:	ff202020 	0xff202020
1c00699c:	2c222020 	vld	$vr0,$r1,-1912(0x888)
1c0069a0:	04040020 	csrwr	$r0,0x100
1c0069a4:	80ff0102 	0x80ff0102
1c0069a8:	010e3040 	0x010e3040
1c0069ac:	40201806 	beqz	$r0,1581080(0x182018) # 1c1889c4 <_sidata+0x181458>
1c0069b0:	80e60080 	0x80e60080
1c0069b4:	84040081 	0x84040081
1c0069b8:	54244484 	bl	34612292(0x2102444) # 1e108dfc <_sidata+0x2101890>
1c0069bc:	4424148f 	bnez	$r4,3941396(0x3c2414) # 1c3c8dd0 <_sidata+0x3c1864>
1c0069c0:	00048484 	alsl.w	$r4,$r4,$r1,0x2
1c0069c4:	00394100 	0x00394100
1c0069c8:	40403c00 	beqz	$r0,16444(0x403c) # 1c00aa04 <_sidata+0x3498>
1c0069cc:	40404c42 	beqz	$r2,540748(0x8404c) # 1c08aa18 <_sidata+0x834ac>
1c0069d0:	31090470 	0x31090470
1c0069d4:	899ce600 	0x899ce600
1c0069d8:	84040404 	0x84040404
1c0069dc:	24273ce4 	ldptr.w	$r4,$r7,10044(0x273c)
1c0069e0:	e4242424 	0xe4242424
1c0069e4:	00040404 	alsl.w	$r4,$r0,$r1,0x1
1c0069e8:	00010204 	0x00010204
1c0069ec:	090909ff 	0x090909ff
1c0069f0:	7f894909 	0x7f894909
1c0069f4:	00000000 	0x00000000
1c0069f8:	1080a3e6 	addu16i.d	$r6,$r31,8232(0x2028)
1c0069fc:	90ffd010 	0x90ffd010
1c006a00:	4c502050 	jirl	$r16,$r2,20512(0x5020)
1c006a04:	20504c43 	ll.w	$r3,$r2,20556(0x504c)
1c006a08:	04004040 	csrxchg	$r0,$r2,0x10
1c006a0c:	00ff0003 	bstrpick.d	$r3,$r0,0x3f,0x0
1c006a10:	41584441 	beqz	$r2,350276(0x55844) # 1c05c254 <_sidata+0x54ce8>
1c006a14:	4758604e 	bnez	$r2,3889248(0x3b5860) # 1c3bc274 <_sidata+0x3b4d08>
1c006a18:	e6004040 	0xe6004040
1c006a1c:	60108bb5 	blt	$r29,$r21,4232(0x1088) # 1c007aa4 <_sidata+0x538>
1c006a20:	fe008c02 	0xfe008c02
1c006a24:	fe02f202 	0xfe02f202
1c006a28:	ff00f800 	0xff00f800
1c006a2c:	04040000 	csrrd	$r0,0x100
1c006a30:	4780017e 	bnez	$r11,-294912(0x7b8000) # 1bfbea30 <_start-0x415d0>
1c006a34:	27100f30 	stptr.d	$r16,$r25,4108(0x100c)
1c006a38:	7f804700 	0x7f804700
1c006a3c:	00000000 	0x00000000

1c006a40 <tfont32>:
1c006a40:	00be99e7 	bstrins.d	$r7,$r15,0x3e,0x26
1c006a44:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c006a48:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006a4c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006a50:	70f0f010 	vsrlr.h	$vr16,$vr0,$vr28
1c006a54:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006a58:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006a5c:	10181010 	addu16i.d	$r16,$r0,1540(0x604)
	...
1c006a68:	f8fc0000 	0xf8fc0000
1c006a6c:	08080808 	0x08080808
1c006a70:	08080b0c 	0x08080b0c
1c006a74:	08080808 	0x08080808
1c006a78:	f8fc0808 	0xf8fc0808
	...
1c006a88:	ffff0000 	0xffff0000
1c006a8c:	08080808 	0x08080808
1c006a90:	08080808 	0x08080808
1c006a94:	08080808 	0x08080808
1c006a98:	ffff0808 	0xffff0808
	...
1c006aa8:	3f7f0000 	0x3f7f0000
1c006aac:	08080808 	0x08080808
1c006ab0:	08080808 	0x08080808
1c006ab4:	08080808 	0x08080808
1c006ab8:	3f7f0808 	0x3f7f0808
1c006abc:	00000000 	0x00000000
1c006ac0:	e7000000 	0xe7000000
1c006ac4:	000091a7 	0x000091a7
1c006ac8:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c006acc:	e0e02020 	0xe0e02020
1c006ad0:	18181030 	pcaddi	$r16,49281(0xc081)
1c006ad4:	80000000 	0x80000000
1c006ad8:	00000080 	0x00000080
1c006adc:	f8fc0000 	0xf8fc0000
1c006ae0:	00000008 	0x00000008
1c006ae4:	00000000 	0x00000000
1c006ae8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006aec:	ffff9010 	0xffff9010
1c006af0:	18101010 	pcaddi	$r16,32896(0x8080)
1c006af4:	c0000010 	0xc0000010
1c006af8:	00060781 	alsl.wu	$r1,$r28,$r1,0x1
1c006afc:	ffff0000 	0xffff0000
	...
1c006b08:	18204080 	pcaddi	$r0,66052(0x10204)
1c006b0c:	ffff030e 	0xffff030e
1c006b10:	5e060301 	bne	$r24,$r1,-129536(0x20600) # 1bfe7110 <_start-0x18ef0>
1c006b14:	20202040 	ll.w	$r0,$r2,8224(0x2020)
1c006b18:	10102321 	addu16i.d	$r1,$r25,1032(0x408)
1c006b1c:	ffff1010 	0xffff1010
1c006b20:	0c0c0808 	0x0c0c0808
1c006b24:	01000000 	0x01000000
1c006b28:	00000000 	0x00000000
1c006b2c:	3f7f0000 	0x3f7f0000
	...
1c006b3c:	3f7f0000 	0x3f7f0000
1c006b40:	00000000 	0x00000000
1c006b44:	8de80000 	0x8de80000
1c006b48:	000000a3 	0x000000a3
1c006b4c:	80808080 	0x80808080
1c006b50:	80808080 	0x80808080
1c006b54:	8088f8fc 	0x8088f8fc
1c006b58:	80808080 	0x80808080
1c006b5c:	8088f8fc 	0x8088f8fc
1c006b60:	e0c08080 	0xe0c08080
1c006b64:	000080c0 	0x000080c0
1c006b68:	00000000 	0x00000000
1c006b6c:	10f8c080 	addu16i.d	$r0,$r4,15920(0x3e30)
1c006b70:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c006b74:	10101717 	addu16i.d	$r23,$r24,1029(0x405)
1c006b78:	1050f0f0 	addu16i.d	$r16,$r7,5180(0x143c)
1c006b7c:	10101317 	addu16i.d	$r23,$r24,1028(0x404)
1c006b80:	f0d01010 	0xf0d01010
1c006b84:	00001038 	clo.w	$r24,$r1
1c006b88:	00000000 	0x00000000
1c006b8c:	02020200 	slti	$r0,$r16,128(0x80)
1c006b90:	c2820202 	0xc2820202
1c006b94:	061e3a62 	cacop	0x2,$r19,1934(0x78e)
1c006b98:	0e02ffff 	0x0e02ffff
1c006b9c:	82c26212 	0x82c26212
1c006ba0:	03020282 	lu52i.d	$r2,$r20,128(0x80)
1c006ba4:	00000203 	0x00000203
1c006ba8:	10000000 	addu16i.d	$r0,$r0,0
1c006bac:	06040808 	cacop	0x8,$r0,258(0x102)
1c006bb0:	00010102 	0x00010102
1c006bb4:	00000000 	0x00000000
1c006bb8:	00003f7f 	revb.d	$r31,$r27
1c006bbc:	01000000 	0x01000000
1c006bc0:	0e060303 	0x0e060303
1c006bc4:	0004040e 	alsl.w	$r14,$r0,$r1,0x1
1c006bc8:	9b88e500 	0x9b88e500
1c006bcc:	00000000 	0x00000000
1c006bd0:	c0000000 	0xc0000000
1c006bd4:	28183cf0 	ld.b	$r16,$r7,1551(0x60f)
1c006bd8:	80c04060 	0x80c04060
	...
1c006be4:	f8000000 	0xf8000000
1c006be8:	000000f8 	0x000000f8
1c006bec:	40800000 	beqz	$r0,32768(0x8000) # 1c00ebec <_sidata+0x7680>
1c006bf0:	23e6f830 	sc.d	$r16,$r1,-6408(0xe6f8)
1c006bf4:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c006bf8:	23f0e020 	sc.d	$r0,$r1,-3872(0xf0e0)
1c006bfc:	00000207 	0x00000207
1c006c00:	0002ff00 	0x0002ff00
1c006c04:	ff000000 	0xff000000
1c006c08:	000000ff 	0x000000ff
1c006c0c:	00000100 	0x00000100
1c006c10:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c006c14:	60200000 	blt	$r0,$r0,8192(0x2000) # 1c008c14 <_sidata+0x16a8>
1c006c18:	001f3f60 	mulw.d.w	$r0,$r27,$r15
1c006c1c:	00008000 	0x00008000
1c006c20:	00007f00 	0x00007f00
1c006c24:	ff000000 	0xff000000
1c006c28:	000000ff 	0x000000ff
1c006c2c:	00000000 	0x00000000
1c006c30:	303f0700 	0x303f0700
1c006c34:	30303030 	0x30303030
1c006c38:	30303030 	0x30303030
1c006c3c:	00103f38 	add.w	$r24,$r25,$r15
1c006c40:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c006c44:	3f703030 	0x3f703030
1c006c48:	0000001f 	0x0000001f
1c006c4c:	0088bcef 	bstrins.d	$r15,$r7,0x8,0x2f
	...
1c006c64:	40800000 	beqz	$r0,32768(0x8000) # 1c00ec64 <_sidata+0x76f8>
1c006c68:	00102040 	add.w	$r0,$r2,$r8
	...
1c006c80:	1cf00000 	pcaddu12i	$r0,491520(0x78000)
1c006c84:	00000306 	0x00000306
	...
1c006ca0:	701f0000 	vaddwev.d.w	$vr0,$vr0,$vr0
1c006ca4:	000000c0 	0x000000c0
	...
1c006cc4:	04020100 	csrxchg	$r0,$r8,0x80
1c006cc8:	0010080c 	add.w	$r12,$r0,$r2
1c006ccc:	e5000000 	0xe5000000
1c006cd0:	0000978c 	0x0000978c
	...
1c006cdc:	08f8fc00 	0x08f8fc00
1c006ce0:	00000000 	0x00000000
1c006ce4:	0008f8fc 	bytepick.w	$r28,$r7,$r30,0x1
	...
1c006cf4:	08080808 	0x08080808
1c006cf8:	08080808 	0x08080808
1c006cfc:	00ffff08 	bstrpick.d	$r8,$r24,0x3f,0x3f
1c006d00:	00000000 	0x00000000
1c006d04:	4040ffff 	beqz	$r31,-245508(0x7c40fc) # 1bfcae00 <_start-0x35200>
1c006d08:	18103020 	pcaddi	$r0,33153(0x8181)
1c006d0c:	00040e0c 	alsl.w	$r12,$r16,$r3,0x1
	...
1c006d18:	80000000 	0x80000000
1c006d1c:	00ffff80 	bstrpick.d	$r0,$r28,0x3f,0x3f
1c006d20:	00000000 	0x00000000
1c006d24:	0000ffff 	0x0000ffff
1c006d28:	00000000 	0x00000000
1c006d2c:	00c00000 	bstrpick.d	$r0,$r0,0x0,0x0
1c006d30:	00000000 	0x00000000
1c006d34:	03060606 	lu52i.d	$r6,$r16,385(0x181)
1c006d38:	00010103 	0x00010103
1c006d3c:	003f7f00 	0x003f7f00
1c006d40:	00000000 	0x00000000
1c006d44:	30303f1f 	0x30303f1f
1c006d48:	30303030 	0x30303030
1c006d4c:	183f3830 	pcaddi	$r16,129473(0x1f9c1)
1c006d50:	bae40000 	0xbae40000
1c006d54:	800000ac 	0x800000ac
1c006d58:	80808080 	0x80808080
1c006d5c:	80808080 	0x80808080
1c006d60:	8c808080 	0x8c808080
1c006d64:	80b0f898 	0x80b0f898
1c006d68:	80808080 	0x80808080
1c006d6c:	c0808080 	0xc0808080
1c006d70:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
	...
1c006d7c:	08f8f800 	0x08f8f800
1c006d80:	08080808 	0x08080808
1c006d84:	08080808 	0x08080808
1c006d88:	f8080808 	0xf8080808
1c006d8c:	000008fc 	0x000008fc
	...
1c006d9c:	e4cf0f00 	0xe4cf0f00
1c006da0:	04040444 	csrxchg	$r4,$r2,0x101
1c006da4:	0404fcfc 	csrxchg	$r28,$r7,0x13f
1c006da8:	cf442404 	0xcf442404
1c006dac:	0000008f 	0x0000008f
1c006db0:	00000000 	0x00000000
1c006db4:	20000000 	ll.w	$r0,$r0,0
1c006db8:	04081010 	csrrd	$r16,0x204
1c006dbc:	00010306 	0x00010306
1c006dc0:	70301010 	vsubwev.h.bu	$vr16,$vr0,$vr4
1c006dc4:	00003f3f 	revb.d	$r31,$r25
1c006dc8:	00000000 	0x00000000
1c006dcc:	1e0e0301 	pcaddu18i	$r1,28696(0x7018)
1c006dd0:	00000018 	0x00000018
1c006dd4:	89bcef00 	0x89bcef00
1c006dd8:	00000000 	0x00000000
1c006ddc:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c006de0:	0080c060 	bstrins.d	$r0,$r3,0x0,0x30
	...
1c006e00:	06010000 	cacop	0x0,$r0,64(0x40)
1c006e04:	0000f03c 	0x0000f03c
	...
1c006e20:	c0800000 	0xc0800000
1c006e24:	00000f78 	0x00000f78
	...
1c006e3c:	0c081000 	0x0c081000
1c006e40:	00010306 	0x00010306
	...
1c006e58:	0091a7e7 	bstrins.d	$r7,$r31,0x11,0x29
1c006e5c:	40404000 	beqz	$r0,16448(0x4040) # 1c00ae9c <_sidata+0x3930>
1c006e60:	e0202020 	0xe0202020
1c006e64:	181030e0 	pcaddi	$r0,33159(0x8187)
1c006e68:	00000018 	0x00000018
1c006e6c:	00008080 	0x00008080
1c006e70:	fc000000 	0xfc000000
1c006e74:	000008f8 	0x000008f8
1c006e78:	00000000 	0x00000000
1c006e7c:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c006e80:	ff901010 	0xff901010
1c006e84:	101010ff 	addu16i.d	$r31,$r7,1028(0x404)
1c006e88:	00001018 	clo.w	$r24,$r0
1c006e8c:	060781c0 	cacop	0x0,$r14,480(0x1e0)
1c006e90:	ff000000 	0xff000000
1c006e94:	000000ff 	0x000000ff
1c006e98:	00000000 	0x00000000
1c006e9c:	20408000 	ll.w	$r0,$r0,16512(0x4080)
1c006ea0:	ff030e18 	0xff030e18
1c006ea4:	060301ff 	cacop	0x1f,$r15,192(0xc0)
1c006ea8:	2020405e 	ll.w	$r30,$r2,8256(0x2040)
1c006eac:	10232120 	addu16i.d	$r0,$r9,2248(0x8c8)
1c006eb0:	ff101010 	0xff101010
1c006eb4:	0c0808ff 	0x0c0808ff
1c006eb8:	0000000c 	0x0000000c
1c006ebc:	00000001 	0x00000001
1c006ec0:	7f000000 	0x7f000000
1c006ec4:	0000003f 	0x0000003f
	...
1c006ed0:	7f000000 	0x7f000000
1c006ed4:	0000003f 	0x0000003f
1c006ed8:	e6000000 	0xe6000000
1c006edc:	0000808a 	0x0000808a
1c006ee0:	00000000 	0x00000000
1c006ee4:	08f8fc00 	0x08f8fc00
	...
1c006ef0:	f8fc0000 	0xf8fc0000
1c006ef4:	00000008 	0x00000008
	...
1c006f00:	02020202 	slti	$r2,$r16,128(0x80)
1c006f04:	02ffff02 	addi.d	$r2,$r24,-1(0xfff)
1c006f08:	42438382 	beqz	$r28,672640(0xa4380) # 1c0ab288 <_sidata+0xa3d1c>
1c006f0c:	82828282 	0x82828282
1c006f10:	ffff8282 	0xffff8282
1c006f14:	82828282 	0x82828282
1c006f18:	020383c2 	slti	$r2,$r30,224(0xe0)
1c006f1c:	00000000 	0x00000000
1c006f20:	06060c0c 	cacop	0xc,$r0,387(0x183)
1c006f24:	01ffff02 	0x01ffff02
1c006f28:	00000000 	0x00000000
1c006f2c:	1c030000 	pcaddu12i	$r0,6144(0x1800)
1c006f30:	8000c070 	0x8000c070
1c006f34:	0f3c70c0 	0x0f3c70c0
1c006f38:	00000003 	0x00000003
1c006f3c:	00000000 	0x00000000
1c006f40:	30101000 	vldrepl.d	$vr0,$r0,32(0x20)
1c006f44:	003f3f70 	0x003f3f70
1c006f48:	20204040 	ll.w	$r0,$r2,8256(0x2040)
1c006f4c:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c006f50:	0703060c 	0x0703060c
1c006f54:	38180c0f 	stx.w	$r15,$r0,$r3
1c006f58:	20303030 	ll.w	$r16,$r1,12336(0x3030)
1c006f5c:	8fe50000 	0x8fe50000
1c006f60:	00000091 	0x00000091
1c006f64:	f0800000 	0xf0800000
1c006f68:	00000070 	0x00000070
1c006f6c:	18fcc000 	pcaddi	$r0,517632(0x7e600)
1c006f70:	00000000 	0x00000000
1c006f74:	70100800 	0x70100800
1c006f78:	0000c0e0 	0x0000c0e0
	...
1c006f84:	05070e04 	0x05070e04
1c006f88:	84040404 	0x84040404
1c006f8c:	8487fff4 	0x8487fff4
1c006f90:	84848484 	0x84848484
1c006f94:	84848484 	0x84848484
1c006f98:	0484c584 	csrxchg	$r4,$r12,0x2131
1c006f9c:	00040606 	alsl.w	$r6,$r16,$r1,0x1
	...
1c006fa8:	0f3ce080 	0x0f3ce080
1c006fac:	06010003 	cacop	0x3,$r0,64(0x40)
1c006fb0:	80e03018 	0x80e03018
1c006fb4:	1e3860c0 	pcaddu18i	$r0,115462(0x1c306)
1c006fb8:	00000307 	0x00000307
1c006fbc:	00000000 	0x00000000
1c006fc0:	20000000 	ll.w	$r0,$r0,0
1c006fc4:	03040810 	lu52i.d	$r16,$r0,258(0x102)
1c006fc8:	20204041 	ll.w	$r1,$r2,8256(0x2040)
1c006fcc:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c006fd0:	0303060c 	lu52i.d	$r12,$r16,193(0xc1)
1c006fd4:	0c060703 	0x0c060703
1c006fd8:	3038181c 	0x3038181c
1c006fdc:	00103030 	add.w	$r16,$r1,$r12
1c006fe0:	95b1e500 	0x95b1e500
1c006fe4:	00000000 	0x00000000
1c006fe8:	08f80400 	0x08f80400
1c006fec:	08080808 	0x08080808
1c006ff0:	08080808 	0x08080808
1c006ff4:	08080808 	0x08080808
1c006ff8:	08080808 	0x08080808
1c006ffc:	08f8fc08 	0x08f8fc08
	...
1c007008:	21ff0000 	sc.w	$r0,$r0,-256(0xff00)
1c00700c:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c007010:	21fdff21 	sc.w	$r1,$r25,-516(0xfdfc)
1c007014:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c007018:	2121fdff 	sc.w	$r31,$r15,8700(0x21fc)
1c00701c:	00233321 	div.du	$r1,$r25,$r12
	...
1c007028:	043fff00 	csrxchg	$r0,$r24,0xfff
1c00702c:	fc040404 	0xfc040404
1c007030:	040707fc 	csrxchg	$r28,$r31,0x1c1
1c007034:	04c4740c 	csrrd	$r12,0x311d
1c007038:	64448707 	bge	$r24,$r7,17540(0x4484) # 1c00b4bc <_sidata+0x3f50>
1c00703c:	06062434 	cacop	0x14,$r1,393(0x189)
1c007040:	00000004 	0x00000004
1c007044:	18204000 	pcaddi	$r0,66048(0x10200)
1c007048:	00000107 	0x00000107
1c00704c:	3f000000 	0x3f000000
1c007050:	0818103f 	fmadd.s	$f31,$f1,$f4,$f16
1c007054:	03000004 	lu52i.d	$r4,$r0,0
1c007058:	180c0607 	pcaddi	$r7,24624(0x6030)
1c00705c:	30383818 	0x30383818
1c007060:	00001010 	clo.w	$r16,$r0
1c007064:	00899ce6 	bstrins.d	$r6,$r7,0x9,0x27
1c007068:	80808000 	0x80808000
1c00706c:	80808080 	0x80808080
1c007070:	80808080 	0x80808080
1c007074:	88b8fce0 	0x88b8fce0
1c007078:	80808080 	0x80808080
1c00707c:	80808080 	0x80808080
1c007080:	c0e0c080 	0xc0e0c080
1c007084:	00000080 	0x00000080
1c007088:	00000000 	0x00000000
1c00708c:	c0800000 	0xc0800000
1c007090:	171cf8e0 	lu32i.d	$r0,-464953(0x8e7c7)
1c007094:	10101013 	addu16i.d	$r19,$r0,1028(0x404)
1c007098:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c00709c:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
	...
1c0070a8:	04081000 	csrrd	$r0,0x204
1c0070ac:	00010306 	0x00010306
1c0070b0:	4242ffff 	beqz	$r31,-113924(0x7e42fc) # 1bfeb3ac <_start-0x14c54>
1c0070b4:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ab2f4 <_sidata+0xa3d88>
1c0070b8:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ab2f8 <_sidata+0xa3d8c>
1c0070bc:	00ff4242 	bstrpick.d	$r2,$r18,0x3f,0x10
	...
1c0070d0:	00003f7f 	revb.d	$r31,$r27
1c0070d4:	00000000 	0x00000000
1c0070d8:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c0070dc:	003f7030 	0x003f7030
1c0070e0:	00000000 	0x00000000
1c0070e4:	e9000000 	0xe9000000
1c0070e8:	00009099 	0x00009099
1c0070ec:	10f00800 	addu16i.d	$r0,$r0,15362(0x3c02)
1c0070f0:	f0101010 	0xf0101010
1c0070f4:	00001078 	clo.w	$r24,$r3
1c0070f8:	1010f0f8 	addu16i.d	$r24,$r7,1084(0x43c)
1c0070fc:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007100:	f8101010 	0xf8101010
1c007104:	00000010 	0x00000010
1c007108:	00000000 	0x00000000
1c00710c:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c007110:	c33e0000 	0xc33e0000
1c007114:	00000000 	0x00000000
1c007118:	8484ffff 	0x8484ffff
1c00711c:	84848484 	0x84848484
1c007120:	ff848484 	0xff848484
	...
1c00712c:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c007130:	c0c04000 	0xc0c04000
1c007134:	00007eff 	0x00007eff
1c007138:	0000ffff 	0x0000ffff
1c00713c:	c0701e01 	0xc0701e01
1c007140:	0d1030a0 	vbitsel.v	$vr0,$vr5,$vr12,$vr0
1c007144:	0000040e 	0x0000040e
1c007148:	00000000 	0x00000000
1c00714c:	007f0000 	bstrins.w	$r0,$r0,0x1f,0x0
1c007150:	00010000 	asrtle.d	$r0,$r0
1c007154:	00000000 	0x00000000
1c007158:	08183f1f 	fmadd.s	$f31,$f24,$f15,$f16
1c00715c:	01020204 	0x01020204
1c007160:	1c0e0703 	pcaddu12i	$r3,28728(0x7038)
1c007164:	00183818 	sra.w	$r24,$r0,$r14
1c007168:	85e50000 	0x85e50000
1c00716c:	000000ac 	0x000000ac
1c007170:	00000000 	0x00000000
1c007174:	80000000 	0x80000000
1c007178:	001078e0 	add.w	$r0,$r7,$r30
1c00717c:	1c000000 	pcaddu12i	$r0,0
1c007180:	000080e0 	0x000080e0
	...
1c007190:	c0800000 	0xc0800000
1c007194:	070e3860 	0x070e3860
1c007198:	00000001 	0x00000001
1c00719c:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
1c0071a0:	1c0e0300 	pcaddu12i	$r0,28696(0x7018)
1c0071a4:	c0c0e070 	0xc0c0e070
1c0071a8:	00000080 	0x00000080
1c0071ac:	04000000 	csrrd	$r0,0x0
1c0071b0:	00010302 	0x00010302
1c0071b4:	c0000000 	0xc0000000
1c0071b8:	071c3860 	0x071c3860
1c0071bc:	00000103 	0x00000103
1c0071c0:	0080c020 	bstrins.d	$r0,$r1,0x0,0x30
1c0071c4:	03010000 	lu52i.d	$r0,$r0,64(0x40)
1c0071c8:	00010103 	0x00010103
1c0071cc:	00000000 	0x00000000
1c0071d0:	38080000 	ldx.w	$r0,$r0,$r0
1c0071d4:	191b1e3c 	pcaddi	$r28,-468751(0x8d8f1)
1c0071d8:	08081818 	0x08081818
1c0071dc:	08080808 	0x08080808
1c0071e0:	0f090808 	0x0f090808
1c0071e4:	00307c1e 	0x00307c1e
1c0071e8:	00000000 	0x00000000
1c0071ec:	b88fe500 	0xb88fe500
1c0071f0:	00000000 	0x00000000
1c0071f4:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c0071f8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0071fc:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007200:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007204:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007208:	00f0f810 	bstrpick.d	$r16,$r0,0x30,0x3e
1c00720c:	00000000 	0x00000000
1c007210:	04000000 	csrrd	$r0,0x0
1c007214:	84c40404 	0x84c40404
1c007218:	84848484 	0x84848484
1c00721c:	84848484 	0x84848484
1c007220:	0684c484 	0x0684c484
1c007224:	00000406 	0x00000406
1c007228:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c007234:	ffff0000 	0xffff0000
1c007238:	40404040 	beqz	$r2,16448(0x4040) # 1c00b278 <_sidata+0x3d0c>
1c00723c:	40404040 	beqz	$r2,16448(0x4040) # 1c00b27c <_sidata+0x3d10>
1c007240:	0000ff40 	0x0000ff40
1c007244:	00000000 	0x00000000
1c007248:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c007254:	01030000 	fsub.d	$f0,$f0,$f0
	...
1c007260:	00010100 	asrtle.d	$r8,$r0
1c007264:	30101010 	vldrepl.d	$vr16,$r0,32(0x20)
1c007268:	000f3f70 	bytepick.d	$r16,$r27,$r15,0x6
1c00726c:	00000000 	0x00000000
1c007270:	00be98e6 	bstrins.d	$r6,$r7,0x3e,0x26
1c007274:	00000000 	0x00000000
1c007278:	f0080000 	0xf0080000
1c00727c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007280:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007284:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c007288:	f0f81010 	0xf0f81010
	...
1c007298:	ff000000 	0xff000000
1c00729c:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ab4dc <_sidata+0xa3f70>
1c0072a0:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ab4e0 <_sidata+0xa3f74>
1c0072a4:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ab4e4 <_sidata+0xa3f78>
1c0072a8:	ffff4242 	0xffff4242
	...
1c0072b4:	08000000 	0x08000000
1c0072b8:	c0e17030 	0xc0e17030
1c0072bc:	fe000000 	0xfe000000
1c0072c0:	000000fe 	0x000000fe
1c0072c4:	00fefe00 	bstrpick.d	$r0,$r16,0x3e,0x3f
1c0072c8:	60c08000 	blt	$r0,$r0,49280(0xc080) # 1c013348 <_sidata+0xbddc>
1c0072cc:	00081c38 	bytepick.w	$r24,$r1,$r7,0x0
1c0072d0:	00000000 	0x00000000
1c0072d4:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c0072d8:	13111010 	addu16i.d	$r16,$r0,-15292(0xc444)
1c0072dc:	1f101010 	pcaddu18i	$r16,-491392(0x88080)
1c0072e0:	1010101f 	addu16i.d	$r31,$r0,1028(0x404)
1c0072e4:	141f1f10 	lu12i.w	$r16,63736(0xf8f8)
1c0072e8:	10101112 	addu16i.d	$r18,$r8,1028(0x404)
1c0072ec:	10181810 	addu16i.d	$r16,$r0,1542(0x606)
1c0072f0:	e7000000 	0xe7000000
1c0072f4:	0000baa4 	0x0000baa4
1c0072f8:	00000000 	0x00000000
1c0072fc:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007300:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007304:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007308:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00730c:	30382020 	0x30382020
1c007310:	00000020 	0x00000020
1c007314:	00000000 	0x00000000
1c007318:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00731c:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007320:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007324:	20e0e020 	ll.w	$r0,$r1,-7968(0xe0e0)
1c007328:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00732c:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007330:	20303020 	ll.w	$r0,$r1,12336(0x3030)
1c007334:	00000000 	0x00000000
1c007338:	80000000 	0x80000000
1c00733c:	1e3c70c0 	pcaddu18i	$r0,123782(0x1e386)
1c007340:	00000406 	0x00000406
1c007344:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c007348:	04020000 	csrrd	$r0,0x80
1c00734c:	e0701808 	0xe0701808
1c007350:	000080c0 	0x000080c0
1c007354:	00000000 	0x00000000
1c007358:	01030408 	fsub.d	$f8,$f0,$f1
1c00735c:	08000000 	0x08000000
1c007360:	30101008 	vldrepl.d	$vr8,$r0,32(0x20)
1c007364:	001f3f70 	mulw.d.w	$r16,$r27,$r15
	...
1c007370:	00030701 	0x00030701
1c007374:	aee50000 	0xaee50000
1c007378:	0000009e 	0x0000009e
1c00737c:	00800000 	bstrins.d	$r0,$r0,0x0,0x0
1c007380:	00000000 	0x00000000
1c007384:	04000000 	csrrd	$r0,0x0
1c007388:	0070f818 	bstrpick.w	$r24,$r0,0x10,0x1e
	...
1c007394:	00000080 	0x00000080
1c007398:	00000000 	0x00000000
1c00739c:	810f1c18 	0x810f1c18
1c0073a0:	09010101 	0x09010101
1c0073a4:	01713919 	0x01713919
1c0073a8:	fdff0101 	0xfdff0101
1c0073ac:	01010105 	fadd.d	$f5,$f8,$f0
1c0073b0:	07090101 	0x07090101
1c0073b4:	00020307 	0x00020307
1c0073b8:	10000000 	addu16i.d	$r0,$r0,0
1c0073bc:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0073c0:	1e171311 	pcaddu18i	$r17,47256(0xb898)
1c0073c4:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0073c8:	93bffcd0 	0x93bffcd0
1c0073cc:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0073d0:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c0073d4:	00101818 	add.w	$r24,$r0,$r6
1c0073d8:	40000000 	beqz	$r0,0 # 1c0073d8 <tfont32+0x998>
1c0073dc:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c0073e0:	10102020 	addu16i.d	$r0,$r1,1032(0x408)
1c0073e4:	070e0c18 	0x070e0c18
1c0073e8:	01000003 	0x01000003
1c0073ec:	06020301 	cacop	0x1,$r24,128(0x80)
1c0073f0:	383c1c0e 	fstx.d	$f14,$r0,$r7
1c0073f4:	00000030 	0x00000030
1c0073f8:	8caae900 	0x8caae900
1c0073fc:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c007400:	10109090 	addu16i.d	$r16,$r4,1060(0x424)
1c007404:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
1c007408:	00000000 	0x00000000
1c00740c:	f0800000 	0xf0800000
1c007410:	80e8183c 	0x80e8183c
	...
1c00741c:	80000000 	0x80000000
1c007420:	00001fff 	ctz.w	$r31,$r31
1c007424:	003fff00 	0x003fff00
1c007428:	50204080 	b	33562688(0x2002040) # 1e009468 <_sidata+0x2001efc>
1c00742c:	4043474c 	beqz	$r26,3162948(0x304344) # 1c30b770 <_sidata+0x304204>
1c007430:	43404040 	beqz	$r2,213056(0x34040) # 1c03b470 <_sidata+0x33f04>
1c007434:	70784c66 	0x70784c66
1c007438:	00202070 	div.w	$r16,$r3,$r8
1c00743c:	c1c14000 	0xc1c14000
1c007440:	21214143 	sc.w	$r3,$r10,8512(0x2140)
1c007444:	ff810121 	0xff810121
1c007448:	1c00000f 	pcaddu12i	$r15,0
1c00744c:	0c02c0f0 	0x0c02c0f0
1c007450:	0000e0f8 	0x0000e0f8
1c007454:	061f7cc0 	cacop	0x0,$r6,2015(0x7df)
	...
1c007460:	18080800 	pcaddi	$r0,16448(0x4040)
1c007464:	070f1838 	0x070f1838
1c007468:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c00746c:	10101113 	addu16i.d	$r19,$r8,1028(0x404)
1c007470:	1e101011 	pcaddu18i	$r17,32896(0x8080)
1c007474:	18101013 	pcaddi	$r19,32896(0x8080)
1c007478:	00001018 	clo.w	$r24,$r0
1c00747c:	3d3d0a0d 	0x3d3d0a0d
1c007480:	203d3d3d 	ll.w	$r29,$r9,15676(0x3d3c)
1c007484:	e7ab81e7 	0xe7ab81e7
1c007488:	e62fb084 	0xe62fb084
1c00748c:	8ae5af8c 	0x8ae5af8c
1c007490:	80a3e6a8 	0x80a3e6a8
1c007494:	e78bb5e6 	0xe78bb5e6
1c007498:	bbe7bbb3 	0xbbe7bbb3
1c00749c:	af90e59f 	0xaf90e59f
1c0074a0:	20a88ae5 	ll.w	$r5,$r23,-22392(0xa888)
1c0074a4:	3d3d3d3d 	0x3d3d3d3d
1c0074a8:	000a0d3d 	0x000a0d3d
1c0074ac:	6d616c46 	bgeu	$r2,$r6,90476(0x1616c) # 1c01d618 <_sidata+0x160ac>
1c0074b0:	46203a65 	bnez	$r19,1450040(0x162038) # 1c1694e8 <_sidata+0x161f7c>
1c0074b4:	21455249 	sc.w	$r9,$r18,17744(0x4550)
1c0074b8:	0a0d2121 	0x0a0d2121
1c0074bc:	00000000 	0x00000000
1c0074c0:	6d616c46 	bgeu	$r2,$r6,90476(0x1616c) # 1c01d62c <_sidata+0x160c0>
1c0074c4:	6e203a65 	bgeu	$r19,$r5,-122824(0x22038) # 1bfe94fc <_start-0x16b04>
1c0074c8:	6966206f 	bltu	$r3,$r15,91680(0x16620) # 1c01dae8 <_sidata+0x1657c>
1c0074cc:	0a0d6572 	0x0a0d6572
1c0074d0:	00000000 	0x00000000
1c0074d4:	72626956 	0x72626956
1c0074d8:	6f697461 	bgeu	$r3,$r1,-38540(0x36974) # 1bffde4c <_start-0x21b4>
1c0074dc:	53203a6e 	b	-105177032(0x9bb2038) # 15bb9514 <_start-0x6446aec>
1c0074e0:	454b4148 	bnez	$r10,2181952(0x214b40) # 1c21c020 <_sidata+0x214ab4>
1c0074e4:	000a0d21 	0x000a0d21
1c0074e8:	72626956 	0x72626956
1c0074ec:	6f697461 	bgeu	$r3,$r1,-38540(0x36974) # 1bffde60 <_start-0x21a0>
1c0074f0:	73203a6e 	0x73203a6e
1c0074f4:	0d656661 	xvshuf.b	$xr1,$xr19,$xr25,$xr10
1c0074f8:	0000000a 	0x0000000a
1c0074fc:	e7ab81e7 	0xe7ab81e7
1c007500:	a3e6b084 	0xa3e6b084
1c007504:	8bb5e680 	0x8bb5e680
1c007508:	00000000 	0x00000000
1c00750c:	e6b68ae7 	0xe6b68ae7
1c007510:	003a8180 	0x003a8180
1c007514:	e7899ce6 	0xe7899ce6
1c007518:	0000ab81 	0x0000ab81
1c00751c:	e7a097e6 	0xe7a097e6
1c007520:	0000ab81 	0x0000ab81
1c007524:	6b616873 	bltu	$r3,$r19,-40600(0x36168) # 1bffd68c <_start-0x2974>
1c007528:	80a3e665 	0x80a3e665
1c00752c:	008bb5e6 	bstrins.d	$r6,$r15,0xb,0x2d
1c007530:	6b616873 	bltu	$r3,$r19,-40600(0x36168) # 1bffd698 <_start-0x2968>
1c007534:	00002165 	clo.d	$r5,$r11
1c007538:	65666173 	bge	$r11,$r19,91744(0x16660) # 1c01db98 <_sidata+0x1662c>
1c00753c:	00000000 	0x00000000
1c007540:	81e72031 	0x81e72031
1c007544:	b084e7ab 	0xb084e7ab
1c007548:	e680a3e6 	0xe680a3e6
1c00754c:	a8e68bb5 	0xa8e68bb5
1c007550:	8fbce5a1 	0x8fbce5a1
1c007554:	00000000 	0x00000000
1c007558:	68732032 	bltu	$r1,$r18,29472(0x7320) # 1c00e878 <_sidata+0x730c>
1c00755c:	e6656b61 	0xe6656b61
1c007560:	b5e680a3 	0xb5e680a3
1c007564:	a1a8e68b 	0xa1a8e68b
1c007568:	008fbce5 	bstrins.d	$r5,$r7,0xf,0x2f

Disassembly of section .data:

80001000 <_sdata>:
_sdata():
80001000:	00000000 	0x00000000
80001004:	1c0058c9 	pcaddu12i	$r9,710(0x2c6)
80001008:	80000008 	0x80000008
8000100c:	8000101c 	0x8000101c
80001010:	8000018c 	0x8000018c
80001014:	1c0058c0 	pcaddu12i	$r0,710(0x2c6)
80001018:	8000008c 	0x8000008c

8000101c <g_SystemFreq>:
8000101c:	007a1200 	bstrins.w	$r0,$r16,0x1a,0x4

80001020 <prev_flame_state>:
80001020:	 	0x0000ffff

80001021 <prev_vib_state>:
80001021:	Address 0x0000000080001021 is out of bounds.


Disassembly of section .bss:

80000000 <_sbss>:
	...

80000001 <key_value>:
_sbss():
80000001:	 	0x00000000

80000004 <key_mode>:
80000004:	00000000 	0x00000000

80000008 <Read_length>:
80000008:	00000000 	0x00000000

8000000c <exti_irq_handle>:
	...

8000008c <Read_Buffer>:
	...

8000018c <Circular_queue>:
	...

Disassembly of section .comment:

00000000 <.comment>:
   0:	3a434347 	0x3a434347
   4:	4e472820 	jirl	$r0,$r1,-112856(0x24728)
   8:	38202955 	ldx.bu	$r21,$r10,$r10
   c:	302e332e 	vldrepl.w	$vr14,$r25,-464(0xe30)
	...
