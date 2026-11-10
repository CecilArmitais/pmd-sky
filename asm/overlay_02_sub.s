	.include "asm/macros.inc"
	.include "overlay_02_sub.inc"

	.text

	arm_func_start Dwci_ClearVram
Dwci_ClearVram: ; 0x0234F610
	stmdb sp!, {r3, lr}
	bl GX_DisableBankForBG
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1]
	bl GX_DisableBankForOBJ
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #4]
	bl GX_DisableBankForBGExtPltt
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #8]
	bl GX_DisableBankForOBJExtPltt
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0xc]
	bl GX_DisableBankForTex
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x10]
	bl GX_DisableBankForTexPltt
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x14]
	bl GX_DisableBankForClearImage
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x18]
	bl GX_DisableBankForSubBG
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x1c]
	bl GX_DisableBankForSubOBJ
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x20]
	bl GX_DisableBankForSubBGExtPltt
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x24]
	bl GX_DisableBankForSubOBJExtPltt
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x28]
	bl GX_DisableBankForARM7
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x2c]
	bl GX_DisableBankForLCDC
	ldr r1, _0234F6C0 ; =ov02_0235ABB4
	str r0, [r1, #0x30]
	ldr r0, [r1, #0x2c]
	bl GX_SetBankForARM7
	bl Sub_ClearVram
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F6C0: .word ov02_0235ABB4
	arm_func_end Dwci_ClearVram

	arm_func_start Dwci_RepairVram
Dwci_RepairVram: ; 0x0234F6C4
	stmdb sp!, {r4, lr}
	bl GX_DisableBankForBG
	bl GX_DisableBankForOBJ
	bl GX_DisableBankForSubBG
	bl GX_DisableBankForSubOBJ
	bl Sub_ClearVram
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0]
	bl GX_SetBankForBG
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #4]
	bl GX_SetBankForOBJ
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #8]
	bl GX_SetBankForBGExtPltt
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0xc]
	bl GX_SetBankForOBJExtPltt
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x10]
	bl GX_SetBankForTex
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x14]
	bl GX_SetBankForTexPltt
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x18]
	bl GX_SetBankForClearImage
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x1c]
	bl GX_SetBankForSubBG
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x20]
	bl GX_SetBankForSubOBJ
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x24]
	bl GX_SetBankForSubBGExtPltt
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x28]
	bl GX_SetBankForSubOBJExtPltt
	ldr r0, _0234F7C0 ; =ov02_0235ABB4
	ldr r0, [r0, #0x30]
	bl GX_SetBankForLCDC
	mov r3, #0
	ldr r2, _0234F7C4 ; =0x04000050
	ldr r0, _0234F7C8 ; =0x04001014
	strh r3, [r2]
	add r1, r2, #0x1000
	strh r3, [r1]
	str r3, [r2, #-0x40]
	str r3, [r2, #-0x3c]
	str r3, [r2, #-0x38]
	str r3, [r2, #-0x34]
	str r3, [r2, #0xfc0]
	str r3, [r0]
	str r3, [r0, #4]
	str r3, [r0, #8]
	bl OS_DisableInterrupts
	mov r4, r0
	mov r0, #1
	bl PM_SetLCDPower
	mov r0, r4
	bl OS_RestoreInterrupts
	ldmia sp!, {r4, pc}
	.align 2, 0
_0234F7C0: .word ov02_0235ABB4
_0234F7C4: .word 0x04000050
_0234F7C8: .word 0x04001014
	arm_func_end Dwci_RepairVram

	arm_func_start Sub_ClearVram
Sub_ClearVram: ; 0x0234F7CC
	stmdb sp!, {r3, lr}
	ldr r0, _0234F840 ; =0x000001F3
	bl GX_SetBankForLCDC
	mov r0, #0
	mov r1, #0x6800000
	mov r2, #0x40000
	bl MIi_CpuClearFast
	ldr r1, _0234F844 ; =0x06880000
	mov r0, #0
	mov r2, #0x24000
	bl MIi_CpuClearFast
	bl GX_DisableBankForLCDC
	mov r0, #0x200
	mov r1, #0x7000000
	mov r2, #0x400
	bl MIi_CpuClearFast
	mov r0, #0
	mov r1, #0x5000000
	mov r2, #0x400
	bl MIi_CpuClearFast
	mov r0, #0x200
	ldr r1, _0234F848 ; =0x07000400
	mov r2, #0x400
	bl MIi_CpuClearFast
	mov r0, #0
	ldr r1, _0234F84C ; =0x05000400
	mov r2, #0x400
	bl MIi_CpuClearFast
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F840: .word 0x000001F3
_0234F844: .word 0x06880000
_0234F848: .word 0x07000400
_0234F84C: .word 0x05000400
	arm_func_end Sub_ClearVram

	arm_func_start Dwci_SetLedWireless
Dwci_SetLedWireless: ; 0x0234F850
	stmdb sp!, {r3, lr}
	add r0, sp, #0
	bl PM_GetLEDPattern
	cmp r0, #0
	ldmneia sp!, {r3, pc}
	ldr r0, [sp]
	cmp r0, #0xf
	ldmeqia sp!, {r3, pc}
	mov r0, #0xf
	bl PMi_SendLEDPatternCommand
	ldmia sp!, {r3, pc}
	arm_func_end Dwci_SetLedWireless

	arm_func_start Dwci_SetLedNormal
Dwci_SetLedNormal: ; 0x0234F87C
	ldr ip, _0234F888 ; =PMi_SendLEDPatternCommand
	mov r0, #1
	bx ip
	.align 2, 0
_0234F888: .word PMi_SendLEDPatternCommand
	arm_func_end Dwci_SetLedNormal
