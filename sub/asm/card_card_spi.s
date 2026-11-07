	.include "asm/macros.inc"
	.include "asm/include/card_card_spi.inc"

	.text

	arm_func_start CARDi_CommandEnd
CARDi_CommandEnd: ; 0x0380272C
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r5, r0
	mov r4, r1
	adds r1, r5, r4
	beq _038027C4
	cmp r5, #0
	beq _0380274C
	bl OS_Sleep
_0380274C:
	cmp r4, #0
	beq _038027A0
	sub r7, r4, r5
	mov r4, #0
	mov r5, #1
	mov r6, #5
	b _03802780
_03802768:
	cmp r7, #5
	movlt r8, r7
	movge r8, r6
	mov r0, r8
	bl OS_Sleep
	sub r7, r7, r8
_03802780:
	bl CARDi_CommandReadStatus
	tst r0, #1
	moveq r0, r5
	movne r0, r4
	cmp r0, #0
	bne _038027A0
	cmp r7, #0
	bgt _03802768
_038027A0:
	bl CARDi_CommandReadStatus
	tst r0, #1
	moveq r0, #1
	movne r0, #0
	cmp r0, #0
	ldreq r0, _038027CC ; =cardi_common
	moveq r1, #4
	ldreq r0, [r0]
	streq r1, [r0]
_038027C4:
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_038027CC: .word cardi_common
	arm_func_end CARDi_CommandEnd

	arm_func_start CARDi_CommandReadStatus
CARDi_CommandReadStatus: ; 0x038027D0
	stmdb sp!, {r3, lr}
	ldr ip, _03802814 ; =_03809660
	mov lr, #2
	ldr r0, _03802818 ; =_0380720C
	ldr r3, _0380281C ; =CARDi_CommWriteCore
	mov r1, #0
	mov r2, #1
	str lr, [ip, #4]
	bl CARDi_CommArray
	ldr r3, _03802820 ; =CARDi_CommReadCore
	add r1, sp, #0
	mov r0, #0
	mov r2, #1
	bl CARDi_CommArray
	ldrb r0, [sp]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03802814: .word _03809660
_03802818: .word _0380720C
_0380281C: .word CARDi_CommWriteCore
_03802820: .word CARDi_CommReadCore
	arm_func_end CARDi_CommandReadStatus

	arm_func_start CARDi_WaitPrevCommand
CARDi_WaitPrevCommand: ; 0x03802824
	stmdb sp!, {r3, lr}
	mov r0, #0
	mov r1, #0x32
	bl CARDi_CommandEnd
	ldr r0, _0380285C ; =cardi_common
	ldr r1, [r0]
	ldr r0, [r1]
	cmp r0, #4
	moveq r0, #6
	streq r0, [r1]
	moveq r0, #0
	movne r0, #1
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_0380285C: .word cardi_common
	arm_func_end CARDi_WaitPrevCommand

	arm_func_start CARDi_CommArray
CARDi_CommArray: ; 0x03802860
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r5, _038028D8 ; =_03809664
	ldr r8, _038028DC ; =0x0000A040
	ldr r4, _038028E0 ; =0x040001A0
	stmib r5, {r0, r1}
	strh r8, [r4]
	mov r7, r2
	mov r6, r3
	mov r8, #0xa000
	b _038028B4
_03802888:
	ldr r0, [r5]
	subs r0, r0, #1
	str r0, [r5]
	streqh r8, [r4]
_03802898:
	ldrh r0, [r4]
	tst r0, #0x80
	bne _03802898
	mov r0, r5
	mov lr, pc
	bx r6
_038028B0:
	sub r7, r7, #1
_038028B4:
	cmp r7, #0
	bne _03802888
	ldr r0, [r5]
	cmp r0, #0
	ldreq r0, _038028E0 ; =0x040001A0
	moveq r1, #0
	streqh r1, [r0]
	ldmia sp!, {r4, r5, r6, r7, r8, lr}
	bx lr
	.align 2, 0
_038028D8: .word _03809664
_038028DC: .word 0x0000A040
_038028E0: .word 0x040001A0
	arm_func_end CARDi_CommArray

	arm_func_start CARDi_CommReadCore
CARDi_CommReadCore: ; 0x038028E4
	ldr r1, _03802920 ; =0x040001A2
	mov r2, #0
	strh r2, [r1]
	sub r2, r1, #2
_038028F4:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _038028F4
	ldr r2, _03802920 ; =0x040001A2
	ldr r1, [r0, #8]
	ldrh r2, [r2]
	strb r2, [r1]
	ldr r1, [r0, #8]
	add r1, r1, #1
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_03802920: .word 0x040001A2
	arm_func_end CARDi_CommReadCore

	arm_func_start CARDi_CommWriteCore
CARDi_CommWriteCore: ; 0x03802924
	stmdb sp!, {r3}
	sub sp, sp, #4
	ldr r1, [r0, #4]
	ldr r2, _03802970 ; =0x040001A2
	ldrb r1, [r1]
	strh r1, [r2]
	ldr r1, [r0, #4]
	add r1, r1, #1
	str r1, [r0, #4]
	sub r1, r2, #2
_0380294C:
	ldrh r0, [r1]
	tst r0, #0x80
	bne _0380294C
	ldr r0, _03802970 ; =0x040001A2
	ldrh r0, [r0]
	strh r0, [sp]
	add sp, sp, #4
	ldmia sp!, {r3}
	bx lr
	.align 2, 0
_03802970: .word 0x040001A2
	arm_func_end CARDi_CommWriteCore

	arm_func_start CARDi_CommVerifyCore
CARDi_CommVerifyCore: ; 0x03802974
	ldr r1, _038029D4 ; =0x040001A2
	mov r2, #0
	strh r2, [r1]
	sub r2, r1, #2
_03802984:
	ldrh r1, [r2]
	tst r1, #0x80
	bne _03802984
	ldr r2, _038029D4 ; =0x040001A2
	ldr r1, [r0, #4]
	ldrh r2, [r2]
	ldrb r1, [r1]
	and r2, r2, #0xff
	cmp r2, r1
	beq _038029C4
	mov r1, #0
	str r1, [r0, #0xc]
	ldr r1, [r0]
	cmp r1, #1
	movhi r1, #1
	strhi r1, [r0]
_038029C4:
	ldr r1, [r0, #4]
	add r1, r1, #1
	str r1, [r0, #4]
	bx lr
	.align 2, 0
_038029D4: .word 0x040001A2
	arm_func_end CARDi_CommVerifyCore

	arm_func_start CARDi_WriteEnable
CARDi_WriteEnable: ; 0x038029D8
	stmdb sp!, {r3, lr}
	ldr ip, _03802A00 ; =_03809660
	mov r2, #1
	ldr r0, _03802A04 ; =_03807204
	ldr r3, _03802A08 ; =CARDi_CommWriteCore
	mov r1, #0
	str r2, [ip, #4]
	bl CARDi_CommArray
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03802A00: .word _03809660
_03802A04: .word _03807204
_03802A08: .word CARDi_CommWriteCore
	arm_func_end CARDi_WriteEnable

	arm_func_start CARDi_SendSpiAddressingCommand
CARDi_SendSpiAddressingCommand: ; 0x03802A0C
	stmdb sp!, {r3, lr}
	ldr r2, _03802AA4 ; =cardi_common
	ldr r2, [r2]
	ldr r2, [r2, #0x28]
	cmp r2, #1
	beq _03802A38
	cmp r2, #2
	beq _03802A54
	cmp r2, #3
	beq _03802A6C
	b _03802A88
_03802A38:
	mov r3, r0, lsr #5
	and r3, r3, #8
	mov ip, r0, lsl #0x18
	orr r0, r1, r3
	orr r0, r0, ip, lsr #16
	str r0, [sp]
	b _03802A88
_03802A54:
	and r3, r0, #0xff00
	mov ip, r0, lsl #0x18
	orr r0, r1, r3
	orr r0, r0, ip, lsr #8
	str r0, [sp]
	b _03802A88
_03802A6C:
	mov r3, r0, lsr #8
	and r3, r3, #0xff00
	and ip, r0, #0xff00
	orr r1, r1, r3
	orr r1, r1, ip, lsl #8
	orr r0, r1, r0, lsl #24
	str r0, [sp]
_03802A88:
	ldr r3, _03802AA8 ; =CARDi_CommWriteCore
	add r0, sp, #0
	add r2, r2, #1
	mov r1, #0
	bl CARDi_CommArray
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_03802AA4: .word cardi_common
_03802AA8: .word CARDi_CommWriteCore
	arm_func_end CARDi_SendSpiAddressingCommand

	arm_func_start CARDi_InitStatusRegister
CARDi_InitStatusRegister: ; 0x03802AAC
	stmdb sp!, {r4, lr}
	ldr r0, _03802AFC ; =cardi_common
	ldr r0, [r0]
	ldrb r4, [r0, #0x54]
	cmp r4, #0xff
	beq _03802AF4
	ldr r0, _03802B00 ; =_03809660
	ldr r0, [r0]
	cmp r0, #0
	bne _03802AF4
	bl CARDi_CommandReadStatus
	cmp r4, r0
	beq _03802AE8
	mov r0, r4
	bl CARDi_SetWriteProtectCore
_03802AE8:
	ldr r0, _03802B00 ; =_03809660
	mov r1, #1
	str r1, [r0]
_03802AF4:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03802AFC: .word cardi_common
_03802B00: .word _03809660
	arm_func_end CARDi_InitStatusRegister

	arm_func_start CARDi_ReadBackupCore
CARDi_ReadBackupCore: ; 0x03802B04
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802B5C
	ldr r0, _03802B64 ; =cardi_common
	ldr r2, _03802B68 ; =_03809660
	ldr r1, [r0]
	mov r0, r6
	ldr r3, [r1, #0x28]
	mov r1, #3
	add r3, r3, #1
	add r3, r3, r4
	str r3, [r2, #4]
	bl CARDi_SendSpiAddressingCommand
	ldr r3, _03802B6C ; =CARDi_CommReadCore
	mov r1, r5
	mov r2, r4
	mov r0, #0
	bl CARDi_CommArray
_03802B5C:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	.align 2, 0
_03802B64: .word cardi_common
_03802B68: .word _03809660
_03802B6C: .word CARDi_CommReadCore
	arm_func_end CARDi_ReadBackupCore

	arm_func_start CARDi_ProgramBackupCore
CARDi_ProgramBackupCore: ; 0x03802B70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	mov r8, r2
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802C14
	ldr r0, _03802C1C ; =cardi_common
	ldr fp, _03802C20 ; =_03809660
	ldr r5, [r0]
	ldr r6, [r5, #0x24]
	sub r4, r6, #1
	b _03802C0C
_03802BA4:
	and r0, sl, r4
	sub r7, r6, r0
	cmp r7, r8
	movhi r7, r8
	bl CARDi_WriteEnable
	ldr r1, [r5, #0x28]
	mov r0, sl
	add r1, r1, #1
	add r1, r1, r7
	str r1, [fp, #4]
	mov r1, #2
	bl CARDi_SendSpiAddressingCommand
	ldr r3, _03802C24 ; =CARDi_CommWriteCore
	mov r0, sb
	mov r1, #0
	mov r2, r7
	bl CARDi_CommArray
	ldr r0, [r5, #0x2c]
	mov r1, #0
	bl CARDi_CommandEnd
	ldr r0, [r5]
	cmp r0, #0
	bne _03802C14
	add sb, sb, r7
	add sl, sl, r7
	sub r8, r8, r7
_03802C0C:
	cmp r8, #0
	bne _03802BA4
_03802C14:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03802C1C: .word cardi_common
_03802C20: .word _03809660
_03802C24: .word CARDi_CommWriteCore
	arm_func_end CARDi_ProgramBackupCore

	arm_func_start CARDi_WriteBackupCore
CARDi_WriteBackupCore: ; 0x03802C28
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov sl, r0
	mov sb, r1
	mov r8, r2
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802CCC
	ldr r0, _03802CD4 ; =cardi_common
	ldr fp, _03802CD8 ; =_03809660
	ldr r5, [r0]
	ldr r6, [r5, #0x24]
	sub r4, r6, #1
	b _03802CC4
_03802C5C:
	and r0, sl, r4
	sub r7, r6, r0
	cmp r7, r8
	movhi r7, r8
	bl CARDi_WriteEnable
	ldr r1, [r5, #0x28]
	mov r0, sl
	add r1, r1, #1
	add r1, r1, r7
	str r1, [fp, #4]
	mov r1, #0xa
	bl CARDi_SendSpiAddressingCommand
	ldr r3, _03802CDC ; =CARDi_CommWriteCore
	mov r0, sb
	mov r1, #0
	mov r2, r7
	bl CARDi_CommArray
	ldr r0, [r5, #0x30]
	ldr r1, [r5, #0x34]
	bl CARDi_CommandEnd
	ldr r0, [r5]
	cmp r0, #0
	bne _03802CCC
	add sb, sb, r7
	add sl, sl, r7
	sub r8, r8, r7
_03802CC4:
	cmp r8, #0
	bne _03802C5C
_03802CCC:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03802CD4: .word cardi_common
_03802CD8: .word _03809660
_03802CDC: .word CARDi_CommWriteCore
	arm_func_end CARDi_WriteBackupCore

	arm_func_start CARDi_VerifyBackupCore
CARDi_VerifyBackupCore: ; 0x03802CE0
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802D5C
	ldr r0, _03802D64 ; =cardi_common
	ldr r2, _03802D68 ; =_03809660
	ldr r4, [r0]
	mov r0, #1
	str r0, [r2, #0x10]
	ldr r1, [r4, #0x28]
	mov r0, r7
	add r1, r1, #1
	add r3, r1, r5
	mov r1, #3
	str r3, [r2, #4]
	bl CARDi_SendSpiAddressingCommand
	ldr r3, _03802D6C ; =CARDi_CommVerifyCore
	mov r0, r6
	mov r2, r5
	mov r1, #0
	bl CARDi_CommArray
	ldr r0, [r4]
	cmp r0, #0
	ldreq r0, _03802D68 ; =_03809660
	ldreq r0, [r0, #0x10]
	cmpeq r0, #0
	moveq r0, #1
	streq r0, [r4]
_03802D5C:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_03802D64: .word cardi_common
_03802D68: .word _03809660
_03802D6C: .word CARDi_CommVerifyCore
	arm_func_end CARDi_VerifyBackupCore

	arm_func_start CARDi_EraseBackupSectorCore
CARDi_EraseBackupSectorCore: ; 0x03802D70
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _03802E04 ; =cardi_common
	mov r7, r0
	ldr r4, [r2]
	mov r6, r1
	ldr r5, [r4, #0x1c]
	orr r0, r7, r6
	sub r1, r5, #1
	tst r1, r0
	movne r0, #2
	strne r0, [r4]
	bne _03802DFC
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802DFC
	ldr r8, _03802E08 ; =_03809660
	mov sb, #0xd8
	b _03802DF4
_03802DB8:
	bl CARDi_WriteEnable
	ldr r1, [r4, #0x28]
	mov r0, r7
	add r1, r1, #1
	str r1, [r8, #4]
	mov r1, sb
	bl CARDi_SendSpiAddressingCommand
	ldr r0, [r4, #0x40]
	ldr r1, [r4, #0x44]
	bl CARDi_CommandEnd
	ldr r0, [r4]
	cmp r0, #0
	bne _03802DFC
	add r7, r7, r5
	sub r6, r6, r5
_03802DF4:
	cmp r6, #0
	bne _03802DB8
_03802DFC:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03802E04: .word cardi_common
_03802E08: .word _03809660
	arm_func_end CARDi_EraseBackupSectorCore

	arm_func_start CARDi_EraseBackupSubSectorCore
CARDi_EraseBackupSubSectorCore: ; 0x03802E0C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	ldr r2, _03802EA0 ; =cardi_common
	mov r7, r0
	ldr r4, [r2]
	mov r6, r1
	ldr r5, [r4, #0x20]
	orr r0, r7, r6
	sub r1, r5, #1
	tst r1, r0
	movne r0, #2
	strne r0, [r4]
	bne _03802E98
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802E98
	ldr r8, _03802EA4 ; =_03809660
	mov sb, #0x20
	b _03802E90
_03802E54:
	bl CARDi_WriteEnable
	ldr r1, [r4, #0x28]
	mov r0, r7
	add r1, r1, #1
	str r1, [r8, #4]
	mov r1, sb
	bl CARDi_SendSpiAddressingCommand
	ldr r0, [r4, #0x48]
	ldr r1, [r4, #0x4c]
	bl CARDi_CommandEnd
	ldr r0, [r4]
	cmp r0, #0
	bne _03802E98
	add r7, r7, r5
	sub r6, r6, r5
_03802E90:
	cmp r6, #0
	bne _03802E54
_03802E98:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	bx lr
	.align 2, 0
_03802EA0: .word cardi_common
_03802EA4: .word _03809660
	arm_func_end CARDi_EraseBackupSubSectorCore

	arm_func_start CARDi_EraseChipCore
CARDi_EraseChipCore: ; 0x03802EA8
	stmdb sp!, {r4, lr}
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802EEC
	ldr r0, _03802EF4 ; =cardi_common
	ldr r4, [r0]
	bl CARDi_WriteEnable
	ldr r1, _03802EF8 ; =_03809660
	mov r2, #1
	ldr r0, _03802EFC ; =_03807208
	ldr r3, _03802F00 ; =CARDi_CommWriteCore
	str r2, [r1, #4]
	mov r1, #0
	bl CARDi_CommArray
	ldr r0, [r4, #0x38]
	ldr r1, [r4, #0x3c]
	bl CARDi_CommandEnd
_03802EEC:
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03802EF4: .word cardi_common
_03802EF8: .word _03809660
_03802EFC: .word _03807208
_03802F00: .word CARDi_CommWriteCore
	arm_func_end CARDi_EraseChipCore

	arm_func_start CARDi_SetWriteProtectCore
CARDi_SetWriteProtectCore: ; 0x03802F04
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	mov r4, r0
	bl CARDi_WaitPrevCommand
	cmp r0, #0
	beq _03802F88
	ldr r0, _03802F90 ; =cardi_common
	strb r4, [sp, #1]
	mov r1, #1
	ldr sb, [r0]
	ldr r5, _03802F94 ; =CARDi_CommWriteCore
	ldr r4, _03802F98 ; =_03809660
	strb r1, [sp]
	mov sl, #0xa
	add r7, sp, #0
	mov r8, #2
	mov r6, #0
	mov fp, #5
_03802F48:
	bl CARDi_WriteEnable
	mov r0, r7
	str r8, [r4, #4]
	mov r1, r6
	mov r2, r8
	mov r3, r5
	bl CARDi_CommArray
	mov r0, fp
	mov r1, #0
	bl CARDi_CommandEnd
	ldr r0, [sb]
	cmp r0, #4
	bne _03802F88
	sub sl, sl, #1
	cmp sl, #0
	bgt _03802F48
_03802F88:
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	bx lr
	.align 2, 0
_03802F90: .word cardi_common
_03802F94: .word CARDi_CommWriteCore
_03802F98: .word _03809660
	arm_func_end CARDi_SetWriteProtectCore
