	.include "asm/macros.inc"
	.include "include/overlay_00_022CD004.inc"

	.text

	arm_func_start SOCLi_StartupCommandPacketQueue
SOCLi_StartupCommandPacketQueue: ; 0x022CD004
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r0
	mov r0, #0x2c
	mul r1, r4, r0
	ldr r0, _022CD08C ; =ov00_02318868
	mov r2, r4, lsl #2
	add r2, r2, #3
	ldr r0, [r0]
	add r1, r1, #3
	bic r5, r2, #3
	bic r2, r1, #3
	ldr r1, [r0, #0x18]
	add r0, r2, r5
	blx r1
	movs r6, r0
	mvneq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	ldr r0, _022CD090 ; =ov00_02326904
	mov r1, r6
	mov r2, r4
	bl OS_InitMessageQueue
	cmp r4, #0
	add r5, r6, r5
	ble _022CD07C
_022CD064:
	mov r0, r5
	bl SOCLi_FreeCommandPacket
	sub r4, r4, #1
	cmp r4, #0
	add r5, r5, #0x2c
	bgt _022CD064
_022CD07C:
	ldr r1, _022CD094 ; =ov00_02326900
	mov r0, #0
	str r6, [r1]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CD08C: .word ov00_02318868
_022CD090: .word ov00_02326904
_022CD094: .word ov00_02326900
	arm_func_end SOCLi_StartupCommandPacketQueue

	arm_func_start SOCLi_CleanupCommandPacketQueue
SOCLi_CleanupCommandPacketQueue: ; 0x022CD098
	stmdb sp!, {r3, lr}
	ldr r0, _022CD0D8 ; =ov00_02326900
	ldr r2, [r0, #0x20]
	ldr r1, [r0, #0x18]
	cmp r2, r1
	mvnlt r0, #0
	ldmltia sp!, {r3, pc}
	ldr r1, _022CD0DC ; =ov00_02318868
	ldr r0, [r0]
	ldr r1, [r1]
	ldr r1, [r1, #0x1c]
	blx r1
	ldr r1, _022CD0D8 ; =ov00_02326900
	mov r0, #0
	str r0, [r1]
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CD0D8: .word ov00_02326900
_022CD0DC: .word ov00_02318868
	arm_func_end SOCLi_CleanupCommandPacketQueue

	arm_func_start SOCLi_AllocCommandPacket
SOCLi_AllocCommandPacket: ; 0x022CD0E0
	stmdb sp!, {r3, lr}
	mov r2, r0
	ldr r0, _022CD104 ; =ov00_02326904
	add r1, sp, #0
	bl OS_ReceiveMessage
	cmp r0, #0
	ldrne r0, [sp]
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CD104: .word ov00_02326904
	arm_func_end SOCLi_AllocCommandPacket

	arm_func_start SOCLi_CreateCommandPacket
SOCLi_CreateCommandPacket: ; 0x022CD108
	stmdb sp!, {r4, r5, r6, lr}
	mov r4, r2
	mov r6, r0
	mov r0, r4
	mov r5, r1
	bl SOCLi_AllocCommandPacket
	cmp r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
	str r6, [r0]
	str r5, [r0, #4]
	mov r1, #0
	str r1, [r0, #8]
	ldrsb r1, [r5, #0x73]
	strb r1, [r0, #0xc]
	strb r4, [r0, #0xd]
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end SOCLi_CreateCommandPacket

	arm_func_start SOCLi_FreeCommandPacket
SOCLi_FreeCommandPacket: ; 0x022CD148
	stmdb sp!, {r3, lr}
	movs r1, r0
	ldmeqia sp!, {r3, pc}
	ldr r0, _022CD164 ; =ov00_02326904
	mov r2, #0
	bl OS_SendMessage
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CD164: .word ov00_02326904
	arm_func_end SOCLi_FreeCommandPacket

	arm_func_start SOCLi_GetCtrlPipe
SOCLi_GetCtrlPipe: ; 0x022CD168
	ldr r1, [r0, #0x64]
	cmp r1, #0
	ldreq r1, [r0, #0x68]
	mov r0, r1
	bx lr
	arm_func_end SOCLi_GetCtrlPipe

	arm_func_start SOCLi_SendCommandPacket
SOCLi_SendCommandPacket: ; 0x022CD17C
	stmdb sp!, {r3, r4, r5, lr}
	movs r5, r1
	beq _022CD194
	ldrsb r1, [r5, #0xd]
	tst r1, #1
	beq _022CD19C
_022CD194:
	mov r2, #1
	b _022CD1A0
_022CD19C:
	mov r2, #0
_022CD1A0:
	mov r1, r5
	bl OS_SendMessage
	movs r4, r0
	bne _022CD1B8
	mov r0, r5
	bl SOCLi_FreeCommandPacket
_022CD1B8:
	cmp r4, #0
	movne r0, #0
	mvneq r0, #0x29
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCLi_SendCommandPacket

	arm_func_start SOCLi_SendCommandPacketToCtrlPipe
SOCLi_SendCommandPacketToCtrlPipe: ; 0x022CD1C8
	stmdb sp!, {r4, lr}
	mov r4, r1
	bl SOCLi_GetCtrlPipe
	mov r1, r4
	bl SOCLi_SendCommandPacket
	ldmia sp!, {r4, pc}
	arm_func_end SOCLi_SendCommandPacketToCtrlPipe

	arm_func_start SOCLi_ExecCommandPacket
SOCLi_ExecCommandPacket: ; 0x022CD1E0
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #0x28
	mov r4, r1
	ldrsb r2, [r4, #0xd]
	mov r5, r0
	cmp r2, #1
	bne _022CD234
	add r0, sp, #8
	add r1, sp, #0
	mov r2, #1
	bl OS_InitMessageQueue
	add r2, sp, #8
	mov r0, r5
	mov r1, r4
	str r2, [r4, #8]
	bl SOCLi_SendCommandPacket
	add r0, sp, #8
	add r1, sp, #4
	mov r2, #1
	bl OS_ReceiveMessage
	b _022CD244
_022CD234:
	mov r2, #0
	str r2, [r4, #8]
	bl SOCLi_SendCommandPacket
	str r0, [sp, #4]
_022CD244:
	ldr r0, [sp, #4]
	add sp, sp, #0x28
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCLi_ExecCommandPacket

	arm_func_start SOCLi_ExecCommandPacketInRecvPipe
SOCLi_ExecCommandPacketInRecvPipe: ; 0x022CD250
	ldr ip, _022CD25C ; =SOCLi_ExecCommandPacket
	ldr r0, [r0, #0x64]
	bx ip
	.align 2, 0
_022CD25C: .word SOCLi_ExecCommandPacket
	arm_func_end SOCLi_ExecCommandPacketInRecvPipe

	arm_func_start SOCLi_ExecCommandPacketInSendPipe
SOCLi_ExecCommandPacketInSendPipe: ; 0x022CD260
	ldr ip, _022CD26C ; =SOCLi_ExecCommandPacket
	ldr r0, [r0, #0x68]
	bx ip
	.align 2, 0
_022CD26C: .word SOCLi_ExecCommandPacket
	arm_func_end SOCLi_ExecCommandPacketInSendPipe

	arm_func_start SOCLi_ExecCommandPacketInCtrlPipe
SOCLi_ExecCommandPacketInCtrlPipe: ; 0x022CD270
	stmdb sp!, {r4, lr}
	mov r4, r1
	bl SOCLi_GetCtrlPipe
	mov r1, r4
	bl SOCLi_ExecCommandPacket
	ldmia sp!, {r4, pc}
	arm_func_end SOCLi_ExecCommandPacketInCtrlPipe

	arm_func_start Socli_CommandPacketHandler
Socli_CommandPacketHandler: ; 0x022CD288
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, lr}
	sub sp, sp, #4
	mov r4, #0
	mov sb, r0
	mov sl, r4
	add r6, sp, #0
	mov r5, #1
_022CD2A4:
	mov r0, sb
	mov r1, r6
	mov r2, r5
	bl OS_ReadMessage
	ldr r0, [sp]
	cmp r0, #0
	addeq sp, sp, #4
	ldmeqia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	ldr r1, [r0]
	blx r1
	mov r8, r0
	bl OS_DisableInterrupts
	mov r7, r0
	bl OS_DisableScheduler
	mov r0, sb
	mov r1, r4
	mov r2, r4
	bl OS_ReceiveMessage
	ldr r0, [sp]
	ldr r0, [r0, #4]
	cmp r0, #0
	strne r8, [r0, #0x6c]
	ldr r0, [sp]
	ldr r0, [r0, #8]
	cmp r0, #0
	beq _022CD318
	mov r1, r8
	mov r2, sl
	bl OS_SendMessage
_022CD318:
	ldr r0, [sp]
	bl SOCLi_FreeCommandPacket
	bl OS_EnableScheduler
	mov r0, r7
	bl OS_RestoreInterrupts
	b _022CD2A4
	arm_func_end Socli_CommandPacketHandler

	arm_func_start ov00_022CD330
ov00_022CD330: ; 0x022CD330
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, pc}
	arm_func_end ov00_022CD330

