	.include "asm/macros.inc"
	.include "include/dwc_error.inc"

	.text

	arm_func_start DWC_GetLastError
DWC_GetLastError: ; 0x022E023C
	cmp r0, #0
	ldrne r1, _022E0258 ; =ov00_02326D6C
	ldrne r1, [r1, #4]
	strne r1, [r0]
	ldr r0, _022E0258 ; =ov00_02326D6C
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022E0258: .word ov00_02326D6C
	arm_func_end DWC_GetLastError

	arm_func_start Dwc_GetLastErrorEx
Dwc_GetLastErrorEx: ; 0x022E025C
	cmp r0, #0
	ldrne r2, _022E0354 ; =ov00_02326D6C
	ldrne r2, [r2, #4]
	strne r2, [r0]
	cmp r1, #0
	beq _022E0348
	ldr r0, _022E0354 ; =ov00_02326D6C
	ldr r0, [r0]
	cmp r0, #0x15
	addls pc, pc, r0, lsl #2
	b _022E0340
_022E0288: ; jump table
	b _022E0340 ; case 0
	b _022E0310 ; case 1
	b _022E02E0 ; case 2
	b _022E02E0 ; case 3
	b _022E02E0 ; case 4
	b _022E02E0 ; case 5
	b _022E02EC ; case 6
	b _022E02F8 ; case 7
	b _022E02E0 ; case 8
	b _022E0310 ; case 9
	b _022E0304 ; case 10
	b _022E0304 ; case 11
	b _022E0304 ; case 12
	b _022E0304 ; case 13
	b _022E031C ; case 14
	b _022E0328 ; case 15
	b _022E0334 ; case 16
	b _022E0328 ; case 17
	b _022E0334 ; case 18
	b _022E0328 ; case 19
	b _022E0334 ; case 20
	b _022E0334 ; case 21
_022E02E0:
	mov r0, #6
	str r0, [r1]
	b _022E0348
_022E02EC:
	mov r0, #3
	str r0, [r1]
	b _022E0348
_022E02F8:
	mov r0, #4
	str r0, [r1]
	b _022E0348
_022E0304:
	mov r0, #1
	str r0, [r1]
	b _022E0348
_022E0310:
	mov r0, #7
	str r0, [r1]
	b _022E0348
_022E031C:
	mov r0, #5
	str r0, [r1]
	b _022E0348
_022E0328:
	mov r0, #6
	str r0, [r1]
	b _022E0348
_022E0334:
	mov r0, #2
	str r0, [r1]
	b _022E0348
_022E0340:
	mov r0, #0
	str r0, [r1]
_022E0348:
	ldr r0, _022E0354 ; =ov00_02326D6C
	ldr r0, [r0]
	bx lr
	.align 2, 0
_022E0354: .word ov00_02326D6C
	arm_func_end Dwc_GetLastErrorEx

	arm_func_start DWC_ClearError
DWC_ClearError: ; 0x022E0358
	ldr r0, _022E0374 ; =ov00_02326D6C
	ldr r1, [r0]
	cmp r1, #9
	movne r1, #0
	strne r1, [r0]
	strne r1, [r0, #4]
	bx lr
	.align 2, 0
_022E0374: .word ov00_02326D6C
	arm_func_end DWC_ClearError

	arm_func_start DWCi_IsError
DWCi_IsError: ; 0x022E0378
	ldr r0, _022E0390 ; =ov00_02326D6C
	ldr r0, [r0]
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	bx lr
	.align 2, 0
_022E0390: .word ov00_02326D6C
	arm_func_end DWCi_IsError

	arm_func_start DWCi_SetError
DWCi_SetError: ; 0x022E0394
	ldr r2, _022E03A8 ; =ov00_02326D6C
	ldr r3, [r2]
	cmp r3, #9
	stmneia r2, {r0, r1}
	bx lr
	.align 2, 0
_022E03A8: .word ov00_02326D6C
	arm_func_end DWCi_SetError

