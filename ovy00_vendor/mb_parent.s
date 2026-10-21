	.include "asm/macros.inc"
	.include "include/mb_parent.inc"

	.text

	arm_func_start MB_CommSetParentStateCallback
MB_CommSetParentStateCallback: ; 0x022C3270
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _022C3294 ; =ov00_0232502C
	ldr r1, [r1]
	add r1, r1, #0x1000
	str r4, [r1, #0x4e4]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C3294: .word ov00_0232502C
	arm_func_end MB_CommSetParentStateCallback

	arm_func_start MB_CommGetParentState
MB_CommGetParentState: ; 0x022C3298
	stmdb sp!, {r4, lr}
	ldr r1, _022C32E0 ; =ov00_0232502C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	beq _022C32D8
	bl IsChildAidValid
	cmp r0, #0
	beq _022C32D8
	ldr r0, _022C32E0 ; =ov00_0232502C
	sub r1, r4, #1
	ldr r0, [r0]
	add r0, r0, r1, lsl #2
	add r0, r0, #0x1000
	ldr r0, [r0, #0x4e8]
	ldmia sp!, {r4, pc}
_022C32D8:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C32E0: .word ov00_0232502C
	arm_func_end MB_CommGetParentState

	arm_func_start MB_CommGetChildUser
MB_CommGetChildUser: ; 0x022C32E4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	bl OS_DisableInterrupts
	ldr r1, _022C3364 ; =ov00_0232502C
	mov r4, r0
	ldr r0, [r1]
	cmp r0, #0
	beq _022C3354
	mov r0, r5
	bl IsChildAidValid
	cmp r0, #0
	beq _022C3354
	ldr r0, _022C3364 ; =ov00_0232502C
	sub r1, r5, #1
	ldr r3, [r0]
	mov r2, #0x16
	add r0, r3, #0x1340
	mla r0, r1, r2, r0
	add r1, r3, #0x72
	add r1, r1, #0x1700
	bl MI_CpuCopy8
	mov r0, r4
	bl OS_RestoreInterrupts
	ldr r0, _022C3364 ; =ov00_0232502C
	ldr r0, [r0]
	add r0, r0, #0x72
	add r0, r0, #0x1700
	ldmia sp!, {r3, r4, r5, pc}
_022C3354:
	mov r0, r4
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C3364: .word ov00_0232502C
	arm_func_end MB_CommGetChildUser

	arm_func_start MB_CommIsBootable
MB_CommIsBootable: ; 0x022C3368
	stmdb sp!, {r4, lr}
	ldr r1, _022C33B8 ; =ov00_0232502C
	mov r4, r0
	ldr r1, [r1]
	cmp r1, #0
	beq _022C33B0
	bl IsChildAidValid
	cmp r0, #0
	beq _022C33B0
	ldr r0, _022C33B8 ; =ov00_0232502C
	sub r1, r4, #1
	ldr r0, [r0]
	add r0, r0, r1, lsl #2
	add r0, r0, #0x1000
	ldr r0, [r0, #0x4e8]
	cmp r0, #7
	moveq r0, #1
	ldmeqia sp!, {r4, pc}
_022C33B0:
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C33B8: .word ov00_0232502C
	arm_func_end MB_CommIsBootable

	arm_func_start MB_CommResponseRequest
MB_CommResponseRequest: ; 0x022C33BC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r4, r1
	mov r7, r0
	bl OS_DisableInterrupts
	mov r6, r0
	cmp r4, #3
	addls pc, pc, r4, lsl #2
	b _022C341C
_022C33DC: ; jump table
	b _022C33EC ; case 0
	b _022C33F8 ; case 1
	b _022C3404 ; case 2
	b _022C3410 ; case 3
_022C33EC:
	mov r5, #0xa
	mov r4, #4
	b _022C342C
_022C33F8:
	mov r5, #0xa
	mov r4, #3
	b _022C342C
_022C3404:
	mov r5, #0xe
	mov r4, #2
	b _022C342C
_022C3410:
	mov r5, #7
	mov r4, #5
	b _022C342C
_022C341C:
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C342C:
	ldr r0, _022C3498 ; =ov00_0232502C
	ldr r0, [r0]
	cmp r0, #0
	beq _022C3488
	mov r0, r7
	bl IsChildAidValid
	cmp r0, #0
	beq _022C3488
	ldr r0, _022C3498 ; =ov00_0232502C
	sub r2, r7, #1
	ldr r1, [r0]
	add r0, r1, r2, lsl #2
	add r0, r0, #0x1000
	ldr r0, [r0, #0x4e8]
	cmp r5, r0
	bne _022C3488
	add r0, r1, r2, lsl #1
	add r1, r0, #0x1700
	mov r0, r6
	strh r4, [r1, #0x54]
	bl OS_RestoreInterrupts
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C3488:
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C3498: .word ov00_0232502C
	arm_func_end MB_CommResponseRequest

	arm_func_start MBi_CommChangeParentState
MBi_CommChangeParentState: ; 0x022C349C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl IsChildAidValid
	cmp r0, #0
	beq _022C34D0
	ldr r0, _022C34E4 ; =ov00_0232502C
	sub r1, r6, #1
	ldr r0, [r0]
	add r0, r0, r1, lsl #2
	add r0, r0, #0x1000
	str r5, [r0, #0x4e8]
_022C34D0:
	mov r0, r6
	mov r1, r5
	mov r2, r4
	bl MBi_CommChangeParentStateCallbackOnly
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C34E4: .word ov00_0232502C
	arm_func_end MBi_CommChangeParentState

	arm_func_start MBi_CommChangeParentStateCallbackOnly
MBi_CommChangeParentStateCallbackOnly: ; 0x022C34E8
	stmdb sp!, {r3, lr}
	ldr r3, _022C350C ; =ov00_0232502C
	ldr r3, [r3]
	add r3, r3, #0x1000
	ldr r3, [r3, #0x4e4]
	cmp r3, #0
	ldmeqia sp!, {r3, pc}
	blx r3
	ldmia sp!, {r3, pc}
	.align 2, 0
_022C350C: .word ov00_0232502C
	arm_func_end MBi_CommChangeParentStateCallbackOnly

	arm_func_start MBi_CommParentCallback
MBi_CommParentCallback: ; 0x022C3510
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r5, r0
	mov r4, r1
	cmp r5, #0x19
	bgt _022C3568
	bge _022C37AC
	cmp r5, #0x11
	bgt _022C355C
	bge _022C3960
	cmp r5, #3
	bgt _022C3960
	cmp r5, #0
	blt _022C3960
	beq _022C35A0
	cmp r5, #1
	beq _022C35C4
	cmp r5, #3
	beq _022C37A0
	b _022C3960
_022C355C:
	cmp r5, #0x15
	beq _022C358C
	b _022C3960
_022C3568:
	cmp r5, #0xff
	bgt _022C3580
	bge _022C384C
	cmp r5, #0x1c
	beq _022C37B4
	b _022C3960
_022C3580:
	cmp r5, #0x100
	beq _022C38BC
	b _022C3960
_022C358C:
	mov r2, r4
	mov r0, #0
	mov r1, #1
	bl MBi_CommChangeParentState
	b _022C3960
_022C35A0:
	ldrh r0, [r4, #0x10]
	cmp r0, #0
	beq _022C3960
	cmp r0, #0x10
	bhs _022C3960
	mov r2, r4
	mov r1, #2
	bl MBi_CommChangeParentState
	b _022C3960
_022C35C4:
	ldrh r0, [r4, #0x10]
	cmp r0, #0
	beq _022C3960
	cmp r0, #0x10
	bhs _022C3960
	ldr r2, _022C39A8 ; =ov00_0232502C
	sub r0, r0, #1
	ldr r3, [r2]
	mov r1, #0
	add r0, r3, r0, lsl #1
	add r0, r0, #0x1400
	strh r1, [r0, #0x8a]
	ldr r0, [r2]
	ldrh r2, [r4, #0x10]
	add r0, r0, #0xa8
	add r3, r0, #0x1400
	sub r0, r2, #1
	add r0, r3, r0, lsl #2
	mov r2, #4
	bl MI_CpuFill8
	ldr r0, _022C39A8 ; =ov00_0232502C
	ldrh r1, [r4, #0x10]
	ldr r0, [r0]
	mov r2, #0x16
	add r0, r0, #0x1340
	sub r1, r1, #1
	mla r0, r1, r2, r0
	mov r1, #0
	bl MI_CpuFill8
	ldrh r0, [r4, #0x10]
	bl MBi_ClearParentPieceBuffer
	ldrh r1, [r4, #0x10]
	ldr r0, _022C39A8 ; =ov00_0232502C
	mov r3, #0
	ldr r2, [r0]
	sub r1, r1, #1
	add r1, r2, r1, lsl #1
	add r1, r1, #0x1700
	strh r3, [r1, #0x54]
	ldrh r7, [r4, #0x10]
	ldr r8, [r0]
	sub r2, r3, #1
	sub r6, r7, #1
	add r1, r8, r6
	add r1, r1, #0x1500
	ldrsb r3, [r1, #0x26]
	cmp r3, r2
	beq _022C36F0
	ldr r1, _022C39AC ; =0x000005D4
	and r2, r3, #0xff
	mul r1, r2, r1
	add r2, r8, r1
	add r8, r2, #0x1d00
	mov r3, #1
	ldrh sb, [r8, #0x4e]
	mvn r2, r3, lsl r7
	and sb, sb, r2
	strh sb, [r8, #0x4e]
	ldr r8, [r0]
	sub sb, r3, #2
	add r8, r8, r1
	add r8, r8, #0x1d00
	ldrh ip, [r8, #0x50]
	orr r3, ip, r3, lsl r7
	strh r3, [r8, #0x50]
	ldr r3, [r0]
	add r3, r3, r6
	add r3, r3, #0x1000
	strb sb, [r3, #0x526]
	ldr r0, [r0]
	add r0, r0, r1
	add r0, r0, #0x1d00
	ldrh r1, [r0, #0x4c]
	and r1, r1, r2
	strh r1, [r0, #0x4c]
_022C36F0:
	ldr r1, _022C39A8 ; =ov00_0232502C
	ldrh r2, [r4, #0x10]
	ldr r6, [r1]
	mov r3, #1
	add r0, r6, #0x1500
	ldrh r0, [r0, #0x36]
	tst r0, r3, lsl r2
	beq _022C373C
	add r0, r6, #0x1000
	ldrb r2, [r0, #0x535]
	sub r2, r2, #1
	strb r2, [r0, #0x535]
	ldr r0, [r1]
	ldrh r1, [r4, #0x10]
	add r0, r0, #0x1500
	ldrh r2, [r0, #0x36]
	mvn r1, r3, lsl r1
	and r1, r2, r1
	strh r1, [r0, #0x36]
_022C373C:
	ldrh r0, [r4, #0x10]
	ldr r1, _022C39A8 ; =ov00_0232502C
	ldr r2, [r1]
	sub r1, r0, #1
	add r1, r2, r1, lsl #2
	add r1, r1, #0x1000
	ldr r1, [r1, #0x4e8]
	cmp r1, #8
	bne _022C376C
	mov r1, #9
	mov r2, #0
	bl MBi_CommChangeParentState
_022C376C:
	ldrh r0, [r4, #0x10]
	mov r2, r4
	mov r1, #3
	bl MBi_CommChangeParentState
	ldrh r1, [r4, #0x10]
	ldr r0, _022C39A8 ; =ov00_0232502C
	mov r3, #0
	ldr r2, [r0]
	sub r0, r1, #1
	add r0, r2, r0, lsl #2
	add r0, r0, #0x1000
	str r3, [r0, #0x4e8]
	b _022C3960
_022C37A0:
	mov r0, r4
	bl MBi_CommParentRecvData
	b _022C3960
_022C37AC:
	bl MBi_CommParentSendData
	b _022C3960
_022C37B4:
	mov r8, #0
	ldr r6, _022C39A8 ; =ov00_0232502C
	ldr r4, _022C39AC ; =0x000005D4
	mov r7, r8
_022C37C4:
	mul sb, r8, r4
	ldr r1, [r6]
	add r2, r1, sb
	add r0, r2, #0x1000
	ldrb r0, [r0, #0xd52]
	cmp r0, #0
	addne r2, r2, #0x1d00
	ldrneh r3, [r2, #0x50]
	cmpne r3, #0
	beq _022C3814
	add r0, r1, #0x6c
	add r0, r0, #0x1800
	ldrh r2, [r2, #0x4e]
	add r0, r0, sb
	add r1, r1, #0x1340
	bl MB_UpdateGameInfoMember
	ldr r0, [r6]
	add r0, r0, sb
	add r0, r0, #0x1d00
	strh r7, [r0, #0x50]
_022C3814:
	add r0, r8, #1
	and r8, r0, #0xff
	cmp r8, #0x10
	blo _022C37C4
	bl MBi_GetGgid
	mov r6, r0
	bl MBi_GetTgid
	mov r4, r0
	bl MBi_GetAttribute
	mov r2, r0
	mov r0, r6
	mov r1, r4
	bl MB_SendGameInfoBeacon
	b _022C3960
_022C384C:
	ldrh r0, [r4, #2]
	cmp r0, #0xf
	addls pc, pc, r0, lsl #2
	b _022C38AC
_022C385C: ; jump table
	b _022C38AC ; case 0
	b _022C389C ; case 1
	b _022C38AC ; case 2
	b _022C38AC ; case 3
	b _022C389C ; case 4
	b _022C389C ; case 5
	b _022C389C ; case 6
	b _022C38AC ; case 7
	b _022C389C ; case 8
	b _022C389C ; case 9
	b _022C38AC ; case 10
	b _022C38AC ; case 11
	b _022C38AC ; case 12
	b _022C38AC ; case 13
	b _022C38AC ; case 14
	b _022C38AC ; case 15
_022C389C:
	mov r0, #0
	mov r1, #9
	bl MBi_CommCallParentError
	b _022C3960
_022C38AC:
	mov r0, #0
	mov r1, #8
	bl MBi_CommCallParentError
	b _022C3960
_022C38BC:
	ldrh r0, [r4]
	cmp r0, #0x1d
	addls pc, pc, r0, lsl #2
	b _022C3954
_022C38CC: ; jump table
	b _022C3944 ; case 0
	b _022C3954 ; case 1
	b _022C3954 ; case 2
	b _022C3954 ; case 3
	b _022C3954 ; case 4
	b _022C3954 ; case 5
	b _022C3954 ; case 6
	b _022C3944 ; case 7
	b _022C3944 ; case 8
	b _022C3954 ; case 9
	b _022C3954 ; case 10
	b _022C3954 ; case 11
	b _022C3954 ; case 12
	b _022C3944 ; case 13
	b _022C3944 ; case 14
	b _022C3944 ; case 15
	b _022C3954 ; case 16
	b _022C3944 ; case 17
	b _022C3944 ; case 18
	b _022C3954 ; case 19
	b _022C3954 ; case 20
	b _022C3944 ; case 21
	b _022C3954 ; case 22
	b _022C3954 ; case 23
	b _022C3954 ; case 24
	b _022C3944 ; case 25
	b _022C3954 ; case 26
	b _022C3954 ; case 27
	b _022C3954 ; case 28
	b _022C3944 ; case 29
_022C3944:
	mov r0, #0
	mov r1, #9
	bl MBi_CommCallParentError
	b _022C3960
_022C3954:
	mov r0, #0
	mov r1, #8
	bl MBi_CommCallParentError
_022C3960:
	cmp r5, #0x11
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r1, _022C39A8 ; =ov00_0232502C
	mov r0, #0
	ldr r1, [r1]
	mov r2, #0x7d00
	add r3, r1, #0x1000
	ldr r4, [r3, #0x4e4]
	bl MIi_CpuClearFast
	ldr r1, _022C39A8 ; =ov00_0232502C
	mov r0, #0
	str r0, [r1]
	cmp r4, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r2, r0
	mov r1, #0xc
	blx r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022C39A8: .word ov00_0232502C
_022C39AC: .word 0x000005D4
	arm_func_end MBi_CommParentCallback

	arm_func_start MBi_CommParentRecvDataPerChild
MBi_CommParentRecvDataPerChild: ; 0x022C39B0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, lr}
	sub sp, sp, #0x34
	movs r6, r1
	addeq sp, sp, #0x34
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	cmp r6, #0xf
	addhi sp, sp, #0x34
	ldmhiia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r1, sp, #0x20
	mov r2, r6
	add r0, r0, #0xa
	bl MBi_SetRecvBufferFromChild
	ldr r1, _022C3E88 ; =ov00_0232502C
	ldrb r7, [sp, #0x20]
	ldr r2, [r1]
	sub r3, r6, #1
	add r4, r2, r3, lsl #2
	add r4, r4, #0x1000
	ldr r4, [r4, #0x4e8]
	mov r5, r0
	cmp r7, #0xb
	addls pc, pc, r7, lsl #2
	b _022C3E80
_022C3A0C: ; jump table
	b _022C3E80 ; case 0
	b _022C3E80 ; case 1
	b _022C3E80 ; case 2
	b _022C3E80 ; case 3
	b _022C3E80 ; case 4
	b _022C3E80 ; case 5
	b _022C3E80 ; case 6
	b _022C3A3C ; case 7
	b _022C3CD4 ; case 8
	b _022C3D7C ; case 9
	b _022C3DEC ; case 10
	b _022C3E80 ; case 11
_022C3A3C:
	cmp r4, #2
	bne _022C3AE4
	cmp r5, #0
	addeq sp, sp, #0x34
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r1, sp, #0
	mov r2, #0x1d
	bl MI_CpuCopy8
	ldr r2, _022C3E88 ; =ov00_0232502C
	sub r0, r6, #1
	ldr r1, [r2]
	ldr r3, [sp]
	add r1, r1, r0, lsl #2
	add r1, r1, #0x1000
	str r3, [r1, #0x4a8]
	ldr r1, [r2]
	ldrh r3, [sp, #0x1a]
	add r1, r1, r0, lsl #1
	add r1, r1, #0x1400
	strh r3, [r1, #0x8a]
	ldr r1, [r2]
	mov r2, #0x16
	add r1, r1, #0x1340
	mla r1, r0, r2, r1
	add r0, sp, #4
	bl MI_CpuCopy8
	ldr r0, _022C3E88 ; =ov00_0232502C
	sub r2, r6, #1
	ldr r3, [r0]
	mov r0, #0x16
	mul r7, r2, r0
	add r8, r3, #0x1340
	and r1, r6, #0xff
	ldrb r3, [r8, r7]
	mov r0, r1, lsl #0x1c
	add r2, sp, #4
	bic r1, r3, #0xf0
	orr r1, r1, r0, lsr #24
	strb r1, [r8, r7]
	mov r0, r6
	mov r1, #0xa
	bl MBi_CommChangeParentState
_022C3AE4:
	cmp r4, #0xa
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldrb lr, [r5, #0x1c]
	mov r0, #0
	cmp lr, #0x10
	bhs _022C3B40
	ldr r2, _022C3E88 ; =ov00_0232502C
	ldr r1, _022C3E8C ; =0x000005D4
	ldr r3, [r2]
	mla r4, lr, r1, r3
	add r1, r4, #0x1000
	ldrb r2, [r1, #0xd52]
	cmp r2, #0
	beq _022C3B40
	sub r2, r6, #1
	add r3, r3, r2, lsl #2
	ldr r2, [r1, #0xd40]
	add r1, r3, #0x1000
	ldr r3, [r1, #0x4a8]
	ldr r1, [r2, #0x14]
	cmp r3, r1
	beq _022C3B60
_022C3B40:
	ldr r0, _022C3E88 ; =ov00_0232502C
	sub r1, r6, #1
	ldr r0, [r0]
	mov r2, #4
	add r0, r0, r1, lsl #1
	add r0, r0, #0x1700
	strh r2, [r0, #0x54]
	b _022C3BDC
_022C3B60:
	mov r5, r0
	add r1, r4, #0x1d00
	mov r3, #1
	b _022C3B88
_022C3B70:
	ldrh r2, [r1, #0x4e]
	tst r2, r3, lsl r5
	addne r0, r0, #1
	add r2, r5, #1
	andne r0, r0, #0xff
	and r5, r2, #0xff
_022C3B88:
	cmp r5, #0x10
	blo _022C3B70
	ldr r2, _022C3E88 ; =ov00_0232502C
	ldr r1, _022C3E8C ; =0x000005D4
	ldr r2, [r2]
	mla r1, lr, r1, r2
	add r1, r1, #0x1000
	ldr r1, [r1, #0xd40]
	ldrb r1, [r1, #0x18]
	cmp r0, r1
	blo _022C3BDC
	sub r0, r6, #1
	add r1, r2, r0, lsl #1
	add r3, r1, #0x1700
	mov r2, #0
	mov r0, r6
	mov r1, #0xb
	strh r2, [r3, #0x54]
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3BDC:
	ldr r3, _022C3E88 ; =ov00_0232502C
	sub ip, r6, #1
	ldr r1, [r3]
	add r0, r1, ip, lsl #1
	add r4, r0, #0x1700
	ldrh r0, [r4, #0x54]
	cmp r0, #3
	beq _022C3C0C
	cmp r0, #4
	beq _022C3CB8
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3C0C:
	add r0, r1, #0x1500
	ldrh r0, [r0, #0x36]
	mov r5, #1
	tst r0, r5, lsl r6
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r1, r1, #0x1000
	ldrb r4, [r1, #0x535]
	ldr r2, _022C3E8C ; =0x000005D4
	mov r0, r6
	add r4, r4, #1
	strb r4, [r1, #0x535]
	ldr r1, [r3]
	mul r4, lr, r2
	add r7, r1, #0x1500
	ldrh r8, [r7, #0x36]
	mov r2, #0
	mov r1, #5
	orr r8, r8, r5, lsl r6
	strh r8, [r7, #0x36]
	ldr r7, [r3]
	add r7, r7, ip
	add r7, r7, #0x1000
	strb lr, [r7, #0x526]
	ldr r7, [r3]
	add r7, r7, #0x4e
	add lr, r7, #0x1d00
	ldrh r7, [lr, r4]
	orr r7, r7, r5, lsl r6
	strh r7, [lr, r4]
	ldr r7, [r3]
	add r7, r7, #0xd50
	add lr, r7, #0x1000
	ldrh r7, [lr, r4]
	orr r5, r7, r5, lsl r6
	strh r5, [lr, r4]
	ldr r3, [r3]
	add r3, r3, ip, lsl #1
	add r3, r3, #0x1700
	strh r2, [r3, #0x54]
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3CB8:
	mov r2, #0
	mov r0, r6
	mov r1, #4
	strh r2, [r4, #0x54]
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3CD4:
	cmp r4, #5
	bne _022C3CF4
	mov r0, r6
	mov r1, #0xe
	mov r2, #0
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3CF4:
	cmp r4, #0xe
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r0, r2, r3, lsl #1
	add r0, r0, #0x1700
	ldrh r0, [r0, #0x54]
	cmp r0, #2
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r0, r2, r3
	add r0, r0, #0x1000
	ldrb r7, [r0, #0x526]
	ldr r4, _022C3E8C ; =0x000005D4
	add r0, r2, #0x14c
	mul r5, r7, r4
	add r7, r0, #0x1c00
	ldrh r4, [r7, r5]
	mov r0, #1
	mov r2, #0
	orr r0, r4, r0, lsl r6
	strh r0, [r7, r5]
	ldr r4, [r1]
	mov r0, r6
	add r4, r4, r5
	add r4, r4, #0x1d00
	strh r2, [r4, #0x48]
	ldr r4, [r1]
	mov r1, #6
	add r3, r4, r3, lsl #1
	add r3, r3, #0x1700
	strh r2, [r3, #0x54]
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3D7C:
	cmp r4, #6
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r0, r2, r3
	add r0, r0, #0x1000
	ldrb r4, [r0, #0x526]
	cmp r4, #0xff
	addeq sp, sp, #0x34
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r0, _022C3E8C ; =0x000005D4
	ldrh r1, [sp, #0x22]
	mla r0, r4, r0, r2
	add r0, r0, #0x1d00
	ldrh r0, [r0, #0x4a]
	bl MBi_calc_nextsendblock
	ldr r2, _022C3E88 ; =ov00_0232502C
	ldr r1, _022C3E8C ; =0x000005D4
	ldr r3, [r2]
	ldr r2, _022C3E90 ; =ov00_0231F564
	mla r1, r4, r1, r3
	add r1, r1, #0x1d00
	strh r0, [r1, #0x4a]
	ldr r1, [r2]
	mov r0, #1
	orr r0, r1, r0, lsl r4
	str r0, [r2]
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3DEC:
	cmp r4, #6
	bne _022C3E48
	add r0, r2, r3
	add r0, r0, #0x1000
	ldrb r3, [r0, #0x526]
	cmp r3, #0xff
	addeq sp, sp, #0x34
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, pc}
	ldr r1, _022C3E8C ; =0x000005D4
	add r0, r2, #0x14c
	mul r4, r3, r1
	add r5, r0, #0x1c00
	mov r0, #1
	ldrh r1, [r5, r4]
	mvn r0, r0, lsl r6
	and r3, r1, r0
	mov r0, r6
	mov r1, #7
	mov r2, #0
	strh r3, [r5, r4]
	bl MBi_CommChangeParentState
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
_022C3E48:
	cmp r4, #7
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	add r0, r2, r3, lsl #1
	add r3, r0, #0x1700
	ldrh r0, [r3, #0x54]
	cmp r0, #5
	addne sp, sp, #0x34
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, pc}
	mov r2, #0
	mov r0, r6
	mov r1, #8
	strh r2, [r3, #0x54]
	bl MBi_CommChangeParentState
_022C3E80:
	add sp, sp, #0x34
	ldmia sp!, {r3, r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022C3E88: .word ov00_0232502C
_022C3E8C: .word 0x000005D4
_022C3E90: .word ov00_0231F564
	arm_func_end MBi_CommParentRecvDataPerChild

	arm_func_start MBi_CommParentRecvData
MBi_CommParentRecvData: ; 0x022C3E94
	stmdb sp!, {r4, r5, r6, lr}
	mov ip, #0
	ldr r2, _022C3F30 ; =ov00_0232502C
	ldr r1, _022C3F34 ; =0x000005D4
	mov r4, r0
	mov r3, ip
_022C3EAC:
	ldr r0, [r2]
	mla r5, ip, r1, r0
	add r0, r5, #0x1000
	ldrb r0, [r0, #0xd52]
	cmp r0, #0
	addne r0, r5, #0x1d00
	strneh r3, [r0, #0x4a]
	add r0, ip, #1
	mov r0, r0, lsl #0x10
	mov ip, r0, lsr #0x10
	cmp ip, #0x10
	blo _022C3EAC
	ldr r0, _022C3F38 ; =ov00_0231F564
	mov r1, #0
	ldr r5, _022C3F3C ; =0x0000FFFF
	str r1, [r0]
	mov r6, #1
_022C3EF0:
	mov r0, r4
	mov r1, r6
	bl WM_ReadMPData
	cmp r0, #0
	ldrneh r1, [r0]
	cmpne r1, r5
	cmpne r1, #0
	beq _022C3F18
	mov r1, r6
	bl MBi_CommParentRecvDataPerChild
_022C3F18:
	add r0, r6, #1
	mov r0, r0, lsl #0x10
	mov r6, r0, lsr #0x10
	cmp r6, #0xf
	bls _022C3EF0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022C3F30: .word ov00_0232502C
_022C3F34: .word 0x000005D4
_022C3F38: .word ov00_0231F564
_022C3F3C: .word 0x0000FFFF
	arm_func_end MBi_CommParentRecvData

	arm_func_start MBi_CommParentSendMsg
MBi_CommParentSendMsg: ; 0x022C3F40
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	ldr r2, _022C3F7C ; =ov00_0232502C
	mov r4, r1
	ldr r1, [r2]
	strb r0, [sp]
	add r0, sp, #0
	bl MBi_MakeParentSendBuffer
	ldr r0, _022C3F7C ; =ov00_0232502C
	mov r1, r4
	ldr r2, [r0]
	mov r0, #6
	bl MBi_BlockHeaderEnd
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022C3F7C: .word ov00_0232502C
	arm_func_end MBi_CommParentSendMsg

	arm_func_start MBi_CommParentSendDLFileInfo
MBi_CommParentSendDLFileInfo: ; 0x022C3F80
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x18
	mov r5, #0
	add r0, sp, #6
	mov r1, r5
	mov r2, #0x10
	mvn r4, #0
	bl MI_CpuFill8
	ldr r1, _022C410C ; =ov00_0232502C
	mov r0, #1
	ldr r1, [r1]
	add ip, sp, #6
_022C3FB0:
	add r2, r1, r0, lsl #2
	add r2, r2, #0x1000
	ldr r2, [r2, #0x4e4]
	cmp r2, #5
	bne _022C3FDC
	add r2, r1, r0
	add r2, r2, #0x1500
	ldrsb r3, [r2, #0x25]
	ldrb r2, [ip, r3]
	add r2, r2, #1
	strb r2, [ip, r3]
_022C3FDC:
	add r0, r0, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #0xf
	bls _022C3FB0
	ldr r2, _022C4110 ; =ov00_02318814
	ldr ip, _022C4114 ; =0x000005D4
	ldrb r3, [r2]
	mov r0, #0
	add lr, sp, #6
_022C4004:
	add r2, r3, #1
	mov r3, r2, lsr #0x1f
	rsb r2, r3, r2, lsl #28
	add r2, r3, r2, ror #28
	and r3, r2, #0xff
	mla r2, r3, ip, r1
	add r2, r2, #0x1000
	ldrb r2, [r2, #0xd52]
	cmp r2, #0
	ldrneb r2, [lr, r3]
	cmpne r2, #0
	movne r0, r3, lsl #0x18
	movne r4, r0, asr #0x18
	bne _022C404C
	add r0, r0, #1
	and r0, r0, #0xff
	cmp r0, #0x10
	blo _022C4004
_022C404C:
	mvn r0, #0
	cmp r4, r0
	addeq sp, sp, #0x18
	moveq r0, #0x15
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r2, _022C4110 ; =ov00_02318814
	mov r0, #1
	strb r4, [r2]
	mov r3, r0
_022C4070:
	add r2, r1, r0, lsl #2
	add r2, r2, #0x1000
	ldr r2, [r2, #0x4e4]
	cmp r2, #5
	bne _022C40A0
	add r2, r1, r0
	add r2, r2, #0x1500
	ldrsb r2, [r2, #0x25]
	cmp r4, r2
	orreq r2, r5, r3, lsl r0
	moveq r2, r2, lsl #0x10
	moveq r5, r2, lsr #0x10
_022C40A0:
	add r0, r0, #1
	mov r0, r0, lsl #0x10
	mov r0, r0, lsr #0x10
	cmp r0, #0xf
	bls _022C4070
	mov r2, #3
	add r0, sp, #0
	strb r2, [sp]
	strh r4, [sp, #2]
	bl MBi_MakeParentSendBuffer
	movs r1, r0
	beq _022C40F0
	ldr r0, _022C410C ; =ov00_0232502C
	ldr r3, _022C4114 ; =0x000005D4
	ldr r0, [r0]
	mov r2, #0xe4
	add r0, r0, #0x388
	add r0, r0, #0x1400
	mla r0, r4, r3, r0
	bl MI_CpuCopy8
_022C40F0:
	ldr r0, _022C410C ; =ov00_0232502C
	mov r1, r5
	ldr r2, [r0]
	mov r0, #0xea
	bl MBi_BlockHeaderEnd
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022C410C: .word ov00_0232502C
_022C4110: .word ov00_02318814
_022C4114: .word 0x000005D4
	arm_func_end MBi_CommParentSendDLFileInfo

	arm_func_start MBi_ReloadCache
MBi_ReloadCache: ; 0x022C4118
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #0x4c
	ldr r5, [r0, #0x14]
	ldr r4, [r0, #0x10]
	ldr r1, [r5, #0x14]
	add r0, r5, #0x10
	bl FS_FindArchive
	movs r6, r0
	add r0, sp, #4
	ldreq r6, [r5, #0x18]
	bl FS_InitFile
	ldr r2, [r4]
	mvn r0, #0
	str r0, [sp]
	ldr r3, [r4, #4]
	add r0, sp, #4
	mov r1, r6
	add r3, r2, r3
	bl FS_OpenFileDirect
	cmp r0, #0
	beq _022C4194
	ldr r1, [r4, #8]
	ldr r2, [r4, #4]
	add r0, sp, #4
	bl FS_ReadFile
	ldr r1, [r4, #4]
	cmp r1, r0
	moveq r0, #2
	streq r0, [r4, #0xc]
	add r0, sp, #4
	bl FS_CloseFile
_022C4194:
	ldr r0, [r4, #0xc]
	cmp r0, #2
	addeq sp, sp, #0x4c
	ldmeqia sp!, {r3, r4, r5, r6, pc}
	mov r0, #0
	str r0, [r4]
	mov r0, #2
	str r0, [r4, #0xc]
	add sp, sp, #0x4c
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end MBi_ReloadCache

	arm_func_start MBi_CommParentSendBlock
MBi_CommParentSendBlock: ; 0x022C41BC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #0x18
	ldr r5, _022C444C ; =ov00_0232502C
	ldr r0, [r5]
	add r0, r0, #0x1000
	ldrb r0, [r0, #0x524]
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0x15
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r4, _022C4450 ; =0x000005D4
	mov r1, #0
_022C41EC:
	ldr r0, [r5]
	add r3, r0, #0x1000
	ldrb r0, [r3, #0x525]
	add r0, r0, #1
	mov r2, r0, lsr #0x1f
	rsb r0, r2, r0, lsl #28
	add r0, r2, r0, ror #28
	strb r0, [r3, #0x525]
	ldr r2, [r5]
	add r0, r2, #0x1000
	ldrb r0, [r0, #0x525]
	mla r3, r0, r4, r2
	add r2, r3, #0x1000
	ldrb r2, [r2, #0xd52]
	cmp r2, #0
	addne r2, r3, #0x1d00
	ldrneh r2, [r2, #0x4c]
	cmpne r2, #0
	bne _022C4248
	add r1, r1, #1
	and r1, r1, #0xff
	cmp r1, #0x10
	blo _022C41EC
_022C4248:
	cmp r1, #0x10
	addeq sp, sp, #0x18
	moveq r0, #0x15
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl MBi_calc_sendblock
	ldr r0, _022C444C ; =ov00_0232502C
	ldr r2, _022C4450 ; =0x000005D4
	ldr r6, [r0]
	add r0, sp, #8
	add r1, r6, #0x1000
	ldrb r4, [r1, #0x525]
	add r1, r6, #0x12c
	add r3, r6, #0x388
	mul r5, r4, r2
	add r2, r6, r5
	add r2, r2, #0x1d00
	add r1, r1, #0x1c00
	add r3, r3, #0x1400
	ldrh r2, [r2, #0x48]
	add r1, r1, r5
	add r3, r3, r5
	bl MBi_get_blockinfo
	cmp r0, #0
	addeq sp, sp, #0x18
	moveq r0, #0x15
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, _022C444C ; =ov00_0232502C
	mov r3, #4
	ldr r1, [r0]
	strb r3, [sp]
	add r2, r1, #0x1000
	ldrb r4, [r2, #0x525]
	add r3, r3, #0x5d0
	add r0, sp, #0
	strh r4, [sp, #2]
	ldrb r4, [r2, #0x525]
	mla r2, r4, r3, r1
	add r2, r2, #0x1d00
	ldrh r2, [r2, #0x48]
	strh r2, [sp, #4]
	bl MBi_MakeParentSendBuffer
	ldr r1, _022C444C ; =ov00_0232502C
	ldr r4, _022C4450 ; =0x000005D4
	ldr r5, [r1]
	ldrb r1, [sp, #0x14]
	add r2, r5, #0x1000
	ldrb r2, [r2, #0x525]
	ldr r6, [sp, #0x10]
	ldr r3, [sp, #0xc]
	mla r4, r2, r4, r5
	add r2, r4, r1, lsl #2
	add r5, r4, #0x1000
	ldr r4, [r5, #0xd58]
	add r2, r2, #0x1000
	ldr r2, [r2, #0xd2c]
	ldr r1, [r4, r1, lsl #2]
	sub r2, r6, r2
	add r4, r2, r1
	ldr r5, [r5, #0xd54]
	mov r2, r0
	mov r0, r5
	mov r1, r4
	bl MBi_ReadFromCache
	cmp r0, #0
	bne _022C4418
	ldr r0, _022C444C ; =ov00_0232502C
	ldr r0, [r0]
	add r0, r0, #0xce0
	add r6, r0, #0x7000
	mov r0, r6
	bl MBi_IsTaskBusy
	cmp r0, #0
	bne _022C440C
	ldr r0, [r5]
	cmp r0, #0
	subne r0, r0, #1
	strne r0, [r5]
	bne _022C440C
	add r2, r5, #0x30
	mov r7, #0
	mov r3, r7
	mov ip, r2
_022C4390:
	add r0, r2, r3, lsl #4
	ldr r0, [r0, #0xc]
	cmp r0, #2
	bne _022C43BC
	cmp r7, #0
	beq _022C43B8
	ldr r1, [r7]
	ldr r0, [r2, r3, lsl #4]
	cmp r1, r0
	bls _022C43BC
_022C43B8:
	mov r7, ip
_022C43BC:
	add r3, r3, #1
	cmp r3, #4
	add ip, ip, #0x10
	blt _022C4390
	cmp r7, #0
	bne _022C43D8
	bl OS_Terminate
_022C43D8:
	mov r0, #2
	str r0, [r5]
	mov r0, #1
	str r0, [r7, #0xc]
	bic r0, r4, #0x1f
	str r0, [r7]
	str r7, [r6, #0x10]
	ldr r1, _022C4454 ; =MBi_ReloadCache
	mov r0, r6
	mov r2, #0
	mov r3, #4
	str r5, [r6, #0x14]
	bl MBi_SetTask
_022C440C:
	add sp, sp, #0x18
	mov r0, #0x15
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022C4418:
	ldr r0, _022C444C ; =ov00_0232502C
	ldr r4, [sp, #0xc]
	ldr r2, [r0]
	ldr r1, _022C4450 ; =0x000005D4
	add r0, r2, #0x1000
	ldrb r3, [r0, #0x525]
	add r0, r4, #6
	mla r1, r3, r1, r2
	add r1, r1, #0x1d00
	ldrh r1, [r1, #0x4c]
	bl MBi_BlockHeaderEnd
	add sp, sp, #0x18
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022C444C: .word ov00_0232502C
_022C4450: .word 0x000005D4
_022C4454: .word MBi_ReloadCache
	arm_func_end MBi_CommParentSendBlock

	arm_func_start MBi_CommParentSendData
MBi_CommParentSendData: ; 0x022C4458
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0xc
	add r1, sp, #0
	mov r0, #0
	mov r2, #0xa
	bl MIi_CpuClear16
	mov r3, #1
	ldr r0, _022C45D0 ; =ov00_0232502C
	mov r4, r3
	ldr ip, [r0]
	mov r5, r3
	mov r0, r3
	mov r1, r3
	mov r2, r3
_022C4490:
	add lr, ip, r3, lsl #2
	add lr, lr, #0x1000
	ldr lr, [lr, #0x4e4]
	cmp lr, #0xb
	addls pc, pc, lr, lsl #2
	b _022C4524
_022C44A8: ; jump table
	b _022C4524 ; case 0
	b _022C4524 ; case 1
	b _022C44D8 ; case 2
	b _022C4524 ; case 3
	b _022C44F8 ; case 4
	b _022C44E8 ; case 5
	b _022C4524 ; case 6
	b _022C4524 ; case 7
	b _022C4508 ; case 8
	b _022C4524 ; case 9
	b _022C4524 ; case 10
	b _022C4518 ; case 11
_022C44D8:
	ldrh lr, [sp]
	orr lr, lr, r2, lsl r3
	strh lr, [sp]
	b _022C4524
_022C44E8:
	ldrh lr, [sp, #2]
	orr lr, lr, r1, lsl r3
	strh lr, [sp, #2]
	b _022C4524
_022C44F8:
	ldrh lr, [sp, #4]
	orr lr, lr, r0, lsl r3
	strh lr, [sp, #4]
	b _022C4524
_022C4508:
	ldrh lr, [sp, #6]
	orr lr, lr, r5, lsl r3
	strh lr, [sp, #6]
	b _022C4524
_022C4518:
	ldrh lr, [sp, #8]
	orr lr, lr, r4, lsl r3
	strh lr, [sp, #8]
_022C4524:
	add r3, r3, #1
	mov r3, r3, lsl #0x10
	mov r3, r3, lsr #0x10
	cmp r3, #0xf
	bls _022C4490
	ldrh r1, [sp, #6]
	cmp r1, #0
	beq _022C4550
	mov r0, #5
	bl MBi_CommParentSendMsg
	b _022C45B0
_022C4550:
	ldrh r1, [sp]
	cmp r1, #0
	beq _022C4568
	mov r0, #1
	bl MBi_CommParentSendMsg
	b _022C45B0
_022C4568:
	ldrh r1, [sp, #8]
	cmp r1, #0
	beq _022C4580
	mov r0, #6
	bl MBi_CommParentSendMsg
	b _022C45B0
_022C4580:
	ldrh r1, [sp, #4]
	cmp r1, #0
	beq _022C4598
	mov r0, #2
	bl MBi_CommParentSendMsg
	b _022C45B0
_022C4598:
	ldrh r0, [sp, #2]
	cmp r0, #0
	beq _022C45AC
	bl MBi_CommParentSendDLFileInfo
	b _022C45B0
_022C45AC:
	bl MBi_CommParentSendBlock
_022C45B0:
	cmp r0, #0x15
	addne sp, sp, #0xc
	ldmneia sp!, {r4, r5, pc}
	ldr r1, _022C45D4 ; =0x0000FFFF
	mov r0, #0
	bl MBi_CommParentSendMsg
	add sp, sp, #0xc
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_022C45D0: .word ov00_0232502C
_022C45D4: .word 0x0000FFFF
	arm_func_end MBi_CommParentSendData

	arm_func_start MBi_calc_sendblock
MBi_calc_sendblock: ; 0x022C45D8
	ldr r1, _022C4648 ; =ov00_0231F564
	mov r2, #1
	ldr r1, [r1]
	tst r1, r2, lsl r0
	bxeq lr
	ldr r2, _022C464C ; =ov00_0232502C
	ldr r1, _022C4650 ; =0x000005D4
	ldr r2, [r2]
	mla ip, r0, r1, r2
	add r0, ip, #0x1000
	ldrb r0, [r0, #0xd52]
	cmp r0, #0
	addne r0, ip, #0x1d00
	ldrneh r1, [r0, #0x4c]
	cmpne r1, #0
	bxeq lr
	ldrh r2, [r0, #0x48]
	ldrh r3, [r0, #0x4a]
	cmp r3, r2
	bhi _022C463C
	add r1, r3, #2
	cmp r2, r1
	addle r1, r2, #1
	strleh r1, [r0, #0x48]
	bxle lr
_022C463C:
	add r0, ip, #0x1d00
	strh r3, [r0, #0x48]
	bx lr
	.align 2, 0
_022C4648: .word ov00_0231F564
_022C464C: .word ov00_0232502C
_022C4650: .word 0x000005D4
	arm_func_end MBi_calc_sendblock

	arm_func_start MBi_calc_nextsendblock
MBi_calc_nextsendblock: ; 0x022C4654
	cmp r1, r0
	movls r1, r0
	mov r0, r1
	bx lr
	arm_func_end MBi_calc_nextsendblock

	arm_func_start IsChildAidValid
IsChildAidValid: ; 0x022C4664
	cmp r0, #1
	blo _022C4678
	cmp r0, #0xf
	movls r0, #1
	bxls lr
_022C4678:
	mov r0, #0
	bx lr
	arm_func_end IsChildAidValid

	arm_func_start MBi_CommCallParentError
MBi_CommCallParentError: ; 0x022C4680
	stmdb sp!, {r3, lr}
	strh r1, [sp]
	add r2, sp, #0
	mov r1, #0xd
	bl MBi_CommChangeParentStateCallbackOnly
	ldmia sp!, {r3, pc}
	arm_func_end MBi_CommCallParentError

