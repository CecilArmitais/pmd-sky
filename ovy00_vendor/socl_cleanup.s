	.include "asm/macros.inc"
	.include "include/socl_cleanup.inc"

	.text

	arm_func_start SOCL_Cleanup
SOCL_Cleanup: ; 0x022CEC18
	stmdb sp!, {r3, r4, r5, lr}
	ldr r1, _022CECAC ; =SOCLiRequestedIP
	ldr r0, [r1]
	cmp r0, #0
	ldreq r0, _022CECB0 ; =CPSMyIp
	ldreq r0, [r0]
	streq r0, [r1]
	bl SOCL_CalmDown
	mvn r4, #0x19
	cmp r0, r4
	bne _022CEC5C
	mov r5, #0x64
_022CEC48:
	mov r0, r5
	bl OS_Sleep
	bl SOCL_CalmDown
	cmp r0, r4
	beq _022CEC48
_022CEC5C:
	bl SOCLi_CleanupCommandPacketQueue
	movs r4, r0
	bmi _022CECA4
	bl CPS_Cleanup
	mov r0, #0
	bl CPS_SetScavengerCallback
	ldr r0, _022CECB4 ; =SOCLiConfigPtr
	ldr r1, [r0]
	ldr r0, [r1, #0x28]
	cmp r0, #0
	bne _022CEC98
	ldr r0, _022CECB8 ; =SOCLiCPSConfig
	ldr r1, [r1, #0x1c]
	ldr r0, [r0, #0x1c]
	blx r1
_022CEC98:
	ldr r0, _022CECB4 ; =SOCLiConfigPtr
	mov r1, #0
	str r1, [r0]
_022CECA4:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CECAC: .word SOCLiRequestedIP
_022CECB0: .word CPSMyIp
_022CECB4: .word SOCLiConfigPtr
_022CECB8: .word SOCLiCPSConfig
	arm_func_end SOCL_Cleanup

	arm_func_start SOCL_CloseAll
SOCL_CloseAll: ; 0x022CECBC
	stmdb sp!, {r4, r5, r6, lr}
	ldr r4, _022CED58 ; =SOCLiUDPSendSocket
	ldr r5, _022CED5C ; =SOCLiSocketList
_022CECC8:
	bl OS_DisableInterrupts
	ldr r6, [r5]
	cmp r6, #0
	beq _022CECFC
	ldr r2, [r4]
_022CECDC:
	cmp r6, r2
	beq _022CECF0
	ldrsh r1, [r6, #0x70]
	tst r1, #0x10
	beq _022CECFC
_022CECF0:
	ldr r6, [r6, #0x7c]
	cmp r6, #0
	bne _022CECDC
_022CECFC:
	bl OS_RestoreInterrupts
	cmp r6, #0
	beq _022CED14
	mov r0, r6
	bl SOCL_Close
	b _022CECC8
_022CED14:
	ldr r0, _022CED5C ; =SOCLiSocketList
	ldr r1, [r0]
	cmp r1, #0
	beq _022CED3C
	ldr r0, _022CED58 ; =SOCLiUDPSendSocket
	ldr r0, [r0]
	cmp r1, r0
	ldreq r0, [r1, #0x7c]
	cmpeq r0, #0
	bne _022CED50
_022CED3C:
	ldr r0, _022CED60 ; =SOCLiSocketListTrash
	ldr r0, [r0]
	cmp r0, #0
	moveq r0, #0
	ldmeqia sp!, {r4, r5, r6, pc}
_022CED50:
	mvn r0, #0x19
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022CED58: .word SOCLiUDPSendSocket
_022CED5C: .word SOCLiSocketList
_022CED60: .word SOCLiSocketListTrash
	arm_func_end SOCL_CloseAll

	arm_func_start SOCL_CalmDown
SOCL_CalmDown: ; 0x022CED64
	stmdb sp!, {r4, lr}
	ldr r0, _022CEDDC ; =SOCLiUDPSendSocket
	ldr r0, [r0]
	cmp r0, #0
	beq _022CEDB8
	bl SOCL_CloseAll
	movs r4, r0
	bne _022CEDB0
	ldr r0, _022CEDDC ; =SOCLiUDPSendSocket
	ldr r0, [r0]
	bl SOCL_Close
	ldr r0, _022CEDDC ; =SOCLiUDPSendSocket
	ldr r0, [r0]
	bl SOCL_IsClosed
	cmp r0, #0
	ldrne r0, _022CEDDC ; =SOCLiUDPSendSocket
	movne r1, #0
	strne r1, [r0]
	mvn r4, #0x19
_022CEDB0:
	bl SOCLi_TrashSocket
	b _022CEDD4
_022CEDB8:
	bl CPS_CalmDown
	cmp r0, #0
	mvneq r4, #0x19
	beq _022CEDD4
	mov r0, #0
	bl WCM_SetRecvDCFCallback
	mov r4, #0
_022CEDD4:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CEDDC: .word SOCLiUDPSendSocket
	arm_func_end SOCL_CalmDown

