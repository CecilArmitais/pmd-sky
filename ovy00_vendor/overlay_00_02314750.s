	.include "asm/macros.inc"
	.include "include/overlay_00_02314750.inc"

	.text

	arm_func_start FifoAddRear
FifoAddRear: ; 0x02314750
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
	arm_func_end FifoAddRear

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
	bl FifoAddRear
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
	bl SbServerParseQR2FullKeysSplit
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
	bl SbServerParseQR2FullKeysSingle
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

	arm_func_start RefStringHash
RefStringHash: ; 0x02315090
	ldr ip, _0231509C ; =StringHash
	ldr r0, [r0]
	bx ip
	.align 2, 0
_0231509C: .word StringHash
	arm_func_end RefStringHash

	arm_func_start RefStringCompare
RefStringCompare: ; 0x023150A0
	ldr ip, _023150B0 ; =strcasecmp
	ldr r0, [r0]
	ldr r1, [r1]
	bx ip
	.align 2, 0
_023150B0: .word strcasecmp
	arm_func_end RefStringCompare

	arm_func_start RefStringFree
RefStringFree: ; 0x023150B4
	ldr ip, _023150C0 ; =gsifree__cfg
	ldr r0, [r0]
	bx ip
	.align 2, 0
_023150C0: .word gsifree__cfg
	arm_func_end RefStringFree

	arm_func_start SBRefStrHash
SBRefStrHash: ; 0x023150C4
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _02315108
	ldr r0, _0231511C ; =RefStringCompare
	ldr ip, _02315120 ; =RefStringFree
	str r0, [sp]
	ldr r3, _02315124 ; =RefStringHash
	mov r0, #8
	mov r1, #0x64
	mov r2, #2
	str ip, [sp, #4]
	bl TableNew2
	ldr r1, _02315118 ; =ov00_023294F4
	str r0, [r1, #4]
_02315108:
	ldr r0, _02315118 ; =ov00_023294F4
	ldr r0, [r0, #4]
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315118: .word ov00_023294F4
_0231511C: .word RefStringCompare
_02315120: .word RefStringFree
_02315124: .word RefStringHash
	arm_func_end SBRefStrHash

	arm_func_start SBRefStrHashCleanup
SBRefStrHashCleanup: ; 0x02315128
	stmdb sp!, {r3, lr}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	bl TableCount_Gsi
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _02315164 ; =ov00_023294F4
	ldr r0, [r0, #4]
	bl TableFree
	ldr r0, _02315164 ; =ov00_023294F4
	mov r1, #0
	str r1, [r0, #4]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02315164: .word ov00_023294F4
	arm_func_end SBRefStrHashCleanup

	arm_func_start SBServerFree
SBServerFree: ; 0x02315168
	stmdb sp!, {r4, lr}
	ldr r4, [r0]
	ldr r0, [r4, #0x18]
	bl TableFree
	mov r1, #0
	mov r0, r4
	str r1, [r4, #0x18]
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end SBServerFree

	arm_func_start SBServerAddKeyValue
SBServerAddKeyValue: ; 0x0231518C
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r5, r0
	mov r4, r2
	mov r0, #0
	bl SBRefStr
	str r0, [sp]
	mov r1, r4
	mov r0, #0
	bl SBRefStr
	str r0, [sp, #4]
	ldr r0, [r5, #0x18]
	add r1, sp, #0
	bl TableEnter
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SBServerAddKeyValue

	arm_func_start SBServerAddIntKeyValue
SBServerAddIntKeyValue: ; 0x023151CC
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x14
	mov r4, r1
	mov r5, r0
	ldr r1, _02315200 ; =ov00_0231D3A0
	add r0, sp, #0
	bl OS_SPrintf
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl SBServerAddKeyValue
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02315200: .word ov00_0231D3A0
	arm_func_end SBServerAddIntKeyValue

	arm_func_start SbServerGetStringValueA
SbServerGetStringValueA: ; 0x02315204
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	cmp r0, #0
	mov r5, r2
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	str r1, [sp]
	ldr r0, [r0, #0x18]
	add r1, sp, #0
	bl TableLookup
	cmp r0, #0
	beq _0231524C
	ldr r4, [r0, #4]
	mov r0, r4
	bl strlen
	cmp r0, #0
	bne _02315258
_0231524C:
	add sp, sp, #8
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_02315258:
	mov r0, r4
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SbServerGetStringValueA

	arm_func_start SbServerGetIntValueA
SbServerGetIntValueA: ; 0x02315264
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	mov r4, r2
	mov r5, r1
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02315304 ; =ov00_0231D3A4
	mov r0, r5
	bl strcmp
	cmp r0, #0
	mov r0, r6
	bne _0231529C
	bl SBServerGetPing
	ldmia sp!, {r4, r5, r6, pc}
_0231529C:
	mov r1, r5
	mov r2, #0
	bl SbServerGetStringValueA
	cmp r0, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrsb r1, [r0]
	cmp r1, #0x2d
	movne r1, r0
	addeq r1, r0, #1
	ldrb r2, [r1]
	cmp r2, #0
	blt _023152D8
	cmp r2, #0x80
	blt _023152E0
_023152D8:
	mov r1, #0
	b _023152F0
_023152E0:
	ldr r1, _02315308 ; =_020AEDB0
	mov r2, r2, lsl #1
	ldrh r1, [r1, r2]
	and r1, r1, #8
_023152F0:
	cmp r1, #0
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	bl atoi
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02315304: .word ov00_0231D3A4
_02315308: .word _020AEDB0
	arm_func_end SbServerGetIntValueA

	arm_func_start SBServerGetPublicInetAddress
SBServerGetPublicInetAddress: ; 0x0231530C
	ldr r0, [r0]
	bx lr
	arm_func_end SBServerGetPublicInetAddress

	arm_func_start SBServerGetPublicQueryPort
SBServerGetPublicQueryPort: ; 0x02315314
	ldrh r0, [r0, #4]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	arm_func_end SBServerGetPublicQueryPort

	arm_func_start SBServerGetPublicQueryPortNBO
SBServerGetPublicQueryPortNBO: ; 0x02315338
	ldrh r0, [r0, #4]
	bx lr
	arm_func_end SBServerGetPublicQueryPortNBO

	arm_func_start SBServerHasPrivateAddress
SBServerHasPrivateAddress: ; 0x02315340
	ldrb r0, [r0, #0x15]
	and r0, r0, #2
	cmp r0, #2
	moveq r0, #1
	movne r0, #0
	bx lr
	arm_func_end SBServerHasPrivateAddress

	arm_func_start SBServerGetPrivateInetAddress
SBServerGetPrivateInetAddress: ; 0x02315358
	ldr r0, [r0, #8]
	bx lr
	arm_func_end SBServerGetPrivateInetAddress

	arm_func_start SBServerGetPrivateQueryPort
SBServerGetPrivateQueryPort: ; 0x02315360
	ldrh r0, [r0, #0xc]
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	bx lr
	arm_func_end SBServerGetPrivateQueryPort

	arm_func_start SbServerSetNext
SbServerSetNext: ; 0x02315384
	str r1, [r0, #0x24]
	bx lr
	arm_func_end SbServerSetNext

	arm_func_start SbServerGetNext
SbServerGetNext: ; 0x0231538C
	ldr r0, [r0, #0x24]
	bx lr
	arm_func_end SbServerGetNext

	arm_func_start CheckValidKey
CheckValidKey: ; 0x02315394
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	ldr r1, _023153F0 ; =ov00_02318768
	add r4, sp, #0
	ldr r2, [r1]
	ldr r1, [r1, #4]
	mov r6, r0
	str r2, [sp]
	str r1, [sp, #4]
	mov r5, #0
_023153BC:
	ldr r1, [r4, r5, lsl #2]
	mov r0, r6
	bl strcmp
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	add r5, r5, #1
	cmp r5, #2
	blo _023153BC
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023153F0: .word ov00_02318768
	arm_func_end CheckValidKey

	arm_func_start mytok
mytok: ; 0x023153F4
	cmp r0, #0
	ldrne r2, _02315454 ; =ov00_023294F4
	strne r0, [r2]
	ldr r2, _02315454 ; =ov00_023294F4
	ldr r0, [r2]
	mov ip, r0
	b _02315418
_02315410:
	add ip, ip, #1
	str ip, [r2]
_02315418:
	ldrsb r3, [ip]
	cmp r3, #0
	cmpne r3, r1
	bne _02315410
	cmp ip, r0
	moveq r0, #0
	cmp r3, #0
	bxeq lr
	ldr r1, _02315454 ; =ov00_023294F4
	mov r2, #0
	ldr r3, [r1]
	strb r2, [ip]
	add r2, r3, #1
	str r2, [r1]
	bx lr
	.align 2, 0
_02315454: .word ov00_023294F4
	arm_func_end mytok

	arm_func_start SBServerParseKeyVals
SBServerParseKeyVals: ; 0x02315458
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	add r0, r1, #1
	mov r1, #0x5c
	bl mytok
	movs r8, r0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, #0
	mov fp, #0x5c
	ldr r5, _023154E4 ; =ov00_0231D3AC
	mov r7, r4
	mov r6, fp
_02315488:
	mov r0, r7
	mov r1, r6
	bl mytok
	movs sb, r0
	mov r0, r8
	moveq sb, r5
	bl CheckValidKey
	cmp r0, #0
	beq _023154CC
	mov r0, r8
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _023154CC
	mov r0, sl
	mov r1, r8
	mov r2, sb
	bl SBServerAddKeyValue
_023154CC:
	mov r0, r4
	mov r1, fp
	bl mytok
	movs r8, r0
	bne _02315488
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023154E4: .word ov00_0231D3AC
	arm_func_end SBServerParseKeyVals

	arm_func_start SbServerParseQR2FullKeysSingle
SbServerParseQR2FullKeysSingle: ; 0x023154E8
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x8c
	mov sl, r1
	ldrsb r1, [sl]
	mov fp, r0
	mov sb, r2
	cmp r1, #0
	beq _0231557C
_02315508:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, sl
	sub sb, sb, r0
	add sl, sl, r0
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, sl
	add sl, sl, r0
	sub sb, sb, r0
	mov r0, r4
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _02315570
	mov r0, fp
	mov r1, r4
	mov r2, r5
	bl SBServerAddKeyValue
_02315570:
	ldrsb r0, [sl]
	cmp r0, #0
	bne _02315508
_0231557C:
	mov r0, #0
	add sl, sl, #1
	sub sb, sb, #1
	str r0, [sp]
_0231558C:
	cmp sb, #2
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r1, [sl]
	ldrb r0, [sl, #1]
	add r2, sp, #8
	add sl, sl, #2
	strb r1, [r2]
	strb r0, [r2, #1]
	ldrh r0, [sp, #8]
	str sl, [sp, #4]
	sub sb, sb, #2
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
	strh r0, [sp, #8]
	ldrsb r0, [sl]
	mov r5, #0
	cmp r0, #0
	beq _0231561C
_023155E4:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x8c
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0x64
	addgt sp, sp, #0x8c
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r1, [sl, r0]!
	add r5, r5, #1
	sub sb, sb, r0
	cmp r1, #0
	bne _023155E4
_0231561C:
	ldrh r0, [sp, #8]
	add sl, sl, #1
	sub sb, sb, #1
	cmp r0, #0
	mov r6, #0
	ble _023156B4
_02315634:
	ldr r8, [sp, #4]
	mov r7, #0
	cmp r5, #0
	ble _023156A4
_02315644:
	mov r0, sl
	mov r1, sb
	bl NTSLengthSB
	movs r4, r0
	addmi sp, sp, #0x8c
	ldmmiia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, _023156D0 ; =ov00_0231D3B0
	add r0, sp, #0xa
	mov r2, r8
	mov r3, r6
	bl OS_SPrintf
	mov r0, fp
	add r1, sp, #0xa
	mov r2, sl
	bl SBServerAddKeyValue
	mov r0, r8
	add sl, sl, r4
	sub sb, sb, r4
	bl strlen
	add r0, r0, #1
	add r7, r7, #1
	add r8, r8, r0
	cmp r7, r5
	blt _02315644
_023156A4:
	ldrh r0, [sp, #8]
	add r6, r6, #1
	cmp r6, r0
	blt _02315634
_023156B4:
	ldr r0, [sp]
	add r0, r0, #1
	str r0, [sp]
	cmp r0, #2
	blt _0231558C
	add sp, sp, #0x8c
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023156D0: .word ov00_0231D3B0
	arm_func_end SbServerParseQR2FullKeysSingle

	arm_func_start SbServerParseQR2FullKeysSplit
SbServerParseQR2FullKeysSplit: ; 0x023156D4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x84
	mov sb, r1
	ldrsb r1, [sb]
	mov sl, r0
	mov r8, r2
	cmp r1, #0
	mov r5, #0
	addeq sp, sp, #0x84
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, sb
	add sb, sb, r0
	sub r8, r8, r0
	ldr r0, _02315924 ; =ov00_0231D3B8
	bl strlen
	mov r2, r0
	ldr r0, _02315924 ; =ov00_0231D3B8
	mov r1, r4
	bl _msl_strnicmp__0208E248
	cmp r0, #0
	addne sp, sp, #0x84
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r8, #1
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrb r2, [sb], #1
	sub r8, r8, #1
	and r0, r2, #0x80
	cmp r0, #0x80
	eoreq r2, r2, #0x80
	moveq r5, #1
	cmp r2, #7
	addhi sp, sp, #0x84
	ldmhiia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r5, #1
	ldrneb r1, [sl, #0x28]
	movne r0, #1
	orrne r0, r1, r0, lsl r2
	bne _0231579C
	mov r0, #0xff
	mov r0, r0, lsl r2
	ldrb r1, [sl, #0x28]
	mov r0, r0, lsl #0x18
	orr r0, r1, r0, asr #24
_0231579C:
	cmp r8, #1
	addlt sp, sp, #0x84
	strb r0, [sl, #0x28]
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r8, #0
	addle sp, sp, #0x84
	ldmleia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023157B8:
	ldrsb r0, [sb], #1
	sub r8, r8, #1
	str r0, [sp]
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #2
	addgt sp, sp, #0x84
	ldmgtia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r0, [sb]
	cmp r0, #0
	beq _023158F8
	ldr fp, _02315928 ; =ov00_0231D3B0
	add r4, sp, #4
_023157F0:
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp]
	mov r6, sb
	cmp r1, #0
	add sb, sb, r0
	sub r8, r8, r0
	bne _02315868
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r5, sb
	add sb, sb, r0
	sub r8, r8, r0
	mov r0, r6
	bl qr2_internal_is_master_only_key
	cmp r0, #0
	bne _023158EC
	mov r0, sl
	mov r1, r6
	mov r2, r5
	bl SBServerAddKeyValue
	b _023158EC
_02315868:
	cmp r8, #1
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldrsb r5, [sb]
	ldrsb r0, [sb, #1]!
	sub r8, r8, #1
	cmp r0, #0
	beq _023158E0
_02315888:
	mov r0, sb
	mov r1, r8
	bl NTSLengthSB
	cmp r0, #0
	addlt sp, sp, #0x84
	ldmltia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r7, sb
	mov r1, fp
	mov r2, r6
	mov r3, r5
	add sb, sb, r0
	sub r8, r8, r0
	mov r0, r4
	bl OS_SPrintf
	mov r2, r7
	mov r0, sl
	mov r1, r4
	bl SBServerAddKeyValue
	add r5, r5, #1
	ldrsb r0, [sb]
	cmp r0, #0
	bne _02315888
_023158E0:
	cmp r8, #0
	addgt sb, sb, #1
	subgt r8, r8, #1
_023158EC:
	ldrsb r0, [sb]
	cmp r0, #0
	bne _023157F0
_023158F8:
	cmp r8, #0
	ble _02315914
	cmp r0, #0
	addne sp, sp, #0x84
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add sb, sb, #1
	sub r8, r8, #1
_02315914:
	cmp r8, #0
	bgt _023157B8
	add sp, sp, #0x84
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02315924: .word ov00_0231D3B8
_02315928: .word ov00_0231D3B0
	arm_func_end SbServerParseQR2FullKeysSplit

	arm_func_start StringHash
StringHash: ; 0x0231592C
	stmdb sp!, {r3, lr}
	ldrsb lr, [r0]
	mov ip, #0
	cmp lr, #0
	beq _0231596C
	ldr r3, _0231597C ; =_020AECB0
	ldr r2, _02315980 ; =0x9CCF9319
_02315948:
	cmp lr, #0
	blt _0231595C
	cmp lr, #0x80
	bge _0231595C
	ldrb lr, [r3, lr]
_0231595C:
	mla ip, r2, ip, lr
	ldrsb lr, [r0, #1]!
	cmp lr, #0
	bne _02315948
_0231596C:
	mov r0, ip
	bl _u32_div_f
	mov r0, r1
	ldmia sp!, {r3, pc}
	.align 2, 0
_0231597C: .word _020AECB0
_02315980: .word 0x9CCF9319
	arm_func_end StringHash

	arm_func_start KeyValFree
KeyValFree: ; 0x02315984
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r1, [r4]
	mov r0, #0
	bl SBReleaseStr
	ldr r1, [r4, #4]
	mov r0, #0
	bl SBReleaseStr
	ldmia sp!, {r4, pc}
	arm_func_end KeyValFree

	arm_func_start KeyValHashKey
KeyValHashKey: ; 0x023159A8
	ldr ip, _023159B4 ; =StringHash
	ldr r0, [r0]
	bx ip
	.align 2, 0
_023159B4: .word StringHash
	arm_func_end KeyValHashKey

	arm_func_start KeyValCompareKey
KeyValCompareKey: ; 0x023159B8
	stmdb sp!, {r3, lr}
	ldr r0, [r0]
	cmp r0, #0
	ldrne r1, [r1]
	cmpne r1, #0
	moveq r0, #1
	ldmeqia sp!, {r3, pc}
	bl strcasecmp
	ldmia sp!, {r3, pc}
	arm_func_end KeyValCompareKey

	arm_func_start SBServerGetPing
SBServerGetPing: ; 0x023159DC
	ldr r0, [r0, #0x1c]
	bx lr
	arm_func_end SBServerGetPing

	arm_func_start SBAllocServer
SBAllocServer: ; 0x023159E4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #8
	mov r0, #0x2c
	mov r6, r1
	mov r5, r2
	bl gsimalloc__cfg
	movs r4, r0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _02315A84 ; =KeyValCompareKey
	ldr ip, _02315A88 ; =KeyValFree
	str r1, [sp]
	mov r0, #8
	ldr r3, _02315A8C ; =KeyValHashKey
	mov r1, r0
	mov r2, #4
	str ip, [sp, #4]
	bl TableNew2
	str r0, [r4, #0x18]
	cmp r0, #0
	bne _02315A50
	mov r0, r4
	bl gsifree__cfg
	add sp, sp, #8
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_02315A50:
	mov r1, #0
	strb r1, [r4, #0x14]
	strb r1, [r4, #0x15]
	str r1, [r4, #0x24]
	str r1, [r4, #0x1c]
	str r1, [r4, #0x10]
	str r6, [r4]
	strh r5, [r4, #4]
	str r1, [r4, #8]
	mov r0, r4
	strh r1, [r4, #0xc]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_02315A84: .word KeyValCompareKey
_02315A88: .word KeyValFree
_02315A8C: .word KeyValHashKey
	arm_func_end SBAllocServer

	arm_func_start SBServerSetFlags
SBServerSetFlags: ; 0x02315A90
	strb r1, [r0, #0x15]
	bx lr
	arm_func_end SBServerSetFlags

	arm_func_start SBServerSetPrivateAddr
SBServerSetPrivateAddr: ; 0x02315A98
	str r1, [r0, #8]
	strh r2, [r0, #0xc]
	bx lr
	arm_func_end SBServerSetPrivateAddr

	arm_func_start SBServerSetICMPIP
SBServerSetICMPIP: ; 0x02315AA4
	str r1, [r0, #0x10]
	bx lr
	arm_func_end SBServerSetICMPIP

	arm_func_start SBServerSetState
SBServerSetState: ; 0x02315AAC
	strb r1, [r0, #0x14]
	bx lr
	arm_func_end SBServerSetState

	arm_func_start SBServerGetState
SBServerGetState: ; 0x02315AB4
	ldrb r0, [r0, #0x14]
	bx lr
	arm_func_end SBServerGetState

	arm_func_start SBIsNullServer
SBIsNullServer: ; 0x02315ABC
	ldr r1, _02315AD4 ; =ov00_023294F4
	ldr r1, [r1, #8]
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_02315AD4: .word ov00_023294F4
	arm_func_end SBIsNullServer

	arm_func_start ServerBrowserFree
ServerBrowserFree: ; 0x02315AD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x4c
	bl SBServerListCleanup
	mov r0, r4
	bl SBEngineCleanup
	mov r0, r4
	bl gsifree__cfg
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserFree

	arm_func_start ServerBrowserBeginUpdate2
ServerBrowserBeginUpdate2: ; 0x02315AFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x108
	ldr r8, [sp, #0x130]
	mov sl, r0
	str r1, [sp, #4]
	add r4, sp, #8
	mov sb, r3
	mov r1, #0x40
	mov r0, #0
_02315B20:
	strb r0, [r4]
	strb r0, [r4, #1]
	strb r0, [r4, #2]
	strb r0, [r4, #3]
	add r4, r4, #4
	subs r1, r1, #1
	bne _02315B20
	mov r5, #0
	str r2, [sl, #0x828]
	mov r6, r5
	str r5, [sl, #0x40]
	cmp r8, #0
	ble _02315BA8
	ldr r4, _02315C24 ; =ov00_0231CF68
	add fp, sp, #8
_02315B5C:
	ldrb r0, [sb, r6]
	ldr r7, [r4, r0, lsl #2]
	mov r0, r7
	bl strlen
	add r0, r5, r0
	add r0, r0, #1
	cmp r0, #0x100
	bge _02315BA8
	ldr r1, _02315C28 ; =ov00_0231D3C4
	mov r2, r7
	add r0, fp, r5
	bl OS_SPrintf
	add r5, r5, r0
	ldrb r1, [sb, r6]
	mov r0, sl
	bl SBQueryEngineAddQueryKey
	add r6, r6, #1
	cmp r6, r8
	blt _02315B5C
_02315BA8:
	ldr r4, [sp, #0x13c]
	ldr r2, [sp, #0x134]
	ldr r3, [sp, #0x138]
	add r1, sp, #8
	add r0, sl, #0x4c
	str r4, [sp]
	bl SbServerListConnectAndQuery
	cmp r0, #0
	addne sp, sp, #0x108
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp, #4]
	cmp r1, #0
	addne sp, sp, #0x108
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, #0xa
	b _02315BF8
_02315BE8:
	mov r0, r4
	bl msleep
	mov r0, sl
	bl ServerBrowserThink
_02315BF8:
	ldr r1, [sl, #0x4c]
	cmp r1, #3
	beq _02315BE8
	ldr r1, [sl, #0x10]
	cmp r1, #0
	addle sp, sp, #0x108
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	beq _02315BE8
	add sp, sp, #0x108
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02315C24: .word ov00_0231CF68
_02315C28: .word ov00_0231D3C4
	arm_func_end ServerBrowserBeginUpdate2

	arm_func_start ServerBrowserLimitUpdateA
ServerBrowserLimitUpdateA: ; 0x02315C2C
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	ldr lr, [sp, #0x18]
	ldr ip, [sp, #0x1c]
	str lr, [sp]
	str ip, [sp, #4]
	mov lr, #0x80
	ldr ip, [sp, #0x20]
	str lr, [sp, #8]
	str ip, [sp, #0xc]
	bl ServerBrowserBeginUpdate2
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end ServerBrowserLimitUpdateA

	arm_func_start ServerBrowserSendMessageToServerA
ServerBrowserSendMessageToServerA: ; 0x02315C60
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r0
	mov r6, r2
	mov r0, r1
	mov r4, r3
	bl inet_addr
	mov r3, r6, asr #8
	mov r2, r6, lsl #8
	ldr ip, [sp, #0x18]
	mov r1, r0
	str ip, [sp]
	and r3, r3, #0xff
	and r0, r2, #0xff00
	orr r0, r3, r0
	mov r2, r0, lsl #0x10
	mov r3, r4
	add r0, r5, #0x4c
	mov r2, r2, lsr #0x10
	bl SBSendMessageToServer
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end ServerBrowserSendMessageToServerA

	arm_func_start ServerBrowserSendNatNegotiateCookieToServerA
ServerBrowserSendNatNegotiateCookieToServerA: ; 0x02315CB8
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r6, r2
	mov r0, r1
	mov r4, r3
	bl inet_addr
	mov r3, r6, asr #8
	mov r2, r6, lsl #8
	mov r1, r0
	and r3, r3, #0xff
	and r0, r2, #0xff00
	orr r0, r3, r0
	mov r2, r0, lsl #0x10
	mov r3, r4
	add r0, r5, #0x4c
	mov r2, r2, lsr #0x10
	bl SBSendNatNegotiateCookieToServer
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ServerBrowserSendNatNegotiateCookieToServerA

	arm_func_start ServerBrowserThink
ServerBrowserThink: ; 0x02315D00
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SBQueryEngineThink
	add r0, r4, #0x4c
	bl SBListThink
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserThink

	arm_func_start ServerBrowserHalt
ServerBrowserHalt: ; 0x02315D18
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x4c
	bl SBServerListDisconnect
	mov r0, r4
	bl SBEngineHaltUpdates
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserHalt

	arm_func_start ServerBrowserClear
ServerBrowserClear: ; 0x02315D34
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ServerBrowserHalt
	add r0, r4, #0x4c
	bl SBServerListClear
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserClear

	arm_func_start ServerBrowserState
ServerBrowserState: ; 0x02315D4C
	ldr r1, [r0, #0x10]
	cmp r1, #0
	movgt r0, #2
	bxgt lr
	ldr r0, [r0, #0x4c]
	cmp r0, #3
	cmpne r0, #0
	moveq r0, #1
	bxeq lr
	cmp r0, #1
	moveq r0, #0
	movne r0, #3
	bx lr
	arm_func_end ServerBrowserState

	arm_func_start ServerBrowserGetServer
ServerBrowserGetServer: ; 0x02315D80
	ldr ip, _02315D8C ; =SBServerListNth
	add r0, r0, #0x4c
	bx ip
	.align 2, 0
_02315D8C: .word SBServerListNth
	arm_func_end ServerBrowserGetServer

	arm_func_start ServerBrowserGetMyPublicIPAddr
ServerBrowserGetMyPublicIPAddr: ; 0x02315D90
	ldr r0, [r0, #0x6f0]
	bx lr
	arm_func_end ServerBrowserGetMyPublicIPAddr

