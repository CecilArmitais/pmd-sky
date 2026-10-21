	.include "asm/macros.inc"
	.include "include/overlay_00_022FF1F8.inc"

	.text

	arm_func_start gpGetInfo
gpGetInfo: ; 0x022FF1F8
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x20c
	movs r5, r0
	ldrne r4, [r5]
	cmpne r4, #0
	cmpne r1, #0
	addeq sp, sp, #0x20c
	moveq r0, #2
	ldmeqia sp!, {r4, r5, pc}
	ldr lr, [sp, #0x218]
	cmp lr, #0
	bne _022FF23C
	ldr r1, _022FF2CC ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x20c
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_022FF23C:
	ldr ip, [r4, #0x108]
	cmp ip, #0
	beq _022FF294
	mov r0, #0
	add lr, sp, #8
	mov r1, r0
	mov r2, r0
	mov r3, r0
	mov ip, #0x10
_022FF260:
	stmia lr!, {r0, r1, r2, r3}
	stmia lr!, {r0, r1, r2, r3}
	subs ip, ip, #1
	bne _022FF260
	ldr r2, [sp, #0x21c]
	str r0, [lr]
	ldr r3, [sp, #0x218]
	add r1, sp, #8
	mov r0, r5
	blx r3
	add sp, sp, #0x20c
	mov r0, #0
	ldmia sp!, {r4, r5, pc}
_022FF294:
	ldr ip, [r4, #0x1f4]
	cmp ip, #4
	bne _022FF2B4
	ldr r1, _022FF2D0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x20c
	mov r0, #2
	ldmia sp!, {r4, r5, pc}
_022FF2B4:
	ldr ip, [sp, #0x21c]
	str lr, [sp]
	str ip, [sp, #4]
	bl GpiGetInfo
	add sp, sp, #0x20c
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022FF2CC: .word ov00_0231AC18
_022FF2D0: .word ov00_0231AC2C
	arm_func_end gpGetInfo

	arm_func_start gpSetInfosA
gpSetInfosA: ; 0x022FF2D4
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne ip, [r0]
	cmpne ip, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r3, [ip, #0x108]
	cmp r3, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r3, [ip, #0x1f4]
	cmp r3, #4
	bne _022FF318
	ldr r1, _022FF320 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF318:
	bl GpiSetInfos
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF320: .word ov00_0231AC2C
	arm_func_end gpSetInfosA

	arm_func_start GpSendBuddyRequestA
GpSendBuddyRequestA: ; 0x022FF324
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	sub sp, sp, #0x400
	movs r6, r0
	ldrne r4, [r6]
	mov r5, r1
	cmpne r4, #0
	addeq sp, sp, #4
	addeq sp, sp, #0x400
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r4, #0x108]
	cmp r1, #0
	addne sp, sp, #4
	addne sp, sp, #0x400
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, pc}
	ldr r1, [r4, #0x1f4]
	cmp r1, #4
	bne _022FF38C
	ldr r1, _022FF478 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #4
	add sp, sp, #0x400
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FF38C:
	cmp r2, #0
	bne _022FF3AC
	ldr r1, _022FF47C ; =ov00_0231AC5C
	bl gpiSetErrorString
	add sp, sp, #4
	add sp, sp, #0x400
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_022FF3AC:
	mov r1, r2
	ldr r2, _022FF480 ; =0x00000401
	add r0, sp, #0
	bl strzcpy
	ldrsb r0, [sp]
	cmp r0, #0
	beq _022FF3E8
	add r2, sp, #0
	mov r1, #0x2f
_022FF3D0:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF3D0
_022FF3E8:
	ldr r2, _022FF484 ; =ov00_0231AC6C
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _022FF488 ; =ov00_0231AC78
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FF48C ; =ov00_0231AC84
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r5
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FF490 ; =ov00_0231AC94
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _022FF494 ; =ov00_0231ACA0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #4
	add sp, sp, #0x400
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_022FF478: .word ov00_0231AC2C
_022FF47C: .word ov00_0231AC5C
_022FF480: .word 0x00000401
_022FF484: .word ov00_0231AC6C
_022FF488: .word ov00_0231AC78
_022FF48C: .word ov00_0231AC84
_022FF490: .word ov00_0231AC94
_022FF494: .word ov00_0231ACA0
	arm_func_end GpSendBuddyRequestA

	arm_func_start GpAuthBuddyRequest
GpAuthBuddyRequest: ; 0x022FF498
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r3, [r0]
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [r3, #0x1f4]
	cmp r2, #4
	bne _022FF4DC
	ldr r1, _022FF4E4 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF4DC:
	bl GpiAuthBuddyRequest
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF4E4: .word ov00_0231AC2C
	arm_func_end GpAuthBuddyRequest

	arm_func_start GpDenyBuddyRequest
GpDenyBuddyRequest: ; 0x022FF4E8
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r0
	ldrne r5, [r4]
	cmpne r5, #0
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0x1f4]
	cmp r2, #4
	bne _022FF52C
	ldr r1, _022FF5A4 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_022FF52C:
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	sub r0, r0, #1
	str r0, [r1, #0x18]
	ldr r0, [r5, #0x100]
	cmp r0, #0
	bne _022FF59C
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bgt _022FF59C
	ldr r0, [r1, #0x14]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _022FF59C
	ldr r1, [sp]
	mov r0, r4
	bl GpiRemoveProfile
_022FF59C:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FF5A4: .word ov00_0231AC2C
	arm_func_end GpDenyBuddyRequest

	arm_func_start GpGetNumBuddies
GpGetNumBuddies: ; 0x022FF5A8
	cmp r0, #0
	ldrne r2, [r0]
	cmpne r2, #0
	moveq r0, #2
	bxeq lr
	ldr r0, [r2, #0x108]
	cmp r0, #0
	mov r0, #0
	strne r0, [r1]
	ldreq r2, [r2, #0x5d0]
	streq r2, [r1]
	bx lr
	arm_func_end GpGetNumBuddies

	arm_func_start GpGetBuddyStatus
GpGetBuddyStatus: ; 0x022FF5D8
	stmdb sp!, {r4, r5, r6, lr}
	movs r6, r0
	ldrne r3, [r6]
	mov r5, r2
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	beq _022FF618
	mov r0, r5
	mov r1, #0
	mov r2, #0x214
	bl memset
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022FF618:
	cmp r5, #0
	bne _022FF630
	ldr r1, _022FF760 ; =ov00_0231ACA8
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF630:
	cmp r1, #0
	ldr r2, [r3, #0x5d0]
	blt _022FF644
	cmp r1, r2
	blt _022FF658
_022FF644:
	ldr r1, _022FF764 ; =ov00_0231ACB8
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF658:
	bl gpiFindBuddy
	movs r4, r0
	bne _022FF678
	ldr r1, _022FF764 ; =ov00_0231ACB8
	mov r0, r6
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r4, r5, r6, pc}
_022FF678:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	beq _022FF6D8
	ldr r0, [r0, #4]
	cmp r0, #0
	bne _022FF6D8
	ldr r1, [r4]
	mov r0, #0
	str r1, [r5]
	ldr r1, [r4, #0xc]
	ldr r1, [r1, #4]
	str r1, [r5, #4]
	strb r0, [r5, #8]
	strb r0, [r5, #0x108]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x1c]
	str r0, [r5, #0x208]
	ldr r0, [r4, #0xc]
	ldrh r0, [r0, #0x20]
	str r0, [r5, #0x20c]
	ldr r0, [r4, #0xc]
	ldr r0, [r0, #0x30]
	str r0, [r5, #0x210]
	b _022FF758
_022FF6D8:
	ldr r0, [r4]
	str r0, [r5]
	ldr r0, [r4, #8]
	ldr r0, [r0, #4]
	str r0, [r5, #4]
	ldr r0, [r4, #8]
	ldr r1, [r0, #8]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r5, #8]
	beq _022FF710
	add r0, r5, #8
	mov r2, #0x100
	bl strzcpy
_022FF710:
	ldr r0, [r4, #8]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	moveq r0, #0
	streqb r0, [r5, #0x108]
	beq _022FF734
	add r0, r5, #0x108
	mov r2, #0x100
	bl strzcpy
_022FF734:
	ldr r0, [r4, #8]
	ldr r0, [r0, #0x10]
	str r0, [r5, #0x208]
	ldr r0, [r4, #8]
	ldrh r0, [r0, #0x14]
	str r0, [r5, #0x20c]
	ldr r0, [r4, #8]
	ldr r0, [r0, #0x18]
	str r0, [r5, #0x210]
_022FF758:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022FF760: .word ov00_0231ACA8
_022FF764: .word ov00_0231ACB8
	arm_func_end GpGetBuddyStatus

	arm_func_start GpGetBuddyIndex
GpGetBuddyIndex: ; 0x022FF768
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	movs r6, r0
	mov r4, r2
	ldrne r2, [r6]
	mov r5, r1
	cmpne r2, #0
	addeq sp, sp, #4
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	ldr r2, [r2, #0x108]
	cmp r2, #0
	movne r0, #0
	addne sp, sp, #4
	strne r0, [r4]
	ldmneia sp!, {r3, r4, r5, r6, pc}
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #8]
	cmpne r0, #0
	ldrne r0, [r0]
	strne r0, [r4]
	bne _022FF7FC
	add r2, sp, #0
	mov r0, r6
	mov r1, r5
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	ldrne r0, [r0]
	strne r0, [r4]
	mvneq r0, #0
	streq r0, [r4]
_022FF7FC:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end GpGetBuddyIndex

	arm_func_start GpIsBuddy
GpIsBuddy: ; 0x022FF808
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	ldrne r2, [r5]
	mov r4, r1
	cmpne r2, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, [r2, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	add r2, sp, #0
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #8]
	cmpne r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GpIsBuddy

	arm_func_start GpDeleteBuddy
GpDeleteBuddy: ; 0x022FF880
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r3, [r0]
	cmpne r3, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [r3, #0x108]
	cmp r2, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [r3, #0x1f4]
	cmp r2, #4
	bne _022FF8C4
	ldr r1, _022FF8D8 ; =ov00_0231AC2C
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FF8C4:
	mov r2, #1
	bl GpiDeleteBuddy
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF8D8: .word ov00_0231AC2C
	arm_func_end GpDeleteBuddy

	arm_func_start GpSetStatusA
GpSetStatusA: ; 0x022FF8DC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x200
	movs r7, r0
	ldrne r4, [r7]
	mov r6, r1
	cmpne r4, #0
	mov r5, r3
	addeq sp, sp, #0x200
	moveq r0, #2
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #0x108]
	cmp r1, #0
	addne sp, sp, #0x200
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, [r4, #0x1f4]
	cmp r1, #4
	bne _022FF938
	ldr r1, _022FFAF0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF938:
	cmp r2, #0
	bne _022FF954
	ldr r1, _022FFAF4 ; =ov00_0231ACC8
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF954:
	cmp r5, #0
	bne _022FF970
	ldr r1, _022FFAF8 ; =ov00_0231ACE0
	bl gpiSetErrorString
	add sp, sp, #0x200
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FF970:
	mov r1, r2
	add r0, sp, #0x100
	mov r2, #0x100
	bl strzcpy
	add r0, sp, #0x100
	ldrsb r0, [r0]
	cmp r0, #0
	beq _022FF9B0
	add r2, sp, #0x100
	mov r1, #0x2f
_022FF998:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF998
_022FF9B0:
	add r0, sp, #0
	mov r1, r5
	mov r2, #0x100
	bl strzcpy
	ldrsb r0, [sp]
	cmp r0, #0
	beq _022FF9EC
	add r2, sp, #0
	mov r1, #0x2f
_022FF9D4:
	ldrsb r0, [r2]
	cmp r0, #0x5c
	streqb r1, [r2]
	ldrsb r0, [r2, #1]!
	cmp r0, #0
	bne _022FF9D4
_022FF9EC:
	ldr r0, [r4, #0x23c]
	cmp r6, r0
	bne _022FFA2C
	add r0, sp, #0x100
	add r1, r4, #0x3b8
	bl strcmp
	cmp r0, #0
	bne _022FFA2C
	add r1, r4, #0xb8
	add r0, sp, #0
	add r1, r1, #0x400
	bl strcmp
	cmp r0, #0
	addeq sp, sp, #0x200
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022FFA2C:
	add r1, sp, #0x100
	add r0, r4, #0x3b8
	mov r2, #0x100
	str r6, [r4, #0x23c]
	bl strzcpy
	add r0, r4, #0xb8
	add r1, sp, #0
	add r0, r0, #0x400
	mov r2, #0x100
	bl strzcpy
	ldr r2, _022FFAFC ; =ov00_0231ACF8
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	mov r2, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FFB00 ; =ov00_0231AC78
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _022FFB04 ; =ov00_0231AD04
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0x100
	bl gpiAppendStringToBuffer
	ldr r2, _022FFB08 ; =ov00_0231AD14
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _022FFB0C ; =ov00_0231ACA0
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0x200
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FFAF0: .word ov00_0231AC2C
_022FFAF4: .word ov00_0231ACC8
_022FFAF8: .word ov00_0231ACE0
_022FFAFC: .word ov00_0231ACF8
_022FFB00: .word ov00_0231AC78
_022FFB04: .word ov00_0231AD04
_022FFB08: .word ov00_0231AD14
_022FFB0C: .word ov00_0231ACA0
	arm_func_end GpSetStatusA

	arm_func_start gpSendBuddyMessageA
gpSendBuddyMessageA: ; 0x022FFB10
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	cmp r0, #0
	ldrne ip, [r0]
	mov r3, r2
	cmpne ip, #0
	addeq sp, sp, #8
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r2, [ip, #0x108]
	cmp r2, #0
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldr r2, [ip, #0x1f4]
	cmp r2, #4
	bne _022FFB68
	ldr r1, _022FFBA0 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FFB68:
	cmp r3, #0
	bne _022FFB84
	ldr r1, _022FFBA4 ; =ov00_0231AD20
	bl gpiSetErrorString
	add sp, sp, #8
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FFB84:
	mov ip, #0
	str ip, [sp]
	mov r2, #1
	str ip, [sp, #4]
	bl GpiSendBuddyMessage
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FFBA0: .word ov00_0231AC2C
_022FFBA4: .word ov00_0231AD20
	arm_func_end gpSendBuddyMessageA

	arm_func_start GpGetReversBuddiesList
GpGetReversBuddiesList: ; 0x022FFBA8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x14
	cmp r0, #0
	ldrne r4, [r0]
	cmpne r4, #0
	addeq sp, sp, #0x14
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr lr, [sp, #0x20]
	cmp lr, #0
	bne _022FFBE8
	ldr r1, _022FFC54 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FFBE8:
	ldr ip, [r4, #0x1f4]
	cmp ip, #4
	bne _022FFC08
	ldr r1, _022FFC58 ; =ov00_0231AC2C
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FFC08:
	ldr ip, [r4, #0x108]
	cmp ip, #0
	beq _022FFC3C
	ldr r2, [sp, #0x24]
	add r1, sp, #8
	mov r3, #0
	str r3, [r1]
	str r3, [r1, #4]
	str r3, [r1, #8]
	blx lr
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022FFC3C:
	ldr ip, [sp, #0x24]
	str lr, [sp]
	str ip, [sp, #4]
	bl GpiOthersBuddyList
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FFC54: .word ov00_0231AC18
_022FFC58: .word ov00_0231AC2C
	arm_func_end GpGetReversBuddiesList

	arm_func_start GpiInitialize
GpiInitialize: ; 0x022FFC5C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r4, #0
	str r4, [r7]
	ldr r0, _022FFD84 ; =0x00000634
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl gsimalloc__cfg
	str r0, [sp]
	cmp r0, #0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r2, _022FFD84 ; =0x00000634
	mov r1, #0
	bl memset
	ldr r0, [sp]
	mov r3, #0
	strb r3, [r0]
	ldr r0, [sp]
	mov r2, #1
	str r3, [r0, #0x5b8]
	ldr r1, [sp]
	add r0, sp, #0
	str r2, [r1, #0x100]
	ldr r1, [sp]
	str r3, [r1, #0x104]
	ldr r1, [sp]
	str r3, [r1, #0x108]
	ldr r1, [sp]
	str r3, [r1, #0x10c]
	ldr r1, [sp]
	str r6, [r1, #0x608]
	ldr r1, [sp]
	str r5, [r1, #0x60c]
	ldr r1, [sp]
	str r4, [r1, #0x1a4]
	bl GpiInitProfiles
	cmp r0, #0
	bne _022FFD14
	ldr r0, [sp]
	bl gsifree__cfg
	mov r0, #0
	str r0, [sp]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD14:
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5c0]
	mov r1, r2
_022FFD24:
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	str r1, [r0, #0x1a8]
	ldr r0, [sp]
	add r0, r0, r2, lsl #3
	add r2, r2, #1
	str r1, [r0, #0x1ac]
	cmp r2, #9
	blt _022FFD24
	add r0, sp, #0
	bl gpiReset
	movs r4, r0
	beq _022FFD68
	add r0, sp, #0
	bl gpiDestroy
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022FFD68:
	bl SocketStartUp_Ghi
	bl current_time
	bl srand
	ldr r1, [sp]
	mov r0, #0
	str r1, [r7]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022FFD84: .word 0x00000634
	arm_func_end GpiInitialize

	arm_func_start gpiDestroy
gpiDestroy: ; 0x022FFD88
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r1, #1
	ldr r4, [r5]
	bl gpiDisconnect
	bl GsUdpEngineIsInitialized
	cmp r0, #0
	beq _022FFDCC
	add r0, r4, #0x220
	bl GsUdpEngineRemoveMsgHandler
	bl GsUdpEngineNoMoreMsgHandlers
	cmp r0, #0
	beq _022FFDCC
	bl GsUdpEngineNoApp
	cmp r0, #0
	beq _022FFDCC
	bl GsUdpEngineShutdown
_022FFDCC:
	mov r0, r5
	bl GpiStatusInfoKeysDestroy
	ldr r0, [r4, #0x5c8]
	bl TableFree
	mov r0, r4
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpiDestroy

	arm_func_start GpiResetProfile
GpiResetProfile: ; 0x022FFDF0
	mov r0, #0
	str r0, [r1, #8]
	str r0, [r1, #0xc]
	str r0, [r1, #0x14]
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	mov r0, #1
	bx lr
	arm_func_end GpiResetProfile

	arm_func_start gpiReset
gpiReset: ; 0x022FFE10
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r0, [r4]
	mov r2, #0
	str r0, [sp]
	strb r2, [r0, #0x110]
	ldr r0, [sp]
	sub r1, r2, #1
	strb r2, [r0, #0x12f]
	ldr r0, [sp]
	strb r2, [r0, #0x144]
	ldr r0, [sp]
	str r1, [r0, #0x1f0]
	ldr r0, [sp]
	str r2, [r0, #0x1f4]
	ldr r0, [sp]
	str r2, [r0, #0x200]
	ldr r0, [sp]
	str r2, [r0, #0x204]
	ldr r0, [sp]
	str r2, [r0, #0x1fc]
	ldr r0, [sp]
	ldr r0, [r0, #0x1f8]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x1f8]
	ldr r0, [sp]
	str r1, [r0, #0x20c]
	ldr r0, [sp]
	ldr r0, [r0, #0x208]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x208]
	ldr r0, [sp]
	str r1, [r0, #0x218]
	ldr r0, [sp]
	str r1, [r0, #0x21c]
	ldr r0, [sp]
	str r1, [r0, #0x214]
	ldr r0, [sp]
	ldr r0, [r0, #0x210]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x210]
	ldr r0, [sp]
	str r1, [r0, #0x5e8]
	ldr r0, [sp]
	str r1, [r0, #0x5ec]
	ldr r0, [sp]
	str r1, [r0, #0x5e4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5e0]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5e0]
	ldr r0, [sp]
	str r1, [r0, #0x5f8]
	ldr r0, [sp]
	str r1, [r0, #0x5fc]
	ldr r0, [sp]
	str r1, [r0, #0x5f4]
	ldr r0, [sp]
	ldr r0, [r0, #0x5f0]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r2, #0
	str r2, [r0, #0x5f0]
	ldr r1, [sp]
	mov r0, r4
	str r2, [r1, #0x5f0]
	bl GpiStatusInfoKeysDestroy
	add r0, sp, #0
	bl GpiStatusInfoKeysInit
	movs r5, r0
	beq _022FFF7C
	add r0, sp, #0
	bl gpiDestroy
	mov r0, r5
	ldmia sp!, {r3, r4, r5, pc}
_022FFF7C:
	ldr r0, [sp]
	mov r1, #2
	str r1, [r0, #0x234]
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	beq _022FFFB0
_022FFF98:
	mov r0, r4
	bl gpiRemoveOperation
	ldr r0, [sp]
	ldr r1, [r0, #0x5c4]
	cmp r1, #0
	bne _022FFF98
_022FFFB0:
	mov r2, #0
	str r2, [r0, #0x5c4]
	ldr r3, [sp]
	ldr r1, _02300028 ; =GpiResetProfile
	mov r0, r4
	str r2, [r3, #0x5d0]
	bl gpiProfileMap
	mov r0, #0
	ldr r1, [sp]
	sub r2, r0, #1
	str r0, [r1, #0x19c]
	ldr r1, [sp]
	str r0, [r1, #0x1a0]
	ldr r1, [sp]
	str r0, [r1, #0x198]
	ldr r1, [sp]
	str r0, [r1, #0x238]
	ldr r1, [sp]
	str r0, [r1, #0x5bc]
	ldr r1, [sp]
	str r0, [r1, #0x5d4]
	ldr r1, [sp]
	str r2, [r1, #0x23c]
	ldr r1, [sp]
	strb r0, [r1, #0x3b8]
	ldr r1, [sp]
	strb r0, [r1, #0x4b8]
	ldr r1, [sp]
	str r0, [r1, #0x630]
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02300028: .word GpiResetProfile
	arm_func_end gpiReset

	arm_func_start GpiProcessConnectionManager
GpiProcessConnectionManager: ; 0x0230002C
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	mov r1, #0
	mov r4, r0
	str r1, [sp, #8]
	ldr r8, [r4]
	bl current_time
	mov sb, r0
_0230004C:
	mov r0, r4
	add r1, r8, #0x210
	bl GpiAddLocalInfo
	ldr r0, [r8, #0x218]
	mov r1, #1
	cmp r0, #0
	strgt sb, [r8, #0x630]
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #8
	mov r0, r4
	add r2, r8, #0x210
	bl GpiSendFromBuffer
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r1, sp, #8
	ldr r0, _02300384 ; =ov00_0231AD34
	str r1, [sp]
	str r0, [sp, #4]
	ldr r1, [r8, #0x1f0]
	add r3, sp, #0xc
	mov r0, r4
	add r2, r8, #0x1f8
	bl GpiRecvToBuffer
	cmp r0, #0
	beq _023000F8
	cmp r0, #3
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r2, _02300388 ; =ov00_0231AD38
	mov r0, r4
	mov r1, #5
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023000F8:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	beq ov00_023002F0
	ldr fp, _02300390 ; =ov00_0231AD7C
	ldr r5, _02300394 ; =ov00_0231AD94
	mov r6, #0x800
	mov r7, #0
_0230011C:
	str sb, [r8, #0x630]
	strb r7, [sl]
	ldr r0, [r8, #0x1f8]
	sub r1, sl, r0
	str r1, [sp, #0xc]
	ldr r0, [r8, #0x20c]
	cmp r1, r0
	ble _02300180
	ldr r0, [r8, #0x20c]
	cmp r1, #0x800
	movlt r1, r6
	add r0, r0, r1
	str r0, [r8, #0x20c]
	add r1, r0, #1
	ldr r0, [r8, #0x208]
	bl gsirealloc
	cmp r0, #0
	bne _0230017C
	ldr r1, _02300398 ; =ov00_0231AD6C
	mov r0, r4
	bl gpiSetErrorString
	add sp, sp, #0x14
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230017C:
	str r0, [r8, #0x208]
_02300180:
	ldr r2, [sp, #0xc]
	ldr r0, [r8, #0x208]
	ldr r1, [r8, #0x1f8]
	add r2, r2, #1
	bl memcpy
	ldr r0, [r8, #0x1f8]
	add r1, sl, #7
	ldr r2, [r8, #0x200]
	sub r0, r1, r0
	sub r0, r2, r0
	str r0, [r8, #0x200]
	add r2, r0, #1
	ldr r0, [r8, #0x1f8]
	bl memmove
	ldr sl, [r8, #0x208]
	mov r1, fp
	mov r0, sl
	bl strstr
	cmp r0, #0
	beq _02300210
	add r0, r0, #4
	bl atoi
	mov r2, r0
	mov r0, r4
	add r1, sp, #0x10
	bl GpiFindOperationByID
	cmp r0, #0
	beq _023002DC
	mov r0, r4
	ldr r1, [sp, #0x10]
	ldr r2, [r8, #0x208]
	bl GpiProcessOperation
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300210:
	mov r1, sl
	mov r0, r4
	mov r2, #1
	bl gpiCheckForError
	cmp r0, #0
	addne sp, sp, #0x14
	movne r0, #4
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr sl, [r8, #0x208]
	ldr r1, _0230039C ; =ov00_0231AD84
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	bne _02300268
	mov r1, sl
	mov r0, r4
	bl GpiProcessRecvBuddyMessage
	cmp r0, #0
	beq _023002DC
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300268:
	ldr r1, _023003A0 ; =ov00_0231AD8C
	mov r0, sl
	mov r2, #4
	bl strncmp
	cmp r0, #0
	beq _023002DC
	mov r0, sl
	mov r1, r5
	mov r2, #4
	bl strncmp
	cmp r0, #0
	mov r0, sl
	bne _023002B0
	mov r1, r5
	add r2, r8, #0x610
	mov r3, #0x19
	bl gpiValueForKey
	b _023002DC
_023002B0:
	ldr r1, _023003A4 ; =ov00_0231AD9C
	mov r2, #5
	bl strncmp
	cmp r0, #0
	bne _023002DC
	mov r1, sl
	mov r0, r4
	bl GpiProcessRecvBuddyStatusInfo
	cmp r0, #0
	addne sp, sp, #0x14
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023002DC:
	ldr r0, [r8, #0x1f8]
	ldr r1, _0230038C ; =ov00_0231AD64
	bl strstr
	movs sl, r0
	bne _0230011C
	arm_func_end GpiProcessConnectionManager

	arm_func_start ov00_023002F0
ov00_023002F0: ; 023002F0
	ldr r0, [sp, #8]
	cmp r0, #0
	ldrne r0, [r8, #0x1f4]
	cmpne r0, #5
	beq _02300330
	ldr r2, _023003A8 ; =ov00_0231ADA4
	mov r0, r4
	mov r1, #7
	bl gpiSetError
	mov r0, r4
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300330:
	mov r0, r4
	bl GpiOperationsAreBlocking
	movs r5, r0
	beq _02300348
	mov r0, #0xa
	bl msleep
_02300348:
	cmp r5, #0
	bne _0230004C
	ldr r1, [r8, #0x630]
	ldr r0, _023003AC ; =0x0001D4C0
	sub r1, sb, r1
	cmp r1, r0
	bls _02300378
	ldr r2, _023003B0 ; =ov00_0231ADCC
	mov r0, r4
	add r1, r8, #0x210
	bl gpiAppendStringToBuffer
	str sb, [r8, #0x630]
_02300378:
	mov r0, #0
	add sp, sp, #0x14
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02300384: .word ov00_0231AD34
_02300388: .word ov00_0231AD38
_0230038C: .word ov00_0231AD64
_02300390: .word ov00_0231AD7C
_02300394: .word ov00_0231AD94
_02300398: .word ov00_0231AD6C
_0230039C: .word ov00_0231AD84
_023003A0: .word ov00_0231AD8C
_023003A4: .word ov00_0231AD9C
_023003A8: .word ov00_0231ADA4
_023003AC: .word 0x0001D4C0
_023003B0: .word ov00_0231ADCC
	arm_func_end ov00_023002F0

	arm_func_start gpiProcess
gpiProcess: ; 0x023003B4
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	ldr r6, [sl]
	mov sb, r1
	ldr r0, [r6, #0x1f4]
	mov r7, #0
	cmp r0, #1
	bne _0230044C
	mov r4, r7
	mov r5, #1
	mov fp, #0xa
_023003E0:
	mov r0, sl
	bl GpiCheckConnect
	movs r7, r0
	bne _02300408
	cmp sb, #0
	beq _02300408
	ldr r0, [r6, #0x1f4]
	cmp r0, #1
	moveq r8, r5
	beq _0230040C
_02300408:
	mov r8, r4
_0230040C:
	cmp r8, #0
	beq _0230041C
	mov r0, fp
	bl msleep
_0230041C:
	cmp r8, #0
	bne _023003E0
	cmp r7, #0
	beq _0230044C
	add r1, sp, #0
	mov r0, sl
	mov r2, #1
	bl GpiFindOperationByID
	cmp r0, #0
	ldrne r0, [sp]
	movne r1, #4
	strne r1, [r0, #0x1c]
_0230044C:
	ldr r0, [r6, #0x1f4]
	cmp r0, #3
	cmpne r0, #2
	cmpne r0, #5
	bne _02300488
	cmp r7, #0
	bne _02300474
	mov r0, sl
	bl GpiProcessConnectionManager
	mov r7, r0
_02300474:
	cmp r7, #0
	bne _02300488
	mov r0, sl
	bl GpiProcessPeers
	mov r7, r0
_02300488:
	cmp r7, #0
	bne _0230049C
	mov r0, sl
	bl GpiProcessSearches
	mov r7, r0
_0230049C:
	ldr r1, [r6, #0x5c4]
	str r1, [sp]
	cmp r1, #0
	beq _023004E8
_023004AC:
	ldr r0, [r1, #0x1c]
	cmp r0, #0
	ldreq r0, [r1, #0x20]
	streq r0, [sp]
	beq _023004DC
	mov r0, sl
	bl GpiFailedOpCallback
	ldr r1, [sp]
	mov r0, sl
	ldr r2, [r1, #0x20]
	str r2, [sp]
	bl gpiRemoveOperation
_023004DC:
	ldr r1, [sp]
	cmp r1, #0
	bne _023004AC
_023004E8:
	mov r0, sl
	mov r1, sb
	bl GpiProcessCallbacks
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r6, #0x5bc]
	cmp r0, #0
	beq _0230051C
	mov r0, sl
	mov r1, #0
	bl gpiDisconnect
	mov r0, sl
	bl gpiReset
_0230051C:
	mov r0, r7
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	arm_func_end gpiProcess

	arm_func_start GpiSendAuthBuddyRequest
GpiSendAuthBuddyRequest: ; 0x02300524
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldr r4, [r6]
	ldr r2, _023005B8 ; =ov00_0231ADD8
	mov r5, r1
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _023005BC ; =ov00_0231ADE4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _023005C0 ; =ov00_0231ADF0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [r5]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _023005C4 ; =ov00_0231AE00
	bl gpiAppendStringToBuffer
	ldr r2, [r5, #0x14]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _023005C8 ; =ov00_0231AE08
	bl gpiAppendStringToBuffer
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_023005B8: .word ov00_0231ADD8
_023005BC: .word ov00_0231ADE4
_023005C0: .word ov00_0231ADF0
_023005C4: .word ov00_0231AE00
_023005C8: .word ov00_0231AE08
	arm_func_end GpiSendAuthBuddyRequest

	arm_func_start GpiProcessRecvBuddyMessage
GpiProcessRecvBuddyMessage: ; 0x023005CC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x150
	sub sp, sp, #0x1000
	mov r7, r1
	mov r6, r0
	ldr r1, _023011B8 ; =ov00_0231AE10
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	ldr r4, [r6]
	bl gpiValueForKey
	cmp r0, #0
	bne _02300630
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300630:
	add r0, sp, #0x150
	bl atoi
	mov r8, r0
	ldr r1, _023011C0 ; =ov00_0231AE48
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _02300688
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300688:
	add r0, sp, #0x150
	bl atoi
	mov sb, r0
	ldr r1, _023011C4 ; =ov00_0231AE4C
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	beq _023006BC
	add r0, sp, #0x150
	bl atoi
	b _023006C4
_023006BC:
	mov r0, #0
	bl time_gsi
_023006C4:
	mov r5, r0
	cmp r8, #0x64
	bgt _023006FC
	bge _02300BFC
	cmp r8, #6
	addls pc, pc, r8, lsl #2
	b _023011A8
_023006E0: ; jump table
	b _023011A8 ; case 0
	b _02300718 ; case 1
	b _02300938 ; case 2
	b _023011A8 ; case 3
	b _02300AFC ; case 4
	b _02300828 ; case 5
	b _02300B7C ; case 6
_023006FC:
	cmp r8, #0x65
	bgt _0230070C
	beq _02300FAC
	b _023011A8
_0230070C:
	cmp r8, #0x66
	beq _0230113C
	b _023011A8
_02300718:
	ldr r1, [r4, #0x1c0]
	ldr r0, [r4, #0x1c4]
	str r1, [sp, #0x38]
	str r0, [sp, #0x3c]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r4, r0
	bne _0230075C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230075C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _023007A8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023007A8:
	add r0, sp, #0x150
	bl strlen
	add r0, r0, #1
	bl gsimalloc__cfg
	str r0, [r4, #8]
	cmp r0, #0
	bne _023007E0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023007E0:
	add r1, sp, #0x150
	bl strcpy
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #2
	add r1, sp, #0x38
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300828:
	ldr r1, [r4, #0x1c8]
	ldr r0, [r4, #0x1cc]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r4, r0
	bne _0230086C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230086C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _023008B8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023008B8:
	add r0, sp, #0x150
	bl strlen
	add r0, r0, #1
	bl gsimalloc__cfg
	str r0, [r4, #8]
	cmp r0, #0
	bne _023008F0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023008F0:
	add r1, sp, #0x150
	bl strcpy
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xb
	add r1, sp, #8
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300938:
	mov r0, r6
	mov r1, sb
	bl GpiProfileListAdd
	movs r8, r0
	bne _02300968
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300968:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _023009B4
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023009B4:
	ldr r1, _023011D0 ; =ov00_0231AE6C
	add r0, sp, #0x150
	bl strstr
	movs r7, r0
	bne _023009F8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023009F8:
	mov r1, #0
	add r0, r7, #8
	strb r1, [r7]
	bl strlen
	cmp r0, #0x20
	beq _02300A40
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300A40:
	ldr r0, [r8, #0x14]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r8, #0x14]
	add r0, r7, #8
	bl goastrdup
	str r0, [r8, #0x14]
	ldr r0, [r8, #0x18]
	add r0, r0, #1
	str r0, [r8, #0x18]
	ldr r1, [r4, #0x1b0]
	ldr r0, [r4, #0x1b4]
	str r1, [sp, #0x10]
	str r0, [sp, #0x14]
	cmp r1, #0
	beq _023011A8
	ldr r0, _023011D4 ; =0x0000040C
	bl gsimalloc__cfg
	movs r4, r0
	bne _02300AAC
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300AAC:
	ldr r2, _023011D8 ; =0x00000401
	add r1, sp, #0x150
	add r0, r4, #8
	bl strzcpy
	str sb, [r4]
	str r5, [r4, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #6
	add r1, sp, #0x10
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300AFC:
	ldr r1, [r4, #0x1e0]
	ldr r0, [r4, #0x1e4]
	str r1, [sp, #0x18]
	str r0, [sp, #0x1c]
	cmp r1, #0
	beq _023011A8
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _02300B40
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300B40:
	str sb, [r3]
	str r5, [r3, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xa
	add r1, sp, #0x18
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300B7C:
	ldr r1, [r4, #0x1e8]
	ldr r0, [r4, #0x1ec]
	str r1, [sp, #0x20]
	str r0, [sp, #0x24]
	cmp r1, #0
	beq _023011A8
	mov r0, #8
	bl gsimalloc__cfg
	movs r3, r0
	bne _02300BC0
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300BC0:
	str sb, [r3]
	str r5, [r3, #4]
	mov r2, #0
	str r2, [sp]
	mov r2, #0xc
	add r1, sp, #0x20
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300BFC:
	mov r0, r6
	mov r1, sb
	bl GpiProfileListAdd
	movs r8, r0
	bne _02300C2C
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300C2C:
	ldr r0, [r8, #8]
	cmp r0, #0
	bne _02300CCC
	mov r0, #0x1c
	bl gsimalloc__cfg
	str r0, [r8, #8]
	cmp r0, #0
	bne _02300C68
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300C68:
	mov r2, #7
	mov r1, #0
_02300C70:
	strb r1, [r0]
	strb r1, [r0, #1]
	strb r1, [r0, #2]
	strb r1, [r0, #3]
	add r0, r0, #4
	subs r2, r2, #1
	bne _02300C70
	ldr r0, [r8, #0xc]
	cmp r0, #0
	beq _02300CB8
	ldr r1, [r0]
	ldr r0, [r8, #8]
	str r1, [r0]
	ldr r0, [r8, #0xc]
	bl GpiRemoveBuddyStatusInfo
	mov r0, #0
	str r0, [r8, #0xc]
	b _02300CCC
_02300CB8:
	ldr r1, [r4, #0x5d0]
	add r0, r1, #1
	str r0, [r4, #0x5d0]
	ldr r0, [r8, #8]
	str r1, [r0]
_02300CCC:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	ldr sl, [r8, #8]
	bl gpiValueForKey
	cmp r0, #0
	bne _02300D1C
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300D1C:
	ldr r1, _023011DC ; =ov00_0231AE78
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	bne _02300D68
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300D68:
	add r0, sp, #0x40
	bl atoi
	str r0, [sl, #4]
	ldr r0, [sl, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [sl, #8]
	ldr r1, _023011E0 ; =ov00_0231AE7C
	add r0, sp, #0x150
	add r2, sp, #0x50
	mov r3, #0x100
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	streqb r0, [sp, #0x50]
	add r0, sp, #0x50
	bl goastrdup
	str r0, [sl, #8]
	cmp r0, #0
	bne _02300DD4
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300DD4:
	ldr r0, [sl, #0xc]
	bl gsifree__cfg
	mov r7, #0
	ldr r1, _023011E4 ; =ov00_0231AE84
	add r0, sp, #0x150
	add r2, sp, #0x50
	mov r3, #0x100
	str r7, [sl, #0xc]
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, r7
	streqb r0, [sp, #0x50]
	add r0, sp, #0x50
	bl goastrdup
	str r0, [sl, #0xc]
	cmp r0, #0
	bne _02300E34
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300E34:
	ldr r1, _023011E8 ; =ov00_0231AE8C
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300EAC
	add r0, sp, #0x40
	bl atoi
	mov r8, r0
	add r0, sp, #0x40
	bl atoi
	mov fp, r0
	add r0, sp, #0x40
	bl atoi
	mov r7, r0
	add r0, sp, #0x40
	bl atoi
	mov r1, r7, lsr #0x18
	mov r0, r0, lsr #8
	mov r2, fp, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	mov r3, r8, lsl #0x18
	orr r0, r1, r0
	and r2, r2, #0xff0000
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
_02300EAC:
	ldr r1, _023011EC ; =ov00_0231AE94
	str r0, [sl, #0x10]
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300EF4
	add r0, sp, #0x40
	bl atoi
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	mov r1, r0, asr #8
	mov r0, r0, lsl #8
	and r1, r1, #0xff
	and r0, r0, #0xff00
	orr r0, r1, r0
_02300EF4:
	ldr r1, _023011F0 ; =ov00_0231AE98
	strh r0, [sl, #0x14]
	add r0, sp, #0x150
	add r2, sp, #0x40
	mov r3, #0x10
	bl gpiValueForKey
	cmp r0, #0
	moveq r0, #0
	beq _02300F20
	add r0, sp, #0x40
	bl atoi
_02300F20:
	str r0, [sl, #0x18]
	ldr r1, [r4, #0x1b8]
	ldr r0, [r4, #0x1bc]
	str r1, [sp, #0x28]
	str r0, [sp, #0x2c]
	cmp r1, #0
	beq _023011A8
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r3, r0
	bne _02300F68
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300F68:
	str sb, [r3]
	ldr r0, [sl]
	mov r2, #0
	str r0, [r3, #8]
	str r5, [r3, #4]
	str r2, [sp]
	mov r2, #5
	add r1, sp, #0x28
	str r2, [sp, #4]
	mov r0, r6
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300FAC:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _02300FF8
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02300FF8:
	ldr r1, _023011EC ; =ov00_0231AE94
	add r0, sp, #0x150
	bl strstr
	cmp r0, #0
	bne _0230103C
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230103C:
	ldrsb r1, [r0, #3]
	cmp r1, #0
	bne _02301078
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301078:
	add r0, r0, #3
	bl atoi
	mov r5, r0
	ldr r1, _023011F4 ; =ov00_0231AEA0
	add r0, sp, #0x150
	bl strstr
	movs r1, r0
	moveq r0, #0
	streqb r0, [sp, #0x50]
	beq _023010B0
	add r0, sp, #0x50
	add r1, r1, #3
	mov r2, #0x100
	bl strzcpy
_023010B0:
	ldr r1, [r4, #0x1d0]
	ldr r0, [r4, #0x1d4]
	str r1, [sp, #0x30]
	str r0, [sp, #0x34]
	cmp r1, #0
	beq _023011A8
	mov r0, #0x108
	bl gsimalloc__cfg
	movs r4, r0
	bne _023010F4
	ldr r1, _023011C8 ; =ov00_0231AE54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023010F4:
	str sb, [r4]
	add r1, sp, #0x50
	add r0, r4, #8
	str r5, [r4, #4]
	bl strcpy
	mov r2, #0
	str r2, [sp]
	add r1, sp, #0x30
	str r2, [sp, #4]
	mov r0, r6
	mov r3, r4
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	beq _023011A8
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230113C:
	ldr r1, _023011CC ; =ov00_0231AE64
	add r2, sp, #0x150
	mov r0, r7
	mov r3, #0x1000
	bl gpiValueForKey
	cmp r0, #0
	bne _02301188
	ldr r2, _023011BC ; =ov00_0231AE18
	mov r0, r6
	mov r1, #1
	bl gpiSetError
	mov r0, r6
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x150
	add sp, sp, #0x1000
	mov r0, #3
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301188:
	mov r4, #0
	str r4, [sp]
	ldr r3, _023011F8 ; =ov00_0231AEA4
	mov r0, r6
	mov r1, sb
	mov r2, #0x67
	str r4, [sp, #4]
	bl GpiSendBuddyMessage
_023011A8:
	mov r0, #0
	add sp, sp, #0x150
	add sp, sp, #0x1000
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_023011B8: .word ov00_0231AE10
_023011BC: .word ov00_0231AE18
_023011C0: .word ov00_0231AE48
_023011C4: .word ov00_0231AE4C
_023011C8: .word ov00_0231AE54
_023011CC: .word ov00_0231AE64
_023011D0: .word ov00_0231AE6C
_023011D4: .word 0x0000040C
_023011D8: .word 0x00000401
_023011DC: .word ov00_0231AE78
_023011E0: .word ov00_0231AE7C
_023011E4: .word ov00_0231AE84
_023011E8: .word ov00_0231AE8C
_023011EC: .word ov00_0231AE94
_023011F0: .word ov00_0231AE98
_023011F4: .word ov00_0231AEA0
_023011F8: .word ov00_0231AEA4
	arm_func_end GpiProcessRecvBuddyMessage

	arm_func_start GpiProcessRecvBuddyStatusInfo
GpiProcessRecvBuddyStatusInfo: ; 0x023011FC
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x14
	sub sp, sp, #0x400
	mov r7, r0
	mov r0, #0
	mov r6, r1
	ldr r4, [r7]
	bl time_gsi
	mov fp, r0
	ldr r1, _02301A08 ; =ov00_0231AEA8
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _0230126C
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_0230126C:
	add r0, sp, #0x14
	bl atoi
	str r0, [sp, #8]
	ldr r1, [sp, #8]
	mov r0, r7
	bl GpiProfileListAdd
	movs r8, r0
	bne _023012A8
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023012A8:
	ldr r5, [r8, #0xc]
	cmp r5, #0
	bne _02301374
	mov r0, #0x3c
	bl gsimalloc__cfg
	str r0, [r8, #0xc]
	cmp r0, #0
	bne _023012E4
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023012E4:
	mov r1, #0
	mov r2, #0x3c
	bl memset
	ldr r0, [r8, #8]
	cmp r0, #0
	beq _0230131C
	ldr r1, [r0]
	ldr r0, [r8, #0xc]
	str r1, [r0]
	ldr r0, [r8, #8]
	bl GpiRemoveBuddyStatus
	mov r0, #0
	str r0, [r8, #8]
	b _02301330
_0230131C:
	ldr r1, [r4, #0x5d0]
	add r0, r1, #1
	str r0, [r4, #0x5d0]
	ldr r0, [r8, #0xc]
	str r1, [r0]
_02301330:
	ldr r2, _02301A14 ; =GpiStatusInfoKeyFree
	mov r0, #8
	mov r1, #1
	bl ArrayNew
	ldr r1, [r8, #0xc]
	str r0, [r1, #0x38]
	ldr r5, [r8, #0xc]
	ldr r0, [r5, #0x38]
	cmp r0, #0
	bne _02301374
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301374:
	ldr r1, _02301A18 ; =ov00_0231AEB4
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023013C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023013C0:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #4]
	ldr r1, _02301A1C ; =ov00_0231AEBC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301418
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301418:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x1c]
	ldr r1, _02301A20 ; =ov00_0231AEC4
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023014C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023014C0:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x20]
	ldr r1, _02301A24 ; =ov00_0231AECC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301518
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301518:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x24]
	ldr r1, _02301A28 ; =ov00_0231AED8
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023015C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023015C0:
	add r0, sp, #0x14
	bl atoi
	mov sl, r0
	add r0, sp, #0x14
	bl atoi
	mov sb, r0
	add r0, sp, #0x14
	bl atoi
	mov r8, r0
	add r0, sp, #0x14
	bl atoi
	mov r1, sl, lsl #0x18
	mov r3, r8, lsr #0x18
	mov r0, r0, lsr #8
	and r2, r1, #0xff000000
	mov r1, sb, lsl #8
	and r3, r3, #0xff
	and r0, r0, #0xff00
	orr r0, r3, r0
	and r1, r1, #0xff0000
	orr r0, r1, r0
	orr r0, r2, r0
	str r0, [r5, #0x28]
	ldr r1, _02301A2C ; =ov00_0231AEE4
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301668
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301668:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x2c]
	ldr r1, _02301A30 ; =ov00_0231AEEC
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023016C0
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023016C0:
	add r0, sp, #0x14
	bl atoi
	strh r0, [r5, #0x2e]
	ldr r1, _02301A34 ; =ov00_0231AEF4
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301718
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301718:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x18]
	ldr r0, [r5, #8]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #8]
	ldr r1, _02301A38 ; =ov00_0231AF00
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301780
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301780:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #8]
	ldr r0, [r5, #0xc]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0xc]
	ldr r1, _02301A3C ; =ov00_0231AF0C
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023017E8
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023017E8:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0xc]
	ldr r0, [r5, #0x10]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0x10]
	ldr r1, _02301A40 ; =ov00_0231AF18
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301850
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301850:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0x10]
	ldr r0, [r5, #0x14]
	bl gsifree__cfg
	mov r0, #0
	str r0, [r5, #0x14]
	ldr r1, _02301A44 ; =ov00_0231AF24
	mov r0, r6
	add r2, sp, #0x14
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _023018B8
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023018B8:
	add r0, sp, #0x14
	bl goastrdup
	str r0, [r5, #0x14]
	ldr r1, _02301A48 ; =ov00_0231AF30
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301910
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301910:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x34]
	ldr r1, _02301A4C ; =ov00_0231AF3C
	add r2, sp, #0x14
	mov r0, r6
	mov r3, #0x400
	bl gpiValueForKey
	cmp r0, #0
	bne _02301968
	ldr r2, _02301A0C ; =ov00_0231AE18
	mov r0, r7
	mov r1, #1
	bl gpiSetError
	mov r0, r7
	mov r1, #3
	mov r2, #1
	bl gpiCallErrorCallback
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301968:
	add r0, sp, #0x14
	bl atoi
	str r0, [r5, #0x30]
	ldr r1, [r4, #0x1b8]
	ldr r0, [r4, #0x1bc]
	str r1, [sp, #0xc]
	str r0, [sp, #0x10]
	cmp r1, #0
	beq _023019F8
	mov r0, #0xc
	bl gsimalloc__cfg
	movs r3, r0
	bne _023019B8
	ldr r1, _02301A10 ; =ov00_0231AE54
	mov r0, r7
	bl gpiSetErrorString
	add sp, sp, #0x14
	add sp, sp, #0x400
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023019B8:
	str fp, [r3, #4]
	ldr r0, [r5]
	mov r2, #0
	str r0, [r3, #8]
	ldr r0, [sp, #8]
	add r1, sp, #0xc
	str r0, [r3]
	str r2, [sp]
	str r2, [sp, #4]
	mov r0, r7
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	cmp r0, #0
	addne sp, sp, #0x14
	addne sp, sp, #0x400
	ldmneia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_023019F8:
	mov r0, #0
	add sp, sp, #0x14
	add sp, sp, #0x400
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02301A08: .word ov00_0231AEA8
_02301A0C: .word ov00_0231AE18
_02301A10: .word ov00_0231AE54
_02301A14: .word GpiStatusInfoKeyFree
_02301A18: .word ov00_0231AEB4
_02301A1C: .word ov00_0231AEBC
_02301A20: .word ov00_0231AEC4
_02301A24: .word ov00_0231AECC
_02301A28: .word ov00_0231AED8
_02301A2C: .word ov00_0231AEE4
_02301A30: .word ov00_0231AEEC
_02301A34: .word ov00_0231AEF4
_02301A38: .word ov00_0231AF00
_02301A3C: .word ov00_0231AF0C
_02301A40: .word ov00_0231AF18
_02301A44: .word ov00_0231AF24
_02301A48: .word ov00_0231AF30
_02301A4C: .word ov00_0231AF3C
	arm_func_end GpiProcessRecvBuddyStatusInfo

	arm_func_start GpiSendServerBuddyMessage
GpiSendServerBuddyMessage: ; 0x02301A50
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0xdb0
	mov r7, r0
	mov r5, r2
	mov r6, r1
	ldr r2, _02301B14 ; =0x00000DAD
	add r0, sp, #0
	mov r1, r3
	ldr r4, [r7]
	bl strzcpy
	ldr r2, _02301B18 ; =ov00_0231AE10
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	mov r2, r5
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B1C ; =ov00_0231ADE4
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B20 ; =ov00_0231AF4C
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r2, r6
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02301B24 ; =ov00_0231AE64
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r7
	add r1, r4, #0x210
	add r2, sp, #0
	bl gpiAppendStringToBuffer
	ldr r2, _02301B28 ; =ov00_0231AE08
	mov r0, r7
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, #0
	add sp, sp, #0xdb0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_02301B14: .word 0x00000DAD
_02301B18: .word ov00_0231AE10
_02301B1C: .word ov00_0231ADE4
_02301B20: .word ov00_0231AF4C
_02301B24: .word ov00_0231AE64
_02301B28: .word ov00_0231AE08
	arm_func_end GpiSendServerBuddyMessage

	arm_func_start GpiSendBuddyMessage
GpiSendBuddyMessage: ; 0x02301B2C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #4
	mov r8, r0
	mov r7, r1
	mov r6, r2
	mov r5, r3
	bl GpiGetPeerByProfile
	movs r4, r0
	bne _02301C0C
	add r2, sp, #0
	mov r0, r8
	mov r1, r7
	bl GpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	ldrneh r0, [r0, #0x20]
	cmpne r0, #0
	bne _02301BAC
	ldr r0, [sp, #0x20]
	cmp r0, #0xb00
	addeq sp, sp, #4
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r0, r8
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl GpiSendServerBuddyMessage
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301BAC:
	mov r0, r8
	mov r1, r7
	mov r2, #1
	bl GpiAddPeer
	movs r4, r0
	addeq sp, sp, #4
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, [sp]
	mov r1, r4
	ldr r0, [r0, #0x1c]
	cmp r0, #0
	mov r0, r8
	bne _02301BF8
	bl GpiPeerGetSig
	cmp r0, #0
	beq _02301C7C
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301BF8:
	bl GpiPeerStartConnect
	cmp r0, #0
	beq _02301C7C
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301C0C:
	ldr r0, [r4]
	cmp r0, #0x6a
	bne _02301C7C
	add r2, sp, #0
	mov r0, r8
	mov r1, r7
	bl GpiGetProfile
	cmp r0, #0
	beq _02301C7C
	ldr r0, [sp]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	movne r0, #0
	strneh r0, [r1, #0x20]
	ldr r0, [sp, #0x20]
	cmp r0, #0xb00
	addeq sp, sp, #4
	moveq r0, #3
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r6, #0x64
	bge _02301C7C
	mov r0, r8
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl GpiSendServerBuddyMessage
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_02301C7C:
	ldr r1, [sp, #0x24]
	cmp r1, #0
	beq _02301C90
	mov r0, r4
	bl GpiPeerAddOp
_02301C90:
	mov r0, r8
	mov r1, r4
	mov r2, r6
	mov r3, r5
	bl GpiPeerAddMessage
	cmp r0, #0
	moveq r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	arm_func_end GpiSendBuddyMessage

	arm_func_start GpiBuddyHandleKeyRequest
GpiBuddyHandleKeyRequest: ; 0x02301CB4
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	mov r4, r1
	add r1, sp, #8
	mov r5, r0
	bl GpiSaveKeysToBuffer
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, pc}
	ldr r0, [sp, #8]
	mov r2, #0x69
	cmp r0, #0
	ldreq r0, _02301D4C ; =ov00_0231AF50
	streq r0, [sp, #8]
	mov r0, #0xb00
	str r0, [sp]
	mov r0, #0
	str r0, [sp, #4]
	ldr r1, [r4, #0x10]
	ldr r3, [sp, #8]
	mov r0, r5
	bl GpiSendBuddyMessage
	cmp r0, #0
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, pc}
	ldr r4, [sp, #8]
	ldr r1, _02301D4C ; =ov00_0231AF50
	mov r0, r4
	bl strcmp
	cmp r0, #0
	beq _02301D40
	mov r0, r4
	bl gsifree__cfg
	mov r0, #0
	str r0, [sp, #8]
_02301D40:
	mov r0, #0
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_02301D4C: .word ov00_0231AF50
	arm_func_end GpiBuddyHandleKeyRequest

	arm_func_start GpiBuddyHandleKeyReply
GpiBuddyHandleKeyReply: ; 0x02301D50
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x3c
	sub sp, sp, #0x800
	str r1, [sp, #8]
	str r2, [sp, #0xc]
	ldr r1, [r1, #0x10]
	add r2, sp, #0x38
	mov sl, r0
	bl GpiGetProfile
	cmp r0, #0
	bne _02301D98
	ldr r1, _02302190 ; =ov00_0231AF54
	mov r0, sl
	bl gpiSetErrorString
	add sp, sp, #0x3c
	add sp, sp, #0x800
	mov r0, #2
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301D98:
	ldr r1, _02302194 ; =ov00_0231AF50
	ldr r0, [sp, #0xc]
	bl strcmp
	cmp r0, #0
	bne _02301E58
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _02301DD0
_02301DBC:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _02301DBC
_02301DD0:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc__cfg
	ldmib r4, {r5, r6}
	mov r3, r0
	mov r2, #0
	str r2, [r3, #4]
	str r2, [r3, #0xc]
	ldr r0, [sp, #8]
	str r2, [r3, #8]
	ldr r0, [r0, #0x10]
	add r1, sp, #0x30
	str r0, [r3]
	str r2, [sp]
	mov r0, sl
	str r6, [sp, #0x30]
	str r5, [sp, #0x34]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
	b _02302180
_02301E58:
	mov r5, #0
	add r4, sp, #0x400
	add r3, sp, #0x600
	ldr r1, [sp, #0xc]
	add r4, r4, #0x3c
	add r2, sp, #0x28
	add r3, r3, #0x3c
	mov r0, sl
	str r5, [sp, #0x2c]
	str r5, [sp, #0x28]
	str r5, [sp, #0x24]
	str r4, [sp]
	bl GpiReadKeyAndValue
	add r0, sp, #0x600
	ldr r1, _02302198 ; =ov00_0231AF68
	add r0, r0, #0x3c
	bl strcmp
	cmp r0, #0
	beq _02301ED4
	ldr r2, _0230219C ; =ov00_0231AF70
	mov r0, sl
	mov r1, #1
	bl gpiSetError
	mov r0, sl
	mov r1, #3
	mov r2, r5
	bl gpiCallErrorCallback
	add sp, sp, #0x3c
	add sp, sp, #0x800
	mov r0, #3
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
_02301ED4:
	mov r0, r4
	bl atoi
	movs r8, r0
	bne _02301F90
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _02301F08
_02301EF4:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _02301EF4
_02301F08:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc__cfg
	ldmib r4, {r5, r6}
	mov r3, r0
	mov r2, #0
	str r2, [r3, #4]
	str r2, [r3, #0xc]
	ldr r0, [sp, #8]
	str r2, [r3, #8]
	ldr r0, [r0, #0x10]
	add r1, sp, #0x1c
	str r0, [r3]
	str r2, [sp]
	mov r0, sl
	str r6, [sp, #0x1c]
	str r5, [sp, #0x20]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
	b _02302180
_02301F90:
	mov r4, r8, lsl #2
	mov r0, r4
	bl gsimalloc__cfg
	str r0, [sp, #0x10]
	mov r0, r4
	bl gsimalloc__cfg
	mov fp, r0
	cmp r8, #0
	mov sb, r5
	ble _023020D4
	add r7, sp, #0x400
	add r6, sp, #0x600
	add r5, sp, #0x23c
	add r4, sp, #0x3c
	add r7, r7, #0x3c
	add r6, r6, #0x3c
_02301FD0:
	ldr r1, [sp, #0xc]
	mov r0, sl
	add r2, sp, #0x28
	mov r3, r6
	str r7, [sp]
	bl GpiReadKeyAndValue
	mov r0, r6
	bl strlen
	mov r1, #2
	str r1, [sp]
	mov r2, r0
	mov r0, r6
	mov r1, r5
	add r3, sp, #0x2c
	bl B64Decode
	ldr r2, [sp, #0x2c]
	mov r1, #0
	mov r0, r7
	strb r1, [r5, r2]
	bl strlen
	mov r1, #2
	str r1, [sp]
	mov r2, r0
	mov r0, r7
	mov r1, r4
	add r3, sp, #0x2c
	bl B64Decode
	ldr r2, [sp, #0x2c]
	mov r1, #0
	mov r0, r5
	strb r1, [r4, r2]
	bl goastrdup
	ldr r1, [sp, #0x10]
	str r0, [r1, sb, lsl #2]
	mov r0, r4
	bl goastrdup
	str r0, [fp, sb, lsl #2]
	ldr r1, [sp, #0x38]
	mov r0, sl
	ldr r1, [r1, #0xc]
	mov r2, r5
	ldr r1, [r1, #0x38]
	add r3, sp, #0x24
	bl GpiStatusInfoCheckKey
	cmp r0, #0
	ldreq r0, [sp, #0x24]
	cmpeq r0, #0
	mov r0, sl
	bne _023020B0
	ldr r1, [sp, #0x38]
	mov r2, r5
	ldr r1, [r1, #0xc]
	mov r3, r4
	ldr r1, [r1, #0x38]
	bl GpiStatusInfoAddKey
	b _023020C8
_023020B0:
	ldr r1, [sp, #0x38]
	mov r2, r5
	ldr r1, [r1, #0xc]
	mov r3, r4
	ldr r1, [r1, #0x38]
	bl GpiStatusInfoSetKey
_023020C8:
	add sb, sb, #1
	cmp sb, r8
	blt _02301FD0
_023020D4:
	ldr r0, [sp, #8]
	ldr r4, [r0, #0x44]
	cmp r4, #0
	beq _023020F8
_023020E4:
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	ldrne r4, [r4, #0xc]
	cmpne r4, #0
	bne _023020E4
_023020F8:
	cmp r4, #0
	addeq sp, sp, #0x3c
	addeq sp, sp, #0x800
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r0, [r4, #0x10]
	cmp r0, #0x68
	bne _02302180
	ldr r0, [r4, #8]
	cmp r0, #0
	beq _02302180
	mov r0, #0x10
	bl gsimalloc__cfg
	ldmib r4, {r5, r6}
	mov r3, r0
	ldr r0, [sp, #0x10]
	str r8, [r3, #0xc]
	stmib r3, {r0, fp}
	ldr r0, [sp, #8]
	mov r2, #0
	ldr r0, [r0, #0x10]
	add r1, sp, #0x14
	str r0, [r3]
	str r2, [sp]
	mov r2, #0xe
	mov r0, sl
	str r6, [sp, #0x14]
	str r5, [sp, #0x18]
	str r2, [sp, #4]
	ldmia r1, {r1, r2}
	bl gpiAddCallback
	ldr r0, [sp, #8]
	mov r1, r4
	bl GpiPeerRemoveOp
_02302180:
	mov r0, #0
	add sp, sp, #0x3c
	add sp, sp, #0x800
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02302190: .word ov00_0231AF54
_02302194: .word ov00_0231AF50
_02302198: .word ov00_0231AF68
_0230219C: .word ov00_0231AF70
	arm_func_end GpiBuddyHandleKeyReply

	arm_func_start GpiAuthBuddyRequest
GpiAuthBuddyRequest: ; 0x023021A0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	add r2, sp, #0
	ldr r5, [r4]
	bl GpiGetProfile
	cmp r0, #0
	bne _023021D0
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021D0:
	ldr r1, [sp]
	ldr r0, [r1, #0x14]
	cmp r0, #0
	bne _023021F4
	ldr r1, _02302268 ; =ov00_0231AF54
	mov r0, r4
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, r4, r5, pc}
_023021F4:
	mov r0, r4
	bl GpiSendAuthBuddyRequest
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	sub r0, r0, #1
	str r0, [r1, #0x18]
	ldr r0, [r5, #0x100]
	cmp r0, #0
	bne _02302260
	ldr r1, [sp]
	ldr r0, [r1, #0x18]
	cmp r0, #0
	bgt _02302260
	ldr r0, [r1, #0x14]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _02302260
	ldr r1, [sp]
	mov r0, r4
	bl GpiRemoveProfile
_02302260:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_02302268: .word ov00_0231AF54
	arm_func_end GpiAuthBuddyRequest

	arm_func_start GpiFixBuddyIndices
GpiFixBuddyIndices: ; 0x0230226C
	ldr r3, [r1, #8]
	cmp r3, #0
	beq _0230228C
	ldr r0, [r3]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r3]
	bgt _023022A8
_0230228C:
	ldr r1, [r1, #0xc]
	cmp r1, #0
	beq _023022A8
	ldr r0, [r1]
	cmp r0, r2
	subgt r0, r0, #1
	strgt r0, [r1]
_023022A8:
	mov r0, #1
	bx lr
	arm_func_end GpiFixBuddyIndices

	arm_func_start GpiDeleteBuddy
GpiDeleteBuddy: ; 0x023022B0
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r2
	mov r6, r0
	add r2, sp, #0
	ldr r4, [r6]
	bl GpiGetProfile
	cmp r0, #0
	bne _023022EC
	ldr r1, _02302504 ; =ov00_0231AF54
	mov r0, r6
	bl gpiSetErrorString
	add sp, sp, #4
	mov r0, #2
	ldmia sp!, {r3, r4, r5, r6, pc}
_023022EC:
	cmp r5, #1
	bne _02302358
	ldr r2, _02302508 ; =ov00_0231AF94
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, _0230250C ; =ov00_0231ADE4
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	ldr r2, [r4, #0x198]
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendIntToBuffer
	ldr r2, _02302510 ; =ov00_0231AFA0
	mov r0, r6
	add r1, r4, #0x210
	bl gpiAppendStringToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, [sp]
	ldr r2, [r2]
	bl gpiAppendIntToBuffer
	mov r0, r6
	add r1, r4, #0x210
	ldr r2, _02302514 ; =ov00_0231AE08
	bl gpiAppendStringToBuffer
_02302358:
	ldr r0, [sp]
	ldr r1, [r0, #8]
	cmp r1, #0
	beq _023023F4
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #8]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #8]
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023023D8
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023023D8:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl gpiProfileMap
_023023F4:
	ldr r0, [sp]
	ldr r1, [r0, #0xc]
	cmp r1, #0
	beq _023024F8
	ldr r0, [r1, #8]
	ldr r5, [r1]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #8]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x10]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x10]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x14]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x14]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	bl gsifree__cfg
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r0, [sp]
	ldr r0, [r0, #0xc]
	ldr r0, [r0, #0x38]
	cmp r0, #0
	beq _023024C0
	bl ArrayFree
	ldr r0, [sp]
	mov r1, #0
	ldr r0, [r0, #0xc]
	str r1, [r0, #0x38]
_023024C0:
	ldr r0, [sp]
	bl GpiCanFreeProfile
	cmp r0, #0
	beq _023024DC
	ldr r1, [sp]
	mov r0, r6
	bl GpiRemoveProfile
_023024DC:
	ldr r0, [r4, #0x5d0]
	ldr r1, _02302518 ; =GpiFixBuddyIndices
	sub r3, r0, #1
	mov r0, r6
	mov r2, r5
	str r3, [r4, #0x5d0]
	bl gpiProfileMap
_023024F8:
	mov r0, #0
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	.align 2, 0
_02302504: .word ov00_0231AF54
_02302508: .word ov00_0231AF94
_0230250C: .word ov00_0231ADE4
_02302510: .word ov00_0231AFA0
_02302514: .word ov00_0231AE08
_02302518: .word GpiFixBuddyIndices
	arm_func_end GpiDeleteBuddy

	arm_func_start GpiAppendCharToBuffer
GpiAppendCharToBuffer: ; 0x0230251C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r4, r1
	ldr r5, [r4, #8]
	ldr r6, [r4, #4]
	mov r8, r0
	mov r7, r2
	cmp r6, r5
	ldr r0, [r4]
	bne _02302568
	add r6, r6, #0x800
	add r1, r6, #1
	bl gsirealloc
	cmp r0, #0
	bne _02302568
	ldr r1, _02302590 ; =ov00_0231AFB0
	mov r0, r8
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_02302568:
	strb r7, [r0, r5]
	add r1, r5, #1
	mov r2, #0
	strb r2, [r0, r1]
	ldr r1, [r4, #8]
	add r1, r1, #1
	str r1, [r4, #8]
	stmia r4, {r0, r6}
	mov r0, r2
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_02302590: .word ov00_0231AFB0
	arm_func_end GpiAppendCharToBuffer

	arm_func_start gpiAppendStringToBufferLen
gpiAppendStringToBufferLen: ; 0x02302594
	stmdb sp!, {r4, r5, r6, r7, r8, sb, sl, lr}
	movs r8, r2
	mov sl, r0
	mov sb, r1
	mov r7, r3
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r4, [sb, #8]
	ldr r5, [sb, #4]
	ldr r6, [sb]
	sub r0, r5, r4
	cmp r0, r7
	bge _02302600
	cmp r7, #0x800
	movlt r0, #0x800
	movge r0, r7
	add r5, r5, r0
	mov r0, r6
	add r1, r5, #1
	bl gsirealloc
	movs r6, r0
	bne _02302600
	ldr r1, _02302634 ; =ov00_0231AFB0
	mov r0, sl
	bl gpiSetErrorString
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
_02302600:
	mov r1, r8
	mov r2, r7
	add r0, r6, r4
	bl memcpy
	add r1, r4, r7
	mov r0, #0
	strb r0, [r6, r1]
	ldr r1, [sb, #8]
	add r1, r1, r7
	str r1, [sb, #8]
	str r5, [sb, #4]
	str r6, [sb]
	ldmia sp!, {r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_02302634: .word ov00_0231AFB0
	arm_func_end gpiAppendStringToBufferLen

