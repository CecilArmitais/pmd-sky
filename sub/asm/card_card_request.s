	.include "asm/macros.inc"
	.include "asm/include/card_card_request.inc"

	.text

	arm_func_start CARDi_OnFifoRecv
CARDi_OnFifoRecv: ; 0x038031D4
	stmdb sp!, {r3, lr}
	cmp r0, #0xb
	bne _038032AC
	cmp r2, #0
	beq _038032AC
	ldr r0, _038032B4 ; =_03809060
	ldr r2, [r0, #8]
	cmp r2, #0
	streq r1, [r0, #4]
	ldr r2, [r0, #4]
	cmp r2, #0xf
	addls pc, pc, r2, lsl #2
	b _03803278
_03803208: ; jump table
	b _03803248 ; case 0
	b _03803278 ; case 1
	b _0380326C ; case 2
	b _0380326C ; case 3
	b _0380326C ; case 4
	b _0380326C ; case 5
	b _0380326C ; case 6
	b _0380326C ; case 7
	b _0380326C ; case 8
	b _0380326C ; case 9
	b _0380326C ; case 10
	b _0380326C ; case 11
	b _0380326C ; case 12
	b _0380326C ; case 13
	b _0380326C ; case 14
	b _0380326C ; case 15
_03803248:
	ldr r2, [r0, #8]
	cmp r2, #0
	beq _03803278
	cmp r2, #1
	ldreq r2, [r0, #0xfc]
	streq r1, [r0]
	orreq r1, r2, #0x10
	streq r1, [r0, #0xfc]
	b _03803278
_0380326C:
	ldr r1, [r0, #0xfc]
	orr r1, r1, #0x10
	str r1, [r0, #0xfc]
_03803278:
	ldr r1, [r0, #0xfc]
	tst r1, #0x10
	ldreq r1, [r0, #8]
	addeq r1, r1, #1
	streq r1, [r0, #8]
	beq _038032AC
	ldr r1, [r0, #0xfc]
	mov r2, #0
	str r2, [r0, #8]
	tst r1, #4
	ldrne r0, [r0, #0xec]
	addeq r0, r0, #0x48
	bl OS_WakeupThreadDirect
_038032AC:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038032B4: .word _03809060
	arm_func_end CARDi_OnFifoRecv

	arm_func_start CARDi_TaskThread
CARDi_TaskThread: ; 0x038032B8
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _038034E8 ; =_03809060
_038032C0:
	mov r5, #0
	bl OS_DisableInterrupts
	mov r6, r0
	add r8, r4, #0x48
	mov r7, r5
_038032D4:
	ldr r0, [r4, #0xfc]
	tst r0, #4
	bne _0380330C
	ldr r0, [r4, #0xfc]
	tst r0, #0x10
	beq _03803318
	ldr r0, [r4, #0xfc]
	mov r5, #1
	orr r0, r0, #4
	str r0, [r4, #0xfc]
	ldr r0, [r4, #0xfc]
	bic r0, r0, #0x10
	str r0, [r4, #0xfc]
	b _03803328
_0380330C:
	ldr r0, [r4, #0xfc]
	tst r0, #8
	bne _03803328
_03803318:
	mov r0, r7
	str r8, [r4, #0xec]
	bl OS_SleepThread
	b _038032D4
_03803328:
	mov r0, r6
	bl OS_RestoreInterrupts
	cmp r5, #0
	beq _038034D4
	ldr r0, [r4]
	mov r1, #0
	str r1, [r0]
	ldr r3, [r4]
	ldr r2, [r4, #4]
	ldr r1, [r3, #0x58]
	mov r0, #1
	tst r1, r0, lsl r2
	moveq r0, #3
	streq r0, [r3]
	beq _03803478
	cmp r2, #0xf
	addls pc, pc, r2, lsl #2
	b _03803470
_03803370: ; jump table
	b _03803478 ; case 0
	b _03803478 ; case 1
	b _038033B0 ; case 2
	b _038033B8 ; case 3
	b _038033C8 ; case 4
	b _03803470 ; case 5
	b _038033D4 ; case 6
	b _038033E8 ; case 7
	b _038033FC ; case 8
	b _03803410 ; case 9
	b _03803470 ; case 10
	b _03803424 ; case 11
	b _03803444 ; case 12
	b _0380344C ; case 13
	b _03803460 ; case 14
	b _03803434 ; case 15
_038033B0:
	bl CARDi_InitStatusRegister
	b _03803478
_038033B8:
	bl CARDi_ReadRomIDCore
	ldr r1, [r4]
	str r0, [r1, #8]
	b _03803478
_038033C8:
	mov r0, #3
	str r0, [r3]
	b _03803478
_038033D4:
	ldr r0, [r3, #0xc]
	ldr r1, [r3, #0x10]
	ldr r2, [r3, #0x14]
	bl CARDi_ReadBackupCore
	b _03803478
_038033E8:
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0xc]
	ldr r2, [r3, #0x14]
	bl CARDi_WriteBackupCore
	b _03803478
_038033FC:
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0xc]
	ldr r2, [r3, #0x14]
	bl CARDi_ProgramBackupCore
	b _03803478
_03803410:
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0xc]
	ldr r2, [r3, #0x14]
	bl CARDi_VerifyBackupCore
	b _03803478
_03803424:
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0x14]
	bl CARDi_EraseBackupSectorCore
	b _03803478
_03803434:
	ldr r0, [r3, #0x10]
	ldr r1, [r3, #0x14]
	bl CARDi_EraseBackupSubSectorCore
	b _03803478
_03803444:
	bl CARDi_EraseChipCore
	b _03803478
_0380344C:
	bl CARDi_CommandReadStatus
	ldr r1, [r4]
	ldr r1, [r1, #0x10]
	strb r0, [r1]
	b _03803478
_03803460:
	ldr r0, [r3, #0xc]
	ldrb r0, [r0]
	bl CARDi_SetWriteProtectCore
	b _03803478
_03803470:
	mov r0, #3
	str r0, [r3]
_03803478:
	mov r6, #0xb
	mov r5, #1
_03803480:
	mov r0, r6
	mov r1, r5
	mov r2, r5
	bl PXI_SendWordByFifo
	cmp r0, #0
	blt _03803480
	bl OS_DisableInterrupts
	ldr r1, [r4, #0xfc]
	mov r5, r0
	bic r0, r1, #0x4c
	str r0, [r4, #0xfc]
	add r0, r4, #0xf4
	bl OS_WakeupThread
	ldr r0, [r4, #0xfc]
	tst r0, #0x10
	beq _038034C8
	add r0, r4, #0x48
	bl OS_WakeupThreadDirect
_038034C8:
	mov r0, r5
	bl OS_RestoreInterrupts
	b _038032C0
_038034D4:
	ldr r1, [r4, #0x44]
	mov r0, r4
	mov lr, pc
	bx r1
_038034E4:
	b _038032C0
	.align 2, 0
_038034E8: .word _03809060
	arm_func_end CARDi_TaskThread
