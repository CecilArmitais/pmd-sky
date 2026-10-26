	.include "asm/macros.inc"
	.include "include/ghttpBuffer.inc"

	.text

	arm_func_start ghiResizeBuffer
ghiResizeBuffer: ; 0x022F8CE0
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r1, #0
	movle r0, #0
	ldmleia sp!, {r3, r4, r5, pc}
	ldmib r5, {r0, r2}
	add r4, r2, r1
	mov r1, r4
	bl gsirealloc
	cmp r0, #0
	moveq r0, #0
	stmneib r5, {r0, r4}
	movne r0, #1
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ghiResizeBuffer

	arm_func_start ghiInitBuffer
ghiInitBuffer: ; 0x022F8D20
	stmdb sp!, {r4, lr}
	mov r4, r1
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r4, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	cmp r2, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	cmp r3, #0
	movle r0, #0
	ldmleia sp!, {r4, pc}
	str r0, [r4]
	mov ip, #0
	str ip, [r4, #4]
	str ip, [r4, #8]
	str ip, [r4, #0xc]
	str ip, [r4, #0x10]
	str r3, [r4, #0x14]
	str ip, [r4, #0x18]
	str ip, [r4, #0x1c]
	mov r0, r4
	mov r1, r2
	str ip, [r4, #0x20]
	bl ghiResizeBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r0, [r4, #4]
	mov r1, #0
	strb r1, [r0]
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end ghiInitBuffer

	arm_func_start ghiInitFixedBuffer
ghiInitFixedBuffer: ; 0x022F8DAC
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r2, #0
	str r2, [r1, #0xc]
	str r2, [r1, #0x10]
	str r2, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r2, [r1, #0x20]
	ldr r1, [r1, #4]
	strb r2, [r1]
	bx lr
	arm_func_end ghiInitFixedBuffer

	arm_func_start ghiInitReadOnlyBuffer
ghiInitReadOnlyBuffer: ; 0x022F8E0C
	cmp r0, #0
	moveq r0, #0
	bxeq lr
	cmp r1, #0
	moveq r0, #0
	bxeq lr
	cmp r2, #0
	moveq r0, #0
	bxeq lr
	cmp r3, #0
	movle r0, #0
	bxle lr
	stmia r1, {r0, r2, r3}
	mov r0, #0
	str r0, [r1, #0x10]
	str r0, [r1, #0x14]
	mov r0, #1
	str r0, [r1, #0x18]
	str r0, [r1, #0x1c]
	str r0, [r1, #0x20]
	str r3, [r1, #0xc]
	bx lr
	arm_func_end ghiInitReadOnlyBuffer

	arm_func_start ghiFreeBuffer
ghiFreeBuffer: ; 0x022F8E64
	stmdb sp!, {r4, lr}
	movs r4, r0
	ldrne r0, [r4, #4]
	cmpne r0, #0
	ldmeqia sp!, {r4, pc}
	ldr r1, [r4, #0x1c]
	cmp r1, #0
	bne _022F8E88
	bl gsifree
_022F8E88:
	mov r0, r4
	mov r1, #0
	mov r2, #0x24
	bl memset
	ldmia sp!, {r4, pc}
	arm_func_end ghiFreeBuffer

	arm_func_start ghiAppendDataToBuffer
ghiAppendDataToBuffer: ; 0x022F8E9C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	movs r7, r0
	mov r6, r1
	mov r5, r2
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r6, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r7, #0x20]
	cmp r0, #0
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	cmp r5, #0
	bne _022F8EF0
	mov r0, r6
	bl strlen
	mov r5, r0
_022F8EF0:
	ldr r1, [r7, #0xc]
	ldr r0, [r7, #8]
	add r4, r1, r5
	cmp r4, r0
	blt _022F8F6C
_022F8F04:
	ldr r0, [r7, #0x18]
	cmp r0, #0
	beq _022F8F30
	ldr r0, [r7]
	mov r1, #1
	str r1, [r0, #0x120]
	ldr r0, [r7]
	mov r1, #2
	str r1, [r0, #0x3c]
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F30:
	ldr r1, [r7, #0x14]
	mov r0, r7
	bl ghiResizeBuffer
	cmp r0, #0
	bne _022F8F60
	ldr r0, [r7]
	mov r2, #1
	str r2, [r0, #0x120]
	ldr r1, [r7]
	mov r0, #0
	str r2, [r1, #0x3c]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022F8F60:
	ldr r0, [r7, #8]
	cmp r4, r0
	bge _022F8F04
_022F8F6C:
	ldr r3, [r7, #4]
	ldr r0, [r7, #0xc]
	mov r1, r6
	mov r2, r5
	add r0, r3, r0
	bl memcpy
	str r4, [r7, #0xc]
	ldr r0, [r7, #4]
	mov r1, #0
	strb r1, [r0, r4]
	mov r0, #1
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end ghiAppendDataToBuffer

	arm_func_start ghiEncryptDataToBuffer
ghiEncryptDataToBuffer: ; 0x022F8F9C
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #0xc
	mov r6, #0
	movs sl, r0
	str r6, [sp, #8]
	mov sb, r1
	mov r8, r2
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp sb, #0
	addeq sp, sp, #0xc
	moveq r0, r6
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	cmp r8, #0
	addlt sp, sp, #0xc
	movlt r0, r6
	ldmltia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r0, [sl, #0x20]
	cmp r0, #0
	addne sp, sp, #0xc
	movne r0, r6
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl]
	ldr r0, [r1, #0x194]
	cmp r0, #0
	ldrne r0, [r1, #0x19c]
	cmpne r0, #0
	bne _022F9028
	mov r0, sl
	mov r1, sb
	mov r2, r8
	bl ghiAppendDataToBuffer
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F9028:
	cmp r8, #0
	bne _022F903C
	mov r0, sb
	bl strlen
	mov r8, r0
_022F903C:
	cmp r8, #0
	addeq sp, sp, #0xc
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	ldr r5, _022F910C ; =0x00003F01
	sub r0, r1, r0
	str r0, [sp, #8]
	add r4, sp, #8
_022F9064:
	ldr r1, [sl, #0xc]
	ldmia sl, {r0, r2}
	add r1, r2, r1
	stmia sp, {r1, r4}
	cmp r8, r5
	movlt r7, r8
	ldr ip, [r0, #0x1a8]
	mov r3, r8
	add r1, r0, #0x190
	add r2, sb, r6
	movge r7, r5
	blx ip
	cmp r0, #2
	bne _022F90CC
	ldr r1, [sl, #0x14]
	mov r0, sl
	bl ghiResizeBuffer
	cmp r0, #0
	addeq sp, sp, #0xc
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [sl, #8]
	ldr r0, [sl, #0xc]
	sub r0, r1, r0
	str r0, [sp, #8]
	b _022F90F8
_022F90CC:
	cmp r0, #1
	bne _022F90EC
	ldr r1, [sl, #8]
	ldr r0, [sp, #8]
	add r6, r6, r7
	sub r0, r1, r0
	str r0, [sl, #0xc]
	b _022F90F8
_022F90EC:
	add sp, sp, #0xc
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
_022F90F8:
	cmp r6, r8
	blt _022F9064
	mov r0, #1
	add sp, sp, #0xc
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	.align 2, 0
_022F910C: .word 0x00003F01
	arm_func_end ghiEncryptDataToBuffer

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

	arm_func_start ghiAppendCharToBuffer
ghiAppendCharToBuffer: ; 0x022F9190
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
	bl ghiResizeBuffer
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
	arm_func_end ghiAppendCharToBuffer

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

	arm_func_start ghiResetBuffer
ghiResetBuffer: ; 0x022F9284
	mov r2, #0
	str r2, [r0, #0xc]
	str r2, [r0, #0x10]
	ldr r1, [r0, #0x20]
	cmp r1, #0
	ldreq r0, [r0, #4]
	streqb r2, [r0]
	bx lr
	arm_func_end ghiResetBuffer

	arm_func_start ghiSendBufferedData
ghiSendBufferedData: ; 0x022F92A4
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	sub sp, sp, #8
	mov r7, r0
	mov r6, #0
	add r5, sp, #4
	add r4, sp, #0
	mvn r8, #0
_022F92C0:
	ldr r0, [r7, #0x4c]
	mov r1, r6
	mov r2, r5
	mov r3, r4
	bl GSISocketSelect
	cmp r0, r8
	beq _022F92F0
	cmp r0, #1
	bne _022F9328
	ldr r1, [sp]
	cmp r1, #0
	beq _022F9328
_022F92F0:
	mov r1, #1
	mov r2, #5
	str r1, [r7, #0x120]
	sub r1, r2, #6
	cmp r0, r1
	str r2, [r7, #0x3c]
	movne r0, #0
	bne _022F9318
	ldr r0, [r7, #0x4c]
	bl GOAGetLastError
_022F9318:
	add sp, sp, #8
	str r0, [r7, #0x50]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9328:
	cmp r0, #1
	blt _022F933C
	ldr r0, [sp, #4]
	cmp r0, #0
	bne _022F9348
_022F933C:
	add sp, sp, #8
	mov r0, #1
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
_022F9348:
	ldr r3, [r7, #0x64]
	ldr r1, [r7, #0x58]
	ldr r2, [r7, #0x60]
	mov r0, r7
	add r1, r1, r3
	sub r2, r2, r3
	bl ghiDoSend
	cmp r0, r8
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, r7, r8, pc}
	ldr r1, [r7, #0x64]
	add r1, r1, r0
	str r1, [r7, #0x64]
	ldr r0, [r7, #0x60]
	cmp r1, r0
	blt _022F92C0
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	arm_func_end ghiSendBufferedData

	arm_func_start ghiReadDataFromBufferFixed
ghiReadDataFromBufferFixed: ; 0x022F9398
	stmdb sp!, {r3, r4, r5, lr}
	movs r4, r2
	mov r5, r0
	moveq r0, #1
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0xc]
	cmp r0, r4
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	ldr ip, [r5, #4]
	ldr r3, [r5, #0x10]
	mov r0, r1
	add r1, ip, r3
	bl memcpy
	ldr r1, [r5, #0x10]
	mov r0, #1
	add r1, r1, r4
	str r1, [r5, #0x10]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end ghiReadDataFromBufferFixed
