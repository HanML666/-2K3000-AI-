
1c102_demo.elf:     file format elf32-loongarch
1c102_demo.elf


Disassembly of section .text:

1c000000 <_start>:
_start():
1c000000:	0015000d 	move	$r13,$r0
1c000004:	50002000 	b	32(0x20) # 1c000024 <LoopCopyDataInit>

1c000008 <CopyDataInit>:
CopyDataInit():
1c000008:	1438012f 	lu12i.w	$r15,114697(0x1c009)
1c00000c:	0382e1ef 	ori	$r15,$r15,0xb8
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
1c000030:	038131ef 	ori	$r15,$r15,0x4c
1c000034:	0010358e 	add.w	$r14,$r12,$r13
1c000038:	5fffd1cf 	bne	$r14,$r15,-48(0x3ffd0) # 1c000008 <CopyDataInit>
1c00003c:	1500000c 	lu12i.w	$r12,-524288(0x80000)
1c000040:	0380018c 	ori	$r12,$r12,0x0
1c000044:	1500000d 	lu12i.w	$r13,-524288(0x80000)
1c000048:	038c41ad 	ori	$r13,$r13,0x310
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
1c001090:	5438e000 	bl	14560(0x38e0) # 1c004970 <TIMER_WAKE_INT>
1c001094:	50003c00 	b	60(0x3c) # 1c0010d0 <exception_exit>

1c001098 <touch_label>:
touch_label():
1c001098:	54392800 	bl	14632(0x3928) # 1c0049c0 <TOUCH>
1c00109c:	50003400 	b	52(0x34) # 1c0010d0 <exception_exit>

1c0010a0 <uart2_label>:
uart2_label():
1c0010a0:	5439b400 	bl	14772(0x39b4) # 1c004a54 <UART2_INT>
1c0010a4:	50002c00 	b	44(0x2c) # 1c0010d0 <exception_exit>

1c0010a8 <bcc_label>:
bcc_label():
1c0010a8:	5439e800 	bl	14824(0x39e8) # 1c004a90 <BAT_FAIL>
1c0010ac:	50002400 	b	36(0x24) # 1c0010d0 <exception_exit>

1c0010b0 <exint_label>:
exint_label():
1c0010b0:	54380800 	bl	14344(0x3808) # 1c0048b8 <ext_handler>
1c0010b4:	50001c00 	b	28(0x1c) # 1c0010d0 <exception_exit>

1c0010b8 <timer_label>:
timer_label():
1c0010b8:	543dc400 	bl	15812(0x3dc4) # 1c004e7c <TIMER_HANDLER>
1c0010bc:	50001400 	b	20(0x14) # 1c0010d0 <exception_exit>

1c0010c0 <exception_core_check>:
exception_core_check():
1c0010c0:	0341018d 	andi	$r13,$r12,0x40
1c0010c4:	40000da0 	beqz	$r13,12(0xc) # 1c0010d0 <exception_exit>
1c0010c8:	543aa000 	bl	15008(0x3aa0) # 1c004b68 <intc_handler>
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
1c001290:	28b68084 	ld.w	$r4,$r4,-608(0xda0)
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
1c0013d4:	541de800 	bl	7656(0x1de8) # 1c0031bc <DisableInt>
1c0013d8:	541d4c00 	bl	7500(0x1d4c) # 1c003124 <SystemClockInit>
1c0013dc:	57ff53ff 	bl	-176(0xfffff50) # 1c00132c <GPIOInit>
1c0013e0:	5424e800 	bl	9448(0x24e8) # 1c0038c8 <WdgInit>
1c0013e4:	02802004 	addi.w	$r4,$r0,8(0x8)
1c0013e8:	54242800 	bl	9256(0x2428) # 1c003810 <WDG_SetWatchDog>
1c0013ec:	1400038c 	lu12i.w	$r12,28(0x1c)
1c0013f0:	03880184 	ori	$r4,$r12,0x200
1c0013f4:	54177000 	bl	6000(0x1770) # 1c002b64 <Uart1_init>
1c0013f8:	541fb800 	bl	8120(0x1fb8) # 1c0033b0 <ls1x_logo>
1c0013fc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c001400:	0380118c 	ori	$r12,$r12,0x4
1c001404:	2880018e 	ld.w	$r14,$r12,0
1c001408:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00140c:	0380118c 	ori	$r12,$r12,0x4
1c001410:	1404000d 	lu12i.w	$r13,8192(0x2000)
1c001414:	001535cd 	or	$r13,$r14,$r13
1c001418:	2980018d 	st.w	$r13,$r12,0
1c00141c:	541dc400 	bl	7620(0x1dc4) # 1c0031e0 <EnableInt>
1c001420:	54205800 	bl	8280(0x2058) # 1c003478 <open_count>
1c001424:	02801804 	addi.w	$r4,$r0,6(0x6)
1c001428:	541e2000 	bl	7712(0x1e20) # 1c003248 <Wake_Set>
1c00142c:	54247000 	bl	9328(0x2470) # 1c00389c <WDG_DogFeed>
1c001430:	541ec400 	bl	7876(0x1ec4) # 1c0032f4 <PMU_GetRstRrc>
1c001434:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c001438:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00143c:	44003180 	bnez	$r12,48(0x30) # 1c00146c <bsp_init+0xa8>
1c001440:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c001444:	02b27084 	addi.w	$r4,$r4,-868(0xc9c)
1c001448:	54074c00 	bl	1868(0x74c) # 1c001b94 <myprintf>
1c00144c:	541f1400 	bl	7956(0x1f14) # 1c003360 <PMU_GetBootSpiStatus>
1c001450:	0015008c 	move	$r12,$r4
1c001454:	40001180 	beqz	$r12,16(0x10) # 1c001464 <bsp_init+0xa0>
1c001458:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00145c:	02b25084 	addi.w	$r4,$r4,-876(0xc94)
1c001460:	54073400 	bl	1844(0x734) # 1c001b94 <myprintf>
1c001464:	54522000 	bl	21024(0x5220) # 1c006684 <main>
1c001468:	50004000 	b	64(0x40) # 1c0014a8 <bsp_init+0xe4>
1c00146c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001470:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c001474:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c00148c <bsp_init+0xc8>
1c001478:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00147c:	02b20084 	addi.w	$r4,$r4,-896(0xc80)
1c001480:	54071400 	bl	1812(0x714) # 1c001b94 <myprintf>
1c001484:	54520000 	bl	20992(0x5200) # 1c006684 <main>
1c001488:	50002000 	b	32(0x20) # 1c0014a8 <bsp_init+0xe4>
1c00148c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c001490:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c001494:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0014a8 <bsp_init+0xe4>
1c001498:	1c0000c4 	pcaddu12i	$r4,6(0x6)
1c00149c:	02b1c084 	addi.w	$r4,$r4,-912(0xc70)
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
1c0019ac:	540fe400 	bl	4068(0xfe4) # 1c002990 <UART_SendData>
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
1c001c2c:	1c0000ac 	pcaddu12i	$r12,5(0x5)
1c001c30:	0293a18c 	addi.w	$r12,$r12,1256(0x4e8)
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

1c001f38 <vsputs>:
vsputs():
1c001f38:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c001f3c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c001f40:	2980a076 	st.w	$r22,$r3,40(0x28)
1c001f44:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c001f48:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c001f4c:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c001f50:	28bf62c4 	ld.w	$r4,$r22,-40(0xfd8)
1c001f54:	5417ac00 	bl	6060(0x17ac) # 1c003700 <strlen>
1c001f58:	0015008c 	move	$r12,$r4
1c001f5c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001f60:	28bf62c5 	ld.w	$r5,$r22,-40(0xfd8)
1c001f64:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c001f68:	54173c00 	bl	5948(0x173c) # 1c0036a4 <strcpy>
1c001f6c:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c001f70:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001f74:	001031ac 	add.w	$r12,$r13,$r12
1c001f78:	00150184 	move	$r4,$r12
1c001f7c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c001f80:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c001f84:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c001f88:	4c000020 	jirl	$r0,$r1,0

1c001f8c <vsputchar>:
vsputchar():
1c001f8c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c001f90:	29807076 	st.w	$r22,$r3,28(0x1c)
1c001f94:	02808076 	addi.w	$r22,$r3,32(0x20)
1c001f98:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c001f9c:	001500ac 	move	$r12,$r5
1c001fa0:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c001fa4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fa8:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c001fac:	2900018d 	st.b	$r13,$r12,0
1c001fb0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fb4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c001fb8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c001fbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c001fc0:	00150184 	move	$r4,$r12
1c001fc4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c001fc8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c001fcc:	4c000020 	jirl	$r0,$r1,0

1c001fd0 <vsprintbase>:
vsprintbase():
1c001fd0:	02be0063 	addi.w	$r3,$r3,-128(0xf80)
1c001fd4:	2981f061 	st.w	$r1,$r3,124(0x7c)
1c001fd8:	2981e076 	st.w	$r22,$r3,120(0x78)
1c001fdc:	02820076 	addi.w	$r22,$r3,128(0x80)
1c001fe0:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c001fe4:	29be62c5 	st.w	$r5,$r22,-104(0xf98)
1c001fe8:	29be52c6 	st.w	$r6,$r22,-108(0xf94)
1c001fec:	29be42c7 	st.w	$r7,$r22,-112(0xf90)
1c001ff0:	29be32c8 	st.w	$r8,$r22,-116(0xf8c)
1c001ff4:	28be32cc 	ld.w	$r12,$r22,-116(0xf8c)
1c001ff8:	40002d80 	beqz	$r12,44(0x2c) # 1c002024 <vsprintbase+0x54>
1c001ffc:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002000:	64002580 	bge	$r12,$r0,36(0x24) # 1c002024 <vsprintbase+0x54>
1c002004:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002008:	0011300c 	sub.w	$r12,$r0,$r12
1c00200c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002010:	0280b405 	addi.w	$r5,$r0,45(0x2d)
1c002014:	28be72c4 	ld.w	$r4,$r22,-100(0xf9c)
1c002018:	57ff77ff 	bl	-140(0xfffff74) # 1c001f8c <vsputchar>
1c00201c:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c002020:	50000c00 	b	12(0xc) # 1c00202c <vsprintbase+0x5c>
1c002024:	28be62cc 	ld.w	$r12,$r22,-104(0xf98)
1c002028:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00202c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002030:	50005000 	b	80(0x50) # 1c002080 <vsprintbase+0xb0>
1c002034:	28be42cc 	ld.w	$r12,$r22,-112(0xf90)
1c002038:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c00203c:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c002040:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002048 <vsprintbase+0x78>
1c002044:	002a0007 	break	0x7
1c002048:	00005dcc 	ext.w.b	$r12,$r14
1c00204c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002050:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c002054:	001035cd 	add.w	$r13,$r14,$r13
1c002058:	293ec1ac 	st.b	$r12,$r13,-80(0xfb0)
1c00205c:	28be42cd 	ld.w	$r13,$r22,-112(0xf90)
1c002060:	28bf92ce 	ld.w	$r14,$r22,-28(0xfe4)
1c002064:	002135cc 	div.wu	$r12,$r14,$r13
1c002068:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002070 <vsprintbase+0xa0>
1c00206c:	002a0007 	break	0x7
1c002070:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002074:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002078:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00207c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002080:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002084:	47ffb19f 	bnez	$r12,-80(0x7fffb0) # 1c002034 <vsprintbase+0x64>
1c002088:	28be52cc 	ld.w	$r12,$r22,-108(0xf94)
1c00208c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c002090:	28bfb2ce 	ld.w	$r14,$r22,-20(0xfec)
1c002094:	001231ad 	slt	$r13,$r13,$r12
1c002098:	0013b5ce 	masknez	$r14,$r14,$r13
1c00209c:	0013358c 	maskeqz	$r12,$r12,$r13
1c0020a0:	001531cc 	or	$r12,$r14,$r12
1c0020a4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0020a8:	50008400 	b	132(0x84) # 1c00212c <vsprintbase+0x15c>
1c0020ac:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0020b0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0020b4:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c0020d0 <vsprintbase+0x100>
1c0020b8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0020bc:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c0020c0:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c0020c4:	001031ac 	add.w	$r12,$r13,$r12
1c0020c8:	283ec18c 	ld.b	$r12,$r12,-80(0xfb0)
1c0020cc:	50000800 	b	8(0x8) # 1c0020d4 <vsprintbase+0x104>
1c0020d0:	0015000c 	move	$r12,$r0
1c0020d4:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c0020d8:	28bf82cd 	ld.w	$r13,$r22,-32(0xfe0)
1c0020dc:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c0020e0:	60001d8d 	blt	$r12,$r13,28(0x1c) # 1c0020fc <vsprintbase+0x12c>
1c0020e4:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c0020e8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0020ec:	0280c18c 	addi.w	$r12,$r12,48(0x30)
1c0020f0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0020f4:	00005d8c 	ext.w.b	$r12,$r12
1c0020f8:	50001800 	b	24(0x18) # 1c002110 <vsprintbase+0x140>
1c0020fc:	28bf82cc 	ld.w	$r12,$r22,-32(0xfe0)
1c002100:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002104:	02815d8c 	addi.w	$r12,$r12,87(0x57)
1c002108:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00210c:	00005d8c 	ext.w.b	$r12,$r12
1c002110:	00150185 	move	$r5,$r12
1c002114:	28be72c4 	ld.w	$r4,$r22,-100(0xf9c)
1c002118:	57fe77ff 	bl	-396(0xffffe74) # 1c001f8c <vsputchar>
1c00211c:	29be72c4 	st.w	$r4,$r22,-100(0xf9c)
1c002120:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002124:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c002128:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00212c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002130:	63ff7c0c 	blt	$r0,$r12,-132(0x3ff7c) # 1c0020ac <vsprintbase+0xdc>
1c002134:	28be72cc 	ld.w	$r12,$r22,-100(0xf9c)
1c002138:	00150184 	move	$r4,$r12
1c00213c:	2881f061 	ld.w	$r1,$r3,124(0x7c)
1c002140:	2881e076 	ld.w	$r22,$r3,120(0x78)
1c002144:	02820063 	addi.w	$r3,$r3,128(0x80)
1c002148:	4c000020 	jirl	$r0,$r1,0

1c00214c <vsprintf>:
vsprintf():
1c00214c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002150:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002154:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002158:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00215c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002160:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c002164:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c002168:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00216c:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002170:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002174:	50036c00 	b	876(0x36c) # 1c0024e0 <vsprintf+0x394>
1c002178:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00217c:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c002180:	001031ac 	add.w	$r12,$r13,$r12
1c002184:	2a00018c 	ld.bu	$r12,$r12,0
1c002188:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c00218c:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c002190:	0280940c 	addi.w	$r12,$r0,37(0x25)
1c002194:	5c0311ac 	bne	$r13,$r12,784(0x310) # 1c0024a4 <vsprintf+0x358>
1c002198:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00219c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0021a0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0021a4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0021a8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0021ac:	001031ac 	add.w	$r12,$r13,$r12
1c0021b0:	2800018c 	ld.b	$r12,$r12,0
1c0021b4:	02bf6d8c 	addi.w	$r12,$r12,-37(0xfdb)
1c0021b8:	02814c0d 	addi.w	$r13,$r0,83(0x53)
1c0021bc:	6802d1ac 	bltu	$r13,$r12,720(0x2d0) # 1c00248c <vsprintf+0x340>
1c0021c0:	0040898d 	slli.w	$r13,$r12,0x2
1c0021c4:	1c0000ac 	pcaddu12i	$r12,5(0x5)
1c0021c8:	0282818c 	addi.w	$r12,$r12,160(0xa0)
1c0021cc:	001031ac 	add.w	$r12,$r13,$r12
1c0021d0:	2880018c 	ld.w	$r12,$r12,0
1c0021d4:	4c000180 	jirl	$r0,$r12,0
1c0021d8:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0021dc:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0021e0:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0021e4:	2880018c 	ld.w	$r12,$r12,0
1c0021e8:	00150185 	move	$r5,$r12
1c0021ec:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0021f0:	57fd4bff 	bl	-696(0xffffd48) # 1c001f38 <vsputs>
1c0021f4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0021f8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0021fc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002200:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002204:	5002d000 	b	720(0x2d0) # 1c0024d4 <vsprintf+0x388>
1c002208:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c00220c:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002210:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002214:	2880018c 	ld.w	$r12,$r12,0
1c002218:	00005d8c 	ext.w.b	$r12,$r12
1c00221c:	00150185 	move	$r5,$r12
1c002220:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002224:	57fd6bff 	bl	-664(0xffffd68) # 1c001f8c <vsputchar>
1c002228:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00222c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002230:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002234:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002238:	50029c00 	b	668(0x29c) # 1c0024d4 <vsprintf+0x388>
1c00223c:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c002240:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002244:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002248:	2880018c 	ld.w	$r12,$r12,0
1c00224c:	00150008 	move	$r8,$r0
1c002250:	02802807 	addi.w	$r7,$r0,10(0xa)
1c002254:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002258:	00150185 	move	$r5,$r12
1c00225c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002260:	57fd73ff 	bl	-656(0xffffd70) # 1c001fd0 <vsprintbase>
1c002264:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002268:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00226c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002270:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002274:	50026000 	b	608(0x260) # 1c0024d4 <vsprintf+0x388>
1c002278:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c00227c:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002280:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002284:	2880018c 	ld.w	$r12,$r12,0
1c002288:	02800408 	addi.w	$r8,$r0,1(0x1)
1c00228c:	02802807 	addi.w	$r7,$r0,10(0xa)
1c002290:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002294:	00150185 	move	$r5,$r12
1c002298:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c00229c:	57fd37ff 	bl	-716(0xffffd34) # 1c001fd0 <vsprintbase>
1c0022a0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0022a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022a8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0022ac:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0022b0:	50022400 	b	548(0x224) # 1c0024d4 <vsprintf+0x388>
1c0022b4:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0022b8:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0022bc:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0022c0:	2880018c 	ld.w	$r12,$r12,0
1c0022c4:	00150008 	move	$r8,$r0
1c0022c8:	02802007 	addi.w	$r7,$r0,8(0x8)
1c0022cc:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c0022d0:	00150185 	move	$r5,$r12
1c0022d4:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0022d8:	57fcfbff 	bl	-776(0xffffcf8) # 1c001fd0 <vsprintbase>
1c0022dc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0022e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0022e4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0022e8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0022ec:	5001e800 	b	488(0x1e8) # 1c0024d4 <vsprintf+0x388>
1c0022f0:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c0022f4:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c0022f8:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c0022fc:	2880018c 	ld.w	$r12,$r12,0
1c002300:	00150008 	move	$r8,$r0
1c002304:	02800807 	addi.w	$r7,$r0,2(0x2)
1c002308:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c00230c:	00150185 	move	$r5,$r12
1c002310:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002314:	57fcbfff 	bl	-836(0xffffcbc) # 1c001fd0 <vsprintbase>
1c002318:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00231c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002320:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002324:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002328:	5001ac00 	b	428(0x1ac) # 1c0024d4 <vsprintf+0x388>
1c00232c:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c002330:	0280118d 	addi.w	$r13,$r12,4(0x4)
1c002334:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c002338:	2880018c 	ld.w	$r12,$r12,0
1c00233c:	00150008 	move	$r8,$r0
1c002340:	02804007 	addi.w	$r7,$r0,16(0x10)
1c002344:	28bfa2c6 	ld.w	$r6,$r22,-24(0xfe8)
1c002348:	00150185 	move	$r5,$r12
1c00234c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002350:	57fc83ff 	bl	-896(0xffffc80) # 1c001fd0 <vsprintbase>
1c002354:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002358:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00235c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002360:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002364:	50017000 	b	368(0x170) # 1c0024d4 <vsprintf+0x388>
1c002368:	02809405 	addi.w	$r5,$r0,37(0x25)
1c00236c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002370:	57fc1fff 	bl	-996(0xffffc1c) # 1c001f8c <vsputchar>
1c002374:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002378:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00237c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002380:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002384:	50015000 	b	336(0x150) # 1c0024d4 <vsprintf+0x388>
1c002388:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00238c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002390:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002394:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002398:	50003c00 	b	60(0x3c) # 1c0023d4 <vsprintf+0x288>
1c00239c:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0023a0:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c0023a4:	001c31ad 	mul.w	$r13,$r13,$r12
1c0023a8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023ac:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023b0:	28bf62ce 	ld.w	$r14,$r22,-40(0xfd8)
1c0023b4:	001031cc 	add.w	$r12,$r14,$r12
1c0023b8:	2800018c 	ld.b	$r12,$r12,0
1c0023bc:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c0023c0:	001031ac 	add.w	$r12,$r13,$r12
1c0023c4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0023c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023cc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023d0:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0023d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023d8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023dc:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0023e0:	001031ac 	add.w	$r12,$r13,$r12
1c0023e4:	2800018d 	ld.b	$r13,$r12,0
1c0023e8:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c0023ec:	67fdb58d 	bge	$r12,$r13,-588(0x3fdb4) # 1c0021a0 <vsprintf+0x54>
1c0023f0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0023f4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0023f8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0023fc:	001031ac 	add.w	$r12,$r13,$r12
1c002400:	2800018d 	ld.b	$r13,$r12,0
1c002404:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c002408:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c00239c <vsprintf+0x250>
1c00240c:	53fd97ff 	b	-620(0xffffd94) # 1c0021a0 <vsprintf+0x54>
1c002410:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002414:	50003c00 	b	60(0x3c) # 1c002450 <vsprintf+0x304>
1c002418:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c00241c:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c002420:	001c31ad 	mul.w	$r13,$r13,$r12
1c002424:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002428:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00242c:	28bf62ce 	ld.w	$r14,$r22,-40(0xfd8)
1c002430:	001031cc 	add.w	$r12,$r14,$r12
1c002434:	2800018c 	ld.b	$r12,$r12,0
1c002438:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c00243c:	001031ac 	add.w	$r12,$r13,$r12
1c002440:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002444:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002448:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00244c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002450:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002454:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002458:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c00245c:	001031ac 	add.w	$r12,$r13,$r12
1c002460:	2800018d 	ld.b	$r13,$r12,0
1c002464:	0280c00c 	addi.w	$r12,$r0,48(0x30)
1c002468:	67fd398d 	bge	$r12,$r13,-712(0x3fd38) # 1c0021a0 <vsprintf+0x54>
1c00246c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002470:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002474:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c002478:	001031ac 	add.w	$r12,$r13,$r12
1c00247c:	2800018d 	ld.b	$r13,$r12,0
1c002480:	0280e40c 	addi.w	$r12,$r0,57(0x39)
1c002484:	67ff958d 	bge	$r12,$r13,-108(0x3ff94) # 1c002418 <vsprintf+0x2cc>
1c002488:	53fd1bff 	b	-744(0xffffd18) # 1c0021a0 <vsprintf+0x54>
1c00248c:	02809405 	addi.w	$r5,$r0,37(0x25)
1c002490:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002494:	57fafbff 	bl	-1288(0xffffaf8) # 1c001f8c <vsputchar>
1c002498:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00249c:	03400000 	andi	$r0,$r0,0x0
1c0024a0:	50003400 	b	52(0x34) # 1c0024d4 <vsprintf+0x388>
1c0024a4:	283f8ecd 	ld.b	$r13,$r22,-29(0xfe3)
1c0024a8:	0280280c 	addi.w	$r12,$r0,10(0xa)
1c0024ac:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c0024c0 <vsprintf+0x374>
1c0024b0:	02803405 	addi.w	$r5,$r0,13(0xd)
1c0024b4:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024b8:	57fad7ff 	bl	-1324(0xffffad4) # 1c001f8c <vsputchar>
1c0024bc:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0024c0:	283f8ecc 	ld.b	$r12,$r22,-29(0xfe3)
1c0024c4:	00150185 	move	$r5,$r12
1c0024c8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024cc:	57fac3ff 	bl	-1344(0xffffac0) # 1c001f8c <vsputchar>
1c0024d0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0024d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0024d8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0024dc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0024e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0024e4:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0024e8:	001031ac 	add.w	$r12,$r13,$r12
1c0024ec:	2800018c 	ld.b	$r12,$r12,0
1c0024f0:	47fc899f 	bnez	$r12,-888(0x7ffc88) # 1c002178 <vsprintf+0x2c>
1c0024f4:	00150005 	move	$r5,$r0
1c0024f8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0024fc:	57fa93ff 	bl	-1392(0xffffa90) # 1c001f8c <vsputchar>
1c002500:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002504:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002508:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c00250c:	001131ac 	sub.w	$r12,$r13,$r12
1c002510:	00150184 	move	$r4,$r12
1c002514:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002518:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00251c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002520:	4c000020 	jirl	$r0,$r1,0

1c002524 <sprintf>:
sprintf():
1c002524:	02bec063 	addi.w	$r3,$r3,-80(0xfb0)
1c002528:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00252c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002530:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002534:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002538:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c00253c:	298022c6 	st.w	$r6,$r22,8(0x8)
1c002540:	298032c7 	st.w	$r7,$r22,12(0xc)
1c002544:	298042c8 	st.w	$r8,$r22,16(0x10)
1c002548:	298052c9 	st.w	$r9,$r22,20(0x14)
1c00254c:	298062ca 	st.w	$r10,$r22,24(0x18)
1c002550:	298072cb 	st.w	$r11,$r22,28(0x1c)
1c002554:	028082cc 	addi.w	$r12,$r22,32(0x20)
1c002558:	02bfa18c 	addi.w	$r12,$r12,-24(0xfe8)
1c00255c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002560:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002564:	00150186 	move	$r6,$r12
1c002568:	28bf62c5 	ld.w	$r5,$r22,-40(0xfd8)
1c00256c:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c002570:	57fbdfff 	bl	-1060(0xffffbdc) # 1c00214c <vsprintf>
1c002574:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002578:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00257c:	00150184 	move	$r4,$r12
1c002580:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002584:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002588:	02814063 	addi.w	$r3,$r3,80(0x50)
1c00258c:	4c000020 	jirl	$r0,$r1,0

1c002590 <UART_Init>:
UART_Init():
1c002590:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002594:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002598:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00259c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0025a0:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0025a4:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0025a8:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c0025ac:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025b0:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c0025b4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0025b8:	03403d8c 	andi	$r12,$r12,0xf
1c0025bc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0025c0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025c4:	2a00118c 	ld.bu	$r12,$r12,4(0x4)
1c0025c8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0025cc:	0044918c 	srli.w	$r12,$r12,0x4
1c0025d0:	293f8ecc 	st.b	$r12,$r22,-29(0xfe3)
1c0025d4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0025d8:	40000d80 	beqz	$r12,12(0xc) # 1c0025e4 <UART_Init+0x54>
1c0025dc:	2a3f8ecc 	ld.bu	$r12,$r22,-29(0xfe3)
1c0025e0:	44001980 	bnez	$r12,24(0x18) # 1c0025f8 <UART_Init+0x68>
1c0025e4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0025e8:	0280e00d 	addi.w	$r13,$r0,56(0x38)
1c0025ec:	2900118d 	st.b	$r13,$r12,4(0x4)
1c0025f0:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c0025f4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0025f8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c0025fc:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c002600:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c002618 <UART_Init+0x88>
1c002604:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002608:	02808c0d 	addi.w	$r13,$r0,35(0x23)
1c00260c:	2900118d 	st.b	$r13,$r12,4(0x4)
1c002610:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c002614:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c002618:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00261c:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c002620:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002624:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002628:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c00262c:	580011ac 	beq	$r13,$r12,16(0x10) # 1c00263c <UART_Init+0xac>
1c002630:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002634:	157fd10c 	lu12i.w	$r12,-262520(0xbfe88)
1c002638:	5c0061ac 	bne	$r13,$r12,96(0x60) # 1c002698 <UART_Init+0x108>
1c00263c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002640:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002644:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002648:	2880018c 	ld.w	$r12,$r12,0
1c00264c:	002131ae 	div.wu	$r14,$r13,$r12
1c002650:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002658 <UART_Init+0xc8>
1c002654:	002a0007 	break	0x7
1c002658:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00265c:	002135cc 	div.wu	$r12,$r14,$r13
1c002660:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002668 <UART_Init+0xd8>
1c002664:	002a0007 	break	0x7
1c002668:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c00266c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002670:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002674:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002678:	2880018e 	ld.w	$r14,$r12,0
1c00267c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002680:	001c31ce 	mul.w	$r14,$r14,$r12
1c002684:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c002688:	001c31cc 	mul.w	$r12,$r14,$r12
1c00268c:	001131ac 	sub.w	$r12,$r13,$r12
1c002690:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002694:	50005400 	b	84(0x54) # 1c0026e8 <UART_Init+0x158>
1c002698:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00269c:	2880018c 	ld.w	$r12,$r12,0
1c0026a0:	1400010d 	lu12i.w	$r13,8(0x8)
1c0026a4:	002131ae 	div.wu	$r14,$r13,$r12
1c0026a8:	5c000980 	bne	$r12,$r0,8(0x8) # 1c0026b0 <UART_Init+0x120>
1c0026ac:	002a0007 	break	0x7
1c0026b0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0026b4:	002135cc 	div.wu	$r12,$r14,$r13
1c0026b8:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c0026c0 <UART_Init+0x130>
1c0026bc:	002a0007 	break	0x7
1c0026c0:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0026c4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0026c8:	2880018d 	ld.w	$r13,$r12,0
1c0026cc:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0026d0:	001c31ad 	mul.w	$r13,$r13,$r12
1c0026d4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0026d8:	001c31ac 	mul.w	$r12,$r13,$r12
1c0026dc:	1400010d 	lu12i.w	$r13,8(0x8)
1c0026e0:	001131ac 	sub.w	$r12,$r13,$r12
1c0026e4:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c0026e8:	28bf92cd 	ld.w	$r13,$r22,-28(0xfe4)
1c0026ec:	0283fc0c 	addi.w	$r12,$r0,255(0xff)
1c0026f0:	001c31ad 	mul.w	$r13,$r13,$r12
1c0026f4:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0026f8:	2880018c 	ld.w	$r12,$r12,0
1c0026fc:	002131ae 	div.wu	$r14,$r13,$r12
1c002700:	5c000980 	bne	$r12,$r0,8(0x8) # 1c002708 <UART_Init+0x178>
1c002704:	002a0007 	break	0x7
1c002708:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c00270c:	002135cc 	div.wu	$r12,$r14,$r13
1c002710:	5c0009a0 	bne	$r13,$r0,8(0x8) # 1c002718 <UART_Init+0x188>
1c002714:	002a0007 	break	0x7
1c002718:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c00271c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002720:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002724:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002728:	02be000c 	addi.w	$r12,$r0,-128(0xf80)
1c00272c:	001531ac 	or	$r12,$r13,$r12
1c002730:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002734:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002738:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00273c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002740:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002744:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002748:	2900018d 	st.b	$r13,$r12,0
1c00274c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002750:	0044a18c 	srli.w	$r12,$r12,0x8
1c002754:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002758:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00275c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002760:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002764:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002768:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c00276c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002770:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002774:	2900098d 	st.b	$r13,$r12,2(0x2)
1c002778:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00277c:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002780:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002784:	0341fd8c 	andi	$r12,$r12,0x7f
1c002788:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00278c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002790:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002794:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002798:	29000580 	st.b	$r0,$r12,1(0x1)
1c00279c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027a0:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027a4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027a8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027ac:	2a00298c 	ld.bu	$r12,$r12,10(0xa)
1c0027b0:	001531ac 	or	$r12,$r13,$r12
1c0027b4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027b8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027bc:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0027c0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027c4:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027c8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027cc:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027d0:	2a00358c 	ld.bu	$r12,$r12,13(0xd)
1c0027d4:	001531ac 	or	$r12,$r13,$r12
1c0027d8:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027dc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027e0:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c0027e4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0027e8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c0027ec:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0027f0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0027f4:	2a00398c 	ld.bu	$r12,$r12,14(0xe)
1c0027f8:	001531ac 	or	$r12,$r13,$r12
1c0027fc:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002800:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002804:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002808:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00280c:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002810:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002814:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002818:	2a002d8c 	ld.bu	$r12,$r12,11(0xb)
1c00281c:	001531ac 	or	$r12,$r13,$r12
1c002820:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002824:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002828:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c00282c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002830:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002834:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002838:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c00283c:	2a003d8c 	ld.bu	$r12,$r12,15(0xf)
1c002840:	001531ac 	or	$r12,$r13,$r12
1c002844:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002848:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00284c:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002850:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002854:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c002858:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00285c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c002860:	2a00318c 	ld.bu	$r12,$r12,12(0xc)
1c002864:	001531ac 	or	$r12,$r13,$r12
1c002868:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c00286c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002870:	29000d8d 	st.b	$r13,$r12,3(0x3)
1c002874:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002878:	2a00018c 	ld.bu	$r12,$r12,0
1c00287c:	03400000 	andi	$r0,$r0,0x0
1c002880:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002884:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002888:	4c000020 	jirl	$r0,$r1,0

1c00288c <UART_StructInit>:
UART_StructInit():
1c00288c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002890:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002894:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002898:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00289c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028a0:	1400038d 	lu12i.w	$r13,28(0x1c)
1c0028a4:	038801ad 	ori	$r13,$r13,0x200
1c0028a8:	2980018d 	st.w	$r13,$r12,0
1c0028ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028b0:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0028b4:	038801ad 	ori	$r13,$r13,0x200
1c0028b8:	2980118d 	st.w	$r13,$r12,4(0x4)
1c0028bc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028c0:	02800c0d 	addi.w	$r13,$r0,3(0x3)
1c0028c4:	2900298d 	st.b	$r13,$r12,10(0xa)
1c0028c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028cc:	29002d80 	st.b	$r0,$r12,11(0xb)
1c0028d0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028d4:	29003580 	st.b	$r0,$r12,13(0xd)
1c0028d8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028dc:	29003180 	st.b	$r0,$r12,12(0xc)
1c0028e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028e4:	29003d80 	st.b	$r0,$r12,15(0xf)
1c0028e8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028ec:	29003980 	st.b	$r0,$r12,14(0xe)
1c0028f0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0028f4:	29402180 	st.h	$r0,$r12,8(0x8)
1c0028f8:	03400000 	andi	$r0,$r0,0x0
1c0028fc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002900:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002904:	4c000020 	jirl	$r0,$r1,0

1c002908 <UART_ITConfig>:
UART_ITConfig():
1c002908:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00290c:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002910:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002914:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002918:	001500ac 	move	$r12,$r5
1c00291c:	29bf92c6 	st.w	$r6,$r22,-28(0xfe4)
1c002920:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c002924:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002928:	40002980 	beqz	$r12,40(0x28) # 1c002950 <UART_ITConfig+0x48>
1c00292c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002930:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c002934:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002938:	2a3faecc 	ld.bu	$r12,$r22,-21(0xfeb)
1c00293c:	001531ac 	or	$r12,$r13,$r12
1c002940:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002944:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002948:	2900058d 	st.b	$r13,$r12,1(0x1)
1c00294c:	50003400 	b	52(0x34) # 1c002980 <UART_ITConfig+0x78>
1c002950:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002954:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c002958:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00295c:	00005d8d 	ext.w.b	$r13,$r12
1c002960:	283faecc 	ld.b	$r12,$r22,-21(0xfeb)
1c002964:	0014300c 	nor	$r12,$r0,$r12
1c002968:	00005d8c 	ext.w.b	$r12,$r12
1c00296c:	0014b1ac 	and	$r12,$r13,$r12
1c002970:	00005d8c 	ext.w.b	$r12,$r12
1c002974:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002978:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00297c:	2900058d 	st.b	$r13,$r12,1(0x1)
1c002980:	03400000 	andi	$r0,$r0,0x0
1c002984:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002988:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00298c:	4c000020 	jirl	$r0,$r1,0

1c002990 <UART_SendData>:
UART_SendData():
1c002990:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002994:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002998:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00299c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0029a0:	001500ac 	move	$r12,$r5
1c0029a4:	293faecc 	st.b	$r12,$r22,-21(0xfeb)
1c0029a8:	03400000 	andi	$r0,$r0,0x0
1c0029ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0029b0:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c0029b4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0029b8:	0340818c 	andi	$r12,$r12,0x20
1c0029bc:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c0029ac <UART_SendData+0x1c>
1c0029c0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0029c4:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c0029c8:	2900018d 	st.b	$r13,$r12,0
1c0029cc:	03400000 	andi	$r0,$r0,0x0
1c0029d0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0029d4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0029d8:	4c000020 	jirl	$r0,$r1,0

1c0029dc <UART_SendDataALL>:
UART_SendDataALL():
1c0029dc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0029e0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0029e4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0029e8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0029ec:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c0029f0:	001500cc 	move	$r12,$r6
1c0029f4:	297f9acc 	st.h	$r12,$r22,-26(0xfe6)
1c0029f8:	50004400 	b	68(0x44) # 1c002a3c <UART_SendDataALL+0x60>
1c0029fc:	03400000 	andi	$r0,$r0,0x0
1c002a00:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002a04:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c002a08:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002a0c:	0340818c 	andi	$r12,$r12,0x20
1c002a10:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c002a00 <UART_SendDataALL+0x24>
1c002a14:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002a18:	2a00018d 	ld.bu	$r13,$r12,0
1c002a1c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002a20:	2900018d 	st.b	$r13,$r12,0
1c002a24:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002a28:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c002a2c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002a30:	2a7f9acc 	ld.hu	$r12,$r22,-26(0xfe6)
1c002a34:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c002a38:	297f9acc 	st.h	$r12,$r22,-26(0xfe6)
1c002a3c:	2a7f9acc 	ld.hu	$r12,$r22,-26(0xfe6)
1c002a40:	47ffbd9f 	bnez	$r12,-68(0x7fffbc) # 1c0029fc <UART_SendDataALL+0x20>
1c002a44:	03400000 	andi	$r0,$r0,0x0
1c002a48:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002a4c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002a50:	4c000020 	jirl	$r0,$r1,0

1c002a54 <UART_ReceiveData>:
UART_ReceiveData():
1c002a54:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002a58:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c002a5c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002a60:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002a64:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c002a68:	03400000 	andi	$r0,$r0,0x0
1c002a6c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002a70:	2a00158c 	ld.bu	$r12,$r12,5(0x5)
1c002a74:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c002a78:	0340058c 	andi	$r12,$r12,0x1
1c002a7c:	43fff19f 	beqz	$r12,-16(0x7ffff0) # 1c002a6c <UART_ReceiveData+0x18>
1c002a80:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002a84:	2a00018c 	ld.bu	$r12,$r12,0
1c002a88:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c002a8c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c002a90:	00150184 	move	$r4,$r12
1c002a94:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c002a98:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002a9c:	4c000020 	jirl	$r0,$r1,0

1c002aa0 <Uart0_init>:
Uart0_init():
1c002aa0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002aa4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002aa8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002aac:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002ab0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002ab4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002ab8:	02801804 	addi.w	$r4,$r0,6(0x6)
1c002abc:	57eb9bff 	bl	-5224(0xfffeb98) # 1c001654 <gpio_pin_remap>
1c002ac0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002ac4:	02801c04 	addi.w	$r4,$r0,7(0x7)
1c002ac8:	57eb8fff 	bl	-5236(0xfffeb8c) # 1c001654 <gpio_pin_remap>
1c002acc:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002ad0:	00150184 	move	$r4,$r12
1c002ad4:	57fdbbff 	bl	-584(0xffffdb8) # 1c00288c <UART_StructInit>
1c002ad8:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002adc:	2894e18c 	ld.w	$r12,$r12,1336(0x538)
1c002ae0:	2880018c 	ld.w	$r12,$r12,0
1c002ae4:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002ae8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002aec:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c002af0:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002af4:	00150185 	move	$r5,$r12
1c002af8:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c002afc:	57fa97ff 	bl	-1388(0xffffa94) # 1c002590 <UART_Init>
1c002b00:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b04:	0380098c 	ori	$r12,$r12,0x2
1c002b08:	2a00018c 	ld.bu	$r12,$r12,0
1c002b0c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002b10:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b14:	0380098c 	ori	$r12,$r12,0x2
1c002b18:	038021ad 	ori	$r13,$r13,0x8
1c002b1c:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002b20:	2900018d 	st.b	$r13,$r12,0
1c002b24:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b28:	2a00018c 	ld.bu	$r12,$r12,0
1c002b2c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c002b30:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c002b34:	038021ad 	ori	$r13,$r13,0x8
1c002b38:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c002b3c:	2900018d 	st.b	$r13,$r12,0
1c002b40:	02800406 	addi.w	$r6,$r0,1(0x1)
1c002b44:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002b48:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c002b4c:	57fdbfff 	bl	-580(0xffffdbc) # 1c002908 <UART_ITConfig>
1c002b50:	03400000 	andi	$r0,$r0,0x0
1c002b54:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002b58:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002b5c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002b60:	4c000020 	jirl	$r0,$r1,0

1c002b64 <Uart1_init>:
Uart1_init():
1c002b64:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002b68:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002b6c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002b70:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002b74:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002b78:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002b7c:	02802004 	addi.w	$r4,$r0,8(0x8)
1c002b80:	57ead7ff 	bl	-5420(0xfffead4) # 1c001654 <gpio_pin_remap>
1c002b84:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002b88:	02802404 	addi.w	$r4,$r0,9(0x9)
1c002b8c:	57eacbff 	bl	-5432(0xfffeac8) # 1c001654 <gpio_pin_remap>
1c002b90:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002b94:	00150184 	move	$r4,$r12
1c002b98:	57fcf7ff 	bl	-780(0xffffcf4) # 1c00288c <UART_StructInit>
1c002b9c:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c002ba0:	2891d18c 	ld.w	$r12,$r12,1140(0x474)
1c002ba4:	2880018c 	ld.w	$r12,$r12,0
1c002ba8:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002bac:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002bb0:	29bf82cc 	st.w	$r12,$r22,-32(0xfe0)
1c002bb4:	02bf82cc 	addi.w	$r12,$r22,-32(0xfe0)
1c002bb8:	00150185 	move	$r5,$r12
1c002bbc:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c002bc0:	57f9d3ff 	bl	-1584(0xffff9d0) # 1c002590 <UART_Init>
1c002bc4:	00150006 	move	$r6,$r0
1c002bc8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c002bcc:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c002bd0:	57fd3bff 	bl	-712(0xffffd38) # 1c002908 <UART_ITConfig>
1c002bd4:	03400000 	andi	$r0,$r0,0x0
1c002bd8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002bdc:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002be0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002be4:	4c000020 	jirl	$r0,$r1,0

1c002be8 <CLOCK_WaitForHSEStartUp>:
CLOCK_WaitForHSEStartUp():
1c002be8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002bec:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002bf0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002bf4:	1400006c 	lu12i.w	$r12,3(0x3)
1c002bf8:	03ba018c 	ori	$r12,$r12,0xe80
1c002bfc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002c00:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c002c04:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c08:	2880018d 	ld.w	$r13,$r12,0
1c002c0c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c10:	038101ad 	ori	$r13,$r13,0x40
1c002c14:	2980018d 	st.w	$r13,$r12,0
1c002c18:	03400000 	andi	$r0,$r0,0x0
1c002c1c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002c20:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002c24:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002c28:	47fff59f 	bnez	$r12,-12(0x7ffff4) # 1c002c1c <CLOCK_WaitForHSEStartUp+0x34>
1c002c2c:	50001c00 	b	28(0x1c) # 1c002c48 <CLOCK_WaitForHSEStartUp+0x60>
1c002c30:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c34:	2880018e 	ld.w	$r14,$r12,0
1c002c38:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c3c:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c002c40:	0014b5cd 	and	$r13,$r14,$r13
1c002c44:	2980018d 	st.w	$r13,$r12,0
1c002c48:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c4c:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002c50:	63ffe180 	blt	$r12,$r0,-32(0x3ffe0) # 1c002c30 <CLOCK_WaitForHSEStartUp+0x48>
1c002c54:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c58:	2880018d 	ld.w	$r13,$r12,0
1c002c5c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c60:	038201ad 	ori	$r13,$r13,0x80
1c002c64:	2980018d 	st.w	$r13,$r12,0
1c002c68:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002c6c:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002c70:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002c74:	00150184 	move	$r4,$r12
1c002c78:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002c7c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002c80:	4c000020 	jirl	$r0,$r1,0

1c002c84 <CLOCK_WaitForLSEStartUp>:
CLOCK_WaitForLSEStartUp():
1c002c84:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002c88:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002c8c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002c90:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c002c94:	50008800 	b	136(0x88) # 1c002d1c <CLOCK_WaitForLSEStartUp+0x98>
1c002c98:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002c9c:	2880018e 	ld.w	$r14,$r12,0
1c002ca0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ca4:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002ca8:	0014b5cd 	and	$r13,$r14,$r13
1c002cac:	2980018d 	st.w	$r13,$r12,0
1c002cb0:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c002cb4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002cb8:	50001400 	b	20(0x14) # 1c002ccc <CLOCK_WaitForLSEStartUp+0x48>
1c002cbc:	03400000 	andi	$r0,$r0,0x0
1c002cc0:	03400000 	andi	$r0,$r0,0x0
1c002cc4:	03400000 	andi	$r0,$r0,0x0
1c002cc8:	03400000 	andi	$r0,$r0,0x0
1c002ccc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002cd0:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002cd4:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c002cd8:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002cbc <CLOCK_WaitForLSEStartUp+0x38>
1c002cdc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ce0:	2880018d 	ld.w	$r13,$r12,0
1c002ce4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002ce8:	038081ad 	ori	$r13,$r13,0x20
1c002cec:	2980018d 	st.w	$r13,$r12,0
1c002cf0:	0280700c 	addi.w	$r12,$r0,28(0x1c)
1c002cf4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002cf8:	50001400 	b	20(0x14) # 1c002d0c <CLOCK_WaitForLSEStartUp+0x88>
1c002cfc:	03400000 	andi	$r0,$r0,0x0
1c002d00:	03400000 	andi	$r0,$r0,0x0
1c002d04:	03400000 	andi	$r0,$r0,0x0
1c002d08:	03400000 	andi	$r0,$r0,0x0
1c002d0c:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002d10:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002d14:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c002d18:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002cfc <CLOCK_WaitForLSEStartUp+0x78>
1c002d1c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d20:	0380118c 	ori	$r12,$r12,0x4
1c002d24:	2880018d 	ld.w	$r13,$r12,0
1c002d28:	1420000c 	lu12i.w	$r12,65536(0x10000)
1c002d2c:	0014b1ac 	and	$r12,$r13,$r12
1c002d30:	43ff699f 	beqz	$r12,-152(0x7fff68) # 1c002c98 <CLOCK_WaitForLSEStartUp+0x14>
1c002d34:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d38:	0380118c 	ori	$r12,$r12,0x4
1c002d3c:	2880018d 	ld.w	$r13,$r12,0
1c002d40:	1440000c 	lu12i.w	$r12,131072(0x20000)
1c002d44:	0014b1ac 	and	$r12,$r13,$r12
1c002d48:	47ff519f 	bnez	$r12,-176(0x7fff50) # 1c002c98 <CLOCK_WaitForLSEStartUp+0x14>
1c002d4c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002d50:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c002d54:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c002d58:	00150184 	move	$r4,$r12
1c002d5c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002d60:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002d64:	4c000020 	jirl	$r0,$r1,0

1c002d68 <CLOCK_HSEConfig>:
CLOCK_HSEConfig():
1c002d68:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002d6c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002d70:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002d74:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002d78:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002d7c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002d80:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d84:	2880018e 	ld.w	$r14,$r12,0
1c002d88:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002d8c:	0014300d 	nor	$r13,$r0,$r12
1c002d90:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002d94:	0014b5cd 	and	$r13,$r14,$r13
1c002d98:	2980018d 	st.w	$r13,$r12,0
1c002d9c:	1400002c 	lu12i.w	$r12,1(0x1)
1c002da0:	03b4bd8c 	ori	$r12,$r12,0xd2f
1c002da4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c002da8:	50001400 	b	20(0x14) # 1c002dbc <CLOCK_HSEConfig+0x54>
1c002dac:	03400000 	andi	$r0,$r0,0x0
1c002db0:	03400000 	andi	$r0,$r0,0x0
1c002db4:	03400000 	andi	$r0,$r0,0x0
1c002db8:	03400000 	andi	$r0,$r0,0x0
1c002dbc:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c002dc0:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c002dc4:	29bfa2cd 	st.w	$r13,$r22,-24(0xfe8)
1c002dc8:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c002dac <CLOCK_HSEConfig+0x44>
1c002dcc:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002dd0:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002dd4:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002de4 <CLOCK_HSEConfig+0x7c>
1c002dd8:	57fe13ff 	bl	-496(0xffffe10) # 1c002be8 <CLOCK_WaitForHSEStartUp>
1c002ddc:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002de0:	50002400 	b	36(0x24) # 1c002e04 <CLOCK_HSEConfig+0x9c>
1c002de4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002de8:	2880018e 	ld.w	$r14,$r12,0
1c002dec:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002df0:	02bdfc0d 	addi.w	$r13,$r0,-129(0xf7f)
1c002df4:	0014b5cd 	and	$r13,$r14,$r13
1c002df8:	2980018d 	st.w	$r13,$r12,0
1c002dfc:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002e00:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002e04:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e08:	00150184 	move	$r4,$r12
1c002e0c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002e10:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002e14:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002e18:	4c000020 	jirl	$r0,$r1,0

1c002e1c <CLOCK_LSEConfig>:
CLOCK_LSEConfig():
1c002e1c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002e20:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002e24:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002e28:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002e2c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002e30:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002e34:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c002e38:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c002e3c:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c002e4c <CLOCK_LSEConfig+0x30>
1c002e40:	57fe47ff 	bl	-444(0xffffe44) # 1c002c84 <CLOCK_WaitForLSEStartUp>
1c002e44:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e48:	50002400 	b	36(0x24) # 1c002e6c <CLOCK_LSEConfig+0x50>
1c002e4c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002e50:	2880018e 	ld.w	$r14,$r12,0
1c002e54:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002e58:	02bf7c0d 	addi.w	$r13,$r0,-33(0xfdf)
1c002e5c:	0014b5cd 	and	$r13,$r14,$r13
1c002e60:	2980018d 	st.w	$r13,$r12,0
1c002e64:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002e68:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c002e6c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e70:	00150184 	move	$r4,$r12
1c002e74:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c002e78:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c002e7c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c002e80:	4c000020 	jirl	$r0,$r1,0

1c002e84 <CLOCK_StructInit>:
CLOCK_StructInit():
1c002e84:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c002e88:	29807076 	st.w	$r22,$r3,28(0x1c)
1c002e8c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c002e90:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c002e94:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002e98:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c002e9c:	2980018d 	st.w	$r13,$r12,0
1c002ea0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ea4:	0282000d 	addi.w	$r13,$r0,128(0x80)
1c002ea8:	2980118d 	st.w	$r13,$r12,4(0x4)
1c002eac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002eb0:	0280800d 	addi.w	$r13,$r0,32(0x20)
1c002eb4:	2980218d 	st.w	$r13,$r12,8(0x8)
1c002eb8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ebc:	29803180 	st.w	$r0,$r12,12(0xc)
1c002ec0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ec4:	29804180 	st.w	$r0,$r12,16(0x10)
1c002ec8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ecc:	29805180 	st.w	$r0,$r12,20(0x14)
1c002ed0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002ed4:	29806180 	st.w	$r0,$r12,24(0x18)
1c002ed8:	03400000 	andi	$r0,$r0,0x0
1c002edc:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c002ee0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c002ee4:	4c000020 	jirl	$r0,$r1,0

1c002ee8 <CLOCK_Init>:
CLOCK_Init():
1c002ee8:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c002eec:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c002ef0:	2980a076 	st.w	$r22,$r3,40(0x28)
1c002ef4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c002ef8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c002efc:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c002f00:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f04:	2880018e 	ld.w	$r14,$r12,0
1c002f08:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f0c:	02b3fc0d 	addi.w	$r13,$r0,-769(0xcff)
1c002f10:	0014b5cd 	and	$r13,$r14,$r13
1c002f14:	2980018d 	st.w	$r13,$r12,0
1c002f18:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f1c:	2880018e 	ld.w	$r14,$r12,0
1c002f20:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f24:	2880418d 	ld.w	$r13,$r12,16(0x10)
1c002f28:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f2c:	001535cd 	or	$r13,$r14,$r13
1c002f30:	2980018d 	st.w	$r13,$r12,0
1c002f34:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f38:	2880018e 	ld.w	$r14,$r12,0
1c002f3c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f40:	02bfbc0d 	addi.w	$r13,$r0,-17(0xfef)
1c002f44:	0014b5cd 	and	$r13,$r14,$r13
1c002f48:	2980018d 	st.w	$r13,$r12,0
1c002f4c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f50:	2880018e 	ld.w	$r14,$r12,0
1c002f54:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f58:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c002f5c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f60:	001535cd 	or	$r13,$r14,$r13
1c002f64:	2980018d 	st.w	$r13,$r12,0
1c002f68:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f6c:	2880018e 	ld.w	$r14,$r12,0
1c002f70:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f74:	15ffffed 	lu12i.w	$r13,-1(0xfffff)
1c002f78:	039ffdad 	ori	$r13,$r13,0x7ff
1c002f7c:	0014b5cd 	and	$r13,$r14,$r13
1c002f80:	2980018d 	st.w	$r13,$r12,0
1c002f84:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f88:	2880018e 	ld.w	$r14,$r12,0
1c002f8c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002f90:	2880518d 	ld.w	$r13,$r12,20(0x14)
1c002f94:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c002f98:	001535cd 	or	$r13,$r14,$r13
1c002f9c:	2980018d 	st.w	$r13,$r12,0
1c002fa0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fa4:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c002fa8:	00150184 	move	$r4,$r12
1c002fac:	57fdbfff 	bl	-580(0xffffdbc) # 1c002d68 <CLOCK_HSEConfig>
1c002fb0:	0015008d 	move	$r13,$r4
1c002fb4:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002fb8:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002fc4 <CLOCK_Init+0xdc>
1c002fbc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002fc0:	50015000 	b	336(0x150) # 1c003110 <CLOCK_Init+0x228>
1c002fc4:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fc8:	2880218c 	ld.w	$r12,$r12,8(0x8)
1c002fcc:	00150184 	move	$r4,$r12
1c002fd0:	57fe4fff 	bl	-436(0xffffe4c) # 1c002e1c <CLOCK_LSEConfig>
1c002fd4:	0015008d 	move	$r13,$r4
1c002fd8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c002fdc:	58000dac 	beq	$r13,$r12,12(0xc) # 1c002fe8 <CLOCK_Init+0x100>
1c002fe0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c002fe4:	50012c00 	b	300(0x12c) # 1c003110 <CLOCK_Init+0x228>
1c002fe8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002fec:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c002ff0:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c002ff4:	5800fdac 	beq	$r13,$r12,252(0xfc) # 1c0030f0 <CLOCK_Init+0x208>
1c002ff8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c002ffc:	2880518c 	ld.w	$r12,$r12,20(0x14)
1c003000:	4000a180 	beqz	$r12,160(0xa0) # 1c0030a0 <CLOCK_Init+0x1b8>
1c003004:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003008:	2880018e 	ld.w	$r14,$r12,0
1c00300c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003010:	15efffed 	lu12i.w	$r13,-32769(0xf7fff)
1c003014:	03bffdad 	ori	$r13,$r13,0xfff
1c003018:	0014b5cd 	and	$r13,$r14,$r13
1c00301c:	2980018d 	st.w	$r13,$r12,0
1c003020:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003024:	2880018e 	ld.w	$r14,$r12,0
1c003028:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00302c:	2880618d 	ld.w	$r13,$r12,24(0x18)
1c003030:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003034:	001535cd 	or	$r13,$r14,$r13
1c003038:	2980018d 	st.w	$r13,$r12,0
1c00303c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c003040:	0386c18c 	ori	$r12,$r12,0x1b0
1c003044:	2880018c 	ld.w	$r12,$r12,0
1c003048:	40004180 	beqz	$r12,64(0x40) # 1c003088 <CLOCK_Init+0x1a0>
1c00304c:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c003050:	0386c18c 	ori	$r12,$r12,0x1b0
1c003054:	2880018c 	ld.w	$r12,$r12,0
1c003058:	0040898e 	slli.w	$r14,$r12,0x2
1c00305c:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c003060:	002031cd 	div.w	$r13,$r14,$r12
1c003064:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00306c <CLOCK_Init+0x184>
1c003068:	002a0007 	break	0x7
1c00306c:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c003070:	001c31ac 	mul.w	$r12,$r13,$r12
1c003074:	0015018d 	move	$r13,$r12
1c003078:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c00307c:	02bf018c 	addi.w	$r12,$r12,-64(0xfc0)
1c003080:	2980018d 	st.w	$r13,$r12,0
1c003084:	50008000 	b	128(0x80) # 1c003104 <CLOCK_Init+0x21c>
1c003088:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c00308c:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c003090:	1401458d 	lu12i.w	$r13,2604(0xa2c)
1c003094:	038fe1ad 	ori	$r13,$r13,0x3f8
1c003098:	2980018d 	st.w	$r13,$r12,0
1c00309c:	50006800 	b	104(0x68) # 1c003104 <CLOCK_Init+0x21c>
1c0030a0:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c0030a4:	0386c18c 	ori	$r12,$r12,0x1b0
1c0030a8:	2880018c 	ld.w	$r12,$r12,0
1c0030ac:	40002d80 	beqz	$r12,44(0x2c) # 1c0030d8 <CLOCK_Init+0x1f0>
1c0030b0:	157e040c 	lu12i.w	$r12,-266208(0xbf020)
1c0030b4:	0386c18c 	ori	$r12,$r12,0x1b0
1c0030b8:	2880018d 	ld.w	$r13,$r12,0
1c0030bc:	028fa00c 	addi.w	$r12,$r0,1000(0x3e8)
1c0030c0:	001c31ac 	mul.w	$r12,$r13,$r12
1c0030c4:	0015018d 	move	$r13,$r12
1c0030c8:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030cc:	02bdc18c 	addi.w	$r12,$r12,-144(0xf70)
1c0030d0:	2980018d 	st.w	$r13,$r12,0
1c0030d4:	50003000 	b	48(0x30) # 1c003104 <CLOCK_Init+0x21c>
1c0030d8:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030dc:	02bd818c 	addi.w	$r12,$r12,-160(0xf60)
1c0030e0:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0030e4:	038801ad 	ori	$r13,$r13,0x200
1c0030e8:	2980018d 	st.w	$r13,$r12,0
1c0030ec:	50001800 	b	24(0x18) # 1c003104 <CLOCK_Init+0x21c>
1c0030f0:	1cc7ffcc 	pcaddu12i	$r12,409598(0x63ffe)
1c0030f4:	02bd218c 	addi.w	$r12,$r12,-184(0xf48)
1c0030f8:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c0030fc:	038801ad 	ori	$r13,$r13,0x200
1c003100:	2980018d 	st.w	$r13,$r12,0
1c003104:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003108:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00310c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003110:	00150184 	move	$r4,$r12
1c003114:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003118:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00311c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003120:	4c000020 	jirl	$r0,$r1,0

1c003124 <SystemClockInit>:
SystemClockInit():
1c003124:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003128:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c00312c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003130:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003134:	29bf52c0 	st.w	$r0,$r22,-44(0xfd4)
1c003138:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c00313c:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c003140:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c003144:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c003148:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c00314c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003150:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003154:	00150184 	move	$r4,$r12
1c003158:	57fd2fff 	bl	-724(0xffffd2c) # 1c002e84 <CLOCK_StructInit>
1c00315c:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c003160:	29bf52cc 	st.w	$r12,$r22,-44(0xfd4)
1c003164:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c003168:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c00316c:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c003170:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c003174:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c003178:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c00317c:	1410000c 	lu12i.w	$r12,32768(0x8000)
1c003180:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003184:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003188:	00150184 	move	$r4,$r12
1c00318c:	57fd5fff 	bl	-676(0xffffd5c) # 1c002ee8 <CLOCK_Init>
1c003190:	0015008d 	move	$r13,$r4
1c003194:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003198:	58000dac 	beq	$r13,$r12,12(0xc) # 1c0031a4 <SystemClockInit+0x80>
1c00319c:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c0031a0:	50000800 	b	8(0x8) # 1c0031a8 <SystemClockInit+0x84>
1c0031a4:	0015000c 	move	$r12,$r0
1c0031a8:	00150184 	move	$r4,$r12
1c0031ac:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0031b0:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0031b4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0031b8:	4c000020 	jirl	$r0,$r1,0

1c0031bc <DisableInt>:
DisableInt():
1c0031bc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0031c0:	29803076 	st.w	$r22,$r3,12(0xc)
1c0031c4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0031c8:	0380100c 	ori	$r12,$r0,0x4
1c0031cc:	04000180 	csrxchg	$r0,$r12,0x0
1c0031d0:	03400000 	andi	$r0,$r0,0x0
1c0031d4:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0031d8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0031dc:	4c000020 	jirl	$r0,$r1,0

1c0031e0 <EnableInt>:
EnableInt():
1c0031e0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0031e4:	29803076 	st.w	$r22,$r3,12(0xc)
1c0031e8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0031ec:	0380100c 	ori	$r12,$r0,0x4
1c0031f0:	0400018c 	csrxchg	$r12,$r12,0x0
1c0031f4:	03400000 	andi	$r0,$r0,0x0
1c0031f8:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0031fc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003200:	4c000020 	jirl	$r0,$r1,0

1c003204 <Set_Timer_stop>:
Set_Timer_stop():
1c003204:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003208:	29803076 	st.w	$r22,$r3,12(0xc)
1c00320c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003210:	04010420 	csrwr	$r0,0x41
1c003214:	03400000 	andi	$r0,$r0,0x0
1c003218:	28803076 	ld.w	$r22,$r3,12(0xc)
1c00321c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003220:	4c000020 	jirl	$r0,$r1,0

1c003224 <Set_Timer_clear>:
Set_Timer_clear():
1c003224:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003228:	29803076 	st.w	$r22,$r3,12(0xc)
1c00322c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003230:	0380040c 	ori	$r12,$r0,0x1
1c003234:	0401102c 	csrwr	$r12,0x44
1c003238:	03400000 	andi	$r0,$r0,0x0
1c00323c:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003240:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003244:	4c000020 	jirl	$r0,$r1,0

1c003248 <Wake_Set>:
Wake_Set():
1c003248:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00324c:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003250:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003254:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003258:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00325c:	40006980 	beqz	$r12,104(0x68) # 1c0032c4 <Wake_Set+0x7c>
1c003260:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003264:	0040a18c 	slli.w	$r12,$r12,0x8
1c003268:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00326c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c003270:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003274:	0380218c 	ori	$r12,$r12,0x8
1c003278:	2880018d 	ld.w	$r13,$r12,0
1c00327c:	14001fec 	lu12i.w	$r12,255(0xff)
1c003280:	03bffd8c 	ori	$r12,$r12,0xfff
1c003284:	0014b1ac 	and	$r12,$r13,$r12
1c003288:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00328c:	001031ac 	add.w	$r12,$r13,$r12
1c003290:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c003294:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003298:	0380318c 	ori	$r12,$r12,0xc
1c00329c:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0032a0:	2980018d 	st.w	$r13,$r12,0
1c0032a4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032a8:	0380118c 	ori	$r12,$r12,0x4
1c0032ac:	2880018d 	ld.w	$r13,$r12,0
1c0032b0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032b4:	0380118c 	ori	$r12,$r12,0x4
1c0032b8:	038601ad 	ori	$r13,$r13,0x180
1c0032bc:	2980018d 	st.w	$r13,$r12,0
1c0032c0:	50002400 	b	36(0x24) # 1c0032e4 <Wake_Set+0x9c>
1c0032c4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032c8:	0380118c 	ori	$r12,$r12,0x4
1c0032cc:	2880018e 	ld.w	$r14,$r12,0
1c0032d0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0032d4:	0380118c 	ori	$r12,$r12,0x4
1c0032d8:	02b9fc0d 	addi.w	$r13,$r0,-385(0xe7f)
1c0032dc:	0014b5cd 	and	$r13,$r14,$r13
1c0032e0:	2980018d 	st.w	$r13,$r12,0
1c0032e4:	03400000 	andi	$r0,$r0,0x0
1c0032e8:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c0032ec:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0032f0:	4c000020 	jirl	$r0,$r1,0

1c0032f4 <PMU_GetRstRrc>:
PMU_GetRstRrc():
1c0032f4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0032f8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0032fc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003300:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003304:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003308:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c00330c:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c003310:	0014b1ac 	and	$r12,$r13,$r12
1c003314:	44000d80 	bnez	$r12,12(0xc) # 1c003320 <PMU_GetRstRrc+0x2c>
1c003318:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00331c:	50003000 	b	48(0x30) # 1c00334c <PMU_GetRstRrc+0x58>
1c003320:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003324:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003328:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c00332c:	0014b1ad 	and	$r13,$r13,$r12
1c003330:	1418000c 	lu12i.w	$r12,49152(0xc000)
1c003334:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c003344 <PMU_GetRstRrc+0x50>
1c003338:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c00333c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003340:	50000c00 	b	12(0xc) # 1c00334c <PMU_GetRstRrc+0x58>
1c003344:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003348:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00334c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003350:	00150184 	move	$r4,$r12
1c003354:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003358:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00335c:	4c000020 	jirl	$r0,$r1,0

1c003360 <PMU_GetBootSpiStatus>:
PMU_GetBootSpiStatus():
1c003360:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003364:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003368:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00336c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003370:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c003374:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003378:	0380198c 	ori	$r12,$r12,0x6
1c00337c:	2a00018c 	ld.bu	$r12,$r12,0
1c003380:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c003384:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c003388:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00338c:	0340058c 	andi	$r12,$r12,0x1
1c003390:	40000d80 	beqz	$r12,12(0xc) # 1c00339c <PMU_GetBootSpiStatus+0x3c>
1c003394:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003398:	50000800 	b	8(0x8) # 1c0033a0 <PMU_GetBootSpiStatus+0x40>
1c00339c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0033a0:	00150184 	move	$r4,$r12
1c0033a4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0033a8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0033ac:	4c000020 	jirl	$r0,$r1,0

1c0033b0 <ls1x_logo>:
ls1x_logo():
1c0033b0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0033b4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0033b8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0033bc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0033c0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033c4:	02bfd084 	addi.w	$r4,$r4,-12(0xff4)
1c0033c8:	57e7cfff 	bl	-6196(0xfffe7cc) # 1c001b94 <myprintf>
1c0033cc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033d0:	02bfb084 	addi.w	$r4,$r4,-20(0xfec)
1c0033d4:	57e7c3ff 	bl	-6208(0xfffe7c0) # 1c001b94 <myprintf>
1c0033d8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033dc:	02811084 	addi.w	$r4,$r4,68(0x44)
1c0033e0:	57e7b7ff 	bl	-6220(0xfffe7b4) # 1c001b94 <myprintf>
1c0033e4:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033e8:	02827084 	addi.w	$r4,$r4,156(0x9c)
1c0033ec:	57e7abff 	bl	-6232(0xfffe7a8) # 1c001b94 <myprintf>
1c0033f0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0033f4:	0283d084 	addi.w	$r4,$r4,244(0xf4)
1c0033f8:	57e79fff 	bl	-6244(0xfffe79c) # 1c001b94 <myprintf>
1c0033fc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003400:	02853084 	addi.w	$r4,$r4,332(0x14c)
1c003404:	57e793ff 	bl	-6256(0xfffe790) # 1c001b94 <myprintf>
1c003408:	1c000084 	pcaddu12i	$r4,4(0x4)
1c00340c:	02869084 	addi.w	$r4,$r4,420(0x1a4)
1c003410:	57e787ff 	bl	-6268(0xfffe784) # 1c001b94 <myprintf>
1c003414:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003418:	0287f084 	addi.w	$r4,$r4,508(0x1fc)
1c00341c:	57e77bff 	bl	-6280(0xfffe778) # 1c001b94 <myprintf>
1c003420:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003424:	02895084 	addi.w	$r4,$r4,596(0x254)
1c003428:	57e76fff 	bl	-6292(0xfffe76c) # 1c001b94 <myprintf>
1c00342c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003430:	028ab084 	addi.w	$r4,$r4,684(0x2ac)
1c003434:	57e763ff 	bl	-6304(0xfffe760) # 1c001b94 <myprintf>
1c003438:	03400000 	andi	$r0,$r0,0x0
1c00343c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003440:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003444:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003448:	4c000020 	jirl	$r0,$r1,0

1c00344c <get_count>:
get_count():
1c00344c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003450:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003454:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003458:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00345c:	0000600c 	rdtimel.w	$r12,$r0
1c003460:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003464:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003468:	00150184 	move	$r4,$r12
1c00346c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003470:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003474:	4c000020 	jirl	$r0,$r1,0

1c003478 <open_count>:
open_count():
1c003478:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00347c:	29803076 	st.w	$r22,$r3,12(0xc)
1c003480:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003484:	0380400c 	ori	$r12,$r0,0x10
1c003488:	0402bd80 	csrxchg	$r0,$r12,0xaf
1c00348c:	03400000 	andi	$r0,$r0,0x0
1c003490:	28803076 	ld.w	$r22,$r3,12(0xc)
1c003494:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003498:	4c000020 	jirl	$r0,$r1,0

1c00349c <start_count>:
start_count():
1c00349c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0034a0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0034a4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0034a8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0034ac:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0034b0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034b4:	29800180 	st.w	$r0,$r12,0
1c0034b8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034bc:	29801180 	st.w	$r0,$r12,4(0x4)
1c0034c0:	57ff8fff 	bl	-116(0xfffff8c) # 1c00344c <get_count>
1c0034c4:	0015008d 	move	$r13,$r4
1c0034c8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0034cc:	2980018d 	st.w	$r13,$r12,0
1c0034d0:	03400000 	andi	$r0,$r0,0x0
1c0034d4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0034d8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0034dc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0034e0:	4c000020 	jirl	$r0,$r1,0

1c0034e4 <stop_count>:
stop_count():
1c0034e4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0034e8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0034ec:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0034f0:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0034f4:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0034f8:	57ff57ff 	bl	-172(0xfffff54) # 1c00344c <get_count>
1c0034fc:	0015008d 	move	$r13,$r4
1c003500:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003504:	2980118d 	st.w	$r13,$r12,4(0x4)
1c003508:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00350c:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003510:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003514:	2880018c 	ld.w	$r12,$r12,0
1c003518:	68001dac 	bltu	$r13,$r12,28(0x1c) # 1c003534 <stop_count+0x50>
1c00351c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003520:	2880118d 	ld.w	$r13,$r12,4(0x4)
1c003524:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003528:	2880018c 	ld.w	$r12,$r12,0
1c00352c:	001131ac 	sub.w	$r12,$r13,$r12
1c003530:	50002800 	b	40(0x28) # 1c003558 <stop_count+0x74>
1c003534:	02bffc0c 	addi.w	$r12,$r0,-1(0xfff)
1c003538:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00353c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003540:	2880018c 	ld.w	$r12,$r12,0
1c003544:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003548:	001131ad 	sub.w	$r13,$r13,$r12
1c00354c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003550:	2880118c 	ld.w	$r12,$r12,4(0x4)
1c003554:	001031ac 	add.w	$r12,$r13,$r12
1c003558:	00150184 	move	$r4,$r12
1c00355c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003560:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003564:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003568:	4c000020 	jirl	$r0,$r1,0

1c00356c <delay_cycle>:
delay_cycle():
1c00356c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003570:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003574:	2980a076 	st.w	$r22,$r3,40(0x28)
1c003578:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00357c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003580:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003584:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c003588:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c00358c:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c003590:	00150184 	move	$r4,$r12
1c003594:	57ff0bff 	bl	-248(0xfffff08) # 1c00349c <start_count>
1c003598:	50001400 	b	20(0x14) # 1c0035ac <delay_cycle+0x40>
1c00359c:	02bf92cc 	addi.w	$r12,$r22,-28(0xfe4)
1c0035a0:	00150184 	move	$r4,$r12
1c0035a4:	57ff43ff 	bl	-192(0xfffff40) # 1c0034e4 <stop_count>
1c0035a8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0035ac:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0035b0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0035b4:	6bffe9ac 	bltu	$r13,$r12,-24(0x3ffe8) # 1c00359c <delay_cycle+0x30>
1c0035b8:	03400000 	andi	$r0,$r0,0x0
1c0035bc:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0035c0:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0035c4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0035c8:	4c000020 	jirl	$r0,$r1,0

1c0035cc <delay_us>:
delay_us():
1c0035cc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0035d0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0035d4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0035d8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0035dc:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0035e0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0035e4:	00408d8c 	slli.w	$r12,$r12,0x3
1c0035e8:	00150184 	move	$r4,$r12
1c0035ec:	57ff83ff 	bl	-128(0xfffff80) # 1c00356c <delay_cycle>
1c0035f0:	03400000 	andi	$r0,$r0,0x0
1c0035f4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0035f8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0035fc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003600:	4c000020 	jirl	$r0,$r1,0

1c003604 <delay_ms>:
delay_ms():
1c003604:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003608:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00360c:	29806076 	st.w	$r22,$r3,24(0x18)
1c003610:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003614:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003618:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00361c:	1400002c 	lu12i.w	$r12,1(0x1)
1c003620:	03bd018c 	ori	$r12,$r12,0xf40
1c003624:	001c31ac 	mul.w	$r12,$r13,$r12
1c003628:	00150184 	move	$r4,$r12
1c00362c:	57ff43ff 	bl	-192(0xfffff40) # 1c00356c <delay_cycle>
1c003630:	03400000 	andi	$r0,$r0,0x0
1c003634:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003638:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00363c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003640:	4c000020 	jirl	$r0,$r1,0

1c003644 <memset>:
memset():
1c003644:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003648:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c00364c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003650:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003654:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c003658:	29bf52c6 	st.w	$r6,$r22,-44(0xfd4)
1c00365c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003660:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003664:	50001c00 	b	28(0x1c) # 1c003680 <memset+0x3c>
1c003668:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00366c:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c003670:	29bfb2cd 	st.w	$r13,$r22,-20(0xfec)
1c003674:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c003678:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c00367c:	2900018d 	st.b	$r13,$r12,0
1c003680:	28bf52cc 	ld.w	$r12,$r22,-44(0xfd4)
1c003684:	02bffd8d 	addi.w	$r13,$r12,-1(0xfff)
1c003688:	29bf52cd 	st.w	$r13,$r22,-44(0xfd4)
1c00368c:	47ffdd9f 	bnez	$r12,-36(0x7fffdc) # 1c003668 <memset+0x24>
1c003690:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003694:	00150184 	move	$r4,$r12
1c003698:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c00369c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0036a0:	4c000020 	jirl	$r0,$r1,0

1c0036a4 <strcpy>:
strcpy():
1c0036a4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0036a8:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c0036ac:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0036b0:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0036b4:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0036b8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0036bc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0036c0:	03400000 	andi	$r0,$r0,0x0
1c0036c4:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0036c8:	028005ac 	addi.w	$r12,$r13,1(0x1)
1c0036cc:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c0036d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0036d4:	0280058e 	addi.w	$r14,$r12,1(0x1)
1c0036d8:	29bf72ce 	st.w	$r14,$r22,-36(0xfdc)
1c0036dc:	280001ad 	ld.b	$r13,$r13,0
1c0036e0:	2900018d 	st.b	$r13,$r12,0
1c0036e4:	2800018c 	ld.b	$r12,$r12,0
1c0036e8:	47ffdd9f 	bnez	$r12,-36(0x7fffdc) # 1c0036c4 <strcpy+0x20>
1c0036ec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0036f0:	00150184 	move	$r4,$r12
1c0036f4:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c0036f8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0036fc:	4c000020 	jirl	$r0,$r1,0

1c003700 <strlen>:
strlen():
1c003700:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003704:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003708:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00370c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003710:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003714:	50001000 	b	16(0x10) # 1c003724 <strlen+0x24>
1c003718:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00371c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003720:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003724:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003728:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c00372c:	29bf72cd 	st.w	$r13,$r22,-36(0xfdc)
1c003730:	2800018c 	ld.b	$r12,$r12,0
1c003734:	47ffe59f 	bnez	$r12,-28(0x7fffe4) # 1c003718 <strlen+0x18>
1c003738:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00373c:	00150184 	move	$r4,$r12
1c003740:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003744:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003748:	4c000020 	jirl	$r0,$r1,0

1c00374c <EXTI_ClearITPendingBit>:
EXTI_ClearITPendingBit():
1c00374c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003750:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003754:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003758:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00375c:	29bfa2c5 	st.w	$r5,$r22,-24(0xfe8)
1c003760:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003764:	2880318d 	ld.w	$r13,$r12,12(0xc)
1c003768:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c00376c:	001531ad 	or	$r13,$r13,$r12
1c003770:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003774:	2980318d 	st.w	$r13,$r12,12(0xc)
1c003778:	03400000 	andi	$r0,$r0,0x0
1c00377c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003780:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003784:	4c000020 	jirl	$r0,$r1,0

1c003788 <WDG_getOddValue>:
WDG_getOddValue():
1c003788:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00378c:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003790:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003794:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003798:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c00379c:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c0037a0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0037a4:	50003800 	b	56(0x38) # 1c0037dc <WDG_getOddValue+0x54>
1c0037a8:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c0037ac:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0037b0:	001731ac 	sll.w	$r12,$r13,$r12
1c0037b4:	0015018d 	move	$r13,$r12
1c0037b8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0037bc:	0014b1ac 	and	$r12,$r13,$r12
1c0037c0:	40001180 	beqz	$r12,16(0x10) # 1c0037d0 <WDG_getOddValue+0x48>
1c0037c4:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0037c8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0037cc:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0037d0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0037d4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0037d8:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0037dc:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0037e0:	0280380c 	addi.w	$r12,$r0,14(0xe)
1c0037e4:	67ffc58d 	bge	$r12,$r13,-60(0x3ffc4) # 1c0037a8 <WDG_getOddValue+0x20>
1c0037e8:	28bfa2cc 	ld.w	$r12,$r22,-24(0xfe8)
1c0037ec:	0340058c 	andi	$r12,$r12,0x1
1c0037f0:	44000d80 	bnez	$r12,12(0xc) # 1c0037fc <WDG_getOddValue+0x74>
1c0037f4:	1400010c 	lu12i.w	$r12,8(0x8)
1c0037f8:	50000800 	b	8(0x8) # 1c003800 <WDG_getOddValue+0x78>
1c0037fc:	0015000c 	move	$r12,$r0
1c003800:	00150184 	move	$r4,$r12
1c003804:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003808:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00380c:	4c000020 	jirl	$r0,$r1,0

1c003810 <WDG_SetWatchDog>:
WDG_SetWatchDog():
1c003810:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003814:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003818:	29806076 	st.w	$r22,$r3,24(0x18)
1c00381c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003820:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003824:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003828:	140000ec 	lu12i.w	$r12,7(0x7)
1c00382c:	03bffd8c 	ori	$r12,$r12,0xfff
1c003830:	0014b1ac 	and	$r12,$r13,$r12
1c003834:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003838:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c00383c:	57ff4fff 	bl	-180(0xfffff4c) # 1c003788 <WDG_getOddValue>
1c003840:	0015008c 	move	$r12,$r4
1c003844:	0015018d 	move	$r13,$r12
1c003848:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00384c:	0015358c 	or	$r12,$r12,$r13
1c003850:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003854:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003858:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c00385c:	0396a9ad 	ori	$r13,$r13,0x5aa
1c003860:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c003864:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003868:	0014300c 	nor	$r12,$r0,$r12
1c00386c:	0040c18c 	slli.w	$r12,$r12,0x10
1c003870:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003874:	001531ac 	or	$r12,$r13,$r12
1c003878:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c00387c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003880:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003884:	2980c18d 	st.w	$r13,$r12,48(0x30)
1c003888:	03400000 	andi	$r0,$r0,0x0
1c00388c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003890:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003894:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003898:	4c000020 	jirl	$r0,$r1,0

1c00389c <WDG_DogFeed>:
WDG_DogFeed():
1c00389c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038a0:	29803076 	st.w	$r22,$r3,12(0xc)
1c0038a4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0038a8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0038ac:	154ab4ad 	lu12i.w	$r13,-371291(0xa55a5)
1c0038b0:	0396a9ad 	ori	$r13,$r13,0x5aa
1c0038b4:	2980d18d 	st.w	$r13,$r12,52(0x34)
1c0038b8:	03400000 	andi	$r0,$r0,0x0
1c0038bc:	28803076 	ld.w	$r22,$r3,12(0xc)
1c0038c0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0038c4:	4c000020 	jirl	$r0,$r1,0

1c0038c8 <WdgInit>:
WdgInit():
1c0038c8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0038cc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0038d0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0038d4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0038d8:	150000ec 	lu12i.w	$r12,-524281(0x80007)
1c0038dc:	03bffd84 	ori	$r4,$r12,0xfff
1c0038e0:	57ff33ff 	bl	-208(0xfffff30) # 1c003810 <WDG_SetWatchDog>
1c0038e4:	03400000 	andi	$r0,$r0,0x0
1c0038e8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0038ec:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0038f0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0038f4:	4c000020 	jirl	$r0,$r1,0

1c0038f8 <TOUCH_GetBaseVal>:
TOUCH_GetBaseVal():
1c0038f8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0038fc:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003900:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003904:	0015008c 	move	$r12,$r4
1c003908:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c00390c:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c003910:	0040898c 	slli.w	$r12,$r12,0x2
1c003914:	0015018d 	move	$r13,$r12
1c003918:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c00391c:	0381018c 	ori	$r12,$r12,0x40
1c003920:	001031ac 	add.w	$r12,$r13,$r12
1c003924:	2880018c 	ld.w	$r12,$r12,0
1c003928:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c00392c:	037ffd8c 	andi	$r12,$r12,0xfff
1c003930:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003934:	00150184 	move	$r4,$r12
1c003938:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c00393c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003940:	4c000020 	jirl	$r0,$r1,0

1c003944 <TOUCH_GetCountValue>:
TOUCH_GetCountValue():
1c003944:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003948:	29807076 	st.w	$r22,$r3,28(0x1c)
1c00394c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003950:	0015008c 	move	$r12,$r4
1c003954:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c003958:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c00395c:	0040898c 	slli.w	$r12,$r12,0x2
1c003960:	0015018d 	move	$r13,$r12
1c003964:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c003968:	0382018c 	ori	$r12,$r12,0x80
1c00396c:	001031ac 	add.w	$r12,$r13,$r12
1c003970:	2880018c 	ld.w	$r12,$r12,0
1c003974:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003978:	037ffd8c 	andi	$r12,$r12,0xfff
1c00397c:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003980:	00150184 	move	$r4,$r12
1c003984:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003988:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00398c:	4c000020 	jirl	$r0,$r1,0

1c003990 <Printf_KeyChannel>:
Printf_KeyChannel():
1c003990:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003994:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c003998:	2980a076 	st.w	$r22,$r3,40(0x28)
1c00399c:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0039a0:	0015008c 	move	$r12,$r4
1c0039a4:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0039a8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0039ac:	50003400 	b	52(0x34) # 1c0039e0 <Printf_KeyChannel+0x50>
1c0039b0:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c0039b4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0039b8:	001831ac 	sra.w	$r12,$r13,$r12
1c0039bc:	0340058c 	andi	$r12,$r12,0x1
1c0039c0:	40001580 	beqz	$r12,20(0x14) # 1c0039d4 <Printf_KeyChannel+0x44>
1c0039c4:	28bfb2c5 	ld.w	$r5,$r22,-20(0xfec)
1c0039c8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0039cc:	02b5d084 	addi.w	$r4,$r4,-652(0xd74)
1c0039d0:	57e1c7ff 	bl	-7740(0xfffe1c4) # 1c001b94 <myprintf>
1c0039d4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0039d8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0039dc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0039e0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c0039e4:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c0039e8:	6fffc98d 	bgeu	$r12,$r13,-56(0x3ffc8) # 1c0039b0 <Printf_KeyChannel+0x20>
1c0039ec:	1c000084 	pcaddu12i	$r4,4(0x4)
1c0039f0:	02b55084 	addi.w	$r4,$r4,-684(0xd54)
1c0039f4:	57e1a3ff 	bl	-7776(0xfffe1a0) # 1c001b94 <myprintf>
1c0039f8:	03400000 	andi	$r0,$r0,0x0
1c0039fc:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c003a00:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c003a04:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003a08:	4c000020 	jirl	$r0,$r1,0

1c003a0c <Printf_KeyType>:
Printf_KeyType():
1c003a0c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003a10:	29807061 	st.w	$r1,$r3,28(0x1c)
1c003a14:	29806076 	st.w	$r22,$r3,24(0x18)
1c003a18:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003a1c:	0015008c 	move	$r12,$r4
1c003a20:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c003a24:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003a28:	0340058c 	andi	$r12,$r12,0x1
1c003a2c:	40001180 	beqz	$r12,16(0x10) # 1c003a3c <Printf_KeyType+0x30>
1c003a30:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003a34:	02b45084 	addi.w	$r4,$r4,-748(0xd14)
1c003a38:	57e15fff 	bl	-7844(0xfffe15c) # 1c001b94 <myprintf>
1c003a3c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003a40:	0340098c 	andi	$r12,$r12,0x2
1c003a44:	40001180 	beqz	$r12,16(0x10) # 1c003a54 <Printf_KeyType+0x48>
1c003a48:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003a4c:	02b41084 	addi.w	$r4,$r4,-764(0xd04)
1c003a50:	57e147ff 	bl	-7868(0xfffe144) # 1c001b94 <myprintf>
1c003a54:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003a58:	0340118c 	andi	$r12,$r12,0x4
1c003a5c:	40001180 	beqz	$r12,16(0x10) # 1c003a6c <Printf_KeyType+0x60>
1c003a60:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003a64:	02b3d084 	addi.w	$r4,$r4,-780(0xcf4)
1c003a68:	57e12fff 	bl	-7892(0xfffe12c) # 1c001b94 <myprintf>
1c003a6c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c003a70:	0340218c 	andi	$r12,$r12,0x8
1c003a74:	40001180 	beqz	$r12,16(0x10) # 1c003a84 <Printf_KeyType+0x78>
1c003a78:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003a7c:	02b3a084 	addi.w	$r4,$r4,-792(0xce8)
1c003a80:	57e117ff 	bl	-7916(0xfffe114) # 1c001b94 <myprintf>
1c003a84:	03400000 	andi	$r0,$r0,0x0
1c003a88:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c003a8c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c003a90:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003a94:	4c000020 	jirl	$r0,$r1,0

1c003a98 <Printf_KeyVal>:
Printf_KeyVal():
1c003a98:	02bd4063 	addi.w	$r3,$r3,-176(0xf50)
1c003a9c:	2982b061 	st.w	$r1,$r3,172(0xac)
1c003aa0:	2982a076 	st.w	$r22,$r3,168(0xa8)
1c003aa4:	0282c076 	addi.w	$r22,$r3,176(0xb0)
1c003aa8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003aac:	5000d800 	b	216(0xd8) # 1c003b84 <Printf_KeyVal+0xec>
1c003ab0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ab4:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003ab8:	00150184 	move	$r4,$r12
1c003abc:	57fe8bff 	bl	-376(0xffffe88) # 1c003944 <TOUCH_GetCountValue>
1c003ac0:	0015008c 	move	$r12,$r4
1c003ac4:	0015018d 	move	$r13,$r12
1c003ac8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003acc:	0040898c 	slli.w	$r12,$r12,0x2
1c003ad0:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003ad4:	001031cc 	add.w	$r12,$r14,$r12
1c003ad8:	29bdb18d 	st.w	$r13,$r12,-148(0xf6c)
1c003adc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ae0:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c003ae4:	00150184 	move	$r4,$r12
1c003ae8:	57fe13ff 	bl	-496(0xffffe10) # 1c0038f8 <TOUCH_GetBaseVal>
1c003aec:	0015008c 	move	$r12,$r4
1c003af0:	0015018d 	move	$r13,$r12
1c003af4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003af8:	0040898c 	slli.w	$r12,$r12,0x2
1c003afc:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003b00:	001031cc 	add.w	$r12,$r14,$r12
1c003b04:	29be718d 	st.w	$r13,$r12,-100(0xf9c)
1c003b08:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b0c:	0040898c 	slli.w	$r12,$r12,0x2
1c003b10:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003b14:	001031ac 	add.w	$r12,$r13,$r12
1c003b18:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c003b1c:	40004980 	beqz	$r12,72(0x48) # 1c003b64 <Printf_KeyVal+0xcc>
1c003b20:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b24:	0040898c 	slli.w	$r12,$r12,0x2
1c003b28:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003b2c:	001031ac 	add.w	$r12,$r13,$r12
1c003b30:	28be718d 	ld.w	$r13,$r12,-100(0xf9c)
1c003b34:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b38:	0040898c 	slli.w	$r12,$r12,0x2
1c003b3c:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003b40:	001031cc 	add.w	$r12,$r14,$r12
1c003b44:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003b48:	001131ad 	sub.w	$r13,$r13,$r12
1c003b4c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b50:	0040898c 	slli.w	$r12,$r12,0x2
1c003b54:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c003b58:	001031cc 	add.w	$r12,$r14,$r12
1c003b5c:	29bf318d 	st.w	$r13,$r12,-52(0xfcc)
1c003b60:	50001800 	b	24(0x18) # 1c003b78 <Printf_KeyVal+0xe0>
1c003b64:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b68:	0040898c 	slli.w	$r12,$r12,0x2
1c003b6c:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003b70:	001031ac 	add.w	$r12,$r13,$r12
1c003b74:	29bf3180 	st.w	$r0,$r12,-52(0xfcc)
1c003b78:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003b7c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003b80:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003b84:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003b88:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003b8c:	67ff258d 	bge	$r12,$r13,-220(0x3ff24) # 1c003ab0 <Printf_KeyVal+0x18>
1c003b90:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003b94:	02af7084 	addi.w	$r4,$r4,-1060(0xbdc)
1c003b98:	57dfffff 	bl	-8196(0xfffdffc) # 1c001b94 <myprintf>
1c003b9c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003ba0:	02afe084 	addi.w	$r4,$r4,-1032(0xbf8)
1c003ba4:	57dff3ff 	bl	-8208(0xfffdff0) # 1c001b94 <myprintf>
1c003ba8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003bac:	50003400 	b	52(0x34) # 1c003be0 <Printf_KeyVal+0x148>
1c003bb0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003bb4:	0040898c 	slli.w	$r12,$r12,0x2
1c003bb8:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003bbc:	001031ac 	add.w	$r12,$r13,$r12
1c003bc0:	28bdb18c 	ld.w	$r12,$r12,-148(0xf6c)
1c003bc4:	00150185 	move	$r5,$r12
1c003bc8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003bcc:	02af5084 	addi.w	$r4,$r4,-1068(0xbd4)
1c003bd0:	57dfc7ff 	bl	-8252(0xfffdfc4) # 1c001b94 <myprintf>
1c003bd4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003bd8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003bdc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003be0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003be4:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003be8:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c003bb0 <Printf_KeyVal+0x118>
1c003bec:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003bf0:	02aee084 	addi.w	$r4,$r4,-1096(0xbb8)
1c003bf4:	57dfa3ff 	bl	-8288(0xfffdfa0) # 1c001b94 <myprintf>
1c003bf8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003bfc:	50003400 	b	52(0x34) # 1c003c30 <Printf_KeyVal+0x198>
1c003c00:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003c04:	0040898c 	slli.w	$r12,$r12,0x2
1c003c08:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003c0c:	001031ac 	add.w	$r12,$r13,$r12
1c003c10:	28be718c 	ld.w	$r12,$r12,-100(0xf9c)
1c003c14:	00150185 	move	$r5,$r12
1c003c18:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003c1c:	02ae1084 	addi.w	$r4,$r4,-1148(0xb84)
1c003c20:	57df77ff 	bl	-8332(0xfffdf74) # 1c001b94 <myprintf>
1c003c24:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003c28:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003c2c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003c30:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003c34:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003c38:	67ffc98d 	bge	$r12,$r13,-56(0x3ffc8) # 1c003c00 <Printf_KeyVal+0x168>
1c003c3c:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003c40:	02add084 	addi.w	$r4,$r4,-1164(0xb74)
1c003c44:	57df53ff 	bl	-8368(0xfffdf50) # 1c001b94 <myprintf>
1c003c48:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003c4c:	50007400 	b	116(0x74) # 1c003cc0 <Printf_KeyVal+0x228>
1c003c50:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003c54:	0040898c 	slli.w	$r12,$r12,0x2
1c003c58:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003c5c:	001031ac 	add.w	$r12,$r13,$r12
1c003c60:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003c64:	64002d80 	bge	$r12,$r0,44(0x2c) # 1c003c90 <Printf_KeyVal+0x1f8>
1c003c68:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003c6c:	0040898c 	slli.w	$r12,$r12,0x2
1c003c70:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003c74:	001031ac 	add.w	$r12,$r13,$r12
1c003c78:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003c7c:	00150185 	move	$r5,$r12
1c003c80:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003c84:	02acf084 	addi.w	$r4,$r4,-1220(0xb3c)
1c003c88:	57df0fff 	bl	-8436(0xfffdf0c) # 1c001b94 <myprintf>
1c003c8c:	50002800 	b	40(0x28) # 1c003cb4 <Printf_KeyVal+0x21c>
1c003c90:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003c94:	0040898c 	slli.w	$r12,$r12,0x2
1c003c98:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c003c9c:	001031ac 	add.w	$r12,$r13,$r12
1c003ca0:	28bf318c 	ld.w	$r12,$r12,-52(0xfcc)
1c003ca4:	00150185 	move	$r5,$r12
1c003ca8:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003cac:	02ac7084 	addi.w	$r4,$r4,-1252(0xb1c)
1c003cb0:	57dee7ff 	bl	-8476(0xfffdee4) # 1c001b94 <myprintf>
1c003cb4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003cb8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c003cbc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003cc0:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003cc4:	02802c0c 	addi.w	$r12,$r0,11(0xb)
1c003cc8:	67ff898d 	bge	$r12,$r13,-120(0x3ff88) # 1c003c50 <Printf_KeyVal+0x1b8>
1c003ccc:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003cd0:	02a9d084 	addi.w	$r4,$r4,-1420(0xa74)
1c003cd4:	57dec3ff 	bl	-8512(0xfffdec0) # 1c001b94 <myprintf>
1c003cd8:	03400000 	andi	$r0,$r0,0x0
1c003cdc:	2882b061 	ld.w	$r1,$r3,172(0xac)
1c003ce0:	2882a076 	ld.w	$r22,$r3,168(0xa8)
1c003ce4:	0282c063 	addi.w	$r3,$r3,176(0xb0)
1c003ce8:	4c000020 	jirl	$r0,$r1,0

1c003cec <TIM_Init>:
TIM_Init():
1c003cec:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003cf0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003cf4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003cf8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003cfc:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d00:	29800180 	st.w	$r0,$r12,0
1c003d04:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d08:	0380118c 	ori	$r12,$r12,0x4
1c003d0c:	29800180 	st.w	$r0,$r12,0
1c003d10:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d14:	0380218c 	ori	$r12,$r12,0x8
1c003d18:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003d1c:	288011ad 	ld.w	$r13,$r13,4(0x4)
1c003d20:	2980018d 	st.w	$r13,$r12,0
1c003d24:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d28:	0380318c 	ori	$r12,$r12,0xc
1c003d2c:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003d30:	288021ad 	ld.w	$r13,$r13,8(0x8)
1c003d34:	2980018d 	st.w	$r13,$r12,0
1c003d38:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d3c:	2880018e 	ld.w	$r14,$r12,0
1c003d40:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003d44:	2880518d 	ld.w	$r13,$r12,20(0x14)
1c003d48:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d4c:	001535cd 	or	$r13,$r14,$r13
1c003d50:	2980018d 	st.w	$r13,$r12,0
1c003d54:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003d58:	2880518c 	ld.w	$r12,$r12,20(0x14)
1c003d5c:	40002180 	beqz	$r12,32(0x20) # 1c003d7c <TIM_Init+0x90>
1c003d60:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003d64:	2a00018c 	ld.bu	$r12,$r12,0
1c003d68:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c003d6c:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003d70:	038005ad 	ori	$r13,$r13,0x1
1c003d74:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c003d78:	2900018d 	st.b	$r13,$r12,0
1c003d7c:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d80:	2880018e 	ld.w	$r14,$r12,0
1c003d84:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003d88:	2880418d 	ld.w	$r13,$r12,16(0x10)
1c003d8c:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d90:	001535cd 	or	$r13,$r14,$r13
1c003d94:	2980018d 	st.w	$r13,$r12,0
1c003d98:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003d9c:	2880018e 	ld.w	$r14,$r12,0
1c003da0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003da4:	2880618d 	ld.w	$r13,$r12,24(0x18)
1c003da8:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003dac:	001535cd 	or	$r13,$r14,$r13
1c003db0:	2980018d 	st.w	$r13,$r12,0
1c003db4:	03400000 	andi	$r0,$r0,0x0
1c003db8:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003dbc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003dc0:	4c000020 	jirl	$r0,$r1,0

1c003dc4 <TIM_StructInit>:
TIM_StructInit():
1c003dc4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003dc8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003dcc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003dd0:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003dd4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003dd8:	1400f42d 	lu12i.w	$r13,1953(0x7a1)
1c003ddc:	038801ad 	ori	$r13,$r13,0x200
1c003de0:	2980018d 	st.w	$r13,$r12,0
1c003de4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003de8:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c003dec:	2980618d 	st.w	$r13,$r12,24(0x18)
1c003df0:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003df4:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c003df8:	2980518d 	st.w	$r13,$r12,20(0x14)
1c003dfc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e00:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c003e04:	2980418d 	st.w	$r13,$r12,16(0x10)
1c003e08:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e0c:	1400002d 	lu12i.w	$r13,1(0x1)
1c003e10:	03bcfdad 	ori	$r13,$r13,0xf3f
1c003e14:	2980118d 	st.w	$r13,$r12,4(0x4)
1c003e18:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e1c:	1400026d 	lu12i.w	$r13,19(0x13)
1c003e20:	03a201ad 	ori	$r13,$r13,0x880
1c003e24:	2980218d 	st.w	$r13,$r12,8(0x8)
1c003e28:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003e2c:	29803180 	st.w	$r0,$r12,12(0xc)
1c003e30:	03400000 	andi	$r0,$r0,0x0
1c003e34:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003e38:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003e3c:	4c000020 	jirl	$r0,$r1,0

1c003e40 <timer_init>:
timer_init():
1c003e40:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c003e44:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c003e48:	2980e076 	st.w	$r22,$r3,56(0x38)
1c003e4c:	02810076 	addi.w	$r22,$r3,64(0x40)
1c003e50:	29bf32c4 	st.w	$r4,$r22,-52(0xfcc)
1c003e54:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003e58:	00150184 	move	$r4,$r12
1c003e5c:	57ff6bff 	bl	-152(0xfffff68) # 1c003dc4 <TIM_StructInit>
1c003e60:	28bf32cd 	ld.w	$r13,$r22,-52(0xfcc)
1c003e64:	028c800c 	addi.w	$r12,$r0,800(0x320)
1c003e68:	001c31ac 	mul.w	$r12,$r13,$r12
1c003e6c:	29bf72cc 	st.w	$r12,$r22,-36(0xfdc)
1c003e70:	02bf52cc 	addi.w	$r12,$r22,-44(0xfd4)
1c003e74:	00150184 	move	$r4,$r12
1c003e78:	57fe77ff 	bl	-396(0xffffe74) # 1c003cec <TIM_Init>
1c003e7c:	03400000 	andi	$r0,$r0,0x0
1c003e80:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c003e84:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c003e88:	02810063 	addi.w	$r3,$r3,64(0x40)
1c003e8c:	4c000020 	jirl	$r0,$r1,0

1c003e90 <TIM_GetITStatus>:
TIM_GetITStatus():
1c003e90:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c003e94:	2980b076 	st.w	$r22,$r3,44(0x2c)
1c003e98:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c003e9c:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c003ea0:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003ea4:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003ea8:	2880018d 	ld.w	$r13,$r12,0
1c003eac:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c003eb0:	0014b1ac 	and	$r12,$r13,$r12
1c003eb4:	40001180 	beqz	$r12,16(0x10) # 1c003ec4 <TIM_GetITStatus+0x34>
1c003eb8:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c003ebc:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c003ec0:	50000800 	b	8(0x8) # 1c003ec8 <TIM_GetITStatus+0x38>
1c003ec4:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c003ec8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c003ecc:	00150184 	move	$r4,$r12
1c003ed0:	2880b076 	ld.w	$r22,$r3,44(0x2c)
1c003ed4:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c003ed8:	4c000020 	jirl	$r0,$r1,0

1c003edc <TIM_ClearIT>:
TIM_ClearIT():
1c003edc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c003ee0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c003ee4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c003ee8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c003eec:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003ef0:	2880018e 	ld.w	$r14,$r12,0
1c003ef4:	157fda0c 	lu12i.w	$r12,-262448(0xbfed0)
1c003ef8:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c003efc:	001535cd 	or	$r13,$r14,$r13
1c003f00:	2980018d 	st.w	$r13,$r12,0
1c003f04:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003f08:	03800d8c 	ori	$r12,$r12,0x3
1c003f0c:	2a00018c 	ld.bu	$r12,$r12,0
1c003f10:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c003f14:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c003f18:	03800d8c 	ori	$r12,$r12,0x3
1c003f1c:	038005ad 	ori	$r13,$r13,0x1
1c003f20:	006781ad 	bstrpick.w	$r13,$r13,0x7,0x0
1c003f24:	2900018d 	st.b	$r13,$r12,0
1c003f28:	03400000 	andi	$r0,$r0,0x0
1c003f2c:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c003f30:	02808063 	addi.w	$r3,$r3,32(0x20)
1c003f34:	4c000020 	jirl	$r0,$r1,0

1c003f38 <exti_gpioa0_irq_handler>:
exti_gpioa0_irq_handler():
1c003f38:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003f3c:	29803061 	st.w	$r1,$r3,12(0xc)
1c003f40:	29802076 	st.w	$r22,$r3,8(0x8)
1c003f44:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003f48:	1c000086 	pcaddu12i	$r6,4(0x4)
1c003f4c:	02a7e0c6 	addi.w	$r6,$r6,-1544(0x9f8)
1c003f50:	02805005 	addi.w	$r5,$r0,20(0x14)
1c003f54:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003f58:	02a1e084 	addi.w	$r4,$r4,-1928(0x878)
1c003f5c:	57dc3bff 	bl	-9160(0xfffdc38) # 1c001b94 <myprintf>
1c003f60:	02800405 	addi.w	$r5,$r0,1(0x1)
1c003f64:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003f68:	03808184 	ori	$r4,$r12,0x20
1c003f6c:	57f7e3ff 	bl	-2080(0xffff7e0) # 1c00374c <EXTI_ClearITPendingBit>
1c003f70:	03400000 	andi	$r0,$r0,0x0
1c003f74:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003f78:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003f7c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003f80:	4c000020 	jirl	$r0,$r1,0

1c003f84 <exti_gpioa1_irq_handler>:
exti_gpioa1_irq_handler():
1c003f84:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003f88:	29803061 	st.w	$r1,$r3,12(0xc)
1c003f8c:	29802076 	st.w	$r22,$r3,8(0x8)
1c003f90:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003f94:	1c000086 	pcaddu12i	$r6,4(0x4)
1c003f98:	02a710c6 	addi.w	$r6,$r6,-1596(0x9c4)
1c003f9c:	02806405 	addi.w	$r5,$r0,25(0x19)
1c003fa0:	1c000084 	pcaddu12i	$r4,4(0x4)
1c003fa4:	02a0b084 	addi.w	$r4,$r4,-2004(0x82c)
1c003fa8:	57dbefff 	bl	-9236(0xfffdbec) # 1c001b94 <myprintf>
1c003fac:	02800805 	addi.w	$r5,$r0,2(0x2)
1c003fb0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c003fb4:	03808184 	ori	$r4,$r12,0x20
1c003fb8:	57f797ff 	bl	-2156(0xffff794) # 1c00374c <EXTI_ClearITPendingBit>
1c003fbc:	03400000 	andi	$r0,$r0,0x0
1c003fc0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c003fc4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c003fc8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c003fcc:	4c000020 	jirl	$r0,$r1,0

1c003fd0 <exti_gpioa2_irq_handler>:
exti_gpioa2_irq_handler():
1c003fd0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c003fd4:	29803061 	st.w	$r1,$r3,12(0xc)
1c003fd8:	29802076 	st.w	$r22,$r3,8(0x8)
1c003fdc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c003fe0:	1c000086 	pcaddu12i	$r6,4(0x4)
1c003fe4:	02a640c6 	addi.w	$r6,$r6,-1648(0x990)
1c003fe8:	02807805 	addi.w	$r5,$r0,30(0x1e)
1c003fec:	1c000064 	pcaddu12i	$r4,3(0x3)
1c003ff0:	029f8084 	addi.w	$r4,$r4,2016(0x7e0)
1c003ff4:	57dba3ff 	bl	-9312(0xfffdba0) # 1c001b94 <myprintf>
1c003ff8:	02801005 	addi.w	$r5,$r0,4(0x4)
1c003ffc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004000:	03808184 	ori	$r4,$r12,0x20
1c004004:	57f74bff 	bl	-2232(0xffff748) # 1c00374c <EXTI_ClearITPendingBit>
1c004008:	03400000 	andi	$r0,$r0,0x0
1c00400c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004010:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004014:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004018:	4c000020 	jirl	$r0,$r1,0

1c00401c <exti_gpioa3_irq_handler>:
exti_gpioa3_irq_handler():
1c00401c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004020:	29803061 	st.w	$r1,$r3,12(0xc)
1c004024:	29802076 	st.w	$r22,$r3,8(0x8)
1c004028:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00402c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004030:	02a570c6 	addi.w	$r6,$r6,-1700(0x95c)
1c004034:	02808c05 	addi.w	$r5,$r0,35(0x23)
1c004038:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00403c:	029e5084 	addi.w	$r4,$r4,1940(0x794)
1c004040:	57db57ff 	bl	-9388(0xfffdb54) # 1c001b94 <myprintf>
1c004044:	02802005 	addi.w	$r5,$r0,8(0x8)
1c004048:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00404c:	03808184 	ori	$r4,$r12,0x20
1c004050:	57f6ffff 	bl	-2308(0xffff6fc) # 1c00374c <EXTI_ClearITPendingBit>
1c004054:	03400000 	andi	$r0,$r0,0x0
1c004058:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00405c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004060:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004064:	4c000020 	jirl	$r0,$r1,0

1c004068 <exti_gpioa4_irq_handler>:
exti_gpioa4_irq_handler():
1c004068:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00406c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004070:	29802076 	st.w	$r22,$r3,8(0x8)
1c004074:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004078:	1c000086 	pcaddu12i	$r6,4(0x4)
1c00407c:	02a4a0c6 	addi.w	$r6,$r6,-1752(0x928)
1c004080:	0280a005 	addi.w	$r5,$r0,40(0x28)
1c004084:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004088:	029d2084 	addi.w	$r4,$r4,1864(0x748)
1c00408c:	57db0bff 	bl	-9464(0xfffdb08) # 1c001b94 <myprintf>
1c004090:	02804005 	addi.w	$r5,$r0,16(0x10)
1c004094:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004098:	03808184 	ori	$r4,$r12,0x20
1c00409c:	57f6b3ff 	bl	-2384(0xffff6b0) # 1c00374c <EXTI_ClearITPendingBit>
1c0040a0:	03400000 	andi	$r0,$r0,0x0
1c0040a4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0040a8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0040ac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0040b0:	4c000020 	jirl	$r0,$r1,0

1c0040b4 <exti_gpioa5_irq_handler>:
exti_gpioa5_irq_handler():
1c0040b4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0040b8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0040bc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0040c0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0040c4:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0040c8:	02a3d0c6 	addi.w	$r6,$r6,-1804(0x8f4)
1c0040cc:	0280b405 	addi.w	$r5,$r0,45(0x2d)
1c0040d0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0040d4:	029bf084 	addi.w	$r4,$r4,1788(0x6fc)
1c0040d8:	57dabfff 	bl	-9540(0xfffdabc) # 1c001b94 <myprintf>
1c0040dc:	02808005 	addi.w	$r5,$r0,32(0x20)
1c0040e0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0040e4:	03808184 	ori	$r4,$r12,0x20
1c0040e8:	57f667ff 	bl	-2460(0xffff664) # 1c00374c <EXTI_ClearITPendingBit>
1c0040ec:	03400000 	andi	$r0,$r0,0x0
1c0040f0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0040f4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0040f8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0040fc:	4c000020 	jirl	$r0,$r1,0

1c004100 <exti_gpioa6_irq_handler>:
exti_gpioa6_irq_handler():
1c004100:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004104:	29803061 	st.w	$r1,$r3,12(0xc)
1c004108:	29802076 	st.w	$r22,$r3,8(0x8)
1c00410c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004110:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004114:	02a300c6 	addi.w	$r6,$r6,-1856(0x8c0)
1c004118:	0280c805 	addi.w	$r5,$r0,50(0x32)
1c00411c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004120:	029ac084 	addi.w	$r4,$r4,1712(0x6b0)
1c004124:	57da73ff 	bl	-9616(0xfffda70) # 1c001b94 <myprintf>
1c004128:	02810005 	addi.w	$r5,$r0,64(0x40)
1c00412c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004130:	03808184 	ori	$r4,$r12,0x20
1c004134:	57f61bff 	bl	-2536(0xffff618) # 1c00374c <EXTI_ClearITPendingBit>
1c004138:	03400000 	andi	$r0,$r0,0x0
1c00413c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004140:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004144:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004148:	4c000020 	jirl	$r0,$r1,0

1c00414c <exti_gpioa7_irq_handler>:
exti_gpioa7_irq_handler():
1c00414c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004150:	29803061 	st.w	$r1,$r3,12(0xc)
1c004154:	29802076 	st.w	$r22,$r3,8(0x8)
1c004158:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00415c:	1c000086 	pcaddu12i	$r6,4(0x4)
1c004160:	02a230c6 	addi.w	$r6,$r6,-1908(0x88c)
1c004164:	0280dc05 	addi.w	$r5,$r0,55(0x37)
1c004168:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00416c:	02999084 	addi.w	$r4,$r4,1636(0x664)
1c004170:	57da27ff 	bl	-9692(0xfffda24) # 1c001b94 <myprintf>
1c004174:	02820005 	addi.w	$r5,$r0,128(0x80)
1c004178:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00417c:	03808184 	ori	$r4,$r12,0x20
1c004180:	57f5cfff 	bl	-2612(0xffff5cc) # 1c00374c <EXTI_ClearITPendingBit>
1c004184:	03400000 	andi	$r0,$r0,0x0
1c004188:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00418c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004190:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004194:	4c000020 	jirl	$r0,$r1,0

1c004198 <exti_gpiob0_irq_handler>:
exti_gpiob0_irq_handler():
1c004198:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00419c:	29803061 	st.w	$r1,$r3,12(0xc)
1c0041a0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0041a4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0041a8:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0041ac:	02a160c6 	addi.w	$r6,$r6,-1960(0x858)
1c0041b0:	0280f005 	addi.w	$r5,$r0,60(0x3c)
1c0041b4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0041b8:	02986084 	addi.w	$r4,$r4,1560(0x618)
1c0041bc:	57d9dbff 	bl	-9768(0xfffd9d8) # 1c001b94 <myprintf>
1c0041c0:	02840005 	addi.w	$r5,$r0,256(0x100)
1c0041c4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0041c8:	03808184 	ori	$r4,$r12,0x20
1c0041cc:	57f583ff 	bl	-2688(0xffff580) # 1c00374c <EXTI_ClearITPendingBit>
1c0041d0:	03400000 	andi	$r0,$r0,0x0
1c0041d4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0041d8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0041dc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0041e0:	4c000020 	jirl	$r0,$r1,0

1c0041e4 <exti_gpiob1_irq_handler>:
exti_gpiob1_irq_handler():
1c0041e4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0041e8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0041ec:	29802076 	st.w	$r22,$r3,8(0x8)
1c0041f0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0041f4:	1c000086 	pcaddu12i	$r6,4(0x4)
1c0041f8:	02a090c6 	addi.w	$r6,$r6,-2012(0x824)
1c0041fc:	02810405 	addi.w	$r5,$r0,65(0x41)
1c004200:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004204:	02973084 	addi.w	$r4,$r4,1484(0x5cc)
1c004208:	57d98fff 	bl	-9844(0xfffd98c) # 1c001b94 <myprintf>
1c00420c:	02880005 	addi.w	$r5,$r0,512(0x200)
1c004210:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004214:	03808184 	ori	$r4,$r12,0x20
1c004218:	57f537ff 	bl	-2764(0xffff534) # 1c00374c <EXTI_ClearITPendingBit>
1c00421c:	03400000 	andi	$r0,$r0,0x0
1c004220:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004224:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004228:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00422c:	4c000020 	jirl	$r0,$r1,0

1c004230 <exti_gpiob2_irq_handler>:
exti_gpiob2_irq_handler():
1c004230:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004234:	29803061 	st.w	$r1,$r3,12(0xc)
1c004238:	29802076 	st.w	$r22,$r3,8(0x8)
1c00423c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004240:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004244:	029fc0c6 	addi.w	$r6,$r6,2032(0x7f0)
1c004248:	02811805 	addi.w	$r5,$r0,70(0x46)
1c00424c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004250:	02960084 	addi.w	$r4,$r4,1408(0x580)
1c004254:	57d943ff 	bl	-9920(0xfffd940) # 1c001b94 <myprintf>
1c004258:	02900005 	addi.w	$r5,$r0,1024(0x400)
1c00425c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004260:	03808184 	ori	$r4,$r12,0x20
1c004264:	57f4ebff 	bl	-2840(0xffff4e8) # 1c00374c <EXTI_ClearITPendingBit>
1c004268:	03400000 	andi	$r0,$r0,0x0
1c00426c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004270:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004274:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004278:	4c000020 	jirl	$r0,$r1,0

1c00427c <exti_gpiob3_irq_handler>:
exti_gpiob3_irq_handler():
1c00427c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004280:	29803061 	st.w	$r1,$r3,12(0xc)
1c004284:	29802076 	st.w	$r22,$r3,8(0x8)
1c004288:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00428c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004290:	029ef0c6 	addi.w	$r6,$r6,1980(0x7bc)
1c004294:	02812c05 	addi.w	$r5,$r0,75(0x4b)
1c004298:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00429c:	0294d084 	addi.w	$r4,$r4,1332(0x534)
1c0042a0:	57d8f7ff 	bl	-9996(0xfffd8f4) # 1c001b94 <myprintf>
1c0042a4:	03a00005 	ori	$r5,$r0,0x800
1c0042a8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0042ac:	03808184 	ori	$r4,$r12,0x20
1c0042b0:	57f49fff 	bl	-2916(0xffff49c) # 1c00374c <EXTI_ClearITPendingBit>
1c0042b4:	03400000 	andi	$r0,$r0,0x0
1c0042b8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0042bc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0042c0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0042c4:	4c000020 	jirl	$r0,$r1,0

1c0042c8 <exti_gpiob4_irq_handler>:
exti_gpiob4_irq_handler():
1c0042c8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0042cc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0042d0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0042d4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0042d8:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0042dc:	029e20c6 	addi.w	$r6,$r6,1928(0x788)
1c0042e0:	02814005 	addi.w	$r5,$r0,80(0x50)
1c0042e4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0042e8:	0293a084 	addi.w	$r4,$r4,1256(0x4e8)
1c0042ec:	57d8abff 	bl	-10072(0xfffd8a8) # 1c001b94 <myprintf>
1c0042f0:	14000025 	lu12i.w	$r5,1(0x1)
1c0042f4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0042f8:	03808184 	ori	$r4,$r12,0x20
1c0042fc:	57f453ff 	bl	-2992(0xffff450) # 1c00374c <EXTI_ClearITPendingBit>
1c004300:	03400000 	andi	$r0,$r0,0x0
1c004304:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004308:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00430c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004310:	4c000020 	jirl	$r0,$r1,0

1c004314 <exti_gpiob5_irq_handler>:
exti_gpiob5_irq_handler():
1c004314:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004318:	29803061 	st.w	$r1,$r3,12(0xc)
1c00431c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004320:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004324:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004328:	029d50c6 	addi.w	$r6,$r6,1876(0x754)
1c00432c:	02815405 	addi.w	$r5,$r0,85(0x55)
1c004330:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004334:	02927084 	addi.w	$r4,$r4,1180(0x49c)
1c004338:	57d85fff 	bl	-10148(0xfffd85c) # 1c001b94 <myprintf>
1c00433c:	14000045 	lu12i.w	$r5,2(0x2)
1c004340:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004344:	03808184 	ori	$r4,$r12,0x20
1c004348:	57f407ff 	bl	-3068(0xffff404) # 1c00374c <EXTI_ClearITPendingBit>
1c00434c:	03400000 	andi	$r0,$r0,0x0
1c004350:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004354:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004358:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00435c:	4c000020 	jirl	$r0,$r1,0

1c004360 <exti_gpiob6_irq_handler>:
exti_gpiob6_irq_handler():
1c004360:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004364:	29803061 	st.w	$r1,$r3,12(0xc)
1c004368:	29802076 	st.w	$r22,$r3,8(0x8)
1c00436c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004370:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004374:	029c80c6 	addi.w	$r6,$r6,1824(0x720)
1c004378:	02816805 	addi.w	$r5,$r0,90(0x5a)
1c00437c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004380:	02914084 	addi.w	$r4,$r4,1104(0x450)
1c004384:	57d813ff 	bl	-10224(0xfffd810) # 1c001b94 <myprintf>
1c004388:	14000085 	lu12i.w	$r5,4(0x4)
1c00438c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004390:	03808184 	ori	$r4,$r12,0x20
1c004394:	57f3bbff 	bl	-3144(0xffff3b8) # 1c00374c <EXTI_ClearITPendingBit>
1c004398:	03400000 	andi	$r0,$r0,0x0
1c00439c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043a0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043a4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0043a8:	4c000020 	jirl	$r0,$r1,0

1c0043ac <exti_gpiob7_irq_handler>:
exti_gpiob7_irq_handler():
1c0043ac:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0043b0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0043b4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0043b8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0043bc:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0043c0:	029bb0c6 	addi.w	$r6,$r6,1772(0x6ec)
1c0043c4:	02817c05 	addi.w	$r5,$r0,95(0x5f)
1c0043c8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0043cc:	02901084 	addi.w	$r4,$r4,1028(0x404)
1c0043d0:	57d7c7ff 	bl	-10300(0xfffd7c4) # 1c001b94 <myprintf>
1c0043d4:	14000105 	lu12i.w	$r5,8(0x8)
1c0043d8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0043dc:	03808184 	ori	$r4,$r12,0x20
1c0043e0:	57f36fff 	bl	-3220(0xffff36c) # 1c00374c <EXTI_ClearITPendingBit>
1c0043e4:	03400000 	andi	$r0,$r0,0x0
1c0043e8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0043ec:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0043f0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0043f4:	4c000020 	jirl	$r0,$r1,0

1c0043f8 <exti_gpioc0_irq_handler>:
exti_gpioc0_irq_handler():
1c0043f8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0043fc:	29803061 	st.w	$r1,$r3,12(0xc)
1c004400:	29802076 	st.w	$r22,$r3,8(0x8)
1c004404:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004408:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00440c:	029ae0c6 	addi.w	$r6,$r6,1720(0x6b8)
1c004410:	02819405 	addi.w	$r5,$r0,101(0x65)
1c004414:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004418:	028ee084 	addi.w	$r4,$r4,952(0x3b8)
1c00441c:	57d77bff 	bl	-10376(0xfffd778) # 1c001b94 <myprintf>
1c004420:	14000205 	lu12i.w	$r5,16(0x10)
1c004424:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004428:	03808184 	ori	$r4,$r12,0x20
1c00442c:	57f323ff 	bl	-3296(0xffff320) # 1c00374c <EXTI_ClearITPendingBit>
1c004430:	03400000 	andi	$r0,$r0,0x0
1c004434:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004438:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00443c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004440:	4c000020 	jirl	$r0,$r1,0

1c004444 <exti_gpioc1_irq_handler>:
exti_gpioc1_irq_handler():
1c004444:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004448:	29803061 	st.w	$r1,$r3,12(0xc)
1c00444c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004450:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004454:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004458:	029a10c6 	addi.w	$r6,$r6,1668(0x684)
1c00445c:	0281a805 	addi.w	$r5,$r0,106(0x6a)
1c004460:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004464:	028db084 	addi.w	$r4,$r4,876(0x36c)
1c004468:	57d72fff 	bl	-10452(0xfffd72c) # 1c001b94 <myprintf>
1c00446c:	14000405 	lu12i.w	$r5,32(0x20)
1c004470:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004474:	03808184 	ori	$r4,$r12,0x20
1c004478:	57f2d7ff 	bl	-3372(0xffff2d4) # 1c00374c <EXTI_ClearITPendingBit>
1c00447c:	03400000 	andi	$r0,$r0,0x0
1c004480:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004484:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004488:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00448c:	4c000020 	jirl	$r0,$r1,0

1c004490 <exti_gpioc2_irq_handler>:
exti_gpioc2_irq_handler():
1c004490:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004494:	29803061 	st.w	$r1,$r3,12(0xc)
1c004498:	29802076 	st.w	$r22,$r3,8(0x8)
1c00449c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0044a0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0044a4:	029940c6 	addi.w	$r6,$r6,1616(0x650)
1c0044a8:	0281bc05 	addi.w	$r5,$r0,111(0x6f)
1c0044ac:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044b0:	028c8084 	addi.w	$r4,$r4,800(0x320)
1c0044b4:	57d6e3ff 	bl	-10528(0xfffd6e0) # 1c001b94 <myprintf>
1c0044b8:	14000805 	lu12i.w	$r5,64(0x40)
1c0044bc:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0044c0:	03808184 	ori	$r4,$r12,0x20
1c0044c4:	57f28bff 	bl	-3448(0xffff288) # 1c00374c <EXTI_ClearITPendingBit>
1c0044c8:	03400000 	andi	$r0,$r0,0x0
1c0044cc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0044d0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0044d4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0044d8:	4c000020 	jirl	$r0,$r1,0

1c0044dc <exti_gpioc3_irq_handler>:
exti_gpioc3_irq_handler():
1c0044dc:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0044e0:	29803061 	st.w	$r1,$r3,12(0xc)
1c0044e4:	29802076 	st.w	$r22,$r3,8(0x8)
1c0044e8:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0044ec:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0044f0:	029870c6 	addi.w	$r6,$r6,1564(0x61c)
1c0044f4:	0281d005 	addi.w	$r5,$r0,116(0x74)
1c0044f8:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0044fc:	028b5084 	addi.w	$r4,$r4,724(0x2d4)
1c004500:	57d697ff 	bl	-10604(0xfffd694) # 1c001b94 <myprintf>
1c004504:	14001005 	lu12i.w	$r5,128(0x80)
1c004508:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00450c:	03808184 	ori	$r4,$r12,0x20
1c004510:	57f23fff 	bl	-3524(0xffff23c) # 1c00374c <EXTI_ClearITPendingBit>
1c004514:	03400000 	andi	$r0,$r0,0x0
1c004518:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00451c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004520:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004524:	4c000020 	jirl	$r0,$r1,0

1c004528 <exti_gpioc4_irq_handler>:
exti_gpioc4_irq_handler():
1c004528:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00452c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004530:	29802076 	st.w	$r22,$r3,8(0x8)
1c004534:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004538:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00453c:	0297a0c6 	addi.w	$r6,$r6,1512(0x5e8)
1c004540:	0281e405 	addi.w	$r5,$r0,121(0x79)
1c004544:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004548:	028a2084 	addi.w	$r4,$r4,648(0x288)
1c00454c:	57d64bff 	bl	-10680(0xfffd648) # 1c001b94 <myprintf>
1c004550:	14002005 	lu12i.w	$r5,256(0x100)
1c004554:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004558:	03808184 	ori	$r4,$r12,0x20
1c00455c:	57f1f3ff 	bl	-3600(0xffff1f0) # 1c00374c <EXTI_ClearITPendingBit>
1c004560:	03400000 	andi	$r0,$r0,0x0
1c004564:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004568:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00456c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004570:	4c000020 	jirl	$r0,$r1,0

1c004574 <exti_gpioc5_irq_handler>:
exti_gpioc5_irq_handler():
1c004574:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004578:	29803061 	st.w	$r1,$r3,12(0xc)
1c00457c:	29802076 	st.w	$r22,$r3,8(0x8)
1c004580:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004584:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004588:	0296d0c6 	addi.w	$r6,$r6,1460(0x5b4)
1c00458c:	0281f805 	addi.w	$r5,$r0,126(0x7e)
1c004590:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004594:	0288f084 	addi.w	$r4,$r4,572(0x23c)
1c004598:	57d5ffff 	bl	-10756(0xfffd5fc) # 1c001b94 <myprintf>
1c00459c:	14004005 	lu12i.w	$r5,512(0x200)
1c0045a0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0045a4:	03808184 	ori	$r4,$r12,0x20
1c0045a8:	57f1a7ff 	bl	-3676(0xffff1a4) # 1c00374c <EXTI_ClearITPendingBit>
1c0045ac:	03400000 	andi	$r0,$r0,0x0
1c0045b0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0045b4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0045b8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0045bc:	4c000020 	jirl	$r0,$r1,0

1c0045c0 <exti_gpioc6_irq_handler>:
exti_gpioc6_irq_handler():
1c0045c0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0045c4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0045c8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0045cc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0045d0:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0045d4:	029600c6 	addi.w	$r6,$r6,1408(0x580)
1c0045d8:	02820c05 	addi.w	$r5,$r0,131(0x83)
1c0045dc:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0045e0:	0287c084 	addi.w	$r4,$r4,496(0x1f0)
1c0045e4:	57d5b3ff 	bl	-10832(0xfffd5b0) # 1c001b94 <myprintf>
1c0045e8:	14008005 	lu12i.w	$r5,1024(0x400)
1c0045ec:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0045f0:	03808184 	ori	$r4,$r12,0x20
1c0045f4:	57f15bff 	bl	-3752(0xffff158) # 1c00374c <EXTI_ClearITPendingBit>
1c0045f8:	03400000 	andi	$r0,$r0,0x0
1c0045fc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004600:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004604:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004608:	4c000020 	jirl	$r0,$r1,0

1c00460c <exti_gpioc7_irq_handler>:
exti_gpioc7_irq_handler():
1c00460c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004610:	29803061 	st.w	$r1,$r3,12(0xc)
1c004614:	29802076 	st.w	$r22,$r3,8(0x8)
1c004618:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00461c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004620:	029530c6 	addi.w	$r6,$r6,1356(0x54c)
1c004624:	02822005 	addi.w	$r5,$r0,136(0x88)
1c004628:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00462c:	02869084 	addi.w	$r4,$r4,420(0x1a4)
1c004630:	57d567ff 	bl	-10908(0xfffd564) # 1c001b94 <myprintf>
1c004634:	14010005 	lu12i.w	$r5,2048(0x800)
1c004638:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00463c:	03808184 	ori	$r4,$r12,0x20
1c004640:	57f10fff 	bl	-3828(0xffff10c) # 1c00374c <EXTI_ClearITPendingBit>
1c004644:	03400000 	andi	$r0,$r0,0x0
1c004648:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00464c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004650:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004654:	4c000020 	jirl	$r0,$r1,0

1c004658 <exti_gpiod0_irq_handler>:
exti_gpiod0_irq_handler():
1c004658:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00465c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004660:	29802076 	st.w	$r22,$r3,8(0x8)
1c004664:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004668:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00466c:	029460c6 	addi.w	$r6,$r6,1304(0x518)
1c004670:	02823405 	addi.w	$r5,$r0,141(0x8d)
1c004674:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004678:	02856084 	addi.w	$r4,$r4,344(0x158)
1c00467c:	57d51bff 	bl	-10984(0xfffd518) # 1c001b94 <myprintf>
1c004680:	14020005 	lu12i.w	$r5,4096(0x1000)
1c004684:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004688:	03808184 	ori	$r4,$r12,0x20
1c00468c:	57f0c3ff 	bl	-3904(0xffff0c0) # 1c00374c <EXTI_ClearITPendingBit>
1c004690:	03400000 	andi	$r0,$r0,0x0
1c004694:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004698:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00469c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0046a0:	4c000020 	jirl	$r0,$r1,0

1c0046a4 <exti_gpiod1_irq_handler>:
exti_gpiod1_irq_handler():
1c0046a4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0046a8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0046ac:	29802076 	st.w	$r22,$r3,8(0x8)
1c0046b0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0046b4:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0046b8:	029390c6 	addi.w	$r6,$r6,1252(0x4e4)
1c0046bc:	02824805 	addi.w	$r5,$r0,146(0x92)
1c0046c0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0046c4:	02843084 	addi.w	$r4,$r4,268(0x10c)
1c0046c8:	57d4cfff 	bl	-11060(0xfffd4cc) # 1c001b94 <myprintf>
1c0046cc:	14040005 	lu12i.w	$r5,8192(0x2000)
1c0046d0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0046d4:	03808184 	ori	$r4,$r12,0x20
1c0046d8:	57f077ff 	bl	-3980(0xffff074) # 1c00374c <EXTI_ClearITPendingBit>
1c0046dc:	03400000 	andi	$r0,$r0,0x0
1c0046e0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0046e4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0046e8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0046ec:	4c000020 	jirl	$r0,$r1,0

1c0046f0 <exti_gpiod2_irq_handler>:
exti_gpiod2_irq_handler():
1c0046f0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0046f4:	29803061 	st.w	$r1,$r3,12(0xc)
1c0046f8:	29802076 	st.w	$r22,$r3,8(0x8)
1c0046fc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004700:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004704:	0292c0c6 	addi.w	$r6,$r6,1200(0x4b0)
1c004708:	02825c05 	addi.w	$r5,$r0,151(0x97)
1c00470c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004710:	02830084 	addi.w	$r4,$r4,192(0xc0)
1c004714:	57d483ff 	bl	-11136(0xfffd480) # 1c001b94 <myprintf>
1c004718:	14080005 	lu12i.w	$r5,16384(0x4000)
1c00471c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004720:	03808184 	ori	$r4,$r12,0x20
1c004724:	57f02bff 	bl	-4056(0xffff028) # 1c00374c <EXTI_ClearITPendingBit>
1c004728:	03400000 	andi	$r0,$r0,0x0
1c00472c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004730:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004734:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004738:	4c000020 	jirl	$r0,$r1,0

1c00473c <exti_gpiod3_irq_handler>:
exti_gpiod3_irq_handler():
1c00473c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004740:	29803061 	st.w	$r1,$r3,12(0xc)
1c004744:	29802076 	st.w	$r22,$r3,8(0x8)
1c004748:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00474c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004750:	0291f0c6 	addi.w	$r6,$r6,1148(0x47c)
1c004754:	02827005 	addi.w	$r5,$r0,156(0x9c)
1c004758:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00475c:	0281d084 	addi.w	$r4,$r4,116(0x74)
1c004760:	57d437ff 	bl	-11212(0xfffd434) # 1c001b94 <myprintf>
1c004764:	14100005 	lu12i.w	$r5,32768(0x8000)
1c004768:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00476c:	03808184 	ori	$r4,$r12,0x20
1c004770:	57efdfff 	bl	-4132(0xfffefdc) # 1c00374c <EXTI_ClearITPendingBit>
1c004774:	03400000 	andi	$r0,$r0,0x0
1c004778:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00477c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004780:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004784:	4c000020 	jirl	$r0,$r1,0

1c004788 <exti_gpiod4_irq_handler>:
exti_gpiod4_irq_handler():
1c004788:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00478c:	29803061 	st.w	$r1,$r3,12(0xc)
1c004790:	29802076 	st.w	$r22,$r3,8(0x8)
1c004794:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004798:	1c000066 	pcaddu12i	$r6,3(0x3)
1c00479c:	029120c6 	addi.w	$r6,$r6,1096(0x448)
1c0047a0:	02828405 	addi.w	$r5,$r0,161(0xa1)
1c0047a4:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047a8:	0280a084 	addi.w	$r4,$r4,40(0x28)
1c0047ac:	57d3ebff 	bl	-11288(0xfffd3e8) # 1c001b94 <myprintf>
1c0047b0:	14200005 	lu12i.w	$r5,65536(0x10000)
1c0047b4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0047b8:	03808184 	ori	$r4,$r12,0x20
1c0047bc:	57ef93ff 	bl	-4208(0xfffef90) # 1c00374c <EXTI_ClearITPendingBit>
1c0047c0:	03400000 	andi	$r0,$r0,0x0
1c0047c4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0047c8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0047cc:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0047d0:	4c000020 	jirl	$r0,$r1,0

1c0047d4 <exti_gpiod5_irq_handler>:
exti_gpiod5_irq_handler():
1c0047d4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0047d8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0047dc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0047e0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0047e4:	1c000066 	pcaddu12i	$r6,3(0x3)
1c0047e8:	029050c6 	addi.w	$r6,$r6,1044(0x414)
1c0047ec:	02829c05 	addi.w	$r5,$r0,167(0xa7)
1c0047f0:	1c000064 	pcaddu12i	$r4,3(0x3)
1c0047f4:	02bf7084 	addi.w	$r4,$r4,-36(0xfdc)
1c0047f8:	57d39fff 	bl	-11364(0xfffd39c) # 1c001b94 <myprintf>
1c0047fc:	14400005 	lu12i.w	$r5,131072(0x20000)
1c004800:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004804:	03808184 	ori	$r4,$r12,0x20
1c004808:	57ef47ff 	bl	-4284(0xfffef44) # 1c00374c <EXTI_ClearITPendingBit>
1c00480c:	03400000 	andi	$r0,$r0,0x0
1c004810:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004814:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004818:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00481c:	4c000020 	jirl	$r0,$r1,0

1c004820 <exti_gpiod6_irq_handler>:
exti_gpiod6_irq_handler():
1c004820:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004824:	29803061 	st.w	$r1,$r3,12(0xc)
1c004828:	29802076 	st.w	$r22,$r3,8(0x8)
1c00482c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004830:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004834:	028f80c6 	addi.w	$r6,$r6,992(0x3e0)
1c004838:	0282b005 	addi.w	$r5,$r0,172(0xac)
1c00483c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004840:	02be4084 	addi.w	$r4,$r4,-112(0xf90)
1c004844:	57d353ff 	bl	-11440(0xfffd350) # 1c001b94 <myprintf>
1c004848:	14800005 	lu12i.w	$r5,262144(0x40000)
1c00484c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004850:	03808184 	ori	$r4,$r12,0x20
1c004854:	57eefbff 	bl	-4360(0xfffeef8) # 1c00374c <EXTI_ClearITPendingBit>
1c004858:	03400000 	andi	$r0,$r0,0x0
1c00485c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004860:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004864:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004868:	4c000020 	jirl	$r0,$r1,0

1c00486c <exti_gpiod7_irq_handler>:
exti_gpiod7_irq_handler():
1c00486c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004870:	29803061 	st.w	$r1,$r3,12(0xc)
1c004874:	29802076 	st.w	$r22,$r3,8(0x8)
1c004878:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00487c:	1c000066 	pcaddu12i	$r6,3(0x3)
1c004880:	028eb0c6 	addi.w	$r6,$r6,940(0x3ac)
1c004884:	0282c405 	addi.w	$r5,$r0,177(0xb1)
1c004888:	1c000064 	pcaddu12i	$r4,3(0x3)
1c00488c:	02bd1084 	addi.w	$r4,$r4,-188(0xf44)
1c004890:	57d307ff 	bl	-11516(0xfffd304) # 1c001b94 <myprintf>
1c004894:	15000005 	lu12i.w	$r5,-524288(0x80000)
1c004898:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c00489c:	03808184 	ori	$r4,$r12,0x20
1c0048a0:	57eeafff 	bl	-4436(0xfffeeac) # 1c00374c <EXTI_ClearITPendingBit>
1c0048a4:	03400000 	andi	$r0,$r0,0x0
1c0048a8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0048ac:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0048b0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0048b4:	4c000020 	jirl	$r0,$r1,0

1c0048b8 <ext_handler>:
ext_handler():
1c0048b8:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0048bc:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0048c0:	29806076 	st.w	$r22,$r3,24(0x18)
1c0048c4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0048c8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0048cc:	0380f18c 	ori	$r12,$r12,0x3c
1c0048d0:	1402000d 	lu12i.w	$r13,4096(0x1000)
1c0048d4:	2980018d 	st.w	$r13,$r12,0
1c0048d8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0048dc:	0380818c 	ori	$r12,$r12,0x20
1c0048e0:	2880318c 	ld.w	$r12,$r12,12(0xc)
1c0048e4:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c0048e8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c0048ec:	0380818c 	ori	$r12,$r12,0x20
1c0048f0:	2880018c 	ld.w	$r12,$r12,0
1c0048f4:	29bf92cc 	st.w	$r12,$r22,-28(0xfe4)
1c0048f8:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c0048fc:	28bf92cc 	ld.w	$r12,$r22,-28(0xfe4)
1c004900:	0014b1ac 	and	$r12,$r13,$r12
1c004904:	29bfa2cc 	st.w	$r12,$r22,-24(0xfe8)
1c004908:	03400000 	andi	$r0,$r0,0x0
1c00490c:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c004910:	50004000 	b	64(0x40) # 1c004950 <ext_handler+0x98>
1c004914:	28bfa2cd 	ld.w	$r13,$r22,-24(0xfe8)
1c004918:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00491c:	0017b1ac 	srl.w	$r12,$r13,$r12
1c004920:	0340058c 	andi	$r12,$r12,0x1
1c004924:	40002180 	beqz	$r12,32(0x20) # 1c004944 <ext_handler+0x8c>
1c004928:	1c00006d 	pcaddu12i	$r13,3(0x3)
1c00492c:	02bd51ad 	addi.w	$r13,$r13,-172(0xf54)
1c004930:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004934:	0040898c 	slli.w	$r12,$r12,0x2
1c004938:	001031ac 	add.w	$r12,$r13,$r12
1c00493c:	2880018c 	ld.w	$r12,$r12,0
1c004940:	4c000181 	jirl	$r1,$r12,0
1c004944:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004948:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00494c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004950:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004954:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c004958:	6fffbd8d 	bgeu	$r12,$r13,-68(0x3ffbc) # 1c004914 <ext_handler+0x5c>
1c00495c:	03400000 	andi	$r0,$r0,0x0
1c004960:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004964:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004968:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00496c:	4c000020 	jirl	$r0,$r1,0

1c004970 <TIMER_WAKE_INT>:
TIMER_WAKE_INT():
1c004970:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004974:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004978:	29806076 	st.w	$r22,$r3,24(0x18)
1c00497c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004980:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004984:	0380f18c 	ori	$r12,$r12,0x3c
1c004988:	1400020d 	lu12i.w	$r13,16(0x10)
1c00498c:	2980018d 	st.w	$r13,$r12,0
1c004990:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004994:	0380118c 	ori	$r12,$r12,0x4
1c004998:	2880018c 	ld.w	$r12,$r12,0
1c00499c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c0049a0:	57eeffff 	bl	-4356(0xfffeefc) # 1c00389c <WDG_DogFeed>
1c0049a4:	02801804 	addi.w	$r4,$r0,6(0x6)
1c0049a8:	57e8a3ff 	bl	-5984(0xfffe8a0) # 1c003248 <Wake_Set>
1c0049ac:	03400000 	andi	$r0,$r0,0x0
1c0049b0:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0049b4:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0049b8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0049bc:	4c000020 	jirl	$r0,$r1,0

1c0049c0 <TOUCH>:
TOUCH():
1c0049c0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0049c4:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0049c8:	29806076 	st.w	$r22,$r3,24(0x18)
1c0049cc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0049d0:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c0049d4:	0380118c 	ori	$r12,$r12,0x4
1c0049d8:	2880018c 	ld.w	$r12,$r12,0
1c0049dc:	0044c18c 	srli.w	$r12,$r12,0x10
1c0049e0:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c0049e4:	037ffd8c 	andi	$r12,$r12,0xfff
1c0049e8:	297fbacc 	st.h	$r12,$r22,-18(0xfee)
1c0049ec:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c0049f0:	0380118c 	ori	$r12,$r12,0x4
1c0049f4:	2880018c 	ld.w	$r12,$r12,0
1c0049f8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0049fc:	03403d8c 	andi	$r12,$r12,0xf
1c004a00:	293fb6cc 	st.b	$r12,$r22,-19(0xfed)
1c004a04:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004a08:	0380f18c 	ori	$r12,$r12,0x3c
1c004a0c:	1400040d 	lu12i.w	$r13,32(0x20)
1c004a10:	2980018d 	st.w	$r13,$r12,0
1c004a14:	157fd68c 	lu12i.w	$r12,-262476(0xbfeb4)
1c004a18:	0380118c 	ori	$r12,$r12,0x4
1c004a1c:	02803c0d 	addi.w	$r13,$r0,15(0xf)
1c004a20:	2980018d 	st.w	$r13,$r12,0
1c004a24:	2a3fb6cc 	ld.bu	$r12,$r22,-19(0xfed)
1c004a28:	00150184 	move	$r4,$r12
1c004a2c:	57efe3ff 	bl	-4128(0xfffefe0) # 1c003a0c <Printf_KeyType>
1c004a30:	2a7fbacc 	ld.hu	$r12,$r22,-18(0xfee)
1c004a34:	00150184 	move	$r4,$r12
1c004a38:	57ef5bff 	bl	-4264(0xfffef58) # 1c003990 <Printf_KeyChannel>
1c004a3c:	57f05fff 	bl	-4004(0xffff05c) # 1c003a98 <Printf_KeyVal>
1c004a40:	03400000 	andi	$r0,$r0,0x0
1c004a44:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004a48:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004a4c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004a50:	4c000020 	jirl	$r0,$r1,0

1c004a54 <UART2_INT>:
UART2_INT():
1c004a54:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004a58:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004a5c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004a60:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004a64:	0380f18c 	ori	$r12,$r12,0x3c
1c004a68:	1400080d 	lu12i.w	$r13,64(0x40)
1c004a6c:	2980018d 	st.w	$r13,$r12,0
1c004a70:	157fd18c 	lu12i.w	$r12,-262516(0xbfe8c)
1c004a74:	0380098c 	ori	$r12,$r12,0x2
1c004a78:	2a00018c 	ld.bu	$r12,$r12,0
1c004a7c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004a80:	03400000 	andi	$r0,$r0,0x0
1c004a84:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004a88:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004a8c:	4c000020 	jirl	$r0,$r1,0

1c004a90 <BAT_FAIL>:
BAT_FAIL():
1c004a90:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004a94:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004a98:	29806076 	st.w	$r22,$r3,24(0x18)
1c004a9c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004aa0:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004aa4:	0380118c 	ori	$r12,$r12,0x4
1c004aa8:	2880018c 	ld.w	$r12,$r12,0
1c004aac:	0044cd8c 	srli.w	$r12,$r12,0x13
1c004ab0:	03407d8c 	andi	$r12,$r12,0x1f
1c004ab4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004ab8:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004abc:	0380118c 	ori	$r12,$r12,0x4
1c004ac0:	2880018e 	ld.w	$r14,$r12,0
1c004ac4:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004ac8:	0380f18c 	ori	$r12,$r12,0x3c
1c004acc:	1401f00d 	lu12i.w	$r13,3968(0xf80)
1c004ad0:	0014b5cd 	and	$r13,$r14,$r13
1c004ad4:	2980018d 	st.w	$r13,$r12,0
1c004ad8:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c004adc:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c004ae0:	6800718d 	bltu	$r12,$r13,112(0x70) # 1c004b50 <BAT_FAIL+0xc0>
1c004ae4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004ae8:	0040898d 	slli.w	$r13,$r12,0x2
1c004aec:	1c00006c 	pcaddu12i	$r12,3(0x3)
1c004af0:	02b8418c 	addi.w	$r12,$r12,-496(0xe10)
1c004af4:	001031ac 	add.w	$r12,$r13,$r12
1c004af8:	2880018c 	ld.w	$r12,$r12,0
1c004afc:	4c000180 	jirl	$r0,$r12,0
1c004b00:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004b04:	02b44084 	addi.w	$r4,$r4,-752(0xd10)
1c004b08:	57d08fff 	bl	-12148(0xfffd08c) # 1c001b94 <myprintf>
1c004b0c:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b10:	0380118c 	ori	$r12,$r12,0x4
1c004b14:	29800180 	st.w	$r0,$r12,0
1c004b18:	50003c00 	b	60(0x3c) # 1c004b54 <BAT_FAIL+0xc4>
1c004b1c:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004b20:	02b47084 	addi.w	$r4,$r4,-740(0xd1c)
1c004b24:	57d073ff 	bl	-12176(0xfffd070) # 1c001b94 <myprintf>
1c004b28:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b2c:	0380118c 	ori	$r12,$r12,0x4
1c004b30:	2880018e 	ld.w	$r14,$r12,0
1c004b34:	157fd60c 	lu12i.w	$r12,-262480(0xbfeb0)
1c004b38:	0380118c 	ori	$r12,$r12,0x4
1c004b3c:	15fffeed 	lu12i.w	$r13,-9(0xffff7)
1c004b40:	03bffdad 	ori	$r13,$r13,0xfff
1c004b44:	0014b5cd 	and	$r13,$r14,$r13
1c004b48:	2980018d 	st.w	$r13,$r12,0
1c004b4c:	50000800 	b	8(0x8) # 1c004b54 <BAT_FAIL+0xc4>
1c004b50:	03400000 	andi	$r0,$r0,0x0
1c004b54:	03400000 	andi	$r0,$r0,0x0
1c004b58:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004b5c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004b60:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004b64:	4c000020 	jirl	$r0,$r1,0

1c004b68 <intc_handler>:
intc_handler():
1c004b68:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004b6c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c004b70:	29806076 	st.w	$r22,$r3,24(0x18)
1c004b74:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004b78:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004b7c:	0380158c 	ori	$r12,$r12,0x5
1c004b80:	2a00018c 	ld.bu	$r12,$r12,0
1c004b84:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c004b88:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004b8c:	0340058c 	andi	$r12,$r12,0x1
1c004b90:	4001d980 	beqz	$r12,472(0x1d8) # 1c004d68 <intc_handler+0x200>
1c004b94:	02840004 	addi.w	$r4,$r0,256(0x100)
1c004b98:	57f2fbff 	bl	-3336(0xffff2f8) # 1c003e90 <TIM_GetITStatus>
1c004b9c:	0015008c 	move	$r12,$r4
1c004ba0:	4001c980 	beqz	$r12,456(0x1c8) # 1c004d68 <intc_handler+0x200>
1c004ba4:	02840004 	addi.w	$r4,$r0,256(0x100)
1c004ba8:	57f337ff 	bl	-3276(0xffff334) # 1c003edc <TIM_ClearIT>
1c004bac:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004bb0:	0291518c 	addi.w	$r12,$r12,1108(0x454)
1c004bb4:	2880018c 	ld.w	$r12,$r12,0
1c004bb8:	0280058d 	addi.w	$r13,$r12,1(0x1)
1c004bbc:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004bc0:	0291118c 	addi.w	$r12,$r12,1092(0x444)
1c004bc4:	2980018d 	st.w	$r13,$r12,0
1c004bc8:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004bcc:	0290e18c 	addi.w	$r12,$r12,1080(0x438)
1c004bd0:	2880018c 	ld.w	$r12,$r12,0
1c004bd4:	60002d80 	blt	$r12,$r0,44(0x2c) # 1c004c00 <intc_handler+0x98>
1c004bd8:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004bdc:	0290a18c 	addi.w	$r12,$r12,1064(0x428)
1c004be0:	2880018d 	ld.w	$r13,$r12,0
1c004be4:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004be8:	2891318c 	ld.w	$r12,$r12,1100(0x44c)
1c004bec:	2880018c 	ld.w	$r12,$r12,0
1c004bf0:	6000118d 	blt	$r12,$r13,16(0x10) # 1c004c00 <intc_handler+0x98>
1c004bf4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004bf8:	02807c04 	addi.w	$r4,$r0,31(0x1f)
1c004bfc:	57c9e3ff 	bl	-13856(0xfffc9e0) # 1c0015dc <gpio_write_pin>
1c004c00:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c04:	0290018c 	addi.w	$r12,$r12,1024(0x400)
1c004c08:	2880018d 	ld.w	$r13,$r12,0
1c004c0c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004c10:	2890918c 	ld.w	$r12,$r12,1060(0x424)
1c004c14:	2880018c 	ld.w	$r12,$r12,0
1c004c18:	6400118d 	bge	$r12,$r13,16(0x10) # 1c004c28 <intc_handler+0xc0>
1c004c1c:	00150005 	move	$r5,$r0
1c004c20:	02807c04 	addi.w	$r4,$r0,31(0x1f)
1c004c24:	57c9bbff 	bl	-13896(0xfffc9b8) # 1c0015dc <gpio_write_pin>
1c004c28:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c2c:	028f618c 	addi.w	$r12,$r12,984(0x3d8)
1c004c30:	2880018c 	ld.w	$r12,$r12,0
1c004c34:	60002d80 	blt	$r12,$r0,44(0x2c) # 1c004c60 <intc_handler+0xf8>
1c004c38:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c3c:	028f218c 	addi.w	$r12,$r12,968(0x3c8)
1c004c40:	2880018d 	ld.w	$r13,$r12,0
1c004c44:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004c48:	288f918c 	ld.w	$r12,$r12,996(0x3e4)
1c004c4c:	2880018c 	ld.w	$r12,$r12,0
1c004c50:	6000118d 	blt	$r12,$r13,16(0x10) # 1c004c60 <intc_handler+0xf8>
1c004c54:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004c58:	02804404 	addi.w	$r4,$r0,17(0x11)
1c004c5c:	57c983ff 	bl	-13952(0xfffc980) # 1c0015dc <gpio_write_pin>
1c004c60:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c64:	028e818c 	addi.w	$r12,$r12,928(0x3a0)
1c004c68:	2880018d 	ld.w	$r13,$r12,0
1c004c6c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004c70:	288ef18c 	ld.w	$r12,$r12,956(0x3bc)
1c004c74:	2880018c 	ld.w	$r12,$r12,0
1c004c78:	6400118d 	bge	$r12,$r13,16(0x10) # 1c004c88 <intc_handler+0x120>
1c004c7c:	00150005 	move	$r5,$r0
1c004c80:	02804404 	addi.w	$r4,$r0,17(0x11)
1c004c84:	57c95bff 	bl	-13992(0xfffc958) # 1c0015dc <gpio_write_pin>
1c004c88:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c8c:	028de18c 	addi.w	$r12,$r12,888(0x378)
1c004c90:	2880018c 	ld.w	$r12,$r12,0
1c004c94:	60002d80 	blt	$r12,$r0,44(0x2c) # 1c004cc0 <intc_handler+0x158>
1c004c98:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004c9c:	028da18c 	addi.w	$r12,$r12,872(0x368)
1c004ca0:	2880018d 	ld.w	$r13,$r12,0
1c004ca4:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004ca8:	288dc18c 	ld.w	$r12,$r12,880(0x370)
1c004cac:	2880018c 	ld.w	$r12,$r12,0
1c004cb0:	6000118d 	blt	$r12,$r13,16(0x10) # 1c004cc0 <intc_handler+0x158>
1c004cb4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004cb8:	02809404 	addi.w	$r4,$r0,37(0x25)
1c004cbc:	57c923ff 	bl	-14048(0xfffc920) # 1c0015dc <gpio_write_pin>
1c004cc0:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004cc4:	028d018c 	addi.w	$r12,$r12,832(0x340)
1c004cc8:	2880018d 	ld.w	$r13,$r12,0
1c004ccc:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004cd0:	288d218c 	ld.w	$r12,$r12,840(0x348)
1c004cd4:	2880018c 	ld.w	$r12,$r12,0
1c004cd8:	6400118d 	bge	$r12,$r13,16(0x10) # 1c004ce8 <intc_handler+0x180>
1c004cdc:	00150005 	move	$r5,$r0
1c004ce0:	02809404 	addi.w	$r4,$r0,37(0x25)
1c004ce4:	57c8fbff 	bl	-14088(0xfffc8f8) # 1c0015dc <gpio_write_pin>
1c004ce8:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004cec:	028c618c 	addi.w	$r12,$r12,792(0x318)
1c004cf0:	2880018c 	ld.w	$r12,$r12,0
1c004cf4:	60002d80 	blt	$r12,$r0,44(0x2c) # 1c004d20 <intc_handler+0x1b8>
1c004cf8:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004cfc:	028c218c 	addi.w	$r12,$r12,776(0x308)
1c004d00:	2880018d 	ld.w	$r13,$r12,0
1c004d04:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004d08:	288c818c 	ld.w	$r12,$r12,800(0x320)
1c004d0c:	2880018c 	ld.w	$r12,$r12,0
1c004d10:	6000118d 	blt	$r12,$r13,16(0x10) # 1c004d20 <intc_handler+0x1b8>
1c004d14:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004d18:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c004d1c:	57c8c3ff 	bl	-14144(0xfffc8c0) # 1c0015dc <gpio_write_pin>
1c004d20:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004d24:	028b818c 	addi.w	$r12,$r12,736(0x2e0)
1c004d28:	2880018d 	ld.w	$r13,$r12,0
1c004d2c:	1cc7ff8c 	pcaddu12i	$r12,409596(0x63ffc)
1c004d30:	288be18c 	ld.w	$r12,$r12,760(0x2f8)
1c004d34:	2880018c 	ld.w	$r12,$r12,0
1c004d38:	6400118d 	bge	$r12,$r13,16(0x10) # 1c004d48 <intc_handler+0x1e0>
1c004d3c:	00150005 	move	$r5,$r0
1c004d40:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c004d44:	57c89bff 	bl	-14184(0xfffc898) # 1c0015dc <gpio_write_pin>
1c004d48:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004d4c:	028ae18c 	addi.w	$r12,$r12,696(0x2b8)
1c004d50:	2880018d 	ld.w	$r13,$r12,0
1c004d54:	0283200c 	addi.w	$r12,$r0,200(0xc8)
1c004d58:	5c0011ac 	bne	$r13,$r12,16(0x10) # 1c004d68 <intc_handler+0x200>
1c004d5c:	1cc7ff6c 	pcaddu12i	$r12,409595(0x63ffb)
1c004d60:	028a918c 	addi.w	$r12,$r12,676(0x2a4)
1c004d64:	29800180 	st.w	$r0,$r12,0
1c004d68:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004d6c:	0340118c 	andi	$r12,$r12,0x4
1c004d70:	40007180 	beqz	$r12,112(0x70) # 1c004de0 <intc_handler+0x278>
1c004d74:	157fd10c 	lu12i.w	$r12,-262520(0xbfe88)
1c004d78:	0380098c 	ori	$r12,$r12,0x2
1c004d7c:	2a00018c 	ld.bu	$r12,$r12,0
1c004d80:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004d84:	0340118c 	andi	$r12,$r12,0x4
1c004d88:	40005980 	beqz	$r12,88(0x58) # 1c004de0 <intc_handler+0x278>
1c004d8c:	50002c00 	b	44(0x2c) # 1c004db8 <intc_handler+0x250>
1c004d90:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c004d94:	57dcc3ff 	bl	-9024(0xfffdcc0) # 1c002a54 <UART_ReceiveData>
1c004d98:	0015008c 	move	$r12,$r4
1c004d9c:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c004da0:	02bfbacc 	addi.w	$r12,$r22,-18(0xfee)
1c004da4:	02800406 	addi.w	$r6,$r0,1(0x1)
1c004da8:	00150185 	move	$r5,$r12
1c004dac:	1cc7ff84 	pcaddu12i	$r4,409596(0x63ffc)
1c004db0:	28898084 	ld.w	$r4,$r4,608(0x260)
1c004db4:	5416e800 	bl	5864(0x16e8) # 1c00649c <Queue_Wirte>
1c004db8:	157fd10c 	lu12i.w	$r12,-262520(0xbfe88)
1c004dbc:	0380158c 	ori	$r12,$r12,0x5
1c004dc0:	2a00018c 	ld.bu	$r12,$r12,0
1c004dc4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004dc8:	0340058c 	andi	$r12,$r12,0x1
1c004dcc:	47ffc59f 	bnez	$r12,-60(0x7fffc4) # 1c004d90 <intc_handler+0x228>
1c004dd0:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004dd4:	03800d8c 	ori	$r12,$r12,0x3
1c004dd8:	0280100d 	addi.w	$r13,$r0,4(0x4)
1c004ddc:	2900018d 	st.b	$r13,$r12,0
1c004de0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c004de4:	0340218c 	andi	$r12,$r12,0x8
1c004de8:	40007180 	beqz	$r12,112(0x70) # 1c004e58 <intc_handler+0x2f0>
1c004dec:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c004df0:	0380098c 	ori	$r12,$r12,0x2
1c004df4:	2a00018c 	ld.bu	$r12,$r12,0
1c004df8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004dfc:	0340118c 	andi	$r12,$r12,0x4
1c004e00:	40005980 	beqz	$r12,88(0x58) # 1c004e58 <intc_handler+0x2f0>
1c004e04:	50002c00 	b	44(0x2c) # 1c004e30 <intc_handler+0x2c8>
1c004e08:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c004e0c:	57dc4bff 	bl	-9144(0xfffdc48) # 1c002a54 <UART_ReceiveData>
1c004e10:	0015008c 	move	$r12,$r4
1c004e14:	293fb6cc 	st.b	$r12,$r22,-19(0xfed)
1c004e18:	02bfb6cc 	addi.w	$r12,$r22,-19(0xfed)
1c004e1c:	02800406 	addi.w	$r6,$r0,1(0x1)
1c004e20:	00150185 	move	$r5,$r12
1c004e24:	1cc7ff84 	pcaddu12i	$r4,409596(0x63ffc)
1c004e28:	2887f084 	ld.w	$r4,$r4,508(0x1fc)
1c004e2c:	54167000 	bl	5744(0x1670) # 1c00649c <Queue_Wirte>
1c004e30:	157fd00c 	lu12i.w	$r12,-262528(0xbfe80)
1c004e34:	0380158c 	ori	$r12,$r12,0x5
1c004e38:	2a00018c 	ld.bu	$r12,$r12,0
1c004e3c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c004e40:	0340058c 	andi	$r12,$r12,0x1
1c004e44:	47ffc59f 	bnez	$r12,-60(0x7fffc4) # 1c004e08 <intc_handler+0x2a0>
1c004e48:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004e4c:	03800d8c 	ori	$r12,$r12,0x3
1c004e50:	0280200d 	addi.w	$r13,$r0,8(0x8)
1c004e54:	2900018d 	st.b	$r13,$r12,0
1c004e58:	157fd40c 	lu12i.w	$r12,-262496(0xbfea0)
1c004e5c:	03800d8c 	ori	$r12,$r12,0x3
1c004e60:	02bffc0d 	addi.w	$r13,$r0,-1(0xfff)
1c004e64:	2900018d 	st.b	$r13,$r12,0
1c004e68:	03400000 	andi	$r0,$r0,0x0
1c004e6c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c004e70:	28806076 	ld.w	$r22,$r3,24(0x18)
1c004e74:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004e78:	4c000020 	jirl	$r0,$r1,0

1c004e7c <TIMER_HANDLER>:
TIMER_HANDLER():
1c004e7c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004e80:	29803061 	st.w	$r1,$r3,12(0xc)
1c004e84:	29802076 	st.w	$r22,$r3,8(0x8)
1c004e88:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004e8c:	57e39bff 	bl	-7272(0xfffe398) # 1c003224 <Set_Timer_clear>
1c004e90:	1c000064 	pcaddu12i	$r4,3(0x3)
1c004e94:	02a73084 	addi.w	$r4,$r4,-1588(0x9cc)
1c004e98:	57ccffff 	bl	-13060(0xfffccfc) # 1c001b94 <myprintf>
1c004e9c:	57e36bff 	bl	-7320(0xfffe368) # 1c003204 <Set_Timer_stop>
1c004ea0:	03400000 	andi	$r0,$r0,0x0
1c004ea4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004ea8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004eac:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004eb0:	4c000020 	jirl	$r0,$r1,0

1c004eb4 <IIC_Delay>:
IIC_Delay():
1c004eb4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c004eb8:	29807076 	st.w	$r22,$r3,28(0x1c)
1c004ebc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c004ec0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c004ec4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004ec8:	50001000 	b	16(0x10) # 1c004ed8 <IIC_Delay+0x24>
1c004ecc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004ed0:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c004ed4:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c004ed8:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c004edc:	47fff19f 	bnez	$r12,-16(0x7ffff0) # 1c004ecc <IIC_Delay+0x18>
1c004ee0:	03400000 	andi	$r0,$r0,0x0
1c004ee4:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c004ee8:	02808063 	addi.w	$r3,$r3,32(0x20)
1c004eec:	4c000020 	jirl	$r0,$r1,0

1c004ef0 <IIC_Init>:
IIC_Init():
1c004ef0:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004ef4:	29803061 	st.w	$r1,$r3,12(0xc)
1c004ef8:	29802076 	st.w	$r22,$r3,8(0x8)
1c004efc:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004f00:	00150005 	move	$r5,$r0
1c004f04:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004f08:	57c74fff 	bl	-14516(0xfffc74c) # 1c001654 <gpio_pin_remap>
1c004f0c:	00150005 	move	$r5,$r0
1c004f10:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004f14:	57c743ff 	bl	-14528(0xfffc740) # 1c001654 <gpio_pin_remap>
1c004f18:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004f1c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004f20:	57c943ff 	bl	-14016(0xfffc940) # 1c001860 <gpio_set_direction>
1c004f24:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004f28:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004f2c:	57c937ff 	bl	-14028(0xfffc934) # 1c001860 <gpio_set_direction>
1c004f30:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004f34:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004f38:	57c6a7ff 	bl	-14684(0xfffc6a4) # 1c0015dc <gpio_write_pin>
1c004f3c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004f40:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004f44:	57c69bff 	bl	-14696(0xfffc698) # 1c0015dc <gpio_write_pin>
1c004f48:	03400000 	andi	$r0,$r0,0x0
1c004f4c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004f50:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004f54:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004f58:	4c000020 	jirl	$r0,$r1,0

1c004f5c <SDA_IN>:
SDA_IN():
1c004f5c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004f60:	29803061 	st.w	$r1,$r3,12(0xc)
1c004f64:	29802076 	st.w	$r22,$r3,8(0x8)
1c004f68:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004f6c:	00150005 	move	$r5,$r0
1c004f70:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004f74:	57c8efff 	bl	-14100(0xfffc8ec) # 1c001860 <gpio_set_direction>
1c004f78:	03400000 	andi	$r0,$r0,0x0
1c004f7c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004f80:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004f84:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004f88:	4c000020 	jirl	$r0,$r1,0

1c004f8c <SDA_OUT>:
SDA_OUT():
1c004f8c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004f90:	29803061 	st.w	$r1,$r3,12(0xc)
1c004f94:	29802076 	st.w	$r22,$r3,8(0x8)
1c004f98:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004f9c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004fa0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004fa4:	57c8bfff 	bl	-14148(0xfffc8bc) # 1c001860 <gpio_set_direction>
1c004fa8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004fac:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004fb0:	57c62fff 	bl	-14804(0xfffc62c) # 1c0015dc <gpio_write_pin>
1c004fb4:	03400000 	andi	$r0,$r0,0x0
1c004fb8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c004fbc:	28802076 	ld.w	$r22,$r3,8(0x8)
1c004fc0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c004fc4:	4c000020 	jirl	$r0,$r1,0

1c004fc8 <IIC_Start>:
IIC_Start():
1c004fc8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c004fcc:	29803061 	st.w	$r1,$r3,12(0xc)
1c004fd0:	29802076 	st.w	$r22,$r3,8(0x8)
1c004fd4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c004fd8:	57ffb7ff 	bl	-76(0xfffffb4) # 1c004f8c <SDA_OUT>
1c004fdc:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004fe0:	02800404 	addi.w	$r4,$r0,1(0x1)
1c004fe4:	57c5fbff 	bl	-14856(0xfffc5f8) # 1c0015dc <gpio_write_pin>
1c004fe8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c004fec:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c004ff0:	57c5efff 	bl	-14868(0xfffc5ec) # 1c0015dc <gpio_write_pin>
1c004ff4:	57fec3ff 	bl	-320(0xffffec0) # 1c004eb4 <IIC_Delay>
1c004ff8:	00150005 	move	$r5,$r0
1c004ffc:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005000:	57c5dfff 	bl	-14884(0xfffc5dc) # 1c0015dc <gpio_write_pin>
1c005004:	57feb3ff 	bl	-336(0xffffeb0) # 1c004eb4 <IIC_Delay>
1c005008:	00150005 	move	$r5,$r0
1c00500c:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005010:	57c5cfff 	bl	-14900(0xfffc5cc) # 1c0015dc <gpio_write_pin>
1c005014:	03400000 	andi	$r0,$r0,0x0
1c005018:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00501c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005020:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005024:	4c000020 	jirl	$r0,$r1,0

1c005028 <IIC_Stop>:
IIC_Stop():
1c005028:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c00502c:	29803061 	st.w	$r1,$r3,12(0xc)
1c005030:	29802076 	st.w	$r22,$r3,8(0x8)
1c005034:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005038:	57ff57ff 	bl	-172(0xfffff54) # 1c004f8c <SDA_OUT>
1c00503c:	00150005 	move	$r5,$r0
1c005040:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005044:	57c59bff 	bl	-14952(0xfffc598) # 1c0015dc <gpio_write_pin>
1c005048:	00150005 	move	$r5,$r0
1c00504c:	02800404 	addi.w	$r4,$r0,1(0x1)
1c005050:	57c58fff 	bl	-14964(0xfffc58c) # 1c0015dc <gpio_write_pin>
1c005054:	57fe63ff 	bl	-416(0xffffe60) # 1c004eb4 <IIC_Delay>
1c005058:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00505c:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005060:	57c57fff 	bl	-14980(0xfffc57c) # 1c0015dc <gpio_write_pin>
1c005064:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005068:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00506c:	57c573ff 	bl	-14992(0xfffc570) # 1c0015dc <gpio_write_pin>
1c005070:	57fe47ff 	bl	-444(0xffffe44) # 1c004eb4 <IIC_Delay>
1c005074:	03400000 	andi	$r0,$r0,0x0
1c005078:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00507c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005080:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005084:	4c000020 	jirl	$r0,$r1,0

1c005088 <IIC_Wait_Ack>:
IIC_Wait_Ack():
1c005088:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00508c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005090:	29806076 	st.w	$r22,$r3,24(0x18)
1c005094:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005098:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00509c:	57fec3ff 	bl	-320(0xffffec0) # 1c004f5c <SDA_IN>
1c0050a0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0050a4:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0050a8:	57c537ff 	bl	-15052(0xfffc534) # 1c0015dc <gpio_write_pin>
1c0050ac:	57fe0bff 	bl	-504(0xffffe08) # 1c004eb4 <IIC_Delay>
1c0050b0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0050b4:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c0050b8:	57c527ff 	bl	-15068(0xfffc524) # 1c0015dc <gpio_write_pin>
1c0050bc:	57fdfbff 	bl	-520(0xffffdf8) # 1c004eb4 <IIC_Delay>
1c0050c0:	50002800 	b	40(0x28) # 1c0050e8 <IIC_Wait_Ack+0x60>
1c0050c4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0050c8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0050cc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0050d0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0050d4:	0283e80c 	addi.w	$r12,$r0,250(0xfa)
1c0050d8:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c0050e8 <IIC_Wait_Ack+0x60>
1c0050dc:	57ff4fff 	bl	-180(0xfffff4c) # 1c005028 <IIC_Stop>
1c0050e0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0050e4:	50002400 	b	36(0x24) # 1c005108 <IIC_Wait_Ack+0x80>
1c0050e8:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0050ec:	57c4a3ff 	bl	-15200(0xfffc4a0) # 1c00158c <gpio_get_pin>
1c0050f0:	0015008c 	move	$r12,$r4
1c0050f4:	47ffd19f 	bnez	$r12,-48(0x7fffd0) # 1c0050c4 <IIC_Wait_Ack+0x3c>
1c0050f8:	00150005 	move	$r5,$r0
1c0050fc:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005100:	57c4dfff 	bl	-15140(0xfffc4dc) # 1c0015dc <gpio_write_pin>
1c005104:	0015000c 	move	$r12,$r0
1c005108:	00150184 	move	$r4,$r12
1c00510c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005110:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005114:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005118:	4c000020 	jirl	$r0,$r1,0

1c00511c <IIC_Send_Byte>:
IIC_Send_Byte():
1c00511c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005120:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005124:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005128:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c00512c:	0015008c 	move	$r12,$r4
1c005130:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c005134:	57fe5bff 	bl	-424(0xffffe58) # 1c004f8c <SDA_OUT>
1c005138:	00150005 	move	$r5,$r0
1c00513c:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005140:	57c49fff 	bl	-15204(0xfffc49c) # 1c0015dc <gpio_write_pin>
1c005144:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005148:	50006000 	b	96(0x60) # 1c0051a8 <IIC_Send_Byte+0x8c>
1c00514c:	283f7ecc 	ld.b	$r12,$r22,-33(0xfdf)
1c005150:	64001580 	bge	$r12,$r0,20(0x14) # 1c005164 <IIC_Send_Byte+0x48>
1c005154:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005158:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00515c:	57c483ff 	bl	-15232(0xfffc480) # 1c0015dc <gpio_write_pin>
1c005160:	50001000 	b	16(0x10) # 1c005170 <IIC_Send_Byte+0x54>
1c005164:	00150005 	move	$r5,$r0
1c005168:	02800404 	addi.w	$r4,$r0,1(0x1)
1c00516c:	57c473ff 	bl	-15248(0xfffc470) # 1c0015dc <gpio_write_pin>
1c005170:	2a3f7ecc 	ld.bu	$r12,$r22,-33(0xfdf)
1c005174:	0040858c 	slli.w	$r12,$r12,0x1
1c005178:	293f7ecc 	st.b	$r12,$r22,-33(0xfdf)
1c00517c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005180:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005184:	57c45bff 	bl	-15272(0xfffc458) # 1c0015dc <gpio_write_pin>
1c005188:	57fd2fff 	bl	-724(0xffffd2c) # 1c004eb4 <IIC_Delay>
1c00518c:	00150005 	move	$r5,$r0
1c005190:	0280e404 	addi.w	$r4,$r0,57(0x39)
1c005194:	57c44bff 	bl	-15288(0xfffc448) # 1c0015dc <gpio_write_pin>
1c005198:	57fd1fff 	bl	-740(0xffffd1c) # 1c004eb4 <IIC_Delay>
1c00519c:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0051a0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0051a4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0051a8:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0051ac:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c0051b0:	6fff9d8d 	bgeu	$r12,$r13,-100(0x3ff9c) # 1c00514c <IIC_Send_Byte+0x30>
1c0051b4:	03400000 	andi	$r0,$r0,0x0
1c0051b8:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0051bc:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0051c0:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0051c4:	4c000020 	jirl	$r0,$r1,0

1c0051c8 <DHT11_Rst>:
DHT11_Rst():
1c0051c8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0051cc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0051d0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0051d4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0051d8:	5402ec00 	bl	748(0x2ec) # 1c0054c4 <DQ_OUT>
1c0051dc:	00150005 	move	$r5,$r0
1c0051e0:	02809004 	addi.w	$r4,$r0,36(0x24)
1c0051e4:	57c3fbff 	bl	-15368(0xfffc3f8) # 1c0015dc <gpio_write_pin>
1c0051e8:	02805004 	addi.w	$r4,$r0,20(0x14)
1c0051ec:	57e41bff 	bl	-7144(0xfffe418) # 1c003604 <delay_ms>
1c0051f0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0051f4:	02809004 	addi.w	$r4,$r0,36(0x24)
1c0051f8:	57c3e7ff 	bl	-15388(0xfffc3e4) # 1c0015dc <gpio_write_pin>
1c0051fc:	02807804 	addi.w	$r4,$r0,30(0x1e)
1c005200:	57e3cfff 	bl	-7220(0xfffe3cc) # 1c0035cc <delay_us>
1c005204:	03400000 	andi	$r0,$r0,0x0
1c005208:	28803061 	ld.w	$r1,$r3,12(0xc)
1c00520c:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005210:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005214:	4c000020 	jirl	$r0,$r1,0

1c005218 <DHT11_Check>:
DHT11_Check():
1c005218:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c00521c:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005220:	29806076 	st.w	$r22,$r3,24(0x18)
1c005224:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005228:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00522c:	5402c800 	bl	712(0x2c8) # 1c0054f4 <DQ_IN>
1c005230:	50001000 	b	16(0x10) # 1c005240 <DHT11_Check+0x28>
1c005234:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005238:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00523c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005240:	02809004 	addi.w	$r4,$r0,36(0x24)
1c005244:	57c34bff 	bl	-15544(0xfffc348) # 1c00158c <gpio_get_pin>
1c005248:	0015008c 	move	$r12,$r4
1c00524c:	40001180 	beqz	$r12,16(0x10) # 1c00525c <DHT11_Check+0x44>
1c005250:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005254:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c005258:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c005234 <DHT11_Check+0x1c>
1c00525c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005260:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c005264:	6c000d8d 	bgeu	$r12,$r13,12(0xc) # 1c005270 <DHT11_Check+0x58>
1c005268:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c00526c:	50004c00 	b	76(0x4c) # 1c0052b8 <DHT11_Check+0xa0>
1c005270:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005274:	50001000 	b	16(0x10) # 1c005284 <DHT11_Check+0x6c>
1c005278:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00527c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005280:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005284:	02809004 	addi.w	$r4,$r0,36(0x24)
1c005288:	57c307ff 	bl	-15612(0xfffc304) # 1c00158c <gpio_get_pin>
1c00528c:	0015008c 	move	$r12,$r4
1c005290:	44001180 	bnez	$r12,16(0x10) # 1c0052a0 <DHT11_Check+0x88>
1c005294:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005298:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c00529c:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c005278 <DHT11_Check+0x60>
1c0052a0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0052a4:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c0052a8:	6c000d8d 	bgeu	$r12,$r13,12(0xc) # 1c0052b4 <DHT11_Check+0x9c>
1c0052ac:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0052b0:	50000800 	b	8(0x8) # 1c0052b8 <DHT11_Check+0xa0>
1c0052b4:	0015000c 	move	$r12,$r0
1c0052b8:	00150184 	move	$r4,$r12
1c0052bc:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0052c0:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0052c4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0052c8:	4c000020 	jirl	$r0,$r1,0

1c0052cc <DHT11_Read_Bit>:
DHT11_Read_Bit():
1c0052cc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0052d0:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0052d4:	29806076 	st.w	$r22,$r3,24(0x18)
1c0052d8:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0052dc:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0052e0:	50001000 	b	16(0x10) # 1c0052f0 <DHT11_Read_Bit+0x24>
1c0052e4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0052e8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0052ec:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0052f0:	02809004 	addi.w	$r4,$r0,36(0x24)
1c0052f4:	57c29bff 	bl	-15720(0xfffc298) # 1c00158c <gpio_get_pin>
1c0052f8:	0015008c 	move	$r12,$r4
1c0052fc:	40001180 	beqz	$r12,16(0x10) # 1c00530c <DHT11_Read_Bit+0x40>
1c005300:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005304:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c005308:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c0052e4 <DHT11_Read_Bit+0x18>
1c00530c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005310:	50001000 	b	16(0x10) # 1c005320 <DHT11_Read_Bit+0x54>
1c005314:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005318:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00531c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005320:	02809004 	addi.w	$r4,$r0,36(0x24)
1c005324:	57c26bff 	bl	-15768(0xfffc268) # 1c00158c <gpio_get_pin>
1c005328:	0015008c 	move	$r12,$r4
1c00532c:	44001180 	bnez	$r12,16(0x10) # 1c00533c <DHT11_Read_Bit+0x70>
1c005330:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005334:	02818c0c 	addi.w	$r12,$r0,99(0x63)
1c005338:	6fffdd8d 	bgeu	$r12,$r13,-36(0x3ffdc) # 1c005314 <DHT11_Read_Bit+0x48>
1c00533c:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c005340:	57e28fff 	bl	-7540(0xfffe28c) # 1c0035cc <delay_us>
1c005344:	02809004 	addi.w	$r4,$r0,36(0x24)
1c005348:	57c247ff 	bl	-15804(0xfffc244) # 1c00158c <gpio_get_pin>
1c00534c:	0015008c 	move	$r12,$r4
1c005350:	40000d80 	beqz	$r12,12(0xc) # 1c00535c <DHT11_Read_Bit+0x90>
1c005354:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005358:	50000800 	b	8(0x8) # 1c005360 <DHT11_Read_Bit+0x94>
1c00535c:	0015000c 	move	$r12,$r0
1c005360:	00150184 	move	$r4,$r12
1c005364:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005368:	28806076 	ld.w	$r22,$r3,24(0x18)
1c00536c:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005370:	4c000020 	jirl	$r0,$r1,0

1c005374 <DHT11_Read_Byte>:
DHT11_Read_Byte():
1c005374:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005378:	29807061 	st.w	$r1,$r3,28(0x1c)
1c00537c:	29806076 	st.w	$r22,$r3,24(0x18)
1c005380:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005384:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005388:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c00538c:	50003400 	b	52(0x34) # 1c0053c0 <DHT11_Read_Byte+0x4c>
1c005390:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005394:	0040858c 	slli.w	$r12,$r12,0x1
1c005398:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c00539c:	57ff33ff 	bl	-208(0xfffff30) # 1c0052cc <DHT11_Read_Bit>
1c0053a0:	0015008c 	move	$r12,$r4
1c0053a4:	0015018d 	move	$r13,$r12
1c0053a8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0053ac:	001531ac 	or	$r12,$r13,$r12
1c0053b0:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0053b4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0053b8:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0053bc:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0053c0:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c0053c4:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c0053c8:	6fffc98d 	bgeu	$r12,$r13,-56(0x3ffc8) # 1c005390 <DHT11_Read_Byte+0x1c>
1c0053cc:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c0053d0:	00150184 	move	$r4,$r12
1c0053d4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0053d8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0053dc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0053e0:	4c000020 	jirl	$r0,$r1,0

1c0053e4 <DHT11_Read_Data>:
DHT11_Read_Data():
1c0053e4:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0053e8:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0053ec:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0053f0:	29809077 	st.w	$r23,$r3,36(0x24)
1c0053f4:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0053f8:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0053fc:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c005400:	57ddbfff 	bl	-8772(0xfffddbc) # 1c0031bc <DisableInt>
1c005404:	57fdc7ff 	bl	-572(0xffffdc4) # 1c0051c8 <DHT11_Rst>
1c005408:	57fe13ff 	bl	-496(0xffffe10) # 1c005218 <DHT11_Check>
1c00540c:	0015008c 	move	$r12,$r4
1c005410:	44008d80 	bnez	$r12,140(0x8c) # 1c00549c <DHT11_Read_Data+0xb8>
1c005414:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005418:	50002800 	b	40(0x28) # 1c005440 <DHT11_Read_Data+0x5c>
1c00541c:	2a3fbed7 	ld.bu	$r23,$r22,-17(0xfef)
1c005420:	57ff57ff 	bl	-172(0xfffff54) # 1c005374 <DHT11_Read_Byte>
1c005424:	0015008c 	move	$r12,$r4
1c005428:	02bfc2cd 	addi.w	$r13,$r22,-16(0xff0)
1c00542c:	00105dad 	add.w	$r13,$r13,$r23
1c005430:	293fe1ac 	st.b	$r12,$r13,-8(0xff8)
1c005434:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005438:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00543c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005440:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005444:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c005448:	6fffd58d 	bgeu	$r12,$r13,-44(0x3ffd4) # 1c00541c <DHT11_Read_Data+0x38>
1c00544c:	57dd97ff 	bl	-8812(0xfffdd94) # 1c0031e0 <EnableInt>
1c005450:	2a3fa2cc 	ld.bu	$r12,$r22,-24(0xfe8)
1c005454:	0015018d 	move	$r13,$r12
1c005458:	2a3fa6cc 	ld.bu	$r12,$r22,-23(0xfe9)
1c00545c:	001031ac 	add.w	$r12,$r13,$r12
1c005460:	2a3faacd 	ld.bu	$r13,$r22,-22(0xfea)
1c005464:	0010358c 	add.w	$r12,$r12,$r13
1c005468:	2a3faecd 	ld.bu	$r13,$r22,-21(0xfeb)
1c00546c:	0010358c 	add.w	$r12,$r12,$r13
1c005470:	2a3fb2cd 	ld.bu	$r13,$r22,-20(0xfec)
1c005474:	5c00358d 	bne	$r12,$r13,52(0x34) # 1c0054a8 <DHT11_Read_Data+0xc4>
1c005478:	2a3fa2cc 	ld.bu	$r12,$r22,-24(0xfe8)
1c00547c:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005480:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005484:	2940018d 	st.h	$r13,$r12,0
1c005488:	2a3faacc 	ld.bu	$r12,$r22,-22(0xfea)
1c00548c:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005490:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c005494:	2940018d 	st.h	$r13,$r12,0
1c005498:	50001000 	b	16(0x10) # 1c0054a8 <DHT11_Read_Data+0xc4>
1c00549c:	57dd47ff 	bl	-8892(0xfffdd44) # 1c0031e0 <EnableInt>
1c0054a0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0054a4:	50000800 	b	8(0x8) # 1c0054ac <DHT11_Read_Data+0xc8>
1c0054a8:	0015000c 	move	$r12,$r0
1c0054ac:	00150184 	move	$r4,$r12
1c0054b0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0054b4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0054b8:	28809077 	ld.w	$r23,$r3,36(0x24)
1c0054bc:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0054c0:	4c000020 	jirl	$r0,$r1,0

1c0054c4 <DQ_OUT>:
DQ_OUT():
1c0054c4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0054c8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0054cc:	29802076 	st.w	$r22,$r3,8(0x8)
1c0054d0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0054d4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0054d8:	02809004 	addi.w	$r4,$r0,36(0x24)
1c0054dc:	57c387ff 	bl	-15484(0xfffc384) # 1c001860 <gpio_set_direction>
1c0054e0:	03400000 	andi	$r0,$r0,0x0
1c0054e4:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0054e8:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0054ec:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0054f0:	4c000020 	jirl	$r0,$r1,0

1c0054f4 <DQ_IN>:
DQ_IN():
1c0054f4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0054f8:	29803061 	st.w	$r1,$r3,12(0xc)
1c0054fc:	29802076 	st.w	$r22,$r3,8(0x8)
1c005500:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005504:	00150005 	move	$r5,$r0
1c005508:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00550c:	57c357ff 	bl	-15532(0xfffc354) # 1c001860 <gpio_set_direction>
1c005510:	03400000 	andi	$r0,$r0,0x0
1c005514:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005518:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00551c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005520:	4c000020 	jirl	$r0,$r1,0

1c005524 <DHT11_Hardware_Init>:
DHT11_Hardware_Init():
1c005524:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005528:	29803061 	st.w	$r1,$r3,12(0xc)
1c00552c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005530:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005534:	02800405 	addi.w	$r5,$r0,1(0x1)
1c005538:	02809004 	addi.w	$r4,$r0,36(0x24)
1c00553c:	57c327ff 	bl	-15580(0xfffc324) # 1c001860 <gpio_set_direction>
1c005540:	03400000 	andi	$r0,$r0,0x0
1c005544:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005548:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00554c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005550:	4c000020 	jirl	$r0,$r1,0

1c005554 <DHT11_Software_Init>:
DHT11_Software_Init():
1c005554:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005558:	29803061 	st.w	$r1,$r3,12(0xc)
1c00555c:	29802076 	st.w	$r22,$r3,8(0x8)
1c005560:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005564:	57fc67ff 	bl	-924(0xffffc64) # 1c0051c8 <DHT11_Rst>
1c005568:	03400000 	andi	$r0,$r0,0x0
1c00556c:	57fcafff 	bl	-852(0xffffcac) # 1c005218 <DHT11_Check>
1c005570:	0015008c 	move	$r12,$r4
1c005574:	47fff99f 	bnez	$r12,-8(0x7ffff8) # 1c00556c <DHT11_Software_Init+0x18>
1c005578:	03400000 	andi	$r0,$r0,0x0
1c00557c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005580:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005584:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005588:	4c000020 	jirl	$r0,$r1,0

1c00558c <DHT11_Init>:
DHT11_Init():
1c00558c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005590:	29803061 	st.w	$r1,$r3,12(0xc)
1c005594:	29802076 	st.w	$r22,$r3,8(0x8)
1c005598:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00559c:	57ff8bff 	bl	-120(0xfffff88) # 1c005524 <DHT11_Hardware_Init>
1c0055a0:	57ffb7ff 	bl	-76(0xfffffb4) # 1c005554 <DHT11_Software_Init>
1c0055a4:	03400000 	andi	$r0,$r0,0x0
1c0055a8:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0055ac:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0055b0:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0055b4:	4c000020 	jirl	$r0,$r1,0

1c0055b8 <LED_Init>:
LED_Init():
1c0055b8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0055bc:	29803061 	st.w	$r1,$r3,12(0xc)
1c0055c0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0055c4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0055c8:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055cc:	02805004 	addi.w	$r4,$r0,20(0x14)
1c0055d0:	57c293ff 	bl	-15728(0xfffc290) # 1c001860 <gpio_set_direction>
1c0055d4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055d8:	02807004 	addi.w	$r4,$r0,28(0x1c)
1c0055dc:	57c287ff 	bl	-15740(0xfffc284) # 1c001860 <gpio_set_direction>
1c0055e0:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055e4:	02806c04 	addi.w	$r4,$r0,27(0x1b)
1c0055e8:	57c27bff 	bl	-15752(0xfffc278) # 1c001860 <gpio_set_direction>
1c0055ec:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0055f0:	02806804 	addi.w	$r4,$r0,26(0x1a)
1c0055f4:	57c26fff 	bl	-15764(0xfffc26c) # 1c001860 <gpio_set_direction>
1c0055f8:	03400000 	andi	$r0,$r0,0x0
1c0055fc:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005600:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005604:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005608:	4c000020 	jirl	$r0,$r1,0

1c00560c <KEY_Init>:
KEY_Init():
1c00560c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005610:	29803061 	st.w	$r1,$r3,12(0xc)
1c005614:	29802076 	st.w	$r22,$r3,8(0x8)
1c005618:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00561c:	00150005 	move	$r5,$r0
1c005620:	02805804 	addi.w	$r4,$r0,22(0x16)
1c005624:	57c23fff 	bl	-15812(0xfffc23c) # 1c001860 <gpio_set_direction>
1c005628:	00150005 	move	$r5,$r0
1c00562c:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c005630:	57c233ff 	bl	-15824(0xfffc230) # 1c001860 <gpio_set_direction>
1c005634:	00150005 	move	$r5,$r0
1c005638:	02806004 	addi.w	$r4,$r0,24(0x18)
1c00563c:	57c227ff 	bl	-15836(0xfffc224) # 1c001860 <gpio_set_direction>
1c005640:	00150005 	move	$r5,$r0
1c005644:	02806404 	addi.w	$r4,$r0,25(0x19)
1c005648:	57c21bff 	bl	-15848(0xfffc218) # 1c001860 <gpio_set_direction>
1c00564c:	03400000 	andi	$r0,$r0,0x0
1c005650:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005654:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005658:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00565c:	4c000020 	jirl	$r0,$r1,0

1c005660 <KEY_Scan>:
KEY_Scan():
1c005660:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005664:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005668:	29806076 	st.w	$r22,$r3,24(0x18)
1c00566c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c005670:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005674:	02805804 	addi.w	$r4,$r0,22(0x16)
1c005678:	57bf17ff 	bl	-16620(0xfffbf14) # 1c00158c <gpio_get_pin>
1c00567c:	0015008c 	move	$r12,$r4
1c005680:	44003d80 	bnez	$r12,60(0x3c) # 1c0056bc <KEY_Scan+0x5c>
1c005684:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005688:	57df7fff 	bl	-8324(0xfffdf7c) # 1c003604 <delay_ms>
1c00568c:	02805804 	addi.w	$r4,$r0,22(0x16)
1c005690:	57beffff 	bl	-16644(0xfffbefc) # 1c00158c <gpio_get_pin>
1c005694:	0015008c 	move	$r12,$r4
1c005698:	44000d80 	bnez	$r12,12(0xc) # 1c0056a4 <KEY_Scan+0x44>
1c00569c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0056a0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0056a4:	03400000 	andi	$r0,$r0,0x0
1c0056a8:	02805804 	addi.w	$r4,$r0,22(0x16)
1c0056ac:	57bee3ff 	bl	-16672(0xfffbee0) # 1c00158c <gpio_get_pin>
1c0056b0:	0015008c 	move	$r12,$r4
1c0056b4:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c0056a8 <KEY_Scan+0x48>
1c0056b8:	5000d800 	b	216(0xd8) # 1c005790 <KEY_Scan+0x130>
1c0056bc:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c0056c0:	57becfff 	bl	-16692(0xfffbecc) # 1c00158c <gpio_get_pin>
1c0056c4:	0015008c 	move	$r12,$r4
1c0056c8:	44003d80 	bnez	$r12,60(0x3c) # 1c005704 <KEY_Scan+0xa4>
1c0056cc:	02802804 	addi.w	$r4,$r0,10(0xa)
1c0056d0:	57df37ff 	bl	-8396(0xfffdf34) # 1c003604 <delay_ms>
1c0056d4:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c0056d8:	57beb7ff 	bl	-16716(0xfffbeb4) # 1c00158c <gpio_get_pin>
1c0056dc:	0015008c 	move	$r12,$r4
1c0056e0:	44000d80 	bnez	$r12,12(0xc) # 1c0056ec <KEY_Scan+0x8c>
1c0056e4:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c0056e8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0056ec:	03400000 	andi	$r0,$r0,0x0
1c0056f0:	02805c04 	addi.w	$r4,$r0,23(0x17)
1c0056f4:	57be9bff 	bl	-16744(0xfffbe98) # 1c00158c <gpio_get_pin>
1c0056f8:	0015008c 	move	$r12,$r4
1c0056fc:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c0056f0 <KEY_Scan+0x90>
1c005700:	50009000 	b	144(0x90) # 1c005790 <KEY_Scan+0x130>
1c005704:	02806004 	addi.w	$r4,$r0,24(0x18)
1c005708:	57be87ff 	bl	-16764(0xfffbe84) # 1c00158c <gpio_get_pin>
1c00570c:	0015008c 	move	$r12,$r4
1c005710:	44003d80 	bnez	$r12,60(0x3c) # 1c00574c <KEY_Scan+0xec>
1c005714:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005718:	57deefff 	bl	-8468(0xfffdeec) # 1c003604 <delay_ms>
1c00571c:	02806004 	addi.w	$r4,$r0,24(0x18)
1c005720:	57be6fff 	bl	-16788(0xfffbe6c) # 1c00158c <gpio_get_pin>
1c005724:	0015008c 	move	$r12,$r4
1c005728:	44000d80 	bnez	$r12,12(0xc) # 1c005734 <KEY_Scan+0xd4>
1c00572c:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c005730:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005734:	03400000 	andi	$r0,$r0,0x0
1c005738:	02806004 	addi.w	$r4,$r0,24(0x18)
1c00573c:	57be53ff 	bl	-16816(0xfffbe50) # 1c00158c <gpio_get_pin>
1c005740:	0015008c 	move	$r12,$r4
1c005744:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c005738 <KEY_Scan+0xd8>
1c005748:	50004800 	b	72(0x48) # 1c005790 <KEY_Scan+0x130>
1c00574c:	02806404 	addi.w	$r4,$r0,25(0x19)
1c005750:	57be3fff 	bl	-16836(0xfffbe3c) # 1c00158c <gpio_get_pin>
1c005754:	0015008c 	move	$r12,$r4
1c005758:	44003980 	bnez	$r12,56(0x38) # 1c005790 <KEY_Scan+0x130>
1c00575c:	02802804 	addi.w	$r4,$r0,10(0xa)
1c005760:	57dea7ff 	bl	-8540(0xfffdea4) # 1c003604 <delay_ms>
1c005764:	02806404 	addi.w	$r4,$r0,25(0x19)
1c005768:	57be27ff 	bl	-16860(0xfffbe24) # 1c00158c <gpio_get_pin>
1c00576c:	0015008c 	move	$r12,$r4
1c005770:	44000d80 	bnez	$r12,12(0xc) # 1c00577c <KEY_Scan+0x11c>
1c005774:	0280100c 	addi.w	$r12,$r0,4(0x4)
1c005778:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c00577c:	03400000 	andi	$r0,$r0,0x0
1c005780:	02806404 	addi.w	$r4,$r0,25(0x19)
1c005784:	57be0bff 	bl	-16888(0xfffbe08) # 1c00158c <gpio_get_pin>
1c005788:	0015008c 	move	$r12,$r4
1c00578c:	43fff59f 	beqz	$r12,-12(0x7ffff4) # 1c005780 <KEY_Scan+0x120>
1c005790:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005794:	00150184 	move	$r4,$r12
1c005798:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c00579c:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0057a0:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0057a4:	4c000020 	jirl	$r0,$r1,0

1c0057a8 <OLED_Hardware_Init>:
OLED_Hardware_Init():
1c0057a8:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c0057ac:	29803061 	st.w	$r1,$r3,12(0xc)
1c0057b0:	29802076 	st.w	$r22,$r3,8(0x8)
1c0057b4:	02804076 	addi.w	$r22,$r3,16(0x10)
1c0057b8:	57f73bff 	bl	-2248(0xffff738) # 1c004ef0 <IIC_Init>
1c0057bc:	03400000 	andi	$r0,$r0,0x0
1c0057c0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0057c4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0057c8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0057cc:	4c000020 	jirl	$r0,$r1,0

1c0057d0 <OLED_WR_Byte>:
OLED_WR_Byte():
1c0057d0:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0057d4:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0057d8:	29806076 	st.w	$r22,$r3,24(0x18)
1c0057dc:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0057e0:	0015008c 	move	$r12,$r4
1c0057e4:	001500ad 	move	$r13,$r5
1c0057e8:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0057ec:	001501ac 	move	$r12,$r13
1c0057f0:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c0057f4:	57f7d7ff 	bl	-2092(0xffff7d4) # 1c004fc8 <IIC_Start>
1c0057f8:	0281e004 	addi.w	$r4,$r0,120(0x78)
1c0057fc:	57f923ff 	bl	-1760(0xffff920) # 1c00511c <IIC_Send_Byte>
1c005800:	57f88bff 	bl	-1912(0xffff888) # 1c005088 <IIC_Wait_Ack>
1c005804:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005808:	00150184 	move	$r4,$r12
1c00580c:	57f913ff 	bl	-1776(0xffff910) # 1c00511c <IIC_Send_Byte>
1c005810:	57f87bff 	bl	-1928(0xffff878) # 1c005088 <IIC_Wait_Ack>
1c005814:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005818:	00150184 	move	$r4,$r12
1c00581c:	57f903ff 	bl	-1792(0xffff900) # 1c00511c <IIC_Send_Byte>
1c005820:	57f86bff 	bl	-1944(0xffff868) # 1c005088 <IIC_Wait_Ack>
1c005824:	57f807ff 	bl	-2044(0xffff804) # 1c005028 <IIC_Stop>
1c005828:	03400000 	andi	$r0,$r0,0x0
1c00582c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005830:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005834:	02808063 	addi.w	$r3,$r3,32(0x20)
1c005838:	4c000020 	jirl	$r0,$r1,0

1c00583c <OLED_Set_Pos>:
OLED_Set_Pos():
1c00583c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c005840:	29807061 	st.w	$r1,$r3,28(0x1c)
1c005844:	29806076 	st.w	$r22,$r3,24(0x18)
1c005848:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00584c:	0015008c 	move	$r12,$r4
1c005850:	001500ad 	move	$r13,$r5
1c005854:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005858:	001501ac 	move	$r12,$r13
1c00585c:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005860:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005864:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c005868:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00586c:	00150005 	move	$r5,$r0
1c005870:	00150184 	move	$r4,$r12
1c005874:	57ff5fff 	bl	-164(0xfffff5c) # 1c0057d0 <OLED_WR_Byte>
1c005878:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00587c:	0044918c 	srli.w	$r12,$r12,0x4
1c005880:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005884:	0380418c 	ori	$r12,$r12,0x10
1c005888:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00588c:	00150005 	move	$r5,$r0
1c005890:	00150184 	move	$r4,$r12
1c005894:	57ff3fff 	bl	-196(0xfffff3c) # 1c0057d0 <OLED_WR_Byte>
1c005898:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00589c:	03403d8c 	andi	$r12,$r12,0xf
1c0058a0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0058a4:	00150005 	move	$r5,$r0
1c0058a8:	00150184 	move	$r4,$r12
1c0058ac:	57ff27ff 	bl	-220(0xfffff24) # 1c0057d0 <OLED_WR_Byte>
1c0058b0:	03400000 	andi	$r0,$r0,0x0
1c0058b4:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c0058b8:	28806076 	ld.w	$r22,$r3,24(0x18)
1c0058bc:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0058c0:	4c000020 	jirl	$r0,$r1,0

1c0058c4 <OLED_Clear>:
OLED_Clear():
1c0058c4:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0058c8:	29807061 	st.w	$r1,$r3,28(0x1c)
1c0058cc:	29806076 	st.w	$r22,$r3,24(0x18)
1c0058d0:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0058d4:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0058d8:	50006800 	b	104(0x68) # 1c005940 <OLED_Clear+0x7c>
1c0058dc:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c0058e0:	02bec18c 	addi.w	$r12,$r12,-80(0xfb0)
1c0058e4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c0058e8:	00150005 	move	$r5,$r0
1c0058ec:	00150184 	move	$r4,$r12
1c0058f0:	57fee3ff 	bl	-288(0xffffee0) # 1c0057d0 <OLED_WR_Byte>
1c0058f4:	00150005 	move	$r5,$r0
1c0058f8:	02800804 	addi.w	$r4,$r0,2(0x2)
1c0058fc:	57fed7ff 	bl	-300(0xffffed4) # 1c0057d0 <OLED_WR_Byte>
1c005900:	00150005 	move	$r5,$r0
1c005904:	02804004 	addi.w	$r4,$r0,16(0x10)
1c005908:	57fecbff 	bl	-312(0xffffec8) # 1c0057d0 <OLED_WR_Byte>
1c00590c:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005910:	50001c00 	b	28(0x1c) # 1c00592c <OLED_Clear+0x68>
1c005914:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005918:	00150004 	move	$r4,$r0
1c00591c:	57feb7ff 	bl	-332(0xffffeb4) # 1c0057d0 <OLED_WR_Byte>
1c005920:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005924:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005928:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c00592c:	283fbacc 	ld.b	$r12,$r22,-18(0xfee)
1c005930:	67ffe580 	bge	$r12,$r0,-28(0x3ffe4) # 1c005914 <OLED_Clear+0x50>
1c005934:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005938:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00593c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005940:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005944:	02801c0c 	addi.w	$r12,$r0,7(0x7)
1c005948:	6fff958d 	bgeu	$r12,$r13,-108(0x3ff94) # 1c0058dc <OLED_Clear+0x18>
1c00594c:	03400000 	andi	$r0,$r0,0x0
1c005950:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c005954:	28806076 	ld.w	$r22,$r3,24(0x18)
1c005958:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00595c:	4c000020 	jirl	$r0,$r1,0

1c005960 <OLED_Init>:
OLED_Init():
1c005960:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c005964:	29803061 	st.w	$r1,$r3,12(0xc)
1c005968:	29802076 	st.w	$r22,$r3,8(0x8)
1c00596c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c005970:	57fe3bff 	bl	-456(0xffffe38) # 1c0057a8 <OLED_Hardware_Init>
1c005974:	02819004 	addi.w	$r4,$r0,100(0x64)
1c005978:	57dc8fff 	bl	-9076(0xfffdc8c) # 1c003604 <delay_ms>
1c00597c:	57ff4bff 	bl	-184(0xfffff48) # 1c0058c4 <OLED_Clear>
1c005980:	00150005 	move	$r5,$r0
1c005984:	00150004 	move	$r4,$r0
1c005988:	57feb7ff 	bl	-332(0xffffeb4) # 1c00583c <OLED_Set_Pos>
1c00598c:	00150005 	move	$r5,$r0
1c005990:	0282b804 	addi.w	$r4,$r0,174(0xae)
1c005994:	57fe3fff 	bl	-452(0xffffe3c) # 1c0057d0 <OLED_WR_Byte>
1c005998:	00150005 	move	$r5,$r0
1c00599c:	00150004 	move	$r4,$r0
1c0059a0:	57fe33ff 	bl	-464(0xffffe30) # 1c0057d0 <OLED_WR_Byte>
1c0059a4:	00150005 	move	$r5,$r0
1c0059a8:	02804004 	addi.w	$r4,$r0,16(0x10)
1c0059ac:	57fe27ff 	bl	-476(0xffffe24) # 1c0057d0 <OLED_WR_Byte>
1c0059b0:	00150005 	move	$r5,$r0
1c0059b4:	02810004 	addi.w	$r4,$r0,64(0x40)
1c0059b8:	57fe1bff 	bl	-488(0xffffe18) # 1c0057d0 <OLED_WR_Byte>
1c0059bc:	00150005 	move	$r5,$r0
1c0059c0:	02820404 	addi.w	$r4,$r0,129(0x81)
1c0059c4:	57fe0fff 	bl	-500(0xffffe0c) # 1c0057d0 <OLED_WR_Byte>
1c0059c8:	00150005 	move	$r5,$r0
1c0059cc:	02833c04 	addi.w	$r4,$r0,207(0xcf)
1c0059d0:	57fe03ff 	bl	-512(0xffffe00) # 1c0057d0 <OLED_WR_Byte>
1c0059d4:	00150005 	move	$r5,$r0
1c0059d8:	02828404 	addi.w	$r4,$r0,161(0xa1)
1c0059dc:	57fdf7ff 	bl	-524(0xffffdf4) # 1c0057d0 <OLED_WR_Byte>
1c0059e0:	00150005 	move	$r5,$r0
1c0059e4:	02832004 	addi.w	$r4,$r0,200(0xc8)
1c0059e8:	57fdebff 	bl	-536(0xffffde8) # 1c0057d0 <OLED_WR_Byte>
1c0059ec:	00150005 	move	$r5,$r0
1c0059f0:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c0059f4:	57fddfff 	bl	-548(0xffffddc) # 1c0057d0 <OLED_WR_Byte>
1c0059f8:	00150005 	move	$r5,$r0
1c0059fc:	0282a004 	addi.w	$r4,$r0,168(0xa8)
1c005a00:	57fdd3ff 	bl	-560(0xffffdd0) # 1c0057d0 <OLED_WR_Byte>
1c005a04:	00150005 	move	$r5,$r0
1c005a08:	0280fc04 	addi.w	$r4,$r0,63(0x3f)
1c005a0c:	57fdc7ff 	bl	-572(0xffffdc4) # 1c0057d0 <OLED_WR_Byte>
1c005a10:	00150005 	move	$r5,$r0
1c005a14:	02820404 	addi.w	$r4,$r0,129(0x81)
1c005a18:	57fdbbff 	bl	-584(0xffffdb8) # 1c0057d0 <OLED_WR_Byte>
1c005a1c:	00150005 	move	$r5,$r0
1c005a20:	0283fc04 	addi.w	$r4,$r0,255(0xff)
1c005a24:	57fdafff 	bl	-596(0xffffdac) # 1c0057d0 <OLED_WR_Byte>
1c005a28:	00150005 	move	$r5,$r0
1c005a2c:	02834c04 	addi.w	$r4,$r0,211(0xd3)
1c005a30:	57fda3ff 	bl	-608(0xffffda0) # 1c0057d0 <OLED_WR_Byte>
1c005a34:	00150005 	move	$r5,$r0
1c005a38:	00150004 	move	$r4,$r0
1c005a3c:	57fd97ff 	bl	-620(0xffffd94) # 1c0057d0 <OLED_WR_Byte>
1c005a40:	00150005 	move	$r5,$r0
1c005a44:	02835404 	addi.w	$r4,$r0,213(0xd5)
1c005a48:	57fd8bff 	bl	-632(0xffffd88) # 1c0057d0 <OLED_WR_Byte>
1c005a4c:	00150005 	move	$r5,$r0
1c005a50:	02820004 	addi.w	$r4,$r0,128(0x80)
1c005a54:	57fd7fff 	bl	-644(0xffffd7c) # 1c0057d0 <OLED_WR_Byte>
1c005a58:	00150005 	move	$r5,$r0
1c005a5c:	02836404 	addi.w	$r4,$r0,217(0xd9)
1c005a60:	57fd73ff 	bl	-656(0xffffd70) # 1c0057d0 <OLED_WR_Byte>
1c005a64:	00150005 	move	$r5,$r0
1c005a68:	0283c404 	addi.w	$r4,$r0,241(0xf1)
1c005a6c:	57fd67ff 	bl	-668(0xffffd64) # 1c0057d0 <OLED_WR_Byte>
1c005a70:	00150005 	move	$r5,$r0
1c005a74:	02836804 	addi.w	$r4,$r0,218(0xda)
1c005a78:	57fd5bff 	bl	-680(0xffffd58) # 1c0057d0 <OLED_WR_Byte>
1c005a7c:	00150005 	move	$r5,$r0
1c005a80:	02804804 	addi.w	$r4,$r0,18(0x12)
1c005a84:	57fd4fff 	bl	-692(0xffffd4c) # 1c0057d0 <OLED_WR_Byte>
1c005a88:	00150005 	move	$r5,$r0
1c005a8c:	02836c04 	addi.w	$r4,$r0,219(0xdb)
1c005a90:	57fd43ff 	bl	-704(0xffffd40) # 1c0057d0 <OLED_WR_Byte>
1c005a94:	00150005 	move	$r5,$r0
1c005a98:	02810004 	addi.w	$r4,$r0,64(0x40)
1c005a9c:	57fd37ff 	bl	-716(0xffffd34) # 1c0057d0 <OLED_WR_Byte>
1c005aa0:	00150005 	move	$r5,$r0
1c005aa4:	02808004 	addi.w	$r4,$r0,32(0x20)
1c005aa8:	57fd2bff 	bl	-728(0xffffd28) # 1c0057d0 <OLED_WR_Byte>
1c005aac:	00150005 	move	$r5,$r0
1c005ab0:	02800804 	addi.w	$r4,$r0,2(0x2)
1c005ab4:	57fd1fff 	bl	-740(0xffffd1c) # 1c0057d0 <OLED_WR_Byte>
1c005ab8:	00150005 	move	$r5,$r0
1c005abc:	02823404 	addi.w	$r4,$r0,141(0x8d)
1c005ac0:	57fd13ff 	bl	-752(0xffffd10) # 1c0057d0 <OLED_WR_Byte>
1c005ac4:	00150005 	move	$r5,$r0
1c005ac8:	02805004 	addi.w	$r4,$r0,20(0x14)
1c005acc:	57fd07ff 	bl	-764(0xffffd04) # 1c0057d0 <OLED_WR_Byte>
1c005ad0:	00150005 	move	$r5,$r0
1c005ad4:	02829004 	addi.w	$r4,$r0,164(0xa4)
1c005ad8:	57fcfbff 	bl	-776(0xffffcf8) # 1c0057d0 <OLED_WR_Byte>
1c005adc:	00150005 	move	$r5,$r0
1c005ae0:	02829804 	addi.w	$r4,$r0,166(0xa6)
1c005ae4:	57fcefff 	bl	-788(0xffffcec) # 1c0057d0 <OLED_WR_Byte>
1c005ae8:	00150005 	move	$r5,$r0
1c005aec:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c005af0:	57fce3ff 	bl	-800(0xffffce0) # 1c0057d0 <OLED_WR_Byte>
1c005af4:	00150005 	move	$r5,$r0
1c005af8:	0282bc04 	addi.w	$r4,$r0,175(0xaf)
1c005afc:	57fcd7ff 	bl	-812(0xffffcd4) # 1c0057d0 <OLED_WR_Byte>
1c005b00:	57fdc7ff 	bl	-572(0xffffdc4) # 1c0058c4 <OLED_Clear>
1c005b04:	00150005 	move	$r5,$r0
1c005b08:	00150004 	move	$r4,$r0
1c005b0c:	57fd33ff 	bl	-720(0xffffd30) # 1c00583c <OLED_Set_Pos>
1c005b10:	03400000 	andi	$r0,$r0,0x0
1c005b14:	28803061 	ld.w	$r1,$r3,12(0xc)
1c005b18:	28802076 	ld.w	$r22,$r3,8(0x8)
1c005b1c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c005b20:	4c000020 	jirl	$r0,$r1,0

1c005b24 <OLED_ShowChar>:
OLED_ShowChar():
1c005b24:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005b28:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005b2c:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005b30:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005b34:	0015008c 	move	$r12,$r4
1c005b38:	001500af 	move	$r15,$r5
1c005b3c:	001500ce 	move	$r14,$r6
1c005b40:	001500ed 	move	$r13,$r7
1c005b44:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005b48:	001501ec 	move	$r12,$r15
1c005b4c:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c005b50:	001501cc 	move	$r12,$r14
1c005b54:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c005b58:	001501ac 	move	$r12,$r13
1c005b5c:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c005b60:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005b64:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005b68:	2a3f6acd 	ld.bu	$r13,$r22,-38(0xfda)
1c005b6c:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c005b70:	58000dac 	beq	$r13,$r12,12(0xc) # 1c005b7c <OLED_ShowChar+0x58>
1c005b74:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c005b78:	293f6acc 	st.b	$r12,$r22,-38(0xfda)
1c005b7c:	2a3f6ecc 	ld.bu	$r12,$r22,-37(0xfdb)
1c005b80:	02bf818c 	addi.w	$r12,$r12,-32(0xfe0)
1c005b84:	293f6ecc 	st.b	$r12,$r22,-37(0xfdb)
1c005b88:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005b8c:	50009800 	b	152(0x98) # 1c005c24 <OLED_ShowChar+0x100>
1c005b90:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005b94:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c005b98:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c005b9c:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c005ba0:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005ba4:	001031ac 	add.w	$r12,$r13,$r12
1c005ba8:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005bac:	00150185 	move	$r5,$r12
1c005bb0:	001501c4 	move	$r4,$r14
1c005bb4:	57fc8bff 	bl	-888(0xffffc88) # 1c00583c <OLED_Set_Pos>
1c005bb8:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005bbc:	50004800 	b	72(0x48) # 1c005c04 <OLED_ShowChar+0xe0>
1c005bc0:	2a3f6ecd 	ld.bu	$r13,$r22,-37(0xfdb)
1c005bc4:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005bc8:	00408d8e 	slli.w	$r14,$r12,0x3
1c005bcc:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005bd0:	001031cc 	add.w	$r12,$r14,$r12
1c005bd4:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c005bd8:	0281b1ce 	addi.w	$r14,$r14,108(0x6c)
1c005bdc:	004091ad 	slli.w	$r13,$r13,0x4
1c005be0:	001035cd 	add.w	$r13,$r14,$r13
1c005be4:	001031ac 	add.w	$r12,$r13,$r12
1c005be8:	2a00018c 	ld.bu	$r12,$r12,0
1c005bec:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005bf0:	00150184 	move	$r4,$r12
1c005bf4:	57fbdfff 	bl	-1060(0xffffbdc) # 1c0057d0 <OLED_WR_Byte>
1c005bf8:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005bfc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005c00:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005c04:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c005c08:	0044858c 	srli.w	$r12,$r12,0x1
1c005c0c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005c10:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c005c14:	6bffadac 	bltu	$r13,$r12,-84(0x3ffac) # 1c005bc0 <OLED_ShowChar+0x9c>
1c005c18:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005c1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005c20:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005c24:	2a3f6acc 	ld.bu	$r12,$r22,-38(0xfda)
1c005c28:	00448d8c 	srli.w	$r12,$r12,0x3
1c005c2c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005c30:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005c34:	6bff5dac 	bltu	$r13,$r12,-164(0x3ff5c) # 1c005b90 <OLED_ShowChar+0x6c>
1c005c38:	03400000 	andi	$r0,$r0,0x0
1c005c3c:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005c40:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005c44:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005c48:	4c000020 	jirl	$r0,$r1,0

1c005c4c <OLED_ShowInt32Num>:
OLED_ShowInt32Num():
1c005c4c:	02bf0063 	addi.w	$r3,$r3,-64(0xfc0)
1c005c50:	2980f061 	st.w	$r1,$r3,60(0x3c)
1c005c54:	2980e076 	st.w	$r22,$r3,56(0x38)
1c005c58:	02810076 	addi.w	$r22,$r3,64(0x40)
1c005c5c:	0015008c 	move	$r12,$r4
1c005c60:	001500af 	move	$r15,$r5
1c005c64:	29bf22c6 	st.w	$r6,$r22,-56(0xfc8)
1c005c68:	001500ee 	move	$r14,$r7
1c005c6c:	0015010d 	move	$r13,$r8
1c005c70:	297f3acc 	st.h	$r12,$r22,-50(0xfce)
1c005c74:	001501ec 	move	$r12,$r15
1c005c78:	297f32cc 	st.h	$r12,$r22,-52(0xfcc)
1c005c7c:	001501cc 	move	$r12,$r14
1c005c80:	293f1ecc 	st.b	$r12,$r22,-57(0xfc7)
1c005c84:	001501ac 	move	$r12,$r13
1c005c88:	293f1acc 	st.b	$r12,$r22,-58(0xfc6)
1c005c8c:	29bf92c0 	st.w	$r0,$r22,-28(0xfe4)
1c005c90:	29bfa2c0 	st.w	$r0,$r22,-24(0xfe8)
1c005c94:	29bf62c0 	st.w	$r0,$r22,-40(0xfd8)
1c005c98:	29bf72c0 	st.w	$r0,$r22,-36(0xfdc)
1c005c9c:	29bf82c0 	st.w	$r0,$r22,-32(0xfe0)
1c005ca0:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005ca4:	2a3f1ecd 	ld.bu	$r13,$r22,-57(0xfc7)
1c005ca8:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c005cac:	6800bd8d 	bltu	$r12,$r13,188(0xbc) # 1c005d68 <OLED_ShowInt32Num+0x11c>
1c005cb0:	2a3f1ecc 	ld.bu	$r12,$r22,-57(0xfc7)
1c005cb4:	02bf92cd 	addi.w	$r13,$r22,-28(0xfe4)
1c005cb8:	00150186 	move	$r6,$r12
1c005cbc:	1c000065 	pcaddu12i	$r5,3(0x3)
1c005cc0:	028b60a5 	addi.w	$r5,$r5,728(0x2d8)
1c005cc4:	001501a4 	move	$r4,$r13
1c005cc8:	57c85fff 	bl	-14244(0xfffc85c) # 1c002524 <sprintf>
1c005ccc:	02bf92cd 	addi.w	$r13,$r22,-28(0xfe4)
1c005cd0:	02bf62cc 	addi.w	$r12,$r22,-40(0xfd8)
1c005cd4:	28bf22c6 	ld.w	$r6,$r22,-56(0xfc8)
1c005cd8:	001501a5 	move	$r5,$r13
1c005cdc:	00150184 	move	$r4,$r12
1c005ce0:	57c847ff 	bl	-14268(0xfffc844) # 1c002524 <sprintf>
1c005ce4:	50006c00 	b	108(0x6c) # 1c005d50 <OLED_ShowInt32Num+0x104>
1c005ce8:	2a3f1acc 	ld.bu	$r12,$r22,-58(0xfc6)
1c005cec:	0044858c 	srli.w	$r12,$r12,0x1
1c005cf0:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005cf4:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005cf8:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005cfc:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c005d00:	001c31ac 	mul.w	$r12,$r13,$r12
1c005d04:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c005d08:	2a7f3acc 	ld.hu	$r12,$r22,-50(0xfce)
1c005d0c:	001031ac 	add.w	$r12,$r13,$r12
1c005d10:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c005d14:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005d18:	02bfc2ce 	addi.w	$r14,$r22,-16(0xff0)
1c005d1c:	001035cd 	add.w	$r13,$r14,$r13
1c005d20:	283fa1ad 	ld.b	$r13,$r13,-24(0xfe8)
1c005d24:	006781ae 	bstrpick.w	$r14,$r13,0x7,0x0
1c005d28:	2a3f1acf 	ld.bu	$r15,$r22,-58(0xfc6)
1c005d2c:	2a7f32cd 	ld.hu	$r13,$r22,-52(0xfcc)
1c005d30:	001501e7 	move	$r7,$r15
1c005d34:	001501c6 	move	$r6,$r14
1c005d38:	001501a5 	move	$r5,$r13
1c005d3c:	00150184 	move	$r4,$r12
1c005d40:	57fde7ff 	bl	-540(0xffffde4) # 1c005b24 <OLED_ShowChar>
1c005d44:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005d48:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005d4c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005d50:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005d54:	02bf62cd 	addi.w	$r13,$r22,-40(0xfd8)
1c005d58:	001031ac 	add.w	$r12,$r13,$r12
1c005d5c:	2800018c 	ld.b	$r12,$r12,0
1c005d60:	47ff899f 	bnez	$r12,-120(0x7fff88) # 1c005ce8 <OLED_ShowInt32Num+0x9c>
1c005d64:	50000800 	b	8(0x8) # 1c005d6c <OLED_ShowInt32Num+0x120>
1c005d68:	03400000 	andi	$r0,$r0,0x0
1c005d6c:	2880f061 	ld.w	$r1,$r3,60(0x3c)
1c005d70:	2880e076 	ld.w	$r22,$r3,56(0x38)
1c005d74:	02810063 	addi.w	$r3,$r3,64(0x40)
1c005d78:	4c000020 	jirl	$r0,$r1,0

1c005d7c <OLED_DrawFont16>:
OLED_DrawFont16():
1c005d7c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005d80:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005d84:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005d88:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005d8c:	0015008c 	move	$r12,$r4
1c005d90:	001500ad 	move	$r13,$r5
1c005d94:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c005d98:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005d9c:	001501ac 	move	$r12,$r13
1c005da0:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c005da4:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005da8:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005dac:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005db0:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c005db4:	02805c0c 	addi.w	$r12,$r0,23(0x17)
1c005db8:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c005dbc:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005dc0:	50013800 	b	312(0x138) # 1c005ef8 <OLED_DrawFont16+0x17c>
1c005dc4:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005dc8:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005dcc:	0291a1ad 	addi.w	$r13,$r13,1128(0x468)
1c005dd0:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005dd4:	001c31cc 	mul.w	$r12,$r14,$r12
1c005dd8:	001031ac 	add.w	$r12,$r13,$r12
1c005ddc:	2a00018d 	ld.bu	$r13,$r12,0
1c005de0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005de4:	2a00018c 	ld.bu	$r12,$r12,0
1c005de8:	5c0105ac 	bne	$r13,$r12,260(0x104) # 1c005eec <OLED_DrawFont16+0x170>
1c005dec:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005df0:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005df4:	029101ad 	addi.w	$r13,$r13,1088(0x440)
1c005df8:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005dfc:	001c31cc 	mul.w	$r12,$r14,$r12
1c005e00:	001031ac 	add.w	$r12,$r13,$r12
1c005e04:	2a00058d 	ld.bu	$r13,$r12,1(0x1)
1c005e08:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005e0c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005e10:	2a00018c 	ld.bu	$r12,$r12,0
1c005e14:	5c00d9ac 	bne	$r13,$r12,216(0xd8) # 1c005eec <OLED_DrawFont16+0x170>
1c005e18:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005e1c:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005e20:	029051ad 	addi.w	$r13,$r13,1044(0x414)
1c005e24:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005e28:	001c31cc 	mul.w	$r12,$r14,$r12
1c005e2c:	001031ac 	add.w	$r12,$r13,$r12
1c005e30:	2a00098d 	ld.bu	$r13,$r12,2(0x2)
1c005e34:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005e38:	0280098c 	addi.w	$r12,$r12,2(0x2)
1c005e3c:	2a00018c 	ld.bu	$r12,$r12,0
1c005e40:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c005eec <OLED_DrawFont16+0x170>
1c005e44:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005e48:	50009400 	b	148(0x94) # 1c005edc <OLED_DrawFont16+0x160>
1c005e4c:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005e50:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c005e54:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c005e58:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c005e5c:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005e60:	001031ac 	add.w	$r12,$r13,$r12
1c005e64:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c005e68:	00150185 	move	$r5,$r12
1c005e6c:	001501c4 	move	$r4,$r14
1c005e70:	57f9cfff 	bl	-1588(0xffff9cc) # 1c00583c <OLED_Set_Pos>
1c005e74:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005e78:	50004c00 	b	76(0x4c) # 1c005ec4 <OLED_DrawFont16+0x148>
1c005e7c:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c005e80:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005e84:	0040918d 	slli.w	$r13,$r12,0x4
1c005e88:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005e8c:	001031ad 	add.w	$r13,$r13,$r12
1c005e90:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c005e94:	028e81ce 	addi.w	$r14,$r14,928(0x3a0)
1c005e98:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005e9c:	001c31ec 	mul.w	$r12,$r15,$r12
1c005ea0:	001031cc 	add.w	$r12,$r14,$r12
1c005ea4:	0010358c 	add.w	$r12,$r12,$r13
1c005ea8:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c005eac:	02810005 	addi.w	$r5,$r0,64(0x40)
1c005eb0:	00150184 	move	$r4,$r12
1c005eb4:	57f91fff 	bl	-1764(0xffff91c) # 1c0057d0 <OLED_WR_Byte>
1c005eb8:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c005ebc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005ec0:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c005ec4:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c005ec8:	02803c0c 	addi.w	$r12,$r0,15(0xf)
1c005ecc:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c005e7c <OLED_DrawFont16+0x100>
1c005ed0:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c005ed4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005ed8:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c005edc:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c005ee0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c005ee4:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c005e4c <OLED_DrawFont16+0xd0>
1c005ee8:	50001c00 	b	28(0x1c) # 1c005f04 <OLED_DrawFont16+0x188>
1c005eec:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c005ef0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005ef4:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c005ef8:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c005efc:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c005f00:	6bfec5ac 	bltu	$r13,$r12,-316(0x3fec4) # 1c005dc4 <OLED_DrawFont16+0x48>
1c005f04:	03400000 	andi	$r0,$r0,0x0
1c005f08:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c005f0c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c005f10:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c005f14:	4c000020 	jirl	$r0,$r1,0

1c005f18 <OLED_DrawFont32>:
OLED_DrawFont32():
1c005f18:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c005f1c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c005f20:	2980a076 	st.w	$r22,$r3,40(0x28)
1c005f24:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c005f28:	0015008c 	move	$r12,$r4
1c005f2c:	001500ad 	move	$r13,$r5
1c005f30:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c005f34:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c005f38:	001501ac 	move	$r12,$r13
1c005f3c:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c005f40:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c005f44:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005f48:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005f4c:	297faac0 	st.h	$r0,$r22,-22(0xfea)
1c005f50:	0280500c 	addi.w	$r12,$r0,20(0x14)
1c005f54:	297faacc 	st.h	$r12,$r22,-22(0xfea)
1c005f58:	297fb2c0 	st.h	$r0,$r22,-20(0xfec)
1c005f5c:	50014400 	b	324(0x144) # 1c0060a0 <OLED_DrawFont32+0x188>
1c005f60:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005f64:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005f68:	028b31ad 	addi.w	$r13,$r13,716(0x2cc)
1c005f6c:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005f70:	001c31cc 	mul.w	$r12,$r14,$r12
1c005f74:	001031ac 	add.w	$r12,$r13,$r12
1c005f78:	2a00018c 	ld.bu	$r12,$r12,0
1c005f7c:	0015018d 	move	$r13,$r12
1c005f80:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005f84:	2800018c 	ld.b	$r12,$r12,0
1c005f88:	5c010dac 	bne	$r13,$r12,268(0x10c) # 1c006094 <OLED_DrawFont32+0x17c>
1c005f8c:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005f90:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005f94:	028a81ad 	addi.w	$r13,$r13,672(0x2a0)
1c005f98:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005f9c:	001c31cc 	mul.w	$r12,$r14,$r12
1c005fa0:	001031ac 	add.w	$r12,$r13,$r12
1c005fa4:	2a00058c 	ld.bu	$r12,$r12,1(0x1)
1c005fa8:	0015018d 	move	$r13,$r12
1c005fac:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005fb0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005fb4:	2800018c 	ld.b	$r12,$r12,0
1c005fb8:	5c00ddac 	bne	$r13,$r12,220(0xdc) # 1c006094 <OLED_DrawFont32+0x17c>
1c005fbc:	2a7fb2ce 	ld.hu	$r14,$r22,-20(0xfec)
1c005fc0:	1c00004d 	pcaddu12i	$r13,2(0x2)
1c005fc4:	0289c1ad 	addi.w	$r13,$r13,624(0x270)
1c005fc8:	02808c0c 	addi.w	$r12,$r0,35(0x23)
1c005fcc:	001c31cc 	mul.w	$r12,$r14,$r12
1c005fd0:	001031ac 	add.w	$r12,$r13,$r12
1c005fd4:	2a00098c 	ld.bu	$r12,$r12,2(0x2)
1c005fd8:	0015018d 	move	$r13,$r12
1c005fdc:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c005fe0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c005fe4:	2800018c 	ld.b	$r12,$r12,0
1c005fe8:	5c00adac 	bne	$r13,$r12,172(0xac) # 1c006094 <OLED_DrawFont32+0x17c>
1c005fec:	293fbac0 	st.b	$r0,$r22,-18(0xfee)
1c005ff0:	50009400 	b	148(0x94) # 1c006084 <OLED_DrawFont32+0x16c>
1c005ff4:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c005ff8:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c005ffc:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c006000:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c006004:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c006008:	001031ac 	add.w	$r12,$r13,$r12
1c00600c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006010:	00150185 	move	$r5,$r12
1c006014:	001501c4 	move	$r4,$r14
1c006018:	57f827ff 	bl	-2012(0xffff824) # 1c00583c <OLED_Set_Pos>
1c00601c:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c006020:	50004c00 	b	76(0x4c) # 1c00606c <OLED_DrawFont32+0x154>
1c006024:	2a7fb2cf 	ld.hu	$r15,$r22,-20(0xfec)
1c006028:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c00602c:	0040958d 	slli.w	$r13,$r12,0x5
1c006030:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006034:	001031ad 	add.w	$r13,$r13,$r12
1c006038:	1c00004e 	pcaddu12i	$r14,2(0x2)
1c00603c:	029481ce 	addi.w	$r14,$r14,1312(0x520)
1c006040:	02820c0c 	addi.w	$r12,$r0,131(0x83)
1c006044:	001c31ec 	mul.w	$r12,$r15,$r12
1c006048:	001031cc 	add.w	$r12,$r14,$r12
1c00604c:	0010358c 	add.w	$r12,$r12,$r13
1c006050:	2a000d8c 	ld.bu	$r12,$r12,3(0x3)
1c006054:	02810005 	addi.w	$r5,$r0,64(0x40)
1c006058:	00150184 	move	$r4,$r12
1c00605c:	57f777ff 	bl	-2188(0xffff774) # 1c0057d0 <OLED_WR_Byte>
1c006060:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c006064:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006068:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c00606c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c006070:	02807c0c 	addi.w	$r12,$r0,31(0x1f)
1c006074:	6fffb18d 	bgeu	$r12,$r13,-80(0x3ffb0) # 1c006024 <OLED_DrawFont32+0x10c>
1c006078:	2a3fbacc 	ld.bu	$r12,$r22,-18(0xfee)
1c00607c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006080:	293fbacc 	st.b	$r12,$r22,-18(0xfee)
1c006084:	2a3fbacd 	ld.bu	$r13,$r22,-18(0xfee)
1c006088:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c00608c:	6fff698d 	bgeu	$r12,$r13,-152(0x3ff68) # 1c005ff4 <OLED_DrawFont32+0xdc>
1c006090:	50001c00 	b	28(0x1c) # 1c0060ac <OLED_DrawFont32+0x194>
1c006094:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c006098:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00609c:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c0060a0:	2a7fb2cd 	ld.hu	$r13,$r22,-20(0xfec)
1c0060a4:	2a7faacc 	ld.hu	$r12,$r22,-22(0xfea)
1c0060a8:	6bfeb9ac 	bltu	$r13,$r12,-328(0x3feb8) # 1c005f60 <OLED_DrawFont32+0x48>
1c0060ac:	03400000 	andi	$r0,$r0,0x0
1c0060b0:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c0060b4:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c0060b8:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c0060bc:	4c000020 	jirl	$r0,$r1,0

1c0060c0 <OLED_Show_Str>:
OLED_Show_Str():
1c0060c0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0060c4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0060c8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0060cc:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0060d0:	0015008c 	move	$r12,$r4
1c0060d4:	001500ae 	move	$r14,$r5
1c0060d8:	29bf62c6 	st.w	$r6,$r22,-40(0xfd8)
1c0060dc:	001500ed 	move	$r13,$r7
1c0060e0:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0060e4:	001501cc 	move	$r12,$r14
1c0060e8:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c0060ec:	001501ac 	move	$r12,$r13
1c0060f0:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c0060f4:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c0060f8:	297fb2cc 	st.h	$r12,$r22,-20(0xfec)
1c0060fc:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c006100:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c006104:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c006108:	580209ac 	beq	$r13,$r12,520(0x208) # 1c006310 <OLED_Show_Str+0x250>
1c00610c:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c006110:	293f5ecc 	st.b	$r12,$r22,-41(0xfd7)
1c006114:	5001fc00 	b	508(0x1fc) # 1c006310 <OLED_Show_Str+0x250>
1c006118:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00611c:	44012580 	bnez	$r12,292(0x124) # 1c006240 <OLED_Show_Str+0x180>
1c006120:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c006124:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006128:	0044858c 	srli.w	$r12,$r12,0x1
1c00612c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006130:	0015018e 	move	$r14,$r12
1c006134:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c006138:	0011398c 	sub.w	$r12,$r12,$r14
1c00613c:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c006168 <OLED_Show_Str+0xa8>
1c006140:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c006144:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006148:	00448d8c 	srli.w	$r12,$r12,0x3
1c00614c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006150:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006154:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c006158:	001031ac 	add.w	$r12,$r13,$r12
1c00615c:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006160:	03401d8c 	andi	$r12,$r12,0x7
1c006164:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c006168:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c00616c:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006170:	00448d8c 	srli.w	$r12,$r12,0x3
1c006174:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006178:	0015018e 	move	$r14,$r12
1c00617c:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c006180:	0011398c 	sub.w	$r12,$r12,$r14
1c006184:	6400098d 	bge	$r12,$r13,8(0x8) # 1c00618c <OLED_Show_Str+0xcc>
1c006188:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c00618c:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c006190:	2800018c 	ld.b	$r12,$r12,0
1c006194:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c006198:	0282000c 	addi.w	$r12,$r0,128(0x80)
1c00619c:	6c00118d 	bgeu	$r12,$r13,16(0x10) # 1c0061ac <OLED_Show_Str+0xec>
1c0061a0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0061a4:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c0061a8:	50016800 	b	360(0x168) # 1c006310 <OLED_Show_Str+0x250>
1c0061ac:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0061b0:	2800018d 	ld.b	$r13,$r12,0
1c0061b4:	0280340c 	addi.w	$r12,$r0,13(0xd)
1c0061b8:	5c0031ac 	bne	$r13,$r12,48(0x30) # 1c0061e8 <OLED_Show_Str+0x128>
1c0061bc:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c0061c0:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c0061c4:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c0061c8:	001031ac 	add.w	$r12,$r13,$r12
1c0061cc:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c0061d0:	2a7fb2cc 	ld.hu	$r12,$r22,-20(0xfec)
1c0061d4:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c0061d8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0061dc:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0061e0:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c0061e4:	50004c00 	b	76(0x4c) # 1c006230 <OLED_Show_Str+0x170>
1c0061e8:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0061ec:	2800018c 	ld.b	$r12,$r12,0
1c0061f0:	0067818e 	bstrpick.w	$r14,$r12,0x7,0x0
1c0061f4:	2a3f5ecf 	ld.bu	$r15,$r22,-41(0xfd7)
1c0061f8:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c0061fc:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006200:	001501e7 	move	$r7,$r15
1c006204:	001501c6 	move	$r6,$r14
1c006208:	001501a5 	move	$r5,$r13
1c00620c:	00150184 	move	$r4,$r12
1c006210:	57f917ff 	bl	-1772(0xffff914) # 1c005b24 <OLED_ShowChar>
1c006214:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006218:	0044858c 	srli.w	$r12,$r12,0x1
1c00621c:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006220:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006224:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006228:	001031ac 	add.w	$r12,$r13,$r12
1c00622c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c006230:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c006234:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006238:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c00623c:	5000d400 	b	212(0xd4) # 1c006310 <OLED_Show_Str+0x250>
1c006240:	2a7f7acd 	ld.hu	$r13,$r22,-34(0xfde)
1c006244:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006248:	0282000e 	addi.w	$r14,$r0,128(0x80)
1c00624c:	001131cc 	sub.w	$r12,$r14,$r12
1c006250:	64002d8d 	bge	$r12,$r13,44(0x2c) # 1c00627c <OLED_Show_Str+0x1bc>
1c006254:	297f7ac0 	st.h	$r0,$r22,-34(0xfde)
1c006258:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c00625c:	00448d8c 	srli.w	$r12,$r12,0x3
1c006260:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006264:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006268:	2a7f72cc 	ld.hu	$r12,$r22,-36(0xfdc)
1c00626c:	001031ac 	add.w	$r12,$r13,$r12
1c006270:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006274:	03401d8c 	andi	$r12,$r12,0x7
1c006278:	297f72cc 	st.h	$r12,$r22,-36(0xfdc)
1c00627c:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c006280:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006284:	00448d8c 	srli.w	$r12,$r12,0x3
1c006288:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c00628c:	0015018e 	move	$r14,$r12
1c006290:	0280200c 	addi.w	$r12,$r0,8(0x8)
1c006294:	0011398c 	sub.w	$r12,$r12,$r14
1c006298:	6400098d 	bge	$r12,$r13,8(0x8) # 1c0062a0 <OLED_Show_Str+0x1e0>
1c00629c:	297f72c0 	st.h	$r0,$r22,-36(0xfdc)
1c0062a0:	293fbec0 	st.b	$r0,$r22,-17(0xfef)
1c0062a4:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c0062a8:	0280800c 	addi.w	$r12,$r0,32(0x20)
1c0062ac:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c0062cc <OLED_Show_Str+0x20c>
1c0062b0:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c0062b4:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c0062b8:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c0062bc:	001501a5 	move	$r5,$r13
1c0062c0:	00150184 	move	$r4,$r12
1c0062c4:	57fc57ff 	bl	-940(0xffffc54) # 1c005f18 <OLED_DrawFont32>
1c0062c8:	50002800 	b	40(0x28) # 1c0062f0 <OLED_Show_Str+0x230>
1c0062cc:	2a3f5ecd 	ld.bu	$r13,$r22,-41(0xfd7)
1c0062d0:	0280400c 	addi.w	$r12,$r0,16(0x10)
1c0062d4:	5c001dac 	bne	$r13,$r12,28(0x1c) # 1c0062f0 <OLED_Show_Str+0x230>
1c0062d8:	2a7f72cd 	ld.hu	$r13,$r22,-36(0xfdc)
1c0062dc:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c0062e0:	28bf62c6 	ld.w	$r6,$r22,-40(0xfd8)
1c0062e4:	001501a5 	move	$r5,$r13
1c0062e8:	00150184 	move	$r4,$r12
1c0062ec:	57fa93ff 	bl	-1392(0xffffa90) # 1c005d7c <OLED_DrawFont16>
1c0062f0:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c0062f4:	02800d8c 	addi.w	$r12,$r12,3(0x3)
1c0062f8:	29bf62cc 	st.w	$r12,$r22,-40(0xfd8)
1c0062fc:	2a3f5ecc 	ld.bu	$r12,$r22,-41(0xfd7)
1c006300:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006304:	2a7f7acc 	ld.hu	$r12,$r22,-34(0xfde)
1c006308:	001031ac 	add.w	$r12,$r13,$r12
1c00630c:	297f7acc 	st.h	$r12,$r22,-34(0xfde)
1c006310:	28bf62cc 	ld.w	$r12,$r22,-40(0xfd8)
1c006314:	2800018c 	ld.b	$r12,$r12,0
1c006318:	47fe019f 	bnez	$r12,-512(0x7ffe00) # 1c006118 <OLED_Show_Str+0x58>
1c00631c:	03400000 	andi	$r0,$r0,0x0
1c006320:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c006324:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c006328:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c00632c:	4c000020 	jirl	$r0,$r1,0

1c006330 <Queue_Init>:
Queue_Init():
1c006330:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006334:	29807061 	st.w	$r1,$r3,28(0x1c)
1c006338:	29806076 	st.w	$r22,$r3,24(0x18)
1c00633c:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006340:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c006344:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006348:	44000d80 	bnez	$r12,12(0xc) # 1c006354 <Queue_Init+0x24>
1c00634c:	0015000c 	move	$r12,$r0
1c006350:	50001800 	b	24(0x18) # 1c006368 <Queue_Init+0x38>
1c006354:	0283d006 	addi.w	$r6,$r0,244(0xf4)
1c006358:	00150005 	move	$r5,$r0
1c00635c:	28bfb2c4 	ld.w	$r4,$r22,-20(0xfec)
1c006360:	57d2e7ff 	bl	-11548(0xfffd2e4) # 1c003644 <memset>
1c006364:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006368:	00150184 	move	$r4,$r12
1c00636c:	28807061 	ld.w	$r1,$r3,28(0x1c)
1c006370:	28806076 	ld.w	$r22,$r3,24(0x18)
1c006374:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006378:	4c000020 	jirl	$r0,$r1,0

1c00637c <Queue_isEmpty>:
Queue_isEmpty():
1c00637c:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006380:	29807076 	st.w	$r22,$r3,28(0x1c)
1c006384:	02808076 	addi.w	$r22,$r3,32(0x20)
1c006388:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c00638c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006390:	44000d80 	bnez	$r12,12(0xc) # 1c00639c <Queue_isEmpty+0x20>
1c006394:	0015000c 	move	$r12,$r0
1c006398:	50002400 	b	36(0x24) # 1c0063bc <Queue_isEmpty+0x40>
1c00639c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0063a0:	2a40018d 	ld.hu	$r13,$r12,0
1c0063a4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0063a8:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c0063ac:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c0063b8 <Queue_isEmpty+0x3c>
1c0063b0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0063b4:	50000800 	b	8(0x8) # 1c0063bc <Queue_isEmpty+0x40>
1c0063b8:	0015000c 	move	$r12,$r0
1c0063bc:	00150184 	move	$r4,$r12
1c0063c0:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c0063c4:	02808063 	addi.w	$r3,$r3,32(0x20)
1c0063c8:	4c000020 	jirl	$r0,$r1,0

1c0063cc <Queue_HadUse>:
Queue_HadUse():
1c0063cc:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c0063d0:	29807076 	st.w	$r22,$r3,28(0x1c)
1c0063d4:	02808076 	addi.w	$r22,$r3,32(0x20)
1c0063d8:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c0063dc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0063e0:	44000d80 	bnez	$r12,12(0xc) # 1c0063ec <Queue_HadUse+0x20>
1c0063e4:	0015000c 	move	$r12,$r0
1c0063e8:	50003800 	b	56(0x38) # 1c006420 <Queue_HadUse+0x54>
1c0063ec:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0063f0:	2a40098d 	ld.hu	$r13,$r12,2(0x2)
1c0063f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0063f8:	2a40018c 	ld.hu	$r12,$r12,0
1c0063fc:	001131ac 	sub.w	$r12,$r13,$r12
1c006400:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006404:	0283c18c 	addi.w	$r12,$r12,240(0xf0)
1c006408:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00640c:	0283c00c 	addi.w	$r12,$r0,240(0xf0)
1c006410:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c006414:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00641c <Queue_HadUse+0x50>
1c006418:	002a0007 	break	0x7
1c00641c:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c006420:	00150184 	move	$r4,$r12
1c006424:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c006428:	02808063 	addi.w	$r3,$r3,32(0x20)
1c00642c:	4c000020 	jirl	$r0,$r1,0

1c006430 <Queue_NoUse>:
Queue_NoUse():
1c006430:	02bf8063 	addi.w	$r3,$r3,-32(0xfe0)
1c006434:	29807076 	st.w	$r22,$r3,28(0x1c)
1c006438:	02808076 	addi.w	$r22,$r3,32(0x20)
1c00643c:	29bfb2c4 	st.w	$r4,$r22,-20(0xfec)
1c006440:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006444:	44000d80 	bnez	$r12,12(0xc) # 1c006450 <Queue_NoUse+0x20>
1c006448:	0015000c 	move	$r12,$r0
1c00644c:	50004000 	b	64(0x40) # 1c00648c <Queue_NoUse+0x5c>
1c006450:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006454:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c006458:	0015018d 	move	$r13,$r12
1c00645c:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006460:	2a40018c 	ld.hu	$r12,$r12,0
1c006464:	001131ac 	sub.w	$r12,$r13,$r12
1c006468:	0283c18d 	addi.w	$r13,$r12,240(0xf0)
1c00646c:	0283c00c 	addi.w	$r12,$r0,240(0xf0)
1c006470:	0020b1ae 	mod.w	$r14,$r13,$r12
1c006474:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00647c <Queue_NoUse+0x4c>
1c006478:	002a0007 	break	0x7
1c00647c:	006f81cc 	bstrpick.w	$r12,$r14,0xf,0x0
1c006480:	0283bc0d 	addi.w	$r13,$r0,239(0xef)
1c006484:	001131ac 	sub.w	$r12,$r13,$r12
1c006488:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c00648c:	00150184 	move	$r4,$r12
1c006490:	28807076 	ld.w	$r22,$r3,28(0x1c)
1c006494:	02808063 	addi.w	$r3,$r3,32(0x20)
1c006498:	4c000020 	jirl	$r0,$r1,0

1c00649c <Queue_Wirte>:
Queue_Wirte():
1c00649c:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c0064a0:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c0064a4:	2980a076 	st.w	$r22,$r3,40(0x28)
1c0064a8:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c0064ac:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c0064b0:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c0064b4:	001500cc 	move	$r12,$r6
1c0064b8:	297f5acc 	st.h	$r12,$r22,-42(0xfd6)
1c0064bc:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0064c0:	44000d80 	bnez	$r12,12(0xc) # 1c0064cc <Queue_Wirte+0x30>
1c0064c4:	0015000c 	move	$r12,$r0
1c0064c8:	50009c00 	b	156(0x9c) # 1c006564 <Queue_Wirte+0xc8>
1c0064cc:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0064d0:	57ff63ff 	bl	-160(0xfffff60) # 1c006430 <Queue_NoUse>
1c0064d4:	0015008c 	move	$r12,$r4
1c0064d8:	0015018d 	move	$r13,$r12
1c0064dc:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c0064e0:	6c000dac 	bgeu	$r13,$r12,12(0xc) # 1c0064ec <Queue_Wirte+0x50>
1c0064e4:	0015000c 	move	$r12,$r0
1c0064e8:	50007c00 	b	124(0x7c) # 1c006564 <Queue_Wirte+0xc8>
1c0064ec:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0064f0:	50006400 	b	100(0x64) # 1c006554 <Queue_Wirte+0xb8>
1c0064f4:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0064f8:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0064fc:	001031ac 	add.w	$r12,$r13,$r12
1c006500:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c006504:	2a4009ad 	ld.hu	$r13,$r13,2(0x2)
1c006508:	001501ae 	move	$r14,$r13
1c00650c:	2a00018d 	ld.bu	$r13,$r12,0
1c006510:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006514:	0010398c 	add.w	$r12,$r12,$r14
1c006518:	2900118d 	st.b	$r13,$r12,4(0x4)
1c00651c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006520:	2a40098c 	ld.hu	$r12,$r12,2(0x2)
1c006524:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006528:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c00652c:	0283c00c 	addi.w	$r12,$r0,240(0xf0)
1c006530:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c006534:	5c000980 	bne	$r12,$r0,8(0x8) # 1c00653c <Queue_Wirte+0xa0>
1c006538:	002a0007 	break	0x7
1c00653c:	006f81cd 	bstrpick.w	$r13,$r14,0xf,0x0
1c006540:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006544:	2940098d 	st.h	$r13,$r12,2(0x2)
1c006548:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c00654c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006550:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006554:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c006558:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c00655c:	63ff99ac 	blt	$r13,$r12,-104(0x3ff98) # 1c0064f4 <Queue_Wirte+0x58>
1c006560:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006564:	00150184 	move	$r4,$r12
1c006568:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c00656c:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c006570:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006574:	4c000020 	jirl	$r0,$r1,0

1c006578 <Queue_Read>:
Queue_Read():
1c006578:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c00657c:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c006580:	2980a076 	st.w	$r22,$r3,40(0x28)
1c006584:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c006588:	29bf72c4 	st.w	$r4,$r22,-36(0xfdc)
1c00658c:	29bf62c5 	st.w	$r5,$r22,-40(0xfd8)
1c006590:	001500cc 	move	$r12,$r6
1c006594:	297f5acc 	st.h	$r12,$r22,-42(0xfd6)
1c006598:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c00659c:	44000d80 	bnez	$r12,12(0xc) # 1c0065a8 <Queue_Read+0x30>
1c0065a0:	0015000c 	move	$r12,$r0
1c0065a4:	50009c00 	b	156(0x9c) # 1c006640 <Queue_Read+0xc8>
1c0065a8:	28bf72c4 	ld.w	$r4,$r22,-36(0xfdc)
1c0065ac:	57fe23ff 	bl	-480(0xffffe20) # 1c0063cc <Queue_HadUse>
1c0065b0:	0015008c 	move	$r12,$r4
1c0065b4:	0015018d 	move	$r13,$r12
1c0065b8:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c0065bc:	6c000dac 	bgeu	$r13,$r12,12(0xc) # 1c0065c8 <Queue_Read+0x50>
1c0065c0:	0015000c 	move	$r12,$r0
1c0065c4:	50007c00 	b	124(0x7c) # 1c006640 <Queue_Read+0xc8>
1c0065c8:	29bfb2c0 	st.w	$r0,$r22,-20(0xfec)
1c0065cc:	50006400 	b	100(0x64) # 1c006630 <Queue_Read+0xb8>
1c0065d0:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0065d4:	2a40018c 	ld.hu	$r12,$r12,0
1c0065d8:	0015018e 	move	$r14,$r12
1c0065dc:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c0065e0:	28bf62cd 	ld.w	$r13,$r22,-40(0xfd8)
1c0065e4:	001031ac 	add.w	$r12,$r13,$r12
1c0065e8:	28bf72cd 	ld.w	$r13,$r22,-36(0xfdc)
1c0065ec:	001039ad 	add.w	$r13,$r13,$r14
1c0065f0:	2a0011ad 	ld.bu	$r13,$r13,4(0x4)
1c0065f4:	2900018d 	st.b	$r13,$r12,0
1c0065f8:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c0065fc:	2a40018c 	ld.hu	$r12,$r12,0
1c006600:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006604:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006608:	0283c00c 	addi.w	$r12,$r0,240(0xf0)
1c00660c:	0021b1ae 	mod.wu	$r14,$r13,$r12
1c006610:	5c000980 	bne	$r12,$r0,8(0x8) # 1c006618 <Queue_Read+0xa0>
1c006614:	002a0007 	break	0x7
1c006618:	006f81cd 	bstrpick.w	$r13,$r14,0xf,0x0
1c00661c:	28bf72cc 	ld.w	$r12,$r22,-36(0xfdc)
1c006620:	2940018d 	st.h	$r13,$r12,0
1c006624:	28bfb2cc 	ld.w	$r12,$r22,-20(0xfec)
1c006628:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c00662c:	29bfb2cc 	st.w	$r12,$r22,-20(0xfec)
1c006630:	2a7f5acc 	ld.hu	$r12,$r22,-42(0xfd6)
1c006634:	28bfb2cd 	ld.w	$r13,$r22,-20(0xfec)
1c006638:	63ff99ac 	blt	$r13,$r12,-104(0x3ff98) # 1c0065d0 <Queue_Read+0x58>
1c00663c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006640:	00150184 	move	$r4,$r12
1c006644:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c006648:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c00664c:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006650:	4c000020 	jirl	$r0,$r1,0

1c006654 <FAN_Init>:
FAN_Init():
1c006654:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006658:	29803061 	st.w	$r1,$r3,12(0xc)
1c00665c:	29802076 	st.w	$r22,$r3,8(0x8)
1c006660:	02804076 	addi.w	$r22,$r3,16(0x10)
1c006664:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006668:	02807c04 	addi.w	$r4,$r0,31(0x1f)
1c00666c:	57b1f7ff 	bl	-19980(0xfffb1f4) # 1c001860 <gpio_set_direction>
1c006670:	03400000 	andi	$r0,$r0,0x0
1c006674:	28803061 	ld.w	$r1,$r3,12(0xc)
1c006678:	28802076 	ld.w	$r22,$r3,8(0x8)
1c00667c:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006680:	4c000020 	jirl	$r0,$r1,0

1c006684 <main>:
main():
1c006684:	02be8063 	addi.w	$r3,$r3,-96(0xfa0)
1c006688:	29817061 	st.w	$r1,$r3,92(0x5c)
1c00668c:	29816076 	st.w	$r22,$r3,88(0x58)
1c006690:	02818076 	addi.w	$r22,$r3,96(0x60)
1c006694:	57ca93ff 	bl	-13680(0xfffca90) # 1c003124 <SystemClockInit>
1c006698:	57ac97ff 	bl	-21356(0xfffac94) # 1c00132c <GPIOInit>
1c00669c:	57e857ff 	bl	-6060(0xfffe854) # 1c004ef0 <IIC_Init>
1c0066a0:	57f2c3ff 	bl	-3392(0xffff2c0) # 1c005960 <OLED_Init>
1c0066a4:	54098c00 	bl	2444(0x98c) # 1c007030 <SW_Init>
1c0066a8:	54094c00 	bl	2380(0x94c) # 1c006ff4 <BEEP_Init>
1c0066ac:	57ef0fff 	bl	-4340(0xfffef0c) # 1c0055b8 <LED_Init>
1c0066b0:	57ef5fff 	bl	-4260(0xfffef5c) # 1c00560c <KEY_Init>
1c0066b4:	57eedbff 	bl	-4392(0xfffeed8) # 1c00558c <DHT11_Init>
1c0066b8:	00150005 	move	$r5,$r0
1c0066bc:	02809404 	addi.w	$r4,$r0,37(0x25)
1c0066c0:	57af97ff 	bl	-20588(0xfffaf94) # 1c001654 <gpio_pin_remap>
1c0066c4:	00150005 	move	$r5,$r0
1c0066c8:	02809c04 	addi.w	$r4,$r0,39(0x27)
1c0066cc:	57af8bff 	bl	-20600(0xfffaf88) # 1c001654 <gpio_pin_remap>
1c0066d0:	00150005 	move	$r5,$r0
1c0066d4:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c0066d8:	57af7fff 	bl	-20612(0xfffaf7c) # 1c001654 <gpio_pin_remap>
1c0066dc:	00150005 	move	$r5,$r0
1c0066e0:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c0066e4:	57af73ff 	bl	-20624(0xfffaf70) # 1c001654 <gpio_pin_remap>
1c0066e8:	00150005 	move	$r5,$r0
1c0066ec:	02809804 	addi.w	$r4,$r0,38(0x26)
1c0066f0:	57af67ff 	bl	-20636(0xfffaf64) # 1c001654 <gpio_pin_remap>
1c0066f4:	02800405 	addi.w	$r5,$r0,1(0x1)
1c0066f8:	02809404 	addi.w	$r4,$r0,37(0x25)
1c0066fc:	57b167ff 	bl	-20124(0xfffb164) # 1c001860 <gpio_set_direction>
1c006700:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006704:	02809c04 	addi.w	$r4,$r0,39(0x27)
1c006708:	57b15bff 	bl	-20136(0xfffb158) # 1c001860 <gpio_set_direction>
1c00670c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006710:	02809c04 	addi.w	$r4,$r0,39(0x27)
1c006714:	57aecbff 	bl	-20792(0xfffaec8) # 1c0015dc <gpio_write_pin>
1c006718:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00671c:	02808c04 	addi.w	$r4,$r0,35(0x23)
1c006720:	57b143ff 	bl	-20160(0xfffb140) # 1c001860 <gpio_set_direction>
1c006724:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006728:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c00672c:	57b137ff 	bl	-20172(0xfffb134) # 1c001860 <gpio_set_direction>
1c006730:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006734:	0280a004 	addi.w	$r4,$r0,40(0x28)
1c006738:	57aea7ff 	bl	-20828(0xfffaea4) # 1c0015dc <gpio_write_pin>
1c00673c:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006740:	02809804 	addi.w	$r4,$r0,38(0x26)
1c006744:	57b11fff 	bl	-20196(0xfffb11c) # 1c001860 <gpio_set_direction>
1c006748:	02800405 	addi.w	$r5,$r0,1(0x1)
1c00674c:	02809804 	addi.w	$r4,$r0,38(0x26)
1c006750:	57ae8fff 	bl	-20852(0xfffae8c) # 1c0015dc <gpio_write_pin>
1c006754:	57ff03ff 	bl	-256(0xfffff00) # 1c006654 <FAN_Init>
1c006758:	00150005 	move	$r5,$r0
1c00675c:	02804404 	addi.w	$r4,$r0,17(0x11)
1c006760:	57aef7ff 	bl	-20748(0xfffaef4) # 1c001654 <gpio_pin_remap>
1c006764:	02800405 	addi.w	$r5,$r0,1(0x1)
1c006768:	02804404 	addi.w	$r4,$r0,17(0x11)
1c00676c:	57b0f7ff 	bl	-20236(0xfffb0f4) # 1c001860 <gpio_set_direction>
1c006770:	00150005 	move	$r5,$r0
1c006774:	02804404 	addi.w	$r4,$r0,17(0x11)
1c006778:	57ae67ff 	bl	-20892(0xfffae64) # 1c0015dc <gpio_write_pin>
1c00677c:	00150005 	move	$r5,$r0
1c006780:	02803804 	addi.w	$r4,$r0,14(0xe)
1c006784:	57aed3ff 	bl	-20784(0xfffaed0) # 1c001654 <gpio_pin_remap>
1c006788:	00150005 	move	$r5,$r0
1c00678c:	02803804 	addi.w	$r4,$r0,14(0xe)
1c006790:	57b0d3ff 	bl	-20272(0xfffb0d0) # 1c001860 <gpio_set_direction>
1c006794:	1cc7ff64 	pcaddu12i	$r4,409595(0x63ffb)
1c006798:	28a23084 	ld.w	$r4,$r4,-1908(0x88c)
1c00679c:	57fb97ff 	bl	-1132(0xffffb94) # 1c006330 <Queue_Init>
1c0067a0:	1cc7ff64 	pcaddu12i	$r4,409595(0x63ffb)
1c0067a4:	28a1b084 	ld.w	$r4,$r4,-1940(0x86c)
1c0067a8:	57fb8bff 	bl	-1144(0xffffb88) # 1c006330 <Queue_Init>
1c0067ac:	02800404 	addi.w	$r4,$r0,1(0x1)
1c0067b0:	57d693ff 	bl	-10608(0xfffd690) # 1c003e40 <timer_init>
1c0067b4:	1400038c 	lu12i.w	$r12,28(0x1c)
1c0067b8:	03880184 	ori	$r4,$r12,0x200
1c0067bc:	57c2e7ff 	bl	-15644(0xfffc2e4) # 1c002aa0 <Uart0_init>
1c0067c0:	1400038c 	lu12i.w	$r12,28(0x1c)
1c0067c4:	03880184 	ori	$r4,$r12,0x200
1c0067c8:	57c39fff 	bl	-15460(0xfffc39c) # 1c002b64 <Uart1_init>
1c0067cc:	57ca17ff 	bl	-13804(0xfffca14) # 1c0031e0 <EnableInt>
1c0067d0:	57ee93ff 	bl	-4464(0xfffee90) # 1c005660 <KEY_Scan>
1c0067d4:	0015008c 	move	$r12,$r4
1c0067d8:	0015018d 	move	$r13,$r12
1c0067dc:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0067e0:	02a0a58c 	addi.w	$r12,$r12,-2007(0x829)
1c0067e4:	2900018d 	st.b	$r13,$r12,0
1c0067e8:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0067ec:	02a0758c 	addi.w	$r12,$r12,-2019(0x81d)
1c0067f0:	2a00018c 	ld.bu	$r12,$r12,0
1c0067f4:	40002580 	beqz	$r12,36(0x24) # 1c006818 <main+0x194>
1c0067f8:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0067fc:	02a0358c 	addi.w	$r12,$r12,-2035(0x80d)
1c006800:	2a00018c 	ld.bu	$r12,$r12,0
1c006804:	0015018d 	move	$r13,$r12
1c006808:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c00680c:	02a0018c 	addi.w	$r12,$r12,-2048(0x800)
1c006810:	2980018d 	st.w	$r13,$r12,0
1c006814:	57f0b3ff 	bl	-3920(0xffff0b0) # 1c0058c4 <OLED_Clear>
1c006818:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c00681c:	029fc18c 	addi.w	$r12,$r12,2032(0x7f0)
1c006820:	2880018c 	ld.w	$r12,$r12,0
1c006824:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c006828:	5800118d 	beq	$r12,$r13,16(0x10) # 1c006838 <main+0x1b4>
1c00682c:	0280080d 	addi.w	$r13,$r0,2(0x2)
1c006830:	5800118d 	beq	$r12,$r13,16(0x10) # 1c006840 <main+0x1bc>
1c006834:	50001400 	b	20(0x14) # 1c006848 <main+0x1c4>
1c006838:	54069800 	bl	1688(0x698) # 1c006ed0 <Mode_TempHumi>
1c00683c:	50001400 	b	20(0x14) # 1c006850 <main+0x1cc>
1c006840:	54051000 	bl	1296(0x510) # 1c006d50 <Mode_YOLO>
1c006844:	50000c00 	b	12(0xc) # 1c006850 <main+0x1cc>
1c006848:	54049c00 	bl	1180(0x49c) # 1c006ce4 <Show_Menu>
1c00684c:	03400000 	andi	$r0,$r0,0x0
1c006850:	1cc7ff45 	pcaddu12i	$r5,409594(0x63ffa)
1c006854:	289f30a5 	ld.w	$r5,$r5,1996(0x7cc)
1c006858:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c00685c:	289f0084 	ld.w	$r4,$r4,1984(0x7c0)
1c006860:	57eb87ff 	bl	-5244(0xfffeb84) # 1c0053e4 <DHT11_Read_Data>
1c006864:	02803804 	addi.w	$r4,$r0,14(0xe)
1c006868:	57ad27ff 	bl	-21212(0xfffad24) # 1c00158c <gpio_get_pin>
1c00686c:	0015008c 	move	$r12,$r4
1c006870:	0015018d 	move	$r13,$r12
1c006874:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006878:	029e698c 	addi.w	$r12,$r12,1946(0x79a)
1c00687c:	2900018d 	st.b	$r13,$r12,0
1c006880:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006884:	029e118c 	addi.w	$r12,$r12,1924(0x784)
1c006888:	2a00018c 	ld.bu	$r12,$r12,0
1c00688c:	00150185 	move	$r5,$r12
1c006890:	02805004 	addi.w	$r4,$r0,20(0x14)
1c006894:	57ad4bff 	bl	-21176(0xfffad48) # 1c0015dc <gpio_write_pin>
1c006898:	5407d400 	bl	2004(0x7d4) # 1c00706c <SW_OPEN>
1c00689c:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c0068a0:	289e1084 	ld.w	$r4,$r4,1924(0x784)
1c0068a4:	57fadbff 	bl	-1320(0xffffad8) # 1c00637c <Queue_isEmpty>
1c0068a8:	0015008c 	move	$r12,$r4
1c0068ac:	4400ed80 	bnez	$r12,236(0xec) # 1c006998 <main+0x314>
1c0068b0:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c0068b4:	289dc084 	ld.w	$r4,$r4,1904(0x770)
1c0068b8:	57fb17ff 	bl	-1260(0xffffb14) # 1c0063cc <Queue_HadUse>
1c0068bc:	0015008c 	move	$r12,$r4
1c0068c0:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c0068c4:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0068c8:	289d118c 	ld.w	$r12,$r12,1860(0x744)
1c0068cc:	2900018d 	st.b	$r13,$r12,0
1c0068d0:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0068d4:	289ce18c 	ld.w	$r12,$r12,1848(0x738)
1c0068d8:	2a00018d 	ld.bu	$r13,$r12,0
1c0068dc:	0283c00c 	addi.w	$r12,$r0,240(0xf0)
1c0068e0:	6c00158d 	bgeu	$r12,$r13,20(0x14) # 1c0068f4 <main+0x270>
1c0068e4:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0068e8:	289c918c 	ld.w	$r12,$r12,1828(0x724)
1c0068ec:	02bfc00d 	addi.w	$r13,$r0,-16(0xff0)
1c0068f0:	2900018d 	st.b	$r13,$r12,0
1c0068f4:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c0068f8:	289c518c 	ld.w	$r12,$r12,1812(0x714)
1c0068fc:	2a00018c 	ld.bu	$r12,$r12,0
1c006900:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006904:	00150186 	move	$r6,$r12
1c006908:	1cc7ff45 	pcaddu12i	$r5,409594(0x63ffa)
1c00690c:	289cb0a5 	ld.w	$r5,$r5,1836(0x72c)
1c006910:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c006914:	289c4084 	ld.w	$r4,$r4,1808(0x710)
1c006918:	57fc63ff 	bl	-928(0xffffc60) # 1c006578 <Queue_Read>
1c00691c:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006920:	289bb18c 	ld.w	$r12,$r12,1772(0x6ec)
1c006924:	2a00018c 	ld.bu	$r12,$r12,0
1c006928:	40005d80 	beqz	$r12,92(0x5c) # 1c006984 <main+0x300>
1c00692c:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006930:	289b718c 	ld.w	$r12,$r12,1756(0x6dc)
1c006934:	2a00018c 	ld.bu	$r12,$r12,0
1c006938:	02bffd8c 	addi.w	$r12,$r12,-1(0xfff)
1c00693c:	1cc7ff4d 	pcaddu12i	$r13,409594(0x63ffa)
1c006940:	289be1ad 	ld.w	$r13,$r13,1784(0x6f8)
1c006944:	001031ac 	add.w	$r12,$r13,$r12
1c006948:	2a00018c 	ld.bu	$r12,$r12,0
1c00694c:	293fbecc 	st.b	$r12,$r22,-17(0xfef)
1c006950:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c006954:	0280bc0c 	addi.w	$r12,$r0,47(0x2f)
1c006958:	6c002d8d 	bgeu	$r12,$r13,44(0x2c) # 1c006984 <main+0x300>
1c00695c:	2a3fbecd 	ld.bu	$r13,$r22,-17(0xfef)
1c006960:	0280cc0c 	addi.w	$r12,$r0,51(0x33)
1c006964:	6800218d 	bltu	$r12,$r13,32(0x20) # 1c006984 <main+0x300>
1c006968:	2a3fbecc 	ld.bu	$r12,$r22,-17(0xfef)
1c00696c:	02bf418c 	addi.w	$r12,$r12,-48(0xfd0)
1c006970:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006974:	00005d8d 	ext.w.b	$r13,$r12
1c006978:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c00697c:	029a518c 	addi.w	$r12,$r12,1684(0x694)
1c006980:	2900018d 	st.b	$r13,$r12,0
1c006984:	0283c006 	addi.w	$r6,$r0,240(0xf0)
1c006988:	00150005 	move	$r5,$r0
1c00698c:	1cc7ff44 	pcaddu12i	$r4,409594(0x63ffa)
1c006990:	289aa084 	ld.w	$r4,$r4,1704(0x6a8)
1c006994:	57ccb3ff 	bl	-13136(0xfffccb0) # 1c003644 <memset>
1c006998:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c00699c:	0299d18c 	addi.w	$r12,$r12,1652(0x674)
1c0069a0:	2800018d 	ld.b	$r13,$r12,0
1c0069a4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0069a8:	0299ad8c 	addi.w	$r12,$r12,1643(0x66b)
1c0069ac:	2800018c 	ld.b	$r12,$r12,0
1c0069b0:	5800b9ac 	beq	$r13,$r12,184(0xb8) # 1c006a68 <main+0x3e4>
1c0069b4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0069b8:	0299618c 	addi.w	$r12,$r12,1624(0x658)
1c0069bc:	2800018c 	ld.b	$r12,$r12,0
1c0069c0:	6400a80c 	bge	$r0,$r12,168(0xa8) # 1c006a68 <main+0x3e4>
1c0069c4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0069c8:	0299218c 	addi.w	$r12,$r12,1608(0x648)
1c0069cc:	2800018d 	ld.b	$r13,$r12,0
1c0069d0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c0069d4:	5c0029ac 	bne	$r13,$r12,40(0x28) # 1c0069fc <main+0x378>
1c0069d8:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0069dc:	0298e18c 	addi.w	$r12,$r12,1592(0x638)
1c0069e0:	2a40018c 	ld.hu	$r12,$r12,0
1c0069e4:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c0069e8:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c0069ec:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c0069f0:	0298918c 	addi.w	$r12,$r12,1572(0x624)
1c0069f4:	2940018d 	st.h	$r13,$r12,0
1c0069f8:	50007000 	b	112(0x70) # 1c006a68 <main+0x3e4>
1c0069fc:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a00:	0298418c 	addi.w	$r12,$r12,1552(0x610)
1c006a04:	2800018d 	ld.b	$r13,$r12,0
1c006a08:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006a0c:	5c0029ac 	bne	$r13,$r12,40(0x28) # 1c006a34 <main+0x3b0>
1c006a10:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a14:	0298098c 	addi.w	$r12,$r12,1538(0x602)
1c006a18:	2a40018c 	ld.hu	$r12,$r12,0
1c006a1c:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006a20:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006a24:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a28:	0297b98c 	addi.w	$r12,$r12,1518(0x5ee)
1c006a2c:	2940018d 	st.h	$r13,$r12,0
1c006a30:	50003800 	b	56(0x38) # 1c006a68 <main+0x3e4>
1c006a34:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a38:	0297618c 	addi.w	$r12,$r12,1496(0x5d8)
1c006a3c:	2800018d 	ld.b	$r13,$r12,0
1c006a40:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006a44:	5c0025ac 	bne	$r13,$r12,36(0x24) # 1c006a68 <main+0x3e4>
1c006a48:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a4c:	0297318c 	addi.w	$r12,$r12,1484(0x5cc)
1c006a50:	2a40018c 	ld.hu	$r12,$r12,0
1c006a54:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006a58:	006f818d 	bstrpick.w	$r13,$r12,0xf,0x0
1c006a5c:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a60:	0296e18c 	addi.w	$r12,$r12,1464(0x5b8)
1c006a64:	2940018d 	st.h	$r13,$r12,0
1c006a68:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a6c:	0296918c 	addi.w	$r12,$r12,1444(0x5a4)
1c006a70:	2800018d 	ld.b	$r13,$r12,0
1c006a74:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a78:	02966d8c 	addi.w	$r12,$r12,1435(0x59b)
1c006a7c:	2900018d 	st.b	$r13,$r12,0
1c006a80:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006a84:	0296318c 	addi.w	$r12,$r12,1420(0x58c)
1c006a88:	2800018d 	ld.b	$r13,$r12,0
1c006a8c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006a90:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c006aa8 <main+0x424>
1c006a94:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006a98:	0296a18c 	addi.w	$r12,$r12,1448(0x5a8)
1c006a9c:	0280140d 	addi.w	$r13,$r0,5(0x5)
1c006aa0:	2980018d 	st.w	$r13,$r12,0
1c006aa4:	50005000 	b	80(0x50) # 1c006af4 <main+0x470>
1c006aa8:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006aac:	0295918c 	addi.w	$r12,$r12,1380(0x564)
1c006ab0:	2800018d 	ld.b	$r13,$r12,0
1c006ab4:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006ab8:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c006ad0 <main+0x44c>
1c006abc:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006ac0:	0296018c 	addi.w	$r12,$r12,1408(0x580)
1c006ac4:	0280240d 	addi.w	$r13,$r0,9(0x9)
1c006ac8:	2980018d 	st.w	$r13,$r12,0
1c006acc:	50002800 	b	40(0x28) # 1c006af4 <main+0x470>
1c006ad0:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006ad4:	0294f18c 	addi.w	$r12,$r12,1340(0x53c)
1c006ad8:	2800018d 	ld.b	$r13,$r12,0
1c006adc:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006ae0:	5c0015ac 	bne	$r13,$r12,20(0x14) # 1c006af4 <main+0x470>
1c006ae4:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006ae8:	0295618c 	addi.w	$r12,$r12,1368(0x558)
1c006aec:	0280340d 	addi.w	$r13,$r0,13(0xd)
1c006af0:	2980018d 	st.w	$r13,$r12,0
1c006af4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006af8:	0294618c 	addi.w	$r12,$r12,1304(0x518)
1c006afc:	2800018c 	ld.b	$r12,$r12,0
1c006b00:	6400340c 	bge	$r0,$r12,52(0x34) # 1c006b34 <main+0x4b0>
1c006b04:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b08:	0294498c 	addi.w	$r12,$r12,1298(0x512)
1c006b0c:	2a00018c 	ld.bu	$r12,$r12,0
1c006b10:	44002580 	bnez	$r12,36(0x24) # 1c006b34 <main+0x4b0>
1c006b14:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b18:	0294098c 	addi.w	$r12,$r12,1282(0x502)
1c006b1c:	0280040d 	addi.w	$r13,$r0,1(0x1)
1c006b20:	2900018d 	st.b	$r13,$r12,0
1c006b24:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006b28:	0294718c 	addi.w	$r12,$r12,1308(0x51c)
1c006b2c:	0280600d 	addi.w	$r13,$r0,24(0x18)
1c006b30:	2980018d 	st.w	$r13,$r12,0
1c006b34:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b38:	0293418c 	addi.w	$r12,$r12,1232(0x4d0)
1c006b3c:	2a00018c 	ld.bu	$r12,$r12,0
1c006b40:	00150185 	move	$r5,$r12
1c006b44:	02805004 	addi.w	$r4,$r0,20(0x14)
1c006b48:	57aa97ff 	bl	-21868(0xfffaa94) # 1c0015dc <gpio_write_pin>
1c006b4c:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b50:	0293018c 	addi.w	$r12,$r12,1216(0x4c0)
1c006b54:	2800018c 	ld.b	$r12,$r12,0
1c006b58:	03c0058c 	xori	$r12,$r12,0x1
1c006b5c:	0240058c 	sltui	$r12,$r12,1(0x1)
1c006b60:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006b64:	00150185 	move	$r5,$r12
1c006b68:	02807004 	addi.w	$r4,$r0,28(0x1c)
1c006b6c:	57aa73ff 	bl	-21904(0xfffaa70) # 1c0015dc <gpio_write_pin>
1c006b70:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b74:	0292718c 	addi.w	$r12,$r12,1180(0x49c)
1c006b78:	2800018d 	ld.b	$r13,$r12,0
1c006b7c:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006b80:	580019ac 	beq	$r13,$r12,24(0x18) # 1c006b98 <main+0x514>
1c006b84:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006b88:	0292218c 	addi.w	$r12,$r12,1160(0x488)
1c006b8c:	2800018d 	ld.b	$r13,$r12,0
1c006b90:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006b94:	5c000dac 	bne	$r13,$r12,12(0xc) # 1c006ba0 <main+0x51c>
1c006b98:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006b9c:	50000800 	b	8(0x8) # 1c006ba4 <main+0x520>
1c006ba0:	0015000c 	move	$r12,$r0
1c006ba4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006ba8:	00150185 	move	$r5,$r12
1c006bac:	02806c04 	addi.w	$r4,$r0,27(0x1b)
1c006bb0:	57aa2fff 	bl	-21972(0xfffaa2c) # 1c0015dc <gpio_write_pin>
1c006bb4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006bb8:	0291618c 	addi.w	$r12,$r12,1112(0x458)
1c006bbc:	2800018c 	ld.b	$r12,$r12,0
1c006bc0:	0012b00c 	sltu	$r12,$r0,$r12
1c006bc4:	0067818c 	bstrpick.w	$r12,$r12,0x7,0x0
1c006bc8:	00150185 	move	$r5,$r12
1c006bcc:	02806804 	addi.w	$r4,$r0,26(0x1a)
1c006bd0:	57aa0fff 	bl	-22004(0xfffaa0c) # 1c0015dc <gpio_write_pin>
1c006bd4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006bd8:	0290e58c 	addi.w	$r12,$r12,1081(0x439)
1c006bdc:	2a00018c 	ld.bu	$r12,$r12,0
1c006be0:	0280058c 	addi.w	$r12,$r12,1(0x1)
1c006be4:	0067818d 	bstrpick.w	$r13,$r12,0x7,0x0
1c006be8:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006bec:	0290958c 	addi.w	$r12,$r12,1061(0x425)
1c006bf0:	2900018d 	st.b	$r13,$r12,0
1c006bf4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006bf8:	0290658c 	addi.w	$r12,$r12,1049(0x419)
1c006bfc:	2a00018d 	ld.bu	$r13,$r12,0
1c006c00:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006c04:	6c00d58d 	bgeu	$r12,$r13,212(0xd4) # 1c006cd8 <main+0x654>
1c006c08:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c0c:	0290158c 	addi.w	$r12,$r12,1029(0x405)
1c006c10:	29000180 	st.b	$r0,$r12,0
1c006c14:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006c18:	2890118c 	ld.w	$r12,$r12,1028(0x404)
1c006c1c:	2a40018c 	ld.hu	$r12,$r12,0
1c006c20:	0015018d 	move	$r13,$r12
1c006c24:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006c28:	288fe18c 	ld.w	$r12,$r12,1016(0x3f8)
1c006c2c:	2a40018c 	ld.hu	$r12,$r12,0
1c006c30:	0015018e 	move	$r14,$r12
1c006c34:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c38:	028f618c 	addi.w	$r12,$r12,984(0x3d8)
1c006c3c:	2800018c 	ld.b	$r12,$r12,0
1c006c40:	0015018f 	move	$r15,$r12
1c006c44:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c48:	028f298c 	addi.w	$r12,$r12,970(0x3ca)
1c006c4c:	2a00018c 	ld.bu	$r12,$r12,0
1c006c50:	00150190 	move	$r16,$r12
1c006c54:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c58:	028ef18c 	addi.w	$r12,$r12,956(0x3bc)
1c006c5c:	2a40018c 	ld.hu	$r12,$r12,0
1c006c60:	00150191 	move	$r17,$r12
1c006c64:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c68:	028eb98c 	addi.w	$r12,$r12,942(0x3ae)
1c006c6c:	2a40018c 	ld.hu	$r12,$r12,0
1c006c70:	00150192 	move	$r18,$r12
1c006c74:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006c78:	028e818c 	addi.w	$r12,$r12,928(0x3a0)
1c006c7c:	2a40018c 	ld.hu	$r12,$r12,0
1c006c80:	02bef2d3 	addi.w	$r19,$r22,-68(0xfbc)
1c006c84:	2980006c 	st.w	$r12,$r3,0
1c006c88:	0015024b 	move	$r11,$r18
1c006c8c:	0015022a 	move	$r10,$r17
1c006c90:	00150209 	move	$r9,$r16
1c006c94:	001501e8 	move	$r8,$r15
1c006c98:	001501c7 	move	$r7,$r14
1c006c9c:	001501a6 	move	$r6,$r13
1c006ca0:	1c000045 	pcaddu12i	$r5,2(0x2)
1c006ca4:	028bf0a5 	addi.w	$r5,$r5,764(0x2fc)
1c006ca8:	00150264 	move	$r4,$r19
1c006cac:	57b87bff 	bl	-18312(0xfffb878) # 1c002524 <sprintf>
1c006cb0:	02bef2cc 	addi.w	$r12,$r22,-68(0xfbc)
1c006cb4:	00150184 	move	$r4,$r12
1c006cb8:	57ca4bff 	bl	-13752(0xfffca48) # 1c003700 <strlen>
1c006cbc:	0015008c 	move	$r12,$r4
1c006cc0:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006cc4:	02bef2cd 	addi.w	$r13,$r22,-68(0xfbc)
1c006cc8:	00150186 	move	$r6,$r12
1c006ccc:	001501a5 	move	$r5,$r13
1c006cd0:	157fd104 	lu12i.w	$r4,-262520(0xbfe88)
1c006cd4:	57bd0bff 	bl	-17144(0xfffbd08) # 1c0029dc <UART_SendDataALL>
1c006cd8:	02805004 	addi.w	$r4,$r0,20(0x14)
1c006cdc:	57c92bff 	bl	-14040(0xfffc928) # 1c003604 <delay_ms>
1c006ce0:	53faf3ff 	b	-1296(0xffffaf0) # 1c0067d0 <main+0x14c>

1c006ce4 <Show_Menu>:
Show_Menu():
1c006ce4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006ce8:	29803061 	st.w	$r1,$r3,12(0xc)
1c006cec:	29802076 	st.w	$r22,$r3,8(0x8)
1c006cf0:	02804076 	addi.w	$r22,$r3,16(0x10)
1c006cf4:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006cf8:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006cfc:	028b30c6 	addi.w	$r6,$r6,716(0x2cc)
1c006d00:	00150005 	move	$r5,$r0
1c006d04:	02802804 	addi.w	$r4,$r0,10(0xa)
1c006d08:	57f3bbff 	bl	-3144(0xffff3b8) # 1c0060c0 <OLED_Show_Str>
1c006d0c:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006d10:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006d14:	028af0c6 	addi.w	$r6,$r6,700(0x2bc)
1c006d18:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006d1c:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006d20:	57f3a3ff 	bl	-3168(0xffff3a0) # 1c0060c0 <OLED_Show_Str>
1c006d24:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006d28:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006d2c:	028ae0c6 	addi.w	$r6,$r6,696(0x2b8)
1c006d30:	02801405 	addi.w	$r5,$r0,5(0x5)
1c006d34:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006d38:	57f38bff 	bl	-3192(0xffff388) # 1c0060c0 <OLED_Show_Str>
1c006d3c:	03400000 	andi	$r0,$r0,0x0
1c006d40:	28803061 	ld.w	$r1,$r3,12(0xc)
1c006d44:	28802076 	ld.w	$r22,$r3,8(0x8)
1c006d48:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006d4c:	4c000020 	jirl	$r0,$r1,0

1c006d50 <Mode_YOLO>:
Mode_YOLO():
1c006d50:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006d54:	29803061 	st.w	$r1,$r3,12(0xc)
1c006d58:	29802076 	st.w	$r22,$r3,8(0x8)
1c006d5c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c006d60:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006d64:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006d68:	028a30c6 	addi.w	$r6,$r6,652(0x28c)
1c006d6c:	00150005 	move	$r5,$r0
1c006d70:	02802804 	addi.w	$r4,$r0,10(0xa)
1c006d74:	57f34fff 	bl	-3252(0xffff34c) # 1c0060c0 <OLED_Show_Str>
1c006d78:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006d7c:	028a518c 	addi.w	$r12,$r12,660(0x294)
1c006d80:	2800018c 	ld.b	$r12,$r12,0
1c006d84:	44002180 	bnez	$r12,32(0x20) # 1c006da4 <Mode_YOLO+0x54>
1c006d88:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006d8c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006d90:	0289d0c6 	addi.w	$r6,$r6,628(0x274)
1c006d94:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006d98:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006d9c:	57f327ff 	bl	-3292(0xffff324) # 1c0060c0 <OLED_Show_Str>
1c006da0:	50009000 	b	144(0x90) # 1c006e30 <Mode_YOLO+0xe0>
1c006da4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006da8:	0289a18c 	addi.w	$r12,$r12,616(0x268)
1c006dac:	2800018d 	ld.b	$r13,$r12,0
1c006db0:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c006db4:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c006dd4 <Mode_YOLO+0x84>
1c006db8:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006dbc:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006dc0:	028950c6 	addi.w	$r6,$r6,596(0x254)
1c006dc4:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006dc8:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006dcc:	57f2f7ff 	bl	-3340(0xffff2f4) # 1c0060c0 <OLED_Show_Str>
1c006dd0:	50006000 	b	96(0x60) # 1c006e30 <Mode_YOLO+0xe0>
1c006dd4:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006dd8:	0288e18c 	addi.w	$r12,$r12,568(0x238)
1c006ddc:	2800018d 	ld.b	$r13,$r12,0
1c006de0:	0280080c 	addi.w	$r12,$r0,2(0x2)
1c006de4:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c006e04 <Mode_YOLO+0xb4>
1c006de8:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006dec:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006df0:	0288d0c6 	addi.w	$r6,$r6,564(0x234)
1c006df4:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006df8:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006dfc:	57f2c7ff 	bl	-3388(0xffff2c4) # 1c0060c0 <OLED_Show_Str>
1c006e00:	50003000 	b	48(0x30) # 1c006e30 <Mode_YOLO+0xe0>
1c006e04:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006e08:	0288218c 	addi.w	$r12,$r12,520(0x208)
1c006e0c:	2800018d 	ld.b	$r13,$r12,0
1c006e10:	02800c0c 	addi.w	$r12,$r0,3(0x3)
1c006e14:	5c001dac 	bne	$r13,$r12,28(0x1c) # 1c006e30 <Mode_YOLO+0xe0>
1c006e18:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006e1c:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006e20:	028850c6 	addi.w	$r6,$r6,532(0x214)
1c006e24:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006e28:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006e2c:	57f297ff 	bl	-3436(0xffff294) # 1c0060c0 <OLED_Show_Str>
1c006e30:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e34:	0288318c 	addi.w	$r12,$r12,524(0x20c)
1c006e38:	2880018d 	ld.w	$r13,$r12,0
1c006e3c:	0280140c 	addi.w	$r12,$r0,5(0x5)
1c006e40:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c006e60 <Mode_YOLO+0x110>
1c006e44:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006e48:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006e4c:	0287e0c6 	addi.w	$r6,$r6,504(0x1f8)
1c006e50:	02801405 	addi.w	$r5,$r0,5(0x5)
1c006e54:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006e58:	57f26bff 	bl	-3480(0xffff268) # 1c0060c0 <OLED_Show_Str>
1c006e5c:	50006000 	b	96(0x60) # 1c006ebc <Mode_YOLO+0x16c>
1c006e60:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e64:	0287718c 	addi.w	$r12,$r12,476(0x1dc)
1c006e68:	2880018d 	ld.w	$r13,$r12,0
1c006e6c:	0280240c 	addi.w	$r12,$r0,9(0x9)
1c006e70:	5c0021ac 	bne	$r13,$r12,32(0x20) # 1c006e90 <Mode_YOLO+0x140>
1c006e74:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006e78:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006e7c:	028760c6 	addi.w	$r6,$r6,472(0x1d8)
1c006e80:	02801405 	addi.w	$r5,$r0,5(0x5)
1c006e84:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006e88:	57f23bff 	bl	-3528(0xffff238) # 1c0060c0 <OLED_Show_Str>
1c006e8c:	50003000 	b	48(0x30) # 1c006ebc <Mode_YOLO+0x16c>
1c006e90:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006e94:	0286b18c 	addi.w	$r12,$r12,428(0x1ac)
1c006e98:	2880018d 	ld.w	$r13,$r12,0
1c006e9c:	0280340c 	addi.w	$r12,$r0,13(0xd)
1c006ea0:	5c001dac 	bne	$r13,$r12,28(0x1c) # 1c006ebc <Mode_YOLO+0x16c>
1c006ea4:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006ea8:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006eac:	0286e0c6 	addi.w	$r6,$r6,440(0x1b8)
1c006eb0:	02801405 	addi.w	$r5,$r0,5(0x5)
1c006eb4:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006eb8:	57f20bff 	bl	-3576(0xffff208) # 1c0060c0 <OLED_Show_Str>
1c006ebc:	03400000 	andi	$r0,$r0,0x0
1c006ec0:	28803061 	ld.w	$r1,$r3,12(0xc)
1c006ec4:	28802076 	ld.w	$r22,$r3,8(0x8)
1c006ec8:	02804063 	addi.w	$r3,$r3,16(0x10)
1c006ecc:	4c000020 	jirl	$r0,$r1,0

1c006ed0 <Mode_TempHumi>:
Mode_TempHumi():
1c006ed0:	02bf4063 	addi.w	$r3,$r3,-48(0xfd0)
1c006ed4:	2980b061 	st.w	$r1,$r3,44(0x2c)
1c006ed8:	2980a076 	st.w	$r22,$r3,40(0x28)
1c006edc:	0280c076 	addi.w	$r22,$r3,48(0x30)
1c006ee0:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006ee4:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006ee8:	028630c6 	addi.w	$r6,$r6,396(0x18c)
1c006eec:	00150005 	move	$r5,$r0
1c006ef0:	02802804 	addi.w	$r4,$r0,10(0xa)
1c006ef4:	57f1cfff 	bl	-3636(0xffff1cc) # 1c0060c0 <OLED_Show_Str>
1c006ef8:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006efc:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006f00:	028610c6 	addi.w	$r6,$r6,388(0x184)
1c006f04:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006f08:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006f0c:	57f1b7ff 	bl	-3660(0xffff1b4) # 1c0060c0 <OLED_Show_Str>
1c006f10:	02804007 	addi.w	$r7,$r0,16(0x10)
1c006f14:	1c000046 	pcaddu12i	$r6,2(0x2)
1c006f18:	0285f0c6 	addi.w	$r6,$r6,380(0x17c)
1c006f1c:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006f20:	02804004 	addi.w	$r4,$r0,16(0x10)
1c006f24:	57f19fff 	bl	-3684(0xffff19c) # 1c0060c0 <OLED_Show_Str>
1c006f28:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f2c:	2883d18c 	ld.w	$r12,$r12,244(0xf4)
1c006f30:	2a40018c 	ld.hu	$r12,$r12,0
1c006f34:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006f38:	02800c07 	addi.w	$r7,$r0,3(0x3)
1c006f3c:	00150186 	move	$r6,$r12
1c006f40:	02800c05 	addi.w	$r5,$r0,3(0x3)
1c006f44:	0280e004 	addi.w	$r4,$r0,56(0x38)
1c006f48:	57ed07ff 	bl	-4860(0xfffed04) # 1c005c4c <OLED_ShowInt32Num>
1c006f4c:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f50:	2883318c 	ld.w	$r12,$r12,204(0xcc)
1c006f54:	2a40018c 	ld.hu	$r12,$r12,0
1c006f58:	02804008 	addi.w	$r8,$r0,16(0x10)
1c006f5c:	02800c07 	addi.w	$r7,$r0,3(0x3)
1c006f60:	00150186 	move	$r6,$r12
1c006f64:	02801805 	addi.w	$r5,$r0,6(0x6)
1c006f68:	0280e004 	addi.w	$r4,$r0,56(0x38)
1c006f6c:	57ece3ff 	bl	-4896(0xfffece0) # 1c005c4c <OLED_ShowInt32Num>
1c006f70:	1cc7ff2c 	pcaddu12i	$r12,409593(0x63ff9)
1c006f74:	0282518c 	addi.w	$r12,$r12,148(0x94)
1c006f78:	2a00018c 	ld.bu	$r12,$r12,0
1c006f7c:	40006580 	beqz	$r12,100(0x64) # 1c006fe0 <Mode_TempHumi+0x110>
1c006f80:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f84:	2882618c 	ld.w	$r12,$r12,152(0x98)
1c006f88:	2a40018c 	ld.hu	$r12,$r12,0
1c006f8c:	0015018d 	move	$r13,$r12
1c006f90:	1cc7ff4c 	pcaddu12i	$r12,409594(0x63ffa)
1c006f94:	2882318c 	ld.w	$r12,$r12,140(0x8c)
1c006f98:	2a40018c 	ld.hu	$r12,$r12,0
1c006f9c:	02bf42ce 	addi.w	$r14,$r22,-48(0xfd0)
1c006fa0:	00150187 	move	$r7,$r12
1c006fa4:	001501a6 	move	$r6,$r13
1c006fa8:	1c000045 	pcaddu12i	$r5,2(0x2)
1c006fac:	0283e0a5 	addi.w	$r5,$r5,248(0xf8)
1c006fb0:	001501c4 	move	$r4,$r14
1c006fb4:	57b573ff 	bl	-19088(0xfffb570) # 1c002524 <sprintf>
1c006fb8:	02bf42cc 	addi.w	$r12,$r22,-48(0xfd0)
1c006fbc:	00150184 	move	$r4,$r12
1c006fc0:	57c743ff 	bl	-14528(0xfffc740) # 1c003700 <strlen>
1c006fc4:	0015008c 	move	$r12,$r4
1c006fc8:	006f818c 	bstrpick.w	$r12,$r12,0xf,0x0
1c006fcc:	02bf42cd 	addi.w	$r13,$r22,-48(0xfd0)
1c006fd0:	00150186 	move	$r6,$r12
1c006fd4:	001501a5 	move	$r5,$r13
1c006fd8:	157fd004 	lu12i.w	$r4,-262528(0xbfe80)
1c006fdc:	57ba03ff 	bl	-17920(0xfffba00) # 1c0029dc <UART_SendDataALL>
1c006fe0:	03400000 	andi	$r0,$r0,0x0
1c006fe4:	2880b061 	ld.w	$r1,$r3,44(0x2c)
1c006fe8:	2880a076 	ld.w	$r22,$r3,40(0x28)
1c006fec:	0280c063 	addi.w	$r3,$r3,48(0x30)
1c006ff0:	4c000020 	jirl	$r0,$r1,0

1c006ff4 <BEEP_Init>:
BEEP_Init():
1c006ff4:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c006ff8:	29803061 	st.w	$r1,$r3,12(0xc)
1c006ffc:	29802076 	st.w	$r22,$r3,8(0x8)
1c007000:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007004:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007008:	02801004 	addi.w	$r4,$r0,4(0x4)
1c00700c:	57a5d3ff 	bl	-23088(0xfffa5d0) # 1c0015dc <gpio_write_pin>
1c007010:	02800405 	addi.w	$r5,$r0,1(0x1)
1c007014:	02801004 	addi.w	$r4,$r0,4(0x4)
1c007018:	57a84bff 	bl	-22456(0xfffa848) # 1c001860 <gpio_set_direction>
1c00701c:	03400000 	andi	$r0,$r0,0x0
1c007020:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007024:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007028:	02804063 	addi.w	$r3,$r3,16(0x10)
1c00702c:	4c000020 	jirl	$r0,$r1,0

1c007030 <SW_Init>:
SW_Init():
1c007030:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007034:	29803061 	st.w	$r1,$r3,12(0xc)
1c007038:	29802076 	st.w	$r22,$r3,8(0x8)
1c00703c:	02804076 	addi.w	$r22,$r3,16(0x10)
1c007040:	00150005 	move	$r5,$r0
1c007044:	02808804 	addi.w	$r4,$r0,34(0x22)
1c007048:	57a597ff 	bl	-23148(0xfffa594) # 1c0015dc <gpio_write_pin>
1c00704c:	00150005 	move	$r5,$r0
1c007050:	02808804 	addi.w	$r4,$r0,34(0x22)
1c007054:	57a80fff 	bl	-22516(0xfffa80c) # 1c001860 <gpio_set_direction>
1c007058:	03400000 	andi	$r0,$r0,0x0
1c00705c:	28803061 	ld.w	$r1,$r3,12(0xc)
1c007060:	28802076 	ld.w	$r22,$r3,8(0x8)
1c007064:	02804063 	addi.w	$r3,$r3,16(0x10)
1c007068:	4c000020 	jirl	$r0,$r1,0

1c00706c <SW_OPEN>:
SW_OPEN():
1c00706c:	02bfc063 	addi.w	$r3,$r3,-16(0xff0)
1c007070:	29803061 	st.w	$r1,$r3,12(0xc)
1c007074:	29802076 	st.w	$r22,$r3,8(0x8)
1c007078:	02804076 	addi.w	$r22,$r3,16(0x10)
1c00707c:	02808804 	addi.w	$r4,$r0,34(0x22)
1c007080:	57a50fff 	bl	-23284(0xfffa50c) # 1c00158c <gpio_get_pin>
1c007084:	0015008c 	move	$r12,$r4
1c007088:	0015018d 	move	$r13,$r12
1c00708c:	0280040c 	addi.w	$r12,$r0,1(0x1)
1c007090:	5c0019ac 	bne	$r13,$r12,24(0x18) # 1c0070a8 <SW_OPEN+0x3c>
1c007094:	00150005 	move	$r5,$r0
1c007098:	02801004 	addi.w	$r4,$r0,4(0x4)
1c00709c:	57a543ff 	bl	-23232(0xfffa540) # 1c0015dc <gpio_write_pin>
1c0070a0:	02819004 	addi.w	$r4,$r0,100(0x64)
1c0070a4:	57c563ff 	bl	-15008(0xfffc560) # 1c003604 <delay_ms>
1c0070a8:	03400000 	andi	$r0,$r0,0x0
1c0070ac:	28803061 	ld.w	$r1,$r3,12(0xc)
1c0070b0:	28802076 	ld.w	$r22,$r3,8(0x8)
1c0070b4:	02804063 	addi.w	$r3,$r3,16(0x10)
1c0070b8:	4c000020 	jirl	$r0,$r1,0

Disassembly of section .rodata:

1c0070c0 <msg_wakeup>:
msg_wakeup():
1c0070c0:	656b6177 	bge	$r11,$r23,93024(0x16b60) # 1c01dc20 <_sidata+0x14b68>
1c0070c4:	0a217075 	xvfmadd.d	$xr21,$xr3,$xr28,$xr2
	...

1c0070c9 <hexdecarr>:
hexdecarr():
1c0070c9:	33323130 	xvstelm.w	$xr16,$r9,-464(0x230),0x4
1c0070cd:	37363534 	0x37363534
1c0070d1:	62613938 	blt	$r9,$r24,-106184(0x26138) # 1bfed209 <_start-0x12df7>
1c0070d5:	66656463 	bge	$r3,$r3,-105116(0x26564) # 1bfed639 <_start-0x129c7>
1c0070d9:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0070dd:	79654b0a 	0x79654b0a
1c0070e1:	73657220 	vssrani.wu.d	$vr0,$vr17,0x1c
1c0070e5:	0d217465 	xvbitsel.v	$xr5,$xr3,$xr29,$xr2
1c0070e9:	0d00000a 	fsel	$f10,$f0,$f0,$fcc0
1c0070ed:	6970730a 	bltu	$r24,$r10,94320(0x17070) # 1c01e15d <_sidata+0x150a5>
1c0070f1:	6f6f6220 	bgeu	$r17,$r0,-37024(0x36f60) # 1bffe051 <_start-0x1faf>
1c0070f5:	0d000074 	fsel	$f20,$f3,$f0,$fcc0
1c0070f9:	676f640a 	bge	$r0,$r10,-37020(0x36f64) # 1bffe05d <_start-0x1fa3>
1c0070fd:	72616220 	0x72616220
1c007101:	0a0d216b 	0x0a0d216b
1c007105:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007109:	6b61770a 	bltu	$r24,$r10,-40588(0x36174) # 1bffd27d <_start-0x2d83>
1c00710d:	21705565 	sc.w	$r5,$r11,28756(0x7054)
1c007111:	b4000a0d 	0xb4000a0d
1c007115:	d01c001d 	0xd01c001d
1c007119:	d01c001e 	0xd01c001e
1c00711d:	d01c001e 	0xd01c001e
1c007121:	d01c001e 	0xd01c001e
1c007125:	d01c001e 	0xd01c001e
1c007129:	d01c001e 	0xd01c001e
1c00712d:	d01c001e 	0xd01c001e
1c007131:	d01c001e 	0xd01c001e
1c007135:	d01c001e 	0xd01c001e
1c007139:	d01c001e 	0xd01c001e
1c00713d:	cc1c001e 	0xcc1c001e
1c007141:	541c001d 	bl	7609344(0x741c00) # 1c748d41 <_sidata+0x73fc89>
1c007145:	541c001e 	bl	7871488(0x781c00) # 1c788d45 <_sidata+0x77fc8d>
1c007149:	541c001e 	bl	7871488(0x781c00) # 1c788d49 <_sidata+0x77fc91>
1c00714d:	541c001e 	bl	7871488(0x781c00) # 1c788d4d <_sidata+0x77fc95>
1c007151:	541c001e 	bl	7871488(0x781c00) # 1c788d51 <_sidata+0x77fc99>
1c007155:	541c001e 	bl	7871488(0x781c00) # 1c788d55 <_sidata+0x77fc9d>
1c007159:	541c001e 	bl	7871488(0x781c00) # 1c788d59 <_sidata+0x77fca1>
1c00715d:	541c001e 	bl	7871488(0x781c00) # 1c788d5d <_sidata+0x77fca5>
1c007161:	541c001e 	bl	7871488(0x781c00) # 1c788d61 <_sidata+0x77fca9>
1c007165:	d01c001e 	0xd01c001e
1c007169:	d01c001e 	0xd01c001e
1c00716d:	d01c001e 	0xd01c001e
1c007171:	d01c001e 	0xd01c001e
1c007175:	d01c001e 	0xd01c001e
1c007179:	d01c001e 	0xd01c001e
1c00717d:	d01c001e 	0xd01c001e
1c007181:	d01c001e 	0xd01c001e
1c007185:	d01c001e 	0xd01c001e
1c007189:	d01c001e 	0xd01c001e
1c00718d:	d01c001e 	0xd01c001e
1c007191:	d01c001e 	0xd01c001e
1c007195:	d01c001e 	0xd01c001e
1c007199:	d01c001e 	0xd01c001e
1c00719d:	d01c001e 	0xd01c001e
1c0071a1:	d01c001e 	0xd01c001e
1c0071a5:	d01c001e 	0xd01c001e
1c0071a9:	d01c001e 	0xd01c001e
1c0071ad:	d01c001e 	0xd01c001e
1c0071b1:	d01c001e 	0xd01c001e
1c0071b5:	d01c001e 	0xd01c001e
1c0071b9:	d01c001e 	0xd01c001e
1c0071bd:	d01c001e 	0xd01c001e
1c0071c1:	d01c001e 	0xd01c001e
1c0071c5:	d01c001e 	0xd01c001e
1c0071c9:	d01c001e 	0xd01c001e
1c0071cd:	d01c001e 	0xd01c001e
1c0071d1:	d01c001e 	0xd01c001e
1c0071d5:	d01c001e 	0xd01c001e
1c0071d9:	d01c001e 	0xd01c001e
1c0071dd:	d01c001e 	0xd01c001e
1c0071e1:	d01c001e 	0xd01c001e
1c0071e5:	d01c001e 	0xd01c001e
1c0071e9:	d01c001e 	0xd01c001e
1c0071ed:	d01c001e 	0xd01c001e
1c0071f1:	d01c001e 	0xd01c001e
1c0071f5:	d01c001e 	0xd01c001e
1c0071f9:	d01c001e 	0xd01c001e
1c0071fd:	d01c001e 	0xd01c001e
1c007201:	d01c001e 	0xd01c001e
1c007205:	441c001e 	bnez	$r0,-517120(0x781c00) # 1bf88e05 <_start-0x771fb>
1c007209:	6c1c001d 	bgeu	$r0,$r29,7168(0x1c00) # 1c008e09 <tfont32+0x8b1>
1c00720d:	d41c001c 	0xd41c001c
1c007211:	d01c001c 	0xd01c001c
1c007215:	d01c001e 	0xd01c001e
1c007219:	d01c001e 	0xd01c001e
1c00721d:	d01c001e 	0xd01c001e
1c007221:	d01c001e 	0xd01c001e
1c007225:	d01c001e 	0xd01c001e
1c007229:	d01c001e 	0xd01c001e
1c00722d:	d01c001e 	0xd01c001e
1c007231:	d01c001e 	0xd01c001e
1c007235:	d01c001e 	0xd01c001e
1c007239:	0c1c001e 	0x0c1c001e
1c00723d:	7c1c001d 	0x7c1c001d
1c007241:	d01c001d 	0xd01c001d
1c007245:	d01c001e 	0xd01c001e
1c007249:	401c001e 	beqz	$r0,-517120(0x781c00) # 1bf88e49 <_start-0x771b7>
1c00724d:	d01c001c 	0xd01c001c
1c007251:	9c1c001e 	0x9c1c001e
1c007255:	d01c001c 	0xd01c001c
1c007259:	d01c001e 	0xd01c001e
1c00725d:	7c1c001e 	0x7c1c001e
1c007261:	681c001d 	bltu	$r0,$r29,7168(0x1c00) # 1c008e61 <tfont32+0x909>
1c007265:	8c1c0023 	0x8c1c0023
1c007269:	8c1c0024 	0x8c1c0024
1c00726d:	8c1c0024 	0x8c1c0024
1c007271:	8c1c0024 	0x8c1c0024
1c007275:	8c1c0024 	0x8c1c0024
1c007279:	8c1c0024 	0x8c1c0024
1c00727d:	8c1c0024 	0x8c1c0024
1c007281:	8c1c0024 	0x8c1c0024
1c007285:	8c1c0024 	0x8c1c0024
1c007289:	8c1c0024 	0x8c1c0024
1c00728d:	881c0024 	0x881c0024
1c007291:	101c0023 	addu16i.d	$r3,$r1,1792(0x700)
1c007295:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c007299:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c00729d:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072a1:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072a5:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072a9:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072ad:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072b1:	101c0024 	addu16i.d	$r4,$r1,1792(0x700)
1c0072b5:	8c1c0024 	0x8c1c0024
1c0072b9:	8c1c0024 	0x8c1c0024
1c0072bd:	8c1c0024 	0x8c1c0024
1c0072c1:	8c1c0024 	0x8c1c0024
1c0072c5:	8c1c0024 	0x8c1c0024
1c0072c9:	8c1c0024 	0x8c1c0024
1c0072cd:	8c1c0024 	0x8c1c0024
1c0072d1:	8c1c0024 	0x8c1c0024
1c0072d5:	8c1c0024 	0x8c1c0024
1c0072d9:	8c1c0024 	0x8c1c0024
1c0072dd:	8c1c0024 	0x8c1c0024
1c0072e1:	8c1c0024 	0x8c1c0024
1c0072e5:	8c1c0024 	0x8c1c0024
1c0072e9:	8c1c0024 	0x8c1c0024
1c0072ed:	8c1c0024 	0x8c1c0024
1c0072f1:	8c1c0024 	0x8c1c0024
1c0072f5:	8c1c0024 	0x8c1c0024
1c0072f9:	8c1c0024 	0x8c1c0024
1c0072fd:	8c1c0024 	0x8c1c0024
1c007301:	8c1c0024 	0x8c1c0024
1c007305:	8c1c0024 	0x8c1c0024
1c007309:	8c1c0024 	0x8c1c0024
1c00730d:	8c1c0024 	0x8c1c0024
1c007311:	8c1c0024 	0x8c1c0024
1c007315:	8c1c0024 	0x8c1c0024
1c007319:	8c1c0024 	0x8c1c0024
1c00731d:	8c1c0024 	0x8c1c0024
1c007321:	8c1c0024 	0x8c1c0024
1c007325:	8c1c0024 	0x8c1c0024
1c007329:	8c1c0024 	0x8c1c0024
1c00732d:	8c1c0024 	0x8c1c0024
1c007331:	8c1c0024 	0x8c1c0024
1c007335:	8c1c0024 	0x8c1c0024
1c007339:	8c1c0024 	0x8c1c0024
1c00733d:	8c1c0024 	0x8c1c0024
1c007341:	8c1c0024 	0x8c1c0024
1c007345:	8c1c0024 	0x8c1c0024
1c007349:	8c1c0024 	0x8c1c0024
1c00734d:	8c1c0024 	0x8c1c0024
1c007351:	8c1c0024 	0x8c1c0024
1c007355:	f01c0024 	0xf01c0024
1c007359:	081c0022 	fmadd.s	$f2,$f1,$f0,$f24
1c00735d:	781c0022 	0x781c0022
1c007361:	8c1c0022 	0x8c1c0022
1c007365:	8c1c0024 	0x8c1c0024
1c007369:	8c1c0024 	0x8c1c0024
1c00736d:	8c1c0024 	0x8c1c0024
1c007371:	8c1c0024 	0x8c1c0024
1c007375:	8c1c0024 	0x8c1c0024
1c007379:	8c1c0024 	0x8c1c0024
1c00737d:	8c1c0024 	0x8c1c0024
1c007381:	8c1c0024 	0x8c1c0024
1c007385:	8c1c0024 	0x8c1c0024
1c007389:	b41c0024 	0xb41c0024
1c00738d:	2c1c0022 	vld	$vr2,$r1,1792(0x700)
1c007391:	8c1c0023 	0x8c1c0023
1c007395:	8c1c0024 	0x8c1c0024
1c007399:	d81c0024 	0xd81c0024
1c00739d:	8c1c0021 	0x8c1c0021
1c0073a1:	3c1c0024 	0x3c1c0024
1c0073a5:	8c1c0022 	0x8c1c0022
1c0073a9:	8c1c0024 	0x8c1c0024
1c0073ad:	2c1c0024 	vld	$vr4,$r1,1792(0x700)
1c0073b1:	0a1c0023 	xvfmadd.s	$xr3,$xr1,$xr0,$xr24
1c0073b5:	7c000000 	0x7c000000
1c0073b9:	7c7c7c7c 	0x7c7c7c7c
1c0073bd:	7c7c7c7c 	0x7c7c7c7c
1c0073c1:	7c7c7c7c 	0x7c7c7c7c
1c0073c5:	7c7c7c7c 	0x7c7c7c7c
1c0073c9:	7c7c7c7c 	0x7c7c7c7c
1c0073cd:	7c7c7c7c 	0x7c7c7c7c
1c0073d1:	7c7c7c7c 	0x7c7c7c7c
1c0073d5:	7c7c7c7c 	0x7c7c7c7c
1c0073d9:	7c7c7c7c 	0x7c7c7c7c
1c0073dd:	7c7c7c7c 	0x7c7c7c7c
1c0073e1:	7c7c7c7c 	0x7c7c7c7c
1c0073e5:	7c7c7c7c 	0x7c7c7c7c
1c0073e9:	7c7c7c7c 	0x7c7c7c7c
1c0073ed:	7c7c7c7c 	0x7c7c7c7c
1c0073f1:	7c7c7c7c 	0x7c7c7c7c
1c0073f5:	7c7c7c7c 	0x7c7c7c7c
1c0073f9:	7c7c7c7c 	0x7c7c7c7c
1c0073fd:	7c7c7c7c 	0x7c7c7c7c
1c007401:	7c7c7c7c 	0x7c7c7c7c
1c007405:	7c7c7c7c 	0x7c7c7c7c
1c007409:	7c7c7c7c 	0x7c7c7c7c
1c00740d:	7c7c7c7c 	0x7c7c7c7c
1c007411:	7c7c7c7c 	0x7c7c7c7c
1c007415:	7c7c7c7c 	0x7c7c7c7c
1c007419:	7c00000a 	0x7c00000a
1c00741d:	7c20207c 	0x7c20207c
1c007421:	7c7c7c7c 	0x7c7c7c7c
1c007425:	7c7c7c7c 	0x7c7c7c7c
1c007429:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00742d:	7c202020 	0x7c202020
1c007431:	7c7c7c7c 	0x7c7c7c7c
1c007435:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007439:	7c202020 	0x7c202020
1c00743d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007441:	7c7c2020 	0x7c7c2020
1c007445:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007449:	7c7c7c20 	0x7c7c7c20
1c00744d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007451:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007455:	7c7c7c7c 	0x7c7c7c7c
1c007459:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c00745d:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007461:	7c7c7c7c 	0x7c7c7c7c
1c007465:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007469:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00746d:	7c7c7c7c 	0x7c7c7c7c
1c007471:	7c202020 	0x7c202020
1c007475:	7c7c7c7c 	0x7c7c7c7c
1c007479:	7c7c2020 	0x7c7c2020
1c00747d:	7c00000a 	0x7c00000a
1c007481:	7c20207c 	0x7c20207c
1c007485:	7c7c7c7c 	0x7c7c7c7c
1c007489:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c00748d:	7c7c2020 	0x7c7c2020
1c007491:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007495:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007499:	7c7c2020 	0x7c7c2020
1c00749d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c0074a1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074a5:	7c202020 	0x7c202020
1c0074a9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074ad:	7c7c7c20 	0x7c7c7c20
1c0074b1:	7c20207c 	0x7c20207c
1c0074b5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074b9:	7c7c7c20 	0x7c7c7c20
1c0074bd:	7c202020 	0x7c202020
1c0074c1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074c5:	7c7c7c20 	0x7c7c7c20
1c0074c9:	7c202020 	0x7c202020
1c0074cd:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074d1:	7c7c7c20 	0x7c7c7c20
1c0074d5:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0074d9:	7c7c7c7c 	0x7c7c7c7c
1c0074dd:	7c7c2020 	0x7c7c2020
1c0074e1:	7c00000a 	0x7c00000a
1c0074e5:	7c20207c 	0x7c20207c
1c0074e9:	7c7c7c7c 	0x7c7c7c7c
1c0074ed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074f1:	7c7c7c20 	0x7c7c7c20
1c0074f5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074f9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0074fd:	7c7c7c20 	0x7c7c7c20
1c007501:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007505:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007509:	20207c20 	ll.w	$r0,$r1,8316(0x207c)
1c00750d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007511:	7c7c7c20 	0x7c7c7c20
1c007515:	7c7c2020 	0x7c7c2020
1c007519:	7c7c7c7c 	0x7c7c7c7c
1c00751d:	7c7c7c7c 	0x7c7c7c7c
1c007521:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007525:	7c7c7c20 	0x7c7c7c20
1c007529:	7c7c7c7c 	0x7c7c7c7c
1c00752d:	7c7c2020 	0x7c7c2020
1c007531:	7c7c7c7c 	0x7c7c7c7c
1c007535:	7c7c7c20 	0x7c7c7c20
1c007539:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c00753d:	7c7c7c20 	0x7c7c7c20
1c007541:	7c7c2020 	0x7c7c2020
1c007545:	7c00000a 	0x7c00000a
1c007549:	7c20207c 	0x7c20207c
1c00754d:	7c7c7c7c 	0x7c7c7c7c
1c007551:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007555:	7c7c7c20 	0x7c7c7c20
1c007559:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c00755d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007561:	7c7c7c20 	0x7c7c7c20
1c007565:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007569:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c00756d:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c007571:	207c7c20 	ll.w	$r0,$r1,31868(0x7c7c)
1c007575:	7c7c7c20 	0x7c7c7c20
1c007579:	7c7c2020 	0x7c7c2020
1c00757d:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007581:	7c7c7c20 	0x7c7c7c20
1c007585:	7c7c7c7c 	0x7c7c7c7c
1c007589:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00758d:	7c7c7c7c 	0x7c7c7c7c
1c007591:	7c7c2020 	0x7c7c2020
1c007595:	7c7c7c7c 	0x7c7c7c7c
1c007599:	7c7c7c20 	0x7c7c7c20
1c00759d:	7c7c2020 	0x7c7c2020
1c0075a1:	7c7c2020 	0x7c7c2020
1c0075a5:	7c7c2020 	0x7c7c2020
1c0075a9:	7c00000a 	0x7c00000a
1c0075ad:	7c20207c 	0x7c20207c
1c0075b1:	7c7c7c7c 	0x7c7c7c7c
1c0075b5:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075b9:	7c7c7c20 	0x7c7c7c20
1c0075bd:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075c1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075c5:	7c7c7c20 	0x7c7c7c20
1c0075c9:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075cd:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075d1:	7c7c7c20 	0x7c7c7c20
1c0075d5:	207c2020 	ll.w	$r0,$r1,31776(0x7c20)
1c0075d9:	7c7c7c20 	0x7c7c7c20
1c0075dd:	7c7c2020 	0x7c7c2020
1c0075e1:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075e5:	7c7c7c20 	0x7c7c7c20
1c0075e9:	7c7c7c7c 	0x7c7c7c7c
1c0075ed:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0075f1:	7c7c7c20 	0x7c7c7c20
1c0075f5:	7c7c2020 	0x7c7c2020
1c0075f9:	7c7c7c7c 	0x7c7c7c7c
1c0075fd:	7c7c7c20 	0x7c7c7c20
1c007601:	7c7c2020 	0x7c7c2020
1c007605:	7c20207c 	0x7c20207c
1c007609:	7c7c2020 	0x7c7c2020
1c00760d:	7c00000a 	0x7c00000a
1c007611:	7c20207c 	0x7c20207c
1c007615:	7c7c7c7c 	0x7c7c7c7c
1c007619:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c00761d:	7c7c2020 	0x7c7c2020
1c007621:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007625:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007629:	7c7c2020 	0x7c7c2020
1c00762d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007631:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007635:	7c7c7c20 	0x7c7c7c20
1c007639:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c00763d:	7c7c7c20 	0x7c7c7c20
1c007641:	7c202020 	0x7c202020
1c007645:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007649:	7c7c7c20 	0x7c7c7c20
1c00764d:	7c202020 	0x7c202020
1c007651:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c007655:	7c7c7c7c 	0x7c7c7c7c
1c007659:	7c202020 	0x7c202020
1c00765d:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007661:	7c7c7c20 	0x7c7c7c20
1c007665:	7c7c2020 	0x7c7c2020
1c007669:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c00766d:	7c7c2020 	0x7c7c2020
1c007671:	7c00000a 	0x7c00000a
1c007675:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c007679:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00767d:	7c7c7c7c 	0x7c7c7c7c
1c007681:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007685:	7c202020 	0x7c202020
1c007689:	7c7c7c7c 	0x7c7c7c7c
1c00768d:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c007691:	7c202020 	0x7c202020
1c007695:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c007699:	7c7c7c20 	0x7c7c7c20
1c00769d:	20207c7c 	ll.w	$r28,$r3,8316(0x207c)
1c0076a1:	7c7c7c20 	0x7c7c7c20
1c0076a5:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c0076a9:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0076ad:	7c7c7c7c 	0x7c7c7c7c
1c0076b1:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c0076b5:	7c202020 	0x7c202020
1c0076b9:	7c7c7c7c 	0x7c7c7c7c
1c0076bd:	2020207c 	ll.w	$r28,$r3,8224(0x2020)
1c0076c1:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c0076c5:	7c7c7c7c 	0x7c7c7c7c
1c0076c9:	7c7c2020 	0x7c7c2020
1c0076cd:	207c7c7c 	ll.w	$r28,$r3,31868(0x7c7c)
1c0076d1:	7c7c2020 	0x7c7c2020
1c0076d5:	7c00000a 	0x7c00000a
1c0076d9:	7c7c7c7c 	0x7c7c7c7c
1c0076dd:	7c7c7c7c 	0x7c7c7c7c
1c0076e1:	7c7c7c7c 	0x7c7c7c7c
1c0076e5:	7c7c7c7c 	0x7c7c7c7c
1c0076e9:	7c7c7c7c 	0x7c7c7c7c
1c0076ed:	7c7c7c7c 	0x7c7c7c7c
1c0076f1:	7c7c7c7c 	0x7c7c7c7c
1c0076f5:	7c7c7c7c 	0x7c7c7c7c
1c0076f9:	7c7c7c7c 	0x7c7c7c7c
1c0076fd:	325b7c7c 	xvldrepl.h	$xr28,$r3,-578(0xdbe)
1c007701:	20303230 	ll.w	$r16,$r17,12336(0x3030)
1c007705:	4e4f4f4c 	jirl	$r12,$r26,-110772(0x24f4c)
1c007709:	4e4f5347 	jirl	$r7,$r26,-110768(0x24f50)
1c00770d:	7c7c7c5d 	0x7c7c7c5d
1c007711:	7c7c7c7c 	0x7c7c7c7c
1c007715:	7c7c7c7c 	0x7c7c7c7c
1c007719:	7c7c7c7c 	0x7c7c7c7c
1c00771d:	7c7c7c7c 	0x7c7c7c7c
1c007721:	7c7c7c7c 	0x7c7c7c7c
1c007725:	7c7c7c7c 	0x7c7c7c7c
1c007729:	7c7c7c7c 	0x7c7c7c7c
1c00772d:	7c7c7c7c 	0x7c7c7c7c
1c007731:	7c7c7c7c 	0x7c7c7c7c
1c007735:	7c7c7c7c 	0x7c7c7c7c
1c007739:	0900000a 	0x0900000a
1c00773d:	0a006425 	0x0a006425
1c007741:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007745:	776f440a 	xvssrarni.du.q	$xr10,$xr0,0x51
1c007749:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c00774d:	0050550a 	0x0050550a
1c007751:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c007755:	6c754d0a 	bgeu	$r8,$r10,30028(0x754c) # 1c00eca1 <_sidata+0x5be9>
1c007759:	776f4469 	xvssrarni.du.q	$xr9,$xr3,0x51
1c00775d:	0d00006e 	fsel	$f14,$f3,$f0,$fcc0
1c007761:	756f430a 	0x756f430a
1c007765:	4f20746e 	jirl	$r14,$r3,-57228(0x32074)
1c007769:	0d000056 	fsel	$f22,$f2,$f0,$fcc0
1c00776d:	3030090a 	0x3030090a
1c007771:	09313009 	0x09313009
1c007775:	30093230 	0x30093230
1c007779:	34300933 	0x34300933
1c00777d:	09353009 	0x09353009
1c007781:	30093630 	0x30093630
1c007785:	38300937 	fldx.s	$f23,$r9,$r2
1c007789:	09393009 	0x09393009
1c00778d:	31093031 	0x31093031
1c007791:	0d000031 	fsel	$f17,$f1,$f0,$fcc0
1c007795:	746e630a 	0x746e630a
1c007799:	09000000 	0x09000000
1c00779d:	00643425 	bstrins.w	$r5,$r1,0x4,0xd
1c0077a1:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0077a5:	7361420a 	vssrani.w.d	$vr10,$vr16,0x10
1c0077a9:	6c615665 	bgeu	$r19,$r5,24916(0x6154) # 1c00d8fd <_sidata+0x4845>
1c0077ad:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0077b1:	6275530a 	blt	$r24,$r10,-101040(0x27550) # 1bfeed01 <_start-0x112ff>
1c0077b5:	006c6156 	bstrins.w	$r22,$r10,0xc,0x18
1c0077b9:	09000000 	0x09000000
1c0077bd:	00643225 	bstrins.w	$r5,$r17,0x4,0xc
1c0077c1:	09000000 	0x09000000
1c0077c5:	00643325 	bstrins.w	$r5,$r25,0x4,0xc
1c0077c9:	0d000000 	fsel	$f0,$f0,$f0,$fcc0
1c0077cd:	203c200a 	ll.w	$r10,$r0,15392(0x3c20)
1c0077d1:	3a515249 	0x3a515249
1c0077d5:	20642520 	ll.w	$r0,$r9,25636(0x6424)
1c0077d9:	636e7566 	blt	$r11,$r6,-37260(0x36e74) # 1bffe64d <_start-0x19b3>
1c0077dd:	2073253a 	ll.w	$r26,$r9,29476(0x7324)
1c0077e1:	0d3e2020 	0x0d3e2020
1c0077e5:	0a00000a 	0x0a00000a
1c0077e9:	2e2e2e2e 	0x2e2e2e2e
1c0077ed:	2e2e2e2e 	0x2e2e2e2e
1c0077f1:	2e2e2e2e 	0x2e2e2e2e
1c0077f5:	464f532e 	bnez	$r25,3821392(0x3a4f50) # 1c3ac745 <_sidata+0x3a368d>
1c0077f9:	4e495f54 	jirl	$r20,$r26,-112292(0x2495c)
1c0077fd:	2e2e2e54 	0x2e2e2e54
1c007801:	2e2e2e2e 	0x2e2e2e2e
1c007805:	2e2e2e2e 	0x2e2e2e2e
1c007809:	0a2e2e2e 	xvfmadd.d	$xr14,$xr17,$xr11,$xr28
1c00780d:	0d00000d 	fsel	$f13,$f0,$f0,$fcc0
1c007811:	2e2e2e0a 	0x2e2e2e0a
1c007815:	2e2e2e2e 	0x2e2e2e2e
1c007819:	2e2e2e2e 	0x2e2e2e2e
1c00781d:	41422e2e 	beqz	$r17,3752492(0x39422c) # 1c39ba49 <_sidata+0x392991>
1c007821:	41465f54 	beqz	$r26,-3062180(0x51465c) # 1bd1be7d <_start-0x2e4183>
1c007825:	2e2e4c49 	0x2e2e4c49
1c007829:	2e2e2e2e 	0x2e2e2e2e
1c00782d:	2e2e2e2e 	0x2e2e2e2e
1c007831:	2e2e2e2e 	0x2e2e2e2e
1c007835:	0d000a0d 	fsel	$f13,$f16,$f2,$fcc0
1c007839:	2e2e2e0a 	0x2e2e2e0a
1c00783d:	2e2e2e2e 	0x2e2e2e2e
1c007841:	2e2e2e2e 	0x2e2e2e2e
1c007845:	44412e2e 	bnez	$r17,3686700(0x38412c) # 1c38b971 <_sidata+0x3828b9>
1c007849:	2e2e2e43 	0x2e2e2e43
1c00784d:	2e2e2e2e 	0x2e2e2e2e
1c007851:	2e2e2e2e 	0x2e2e2e2e
1c007855:	0d2e2e2e 	xvbitsel.v	$xr14,$xr17,$xr11,$xr28
1c007859:	4300000a 	beqz	$r0,2818048(0x2b0000) # 1c2b7859 <_sidata+0x2ae7a1>
1c00785d:	2065726f 	ll.w	$r15,$r19,25968(0x6570)
1c007861:	656d6954 	bge	$r10,$r20,93544(0x16d68) # 1c01e5c9 <_sidata+0x15511>
1c007865:	6c632072 	bgeu	$r3,$r18,25376(0x6320) # 1c00db85 <_sidata+0x4acd>
1c007869:	20726165 	ll.w	$r5,$r11,29280(0x7260)
1c00786d:	65746e69 	bge	$r19,$r9,95340(0x1746c) # 1c01ecd9 <_sidata+0x15c21>
1c007871:	70757272 	vmax.wu	$vr18,$vr19,$vr28
1c007875:	0d2e2e74 	xvbitsel.v	$xr20,$xr19,$xr11,$xr28
1c007879:	 	ldx.b	$r10,$r0,$r0

1c00787c <Ext_IrqHandle>:
1c00787c:	1c003f38 	pcaddu12i	$r24,505(0x1f9)
1c007880:	1c003f84 	pcaddu12i	$r4,508(0x1fc)
1c007884:	1c003fd0 	pcaddu12i	$r16,510(0x1fe)
1c007888:	1c00401c 	pcaddu12i	$r28,512(0x200)
1c00788c:	1c004068 	pcaddu12i	$r8,515(0x203)
1c007890:	1c0040b4 	pcaddu12i	$r20,517(0x205)
1c007894:	1c004100 	pcaddu12i	$r0,520(0x208)
1c007898:	1c00414c 	pcaddu12i	$r12,522(0x20a)
1c00789c:	1c004198 	pcaddu12i	$r24,524(0x20c)
1c0078a0:	1c0041e4 	pcaddu12i	$r4,527(0x20f)
1c0078a4:	1c004230 	pcaddu12i	$r16,529(0x211)
1c0078a8:	1c00427c 	pcaddu12i	$r28,531(0x213)
1c0078ac:	1c0042c8 	pcaddu12i	$r8,534(0x216)
1c0078b0:	1c004314 	pcaddu12i	$r20,536(0x218)
1c0078b4:	1c004360 	pcaddu12i	$r0,539(0x21b)
1c0078b8:	1c0043ac 	pcaddu12i	$r12,541(0x21d)
1c0078bc:	1c0043f8 	pcaddu12i	$r24,543(0x21f)
1c0078c0:	1c004444 	pcaddu12i	$r4,546(0x222)
1c0078c4:	1c004490 	pcaddu12i	$r16,548(0x224)
1c0078c8:	1c0044dc 	pcaddu12i	$r28,550(0x226)
1c0078cc:	1c004528 	pcaddu12i	$r8,553(0x229)
1c0078d0:	1c004574 	pcaddu12i	$r20,555(0x22b)
1c0078d4:	1c0045c0 	pcaddu12i	$r0,558(0x22e)
1c0078d8:	1c00460c 	pcaddu12i	$r12,560(0x230)
1c0078dc:	1c004658 	pcaddu12i	$r24,562(0x232)
1c0078e0:	1c0046a4 	pcaddu12i	$r4,565(0x235)
1c0078e4:	1c0046f0 	pcaddu12i	$r16,567(0x237)
1c0078e8:	1c00473c 	pcaddu12i	$r28,569(0x239)
1c0078ec:	1c004788 	pcaddu12i	$r8,572(0x23c)
1c0078f0:	1c0047d4 	pcaddu12i	$r20,574(0x23e)
1c0078f4:	1c004820 	pcaddu12i	$r0,577(0x241)
1c0078f8:	1c00486c 	pcaddu12i	$r12,579(0x243)
1c0078fc:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007900:	1c004b00 	pcaddu12i	$r0,600(0x258)
1c007904:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007908:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c00790c:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007910:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007914:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007918:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c00791c:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007920:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007924:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007928:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c00792c:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007930:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007934:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c007938:	1c004b50 	pcaddu12i	$r16,602(0x25a)
1c00793c:	1c004b1c 	pcaddu12i	$r28,600(0x258)

1c007940 <__FUNCTION__.1691>:
1c007940:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01edb8 <_sidata+0x15d00>
1c007944:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01e9a8 <_sidata+0x158f0>
1c007948:	5f30616f 	bne	$r11,$r15,-53152(0x33060) # 1bffa9a8 <_start-0x5658>
1c00794c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeabc <_start-0x1544>
1c007950:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e7b0 <_sidata+0x56f8>
1c007954:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007958 <__FUNCTION__.1695>:
1c007958:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01edd0 <_sidata+0x15d18>
1c00795c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01e9c0 <_sidata+0x15908>
1c007960:	5f31616f 	bne	$r11,$r15,-52896(0x33160) # 1bffaac0 <_start-0x5540>
1c007964:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffead4 <_start-0x152c>
1c007968:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e7c8 <_sidata+0x5710>
1c00796c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007970 <__FUNCTION__.1699>:
1c007970:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ede8 <_sidata+0x15d30>
1c007974:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01e9d8 <_sidata+0x15920>
1c007978:	5f32616f 	bne	$r11,$r15,-52640(0x33260) # 1bffabd8 <_start-0x5428>
1c00797c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeaec <_start-0x1514>
1c007980:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e7e0 <_sidata+0x5728>
1c007984:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007988 <__FUNCTION__.1703>:
1c007988:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee00 <_sidata+0x15d48>
1c00798c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01e9f0 <_sidata+0x15938>
1c007990:	5f33616f 	bne	$r11,$r15,-52384(0x33360) # 1bffacf0 <_start-0x5310>
1c007994:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb04 <_start-0x14fc>
1c007998:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e7f8 <_sidata+0x5740>
1c00799c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0079a0 <__FUNCTION__.1707>:
1c0079a0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee18 <_sidata+0x15d60>
1c0079a4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea08 <_sidata+0x15950>
1c0079a8:	5f34616f 	bne	$r11,$r15,-52128(0x33460) # 1bffae08 <_start-0x51f8>
1c0079ac:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb1c <_start-0x14e4>
1c0079b0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e810 <_sidata+0x5758>
1c0079b4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0079b8 <__FUNCTION__.1711>:
1c0079b8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee30 <_sidata+0x15d78>
1c0079bc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea20 <_sidata+0x15968>
1c0079c0:	5f35616f 	bne	$r11,$r15,-51872(0x33560) # 1bffaf20 <_start-0x50e0>
1c0079c4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb34 <_start-0x14cc>
1c0079c8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e828 <_sidata+0x5770>
1c0079cc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0079d0 <__FUNCTION__.1715>:
1c0079d0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee48 <_sidata+0x15d90>
1c0079d4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea38 <_sidata+0x15980>
1c0079d8:	5f36616f 	bne	$r11,$r15,-51616(0x33660) # 1bffb038 <_start-0x4fc8>
1c0079dc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb4c <_start-0x14b4>
1c0079e0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e840 <_sidata+0x5788>
1c0079e4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c0079e8 <__FUNCTION__.1719>:
1c0079e8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee60 <_sidata+0x15da8>
1c0079ec:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea50 <_sidata+0x15998>
1c0079f0:	5f37616f 	bne	$r11,$r15,-51360(0x33760) # 1bffb150 <_start-0x4eb0>
1c0079f4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb64 <_start-0x149c>
1c0079f8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e858 <_sidata+0x57a0>
1c0079fc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a00 <__FUNCTION__.1723>:
1c007a00:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee78 <_sidata+0x15dc0>
1c007a04:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea68 <_sidata+0x159b0>
1c007a08:	5f30626f 	bne	$r19,$r15,-53152(0x33060) # 1bffaa68 <_start-0x5598>
1c007a0c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb7c <_start-0x1484>
1c007a10:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e870 <_sidata+0x57b8>
1c007a14:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a18 <__FUNCTION__.1727>:
1c007a18:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ee90 <_sidata+0x15dd8>
1c007a1c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea80 <_sidata+0x159c8>
1c007a20:	5f31626f 	bne	$r19,$r15,-52896(0x33160) # 1bffab80 <_start-0x5480>
1c007a24:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeb94 <_start-0x146c>
1c007a28:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e888 <_sidata+0x57d0>
1c007a2c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a30 <__FUNCTION__.1731>:
1c007a30:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01eea8 <_sidata+0x15df0>
1c007a34:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ea98 <_sidata+0x159e0>
1c007a38:	5f32626f 	bne	$r19,$r15,-52640(0x33260) # 1bffac98 <_start-0x5368>
1c007a3c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffebac <_start-0x1454>
1c007a40:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e8a0 <_sidata+0x57e8>
1c007a44:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a48 <__FUNCTION__.1735>:
1c007a48:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01eec0 <_sidata+0x15e08>
1c007a4c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eab0 <_sidata+0x159f8>
1c007a50:	5f33626f 	bne	$r19,$r15,-52384(0x33360) # 1bffadb0 <_start-0x5250>
1c007a54:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffebc4 <_start-0x143c>
1c007a58:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e8b8 <_sidata+0x5800>
1c007a5c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a60 <__FUNCTION__.1739>:
1c007a60:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01eed8 <_sidata+0x15e20>
1c007a64:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eac8 <_sidata+0x15a10>
1c007a68:	5f34626f 	bne	$r19,$r15,-52128(0x33460) # 1bffaec8 <_start-0x5138>
1c007a6c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffebdc <_start-0x1424>
1c007a70:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e8d0 <_sidata+0x5818>
1c007a74:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a78 <__FUNCTION__.1743>:
1c007a78:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01eef0 <_sidata+0x15e38>
1c007a7c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eae0 <_sidata+0x15a28>
1c007a80:	5f35626f 	bne	$r19,$r15,-51872(0x33560) # 1bffafe0 <_start-0x5020>
1c007a84:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffebf4 <_start-0x140c>
1c007a88:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e8e8 <_sidata+0x5830>
1c007a8c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007a90 <__FUNCTION__.1747>:
1c007a90:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef08 <_sidata+0x15e50>
1c007a94:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eaf8 <_sidata+0x15a40>
1c007a98:	5f36626f 	bne	$r19,$r15,-51616(0x33660) # 1bffb0f8 <_start-0x4f08>
1c007a9c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec0c <_start-0x13f4>
1c007aa0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e900 <_sidata+0x5848>
1c007aa4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007aa8 <__FUNCTION__.1751>:
1c007aa8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef20 <_sidata+0x15e68>
1c007aac:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb10 <_sidata+0x15a58>
1c007ab0:	5f37626f 	bne	$r19,$r15,-51360(0x33760) # 1bffb210 <_start-0x4df0>
1c007ab4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec24 <_start-0x13dc>
1c007ab8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e918 <_sidata+0x5860>
1c007abc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ac0 <__FUNCTION__.1755>:
1c007ac0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef38 <_sidata+0x15e80>
1c007ac4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb28 <_sidata+0x15a70>
1c007ac8:	5f30636f 	bne	$r27,$r15,-53152(0x33060) # 1bffab28 <_start-0x54d8>
1c007acc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec3c <_start-0x13c4>
1c007ad0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e930 <_sidata+0x5878>
1c007ad4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007ad8 <__FUNCTION__.1759>:
1c007ad8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef50 <_sidata+0x15e98>
1c007adc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb40 <_sidata+0x15a88>
1c007ae0:	5f31636f 	bne	$r27,$r15,-52896(0x33160) # 1bffac40 <_start-0x53c0>
1c007ae4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec54 <_start-0x13ac>
1c007ae8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e948 <_sidata+0x5890>
1c007aec:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007af0 <__FUNCTION__.1763>:
1c007af0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef68 <_sidata+0x15eb0>
1c007af4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb58 <_sidata+0x15aa0>
1c007af8:	5f32636f 	bne	$r27,$r15,-52640(0x33260) # 1bffad58 <_start-0x52a8>
1c007afc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec6c <_start-0x1394>
1c007b00:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e960 <_sidata+0x58a8>
1c007b04:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b08 <__FUNCTION__.1767>:
1c007b08:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef80 <_sidata+0x15ec8>
1c007b0c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb70 <_sidata+0x15ab8>
1c007b10:	5f33636f 	bne	$r27,$r15,-52384(0x33360) # 1bffae70 <_start-0x5190>
1c007b14:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec84 <_start-0x137c>
1c007b18:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e978 <_sidata+0x58c0>
1c007b1c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b20 <__FUNCTION__.1771>:
1c007b20:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01ef98 <_sidata+0x15ee0>
1c007b24:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eb88 <_sidata+0x15ad0>
1c007b28:	5f34636f 	bne	$r27,$r15,-52128(0x33460) # 1bffaf88 <_start-0x5078>
1c007b2c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffec9c <_start-0x1364>
1c007b30:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e990 <_sidata+0x58d8>
1c007b34:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b38 <__FUNCTION__.1775>:
1c007b38:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01efb0 <_sidata+0x15ef8>
1c007b3c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01eba0 <_sidata+0x15ae8>
1c007b40:	5f35636f 	bne	$r27,$r15,-51872(0x33560) # 1bffb0a0 <_start-0x4f60>
1c007b44:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffecb4 <_start-0x134c>
1c007b48:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e9a8 <_sidata+0x58f0>
1c007b4c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b50 <__FUNCTION__.1779>:
1c007b50:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01efc8 <_sidata+0x15f10>
1c007b54:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ebb8 <_sidata+0x15b00>
1c007b58:	5f36636f 	bne	$r27,$r15,-51616(0x33660) # 1bffb1b8 <_start-0x4e48>
1c007b5c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeccc <_start-0x1334>
1c007b60:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e9c0 <_sidata+0x5908>
1c007b64:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b68 <__FUNCTION__.1783>:
1c007b68:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01efe0 <_sidata+0x15f28>
1c007b6c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ebd0 <_sidata+0x15b18>
1c007b70:	5f37636f 	bne	$r27,$r15,-51360(0x33760) # 1bffb2d0 <_start-0x4d30>
1c007b74:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffece4 <_start-0x131c>
1c007b78:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e9d8 <_sidata+0x5920>
1c007b7c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b80 <__FUNCTION__.1787>:
1c007b80:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01eff8 <_sidata+0x15f40>
1c007b84:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ebe8 <_sidata+0x15b30>
1c007b88:	5f30646f 	bne	$r3,$r15,-53148(0x33064) # 1bffabec <_start-0x5414>
1c007b8c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffecfc <_start-0x1304>
1c007b90:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00e9f0 <_sidata+0x5938>
1c007b94:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007b98 <__FUNCTION__.1791>:
1c007b98:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f010 <_sidata+0x15f58>
1c007b9c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec00 <_sidata+0x15b48>
1c007ba0:	5f31646f 	bne	$r3,$r15,-52892(0x33164) # 1bffad04 <_start-0x52fc>
1c007ba4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed14 <_start-0x12ec>
1c007ba8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea08 <_sidata+0x5950>
1c007bac:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007bb0 <__FUNCTION__.1795>:
1c007bb0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f028 <_sidata+0x15f70>
1c007bb4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec18 <_sidata+0x15b60>
1c007bb8:	5f32646f 	bne	$r3,$r15,-52636(0x33264) # 1bffae1c <_start-0x51e4>
1c007bbc:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed2c <_start-0x12d4>
1c007bc0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea20 <_sidata+0x5968>
1c007bc4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007bc8 <__FUNCTION__.1799>:
1c007bc8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f040 <_sidata+0x15f88>
1c007bcc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec30 <_sidata+0x15b78>
1c007bd0:	5f33646f 	bne	$r3,$r15,-52380(0x33364) # 1bffaf34 <_start-0x50cc>
1c007bd4:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed44 <_start-0x12bc>
1c007bd8:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea38 <_sidata+0x5980>
1c007bdc:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007be0 <__FUNCTION__.1803>:
1c007be0:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f058 <_sidata+0x15fa0>
1c007be4:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec48 <_sidata+0x15b90>
1c007be8:	5f34646f 	bne	$r3,$r15,-52124(0x33464) # 1bffb04c <_start-0x4fb4>
1c007bec:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed5c <_start-0x12a4>
1c007bf0:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea50 <_sidata+0x5998>
1c007bf4:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007bf8 <__FUNCTION__.1807>:
1c007bf8:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f070 <_sidata+0x15fb8>
1c007bfc:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec60 <_sidata+0x15ba8>
1c007c00:	5f35646f 	bne	$r3,$r15,-51868(0x33564) # 1bffb164 <_start-0x4e9c>
1c007c04:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed74 <_start-0x128c>
1c007c08:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea68 <_sidata+0x59b0>
1c007c0c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007c10 <__FUNCTION__.1811>:
1c007c10:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f088 <_sidata+0x15fd0>
1c007c14:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec78 <_sidata+0x15bc0>
1c007c18:	5f36646f 	bne	$r3,$r15,-51612(0x33664) # 1bffb27c <_start-0x4d84>
1c007c1c:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffed8c <_start-0x1274>
1c007c20:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea80 <_sidata+0x59c8>
1c007c24:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007c28 <__FUNCTION__.1815>:
1c007c28:	69747865 	bltu	$r3,$r5,95352(0x17478) # 1c01f0a0 <_sidata+0x15fe8>
1c007c2c:	6970675f 	bltu	$r26,$r31,94308(0x17064) # 1c01ec90 <_sidata+0x15bd8>
1c007c30:	5f37646f 	bne	$r3,$r15,-51356(0x33764) # 1bffb394 <_start-0x4c6c>
1c007c34:	5f717269 	bne	$r19,$r9,-36496(0x37170) # 1bffeda4 <_start-0x125c>
1c007c38:	646e6168 	bge	$r11,$r8,28256(0x6e60) # 1c00ea98 <_sidata+0x59e0>
1c007c3c:	0072656c 	bstrins.w	$r12,$r11,0x12,0x19

1c007c40 <asc2_1608>:
	...
1c007c50:	f8000000 	0xf8000000
1c007c54:	00000000 	0x00000000
1c007c58:	33000000 	0x33000000
1c007c5c:	00000000 	0x00000000
1c007c60:	020c1000 	slti	$r0,$r0,772(0x304)
1c007c64:	00020c10 	0x00020c10
	...
1c007c70:	78c04000 	0x78c04000
1c007c74:	0078c040 	bstrpick.w	$r0,$r2,0x18,0x10
1c007c78:	043f0400 	csrrd	$r0,0xfc1
1c007c7c:	00043f04 	alsl.w	$r4,$r24,$r15,0x1
1c007c80:	88887000 	0x88887000
1c007c84:	003008fc 	0x003008fc
1c007c88:	20201800 	ll.w	$r0,$r0,8216(0x2018)
1c007c8c:	001e21ff 	mulh.d	$r31,$r15,$r8
1c007c90:	80f008f0 	0x80f008f0
1c007c94:	00001860 	cto.w	$r0,$r3
1c007c98:	030c3100 	lu52i.d	$r0,$r8,780(0x30c)
1c007c9c:	001e211e 	mulh.d	$r30,$r8,$r8
1c007ca0:	8808f000 	0x8808f000
1c007ca4:	00000070 	0x00000070
1c007ca8:	2c23211e 	vld	$vr30,$r8,-1848(0x8c8)
1c007cac:	10212719 	addu16i.d	$r25,$r24,2121(0x849)
1c007cb0:	000e1200 	bytepick.d	$r0,$r16,$r4,0x4
	...
1c007cc0:	e0000000 	0xe0000000
1c007cc4:	00020418 	0x00020418
1c007cc8:	07000000 	0x07000000
1c007ccc:	00402018 	0x00402018
1c007cd0:	18040200 	pcaddi	$r0,8208(0x2010)
1c007cd4:	000000e0 	0x000000e0
1c007cd8:	18204000 	pcaddi	$r0,66048(0x10200)
1c007cdc:	00000007 	0x00000007
1c007ce0:	f0804040 	0xf0804040
1c007ce4:	00404080 	0x00404080
1c007ce8:	0f010202 	0x0f010202
1c007cec:	00020201 	0x00020201
1c007cf0:	00000000 	0x00000000
1c007cf4:	000000e0 	0x000000e0
1c007cf8:	01010100 	fadd.d	$f0,$f8,$f0
1c007cfc:	0101010f 	fadd.d	$f15,$f8,$f0
	...
1c007d08:	00709000 	bstrpick.w	$r0,$r0,0x10,0x4
	...
1c007d18:	01010100 	fadd.d	$f0,$f8,$f0
1c007d1c:	00010101 	0x00010101
	...
1c007d28:	00303000 	0x00303000
	...
1c007d34:	000438c0 	alsl.w	$r0,$r6,$r14,0x1
1c007d38:	07186000 	0x07186000
1c007d3c:	00000000 	0x00000000
1c007d40:	0810e000 	fmadd.s	$f0,$f0,$f24,$f1
1c007d44:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c007d48:	20100f00 	ll.w	$r0,$r24,4108(0x100c)
1c007d4c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c007d50:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c007d54:	000000f8 	0x000000f8
1c007d58:	20200000 	ll.w	$r0,$r0,8192(0x2000)
1c007d5c:	0020203f 	div.w	$r31,$r1,$r8
1c007d60:	08087000 	0x08087000
1c007d64:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c007d68:	24283000 	ldptr.w	$r0,$r0,10288(0x2830)
1c007d6c:	00302122 	0x00302122
1c007d70:	08083000 	0x08083000
1c007d74:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c007d78:	21201800 	sc.w	$r0,$r0,8216(0x2018)
1c007d7c:	001c2221 	mul.w	$r1,$r17,$r8
1c007d80:	40800000 	beqz	$r0,32768(0x8000) # 1c00fd80 <_sidata+0x6cc8>
1c007d84:	0000f830 	0x0000f830
1c007d88:	24050600 	ldptr.w	$r0,$r16,1284(0x504)
1c007d8c:	24243f24 	ldptr.w	$r4,$r25,9276(0x243c)
1c007d90:	8888f800 	0x8888f800
1c007d94:	00080888 	bytepick.w	$r8,$r4,$r2,0x0
1c007d98:	20201900 	ll.w	$r0,$r8,8216(0x2018)
1c007d9c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c007da0:	8810e000 	0x8810e000
1c007da4:	00009088 	0x00009088
1c007da8:	20110f00 	ll.w	$r0,$r24,4364(0x110c)
1c007dac:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c007db0:	08081800 	0x08081800
1c007db4:	00186888 	sra.w	$r8,$r4,$r26
1c007db8:	3e000000 	0x3e000000
1c007dbc:	00000001 	0x00000001
1c007dc0:	08887000 	0x08887000
1c007dc4:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c007dc8:	21221c00 	sc.w	$r0,$r0,8732(0x221c)
1c007dcc:	001c2221 	mul.w	$r1,$r17,$r8
1c007dd0:	0808f000 	0x0808f000
1c007dd4:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c007dd8:	22120100 	ll.d	$r0,$r8,4608(0x1200)
1c007ddc:	000f1122 	bytepick.d	$r2,$r9,$r4,0x6
1c007de0:	c0000000 	0xc0000000
1c007de4:	000000c0 	0x000000c0
1c007de8:	30000000 	0x30000000
1c007dec:	00000030 	0x00000030
1c007df0:	80000000 	0x80000000
1c007df4:	00000000 	0x00000000
1c007df8:	e0000000 	0xe0000000
1c007dfc:	00000000 	0x00000000
1c007e00:	40800000 	beqz	$r0,32768(0x8000) # 1c00fe00 <_sidata+0x6d48>
1c007e04:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c007e08:	04020100 	csrxchg	$r0,$r8,0x80
1c007e0c:	00201008 	div.w	$r8,$r0,$r4
1c007e10:	40404000 	beqz	$r0,16448(0x4040) # 1c00be50 <_sidata+0x2d98>
1c007e14:	00404040 	0x00404040
1c007e18:	02020200 	slti	$r0,$r16,128(0x80)
1c007e1c:	00020202 	0x00020202
1c007e20:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c007e24:	00008040 	0x00008040
1c007e28:	08102000 	fmadd.s	$f0,$f0,$f8,$f0
1c007e2c:	00010204 	0x00010204
1c007e30:	08487000 	0x08487000
1c007e34:	00708808 	bstrpick.w	$r8,$r0,0x10,0x2
1c007e38:	30000000 	0x30000000
1c007e3c:	00000037 	0x00000037
1c007e40:	28c830c0 	ld.d	$r0,$r6,524(0x20c)
1c007e44:	00e010e8 	bstrpick.d	$r8,$r7,0x20,0x4
1c007e48:	28271807 	ld.b	$r7,$r0,-1594(0x9c6)
1c007e4c:	0017282f 	sll.w	$r15,$r1,$r10
1c007e50:	38c00000 	0x38c00000
1c007e54:	000000e0 	0x000000e0
1c007e58:	02233c20 	slti	$r0,$r1,-1841(0x8cf)
1c007e5c:	20382702 	ll.w	$r2,$r24,14372(0x3824)
1c007e60:	8888f808 	0x8888f808
1c007e64:	00007088 	0x00007088
1c007e68:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c007e6c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c007e70:	080830c0 	0x080830c0
1c007e74:	00380808 	0x00380808
1c007e78:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c007e7c:	00081020 	bytepick.w	$r0,$r1,$r4,0x0
1c007e80:	0808f808 	0x0808f808
1c007e84:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c007e88:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c007e8c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c007e90:	8888f808 	0x8888f808
1c007e94:	001008e8 	add.w	$r8,$r7,$r2
1c007e98:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c007e9c:	00182023 	sra.w	$r3,$r1,$r8
1c007ea0:	8888f808 	0x8888f808
1c007ea4:	001008e8 	add.w	$r8,$r7,$r2
1c007ea8:	00203f20 	div.w	$r0,$r25,$r15
1c007eac:	00000003 	0x00000003
1c007eb0:	080830c0 	0x080830c0
1c007eb4:	00003808 	revb.2w	$r8,$r0
1c007eb8:	20201807 	ll.w	$r7,$r0,8216(0x2018)
1c007ebc:	00021e22 	0x00021e22
1c007ec0:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c007ec4:	08f80800 	0x08f80800
1c007ec8:	01213f20 	0x01213f20
1c007ecc:	203f2101 	ll.w	$r1,$r8,16160(0x3f20)
1c007ed0:	f8080800 	0xf8080800
1c007ed4:	00000808 	0x00000808
1c007ed8:	3f202000 	0x3f202000
1c007edc:	00002020 	clo.d	$r0,$r1
1c007ee0:	08080000 	0x08080000
1c007ee4:	000808f8 	bytepick.w	$r24,$r7,$r2,0x0
1c007ee8:	808080c0 	0x808080c0
1c007eec:	0000007f 	0x0000007f
1c007ef0:	c088f808 	0xc088f808
1c007ef4:	00081828 	bytepick.w	$r8,$r1,$r6,0x0
1c007ef8:	01203f20 	0x01203f20
1c007efc:	00203826 	div.w	$r6,$r1,$r14
1c007f00:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c007f04:	00000000 	0x00000000
1c007f08:	20203f20 	ll.w	$r0,$r25,8252(0x203c)
1c007f0c:	00302020 	0x00302020
1c007f10:	00f8f808 	bstrpick.d	$r8,$r0,0x38,0x3e
1c007f14:	0008f8f8 	bytepick.w	$r24,$r7,$r30,0x1
1c007f18:	3e013f20 	0x3e013f20
1c007f1c:	00203f01 	div.w	$r1,$r24,$r15
1c007f20:	c030f808 	0xc030f808
1c007f24:	08f80800 	0x08f80800
1c007f28:	00203f20 	div.w	$r0,$r25,$r15
1c007f2c:	003f1807 	0x003f1807
1c007f30:	080810e0 	0x080810e0
1c007f34:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c007f38:	2020100f 	ll.w	$r15,$r0,8208(0x2010)
1c007f3c:	000f1020 	bytepick.d	$r0,$r1,$r4,0x6
1c007f40:	0808f808 	0x0808f808
1c007f44:	00f00808 	bstrpick.d	$r8,$r0,0x30,0x2
1c007f48:	01213f20 	0x01213f20
1c007f4c:	00000101 	0x00000101
1c007f50:	080810e0 	0x080810e0
1c007f54:	00e01008 	bstrpick.d	$r8,$r0,0x20,0x4
1c007f58:	2828100f 	ld.b	$r15,$r0,-1532(0xa04)
1c007f5c:	004f5030 	0x004f5030
1c007f60:	8888f808 	0x8888f808
1c007f64:	00708888 	bstrpick.w	$r8,$r4,0x10,0x2
1c007f68:	00203f20 	div.w	$r0,$r25,$r15
1c007f6c:	20300c03 	ll.w	$r3,$r0,12300(0x300c)
1c007f70:	08887000 	0x08887000
1c007f74:	00380808 	0x00380808
1c007f78:	21203800 	sc.w	$r0,$r0,8248(0x2038)
1c007f7c:	001c2221 	mul.w	$r1,$r17,$r8
1c007f80:	f8080818 	0xf8080818
1c007f84:	00180808 	sra.w	$r8,$r0,$r2
1c007f88:	3f200000 	0x3f200000
1c007f8c:	00000020 	0x00000020
1c007f90:	0008f808 	bytepick.w	$r8,$r0,$r30,0x1
1c007f94:	08f80800 	0x08f80800
1c007f98:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c007f9c:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c007fa0:	00887808 	bstrins.d	$r8,$r0,0x8,0x1e
1c007fa4:	0838c800 	0x0838c800
1c007fa8:	38070000 	0x38070000
1c007fac:	0000010e 	0x0000010e
1c007fb0:	f800f808 	0xf800f808
1c007fb4:	0008f800 	bytepick.w	$r0,$r0,$r30,0x1
1c007fb8:	013e0300 	0x013e0300
1c007fbc:	0000033e 	0x0000033e
1c007fc0:	80681808 	0x80681808
1c007fc4:	08186880 	fmadd.s	$f0,$f4,$f26,$f16
1c007fc8:	032c3020 	lu52i.d	$r0,$r1,-1268(0xb0c)
1c007fcc:	20302c03 	ll.w	$r3,$r0,12332(0x302c)
1c007fd0:	00c83808 	bstrpick.d	$r8,$r0,0x8,0xe
1c007fd4:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c007fd8:	3f200000 	0x3f200000
1c007fdc:	00000020 	0x00000020
1c007fe0:	08080810 	0x08080810
1c007fe4:	000838c8 	bytepick.w	$r8,$r6,$r14,0x0
1c007fe8:	21263820 	sc.w	$r0,$r1,9784(0x2638)
1c007fec:	00182020 	sra.w	$r0,$r1,$r8
1c007ff0:	fe000000 	0xfe000000
1c007ff4:	00020202 	0x00020202
1c007ff8:	7f000000 	0x7f000000
1c007ffc:	00404040 	0x00404040
1c008000:	c0380400 	0xc0380400
1c008004:	00000000 	0x00000000
1c008008:	01000000 	0x01000000
1c00800c:	00c03806 	bstrpick.d	$r6,$r0,0x0,0xe
1c008010:	02020200 	slti	$r0,$r16,128(0x80)
1c008014:	000000fe 	0x000000fe
1c008018:	40404000 	beqz	$r0,16448(0x4040) # 1c00c058 <_sidata+0x2fa0>
1c00801c:	0000007f 	0x0000007f
1c008020:	02040000 	slti	$r0,$r0,256(0x100)
1c008024:	00000402 	0x00000402
	...
1c008038:	80808080 	0x80808080
1c00803c:	80808080 	0x80808080
1c008040:	04020200 	csrxchg	$r0,$r16,0x80
	...
1c008050:	80800000 	0x80800000
1c008054:	00000080 	0x00000080
1c008058:	24241900 	ldptr.w	$r0,$r8,9240(0x2418)
1c00805c:	00203f12 	div.w	$r18,$r24,$r15
1c008060:	8000f010 	0x8000f010
1c008064:	00000080 	0x00000080
1c008068:	20113f00 	ll.w	$r0,$r24,4412(0x113c)
1c00806c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c008070:	80000000 	0x80000000
1c008074:	00008080 	0x00008080
1c008078:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00807c:	00112020 	sub.w	$r0,$r1,$r8
1c008080:	80800000 	0x80800000
1c008084:	00f09080 	bstrpick.d	$r0,$r4,0x30,0x24
1c008088:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00808c:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c008090:	80800000 	0x80800000
1c008094:	00008080 	0x00008080
1c008098:	24241f00 	ldptr.w	$r0,$r24,9244(0x241c)
1c00809c:	00172424 	sll.w	$r4,$r1,$r9
1c0080a0:	e0808000 	0xe0808000
1c0080a4:	00209090 	mod.w	$r16,$r4,$r4
1c0080a8:	3f202000 	0x3f202000
1c0080ac:	00002020 	clo.d	$r0,$r1
1c0080b0:	80800000 	0x80800000
1c0080b4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0080b8:	94946b00 	0x94946b00
1c0080bc:	00609394 	bstrpick.w	$r20,$r28,0x0,0x4
1c0080c0:	8000f010 	0x8000f010
1c0080c4:	00008080 	0x00008080
1c0080c8:	00213f20 	div.wu	$r0,$r25,$r15
1c0080cc:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c0080d0:	98988000 	0x98988000
1c0080d4:	00000000 	0x00000000
1c0080d8:	3f202000 	0x3f202000
1c0080dc:	00002020 	clo.d	$r0,$r1
1c0080e0:	80000000 	0x80000000
1c0080e4:	00009898 	0x00009898
1c0080e8:	8080c000 	0x8080c000
1c0080ec:	00007f80 	0x00007f80
1c0080f0:	0000f010 	0x0000f010
1c0080f4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0080f8:	06243f20 	cacop	0x0,$r25,-1777(0x90f)
1c0080fc:	00203029 	div.w	$r9,$r1,$r12
1c008100:	f8101000 	0xf8101000
1c008104:	00000000 	0x00000000
1c008108:	3f202000 	0x3f202000
1c00810c:	00002020 	clo.d	$r0,$r1
1c008110:	80808080 	0x80808080
1c008114:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008118:	00203f20 	div.w	$r0,$r25,$r15
1c00811c:	3f00203f 	0x3f00203f
1c008120:	80008080 	0x80008080
1c008124:	00008080 	0x00008080
1c008128:	00213f20 	div.wu	$r0,$r25,$r15
1c00812c:	203f2000 	ll.w	$r0,$r0,16160(0x3f20)
1c008130:	80800000 	0x80800000
1c008134:	00008080 	0x00008080
1c008138:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00813c:	001f2020 	mulw.d.w	$r0,$r1,$r8
1c008140:	80008080 	0x80008080
1c008144:	00000080 	0x00000080
1c008148:	2091ff80 	ll.w	$r0,$r28,-28164(0x91fc)
1c00814c:	000e1120 	bytepick.d	$r0,$r9,$r4,0x4
1c008150:	80000000 	0x80000000
1c008154:	00800080 	bstrins.d	$r0,$r4,0x0,0x0
1c008158:	20110e00 	ll.w	$r0,$r16,4364(0x110c)
1c00815c:	80ff9120 	0x80ff9120
1c008160:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008164:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008168:	213f2020 	sc.w	$r0,$r1,16160(0x3f20)
1c00816c:	00010020 	asrtle.d	$r1,$r0
1c008170:	80800000 	0x80800000
1c008174:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c008178:	24243300 	ldptr.w	$r0,$r24,9264(0x2430)
1c00817c:	00192424 	srl.d	$r4,$r1,$r9
1c008180:	e0808000 	0xe0808000
1c008184:	00008080 	0x00008080
1c008188:	1f000000 	pcaddu18i	$r0,-524288(0x80000)
1c00818c:	00102020 	add.w	$r0,$r1,$r8
1c008190:	00008080 	0x00008080
1c008194:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c008198:	20201f00 	ll.w	$r0,$r24,8220(0x201c)
1c00819c:	203f1020 	ll.w	$r0,$r1,16144(0x3f10)
1c0081a0:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0081a4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0081a8:	300c0300 	0x300c0300
1c0081ac:	0000030c 	0x0000030c
1c0081b0:	80008080 	0x80008080
1c0081b4:	80800080 	0x80800080
1c0081b8:	0c300e01 	0x0c300e01
1c0081bc:	01063807 	0x01063807
1c0081c0:	80808000 	0x80808000
1c0081c4:	00808000 	bstrins.d	$r0,$r0,0x0,0x20
1c0081c8:	0e312000 	0x0e312000
1c0081cc:	0020312e 	div.w	$r14,$r9,$r12
1c0081d0:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0081d4:	80808000 	0x80808000
1c0081d8:	78868100 	0x78868100
1c0081dc:	00010618 	0x00010618
1c0081e0:	80808000 	0x80808000
1c0081e4:	00808080 	bstrins.d	$r0,$r4,0x0,0x20
1c0081e8:	2c302100 	vld	$vr0,$r8,-1016(0xc08)
1c0081ec:	00302122 	0x00302122
1c0081f0:	00000000 	0x00000000
1c0081f4:	0202fc00 	slti	$r0,$r0,191(0xbf)
1c0081f8:	00000000 	0x00000000
1c0081fc:	40403e01 	beqz	$r16,278588(0x4403c) # 1c04c238 <_sidata+0x43180>
1c008200:	00000000 	0x00000000
1c008204:	000000ff 	0x000000ff
1c008208:	00000000 	0x00000000
1c00820c:	000000ff 	0x000000ff
1c008210:	00fc0202 	bstrpick.d	$r2,$r16,0x3c,0x0
1c008214:	00000000 	0x00000000
1c008218:	013e4040 	0x013e4040
1c00821c:	00000000 	0x00000000
1c008220:	02010200 	slti	$r0,$r16,64(0x40)
1c008224:	00020402 	0x00020402
	...

1c008230 <tfont16>:
1c008230:	00b2b8e4 	bstrins.d	$r4,$r7,0x32,0x2e
1c008234:	24243c00 	ldptr.w	$r0,$r0,9276(0x243c)
1c008238:	24ff2424 	ldptr.w	$r4,$r1,-220(0xff24)
1c00823c:	3c242424 	0x3c242424
1c008240:	00000000 	0x00000000
1c008244:	0909091f 	0x0909091f
1c008248:	09ff0909 	0x09ff0909
1c00824c:	09090909 	0x09090909
1c008250:	e500001f 	0xe500001f
1c008254:	0000a38f 	0x0000a38f
1c008258:	040404fc 	csrxchg	$r28,$r7,0x101
1c00825c:	04040404 	csrrd	$r4,0x101
1c008260:	00fc0404 	bstrpick.d	$r4,$r0,0x3c,0x1
1c008264:	00000000 	0x00000000
1c008268:	2020207f 	ll.w	$r31,$r3,8224(0x2020)
1c00826c:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008270:	007f2020 	bstrins.w	$r0,$r1,0x1f,0x8
1c008274:	95e60000 	0x95e60000
1c008278:	345290b0 	0x345290b0
1c00827c:	3410ff10 	0x3410ff10
1c008280:	8f708052 	0x8f708052
1c008284:	08f80808 	0x08f80808
1c008288:	569a8200 	bl	-134047104(0x8029a80) # 14031d08 <_start-0x7fce2f8>
1c00828c:	8e522263 	0x8e522263
1c008290:	33408000 	xvstelm.h	$xr0,$r0,64(0x40),0x0
1c008294:	8040330c 	0x8040330c
1c008298:	ae8de600 	0xae8de600
1c00829c:	10ff1010 	addu16i.d	$r16,$r0,16324(0x3fc4)
1c0082a0:	92fe0090 	0x92fe0090
1c0082a4:	92f29292 	0x92f29292
1c0082a8:	00809e92 	bstrins.d	$r18,$r20,0x0,0x27
1c0082ac:	017f8242 	0x017f8242
1c0082b0:	001f6080 	mulw.d.w	$r0,$r4,$r24
1c0082b4:	444744fc 	bnez	$r7,-1030332(0x704744) # 1bf0c9f8 <_start-0xf3608>
1c0082b8:	0000fc44 	0x0000fc44
1c0082bc:	409a80e9 	beqz	$r7,2398848(0x249a80) # 1c251d3c <_sidata+0x248c84>
1c0082c0:	0000cc42 	0x0000cc42
1c0082c4:	2a2a22e2 	ld.bu	$r2,$r23,-1400(0xa88)
1c0082c8:	22262af2 	ll.d	$r18,$r23,9768(0x2628)
1c0082cc:	800000e0 	0x800000e0
1c0082d0:	80403f40 	0x80403f40
1c0082d4:	898989ff 	0x898989ff
1c0082d8:	c9a989bf 	0xc9a989bf
1c0082dc:	e40080bf 	0xe40080bf
1c0082e0:	8000a1bf 	0x8000a1bf
1c0082e4:	0007f860 	alsl.wu	$r0,$r3,$r30,0x4
1c0082e8:	25242404 	stptr.w	$r4,$r0,9252(0x2424)
1c0082ec:	24242426 	ldptr.w	$r6,$r1,9252(0x2424)
1c0082f0:	00010004 	0x00010004
1c0082f4:	0000ff00 	0x0000ff00
1c0082f8:	4949f900 	bcnez	$fcc0,84472(0x149f8) # 1c01ccf0 <_sidata+0x13c38>
1c0082fc:	f9494949 	0xf9494949
1c008300:	a4e70000 	0xa4e70000
1c008304:	424040ba 	beqz	$r5,-1425344(0x6a4040) # 1beac344 <_start-0x153cbc>
1c008308:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ac548 <_sidata+0xa3490>
1c00830c:	424242c2 	beqz	$r22,672320(0xa4240) # 1c0ac54c <_sidata+0xa3494>
1c008310:	40404242 	beqz	$r18,540736(0x84040) # 1c08c350 <_sidata+0x83298>
1c008314:	08102000 	fmadd.s	$f0,$f0,$f8,$f0
1c008318:	80400006 	0x80400006
1c00831c:	0000007f 	0x0000007f
1c008320:	30080402 	0x30080402
1c008324:	be98e600 	0xbe98e600
1c008328:	fe000000 	0xfe000000
1c00832c:	92929292 	0x92929292
1c008330:	fe929292 	0xfe929292
1c008334:	00000000 	0x00000000
1c008338:	58444240 	beq	$r18,$r0,17472(0x4440) # 1c00c778 <_sidata+0x36c0>
1c00833c:	40407f40 	beqz	$r26,16508(0x407c) # 1c00c3b8 <_sidata+0x3300>
1c008340:	50407f40 	b	-50315140(0xd00407c) # 1900c3bc <_start-0x2ff3c44>
1c008344:	00404648 	0x00404648
1c008348:	109eaee5 	addu16i.d	$r5,$r23,10155(0x27ab)
1c00834c:	1484040c 	lu12i.w	$r12,270368(0x42020)
1c008350:	f4060564 	0xf4060564
1c008354:	04040404 	csrrd	$r4,0x101
1c008358:	04000c14 	csrrd	$r20,0x3
1c00835c:	47448484 	bnez	$r4,1262724(0x134484) # 1c13c7e0 <_sidata+0x133728>
1c008360:	070c1424 	0x070c1424
1c008364:	4424140c 	bnez	$r0,3154964(0x302414) # 1c30a778 <_sidata+0x3016c0>
1c008368:	e9000484 	0xe9000484
1c00836c:	fa028caa 	0xfa028caa
1c008370:	80fe8282 	0x80fe8282
1c008374:	4c502040 	jirl	$r0,$r2,20512(0x5020)
1c008378:	20504c43 	ll.w	$r3,$r2,20556(0x504c)
1c00837c:	18080040 	pcaddi	$r0,16386(0x4002)
1c008380:	3f448448 	0x3f448448
1c008384:	41584440 	beqz	$r2,88132(0x15844) # 1c01dbc8 <_sidata+0x14b10>
1c008388:	4758604e 	bnez	$r2,3889248(0x3b5860) # 1c3bdbe8 <_sidata+0x3b4b30>
1c00838c:	99e70040 	0x99e70040
1c008390:	e20202be 	0xe20202be
1c008394:	2a322222 	ld.bu	$r2,$r17,-888(0xc88)
1c008398:	22222226 	ll.d	$r6,$r17,8736(0x2220)
1c00839c:	0202e222 	slti	$r2,$r17,184(0xb8)
1c0083a0:	ff000000 	0xff000000
1c0083a4:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ac5e4 <_sidata+0xa352c>
1c0083a8:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ac5e8 <_sidata+0xa3530>
1c0083ac:	0000ff42 	0x0000ff42
1c0083b0:	91a7e700 	0x91a7e700
1c0083b4:	fea42424 	0xfea42424
1c0083b8:	220022a3 	ll.d	$r3,$r21,32(0x20)
1c0083bc:	ff0000cc 	0xff0000cc
1c0083c0:	00000000 	0x00000000
1c0083c4:	ff010608 	0xff010608
1c0083c8:	04040100 	csrxchg	$r0,$r8,0x100
1c0083cc:	ff040404 	0xff040404
1c0083d0:	00020202 	0x00020202
1c0083d4:	84a38de8 	0x84a38de8
1c0083d8:	2f242464 	0x2f242464
1c0083dc:	24a42424 	ldptr.w	$r4,$r1,-23516(0xa424)
1c0083e0:	24242f24 	ldptr.w	$r4,$r25,9260(0x242c)
1c0083e4:	400064a4 	beqz	$r5,1048676(0x100064) # 1c108448 <_sidata+0xff390>
1c0083e8:	12222242 	addu16i.d	$r2,$r18,-30584(0x8888)
1c0083ec:	06ff060a 	0x06ff060a
1c0083f0:	2222120a 	ll.d	$r10,$r16,8720(0x2210)
1c0083f4:	e5004042 	0xe5004042
1c0083f8:	20409b88 	ll.w	$r8,$r28,16536(0x4098)
1c0083fc:	44434cd0 	bnez	$r6,-4177076(0x40434c) # 1bc0c748 <_start-0x3f38b8>
1c008400:	002010c8 	div.w	$r8,$r6,$r4
1c008404:	ff0000f8 	0xff0000f8
1c008408:	00000000 	0x00000000
1c00840c:	4844403f 	bceqz	$fcc1,-244672(0x7c4440) # 1bfcc84c <_start-0x337b4>
1c008410:	00704047 	bstrins.w	$r7,$r2,0x10,0x10
1c008414:	7f80400f 	0x7f80400f
1c008418:	b8e60000 	0xb8e60000
1c00841c:	026010a9 	sltui	$r9,$r5,-2044(0x804)
1c008420:	fe00008c 	0xfe00008c
1c008424:	92929292 	0x92929292
1c008428:	0000fe92 	0x0000fe92
1c00842c:	7e040400 	0x7e040400
1c008430:	427e4001 	beqz	$r0,425536(0x67e40) # 1c070270 <_sidata+0x671b8>
1c008434:	7e427e42 	0x7e427e42
1c008438:	407e4242 	beqz	$r18,556608(0x87e40) # 1c090278 <_sidata+0x871c0>
1c00843c:	bfb9e600 	0xbfb9e600
1c008440:	8c026010 	0x8c026010
1c008444:	9292fe00 	0x9292fe00
1c008448:	92929292 	0x92929292
1c00844c:	000000fe 	0x000000fe
1c008450:	017e0404 	0x017e0404
1c008454:	7f504844 	0x7f504844
1c008458:	507f4040 	b	16809792(0x1007f40) # 1d010398 <_sidata+0x10072e0>
1c00845c:	00404448 	0x00404448
1c008460:	00a6bae5 	bstrins.d	$r5,$r23,0x26,0x2e
1c008464:	2424fc00 	ldptr.w	$r0,$r0,9468(0x24fc)
1c008468:	2625fc24 	ldptr.d	$r4,$r1,9724(0x25fc)
1c00846c:	2424fc24 	ldptr.w	$r4,$r1,9468(0x24fc)
1c008470:	40000424 	beqz	$r1,1048580(0x100004) # 1c108474 <_sidata+0xff3bc>
1c008474:	84808f30 	0x84808f30
1c008478:	2525554c 	stptr.w	$r12,$r10,9556(0x2554)
1c00847c:	804c5525 	0x804c5525
1c008480:	e5008080 	0xe5008080
1c008484:	40408985 	beqz	$r12,1327240(0x144088) # 1c14c50c <_sidata+0x143454>
1c008488:	c0584442 	0xc0584442
1c00848c:	c0407f40 	0xc0407f40
1c008490:	40464850 	beqz	$r2,-4176312(0x404648) # 1bc0cad8 <_start-0x3f3528>
1c008494:	80800040 	0x80800040
1c008498:	07182040 	0x07182040
1c00849c:	3f000000 	0x3f000000
1c0084a0:	40404040 	beqz	$r2,16448(0x4040) # 1c00c4e0 <_sidata+0x3428>
1c0084a4:	85e70078 	0x85e70078
1c0084a8:	42fe00a7 	beqz	$r5,2031104(0x1efe00) # 1c1f82a8 <_sidata+0x1ef1f0>
1c0084ac:	00fe4242 	bstrpick.d	$r2,$r18,0x3e,0x10
1c0084b0:	829ea242 	0x829ea242
1c0084b4:	00bec2a2 	bstrins.d	$r2,$r21,0x3e,0x30
1c0084b8:	086f8000 	fmsub.d	$f0,$f0,$f0,$f31
1c0084bc:	00cf2808 	bstrpick.d	$r8,$r0,0xf,0xa
1c0084c0:	08c82f00 	0x08c82f00
1c0084c4:	00cf2808 	bstrpick.d	$r8,$r0,0xf,0xa
1c0084c8:	bc80e500 	0xbc80e500
1c0084cc:	f8608000 	0xf8608000
1c0084d0:	a4e40407 	0xa4e40407
1c0084d4:	a4a4bfa4 	0xa4a4bfa4
1c0084d8:	000004e4 	0x000004e4
1c0084dc:	ff000001 	0xff000001
1c0084e0:	4a7f4040 	bceqz	$fcc2,163648(0x27f40) # 1c030420 <_sidata+0x27368>
1c0084e4:	4a4a4a4a 	0x4a4a4a4a
1c0084e8:	0040407f 	0x0040407f
1c0084ec:	068384e2 	0x068384e2
1c0084f0:	f8e60909 	0xf8e60909
1c0084f4:	0202040c 	slti	$r12,$r0,129(0x81)
1c0084f8:	04020202 	csrxchg	$r2,$r16,0x80
1c0084fc:	0000001e 	0x0000001e
1c008500:	1f070000 	pcaddu18i	$r0,-509952(0x83800)
1c008504:	40402030 	beqz	$r1,-4177888(0x404020) # 1bc0c524 <_start-0x3f3adc>
1c008508:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c00850c:	e6000010 	0xe6000010
1c008510:	101080a3 	addu16i.d	$r3,$r5,1056(0x420)
1c008514:	5090ffd0 	b	-12545796(0xf4090fc) # 1b411610 <_start-0xbee9f0>
1c008518:	434c5020 	beqz	$r1,216144(0x34c50) # 1c03d168 <_sidata+0x340b0>
1c00851c:	4020504c 	beqz	$r2,3154000(0x302050) # 1c30a56c <_sidata+0x3014b4>
1c008520:	03040040 	lu52i.d	$r0,$r2,256(0x100)
1c008524:	4100ff00 	beqz	$r24,65788(0x100fc) # 1c018620 <_sidata+0xf568>
1c008528:	4e415844 	jirl	$r4,$r2,-114344(0x24158)
1c00852c:	40475860 	beqz	$r3,18264(0x4758) # 1c00cc84 <_sidata+0x3bcc>
1c008530:	b5e60040 	0xb5e60040
1c008534:	0260108b 	sltui	$r11,$r4,-2044(0x804)
1c008538:	02fe008c 	addi.d	$r12,$r4,-128(0xf80)
1c00853c:	00fe02f2 	bstrpick.d	$r18,$r23,0x3e,0x0
1c008540:	00ff00f8 	bstrpick.d	$r24,$r7,0x3f,0x0
1c008544:	7e040400 	0x7e040400
1c008548:	30478001 	vldrepl.h	$vr1,$r0,960(0x3c0)
1c00854c:	0027100f 	crcc.w.w.w	$r15,$r0,$r4
1c008550:	007f8047 	bstrpick.w	$r7,$r2,0x1f,0x0
1c008554:	00000000 	0x00000000

1c008558 <tfont32>:
1c008558:	00be99e7 	bstrins.d	$r7,$r15,0x3e,0x26
1c00855c:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c008560:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008564:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008568:	70f0f010 	vsrlr.h	$vr16,$vr0,$vr28
1c00856c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008570:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008574:	10181010 	addu16i.d	$r16,$r0,1540(0x604)
	...
1c008580:	f8fc0000 	0xf8fc0000
1c008584:	08080808 	0x08080808
1c008588:	08080b0c 	0x08080b0c
1c00858c:	08080808 	0x08080808
1c008590:	f8fc0808 	0xf8fc0808
	...
1c0085a0:	ffff0000 	0xffff0000
1c0085a4:	08080808 	0x08080808
1c0085a8:	08080808 	0x08080808
1c0085ac:	08080808 	0x08080808
1c0085b0:	ffff0808 	0xffff0808
	...
1c0085c0:	3f7f0000 	0x3f7f0000
1c0085c4:	08080808 	0x08080808
1c0085c8:	08080808 	0x08080808
1c0085cc:	08080808 	0x08080808
1c0085d0:	3f7f0808 	0x3f7f0808
1c0085d4:	00000000 	0x00000000
1c0085d8:	e7000000 	0xe7000000
1c0085dc:	000091a7 	0x000091a7
1c0085e0:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c0085e4:	e0e02020 	0xe0e02020
1c0085e8:	18181030 	pcaddi	$r16,49281(0xc081)
1c0085ec:	80000000 	0x80000000
1c0085f0:	00000080 	0x00000080
1c0085f4:	f8fc0000 	0xf8fc0000
1c0085f8:	00000008 	0x00000008
1c0085fc:	00000000 	0x00000000
1c008600:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008604:	ffff9010 	0xffff9010
1c008608:	18101010 	pcaddi	$r16,32896(0x8080)
1c00860c:	c0000010 	0xc0000010
1c008610:	00060781 	alsl.wu	$r1,$r28,$r1,0x1
1c008614:	ffff0000 	0xffff0000
	...
1c008620:	18204080 	pcaddi	$r0,66052(0x10204)
1c008624:	ffff030e 	0xffff030e
1c008628:	5e060301 	bne	$r24,$r1,-129536(0x20600) # 1bfe8c28 <_start-0x173d8>
1c00862c:	20202040 	ll.w	$r0,$r2,8224(0x2020)
1c008630:	10102321 	addu16i.d	$r1,$r25,1032(0x408)
1c008634:	ffff1010 	0xffff1010
1c008638:	0c0c0808 	0x0c0c0808
1c00863c:	01000000 	0x01000000
1c008640:	00000000 	0x00000000
1c008644:	3f7f0000 	0x3f7f0000
	...
1c008654:	3f7f0000 	0x3f7f0000
1c008658:	00000000 	0x00000000
1c00865c:	8de80000 	0x8de80000
1c008660:	000000a3 	0x000000a3
1c008664:	80808080 	0x80808080
1c008668:	80808080 	0x80808080
1c00866c:	8088f8fc 	0x8088f8fc
1c008670:	80808080 	0x80808080
1c008674:	8088f8fc 	0x8088f8fc
1c008678:	e0c08080 	0xe0c08080
1c00867c:	000080c0 	0x000080c0
1c008680:	00000000 	0x00000000
1c008684:	10f8c080 	addu16i.d	$r0,$r4,15920(0x3e30)
1c008688:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c00868c:	10101717 	addu16i.d	$r23,$r24,1029(0x405)
1c008690:	1050f0f0 	addu16i.d	$r16,$r7,5180(0x143c)
1c008694:	10101317 	addu16i.d	$r23,$r24,1028(0x404)
1c008698:	f0d01010 	0xf0d01010
1c00869c:	00001038 	clo.w	$r24,$r1
1c0086a0:	00000000 	0x00000000
1c0086a4:	02020200 	slti	$r0,$r16,128(0x80)
1c0086a8:	c2820202 	0xc2820202
1c0086ac:	061e3a62 	cacop	0x2,$r19,1934(0x78e)
1c0086b0:	0e02ffff 	0x0e02ffff
1c0086b4:	82c26212 	0x82c26212
1c0086b8:	03020282 	lu52i.d	$r2,$r20,128(0x80)
1c0086bc:	00000203 	0x00000203
1c0086c0:	10000000 	addu16i.d	$r0,$r0,0
1c0086c4:	06040808 	cacop	0x8,$r0,258(0x102)
1c0086c8:	00010102 	0x00010102
1c0086cc:	00000000 	0x00000000
1c0086d0:	00003f7f 	revb.d	$r31,$r27
1c0086d4:	01000000 	0x01000000
1c0086d8:	0e060303 	0x0e060303
1c0086dc:	0004040e 	alsl.w	$r14,$r0,$r1,0x1
1c0086e0:	9b88e500 	0x9b88e500
1c0086e4:	00000000 	0x00000000
1c0086e8:	c0000000 	0xc0000000
1c0086ec:	28183cf0 	ld.b	$r16,$r7,1551(0x60f)
1c0086f0:	80c04060 	0x80c04060
	...
1c0086fc:	f8000000 	0xf8000000
1c008700:	000000f8 	0x000000f8
1c008704:	40800000 	beqz	$r0,32768(0x8000) # 1c010704 <_sidata+0x764c>
1c008708:	23e6f830 	sc.d	$r16,$r1,-6408(0xe6f8)
1c00870c:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008710:	23f0e020 	sc.d	$r0,$r1,-3872(0xf0e0)
1c008714:	00000207 	0x00000207
1c008718:	0002ff00 	0x0002ff00
1c00871c:	ff000000 	0xff000000
1c008720:	000000ff 	0x000000ff
1c008724:	00000100 	0x00000100
1c008728:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c00872c:	60200000 	blt	$r0,$r0,8192(0x2000) # 1c00a72c <_sidata+0x1674>
1c008730:	001f3f60 	mulw.d.w	$r0,$r27,$r15
1c008734:	00008000 	0x00008000
1c008738:	00007f00 	0x00007f00
1c00873c:	ff000000 	0xff000000
1c008740:	000000ff 	0x000000ff
1c008744:	00000000 	0x00000000
1c008748:	303f0700 	0x303f0700
1c00874c:	30303030 	0x30303030
1c008750:	30303030 	0x30303030
1c008754:	00103f38 	add.w	$r24,$r25,$r15
1c008758:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c00875c:	3f703030 	0x3f703030
1c008760:	0000001f 	0x0000001f
1c008764:	0088bcef 	bstrins.d	$r15,$r7,0x8,0x2f
	...
1c00877c:	40800000 	beqz	$r0,32768(0x8000) # 1c01077c <_sidata+0x76c4>
1c008780:	00102040 	add.w	$r0,$r2,$r8
	...
1c008798:	1cf00000 	pcaddu12i	$r0,491520(0x78000)
1c00879c:	00000306 	0x00000306
	...
1c0087b8:	701f0000 	vaddwev.d.w	$vr0,$vr0,$vr0
1c0087bc:	000000c0 	0x000000c0
	...
1c0087dc:	04020100 	csrxchg	$r0,$r8,0x80
1c0087e0:	0010080c 	add.w	$r12,$r0,$r2
1c0087e4:	e5000000 	0xe5000000
1c0087e8:	0000978c 	0x0000978c
	...
1c0087f4:	08f8fc00 	0x08f8fc00
1c0087f8:	00000000 	0x00000000
1c0087fc:	0008f8fc 	bytepick.w	$r28,$r7,$r30,0x1
	...
1c00880c:	08080808 	0x08080808
1c008810:	08080808 	0x08080808
1c008814:	00ffff08 	bstrpick.d	$r8,$r24,0x3f,0x3f
1c008818:	00000000 	0x00000000
1c00881c:	4040ffff 	beqz	$r31,-245508(0x7c40fc) # 1bfcc918 <_start-0x336e8>
1c008820:	18103020 	pcaddi	$r0,33153(0x8181)
1c008824:	00040e0c 	alsl.w	$r12,$r16,$r3,0x1
	...
1c008830:	80000000 	0x80000000
1c008834:	00ffff80 	bstrpick.d	$r0,$r28,0x3f,0x3f
1c008838:	00000000 	0x00000000
1c00883c:	0000ffff 	0x0000ffff
1c008840:	00000000 	0x00000000
1c008844:	00c00000 	bstrpick.d	$r0,$r0,0x0,0x0
1c008848:	00000000 	0x00000000
1c00884c:	03060606 	lu52i.d	$r6,$r16,385(0x181)
1c008850:	00010103 	0x00010103
1c008854:	003f7f00 	0x003f7f00
1c008858:	00000000 	0x00000000
1c00885c:	30303f1f 	0x30303f1f
1c008860:	30303030 	0x30303030
1c008864:	183f3830 	pcaddi	$r16,129473(0x1f9c1)
1c008868:	bae40000 	0xbae40000
1c00886c:	800000ac 	0x800000ac
1c008870:	80808080 	0x80808080
1c008874:	80808080 	0x80808080
1c008878:	8c808080 	0x8c808080
1c00887c:	80b0f898 	0x80b0f898
1c008880:	80808080 	0x80808080
1c008884:	c0808080 	0xc0808080
1c008888:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
	...
1c008894:	08f8f800 	0x08f8f800
1c008898:	08080808 	0x08080808
1c00889c:	08080808 	0x08080808
1c0088a0:	f8080808 	0xf8080808
1c0088a4:	000008fc 	0x000008fc
	...
1c0088b4:	e4cf0f00 	0xe4cf0f00
1c0088b8:	04040444 	csrxchg	$r4,$r2,0x101
1c0088bc:	0404fcfc 	csrxchg	$r28,$r7,0x13f
1c0088c0:	cf442404 	0xcf442404
1c0088c4:	0000008f 	0x0000008f
1c0088c8:	00000000 	0x00000000
1c0088cc:	20000000 	ll.w	$r0,$r0,0
1c0088d0:	04081010 	csrrd	$r16,0x204
1c0088d4:	00010306 	0x00010306
1c0088d8:	70301010 	vsubwev.h.bu	$vr16,$vr0,$vr4
1c0088dc:	00003f3f 	revb.d	$r31,$r25
1c0088e0:	00000000 	0x00000000
1c0088e4:	1e0e0301 	pcaddu18i	$r1,28696(0x7018)
1c0088e8:	00000018 	0x00000018
1c0088ec:	89bcef00 	0x89bcef00
1c0088f0:	00000000 	0x00000000
1c0088f4:	20100800 	ll.w	$r0,$r0,4104(0x1008)
1c0088f8:	0080c060 	bstrins.d	$r0,$r3,0x0,0x30
	...
1c008918:	06010000 	cacop	0x0,$r0,64(0x40)
1c00891c:	0000f03c 	0x0000f03c
	...
1c008938:	c0800000 	0xc0800000
1c00893c:	00000f78 	0x00000f78
	...
1c008954:	0c081000 	0x0c081000
1c008958:	00010306 	0x00010306
	...
1c008970:	0091a7e7 	bstrins.d	$r7,$r31,0x11,0x29
1c008974:	40404000 	beqz	$r0,16448(0x4040) # 1c00c9b4 <_sidata+0x38fc>
1c008978:	e0202020 	0xe0202020
1c00897c:	181030e0 	pcaddi	$r0,33159(0x8187)
1c008980:	00000018 	0x00000018
1c008984:	00008080 	0x00008080
1c008988:	fc000000 	0xfc000000
1c00898c:	000008f8 	0x000008f8
1c008990:	00000000 	0x00000000
1c008994:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008998:	ff901010 	0xff901010
1c00899c:	101010ff 	addu16i.d	$r31,$r7,1028(0x404)
1c0089a0:	00001018 	clo.w	$r24,$r0
1c0089a4:	060781c0 	cacop	0x0,$r14,480(0x1e0)
1c0089a8:	ff000000 	0xff000000
1c0089ac:	000000ff 	0x000000ff
1c0089b0:	00000000 	0x00000000
1c0089b4:	20408000 	ll.w	$r0,$r0,16512(0x4080)
1c0089b8:	ff030e18 	0xff030e18
1c0089bc:	060301ff 	cacop	0x1f,$r15,192(0xc0)
1c0089c0:	2020405e 	ll.w	$r30,$r2,8256(0x2040)
1c0089c4:	10232120 	addu16i.d	$r0,$r9,2248(0x8c8)
1c0089c8:	ff101010 	0xff101010
1c0089cc:	0c0808ff 	0x0c0808ff
1c0089d0:	0000000c 	0x0000000c
1c0089d4:	00000001 	0x00000001
1c0089d8:	7f000000 	0x7f000000
1c0089dc:	0000003f 	0x0000003f
	...
1c0089e8:	7f000000 	0x7f000000
1c0089ec:	0000003f 	0x0000003f
1c0089f0:	e6000000 	0xe6000000
1c0089f4:	0000808a 	0x0000808a
1c0089f8:	00000000 	0x00000000
1c0089fc:	08f8fc00 	0x08f8fc00
	...
1c008a08:	f8fc0000 	0xf8fc0000
1c008a0c:	00000008 	0x00000008
	...
1c008a18:	02020202 	slti	$r2,$r16,128(0x80)
1c008a1c:	02ffff02 	addi.d	$r2,$r24,-1(0xfff)
1c008a20:	42438382 	beqz	$r28,672640(0xa4380) # 1c0acda0 <_sidata+0xa3ce8>
1c008a24:	82828282 	0x82828282
1c008a28:	ffff8282 	0xffff8282
1c008a2c:	82828282 	0x82828282
1c008a30:	020383c2 	slti	$r2,$r30,224(0xe0)
1c008a34:	00000000 	0x00000000
1c008a38:	06060c0c 	cacop	0xc,$r0,387(0x183)
1c008a3c:	01ffff02 	0x01ffff02
1c008a40:	00000000 	0x00000000
1c008a44:	1c030000 	pcaddu12i	$r0,6144(0x1800)
1c008a48:	8000c070 	0x8000c070
1c008a4c:	0f3c70c0 	0x0f3c70c0
1c008a50:	00000003 	0x00000003
1c008a54:	00000000 	0x00000000
1c008a58:	30101000 	vldrepl.d	$vr0,$r0,32(0x20)
1c008a5c:	003f3f70 	0x003f3f70
1c008a60:	20204040 	ll.w	$r0,$r2,8256(0x2040)
1c008a64:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c008a68:	0703060c 	0x0703060c
1c008a6c:	38180c0f 	stx.w	$r15,$r0,$r3
1c008a70:	20303030 	ll.w	$r16,$r1,12336(0x3030)
1c008a74:	8fe50000 	0x8fe50000
1c008a78:	00000091 	0x00000091
1c008a7c:	f0800000 	0xf0800000
1c008a80:	00000070 	0x00000070
1c008a84:	18fcc000 	pcaddi	$r0,517632(0x7e600)
1c008a88:	00000000 	0x00000000
1c008a8c:	70100800 	0x70100800
1c008a90:	0000c0e0 	0x0000c0e0
	...
1c008a9c:	05070e04 	0x05070e04
1c008aa0:	84040404 	0x84040404
1c008aa4:	8487fff4 	0x8487fff4
1c008aa8:	84848484 	0x84848484
1c008aac:	84848484 	0x84848484
1c008ab0:	0484c584 	csrxchg	$r4,$r12,0x2131
1c008ab4:	00040606 	alsl.w	$r6,$r16,$r1,0x1
	...
1c008ac0:	0f3ce080 	0x0f3ce080
1c008ac4:	06010003 	cacop	0x3,$r0,64(0x40)
1c008ac8:	80e03018 	0x80e03018
1c008acc:	1e3860c0 	pcaddu18i	$r0,115462(0x1c306)
1c008ad0:	00000307 	0x00000307
1c008ad4:	00000000 	0x00000000
1c008ad8:	20000000 	ll.w	$r0,$r0,0
1c008adc:	03040810 	lu52i.d	$r16,$r0,258(0x102)
1c008ae0:	20204041 	ll.w	$r1,$r2,8256(0x2040)
1c008ae4:	08181020 	fmadd.s	$f0,$f1,$f4,$f16
1c008ae8:	0303060c 	lu52i.d	$r12,$r16,193(0xc1)
1c008aec:	0c060703 	0x0c060703
1c008af0:	3038181c 	0x3038181c
1c008af4:	00103030 	add.w	$r16,$r1,$r12
1c008af8:	95b1e500 	0x95b1e500
1c008afc:	00000000 	0x00000000
1c008b00:	08f80400 	0x08f80400
1c008b04:	08080808 	0x08080808
1c008b08:	08080808 	0x08080808
1c008b0c:	08080808 	0x08080808
1c008b10:	08080808 	0x08080808
1c008b14:	08f8fc08 	0x08f8fc08
	...
1c008b20:	21ff0000 	sc.w	$r0,$r0,-256(0xff00)
1c008b24:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c008b28:	21fdff21 	sc.w	$r1,$r25,-516(0xfdfc)
1c008b2c:	21212121 	sc.w	$r1,$r9,8480(0x2120)
1c008b30:	2121fdff 	sc.w	$r31,$r15,8700(0x21fc)
1c008b34:	00233321 	div.du	$r1,$r25,$r12
	...
1c008b40:	043fff00 	csrxchg	$r0,$r24,0xfff
1c008b44:	fc040404 	0xfc040404
1c008b48:	040707fc 	csrxchg	$r28,$r31,0x1c1
1c008b4c:	04c4740c 	csrrd	$r12,0x311d
1c008b50:	64448707 	bge	$r24,$r7,17540(0x4484) # 1c00cfd4 <_sidata+0x3f1c>
1c008b54:	06062434 	cacop	0x14,$r1,393(0x189)
1c008b58:	00000004 	0x00000004
1c008b5c:	18204000 	pcaddi	$r0,66048(0x10200)
1c008b60:	00000107 	0x00000107
1c008b64:	3f000000 	0x3f000000
1c008b68:	0818103f 	fmadd.s	$f31,$f1,$f4,$f16
1c008b6c:	03000004 	lu52i.d	$r4,$r0,0
1c008b70:	180c0607 	pcaddi	$r7,24624(0x6030)
1c008b74:	30383818 	0x30383818
1c008b78:	00001010 	clo.w	$r16,$r0
1c008b7c:	00899ce6 	bstrins.d	$r6,$r7,0x9,0x27
1c008b80:	80808000 	0x80808000
1c008b84:	80808080 	0x80808080
1c008b88:	80808080 	0x80808080
1c008b8c:	88b8fce0 	0x88b8fce0
1c008b90:	80808080 	0x80808080
1c008b94:	80808080 	0x80808080
1c008b98:	c0e0c080 	0xc0e0c080
1c008b9c:	00000080 	0x00000080
1c008ba0:	00000000 	0x00000000
1c008ba4:	c0800000 	0xc0800000
1c008ba8:	171cf8e0 	lu32i.d	$r0,-464953(0x8e7c7)
1c008bac:	10101013 	addu16i.d	$r19,$r0,1028(0x404)
1c008bb0:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008bb4:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
	...
1c008bc0:	04081000 	csrrd	$r0,0x204
1c008bc4:	00010306 	0x00010306
1c008bc8:	4242ffff 	beqz	$r31,-113924(0x7e42fc) # 1bfecec4 <_start-0x1313c>
1c008bcc:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ace0c <_sidata+0xa3d54>
1c008bd0:	42424242 	beqz	$r18,672320(0xa4240) # 1c0ace10 <_sidata+0xa3d58>
1c008bd4:	00ff4242 	bstrpick.d	$r2,$r18,0x3f,0x10
	...
1c008be8:	00003f7f 	revb.d	$r31,$r27
1c008bec:	00000000 	0x00000000
1c008bf0:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008bf4:	003f7030 	0x003f7030
1c008bf8:	00000000 	0x00000000
1c008bfc:	e9000000 	0xe9000000
1c008c00:	00009099 	0x00009099
1c008c04:	10f00800 	addu16i.d	$r0,$r0,15362(0x3c02)
1c008c08:	f0101010 	0xf0101010
1c008c0c:	00001078 	clo.w	$r24,$r3
1c008c10:	1010f0f8 	addu16i.d	$r24,$r7,1084(0x43c)
1c008c14:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008c18:	f8101010 	0xf8101010
1c008c1c:	00000010 	0x00000010
1c008c20:	00000000 	0x00000000
1c008c24:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c008c28:	c33e0000 	0xc33e0000
1c008c2c:	00000000 	0x00000000
1c008c30:	8484ffff 	0x8484ffff
1c008c34:	84848484 	0x84848484
1c008c38:	ff848484 	0xff848484
	...
1c008c44:	00ff0000 	bstrpick.d	$r0,$r0,0x3f,0x0
1c008c48:	c0c04000 	0xc0c04000
1c008c4c:	00007eff 	0x00007eff
1c008c50:	0000ffff 	0x0000ffff
1c008c54:	c0701e01 	0xc0701e01
1c008c58:	0d1030a0 	vbitsel.v	$vr0,$vr5,$vr12,$vr0
1c008c5c:	0000040e 	0x0000040e
1c008c60:	00000000 	0x00000000
1c008c64:	007f0000 	bstrins.w	$r0,$r0,0x1f,0x0
1c008c68:	00010000 	asrtle.d	$r0,$r0
1c008c6c:	00000000 	0x00000000
1c008c70:	08183f1f 	fmadd.s	$f31,$f24,$f15,$f16
1c008c74:	01020204 	0x01020204
1c008c78:	1c0e0703 	pcaddu12i	$r3,28728(0x7038)
1c008c7c:	00183818 	sra.w	$r24,$r0,$r14
1c008c80:	85e50000 	0x85e50000
1c008c84:	000000ac 	0x000000ac
1c008c88:	00000000 	0x00000000
1c008c8c:	80000000 	0x80000000
1c008c90:	001078e0 	add.w	$r0,$r7,$r30
1c008c94:	1c000000 	pcaddu12i	$r0,0
1c008c98:	000080e0 	0x000080e0
	...
1c008ca8:	c0800000 	0xc0800000
1c008cac:	070e3860 	0x070e3860
1c008cb0:	00000001 	0x00000001
1c008cb4:	0080c0e0 	bstrins.d	$r0,$r7,0x0,0x30
1c008cb8:	1c0e0300 	pcaddu12i	$r0,28696(0x7018)
1c008cbc:	c0c0e070 	0xc0c0e070
1c008cc0:	00000080 	0x00000080
1c008cc4:	04000000 	csrrd	$r0,0x0
1c008cc8:	00010302 	0x00010302
1c008ccc:	c0000000 	0xc0000000
1c008cd0:	071c3860 	0x071c3860
1c008cd4:	00000103 	0x00000103
1c008cd8:	0080c020 	bstrins.d	$r0,$r1,0x0,0x30
1c008cdc:	03010000 	lu52i.d	$r0,$r0,64(0x40)
1c008ce0:	00010103 	0x00010103
1c008ce4:	00000000 	0x00000000
1c008ce8:	38080000 	ldx.w	$r0,$r0,$r0
1c008cec:	191b1e3c 	pcaddi	$r28,-468751(0x8d8f1)
1c008cf0:	08081818 	0x08081818
1c008cf4:	08080808 	0x08080808
1c008cf8:	0f090808 	0x0f090808
1c008cfc:	00307c1e 	0x00307c1e
1c008d00:	00000000 	0x00000000
1c008d04:	b88fe500 	0xb88fe500
1c008d08:	00000000 	0x00000000
1c008d0c:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008d10:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d14:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d18:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d1c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d20:	00f0f810 	bstrpick.d	$r16,$r0,0x30,0x3e
1c008d24:	00000000 	0x00000000
1c008d28:	04000000 	csrrd	$r0,0x0
1c008d2c:	84c40404 	0x84c40404
1c008d30:	84848484 	0x84848484
1c008d34:	84848484 	0x84848484
1c008d38:	0684c484 	0x0684c484
1c008d3c:	00000406 	0x00000406
1c008d40:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c008d4c:	ffff0000 	0xffff0000
1c008d50:	40404040 	beqz	$r2,16448(0x4040) # 1c00cd90 <_sidata+0x3cd8>
1c008d54:	40404040 	beqz	$r2,16448(0x4040) # 1c00cd94 <_sidata+0x3cdc>
1c008d58:	0000ff40 	0x0000ff40
1c008d5c:	00000000 	0x00000000
1c008d60:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
	...
1c008d6c:	01030000 	fsub.d	$f0,$f0,$f0
	...
1c008d78:	00010100 	asrtle.d	$r8,$r0
1c008d7c:	30101010 	vldrepl.d	$vr16,$r0,32(0x20)
1c008d80:	000f3f70 	bytepick.d	$r16,$r27,$r15,0x6
1c008d84:	00000000 	0x00000000
1c008d88:	00be98e6 	bstrins.d	$r6,$r7,0x3e,0x26
1c008d8c:	00000000 	0x00000000
1c008d90:	f0080000 	0xf0080000
1c008d94:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d98:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008d9c:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008da0:	f0f81010 	0xf0f81010
	...
1c008db0:	ff000000 	0xff000000
1c008db4:	42424242 	beqz	$r18,672320(0xa4240) # 1c0acff4 <_sidata+0xa3f3c>
1c008db8:	42424242 	beqz	$r18,672320(0xa4240) # 1c0acff8 <_sidata+0xa3f40>
1c008dbc:	42424242 	beqz	$r18,672320(0xa4240) # 1c0acffc <_sidata+0xa3f44>
1c008dc0:	ffff4242 	0xffff4242
	...
1c008dcc:	08000000 	0x08000000
1c008dd0:	c0e17030 	0xc0e17030
1c008dd4:	fe000000 	0xfe000000
1c008dd8:	000000fe 	0x000000fe
1c008ddc:	00fefe00 	bstrpick.d	$r0,$r16,0x3e,0x3f
1c008de0:	60c08000 	blt	$r0,$r0,49280(0xc080) # 1c014e60 <_sidata+0xbda8>
1c008de4:	00081c38 	bytepick.w	$r24,$r1,$r7,0x0
1c008de8:	00000000 	0x00000000
1c008dec:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008df0:	13111010 	addu16i.d	$r16,$r0,-15292(0xc444)
1c008df4:	1f101010 	pcaddu18i	$r16,-491392(0x88080)
1c008df8:	1010101f 	addu16i.d	$r31,$r0,1028(0x404)
1c008dfc:	141f1f10 	lu12i.w	$r16,63736(0xf8f8)
1c008e00:	10101112 	addu16i.d	$r18,$r8,1028(0x404)
1c008e04:	10181810 	addu16i.d	$r16,$r0,1542(0x606)
1c008e08:	e7000000 	0xe7000000
1c008e0c:	0000baa4 	0x0000baa4
1c008e10:	00000000 	0x00000000
1c008e14:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e18:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e1c:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e20:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e24:	30382020 	0x30382020
1c008e28:	00000020 	0x00000020
1c008e2c:	00000000 	0x00000000
1c008e30:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e34:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e38:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e3c:	20e0e020 	ll.w	$r0,$r1,-7968(0xe0e0)
1c008e40:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e44:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c008e48:	20303020 	ll.w	$r0,$r1,12336(0x3030)
1c008e4c:	00000000 	0x00000000
1c008e50:	80000000 	0x80000000
1c008e54:	1e3c70c0 	pcaddu18i	$r0,123782(0x1e386)
1c008e58:	00000406 	0x00000406
1c008e5c:	00ffff00 	bstrpick.d	$r0,$r24,0x3f,0x3f
1c008e60:	04020000 	csrrd	$r0,0x80
1c008e64:	e0701808 	0xe0701808
1c008e68:	000080c0 	0x000080c0
1c008e6c:	00000000 	0x00000000
1c008e70:	01030408 	fsub.d	$f8,$f0,$f1
1c008e74:	08000000 	0x08000000
1c008e78:	30101008 	vldrepl.d	$vr8,$r0,32(0x20)
1c008e7c:	001f3f70 	mulw.d.w	$r16,$r27,$r15
	...
1c008e88:	00030701 	0x00030701
1c008e8c:	aee50000 	0xaee50000
1c008e90:	0000009e 	0x0000009e
1c008e94:	00800000 	bstrins.d	$r0,$r0,0x0,0x0
1c008e98:	00000000 	0x00000000
1c008e9c:	04000000 	csrrd	$r0,0x0
1c008ea0:	0070f818 	bstrpick.w	$r24,$r0,0x10,0x1e
	...
1c008eac:	00000080 	0x00000080
1c008eb0:	00000000 	0x00000000
1c008eb4:	810f1c18 	0x810f1c18
1c008eb8:	09010101 	0x09010101
1c008ebc:	01713919 	0x01713919
1c008ec0:	fdff0101 	0xfdff0101
1c008ec4:	01010105 	fadd.d	$f5,$f8,$f0
1c008ec8:	07090101 	0x07090101
1c008ecc:	00020307 	0x00020307
1c008ed0:	10000000 	addu16i.d	$r0,$r0,0
1c008ed4:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008ed8:	1e171311 	pcaddu18i	$r17,47256(0xb898)
1c008edc:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008ee0:	93bffcd0 	0x93bffcd0
1c008ee4:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008ee8:	10101010 	addu16i.d	$r16,$r0,1028(0x404)
1c008eec:	00101818 	add.w	$r24,$r0,$r6
1c008ef0:	40000000 	beqz	$r0,0 # 1c008ef0 <tfont32+0x998>
1c008ef4:	20404040 	ll.w	$r0,$r2,16448(0x4040)
1c008ef8:	10102020 	addu16i.d	$r0,$r1,1032(0x408)
1c008efc:	070e0c18 	0x070e0c18
1c008f00:	01000003 	0x01000003
1c008f04:	06020301 	cacop	0x1,$r24,128(0x80)
1c008f08:	383c1c0e 	fstx.d	$f14,$r0,$r7
1c008f0c:	00000030 	0x00000030
1c008f10:	8caae900 	0x8caae900
1c008f14:	10100000 	addu16i.d	$r0,$r0,1024(0x400)
1c008f18:	10109090 	addu16i.d	$r16,$r4,1060(0x424)
1c008f1c:	10f81010 	addu16i.d	$r16,$r0,15876(0x3e04)
1c008f20:	00000000 	0x00000000
1c008f24:	f0800000 	0xf0800000
1c008f28:	80e8183c 	0x80e8183c
	...
1c008f34:	80000000 	0x80000000
1c008f38:	00001fff 	ctz.w	$r31,$r31
1c008f3c:	003fff00 	0x003fff00
1c008f40:	50204080 	b	33562688(0x2002040) # 1e00af80 <_sidata+0x2001ec8>
1c008f44:	4043474c 	beqz	$r26,3162948(0x304344) # 1c30d288 <_sidata+0x3041d0>
1c008f48:	43404040 	beqz	$r2,213056(0x34040) # 1c03cf88 <_sidata+0x33ed0>
1c008f4c:	70784c66 	0x70784c66
1c008f50:	00202070 	div.w	$r16,$r3,$r8
1c008f54:	c1c14000 	0xc1c14000
1c008f58:	21214143 	sc.w	$r3,$r10,8512(0x2140)
1c008f5c:	ff810121 	0xff810121
1c008f60:	1c00000f 	pcaddu12i	$r15,0
1c008f64:	0c02c0f0 	0x0c02c0f0
1c008f68:	0000e0f8 	0x0000e0f8
1c008f6c:	061f7cc0 	cacop	0x0,$r6,2015(0x7df)
	...
1c008f78:	18080800 	pcaddi	$r0,16448(0x4040)
1c008f7c:	070f1838 	0x070f1838
1c008f80:	10101000 	addu16i.d	$r0,$r0,1028(0x404)
1c008f84:	10101113 	addu16i.d	$r19,$r8,1028(0x404)
1c008f88:	1e101011 	pcaddu18i	$r17,32896(0x8080)
1c008f8c:	18101013 	pcaddi	$r19,32896(0x8080)
1c008f90:	00001018 	clo.w	$r24,$r0
1c008f94:	64252525 	bge	$r9,$r5,9508(0x2524) # 1c00b4b8 <_sidata+0x2400>
1c008f98:	00000064 	0x00000064
1c008f9c:	64253a54 	bge	$r18,$r20,9528(0x2538) # 1c00b4d4 <_sidata+0x241c>
1c008fa0:	253a4820 	stptr.w	$r0,$r1,14920(0x3a48)
1c008fa4:	3a462064 	0x3a462064
1c008fa8:	4c206425 	jirl	$r5,$r1,8292(0x2064)
1c008fac:	2064253a 	ll.w	$r26,$r9,25636(0x6424)
1c008fb0:	64253a41 	bge	$r18,$r1,9528(0x2538) # 1c00b4e8 <_sidata+0x2430>
1c008fb4:	253a4220 	stptr.w	$r0,$r17,14912(0x3a40)
1c008fb8:	3a4f2064 	0x3a4f2064
1c008fbc:	0a0d6425 	0x0a0d6425
1c008fc0:	00000000 	0x00000000
1c008fc4:	e99eaee5 	0xe99eaee5
1c008fc8:	00008caa 	0x00008caa
1c008fcc:	b8e62031 	0xb8e62031
1c008fd0:	bfb9e6a9 	0xbfb9e6a9
1c008fd4:	e6a6bae5 	0xe6a6bae5
1c008fd8:	b5e680a3 	0xb5e680a3
1c008fdc:	0000008b 	0x0000008b
1c008fe0:	4f592032 	jirl	$r18,$r1,-42720(0x35920)
1c008fe4:	a3e64f4c 	0xa3e64f4c
1c008fe8:	8bb5e680 	0x8bb5e680
1c008fec:	00000000 	0x00000000
1c008ff0:	4f4c4f59 	jirl	$r25,$r26,-46004(0x34c4c)
1c008ff4:	e680a3e6 	0xe680a3e6
1c008ff8:	20208bb5 	ll.w	$r21,$r29,8328(0x2088)
1c008ffc:	00000020 	0x00000020
1c009000:	e593bde5 	0xe593bde5
1c009004:	203a8d89 	ll.w	$r9,$r12,14988(0x3a8c)
1c009008:	202d2d2d 	ll.w	$r13,$r9,11564(0x2d2c)
1c00900c:	00002020 	clo.d	$r0,$r1
1c009010:	e593bde5 	0xe593bde5
1c009014:	203a8d89 	ll.w	$r9,$r12,14988(0x3a8c)
1c009018:	4c505041 	jirl	$r1,$r2,20560(0x5050)
1c00901c:	00002045 	clo.d	$r5,$r2
1c009020:	e593bde5 	0xe593bde5
1c009024:	203a8d89 	ll.w	$r9,$r12,14988(0x3a8c)
1c009028:	414e4142 	beqz	$r10,609856(0x94e40) # 1c09de68 <_sidata+0x94db0>
1c00902c:	0000414e 	revh.2w	$r14,$r10
1c009030:	e593bde5 	0xe593bde5
1c009034:	203a8d89 	ll.w	$r9,$r12,14988(0x3a8c)
1c009038:	4e41524f 	jirl	$r15,$r18,-114352(0x24150)
1c00903c:	00004547 	revh.d	$r7,$r10
1c009040:	e6b588e8 	0xe6b588e8
1c009044:	203aba9c 	ll.w	$r28,$r20,15032(0x3ab8)
1c009048:	a6bae530 	0xa6bae530
1c00904c:	00002020 	clo.d	$r0,$r1
1c009050:	e6b588e8 	0xe6b588e8
1c009054:	203aba9c 	ll.w	$r28,$r20,15032(0x3ab8)
1c009058:	bae53037 	0xbae53037
1c00905c:	000020a6 	clo.d	$r6,$r5
1c009060:	e6b588e8 	0xe6b588e8
1c009064:	203aba9c 	ll.w	$r28,$r20,15032(0x3ab8)
1c009068:	e5303431 	0xe5303431
1c00906c:	0000a6ba 	0x0000a6ba
1c009070:	e6a9b8e6 	0xe6a9b8e6
1c009074:	bae5bfb9 	0xbae5bfb9
1c009078:	80a3e6a6 	0x80a3e6a6
1c00907c:	008bb5e6 	bstrins.d	$r6,$r15,0xb,0x2d
1c009080:	e5bfb9e6 	0xe5bfb9e6
1c009084:	203aa6ba 	ll.w	$r26,$r21,15012(0x3aa4)
1c009088:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00908c:	00002520 	clz.d	$r0,$r9
1c009090:	e5a9b8e6 	0xe5a9b8e6
1c009094:	203aa6ba 	ll.w	$r26,$r21,15012(0x3aa4)
1c009098:	20202020 	ll.w	$r0,$r1,8224(0x2020)
1c00909c:	00432e20 	0x00432e20
1c0090a0:	706d6554 	0x706d6554
1c0090a4:	6432253a 	bge	$r9,$r26,12836(0x3224) # 1c00c2c8 <_sidata+0x3210>
1c0090a8:	48204320 	0x48204320
1c0090ac:	3a696d75 	0x3a696d75
1c0090b0:	20643225 	ll.w	$r5,$r17,25648(0x6430)
1c0090b4:	00002525 	clz.d	$r5,$r9

Disassembly of section .data:

80001000 <_sdata>:
_sdata():
80001000:	00000000 	0x00000000
80001004:	1c0070c9 	pcaddu12i	$r9,902(0x386)
80001008:	80000034 	0x80000034
8000100c:	80000038 	0x80000038
80001010:	80001038 	0x80001038
80001014:	80001044 	0x80001044
80001018:	80000018 	0x80000018
8000101c:	80000030 	0x80000030
80001020:	8000012c 	0x8000012c
80001024:	80001048 	0x80001048
80001028:	80001040 	0x80001040
8000102c:	1c0070c0 	pcaddu12i	$r0,902(0x386)
80001030:	8000103c 	0x8000103c
80001034:	80000220 	0x80000220

80001038 <g_SystemFreq>:
80001038:	007a1200 	bstrins.w	$r0,$r16,0x1a,0x4

8000103c <duty>:
8000103c:	00000005 	0x00000005

80001040 <sg90_duty>:
80001040:	00000005 	0x00000005

80001044 <fan_a_duty>:
80001044:	00000050 	0x00000050

80001048 <fan_b_duty>:
80001048:	00000050 	0x00000050

Disassembly of section .bss:

80000000 <cnt>:
_sbss():
80000000:	00000000 	0x00000000

80000004 <send_flag>:
	...

80000005 <key_value>:
80000005:	 	0x00000000

80000008 <key_mode>:
80000008:	00000000 	0x00000000

8000000c <yolo_detect>:
	...

8000000d <uart1_tick>:
	...

8000000e <light_val>:
	...

8000000f <last_yolo>:
	...

80000010 <apple_cnt>:
	...

80000012 <banana_cnt>:
	...

80000014 <orange_cnt>:
	...

80000016 <sg90_triggered>:
	...

80000018 <temperature>:
80000018:	00000000 	0x00000000

8000001c <display>:
	...

80000030 <humidity>:
80000030:	00000000 	0x00000000

80000034 <Read_length>:
80000034:	00000000 	0x00000000

80000038 <uart1_q>:
	...

8000012c <uart0_q>:
	...

80000220 <Read_Buffer>:
	...

Disassembly of section .comment:

00000000 <.comment>:
   0:	3a434347 	0x3a434347
   4:	4e472820 	jirl	$r0,$r1,-112856(0x24728)
   8:	38202955 	ldx.bu	$r21,$r10,$r10
   c:	302e332e 	vldrepl.w	$vr14,$r25,-464(0xe30)
	...
