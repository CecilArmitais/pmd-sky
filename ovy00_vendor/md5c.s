	.include "asm/macros.inc"
	.include "include/md5c.inc"

	.text

	arm_func_start MD5Digest
MD5Digest: ; 0x022F4F3C
	stmdb sp!, {r4, r5, r6, lr}
	sub sp, sp, #0x68
	mov r6, r0
	add r0, sp, #0x10
	mov r5, r1
	mov r4, r2
	bl MD5Init
	add r0, sp, #0x10
	mov r1, r6
	mov r2, r5
	bl MD5Update
	add r0, sp, #0
	add r1, sp, #0x10
	bl MD5Final
	add r0, sp, #0
	mov r1, r4
	bl MD5Print
	add sp, sp, #0x68
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end MD5Digest

