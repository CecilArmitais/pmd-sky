	.include "asm/macros.inc"
	.include "include/sb_queryengine.inc"

	.text

	arm_func_start FIFOAddRear
FIFOAddRear: ; 0x02314750
	ldr r2, [r0, #4]
	cmp r2, #0
	strne r1, [r2, #0x24]
	str r1, [r0, #4]
	mov r2, #0
	str r2, [r1, #0x24]
	ldr r2, [r0]
	cmp r2, #0
	streq r1, [r0]
	ldr r1, [r0, #8]
	add r1, r1, #1
	str r1, [r0, #8]
	bx lr
	arm_func_end FIFOAddRear

	arm_func_start FIFOGetFirst
FIFOGetFirst: ; 0x02314784
	ldr r2, [r0]
	cmp r2, #0
	beq _023147B0
	ldr r1, [r2, #0x24]
	str r1, [r0]
	cmp r1, #0
	moveq r1, #0
	streq r1, [r0, #4]
	ldr r1, [r0, #8]
	sub r1, r1, #1
	str r1, [r0, #8]
_023147B0:
	mov r0, r2
	bx lr
	arm_func_end FIFOGetFirst


	arm_func_start FIFORemove
FIFORemove: ; 0x023147B8
	ldr r2, [r0]
	mov r3, #0
	cmp r2, #0
	beq _0231481C
_023147C8:
	cmp r2, r1
	bne _0231480C
	cmp r3, #0
	ldrne r1, [r2, #0x24]
	strne r1, [r3, #0x24]
	ldr r1, [r0]
	cmp r1, r2
	ldreq r1, [r2, #0x24]
	streq r1, [r0]
	ldr r1, [r0, #4]
	cmp r1, r2
	streq r3, [r0, #4]
	ldr r1, [r0, #8]
	sub r1, r1, #1
	str r1, [r0, #8]
	mov r0, #1
	bx lr
_0231480C:
	mov r3, r2
	ldr r2, [r2, #0x24]
	cmp r2, #0
	bne _023147C8
_0231481C:
	mov r0, #0
	bx lr
	arm_func_end FIFORemove

	arm_func_start FIFOClear
FIFOClear: ; 0x02314824
	mov r1, #0
	str r1, [r0, #4]
	str r1, [r0]
	str r1, [r0, #8]
	bx lr
	arm_func_end FIFOClear

	arm_func_start QEStartQuery
QEStartQuery: ; 0x02314838
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x114
	mov r2, #2
	mov r4, r1
	strb r2, [sp, #0xd]
	mov r5, r0
	mov r6, #0
	bl current_time
	str r0, [r4, #0x1c]
	ldrb r1, [r4, #0x14]
	tst r1, #0x20
	bne _02314AD0
	ldr r0, [r5]
	cmp r0, #1
	bne _02314A00
	tst r1, #0x80
	beq _023148C0
	mov r2, #0xfe
	mov r1, #0xfd
	mov r0, #9
	strb r2, [sp, #0x14]
	strb r1, [sp, #0x15]
	strb r0, [sp, #0x16]
	ldrb r1, [r4, #0x1c]
	ldrb r0, [r4, #0x1d]
	add r3, sp, #0x17
	mov r2, #7
	strb r1, [r3]
	strb r0, [r3, #1]
	ldrb r1, [r4, #0x1e]
	ldrb r0, [r4, #0x1f]
	strb r1, [r3, #2]
	strb r0, [r3, #3]
	b _02314A70
_023148C0:
	ldr r0, [r4, #0x20]
	mov ip, r6
	mov r3, r0, lsr #0x18
	mov r2, r0, lsr #8
	mov lr, r0, lsl #8
	mov r6, r0, lsl #0x18
	mov r1, #0xfe
	mov r0, #0xfd
	strb r0, [sp, #0x15]
	and r3, r3, #0xff
	and r2, r2, #0xff00
	orr r2, r3, r2
	and lr, lr, #0xff0000
	and r3, r6, #0xff000000
	orr r2, lr, r2
	orrs r2, r3, r2
	str r2, [sp, #8]
	strb r1, [sp, #0x14]
	strb ip, [sp, #0x16]
	ldrb r2, [r4, #0x1c]
	ldrb r1, [r4, #0x1d]
	add r3, sp, #0x17
	add r0, ip, #7
	strb r2, [r3]
	strb r1, [r3, #1]
	ldrb r2, [r4, #0x1e]
	ldrb r1, [r4, #0x1f]
	strb r2, [r3, #2]
	strb r1, [r3, #3]
	beq _02314968
	add ip, sp, #8
	ldrb r3, [ip]
	ldrb r1, [ip, #1]
	add lr, sp, #0x14
	strb r3, [lr, r0]
	add r3, lr, r0
	strb r1, [r3, #1]
	ldrb r2, [ip, #2]
	ldrb r1, [ip, #3]
	add r0, r0, #4
	strb r2, [r3, #2]
	strb r1, [r3, #3]
_02314968:
	ldrb r1, [r4, #0x14]
	tst r1, #4
	beq _023149D0
	ldr r1, [r5, #0x40]
	add r2, sp, #0x14
	strb r1, [r2, r0]
	ldr r1, [r5, #0x40]
	mov r3, #0
	add r0, r0, #1
	cmp r1, #0
	ble _023149B4
_02314994:
	add r1, r5, r3
	ldrb r1, [r1, #0x2c]
	add r3, r3, #1
	strb r1, [r2, r0]
	ldr r1, [r5, #0x40]
	add r0, r0, #1
	cmp r3, r1
	blt _02314994
_023149B4:
	add r2, sp, #0x14
	mov r3, #0
	strb r3, [r2, r0]
	add r1, r0, #1
	strb r3, [r2, r1]
	add r2, r0, #2
	b _02314A70
_023149D0:
	add r3, sp, #0x14
	mov r2, #0xff
	strb r2, [r3, r0]
	add r1, r0, #1
	strb r2, [r3, r1]
	add r1, r0, #2
	strb r2, [r3, r1]
	add r1, r0, #3
	mov r2, #1
	strb r2, [r3, r1]
	add r2, r0, #4
	b _02314A70
_02314A00:
	tst r1, #4
	add ip, sp, #0x14
	beq _02314A44
	ldr r3, _02314AF8 ; =ov00_0231D360
	mov r2, #6
_02314A14:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	bne _02314A14
	ldrb r0, [r3]
	mov r2, #0xd
	strb r0, [ip]
	b _02314A70
_02314A44:
	ldr r3, _02314AFC ; =ov00_0231D370
	mov r2, #4
_02314A4C:
	ldrb r1, [r3]
	ldrb r0, [r3, #1]
	add r3, r3, #2
	strb r1, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r2, r2, #1
	bne _02314A4C
	mov r2, #8
_02314A70:
	ldr r1, [r4]
	ldr r0, [r5, #0x28]
	cmp r1, r0
	bne _02314AA0
	ldrb r0, [r4, #0x15]
	tst r0, #2
	beq _02314AA0
	ldr r0, [r4, #8]
	str r0, [sp, #0x10]
	ldrh r0, [r4, #0xc]
	strh r0, [sp, #0xe]
	b _02314AAC
_02314AA0:
	str r1, [sp, #0x10]
	ldrh r0, [r4, #4]
	strh r0, [sp, #0xe]
_02314AAC:
	add r1, sp, #0xc
	str r1, [sp]
	mov r0, #8
	str r0, [sp, #4]
	ldr r0, [r5, #0x20]
	add r1, sp, #0x14
	mov r3, #0
	bl sendto
	mov r6, #1
_02314AD0:
	cmp r6, #0
	moveq r0, #0
	addeq sp, sp, #0x114
	streq r0, [r4, #0x1c]
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r1, r4
	add r0, r5, #8
	bl FIFOAddRear
	add sp, sp, #0x114
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02314AF8: .word ov00_0231D360
_02314AFC: .word ov00_0231D370
	arm_func_end QEStartQuery

	arm_func_start SBEngineHaltUpdates
SBEngineHaltUpdates: ; 0x02314B00
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x14
	bl FIFOClear
	add r0, r4, #8
	bl FIFOClear
	ldmia sp!, {r4, pc}
	arm_func_end SBEngineHaltUpdates

	arm_func_start SBEngineCleanup
SBEngineCleanup: ; 0x02314B1C
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x20]
	bl closesocket
	mvn r1, #0
	add r0, r4, #0x14
	str r1, [r4, #0x20]
	bl FIFOClear
	add r0, r4, #8
	bl FIFOClear
	ldmia sp!, {r4, pc}
	arm_func_end SBEngineCleanup

	arm_func_start ParseSingleQR2Reply
ParseSingleQR2Reply: ; 0x02314B48
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r8, r2
	ldrsb r2, [r8]
	mov sl, r0
	mov sb, r1
	cmp r2, #0
	mov r7, r3
	cmpne r2, #9
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r0, [sb, #0x14]
	add r8, r8, #5
	sub r7, r7, #5
	tst r0, #0x80
	beq _02314BD0
	and r0, r0, #0x7f
	strb r0, [sb, #0x14]
	cmp r7, #0
	ble _02314CC0
	mov r0, r8
	bl atoi
	str r0, [sb, #0x20]
	mov r1, sb
	add r0, sl, #8
	bl FIFORemove
	mov r0, sl
	mov r1, sb
	bl QEStartQuery
	ldr r3, [sl, #0x48]
	ldr r4, [sl, #0x44]
	mov r2, sb
	mov r0, sl
	mov r1, #3
	blx r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02314BD0:
	tst r0, #4
	beq _02314C54
	ldr r0, [sl, #0x40]
	mov r4, #0
	cmp r0, #0
	ble _02314C44
	ldr fp, _02314D04 ; =ov00_0231CF68
_02314BEC:
	mov r0, r8
	mov r1, r7
	bl NTSLengthSB
	movs r5, r0
	bmi _02314C44
	add r6, sl, r4
	ldrb r0, [r6, #0x2c]
	ldr r0, [fp, r0, lsl #2]
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _02314C2C
	ldrb r1, [r6, #0x2c]
	mov r0, sb
	mov r2, r8
	ldr r1, [fp, r1, lsl #2]
	bl SBServerAddKeyValue
_02314C2C:
	ldr r0, [sl, #0x40]
	add r4, r4, #1
	cmp r4, r0
	add r8, r8, r5
	sub r7, r7, r5
	blt _02314BEC
_02314C44:
	ldrb r0, [sb, #0x14]
	orr r0, r0, #0x41
	strb r0, [sb, #0x14]
	b _02314CC0
_02314C54:
	ldrsb r0, [r8]
	cmp r0, #0
	beq _02314CA4
	ldr r0, _02314D08 ; =ov00_0231D37C
	mov r1, r8
	mov r2, #8
	bl strncmp
	cmp r0, #0
	bne _02314CA4
	mov r0, sb
	mov r1, r8
	mov r2, r7
	bl SBServerParseQR2FullKeysSplit
	ldrb r0, [sb, #0x28]
	cmp r0, #0xff
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r0, [sb, #0x14]
	orr r0, r0, #0x43
	strb r0, [sb, #0x14]
	b _02314CC0
_02314CA4:
	mov r0, sb
	mov r1, r8
	mov r2, r7
	bl SBServerParseQR2FullKeysSingle
	ldrb r0, [sb, #0x14]
	orr r0, r0, #0x43
	strb r0, [sb, #0x14]
_02314CC0:
	ldrb r0, [sb, #0x14]
	and r0, r0, #0xf3
	strb r0, [sb, #0x14]
	bl current_time
	ldr r2, [sb, #0x1c]
	mov r1, sb
	sub r0, r0, r2
	str r0, [sb, #0x1c]
	add r0, sl, #8
	bl FIFORemove
	ldr r3, [sl, #0x48]
	ldr r4, [sl, #0x44]
	mov r0, sl
	mov r2, sb
	mov r1, #0
	blx r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02314D04: .word ov00_0231CF68
_02314D08: .word ov00_0231D37C
	arm_func_end ParseSingleQR2Reply

	arm_func_start ParseSingleGOAReply
ParseSingleGOAReply: ; 0x02314D0C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	mov r7, r2
	mov r5, r0
	ldr r1, _02314DA0 ; =ov00_0231D388
	mov r0, r7
	bl strstr
	cmp r0, #0
	movne r6, #1
	moveq r6, #0
	mov r0, r4
	mov r1, r7
	bl SBServerParseKeyVals
	cmp r6, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r0, [r4, #0x14]
	tst r0, #4
	orrne r0, r0, #0x41
	orreq r0, r0, #0x42
	strb r0, [r4, #0x14]
	ldrb r0, [r4, #0x14]
	and r0, r0, #0xf3
	strb r0, [r4, #0x14]
	bl current_time
	ldr r2, [r4, #0x1c]
	mov r1, r4
	sub r0, r0, r2
	str r0, [r4, #0x1c]
	add r0, r5, #8
	bl FIFORemove
	ldr r3, [r5, #0x48]
	ldr ip, [r5, #0x44]
	mov r0, r5
	mov r2, r4
	mov r1, #0
	blx ip
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02314DA0: .word ov00_0231D388
	arm_func_end ParseSingleGOAReply

	arm_func_start ParseSingleICMPReply
ParseSingleICMPReply: ; 0x02314DA4
	mov r0, #1
	bx lr
	arm_func_end ParseSingleICMPReply

	arm_func_start ProcessIncomingReplies
ProcessIncomingReplies: ; 0x02314DAC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x14
	sub sp, sp, #0x800
	movs r8, r1
	mov r1, #8
	mov sb, r0
	str r1, [sp, #8]
	mov r7, #0
	ldreq r7, [sb, #0x20]
	mov r0, r7
	bl CanReceiveOnSocket
	cmp r0, #0
	addeq sp, sp, #0x14
	addeq sp, sp, #0x800
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
_02314DE8:
	add r0, sp, #0xc
	str r0, [sp]
	add r4, sp, #8
	ldr r2, _02314F3C ; =0x000007FF
	add r1, sp, #0x14
	mov r0, r7
	mov r3, #0
	str r4, [sp, #4]
	bl recvfrom
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	addeq sp, sp, #0x14
	addeq sp, sp, #0x800
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	add r4, sp, #0x14
	mov r0, #0
	strb r0, [r4, r5]
	ldr r6, [sb, #8]
	cmp r6, #0
	beq _02314F20
_02314E3C:
	cmp r8, #0
	beq _02314E60
	ldrb r0, [r6, #0x15]
	tst r0, #8
	beq _02314E60
	ldr r1, [r6, #0x10]
	ldr r0, [sp, #0x10]
	cmp r1, r0
	beq _02314EB8
_02314E60:
	ldr r3, [sp, #0x10]
	ldr r2, [r6]
	cmp r2, r3
	bne _02314E88
	ldrh r1, [r6, #4]
	ldrh r0, [sp, #0xe]
	cmp r1, r0
	beq _02314EB8
	cmp r8, #0
	bne _02314EB8
_02314E88:
	ldr r0, [sb, #0x28]
	cmp r2, r0
	bne _02314F14
	ldrb r0, [r6, #0x15]
	tst r0, #2
	beq _02314F14
	ldr r0, [r6, #8]
	cmp r0, r3
	ldreqh r1, [r6, #0xc]
	ldreqh r0, [sp, #0xe]
	cmpeq r1, r0
	bne _02314F14
_02314EB8:
	cmp r8, #0
	beq _02314EE0
	mov r0, sb
	mov r1, r6
	mov r2, r4
	mov r3, r5
	bl ParseSingleICMPReply
	cmp r0, #0
	bne _02314F20
	b _02314F14
_02314EE0:
	ldr r0, [sb]
	add r2, sp, #0x14
	cmp r0, #1
	mov r0, sb
	bne _02314F04
	mov r1, r6
	mov r3, r5
	bl ParseSingleQR2Reply
	b _02314F20
_02314F04:
	mov r1, r6
	mov r3, r5
	bl ParseSingleGOAReply
	b _02314F20
_02314F14:
	ldr r6, [r6, #0x24]
	cmp r6, #0
	bne _02314E3C
_02314F20:
	mov r0, r7
	bl CanReceiveOnSocket
	cmp r0, #0
	bne _02314DE8
	add sp, sp, #0x14
	add sp, sp, #0x800
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_02314F3C: .word 0x000007FF
	arm_func_end ProcessIncomingReplies

	arm_func_start TimeoutOldQueries
TimeoutOldQueries: ; 0x02314F40
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r0
	bl current_time
	ldr r3, [r6, #8]
	mov r5, r0
	cmp r3, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _02314FCC ; =0x000009C4
	mov r7, #1
_02314F64:
	ldr r0, [r3, #0x1c]
	add r0, r0, #0x1c4
	add r0, r0, #0x800
	cmp r5, r0
	ldmlsia sp!, {r3, r4, r5, r6, r7, pc}
	ldrb r2, [r3, #0x15]
	mov r0, r6
	mov r1, r7
	orr r2, r2, #0x10
	strb r2, [r3, #0x15]
	ldr r2, [r6, #8]
	str r4, [r2, #0x1c]
	ldr r3, [r6, #8]
	ldrb r2, [r3, #0x15]
	and r2, r2, #0xd3
	strb r2, [r3, #0x15]
	ldr r2, [r6, #8]
	ldr r3, [r6, #0x48]
	ldr ip, [r6, #0x44]
	blx ip
	add r0, r6, #8
	bl FIFOGetFirst
	ldr r3, [r6, #8]
	cmp r3, #0
	bne _02314F64
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02314FCC: .word 0x000009C4
	arm_func_end TimeoutOldQueries

	arm_func_start QueueNextQueries
QueueNextQueries: ; 0x02314FD0
	stmdb sp!, {r4, lr}
	mov r4, r0
	b _02314FF0
_02314FDC:
	add r0, r4, #0x14
	bl FIFOGetFirst
	mov r1, r0
	mov r0, r4
	bl QEStartQuery
_02314FF0:
	ldr r1, [r4, #0x10]
	ldr r0, [r4, #4]
	cmp r1, r0
	ldmgeia sp!, {r4, pc}
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	bgt _02314FDC
	ldmia sp!, {r4, pc}
	arm_func_end QueueNextQueries

	arm_func_start SBQueryEngineThink
SBQueryEngineThink: ; 0x02315010
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4, #0x10]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	mov r1, #0
	bl ProcessIncomingReplies
	mov r0, r4
	bl TimeoutOldQueries
	ldr r0, [r4, #0x1c]
	cmp r0, #0
	ble _02315048
	mov r0, r4
	bl QueueNextQueries
_02315048:
	ldr r0, [r4, #0x10]
	cmp r0, #0
	ldmneia sp!, {r4, pc}
	ldr r3, [r4, #0x48]
	ldr ip, [r4, #0x44]
	mov r0, r4
	mov r1, #2
	mov r2, #0
	blx ip
	ldmia sp!, {r4, pc}
	arm_func_end SBQueryEngineThink

	arm_func_start SBQueryEngineAddQueryKey
SBQueryEngineAddQueryKey: ; 0x02315070
	ldr r3, [r0, #0x40]
	cmp r3, #0x14
	bxge lr
	add r2, r3, #1
	str r2, [r0, #0x40]
	add r0, r0, r3
	strb r1, [r0, #0x2c]
	bx lr
	arm_func_end SBQueryEngineAddQueryKey

