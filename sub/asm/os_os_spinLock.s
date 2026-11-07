	.include "asm/macros.inc"
	.include "asm/include/os_os_spinLock.inc"

	.text

	arm_func_start OS_InitLock
OS_InitLock: ; 0x037FB998
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _037FBA00 ; =_0380767C
	ldr r1, [r0]
	cmp r1, #0
	bne _037FB9F8
	ldr r4, _037FBA04 ; =0x027FFFF0
	mov r2, #1
	mov r1, #0
	str r2, [r0]
	strh r1, [r4, #6]
	mov r5, #0x400
	b _037FB9D0
_037FB9C8:
	mov r0, r5
	bl sub_037FBA0C
_037FB9D0:
	ldrh r0, [r4, #4]
	cmp r0, #0x7f
	bne _037FB9C8
	ldr r1, _037FBA08 ; =0x027FFFB8
	mvn r0, #0
	str r0, [r1]
	mov r0, r0, lsl #0x10
	str r0, [r1, #4]
	mov r0, #0xbf
	strh r0, [r4, #6]
_037FB9F8:
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_037FBA00: .word _0380767C
_037FBA04: .word 0x027FFFF0
_037FBA08: .word 0x027FFFB8
	arm_func_end OS_InitLock

	arm_func_start sub_037FBA0C
sub_037FBA0C: ; 0x037FBA0C
	ldr ip, _037FBA14 ; =SVC_WaitByLoop
	bx ip
	.align 2, 0
_037FBA14: .word SVC_WaitByLoop
	arm_func_end sub_037FBA0C

	arm_func_start OSi_DoUnlockByWord
OSi_DoUnlockByWord: ; 0x037FBA18
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r1
	ldrh r1, [r7, #4]
	mov r6, r2
	cmp r0, r1
	mov r5, r3
	mvnne r0, #1
	bne _037FBA8C
	cmp r5, #0
	beq _037FBA48
	bl OS_DisableInterrupts_IrqAndFiq
	b _037FBA4C
_037FBA48:
	bl OS_DisableInterrupts
_037FBA4C:
	mov r4, r0
	mov r0, #0
	strh r0, [r7, #4]
	cmp r6, #0
	beq _037FBA68
	mov lr, pc
	bx r6
_037FBA68:
	mov r0, #0
	str r0, [r7]
	cmp r5, #0
	mov r0, r4
	beq _037FBA84
	bl OS_RestoreInterrupts_IrqAndFiq
	b _037FBA88
_037FBA84:
	bl OS_RestoreInterrupts
_037FBA88:
	mov r0, #0
_037FBA8C:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end OSi_DoUnlockByWord

	arm_func_start OSi_DoTryLockByWord
OSi_DoTryLockByWord: ; 0x037FBA94
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	movs r6, r3
	mov sb, r0
	mov r8, r1
	mov r7, r2
	beq _037FBAB4
	bl OS_DisableInterrupts_IrqAndFiq
	b _037FBAB8
_037FBAB4:
	bl OS_DisableInterrupts
_037FBAB8:
	mov r5, r0
	mov r0, sb
	mov r1, r8
	bl MI_SwapWord
	movs r4, r0
	bne _037FBAE4
	cmp r7, #0
	beq _037FBAE0
	mov lr, pc
	bx r7
_037FBAE0:
	strh sb, [r8, #4]
_037FBAE4:
	cmp r6, #0
	mov r0, r5
	beq _037FBAF8
	bl OS_RestoreInterrupts_IrqAndFiq
	b _037FBAFC
_037FBAF8:
	bl OS_RestoreInterrupts
_037FBAFC:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	arm_func_end OSi_DoTryLockByWord

	arm_func_start OS_LockCartridge
OS_LockCartridge: ; 0x037FBB08
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r6, _037FBB50 ; =0x027FFFE8
	ldr r5, _037FBB54 ; =OSi_AllocateCartridgeBus
	mov r8, r0
	mov r7, #0x400
	mov r4, #1
	b _037FBB2C
_037FBB24:
	mov r0, r7
	bl sub_037FBA0C
_037FBB2C:
	mov r0, r8
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl OSi_DoTryLockByWord
	cmp r0, #0
	bgt _037FBB24
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_037FBB50: .word 0x027FFFE8
_037FBB54: .word OSi_AllocateCartridgeBus
	arm_func_end OS_LockCartridge

	arm_func_start OS_UnlockCartridge
OS_UnlockCartridge: ; 0x037FBB58
	ldr ip, _037FBB6C ; =OSi_DoUnlockByWord
	ldr r1, _037FBB70 ; =0x027FFFE8
	ldr r2, _037FBB74 ; =OSi_FreeCartridgeBus
	mov r3, #1
	bx ip
	.align 2, 0
_037FBB6C: .word OSi_DoUnlockByWord
_037FBB70: .word 0x027FFFE8
_037FBB74: .word OSi_FreeCartridgeBus
	arm_func_end OS_UnlockCartridge

	arm_func_start OS_UnLockCartridge
OS_UnLockCartridge: ; 0x037FBB78
	ldr r1, _037FBB80 ; =OS_UnlockCartridge
	bx r1
	.align 2, 0
_037FBB80: .word OS_UnlockCartridge
	arm_func_end OS_UnLockCartridge

	arm_func_start OS_TryLockCartridge
OS_TryLockCartridge: ; 0x037FBB84
	ldr ip, _037FBB98 ; =OSi_DoTryLockByWord
	ldr r1, _037FBB9C ; =0x027FFFE8
	ldr r2, _037FBBA0 ; =OSi_AllocateCartridgeBus
	mov r3, #1
	bx ip
	.align 2, 0
_037FBB98: .word OSi_DoTryLockByWord
_037FBB9C: .word 0x027FFFE8
_037FBBA0: .word OSi_AllocateCartridgeBus
	arm_func_end OS_TryLockCartridge

	arm_func_start OSi_AllocateCartridgeBus
OSi_AllocateCartridgeBus: ; 0x037FBBA4
	bx lr
	arm_func_end OSi_AllocateCartridgeBus

	arm_func_start OSi_FreeCartridgeBus
OSi_FreeCartridgeBus: ; 0x037FBBA8
	bx lr
	arm_func_end OSi_FreeCartridgeBus

	arm_func_start OS_UnlockCard
OS_UnlockCard: ; 0x037FBBAC
	ldr ip, _037FBBC0 ; =OSi_DoUnlockByWord
	ldr r1, _037FBBC4 ; =0x027FFFE0
	ldr r2, _037FBBC8 ; =OSi_FreeCardBus
	mov r3, #0
	bx ip
	.align 2, 0
_037FBBC0: .word OSi_DoUnlockByWord
_037FBBC4: .word 0x027FFFE0
_037FBBC8: .word OSi_FreeCardBus
	arm_func_end OS_UnlockCard

	arm_func_start OS_TryLockCard
OS_TryLockCard: ; 0x037FBBCC
	ldr ip, _037FBBE0 ; =OSi_DoTryLockByWord
	ldr r1, _037FBBE4 ; =0x027FFFE0
	ldr r2, _037FBBE8 ; =OSi_AllocateCardBus
	mov r3, #0
	bx ip
	.align 2, 0
_037FBBE0: .word OSi_DoTryLockByWord
_037FBBE4: .word 0x027FFFE0
_037FBBE8: .word OSi_AllocateCardBus
	arm_func_end OS_TryLockCard

	arm_func_start OSi_AllocateCardBus
OSi_AllocateCardBus: ; 0x037FBBEC
	bx lr
	arm_func_end OSi_AllocateCardBus

	arm_func_start OSi_FreeCardBus
OSi_FreeCardBus: ; 0x037FBBF0
	bx lr
	arm_func_end OSi_FreeCardBus

	arm_func_start OS_ReadOwnerOfLockWord
OS_ReadOwnerOfLockWord: ; 0x037FBBF4
	ldrh r0, [r0, #4]
	bx lr
	arm_func_end OS_ReadOwnerOfLockWord

	arm_func_start OS_GetLockID
OS_GetLockID: ; 0x037FBBFC
	ldr r3, _037FBC9C ; =0x027FFFB8
	ldr r1, [r3]
	mov r2, #0
	mov r0, #0x80000000
_037FBC0C:
	tst r1, r0
	bne _037FBC28
	add r2, r2, #1
	cmp r2, #0x20
	beq _037FBC28
	mov r0, r0, lsr #1
	b _037FBC0C
_037FBC28:
	cmp r2, #0x20
	bne _037FBC34
	b _037FBC38
_037FBC34:
	mov r0, #0x80
_037FBC38:
	bne _037FBC80
	add r3, r3, #4
	ldr r1, [r3]
	mov r2, #0
	mov r0, #0x80000000
_037FBC4C:
	tst r1, r0
	bne _037FBC68
	add r2, r2, #1
	cmp r2, #0x20
	beq _037FBC68
	mov r0, r0, lsr #1
	b _037FBC4C
_037FBC68:
	cmp r2, #0x20
	ldr r0, _037FBCA0 ; =0xFFFFFFFD
	beq _037FBC78
	b _037FBC7C
_037FBC78:
	bx lr
_037FBC7C:
	mov r0, #0xa0
_037FBC80:
	add r0, r0, r2
	mov r1, #0x80000000
	mov r1, r1, lsr r2
	ldr r2, [r3]
	bic r2, r2, r1
	str r2, [r3]
	bx lr
	.align 2, 0
_037FBC9C: .word 0x027FFFB8
_037FBCA0: .word 0xFFFFFFFD
	arm_func_end OS_GetLockID

	arm_func_start OS_ReleaseLockID
OS_ReleaseLockID: ; 0x037FBCA4
	ldr r3, _037FBCE8 ; =0x027FFFB8
	cmp r0, #0xa0
	bpl _037FBCB4
	b _037FBCB8
_037FBCB4:
	add r3, r3, #4
_037FBCB8:
	bpl _037FBCC0
	b _037FBCC4
_037FBCC0:
	sub r0, r0, #0xa0
_037FBCC4:
	bmi _037FBCCC
	b _037FBCD0
_037FBCCC:
	sub r0, r0, #0x80
_037FBCD0:
	mov r1, #0x80000000
	mov r1, r1, lsr r0
	ldr r2, [r3]
	orr r2, r2, r1
	str r2, [r3]
	bx lr
	.align 2, 0
_037FBCE8: .word 0x027FFFB8
	arm_func_end OS_ReleaseLockID
