	.include "asm/macros.inc"
	.include "include/socl_ssl.inc"

	.text

	arm_func_start SOCL_EnableSsl
SOCL_EnableSsl: ; 0x022CF9CC
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	bl SOCL_SocketIsInvalid
	cmp r0, #0
	mvnne r0, #0x1b
	ldmneia sp!, {r3, r4, r5, pc}
	ldrsb r0, [r5, #0x73]
	mov r1, #1
	cmp r0, #0
	cmpne r0, #4
	movne r1, #0
	cmp r1, #0
	mvneq r0, #0x1b
	ldmeqia sp!, {r3, r4, r5, pc}
	cmp r5, #0
	mov r1, #0
	beq _022CFA20
	ldrsh r0, [r5, #0x70]
	tst r0, #1
	movne r1, #1
_022CFA20:
	cmp r1, #0
	mvneq r0, #0x26
	ldmeqia sp!, {r3, r4, r5, pc}
	ldrsh r0, [r5, #0x70]
	tst r0, #2
	mvnne r0, #0x1b
	ldmneia sp!, {r3, r4, r5, pc}
	mov r0, r5
	mov r1, r4
	bl SOCLi_ExecEnableSslCommand
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end SOCL_EnableSsl

	arm_func_start SOCLi_ExecEnableSslCommand
SOCLi_ExecEnableSslCommand: ; 0x022CFA4C
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r4, r1
	ldr r0, _022CFA84 ; =SOCLi_EnableSslCallBack
	mov r1, r5
	mov r2, #1
	bl SOCLi_CreateCommandPacket
	movs r1, r0
	mvneq r0, #0x20
	ldmeqia sp!, {r3, r4, r5, pc}
	mov r0, r5
	str r4, [r1, #0x10]
	bl SOCLi_ExecCommandPacketInRecvPipe
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CFA84: .word SOCLi_EnableSslCallBack
	arm_func_end SOCLi_ExecEnableSslCommand

	arm_func_start SOCLi_EnableSslCallBack
SOCLi_EnableSslCallBack: ; 0x022CFA88
	stmdb sp!, {r3, r4, r5, r6, r7, lr}
	mov r7, r0
	ldr r4, [r7, #4]
	ldr r5, [r4, #0x64]
	add r0, r5, #0xe0
	ldr r6, [r5, #0xc4]
	bl OS_LockMutex
	ldr r1, [r7, #0x10]
	cmp r1, #0
	beq _022CFAC8
	mov r0, #1
	str r1, [r6, #0xc]
	bl CPS_SetSsl
	mov r0, #4
	strb r0, [r4, #0x73]
	b _022CFADC
_022CFAC8:
	mov r0, #0
	strb r0, [r4, #0x73]
	bl CPS_SetSsl
	mov r0, #0
	str r0, [r6, #0xc]
_022CFADC:
	add r0, r5, #0xe0
	bl OS_UnlockMutex
	mov r0, #0
	ldmia sp!, {r3, r4, r5, r6, r7, pc}
	arm_func_end SOCLi_EnableSslCallBack

