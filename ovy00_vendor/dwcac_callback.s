	.include "asm/macros.inc"
	.include "include/dwcac_callback.inc"

	.text

	arm_func_start DWCi_AC_CallBackWCM
DWCi_AC_CallBackWCM: ; 0x022D84BC
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	ldrsh r1, [r4]
	cmp r1, #5
	bne _022D8534
	ldrsh r1, [r4, #2]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #8]
	cmp r1, #0xd
	beq _022D8504
	cmp r1, #0xf
	beq _022D8510
	cmp r1, #0x11
	beq _022D851C
	b _022D8528
_022D8504:
	mov r1, #1
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8510:
	mov r1, #2
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D851C:
	mov r1, #3
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8528:
	mov r1, #4
	strb r1, [r0, #0xd14]
	ldmia sp!, {r4, pc}
_022D8534:
	cmp r1, #7
	ldmneia sp!, {r4, pc}
	ldr r0, [r4, #4]
	bl DWCi_AC_GetBeacon
	ldmia sp!, {r4, pc}
	arm_func_end DWCi_AC_CallBackWCM

