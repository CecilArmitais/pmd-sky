	.include "asm/macros.inc"
	.include "include/socl_startup.inc"

	.text

	arm_func_start SOCL_Startup
SOCL_Startup: ; 0x022CCD90
	stmdb sp!, {r4, lr}
	mov r4, r0
	ldr r0, _022CCDC4 ; =_02000BF4
	bl OSi_ReferSymbol
	ldr r0, _022CCDC8 ; =ov00_02318868
	ldr r1, [r0]
	cmp r1, #0
	movne r0, #0
	ldmneia sp!, {r4, pc}
	str r4, [r0]
	bl SOCLi_StartupCPS
	bl SOCLi_StartupSOCL
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CCDC4: .word _02000BF4
_022CCDC8: .word ov00_02318868
	arm_func_end SOCL_Startup

	arm_func_start SOCLi_StartupSOCL
SOCLi_StartupSOCL: ; 0x022CCDCC
	stmdb sp!, {r4, lr}
	ldr r0, _022CCE00 ; =ov00_02318868
	ldr r0, [r0]
	ldr r0, [r0, #0x20]
	bl SOCLi_StartupCommandPacketQueue
	movs r4, r0
	bmi _022CCDF8
	ldr r0, _022CCE04 ; =ov00_023188A0
	bl SOCL_CreateSocket
	ldr r1, _022CCE08 ; =ov00_023268C0
	str r0, [r1, #0xc]
_022CCDF8:
	mov r0, r4
	ldmia sp!, {r4, pc}
	.align 2, 0
_022CCE00: .word ov00_02318868
_022CCE04: .word ov00_023188A0
_022CCE08: .word ov00_023268C0
	arm_func_end SOCLi_StartupSOCL

	arm_func_start SOCLi_StartupCPS
SOCLi_StartupCPS: ; 0x022CCE0C
	stmdb sp!, {r3, r4, r5, lr}
	ldr r0, _022CCF40 ; =ov00_02318868
	ldr r4, _022CCF44 ; =ov00_023268D0
	ldr r5, [r0]
	mov r0, r4
	mov r1, #0
	mov r2, #0x30
	bl MI_CpuFill8
	ldr r1, [r5, #0x18]
	ldr r0, _022CCF48 ; =ov00_023268C0
	ldr r2, _022CCF4C ; =SOCL_LinkIsOn
	str r1, [r0, #0x14]
	ldr r3, [r5, #0x1c]
	mov r1, #0
	str r3, [r0, #0x18]
	str r2, [r0, #0x20]
	str r1, [r0, #0x24]
	str r1, [r0, #0x28]
	ldr r1, [r0]
	str r1, [r0, #0x3c]
	ldr r0, [r5, #0x24]
	cmp r0, #0
	moveq r0, #0x4000
	str r0, [r4, #0x20]
	ldr r0, [r5, #0x28]
	cmp r0, #0
	bne _022CCE8C
	ldr r1, _022CCF40 ; =ov00_02318868
	ldr r0, [r4, #0x20]
	ldr r1, [r1]
	ldr r1, [r1, #0x18]
	blx r1
_022CCE8C:
	str r0, [r4, #0x1c]
	ldr r1, [r5, #0x30]
	ldr lr, [r5, #0x34]
	cmp r1, #0
	moveq r1, #0x240
	sub ip, r1, #0x28
	cmp lr, #0
	moveq lr, #0x10c0
	ldr r2, _022CCF50 ; =ov00_02318888
	add r0, lr, lr, lsr #31
	ldr r1, _022CCF54 ; =ov00_023250C8
	mov r3, #0
	strh lr, [r2, #2]
	mov r0, r0, asr #1
	strh r0, [r2, #4]
	str ip, [r4, #0x24]
	str r3, [r1]
	ldr r0, [r5]
	mov r2, #1
	cmp r0, #0
	beq _022CCF00
	ldr r1, _022CCF58 ; =SOCLi_DhcpTimeout
	ldr r0, _022CCF48 ; =ov00_023268C0
	str r3, [r4]
	str r1, [r4, #0xc]
	str r2, [r0, #8]
	ldr r0, [r0, #4]
	str r0, [r4, #0x28]
	b _022CCF14
_022CCF00:
	ldr r0, _022CCF48 ; =ov00_023268C0
	ldr r1, _022CCF5C ; =SOCLi_SetMyIP
	str r3, [r0, #8]
	str r2, [r4]
	str r1, [r4, #0xc]
_022CCF14:
	ldr r0, [r5, #0x2c]
	cmp r0, #0
	moveq r0, #0xb
	bl CPS_SetThreadPriority
	ldr r0, _022CCF60 ; =CPSi_RecvCallbackFunc
	bl WCM_SetRecvDCFCallback
	ldr r0, _022CCF64 ; =SOCLi_TrashSocket
	bl CPS_SetScavengerCallback
	mov r0, r4
	bl CPS_Startup
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022CCF40: .word ov00_02318868
_022CCF44: .word ov00_023268D0
_022CCF48: .word ov00_023268C0
_022CCF4C: .word SOCL_LinkIsOn
_022CCF50: .word ov00_02318888
_022CCF54: .word ov00_023250C8
_022CCF58: .word SOCLi_DhcpTimeout
_022CCF5C: .word SOCLi_SetMyIP
_022CCF60: .word CPSi_RecvCallbackFunc
_022CCF64: .word SOCLi_TrashSocket
	arm_func_end SOCLi_StartupCPS

	arm_func_start SOCLi_SetMyIP
SOCLi_SetMyIP: ; 0x022CCF68
	ldr r0, _022CCFBC ; =ov00_02318868
	ldr r1, _022CCFC0 ; =ov00_023250C8
	ldr ip, [r0]
	ldr r0, _022CCFC4 ; =ov00_02325094
	ldr r3, [ip, #4]
	ldr r2, _022CCFC8 ; =ov00_023250A4
	str r3, [r1]
	ldr r3, [ip, #8]
	ldr r1, _022CCFCC ; =ov00_023250D8
	str r3, [r0]
	ldr r3, [ip, #0xc]
	ldr r0, _022CCFD0 ; =ov00_023268C0
	str r3, [r2]
	ldr r2, [ip, #0x10]
	str r2, [r1]
	ldr r2, [ip, #0x14]
	str r2, [r1, #4]
	ldr r1, [r0, #8]
	orr r1, r1, #2
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022CCFBC: .word ov00_02318868
_022CCFC0: .word ov00_023250C8
_022CCFC4: .word ov00_02325094
_022CCFC8: .word ov00_023250A4
_022CCFCC: .word ov00_023250D8
_022CCFD0: .word ov00_023268C0
	arm_func_end SOCLi_SetMyIP

	arm_func_start SOCLi_DhcpTimeout
SOCLi_DhcpTimeout: ; 0x022CCFD4
	ldr r0, _022CCFE8 ; =ov00_023268C0
	ldr r1, [r0, #8]
	orr r1, r1, #2
	str r1, [r0, #8]
	bx lr
	.align 2, 0
_022CCFE8: .word ov00_023268C0
	arm_func_end SOCLi_DhcpTimeout

	arm_func_start SOCL_LinkIsOn
SOCL_LinkIsOn: ; 0x022CCFEC
	stmdb sp!, {r3, lr}
	bl WCM_GetApMacAddress
	cmp r0, #0
	movne r0, #1
	moveq r0, #0
	ldmia sp!, {r3, pc}
	arm_func_end SOCL_LinkIsOn

