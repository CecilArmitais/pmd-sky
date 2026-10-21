	.include "asm/macros.inc"
	.include "include/gstats.inc"

	.text

	arm_func_start value_for_key
value_for_key: ; 0x0230C4C4
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x100
	ldr lr, _0230C588 ; =ov00_02318660
	add ip, sp, #0
	mov r4, r0
	mov r3, #0x80
_0230C4DC:
	ldrb r2, [lr]
	ldrb r0, [lr, #1]
	add lr, lr, #2
	strb r2, [ip]
	strb r0, [ip, #1]
	add ip, ip, #2
	subs r3, r3, #1
	bne _0230C4DC
	ldr r2, _0230C58C ; =ov00_023289E8
	add r0, sp, #0
	ldr r3, [r2, #0x20]
	eor r3, r3, #1
	str r3, [r2, #0x20]
	bl strcat
	ldr r1, _0230C590 ; =ov00_0231BE4C
	add r0, sp, #0
	bl strcat
	add r1, sp, #0
	mov r0, r4
	bl strstr
	movs r4, r0
	addeq sp, sp, #0x100
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	add r0, sp, #0
	bl strlen
	ldr r1, _0230C58C ; =ov00_023289E8
	ldr r2, _0230C594 ; =ov00_02328C18
	ldr r1, [r1, #0x20]
	add r3, r4, r0
	add r0, r2, r1, lsl #8
	mov r2, r0
	b _0230C568
_0230C560:
	ldrsb r1, [r3], #1
	strb r1, [r2], #1
_0230C568:
	ldrsb r1, [r3]
	cmp r1, #0
	cmpne r1, #0x5c
	bne _0230C560
	mov r1, #0
	strb r1, [r2]
	add sp, sp, #0x100
	ldmia sp!, {r4, pc}
	.align 2, 0
_0230C588: .word ov00_02318660
_0230C58C: .word ov00_023289E8
_0230C590: .word ov00_0231BE4C
_0230C594: .word ov00_02328C18
	arm_func_end value_for_key

	arm_func_start value_for_key_safe
value_for_key_safe: ; 0x0230C598
	stmdb sp!, {r3, lr}
	bl value_for_key
	cmp r0, #0
	ldreq r0, _0230C5AC ; =ov00_0231BE48
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230C5AC: .word ov00_0231BE48
	arm_func_end value_for_key_safe

	arm_func_start SocketReadable
SocketReadable: ; 0x0230C5B0
	ldr ip, _0230C5B8 ; =CanReceiveOnSocket
	bx ip
	.align 2, 0
_0230C5B8: .word CanReceiveOnSocket
	arm_func_end SocketReadable

	arm_func_start FindFinal
FindFinal: ; 0x0230C5BC
	sub r3, r1, #6
	mov r2, r0
	cmp r3, #0
	ble _0230C61C
_0230C5CC:
	ldrsb r1, [r2]
	cmp r1, #0x5c
	ldreqsb r1, [r2, #1]
	cmpeq r1, #0x66
	ldreqsb r1, [r2, #2]
	cmpeq r1, #0x69
	ldreqsb r1, [r2, #3]
	cmpeq r1, #0x6e
	ldreqsb r1, [r2, #4]
	cmpeq r1, #0x61
	ldreqsb r1, [r2, #5]
	cmpeq r1, #0x6c
	ldreqsb r1, [r2, #6]
	cmpeq r1, #0x5c
	moveq r0, r2
	bxeq lr
	add r2, r2, #1
	sub r1, r2, r0
	cmp r1, r3
	blt _0230C5CC
_0230C61C:
	mov r0, #0
	bx lr
	arm_func_end FindFinal

	arm_func_start FindRequest
FindRequest: ; 0x0230C624
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r3, _0230C6A4 ; =ov00_023289E8
	mov r7, r0
	ldr r0, [r3, #0x14]
	mov r6, r1
	cmp r0, #0
	mov r5, r2
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	mov r4, #0
	bl ArrayLength
	cmp r0, #0
	ble _0230C69C
	ldr r8, _0230C6A4 ; =ov00_023289E8
_0230C65C:
	ldr r0, [r8, #0x14]
	mov r1, r4
	bl ArrayNth
	ldr r1, [r0]
	cmp r1, r7
	ldreq r1, [r0, #4]
	cmpeq r1, r6
	ldreq r0, [r0, #8]
	cmpeq r0, r5
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r0, [r8, #0x14]
	add r4, r4, #1
	bl ArrayLength
	cmp r4, r0
	blt _0230C65C
_0230C69C:
	mvn r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230C6A4: .word ov00_023289E8
	arm_func_end FindRequest

	arm_func_start ProcessPlayerAuth
ProcessPlayerAuth: ; 0x0230C6A8
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	ldr r1, _0230C748 ; =ov00_0231BE50
	mov r6, r0
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C74C ; =ov00_0231BE58
	mov r0, r6
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C750 ; =ov00_0231BE5C
	mov r0, r6
	bl value_for_key_safe
	mov r6, r0
	mov r0, #0
	mov r1, r4
	mov r2, r0
	bl FindRequest
	mov r4, r0
	mvn r0, #0
	cmp r4, r0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r0, _0230C754 ; =ov00_023289E8
	mov r1, r4
	ldr r0, [r0, #0x14]
	bl ArrayNth
	cmp r5, #0
	movgt r1, #1
	str r5, [r0, #8]
	mov r2, #0
	movle r1, #0
	mov r0, r4
	mov r3, r6
	str r2, [sp]
	bl CallReqCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_0230C748: .word ov00_0231BE50
_0230C74C: .word ov00_0231BE58
_0230C750: .word ov00_0231BE5C
_0230C754: .word ov00_023289E8
	arm_func_end ProcessPlayerAuth

	arm_func_start ProcessGetPid
ProcessGetPid: ; 0x0230C758
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _0230C7D8 ; =ov00_0231BE64
	mov r5, r0
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C7DC ; =ov00_0231BE58
	mov r0, r5
	bl value_for_key_safe
	bl atoi
	mov r1, r0
	mov r0, #3
	mov r2, #0
	bl FindRequest
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, _0230C7E0 ; =ov00_023289E8
	mov r1, r5
	ldr r0, [r0, #0x14]
	bl ArrayNth
	cmp r4, #0
	movgt r1, #1
	mov r2, #0
	str r4, [r0, #8]
	movle r1, #0
	mov r0, r5
	mov r3, r2
	str r2, [sp]
	bl CallReqCallback
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230C7D8: .word ov00_0231BE64
_0230C7DC: .word ov00_0231BE58
_0230C7E0: .word ov00_023289E8
	arm_func_end ProcessGetPid

	arm_func_start ProcessGetData
ProcessGetData: ; 0x0230C7E4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	ldr r1, _0230C8AC ; =ov00_0231BE6C
	mov r4, r0
	bl value_for_key_safe
	bl atoi
	mov r7, r0
	ldr r1, _0230C8B0 ; =ov00_0231BE58
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C8B4 ; =ov00_0231BE74
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C8B8 ; =ov00_0231BE78
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r8, r0
	mov r1, r6
	mov r2, r5
	mov r0, #1
	bl FindRequest
	mov r5, r0
	mvn r0, #0
	cmp r5, r0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, _0230C8BC ; =ov00_0231BE7C
	mov r0, r4
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C8C0 ; =ov00_0231BE84
	mov r0, r4
	bl strstr
	cmp r0, #0
	ldreq r3, _0230C8C4 ; =ov00_0231BE48
	moveq r6, #0
	addne r3, r0, #6
	mov r0, r5
	mov r1, r7
	mov r2, r8
	str r6, [sp]
	bl CallReqCallback
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230C8AC: .word ov00_0231BE6C
_0230C8B0: .word ov00_0231BE58
_0230C8B4: .word ov00_0231BE74
_0230C8B8: .word ov00_0231BE78
_0230C8BC: .word ov00_0231BE7C
_0230C8C0: .word ov00_0231BE84
_0230C8C4: .word ov00_0231BE48
	arm_func_end ProcessGetData

	arm_func_start ProcessSetData
ProcessSetData: ; 0x0230C8C8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _0230C950 ; =ov00_0231BE8C
	mov r7, r0
	bl value_for_key_safe
	bl atoi
	mov r6, r0
	ldr r1, _0230C954 ; =ov00_0231BE74
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r5, r0
	ldr r1, _0230C958 ; =ov00_0231BE58
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r4, r0
	ldr r1, _0230C95C ; =ov00_0231BE78
	mov r0, r7
	bl value_for_key_safe
	bl atoi
	mov r1, r4
	mov r4, r0
	mov r2, r5
	mov r0, #2
	bl FindRequest
	mvn r1, #0
	cmp r0, r1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r3, #0
	mov r1, r6
	mov r2, r4
	str r3, [sp]
	bl CallReqCallback
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0230C950: .word ov00_0231BE8C
_0230C954: .word ov00_0231BE74
_0230C958: .word ov00_0231BE58
_0230C95C: .word ov00_0231BE78
	arm_func_end ProcessSetData

	arm_func_start ProcessStatement
ProcessStatement: ; 0x0230C960
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	ldr r1, _0230CA38 ; =ov00_0231BE94
	mov r5, r0
	mov r3, #0
	mov r2, #8
	strb r3, [r5, r4]
	bl strncmp
	cmp r0, #0
	bne _0230C998
	mov r0, r5
	mov r1, r4
	bl ProcessPlayerAuth
	ldmia sp!, {r3, r4, r5, pc}
_0230C998:
	ldr r1, _0230CA3C ; =ov00_0231BEA0
	mov r0, r5
	mov r2, #9
	bl strncmp
	cmp r0, #0
	bne _0230C9C0
	mov r0, r5
	mov r1, r4
	bl ProcessGetPid
	ldmia sp!, {r3, r4, r5, pc}
_0230C9C0:
	ldr r1, _0230CA3C ; =ov00_0231BEA0
	mov r0, r5
	mov r2, #9
	bl strncmp
	cmp r0, #0
	bne _0230C9E8
	mov r0, r5
	mov r1, r4
	bl ProcessGetPid
	ldmia sp!, {r3, r4, r5, pc}
_0230C9E8:
	ldr r1, _0230CA40 ; =ov00_0231BEAC
	mov r0, r5
	mov r2, #8
	bl strncmp
	cmp r0, #0
	bne _0230CA10
	mov r0, r5
	mov r1, r4
	bl ProcessGetData
	ldmia sp!, {r3, r4, r5, pc}
_0230CA10:
	ldr r1, _0230CA44 ; =ov00_0231BEB8
	mov r0, r5
	mov r2, #8
	bl strncmp
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl ProcessSetData
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0230CA38: .word ov00_0231BE94
_0230CA3C: .word ov00_0231BEA0
_0230CA40: .word ov00_0231BEAC
_0230CA44: .word ov00_0231BEB8
	arm_func_end ProcessStatement

	arm_func_start ProcessInBuffer
ProcessInBuffer: ; 0x0230CA48
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	mov sb, r1
	mov sl, r0
	mov r7, sb
	bl FindFinal
	mov r6, r0
	ldr r5, _0230CAC8 ; =ov00_0231BE28
	ldr r4, _0230CACC ; =ov00_0231BDDC
	b _0230CAB0
_0230CA6C:
	sub r8, r6, sl
	mov r0, sl
	mov r1, r8
	str r5, [r4]
	bl xcode_buf
	mov r0, sl
	mov r1, r8
	bl ProcessStatement
	add r0, r8, #7
	sub sb, sb, r0
	cmp sb, #0
	add sl, r6, #7
	ble _0230CAB0
	mov r0, sl
	mov r1, sb
	bl FindFinal
	mov r6, r0
_0230CAB0:
	cmp sb, #0
	ble _0230CAC0
	cmp r6, #0
	bne _0230CA6C
_0230CAC0:
	sub r0, r7, sb
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_0230CAC8: .word ov00_0231BE28
_0230CACC: .word ov00_0231BDDC
	arm_func_end ProcessInBuffer

	arm_func_start CallReqCallback
CallReqCallback: ; 0x0230CAD0
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x14
	movs r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	addmi sp, sp, #0x14
	ldmmiia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _0230CBD0 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	bl ArrayLength
	cmp r7, r0
	addge sp, sp, #0x14
	ldmgeia sp!, {r4, r5, r6, r7, pc}
	ldr r0, _0230CBD0 ; =ov00_023289E8
	mov r1, r7
	ldr r0, [r0, #0x14]
	bl ArrayNth
	mov r3, r0
	ldr ip, [r3, #0x18]
	cmp ip, #0
	beq _0230CBB8
	ldr r0, [r3]
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _0230CBB8
_0230CB38: ; jump table
	b _0230CB48 ; case 0
	b _0230CB64 ; case 1
	b _0230CB8C ; case 2
	b _0230CBA8 ; case 3
_0230CB48:
	ldr r0, [r3, #0x14]
	mov r2, r6
	str r0, [sp]
	ldmib r3, {r0, r1}
	mov r3, r4
	blx ip
	b _0230CBB8
_0230CB64:
	str r6, [sp]
	str r5, [sp, #4]
	ldr r0, [sp, #0x28]
	str r4, [sp, #8]
	str r0, [sp, #0xc]
	ldr r0, [r3, #0x14]
	str r0, [sp, #0x10]
	ldmib r3, {r0, r1, r2, r3}
	blx ip
	b _0230CBB8
_0230CB8C:
	str r6, [sp]
	str r5, [sp, #4]
	ldr r0, [r3, #0x14]
	str r0, [sp, #8]
	ldmib r3, {r0, r1, r2, r3}
	blx ip
	b _0230CBB8
_0230CBA8:
	ldmib r3, {r0, r1}
	ldr r3, [r3, #0x14]
	mov r2, r6
	blx ip
_0230CBB8:
	ldr r0, _0230CBD0 ; =ov00_023289E8
	mov r1, r7
	ldr r0, [r0, #0x14]
	bl ArrayDeleteAt
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CBD0: .word ov00_023289E8
	arm_func_end CallReqCallback

	arm_func_start ClosePendingCallbacks
ClosePendingCallbacks: ; 0x0230CBD4
	stmdb sp!, {r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #0x24
	ldr r0, _0230CCB8 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	cmp r0, #0
	addeq sp, sp, #0x24
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, pc}
	bl ArrayLength
	subs r4, r0, #1
	bmi _0230CC98
	ldr r5, _0230CCBC ; =ov00_023184D0
	add r3, sp, #4
	mov r2, #8
_0230CC08:
	ldrb r1, [r5]
	ldrb r0, [r5, #1]
	add r5, r5, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0230CC08
	ldr sb, _0230CCC0 ; =ov00_0231BE38
	ldr r5, _0230CCC4 ; =ov00_0231BDDC
	add r8, sp, #0x14
	mov r7, #0xf
	mov r6, #0
_0230CC3C:
	add ip, sp, #4
	add r3, sp, #0x14
	mov r2, #8
_0230CC48:
	ldrb r1, [ip]
	ldrb r0, [ip, #1]
	add ip, ip, #2
	strb r1, [r3]
	strb r0, [r3, #1]
	add r3, r3, #2
	subs r2, r2, #1
	bne _0230CC48
	mov r0, r8
	mov r1, r7
	str sb, [r5]
	bl xcode_buf
	mov r0, r4
	mov r1, r6
	mov r2, r6
	mov r3, r8
	str r6, [sp]
	bl CallReqCallback
	subs r4, r4, #1
	bpl _0230CC3C
_0230CC98:
	ldr r0, _0230CCB8 ; =ov00_023289E8
	ldr r0, [r0, #0x14]
	bl ArrayFree
	ldr r0, _0230CCB8 ; =ov00_023289E8
	mov r1, #0
	str r1, [r0, #0x14]
	add sp, sp, #0x24
	ldmia sp!, {r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0230CCB8: .word ov00_023289E8
_0230CCBC: .word ov00_023184D0
_0230CCC0: .word ov00_0231BE38
_0230CCC4: .word ov00_0231BDDC
	arm_func_end ClosePendingCallbacks

	arm_func_start GetTeamIndex
GetTeamIndex: ; 0x0230CCC8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldreq r0, _0230CCF4 ; =ov00_023289E8
	ldreq r0, [r0, #0xc]
	cmp r0, #0
	moveq r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x20]
	bl ArrayNth
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230CCF4: .word ov00_023289E8
	arm_func_end GetTeamIndex

	arm_func_start GetPlayerIndex
GetPlayerIndex: ; 0x0230CCF8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldreq r0, _0230CD24 ; =ov00_023289E8
	ldreq r0, [r0, #0xc]
	cmp r0, #0
	moveq r0, r1
	ldmeqia sp!, {r3, pc}
	ldr r0, [r0, #0x1c]
	bl ArrayNth
	ldr r0, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0230CD24: .word ov00_023289E8
	arm_func_end GetPlayerIndex

	arm_func_start ServerOpInt
ServerOpInt: ; 0x0230CD28
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldreq r0, _0230CD8C ; =ov00_023289E8
	mov r4, r1
	ldreq r5, [r0, #0xc]
	mov r3, r2
	cmp r5, #0
	addeq r0, sp, #0x1c
	beq _0230CD7C
	ldr r0, [r5, #0xc]
	add r2, sp, #0x1c
	mov r1, r4
	blx r3
	cmp r0, #0
	bne _0230CD7C
	ldr r0, [r5, #0xc]
	add r3, sp, #0x1c
	mov r1, r4
	mov r2, #0
	bl BucketNew
_0230CD7C:
	ldr r0, [r0]
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_0230CD8C: .word ov00_023289E8
	arm_func_end ServerOpInt

	arm_func_start ServerOpFloat
ServerOpFloat: ; 0x0230CD90
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldreq r0, _0230CDFC ; =ov00_023289E8
	mov r4, r1
	ldreq r5, [r0, #0xc]
	mov r3, r2
	cmp r5, #0
	addeq r0, sp, #0x1c
	beq _0230CDE4
	ldr r0, [r5, #0xc]
	add r2, sp, #0x1c
	mov r1, r4
	blx r3
	cmp r0, #0
	bne _0230CDE4
	ldr r0, [r5, #0xc]
	add r3, sp, #0x1c
	mov r1, r4
	mov r2, #1
	bl BucketNew
_0230CDE4:
	ldr r2, [r0]
	ldr r1, [r0, #4]
	mov r0, r2
	ldmia sp!, {r3, r4, r5, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_0230CDFC: .word ov00_023289E8
	arm_func_end ServerOpFloat

	arm_func_start ServerOpString
ServerOpString: ; 0x0230CE00
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	ldreq r0, _0230CE58 ; =ov00_023289E8
	mov r5, r1
	ldreq r6, [r0, #0xc]
	mov r4, r3
	cmp r6, #0
	mov ip, r2
	moveq r0, r4
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, [r6, #0xc]
	mov r1, r5
	mov r2, r4
	blx ip
	cmp r0, #0
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, [r6, #0xc]
	mov r1, r5
	mov r3, r4
	mov r2, #2
	bl BucketNew
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0230CE58: .word ov00_023289E8
	arm_func_end ServerOpString

	arm_func_start TeamOpInt
TeamOpInt: ; 0x0230CE5C
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetTeamIndex
	mov r3, r0
	ldr r1, _0230CEB4 ; =ov00_0231BEC4
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpInt
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CEB4: .word ov00_0231BEC4
	arm_func_end TeamOpInt

	arm_func_start TeamOpFloat
TeamOpFloat: ; 0x0230CEB8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x48
	mov r7, r1
	ldr r1, [sp, #0x64]
	mov r8, r0
	mov r6, r2
	mov r5, r3
	ldr r4, [sp, #0x60]
	bl GetTeamIndex
	mov r3, r0
	ldr r1, _0230CF14 ; =ov00_0231BEC4
	add r0, sp, #8
	mov r2, r7
	bl OS_SPrintf
	ldr ip, [sp, #0x64]
	mov r3, r5
	mov r0, r8
	mov r2, r6
	add r1, sp, #8
	stmia sp, {r4, ip}
	bl ServerOpFloat
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230CF14: .word ov00_0231BEC4
	arm_func_end TeamOpFloat

	arm_func_start TeamOpString
TeamOpString: ; 0x0230CF18
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetTeamIndex
	mov r3, r0
	ldr r1, _0230CF70 ; =ov00_0231BEC4
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpString
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CF70: .word ov00_0231BEC4
	arm_func_end TeamOpString

	arm_func_start PlayerOpInt
PlayerOpInt: ; 0x0230CF74
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetPlayerIndex
	mov r3, r0
	ldr r1, _0230CFCC ; =ov00_0231BECC
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpInt
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230CFCC: .word ov00_0231BECC
	arm_func_end PlayerOpInt

	arm_func_start PlayerOpFloat
PlayerOpFloat: ; 0x0230CFD0
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x48
	mov r7, r1
	ldr r1, [sp, #0x64]
	mov r8, r0
	mov r6, r2
	mov r5, r3
	ldr r4, [sp, #0x60]
	bl GetPlayerIndex
	mov r3, r0
	ldr r1, _0230D02C ; =ov00_0231BECC
	add r0, sp, #8
	arm_func_end PlayerOpFloat

	arm_func_start ov00_0230D000
ov00_0230D000: ; 0x0230D000
	mov r2, r7
	bl OS_SPrintf
	ldr ip, [sp, #0x64]
	mov r3, r5
	mov r0, r8
	mov r2, r6
	add r1, sp, #8
	stmia sp, {r4, ip}
	bl ServerOpFloat
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0230D02C: .word ov00_0231BECC
	arm_func_end ov00_0230D000

	arm_func_start PlayerOpString
PlayerOpString: ; 0x0230D030
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x44
	mov r6, r1
	ldr r1, [sp, #0x58]
	mov r7, r0
	mov r5, r2
	mov r4, r3
	bl GetPlayerIndex
	mov r3, r0
	ldr r1, _0230D088 ; =ov00_0231BECC
	add r0, sp, #4
	mov r2, r6
	bl OS_SPrintf
	ldr ip, [sp, #0x58]
	mov r0, r7
	mov r2, r5
	mov r3, r4
	add r1, sp, #4
	str ip, [sp]
	bl ServerOpString
	add sp, sp, #0x44
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0230D088: .word ov00_0231BECC
	arm_func_end PlayerOpString

