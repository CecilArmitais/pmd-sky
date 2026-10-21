	.include "asm/macros.inc"
	.include "include/dwcac_error.inc"

	.text

	arm_func_start DWCi_AC_Error
DWCi_AC_Error: ; 0x022D8BE0
	stmdb sp!, {r3, lr}
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	add r0, r0, #0xa
	bl DWCi_AC_CloseNetwork
	cmp r0, #1
	moveq r0, #0x12
	movne r0, #0x11
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_AC_Error

	arm_func_start DWCi_AC_GetResult
DWCi_AC_GetResult: ; 0x022D8C04
	stmdb sp!, {r4, lr}
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	bl DWCi_AC_GetError
	cmp r0, #4
	bge _022D8C28
	bl GetProgramaError
	ldmia sp!, {r4, pc}
_022D8C28:
	cmp r0, #5
	bge _022D8C38
	bl GetIrregularError
	ldmia sp!, {r4, pc}
_022D8C38:
	cmp r0, #5
	mov r0, r4
	bne _022D8C4C
	bl GetNotFoundAP
	ldmia sp!, {r4, pc}
_022D8C4C:
	bl GetNotFoundInet
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_GetResult

	arm_func_start GetProgramaError
GetProgramaError: ; 0x022D8C54
	cmp r0, #3
	addls pc, pc, r0, lsl #2
	b _022D8C90
_022D8C60: ; jump table
	b _022D8C78 ; case 0
	b _022D8C70 ; case 1
	b _022D8C80 ; case 2
	b _022D8C88 ; case 3
_022D8C70:
	mvn r0, #8
	bx lr
_022D8C78:
	mvn r0, #9
	bx lr
_022D8C80:
	mvn r0, #7
	bx lr
_022D8C88:
	mvn r0, #6
	bx lr
_022D8C90:
	mov r0, #0
	bx lr
	arm_func_end GetProgramaError

	arm_func_start GetIrregularError
GetIrregularError: ; 0x022D8C98
	mvn r0, #5
	bx lr
	arm_func_end GetIrregularError

	arm_func_start GetNotFoundAP
GetNotFoundAP: ; 0x022D8CA0
	ldrb r0, [r0, #0xb]
	cmp r0, #0
	ldreq r0, _022D8CB4 ; =0xFFFF3C4D
	ldrne r0, _022D8CB8 ; =0xFFFF3865
	bx lr
	.align 2, 0
_022D8CB4: .word 0xFFFF3C4D
_022D8CB8: .word 0xFFFF3865
	arm_func_end GetNotFoundAP

	arm_func_start GetNotFoundInet
GetNotFoundInet: ; 0x022D8CBC
	ldrb r1, [r0, #0x22]
	ldrb r2, [r0, #0x16]
	cmp r1, #0
	ldreqb r1, [r0, #0x15]
	cmp r2, #0xa
	bhs _022D8D08
	ldrb r0, [r0, #0x14]
	cmp r0, #3
	ldreq r0, _022D8DA4 ; =0xFFFF3864
	subeq r0, r0, r1
	bxeq lr
	cmp r0, #4
	ldrne r0, _022D8DA8 ; =0xFFFF379C
	subne r0, r0, r1
	bxne lr
	mov r0, #0xc800
	rsb r0, r0, #0
	sub r0, r0, r1
	bx lr
_022D8D08:
	cmp r2, #0xd
	ldrlo r0, _022D8DAC ; =0xFFFF34E0
	sublo r0, r0, r1
	bxlo lr
	ldr r0, [r0, #0x10]
	cmp r0, #0
	ldreq r0, _022D8DB0 ; =0xFFFF3CB0
	subeq r0, r0, r1
	bxeq lr
	mvn r3, #0
	cmp r0, r3
	ldreq r0, _022D8DB4 ; =0xFFFF347C
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #1
	cmp r0, r2
	ldreq r0, _022D8DB8 ; =0xFFFF3418
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #2
	cmp r0, r2
	ldreq r0, _022D8DBC ; =0xFFFF33B4
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #3
	cmp r0, r2
	ldreq r0, _022D8DC0 ; =0xFFFF30F8
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #4
	cmp r0, r2
	ldreq r0, _022D8DC4 ; =0xFFFF3094
	subeq r0, r0, r1
	bxeq lr
	sub r2, r3, #5
	cmp r0, r2
	ldreq r0, _022D8DC8 ; =0xFFFF3030
	subeq r0, r0, r1
	bx lr
	.align 2, 0
_022D8DA4: .word 0xFFFF3864
_022D8DA8: .word 0xFFFF379C
_022D8DAC: .word 0xFFFF34E0
_022D8DB0: .word 0xFFFF3CB0
_022D8DB4: .word 0xFFFF347C
_022D8DB8: .word 0xFFFF3418
_022D8DBC: .word 0xFFFF33B4
_022D8DC0: .word 0xFFFF30F8
_022D8DC4: .word 0xFFFF3094
_022D8DC8: .word 0xFFFF3030
	arm_func_end GetNotFoundInet

