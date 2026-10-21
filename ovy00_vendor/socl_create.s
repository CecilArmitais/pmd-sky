	.include "asm/macros.inc"
	.include "include/socl_create.inc"

	.text

	arm_func_start SOCL_CreateSocket
SOCL_CreateSocket: ; 0x022CD338
	stmdb sp!, {r4, lr}
	bl SOCLi_StartupSocket
	movs r4, r0
	mvneq r0, #0x30
	ldmeqia sp!, {r4, pc}
	ldr r0, _022CD370 ; =SOCLi_CreateSocketCallBack
	mov r1, r4
	mov r2, #1
	bl SOCLi_CreateCommandPacket
	mov r1, r0
	mov r0, r4
	bl SOCLi_ExecCommandPacketInCtrlPipe
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CD370: .word SOCLi_CreateSocketCallBack
	arm_func_end SOCL_CreateSocket

	arm_func_start SOCLi_CreateSocketCallBack
SOCLi_CreateSocketCallBack: ; 0x022CD374
	stmdb sp!, {r4, lr}
	ldr r4, [r0, #4]
	mov r0, r4
	bl CPS_SocRegister
	ldrsb r0, [r4, #0x73]
	ldr r1, [r4, #0x68]
	cmp r0, #4
	addls pc, pc, r0, lsl #2
	b _022CD3D4
_022CD398: ; jump table
	b _022CD3AC ; case 0
	b _022CD3BC ; case 1
	b _022CD3D0 ; case 2
	b _022CD3D4 ; case 3
	b _022CD3AC ; case 4
_022CD3AC:
	add r0, r1, #0x20
	bl CPS_SocDup
	bl CPS_SocUse
	b _022CD3D4
_022CD3BC:
	bl CPS_SocUse
	bl CPS_SocDatagramMode
	ldr r0, _022CD3E4 ; =SOCLi_UdpRecvCallback
	bl CPS_SetUdpCallback
	b _022CD3D4
_022CD3D0:
	bl CPS_SocDatagramMode
_022CD3D4:
	mov r0, #1
	strh r0, [r4, #0x70]
	mov r0, #0
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CD3E4: .word SOCLi_UdpRecvCallback
	arm_func_end SOCLi_CreateSocketCallBack

	arm_func_start SOCLi_StartupSocket
SOCLi_StartupSocket: ; 0x022CD3E8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	bl SOCLi_GetSizeSocket
	mov r4, r0
	bl OS_DisableInterrupts
	ldr r1, _022CD44C ; =SOCLiConfigPtr
	mov r6, r0
	ldr r1, [r1]
	mov r0, r4
	ldr r1, [r1, #0x18]
	blx r1
	movs r5, r0
	beq _022CD43C
	mov r2, r4
	mov r1, #0
	bl MI_CpuFill8
	mov r0, r5
	mov r1, r7
	bl SOCLi_InitSocket
	mov r0, r5
	bl SOCLi_SocketRegister
_022CD43C:
	mov r0, r6
	bl OS_RestoreInterrupts
	mov r0, r5
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CD44C: .word SOCLiConfigPtr
	arm_func_end SOCLi_StartupSocket

	arm_func_start SOCLi_GetSizeSocket
SOCLi_GetSizeSocket: ; 0x022CD450
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrh r0, [r5, #2]
	mov r4, #0x80
	cmp r0, #0
	beq _022CD48C
	add r4, r4, #0x114
	bl SOCLi_RoundUp4
	add r4, r4, r0
	ldrh r0, [r5, #8]
	bl SOCLi_RoundUp4
	add r4, r4, r0
	add r0, r5, #0x10
	bl SOCLi_GetSizeCommandPipe
	add r4, r4, r0
_022CD48C:
	ldrh r0, [r5, #6]
	cmp r0, #0
	beq _022CD4C8
	add r4, r4, #0x110
	bl SOCLi_RoundUp4
	add r4, r4, r0
	ldrh r0, [r5, #0xa]
	bl SOCLi_RoundUp4
	add r4, r4, r0
	ldrh r0, [r5, #0xc]
	bl SOCLi_RoundUp4
	add r4, r4, r0
	add r0, r5, #0x14
	bl SOCLi_GetSizeCommandPipe
	add r4, r4, r0
_022CD4C8:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCLi_GetSizeSocket

	arm_func_start SOCLi_GetSizeCommandPipe
SOCLi_GetSizeCommandPipe: ; 0x022CD4D0
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	ldrb r0, [r5, #3]
	mov r0, r0, lsl #2
	bl SOCLi_RoundUp4
	mov r4, r0
	ldrh r0, [r5]
	bl SOCLi_RoundUp4
	add r0, r4, r0
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCLi_GetSizeCommandPipe

	arm_func_start SOCLi_InitSocket
SOCLi_InitSocket: ; 0x022CD4F8
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r5, r1
	ldrsb r1, [r5]
	mov r6, r0
	add r4, r6, #0x80
	strb r1, [r6, #0x73]
	ldrsb r0, [r5, #1]
	strb r0, [r6, #0x72]
	ldrh r0, [r5, #2]
	cmp r0, #0
	beq _022CD578
	str r4, [r6, #0x64]
	ldrh r2, [r5, #4]
	mov r1, r4
	add r0, r4, #0x114
	strh r2, [r4, #0xfc]
	add r2, r5, #0x10
	mov r7, r4
	bl SOCLi_InitCommandPipe
	ldrh r2, [r5, #2]
	add r1, r6, #0x3c
	bl SOCLi_InitSocketBuffer
	ldrh r2, [r5, #8]
	add r1, r6, #0x50
	bl SOCLi_InitSocketBuffer
	ldrh r3, [r5, #0xe]
	add r1, r7, #0x100
	mov r2, #0
	strh r3, [r1, #0xa]
	str r2, [r7, #0x110]
	mov r4, r0
	str r2, [r7, #0x10c]
_022CD578:
	ldrh r0, [r5, #6]
	cmp r0, #0
	beq _022CD5D8
	str r4, [r6, #0x68]
	mov r1, r4
	str r6, [r4, #0x10c]
	add r0, r4, #0x110
	add r2, r5, #0x14
	mov r7, r4
	bl SOCLi_InitCommandPipe
	ldrh r2, [r5, #6]
	add r1, r6, #0x48
	bl SOCLi_InitSocketBuffer
	ldrh r2, [r5, #0xa]
	add r1, r6, #0x58
	bl SOCLi_InitSocketBuffer
	ldrh r2, [r5, #0xc]
	add r1, r4, #0xf8
	bl SOCLi_InitSocketBuffer
	mov r1, #0
	str r1, [r7, #0x108]
	mov r4, r0
	str r1, [r7, #0x104]
	b _022CD5E8
_022CD5D8:
	ldr r0, _022CD5F0 ; =SOCLiUDPSendSocket
	ldr r0, [r0]
	ldr r0, [r0, #0x68]
	str r0, [r6, #0x68]
_022CD5E8:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CD5F0: .word SOCLiUDPSendSocket
	arm_func_end SOCLi_InitSocket

	arm_func_start SOCLi_InitSocketBuffer
SOCLi_InitSocketBuffer: ; 0x022CD5F4
	stmdb sp!, {r4, lr}
	mov r4, r0
	cmp r2, #0
	moveq r0, #0
	str r0, [r1, #4]
	mov r0, r2
	str r2, [r1]
	bl SOCLi_RoundUp4
	add r0, r4, r0
	ldmia sp!, {r4, pc}
	arm_func_end SOCLi_InitSocketBuffer

	arm_func_start SOCLi_InitCommandPipe
SOCLi_InitCommandPipe: ; 0x022CD61C
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	sub sp, sp, #8
	mov r5, r2
	mov r7, r0
	mov r0, r5
	mov r6, r1
	bl SOCLi_GetSizeCommandPipe
	mov r4, r0
	ldrb r2, [r5, #3]
	mov r0, r6
	mov r1, r7
	bl OS_InitMessageQueue
	add r0, r6, #0xe0
	bl OS_InitMutex
	ldrh r2, [r5]
	add r0, r6, #0x20
	ldr r1, _022CD68C ; =SOCLi_CommandPacketHandler
	str r2, [sp]
	ldrb ip, [r5, #2]
	mov r2, r6
	add r3, r7, r4
	str ip, [sp, #4]
	bl OS_CreateThread
	add r0, r6, #0x20
	bl OS_WakeupThreadDirect
	add r0, r7, r4
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	.align 2, 0
_022CD68C: .word SOCLi_CommandPacketHandler
	arm_func_end SOCLi_InitCommandPipe

