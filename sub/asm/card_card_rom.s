	.include "asm/macros.inc"
	.include "asm/include/card_card_rom.inc"

	.text

	arm_func_start CARDi_SetRomOp
CARDi_SetRomOp: ; 0x03802F9C
	ldr r3, _03802FF4 ; =0x040001A4
_03802FA0:
	ldr r2, [r3]
	tst r2, #0x80000000
	bne _03802FA0
	ldr r3, _03802FF8 ; =0x040001A1
	mov r2, #0xc0
	strb r2, [r3]
	mov r2, r0, lsr #0x18
	strb r2, [r3, #7]
	mov r2, r0, lsr #0x10
	strb r2, [r3, #8]
	mov r2, r0, lsr #8
	strb r2, [r3, #9]
	strb r0, [r3, #0xa]
	mov r0, r1, lsr #0x18
	strb r0, [r3, #0xb]
	mov r0, r1, lsr #0x10
	strb r0, [r3, #0xc]
	mov r0, r1, lsr #8
	strb r0, [r3, #0xd]
	strb r1, [r3, #0xe]
	bx lr
	.align 2, 0
_03802FF4: .word 0x040001A4
_03802FF8: .word 0x040001A1
	arm_func_end CARDi_SetRomOp

	arm_func_start CARDi_ReadEnd
CARDi_ReadEnd: ; 0x03802FFC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r4, _0380306C ; =cardi_common
	mov r1, #0
	ldr r0, [r4]
	str r1, [r0]
	ldr r7, [r4, #0x3c]
	ldr r6, [r4, #0x40]
	bl OS_DisableInterrupts
	ldr r1, [r4, #0xfc]
	mov r5, r0
	bic r0, r1, #0x4c
	str r0, [r4, #0xfc]
	add r0, r4, #0xf4
	bl OS_WakeupThread
	ldr r0, [r4, #0xfc]
	tst r0, #0x10
	beq _03803048
	add r0, r4, #0x48
	bl OS_WakeupThreadDirect
_03803048:
	mov r0, r5
	bl OS_RestoreInterrupts
	cmp r7, #0
	beq _03803064
	mov r0, r6
	mov lr, pc
	bx r7
_03803064:
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	.align 2, 0
_0380306C: .word cardi_common
	arm_func_end CARDi_ReadEnd

	arm_func_start CARDi_GetRomFlag
CARDi_GetRomFlag: ; 0x03803070
	ldr r1, _0380308C ; =_03807560
	ldr r1, [r1]
	ldr r1, [r1, #0x60]
	bic r1, r1, #0x7000000
	orr r0, r1, r0
	orr r0, r0, #0xa0000000
	bx lr
	.align 2, 0
_0380308C: .word _03807560
	arm_func_end CARDi_GetRomFlag

	arm_func_start sub_03803090
sub_03803090: ; 0x03803090
	bx lr
	arm_func_end sub_03803090

	arm_func_start CARDi_ReadRomIDCore
CARDi_ReadRomIDCore: ; 0x03803094
	stmdb sp!, {r3, lr}
	mov r0, #0xb8000000
	mov r1, #0
	bl CARDi_SetRomOp
	mov r0, #0x7000000
	bl CARDi_GetRomFlag
	mov r1, #0x2000
	rsb r1, r1, #0
	ldr r2, _038030DC ; =0x040001A4
	and r0, r0, r1
	str r0, [r2]
_038030C0:
	ldr r0, [r2]
	tst r0, #0x800000
	beq _038030C0
	ldr r0, _038030E0 ; =0x04100010
	ldr r0, [r0]
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038030DC: .word 0x040001A4
_038030E0: .word 0x04100010
	arm_func_end CARDi_ReadRomIDCore

	arm_func_start CARDi_ReadRomID
CARDi_ReadRomID: ; 0x038030E4
	stmdb sp!, {r4, lr}
	ldr r0, _03803110 ; =cardi_common
	mov r1, #0
	mov r2, r1
	bl CARDi_WaitTask
	bl CARDi_ReadRomIDCore
	mov r4, r0
	bl CARDi_ReadEnd
	mov r0, r4
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_03803110: .word cardi_common
	arm_func_end CARDi_ReadRomID

	arm_func_start CARDi_WaitTask
CARDi_WaitTask: ; 0x03803114
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	mov r6, r1
	mov r5, r2
	bl OS_DisableInterrupts
	mov r4, r0
	b _03803138
_03803130:
	add r0, r7, #0xf4
	bl OS_SleepThread
_03803138:
	ldr r0, [r7, #0xfc]
	tst r0, #4
	bne _03803130
	ldr r1, [r7, #0xfc]
	mov r0, r4
	orr r1, r1, #4
	str r1, [r7, #0xfc]
	str r6, [r7, #0x3c]
	str r5, [r7, #0x40]
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, lr}
	bx lr
	arm_func_end CARDi_WaitTask

	arm_func_start CARD_Init
CARD_Init: ; 0x03803168
	stmdb sp!, {r3, lr}
	ldr ip, _038031C8 ; =cardi_common
	ldr r0, [ip, #0xfc]
	cmp r0, #0
	bne _038031C0
	ldr r0, _038031CC ; =_03809680
	mov r2, #0
	sub r1, r2, #1
	mov r3, #1
	str r3, [ip, #0xfc]
	str r2, [ip, #0x28]
	str r2, [ip, #0x24]
	str r2, [ip, #0x20]
	str r1, [ip, #0x2c]
	str r2, [ip, #0x3c]
	str r2, [ip, #0x40]
	str r2, [r0]
	bl CARDi_InitCommon
	ldr r1, _038031D0 ; =sub_03803090
	ldr r0, _038031CC ; =_03809680
	str r1, [r0, #0x20]
	bl CARD_InitPulledOutCallback
_038031C0:
	ldmia sp!, {r3, lr}
	bx lr
	.align 2, 0
_038031C8: .word cardi_common
_038031CC: .word _03809680
_038031D0: .word sub_03803090
	arm_func_end CARD_Init
