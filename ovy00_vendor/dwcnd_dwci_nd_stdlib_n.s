	.include "asm/macros.inc"
	.include "include/dwcnd_dwci_nd_stdlib_n.inc"

	.text

	arm_func_start DWCi_Ndi_strlen
DWCi_Ndi_strlen: ; 0x022F114C
	ldr ip, _022F1154 ; =STD_GetStringLength
	bx ip
	.align 2, 0
_022F1154: .word STD_GetStringLength
	arm_func_end DWCi_Ndi_strlen

	arm_func_start DWCi_Ndi_strncmp
DWCi_Ndi_strncmp: ; 0x022F1158
	ldr ip, _022F1160 ; =STD_CompareNString
	bx ip
	.align 2, 0
_022F1160: .word STD_CompareNString
	arm_func_end DWCi_Ndi_strncmp

	arm_func_start DWCi_Ndi_memclr
DWCi_Ndi_memclr: ; 0x022F1164
	ldr ip, _022F1174 ; =MI_CpuFill8
	mov r2, r1
	mov r1, #0
	bx ip
	.align 2, 0
_022F1174: .word MI_CpuFill8
	arm_func_end DWCi_Ndi_memclr

	arm_func_start DWCi_Ndi_memcpy
DWCi_Ndi_memcpy: ; 0x022F1178
	ldr ip, _022F118C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022F118C: .word MI_CpuCopy8
	arm_func_end DWCi_Ndi_memcpy

