	.include "asm/macros.inc"
	.include "include/mb_cache.inc"

	.text

	arm_func_start MBi_InitCache
MBi_InitCache: ; 0x022C7980
	ldr ip, _022C7990 ; =MI_CpuFill8
	mov r1, #0
	mov r2, #0x70
	bx ip
	.align 2, 0
_022C7990: .word MI_CpuFill8
	arm_func_end MBi_InitCache

	arm_func_start MBi_AttachCacheBuffer
MBi_AttachCacheBuffer: ; 0x022C7994
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov r4, r0
	mov sb, r1
	mov r8, r2
	mov r7, r3
	bl OS_DisableInterrupts
	add r6, r4, #0x30
	mov r5, r0
	add r4, r4, #0x70
_022C79B8:
	cmp r6, r4
	blo _022C79C4
	bl OS_Terminate
_022C79C4:
	ldr r0, [r6, #0xc]
	cmp r0, #0
	bne _022C79E8
	str sb, [r6]
	str r8, [r6, #4]
	ldr r0, [sp, #0x20]
	str r7, [r6, #8]
	str r0, [r6, #0xc]
	b _022C79F0
_022C79E8:
	add r6, r6, #0x10
	b _022C79B8
_022C79F0:
	mov r0, r5
	bl OS_RestoreInterrupts
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end MBi_AttachCacheBuffer

	arm_func_start MBi_ReadFromCache
MBi_ReadFromCache: ; 0x022C79FC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	mov sb, r0
	mov r8, r1
	mov r7, r2
	mov r6, r3
	mov r4, #0
	bl OS_DisableInterrupts
	add r2, sb, #0x30
	add r1, sb, #0x70
	mov r5, r0
	cmp r2, r1
	bhs _022C7A84
_022C7A2C:
	ldr r0, [r2, #0xc]
	cmp r0, #2
	blo _022C7A78
	ldr r0, [r2]
	subs r0, r8, r0
	bmi _022C7A78
	ldr r3, [r2, #4]
	add ip, r0, r6
	cmp ip, r3
	bhi _022C7A78
	ldr r3, [r2, #8]
	mov r1, r7
	mov r2, r6
	add r0, r3, r0
	bl MI_CpuCopy8
	mov r0, #0
	str r0, [sb]
	mov r4, #1
	b _022C7A84
_022C7A78:
	add r2, r2, #0x10
	cmp r2, r1
	blo _022C7A2C
_022C7A84:
	mov r0, r5
	bl OS_RestoreInterrupts
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	arm_func_end MBi_ReadFromCache

