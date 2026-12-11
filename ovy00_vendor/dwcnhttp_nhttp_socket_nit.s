	.include "asm/macros.inc"
	.include "include/dwcnhttp_nhttp_socket_nit.inc"

	.text

	arm_local_func_start SslAuthCallback
SslAuthCallback: ; 0x022F298C
	tst r0, #0x8000
	bicne r0, r0, #0x8000
	bx lr
	arm_func_end SslAuthCallback

	arm_func_start NHTTPi_SetSSLseed
NHTTPi_SetSSLseed: ; 0x022F2998
	stmdb sp!, {r3, lr}
	ldr r0, _022F29B4 ; =ssl_seed
	bl OS_GetLowEntropyData
	ldr r0, _022F29B4 ; =ssl_seed
	mov r1, #0x20
	bl CPS_SslAddRandomSeed
	ldmia sp!, {r3, pc}
	.align 2, 0
_022F29B4: .word ssl_seed
	arm_func_end NHTTPi_SetSSLseed

	arm_func_start NHTTPi_SocOpen
NHTTPi_SocOpen: ; 0x022F29B8
	stmdb sp!, {r3, r4, r5, lr}
	mov r5, r0
	mov r0, #2
	mov r1, #1
	mov r2, #0
	bl SOC_Socket
	movs r4, r0
	bmi _022F2A2C
	ldr r0, [r5, #8]
	cmp r0, #0
	beq _022F2A2C
	bl NHTTPi_SetSSLseed
	ldr r1, [r5, #0x1c]
	ldr r0, [r5, #0x20]
	ldr r2, _022F2A34 ; =SslAuthCallback
	str r1, [r0, #0x814]
	ldr r3, [r5, #0x18]
	ldr r1, [r5, #0x20]
	mov r0, r4
	str r3, [r1, #0x818]
	ldr r1, [r5, #0x20]
	str r2, [r1, #0x810]
	ldr r1, [r5, #0x20]
	bl SOCL_EnableSsl
	cmp r0, #0
	bge _022F2A2C
	mov r0, r4
	bl SOC_Close
	mvn r4, #0
_022F2A2C:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2A34: .word SslAuthCallback
	arm_func_end NHTTPi_SocOpen

	arm_func_start NHTTPi_SocClose
NHTTPi_SocClose: ; 0x022F2A38
	ldr ip, _022F2A44 ; =SOC_Close
	mov r0, r1
	bx ip
	.align 2, 0
_022F2A44: .word SOC_Close
	arm_func_end NHTTPi_SocClose

	arm_func_start NHTTPi_SocCloseWait
NHTTPi_SocCloseWait: ; 0x022F2A48
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r1
	mov r0, r6
	bl SOC_Close
	mvn r4, #0x19
	cmp r0, r4
	ldmneia sp!, {r4, r5, r6, pc}
	mov r5, #0x1f4
_022F2A68:
	mov r0, r5
	bl OS_Sleep
	mov r0, r6
	bl SOC_Close
	cmp r0, r4
	beq _022F2A68
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end NHTTPi_SocCloseWait

	arm_func_start NHTTPi_SocConnect
NHTTPi_SocConnect: ; 0x022F2A84
	stmdb sp!, {r3, r4, r5, lr}
	sub sp, sp, #8
	mov r3, r3, lsl #0x10
	mov r3, r3, lsr #0x10
	mov ip, r3, asr #8
	mov r4, r0
	mov r5, #8
	mov lr, #2
	mov r3, r3, lsl #8
	mov r0, r1
	and ip, ip, #0xff
	and r1, r3, #0xff00
	orr r3, ip, r1
	add r1, sp, #0
	strb r5, [sp]
	strb lr, [sp, #1]
	strh r3, [sp, #2]
	str r2, [sp, #4]
	bl SOC_Connect
	cmp r0, #0
	bge _022F2AF0
	ldr r0, [r4, #4]
	add sp, sp, #8
	cmp r0, #0
	ldrne r0, _022F2AFC ; =0xFFFFFC16
	mvneq r0, #0x3e8
	ldmia sp!, {r3, r4, r5, pc}
_022F2AF0:
	mov r0, #0
	add sp, sp, #8
	ldmia sp!, {r3, r4, r5, pc}
	.align 2, 0
_022F2AFC: .word 0xFFFFFC16
	arm_func_end NHTTPi_SocConnect

	arm_func_start NHTTPi_SocRecv
NHTTPi_SocRecv: ; 0x022F2B00
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	mov r1, r2
	mov r2, r3
	ldr r3, [sp, #8]
	bl SOC_Recv
	cmp r0, #0
	ldmgeia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	ldrne r0, _022F2B48 ; =0xFFFFFC16
	ldmneia sp!, {r4, pc}
	mvn r1, #0x37
	cmp r0, r1
	moveq r0, #0
	mvnne r0, #0x3e8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2B48: .word 0xFFFFFC16
	arm_func_end NHTTPi_SocRecv

	arm_func_start NHTTPi_SocSend
NHTTPi_SocSend: ; 0x022F2B4C
	stmdb sp!, {r4, lr}
	mov r4, r0
	mov r0, r1
	mov r1, r2
	mov r2, r3
	ldr r3, [sp, #8]
	bl SOC_Send
	cmp r0, #0
	ldmgeia sp!, {r4, pc}
	ldr r1, [r4, #4]
	cmp r1, #0
	ldrne r0, _022F2B94 ; =0xFFFFFC16
	ldmneia sp!, {r4, pc}
	mvn r1, #0x37
	cmp r0, r1
	moveq r0, #0
	mvnne r0, #0x3e8
	ldmia sp!, {r4, pc}
	.align 2, 0
_022F2B94: .word 0xFFFFFC16
	arm_func_end NHTTPi_SocSend

	arm_func_start NHTTPi_SocCancel
NHTTPi_SocCancel: ; 0x022F2B98
	stmdb sp!, {r3, lr}
	cmp r1, #0
	ldmltia sp!, {r3, pc}
	mov r0, r1
	mov r1, #2
	bl SOC_Shutdown
	ldmia sp!, {r3, pc}
	arm_func_end NHTTPi_SocCancel

	.bss

ssl_seed:
	.space 0x20
