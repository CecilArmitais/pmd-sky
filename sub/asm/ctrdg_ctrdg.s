	.include "asm/macros.inc"
	.include "asm/include/ctrdg_ctrdg.inc"

	.text

	arm_func_start CTRDGi_InitCommon
CTRDGi_InitCommon: ; 0x03806098
	stmdb sp!, {r3, lr}
	ldr r1, _038060C8 ; =_0380B260
	mov r3, #0
	ldr r2, _038060CC ; =0x05000001
	add r0, sp, #0
	str r3, [sp]
	bl sub_038060D4
	bl OS_GetLockID
	ldr r1, _038060D0 ; =_0380B25C
	strh r0, [r1, #6]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038060C8: .word _0380B260
_038060CC: .word 0x05000001
_038060D0: .word _0380B25C
	arm_func_end CTRDGi_InitCommon

	arm_func_start sub_038060D4
sub_038060D4: ; 0x038060D4
	ldr ip, _038060DC ; =SVC_CpuSet
	bx ip
	.align 2, 0
_038060DC: .word SVC_CpuSet
	arm_func_end sub_038060D4

	arm_func_start CTRDG_IsPulledOut
CTRDG_IsPulledOut: ; 0x038060E0
	stmdb sp!, {r3, lr}
	ldr r2, _03806128 ; =0x027FFC30
	ldr r0, _0380612C ; =0x0000FFFF
	ldrh r1, [r2]
	cmp r1, r0
	moveq r0, #0
	beq _03806120
	ldrb r0, [r2, #5]
	mov r0, r0, lsl #0x1e
	movs r0, r0, lsr #0x1f
	bne _03806110
	bl CTRDG_IsExisting
_03806110:
	ldr r0, _03806128 ; =0x027FFC30
	ldrb r0, [r0, #5]
	mov r0, r0, lsl #0x1e
	mov r0, r0, lsr #0x1f
_03806120:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03806128: .word 0x027FFC30
_0380612C: .word 0x0000FFFF
	arm_func_end CTRDG_IsPulledOut

	arm_func_start CTRDG_IsExisting
CTRDG_IsExisting: ; 0x03806130
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	ldr r2, _03806248 ; =0x027FFC30
	mov r4, #1
	ldrh r1, [r2]
	rsb r0, r4, #0x10000
	cmp r1, r0
	moveq r0, #0
	beq _0380623C
	ldrb r0, [r2, #5]
	mov r0, r0, lsl #0x1e
	mov r0, r0, lsr #0x1f
	cmp r0, #1
	moveq r0, #0
	beq _0380623C
	ldr r0, _0380624C ; =_0380B25C
	add r1, sp, #8
	ldrh r0, [r0, #6]
	bl CTRDGi_LockByProcessor
	cmp r0, #0
	bne _03806194
	ldr r0, [sp, #0xc]
	bl OS_RestoreInterrupts
	mov r0, r4
	b _0380623C
_03806194:
	add r0, sp, #0
	bl CTRDGi_ChangeLatestAccessCycle
	mov r0, #0x8000000
	ldrb r2, [r0, #0xb2]
	cmp r2, #0x96
	bne _038061C0
	ldr r1, _03806248 ; =0x027FFC30
	ldrh r0, [r0, #0xbe]
	ldrh r1, [r1]
	cmp r1, r0
	bne _03806204
_038061C0:
	cmp r2, #0x96
	ldrne r1, _03806248 ; =0x027FFC30
	ldrne r0, _03806250 ; =0x0801FFFE
	ldrneh r1, [r1]
	ldrneh r0, [r0]
	cmpne r1, r0
	bne _03806204
	ldr r2, _03806248 ; =0x027FFC30
	mov r0, #0x8000000
	ldr r1, [r2, #8]
	ldr r0, [r0, #0xac]
	cmp r1, r0
	beq _03806218
	ldrb r0, [r2, #5]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	beq _03806218
_03806204:
	ldr r1, _03806248 ; =0x027FFC30
	mov r4, #0
	ldrb r0, [r1, #5]
	orr r0, r0, #2
	strb r0, [r1, #5]
_03806218:
	ldr r0, [sp]
	bl MI_SetCartridgeRomCycle1st
	ldr r0, [sp, #4]
	bl MI_SetCartridgeRomCycle2nd
	ldr r0, _0380624C ; =_0380B25C
	add r1, sp, #8
	ldrh r0, [r0, #6]
	bl CTRDGi_UnlockByProcessor
	mov r0, r4
_0380623C:
	add sp, sp, #0x10
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03806248: .word 0x027FFC30
_0380624C: .word _0380B25C
_03806250: .word 0x0801FFFE
	arm_func_end CTRDG_IsExisting

	arm_func_start CTRDGi_ChangeLatestAccessCycle
CTRDGi_ChangeLatestAccessCycle: ; 0x03806254
	stmdb sp!, {r3, lr}
	ldr r2, _03806294 ; =0x04000204
	ldrh r1, [r2]
	and r1, r1, #0xc
	mov r1, r1, asr #2
	str r1, [r0]
	ldrh r1, [r2]
	and r1, r1, #0x10
	mov r1, r1, asr #4
	str r1, [r0, #4]
	mov r0, #3
	bl MI_SetCartridgeRomCycle1st
	mov r0, #0
	bl MI_SetCartridgeRomCycle2nd
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03806294: .word 0x04000204
	arm_func_end CTRDGi_ChangeLatestAccessCycle

	arm_func_start MI_SetCartridgeRomCycle1st
MI_SetCartridgeRomCycle1st: ; 0x03806298
	ldr r2, _038062B0 ; =0x04000204
	ldrh r1, [r2]
	bic r1, r1, #0xc
	orr r0, r1, r0, lsl #2
	strh r0, [r2]
	bx lr
	.align 2, 0
_038062B0: .word 0x04000204
	arm_func_end MI_SetCartridgeRomCycle1st

	arm_func_start MI_SetCartridgeRomCycle2nd
MI_SetCartridgeRomCycle2nd: ; 0x038062B4
	ldr r2, _038062CC ; =0x04000204
	ldrh r1, [r2]
	bic r1, r1, #0x10
	orr r0, r1, r0, lsl #4
	strh r0, [r2]
	bx lr
	.align 2, 0
_038062CC: .word 0x04000204
	arm_func_end MI_SetCartridgeRomCycle2nd

	arm_func_start CTRDGi_LockByProcessor
CTRDGi_LockByProcessor: ; 0x038062D0
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	bl OS_DisableInterrupts
	str r0, [r4, #4]
	ldr r0, _0380631C ; =0x027FFFE8
	bl OS_ReadOwnerOfLockWord
	ands r0, r0, #0x80
	str r0, [r4]
	bne _03806308
	mov r0, r5
	bl OS_TryLockCartridge
	cmp r0, #0
	bne _03806310
_03806308:
	mov r0, #1
	b _03806314
_03806310:
	mov r0, #0
_03806314:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_0380631C: .word 0x027FFFE8
	arm_func_end CTRDGi_LockByProcessor

	arm_func_start CTRDGi_UnlockByProcessor
CTRDGi_UnlockByProcessor: ; 0x03806320
	stmdb sp!, {r4, lr}
	mov r4, r1
	ldr r1, [r4]
	cmp r1, #0
	bne _03806338
	bl OS_UnLockCartridge
_03806338:
	ldr r0, [r4, #4]
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, lr}
	bx lr
	arm_func_end CTRDGi_UnlockByProcessor

	arm_func_start CTRDGi_SendtoPxi
CTRDGi_SendtoPxi: ; 0x03806348
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, #1
	mov r5, #0xd
	mov r4, #0
	b _03806368
_03806360:
	mov r0, r6
	bl SVC_WaitByLoop
_03806368:
	mov r0, r5
	mov r1, r7
	mov r2, r4
	bl PXI_SendWordByFifo
	cmp r0, #0
	bne _03806360
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end CTRDGi_SendtoPxi
