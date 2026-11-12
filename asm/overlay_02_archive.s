	.include "asm/macros.inc"
	.include "overlay_02_archive.inc"

	.text

	arm_func_start Dwci_ArclInit
Dwci_ArclInit: ; 0x0234CB8C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0xe8
	mov r0, #0xe8
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _0234CD1C ; =ov02_0235AB70
	str r0, [r1]
	add r0, sp, #0xa0
	bl FS_InitFile
	ldr r1, _0234CD20 ; =ov02_02354438
	add r0, sp, #0xa0
	bl FS_OpenFile
	cmp r0, #0
	bne _0234CBC8
	bl OS_Terminate
_0234CBC8:
	bl OS_GetLockID
	ldr r2, _0234CD1C ; =ov02_0235AB70
	add r1, sp, #0x18
	ldr r3, [r2]
	mov r2, #8
	strh r0, [r3, #0xe4]
	add r0, sp, #0xa0
	ldr r4, [sp, #0xc4]
	bl FS_ReadFile
	add r0, sp, #0xa0
	add r1, sp, #0x10
	mov r2, #8
	bl FS_ReadFile
	add r0, sp, #0xa0
	bl FS_CloseFile
	ldr r0, _0234CD1C ; =ov02_0235AB70
	ldr r0, [r0]
	add r0, r0, #0x88
	bl FS_InitArchive
	ldr r0, _0234CD1C ; =ov02_0235AB70
	ldr r1, _0234CD24 ; =ov02_02352F18
	ldr r0, [r0]
	mov r2, #3
	add r0, r0, #0x88
	bl FS_RegisterArchiveName
	cmp r0, #0
	bne _0234CC38
	bl OS_Terminate
_0234CC38:
	ldr r0, _0234CD1C ; =ov02_0235AB70
	ldr r1, _0234CD28 ; =UserProc
	ldr r0, [r0]
	ldr r2, _0234CD2C ; =0x00000602
	add r0, r0, #0x88
	bl FS_SetArchiveProc
	ldr r0, [sp, #0x18]
	ldr r1, _0234CD30 ; =CbRead
	str r0, [sp]
	ldr r2, [sp, #0x1c]
	ldr r0, _0234CD34 ; =CbWrite
	str r2, [sp, #4]
	str r1, [sp, #8]
	str r0, [sp, #0xc]
	ldr r0, _0234CD1C ; =ov02_0235AB70
	ldr r2, [sp, #0x10]
	ldr r0, [r0]
	ldr r3, [sp, #0x14]
	mov r1, r4
	add r0, r0, #0x88
	bl FS_LoadArchive
	cmp r0, #0
	bne _0234CC98
	bl OS_Terminate
_0234CC98:
	ldr r0, _0234CD1C ; =ov02_0235AB70
	mov r1, #0
	ldr r0, [r0]
	mov r2, r1
	add r0, r0, #0x88
	bl FS_LoadArchiveTables
	mov r1, #4
	mov r4, r0
	bl DWCi_HEAPlAllocEx
	ldr r1, _0234CD1C ; =ov02_0235AB70
	mov r2, r4
	ldr r3, [r1]
	str r0, [r3]
	ldr r0, [r1]
	ldr r1, [r0], #0x88
	bl FS_LoadArchiveTables
	ldr r1, _0234CD1C ; =ov02_0235AB70
	mov r0, #0x20
	ldr r1, [r1]
	mov r2, #4
	add r1, r1, #4
	bl Dwci_QuelFormEx
	ldr r2, _0234CD1C ; =ov02_0235AB70
	ldr r1, _0234CD38 ; =ov02_02354450
	ldr r3, [r2]
	ldr r2, _0234CD24 ; =ov02_02352F18
	str r0, [r3, #0x84]
	add r0, sp, #0x20
	bl OS_SPrintf
	add r0, sp, #0x20
	bl FS_ChangeDir
	add sp, sp, #0xe8
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234CD1C: .word ov02_0235AB70
_0234CD20: .word ov02_02354438
_0234CD24: .word ov02_02352F18
_0234CD28: .word UserProc
_0234CD2C: .word 0x00000602
_0234CD30: .word CbRead
_0234CD34: .word CbWrite
_0234CD38: .word ov02_02354450
	arm_func_end Dwci_ArclInit

	arm_func_start Dwci_ArclEnd
Dwci_ArclEnd: ; 0x0234CD3C
	stmdb sp!, {r3, lr}
	ldr r0, _0234CDBC ; =ov02_02354458
	bl FS_ChangeDir
	ldr r0, _0234CDC0 ; =ov02_0235AB70
	ldr r0, [r0]
	add r0, r0, #0x88
	bl FS_UnloadArchiveTables
	ldr r0, _0234CDC0 ; =ov02_0235AB70
	ldr r0, [r0]
	add r0, r0, #0x88
	bl FS_UnloadArchive
	ldr r0, _0234CDC0 ; =ov02_0235AB70
	ldr r0, [r0]
	add r0, r0, #0x88
	bl FS_ReleaseArchiveName
	ldr r0, _0234CDC0 ; =ov02_0235AB70
	ldr r0, [r0]
	ldrh r0, [r0, #0xe4]
	bl OS_ReleaseLockID
	ldr r0, _0234CDC0 ; =ov02_0235AB70
	mov r2, #0
	ldr r1, [r0]
	strh r2, [r1, #0xe4]
	ldr r0, [r0]
	bl DWCi_HEAPlFree_
	ldr r1, _0234CDC0 ; =ov02_0235AB70
	ldr r0, _0234CDC4 ; =ov02_0235AB70
	ldr r1, [r1]
	mov r2, #0
	str r2, [r1]
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234CDBC: .word ov02_02354458
_0234CDC0: .word ov02_0235AB70
_0234CDC4: .word ov02_0235AB70
	arm_func_end Dwci_ArclEnd

	arm_func_start UserProc
UserProc: ; 0x0234CDC8
	stmdb sp!, {r3, lr}
	cmp r1, #1
	beq _0234CE18
	cmp r1, #9
	beq _0234CDE8
	cmp r1, #0xa
	beq _0234CE00
	b _0234CE20
_0234CDE8:
	ldr r0, _0234CE28 ; =ov02_0235AB70
	ldr r0, [r0]
	ldrh r0, [r0, #0xe4]
	bl CARD_LockRom
	mov r0, #0
	ldmia sp!, {r3, pc}
_0234CE00:
	ldr r0, _0234CE28 ; =ov02_0235AB70
	ldr r0, [r0]
	ldrh r0, [r0, #0xe4]
	bl CARD_UnlockRom
	mov r0, #0
	ldmia sp!, {r3, pc}
_0234CE18:
	mov r0, #4
	ldmia sp!, {r3, pc}
_0234CE20:
	mov r0, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234CE28: .word ov02_0235AB70
	arm_func_end UserProc

	arm_func_start CbRead
CbRead: ; 0x0234CE2C
	stmdb sp!, {lr}
	sub sp, sp, #0xc
	ldr ip, _0234CE68 ; =CbReadRom
	mov lr, r1
	str ip, [sp]
	mov ip, #1
	stmib sp, {r0, ip}
	ldr r0, [r0, #0x28]
	add r1, r2, r0
	mov r2, lr
	sub r0, ip, #2
	bl CARDi_ReadRom
	mov r0, #6
	add sp, sp, #0xc
	ldmia sp!, {pc}
	.align 2, 0
_0234CE68: .word CbReadRom
	arm_func_end CbRead

	arm_func_start CbReadRom
CbReadRom: ; 0x0234CE6C
	ldr ip, _0234CE78 ; =FS_NotifyArchiveAsyncEnd
	mov r1, #0
	bx ip
	.align 2, 0
_0234CE78: .word FS_NotifyArchiveAsyncEnd
	arm_func_end CbReadRom

	arm_func_start CbWrite
CbWrite: ; 0x0234CE7C
	mov r0, #1
	bx lr
	arm_func_end CbWrite

	arm_func_start Dwci_ArclReadEx
Dwci_ArclReadEx: ; 0x0234CE84
	stmdb sp!, {r4, r5, r6, r7, lr}
	sub sp, sp, #0x4c
	ldr r3, _0234CF70 ; =ov02_0235AB70
	mov r6, r0
	ldr r0, [r3]
	mov r5, r1
	ldr r0, [r0, #0x84]
	mov r4, r2
	bl Dwci_QuelPopBack
	add r0, sp, #4
	bl FS_InitFile
	add r0, sp, #4
	mov r1, r6
	bl FS_OpenFile
	cmp r0, #0
	bne _0234CEC8
	bl OS_Terminate
_0234CEC8:
	ldr r1, [sp, #0x2c]
	ldr r0, [sp, #0x28]
	mov r2, #2
	sub r7, r1, r0
	cmp r5, #0
	ldr r1, _0234CF74 ; =ov02_02354460
	mov r0, r6
	strne r7, [r5]
	bl CmpBack
	cmp r0, #0
	mvnne r6, #3
	moveq r6, r4
	mov r0, r7
	mov r1, r6
	bl DWCi_HEAPlAllocEx
	mov r1, r0
	add r0, sp, #4
	mov r2, r7
	str r1, [sp]
	bl FS_ReadFile
	add r0, sp, #4
	bl FS_CloseFile
	cmp r6, #0
	ldrgt r0, [sp]
	addgt sp, sp, #0x4c
	ldmgtia sp!, {r4, r5, r6, r7, pc}
	ldr r0, [sp]
	cmp r5, #0
	ldr r0, [r0]
	mov r1, r4
	mov r0, r0, lsr #8
	strne r0, [r5]
	bl DWCi_HEAPlAllocEx
	mov r4, r0
	ldr r0, [sp]
	mov r1, r4
	bl MI_UncompressLZ8
	add r0, sp, #0
	bl DWCi_HEAPlFree_
	mov r0, r4
	add sp, sp, #0x4c
	ldmia sp!, {r4, r5, r6, r7, pc}
	.align 2, 0
_0234CF70: .word ov02_0235AB70
_0234CF74: .word ov02_02354460
	arm_func_end Dwci_ArclReadEx

	arm_func_start Dwci_ArclRelease
Dwci_ArclRelease: ; 0x0234CF78
	stmdb sp!, {r0, r1, r2, r3}
	stmdb sp!, {r3, lr}
	add r0, sp, #8
	bl DWCi_HEAPlFree_
	ldr r0, _0234CFA8 ; =ov02_0235AB70
	ldr r1, [sp, #8]
	ldr r0, [r0]
	ldr r0, [r0, #0x84]
	bl Dwci_QuelPushBack
	ldmia sp!, {r3, lr}
	add sp, sp, #0x10
	bx lr
	.align 2, 0
_0234CFA8: .word ov02_0235AB70
	arm_func_end Dwci_ArclRelease

	arm_func_start CmpBack
CmpBack: ; 0x0234CFAC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r6, r1
	mov r7, r0
	mov r5, r2
	bl strlen
	mov r4, r0
	mov r0, r6
	bl strlen
	cmp r4, r5
	cmpge r0, r5
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	sub r1, r0, r5
	sub r3, r4, r5
	mov r2, r5
	add r0, r7, r3
	add r1, r6, r1
	bl memcmp
	cmp r0, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end CmpBack
