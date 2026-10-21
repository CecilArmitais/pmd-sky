	.include "asm/macros.inc"
	.include "include/overlay_00_022EC1FC.inc"

	.text

	arm_func_start Dwci_CleanupReliableQueue
Dwci_CleanupReliableQueue: ; 0x022EC1FC
	stmdb sp!, {r4, r5, r6, r7, r8, lr}
	ldr r4, _022EC260 ; =ov00_023276C0
	ldr r8, [r4]
	cmp r8, #0
	beq _022EC24C
	mov r7, #4
	mov r6, r7
	mov r5, #0
_022EC21C:
	ldr r1, [r8, #0xc]
	mov r0, r7
	str r1, [r4]
	ldmib r8, {r1, r2}
	bl DWC_Free
	mov r0, r6
	mov r1, r8
	mov r2, r5
	bl DWC_Free
	ldr r8, [r4]
	cmp r8, #0
	bne _022EC21C
_022EC24C:
	ldr r0, _022EC260 ; =ov00_023276C0
	mov r1, #0
	str r1, [r0]
	str r1, [r0, #4]
	ldmia sp!, {r4, r5, r6, r7, r8, pc}
	.align 2, 0
_022EC260: .word ov00_023276C0
	arm_func_end Dwci_CleanupReliableQueue

	arm_func_start Dwci_IsReliableQueueFree
Dwci_IsReliableQueueFree: ; 0x022EC264
	ldr r0, _022EC27C ; =ov00_023276C0
	ldr r0, [r0, #4]
	cmp r0, #0x6000
	movlt r0, #1
	movge r0, #0
	bx lr
	.align 2, 0
_022EC27C: .word ov00_023276C0
	arm_func_end Dwci_IsReliableQueueFree

	arm_func_start Dwci_ProcessReliableQueue
Dwci_ProcessReliableQueue: ; 0x022EC280
	ldr ip, _022EC28C ; =Dwci_ProcessReliableQueueEx
	ldr r0, _022EC290 ; =Gt2Send
	bx ip
	.align 2, 0
_022EC28C: .word Dwci_ProcessReliableQueueEx
_022EC290: .word Gt2Send
	arm_func_end Dwci_ProcessReliableQueue

	arm_func_start Dwci_ProcessReliableQueueEx
Dwci_ProcessReliableQueueEx: ; 0x022EC294
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r4, _022EC370 ; =ov00_023276C0
	mov sl, r0
	ldr r8, [r4]
	cmp r8, #0
	beq _022EC31C
	mov r5, #0
	mov r6, #1
	mov fp, #4
	mov r7, r5
_022EC2BC:
	mov sb, r7
_022EC2C0:
	mov r3, r6
	ldmia r8, {r0, r1, r2}
	blx sl
	cmp r0, #0
	bne _022EC300
	ldr r2, [r4, #4]
	ldr r1, [r8, #8]
	mov r0, fp
	sub r1, r2, r1
	str r1, [r4, #4]
	ldmib r8, {r1, r2}
	bl DWC_Free
	str r5, [r8, #4]
	str r5, [r8, #8]
	str r5, [r8]
	b _022EC30C
_022EC300:
	add sb, sb, #1
	cmp sb, #3
	blt _022EC2C0
_022EC30C:
	cmp sb, #3
	ldrne r8, [r8, #0xc]
	cmpne r8, #0
	bne _022EC2BC
_022EC31C:
	ldr r4, _022EC370 ; =ov00_023276C0
	ldr r1, [r4]
	cmp r1, #0
	beq _022EC360
	mov r6, #4
	mov r5, #0
_022EC334:
	ldr r0, [r1, #4]
	cmp r0, #0
	bne _022EC360
	ldr r3, [r1, #0xc]
	mov r0, r6
	mov r2, r5
	str r3, [r4]
	bl DWC_Free
	ldr r1, [r4]
	cmp r1, #0
	bne _022EC334
_022EC360:
	cmp r1, #0
	moveq r0, #1
	movne r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EC370: .word ov00_023276C0
	arm_func_end Dwci_ProcessReliableQueueEx

	arm_func_start Dwci_InsertReliableQueue
Dwci_InsertReliableQueue: ; 0x022EC374
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _022EC458 ; =ov00_023276C0
	mov r5, r2
	ldr r2, [r3, #4]
	ldr r4, _022EC45C ; =ov00_023276C0
	mov r7, r0
	add r0, r2, r5
	cmp r0, #0x8000
	mov r6, r1
	movgt r0, #0
	ldmgtia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r0, [r3]
	cmp r0, #0
	beq _022EC3BC
_022EC3AC:
	add r4, r0, #0xc
	ldr r0, [r0, #0xc]
	cmp r0, #0
	bne _022EC3AC
_022EC3BC:
	mov r0, #4
	mov r1, #0x10
	bl DWC_Alloc
	str r0, [r4]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	mov r1, r5
	mov r0, #4
	bl DWC_Alloc
	ldr r1, [r4]
	str r0, [r1, #4]
	ldr r1, [r4]
	ldr r0, [r1, #4]
	cmp r0, #0
	bne _022EC414
	mov r0, #4
	mov r2, #0x10
	bl DWC_Free
	mov r0, #0
	str r0, [r4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022EC414:
	str r7, [r1]
	ldr r0, [r4]
	mov r2, #0
	str r5, [r0, #8]
	ldr r1, [r4]
	mov r0, r6
	str r2, [r1, #0xc]
	ldr r1, [r4]
	mov r2, r5
	ldr r1, [r1, #4]
	bl MI_CpuCopy8
	ldr r1, _022EC458 ; =ov00_023276C0
	mov r0, #1
	ldr r2, [r1, #4]
	add r2, r2, r5
	str r2, [r1, #4]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022EC458: .word ov00_023276C0
_022EC45C: .word ov00_023276C0
	arm_func_end Dwci_InsertReliableQueue

	arm_func_start DWCi_IsSendableReliable
DWCi_IsSendableReliable: ; 0x022EC460
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	mov r5, r1
	bl DWCi_IsError
	cmp r0, #0
	bne _022EC4A0
	cmp r5, #1
	bne _022EC490
	mov r0, r4
	bl Dwc_IsValidAid
	cmp r0, #0
	beq _022EC4A0
_022EC490:
	mov r0, r4
	bl Dwci_IsValidAid
	cmp r0, #0
	bne _022EC4A8
_022EC4A0:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
_022EC4A8:
	mov r0, r4
	bl DWCs_GetSendState
	cmp r0, #1
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r4
	bl DWCs_GetOutgoingBufferFreeSize
	mov r4, r0
	mov r0, r5
	bl DWCs_GetRequiredHeaderSize
	cmp r4, r0
	movlt r0, #0
	ldmltia sp!, {r3, r4, r5, pc}
	bl Dwci_IsReliableQueueFree
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_IsSendableReliable

