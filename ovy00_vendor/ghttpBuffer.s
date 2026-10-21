	.include "asm/macros.inc"
	.include "include/ghttpBuffer.inc"

	.text

	arm_func_start ghiAppendHeaderToBuffer
ghiAppendHeaderToBuffer: ; 0x022F9110
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r2
	mov r2, #0
	mov r5, r0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _022F9188 ; =ov00_0231A7E4
	mov r0, r5
	mov r2, #2
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, _022F918C ; =ov00_0231A7E8
	mov r0, r5
	mov r2, #2
	bl ghiAppendDataToBuffer
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F9188: .word ov00_0231A7E4
_022F918C: .word ov00_0231A7E8
	arm_func_end ghiAppendHeaderToBuffer

	arm_func_start GhiAppendCharToBuffer
GhiAppendCharToBuffer: ; 0x022F9190
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	mov r4, r1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r1, [r5, #0x20]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	ldr r2, [r5, #0xc]
	ldr r1, [r5, #8]
	add r2, r2, #1
	cmp r2, r1
	blt _022F9220
	ldr r1, [r5, #0x18]
	cmp r1, #0
	beq _022F91F4
	ldr r0, [r5]
	mov r1, #1
	str r1, [r0, #0x120]
	ldr r0, [r5]
	mov r1, #2
	str r1, [r0, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022F91F4:
	ldr r1, [r5, #0x14]
	bl GhiResizeBuffer
	cmp r0, #0
	bne _022F9220
	ldr r0, [r5]
	mov r2, #1
	str r2, [r0, #0x120]
	ldr r1, [r5]
	mov r0, #0
	str r2, [r1, #0x3c]
	ldmia sp!, {r3, r4, r5, pc}
_022F9220:
	ldr r1, [r5, #4]
	ldr r0, [r5, #0xc]
	mov r2, #0
	strb r4, [r1, r0]
	ldr r1, [r5, #0xc]
	mov r0, #1
	add r3, r1, #1
	str r3, [r5, #0xc]
	ldr r1, [r5, #4]
	strb r2, [r1, r3]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end GhiAppendCharToBuffer

	arm_func_start ghiAppendIntToBuffer
ghiAppendIntToBuffer: ; 0x022F924C
	stmdb sp!, {r4, lr}
	sub sp, sp, #0x10
	mov r2, r1
	mov r4, r0
	ldr r1, _022F9280 ; =ov00_0231A7EC
	add r0, sp, #0
	bl OS_SPrintf
	add r1, sp, #0
	mov r0, r4
	mov r2, #0
	bl ghiAppendDataToBuffer
	add sp, sp, #0x10
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F9280: .word ov00_0231A7EC
	arm_func_end ghiAppendIntToBuffer

