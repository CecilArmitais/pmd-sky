	.include "asm/macros.inc"
	.include "fnd_list.inc"

	.text

	arm_func_start NNS_FndAppendListObject
NNS_FndAppendListObject: ; 0x023295A4
	stmdb sp!, {r3, lr}
	ldr r2, [r0]
	cmp r2, #0
	bne _023295BC
	bl SetFirstObject
	ldmia sp!, {r3, pc}
_023295BC:
	ldrh ip, [r0, #0xa]
	ldr r3, [r0, #4]
	mov r2, #0
	str r3, [r1, ip]
	add r3, r1, ip
	str r2, [r3, #4]
	ldrh r2, [r0, #0xa]
	ldr r3, [r0, #4]
	add r2, r3, r2
	str r1, [r2, #4]
	str r1, [r0, #4]
	ldrh r1, [r0, #8]
	add r1, r1, #1
	strh r1, [r0, #8]
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndAppendListObject

	arm_func_start NNS_FndPrependListObject
NNS_FndPrependListObject: ; 0x023295F8
	stmdb sp!, {r3, lr}
	ldr r2, [r0]
	cmp r2, #0
	bne _02329610
	bl SetFirstObject
	ldmia sp!, {r3, pc}
_02329610:
	ldrh r3, [r0, #0xa]
	mov r2, #0
	str r2, [r1, r3]
	ldr r2, [r0]
	add r3, r1, r3
	str r2, [r3, #4]
	ldrh r2, [r0, #0xa]
	ldr r3, [r0]
	str r1, [r3, r2]
	str r1, [r0]
	ldrh r1, [r0, #8]
	add r1, r1, #1
	strh r1, [r0, #8]
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndPrependListObject

	arm_func_start NNS_FndInsertListObject
NNS_FndInsertListObject: ; 0x02329648
	stmdb sp!, {r3, lr}
	cmp r1, #0
	bne _02329660
	mov r1, r2
	bl NNS_FndAppendListObject
	ldmia sp!, {r3, pc}
_02329660:
	ldr r3, [r0]
	cmp r1, r3
	bne _02329678
	mov r1, r2
	bl NNS_FndPrependListObject
	ldmia sp!, {r3, pc}
_02329678:
	ldrh lr, [r0, #0xa]
	ldr r3, [r1, lr]
	add ip, r2, lr
	str r3, [r2, lr]
	str r1, [ip, #4]
	add r3, r3, lr
	str r2, [r3, #4]
	ldrh r3, [r0, #0xa]
	str r2, [r1, r3]
	ldrh r1, [r0, #8]
	add r1, r1, #1
	strh r1, [r0, #8]
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndInsertListObject

	arm_func_start NNS_FndRemoveListObject
NNS_FndRemoveListObject: ; 0x023296AC
	stmdb sp!, {r3, lr}
	ldrh ip, [r0, #0xa]
	ldr r3, [r1, ip]
	add lr, r1, ip
	cmp r3, #0
	ldreq r1, [lr, #4]
	streq r1, [r0]
	ldrne r2, [lr, #4]
	addne r1, r3, ip
	strne r2, [r1, #4]
	ldr r3, [lr, #4]
	cmp r3, #0
	ldreq r1, [lr]
	streq r1, [r0, #4]
	ldrneh r1, [r0, #0xa]
	ldrne r2, [lr]
	strne r2, [r3, r1]
	mov r1, #0
	str r1, [lr]
	str r1, [lr, #4]
	ldrh r1, [r0, #8]
	sub r1, r1, #1
	strh r1, [r0, #8]
	ldmia sp!, {r3, pc}
	arm_func_end NNS_FndRemoveListObject

	arm_func_start Nns_FndGetNextListObject
Nns_FndGetNextListObject: ; 0x0232970C
	cmp r1, #0
	ldreq r0, [r0]
	ldrneh r0, [r0, #0xa]
	addne r0, r1, r0
	ldrne r0, [r0, #4]
	bx lr
	arm_func_end Nns_FndGetNextListObject

	arm_func_start Nns_FndGetPrevListObject
Nns_FndGetPrevListObject: ; 0x02329724
	cmp r1, #0
	ldreq r0, [r0, #4]
	ldrneh r0, [r0, #0xa]
	ldrne r0, [r1, r0]
	bx lr
	arm_func_end Nns_FndGetPrevListObject
