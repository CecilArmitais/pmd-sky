	.include "asm/macros.inc"
	.include "include/dwcac_start.inc"

	.text

	arm_func_start DWCi_AC_Start
DWCi_AC_Start: ; 0x022D9A80
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	bl WCM_GetPhase
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	cmp r4, #1
	bne _022D9AEC
	ldrb r1, [r0, #0xd0a]
	mov r0, #0
	str r1, [sp]
	str r0, [sp, #4]
	str r0, [sp, #8]
	str r0, [sp, #0xc]
	bl DWCi_AC_MakeSearchList
	ldr r1, _022D9B04 ; =DWCi_AC_CallBackWCM
	add r0, sp, #0
	bl WCM_StartupAsync
	cmp r0, #1
	beq _022D9AD8
	cmp r0, #4
	blt _022D9AF8
_022D9AD8:
	mov r0, #1
	bl DWCi_AC_SetError
	add sp, sp, #0x10
	mov r0, #0x11
	ldmia sp!, {r4, pc}
_022D9AEC:
	add sp, sp, #0x10
	mov r0, #1
	ldmia sp!, {r4, pc}
_022D9AF8:
	mov r0, #2
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9B04: .word DWCi_AC_CallBackWCM
	arm_func_end DWCi_AC_Start

