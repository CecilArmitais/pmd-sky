	.include "asm/macros.inc"
	.include "overlay_00_022CFAEC.inc"

	.text

	arm_func_start find_session_from_id
find_session_from_id: ; 0x022CFAEC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	bl OS_DisableInterrupts
	mov r4, #0
	ldr r6, _022CFB7C ; =ov00_02326AC8
	mov r5, r0
	strb r4, [r7, #0x30]
	mov r8, #0x20
_022CFB0C:
	ldrb r0, [r6, #0x5a]
	cmp r0, #0
	beq _022CFB60
	ldr r0, [r6, #0x54]
	cmp r0, #0
	ldreqh r0, [r6, #0x58]
	cmpeq r0, #0
	bne _022CFB60
	mov r0, r6
	mov r2, r8
	add r1, r7, #0x74
	bl memcmp
	cmp r0, #0
	bne _022CFB60
	mov r1, r7
	add r0, r6, #0x20
	mov r2, #0x30
	bl MI_CpuCopy8
	mov r0, #1
	strb r0, [r7, #0x30]
	b _022CFB70
_022CFB60:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #0x5c
	blt _022CFB0C
_022CFB70:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022CFB7C: .word ov00_02326AC8
	arm_func_end find_session_from_id

	arm_func_start find_session_from_ip
find_session_from_ip: ; 0x022CFB80
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	bl OS_DisableInterrupts
	mov r1, #0
	ldr r5, _022CFC1C ; =ov00_02326AC8
	mov r4, r0
	strb r1, [r8, #0x30]
_022CFBA4:
	ldrb r0, [r5, #0x5a]
	cmp r0, #0
	beq _022CFC00
	ldr r0, [r5, #0x54]
	cmp r0, r7
	ldreqh r0, [r5, #0x58]
	cmpeq r0, r6
	bne _022CFC00
	mov r0, r5
	add r1, r8, #0x74
	mov r2, #0x20
	bl MI_CpuCopy8
	mov r1, r8
	add r0, r5, #0x20
	mov r2, #0x30
	bl MI_CpuCopy8
	bl OS_GetTick
	mov r0, r0, lsr #0x10
	orr r0, r0, r1, lsl #16
	str r0, [r5, #0x50]
	mov r0, #1
	strb r0, [r8, #0x30]
	b _022CFC10
_022CFC00:
	add r1, r1, #1
	cmp r1, #4
	add r5, r5, #0x5c
	blt _022CFBA4
_022CFC10:
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022CFC1C: .word ov00_02326AC8
	arm_func_end find_session_from_ip

	arm_func_start cache_session
cache_session: ; 0x022CFC20
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	bl OS_DisableInterrupts
	mov r4, r0
	bl OS_GetTick
	ldr sb, _022CFD08 ; =ov00_02326AC8
	mov r5, r0, lsr #0x10
	mov r2, #0
	mov r0, r2
	mov r3, sb
	orr r5, r5, r1, lsl #16
	mvn ip, #0
_022CFC58:
	ldrb lr, [r3, #0x5a]
	cmp lr, #0
	cmpne r7, #0
	beq _022CFC8C
	ldr r1, [r3, #0x54]
	cmp r7, r1
	bne _022CFC8C
	cmp r6, #0
	beq _022CFC8C
	ldrh r1, [r3, #0x58]
	cmp r6, r1
	moveq sb, r3
	beq _022CFCC8
_022CFC8C:
	cmp r2, ip
	beq _022CFCB8
	cmp lr, #0
	moveq r2, ip
	moveq sb, r3
	beq _022CFCB8
	ldr r1, [r3, #0x50]
	sub r1, r5, r1
	cmp r1, r2
	movhi r2, r1
	movhi sb, r3
_022CFCB8:
	add r0, r0, #1
	cmp r0, #4
	add r3, r3, #0x5c
	blt _022CFC58
_022CFCC8:
	mov r1, sb
	add r0, r8, #0x74
	mov r2, #0x20
	bl MI_CpuCopy8
	mov r0, r8
	add r1, sb, #0x20
	mov r2, #0x30
	bl MI_CpuCopy8
	str r5, [sb, #0x50]
	mov r0, #1
	strb r0, [sb, #0x5a]
	str r7, [sb, #0x54]
	mov r0, r4
	strh r6, [sb, #0x58]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022CFD08: .word ov00_02326AC8
	arm_func_end cache_session

	arm_func_start purge_session
purge_session: ; 0x022CFD0C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	bl OS_DisableInterrupts
	ldr r7, _022CFD70 ; =ov00_02326AC8
	mov r6, r0
	mov r5, #0
	mov r4, #0x20
_022CFD28:
	ldrb r0, [r7, #0x5a]
	cmp r0, #0
	beq _022CFD54
	mov r0, r7
	mov r2, r4
	add r1, r8, #0x74
	bl memcmp
	cmp r0, #0
	moveq r0, #0
	streqb r0, [r7, #0x5a]
	beq _022CFD64
_022CFD54:
	add r5, r5, #1
	cmp r5, #4
	add r7, r7, #0x5c
	blt _022CFD28
_022CFD64:
	mov r0, r6
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022CFD70: .word ov00_02326AC8
	arm_func_end purge_session

	arm_func_start date2sec
date2sec: ; 0x022CFD74
	stmdb sp!, {lr}
	sub sp, sp, #0x1c
	add r0, sp, #0xc
	bl RTC_GetDate
	add r0, sp, #0
	bl RTC_GetTime
	add r0, sp, #0xc
	add r1, sp, #0
	bl RTC_ConvertDateTimeToSecond
	ldr r1, _022CFDA8 ; =0x386D4380
	add r0, r0, r1
	add sp, sp, #0x1c
	ldmia sp!, {pc}
	.align 2, 0
_022CFDA8: .word 0x386D4380
	arm_func_end date2sec

	arm_func_start Cps_GetSslLowThreadPriority
Cps_GetSslLowThreadPriority: ; 0x022CFDAC
	ldr r0, _022CFDB8 ; =ov00_023188CC
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022CFDB8: .word ov00_023188CC
	arm_func_end Cps_GetSslLowThreadPriority

	arm_func_start Cps_SetSslLowThreadPriority
Cps_SetSslLowThreadPriority: ; 0x022CFDBC
	ldr r1, _022CFDC8 ; =ov00_023188CC
	str r0, [r1, #4]
	bx lr
	.align 2, 0
_022CFDC8: .word ov00_023188CC
	arm_func_end Cps_SetSslLowThreadPriority

	arm_func_start enter_computebound
enter_computebound: ; 0x022CFDCC
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022CFE10 ; =ov00_023188CC
	ldr r0, [r0, #4]
	cmp r0, #0x20
	mvnhs r0, #0
	ldmhsia sp!, {r3, r4, r5, pc}
	ldr r0, _022CFE14 ; =OSi_ThreadInfo
	ldr r5, [r0, #4]
	mov r0, r5
	bl OS_GetThreadPriority
	ldr r1, _022CFE10 ; =ov00_023188CC
	mov r4, r0
	ldr r1, [r1, #4]
	mov r0, r5
	bl OS_SetThreadPriority
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CFE10: .word ov00_023188CC
_022CFE14: .word OSi_ThreadInfo
	arm_func_end enter_computebound

	arm_func_start exit_computebound
exit_computebound: ; 0x022CFE18
	stmdb sp!, {r3, lr}
	mov r1, r0
	cmp r1, #0x20
	ldmhsia sp!, {r3, pc}
	ldr r0, _022CFE38 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	bl OS_SetThreadPriority
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CFE38: .word OSi_ThreadInfo
	arm_func_end exit_computebound

	arm_func_start Cps_SetRootCa
Cps_SetRootCa: ; 0x022CFE3C
	ldr r2, _022CFE60 ; =OSi_ThreadInfo
	ldr r2, [r2, #4]
	ldr r2, [r2, #0xa4]
	cmp r2, #0
	ldrne r2, [r2, #0xc]
	cmpne r2, #0
	strne r0, [r2, #0x814]
	strne r1, [r2, #0x818]
	bx lr
	.align 2, 0
_022CFE60: .word OSi_ThreadInfo
	arm_func_end Cps_SetRootCa

	arm_func_start Get_RootCA
Get_RootCA: ; 0x022CFE64
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r6, [r0, #0x818]
	mov r8, r1
	cmp r6, #0
	mov r4, #0
	ble _022CFEA8
	ldr r5, [r0, #0x814]
_022CFE80:
	ldr r7, [r5, r4, lsl #2]
	mov r1, r8
	ldr r0, [r7]
	bl strcmp
	cmp r0, #0
	moveq r0, r7
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	add r4, r4, #1
	cmp r4, r6
	blt _022CFE80
_022CFEA8:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Get_RootCA

	arm_func_start cert_item_len
cert_item_len: ; 0x022CFEB0
	ldr r1, [r0]
	ldrb r2, [r1]
	add r3, r1, #1
	tst r2, #0x80
	beq _022CFEF4
	ands r1, r2, #0x7f
	sub ip, r1, #1
	mov r2, #0
	beq _022CFEF4
_022CFED4:
	tst r2, #0xff000000
	mvnne r0, #0
	bxne lr
	ldrb r1, [r3], #1
	cmp ip, #0
	sub ip, ip, #1
	add r2, r1, r2, lsl #8
	bne _022CFED4
_022CFEF4:
	str r3, [r0]
	mov r0, r2
	bx lr
	arm_func_end cert_item_len

	arm_func_start make_dn
make_dn: ; 0x022CFF00
	ldrsb r3, [r0]
	mov ip, r0
	cmp r3, #0
	beq _022CFF48
_022CFF10:
	ldrsb r3, [r0, #1]!
	cmp r3, #0
	bne _022CFF10
	sub r3, r0, ip
	cmp r3, #0xff
	bxge lr
	mov r3, #0x2c
	strb r3, [r0]
	mov r3, #0x20
	strb r3, [r0, #1]
	add r0, r0, #2
	b _022CFF48
_022CFF40:
	ldrsb r3, [r1], #1
	strb r3, [r0], #1
_022CFF48:
	cmp r2, #0
	sub r2, r2, #1
	beq _022CFF60
	sub r3, r0, ip
	cmp r3, #0xff
	blt _022CFF40
_022CFF60:
	mov r1, #0
	strb r1, [r0]
	bx lr
	arm_func_end make_dn

	arm_func_start parse_time
parse_time: ; 0x022CFF6C
	stmdb sp!, {r4, lr}
	ldrb ip, [r0, #1]
	ldrb r3, [r0], #2
	mov r2, #0xa
	cmp r1, #0x17
	mla r1, r3, r2, ip
	sub lr, r1, #0x210
	bne _022CFFA0
	cmp lr, #0x32
	addlo r4, lr, #0x7d0
	addhs r1, lr, #0x36c
	addhs r4, r1, #0x400
	b _022CFFB8
_022CFFA0:
	ldrb ip, [r0, #1]
	ldrb r3, [r0], #2
	mov r1, #0x64
	mla r2, r3, r2, ip
	sub r2, r2, #0x210
	mla r4, lr, r1, r2
_022CFFB8:
	ldrb ip, [r0, #1]
	ldrb r3, [r0]
	mov r1, #0xa
	ldrb r2, [r0, #3]
	ldrb r0, [r0, #2]
	mla ip, r3, r1, ip
	mla r1, r0, r1, r2
	sub r0, ip, #0x210
	mov r0, r0, lsl #8
	add r2, r0, r4, lsl #16
	sub r0, r1, #0x210
	add r0, r2, r0
	ldmia sp!, {r4, pc}
	arm_func_end parse_time

	arm_func_start cert_item
cert_item: ; 0x022CFFEC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov fp, r1
	ldr r1, [fp]
	mov sb, r0
	add r0, r1, #1
	str r0, [sp, #4]
	add r0, sp, #4
	mov r7, r2
	mov r6, r3
	ldr r8, [sp, #0x30]
	ldrb r5, [r1]
	bl cert_item_len
	movs r4, r0
	bmi _022D0030
	cmp r4, #0x7d0
	ble _022D003C
_022D0030:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D003C:
	and r1, r5, #0x1f
	cmp r1, #0x18
	addls pc, pc, r1, lsl #2
	b _022D0460
_022D004C: ; jump table
	b _022D0460 ; case 0
	b _022D0460 ; case 1
	b _022D00B0 ; case 2
	b _022D01A8 ; case 3
	b _022D0460 ; case 4
	b _022D0460 ; case 5
	b _022D0228 ; case 6
	b _022D0460 ; case 7
	b _022D0460 ; case 8
	b _022D0460 ; case 9
	b _022D0460 ; case 10
	b _022D0460 ; case 11
	b _022D02C0 ; case 12
	b _022D0460 ; case 13
	b _022D0460 ; case 14
	b _022D0460 ; case 15
	b _022D0390 ; case 16
	b _022D0410 ; case 17
	b _022D0460 ; case 18
	b _022D02C0 ; case 19
	b _022D02C0 ; case 20
	b _022D0460 ; case 21
	b _022D02C0 ; case 22
	b _022D0340 ; case 23
	b _022D0340 ; case 24
_022D00B0:
	ldrb r0, [sb, #0x5ad]
	cmp r0, #0
	beq _022D0198
	cmp r6, #0
	bne _022D0130
	ldr r0, [sp, #4]
	ldrb r1, [r0]
	cmp r1, #0
	bne _022D00EC
_022D00D4:
	add r0, r0, #1
	str r0, [sp, #4]
	ldrb r1, [r0]
	sub r4, r4, #1
	cmp r1, #0
	beq _022D00D4
_022D00EC:
	cmp r8, #0
	beq _022D0100
	cmp r8, #2
	beq _022D0120
	b _022D0198
_022D0100:
	cmp r4, #0x100
	bgt _022D0198
	add r1, sb, #0x94
	mov r2, r4
	add r1, r1, #0x400
	bl MI_CpuCopy8
	str r4, [sb, #0x594]
	b _022D0198
_022D0120:
	str r4, [sb, #0x484]
	ldr r0, [sp, #4]
	str r0, [sb, #0x488]
	b _022D0198
_022D0130:
	cmp r6, #1
	bne _022D0198
	ldr r0, [sp, #4]
	ldrb r1, [r0]
	cmp r1, #0
	bne _022D0160
_022D0148:
	add r0, r0, #1
	str r0, [sp, #4]
	ldrb r1, [r0]
	sub r4, r4, #1
	cmp r1, #0
	beq _022D0148
_022D0160:
	cmp r8, #0
	beq _022D017C
	cmp r8, #2
	streq r4, [sb, #0x48c]
	ldreq r0, [sp, #4]
	streq r0, [sb, #0x490]
	b _022D0198
_022D017C:
	cmp r4, #8
	bgt _022D0198
	add r1, sb, #0x198
	mov r2, r4
	add r1, r1, #0x400
	bl MI_CpuCopy8
	str r4, [sb, #0x5a0]
_022D0198:
	ldr r0, [sp, #4]
	add r0, r0, r4
	str r0, [sp, #4]
	b _022D04C4
_022D01A8:
	cmp r7, #1
	bne _022D01CC
	cmp r8, #2
	beq _022D01CC
	ldr r1, [sp, #4]
	sub r0, r4, #1
	add r1, r1, #1
	str r1, [sb, #0x5a4]
	str r0, [sb, #0x5a8]
_022D01CC:
	ldrb r0, [sb, #0x5ad]
	cmp r0, #0
	beq _022D0218
	ldr r0, [sp, #4]
	add r1, sp, #4
	add r0, r0, #1
	str r0, [sp, #4]
	mov r0, sb
	mov r2, r7
	mov r3, #0
	str r8, [sp]
	bl cert_item
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, #0
	strb r0, [sb, #0x5ad]
	b _022D04C4
_022D0218:
	ldr r0, [sp, #4]
	add r0, r0, r4
	str r0, [sp, #4]
	b _022D04C4
_022D0228:
	ldr r6, [sp, #4]
	ldr sl, _022D04D8 ; =ov00_023188D4
	mov r5, #0
_022D0234:
	ldr r7, [sl, r5, lsl #2]
	mov r0, r7
	bl strlen
	mov r2, r0
	mov r0, r6
	mov r1, r7
	bl memcmp
	cmp r0, #0
	bne _022D02A4
	cmp r5, #5
	addls pc, pc, r5, lsl #2
	b _022D02B0
_022D0264: ; jump table
	b _022D02B0 ; case 0
	b _022D027C ; case 1
	b _022D027C ; case 2
	b _022D028C ; case 3
	b _022D028C ; case 4
	b _022D0298 ; case 5
_022D027C:
	cmp r8, #0
	streq r5, [sb, #0x45c]
	strb r5, [sb, #0x5ad]
	b _022D02B0
_022D028C:
	cmp r8, #2
	strne r5, [sb, #0x458]
	b _022D02B0
_022D0298:
	cmp r8, #2
	strneb r5, [sb, #0x5ae]
	b _022D02B0
_022D02A4:
	add r5, r5, #1
	cmp r5, #6
	blt _022D0234
_022D02B0:
	ldr r0, [sp, #4]
	add r0, r0, r4
	str r0, [sp, #4]
	b _022D04C4
_022D02C0:
	cmp r8, #2
	beq _022D0328
	ldrb r0, [sb, #0x5ac]
	cmp r0, #0
	beq _022D0318
	ldr r1, [sp, #4]
	mov r2, r4
	add r0, sb, #0x6b0
	bl make_dn
	ldrb r0, [sb, #0x5ae]
	cmp r0, #5
	bne _022D0328
	cmp r4, #0x4f
	bgt _022D0328
	ldr r0, [sp, #4]
	mov r2, r4
	add r1, sb, #0x7b0
	bl MI_CpuCopy8
	add r0, sb, r4
	mov r1, #0
	strb r1, [r0, #0x7b0]
	b _022D0328
_022D0318:
	ldr r1, [sp, #4]
	mov r2, r4
	add r0, sb, #0x5b0
	bl make_dn
_022D0328:
	mov r0, #0
	strb r0, [sb, #0x5ae]
	ldr r0, [sp, #4]
	add r0, r0, r4
	str r0, [sp, #4]
	b _022D04C4
_022D0340:
	cmp r8, #2
	beq _022D0378
	ldr r0, [sp, #4]
	bl parse_time
	cmp r6, #0
	ldr r1, [sb, #0x80c]
	bne _022D036C
	cmp r1, r0
	movhs r0, #1
	strhsb r0, [sb, #0x5af]
	b _022D0378
_022D036C:
	cmp r1, r0
	movhi r0, #0
	strhib r0, [sb, #0x5af]
_022D0378:
	ldr r1, [sp, #4]
	mov r0, #1
	add r1, r1, r4
	str r1, [sp, #4]
	strb r0, [sb, #0x5ac]
	b _022D04C4
_022D0390:
	cmp r7, #0
	cmpeq r6, #0
	bne _022D03A8
	cmp r8, #2
	ldrne r0, [sp, #4]
	strne r0, [sb, #0x460]
_022D03A8:
	ldr r0, [sp, #4]
	mov r5, #0
	add sl, r0, r4
	cmp r0, sl
	bhs _022D03F8
	add r4, sp, #4
_022D03C0:
	mov r0, sb
	mov r1, r4
	mov r3, r5
	add r2, r7, #1
	str r8, [sp]
	bl cert_item
	cmp r0, #0
	add r5, r5, #1
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #4]
	cmp r0, sl
	blo _022D03C0
_022D03F8:
	cmp r7, #1
	cmpeq r6, #0
	bne _022D04C4
	cmp r8, #2
	strne r0, [sb, #0x464]
	b _022D04C4
_022D0410:
	ldr r0, [sp, #4]
	add r6, r0, r4
	cmp r0, r6
	bhs _022D04C4
	add r5, sp, #4
	mov r4, #0
_022D0428:
	mov r0, sb
	mov r1, r5
	mov r3, r4
	add r2, r7, #1
	str r8, [sp]
	bl cert_item
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #4]
	cmp r0, r6
	blo _022D0428
	b _022D04C4
_022D0460:
	cmp r5, #0xa0
	bne _022D04B8
	ldr r0, [sp, #4]
	add r6, r0, r4
	cmp r0, r6
	bhs _022D04C4
	add r5, sp, #4
	mov r4, #0
_022D0480:
	mov r0, sb
	mov r1, r5
	mov r3, r4
	add r2, r7, #1
	str r8, [sp]
	bl cert_item
	cmp r0, #0
	addne sp, sp, #8
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [sp, #4]
	cmp r0, r6
	blo _022D0480
	b _022D04C4
_022D04B8:
	ldr r0, [sp, #4]
	add r0, r0, r4
	str r0, [sp, #4]
_022D04C4:
	ldr r1, [sp, #4]
	mov r0, #0
	str r1, [fp]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D04D8: .word ov00_023188D4
	arm_func_end cert_item

	arm_func_start validate_signature
validate_signature: ; 0x022D04DC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #4
	mov r8, r0
	ldr r0, [r8, #0x5a4]
	mov r7, r1
	cmp r0, #0
	ldrne r0, [r8, #0x5a8]
	cmpne r0, #0
	ldrne r0, [r7, #0x10]
	cmpne r0, #0
	ldrne r0, [r7, #0xc]
	cmpne r0, #0
	ldrne r0, [r7, #8]
	cmpne r0, #0
	ldrne r0, [r7, #4]
	cmpne r0, #0
	addeq sp, sp, #4
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	mov r0, r0, lsl #1
	ldr r1, _022D067C ; =CPSiAlloc
	add r0, r0, r0, lsr #31
	mov r5, r0, asr #1
	ldr r1, [r1]
	mov r0, r5, lsl #3
	blx r1
	movs r4, r0
	addeq sp, sp, #4
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	add r6, r4, r5, lsl #1
	add sb, r6, r5, lsl #1
	ldr r1, [r8, #0x5a4]
	ldr r2, [r8, #0x5a8]
	mov r0, r6
	mov r3, r5
	add sl, sb, r5, lsl #1
	bl Cpsi_Big_From_Char
	ldr r1, [r7, #0x10]
	ldr r2, [r7, #0xc]
	mov r0, sb
	mov r3, r5
	bl Cpsi_Big_From_Char
	ldr r1, [r7, #8]
	ldr r2, [r7, #4]
	mov r0, sl
	mov r3, r5
	bl Cpsi_Big_From_Char
	bl enter_computebound
	mov r2, sb
	mov sb, r0
	mov r0, r4
	mov r1, r6
	mov r3, r5
	str sl, [sp]
	bl Cpsi_Big_Power
	mov r0, sb
	bl exit_computebound
	ldr r2, [r7, #4]
	mov r0, r6
	mov r1, r4
	mov r3, r5
	bl Cpsi_Char_From_Big
	ldrb r0, [r4, r5, lsl #1]
	mov r5, #0
	cmp r0, #0
	ldreqb r0, [r6, #1]
	cmpeq r0, #1
	movne r5, #2
	bne _022D0660
	ldr r3, [r7, #4]
	mov r2, #2
	cmp r3, #2
	ble _022D061C
_022D0604:
	ldrb r0, [r6, r2]
	cmp r0, #0xff
	bne _022D061C
	add r2, r2, #1
	cmp r2, r3
	blt _022D0604
_022D061C:
	add r1, r2, #1
	cmp r1, r3
	bge _022D065C
	ldrb r0, [r6, r2]
	cmp r0, #0
	ldreqb r0, [r6, r1]
	cmpeq r0, #0x30
	bne _022D065C
	ldr r2, [r8, #0x47c]
	add r0, r8, #0x68
	add r1, r6, r3
	add r0, r0, #0x400
	sub r1, r1, r2
	bl memcmp
	cmp r0, #0
	beq _022D0660
_022D065C:
	mov r5, #2
_022D0660:
	ldr r1, _022D0680 ; =CPSiFree
	mov r0, r4
	ldr r1, [r1]
	blx r1
	mov r0, r5
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022D067C: .word CPSiAlloc
_022D0680: .word CPSiFree
	arm_func_end validate_signature

	arm_func_start auth_cert
auth_cert: ; 0x022D0684
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r0, [r5, #0x5af]
	ldr r1, [r5, #0x45c]
	cmp r0, #0
	movne r4, #0
	moveq r4, #0x8000
	mvn r0, #0
	cmp r1, r0
	orreq r0, r4, #4
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x458]
	cmp r0, #3
	beq _022D06C8
	cmp r0, #4
	beq _022D0700
	b _022D0738
_022D06C8:
	add r0, r5, #0x3fc
	bl Cpsi_Md5_Init
	ldr r1, [r5, #0x460]
	ldr r2, [r5, #0x464]
	add r0, r5, #0x3fc
	sub r2, r2, r1
	bl Cpsi_Md5_Calc
	add r1, r5, #0x68
	add r0, r5, #0x3fc
	add r1, r1, #0x400
	bl Cpsi_Md5_Result
	mov r0, #0x10
	str r0, [r5, #0x47c]
	b _022D0740
_022D0700:
	add r0, r5, #0x348
	bl Cpsi_Sha1_Init
	ldr r1, [r5, #0x460]
	ldr r2, [r5, #0x464]
	add r0, r5, #0x348
	sub r2, r2, r1
	bl Cpsi_Sha1_Calc
	add r1, r5, #0x68
	add r0, r5, #0x348
	add r1, r1, #0x400
	bl Cpsi_Sha1_Result
	mov r0, #0x14
	str r0, [r5, #0x47c]
	b _022D0740
_022D0738:
	orr r0, r4, #3
	ldmia sp!, {r3, r4, r5, pc}
_022D0740:
	mov r0, r5
	add r1, r5, #0x5b0
	bl Get_RootCA
	movs r1, r0
	orreq r0, r4, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl validate_signature
	orr r0, r4, r0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end auth_cert

	arm_func_start chars_till_end
chars_till_end: ; 0x022D0768
	mov r2, r0
	b _022D0774
_022D0770:
	add r0, r0, #1
_022D0774:
	ldrsb r1, [r0]
	cmp r1, #0x2e
	cmpne r1, #0
	bne _022D0770
	sub r0, r0, r2
	bx lr
	arm_func_end chars_till_end

	arm_func_start compare_fqdn
compare_fqdn: ; 0x022D078C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	b _022D07A8
_022D079C:
	cmp r1, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
_022D07A8:
	ldrsb r0, [r5], #1
	ldrsb r1, [r6], #1
	cmp r1, r0
	beq _022D079C
	cmp r0, #0x2a
	movne r0, #1
	ldmneia sp!, {r4, r5, r6, pc}
	sub r6, r6, #1
	mov r0, r6
	bl chars_till_end
	mov r4, r0
	mov r0, r5
	bl chars_till_end
	cmp r0, r4
	movgt r0, #1
	ldmgtia sp!, {r4, r5, r6, pc}
	sub r0, r4, r0
	add r6, r6, r0
	b _022D07A8
	arm_func_end compare_fqdn

	arm_func_start ov00_022D07F4
ov00_022D07F4: ; 0x022D07F4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ov00_022D07F4

	arm_func_start rcv_certificate
rcv_certificate: ; 0x022D07F8
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	ldr r1, [sp, #0x44]
	mov sl, r0
	ldrb r4, [r1, #2]
	ldrb r3, [r1]
	ldrb r2, [r1, #1]
	add r0, r1, #3
	mvn r1, #0
	str r0, [sp, #0x44]
	add r2, r2, r3, lsl #8
	add r0, sp, #8
	str r1, [sl, #0x45c]
	add r8, r4, r2, lsl #8
	bl RTC_GetDate
	mov r6, #0
	ldr r1, [sp, #8]
	ldr r0, [sp, #0xc]
	add r1, r1, #0x7d0
	mov r0, r0, lsl #8
	ldr r2, [sp, #0x10]
	add r0, r0, r1, lsl #16
	add r0, r2, r0
	str r0, [sl, #0x80c]
	strb r6, [sl, #0x6b0]
	str r6, [sl, #0x5a0]
	mov sb, r6
	str r6, [sl, #0x594]
	mov fp, #2
	mvn r5, #0
	mov r4, r6
_022D0878:
	ldr r1, [sp, #0x44]
	mov r0, sl
	ldrb r2, [r1, #2]
	ldrb ip, [r1]
	ldrb r3, [r1, #1]
	add r7, r1, #3
	add r1, sp, #0x44
	str r7, [sp, #0x44]
	str r5, [sl, #0x458]
	strb r4, [sl, #0x5ad]
	strb r4, [sl, #0x5ac]
	strb r4, [sl, #0x5af]
	strb r4, [sl, #0x6b0]
	strb r4, [sl, #0x5b0]
	strb r4, [sl, #0x7b0]
	add r3, r3, ip, lsl #8
	ldr r7, [sp, #0x44]
	add r3, r2, r3, lsl #8
	add r2, r3, #3
	str r7, [sl, #0x804]
	str r3, [sl, #0x808]
	sub r8, r8, r2
	mov r2, r4
	mov r3, r4
	str r6, [sp]
	bl cert_item
	cmp r0, #0
	bne _022D0900
	ldr r0, [sl, #0x594]
	cmp r0, #0x33
	blo _022D0900
	ldr r0, [sl, #0x5a0]
	cmp r0, #0
	bne _022D0918
_022D0900:
	mov r0, #9
	add sp, sp, #0x18
	strb r0, [sl, #0x455]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
_022D0918:
	mov r0, sl
	bl auth_cert
	mov r7, r0
	cmp sb, #0
	bne _022D0948
	ldr r0, [sl, #0x800]
	cmp r0, #0
	beq _022D0948
	add r1, sl, #0x7b0
	bl compare_fqdn
	cmp r0, #0
	orrne r7, r7, #0x4000
_022D0948:
	and r6, r7, #0xff
	cmp r6, #1
	bne _022D09B8
	cmp r8, #0
	beq _022D09B8
	ldr r1, [sp, #0x44]
	mov r2, #0
	add r1, r1, #3
	str r1, [sp, #4]
	mov r1, #0
	strb r1, [sl, #0x5ad]
	mov r0, sl
	add r1, sp, #4
	mov r3, r2
	str fp, [sp]
	bl cert_item
	cmp r0, #0
	movne r0, #9
	addne sp, sp, #0x18
	strneb r0, [sl, #0x455]
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	addne sp, sp, #0x10
	bxne lr
	mov r0, sl
	add r1, sl, #0x480
	bl validate_signature
	bic r1, r7, #0xff
	orr r7, r1, r0
_022D09B8:
	ldr r3, [sl, #0x810]
	cmp r3, #0
	beq _022D09D8
	mov r0, r7
	mov r1, sl
	mov r2, sb
	blx r3
	mov r7, r0
_022D09D8:
	cmp r6, #0
	add sb, sb, #1
	beq _022D09F8
	cmp r7, #0
	bne _022D09F8
	cmp r8, #0
	movne r6, #1
	bne _022D0878
_022D09F8:
	cmp r7, #0
	moveq r0, #3
	streqb r0, [sl, #0x455]
	movne r0, #9
	strneb r0, [sl, #0x455]
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	add sp, sp, #0x10
	bx lr
	arm_func_end rcv_certificate

	arm_func_start rcv_server_hello
rcv_server_hello: ; 0x022D0A1C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	mov r5, r1
	add r0, r5, #2
	add r1, r6, #0x54
	mov r2, #0x20
	bl MI_CpuCopy8
	ldrb r7, [r6, #0x30]
	ldrb r4, [r5, #0x22]
	add r5, r5, #0x23
	cmp r7, #0
	beq _022D0A74
	cmp r4, #0x20
	bne _022D0A74
	mov r1, r5
	add r0, r6, #0x74
	mov r2, #0x20
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	streqb r0, [r6, #0x31]
	beq _022D0AB0
_022D0A74:
	cmp r7, #0
	beq _022D0A84
	mov r0, r6
	bl purge_session
_022D0A84:
	cmp r4, #0
	moveq r0, #0
	beq _022D0AA4
	mov r0, r5
	add r1, r6, #0x74
	mov r2, #0x20
	bl MI_CpuCopy8
	mov r0, #1
_022D0AA4:
	strb r0, [r6, #0x30]
	mov r0, #0
	strb r0, [r6, #0x31]
_022D0AB0:
	add r0, r5, r4
	ldrb r2, [r5, r4]
	ldrb r1, [r0, #1]
	mov r0, #2
	add r1, r1, r2, lsl #8
	strh r1, [r6, #0x32]
	strb r0, [r6, #0x455]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end rcv_server_hello

	arm_func_start has_method
has_method: ; 0x022D0AD0
	stmdb sp!, {r4, lr}
	cmp r1, #0
	mov r4, #0
	ble _022D0B14
_022D0AE0:
	ldrb lr, [r0]
	ldrb ip, [r0, #1]
	cmp r2, #3
	add lr, ip, lr, lsl #8
	ldreqb ip, [r0, #2]
	addeq lr, ip, lr, lsl #8
	cmp lr, r3
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
	add r4, r4, #1
	cmp r4, r1
	add r0, r0, r2
	blt _022D0AE0
_022D0B14:
	mov r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end has_method

	arm_func_start select_method
select_method: ; 0x022D0B1C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022D0B78 ; =ov00_023188CC
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, #0
_022D0B34:
	mov r0, r5, lsl #1
	ldrh r3, [r4, r0]
	mov r0, r8
	mov r1, r7
	mov r2, r6
	bl has_method
	cmp r0, #0
	beq _022D0B64
	ldr r0, _022D0B78 ; =ov00_023188CC
	mov r1, r5, lsl #1
	ldrh r0, [r0, r1]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022D0B64:
	add r5, r5, #1
	cmp r5, #2
	blo _022D0B34
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022D0B78: .word ov00_023188CC
	arm_func_end select_method

	arm_func_start version_ok
version_ok: ; 0x022D0B7C
	cmp r0, #3
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end version_ok

	arm_func_start client_hello_v2
client_hello_v2: ; 0x022D0B8C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r1
	mov r7, r0
	ldrb r0, [r6]
	ldrb r1, [r6, #1]
	bl version_ok
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r2, [r6, #2]
	ldrb r1, [r6, #3]
	ldr r3, _022D0C50 ; =0x55555556
	add r0, r6, #8
	add r4, r1, r2, lsl #8
	smull r2, r1, r3, r4
	add r1, r1, r4, lsr #31
	mov r2, #3
	bl select_method
	mov r0, r0, lsl #0x10
	movs r0, r0, lsr #0x10
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	strh r0, [r7, #0x32]
	ldrb r5, [r6, #4]
	ldrb r3, [r6, #5]
	ldrb r2, [r6, #6]
	ldrb r0, [r6, #7]
	mov r1, #0
	add r3, r3, r5, lsl #8
	add r5, r0, r2, lsl #8
	add r0, r4, #8
	strb r1, [r7, #0x30]
	cmp r5, #0x20
	add r4, r0, r3
	blt _022D0C24
	add r0, r6, r4
	add r1, r7, #0x34
	mov r2, #0x20
	bl MI_CpuCopy8
	b _022D0C44
_022D0C24:
	add r0, r7, #0x34
	rsb r2, r5, #0x20
	bl MI_CpuFill8
	add r1, r7, #0x54
	mov r2, r5
	add r0, r6, r4
	sub r1, r1, r5
	bl MI_CpuCopy8
_022D0C44:
	mov r0, #1
	strb r0, [r7, #0x455]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022D0C50: .word 0x55555556
	arm_func_end client_hello_v2

	arm_func_start client_hello
client_hello: ; 0x022D0C54
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r4, r0
	ldrb r0, [r6]
	ldrb r1, [r6, #1]
	bl version_ok
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r0, r6, #2
	add r1, r4, #0x34
	mov r2, #0x20
	bl MI_CpuCopy8
	ldrb r5, [r6, #0x22]
	add r6, r6, #0x23
	cmp r5, #0x20
	movne r0, #0
	strneb r0, [r4, #0x30]
	bne _022D0CB4
	mov r0, r6
	add r1, r4, #0x74
	mov r2, #0x20
	bl MI_CpuCopy8
	mov r0, r4
	bl find_session_from_id
_022D0CB4:
	add r0, r6, r5
	ldrb r1, [r0, #1]
	ldrb r3, [r6, r5]
	add r0, r0, #2
	mov r2, #2
	add r1, r1, r3, lsl #8
	add r1, r1, r1, lsr #31
	mov r1, r1, asr #1
	bl select_method
	mov r0, r0, lsl #0x10
	movs r0, r0, lsr #0x10
	strh r0, [r4, #0x32]
	movne r0, #1
	strneb r0, [r4, #0x455]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end client_hello

	arm_func_start decrypt_premaster_secret
decrypt_premaster_secret: ; 0x022D0CF0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x18
	movs sl, r2
	str r0, [sp, #8]
	ldrne r0, [sl]
	mov fp, r1
	cmpne r0, #0
	addeq sp, sp, #0x18
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, r0, lsl #1
	add r0, r0, r0, lsr #31
	mov r0, r0, asr #1
	add r4, r0, #1
	mov r0, #0x14
	mul r0, r4, r0
	ldr r1, _022D0F28 ; =CPSiAlloc
	ldr r1, [r1]
	blx r1
	movs r5, r0
	addeq sp, sp, #0x18
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r6, r5, r4, lsl #1
	add r7, r6, r4, lsl #1
	add r1, r7, r4, lsl #1
	str r1, [sp, #0x10]
	add r1, r1, r4, lsl #1
	add r8, r1, r4, lsl #1
	str r1, [sp, #0xc]
	ldr r2, [sl]
	add sb, r8, r4, lsl #1
	mov r1, fp
	mov r3, r4
	add fp, sb, r4, lsl #1
	bl Cpsi_Big_From_Char
	ldr r1, [sl, #0x1c]
	ldr r2, [sl, #0x18]
	mov r0, r6
	mov r3, r4
	bl Cpsi_Big_From_Char
	ldr r1, [sl, #0xc]
	ldr r2, [sl, #8]
	mov r0, r8
	mov r3, r4
	bl Cpsi_Big_From_Char
	bl enter_computebound
	str r0, [sp, #0x14]
	ldr r0, [sp, #0x10]
	str r8, [sp]
	mov r1, r5
	mov r2, r6
	mov r3, r4
	bl Cpsi_Big_Montpower
	ldr r1, [sl, #0x24]
	ldr r2, [sl, #0x20]
	mov r0, r6
	mov r3, r4
	bl Cpsi_Big_From_Char
	ldr r1, [sl, #0x14]
	ldr r2, [sl, #0x10]
	mov r0, r8
	mov r3, r4
	bl Cpsi_Big_From_Char
	ldr r0, [sp, #0xc]
	mov r1, r5
	mov r2, r6
	mov r3, r4
	str r8, [sp]
	bl Cpsi_Big_Montpower
	ldr r0, [sp, #0x14]
	bl exit_computebound
	ldr r1, [sp, #0x10]
	ldr r2, [sp, #0xc]
	mov r0, r5
	mov r3, r4
	bl Cpsi_Big_Sub
	ldr r1, [sl, #0x2c]
	ldr r2, [sl, #0x28]
	mov r0, r6
	mov r3, r4
	bl Cpsi_Big_From_Char
	mov r0, r7
	mov r1, r5
	mov r2, r6
	mov r3, r4
	bl Cpsi_Big_Mult
	ldr r1, [sl, #0x14]
	ldr r2, [sl, #0x10]
	mov r0, r6
	mov r3, r4
	bl Cpsi_Big_From_Char
	mov r0, r5
	mov r1, r7
	mov r2, r6
	mov r3, r4
	bl Cpsi_Big_Mult
	ldr r2, [sp, #0xc]
	mov r0, r7
	mov r1, r5
	mov r3, r4
	bl Cpsi_Big_Add
	ldr r1, [sl, #4]
	ldr r2, [sl]
	mov r0, r6
	mov r3, r4
	bl Cpsi_Big_From_Char
	mov r0, r7
	mov r1, r4
	bl Cpsi_Big_Sign
	cmp r0, #0
	bge _022D0EE4
	mov r0, r7
	mov r1, r4
	bl Cpsi_Big_Negate
	mov r1, r7
	mov r2, r6
	mov r3, sb
	mov r0, #0
	stmia sp, {r4, fp}
	bl Cpsi_Big_Div
	mov r0, sb
	mov r1, r6
	mov r2, sb
	mov r3, r4
	bl Cpsi_Big_Sub
	b _022D0EFC
_022D0EE4:
	mov r1, r7
	mov r2, r6
	mov r3, sb
	mov r0, #0
	stmia sp, {r4, fp}
	bl Cpsi_Big_Div
_022D0EFC:
	ldr r0, [sp, #8]
	mov r1, sb
	mov r3, r4
	mov r2, #0x30
	bl Cpsi_Char_From_Big
	ldr r1, _022D0F2C ; =CPSiFree
	mov r0, r5
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D0F28: .word CPSiAlloc
_022D0F2C: .word CPSiFree
	arm_func_end decrypt_premaster_secret

	arm_func_start create_ms_sub
create_ms_sub: ; 0x022D0F30
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x14
	mov r4, r2
	mov r6, r0
	mov r5, r1
	add r0, r4, #0x348
	bl Cpsi_Sha1_Init
	mov r0, r5
	bl strlen
	mov r2, r0
	mov r1, r5
	add r0, r4, #0x348
	bl Cpsi_Sha1_Calc
	add r0, r4, #0x348
	mov r1, r4
	mov r2, #0x30
	bl Cpsi_Sha1_Calc
	add r0, r4, #0x348
	add r1, r4, #0x34
	mov r2, #0x40
	bl Cpsi_Sha1_Calc
	add r0, r4, #0x348
	add r1, sp, #0
	bl Cpsi_Sha1_Result
	add r0, r4, #0x3fc
	bl Cpsi_Md5_Init
	add r0, r4, #0x3fc
	mov r1, r4
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r4, #0x3fc
	add r1, sp, #0
	mov r2, #0x14
	bl Cpsi_Md5_Calc
	add r0, r4, #0x3fc
	mov r1, r6
	bl Cpsi_Md5_Result
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end create_ms_sub

	arm_func_start create_master_secret
create_master_secret: ; 0x022D0FCC
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x30
	mov r4, r0
	ldr r1, _022D1020 ; =ov00_02318918
	add r0, sp, #0
	mov r2, r4
	bl create_ms_sub
	ldr r1, _022D1024 ; =ov00_0231891C
	add r0, sp, #0x10
	mov r2, r4
	bl create_ms_sub
	ldr r1, _022D1028 ; =ov00_02318920
	add r0, sp, #0x20
	mov r2, r4
	bl create_ms_sub
	add r0, sp, #0
	mov r1, r4
	mov r2, #0x30
	bl MI_CpuCopy8
	add sp, sp, #0x30
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D1020: .word ov00_02318918
_022D1024: .word ov00_0231891C
_022D1028: .word ov00_02318920
	arm_func_end create_master_secret

	arm_func_start create_key_block
create_key_block: ; 0x022D102C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x24
	mov sl, r0
	ldrh r0, [sl, #0x32]
	cmp r0, #4
	beq _022D1050
	cmp r0, #5
	beq _022D1064
	b _022D1078
_022D1050:
	mov r0, #0x10
	str r0, [sp, #4]
	str r0, [sp]
	mov r2, #0
	b _022D1078
_022D1064:
	mov r0, #0x14
	str r0, [sp, #4]
	mov r0, #0x10
	str r0, [sp]
	mov r2, #0
_022D1078:
	ldr r1, [sp, #4]
	ldr r0, [sp]
	mov r7, #0
	add r0, r1, r0
	add r0, r2, r0
	mov fp, r0, lsl #1
	cmp fp, #0
	ble _022D116C
	add r0, sl, #0x74
	mov sb, r7
	str r0, [sp, #8]
	add r5, sp, #0xc
	mov r4, #1
_022D10AC:
	add r0, sl, #0x348
	bl Cpsi_Sha1_Init
	add r0, r7, #0x41
	add r6, r7, #1
	strb r0, [sp, #0xc]
	mov r8, #0
	cmp r6, #0
	ble _022D10E8
_022D10CC:
	add r0, sl, #0x348
	mov r1, r5
	mov r2, r4
	bl Cpsi_Sha1_Calc
	add r8, r8, #1
	cmp r8, r6
	blt _022D10CC
_022D10E8:
	add r0, sl, #0x348
	mov r1, sl
	mov r2, #0x30
	bl Cpsi_Sha1_Calc
	add r0, sl, #0x348
	add r1, sl, #0x54
	mov r2, #0x20
	bl Cpsi_Sha1_Calc
	add r0, sl, #0x348
	add r1, sl, #0x34
	mov r2, #0x20
	bl Cpsi_Sha1_Calc
	add r0, sl, #0x348
	add r1, sp, #0xd
	bl Cpsi_Sha1_Result
	add r0, sl, #0x3fc
	bl Cpsi_Md5_Init
	add r0, sl, #0x3fc
	mov r1, sl
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, sl, #0x3fc
	add r1, sp, #0xd
	mov r2, #0x14
	bl Cpsi_Md5_Calc
	ldr r1, [sp, #8]
	add r0, sl, #0x3fc
	add r1, r1, sb
	bl Cpsi_Md5_Result
	add sb, sb, #0x10
	cmp sb, fp
	add r7, r7, #1
	blt _022D10AC
_022D116C:
	ldrb r0, [sl, #0x454]
	add r3, sl, #0x74
	cmp r0, #0
	beq _022D11A8
	ldr r0, [sp, #4]
	str r3, [sl, #0x1d4]
	add r2, r3, r0
	add r1, r2, r0
	add r0, r3, r0, lsl #1
	str r0, [sl, #0x1d8]
	ldr r0, [sp]
	str r2, [sl, #0xbc]
	add r0, r1, r0
	str r0, [sl, #0xc0]
	b _022D11D0
_022D11A8:
	ldr r0, [sp, #4]
	str r3, [sl, #0xbc]
	add r2, r3, r0
	add r1, r2, r0
	add r0, r3, r0, lsl #1
	str r0, [sl, #0xc0]
	ldr r0, [sp]
	str r2, [sl, #0x1d4]
	add r0, r1, r0
	str r0, [sl, #0x1d8]
_022D11D0:
	ldr r1, [sl, #0x1d8]
	add r0, sl, #0x1e0
	mov r2, #0x10
	bl Cpsi_Rc4_Init
	ldr r1, [sl, #0xc0]
	add r0, sl, #0xc8
	mov r2, #0x10
	bl Cpsi_Rc4_Init
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end create_key_block

	arm_func_start rcv_client_key_exchange
rcv_client_key_exchange: ; 0x022D11F8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r2, [r4, #0x81c]
	bl decrypt_premaster_secret
	mov r0, r4
	bl create_master_secret
	mov r1, #0
	mov r0, r4
	mov r2, r1
	bl cache_session
	mov r0, r4
	bl create_key_block
	mov r0, #5
	strb r0, [r4, #0x455]
	ldmia sp!, {r4, pc}
	arm_func_end rcv_client_key_exchange

	arm_func_start finished_md5
finished_md5: ; 0x022D1234
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x30
	mov r5, r0
	ldrb r0, [r5, #0x454]
	mov r4, r1
	teq r0, r2
	mov r2, #4
	beq _022D1264
	ldr r1, _022D1308 ; =ov00_02318924
	add r0, r5, #0x3a4
	bl Cpsi_Md5_Calc
	b _022D1270
_022D1264:
	ldr r1, _022D130C ; =ov00_0231892C
	add r0, r5, #0x3a4
	bl Cpsi_Md5_Calc
_022D1270:
	mov r1, r5
	add r0, r5, #0x3a4
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x3a4
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	mov r1, r4
	add r0, r5, #0x3a4
	bl Cpsi_Md5_Result
	add r0, r5, #0x3a4
	bl Cpsi_Md5_Init
	add r0, r5, #0x3a4
	mov r1, r5
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r5, #0x3a4
	add r1, sp, #0
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3a4
	mov r1, r4
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3a4
	mov r1, r4
	bl Cpsi_Md5_Result
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D1308: .word ov00_02318924
_022D130C: .word ov00_0231892C
	arm_func_end finished_md5

	arm_func_start finished_sha1
finished_sha1: ; 0x022D1310
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x28
	mov r5, r0
	ldrb r0, [r5, #0x454]
	mov r4, r1
	teq r0, r2
	mov r2, #4
	beq _022D1340
	ldr r1, _022D13E4 ; =ov00_02318924
	add r0, r5, #0x2ec
	bl Cpsi_Sha1_Calc
	b _022D134C
_022D1340:
	ldr r1, _022D13E8 ; =ov00_0231892C
	add r0, r5, #0x2ec
	bl Cpsi_Sha1_Calc
_022D134C:
	mov r1, r5
	add r0, r5, #0x2ec
	mov r2, #0x30
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x2ec
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	mov r1, r4
	add r0, r5, #0x2ec
	bl Cpsi_Sha1_Result
	add r0, r5, #0x2ec
	bl Cpsi_Sha1_Init
	add r0, r5, #0x2ec
	mov r1, r5
	mov r2, #0x30
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r5, #0x2ec
	add r1, sp, #0
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x2ec
	mov r1, r4
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x2ec
	mov r1, r4
	bl Cpsi_Sha1_Result
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D13E4: .word ov00_02318924
_022D13E8: .word ov00_0231892C
	arm_func_end finished_sha1

	arm_func_start rcv_finished
rcv_finished: ; 0x022D13EC
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x14
	mov r5, r0
	mov r4, r1
	add r0, r5, #0x3a4
	add r1, r5, #0x3fc
	mov r2, #0x58
	bl MI_CpuCopy8
	add r1, sp, #0
	mov r0, r5
	mov r2, #1
	bl finished_md5
	add r0, r5, #0x3fc
	add r1, r5, #0x3a4
	mov r2, #0x58
	bl MI_CpuCopy8
	add r1, sp, #0
	mov r0, r4
	mov r2, #0x10
	bl memcmp
	cmp r0, #0
	movne r0, #9
	addne sp, sp, #0x14
	strneb r0, [r5, #0x455]
	ldmneia sp!, {r4, r5, pc}
	add r0, r5, #0x2ec
	add r1, r5, #0x348
	mov r2, #0x5c
	bl MI_CpuCopy8
	add r1, sp, #0
	mov r0, r5
	mov r2, #1
	bl finished_sha1
	add r0, r5, #0x348
	add r1, r5, #0x2ec
	mov r2, #0x5c
	bl MI_CpuCopy8
	add r1, sp, #0
	add r0, r4, #0x10
	mov r2, #0x14
	bl memcmp
	cmp r0, #0
	movne r0, #9
	strneb r0, [r5, #0x455]
	moveq r0, #6
	streqb r0, [r5, #0x455]
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, pc}
	arm_func_end rcv_finished

	arm_func_start add1_be8
add1_be8: ; 0x022D14AC
	mov r2, #8
_022D14B0:
	ldrb r1, [r0, #-1]!
	add r1, r1, #1
	ands r1, r1, #0xff
	strb r1, [r0]
	bxne lr
	subs r2, r2, #1
	bne _022D14B0
	bx lr
	arm_func_end add1_be8

	arm_func_start decrypt
decrypt: ; 0x022D14D0
	stmdb sp!, {r4, lr}
	add r0, r0, #0x1e0
	mov r4, r2
	bl Cpsi_Rc4_Crypt
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end decrypt

	arm_func_start make_plaintext
make_plaintext: ; 0x022D14E8
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldrb r3, [r6, #3]
	ldrb r2, [r6, #4]
	mov r7, r0
	add r1, r6, #5
	add r2, r2, r3, lsl #8
	bl decrypt
	ldrh r1, [r7, #0x32]
	mov r4, r0
	cmp r1, #4
	beq _022D1528
	cmp r1, #5
	beq _022D1608
	b _022D16E4
_022D1528:
	sub r4, r4, #0x10
	mov r0, r4, asr #8
	strb r0, [r6, #3]
	strb r4, [r6, #4]
	add r0, r7, #0x3fc
	bl Cpsi_Md5_Init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x3fc
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r7, #0x3fc
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	add r1, r7, #0x2e4
	mov r2, #8
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	mov r1, r6
	mov r2, #1
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	add r1, r6, #3
	add r2, r4, #2
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	bl Cpsi_Md5_Result
	add r0, r7, #0x3fc
	bl Cpsi_Md5_Init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x3fc
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r7, #0x3fc
	add r1, sp, #0
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	bl Cpsi_Md5_Result
	mov r5, #0x10
	b _022D16E4
_022D1608:
	sub r4, r4, #0x14
	mov r0, r4, asr #8
	strb r0, [r6, #3]
	strb r4, [r6, #4]
	add r0, r7, #0x348
	bl Cpsi_Sha1_Init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x348
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r7, #0x348
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	add r1, r7, #0x2e4
	mov r2, #8
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	mov r1, r6
	mov r2, #1
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	add r1, r6, #3
	add r2, r4, #2
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	bl Cpsi_Sha1_Result
	add r0, r7, #0x348
	bl Cpsi_Sha1_Init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x348
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r7, #0x348
	add r1, sp, #0
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	bl Cpsi_Sha1_Result
	mov r5, #0x14
_022D16E4:
	add r0, r6, #5
	add r1, sp, #0x30
	mov r2, r5
	add r0, r0, r4
	bl memcmp
	cmp r0, #0
	movne r0, #9
	strneb r0, [r7, #0x455]
	add r0, r7, #0x2ec
	bl add1_be8
	add r0, r4, #5
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	arm_func_end make_plaintext

	arm_func_start make_ciphertext
make_ciphertext: ; 0x022D1718
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x30
	mov r4, r1
	mov r5, r0
	ldrh r0, [r5, #0x32]
	ldrb r2, [r4, #3]
	ldrb r1, [r4, #4]
	cmp r0, #4
	add r6, r4, #5
	add r7, r1, r2, lsl #8
	beq _022D1750
	cmp r0, #5
	beq _022D1820
	b _022D18EC
_022D1750:
	add r0, r5, #0x3fc
	bl Cpsi_Md5_Init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x3fc
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x3fc
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3fc
	add r1, r5, #0x1cc
	mov r2, #8
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3fc
	mov r1, r4
	mov r2, #1
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3fc
	add r1, r4, #3
	add r2, r7, #2
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3fc
	add r1, r6, r7
	bl Cpsi_Md5_Result
	add r0, r5, #0x3fc
	bl Cpsi_Md5_Init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x3fc
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r5, #0x3fc
	add r1, sp, #0
	mov r2, #0x30
	bl Cpsi_Md5_Calc
	add r0, r5, #0x3fc
	add r1, r6, r7
	mov r2, #0x10
	bl Cpsi_Md5_Calc
	add r1, r6, r7
	add r0, r5, #0x3fc
	bl Cpsi_Md5_Result
	add r7, r7, #0x10
	b _022D18EC
_022D1820:
	add r0, r5, #0x348
	bl Cpsi_Sha1_Init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x348
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x348
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x348
	add r1, r5, #0x1cc
	mov r2, #8
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x348
	mov r1, r4
	mov r2, #1
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x348
	add r1, r4, #3
	add r2, r7, #2
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x348
	add r1, r6, r7
	bl Cpsi_Sha1_Result
	add r0, r5, #0x348
	bl Cpsi_Sha1_Init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x348
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r5, #0x348
	add r1, sp, #0
	mov r2, #0x28
	bl Cpsi_Sha1_Calc
	add r0, r5, #0x348
	add r1, r6, r7
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	add r1, r6, r7
	add r0, r5, #0x348
	bl Cpsi_Sha1_Result
	add r7, r7, #0x14
_022D18EC:
	mov r0, r7, asr #8
	strb r0, [r4, #3]
	mov r2, r7
	add r0, r5, #0xc8
	add r1, r4, #5
	strb r7, [r4, #4]
	bl Cpsi_Rc4_Crypt
	add r0, r5, #0x1d4
	bl add1_be8
	add r0, r7, #5
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end make_ciphertext

	arm_func_start tcp_read_raw_nbytes
tcp_read_raw_nbytes: ; 0x022D191C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	add r4, sp, #0
_022D1930:
	mov r0, r4
	mov r1, r5
	bl CPSi_TcpReadRaw
	ldr r1, [sp]
	cmp r1, #0
	mvneq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r1, r6
	strhi r6, [sp]
	ldr r2, [sp]
	mov r1, r7
	bl MI_CpuCopy8
	ldr r0, [sp]
	mov r1, r5
	bl CPSi_SocConsumeRaw
	ldr r0, [sp]
	sub r6, r6, r0
	cmp r6, #0
	add r7, r7, r0
	bgt _022D1930
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end tcp_read_raw_nbytes

	arm_func_start update_digest
update_digest: ; 0x022D1988
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	add r0, r6, #0x2ec
	bl Cpsi_Sha1_Calc
	mov r1, r5
	mov r2, r4
	add r0, r6, #0x3a4
	bl Cpsi_Md5_Calc
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end update_digest

	arm_func_start parse_record_in_buf
parse_record_in_buf: ; 0x022D19B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r0
	ldrb r2, [sb, #0x455]
	mov r8, r1
	cmp r2, #9
	bne _022D19E0
	ldr r1, _022D1C30 ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D19E0:
	ldrb r3, [r8, #3]
	ldrb r1, [r8, #4]
	add r0, r2, #0xf9
	and r0, r0, #0xff
	add r1, r1, r3, lsl #8
	cmp r0, #1
	add r6, r1, #5
	ldrb r4, [r8]
	bhi _022D1A0C
	cmp r4, #0x15
	bne _022D1A1C
_022D1A0C:
	cmp r4, #0x15
	bne _022D1A4C
	cmp r6, #7
	bls _022D1A4C
_022D1A1C:
	mov r0, sb
	mov r1, r8
	bl make_plaintext
	ldrb r2, [sb, #0x455]
	mov r6, r0
	cmp r2, #9
	bne _022D1A4C
	ldr r1, _022D1C30 ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D1A4C:
	sub r0, r4, #0x14
	cmp r0, #3
	add r5, r8, #5
	sub r6, r6, #5
	addls pc, pc, r0, lsl #2
	b _022D1C14
_022D1A64: ; jump table
	b _022D1A74 ; case 0
	b _022D1AA4 ; case 1
	b _022D1AB8 ; case 2
	b _022D1BF4 ; case 3
_022D1A74:
	ldr r0, [sb, #0x1d4]
	cmp r0, #0
	moveq r0, #9
	streqb r0, [sb, #0x455]
	beq _022D1C1C
	add r0, sb, #0x2e4
	mov r1, #0
	mov r2, #8
	bl MI_CpuFill8
	mov r0, #7
	strb r0, [sb, #0x455]
	b _022D1C1C
_022D1AA4:
	ldrb r0, [r5]
	cmp r0, #2
	moveq r0, #9
	streqb r0, [sb, #0x455]
	b _022D1C1C
_022D1AB8:
	mov fp, #4
	mov sl, #1
	mov r4, #0
_022D1AC4:
	ldrb r7, [r5, #2]
	ldrb r0, [r5, #1]
	ldrb r3, [r5]
	ldrb r1, [r5, #3]
	mov r7, r7, lsl #8
	add r0, r7, r0, lsl #16
	cmp r3, #0xb
	add r7, r1, r0
	add r5, r5, #4
	bgt _022D1B14
	cmp r3, #0xb
	bge _022D1B88
	cmp r3, #2
	bgt _022D1BBC
	cmp r3, #1
	blt _022D1BBC
	beq _022D1B44
	cmp r3, #2
	beq _022D1B78
	b _022D1BBC
_022D1B14:
	sub r0, r3, #0xd
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	b _022D1BBC
_022D1B24: ; jump table
	b _022D1B9C ; case 0
	b _022D1BA4 ; case 1
	b _022D1BBC ; case 2
	b _022D1B68 ; case 3
	b _022D1BBC ; case 4
	b _022D1BBC ; case 5
	b _022D1BBC ; case 6
	b _022D1BAC ; case 7
_022D1B44:
	ldrb r0, [sb, #0x454]
	cmp r0, #0
	beq _022D1BC4
	cmp r2, #0
	bne _022D1BC4
	mov r0, sb
	mov r1, r5
	bl client_hello
	b _022D1BC4
_022D1B68:
	mov r0, sb
	mov r1, r5
	bl rcv_client_key_exchange
	b _022D1BC4
_022D1B78:
	mov r0, sb
	mov r1, r5
	bl rcv_server_hello
	b _022D1BC4
_022D1B88:
	mov r0, sb
	mov r1, r5
	bl rcv_certificate
	strb r4, [sb, #0x5ac]
	b _022D1BC4
_022D1B9C:
	strb sl, [sb, #0x5ac]
	b _022D1BC4
_022D1BA4:
	strb fp, [sb, #0x455]
	b _022D1BC4
_022D1BAC:
	mov r0, sb
	mov r1, r5
	bl rcv_finished
	b _022D1BC4
_022D1BBC:
	mov r0, #9
	strb r0, [sb, #0x455]
_022D1BC4:
	mov r0, sb
	sub r1, r5, #4
	add r2, r7, #4
	bl update_digest
	add r0, r7, #4
	add r5, r5, r7
	subs r6, r6, r0
	beq _022D1C1C
	ldrb r2, [sb, #0x455]
	cmp r2, #9
	bne _022D1AC4
	b _022D1C1C
_022D1BF4:
	str r8, [sb, #0x824]
	mov r0, #5
	str r0, [sb, #0x82c]
	add r0, r6, #5
	str r0, [sb, #0x828]
	mov r0, #1
	strb r0, [sb, #0x456]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D1C14:
	mov r0, #9
	strb r0, [sb, #0x455]
_022D1C1C:
	ldr r1, _022D1C30 ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D1C30: .word CPSiFree
	arm_func_end parse_record_in_buf

	arm_func_start parse_record
parse_record: ; 0x022D1C34
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r0
	ldr r4, [r5, #0xc]
	add r6, sp, #0
_022D1C48:
	mov r0, r6
	mov r1, r5
	bl CPSi_TcpReadRaw
	ldr r1, [sp]
	cmp r1, #0
	moveq r0, #9
	addeq sp, sp, #4
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	cmp r1, #5
	blo _022D1C48
	ldrb r1, [r0]
	cmp r1, #0x80
	bne _022D1D30
	ldrb r1, [r4, #0x454]
	cmp r1, #0
	beq _022D1D24
	ldrb r1, [r4, #0x455]
	cmp r1, #0
	bne _022D1D24
	ldrb r2, [r0, #1]
	mov r1, r5
	mov r0, #2
	str r2, [sp]
	bl CPSi_SocConsumeRaw
	ldr r1, _022D1DC8 ; =CPSiAlloc
	ldr r0, [sp]
	ldr r1, [r1]
	blx r1
	movs r6, r0
	moveq r0, #9
	addeq sp, sp, #4
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [sp]
	mov r2, r5
	bl tcp_read_raw_nbytes
	cmp r0, #0
	ldreqb r0, [r6]
	cmpeq r0, #1
	movne r0, #9
	strneb r0, [r4, #0x455]
	bne _022D1D00
	mov r0, r4
	add r1, r6, #1
	bl client_hello_v2
_022D1D00:
	ldr r2, [sp]
	mov r0, r4
	mov r1, r6
	bl update_digest
	ldr r1, _022D1DCC ; =CPSiFree
	mov r0, r6
	ldr r1, [r1]
	blx r1
	b _022D1DBC
_022D1D24:
	mov r0, #9
	strb r0, [r4, #0x455]
	b _022D1DBC
_022D1D30:
	ldrb r2, [r0, #3]
	ldrb r0, [r0, #4]
	ldr r1, _022D1DD0 ; =0x00004805
	add r0, r0, r2, lsl #8
	add r0, r0, #5
	str r0, [sp]
	cmp r0, r1
	movhi r0, #9
	addhi sp, sp, #4
	strhib r0, [r4, #0x455]
	ldmhiia sp!, {r3, r4, r5, r6, pc}
	ldr r1, _022D1DC8 ; =CPSiAlloc
	ldr r1, [r1]
	blx r1
	movs r6, r0
	moveq r0, #9
	addeq sp, sp, #4
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [sp]
	mov r2, r5
	bl tcp_read_raw_nbytes
	cmp r0, #0
	beq _022D1DB0
	ldr r1, _022D1DCC ; =CPSiFree
	mov r0, r6
	ldr r1, [r1]
	blx r1
	mov r0, #9
	add sp, sp, #4
	strb r0, [r4, #0x455]
	ldmia sp!, {r3, r4, r5, r6, pc}
_022D1DB0:
	mov r0, r4
	mov r1, r6
	bl parse_record_in_buf
_022D1DBC:
	ldrb r0, [r4, #0x455]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022D1DC8: .word CPSiAlloc
_022D1DCC: .word CPSiFree
_022D1DD0: .word 0x00004805
	arm_func_end parse_record

	arm_func_start set_random
set_random: ; 0x022D1DD4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x74
	ldr r2, _022D1EF4 ; =ov00_02326AC0
	mov sl, r0
	ldrb r0, [r2]
	mov sb, r1
	cmp r0, #0
	bne _022D1E38
	ldr r2, _022D1EF8 ; =CPSiRand32ctx
	add r0, sp, #0
	ldr r3, [r2]
	ldmib r2, {r1, r4}
	umull r6, r5, r4, r3
	mla r5, r4, r1, r5
	ldr r1, [r2, #0xc]
	ldr r4, [r2, #0x10]
	mla r5, r1, r3, r5
	ldr r1, [r2, #0x14]
	adds r4, r4, r6
	adc r3, r1, r5
	str r4, [r2]
	mov r1, #4
	str r3, [r2, #4]
	str r3, [sp]
	bl Cps_SslAddRandomSeed
_022D1E38:
	cmp sb, #0
	mov r8, #0
	addle sp, sp, #0x74
	mov r1, #0x14
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, _022D1EFC ; =ov00_02326C38
	add r6, sp, #0x18
	mov fp, r1
	add r4, sp, #4
_022D1E5C:
	cmp r1, #0x14
	bne _022D1ED0
	mov r0, r6
	bl Cpsi_Sha1_Init
	bl OS_DisableInterrupts
	mov r7, r0
	mov r0, r6
	mov r1, r5
	mov r2, fp
	bl Cpsi_Sha1_Calc
	mov r0, r6
	mov r1, r4
	bl Cpsi_Sha1_Result_Prng
	ldr lr, _022D1F00 ; =ov00_02326C4B
	mov r3, #1
	mov r2, #0x13
	add ip, sp, #0x17
_022D1EA0:
	ldrb r1, [lr]
	ldrb r0, [ip], #-1
	subs r2, r2, #1
	add r0, r1, r0
	add r0, r3, r0
	strb r0, [lr], #-1
	mov r3, r0, lsr #8
	bpl _022D1EA0
	str r0, [sp]
	mov r0, r7
	bl OS_RestoreInterrupts
	mov r1, #0
_022D1ED0:
	ldrb r0, [r4, r1]
	add r1, r1, #1
	cmp r0, #0
	strneb r0, [sl, r8]
	addne r8, r8, #1
	cmp r8, sb
	blt _022D1E5C
	add sp, sp, #0x74
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D1EF4: .word ov00_02326AC0
_022D1EF8: .word CPSiRand32ctx
_022D1EFC: .word ov00_02326C38
_022D1F00: .word ov00_02326C4B
	arm_func_end set_random

	arm_func_start Cps_SslAddRandomSeed
Cps_SslAddRandomSeed: ; 0x022D1F04
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x5c
	mov r6, r0
	add r0, sp, #0
	mov r5, r1
	bl Cpsi_Sha1_Init
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r1, _022D1F6C ; =ov00_02326C38
	add r0, sp, #0
	mov r2, #0x14
	bl Cpsi_Sha1_Calc
	mov r1, r6
	mov r2, r5
	add r0, sp, #0
	bl Cpsi_Sha1_Calc
	ldr r1, _022D1F6C ; =ov00_02326C38
	add r0, sp, #0
	bl Cpsi_Sha1_Result
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r0, _022D1F70 ; =ov00_02326AC0
	mov r1, #1
	strb r1, [r0]
	add sp, sp, #0x5c
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022D1F6C: .word ov00_02326C38
_022D1F70: .word ov00_02326AC0
	arm_func_end Cps_SslAddRandomSeed

	arm_func_start send_change_cipher_spec_and_finished
send_change_cipher_spec_and_finished: ; 0x022D1F74
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r1, _022D20C4 ; =CPSiAlloc
	mov r6, r0
	ldr r1, [r1]
	mov r0, #0x83
	ldr r5, [r6, #0xc]
	blx r1
	movs r4, r0
	moveq r0, #9
	addeq sp, sp, #4
	streqb r0, [r5, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, #0x14
	strb r0, [r4]
	mov r0, #3
	strb r0, [r4, #1]
	mov r1, #0
	strb r1, [r4, #2]
	strb r1, [r4, #3]
	mov r3, #1
	strb r3, [r4, #4]
	add r0, r5, #0x1cc
	mov r2, #8
	strb r3, [r4, #5]
	bl MI_CpuFill8
	mov r0, #0x16
	strb r0, [r4, #6]
	mov r0, #3
	strb r0, [r4, #7]
	mov r1, #0
	strb r1, [r4, #8]
	strb r1, [r4, #9]
	mov r0, #0x28
	strb r0, [r4, #0xa]
	mov r0, #0x14
	strb r0, [r4, #0xb]
	strb r1, [r4, #0xc]
	strb r1, [r4, #0xd]
	mov r3, #0x24
	add r0, r5, #0x3a4
	add r1, r5, #0x3fc
	mov r2, #0x58
	strb r3, [r4, #0xe]
	bl MI_CpuCopy8
	mov r0, r5
	add r1, r4, #0xf
	mov r2, #0
	bl finished_md5
	add r0, r5, #0x3fc
	add r1, r5, #0x3a4
	mov r2, #0x58
	bl MI_CpuCopy8
	add r0, r5, #0x2ec
	add r1, r5, #0x348
	mov r2, #0x5c
	bl MI_CpuCopy8
	mov r0, r5
	add r1, r4, #0x1f
	mov r2, #0
	bl finished_sha1
	add r0, r5, #0x348
	add r1, r5, #0x2ec
	mov r2, #0x5c
	bl MI_CpuCopy8
	mov r0, r5
	add r1, r4, #0xb
	mov r2, #0x28
	bl update_digest
	mov r0, r5
	add r1, r4, #6
	bl make_ciphertext
	mov r2, #0
	add r1, r0, #6
	mov r0, r4
	mov r3, r2
	str r6, [sp]
	bl CPSi_TcpWrite2Raw
	ldr r1, _022D20C8 ; =CPSiFree
	mov r0, r4
	ldr r1, [r1]
	blx r1
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022D20C4: .word CPSiAlloc
_022D20C8: .word CPSiFree
	arm_func_end send_change_cipher_spec_and_finished

	arm_func_start send_client_hello
send_client_hello: ; 0x022D20CC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _022D2254 ; =CPSiAlloc
	mov r7, r0
	ldr r1, [r1]
	mov r0, #0x98
	ldr r4, [r7, #0xc]
	blx r1
	movs r5, r0
	moveq r0, #9
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r0, #3
	strb r0, [r5, #9]
	mov r0, #0
	strb r0, [r5, #0xa]
	bl date2sec
	mov r1, r0, lsr #0x18
	strb r1, [r4, #0x34]
	mov r1, r0, lsr #0x10
	strb r1, [r4, #0x35]
	mov r1, r0, lsr #8
	strb r1, [r4, #0x36]
	strb r0, [r4, #0x37]
	add r0, r4, #0x38
	mov r1, #0x1c
	bl set_random
	add r0, r4, #0x34
	add r1, r5, #0xb
	mov r2, #0x20
	bl MI_CpuCopy8
	ldrh r2, [r7, #0x18]
	ldr r1, [r7, #0x1c]
	mov r0, r4
	bl find_session_from_ip
	ldrb r0, [r4, #0x30]
	cmp r0, #0
	moveq r0, #0
	streqb r0, [r5, #0x2b]
	addeq r0, r5, #0x2c
	beq _022D2184
	mov r2, #0x20
	add r0, r4, #0x74
	add r1, r5, #0x2c
	strb r2, [r5, #0x2b]
	bl MI_CpuCopy8
	add r0, r5, #0x4c
_022D2184:
	mov r6, #0
	strb r6, [r0]
	mov r1, #4
	strb r1, [r0, #1]
	ldr r2, _022D2258 ; =ov00_023188CC
	add r0, r0, #2
_022D219C:
	mov r3, r6, lsl #1
	ldrh r1, [r2, r3]
	add r6, r6, #1
	cmp r6, #2
	mov r1, r1, asr #8
	strb r1, [r0]
	ldrh r1, [r2, r3]
	strb r1, [r0, #1]
	add r0, r0, #2
	blo _022D219C
	mov r3, #1
	mov r2, #0
	strb r3, [r0]
	add r1, r0, #2
	sub r1, r1, r5
	sub r6, r1, #5
	strb r2, [r0, #1]
	sub r1, r6, #4
	mov r0, #0x16
	strb r0, [r5]
	mov r0, #3
	strb r0, [r5, #1]
	strb r2, [r5, #2]
	mov r0, r6, asr #8
	strb r0, [r5, #3]
	strb r6, [r5, #4]
	strb r3, [r5, #5]
	mov r0, r1, asr #0x10
	strb r0, [r5, #6]
	mov r0, r1, asr #8
	strb r0, [r5, #7]
	strb r1, [r5, #8]
	mov r0, r5
	mov r3, r2
	add r1, r6, #5
	str r7, [sp]
	bl CPSi_TcpWrite2Raw
	mov r0, r4
	mov r2, r6
	add r1, r5, #5
	bl update_digest
	ldr r1, _022D225C ; =CPSiFree
	mov r0, r5
	ldr r1, [r1]
	blx r1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022D2254: .word CPSiAlloc
_022D2258: .word ov00_023188CC
_022D225C: .word CPSiFree
	arm_func_end send_client_hello

	arm_func_start send_client_key_exchange
send_client_key_exchange: ; 0x022D2260
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	ldr r4, [sl, #0xc]
	ldrb r0, [r4, #0x5ac]
	cmp r0, #0
	beq _022D2294
	mov r2, #0
	ldr r0, _022D2514 ; =ov00_02318150
	mov r3, r2
	mov r1, #7
	str sl, [sp]
	bl CPSi_TcpWrite2Raw
_022D2294:
	mov r0, #3
	strb r0, [r4]
	mov r0, #0
	strb r0, [r4, #1]
	add r0, r4, #2
	mov r1, #0x2e
	bl set_random
	ldr sb, [r4, #0x594]
	ldr r0, _022D2518 ; =CPSiAlloc
	mov r1, sb, lsl #1
	ldr r2, [r0]
	add r1, r1, r1, lsr #31
	mov r0, sb
	mov r7, r1, asr #1
	blx r2
	movs r8, r0
	moveq r0, #9
	addeq sp, sp, #8
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, #0
	strb r0, [r8]
	mov r2, #2
	add r0, r8, #2
	sub r1, sb, #0x33
	strb r2, [r8, #1]
	bl set_random
	add r1, r8, sb
	mov r0, r4
	sub r3, sb, #0x31
	mov r5, #0
	sub r1, r1, #0x30
	mov r2, #0x30
	strb r5, [r8, r3]
	bl MI_CpuCopy8
	ldr r1, _022D2518 ; =CPSiAlloc
	mov r0, r7, lsl #3
	ldr r1, [r1]
	blx r1
	movs r5, r0
	bne _022D2358
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	mov r0, #9
	add sp, sp, #8
	strb r0, [r4, #0x455]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D2358:
	add r0, r5, r7, lsl #1
	add fp, r0, r7, lsl #1
	mov r1, r8
	mov r2, sb
	mov r3, r7
	str r0, [sp, #4]
	add r6, fp, r7, lsl #1
	bl Cpsi_Big_From_Char
	add r0, r4, #0x198
	add r1, r0, #0x400
	ldr r2, [r4, #0x5a0]
	mov r0, fp
	mov r3, r7
	bl Cpsi_Big_From_Char
	add r1, r4, #0x94
	mov r0, r6
	add r1, r1, #0x400
	mov r2, sb
	mov r3, r7
	bl Cpsi_Big_From_Char
	bl enter_computebound
	str r6, [sp]
	mov r6, r0
	ldr r1, [sp, #4]
	mov r2, fp
	mov r3, r7
	mov r0, r5
	bl Cpsi_Big_Power
	mov r0, r6
	bl exit_computebound
	ldr r1, _022D2518 ; =CPSiAlloc
	add r0, sb, #0x49
	ldr r1, [r1]
	blx r1
	movs r6, r0
	bne _022D2418
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r5
	ldr r1, [r1]
	blx r1
	mov r0, #9
	add sp, sp, #8
	strb r0, [r4, #0x455]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D2418:
	mov r0, #0x16
	strb r0, [r6]
	mov r1, #3
	add r0, sb, #4
	strb r1, [r6, #1]
	mov r1, #0
	strb r1, [r6, #2]
	mov r1, r0, asr #8
	strb r1, [r6, #3]
	strb r0, [r6, #4]
	mov r0, #0x10
	strb r0, [r6, #5]
	mov r0, sb, asr #0x10
	strb r0, [r6, #6]
	mov r0, sb, asr #8
	strb r0, [r6, #7]
	strb sb, [r6, #8]
	tst sb, #1
	add r0, r6, #9
	beq _022D2480
	add r0, sb, sb, lsr #31
	mov r0, r0, asr #1
	mov r0, r0, lsl #1
	ldrh r1, [r5, r0]
	add r0, r6, #0xa
	strb r1, [r6, #9]
_022D2480:
	add r1, sb, sb, lsr #31
	mov r1, r1, asr #1
	subs r3, r1, #1
	bmi _022D24B4
_022D2490:
	mov r2, r3, lsl #1
	ldrh r1, [r5, r2]
	subs r3, r3, #1
	mov r1, r1, asr #8
	strb r1, [r0]
	ldrh r1, [r5, r2]
	strb r1, [r0, #1]
	add r0, r0, #2
	bpl _022D2490
_022D24B4:
	mov r2, #0
	mov r0, r6
	mov r3, r2
	add r1, sb, #9
	str sl, [sp]
	bl CPSi_TcpWrite2Raw
	mov r0, r4
	add r1, r6, #5
	add r2, sb, #4
	bl update_digest
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r6
	ldr r1, [r1]
	blx r1
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r5
	ldr r1, [r1]
	blx r1
	ldr r1, _022D251C ; =CPSiFree
	mov r0, r8
	ldr r1, [r1]
	blx r1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D2514: .word ov00_02318150
_022D2518: .word CPSiAlloc
_022D251C: .word CPSiFree
	arm_func_end send_client_key_exchange

	arm_func_start mustget_change_cipher_spec_and_finished
mustget_change_cipher_spec_and_finished: ; 0x022D2520
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl parse_record
	cmp r0, #7
	movne r0, #1
	ldmneia sp!, {r4, pc}
	mov r0, r4
	bl parse_record
	cmp r0, #6
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r4, pc}
	arm_func_end mustget_change_cipher_spec_and_finished

	arm_func_start ssl_connect_try
ssl_connect_try: ; 0x022D2550
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r4, [r5, #0xc]
	bl send_client_hello
_022D2560:
	mov r0, r5
	bl parse_record
	cmp r0, #9
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r0, #4
	beq _022D2588
	ldrb r0, [r4, #0x31]
	cmp r0, #0
	beq _022D2560
_022D2588:
	ldrb r0, [r4, #0x31]
	cmp r0, #0
	beq _022D25BC
	mov r0, r4
	bl create_key_block
	mov r0, r5
	bl mustget_change_cipher_spec_and_finished
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl send_change_cipher_spec_and_finished
	b _022D260C
_022D25BC:
	mov r0, r5
	bl send_client_key_exchange
	mov r0, r4
	bl create_master_secret
	ldrb r0, [r4, #0x30]
	cmp r0, #0
	beq _022D25E8
	ldrh r2, [r5, #0x18]
	ldr r1, [r5, #0x1c]
	mov r0, r4
	bl cache_session
_022D25E8:
	mov r0, r4
	bl create_key_block
	mov r0, r5
	bl send_change_cipher_spec_and_finished
	mov r0, r5
	bl mustget_change_cipher_spec_and_finished
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
_022D260C:
	mov r0, #8
	strb r0, [r4, #0x455]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ssl_connect_try

	arm_func_start CPSi_SslConnect
CPSi_SslConnect: ; 0x022D261C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r1, [r5, #8]
	ldr r4, [r5, #0xc]
	cmp r1, #4
	beq _022D2644
	bl CPSi_TcpConnectRaw
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
_022D2644:
	mov r1, #0
	strb r1, [r4, #0x455]
	str r1, [r4, #0x1d4]
	add r0, r4, #0x2ec
	strb r1, [r4, #0x454]
	bl Cpsi_Sha1_Init
	add r0, r4, #0x3a4
	bl Cpsi_Md5_Init
	mov r0, r5
	bl ssl_connect_try
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end CPSi_SslConnect

	arm_func_start CPSi_SslRead
CPSi_SslRead: ; 0x022D2670
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	ldr r4, [r5, #0xc]
	mov r6, r0
	ldr ip, [r4, #0x824]
	cmp ip, #0
	beq _022D26F4
	ldrb r0, [r4, #0x456]
	cmp r0, #0
	bne _022D26F4
	ldr r3, [r4, #0x82c]
	ldr r1, [r4, #0x828]
	mov r2, r5
	add r0, ip, r3
	sub r1, r1, r3
	bl tcp_read_raw_nbytes
	cmp r0, #0
	beq _022D26D8
	ldr r1, _022D2744 ; =CPSiFree
	ldr r0, [r4, #0x824]
	ldr r1, [r1]
	blx r1
	mov r0, #0
	str r0, [r4, #0x824]
	str r0, [r6]
	ldmia sp!, {r4, r5, r6, pc}
_022D26D8:
	ldr r1, [r4, #0x824]
	mov r0, r4
	bl parse_record_in_buf
	ldrb r0, [r4, #0x456]
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4, #0x824]
_022D26F4:
	ldr r0, [r4, #0x824]
	cmp r0, #0
	bne _022D2724
_022D2700:
	mov r0, r5
	bl parse_record
	cmp r0, #9
	moveq r0, #0
	streq r0, [r6]
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #0x824]
	cmp r0, #0
	beq _022D2700
_022D2724:
	ldr r1, [r4, #0x828]
	ldr r0, [r4, #0x82c]
	sub r0, r1, r0
	str r0, [r6]
	ldr r1, [r4, #0x824]
	ldr r0, [r4, #0x82c]
	add r0, r1, r0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D2744: .word CPSiFree
	arm_func_end CPSi_SslRead

	arm_func_start CPSi_SslConsume
CPSi_SslConsume: ; 0x022D2748
	stmdb sp!, {r4, lr}
	ldr r4, [r1, #0xc]
	ldr r2, [r4, #0x828]
	ldr r1, [r4, #0x82c]
	sub r2, r2, r1
	cmp r0, r2
	blo _022D2788
	ldr r0, [r4, #0x824]
	cmp r0, #0
	beq _022D277C
	ldr r1, _022D2794 ; =CPSiFree
	ldr r1, [r1]
	blx r1
_022D277C:
	mov r0, #0
	str r0, [r4, #0x824]
	ldmia sp!, {r4, pc}
_022D2788:
	add r0, r1, r0
	str r0, [r4, #0x82c]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D2794: .word CPSiFree
	arm_func_end CPSi_SslConsume

	arm_func_start try_fill_record
try_fill_record: ; 0x022D2798
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r0
	ldr r4, [r5, #0xc]
	ldr r0, [r4, #0x824]
	cmp r0, #0
	ldr r0, [r5, #0x44]
	bne _022D2838
	cmp r0, #5
	addlo sp, sp, #4
	ldmloia sp!, {r3, r4, r5, r6, pc}
	add r0, sp, #0
	mov r1, r5
	bl CPSi_TcpReadRaw
	ldrb r2, [r0, #3]
	ldrb r0, [r0, #4]
	ldr r1, _022D28D4 ; =0x00004805
	add r0, r0, r2, lsl #8
	add r0, r0, #5
	str r0, [sp]
	cmp r0, r1
	movhi r0, #9
	addhi sp, sp, #4
	strhib r0, [r4, #0x455]
	ldmhiia sp!, {r3, r4, r5, r6, pc}
	ldr r1, _022D28D8 ; =CPSiAlloc
	ldr r1, [r1]
	blx r1
	cmp r0, #0
	str r0, [r4, #0x824]
	moveq r0, #9
	addeq sp, sp, #4
	streqb r0, [r4, #0x455]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [sp]
	mov r0, #0
	str r1, [r4, #0x828]
	str r0, [r4, #0x82c]
	strb r0, [r4, #0x456]
	b _022D2844
_022D2838:
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
_022D2844:
	add r0, sp, #0
	mov r1, r5
	bl CPSi_TcpReadRaw
	ldr r3, [r4, #0x828]
	ldr r2, [r4, #0x82c]
	ldr r1, [sp]
	sub r2, r3, r2
	cmp r1, r2
	strhs r2, [sp]
	movhs r6, #1
	ldr r3, [r4, #0x824]
	ldr r1, [r4, #0x82c]
	ldr r2, [sp]
	add r1, r3, r1
	movlo r6, #0
	bl MI_CpuCopy8
	ldr r0, [sp]
	mov r1, r5
	bl CPSi_SocConsumeRaw
	cmp r6, #0
	beq _022D28BC
	ldr r1, [r4, #0x824]
	mov r0, r4
	bl parse_record_in_buf
	ldrb r0, [r4, #0x456]
	add sp, sp, #4
	cmp r0, #0
	moveq r0, #0
	streq r0, [r4, #0x824]
	ldmia sp!, {r3, r4, r5, r6, pc}
_022D28BC:
	ldr r1, [r4, #0x82c]
	ldr r0, [sp]
	add r0, r1, r0
	str r0, [r4, #0x82c]
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022D28D4: .word 0x00004805
_022D28D8: .word CPSiAlloc
	arm_func_end try_fill_record

	arm_func_start CPSi_SslGetLength
CPSi_SslGetLength: ; 0x022D28DC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldr r4, [r5, #0xc]
	ldr r0, [r4, #0x824]
	cmp r0, #0
	ldrneb r0, [r4, #0x456]
	cmpne r0, #0
	bne _022D2904
	mov r0, r5
	bl try_fill_record
_022D2904:
	ldr r1, [r4, #0x824]
	cmp r1, #0
	ldrneb r0, [r4, #0x456]
	cmpne r0, #0
	beq _022D2928
	ldr r1, [r4, #0x828]
	ldr r0, [r4, #0x82c]
	sub r0, r1, r0
	ldmia sp!, {r3, r4, r5, pc}
_022D2928:
	cmp r1, #0
	bne _022D2950
	ldrb r0, [r5, #8]
	cmp r0, #4
	bne _022D2948
	ldrb r0, [r4, #0x455]
	cmp r0, #9
	bne _022D2950
_022D2948:
	mvn r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022D2950:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end CPSi_SslGetLength

	arm_func_start CPSi_SslWrite2
CPSi_SslWrite2: ; 0x022D2958
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r4, [sp, #0x30]
	mov sb, r1
	mov r1, r4
	ldr r1, [r1, #0xc]
	mov sl, r0
	mov r0, #0
	str r4, [sp, #0x30]
	str r1, [sp, #8]
	mov r8, r2
	add r5, sb, r3
	str r0, [sp, #4]
_022D298C:
	ldr r0, _022D2A80 ; =0x00000B4F
	ldr r1, _022D2A84 ; =CPSiAlloc
	cmp r5, r0
	movgt r6, r0
	movle r6, r5
	ldr r1, [r1]
	add r0, r6, #0x19
	blx r1
	movs r4, r0
	beq _022D2A74
	cmp sb, r6
	movhs r7, r6
	movlo r7, sb
	mov r0, sl
	add r1, r4, #5
	mov r2, r7
	sub fp, r6, r7
	bl MI_CpuCopy8
	add r1, r4, #5
	mov r0, r8
	add r1, r1, r7
	mov r2, fp
	add sl, sl, r7
	sub sb, sb, r7
	bl MI_CpuCopy8
	mov r0, #0x17
	strb r0, [r4]
	mov r0, #3
	strb r0, [r4, #1]
	mov r0, #0
	strb r0, [r4, #2]
	mov r0, r6, asr #8
	strb r0, [r4, #3]
	ldr r0, [sp, #8]
	mov r1, r4
	add r8, r8, fp
	strb r6, [r4, #4]
	bl make_ciphertext
	ldr r1, [sp, #0x30]
	mov r7, r0
	mov r2, #0
	str r1, [sp]
	mov r0, r4
	mov r1, r7
	mov r3, r2
	bl CPSi_TcpWrite2Raw
	cmp r0, r7
	ldr r1, _022D2A88 ; =CPSiFree
	mov r0, r4
	ldr r1, [r1]
	movlo r6, #0
	blx r1
	ldr r0, [sp, #4]
	subs r5, r5, r6
	add r0, r0, r6
	str r0, [sp, #4]
	cmpne r6, #0
	bne _022D298C
_022D2A74:
	ldr r0, [sp, #4]
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D2A80: .word 0x00000B4F
_022D2A84: .word CPSiAlloc
_022D2A88: .word CPSiFree
	arm_func_end CPSi_SslWrite2

	arm_func_start CPSi_SslShutdown
CPSi_SslShutdown: ; 0x022D2A8C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x20
	mov r5, r0
	ldr r4, [r5, #0xc]
	ldrb r0, [r4, #0x455]
	cmp r0, #8
	bne _022D2AFC
	mov ip, #0
	mov r6, #0x15
	mov lr, #3
	mov r3, #2
	mov r2, #1
	add r1, sp, #4
	mov r0, r4
	strb r6, [sp, #4]
	strb lr, [sp, #5]
	strb ip, [sp, #6]
	strb ip, [sp, #7]
	strb r3, [sp, #8]
	strb r2, [sp, #9]
	strb ip, [sp, #0xa]
	bl make_ciphertext
	mov r2, #0
	mov r1, r0
	add r0, sp, #4
	mov r3, r2
	str r5, [sp]
	bl CPSi_TcpWrite2Raw
_022D2AFC:
	mov r0, #0
	strb r0, [r4, #0x455]
	add sp, sp, #0x20
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end CPSi_SslShutdown

	arm_func_start CPSi_SslClose
CPSi_SslClose: ; 0x022D2B0C
	stmdb sp!, {r4, lr}
	ldr r4, [r0, #0xc]
	mov r0, #0
	strb r0, [r4, #0x455]
	ldr r0, [r4, #0x824]
	cmp r0, #0
	beq _022D2B34
	ldr r1, _022D2B40 ; =CPSiFree
	ldr r1, [r1]
	blx r1
_022D2B34:
	mov r0, #0
	str r0, [r4, #0x824]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D2B40: .word CPSiFree
	arm_func_end CPSi_SslClose

	arm_func_start CPS_SetSsl
CPS_SetSsl: ; 0x022D2B44
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _022D2B6C ; =_02000C1C
	bl OSi_ReferSymbol
	ldr r0, _022D2B70 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xa4]
	cmp r0, #0
	strneb r4, [r0, #9]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D2B6C: .word _02000C1C
_022D2B70: .word OSi_ThreadInfo
	arm_func_end CPS_SetSsl

	arm_func_start CPSi_SslPeriodical
CPSi_SslPeriodical: ; 0x022D2B74
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r4, #0
	ldr r6, _022D2C48 ; =ov00_02326AC8
	ldr r1, _022D2C4C ; =0x000003BD
	mov r2, r4
_022D2B90:
	ldrb r3, [r6, #0x5a]
	cmp r3, #0
	beq _022D2BAC
	ldr r3, [r6, #0x50]
	sub r3, r5, r3
	cmp r3, r1
	strgtb r2, [r6, #0x5a]
_022D2BAC:
	add r4, r4, #1
	cmp r4, #4
	add r6, r6, #0x5c
	blt _022D2B90
	bl OS_RestoreInterrupts
	ldr r0, _022D2C50 ; =OSi_ThreadInfo
	ldr r4, [r0, #8]
	cmp r4, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r6, #0
_022D2BD4:
	ldr r1, [r4, #0xa4]
	cmp r1, #0
	ldrne r0, [r1]
	cmpne r0, #0
	ldrneb r0, [r1, #9]
	cmpne r0, #0
	beq _022D2C38
	ldrb r0, [r1, #8]
	cmp r0, #4
	bne _022D2C38
	ldr r0, [r1, #0xc]
	ldrb r0, [r0, #0x455]
	cmp r0, #8
	bhs _022D2C38
	ldr r0, [r1, #0x10]
	sub r0, r5, r0
	cmp r0, #0xef
	ble _022D2C38
	ldr r0, [r1, #4]
	cmp r0, #2
	bne _022D2C38
	strb r6, [r1, #8]
	str r6, [r1, #4]
	ldr r0, [r1]
	bl OS_WakeupThreadDirect
_022D2C38:
	ldr r4, [r4, #0x68]
	cmp r4, #0
	bne _022D2BD4
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D2C48: .word ov00_02326AC8
_022D2C4C: .word 0x000003BD
_022D2C50: .word OSi_ThreadInfo
	arm_func_end CPSi_SslPeriodical

	arm_func_start CPSi_SslCleanup
CPSi_SslCleanup: ; 0x022D2C54
	ldr ip, _022D2C68 ; =MI_CpuFill8
	ldr r0, _022D2C6C ; =ov00_02326AC8
	mov r1, #0
	mov r2, #0x170
	bx ip
	.align 2, 0
_022D2C68: .word MI_CpuFill8
_022D2C6C: .word ov00_02326AC8
	arm_func_end CPSi_SslCleanup

	arm_func_start char_from_long_md5
char_from_long_md5: ; 0x022D2C70
	ldr ip, _022D2C84 ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022D2C84: .word MI_CpuCopy8
	arm_func_end char_from_long_md5

	arm_func_start long_from_char_md5
long_from_char_md5: ; 0x022D2C88
	ldr ip, _022D2C9C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022D2C9C: .word MI_CpuCopy8
	arm_func_end long_from_char_md5

	arm_func_start Cpsi_Md5_Block
Cpsi_Md5_Block: ; 0x022D2CA0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x44
	str r0, [sp]
	ldr r3, [sp]
	add r0, sp, #4
	mov r2, #0x40
	ldmia r3, {r4, r5, r6, r7}
	bl long_from_char_md5
	mov r3, #0
	ldr lr, _022D30B4 ; =ov00_02318934
	mov ip, r3
	add r2, sp, #4
_022D2CD0:
	ldr r1, _022D30B8 ; =ov00_023189B4
	ldrb r0, [lr]
	add sb, r1, r3, lsl #2
	eor r1, r6, r7
	and r8, r5, r1
	ldr r1, _022D30B8 ; =ov00_023189B4
	ldr r0, [r2, r0, lsl #2]
	ldr sl, [r1, r3, lsl #2]
	eor r1, r7, r8
	add r0, r1, r0
	add r0, sl, r0
	add r1, r4, r0
	mov r0, r1, lsr #0x19
	orr r0, r0, r1, lsl #7
	ldrb r1, [lr, #1]
	add r4, r5, r0
	eor r0, r5, r6
	and r0, r4, r0
	ldr sl, [r2, r1, lsl #2]
	eor r0, r6, r0
	add r0, r0, sl
	ldr r8, [sb, #4]
	ldrb sl, [lr, #2]
	add r0, r8, r0
	add r7, r7, r0
	mov r0, r7, lsr #0x14
	orr r0, r0, r7, lsl #12
	add r7, r4, r0
	eor r0, r4, r5
	and r0, r7, r0
	ldr r1, [sb, #8]
	ldrb fp, [lr, #3]
	ldr sl, [r2, sl, lsl #2]
	eor r0, r5, r0
	add r0, r0, sl
	add r0, r1, r0
	add r6, r6, r0
	mov r1, r6, lsr #0xf
	orr r1, r1, r6, lsl #17
	add ip, ip, #1
	eor r8, r7, r4
	add r6, r7, r1
	and r1, r6, r8
	ldr r0, [r2, fp, lsl #2]
	eor r1, r4, r1
	ldr sb, [sb, #0xc]
	add r0, r1, r0
	add r0, sb, r0
	add r1, r5, r0
	mov r0, r1, lsr #0xa
	orr r0, r0, r1, lsl #22
	add lr, lr, #4
	add r5, r6, r0
	add r3, r3, #4
	cmp ip, #4
	blt _022D2CD0
	ldr r0, _022D30B4 ; =ov00_02318934
	ldr lr, _022D30B8 ; =ov00_023189B4
	mov fp, #0
	add sl, r0, r3
	add sb, sp, #4
_022D2DC4:
	ldrb r0, [sl]
	add ip, lr, r3, lsl #2
	eor r1, r5, r6
	and r1, r7, r1
	ldr r8, [lr, r3, lsl #2]
	eor r1, r6, r1
	ldr r0, [sb, r0, lsl #2]
	ldr r2, [ip, #4]
	add r0, r1, r0
	add r0, r8, r0
	add r1, r4, r0
	mov r0, r1, lsr #0x1b
	orr r1, r0, r1, lsl #5
	ldrb r0, [sl, #1]
	add r4, r5, r1
	eor r1, r4, r5
	and r1, r6, r1
	eor r1, r5, r1
	ldr r0, [sb, r0, lsl #2]
	ldr r8, [ip, #8]
	add r0, r1, r0
	add r0, r2, r0
	add r2, r7, r0
	ldr r0, [ip, #0xc]
	mov r1, r2, lsr #0x17
	orr r1, r1, r2, lsl #9
	add r7, r4, r1
	eor r1, r7, r4
	and r1, r5, r1
	eor r2, r4, r1
	ldrb r1, [sl, #2]
	ldrb ip, [sl, #3]
	add sl, sl, #4
	ldr r1, [sb, r1, lsl #2]
	ldr ip, [sb, ip, lsl #2]
	add r1, r2, r1
	add r1, r8, r1
	add r2, r6, r1
	mov r1, r2, lsr #0x12
	orr r1, r1, r2, lsl #14
	add r6, r7, r1
	eor r1, r6, r7
	and r1, r4, r1
	eor r1, r7, r1
	add r1, r1, ip
	add r0, r0, r1
	add r1, r5, r0
	mov r0, r1, lsr #0xc
	orr r0, r0, r1, lsl #20
	add r5, r6, r0
	add r3, r3, #4
	add fp, fp, #1
	cmp fp, #4
	blt _022D2DC4
	ldr r0, _022D30B4 ; =ov00_02318934
	ldr r1, _022D30B8 ; =ov00_023189B4
	add r2, r0, r3
	mov r8, #0
	add r0, sp, #4
_022D2EB0:
	ldrb sb, [r2]
	add fp, r1, r3, lsl #2
	eor ip, r5, r6
	ldr sl, [r0, sb, lsl #2]
	eor ip, r7, ip
	ldr sb, [r1, r3, lsl #2]
	add sl, ip, sl
	add sb, sb, sl
	add sb, r4, sb
	mov r4, sb, lsr #0x1c
	ldrb sl, [r2, #1]
	orr r4, r4, sb, lsl #4
	add r4, r5, r4
	eor sb, r4, r5
	eor sb, r6, sb
	ldr ip, [r0, sl, lsl #2]
	ldr sl, [fp, #4]
	add sb, sb, ip
	add sb, sl, sb
	add sb, r7, sb
	mov r7, sb, lsr #0x15
	orr r7, r7, sb, lsl #11
	ldrb sb, [r2, #2]
	add r7, r4, r7
	ldr sl, [fp, #8]
	ldr ip, [r0, sb, lsl #2]
	ldr sb, [fp, #0xc]
	eor fp, r7, r4
	eor fp, r5, fp
	add fp, fp, ip
	add sl, sl, fp
	add sl, r6, sl
	mov r6, sl, lsr #0x10
	orr r6, r6, sl, lsl #16
	add r6, r7, r6
	eor sl, r6, r7
	eor fp, r4, sl
	ldrb sl, [r2, #3]
	add r2, r2, #4
	add r3, r3, #4
	ldr sl, [r0, sl, lsl #2]
	add r8, r8, #1
	add sl, fp, sl
	add sb, sb, sl
	add sb, r5, sb
	cmp r8, #4
	mov r5, sb, lsr #9
	orr r5, r5, sb, lsl #23
	add r5, r6, r5
	blt _022D2EB0
	ldr r0, _022D30B4 ; =ov00_02318934
	mov sb, #0
	add r8, r0, r3
	add r2, sp, #4
_022D2F88:
	ldr r1, _022D30B8 ; =ov00_023189B4
	ldrb r0, [r8]
	add fp, r1, r3, lsl #2
	mvn r1, r7
	orr sl, r5, r1
	ldr r1, _022D30B8 ; =ov00_023189B4
	ldr r0, [r2, r0, lsl #2]
	ldr ip, [r1, r3, lsl #2]
	eor r1, r6, sl
	add r0, r1, r0
	add r0, ip, r0
	add r1, r4, r0
	mov r0, r1, lsr #0x1a
	orr r0, r0, r1, lsl #6
	ldrb r1, [r8, #1]
	add r4, r5, r0
	mvn r0, r6
	orr r0, r4, r0
	ldr ip, [r2, r1, lsl #2]
	eor r0, r5, r0
	add r0, r0, ip
	ldr sl, [fp, #4]
	ldrb ip, [r8, #2]
	add r0, sl, r0
	add r7, r7, r0
	mov r0, r7, lsr #0x16
	orr r0, r0, r7, lsl #10
	add r7, r4, r0
	mvn r0, r5
	orr r0, r7, r0
	ldr r1, [fp, #8]
	ldrb lr, [r8, #3]
	ldr ip, [r2, ip, lsl #2]
	eor r0, r4, r0
	add r0, r0, ip
	add r0, r1, r0
	add r6, r6, r0
	mov r1, r6, lsr #0x11
	orr r1, r1, r6, lsl #15
	add sb, sb, #1
	mvn sl, r4
	add r6, r7, r1
	orr r1, r6, sl
	ldr r0, [r2, lr, lsl #2]
	eor r1, r7, r1
	ldr fp, [fp, #0xc]
	add r0, r1, r0
	add r0, fp, r0
	add r1, r5, r0
	mov r0, r1, lsr #0xb
	orr r0, r0, r1, lsl #21
	add r8, r8, #4
	add r5, r6, r0
	add r3, r3, #4
	cmp sb, #4
	blt _022D2F88
	ldr r0, [sp]
	ldr r0, [r0]
	add r1, r0, r4
	ldr r0, [sp]
	str r1, [r0]
	ldr r0, [r0, #4]
	add r1, r0, r5
	ldr r0, [sp]
	str r1, [r0, #4]
	ldr r0, [r0, #8]
	add r1, r0, r6
	ldr r0, [sp]
	str r1, [r0, #8]
	ldr r0, [r0, #0xc]
	add r1, r0, r7
	ldr r0, [sp]
	str r1, [r0, #0xc]
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D30B4: .word ov00_02318934
_022D30B8: .word ov00_023189B4
	arm_func_end Cpsi_Md5_Block

	arm_func_start Cpsi_Md5_Init
Cpsi_Md5_Init: ; 0x022D30BC
	stmdb sp!, {r4, lr}
	mov r1, #0
	mov r2, #0x58
	mov r4, r0
	bl MI_CpuFill8
	ldr r1, _022D30F4 ; =0x67452301
	ldr r0, _022D30F8 ; =0xEFCDAB89
	str r1, [r4]
	ldr r1, _022D30FC ; =0x98BADCFE
	str r0, [r4, #4]
	ldr r0, _022D3100 ; =0x10325476
	str r1, [r4, #8]
	str r0, [r4, #0xc]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D30F4: .word 0x67452301
_022D30F8: .word 0xEFCDAB89
_022D30FC: .word 0x98BADCFE
_022D3100: .word 0x10325476
	arm_func_end Cpsi_Md5_Init

	arm_func_start Cpsi_Md5_Calc
Cpsi_Md5_Calc: ; 0x022D3104
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r3, [r8, #0x10]
	mov r6, r2
	add r0, r3, r6, lsl #3
	str r0, [r8, #0x10]
	cmp r0, r6, lsl #3
	ldrlo r0, [r8, #0x14]
	mov r2, r3, lsr #3
	addlo r0, r0, #1
	strlo r0, [r8, #0x14]
	ldr r0, [r8, #0x14]
	and r4, r2, #0x3f
	rsb r5, r4, #0x40
	add r0, r0, r6, lsr #29
	mov r7, r1
	str r0, [r8, #0x14]
	cmp r6, r5
	blo _022D31A0
	add r1, r8, #0x18
	mov r0, r7
	mov r2, r5
	add r1, r1, r4
	bl MI_CpuCopy8
	mov r0, r8
	add r1, r8, #0x18
	mov r4, #0
	bl Cpsi_Md5_Block
	add r0, r5, #0x3f
	cmp r0, r6
	bhs _022D31A4
_022D3180:
	mov r0, r8
	add r1, r7, r5
	bl Cpsi_Md5_Block
	add r5, r5, #0x40
	add r0, r5, #0x3f
	cmp r0, r6
	blo _022D3180
	b _022D31A4
_022D31A0:
	mov r5, #0
_022D31A4:
	add r1, r8, #0x18
	add r0, r7, r5
	add r1, r1, r4
	sub r2, r6, r5
	bl MI_CpuCopy8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Cpsi_Md5_Calc

	arm_func_start Cpsi_Md5_Result
Cpsi_Md5_Result: ; 0x022D31BC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	mov r0, r4
	add r1, r5, #0x10
	mov r2, #8
	bl char_from_long_md5
	ldr r0, [r5, #0x10]
	ldr r1, _022D3220 ; =ov00_02318974
	mov r0, r0, lsr #3
	and r0, r0, #0x3f
	cmp r0, #0x38
	rsblt r2, r0, #0x38
	rsbge r2, r0, #0x78
	mov r0, r5
	bl Cpsi_Md5_Calc
	mov r0, r5
	mov r1, r4
	mov r2, #8
	bl Cpsi_Md5_Calc
	mov r0, r4
	mov r1, r5
	mov r2, #0x10
	bl char_from_long_md5
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D3220: .word ov00_02318974
	arm_func_end Cpsi_Md5_Result

	arm_func_start Cpsi_Sha1_Block_Helper
Cpsi_Sha1_Block_Helper: ; 0x022D3224
	add r2, r0, #0xd
	add ip, r0, #2
	and r3, r2, #0xf
	eor r2, r0, #8
	and ip, ip, #0xf
	ldr r3, [r1, r3, lsl #2]
	ldr r2, [r1, r2, lsl #2]
	ldr ip, [r1, ip, lsl #2]
	eor r2, r3, r2
	ldr r3, [r1, r0, lsl #2]
	eor r2, ip, r2
	eor r3, r3, r2
	mov r2, r3, lsr #0x1f
	orr r2, r2, r3, lsl #1
	str r2, [r1, r0, lsl #2]
	mov r0, r2
	bx lr
	arm_func_end Cpsi_Sha1_Block_Helper

	arm_func_start char_from_long_sha1
char_from_long_sha1: ; 0x022D3268
	stmdb sp!, {r3, lr}
	movs r2, r2, lsr #2
	mov lr, #0
	ldmeqia sp!, {r3, pc}
_022D3278:
	ldr ip, [r1], #4
	add lr, lr, #1
	mov r3, ip, lsr #0x18
	strb r3, [r0]
	mov r3, ip, lsr #0x10
	strb r3, [r0, #1]
	mov r3, ip, lsr #8
	strb r3, [r0, #2]
	strb ip, [r0, #3]
	cmp lr, r2
	add r0, r0, #4
	blo _022D3278
	ldmia sp!, {r3, pc}
	arm_func_end char_from_long_sha1

	arm_func_start long_from_char_sha1
long_from_char_sha1: ; 0x022D32AC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, #0
	cmp r2, #0
	ldmlsia sp!, {r3, r4, r5, pc}
_022D32BC:
	add r4, r1, r5
	ldrb r3, [r4, #1]
	ldrb ip, [r1, r5]
	ldrb lr, [r4, #2]
	mov r3, r3, lsl #0x10
	orr r3, r3, ip, lsl #24
	ldrb ip, [r4, #3]
	orr r3, r3, lr, lsl #8
	add r5, r5, #4
	orr r3, ip, r3
	cmp r5, r2
	str r3, [r0], #4
	blo _022D32BC
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end long_from_char_sha1

	arm_func_start Cpsi_Sha1_Block
Cpsi_Sha1_Block: ; 0x022D32F4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x50
	str r0, [sp]
	ldr r3, [sp]
	add r0, sp, #0x10
	ldmia r3, {r4, r5, r7, r8, sb}
	mov r2, #0x40
	bl long_from_char_sha1
	mov r0, #0
	ldr r3, _022D396C ; =0x5A827999
	mov r2, r0
	add r1, sp, #0x10
_022D3324:
	eor r6, r7, r8
	mov sl, r4, lsr #0x1b
	and r6, r5, r6
	orr fp, sl, r4, lsl #5
	eor r6, r8, r6
	mov sl, r5, lsr #2
	orr sl, sl, r5, lsl #30
	add r5, r1, r0, lsl #2
	add r6, fp, r6
	ldr ip, [r1, r0, lsl #2]
	ldr fp, [r5, #4]
	add r6, ip, r6
	add r6, r6, r3
	add sb, sb, r6
	mov r6, sb, lsr #0x1b
	orr r6, r6, sb, lsl #5
	eor ip, sl, r7
	and ip, r4, ip
	eor ip, r7, ip
	add r6, r6, ip
	add r6, fp, r6
	add r6, r6, r3
	add r8, r8, r6
	mov r6, r4, lsr #2
	orr r4, r6, r4, lsl #30
	ldr fp, [r5, #8]
	mov r6, r8, lsr #0x1b
	orr r6, r6, r8, lsl #5
	eor ip, r4, sl
	and ip, sb, ip
	eor ip, sl, ip
	add r6, r6, ip
	add r6, fp, r6
	add r6, r6, r3
	add r6, r7, r6
	mov r7, sb, lsr #2
	orr sb, r7, sb, lsl #30
	ldr r7, [r5, #0xc]
	ldr fp, [r5, #0x10]
	mov r5, r6, lsr #0x1b
	orr r5, r5, r6, lsl #5
	eor ip, sb, r4
	and ip, r8, ip
	eor ip, r4, ip
	add r5, r5, ip
	add r5, r7, r5
	add r5, r5, r3
	add r5, sl, r5
	mov r7, r8, lsr #2
	orr r8, r7, r8, lsl #30
	mov r7, r5, lsr #0x1b
	orr r7, r7, r5, lsl #5
	eor sl, r8, sb
	and sl, r6, sl
	eor sl, sb, sl
	add r7, r7, sl
	add r7, fp, r7
	add r7, r7, r3
	add r4, r4, r7
	mov r7, r6, lsr #2
	orr r7, r7, r6, lsl #30
	add r0, r0, #5
	add r2, r2, #1
	cmp r2, #3
	blt _022D3324
	eor r0, r7, r8
	mov r2, r4, lsr #0x1b
	and r0, r5, r0
	orr r3, r2, r4, lsl #5
	eor r0, r8, r0
	add r3, r3, r0
	ldr r6, [sp, #0x4c]
	ldr r0, _022D396C ; =0x5A827999
	add r3, r6, r3
	add r3, r3, r0
	mov r2, r5, lsr #2
	orr r6, r2, r5, lsl #30
	mov r0, #0
	add sb, sb, r3
	bl Cpsi_Sha1_Block_Helper
	eor r1, r6, r7
	mov r3, sb, lsr #0x1b
	and r1, r4, r1
	mov r2, r4, lsr #2
	orr r3, r3, sb, lsl #5
	eor r1, r7, r1
	add r1, r3, r1
	add r3, r1, r0
	ldr r0, _022D396C ; =0x5A827999
	add r1, sp, #0x10
	add r3, r3, r0
	orr r5, r2, r4, lsl #30
	mov r0, #1
	add r8, r8, r3
	bl Cpsi_Sha1_Block_Helper
	eor r1, r5, r6
	mov r2, r8, lsr #0x1b
	and r1, sb, r1
	orr r2, r2, r8, lsl #5
	eor r1, r6, r1
	add r1, r2, r1
	add r2, r1, r0
	ldr r0, _022D396C ; =0x5A827999
	mov r1, sb, lsr #2
	add r0, r2, r0
	orr sb, r1, sb, lsl #30
	add r7, r7, r0
	add r1, sp, #0x10
	mov r0, #2
	bl Cpsi_Sha1_Block_Helper
	mov r1, r7, lsr #0x1b
	orr r2, r1, r7, lsl #5
	eor r1, sb, r5
	and r1, r8, r1
	eor r1, r5, r1
	add r1, r2, r1
	add r2, r1, r0
	ldr r0, _022D396C ; =0x5A827999
	mov r1, r8, lsr #2
	add r0, r2, r0
	orr r8, r1, r8, lsl #30
	add r6, r6, r0
	mov r0, #3
	add r1, sp, #0x10
	bl Cpsi_Sha1_Block_Helper
	mov r1, r6, lsr #0x1b
	orr r2, r1, r6, lsl #5
	eor r1, r8, sb
	and r1, r7, r1
	eor r1, sb, r1
	add r1, r2, r1
	add r2, r1, r0
	ldr r0, _022D396C ; =0x5A827999
	mov r1, r7, lsr #2
	add r0, r2, r0
	add r5, r5, r0
	mov r0, #0
	ldr r4, _022D3970 ; =0x6ED9EBA1
	orr r7, r1, r7, lsl #30
	mov sl, #4
	str r0, [sp, #4]
	add fp, sp, #0x10
_022D355C:
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r2, r5, lsr #0x1b
	eor r1, r6, r7
	orr r2, r2, r5, lsl #5
	eor r1, r8, r1
	add r1, r2, r1
	add r0, r1, r0
	add r1, r0, r4
	mov r0, r6, lsr #2
	add sb, sb, r1
	orr r6, r0, r6, lsl #30
	add r0, sl, #1
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, sb, lsr #0x1b
	orr r2, r1, sb, lsl #5
	eor r1, r5, r6
	eor r1, r7, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r8, r8, r0
	mov r0, r5, lsr #2
	orr r5, r0, r5, lsl #30
	add r0, sl, #2
	and sl, r0, #0xf
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r8, lsr #0x1b
	orr r2, r1, r8, lsl #5
	eor r1, sb, r5
	eor r1, r6, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r7, r7, r0
	mov r0, sb, lsr #2
	orr sb, r0, sb, lsl #30
	add r0, sl, #1
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r7, lsr #0x1b
	orr r2, r1, r7, lsl #5
	eor r1, r8, sb
	eor r1, r5, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r6, r6, r0
	mov r0, r8, lsr #2
	orr r8, r0, r8, lsl #30
	add r0, sl, #2
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r6, lsr #0x1b
	orr r2, r1, r6, lsl #5
	eor r1, r7, r8
	eor r1, sb, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r5, r5, r0
	mov r1, r7, lsr #2
	ldr r0, [sp, #4]
	add r0, r0, #1
	str r0, [sp, #4]
	cmp r0, #4
	orr r7, r1, r7, lsl #30
	add sl, sl, #3
	blt _022D355C
	mov r0, #0
	ldr r4, _022D3974 ; =0x8F1BBCDC
	str r0, [sp, #8]
	add fp, sp, #0x10
_022D3690:
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	orr r2, r7, r8
	mov r1, r5, lsr #0x1b
	orr r1, r1, r5, lsl #5
	and r3, r6, r2
	and r2, r7, r8
	orr r2, r3, r2
	add r1, r1, r2
	add r1, r1, r0
	mov r0, r6, lsr #2
	add r1, r1, r4
	add sb, sb, r1
	orr r6, r0, r6, lsl #30
	add r0, sl, #1
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, sb, lsr #0x1b
	orr r1, r1, sb, lsl #5
	orr r2, r6, r7
	and r3, r5, r2
	and r2, r6, r7
	orr r2, r3, r2
	add r1, r1, r2
	add r0, r1, r0
	add r0, r0, r4
	add r8, r8, r0
	mov r0, r5, lsr #2
	orr r5, r0, r5, lsl #30
	add r0, sl, #2
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r8, lsr #0x1b
	orr r1, r1, r8, lsl #5
	orr r2, r5, r6
	and r3, sb, r2
	and r2, r5, r6
	orr r2, r3, r2
	add r1, r1, r2
	add r0, r1, r0
	add r0, r0, r4
	add r7, r7, r0
	mov r0, sb, lsr #2
	orr sb, r0, sb, lsl #30
	add r0, sl, #3
	and sl, r0, #0xf
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r7, lsr #0x1b
	orr r1, r1, r7, lsl #5
	orr r2, sb, r5
	and r3, r8, r2
	and r2, sb, r5
	orr r2, r3, r2
	add r1, r1, r2
	add r0, r1, r0
	add r0, r0, r4
	add r6, r6, r0
	mov r0, r8, lsr #2
	orr r8, r0, r8, lsl #30
	add r0, sl, #1
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r6, lsr #0x1b
	orr r1, r1, r6, lsl #5
	orr r2, r8, sb
	and r3, r7, r2
	and r2, r8, sb
	orr r2, r3, r2
	add r1, r1, r2
	add r0, r1, r0
	add r0, r0, r4
	add r5, r5, r0
	mov r1, r7, lsr #2
	ldr r0, [sp, #8]
	add r0, r0, #1
	str r0, [sp, #8]
	cmp r0, #4
	orr r7, r1, r7, lsl #30
	add sl, sl, #2
	blt _022D3690
	mov r0, #0
	ldr r4, _022D3978 ; =0xCA62C1D6
	str r0, [sp, #0xc]
	add fp, sp, #0x10
_022D37EC:
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r2, r5, lsr #0x1b
	eor r1, r6, r7
	orr r2, r2, r5, lsl #5
	eor r1, r8, r1
	add r1, r2, r1
	add r0, r1, r0
	add r1, r0, r4
	mov r0, r6, lsr #2
	add sb, sb, r1
	orr r6, r0, r6, lsl #30
	add r0, sl, #1
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, sb, lsr #0x1b
	orr r2, r1, sb, lsl #5
	eor r1, r5, r6
	eor r1, r7, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r8, r8, r0
	mov r0, r5, lsr #2
	orr r5, r0, r5, lsl #30
	add r0, sl, #2
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r8, lsr #0x1b
	orr r2, r1, r8, lsl #5
	eor r1, sb, r5
	eor r1, r6, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r7, r7, r0
	mov r0, sb, lsr #2
	orr sb, r0, sb, lsl #30
	add r0, sl, #3
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r7, lsr #0x1b
	orr r2, r1, r7, lsl #5
	eor r1, r8, sb
	eor r1, r5, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r6, r6, r0
	mov r0, r8, lsr #2
	orr r8, r0, r8, lsl #30
	add r0, sl, #4
	and sl, r0, #0xf
	mov r0, sl
	mov r1, fp
	bl Cpsi_Sha1_Block_Helper
	mov r1, r6, lsr #0x1b
	orr r2, r1, r6, lsl #5
	eor r1, r7, r8
	eor r1, sb, r1
	add r1, r2, r1
	add r0, r1, r0
	add r0, r0, r4
	add r5, r5, r0
	mov r1, r7, lsr #2
	ldr r0, [sp, #0xc]
	add r0, r0, #1
	str r0, [sp, #0xc]
	cmp r0, #4
	orr r7, r1, r7, lsl #30
	add sl, sl, #1
	blt _022D37EC
	ldr r0, [sp]
	ldr r0, [r0]
	add r1, r0, r5
	ldr r0, [sp]
	str r1, [r0]
	ldr r0, [r0, #4]
	add r1, r0, r6
	ldr r0, [sp]
	str r1, [r0, #4]
	ldr r0, [r0, #8]
	add r1, r0, r7
	ldr r0, [sp]
	str r1, [r0, #8]
	ldr r0, [r0, #0xc]
	add r1, r0, r8
	ldr r0, [sp]
	str r1, [r0, #0xc]
	ldr r0, [r0, #0x10]
	add r1, r0, sb
	ldr r0, [sp]
	str r1, [r0, #0x10]
	add sp, sp, #0x50
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D396C: .word 0x5A827999
_022D3970: .word 0x6ED9EBA1
_022D3974: .word 0x8F1BBCDC
_022D3978: .word 0xCA62C1D6
	arm_func_end Cpsi_Sha1_Block

	arm_func_start Cpsi_Sha1_Init
Cpsi_Sha1_Init: ; 0x022D397C
	stmdb sp!, {r4, lr}
	mov r1, #0
	mov r2, #0x5c
	mov r4, r0
	bl MI_CpuFill8
	ldr r0, _022D39BC ; =0x67452301
	ldr r1, _022D39C0 ; =0xEFCDAB89
	str r0, [r4]
	ldr r0, _022D39C4 ; =0x98BADCFE
	str r1, [r4, #4]
	ldr r1, _022D39C8 ; =0x10325476
	str r0, [r4, #8]
	ldr r0, _022D39CC ; =0xC3D2E1F0
	str r1, [r4, #0xc]
	str r0, [r4, #0x10]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D39BC: .word 0x67452301
_022D39C0: .word 0xEFCDAB89
_022D39C4: .word 0x98BADCFE
_022D39C8: .word 0x10325476
_022D39CC: .word 0xC3D2E1F0
	arm_func_end Cpsi_Sha1_Init

	arm_func_start Cpsi_Sha1_Calc
Cpsi_Sha1_Calc: ; 0x022D39D0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	ldr r3, [r8, #0x18]
	mov r6, r2
	add r0, r3, r6, lsl #3
	str r0, [r8, #0x18]
	cmp r0, r6, lsl #3
	ldrlo r0, [r8, #0x14]
	mov r2, r3, lsr #3
	addlo r0, r0, #1
	strlo r0, [r8, #0x14]
	ldr r0, [r8, #0x14]
	and r4, r2, #0x3f
	rsb r5, r4, #0x40
	add r0, r0, r6, lsr #29
	mov r7, r1
	str r0, [r8, #0x14]
	cmp r6, r5
	blo _022D3A6C
	add r1, r8, #0x1c
	mov r0, r7
	mov r2, r5
	add r1, r1, r4
	bl MI_CpuCopy8
	mov r0, r8
	add r1, r8, #0x1c
	mov r4, #0
	bl Cpsi_Sha1_Block
	add r0, r5, #0x3f
	cmp r0, r6
	bhs _022D3A70
_022D3A4C:
	mov r0, r8
	add r1, r7, r5
	bl Cpsi_Sha1_Block
	add r5, r5, #0x40
	add r0, r5, #0x3f
	cmp r0, r6
	blo _022D3A4C
	b _022D3A70
_022D3A6C:
	mov r5, #0
_022D3A70:
	add r1, r8, #0x1c
	add r0, r7, r5
	add r1, r1, r4
	sub r2, r6, r5
	bl MI_CpuCopy8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Cpsi_Sha1_Calc

	arm_func_start Cpsi_Sha1_Result
Cpsi_Sha1_Result: ; 0x022D3A88
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	mov r0, r4
	add r1, r5, #0x14
	mov r2, #8
	bl char_from_long_sha1
	ldr r0, [r5, #0x18]
	ldr r1, _022D3AEC ; =ov00_02318AB4
	mov r0, r0, lsr #3
	and r0, r0, #0x3f
	cmp r0, #0x38
	rsblt r2, r0, #0x38
	rsbge r2, r0, #0x78
	mov r0, r5
	bl Cpsi_Sha1_Calc
	mov r0, r5
	mov r1, r4
	mov r2, #8
	bl Cpsi_Sha1_Calc
	mov r0, r4
	mov r1, r5
	mov r2, #0x14
	bl char_from_long_sha1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D3AEC: .word ov00_02318AB4
	arm_func_end Cpsi_Sha1_Result

	arm_func_start Cpsi_Sha1_Result_Prng
Cpsi_Sha1_Result_Prng: ; 0x022D3AF0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, _022D3B1C ; =ov00_02318AB5
	mov r5, r0
	mov r2, #0x2c
	bl Cpsi_Sha1_Calc
	mov r0, r4
	mov r1, r5
	mov r2, #0x14
	bl char_from_long_sha1
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D3B1C: .word ov00_02318AB5
	arm_func_end Cpsi_Sha1_Result_Prng

	arm_func_start Cpsi_Rc4_Init
Cpsi_Rc4_Init: ; 0x022D3B20
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r3, #0
	strb r3, [r0]
	strb r3, [r0, #1]
	add r4, r0, #2
_022D3B34:
	strb r3, [r4, r3]
	add r3, r3, #1
	cmp r3, #0x100
	blt _022D3B34
	mov r6, #0
	mov r5, r6
	mov r7, r6
	mov r0, r6
_022D3B54:
	ldrb lr, [r4, r7]
	ldrb ip, [r1, r6]
	add r3, r6, #1
	and r6, r3, #0xff
	add r3, lr, ip
	add r3, r5, r3
	and r5, r3, #0xff
	ldrb r3, [r4, r5]
	cmp r6, r2
	movge r6, r0
	strb r3, [r4, r7]
	add r7, r7, #1
	strb lr, [r4, r5]
	cmp r7, #0x100
	blt _022D3B54
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Cpsi_Rc4_Init

	arm_func_start Cpsi_Rc4_Crypt
Cpsi_Rc4_Crypt: ; 0x022D3B94
	stmdb sp!, {r4, r5, r6, lr}
	cmp r2, #0
	add r4, r0, #2
	ldrb ip, [r0]
	ldrb lr, [r0, #1]
	mov r3, #0
	ble _022D3BF4
_022D3BB0:
	add r5, ip, #1
	and ip, r5, #0xff
	ldrb r6, [r4, ip]
	add r5, lr, r6
	and lr, r5, #0xff
	ldrb r5, [r4, lr]
	strb r5, [r4, ip]
	add r5, r6, r5
	strb r6, [r4, lr]
	and r5, r5, #0xff
	ldrb r6, [r1, r3]
	ldrb r5, [r4, r5]
	eor r5, r6, r5
	strb r5, [r1, r3]
	add r3, r3, #1
	cmp r3, r2
	blt _022D3BB0
_022D3BF4:
	strb ip, [r0]
	strb lr, [r0, #1]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Cpsi_Rc4_Crypt

	arm_func_start count_digits
count_digits: ; 0x022D3C00
	b _022D3C08
_022D3C04:
	sub r1, r1, #1
	arm_func_end count_digits
_022D3C08:
	cmp r1, #0
	beq _022D3C20
	add r2, r0, r1, lsl #1
	ldrh r2, [r2, #-2]
	cmp r2, #0
	beq _022D3C04
_022D3C20:
	mov r0, r1
	bx lr

	arm_func_start Cpsi_Big_Sign
Cpsi_Big_Sign: ; 0x022D3C28
	stmdb sp!, {r3, lr}
	sub r2, r1, #1
	mov r2, r2, lsl #1
	ldrh r2, [r0, r2]
	tst r2, #0x8000
	mvnne r0, #0
	ldmneia sp!, {r3, pc}
	bl count_digits
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end Cpsi_Big_Sign

	arm_func_start Cpsi_Big_Add
Cpsi_Big_Add: ; 0x022D3C58
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r5, r3
	mov r8, r0
	mov r6, r2
	mov r0, r7
	mov r1, r5
	bl count_digits
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl count_digits
	cmp r4, r0
	movlt r4, r0
	cmp r4, r5
	addne r4, r4, #1
	mov ip, #0
	mov r3, ip
	cmp r4, #0
	ble _022D3CD0
_022D3CA8:
	mov r2, r3, lsl #1
	ldrh r1, [r7, r2]
	ldrh r0, [r6, r2]
	add r3, r3, #1
	cmp r3, r4
	add r0, r1, r0
	add r0, ip, r0
	strh r0, [r8, r2]
	mov ip, r0, lsr #0x10
	blt _022D3CA8
_022D3CD0:
	cmp r8, r7
	cmpne r8, r6
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r5, r3
	add r0, r8, r3, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Cpsi_Big_Add

	arm_func_start Cpsi_Big_Add_Small
Cpsi_Big_Add_Small: ; 0x022D3CF4
	stmdb sp!, {r4, lr}
	cmp r3, #0
	mov r4, #0
	ble _022D3D28
_022D3D04:
	mov lr, r4, lsl #1
	ldrh ip, [r1, lr]
	add r2, r2, ip
	strh r2, [r0, lr]
	movs r2, r2, lsr #0x10
	beq _022D3D28
	add r4, r4, #1
	cmp r4, r3
	blt _022D3D04
_022D3D28:
	cmp r0, r1
	ldmeqia sp!, {r4, pc}
	add r4, r4, #1
	cmp r4, r3
	ldmgeia sp!, {r4, pc}
_022D3D3C:
	mov ip, r4, lsl #1
	ldrh r2, [r1, ip]
	add r4, r4, #1
	cmp r4, r3
	strh r2, [r0, ip]
	blt _022D3D3C
	ldmia sp!, {r4, pc}
	arm_func_end Cpsi_Big_Add_Small

	arm_func_start Cpsi_Big_Negate
Cpsi_Big_Negate: ; 0x022D3D58
	stmdb sp!, {r3, lr}
	mov r3, r1
	cmp r3, #0
	mov ip, #0
	ble _022D3D88
_022D3D6C:
	mov r2, ip, lsl #1
	ldrh r1, [r0, r2]
	add ip, ip, #1
	cmp ip, r3
	mvn r1, r1
	strh r1, [r0, r2]
	blt _022D3D6C
_022D3D88:
	mov r1, r0
	mov r2, #1
	bl Cpsi_Big_Add_Small
	ldmia sp!, {r3, pc}
	arm_func_end Cpsi_Big_Negate

	arm_func_start Cpsi_Big_Sub
Cpsi_Big_Sub: ; 0x022D3D98
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r1
	mov r5, r3
	mov r8, r0
	mov r6, r2
	mov r0, r7
	mov r1, r5
	bl count_digits
	mov r4, r0
	mov r0, r6
	mov r1, r5
	bl count_digits
	cmp r4, r0
	movlt r4, r0
	mov ip, #0
	cmp r4, r5
	addne r4, r4, #1
	mov r3, ip
	b _022D3E04
_022D3DE4:
	mov r2, r3, lsl #1
	ldrh r1, [r7, r2]
	ldrh r0, [r6, r2]
	add r3, r3, #1
	sub r0, r1, r0
	add r0, ip, r0
	strh r0, [r8, r2]
	mov ip, r0, asr #0x10
_022D3E04:
	cmp r3, r4
	blt _022D3DE4
	cmp r3, r5
	bge _022D3E1C
	cmp ip, #0
	bne _022D3DE4
_022D3E1C:
	cmp r8, r7
	cmpne r8, r6
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	sub r1, r5, r3
	add r0, r8, r3, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end Cpsi_Big_Sub

	arm_func_start Cpsi_Big_Sub_Small
Cpsi_Big_Sub_Small: ; 0x022D3E40
	stmdb sp!, {r4, lr}
	cmp r3, #0
	mov r4, #0
	ble _022D3E78
_022D3E50:
	mov lr, r4, lsl #1
	ldrh ip, [r1, lr]
	sub ip, ip, r2
	mov r2, ip, lsr #0x10
	strh ip, [r0, lr]
	ands r2, r2, #1
	beq _022D3E78
	add r4, r4, #1
	cmp r4, r3
	blt _022D3E50
_022D3E78:
	cmp r0, r1
	ldmeqia sp!, {r4, pc}
	add r4, r4, #1
	cmp r4, r3
	ldmgeia sp!, {r4, pc}
_022D3E8C:
	mov ip, r4, lsl #1
	ldrh r2, [r1, ip]
	add r4, r4, #1
	cmp r4, r3
	strh r2, [r0, ip]
	blt _022D3E8C
	ldmia sp!, {r4, pc}
	arm_func_end Cpsi_Big_Sub_Small

	arm_func_start Cpsi_Big_Compare
Cpsi_Big_Compare: ; 0x022D3EA8
	subs ip, r2, #1
	bmi _022D3ED8
_022D3EB0:
	mov r2, ip, lsl #1
	ldrh r3, [r1, r2]
	ldrh r2, [r0, r2]
	cmp r2, r3
	movhi r0, #1
	bxhi lr
	mvnlo r0, #0
	bxlo lr
	subs ip, ip, #1
	bpl _022D3EB0
_022D3ED8:
	mov r0, #0
	bx lr
	arm_func_end Cpsi_Big_Compare

	arm_func_start Cpsi_Big_Add_Part
Cpsi_Big_Add_Part: ; 0x022D3EE0
	stmdb sp!, {r3, lr}
	b _022D3F00
_022D3EE8:
	mov lr, r2, lsl #1
	ldrh ip, [r0, lr]
	add r2, r2, #1
	add r1, r1, ip
	strh r1, [r0, lr]
	mov r1, r1, lsr #0x10
_022D3F00:
	cmp r1, #0
	ldmeqia sp!, {r3, pc}
	cmp r2, r3
	blt _022D3EE8
	ldmia sp!, {r3, pc}
	arm_func_end Cpsi_Big_Add_Part

	arm_func_start Cpsi_Big_Mult
Cpsi_Big_Mult: ; 0x022D3F14
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov r8, r3
	mov sl, r1
	mov sb, r2
	mov r2, r8, lsl #1
	mov r1, #0
	str r0, [sp]
	bl MI_CpuFill8
	mov r0, sl
	mov r1, r8
	bl count_digits
	mov fp, r0
	mov r0, sb
	mov r1, r8
	bl count_digits
	str r0, [sp, #4]
	cmp r0, #0
	mov r5, #0
	addle sp, sp, #8
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D3F68:
	mov r6, #0
	sub r7, r8, r5
	mov r4, r5, lsl #1
	b _022D3F9C
_022D3F78:
	mov r0, r6, lsl #1
	ldrh r3, [sl, r0]
	ldrh r1, [sb, r4]
	ldr r0, [sp]
	add r2, r5, r6
	mul r1, r3, r1
	mov r3, r8
	bl Cpsi_Big_Add_Part
	add r6, r6, #1
_022D3F9C:
	cmp r6, fp
	cmplt r6, r7
	blt _022D3F78
	ldr r0, [sp, #4]
	add r5, r5, #1
	cmp r5, r0
	blt _022D3F68
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Cpsi_Big_Mult

	arm_func_start Cpsi_Big_Mult_Small
Cpsi_Big_Mult_Small: ; 0x022D3FC0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r1
	mov r4, r3
	mov r7, r0
	mov r0, r6
	mov r1, r4
	mov r5, r2
	bl count_digits
	mov r3, #0
	mov ip, r3
	cmp r0, #0
	ble _022D4010
_022D3FF0:
	mov r2, ip, lsl #1
	ldrh r1, [r6, r2]
	add ip, ip, #1
	cmp ip, r0
	mla r1, r5, r1, r3
	strh r1, [r7, r2]
	mov r3, r1, lsr #0x10
	blt _022D3FF0
_022D4010:
	cmp ip, r4
	movlt r0, ip, lsl #1
	addlt ip, ip, #1
	sub r1, r4, ip
	strlth r3, [r7, r0]
	mov r2, r1, lsl #1
	add r0, r7, ip, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end Cpsi_Big_Mult_Small

	arm_func_start Cpsi_Big_Sqr
Cpsi_Big_Sqr: ; 0x022D4038
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sb, r1
	mov r8, r2
	mov sl, r0
	mov r0, sb
	mov r1, r8
	bl count_digits
	mov fp, r0
	cmp r8, fp, lsl #1
	mov r0, fp, lsl #1
	ble _022D4078
	sub r1, r8, r0
	add r0, sl, r0, lsl #1
	mov r2, r1, lsl #1
	mov r1, #0
	bl MI_CpuFill8
_022D4078:
	cmp fp, #0
	mov r4, #0
	ble _022D40CC
	mov r5, r4
	sub r2, r8, #1
_022D408C:
	cmp r5, r8
	bge _022D40CC
	mov r0, r4, lsl #1
	ldrh r3, [sb, r0]
	mov r0, r5, lsl #1
	cmp r5, r2
	mul r1, r3, r3
	strh r1, [sl, r0]
	beq _022D40CC
	add r4, r4, #1
	mov r1, r1, lsr #0x10
	add r0, sl, r0
	strh r1, [r0, #2]
	cmp r4, fp
	add r5, r5, #2
	blt _022D408C
_022D40CC:
	mov r6, #0
	cmp fp, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_022D40D8:
	mov r0, r6, lsl #1
	add r4, r6, #1
	str r0, [sp]
	b _022D4148
_022D40E8:
	mov r0, r4, lsl #1
	ldrh r1, [sb, r0]
	ldr r0, [sp]
	ldrh r0, [sb, r0]
	mul r7, r1, r0
	ldr r0, _022D4168 ; =0x7FFF8000
	cmp r7, r0
	mov r0, sl
	bhi _022D4120
	mov r2, r5
	mov r3, r8
	mov r1, r7, lsl #1
	bl Cpsi_Big_Add_Part
	b _022D4144
_022D4120:
	mov r1, r7
	mov r2, r5
	mov r3, r8
	bl Cpsi_Big_Add_Part
	mov r1, r7
	mov r2, r5
	mov r0, sl
	mov r3, r8
	bl Cpsi_Big_Add_Part
_022D4144:
	add r4, r4, #1
_022D4148:
	cmp r4, fp
	addlt r5, r6, r4
	cmplt r5, r8
	blt _022D40E8
	add r6, r6, #1
	cmp r6, fp
	blt _022D40D8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4168: .word 0x7FFF8000
	arm_func_end Cpsi_Big_Sqr

	arm_func_start get48bits_1
get48bits_1: ; 0x022D416C
	ldrh r1, [r0]
	mov r0, #0
	bx lr
	arm_func_end get48bits_1

	arm_func_start get48bits_2
get48bits_2: ; 0x022D4178
	ldrh r1, [r0]
	ldrh r0, [r0, #-2]
	mov r0, r0, lsl #0x10
	bx lr
	arm_func_end get48bits_2

	arm_func_start get48bits_3
get48bits_3: ; 0x022D4188
	ldrh r1, [r0]
	ldrh r2, [r0, #-2]
	ldrh r3, [r0, #-4]
	orr r0, r3, r2, lsl #16
	bx lr
	arm_func_end get48bits_3

	arm_func_start get64bits
get64bits: ; 0x022D419C
	ldrh r2, [r0]
	ldrh r3, [r0, #-2]
	orr r1, r3, r2, lsl #16
	ldrh r2, [r0, #-4]
	ldrh r3, [r0, #-6]
	orr r0, r3, r2, lsl #16
	bx lr
	arm_func_end get64bits

	arm_func_start Cpsi_Big_Div
Cpsi_Big_Div: ; 0x022D41B8
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x20
	ldr sb, [sp, #0x48]
	ldr r8, [sp, #0x4c]
	str r1, [sp, #4]
	add r6, r8, sb, lsl #1
	str r0, [sp]
	mov sl, r2
	mov r0, r6
	mov r2, sb, lsl #2
	mov r1, #0
	str r3, [sp, #8]
	add r7, r6, sb, lsl #1
	bl MI_CpuFill8
	ldr r0, [sp, #4]
	mov r1, sb
	bl count_digits
	mov fp, r0
	mov r0, sl
	mov r1, sb
	bl count_digits
	mov r5, r0
	cmp fp, #0
	cmpgt r5, #0
	ble _022D4350
	sub r0, sb, fp
	add r0, r5, r0
	sub r4, r0, #1
	cmp r4, sb
	blt _022D4244
	ldr r0, [sp, #4]
	mov r1, r7
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
	b _022D4350
_022D4244:
	ldr r0, [sp, #4]
	add r1, r6, r4, lsl #1
	mov r2, fp, lsl #1
	bl MI_CpuCopy8
	cmp r5, #2
	ble _022D4278
	add r0, sl, r5, lsl #1
	sub r0, r0, #2
	mov fp, r5, lsl #1
	bl get48bits_3
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
	b _022D42AC
_022D4278:
	add r0, sl, r5, lsl #1
	cmp r5, #1
	sub r0, r0, #2
	ble _022D429C
	mov fp, r5, lsl #1
	bl get48bits_2
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
	b _022D42AC
_022D429C:
	mov fp, r5, lsl #1
	bl get48bits_1
	str r0, [sp, #0x18]
	str r1, [sp, #0x10]
_022D42AC:
	cmp r4, sb
	bge _022D4350
	mov r0, sb, lsl #1
	sub r0, r0, #1
	mov r0, r0, lsl #1
	str r0, [sp, #0x14]
_022D42C4:
	ldr r2, [sp, #0x14]
	mov r1, r6
	add r0, r6, #2
	bl memmove
	add r0, r7, fp
	bl get64bits
	ldr r2, [sp, #0x18]
	ldr r3, [sp, #0x10]
	bl _ll_udiv
	mov r5, r0
	ldr r0, _022D4394 ; =0x0000FFFF
	cmp r5, r0
	movhi r5, r0
_022D42F8:
	mov r2, r5, lsl #0x10
	mov r0, r8
	mov r1, sl
	mov r2, r2, lsr #0x10
	mov r3, sb
	bl Cpsi_Big_Mult_Small
	mov r0, r7
	mov r1, r8
	mov r2, sb
	bl Cpsi_Big_Compare
	cmp r0, #0
	sublt r5, r5, #1
	blt _022D42F8
	mov r0, r7
	mov r1, r7
	mov r2, r8
	mov r3, sb
	bl Cpsi_Big_Sub
	strh r5, [r6]
	add r4, r4, #1
	cmp r4, sb
	blt _022D42C4
_022D4350:
	ldr r0, [sp]
	cmp r0, #0
	beq _022D436C
	ldr r1, [sp]
	mov r0, r6
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
_022D436C:
	ldr r0, [sp, #8]
	cmp r0, #0
	addeq sp, sp, #0x20
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp, #8]
	mov r0, r7
	mov r2, sb, lsl #1
	bl MI_CpuCopy8
	add sp, sp, #0x20
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4394: .word 0x0000FFFF
	arm_func_end Cpsi_Big_Div

	arm_func_start Cpsi_Big_Power
Cpsi_Big_Power: ; 0x022D4398
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0xc
	ldr r4, _022D4524 ; =CPSiAlloc
	mov r8, r3
	ldr r3, [r4]
	mov sl, r0
	mov r0, r8, lsl #3
	ldr r7, [sp, #0x30]
	str r1, [sp, #8]
	mov sb, r2
	blx r3
	movs r4, r0
	addeq sp, sp, #0xc
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	sub r1, r8, #1
	add r0, sl, #2
	mov r2, r1, lsl #1
	mov r1, #0
	add r5, r4, r8, lsl #1
	bl MI_CpuFill8
	mov r2, #1
	mov r0, sb
	mov r1, r8
	strh r2, [sl]
	bl count_digits
	sub r0, r8, r0
	mov r6, r0, lsl #4
	cmp r6, r8, lsl #4
	bhs _022D444C
	mov r2, #0x8000
_022D4410:
	sub r0, r8, r6, asr #4
	add r0, sb, r0, lsl #1
	ldrh r0, [r0, #-2]
	and r1, r6, #0xf
	tst r0, r2, lsr r1
	beq _022D4440
	ldr r0, [sp, #8]
	mov r1, sl
	mov r2, r8, lsl #1
	bl MI_CpuCopy8
	add r6, r6, #1
	b _022D444C
_022D4440:
	add r6, r6, #1
	cmp r6, r8, lsl #4
	blo _022D4410
_022D444C:
	cmp r6, r8, lsl #4
	bhs _022D450C
	mov fp, r8, lsl #1
_022D4458:
	mov r0, r4
	mov r1, sl
	mov r2, r8
	bl Cpsi_Big_Sqr
	mov r0, r4
	mov r1, sl
	mov r2, fp
	bl MI_CpuCopy8
	cmp r7, #0
	beq _022D449C
	str r8, [sp]
	mov r0, #0
	mov r1, sl
	mov r2, r7
	mov r3, sl
	str r5, [sp, #4]
	bl Cpsi_Big_Div
_022D449C:
	sub r0, r8, r6, asr #4
	add r0, sb, r0, lsl #1
	ldrh r1, [r0, #-2]
	and r2, r6, #0xf
	mov r0, #0x8000
	tst r1, r0, lsr r2
	beq _022D4500
	ldr r2, [sp, #8]
	mov r0, r4
	mov r1, sl
	mov r3, r8
	bl Cpsi_Big_Mult
	mov r0, r4
	mov r1, sl
	mov r2, fp
	bl MI_CpuCopy8
	cmp r7, #0
	beq _022D4500
	str r8, [sp]
	mov r0, #0
	mov r1, sl
	mov r2, r7
	mov r3, sl
	str r5, [sp, #4]
	bl Cpsi_Big_Div
_022D4500:
	add r6, r6, #1
	cmp r6, r8, lsl #4
	blo _022D4458
_022D450C:
	ldr r1, _022D4528 ; =CPSiFree
	mov r0, r4
	ldr r1, [r1]
	blx r1
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D4524: .word CPSiAlloc
_022D4528: .word CPSiFree
	arm_func_end Cpsi_Big_Power

	arm_func_start Cpsi_Big_Modinv
Cpsi_Big_Modinv: ; 0x022D452C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	ldr sb, [sp, #0x38]
	mov sl, r3
	add fp, sb, sl, lsl #1
	add r4, fp, sl, lsl #1
	add r5, r4, sl, lsl #1
	add r6, r5, sl, lsl #1
	add r7, r6, sl, lsl #1
	str r0, [sp, #8]
	mov r0, r1
	add r1, r7, sl, lsl #1
	str r1, [sp, #0x10]
	mov r8, sl, lsl #1
	str r2, [sp, #0xc]
	mov r1, sb
	mov r2, r8
	bl MI_CpuCopy8
	ldr r0, [sp, #0xc]
	mov r1, r4
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, #1
	strh r0, [r4, r8]
	mov r0, sb
	mov r1, sl
	bl Cpsi_Big_Sign
	cmp r0, #0
	ble _022D463C
_022D45A0:
	ldr r3, [sp, #0x10]
	str sl, [sp]
	str r3, [sp, #4]
	mov r0, fp
	mov r1, r4
	mov r2, sb
	mov r3, r7
	bl Cpsi_Big_Div
	mov r0, sb
	mov r1, r4
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, sb
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, fp
	mov r2, r5
	mov r3, sl
	bl Cpsi_Big_Mult
	mov r0, r7
	mov r1, r6
	mov r2, r7
	mov r3, sl
	bl Cpsi_Big_Sub
	mov r0, r5
	mov r1, r6
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, r7
	mov r1, r5
	mov r2, r8
	bl MI_CpuCopy8
	mov r0, sb
	mov r1, sl
	bl Cpsi_Big_Sign
	cmp r0, #0
	bgt _022D45A0
_022D463C:
	ldr r2, [sp, #0xc]
	mov r0, r6
	mov r1, r6
	mov r3, sl
	bl Cpsi_Big_Add
	ldr r2, [sp, #0xc]
	ldr r3, [sp, #8]
	ldr r4, [sp, #0x10]
	str sl, [sp]
	mov r1, r6
	mov r0, #0
	str r4, [sp, #4]
	bl Cpsi_Big_Div
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end Cpsi_Big_Modinv

	arm_func_start Cpsi_Big_Montmult
Cpsi_Big_Montmult: ; 0x022D4678
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r6, r3
	mov r4, r6, lsl #1
	mov r8, r2
	mov r2, r4
	mov r7, r0
	mov sb, r1
	ldr r5, [sp, #0x20]
	bl MI_CpuCopy8
	cmp r8, #1
	bne _022D46B8
	mov r0, r7
	mov r1, sb
	mov r2, r6
	bl Cpsi_Big_Sqr
	b _022D46D4
_022D46B8:
	cmp r8, #0
	beq _022D46D4
	mov r0, r7
	mov r1, sb
	mov r2, r8
	mov r3, r6
	bl Cpsi_Big_Mult
_022D46D4:
	ldr r0, [sp, #0x2c]
	ldr r2, [sp, #0x28]
	mov r1, r7
	mov r3, r5
	bl Cpsi_Big_Mult
	sub r1, r6, r5
	ldr r0, [sp, #0x2c]
	mov r8, r1, lsl #1
	mov r2, r8
	add r0, r0, r5, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, [sp, #0x30]
	ldr r1, [sp, #0x2c]
	ldr r2, [sp, #0x24]
	mov r3, r6
	bl Cpsi_Big_Mult
	mov r0, r7
	mov r1, r7
	ldr r2, [sp, #0x30]
	mov r3, r6
	bl Cpsi_Big_Add
	mov r2, r8
	mov r0, r7
	add r1, r7, r5, lsl #1
	bl memmove
	add r0, r7, r6, lsl #1
	sub r0, r0, r5, lsl #1
	mov r2, r5, lsl #1
	mov r1, #0
	bl MI_CpuFill8
	mov r0, r7
	ldr r1, [sp, #0x24]
	mov r2, r6
	bl Cpsi_Big_Compare
	cmp r0, #0
	beq _022D4774
	cmp r0, #1
	beq _022D4788
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D4774:
	mov r0, r7
	mov r2, r4
	mov r1, #0
	bl MI_CpuFill8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_022D4788:
	ldr r2, [sp, #0x24]
	mov r0, r7
	mov r1, r7
	mov r3, r6
	bl Cpsi_Big_Sub
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end Cpsi_Big_Montmult

	arm_func_start Cpsi_Big_Montpower
Cpsi_Big_Montpower: ; 0x022D47A0
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x2c
	mov sl, r3
	mov r3, #0x16
	mul r4, sl, r3
	ldr r3, _022D49A4 ; =CPSiAlloc
	mov fp, r0
	ldr r3, [r3]
	mov r0, r4
	ldr sb, [sp, #0x50]
	str r1, [sp, #0x14]
	str r2, [sp, #0x18]
	blx r3
	str r0, [sp, #0x28]
	cmp r0, #0
	addeq sp, sp, #0x2c
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r2, r4
	mov r1, #0
	bl MI_CpuFill8
	ldr r0, [sp, #0x28]
	mov r1, sl
	add r6, r0, sl, lsl #1
	add r0, r6, sl, lsl #1
	add r7, r0, sl, lsl #1
	add r8, r7, sl, lsl #1
	str r0, [sp, #0x24]
	add r0, r8, sl, lsl #1
	str r0, [sp, #0x20]
	add r5, r0, sl, lsl #1
	mov r0, sb
	bl count_digits
	mov r4, r0
	ldr r0, [sp, #0x28]
	mov r2, #1
	mov r1, r4, lsl #1
	strh r2, [r0, r1]
	ldr r0, [sp, #0x24]
	ldr r1, [sp, #0x28]
	str r0, [sp]
	mov r0, r6
	mov r2, sb
	mov r3, sl
	bl Cpsi_Big_Modinv
	ldr r1, [sp, #0x28]
	mov r0, r7
	mov r2, r6
	mov r3, sl
	bl Cpsi_Big_Mult
	mov r0, r6
	mov r1, r7
	mov r2, #1
	mov r3, sl
	bl Cpsi_Big_Sub_Small
	str sl, [sp]
	mov r0, r6
	mov r1, r6
	mov r2, sb
	mov r3, #0
	str r5, [sp, #4]
	bl Cpsi_Big_Div
	ldr r1, [sp, #0x14]
	ldr r0, [sp, #0x24]
	ldr r2, [sp, #0x28]
	mov r3, sl
	bl Cpsi_Big_Mult
	ldr r1, [sp, #0x24]
	str sl, [sp]
	mov r0, #0
	mov r2, sb
	mov r3, r1
	str r5, [sp, #4]
	bl Cpsi_Big_Div
	str sl, [sp]
	ldr r1, [sp, #0x28]
	mov r0, #0
	mov r2, sb
	mov r3, fp
	str r5, [sp, #4]
	bl Cpsi_Big_Div
	movs r0, r4, lsl #4
	mov r5, #0
	str r0, [sp, #0x1c]
	beq _022D4968
_022D48F0:
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	mov r0, fp
	mov r2, #1
	mov r3, sl
	str r8, [sp, #0x10]
	bl Cpsi_Big_Montmult
	ldr r1, [sp, #0x18]
	sub r2, r4, r5, asr #4
	add r1, r1, r2, lsl #1
	ldrh r2, [r1, #-2]
	and r0, r5, #0xf
	mov r1, #0x8000
	tst r2, r1, lsr r0
	beq _022D4958
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	ldr r2, [sp, #0x24]
	mov r0, fp
	mov r3, sl
	str r8, [sp, #0x10]
	bl Cpsi_Big_Montmult
_022D4958:
	ldr r0, [sp, #0x1c]
	add r5, r5, #1
	cmp r5, r0
	blo _022D48F0
_022D4968:
	stmia sp, {r4, sb}
	str r6, [sp, #8]
	str r7, [sp, #0xc]
	ldr r1, [sp, #0x20]
	mov r0, fp
	mov r3, sl
	mov r2, #0
	str r8, [sp, #0x10]
	bl Cpsi_Big_Montmult
	ldr r1, _022D49A8 ; =CPSiFree
	ldr r0, [sp, #0x28]
	ldr r1, [r1]
	blx r1
	add sp, sp, #0x2c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022D49A4: .word CPSiAlloc
_022D49A8: .word CPSiFree
	arm_func_end Cpsi_Big_Montpower

	arm_func_start Cpsi_Big_From_Char
Cpsi_Big_From_Char: ; 0x022D49AC
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r2
	mov r2, r3, lsl #1
	mov r1, #0
	mov r4, r0
	bl MI_CpuFill8
	sub r0, r5, #1
	cmp r5, #1
	add r6, r6, r0
	ble _022D49F8
_022D49D8:
	ldrb r1, [r6]
	ldrb r0, [r6, #-1]
	sub r5, r5, #2
	cmp r5, #1
	add r0, r1, r0, lsl #8
	strh r0, [r4], #2
	sub r6, r6, #2
	bgt _022D49D8
_022D49F8:
	cmp r5, #0
	ldrgtb r0, [r6]
	strgth r0, [r4]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end Cpsi_Big_From_Char

	arm_func_start Cpsi_Char_From_Big
Cpsi_Char_From_Big: ; 0x022D4A08
	sub r3, r2, #1
	cmp r2, #1
	add r0, r0, r3
	ble _022D4A3C
_022D4A18:
	ldrh r3, [r1]
	sub ip, r0, #1
	sub r2, r2, #2
	strb r3, [r0], #-2
	ldrh r3, [r1], #2
	cmp r2, #1
	mov r3, r3, asr #8
	strb r3, [ip]
	bgt _022D4A18
_022D4A3C:
	cmp r2, #0
	ldrgth r1, [r1]
	strgtb r1, [r0]
	bx lr
	arm_func_end Cpsi_Char_From_Big
