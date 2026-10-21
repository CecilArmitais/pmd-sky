	.include "asm/macros.inc"
	.include "include/socl_list.inc"

	.text

	arm_func_start SOCLi_SocketRegister
SOCLi_SocketRegister: ; 0x022CF09C
	ldr ip, _022CF0AC ; =SOCLi_SocketRegisterList
	mov r1, r0
	ldr r0, _022CF0B0 ; =ov00_0232692C
	bx ip
	.align 2, 0
_022CF0AC: .word SOCLi_SocketRegisterList
_022CF0B0: .word ov00_0232692C
	arm_func_end SOCLi_SocketRegister

	arm_func_start SOCLi_SocketRegisterList
SOCLi_SocketRegisterList: ; 0x022CF0B4
	ldr r2, [r0]
	str r2, [r1, #0x7c]
	str r1, [r0]
	bx lr
	arm_func_end SOCLi_SocketRegisterList

	arm_func_start SOCLi_SocketRegisterTrash
SOCLi_SocketRegisterTrash: ; 0x022CF0C4
	ldr ip, _022CF0D4 ; =SOCLi_SocketRegisterList
	mov r1, r0
	ldr r0, _022CF0D8 ; =ov00_02326930
	bx ip
	.align 2, 0
_022CF0D4: .word SOCLi_SocketRegisterList
_022CF0D8: .word ov00_02326930
	arm_func_end SOCLi_SocketRegisterTrash

	arm_func_start SOCLi_SocketUnregister
SOCLi_SocketUnregister: ; 0x022CF0DC
	ldr ip, _022CF0EC ; =SOCLi_SocketUnregisterList
	mov r1, r0
	ldr r0, _022CF0F0 ; =ov00_0232692C
	bx ip
	.align 2, 0
_022CF0EC: .word SOCLi_SocketUnregisterList
_022CF0F0: .word ov00_0232692C
	arm_func_end SOCLi_SocketUnregister

	arm_func_start SOCLi_SocketUnregisterList
SOCLi_SocketUnregisterList: ; 0x022CF0F4
	stmdb sp!, {r4, lr}
	mov r4, r1
	bl SOCLi_SocketGetNextPtr
	cmp r0, #0
	ldrne r1, [r4, #0x7c]
	strne r1, [r0]
	ldmia sp!, {r4, pc}
	arm_func_end SOCLi_SocketUnregisterList

	arm_func_start SOCLi_SocketGetNextPtr
SOCLi_SocketGetNextPtr: ; 0x022CF110
	ldr r2, [r0]
	cmp r2, #0
	beq _022CF134
_022CF11C:
	cmp r2, r1
	bxeq lr
	add r0, r2, #0x7c
	ldr r2, [r2, #0x7c]
	cmp r2, #0
	bne _022CF11C
_022CF134:
	mov r0, #0
	bx lr
	arm_func_end SOCLi_SocketGetNextPtr

	arm_func_start SOCLi_SocketUnregisterTrash
SOCLi_SocketUnregisterTrash: ; 0x022CF13C
	ldr ip, _022CF14C ; =SOCLi_SocketUnregisterList
	mov r1, r0
	ldr r0, _022CF150 ; =ov00_02326930
	bx ip
	.align 2, 0
_022CF14C: .word SOCLi_SocketUnregisterList
_022CF150: .word ov00_02326930
	arm_func_end SOCLi_SocketUnregisterTrash

	arm_func_start SOCL_SocketIsInvalid
SOCL_SocketIsInvalid: ; 0x022CF154
	stmdb sp!, {r3, lr}
	mov r1, r0
	cmp r1, #0
	ble _022CF174
	ldr r0, _022CF184 ; =ov00_0232692C
	bl SOCLi_SocketGetNextPtr
	cmp r0, #0
	bne _022CF17C
_022CF174:
	mov r0, #1
	ldmia sp!, {r3, pc}
_022CF17C:
	mov r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CF184: .word ov00_0232692C
	arm_func_end SOCL_SocketIsInvalid

	arm_func_start SOCL_SocketIsInTrash
SOCL_SocketIsInTrash: ; 0x022CF188
	stmdb sp!, {r3, lr}
	mov r1, r0
	ldr r0, _022CF1A8 ; =ov00_02326930
	bl SOCLi_SocketGetNextPtr
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	.align 2, 0
_022CF1A8: .word ov00_02326930
	arm_func_end SOCL_SocketIsInTrash

