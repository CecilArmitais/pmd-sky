	.include "asm/macros.inc"
	.include "include/gp.inc"

	.text

	arm_func_start gpInitialize
gpInitialize: ; 0x022FEF28
	stmdb sp!, {r3, lr}
	ldr ip, _022FEF54 ; =__GSIACResult
	ldr ip, [ip]
	cmp ip, #1
	movne r0, #2
	ldmneia sp!, {r3, pc}
	cmp r0, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	bl gpiInitialize
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEF54: .word __GSIACResult
	arm_func_end gpInitialize

	arm_func_start gpDestroy
gpDestroy: ; 0x022FEF58
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	ldmeqia sp!, {r3, pc}
	bl gpiDestroy
	ldmia sp!, {r3, pc}
	arm_func_end gpDestroy

	arm_func_start gpProcess
gpProcess: ; 0x022FEF74
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne r1, [r0]
	cmpne r1, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r1, #0
	bl gpiProcess
	ldmia sp!, {r3, pc}
	arm_func_end gpProcess

	arm_func_start gpSetCallback
gpSetCallback: ; 0x022FEFA8
	stmdb sp!, {r3, lr}
	cmp r0, #0
	ldrne ip, [r0]
	cmpne ip, #0
	moveq r0, #2
	ldmeqia sp!, {r3, pc}
	cmp r1, #0
	blt _022FEFD0
	cmp r1, #9
	blt _022FEFE0
_022FEFD0:
	ldr r1, _022FEFF4 ; =ov00_0231AC08
	bl gpiSetErrorString
	mov r0, #2
	ldmia sp!, {r3, pc}
_022FEFE0:
	add r0, ip, r1, lsl #3
	str r2, [r0, #0x1a8]
	str r3, [r0, #0x1ac]
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FEFF4: .word ov00_0231AC08
	arm_func_end gpSetCallback

	arm_func_start gpConnectPreAuthenticatedA
gpConnectPreAuthenticatedA: ; 0x022FEFF8
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x44
	movs lr, r0
	ldrne ip, [lr]
	cmpne ip, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r1, #0
	ldrnesb r4, [r1]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	cmp r2, #0
	ldrnesb r4, [r2]
	cmpne r4, #0
	addeq sp, sp, #0x44
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr r4, [sp, #0x54]
	cmp r4, #0
	bne _022FF068
	ldr r1, _022FF0F4 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x44
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF068:
	ldr ip, [ip, #0x108]
	cmp ip, #0
	beq _022FF0B0
	add r3, sp, #0x24
	mov r0, #0
	mov r2, r3
	mov r1, r0
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2!, {r0, r1}
	stmia r2, {r0, r1}
	ldr r2, [sp, #0x58]
	mov r0, lr
	mov r1, r3
	blx r4
	add sp, sp, #0x44
	mov r0, #0
	ldmia sp!, {r3, r4, pc}
_022FF0B0:
	ldr lr, _022FF0F8 ; =ov00_0231AC28
	mov ip, #0
	str lr, [sp]
	stmib sp, {r1, r2, ip}
	str r3, [sp, #0x10]
	str ip, [sp, #0x14]
	ldr r1, [sp, #0x50]
	ldr ip, [sp, #0x58]
	str r1, [sp, #0x18]
	str r4, [sp, #0x1c]
	mov r1, lr
	mov r2, lr
	mov r3, lr
	str ip, [sp, #0x20]
	bl gpiConnect
	add sp, sp, #0x44
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF0F4: .word ov00_0231AC18
_022FF0F8: .word ov00_0231AC28
	arm_func_end gpConnectPreAuthenticatedA

	arm_func_start gpDisconnect
gpDisconnect: ; 0x022FF0FC
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r1, [r4]
	cmpne r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r1, #0x108]
	cmp r1, #0
	ldmneia sp!, {r4, pc}
	mov r1, #1
	bl gpiDisconnect
	mov r0, r4
	bl gpiReset
	ldmia sp!, {r4, pc}
	arm_func_end gpDisconnect

	arm_func_start gpProfileSearchA
gpProfileSearchA: ; 0x022FF130
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #0x2c
	cmp r0, #0
	ldrne r4, [r0]
	cmpne r4, #0
	addeq sp, sp, #0x2c
	moveq r0, #2
	ldmeqia sp!, {r3, r4, pc}
	ldr ip, [sp, #0x48]
	cmp ip, #0
	bne _022FF170
	ldr r1, _022FF1F0 ; =ov00_0231AC18
	bl gpiSetErrorString
	add sp, sp, #0x2c
	mov r0, #2
	ldmia sp!, {r3, r4, pc}
_022FF170:
	ldr r4, [r4, #0x108]
	cmp r4, #0
	beq _022FF1B0
	add r1, sp, #0x1c
	mov r4, #0
	ldr r2, [sp, #0x4c]
	ldr r3, _022FF1F4 ; =0x00000601
	str r4, [r1, #8]
	str r4, [r1]
	str r4, [r1, #4]
	str r4, [r1, #0xc]
	str r3, [sp, #0x24]
	blx ip
	add sp, sp, #0x2c
	mov r0, r4
	ldmia sp!, {r3, r4, pc}
_022FF1B0:
	ldr r4, [sp, #0x38]
	ldr lr, [sp, #0x3c]
	str r4, [sp]
	ldr r4, [sp, #0x40]
	str lr, [sp, #4]
	str r4, [sp, #8]
	mov r4, #0
	ldr lr, [sp, #0x44]
	str r4, [sp, #0xc]
	str lr, [sp, #0x10]
	ldr lr, [sp, #0x4c]
	str ip, [sp, #0x14]
	str lr, [sp, #0x18]
	bl gpiProfileSearch
	add sp, sp, #0x2c
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FF1F0: .word ov00_0231AC18
_022FF1F4: .word 0x00000601
	arm_func_end gpProfileSearchA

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
	bl gpiGetInfo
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
	bl gpiSetInfos
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF320: .word ov00_0231AC2C
	arm_func_end gpSetInfosA

	arm_func_start gpSendBuddyRequestA
gpSendBuddyRequestA: ; 0x022FF324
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
	arm_func_end gpSendBuddyRequestA

	arm_func_start gpAuthBuddyRequest
gpAuthBuddyRequest: ; 0x022FF498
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
	bl gpiAuthBuddyRequest
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF4E4: .word ov00_0231AC2C
	arm_func_end gpAuthBuddyRequest

	arm_func_start gpDenyBuddyRequest
gpDenyBuddyRequest: ; 0x022FF4E8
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
	bl gpiGetProfile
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
	bl gsifree
	ldr r0, [sp]
	mov r1, #0
	str r1, [r0, #0x14]
	ldr r0, [sp]
	bl gpiCanFreeProfile
	cmp r0, #0
	beq _022FF59C
	ldr r1, [sp]
	mov r0, r4
	bl gpiRemoveProfile
_022FF59C:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022FF5A4: .word ov00_0231AC2C
	arm_func_end gpDenyBuddyRequest

	arm_func_start gpGetNumBuddies
gpGetNumBuddies: ; 0x022FF5A8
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
	arm_func_end gpGetNumBuddies

	arm_func_start gpGetBuddyStatus
gpGetBuddyStatus: ; 0x022FF5D8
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
	arm_func_end gpGetBuddyStatus

	arm_func_start gpGetBuddyIndex
gpGetBuddyIndex: ; 0x022FF768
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
	bl gpiGetProfile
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
	bl gpiGetProfile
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
	arm_func_end gpGetBuddyIndex

	arm_func_start gpIsBuddy
gpIsBuddy: ; 0x022FF808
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
	bl gpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #8]
	cmpne r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	add r2, sp, #0
	mov r0, r5
	mov r1, r4
	bl gpiGetProfile
	cmp r0, #0
	ldrne r0, [sp]
	ldrne r0, [r0, #0xc]
	cmpne r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end gpIsBuddy

	arm_func_start gpDeleteBuddy
gpDeleteBuddy: ; 0x022FF880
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
	bl gpiDeleteBuddy
	cmp r0, #0
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FF8D8: .word ov00_0231AC2C
	arm_func_end gpDeleteBuddy

	arm_func_start gpSetStatusA
gpSetStatusA: ; 0x022FF8DC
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
	arm_func_end gpSetStatusA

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
	bl gpiSendBuddyMessage
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022FFBA0: .word ov00_0231AC2C
_022FFBA4: .word ov00_0231AD20
	arm_func_end gpSendBuddyMessageA

	arm_func_start gpGetReversBuddiesList
gpGetReversBuddiesList: ; 0x022FFBA8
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
	bl gpiOthersBuddyList
	add sp, sp, #0x14
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_022FFC54: .word ov00_0231AC18
_022FFC58: .word ov00_0231AC2C
	arm_func_end gpGetReversBuddiesList
