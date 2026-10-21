	.include "asm/macros.inc"
	.include "include/socl_bind.inc"

	.text

	arm_func_start SOCL_Bind
SOCL_Bind: ; 0x022CD690
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl SOCL_SocketIsInvalid
	cmp r0, #0
	mvnne r0, #0x1b
	ldmneia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	mov r1, #0
	beq _022CD6C4
	ldrsh r0, [r5, #0x70]
	tst r0, #1
	movne r1, #1
_022CD6C4:
	cmp r1, #0
	mvneq r0, #0x26
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsh r0, [r5, #0x70]
	tst r0, #2
	mvnne r0, #6
	ldmneia sp!, {r3, r4, r5, pc}
	strh r4, [r5, #0x74]
	ldrsb r0, [r5, #0x73]
	cmp r0, #1
	movne r0, #0
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	bl SOCLi_ExecBindCommand
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCL_Bind

	arm_func_start SOCL_Connect
SOCL_Connect: ; 0x022CD700
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r5, r1
	mov r4, r2
	bl SOCL_SocketIsInvalid
	cmp r0, #0
	bne _022CD728
	ldrsh r0, [r6, #0x70]
	tst r0, #8
	beq _022CD730
_022CD728:
	mvn r0, #0x1b
	ldmia sp!, {r4, r5, r6, pc}
_022CD730:
	cmp r6, #0
	mov r1, #0
	beq _022CD748
	ldrsh r0, [r6, #0x70]
	tst r0, #1
	movne r1, #1
_022CD748:
	cmp r1, #0
	mvneq r0, #0x26
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrsb r0, [r6, #0x73]
	mov r1, #1
	cmp r0, #0
	cmpne r0, #4
	movne r1, #0
	cmp r1, #0
	beq _022CD7D4
	ldrsh r0, [r6, #0x70]
	tst r0, #4
	beq _022CD790
	ldrsb r0, [r6, #0x72]
	cmp r0, #1
	mvneq r0, #0x1d
	movne r0, #0
	ldmia sp!, {r4, r5, r6, pc}
_022CD790:
	ldrsh r0, [r6, #0x70]
	tst r0, #2
	beq _022CD7B4
	ldrsh r0, [r6, #0x70]
	tst r0, #0x40
	ldrne r0, [r6, #0x6c]
	ldreq r0, _022CD7E4 ; =ov00_0231886C
	ldreq r0, [r0]
	ldmia sp!, {r4, r5, r6, pc}
_022CD7B4:
	strh r5, [r6, #0x76]
	mov r0, r6
	str r4, [r6, #0x78]
	bl SOCLi_ExecBindCommand
	ldrsb r1, [r6, #0x72]
	cmp r1, #1
	mvnne r0, #0x19
	ldmia sp!, {r4, r5, r6, pc}
_022CD7D4:
	strh r5, [r6, #0x76]
	str r4, [r6, #0x78]
	mov r0, #0
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CD7E4: .word ov00_0231886C
	arm_func_end SOCL_Connect

	arm_func_start SOCLi_ExecBindCommand
SOCLi_ExecBindCommand: ; 0x022CD7E8
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldrsb r2, [r4, #0x72]
	ldr r0, _022CD83C ; =SOCLi_BindCallBack
	mov r1, r4
	bl SOCLi_CreateCommandPacket
	movs r1, r0
	mvneq r0, #0x20
	ldmeqia sp!, {r4, pc}
	ldrh r2, [r4, #0x74]
	mov r0, r4
	strh r2, [r1, #0x10]
	ldrh r2, [r4, #0x76]
	strh r2, [r1, #0x12]
	ldr r2, [r4, #0x78]
	str r2, [r1, #0x14]
	ldrsh r2, [r4, #0x70]
	orr r2, r2, #2
	strh r2, [r4, #0x70]
	bl SOCLi_ExecCommandPacketInRecvPipe
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CD83C: .word SOCLi_BindCallBack
	arm_func_end SOCLi_ExecBindCommand

	arm_func_start SOCLi_BindCallBack
SOCLi_BindCallBack: ; 0x022CD840
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r4, [r7, #4]
	mov r6, #0
	ldr r5, [r4, #0x64]
	add r0, r5, #0xe0
	bl OS_LockMutex
	ldrh r0, [r7, #0x10]
	ldrh r1, [r7, #0x12]
	ldr r2, [r7, #0x14]
	bl CPS_SocBind
	mov r0, r6
	str r0, [r5, #0xf8]
	ldrsb r0, [r7, #0xc]
	cmp r0, #0
	cmpne r0, #4
	bne _022CD88C
	bl CPS_TcpConnect
	mov r6, r0
_022CD88C:
	add r0, r5, #0xe0
	bl OS_UnlockMutex
	cmp r6, #0
	beq _022CD8B0
	ldrsh r1, [r4, #0x70]
	mvn r0, #0x4b
	orr r1, r1, #0x40
	strh r1, [r4, #0x70]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
_022CD8B0:
	ldrsh r1, [r4, #0x70]
	mov r0, #0
	orr r1, r1, #4
	strh r1, [r4, #0x70]
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end SOCLi_BindCallBack

