	.include "asm/macros.inc"
	.include "include/dwc_nasfunc.inc"

	.text

	arm_func_start DWC_GetIngamesnCheckResult
DWC_GetIngamesnCheckResult: ; 0x022E0DAC
	ldr r0, _022E0DB8 ; =ov00_02326CB4
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022E0DB8: .word ov00_02326CB4
	arm_func_end DWC_GetIngamesnCheckResult

	arm_func_start DWC_SVLGetTokenAsync
DWC_SVLGetTokenAsync: ; 0x022E0DBC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	ldr r0, _022E0E24 ; =DWC_Alloc
	ldr r1, _022E0E28 ; =DWC_Free
	bl DWC_Svl_Init
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl strlen
	cmp r0, #0
	bne _022E0E00
	ldr r0, _022E0E2C ; =ov00_0231A14C
	mov r1, r4
	bl DWC_Svl_GetTokenAsync
	b _022E0E0C
_022E0E00:
	mov r0, r5
	mov r1, r4
	bl DWC_Svl_GetTokenAsync
_022E0E0C:
	cmp r0, #0
	movne r0, #1
	ldmneia sp!, {r3, r4, r5, pc}
	bl DWC_Svl_Cleanup
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022E0E24: .word DWC_Alloc
_022E0E28: .word DWC_Free
_022E0E2C: .word ov00_0231A14C
	arm_func_end DWC_SVLGetTokenAsync

	arm_func_start DWC_SVLProcess
DWC_SVLProcess: ; 0x022E0E30
	stmdb sp!, {r4, lr}
	bl DWC_Svl_Process
	mov r4, r0
	sub r0, r4, #3
	cmp r0, #2
	bhi _022E0E4C
	bl DWC_Svl_Cleanup
_022E0E4C:
	mov r0, r4
	ldmia sp!, {r4, pc}
	arm_func_end DWC_SVLProcess

