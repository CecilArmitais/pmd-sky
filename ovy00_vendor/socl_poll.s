	.include "asm/macros.inc"
	.include "include/socl_poll.inc"

	.text

	arm_func_start SOCL_GetStatus
SOCL_GetStatus: ; 0x022CEF78
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, #0
	mov r5, r0
	bl SOCL_SocketIsInvalid
	cmp r0, #0
	orrne r4, r4, #0x80
	bne _022CF040
	ldrsh r0, [r5, #0x70]
	tst r0, #0x40
	ldrsb r0, [r5, #0x73]
	orrne r4, r4, #0x20
	cmp r0, #1
	beq _022CEFB8
	ldrsh r0, [r5, #0x70]
	tst r0, #4
	beq _022CEFE8
_022CEFB8:
	bl OS_DisableInterrupts
	mov r6, r0
	mov r0, r5
	bl SOCLi_GetReadBufferOccpiedSize
	cmp r0, #0
	mov r0, r5
	orrgt r4, r4, #1
	bl SOCLi_GetWriteBufferFreeSize
	cmp r0, #0
	mov r0, r6
	orrgt r4, r4, #8
	bl OS_RestoreInterrupts
_022CEFE8:
	ldrsb r0, [r5, #0x73]
	mov r1, #1
	cmp r0, #0
	cmpne r0, #4
	movne r1, #0
	cmp r1, #0
	beq _022CF040
	ldrsh r0, [r5, #0x70]
	tst r0, #4
	ldrneb r0, [r5, #8]
	cmpne r0, #4
	beq _022CF028
	tst r4, #1
	ldreqsh r0, [r5, #0x70]
	biceq r0, r0, #6
	streqh r0, [r5, #0x70]
_022CF028:
	ldrsh r0, [r5, #0x70]
	tst r0, #2
	bne _022CF040
	ldrsh r0, [r5, #0x70]
	tst r0, #4
	orreq r4, r4, #0x40
_022CF040:
	mov r0, r4
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end SOCL_GetStatus

	arm_func_start SOCLi_GetReadBufferOccpiedSize
SOCLi_GetReadBufferOccpiedSize: ; 0x022CF048
	ldr r2, [r0, #0x64]
	mov r3, #0
	cmp r2, #0
	beq _022CF088
	ldrsb r1, [r0, #0x73]
	cmp r1, #1
	bne _022CF074
	ldr r0, [r2, #0x104]
	cmp r0, #0
	ldrneh r3, [r0, #4]
	b _022CF088
_022CF074:
	cmp r1, #0
	cmpne r1, #4
	ldreq r1, [r0, #0x44]
	ldreq r0, [r2, #0xf8]
	subeq r3, r1, r0
_022CF088:
	mov r0, r3
	bx lr
	arm_func_end SOCLi_GetReadBufferOccpiedSize

