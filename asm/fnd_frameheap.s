	.include "asm/macros.inc"
	.include "fnd_frameheap.inc"

	.text

	arm_func_start InitFrameHeap
InitFrameHeap: ; 0x02329E04
	stmdb sp!, {r3, r4, lr}
	sub sp, sp, #4
	mov r3, r1
	mov r4, r0
	str r2, [sp]
	ldr r1, _02329E48 ; =0x46524D48
	add r2, r4, #0x30
	bl NNSi_FndInitHeapHead
	ldr r0, [r4, #0x18]
	mov r1, #0
	str r0, [r4, #0x24]
	ldr r2, [r4, #0x1c]
	mov r0, r4
	str r2, [r4, #0x28]
	str r1, [r4, #0x2c]
	add sp, sp, #4
	ldmia sp!, {r3, r4, pc}
	.align 2, 0
_02329E48: .word 0x46524D48
	arm_func_end InitFrameHeap

	arm_func_start FrmHeap_AllocFromHead
FrmHeap_AllocFromHead: ; 0x02329E4C
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	ldr r3, [r4]
	sub r0, r2, #1
	mvn r2, r0
	add r0, r0, r3
	and r5, r2, r0
	ldr r0, [r4, #4]
	add r6, r1, r5
	cmp r6, r0
	movhi r0, #0
	ldmhiia sp!, {r4, r5, r6, pc}
	ldr r0, [r4, #-4]
	sub r2, r6, r3
	and r0, r0, #0xff
	tst r0, #1
	beq _02329E9C
	mov r1, r3
	mov r0, #0
	bl MIi_CpuClear32
_02329E9C:
	mov r0, r5
	str r6, [r4]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end FrmHeap_AllocFromHead

	arm_func_start FrmHeap_AllocFromTail
FrmHeap_AllocFromTail: ; 0x02329EA8
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	ldr r3, [r4, #4]
	sub r0, r2, #1
	mvn r2, r0
	sub r1, r3, r1
	ldr r0, [r4]
	and r5, r2, r1
	cmp r5, r0
	movlo r0, #0
	ldmloia sp!, {r3, r4, r5, pc}
	ldr r0, [r4, #-4]
	sub r2, r3, r5
	and r0, r0, #0xff
	tst r0, #1
	beq _02329EF4
	mov r1, r5
	mov r0, #0
	bl MIi_CpuClear32
_02329EF4:
	mov r0, r5
	str r5, [r4, #4]
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end FrmHeap_AllocFromTail

	arm_func_start FrmHeap_FreeHead
FrmHeap_FreeHead: ; 0x02329F00
	ldr r2, [r0, #0x18]
	mov r1, #0
	str r2, [r0, #0x24]
	str r1, [r0, #0x2c]
	bx lr
	arm_func_end FrmHeap_FreeHead

	arm_func_start FrmHeap_FreeTail
FrmHeap_FreeTail: ; 0x02329F14
	ldr r2, [r0, #0x2c]
	cmp r2, #0
	beq _02329F34
_02329F20:
	ldr r1, [r0, #0x1c]
	str r1, [r2, #8]
	ldr r2, [r2, #0xc]
	cmp r2, #0
	bne _02329F20
_02329F34:
	ldr r1, [r0, #0x1c]
	str r1, [r0, #0x28]
	bx lr
	arm_func_end FrmHeap_FreeTail

	arm_func_start NNS_FndCreateFrmHeapEx
NNS_FndCreateFrmHeapEx: ; 0x02329F40
	stmdb sp!, {r3, lr}
	add r1, r1, r0
	add r0, r0, #3
	bic r1, r1, #3
	bic r0, r0, #3
	cmp r0, r1
	bhi _02329F68
	sub r3, r1, r0
	cmp r3, #0x30
	bhs _02329F70
_02329F68:
	mov r0, #0
	ldmia sp!, {r3, pc}
_02329F70:
	bl InitFrameHeap
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndCreateFrmHeapEx

	arm_func_start NNS_FndDestroyFrmHeap
NNS_FndDestroyFrmHeap: ; 0x02329F78
	ldr ip, _02329F80 ; =NNSi_FndFinalizeHeap
	bx ip
	.align 2, 0
_02329F80: .word NNSi_FndFinalizeHeap
	arm_func_end NNS_FndDestroyFrmHeap

	arm_func_start NNS_FndAllocFromFrmHeapEx
NNS_FndAllocFromFrmHeapEx: ; 0x02329F84
	stmdb sp!, {r3, lr}
	cmp r1, #0
	moveq r1, #1
	add r1, r1, #3
	cmp r2, #0
	bic r1, r1, #3
	add r0, r0, #0x24
	blt _02329FAC
	bl FrmHeap_AllocFromHead
	ldmia sp!, {r3, pc}
_02329FAC:
	rsb r2, r2, #0
	bl FrmHeap_AllocFromTail
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndAllocFromFrmHeapEx

	arm_func_start Nns_FndFreeToFrmHeap
Nns_FndFreeToFrmHeap: ; 0x02329FB8
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r1
	mov r5, r0
	tst r4, #1
	beq _02329FD0
	bl FrmHeap_FreeHead
_02329FD0:
	tst r4, #2
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl FrmHeap_FreeTail
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end Nns_FndFreeToFrmHeap
