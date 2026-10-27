	.include "asm/macros.inc"
	.include "include/sb_serverbrowsing.inc"

	.text

	arm_func_start ServerBrowserFree
ServerBrowserFree: ; 0x02315AD8
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x4c
	bl SBServerListCleanup
	mov r0, r4
	bl SBEngineCleanup
	mov r0, r4
	bl gsifree
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserFree

	arm_func_start ServerBrowserBeginUpdate2
ServerBrowserBeginUpdate2: ; 0x02315AFC
	stmdb sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, lr}
	sub sp, sp, #0x108
	ldr r8, [sp, #0x130]
	mov sl, r0
	str r1, [sp, #4]
	add r4, sp, #8
	mov sb, r3
	mov r1, #0x40
	mov r0, #0
_02315B20:
	strb r0, [r4]
	strb r0, [r4, #1]
	strb r0, [r4, #2]
	strb r0, [r4, #3]
	add r4, r4, #4
	subs r1, r1, #1
	bne _02315B20
	mov r5, #0
	str r2, [sl, #0x828]
	mov r6, r5
	str r5, [sl, #0x40]
	cmp r8, #0
	ble _02315BA8
	ldr r4, _02315C24 ; =qr2_registered_key_list
	add fp, sp, #8
_02315B5C:
	ldrb r0, [sb, r6]
	ldr r7, [r4, r0, lsl #2]
	mov r0, r7
	bl strlen
	add r0, r5, r0
	add r0, r0, #1
	cmp r0, #0x100
	bge _02315BA8
	ldr r1, _02315C28 ; =ov00_0231D3C4
	mov r2, r7
	add r0, fp, r5
	bl OS_SPrintf
	add r5, r5, r0
	ldrb r1, [sb, r6]
	mov r0, sl
	bl SBQueryEngineAddQueryKey
	add r6, r6, #1
	cmp r6, r8
	blt _02315B5C
_02315BA8:
	ldr r4, [sp, #0x13c]
	ldr r2, [sp, #0x134]
	ldr r3, [sp, #0x138]
	add r1, sp, #8
	add r0, sl, #0x4c
	str r4, [sp]
	bl SBServerListConnectAndQuery
	cmp r0, #0
	addne sp, sp, #0x108
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	ldr r1, [sp, #4]
	cmp r1, #0
	addne sp, sp, #0x108
	ldmneia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	mov r4, #0xa
	b _02315BF8
_02315BE8:
	mov r0, r4
	bl msleep
	mov r0, sl
	bl ServerBrowserThink
_02315BF8:
	ldr r1, [sl, #0x4c]
	cmp r1, #3
	beq _02315BE8
	ldr r1, [sl, #0x10]
	cmp r1, #0
	addle sp, sp, #0x108
	ldmleia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	cmp r0, #0
	beq _02315BE8
	add sp, sp, #0x108
	ldmia sp!, {r3, r4, r5, r6, r7, r8, sb, sl, fp, pc}
	.align 2, 0
_02315C24: .word qr2_registered_key_list
_02315C28: .word ov00_0231D3C4
	arm_func_end ServerBrowserBeginUpdate2

	arm_func_start ServerBrowserLimitUpdateA
ServerBrowserLimitUpdateA: ; 0x02315C2C
	stmdb sp!, {r3, lr}
	sub sp, sp, #0x10
	ldr lr, [sp, #0x18]
	ldr ip, [sp, #0x1c]
	str lr, [sp]
	str ip, [sp, #4]
	mov lr, #0x80
	ldr ip, [sp, #0x20]
	str lr, [sp, #8]
	str ip, [sp, #0xc]
	bl ServerBrowserBeginUpdate2
	add sp, sp, #0x10
	ldmia sp!, {r3, pc}
	arm_func_end ServerBrowserLimitUpdateA

	arm_func_start ServerBrowserSendMessageToServerA
ServerBrowserSendMessageToServerA: ; 0x02315C60
	stmdb sp!, {r3, r4, r5, r6, lr}
	sub sp, sp, #4
	mov r5, r0
	mov r6, r2
	mov r0, r1
	mov r4, r3
	bl inet_addr
	mov r3, r6, asr #8
	mov r2, r6, lsl #8
	ldr ip, [sp, #0x18]
	mov r1, r0
	str ip, [sp]
	and r3, r3, #0xff
	and r0, r2, #0xff00
	orr r0, r3, r0
	mov r2, r0, lsl #0x10
	mov r3, r4
	add r0, r5, #0x4c
	mov r2, r2, lsr #0x10
	bl SBSendMessageToServer
	add sp, sp, #4
	ldmia sp!, {r3, r4, r5, r6, pc}
	arm_func_end ServerBrowserSendMessageToServerA

	arm_func_start ServerBrowserSendNatNegotiateCookieToServerA
ServerBrowserSendNatNegotiateCookieToServerA: ; 0x02315CB8
	stmdb sp!, {r4, r5, r6, lr}
	mov r5, r0
	mov r6, r2
	mov r0, r1
	mov r4, r3
	bl inet_addr
	mov r3, r6, asr #8
	mov r2, r6, lsl #8
	mov r1, r0
	and r3, r3, #0xff
	and r0, r2, #0xff00
	orr r0, r3, r0
	mov r2, r0, lsl #0x10
	mov r3, r4
	add r0, r5, #0x4c
	mov r2, r2, lsr #0x10
	bl SBSendNatNegotiateCookieToServer
	ldmia sp!, {r4, r5, r6, pc}
	arm_func_end ServerBrowserSendNatNegotiateCookieToServerA

	arm_func_start ServerBrowserThink
ServerBrowserThink: ; 0x02315D00
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl SBQueryEngineThink
	add r0, r4, #0x4c
	bl SBListThink
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserThink

	arm_func_start ServerBrowserHalt
ServerBrowserHalt: ; 0x02315D18
	stmdb sp!, {r4, lr}
	mov r4, r0
	add r0, r4, #0x4c
	bl SBServerListDisconnect
	mov r0, r4
	bl SBEngineHaltUpdates
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserHalt

	arm_func_start ServerBrowserClear
ServerBrowserClear: ; 0x02315D34
	stmdb sp!, {r4, lr}
	mov r4, r0
	bl ServerBrowserHalt
	add r0, r4, #0x4c
	bl SBServerListClear
	ldmia sp!, {r4, pc}
	arm_func_end ServerBrowserClear

	arm_func_start ServerBrowserState
ServerBrowserState: ; 0x02315D4C
	ldr r1, [r0, #0x10]
	cmp r1, #0
	movgt r0, #2
	bxgt lr
	ldr r0, [r0, #0x4c]
	cmp r0, #3
	cmpne r0, #0
	moveq r0, #1
	bxeq lr
	cmp r0, #1
	moveq r0, #0
	movne r0, #3
	bx lr
	arm_func_end ServerBrowserState

	arm_func_start ServerBrowserGetServer
ServerBrowserGetServer: ; 0x02315D80
	ldr ip, _02315D8C ; =SBServerListNth
	add r0, r0, #0x4c
	bx ip
	.align 2, 0
_02315D8C: .word SBServerListNth
	arm_func_end ServerBrowserGetServer


	arm_func_start ServerBrowserGetMyPublicIPAddr
ServerBrowserGetMyPublicIPAddr: ; 0x02315D90
	ldr r0, [r0, #0x6f0]
	bx lr
	arm_func_end ServerBrowserGetMyPublicIPAddr

