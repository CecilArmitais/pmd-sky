	.include "asm/macros.inc"
	.include "include/dwcac_test.inc"

	.text

	arm_func_start DWCi_AC_ConnectTest
DWCi_AC_ConnectTest: ; 0x022D9B08
	stmdb sp!, {r3, r4, r5, lr}
	bl DWCi_AC_GetPhase
	mov r4, r0
	mov r0, #0x10
	bl DWCi_AC_GetMemPtr
	mov r5, r0
	bl WCM_GetPhase
	cmp r0, #9
	bne _022D9BAC
	sub r0, r4, #0xa
	cmp r0, #5
	addls pc, pc, r0, lsl #2
	b _022D9BFC
_022D9B3C: ; jump table
	b _022D9B54 ; case 0
	b _022D9BA0 ; case 1
	b _022D9B64 ; case 2
	b _022D9B74 ; case 3
	b _022D9B80 ; case 4
	b _022D9B90 ; case 5
_022D9B54:
	mov r0, r5
	bl ConnectTestStart
	mov r4, r0
	b _022D9BFC
_022D9B64:
	mov r0, r5
	bl GetIPAddress
	mov r4, r0
	b _022D9BFC
_022D9B74:
	bl ConnectTestCreate
	mov r4, r0
	b _022D9BFC
_022D9B80:
	mov r0, r5
	bl ConnectTestProcess
	mov r4, r0
	b _022D9BFC
_022D9B90:
	mov r0, r5
	bl ConnectTestEnd
	mov r4, r0
	b _022D9BFC
_022D9BA0:
	bl ConnectTestRetry
	mov r4, r0
	b _022D9BFC
_022D9BAC:
	cmp r4, #0xb
	beq _022D9BD4
	cmp r4, #0xe
	beq _022D9BE0
	cmp r4, #0xf
	bne _022D9BE8
	mov r0, r5
	bl ConnectTestEnd
	mov r4, r0
	b _022D9BFC
_022D9BD4:
	bl ConnectTestRetry
	mov r4, r0
	b _022D9BFC
_022D9BE0:
	bl DWC_Netcheck_Abort
	bl DWC_Netcheck_Destroy
_022D9BE8:
	ldrb r0, [r5, #0xd13]
	mov r1, #2
	mov r4, #0xb
	add r0, r5, r0, lsl #2
	strb r1, [r0, #0x444]
_022D9BFC:
	mov r0, r4
	ldmia sp!, {r3, r4, r5, pc}
	arm_func_end DWCi_AC_ConnectTest

	arm_func_start ConnectTestStart
ConnectTestStart: ; 0x022D9C04
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	mov r5, r0
	mov r0, #4
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	mov r0, r5
	mov r1, r6
	mov r2, r4
	bl MakeSOCConfig
	ldr r1, _022D9C64 ; =ov00_023268C0
	mov r2, #4
	mov r0, r4
	str r2, [r1]
	bl SOC_Startup
	cmp r0, #0
	moveq r0, #0xc
	ldmeqia sp!, {r4, r5, r6, pc}
	mov r0, #2
	bl DWCi_AC_SetError
	mov r0, #0x11
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D9C64: .word ov00_023268C0
	arm_func_end ConnectTestStart

	arm_func_start GetIPAddress
GetIPAddress: ; 0x022D9C68
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SOC_GetHostID
	cmp r0, #0
	beq _022D9CA0
	mov r0, r4
	bl CheckSetDNS
	ldrb r0, [r4, #0xd0c]
	mov r0, r0, lsl #0x1a
	mov r0, r0, lsr #0x1e
	cmp r0, #1
	moveq r0, #0xf
	movne r0, #0xd
	ldmia sp!, {r4, pc}
_022D9CA0:
	bl OS_GetTick
	ldr r3, [r4, #0xcb0]
	ldr r2, [r4, #0xcb4]
	subs r3, r0, r3
	sbc r0, r1, r2
	mov r1, r0, lsl #6
	ldr r2, _022D9CF4 ; =0x01FF6210
	orr r1, r1, r3, lsr #26
	mov r0, r3, lsl #6
	mov r3, #0
	bl _ll_udiv
	cmp r1, #0
	cmpeq r0, #0xa
	movlo r0, #0xc
	ldmloia sp!, {r4, pc}
	ldrb r1, [r4, #0xd13]
	mov r2, #1
	mov r0, #0xb
	add r1, r4, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r4, pc}
	.align 2, 0
_022D9CF4: .word 0x01FF6210
	arm_func_end GetIPAddress

	arm_func_start ConnectTestCreate
ConnectTestCreate: ; 0x022D9CF8
	stmdb sp!, {r3, lr}
	mov r0, #8
	bl DWCi_AC_GetMemPtr
	bl DWC_Netcheck_Create
	cmp r0, #0
	moveq r0, #0xe
	ldmeqia sp!, {r3, pc}
	mov r0, #3
	bl DWCi_AC_SetError
	mov r0, #0x11
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestCreate

	arm_func_start ConnectTestProcess
ConnectTestProcess: ; 0x022D9D24
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r0, #1
	bl DWCi_AC_GetMemPtr
	mov r4, r0
	bl DWC_Netcheck_GetError
	movs r5, r0
	beq _022D9D88
	ldrb r0, [r6, #0xd0d]
	bl DWCi_ConvConnectAPType
	ldrb r1, [r4, #0x15]
	cmp r1, r0
	bne _022D9D60
	bl DWC_Netcheck_GetReturnCode
	str r0, [r4, #0x10]
_022D9D60:
	bl DWC_Netcheck_Destroy
	cmp r5, #0xb
	moveq r0, #0xf
	ldmeqia sp!, {r4, r5, r6, pc}
	ldrb r1, [r6, #0xd13]
	mov r2, #1
	mov r0, #0xb
	add r1, r6, r1, lsl #2
	strb r2, [r1, #0x444]
	ldmia sp!, {r4, r5, r6, pc}
_022D9D88:
	mov r0, #0xe
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ConnectTestProcess

	arm_func_start ConnectTestEnd
ConnectTestEnd: ; 0x022D9D90
	stmdb sp!, {r3, lr}
	ldrb r0, [r0, #0xd0d]
	bl DWCi_AC_SetApType
	mov r0, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestEnd

	arm_func_start ConnectTestRetry
ConnectTestRetry: ; 0x022D9DA4
	stmdb sp!, {r3, lr}
	bl SOCL_CalmDown
	cmp r0, #0
	movne r0, #0xb
	ldmneia sp!, {r3, pc}
	bl ov00_022CF7E8
	cmp r0, #0
	mvnne r1, #0x26
	cmpne r0, r1
	moveq r0, #9
	movne r0, #0xb
	ldmia sp!, {r3, pc}
	arm_func_end ConnectTestRetry

	arm_func_start MakeSOCConfig
MakeSOCConfig: ; 0x022D9DD4
	stmdb sp!, {r4, r5, r6, lr}
	mov r6, r0
	mov r4, r2
	mov r5, r1
	ldr r0, _022D9E90 ; =ov00_023181D0
	mov r1, r4
	mov r2, #0x58
	bl MI_CpuCopy8
	ldr r0, [r6]
	str r0, [r4, #4]
	ldr r0, [r6, #4]
	str r0, [r4, #8]
	ldrb r0, [r5, #0xd0d]
	cmp r0, #6
	ldmhsia sp!, {r4, r5, r6, pc}
	bl DWCi_ConvConnectAPType
	add r5, r5, r0, lsl #8
	ldrb r0, [r5, #0xc0]
	cmp r0, #0
	beq _022D9E6C
	mov r0, #0
	str r0, [r4, #0xc]
	add r0, r5, #0xc0
	bl ConvAddress
	str r0, [r4, #0x10]
	ldrb r0, [r5, #0xd0]
	bl ConvNetMask
	str r0, [r4, #0x14]
	add r0, r5, #0xc4
	bl ConvAddress
	str r0, [r4, #0x18]
	add r0, r5, #0xc8
	bl ConvAddress
	str r0, [r4, #0x1c]
	add r0, r5, #0xcc
	bl ConvAddress
	str r0, [r4, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
_022D9E6C:
	mov r0, #1
	str r0, [r4, #0xc]
	mov r0, #0
	str r0, [r4, #0x10]
	str r0, [r4, #0x14]
	str r0, [r4, #0x18]
	str r0, [r4, #0x1c]
	str r0, [r4, #0x20]
	ldmia sp!, {r4, r5, r6, pc}
	.align 2, 0
_022D9E90: .word ov00_023181D0
	arm_func_end MakeSOCConfig

	arm_func_start ConvAddress
ConvAddress: ; 0x022D9E94
	ldrb r1, [r0]
	ldrb r2, [r0, #1]
	mov r3, #0
	orr r3, r3, r1, lsl #24
	ldrb r1, [r0, #2]
	orr r2, r3, r2, lsl #16
	ldrb r0, [r0, #3]
	orr r1, r2, r1, lsl #8
	orr r3, r1, r0
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	mov r3, r3, lsl #0x18
	and r1, r1, #0xff
	and r0, r0, #0xff00
	and r2, r2, #0xff0000
	orr r0, r1, r0
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	bx lr
	arm_func_end ConvAddress

	arm_func_start ConvNetMask
ConvNetMask: ; 0x022D9EE8
	rsb r1, r0, #0x20
	cmp r1, #0
	mvn r3, #0
	mov r0, #0
	ble _022D9F0C
_022D9EFC:
	add r0, r0, #1
	cmp r0, r1
	mov r3, r3, lsl #1
	blt _022D9EFC
_022D9F0C:
	mov r1, r3, lsr #0x18
	mov r0, r3, lsr #8
	mov r2, r3, lsl #8
	mov r3, r3, lsl #0x18
	and r1, r1, #0xff
	and r0, r0, #0xff00
	and r2, r2, #0xff0000
	orr r0, r1, r0
	and r1, r3, #0xff000000
	orr r0, r2, r0
	orr r0, r1, r0
	bx lr
	arm_func_end ConvNetMask

	arm_func_start CheckSetDNS
CheckSetDNS: ; 0x022D9F3C
	stmdb sp!, {r4, lr}
	sub sp, sp, #8
	mov r4, r0
	ldrb r0, [r4, #0xd0d]
	cmp r0, #6
	addhs sp, sp, #8
	ldmhsia sp!, {r4, pc}
	bl DWCi_ConvConnectAPType
	add r4, r4, r0, lsl #8
	ldrb r0, [r4, #0xc0]
	ldrb r2, [r4, #0xc8]
	ldrb r1, [r4, #0xc9]
	cmp r0, #0
	ldrb r3, [r4, #0xca]
	add r1, r2, r1
	ldrb r2, [r4, #0xcb]
	add r1, r3, r1
	addne sp, sp, #8
	add r0, r2, r1
	ldmneia sp!, {r4, pc}
	cmp r0, #0
	addeq sp, sp, #8
	ldmeqia sp!, {r4, pc}
	add r0, r4, #0xc8
	bl ConvAddress
	str r0, [sp, #4]
	add r0, r4, #0xcc
	bl ConvAddress
	str r0, [sp]
	add r0, sp, #4
	add r1, sp, #0
	bl SOC_SetResolver
	add sp, sp, #8
	ldmia sp!, {r4, pc}
	arm_func_end CheckSetDNS

