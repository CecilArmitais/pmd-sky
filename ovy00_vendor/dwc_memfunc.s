	.include "asm/macros.inc"
	.include "include/dwc_memfunc.inc"

	.text

	arm_func_start DWCi_GetAllocateHeader
DWCi_GetAllocateHeader: ; 0x022E03AC
	sub r0, r0, #0x20
	bx lr
	arm_func_end DWCi_GetAllocateHeader

	arm_func_start DWCi_SetAllocateHeader
DWCi_SetAllocateHeader: ; 0x022E03B4
	ldr r2, _022E03C8 ; =0x4457434D
	str r2, [r0]
	str r1, [r0, #4]
	add r0, r0, #0x20
	bx lr
	.align 2, 0
_022E03C8: .word 0x4457434D
	arm_func_end DWCi_SetAllocateHeader

	arm_func_start DWCi_GetAllocateSize
DWCi_GetAllocateSize: ; 0x022E03CC
	stmdb sp!, {r3, lr}
	bl DWCi_GetAllocateHeader
	ldr r0, [r0, #4]
	ldmia sp!, {r3, pc}
	arm_func_end DWCi_GetAllocateSize

	arm_func_start DWC_SetMemFunc
DWC_SetMemFunc: ; 0x022E03DC
	ldr r2, _022E03EC ; =ov00_02326D74
	str r0, [r2, #4]
	str r1, [r2]
	bx lr
	.align 2, 0
_022E03EC: .word ov00_02326D74
	arm_func_end DWC_SetMemFunc

	arm_func_start DWC_Alloc
DWC_Alloc: ; 0x022E03F0
	ldr ip, _022E03FC ; =DWC_AllocEx
	mov r2, #0x20
	bx ip
	.align 2, 0
_022E03FC: .word DWC_AllocEx
	arm_func_end DWC_Alloc

	arm_func_start DWC_AllocEx
DWC_AllocEx: ; 0x022E0400
	stmdb sp!, {r4, lr}
	ldr r3, _022E0430 ; =ov00_02326D74
	mov r4, r1
	ldr r3, [r3, #4]
	add r1, r4, #0x20
	blx r3
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	mov r1, r4
	bl DWCi_SetAllocateHeader
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E0430: .word ov00_02326D74
	arm_func_end DWC_AllocEx

	arm_func_start DWC_Free
DWC_Free: ; 0x022E0434
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	mov r0, r1
	bl DWCi_GetAllocateHeader
	mov r1, r0
	ldr r0, _022E046C ; =ov00_02326D74
	ldr r2, [r1, #4]
	ldr r3, [r0]
	mov r0, r4
	add r2, r2, #0x20
	blx r3
	ldmia sp!, {r4, pc}
	.align 2, 0
_022E046C: .word ov00_02326D74
	arm_func_end DWC_Free

	arm_func_start DWC_Realloc
DWC_Realloc: ; 0x022E0470
	stmdb sp!, {r3, lr}
	mov ip, #0x20
	str ip, [sp]
	bl DWC_ReallocEx
	ldmia sp!, {r3, pc}
	arm_func_end DWC_Realloc

	arm_func_start DWC_ReallocEx
DWC_ReallocEx: ; 0x022E0484
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	mov r5, r3
	mov r7, r1
	ldr r2, [sp, #0x18]
	mov r1, r5
	mov r8, r0
	bl DWC_AllocEx
	movs r4, r0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	cmp r7, #0
	beq _022E04E8
	mov r0, r7
	bl DWCi_GetAllocateSize
	mov r6, r0
	cmp r6, r5
	movls r5, r6
	mov r0, r7
	mov r1, r4
	mov r2, r5
	bl MI_CpuCopy8
	mov r0, r8
	mov r1, r7
	mov r2, r6
	bl DWC_Free
_022E04E8:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end DWC_ReallocEx

	arm_func_start DWCi_GsMalloc
DWCi_GsMalloc: ; 0x022E04F0
	ldr ip, _022E0500 ; =DWC_Alloc
	mov r1, r0
	mov r0, #5
	bx ip
	.align 2, 0
_022E0500: .word DWC_Alloc
	arm_func_end DWCi_GsMalloc

	arm_func_start DWCi_GsRealloc
DWCi_GsRealloc: ; 0x022E0504
	ldr ip, _022E051C ; =DWC_Realloc
	mov r2, r1
	mov r1, r0
	mov r3, r2
	mov r0, #5
	bx ip
	.align 2, 0
_022E051C: .word DWC_Realloc
	arm_func_end DWCi_GsRealloc

	arm_func_start DWCi_GsFree
DWCi_GsFree: ; 0x022E0520
	ldr ip, _022E0534 ; =DWC_Free
	mov r1, r0
	mov r0, #5
	mov r2, #0
	bx ip
	.align 2, 0
_022E0534: .word DWC_Free
	arm_func_end DWCi_GsFree

	arm_func_start DWCi_GsMemalign
DWCi_GsMemalign: ; 0x022E0538
	ldr ip, _022E0548 ; =DWC_AllocEx
	mov r2, r0
	mov r0, #5
	bx ip
	.align 2, 0
_022E0548: .word DWC_AllocEx
	arm_func_end DWCi_GsMemalign

