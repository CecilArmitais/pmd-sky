	.include "asm/macros.inc"
	.include "include/socl_shutdown.inc"

	.text

	arm_func_start SOCL_Shutdown
SOCL_Shutdown: ; 0x022CE7C4
	stmdb sp!, {r3, r4, r5, lr}
	mov r4, r0
	bl SOCL_SocketIsInvalid
	cmp r0, #0
	mvnne r0, #0x1b
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r4, #0
	mov r1, #0
	beq _022CE7F4
	ldrsh r0, [r4, #0x70]
	tst r0, #1
	movne r1, #1
_022CE7F4:
	cmp r1, #0
	mvneq r0, #0x26
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsh r0, [r4, #0x70]
	tst r0, #4
	beq _022CE818
	ldrsh r0, [r4, #0x70]
	tst r0, #8
	beq _022CE820
_022CE818:
	mvn r0, #0x37
	ldmia sp!, {r3, r4, r5, pc}
_022CE820:
	ldrsh r0, [r4, #0x70]
	orr r0, r0, #8
	strh r0, [r4, #0x70]
	ldr r5, [r4, #0x68]
	cmp r5, #0
	ldrne r1, [r5, #0x10c]
	cmpne r1, #0
	beq _022CE864
	ldrsb r2, [r4, #0x72]
	ldr r0, _022CE86C ; =SOCLi_ShutdownCallBack
	bl SOCLi_CreateCommandPacket
	movs r1, r0
	mvneq r0, #0x20
	ldmeqia sp!, {r3, r4, r5, pc}
	ldr r0, [r5, #0x10c]
	bl SOCLi_ExecCommandPacketInSendPipe
	ldmia sp!, {r3, r4, r5, pc}
_022CE864:
	mov r0, #0
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CE86C: .word SOCLi_ShutdownCallBack
	arm_func_end SOCL_Shutdown

	arm_func_start SOCLi_ShutdownCallBack
SOCLi_ShutdownCallBack: ; 0x022CE870
	stmdb sp!, {r3, lr}
	ldr r0, [r0, #4]
	mov r1, #1
	ldrsb r0, [r0, #0x73]
	cmp r0, #0
	cmpne r0, #4
	movne r1, #0
	cmp r1, #0
	beq _022CE898
	bl CPS_TcpShutdown
_022CE898:
	mov r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end SOCLi_ShutdownCallBack

