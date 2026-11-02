	.include "asm/macros.inc"
	.include "fnd_heapcommon.inc"

	.text

	arm_func_start FindContainHeap
FindContainHeap: ; 0x02329738
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r1
	mov r1, #0
	mov r6, r0
	bl NNS_FndGetNextListObject
	movs r4, r0
	beq _02329798
_02329754:
	ldr r0, [r4, #0x18]
	cmp r0, r5
	bhi _02329784
	ldr r0, [r4, #0x1c]
	cmp r5, r0
	bhs _02329784
	mov r1, r5
	add r0, r4, #0xc
	bl FindContainHeap
	cmp r0, #0
	moveq r0, r4
	ldmia sp!, {r4, r5, r6, pc}
_02329784:
	mov r0, r6
	mov r1, r4
	bl NNS_FndGetNextListObject
	movs r4, r0
	bne _02329754
_02329798:
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end FindContainHeap

	arm_func_start FindListContainHeap
FindListContainHeap: ; 0x023297A0
	stmdb sp!, {r4, lr}
	ldr r4, _023297C4 ; =ov02_023544C4
	mov r1, r0
	mov r0, r4
	bl FindContainHeap
	cmp r0, #0
	addne r4, r0, #0xc
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_023297C4: .word ov02_023544C4
	arm_func_end FindListContainHeap

	arm_func_start NNSi_FndInitHeapHead
NNSi_FndInitHeapHead: ; 0x023297C8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrh r0, [sp, #8]
	str r1, [r4]
	mov ip, #0
	str r2, [r4, #0x18]
	bic r1, ip, #0xff
	and r0, r0, #0xff
	orr r2, r1, r0
	str r3, [r4, #0x1c]
	add r0, r4, #0xc
	mov r1, #4
	str r2, [r4, #0x20]
	bl NNS_FndInitList
	ldr r0, _0232983C ; =ov02_023544C0
	ldr r0, [r0]
	cmp r0, #0
	bne _02329828
	ldr r0, _02329840 ; =ov02_023544C4
	mov r1, #4
	bl NNS_FndInitList
	ldr r0, _0232983C ; =ov02_023544C0
	mov r1, #1
	str r1, [r0]
_02329828:
	mov r0, r4
	bl FindListContainHeap
	mov r1, r4
	bl NNS_FndAppendListObject
	ldmia sp!, {r4, pc}
	.align 2, 0
_0232983C: .word ov02_023544C0
_02329840: .word ov02_023544C4
	arm_func_end NNSi_FndInitHeapHead

	arm_func_start NNSi_FndFinalizeHeap
NNSi_FndFinalizeHeap: ; 0x02329844
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl FindListContainHeap
	mov r1, r4
	bl NNS_FndRemoveListObject
	ldmia sp!, {r4, pc}
	arm_func_end NNSi_FndFinalizeHeap
