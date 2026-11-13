	.include "asm/macros.inc"
	.include "overlay_02_interrupt.inc"

	.text

	arm_func_start DWCi_ITRlIntr
DWCi_ITRlIntr: ; 0x0234EFE8
	stmdb sp!, {r3, lr}
	ldr r0, _0234F048 ; =0x04000210
	ldr r1, _0234F04C ; =ov02_0235ABA4
	ldr r2, [r0]
	ldr r0, _0234F050 ; =0x00040018
	str r2, [r1, #4]
	bl OS_SetIrqMask
	mov r0, #1
	bl OS_EnableIrqMask
	mov r0, #1
	bl OS_GetIrqFunction
	ldr r2, _0234F04C ; =ov02_0235ABA4
	ldr r1, _0234F054 ; =intrVBlank
	str r0, [r2]
	mov r0, #1
	bl OS_SetIrqFunction
	mov r0, #1
	bl OS_ResetRequestIrqMask
	ldr r2, _0234F058 ; =0x04000208
	mov r0, #1
	ldrh r1, [r2]
	strh r0, [r2]
	bl OS_EnableInterrupts
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F048: .word 0x04000210
_0234F04C: .word ov02_0235ABA4
_0234F050: .word 0x00040018
_0234F054: .word intrVBlank
_0234F058: .word 0x04000208
	arm_func_end DWCi_ITRlIntr

	arm_func_start DWCi_ITRlEnd
DWCi_ITRlEnd: ; 0x0234F05C
	stmdb sp!, {r3, lr}
	ldr r2, _0234F090 ; =0x04000208
	mov r1, #0
	ldrh r0, [r2]
	ldr r0, _0234F094 ; =ov02_0235ABA4
	strh r1, [r2]
	ldr r0, [r0, #4]
	bl OS_SetIrqMask
	ldr r1, _0234F094 ; =ov02_0235ABA4
	mov r0, #1
	ldr r1, [r1]
	bl OS_SetIrqFunction
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F090: .word 0x04000208
_0234F094: .word ov02_0235ABA4
	arm_func_end DWCi_ITRlEnd

	arm_func_start intrVBlank
intrVBlank: ; 0x0234F098
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl Dwci_TsklAct
	ldr r0, _0234F0BC ; =OS_IRQTable
	add r0, r0, #0x3000
	ldr r1, [r0, #0xff8]
	orr r1, r1, #1
	str r1, [r0, #0xff8]
	ldmia sp!, {r3, pc}
	.align 2, 0
_0234F0BC: .word OS_IRQTable
	arm_func_end intrVBlank
