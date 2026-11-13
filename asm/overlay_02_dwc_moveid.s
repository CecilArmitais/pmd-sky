	.include "asm/macros.inc"
	.include "overlay_02_dwc_moveid.inc"

	.text

	arm_func_start DWCi_MOVInit
DWCi_MOVInit: ; 0x0234BD34
	stmdb sp!, {r4, lr}
	ldr r2, _0234BE20 ; =ov02_0235AB6C
	mov r4, r1
	str r0, [r2]
	add r0, r0, #0xb00
	bl DWCi_MOV_MBP_MemInit
	ldr r1, _0234BE20 ; =ov02_0235AB6C
	mov r3, #0
	ldr r0, [r1]
	mov r2, #1
	add r0, r0, #0x600
	strh r3, [r0, #0x48]
	ldr r0, [r1]
	add r0, r0, #0x600
	strh r3, [r0, #0x4a]
	ldr r0, [r1]
	strb r2, [r0, #0xa90]
	ldr r0, [r1]
	strb r2, [r0, #0xa91]
	ldr r0, [r1]
	str r3, [r0, #0xa9c]
	bl Parent_InitDataShare
	ldr r0, _0234BE20 ; =ov02_0235AB6C
	ldr r3, [r4]
	ldr r2, [r0]
	mov r1, #2
	str r3, [r2, #0xab4]
	ldr r3, [r4, #4]
	ldr r2, [r0]
	str r3, [r2, #0xab8]
	ldr r3, [r4, #8]
	ldr r2, [r0]
	str r3, [r2, #0xabc]
	ldr r3, [r4, #0xc]
	ldr r2, [r0]
	str r3, [r2, #0xac0]
	ldr r3, [r4, #0x10]
	ldr r2, [r0]
	str r3, [r2, #0xac4]
	ldr r3, [r4, #0x14]
	ldr r2, [r0]
	str r3, [r2, #0xac8]
	ldrb r3, [r4, #0x18]
	ldr r2, [r0]
	strb r3, [r2, #0xa92]
	ldr r0, [r0]
	strb r1, [r0, #0xacc]
	bl OS_GetTick
	ldr r0, _0234BE20 ; =ov02_0235AB6C
	ldr r0, [r0]
	add r0, r0, #0x24c
	add r0, r0, #0x400
	bl DWCi_BACKUPlRead
	bl OS_GetTick
	bl DWCi_SETTINGlGetMemMap
	ldr r1, _0234BE20 ; =ov02_0235AB6C
	ldr r1, [r1]
	str r0, [r1, #0xaa4]
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234BE20: .word ov02_0235AB6C
	arm_func_end DWCi_MOVInit

	arm_func_start DWCi_MOVFinalize
DWCi_MOVFinalize: ; 0x0234BE24
	stmdb sp!, {r3, lr}
	ldr r0, _0234BEFC ; =ov02_0235AB6C
	ldr r2, [r0]
	ldrb r1, [r2, #0xa90]
	cmp r1, #1
	cmpne r1, #0x14
	cmpne r1, #0x17
	cmpne r1, #0x1a
	cmpne r1, #0x1d
	bne _0234BE6C
	mov r1, #0x22
	strb r1, [r2, #0xa90]
	ldr r0, _0234BEFC ; =ov02_0235AB6C
	mov r1, #0
	ldr r0, [r0]
	strb r1, [r0, #0xaac]
	mov r0, #1
	ldmia sp!, {r3, pc}
_0234BE6C:
	cmp r1, #4
	cmpne r1, #5
	cmpne r1, #6
	cmpne r1, #0xd
	bne _0234BEC0
	cmp r1, #4
	bne _0234BE98
	ldr r0, [r2, #0xa98]
	cmp r0, #6
	movlo r0, #0
	ldmloia sp!, {r3, pc}
_0234BE98:
	bl MB_EndToIdle
	ldr r0, _0234BEFC ; =ov02_0235AB6C
	mov r3, #0x10
	ldr r1, [r0]
	mov r2, #2
	strb r3, [r1, #0xa90]
	ldr r1, [r0]
	mov r0, #1
	strb r2, [r1, #0xaac]
	ldmia sp!, {r3, pc}
_0234BEC0:
	add r0, r1, #0xf7
	and r0, r0, #0xff
	cmp r0, #1
	bhi _0234BEE0
	mov r0, #0x20
	strb r0, [r2, #0xa90]
	mov r0, #1
	ldmia sp!, {r3, pc}
_0234BEE0:
	cmp r1, #0xc
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #0x22
	strb r0, [r2, #0xa90]
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BEFC: .word ov02_0235AB6C
	arm_func_end DWCi_MOVFinalize

	arm_func_start _DWCi_MOVPrepare
_DWCi_MOVPrepare: ; 0x0234BF00
	stmdb sp!, {r3, lr}
	ldr r0, _0234BF7C ; =ov02_0235AB6C
	ldr r0, [r0]
	ldr r0, [r0, #0xac8]
	bl DWCi_MOV_WH_SetGgid
	ldr r0, _0234BF7C ; =ov02_0235AB6C
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	bl WM_GetNextTgid
	ldr r3, _0234BF7C ; =ov02_0235AB6C
	mov r2, #0x40
	ldr r1, [r3]
	add r1, r1, #0x600
	strh r0, [r1, #0x48]
	ldr r1, [r3]
	ldr r0, [r1, #0xaa4]
	add r1, r1, #0xa50
	bl MI_CpuCopy8
	ldr r0, _0234BF7C ; =ov02_0235AB6C
	mov r2, #0
	ldr r1, [r0]
	strb r2, [r1, #0xa93]
	ldr r1, [r0]
	str r2, [r1, #0x204]
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh r1, [r0, #0x48]
	add r1, r1, #1
	strh r1, [r0, #0x48]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BF7C: .word ov02_0235AB6C
	arm_func_end _DWCi_MOVPrepare

	arm_func_start DWCi_MOVStartAdmitChild
DWCi_MOVStartAdmitChild: ; 0x0234BF80
	stmdb sp!, {r3, lr}
	ldr r0, _0234BFC4 ; =ov02_0235AB6C
	ldr r0, [r0]
	ldrb r0, [r0, #0xa90]
	cmp r0, #1
	cmpne r0, #0x1a
	cmpne r0, #0x1d
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl _DWCi_MOVPrepare
	bl DWCi_MOV_WH_Initialize
	ldr r0, _0234BFC4 ; =ov02_0235AB6C
	mov r2, #2
	ldr r1, [r0]
	mov r0, #1
	strb r2, [r1, #0xa90]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BFC4: .word ov02_0235AB6C
	arm_func_end DWCi_MOVStartAdmitChild

	arm_func_start DWCi_MOVStartDownloadandBootChild
DWCi_MOVStartDownloadandBootChild: ; 0x0234BFC8
	stmdb sp!, {r3, lr}
	ldr r0, _0234BFF8 ; =ov02_0235AB6C
	ldr r1, [r0]
	ldrb r0, [r1, #0xa90]
	cmp r0, #5
	movne r0, #0
	ldmneia sp!, {r3, pc}
	mov r0, #6
	strb r0, [r1, #0xa90]
	bl DWCi_MOV_MBP_StartDownloadAll
	mov r0, #1
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234BFF8: .word ov02_0235AB6C
	arm_func_end DWCi_MOVStartDownloadandBootChild

	arm_func_start DWCi_MOVFramework
DWCi_MOVFramework: ; 0x0234BFFC
	stmdb sp!, {r3, lr}
	ldr r1, _0234C378 ; =ov02_0235AB6C
	ldr r0, [r1]
	ldrb r2, [r0, #0xa90]
	cmp r2, #0x22
	addls pc, pc, r2, lsl #2
	ldmia sp!, {r3, pc}
_0234C018: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _0234C0A4 ; case 1
	b _0234C0E0 ; case 2
	b _0234C0E8 ; case 3
	b _0234C100 ; case 4
	b _0234C114 ; case 5
	b _0234C114 ; case 6
	b _0234C11C ; case 7
	b _0234C124 ; case 8
	b _0234C124 ; case 9
	b _0234C124 ; case 10
	b _0234C12C ; case 11
	ldmia sp!, {r3, pc} ; case 12
	ldmia sp!, {r3, pc} ; case 13
	ldmia sp!, {r3, pc} ; case 14
	ldmia sp!, {r3, pc} ; case 15
	b _0234C134 ; case 16
	b _0234C14C ; case 17
	b _0234C168 ; case 18
	b _0234C18C ; case 19
	ldmia sp!, {r3, pc} ; case 20
	b _0234C1C4 ; case 21
	b _0234C1E8 ; case 22
	ldmia sp!, {r3, pc} ; case 23
	b _0234C220 ; case 24
	b _0234C244 ; case 25
	ldmia sp!, {r3, pc} ; case 26
	b _0234C27C ; case 27
	b _0234C2A0 ; case 28
	ldmia sp!, {r3, pc} ; case 29
	b _0234C370 ; case 30
	ldmia sp!, {r3, pc} ; case 31
	b _0234C314 ; case 32
	b _0234C338 ; case 33
	ldmia sp!, {r3, pc} ; case 34
_0234C0A4:
	ldrb r2, [r0, #0xaac]
	cmp r2, #1
	bne _0234C0C0
	mov r1, #0
	strb r1, [r0, #0xaac]
	bl DWCi_MOVStartAdmitChild
	ldmia sp!, {r3, pc}
_0234C0C0:
	cmp r2, #2
	ldmneia sp!, {r3, pc}
	mov r2, #0
	strb r2, [r0, #0xaac]
	ldr r0, [r1]
	mov r1, #0x22
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C0E0:
	bl _DWCi_MOVSearchChannel
	ldmia sp!, {r3, pc}
_0234C0E8:
	bl _DWCi_MOVStartWaitChild
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #4
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C100:
	ldr r1, [r0, #0xa98]
	add r1, r1, #1
	str r1, [r0, #0xa98]
	bl _DWCi_MOV_WaitandDownloadandBoot_Child
	ldmia sp!, {r3, pc}
_0234C114:
	bl _DWCi_MOV_WaitandDownloadandBoot_Child
	ldmia sp!, {r3, pc}
_0234C11C:
	bl _DWCi_MOV_ReadyMovUserID
	ldmia sp!, {r3, pc}
_0234C124:
	bl _DWCi_MOV_MovUserID
	ldmia sp!, {r3, pc}
_0234C12C:
	bl _DWCi_MOV_EraseFlashData
	ldmia sp!, {r3, pc}
_0234C134:
	mov r2, #0
	str r2, [r0, #0xa9c]
	ldr r0, [r1]
	mov r1, #0x11
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C14C:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl _DWCi_MOVEnd
	ldmia sp!, {r3, pc}
_0234C168:
	bl MB_EndToIdle
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #0x16
	str r3, [r2, #0xa9c]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C18C:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	bl DWCi_MOV_WH_End
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #0x14
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C1C4:
	bl DWCi_MOV_WH_Finalize
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #0x16
	str r3, [r2, #0xa9c]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C1E8:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	bl DWCi_MOV_WH_End
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #0x17
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C220:
	bl DWCi_MOV_WH_Finalize
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #0x19
	str r3, [r2, #0xa9c]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C244:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	bl DWCi_MOV_WH_End
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #0x1a
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C27C:
	bl DWCi_MOV_WH_Finalize
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #0x1c
	str r3, [r2, #0xa9c]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C2A0:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	bne _0234C2D8
	bl DWCi_MOV_WH_End
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #0x1d
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C2D8:
	ldr r1, _0234C378 ; =ov02_0235AB6C
	ldr r0, _0234C37C ; =0x88888889
	ldr r1, [r1]
	mov r2, #0x1e
	ldr r3, [r1, #0xa9c]
	umull r0, r1, r3, r0
	mov r1, r1, lsr #4
	umull r0, r1, r2, r1
	sub r1, r3, r0
	cmp r1, #1
	ldmneia sp!, {r3, pc}
	cmp r3, #0x37
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_Finalize
	ldmia sp!, {r3, pc}
_0234C314:
	bl DWCi_MOV_WH_Finalize
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #0x21
	str r3, [r2, #0xa9c]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C338:
	ldr r2, [r0, #0xa9c]
	add r1, r2, #1
	str r1, [r0, #0xa9c]
	cmp r2, #0x1e
	ldmlsia sp!, {r3, pc}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	ldmneia sp!, {r3, pc}
	bl DWCi_MOV_WH_End
	ldr r0, _0234C378 ; =ov02_0235AB6C
	mov r1, #0x22
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C370:
	bl DWCi_MOV_WH_Finalize
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C378: .word ov02_0235AB6C
_0234C37C: .word 0x88888889
	arm_func_end DWCi_MOVFramework

	arm_func_start DWCi_MOVGetStatus
DWCi_MOVGetStatus: ; 0x0234C380
	ldr r2, _0234C3C0 ; =ov02_0235AB6C
	ldr r3, [r2]
	ldrb r3, [r3, #0xa90]
	strb r3, [r0]
	ldr r0, [r2]
	ldrb r2, [r0, #0xa90]
	ldrb r0, [r0, #0xa91]
	cmp r2, r0
	movne r0, #1
	moveq r0, #0
	strb r0, [r1]
	ldr r0, _0234C3C0 ; =ov02_0235AB6C
	ldr r1, [r0]
	ldrb r0, [r1, #0xa90]
	strb r0, [r1, #0xa91]
	bx lr
	.align 2, 0
_0234C3C0: .word ov02_0235AB6C
	arm_func_end DWCi_MOVGetStatus

	arm_func_start DWCi_GetChildInfo
DWCi_GetChildInfo: ; 0x0234C3C4
	ldr ip, _0234C3D0 ; =MB_CommGetChildUser
	mov r0, #1
	bx ip
	.align 2, 0
_0234C3D0: .word MB_CommGetChildUser
	arm_func_end DWCi_GetChildInfo

	arm_func_start _DWCi_MOVSearchChannel
_DWCi_MOVSearchChannel: ; 0x0234C3D4
	stmdb sp!, {r3, lr}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #9
	addls pc, pc, r0, lsl #2
	b _0234C470
_0234C3E8: ; jump table
	b _0234C448 ; case 0
	b _0234C410 ; case 1
	b _0234C470 ; case 2
	ldmia sp!, {r3, pc} ; case 3
	b _0234C470 ; case 4
	b _0234C470 ; case 5
	b _0234C470 ; case 6
	b _0234C418 ; case 7
	b _0234C470 ; case 8
	b _0234C468 ; case 9
_0234C410:
	bl DWCi_MOV_WH_StartMeasureChannel
	ldmia sp!, {r3, pc}
_0234C418:
	bl DWCi_MOV_WH_GetMeasureChannel
	ldr r2, _0234C478 ; =ov02_0235AB6C
	mov ip, #0
	ldr r1, [r2]
	mov r3, #3
	add r1, r1, #0x600
	strh r0, [r1, #0x4a]
	ldr r0, [r2]
	str ip, [r0, #0xa98]
	ldr r0, [r2]
	strb r3, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C448:
	ldr r0, _0234C478 ; =ov02_0235AB6C
	mov r3, #0
	ldr r2, [r0]
	mov r1, #3
	str r3, [r2, #0xa98]
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C468:
	bl DWCi_MOV_WH_Reset
	ldmia sp!, {r3, pc}
_0234C470:
	bl OS_Terminate
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C478: .word ov02_0235AB6C
	arm_func_end _DWCi_MOVSearchChannel

	arm_func_start _DWCi_MOVStartWaitChild
_DWCi_MOVStartWaitChild: ; 0x0234C47C
	ldr r0, _0234C498 ; =ov02_0235AB6C
	ldr ip, _0234C49C ; =DWCi_MOV_MBP_Init
	ldr r2, [r0]
	add r0, r2, #0x600
	ldrh r1, [r0, #0x48]
	ldr r0, [r2, #0xac8]
	bx ip
	.align 2, 0
_0234C498: .word ov02_0235AB6C
_0234C49C: .word DWCi_MOV_MBP_Init
	arm_func_end _DWCi_MOVStartWaitChild

	arm_func_start _DWCi_MOV_WaitandDownloadandBoot_Child
_DWCi_MOV_WaitandDownloadandBoot_Child: ; 0x0234C4A0
	stmdb sp!, {r3, lr}
	bl DWCi_MOV_MBP_GetState
	cmp r0, #7
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_0234C4B4: ; jump table
	b _0234C604 ; case 0
	b _0234C4D4 ; case 1
	b _0234C4F4 ; case 2
	b _0234C584 ; case 3
	ldmia sp!, {r3, pc} ; case 4
	b _0234C5D8 ; case 5
	ldmia sp!, {r3, pc} ; case 6
	b _0234C5EC ; case 7
_0234C4D4:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	ldr r2, [r0]
	add r0, r2, #0x600
	ldrh r1, [r0, #0x4a]
	add r0, r2, #0x2b4
	add r0, r0, #0x800
	bl DWCi_MOV_MBP_Start
	ldmia sp!, {r3, pc}
_0234C4F4:
	mov r0, #2
	bl DWCi_MOV_MBP_GetChildBmp
	cmp r0, #0
	beq _0234C518
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #5
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C518:
	mov r0, #3
	bl DWCi_MOV_MBP_GetChildBmp
	cmp r0, #0
	bne _0234C538
	mov r0, #4
	bl DWCi_MOV_MBP_GetChildBmp
	cmp r0, #0
	beq _0234C54C
_0234C538:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #6
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C54C:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	ldr r0, [r0]
	ldrb r0, [r0, #0xa90]
	cmp r0, #5
	ldmneia sp!, {r3, pc}
	mov r0, #2
	bl DWCi_MOV_MBP_GetChildBmp
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #0xd
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C584:
	bl DWCi_MOV_MBP_IsBootableAll
	cmp r0, #0
	beq _0234C598
	bl DWCi_MOV_MBP_StartRebootAll
	ldmia sp!, {r3, pc}
_0234C598:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	ldr r0, [r0]
	ldrb r0, [r0, #0xa90]
	add r0, r0, #0xfa
	and r0, r0, #0xff
	cmp r0, #1
	ldmhiia sp!, {r3, pc}
	mov r0, #3
	bl DWCi_MOV_MBP_GetChildBmp
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #0x12
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C5D8:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #7
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C5EC:
	bl DWCi_MOV_MBP_Cancel
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #1
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C604:
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #0
	beq _0234C62C
	cmp r0, #1
	beq _0234C624
	cmp r0, #3
	ldmeqia sp!, {r3, pc}
	b _0234C640
_0234C624:
	bl DWCi_MOV_WH_End
	ldmia sp!, {r3, pc}
_0234C62C:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #0x1f
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C640:
	ldr r0, _0234C654 ; =ov02_0235AB6C
	mov r1, #0x1f
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C654: .word ov02_0235AB6C
	arm_func_end _DWCi_MOV_WaitandDownloadandBoot_Child

	arm_func_start _DWCi_MOV_ReadyMovUserID
_DWCi_MOV_ReadyMovUserID: ; 0x0234C658
	stmdb sp!, {r3, lr}
	bl Parent_InitDataShare
	ldr r0, _0234C67C ; =JudgeConnectableChild
	bl DWCi_MOV_WH_SetJudgeAcceptFunc
	ldr r0, _0234C680 ; =ov02_0235AB6C
	mov r1, #8
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C67C: .word JudgeConnectableChild
_0234C680: .word ov02_0235AB6C
	arm_func_end _DWCi_MOV_ReadyMovUserID

	arm_func_start _DWCi_MOV_MovUserID
_DWCi_MOV_MovUserID: ; 0x0234C684
	stmdb sp!, {r3, lr}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #6
	addls pc, pc, r0, lsl #2
	ldmia sp!, {r3, pc}
_0234C698: ; jump table
	ldmia sp!, {r3, pc} ; case 0
	b _0234C6B4 ; case 1
	ldmia sp!, {r3, pc} ; case 2
	ldmia sp!, {r3, pc} ; case 3
	b _0234C6E0 ; case 4
	b _0234C6E0 ; case 5
	b _0234C6E0 ; case 6
_0234C6B4:
	ldr r1, _0234C85C ; =ov02_0235AB6C
	mov r0, #4
	ldr r1, [r1]
	add r1, r1, #0x600
	ldrh r3, [r1, #0x48]
	ldrh r2, [r1, #0x4a]
	add r1, r3, #1
	mov r1, r1, lsl #0x10
	mov r1, r1, lsr #0x10
	bl DWCi_MOV_WH_ParentConnect
	ldmia sp!, {r3, pc}
_0234C6E0:
	ldr r1, _0234C85C ; =ov02_0235AB6C
	mov r0, #0
	ldr r2, [r1]
	add r1, r2, #0x200
	ldrh r1, [r1]
	ldr ip, [r2, #0xaa4]
	mov r3, r1, lsr #0x1f
	rsb r2, r3, r1, lsl #28
	add r2, r3, r2, ror #28
	add r2, ip, r2, lsl #6
	bl Parent_StepDataShare
	bl Parent_data_receive_progress
	ldr r0, _0234C85C ; =ov02_0235AB6C
	ldr r1, [r0]
	ldrb r0, [r1, #0xa90]
	cmp r0, #0x1b
	ldmeqia sp!, {r3, pc}
	ldr r0, [r1, #0x204]
	cmp r0, #0x1e0
	movhi r0, #0x1b
	strhib r0, [r1, #0xa90]
	ldmhiia sp!, {r3, pc}
	bl Parent_get_child_data_kind
	cmp r0, #0x10
	beq _0234C750
	bl Parent_get_child_data_kind
	cmp r0, #0x20
	bne _0234C768
_0234C750:
	bl Parent_get_child_data_kind
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0xa
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C768:
	bl Parent_get_child_data_kind
	cmp r0, #0x40
	bne _0234C788
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0xb
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C788:
	bl Parent_get_child_data_kind
	cmp r0, #0xff
	bne _0234C7A8
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0x1b
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C7A8:
	bl Parent_get_child_data_kind
	cmp r0, #0x50
	bne _0234C7C8
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0x15
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C7C8:
	bl Parent_get_child_data_kind
	cmp r0, #0x60
	bne _0234C7E8
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0x18
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C7E8:
	bl Parent_get_child_data_kind
	cmp r0, #0x70
	bne _0234C808
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0x1b
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C808:
	bl Parent_get_child_data_kind
	cmp r0, #0
	bne _0234C828
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #8
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C828:
	bl Parent_get_child_data_kind
	cmp r0, #0xbd
	bne _0234C848
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #9
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
_0234C848:
	ldr r0, _0234C85C ; =ov02_0235AB6C
	mov r1, #0x1f
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C85C: .word ov02_0235AB6C
	arm_func_end _DWCi_MOV_MovUserID

	arm_func_start _DWCi_MOV_EraseFlashData
_DWCi_MOV_EraseFlashData: ; 0x0234C860
	ldr r0, _0234C874 ; =ov02_0235AB6C
	mov r1, #0xc
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	bx lr
	.align 2, 0
_0234C874: .word ov02_0235AB6C
	arm_func_end _DWCi_MOV_EraseFlashData

	arm_func_start _DWCi_MOVEnd
_DWCi_MOVEnd: ; 0x0234C878
	stmdb sp!, {r3, lr}
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #1
	movne r0, #0
	ldmneia sp!, {r3, pc}
	bl DWCi_MOV_WH_End
	ldr r1, _0234C8A4 ; =ov02_0235AB6C
	mov r0, #1
	ldr r1, [r1]
	strb r0, [r1, #0xa90]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C8A4: .word ov02_0235AB6C
	arm_func_end _DWCi_MOVEnd

	arm_func_start JudgeConnectableChild
JudgeConnectableChild: ; 0x0234C8A8
	stmdb sp!, {r4, lr}
	add r0, r0, #0xa
	bl DWCi_MOV_MBP_GetPlayerNo
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	bl DWCi_MOV_MBP_GetChildInfo
	ldr r1, _0234C8E0 ; =ov02_0235AB6C
	sub r2, r4, #1
	ldr r1, [r1]
	add r1, r1, r2, lsl #2
	str r0, [r1, #0xaa0]
	mov r0, #1
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234C8E0: .word ov02_0235AB6C
	arm_func_end JudgeConnectableChild

	arm_func_start Parent_InitDataShare
Parent_InitDataShare: ; 0x0234C8E4
	stmdb sp!, {r3, lr}
	ldr r0, _0234C924 ; =ov02_0235AB6C
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x100
	add r0, r0, #0x100
	bl MI_CpuFill8
	ldr r0, _0234C924 ; =ov02_0235AB6C
	mov r1, #0
	ldr r0, [r0]
	mov r2, #0x100
	bl MI_CpuFill8
	ldr r0, _0234C924 ; =ov02_0235AB6C
	ldr r0, [r0]
	str r0, [r0, #0xab0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234C924: .word ov02_0235AB6C
	arm_func_end Parent_InitDataShare

	arm_func_start Parent_StepDataShare
Parent_StepDataShare: ; 0x0234C928
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r3, _0234CA8C ; =ov02_0235AB6C
	ldr r5, [r3]
	ldrb r4, [r5, #0xa93]
	cmp r4, #1
	bne _0234C970
	ldr r4, [r5, #0xab0]
	strh r0, [r4]
	ldr r4, [r3]
	mov r0, r2
	ldr r4, [r4, #0xab0]
	mov r2, #0x40
	strh r1, [r4, #2]
	ldr r1, [r3]
	ldr r1, [r1, #0xab0]
	add r1, r1, #4
	bl MI_CpuCopy8
	b _0234C99C
_0234C970:
	ldr r0, [r5, #0x204]
	mov r1, #0xbc
	add r0, r0, #1
	str r0, [r5, #0x204]
	ldr r0, [r3]
	ldr r0, [r0, #0xab0]
	strh r1, [r0]
	ldr r0, [r3]
	ldrb r1, [r0, #0xa92]
	ldr r0, [r0, #0xab0]
	strb r1, [r0, #4]
_0234C99C:
	bl DWCi_MOV_WH_GetSystemState
	cmp r0, #5
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	ldr r0, _0234CA8C ; =ov02_0235AB6C
	ldr r0, [r0]
	bl DWCi_MOV_WH_StepDS
	cmp r0, #0
	bne _0234C9D4
	ldr r0, _0234CA8C ; =ov02_0235AB6C
	ldr r1, [r0]
	ldr r0, [r1, #0x204]
	add r0, r0, #4
	str r0, [r1, #0x204]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0234C9D4:
	ldr r0, _0234CA8C ; =ov02_0235AB6C
	ldr r1, [r0]
	ldrb r0, [r1, #0xa93]
	cmp r0, #0
	bne _0234C9F8
	ldr r0, [r1, #0x204]
	add r0, r0, #1
	str r0, [r1, #0x204]
	b _0234CA20
_0234C9F8:
	mov r0, #0
	str r0, [r1, #0x204]
	bl DWCi_MOV_WH_GetBitmap
	cmp r0, #3
	beq _0234CA20
	ldr r0, _0234CA8C ; =ov02_0235AB6C
	mov r1, #0x1b
	ldr r0, [r0]
	strb r1, [r0, #0xa90]
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
_0234CA20:
	mov r7, #0
	mov r6, #0x44
	ldr sb, _0234CA8C ; =ov02_0235AB6C
	mov r4, r7
	mov r5, #1
	mov r8, r6
_0234CA38:
	mov r0, r7
	bl DWCi_MOV_WH_GetSharedDataAdr
	cmp r0, #0
	ldreq r0, [sb]
	addeq r0, r0, r7, lsl #2
	streq r4, [r0, #0x208]
	beq _0234CA74
	ldr r1, [sb]
	mov r2, r6
	add r1, r1, #0x100
	mla r1, r7, r8, r1
	bl MI_CpuCopy8
	ldr r0, [sb]
	add r0, r0, r7, lsl #2
	str r5, [r0, #0x208]
_0234CA74:
	add r0, r7, #1
	mov r0, r0, lsl #0x10
	mov r7, r0, lsr #0x10
	cmp r7, #2
	blo _0234CA38
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_0234CA8C: .word ov02_0235AB6C
	arm_func_end Parent_StepDataShare

	arm_func_start Parent_data_receive_progress
Parent_data_receive_progress: ; 0x0234CA90
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov ip, #0
	ldr r4, _0234CB70 ; =ov02_0235AB6C
	mov r0, #1
	mov r5, ip
	mov r1, #0xbc
	mov r2, ip
	mov lr, #0x44
_0234CAB0:
	ldr r3, [r4]
	add r6, r3, ip, lsl #2
	ldr r6, [r6, #0x208]
	cmp r6, #0
	beq _0234CB60
	mul r7, ip, lr
	cmp ip, #1
	add r8, r3, #0x100
	bne _0234CB60
	ldrb r6, [r3, #0xa93]
	cmp r6, #1
	bne _0234CB30
	ldrh r6, [r8, r7]
	cmp r6, #0x10
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r6, [r3, #0xa94]
	add r6, r6, #1
	str r6, [r3, #0xa94]
	ldr r6, [r4]
	ldr r3, [r6, #0xa94]
	tst r3, #1
	bne _0234CB60
	add r3, r6, #0x200
	ldrh r6, [r3]
	add r6, r6, #1
	strh r6, [r3]
	ldr r3, [r4]
	add r3, r3, #0x200
	ldrh r6, [r3]
	cmp r6, #0x24
	strhsh r2, [r3]
	b _0234CB60
_0234CB30:
	add r3, r3, #0x200
	strh r1, [r3, #2]
	ldrh r3, [r8, r7]
	cmp r3, #0xbd
	bne _0234CB60
	ldr r3, [r4]
	strb r0, [r3, #0xa93]
	ldr r3, [r4]
	add r3, r3, #0x200
	strh r5, [r3]
	ldr r3, [r4]
	str r5, [r3, #0xa94]
_0234CB60:
	add ip, ip, #1
	cmp ip, #0x10
	blt _0234CAB0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234CB70: .word ov02_0235AB6C
	arm_func_end Parent_data_receive_progress

	arm_func_start Parent_get_child_data_kind
Parent_get_child_data_kind: ; 0x0234CB74
	ldr r0, _0234CB88 ; =ov02_0235AB6C
	ldr r0, [r0]
	add r0, r0, #0x100
	ldrh r0, [r0, #0x44]
	bx lr
	.align 2, 0
_0234CB88: .word ov02_0235AB6C
	arm_func_end Parent_get_child_data_kind
