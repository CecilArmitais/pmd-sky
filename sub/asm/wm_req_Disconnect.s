	.include "asm/macros.inc"
	.include "asm/include/wm_req_Disconnect.inc"

	.text

	arm_func_start WMSP_Disconnect
WMSP_Disconnect: ; 0x027E44A4
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	ldr r1, [r0, #4]
	add r2, sp, #0
	mov r3, r1, lsl #0x10
	mov r1, #0
	mov r4, r3, lsr #0x10
	bl WMSP_DisconnectCore
	cmp r0, #1
	bne _027E44F0
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xd
	strh r1, [r0]
	mov r1, #0
	strh r1, [r0, #2]
	strh r4, [r0, #8]
	ldrh r1, [sp]
	strh r1, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
_027E44F0:
	add sp, sp, #4
	ldmia sp!, {r3, r4, lr}
	bx lr
	arm_func_end WMSP_Disconnect

	arm_func_start WMSP_DisconnectCore
WMSP_DisconnectCore: ; 0x027E44FC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x220
	ldr r3, _027E4A80 ; =_027F8878
	ldr r4, [r0, #4]
	movs sl, r1
	ldrne r0, [r0, #8]
	mov r1, r4, lsl #0x10
	moveq r0, #0
	mov r0, r0, lsl #0x10
	mov fp, #0
	ldr r7, [r3, #0x550]
	mov r8, r1, lsr #0x10
	ldrh r1, [r7]
	mov r0, r0, lsr #0x10
	cmp r1, #9
	str r2, [sp]
	mov r5, fp
	str r0, [sp, #8]
	cmpne r1, #7
	bne _027E455C
	ldr r0, [r7, #0xc]
	cmp r0, #1
	moveq r5, #1
	b _027E4654
_027E455C:
	cmp r1, #0xa
	cmpne r1, #8
	bne _027E4618
	bl OS_DisableInterrupts
	add r1, r7, #0x100
	ldrh r1, [r1, #0x82]
	mov r4, r0
	cmp r1, #0
	bne _027E45C0
	bl OS_RestoreInterrupts
	cmp sl, #0
	bne _027E45B8
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xd
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	mov r1, #0
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	strh r8, [r0, #8]
	strh r1, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
_027E45B8:
	mov r0, #0
	b _027E4A74
_027E45C0:
	ldr r0, [r7, #0xc]
	cmp r0, #1
	bne _027E45F0
	mov r0, #0
	str r0, [r7, #0xc]
	mov r5, #1
	bl WMSP_CancelVAlarm
	bl WMSP_SetThreadPriorityLow
	ldrh r0, [r7]
	cmp r0, #0xa
	moveq r0, #8
	streqh r0, [r7]
_027E45F0:
	add r0, r7, #0x100
	mov r1, #0
	strh r1, [r0, #0x82]
	strh r1, [r7, #0x86]
	str r1, [r7, #0x14]
	str r1, [r7, #0x10]
	mov r0, r4
	str r1, [r7, #0x1c]
	bl OS_RestoreInterrupts
	b _027E4654
_027E4618:
	cmp sl, #0
	bne _027E464C
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xd
	strh r1, [r0]
	mov r1, #3
	strh r1, [r0, #2]
	mov r1, fp
	strh r1, [r0, #4]
	strh r1, [r0, #6]
	strh r8, [r0, #8]
	strh r1, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
_027E464C:
	mov r0, #0
	b _027E4A74
_027E4654:
	ldrh r0, [r7]
	cmp r0, #0xa
	cmpne r0, #8
	bne _027E487C
	add r0, r7, #0x8a
	add r1, sp, #0x1a
	add r0, r0, #0x100
	mov r2, #6
	bl MI_CpuCopy8
	mov sb, #0
	add r6, sp, #0x1a
	mov r4, #3
	b _027E470C
_027E4688:
	add r0, sp, #0x20
	mov r1, r6
	mov r2, r4
	bl WMSP_WL_MlmeDeAuthenticate
	ldrh r1, [r0, #4]
	cmp r1, #7
	bgt _027E46C4
	bge _027E46CC
	cmp r1, #1
	bgt _027E46D4
	cmp r1, #0
	blt _027E46D4
	cmpne r1, #1
	beq _027E4714
	b _027E46D4
_027E46C4:
	cmp r1, #0xc
	bne _027E46D4
_027E46CC:
	add sb, sb, #1
	b _027E470C
_027E46D4:
	cmp sl, #0
	mov r2, r8
	mov r0, #5
	mov r3, #0
	beq _027E46F0
	bl WmspIndError
	b _027E46F4
_027E46F0:
	bl WmspError
_027E46F4:
	cmp r5, #0
	beq _027E4704
	mov r0, #1
	bl WMSP_CleanSendQueue
_027E4704:
	mov r0, #0
	b _027E4A74
_027E470C:
	cmp sb, #2
	blt _027E4688
_027E4714:
	mov r0, #0
	strh r0, [r7, #0xc2]
	mov r0, #3
	mov fp, #1
	strh r0, [r7]
	add r0, sp, #0x20
	mov r1, fp
	bl WMSP_WL_MlmeReset
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E4778
	cmp sl, #0
	mov r2, r8
	mov r0, #0
	mov r3, fp
	beq _027E475C
	bl WmspIndError
	b _027E4760
_027E475C:
	bl WmspError
_027E4760:
	cmp r5, #0
	beq _027E4770
	mov r0, #1
	bl WMSP_CleanSendQueue
_027E4770:
	mov r0, #0
	b _027E4A74
_027E4778:
	add r0, sp, #0x20
	bl sub_027E2898
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E47C8
	ldr r0, _027E4A84 ; =0x00000302
	cmp sl, #0
	mov r2, r8
	beq _027E47A8
	mov r3, fp
	bl WmspIndError
	b _027E47B0
_027E47A8:
	mov r3, fp
	bl WmspError
_027E47B0:
	cmp r5, #0
	beq _027E47C0
	mov r0, #1
	bl WMSP_CleanSendQueue
_027E47C0:
	mov r0, #0
	b _027E4A74
_027E47C8:
	mov r0, #2
	strh r0, [r7]
	mov r1, #0
	str r1, [r7, #0x198]
	add r3, r7, #0x100
	add r0, r7, #0x19c
	mov r2, #0x50
	strh r1, [r3, #0x96]
	bl MI_CpuFill8
	bl WMSP_ResetSizeVars
	cmp sl, #1
	bne _027E4858
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0xc
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #9
	strh r0, [r4, #8]
	ldr r0, [sp, #8]
	mov r2, #6
	strh r0, [r4, #0xc]
	add r0, r7, #0x100
	ldrh r1, [r0, #0x88]
	add r0, sp, #0x1a
	strh r1, [r4, #0xa]
	add r1, r4, #0x10
	bl MI_CpuCopy8
	ldrh r1, [r7, #0x30]
	mov r0, r4
	strh r1, [r4, #0x16]
	ldrh r1, [r7, #0x32]
	strh r1, [r4, #0x18]
	bl WMSP_ReturnResult2Wm9
	b _027E4868
_027E4858:
	mov r0, #0
	add r2, sp, #0x1a
	mov r1, r0
	bl WMSP_IndicateDisconnectionFromMyself
_027E4868:
	cmp r5, #0
	beq _027E4A64
	mov r0, #1
	bl WMSP_CleanSendQueue
	b _027E4A64
_027E487C:
	mov r6, #1
	b _027E4A5C
_027E4884:
	add r0, r7, #0x100
	ldrh r0, [r0, #0x82]
	mov r1, #1
	mov sb, r1, lsl r6
	and r0, r0, r8
	tst sb, r0
	beq _027E4A58
	sub r1, r6, #1
	mov r2, #6
	mul r0, r1, r2
	str r0, [sp, #0x10]
	add r0, r7, #0x128
	str r0, [sp, #0xc]
	mov r0, r6, lsl #0x10
	mov r0, r0, lsr #0x10
	str r0, [sp, #4]
	ldr r1, [sp, #0xc]
	ldr r0, [sp, #0x10]
	add r0, r1, r0
	add r1, sp, #0x14
	bl MI_CpuCopy8
	mov r4, #0
	b _027E4948
_027E48E0:
	add r0, sp, #0x20
	add r1, sp, #0x14
	mov r2, #3
	bl WMSP_WL_MlmeDeAuthenticate
	ldrh r1, [r0, #4]
	cmp r1, #0
	beq _027E4950
	cmp r1, #7
	cmpne r1, #0xc
	bne _027E4910
	add r4, r4, #1
	b _027E4948
_027E4910:
	cmp sl, #0
	mov r2, r8
	mov r0, #5
	mov r3, fp
	beq _027E492C
	bl WmspIndError
	b _027E4930
_027E492C:
	bl WmspError
_027E4930:
	cmp r5, #0
	beq _027E4940
	mov r0, #1
	bl WMSP_CleanSendQueue
_027E4940:
	mov r0, #0
	b _027E4A74
_027E4948:
	cmp r4, #2
	blt _027E48E0
_027E4950:
	bl OS_DisableInterrupts
	mov r4, r0
	add r1, r7, #0x100
	ldrh r3, [r1, #0x82]
	tst r3, sb
	beq _027E4A54
	ldr r2, [sp, #0xc]
	ldr r0, [sp, #0x10]
	mov ip, #1
	add r0, r2, r0
	ldr r2, [sp, #4]
	orr r2, fp, ip, lsl r2
	mov r2, r2, lsl #0x10
	mov fp, r2, lsr #0x10
	mvn r2, sb
	and r3, r3, r2
	strh r3, [r1, #0x82]
	ldrh r3, [r7, #0x86]
	mov r1, #0
	and r2, r3, r2
	strh r2, [r7, #0x86]
	ldr r2, [sp, #4]
	add r2, r7, r2, lsl #3
	str r1, [r2, #0x738]
	str r1, [r2, #0x73c]
	mov r2, #6
	bl MI_CpuFill8
	mov r0, r4
	bl OS_RestoreInterrupts
	cmp sl, #1
	bne _027E4A28
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #8
	strh r0, [r4]
	mov r0, #0
	strh r0, [r4, #2]
	mov r0, #9
	strh r0, [r4, #8]
	ldr r0, [sp, #8]
	add r1, r4, #0xa
	strh r0, [r4, #0x12]
	ldr r0, [sp, #4]
	mov r2, #6
	strh r0, [r4, #0x10]
	add r0, sp, #0x14
	bl MI_CpuCopy8
	ldrh r1, [r7, #0x30]
	mov r0, r4
	strh r1, [r4, #0x2c]
	ldrh r1, [r7, #0x32]
	strh r1, [r4, #0x2e]
	bl WMSP_ReturnResult2Wm9
	b _027E4A3C
_027E4A28:
	mov r0, r6, lsl #0x10
	mov r1, r0, lsr #0x10
	add r2, sp, #0x14
	mov r0, #1
	bl WMSP_IndicateDisconnectionFromMyself
_027E4A3C:
	cmp r5, #0
	beq _027E4A58
	mov r0, sb, lsl #0x10
	mov r0, r0, lsr #0x10
	bl WMSP_CleanSendQueue
	b _027E4A58
_027E4A54:
	bl OS_RestoreInterrupts
_027E4A58:
	add r6, r6, #1
_027E4A5C:
	cmp r6, #0x10
	blt _027E4884
_027E4A64:
	ldr r0, [sp]
	cmp r0, #0
	strneh fp, [r0]
	mov r0, #1
_027E4A74:
	add sp, sp, #0x220
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_027E4A80: .word _027F8878
_027E4A84: .word 0x00000302
	arm_func_end WMSP_DisconnectCore

	arm_func_start WMSP_IndicateDisconnectionFromMyself
WMSP_IndicateDisconnectionFromMyself: ; 0x027E4A88
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r3, _027E4B44 ; =_027F8878
	mov r8, r0
	ldr r5, [r3, #0x550]
	mov r7, r1
	mov r6, r2
	bl WMSP_GetBuffer4Callback2Wm9
	mov r4, r0
	mov r0, #0
	strh r0, [r4, #2]
	cmp r8, #0
	mov r1, #0x1a
	mov r2, #6
	beq _027E4AF8
	mov r0, #8
	strh r0, [r4]
	strh r1, [r4, #8]
	ldr r0, _027E4B48 ; =0x0000F001
	add r1, r4, #0xa
	strh r0, [r4, #0x12]
	strh r7, [r4, #0x10]
	mov r0, r6
	bl MI_CpuCopy8
	ldrh r0, [r5, #0x30]
	strh r0, [r4, #0x2c]
	ldrh r0, [r5, #0x32]
	strh r0, [r4, #0x2e]
	b _027E4B34
_027E4AF8:
	mov r0, #0xc
	strh r0, [r4]
	ldr r0, _027E4B48 ; =0x0000F001
	strh r1, [r4, #8]
	strh r0, [r4, #0xc]
	add r0, r5, #0x100
	ldrh r1, [r0, #0x88]
	mov r0, r6
	strh r1, [r4, #0xa]
	add r1, r4, #0x10
	bl MI_CpuCopy8
	ldrh r0, [r5, #0x30]
	strh r0, [r4, #0x16]
	ldrh r0, [r5, #0x32]
	strh r0, [r4, #0x18]
_027E4B34:
	mov r0, r4
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_027E4B44: .word _027F8878
_027E4B48: .word 0x0000F001
	arm_func_end WMSP_IndicateDisconnectionFromMyself

	arm_func_start WmspError
WmspError: ; 0x027E4B4C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0xd
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r7, [r0, #4]
	strh r6, [r0, #6]
	strh r5, [r0, #8]
	strh r4, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end WmspError

	arm_func_start WmspIndError
WmspIndError: ; 0x027E4B90
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	mov r4, r3
	bl WMSP_GetBuffer4Callback2Wm9
	mov r1, #0x25
	strh r1, [r0]
	mov r1, #1
	strh r1, [r0, #2]
	strh r7, [r0, #4]
	strh r6, [r0, #6]
	strh r5, [r0, #8]
	strh r4, [r0, #0xa]
	bl WMSP_ReturnResult2Wm9
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end WmspIndError
