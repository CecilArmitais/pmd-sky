	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_stdlib_nit.inc"

	.text

	arm_func_start NHTTPi_strcmp
NHTTPi_strcmp: ; 0x022F2BB4
	ldr ip, _022F2BBC ; =STD_CompareString
	bx ip
	.align 2, 0
_022F2BBC: .word STD_CompareString
	arm_func_end NHTTPi_strcmp

	arm_func_start NHTTPi_strnicmp
NHTTPi_strnicmp: ; 0x022F2BC0
	cmp r2, #0
	ble _022F2C20
_022F2BC8:
	ldrsb ip, [r0], #1
	ldrsb r3, [r1], #1
	cmp ip, #0
	cmpne r3, #0
	bne _022F2BEC
	cmp ip, #0
	cmpeq r3, #0
	moveq r2, #0
	b _022F2C20
_022F2BEC:
	cmp r3, #0x41
	blt _022F2BFC
	cmp r3, #0x5a
	addle r3, r3, #0x20
_022F2BFC:
	cmp ip, #0x41
	blt _022F2C0C
	cmp ip, #0x5a
	addle ip, ip, #0x20
_022F2C0C:
	cmp ip, r3
	bne _022F2C20
	sub r2, r2, #1
	cmp r2, #0
	bgt _022F2BC8
_022F2C20:
	mov r0, r2
	bx lr
	arm_func_end NHTTPi_strnicmp

	arm_func_start NHTTPi_strlen
NHTTPi_strlen: ; 0x022F2C28
	ldr ip, _022F2C30 ; =STD_GetStringLength
	bx ip
	.align 2, 0
_022F2C30: .word STD_GetStringLength
	arm_func_end NHTTPi_strlen

	arm_func_start NHTTPi_memclr
NHTTPi_memclr: ; 0x022F2C34
	ldr ip, _022F2C44 ; =MI_CpuFill8
	mov r2, r1
	mov r1, #0
	bx ip
	.align 2, 0
_022F2C44: .word MI_CpuFill8
	arm_func_end NHTTPi_memclr

	arm_func_start NHTTPi_memcpy
NHTTPi_memcpy: ; 0x022F2C48
	ldr ip, _022F2C5C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022F2C5C: .word MI_CpuCopy8
	arm_func_end NHTTPi_memcpy

