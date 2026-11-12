	.include "asm/macros.inc"
	.include "overlay_02_input.inc"

	.text

	arm_func_start Dwci_IptlInit
Dwci_IptlInit: ; 0x0234E858
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	mov r0, #0x3a
	mov r1, #4
	bl DWCi_HEAPlAllocEx
	ldr r1, _0234E8D0 ; =ov02_0235AB8C
	str r0, [r1, #4]
	add r0, sp, #0
	bl TP_GetUserInfo
	cmp r0, #0
	bne _0234E888
	bl OS_Terminate
_0234E888:
	add r0, sp, #0
	bl TP_SetCalibrateParam
	ldr r1, _0234E8D0 ; =ov02_0235AB8C
	mov r0, #0
	ldr r2, [r1, #4]
	mov r1, #4
	mov r3, #5
	bl TP_RequestAutoSamplingStartAsync
	mov r0, #2
	bl TP_WaitBusy
	mov r0, #2
	bl TP_CheckError
	cmp r0, #0
	beq _0234E8C4
	bl OS_Terminate
_0234E8C4:
	bl Dwci_IptlRead
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234E8D0: .word ov02_0235AB8C
	arm_func_end Dwci_IptlInit

	arm_func_start Dwci_IptlEnd
Dwci_IptlEnd: ; 0x0234E8D4
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, #4
	mov r4, r5
_0234E8E0:
	bl TP_RequestAutoSamplingStopAsync
	mov r0, r5
	bl TP_WaitBusy
	mov r0, r4
	bl TP_CheckError
	cmp r0, #0
	bne _0234E8E0
	ldr r0, _0234E908 ; =ov02_0235AB90
	bl DWCi_HEAPlFree_
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_0234E908: .word ov02_0235AB90
	arm_func_end Dwci_IptlEnd

	arm_func_start Dwci_IptlRead
Dwci_IptlRead: ; 0x0234E90C
	stmdb sp!, {r3, lr}
	bl Input_ReadKey
	bl Input_ReadTouch
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_IptlRead

	arm_func_start Input_ReadKey
Input_ReadKey: ; 0x0234E91C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r1, _0234EA0C ; =0x04000130
	ldr r0, _0234EA10 ; =0x027FFFA8
	ldrh r2, [r1]
	ldrh r1, [r0]
	ldr r4, _0234EA14 ; =ov02_0235AB8C
	ldr r0, _0234EA18 ; =0x00002FFF
	orr r1, r2, r1
	eor r1, r1, r0
	and r0, r1, r0
	ldr r5, [r4, #4]
	mov r0, r0, lsl #0x10
	ldrh r1, [r5, #0x30]
	mov ip, r0, lsr #0x10
	ldr r3, _0234EA1C ; =ov02_0235AB94
	eor r1, r1, r0, lsr #16
	and r1, r1, r0, lsr #16
	strh r1, [r5, #0x32]
	ldrh r5, [r5, #0x30]
	ldr r1, [r4, #4]
	mov r2, #0
	eor r0, r5, r0, lsr #16
	and r0, r5, r0
	strh r0, [r1, #0x36]
	ldr r0, [r4, #4]
	mov r5, #0x28
	strh ip, [r0, #0x30]
	ldr r1, [r4, #4]
	ldrh r0, [r1, #0x32]
	strh r0, [r1, #0x34]
	mov r0, r2
	mov r1, #1
_0234E99C:
	mov r6, r1, lsl r2
	mov lr, r6, lsl #0x10
	tst ip, lr, lsr #16
	streqb r0, [r3]
	beq _0234E9F8
	ldrb r6, [r3]
	add r7, r6, #1
	and r6, r7, #0xff
	strb r7, [r3]
	cmp r6, #0x28
	bne _0234E9DC
	ldr r7, [r4, #4]
	ldrh r6, [r7, #0x34]
	orr r6, r6, lr, lsr #16
	strh r6, [r7, #0x34]
	b _0234E9F8
_0234E9DC:
	cmp r6, #0x2f
	bne _0234E9F8
	ldr r7, [r4, #4]
	ldrh r6, [r7, #0x34]
	orr r6, r6, lr, lsr #16
	strh r6, [r7, #0x34]
	strb r5, [r3]
_0234E9F8:
	add r2, r2, #1
	cmp r2, #0xe
	add r3, r3, #1
	blt _0234E99C
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_0234EA0C: .word 0x04000130
_0234EA10: .word 0x027FFFA8
_0234EA14: .word ov02_0235AB8C
_0234EA18: .word 0x00002FFF
_0234EA1C: .word ov02_0235AB94
	arm_func_end Input_ReadKey

	arm_func_start Input_ReadTouch
Input_ReadTouch: ; 0x0234EA20
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	ldr r0, _0234EBB8 ; =ov02_0235AB8C
	mov r5, #0
	ldr r0, [r0, #4]
	ldrb r0, [r0, #0x38]
	mov r0, r0, lsl #0x1f
	movs r0, r0, lsr #0x1f
	movne r6, #1
	moveq r6, #0
	bl TP_GetLatestIndexInAuto
	ldr r7, _0234EBB8 ; =ov02_0235AB8C
	mov r4, r5
	ldr r3, [r7, #4]
	mov r8, #5
	ldrh r2, [r3, #0x28]
	ldrh r1, [r3, #0x2a]
	strh r2, [r3, #0x2c]
	strh r1, [r3, #0x2e]
_0234EA6C:
	ldr r1, [r7, #4]
	add r1, r1, r0, lsl #3
	ldrh r2, [r1, #4]
	cmp r2, #1
	ldreqh r2, [r1, #6]
	cmpeq r2, #0
	bne _0234EAB0
	add r0, sp, #0
	mov r5, #1
	bl TP_GetCalibratedPoint
	ldr r1, _0234EBB8 ; =ov02_0235AB8C
	ldrh r0, [sp]
	ldr r2, [r1, #4]
	ldrh r1, [sp, #2]
	add r2, r2, #0x28
	bl Dwci_InputCoord
	b _0234EAC8
_0234EAB0:
	mov r1, r8
	add r4, r4, #1
	add r0, r0, #4
	bl FX_ModS32
	cmp r4, #4
	blt _0234EA6C
_0234EAC8:
	ldr r0, _0234EBB8 ; =ov02_0235AB8C
	eor r7, r5, r6
	ldr r4, [r0, #4]
	and r1, r5, r7
	ldrb r3, [r4, #0x38]
	and r2, r1, #0xff
	and r1, r6, r7
	bic r3, r3, #2
	mov r2, r2, lsl #0x1f
	orr r2, r3, r2, lsr #30
	strb r2, [r4, #0x38]
	ldr r4, [r0, #4]
	and r1, r1, #0xff
	ldrb r3, [r4, #0x38]
	mov r2, r1, lsl #0x1f
	cmp r5, #0
	bic r3, r3, #8
	orr r2, r3, r2, lsr #28
	strb r2, [r4, #0x38]
	ldr r3, [r0, #4]
	and r1, r5, #1
	ldrb r2, [r3, #0x38]
	addeq sp, sp, #8
	bic r2, r2, #1
	orr r1, r2, r1
	strb r1, [r3, #0x38]
	ldr r3, [r0, #4]
	ldrb r2, [r3, #0x38]
	mov r1, r2, lsl #0x1e
	mov r1, r1, lsr #0x1f
	bic r2, r2, #4
	mov r1, r1, lsl #0x1f
	orr r1, r2, r1, lsr #29
	strb r1, [r3, #0x38]
	moveq r1, #0
	streqb r1, [r0, #1]
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldrb r1, [r0, #1]
	add r2, r1, #1
	and r1, r2, #0xff
	strb r2, [r0, #1]
	cmp r1, #0x28
	bne _0234EB8C
	ldr r1, [r0, #4]
	add sp, sp, #8
	ldrb r0, [r1, #0x38]
	orr r0, r0, #4
	strb r0, [r1, #0x38]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_0234EB8C:
	cmp r1, #0x2f
	addne sp, sp, #8
	ldmneia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r3, [r0, #4]
	mov r1, #0x28
	ldrb r2, [r3, #0x38]
	orr r2, r2, #4
	strb r2, [r3, #0x38]
	strb r1, [r0, #1]
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_0234EBB8: .word ov02_0235AB8C
	arm_func_end Input_ReadTouch

	arm_func_start Dwci_IptlCheckTrigger
Dwci_IptlCheckTrigger: ; 0x0234EBBC
	ldr r1, _0234EBF4 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EBF8 ; =ov02_0235AB8C
	ldr r1, [r1, #4]
	ldrh r1, [r1, #0x32]
	and r1, r0, r1
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_0234EBF4: .word 0x027FFFA8
_0234EBF8: .word ov02_0235AB8C
	arm_func_end Dwci_IptlCheckTrigger

	arm_func_start Dwci_IptlCheckRepeat
Dwci_IptlCheckRepeat: ; 0x0234EBFC
	ldr r1, _0234EC34 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EC38 ; =ov02_0235AB8C
	ldr r1, [r1, #4]
	ldrh r1, [r1, #0x34]
	and r1, r0, r1
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_0234EC34: .word 0x027FFFA8
_0234EC38: .word ov02_0235AB8C
	arm_func_end Dwci_IptlCheckRepeat

	arm_func_start Dwci_IptlCheckRelease
Dwci_IptlCheckRelease: ; 0x0234EC3C
	ldr r1, _0234EC74 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EC78 ; =ov02_0235AB8C
	ldr r1, [r1, #4]
	ldrh r1, [r1, #0x36]
	and r1, r0, r1
	cmp r0, r1
	moveq r0, #1
	movne r0, #0
	bx lr
	.align 2, 0
_0234EC74: .word 0x027FFFA8
_0234EC78: .word ov02_0235AB8C
	arm_func_end Dwci_IptlCheckRelease

	arm_func_start Dwci_TPlCheck
Dwci_TPlCheck: ; 0x0234EC7C
	ldr r1, _0234ECFC ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234ED00 ; =ov02_0235AB8C
	ldr r3, [r1, #4]
	ldrb r1, [r3, #0x38]
	mov r1, r1, lsl #0x1f
	movs r1, r1, lsr #0x1f
	moveq r0, #0
	bxeq lr
	ldrh r2, [r3, #0x28]
	ldrh r1, [r0]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r1, [r0, #4]
	cmp r1, r2
	movlo r0, #0
	bxlo lr
	ldrh r2, [r3, #0x2a]
	ldrh r1, [r0, #2]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r0, [r0, #6]
	cmp r0, r2
	movhs r0, #1
	movlo r0, #0
	bx lr
	.align 2, 0
_0234ECFC: .word 0x027FFFA8
_0234ED00: .word ov02_0235AB8C
	arm_func_end Dwci_TPlCheck

	arm_func_start Dwci_TPlCheckTrigger
Dwci_TPlCheckTrigger: ; 0x0234ED04
	ldr r1, _0234ED84 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234ED88 ; =ov02_0235AB8C
	ldr r3, [r1, #4]
	ldrb r1, [r3, #0x38]
	mov r1, r1, lsl #0x1e
	movs r1, r1, lsr #0x1f
	moveq r0, #0
	bxeq lr
	ldrh r2, [r3, #0x28]
	ldrh r1, [r0]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r1, [r0, #4]
	cmp r1, r2
	movlo r0, #0
	bxlo lr
	ldrh r2, [r3, #0x2a]
	ldrh r1, [r0, #2]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r0, [r0, #6]
	cmp r0, r2
	movhs r0, #1
	movlo r0, #0
	bx lr
	.align 2, 0
_0234ED84: .word 0x027FFFA8
_0234ED88: .word ov02_0235AB8C
	arm_func_end Dwci_TPlCheckTrigger

	arm_func_start Dwci_TPlCheckRepeat
Dwci_TPlCheckRepeat: ; 0x0234ED8C
	ldr r1, _0234EE0C ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EE10 ; =ov02_0235AB8C
	ldr r3, [r1, #4]
	ldrb r1, [r3, #0x38]
	mov r1, r1, lsl #0x1d
	movs r1, r1, lsr #0x1f
	moveq r0, #0
	bxeq lr
	ldrh r2, [r3, #0x28]
	ldrh r1, [r0]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r1, [r0, #4]
	cmp r1, r2
	movlo r0, #0
	bxlo lr
	ldrh r2, [r3, #0x2a]
	ldrh r1, [r0, #2]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r0, [r0, #6]
	cmp r0, r2
	movhs r0, #1
	movlo r0, #0
	bx lr
	.align 2, 0
_0234EE0C: .word 0x027FFFA8
_0234EE10: .word ov02_0235AB8C
	arm_func_end Dwci_TPlCheckRepeat

	arm_func_start Dwci_TPlCheckRelease
Dwci_TPlCheckRelease: ; 0x0234EE14
	ldr r1, _0234EE94 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EE98 ; =ov02_0235AB8C
	ldr r3, [r1, #4]
	ldrb r1, [r3, #0x38]
	mov r1, r1, lsl #0x1c
	movs r1, r1, lsr #0x1f
	moveq r0, #0
	bxeq lr
	ldrh r2, [r3, #0x28]
	ldrh r1, [r0]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r1, [r0, #4]
	cmp r1, r2
	movlo r0, #0
	bxlo lr
	ldrh r2, [r3, #0x2a]
	ldrh r1, [r0, #2]
	cmp r1, r2
	movhi r0, #0
	bxhi lr
	ldrh r0, [r0, #6]
	cmp r0, r2
	movhs r0, #1
	movlo r0, #0
	bx lr
	.align 2, 0
_0234EE94: .word 0x027FFFA8
_0234EE98: .word ov02_0235AB8C
	arm_func_end Dwci_TPlCheckRelease

	arm_func_start Dwci_TPlCheckATrigger
Dwci_TPlCheckATrigger: ; 0x0234EE9C
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	ldr r1, _0234EF00 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	addne sp, sp, #8
	movne r0, #0
	ldmneia sp!, {r3, pc}
	ldrh r1, [r0]
	strh r1, [sp]
	ldrh r1, [r0, #2]
	strh r1, [sp, #2]
	ldrh r2, [r0]
	ldrh r1, [r0, #4]
	add r1, r2, r1
	strh r1, [sp, #4]
	ldrh r2, [r0, #2]
	ldrh r1, [r0, #6]
	add r0, sp, #0
	add r1, r2, r1
	strh r1, [sp, #6]
	bl Dwci_TPlCheckTrigger
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234EF00: .word 0x027FFFA8
	arm_func_end Dwci_TPlCheckATrigger

	arm_func_start Dwci_TPlGet
Dwci_TPlGet: ; 0x0234EF04
	ldr r1, _0234EF64 ; =0x027FFFA8
	ldrh r1, [r1]
	and r1, r1, #0x8000
	movs r1, r1, asr #0xf
	movne r0, #0
	bxne lr
	ldr r1, _0234EF68 ; =ov02_0235AB8C
	ldr r3, [r1, #4]
	ldrb r1, [r3, #0x38]
	mov r1, r1, lsl #0x1f
	movs r1, r1, lsr #0x1f
	bne _0234EF4C
	ldrh r2, [r3, #0x2c]
	ldrh r1, [r3, #0x2e]
	strh r2, [r0]
	strh r1, [r0, #2]
	mov r0, #0
	bx lr
_0234EF4C:
	ldrh r2, [r3, #0x28]
	ldrh r1, [r3, #0x2a]
	strh r2, [r0]
	strh r1, [r0, #2]
	mov r0, #1
	bx lr
	.align 2, 0
_0234EF64: .word 0x027FFFA8
_0234EF68: .word ov02_0235AB8C
	arm_func_end Dwci_TPlGet

	arm_func_start Dwci_IptlCheckFold
Dwci_IptlCheckFold: ; 0x0234EF6C
	stmdb sp!, {r3, lr}
	ldr r0, _0234EFE0 ; =ov02_0235AB8C
	ldrb r0, [r0]
	cmp r0, #0
	ldr r0, _0234EFE4 ; =0x027FFFA8
	beq _0234EFB4
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	ldmneia sp!, {r3, pc}
	mov r0, #1
	bl PM_SetLCDPower
	cmp r0, #0
	ldmeqia sp!, {r3, pc}
	ldr r0, _0234EFE0 ; =ov02_0235AB8C
	mov r1, #0
	strb r1, [r0]
	ldmia sp!, {r3, pc}
_0234EFB4:
	ldrh r0, [r0]
	and r0, r0, #0x8000
	movs r0, r0, asr #0xf
	ldmeqia sp!, {r3, pc}
	mov r0, #0
	bl PM_SetLCDPower
	cmp r0, #0
	ldrne r0, _0234EFE0 ; =ov02_0235AB8C
	movne r1, #1
	strneb r1, [r0]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234EFE0: .word ov02_0235AB8C
_0234EFE4: .word 0x027FFFA8
	arm_func_end Dwci_IptlCheckFold
