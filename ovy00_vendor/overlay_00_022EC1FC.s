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

	arm_func_start DWCi_SendReliable
DWCi_SendReliable: ; 0x022EC4F0
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, lr}
	sub sp, sp, #8
	mov r7, r1
	mov r8, r0
	mov r0, r7
	mov r6, r2
	mov r5, r3
	bl DWCs_GetTransConnection
	mov r4, r0
	mov r0, r7
	mov r1, r8
	bl DWCi_IsSendableReliable
	cmp r0, #0
	addeq sp, sp, #8
	moveq r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, #1
	strb r0, [r4, #0x1c]
	str r6, [r4]
	mov r0, #0
	str r0, [r4, #0xc]
	add r0, sp, #0
	mov r1, r8
	mov r2, r5
	str r5, [r4, #0x14]
	bl DWCs_EncodeHeader
	add r1, sp, #0
	mov r0, r7
	mov r2, #8
	mov r3, #1
	bl DWCs_Send
	ldr r0, _022EC60C ; =ov00_023276C8
	ldr r0, [r0]
	add r0, r0, #0x600
	ldrh sb, [r0, #0x10]
	mov r0, r7
	cmp r5, sb
	movle sb, r5
	bl DWCs_GetOutgoingBufferFreeSize
	cmp sb, r0
	addgt sp, sp, #8
	movgt r0, #1
	ldmgtia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	mov r0, r7
	mov r1, r6
	mov r2, sb
	mov r3, #1
	bl DWCs_Send
	ldr r0, [r4, #0xc]
	add r1, r0, sb
	str r1, [r4, #0xc]
	ldr r0, [r4, #0x14]
	cmp r1, r0
	bne _022EC600
	mov r2, #0
	strb r2, [r4, #0x1c]
	str r2, [r4]
	str r2, [r4, #0xc]
	ldr r1, _022EC60C ; =ov00_023276C8
	str r2, [r4, #0x14]
	ldr r1, [r1]
	ldr r2, [r1, #0x600]
	cmp r2, #0
	beq _022EC600
	cmp r8, #1
	bne _022EC600
	mov r1, r7
	blx r2
_022EC600:
	mov r0, #1
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, pc}
	.align 2, 0
_022EC60C: .word ov00_023276C8
	arm_func_end DWCi_SendReliable

	arm_func_start DWCs_EncodeHeader
DWCs_EncodeHeader: ; 0x022EC610
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	ldr r1, _022EC63C ; =ov00_0231A2C0
	add r0, r6, #6
	mov r2, #2
	bl strncpy
	strh r5, [r6, #4]
	str r4, [r6]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022EC63C: .word ov00_0231A2C0
	arm_func_end DWCs_EncodeHeader

	arm_func_start DWCs_DecodeHeader
DWCs_DecodeHeader: ; 0x022EC640
	stmdb sp!, {r3, lr}
	sub sp, sp, #8
	add r1, sp, #0
	mov r2, #8
	bl MI_CpuCopy8
	ldr r1, _022EC678 ; =ov00_0231A2C0
	add r0, sp, #6
	mov r2, #2
	bl memcmp
	cmp r0, #0
	ldreqh r0, [sp, #4]
	movne r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EC678: .word ov00_0231A2C0
	arm_func_end DWCs_DecodeHeader

	arm_func_start DWCs_GetRequiredHeaderSize
DWCs_GetRequiredHeaderSize: ; 0x022EC67C
	cmp r0, #2
	cmpne r0, #3
	cmpne r0, #4
	bne _022EC694
	mov r0, #0xc
	bx lr
_022EC694:
	mov r0, #8
	bx lr
	arm_func_end DWCs_GetRequiredHeaderSize

	arm_func_start Dwci_InitTransport
Dwci_InitTransport: ; 0x022EC69C
	stmdb sp!, {r3, lr}
	ldr r3, _022EC6D0 ; =ov00_023276C8
	ldr r2, _022EC6D4 ; =0x00000614
	mov r1, #0
	str r0, [r3]
	bl MI_CpuFill8
	ldr r0, _022EC6D0 ; =ov00_023276C8
	ldr r1, _022EC6D8 ; =0x000005B9
	ldr r0, [r0]
	add r0, r0, #0x600
	strh r1, [r0, #0x10]
	bl vct_cleanup_packet_buffer
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EC6D0: .word ov00_023276C8
_022EC6D4: .word 0x00000614
_022EC6D8: .word 0x000005B9
	arm_func_end Dwci_InitTransport

	arm_func_start DWCi_RecvCallback
DWCi_RecvCallback: ; 0x022EC6DC
	stmdb sp!, {r3, lr}
	ldr ip, _022EC714 ; =ov00_023276C8
	ldr ip, [ip]
	cmp ip, #0
	ldmeqia sp!, {r3, pc}
	cmp r1, #0
	cmpne r2, #0
	ldmeqia sp!, {r3, pc}
	cmp r3, #0
	beq _022EC70C
	bl DWCs_HandleReliableMessage
	ldmia sp!, {r3, pc}
_022EC70C:
	bl DWCs_HandleUnreliableMessage
	ldmia sp!, {r3, pc}
	.align 2, 0
_022EC714: .word ov00_023276C8
	arm_func_end DWCi_RecvCallback

	arm_func_start DWCi_PingCallback
DWCi_PingCallback: ; 0x022EC718
	stmdb sp!, {r4, lr}
	ldr r2, _022EC754 ; =ov00_023276C8
	mov r4, r1
	ldr r1, [r2]
	ldr r1, [r1, #0x60c]
	cmp r1, #0
	ldmeqia sp!, {r4, pc}
	bl DWCi_GetConnectionAID
	ldr r2, _022EC754 ; =ov00_023276C8
	mov r1, r0
	ldr r2, [r2]
	mov r0, r4
	ldr r2, [r2, #0x60c]
	blx r2
	ldmia sp!, {r4, pc}
	.align 2, 0
_022EC754: .word ov00_023276C8
	arm_func_end DWCi_PingCallback

	arm_func_start Dwci_TransportProcess
Dwci_TransportProcess: ; 0x022EC758
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	ldr r0, _022EC8E8 ; =ov00_023276C8
	ldr r0, [r0]
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	add r0, sp, #0
	bl Dwc_GetAidList
	mov r7, r0
	mov r8, #0
	cmp r7, #0
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r4, _022EC8E8 ; =ov00_023276C8
	mov fp, r8
_022EC78C:
	ldr r0, [sp]
	ldrb sb, [r0, r8]
	bl Dwci_ProcessReliableQueue
	mov r0, sb
	bl Dwc_IsValidAid
	cmp r0, #0
	beq _022EC824
	mov r0, sb
	bl DWCs_GetTransConnection
	ldr r1, [r4]
	mov r6, r0
	ldr r0, [r1, #0x608]
	cmp r0, #0
	ldrne r0, [r6, #0x2c]
	cmpne r0, #0
	beq _022EC824
	bl OS_GetTick
	mov sl, r1
	ldr r2, [r6, #0x24]
	mov r5, r0
	subs r2, r5, r2
	ldr r1, [r6, #0x28]
	mov r0, r2, lsl #6
	sbc r1, sl, r1
	mov r1, r1, lsl #6
	orr r1, r1, r2, lsr #26
	ldr r2, _022EC8EC ; =0x000082EA
	mov r3, #0
	bl _ll_udiv
	ldr r1, [r6, #0x2c]
	cmp r0, r1
	bls _022EC824
	ldr r1, [r4]
	mov r0, sb
	ldr r1, [r1, #0x608]
	blx r1
	str r5, [r6, #0x24]
	str sl, [r6, #0x28]
_022EC824:
	bl Dwc_GetMyAid
	cmp sb, r0
	beq _022EC8D8
	mov r0, sb
	bl DWCs_GetSendState
	cmp r0, #1
	bne _022EC8D8
	mov r0, sb
	bl DWCs_GetTransConnection
	mov r5, r0
	ldr r0, [r4]
	ldr r2, [r5, #0x14]
	add r0, r0, #0x600
	ldr r1, [r5, #0xc]
	ldrh r6, [r0, #0x10]
	sub r0, r2, r1
	cmp r0, r6
	movle r6, r0
	mov r0, sb
	bl DWCs_GetOutgoingBufferFreeSize
	cmp r0, r6
	blt _022EC8D8
	ldr r3, [r5]
	ldr r1, [r5, #0xc]
	mov r0, sb
	add r1, r3, r1
	mov r2, r6
	mov r3, #1
	bl DWCs_Send
	ldr r0, [r5, #0xc]
	add r1, r0, r6
	str r1, [r5, #0xc]
	ldr r0, [r5, #0x14]
	cmp r1, r0
	bne _022EC8D8
	strb fp, [r5, #0x1c]
	str fp, [r5]
	str fp, [r5, #0xc]
	str fp, [r5, #0x14]
	ldr r1, [r4]
	ldr r2, [r1, #0x600]
	cmp r2, #0
	beq _022EC8D8
	mov r1, sb
	blx r2
_022EC8D8:
	add r8, r8, #1
	cmp r8, r7
	blt _022EC78C
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_022EC8E8: .word ov00_023276C8
_022EC8EC: .word 0x000082EA
	arm_func_end Dwci_TransportProcess

	arm_func_start Dwci_ClearTransConnection
Dwci_ClearTransConnection: ; 0x022EC8F0
	ldr r2, _022EC978 ; =ov00_023276C8
	ldr r3, [r2]
	cmp r3, #0
	bxeq lr
	mov r1, #0x30
	mul r1, r0, r1
	add r3, r3, r1
	mov r0, #0
	str r0, [r3, #0xc]
	ldr r3, [r2]
	add r3, r3, r1
	str r0, [r3, #0x10]
	ldr r3, [r2]
	add r3, r3, r1
	str r0, [r3, #0x14]
	ldr r3, [r2]
	add r3, r3, r1
	str r0, [r3, #0x18]
	ldr r3, [r2]
	add r3, r3, r1
	strb r0, [r3, #0x1c]
	ldr r3, [r2]
	add r3, r3, r1
	str r0, [r3, #4]
	ldr r3, [r2]
	add r3, r3, r1
	str r0, [r3, #8]
	ldr r3, [r2]
	add r3, r3, r1
	strb r0, [r3, #0x1d]
	ldr r2, [r2]
	add r1, r2, r1
	strh r0, [r1, #0x22]
	bx lr
	.align 2, 0
_022EC978: .word ov00_023276C8
	arm_func_end Dwci_ClearTransConnection

	arm_func_start Dwci_ShutdownTransport
Dwci_ShutdownTransport: ; 0x022EC97C
	ldr r0, _022EC990 ; =ov00_023276C8
	mov r1, #0
	ldr ip, _022EC994 ; =Dwci_CleanupReliableQueue
	str r1, [r0]
	bx ip
	.align 2, 0
_022EC990: .word ov00_023276C8
_022EC994: .word Dwci_CleanupReliableQueue
	arm_func_end Dwci_ShutdownTransport

	arm_func_start DWCs_GetTransConnection
DWCs_GetTransConnection: ; 0x022EC998
	ldr r2, _022EC9AC ; =ov00_023276C8
	mov r1, #0x30
	ldr r2, [r2]
	mla r0, r1, r0, r2
	bx lr
	.align 2, 0
_022EC9AC: .word ov00_023276C8
	arm_func_end DWCs_GetTransConnection

	arm_func_start DWCs_GetSendState
DWCs_GetSendState: ; 0x022EC9B0
	ldr r2, _022EC9C8 ; =ov00_023276C8
	mov r1, #0x30
	ldr r2, [r2]
	mla r1, r0, r1, r2
	ldrb r0, [r1, #0x1c]
	bx lr
	.align 2, 0
_022EC9C8: .word ov00_023276C8
	arm_func_end DWCs_GetSendState

	arm_func_start DWCs_GetRecvState
DWCs_GetRecvState: ; 0x022EC9CC
	ldr r2, _022EC9E4 ; =ov00_023276C8
	mov r1, #0x30
	ldr r2, [r2]
	mla r1, r0, r1, r2
	ldrb r0, [r1, #0x1d]
	bx lr
	.align 2, 0
_022EC9E4: .word ov00_023276C8
	arm_func_end DWCs_GetRecvState

	arm_func_start DWCs_Send
DWCs_Send: ; 0x022EC9E8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r3
	mov r7, r1
	mov r6, r2
	bl DWCi_GetGT2Connection
	mov r4, r0
	cmp r5, #0
	beq _022ECA58
	bl Dwci_ProcessReliableQueue
	cmp r0, #0
	beq _022ECA30
	mov r0, r4
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl Gt2Send
	cmp r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
_022ECA30:
	mov r0, r4
	mov r1, r7
	mov r2, r6
	bl Dwci_InsertReliableQueue
	cmp r0, #0
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	ldr r1, _022ECA6C ; =0xFFFE82A2
	mov r0, #6
	bl DWCi_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022ECA58:
	mov r1, r7
	mov r2, r6
	mov r3, r5
	bl Gt2Send
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022ECA6C: .word 0xFFFE82A2
	arm_func_end DWCs_Send

	arm_func_start DWCs_HandleReliableMessage
DWCs_HandleReliableMessage: ; 0x022ECA70
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r2
	bl DWCi_GetConnectionAID
	mov r4, r0
	bl DWCs_GetRecvState
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022ECB4C
_022ECA94: ; jump table
	b _022ECAA8 ; case 0
	b _022ECAD4 ; case 1
	b _022ECAE8 ; case 2
	b _022ECAFC ; case 3
	b _022ECB10 ; case 4
_022ECAA8:
	mov r0, r6
	bl DWCs_DecodeHeader
	cmp r0, #2
	ldmloia sp!, {r4, r5, r6, pc}
	cmp r0, #4
	ldmhiia sp!, {r4, r5, r6, pc}
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl DWCs_RecvDataHeader
	ldmia sp!, {r4, r5, r6, pc}
_022ECAD4:
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl DWCs_RecvDataHeader
	ldmia sp!, {r4, r5, r6, pc}
_022ECAE8:
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl DWCs_RecvDataBody
	ldmia sp!, {r4, r5, r6, pc}
_022ECAFC:
	mov r0, r4
	mov r1, r6
	mov r2, r5
	bl DWCs_RecvSystemDataBody
	ldmia sp!, {r4, r5, r6, pc}
_022ECB10:
	mov r0, #0x30
	mul ip, r4, r0
	ldr r0, _022ECB5C ; =ov00_023276C8
	mov r3, #1
	ldr r1, [r0]
	mov r2, #0
	add r1, r1, ip
	strb r3, [r1, #0x1d]
	ldr r1, [r0]
	add r1, r1, ip
	str r2, [r1, #0x10]
	ldr r0, [r0]
	add r0, r0, ip
	str r2, [r0, #0x18]
	ldmia sp!, {r4, r5, r6, pc}
_022ECB4C:
	ldr r1, _022ECB60 ; =0xFFFE82B6
	mov r0, #6
	bl DWCi_SetError
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022ECB5C: .word ov00_023276C8
_022ECB60: .word 0xFFFE82B6
	arm_func_end DWCs_HandleReliableMessage

	arm_func_start DWCs_HandleUnreliableMessage
DWCs_HandleUnreliableMessage: ; 0x022ECB64
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r5, r2
	bl DWCi_GetConnectionAID
	ldr r2, _022ECBE0 ; =ov00_023276C8
	mov r1, #0x30
	ldr r2, [r2]
	mla r4, r0, r1, r2
	ldr r1, [r4, #4]
	cmp r1, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r1, [r4, #8]
	cmp r1, r5
	ldmltia sp!, {r4, r5, r6, pc}
	ldr r3, [r2, #0x604]
	cmp r3, #0
	beq _022ECBB4
	mov r1, r6
	mov r2, r5
	blx r3
_022ECBB4:
	ldr r0, _022ECBE0 ; =ov00_023276C8
	ldr r0, [r0]
	ldr r0, [r0, #0x608]
	cmp r0, #0
	ldrne r0, [r4, #0x2c]
	cmpne r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	bl OS_GetTick
	str r0, [r4, #0x24]
	str r1, [r4, #0x28]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022ECBE0: .word ov00_023276C8
	arm_func_end DWCs_HandleUnreliableMessage

	arm_func_start DWCs_RecvDataHeader
DWCs_RecvDataHeader: ; 0x022ECBE4
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	ldr r4, _022ECCA8 ; =ov00_023276C8
	mov r3, #0x30
	ldr r4, [r4]
	mov r7, r1
	mla r4, r0, r3, r4
	mov r6, r2
	bl DWCs_GetRecvState
	strb r0, [r4, #0x1e]
	mov r0, r7
	bl DWCs_DecodeHeader
	mov r5, r0
	cmp r5, #4
	addls pc, pc, r5, lsl #2
	b _022ECC9C
_022ECC24: ; jump table
	b _022ECC9C ; case 0
	b _022ECC38 ; case 1
	b _022ECC94 ; case 2
	b _022ECC94 ; case 3
	b _022ECC94 ; case 4
_022ECC38:
	cmp r6, #8
	addne sp, sp, #8
	ldmneia sp!, {r3, r4, r5, r6, r7, pc}
	add r1, sp, #0
	mov r0, r7
	mov r2, #8
	bl MI_CpuCopy8
	ldr r1, [sp]
	mov r0, #0
	str r1, [r4, #0x18]
	str r0, [r4, #0x10]
	ldr r0, [r4, #4]
	cmp r0, #0
	beq _022ECC88
	ldr r1, [r4, #8]
	ldr r0, [r4, #0x18]
	cmp r1, r0
	movge r0, #2
	strgeb r0, [r4, #0x1d]
	bge _022ECC9C
_022ECC88:
	mov r0, #4
	strb r0, [r4, #0x1d]
	b _022ECC9C
_022ECC94:
	mov r0, #3
	strb r0, [r4, #0x1d]
_022ECC9C:
	strh r5, [r4, #0x22]
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022ECCA8: .word ov00_023276C8
	arm_func_end DWCs_RecvDataHeader

	arm_func_start DWCs_RecvDataBody
DWCs_RecvDataBody: ; 0x022ECCAC
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	ldr r3, _022ECD88 ; =ov00_023276C8
	mov r7, r0
	ldr r4, [r3]
	mov r3, #0x30
	mla r4, r7, r3, r4
	mov r6, r1
	mov r5, r2
	bl DWCs_GetRecvState
	cmp r0, #2
	bne _022ECD10
	ldr r3, [r4, #0x10]
	ldr r0, [r4, #8]
	add r1, r3, r5
	cmp r1, r0
	ble _022ECCFC
	ldr r1, _022ECD8C ; =0xFFFE82AC
	mov r0, #6
	bl DWCi_SetError
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022ECCFC:
	ldr r1, [r4, #4]
	mov r0, r6
	mov r2, r5
	add r1, r1, r3
	bl MI_CpuCopy8
_022ECD10:
	ldr r0, [r4, #0x10]
	add r0, r0, r5
	str r0, [r4, #0x10]
	ldr r2, [r4, #0x18]
	cmp r0, r2
	bne _022ECD5C
	mov r0, #1
	strb r0, [r4, #0x1d]
	mov r1, #0
	str r1, [r4, #0x10]
	ldr r0, _022ECD88 ; =ov00_023276C8
	str r1, [r4, #0x18]
	ldr r0, [r0]
	ldr r3, [r0, #0x604]
	cmp r3, #0
	beq _022ECD5C
	ldr r1, [r4, #4]
	mov r0, r7
	blx r3
_022ECD5C:
	ldr r0, _022ECD88 ; =ov00_023276C8
	ldr r0, [r0]
	ldr r0, [r0, #0x608]
	cmp r0, #0
	ldrne r0, [r4, #0x2c]
	cmpne r0, #0
	ldmeqia sp!, {r3, r4, r5, r6, r7, pc}
	bl OS_GetTick
	str r0, [r4, #0x24]
	str r1, [r4, #0x28]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022ECD88: .word ov00_023276C8
_022ECD8C: .word 0xFFFE82AC
	arm_func_end DWCs_RecvDataBody

	arm_func_start DWCs_RecvSystemDataBody
DWCs_RecvSystemDataBody: ; 0x022ECD90
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl DWCs_GetTransConnection
	ldrb r1, [r0, #0x1e]
	strb r1, [r0, #0x1d]
	ldrh r1, [r0, #0x22]
	cmp r1, #2
	cmpne r1, #3
	cmpne r1, #4
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r2, r4
	bl DWCi_ProcessMatchSynPacket
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCs_RecvSystemDataBody

	arm_func_start DWCs_GetOutgoingBufferFreeSize
DWCs_GetOutgoingBufferFreeSize: ; 0x022ECDCC
	stmdb sp!, {r3, lr}
	bl DWCi_GetGT2Connection
	bl gt2GetOutgoingBufferFreeSpace
	ldr r1, _022ECDEC ; =0xFFFFFDF9
	add r0, r0, r1
	cmp r0, #0
	movle r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022ECDEC: .word 0xFFFFFDF9
	arm_func_end DWCs_GetOutgoingBufferFreeSize

