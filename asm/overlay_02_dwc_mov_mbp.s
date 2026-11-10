	.include "asm/macros.inc"
	.include "overlay_02_dwc_mov_mbp.inc"

	.text

	arm_func_start Dwci_Mov_Mbp_MemInit
Dwci_Mov_Mbp_MemInit: ; 0x02349EFC
	stmdb sp!, {r3, lr}
	ldr r2, _02349F38 ; =ov02_0235AB60
	add r1, r0, #0x160
	str r0, [r2]
	add r0, r1, #0x1b000
	bl Dwci_Mov_WH_MemInit
	ldr r1, _02349F38 ; =ov02_0235AB60
	mov r2, #0
	ldr r0, [r1]
	add r0, r0, #0x1b000
	str r2, [r0, #0x140]
	ldr r0, [r1]
	add r0, r0, #0x1b000
	str r2, [r0, #0x144]
	ldmia sp!, {r3, pc}
	.align 2, 0
_02349F38: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_MemInit

	arm_func_start Dwci_Mov_Mbp_Init
Dwci_Mov_Mbp_Init: ; 0x02349F3C
	stmdb sp!, {r4, r5, lr}
	sub sp, sp, #0x7c
	mov r5, r0
	add r0, sp, #0x28
	mov r4, r1
	bl OS_GetOwnerInfo
	ldrb r2, [sp, #0x12]
	ldrb r1, [sp, #0x29]
	ldrh r3, [sp, #0x42]
	bic r2, r2, #0xf
	and r1, r1, #0xf
	orr r2, r2, r1
	strb r2, [sp, #0x12]
	add r0, sp, #0x2c
	add r1, sp, #0x14
	mov r2, r3, lsl #1
	strb r3, [sp, #0x13]
	bl MI_CpuCopy8
	ldrb r2, [sp, #0x12]
	ldr r0, _0234A054 ; =ov02_0235AB60
	add lr, sp, #4
	mov r1, #0
	ldr r0, [r0]
	bic r2, r2, #0xf0
	mov ip, r0
	strb r2, [sp, #0x12]
	strh r1, [lr]
	strh r1, [lr, #2]
	strh r1, [lr, #4]
	strh r1, [lr, #6]
	strh r1, [lr, #8]
	strh r1, [lr, #0xa]
	strh r1, [lr, #0xc]
	mov r3, #3
_02349FC4:
	ldrh r2, [lr]
	ldrh r1, [lr, #2]
	add lr, lr, #4
	subs r3, r3, #1
	strh r2, [ip]
	strh r1, [ip, #2]
	add ip, ip, #4
	bne _02349FC4
	ldrh r2, [lr]
	add r1, r0, #0x40
	add r1, r1, #0x10000
	strh r2, [ip]
	add r0, r0, #0x1b000
	str r1, [r0, #0x140]
	mov r1, #2
	str r1, [sp]
	ldr r0, _0234A054 ; =ov02_0235AB60
	add r1, sp, #0x12
	ldr r0, [r0]
	mov r2, r5
	add r0, r0, #0x1b000
	ldr r0, [r0, #0x140]
	mov r3, r4
	bl MB_Init
	cmp r0, #0
	beq _0234A030
	bl OS_Terminate
_0234A030:
	mov r0, #0x100
	mov r1, #1
	bl MB_SetParentCommParam
	ldr r0, _0234A058 ; =ParentStateCallback
	bl MB_CommSetParentStateCallback
	mov r0, #1
	bl Dwci_Mov_Mbp_ChangeState
	add sp, sp, #0x7c
	ldmia sp!, {r4, r5, pc}
	.align 2, 0
_0234A054: .word ov02_0235AB60
_0234A058: .word ParentStateCallback
	arm_func_end Dwci_Mov_Mbp_Init

	arm_func_start Dwci_Mov_Mbp_Start
Dwci_Mov_Mbp_Start: ; 0x0234A05C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	mov r0, #2
	bl Dwci_Mov_Mbp_ChangeState
	mov r0, r4
	bl MB_StartParentFromIdle
	cmp r0, #0
	beq _0234A08C
	mov r0, #7
	bl Dwci_Mov_Mbp_ChangeState
	ldmia sp!, {r3, r4, r5, pc}
_0234A08C:
	mov r0, r5
	bl Dwci_Mov_Mbp_RegistFile
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	bl OS_Terminate
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Dwci_Mov_Mbp_Start

	arm_func_start Dwci_Mov_Mbp_RegistFile
Dwci_Mov_Mbp_RegistFile: ; 0x0234A0A4
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x48
	mov r6, r0
	ldr r0, [r6]
	mov r5, #0
	cmp r0, #0
	moveq r4, r5
	beq _0234A0EC
	add r0, sp, #0
	bl FS_InitFile
	ldr r1, [r6]
	add r0, sp, #0
	bl FS_OpenFile
	cmp r0, #0
	addeq sp, sp, #0x48
	moveq r0, r5
	ldmeqia sp!, {r4, r5, r6, pc}
	add r4, sp, #0
_0234A0EC:
	mov r0, r4
	bl MB_GetSegmentLength
	cmp r0, #0
	beq _0234A158
	ldr r1, _0234A174 ; =ov02_0235AB60
	ldr r0, [r1]
	add r2, r0, #0x2c
	add r0, r0, #0x1b000
	str r2, [r0, #0x144]
	ldr r0, [r1]
	add r0, r0, #0x1b000
	ldr r1, [r0, #0x144]
	cmp r1, #0
	beq _0234A158
	mov r0, r4
	mov r2, #0x10000
	bl MB_ReadSegment
	cmp r0, #0
	beq _0234A158
	ldr r1, _0234A174 ; =ov02_0235AB60
	mov r0, r6
	ldr r1, [r1]
	add r1, r1, #0x1b000
	ldr r1, [r1, #0x144]
	bl MB_RegisterFile
	cmp r0, #0
	movne r5, #1
_0234A158:
	add r0, sp, #0
	cmp r4, r0
	bne _0234A168
	bl FS_CloseFile
_0234A168:
	mov r0, r5
	add sp, sp, #0x48
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234A174: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_RegistFile

	arm_func_start Dwci_Mov_Mbp_AcceptChild
Dwci_Mov_Mbp_AcceptChild: ; 0x0234A178
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, #1
	mov r4, r0
	bl MB_CommResponseRequest
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, #1
	mvn r0, r0, lsl r4
	mov r5, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r1, _0234A214 ; =ov02_0235AB60
	ldr r3, [r1]
	ldrh r2, [r3, #2]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #2]
	ldr r3, [r1]
	ldrh r2, [r3, #4]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #4]
	ldr r3, [r1]
	ldrh r2, [r3, #6]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #6]
	ldr r3, [r1]
	ldrh r2, [r3, #8]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #8]
	ldr r3, [r1]
	ldrh r2, [r3, #0xa]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #0xa]
	ldr r2, [r1]
	ldrh r1, [r2, #0xc]
	and r1, r1, r5, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r4
	bl MB_DisconnectChild
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234A214: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_AcceptChild

	arm_func_start Dwci_Mov_Mbp_KickChild
Dwci_Mov_Mbp_KickChild: ; 0x0234A218
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, #0
	mov r4, r0
	bl MB_CommResponseRequest
	cmp r0, #0
	bne _0234A2B4
	mov r0, #1
	mvn r0, r0, lsl r4
	mov r5, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r1, _0234A2EC ; =ov02_0235AB60
	ldr r3, [r1]
	ldrh r2, [r3, #2]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #2]
	ldr r3, [r1]
	ldrh r2, [r3, #4]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #4]
	ldr r3, [r1]
	ldrh r2, [r3, #6]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #6]
	ldr r3, [r1]
	ldrh r2, [r3, #8]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #8]
	ldr r3, [r1]
	ldrh r2, [r3, #0xa]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #0xa]
	ldr r2, [r1]
	ldrh r1, [r2, #0xc]
	and r1, r1, r5, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r4
	bl MB_DisconnectChild
	ldmia sp!, {r3, r4, r5, pc}
_0234A2B4:
	bl OS_DisableInterrupts
	ldr r1, _0234A2EC ; =ov02_0235AB60
	mov r2, #1
	ldr r3, [r1]
	mvn r4, r2, lsl r4
	ldrh r2, [r3, #4]
	and r2, r2, r4
	strh r2, [r3, #4]
	ldr r2, [r1]
	ldrh r1, [r2, #2]
	and r1, r1, r4
	strh r1, [r2, #2]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234A2EC: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_KickChild

	arm_func_start Dwci_Mov_Mbp_StartDownload
Dwci_Mov_Mbp_StartDownload: ; 0x0234A2F0
	stmdb sp!, {r3, r4, r5, lr}
	mov r1, #2
	mov r4, r0
	bl MB_CommResponseRequest
	cmp r0, #0
	bne _0234A38C
	mov r0, #1
	mvn r0, r0, lsl r4
	mov r5, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r1, _0234A3C4 ; =ov02_0235AB60
	ldr r3, [r1]
	ldrh r2, [r3, #2]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #2]
	ldr r3, [r1]
	ldrh r2, [r3, #4]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #4]
	ldr r3, [r1]
	ldrh r2, [r3, #6]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #6]
	ldr r3, [r1]
	ldrh r2, [r3, #8]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #8]
	ldr r3, [r1]
	ldrh r2, [r3, #0xa]
	and r2, r2, r5, lsr #16
	strh r2, [r3, #0xa]
	ldr r2, [r1]
	ldrh r1, [r2, #0xc]
	and r1, r1, r5, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r4
	bl MB_DisconnectChild
	ldmia sp!, {r3, r4, r5, pc}
_0234A38C:
	bl OS_DisableInterrupts
	ldr r1, _0234A3C4 ; =ov02_0235AB60
	mov ip, #1
	ldr r5, [r1]
	mvn r2, ip, lsl r4
	ldrh r3, [r5, #6]
	and r2, r3, r2
	strh r2, [r5, #6]
	ldr r2, [r1]
	ldrh r1, [r2, #8]
	orr r1, r1, ip, lsl r4
	strh r1, [r2, #8]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234A3C4: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_StartDownload

	arm_func_start Dwci_Mov_Mbp_StartDownloadAll
Dwci_Mov_Mbp_StartDownloadAll: ; 0x0234A3C8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r0, #3
	bl Dwci_Mov_Mbp_ChangeState
	mov r5, #1
	ldr r7, _0234A4A4 ; =ov02_0235AB60
	mov r4, r5
_0234A3E0:
	ldr r1, [r7]
	ldrh r0, [r1, #2]
	tst r0, r4, lsl r5
	beq _0234A48C
	ldrh r0, [r1, #4]
	tst r0, r4, lsl r5
	bne _0234A48C
	ldrh r0, [r1, #6]
	tst r0, r4, lsl r5
	bne _0234A484
	mvn r0, r4, lsl r5
	mov r6, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r2, [r7]
	ldrh r1, [r2, #2]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #2]
	ldr r2, [r7]
	ldrh r1, [r2, #4]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #4]
	ldr r2, [r7]
	ldrh r1, [r2, #6]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #6]
	ldr r2, [r7]
	ldrh r1, [r2, #8]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #8]
	ldr r2, [r7]
	ldrh r1, [r2, #0xa]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #0xa]
	ldr r2, [r7]
	ldrh r1, [r2, #0xc]
	and r1, r1, r6, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r5
	bl MB_DisconnectChild
	b _0234A48C
_0234A484:
	mov r0, r5
	bl Dwci_Mov_Mbp_StartDownload
_0234A48C:
	add r0, r5, #1
	mov r0, r0, lsl #0x10
	mov r5, r0, lsr #0x10
	cmp r5, #0x10
	blo _0234A3E0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0234A4A4: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_StartDownloadAll

	arm_func_start Dwci_Mov_Mbp_IsBootableAll
Dwci_Mov_Mbp_IsBootableAll: ; 0x0234A4A8
	stmdb sp!, {r4, r5, r6, lr}
	ldr r4, _0234A50C ; =ov02_0235AB60
	ldr r0, [r4]
	ldrh r0, [r0, #2]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r6, #1
	mov r5, r6
_0234A4CC:
	ldr r0, [r4]
	ldrh r0, [r0, #2]
	tst r0, r5, lsl r6
	beq _0234A4F0
	mov r0, r6
	bl MB_CommIsBootable
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
_0234A4F0:
	add r0, r6, #1
	mov r0, r0, lsl #0x10
	mov r6, r0, lsr #0x10
	cmp r6, #0x10
	blo _0234A4CC
	mov r0, #1
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234A50C: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_IsBootableAll

	arm_func_start Dwci_Mov_Mbp_StartRebootAll
Dwci_Mov_Mbp_StartRebootAll: ; 0x0234A510
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r7, #1
	ldr r4, _0234A604 ; =ov02_0235AB60
	mov r8, #0
	mov r5, #3
	mov r6, r7
_0234A528:
	ldr r0, [r4]
	ldrh r0, [r0, #0xa]
	tst r0, r6, lsl r7
	beq _0234A5D0
	mov r0, r7
	mov r1, r5
	bl MB_CommResponseRequest
	cmp r0, #0
	orrne r0, r8, r6, lsl r7
	movne r0, r0, lsl #0x10
	movne r8, r0, lsr #0x10
	bne _0234A5D0
	mvn r0, r6, lsl r7
	mov sb, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r2, [r4]
	ldrh r1, [r2, #2]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #2]
	ldr r2, [r4]
	ldrh r1, [r2, #4]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #4]
	ldr r2, [r4]
	ldrh r1, [r2, #6]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #6]
	ldr r2, [r4]
	ldrh r1, [r2, #8]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #8]
	ldr r2, [r4]
	ldrh r1, [r2, #0xa]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #0xa]
	ldr r2, [r4]
	ldrh r1, [r2, #0xc]
	and r1, r1, sb, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r7
	bl MB_DisconnectChild
_0234A5D0:
	add r0, r7, #1
	mov r0, r0, lsl #0x10
	mov r7, r0, lsr #0x10
	cmp r7, #0x10
	blo _0234A528
	cmp r8, #0
	bne _0234A5F8
	mov r0, #7
	bl Dwci_Mov_Mbp_ChangeState
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0234A5F8:
	mov r0, #4
	bl Dwci_Mov_Mbp_ChangeState
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0234A604: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_StartRebootAll

	arm_func_start Dwci_Mov_Mbp_Cancel
Dwci_Mov_Mbp_Cancel: ; 0x0234A608
	stmdb sp!, {r3, lr}
	mov r0, #6
	bl Dwci_Mov_Mbp_ChangeState
	bl MB_EndToIdle
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_Mov_Mbp_Cancel

	arm_func_start ParentStateCallback_Helper
ParentStateCallback_Helper: ; 0x0234A61C
	stmdb sp!, {r3, lr}
	ldr r0, _0234A648 ; =ov02_0235AB60
	ldr r2, [r0]
	ldrh r0, [r2]
	cmp r0, #4
	ldreqh r1, [r2, #2]
	ldreqh r0, [r2, #0xc]
	cmpeq r1, r0
	ldmneia sp!, {r3, pc}
	bl MB_EndToIdle
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234A648: .word ov02_0235AB60
	arm_func_end ParentStateCallback_Helper

	arm_func_start ParentStateCallback
ParentStateCallback: ; 0x0234A64C
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r4, r2
	cmp r1, #0xe
	addls pc, pc, r1, lsl #2
	b _0234A964
_0234A664: ; jump table
	b _0234A964 ; case 0
	ldmia sp!, {r4, r5, r6, pc} ; case 1
	b _0234A6A0 ; case 2
	b _0234A728 ; case 3
	ldmia sp!, {r4, r5, r6, pc} ; case 4
	ldmia sp!, {r4, r5, r6, pc} ; case 5
	ldmia sp!, {r4, r5, r6, pc} ; case 6
	b _0234A864 ; case 7
	ldmia sp!, {r4, r5, r6, pc} ; case 8
	b _0234A894 ; case 9
	b _0234A7B4 ; case 10
	ldmia sp!, {r4, r5, r6, pc} ; case 11
	b _0234A8C8 ; case 12
	b _0234A924 ; case 13
	b _0234A820 ; case 14
_0234A6A0:
	bl Dwci_Mov_Mbp_GetState
	cmp r0, #2
	ldmneia sp!, {r4, r5, r6, pc}
	ldr r0, _0234A96C ; =ov02_0235AB60
	ldr r6, [r0]
	bl OS_DisableInterrupts
	ldrh r2, [r6, #2]
	mov r1, #1
	orr r1, r2, r1, lsl r5
	strh r1, [r6, #2]
	bl OS_RestoreInterrupts
	ldr r1, _0234A96C ; =ov02_0235AB60
	sub r3, r5, #1
	mov r0, #0x1e
	mul r0, r3, r0
	ldr r2, [r1]
	add r3, r2, #0x24
	ldrb r2, [r4, #0xa]
	add ip, r3, r0
	strb r2, [r3, r0]
	ldrb r2, [r4, #0xb]
	strb r2, [ip, #1]
	ldrb r2, [r4, #0xc]
	strb r2, [ip, #2]
	ldrb r2, [r4, #0xd]
	strb r2, [ip, #3]
	ldrb r2, [r4, #0xe]
	strb r2, [ip, #4]
	ldrb r2, [r4, #0xf]
	strb r2, [ip, #5]
	ldr r1, [r1]
	add r0, r1, r0
	strh r5, [r0, #0x2a]
	ldmia sp!, {r4, r5, r6, pc}
_0234A728:
	bl Dwci_Mov_Mbp_GetChildState
	cmp r0, #6
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, #1
	mvn r0, r0, lsl r5
	mov r4, r0, lsl #0x10
	bl OS_DisableInterrupts
	ldr r1, _0234A96C ; =ov02_0235AB60
	ldr r3, [r1]
	ldrh r2, [r3, #2]
	and r2, r2, r4, lsr #16
	strh r2, [r3, #2]
	ldr r3, [r1]
	ldrh r2, [r3, #4]
	and r2, r2, r4, lsr #16
	strh r2, [r3, #4]
	ldr r3, [r1]
	ldrh r2, [r3, #6]
	and r2, r2, r4, lsr #16
	strh r2, [r3, #6]
	ldr r3, [r1]
	ldrh r2, [r3, #8]
	and r2, r2, r4, lsr #16
	strh r2, [r3, #8]
	ldr r3, [r1]
	ldrh r2, [r3, #0xa]
	and r2, r2, r4, lsr #16
	strh r2, [r3, #0xa]
	ldr r2, [r1]
	ldrh r1, [r2, #0xc]
	and r1, r1, r4, lsr #16
	strh r1, [r2, #0xc]
	bl OS_RestoreInterrupts
	bl ParentStateCallback_Helper
	ldmia sp!, {r4, r5, r6, pc}
_0234A7B4:
	bl Dwci_Mov_Mbp_GetState
	cmp r0, #2
	beq _0234A7CC
	mov r0, r5
	bl Dwci_Mov_Mbp_KickChild
	ldmia sp!, {r4, r5, r6, pc}
_0234A7CC:
	ldr r0, _0234A96C ; =ov02_0235AB60
	mov r1, #1
	ldr r3, [r0]
	mov r0, r5
	ldrh r2, [r3, #4]
	orr r1, r2, r1, lsl r5
	strh r1, [r3, #4]
	bl Dwci_Mov_Mbp_AcceptChild
	mov r0, r5
	bl MB_CommGetChildUser
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, _0234A96C ; =ov02_0235AB60
	sub r2, r5, #1
	ldr r3, [r1]
	mov r1, #0x1e
	add r3, r3, #0xe
	mla r1, r2, r1, r3
	mov r2, #0x16
	bl MI_CpuCopy8
	ldmia sp!, {r4, r5, r6, pc}
_0234A820:
	ldr r0, _0234A96C ; =ov02_0235AB60
	mov r4, #1
	ldr r3, [r0]
	mvn r1, r4, lsl r5
	ldrh r2, [r3, #4]
	and r1, r2, r1
	strh r1, [r3, #4]
	ldr r1, [r0]
	ldrh r0, [r1, #6]
	orr r0, r0, r4, lsl r5
	strh r0, [r1, #6]
	bl Dwci_Mov_Mbp_GetState
	cmp r0, #3
	ldmneia sp!, {r4, r5, r6, pc}
	mov r0, r5
	bl Dwci_Mov_Mbp_StartDownload
	ldmia sp!, {r4, r5, r6, pc}
_0234A864:
	ldr r0, _0234A96C ; =ov02_0235AB60
	mov r4, #1
	ldr r3, [r0]
	mvn r1, r4, lsl r5
	ldrh r2, [r3, #8]
	and r1, r2, r1
	strh r1, [r3, #8]
	ldr r1, [r0]
	ldrh r0, [r1, #0xa]
	orr r0, r0, r4, lsl r5
	strh r0, [r1, #0xa]
	ldmia sp!, {r4, r5, r6, pc}
_0234A894:
	ldr r0, _0234A96C ; =ov02_0235AB60
	mov r4, #1
	ldr r3, [r0]
	mvn r1, r4, lsl r5
	ldrh r2, [r3, #0xa]
	and r1, r2, r1
	strh r1, [r3, #0xa]
	ldr r1, [r0]
	ldrh r0, [r1, #0xc]
	orr r0, r0, r4, lsl r5
	strh r0, [r1, #0xc]
	bl ParentStateCallback_Helper
	ldmia sp!, {r4, r5, r6, pc}
_0234A8C8:
	bl Dwci_Mov_Mbp_GetState
	cmp r0, #4
	bne _0234A8E0
	mov r0, #5
	bl Dwci_Mov_Mbp_ChangeState
	b _0234A8E8
_0234A8E0:
	mov r0, #0
	bl Dwci_Mov_Mbp_ChangeState
_0234A8E8:
	ldr r0, _0234A96C ; =ov02_0235AB60
	ldr r0, [r0]
	add r0, r0, #0x1b000
	ldr r1, [r0, #0x144]
	cmp r1, #0
	movne r1, #0
	strne r1, [r0, #0x144]
	ldr r0, _0234A96C ; =ov02_0235AB60
	ldr r0, [r0]
	add r0, r0, #0x1b000
	ldr r1, [r0, #0x140]
	cmp r1, #0
	movne r1, #0
	strne r1, [r0, #0x140]
	ldmia sp!, {r4, r5, r6, pc}
_0234A924:
	ldrh r0, [r4]
	cmp r0, #8
	bgt _0234A950
	ldmgeia sp!, {r4, r5, r6, pc}
	cmp r0, #2
	ldmgtia sp!, {r4, r5, r6, pc}
	cmp r0, #1
	ldmltia sp!, {r4, r5, r6, pc}
	cmpne r0, #2
	beq _0234A958
	ldmia sp!, {r4, r5, r6, pc}
_0234A950:
	cmp r0, #9
	ldmneia sp!, {r4, r5, r6, pc}
_0234A958:
	mov r0, #7
	bl Dwci_Mov_Mbp_ChangeState
	ldmia sp!, {r4, r5, r6, pc}
_0234A964:
	bl OS_Terminate
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_0234A96C: .word ov02_0235AB60
	arm_func_end ParentStateCallback

	arm_func_start Dwci_Mov_Mbp_ChangeState
Dwci_Mov_Mbp_ChangeState: ; 0x0234A970
	ldr r1, _0234A980 ; =ov02_0235AB60
	ldr r1, [r1]
	strh r0, [r1]
	bx lr
	.align 2, 0
_0234A980: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_ChangeState

	arm_func_start Dwci_Mov_Mbp_GetState
Dwci_Mov_Mbp_GetState: ; 0x0234A984
	ldr r0, _0234A994 ; =ov02_0235AB60
	ldr r0, [r0]
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_0234A994: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_GetState

	arm_func_start Dwci_Mov_Mbp_GetChildBmp
Dwci_Mov_Mbp_GetChildBmp: ; 0x0234A998
	ldr r2, _0234A9E4 ; =ov02_0235AB60
	ldr r1, _0234A9E8 ; =ov02_02353E54
	ldr ip, [r2]
	ldr r2, _0234A9EC ; =ov02_02353E54
	add r3, ip, #2
	str r3, [r1]
	add r3, ip, #4
	str r3, [r1, #4]
	add r3, ip, #6
	str r3, [r1, #8]
	add r3, ip, #8
	str r3, [r1, #0xc]
	add r3, ip, #0xa
	str r3, [r1, #0x10]
	add r3, ip, #0xc
	str r3, [r1, #0x14]
	ldr r0, [r2, r0, lsl #2]
	ldrh r0, [r0]
	bx lr
	.align 2, 0
_0234A9E4: .word ov02_0235AB60
_0234A9E8: .word ov02_02353E54
_0234A9EC: .word ov02_02353E54
	arm_func_end Dwci_Mov_Mbp_GetChildBmp

	arm_func_start Dwci_Mov_Mbp_GetChildState
Dwci_Mov_Mbp_GetChildState: ; 0x0234A9F0
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x10
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _0234AAB4 ; =ov02_0235AB60
	mov r3, #1
	ldr r2, [r1]
	mov r3, r3, lsl r4
	ldrh r1, [r2, #2]
	mov r4, r3, lsl #0x10
	mov r5, r0
	tst r1, r4, lsr #16
	bne _0234AA34
	bl OS_RestoreInterrupts
	add sp, sp, #0x10
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_0234AA34:
	mov r0, r2
	add r1, sp, #0
	mov r2, #0xe
	bl MI_CpuCopy8
	mov r0, r5
	bl OS_RestoreInterrupts
	ldrh r0, [sp, #4]
	tst r0, r4, lsr #16
	addne sp, sp, #0x10
	movne r0, #2
	ldmneia sp!, {r3, r4, r5, pc}
	ldrh r0, [sp, #6]
	tst r0, r4, lsr #16
	addne sp, sp, #0x10
	movne r0, #3
	ldmneia sp!, {r3, r4, r5, pc}
	ldrh r0, [sp, #8]
	tst r0, r4, lsr #16
	addne sp, sp, #0x10
	movne r0, #4
	ldmneia sp!, {r3, r4, r5, pc}
	ldrh r0, [sp, #0xa]
	tst r0, r4, lsr #16
	addne sp, sp, #0x10
	movne r0, #5
	ldmneia sp!, {r3, r4, r5, pc}
	ldrh r0, [sp, #0xc]
	tst r0, r4, lsr #16
	movne r0, #6
	moveq r0, #1
	add sp, sp, #0x10
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234AAB4: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_GetChildState

	arm_func_start Dwci_Mov_Mbp_GetChildInfo
Dwci_Mov_Mbp_GetChildInfo: ; 0x0234AAB8
	ldr r1, _0234AAE8 ; =ov02_0235AB60
	mov r2, #1
	ldr r3, [r1]
	ldrh r1, [r3, #2]
	tst r1, r2, lsl r0
	moveq r0, #0
	bxeq lr
	sub r1, r0, #1
	add r2, r3, #0xe
	mov r0, #0x1e
	mla r0, r1, r0, r2
	bx lr
	.align 2, 0
_0234AAE8: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_GetChildInfo

	arm_func_start Dwci_Mov_Mbp_GetPlayerNo
Dwci_Mov_Mbp_GetPlayerNo: ; 0x0234AAEC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r1, _0234AB90 ; =ov02_0235AB60
	mov lr, #1
	ldr r5, [r1]
	mov ip, lr
	ldrh r4, [r5, #2]
	add r1, r5, #0x24
	mov r6, #0x1e
_0234AB0C:
	tst r4, ip, lsl lr
	beq _0234AB74
	sub r2, lr, #1
	mul r3, r2, r6
	ldrb r8, [r0]
	ldrb r7, [r1, r3]
	add r2, r1, r3
	cmp r8, r7
	ldreqb r8, [r0, #1]
	ldreqb r7, [r2, #1]
	cmpeq r8, r7
	ldreqb r8, [r0, #2]
	ldreqb r7, [r2, #2]
	cmpeq r8, r7
	ldreqb r8, [r0, #3]
	ldreqb r7, [r2, #3]
	cmpeq r8, r7
	ldreqb r8, [r0, #4]
	ldreqb r7, [r2, #4]
	cmpeq r8, r7
	ldreqb r7, [r0, #5]
	ldreqb r2, [r2, #5]
	cmpeq r7, r2
	addeq r0, r5, r3
	ldreqh r0, [r0, #0x2a]
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
_0234AB74:
	add r2, lr, #1
	mov r2, r2, lsl #0x10
	mov lr, r2, lsr #0x10
	cmp lr, #2
	blo _0234AB0C
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234AB90: .word ov02_0235AB60
	arm_func_end Dwci_Mov_Mbp_GetPlayerNo
