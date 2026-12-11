	.include "asm/macros.inc"
	.include "include/ssl_ssl.inc"

	.text

	arm_local_func_start find_session_from_id
find_session_from_id: ; 0x022CFAEC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r7, r0
	bl OS_DisableInterrupts
	mov r4, #0
	ldr r6, _022CFB7C ; =session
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
_022CFB7C: .word session
	arm_func_end find_session_from_id

	arm_local_func_start find_session_from_IP
find_session_from_IP: ; 0x022CFB80
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	bl OS_DisableInterrupts
	mov r1, #0
	ldr r5, _022CFC1C ; =session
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
_022CFC1C: .word session
	arm_func_end find_session_from_IP

	arm_local_func_start cache_session
cache_session: ; 0x022CFC20
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r8, r0
	mov r7, r1
	mov r6, r2
	bl OS_DisableInterrupts
	mov r4, r0
	bl OS_GetTick
	ldr sb, _022CFD08 ; =session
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
_022CFD08: .word session
	arm_func_end cache_session

	arm_local_func_start purge_session
purge_session: ; 0x022CFD0C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r8, r0
	bl OS_DisableInterrupts
	ldr r7, _022CFD70 ; =session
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
_022CFD70: .word session
	arm_func_end purge_session

	arm_local_func_start date2sec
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

	arm_func_start CPS_GetSslHandshakePriority
CPS_GetSslHandshakePriority: ; 0x022CFDAC
	ldr r0, _022CFDB8 ; =pairlist
	ldr r0, [r0, #4]
	bx lr
	.align 2, 0
_022CFDB8: .word pairlist
	arm_func_end CPS_GetSslHandshakePriority

	arm_func_start CPS_SetSslHandshakePriority
CPS_SetSslHandshakePriority: ; 0x022CFDBC
	ldr r1, _022CFDC8 ; =pairlist
	str r0, [r1, #4]
	bx lr
	.align 2, 0
_022CFDC8: .word pairlist
	arm_func_end CPS_SetSslHandshakePriority

	arm_local_func_start enter_computebound
enter_computebound: ; 0x022CFDCC
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022CFE10 ; =pairlist
	ldr r0, [r0, #4]
	cmp r0, #0x20
	mvnhs r0, #0
	ldmhsia sp!, {r3, r4, r5, pc}
	ldr r0, _022CFE14 ; =OSi_ThreadInfo
	ldr r5, [r0, #4]
	mov r0, r5
	bl OS_GetThreadPriority
	ldr r1, _022CFE10 ; =pairlist
	mov r4, r0
	ldr r1, [r1, #4]
	mov r0, r5
	bl OS_SetThreadPriority
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CFE10: .word pairlist
_022CFE14: .word OSi_ThreadInfo
	arm_func_end enter_computebound

	arm_local_func_start exit_computebound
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

	arm_func_start CPS_SetRootCa
CPS_SetRootCa: ; 0x022CFE3C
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
	arm_func_end CPS_SetRootCa

	arm_local_func_start get_rootCA
get_rootCA: ; 0x022CFE64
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
	arm_func_end get_rootCA

	arm_local_func_start cert_item_len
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

	arm_local_func_start make_dn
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

	arm_local_func_start parse_time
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

	arm_local_func_start cert_item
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
	ldr sl, _022D04D8 ; =object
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
_022D04D8: .word object
	arm_func_end cert_item

	arm_local_func_start validate_signature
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
	bl CPSi_big_from_char
	ldr r1, [r7, #0x10]
	ldr r2, [r7, #0xc]
	mov r0, sb
	mov r3, r5
	bl CPSi_big_from_char
	ldr r1, [r7, #8]
	ldr r2, [r7, #4]
	mov r0, sl
	mov r3, r5
	bl CPSi_big_from_char
	bl enter_computebound
	mov r2, sb
	mov sb, r0
	mov r0, r4
	mov r1, r6
	mov r3, r5
	str sl, [sp]
	bl CPSi_big_power
	mov r0, sb
	bl exit_computebound
	ldr r2, [r7, #4]
	mov r0, r6
	mov r1, r4
	mov r3, r5
	bl CPSi_char_from_big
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

	arm_local_func_start auth_cert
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
	bl CPSi_md5_init
	ldr r1, [r5, #0x460]
	ldr r2, [r5, #0x464]
	add r0, r5, #0x3fc
	sub r2, r2, r1
	bl CPSi_md5_calc
	add r1, r5, #0x68
	add r0, r5, #0x3fc
	add r1, r1, #0x400
	bl CPSi_md5_result
	mov r0, #0x10
	str r0, [r5, #0x47c]
	b _022D0740
_022D0700:
	add r0, r5, #0x348
	bl CPSi_sha1_init
	ldr r1, [r5, #0x460]
	ldr r2, [r5, #0x464]
	add r0, r5, #0x348
	sub r2, r2, r1
	bl CPSi_sha1_calc
	add r1, r5, #0x68
	add r0, r5, #0x348
	add r1, r1, #0x400
	bl CPSi_sha1_result
	mov r0, #0x14
	str r0, [r5, #0x47c]
	b _022D0740
_022D0738:
	orr r0, r4, #3
	ldmia sp!, {r3, r4, r5, pc}
_022D0740:
	mov r0, r5
	add r1, r5, #0x5b0
	bl get_rootCA
	movs r1, r0
	orreq r0, r4, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl validate_signature
	orr r0, r4, r0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end auth_cert

	arm_local_func_start chars_till_end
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

	arm_local_func_start compare_fqdn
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

	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end compare_fqdn

	arm_local_func_start rcv_certificate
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

	arm_local_func_start rcv_server_hello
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

	arm_local_func_start has_method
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

	arm_local_func_start select_method
select_method: ; 0x022D0B1C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022D0B78 ; =pairlist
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
	ldr r0, _022D0B78 ; =pairlist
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
_022D0B78: .word pairlist
	arm_func_end select_method

	arm_local_func_start version_ok
version_ok: ; 0x022D0B7C
	cmp r0, #3
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end version_ok

	arm_local_func_start client_hello_v2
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

	arm_local_func_start client_hello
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

	arm_local_func_start decrypt_premaster_secret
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
	bl CPSi_big_from_char
	ldr r1, [sl, #0x1c]
	ldr r2, [sl, #0x18]
	mov r0, r6
	mov r3, r4
	bl CPSi_big_from_char
	ldr r1, [sl, #0xc]
	ldr r2, [sl, #8]
	mov r0, r8
	mov r3, r4
	bl CPSi_big_from_char
	bl enter_computebound
	str r0, [sp, #0x14]
	ldr r0, [sp, #0x10]
	str r8, [sp]
	mov r1, r5
	mov r2, r6
	mov r3, r4
	bl CPSi_big_montpower
	ldr r1, [sl, #0x24]
	ldr r2, [sl, #0x20]
	mov r0, r6
	mov r3, r4
	bl CPSi_big_from_char
	ldr r1, [sl, #0x14]
	ldr r2, [sl, #0x10]
	mov r0, r8
	mov r3, r4
	bl CPSi_big_from_char
	ldr r0, [sp, #0xc]
	mov r1, r5
	mov r2, r6
	mov r3, r4
	str r8, [sp]
	bl CPSi_big_montpower
	ldr r0, [sp, #0x14]
	bl exit_computebound
	ldr r1, [sp, #0x10]
	ldr r2, [sp, #0xc]
	mov r0, r5
	mov r3, r4
	bl CPSi_big_sub
	ldr r1, [sl, #0x2c]
	ldr r2, [sl, #0x28]
	mov r0, r6
	mov r3, r4
	bl CPSi_big_from_char
	mov r0, r7
	mov r1, r5
	mov r2, r6
	mov r3, r4
	bl CPSi_big_mult
	ldr r1, [sl, #0x14]
	ldr r2, [sl, #0x10]
	mov r0, r6
	mov r3, r4
	bl CPSi_big_from_char
	mov r0, r5
	mov r1, r7
	mov r2, r6
	mov r3, r4
	bl CPSi_big_mult
	ldr r2, [sp, #0xc]
	mov r0, r7
	mov r1, r5
	mov r3, r4
	bl CPSi_big_add
	ldr r1, [sl, #4]
	ldr r2, [sl]
	mov r0, r6
	mov r3, r4
	bl CPSi_big_from_char
	mov r0, r7
	mov r1, r4
	bl CPSi_big_sign
	cmp r0, #0
	bge _022D0EE4
	mov r0, r7
	mov r1, r4
	bl CPSi_big_negate
	mov r1, r7
	mov r2, r6
	mov r3, sb
	mov r0, #0
	stmia sp, {r4, fp}
	bl CPSi_big_div
	mov r0, sb
	mov r1, r6
	mov r2, sb
	mov r3, r4
	bl CPSi_big_sub
	b _022D0EFC
_022D0EE4:
	mov r1, r7
	mov r2, r6
	mov r3, sb
	mov r0, #0
	stmia sp, {r4, fp}
	bl CPSi_big_div
_022D0EFC:
	ldr r0, [sp, #8]
	mov r1, sb
	mov r3, r4
	mov r2, #0x30
	bl CPSi_char_from_big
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

	arm_local_func_start create_ms_sub
create_ms_sub: ; 0x022D0F30
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x14
	mov r4, r2
	mov r6, r0
	mov r5, r1
	add r0, r4, #0x348
	bl CPSi_sha1_init
	mov r0, r5
	bl strlen
	mov r2, r0
	mov r1, r5
	add r0, r4, #0x348
	bl CPSi_sha1_calc
	add r0, r4, #0x348
	mov r1, r4
	mov r2, #0x30
	bl CPSi_sha1_calc
	add r0, r4, #0x348
	add r1, r4, #0x34
	mov r2, #0x40
	bl CPSi_sha1_calc
	add r0, r4, #0x348
	add r1, sp, #0
	bl CPSi_sha1_result
	add r0, r4, #0x3fc
	bl CPSi_md5_init
	add r0, r4, #0x3fc
	mov r1, r4
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r4, #0x3fc
	add r1, sp, #0
	mov r2, #0x14
	bl CPSi_md5_calc
	add r0, r4, #0x3fc
	mov r1, r6
	bl CPSi_md5_result
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end create_ms_sub

	arm_local_func_start create_master_secret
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

	arm_local_func_start create_key_block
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
	bl CPSi_sha1_init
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
	bl CPSi_sha1_calc
	add r8, r8, #1
	cmp r8, r6
	blt _022D10CC
_022D10E8:
	add r0, sl, #0x348
	mov r1, sl
	mov r2, #0x30
	bl CPSi_sha1_calc
	add r0, sl, #0x348
	add r1, sl, #0x54
	mov r2, #0x20
	bl CPSi_sha1_calc
	add r0, sl, #0x348
	add r1, sl, #0x34
	mov r2, #0x20
	bl CPSi_sha1_calc
	add r0, sl, #0x348
	add r1, sp, #0xd
	bl CPSi_sha1_result
	add r0, sl, #0x3fc
	bl CPSi_md5_init
	add r0, sl, #0x3fc
	mov r1, sl
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, sl, #0x3fc
	add r1, sp, #0xd
	mov r2, #0x14
	bl CPSi_md5_calc
	ldr r1, [sp, #8]
	add r0, sl, #0x3fc
	add r1, r1, sb
	bl CPSi_md5_result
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
	bl CPSi_rc4_init
	ldr r1, [sl, #0xc0]
	add r0, sl, #0xc8
	mov r2, #0x10
	bl CPSi_rc4_init
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end create_key_block

	arm_local_func_start rcv_client_key_exchange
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

	arm_local_func_start finished_md5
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
	bl CPSi_md5_calc
	b _022D1270
_022D1264:
	ldr r1, _022D130C ; =ov00_0231892C
	add r0, r5, #0x3a4
	bl CPSi_md5_calc
_022D1270:
	mov r1, r5
	add r0, r5, #0x3a4
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x3a4
	mov r2, #0x30
	bl CPSi_md5_calc
	mov r1, r4
	add r0, r5, #0x3a4
	bl CPSi_md5_result
	add r0, r5, #0x3a4
	bl CPSi_md5_init
	add r0, r5, #0x3a4
	mov r1, r5
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r5, #0x3a4
	add r1, sp, #0
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r5, #0x3a4
	mov r1, r4
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, r5, #0x3a4
	mov r1, r4
	bl CPSi_md5_result
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D1308: .word ov00_02318924
_022D130C: .word ov00_0231892C
	arm_func_end finished_md5

	arm_local_func_start finished_sha1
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
	bl CPSi_sha1_calc
	b _022D134C
_022D1340:
	ldr r1, _022D13E8 ; =ov00_0231892C
	add r0, r5, #0x2ec
	bl CPSi_sha1_calc
_022D134C:
	mov r1, r5
	add r0, r5, #0x2ec
	mov r2, #0x30
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x2ec
	mov r2, #0x28
	bl CPSi_sha1_calc
	mov r1, r4
	add r0, r5, #0x2ec
	bl CPSi_sha1_result
	add r0, r5, #0x2ec
	bl CPSi_sha1_init
	add r0, r5, #0x2ec
	mov r1, r5
	mov r2, #0x30
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r5, #0x2ec
	add r1, sp, #0
	mov r2, #0x28
	bl CPSi_sha1_calc
	add r0, r5, #0x2ec
	mov r1, r4
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, r5, #0x2ec
	mov r1, r4
	bl CPSi_sha1_result
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022D13E4: .word ov00_02318924
_022D13E8: .word ov00_0231892C
	arm_func_end finished_sha1

	arm_local_func_start rcv_finished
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

	arm_local_func_start add1_be8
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

	arm_local_func_start decrypt
decrypt: ; 0x022D14D0
	stmdb sp!, {r4, lr}
	add r0, r0, #0x1e0
	mov r4, r2
	bl CPSi_rc4_crypt
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end decrypt

	arm_local_func_start make_plaintext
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
	bl CPSi_md5_init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x3fc
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r7, #0x3fc
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	add r1, r7, #0x2e4
	mov r2, #8
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	mov r1, r6
	mov r2, #1
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	add r1, r6, #3
	add r2, r4, #2
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	bl CPSi_md5_result
	add r0, r7, #0x3fc
	bl CPSi_md5_init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x3fc
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r7, #0x3fc
	add r1, sp, #0
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, r7, #0x3fc
	add r1, sp, #0x30
	bl CPSi_md5_result
	mov r5, #0x10
	b _022D16E4
_022D1608:
	sub r4, r4, #0x14
	mov r0, r4, asr #8
	strb r0, [r6, #3]
	strb r4, [r6, #4]
	add r0, r7, #0x348
	bl CPSi_sha1_init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x348
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r7, #0x348
	mov r2, #0x28
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	add r1, r7, #0x2e4
	mov r2, #8
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	mov r1, r6
	mov r2, #1
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	add r1, r6, #3
	add r2, r4, #2
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	bl CPSi_sha1_result
	add r0, r7, #0x348
	bl CPSi_sha1_init
	ldr r1, [r7, #0x1d4]
	add r0, r7, #0x348
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r7, #0x348
	add r1, sp, #0
	mov r2, #0x28
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, r7, #0x348
	add r1, sp, #0x30
	bl CPSi_sha1_result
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

	arm_local_func_start make_ciphertext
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
	bl CPSi_md5_init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x3fc
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x30
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x3fc
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r5, #0x3fc
	add r1, r5, #0x1cc
	mov r2, #8
	bl CPSi_md5_calc
	add r0, r5, #0x3fc
	mov r1, r4
	mov r2, #1
	bl CPSi_md5_calc
	add r0, r5, #0x3fc
	add r1, r4, #3
	add r2, r7, #2
	bl CPSi_md5_calc
	add r0, r5, #0x3fc
	add r1, r6, r7
	bl CPSi_md5_result
	add r0, r5, #0x3fc
	bl CPSi_md5_init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x3fc
	mov r2, #0x10
	bl CPSi_md5_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x30
	bl MI_CpuFill8
	add r0, r5, #0x3fc
	add r1, sp, #0
	mov r2, #0x30
	bl CPSi_md5_calc
	add r0, r5, #0x3fc
	add r1, r6, r7
	mov r2, #0x10
	bl CPSi_md5_calc
	add r1, r6, r7
	add r0, r5, #0x3fc
	bl CPSi_md5_result
	add r7, r7, #0x10
	b _022D18EC
_022D1820:
	add r0, r5, #0x348
	bl CPSi_sha1_init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x348
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x36
	mov r2, #0x28
	bl MI_CpuFill8
	add r1, sp, #0
	add r0, r5, #0x348
	mov r2, #0x28
	bl CPSi_sha1_calc
	add r0, r5, #0x348
	add r1, r5, #0x1cc
	mov r2, #8
	bl CPSi_sha1_calc
	add r0, r5, #0x348
	mov r1, r4
	mov r2, #1
	bl CPSi_sha1_calc
	add r0, r5, #0x348
	add r1, r4, #3
	add r2, r7, #2
	bl CPSi_sha1_calc
	add r0, r5, #0x348
	add r1, r6, r7
	bl CPSi_sha1_result
	add r0, r5, #0x348
	bl CPSi_sha1_init
	ldr r1, [r5, #0xbc]
	add r0, r5, #0x348
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r0, sp, #0
	mov r1, #0x5c
	mov r2, #0x28
	bl MI_CpuFill8
	add r0, r5, #0x348
	add r1, sp, #0
	mov r2, #0x28
	bl CPSi_sha1_calc
	add r0, r5, #0x348
	add r1, r6, r7
	mov r2, #0x14
	bl CPSi_sha1_calc
	add r1, r6, r7
	add r0, r5, #0x348
	bl CPSi_sha1_result
	add r7, r7, #0x14
_022D18EC:
	mov r0, r7, asr #8
	strb r0, [r4, #3]
	mov r2, r7
	add r0, r5, #0xc8
	add r1, r4, #5
	strb r7, [r4, #4]
	bl CPSi_rc4_crypt
	add r0, r5, #0x1d4
	bl add1_be8
	add r0, r7, #5
	add sp, sp, #0x30
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end make_ciphertext

	arm_local_func_start tcp_read_raw_nbytes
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

	arm_local_func_start update_digest
update_digest: ; 0x022D1988
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	add r0, r6, #0x2ec
	bl CPSi_sha1_calc
	mov r1, r5
	mov r2, r4
	add r0, r6, #0x3a4
	bl CPSi_md5_calc
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end update_digest

	arm_local_func_start parse_record_in_buf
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

	arm_local_func_start parse_record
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

	arm_local_func_start set_random
set_random: ; 0x022D1DD4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x74
	ldr r2, _022D1EF4 ; =pool_initialized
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
	bl CPS_SslAddRandomSeed
_022D1E38:
	cmp sb, #0
	mov r8, #0
	addle sp, sp, #0x74
	mov r1, #0x14
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r5, _022D1EFC ; =pool
	add r6, sp, #0x18
	mov fp, r1
	add r4, sp, #4
_022D1E5C:
	cmp r1, #0x14
	bne _022D1ED0
	mov r0, r6
	bl CPSi_sha1_init
	bl OS_DisableInterrupts
	mov r7, r0
	mov r0, r6
	mov r1, r5
	mov r2, fp
	bl CPSi_sha1_calc
	mov r0, r6
	mov r1, r4
	bl CPSi_sha1_result_prng
	ldr lr, _022D1F00 ; =pool + 0x13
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
_022D1EF4: .word pool_initialized
_022D1EF8: .word CPSiRand32ctx
_022D1EFC: .word pool
_022D1F00: .word pool + 0x13
	arm_func_end set_random

	arm_func_start CPS_SslAddRandomSeed
CPS_SslAddRandomSeed: ; 0x022D1F04
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x5c
	mov r6, r0
	add r0, sp, #0
	mov r5, r1
	bl CPSi_sha1_init
	bl OS_DisableInterrupts
	mov r4, r0
	ldr r1, _022D1F6C ; =pool
	add r0, sp, #0
	mov r2, #0x14
	bl CPSi_sha1_calc
	mov r1, r6
	mov r2, r5
	add r0, sp, #0
	bl CPSi_sha1_calc
	ldr r1, _022D1F6C ; =pool
	add r0, sp, #0
	bl CPSi_sha1_result
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r0, _022D1F70 ; =pool_initialized
	mov r1, #1
	strb r1, [r0]
	add sp, sp, #0x5c
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022D1F6C: .word pool
_022D1F70: .word pool_initialized
	arm_func_end CPS_SslAddRandomSeed

	arm_local_func_start send_change_cipher_spec_and_finished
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

	arm_local_func_start send_client_hello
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
	bl find_session_from_IP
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
	ldr r2, _022D2258 ; =pairlist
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
_022D2258: .word pairlist
_022D225C: .word CPSiFree
	arm_func_end send_client_hello

	arm_local_func_start send_client_key_exchange
send_client_key_exchange: ; 0x022D2260
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #8
	mov sl, r0
	ldr r4, [sl, #0xc]
	ldrb r0, [r4, #0x5ac]
	cmp r0, #0
	beq _022D2294
	mov r2, #0
	ldr r0, _022D2514 ; =alert_nocert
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
	bl CPSi_big_from_char
	add r0, r4, #0x198
	add r1, r0, #0x400
	ldr r2, [r4, #0x5a0]
	mov r0, fp
	mov r3, r7
	bl CPSi_big_from_char
	add r1, r4, #0x94
	mov r0, r6
	add r1, r1, #0x400
	mov r2, sb
	mov r3, r7
	bl CPSi_big_from_char
	bl enter_computebound
	str r6, [sp]
	mov r6, r0
	ldr r1, [sp, #4]
	mov r2, fp
	mov r3, r7
	mov r0, r5
	bl CPSi_big_power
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
_022D2514: .word alert_nocert
_022D2518: .word CPSiAlloc
_022D251C: .word CPSiFree
	arm_func_end send_client_key_exchange

	arm_local_func_start mustget_change_cipher_spec_and_finished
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

	arm_local_func_start ssl_connect_try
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
	bl CPSi_sha1_init
	add r0, r4, #0x3a4
	bl CPSi_md5_init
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

	arm_local_func_start try_fill_record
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
	ldr r0, _022D2B6C ; =id_string
	bl OSi_ReferSymbol
	ldr r0, _022D2B70 ; =OSi_ThreadInfo
	ldr r0, [r0, #4]
	ldr r0, [r0, #0xa4]
	cmp r0, #0
	strneb r4, [r0, #9]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D2B6C: .word id_string
_022D2B70: .word OSi_ThreadInfo
	arm_func_end CPS_SetSsl

	arm_func_start CPSi_SslPeriodical
CPSi_SslPeriodical: ; 0x022D2B74
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	mov r4, #0
	ldr r6, _022D2C48 ; =session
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
_022D2C48: .word session
_022D2C4C: .word 0x000003BD
_022D2C50: .word OSi_ThreadInfo
	arm_func_end CPSi_SslPeriodical

	arm_func_start CPSi_SslCleanup
CPSi_SslCleanup: ; 0x022D2C54
	ldr ip, _022D2C68 ; =MI_CpuFill8
	ldr r0, _022D2C6C ; =session
	mov r1, #0
	mov r2, #0x170
	bx ip
	.align 2, 0
_022D2C68: .word MI_CpuFill8
_022D2C6C: .word session
	arm_func_end CPSi_SslCleanup

	.section .version,4,1,4

id_string:
	.byte 0x5B, 0x53, 0x44, 0x4B
	.byte 0x2B, 0x55, 0x42, 0x49, 0x51, 0x55, 0x49, 0x54, 0x4F, 0x55, 0x53, 0x3A, 0x53, 0x53, 0x4C, 0x5D
	.byte 0x00, 0x00, 0x00, 0x00

	.rodata

alert_nocert:
	.byte 0x15, 0x03, 0x00, 0x00
	.byte 0x02, 0x01, 0x29, 0x00

	.data

ov00_023188C4:
	.byte 0x55, 0x04, 0x03, 0x00
ov00_023188C8:
	.byte 0xff, 0xff, 0xff, 0x00
pairlist:
	.byte 0x04, 0x00, 0x05, 0x00
ssl_handshake_priority:
	.byte 0xff, 0xff, 0xff, 0xff
object:
	.word ov00_023188C8
	.word ov00_023188F4
	.word ov00_023188EC
	.word ov00_02318900
	.word ov00_0231890C
	.word ov00_023188C4
ov00_023188EC:
	.byte 0x55, 0x08, 0x01, 0x01, 0x00, 0x00, 0x00, 0x00
ov00_023188F4:
	.byte 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x01, 0x00, 0x00, 0x00
ov00_02318900:
	.byte 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x04, 0x00, 0x00, 0x00
ov00_0231890C:
	.byte 0x2a, 0x86, 0x48, 0x86, 0xf7, 0x0d, 0x01, 0x01, 0x05, 0x00, 0x00, 0x00
ov00_02318918:
	.byte 0x41, 0x00, 0x00, 0x00
ov00_0231891C:
	.byte 0x42, 0x42, 0x00, 0x00
ov00_02318920:
	.byte 0x43, 0x43, 0x43, 0x00
ov00_02318924:
	.byte 0x53, 0x52, 0x56, 0x52, 0x00, 0x00, 0x00, 0x00
ov00_0231892C:
	.byte 0x43, 0x4c, 0x4e, 0x54, 0x00, 0x00, 0x00, 0x00

	.bss

pool_initialized:
	.space 0x4
cnt:
	.space 0x4
session:
	.space 0x170
pool:
	.space 0x14
