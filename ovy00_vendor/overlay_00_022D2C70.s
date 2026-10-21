	.include "asm/macros.inc"
	.include "include/overlay_00_022D2C70.inc"

	.text

	arm_func_start char_from_long_md5__dup
char_from_long_md5__dup: ; 0x022D2C70
	ldr ip, _022D2C84 ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022D2C84: .word MI_CpuCopy8
	arm_func_end char_from_long_md5__dup

	arm_func_start long_from_char_md5__dup
long_from_char_md5__dup: ; 0x022D2C88
	ldr ip, _022D2C9C ; =MI_CpuCopy8
	mov r3, r0
	mov r0, r1
	mov r1, r3
	bx ip
	.align 2, 0
_022D2C9C: .word MI_CpuCopy8
	arm_func_end long_from_char_md5__dup

