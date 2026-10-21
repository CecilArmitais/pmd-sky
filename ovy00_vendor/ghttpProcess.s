	.include "asm/macros.inc"
	.include "include/ghttpProcess.inc"

	.text

	arm_func_start GhiDeliverIncomingFileData
GhiDeliverIncomingFileData: ; 0x022FE5F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, [r4, #0x124]
	mov ip, #0
	add r3, r0, r2
	str r3, [r4, #0x124]
	ldr r0, [r4, #0x128]
	mov lr, ip
	cmp r3, r0
	beq _022FE628
	ldr r0, [r4, #0x154]
	cmp r0, #0
	beq _022FE630
_022FE628:
	mov r0, #1
	str r0, [r4, #0x120]
_022FE630:
	ldr r0, [r4, #0xc]
	cmp r0, #0
	bne _022FE65C
	add r0, r4, #0xe4
	bl ghiAppendDataToBuffer
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, pc}
	ldr ip, [r4, #0xe8]
	ldr lr, [r4, #0xf0]
	b _022FE69C
_022FE65C:
	cmp r0, #1
	bne _022FE690
	cmp r2, #0
	beq _022FE684
	mov r0, #1
	str r0, [r4, #0x120]
	mov r0, #0xd
	str r0, [r4, #0x3c]
	mov r0, #0
	ldmia sp!, {r4, pc}
_022FE684:
	mov ip, r1
	mov lr, r2
	b _022FE69C
_022FE690:
	cmp r0, #2
	moveq ip, r1
	moveq lr, r2
_022FE69C:
	mov r0, r4
	mov r1, ip
	mov r2, lr
	bl GhiCallProgressCallback
	mov r0, #1
	ldmia sp!, {r4, pc}
	arm_func_end GhiDeliverIncomingFileData

