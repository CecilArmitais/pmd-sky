	.include "asm/macros.inc"
	.include "asm/include/wl_BufMan.inc"

	.text

	arm_func_start InitHeapBufMan
InitHeapBufMan: ; 0x027E8C50
	mvn r2, #0
	str r2, [r0]
	str r2, [r0, #4]
	mov r2, #0
	strh r2, [r0, #8]
	strh r1, [r0, #0xa]
	bx lr
	arm_func_end InitHeapBufMan

	arm_func_start InitializeHeapBuf
InitializeHeapBuf: ; 0x027E8C6C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _027E8D40 ; =0x0380FFF4
	ldr r2, [r0]
	ldr r4, [r1]
	mov r1, #2
	str r2, [r4, #0x17c]
	ldr r2, [r0, #4]
	add r5, r4, #0x344
	str r2, [r4, #0x180]
	ldr r2, [r0, #8]
	add r0, r4, #0x188
	str r2, [r4, #0x184]
	bl InitHeapBufMan
	add r0, r4, #0x194
	mov r1, #3
	bl InitHeapBufMan
	add r0, r4, #0x1a0
	mov r1, #4
	bl InitHeapBufMan
	add r0, r4, #0x1ac
	mov r1, #5
	bl InitHeapBufMan
	add r0, r4, #0x1b8
	mov r1, #6
	bl InitHeapBufMan
	add r0, r4, #0x1c4
	mov r1, #7
	bl InitHeapBufMan
	add r0, r4, #0x1d0
	mov r1, #8
	bl InitHeapBufMan
	add r0, r4, #0x1dc
	mov r1, #9
	bl InitHeapBufMan
	add r0, r4, #0x1e8
	mov r1, #0xa
	bl InitHeapBufMan
	add r0, r4, #0x1f4
	mov r1, #0xb
	bl InitHeapBufMan
	add r0, r4, #0x200
	mov r1, #0xc
	bl InitHeapBufMan
	add r0, r4, #0x188
	mov r1, #0x81
	bl AllocateHeapBuf
	add r0, r0, #0xc
	str r0, [r5, #0x9c]
	mov r0, #0
	strh r0, [r5, #0xa0]
	strh r0, [r5, #0xa4]
	ldmia sp!, {r3, r4, r5, lr}
	bx lr
	.align 2, 0
_027E8D40: .word 0x0380FFF4
	arm_func_end InitializeHeapBuf

	arm_func_start ReleaseAllWlHeapBuf
ReleaseAllWlHeapBuf: ; 0x027E8D44
	stmdb sp!, {r4, lr}
	ldr r0, _027E8D98 ; =0x0380FFF4
	ldr r4, [r0]
	add r0, r4, #0x194
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1a0
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1ac
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1b8
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1c4
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1d0
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1dc
	bl ReleaseAllHeapBuf
	add r0, r4, #0x1e8
	bl ReleaseAllHeapBuf
	ldmia sp!, {r4, lr}
	bx lr
	.align 2, 0
_027E8D98: .word 0x0380FFF4
	arm_func_end ReleaseAllWlHeapBuf

	arm_func_start ReleaseAllHeapBuf
ReleaseAllHeapBuf: ; 0x027E8D9C
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	ldrh r0, [r6, #8]
	ldr r1, [r6]
	cmp r0, #0
	beq _027E8DD4
	mvn r4, #0
	b _027E8DCC
_027E8DBC:
	ldr r5, [r1, #4]
	mov r0, r6
	bl ReleaseHeapBuf
	mov r1, r5
_027E8DCC:
	cmp r1, r4
	bne _027E8DBC
_027E8DD4:
	ldmia sp!, {r4, r5, r6, lr}
	bx lr
	arm_func_end ReleaseAllHeapBuf
